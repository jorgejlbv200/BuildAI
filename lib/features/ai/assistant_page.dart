import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme/app_theme.dart';
import '../../core/ai/ai_assistant_service.dart';
import '../../core/ai/ai_models.dart';
import '../../core/ai/ai_providers.dart';
import '../../core/database/app_database.dart';
import '../../core/database/providers.dart';
import '../budget/budget_summary.dart';

const _suggestions = [
  '¿Cuánto cuesta construir una casa de 100 m²?',
  '¿Cómo puedo reducir mi presupuesto?',
  '¿Qué materiales necesito?',
  '¿Qué acabados puedo utilizar?',
  '¿Cómo puedo organizar mi construcción por etapas?',
];

/// Pantalla 28: asistente conversacional.
class AssistantPage extends ConsumerStatefulWidget {
  const AssistantPage({super.key});

  @override
  ConsumerState<AssistantPage> createState() => _AssistantPageState();
}

class _AssistantPageState extends ConsumerState<AssistantPage> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _messages = <ChatMessage>[];
  bool _useProject = false;
  String? _projectId;
  bool _waiting = false;

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<AssistantContext?> _context() async {
    final id = _projectId;
    if (!_useProject || id == null) return null;
    final db = ref.read(appDatabaseProvider);
    final project = await db.watchProject(id).first;
    if (project == null) return null;
    final items = await db.watchBudgetItems(id).first;
    return AssistantContext(
      projectName: project.name,
      areaM2: project.constructionAreaM2,
      finishLevel: project.finishLevel,
      lines: budgetLinesFor(items),
      params: projectBudgetParams(project),
    );
  }

  Future<void> _send(String question) async {
    final q = question.trim();
    if (q.isEmpty || _waiting) return;
    _input.clear();
    setState(() {
      _messages.add(ChatMessage(fromUser: true, text: q));
      _waiting = true;
    });
    _scrollDown();
    String reply;
    try {
      reply = await ref
          .read(aiAssistantServiceProvider)
          .ask(q, history: List.of(_messages), context: await _context());
    } on AiException catch (e) {
      reply = e.userMessage;
    } catch (_) {
      reply = 'No pude responder ahora. Intenta de nuevo.';
    }
    if (!mounted) return;
    setState(() {
      _messages.add(ChatMessage(fromUser: false, text: reply));
      _waiting = false;
    });
    _scrollDown();
  }

  void _scrollDown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final projects =
        ref.watch(projectsStreamProvider).asData?.value ?? const <Project>[];
    final service = ref.watch(aiAssistantServiceProvider);
    final selected = projects.any((p) => p.id == _projectId)
        ? _projectId
        : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Asistente')),
      body: Column(
        children: [
          if (!service.isRemote)
            Container(
              width: double.infinity,
              color: AppColors.orangeSoft,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: const Text(
                'Asistente de demostración: responde con reglas fijas y los '
                'cálculos de la app, sin IA. No da cálculos estructurales.',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 13),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 8, 0),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: selected,
                    hint: const Text('Elegir proyecto'),
                    items: [
                      for (final p in projects)
                        DropdownMenuItem(value: p.id, child: Text(p.name)),
                    ],
                    onChanged: (v) => setState(() {
                      _projectId = v;
                      _useProject = v != null;
                    }),
                  ),
                ),
                const SizedBox(width: 8),
                const Text('Usar datos'),
                Switch(
                  value: _useProject && selected != null,
                  onChanged: selected == null
                      ? null
                      : (v) => setState(() => _useProject = v),
                ),
              ],
            ),
          ),
          Expanded(
            child: _messages.isEmpty
                ? ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      const Text('Prueba con alguna de estas preguntas:'),
                      const SizedBox(height: 8),
                      for (final s in _suggestions)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: ActionChip(
                            label: Text(s),
                            onPressed: () => _send(s),
                          ),
                        ),
                    ],
                  )
                : ListView.builder(
                    controller: _scroll,
                    padding: const EdgeInsets.all(16),
                    itemCount: _messages.length + (_waiting ? 1 : 0),
                    itemBuilder: (context, i) {
                      if (i == _messages.length) {
                        return const Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: EdgeInsets.all(8),
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                        );
                      }
                      return _Bubble(message: _messages[i]);
                    },
                  ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      textInputAction: TextInputAction.send,
                      onSubmitted: _send,
                      maxLength: 300,
                      decoration: const InputDecoration(
                        hintText: 'Escribe tu pregunta',
                        counterText: '',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Enviar',
                    onPressed: _waiting ? null : () => _send(_input.text),
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final me = message.fromUser;
    return Align(
      alignment: me ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.8,
        ),
        decoration: BoxDecoration(
          color: me ? AppColors.blue : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: me ? null : Border.all(color: AppColors.border),
        ),
        child: Text(
          message.text,
          style: TextStyle(color: me ? Colors.white : AppColors.textPrimary),
        ),
      ),
    );
  }
}
