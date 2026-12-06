# suelto_mobprog

# Lab Activity 1: Discussion

Integrating Images in the Newsfeed

+ Post Photos: `NewsfeedCard` uses Flutter’s `Image` widget to show photos inside a post.
+ Showing or Hiding Photos: The `hasImage` setting decides if a photo appears.
+ How It Works in the Code: In `newsfeed_screen.dart`, the Borderline Pinay Disorder post sets `hasImage: true`, which displays `assets/images/bod.jpg`. If `hasImage` is off (`false`) or left out, the app uses `SizedBox.shrink()` so there isn't an awkward empty space.

Profile Pictures

The author's profile picture is separate from the photo in the post. `NewsfeedCard` gets the author's picture from the `profileImage` setting:

+ Stephanie Nicole Suelto uses `assets/icons/pfp.jpg`.
+ The Borderline Pinay Disorder page uses `assets/icons/bpdpfp.jpg`.

The card puts this picture inside a `CircleAvatar` (a round icon). If no picture is provided, it shows a basic default person icon instead.

Comment Box Avatar

The tiny picture next to “Write a comment...” belongs to the person writing the comment, not the person who made the post. Right now, it uses `assets/icons/spfp.jpg` (the gothic girl behind the mask from my spam account). Since this image is typed directly into `newsfeed_card.dart`, that same spam account picture shows up under both posts.

---

# Lab Activity 2: Discussion

Managing Posts and Notifications Efficiently

To handle the 10 newsfeed posts and 20 notifications without repeating large blocks of UI code, I separated the data from the reusable widget layouts:

+ Reusable Components (`NewsfeedCard` & `NotificationWidget`): Instead of hardcoding individual layouts for each post and notification, I passed dynamic parameters such as `userName`, `postContent`, `date`, `numOfLikes`, `profileImage`, and `hasImage` into `NewsfeedCard`, and `name`, `post`, and `description` into `NotificationWidget`.
+ Data-Driven Lists (`ListView.builder` & `ListView.separated`): I stored the post and notification entries in structured `List>` collections and rendered them using `ListView.builder` (in `newsfeed_screen.dart`) and `ListView.separated` (in `notification_screen.dart`). This allowed the app to generate all 10 posts and 20 notifications cleanly, support smooth vertical scrolling, and insert `Divider` widgets between notifications automatically.

Accomplishing the Enhancements

+ Dynamic Posts (Enhancement 1): Each entry in the posts list explicitly assigns its own like count (`numOfLikes`), timestamp (`date`), author avatar (`profileImage`), and boolean image flag (`hasImage`) to toggle post images on or off.
+ Dynamic AppBar Title (Enhancement 2): In `home_screen.dart`, I stored the screen titles (`'Abyss'`, `'Notifications'`, and `'Profile'`) in a list and tied them to `_selectedIndex` so the `AppBar` title updates automatically whenever the user switches tabs or swipes the `PageView`.
+ Additional Navigation Tab (Enhancement 3): I added a third `BottomNavigationBarItem` (`Icons.person`) for the Profile tab and added `ProfileScreen()` as the third child inside `PageView` so tapping any icon jumps to its matching screen.
+ Custom App Name & Color Palette (Enhancements 4 & 5): I rebranded the application to 'Abyss' and updated the color constants in `constant.dart` (`fbPrimary`, `fbSecondary`, `fbDarkPrimary`, `fbLightPrimary`, and `fbTextColorWhite`) to a custom plum/purple palette.

Challenges Encountered and How They Were Addressed

+ RenderFlex Overflow on Long Notification Text: When displaying longer post titles inside `NotificationWidget`, the text column pushed the trailing `more_horiz` icon past the right edge of the screen, causing a yellow-and-black pixel overflow warning. I fixed this by wrapping the text `Column` inside an `Expanded` widget within the `Row` so long text wraps onto the next line cleanly.
+ Custom Font 404 Errors: After configuring custom fonts (`Klavika` and `Frutiger`), Flutter Web threw 404 asset errors because the font weights were declared separately and cached from earlier builds. I grouped `Klavika-Regular.ttf` and `Klavika-Bold.ttf` (`weight: 700`) under a single `Klavika` family in `pubspec.yaml`, ran `flutter clean` followed by `flutter pub get`, and restarted the app to rebuild the font manifest.
+ PageView & Navigation Syncing: Adding the third `BottomNavigationBarItem` initially left the Profile icon pointing to the Notifications view because `PageView` only had two screens. Creating `profile_screen.dart` and adding `ProfileScreen()` to the `PageView` `children` list resolved the mismatch.
+ Package Import Mismatches: Copying starter widget structures introduced mismatched package import paths (`package:flutter/material.dart`). Standardizing imports to `package:material_ui/material_ui.dart` cleared all compilation errors.

---

# Lab Activity 3: Discussion

Integrating Widgets into Another Screen

To build the `ProfileScreen` efficiently without duplicating existing UI components, I modularized the widgets inside `lib/widgets/` and imported them across screens:

+ Reusing `PostCard` (formerly `NewsfeedCard`) for Profile Wall Posts: Instead of writing a separate card layout for profile posts, I imported `post_card.dart` into `profile_screen.dart` and reused `PostCard` inside the **Posts** tab to display my wall posts with the same styling, like counts, timestamps, and images.
+ Sharing `CustomText`, `CustomButton`, and `CustomInfo` Across Screens: I used `CustomText` for the profile name (`Stephanie Nicole Suelto`), follower/following counts, and About details, while `CustomButton` handled profile actions and `CustomInfo` (used in `notification_screen.dart`) maintained consistent info row formatting across the app.
+ Organizing Profile Sections with Tabs (`Posts`, `About`, `Photos`): Inside `profile_screen.dart`, I structured the profile layout into three dedicated tabs—reusing `PostCard` for the wall feed, displaying personal background details in the About tab, and rendering an image gallery in the Photos tab using `GridView`.

Accomplishing the Enhancements

+ Profile Customization & Asset/Network Image Handling (Enhancement 1): I updated the profile name to Stephanie Nicole Suelto and updated `post_card.dart` and `notification_screen.dart` to detect whether an image path starts with `http://` or `https://` (`NetworkImage` / `Image.network`) or points to a local asset (`AssetImage` / `Image.asset`), falling back to a default icon or placeholder when the image value is empty or `null`.
+ Followers and Following Counts (Enhancement 2): I customized the follower and following counters on `profile_screen.dart` using styled `CustomText` widgets to reflect realistic profile metrics.
+ Profile Wall Posts (Enhancement 3): I reused `PostCard` (formerly `NewsfeedCard`) inside the Profile screen's Posts tab to render user-authored wall posts dynamically.
+ Personal About Tab (Enhancement 4): I created an About tab displaying personal details (education, course, location, and bio) formatted cleanly with icons and `CustomText`.
+ Photos Tab with `GridView` (Enhancement 5): I implemented the Photos tab using Flutter's `GridView` (`GridView.builder` / `GridView.count`) to arrange uploaded and tagged images in a responsive multi-column grid.

Challenges Encountered and How They Were Addressed

+ Refactoring Widget Names (`NewsfeedCard` to `PostCard` & `NotificationWidget` to `CustomInfo`): Renaming the widget files in `lib/widgets/` initially broke imports and constructor references in `newsfeed_screen.dart` and `notification_screen.dart`, along with `Not a constant expression` errors when non-const widgets remained inside `const` lists. I updated the import paths, aligned the class names (`PostCard` and `CustomInfo`), and removed `const` from the parent widget lists.
+ Handling Both Asset and Network Images Without Errors: Passing an empty string or invalid URL caused image loading exceptions. I added conditional checks (`imagePath.startsWith('http')`) alongside empty/null checks and `errorBuilder` / fallback icons so both local assets and online URLs render safely.
+ Nested Scrolling Inside `ProfileScreen`: Placing a `ListView` (for `PostCard` wall posts) and a `GridView` (for the Photos tab) inside the main vertical `ProfileScreen` caused layout and unbounded height conflicts. I resolved this by configuring `shrinkWrap: true` and `physics: const NeverScrollableScrollPhysics()` on the nested lists/grids (or wrapping the screen in a `DefaultTabController` with `TabBarView`), allowing the entire profile page to scroll smoothly.