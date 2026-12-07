import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:suelto_mobprog/widgets/custom_info.dart';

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
      'avatarImage': 'assets/icons/purapfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Pura Melinkolya',
      'post': 'dedma sa normie',
      'description': 'Liked your post • 3m ago',
      'avatarImage': 'assets/icons/purapfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Pura Melinkolya',
      'post': '2027: lets meet up and Live',
      'description': 'Shared your post • 5m ago',
      'avatarImage': 'assets/icons/purapfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Autumn Picknett',
      'post': 'wow im gonna b so unc next year',
      'description': 'Shared your post • 10m ago',
      'avatarImage': 'assets/icons/autumnpfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Autumn Picknett',
      'post': 'wow im gonna b so unc next year',
      'description': 'Liked your post • 15m ago',
      'avatarImage': 'assets/icons/autumnpfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Diesel Yo',
      'post': 'wow im gonna b so unc next year',
      'description': 'Commented on your post • 22m ago',
      'avatarImage': 'assets/icons/dselpfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Lucy Mass',
      'post': 'need a miracle like Air',
      'description': 'Liked your post • 30m ago',
      'avatarImage': 'assets/icons/lucypfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Autumn Picknett',
      'post': 'need a miracle like Air',
      'description': 'Commented on your post • 41m ago',
      'avatarImage': 'assets/icons/autumnpfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Grouper',
      'post': 'need a miracle like Air',
      'description': 'Liked your post • 1h ago',
      'avatarImage': 'assets/icons/grpfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Summer Cif',
      'post': 'girl who Despite it all is still so Giggly',
      'description': 'Liked your post • 1h ago',
      'avatarImage': 'assets/icons/sumpfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Lucy Mass',
      'post': 'girl who Despite it all is still so Giggly',
      'description': 'Shared your post • 2h ago',
      'avatarImage': 'assets/icons/lucypfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Lucy Mass',
      'post': 'girl who Despite it all is still so Giggly',
      'description': 'Liked your post • 2h ago',
      'avatarImage': 'assets/icons/lucypfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Autumn Picknett',
      'post': 'girl who Despite it all is still so Giggly',
      'description': 'Shared your post • 3h ago',
      'avatarImage': 'assets/icons/autumnpfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Summer Cif',
      'post': '2027: lets meet up and Live',
      'description': 'Liked your post • 4h ago',
      'avatarImage': 'assets/icons/sumpfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Jullana Dominique',
      'post': 'dedma sa normie',
      'description': 'Liked your photo • 5h ago',
      'avatarImage': 'assets/icons/julpfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Antonette Gee',
      'post': 'tfw top 150 birthdate mo sa japanese lucky calendar',
      'description': 'Commented: "congrats kween" • 6h ago',
      'avatarImage': 'assets/icons/netpfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Diesel Yo',
      'post': '2027: lets meet up and Live',
      'description': 'Liked your post • 8h ago',
      'avatarImage': 'assets/icons/dselpfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Bea Laus',
      'post': 'Elliott Smith Forever',
      'description': 'Liked your post • 10h ago',
      'avatarImage': 'assets/icons/beapfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Heze Kiah',
      'post': 'Phoebe Bridgers Asia Tour 2027',
      'description': 'Mentioned you in a post • 12h ago',
      'avatarImage': 'assets/icons/hezepfp.jpg',
      'date': 'December 2026',
    },
    {
      'name': 'Mai Rodil',
      'post': '2027: lets meet up and Live',
      'description': 'Liked your post • 1d ago',
      'avatarImage': 'assets/icons/fiopfp.jpg',
      'date': 'December 2026',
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
          return CustomInfo(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            avatarImage: item['avatarImage'],
            date: item['date'] ?? '',
          );
        },
      ),
    );
  }
}
