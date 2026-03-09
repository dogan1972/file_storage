import 'package:flutter_storage/model/mymodels.dart';

abstract class LocalStorageService {
  Future<void> verileriKaydet(UserInformation userInformation);

  Future<UserInformation> verileriOku();
}
