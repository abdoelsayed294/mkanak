import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';

import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/verification/domain/entities/verification_request_entity.dart';
import 'package:mkanak/features/verification/domain/use_cases/verification_use_case.dart';
import 'package:mkanak/features/verification/logic/verification/verification_state.dart';


@injectable
class VerificationCubit extends Cubit<VerificationState> {
  VerificationUseCase verificationUseCase;
  VerificationCubit(this.verificationUseCase) : super(VerificationState.initial());


  static const int resendSeconds = 60;
  final remainingSeconds = ValueNotifier<int>(resendSeconds);
  Timer? _timer;
  String code = '';

  void startTimer() {
    _timer?.cancel();
    remainingSeconds.value = resendSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      remainingSeconds.value--;
      if (remainingSeconds.value <= 0) {
        timer.cancel();
      }
    });
  }

  Future<void> verifyEmail(VerificationRequestEntity request) async {
    emit(const VerificationState.loading());
    final result = await verificationUseCase.verifyEmail(request);
    result.when(
      success: (data) {
        emit(VerificationState.success(data));
      },
      failure: (error) {
        emit(VerificationState.error(error));
      },
    );
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    remainingSeconds.dispose();
    return super.close();
  }

  
}
