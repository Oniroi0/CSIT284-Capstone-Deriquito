class HistoryEntry {
  HistoryEntry({
    required this.id,
    required this.title,
    required this.action,
    required this.time,
  });
 
  final String id;
  final String title;
  final String action;
  final DateTime time;
}