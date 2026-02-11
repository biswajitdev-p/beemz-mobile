library data;

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'data.config.dart';

export 'src/database/database.dart';
export 'src/model/model.dart';
export 'src/pref/app_pref.dart';
export 'src/repository/repository.dart';
export 'src/service/service.dart';
export 'src/socket/socket.dart';

@InjectableInit(
    initializerName: r'$intiDependencies', preferRelativeImports: false, asExtension: false)
Future<GetIt> intiDependencies(GetIt getInstance) => $intiDependencies(getInstance);
