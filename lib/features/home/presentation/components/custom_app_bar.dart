import 'package:chronova/core/services/admob/admob_service.dart';
import 'package:chronova/features/authentication/presentation/cubits/auth_cubit.dart';
import 'package:chronova/features/authentication/presentation/screens/sign_in_screen.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(87); // 👈 هنا الطول اللي انت عايزه

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 87,
      elevation: 0,
      backgroundColor: Colors.transparent,
      scrolledUnderElevation: 0,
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

      title: Padding(
        padding: const EdgeInsetsDirectional.only(start: 1.0),
        child: SvgPicture.asset(
          "assets/logo/logo.svg",
          semanticsLabel: 'logo',
          height: 47,
        ),
      ),
      actions: [
        BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            // Check if user is authenticated
            final isAuthenticated =
                state is AuthSignInSuccess ||
                state is AuthUserChanged ||
                state is AuthSignUpSuccess;

            if (isAuthenticated) {
              // Show logout button when authenticated
              return Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      context.read<AuthCubit>().signOut();
                    },
                    icon: Icon(Icons.logout, size: 16),
                    label: Text(S.of(context).logout),
                    style: Theme.of(context).elevatedButtonTheme.style
                        ?.copyWith(
                          padding: WidgetStateProperty.all(
                            const EdgeInsetsDirectional.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                          ),
                          foregroundColor: WidgetStateProperty.all(
                            Colors.white,
                          ),
                          backgroundColor: WidgetStateProperty.all(
                            Theme.of(context).colorScheme.error,
                          ),
                          textStyle: WidgetStateProperty.all(
                            Theme.of(
                              context,
                            ).textTheme.labelSmall?.copyWith(fontSize: 12),
                          ),
                        ),
                  ),
                  SizedBox(width: 15),
                ],
              );
            } else {
              // Show sign in button when not authenticated
              return Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignInScreen(),
                        ),
                      );
                    },
                    style: Theme.of(context).elevatedButtonTheme.style
                        ?.copyWith(
                          padding: WidgetStateProperty.all(
                            const EdgeInsetsDirectional.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                          ),
                          foregroundColor: WidgetStateProperty.all(
                            Colors.white,
                          ),
                          backgroundColor: WidgetStateProperty.all(
                            Theme.of(context).colorScheme.primary,
                          ),
                          textStyle: WidgetStateProperty.all(
                            Theme.of(
                              context,
                            ).textTheme.labelSmall?.copyWith(fontSize: 12),
                          ),
                        ),
                    child: Text(S.of(context).login),
                  ),
                  SizedBox(width: 15),
                ],
              );
            }
          },
        ),
      ],
    );
  }
}
