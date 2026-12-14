import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class Song {
  final String title;
  final String artist;
  final String image;

  const Song({
    required this.title,
    required this.artist,
    required this.image,
  });

  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Song && runtimeType == other.runtimeType && title == other.title;

  int get hashCode => title.hashCode;
}

class FavoriteArtist {
  final String name;
  final String image;

  const FavoriteArtist({
    required this.name,
    required this.image,
  });
}

const List<Song> allCatalogSongs = [
  Song(
    title: "I'm Bad",
    artist: "Michael Jackson",
    image: 'assets/images/Jackson.webp',
  ),
  Song(
    title: "You Never Know",
    artist: "BLACKPINK",
    image: 'assets/images/BlackPink.webp',
  ),
  Song(
    title: "Love To Hate Me",
    artist: "BLACKPINK",
    image: 'assets/images/BlackPink.webp',
  ),
  Song(
    title: "Crazy Over You",
    artist: "BLACKPINK",
    image: 'assets/images/BlackPink.webp',
  ),
  Song(
    title: "Bet You Wanna",
    artist: "BLACKPINK",
    image: 'assets/images/BlackPink.webp',
  ),
  Song(
    title: "Lovesick Girls",
    artist: "BLACKPINK",
    image: 'assets/images/BlackPink.webp',
  ),
  Song(
    title: "Pretty Savage",
    artist: "BLACKPINK",
    image: 'assets/images/BlackPink.webp',
  ),
  Song(
    title: "Ice Cream",
    artist: "BLACKPINK ft. Selena Gomez",
    image: 'assets/images/BlackPink.webp',
  ),
  Song(
    title: "How You Like That",
    artist: "BLACKPINK",
    image: 'assets/images/BlackPink.webp',
  ),
  Song(
    title: "Ready For Love",
    artist: "BLACKPINK",
    image: 'assets/images/BornPink.webp',
  ),
  Song(
    title: "Hard To Love",
    artist: "BLACKPINK",
    image: 'assets/images/BornPink.webp',
  ),
  Song(
    title: "Yeah Yeah Yeah",
    artist: "BLACKPINK",
    image: 'assets/images/BornPink.webp',
  ),
  Song(
    title: "The Happiest Girl",
    artist: "BLACKPINK",
    image: 'assets/images/BornPink.webp',
  ),
  Song(
    title: "Typa Girl",
    artist: "BLACKPINK",
    image: 'assets/images/BornPink.webp',
  ),
  Song(
    title: "Pink Venom",
    artist: "BLACKPINK",
    image: 'assets/images/BornPink.webp',
  ),
  Song(
    title: "Shut Down",
    artist: "BLACKPINK",
    image: 'assets/images/BornPink.webp',
  ),
  Song(
    title: "Tally",
    artist: "BLACKPINK",
    image: 'assets/images/BornPink.webp',
  ),
  Song(
    title: "DDU-DU DDU-DU",
    artist: "BLACKPINK",
    image: 'assets/images/BP.jpg',
  ),
  Song(
    title: "Forever Young",
    artist: "BLACKPINK",
    image: 'assets/images/BP.jpg',
  ),
  Song(
    title: "See U Later",
    artist: "BLACKPINK",
    image: 'assets/images/BP.jpg',
  ),
  Song(
    title: "Boombayah",
    artist: "BLACKPINK",
    image: 'assets/images/BP.jpg',
  ),
  Song(
    title: "As If It's Your Last",
    artist: "BLACKPINK",
    image: 'assets/images/BP.jpg',
  ),
  Song(
    title: "Santa Tell Me",
    artist: "Ariana Grande",
    image: 'assets/images/Santa Tell Me.jpg',
  ),
  Song(
    title: "Love Story",
    artist: "Taylor Swift",
    image: 'assets/images/Love story.jpg',
  ),
  Song(
    title: "You Belong To Me",
    artist: "Taylor Swift",
    image: 'assets/images/You belong to me.jpg',
  ),
  Song(
    title: "Cruel Summer",
    artist: "Taylor Swift",
    image: 'assets/images/Cruel Summer.jpg',
  ),
  Song(
    title: "Blank Space",
    artist: "Taylor Swift",
    image: 'assets/images/Blankspace.webp',
  ),
  Song(
    title: "Baby",
    artist: "Justin Bieber",
    image: 'assets/images/Baby.jpg',
  ),
  Song(
    title: "Beauty And A Beat",
    artist: "Justin Bieber ft. Nicki Minaj",
    image: 'assets/images/Baby.jpg',
  ),
  Song(
    title: "Champion",
    artist: "Unknown Artist",
    image: 'assets/images/Deadline.jpg',
  ),
  Song(
    title: "Fxxxboy",
    artist: "Unknown Artist",
    image: 'assets/images/Deadline.jpg',
  ),
  Song(
    title: "JUMP",
    artist: "Unknown Artist",
    image: 'assets/images/Deadline.jpg',
  ),
];

const List<Song> defaultLoginLikedSongs = [
  Song(
    title: "I'm Bad",
    artist: "Michael Jackson",
    image: 'assets/images/Jackson.webp',
  ),
  Song(
    title: "Crazy Over You",
    artist: "BLACKPINK",
    image: 'assets/images/BlackPink.webp',
  ),
  Song(
    title: "Lovesick Girls",
    artist: "BLACKPINK",
    image: 'assets/images/BlackPink.webp',
  ),
  Song(
    title: "Ice Cream",
    artist: "BLACKPINK ft. Selena Gomez",
    image: 'assets/images/BlackPink.webp',
  ),
  Song(
    title: "Ready For Love",
    artist: "BLACKPINK",
    image: 'assets/images/BornPink.webp',
  ),
  Song(
    title: "Tally",
    artist: "BLACKPINK",
    image: 'assets/images/BornPink.webp',
  ),
  Song(
    title: "Forever Young",
    artist: "BLACKPINK",
    image: 'assets/images/BP.jpg',
  ),
  Song(
    title: "Boombayah",
    artist: "BLACKPINK",
    image: 'assets/images/BP.jpg',
  ),
  Song(
    title: "As If It's Your Last",
    artist: "BLACKPINK",
    image: 'assets/images/BP.jpg',
  ),
  Song(
    title: "Santa Tell Me",
    artist: "Ariana Grande",
    image: 'assets/images/Santa Tell Me.jpg',
  ),
  Song(
    title: "Cruel Summer",
    artist: "Taylor Swift",
    image: 'assets/images/Cruel Summer.jpg',
  ),
  Song(
    title: "Baby",
    artist: "Justin Bieber",
    image: 'assets/images/Baby.jpg',
  ),
  Song(
    title: "Beauty And A Beat",
    artist: "Justin Bieber ft. Nicki Minaj",
    image: 'assets/images/Baby.jpg',
  ),
  Song(
    title: "Champion",
    artist: "Unknown Artist",
    image: 'assets/images/Deadline.jpg',
  ),
  Song(
    title: "Fxxxboy",
    artist: "Unknown Artist",
    image: 'assets/images/Deadline.jpg',
  ),
  Song(
    title: "JUMP",
    artist: "Unknown Artist",
    image: 'assets/images/Deadline.jpg',
  ),
];

const List<FavoriteArtist> defaultLoginFavoriteArtists = [
  FavoriteArtist(name: 'LISA', image: 'assets/images/Lisa.webp'),
  FavoriteArtist(name: 'ROSE', image: 'assets/images/ROse.webp'),
  FavoriteArtist(name: 'JENNIE', image: 'assets/images/Jennie.webp'),
  FavoriteArtist(name: 'JISOO', image: 'assets/images/Jisoo.webp'),
  FavoriteArtist(name: 'ARIANA GRANDE', image: 'assets/images/ariana.jpg'),
];

String getSongFile(String song) {
  switch (song) {
    case "Ice Cream":
      return "02 - Ice Cream.mp3";
    case "Lovesick Girls":
      return "05 - Lovesick Girls.mp3";
    case "Crazy Over You":
      return "06 - Crazy Over You.mp3";
    case "Tally":
      return "07 - Tally.mp3";
    case "Ready For Love":
      return "08 - Ready For Love.mp3";
    case "Santa Tell Me":
      return "Ariana Grande - Santa Tell Me.mp3";
    case "As If It's Your Last":
      return "As If It's Your Last(1).mp3";
    case "Baby":
      return "Baby.mp3";
    case "I'm Bad":
      return "Bad.mp3";
    case "Forever Young":
      return "BLACKPINK - Forever Young.mp3";
    case "Boombayah":
      return "BOOMBAYAH.mp3";
    case "Champion":
      return "Champion.mp3";
    case "Fxxxboy":
      return "Fxxxboy.mp3";
    case "JUMP":
      return "JUMP.mp3";
    case "Beauty And A Beat":
      return "Justin Bieber - Beauty And A Beat.mp3";
    case "Cruel Summer":
      return "Taylor Swift - Cruel Summer.mp3";
    default:
      return "";
  }
}

class UserAccountController extends ChangeNotifier {
  String username = 'DarkFlames';
  String registeredEmail = '';
  String registeredPassword = '';
  List<Song> likedSongs = List<Song>.from(defaultLoginLikedSongs);
  List<FavoriteArtist> favoriteArtists =
      List<FavoriteArtist>.from(defaultLoginFavoriteArtists);

  void registerNewAccount({
    required String email,
    required String password,
    required String newUsername,
  }) {
    registeredEmail = email.trim();
    registeredPassword = password;
    username = newUsername.trim();
    likedSongs = [];
    favoriteArtists = [];
    notifyListeners();
  }

  void loginUser({
    required String email,
    required String password,
  }) {
    final trimmedEmail = email.trim();
    final isRegisteredUser = registeredEmail.isNotEmpty &&
        trimmedEmail == registeredEmail &&
        password == registeredPassword;

    if (isRegisteredUser) {
      if (username.trim().isEmpty) {
        username = 'DarkFlames';
      }
      if (likedSongs.isEmpty) {
        likedSongs = List<Song>.from(defaultLoginLikedSongs);
      }
      if (favoriteArtists.isEmpty) {
        favoriteArtists = List<FavoriteArtist>.from(defaultLoginFavoriteArtists);
      }
    } else {
      username = 'DarkFlames';
      likedSongs = List<Song>.from(defaultLoginLikedSongs);
      favoriteArtists = List<FavoriteArtist>.from(defaultLoginFavoriteArtists);
    }

    notifyListeners();
  }

  void toggleLikedSong(Song song) {
    final updated = List<Song>.from(likedSongs);
    final exists = updated.any((item) => item.title == song.title);
    if (exists) {
      updated.removeWhere((item) => item.title == song.title);
    } else {
      updated.add(song);
    }
    likedSongs = updated;
    notifyListeners();
  }
}

final UserAccountController userAccountController = UserAccountController();

class AudioController extends ChangeNotifier {
  final AudioPlayer player = AudioPlayer();

  String currentSong = '';
  String currentArtist = '';
  String currentImage = '';
  bool isPlaying = false;
  Duration duration = Duration.zero;
  Duration position = Duration.zero;
  Duration _lastUiSecond = Duration.zero;

  final List<Song> recentlyPlayed = [
    const Song(
      title: "Lovesick Girls",
      artist: "BLACKPINK",
      image: 'assets/images/BlackPink.webp',
    ),
    const Song(
      title: "Pretty Savage",
      artist: "BLACKPINK",
      image: 'assets/images/BlackPink.webp',
    ),
    const Song(
      title: "Ice Cream",
      artist: "BLACKPINK ft. Selena Gomez",
      image: 'assets/images/BlackPink.webp',
    ),
  ];

  AudioController() {
    player.onDurationChanged.listen((newDuration) {
      duration = newDuration;
      notifyListeners();
    });

    player.onPositionChanged.listen((newPosition) {
      final currentSecond = Duration(seconds: newPosition.inSeconds);
      if (currentSecond == _lastUiSecond && newPosition != Duration.zero) return;
      _lastUiSecond = currentSecond;
      position = newPosition;
      notifyListeners();
    });

    player.onPlayerComplete.listen((_) {
      isPlaying = false;
      position = Duration.zero;
      _lastUiSecond = Duration.zero;
      notifyListeners();
    });
  }

  double get progress {
    if (duration.inMilliseconds <= 0) return 0.0;
    return (position.inMilliseconds / duration.inMilliseconds)
        .clamp(0.0, 1.0)
        .toDouble();
  }

  void _recordRecent(Song song) {
    recentlyPlayed.removeWhere((item) => item.title == song.title);
    recentlyPlayed.insert(0, song);
    if (recentlyPlayed.length > 10) {
      recentlyPlayed.removeLast();
    }
  }

  Future<void> playSong(
    BuildContext context, {
    required String title,
    required String artist,
    required String image,
  }) async {
    final isSameSong = currentSong == title;
    currentSong = title;
    currentArtist = artist;
    currentImage = image;
    _recordRecent(Song(title: title, artist: artist, image: image));

    if (isSameSong && isPlaying) {
      notifyListeners();
      return;
    }

    if (isSameSong && duration > Duration.zero && position > Duration.zero) {
      await player.resume();
      isPlaying = true;
      notifyListeners();
      return;
    }

    final file = getSongFile(title);
    if (file.isEmpty) {
      isPlaying = false;
      duration = Duration.zero;
      position = Duration.zero;
      _lastUiSecond = Duration.zero;
      notifyListeners();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('No MP3 file is configured for "$title".'),
          ),
        );
      }
      return;
    }

    try {
      position = Duration.zero;
      _lastUiSecond = Duration.zero;
      await player.stop();
      await player.play(AssetSource('audio/$file'));
      isPlaying = true;
      notifyListeners();
    } catch (error) {
      isPlaying = false;
      notifyListeners();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Unable to play this song: $error')),
        );
      }
    }
  }

  Future<void> togglePlayback(BuildContext context) async {
    if (currentSong.isEmpty) return;

    if (isPlaying) {
      await player.pause();
      isPlaying = false;
      notifyListeners();
    } else {
      if (duration > Duration.zero) {
        await player.resume();
        isPlaying = true;
        notifyListeners();
      } else {
        await playSong(
          context,
          title: currentSong,
          artist: currentArtist,
          image: currentImage,
        );
      }
    }
  }

  Future<void> stopAndReset() async {
    await player.stop();
    currentSong = '';
    currentArtist = '';
    currentImage = '';
    isPlaying = false;
    duration = Duration.zero;
    position = Duration.zero;
    _lastUiSecond = Duration.zero;
    notifyListeners();
  }

  void scrubTo(double value) {
    if (duration.inMilliseconds <= 0) return;
    position = Duration(
      milliseconds: (duration.inMilliseconds * value).round(),
    );
    notifyListeners();
  }

  Future<void> seekTo(double value) async {
    if (duration.inMilliseconds <= 0) return;
    final newPosition = Duration(
      milliseconds: (duration.inMilliseconds * value).round(),
    );
    await player.seek(newPosition);
    position = newPosition;
    _lastUiSecond = Duration(seconds: newPosition.inSeconds);
    notifyListeners();
  }
}

final AudioController audioController = AudioController();

void toggleLikedSong(BuildContext context, Song song) {
  final exists =
      userAccountController.likedSongs.any((item) => item.title == song.title);
  userAccountController.toggleLikedSong(song);

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        exists
            ? 'Removed "${song.title}" from Liked Songs'
            : 'Added "${song.title}" to Liked Songs',
      ),
      duration: const Duration(seconds: 1),
    ),
  );
}

Widget _safeAssetImage(
  String path, {
  double? width,
  double? height,
  BoxFit fit = BoxFit.cover,
  BorderRadius? borderRadius,
}) {
  Widget imageWidget = Image.asset(
    path,
    width: width,
    height: height,
    fit: fit,
    errorBuilder: (context, error, stackTrace) {
      return Container(
        width: width,
        height: height,
        color: const Color(0xFF2B3F73),
        alignment: Alignment.center,
        child: const Icon(
          Icons.music_note,
          color: Colors.white70,
          size: 20,
        ),
      );
    },
  );

  if (borderRadius != null) {
    imageWidget = ClipRRect(
      borderRadius: borderRadius,
      child: imageWidget,
    );
  }

  return imageWidget;
}

Widget _safeArtistAvatar(
  String path, {
  required double radius,
}) {
  return CircleAvatar(
    radius: radius,
    backgroundColor: const Color(0xFF2B3F73),
    child: ClipOval(
      child: Image.asset(
        path,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(
            Icons.person,
            color: Colors.white70,
            size: 24,
          );
        },
      ),
    ),
  );
}

void navigateToTab(BuildContext context, int tabIndex) {
  if (tabIndex == 0) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  } else if (tabIndex == 1) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SearchScreen()),
    );
  } else if (tabIndex == 2) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProfileScreen()),
    );
  }
}

Widget buildBottomNavBar(BuildContext context, {required int activeIndex}) {
  return Container(
    height: 70,
    color: const Color(0xFF7085AA),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          icon: Icon(
            Icons.home,
            size: 30,
            color: activeIndex == 0 ? Colors.black : Colors.black87,
          ),
          onPressed: () {
            if (activeIndex != 0) navigateToTab(context, 0);
          },
        ),
        IconButton(
          icon: Icon(
            Icons.search,
            size: 30,
            color: activeIndex == 1 ? Colors.black : Colors.black87,
          ),
          onPressed: () {
            if (activeIndex != 1) navigateToTab(context, 1);
          },
        ),
        IconButton(
          icon: Icon(
            Icons.person,
            size: 30,
            color: activeIndex == 2 ? Colors.black : Colors.black87,
          ),
          onPressed: () {
            if (activeIndex != 2) navigateToTab(context, 2);
          },
        ),
      ],
    ),
  );
}

Widget buildMiniPlayer(BuildContext context) {
  return AnimatedBuilder(
    animation: Listenable.merge([audioController, userAccountController]),
    builder: (context, _) {
      if (audioController.currentSong.isEmpty) {
        return const SizedBox.shrink();
      }
      final liked = userAccountController.likedSongs.any(
        (s) => s.title == audioController.currentSong,
      );
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NowPlayingScreen(
                songTitle: audioController.currentSong,
                artist: audioController.currentArtist,
                image: audioController.currentImage,
              ),
            ),
          );
        },
        child: Container(
          height: 60,
          color: const Color(0xFF3A4934),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                _safeAssetImage(
                  audioController.currentImage,
                  width: 40,
                  height: 40,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        audioController.currentSong,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        audioController.currentArtist,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    liked ? Icons.check_circle : Icons.add_circle_outline,
                    color: liked ? Colors.greenAccent : Colors.white70,
                  ),
                  onPressed: () {
                    toggleLikedSong(
                      context,
                      Song(
                        title: audioController.currentSong,
                        artist: audioController.currentArtist,
                        image: audioController.currentImage,
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: Icon(
                    audioController.isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Colors.black,
                  ),
                  onPressed: () {
                    audioController.togglePlayback(context);
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _circleSize;

  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _circleSize = Tween<double>(
      begin: 80,
      end: 1200,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _controller.forward();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const SignInScreen(),
        ),
      );
    });
  }

  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBuilder(
        animation: _circleSize,
        builder: (context, child) {
          return Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: _circleSize.value,
                  height: _circleSize.value,
                  decoration: const BoxDecoration(
                    color: Color(0xFF16254F),
                    shape: BoxShape.circle,
                  ),
                ),
                _safeAssetImage(
                  'assets/images/sparkhub_logo.png',
                  width: 120,
                  height: 120,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _UsernamePromptDialog extends StatefulWidget {
  const _UsernamePromptDialog();

  @override
  State<_UsernamePromptDialog> createState() => _UsernamePromptDialogState();
}

class _UsernamePromptDialogState extends State<_UsernamePromptDialog> {
  final TextEditingController _controller = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final entered = _controller.text.trim();
    if (entered.isEmpty) {
      setState(() {
        _errorText = 'Username is required';
      });
      return;
    }
    Navigator.pop(context, entered);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Enter Your Username'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textInputAction: TextInputAction.done,
        onChanged: (_) {
          if (_errorText != null) {
            setState(() {
              _errorText = null;
            });
          }
        },
        onSubmitted: (_) => _submit(),
        decoration: InputDecoration(
          hintText: 'Username',
          errorText: _errorText,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    final trimmed = email.trim();
    return trimmed.contains('@') && trimmed.contains('.');
  }

  Future<void> _handleCreate() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty && password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email and password.')),
      );
      return;
    }

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email.')),
      );
      return;
    }

    if (!_isValidEmail(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid email address.')),
      );
      return;
    }

    if (password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your password.')),
      );
      return;
    }

    final confirmedUsername = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const _UsernamePromptDialog(),
    );

    if (!mounted || confirmedUsername == null) return;

    userAccountController.registerNewAccount(
      email: email,
      password: password,
      newUsername: confirmedUsername,
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: _safeAssetImage(
              'assets/images/Sign In.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 205,
            left: 55,
            right: 55,
            child: SizedBox(
              height: 45,
              child: TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Email',
                  prefixIcon: const Icon(Icons.email_outlined),
                  filled: true,
                  fillColor: const Color(0xFFF5AA87),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 265,
            left: 55,
            right: 55,
            child: SizedBox(
              height: 45,
              child: TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  hintText: 'Enter Your Password',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: Colors.black,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF5AA87),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 330,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                width: 120,
                height: 35,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF39D353),
                    foregroundColor: Colors.black,
                  ),
                  onPressed: _handleCreate,
                  child: const Text(
                    'Create',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                width: 85,
                height: 24,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF962B),
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty && password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email and password.')),
      );
      return;
    }

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email.')),
      );
      return;
    }

    if (password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your password.')),
      );
      return;
    }

    if (userAccountController.registeredEmail.isNotEmpty) {
      if (email != userAccountController.registeredEmail ||
          password != userAccountController.registeredPassword) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid email or password.')),
        );
        return;
      }
    }

    userAccountController.loginUser(
      email: email,
      password: password,
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: _safeAssetImage(
              'assets/images/Login.png',
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 320,
            left: 42,
            right: 42,
            child: SizedBox(
              height: 38,
              child: TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Email',
                  prefixIcon: const Icon(
                    Icons.email_outlined,
                    size: 20,
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF5AA87),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(3),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 370,
            left: 42,
            right: 42,
            child: SizedBox(
              height: 38,
              child: TextField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  hintText: 'Enter Your Password',
                  prefixIcon: const Icon(
                    Icons.lock_outline,
                    size: 20,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                      size: 18,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF5AA87),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(3),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 425,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                width: 120,
                height: 32,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF39D353),
                    foregroundColor: Colors.black,
                  ),
                  onPressed: _handleLogin,
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 465,
            left: 0,
            right: 0,
            child: Center(
              child: TextButton(
                onPressed: () {},
                child: const Text(
                  'Forgot Password',
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                width: 85,
                height: 22,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF962B),
                    padding: EdgeInsets.zero,
                  ),
                  onPressed: () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    } else {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignInScreen(),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget artistCard(String image, String title) {
    return Container(
      width: 150,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFF6D6D6D),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          _safeAssetImage(
            image,
            width: 50,
            height: 50,
            borderRadius: BorderRadius.circular(5),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF16254F),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(15, 10, 15, 12),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: _safeAssetImage(
                        'assets/images/sparkhub_logo.png',
                        width: 55,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        artistCard(
                          'assets/images/blackpink.jpg',
                          'BLACKPINK',
                        ),
                        artistCard(
                          'assets/images/Twice.webp',
                          'TWICE',
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LikedSongsScreen(),
                              ),
                            );
                          },
                          child: artistCard(
                            'assets/images/liked.png',
                            'Liked Songs',
                          ),
                        ),
                        artistCard(
                          'assets/images/OIP (7).webp',
                          'Taylor Swift',
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        artistCard(
                          'assets/images/justin.jpg',
                          'Justin Bieber',
                        ),
                        artistCard(
                          'assets/images/ariana.jpg',
                          'Ariana Grande',
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListView(
                          padding: const EdgeInsets.all(16),
                          children: [
                            const Text(
                              'Recommended For You',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 15),
                            ListTile(
                              leading: _safeAssetImage(
                                'assets/images/Cruel Summer.jpg',
                                width: 50,
                                height: 50,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              title: const Text('Cruel Summer'),
                              subtitle: const Text('Taylor Swift'),
                              trailing: const Icon(Icons.play_circle_fill),
                              onTap: () {
                                audioController.playSong(
                                  context,
                                  title: 'Cruel Summer',
                                  artist: 'Taylor Swift',
                                  image: 'assets/images/Cruel Summer.jpg',
                                );
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const NowPlayingScreen(
                                      songTitle: 'Cruel Summer',
                                      artist: 'Taylor Swift',
                                      image: 'assets/images/Cruel Summer.jpg',
                                    ),
                                  ),
                                );
                              },
                            ),
                            ListTile(
                              leading: _safeAssetImage(
                                'assets/images/Love story.jpg',
                                width: 50,
                                height: 50,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              title: const Text('Love Story'),
                              subtitle: const Text('Taylor Swift'),
                              trailing: const Icon(Icons.play_circle_fill),
                              onTap: () {
                                audioController.playSong(
                                  context,
                                  title: 'Love Story',
                                  artist: 'Taylor Swift',
                                  image: 'assets/images/Love story.jpg',
                                );
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const NowPlayingScreen(
                                      songTitle: 'Love Story',
                                      artist: 'Taylor Swift',
                                      image: 'assets/images/Love story.jpg',
                                    ),
                                  ),
                                );
                              },
                            ),
                            ListTile(
                              leading: _safeAssetImage(
                                'assets/images/Baby.jpg',
                                width: 50,
                                height: 50,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              title: const Text('Baby'),
                              subtitle: const Text('Justin Bieber'),
                              trailing: const Icon(Icons.play_circle_fill),
                              onTap: () {
                                audioController.playSong(
                                  context,
                                  title: 'Baby',
                                  artist: 'Justin Bieber',
                                  image: 'assets/images/Baby.jpg',
                                );
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const NowPlayingScreen(
                                      songTitle: 'Baby',
                                      artist: 'Justin Bieber',
                                      image: 'assets/images/Baby.jpg',
                                    ),
                                  ),
                                );
                              },
                            ),
                            ListTile(
                              leading: _safeAssetImage(
                                'assets/images/Santa Tell Me.jpg',
                                width: 50,
                                height: 50,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              title: const Text('Santa Tell Me'),
                              subtitle: const Text('Ariana Grande'),
                              trailing: const Icon(Icons.play_circle_fill),
                              onTap: () {
                                audioController.playSong(
                                  context,
                                  title: 'Santa Tell Me',
                                  artist: 'Ariana Grande',
                                  image: 'assets/images/Santa Tell Me.jpg',
                                );
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const NowPlayingScreen(
                                      songTitle: 'Santa Tell Me',
                                      artist: 'Ariana Grande',
                                      image: 'assets/images/Santa Tell Me.jpg',
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            buildMiniPlayer(context),
            buildBottomNavBar(context, activeIndex: 0),
          ],
        ),
      ),
    );
  }
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  final List<({String name, String role, String image})> _browseArtists = const [
    (
      name: 'BLACKPINK',
      role: 'Artist',
      image: 'assets/images/blackpink.jpg',
    ),
    (
      name: 'Michael Jackson',
      role: 'Artist',
      image: 'assets/images/Jackson.webp',
    ),
    (
      name: 'Justin Bieber',
      role: 'Artist',
      image: 'assets/images/justin.jpg',
    ),
    (
      name: 'TWICE',
      role: 'Artist',
      image: 'assets/images/Twice.webp',
    ),
    (
      name: 'Taylor Swift',
      role: 'Artist',
      image: 'assets/images/OIP (7).webp',
    ),
    (
      name: 'Ariana Grande',
      role: 'Artist',
      image: 'assets/images/ariana.jpg',
    ),
  ];

  final List<({String name, String image})> _featuredMembers = const [
    (name: 'LISA', image: 'assets/images/Lisa.webp'),
    (name: 'ROSE', image: 'assets/images/ROse.webp'),
    (name: 'JENNIE', image: 'assets/images/Jennie.webp'),
    (name: 'JISOO', image: 'assets/images/Jisoo.webp'),
  ];

  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Song> get _matchingSongs {
    final trimmed = _query.trim().toLowerCase();
    if (trimmed.isEmpty) return const [];
    return allCatalogSongs.where((song) {
      return song.title.toLowerCase().contains(trimmed) ||
          song.artist.toLowerCase().contains(trimmed);
    }).toList();
  }

  Widget _artistRowCard(String name, String role, String image) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF6B5D5D),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          _safeAssetImage(
            image,
            width: 44,
            height: 44,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  role,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget build(BuildContext context) {
    final results = _matchingSongs;
    final hasQuery = _query.trim().isNotEmpty;

    return AnimatedBuilder(
      animation: audioController,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFF16254F),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: _safeAssetImage(
                          'assets/images/sparkhub_logo.png',
                          width: 55,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          setState(() {
                            _query = value;
                          });
                        },
                        decoration: InputDecoration(
                          hintText: 'What music do you want to listen today?',
                          hintStyle: const TextStyle(
                            color: Colors.black87,
                            fontSize: 13,
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            color: Colors.black,
                          ),
                          suffixIcon: hasQuery
                              ? IconButton(
                                  icon: const Icon(
                                    Icons.clear,
                                    color: Colors.black,
                                  ),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {
                                      _query = '';
                                    });
                                  },
                                )
                              : null,
                          filled: true,
                          fillColor: const Color(0xFFDADADA),
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (hasQuery) ...[
                        Text(
                          'Songs (${results.length})',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (results.isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Text(
                              'No matching songs found.',
                              style: TextStyle(color: Colors.white70),
                            ),
                          )
                        else
                          ...results.map((song) {
                            final isCurrent =
                                audioController.currentSong == song.title;
                            final playingCurrent =
                                isCurrent && audioController.isPlaying;
                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              decoration: BoxDecoration(
                                color: const Color(0xFF23376B),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ListTile(
                                leading: _safeAssetImage(
                                  song.image,
                                  width: 44,
                                  height: 44,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                title: Text(
                                  song.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  song.artist,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 11,
                                  ),
                                ),
                                trailing: Icon(
                                  playingCurrent
                                      ? Icons.pause_circle_filled
                                      : Icons.play_circle_fill,
                                  color: isCurrent
                                      ? Colors.greenAccent
                                      : Colors.white,
                                ),
                                onTap: () {
                                  audioController.playSong(
                                    context,
                                    title: song.title,
                                    artist: song.artist,
                                    image: song.image,
                                  );
                                },
                              ),
                            );
                          }),
                        const SizedBox(height: 12),
                      ],
                      ..._browseArtists.map(
                        (artist) => _artistRowCard(
                          artist.name,
                          artist.role,
                          artist.image,
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        height: 105,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _featuredMembers.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 16),
                          itemBuilder: (context, index) {
                            final member = _featuredMembers[index];
                            return GestureDetector(
                              onTap: () {
                                _searchController.text = 'BLACKPINK';
                                setState(() {
                                  _query = 'BLACKPINK';
                                });
                              },
                              child: Column(
                                children: [
                                  _safeArtistAvatar(
                                    member.image,
                                    radius: 38,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    member.name,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                buildMiniPlayer(context),
                buildBottomNavBar(context, activeIndex: 1),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([audioController, userAccountController]),
      builder: (context, _) {
        final recentSongs = audioController.recentlyPlayed;
        final likedSongs = userAccountController.likedSongs;
        final favoriteArtists = userAccountController.favoriteArtists;

        return Scaffold(
          backgroundColor: const Color(0xFF16254F),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: _safeAssetImage(
                          'assets/images/sparkhub_logo.png',
                          width: 55,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Profile',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 22),
                        decoration: BoxDecoration(
                          color: const Color(0xFF72C94E),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Column(
                          children: [
                            const CircleAvatar(
                              radius: 42,
                              backgroundColor: Color(0xFFD6D6D6),
                              child: Icon(
                                Icons.person,
                                size: 46,
                                color: Color(0xFF555555),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              userAccountController.username,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.favorite,
                                  color: Colors.red,
                                  size: 20,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '${likedSongs.length}',
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(width: 24),
                                const Icon(
                                  Icons.music_note,
                                  color: Colors.deepPurple,
                                  size: 20,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${allCatalogSongs.length}',
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        'Recently Played',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...recentSongs.map((song) {
                        final isCurrent =
                            audioController.currentSong == song.title;
                        final playingCurrent =
                            isCurrent && audioController.isPlaying;
                        return ListTile(
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 2),
                          leading: _safeAssetImage(
                            song.image,
                            width: 44,
                            height: 44,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          title: Text(
                            song.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text(
                            song.artist,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                            ),
                          ),
                          trailing: Icon(
                            playingCurrent ? Icons.pause : Icons.play_arrow,
                            color: isCurrent
                                ? Colors.greenAccent
                                : Colors.black,
                          ),
                          onTap: () {
                            audioController.playSong(
                              context,
                              title: song.title,
                              artist: song.artist,
                              image: song.image,
                            );
                          },
                        );
                      }),
                      const SizedBox(height: 18),
                      const Text(
                        'Liked Song',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LikedSongsScreen(),
                            ),
                          );
                        },
                        child: Container(
                          height: 52,
                          decoration: BoxDecoration(
                            color: const Color(0xFF6B5D5D),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 52,
                                height: 52,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD9C2F0),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: const Icon(
                                  Icons.favorite,
                                  color: Colors.deepPurpleAccent,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 14),
                              const Expanded(
                                child: Text(
                                  'Liked Song',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 12),
                                child: Text(
                                  '${likedSongs.length}',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        'Favorite Artist',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 14),
                      if (favoriteArtists.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            'No favorite artists yet',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        )
                      else
                        SizedBox(
                          height: 118,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: favoriteArtists.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 20),
                            itemBuilder: (context, index) {
                              final artist = favoriteArtists[index];
                              return SizedBox(
                                width: 88,
                                child: Column(
                                  children: [
                                    _safeArtistAvatar(
                                      artist.image,
                                      radius: 42,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      artist.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      const SizedBox(height: 28),
                      Center(
                        child: SizedBox(
                          width: 130,
                          height: 36,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE53935),
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            onPressed: () async {
                              await audioController.stopAndReset();
                              if (!context.mounted) return;
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const SignInScreen(),
                                ),
                                (route) => false,
                              );
                            },
                            child: const Text(
                              'Logout',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                buildMiniPlayer(context),
                buildBottomNavBar(context, activeIndex: 2),
              ],
            ),
          ),
        );
      },
    );
  }
}

class LikedSongsScreen extends StatefulWidget {
  const LikedSongsScreen({super.key});

  State<LikedSongsScreen> createState() => _LikedSongsScreenState();
}

class _LikedSongsScreenState extends State<LikedSongsScreen> {
  Widget songTile(
    String image,
    String title,
    String artist,
  ) {
    final isCurrent = audioController.currentSong == title;
    final playingCurrent = isCurrent && audioController.isPlaying;

    return ListTile(
      leading: _safeAssetImage(
        image,
        width: 40,
        height: 40,
        borderRadius: BorderRadius.circular(4),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
        ),
      ),
      subtitle: Text(
        artist,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 10,
        ),
      ),
      trailing: Icon(
        playingCurrent ? Icons.pause : Icons.play_arrow,
        color: isCurrent ? Colors.greenAccent : Colors.black,
      ),
      onTap: () {
        audioController.playSong(
          context,
          title: title,
          artist: artist,
          image: image,
        );
      },
    );
  }

  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([audioController, userAccountController]),
      builder: (context, _) {
        final likedSongs = userAccountController.likedSongs;

        return Scaffold(
          backgroundColor: const Color(0xFF16254F),
          body: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 10),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.black,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    const Text(
                      'Liked Song',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: likedSongs.isEmpty
                      ? const Center(
                          child: Text(
                            'No liked songs yet',
                            style: TextStyle(color: Colors.white70),
                          ),
                        )
                      : ListView.builder(
                          itemCount: likedSongs.length,
                          itemBuilder: (context, index) {
                            final song = likedSongs[index];
                            return songTile(song.image, song.title, song.artist);
                          },
                        ),
                ),
                buildMiniPlayer(context),
                buildBottomNavBar(context, activeIndex: 0),
              ],
            ),
          ),
        );
      },
    );
  }
}

class NowPlayingScreen extends StatefulWidget {
  final String songTitle;
  final String artist;
  final String image;

  const NowPlayingScreen({
    super.key,
    required this.songTitle,
    required this.artist,
    required this.image,
  });

  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen> {
  String formatDuration(Duration value) {
    final safeValue = value.isNegative ? Duration.zero : value;
    final minutes = safeValue.inMinutes.remainder(60).toString();
    final seconds = safeValue.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (audioController.currentSong != widget.songTitle) {
        audioController.playSong(
          context,
          title: widget.songTitle,
          artist: widget.artist,
          image: widget.image,
        );
      }
    });
  }

  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([audioController, userAccountController]),
      builder: (context, _) {
        final duration = audioController.duration;
        final position = audioController.position;
        final progress = audioController.progress;
        final liked = userAccountController.likedSongs
            .any((s) => s.title == widget.songTitle);

        return Scaffold(
          backgroundColor: const Color(0xFFB78392),
          body: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 10),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.keyboard_arrow_down,
                        size: 30,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    const Spacer(),
                    const Text(
                      'Liked Songs',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    const Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: Icon(Icons.more_horiz),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color(0xFF2B3F73),
                  ),
                  child: _safeAssetImage(
                    widget.image,
                    width: 300,
                    height: 300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.songTitle,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              widget.artist,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        iconSize: 30,
                        icon: Icon(
                          liked ? Icons.check_circle : Icons.add_circle_outline,
                          color: liked ? Colors.greenAccent : Colors.white,
                        ),
                        onPressed: () {
                          toggleLikedSong(
                            context,
                            Song(
                              title: widget.songTitle,
                              artist: widget.artist,
                              image: widget.image,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Slider(
                  activeColor: Colors.white,
                  inactiveColor: Colors.white54,
                  value: progress,
                  onChanged: duration == Duration.zero
                      ? null
                      : (value) {
                          audioController.scrubTo(value);
                        },
                  onChangeEnd: duration == Duration.zero
                      ? null
                      : (value) async {
                          await audioController.seekTo(value);
                        },
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Text(
                        formatDuration(position),
                        style: const TextStyle(color: Colors.white),
                      ),
                      const Spacer(),
                      Text(
                        '-${formatDuration(duration - position)}',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Icon(
                      Icons.shuffle,
                      color: Colors.white,
                      size: 28,
                    ),
                    const Icon(
                      Icons.skip_previous,
                      color: Colors.white,
                      size: 35,
                    ),
                    IconButton(
                      iconSize: 70,
                      onPressed: () => audioController.togglePlayback(context),
                      icon: Icon(
                        audioController.isPlaying
                            ? Icons.pause_circle_filled
                            : Icons.play_circle_fill,
                        color: Colors.white,
                      ),
                    ),
                    const Icon(
                      Icons.skip_next,
                      color: Colors.white,
                      size: 35,
                    ),
                    const Icon(
                      Icons.repeat,
                      color: Colors.white,
                      size: 28,
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                buildBottomNavBar(context, activeIndex: 0),
              ],
            ),
          ),
        );
      },
    );
  }
}
