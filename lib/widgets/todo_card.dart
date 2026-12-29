import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/todo.dart';

class TodoCard extends StatelessWidget {
  final Todo todo;                // 表示する Todo データ
  final VoidCallback? onToggle;   // 完了トグル用コールバック（任意）
  final VoidCallback? onDelete;
  const TodoCard({
    super.key,
    required this.todo,
    this.onToggle,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 8,
      child: SizedBox(
        width: double.infinity, // コンポーネントの領域をスマホの横幅に合わせて横幅いっぱいに取る
        height: 150,
        child: Row(
          // ❗️ Rowクラスを使用してみましょう
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ── 左端：チェックアイコン（タップでトグル）
            IconButton(
              iconSize: 32,
              icon: Icon(
                todo.isCompleted
                ? Icons.check_circle
                : Icons.radio_button_unchecked,
              color:Colors.white,
              ),
              onPressed: onToggle,
              // ❗️ iconSize、icon、onPressedを設定してみましょう
              // TODOの状態に合わせてIcons.check_circle / Icons.radio_button_unchecked を出し分けます
              // ボタンが押された時のアクションを設定します
            ),
            const SizedBox(width: 8),
                                
            // ── テキスト群

            Expanded( // ↓Expandedを利用し、利用できる水平領域をすべて埋めるようにする
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          todo.title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize:24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          todo.detail,
                          maxLines:1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize:16,
                          ),
                        ),
                        Text(
                          DateFormat('M月d日(E)','ja').format(todo.dueDate),
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                      ],
              ),
            ),
            IconButton(
              tooltip: 'TODOを削除',
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}