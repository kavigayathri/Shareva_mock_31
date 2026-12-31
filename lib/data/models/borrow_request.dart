import 'tool_item.dart';

enum RequestStatus { pending, approved, rejected, completed }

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

  BorrowRequest copyWith({RequestStatus? status}) {
    return BorrowRequest(
      id: id,
      tool: tool,
      borrowerName: borrowerName,
      dateRange: dateRange,
      isIncoming: isIncoming,
      status: status ?? this.status,
    );
  }
}
