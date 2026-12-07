import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:suelto_mobprog/constant.dart';
import 'package:suelto_mobprog/widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  ImageProvider _getImageProvider(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              (widget.imageUrl.isEmpty)
                  ? SizedBox(height: ScreenUtil().setHeight(0))
                  : (widget.imageUrl.startsWith('http://') ||
                        widget.imageUrl.startsWith('https://'))
                  ? Image.network(widget.imageUrl)
                  : Image.asset(widget.imageUrl),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        (widget.profileImageUrl.isEmpty)
                            ? const Icon(Icons.person)
                            : CircleAvatar(
                                radius: ScreenUtil().setWidth(20),
                                backgroundImage: _getImageProvider(
                                  widget.profileImageUrl,
                                ),
                              ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: widget.userName,
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CustomText(
                                  text: widget.date,
                                  fontSize: ScreenUtil().setSp(13),
                                  color: Colors.grey,
                                ),
                                SizedBox(width: ScreenUtil().setWidth(3)),
                                Icon(
                                  Icons.public,
                                  color: Colors.grey,
                                  size: ScreenUtil().setSp(16),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Spacer(),
                        const Icon(Icons.more_horiz, color: Colors.grey),
                      ],
                    ),
                    if (widget.postContent.isNotEmpty) ...[
                      SizedBox(height: ScreenUtil().setHeight(12)),
                      CustomText(
                        text: widget.postContent,
                        fontSize: ScreenUtil().setSp(14),
                        color: Colors.black,
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              const Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _likes++;
                          _isLiked = true;
                        });
                      },
                      icon: Icon(
                        _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: CustomText(
                        text: (_likes == 0) ? 'Like' : _likes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.comment,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(14),
                      ),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(14),
                      ),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
