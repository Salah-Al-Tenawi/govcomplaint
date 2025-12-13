
import 'package:get_it/get_it.dart';
import 'package:govcomplaint/core/api/dio_consumer.dart';

final getit = GetIt.instance;

locatorService() {
  getit.registerSingleton<DioConSumer>(DioConSumer());
  // getit.registerSingleton<AuthRemoteDataSourceIM>(
  //     AuthRemoteDataSourceIM(api: getit.get<DioConSumer>()));
  // getit.registerSingleton<AuthLocalDataSourceIm>(AuthLocalDataSourceIm());
  // getit.registerSingleton<AuthRepoIm>(
  //   AuthRepoIm(
  //     authRemoteDataSource: getit.get<AuthRemoteDataSourceIM>(),
  //     authLocalDataSourceIm: getit.get<AuthLocalDataSourceIm>(),
  //   ),
  // );
  // getit.registerSingleton<TripMeCubit>(TripMeCubit(TripMeRepoIm(
  //     tripMeRemoteDataSource:
  //         TripMeRemoteDataSource(api: getit.get<DioConSumer>())))); 



//           getit.registerSingleton<ConversationsRemoteDataSource>(
//     ConversationsRemoteDataSourceIM 
// (api: getit.get<DioConSumer>()),
//   );

//   getit.registerSingleton<ChatRepo>(
//     ChatRepoImpl(remoteDataSource: getit.get<ConversationsRemoteDataSource>()),
//   );
}
