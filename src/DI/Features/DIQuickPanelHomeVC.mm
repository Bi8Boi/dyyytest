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
    if (d0 <= 0.0) goto label_0x441328;
    if ((g_data_0x88bebd & 1)) goto label_0x4412ec;
    g_data_0x88bebd = 1;
    r1 = DYins_HookGate_FlushDeferredModules(arg0, arg1, arg2, arg3);

label_0x4412ec: ;
    if ((g_data_0x88bf05 & 1)) goto label_0x441320;
    r2 = DYCallSDK(CACurrentMediaTime);
    if ((d8 + 0.45) <= d1) goto label_0x441320;
    g_data_0x890268 = (d8 + 0.45);

label_0x441320: ;

label_0x441328: ;
    return v0;
}

// [0x44132c..0x4414dc]
DYVal hook_or_fn_0x44132c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(arg0, @selector(containsString:), @"X 样式");
    if (!(r1 & 1)) goto label_0x441358;
    goto label_0x4414cc;

label_0x441358: ;
    r2 = DYMsg(arg0, @selector(containsString:), @"首页与评论");
    if (!(r2 & 1)) goto label_0x441374;
    goto label_0x4414cc;

label_0x441374: ;
    r3 = DYMsg(arg0, @selector(containsString:), @"播放页");
    if (!(r3 & 1)) goto label_0x441390;
    goto label_0x4414cc;

label_0x441390: ;
    r4 = DYMsg(arg0, @selector(containsString:), @"底栏");
    if (!(r4 & 1)) goto label_0x4413ac;
    goto label_0x4414cc;

label_0x4413ac: ;
    r5 = DYMsg(arg0, @selector(containsString:), @"动效");
    if (!(r5 & 1)) goto label_0x4413c8;
    goto label_0x4414cc;

label_0x4413c8: ;
    r6 = DYMsg(arg0, @selector(containsString:), @"主页与聊天");
    if (!(r6 & 1)) goto label_0x4413e4;
    goto label_0x4414cc;

label_0x4413e4: ;
    r7 = DYMsg(arg0, @selector(containsString:), @"快捷菜单");
    if (!(r7 & 1)) goto label_0x441400;
    goto label_0x4414cc;

label_0x441400: ;
    r8 = DYMsg(arg0, @selector(containsString:), @"下载");
    if (!(r8 & 1)) goto label_0x44141c;
    goto label_0x4414cc;

label_0x44141c: ;
    r9 = DYMsg(arg0, @selector(containsString:), @"隐私");
    if (!(r9 & 1)) goto label_0x441438;
    goto label_0x4414cc;

label_0x441438: ;
    r10 = DYMsg(arg0, @selector(containsString:), @"直播");
    if (!(r10 & 1)) goto label_0x441454;
    goto label_0x4414cc;

label_0x441454: ;
    r11 = DYMsg(arg0, @selector(containsString:), @"内容");
    if (!(r11 & 1)) goto label_0x441470;
    goto label_0x4414cc;

label_0x441470: ;
    r12 = DYMsg(arg0, @selector(containsString:), @"播放与评论");
    if (!(r12 & 1)) goto label_0x44148c;
    goto label_0x4414cc;

label_0x44148c: ;
    r13 = DYMsg(arg0, @selector(containsString:), @"顶栏");
    if (!(r13 & 1)) goto label_0x4414a8;
    goto label_0x4414cc;

label_0x4414a8: ;
    r14 = DYMsg(arg0, @selector(containsString:), @"主页、消息");
    return ((r14 != 0) ? DYVal(@"净化主页与消息顶栏" ) : DYVal(@"点击进入配置"));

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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIQuickPanelHomeVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = hook_or_fn_0x457224(0, @selector(viewDidLoad), r2);
    r6 = DYMsg(self, @selector(setDarkMode:), r5);
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r8 = DYMsg(self, @selector(setTabButtons:), r7);
    r9 = hook_or_fn_0x4c54c4(r7, @selector(viewDidLoad), r7);
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r11 = DYMsg(@[@"视觉与美化", @"工具与下载", @"净化与过滤"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r11) goto label_0x43e4b0;

label_0x43e3f4: ;

label_0x43e3f8: ;
    if ((*DYVal(v8)) == DYVal(NSArray0__struct)) goto label_0x43e410;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"视觉与美化", @"工具与下载", @"净化与过滤"]);

label_0x43e410: ;
    r13 = DYMsg(((r9 == 0) ? DYVal(NSArray0__struct ) : DYVal(r9)), @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xb0, 16);
    if (!r13) goto label_0x43e48c;

label_0x43e434: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x43e444;
    r14 = DYCallSDK(objc_enumerationMutation, ((r9 == 0) ? DYVal(NSArray0__struct ) : DYVal(r9)));

label_0x43e444: ;
    r15 = DYMsg(v8[0], @selector(header));
    r16 = DYMsg(r15, @selector(isEqualToString:), v8[0]);
    if (r16) goto label_0x43e484;
    if ((0 + 1) < r13) goto label_0x43e438;
    r17 = DYMsg(((r9 == 0) ? DYVal(NSArray0__struct ) : DYVal(r9)), @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xb0, 16);
    if (r17) goto label_0x43e434;
    goto label_0x43e48c;

label_0x43e484: ;
    r18 = DYMsg(r10, @selector(addObject:), v8[0]);
    if ((0 + 1) < r11) goto label_0x43e3f8;
    r19 = DYMsg(@[@"视觉与美化", @"工具与下载", @"净化与过滤"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r19) goto label_0x43e3f4;

label_0x43e4b0: ;
    r20 = DYMsg((0 + 1), @selector(setCoreSections:), (*DYVal(v8)));
    r21 = DYMsg((0 + 1), @selector(setActiveTab:), 0);
    r22 = DYMsg((0 + 1), @selector(buildUI));
    if (stack_chk_guard != v8) goto label_0x43e4e8;
    return;

label_0x43e4e8: ;

label_0x43e438: ;
label_0x43e48c: ;
    return;
}

// [0x43e4ec..0x43e548]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIQuickPanelHomeVC")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    r4 = DYMsg(self, @selector(reloadGrid));
    return;
}

// [0x43e548..0x43e5d4]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v2;
    double d0 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIQuickPanelHomeVC")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(self, @selector(lastLayoutSize));
    if (d0 <= 0.5) goto label_0x43e5bc;
    r5 = DYMsg(self, @selector(lastLayoutSize));
    if (d0 > 0.5) goto label_0x43e5cc;
    r6 = DYMsg(self, @selector(setLastLayoutSize:), v2);
    r7 = DYMsg(self, @selector(layoutTopChromeAndGrid));

label_0x43e5cc: ;
    return;

label_0x43e5bc: ;
    return;
}

// [0x43e5d4..0x43e628]
- (id)primaryInk {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(self, @selector(darkMode));
    if (!(r1 & 1)) goto label_0x43e5f8;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    goto label_0x43e620;

label_0x43e5f8: ;
    r3 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x43e620: ;
    return v0;
}

// [0x43e628..0x43e670]
- (id)secondaryInk {
    DYVal r1, r2;
    DYVal v0, v2, v3;
    r1 = DYMsg(self, @selector(darkMode));
    if (!(r1 & 1)) goto label_0x43e64c;
    goto label_0x43e65c;

label_0x43e64c: ;

label_0x43e65c: ;
    r2 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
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
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(self, @selector(primaryInk));
    r3 = DYMsg(self, @selector(secondaryInk));
    r4 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 22, 82, 28));
    r5 = DYMsg(r4, @selector(setText:), @"DYins");
    r6 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"DYins", v3);
    r7 = DYMsg(r4, @selector(setFont:), r6);
    r8 = DYMsg(r4, @selector(setTextColor:), r2);
    r9 = DYMsg(r4, @selector(setTag:), 101);
    r10 = DYMsg(r1, @selector(addSubview:), r4);
    r11 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(100, 25, 22, 22));
    r12 = DYMsg(r11, @selector(layer));
    r13 = DYMsg(r12, @selector(setCornerRadius:), 11);
    r14 = DYMsg(r11, @selector(setClipsToBounds:), 1);
    r15 = DYMsg(r11, @selector(setContentMode:), 2);
    r16 = DYMsg(self, @selector(darkMode));
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 2, v3);
    r18 = DYMsg(r11, @selector(setBackgroundColor:), r17);
    r19 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"person.crop.circle.fill");
    r20 = DYMsg(r11, @selector(setImage:), r19);
    r21 = DYMsg(r11, @selector(setTintColor:), r3);
    r22 = DYMsg(r1, @selector(addSubview:), r11);
    r23 = DYMsg(self, @selector(setMiniAvatarIV:), r11);
    r24 = DYCallSDK(NSSelectorFromString, @"sharedService", v30, r11);
    if (!DYCallSDK(NSClassFromString, @"AWEUserService")) goto label_0x43e8e8;
    r25 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWEUserService"), r24, r11);
    if (!(r25 & 1)) goto label_0x43e8e8;
    r26 = DYMsg(DYCallSDK(NSClassFromString, @"AWEUserService"), r24, r11);
    r27 = DYCallSDK(NSSelectorFromString, @"currentLoginUser", r24, r11);
    if (!r26) goto label_0x43e8e4;
    r28 = DYCallSDK(objc_opt_respondsToSelector, r26, r27, r11);
    if (!(r28 & 1)) goto label_0x43e874;
    r29 = DYMsg(r26, r27, r11);
    if (!r29) goto label_0x43e874;
    goto label_0x43e8ec;

label_0x43e874: ;
    r30 = DYCallSDK(NSSelectorFromString, @"serviceImp");
    r31 = DYCallSDK(objc_opt_respondsToSelector, r26, r30);
    if (!(r31 & 1)) goto label_0x43e8e4;
    r32 = DYMsg(r26, @selector(valueForKey:), @"serviceImp");
    if (!r32) goto label_0x43f2ac;
    r33 = DYCallSDK(objc_opt_respondsToSelector, r32, r27, @"serviceImp");
    if (!(r33 & 1)) goto label_0x43f2ac;
    r34 = DYMsg(r32, r27, @"serviceImp");
    if (!r34) goto label_0x43e8d8;

label_0x43e8d8: ;
    goto label_0x43f2b4;

label_0x43e8e8: ;

label_0x43e8ec: ;
    r35 = DYMsg(v0, @selector(valueForKey:), @"nickname");

label_0x43e908: ;
    r36 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(128, 25, 150, 22));
    r37 = DYMsg(objc_getClass("NSString"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r35, r37);
    if (!(r38 & 1)) goto label_0x43e954;
    r39 = DYMsg(r35, @selector(length));
    if (!r39) goto label_0x43e954;
    goto label_0x43e980;

label_0x43e954: ;
    r40 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"v%@");

label_0x43e980: ;
    r41 = DYMsg(r36, @selector(setText:), r40);
    if (!1) goto label_0x43e990;
    r42 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r40, v3);
    r43 = DYMsg(r36, @selector(setFont:), r42);
    r44 = DYMsg(r36, @selector(setTextColor:), r3);
    r45 = DYMsg(r36, @selector(setTag:), 102);
    r46 = DYMsg(r1, @selector(addSubview:), r36);
    r47 = DYMsg(objc_getClass("DAIJokerProfile"), @selector(activeTargetAvatarURLString));
    r48 = DYMsg(r47, @selector(length));
    if (!r48) goto label_0x43e9f8;
    goto label_0x43ec34;

label_0x43e9f8: ;
    if (!v0) goto label_0x43ec24;
    r49 = DYMsg(@[@"avatarThumb", @"avatarMedium"], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x288, 16);
    if (!r49) goto label_0x43ec24;

label_0x43ea38: ;

label_0x43ea3c: ;
    if ((*DYVal(v8)) == (*DYVal(r49))) goto label_0x43ea54;
    r50 = DYCallSDK(objc_enumerationMutation, @[@"avatarThumb", @"avatarMedium"]);

label_0x43ea54: ;
    r51 = DYMsg(v0, @selector(valueForKey:), v8[0]);
    r52 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x208, 16);
    if (!r52) goto label_0x43ebb8;

label_0x43eaa4: ;

label_0x43eaa8: ;
    if ((*DYVal(v8)) == (*&local_0xf0)) goto label_0x43eac0;
    r53 = DYCallSDK(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList"]);

label_0x43eac0: ;
    r54 = DYMsg(r51, @selector(valueForKey:), v8[0]);
    r55 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r56 = DYCallSDK(objc_opt_isKindOfClass, r54, r55, v8[0]);
    if (!(r56 & 1)) goto label_0x43eb74;
    r57 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x188, 16);
    if (!r57) goto label_0x43eb6c;

label_0x43eb14: ;

label_0x43eb18: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x43eb28;
    r58 = DYCallSDK(objc_enumerationMutation, r54);

label_0x43eb28: ;
    r59 = DYMsg(objc_getClass("NSString"), @selector(class));
    r60 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r59);
    if (!(r60 & 1)) goto label_0x43eb50;
    r61 = DYMsg(v8[0], @selector(hasPrefix:), @"http");
    if (r61) goto label_0x43eb7c;
    if ((0 + 1) < r57) goto label_0x43eb18;
    r62 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x188, 16);
    if (r62) goto label_0x43eb14;

label_0x43eb6c: ;
    goto label_0x43eb88;
    goto label_0x43eb94;
    if (!0) goto label_0x43ec2c;
    if ((0 + 1) < r52) goto label_0x43eaa8;
    r63 = DYMsg(@[@"originURLList", @"URLList", @"urlList"], @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x208, 16);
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
    r64 = DYCallSDK(objc_begin_catch, v0);
    r65 = DYCallSDK(objc_end_catch, r64);
    goto label_0x43ebbc;

label_0x43ec04: ;
    r66 = DYMsg(@[@"avatarThumb", @"avatarMedium"], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x288, 16);
    if (r66) goto label_0x43ea38;

label_0x43ec24: ;
    goto label_0x43ec30;

label_0x43ec30: ;
    r67 = DYMsg(0, @selector(length));
    if (!r67) goto label_0x43ece4;
    r68 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), 0);
    if (!r68) goto label_0x43ece0;
    *&local_0x288 = /* weak */ self;
    r69 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r70 = DYMsg(r69, @selector(dataTaskWithURL:completionHandler:), r68, &local_0x88);
    r71 = DYMsg(r70, @selector(resume));

label_0x43ece4: ;
    r72 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r73 = DYMsg(r72, @selector(setTag:), 103);
    r74 = DYMsg(r72, @selector(layer));
    r75 = DYMsg(r74, @selector(setCornerRadius:), 15);
    r76 = DYMsg(self, @selector(darkMode));
    r77 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 103, v3);
    r78 = DYMsg(r72, @selector(setBackgroundColor:), r77);
    r79 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 7, v3);
    r80 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"xmark", r79);
    r81 = DYMsg(r72, @selector(setImage:forState:), r80, 0);
    r82 = DYMsg(r72, @selector(setTintColor:), r2);
    r83 = DYMsg(r72, @selector(addTarget:action:forControlEvents:), self, @selector(handleCloseTap), 64);
    r84 = DYMsg(r1, @selector(addSubview:), r72);
    r85 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(init));
    r86 = DYMsg(self, @selector(darkMode));
    r87 = DYMsg(self, @selector(darkMode));
    r88 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r72, @selector(handleCloseTap));
    r89 = DYMsg(r85, @selector(setBackgroundColor:), r88);
    r90 = DYMsg(r88, @selector(setTextColor:), r88);
    r91 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14);
    r92 = DYMsg(r85, @selector(setFont:), r91);
    r93 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x180, &local_0x178, 1);
    r94 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"搜索功能分类…", r93);
    r95 = DYMsg(r85, @selector(setAttributedPlaceholder:), r94);
    r96 = DYMsg(r85, @selector(layer));
    r97 = DYMsg(r96, @selector(setCornerRadius:), 12);
    r98 = DYMsg(r85, @selector(setClearButtonMode:), 1);
    r99 = DYMsg(r85, @selector(setReturnKeyType:), 9);
    r100 = DYMsg(r85, @selector(setDelegate:), self);
    r101 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 32, 36));
    r102 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(10, 10, 15, 15));
    r103 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, r93);
    r104 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"magnifyingglass", r103);
    r105 = DYMsg(r102, @selector(setImage:), r104);
    r106 = DYMsg(r102, @selector(setTintColor:), r3);
    r107 = DYMsg(r101, @selector(addSubview:), r102);
    r108 = DYMsg(r85, @selector(setLeftView:), r101);
    r109 = DYMsg(r85, @selector(setLeftViewMode:), 3);
    r110 = DYMsg(r85, @selector(addTarget:action:forControlEvents:), self, @selector(reloadGrid), 0x20000);
    r111 = DYMsg(r1, @selector(addSubview:), r85);
    r112 = DYMsg(self, @selector(setSearchField:), r85);
    r113 = DYMsg(@[@"视觉美化", @"工具下载", @"净化过滤"], @selector(count));
    r114 = DYMsg(self, @selector(coreSections));
    r115 = DYMsg(r114, @selector(count));

label_0x43f02c: ;
    if (((r113 < r115) ? DYVal(r113 ) : DYVal(r115)) == 0) goto label_0x43f0f8;
    r116 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r117 = DYMsg(r116, @selector(setTag:), 0);
    r118 = DYMsg(@[@"视觉美化", @"工具下载", @"净化过滤"], @selector(objectAtIndexedSubscript:), 0);
    r119 = DYMsg(r116, @selector(setTitle:forState:), r118, 0);
    r120 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r118, 0);
    r121 = DYMsg(r116, @selector(titleLabel));
    r122 = DYMsg(r121, @selector(setFont:), r120);
    r123 = DYMsg(r116, @selector(setTitleColor:forState:), (((0 == 0) != 0) ? @selector(iconOnlyMode) : v9), 0);
    r124 = DYMsg(r116, @selector(addTarget:action:forControlEvents:), self, @selector(handleTabTap:), 64);
    r125 = DYMsg(r1, @selector(addSubview:), r116);
    r126 = DYMsg(self, @selector(tabButtons));
    r127 = DYMsg(r126, @selector(addObject:), r116);
    goto label_0x43f02c;
    r128 = DYMsg(objc_getClass("UIView"), @selector(new));
    r129 = DYMsg(r128, @selector(setTag:), 104);
    r130 = DYMsg(self, @selector(darkMode));
    r131 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 104, @selector(handleTabTap:));
    r132 = DYMsg(r128, @selector(setBackgroundColor:), r131);
    r133 = DYMsg(r1, @selector(addSubview:), r128);
    r134 = DYMsg(objc_getClass("UIView"), @selector(new));
    r135 = DYMsg(self, @selector(setTabUnderline:), r134);
    r136 = DYMsg(self, @selector(tabUnderline));
    r137 = DYMsg(r136, @selector(setBackgroundColor:), r2);
    r138 = DYMsg(self, @selector(tabUnderline));
    r139 = DYMsg(r138, @selector(layer));
    r140 = DYMsg(r139, @selector(setCornerRadius:), 1.25);
    r141 = DYMsg(self, @selector(tabUnderline));
    r142 = DYMsg(r1, @selector(addSubview:), r141);
    r143 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    r144 = DYMsg(self, @selector(setGridScroll:), r143);
    r145 = DYMsg(self, @selector(gridScroll));
    r146 = DYMsg(r145, @selector(setShowsVerticalScrollIndicator:), 0);
    r147 = DYMsg(self, @selector(gridScroll));
    r148 = DYMsg(r147, @selector(setAlwaysBounceVertical:), 1);
    r149 = DYMsg(self, @selector(gridScroll));
    r150 = DYMsg(r149, @selector(setKeyboardDismissMode:), 1);
    r151 = DYMsg(self, @selector(gridScroll));
    r152 = DYMsg(r1, @selector(addSubview:), r151);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x43f2c8;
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
    r153 = DYCallSDK(objc_begin_catch, v0);
    r154 = DYCallSDK(objc_end_catch, r153);
    goto label_0x43e8e8;

label_0x43f300: ;
    goto label_0x43f328;
    if (w1 != 1) goto label_0x43f328;
    r155 = DYCallSDK(objc_begin_catch, &local_0x288);
    r156 = DYCallSDK(objc_end_catch, r155);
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
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, v30);
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5, v30);
    if (d8 <= 100) goto label_0x43f3a8;
    return;

label_0x43f3a8: ;
    r7 = DYMsg(self, @selector(view));
    r8 = DYMsg(r7, @selector(viewWithTag:), 103);
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake((d8 + -48), 21, 30, 30));
    r10 = DYMsg(self, @selector(searchField));
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(18, 62, 30, 30));
    r12 = DYMsg(self, @selector(tabButtons));
    r13 = DYMsg(r12, @selector(count));

label_0x43f448: ;
    r14 = DYMsg(self, @selector(tabButtons));
    r15 = DYMsg(r14, @selector(count));
    if (0 >= r15) goto label_0x43f4b0;
    r16 = DYMsg(self, @selector(tabButtons));
    r17 = DYMsg(r16, @selector(objectAtIndexedSubscript:), 0);
    r18 = DYMsg(r17, @selector(setFrame:), CGRectMake(d0, 108, d2, d3));
    goto label_0x43f448;

label_0x43f4b0: ;
    r19 = DYMsg(self, @selector(view));
    r20 = DYMsg(r19, @selector(viewWithTag:), 104);
    r21 = DYMsg(r20, @selector(setFrame:), CGRectMake(18, 143.5, d2, 0.5));
    r22 = DYMsg(self, @selector(activeTab));
    r23 = DYMsg(self, @selector(tabUnderline));
    r24 = DYMsg(r23, @selector(setFrame:), CGRectMake((d11 * 0.55), 141.5, d2, 2.5));
    r25 = DYMsg(self, @selector(gridScroll));
    r26 = DYMsg(r25, @selector(setFrame:), CGRectMake(0.0, 156, d2, 2.5));
    r27 = DYMsg(self, @selector(reloadGrid));
    return;
}

// [0x43f5a4..0x43f7e4]
- (void)handleTabTap:(id)handleTabTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x20, local_0x68, local_0xa0;
    DYVal stack_chk_guard, v10, v2, v3, v30, v5, v6, v7, v8, v9;
    r1 = DYMsg(handleTabTap, @selector(tag));
    r2 = DYMsg(self, @selector(activeTab));
    if (((r1 >> 63) & 1)) goto label_0x43f7d0;
    if (r1 == r2) goto label_0x43f7d0;
    r3 = DYMsg(self, @selector(tabButtons));
    r4 = DYMsg(r3, @selector(count));
    if (r1 >= r4) goto label_0x43f7d0;
    r5 = DYMsg(self, @selector(setActiveTab:), r1);
    r6 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r7 = DYMsg(r6, @selector(impactOccurred));
    r8 = DYMsg(self, @selector(primaryInk));
    r9 = DYMsg(self, @selector(secondaryInk));
    r10 = DYMsg(self, @selector(view));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYCallSDK(CGRectGetWidth, r11, v30, 0);
    r13 = DYMsg(self, @selector(tabButtons));
    r14 = DYMsg(r13, @selector(count));
    r15 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x68, 0, v5, v6, v7, 0x5c0000);
    r16 = DYMsg(self, @selector(tabButtons));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r17) goto label_0x43f7bc;

label_0x43f734: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x43f744;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x43f744: ;
    r19 = DYMsg(v8[0], @selector(tag));
    r20 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r21 = DYMsg(v8[0], @selector(titleLabel));
    r22 = DYMsg(r21, @selector(setFont:), r20);
    r23 = DYMsg(v8[0], @selector(setTitleColor:forState:), ((r19 == r1) ? DYVal(v9 ) : DYVal(v10)), 0);
    if ((0 + 1) < r17) goto label_0x43f738;
    r24 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r24) goto label_0x43f734;
    r25 = DYMsg(self, @selector(reloadGrid));
    if (stack_chk_guard != objc_getClass("UIFont")) goto label_0x43f7e0;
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
    r1 = DYMsg(self, @selector(searchField));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(lowercaseString));
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYMsg(r5, @selector(length));
    if (!r7) goto label_0x43fa14;
    r8 = DYMsg(self, @selector(coreSections));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r9) goto label_0x43fae8;

label_0x43f8b4: ;

label_0x43f8b8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x43f8c8;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x43f8c8: ;
    r11 = DYMsg(v8[0], @selector(rows));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (!r12) goto label_0x43f9f0;

label_0x43f8fc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x43f90c;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x43f90c: ;
    r14 = DYMsg(objc_getClass("DISettingsPage"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r14);
    if (!(r15 & 1)) goto label_0x43f9d8;
    r16 = DYMsg(v8[0], @selector(title));
    r17 = DYMsg(r16, @selector(lowercaseString));
    r18 = DYMsg(r17, @selector(containsString:), r5);
    if (!(r18 & 1)) goto label_0x43f960;
    goto label_0x43f9cc;

label_0x43f960: ;
    r19 = DYMsg(v8[0], @selector(title));
    r20 = hook_or_fn_0x44132c(r19);
    r21 = DYMsg(r20, @selector(lowercaseString));
    r22 = DYMsg(r21, @selector(containsString:), r5);
    if (!(r22 & 1)) goto label_0x43f9d4;

label_0x43f9cc: ;
    r23 = DYMsg(r6, @selector(addObject:), v8[0]);
    if ((0 + 1) < r12) goto label_0x43f900;
    r24 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (r24) goto label_0x43f8fc;
    if (((*DYVal(v8)) + 1) < v8) goto label_0x43f8b8;
    r25 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r25) goto label_0x43f8b4;
    goto label_0x43fae8;

label_0x43fa14: ;
    r26 = DYMsg(r11, @selector(activeTab));
    if (((r26 >> 63) & 1)) goto label_0x43faec;
    r27 = DYMsg(r11, @selector(activeTab));
    r28 = DYMsg(r11, @selector(coreSections));
    r29 = DYMsg(r28, @selector(count));
    if (r27 >= r29) goto label_0x43faec;
    r30 = DYMsg(r11, @selector(coreSections));
    r31 = DYMsg(r11, @selector(activeTab));
    r32 = DYMsg(r30, @selector(objectAtIndexedSubscript:), r31);
    r33 = DYMsg(r32, @selector(rows));
    r34 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (!r34) goto label_0x43fae4;

label_0x43faa0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x43fab0;
    r35 = DYCallSDK(objc_enumerationMutation, r33);
    r36 = DYMsg(objc_getClass("DISettingsPage"), @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r36);
    if (!(r37 & 1)) goto label_0x43facc;
    r38 = DYMsg(r6, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r34) goto label_0x43faa4;
    r39 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (r39) goto label_0x43faa0;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x43fb08;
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
    r1 = DYMsg(self, @selector(gridScroll));
    r2 = DYMsg(r1, @selector(subviews));
    r3 = DYMsg(r2, @selector(copy));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x130, 16);
    if (!r4) goto label_0x43fba4;

label_0x43fb70: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x43fb80;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x43fb80: ;
    r6 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r4) goto label_0x43fb74;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x130, 16);
    if (r7) goto label_0x43fb70;
    r8 = DYMsg(self, @selector(gridScroll));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYCallSDK(CGRectGetWidth, r9, &local_0xb0, &local_0x130);
    if (d9 > 100) goto label_0x440b70;
    r11 = DYMsg(self, @selector(searchField));
    r12 = DYMsg(r11, @selector(text));
    r13 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r14 = DYMsg(r12, @selector(stringByTrimmingCharactersInSet:), r13);
    r15 = DYMsg(self, @selector(primaryInk));
    r16 = DYMsg(self, @selector(secondaryInk));
    r17 = DYMsg(self, @selector(darkMode));
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r13, &local_0x130);
    r19 = DYMsg(self, @selector(darkMode));
    if (!(r19 & 1)) goto label_0x43fca4;
    goto label_0x43fcb0;

label_0x43fca4: ;

label_0x43fcb0: ;
    r20 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r21 = DYMsg(self, @selector(darkMode));
    if (!(r21 & 1)) goto label_0x43fce0;
    goto label_0x43fcec;

label_0x43fce0: ;

label_0x43fcec: ;
    r22 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r23 = DYMsg(r14, @selector(length));
    if (!r23) goto label_0x44001c;
    r24 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r25 = DYMsg(((r14 == 0) ? DYVal(@"" ) : DYVal(r14)), @selector(stringByTrimmingCharactersInSet:), r24);
    r26 = DYMsg(r25, @selector(lowercaseString));
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x4404f4;
    r28 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r29 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r30 = hook_or_fn_0x4c54c4(r29, r24);
    r31 = hook_or_fn_0x4bf5ac(((r30 == 0) ? DYVal(NSArray0__struct ) : DYVal(r30)), @"", 0, r28);
    r32 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r33 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x210, 16);
    if (!r33) goto label_0x440008;

label_0x43fdf8: ;

label_0x43fe00: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x43fe10;
    r34 = DYCallSDK(objc_enumerationMutation, r29);

label_0x43fe10: ;
    r35 = DYMsg(v8[0], @selector(searchableText));
    r36 = DYMsg(r35, @selector(containsString:), r26);
    if (!r36) goto label_0x43fff0;
    r37 = DYMsg(v8[0], @selector(item));
    r38 = DYMsg(r37, @selector(title));
    r39 = DYMsg(v8[0], @selector(item));
    r40 = DYMsg(r39, @selector(detail));
    r41 = DYMsg(v8[0], @selector(categoryPath));
    r42 = DYMsg(v8[0], @selector(item));
    r43 = DYMsg(r42, @selector(identifier));
    r44 = DYMsg(v8[0], @selector(item));
    r45 = DYMsg(v8[0], @selector(targetPage));
    if (r45) goto label_0x43ff74;
    r46 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x43ff74: ;
    r47 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1e0, &local_0x1b0, 6);
    r48 = DYMsg(r32, @selector(addObject:), r47);
    if (r45) goto label_0x43ffac;
    r49 = DYMsg(r32, @selector(count));
    if (r49 > 39) goto label_0x440008;
    if ((0 + 1) < r42) goto label_0x43fe00;
    r50 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x210, 16);
    if (r50) goto label_0x43fdf8;
    goto label_0x4404f8;
    r51 = DYMsg(self, @selector(setSearchResults:), NSArray0__struct);
    r52 = DYMsg(self, @selector(visiblePages));
    r53 = DYMsg(r52, @selector(count));
    if (0 >= r53) goto label_0x4404a0;
    r54 = DYMsg(r52, @selector(objectAtIndexedSubscript:), 0);
    r55 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r56 = DYMsg(r55, @selector(setFrame:), CGRectMake(0.42, 0.5, 18, 92));
    r57 = DYMsg(r55, @selector(setTag:), 0);
    r58 = DYMsg(r55, @selector(setBackgroundColor:), r18);
    r59 = DYMsg(r55, @selector(layer));
    r60 = DYMsg(r59, @selector(setCornerRadius:), 20);
    r61 = DYMsg(r55, @selector(layer));
    r62 = DYMsg(r61, @selector(setCornerCurve:), r29);
    r63 = DYMsg(r55, @selector(layer));
    r64 = DYMsg(r63, @selector(setBorderWidth:), 20);
    r65 = DYMsg(r20, @selector(CGColor));
    r66 = DYMsg(r55, @selector(layer));
    r67 = DYMsg(r66, @selector(setBorderColor:), r65);
    r68 = DYMsg(r55, @selector(addTarget:action:forControlEvents:), self, r33, 64);
    r69 = DYMsg(r54, @selector(disabled));
    if (!r69) goto label_0x4401fc;
    r70 = DYMsg(r55, @selector(setAlpha:), 20);
    r71 = DYMsg(r55, @selector(setEnabled:), 0);
    r72 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(12, 12, 32, 92));
    r73 = DYMsg(r72, @selector(setBackgroundColor:), r22);
    r74 = DYMsg(r72, @selector(layer));
    r75 = DYMsg(r74, @selector(setCornerRadius:), 16);
    r76 = DYMsg(r72, @selector(setUserInteractionEnabled:), 0);
    r77 = DYMsg(r55, @selector(addSubview:), r72);
    r78 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(7, 7, 18, 18));
    r79 = DYMsg(r78, @selector(setContentMode:), 1);
    r80 = DYMsg(r54, @selector(icon));
    r81 = DYMsg(r80, @selector(hasPrefix:), @"sf:");
    if (!r81) goto label_0x4402ac;
    r82 = DYMsg(r80, @selector(length));
    if (r82 < 4) goto label_0x4402ac;
    r83 = DYMsg(r80, @selector(substringFromIndex:), 3);
    goto label_0x4402ec;

label_0x4402ac: ;
    if (g_data_0x890318 != -1) goto label_0x440488;

label_0x4402bc: ;
    r84 = DYMsg(g_data_0x890310, @selector(objectForKeyedSubscript:), r80);
    r85 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r86 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), ((r84 == 0) ? DYVal(@"square.grid.2x2.fill" ) : DYVal(r84)), r85);
    r87 = DYMsg(r78, @selector(setImage:), r86);
    r88 = DYMsg(r78, @selector(setTintColor:), r15);
    r89 = DYMsg(r72, @selector(addSubview:), r78);
    r90 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(13, d1, d2, 19));
    r91 = DYMsg(r54, @selector(title));
    r92 = DYMsg(r90, @selector(setText:), r91);
    r93 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r91, r85);
    r94 = DYMsg(r90, @selector(setFont:), r93);
    r95 = DYMsg(r90, @selector(setTextColor:), r15);
    r96 = DYMsg(r90, @selector(setUserInteractionEnabled:), 0);
    r97 = DYMsg(r55, @selector(addSubview:), r90);
    r98 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(13, d1, d2, 14));
    r99 = DYMsg(r54, @selector(title));
    r100 = hook_or_fn_0x44132c(r99, r90, r85);
    r101 = DYMsg(r98, @selector(setText:), r100);
    r102 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r100, r85);
    r103 = DYMsg(r98, @selector(setFont:), r102);
    r104 = DYMsg(r98, @selector(setTextColor:), r16);
    r105 = DYMsg(r98, @selector(setUserInteractionEnabled:), 0);
    r106 = DYMsg(r55, @selector(addSubview:), r98);
    r107 = DYMsg(self, @selector(gridScroll));
    r108 = DYMsg(r107, @selector(addSubview:), r55);
    r109 = DYMsg(r55, @selector(frame));
    r110 = DYCallSDK(CGRectGetMaxY, r109, r55, r85);
    goto label_0x4400d0;

label_0x440488: ;
    r111 = DYCallSDK(dispatch_once, 0x890318, __global_block_0x4414dc);
    goto label_0x4402bc;

label_0x4404a0: ;
    r112 = DYMsg(self, @selector(gridScroll));
    r113 = DYMsg(r112, @selector(bounds));
    r114 = DYCallSDK(CGRectGetHeight, r113);
    r115 = DYMsg(self, @selector(gridScroll));
    r116 = DYMsg(r115, @selector(setContentSize:), v2);
    goto label_0x440a94;

label_0x4404f4: ;
    r117 = DYMsg(r107, @selector(setSearchResults:), ((r78 == 0) ? DYVal(r78 ) : DYVal(r78)));
    r118 = DYMsg(r107, @selector(searchResults));
    r119 = DYMsg(r118, @selector(count));
    if (!r119) goto label_0x440a9c;

label_0x4405a4: ;
    r120 = DYMsg(r107, @selector(searchResults));
    r121 = DYMsg(r120, @selector(count));
    if (0 >= r121) goto label_0x440a4c;
    r122 = DYMsg(r107, @selector(searchResults));
    r123 = DYMsg(r122, @selector(objectAtIndexedSubscript:), 0);
    r124 = DYMsg(r123, @selector(objectForKeyedSubscript:), @"item");
    r125 = DYMsg(r123, @selector(objectForKeyedSubscript:), @"title");
    r126 = DYMsg(r123, @selector(objectForKeyedSubscript:), @"path");
    r127 = DYMsg(r123, @selector(objectForKeyedSubscript:), @"detail");
    r128 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, d1, d2, 58));
    r129 = DYMsg(r128, @selector(setTag:), 0);
    r130 = DYMsg(r128, @selector(setBackgroundColor:), r18);
    r131 = DYMsg(r128, @selector(layer));
    r132 = DYMsg(r131, @selector(setCornerRadius:), 16);
    r133 = DYMsg(r128, @selector(layer));
    r134 = DYMsg(r133, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r135 = DYMsg(r128, @selector(layer));
    r136 = DYMsg(r135, @selector(setBorderWidth:), 16);
    r137 = DYMsg(r20, @selector(CGColor));
    r138 = DYMsg(r128, @selector(layer));
    r139 = DYMsg(r138, @selector(setBorderColor:), r137);
    if (!r124) goto label_0x440748;
    r140 = DYMsg(r124, @selector(cellType));
    if (r140 != 6) goto label_0x440748;
    goto label_0x440764;
    r141 = DYMsg(1, @selector(length));
    r142 = DYMsg(r128, @selector(bounds));
    r143 = DYCallSDK(CGRectGetWidth, r142, r137);
    r144 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 10, d2, 20));
    r145 = DYMsg(r144, @selector(setText:), ((r125 == 0) ? DYVal(@"" ) : DYVal(r125)));
    r146 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r125 == 0) ? DYVal(@"" ) : DYVal(r125)), v3);
    r147 = DYMsg(r144, @selector(setFont:), r146);
    r148 = DYMsg(r144, @selector(setTextColor:), r15);
    r149 = DYMsg(r144, @selector(setLineBreakMode:), 4);
    r150 = DYMsg(r128, @selector(addSubview:), r144);
    r151 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 32, d2, 16));
    r152 = DYMsg(((r126 == 0) ? DYVal(@"" ) : DYVal(r126)), @selector(length));
    r153 = DYMsg(r151, @selector(setText:), ((r152 == 0) ? @"插件设置" : ((r126 == 0) ? DYVal(@"" ) : DYVal(r126))));
    r154 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r152 == 0) ? @"插件设置" : ((r126 == 0) ? DYVal(@"" ) : DYVal(r126))), v3);
    r155 = DYMsg(r151, @selector(setFont:), r154);
    r156 = DYMsg(r151, @selector(setTextColor:), r16);
    r157 = DYMsg(r151, @selector(setLineBreakMode:), 4);
    r158 = DYMsg(r128, @selector(addSubview:), r151);
    if (!0) goto label_0x4408cc;
    r159 = DYMsg(DYMsg(objc_getClass("UISwitch"), @selector(alloc)), @selector(init));
    r160 = DYMsg(r124, @selector(isSwitchOn));
    r161 = DYMsg(r159, @selector(setOn:), r160);
    r162 = DYMsg(r159, @selector(setTag:), 0);
    r163 = DYCallSDK(CGAffineTransformMakeScale, r162, 0);
    r164 = DYMsg(r159, @selector(setTransform:), &local_0x210);
    r165 = DYMsg(r128, @selector(bounds));
    r166 = DYCallSDK(CGRectGetWidth, r165, &local_0x210);
    r167 = DYMsg(r159, @selector(setCenter:), &local_0x210);
    r168 = DYMsg(r159, @selector(addTarget:action:forControlEvents:), self, @selector(handleSearchSwitchChanged:), 0x1000);
    goto label_0x4409d8;

label_0x4408cc: ;
    r169 = DYMsg(((r127 == 0) ? DYVal(@"" ) : DYVal(r127)), @selector(length));
    if (!r169) goto label_0x440950;
    r170 = DYMsg(r128, @selector(bounds));
    r171 = DYCallSDK(CGRectGetWidth, r170);
    r172 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d0 + -96), 21, 68, 18));
    r173 = DYMsg(r172, @selector(setText:), ((r127 == 0) ? DYVal(@"" ) : DYVal(r127)));
    r174 = DYMsg(r172, @selector(setTextAlignment:), 2);
    r175 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 2, v3);
    r176 = DYMsg(r172, @selector(setFont:), r175);
    r177 = DYMsg(r172, @selector(setTextColor:), r16);
    r178 = DYMsg(r172, @selector(setLineBreakMode:), 4);
    r179 = DYMsg(r128, @selector(addSubview:), r172);
    r180 = DYMsg(r128, @selector(bounds));
    r181 = DYCallSDK(CGRectGetWidth, r180, r172);
    r182 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((11.5 + -24), 23, 12, 14));
    r183 = DYMsg(r182, @selector(setContentMode:), 1);
    r184 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r185 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"chevron.right", r184);
    r186 = DYMsg(r182, @selector(setImage:), r185);
    r187 = DYMsg(r182, @selector(setTintColor:), r16);
    r188 = DYMsg(r128, @selector(addSubview:), r182);
    r189 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleSearchRowTap:));
    r190 = DYMsg(r128, @selector(addGestureRecognizer:), r189);
    r191 = DYMsg(self, @selector(gridScroll));
    r192 = DYMsg(r191, @selector(addSubview:), r128);
    goto label_0x4405a4;

label_0x440a4c: ;
    r193 = DYMsg(self, @selector(gridScroll));
    r194 = DYMsg(r193, @selector(bounds));
    r195 = DYCallSDK(CGRectGetHeight, r194);
    r196 = DYMsg(self, @selector(gridScroll));
    r197 = DYMsg(r196, @selector(setContentSize:), v2);

label_0x440a94: ;
    goto label_0x440b54;
    r198 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(18, 36, (d9 + -36), 22));
    r199 = DYMsg(r198, @selector(setText:), @"未找到匹配的具体功能项");
    r200 = DYMsg(r198, @selector(setTextAlignment:), 1);
    r201 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r202 = DYMsg(r198, @selector(setFont:), r201);
    r203 = DYMsg(r198, @selector(setTextColor:), r16);
    r204 = DYMsg(self, @selector(gridScroll));
    r205 = DYMsg(r204, @selector(addSubview:), r198);
    r206 = DYMsg(self, @selector(gridScroll));
    r207 = DYMsg(r206, @selector(bounds));
    r208 = DYCallSDK(CGRectGetHeight, r207, r198);
    r209 = DYMsg(self, @selector(gridScroll));
    r210 = DYMsg(r209, @selector(setContentSize:), r198);
    if (stack_chk_guard != UIFontWeightMedium) goto label_0x440b84;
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
    r1 = DYMsg(self, @selector(searchResults));
    r2 = DYMsg(r1, @selector(count));
    if (jumpToSearchEntryAtIndex >= r2) goto label_0x440cb4;
    r3 = DYMsg(self, @selector(searchResults));
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), jumpToSearchEntryAtIndex);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"page");
    r6 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"key");
    r7 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"item");
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(endEditing:), 1);
    r10 = DYMsg(objc_getClass("DISettingsPage"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r5, r10, 1);
    if (!(r11 & 1)) goto label_0x440cbc;
    r12 = DYMsg(self, @selector(navigationController));
    if (!r12) goto label_0x440cbc;
    r13 = hook_or_fn_0x4c535c(r5, r6, 1);
    if (!r13) goto label_0x440cf0;
    r14 = DYMsg(self, @selector(navigationController));
    r15 = DYMsg(r14, @selector(pushViewController:animated:), r13, 1);
    goto label_0x440cf0;

label_0x440cb4: ;
    return;

label_0x440cbc: ;
    if (!r7) goto label_0x440cf4;
    r16 = DYMsg(r7, @selector(cellTappedBlock));
    if (!r16) goto label_0x440cf4;
    r17 = DYMsg(r7, @selector(cellTappedBlock));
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
    r1 = DYMsg(handleSearchSwitchChanged, @selector(tag));
    if (((r1 >> 63) & 1)) goto label_0x440dd4;
    r2 = DYMsg(self, @selector(searchResults));
    r3 = DYMsg(r2, @selector(count));
    if (r1 >= r3) goto label_0x440dd4;
    r4 = DYMsg(self, @selector(searchResults));
    r5 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r1);
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"item");
    if (!r6) goto label_0x440dd0;
    r7 = DYMsg(r6, @selector(switchChangedBlock));
    if (!r7) goto label_0x440dd0;
    r8 = DYMsg(r6, @selector(switchChangedBlock));
    (r8[0x10])(r8, _cmd, @"item");
    return;
    r9 = DYMsg(r6, @selector(isSwitchOn));
    r10 = DYMsg(handleSearchSwitchChanged, @selector(setOn:), r9);

label_0x440dd4: ;
    return;

label_0x440dd0: ;
    return;
}

// [0x440de0..0x440e58]
- (void)handleSearchRowTap:(id)handleSearchRowTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(handleSearchRowTap, @selector(view));
    r2 = DYMsg(r1, @selector(tag));
    if (((r2 >> 63) & 1)) goto label_0x440e50;
    r3 = DYMsg(self, @selector(searchResults));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x440e50;
    r5 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r6 = DYMsg(r5, @selector(impactOccurred));
    DYMsg(self, @selector(jumpToSearchEntryAtIndex:), r2);
    return;

label_0x440e50: ;
    return;
}

// [0x440e58..0x440f44]
- (void)handleCardTap:(id)handleCardTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    r3 = DYMsg(self, @selector(visiblePages));
    r4 = DYMsg(handleCardTap, @selector(tag));
    if (((r4 >> 63) & 1)) goto label_0x440f38;
    r5 = DYMsg(r3, @selector(count));
    if (r4 >= r5) goto label_0x440f38;
    r6 = DYMsg(r3, @selector(objectAtIndexedSubscript:), r4);
    r7 = DYMsg(r6, @selector(disabled));
    if ((r7 & 1)) goto label_0x440f34;
    r8 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r9 = DYMsg(r8, @selector(impactOccurred));
    r10 = hook_or_fn_0x4c5404(r6, 0);
    if (!r10) goto label_0x440f30;
    r11 = DYMsg(self, @selector(navigationController));
    if (!r11) goto label_0x440f30;
    r12 = DYMsg(self, @selector(navigationController));
    r13 = DYMsg(r12, @selector(pushViewController:animated:), r10, 1);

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
    r2 = DYMsg(g_data_0x890258, @selector(setAllowKeyInput:), 1);
    r3 = DYMsg(g_data_0x890258, @selector(makeKeyWindow));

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
    r2 = DYMsg(g_data_0x890258, @selector(setAllowKeyInput:), 0);
    r3 = DYMsg(g_data_0x890258, @selector(windowScene));
    r4 = DYMsg(r3, @selector(windows));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x441030;

label_0x440fe0: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x440ff0;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    if ((*DYVal(v8))[0] == g_data_0x890258) goto label_0x441014;
    r7 = DYMsg((*DYVal(v8))[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x441014;
    r8 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if (!(r8 & 1)) goto label_0x44102c;
    if ((0 + 1) < r5) goto label_0x440fe4;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x440fe0;
    goto label_0x441030;
    r10 = DYMsg((*DYVal(v8))[0], @selector(makeKeyWindow));
    if (stack_chk_guard != g_data_0x890258) goto label_0x441048;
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
    r1 = DYMsg(textFieldShouldReturn, @selector(resignFirstResponder));
    return 1;
}

// [0x441064..0x4410b0]
- (void)handleCloseTap {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onRequestDismiss));
    if (!r1) goto label_0x4410a8;
    r2 = DYMsg(self, @selector(onRequestDismiss));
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


@end
