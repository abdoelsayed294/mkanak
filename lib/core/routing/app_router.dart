import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mkanak/core/di/injection.dart';
import 'package:mkanak/core/routing/routes.dart';
import 'package:mkanak/features/auth/logic/sign_in/cubit/sign_in_cubit.dart';
import 'package:mkanak/features/auth/logic/sign_up/sign_up_cubit.dart';
import 'package:mkanak/features/filter/presentation/screens/filter_screen.dart';
import 'package:mkanak/features/forget_password/logic/forget_password/forget_password_cubit.dart';
import 'package:mkanak/features/home/presentation/screens/home_screen.dart';
import 'package:mkanak/features/forget_password/presentation/screens/create_new_password_screen.dart';
import 'package:mkanak/features/forget_password/presentation/screens/forget_password_screen.dart';
import 'package:mkanak/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:mkanak/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:mkanak/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:mkanak/features/store/presentation/screens/store_screen.dart';
import 'package:mkanak/features/verification/logic/resend_otp/resend_otp_cubit.dart';
import 'package:mkanak/features/verification/logic/verification/verification_cubit.dart';
import 'package:mkanak/features/verification/presentation/screens/verification_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboardingScreen:
        return MaterialPageRoute(builder: (context) => OnboardingScreen());
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (context) => HomeScreen());
      case Routes.filterScreen:
        return MaterialPageRoute(builder: (context) => FilterScreen());
      case Routes.storeScreen:
        return MaterialPageRoute(builder: (context) => StoreScreen());
      case Routes.signInScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (_) => getIt<SignInCubit>(),
            child: const SignInScreen(),
          ),
        );
      case Routes.signUpScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (_) => getIt<SignUpCubit>(),
            child: const SignUpScreen(),
          ),
        );
      case Routes.forgetPasswordScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<ForgetPasswordCubit>(),
            child: const ForgetPasswordScreen(),
          ),
        );
      case Routes.createNewPasswordScreen:
        return MaterialPageRoute(
          builder: (context) => const CreateNewPasswordScreen(),
        );

      case Routes.verificationScreen:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<VerificationCubit>()),
              BlocProvider(
                create: (_) => getIt<ResendOtpCubit>()..startTimer(),
              ),
            ],
            child: VerificationScreen(email: settings.arguments as String),
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
