import 'tool_item.dart';

enum RequestStatus { pending, approved, returned }

class BorrowRequest {
  final String id;
  final ToolItem tool;
  final String borrowerName;
  final String dateRange;
  final bool isIncoming;
  final RequestStatus status;

  const BorrowRequest({
    required this.id,
    required this.tool,
    required this.borrowerName,
    required this.dateRange,
    required this.isIncoming,
    required this.status,
  });
}
