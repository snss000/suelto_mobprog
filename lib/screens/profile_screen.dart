import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:suelto_mobprog/widgets/custom_text.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      padding: EdgeInsets.all(ScreenUtil().setSp(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: ScreenUtil().setWidth(45),
            backgroundImage: const AssetImage('assets/icons/spfp.jpg'),
          ),
          SizedBox(height: ScreenUtil().setHeight(12)),
          CustomText(
            text: 'Valerie Sasha Grey',
            fontSize: ScreenUtil().setSp(20),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: ScreenUtil().setHeight(5)),
          CustomText(
            text: '@valeresha',
            fontSize: ScreenUtil().setSp(13),
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}