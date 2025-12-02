import 'package:flutter/material.dart';

void main() {
  runApp(const DestinyGame());
}

class DestinyGame extends StatelessWidget {
  const DestinyGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Boss Level Challenge 2 - Destiny',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const StoryPage(),
    );
  }
}

// --- Model câu chuyện ---
class StoryNode {
  final String storyText;
  final String choice1;
  final String choice2;
  final int? nextNode1;
  final int? nextNode2;

  StoryNode({
    required this.storyText,
    required this.choice1,
    required this.choice2,
    this.nextNode1,
    this.nextNode2,
  });
}

// --- StatefulWidget StoryPage ---
class StoryPage extends StatefulWidget {
  const StoryPage({super.key});

  @override
  _StoryPageState createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  int currentNodeIndex = 0;

  // Danh sách các node câu chuyện
  final List<StoryNode> storyNodes = [
    StoryNode(
      storyText:
      'Bạn là một anh hùng đứng trước cửa hang động của Boss cuối cùng. Bạn muốn làm gì?',
      choice1: 'Tiến vào hang chiến đấu',
      choice2: 'Tìm cách lẩn tránh',
      nextNode1: 1,
      nextNode2: 2,
    ),
    StoryNode(
      storyText:
      'Bạn quyết định chiến đấu. Boss xuất hiện với thanh kiếm khổng lồ!',
      choice1: 'Đối mặt trực tiếp',
      choice2: 'Tấn công từ xa',
      nextNode1: 3,
      nextNode2: 4,
    ),
    StoryNode(
      storyText:
      'Bạn tìm cách lẩn tránh nhưng vô tình vấp phải bẫy. Bạn bị thương nhẹ.',
      choice1: 'Rút lui khỏi hang',
      choice2: 'Tiếp tục tiến vào',
      nextNode1: 5,
      nextNode2: 1,
    ),
    StoryNode(
      storyText: 'Bạn chiến đấu trực diện nhưng Boss quá mạnh. Bạn thua.',
      choice1: 'Chơi lại',
      choice2: 'Thoát',
      nextNode1: 0,
      nextNode2: null,
    ),
    StoryNode(
      storyText: 'Bạn tấn công từ xa và đánh trúng điểm yếu của Boss! Bạn thắng!',
      choice1: 'Chơi lại',
      choice2: 'Thoát',
      nextNode1: 0,
      nextNode2: null,
    ),
    StoryNode(
      storyText: 'Bạn rút lui an toàn nhưng bỏ lỡ kho báu. Kết thúc tạm thời.',
      choice1: 'Chơi lại',
      choice2: 'Thoát',
      nextNode1: 0,
      nextNode2: null,
    ),
  ];

  void makeChoice(int choiceNumber) {
    setState(() {
      StoryNode currentNode = storyNodes[currentNodeIndex];
      int? nextIndex = choiceNumber == 1 ? currentNode.nextNode1 : currentNode.nextNode2;

      if (nextIndex != null) {
        currentNodeIndex = nextIndex;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    StoryNode currentNode = storyNodes[currentNodeIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Boss Level Challenge 2 - Destiny'),
        backgroundColor: Colors.deepPurple[800],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              flex: 5,
              child: Center(
                child: Text(
                  currentNode.storyText,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () => makeChoice(1),
                child: Text(
                  currentNode.choice1,
                  style: const TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: currentNode.choice2.isNotEmpty ? () => makeChoice(2) : null,
                child: Text(
                  currentNode.choice2,
                  style: const TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
