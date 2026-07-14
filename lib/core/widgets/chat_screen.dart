import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/pawlex_colors.dart';
import '../theme/pawlex_theme.dart';
import 'pawlex_feedback.dart';
import 'pawlex_widgets.dart';

class ChatScreen extends StatefulWidget {
  final String contactName;
  final String subtitle;
  final String avatarKind;

  const ChatScreen({
    super.key,
    required this.contactName,
    required this.subtitle,
    this.avatarKind = '',
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<_ChatMessage> _messages = [
    _ChatMessage(
      text: 'I picked up Bella and started the walk. She is excited but settled.',
      time: '9:20 AM',
      isMine: false,
    ),
    _ChatMessage(
      text: 'Thanks. Please avoid the scooter-heavy block near Pine.',
      time: '9:21 AM',
      isMine: true,
    ),
    _ChatMessage(
      text: 'Got it. I will take the quieter Oak route and send a photo after water break.',
      time: '9:22 AM',
      isMine: false,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(text: text, time: 'Just now', isMine: true));
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PawlexColors.bgApp,
      appBar: AppBar(
        backgroundColor: PawlexColors.bgApp,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.chevronLeft, color: PawlexColors.textStrong),
          onPressed: () => Navigator.of(context).pop(),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            Avatar(label: widget.contactName[0], kind: widget.avatarKind, size: 38),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.contactName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PawlexTheme.displayFont.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: PawlexColors.textStrong,
                    ),
                  ),
                  Text(
                    widget.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PawlexTheme.sansFont.copyWith(
                      fontSize: 12,
                      color: PawlexColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Call',
            onPressed: () => PawlexFeedback.showToast(context, 'Preparing secure call...', type: 'info'),
            icon: const Icon(LucideIcons.phone, color: PawlexColors.textStrong),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: PawlexColors.brandSubtle,
                borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
                border: Border.all(color: PawlexColors.teal100),
              ),
              child: Row(
                children: [
                  const Icon(LucideIcons.shieldCheck, size: 18, color: PawlexColors.brandText),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Messages are attached to the visit record for care continuity.',
                      style: PawlexTheme.sansFont.copyWith(
                        fontSize: 12.5,
                        height: 1.3,
                        color: PawlexColors.brandText,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return Align(
                    alignment: message.isMine ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.76),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: message.isMine ? PawlexColors.brand : PawlexColors.bgSurface,
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(PawlexTheme.radiusLG),
                          topRight: const Radius.circular(PawlexTheme.radiusLG),
                          bottomLeft: Radius.circular(message.isMine ? PawlexTheme.radiusLG : PawlexTheme.radiusXS),
                          bottomRight: Radius.circular(message.isMine ? PawlexTheme.radiusXS : PawlexTheme.radiusLG),
                        ),
                        border: Border.all(
                          color: message.isMine ? PawlexColors.brand : PawlexColors.border,
                        ),
                        boxShadow: PawlexTheme.shadowXS,
                      ),
                      child: Column(
                        crossAxisAlignment: message.isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                        children: [
                          Text(
                            message.text,
                            style: PawlexTheme.sansFont.copyWith(
                              fontSize: 14,
                              height: 1.35,
                              color: message.isMine ? Colors.white : PawlexColors.textStrong,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            message.time,
                            style: PawlexTheme.sansFont.copyWith(
                              fontSize: 10.5,
                              color: message.isMine ? Colors.white70 : PawlexColors.textMuted,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(20, 12, 20, MediaQuery.viewInsetsOf(context).bottom + 12),
              decoration: const BoxDecoration(
                color: PawlexColors.bgSurface,
                border: Border(top: BorderSide(color: PawlexColors.border)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      minLines: 1,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText: 'Message care team...',
                        prefixIcon: Icon(LucideIcons.messageCircle, size: 18),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 48,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _send,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                        ),
                      ),
                      child: const Icon(LucideIcons.send, size: 19, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatMessage {
  final String text;
  final String time;
  final bool isMine;

  const _ChatMessage({
    required this.text,
    required this.time,
    required this.isMine,
  });
}
