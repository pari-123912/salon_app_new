enum OtpType { verifyEmail, forgotPassword }

enum UserType { customer, salon }

enum BookingStatus { upcoming, completed, cancelled }

enum RejectBooking {
  scheduleConflict,
  notAvailableForThisService,
  otherReason,
}


enum TransactionHistory{
  pending,
  available
}