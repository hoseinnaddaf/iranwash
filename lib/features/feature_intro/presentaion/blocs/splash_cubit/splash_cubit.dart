import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../domain/repositories/splash_repository.dart';


part 'connection_status.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {

  SplashRepository splashRepository  ;


  SplashCubit(this.splashRepository) : super(SplashState(connectionStatus: ConnectionInitial()));



  void checkConnectionEvent() async{
    emit(state.copyWith(newConnectionStatus: ConnectionInitial())) ;

    bool isConnect =  await splashRepository.checkConnectivity() ;

    if(isConnect)
    {
      emit(state.copyWith(newConnectionStatus: ConnectionOn())) ;
    }
    else
    {
      emit(state.copyWith(newConnectionStatus: ConnectionOff())) ;
    }
  }
}
