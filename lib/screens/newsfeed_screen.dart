import 'package:suelto_mobprog/widgets/newsfeed_card.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Stephanie Nicole Suelto',
          profileImage: 'assets/icons/pfp.jpg',
          postContent: 'suntukan sa ace hardware',
          date: '1 minute ago',
          numOfLikes: 69,
        ),
        NewsfeedCard(
          userName: 'Anya Butler',
          profileImage: 'assets/icons/abpfp.jpg',
          postContent: 'i luhh pretty women, my bih look like ethel cain',
          date: 'November 24, 2026',
          numOfLikes: 44,
        ),
        NewsfeedCard(
          userName: 'Elise Zakaria',
          profileImage: 'assets/icons/ezpfp.jpg',
          postContent: 'im tryna ignore it 😂😂😂😂😂😂😂😂😂😂',
          date: 'November 24, 2026',
          numOfLikes: 15,
        ),
        NewsfeedCard(
          userName: 'Mother Cain',
          profileImage: 'assets/icons/mcpfp.jpg',
          postContent: 'something is happening to me',
          date: 'November 22, 2026',
          numOfLikes: 212,
        ),
        NewsfeedCard(
          userName: 'Lottie Matthews',
          profileImage: 'assets/icons/lmpfp.jpg',
          postContent: 'HU MAN DA',
          date: 'November 24, 2026',
          numOfLikes: 5,
        ),
        NewsfeedCard(
          userName: 'Jackie Taylor',
          profileImage: 'assets/icons/jtpfp.jpg',
          postContent: 'hindi kaya kayo karmahin niyan?',
          date: 'November 24, 2026',
          numOfLikes: 25,
        ),
        NewsfeedCard(
          userName: 'Indie Underground Vibes Pilipinas',
          profileImage: 'assets/icons/iuvppfp.jpg',
          postContent: 'ethel cainin',
          date: 'November 24, 2026',
          numOfLikes: 777,
          hasImage: true,
          postImage: 'assets/images/iuvpp.jpg',
        ),
        NewsfeedCard(
          userName: 'drain gang pinoy',
          profileImage: 'assets/icons/dgppfp.jpg',
          postContent: 'she sent me her location bruh tf is this',
          date: 'November 24, 2026',
          numOfLikes: 333,
          hasImage: true,
          postImage: 'assets/images/dgpm.jpg',
        ),
        NewsfeedCard(
          userName: 'Phoebe Bridgers',
          profileImage: 'assets/icons/pbpfp.jpg',
          postContent: 'natapos ko na normal people . mamatay na tayong lahat',
          date: '1 minute ago',
          numOfLikes: 3,
        ),
        NewsfeedCard(
          userName: 'Marianne Sheridan',
          profileImage: 'assets/icons/mspfp.jpg',
          postContent: 'sana mapile hahaha',
          date: '12 hours ago',
          numOfLikes: 11,
        ),
        NewsfeedCard(
          userName: 'Connell Waldron',
          profileImage: 'assets/icons/cwpfp.jpg',
          postContent: 'tamang kinig lang kay elliott smith',
          date: '11 hours ago',
          numOfLikes: 26,
        ),
        NewsfeedCard(
          userName: 'Borderline Pinay Disorder',
          profileImage: 'assets/icons/bpdpfp.jpg',
          postContent: 'i ball or die',
          date: 'November 23, 2026',
          numOfLikes: 1004,
          hasImage: true,
          postImage: 'assets/images/bod.jpg',
        ),
      ],
    );
  }
}
