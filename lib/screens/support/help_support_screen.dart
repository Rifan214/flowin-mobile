import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/animations/app_haptics.dart';
import '../../core/animations/staggered_reveal.dart';
import '../../core/design_system/flowin_colors.dart';
import '../../core/design_system/flowin_motion.dart';
import '../../core/design_system/flowin_spacing.dart';
import '../../core/design_system/flowin_typography.dart';
import '../../shared/widgets/flowin_button.dart';
import '../../shared/widgets/flowin_toast.dart';
import '../../state/flowin_app_state.dart';
import '../../widgets/flowin_header.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  final TextEditingController _faqSearchCtrl = TextEditingController();
  String _faqQuery = '';
  int? _openQuestionIndex;

  static const List<({String question, String answer, String tag})> _faqs = [
    (
      question: 'Where is my active gallon order?',
      answer:
          'Open the Orders tab and tap Track on any In Progress delivery to view your courier live on the South Jakarta route map and ETA.',
      tag: 'Delivery',
    ),
    (
      question: 'How does empty gallon swap (Refill) work?',
      answer:
          'For Refill SKUs, hand over your clean, uncracked empty 19L gallon of the matching brand when our courier arrives. First-time orders without an empty gallon can choose Starter Kits or 15L Eco PET.',
      tag: 'Refill',
    ),
    (
      question: 'How do refunds and Flowin Pay credits work?',
      answer:
          'Cancelled or adjusted orders paid via Flowin Pay are refunded instantly to your wallet balance. Card or bank transfers settle within 3–5 business days.',
      tag: 'Payment',
    ),
    (
      question: 'Can I pause or change my Auto-Refill delivery slot?',
      answer:
          'Yes! Go to Profile -> Hydration Subscription to review your active plan or adjust your Morning, Afternoon, or Evening drop window.',
      tag: 'Subscription',
    ),
    (
      question: 'How do you guarantee bottle seal & water authenticity?',
      answer:
          'Every gallon is sourced directly from certified Jakarta depots, sanitized in closed-loop chambers, and sealed with tamper-evident caps before dispatch.',
      tag: 'Quality',
    ),
    (
      question: 'What if a gallon seal looks damaged upon arrival?',
      answer:
          'Do not accept a compromised seal. Reject the swap with the courier or message us in Live Chat—we will dispatch a free replacement within 45 minutes.',
      tag: 'Warranty',
    ),
  ];

  @override
  void dispose() {
    _faqSearchCtrl.dispose();
    super.dispose();
  }

  List<({String question, String answer, String tag})> get _filteredFaqs {
    final q = _faqQuery.trim().toLowerCase();
    if (q.isEmpty) return _faqs;
    return _faqs
        .where(
          (f) =>
              f.question.toLowerCase().contains(q) ||
              f.answer.toLowerCase().contains(q) ||
              f.tag.toLowerCase().contains(q),
        )
        .toList();
  }

  void _openLiveChat(BuildContext context) {
    AppHaptics.light();
    final appState =
        context.dependOnInheritedWidgetOfExactType<FlowinScope>()?.notifier;
    final activeOrders =
        appState?.orders.where((o) => o.status == 'In Progress').length ?? 0;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: FlowinColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => _LiveChatSheet(activeOrderCount: activeOrders),
    );
  }

  Future<void> _copyAndToast(
    BuildContext context, {
    required String copyText,
    required String title,
    required String message,
  }) async {
    AppHaptics.light();
    await Clipboard.setData(ClipboardData(text: copyText));
    if (!context.mounted) return;
    FlowinToast.show(
      context,
      title: title,
      message: message,
      type: FlowinToastType.info,
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleFaqs = _filteredFaqs;

    return Scaffold(
      backgroundColor: FlowinColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const FlowinHeader(
              title: 'Help & Support',
              showBackButton: true,
              showNotification: false,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero Concierge Card
                    StaggeredReveal(
                      index: 0,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: FlowinColors.mistSurfaceGradient,
                          borderRadius: FlowinRadii.card,
                          border: Border.all(color: FlowinColors.cyanMist),
                          boxShadow: FlowinShadows.cardSoft,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 46,
                                  height: 46,
                                  decoration: BoxDecoration(
                                    gradient: FlowinColors.oceanGradient,
                                    borderRadius: BorderRadius.circular(14),
                                    boxShadow: FlowinShadows.primaryGlow,
                                  ),
                                  child: const Icon(
                                    Icons.support_agent_rounded,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Hi there, how can we help?',
                                        style: FlowinTypography.titleLarge,
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Hydration concierge online daily • Avg reply < 2 mins',
                                        style: FlowinTypography.caption,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            TextField(
                              controller: _faqSearchCtrl,
                              onChanged: (v) {
                                setState(() {
                                  _faqQuery = v;
                                  _openQuestionIndex = null;
                                });
                              },
                              decoration: InputDecoration(
                                hintText:
                                    'Search FAQs (e.g. refill, refund, seal)...',
                                hintStyle: FlowinTypography.bodyMedium.copyWith(
                                  color: FlowinColors.inkMuted,
                                ),
                                prefixIcon: const Icon(
                                  Icons.search_rounded,
                                  color: FlowinColors.primary,
                                  size: 20,
                                ),
                                suffixIcon: _faqQuery.isNotEmpty
                                    ? IconButton(
                                        onPressed: () {
                                          _faqSearchCtrl.clear();
                                          setState(() => _faqQuery = '');
                                        },
                                        icon: const Icon(
                                          Icons.close_rounded,
                                          size: 18,
                                        ),
                                      )
                                    : null,
                                filled: true,
                                fillColor: FlowinColors.surface,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 12,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: FlowinRadii.input,
                                  borderSide: const BorderSide(
                                    color: FlowinColors.border,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: FlowinRadii.input,
                                  borderSide: const BorderSide(
                                    color: FlowinColors.border,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: FlowinRadii.input,
                                  borderSide: const BorderSide(
                                    color: FlowinColors.primary,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text('Contact Channels', style: FlowinTypography.titleLarge),
                    const SizedBox(height: 10),

                    StaggeredReveal(
                      index: 1,
                      child: _SupportChannelCard(
                        icon: Icons.chat_bubble_outline_rounded,
                        title: 'Live Chat Concierge',
                        subtitle:
                            'Instant assistance with active gallon drops & swaps',
                        badgeText: 'Online',
                        highlighted: true,
                        onTap: () => _openLiveChat(context),
                      ),
                    ),
                    const SizedBox(height: 12),

                    StaggeredReveal(
                      index: 2,
                      child: Row(
                        children: [
                          Expanded(
                            child: _SupportChannelCard(
                              icon: Icons.phone_in_talk_outlined,
                              title: 'Call Support',
                              subtitle: '+62 21-5088-3569',
                              compact: true,
                              onTap: () => _copyAndToast(
                                context,
                                copyText: '+622150883569',
                                title: 'Hotline Number Copied',
                                message:
                                    '+62 21-5088-3569 • Available 07:00–22:00 WIB',
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _SupportChannelCard(
                              icon: Icons.mail_outline_rounded,
                              title: 'Email Support',
                              subtitle: 'care@flowin.id',
                              compact: true,
                              onTap: () => _copyAndToast(
                                context,
                                copyText: 'care@flowin.id',
                                title: 'Support Email Copied',
                                message:
                                    'care@flowin.id • Response within 24 hours',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Frequently Asked Questions',
                          style: FlowinTypography.titleLarge,
                        ),
                        Text(
                          '${visibleFaqs.length} topics',
                          style: FlowinTypography.caption.copyWith(
                            color: FlowinColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    if (visibleFaqs.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: FlowinColors.surface,
                          borderRadius: FlowinRadii.card,
                          border: Border.all(color: FlowinColors.border),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.search_off_rounded,
                              size: 32,
                              color: FlowinColors.inkMuted,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'No matching FAQ topics',
                              style: FlowinTypography.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try another keyword or start a Live Chat with our team.',
                              textAlign: TextAlign.center,
                              style: FlowinTypography.caption,
                            ),
                          ],
                        ),
                      )
                    else
                      ...List.generate(visibleFaqs.length, (i) {
                        final faq = visibleFaqs[i];
                        final isOpen = _openQuestionIndex == i;
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: i == visibleFaqs.length - 1 ? 0 : 10,
                          ),
                          child: _FaqAccordionTile(
                            question: faq.question,
                            answer: faq.answer,
                            tag: faq.tag,
                            isOpen: isOpen,
                            onTap: () {
                              AppHaptics.light();
                              setState(() {
                                _openQuestionIndex = isOpen ? null : i;
                              });
                            },
                          ),
                        );
                      }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SupportChannelCard extends StatelessWidget {
  const _SupportChannelCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.highlighted = false,
    this.compact = false,
    this.badgeText,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool highlighted;
  final bool compact;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: FlowinRadii.card,
      child: InkWell(
        onTap: onTap,
        borderRadius: FlowinRadii.card,
        child: Ink(
          padding: EdgeInsets.all(compact ? 14 : 16),
          decoration: BoxDecoration(
            gradient: highlighted ? FlowinColors.oceanGradient : null,
            color: highlighted ? null : FlowinColors.surface,
            borderRadius: FlowinRadii.card,
            border: Border.all(
              color: highlighted
                  ? Colors.transparent
                  : FlowinColors.border.withValues(alpha: 0.9),
            ),
            boxShadow:
                highlighted ? FlowinShadows.primaryGlow : FlowinShadows.cardSoft,
          ),
          child: compact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: FlowinColors.cyanMist,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(
                        icon,
                        color: FlowinColors.primary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FlowinTypography.titleMedium.copyWith(
                        fontSize: 14,
                        color: FlowinColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FlowinTypography.caption.copyWith(
                        fontSize: 11.5,
                        color: FlowinColors.inkSecondary,
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: highlighted
                            ? Colors.white.withValues(alpha: 0.2)
                            : FlowinColors.cyanMist,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        icon,
                        color: highlighted ? Colors.white : FlowinColors.primary,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: FlowinTypography.titleMedium.copyWith(
                                    fontSize: 15,
                                    color: highlighted
                                        ? Colors.white
                                        : FlowinColors.ink,
                                  ),
                                ),
                              ),
                              if (badgeText != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.22),
                                    borderRadius: FlowinRadii.fullPill,
                                  ),
                                  child: Text(
                                    badgeText!,
                                    style: FlowinTypography.caption.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 10.5,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            subtitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: FlowinTypography.caption.copyWith(
                              fontSize: 12,
                              color: highlighted
                                  ? Colors.white.withValues(alpha: 0.88)
                                  : FlowinColors.inkSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: highlighted ? Colors.white : FlowinColors.inkMuted,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _FaqAccordionTile extends StatelessWidget {
  const _FaqAccordionTile({
    required this.question,
    required this.answer,
    required this.tag,
    required this.isOpen,
    required this.onTap,
  });

  final String question;
  final String answer;
  final String tag;
  final bool isOpen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final duration = FlowinMotion.resolve(context, FlowinDurations.fast);

    return Material(
      color: FlowinColors.surface,
      borderRadius: FlowinRadii.card,
      child: InkWell(
        onTap: onTap,
        borderRadius: FlowinRadii.card,
        child: AnimatedContainer(
          duration: duration,
          padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
          decoration: BoxDecoration(
            borderRadius: FlowinRadii.card,
            border: Border.all(
              color: isOpen ? FlowinColors.primary : FlowinColors.border,
            ),
            boxShadow: FlowinShadows.cardSoft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: FlowinColors.cyanMist,
                      borderRadius: FlowinRadii.fullPill,
                    ),
                    child: Text(
                      tag,
                      style: FlowinTypography.caption.copyWith(
                        color: FlowinColors.primary,
                        fontWeight: FontWeight.w700,
                        fontSize: 10.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      question,
                      style: FlowinTypography.titleMedium.copyWith(
                        fontSize: 13.5,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: isOpen ? 0.5 : 0.0,
                    duration: duration,
                    child: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: FlowinColors.inkSecondary,
                    ),
                  ),
                ],
              ),
              AnimatedSize(
                duration: duration,
                curve: Curves.easeOutCubic,
                child: isOpen
                    ? Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Text(
                          answer,
                          style: FlowinTypography.bodyMedium.copyWith(
                            height: 1.45,
                          ),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LiveChatSheet extends StatefulWidget {
  const _LiveChatSheet({required this.activeOrderCount});

  final int activeOrderCount;

  @override
  State<_LiveChatSheet> createState() => _LiveChatSheetState();
}

class _LiveChatSheetState extends State<_LiveChatSheet> {
  final TextEditingController _msgCtrl = TextEditingController();
  final ScrollController _chatScrollCtrl = ScrollController();
  late final List<({bool isUser, String text})> _messages = [
    (
      isUser: false,
      text: widget.activeOrderCount > 0
          ? 'Hi! I am Flowin Concierge. You currently have ${widget.activeOrderCount} active delivery in progress. How can I assist?'
          : 'Hi! I am Flowin Concierge. Ask about refill swaps, delivery slots, or product recommendations!',
    ),
  ];

  @override
  void dispose() {
    _msgCtrl.dispose();
    _chatScrollCtrl.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (!mounted || !_chatScrollCtrl.hasClients) return;
    final target = _chatScrollCtrl.position.maxScrollExtent;
    if (FlowinMotion.isReduced(context)) {
      _chatScrollCtrl.jumpTo(target);
    } else {
      _chatScrollCtrl.animateTo(
        target,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _sendTopic(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    AppHaptics.light();
    setState(() {
      _messages.add((isUser: true, text: trimmed));
      _messages.add((
        isUser: false,
        text:
            'Got it! Our South Jakarta dispatch team has noted: "$trimmed". For demo purposes this is an offline concierge simulation.',
      ));
      _msgCtrl.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 14, 20, 20 + bottomInset),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: FlowinColors.border,
                  borderRadius: FlowinRadii.fullPill,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    gradient: FlowinColors.oceanGradient,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.support_agent_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flowin Live Concierge',
                        style: FlowinTypography.titleMedium,
                      ),
                      Text(
                        'Frontend Simulation • Instant Response',
                        style: FlowinTypography.caption,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                'Check courier ETA',
                'Gallon swap policy',
                'Change delivery slot',
              ].map((topic) {
                return ActionChip(
                  label: Text(topic, style: FlowinTypography.caption),
                  backgroundColor: FlowinColors.cyanMist,
                  side: BorderSide.none,
                  onPressed: () => _sendTopic(topic),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 210),
              child: SingleChildScrollView(
                key: const ValueKey('live_chat_scroll'),
                controller: _chatScrollCtrl,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var idx = 0; idx < _messages.length; idx++) ...[
                      if (idx > 0) const SizedBox(height: 8),
                      Align(
                        alignment: _messages[idx].isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: _messages[idx].isUser
                                ? FlowinColors.primary
                                : FlowinColors.background,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            _messages[idx].text,
                            style: FlowinTypography.bodyMedium.copyWith(
                              fontSize: 13,
                              color: _messages[idx].isUser
                                  ? Colors.white
                                  : FlowinColors.ink,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _msgCtrl,
                    onSubmitted: _sendTopic,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      hintStyle: FlowinTypography.caption,
                      filled: true,
                      fillColor: FlowinColors.background,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: FlowinRadii.input,
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FlowinButton(
                  label: 'Send',
                  expand: false,
                  height: 44,
                  onPressed: () => _sendTopic(_msgCtrl.text),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
