import 'package:happyn/core/providers/organizer_dashboard_provider.dart';
import 'package:happyn/core/providers/payout_provider.dart';

OrganizerEventStat financeEvent({
  String title = 'Courtside',
  bool isPaid = false,
  int net = 0,
  int tickets = 4,
  int scanned = 0,
  String status = 'no_scans',
}) => OrganizerEventStat(
  eventId: title,
  title: title,
  imageUrl: null,
  startDate: DateTime(2026, 12, 20),
  endDate: DateTime(2026, 12, 20, 22),
  paidAt: status == 'paid' ? DateTime(2026, 12, 28) : null,
  isPaid: isPaid,
  netCents: net,
  ticketsSold: tickets,
  scanned: scanned,
  payoutStatus: status,
  payoutDaysLeft: 7,
);

final freeFinanceEvents = [
  financeEvent(),
  financeEvent(title: 'After Glow', tickets: 1),
  financeEvent(title: 'RobotLab', tickets: 1),
];
const readyFinanceAccount = PayoutAccount(
  hasAccount: true,
  transfersEnabled: true,
  payoutsEnabled: true,
  detailsSubmitted: true,
  blocked: false,
);
PayoutLine financePayout({
  String status = 'pending',
  int net = 1800,
  int gross = 2000,
}) => PayoutLine(
  eventId: 'paid-demo',
  eventTitle: 'Live Music',
  grossCents: gross,
  withheldCents: net == 0 ? gross : 0,
  stripeFeeCents: 100,
  platformFeeCents: 100,
  netCents: net,
  status: status,
  eligibleAt: DateTime(2026, 12, 28),
  paidAt: status == 'paid' ? DateTime(2026, 12, 28) : null,
);
