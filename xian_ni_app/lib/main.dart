import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:math' as math;

void main() {
  runApp(const XianNiApp());
}

// 仙侠风格配色系统 - 更大胆的配色
class XianxiaColors {
  // 主色调
  static const primary = Color(0xFF6366F1); // 靛蓝紫
  static const primaryLight = Color(0xFF818CF8);
  static const primaryDark = Color(0xFF4F46E5);

  // 仙气青色
  static const cyan = Color(0xFF06B6D4);
  static const cyanLight = Color(0xFF22D3EE);
  static const cyanDark = Color(0xFF0891B2);

  // 金色系
  static const gold = Color(0xFFF59E0B);
  static const goldLight = Color(0xFFFBBF24);
  static const goldDark = Color(0xFFD97706);

  // 玫红色
  static const rose = Color(0xFFF43F5E);
  static const roseLight = Color(0xFFFB7185);

  // 翠绿
  static const emerald = Color(0xFF10B981);
  static const emeraldLight = Color(0xFF34D399);

  // 紫色
  static const purple = Color(0xFFA855F7);
  static const purpleLight = Color(0xFFC084FC);

  // 背景色
  static const bgDark = Color(0xFF0F0F1A);
  static const bgCard = Color(0xFF1A1A2E);
  static const bgCardLight = Color(0xFF252542);

  // 文字色
  static const textPrimary = Color(0xFFF8FAFC);
  static const textSecondary = Color(0xFF94A3B8);
  static const textMuted = Color(0xFF64748B);
}

// 修炼境界数据
class CultivationRealm {
  final String name;
  final String description;
  final String level;
  final List<Color> gradient;
  final String icon;

  const CultivationRealm({
    required this.name,
    required this.description,
    required this.level,
    required this.gradient,
    required this.icon,
  });
}

// 核心人物数据
class Character {
  final String name;
  final String title;
  final String relation;
  final String realm;
  final List<Color> gradient;

  const Character({
    required this.name,
    required this.title,
    required this.relation,
    required this.realm,
    required this.gradient,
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
        fontFamily: 'PingFang SC',
        brightness: Brightness.dark,
        scaffoldBackgroundColor: XianxiaColors.bgDark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: XianxiaColors.primary,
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
    with TickerProviderStateMixin {
  late AnimationController _bgAnimController;
  late AnimationController _floatController;
  int _selectedIndex = 0;

  final List<CultivationRealm> realms = const [
    CultivationRealm(
      name: '凝气期',
      description: '吞吐灵气，形成气旋，产生神识',
      level: '第一步',
      gradient: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
      icon: '🌀',
    ),
    CultivationRealm(
      name: '筑基期',
      description: '凡体蜕变为修炼体质，存在极境',
      level: '第一步',
      gradient: [Color(0xFF06B6D4), Color(0xFF0891B2)],
      icon: '🏔️',
    ),
    CultivationRealm(
      name: '结丹期',
      description: '灵力凝聚成金丹，对应一星古神',
      level: '第一步',
      gradient: [Color(0xFF10B981), Color(0xFF059669)],
      icon: '💎',
    ),
    CultivationRealm(
      name: '元婴期',
      description: '金丹碎裂诞生元婴，可逃脱轮回',
      level: '第一步',
      gradient: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
      icon: '👶',
    ),
    CultivationRealm(
      name: '化神期',
      description: '感悟意境，形成元神，二星古神',
      level: '第一步',
      gradient: [Color(0xFFA855F7), Color(0xFF9333EA)],
      icon: '✨',
    ),
    CultivationRealm(
      name: '婴变期',
      description: '灵力化仙力，凡躯化仙躯，地仙',
      level: '第一步',
      gradient: [Color(0xFFF43F5E), Color(0xFFE11D48)],
      icon: '🦋',
    ),
    CultivationRealm(
      name: '问鼎期',
      description: '仙力与意境融合，初步拥有元力',
      level: '第一步',
      gradient: [Color(0xFFF59E0B), Color(0xFFD97706)],
      icon: '🏆',
    ),
    CultivationRealm(
      name: '窥涅期',
      description: '天仙之境，开始触摸天地规则',
      level: '第二步',
      gradient: [Color(0xFFEC4899), Color(0xFFDB2777)],
      icon: '👁️',
    ),
    CultivationRealm(
      name: '空劫期',
      description: '体内形成巨大漩涡，天尊之境',
      level: '第三步',
      gradient: [Color(0xFF6366F1), Color(0xFF4F46E5)],
      icon: '🌌',
    ),
    CultivationRealm(
      name: '踏天境',
      description: '掌控世间轮回，超脱天地束缚',
      level: '第四步',
      gradient: [Color(0xFFEAB308), Color(0xFFCA8A04)],
      icon: '👑',
    ),
  ];

  final List<Character> characters = [
    Character(
      name: '王林',
      title: '主角',
      relation: '顺为凡，逆则仙，踏天者',
      realm: '踏天境',
      gradient: [Color(0xFFEAB308), Color(0xFFF59E0B)],
    ),
    Character(
      name: '李慕婉',
      title: '道侣',
      relation: '唯一妻子，一生执念',
      realm: '踏天境',
      gradient: [Color(0xFFF43F5E), Color(0xFFEC4899)],
    ),
    Character(
      name: '司徒南',
      title: '挚友',
      relation: '亦师亦友，七彩仙尊青魄',
      realm: '阴虚巅峰',
      gradient: [Color(0xFF06B6D4), Color(0xFF0EA5E9)],
    ),
    Character(
      name: '玄罗大天尊',
      title: '师父',
      relation: '真正良师，多次相助',
      realm: '大天尊',
      gradient: [Color(0xFF8B5CF6), Color(0xFFA855F7)],
    ),
    Character(
      name: '木冰眉',
      title: '红颜',
      relation: '昆虚圣女，王林分身与其同去',
      realm: '第三步',
      gradient: [Color(0xFF22D3EE), Color(0xFF06B6D4)],
    ),
    Character(
      name: '清水',
      title: '师兄',
      relation: '隔代师弟，七彩仙尊赤魄',
      realm: '第三步',
      gradient: [Color(0xFF10B981), Color(0xFF14B8A6)],
    ),
    Character(
      name: '遁天',
      title: '恩师',
      relation: '炼魂宗老祖，无名分却珍重',
      realm: '婴变期',
      gradient: [Color(0xFF64748B), Color(0xFF475569)],
    ),
    Character(
      name: '戮默',
      title: '分身',
      relation: '王林杀戮分身，踏天之境',
      realm: '踏天境',
      gradient: [Color(0xFFDC2626), Color(0xFFB91C1C)],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _bgAnimController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _bgAnimController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 动态渐变背景
          _buildAnimatedBackground(),
          // 主内容
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(child: _buildContent()),
                _buildBottomNav(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _bgAnimController,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                XianxiaColors.bgDark,
                Color.lerp(
                  const Color(0xFF1A1A2E),
                  const Color(0xFF16213E),
                  (_bgAnimController.value * 2 - 1).abs(),
                )!,
                XianxiaColors.bgDark,
              ],
            ),
          ),
          child: CustomPaint(
            painter: StarfieldPainter(_bgAnimController.value),
            size: Size.infinite,
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Column(
        children: [
          // Logo 区域
          AnimatedBuilder(
            animation: _floatController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _floatController.value * 6 - 3),
                child: child,
              );
            },
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF6366F1),
                    Color(0xFF8B5CF6),
                    Color(0xFF06B6D4),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: XianxiaColors.primary.withAlpha(100),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  '仙',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // 标题
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [
                Color(0xFFF8FAFC),
                Color(0xFF06B6D4),
                Color(0xFFA855F7),
              ],
            ).createShader(bounds),
            child: const Text(
              '仙  逆',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 12,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: XianxiaColors.primary.withAlpha(100),
              ),
            ),
            child: const Text(
              '顺为凡 · 逆则仙',
              style: TextStyle(
                fontSize: 13,
                color: XianxiaColors.textSecondary,
                letterSpacing: 4,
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
          // 宇宙架构卡片
          _buildFeatureCard(
            title: '宇宙架构',
            subtitle: '四大界 · 六层结构',
            gradient: [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
            icon: '🌌',
            child: _buildUniverseTree(),
          ),
          const SizedBox(height: 16),
          // 四大星域
          _buildFeatureCard(
            title: '四大星域',
            subtitle: '洞府界内势力分布',
            gradient: [const Color(0xFF06B6D4), const Color(0xFF0891B2)],
            icon: '⭐',
            child: _buildStarDomains(),
          ),
          const SizedBox(height: 16),
          // 核心势力
          _buildPowerCards(),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required String title,
    required String subtitle,
    required List<Color> gradient,
    required String icon,
    required Widget child,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: XianxiaColors.bgCard,
        border: Border.all(
          color: gradient[0].withAlpha(50),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 头部
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              gradient: LinearGradient(
                colors: [
                  gradient[0].withAlpha(30),
                  gradient[1].withAlpha(10),
                ],
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(colors: gradient),
                    boxShadow: [
                      BoxShadow(
                        color: gradient[0].withAlpha(100),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(icon, style: const TextStyle(fontSize: 22)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: XianxiaColors.textPrimary,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          color: XianxiaColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _buildUniverseTree() {
    final items = [
      ('宇宙苍穹', '四大界', [const Color(0xFFEAB308), const Color(0xFFF59E0B)], 0),
      ('逆尘界', '王林超脱之地', [const Color(0xFF8B5CF6), const Color(0xFFA855F7)], 1),
      ('仙罡大陆', '仙族与古族', [const Color(0xFF06B6D4), const Color(0xFF0891B2)], 2),
      ('洞府界', '七彩仙尊创造', [const Color(0xFF10B981), const Color(0xFF059669)], 3),
      ('四大仙界', '雨/雷/风/闪', [const Color(0xFF3B82F6), const Color(0xFF1D4ED8)], 4),
    ];

    return Column(
      children: items.map((item) {
        return Padding(
          padding: EdgeInsets.only(left: item.$4 * 16.0, bottom: 8),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: item.$3),
                  boxShadow: [
                    BoxShadow(
                      color: item.$3[0].withAlpha(150),
                      blurRadius: 6,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                item.$1,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: item.$3[0],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                item.$2,
                style: const TextStyle(
                  fontSize: 12,
                  color: XianxiaColors.textMuted,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildStarDomains() {
    final domains = [
      ('昆虚星域', '雨之仙界', '青霖仙帝', const Color(0xFF3B82F6)),
      ('罗天星域', '雷之仙界', '白凡仙帝', const Color(0xFFF59E0B)),
      ('云海星域', '风之仙界', '红杉子老祖', const Color(0xFF10B981)),
      ('召河星域', '闪之仙界', '—', const Color(0xFFA855F7)),
    ];

    return Column(
      children: domains.map((d) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: d.$4.withAlpha(15),
            border: Border.all(color: d.$4.withAlpha(40)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: d.$4.withAlpha(30),
                ),
                child: Center(
                  child: Text(
                    d.$1[0],
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: d.$4,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d.$1,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: d.$4,
                      ),
                    ),
                    Text(
                      '${d.$2} · ${d.$3}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: XianxiaColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 14, color: d.$4.withAlpha(100)),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPowerCards() {
    return Row(
      children: [
        Expanded(
          child: _buildMiniCard(
            '仙族',
            '五州七十二洲',
            '六位大天尊',
            [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildMiniCard(
            '古族',
            '三十六郡',
            '四位大天尊',
            [const Color(0xFFF43F5E), const Color(0xFFEC4899)],
          ),
        ),
      ],
    );
  }

  Widget _buildMiniCard(String title, String sub1, String sub2, List<Color> gradient) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            gradient[0].withAlpha(30),
            gradient[1].withAlpha(15),
          ],
        ),
        border: Border.all(color: gradient[0].withAlpha(50)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(colors: gradient).createShader(bounds),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(sub1, style: const TextStyle(fontSize: 12, color: XianxiaColors.textSecondary)),
          Text(sub2, style: const TextStyle(fontSize: 12, color: XianxiaColors.textMuted)),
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
        return _buildRealmCard(realm, index);
      },
    );
  }

  Widget _buildRealmCard(CultivationRealm realm, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: XianxiaColors.bgCard,
        border: Border.all(color: realm.gradient[0].withAlpha(40)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // 序号圆圈
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: realm.gradient,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: realm.gradient[0].withAlpha(100),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      realm.icon,
                      style: const TextStyle(fontSize: 26),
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
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: XianxiaColors.textPrimary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              gradient: LinearGradient(
                                colors: [
                                  realm.gradient[0].withAlpha(50),
                                  realm.gradient[1].withAlpha(30),
                                ],
                              ),
                            ),
                            child: Text(
                              realm.level,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: realm.gradient[0],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        realm.description,
                        style: const TextStyle(
                          fontSize: 13,
                          color: XianxiaColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: realm.gradient[0].withAlpha(20),
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: realm.gradient[0],
                  ),
                ),
              ],
            ),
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
        childAspectRatio: 0.78,
      ),
      itemCount: characters.length,
      itemBuilder: (context, index) {
        return _buildCharacterCard(characters[index]);
      },
    );
  }

  Widget _buildCharacterCard(Character character) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: XianxiaColors.bgCard,
        border: Border.all(color: character.gradient[0].withAlpha(40)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // 头像
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: character.gradient,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: character.gradient[0].withAlpha(100),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      character.name[0],
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // 名字
                Text(
                  character.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: XianxiaColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                // 标签
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: LinearGradient(colors: character.gradient),
                  ),
                  child: Text(
                    character.title,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // 关系
                Text(
                  character.relation,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: XianxiaColors.textSecondary,
                    height: 1.3,
                  ),
                ),
                const Spacer(),
                // 境界
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: character.gradient[0].withAlpha(20),
                  ),
                  child: Text(
                    character.realm,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: character.gradient[0],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: XianxiaColors.bgCard,
        border: Border.all(color: XianxiaColors.primary.withAlpha(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(50),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, Icons.explore_rounded, '世界'),
          _buildNavItem(1, Icons.auto_awesome_rounded, '境界'),
          _buildNavItem(2, Icons.people_rounded, '人物'),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: isSelected
              ? const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                )
              : null,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: XianxiaColors.primary.withAlpha(100),
                    blurRadius: 12,
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : XianxiaColors.textMuted,
              size: 22,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// 星空背景绘制器
class StarfieldPainter extends CustomPainter {
  final double animationValue;
  final math.Random random = math.Random(42);

  StarfieldPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // 绘制星星
    for (int i = 0; i < 80; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final starSize = random.nextDouble() * 2 + 0.5;
      final opacity = (math.sin((animationValue * 2 * math.pi) + i) + 1) / 2 * 0.5 + 0.2;

      paint.color = Colors.white.withAlpha((opacity * 255).toInt());
      canvas.drawCircle(Offset(x, y), starSize, paint);
    }

    // 绘制流光
    for (int i = 0; i < 3; i++) {
      final startX = (animationValue + i * 0.3) % 1.0 * size.width * 1.5 - size.width * 0.25;
      final startY = random.nextDouble() * size.height * 0.5 + 50;

      final gradient = LinearGradient(
        colors: [
          Colors.transparent,
          XianxiaColors.primary.withAlpha(50),
          XianxiaColors.cyan.withAlpha(30),
          Colors.transparent,
        ],
      );

      final rect = Rect.fromLTWH(startX, startY, 150, 2);
      paint.shader = gradient.createShader(rect);
      canvas.drawRect(rect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant StarfieldPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
