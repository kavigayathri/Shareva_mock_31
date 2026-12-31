import '../mock/mock_data.dart';
import '../models/borrow_request.dart';

class RequestRepository {
  List<BorrowRequest> getAll() =>
      List<BorrowRequest>.unmodifiable(MockData.requests);

  List<BorrowRequest> getByStatus(RequestStatus status) =>
      MockData.requests.where((r) => r.status == status).toList();

  List<BorrowRequest> getIncoming() =>
      MockData.requests.where((r) => r.isIncoming).toList();
}
