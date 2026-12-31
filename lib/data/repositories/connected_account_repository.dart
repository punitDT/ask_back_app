import 'package:ask_back_app/domain/models/connected_account.dart';
import 'package:async/async.dart';

abstract class ConnectedAccountRepository {
  Future<List<ConnectedAccount>> getAll();
  Future<void> upsert(ConnectedAccount account);
  Future<void> remove(String id);
}

class LocalConnectedAccountRepository implements ConnectedAccountRepository {
  @override
  Future<List<ConnectedAccount>> getAll() async {
    return [];
  }

  @override
  Future<void> upsert(ConnectedAccount account) async {
    // TODO: Implement Hive box write
  }

  @override
  Future<void> remove(String id) async {
    // TODO: Implement Hive box delete
  }
}
