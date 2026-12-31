import '../mock/mock_data.dart';
import '../models/tool_item.dart';

class ToolRepository {
  List<ToolItem> getAllTools() => List<ToolItem>.unmodifiable(MockData.tools);

  List<ToolItem> getAvailableTools() =>
      MockData.tools.where((t) => t.isAvailable).toList();

  List<ToolItem> searchTools(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return getAllTools();
    return MockData.tools.where((tool) {
      return tool.name.toLowerCase().contains(q) ||
          tool.category.toLowerCase().contains(q) ||
          tool.owner.neighborhood.toLowerCase().contains(q);
    }).toList();
  }
}
