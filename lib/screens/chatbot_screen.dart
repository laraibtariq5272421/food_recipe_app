import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';

class ChatbotScreen extends StatefulWidget {
  final List<Recipe> items;

  const ChatbotScreen({super.key, required this.items});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final input = TextEditingController();
  final List<({String text, bool isUser})> messages = [
    (
    text: 'Hello! Type a recipe name, for example "pizza" or "pasta steps".',
    isUser: false,
    ),
  ];

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  String reply(String question) {
    final q = question.toLowerCase();

    for (final recipe in widget.items) {
      final name = recipe.name.toLowerCase();
      final matched = q.contains(name) || q.contains(name.split(' ').last);
      if (!matched) continue;

      if (q.contains('step') || q.contains('how')) {
        return '${recipe.name} steps:\n• ${recipe.steps.join('\n• ')}';
      }
      return '${recipe.name} (${recipe.time}) ingredients:\n'
          '• ${recipe.ingredients.join('\n• ')}';
    }

    final names = widget.items.map((r) => r.name).join(', ');
    return 'I can help with these recipes: $names.';
  }

  void send() {
    final text = input.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add((text: text, isUser: true));
      messages.add((text: reply(text), isUser: false));
    });
    input.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            reverse: true,
            padding: const EdgeInsets.all(12),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final message = messages[messages.length - 1 - index];
              return Align(
                alignment: message.isUser
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  padding: const EdgeInsets.all(12),
                  constraints: const BoxConstraints(maxWidth: 280),
                  decoration: BoxDecoration(
                    color: message.isUser ? Colors.deepOrange : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    message.text,
                    style: TextStyle(
                      color: message.isUser ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: input,
                  onSubmitted: (_) => send(),
                  decoration: const InputDecoration(
                    hintText: 'Ask about a recipe',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: send,
                icon: const Icon(Icons.send),
                tooltip: 'Send',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
