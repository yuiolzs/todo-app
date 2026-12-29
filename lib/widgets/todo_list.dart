import 'package:flutter/material.dart';

import '../models/todo.dart'; // 作成したTodoクラス
import '../services/todo_service.dart'; // データ保存サービス
import '../widgets/todo_card.dart'; // 作成したTodoCardウィジェット

class TodoList extends StatefulWidget {
  const TodoList({super.key, required this.todoService
    // ❗️ 引数としてtodoServiceを受け取るようにしましょう（必須であることを示す required を忘れずに！）
  });

  final TodoService todoService;

  // ❗️ ListScreen で利用する TodoService を引数として受け取るために変数として定義しましょう

  @override
  State<TodoList> createState() => TodoListState();
}

class TodoListState extends State<TodoList> {
  List<Todo> _todos = [];
  // ❗️ 読み込み中であることを示すフラグ _isLoading を変数として定義しましょう
  // 画面表示時は読み込み中であることを示すために true を代入しましょう
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTodos();// ❗️ Todoリストのデータを読み込むため、TodoListState で定義した _loadTodos() を呼び出しましょう
  }

  // データ読み込み処理関数を追加
  Future<void> _loadTodos() async {
    final todos = await widget.todoService.getTodos();
    setState(() {
      _todos = todos;
      _isLoading = false;
    });
  }

  // 追加画面から呼ばれる追加関数を追加
  void addTodo(Todo newTodo) async {
    setState(() => _todos.add(newTodo));
    await widget.todoService.saveTodos(_todos);
  }

  // チェックボタンから呼ばれる完了状態切り替え関数を追加
  Future<void> _toggleTodo(Todo todo) async {
    setState(() {
      _todos = _todos.map((t) {
        if (t.id == todo.id) {
          return t.copyWith(
            isCompleted: !t.isCompleted // ❗️ t.isCompleted の値と反対にしてみましょう
          );
        }
        return t;
      }).toList();
    });
    await widget.todoService.saveTodos(_todos);
  }

  Future<void> _confirmDelete(Todo todo) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('TODOを削除しますか？'),
        content: Text('「${todo.title}」を削除します。この操作は取り消せません。'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('キャンセル'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('削除'),
          ),
        ],
      ),
    );

    if (shouldDelete != true) return;

    setState(() {
      _todos.removeWhere((item) => item.id == todo.id);
    });
    await widget.todoService.saveTodos(_todos);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) { // 読込中はローディングインジケーターを表示
      return const Center(child:
      // ❗️ CircularProgressIndicator を表示してみましょう
      CircularProgressIndicator()
      );
    }
    return ListView.builder(
      itemCount: _todos.length,
      itemBuilder: (context, index) {
        final todo = _todos[index]; // ←追加
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: TodoCard(
            todo: todo,
            onToggle: () => _toggleTodo(todo), // 完了状態を切り替える処理を追加
            onDelete: () => _confirmDelete(todo),
          ),
        );
      },
    );
  }
}