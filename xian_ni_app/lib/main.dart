import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:math' as math;

void main() {
  runApp(const XianNiApp());
}

// 仙侠风格配色系统
class XianxiaColors {
  // 青色系（清雅仙气）
  static const qingBai = Color(0xFFC0EBD7);
  static const tongLv = Color(0xFF549688);
  static const shiQing = Color(0xFF7BCFA6);
  static const cuiPiao = Color(0xFF1BD1A5);

  // 墨色系（水墨意境）
  static const moHui = Color(0xFF758A99);
  static const xuanQing = Color(0xFF3D3B4F);
  static const qiHei = Color(0xFF161823);

  // 金色系（华贵点缀）
  static const liuJin = Color(0xFFD4AF37);
  static const chiJin = Color(0xFFF2BE45);
  static const guTong = Color(0xFFB87333);

  // 紫色系（神秘仙气）
  static const tengLuoZi = Color(0xFF8B5CF6);
  static const xiaGuangZi = Color(0xFFC9B1FF);

  // 阅读背景色
  static const xuanZhiBai = Color(0xFFF5F5F0);
  static const xiangYaBai = Color(0xFFFFFBF0);
  static const yueBai = Color(0xFFD6ECF0);
}

// 修炼境界数据
class CultivationRealm {
  final String name;
  final String description;
  final String level;
  final Color color;

  const CultivationRealm({
    required this.name,
    required this.description,
    required this.level,
    required this.color,
  });
}

// 核心人物数据
class Character {
  final String name;
  final String title;
  final String relation;
  final String realm;

  const Character({
    required this.name,
    required this.title,
    required this.relation,
    required this.realm,
  });
}

class XianNiApp extends StatelessWidget {
  const XianNiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '仙逆',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'serif',
        colorScheme: ColorScheme.fromSeed(
          seedColor: XianxiaColors.tongLv,
          brightness: Brightness.dark,
        ),
      ),
      home: const XianNiHomePage(),
    );
  }
}

class XianNiHomePage extends StatefulWidget {
  const XianNiHomePage({super.key});

  @override
  State<XianNiHomePage> createState() => _XianNiHomePageState();
}

class _XianNiHomePageState extends State<XianNiHomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  int _selectedIndex = 0;

  final List<CultivationRealm> realms = const [
    CultivationRealm(name: '凝气期', description: '吞吐灵气，形成气旋', level: '第一步', color: XianxiaColors.qingBai),
    CultivationRealm(name: '筑基期', description: '凡体蜕变修炼体质', level: '第一步', color: XianxiaColors.shiQing),
    CultivationRealm(name: '结丹期', description: '灵力凝聚成金丹', level: '第一步', color: XianxiaColors.tongLv),
    CultivationRealm(name: '元婴期', description: '金丹碎裂诞生元婴', level: '第一步', color: XianxiaColors.cuiPiao),
    CultivationRealm(name: '化神期', description: '感悟意境形成元神', level: '第一步', color: XianxiaColors.tengLuoZi),
    CultivationRealm(name: '婴变期', description: '灵力化仙力，地仙', level: '第一步', color: XianxiaColors.xiaGuangZi),
    CultivationRealm(name: '问鼎期', description: '仙力与意境融合', level: '第一步', color: XianxiaColors.chiJin),
    CultivationRealm(name: '窥涅期', description: '触摸天地规则之力', level: '第二步', color: XianxiaColors.liuJin),
    CultivationRealm(name: '空劫期', description: '体内形成巨大漩涡', level: '第三步', color: XianxiaColors.guTong),
    CultivationRealm(name: '踏天境', description: '掌控世间轮回', level: '第四步', color: Color(0xFFFFD700)),
  ];

  final List<Character> characters = const [
    Character(name: '王林', title: '主角', relation: '踏天者', realm: '踏天境'),
    Character(name: '李慕婉', title: '道侣', relation: '唯一妻子', realm: '踏天境'),
    Character(name: '司徒南', title: '挚友', relation: '亦师亦友', realm: '阴虚巅峰'),
    Character(name: '玄罗大天尊', title: '师父', relation: '真正良师', realm: '第三步'),
    Character(name: '木冰眉', title: '红颜', relation: '昆虚圣女', realm: '第三步'),
    Character(name: '清水', title: '师兄', relation: '七彩仙尊赤魄', realm: '第三步'),
    Character(name: '遁天', title: '恩师', relation: '炼魂宗老祖', realm: '婴变期'),
    Character(name: '戮默', title: '分身', relation: '杀戮分身', realm: '踏天境'),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 背景渐变
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  XianxiaColors.qiHei,
                  XianxiaColors.xuanQing,
                  Color(0xFF4A4266),
                ],
              ),
            ),
          ),
          // 动态祥云背景
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return CustomPaint(
                painter: CloudPainter(_animationController.value),
                size: Size.infinite,
              );
            },
          ),
          // 远山剪影
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: CustomPaint(
              painter: MountainPainter(),
              size: const Size(double.infinity, 200),
            ),
          ),
          // 主内容
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: _buildContent(),
                ),
                _buildBottomNav(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // 八卦法阵装饰
          SizedBox(
            height: 80,
            width: 80,
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _animationController.value * 2 * math.pi,
                  child: CustomPaint(
                    painter: BaguaPainter(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          // 标题 - Liquid Glass 效果
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(38),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withAlpha(51),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: XianxiaColors.tongLv.withAlpha(51),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Column(
                  children: [
                    Text(
                      '仙逆',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 8,
                        shadows: [
                          Shadow(
                            color: XianxiaColors.cuiPiao,
                            blurRadius: 20,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '顺为凡 · 逆则仙',
                      style: TextStyle(
                        fontSize: 14,
                        color: XianxiaColors.shiQing,
                        letterSpacing: 4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return IndexedStack(
      index: _selectedIndex,
      children: [
        _buildWorldView(),
        _buildCultivationRealms(),
        _buildCharacters(),
      ],
    );
  }

  Widget _buildWorldView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildGlassCard(
            title: '宇宙架构',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTreeItem('宇宙苍穹（四大界）', 0),
                _buildTreeItem('└── 逆尘界', 1),
                _buildTreeItem('    └── 仙罡大陆', 2),
                _buildTreeItem('        ├── 仙族领地（五州七十二洲）', 3),
                _buildTreeItem('        ├── 古族领地（三十六郡）', 3),
                _buildTreeItem('        └── 洞府界', 3),
                _buildTreeItem('            ├── 四大仙界', 4),
                _buildTreeItem('            └── 四大星域', 4),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildGlassCard(
            title: '四大星域',
            child: Column(
              children: [
                _buildStarDomainItem('昆虚星域', '雨之仙界', '青霖仙帝'),
                _buildStarDomainItem('罗天星域', '雷之仙界', '白凡仙帝'),
                _buildStarDomainItem('云海星域', '风之仙界', '红杉子老祖'),
                _buildStarDomainItem('召河星域', '闪之仙界', '—'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTreeItem(String text, int level) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          color: level == 0
              ? XianxiaColors.chiJin
              : level == 1
                  ? XianxiaColors.shiQing
                  : Colors.white.withAlpha(204),
          fontFamily: 'monospace',
        ),
      ),
    );
  }

  Widget _buildStarDomainItem(String name, String realm, String leader) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: XianxiaColors.shiQing,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: XianxiaColors.shiQing.withAlpha(128),
                  blurRadius: 8,
                ),
              ],
            ),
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
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '$realm · $leader',
                  style: TextStyle(
                    color: Colors.white.withAlpha(153),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCultivationRealms() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: realms.length,
      itemBuilder: (context, index) {
        final realm = realms[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildRealmCard(realm, index),
        );
      },
    );
  }

  Widget _buildRealmCard(CultivationRealm realm, int index) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(25),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: realm.color.withAlpha(77),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      realm.color.withAlpha(77),
                      realm.color.withAlpha(26),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: realm.color.withAlpha(128),
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      color: realm.color,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          realm.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: XianxiaColors.liuJin.withAlpha(51),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            realm.level,
                            style: const TextStyle(
                              color: XianxiaColors.chiJin,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      realm.description,
                      style: TextStyle(
                        color: Colors.white.withAlpha(153),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: realm.color.withAlpha(128),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCharacters() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.9,
      ),
      itemCount: characters.length,
      itemBuilder: (context, index) {
        final character = characters[index];
        return _buildCharacterCard(character);
      },
    );
  }

  Widget _buildCharacterCard(Character character) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(25),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withAlpha(51),
              width: 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      XianxiaColors.tongLv,
                      XianxiaColors.shiQing,
                    ],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: XianxiaColors.shiQing.withAlpha(102),
                      blurRadius: 16,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    character.name[0],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                character.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: XianxiaColors.liuJin.withAlpha(51),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  character.title,
                  style: const TextStyle(
                    color: XianxiaColors.chiJin,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                character.relation,
                style: TextStyle(
                  color: Colors.white.withAlpha(153),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                character.realm,
                style: const TextStyle(
                  color: XianxiaColors.shiQing,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlassCard({required String title, required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(25),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withAlpha(51),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1F2687).withAlpha(94),
                blurRadius: 32,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 4,
                    height: 20,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          XianxiaColors.shiQing,
                          XianxiaColors.tongLv,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              child,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(25),
            border: Border(
              top: BorderSide(
                color: Colors.white.withAlpha(51),
                width: 1,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.public, '世界观'),
              _buildNavItem(1, Icons.trending_up, '境界'),
              _buildNavItem(2, Icons.people, '人物'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? XianxiaColors.tongLv.withAlpha(51)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? XianxiaColors.shiQing : Colors.white.withAlpha(153),
              size: 22,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: XianxiaColors.shiQing,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// 祥云绘制器
class CloudPainter extends CustomPainter {
  final double animationValue;

  CloudPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill;

    // 绘制多朵飘动的祥云
    for (int i = 0; i < 5; i++) {
      final offsetX = (animationValue * size.width + i * size.width / 3) % (size.width + 200) - 100;
      final offsetY = 50.0 + i * 80;
      final opacity = 0.1 + (i % 3) * 0.05;

      paint.color = XianxiaColors.shiQing.withAlpha((opacity * 255).toInt());
      _drawCloud(canvas, Offset(offsetX, offsetY), 40 + i * 10.0, paint);
    }
  }

  void _drawCloud(Canvas canvas, Offset center, double size, Paint paint) {
    final path = Path();
    path.moveTo(center.dx - size * 0.7, center.dy);
    path.quadraticBezierTo(
      center.dx - size * 0.8, center.dy - size * 0.3,
      center.dx - size * 0.4, center.dy - size * 0.3,
    );
    path.quadraticBezierTo(
      center.dx - size * 0.3, center.dy - size * 0.6,
      center.dx, center.dy - size * 0.4,
    );
    path.quadraticBezierTo(
      center.dx + size * 0.3, center.dy - size * 0.6,
      center.dx + size * 0.5, center.dy - size * 0.2,
    );
    path.quadraticBezierTo(
      center.dx + size * 0.8, center.dy - size * 0.1,
      center.dx + size * 0.7, center.dy,
    );
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CloudPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}

// 远山剪影绘制器
class MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // 第一层山（远山，较淡）
    final paint1 = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          XianxiaColors.moHui.withAlpha(102),
          XianxiaColors.moHui.withAlpha(13),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path1 = Path();
    path1.moveTo(0, size.height);
    path1.lineTo(0, size.height * 0.5);
    path1.quadraticBezierTo(size.width * 0.2, size.height * 0.2, size.width * 0.35, size.height * 0.4);
    path1.quadraticBezierTo(size.width * 0.5, size.height * 0.15, size.width * 0.65, size.height * 0.35);
    path1.quadraticBezierTo(size.width * 0.8, size.height * 0.1, size.width, size.height * 0.3);
    path1.lineTo(size.width, size.height);
    path1.close();
    canvas.drawPath(path1, paint1);

    // 第二层山（近山，较深）
    final paint2 = Paint()
      ..color = XianxiaColors.moHui.withAlpha(77);

    final path2 = Path();
    path2.moveTo(0, size.height);
    path2.lineTo(0, size.height * 0.7);
    path2.quadraticBezierTo(size.width * 0.3, size.height * 0.35, size.width * 0.5, size.height * 0.55);
    path2.quadraticBezierTo(size.width * 0.7, size.height * 0.3, size.width, size.height * 0.5);
    path2.lineTo(size.width, size.height);
    path2.close();
    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 八卦法阵绘制器
class BaguaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 2;

    // 发光效果
    final glowPaint = Paint()
      ..color = XianxiaColors.shiQing.withAlpha(77)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.drawCircle(center, radius, glowPaint);

    // 外圈
    final outerPaint = Paint()
      ..color = XianxiaColors.tongLv
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, radius, outerPaint);

    // 内圈
    final innerPaint = Paint()
      ..color = XianxiaColors.shiQing
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(center, radius * 0.85, innerPaint);

    // 中心太极圈
    final taijiRadius = radius * 0.35;
    canvas.drawCircle(center, taijiRadius, innerPaint);

    // 太极鱼眼
    final eyePaint = Paint()
      ..color = XianxiaColors.xuanZhiBai
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(center.dx, center.dy - taijiRadius * 0.4),
      taijiRadius * 0.12,
      eyePaint,
    );

    eyePaint.color = XianxiaColors.tongLv;
    canvas.drawCircle(
      Offset(center.dx, center.dy + taijiRadius * 0.4),
      taijiRadius * 0.12,
      eyePaint,
    );

    // 八卦线条
    final linePaint = Paint()
      ..color = XianxiaColors.shiQing.withAlpha(128)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int i = 0; i < 8; i++) {
      final angle = i * math.pi / 4;
      final startRadius = radius * 0.5;
      final endRadius = radius * 0.8;

      final startPoint = Offset(
        center.dx + startRadius * math.cos(angle),
        center.dy + startRadius * math.sin(angle),
      );
      final endPoint = Offset(
        center.dx + endRadius * math.cos(angle),
        center.dy + endRadius * math.sin(angle),
      );

      canvas.drawLine(startPoint, endPoint, linePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
