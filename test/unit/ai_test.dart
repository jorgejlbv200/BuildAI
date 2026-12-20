import 'package:build_ai/core/ai/ai_assistant_service.dart';
import 'package:build_ai/core/ai/ai_design_service.dart';
import 'package:build_ai/core/ai/ai_models.dart';
import 'package:build_ai/core/ai/ai_prompt_builder.dart';
import 'package:build_ai/core/ai/ai_response_validator.dart';
import 'package:build_ai/core/budget/budget_calculator.dart';
import 'package:build_ai/core/budget/budget_scenarios.dart';
import 'package:build_ai/core/database/app_database.dart';
import 'package:build_ai/features/ai/concept_layout.dart';
import 'package:flutter_test/flutter_test.dart';

Project _project() {
  final now = DateTime(2026, 1, 1);
  return Project(
    id: 'p1',
    name: 'Casa de prueba',
    description: '',
    projectType: 'Casa',
    province: 'Manabí',
    city: 'Manta',
    landAreaM2: 200,
    constructionAreaM2: 120,
    floors: 2,
    availableBudgetCents: 8000000,
    status: 'draft',
    createdAt: now,
    updatedAt: now,
    deletedAt: null,
    indirectCostCents: 0,
    contingencyRate: 0,
    taxRate: 0,
    architecturalStyle: 'modern',
    finishLevel: 'standard',
    facadeMaterial: 'Piedra',
    roofType: 'Losa plana',
    exteriorColor: 'Blanco',
  );
}

ProjectSpace _space(String type, int q) =>
    ProjectSpace(projectId: 'p1', spaceType: type, quantity: q);

void main() {
  group('AiPromptBuilder', () {
    test('Usa los datos guardados del proyecto', () {
      final prompt = const AiPromptBuilder().buildDesignPrompt(
        project: _project(),
        spaces: [_space('bedroom', 3), _space('bathroom', 2)],
        userDescription: 'Quiero  un jardín\n\ngrande',
      );
      expect(prompt, contains('Área de construcción: 120 m²'));
      expect(prompt, contains('Pisos: 2'));
      expect(prompt, contains('Estilo: Moderno'));
      expect(prompt, contains('3 habitaciones, 2 baños'));
      expect(prompt, contains('Fachada: Piedra'));
      expect(prompt, contains('Manta, Manabí, Ecuador'));
      expect(
        prompt,
        contains('Descripción del usuario: Quiero un jardín grande'),
      );
    });

    test('El estilo elegido en el asistente reemplaza al del proyecto', () {
      final prompt = const AiPromptBuilder().buildDesignPrompt(
        project: _project(),
        spaces: const [],
        styleOverride: 'colonial',
      );
      expect(prompt, contains('Estilo: Colonial'));
      expect(prompt, isNot(contains('Moderno')));
    });
  });

  group('AiResponseValidator', () {
    const v = AiResponseValidator();

    test('Acepta la propuesta de demostración sin imagen', () {
      const p = DesignProposal(summary: 'ok', isDemo: true);
      expect(v.validateDesign(p), same(p));
    });

    test('Rechaza una propuesta real sin imagen o con formato raro', () {
      expect(
        () =>
            v.validateDesign(const DesignProposal(summary: 'x', isDemo: false)),
        throwsA(isA<AiException>()),
      );
      expect(
        () => v.validateDesign(
          const DesignProposal(
            summary: 'x',
            isDemo: false,
            imageBytes: [1, 2, 3, 4],
          ),
        ),
        throwsA(isA<AiException>()),
      );
    });

    test('Acepta PNG real y rechaza respuestas vacías', () {
      final png = [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0];
      expect(
        v
            .validateDesign(
              DesignProposal(summary: 'x', isDemo: false, imageBytes: png),
            )
            .isDemo,
        isFalse,
      );
      expect(() => v.validateAnswer('  '), throwsA(isA<AiException>()));
    });
  });

  test('El servicio de demostración marca la propuesta como demo', () async {
    const service = MockAiDesignService(delay: Duration.zero);
    expect(service.isRemote, isFalse);
    final p = await service.generateDesign(
      const DesignRequest(projectId: 'p1', prompt: 'a\nb', userDescription: ''),
    );
    expect(p.isDemo, isTrue);
    expect(p.imageBytes, isNull);
  });

  group('Asistente de demostración', () {
    const a = MockAiAssistantService(delay: Duration.zero);

    test('Costo por m² con la referencia rápida', () {
      final r = a.answer('¿Cuánto cuesta construir una casa de 100 m²?', null);
      expect(r, contains('100 m²'));
      expect(r, contains('\$50.000,00'));
      expect(r, contains('demostración'));
    });

    test('Reducir presupuesto usa los datos del proyecto si se autorizan', () {
      final ctx = AssistantContext(
        projectName: 'Casa',
        areaM2: 120,
        finishLevel: 'standard',
        lines: const [
          BudgetLine(
            category: 'Estructura',
            description: 'e',
            quantity: 1,
            unitPriceCents: 8000000,
          ),
          BudgetLine(
            category: 'Acabados',
            description: 'a',
            quantity: 1,
            unitPriceCents: 800000,
          ),
        ],
        params: const BudgetParams(areaM2: 120, availableBudgetCents: 8500000),
      );
      final r = a.answer('¿Cómo puedo reducir mi presupuesto?', ctx);
      expect(r, contains('se pasa por \$3.000,00'));
      expect(r, contains('Cambiar acabados: ahorras \$2.000,00'));
      final generic = a.answer('¿Cómo puedo reducir mi presupuesto?', null);
      expect(generic, contains('Nunca recortes la cimentación'));
    });

    test('Responde materiales, acabados, etapas y ayuda', () {
      expect(a.answer('¿Qué materiales necesito?', null), contains('Cemento'));
      expect(
        a.answer('¿Qué acabados puedo utilizar?', null),
        contains('Premium'),
      );
      expect(
        a.answer('¿Cómo organizo por etapas?', null),
        contains('obra gris'),
      );
      expect(a.answer('hola', null), contains('Puedo ayudarte'));
    });
  });

  group('Distribución conceptual', () {
    test('En un piso las áreas de los bloques coinciden con la referencia', () {
      final l = buildConceptLayout({
        'bedroom': 2,
        'bathroom': 1,
        'garden': 1,
      }, 1);
      expect(l.floors, hasLength(1));
      expect(l.floors.first.areaM2, 12 * 2 + 4);
      for (final b in l.floors.first.blocks) {
        expect(b.rect.width * b.rect.height, closeTo(b.areaM2, 0.001));
      }
      expect(l.exterior.single.label, 'Jardín');
      expect(
        l.floors.first.blocks.map((b) => b.label),
        contains('Habitación 2'),
      );
    });

    test('En dos pisos las habitaciones van arriba y un baño abajo', () {
      final l = buildConceptLayout({
        'bedroom': 3,
        'bathroom': 2,
        'living': 1,
        'kitchen': 1,
      }, 2);
      final keys1 = l.floors[0].blocks.map((b) => b.key).toList();
      final keys2 = l.floors[1].blocks.map((b) => b.key).toList();
      expect(keys1, containsAll(['living', 'kitchen', 'bathroom']));
      expect(keys1.where((k) => k == 'bathroom'), hasLength(1));
      expect(keys2.where((k) => k == 'bedroom'), hasLength(3));
    });

    test('Los bloques no se salen ni se superponen', () {
      final l = buildConceptLayout({'bedroom': 4, 'living': 1, 'garage': 1}, 1);
      final blocks = l.floors.first.blocks;
      for (var i = 0; i < blocks.length; i++) {
        for (var j = i + 1; j < blocks.length; j++) {
          final o = blocks[i].rect.intersect(blocks[j].rect);
          expect(o.width <= 0.001 || o.height <= 0.001, isTrue);
        }
      }
    });
  });
}
