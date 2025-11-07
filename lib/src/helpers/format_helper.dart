import 'package:intl/intl.dart';

class FormattingHelper {
  static String getFormattedAmount({required double amount}){
    return NumberFormat('#,##0').format(amount);
  }

  static String getFormattedDate({required DateTime timestamp}){
    return DateFormat('MMM dd, yyyy HH:mm').format(timestamp);
  }

  static String getRewardFormattedDate(DateTime date){
    return '${date.day}/${date.month}/${date.year}';
  }

  static String getNotificationFormattedTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }
}