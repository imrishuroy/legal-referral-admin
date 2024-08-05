// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/authentication/data/datasources/auth_datasource.dart'
    as _i386;
import '../../features/authentication/data/repositories/auth_repo_impl.dart'
    as _i836;
import '../../features/authentication/domain/repositories/auth_repository.dart'
    as _i742;
import '../../features/authentication/domain/usecases/auth_usecase.dart'
    as _i639;
import '../../features/authentication/presentation/bloc/authentication_bloc.dart'
    as _i1038;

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
    gh.factory<_i386.AuthDatasource>(
        () => _i386.AuthDatasource(firebaseAuth: gh<_i59.FirebaseAuth>()));
    gh.lazySingleton<_i742.AuthRepository>(
        () => _i836.AuthRepoImpl(authDataSource: gh<_i386.AuthDatasource>()));
    gh.lazySingleton<_i639.AuthUsecase>(
        () => _i639.AuthUsecase(authRepository: gh<_i742.AuthRepository>()));
    gh.lazySingleton<_i1038.AuthenticationBloc>(
        () => _i1038.AuthenticationBloc(authUseCase: gh<_i639.AuthUsecase>()));
    return this;
  }
}
