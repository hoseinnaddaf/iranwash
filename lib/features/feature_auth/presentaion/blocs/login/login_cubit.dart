
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../common/recources/data_state.dart';
import '../../../data/models/login_response.dart';
import '../../../domain/repositories/auth_repository.dart';



part 'login_state.dart';
part 'login_data_status.dart';


class LoginCubit extends Cubit<LoginState> {

    AuthRepository authRepository ;

    LoginCubit(this.authRepository) : super(LoginState(authDataStatus: LoginDataInitial()));


    void checkLogin(username , password ) async {
        emit(state.copyWith(newAuthDataStatus: LoginDataLoading())) ;

        DataState dataState = await authRepository.checkLogin(username , password) ;

        if(dataState is DataSuccess)
        {
            emit(state.copyWith(newAuthDataStatus: LoginDataCompleted(dataState.data))) ;
        }

        else if(dataState is DataFailedValidation)
        {
            emit(state.copyWith(newAuthDataStatus: LoginDataValidationError(dataState.data))) ;
        }
        else if(dataState is DataFailed)
        {
            emit(state.copyWith(newAuthDataStatus: LoginDataError(dataState.error!))) ;
        }
        else
            emit(state.copyWith(newAuthDataStatus: LoginDataInitial())) ;

    }


}
