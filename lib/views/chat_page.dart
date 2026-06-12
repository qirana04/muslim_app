import 'package:flutter/material.dart';
import 'package:muslim_app2/viewmodel/chat_view_model.dart';
import 'package:provider/provider.dart';

// ... (imports tetap sama)

class ChatPage extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  ChatPage({super.key});

  // Helper function agar logika kirim pesan tidak duplikat
  void _sendAction(ChatViewModel viewModel) {
    if (_controller.text.trim().isNotEmpty) {
      viewModel.sendMessage(_controller.text);
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ChatViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Gemini AI Chatbot')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: viewModel.messages.length,
              itemBuilder: (context, index) {
                final msg = viewModel.messages[index];
                return Align(
                  alignment:
                      msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: msg.isUser ? Colors.blue[100] : Colors.grey[200],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(msg.text),
                  ),
                );
              },
            ),
          ),
          if (viewModel.isLoading) const LinearProgressIndicator(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    // --- TAMBAHKAN DUA BARIS INI ---
                    textInputAction: TextInputAction.send, // Mengubah ikon keyboard jadi 'Kirim/Send'
                    onSubmitted: (_) =>
                        _sendAction(viewModel), // Fungsi saat Enter ditekan
                    // -------------------------------
                    decoration: const InputDecoration(
                      hintText: 'Tanya sesuatu...',
                      border: OutlineInputBorder(), // Opsional: Agar lebih rapi
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () =>
                      _sendAction(viewModel), // Panggil fungsi yang sama
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}