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
import '../../features/faq/data/data.dart' as _i873;
import '../../features/faq/data/datasources/faq_datasources.dart' as _i938;
import '../../features/faq/data/repositories/faq_repository_impl.dart' as _i30;
import '../../features/faq/domain/domain.dart' as _i832;
import '../../features/faq/domain/usecases/faq_usecase.dart' as _i561;
import '../../features/faq/presentation/bloc/faq_bloc.dart' as _i420;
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
import '../../features/referrals/data/data.dart' as _i26;
import '../../features/referrals/data/datasources/referrals_datasource.dart'
    as _i764;
import '../../features/referrals/data/repositories/referrals_repository_impl.dart'
    as _i843;
import '../../features/referrals/domain/domain.dart' as _i86;
import '../../features/referrals/domain/usecases/referrals_usecase.dart'
    as _i492;
import '../../features/referrals/presentation/bloc/referrals_bloc.dart'
    as _i386;
import '../network/api_client.dart' as _i557;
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
    gh.singleton<_i938.FAQDatasources>(
        () => _i938.FAQDatasources(apiClient: gh<_i855.APIClient>()));
    gh.singleton<_i764.ReferralsDatasource>(
        () => _i764.ReferralsDatasource(apiClient: gh<_i557.APIClient>()));
    gh.singleton<_i764.AttorneyDatasource>(
        () => _i764.AttorneyDatasource(apiClient: gh<_i855.APIClient>()));
    gh.lazySingleton<_i338.LicenseVerificationRepository>(() =>
        _i392.VerificationRepositoryImpl(
            verificationDataSource: gh<_i525.VerificationDataSource>()));
    gh.factory<String>(
      () => aPIClientModule.baseUrl,
      instanceName: 'baseUrl',
    );
    gh.lazySingleton<_i832.FAQRepository>(() =>
        _i30.FAQRepositoryImpl(faqDatasources: gh<_i873.FAQDatasources>()));
    gh.lazySingleton<_i641.VerificationUsecase>(() => _i641.VerificationUsecase(
        verificationRepository: gh<_i338.LicenseVerificationRepository>()));
    gh.factory<_i787.VerificationBloc>(() => _i787.VerificationBloc(
        verificationUsecase: gh<_i338.VerificationUsecase>()));
    gh.lazySingleton<_i928.AttorneyRepository>(() =>
        _i256.AttorneyRepositoryImpl(
            attorneyDatasource: gh<_i850.AttorneyDatasource>()));
    gh.lazySingleton<_i86.ReferralsRepository>(() =>
        _i843.ReferralsRepositoryImpl(
            referralsDatasource: gh<_i26.ReferralsDatasource>()));
    gh.lazySingleton<_i561.FAQUsecase>(
        () => _i561.FAQUsecase(faqRepository: gh<_i832.FAQRepository>()));
    gh.factory<_i420.FAQBloc>(
        () => _i420.FAQBloc(faqUsecase: gh<_i832.FAQUsecase>()));
    gh.lazySingleton<_i446.AttorneyUsecase>(() => _i446.AttorneyUsecase(
        attorneyRepository: gh<_i928.AttorneyRepository>()));
    gh.lazySingleton<_i492.ReferralsUsecase>(() => _i492.ReferralsUsecase(
        referralsRepository: gh<_i86.ReferralsRepository>()));
    gh.factory<_i489.AttorneyBloc>(
        () => _i489.AttorneyBloc(attorneyUsecase: gh<_i928.AttorneyUsecase>()));
    gh.factory<_i386.ReferralsBloc>(() =>
        _i386.ReferralsBloc(referralsUsecase: gh<_i86.ReferralsUsecase>()));
    return this;
  }
}

class _$APIClientModule extends _i430.APIClientModule {}
