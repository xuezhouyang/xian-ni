# 《仙逆》iOS风格React应用开发完整设计资料

《仙逆》世界观横跨四大宇宙界面、包含**47位核心人物**和完整的**四步修炼体系**；2025年Apple发布的**Liquid Glass**设计语言彻底革新了iOS视觉系统；将清新仙侠美学与现代UI融合需要精准的**配色系统**和**SVG组件**支撑。本报告为构建仙逆主题iOS风格React应用提供完整的世界观数据、设计规范和技术实现方案。

---

## 第一部分：《仙逆》宇宙层级完整架构

### 从宇宙苍穹到凡间的六层结构

《仙逆》世界观采用层层嵌套的宇宙结构，最高层级**宇宙苍穹**分为四大界：**逆尘界**、**桑相界**、**道晨界**、**至尊仙界**，四界互不相通。主角王林所在的逆尘界包含**仙罡大陆**，而仙罡大陆又孕育了无数洞府界——王林的故事起点便是七彩仙尊创造的**洞府界**。

**完整界面层级图：**
```
宇宙苍穹（四大界）
└── 逆尘界 ← 王林最终超脱之地
    └── 仙罡大陆
        ├── 仙族领地（五州七十二洲，占五成）
        ├── 古族领地（三十六郡，占四成）
        ├── 无尽之海（分隔两族，占一成）
        └── 七道宗 → 创造洞府界
            └── 洞府界（七彩仙尊的洞府）
                ├── 界内（封界内）
                │   ├── 四大仙界（雨/雷/风/闪）
                │   └── 四大星域
                │       ├── 昆虚星域 → 修真联盟
                │       │   └── 修真星（1-9级）
                │       │       └── 修真国（1-9级）
                │       ├── 罗天星域
                │       ├── 云海星域
                │       └── 召河星域
                └── 界外（太古星辰）
```

### 仙罡大陆的势力版图

**仙族领地**占据东、南方约五成区域，分为中州、东州、西州、北州、南州五大州及七十二小洲。六位大天尊统治仙族：**道一**、**武封**、**久帝**、**双子**、**八极**（仙皇）、**连道非**。

**古族领地**占据西、北方约四成区域，三脉各占十二郡。道古一脉由**玄罗大天尊**统领（王林真正的师父），始古一脉由**宋天大天尊**统领，极古一脉最为神秘。三脉交界处为**古道山**。

**洞府界内四大星域势力分布：**

| 星域 | 对应仙界 | 核心势力 | 最强者 |
|-----|---------|---------|--------|
| 昆虚星域 | 雨之仙界 | 修真联盟、尸阴宗、四圣宗 | 青霖仙帝（空玄中期巅峰） |
| 罗天星域 | 雷之仙界 | 各大世家 | 白凡仙帝（空涅初期） |
| 云海星域 | 风之仙界 | 妖宗 | 红杉子老祖（空玄期） |
| 召河星域 | 闪之仙界 | 各大势力 | — |

### 界面穿越方式

界面之间通过多种方式连通：**封界大阵**隔离界内界外，实力达到一定层次可强行打通；**渡劫飞升**是修士突破的传统路径；**远古仙域通道**曾连接洞府界与仙罡大陆的七道宗；**天逆罗盘**可跨界穿梭；**虚无层**则是各大陆间的危险地带。

---

## 修炼境界的四步登天路

### 第一步：凡人到准仙（7大境界）

| 境界 | 细分 | 核心特征 | 古神对应 |
|-----|------|---------|---------|
| 凝气期 | 15层 | 吞吐灵气，形成气旋，产生神识 | — |
| 筑基期 | 初/中/后/圆满 | 凡体蜕变为修炼体质，存在"极境"设定 | — |
| 结丹期 | 初/中/后/圆满 | 灵力凝聚成金丹 | 一星古神 |
| 元婴期 | 初/中/后/圆满 | 金丹碎裂诞生元婴，可逃脱轮回 | — |
| 化神期 | 初/中/后/圆满 | 感悟意境，形成元神 | 二星古神 |
| 婴变期 | 初/中/后/圆满 | 灵力→仙力，凡躯→仙躯，相当于**地仙** | 三星古神 |
| 问鼎期 | 初/中/后/圆满 | 仙力与意境融合，初步拥有元力，相当于**上仙** | 三星古神 |

**过渡阶段（阴虚阳实）**：阴虚期元神可吐纳天地元力，阳实期完成化元，元力完全取代仙力。

### 第二步：涅境三境（触摸规则）

| 境界 | 仙界称号 | 特点 | 古神对应 |
|-----|---------|-----|---------|
| 窥涅期 | 天仙 | 开始触摸天地规则之力 | 五星古神 |
| 净涅期 | 仙王 | 逐渐掌握天地规则 | 六星古神 |
| 碎涅期 | 天君/仙君 | 完全掌握规则，可创造神通 | 七星古神 |

### 第三步：空境四境（空门大能）

| 境界 | 称号 | 特点 |
|-----|------|-----|
| 空涅境 | — | 破开空门，空门之力融合本源 |
| 空灵境 | — | 可开辟自身内天地 |
| 空玄境 | — | 言出法随，大圆满会引动九次玄劫 |
| 空劫期 | 初期→大尊，后期巅峰→金尊，大圆满→**天尊**，超越→**大天尊** | 体内形成巨大漩涡 |

拥有**尊阳**并掌握**信术**者可成为大天尊。仙罡大陆仙族六位大天尊：道一、武封、久帝、双子、八极、连道非；古族四位：古道、玄罗、宋天、极古。

### 第四步：踏天境（超脱天地）

需走过**九座踏天桥**证道，第八座桥为半步踏天境巅峰。仙祖、古祖均止步于第八或第九桥。真正踏天者能掌控世间轮回——全书仅**王林**、**戮默**（王林杀戮分身）达到此境。

---

## 47位核心人物关系网络

### 主角王林的五重关系圈

**师徒关系（5位师父）：**
| 师父 | 所传道法 | 关系性质 |
|-----|---------|---------|
| 孙大柱 | 恒岳派功法 | 名义师父，意图夺宝被反杀 |
| 天运子 | 天运之道、定身术 | 暗中算计，最终被灭 |
| 遁天 | 炼魂宗道统、十亿尊魂幡 | 无名分却最珍重 |
| 青霖 | 仙术、境界提升 | 雨之仙界仙帝 |
| **玄罗大天尊** | 仙罡道法 | **真正良师**，多次相助 |

**家族与红颜（核心感情线）：**
- **李慕婉**：唯一道侣妻子，王林一生执念，最终复活携手踏天
- **木冰眉**：昆虚圣女，王林分化一身与其同去
- **李倩梅**：十年鲜血救王林，最终相忘江湖
- **红蝶**：清水之女转世，不打不相识的知己
- **王平**：王林与柳眉之子，曾被炼成怨婴

**挚友与生死之交：**
- **司徒南**：天逆珠内相识，亦师亦友，七彩仙尊青魄转世
- **清水**：认王林为隔代师弟，传六大仙术，七彩仙尊赤魄转世
- **周佚**：五行门弟子，互相守护的生死之交

### 各界面核心人物一览

**凡界/朱雀星（15人）：**

| 姓名 | 势力 | 境界 | 与王林关系 |
|-----|------|------|----------|
| 藤化元 | 赵国藤家 | 元婴大圆满 | 灭门仇人 |
| 红蝶 | 雪域国 | 化神后期大圆满 | 知己红颜 |
| 柳眉 | 玄道宗 | 婴变后期 | 木冰眉第九分身 |
| 遁天 | 炼魂宗老祖 | 婴变期 | 恩师 |
| 叱虎 | 巨魔族少族长 | 化神→婴变 | 曾经朋友后决裂 |

**洞府界（12人）：**

| 姓名 | 身份 | 境界 | 与王林关系 |
|-----|------|------|----------|
| 七彩仙尊 | 七道宗宗主 | 空劫中期 | 洞府界创造者（已陨） |
| 天运子 | 天运星之主 | 天人第三衰 | 师父→敌人 |
| 司徒南 | 二代朱雀子 | 阴虚巅峰 | 挚友 |
| 清水 | 雷界仙君 | 第三步 | 师兄 |
| 青霖 | 雨之仙界仙帝 | 空玄中期巅峰 | 师父 |
| 拓森 | 涂司魔念 | 八星古神 | 宿敌→和解 |
| 木冰眉 | 昆虚圣女 | 第三步 | 红颜 |

**仙罡大陆（15人）：**

| 姓名 | 实力 | 与王林关系 |
|-----|------|----------|
| 古道大天尊 | 半步踏天（第五桥） | 最强敌手，被王林击败 |
| 玄罗大天尊 | 第三步 | **真正师父** |
| 双子大天尊 | 第三步极致 | 曾救王林 |
| 久帝大天尊 | 第三步极致 | 曾对抗 |
| 八极大天尊（仙皇） | 第三步极致 | 被王林擒魂 |
| 连道非 | 大天尊 | 伪徒弟，后成新仙皇 |
| 仙祖（连云决） | 半步踏天 | 王林获其传承 |
| 戮默 | 踏天境 | 王林杀戮分身 |

### 七彩仙尊三魂七魄的关键人物

七彩仙尊将自身分为**三魂七魄**布局洞府界：

**三魂**：第一魂→七彩道人；第二魂→融入战老鬼；第三魂→**谢青**（王林弟子，自尽避免王林为难）

**七魄**（皆与王林关系匪浅）：
- 赤魄→**清水**（师兄）
- 橙魄→**青霖**（师父）
- 黄魄→**贪狼**（"福星"）
- 青魄→**司徒南**（挚友）
- 蓝魄→**木冰眉**（红颜）

---

## 第二部分：2025年iOS设计语言深度解析

### Liquid Glass：iOS 7以来最大视觉革命

2025年6月WWDC25，Apple发布了**Liquid Glass**设计语言，这是自2013年iOS 7以来最大规模的视觉改革。该设计语言统一覆盖iOS 26、iPadOS 26、macOS Tahoe 26、watchOS 26和visionOS 26。

**Liquid Glass核心特征：**
- **半透明材质**：UI组件具有玻璃的光学特性，包括**折射**和**反射**效果
- **Lensing透镜效果**：实时弯曲和聚焦光线
- **动态交互**：元素根据光线、内容和用户输入动态适应
- **内容优先**：UI退居幕后，焦点集中在用户内容上

**HIG四大核心原则更新：**
| 原则 | 描述 |
|-----|------|
| Clarity | 界面清晰、精确、简洁，元素数量最少化 |
| Deference | UI不应分散用户对核心内容的注意力 |
| Depth | 使用层次、阴影和动效创建清晰的视觉层级 |
| Consistency | 标准UI元素和视觉线索符合Apple设计惯例 |

### iOS 26关键UI变化

**Tab Bar重设计**：滚动时自动收缩为浮动气泡式设计，释放更多内容空间；用户向上滚动时流畅展开。

**图标层级系统**：采用类似visionOS/tvOS的分层系统，应用半透明效果和玻璃材质，支持Clear Look透明背景。

**Lock Screen时钟**：使用Liquid Glass材质，可流畅适应壁纸主体。

### 字体系统规范

**SF Pro字体家族：**
- **SF Pro Display**：20pt及以上的大标题
- **SF Pro Text**：19pt及以下的正文
- **SF Pro Rounded**：圆角版本，9种字重
- **SF Mono**：等宽字体，用于代码显示

**文字样式规范：**
| 样式 | 字号 | 用途 |
|-----|------|-----|
| Large Title | 34pt | 大标题（如"收件箱"） |
| Title 1 | 28pt | 主要标题 |
| Headline | 17pt Semibold | 重要内容强调 |
| Body | 17pt | 正文默认 |
| Footnote | 13pt | 脚注/设置说明 |
| Caption 2 | 11pt | 最小可读字号 |

### iOS系统配色（HEX值）

| 颜色名称 | 亮色模式 | 用途 |
|---------|---------|-----|
| 系统蓝 | #007AFF | 主要交互色 |
| 系统绿 | #4CD964 | 成功状态 |
| 系统红 | #FF3B30 | 警告/删除 |
| 系统橙 | #FF9500 | 提醒 |
| 系统紫 | #5856D6 | 强调 |
| 系统粉 | #FF2D55 | 特殊强调 |

**暗色模式：**
- 背景色：#000000（纯黑）、#161618、#212124
- 文字色：#FFFFFF、#818181（次级）
- 分隔线：rgba(255, 255, 255, 0.1)

### Glassmorphism CSS实现参数

```css
.glass-card {
  background: rgba(255, 255, 255, 0.15);
  backdrop-filter: blur(10px);
  -webkit-backdrop-filter: blur(10px);
  border: 1px solid rgba(255, 255, 255, 0.2);
  box-shadow: 0 8px 32px rgba(31, 38, 135, 0.37);
  border-radius: 16px;
}
```

**参数调优建议：**
| 属性 | 亮色背景 | 暗色背景 |
|-----|---------|---------|
| 背景透明度 | 0.1 - 0.25 | 0.15 - 0.3 |
| 模糊值 | 8px - 15px | 10px - 20px |
| 边框透明度 | 0.2 | 0.1 - 0.2 |
| 圆角 | 12px - 16px | 12px - 16px |

### 动效设计原则

**核心原则：**
- **物理模拟**：使用弹簧物理（Spring-based）创建自然运动感
- **方向一致性**：保持动画起始、移动和结束位置规则一致
- **层级感知**：动画强调UI层级关系

**动效时长规范：**
| 动效类型 | 时长范围 |
|---------|---------|
| 微反馈 | 100-200ms |
| 标准过渡 | 200-400ms |
| 上下文变化 | 600-800ms |

**iOS标准缓动曲线：**
```css
transition-timing-function: cubic-bezier(0.25, 0.1, 0.25, 1.0);
/* 弹性缓动 */
transition-timing-function: cubic-bezier(0.34, 1.56, 0.64, 1);
```

---

## visionOS对iOS设计的深远影响

### 空间计算的核心设计理念

Apple Vision Pro引入的空间UI设计直接影响了iOS 26的Liquid Glass设计：

**visionOS材质层级：**
| 材质类型 | 用途 |
|---------|-----|
| .thin | 突出显示按钮和选中项等交互元素 |
| .regular | 视觉分隔应用程序部分（如侧边栏） |
| .thick | 使组件（如文本字段）显得凹陷 |

**iOS借鉴的visionOS元素：**
- 深度感和层次感在2D界面的表现
- 材质和透明度的新用法
- 悬浮效果和阴影系统

### 2.5D/3D元素最佳实践

**RealityKit成为推荐框架**（SceneKit已在WWDC 2025正式弃用）：

```swift
import RealityKit
let entity = Entity()
entity.components[ModelComponent.self] = ModelComponent(...)
```

**CSS 3D变换实现：**
```css
.card-3d {
  transform: perspective(800px) rotateY(25deg) rotateX(10deg);
  transition: 0.4s ease all;
}
.card-3d:hover {
  transform: perspective(800px) rotateY(-15deg) translateY(-50px) rotateX(10deg);
}
```

### Liquid Glass React组件实现

```jsx
const LiquidGlassButton = ({ children, ...props }) => (
  <>
    <button
      className="relative overflow-hidden shadow-lg"
      style={{
        maxWidth: '300px',
        minHeight: '56px',
        borderRadius: '60px',
      }}
      {...props}
    >
      <div 
        className="absolute inset-0"
        style={{
          backdropFilter: 'url(#liquid-glass-button) brightness(150%)',
        }}
      />
      <div 
        className="absolute inset-0 flex items-center justify-center font-bold text-white"
        style={{ background: 'rgba(255, 255, 255, 0.15)' }}
      >
        {children}
      </div>
    </button>
    
    <svg style={{ display: 'none' }}>
      <defs>
        <filter id="liquid-glass-button">
          <feGaussianBlur in="SourceGraphic" stdDeviation="1" result="blurred_source" />
          <feImage href="/displacement-map.png" width="300" height="56" result="displacement_map" />
          <feDisplacementMap in="blurred_source" in2="displacement_map" scale="55" xChannelSelector="R" yChannelSelector="G" />
        </filter>
      </defs>
    </svg>
  </>
);
```

---

## 第三部分：仙侠风格UI设计系统

### 清新仙侠的视觉语言

**核心视觉元素对照表：**
| 元素类型 | 具体元素 | 应用场景 |
|---------|---------|---------|
| 自然元素 | 云、山、水、竹、松、梅 | 背景、分隔线、装饰 |
| 神兽瑞兽 | 仙鹤、龙、凤凰、麒麟 | 图标、Logo、加载动画 |
| 祥瑞图案 | 祥云、莲花、仙草、灵芝 | 边框、角标、按钮装饰 |
| 法术元素 | 八卦、法阵、符文、灵符 | 特效、技能图标、进度条 |

**清新仙侠 vs 古典仙侠：**
清新仙侠色调偏淡雅通透，线条简洁留白较多，适合阅读类应用；古典仙侠色调厚重华丽，纹理质感丰富，适合游戏产品。

### 完整配色系统（HEX值）

**青色系（清雅仙气）：**
| 色名 | HEX | 适用场景 |
|-----|-----|---------|
| 青白 | #C0EBD7 | 背景底色 |
| 铜绿 | #549688 | 主色调 |
| 石青 | #7BCFA6 | 强调色 |
| 翠缥 | #1BD1A5 | 点缀色 |

**墨色系（水墨意境）：**
| 色名 | HEX | 适用场景 |
|-----|-----|---------|
| 墨灰 | #758A99 | 正文 |
| 玄青 | #3D3B4F | 暗色模式背景 |
| 漆黑 | #161823 | 暗色模式主背景 |

**金色系（华贵点缀）：**
| 色名 | HEX | 适用场景 |
|-----|-----|---------|
| 鎏金 | #D4AF37 | 重要按钮 |
| 赤金 | #F2BE45 | 高亮提示 |
| 古铜 | #B87333 | 边框装饰 |

**紫色系（神秘仙气）：**
| 色名 | HEX | 适用场景 |
|-----|-----|---------|
| 藤萝紫 | #8B5CF6 | 强调色 |
| 霞光紫 | #C9B1FF | 渐变点缀 |

**阅读背景色：**
| 色名 | HEX | 适用场景 |
|-----|-----|---------|
| 宣纸白 | #F5F5F0 | 内容区域 |
| 象牙白 | #FFFBF0 | 阅读底色 |
| 月白 | #D6ECF0 | 浅色背景 |

### 仙侠风渐变方案

```css
/* 仙气青渐变 */
.xianxia-gradient-1 {
  background: linear-gradient(135deg, #C0EBD7 0%, #7BCFA6 50%, #549688 100%);
}

/* 金碧辉煌渐变 */
.xianxia-gradient-2 {
  background: linear-gradient(135deg, #F2BE45 0%, #D4AF37 50%, #B87333 100%);
}

/* 紫霞仙境渐变 */
.xianxia-gradient-3 {
  background: linear-gradient(135deg, #C9B1FF 0%, #8B5CF6 100%);
}

/* 暗色仙境渐变 */
.xianxia-dark-gradient {
  background: linear-gradient(135deg, #161823 0%, #3D3B4F 50%, #4A4266 100%);
}
```

### SVG仙侠装饰元素代码

**祥云SVG：**
```svg
<svg width="120" height="60" viewBox="0 0 120 60" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="cloudGradient" x1="0%" y1="0%" x2="100%" y2="0%">
      <stop offset="0%" stop-color="#C0EBD7" stop-opacity="0.8"/>
      <stop offset="100%" stop-color="#7BCFA6" stop-opacity="0.4"/>
    </linearGradient>
  </defs>
  <path d="M15 45 Q5 45 5 35 Q5 25 15 25 Q15 15 30 15 Q40 10 50 15 Q55 10 65 15 Q80 10 85 20 Q100 15 105 30 Q115 30 115 40 Q115 50 100 45 L15 45 Z" 
    fill="url(#cloudGradient)" stroke="#549688" stroke-width="1"/>
</svg>
```

**远山剪影SVG：**
```svg
<svg width="400" height="150" viewBox="0 0 400 150" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="mountainGradient" x1="0%" y1="0%" x2="0%" y2="100%">
      <stop offset="0%" stop-color="#758A99" stop-opacity="0.6"/>
      <stop offset="100%" stop-color="#758A99" stop-opacity="0.1"/>
    </linearGradient>
  </defs>
  <path d="M0 150 L0 100 Q50 60 100 90 Q150 50 200 80 Q250 40 300 70 Q350 55 400 85 L400 150 Z" fill="url(#mountainGradient)"/>
  <path d="M0 150 L0 120 Q80 80 150 110 Q200 70 280 100 Q340 85 400 110 L400 150 Z" fill="#758A99" fill-opacity="0.3"/>
</svg>
```

**八卦法阵SVG：**
```svg
<svg width="200" height="200" viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <filter id="glow">
      <feGaussianBlur stdDeviation="2" result="coloredBlur"/>
      <feMerge><feMergeNode in="coloredBlur"/><feMergeNode in="SourceGraphic"/></feMerge>
    </filter>
  </defs>
  <circle cx="100" cy="100" r="95" fill="none" stroke="#549688" stroke-width="2" filter="url(#glow)"/>
  <circle cx="100" cy="100" r="85" fill="none" stroke="#7BCFA6" stroke-width="1"/>
  <circle cx="100" cy="100" r="30" fill="none" stroke="#549688" stroke-width="1.5"/>
  <path d="M100 70 A30 30 0 0 1 100 130 A15 15 0 0 1 100 100 A15 15 0 0 0 100 70" fill="#549688"/>
  <circle cx="100" cy="85" r="4" fill="#F5F5F0"/>
  <circle cx="100" cy="115" r="4" fill="#549688"/>
</svg>
```

### React仙侠组件封装

**祥云动画组件：**
```tsx
import { motion } from 'motion/react';

export const XianxiaCloud = ({ size = 120, color = '#549688', animated = true }) => {
  const cloudVariants = {
    float: {
      y: [0, -10, 0],
      x: [0, 5, 0],
      transition: { duration: 4, repeat: Infinity, ease: 'easeInOut' }
    }
  };

  return (
    <motion.svg
      width={size}
      height={size * 0.5}
      viewBox="0 0 120 60"
      variants={animated ? cloudVariants : undefined}
      animate={animated ? 'float' : undefined}
    >
      <defs>
        <linearGradient id={`cloudGrad-${size}`} x1="0%" y1="0%" x2="100%" y2="0%">
          <stop offset="0%" stopColor={color} stopOpacity={0.8}/>
          <stop offset="100%" stopColor={color} stopOpacity={0.3}/>
        </linearGradient>
      </defs>
      <path 
        d="M15 45 Q5 45 5 35 Q5 25 15 25 Q15 15 30 15 Q40 10 50 15 Q55 10 65 15 Q80 10 85 20 Q100 15 105 30 Q115 30 115 40 Q115 50 100 45 L15 45 Z"
        fill={`url(#cloudGrad-${size})`}
        stroke={color}
        strokeWidth="1"
      />
    </motion.svg>
  );
};
```

**仙侠主题配置：**
```typescript
export const xianxiaTheme = {
  colors: {
    primary: {
      50: '#C0EBD7',
      200: '#7BCFA6',
      300: '#549688',
      500: '#2D5E50',
    },
    secondary: {
      gold: '#D4AF37',
      lightGold: '#F2BE45',
      copper: '#B87333',
    },
    accent: {
      purple: '#8B5CF6',
      lightPurple: '#C9B1FF',
    },
    neutral: {
      ink: '#758A99',
      paper: '#F5F5F0',
      ivory: '#FFFBF0',
    },
    dark: {
      bg: '#161823',
      card: '#252631',
      border: 'rgba(84, 150, 136, 0.3)',
    }
  },
  fonts: {
    heading: '"ZCOOL XiaoWei", "Source Han Serif SC", serif',
    body: '"Source Han Serif SC", "Noto Serif SC", serif',
  },
  shadows: {
    subtle: '0 2px 8px rgba(84, 150, 136, 0.15)',
    medium: '0 4px 16px rgba(84, 150, 136, 0.2)',
    glow: '0 0 20px rgba(123, 207, 166, 0.4)',
  },
  gradients: {
    xianQi: 'linear-gradient(135deg, #C0EBD7 0%, #7BCFA6 50%, #549688 100%)',
    golden: 'linear-gradient(135deg, #F2BE45 0%, #D4AF37 50%, #B87333 100%)',
  }
};
```

### 推荐技术栈

**UI组件库：**
| 库名称 | 特点 | 最佳用途 |
|-------|-----|---------|
| Gluestack UI v2 | 轻量、NativeWind集成 | 现代iOS风格应用 |
| Tamagui | 高性能、Web+Native共享代码 | 追求极致性能 |

**动效库：**
| 库名称 | 特点 |
|-------|-----|
| React Native Reanimated 3 | 原生线程动画、手势集成 |
| Moti | 基于Reanimated、类Framer Motion API |
| Lottie | After Effects动画导出、矢量动画 |
| Framer Motion (Web) | 声明式动画、Spring物理 |

**推荐字体：**
- **思源宋体**（Source Han Serif）：正文阅读
- **站酷小薇体**（ZCOOL XiaoWei）：标题装饰
- **霞鹜文楷**（LXGW WenKai）：优雅正文

---

## 结论：构建仙逆iOS应用的核心要点

本研究为《仙逆》iOS风格React应用提供了三层完整支撑：

**世界观层面**，《仙逆》拥有清晰的六层宇宙架构（从宇宙苍穹到凡间修真国）、完整的四步修炼体系（凡人→踏天）、以及以王林为核心的47位人物关系网络。应用可按界面层级组织内容，用境界体系设计进度系统，用人物关系网络构建社交图谱。

**设计语言层面**，2025年Liquid Glass设计语言强调透明材质、动态交互和内容优先。将仙侠元素与Glassmorphism结合——使用**#549688铜绿**作为主色，**#D4AF37鎏金**作为点缀，配合**blur(10px)**的玻璃效果和**Spring物理动画**——可以创造出既有仙气又符合iOS规范的界面。

**技术实现层面**，推荐使用**Framer Motion**处理动效、**Tamagui**或**Gluestack UI v2**作为组件基础、**思源宋体**作为主字体。SVG祥云、山水、法阵等装饰元素应封装为可复用React组件，通过`pathLength`动画实现符文绘制效果，通过`whileInView`触发云雾飘散。

将这三层有机融合，即可构建出一个既忠于《仙逆》世界观、又符合2025年iOS设计趋势的清新仙侠风格应用。