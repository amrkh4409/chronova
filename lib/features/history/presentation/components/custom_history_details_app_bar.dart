import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/features/home/presentation/screens/home.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:solar_icons/solar_icons.dart';

class CustomHistoryDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final String buttonText;
  final Function() onExport;
  const CustomHistoryDetailsAppBar({
    super.key,
    required this.title,
    required this.onExport, required this.buttonText,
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

      title: Text(title, style: Theme.of(context).textTheme.headlineSmall),
      titleSpacing: 0,

      actions: [
        SizedBox(
          height: 35,
          child: ElevatedButton.icon(
            onPressed: onExport,

            style: Theme.of(context).elevatedButtonTheme.style?.copyWith(
              padding: WidgetStateProperty.all(
                const EdgeInsetsDirectional.symmetric(
                  horizontal: 15,
                  vertical: 1,
                ),
              ),
              elevation: WidgetStateProperty.all(0),
              foregroundColor: WidgetStateProperty.all(
                Theme.of(context).colorScheme.secondary,
              ),
              backgroundColor: WidgetStateProperty.all(
                Theme.of(context).colorScheme.onSecondary,
              ),
              textStyle: WidgetStateProperty.all(
                Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 12),
              ),
            ),
            label: Text(buttonText),
            icon: const Icon(SolarIconsOutline.fileDownload, size: 16),
          ),
        ),

        SizedBox(width: 15),
      ],
    );
  }
}
