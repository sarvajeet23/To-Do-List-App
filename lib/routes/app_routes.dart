abstract class AppRoutes {
  static const initial = _Routes.initial;
  static const homePage = _Routes.homePage;
  static const addTaskPage = _Routes.detailPage;
  static const moviePage = _Routes.moviePage;
  static const loginPage = _Routes.loginPage;
  static const signupPage = _Routes.signupPage;
}

abstract class _Routes {
  static const initial = '/splash_page';
  static const homePage = "/home_page";
  static const detailPage = "/detail_page";
  static const moviePage = "/movie_page";
  static const loginPage = "/login_page";
  static const signupPage = "/signup_page";
}
