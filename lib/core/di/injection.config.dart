// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mkanak/core/networking/api_service.dart' as _i210;
import 'package:mkanak/core/networking/dio_module.dart' as _i118;
import 'package:mkanak/features/auth/data/data_source/local/auth_local_data_source.dart'
    as _i483;
import 'package:mkanak/features/auth/data/data_source/local/auth_local_data_source_impl.dart'
    as _i530;
import 'package:mkanak/features/auth/data/data_source/remote/sign_in_remote_data_source.dart'
    as _i1060;
import 'package:mkanak/features/auth/data/data_source/remote/sign_in_remote_data_source_impl.dart'
    as _i416;
import 'package:mkanak/features/auth/data/data_source/remote/sign_up_remote_data_source.dart'
    as _i452;
import 'package:mkanak/features/auth/data/data_source/remote/sign_up_remote_data_source_impl.dart'
    as _i652;
import 'package:mkanak/features/auth/data/repo/sign_in_repo_impl.dart' as _i27;
import 'package:mkanak/features/auth/data/repo/sign_up_repo_impl.dart' as _i990;
import 'package:mkanak/features/auth/domain/repo/sign_in_repo.dart' as _i930;
import 'package:mkanak/features/auth/domain/repo/sign_up_repo.dart' as _i149;
import 'package:mkanak/features/auth/domain/usecases/sign_in_use_case.dart'
    as _i1016;
import 'package:mkanak/features/auth/domain/usecases/sign_up_use_case.dart'
    as _i536;
import 'package:mkanak/features/auth/logic/sign_in/cubit/sign_in_cubit.dart'
    as _i591;
import 'package:mkanak/features/auth/logic/sign_up/sign_up_cubit.dart' as _i484;
import 'package:mkanak/features/forget_password/data/data_source/remote/forget_password_remote_data_source.dart'
    as _i1004;
import 'package:mkanak/features/forget_password/data/data_source/remote/forget_password_remote_data_source_impl.dart'
    as _i619;
import 'package:mkanak/features/forget_password/data/repo/forget_password_repo_impl.dart'
    as _i466;
import 'package:mkanak/features/forget_password/domain/repo/forget_password_repo.dart'
    as _i436;
import 'package:mkanak/features/forget_password/domain/use_cases/forget_password_use_case.dart'
    as _i363;
import 'package:mkanak/features/forget_password/logic/forget_password/forget_password_cubit.dart'
    as _i947;
import 'package:mkanak/features/verification/data/data_source/remote/verification_remote_data_source.dart'
    as _i1045;
import 'package:mkanak/features/verification/data/data_source/remote/verification_remote_data_source_impl.dart'
    as _i422;
import 'package:mkanak/features/verification/data/repo/verification_repo_impl.dart'
    as _i958;
import 'package:mkanak/features/verification/domain/repo/verification_repo.dart'
    as _i998;
import 'package:mkanak/features/verification/domain/use_cases/resend_otp_use_case.dart'
    as _i885;
import 'package:mkanak/features/verification/domain/use_cases/verification_use_case.dart'
    as _i258;
import 'package:mkanak/features/verification/logic/resend_otp/resend_otp_cubit.dart'
    as _i992;
import 'package:mkanak/features/verification/logic/verification/verification_cubit.dart'
    as _i833;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.lazySingleton<_i558.FlutterSecureStorage>(() => dioModule.secureStorage);
    gh.lazySingleton<_i483.AuthLocalDataSource>(
      () => _i530.AuthLocalDataSourceImpl(
        secureStorage: gh<_i558.FlutterSecureStorage>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => dioModule.dio(gh<_i483.AuthLocalDataSource>()),
    );
    gh.lazySingleton<_i210.ApiService>(
      () => dioModule.apiService(gh<_i361.Dio>()),
    );
    gh.factory<_i1045.VerificationRemoteDataSource>(
      () => _i422.VerificationRemoteDataSourceImpl(gh<_i210.ApiService>()),
    );
    gh.factory<_i998.VerificationRepo>(
      () =>
          _i958.VerificationRepoImpl(gh<_i1045.VerificationRemoteDataSource>()),
    );
    gh.factory<_i1060.SignInRemoteDataSource>(
      () =>
          _i416.SignInRemoteDataSourceImpl(apiService: gh<_i210.ApiService>()),
    );
    gh.factory<_i1004.ForgetPasswordRemoteDataSource>(
      () => _i619.ForgetPasswordRemoteDataSourceImpl(
        apiService: gh<_i210.ApiService>(),
      ),
    );
    gh.factory<_i452.SignUpRemoteDataSource>(
      () => _i652.SignUpRemoteDataSourceImpl(gh<_i210.ApiService>()),
    );
    gh.factory<_i930.SignInRepo>(
      () => _i27.SignInRepoImpl(
        signInRemoteDataSource: gh<_i1060.SignInRemoteDataSource>(),
        authLocalDataSource: gh<_i483.AuthLocalDataSource>(),
      ),
    );
    gh.factory<_i436.ForgetPasswordRepo>(
      () => _i466.ForgetPasswordRepoImpl(
        remoteDataSource: gh<_i1004.ForgetPasswordRemoteDataSource>(),
      ),
    );
    gh.factory<_i1016.SignInUseCase>(
      () => _i1016.SignInUseCase(signInRepo: gh<_i930.SignInRepo>()),
    );
    gh.factory<_i591.SignInCubit>(
      () => _i591.SignInCubit(
        signInUseCase: gh<_i1016.SignInUseCase>(),
        authLocalDataSource: gh<_i483.AuthLocalDataSource>(),
      ),
    );
    gh.factory<_i885.ResendOtpUseCase>(
      () => _i885.ResendOtpUseCase(gh<_i998.VerificationRepo>()),
    );
    gh.factory<_i258.VerificationUseCase>(
      () => _i258.VerificationUseCase(gh<_i998.VerificationRepo>()),
    );
    gh.factory<_i149.SignUpRepo>(
      () => _i990.SignUpRepoImpl(gh<_i452.SignUpRemoteDataSource>()),
    );
    gh.factory<_i363.ForgetPasswordUseCase>(
      () => _i363.ForgetPasswordUseCase(
        forgetPasswordRepo: gh<_i436.ForgetPasswordRepo>(),
      ),
    );
    gh.factory<_i992.ResendOtpCubit>(
      () => _i992.ResendOtpCubit(gh<_i885.ResendOtpUseCase>()),
    );
    gh.factory<_i833.VerificationCubit>(
      () => _i833.VerificationCubit(gh<_i258.VerificationUseCase>()),
    );
    gh.factory<_i536.SignUpUseCase>(
      () => _i536.SignUpUseCase(gh<_i149.SignUpRepo>()),
    );
    gh.factory<_i484.SignUpCubit>(
      () => _i484.SignUpCubit(gh<_i536.SignUpUseCase>()),
    );
    gh.factory<_i947.ForgetPasswordCubit>(
      () => _i947.ForgetPasswordCubit(gh<_i363.ForgetPasswordUseCase>()),
    );
    return this;
  }
}

class _$DioModule extends _i118.DioModule {}
