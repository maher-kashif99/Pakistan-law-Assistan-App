import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/index.dart';
import '../../features/auth/screens/welcome_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/registration_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/otp_verification_screen.dart';
import '../../features/auth/screens/reset_password_screen.dart';
import '../../features/auth/screens/profile_setup_screen.dart';
import '../../features/home/screens/customer_dashboard.dart';
import '../../features/home/screens/ai_legal_assistant_screen.dart';
import '../../features/home/screens/legal_categories_screen.dart';
import '../../features/lawyer_discovery/screens/search_lawyers_screen.dart';
import '../../features/lawyer_discovery/screens/lawyer_search_results_screen.dart';
import '../../features/lawyer_discovery/screens/lawyer_profile_screen.dart';
import '../../features/lawyer_discovery/screens/hire_lawyer_screen.dart';
import '../../features/lawyer_discovery/screens/book_appointment_screen.dart';
import '../../features/lawyer_discovery/screens/appointment_confirmation_screen.dart';
import '../../features/lawyer_discovery/screens/my_appointments_screen.dart';
import '../../features/case_management/screens/my_cases_screen.dart';
import '../../features/case_management/screens/create_case_screen.dart';
import '../../features/case_management/screens/case_details_screen.dart';
import '../../features/case_management/screens/case_documents_screen.dart';
import '../../features/legal_documents/screens/legal_documents_dashboard.dart';
import '../../features/legal_documents/screens/document_type_selection_screen.dart';
import '../../features/legal_documents/screens/legal_document_generator_screen.dart';
import '../../features/legal_documents/screens/generated_document_preview_screen.dart';
import '../../features/legal_documents/screens/document_analysis_screen.dart';
import '../../features/profile/screens/notifications_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/profile/screens/settings_screen.dart';
import '../../features/lawyer_portal/screens/lawyer_dashboard.dart';
import '../../features/lawyer_portal/screens/lawyer_cases_screen.dart';
import '../../features/lawyer_portal/screens/lawyer_appointments_screen.dart';
import '../../features/lawyer_portal/screens/lawyer_clients_screen.dart';
import '../../features/lawyer_portal/screens/lawyer_profile_availability_screen.dart';
import '../../features/support/screens/help_support_screen.dart';
import '../../features/support/screens/legal_info_screens.dart';
import '../../features/profile/screens/edit_profile_screen.dart';
import '../../features/chat/screens/chat_screen.dart';
import '../../providers/app_providers.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);
  final currentUser = ref.watch(currentUserProvider);
  return _createRouter(ref, authState, currentUser);
});

GoRouter _createRouter(Ref ref, AsyncValue<void> authState, User? currentUser) {
  return GoRouter(
    initialLocation: '/welcome',
    redirect: (context, state) {
      final isLoggedIn = currentUser != null;
      final isAuthRoute = [
        '/welcome',
        '/login',
        '/register',
        '/forgot-password',
        '/otp',
        '/reset-password',
        '/profile-setup',
      ].contains(state.matchedLocation);

      if (!isLoggedIn && !isAuthRoute) {
        return '/welcome';
      }

      if (isLoggedIn &&
          isAuthRoute &&
          state.matchedLocation != '/profile-setup') {
        return currentUser.role == UserRole.lawyer
            ? '/lawyer/dashboard'
            : '/dashboard';
      }

      // Role guard: lawyers use the lawyer portal, customers the customer
      // app. Shared: profile, documents, support.
      if (isLoggedIn) {
        final loc = state.matchedLocation;
        final isLawyer = currentUser.role == UserRole.lawyer;
        final customerOnly =
            loc.startsWith('/dashboard') ||
            loc.startsWith('/chat') ||
            loc.startsWith('/lawyers') ||
            loc.startsWith('/cases');
        final lawyerOnly = loc.startsWith('/lawyer');
        if (isLawyer && customerOnly) return '/lawyer/dashboard';
        if (!isLawyer && lawyerOnly) return '/dashboard';
      }

      return null;
    },
    routes: [
      // Auth Routes
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegistrationScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/otp',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return OTPVerificationScreen(
            contact: extra?['contact'] ?? '',
            isRegistration: extra?['isRegistration'] ?? false,
          );
        },
      ),
      GoRoute(
        path: '/reset-password',
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: '/profile-setup',
        builder: (context, state) => const ProfileSetupScreen(),
      ),

      // Customer Routes
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            CustomerDashboard(navigationShell: navigationShell),
        branches: [
          // Home Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard',
                builder: (context, state) => CustomerHomeScreen(),
                routes: [
                  GoRoute(
                    path: 'ai-assistant',
                    builder: (context, state) => const AILegalAssistantScreen(),
                  ),
                  GoRoute(
                    path: 'legal-search',
                    builder: (context, state) => const LegalSearchScreen(),
                  ),
                  GoRoute(
                    path: 'legal-categories',
                    builder: (context, state) => const LegalCategoriesScreen(),
                  ),
                ],
              ),
            ],
          ),
          // Chat Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/chat',
                builder: (context, state) => const AILegalAssistantScreen(),
                routes: [
                  GoRoute(
                    path: 'conversation/:conversationId',
                    builder: (context, state) => ChatScreen(
                      conversationId: state.pathParameters['conversationId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Lawyers Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/lawyers',
                builder: (context, state) => const SearchLawyersScreen(),
                routes: [
                  GoRoute(
                    path: 'results',
                    builder: (context, state) {
                      final extra = state.extra as Map<String, dynamic>?;
                      return LawyerSearchResultsScreen(filters: extra);
                    },
                  ),
                  GoRoute(
                    path: 'saved',
                    builder: (context, state) => const SavedLawyersScreen(),
                  ),
                  GoRoute(
                    path: 'profile/:lawyerId',
                    builder: (context, state) => LawyerProfileScreen(
                      lawyerId: state.pathParameters['lawyerId']!,
                    ),
                  ),
                  GoRoute(
                    path: 'hire/:lawyerId',
                    builder: (context, state) => HireLawyerScreen(
                      lawyerId: state.pathParameters['lawyerId']!,
                    ),
                  ),
                  GoRoute(
                    path: 'book-appointment/:lawyerId',
                    builder: (context, state) => BookAppointmentScreen(
                      lawyerId: state.pathParameters['lawyerId']!,
                    ),
                  ),
                  GoRoute(
                    path: 'appointment-confirmation',
                    builder: (context, state) {
                      final extra = state.extra as Map<String, dynamic>?;
                      return AppointmentConfirmationScreen(
                        appointment: extra?['appointment'],
                      );
                    },
                  ),
                  GoRoute(
                    path: 'my-appointments',
                    builder: (context, state) => const MyAppointmentsScreen(),
                  ),
                ],
              ),
            ],
          ),
          // Cases Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/cases',
                builder: (context, state) => const MyCasesScreen(),
                routes: [
                  GoRoute(
                    path: 'create',
                    builder: (context, state) => const CreateCaseScreen(),
                  ),
                  GoRoute(
                    path: 'details/:caseId',
                    builder: (context, state) => CaseDetailsScreen(
                      caseId: state.pathParameters['caseId']!,
                    ),
                  ),
                  GoRoute(
                    path: 'documents/:caseId',
                    builder: (context, state) => CaseDocumentsScreen(
                      caseId: state.pathParameters['caseId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Profile Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
                routes: [
                  GoRoute(
                    path: 'notifications',
                    builder: (context, state) => const NotificationsScreen(),
                  ),
                  GoRoute(
                    path: 'settings',
                    builder: (context, state) => const SettingsScreen(),
                  ),
                  GoRoute(
                    path: 'edit',
                    builder: (context, state) => const EditProfileScreen(),
                  ),
                  GoRoute(
                    path: 'disclaimer',
                    builder: (context, state) => const DisclaimerScreen(),
                  ),
                  GoRoute(
                    path: 'help',
                    builder: (context, state) => const HelpSupportScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),

      // Legal Documents Routes (accessible from dashboard)
      GoRoute(
        path: '/documents',
        builder: (context, state) => const LegalDocumentsDashboard(),
        routes: [
          GoRoute(
            path: 'type-selection',
            builder: (context, state) => const DocumentTypeSelectionScreen(),
          ),
          GoRoute(
            path: 'generator/:type',
            builder: (context, state) => LegalDocumentGeneratorScreen(
              documentType: DocumentTemplateType.values.byName(
                state.pathParameters['type']!,
              ),
            ),
          ),
          GoRoute(
            path: 'preview/:documentId',
            builder: (context, state) => GeneratedDocumentPreviewScreen(
              documentId: state.pathParameters['documentId']!,
            ),
          ),
          GoRoute(
            path: 'scanner',
            builder: (context, state) => const DocumentAnalysisScreen(),
          ),
          GoRoute(
            path: 'analysis',
            builder: (context, state) => const DocumentAnalysisScreen(),
          ),
        ],
      ),

      // Lawyer Portal Routes
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            LawyerDashboard(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/lawyer/dashboard',
                builder: (context, state) => const LawyerHomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/lawyer/cases',
                builder: (context, state) => const LawyerCasesScreen(),
                routes: [
                  GoRoute(
                    path: 'details/:caseId',
                    builder: (context, state) => CaseDetailsScreen(
                      caseId: state.pathParameters['caseId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/lawyer/appointments',
                builder: (context, state) => const LawyerAppointmentsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/lawyer/clients',
                builder: (context, state) => const LawyerClientsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/lawyer/ai',
                builder: (context, state) => const AILegalAssistantScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/lawyer/profile',
                builder: (context, state) =>
                    const LawyerProfileAvailabilityScreen(),
                routes: [
                  GoRoute(
                    path: 'public',
                    builder: (context, state) =>
                        const LawyerProfileScreen(lawyerId: 'sample'),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),

      // Shared Routes
      GoRoute(
        path: '/chat/:conversationId',
        builder: (context, state) =>
            ChatScreen(conversationId: state.pathParameters['conversationId']!),
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.error}'))),
  );
}
