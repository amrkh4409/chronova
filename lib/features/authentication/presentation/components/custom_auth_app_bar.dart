import 'package:chronova/core/services/language/language_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:solar_icons/solar_icons.dart';

class CustomAuthAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String? title;
  const CustomAuthAppBar({
    super.key,
    this.title,
  });

  @override
  Size get preferredSize => const Size.fromHeight(70); // 👈 هنا الطول اللي انت عايزه

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        style: ButtonStyle(
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Icon( LanguageService.languageCode == "ar" ? SolarIconsOutline.arrowRight : SolarIconsOutline.arrowLeft),
      ),
      toolbarHeight: 70,
      elevation: 0,
      backgroundColor: Colors.transparent,
      scrolledUnderElevation: 1,
      animateColor: true,
      systemOverlayStyle: SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Theme.of(context).brightness == Brightness.dark
            ? Brightness
                  .light // لو الثيم داكن خلي الأيقونات فاتحة
            : Brightness.dark, // لو الثيم فاتح خلي الأيقونات غامقة
        systemNavigationBarIconBrightness:
            Theme.of(context).brightness == Brightness.dark
            ? Brightness.light
            : Brightness.dark,
      ),

      title: title != null ? Text(title!, style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontSize: 18)) : null,
      titleSpacing: 0,

     
    );
  }
}
