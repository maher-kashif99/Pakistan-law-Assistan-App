import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show debugPrint, kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/services/firebase_service.dart';
import '../../../providers/app_providers.dart';
import '../../../models/chat.dart';

/// Connection state of the AI model, shown in the app bar.
enum _ModelStatus { unknown, online, offline }

class AILegalAssistantScreen extends ConsumerStatefulWidget {
  const AILegalAssistantScreen({super.key});

  @override
  ConsumerState<AILegalAssistantScreen> createState() =>
      _AILegalAssistantScreenState();
}

class _AILegalAssistantScreenState
    extends ConsumerState<AILegalAssistantScreen> {
  static const List<String> _suggestedQuestions = [
    'How to file for divorce in Pakistan?',
    'What are my property inheritance rights?',
    'How to get bail after arrest?',
    'Steps to register a company',
    'How to file a tax return?',
  ];

  static const int _maxInputLength = 1000;

  static final RegExp _firstStrongLetter = RegExp(
    r'[A-Za-z\u0600-\u06FF\u0750-\u077F]',
  );
  static final RegExp _rtlLetter = RegExp(r'[\u0600-\u06FF\u0750-\u077F]');

  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];

  /// Ids of assistant messages that came from the offline fallback.
  final Set<String> _offlineMessageIds = {};

  bool _isTyping = false;
  bool _inputIsRtl = false;
  int _idCounter = 0;
  _ModelStatus _modelStatus = _ModelStatus.unknown;

  @override
  void initState() {
    super.initState();
    _addWelcomeMessage();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String _newId() => '${DateTime.now().microsecondsSinceEpoch}_${_idCounter++}';

  /// True when the first letter of [text] belongs to a right-to-left script.
  static bool _isRtl(String text) {
    final match = _firstStrongLetter.firstMatch(text);
    return match != null && _rtlLetter.hasMatch(match.group(0)!);
  }

  void _addWelcomeMessage() {
    _messages.add(
      ChatMessage(
        id: 'welcome',
        conversationId: 'ai_assistant',
        senderId: 'ai',
        senderName: 'Legal Assistant',
        type: MessageType.text,
        content:
            'Assalam-o-Alaikum! I\'m your AI Legal Assistant. I can help you understand Pakistani laws, legal procedures, and guide you to the right resources. What would you like to know about?',
        status: MessageStatus.read,
        sentAt: DateTime.now(),
      ),
    );
  }

  /// Saves a chat message to the backend. A failure here must never break or
  /// block the conversation, so errors are only logged in debug builds.
  Future<void> _persistMessage(String role, String content) async {
    try {
      await FirebaseService.saveChatMessage(role, content);
    } catch (e) {
      if (kDebugMode) debugPrint('Could not save chat message: $e');
    }
  }

  Future<void> _sendMessage([String? presetText]) async {
    // Ignore taps while a reply is still being generated.
    if (_isTyping) return;

    final text = (presetText ?? _messageController.text).trim();
    if (text.isEmpty) return;

    final userMessage = ChatMessage(
      id: _newId(),
      conversationId: 'ai_assistant',
      senderId: 'user',
      senderName: 'You',
      type: MessageType.text,
      content: text,
      status: MessageStatus.sent,
      sentAt: DateTime.now(),
    );

    setState(() {
      _messages.add(userMessage);
      _messageController.clear();
      _inputIsRtl = false;
      _isTyping = true;
    });
    _scrollToBottom();

    unawaited(_persistMessage('user', text));

    String replyText;
    bool fromModel = false;
    try {
      final response = await ref
          .read(aiLegalServiceProvider)
          .generateLegalResponse(text);
      replyText = response.content;
      fromModel = response.fromModel;
    } catch (e) {
      if (kDebugMode) debugPrint('AI request failed: $e');
      replyText =
          'Sorry, something went wrong while preparing the answer. Please try again.';
    }

    if (!mounted) return;

    final replyId = _newId();
    setState(() {
      _modelStatus = fromModel ? _ModelStatus.online : _ModelStatus.offline;
      if (!fromModel) _offlineMessageIds.add(replyId);
      _messages.add(
        ChatMessage(
          id: replyId,
          conversationId: 'ai_assistant',
          senderId: 'ai',
          senderName: 'Legal Assistant',
          type: MessageType.text,
          content: replyText,
          status: MessageStatus.read,
          sentAt: DateTime.now(),
        ),
      );
      _isTyping = false;
    });
    _scrollToBottom();

    unawaited(_persistMessage('assistant', replyText));
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: AppDimensions.animationMedium,
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _showAttachHint() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Use the Document Scanner to analyze a document.'),
        ),
      );
  }

  String get _statusLabel {
    switch (_modelStatus) {
      case _ModelStatus.unknown:
        return 'Ready to help';
      case _ModelStatus.online:
        return 'AI model online';
      case _ModelStatus.offline:
        return 'Offline mode \u2022 basic guidance';
    }
  }

  Color get _statusColor {
    switch (_modelStatus) {
      case _ModelStatus.unknown:
        return const Color(0xFFBFE3CF);
      case _ModelStatus.online:
        return const Color(0xFF7ED3A5);
      case _ModelStatus.offline:
        return const Color(0xFFF2C94C);
    }
  }

  @override
  Widget build(BuildContext context) {
    final showSuggestions = _messages.length == 1 && !_isTyping;
    final itemCount =
        _messages.length + (showSuggestions ? 1 : 0) + (_isTyping ? 1 : 0);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: const Color(0xFF013D22),
        foregroundColor: Colors.white,
        flexibleSpace: const DecoratedBox(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/home_flag_bg.png'),
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
            ),
          ),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFE8A0), Color(0xFFD4A017)],
                ),
                border: Border.all(color: const Color(0xFFFFE8A0)),
              ),
              child: const Icon(
                Icons.smart_toy,
                color: Color(0xFF013D22),
                size: 20,
              ),
            ),
            const SizedBox(width: AppDimensions.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'AI Legal Assistant',
                    style: AppTextStyles.titleMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          _statusLabel,
                          style: AppTextStyles.caption.copyWith(
                            color: _statusColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => context.push('/dashboard/legal-categories'),
            icon: const Icon(Icons.category_outlined, color: Color(0xFFF2C94C)),
            tooltip: 'Legal Categories',
          ),
          IconButton(
            onPressed: () => context.push('/lawyers'),
            icon: const Icon(Icons.balance_outlined, color: Color(0xFFF2C94C)),
            tooltip: 'Find Lawyers',
          ),
        ],
      ),
      body: Column(
        children: [
          // Permanent disclaimer.
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            padding: const EdgeInsets.all(AppDimensions.space3),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3D6),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFD4A017).withValues(alpha: 0.55),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.info_outline,
                  color: Color(0xFFB45309),
                  size: 18,
                ),
                const SizedBox(width: AppDimensions.space2),
                Expanded(
                  child: Text(
                    'AI responses are informational, not legal advice. Consult a lawyer for specific matters.',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: const Color(0xFF7A4A00),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(
                AppDimensions.screenPaddingHorizontal,
              ),
              itemCount: itemCount,
              itemBuilder: (context, index) {
                if (index < _messages.length) {
                  return _buildMessage(_messages[index]);
                }
                if (showSuggestions && index == _messages.length) {
                  return _buildSuggestions();
                }
                return _buildTypingIndicator();
              },
            ),
          ),
          _buildInputBar(),
        ],
      ),
    );
  }

  /// Suggested questions live inside the list, so the screen can scroll and
  /// never overflows when the keyboard is open on small devices.
  Widget _buildSuggestions() {
    const icons = [
      Icons.groups,
      Icons.home_outlined,
      Icons.lock_open_outlined,
      Icons.business_outlined,
      Icons.receipt_long_outlined,
    ];
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Suggested Questions',
            style: AppTextStyles.titleMedium.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 6, bottom: 14),
            width: 56,
            height: 3,
            decoration: BoxDecoration(
              color: const Color(0xFFD4A017),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          for (var i = 0; i < _suggestedQuestions.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  onTap: () => _sendMessage(_suggestedQuestions[i]),
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 13,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFFD4A017).withValues(alpha: 0.55),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: AppColors.softMint,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            icons[i % icons.length],
                            color: AppColors.primaryGreen,
                            size: 19,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _suggestedQuestions[i],
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right,
                          color: Color(0xFFD4A017),
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
      decoration: const BoxDecoration(
        color: AppColors.cardBackground,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            IconButton(
              onPressed: _showAttachHint,
              icon: const Icon(Icons.attach_file, color: Color(0xFFB45309)),
              tooltip: 'Analyze a document',
            ),
            Expanded(
              child: TextField(
                controller: _messageController,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontFamily: _inputIsRtl ? 'NotoNastaliqUrdu' : null,
                  height: _inputIsRtl ? 2.0 : null,
                ),
                cursorColor: AppColors.primaryGreen,
                textDirection: _inputIsRtl
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                minLines: 1,
                maxLines: 5,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.send,
                textCapitalization: TextCapitalization.sentences,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(_maxInputLength),
                ],
                onChanged: (value) {
                  final rtl = _isRtl(value);
                  if (rtl != _inputIsRtl) setState(() => _inputIsRtl = rtl);
                },
                onSubmitted: (_) => _sendMessage(),
                decoration: InputDecoration(
                  hintText: 'Ask a legal question...',
                  hintStyle: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textHint,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusRound,
                    ),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: AppColors.surfaceVariant,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.space4,
                    vertical: AppDimensions.space2,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppDimensions.space2),
            IconButton(
              onPressed: _isTyping ? null : () => _sendMessage(),
              tooltip: 'Send message',
              style: IconButton.styleFrom(
                backgroundColor: const Color(0xFFF2C94C),
                foregroundColor: const Color(0xFF013D22),
                disabledBackgroundColor: AppColors.divider,
                disabledForegroundColor: AppColors.textTertiary,
              ),
              icon: const Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }

  TextStyle _messageStyle({required bool isUser, required bool rtl}) {
    final base = AppTextStyles.bodyMedium.copyWith(
      color: isUser ? AppColors.textOnPrimary : AppColors.textPrimary,
    );
    // Nastaliq needs generous line height to avoid clipped letters.
    return rtl
        ? base.copyWith(fontFamily: 'NotoNastaliqUrdu', height: 2.0)
        : base;
  }

  Widget _buildMessage(ChatMessage message) {
    final isUser = message.senderId == 'user';
    final rtl = _isRtl(message.content);
    final isOffline = !isUser && _offlineMessageIds.contains(message.id);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space4),
      child: Row(
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: const Color(0xFFD4A017)),
              ),
              child: const Icon(
                Icons.balance,
                color: Color(0xFFB45309),
                size: 17,
              ),
            ),
            const SizedBox(width: AppDimensions.space2),
          ],
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.75,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.space4,
                vertical: AppDimensions.space3,
              ),
              decoration: BoxDecoration(
                color: isUser
                    ? AppColors.primaryGreen
                    : AppColors.cardBackground,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(AppDimensions.radiusLarge),
                  topRight: const Radius.circular(AppDimensions.radiusLarge),
                  bottomLeft: Radius.circular(
                    isUser
                        ? AppDimensions.radiusLarge
                        : AppDimensions.radiusSmall,
                  ),
                  bottomRight: Radius.circular(
                    isUser
                        ? AppDimensions.radiusSmall
                        : AppDimensions.radiusLarge,
                  ),
                ),
                border: isUser
                    ? null
                    : Border.all(
                        color: const Color(0xFFD4A017).withValues(alpha: 0.6),
                      ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isUser)
                    Text(
                      message.senderName,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.primaryGreen,
                      ),
                    ),
                  // Selectable so users can copy answers.
                  SelectableText(
                    message.content,
                    textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
                    style: _messageStyle(isUser: isUser, rtl: rtl),
                  ),
                  if (isOffline) ...[
                    const SizedBox(height: AppDimensions.space1),
                    Text(
                      'Offline guidance',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                  const SizedBox(height: AppDimensions.space1),
                  Text(
                    TimeOfDay.fromDateTime(
                      message.sentAt ?? DateTime.now(),
                    ).format(context),
                    style: AppTextStyles.caption.copyWith(
                      color: isUser
                          ? AppColors.textOnPrimary.withValues(alpha: 0.75)
                          : AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: AppDimensions.space2),
            const CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.primaryGreen,
              child: Icon(
                Icons.person,
                color: AppColors.textOnPrimary,
                size: 16,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: const Color(0xFFD4A017)),
            ),
            child: const Icon(
              Icons.balance,
              color: Color(0xFFB45309),
              size: 17,
            ),
          ),
          const SizedBox(width: AppDimensions.space2),
          Semantics(
            label: 'Assistant is typing',
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.space4,
                vertical: AppDimensions.space3,
              ),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppDimensions.radiusLarge),
                  topRight: Radius.circular(AppDimensions.radiusLarge),
                  bottomLeft: Radius.circular(AppDimensions.radiusSmall),
                  bottomRight: Radius.circular(AppDimensions.radiusLarge),
                ),
                border: Border.all(
                  color: const Color(0xFFD4A017).withValues(alpha: 0.6),
                ),
              ),
              child: const _TypingDots(),
            ),
          ),
        ],
      ),
    );
  }
}

/// Three dots that pulse in sequence while the assistant prepares an answer.
class _TypingDots extends StatefulWidget {
  const _TypingDots();

  @override
  State<_TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<_TypingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final phase = (_controller.value - index * 0.2) % 1.0;
            final pulse = (math.sin(phase * 2 * math.pi) + 1) / 2;
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: AppColors.primaryGreen.withValues(
                  alpha: 0.3 + 0.7 * pulse,
                ),
                shape: BoxShape.circle,
              ),
            );
          }),
        );
      },
    );
  }
}
