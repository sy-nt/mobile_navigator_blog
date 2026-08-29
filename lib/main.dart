import 'package:flutter/material.dart';

void main() {
  runApp(const BlogApp());
}

class BlogApp extends StatelessWidget {
  const BlogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blog App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: const BlogListScreen(),
    );
  }
}

class BlogPost {
  const BlogPost({
    required this.title,
    required this.author,
    required this.date,
    required this.summary,
    required this.content,
  });

  final String title;
  final String author;
  final String date;
  final String summary;
  final String content;
}

const _posts = [
  BlogPost(
    title: 'Giới thiệu Flutter',
    author: 'Nguyễn Văn A',
    date: '29/08/2026',
    summary: 'Flutter là framework đa nền tảng của Google...',
    content:
        'Flutter là framework mã nguồn mở do Google phát triển, cho phép xây dựng ứng dụng trên Android, iOS, Web và Desktop từ một codebase duy nhất.\n\n'
        'Flutter sử dụng ngôn ngữ Dart và cung cấp hàng trăm widget sẵn có để tạo giao diện đẹp và mượt mà.',
  ),
  BlogPost(
    title: 'Navigator trong Flutter',
    author: 'Trần Thị B',
    date: '28/08/2026',
    summary: 'Navigator giúp điều hướng giữa các màn hình...',
    content:
        'Navigator là widget quản lý stack các Route (màn hình) trong ứng dụng Flutter.\n\n'
        'Dùng Navigator.push() để chuyển sang màn hình mới và Navigator.pop() để quay lại màn hình trước.',
  ),
  BlogPost(
    title: 'StatefulWidget vs StatelessWidget',
    author: 'Lê Văn C',
    date: '27/08/2026',
    summary: 'Phân biệt hai loại widget cơ bản trong Flutter...',
    content:
        'StatelessWidget là widget không thay đổi sau khi được build. StatefulWidget có thể thay đổi trạng thái thông qua setState().\n\n'
        'Chọn đúng loại widget giúp code rõ ràng và hiệu quả hơn.',
  ),
];

class BlogListScreen extends StatelessWidget {
  const BlogListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Blog')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _posts.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final post = _posts[index];
          return Card(
            child: ListTile(
              title: Text(post.title),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text('${post.author} · ${post.date}'),
                  const SizedBox(height: 4),
                  Text(post.summary),
                ],
              ),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BlogDetailScreen(post: post),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class BlogDetailScreen extends StatelessWidget {
  const BlogDetailScreen({super.key, required this.post});

  final BlogPost post;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết bài viết'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              post.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              '${post.author} · ${post.date}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const Divider(height: 32),
            Text(
              post.content,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
