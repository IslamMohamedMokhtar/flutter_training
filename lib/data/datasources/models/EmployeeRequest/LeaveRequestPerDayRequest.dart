class LeaveRequestPerDayRequest {
  final String date;

  LeaveRequestPerDayRequest(this.date);

  Map<String, dynamic> toJson() {
    return {"Date": date};
  }
}
