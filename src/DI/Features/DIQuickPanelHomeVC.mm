// ============================================================================
//  DIQuickPanelHomeVC.mm
//  Subsystem : DI / Features
//  Hierarchy : DIQuickPanelHomeVC : UIViewController <UITextFieldDelegate>
//  Layout    : Binary Class @ 0x888748 | Instance Size: 104 bytes
//  Members   : 11 ivars, 15 properties, 41 methods, 2 helper/hook funcs
//  Class Refs: AWEUserService, DAIJokerProfile, DISettingsPage, NSArray, NSAttributedString, NSCharacterSet, NSDictionary, NSMutableArray (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4412bc..0x44132c]
DYVal hook_or_fn_0x4412bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0;
    if (d0 ls 0.0) goto label_0x441328;
    if ((g_data_0x88bebd & 1)) goto label_0x4412ec;
    g_data_0x88bebd = 1;
    r1 = DYins_HookGate_FlushDeferredModules(arg0, arg1, arg2, arg3);

label_0x4412ec: ;
    if ((g_data_0x88bf05 & 1)) goto label_0x441320;
    r2 = DY_SDK_CALL(CACurrentMediaTime);
    if ((d8 + 0.45) <= d1) goto label_0x441320;
    g_data_0x890268 = (d8 + 0.45);

label_0x441320: ;

label_0x441328: ;
    return v0;
}

// [0x44132c..0x4414dc]
DYVal hook_or_fn_0x44132c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [(id)arg0 containsString:@"X 样式"];
    if (!(r1 & 1)) goto label_0x441358;
    goto label_0x4414cc;

label_0x441358: ;
    r2 = [(id)arg0 containsString:@"首页与评论"];
    if (!(r2 & 1)) goto label_0x441374;
    goto label_0x4414cc;

label_0x441374: ;
    r3 = [(id)arg0 containsString:@"播放页"];
    if (!(r3 & 1)) goto label_0x441390;
    goto label_0x4414cc;

label_0x441390: ;
    r4 = [(id)arg0 containsString:@"底栏"];
    if (!(r4 & 1)) goto label_0x4413ac;
    goto label_0x4414cc;

label_0x4413ac: ;
    r5 = [(id)arg0 containsString:@"动效"];
    if (!(r5 & 1)) goto label_0x4413c8;
    goto label_0x4414cc;

label_0x4413c8: ;
    r6 = [(id)arg0 containsString:@"主页与聊天"];
    if (!(r6 & 1)) goto label_0x4413e4;
    goto label_0x4414cc;

label_0x4413e4: ;
    r7 = [(id)arg0 containsString:@"快捷菜单"];
    if (!(r7 & 1)) goto label_0x441400;
    goto label_0x4414cc;

label_0x441400: ;
    r8 = [(id)arg0 containsString:@"下载"];
    if (!(r8 & 1)) goto label_0x44141c;
    goto label_0x4414cc;

label_0x44141c: ;
    r9 = [(id)arg0 containsString:@"隐私"];
    if (!(r9 & 1)) goto label_0x441438;
    goto label_0x4414cc;

label_0x441438: ;
    r10 = [(id)arg0 containsString:@"直播"];
    if (!(r10 & 1)) goto label_0x441454;
    goto label_0x4414cc;

label_0x441454: ;
    r11 = [(id)arg0 containsString:@"内容"];
    if (!(r11 & 1)) goto label_0x441470;
    goto label_0x4414cc;

label_0x441470: ;
    r12 = [(id)arg0 containsString:@"播放与评论"];
    if (!(r12 & 1)) goto label_0x44148c;
    goto label_0x4414cc;

label_0x44148c: ;
    r13 = [(id)arg0 containsString:@"顶栏"];
    if (!(r13 & 1)) goto label_0x4414a8;
    goto label_0x4414cc;

label_0x4414a8: ;
    r14 = [(id)arg0 containsString:@"主页、消息"];
    return ((r14 != 0) ? @"净化主页与消息顶栏" : @"点击进入配置");

label_0x4414cc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIQuickPanelHomeVC

@implementation DIQuickPanelHomeVC

// [0x43e310..0x43e4ec]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x20, local_0x60, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = hook_or_fn_0x457224(0, @selector(viewDidLoad), r2);
    r6 = [self setDarkMode:r5];
    r7 = [NSMutableArray array];
    r8 = [self setTabButtons:r7];
    r9 = hook_or_fn_0x4c54c4(r7, @selector(viewDidLoad), r7);
    r10 = [NSMutableArray array];
    r11 = [@[@"视觉与美化", @"工具与下载", @"净化与过滤"] countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r11) goto label_0x43e4b0;

label_0x43e3f4: ;

label_0x43e3f8: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x43e410;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"视觉与美化", @"工具与下载", @"净化与过滤"]);

label_0x43e410: ;
    r13 = [((r9 == 0) ? NSArray0__struct : r9) countByEnumeratingWithState:&local_0x20 objects:&local_0xb0 count:16];
    if (!r13) goto label_0x43e48c;

label_0x43e434: ;
    if ((*v8) == (*v8)) goto label_0x43e444;
    r14 = DY_SDK_CALL(objc_enumerationMutation, ((r9 == 0) ? NSArray0__struct : r9));

label_0x43e444: ;
    r15 = [v8[0] header];
    r16 = [(id)r15 isEqualToString:v8[0]];
    if (r16) goto label_0x43e484;
    if ((0 + 1) < r13) goto label_0x43e438;
    r17 = [((r9 == 0) ? NSArray0__struct : r9) countByEnumeratingWithState:&local_0x20 objects:&local_0xb0 count:16];
    if (r17) goto label_0x43e434;
    goto label_0x43e48c;

label_0x43e484: ;
    r18 = [(id)r10 addObject:v8[0]];
    if ((0 + 1) < r11) goto label_0x43e3f8;
    r19 = [@[@"视觉与美化", @"工具与下载", @"净化与过滤"] countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r19) goto label_0x43e3f4;

label_0x43e4b0: ;
    r20 = [(0 + 1) setCoreSections:(*v8)];
    r21 = [(0 + 1) setActiveTab:0];
    r22 = [(0 + 1) buildUI];
    if ((*stack_chk_guard) != v8) goto label_0x43e4e8;
    return;

label_0x43e4e8: ;

label_0x43e438: ;
label_0x43e48c: ;
    return;
}

// [0x43e4ec..0x43e548]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    r4 = [self reloadGrid];
    return;
}

// [0x43e548..0x43e5d4]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2;
    double d0 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = [self lastLayoutSize];
    if (d0 <= 0.5) goto label_0x43e5bc;
    r5 = [self lastLayoutSize];
    if (d0 > 0.5) goto label_0x43e5cc;
    r6 = [self setLastLayoutSize:v2];
    r7 = [self layoutTopChromeAndGrid];

label_0x43e5cc: ;
    return;

label_0x43e5bc: ;
    return;
}

// [0x43e5d4..0x43e628]
- (id)primaryInk {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = [self darkMode];
    if (!(r1 & 1)) goto label_0x43e5f8;
    r2 = [UIColor whiteColor];
    goto label_0x43e620;

label_0x43e5f8: ;
    r3 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x43e620: ;
    return v0;
}

// [0x43e628..0x43e670]
- (id)secondaryInk {
    DYVal r1, r2;
    DYVal v0, v2, v3;
    r1 = [self darkMode];
    if (!(r1 & 1)) goto label_0x43e64c;
    goto label_0x43e65c;

label_0x43e64c: ;

label_0x43e65c: ;
    r2 = [(id)v0 colorWithWhite:v2 alpha:v3];
    return r2;
}

// [0x43e670..0x43f32c]
- (void)buildUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157;
    DYVal local_0x130, local_0x178, local_0x180, local_0x188, local_0x208, local_0x288, local_0x88, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v3, v30, v8, v9, w1;
    r1 = [self view];
    r2 = [self primaryInk];
    r3 = [self secondaryInk];
    r4 = [[UILabel alloc] initWithFrame:CGRectMake(20, 22, 82, 28)];
    r5 = [(id)r4 setText:@"DYins"];
    r6 = [UIFont systemFontOfSize:@"DYins" weight:v3];
    r7 = [(id)r4 setFont:r6];
    r8 = [(id)r4 setTextColor:r2];
    r9 = [(id)r4 setTag:101];
    r10 = [(id)r1 addSubview:r4];
    r11 = [[UIImageView alloc] initWithFrame:CGRectMake(100, 25, 22, 22)];
    r12 = [(id)r11 layer];
    r13 = [(id)r12 setCornerRadius:11];
    r14 = [(id)r11 setClipsToBounds:1];
    r15 = [(id)r11 setContentMode:2];
    r16 = [self darkMode];
    r17 = [UIColor colorWithWhite:2 alpha:v3];
    r18 = [(id)r11 setBackgroundColor:r17];
    r19 = [UIImage systemImageNamed:@"person.crop.circle.fill"];
    r20 = [(id)r11 setImage:r19];
    r21 = [(id)r11 setTintColor:r3];
    r22 = [(id)r1 addSubview:r11];
    r23 = [self setMiniAvatarIV:r11];
    r24 = DY_SDK_CALL(NSSelectorFromString, @"sharedService", v30, r11);
    if (!DY_SDK_CALL(NSClassFromString, @"AWEUserService")) goto label_0x43e8e8;
    r25 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r24, r11);
    if (!(r25 & 1)) goto label_0x43e8e8;
    r26 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r24, r11);
    r27 = DY_SDK_CALL(NSSelectorFromString, @"currentLoginUser", r24, r11);
    if (!r26) goto label_0x43e8e4;
    r28 = DY_SDK_CALL(objc_opt_respondsToSelector, r26, r27, r11);
    if (!(r28 & 1)) goto label_0x43e874;
    r29 = objc_msgSend(r26, r27, r11);
    if (!r29) goto label_0x43e874;
    goto label_0x43e8ec;

label_0x43e874: ;
    r30 = DY_SDK_CALL(NSSelectorFromString, @"serviceImp");
    r31 = DY_SDK_CALL(objc_opt_respondsToSelector, r26, r30);
    if (!(r31 & 1)) goto label_0x43e8e4;
    r32 = [(id)r26 valueForKey:@"serviceImp"];
    if (!r32) goto label_0x43f2ac;
    r33 = DY_SDK_CALL(objc_opt_respondsToSelector, r32, r27, @"serviceImp");
    if (!(r33 & 1)) goto label_0x43f2ac;
    r34 = objc_msgSend(r32, r27, @"serviceImp");
    if (!r34) goto label_0x43e8d8;

label_0x43e8d8: ;
    goto label_0x43f2b4;

label_0x43e8e8: ;

label_0x43e8ec: ;
    r35 = [(id)v0 valueForKey:@"nickname"];

label_0x43e908: ;
    r36 = [[UILabel alloc] initWithFrame:CGRectMake(128, 25, 150, 22)];
    r37 = [NSString class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r35, r37);
    if (!(r38 & 1)) goto label_0x43e954;
    r39 = [(id)r35 length];
    if (!r39) goto label_0x43e954;
    goto label_0x43e980;

label_0x43e954: ;
    r40 = [NSString stringWithFormat:@"v%@"];

label_0x43e980: ;
    r41 = [(id)r36 setText:r40];
    if (!1) goto label_0x43e990;
    r42 = [UIFont systemFontOfSize:r40 weight:v3];
    r43 = [(id)r36 setFont:r42];
    r44 = [(id)r36 setTextColor:r3];
    r45 = [(id)r36 setTag:102];
    r46 = [(id)r1 addSubview:r36];
    r47 = [DAIJokerProfile activeTargetAvatarURLString];
    r48 = [(id)r47 length];
    if (!r48) goto label_0x43e9f8;
    goto label_0x43ec34;

label_0x43e9f8: ;
    if (!v0) goto label_0x43ec24;
    r49 = [@[@"avatarThumb", @"avatarMedium"] countByEnumeratingWithState:&local_0x130 objects:&local_0x288 count:16];
    if (!r49) goto label_0x43ec24;

label_0x43ea38: ;

label_0x43ea3c: ;
    if ((*v8) == (*r49)) goto label_0x43ea54;
    r50 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarThumb", @"avatarMedium"]);

label_0x43ea54: ;
    r51 = [(id)v0 valueForKey:v8[0]];
    r52 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0xf0 objects:&local_0x208 count:16];
    if (!r52) goto label_0x43ebb8;

label_0x43eaa4: ;

label_0x43eaa8: ;
    if ((*v8) == (*&local_0xf0)) goto label_0x43eac0;
    r53 = DY_SDK_CALL(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x43eac0: ;
    r54 = [(id)r51 valueForKey:v8[0]];
    r55 = [NSArray class];
    r56 = DY_SDK_CALL(objc_opt_isKindOfClass, r54, r55, v8[0]);
    if (!(r56 & 1)) goto label_0x43eb74;
    r57 = [(id)r54 countByEnumeratingWithState:&local_0xb0 objects:&local_0x188 count:16];
    if (!r57) goto label_0x43eb6c;

label_0x43eb14: ;

label_0x43eb18: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x43eb28;
    r58 = DY_SDK_CALL(objc_enumerationMutation, r54);

label_0x43eb28: ;
    r59 = [NSString class];
    r60 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r59);
    if (!(r60 & 1)) goto label_0x43eb50;
    r61 = [v8[0] hasPrefix:@"http"];
    if (r61) goto label_0x43eb7c;
    if ((0 + 1) < r57) goto label_0x43eb18;
    r62 = [(id)r54 countByEnumeratingWithState:&local_0xb0 objects:&local_0x188 count:16];
    if (r62) goto label_0x43eb14;

label_0x43eb6c: ;
    goto label_0x43eb88;
    goto label_0x43eb94;
    if (!0) goto label_0x43ec2c;
    if ((0 + 1) < r52) goto label_0x43eaa8;
    r63 = [@[@"originURLList", @"URLList", @"urlList"] countByEnumeratingWithState:&local_0xf0 objects:&local_0x208 count:16];
    if (r63) goto label_0x43eaa4;

label_0x43ebbc: ;
    if ((0 + 1) < r49) goto label_0x43ea3c;
    goto label_0x43ec04;
    goto label_0x43ebf0;
    goto label_0x43ebf0;
    goto label_0x43ebf0;
    goto label_0x43ebf0;
    goto label_0x43ebf0;
    goto label_0x43ebf0;
    goto label_0x43ebf0;
    if (w1 != 1) goto label_0x43f328;
    r64 = DY_SDK_CALL(objc_begin_catch, v0);
    r65 = DY_SDK_CALL(objc_end_catch, r64);
    goto label_0x43ebbc;

label_0x43ec04: ;
    r66 = [@[@"avatarThumb", @"avatarMedium"] countByEnumeratingWithState:&local_0x130 objects:&local_0x288 count:16];
    if (r66) goto label_0x43ea38;

label_0x43ec24: ;
    goto label_0x43ec30;

label_0x43ec30: ;
    r67 = [0 length];
    if (!r67) goto label_0x43ece4;
    r68 = [NSURL URLWithString:0];
    if (!r68) goto label_0x43ece0;
    *&local_0x288 = /* weak */ self;
    r69 = [NSURLSession sharedSession];
    r70 = [(id)r69 dataTaskWithURL:r68 completionHandler:&local_0x88];
    r71 = [(id)r70 resume];

label_0x43ece4: ;
    r72 = [UIButton buttonWithType:0];
    r73 = [(id)r72 setTag:103];
    r74 = [(id)r72 layer];
    r75 = [(id)r74 setCornerRadius:15];
    r76 = [self darkMode];
    r77 = [UIColor colorWithWhite:103 alpha:v3];
    r78 = [(id)r72 setBackgroundColor:r77];
    r79 = [UIImageSymbolConfiguration configurationWithPointSize:7 weight:v3];
    r80 = [UIImage systemImageNamed:@"xmark" withConfiguration:r79];
    r81 = [(id)r72 setImage:r80 forState:0];
    r82 = [(id)r72 setTintColor:r2];
    r83 = [(id)r72 addTarget:self action:@selector(handleCloseTap) forControlEvents:64];
    r84 = [(id)r1 addSubview:r72];
    r85 = [[UITextField alloc] init];
    r86 = [self darkMode];
    r87 = [self darkMode];
    r88 = [UIColor colorWithWhite:r72 alpha:@selector(handleCloseTap)];
    r89 = [(id)r85 setBackgroundColor:r88];
    r90 = [(id)r88 setTextColor:r88];
    r91 = [UIFont systemFontOfSize:14];
    r92 = [(id)r85 setFont:r91];
    r93 = [NSDictionary dictionaryWithObjects:&local_0x180 forKeys:&local_0x178 count:1];
    r94 = [[NSAttributedString alloc] initWithString:@"搜索功能分类…" attributes:r93];
    r95 = [(id)r85 setAttributedPlaceholder:r94];
    r96 = [(id)r85 layer];
    r97 = [(id)r96 setCornerRadius:12];
    r98 = [(id)r85 setClearButtonMode:1];
    r99 = [(id)r85 setReturnKeyType:9];
    r100 = [(id)r85 setDelegate:self];
    r101 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 32, 36)];
    r102 = [[UIImageView alloc] initWithFrame:CGRectMake(10, 10, 15, 15)];
    r103 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:r93];
    r104 = [UIImage systemImageNamed:@"magnifyingglass" withConfiguration:r103];
    r105 = [(id)r102 setImage:r104];
    r106 = [(id)r102 setTintColor:r3];
    r107 = [(id)r101 addSubview:r102];
    r108 = [(id)r85 setLeftView:r101];
    r109 = [(id)r85 setLeftViewMode:3];
    r110 = [(id)r85 addTarget:self action:@selector(reloadGrid) forControlEvents:0x20000];
    r111 = [(id)r1 addSubview:r85];
    r112 = [self setSearchField:r85];
    r113 = [@[@"视觉美化", @"工具下载", @"净化过滤"] count];
    r114 = [self coreSections];
    r115 = [(id)r114 count];

label_0x43f02c: ;
    if (((r113 < r115) ? r113 : r115) == 0) goto label_0x43f0f8;
    r116 = [UIButton buttonWithType:0];
    r117 = [(id)r116 setTag:0];
    r118 = [@[@"视觉美化", @"工具下载", @"净化过滤"] objectAtIndexedSubscript:0];
    r119 = [(id)r116 setTitle:r118 forState:0];
    r120 = [UIFont systemFontOfSize:r118 weight:0];
    r121 = [(id)r116 titleLabel];
    r122 = [(id)r121 setFont:r120];
    r123 = [(id)r116 setTitleColor:(((0 == 0) != 0) ? @selector(iconOnlyMode) : v9) forState:0];
    r124 = [(id)r116 addTarget:self action:@selector(handleTabTap:) forControlEvents:64];
    r125 = [(id)r1 addSubview:r116];
    r126 = [self tabButtons];
    r127 = [(id)r126 addObject:r116];
    goto label_0x43f02c;
    r128 = [UIView new];
    r129 = [(id)r128 setTag:104];
    r130 = [self darkMode];
    r131 = [UIColor colorWithWhite:104 alpha:@selector(handleTabTap:)];
    r132 = [(id)r128 setBackgroundColor:r131];
    r133 = [(id)r1 addSubview:r128];
    r134 = [UIView new];
    r135 = [self setTabUnderline:r134];
    r136 = [self tabUnderline];
    r137 = [(id)r136 setBackgroundColor:r2];
    r138 = [self tabUnderline];
    r139 = [(id)r138 layer];
    r140 = [(id)r139 setCornerRadius:1.25];
    r141 = [self tabUnderline];
    r142 = [(id)r1 addSubview:r141];
    r143 = [UIScrollView new];
    r144 = [self setGridScroll:r143];
    r145 = [self gridScroll];
    r146 = [(id)r145 setShowsVerticalScrollIndicator:0];
    r147 = [self gridScroll];
    r148 = [(id)r147 setAlwaysBounceVertical:1];
    r149 = [self gridScroll];
    r150 = [(id)r149 setKeyboardDismissMode:1];
    r151 = [self gridScroll];
    r152 = [(id)r1 addSubview:r151];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x43f2c8;
    return;

label_0x43f2ac: ;
    if (1) goto label_0x43e8e8;
    goto label_0x43e8ec;

label_0x43f2c8: ;
    goto label_0x43f2e4;
    goto label_0x43f2e4;
    goto label_0x43f2e4;
    goto label_0x43f2e4;
    goto label_0x43f300;
    if (w1 != 1) goto label_0x43f328;
    r153 = DY_SDK_CALL(objc_begin_catch, v0);
    r154 = DY_SDK_CALL(objc_end_catch, r153);
    goto label_0x43e8e8;

label_0x43f300: ;
    goto label_0x43f328;
    if (w1 != 1) goto label_0x43f328;
    r155 = DY_SDK_CALL(objc_begin_catch, &local_0x288);
    r156 = DY_SDK_CALL(objc_end_catch, r155);
    goto label_0x43e908;
    r157 = __Unwind_Resume(r156);

label_0x43e8e4: ;
label_0x43e990: ;
label_0x43eb50: ;
label_0x43eb74: ;
label_0x43eb7c: ;
label_0x43eb88: ;
label_0x43eb94: ;
label_0x43ebb8: ;
label_0x43ebf0: ;
label_0x43ec2c: ;
label_0x43ec34: ;
label_0x43ece0: ;
label_0x43f0f8: ;
label_0x43f2b4: ;
label_0x43f2e4: ;
label_0x43f328: ;
    return;
}

// [0x43f32c..0x43f5a4]
- (void)layoutTopChromeAndGrid {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v30;
    double d0 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self view];
    r2 = [(id)r1 bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, v30);
    r4 = [self view];
    r5 = [(id)r4 bounds];
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, v30);
    if (d8 <= 100) goto label_0x43f3a8;
    return;

label_0x43f3a8: ;
    r7 = [self view];
    r8 = [(id)r7 viewWithTag:103];
    r9 = [(id)r8 setFrame:CGRectMake((d8 + -48), 21, 30, 30)];
    r10 = [self searchField];
    r11 = [(id)r10 setFrame:CGRectMake(18, 62, 30, 30)];
    r12 = [self tabButtons];
    r13 = [(id)r12 count];

label_0x43f448: ;
    r14 = [self tabButtons];
    r15 = [(id)r14 count];
    if (0 >= r15) goto label_0x43f4b0;
    r16 = [self tabButtons];
    r17 = [(id)r16 objectAtIndexedSubscript:0];
    r18 = [(id)r17 setFrame:CGRectMake(d0, 108, d2, d3)];
    goto label_0x43f448;

label_0x43f4b0: ;
    r19 = [self view];
    r20 = [(id)r19 viewWithTag:104];
    r21 = [(id)r20 setFrame:CGRectMake(18, 143.5, d2, 0.5)];
    r22 = [self activeTab];
    r23 = [self tabUnderline];
    r24 = [(id)r23 setFrame:CGRectMake((d11 * 0.55), 141.5, d2, 2.5)];
    r25 = [self gridScroll];
    r26 = [(id)r25 setFrame:CGRectMake(0.0, 156, d2, 2.5)];
    r27 = [self reloadGrid];
    return;
}

// [0x43f5a4..0x43f7e4]
- (void)handleTabTap:(id)handleTabTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x20, local_0x68, local_0xa0;
    DYVal stack_chk_guard, v10, v2, v3, v30, v5, v6, v7, v8, v9;
    r1 = [handleTabTap tag];
    r2 = [self activeTab];
    if (((r1 >> 63) & 1)) goto label_0x43f7d0;
    if (r1 == r2) goto label_0x43f7d0;
    r3 = [self tabButtons];
    r4 = [(id)r3 count];
    if (r1 >= r4) goto label_0x43f7d0;
    r5 = [self setActiveTab:r1];
    r6 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r7 = [(id)r6 impactOccurred];
    r8 = [self primaryInk];
    r9 = [self secondaryInk];
    r10 = [self view];
    r11 = [(id)r10 bounds];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11, v30, 0);
    r13 = [self tabButtons];
    r14 = [(id)r13 count];
    r15 = [UIView animateWithDuration:0 delay:&local_0x68 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    r16 = [self tabButtons];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r17) goto label_0x43f7bc;

label_0x43f734: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x43f744;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x43f744: ;
    r19 = [v8[0] tag];
    r20 = [UIFont systemFontOfSize:v2 weight:v3];
    r21 = [v8[0] titleLabel];
    r22 = [(id)r21 setFont:r20];
    r23 = [v8[0] setTitleColor:((r19 == r1) ? v9 : v10) forState:0];
    if ((0 + 1) < r17) goto label_0x43f738;
    r24 = [(id)r16 countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r24) goto label_0x43f734;
    r25 = [self reloadGrid];
    if ((*stack_chk_guard) != UIFont) goto label_0x43f7e0;
    return;

label_0x43f7e0: ;

label_0x43f738: ;
label_0x43f7bc: ;
label_0x43f7d0: ;
    return;
}

// [0x43f7e4..0x43fb0c]
- (id)visiblePages {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x100, local_0x180, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [self searchField];
    r2 = [(id)r1 text];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 lowercaseString];
    r6 = [NSMutableArray array];
    r7 = [(id)r5 length];
    if (!r7) goto label_0x43fa14;
    r8 = [self coreSections];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (!r9) goto label_0x43fae8;

label_0x43f8b4: ;

label_0x43f8b8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x43f8c8;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x43f8c8: ;
    r11 = [v8[0] rows];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (!r12) goto label_0x43f9f0;

label_0x43f8fc: ;
    if ((*v8) == (*v8)) goto label_0x43f90c;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x43f90c: ;
    r14 = [DISettingsPage class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r14);
    if (!(r15 & 1)) goto label_0x43f9d8;
    r16 = [v8[0] title];
    r17 = [(id)r16 lowercaseString];
    r18 = [(id)r17 containsString:r5];
    if (!(r18 & 1)) goto label_0x43f960;
    goto label_0x43f9cc;

label_0x43f960: ;
    r19 = [v8[0] title];
    r20 = hook_or_fn_0x44132c(r19);
    r21 = [(id)r20 lowercaseString];
    r22 = [(id)r21 containsString:r5];
    if (!(r22 & 1)) goto label_0x43f9d4;

label_0x43f9cc: ;
    r23 = [(id)r6 addObject:v8[0]];
    if ((0 + 1) < r12) goto label_0x43f900;
    r24 = [(id)r11 countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (r24) goto label_0x43f8fc;
    if (((*v8) + 1) < v8) goto label_0x43f8b8;
    r25 = [(id)r8 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe0) count:16];
    if (r25) goto label_0x43f8b4;
    goto label_0x43fae8;

label_0x43fa14: ;
    r26 = [(id)r11 activeTab];
    if (((r26 >> 63) & 1)) goto label_0x43faec;
    r27 = [(id)r11 activeTab];
    r28 = [(id)r11 coreSections];
    r29 = [(id)r28 count];
    if (r27 >= r29) goto label_0x43faec;
    r30 = [(id)r11 coreSections];
    r31 = [(id)r11 activeTab];
    r32 = [(id)r30 objectAtIndexedSubscript:r31];
    r33 = [(id)r32 rows];
    r34 = [(id)r33 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (!r34) goto label_0x43fae4;

label_0x43faa0: ;
    if ((*v8) == (*v8)) goto label_0x43fab0;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r33);
    r36 = [DISettingsPage class];
    r37 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r36);
    if (!(r37 & 1)) goto label_0x43facc;
    r38 = [(id)r6 addObject:(*v8)[0]];
    if ((0 + 1) < r34) goto label_0x43faa4;
    r39 = [(id)r33 countByEnumeratingWithState:&local_0x40 objects:&local_0x100 count:16];
    if (r39) goto label_0x43faa0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x43fb08;
    return r6;

label_0x43fb08: ;

label_0x43f900: ;
label_0x43f9d4: ;
label_0x43f9d8: ;
label_0x43f9f0: ;
label_0x43faa4: ;
label_0x43fab0: ;
label_0x43facc: ;
label_0x43fae4: ;
label_0x43fae8: ;
label_0x43faec: ;
    return (id)DYVal();
}

// [0x43fb0c..0x440b88]
- (void)reloadGrid {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210;
    DYVal local_0x130, local_0x1b0, local_0x1e0, local_0x210, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v3, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d9 = 0.0;
    r1 = [self gridScroll];
    r2 = [(id)r1 subviews];
    r3 = [(id)r2 copy];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0xb0 objects:&local_0x130 count:16];
    if (!r4) goto label_0x43fba4;

label_0x43fb70: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x43fb80;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x43fb80: ;
    r6 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r4) goto label_0x43fb74;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0xb0 objects:&local_0x130 count:16];
    if (r7) goto label_0x43fb70;
    r8 = [self gridScroll];
    r9 = [(id)r8 bounds];
    r10 = DY_SDK_CALL(CGRectGetWidth, r9, &local_0xb0, &local_0x130);
    if (d9 > 100) goto label_0x440b70;
    r11 = [self searchField];
    r12 = [(id)r11 text];
    r13 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r14 = [(id)r12 stringByTrimmingCharactersInSet:r13];
    r15 = [self primaryInk];
    r16 = [self secondaryInk];
    r17 = [self darkMode];
    r18 = [UIColor colorWithWhite:r13 alpha:&local_0x130];
    r19 = [self darkMode];
    if (!(r19 & 1)) goto label_0x43fca4;
    goto label_0x43fcb0;

label_0x43fca4: ;

label_0x43fcb0: ;
    r20 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r21 = [self darkMode];
    if (!(r21 & 1)) goto label_0x43fce0;
    goto label_0x43fcec;

label_0x43fce0: ;

label_0x43fcec: ;
    r22 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r23 = [(id)r14 length];
    if (!r23) goto label_0x44001c;
    r24 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r25 = [((r14 == 0) ? @"" : r14) stringByTrimmingCharactersInSet:r24];
    r26 = [(id)r25 lowercaseString];
    r27 = [(id)r26 length];
    if (!r27) goto label_0x4404f4;
    r28 = [NSMutableSet set];
    r29 = [NSMutableArray array];
    r30 = hook_or_fn_0x4c54c4(r29, r24);
    r31 = hook_or_fn_0x4bf5ac(((r30 == 0) ? NSArray0__struct : r30), @"", 0, r28);
    r32 = [NSMutableArray array];
    r33 = [(id)r29 countByEnumeratingWithState:&local_0xf0 objects:&local_0x210 count:16];
    if (!r33) goto label_0x440008;

label_0x43fdf8: ;

label_0x43fe00: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x43fe10;
    r34 = DY_SDK_CALL(objc_enumerationMutation, r29);

label_0x43fe10: ;
    r35 = [v8[0] searchableText];
    r36 = [(id)r35 containsString:r26];
    if (!r36) goto label_0x43fff0;
    r37 = [v8[0] item];
    r38 = [(id)r37 title];
    r39 = [v8[0] item];
    r40 = [(id)r39 detail];
    r41 = [v8[0] categoryPath];
    r42 = [v8[0] item];
    r43 = [(id)r42 identifier];
    r44 = [v8[0] item];
    r45 = [v8[0] targetPage];
    if (r45) goto label_0x43ff74;
    r46 = [NSNull null];

label_0x43ff74: ;
    r47 = [NSDictionary dictionaryWithObjects:&local_0x1e0 forKeys:&local_0x1b0 count:6];
    r48 = [(id)r32 addObject:r47];
    if (r45) goto label_0x43ffac;
    r49 = [(id)r32 count];
    if (r49 hi 39) goto label_0x440008;
    if ((0 + 1) < r42) goto label_0x43fe00;
    r50 = [(id)r29 countByEnumeratingWithState:&local_0xf0 objects:&local_0x210 count:16];
    if (r50) goto label_0x43fdf8;
    goto label_0x4404f8;
    r51 = [self setSearchResults:NSArray0__struct];
    r52 = [self visiblePages];
    r53 = [(id)r52 count];
    if (0 >= r53) goto label_0x4404a0;
    r54 = [(id)r52 objectAtIndexedSubscript:0];
    r55 = [UIButton buttonWithType:0];
    r56 = [(id)r55 setFrame:CGRectMake(0.42, 0.5, 18, 92)];
    r57 = [(id)r55 setTag:0];
    r58 = [(id)r55 setBackgroundColor:r18];
    r59 = [(id)r55 layer];
    r60 = [(id)r59 setCornerRadius:20];
    r61 = [(id)r55 layer];
    r62 = [(id)r61 setCornerCurve:r29];
    r63 = [(id)r55 layer];
    r64 = [(id)r63 setBorderWidth:20];
    r65 = [(id)r20 CGColor];
    r66 = [(id)r55 layer];
    r67 = [(id)r66 setBorderColor:r65];
    r68 = [(id)r55 addTarget:self action:r33 forControlEvents:64];
    r69 = [(id)r54 disabled];
    if (!r69) goto label_0x4401fc;
    r70 = [(id)r55 setAlpha:20];
    r71 = [(id)r55 setEnabled:0];
    r72 = [[UIView alloc] initWithFrame:CGRectMake(12, 12, 32, 92)];
    r73 = [(id)r72 setBackgroundColor:r22];
    r74 = [(id)r72 layer];
    r75 = [(id)r74 setCornerRadius:16];
    r76 = [(id)r72 setUserInteractionEnabled:0];
    r77 = [(id)r55 addSubview:r72];
    r78 = [[UIImageView alloc] initWithFrame:CGRectMake(7, 7, 18, 18)];
    r79 = [(id)r78 setContentMode:1];
    r80 = [(id)r54 icon];
    r81 = [(id)r80 hasPrefix:@"sf:"];
    if (!r81) goto label_0x4402ac;
    r82 = [(id)r80 length];
    if (r82 < 4) goto label_0x4402ac;
    r83 = [(id)r80 substringFromIndex:3];
    goto label_0x4402ec;

label_0x4402ac: ;
    if (g_data_0x890318 != -1) goto label_0x440488;

label_0x4402bc: ;
    r84 = [(id)g_data_0x890310 objectForKeyedSubscript:r80];
    r85 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r86 = [UIImage systemImageNamed:((r84 == 0) ? @"square.grid.2x2.fill" : r84) withConfiguration:r85];
    r87 = [(id)r78 setImage:r86];
    r88 = [(id)r78 setTintColor:r15];
    r89 = [(id)r72 addSubview:r78];
    r90 = [[UILabel alloc] initWithFrame:CGRectMake(13, d1, d2, 19)];
    r91 = [(id)r54 title];
    r92 = [(id)r90 setText:r91];
    r93 = [UIFont systemFontOfSize:r91 weight:r85];
    r94 = [(id)r90 setFont:r93];
    r95 = [(id)r90 setTextColor:r15];
    r96 = [(id)r90 setUserInteractionEnabled:0];
    r97 = [(id)r55 addSubview:r90];
    r98 = [[UILabel alloc] initWithFrame:CGRectMake(13, d1, d2, 14)];
    r99 = [(id)r54 title];
    r100 = hook_or_fn_0x44132c(r99, r90, r85);
    r101 = [(id)r98 setText:r100];
    r102 = [UIFont systemFontOfSize:r100 weight:r85];
    r103 = [(id)r98 setFont:r102];
    r104 = [(id)r98 setTextColor:r16];
    r105 = [(id)r98 setUserInteractionEnabled:0];
    r106 = [(id)r55 addSubview:r98];
    r107 = [self gridScroll];
    r108 = [(id)r107 addSubview:r55];
    r109 = [(id)r55 frame];
    r110 = DY_SDK_CALL(CGRectGetMaxY, r109, r55, r85);
    goto label_0x4400d0;

label_0x440488: ;
    r111 = DY_SDK_CALL(dispatch_once, 0x890318, __global_block_0x4414dc);
    goto label_0x4402bc;

label_0x4404a0: ;
    r112 = [self gridScroll];
    r113 = [(id)r112 bounds];
    r114 = DY_SDK_CALL(CGRectGetHeight, r113);
    r115 = [self gridScroll];
    r116 = [(id)r115 setContentSize:v2];
    goto label_0x440a94;

label_0x4404f4: ;
    r117 = [(id)r107 setSearchResults:((r78 == 0) ? r78 : r78)];
    r118 = [(id)r107 searchResults];
    r119 = [(id)r118 count];
    if (!r119) goto label_0x440a9c;

label_0x4405a4: ;
    r120 = [(id)r107 searchResults];
    r121 = [(id)r120 count];
    if (0 >= r121) goto label_0x440a4c;
    r122 = [(id)r107 searchResults];
    r123 = [(id)r122 objectAtIndexedSubscript:0];
    r124 = [(id)r123 objectForKeyedSubscript:@"item"];
    r125 = [(id)r123 objectForKeyedSubscript:@"title"];
    r126 = [(id)r123 objectForKeyedSubscript:@"path"];
    r127 = [(id)r123 objectForKeyedSubscript:@"detail"];
    r128 = [[UIView alloc] initWithFrame:CGRectMake(18, d1, d2, 58)];
    r129 = [(id)r128 setTag:0];
    r130 = [(id)r128 setBackgroundColor:r18];
    r131 = [(id)r128 layer];
    r132 = [(id)r131 setCornerRadius:16];
    r133 = [(id)r128 layer];
    r134 = [(id)r133 setCornerCurve:(*kCACornerCurveContinuous)];
    r135 = [(id)r128 layer];
    r136 = [(id)r135 setBorderWidth:16];
    r137 = [(id)r20 CGColor];
    r138 = [(id)r128 layer];
    r139 = [(id)r138 setBorderColor:r137];
    if (!r124) goto label_0x440748;
    r140 = [(id)r124 cellType];
    if (r140 != 6) goto label_0x440748;
    goto label_0x440764;
    r141 = [1 length];
    r142 = [(id)r128 bounds];
    r143 = DY_SDK_CALL(CGRectGetWidth, r142, r137);
    r144 = [[UILabel alloc] initWithFrame:CGRectMake(14, 10, d2, 20)];
    r145 = [(id)r144 setText:((r125 == 0) ? @"" : r125)];
    r146 = [UIFont systemFontOfSize:((r125 == 0) ? @"" : r125) weight:v3];
    r147 = [(id)r144 setFont:r146];
    r148 = [(id)r144 setTextColor:r15];
    r149 = [(id)r144 setLineBreakMode:4];
    r150 = [(id)r128 addSubview:r144];
    r151 = [[UILabel alloc] initWithFrame:CGRectMake(14, 32, d2, 16)];
    r152 = [((r126 == 0) ? @"" : r126) length];
    r153 = [(id)r151 setText:((r152 == 0) ? @"插件设置" : ((r126 == 0) ? @"" : r126))];
    r154 = [UIFont systemFontOfSize:((r152 == 0) ? @"插件设置" : ((r126 == 0) ? @"" : r126)) weight:v3];
    r155 = [(id)r151 setFont:r154];
    r156 = [(id)r151 setTextColor:r16];
    r157 = [(id)r151 setLineBreakMode:4];
    r158 = [(id)r128 addSubview:r151];
    if (!0) goto label_0x4408cc;
    r159 = [[UISwitch alloc] init];
    r160 = [(id)r124 isSwitchOn];
    r161 = [(id)r159 setOn:r160];
    r162 = [(id)r159 setTag:0];
    r163 = DY_SDK_CALL(CGAffineTransformMakeScale, r162, 0);
    r164 = [(id)r159 setTransform:&local_0x210];
    r165 = [(id)r128 bounds];
    r166 = DY_SDK_CALL(CGRectGetWidth, r165, &local_0x210);
    r167 = [(id)r159 setCenter:&local_0x210];
    r168 = [(id)r159 addTarget:self action:@selector(handleSearchSwitchChanged:) forControlEvents:0x1000];
    goto label_0x4409d8;

label_0x4408cc: ;
    r169 = [((r127 == 0) ? @"" : r127) length];
    if (!r169) goto label_0x440950;
    r170 = [(id)r128 bounds];
    r171 = DY_SDK_CALL(CGRectGetWidth, r170);
    r172 = [[UILabel alloc] initWithFrame:CGRectMake((d0 + -96), 21, 68, 18)];
    r173 = [(id)r172 setText:((r127 == 0) ? @"" : r127)];
    r174 = [(id)r172 setTextAlignment:2];
    r175 = [UIFont systemFontOfSize:2 weight:v3];
    r176 = [(id)r172 setFont:r175];
    r177 = [(id)r172 setTextColor:r16];
    r178 = [(id)r172 setLineBreakMode:4];
    r179 = [(id)r128 addSubview:r172];
    r180 = [(id)r128 bounds];
    r181 = DY_SDK_CALL(CGRectGetWidth, r180, r172);
    r182 = [[UIImageView alloc] initWithFrame:CGRectMake((11.5 + -24), 23, 12, 14)];
    r183 = [(id)r182 setContentMode:1];
    r184 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r185 = [UIImage systemImageNamed:@"chevron.right" withConfiguration:r184];
    r186 = [(id)r182 setImage:r185];
    r187 = [(id)r182 setTintColor:r16];
    r188 = [(id)r128 addSubview:r182];
    r189 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleSearchRowTap:)];
    r190 = [(id)r128 addGestureRecognizer:r189];
    r191 = [self gridScroll];
    r192 = [(id)r191 addSubview:r128];
    goto label_0x4405a4;

label_0x440a4c: ;
    r193 = [self gridScroll];
    r194 = [(id)r193 bounds];
    r195 = DY_SDK_CALL(CGRectGetHeight, r194);
    r196 = [self gridScroll];
    r197 = [(id)r196 setContentSize:v2];

label_0x440a94: ;
    goto label_0x440b54;
    r198 = [[UILabel alloc] initWithFrame:CGRectMake(18, 36, (d9 + -36), 22)];
    r199 = [(id)r198 setText:@"未找到匹配的具体功能项"];
    r200 = [(id)r198 setTextAlignment:1];
    r201 = [UIFont systemFontOfSize:1 weight:v3];
    r202 = [(id)r198 setFont:r201];
    r203 = [(id)r198 setTextColor:r16];
    r204 = [self gridScroll];
    r205 = [(id)r204 addSubview:r198];
    r206 = [self gridScroll];
    r207 = [(id)r206 bounds];
    r208 = DY_SDK_CALL(CGRectGetHeight, r207, r198);
    r209 = [self gridScroll];
    r210 = [(id)r209 setContentSize:r198];
    if ((*stack_chk_guard) != UIFontWeightMedium) goto label_0x440b84;
    return;

label_0x440b84: ;

label_0x43fb74: ;
label_0x43fba4: ;
label_0x43ffac: ;
label_0x43fff0: ;
label_0x440008: ;
label_0x44001c: ;
label_0x4400d0: ;
label_0x4401fc: ;
label_0x4402ec: ;
label_0x4404f8: ;
label_0x440748: ;
label_0x440764: ;
label_0x440950: ;
label_0x4409d8: ;
label_0x440a9c: ;
label_0x440b54: ;
label_0x440b70: ;
    return;
}

// [0x440b88..0x440d0c]
- (void)jumpToSearchEntryAtIndex:(NSInteger)jumpToSearchEntryAtIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    if (((jumpToSearchEntryAtIndex >> 63) & 1)) goto label_0x440cb4;
    r1 = [self searchResults];
    r2 = [(id)r1 count];
    if (jumpToSearchEntryAtIndex >= r2) goto label_0x440cb4;
    r3 = [self searchResults];
    r4 = [(id)r3 objectAtIndexedSubscript:jumpToSearchEntryAtIndex];
    r5 = [(id)r4 objectForKeyedSubscript:@"page"];
    r6 = [(id)r4 objectForKeyedSubscript:@"key"];
    r7 = [(id)r4 objectForKeyedSubscript:@"item"];
    r8 = [self view];
    r9 = [(id)r8 endEditing:1];
    r10 = [DISettingsPage class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r10, 1);
    if (!(r11 & 1)) goto label_0x440cbc;
    r12 = [self navigationController];
    if (!r12) goto label_0x440cbc;
    r13 = hook_or_fn_0x4c535c(r5, r6, 1);
    if (!r13) goto label_0x440cf0;
    r14 = [self navigationController];
    r15 = [(id)r14 pushViewController:r13 animated:1];
    goto label_0x440cf0;

label_0x440cb4: ;
    return;

label_0x440cbc: ;
    if (!r7) goto label_0x440cf4;
    r16 = [(id)r7 cellTappedBlock];
    if (!r16) goto label_0x440cf4;
    r17 = [(id)r7 cellTappedBlock];
    (r17[0x10])(r17);
    return;
    return;

label_0x440cf0: ;
label_0x440cf4: ;
    return;
}

// [0x440d0c..0x440de0]
- (void)handleSearchSwitchChanged:(id)handleSearchSwitchChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [handleSearchSwitchChanged tag];
    if (((r1 >> 63) & 1)) goto label_0x440dd4;
    r2 = [self searchResults];
    r3 = [(id)r2 count];
    if (r1 >= r3) goto label_0x440dd4;
    r4 = [self searchResults];
    r5 = [(id)r4 objectAtIndexedSubscript:r1];
    r6 = [(id)r5 objectForKeyedSubscript:@"item"];
    if (!r6) goto label_0x440dd0;
    r7 = [(id)r6 switchChangedBlock];
    if (!r7) goto label_0x440dd0;
    r8 = [(id)r6 switchChangedBlock];
    (r8[0x10])(r8, _cmd, @"item");
    return;
    r9 = [(id)r6 isSwitchOn];
    r10 = [handleSearchSwitchChanged setOn:r9];

label_0x440dd4: ;
    return;

label_0x440dd0: ;
    return;
}

// [0x440de0..0x440e58]
- (void)handleSearchRowTap:(id)handleSearchRowTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = handleSearchRowTap.view;
    r2 = [(id)r1 tag];
    if (((r2 >> 63) & 1)) goto label_0x440e50;
    r3 = [self searchResults];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x440e50;
    r5 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r6 = [(id)r5 impactOccurred];
    [self jumpToSearchEntryAtIndex:r2];
    return;

label_0x440e50: ;
    return;
}

// [0x440e58..0x440f44]
- (void)handleCardTap:(id)handleCardTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    r3 = [self visiblePages];
    r4 = [handleCardTap tag];
    if (((r4 >> 63) & 1)) goto label_0x440f38;
    r5 = [(id)r3 count];
    if (r4 >= r5) goto label_0x440f38;
    r6 = [(id)r3 objectAtIndexedSubscript:r4];
    r7 = [(id)r6 disabled];
    if ((r7 & 1)) goto label_0x440f34;
    r8 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r9 = [(id)r8 impactOccurred];
    r10 = hook_or_fn_0x4c5404(r6, 0);
    if (!r10) goto label_0x440f30;
    r11 = [self navigationController];
    if (!r11) goto label_0x440f30;
    r12 = [self navigationController];
    r13 = [(id)r12 pushViewController:r10 animated:1];

label_0x440f38: ;
    return;

label_0x440f30: ;
label_0x440f34: ;
    return;
}

// [0x440f44..0x440f7c]
- (BOOL)textFieldShouldBeginEditing:(id)textFieldShouldBeginEditing {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4412bc(self, textFieldShouldBeginEditing);
    if (!g_data_0x890258) goto label_0x440f70;
    r2 = [(id)g_data_0x890258 setAllowKeyInput:1];
    r3 = [(id)g_data_0x890258 makeKeyWindow];

label_0x440f70: ;
    return 1;
}

// [0x440f7c..0x44104c]
- (void)textFieldDidEndEditing:(id)textFieldDidEndEditing {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x4412bc(v30, textFieldDidEndEditing);
    if (!g_data_0x890258) goto label_0x441038;
    r2 = [(id)g_data_0x890258 setAllowKeyInput:0];
    r3 = [(id)g_data_0x890258 windowScene];
    r4 = [(id)r3 windows];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x441030;

label_0x440fe0: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x440ff0;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    if ((*v8)[0] == g_data_0x890258) goto label_0x441014;
    r7 = [(*v8)[0] windowLevel];
    if (d0 != d8) goto label_0x441014;
    r8 = [(*v8)[0] isHidden];
    if (!(r8 & 1)) goto label_0x44102c;
    if ((0 + 1) < r5) goto label_0x440fe4;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x440fe0;
    goto label_0x441030;
    r10 = [(*v8)[0] makeKeyWindow];
    if ((*stack_chk_guard) != g_data_0x890258) goto label_0x441048;
    return;

label_0x441048: ;

label_0x440fe4: ;
label_0x440ff0: ;
label_0x441014: ;
label_0x44102c: ;
label_0x441030: ;
label_0x441038: ;
    return;
}

// [0x44104c..0x441064]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = [textFieldShouldReturn resignFirstResponder];
    return 1;
}

// [0x441064..0x4410b0]
- (void)handleCloseTap {
    DYVal r1, r2;
    r1 = [self onRequestDismiss];
    if (!r1) goto label_0x4410a8;
    r2 = [self onRequestDismiss];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x4410a8: ;
    return;
}

// [0x4410b0..0x4410bc]
- (id /* block */)onRequestDismiss {
    return self->_onRequestDismiss;
}

// [0x4410bc..0x4410c8]
- (void)setOnRequestDismiss:(id /* block */)onRequestDismiss {
    self->_onRequestDismiss = onRequestDismiss;
    return;
}

// [0x4410c8..0x4410d4]
- (id)coreSections {
    return self->_coreSections;
}

// [0x4410d4..0x4410e0]
- (void)setCoreSections:(id)coreSections {
    self->_coreSections = coreSections;
    return;
}

// [0x4410e0..0x4410ec]
- (NSInteger)activeTab {
    return self->_activeTab;
}

// [0x4410ec..0x4410f8]
- (void)setActiveTab:(NSInteger)activeTab {
    self->_activeTab = activeTab;
    return;
}

// [0x4410f8..0x441104]
- (BOOL)darkMode {
    return self->_darkMode;
}

// [0x441104..0x441110]
- (void)setDarkMode:(BOOL)darkMode {
    self->_darkMode = darkMode;
    return;
}

// [0x441110..0x44111c]
- (id)miniAvatarIV {
    return self->_miniAvatarIV;
}

// [0x44111c..0x441148]
- (void)setMiniAvatarIV:(id)miniAvatarIV {
    self->_miniAvatarIV = miniAvatarIV;
    return;
}

// [0x441148..0x441154]
- (id)searchField {
    return self->_searchField;
}

// [0x441154..0x441180]
- (void)setSearchField:(id)searchField {
    self->_searchField = searchField;
    return;
}

// [0x441180..0x44118c]
- (id)tabButtons {
    return self->_tabButtons;
}

// [0x44118c..0x4411b8]
- (void)setTabButtons:(id)tabButtons {
    self->_tabButtons = tabButtons;
    return;
}

// [0x4411b8..0x4411c4]
- (id)tabUnderline {
    return self->_tabUnderline;
}

// [0x4411c4..0x4411f0]
- (void)setTabUnderline:(id)tabUnderline {
    self->_tabUnderline = tabUnderline;
    return;
}

// [0x4411f0..0x4411fc]
- (id)gridScroll {
    return self->_gridScroll;
}

// [0x4411fc..0x441228]
- (void)setGridScroll:(id)gridScroll {
    self->_gridScroll = gridScroll;
    return;
}

// [0x441228..0x441234]
- (id)searchResults {
    return self->_searchResults;
}

// [0x441234..0x441260]
- (void)setSearchResults:(id)searchResults {
    self->_searchResults = searchResults;
    return;
}

// [0x441260..0x44126c]
- (CGSize)lastLayoutSize {
    return self->_lastLayoutSize;
}

// [0x44126c..0x441278]
- (void)setLastLayoutSize:(CGSize)lastLayoutSize {
    self->_lastLayoutSize = lastLayoutSize;
    return;
}

// [0x441278..0x4412bc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
