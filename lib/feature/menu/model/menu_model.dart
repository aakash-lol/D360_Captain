
class MenuModel {
  final String? icon;     // PNG path (legacy, kept for compat)
  final String? svgIcon;  // SVG asset path (preferred)
  final String? title;
  final String? route;
  final String? routeValidation;
  final bool isLogout;

  MenuModel({
    this.icon,
    this.svgIcon,
    required this.title,
    required this.route,
    this.routeValidation,
    this.isLogout = false,
  });
}
