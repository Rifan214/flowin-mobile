import '../models/subscription_plan.dart';

const List<SubscriptionPlan> dummySubscriptions = [
  SubscriptionPlan(
    title: 'Weekly',
    price: 75000,
    description:
        'Perfect for active households staying consistently hydrated.',
    features: [
      '4 deliveries per month',
      'Priority delivery window',
      'Free express delivery',
    ],
  ),
  SubscriptionPlan(
    title: 'Bi-Weekly',
    price: 90000,
    description: 'A balanced approach for steady home & studio refreshment.',
    badge: 'Most Popular',
    isPopular: true,
    features: [
      '2 deliveries per month',
      'Standard delivery',
      'Free sanitized gallon swap',
    ],
  ),
  SubscriptionPlan(
    title: 'Monthly',
    price: 100000,
    description: 'Ideal for bulk stocking or low-volume apartment needs.',
    badge: 'Save 20% on bulk',
    features: [
      '1 bulk delivery per month',
      'Flexible scheduling',
      'Dedicated depot stock',
    ],
  ),
];
