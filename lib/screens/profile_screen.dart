import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:suelto_mobprog/constant.dart';
import 'package:suelto_mobprog/widgets/custom_button.dart';
import 'package:suelto_mobprog/widgets/custom_info.dart';
import 'package:suelto_mobprog/widgets/custom_text.dart';
import 'package:suelto_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: AssetImage('assets/images/header.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundImage: AssetImage('assets/icons/spfp.jpg'),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Stephanie Nicole Suelto',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: '22.2k',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '111',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: "Follow",
                          onPressed: () {
                            // Handle follow button press
                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: "Message",
                          onPressed: () {
                            // Handle message button press
                          },
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: 'Stephanie Nicole Suelto',
          profileImage: 'assets/icons/spfp.jpg',
          postContent: 'i ball or die i ball or die i ball or die',
          date: 'Today at 10:30 AM',
          numOfLikes: 1200,
        ),
        PostCard(
          userName: 'Stephanie Nicole Suelto',
          profileImage: 'assets/icons/spfp.jpg',
          postContent: 'wow im gonna b so unc next year',
          date: '2 days ago at 12:22 PM',
          numOfLikes: 2235,
        ),
        PostCard(
          userName: 'Stephanie Nicole Suelto',
          profileImage: 'assets/icons/spfp.jpg',
          postContent: 'need a miracle like Air',
          date: '3 days ago at 11:15 PM',
          numOfLikes: 1253,
        ),
        PostCard(
          userName: 'Stephanie Nicole Suelto',
          profileImage: 'assets/icons/spfp.jpg',
          postContent: 'girl who Despite it all is still so Giggly',
          date: '3 days ago at 9:10 AM',
          numOfLikes: 2092,
        ),
        PostCard(
          userName: 'Stephanie Nicole Suelto',
          profileImage: 'assets/icons/spfp.jpg',
          postContent: 'dedma sa normie',
          date: '4 days ago at 3:15 PM',
          numOfLikes: 4736,
        ),
        PostCard(
          userName: 'Stephanie Nicole Suelto',
          profileImage: 'assets/icons/spfp.jpg',
          postContent: 'tfw top 150 birthdate mo sa Japanese lucky calendar',
          date: '4 days ago at 8:14 AM',
          numOfLikes: 16928,
        ),
        PostCard(
          userName: 'Stephanie Nicole Suelto',
          profileImage: 'assets/icons/spfp.jpg',
          postContent: '2027: lets meet up and live',
          date: '4 days ago at 6:12 AM',
          numOfLikes: 777,
        ),
        PostCard(
          userName: 'Stephanie Nicole Suelto',
          profileImage: 'assets/icons/spfp.jpg',
          postContent: 'Elliott Smith Forever',
          date: '5 days ago at 9:00 PM',
          numOfLikes: 14369,
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Birthday',
          post: 'February 26, 2***',
          description: 'Young and Turnt',
          avatarImage: 'assets/icons/spfp.jpg',
          date: 'December 5, 2026',
        ),
        CustomInfo(
          name: 'Education',
          post: 'Bachelor of Science in Information Technology',
          description: 'Studied at National University',
          avatarImage: 'assets/icons/spfp.jpg',
          date: 'December 5, 2026',
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Reading, Writing, Creating',
          description:
              'Passionate about exploring new ideas and expressing creativity through various mediums.',
          avatarImage: 'assets/icons/spfp.jpg',
          date: 'December 5, 2026',
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      childAspectRatio: 1,
      children: const <Widget>[
        Image(image: AssetImage('assets/images/post.jpg'), fit: BoxFit.cover),
        Image(image: AssetImage('assets/images/post4.jpg'), fit: BoxFit.cover),
        Image(image: AssetImage('assets/images/post2.jpg'), fit: BoxFit.cover),
        Image(image: AssetImage('assets/images/post3.jpg'), fit: BoxFit.cover),
        Image(image: AssetImage('assets/images/post1.jpg'), fit: BoxFit.cover),
        Image(image: AssetImage('assets/images/post7.jpg'), fit: BoxFit.cover),
        Image(image: AssetImage('assets/images/post6.jpg'), fit: BoxFit.cover),
        Image(image: AssetImage('assets/images/post5.jpg'), fit: BoxFit.cover),
      ],
    );
  }
}
