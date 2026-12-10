
import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/verification/domain/entities/resend_otp_request_entity.dart';
import 'package:mkanak/features/verification/domain/use_cases/resend_otp_use_case.dart';
import 'package:mkanak/features/verification/logic/resend_otp/resend_otp_state.dart';

@injectable
class ResendOtpCubit extends Cubit<ResendOtpState> {
  final ResendOtpUseCase resendOtpUseCase;

  ResendOtpCubit(this.resendOtpUseCase)
      : super(ResendOtpState.initial()) {
    startTimer();
  }

  static const int resendSeconds = 60;

  final remainingSeconds = ValueNotifier<int>(resendSeconds);
  final isResending = ValueNotifier<bool>(false);

  Timer? _timer;

  void startTimer() {
    _timer?.cancel();

    remainingSeconds.value = resendSeconds;

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (remainingSeconds.value <= 1) {
          remainingSeconds.value = 0;
          timer.cancel();
        } else {
          remainingSeconds.value--;
        }
      },
    );
  }

  Future<void> resendOtp(ResendOtpRequestEntity request) async {
    if (isResending.value || remainingSeconds.value > 0) return;

    isResending.value = true;
    emit(const ResendOtpState.loading());

    try {
      final result = await resendOtpUseCase.resend(request);

      result.when(
        success: (data) {
          emit(ResendOtpState.success(data));
        },
        failure: (error) {
          emit(ResendOtpState.error(error));
        },
      );
    } finally {
      isResending.value = false;
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    remainingSeconds.dispose();
    isResending.dispose();
    return super.close();
  }
}
