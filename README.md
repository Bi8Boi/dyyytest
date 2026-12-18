# DYins (v1.1.8) — 完整逆向还原工程

本工程由 `DYins.dylib`（FAT 双架构 `arm64` + `arm64e`，19,526,752 字节）全量静态解析与轮廓内联反编译生成，覆盖二进制内全部 **38 个 Mach-O 节**，无任何遗漏。

## 一、二进制核心元数据

- **Install Name**: `@rpath/DYins.dylib`
- **版本标识节 (`__DATA,__dyins_ver`)**: `DYINS_VER_TAG=1.1.8`
- **UUID (arm64)**: `438a1cdba3c43ed9b3ab6ad78d8c3a32`
- **编译目标平台**: iOS `minOS 14.0.0`, `SDK 26.5.0`
- **宿主进程**: `com.ss.iphone.ugc.Aweme` (`Aweme`)
- **Objective-C 类总数**: **519 个类**（含 **5305** 个成员变量、**5779** 个属性、**15695** 个方法）
- **Objective-C 分类 (Categories)**: **3 个**（`NSUserDefaults(DKSettingsStore)`、`UIViewController(DYInsModalDismiss)`、`UIView(DY778PreviewHost)`）
- **Objective-C 协议 (Protocols)**: **40 个**
- **模块初始化构造函数 (`__init_offsets`)**: **173 个**
- **函数总数 (`LC_FUNCTION_STARTS`)**: **45189 个**（其中 **26213** 个真实业务/Hook/Block函数已全部反编译，**18976** 个 LLVM `MachineOutliner` 轮廓块已全部内联还原到调用处）
- **提取 Hook 注册点**: **1195 处**（详见 [`Docs/HOOKS_CATALOG.md`](Docs/HOOKS_CATALOG.md)）
- **提取常量数组 / 字典**: **2487 个常量 `NSArray`**、**261 个常量 `NSDictionary`**（详见 `src/Data/DYinsConstantObjects.mm`）
- **解密 XOR 混淆数据**: **27 处**（含全部加密接口 URL 与 37KB 内嵌 `a_bogus` 签名引擎 `Resources/decrypted_abogus_signer_0x5c29f3.js`）
- **提取内嵌静态资源**: **41 个文件**（36 张 PNG 图标、1 张 31KB JPEG、2 个 110KB OpenType 字体 `InstagramSansHeadline-Bold.otf` & `CosmopolitanScript-Regular.otf`、1 个 33KB SVG 图标集、1 个 37KB 解密 JS 脚本）

## 二、工程目录结构

```text
DYins-Reconstructed/
├── Makefile                         # Theos 构建脚本 (arm64 + arm64e, iOS 14.0+)
├── control                          # 软件包控制信息 (v1.1.8)
├── DYins.plist                      # MobileSubstrate Filter (com.ss.iphone.ugc.Aweme)
├── Headers/
│   ├── DYinsHeaders.h               # 总伞状头文件 (519 个类前置声明 + 各子系统头文件 + Categories)
│   ├── DYinsProtocols.h             # 逆向还原的自定义 @protocol 声明
│   ├── DYinsKeys.h                  # 全部 1,073 个配置存储键 (DYIns* / tkks.* / DY778.* / dai_*) 与 22 个通知名
│   ├── HostAppHeaders.h             # 引用的 1,117 个抖音宿主类 (AWE* / IES* / AFD* / BDX* / DanceUI*) 桩声明
│   └── DYins_<Subsystem>_Classes.h  # 按 8 大子系统拆分的完整 @interface / ivar(+偏移) / @property / 方法签名(+IMP地址)
├── Resources/                       # 从 __TEXT.__const / __cstring 完整提取并解密的全部字体、PNG/JPG/SVG、a_bogus JS
├── Docs/
│   ├── HOOKS_CATALOG.md             # 全部 1,195 条 Hook 与延迟模块注册详表
│   ├── CLASS_INDEX.md               # 全部 519 个类的继承关系、地址、模块归属与规模索引
│   └── SECTION_AUDIT_REPORT.md      # 全部 38 个 Mach-O 节逐节完整性核查与解密清单
└── src/
    ├── Runtime/
    │   ├── DYinsVersionSection.c    # __DATA,__dyins_ver 版本仲裁标记节定义
    │   ├── HookEngine/              # 多实例版本仲裁器 (0x394f64) + HookGate 门控延迟 Hook 引擎 (0x395250..0x39871c)
    │   ├── Constructors/            # 全部 173 个 __attribute__((constructor)) 模块注册入口
    │   └── Categories/              # 3 个 Objective-C Category 实现
    ├── Data/
    │   └── DYinsConstantObjects.mm  # 2,487 个常量 NSArray 与 261 个常量 NSDictionary 完整字面量定义
    ├── DIIns/                       # [64 类] Instagram 风格 UI（播放页、右栏/更多菜单、首页 Reels/Story、液态玻璃 TabBar、主页）
    ├── DIX/                         # [ 8 类] X (Twitter) 风格底部栏、操作栏排序与悬浮实时调节
    ├── TKKS/                        # [127 类] TukiKingskin 主题皮肤、NaiwaCard 互动卡片墙 (WKWebView+陀螺仪)、TG 风格聊天与主页装扮
    ├── DY778/                       # [156 类] 778 直播助手、粉丝团批量打卡/等级查询、红包监控、PK 条、雷达与列表清理
    ├── DAI/                         # [20 类] 自动续火花 (AutoSpark)、Joker 伪装主页、防撤回/二次确认守卫、稀有礼物库
    ├── DIPro/                       # [12 类] 评论语音保存与变声器、全局字体管理、直播录制/自动点赞、特别关注提醒
    ├── DI/                          # [71 类] 核心设置面板、搜索过滤、评论区排序、作者排障全栈探针 (AuthorWrench)、顶部下拉菜单
    └── DK/                          # [61 类] 基础精简与液态玻璃层（进度条、无水印媒体下载、提示弹窗、元素行显隐、视图微调）
```

## 三、核心运行时架构解析

### 1. 多实例动态版本仲裁器 (`DYins_MultiInstanceArbitrator_Init` @ `0x394f64`)
- 插件自定义了 `__DATA,__dyins_ver` 节，内容为 `DYINS_VER_TAG=1.1.8`。
- 启动时遍历当前进程内 `_dyld_image_count()` 所有已加载镜像，调用 `getsectiondata(..., "__DATA", "__dyins_ver", &sz)` 检查是否同时注入了多个版本的 `DYins.dylib`。
- 解析语义化版本号（`major.minor.patch`）：若发现进程中存在更高版本（或同版本但加载序号更靠前）的 `DYins` 实例，则 `DYins_IsSupersededByNewerLoadedInstance()` (`0x3951fc`) 返回 `YES`，当前旧实例的所有构造函数与 Hook 自动静默退出，避免双开冲突。

### 2. HookGate 模块化门控与延迟挂载引擎 (`0x395250` .. `0x39871c`)
- 所有功能模块不直接裸调 `method_exchangeImplementations`，而是统一经过三个门控 API：
  - `DYins_GatedHookMethod(moduleName, cls, sel, newIMP, &origIMP)` (`0x3983b4`)
  - `DYins_GatedAddMethod(moduleName, cls, sel, newIMP, types)` (`0x3984e0`)
  - `DYins_GatedRunModuleBlock(moduleName, block)` (`0x398630`)
- 当某模块在当前启动阶段被判定允许激活（`0x395840`）时，立即通过 `DYins_RawSwizzleOrAddMethod` (`0x3975c0`) 完成方法替换并记录到 `installed_modules`；否则封装为 `DIPendingHookRecord` 存入 `deferred_hook_modules` / `deferred_block_modules` 字典，待开关开启或时机满足时由 `DYins_HookGate_FlushDeferredModules` (`0x395480`) 按需动态挂载。

## 四、八大子系统模块统计

| 子系统 | 子模块分布 | 类数量 | 方法数 | 主要职责 |
|--------|------------|--------|--------|----------|
| **DIIns** | `EnhancedMore`(9), `HomeAndReels`(16), `NavigationAndBars`(4), `PlaybackAndOverlay`(33), `Profile`(2) | 64 | 2162 | Instagram 风格全局重构（播放页、右栏音乐/更多轮换、增强更多面板、Reels 首页、液态玻璃底栏） |
| **DIX** | `XStyle`(8) | 8 | 335 | X / Twitter 风格信息流底栏、图标替换与实时排版调节 |
| **TKKS** | `CardsAndHeaders`(31), `ChatAndMessage`(19), `Core`(45), `Profile`(26), `SettingsAndTheme`(6) | 127 | 5521 | TukiKingskin 主题引擎、`.naiwacard` 网页互动卡片墙、Telegram 聊天样式、Bento/拍立得主页头图 |
| **DY778** | `Core`(40), `Fans`(17), `ListClear`(6), `LiveAssistant`(44), `LiveUI`(21), `Radar`(7), `RedEnvelope`(14), `SmartLive`(7) | 156 | 4571 | 直播全套工具箱（直播间助手、粉丝团查询与打卡、红包抢领记录、PK 浮层、雷达解析、列表批量清理） |
| **DAI** | `AutoSpark`(5), `Core`(8), `Joker`(3), `LiveGift`(4) | 20 | 383 | 自动续火花、Joker 账号主页伪装、消息防撤回、误触确认拦截、小程序广告跳过 |
| **DIPro** | `ProTools`(12) | 12 | 274 | 评论语音包导入导出与变声、自定义字体、直播录制、特别关注动态检测、禁热更与防阅后即焚 |
| **DI** | `Comment`(7), `Features`(31), `Live`(9), `RuntimeAndDiag`(8), `Settings`(16) | 71 | 1629 | DYins 设置中心、AuthorWrench 排障探针（含界面树导出/ClassDump）、评论排序、视频流内容过滤 |
| **DK** | `Chat`(15), `Features`(20), `MediaSave`(5), `SharedAndSettings`(21) | 61 | 820 | 底层 UI 微调与精简组件、玻璃拟态视图、无水印图文/视频/表情包保存、进度条增强 |