// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/attorney/data/data.dart' as _i850;
import '../../features/attorney/data/datasources/attorney_datasource.dart'
    as _i764;
import '../../features/attorney/data/repositories/attorney_repository_impl.dart'
    as _i256;
import '../../features/attorney/domain/domain.dart' as _i928;
import '../../features/attorney/domain/usecases/attorney_usecase.dart' as _i446;
import '../../features/attorney/presentation/bloc/attorney_bloc.dart' as _i489;
import '../../features/auth/presentation/bloc/auth_bloc.dart' as _i797;
import '../../features/license_verification/data/data.dart' as _i525;
import '../../features/license_verification/data/datasources/license_verification_datasource.dart'
    as _i172;
import '../../features/license_verification/data/repositories/verification_repository_impl.dart'
    as _i392;
import '../../features/license_verification/domain/domain.dart' as _i338;
import '../../features/license_verification/domain/usecases/verification_usecase.dart'
    as _i641;
import '../../features/license_verification/presentation/bloc/license_verification_bloc.dart'
    as _i787;
import '../network/network.dart' as _i855;
import 'api_client_module.dart' as _i430;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final aPIClientModule = _$APIClientModule();
    gh.singleton<_i855.APIClient>(() => aPIClientModule.apiClient());
    gh.lazySingleton<_i797.AuthBloc>(() => _i797.AuthBloc());
    gh.singleton<_i172.VerificationDataSource>(
        () => _i172.VerificationDataSource(apiClient: gh<_i855.APIClient>()));
    gh.singleton<_i764.AttorneyDatasource>(
        () => _i764.AttorneyDatasource(apiClient: gh<_i855.APIClient>()));
    gh.lazySingleton<_i338.LicenseVerificationRepository>(() =>
        _i392.VerificationRepositoryImpl(
            verificationDataSource: gh<_i525.VerificationDataSource>()));
    gh.factory<String>(
      () => aPIClientModule.baseUrl,
      instanceName: 'baseUrl',
    );
    gh.lazySingleton<_i641.VerificationUsecase>(() => _i641.VerificationUsecase(
        verificationRepository: gh<_i338.LicenseVerificationRepository>()));
    gh.factory<_i787.VerificationBloc>(() => _i787.VerificationBloc(
        verificationUsecase: gh<_i338.VerificationUsecase>()));
    gh.lazySingleton<_i928.AttorneyRepository>(() =>
        _i256.AttorneyRepositoryImpl(
            attorneyDatasource: gh<_i850.AttorneyDatasource>()));
    gh.lazySingleton<_i446.AttorneyUsecase>(() => _i446.AttorneyUsecase(
        attorneyRepository: gh<_i928.AttorneyRepository>()));
    gh.factory<_i489.AttorneyBloc>(
        () => _i489.AttorneyBloc(attorneyUsecase: gh<_i928.AttorneyUsecase>()));
    return this;
  }
}

class _$APIClientModule extends _i430.APIClientModule {}
