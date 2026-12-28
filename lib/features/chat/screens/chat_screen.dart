import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../models/chat.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String conversationId;

  const ChatScreen({super.key, required this.conversationId});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  List<ChatMessage> _messages = [];
  String _contactName = 'Contact';
  String? _contactImageUrl;
  bool _isOnline = true;
  String? _linkedCaseId;

  @override
  void initState() {
    super.initState();
    _loadConversation();
  }

  void _loadConversation() {
    final isSupport = widget.conversationId == 'support';

    if (isSupport) {
      _contactName = 'Support Team';
      _isOnline = true;
    } else {
      _contactName = 'Barrister Ahmed Hassan';
      _isOnline = true;
      _linkedCaseId = 'case_124';
    }

    _messages = [
      ChatMessage(
        id: '1',
        conversationId: widget.conversationId,
        senderId: isSupport ? 'support' : 'lawyer_1',
        senderName: _contactName,
        type: MessageType.text,
        content: isSupport
            ? 'Hello! How can I assist you today?'
            : 'Assalam-o-Alaikum! I\'ve reviewed your case documents. Let\'s discuss the next steps.',
        status: MessageStatus.read,
        sentAt: DateTime.now().subtract(const Duration(minutes: 30)),
      ),
      ChatMessage(
        id: '2',
        conversationId: widget.conversationId,
        senderId: 'user',
        senderName: 'You',
        type: MessageType.text,
        content: isSupport
            ? 'I\'m having trouble with document upload'
            : 'Wa Alaikum Assalam. Yes, please go ahead.',
        status: MessageStatus.read,
        sentAt: DateTime.now().subtract(const Duration(minutes: 25)),
      ),
      ChatMessage(
        id: '3',
        conversationId: widget.conversationId,
        senderId: isSupport ? 'support' : 'lawyer_1',
        senderName: _contactName,
        type: MessageType.text,
        content: isSupport
            ? 'I can help with that. What type of document are you trying to upload?'
            : 'The opposing party has filed a reply. We need to submit our rejoinder within 14 days.',
        status: MessageStatus.read,
        sentAt: DateTime.now().subtract(const Duration(minutes: 20)),
      ),
    ];
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    final messageId = DateTime.now().millisecondsSinceEpoch.toString();
    final message = ChatMessage(
      id: messageId,
      conversationId: widget.conversationId,
      senderId: 'user',
      senderName: 'You',
      type: MessageType.text,
      content: text,
      status: MessageStatus.sending,
      sentAt: DateTime.now(),
    );

    setState(() {
      _messages.add(message);
      _messageController.clear();
    });
    _scrollToBottom();

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        _updateMessageStatus(messageId, MessageStatus.sent);
      }
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        _updateMessageStatus(messageId, MessageStatus.delivered);
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _updateMessageStatus(messageId, MessageStatus.read);
      }
    });
  }

  void _updateMessageStatus(String messageId, MessageStatus newStatus) {
    setState(() {
      final index = _messages.indexWhere((m) => m.id == messageId);
      if (index != -1) {
        _messages[index] = _messages[index].copyWith(status: newStatus);
      }
    });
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.softMint,
              backgroundImage: _contactImageUrl != null
                  ? NetworkImage(_contactImageUrl!)
                  : null,
              child: _contactImageUrl == null
                  ? Text(
                      _contactName[0],
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.primaryGreen,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: AppDimensions.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_contactName, style: AppTextStyles.labelLarge),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _isOnline
                              ? AppColors.success
                              : AppColors.textTertiary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _isOnline ? 'Online' : 'Offline',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.textTertiary,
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
            onPressed: () => _showCallOptions(),
            icon: const Icon(Icons.call_outlined),
            tooltip: 'Call',
          ),
          IconButton(
            onPressed: () => _showMoreOptions(),
            icon: const Icon(Icons.more_vert),
            tooltip: 'More',
          ),
        ],
      ),
      body: Column(
        children: [
          if (_linkedCaseId != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppDimensions.space3),
              color: AppColors.infoLight,
              child: Row(
                children: [
                  const Icon(
                    Icons.folder_outlined,
                    color: AppColors.info,
                    size: 18,
                  ),
                  const SizedBox(width: AppDimensions.space2),
                  Text(
                    'Linked to Case #00124',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.info,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () =>
                        context.push('/cases/details/$_linkedCaseId'),
                    child: Text('View Case', style: AppTextStyles.linkSmall),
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
              itemCount: _messages.length,
              itemBuilder: (context, index) =>
                  _buildMessage(_messages[index], index),
            ),
          ),

          Container(
            padding: const EdgeInsets.all(
              AppDimensions.screenPaddingHorizontal,
            ),
            decoration: const BoxDecoration(
              color: AppColors.cardBackground,
              border: Border(top: BorderSide(color: AppColors.divider)),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  IconButton(
                    onPressed: _showAttachOptions,
                    icon: const Icon(
                      Icons.attach_file,
                      color: AppColors.textTertiary,
                    ),
                    tooltip: 'Attach File',
                  ),
                  IconButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
                    icon: const Icon(
                      Icons.camera_alt_outlined,
                      color: AppColors.textTertiary,
                    ),
                    tooltip: 'Camera',
                  ),
                  Expanded(
                    child: TextField(
style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
                      cursorColor: AppColors.primaryGreen,
                                            controller: _messageController,
                      maxLines: null,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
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
                    onPressed: _sendMessage,
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessage(ChatMessage message, int index) {
    final isUser = message.senderId == 'user';
    final prevSentAt = index > 0 ? _messages[index - 1].sentAt : null;
    final currSentAt = message.sentAt;
    final showTime =
        index == 0 ||
        (prevSentAt != null &&
            currSentAt != null &&
            prevSentAt.difference(currSentAt).inMinutes.abs() > 5);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space3),
      child: Row(
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.softMint,
              backgroundImage: _contactImageUrl != null
                  ? NetworkImage(_contactImageUrl!)
                  : null,
              child: _contactImageUrl == null
                  ? Text(
                      _contactName[0],
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.primaryGreen,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: AppDimensions.space2),
          ],
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.space3,
                vertical: AppDimensions.space2,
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
                    : Border.all(color: AppColors.borderLight),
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
                  Text(
                    message.content,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: isUser ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space1),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (showTime && currSentAt != null)
                        Text(
                          _formatTime(currSentAt),
                          style: AppTextStyles.caption.copyWith(
                            color: isUser
                                ? Colors.white70
                                : AppColors.textTertiary,
                          ),
                        ),
                      if (isUser && showTime) ...[
                        const SizedBox(width: AppDimensions.space2),
                        Icon(
                          _getStatusIcon(message.status),
                          size: 12,
                          color: message.status == MessageStatus.read
                              ? AppColors.goldAccent
                              : Colors.white70,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: AppDimensions.space2),
            CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.primaryGreen,
              child: const Icon(Icons.person, color: Colors.white, size: 14),
            ),
          ],
        ],
      ),
    );
  }

  IconData _getStatusIcon(MessageStatus status) {
    switch (status) {
      case MessageStatus.sending:
        return Icons.schedule;
      case MessageStatus.sent:
        return Icons.done;
      case MessageStatus.delivered:
        return Icons.done_all;
      case MessageStatus.read:
        return Icons.done_all;
      case MessageStatus.failed:
        return Icons.error_outline;
    }
  }

  String _formatTime(DateTime time) {
    return DateFormat('h:mm a').format(time);
  }

  void _showAttachOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusXLarge),
        ),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: AppDimensions.space4),
              decoration: BoxDecoration(
                color: AppColors.textTertiary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text('Attach File', style: AppTextStyles.titleMedium),
            const SizedBox(height: AppDimensions.space4),
            _AttachOption(
              icon: Icons.description,
              title: 'Document',
              subtitle: 'PDF, DOCX (max 10MB)',
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
            ),
            _AttachOption(
              icon: Icons.image,
              title: 'Photo/Video',
              subtitle: 'From gallery or camera',
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
            ),
            _AttachOption(
              icon: Icons.mic,
              title: 'Voice Note',
              subtitle: 'Record audio message',
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
            ),
            const SizedBox(height: AppDimensions.space4),
          ],
        ),
      ),
    );
  }

  void _showCallOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusXLarge),
        ),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: AppDimensions.space4),
              decoration: BoxDecoration(
                color: AppColors.textTertiary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text('Call Options', style: AppTextStyles.titleMedium),
            const SizedBox(height: AppDimensions.space4),
            ListTile(
              leading: const Icon(Icons.call, color: AppColors.primaryGreen),
              title: Text('Voice Call', style: AppTextStyles.bodyMedium),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
            ),
            ListTile(
              leading: const Icon(
                Icons.videocam,
                color: AppColors.primaryGreen,
              ),
              title: Text('Video Call', style: AppTextStyles.bodyMedium),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
            ),
            const SizedBox(height: AppDimensions.space4),
          ],
        ),
      ),
    );
  }

  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusXLarge),
        ),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: AppDimensions.space4),
              decoration: BoxDecoration(
                color: AppColors.textTertiary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text('More Options', style: AppTextStyles.titleMedium),
            const SizedBox(height: AppDimensions.space4),
            ListTile(
              leading: const Icon(
                Icons.person_outline,
                color: AppColors.primaryGreen,
              ),
              title: Text('View Profile', style: AppTextStyles.bodyMedium),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
            ),
            ListTile(
              leading: const Icon(Icons.block, color: AppColors.error),
              title: Text(
                'Block User',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.error,
                ),
              ),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
            ),
            ListTile(
              leading: const Icon(Icons.report, color: AppColors.error),
              title: Text(
                'Report',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.error,
                ),
              ),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
            ),
            const SizedBox(height: AppDimensions.space4),
          ],
        ),
      ),
    );
  }
}

class _AttachOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _AttachOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppColors.primaryGreen, size: 28),
      title: Text(title, style: AppTextStyles.bodyMedium),
      subtitle: Text(
        subtitle,
        style: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary),
      ),
    );
  }
}
