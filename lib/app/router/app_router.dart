import 'package:go_router/go_router.dart';

import '../../core/ai/ai_models.dart';
import '../../features/ai/assistant_page.dart';
import '../../features/ai/concept_layout_page.dart';
import '../../features/ai/design_assistant_page.dart';
import '../../features/ai/design_generation_page.dart';
import '../../features/ai/design_result_page.dart';
import '../../features/budget/budget_comparison_page.dart';
import '../../features/budget/budget_optimization_page.dart';
import '../../features/budget/budget_page.dart';
import '../../features/budget/budgets_overview_page.dart';
import '../../features/catalog/catalog_page.dart';
import '../../features/help/help_page.dart';
import '../../features/home/home_page.dart';
import '../../features/onboarding/onboarding_page.dart';
import '../../features/profile/profile_page.dart';
import '../../features/settings/settings_page.dart';
import '../../features/projects/create_project_page.dart';
import '../../features/projects/project_detail_page.dart';
import '../../features/projects/projects_page.dart';
import '../../features/reports/report_preview_page.dart';
import '../../features/shell/main_shell.dart';
import '../../features/splash/splash_page.dart';
import '../../features/storage/storage_page.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(path: '/splash', builder: (context, state) => const SplashPage()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => MainShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomePage(),
                routes: [
                  GoRoute(
                    path: 'assistant',
                    builder: (context, state) => const AssistantPage(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/projects',
                builder: (context, state) => const ProjectsPage(),
                routes: [
                  GoRoute(
                    path: 'storage',
                    builder: (context, state) => const StoragePage(),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (context, state) => ProjectDetailPage(
                      projectId: state.pathParameters['id']!,
                    ),
                  ),
                  GoRoute(
                    path: ':id/layout',
                    builder: (context, state) => ConceptLayoutPage(
                      projectId: state.pathParameters['id']!,
                    ),
                  ),
                  GoRoute(
                    path: ':id/design',
                    builder: (context, state) => DesignAssistantPage(
                      projectId: state.pathParameters['id']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'generate',
                        builder: (context, state) => DesignGenerationPage(
                          request: state.extra! as DesignRequest,
                        ),
                      ),
                      GoRoute(
                        path: ':designId',
                        builder: (context, state) => DesignResultPage(
                          projectId: state.pathParameters['id']!,
                          designId: state.pathParameters['designId']!,
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: ':id/edit',
                    builder: (context, state) =>
                        EditProjectPage(projectId: state.pathParameters['id']!),
                  ),
                  GoRoute(
                    path: ':id/budget',
                    builder: (context, state) =>
                        BudgetPage(projectId: state.pathParameters['id']!),
                    routes: [
                      GoRoute(
                        path: 'report',
                        builder: (context, state) => ReportPreviewPage(
                          projectId: state.pathParameters['id']!,
                        ),
                      ),
                      GoRoute(
                        path: 'compare',
                        builder: (context, state) => BudgetComparisonPage(
                          projectId: state.pathParameters['id']!,
                        ),
                      ),
                      GoRoute(
                        path: 'optimize',
                        builder: (context, state) => BudgetOptimizationPage(
                          projectId: state.pathParameters['id']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/create',
                builder: (context, state) => const CreateProjectPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/budgets',
                builder: (context, state) => const BudgetsOverviewPage(),
                routes: [
                  GoRoute(
                    path: 'catalog',
                    builder: (context, state) => const CatalogPage(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfilePage(),
                routes: [
                  GoRoute(
                    path: 'settings',
                    builder: (context, state) => const SettingsPage(),
                  ),
                  GoRoute(
                    path: 'help',
                    builder: (context, state) => const HelpPage(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
