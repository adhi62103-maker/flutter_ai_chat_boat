import 'package:flutter/material.dart';
import 'package:flutter_ai_chat_boat/service.dart';

class Screen extends StatefulWidget {
  const Screen({super.key});

  @override
  State<Screen> createState() => _ScreenState();
}

class _ScreenState extends State<Screen> {
  final TextEditingController messagecontroller = TextEditingController();
  final List<Map<String, String>> messagelist = [];

  bool hasText = false;

  Future<void> sentmessage(String usermessage) async {
    if (usermessage.trim().isEmpty) return;

    setState(() {
      messagelist.add({"role": "user", "text": usermessage});
      hasText = false;
    });

    messagecontroller.clear();

    try {
      final boatreplay = await ApiService().sentmessege(usermessage);
      setState(() {
        messagelist.add({"role": "bot", "text": boatreplay});
      });
    } catch (e) {
      setState(() {
        messagelist.add({"role": "bot", "text": "Error"});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
         
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                 
                ],
              ),
            ),
          ),

         
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messagelist.length,
              itemBuilder: (context, index) {
                return messegebox(messagelist[index]);
              },
            ),
          ),

          
          Container(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.grey.shade300),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messagecontroller,
                    onChanged: (value) {
                      setState(() {
                        hasText = value.trim().isNotEmpty;
                      });
                    },
                    onSubmitted: (_) =>
                        sentmessage(messagecontroller.text),
                    decoration: InputDecoration(
                      hintText: "Send a chat",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
               SizedBox(width: 10),
                GestureDetector(
                  onTap: hasText
                      ? () => sentmessage(messagecontroller.text)
                      : null,
                  child: Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      color: hasText
                          ? Colors.blue
                          : Colors.grey.shade300,
                      shape: BoxShape.circle,
                    ),
                    child:  Icon(Icons.send, color: Colors.black,size: 20,),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

 
  Widget messegebox(Map<String, String> message) {
    final bool isuser = message["role"] == "user";

    return Container(
      width: double.infinity,
      margin:  EdgeInsets.symmetric(vertical: 6),
      padding:  EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          left: BorderSide(
            color: isuser ? Colors.blueAccent : Colors.orangeAccent,
            width: 4,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isuser ? "YOU" : "AI",
            style: TextStyle(
              color: isuser ? Colors.blueAccent : Colors.orangeAccent,
              fontSize: 11,
              letterSpacing: 1,
            ),
          ),
          SizedBox(height: 6),
          Text(
            message["text"] ?? "",
            style:  TextStyle(
              color: Colors.black,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
