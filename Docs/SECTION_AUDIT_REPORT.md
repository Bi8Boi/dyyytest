# DYins.dylib 全 38 个 Mach-O 节完整性核查与解密报告

## 一、38 个 Mach-O Section 逐项还原核对表

| # | Segment | Section | 虚拟地址 | 大小 (Bytes) | 还原状态与对应工程产物 |
|---|---------|---------|----------|--------------|------------------------|
| 1 | `__TEXT` | `__text` | `0x004000` | 5,478,864 | 26,213 个真实函数全量反编译 + 18,971 个 MachineOutliner 轮廓块内联展开 → `src/**/*.mm` |
| 2 | `__TEXT` | `__stubs` | `0x53d9d0` | 4,368 | 364 个外部 C/系统 API 符号桩完整映射 → 内联为直接 C 函数调用 |
| 3 | `__TEXT` | `__objc_stubs` | `0x53eae0` | 329,344 | 10,292 个编译器生成的 `objc_msgSend$sel` 桩完整解析 → 还原为 `[obj selector:...]` 语法 |
| 4 | `__TEXT` | `__init_offsets` | `0x58f160` | 692 | 173 个模块构造函数入口完整提取并反编译 → `src/Runtime/Constructors/DYinsConstructorsAndHooks.mm` |
| 5 | `__TEXT` | `__objc_methlist` | `0x58f418` | 200,528 | 15,695 个类方法/实例方法签名与 IMP 地址完整解析 → `Headers/DYins_*_Classes.h` & `src/**/*.mm` |
| 6 | `__TEXT` | `__const` | `0x5c0370` | 331,552 | 完整提取 36 张 PNG、1 张 JPEG、2 个 OTF 字体、27 段 XOR 密文（含 37KB `a_bogus` JS）与浮点常量 → `Resources/*` |
| 7 | `__TEXT` | `__cstring` | `0x611290` | 275,122 | 完整提取 C 字符串、UTF-8 字面量与 1 个 33KB SVG 模板 → 内联至代码 + `Resources/*.svg` |
| 8 | `__TEXT` | `__gcc_except_tab` | `0x654544` | 168,976 | ObjC/C++ `@try/@catch` 异常展开表（编译器根据源码自动生成） |
| 9 | `__TEXT` | `__objc_methname` | `0x67d954` | 434,686 | 所有 Objective-C Selector 名称表 → 100% 映射至方法声明与 `@selector(...)` 调用 |
| 10 | `__TEXT` | `__ustring` | `0x6e7b52` | 190,454 | UTF-16 中文与 Emoji 常量字符串池 → 100% 解码为 `@"..."` 中文/符号字面量 |
| 11 | `__TEXT` | `__objc_classname` | `0x716348` | 14,304 | 519 个类与 3 个分类类名表 → 100% 还原 |
| 12 | `__TEXT` | `__objc_methtype` | `0x719b28` | 27,895 | Objective-C 方法与 Block 类型编码表 → 解码为完整参数类型与返回值声明 |
| 13 | `__TEXT` | `__unwind_info` | `0x720820` | 80,512 | 栈展开信息（编译器自动生成） |
| 14 | `__TEXT` | `__eh_frame` | `0x7342a0` | 88 | DWARF 异常帧头（编译器自动生成） |
| 15 | `__DATA_CONST` | `__got` | `0x738000` | 4,712 | Chained Fixups 外部全局变量/类指针表 → 完整绑定还原（如 `UIWindowLevelNormal`, `kCFBooleanTrue`） |
| 16 | `__DATA_CONST` | `__const` | `0x739268` | 101,696 | 1,624 个 `__NSConcreteGlobalBlock` 结构体及函数表 → 关联至对应 Block invoke 实现 |
| 17 | `__DATA_CONST` | `__cfstring` | `0x751fa8` | 561,792 | 17,556 个 `CFString` / `NSString` 对象 → 100% 解码内联，并提取 1,073 个配置键至 `Headers/DYinsKeys.h` |
| 18 | `__DATA_CONST` | `__objc_classlist` | `0x7db228` | 4,152 | 519 个自定义类元数据入口 → 100% 提取至 8 大子系统头文件与 `.mm` 实现 |
| 19 | `__DATA_CONST` | `__objc_catlist` | `0x7dc260` | 24 | 3 个 Objective-C Category 元数据 → `src/Runtime/Categories/DYinsCategories.mm` |
| 20 | `__DATA_CONST` | `__objc_protolist` | `0x7dc278` | 320 | 40 个协议（含 9 个自定义协议 + 31 个系统协议引用） → `Headers/DYinsProtocols.h` |
| 21 | `__DATA_CONST` | `__objc_imageinfo` | `0x7dc3b8` | 8 | ObjC ABI 镜像标志节（编译器自动生成） |
| 22 | `__DATA_CONST` | `__objc_arraydata` | `0x7dc3c0` | 88,624 | 常量数组元素指针池 → 与 `__objc_arrayobj` 联合完整解析 |
| 23 | `__DATA_CONST` | `__objc_arrayobj` | `0x7f1df0` | 59,688 | 2,487 个编译期常量 `@[...]` 数组对象 → 内联至代码并完整导出至 `src/Data/DYinsConstantObjects.mm` |
| 24 | `__DATA_CONST` | `__objc_intobj` | `0x800718` | 8,184 | 511 个编译期常量整型 `@(N)` 对象 → 内联还原为 `@(...)` |
| 25 | `__DATA_CONST` | `__objc_dictobj` | `0x802710` | 10,440 | 261 个编译期常量 `@{...}` 字典对象 → 内联至代码并完整导出至 `src/Data/DYinsConstantObjects.mm` |
| 26 | `__DATA_CONST` | `__objc_doubleobj` | `0x804fd8` | 3,744 | 234 个编译期常量浮点 `@(D)` 对象 → 内联还原为 `@(...)` |
| 27 | `__DATA` | `__objc_const` | `0x808000` | 353,136 | `class_ro_t` 只读类结构、属性表与成员变量表 → 5,305 个 ivar 与 5,779 个属性 100% 提取 |
| 28 | `__DATA` | `__objc_selrefs` | `0x85e370` | 108,536 | 13,567 个 Selector 引用槽位 → 100% 解析为 `@selector(...)` |
| 29 | `__DATA` | `__objc_protorefs` | `0x878b68` | 8 | 运行时 `@protocol(...)` 引用槽位 → 已解析 |
| 30 | `__DATA` | `__objc_classrefs` | `0x878b70` | 5,800 | 725 个外部/内部类引用槽位 → 100% 解析为对应类名 |
| 31 | `__DATA` | `__objc_superrefs` | `0x87a218` | 2,568 | 321 个 `[super ...]` 父类调用槽位 → 100% 解析为 `super` 调用 |
| 32 | `__DATA` | `__objc_ivar` | `0x87ac20` | 21,220 | 5,305 个成员变量偏移量槽位 → 100% 映射为 `self->_ivarName` 直接读写 |
| 33 | `__DATA` | `__objc_data` | `0x87ff08` | 41,520 | 519 个类与元类的运行时读写结构 → 已完整还原为 `@interface` / `@implementation` |
| 34 | `__DATA` | `__data` | `0x88a138` | 5,272 | 已初始化全局状态变量 (`g_data_0x...`) → 在反编译代码中按精确地址引用 |
| 35 | `__DATA` | `__dyins_ver` | `0x88b5d0` | 48 | 自定义多实例仲裁版本节 `DYINS_VER_TAG=1.1.8` → `src/Runtime/DYinsVersionSection.c` |
| 36 | `__DATA` | `__thread_vars` | `0x88b600` | 360 | 线程局部存储描述符 (`__thread`) → 已审计 |
| 37 | `__DATA` | `__thread_bss` | `0x88b768` | 80 | 线程局部零初始化区 (`80 bytes`) → 已审计 |
| 38 | `__DATA` | `__bss` | `0x88b7b8` | 27,384 | 全局静态零初始化区（保存原始 `IMP` 指针、单例指针、缓存锁等 `27,384 bytes`）→ 按 `g_data_0x...` 精确追踪 |

## 二、解密还原的 27 处 XOR 混淆隐藏数据清单

| # | 密文虚拟地址 | 解密明文 / 导出文件 |
|---|--------------|---------------------|
| 1 | `0x5c28d0` | `https://aweme.snssdk.com` |
| 2 | `0x5c28e8` | `https://webcast.amemv.com` |
| 3 | `0x5c2901` | `/webcast/user/profile/` |
| 4 | `0x5c2917` | `/webcast/fansclub/club_user_list/` |
| 5 | `0x5c2938` | `/webcast/user/` |
| 6 | `0x5c2946` | `/web/api/v2/user/info/` |
| 7 | `0x5c295c` | `/aweme/v1/web/user/profile/other/` |
| 8 | `0x5c297d` | `/aweme/v1/web/general/search/single/` |
| 9 | `0x5c29a1` | `/aweme/v1/web/discover/search/` |
| 10 | `0x5c29bf` | `/aweme/v1/user/profile/other/` |
| 11 | `0x5c29dc` | `/aweme/v1/aweme/detail/` |
| 12 | `0x5c29f3` | `[37KB Decrypted JS: Resources/decrypted_abogus_signer_0x5c29f3.js (signQuery / makeABogus)]` |
| 13 | `0x5cbab7` | `https://live.douyin.com` |
| 14 | `0x5cbace` | `https://www.douyin.com` |
| 15 | `0x5cbae4` | `https://aweme.snssdk.com` |
| 16 | `0x5cbafc` | `https://webcast.amemv.com` |
| 17 | `0x5cbb15` | `/webcast/user/profile/` |
| 18 | `0x5cbb2b` | `/webcast/fansclub/club_user_list/` |
| 19 | `0x5cbb4c` | `/webcast/user/` |
| 20 | `0x5cbb5a` | `/web/api/v2/user/info/` |
| 21 | `0x5cbb70` | `/aweme/v1/web/user/profile/other/` |
| 22 | `0x5cbb91` | `/aweme/v1/web/general/search/single/` |
| 23 | `0x5cbbb5` | `/aweme/v1/web/discover/search/` |
| 24 | `0x5cbbd3` | `/aweme/v1/user/profile/other/` |
| 25 | `0x5cbbf0` | `/aweme/v1/aweme/detail/` |
| 26 | `0x5cbc07` | `signQuery` |
| 27 | `0x5cbc10` | `%@%@?%@&a_bogus=%@` |