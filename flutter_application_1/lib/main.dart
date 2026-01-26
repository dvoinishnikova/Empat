import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Instagram',
      debugShowCheckedModeBanner: false,
      home: InstagramPage(),
    );
  }
}

class InstagramPage extends StatelessWidget {
  InstagramPage({super.key});

  final List<String> avatarsPhotos = [
    'assets/myavatar.jpg',
    'assets/photo1.jpg',
    'assets/photo2.png',
    'assets/photo3.jpg',
    'assets/photo4.jpg'
  ];

  final List<String> postsPhotos = [
    'assets/photo5.jpg',
    'assets/photo6.jpg',
    'assets/photo7.jpg',
  ];
  final List<String> postsAvatars = [
    'assets/photo1.jpg',
    'assets/photo3.jpg',
    'assets/photo2.png',
  ];
  final List<int> likesCount = [120, 340, 75];
  final List<int> commentsCount = [15, 27, 5];
  final List<int> sharesCount = [3, 10, 1];
  final List<int> repostsCount = [3, 2, 1];
  final List<String> postsTime = [
    "2 дн. тому",
    "5 год тому",
    "18 січня",
  ];
  final List<String> postsDescription = [
    "Обговорюємо майбутнє ШІ та нові стартапи 🚀",
    "Рефлексії про підприємництво та свободу слова 💡",
    "Незабутній день на зйомках нового фільму 🎬",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 2,
        shadowColor: Colors.grey,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              "Instagram",
              style: TextStyle(color: Colors.white),
            ),
            SizedBox(width: 6),
            Icon(
              Icons.keyboard_arrow_down,
              color: Colors.white,
              size: 22,
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.add_outlined, color: Colors.white, size: 36),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.white, size: 36),
            onPressed: () {},
          ),
        ],
      ),

      body: ListView(
        children: [
          SizedBox(
            height: 130,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: avatarsPhotos.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 90,
                        height: 90,
                        child: Stack(
                          children: [
                            index == 0
                                ? CircleAvatar(
                                    radius: 45,
                                    backgroundImage: AssetImage(avatarsPhotos[index]),
                                  )
                                : Container(
                                    width: 90,
                                    height: 90,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xFFFEDA75),
                                          Color(0xFFFA7E1E),
                                          Color(0xFFD62976),
                                          Color(0xFF962FBF),
                                          Color(0xFF4F5BD5),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(3),
                                      child: Container(
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.black,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(3),
                                          child: CircleAvatar(
                                            backgroundImage: AssetImage(avatarsPhotos[index]),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                            if (index == 0)
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  width: 28,
                                  height: 28,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    color: Colors.black,
                                    size: 18,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        index == 0 ? "Ваша розповідь" : "username",
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          ...List.generate(postsPhotos.length, (index) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundImage: AssetImage(postsAvatars[index]),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            "username",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const Icon(Icons.more_horiz, color: Colors.white),
                    ],
                  ),
                ),
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(postsPhotos[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            const Icon(Icons.favorite_border,
                                color: Colors.white),
                            const SizedBox(width: 4),
                            Text("${likesCount[index]}",
                                style: const TextStyle(color: Colors.white)),
                            const SizedBox(width: 12),

                            const Icon(Icons.chat_bubble_outline,
                                color: Colors.white),
                            const SizedBox(width: 4),
                            Text("${commentsCount[index]}",
                                style: const TextStyle(color: Colors.white)),
                            const SizedBox(width: 12),

                            const Icon(Icons.repeat_rounded,
                                color: Colors.white),
                            const SizedBox(width: 4),
                            Text("${repostsCount[index]}",
                                style: const TextStyle(color: Colors.white)),
                            const SizedBox(width: 12),

                            const Icon(Icons.send_outlined,
                                color: Colors.white),
                            const SizedBox(width: 4),
                            Text("${sharesCount[index]}",
                                style: const TextStyle(color: Colors.white)),
                          ],
                        ),
                      ),
                      const Icon(Icons.bookmark_border,
                          color: Colors.white),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text.rich(
                    TextSpan(
                      style: const TextStyle(color: Colors.white),
                      children: [
                        const TextSpan(text: "Уподобали: "),
                        const TextSpan(
                          text: "user123",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const TextSpan(text: " та "),
                        const TextSpan(
                          text: "інші люди",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                          text: "username ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        TextSpan(
                          text: postsDescription[index],
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Text(
                    postsTime[index],
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            );
          }),
        ],
      ),

      bottomNavigationBar: Container(
        height: 90,
        decoration: BoxDecoration(
          color: Colors.black,
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              blurRadius: 6,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Icon(Icons.home, color: Colors.white, size: 28),
                Icon(Icons.video_collection_outlined, color: Colors.white, size: 28),
                Icon(Icons.send_outlined, color: Colors.white, size: 28),
                Icon(Icons.search, color: Colors.white, size: 28),
                CircleAvatar(
                  radius: 14,
                  backgroundImage: AssetImage('assets/myavatar.jpg'),
                  backgroundColor: Colors.transparent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
