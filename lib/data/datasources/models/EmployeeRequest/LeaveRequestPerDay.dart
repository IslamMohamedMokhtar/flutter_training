import 'AcceptedRequests.dart'; // Ensure this file contains the AcceptedRequests class

class LeaveRequestPerDay {
  final List<AcceptedRequests> acceptedRequests;

  LeaveRequestPerDay({required this.acceptedRequests});

  // Factory method to create an instance from JSON
  factory LeaveRequestPerDay.fromJson(Map<String, dynamic> json) {
    return LeaveRequestPerDay(
      acceptedRequests: (json['AcceptedRequests'] as List<dynamic>)
          .map((e) => AcceptedRequests.fromJson(e))
          .toList(),
    );
  }

  // Convert object to JSON
  Map<String, dynamic> toJson() {
    return {
      'AcceptedRequests': acceptedRequests.map((e) => e.toJson()).toList(),
    };
  }
}
