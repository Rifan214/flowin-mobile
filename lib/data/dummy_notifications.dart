import 'package:flutter/material.dart';

import '../models/notification_model.dart';

const List<NotificationModel> dummyNotifications = [
  NotificationModel(
    title: 'Driver Assigned',
    message:
        'Alex Rivera is assigned to your delivery #FW-8832. Estimated arrival in 18 mins.',
    time: '10:42 AM',
    icon: Icons.local_shipping_rounded,
    isToday: true,
  ),
  NotificationModel(
    title: 'Order Confirmed',
    message:
        'Your order for 2x Galon Aqua Refill 19L has been verified at Kemang Depot.',
    time: '09:15 AM',
    icon: Icons.check_circle_rounded,
    isToday: true,
  ),
  NotificationModel(
    title: 'Auto-Refill Reminder',
    message:
        'Your Weekly Hydration Plan next drop is scheduled for tomorrow morning (08:00 - 11:00).',
    time: '08:00 AM',
    icon: Icons.autorenew_rounded,
    isToday: true,
  ),
  NotificationModel(
    title: 'Payment Successful',
    message:
        'Payment of Rp 158.000 via Flowin Pay for order #FW-8810 was processed.',
    time: 'Yesterday',
    icon: Icons.credit_card_rounded,
    isToday: false,
  ),
  NotificationModel(
    title: 'Empty Bottles Collected',
    message:
        'We successfully picked up 3 empty sanitized 19L gallons from your doorstep.',
    time: 'Yesterday',
    icon: Icons.recycling_rounded,
    isToday: false,
  ),
  NotificationModel(
    title: 'Flowin Pay Cashback',
    message:
        'You earned Rp 5.000 hydration credit from completing 5 closed-loop bottle swaps.',
    time: '2 days ago',
    icon: Icons.account_balance_wallet_rounded,
    isToday: false,
  ),
  NotificationModel(
    title: 'New Alkaline Stock Ready',
    message:
        'Pristine 8+ and Flowin Alkaline Pro 19L are now stocked at South Jakarta depots.',
    time: '4 days ago',
    icon: Icons.water_drop_rounded,
    isToday: false,
  ),
  NotificationModel(
    title: 'Support Ticket Resolved',
    message:
        'Your inquiry regarding evening delivery slot adjustment has been completed.',
    time: '1 week ago',
    icon: Icons.support_agent_rounded,
    isToday: false,
  ),
];
