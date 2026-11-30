import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:suelto_mobprog/widgets/notification_card.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> _notifications = [
    {
      'name': 'Pura Melinkolya',
      'post': 'i ball or die i ball or die i ball or die i ball or die',
      'description': 'Liked your post • 1m ago',
    },
    {
      'name': 'Pura Melinkolya',
      'post': 'i love you alive girl',
      'description': 'Liked your post • 3m ago',
    },
    {
      'name': 'Pura Melinkolya',
      'post': 'suntukan sa ace hardware',
      'description': 'Shared your post • 5m ago',
    },
    {
      'name': 'Autumn Picknett',
      'post': 'wow im gonna b so unc next year',
      'description': 'Shared your post • 10m ago',
    },
    {
      'name': 'Autumn Picknett',
      'post': 'wow im gonna b so unc next year',
      'description': 'Liked your post • 15m ago',
    },
    {
      'name': 'Diesel Yo',
      'post': 'wow im gonna b so unc next year',
      'description': 'Commented on your post • 22m ago',
    },
    {
      'name': 'Lucy Mass',
      'post': 'need a miracle like Air',
      'description': 'Liked your post • 30m ago',
    },
    {
      'name': 'Autumn Picknett',
      'post': 'need a miracle like Air',
      'description': 'Commented on your post • 41m ago',
    },
    {
      'name': 'A Kind Face',
      'post': 'need a miracle like Air',
      'description': 'Liked your post • 1h ago',
    },
    {
      'name': 'Summer Cif',
      'post': 'girl who Despite it all is still so Giggly',
      'description': 'Liked your post • 1h ago',
    },
    {
      'name': 'Lucy Mass',
      'post': 'girl who Despite it all is still so Giggly',
      'description': 'Shared your post • 2h ago',
    },
    {
      'name': 'Lucy Mass',
      'post': 'girl who Despite it all is still so Giggly',
      'description': 'Liked your post • 2h ago',
    },
    {
      'name': 'Autumn Picknett',
      'post': 'girl who Despite it all is still so Giggly',
      'description': 'Shared your post • 3h ago',
    },
    {
      'name': 'Summer Cif',
      'post': 'suntukan sa ace hardware',
      'description': 'Liked your comment • 4h ago',
    },
    {
      'name': 'Julliana Dominique',
      'post': 'dedma sa normie',
      'description': 'Liked your photo • 5h ago',
    },
    {
      'name': 'Antonette Gee',
      'post': 'tfw top 150 birthdate mo sa japanese lucky calendar',
      'description': 'Commented: "congrats kween" • 6h ago',
    },
    {
      'name': 'Diesel Yo',
      'post': 'suntukan sa ace hardware',
      'description': 'Liked your post • 8h ago',
    },
    {
      'name': 'Bea Laus',
      'post': 'Elliott Smith Forever',
      'description': 'Liked your post • 10h ago',
    },
    {
      'name': 'Heze Kiah',
      'post': 'Phoebe Bridgers Asia Tour 2027',
      'description': 'Mentioned you in a post • 12h ago',
    },
    {
      'name': 'Mai Rodil',
      'post': 'akin ang 2027',
      'description': 'Liked your post • 1d ago',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return NotificationWidget(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
          );
        },
      ),
    );
  }
}
