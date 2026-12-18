// ============================================================================
//  DISettingsViewController.mm
//  Subsystem : DI / Settings
//  Hierarchy : DISettingsViewController : UIViewController <UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate, UITextFieldDelegate>
//  Layout    : Binary Class @ 0x8895d0 | Instance Size: 200 bytes
//  Members   : 28 ivars, 32 properties, 98 methods, 2 helper/hook funcs
//  Pref Keys : DYInsAuthStatusEntry, DYInsAuthorDebugMenu, DYInsChatShareCardRadius, DYInsChatShareEmojiRadius, DYInsChatSparkManage, DYInsChatTimeSettings, DYInsCleanHideAuthorInfo, DYInsCleanHideBottomTabBar (+288 more)
//  Class Refs: DAITheme, DISettingsBlockLayoutView, DISettingsHeroCardView, DISettingsRowCell, NSArray, NSAttributedString, NSCharacterSet, NSDictionary (+23 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4b5274..0x4b5278] // GlobalBlock struct @ 0x74fd08
DYVal __global_block_invoke_0x4b5274(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
}

// [0x4b5278..0x4b52b0] // Refs: DISettingsViewController
DYVal hook_or_fn_0x4b5278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!(*DYVal(0x891058))) goto label_0x4b52a4;
    r1 = DYMsg(objc_getClass("DISettingsViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(0x891058)), r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4b52a4;
    r3 = DYMsg((*DYVal(0x891058)), @selector(reloadSettingsUI));

label_0x4b52a4: ;
    return (*DYVal(0x891058));
}

#pragma mark - @implementation DISettingsViewController

@implementation DISettingsViewController

// [0x4b52b0..0x4b537c]
- (id)initWithTitle:(id)title sections:(id)sections note:(id)note isRoot:(BOOL)isRoot {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsViewController")), @selector(initWithNibName:bundle:), 0, 0);
    if (!r1) goto label_0x4b5364;
    r2 = DYMsg(title, @selector(copy));
    ((DISettingsViewController *)(id)DYVal(r1))->_pageTitle = ((r2 == 0) ? DYVal(@"DYins" ) : DYVal(r2));
    ((DISettingsViewController *)(id)DYVal(r1))->_sections = ((sections == 0) ? DYVal(NSArray0__struct ) : DYVal(sections));
    r3 = DYMsg(note, @selector(copy));
    ((DISettingsViewController *)(id)DYVal(r1))->_pageNote = r3;
    ((DISettingsViewController *)(id)DYVal(r1))->_isRootPage = isRoot;
    r4 = DYMsg(r1, @selector(setHidesBottomBarWhenPushed:), 1);
    return r1;

label_0x4b5364: ;
    return (id)DYVal();
}

// [0x4b537c..0x4b574c]
- (void)applyThemeAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal v2, v3, v30;
    r1 = DYMsg(self, @selector(viewIfLoaded));
    r2 = hook_or_fn_0x457224(r1, v30);
    r3 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), ((r2 == 0) ? 1 : (1 + 1)));
    r4 = DYMsg(self, @selector(navigationController));
    if (!r4) goto label_0x4b542c;
    r5 = DYMsg(self, @selector(navigationController));
    r6 = DYMsg(r5, @selector(view));
    r7 = DYMsg(r6, @selector(tag));
    if ((r7 - 0x18000) != 0x511) goto label_0x4b542c;
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x4b5450;
    r9 = hook_or_fn_0x4b07bc(0xf4f4f6, 0, ((r2 == 0) ? 1 : (1 + 1)));

label_0x4b5450: ;
    r10 = DYMsg(self, @selector(view));
    r11 = DYMsg(r10, @selector(setBackgroundColor:), r9);
    r12 = DYMsg(self, @selector(topBarBlur));
    r13 = DYMsg(r12, @selector(setHidden:), 1);
    r14 = DYMsg(self, @selector(topBarHairline));
    r15 = DYMsg(r14, @selector(setHidden:), 1);
    r16 = DYMsg(self, @selector(topBarMist));
    if (!r16) goto label_0x4b5568;
    r17 = DYMsg(self, @selector(overrideUserInterfaceStyle));
    r18 = DYMsg(self, @selector(topBarMist));
    r19 = DYMsg(r18, @selector(setHidden:), 0);
    r20 = DYMsg(self, @selector(topBarMist));
    r21 = DYMsg(r20, @selector(setLightBackdrop:), (r17 != 2));
    r22 = DYMsg(self, @selector(topBarMist));
    r23 = DYMsg(r22, @selector(setHasWallpaper:), 0);
    r24 = DYMsg(self, @selector(topBarMist));
    r25 = DYMsg(r24, @selector(setIntensity:), 0);
    r26 = DYMsg(self, @selector(topBarMist));
    r27 = DYMsg(r26, @selector(refreshAppearance));

label_0x4b5568: ;
    if (!0) goto label_0x4b55b0;
    r28 = DYMsg(self, @selector(viewIfLoaded));
    r29 = hook_or_fn_0x457224(r28);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x4b55c0;

label_0x4b55b0: ;
    r31 = hook_or_fn_0x4be804();

label_0x4b55c0: ;
    r32 = DYMsg(self, @selector(backButton));
    r33 = DYMsg(r32, @selector(setBackgroundColor:), r31);
    if (!0) goto label_0x4b55e4;
    r34 = hook_or_fn_0x4b078c(r28, r31);
    r35 = DYMsg(self, @selector(backButton));
    r36 = DYMsg(r35, @selector(setTintColor:), r34);
    r37 = hook_or_fn_0x4b1798(r34, r34);
    r38 = DYMsg(r37, @selector(CGColor));
    r39 = DYMsg(self, @selector(backButton));
    r40 = DYMsg(r39, @selector(layer));
    r41 = DYMsg(r40, @selector(setBorderColor:), r38);
    r42 = hook_or_fn_0x4be804(r37, r38);
    r43 = DYMsg(self, @selector(searchCardView));
    r44 = DYMsg(r43, @selector(setBackgroundColor:), r42);
    r45 = hook_or_fn_0x4b1798(r42, r42);
    r46 = DYMsg(r45, @selector(CGColor));
    r47 = DYMsg(self, @selector(searchCardView));
    r48 = DYMsg(r47, @selector(layer));
    r49 = DYMsg(r48, @selector(setBorderColor:), r46);
    r50 = DYMsg(self, @selector(isRootPage));
    if (!r50) goto label_0x4b5744;
    r51 = hook_or_fn_0x4bf2ac(r50, r46);
    r52 = DYMsg(self, @selector(setPageTitle:), r51);
    r53 = DYMsg(self, @selector(navTitleLabel));
    r54 = DYMsg(r53, @selector(setText:), r51);
    r55 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · v%@");
    r56 = DYMsg(self, @selector(footerSigLabel));
    r57 = DYMsg(r56, @selector(setText:), r55);
    return;

label_0x4b5744: ;
    return;

label_0x4b542c: ;
label_0x4b55e4: ;
    return;
}

// [0x4b574c..0x4b5780]
- (void)handlePluginThemeDidChange {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(applyThemeAppearance));
    r2 = DYMsg(self, @selector(tableView));
    r3 = DYMsg(r2, @selector(reloadData));
    return;
}

// [0x4b5780..0x4b57cc]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsViewController")), @selector(dealloc));
    return;
}

// [0x4b57cc..0x4b5c18] // Keys: DYInsThemeDidChangeNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86;
    DYVal v2, v3, w1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsViewController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(applyThemeAppearance));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 1, v3);
    self->_tableView = r5;
    r6 = DYMsg(self->_tableView, @selector(setAutoresizingMask:), 18);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(self->_tableView, @selector(setBackgroundColor:), r7);
    r9 = DYMsg(self->_tableView, @selector(setSeparatorStyle:), 0);
    r10 = DYMsg(self->_tableView, @selector(setShowsVerticalScrollIndicator:), 0);
    r11 = DYMsg(self->_tableView, @selector(setKeyboardDismissMode:), 1);
    r12 = DYMsg(self->_tableView, @selector(setDataSource:), self);
    r13 = DYMsg(self->_tableView, @selector(setDelegate:), self);
    r14 = DYMsg(self->_tableView, @selector(setRowHeight:), self);
    r15 = hook_or_fn_0x038560(r14, 15, 0, 0);
    if (!r15) goto label_0x4b5890;
    r16 = DYMsg(self->_tableView, @selector(setSectionHeaderTopPadding:), 0);

label_0x4b5890: ;
    r17 = DYCallSDK(NSSelectorFromString, @"topEdgeEffect");
    r18 = DYCallSDK(objc_opt_respondsToSelector, self->_tableView, r17);
    if (!(r18 & 1)) goto label_0x4b58d8;
    r19 = DYMsg(self->_tableView, r17, v2);
    r20 = DYCallSDK(objc_opt_respondsToSelector, r19, @selector(setHidden:));
    if (!(r20 & 1)) goto label_0x4b58d4;
    r21 = DYMsg(r19, @selector(setHidden:), 1);

label_0x4b58d8: ;
    r22 = DYMsg(objc_getClass("DISettingsRowCell"), @selector(class));
    r23 = DYMsg(self->_tableView, @selector(registerClass:forCellReuseIdentifier:), r22, @"di_row");
    r24 = DYMsg(self, @selector(view));
    r25 = DYMsg(r24, @selector(addSubview:), self->_tableView);
    r26 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_topBarView = r26;
    r27 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r28 = DYMsg(self->_topBarView, @selector(setBackgroundColor:), r27);
    r29 = DYMsg(self->_topBarView, @selector(setClipsToBounds:), 0);
    r30 = DYMsg(self, @selector(view));
    r31 = DYMsg(r30, @selector(addSubview:), self->_topBarView);
    r32 = DYMsg(DYMsg(objc_getClass("TKKSFeatherMistView"), @selector(alloc)), @selector(initWithBottom:), 0);
    self->_topBarMist = r32;
    r33 = DYMsg(self->_topBarMist, @selector(setUserInteractionEnabled:), 0);
    r34 = DYMsg(self->_topBarView, @selector(addSubview:), self->_topBarMist);
    r35 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 10);
    r36 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r35);
    self->_topBarBlur = r36;
    r37 = DYMsg(self->_topBarBlur, @selector(setAlpha:), 0.0);
    r38 = DYMsg(self->_topBarBlur, @selector(setHidden:), 1);
    r39 = DYMsg(self->_topBarView, @selector(addSubview:), self->_topBarBlur);
    r40 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_topBarHairline = r40;
    r41 = hook_or_fn_0x4bea60(self->_topBarHairline, self->_topBarBlur, @"di_row");
    r42 = DYMsg(self->_topBarHairline, @selector(setBackgroundColor:), r41);
    r43 = DYMsg(self->_topBarHairline, @selector(setAlpha:), 0.0);
    r44 = DYMsg(self->_topBarHairline, @selector(setHidden:), 1);
    r45 = DYMsg(self->_topBarView, @selector(addSubview:), self->_topBarHairline);
    r46 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    self->_backButton = r46;
    r47 = hook_or_fn_0x4be804(self->_backButton, 0, @"di_row");
    r48 = DYMsg(self->_backButton, @selector(setBackgroundColor:), r47);
    r49 = DYMsg(self->_backButton, @selector(layer));
    r50 = DYMsg(r49, @selector(setCornerRadius:), 18);
    r51 = DYMsg(self->_backButton, @selector(layer));
    r52 = DYMsg(r51, @selector(setBorderWidth:), 0.5);
    r53 = hook_or_fn_0x4b1798(r51, r47, @"di_row");
    r54 = DYMsg(r53, @selector(CGColor));
    r55 = DYMsg(self->_backButton, @selector(layer));
    r56 = DYMsg(r55, @selector(setBorderColor:), r54);
    r57 = hook_or_fn_0x4b078c(r53, r54, @"di_row");
    r58 = DYMsg(self->_backButton, @selector(setTintColor:), r57);
    r59 = hook_or_fn_0x41bf20(@"arrow_back", r57, @"di_row");
    r60 = DYMsg(r59, @selector(imageWithRenderingMode:), 2);
    r61 = DYMsg(self->_backButton, @selector(setImage:forState:), r60, 0);
    r62 = DYMsg(self->_backButton, @selector(addTarget:action:forControlEvents:), self, @selector(handleBackTap), 64);
    r63 = DYMsg(self->_topBarView, @selector(addSubview:), self->_backButton);
    r64 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_navTitleLabel = r64;
    r65 = DYMsg(self, @selector(pageTitle));
    r66 = DYMsg(self->_navTitleLabel, @selector(setText:), r65);
    r67 = DYMsg(self->_navTitleLabel, @selector(setTextAlignment:), 1);
    r68 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleBackTap));
    r69 = DYMsg(self->_navTitleLabel, @selector(setFont:), r68);
    r70 = hook_or_fn_0x4b078c(r68, r68, @selector(handleBackTap));
    r71 = DYMsg(self->_navTitleLabel, @selector(setTextColor:), r70);
    r72 = DYMsg(self->_navTitleLabel, @selector(setAlpha:), 0.0);
    r73 = DYMsg(self->_topBarView, @selector(addSubview:), self->_navTitleLabel);
    r74 = DYMsg(self, @selector(buildTableHeaderAndFooter));
    r75 = DYMsg(self, @selector(isRootPage));
    if (!r75) goto label_0x4b5ba8;
    r76 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleSearchResultLongPress:));
    r77 = DYMsg(r76, @selector(setMinimumPressDuration:), self);
    r78 = DYMsg(self, @selector(tableView));
    r79 = DYMsg(r78, @selector(addGestureRecognizer:), r76);

label_0x4b5ba8: ;
    r80 = DYMsg(self, @selector(sections));
    r81 = hook_or_fn_0x4bef54(r80);
    r82 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r83 = DYMsg(r82, @selector(addObserver:selector:name:object:), self, @selector(handlePluginThemeDidChange), @"DYInsThemeDidChangeNotification", 0);
    return;
    if (w1 != 1) goto label_0x4b5c14;
    r84 = DYCallSDK(objc_begin_catch, r60, self, @selector(handlePluginThemeDidChange));
    r85 = DYCallSDK(objc_end_catch, r84, self, @selector(handlePluginThemeDidChange));
    goto label_0x4b58d8;

label_0x4b5c14: ;
    r86 = __Unwind_Resume();

label_0x4b58d4: ;
    return;
}

// [0x4b5c18..0x4b5e58] // Keys: DYInsWelcomeShown_v1
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x28, local_0x50;
    DYVal v10, v11, v29;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsViewController")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(highlightKey));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x4b5c8c;
    r4 = DYMsg(self, @selector(highlightKey));
    r5 = DYMsg(self, @selector(setHighlightKey:), 0);
    r6 = DYMsg(self, @selector(scrollToAndHighlightKey:), r4);
    r7 = DYMsg(self, @selector(isRootPage));
    if (!r7) goto label_0x4b5db4;
    if ((g_data_0x88bf4e & 1)) goto label_0x4b5db4;
    r8 = DYMsg(self, @selector(presentedViewController));
    if (!r8) goto label_0x4b5cc8;
    goto label_0x4b5db4;
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(boolForKey:), @"DYInsWelcomeShown_v1");
    if ((r10 & 1)) goto label_0x4b5db4;
    g_data_0x88bf4e = 1;
    *(v29 - 0x58) = /* weak */ self;
    r11 = hook_or_fn_0x4bf2ac(self, self, @"DYInsWelcomeShown_v1");
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"欢迎使用 %@");
    r13 = DYMsg(objc_getClass("DAITheme"), @selector(presentWelcomeSheetFromViewController:title:subtitle:clauses:checkboxText:countdownSeconds:confirmButtonTitle:cancelButtonTitle:onAccepted:onCancelled:), self, r12, @"极简 Ins 美学 · 永久完全免费", @[@"1. 永久免费：DYins 为兴趣开发的免费插件，不收任何费用；若花钱购买请立刻退款举报。", @"2. 开源致谢：部分实现思路参考并感谢 DYKiller、DYYY、DY778、DouyinHelperLite 等开源项目。", @"3. 免责声明：仅限个人学习与美学体验，严禁倒卖及违法违规用途，一切后果自负，与作者无关。"], @"我已阅读并知晓：DYins 完全免费，严禁倒卖与违规使用", 3, @"我知道了", @"暂不使用", v10, v11);
    r14 = DYMsg(self, @selector(isRootPage));
    if (!r14) goto label_0x4b5e3c;
    if ((g_data_0x88bf4f & 1)) goto label_0x4b5e3c;
    r15 = DYMsg(self, @selector(presentedViewController));
    if (!r15) goto label_0x4b5de4;
    goto label_0x4b5e3c;

label_0x4b5de4: ;
    r16 = hook_or_fn_0x3812a4();
    if ((r16 & 1)) goto label_0x4b5e3c;
    g_data_0x88bf4f = 1;
    *(v29 - 0x58) = /* weak */ self;
    r17 = DYCallSDK(dispatch_time, 0, 0x1ad27480);
    r18 = DYCallSDK(dispatch_after, r17, dispatch_main_q, &local_0x28);

label_0x4b5e3c: ;
    return;
    goto label_0x4b5e50;
    r19 = __Unwind_Resume((&local_0x50 + 0x20));

label_0x4b5c8c: ;
label_0x4b5cc8: ;
label_0x4b5db4: ;
label_0x4b5e50: ;
    return;
}

// [0x4b5e58..0x4b8064] // Keys: DYInsAuthorDebugMenu, DYInsChatShareCardRadius, DYInsChatShareEmojiRadius, DYInsChatSparkManage
- (id)computeVisibleItemsInSection:(id)computeVisibleItemsInSection {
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
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401;
    DYVal local_0x30, local_0x78, local_0xc0;
    DYVal stack_chk_guard, v0, v2, v8;
    r1 = DYMsg(computeVisibleItemsInSection, @selector(itemArray));
    r2 = DYMsg(self, @selector(isSearching));
    if (!r2) goto label_0x4b5ea8;
    goto label_0x4b8044;
    r3 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(isSectionExpanded:), computeVisibleItemsInSection);
    if (!r3) goto label_0x4b8040;
    r4 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(count));
    if (0 >= r4) goto label_0x4b802c;
    r5 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(identifier));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x4b6178;
    r8 = DYMsg(r5, @selector(identifier));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x4b6170;
    r10 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r11 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleDoubleTapLeft");
    if ((r11 & 1)) goto label_0x4b5f48;
    r12 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleDoubleTapRight");
    if (!r12) goto label_0x4b5f9c;

label_0x4b5f48: ;
    r13 = hook_or_fn_0x45e7d8();

label_0x4b5f4c: ;

label_0x4b5f50: ;
    if (!((v0 != 1) & 1)) goto label_0x4b617c;
    if (0) goto label_0x4b6188;

label_0x4b5f6c: ;
    r14 = DYMsg(((r1 == 0) ? DYVal(NSArray0__struct ) : DYVal(r1)), @selector(subarrayWithRange:), 0);
    r15 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), r14);
    goto label_0x4b6188;

label_0x4b5f9c: ;
    r16 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleDoubleTapTop");
    if ((r16 & 1)) goto label_0x4b5fc4;
    r17 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleDoubleTapBottom");
    if (!r17) goto label_0x4b5fd0;

label_0x4b5fc4: ;
    r18 = hook_or_fn_0x45e7d8();

label_0x4b5fc8: ;
    goto label_0x4b5f50;

label_0x4b5fd0: ;
    r19 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleFeedDateCustomFmt");
    if ((r19 & 1)) goto label_0x4b600c;
    r20 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleFeedDatePosition");
    if ((r20 & 1)) goto label_0x4b600c;
    r21 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleFeedShowIP");
    if (!r21) goto label_0x4b6024;

label_0x4b600c: ;

label_0x4b6018: ;
    r22 = DYMsg(v0, @selector(boolForKey:), v2);

label_0x4b601c: ;
    goto label_0x4b5f54;

label_0x4b6024: ;
    r23 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleFeedShowCity");
    if (!r23) goto label_0x4b605c;
    r24 = DYMsg(r14, @selector(boolForKey:), @"DYInsStyleFeedDateNextToFollow");
    if (!r24) goto label_0x4b7c4c;
    goto label_0x4b6018;

label_0x4b605c: ;
    r25 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleHomeTheme");
    if ((r25 & 1)) goto label_0x4b60ac;
    r26 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleHomeDefaultSound");
    if ((r26 & 1)) goto label_0x4b60ac;
    r27 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleHomeLogoText");
    if ((r27 & 1)) goto label_0x4b60ac;
    r28 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleHomeLogoChevron");
    if (!r28) goto label_0x4b60b4;

label_0x4b60ac: ;
    r29 = hook_or_fn_0x45c7b8();
    goto label_0x4b601c;

label_0x4b60b4: ;
    r30 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleTopBarAlwaysVisible");
    if ((r30 & 1)) goto label_0x4b60f0;
    r31 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleTopBarHidePlus");
    if ((r31 & 1)) goto label_0x4b60f0;
    r32 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleTopBarReelsTitle");
    if (!r32) goto label_0x4b60f8;

label_0x4b60f0: ;
    r33 = hook_or_fn_0x4590c8();
    goto label_0x4b601c;

label_0x4b60f8: ;
    r34 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStylePlaybackToggle");
    if ((r34 & 1)) goto label_0x4b6148;
    r35 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleFeedNoticeUnderAuthor");
    if ((r35 & 1)) goto label_0x4b6148;
    r36 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleRightBottomMusicMode");
    if ((r36 & 1)) goto label_0x4b6148;
    r37 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleRightStackSpacing");
    if (!r37) goto label_0x4b6150;

label_0x4b6148: ;
    r38 = hook_or_fn_0x4509b4();
    goto label_0x4b601c;

label_0x4b6150: ;
    r39 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleFeedNoticeSimplify");
    if (!r39) goto label_0x4b6194;
    r40 = hook_or_fn_0x4509b4(r39, @"DYInsStyleFeedNoticeSimplify");
    if (!(r40 & 1)) goto label_0x4b6334;

label_0x4b617c: ;
    if (!r15) goto label_0x4b6188;
    r41 = DYMsg(r15, @selector(addObject:), r5);
    goto label_0x4b5ec4;

label_0x4b6194: ;
    r42 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleProfileNoteBubble");
    if (!r42) goto label_0x4b61b0;
    r43 = hook_or_fn_0x45ee74(r42, @"DYInsStyleProfileNoteBubble");
    goto label_0x4b601c;

label_0x4b61b0: ;
    r44 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleProfileMoreMenuStyle");
    if (r44) goto label_0x4b6230;
    r45 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleProfileTabStyle");
    if ((r45 & 1)) goto label_0x4b6228;
    r46 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleProfileStatsCount");
    if ((r46 & 1)) goto label_0x4b6228;
    r47 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleProfileStatSlot0");
    if ((r47 & 1)) goto label_0x4b6228;
    r48 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleProfileStatSlot1");
    if ((r48 & 1)) goto label_0x4b6228;
    r49 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleProfileStatSlot2");
    if (!r49) goto label_0x4b6238;

label_0x4b6228: ;
    r50 = hook_or_fn_0x45ee74();
    if ((r50 & 1)) goto label_0x4b616c;

label_0x4b6230: ;
    r51 = hook_or_fn_0x45ee9c();
    goto label_0x4b601c;

label_0x4b6238: ;
    r52 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleProfileStatSlot3");
    if (!r52) goto label_0x4b626c;
    r53 = hook_or_fn_0x45ee74(r52, @"DYInsStyleProfileStatSlot3");
    if ((r53 & 1)) goto label_0x4b625c;
    r54 = hook_or_fn_0x45ee9c(r53, @"DYInsStyleProfileStatSlot3");
    if (!r54) goto label_0x4b7c4c;

label_0x4b625c: ;
    r55 = hook_or_fn_0x45ef2c();
    goto label_0x4b5f54;

label_0x4b626c: ;
    r56 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleActionGlass");
    if ((r56 & 1)) goto label_0x4b6334;
    r57 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleActionIconPreset");
    if ((r57 & 1)) goto label_0x4b6334;
    r58 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleCustomActionIcons");
    if ((r58 & 1)) goto label_0x4b6334;
    r59 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleActionOrder");
    if ((r59 & 1)) goto label_0x4b6334;
    r60 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleMusicDiscPos");
    if ((r60 & 1)) goto label_0x4b6334;
    r61 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleAvatarStoryRing");
    if ((r61 & 1)) goto label_0x4b6334;
    r62 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleCustomVerifiedIcon");
    if ((r62 & 1)) goto label_0x4b6334;
    r63 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleHideHandle");
    if ((r63 & 1)) goto label_0x4b6334;
    r64 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleLiveAdjust");
    if ((r64 & 1)) goto label_0x4b6334;
    r65 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleHideActionComment");
    if (!r65) goto label_0x4b633c;

label_0x4b6334: ;
    r66 = hook_or_fn_0x44d0c8();
    goto label_0x4b601c;

label_0x4b633c: ;
    r67 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTopBarGlassStyle");
    if (!r67) goto label_0x4b6360;
    r68 = hook_or_fn_0x45ecb0(r67, @"DYInsTopBarGlassStyle");
    if ((r68 & 1)) goto label_0x4b616c;
    r69 = hook_or_fn_0x45ecec(r68, @"DYInsTopBarGlassStyle");
    goto label_0x4b601c;

label_0x4b6360: ;
    r70 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinHomeRailGlassStyle");
    if ((r70 & 1)) goto label_0x4b63c4;
    r71 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinHomeRailIconStyle");
    if ((r71 & 1)) goto label_0x4b63c4;
    r72 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinHomeRailAutoCollapse");
    if ((r72 & 1)) goto label_0x4b63c4;
    r73 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinHomeRailVerticalOffset");
    if ((r73 & 1)) goto label_0x4b63c4;
    r74 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinHomeRailLiveAdjust");
    if (!r74) goto label_0x4b63d4;

label_0x4b63c4: ;
    goto label_0x4b6018;

label_0x4b63d4: ;
    r75 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinHomeRailIconLike");
    if ((r75 & 1)) goto label_0x4b644c;
    r76 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinHomeRailIconLikeActive");
    if ((r76 & 1)) goto label_0x4b644c;
    r77 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinHomeRailIconComment");
    if ((r77 & 1)) goto label_0x4b644c;
    r78 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinHomeRailIconFav");
    if ((r78 & 1)) goto label_0x4b644c;
    r79 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinHomeRailIconFavActive");
    if ((r79 & 1)) goto label_0x4b644c;
    r80 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinHomeRailIconShare");
    if (!r80) goto label_0x4b646c;
    r81 = DYMsg(r14, @selector(boolForKey:), @"DYInsDYskinHomeRailEnabled");
    if (!r81) goto label_0x4b7c4c;
    r82 = DYMsg(r14, @selector(integerForKey:), @"DYInsDYskinHomeRailIconStyle");
    goto label_0x4b5f50;

label_0x4b646c: ;
    r83 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinHomeRailAutoCollapseSec");
    if (!r83) goto label_0x4b6498;
    r84 = DYMsg(r14, @selector(boolForKey:), @"DYInsDYskinHomeRailEnabled");
    if (!r84) goto label_0x4b7c4c;
    goto label_0x4b6018;

label_0x4b6498: ;
    r85 = hook_or_fn_0x45b354();
    if ((r85 & 1)) goto label_0x4b64b0;
    r86 = hook_or_fn_0x45b3a4(r85);
    if ((r86 & 1)) goto label_0x4b64b0;
    r87 = hook_or_fn_0x45a55c(r86);
    if (!r87) goto label_0x4b64cc;

label_0x4b64b0: ;
    r88 = DYMsg(r14, @selector(boolForKey:), @"DYInsDockCustomIconsEnabled");
    goto label_0x4b64d4;

label_0x4b64cc: ;

label_0x4b64d4: ;
    r89 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockHideBadges");
    if ((r89 & 1)) goto label_0x4b5f54;
    r90 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockGlow");
    if ((r90 & 1)) goto label_0x4b5f54;
    r91 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDockCustomIconsEnabled");
    if ((r91 & 1)) goto label_0x4b5f54;
    r92 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDockIconSlotHome");
    if ((r92 & 1)) goto label_0x4b6d5c;
    r93 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDockIconSlotFriends");
    if ((r93 & 1)) goto label_0x4b6d5c;
    r94 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDockIconSlotMessages");
    if ((r94 & 1)) goto label_0x4b6d5c;
    r95 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDockIconSlotProfile");
    if (r95) goto label_0x4b6d5c;
    r96 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDockIconSlotPublish");
    if (!r96) goto label_0x4b6580;
    if (0) goto label_0x4b6924;
    goto label_0x4b7c4c;

label_0x4b6580: ;
    r97 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDockIconSlotSearch");
    if (!r97) goto label_0x4b65a8;
    if (!0) goto label_0x4b7c4c;
    r98 = hook_or_fn_0x45b3a4(r97, @"DYInsDockIconSlotSearch");
    if ((r98 & 1)) goto label_0x4b616c;
    goto label_0x4b6924;

label_0x4b65a8: ;
    r99 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDockIconSlotFab");
    if (!r99) goto label_0x4b65d0;
    if (!0) goto label_0x4b7c4c;
    r100 = hook_or_fn_0x45b354(r99, @"DYInsDockIconSlotFab");
    if ((r100 & 1)) goto label_0x4b616c;
    goto label_0x4b6924;

label_0x4b65d0: ;
    r101 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockIconPreset");
    if ((r101 & 1)) goto label_0x4b6670;
    r102 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockOrder");
    if ((r102 & 1)) goto label_0x4b6670;
    r103 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockScale");
    if ((r103 & 1)) goto label_0x4b6670;
    r104 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockLength");
    if ((r104 & 1)) goto label_0x4b6670;
    r105 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockHeight");
    if ((r105 & 1)) goto label_0x4b6670;
    r106 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockFabMode");
    if ((r106 & 1)) goto label_0x4b6670;
    r107 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockAutoCollapseSec");
    if ((r107 & 1)) goto label_0x4b6670;
    r108 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockShowTitles");
    if (!r108) goto label_0x4b6678;

label_0x4b6670: ;
    r109 = hook_or_fn_0x45b354();
    goto label_0x4b601c;

label_0x4b6678: ;
    r110 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockBlurPercent");
    if (!r110) goto label_0x4b6698;
    r111 = hook_or_fn_0x45b354(r110, @"DYInsDYskinDockBlurPercent");
    if (r111) goto label_0x4b6850;
    goto label_0x4b7c4c;

label_0x4b6698: ;
    r112 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockFabSide");
    if (!r112) goto label_0x4b66bc;
    r113 = hook_or_fn_0x45b354(r112, @"DYInsDYskinDockFabSide");
    if (!r113) goto label_0x4b7c4c;
    r114 = DYMsg(r14, @selector(integerForKey:), @"DYInsDYskinDockFabMode");
    goto label_0x4b69c8;

label_0x4b66bc: ;
    r115 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockFabAction");
    if (!r115) goto label_0x4b66e0;
    r116 = hook_or_fn_0x45b354(r115, @"DYInsDYskinDockFabAction");
    if (!r116) goto label_0x4b7c4c;
    r117 = DYMsg(r14, @selector(integerForKey:), @"DYInsDYskinDockFabMode");
    goto label_0x4b5f4c;

label_0x4b66e0: ;
    r118 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockCollapseSide");
    if ((r118 & 1)) goto label_0x4b6708;
    r119 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockCollapseIcon");
    if (!r119) goto label_0x4b672c;

label_0x4b6708: ;
    r120 = hook_or_fn_0x45b354();
    if (!r120) goto label_0x4b7c4c;
    r121 = DYMsg(r14, @selector(integerForKey:), @"DYInsDYskinDockAutoCollapseSec");
    goto label_0x4b5f54;

label_0x4b672c: ;
    r122 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockTitleHome");
    if ((r122 & 1)) goto label_0x4b677c;
    r123 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockTitleFriends");
    if ((r123 & 1)) goto label_0x4b677c;
    r124 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockTitleMessage");
    if ((r124 & 1)) goto label_0x4b677c;
    r125 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinDockTitleMe");
    if (!r125) goto label_0x4b6794;

label_0x4b677c: ;
    r126 = hook_or_fn_0x45b354();
    if (!r126) goto label_0x4b7c4c;
    goto label_0x4b6018;

label_0x4b6794: ;
    r127 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTabBarOrder");
    if ((r127 & 1)) goto label_0x4b67e4;
    r128 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleTabBarScrollShrink");
    if ((r128 & 1)) goto label_0x4b67e4;
    r129 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTabBarIdleShrinkSec");
    if ((r129 & 1)) goto label_0x4b67e4;
    r130 = DYMsg(r8, @selector(isEqualToString:), @"DYInsStyleTabBarHaptic");
    if (!r130) goto label_0x4b67ec;

label_0x4b67e4: ;
    r131 = hook_or_fn_0x45b3a4();
    goto label_0x4b601c;

label_0x4b67ec: ;
    r132 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTabBarIdleShrinkPos");
    if ((r132 & 1)) goto label_0x4b6828;
    r133 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTabBarIdleShrinkMode");
    if ((r133 & 1)) goto label_0x4b6828;
    r134 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTabBarIdleShrinkSize");
    if (!r134) goto label_0x4b683c;

label_0x4b6828: ;
    r135 = hook_or_fn_0x45b3a4();
    if (!r135) goto label_0x4b7c4c;
    r136 = hook_or_fn_0x45c628(r135);
    goto label_0x4b69cc;

label_0x4b683c: ;
    r137 = DYMsg(r8, @selector(isEqualToString:), @"DYInsFauxGlassStyle");
    if (!r137) goto label_0x4b6858;

label_0x4b6850: ;
    r138 = hook_or_fn_0x45a5f0();
    goto label_0x4b7730;

label_0x4b6858: ;
    r139 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTabBarBlurPercent");
    if (!r139) goto label_0x4b6884;
    r140 = hook_or_fn_0x45a5f0(r139, @"DYInsTabBarBlurPercent");
    if (!r140) goto label_0x4b616c;
    r141 = hook_or_fn_0x45b3a4(r140, @"DYInsTabBarBlurPercent");
    if (!r141) goto label_0x4b7c4c;
    r142 = hook_or_fn_0x45c78c(r141, @"DYInsTabBarBlurPercent");
    goto label_0x4b601c;

label_0x4b6884: ;
    r143 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDuoDockIconStyle");
    if ((r143 & 1)) goto label_0x4b6924;
    r144 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDuoDockOrder");
    if ((r144 & 1)) goto label_0x4b6924;
    r145 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDuoDockSide");
    if ((r145 & 1)) goto label_0x4b6924;
    r146 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDuoDockAutoCollapse");
    if ((r146 & 1)) goto label_0x4b6924;
    r147 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDuoDockLiveAdjust");
    if ((r147 & 1)) goto label_0x4b6924;
    r148 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDuoExtraBtnAction");
    if ((r148 & 1)) goto label_0x4b6924;
    r149 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDuoExtraSearchBtn");
    if ((r149 & 1)) goto label_0x4b6924;
    r150 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDuoHideControlsMaster");
    if (!r150) goto label_0x4b692c;

label_0x4b6924: ;
    r151 = hook_or_fn_0x45a55c();
    goto label_0x4b601c;

label_0x4b692c: ;
    r152 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleHideDockHome");
    if ((r152 & 1)) goto label_0x4b6990;
    r153 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleHideDockFriends");
    if ((r153 & 1)) goto label_0x4b6990;
    r154 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleHideDockPublish");
    if ((r154 & 1)) goto label_0x4b6990;
    r155 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleHideDockMessage");
    if ((r155 & 1)) goto label_0x4b6990;
    r156 = DYMsg(r8, @selector(isEqualToString:), @"DYInsXStyleHideDockMe");
    if (!r156) goto label_0x4b69a8;

label_0x4b6990: ;
    r157 = hook_or_fn_0x45a55c();
    if (!r157) goto label_0x4b7c4c;
    goto label_0x4b6018;

label_0x4b69a8: ;
    r158 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDuoExtraBtnPosition");
    if (!r158) goto label_0x4b69d4;
    r159 = hook_or_fn_0x45a55c(r158, @"DYInsDuoExtraBtnPosition");
    if (!r159) goto label_0x4b7c4c;
    r160 = hook_or_fn_0x45bfb4(r159, @"DYInsDuoExtraBtnPosition");

label_0x4b69c8: ;

label_0x4b69cc: ;
    goto label_0x4b5f54;

label_0x4b69d4: ;
    r161 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentGlassTheme");
    if (!r161) goto label_0x4b69f4;
    goto label_0x4b6b44;

label_0x4b69f4: ;
    r162 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentGlassAlpha");
    if (!r162) goto label_0x4b6a1c;
    r163 = DKPrefBool(@"DYInsCommentGlass", @"DYInsCommentGlassAlpha");
    if (!r163) goto label_0x4b7c4c;
    goto label_0x4b6b44;

label_0x4b6a1c: ;
    r164 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentCornerRadius");
    if (!r164) goto label_0x4b6a40;
    r165 = DKPrefBool(@"DYInsCommentGlass", @"DYInsCommentCornerRadius");
    if ((r165 & 1)) goto label_0x4b616c;
    r166 = hook_or_fn_0x45cbb0(r165, @"DYInsCommentCornerRadius");
    goto label_0x4b601c;

label_0x4b6a40: ;
    r167 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentWallpaperBlur");
    if (!r167) goto label_0x4b6a74;
    r168 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    goto label_0x4b7800;

label_0x4b6a74: ;
    r169 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentSortMenuStyle");
    if (!r169) goto label_0x4b6a94;
    goto label_0x4b6b44;

label_0x4b6a94: ;
    r170 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentSortFrostBlur");
    if ((r170 & 1)) goto label_0x4b6abc;
    r171 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentSortFrostTone");
    if (!r171) goto label_0x4b6adc;

label_0x4b6abc: ;
    r172 = DKPrefBool(@"DYInsCommentSortEnabled");
    if (!r172) goto label_0x4b7c4c;
    r173 = hook_or_fn_0x02c590(@"DYInsCommentSortMenuStyle");
    goto label_0x4b7a5c;

label_0x4b6adc: ;
    r174 = DYMsg(r8, @selector(isEqualToString:), @"DYInsProgressAlwaysVisible");
    if ((r174 & 1)) goto label_0x4b6b18;
    r175 = DYMsg(r8, @selector(isEqualToString:), @"DYInsProgressPlayedOnly");
    if ((r175 & 1)) goto label_0x4b6b18;
    r176 = DYMsg(r8, @selector(isEqualToString:), @"DYInsProgressTimeStyle");
    if (!r176) goto label_0x4b6b28;

label_0x4b6b18: ;
    r177 = hook_or_fn_0x02c5e4(@"DYInsProgressHide");
    goto label_0x4b7a5c;

label_0x4b6b28: ;
    r178 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDanmakuColorMode");
    if (!r178) goto label_0x4b6b4c;

label_0x4b6b44: ;
    r179 = DKPrefBool();
    goto label_0x4b601c;

label_0x4b6b4c: ;
    r180 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDanmakuFixedColor");
    if ((r180 & 1)) goto label_0x4b6b74;
    r181 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDanmakuHexColor");
    if (!r181) goto label_0x4b6b8c;
    r182 = DKPrefBool(@"DYInsEnableDanmakuColor", @"DYInsDanmakuHexColor");
    if (!r182) goto label_0x4b7c4c;
    goto label_0x4b7a58;

label_0x4b6b8c: ;
    r183 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDanmakuGradientColors");
    if (!r183) goto label_0x4b6bc0;
    r184 = DKPrefBool(@"DYInsEnableDanmakuColor", @"DYInsDanmakuGradientColors");
    if (!r184) goto label_0x4b7c4c;
    r185 = DYMsg(r14, @selector(integerForKey:), @"DYInsDanmakuColorMode");
    goto label_0x4b5f50;

label_0x4b6bc0: ;
    r186 = DYMsg(r8, @selector(isEqualToString:), @"DYInsEnhancedMoreStyle");
    if ((r186 & 1)) goto label_0x4b6c38;
    r187 = DYMsg(r8, @selector(isEqualToString:), @"DYInsEnhancedMoreCustomIcon");
    if ((r187 & 1)) goto label_0x4b6c38;
    r188 = DYMsg(r8, @selector(isEqualToString:), @"DYInsEnhancedMoreBtnScale");
    if ((r188 & 1)) goto label_0x4b6c38;
    r189 = DYMsg(r8, @selector(isEqualToString:), @"DYInsEnhancedMoreBtnAlpha");
    if ((r189 & 1)) goto label_0x4b6c38;
    r190 = DYMsg(r8, @selector(isEqualToString:), @"DYInsEnhancedMoreResetPos");
    if ((r190 & 1)) goto label_0x4b6c38;
    r191 = DYMsg(r8, @selector(isEqualToString:), @"DYInsEnhancedMoreCustomize");
    if (!r191) goto label_0x4b6c40;

label_0x4b6c38: ;
    r192 = hook_or_fn_0x3bdcf8();
    goto label_0x4b601c;

label_0x4b6c40: ;
    r193 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCleanHideRightBar");
    if ((r193 & 1)) goto label_0x4b6d30;
    r194 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCleanHideAuthorInfo");
    if ((r194 & 1)) goto label_0x4b6d30;
    r195 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCleanHideTopBar");
    if ((r195 & 1)) goto label_0x4b6d30;
    r196 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCleanHideBottomTabBar");
    if ((r196 & 1)) goto label_0x4b6d30;
    r197 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCleanHideProgress");
    if ((r197 & 1)) goto label_0x4b6d30;
    r198 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCleanHideDanmaku");
    if ((r198 & 1)) goto label_0x4b6d30;
    r199 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveCleanTopProfile");
    if ((r199 & 1)) goto label_0x4b6d30;
    r200 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveCleanRankRow");
    if ((r200 & 1)) goto label_0x4b6d30;
    r201 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveCleanLotteryRow");
    if ((r201 & 1)) goto label_0x4b6d30;
    r202 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveCleanComments");
    if ((r202 & 1)) goto label_0x4b6d30;
    r203 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveCleanGiftTray");
    if ((r203 & 1)) goto label_0x4b6d30;
    r204 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveCleanBottomBar");
    if (!r204) goto label_0x4b6d68;

label_0x4b6d30: ;
    r205 = hook_or_fn_0x3bdcf8();
    if (!r205) goto label_0x4b7c4c;
    r206 = hook_or_fn_0x3c0e68(r205);
    r207 = DYMsg(r206, @selector(containsObject:), @"clean_screen");

label_0x4b6d5c: ;
    goto label_0x4b5f54;

label_0x4b6d68: ;
    r208 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTopDropMenuGlassMode");
    if ((r208 & 1)) goto label_0x4b6de0;
    r209 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTopDropMenuLayoutStyle");
    if ((r209 & 1)) goto label_0x4b6de0;
    r210 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTopDropMenuCustomize");
    if ((r210 & 1)) goto label_0x4b6de0;
    r211 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTopDropMenuRowSpacing");
    if ((r211 & 1)) goto label_0x4b6de0;
    r212 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTopDropMenuAnimStyle");
    if ((r212 & 1)) goto label_0x4b6de0;
    r213 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTopDropMenuDimBackground");
    if (!r213) goto label_0x4b6de8;

label_0x4b6de0: ;
    r214 = hook_or_fn_0x4727b0();
    goto label_0x4b601c;

label_0x4b6de8: ;
    r215 = DYMsg(r8, @selector(isEqualToString:), @"DYInsVideoFullscreenCommentScale");
    if (!r215) goto label_0x4b6e1c;
    r216 = DKPrefBool(@"DYInsVideoFullscreen", @"DYInsVideoFullscreenCommentScale");
    if ((r216 & 1)) goto label_0x4b616c;
    goto label_0x4b6018;

label_0x4b6e1c: ;
    r217 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCustomParseURL");
    if (!r217) goto label_0x4b6e40;
    goto label_0x4b6018;

label_0x4b6e40: ;
    r218 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_SavedAudioList");
    if (!r218) goto label_0x4b6e64;
    goto label_0x4b6018;

label_0x4b6e64: ;
    r219 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_VoicePackManage");
    if (!r219) goto label_0x4b6e9c;
    r220 = DYMsg(r14, @selector(boolForKey:), @"DYInsPro_VoicePackEnabled");
    if ((r220 & 1)) goto label_0x4b616c;
    goto label_0x4b6018;

label_0x4b6e9c: ;
    r221 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_VoicePackOneShot");
    if (!r221) goto label_0x4b6ec0;
    goto label_0x4b6018;

label_0x4b6ec0: ;
    r222 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_VoiceChangerPreset");
    if ((r222 & 1)) goto label_0x4b6efc;
    r223 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_VoiceChangerPitch");
    if ((r223 & 1)) goto label_0x4b6efc;
    r224 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_VoiceChangerRate");
    if (!r224) goto label_0x4b6f0c;

label_0x4b6efc: ;
    goto label_0x4b6018;

label_0x4b6f0c: ;
    r225 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_LiveRecordQuality");
    if (!r225) goto label_0x4b6f30;
    goto label_0x4b6018;

label_0x4b6f30: ;
    r226 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_SparkMyUID");
    if ((r226 & 1)) goto label_0x4b6fe4;
    r227 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_SparkTargets");
    if ((r227 & 1)) goto label_0x4b6fe4;
    r228 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_SparkMessage");
    if ((r228 & 1)) goto label_0x4b6fe4;
    r229 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_SparkProgress");
    if ((r229 & 1)) goto label_0x4b6fe4;
    r230 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_SparkTimeWindow");
    if ((r230 & 1)) goto label_0x4b6fe4;
    r231 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_AutoSparkAutoCheckOnLaunch");
    if ((r231 & 1)) goto label_0x4b6fe4;
    r232 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_AutoSparkHideAllToast");
    if ((r232 & 1)) goto label_0x4b6fe4;
    r233 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_AutoSparkShowToast");
    if ((r233 & 1)) goto label_0x4b6fe4;
    r234 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_AutoSparkShowAllDone");
    if (!r234) goto label_0x4b6ff4;

label_0x4b6fe4: ;
    goto label_0x4b6018;

label_0x4b6ff4: ;
    r235 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_RecallShowToast");
    if ((r235 & 1)) goto label_0x4b701c;
    r236 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_RecallArchive");
    if (!r236) goto label_0x4b702c;

label_0x4b701c: ;
    goto label_0x4b6018;

label_0x4b702c: ;
    r237 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_SpecialFollowInterval");
    if ((r237 & 1)) goto label_0x4b707c;
    r238 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_SpecialFollowAlerts");
    if ((r238 & 1)) goto label_0x4b707c;
    r239 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_SpecialFollowManage");
    if ((r239 & 1)) goto label_0x4b707c;
    r240 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_SpecialFollowEvents");
    if (!r240) goto label_0x4b708c;

label_0x4b707c: ;
    goto label_0x4b6018;

label_0x4b708c: ;
    r241 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLocalProfileStatsManage");
    if (!r241) goto label_0x4b70b0;
    goto label_0x4b6018;

label_0x4b70b0: ;
    r242 = DYMsg(r8, @selector(isEqualToString:), @"DYInsListBatchClearManage");
    if (!r242) goto label_0x4b70d4;
    goto label_0x4b6018;

label_0x4b70d4: ;
    r243 = DYMsg(r8, @selector(isEqualToString:), @"DYInsToastCenterManage");
    if (!r243) goto label_0x4b7128;
    r244 = DYMsg(r14, @selector(objectForKey:), @"DYInsToastCenterEnabled");
    if (!r244) goto label_0x4b616c;
    r245 = DYMsg(r14, @selector(boolForKey:), @"DYInsToastCenterEnabled");
    if ((r245 & 1)) goto label_0x4b616c;
    goto label_0x4b7c4c;

label_0x4b7128: ;
    r246 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveMysteryRevealSettings");
    if (!r246) goto label_0x4b714c;
    goto label_0x4b6018;

label_0x4b714c: ;
    r247 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveIdentityManage");
    if (!r247) goto label_0x4b7170;
    goto label_0x4b6018;

label_0x4b7170: ;
    r248 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveAnalysisSettings");
    if (!r248) goto label_0x4b7194;
    goto label_0x4b6018;

label_0x4b7194: ;
    r249 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveTimedDanmakuManage");
    if (!r249) goto label_0x4b71b8;
    goto label_0x4b6018;

label_0x4b71b8: ;
    r250 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_LiveAutoLikeTarget");
    if ((r250 & 1)) goto label_0x4b71e0;
    r251 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_LiveAutoLikeInterval");
    if (!r251) goto label_0x4b71f0;

label_0x4b71e0: ;
    goto label_0x4b6018;

label_0x4b71f0: ;
    r252 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_LiveLuckyAutoJoin");
    if ((r252 & 1)) goto label_0x4b7254;
    r253 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_LiveLuckyLeadSec");
    if ((r253 & 1)) goto label_0x4b7254;
    r254 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_LiveLuckySkipFans");
    if ((r254 & 1)) goto label_0x4b7254;
    r255 = DYMsg(r8, @selector(isEqualToString:), @"DYInsProLiveLuckyAutoDismiss");
    if ((r255 & 1)) goto label_0x4b7254;
    r256 = DYMsg(r8, @selector(isEqualToString:), @"DYInsPro_LiveLuckyHistory");
    if (!r256) goto label_0x4b7264;

label_0x4b7254: ;
    goto label_0x4b6018;

label_0x4b7264: ;
    r257 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveSuperLuckyAutoDismiss");
    if ((r257 & 1)) goto label_0x4b728c;
    r258 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveSuperLuckyManage");
    if (!r258) goto label_0x4b729c;

label_0x4b728c: ;
    goto label_0x4b6018;

label_0x4b729c: ;
    r259 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveRedEnvelopeAutoDismiss");
    if ((r259 & 1)) goto label_0x4b72c4;
    r260 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveRedEnvelopeManage");
    if (!r260) goto label_0x4b72d4;

label_0x4b72c4: ;
    goto label_0x4b6018;

label_0x4b72d4: ;
    r261 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveLampManage");
    if (!r261) goto label_0x4b72f8;
    goto label_0x4b6018;

label_0x4b72f8: ;
    r262 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveFansCheckinManage");
    if (!r262) goto label_0x4b731c;
    goto label_0x4b6018;

label_0x4b731c: ;
    r263 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveAutoPointsManage");
    if (!r263) goto label_0x4b7340;
    goto label_0x4b6018;

label_0x4b7340: ;
    r264 = DYMsg(r8, @selector(isEqualToString:), @"DYInsLiveInRoomDurationAttachMode");
    if (!r264) goto label_0x4b7364;
    goto label_0x4b6018;

label_0x4b7364: ;
    r265 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_LiveGiftDiamond");
    if ((r265 & 1)) goto label_0x4b73c8;
    r266 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_LiveGiftWealthEnabled");
    if ((r266 & 1)) goto label_0x4b73c8;
    r267 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_LiveGiftSyncRank");
    if ((r267 & 1)) goto label_0x4b73c8;
    r268 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_LiveGiftRareVault");
    if ((r268 & 1)) goto label_0x4b73c8;
    r269 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_LiveGiftReset");
    if (!r269) goto label_0x4b73d8;

label_0x4b73c8: ;
    goto label_0x4b6018;

label_0x4b73d8: ;
    r270 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_LiveGiftWealthLv");
    if (!r270) goto label_0x4b7410;
    r271 = DYMsg(r14, @selector(boolForKey:), @"DYInsExtra_LiveGiftEnabled");
    if (!r271) goto label_0x4b7c4c;
    goto label_0x4b6018;

label_0x4b7410: ;
    r272 = DYMsg(r8, @selector(isEqualToString:), @"DYInsTouchVisualizerImage");
    if (!r272) goto label_0x4b7434;
    goto label_0x4b6018;

label_0x4b7434: ;
    r273 = DYMsg(r8, @selector(isEqualToString:), @"DYInsGentleTextPalette");
    if ((r273 & 1)) goto label_0x4b745c;
    r274 = DYMsg(r8, @selector(isEqualToString:), @"DYInsGentleTextCustomColors");
    if (!r274) goto label_0x4b746c;

label_0x4b745c: ;
    goto label_0x4b6018;

label_0x4b746c: ;
    r275 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCustomTextColorReset");
    if (!r275) goto label_0x4b7590;
    r276 = DYMsg(r14, @selector(boolForKey:), @"DYInsGentleTextEnable");
    if ((r276 & 1)) goto label_0x4b616c;
    r277 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x78, 9);
    r278 = DYMsg(r277, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xc0, 16);
    if (!r278) goto label_0x4b7588;

label_0x4b7528: ;

label_0x4b752c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4b753c;
    r279 = DYCallSDK(objc_enumerationMutation, r277);

label_0x4b753c: ;
    r280 = DYMsg(r14, @selector(stringForKey:), v8[0]);
    r281 = DYMsg(r280, @selector(length));
    if (r281) goto label_0x4b75f0;
    if ((0 + 1) < r278) goto label_0x4b752c;
    r282 = DYMsg(r277, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xc0, 16);
    if (r282) goto label_0x4b7528;

label_0x4b7588: ;
    goto label_0x4b7808;

label_0x4b7590: ;
    r283 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_JokerPullRestore");
    if ((r283 & 1)) goto label_0x4b75e0;
    r284 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_JokerAutoRestore");
    if ((r284 & 1)) goto label_0x4b75e0;
    r285 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_JokerPickTarget");
    if ((r285 & 1)) goto label_0x4b75e0;
    r286 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_JokerRestoreNow");
    if (!r286) goto label_0x4b75f8;

label_0x4b75e0: ;
    goto label_0x4b6018;

label_0x4b75f0: ;
    goto label_0x4b7808;

label_0x4b75f8: ;
    r287 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_MiniAppAdSkipMode");
    if ((r287 & 1)) goto label_0x4b7620;
    r288 = DYMsg(r8, @selector(isEqualToString:), @"DYInsExtra_MiniAppAdSkipToast");
    if (!r288) goto label_0x4b7630;

label_0x4b7620: ;
    goto label_0x4b6018;

label_0x4b7630: ;
    r289 = DYMsg(r8, @selector(isEqualToString:), @"DYInsSearchRemoveRankFooter");
    if (!r289) goto label_0x4b7650;
    goto label_0x4b772c;

label_0x4b7650: ;
    r290 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentSearchAnchorMode");
    if ((r290 & 1)) goto label_0x4b76c8;
    r291 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentLunaAnchorMode");
    if ((r291 & 1)) goto label_0x4b76c8;
    r292 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentLocationMode");
    if ((r292 & 1)) goto label_0x4b76c8;
    r293 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentGameAnchorMode");
    if ((r293 & 1)) goto label_0x4b76c8;
    r294 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentSeriesAnchorMode");
    if ((r294 & 1)) goto label_0x4b76c8;
    r295 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentDramaAnchorMode");
    if (!r295) goto label_0x4b76d4;

label_0x4b76c8: ;
    goto label_0x4b772c;

label_0x4b76d4: ;
    r296 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentAIParseMode");
    if ((r296 & 1)) goto label_0x4b7724;
    r297 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentPlayerDiscussionMode");
    if ((r297 & 1)) goto label_0x4b7724;
    r298 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentStoreReviewMode");
    if ((r298 & 1)) goto label_0x4b7724;
    r299 = DYMsg(r8, @selector(isEqualToString:), @"DYInsCommentDramaReviewMode");
    if (!r299) goto label_0x4b7738;

label_0x4b7724: ;

label_0x4b772c: ;
    r300 = DKPrefBool();

label_0x4b7730: ;
    goto label_0x4b5f54;

label_0x4b7738: ;
    r301 = DYMsg(r8, @selector(isEqualToString:), @"DYInsFansProfileLevel");
    if ((r301 & 1)) goto label_0x4b7760;
    r302 = DYMsg(r8, @selector(isEqualToString:), @"DYInsFansQuerySettings");
    if (!r302) goto label_0x4b7770;

label_0x4b7760: ;
    goto label_0x4b6018;

label_0x4b7770: ;
    r303 = DYMsg(r8, @selector(isEqualToString:), @"DYInsChatTimeSettings");
    if (!r303) goto label_0x4b7794;
    goto label_0x4b6018;

label_0x4b7794: ;
    r304 = DYMsg(r8, @selector(hasPrefix:), @"DYInsDYskin");
    if (!r304) goto label_0x4b77d0;
    r305 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMasterEnabled");
    if ((r305 & 1)) goto label_0x4b77d0;
    r306 = DYMsg(r14, @selector(boolForKey:), @"DYInsDYskinMasterEnabled");
    if (!r306) goto label_0x4b7c4c;

label_0x4b77d0: ;
    r307 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinWallpaperClear");
    if (!r307) goto label_0x4b7810;
    r308 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));

label_0x4b7800: ;
    r309 = DYMsg(v0, @selector(hasCustomWallpaperForSlot:), v2);

label_0x4b7808: ;
    goto label_0x4b8024;

label_0x4b7810: ;
    r310 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinWallpaperMsg");
    if ((r310 & 1)) goto label_0x4b784c;
    r311 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinWallpaperChat");
    if ((r311 & 1)) goto label_0x4b784c;
    r312 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinWallpaperProfile");
    if (!r312) goto label_0x4b785c;

label_0x4b784c: ;
    goto label_0x4b6018;

label_0x4b785c: ;
    r313 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMsgHeaderMode");
    if ((r313 & 1)) goto label_0x4b794c;
    r314 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMsgListStyle");
    if ((r314 & 1)) goto label_0x4b794c;
    r315 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMsgBoardCardStyle");
    if ((r315 & 1)) goto label_0x4b794c;
    r316 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMsgBubbleWall");
    if ((r316 & 1)) goto label_0x4b794c;
    r317 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMsgBubbleGravity");
    if ((r317 & 1)) goto label_0x4b794c;
    r318 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMsgShowDaily");
    if ((r318 & 1)) goto label_0x4b794c;
    r319 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMsgShowBoardPieces");
    if ((r319 & 1)) goto label_0x4b794c;
    r320 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMsgShowCouple");
    if ((r320 & 1)) goto label_0x4b794c;
    r321 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMsgShowCountdown");
    if ((r321 & 1)) goto label_0x4b794c;
    r322 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMsgDressIcon");
    if ((r322 & 1)) goto label_0x4b794c;
    r323 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMsgInteractIcon");
    if ((r323 & 1)) goto label_0x4b794c;
    r324 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinMsgCardStudio");
    if (!r324) goto label_0x4b795c;

label_0x4b794c: ;
    goto label_0x4b6018;

label_0x4b795c: ;
    r325 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinChatStyle");
    if ((r325 & 1)) goto label_0x4b79c0;
    r326 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinChatHidePushGuide");
    if ((r326 & 1)) goto label_0x4b79c0;
    r327 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinChatHideQuickBar");
    if ((r327 & 1)) goto label_0x4b79c0;
    r328 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinChatNicknameMarquee");
    if ((r328 & 1)) goto label_0x4b79c0;
    r329 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinChatInputMarquee");
    if (!r329) goto label_0x4b79d0;

label_0x4b79c0: ;
    goto label_0x4b6018;

label_0x4b79d0: ;
    r330 = DYMsg(r8, @selector(hasPrefix:), @"DYInsDYskinChatTg");
    if (!r330) goto label_0x4b79f4;
    r331 = DYMsg(r14, @selector(boolForKey:), @"DYInsDYskinChatEnabled");
    if (!r331) goto label_0x4b7c4c;
    r332 = DYMsg(r14, @selector(integerForKey:), @"DYInsDYskinChatStyle");
    goto label_0x4b5fc8;

label_0x4b79f4: ;
    r333 = DYMsg(r8, @selector(hasPrefix:), @"DYInsDYskinChatIm");
    if (!r333) goto label_0x4b7a1c;
    r334 = DYMsg(r14, @selector(boolForKey:), @"DYInsDYskinChatEnabled");
    if (!r334) goto label_0x4b7c4c;
    r335 = DYMsg(r14, @selector(integerForKey:), @"DYInsDYskinChatStyle");
    goto label_0x4b5f50;

label_0x4b7a1c: ;
    r336 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinChatTimelineAxis");
    if ((r336 & 1)) goto label_0x4b7a44;
    r337 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinChatTimelineNickColor");
    if (!r337) goto label_0x4b7a64;
    r338 = DYMsg(r14, @selector(boolForKey:), @"DYInsDYskinChatEnabled");
    if (!r338) goto label_0x4b7c4c;

label_0x4b7a58: ;
    r339 = DYMsg(v0, @selector(integerForKey:), v2);

label_0x4b7a5c: ;
    goto label_0x4b5f50;

label_0x4b7a64: ;
    r340 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinProfileMode");
    if ((r340 & 1)) goto label_0x4b7adc;
    r341 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinProfileBgMode");
    if ((r341 & 1)) goto label_0x4b7adc;
    r342 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinProfilePurify");
    if ((r342 & 1)) goto label_0x4b7adc;
    r343 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinProfileStatsGlow");
    if ((r343 & 1)) goto label_0x4b7adc;
    r344 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinProfileGridGlass");
    if ((r344 & 1)) goto label_0x4b7adc;
    r345 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinProfileGridGlow");
    if (!r345) goto label_0x4b7aec;

label_0x4b7adc: ;
    goto label_0x4b6018;

label_0x4b7aec: ;
    r346 = DYMsg(r8, @selector(isEqualToString:), @"DYInsDYskinUserDetailStyle");
    if (!r346) goto label_0x4b7b10;
    goto label_0x4b6018;

label_0x4b7b10: ;
    r347 = DYMsg(r14, @selector(boolForKey:), @"TukiKingDYhelperOrbitEnable");
    r348 = DYMsg(r14, @selector(integerForKey:), @"DYInsOrbitStorageMode");
    r349 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitPickImage");
    if ((r349 & 1)) goto label_0x4b7b5c;
    r350 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitImageAlpha");
    if (!r350) goto label_0x4b7b64;

label_0x4b7b5c: ;
    goto label_0x4b7b7c;

label_0x4b7b64: ;
    r351 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitPetBrowse");
    if (!r351) goto label_0x4b7b8c;

label_0x4b7b7c: ;
    goto label_0x4b5f54;

label_0x4b7b8c: ;
    r352 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitPetPeek");
    if ((r352 & 1)) goto label_0x4b7bb4;
    r353 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitPetSize");
    if (!r353) goto label_0x4b7bcc;

label_0x4b7bb4: ;
    goto label_0x4b5f54;

label_0x4b7bcc: ;
    r354 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitOuterStyle");
    if ((r354 & 1)) goto label_0x4b7bf4;
    r355 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitOuterGap");
    if (!r355) goto label_0x4b7c0c;

label_0x4b7bf4: ;
    if (!r347) goto label_0x4b7c4c;
    goto label_0x4b6018;

label_0x4b7c0c: ;
    r356 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitShakeAmplitude");
    if ((r356 & 1)) goto label_0x4b7c34;
    r357 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitRestartCollected");
    if (!r357) goto label_0x4b7c64;

label_0x4b7c34: ;
    if (!r347) goto label_0x4b7c4c;
    goto label_0x4b6018;
    if (!r15) goto label_0x4b5f6c;
    goto label_0x4b6188;

label_0x4b7c64: ;
    r358 = DYMsg(r14, @selector(objectForKey:), @"DYInsOrbitPressGalaxy");
    if (!r358) goto label_0x4b7c90;
    r359 = DYMsg(r358, @selector(boolValue));
    goto label_0x4b7c94;

label_0x4b7c90: ;

label_0x4b7c94: ;
    r360 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitPressGalaxyMode");
    if ((r360 & 1)) goto label_0x4b7cd0;
    r361 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitPressLightStrength");
    if ((r361 & 1)) goto label_0x4b7cd0;
    r362 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitRefractionBright");
    if (!r362) goto label_0x4b7cdc;

label_0x4b7cd0: ;
    goto label_0x4b7f60;

label_0x4b7cdc: ;
    r363 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitStorageMode");
    if ((r363 & 1)) goto label_0x4b7f5c;
    r364 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitHandMode");
    if ((r364 & 1)) goto label_0x4b7f5c;
    r365 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitFreeDrag");
    if ((r365 & 1)) goto label_0x4b7f5c;
    r366 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitResetPos");
    if ((r366 & 1)) goto label_0x4b7f5c;
    r367 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitLongPressExpand");
    if ((r367 & 1)) goto label_0x4b7f5c;
    r368 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitHideBeforePress");
    if ((r368 & 1)) goto label_0x4b7f5c;
    r369 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitHideToast");
    if ((r369 & 1)) goto label_0x4b7f5c;
    r370 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitPressGalaxy");
    if ((r370 & 1)) goto label_0x4b7f5c;
    r371 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitPressDimBg");
    if ((r371 & 1)) goto label_0x4b7f5c;
    r372 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitQuickRing");
    if ((r372 & 1)) goto label_0x4b7f5c;
    r373 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitShakeToggle");
    if ((r373 & 1)) goto label_0x4b7f5c;
    r374 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitHoldRevealAll");
    if ((r374 & 1)) goto label_0x4b7f5c;
    r375 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitIdleHover");
    if ((r375 & 1)) goto label_0x4b7f5c;
    r376 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitGlowColor");
    if ((r376 & 1)) goto label_0x4b7f5c;
    r377 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitRadius");
    if ((r377 & 1)) goto label_0x4b7f5c;
    r378 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitArcSpan");
    if ((r378 & 1)) goto label_0x4b7f5c;
    r379 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitArcRotate");
    if ((r379 & 1)) goto label_0x4b7f5c;
    r380 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitOffsetX");
    if ((r380 & 1)) goto label_0x4b7f5c;
    r381 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitOffsetY");
    if ((r381 & 1)) goto label_0x4b7f5c;
    r382 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitAnimFeel");
    if ((r382 & 1)) goto label_0x4b7f5c;
    r383 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitAnimSpeed");
    if ((r383 & 1)) goto label_0x4b7f5c;
    r384 = DYMsg(r8, @selector(isEqualToString:), @"TukiKingDYhelperOrbitHaptic");
    if ((r384 & 1)) goto label_0x4b7f5c;
    r385 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitLinkProgress");
    if ((r385 & 1)) goto label_0x4b7f5c;
    r386 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitLinkLeftInfo");
    if ((r386 & 1)) goto label_0x4b7f5c;
    r387 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitLinkTopBar");
    if ((r387 & 1)) goto label_0x4b7f5c;
    r388 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitLinkBottomTab");
    if ((r388 & 1)) goto label_0x4b7f5c;
    r389 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitLinkDanmaku");
    if ((r389 & 1)) goto label_0x4b7f5c;
    r390 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitLinkStatusBar");
    if ((r390 & 1)) goto label_0x4b7f5c;
    r391 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitLinkFullscreen");
    if ((r391 & 1)) goto label_0x4b7f5c;
    r392 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitLinkFriendMsg");
    if ((r392 & 1)) goto label_0x4b7f5c;
    r393 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitLinkHotspot");
    if ((r393 & 1)) goto label_0x4b7f5c;
    r394 = DYMsg(r8, @selector(isEqualToString:), @"DYInsOrbitLinkCollection");
    if (!r394) goto label_0x4b7f68;

label_0x4b7f5c: ;

label_0x4b7f60: ;
    goto label_0x4b8020;

label_0x4b7f68: ;
    r395 = DYMsg(r8, @selector(isEqualToString:), @"DYInsChatShareEmojiRadius");
    if (!r395) goto label_0x4b7f8c;
    goto label_0x4b7ff4;

label_0x4b7f8c: ;
    r396 = DYMsg(r8, @selector(isEqualToString:), @"DYInsChatShareCardRadius");
    if (!r396) goto label_0x4b7fb0;
    goto label_0x4b7ff4;

label_0x4b7fb0: ;
    r397 = DYMsg(r8, @selector(isEqualToString:), @"DYInsInnerNotiCorner");
    if (!r397) goto label_0x4b7fd4;
    goto label_0x4b7ff4;

label_0x4b7fd4: ;
    r398 = DYMsg(r8, @selector(isEqualToString:), @"DYInsChatSparkManage");
    if (!r398) goto label_0x4b7ffc;

label_0x4b7ff4: ;
    r399 = DYMsg(v0, @selector(boolForKey:), v2);
    goto label_0x4b8014;

label_0x4b7ffc: ;
    r400 = DYMsg(r8, @selector(isEqualToString:), @"DYInsAuthorDebugMenu");
    if (!r400) goto label_0x4b801c;
    r401 = hook_or_fn_0x380e08(r400, @"DYInsAuthorDebugMenu");

label_0x4b8014: ;
    goto label_0x4b8020;

label_0x4b801c: ;

label_0x4b8020: ;

label_0x4b8024: ;
    goto label_0x4b5f54;

label_0x4b802c: ;
    goto label_0x4b8044;
    if (stack_chk_guard != v8) goto label_0x4b8060;
    return NSArray0__struct;

label_0x4b8060: ;

label_0x4b5ea8: ;
label_0x4b5ec4: ;
label_0x4b5f54: ;
label_0x4b616c: ;
label_0x4b6170: ;
label_0x4b6178: ;
label_0x4b6188: ;
label_0x4b644c: ;
label_0x4b6b74: ;
label_0x4b7a44: ;
label_0x4b7c4c: ;
label_0x4b8040: ;
label_0x4b8044: ;
    return (id)DYVal();
}

// [0x4b8064..0x4b8120]
- (id)computeVisibleSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(activeSections));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r2);
    r4 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x4b8100;

label_0x4b80bc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4b80cc;
    r5 = DYCallSDK(objc_enumerationMutation, r1);
    r6 = DYMsg(self, @selector(computeVisibleItemsInSection:), (*DYVal(v8))[0]);
    r7 = DYMsg(r3, @selector(addObject:), r6);
    if ((0 + 1) < r4) goto label_0x4b80c0;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x4b80bc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4b811c;
    return r3;

label_0x4b811c: ;

label_0x4b80c0: ;
label_0x4b80cc: ;
label_0x4b8100: ;
    return (id)DYVal();
}

// [0x4b8120..0x4b81e0]
- (id)visibleItemsForSectionIndex:(NSInteger)visibleItemsForSectionIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(activeSections));
    if (((visibleItemsForSectionIndex >> 63) & 1)) goto label_0x4b81a4;
    r2 = DYMsg(r1, @selector(count));
    if (visibleItemsForSectionIndex >= r2) goto label_0x4b81a4;
    r3 = DYMsg(self, @selector(cachedVisibleItems));
    r4 = DYMsg(r3, @selector(count));
    r5 = DYMsg(r1, @selector(count));
    if (r4 != r5) goto label_0x4b81ac;
    r6 = DYMsg(self, @selector(cachedVisibleItems));
    r7 = DYMsg(r6, @selector(objectAtIndexedSubscript:), visibleItemsForSectionIndex);
    goto label_0x4b81cc;
    goto label_0x4b81d0;
    r8 = DYMsg(r1, @selector(objectAtIndexedSubscript:), NSArray0__struct);
    r9 = DYMsg(self, @selector(computeVisibleItemsInSection:), r8);
    return r9;

label_0x4b81a4: ;
label_0x4b81ac: ;
label_0x4b81cc: ;
label_0x4b81d0: ;
    return (id)DYVal();
}

// [0x4b81e0..0x4b8290]
- (id)visibleItemsInSection:(id)visibleItemsInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(activeSections));
    r2 = DYMsg(r1, @selector(indexOfObjectIdenticalTo:), visibleItemsInSection);
    if (r2 == 9223372036854775807) goto label_0x4b8268;
    r3 = DYMsg(self, @selector(cachedVisibleItems));
    r4 = DYMsg(r3, @selector(count));
    r5 = DYMsg(r1, @selector(count));
    if (r4 != r5) goto label_0x4b8268;
    r6 = DYMsg(self, @selector(cachedVisibleItems));
    r7 = DYMsg(r6, @selector(objectAtIndexedSubscript:), r2);
    goto label_0x4b827c;
    r8 = DYMsg(r7, @selector(computeVisibleItemsInSection:), visibleItemsInSection);
    return r8;

label_0x4b8268: ;
label_0x4b827c: ;
    return (id)DYVal();
}

// [0x4b8290..0x4b873c]
- (void)applyAnimatedVisibilityDiff {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70;
    DYVal local_0x28;
    DYVal w1;
    r1 = DYMsg(self, @selector(tableView));
    if (!r1) goto label_0x4b8580;
    r2 = DYMsg(self, @selector(computeVisibleSnapshot));
    r3 = DYMsg(self, @selector(cachedVisibleItems));
    if (!r3) goto label_0x4b8550;
    r4 = DYMsg(r3, @selector(count));
    r5 = DYMsg(r2, @selector(count));
    if (r4 != r5) goto label_0x4b8550;
    r6 = DYMsg(r3, @selector(count));
    r7 = DYMsg(self, @selector(tableView));
    r8 = DYMsg(r7, @selector(numberOfSections));
    if (r6 != r8) goto label_0x4b8550;
    r9 = DYMsg(objc_getClass("NSMutableIndexSet"), @selector(indexSet));
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r12 = DYMsg(objc_getClass("NSMutableIndexSet"), @selector(indexSet));
    r13 = DYMsg(r2, @selector(count));
    if (0 >= r13) goto label_0x4b8588;
    r14 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r15 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r16 = DYMsg(r14, @selector(count));
    r17 = DYMsg(self, @selector(tableView));
    r18 = DYMsg(r17, @selector(numberOfRowsInSection:), 0);
    if (r16 != r18) goto label_0x4b86a4;
    r19 = DYMsg(r14, @selector(count));
    r20 = DYMsg(r15, @selector(count));
    if (r19 != r20) goto label_0x4b8448;
    r21 = DYMsg(r14, @selector(count));
    if (0 >= r21) goto label_0x4b8538;
    r22 = DYMsg(r14, @selector(objectAtIndexedSubscript:), 0);
    r23 = DYMsg(r15, @selector(objectAtIndexedSubscript:), 0);
    if (r22 == r23) goto label_0x4b8404;
    r24 = DYMsg(r14, @selector(count));
    if (r24) goto label_0x4b8458;
    r25 = DYMsg(r15, @selector(count));
    if (r25) goto label_0x4b852c;
    r26 = DYMsg(r14, @selector(count));
    if (!r26) goto label_0x4b8468;
    r27 = DYMsg(r15, @selector(count));
    if (!r27) goto label_0x4b852c;

label_0x4b8468: ;
    r28 = DYMsg(r12, @selector(addIndex:), 0);
    r29 = DYMsg(r14, @selector(count));
    if (0 >= r29) goto label_0x4b84d0;
    r30 = DYMsg(r14, @selector(objectAtIndexedSubscript:), 0);
    r31 = DYMsg(r15, @selector(indexOfObjectIdenticalTo:), r30);
    if (r31 != 9223372036854775807) goto label_0x4b84c8;
    r32 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), 0, 0);
    r33 = DYMsg(r10, @selector(addObject:), r32);

label_0x4b84c8: ;
    goto label_0x4b8478;

label_0x4b84d0: ;
    r34 = DYMsg(r15, @selector(count));
    if (0 >= r34) goto label_0x4b8538;
    r35 = DYMsg(r15, @selector(objectAtIndexedSubscript:), 0);
    r36 = DYMsg(r14, @selector(indexOfObjectIdenticalTo:), r35);
    if (r36 != 9223372036854775807) goto label_0x4b8524;
    r37 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), 0, 0);
    r38 = DYMsg(r11, @selector(addObject:), r37);

label_0x4b8524: ;
    goto label_0x4b84d4;

label_0x4b852c: ;
    r39 = DYMsg(r9, @selector(addIndex:), 0);
    goto label_0x4b8388;
    r40 = DYMsg(r37, @selector(setCachedVisibleItems:), r2);
    r41 = DYMsg(r37, @selector(tableView));
    r42 = DYMsg(r41, @selector(reloadData));
    return;

label_0x4b8580: ;
    return;

label_0x4b8588: ;
    r43 = DYMsg(r9, @selector(count));
    if (r43) goto label_0x4b85a8;
    r44 = DYMsg(r10, @selector(count));
    if (r44) goto label_0x4b85a8;
    r45 = DYMsg(r11, @selector(count));
    if (!r45) goto label_0x4b86ec;
    r46 = DYMsg(self, @selector(setCachedVisibleItems:), r2);
    r47 = DYMsg(self, @selector(tableView));
    r48 = DYMsg(r47, @selector(beginUpdates));
    r49 = DYMsg(r9, @selector(count));
    if (!r49) goto label_0x4b85fc;
    r50 = DYMsg(self, @selector(tableView));
    r51 = DYMsg(r50, @selector(reloadSections:withRowAnimation:), r9, 0);
    r52 = DYMsg(r10, @selector(count));
    if (!r52) goto label_0x4b8628;
    r53 = DYMsg(self, @selector(tableView));
    r54 = DYMsg(r53, @selector(deleteRowsAtIndexPaths:withRowAnimation:), r10, 3);
    r55 = DYMsg(r11, @selector(count));
    if (!r55) goto label_0x4b8654;
    r56 = DYMsg(self, @selector(tableView));
    r57 = DYMsg(r56, @selector(insertRowsAtIndexPaths:withRowAnimation:), r11, 3);

label_0x4b8654: ;
    r58 = DYMsg(self, @selector(tableView));
    r59 = DYMsg(r58, @selector(endUpdates));
    r60 = DYMsg(r12, @selector(enumerateIndexesUsingBlock:), &local_0x28);
    goto label_0x4b86dc;
    r61 = DYMsg(self, @selector(setCachedVisibleItems:), r2);
    r62 = DYMsg(self, @selector(tableView));
    r63 = DYMsg(r62, @selector(reloadData));

label_0x4b86d8: ;
    goto label_0x4b856c;

label_0x4b86ec: ;
    r64 = DYMsg(self, @selector(setCachedVisibleItems:), r2);
    goto label_0x4b86dc;
    if (w1 != 1) goto label_0x4b8738;
    r65 = DYCallSDK(objc_begin_catch, r64, r2);
    r66 = DYMsg(self, @selector(tableView));
    r67 = DYMsg(r66, @selector(reloadData));
    r68 = DYCallSDK(objc_end_catch, r65, r2);
    goto label_0x4b86d8;
    r69 = DYCallSDK(objc_end_catch, r68, r2);
    r70 = __Unwind_Resume(r68, r2);

label_0x4b8388: ;
label_0x4b8404: ;
label_0x4b8448: ;
label_0x4b8458: ;
label_0x4b8478: ;
label_0x4b84d4: ;
label_0x4b8538: ;
label_0x4b8550: ;
label_0x4b856c: ;
label_0x4b85a8: ;
label_0x4b85fc: ;
label_0x4b8628: ;
label_0x4b86a4: ;
label_0x4b86dc: ;
label_0x4b8738: ;
    return;
}

// [0x4b873c..0x4b89e0]
- (void)scrollToAndHighlightKey:(id)scrollToAndHighlightKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x38, local_0x8;
    r1 = DYMsg(scrollToAndHighlightKey, @selector(length));
    if (!r1) goto label_0x4b89d4;
    r2 = DYMsg(self, @selector(tableView));
    if (!r2) goto label_0x4b89d4;
    r3 = DYMsg(self, @selector(activeSections));
    r4 = DYMsg(r3, @selector(count));
    if (0 >= r4) goto label_0x4b8858;
    if (0) goto label_0x4b8858;
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(self, @selector(visibleItemsInSection:), r5);
    r7 = DYMsg(r6, @selector(count));
    if (0 >= r7) goto label_0x4b880c;
    r8 = DYMsg(r6, @selector(objectAtIndexedSubscript:), 0);
    r9 = DYMsg(r8, @selector(identifier));
    r10 = DYMsg(r9, @selector(isEqualToString:), scrollToAndHighlightKey);
    if (r10) goto label_0x4b8814;
    goto label_0x4b87c8;

label_0x4b880c: ;
    goto label_0x4b884c;

label_0x4b8814: ;
    r11 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), 0, 0);
    r12 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x4b8790;

label_0x4b8858: ;
    if (!r11) goto label_0x4b89c8;
    if (!r12) goto label_0x4b8900;
    r13 = DYMsg(self, @selector(isSectionCollapsible:), r12);
    if (!r13) goto label_0x4b8900;
    r14 = DYMsg(self, @selector(isSectionExpanded:), r12);
    if ((r14 & 1)) goto label_0x4b8900;
    r15 = DYMsg(self, @selector(expandedSections));
    if (r15) goto label_0x4b88ac;
    r16 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r17 = DYMsg(self, @selector(setExpandedSections:), r16);

label_0x4b88ac: ;
    r18 = DYMsg(self, @selector(expandedSections));
    r19 = DYMsg(r12, @selector(sectionHeaderTitle));
    r20 = DYMsg(r18, @selector(addObject:), ((r19 == 0) ? DYVal(@"" ) : DYVal(r19)));
    r21 = DYMsg(self, @selector(tableView));
    r22 = DYMsg(r21, @selector(reloadData));
    r23 = DYMsg(r11, @selector(section));
    r24 = DYMsg(self, @selector(tableView));
    r25 = DYMsg(r24, @selector(numberOfSections));
    if (r23 >= r25) goto label_0x4b89c4;
    r26 = DYMsg(r11, @selector(row));
    r27 = DYMsg(self, @selector(tableView));
    r28 = DYMsg(r11, @selector(section));
    r29 = DYMsg(r27, @selector(numberOfRowsInSection:), r28);
    if (r26 >= r29) goto label_0x4b89c8;
    r30 = DYMsg(self, @selector(tableView));
    r31 = DYMsg(r30, @selector(scrollToRowAtIndexPath:atScrollPosition:animated:), r11, 2, 1);
    *&local_0x38 = /* weak */ self;
    r32 = DYCallSDK(dispatch_time, 0, 0x11e1a300, r11, 2);
    r33 = DYCallSDK(dispatch_after, r32, dispatch_main_q, &local_0x8, 2);
    goto label_0x4b89c8;
    return;

label_0x4b8790: ;
label_0x4b87c8: ;
label_0x4b884c: ;
label_0x4b8900: ;
label_0x4b89c4: ;
label_0x4b89c8: ;
label_0x4b89d4: ;
    return;
}

// [0x4b89e0..0x4b8bc8]
- (void)handleSearchResultLongPress:(id)handleSearchResultLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0, local_0x38;
    r1 = DYMsg(handleSearchResultLongPress, @selector(state));
    if (r1 != 1) goto label_0x4b8bbc;
    r2 = DYMsg(self, @selector(isSearching));
    if (!r2) goto label_0x4b8bbc;
    r3 = DYMsg(self, @selector(tableView));
    r4 = DYMsg(handleSearchResultLongPress, @selector(locationInView:), r3);
    r5 = DYMsg(self, @selector(tableView));
    r6 = DYMsg(r5, @selector(indexPathForRowAtPoint:), r3);
    if (!r6) goto label_0x4b8bb8;
    r7 = DYMsg(self, @selector(activeSections));
    r8 = DYMsg(r6, @selector(section));
    if (((r8 >> 63) & 1)) goto label_0x4b8bb4;
    r9 = DYMsg(r6, @selector(section));
    r10 = DYMsg(r7, @selector(count));
    if (r9 >= r10) goto label_0x4b8bb4;
    r11 = DYMsg(r6, @selector(section));
    r12 = DYMsg(r7, @selector(objectAtIndexedSubscript:), r11);
    r13 = DYMsg(r12, @selector(itemArray));
    r14 = DYMsg(r6, @selector(row));
    if (((r14 >> 63) & 1)) goto label_0x4b8bb0;
    r15 = DYMsg(r6, @selector(row));
    r16 = DYMsg(r13, @selector(count));
    if (r15 >= r16) goto label_0x4b8bb0;
    r17 = DYMsg(r6, @selector(row));
    r18 = DYMsg(r13, @selector(objectAtIndexedSubscript:), r17);
    r19 = DYCallSDK(objc_getAssociatedObject, r18, 0x88bf50, r17);
    if (!r19) goto label_0x4b8ba8;
    r20 = DYMsg(r18, @selector(identifier));
    r21 = DYMsg(r20, @selector(copy));
    r22 = DYMsg(r19, @selector(targetPage));
    r23 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r24 = DYMsg(r23, @selector(impactOccurred));
    r25 = DYMsg(self, @selector(searchField));
    r26 = DYMsg(r25, @selector(resignFirstResponder));
    r27 = DYMsg(self, @selector(handleSearchClearTap));
    *&local_0x38 = /* weak */ self;
    r28 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 1);
    return;

label_0x4b8ba8: ;
label_0x4b8bb0: ;
label_0x4b8bb4: ;
label_0x4b8bb8: ;
label_0x4b8bbc: ;
    return;
}

// [0x4b8bc8..0x4b8c7c]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsViewController")), @selector(traitCollectionDidChange:), traitCollectionDidChange);
    r2 = hook_or_fn_0x4b1798(r1, @selector(traitCollectionDidChange:), traitCollectionDidChange);
    r3 = DYMsg(r2, @selector(CGColor));
    r4 = DYMsg(self, @selector(backButton));
    r5 = DYMsg(r4, @selector(layer));
    r6 = DYMsg(r5, @selector(setBorderColor:), r3);
    r7 = hook_or_fn_0x4b1798(r2, @selector(traitCollectionDidChange:), r3);
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(self, @selector(searchCardView));
    r10 = DYMsg(r9, @selector(layer));
    r11 = DYMsg(r10, @selector(setBorderColor:), r8);
    return;
}

// [0x4b8c7c..0x4b8cd0]
- (id)activeSections {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(isSearching));
    if (!(r1 & 1)) goto label_0x4b8ca8;
    r2 = DYMsg(self, @selector(filteredSections));
    goto label_0x4b8cb8;

label_0x4b8ca8: ;
    r3 = DYMsg(self, @selector(sections));
    return ((r3 == 0) ? DYVal(NSArray0__struct ) : DYVal(r3));

label_0x4b8cb8: ;
    return (id)DYVal();
}

// [0x4b8cd0..0x4b8d68]
- (void)ensureSearchIndexLoaded {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(searchIndex));
    if (!r1) goto label_0x4b8d00;
    return;
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = hook_or_fn_0x4c54c4(r3);
    r5 = hook_or_fn_0x4bf5ac(r4, @"", 0, r2);
    r6 = DYMsg(self, @selector(setSearchIndex:), r3);
    return;

label_0x4b8d00: ;
    return;
}

// [0x4b8d68..0x4b910c]
- (void)handleSearchTextChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x30, local_0x70, local_0xb8, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(searchField));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(self, @selector(searchField));
    r6 = DYMsg(r5, @selector(text));
    r7 = DYMsg(r6, @selector(length));
    r8 = DYMsg(self, @selector(searchClearBtn));
    r9 = DYMsg(r8, @selector(setHidden:), (r7 == 0));
    r10 = DYMsg(r4, @selector(length));
    if (!r10) goto label_0x4b9038;
    r11 = DYMsg(self, @selector(ensureSearchIndexLoaded));
    r12 = DYMsg(self, @selector(setIsSearching:), 1);
    r13 = DYMsg(r4, @selector(lowercaseString));
    r14 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r15 = DYMsg(r13, @selector(componentsSeparatedByCharactersInSet:), r14);
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r17 = DYMsg(self, @selector(searchIndex));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r18) goto label_0x4b8f7c;

label_0x4b8eac: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4b8ebc;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x4b8ebc: ;
    r20 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xc0, 16);
    if (!r20) goto label_0x4b8f38;

label_0x4b8ee0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4b8ef0;
    r21 = DYCallSDK(objc_enumerationMutation, r15);

label_0x4b8ef0: ;
    r22 = DYMsg(v8[0], @selector(length));
    if (!r22) goto label_0x4b8f20;
    r23 = DYMsg(v8[0], @selector(searchableText));
    r24 = DYMsg(r23, @selector(containsString:), v8[0]);
    if (!r24) goto label_0x4b8f5c;
    if ((0 + 1) < r20) goto label_0x4b8ee4;
    r25 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xc0, 16);
    if (r25) goto label_0x4b8ee0;
    r26 = DYMsg(v8[0], @selector(item));
    r27 = DYMsg(r16, @selector(addObject:), r26);
    goto label_0x4b8f60;

label_0x4b8f5c: ;
    if ((0 + 1) < r18) goto label_0x4b8eb0;
    r28 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r28) goto label_0x4b8eac;
    r29 = DYMsg(r16, @selector(count));
    if (!r29) goto label_0x4b90a0;
    r30 = DYMsg(r16, @selector(count));
    r31 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"搜索结果 · %lu（长按条目跳转所在位置）");
    r32 = hook_or_fn_0x4bf510(r31, 0, r16, (v29 - 0xe0));
    r33 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb8, 1);
    r34 = DYMsg(self, @selector(setFilteredSections:), r33);
    r35 = DYMsg(self, @selector(filteredSections));
    r36 = hook_or_fn_0x4bef54(r35, 0, r33, 1);
    r37 = DYMsg(self, @selector(emptySearchLabel));
    r38 = DYMsg(r37, @selector(setHidden:), 1);
    goto label_0x4b90c0;
    r39 = DYMsg((0 + 1), @selector(setIsSearching:), 0);
    r40 = DYMsg((0 + 1), @selector(setFilteredSections:), 0);
    r41 = DYMsg((0 + 1), @selector(emptySearchLabel));
    r42 = DYMsg(r41, @selector(setHidden:), 1);
    r43 = DYMsg((0 + 1), @selector(sections));
    r44 = hook_or_fn_0x4bef54(r43, 0, 1, 1);
    r45 = DYMsg((0 + 1), @selector(setCachedVisibleItems:), 0);
    r46 = DYMsg((0 + 1), @selector(tableView));
    r47 = DYMsg(r46, @selector(reloadData));
    goto label_0x4b90f0;
    r48 = DYMsg(self, @selector(setFilteredSections:), NSArray0__struct);
    r49 = DYMsg(self, @selector(emptySearchLabel));
    r50 = DYMsg(r49, @selector(setHidden:), 0);
    r51 = DYMsg(self, @selector(setCachedVisibleItems:), 0);
    r52 = DYMsg(self, @selector(tableView));
    r53 = DYMsg(r52, @selector(reloadData));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4b9108;
    return;

label_0x4b9108: ;

label_0x4b8eb0: ;
label_0x4b8ee4: ;
label_0x4b8f20: ;
label_0x4b8f38: ;
label_0x4b8f60: ;
label_0x4b8f7c: ;
label_0x4b9038: ;
label_0x4b90a0: ;
label_0x4b90c0: ;
label_0x4b90f0: ;
    return;
}

// [0x4b910c..0x4b914c]
- (void)handleSearchClearTap {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(searchField));
    r2 = DYMsg(r1, @selector(setText:), @"");
    DYMsg(self, @selector(handleSearchTextChanged));
    return;
}

// [0x4b914c..0x4b9164]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = DYMsg(textFieldShouldReturn, @selector(resignFirstResponder));
    return 1;
}

// [0x4b9164..0x4b919c]
- (void)textFieldDidBeginEditing:(id)textFieldDidBeginEditing {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;
}

// [0x4b919c..0x4b91d4]
- (void)textFieldDidEndEditing:(id)textFieldDidEndEditing {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
    return;
}

// [0x4b91d4..0x4b9be0] // Keys: DYInsStyleEnabled
- (void)buildTableHeaderAndFooter {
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
    DYVal r161, r162;
    DYVal local_0x20, local_0x48, local_0x50, local_0x60;
    DYVal stack_chk_guard, v3, v30;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, v30);
    r4 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 160));
    r5 = DYMsg(self, @selector(isRootPage));
    if (!r5) goto label_0x4b9834;
    r6 = DYMsg(DYMsg(objc_getClass("DISettingsHeroCardView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 6, d2, 175));
    r7 = DYMsg(r6, @selector(setAutoresizingMask:), 2);
    r8 = hook_or_fn_0x4bf23c(r7, v30, 2);
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"DYInsStyleEnabled");
    if (!r9) goto label_0x4b92c8;
    r10 = (r9[0x10])(r9, v30, @"DYInsStyleEnabled");
    r11 = DYMsg(self, @selector(setHeroMasterItem:), r10);
    r12 = DYMsg(self, @selector(heroMasterItem));
    r13 = DYMsg(r6, @selector(setMasterItem:), r12);

label_0x4b92c8: ;
    *&local_0x48 = /* weak */ self;
    r14 = DYMsg(r6, @selector(setOnToggleChanged:), &local_0x20);
    r15 = DYMsg(r6, @selector(refreshState));
    r16 = DYMsg(r6, @selector(preferredHeightForWidth:), &local_0x20);
    r17 = DYMsg(r6, @selector(setFrame:), CGRectMake(0.0, 6, d2, d3));
    r18 = DYMsg(r4, @selector(addSubview:), r6);
    r19 = DYMsg(self, @selector(setHeroCard:), r6);
    r20 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(16, (d9 + 6), (d8 + -32), 42));
    r21 = DYMsg(r20, @selector(setAutoresizingMask:), 2);
    r22 = hook_or_fn_0x4be804(r21, &local_0x48, 2);
    r23 = DYMsg(r20, @selector(setBackgroundColor:), r22);
    r24 = DYMsg(r20, @selector(layer));
    r25 = DYMsg(r24, @selector(setCornerRadius:), 21);
    r26 = DYMsg(r20, @selector(layer));
    r27 = DYMsg(r26, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r28 = DYMsg(r20, @selector(layer));
    r29 = DYMsg(r28, @selector(setBorderWidth:), 0.5);
    r30 = hook_or_fn_0x4b1798(r28, &local_0x48, DYVal(kCACornerCurveContinuous));
    r31 = DYMsg(r30, @selector(CGColor));
    r32 = DYMsg(r20, @selector(layer));
    r33 = DYMsg(r32, @selector(setBorderColor:), r31);
    r34 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r35 = DYMsg(r34, @selector(CGColor));
    r36 = DYMsg(r20, @selector(layer));
    r37 = DYMsg(r36, @selector(setShadowColor:), r35);
    r38 = DYMsg(r20, @selector(layer));
    r39 = DYMsg(r38, @selector(setShadowOpacity:), r35);
    r40 = DYMsg(r20, @selector(layer));
    r41 = DYMsg(r40, @selector(setShadowRadius:), r35);
    r42 = DYMsg(r20, @selector(layer));
    r43 = DYMsg(r42, @selector(setShadowOffset:), r35);
    r44 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(13, 12, 16, 16));
    r45 = hook_or_fn_0x41bf20(@"search", &local_0x48, r35);
    r46 = DYMsg(r45, @selector(imageWithRenderingMode:), 2);
    r47 = DYMsg(r44, @selector(setImage:), r46);
    r48 = hook_or_fn_0x4b079c(r45, &local_0x48, r46);
    r49 = DYMsg(r44, @selector(setTintColor:), r48);
    r50 = DYMsg(r44, @selector(setContentMode:), 1);
    r51 = DYMsg(r20, @selector(addSubview:), r44);
    r52 = DYMsg(r20, @selector(bounds));
    r53 = DYCallSDK(CGRectGetWidth, r52, &local_0x48, r44);
    r54 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(36, 0.0, (16 + -70), 40));
    r55 = DYMsg(r54, @selector(setAutoresizingMask:), 2);
    r56 = DYMsg(r54, @selector(setDelegate:), self);
    r57 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self, v3);
    r58 = DYMsg(r54, @selector(setFont:), r57);
    r59 = hook_or_fn_0x4b078c(r57, &local_0x48, r57);
    r60 = DYMsg(r54, @selector(setTextColor:), r59);
    r61 = hook_or_fn_0x4be7f4(r59, &local_0x48, r59);
    r62 = DYMsg(r54, @selector(setTintColor:), r61);
    r63 = DYMsg(r54, @selector(setReturnKeyType:), 6);
    r64 = hook_or_fn_0x4b17ac(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), &local_0x48, 6);
    r65 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 6, v3);
    r66 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x50, 2);
    r67 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"搜索", r66);
    r68 = DYMsg(r54, @selector(setAttributedPlaceholder:), r67);
    r69 = DYMsg(r54, @selector(addTarget:action:forControlEvents:), self, @selector(handleSearchTextChanged), 0x20000);
    r70 = DYMsg(r20, @selector(addSubview:), r54);
    r71 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r72 = DYMsg(r20, @selector(bounds));
    r73 = DYCallSDK(CGRectGetWidth, r72, &local_0x48, 1, @selector(handleSearchTextChanged));
    r74 = DYMsg(r71, @selector(setFrame:), CGRectMake((14.5 + -34), 4, 30, 32));
    r75 = DYMsg(r71, @selector(setAutoresizingMask:), 1);
    r76 = DYMsg(r71, @selector(setTitle:forState:), @"✕", 0);
    r77 = hook_or_fn_0x4b079c(r76, &local_0x48, @"✕", 0);
    r78 = DYMsg(r71, @selector(setTitleColor:forState:), r77, 0);
    r79 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r77, 0);
    r80 = DYMsg(r71, @selector(titleLabel));
    r81 = DYMsg(r80, @selector(setFont:), r79);
    r82 = DYMsg(r71, @selector(setHidden:), 1);
    r83 = DYMsg(r71, @selector(addTarget:action:forControlEvents:), self, @selector(handleSearchClearTap), 64);
    r84 = DYMsg(r20, @selector(addSubview:), r71);
    r85 = DYMsg(r4, @selector(addSubview:), r20);
    r86 = DYMsg(self, @selector(setSearchCardView:), r20);
    r87 = DYMsg(self, @selector(setSearchField:), r54);
    r88 = DYMsg(self, @selector(setSearchClearBtn:), r71);
    r89 = DYMsg(self, @selector(emptySearchLabel));
    if (!(r89 == 0)) goto label_0x4b9808;
    r90 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(24, 316, (d8 + -48), 28));
    r91 = DYMsg(r90, @selector(setAutoresizingMask:), 2);
    r92 = DYMsg(r90, @selector(setText:), @"未找到匹配功能");
    r93 = DYMsg(r90, @selector(setTextAlignment:), 1);
    r94 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleSearchClearTap));
    r95 = DYMsg(r90, @selector(setFont:), r94);
    r96 = hook_or_fn_0x4b079c(r94, &local_0x48, r94, @selector(handleSearchClearTap));
    r97 = DYMsg(r90, @selector(setTextColor:), r96);
    r98 = DYMsg(r90, @selector(setHidden:), 1);
    r99 = DYMsg(self, @selector(tableView));
    r100 = DYMsg(r99, @selector(addSubview:), r90);
    r101 = DYMsg(self, @selector(setEmptySearchLabel:), r90);
    goto label_0x4b9a50;

label_0x4b9834: ;
    r102 = DYMsg(DYMsg(r90[0xbf8], @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 6, (d8 + -40), 34));
    r103 = DYMsg(r102, @selector(setAutoresizingMask:), 2);
    r104 = DYMsg(self, @selector(pageTitle));
    r105 = DYMsg(r102, @selector(setText:), r104);
    r106 = DYMsg(r71[0xc20], @selector(systemFontOfSize:weight:), r104, v3);
    r107 = DYMsg(r102, @selector(setFont:), r106);
    r108 = hook_or_fn_0x4b078c(r106, r106);
    r109 = DYMsg(r102, @selector(setTextColor:), r108);
    r110 = DYMsg(r4, @selector(addSubview:), r102);
    r111 = DYMsg(self, @selector(pageNote));
    r112 = DYMsg(r111, @selector(length));
    if (!r112) goto label_0x4b9a48;
    r113 = DYMsg(objc_getClass("UIView"), @selector(new));
    r114 = hook_or_fn_0x4be804(r113, r102);
    r115 = DYMsg(r113, @selector(setBackgroundColor:), r114);
    r116 = DYMsg(r113, @selector(layer));
    r117 = DYMsg(r116, @selector(setCornerRadius:), 14);
    r118 = DYMsg(r113, @selector(layer));
    r119 = DYMsg(r118, @selector(setCornerCurve:), (*DYVal(r44)));
    r120 = DYMsg(r113, @selector(layer));
    r121 = DYMsg(r120, @selector(setBorderWidth:), 0.5);
    r122 = hook_or_fn_0x4b1798(r120, (*DYVal(r44)));
    r123 = DYMsg(r122, @selector(CGColor));
    r124 = DYMsg(r113, @selector(layer));
    r125 = DYMsg(r124, @selector(setBorderColor:), r123);
    r126 = DYMsg(r113, @selector(setAutoresizingMask:), 2);
    r127 = DYMsg(r90[0xbf8], @selector(new));
    r128 = DYMsg(self, @selector(pageNote));
    r129 = DYMsg(r127, @selector(setText:), r128);
    r130 = DYMsg(r127, @selector(setNumberOfLines:), 0);
    r131 = DYMsg(r71[0xc20], @selector(systemFontOfSize:weight:), 0, v3);
    r132 = DYMsg(r127, @selector(setFont:), r131);
    r133 = hook_or_fn_0x4b079c(r131, r131);
    r134 = DYMsg(r127, @selector(setTextColor:), r133);
    r135 = DYMsg(r127, @selector(sizeThatFits:), r133);
    r136 = DYMsg(r127, @selector(setFrame:), CGRectMake(16, 12, (d8 + -40), 34));
    r137 = DYMsg(r113, @selector(addSubview:), r127);
    r138 = DYMsg(r113, @selector(setFrame:), CGRectMake(16, 52, (d8 + -40), 34));
    r139 = DYMsg(r4, @selector(addSubview:), r113);
    goto label_0x4b9a4c;
    r140 = DYMsg(r4, @selector(setFrame:), CGRectMake(0.0, 0.0, (d8 + -40), 34));
    r141 = DYMsg(self, @selector(tableView));
    r142 = DYMsg(r141, @selector(setTableHeaderView:), r4);
    r143 = DYMsg(self, @selector(isRootPage));
    if (!r143) goto label_0x4b9b64;
    r144 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, (d8 + -40), 52));
    r145 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(20, 12, (d8 + -40), 20));
    r146 = DYMsg(r145, @selector(setAutoresizingMask:), 2);
    r147 = hook_or_fn_0x4bf2ac(r146, 2);
    r148 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · v%@");
    r149 = DYMsg(r145, @selector(setText:), r148);
    r150 = DYMsg(r145, @selector(setTextAlignment:), 1);
    r151 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 1, v3);
    r152 = DYMsg(r145, @selector(setFont:), r151);
    r153 = hook_or_fn_0x4b17ac(r151, r151);
    r154 = DYMsg(r145, @selector(setTextColor:), r153);
    r155 = DYMsg(r144, @selector(addSubview:), r145);
    r156 = DYMsg(self, @selector(setFooterSigLabel:), r145);
    r157 = DYMsg(self, @selector(tableView));
    r158 = DYMsg(r157, @selector(setTableFooterView:), r144);
    goto label_0x4b9b88;
    r159 = DYMsg(r157, @selector(initWithFrame:), CGRectMake(0.0, 0.0, (d8 + -40), 24));
    r160 = DYMsg(r157, @selector(tableView));
    r161 = DYMsg(r160, @selector(setTableFooterView:), r159);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4b9ba8;
    return;

label_0x4b9ba8: ;
    goto label_0x4b9bc8;
    goto label_0x4b9bc8;
    goto label_0x4b9bc8;
    goto label_0x4b9bc8;
    goto label_0x4b9bc8;
    goto label_0x4b9bc8;
    goto label_0x4b9bc8;

label_0x4b9bc8: ;
    goto label_0x4b9bdc;
    r162 = __Unwind_Resume(&local_0x48);

label_0x4b9808: ;
label_0x4b9a48: ;
label_0x4b9a4c: ;
label_0x4b9a50: ;
label_0x4b9b64: ;
label_0x4b9b88: ;
label_0x4b9bdc: ;
    return;
}

// [0x4b9be0..0x4b9f1c]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal v2;
    double d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsViewController")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(safeAreaInsets));
    r7 = DYMsg(self, @selector(topBarView));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r9 = DYMsg(self, @selector(topBarMist));
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r11 = DYMsg(self, @selector(topBarView));
    r12 = DYMsg(r11, @selector(bounds));
    r13 = DYMsg(self, @selector(topBarBlur));
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r15 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r16 = DYMsg(r15, @selector(scale));
    r17 = DYMsg(self, @selector(topBarHairline));
    r18 = DYMsg(r17, @selector(setFrame:), CGRectMake(0.0, 1, d2, d3));
    r19 = DYMsg(self, @selector(topBarView));
    r20 = DYMsg(self, @selector(topBarMist));
    r21 = DYMsg(r19, @selector(sendSubviewToBack:), r20);
    r22 = DYMsg(self, @selector(topBarView));
    r23 = DYMsg(self, @selector(backButton));
    r24 = DYMsg(r22, @selector(bringSubviewToFront:), r23);
    r25 = DYMsg(self, @selector(topBarView));
    r26 = DYMsg(self, @selector(navTitleLabel));
    r27 = DYMsg(r25, @selector(bringSubviewToFront:), r26);
    r28 = DYMsg(self, @selector(backButton));
    r29 = DYMsg(r28, @selector(setFrame:), CGRectMake(16, 1, 36, d3));
    r30 = DYMsg(self, @selector(navTitleLabel));
    r31 = DYMsg(r30, @selector(setFrame:), CGRectMake(64, 1, 36, 32));
    r32 = DYMsg(self, @selector(tableView));
    r33 = DYMsg(r32, @selector(contentInset));
    if (1 != 0.0) goto label_0x4b9e2c;
    if (32 != 0.0) goto label_0x4b9e2c;
    if ((d9 + -128) != 16) goto label_0x4b9e30;
    goto label_0x4b9e8c;

label_0x4b9e30: ;
    r34 = DYMsg(self, @selector(tableView));
    r35 = DYMsg(r34, @selector(setContentInset:), v2);
    r36 = DYMsg(self, @selector(tableView));
    r37 = DYMsg(r36, @selector(setScrollIndicatorInsets:), v2);

label_0x4b9e8c: ;
    r38 = DYMsg(self, @selector(hasPositionedTopOffset));
    if ((r38 & 1)) goto label_0x4b9f14;
    r39 = DYMsg(self, @selector(view));
    r40 = DYMsg(r39, @selector(window));
    if (!r40) goto label_0x4b9f14;
    r41 = DYMsg(self, @selector(setHasPositionedTopOffset:), 1);
    r42 = DYMsg(self, @selector(tableView));
    r43 = DYMsg(r42, @selector(contentOffset));
    if (d9 <= 0.5) goto label_0x4b9f14;
    r44 = DYMsg(self, @selector(tableView));
    r45 = DYMsg(r44, @selector(setContentOffset:), 1);

label_0x4b9f14: ;
    return;

label_0x4b9e2c: ;
    return;
}

// [0x4b9f1c..0x4ba074]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsViewController")), @selector(viewWillAppear:), viewWillAppear);
    (*DYVal(0x891058)) = /* weak */ self;
    r2 = hook_or_fn_0x3813b0(self, self, viewWillAppear);
    r3 = DYMsg(self, @selector(navigationController));
    if (!r3) goto label_0x4ba060;
    r4 = DYMsg(self, @selector(hasSavedNavState));
    if ((r4 & 1)) goto label_0x4b9f8c;
    r5 = DYMsg(self, @selector(setHasSavedNavState:), 1);
    r6 = DYMsg(r3, @selector(isNavigationBarHidden));
    r7 = DYMsg(self, @selector(setPrevNavBarHidden:), r6);
    r8 = DYMsg(r3, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    r9 = DYMsg(r3, @selector(interactivePopGestureRecognizer));
    if (!r9) goto label_0x4ba060;
    r10 = DYMsg(self, @selector(prevPopDelegate));
    if (r10) goto label_0x4ba024;
    r11 = DYMsg(r3, @selector(interactivePopGestureRecognizer));
    r12 = DYMsg(r11, @selector(delegate));
    if (r12 == self) goto label_0x4ba028;
    r13 = DYMsg(r3, @selector(interactivePopGestureRecognizer));
    r14 = DYMsg(r13, @selector(delegate));
    r15 = DYMsg(self, @selector(setPrevPopDelegate:), r14);

label_0x4ba028: ;
    r16 = DYMsg(r3, @selector(interactivePopGestureRecognizer));
    r17 = DYMsg(r16, @selector(setDelegate:), self);
    r18 = DYMsg(r3, @selector(interactivePopGestureRecognizer));
    r19 = DYMsg(r18, @selector(setEnabled:), 1);

label_0x4ba060: ;
    r20 = DYMsg(self, @selector(reloadSettingsUI));
    return;

label_0x4b9f8c: ;
label_0x4ba024: ;
    return;
}

// [0x4ba074..0x4ba174]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsViewController")), @selector(viewWillDisappear:), viewWillDisappear);
    r2 = DYMsg(self, @selector(navigationController));
    if (!r2) goto label_0x4ba168;
    r3 = DYMsg(r2, @selector(topViewController));
    r4 = DYMsg(objc_getClass("DISettingsViewController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, viewWillDisappear);
    if ((r5 & 1)) goto label_0x4ba164;
    r6 = DYMsg(self, @selector(prevNavBarHidden));
    r7 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), r6, viewWillDisappear);
    r8 = DYMsg(r2, @selector(interactivePopGestureRecognizer));
    if (!r8) goto label_0x4ba164;
    r9 = DYMsg(r2, @selector(interactivePopGestureRecognizer));
    r10 = DYMsg(r9, @selector(delegate));
    if (r10 != self) goto label_0x4ba164;
    r11 = DYMsg(self, @selector(prevPopDelegate));
    r12 = DYMsg(r2, @selector(interactivePopGestureRecognizer));
    r13 = DYMsg(r12, @selector(setDelegate:), r11);
    return;

label_0x4ba164: ;
label_0x4ba168: ;
    return;
}

// [0x4ba174..0x4ba1c0]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(navigationController));
    r2 = DYMsg(r1, @selector(viewControllers));
    r3 = DYMsg(r2, @selector(count));
    return (r3 > 1);
}

// [0x4ba1c0..0x4ba278]
- (void)handleBackTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(navigationController));
    if (!r1) goto label_0x4ba24c;
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(viewControllers));
    r4 = DYMsg(r3, @selector(count));
    if (r4 < 2) goto label_0x4ba24c;
    r5 = DYMsg(self, @selector(navigationController));
    r6 = DYMsg(r5, @selector(popViewControllerAnimated:), 1);
    return;

label_0x4ba24c: ;
    r7 = DYMsg(r5, @selector(presentingViewController));
    if (!r7) goto label_0x4ba270;
    DYMsg(r5, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;

label_0x4ba270: ;
    return;
}

// [0x4ba278..0x4ba8d4] // Keys: DYInsAuthStatusEntry, DYInsStyleEnabled
- (void)reloadSettingsUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85;
    DYVal local_0x120, local_0x160, local_0x1e0, local_0x260, local_0x30, local_0x70, local_0x98, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    double d10 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(applyThemeAppearance));
    r2 = DYMsg(self, @selector(activeSections));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0x100), 16);
    if (!r3) goto label_0x4ba4b4;

label_0x4ba2d4: ;

label_0x4ba2d8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4ba2e8;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x4ba2e8: ;
    r5 = DYMsg(v8[0], @selector(itemArray));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x260, 16);
    if (!r6) goto label_0x4ba494;

label_0x4ba31c: ;

label_0x4ba320: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4ba330;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x4ba330: ;
    r8 = DYMsg(v8[0], @selector(identifier));
    r9 = DYMsg(r8, @selector(isEqualToString:), @"DYInsAuthStatusEntry");
    if (!r9) goto label_0x4ba36c;
    r10 = hook_or_fn_0x47c758(r8, @"DYInsAuthStatusEntry");
    r11 = DYMsg(v8[0], @selector(setDetail:), r10);
    goto label_0x4ba3b4;
    r12 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bf49, r10);
    if (!r12) goto label_0x4ba3b4;
    r13 = (r12[0x10])(r12, 0x88bf49, r10);
    r14 = DYMsg(v8[0], @selector(setDetail:), ((r13 == 0) ? DYVal(@"" ) : DYVal(r13)));
    r15 = DYMsg(v8[0], @selector(type));
    if (r15 != 6) goto label_0x4ba47c;
    r16 = DYMsg(v8[0], @selector(identifier));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x4ba478;
    r18 = DYMsg(v8[0], @selector(identifier));
    r19 = DYMsg(r18, @selector(isEqualToString:), @"DYInsStyleEnabled");
    if ((r19 & 1)) goto label_0x4ba47c;
    r20 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r21 = DYMsg(v8[0], @selector(identifier));
    r22 = DYMsg(r20, @selector(objectForKey:), r21);
    if (!r22) goto label_0x4ba47c;
    r23 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r24 = DYMsg(v8[0], @selector(identifier));
    r25 = DYMsg(r23, @selector(boolForKey:), r24);
    r26 = DYMsg(v8[0], @selector(setIsSwitchOn:), r25);
    if ((0 + 1) < r6) goto label_0x4ba320;
    r27 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x260, 16);
    if (r27) goto label_0x4ba31c;
    if ((r24 + 1) < @selector(iconOnlyMode)) goto label_0x4ba2d8;
    r28 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0x100), 16);
    if (r28) goto label_0x4ba2d4;
    r29 = DYMsg(self, @selector(activeSections));
    r30 = hook_or_fn_0x4bef54(r29, 0x88bf49, &local_0x120, (v29 - 0x100));
    r31 = DYMsg(self, @selector(heroCard));
    r32 = DYMsg(r31, @selector(refreshState));
    r33 = DYMsg(self, @selector(isRootPage));
    if (!r33) goto label_0x4ba674;
    r34 = DYMsg(self, @selector(heroCard));
    if (!r34) goto label_0x4ba674;
    r35 = DYMsg(self, @selector(tableView));
    r36 = DYMsg(r35, @selector(tableHeaderView));
    if (!r36) goto label_0x4ba674;
    r37 = DYMsg(self, @selector(view));
    r38 = DYMsg(r37, @selector(bounds));
    r39 = DYCallSDK(CGRectGetWidth, r38, 0x88bf49, &local_0x120, (v29 - 0x100));
    r40 = DYMsg(self, @selector(heroCard));
    r41 = DYMsg(r40, @selector(preferredHeightForWidth:), &local_0x120);
    r42 = DYMsg(self, @selector(heroCard));
    r43 = DYMsg(r42, @selector(frame));
    r44 = DYCallSDK(CGRectGetHeight, r43, 0x88bf49, &local_0x120, (v29 - 0x100));
    if (d10 <= 0.5) goto label_0x4ba674;
    r45 = DYMsg(self, @selector(tableView));
    r46 = DYMsg(r45, @selector(tableHeaderView));
    r47 = DYMsg(self, @selector(heroCard));
    r48 = DYMsg(r47, @selector(setFrame:), CGRectMake(0.0, 6, d2, d3));
    r49 = DYMsg(self, @selector(searchCardView));
    if (!r49) goto label_0x4ba644;
    r50 = DYMsg(self, @selector(searchCardView));
    r51 = DYMsg(r50, @selector(setFrame:), CGRectMake(16, 6, d2, 42));

label_0x4ba644: ;
    r52 = DYMsg(r46, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, (d9 + 4)));
    r53 = DYMsg(self, @selector(tableView));
    r54 = DYMsg(r53, @selector(setTableHeaderView:), r46);
    if (!(*DYVal(0x891070))) goto label_0x4ba770;
    r55 = DYMsg(self, @selector(tableView));
    r56 = DYMsg(r55, @selector(visibleCells));
    r57 = DYMsg(r56, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e0, 16);
    if (!r57) goto label_0x4ba718;

label_0x4ba6c8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4ba6d8;
    r58 = DYCallSDK(objc_enumerationMutation, r56);

label_0x4ba6d8: ;
    r59 = DYMsg(objc_getClass("DISettingsRowCell"), @selector(class));
    r60 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r59);
    if (!(r60 & 1)) goto label_0x4ba700;
    r61 = DYMsg(v8[0], @selector(refreshAppearanceInPlaceExcludingSwitch:), (*DYVal(0x891070)));
    if ((0 + 1) < r57) goto label_0x4ba6cc;
    r62 = DYMsg(r56, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e0, 16);
    if (r62) goto label_0x4ba6c8;
    *&local_0x98 = /* weak */ self;
    r63 = DYCallSDK(dispatch_time, 0, 0xaba9500, &local_0xa0, &local_0x1e0);
    r64 = DYCallSDK(dispatch_after, r63, dispatch_main_q, &local_0x70, &local_0x1e0);
    goto label_0x4ba8bc;

label_0x4ba770: ;
    r65 = DYMsg(self, @selector(cachedVisibleItems));
    r66 = DYMsg(r65, @selector(count));
    r67 = DYMsg(self, @selector(activeSections));
    r68 = DYMsg(r67, @selector(count));
    if (r66 != r68) goto label_0x4ba880;
    r69 = DYMsg(self, @selector(cachedVisibleItems));
    r70 = DYMsg(r69, @selector(count));
    r71 = DYMsg(self, @selector(tableView));
    r72 = DYMsg(r71, @selector(numberOfSections));
    if (r70 != r72) goto label_0x4ba888;
    r73 = DYMsg(self, @selector(applyAnimatedVisibilityDiff));
    r74 = DYMsg(self, @selector(tableView));
    r75 = DYMsg(r74, @selector(visibleCells));
    r76 = DYMsg(r75, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x160, 16);
    if (!r76) goto label_0x4ba8b8;

label_0x4ba830: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4ba840;
    r77 = DYCallSDK(objc_enumerationMutation, r75);

label_0x4ba840: ;
    r78 = DYMsg(objc_getClass("DISettingsRowCell"), @selector(class));
    r79 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r78);
    if (!(r79 & 1)) goto label_0x4ba860;
    r80 = DYMsg(v8[0], @selector(refreshAppearanceInPlaceExcludingSwitch:), 0);
    if ((0 + 1) < r76) goto label_0x4ba834;
    r81 = DYMsg(r75, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x160, 16);
    if (r81) goto label_0x4ba830;
    goto label_0x4ba8b8;

label_0x4ba888: ;
    r82 = DYMsg(self, @selector(computeVisibleSnapshot));
    r83 = DYMsg(self, @selector(setCachedVisibleItems:), r82);
    r84 = DYMsg(self, @selector(tableView));
    r85 = DYMsg(r84, @selector(reloadData));
    if (stack_chk_guard != v8) goto label_0x4ba8d0;
    return;

label_0x4ba8d0: ;

label_0x4ba36c: ;
label_0x4ba3b4: ;
label_0x4ba478: ;
label_0x4ba47c: ;
label_0x4ba494: ;
label_0x4ba4b4: ;
label_0x4ba674: ;
label_0x4ba6cc: ;
label_0x4ba700: ;
label_0x4ba718: ;
label_0x4ba834: ;
label_0x4ba860: ;
label_0x4ba880: ;
label_0x4ba8b8: ;
label_0x4ba8bc: ;
    return;
}

// [0x4ba8d4..0x4ba980]
- (void)scrollViewDidScroll:(id)scrollViewDidScroll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(tableView));
    r2 = DYMsg(r1, @selector(adjustedContentInset));
    r3 = DYMsg(scrollViewDidScroll, @selector(contentOffset));
    r4 = DYMsg(self, @selector(topBarBlur));
    r5 = DYMsg(r4, @selector(setAlpha:), 0.0);
    r6 = DYMsg(self, @selector(topBarHairline));
    r7 = DYMsg(r6, @selector(setAlpha:), 0.0);
    r8 = DYMsg(self, @selector(navTitleLabel));
    r9 = DYMsg(r8, @selector(setAlpha:), 0.0);
    return;
}

// [0x4ba980..0x4ba9fc]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(activeSections));
    r2 = DYMsg(self, @selector(cachedVisibleItems));
    r3 = DYMsg(r2, @selector(count));
    r4 = DYMsg(r1, @selector(count));
    if (r3 == r4) goto label_0x4ba9e8;
    r5 = DYMsg(self, @selector(computeVisibleSnapshot));
    r6 = DYMsg(self, @selector(setCachedVisibleItems:), r5);
    r7 = DYMsg(r1, @selector(count));
    return r7;

label_0x4ba9e8: ;
    return (NSInteger)DYVal();
}

// [0x4ba9fc..0x4baa54]
- (BOOL)isSectionCollapsible:(id)isSectionCollapsible {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(isSearching));
    if (!(r1 & 1)) goto label_0x4baa24;
    goto label_0x4baa44;

label_0x4baa24: ;
    r2 = DYCallSDK(objc_getAssociatedObject, isSectionCollapsible, 0x88bf51);
    r3 = DYMsg(r2, @selector(boolValue));
    return r3;

label_0x4baa44: ;
    return (BOOL)DYVal();
}

// [0x4baa54..0x4baacc]
- (BOOL)isSectionExpanded:(id)isSectionExpanded {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(isSectionCollapsible:), isSectionExpanded);
    if (!r1) goto label_0x4baab8;
    r2 = DYMsg(isSectionExpanded, @selector(sectionHeaderTitle));
    r3 = DYMsg(self, @selector(expandedSections));
    r4 = DYMsg(r3, @selector(containsObject:), ((r2 == 0) ? DYVal(@"" ) : DYVal(r2)));
    goto label_0x4baabc;

label_0x4baab8: ;
    return 1;

label_0x4baabc: ;
    return (BOOL)DYVal();
}

// [0x4baacc..0x4bac24]
- (void)handleToggleCollapsibleSection:(id)handleToggleCollapsibleSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v2;
    r1 = DYMsg(handleToggleCollapsibleSection, @selector(tag));
    r2 = DYMsg(self, @selector(activeSections));
    if (((r1 >> 63) & 1)) goto label_0x4bac18;
    r3 = DYMsg(r2, @selector(count));
    if (r1 >= r3) goto label_0x4bac18;
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r1);
    r5 = DYMsg(r4, @selector(sectionHeaderTitle));
    r6 = DYMsg(self, @selector(expandedSections));
    if (r6) goto label_0x4bab70;
    r7 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r8 = DYMsg(self, @selector(setExpandedSections:), r7);

label_0x4bab70: ;
    r9 = DYMsg(self, @selector(expandedSections));
    r10 = DYMsg(r9, @selector(containsObject:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    r11 = DYMsg(self, @selector(expandedSections));
    if (!r10) goto label_0x4babac;
    r12 = DYMsg(r11, @selector(removeObject:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    goto label_0x4babb0;

label_0x4babac: ;
    r13 = DYMsg(v0, @selector(addObject:), v2);
    r14 = DYMsg(self, @selector(computeVisibleSnapshot));
    r15 = DYMsg(self, @selector(setCachedVisibleItems:), r14);
    r16 = DYMsg(self, @selector(tableView));
    r17 = DYMsg(objc_getClass("NSIndexSet"), @selector(indexSetWithIndex:), r1);
    r18 = DYMsg(r16, @selector(reloadSections:withRowAnimation:), r17, 100);

label_0x4bac18: ;
    return;

label_0x4babb0: ;
    return;
}

// [0x4bac24..0x4bac54]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(visibleItemsForSectionIndex:), numberOfRowsInSection);
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x4bac54..0x4bad3c]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = DYMsg(self, @selector(activeSections));
    r2 = DYMsg(heightForRowAtIndexPath, @selector(section));
    if (((r2 >> 63) & 1)) goto label_0x4bad10;
    r3 = DYMsg(heightForRowAtIndexPath, @selector(section));
    r4 = DYMsg(r1, @selector(count));
    if (r3 >= r4) goto label_0x4bad10;
    r5 = DYMsg(heightForRowAtIndexPath, @selector(section));
    r6 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(self, @selector(visibleItemsInSection:), r6);
    r8 = DYMsg(heightForRowAtIndexPath, @selector(row));
    if (((r8 >> 63) & 1)) goto label_0x4bad18;
    r9 = DYMsg(heightForRowAtIndexPath, @selector(row));
    r10 = DYMsg(r7, @selector(count));
    if (r9 >= r10) goto label_0x4bad18;
    r11 = DYMsg(heightForRowAtIndexPath, @selector(row));
    r12 = DYMsg(r7, @selector(objectAtIndexedSubscript:), r11);
    r13 = DYMsg(tableView, @selector(bounds));
    r14 = DYCallSDK(CGRectGetWidth, r13, v30, r11, heightForRowAtIndexPath);
    r15 = DYMsg(objc_getClass("DISettingsRowCell"), @selector(preferredHeightForItem:tableWidth:), r12, heightForRowAtIndexPath);
    goto label_0x4bad1c;
    goto label_0x4bad24;
    return tableView;

label_0x4bad10: ;
label_0x4bad18: ;
label_0x4bad1c: ;
label_0x4bad24: ;
    return (double)DYVal();
}

// [0x4bad3c..0x4bae08]
- (double)tableView:(id)tableView heightForHeaderInSection:(NSInteger)heightForHeaderInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(activeSections));
    if (((heightForHeaderInSection >> 63) & 1)) goto label_0x4badf8;
    r2 = DYMsg(r1, @selector(count));
    if (heightForHeaderInSection >= r2) goto label_0x4badf8;
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), heightForHeaderInSection);
    r4 = DYMsg(self, @selector(visibleItemsInSection:), r3);
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x4badc0;
    r6 = DYMsg(self, @selector(isSectionCollapsible:), r3);
    if (!(r6 & 1)) goto label_0x4badc8;
    goto label_0x4badf4;

label_0x4badc0: ;
    goto label_0x4badf4;

label_0x4badc8: ;
    r7 = DYMsg(r3, @selector(sectionHeaderTitle));
    r8 = DYMsg(r7, @selector(length));
    return 34;

label_0x4badf4: ;
label_0x4badf8: ;
    return (double)DYVal();
}

// [0x4bae08..0x4bb2c0]
- (id)tableView:(id)tableView viewForHeaderInSection:(NSInteger)viewForHeaderInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x10, local_0x38;
    DYVal v0, v3, v30, v4, v5;
    double d2 = 0.0;
    r1 = DYMsg(self, @selector(activeSections));
    r2 = DYMsg(tableView, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, tableView, v30, tableView, viewForHeaderInSection);
    if (((viewForHeaderInSection >> 63) & 1)) goto label_0x4bb06c;
    r4 = DYMsg(r1, @selector(count));
    if (viewForHeaderInSection >= r4) goto label_0x4bb06c;
    r5 = DYMsg(r1, @selector(objectAtIndexedSubscript:), viewForHeaderInSection);
    r6 = DYMsg(self, @selector(visibleItemsInSection:), r5);
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x4bb084;
    r8 = DYMsg(r5, @selector(sectionHeaderTitle));
    r9 = DYMsg(self, @selector(isSectionCollapsible:), r5);
    if (!r9) goto label_0x4bb09c;
    r10 = DYMsg(self, @selector(isSectionExpanded:), r5);
    r11 = DYMsg(DYMsg(objc_getClass("DISettingsBlockLayoutView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 52));
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(r11, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r15 = hook_or_fn_0x4b07bc(16777215, 0x212124, 0, viewForHeaderInSection);
    r16 = DYMsg(r14, @selector(setBackgroundColor:), r15);
    r17 = DYMsg(r14, @selector(layer));
    r18 = DYMsg(r17, @selector(setCornerRadius:), 14);
    r19 = DYMsg(r14, @selector(layer));
    r20 = DYMsg(r19, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r21 = DYMsg(r14, @selector(setTag:), viewForHeaderInSection);
    r22 = DYMsg(r14, @selector(addTarget:action:forControlEvents:), self, @selector(handleToggleCollapsibleSection:), 64);
    r23 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r24 = DYMsg(r23, @selector(setText:), r8);
    r25 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r8, @selector(handleToggleCollapsibleSection:));
    r26 = DYMsg(r23, @selector(setFont:), r25);
    r27 = DYMsg(r23, @selector(setLineBreakMode:), 4);
    r28 = hook_or_fn_0x4b078c(r27, 0x212124, 4, @selector(handleToggleCollapsibleSection:));
    r29 = DYMsg(r23, @selector(setTextColor:), r28);
    r30 = DYMsg(r23, @selector(setUserInteractionEnabled:), 0);
    r31 = DYMsg(r14, @selector(addSubview:), r23);
    r32 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r33 = DYMsg(r32, @selector(setText:), ((r10 != 0) ? DYVal(@"收起 ⌃" ) : DYVal(@"展开 ⌄")));
    r34 = DYMsg(r32, @selector(setTextAlignment:), 1);
    r35 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleToggleCollapsibleSection:));
    r36 = DYMsg(r32, @selector(setFont:), r35);
    if (!r10) goto label_0x4bb168;
    r37 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r35, @selector(handleToggleCollapsibleSection:), 64, v5);
    goto label_0x4bb17c;
    r38 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 0.964706, 0.01));
    goto label_0x4bb2a4;
    r39 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 0.964706, 0.01));
    goto label_0x4bb2a0;
    r40 = DYMsg(DYMsg(objc_getClass("DISettingsBlockLayoutView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 0.964706, 34));
    r41 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r42 = DYMsg(r40, @selector(setBackgroundColor:), r41);
    r43 = DYMsg(@selector(iconOnlyMode), @selector(length));
    if (!r43) goto label_0x4bb29c;
    r44 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r45 = DYMsg(r44, @selector(setText:), @selector(iconOnlyMode));
    r46 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @selector(iconOnlyMode), @selector(handleToggleCollapsibleSection:));
    r47 = DYMsg(r44, @selector(setFont:), r46);
    r48 = hook_or_fn_0x4b079c(r46, 0x212124, r46, @selector(handleToggleCollapsibleSection:));
    r49 = DYMsg(r44, @selector(setTextColor:), r48);
    r50 = DYMsg(r40, @selector(addSubview:), r44);
    r51 = DYMsg(r40, @selector(setOnLayout:), &local_0x10);
    r52 = DYMsg(r40, @selector(onLayout));
    return (r52[0x10])(r52, r40, &local_0x10, @selector(handleToggleCollapsibleSection:));
    goto label_0x4bb294;

label_0x4bb168: ;
    r53 = hook_or_fn_0x4b079c();
    r54 = DYMsg(r32, @selector(setTextColor:), r53);
    if (!(r10 & 1)) goto label_0x4bb1bc;
    r55 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r53, v3, v4, v5);
    goto label_0x4bb1e4;

label_0x4bb1bc: ;
    r56 = hook_or_fn_0x4b07bc(0, 16777215);

label_0x4bb1e4: ;
    r57 = DYMsg(r32, @selector(setBackgroundColor:), v0);
    r58 = DYMsg(r32, @selector(layer));
    r59 = DYMsg(r58, @selector(setCornerRadius:), 11);
    r60 = DYMsg(r32, @selector(setClipsToBounds:), 1);
    r61 = DYMsg(r32, @selector(setUserInteractionEnabled:), 0);
    r62 = DYMsg(r44, @selector(addSubview:), r32);
    r63 = DYMsg(r40, @selector(addSubview:), r44);
    r64 = DYMsg(r40, @selector(setOnLayout:), &local_0x38);
    r65 = DYMsg(r40, @selector(onLayout));
    return (r65[0x10])(r65, r40, &local_0x38);
    return r40;

label_0x4bb06c: ;
label_0x4bb084: ;
label_0x4bb09c: ;
label_0x4bb17c: ;
label_0x4bb294: ;
label_0x4bb29c: ;
label_0x4bb2a0: ;
label_0x4bb2a4: ;
    return (id)DYVal();
}

// [0x4bb2c0..0x4bb438]
- (double)tableView:(id)tableView heightForFooterInSection:(NSInteger)heightForFooterInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard, v2, v3, v30, v5;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(activeSections));
    if (((heightForFooterInSection >> 63) & 1)) goto label_0x4bb418;
    r2 = DYMsg(r1, @selector(count));
    if (heightForFooterInSection >= r2) goto label_0x4bb418;
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), heightForFooterInSection);
    r4 = DYMsg(self, @selector(visibleItemsInSection:), r3);
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x4bb404;
    r6 = DYMsg(r3, @selector(sectionFooterTitle));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x4bb40c;
    r8 = DYMsg(tableView, @selector(bounds));
    r9 = DYCallSDK(CGRectGetWidth, r8, v30, r3, heightForFooterInSection);
    if (0.01 <= 200) goto label_0x4bb384;
    r10 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r11 = DYMsg(r10, @selector(bounds));
    r12 = DYCallSDK(CGRectGetWidth, r11, v30, r3, heightForFooterInSection);

label_0x4bb384: ;
    r13 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r15 = DYMsg(r6, @selector(boundingRectWithSize:options:attributes:context:), 3, r14, 0, v5);
    goto label_0x4bb410;

label_0x4bb404: ;
    goto label_0x4bb414;

label_0x4bb40c: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x4bb434;
    return d0;

label_0x4bb434: ;

label_0x4bb410: ;
label_0x4bb414: ;
label_0x4bb418: ;
    return (double)DYVal();
}

// [0x4bb438..0x4bb648]
- (id)tableView:(id)tableView viewForFooterInSection:(NSInteger)viewForFooterInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x8;
    DYVal v3, v30;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(tableView, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30, tableView, viewForFooterInSection);
    if (d8 <= 200) goto label_0x4bb488;
    r3 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, v30, tableView, viewForFooterInSection);

label_0x4bb488: ;
    r6 = DYMsg(self, @selector(activeSections));
    if (((viewForFooterInSection >> 63) & 1)) goto label_0x4bb5ec;
    r7 = DYMsg(r6, @selector(count));
    if (viewForFooterInSection >= r7) goto label_0x4bb5ec;
    r8 = DYMsg(r6, @selector(objectAtIndexedSubscript:), viewForFooterInSection);
    r9 = DYMsg(self, @selector(visibleItemsInSection:), r8);
    r10 = DYMsg(r9, @selector(count));
    if (!r10) goto label_0x4bb604;
    r11 = DYMsg(r8, @selector(sectionFooterTitle));
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x4bb61c;
    r13 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r14 = DYMsg(r13, @selector(setText:), r11);
    r15 = DYMsg(r13, @selector(setNumberOfLines:), 0);
    r16 = DYMsg(r13, @selector(setLineBreakMode:), 0);
    r17 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, v3);
    r18 = DYMsg(r13, @selector(setFont:), r17);
    r19 = hook_or_fn_0x4b079c(r17, r17);
    r20 = DYMsg(r13, @selector(setTextColor:), r19);
    r21 = DYMsg(r13, @selector(sizeThatFits:), r19);
    r22 = DYMsg(DYMsg(objc_getClass("DISettingsBlockLayoutView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r23 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r24 = DYMsg(r22, @selector(setBackgroundColor:), r23);
    r25 = DYMsg(r22, @selector(addSubview:), r13);
    r26 = DYMsg(r22, @selector(setOnLayout:), &local_0x8);
    r27 = DYMsg(r22, @selector(onLayout));
    r28 = (r27[0x10])(r27, r22, &local_0x8);
    goto label_0x4bb630;
    r29 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 0.01));
    goto label_0x4bb638;
    r30 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 0.01));
    goto label_0x4bb634;
    r31 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 4));
    return r31;

label_0x4bb5ec: ;
label_0x4bb604: ;
label_0x4bb61c: ;
label_0x4bb630: ;
label_0x4bb634: ;
label_0x4bb638: ;
    return (id)DYVal();
}

// [0x4bb648..0x4bb730]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"di_row", cellForRowAtIndexPath);
    r2 = DYMsg(self, @selector(activeSections));
    r3 = DYMsg(cellForRowAtIndexPath, @selector(section));
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(self, @selector(visibleItemsInSection:), r4);
    r6 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(r5, @selector(count));
    if (r8 >= 2) goto label_0x4bb6e0;
    goto label_0x4bb70c;
    r9 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r9) goto label_0x4bb708;
    r10 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r11 = DYMsg(r5, @selector(count));
    goto label_0x4bb70c;

label_0x4bb708: ;
    r12 = DYMsg(r1, @selector(configureWithItem:position:), r7, 1);
    return r1;

label_0x4bb6e0: ;
label_0x4bb70c: ;
    return (id)DYVal();
}

// [0x4bb730..0x4bb878]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 0);
    r2 = DYMsg(self, @selector(activeSections));
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(self, @selector(visibleItemsInSection:), r4);
    r6 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (((r6 >> 63) & 1)) goto label_0x4bb864;
    r7 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r8 = DYMsg(r5, @selector(count));
    if (r7 >= r8) goto label_0x4bb864;
    r9 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r10 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r9);
    if (!r10) goto label_0x4bb860;
    r11 = DYMsg(r10, @selector(isEnable));
    if (!r11) goto label_0x4bb860;
    r12 = DYMsg(r10, @selector(cellType));
    if (r12 == 6) goto label_0x4bb860;
    r13 = DYCallSDK(objc_getAssociatedObject, r10, 0x88bf4c, r9, 0);
    if (r13) goto label_0x4bb85c;
    r14 = DYCallSDK(objc_getAssociatedObject, r10, 0x88bf4d, r9, 0);
    if (r14) goto label_0x4bb85c;
    (*DYVal(0x891058)) = /* weak */ self;
    r15 = DYMsg(r10, @selector(cellTappedBlock));
    if (!r15) goto label_0x4bb85c;
    r16 = hook_or_fn_0x4b0764(r15, self, r9, 0);
    r17 = DYMsg(r10, @selector(cellTappedBlock));
    (r17[0x10])(r17, self, r9, 0);
    return;
    return;

label_0x4bb85c: ;
label_0x4bb860: ;
label_0x4bb864: ;
    return;
}

// [0x4bb878..0x4bb884]
- (id)pageTitle {
    return self->_pageTitle;
}

// [0x4bb884..0x4bb890]
- (void)setPageTitle:(id)pageTitle {
    self->_pageTitle = pageTitle;
    return;
}

// [0x4bb890..0x4bb89c]
- (id)pageNote {
    return self->_pageNote;
}

// [0x4bb89c..0x4bb8a8]
- (void)setPageNote:(id)pageNote {
    self->_pageNote = pageNote;
    return;
}

// [0x4bb8a8..0x4bb8b4]
- (id)highlightKey {
    return self->_highlightKey;
}

// [0x4bb8b4..0x4bb8c0]
- (void)setHighlightKey:(id)highlightKey {
    self->_highlightKey = highlightKey;
    return;
}

// [0x4bb8c0..0x4bb8cc]
- (BOOL)isRootPage {
    return self->_isRootPage;
}

// [0x4bb8cc..0x4bb8d8]
- (void)setIsRootPage:(BOOL)isRootPage {
    self->_isRootPage = isRootPage;
    return;
}

// [0x4bb8d8..0x4bb8e4]
- (id)sections {
    return self->_sections;
}

// [0x4bb8e4..0x4bb910]
- (void)setSections:(id)sections {
    self->_sections = sections;
    return;
}

// [0x4bb910..0x4bb91c]
- (id)filteredSections {
    return self->_filteredSections;
}

// [0x4bb91c..0x4bb948]
- (void)setFilteredSections:(id)filteredSections {
    self->_filteredSections = filteredSections;
    return;
}

// [0x4bb948..0x4bb954]
- (id)searchIndex {
    return self->_searchIndex;
}

// [0x4bb954..0x4bb980]
- (void)setSearchIndex:(id)searchIndex {
    self->_searchIndex = searchIndex;
    return;
}

// [0x4bb980..0x4bb98c]
- (BOOL)isSearching {
    return self->_isSearching;
}

// [0x4bb98c..0x4bb998]
- (void)setIsSearching:(BOOL)isSearching {
    self->_isSearching = isSearching;
    return;
}

// [0x4bb998..0x4bb9a4]
- (id)expandedSections {
    return self->_expandedSections;
}

// [0x4bb9a4..0x4bb9d0]
- (void)setExpandedSections:(id)expandedSections {
    self->_expandedSections = expandedSections;
    return;
}

// [0x4bb9d0..0x4bb9dc]
- (id)searchCardView {
    return self->_searchCardView;
}

// [0x4bb9dc..0x4bba08]
- (void)setSearchCardView:(id)searchCardView {
    self->_searchCardView = searchCardView;
    return;
}

// [0x4bba08..0x4bba14]
- (id)searchField {
    return self->_searchField;
}

// [0x4bba14..0x4bba40]
- (void)setSearchField:(id)searchField {
    self->_searchField = searchField;
    return;
}

// [0x4bba40..0x4bba4c]
- (id)searchClearBtn {
    return self->_searchClearBtn;
}

// [0x4bba4c..0x4bba78]
- (void)setSearchClearBtn:(id)searchClearBtn {
    self->_searchClearBtn = searchClearBtn;
    return;
}

// [0x4bba78..0x4bba84]
- (id)emptySearchLabel {
    return self->_emptySearchLabel;
}

// [0x4bba84..0x4bbab0]
- (void)setEmptySearchLabel:(id)emptySearchLabel {
    self->_emptySearchLabel = emptySearchLabel;
    return;
}

// [0x4bbab0..0x4bbabc]
- (id)heroMasterItem {
    return self->_heroMasterItem;
}

// [0x4bbabc..0x4bbae8]
- (void)setHeroMasterItem:(id)heroMasterItem {
    self->_heroMasterItem = heroMasterItem;
    return;
}

// [0x4bbae8..0x4bbaf4]
- (id)tableView {
    return self->_tableView;
}

// [0x4bbaf4..0x4bbb20]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x4bbb20..0x4bbb2c]
- (id)topBarView {
    return self->_topBarView;
}

// [0x4bbb2c..0x4bbb58]
- (void)setTopBarView:(id)topBarView {
    self->_topBarView = topBarView;
    return;
}

// [0x4bbb58..0x4bbb64]
- (id)topBarMist {
    return self->_topBarMist;
}

// [0x4bbb64..0x4bbb90]
- (void)setTopBarMist:(id)topBarMist {
    self->_topBarMist = topBarMist;
    return;
}

// [0x4bbb90..0x4bbb9c]
- (id)topBarBlur {
    return self->_topBarBlur;
}

// [0x4bbb9c..0x4bbbc8]
- (void)setTopBarBlur:(id)topBarBlur {
    self->_topBarBlur = topBarBlur;
    return;
}

// [0x4bbbc8..0x4bbbd4]
- (id)topBarHairline {
    return self->_topBarHairline;
}

// [0x4bbbd4..0x4bbc00]
- (void)setTopBarHairline:(id)topBarHairline {
    self->_topBarHairline = topBarHairline;
    return;
}

// [0x4bbc00..0x4bbc0c]
- (id)backButton {
    return self->_backButton;
}

// [0x4bbc0c..0x4bbc38]
- (void)setBackButton:(id)backButton {
    self->_backButton = backButton;
    return;
}

// [0x4bbc38..0x4bbc44]
- (id)navTitleLabel {
    return self->_navTitleLabel;
}

// [0x4bbc44..0x4bbc70]
- (void)setNavTitleLabel:(id)navTitleLabel {
    self->_navTitleLabel = navTitleLabel;
    return;
}

// [0x4bbc70..0x4bbc7c]
- (id)footerSigLabel {
    return self->_footerSigLabel;
}

// [0x4bbc7c..0x4bbca8]
- (void)setFooterSigLabel:(id)footerSigLabel {
    self->_footerSigLabel = footerSigLabel;
    return;
}

// [0x4bbca8..0x4bbcb4]
- (id)heroCard {
    return self->_heroCard;
}

// [0x4bbcb4..0x4bbce0]
- (void)setHeroCard:(id)heroCard {
    self->_heroCard = heroCard;
    return;
}

// [0x4bbce0..0x4bbcec]
- (BOOL)hasSavedNavState {
    return self->_hasSavedNavState;
}

// [0x4bbcec..0x4bbcf8]
- (void)setHasSavedNavState:(BOOL)hasSavedNavState {
    self->_hasSavedNavState = hasSavedNavState;
    return;
}

// [0x4bbcf8..0x4bbd04]
- (BOOL)prevNavBarHidden {
    return self->_prevNavBarHidden;
}

// [0x4bbd04..0x4bbd10]
- (void)setPrevNavBarHidden:(BOOL)prevNavBarHidden {
    self->_prevNavBarHidden = prevNavBarHidden;
    return;
}

// [0x4bbd10..0x4bbd1c]
- (BOOL)hasPositionedTopOffset {
    return self->_hasPositionedTopOffset;
}

// [0x4bbd1c..0x4bbd28]
- (void)setHasPositionedTopOffset:(BOOL)hasPositionedTopOffset {
    self->_hasPositionedTopOffset = hasPositionedTopOffset;
    return;
}

// [0x4bbd28..0x4bbd44]
- (id)prevPopDelegate {
    return self->_prevPopDelegate;
}

// [0x4bbd44..0x4bbd54]
- (void)setPrevPopDelegate:(id)prevPopDelegate {
    self->_prevPopDelegate = prevPopDelegate;
    return;
}

// [0x4bbd54..0x4bbd60]
- (id)cachedVisibleItems {
    return self->_cachedVisibleItems;
}

// [0x4bbd60..0x4bbd8c]
- (void)setCachedVisibleItems:(id)cachedVisibleItems {
    self->_cachedVisibleItems = cachedVisibleItems;
    return;
}


@end
