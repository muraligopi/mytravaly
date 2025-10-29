import 'package:go_router/go_router.dart';
import 'package:mytravaly/view/home/home_view.dart';
import 'package:mytravaly/view/search_result/search_results_view.dart';
import 'package:mytravaly/view/sign/sign_in_view.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', name: SignInView.routeName, builder: (context, state) => SignInView()),
    GoRoute(
      path: HomeView.routeName,
      name: HomeView.routeName,
      builder: (context, state) => const HomeView(),
    ),
    GoRoute(
      path: SearchResultsView.routeName,
      name: SearchResultsView.routeName,
      builder: (context, state) => const SearchResultsView(),
    ),
  ],
);
