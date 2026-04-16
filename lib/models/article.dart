class Article {
  final int id;
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String date;

  Article({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.date,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    final int id = json['id'];

    return Article(
      id: id,
      title: 'Tin tức số $id',
      description: 'Đây là phần tóm tắt ngắn của bài báo số $id. '
          'Ứng dụng giúp người dùng theo dõi và quản lý tin tức cá nhân.',
      content: 'Đây là nội dung chi tiết của bài báo số $id.\n\n'
          'Ứng dụng quản lý tin tức cá nhân được xây dựng nhằm giúp người dùng '
          'đọc tin nhanh, tìm kiếm bài viết, xem chi tiết nội dung và lưu lại '
          'những bài báo yêu thích.\n\n'
          'Bài viết này là dữ liệu mẫu lấy từ API và đã được chuyển sang tiếng Việt '
          'để phù hợp với giao diện của bài thi giữa kì Flutter.',
      imageUrl: 'https://picsum.photos/seed/$id/500/300',
      date: '16/04/2026',
    );
  }
}