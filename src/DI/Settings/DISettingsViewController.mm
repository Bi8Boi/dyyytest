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
    if (!*0x891058) goto label_0x4b52a4;
    r1 = [DISettingsViewController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, *0x891058, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4b52a4;
    r3 = [*0x891058 reloadSettingsUI];

label_0x4b52a4: ;
    return *0x891058;
}

#pragma mark - @implementation DISettingsViewController

@implementation DISettingsViewController

// [0x4b52b0..0x4b537c]
- (id)initWithTitle:(id)title sections:(id)sections note:(id)note isRoot:(BOOL)isRoot {
    DYVal r1, r2, r3, r4;
    r1 = [super initWithNibName:0 bundle:0];
    if (!r1) goto label_0x4b5364;
    r2 = title.copy;
    r1->_pageTitle = ((r2 == 0) ? @"DYins" : r2);
    r1->_sections = ((sections == 0) ? NSArray0__struct : sections);
    r3 = note.copy;
    r1->_pageNote = r3;
    r1->_isRootPage = isRoot;
    r4 = [(id)r1 setHidesBottomBarWhenPushed:1];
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
    r1 = [self viewIfLoaded];
    r2 = hook_or_fn_0x457224(r1, v30);
    r3 = [self setOverrideUserInterfaceStyle:((r2 == 0) ? 1 : (1 + 1))];
    r4 = [self navigationController];
    if (!r4) goto label_0x4b542c;
    r5 = [self navigationController];
    r6 = [(id)r5 view];
    r7 = [(id)r6 tag];
    if ((r7 - 0x18000) != 0x511) goto label_0x4b542c;
    r8 = [UIColor clearColor];
    goto label_0x4b5450;
    r9 = hook_or_fn_0x4b07bc(0xf4f4f6, 0, ((r2 == 0) ? 1 : (1 + 1)));

label_0x4b5450: ;
    r10 = [self view];
    r11 = [(id)r10 setBackgroundColor:r9];
    r12 = [self topBarBlur];
    r13 = [(id)r12 setHidden:1];
    r14 = [self topBarHairline];
    r15 = [(id)r14 setHidden:1];
    r16 = [self topBarMist];
    if (!r16) goto label_0x4b5568;
    r17 = [self overrideUserInterfaceStyle];
    r18 = [self topBarMist];
    r19 = [(id)r18 setHidden:0];
    r20 = [self topBarMist];
    r21 = [(id)r20 setLightBackdrop:(r17 != 2)];
    r22 = [self topBarMist];
    r23 = [(id)r22 setHasWallpaper:0];
    r24 = [self topBarMist];
    r25 = [(id)r24 setIntensity:0];
    r26 = [self topBarMist];
    r27 = [(id)r26 refreshAppearance];

label_0x4b5568: ;
    if (!0) goto label_0x4b55b0;
    r28 = [self viewIfLoaded];
    r29 = hook_or_fn_0x457224(r28);
    r30 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x4b55c0;

label_0x4b55b0: ;
    r31 = hook_or_fn_0x4be804();

label_0x4b55c0: ;
    r32 = [self backButton];
    r33 = [(id)r32 setBackgroundColor:r31];
    if (!0) goto label_0x4b55e4;
    r34 = hook_or_fn_0x4b078c(r28, r31);
    r35 = [self backButton];
    r36 = [(id)r35 setTintColor:r34];
    r37 = hook_or_fn_0x4b1798(r34, r34);
    r38 = [(id)r37 CGColor];
    r39 = [self backButton];
    r40 = [(id)r39 layer];
    r41 = [(id)r40 setBorderColor:r38];
    r42 = hook_or_fn_0x4be804(r37, r38);
    r43 = [self searchCardView];
    r44 = [(id)r43 setBackgroundColor:r42];
    r45 = hook_or_fn_0x4b1798(r42, r42);
    r46 = [(id)r45 CGColor];
    r47 = [self searchCardView];
    r48 = [(id)r47 layer];
    r49 = [(id)r48 setBorderColor:r46];
    r50 = [self isRootPage];
    if (!r50) goto label_0x4b5744;
    r51 = hook_or_fn_0x4bf2ac(r50, r46);
    r52 = [self setPageTitle:r51];
    r53 = [self navTitleLabel];
    r54 = [(id)r53 setText:r51];
    r55 = [NSString stringWithFormat:@"%@ · v%@"];
    r56 = [self footerSigLabel];
    r57 = [(id)r56 setText:r55];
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
    r1 = [self applyThemeAppearance];
    r2 = [self tableView];
    r3 = [(id)r2 reloadData];
    return;
}

// [0x4b5780..0x4b57cc]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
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
    r1 = [super viewDidLoad];
    r2 = [self applyThemeAppearance];
    r3 = [self view];
    r4 = [(id)r3 bounds];
    r5 = [[UITableView alloc] initWithFrame:1 style:v3];
    self->_tableView = r5;
    r6 = [self->_tableView setAutoresizingMask:18];
    r7 = [UIColor clearColor];
    r8 = [self->_tableView setBackgroundColor:r7];
    r9 = [self->_tableView setSeparatorStyle:0];
    r10 = [self->_tableView setShowsVerticalScrollIndicator:0];
    r11 = [self->_tableView setKeyboardDismissMode:1];
    r12 = [self->_tableView setDataSource:self];
    r13 = [self->_tableView setDelegate:self];
    r14 = [self->_tableView setRowHeight:self];
    r15 = hook_or_fn_0x038560(r14, 15, 0, 0);
    if (!r15) goto label_0x4b5890;
    r16 = [self->_tableView setSectionHeaderTopPadding:0];

label_0x4b5890: ;
    r17 = DY_SDK_CALL(NSSelectorFromString, @"topEdgeEffect");
    r18 = DY_SDK_CALL(objc_opt_respondsToSelector, self->_tableView, r17);
    if (!(r18 & 1)) goto label_0x4b58d8;
    r19 = objc_msgSend(self->_tableView, r17, v2);
    r20 = DY_SDK_CALL(objc_opt_respondsToSelector, r19, @selector(setHidden:));
    if (!(r20 & 1)) goto label_0x4b58d4;
    r21 = [(id)r19 setHidden:1];

label_0x4b58d8: ;
    r22 = [DISettingsRowCell class];
    r23 = [self->_tableView registerClass:r22 forCellReuseIdentifier:@"di_row"];
    r24 = [self view];
    r25 = [(id)r24 addSubview:self->_tableView];
    r26 = [UIView new];
    self->_topBarView = r26;
    r27 = [UIColor clearColor];
    r28 = [self->_topBarView setBackgroundColor:r27];
    r29 = [self->_topBarView setClipsToBounds:0];
    r30 = [self view];
    r31 = [(id)r30 addSubview:self->_topBarView];
    r32 = [[TKKSFeatherMistView alloc] initWithBottom:0];
    self->_topBarMist = r32;
    r33 = [self->_topBarMist setUserInteractionEnabled:0];
    r34 = [self->_topBarView addSubview:self->_topBarMist];
    r35 = [UIBlurEffect effectWithStyle:10];
    r36 = [[UIVisualEffectView alloc] initWithEffect:r35];
    self->_topBarBlur = r36;
    r37 = [self->_topBarBlur setAlpha:0.0];
    r38 = [self->_topBarBlur setHidden:1];
    r39 = [self->_topBarView addSubview:self->_topBarBlur];
    r40 = [UIView new];
    self->_topBarHairline = r40;
    r41 = hook_or_fn_0x4bea60(self->_topBarHairline, self->_topBarBlur, @"di_row");
    r42 = [self->_topBarHairline setBackgroundColor:r41];
    r43 = [self->_topBarHairline setAlpha:0.0];
    r44 = [self->_topBarHairline setHidden:1];
    r45 = [self->_topBarView addSubview:self->_topBarHairline];
    r46 = [UIButton buttonWithType:0];
    self->_backButton = r46;
    r47 = hook_or_fn_0x4be804(self->_backButton, 0, @"di_row");
    r48 = [self->_backButton setBackgroundColor:r47];
    r49 = [self->_backButton layer];
    r50 = [(id)r49 setCornerRadius:18];
    r51 = [self->_backButton layer];
    r52 = [(id)r51 setBorderWidth:0.5];
    r53 = hook_or_fn_0x4b1798(r51, r47, @"di_row");
    r54 = [(id)r53 CGColor];
    r55 = [self->_backButton layer];
    r56 = [(id)r55 setBorderColor:r54];
    r57 = hook_or_fn_0x4b078c(r53, r54, @"di_row");
    r58 = [self->_backButton setTintColor:r57];
    r59 = hook_or_fn_0x41bf20(@"arrow_back", r57, @"di_row");
    r60 = [(id)r59 imageWithRenderingMode:2];
    r61 = [self->_backButton setImage:r60 forState:0];
    r62 = [self->_backButton addTarget:self action:@selector(handleBackTap) forControlEvents:64];
    r63 = [self->_topBarView addSubview:self->_backButton];
    r64 = [UILabel new];
    self->_navTitleLabel = r64;
    r65 = [self pageTitle];
    r66 = [self->_navTitleLabel setText:r65];
    r67 = [self->_navTitleLabel setTextAlignment:1];
    r68 = [UIFont systemFontOfSize:1 weight:@selector(handleBackTap)];
    r69 = [self->_navTitleLabel setFont:r68];
    r70 = hook_or_fn_0x4b078c(r68, r68, @selector(handleBackTap));
    r71 = [self->_navTitleLabel setTextColor:r70];
    r72 = [self->_navTitleLabel setAlpha:0.0];
    r73 = [self->_topBarView addSubview:self->_navTitleLabel];
    r74 = [self buildTableHeaderAndFooter];
    r75 = [self isRootPage];
    if (!r75) goto label_0x4b5ba8;
    r76 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleSearchResultLongPress:)];
    r77 = [(id)r76 setMinimumPressDuration:self];
    r78 = [self tableView];
    r79 = [(id)r78 addGestureRecognizer:r76];

label_0x4b5ba8: ;
    r80 = [self sections];
    r81 = hook_or_fn_0x4bef54(r80);
    r82 = NSNotificationCenter.defaultCenter;
    r83 = [(id)r82 addObserver:self selector:@selector(handlePluginThemeDidChange) name:@"DYInsThemeDidChangeNotification" object:0];
    return;
    if (w1 != 1) goto label_0x4b5c14;
    r84 = DY_SDK_CALL(objc_begin_catch, r60, self, @selector(handlePluginThemeDidChange));
    r85 = DY_SDK_CALL(objc_end_catch, r84, self, @selector(handlePluginThemeDidChange));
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
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self highlightKey];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x4b5c8c;
    r4 = [self highlightKey];
    r5 = [self setHighlightKey:0];
    r6 = [self scrollToAndHighlightKey:r4];
    r7 = [self isRootPage];
    if (!r7) goto label_0x4b5db4;
    if ((g_data_0x88bf4e & 1)) goto label_0x4b5db4;
    r8 = [self presentedViewController];
    if (!r8) goto label_0x4b5cc8;
    goto label_0x4b5db4;
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [(id)r9 boolForKey:@"DYInsWelcomeShown_v1"];
    if ((r10 & 1)) goto label_0x4b5db4;
    g_data_0x88bf4e = 1;
    *(v29 - 0x58) = /* weak */ self;
    r11 = hook_or_fn_0x4bf2ac(self, self, @"DYInsWelcomeShown_v1");
    r12 = [NSString stringWithFormat:@"欢迎使用 %@"];
    r13 = [DAITheme presentWelcomeSheetFromViewController:self title:r12 subtitle:@"极简 Ins 美学 · 永久完全免费" clauses:@[@"1. 永久免费：DYins 为兴趣开发的免费插件，不收任何费用；若花钱购买请立刻退款举报。", @"2. 开源致谢：部分实现思路参考并感谢 DYKiller、DYYY、DY778、DouyinHelperLite 等开源项目。", @"3. 免责声明：仅限个人学习与美学体验，严禁倒卖及违法违规用途，一切后果自负，与作者无关。"] checkboxText:@"我已阅读并知晓：DYins 完全免费，严禁倒卖与违规使用" countdownSeconds:3 confirmButtonTitle:@"我知道了" cancelButtonTitle:@"暂不使用" onAccepted:v10 onCancelled:v11];
    r14 = [self isRootPage];
    if (!r14) goto label_0x4b5e3c;
    if ((g_data_0x88bf4f & 1)) goto label_0x4b5e3c;
    r15 = [self presentedViewController];
    if (!r15) goto label_0x4b5de4;
    goto label_0x4b5e3c;

label_0x4b5de4: ;
    r16 = hook_or_fn_0x3812a4();
    if ((r16 & 1)) goto label_0x4b5e3c;
    g_data_0x88bf4f = 1;
    *(v29 - 0x58) = /* weak */ self;
    r17 = DY_SDK_CALL(dispatch_time, 0, 0x1ad27480);
    r18 = DY_SDK_CALL(dispatch_after, r17, dispatch_main_q, &local_0x28);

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
    r1 = [computeVisibleItemsInSection itemArray];
    r2 = [self isSearching];
    if (!r2) goto label_0x4b5ea8;
    goto label_0x4b8044;
    r3 = [((r1 == 0) ? NSArray0__struct : r1) isSectionExpanded:computeVisibleItemsInSection];
    if (!r3) goto label_0x4b8040;
    r4 = [((r1 == 0) ? NSArray0__struct : r1) count];
    if (0 >= r4) goto label_0x4b802c;
    r5 = [((r1 == 0) ? NSArray0__struct : r1) objectAtIndexedSubscript:0];
    r6 = [(id)r5 identifier];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x4b6178;
    r8 = [(id)r5 identifier];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x4b6170;
    r10 = NSUserDefaults.standardUserDefaults;
    r11 = [(id)r8 isEqualToString:@"DYInsStyleDoubleTapLeft"];
    if ((r11 & 1)) goto label_0x4b5f48;
    r12 = [(id)r8 isEqualToString:@"DYInsStyleDoubleTapRight"];
    if (!r12) goto label_0x4b5f9c;

label_0x4b5f48: ;
    r13 = hook_or_fn_0x45e7d8();

label_0x4b5f4c: ;

label_0x4b5f50: ;
    if (!((v0 != 1) & 1)) goto label_0x4b617c;
    if (0) goto label_0x4b6188;

label_0x4b5f6c: ;
    r14 = [((r1 == 0) ? NSArray0__struct : r1) subarrayWithRange:0];
    r15 = [NSMutableArray arrayWithArray:r14];
    goto label_0x4b6188;

label_0x4b5f9c: ;
    r16 = [(id)r8 isEqualToString:@"DYInsStyleDoubleTapTop"];
    if ((r16 & 1)) goto label_0x4b5fc4;
    r17 = [(id)r8 isEqualToString:@"DYInsStyleDoubleTapBottom"];
    if (!r17) goto label_0x4b5fd0;

label_0x4b5fc4: ;
    r18 = hook_or_fn_0x45e7d8();

label_0x4b5fc8: ;
    goto label_0x4b5f50;

label_0x4b5fd0: ;
    r19 = [(id)r8 isEqualToString:@"DYInsStyleFeedDateCustomFmt"];
    if ((r19 & 1)) goto label_0x4b600c;
    r20 = [(id)r8 isEqualToString:@"DYInsStyleFeedDatePosition"];
    if ((r20 & 1)) goto label_0x4b600c;
    r21 = [(id)r8 isEqualToString:@"DYInsStyleFeedShowIP"];
    if (!r21) goto label_0x4b6024;

label_0x4b600c: ;

label_0x4b6018: ;
    r22 = [(id)v0 boolForKey:v2];

label_0x4b601c: ;
    goto label_0x4b5f54;

label_0x4b6024: ;
    r23 = [(id)r8 isEqualToString:@"DYInsStyleFeedShowCity"];
    if (!r23) goto label_0x4b605c;
    r24 = [(id)r14 boolForKey:@"DYInsStyleFeedDateNextToFollow"];
    if (!r24) goto label_0x4b7c4c;
    goto label_0x4b6018;

label_0x4b605c: ;
    r25 = [(id)r8 isEqualToString:@"DYInsStyleHomeTheme"];
    if ((r25 & 1)) goto label_0x4b60ac;
    r26 = [(id)r8 isEqualToString:@"DYInsStyleHomeDefaultSound"];
    if ((r26 & 1)) goto label_0x4b60ac;
    r27 = [(id)r8 isEqualToString:@"DYInsStyleHomeLogoText"];
    if ((r27 & 1)) goto label_0x4b60ac;
    r28 = [(id)r8 isEqualToString:@"DYInsStyleHomeLogoChevron"];
    if (!r28) goto label_0x4b60b4;

label_0x4b60ac: ;
    r29 = hook_or_fn_0x45c7b8();
    goto label_0x4b601c;

label_0x4b60b4: ;
    r30 = [(id)r8 isEqualToString:@"DYInsStyleTopBarAlwaysVisible"];
    if ((r30 & 1)) goto label_0x4b60f0;
    r31 = [(id)r8 isEqualToString:@"DYInsStyleTopBarHidePlus"];
    if ((r31 & 1)) goto label_0x4b60f0;
    r32 = [(id)r8 isEqualToString:@"DYInsStyleTopBarReelsTitle"];
    if (!r32) goto label_0x4b60f8;

label_0x4b60f0: ;
    r33 = hook_or_fn_0x4590c8();
    goto label_0x4b601c;

label_0x4b60f8: ;
    r34 = [(id)r8 isEqualToString:@"DYInsStylePlaybackToggle"];
    if ((r34 & 1)) goto label_0x4b6148;
    r35 = [(id)r8 isEqualToString:@"DYInsStyleFeedNoticeUnderAuthor"];
    if ((r35 & 1)) goto label_0x4b6148;
    r36 = [(id)r8 isEqualToString:@"DYInsStyleRightBottomMusicMode"];
    if ((r36 & 1)) goto label_0x4b6148;
    r37 = [(id)r8 isEqualToString:@"DYInsStyleRightStackSpacing"];
    if (!r37) goto label_0x4b6150;

label_0x4b6148: ;
    r38 = hook_or_fn_0x4509b4();
    goto label_0x4b601c;

label_0x4b6150: ;
    r39 = [(id)r8 isEqualToString:@"DYInsStyleFeedNoticeSimplify"];
    if (!r39) goto label_0x4b6194;
    r40 = hook_or_fn_0x4509b4(r39, @"DYInsStyleFeedNoticeSimplify");
    if (!(r40 & 1)) goto label_0x4b6334;

label_0x4b617c: ;
    if (!r15) goto label_0x4b6188;
    r41 = [(id)r15 addObject:r5];
    goto label_0x4b5ec4;

label_0x4b6194: ;
    r42 = [(id)r8 isEqualToString:@"DYInsStyleProfileNoteBubble"];
    if (!r42) goto label_0x4b61b0;
    r43 = hook_or_fn_0x45ee74(r42, @"DYInsStyleProfileNoteBubble");
    goto label_0x4b601c;

label_0x4b61b0: ;
    r44 = [(id)r8 isEqualToString:@"DYInsStyleProfileMoreMenuStyle"];
    if (r44) goto label_0x4b6230;
    r45 = [(id)r8 isEqualToString:@"DYInsStyleProfileTabStyle"];
    if ((r45 & 1)) goto label_0x4b6228;
    r46 = [(id)r8 isEqualToString:@"DYInsStyleProfileStatsCount"];
    if ((r46 & 1)) goto label_0x4b6228;
    r47 = [(id)r8 isEqualToString:@"DYInsStyleProfileStatSlot0"];
    if ((r47 & 1)) goto label_0x4b6228;
    r48 = [(id)r8 isEqualToString:@"DYInsStyleProfileStatSlot1"];
    if ((r48 & 1)) goto label_0x4b6228;
    r49 = [(id)r8 isEqualToString:@"DYInsStyleProfileStatSlot2"];
    if (!r49) goto label_0x4b6238;

label_0x4b6228: ;
    r50 = hook_or_fn_0x45ee74();
    if ((r50 & 1)) goto label_0x4b616c;

label_0x4b6230: ;
    r51 = hook_or_fn_0x45ee9c();
    goto label_0x4b601c;

label_0x4b6238: ;
    r52 = [(id)r8 isEqualToString:@"DYInsStyleProfileStatSlot3"];
    if (!r52) goto label_0x4b626c;
    r53 = hook_or_fn_0x45ee74(r52, @"DYInsStyleProfileStatSlot3");
    if ((r53 & 1)) goto label_0x4b625c;
    r54 = hook_or_fn_0x45ee9c(r53, @"DYInsStyleProfileStatSlot3");
    if (!r54) goto label_0x4b7c4c;

label_0x4b625c: ;
    r55 = hook_or_fn_0x45ef2c();
    goto label_0x4b5f54;

label_0x4b626c: ;
    r56 = [(id)r8 isEqualToString:@"DYInsXStyleActionGlass"];
    if ((r56 & 1)) goto label_0x4b6334;
    r57 = [(id)r8 isEqualToString:@"DYInsXStyleActionIconPreset"];
    if ((r57 & 1)) goto label_0x4b6334;
    r58 = [(id)r8 isEqualToString:@"DYInsXStyleCustomActionIcons"];
    if ((r58 & 1)) goto label_0x4b6334;
    r59 = [(id)r8 isEqualToString:@"DYInsXStyleActionOrder"];
    if ((r59 & 1)) goto label_0x4b6334;
    r60 = [(id)r8 isEqualToString:@"DYInsXStyleMusicDiscPos"];
    if ((r60 & 1)) goto label_0x4b6334;
    r61 = [(id)r8 isEqualToString:@"DYInsXStyleAvatarStoryRing"];
    if ((r61 & 1)) goto label_0x4b6334;
    r62 = [(id)r8 isEqualToString:@"DYInsXStyleCustomVerifiedIcon"];
    if ((r62 & 1)) goto label_0x4b6334;
    r63 = [(id)r8 isEqualToString:@"DYInsXStyleHideHandle"];
    if ((r63 & 1)) goto label_0x4b6334;
    r64 = [(id)r8 isEqualToString:@"DYInsXStyleLiveAdjust"];
    if ((r64 & 1)) goto label_0x4b6334;
    r65 = [(id)r8 isEqualToString:@"DYInsXStyleHideActionComment"];
    if (!r65) goto label_0x4b633c;

label_0x4b6334: ;
    r66 = hook_or_fn_0x44d0c8();
    goto label_0x4b601c;

label_0x4b633c: ;
    r67 = [(id)r8 isEqualToString:@"DYInsTopBarGlassStyle"];
    if (!r67) goto label_0x4b6360;
    r68 = hook_or_fn_0x45ecb0(r67, @"DYInsTopBarGlassStyle");
    if ((r68 & 1)) goto label_0x4b616c;
    r69 = hook_or_fn_0x45ecec(r68, @"DYInsTopBarGlassStyle");
    goto label_0x4b601c;

label_0x4b6360: ;
    r70 = [(id)r8 isEqualToString:@"DYInsDYskinHomeRailGlassStyle"];
    if ((r70 & 1)) goto label_0x4b63c4;
    r71 = [(id)r8 isEqualToString:@"DYInsDYskinHomeRailIconStyle"];
    if ((r71 & 1)) goto label_0x4b63c4;
    r72 = [(id)r8 isEqualToString:@"DYInsDYskinHomeRailAutoCollapse"];
    if ((r72 & 1)) goto label_0x4b63c4;
    r73 = [(id)r8 isEqualToString:@"DYInsDYskinHomeRailVerticalOffset"];
    if ((r73 & 1)) goto label_0x4b63c4;
    r74 = [(id)r8 isEqualToString:@"DYInsDYskinHomeRailLiveAdjust"];
    if (!r74) goto label_0x4b63d4;

label_0x4b63c4: ;
    goto label_0x4b6018;

label_0x4b63d4: ;
    r75 = [(id)r8 isEqualToString:@"DYInsDYskinHomeRailIconLike"];
    if ((r75 & 1)) goto label_0x4b644c;
    r76 = [(id)r8 isEqualToString:@"DYInsDYskinHomeRailIconLikeActive"];
    if ((r76 & 1)) goto label_0x4b644c;
    r77 = [(id)r8 isEqualToString:@"DYInsDYskinHomeRailIconComment"];
    if ((r77 & 1)) goto label_0x4b644c;
    r78 = [(id)r8 isEqualToString:@"DYInsDYskinHomeRailIconFav"];
    if ((r78 & 1)) goto label_0x4b644c;
    r79 = [(id)r8 isEqualToString:@"DYInsDYskinHomeRailIconFavActive"];
    if ((r79 & 1)) goto label_0x4b644c;
    r80 = [(id)r8 isEqualToString:@"DYInsDYskinHomeRailIconShare"];
    if (!r80) goto label_0x4b646c;
    r81 = [(id)r14 boolForKey:@"DYInsDYskinHomeRailEnabled"];
    if (!r81) goto label_0x4b7c4c;
    r82 = [(id)r14 integerForKey:@"DYInsDYskinHomeRailIconStyle"];
    goto label_0x4b5f50;

label_0x4b646c: ;
    r83 = [(id)r8 isEqualToString:@"DYInsDYskinHomeRailAutoCollapseSec"];
    if (!r83) goto label_0x4b6498;
    r84 = [(id)r14 boolForKey:@"DYInsDYskinHomeRailEnabled"];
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
    r88 = [(id)r14 boolForKey:@"DYInsDockCustomIconsEnabled"];
    goto label_0x4b64d4;

label_0x4b64cc: ;

label_0x4b64d4: ;
    r89 = [(id)r8 isEqualToString:@"DYInsDYskinDockHideBadges"];
    if ((r89 & 1)) goto label_0x4b5f54;
    r90 = [(id)r8 isEqualToString:@"DYInsDYskinDockGlow"];
    if ((r90 & 1)) goto label_0x4b5f54;
    r91 = [(id)r8 isEqualToString:@"DYInsDockCustomIconsEnabled"];
    if ((r91 & 1)) goto label_0x4b5f54;
    r92 = [(id)r8 isEqualToString:@"DYInsDockIconSlotHome"];
    if ((r92 & 1)) goto label_0x4b6d5c;
    r93 = [(id)r8 isEqualToString:@"DYInsDockIconSlotFriends"];
    if ((r93 & 1)) goto label_0x4b6d5c;
    r94 = [(id)r8 isEqualToString:@"DYInsDockIconSlotMessages"];
    if ((r94 & 1)) goto label_0x4b6d5c;
    r95 = [(id)r8 isEqualToString:@"DYInsDockIconSlotProfile"];
    if (r95) goto label_0x4b6d5c;
    r96 = [(id)r8 isEqualToString:@"DYInsDockIconSlotPublish"];
    if (!r96) goto label_0x4b6580;
    if (0) goto label_0x4b6924;
    goto label_0x4b7c4c;

label_0x4b6580: ;
    r97 = [(id)r8 isEqualToString:@"DYInsDockIconSlotSearch"];
    if (!r97) goto label_0x4b65a8;
    if (!0) goto label_0x4b7c4c;
    r98 = hook_or_fn_0x45b3a4(r97, @"DYInsDockIconSlotSearch");
    if ((r98 & 1)) goto label_0x4b616c;
    goto label_0x4b6924;

label_0x4b65a8: ;
    r99 = [(id)r8 isEqualToString:@"DYInsDockIconSlotFab"];
    if (!r99) goto label_0x4b65d0;
    if (!0) goto label_0x4b7c4c;
    r100 = hook_or_fn_0x45b354(r99, @"DYInsDockIconSlotFab");
    if ((r100 & 1)) goto label_0x4b616c;
    goto label_0x4b6924;

label_0x4b65d0: ;
    r101 = [(id)r8 isEqualToString:@"DYInsDYskinDockIconPreset"];
    if ((r101 & 1)) goto label_0x4b6670;
    r102 = [(id)r8 isEqualToString:@"DYInsDYskinDockOrder"];
    if ((r102 & 1)) goto label_0x4b6670;
    r103 = [(id)r8 isEqualToString:@"DYInsDYskinDockScale"];
    if ((r103 & 1)) goto label_0x4b6670;
    r104 = [(id)r8 isEqualToString:@"DYInsDYskinDockLength"];
    if ((r104 & 1)) goto label_0x4b6670;
    r105 = [(id)r8 isEqualToString:@"DYInsDYskinDockHeight"];
    if ((r105 & 1)) goto label_0x4b6670;
    r106 = [(id)r8 isEqualToString:@"DYInsDYskinDockFabMode"];
    if ((r106 & 1)) goto label_0x4b6670;
    r107 = [(id)r8 isEqualToString:@"DYInsDYskinDockAutoCollapseSec"];
    if ((r107 & 1)) goto label_0x4b6670;
    r108 = [(id)r8 isEqualToString:@"DYInsDYskinDockShowTitles"];
    if (!r108) goto label_0x4b6678;

label_0x4b6670: ;
    r109 = hook_or_fn_0x45b354();
    goto label_0x4b601c;

label_0x4b6678: ;
    r110 = [(id)r8 isEqualToString:@"DYInsDYskinDockBlurPercent"];
    if (!r110) goto label_0x4b6698;
    r111 = hook_or_fn_0x45b354(r110, @"DYInsDYskinDockBlurPercent");
    if (r111) goto label_0x4b6850;
    goto label_0x4b7c4c;

label_0x4b6698: ;
    r112 = [(id)r8 isEqualToString:@"DYInsDYskinDockFabSide"];
    if (!r112) goto label_0x4b66bc;
    r113 = hook_or_fn_0x45b354(r112, @"DYInsDYskinDockFabSide");
    if (!r113) goto label_0x4b7c4c;
    r114 = [(id)r14 integerForKey:@"DYInsDYskinDockFabMode"];
    goto label_0x4b69c8;

label_0x4b66bc: ;
    r115 = [(id)r8 isEqualToString:@"DYInsDYskinDockFabAction"];
    if (!r115) goto label_0x4b66e0;
    r116 = hook_or_fn_0x45b354(r115, @"DYInsDYskinDockFabAction");
    if (!r116) goto label_0x4b7c4c;
    r117 = [(id)r14 integerForKey:@"DYInsDYskinDockFabMode"];
    goto label_0x4b5f4c;

label_0x4b66e0: ;
    r118 = [(id)r8 isEqualToString:@"DYInsDYskinDockCollapseSide"];
    if ((r118 & 1)) goto label_0x4b6708;
    r119 = [(id)r8 isEqualToString:@"DYInsDYskinDockCollapseIcon"];
    if (!r119) goto label_0x4b672c;

label_0x4b6708: ;
    r120 = hook_or_fn_0x45b354();
    if (!r120) goto label_0x4b7c4c;
    r121 = [(id)r14 integerForKey:@"DYInsDYskinDockAutoCollapseSec"];
    goto label_0x4b5f54;

label_0x4b672c: ;
    r122 = [(id)r8 isEqualToString:@"DYInsDYskinDockTitleHome"];
    if ((r122 & 1)) goto label_0x4b677c;
    r123 = [(id)r8 isEqualToString:@"DYInsDYskinDockTitleFriends"];
    if ((r123 & 1)) goto label_0x4b677c;
    r124 = [(id)r8 isEqualToString:@"DYInsDYskinDockTitleMessage"];
    if ((r124 & 1)) goto label_0x4b677c;
    r125 = [(id)r8 isEqualToString:@"DYInsDYskinDockTitleMe"];
    if (!r125) goto label_0x4b6794;

label_0x4b677c: ;
    r126 = hook_or_fn_0x45b354();
    if (!r126) goto label_0x4b7c4c;
    goto label_0x4b6018;

label_0x4b6794: ;
    r127 = [(id)r8 isEqualToString:@"DYInsTabBarOrder"];
    if ((r127 & 1)) goto label_0x4b67e4;
    r128 = [(id)r8 isEqualToString:@"DYInsStyleTabBarScrollShrink"];
    if ((r128 & 1)) goto label_0x4b67e4;
    r129 = [(id)r8 isEqualToString:@"DYInsTabBarIdleShrinkSec"];
    if ((r129 & 1)) goto label_0x4b67e4;
    r130 = [(id)r8 isEqualToString:@"DYInsStyleTabBarHaptic"];
    if (!r130) goto label_0x4b67ec;

label_0x4b67e4: ;
    r131 = hook_or_fn_0x45b3a4();
    goto label_0x4b601c;

label_0x4b67ec: ;
    r132 = [(id)r8 isEqualToString:@"DYInsTabBarIdleShrinkPos"];
    if ((r132 & 1)) goto label_0x4b6828;
    r133 = [(id)r8 isEqualToString:@"DYInsTabBarIdleShrinkMode"];
    if ((r133 & 1)) goto label_0x4b6828;
    r134 = [(id)r8 isEqualToString:@"DYInsTabBarIdleShrinkSize"];
    if (!r134) goto label_0x4b683c;

label_0x4b6828: ;
    r135 = hook_or_fn_0x45b3a4();
    if (!r135) goto label_0x4b7c4c;
    r136 = hook_or_fn_0x45c628(r135);
    goto label_0x4b69cc;

label_0x4b683c: ;
    r137 = [(id)r8 isEqualToString:@"DYInsFauxGlassStyle"];
    if (!r137) goto label_0x4b6858;

label_0x4b6850: ;
    r138 = hook_or_fn_0x45a5f0();
    goto label_0x4b7730;

label_0x4b6858: ;
    r139 = [(id)r8 isEqualToString:@"DYInsTabBarBlurPercent"];
    if (!r139) goto label_0x4b6884;
    r140 = hook_or_fn_0x45a5f0(r139, @"DYInsTabBarBlurPercent");
    if (!r140) goto label_0x4b616c;
    r141 = hook_or_fn_0x45b3a4(r140, @"DYInsTabBarBlurPercent");
    if (!r141) goto label_0x4b7c4c;
    r142 = hook_or_fn_0x45c78c(r141, @"DYInsTabBarBlurPercent");
    goto label_0x4b601c;

label_0x4b6884: ;
    r143 = [(id)r8 isEqualToString:@"DYInsDuoDockIconStyle"];
    if ((r143 & 1)) goto label_0x4b6924;
    r144 = [(id)r8 isEqualToString:@"DYInsDuoDockOrder"];
    if ((r144 & 1)) goto label_0x4b6924;
    r145 = [(id)r8 isEqualToString:@"DYInsDuoDockSide"];
    if ((r145 & 1)) goto label_0x4b6924;
    r146 = [(id)r8 isEqualToString:@"DYInsDuoDockAutoCollapse"];
    if ((r146 & 1)) goto label_0x4b6924;
    r147 = [(id)r8 isEqualToString:@"DYInsDuoDockLiveAdjust"];
    if ((r147 & 1)) goto label_0x4b6924;
    r148 = [(id)r8 isEqualToString:@"DYInsDuoExtraBtnAction"];
    if ((r148 & 1)) goto label_0x4b6924;
    r149 = [(id)r8 isEqualToString:@"DYInsDuoExtraSearchBtn"];
    if ((r149 & 1)) goto label_0x4b6924;
    r150 = [(id)r8 isEqualToString:@"DYInsDuoHideControlsMaster"];
    if (!r150) goto label_0x4b692c;

label_0x4b6924: ;
    r151 = hook_or_fn_0x45a55c();
    goto label_0x4b601c;

label_0x4b692c: ;
    r152 = [(id)r8 isEqualToString:@"DYInsXStyleHideDockHome"];
    if ((r152 & 1)) goto label_0x4b6990;
    r153 = [(id)r8 isEqualToString:@"DYInsXStyleHideDockFriends"];
    if ((r153 & 1)) goto label_0x4b6990;
    r154 = [(id)r8 isEqualToString:@"DYInsXStyleHideDockPublish"];
    if ((r154 & 1)) goto label_0x4b6990;
    r155 = [(id)r8 isEqualToString:@"DYInsXStyleHideDockMessage"];
    if ((r155 & 1)) goto label_0x4b6990;
    r156 = [(id)r8 isEqualToString:@"DYInsXStyleHideDockMe"];
    if (!r156) goto label_0x4b69a8;

label_0x4b6990: ;
    r157 = hook_or_fn_0x45a55c();
    if (!r157) goto label_0x4b7c4c;
    goto label_0x4b6018;

label_0x4b69a8: ;
    r158 = [(id)r8 isEqualToString:@"DYInsDuoExtraBtnPosition"];
    if (!r158) goto label_0x4b69d4;
    r159 = hook_or_fn_0x45a55c(r158, @"DYInsDuoExtraBtnPosition");
    if (!r159) goto label_0x4b7c4c;
    r160 = hook_or_fn_0x45bfb4(r159, @"DYInsDuoExtraBtnPosition");

label_0x4b69c8: ;

label_0x4b69cc: ;
    goto label_0x4b5f54;

label_0x4b69d4: ;
    r161 = [(id)r8 isEqualToString:@"DYInsCommentGlassTheme"];
    if (!r161) goto label_0x4b69f4;
    goto label_0x4b6b44;

label_0x4b69f4: ;
    r162 = [(id)r8 isEqualToString:@"DYInsCommentGlassAlpha"];
    if (!r162) goto label_0x4b6a1c;
    r163 = DKPrefBool(@"DYInsCommentGlass", @"DYInsCommentGlassAlpha");
    if (!r163) goto label_0x4b7c4c;
    goto label_0x4b6b44;

label_0x4b6a1c: ;
    r164 = [(id)r8 isEqualToString:@"DYInsCommentCornerRadius"];
    if (!r164) goto label_0x4b6a40;
    r165 = DKPrefBool(@"DYInsCommentGlass", @"DYInsCommentCornerRadius");
    if ((r165 & 1)) goto label_0x4b616c;
    r166 = hook_or_fn_0x45cbb0(r165, @"DYInsCommentCornerRadius");
    goto label_0x4b601c;

label_0x4b6a40: ;
    r167 = [(id)r8 isEqualToString:@"DYInsCommentWallpaperBlur"];
    if (!r167) goto label_0x4b6a74;
    r168 = [TKKSConfig shared];
    goto label_0x4b7800;

label_0x4b6a74: ;
    r169 = [(id)r8 isEqualToString:@"DYInsCommentSortMenuStyle"];
    if (!r169) goto label_0x4b6a94;
    goto label_0x4b6b44;

label_0x4b6a94: ;
    r170 = [(id)r8 isEqualToString:@"DYInsCommentSortFrostBlur"];
    if ((r170 & 1)) goto label_0x4b6abc;
    r171 = [(id)r8 isEqualToString:@"DYInsCommentSortFrostTone"];
    if (!r171) goto label_0x4b6adc;

label_0x4b6abc: ;
    r172 = DKPrefBool(@"DYInsCommentSortEnabled");
    if (!r172) goto label_0x4b7c4c;
    r173 = hook_or_fn_0x02c590(@"DYInsCommentSortMenuStyle");
    goto label_0x4b7a5c;

label_0x4b6adc: ;
    r174 = [(id)r8 isEqualToString:@"DYInsProgressAlwaysVisible"];
    if ((r174 & 1)) goto label_0x4b6b18;
    r175 = [(id)r8 isEqualToString:@"DYInsProgressPlayedOnly"];
    if ((r175 & 1)) goto label_0x4b6b18;
    r176 = [(id)r8 isEqualToString:@"DYInsProgressTimeStyle"];
    if (!r176) goto label_0x4b6b28;

label_0x4b6b18: ;
    r177 = hook_or_fn_0x02c5e4(@"DYInsProgressHide");
    goto label_0x4b7a5c;

label_0x4b6b28: ;
    r178 = [(id)r8 isEqualToString:@"DYInsDanmakuColorMode"];
    if (!r178) goto label_0x4b6b4c;

label_0x4b6b44: ;
    r179 = DKPrefBool();
    goto label_0x4b601c;

label_0x4b6b4c: ;
    r180 = [(id)r8 isEqualToString:@"DYInsDanmakuFixedColor"];
    if ((r180 & 1)) goto label_0x4b6b74;
    r181 = [(id)r8 isEqualToString:@"DYInsDanmakuHexColor"];
    if (!r181) goto label_0x4b6b8c;
    r182 = DKPrefBool(@"DYInsEnableDanmakuColor", @"DYInsDanmakuHexColor");
    if (!r182) goto label_0x4b7c4c;
    goto label_0x4b7a58;

label_0x4b6b8c: ;
    r183 = [(id)r8 isEqualToString:@"DYInsDanmakuGradientColors"];
    if (!r183) goto label_0x4b6bc0;
    r184 = DKPrefBool(@"DYInsEnableDanmakuColor", @"DYInsDanmakuGradientColors");
    if (!r184) goto label_0x4b7c4c;
    r185 = [(id)r14 integerForKey:@"DYInsDanmakuColorMode"];
    goto label_0x4b5f50;

label_0x4b6bc0: ;
    r186 = [(id)r8 isEqualToString:@"DYInsEnhancedMoreStyle"];
    if ((r186 & 1)) goto label_0x4b6c38;
    r187 = [(id)r8 isEqualToString:@"DYInsEnhancedMoreCustomIcon"];
    if ((r187 & 1)) goto label_0x4b6c38;
    r188 = [(id)r8 isEqualToString:@"DYInsEnhancedMoreBtnScale"];
    if ((r188 & 1)) goto label_0x4b6c38;
    r189 = [(id)r8 isEqualToString:@"DYInsEnhancedMoreBtnAlpha"];
    if ((r189 & 1)) goto label_0x4b6c38;
    r190 = [(id)r8 isEqualToString:@"DYInsEnhancedMoreResetPos"];
    if ((r190 & 1)) goto label_0x4b6c38;
    r191 = [(id)r8 isEqualToString:@"DYInsEnhancedMoreCustomize"];
    if (!r191) goto label_0x4b6c40;

label_0x4b6c38: ;
    r192 = hook_or_fn_0x3bdcf8();
    goto label_0x4b601c;

label_0x4b6c40: ;
    r193 = [(id)r8 isEqualToString:@"DYInsCleanHideRightBar"];
    if ((r193 & 1)) goto label_0x4b6d30;
    r194 = [(id)r8 isEqualToString:@"DYInsCleanHideAuthorInfo"];
    if ((r194 & 1)) goto label_0x4b6d30;
    r195 = [(id)r8 isEqualToString:@"DYInsCleanHideTopBar"];
    if ((r195 & 1)) goto label_0x4b6d30;
    r196 = [(id)r8 isEqualToString:@"DYInsCleanHideBottomTabBar"];
    if ((r196 & 1)) goto label_0x4b6d30;
    r197 = [(id)r8 isEqualToString:@"DYInsCleanHideProgress"];
    if ((r197 & 1)) goto label_0x4b6d30;
    r198 = [(id)r8 isEqualToString:@"DYInsCleanHideDanmaku"];
    if ((r198 & 1)) goto label_0x4b6d30;
    r199 = [(id)r8 isEqualToString:@"DYInsLiveCleanTopProfile"];
    if ((r199 & 1)) goto label_0x4b6d30;
    r200 = [(id)r8 isEqualToString:@"DYInsLiveCleanRankRow"];
    if ((r200 & 1)) goto label_0x4b6d30;
    r201 = [(id)r8 isEqualToString:@"DYInsLiveCleanLotteryRow"];
    if ((r201 & 1)) goto label_0x4b6d30;
    r202 = [(id)r8 isEqualToString:@"DYInsLiveCleanComments"];
    if ((r202 & 1)) goto label_0x4b6d30;
    r203 = [(id)r8 isEqualToString:@"DYInsLiveCleanGiftTray"];
    if ((r203 & 1)) goto label_0x4b6d30;
    r204 = [(id)r8 isEqualToString:@"DYInsLiveCleanBottomBar"];
    if (!r204) goto label_0x4b6d68;

label_0x4b6d30: ;
    r205 = hook_or_fn_0x3bdcf8();
    if (!r205) goto label_0x4b7c4c;
    r206 = hook_or_fn_0x3c0e68(r205);
    r207 = [(id)r206 containsObject:@"clean_screen"];

label_0x4b6d5c: ;
    goto label_0x4b5f54;

label_0x4b6d68: ;
    r208 = [(id)r8 isEqualToString:@"DYInsTopDropMenuGlassMode"];
    if ((r208 & 1)) goto label_0x4b6de0;
    r209 = [(id)r8 isEqualToString:@"DYInsTopDropMenuLayoutStyle"];
    if ((r209 & 1)) goto label_0x4b6de0;
    r210 = [(id)r8 isEqualToString:@"DYInsTopDropMenuCustomize"];
    if ((r210 & 1)) goto label_0x4b6de0;
    r211 = [(id)r8 isEqualToString:@"DYInsTopDropMenuRowSpacing"];
    if ((r211 & 1)) goto label_0x4b6de0;
    r212 = [(id)r8 isEqualToString:@"DYInsTopDropMenuAnimStyle"];
    if ((r212 & 1)) goto label_0x4b6de0;
    r213 = [(id)r8 isEqualToString:@"DYInsTopDropMenuDimBackground"];
    if (!r213) goto label_0x4b6de8;

label_0x4b6de0: ;
    r214 = hook_or_fn_0x4727b0();
    goto label_0x4b601c;

label_0x4b6de8: ;
    r215 = [(id)r8 isEqualToString:@"DYInsVideoFullscreenCommentScale"];
    if (!r215) goto label_0x4b6e1c;
    r216 = DKPrefBool(@"DYInsVideoFullscreen", @"DYInsVideoFullscreenCommentScale");
    if ((r216 & 1)) goto label_0x4b616c;
    goto label_0x4b6018;

label_0x4b6e1c: ;
    r217 = [(id)r8 isEqualToString:@"DYInsCustomParseURL"];
    if (!r217) goto label_0x4b6e40;
    goto label_0x4b6018;

label_0x4b6e40: ;
    r218 = [(id)r8 isEqualToString:@"DYInsPro_SavedAudioList"];
    if (!r218) goto label_0x4b6e64;
    goto label_0x4b6018;

label_0x4b6e64: ;
    r219 = [(id)r8 isEqualToString:@"DYInsPro_VoicePackManage"];
    if (!r219) goto label_0x4b6e9c;
    r220 = [(id)r14 boolForKey:@"DYInsPro_VoicePackEnabled"];
    if ((r220 & 1)) goto label_0x4b616c;
    goto label_0x4b6018;

label_0x4b6e9c: ;
    r221 = [(id)r8 isEqualToString:@"DYInsPro_VoicePackOneShot"];
    if (!r221) goto label_0x4b6ec0;
    goto label_0x4b6018;

label_0x4b6ec0: ;
    r222 = [(id)r8 isEqualToString:@"DYInsPro_VoiceChangerPreset"];
    if ((r222 & 1)) goto label_0x4b6efc;
    r223 = [(id)r8 isEqualToString:@"DYInsPro_VoiceChangerPitch"];
    if ((r223 & 1)) goto label_0x4b6efc;
    r224 = [(id)r8 isEqualToString:@"DYInsPro_VoiceChangerRate"];
    if (!r224) goto label_0x4b6f0c;

label_0x4b6efc: ;
    goto label_0x4b6018;

label_0x4b6f0c: ;
    r225 = [(id)r8 isEqualToString:@"DYInsPro_LiveRecordQuality"];
    if (!r225) goto label_0x4b6f30;
    goto label_0x4b6018;

label_0x4b6f30: ;
    r226 = [(id)r8 isEqualToString:@"DYInsExtra_SparkMyUID"];
    if ((r226 & 1)) goto label_0x4b6fe4;
    r227 = [(id)r8 isEqualToString:@"DYInsExtra_SparkTargets"];
    if ((r227 & 1)) goto label_0x4b6fe4;
    r228 = [(id)r8 isEqualToString:@"DYInsExtra_SparkMessage"];
    if ((r228 & 1)) goto label_0x4b6fe4;
    r229 = [(id)r8 isEqualToString:@"DYInsExtra_SparkProgress"];
    if ((r229 & 1)) goto label_0x4b6fe4;
    r230 = [(id)r8 isEqualToString:@"DYInsExtra_SparkTimeWindow"];
    if ((r230 & 1)) goto label_0x4b6fe4;
    r231 = [(id)r8 isEqualToString:@"DYInsExtra_AutoSparkAutoCheckOnLaunch"];
    if ((r231 & 1)) goto label_0x4b6fe4;
    r232 = [(id)r8 isEqualToString:@"DYInsExtra_AutoSparkHideAllToast"];
    if ((r232 & 1)) goto label_0x4b6fe4;
    r233 = [(id)r8 isEqualToString:@"DYInsExtra_AutoSparkShowToast"];
    if ((r233 & 1)) goto label_0x4b6fe4;
    r234 = [(id)r8 isEqualToString:@"DYInsExtra_AutoSparkShowAllDone"];
    if (!r234) goto label_0x4b6ff4;

label_0x4b6fe4: ;
    goto label_0x4b6018;

label_0x4b6ff4: ;
    r235 = [(id)r8 isEqualToString:@"DYInsExtra_RecallShowToast"];
    if ((r235 & 1)) goto label_0x4b701c;
    r236 = [(id)r8 isEqualToString:@"DYInsExtra_RecallArchive"];
    if (!r236) goto label_0x4b702c;

label_0x4b701c: ;
    goto label_0x4b6018;

label_0x4b702c: ;
    r237 = [(id)r8 isEqualToString:@"DYInsPro_SpecialFollowInterval"];
    if ((r237 & 1)) goto label_0x4b707c;
    r238 = [(id)r8 isEqualToString:@"DYInsPro_SpecialFollowAlerts"];
    if ((r238 & 1)) goto label_0x4b707c;
    r239 = [(id)r8 isEqualToString:@"DYInsPro_SpecialFollowManage"];
    if ((r239 & 1)) goto label_0x4b707c;
    r240 = [(id)r8 isEqualToString:@"DYInsPro_SpecialFollowEvents"];
    if (!r240) goto label_0x4b708c;

label_0x4b707c: ;
    goto label_0x4b6018;

label_0x4b708c: ;
    r241 = [(id)r8 isEqualToString:@"DYInsLocalProfileStatsManage"];
    if (!r241) goto label_0x4b70b0;
    goto label_0x4b6018;

label_0x4b70b0: ;
    r242 = [(id)r8 isEqualToString:@"DYInsListBatchClearManage"];
    if (!r242) goto label_0x4b70d4;
    goto label_0x4b6018;

label_0x4b70d4: ;
    r243 = [(id)r8 isEqualToString:@"DYInsToastCenterManage"];
    if (!r243) goto label_0x4b7128;
    r244 = [(id)r14 objectForKey:@"DYInsToastCenterEnabled"];
    if (!r244) goto label_0x4b616c;
    r245 = [(id)r14 boolForKey:@"DYInsToastCenterEnabled"];
    if ((r245 & 1)) goto label_0x4b616c;
    goto label_0x4b7c4c;

label_0x4b7128: ;
    r246 = [(id)r8 isEqualToString:@"DYInsLiveMysteryRevealSettings"];
    if (!r246) goto label_0x4b714c;
    goto label_0x4b6018;

label_0x4b714c: ;
    r247 = [(id)r8 isEqualToString:@"DYInsLiveIdentityManage"];
    if (!r247) goto label_0x4b7170;
    goto label_0x4b6018;

label_0x4b7170: ;
    r248 = [(id)r8 isEqualToString:@"DYInsLiveAnalysisSettings"];
    if (!r248) goto label_0x4b7194;
    goto label_0x4b6018;

label_0x4b7194: ;
    r249 = [(id)r8 isEqualToString:@"DYInsLiveTimedDanmakuManage"];
    if (!r249) goto label_0x4b71b8;
    goto label_0x4b6018;

label_0x4b71b8: ;
    r250 = [(id)r8 isEqualToString:@"DYInsPro_LiveAutoLikeTarget"];
    if ((r250 & 1)) goto label_0x4b71e0;
    r251 = [(id)r8 isEqualToString:@"DYInsPro_LiveAutoLikeInterval"];
    if (!r251) goto label_0x4b71f0;

label_0x4b71e0: ;
    goto label_0x4b6018;

label_0x4b71f0: ;
    r252 = [(id)r8 isEqualToString:@"DYInsPro_LiveLuckyAutoJoin"];
    if ((r252 & 1)) goto label_0x4b7254;
    r253 = [(id)r8 isEqualToString:@"DYInsPro_LiveLuckyLeadSec"];
    if ((r253 & 1)) goto label_0x4b7254;
    r254 = [(id)r8 isEqualToString:@"DYInsPro_LiveLuckySkipFans"];
    if ((r254 & 1)) goto label_0x4b7254;
    r255 = [(id)r8 isEqualToString:@"DYInsProLiveLuckyAutoDismiss"];
    if ((r255 & 1)) goto label_0x4b7254;
    r256 = [(id)r8 isEqualToString:@"DYInsPro_LiveLuckyHistory"];
    if (!r256) goto label_0x4b7264;

label_0x4b7254: ;
    goto label_0x4b6018;

label_0x4b7264: ;
    r257 = [(id)r8 isEqualToString:@"DYInsLiveSuperLuckyAutoDismiss"];
    if ((r257 & 1)) goto label_0x4b728c;
    r258 = [(id)r8 isEqualToString:@"DYInsLiveSuperLuckyManage"];
    if (!r258) goto label_0x4b729c;

label_0x4b728c: ;
    goto label_0x4b6018;

label_0x4b729c: ;
    r259 = [(id)r8 isEqualToString:@"DYInsLiveRedEnvelopeAutoDismiss"];
    if ((r259 & 1)) goto label_0x4b72c4;
    r260 = [(id)r8 isEqualToString:@"DYInsLiveRedEnvelopeManage"];
    if (!r260) goto label_0x4b72d4;

label_0x4b72c4: ;
    goto label_0x4b6018;

label_0x4b72d4: ;
    r261 = [(id)r8 isEqualToString:@"DYInsLiveLampManage"];
    if (!r261) goto label_0x4b72f8;
    goto label_0x4b6018;

label_0x4b72f8: ;
    r262 = [(id)r8 isEqualToString:@"DYInsLiveFansCheckinManage"];
    if (!r262) goto label_0x4b731c;
    goto label_0x4b6018;

label_0x4b731c: ;
    r263 = [(id)r8 isEqualToString:@"DYInsLiveAutoPointsManage"];
    if (!r263) goto label_0x4b7340;
    goto label_0x4b6018;

label_0x4b7340: ;
    r264 = [(id)r8 isEqualToString:@"DYInsLiveInRoomDurationAttachMode"];
    if (!r264) goto label_0x4b7364;
    goto label_0x4b6018;

label_0x4b7364: ;
    r265 = [(id)r8 isEqualToString:@"DYInsExtra_LiveGiftDiamond"];
    if ((r265 & 1)) goto label_0x4b73c8;
    r266 = [(id)r8 isEqualToString:@"DYInsExtra_LiveGiftWealthEnabled"];
    if ((r266 & 1)) goto label_0x4b73c8;
    r267 = [(id)r8 isEqualToString:@"DYInsExtra_LiveGiftSyncRank"];
    if ((r267 & 1)) goto label_0x4b73c8;
    r268 = [(id)r8 isEqualToString:@"DYInsExtra_LiveGiftRareVault"];
    if ((r268 & 1)) goto label_0x4b73c8;
    r269 = [(id)r8 isEqualToString:@"DYInsExtra_LiveGiftReset"];
    if (!r269) goto label_0x4b73d8;

label_0x4b73c8: ;
    goto label_0x4b6018;

label_0x4b73d8: ;
    r270 = [(id)r8 isEqualToString:@"DYInsExtra_LiveGiftWealthLv"];
    if (!r270) goto label_0x4b7410;
    r271 = [(id)r14 boolForKey:@"DYInsExtra_LiveGiftEnabled"];
    if (!r271) goto label_0x4b7c4c;
    goto label_0x4b6018;

label_0x4b7410: ;
    r272 = [(id)r8 isEqualToString:@"DYInsTouchVisualizerImage"];
    if (!r272) goto label_0x4b7434;
    goto label_0x4b6018;

label_0x4b7434: ;
    r273 = [(id)r8 isEqualToString:@"DYInsGentleTextPalette"];
    if ((r273 & 1)) goto label_0x4b745c;
    r274 = [(id)r8 isEqualToString:@"DYInsGentleTextCustomColors"];
    if (!r274) goto label_0x4b746c;

label_0x4b745c: ;
    goto label_0x4b6018;

label_0x4b746c: ;
    r275 = [(id)r8 isEqualToString:@"DYInsCustomTextColorReset"];
    if (!r275) goto label_0x4b7590;
    r276 = [(id)r14 boolForKey:@"DYInsGentleTextEnable"];
    if ((r276 & 1)) goto label_0x4b616c;
    r277 = [NSArray arrayWithObjects:&local_0x78 count:9];
    r278 = [(id)r277 countByEnumeratingWithState:&local_0x30 objects:&local_0xc0 count:16];
    if (!r278) goto label_0x4b7588;

label_0x4b7528: ;

label_0x4b752c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4b753c;
    r279 = DY_SDK_CALL(objc_enumerationMutation, r277);

label_0x4b753c: ;
    r280 = [(id)r14 stringForKey:v8[0]];
    r281 = [(id)r280 length];
    if (r281) goto label_0x4b75f0;
    if ((0 + 1) < r278) goto label_0x4b752c;
    r282 = [(id)r277 countByEnumeratingWithState:&local_0x30 objects:&local_0xc0 count:16];
    if (r282) goto label_0x4b7528;

label_0x4b7588: ;
    goto label_0x4b7808;

label_0x4b7590: ;
    r283 = [(id)r8 isEqualToString:@"DYInsExtra_JokerPullRestore"];
    if ((r283 & 1)) goto label_0x4b75e0;
    r284 = [(id)r8 isEqualToString:@"DYInsExtra_JokerAutoRestore"];
    if ((r284 & 1)) goto label_0x4b75e0;
    r285 = [(id)r8 isEqualToString:@"DYInsExtra_JokerPickTarget"];
    if ((r285 & 1)) goto label_0x4b75e0;
    r286 = [(id)r8 isEqualToString:@"DYInsExtra_JokerRestoreNow"];
    if (!r286) goto label_0x4b75f8;

label_0x4b75e0: ;
    goto label_0x4b6018;

label_0x4b75f0: ;
    goto label_0x4b7808;

label_0x4b75f8: ;
    r287 = [(id)r8 isEqualToString:@"DYInsExtra_MiniAppAdSkipMode"];
    if ((r287 & 1)) goto label_0x4b7620;
    r288 = [(id)r8 isEqualToString:@"DYInsExtra_MiniAppAdSkipToast"];
    if (!r288) goto label_0x4b7630;

label_0x4b7620: ;
    goto label_0x4b6018;

label_0x4b7630: ;
    r289 = [(id)r8 isEqualToString:@"DYInsSearchRemoveRankFooter"];
    if (!r289) goto label_0x4b7650;
    goto label_0x4b772c;

label_0x4b7650: ;
    r290 = [(id)r8 isEqualToString:@"DYInsCommentSearchAnchorMode"];
    if ((r290 & 1)) goto label_0x4b76c8;
    r291 = [(id)r8 isEqualToString:@"DYInsCommentLunaAnchorMode"];
    if ((r291 & 1)) goto label_0x4b76c8;
    r292 = [(id)r8 isEqualToString:@"DYInsCommentLocationMode"];
    if ((r292 & 1)) goto label_0x4b76c8;
    r293 = [(id)r8 isEqualToString:@"DYInsCommentGameAnchorMode"];
    if ((r293 & 1)) goto label_0x4b76c8;
    r294 = [(id)r8 isEqualToString:@"DYInsCommentSeriesAnchorMode"];
    if ((r294 & 1)) goto label_0x4b76c8;
    r295 = [(id)r8 isEqualToString:@"DYInsCommentDramaAnchorMode"];
    if (!r295) goto label_0x4b76d4;

label_0x4b76c8: ;
    goto label_0x4b772c;

label_0x4b76d4: ;
    r296 = [(id)r8 isEqualToString:@"DYInsCommentAIParseMode"];
    if ((r296 & 1)) goto label_0x4b7724;
    r297 = [(id)r8 isEqualToString:@"DYInsCommentPlayerDiscussionMode"];
    if ((r297 & 1)) goto label_0x4b7724;
    r298 = [(id)r8 isEqualToString:@"DYInsCommentStoreReviewMode"];
    if ((r298 & 1)) goto label_0x4b7724;
    r299 = [(id)r8 isEqualToString:@"DYInsCommentDramaReviewMode"];
    if (!r299) goto label_0x4b7738;

label_0x4b7724: ;

label_0x4b772c: ;
    r300 = DKPrefBool();

label_0x4b7730: ;
    goto label_0x4b5f54;

label_0x4b7738: ;
    r301 = [(id)r8 isEqualToString:@"DYInsFansProfileLevel"];
    if ((r301 & 1)) goto label_0x4b7760;
    r302 = [(id)r8 isEqualToString:@"DYInsFansQuerySettings"];
    if (!r302) goto label_0x4b7770;

label_0x4b7760: ;
    goto label_0x4b6018;

label_0x4b7770: ;
    r303 = [(id)r8 isEqualToString:@"DYInsChatTimeSettings"];
    if (!r303) goto label_0x4b7794;
    goto label_0x4b6018;

label_0x4b7794: ;
    r304 = [(id)r8 hasPrefix:@"DYInsDYskin"];
    if (!r304) goto label_0x4b77d0;
    r305 = [(id)r8 isEqualToString:@"DYInsDYskinMasterEnabled"];
    if ((r305 & 1)) goto label_0x4b77d0;
    r306 = [(id)r14 boolForKey:@"DYInsDYskinMasterEnabled"];
    if (!r306) goto label_0x4b7c4c;

label_0x4b77d0: ;
    r307 = [(id)r8 isEqualToString:@"DYInsDYskinWallpaperClear"];
    if (!r307) goto label_0x4b7810;
    r308 = [TKKSConfig shared];

label_0x4b7800: ;
    r309 = [(id)v0 hasCustomWallpaperForSlot:v2];

label_0x4b7808: ;
    goto label_0x4b8024;

label_0x4b7810: ;
    r310 = [(id)r8 isEqualToString:@"DYInsDYskinWallpaperMsg"];
    if ((r310 & 1)) goto label_0x4b784c;
    r311 = [(id)r8 isEqualToString:@"DYInsDYskinWallpaperChat"];
    if ((r311 & 1)) goto label_0x4b784c;
    r312 = [(id)r8 isEqualToString:@"DYInsDYskinWallpaperProfile"];
    if (!r312) goto label_0x4b785c;

label_0x4b784c: ;
    goto label_0x4b6018;

label_0x4b785c: ;
    r313 = [(id)r8 isEqualToString:@"DYInsDYskinMsgHeaderMode"];
    if ((r313 & 1)) goto label_0x4b794c;
    r314 = [(id)r8 isEqualToString:@"DYInsDYskinMsgListStyle"];
    if ((r314 & 1)) goto label_0x4b794c;
    r315 = [(id)r8 isEqualToString:@"DYInsDYskinMsgBoardCardStyle"];
    if ((r315 & 1)) goto label_0x4b794c;
    r316 = [(id)r8 isEqualToString:@"DYInsDYskinMsgBubbleWall"];
    if ((r316 & 1)) goto label_0x4b794c;
    r317 = [(id)r8 isEqualToString:@"DYInsDYskinMsgBubbleGravity"];
    if ((r317 & 1)) goto label_0x4b794c;
    r318 = [(id)r8 isEqualToString:@"DYInsDYskinMsgShowDaily"];
    if ((r318 & 1)) goto label_0x4b794c;
    r319 = [(id)r8 isEqualToString:@"DYInsDYskinMsgShowBoardPieces"];
    if ((r319 & 1)) goto label_0x4b794c;
    r320 = [(id)r8 isEqualToString:@"DYInsDYskinMsgShowCouple"];
    if ((r320 & 1)) goto label_0x4b794c;
    r321 = [(id)r8 isEqualToString:@"DYInsDYskinMsgShowCountdown"];
    if ((r321 & 1)) goto label_0x4b794c;
    r322 = [(id)r8 isEqualToString:@"DYInsDYskinMsgDressIcon"];
    if ((r322 & 1)) goto label_0x4b794c;
    r323 = [(id)r8 isEqualToString:@"DYInsDYskinMsgInteractIcon"];
    if ((r323 & 1)) goto label_0x4b794c;
    r324 = [(id)r8 isEqualToString:@"DYInsDYskinMsgCardStudio"];
    if (!r324) goto label_0x4b795c;

label_0x4b794c: ;
    goto label_0x4b6018;

label_0x4b795c: ;
    r325 = [(id)r8 isEqualToString:@"DYInsDYskinChatStyle"];
    if ((r325 & 1)) goto label_0x4b79c0;
    r326 = [(id)r8 isEqualToString:@"DYInsDYskinChatHidePushGuide"];
    if ((r326 & 1)) goto label_0x4b79c0;
    r327 = [(id)r8 isEqualToString:@"DYInsDYskinChatHideQuickBar"];
    if ((r327 & 1)) goto label_0x4b79c0;
    r328 = [(id)r8 isEqualToString:@"DYInsDYskinChatNicknameMarquee"];
    if ((r328 & 1)) goto label_0x4b79c0;
    r329 = [(id)r8 isEqualToString:@"DYInsDYskinChatInputMarquee"];
    if (!r329) goto label_0x4b79d0;

label_0x4b79c0: ;
    goto label_0x4b6018;

label_0x4b79d0: ;
    r330 = [(id)r8 hasPrefix:@"DYInsDYskinChatTg"];
    if (!r330) goto label_0x4b79f4;
    r331 = [(id)r14 boolForKey:@"DYInsDYskinChatEnabled"];
    if (!r331) goto label_0x4b7c4c;
    r332 = [(id)r14 integerForKey:@"DYInsDYskinChatStyle"];
    goto label_0x4b5fc8;

label_0x4b79f4: ;
    r333 = [(id)r8 hasPrefix:@"DYInsDYskinChatIm"];
    if (!r333) goto label_0x4b7a1c;
    r334 = [(id)r14 boolForKey:@"DYInsDYskinChatEnabled"];
    if (!r334) goto label_0x4b7c4c;
    r335 = [(id)r14 integerForKey:@"DYInsDYskinChatStyle"];
    goto label_0x4b5f50;

label_0x4b7a1c: ;
    r336 = [(id)r8 isEqualToString:@"DYInsDYskinChatTimelineAxis"];
    if ((r336 & 1)) goto label_0x4b7a44;
    r337 = [(id)r8 isEqualToString:@"DYInsDYskinChatTimelineNickColor"];
    if (!r337) goto label_0x4b7a64;
    r338 = [(id)r14 boolForKey:@"DYInsDYskinChatEnabled"];
    if (!r338) goto label_0x4b7c4c;

label_0x4b7a58: ;
    r339 = [(id)v0 integerForKey:v2];

label_0x4b7a5c: ;
    goto label_0x4b5f50;

label_0x4b7a64: ;
    r340 = [(id)r8 isEqualToString:@"DYInsDYskinProfileMode"];
    if ((r340 & 1)) goto label_0x4b7adc;
    r341 = [(id)r8 isEqualToString:@"DYInsDYskinProfileBgMode"];
    if ((r341 & 1)) goto label_0x4b7adc;
    r342 = [(id)r8 isEqualToString:@"DYInsDYskinProfilePurify"];
    if ((r342 & 1)) goto label_0x4b7adc;
    r343 = [(id)r8 isEqualToString:@"DYInsDYskinProfileStatsGlow"];
    if ((r343 & 1)) goto label_0x4b7adc;
    r344 = [(id)r8 isEqualToString:@"DYInsDYskinProfileGridGlass"];
    if ((r344 & 1)) goto label_0x4b7adc;
    r345 = [(id)r8 isEqualToString:@"DYInsDYskinProfileGridGlow"];
    if (!r345) goto label_0x4b7aec;

label_0x4b7adc: ;
    goto label_0x4b6018;

label_0x4b7aec: ;
    r346 = [(id)r8 isEqualToString:@"DYInsDYskinUserDetailStyle"];
    if (!r346) goto label_0x4b7b10;
    goto label_0x4b6018;

label_0x4b7b10: ;
    r347 = [(id)r14 boolForKey:@"TukiKingDYhelperOrbitEnable"];
    r348 = [(id)r14 integerForKey:@"DYInsOrbitStorageMode"];
    r349 = [(id)r8 isEqualToString:@"DYInsOrbitPickImage"];
    if ((r349 & 1)) goto label_0x4b7b5c;
    r350 = [(id)r8 isEqualToString:@"DYInsOrbitImageAlpha"];
    if (!r350) goto label_0x4b7b64;

label_0x4b7b5c: ;
    goto label_0x4b7b7c;

label_0x4b7b64: ;
    r351 = [(id)r8 isEqualToString:@"DYInsOrbitPetBrowse"];
    if (!r351) goto label_0x4b7b8c;

label_0x4b7b7c: ;
    goto label_0x4b5f54;

label_0x4b7b8c: ;
    r352 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitPetPeek"];
    if ((r352 & 1)) goto label_0x4b7bb4;
    r353 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitPetSize"];
    if (!r353) goto label_0x4b7bcc;

label_0x4b7bb4: ;
    goto label_0x4b5f54;

label_0x4b7bcc: ;
    r354 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitOuterStyle"];
    if ((r354 & 1)) goto label_0x4b7bf4;
    r355 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitOuterGap"];
    if (!r355) goto label_0x4b7c0c;

label_0x4b7bf4: ;
    if (!r347) goto label_0x4b7c4c;
    goto label_0x4b6018;

label_0x4b7c0c: ;
    r356 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitShakeAmplitude"];
    if ((r356 & 1)) goto label_0x4b7c34;
    r357 = [(id)r8 isEqualToString:@"DYInsOrbitRestartCollected"];
    if (!r357) goto label_0x4b7c64;

label_0x4b7c34: ;
    if (!r347) goto label_0x4b7c4c;
    goto label_0x4b6018;
    if (!r15) goto label_0x4b5f6c;
    goto label_0x4b6188;

label_0x4b7c64: ;
    r358 = [(id)r14 objectForKey:@"DYInsOrbitPressGalaxy"];
    if (!r358) goto label_0x4b7c90;
    r359 = [(id)r358 boolValue];
    goto label_0x4b7c94;

label_0x4b7c90: ;

label_0x4b7c94: ;
    r360 = [(id)r8 isEqualToString:@"DYInsOrbitPressGalaxyMode"];
    if ((r360 & 1)) goto label_0x4b7cd0;
    r361 = [(id)r8 isEqualToString:@"DYInsOrbitPressLightStrength"];
    if ((r361 & 1)) goto label_0x4b7cd0;
    r362 = [(id)r8 isEqualToString:@"DYInsOrbitRefractionBright"];
    if (!r362) goto label_0x4b7cdc;

label_0x4b7cd0: ;
    goto label_0x4b7f60;

label_0x4b7cdc: ;
    r363 = [(id)r8 isEqualToString:@"DYInsOrbitStorageMode"];
    if ((r363 & 1)) goto label_0x4b7f5c;
    r364 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitHandMode"];
    if ((r364 & 1)) goto label_0x4b7f5c;
    r365 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitFreeDrag"];
    if ((r365 & 1)) goto label_0x4b7f5c;
    r366 = [(id)r8 isEqualToString:@"DYInsOrbitResetPos"];
    if ((r366 & 1)) goto label_0x4b7f5c;
    r367 = [(id)r8 isEqualToString:@"DYInsOrbitLongPressExpand"];
    if ((r367 & 1)) goto label_0x4b7f5c;
    r368 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitHideBeforePress"];
    if ((r368 & 1)) goto label_0x4b7f5c;
    r369 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitHideToast"];
    if ((r369 & 1)) goto label_0x4b7f5c;
    r370 = [(id)r8 isEqualToString:@"DYInsOrbitPressGalaxy"];
    if ((r370 & 1)) goto label_0x4b7f5c;
    r371 = [(id)r8 isEqualToString:@"DYInsOrbitPressDimBg"];
    if ((r371 & 1)) goto label_0x4b7f5c;
    r372 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitQuickRing"];
    if ((r372 & 1)) goto label_0x4b7f5c;
    r373 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitShakeToggle"];
    if ((r373 & 1)) goto label_0x4b7f5c;
    r374 = [(id)r8 isEqualToString:@"DYInsOrbitHoldRevealAll"];
    if ((r374 & 1)) goto label_0x4b7f5c;
    r375 = [(id)r8 isEqualToString:@"DYInsOrbitIdleHover"];
    if ((r375 & 1)) goto label_0x4b7f5c;
    r376 = [(id)r8 isEqualToString:@"DYInsOrbitGlowColor"];
    if ((r376 & 1)) goto label_0x4b7f5c;
    r377 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitRadius"];
    if ((r377 & 1)) goto label_0x4b7f5c;
    r378 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitArcSpan"];
    if ((r378 & 1)) goto label_0x4b7f5c;
    r379 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitArcRotate"];
    if ((r379 & 1)) goto label_0x4b7f5c;
    r380 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitOffsetX"];
    if ((r380 & 1)) goto label_0x4b7f5c;
    r381 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitOffsetY"];
    if ((r381 & 1)) goto label_0x4b7f5c;
    r382 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitAnimFeel"];
    if ((r382 & 1)) goto label_0x4b7f5c;
    r383 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitAnimSpeed"];
    if ((r383 & 1)) goto label_0x4b7f5c;
    r384 = [(id)r8 isEqualToString:@"TukiKingDYhelperOrbitHaptic"];
    if ((r384 & 1)) goto label_0x4b7f5c;
    r385 = [(id)r8 isEqualToString:@"DYInsOrbitLinkProgress"];
    if ((r385 & 1)) goto label_0x4b7f5c;
    r386 = [(id)r8 isEqualToString:@"DYInsOrbitLinkLeftInfo"];
    if ((r386 & 1)) goto label_0x4b7f5c;
    r387 = [(id)r8 isEqualToString:@"DYInsOrbitLinkTopBar"];
    if ((r387 & 1)) goto label_0x4b7f5c;
    r388 = [(id)r8 isEqualToString:@"DYInsOrbitLinkBottomTab"];
    if ((r388 & 1)) goto label_0x4b7f5c;
    r389 = [(id)r8 isEqualToString:@"DYInsOrbitLinkDanmaku"];
    if ((r389 & 1)) goto label_0x4b7f5c;
    r390 = [(id)r8 isEqualToString:@"DYInsOrbitLinkStatusBar"];
    if ((r390 & 1)) goto label_0x4b7f5c;
    r391 = [(id)r8 isEqualToString:@"DYInsOrbitLinkFullscreen"];
    if ((r391 & 1)) goto label_0x4b7f5c;
    r392 = [(id)r8 isEqualToString:@"DYInsOrbitLinkFriendMsg"];
    if ((r392 & 1)) goto label_0x4b7f5c;
    r393 = [(id)r8 isEqualToString:@"DYInsOrbitLinkHotspot"];
    if ((r393 & 1)) goto label_0x4b7f5c;
    r394 = [(id)r8 isEqualToString:@"DYInsOrbitLinkCollection"];
    if (!r394) goto label_0x4b7f68;

label_0x4b7f5c: ;

label_0x4b7f60: ;
    goto label_0x4b8020;

label_0x4b7f68: ;
    r395 = [(id)r8 isEqualToString:@"DYInsChatShareEmojiRadius"];
    if (!r395) goto label_0x4b7f8c;
    goto label_0x4b7ff4;

label_0x4b7f8c: ;
    r396 = [(id)r8 isEqualToString:@"DYInsChatShareCardRadius"];
    if (!r396) goto label_0x4b7fb0;
    goto label_0x4b7ff4;

label_0x4b7fb0: ;
    r397 = [(id)r8 isEqualToString:@"DYInsInnerNotiCorner"];
    if (!r397) goto label_0x4b7fd4;
    goto label_0x4b7ff4;

label_0x4b7fd4: ;
    r398 = [(id)r8 isEqualToString:@"DYInsChatSparkManage"];
    if (!r398) goto label_0x4b7ffc;

label_0x4b7ff4: ;
    r399 = [(id)v0 boolForKey:v2];
    goto label_0x4b8014;

label_0x4b7ffc: ;
    r400 = [(id)r8 isEqualToString:@"DYInsAuthorDebugMenu"];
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
    if ((*stack_chk_guard) != v8) goto label_0x4b8060;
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
    r1 = [self activeSections];
    r2 = [(id)r1 count];
    r3 = [NSMutableArray arrayWithCapacity:r2];
    r4 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x4b8100;

label_0x4b80bc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4b80cc;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r6 = [self computeVisibleItemsInSection:(*v8)[0]];
    r7 = [(id)r3 addObject:r6];
    if ((0 + 1) < r4) goto label_0x4b80c0;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x4b80bc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4b811c;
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
    r1 = [self activeSections];
    if (((visibleItemsForSectionIndex >> 63) & 1)) goto label_0x4b81a4;
    r2 = [(id)r1 count];
    if (visibleItemsForSectionIndex >= r2) goto label_0x4b81a4;
    r3 = [self cachedVisibleItems];
    r4 = [(id)r3 count];
    r5 = [(id)r1 count];
    if (r4 != r5) goto label_0x4b81ac;
    r6 = [self cachedVisibleItems];
    r7 = [(id)r6 objectAtIndexedSubscript:visibleItemsForSectionIndex];
    goto label_0x4b81cc;
    goto label_0x4b81d0;
    r8 = [(id)r1 objectAtIndexedSubscript:NSArray0__struct];
    r9 = [self computeVisibleItemsInSection:r8];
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
    r1 = [self activeSections];
    r2 = [(id)r1 indexOfObjectIdenticalTo:visibleItemsInSection];
    if (r2 == 9223372036854775807) goto label_0x4b8268;
    r3 = [self cachedVisibleItems];
    r4 = [(id)r3 count];
    r5 = [(id)r1 count];
    if (r4 != r5) goto label_0x4b8268;
    r6 = [self cachedVisibleItems];
    r7 = [(id)r6 objectAtIndexedSubscript:r2];
    goto label_0x4b827c;
    r8 = [(id)r7 computeVisibleItemsInSection:visibleItemsInSection];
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
    r1 = [self tableView];
    if (!r1) goto label_0x4b8580;
    r2 = [self computeVisibleSnapshot];
    r3 = [self cachedVisibleItems];
    if (!r3) goto label_0x4b8550;
    r4 = [(id)r3 count];
    r5 = [(id)r2 count];
    if (r4 != r5) goto label_0x4b8550;
    r6 = [(id)r3 count];
    r7 = [self tableView];
    r8 = [(id)r7 numberOfSections];
    if (r6 != r8) goto label_0x4b8550;
    r9 = [NSMutableIndexSet indexSet];
    r10 = [NSMutableArray array];
    r11 = [NSMutableArray array];
    r12 = [NSMutableIndexSet indexSet];
    r13 = [(id)r2 count];
    if (0 >= r13) goto label_0x4b8588;
    r14 = [(id)r3 objectAtIndexedSubscript:0];
    r15 = [(id)r2 objectAtIndexedSubscript:0];
    r16 = [(id)r14 count];
    r17 = [self tableView];
    r18 = [(id)r17 numberOfRowsInSection:0];
    if (r16 != r18) goto label_0x4b86a4;
    r19 = [(id)r14 count];
    r20 = [(id)r15 count];
    if (r19 != r20) goto label_0x4b8448;
    r21 = [(id)r14 count];
    if (0 >= r21) goto label_0x4b8538;
    r22 = [(id)r14 objectAtIndexedSubscript:0];
    r23 = [(id)r15 objectAtIndexedSubscript:0];
    if (r22 == r23) goto label_0x4b8404;
    r24 = [(id)r14 count];
    if (r24) goto label_0x4b8458;
    r25 = [(id)r15 count];
    if (r25) goto label_0x4b852c;
    r26 = [(id)r14 count];
    if (!r26) goto label_0x4b8468;
    r27 = [(id)r15 count];
    if (!r27) goto label_0x4b852c;

label_0x4b8468: ;
    r28 = [(id)r12 addIndex:0];
    r29 = [(id)r14 count];
    if (0 >= r29) goto label_0x4b84d0;
    r30 = [(id)r14 objectAtIndexedSubscript:0];
    r31 = [(id)r15 indexOfObjectIdenticalTo:r30];
    if (r31 != 9223372036854775807) goto label_0x4b84c8;
    r32 = [NSIndexPath indexPathForRow:0 inSection:0];
    r33 = [(id)r10 addObject:r32];

label_0x4b84c8: ;
    goto label_0x4b8478;

label_0x4b84d0: ;
    r34 = [(id)r15 count];
    if (0 >= r34) goto label_0x4b8538;
    r35 = [(id)r15 objectAtIndexedSubscript:0];
    r36 = [(id)r14 indexOfObjectIdenticalTo:r35];
    if (r36 != 9223372036854775807) goto label_0x4b8524;
    r37 = [NSIndexPath indexPathForRow:0 inSection:0];
    r38 = [(id)r11 addObject:r37];

label_0x4b8524: ;
    goto label_0x4b84d4;

label_0x4b852c: ;
    r39 = [(id)r9 addIndex:0];
    goto label_0x4b8388;
    r40 = [(id)r37 setCachedVisibleItems:r2];
    r41 = [(id)r37 tableView];
    r42 = [(id)r41 reloadData];
    return;

label_0x4b8580: ;
    return;

label_0x4b8588: ;
    r43 = [(id)r9 count];
    if (r43) goto label_0x4b85a8;
    r44 = [(id)r10 count];
    if (r44) goto label_0x4b85a8;
    r45 = [(id)r11 count];
    if (!r45) goto label_0x4b86ec;
    r46 = [self setCachedVisibleItems:r2];
    r47 = [self tableView];
    r48 = [(id)r47 beginUpdates];
    r49 = [(id)r9 count];
    if (!r49) goto label_0x4b85fc;
    r50 = [self tableView];
    r51 = [(id)r50 reloadSections:r9 withRowAnimation:0];
    r52 = [(id)r10 count];
    if (!r52) goto label_0x4b8628;
    r53 = [self tableView];
    r54 = [(id)r53 deleteRowsAtIndexPaths:r10 withRowAnimation:3];
    r55 = [(id)r11 count];
    if (!r55) goto label_0x4b8654;
    r56 = [self tableView];
    r57 = [(id)r56 insertRowsAtIndexPaths:r11 withRowAnimation:3];

label_0x4b8654: ;
    r58 = [self tableView];
    r59 = [(id)r58 endUpdates];
    r60 = [(id)r12 enumerateIndexesUsingBlock:&local_0x28];
    goto label_0x4b86dc;
    r61 = [self setCachedVisibleItems:r2];
    r62 = [self tableView];
    r63 = [(id)r62 reloadData];

label_0x4b86d8: ;
    goto label_0x4b856c;

label_0x4b86ec: ;
    r64 = [self setCachedVisibleItems:r2];
    goto label_0x4b86dc;
    if (w1 != 1) goto label_0x4b8738;
    r65 = DY_SDK_CALL(objc_begin_catch, r64, r2);
    r66 = [self tableView];
    r67 = [(id)r66 reloadData];
    r68 = DY_SDK_CALL(objc_end_catch, r65, r2);
    goto label_0x4b86d8;
    r69 = DY_SDK_CALL(objc_end_catch, r68, r2);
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
    r1 = scrollToAndHighlightKey.length;
    if (!r1) goto label_0x4b89d4;
    r2 = [self tableView];
    if (!r2) goto label_0x4b89d4;
    r3 = [self activeSections];
    r4 = [(id)r3 count];
    if (0 >= r4) goto label_0x4b8858;
    if (0) goto label_0x4b8858;
    r5 = [(id)r3 objectAtIndexedSubscript:0];
    r6 = [self visibleItemsInSection:r5];
    r7 = [(id)r6 count];
    if (0 >= r7) goto label_0x4b880c;
    r8 = [(id)r6 objectAtIndexedSubscript:0];
    r9 = [(id)r8 identifier];
    r10 = [(id)r9 isEqualToString:scrollToAndHighlightKey];
    if (r10) goto label_0x4b8814;
    goto label_0x4b87c8;

label_0x4b880c: ;
    goto label_0x4b884c;

label_0x4b8814: ;
    r11 = [NSIndexPath indexPathForRow:0 inSection:0];
    r12 = [(id)r3 objectAtIndexedSubscript:0];
    goto label_0x4b8790;

label_0x4b8858: ;
    if (!r11) goto label_0x4b89c8;
    if (!r12) goto label_0x4b8900;
    r13 = [self isSectionCollapsible:r12];
    if (!r13) goto label_0x4b8900;
    r14 = [self isSectionExpanded:r12];
    if ((r14 & 1)) goto label_0x4b8900;
    r15 = [self expandedSections];
    if (r15) goto label_0x4b88ac;
    r16 = [NSMutableSet set];
    r17 = [self setExpandedSections:r16];

label_0x4b88ac: ;
    r18 = [self expandedSections];
    r19 = [(id)r12 sectionHeaderTitle];
    r20 = [(id)r18 addObject:((r19 == 0) ? @"" : r19)];
    r21 = [self tableView];
    r22 = [(id)r21 reloadData];
    r23 = [(id)r11 section];
    r24 = [self tableView];
    r25 = [(id)r24 numberOfSections];
    if (r23 >= r25) goto label_0x4b89c4;
    r26 = [(id)r11 row];
    r27 = [self tableView];
    r28 = [(id)r11 section];
    r29 = [(id)r27 numberOfRowsInSection:r28];
    if (r26 >= r29) goto label_0x4b89c8;
    r30 = [self tableView];
    r31 = [(id)r30 scrollToRowAtIndexPath:r11 atScrollPosition:2 animated:1];
    *&local_0x38 = /* weak */ self;
    r32 = DY_SDK_CALL(dispatch_time, 0, 0x11e1a300, r11, 2);
    r33 = DY_SDK_CALL(dispatch_after, r32, dispatch_main_q, &local_0x8, 2);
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
    r1 = [handleSearchResultLongPress state];
    if (r1 != 1) goto label_0x4b8bbc;
    r2 = [self isSearching];
    if (!r2) goto label_0x4b8bbc;
    r3 = [self tableView];
    r4 = [handleSearchResultLongPress locationInView:r3];
    r5 = [self tableView];
    r6 = [(id)r5 indexPathForRowAtPoint:r3];
    if (!r6) goto label_0x4b8bb8;
    r7 = [self activeSections];
    r8 = [(id)r6 section];
    if (((r8 >> 63) & 1)) goto label_0x4b8bb4;
    r9 = [(id)r6 section];
    r10 = [(id)r7 count];
    if (r9 >= r10) goto label_0x4b8bb4;
    r11 = [(id)r6 section];
    r12 = [(id)r7 objectAtIndexedSubscript:r11];
    r13 = [(id)r12 itemArray];
    r14 = [(id)r6 row];
    if (((r14 >> 63) & 1)) goto label_0x4b8bb0;
    r15 = [(id)r6 row];
    r16 = [(id)r13 count];
    if (r15 >= r16) goto label_0x4b8bb0;
    r17 = [(id)r6 row];
    r18 = [(id)r13 objectAtIndexedSubscript:r17];
    r19 = DY_SDK_CALL(objc_getAssociatedObject, r18, 0x88bf50, r17);
    if (!r19) goto label_0x4b8ba8;
    r20 = [(id)r18 identifier];
    r21 = [(id)r20 copy];
    r22 = [(id)r19 targetPage];
    r23 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r24 = [(id)r23 impactOccurred];
    r25 = [self searchField];
    r26 = [(id)r25 resignFirstResponder];
    r27 = [self handleSearchClearTap];
    *&local_0x38 = /* weak */ self;
    r28 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 1);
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
    r1 = [super traitCollectionDidChange:traitCollectionDidChange];
    r2 = hook_or_fn_0x4b1798(r1, @selector(traitCollectionDidChange:), traitCollectionDidChange);
    r3 = [(id)r2 CGColor];
    r4 = [self backButton];
    r5 = [(id)r4 layer];
    r6 = [(id)r5 setBorderColor:r3];
    r7 = hook_or_fn_0x4b1798(r2, @selector(traitCollectionDidChange:), r3);
    r8 = [(id)r7 CGColor];
    r9 = [self searchCardView];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 setBorderColor:r8];
    return;
}

// [0x4b8c7c..0x4b8cd0]
- (id)activeSections {
    DYVal r1, r2, r3;
    r1 = [self isSearching];
    if (!(r1 & 1)) goto label_0x4b8ca8;
    r2 = [self filteredSections];
    goto label_0x4b8cb8;

label_0x4b8ca8: ;
    r3 = [self sections];
    return ((r3 == 0) ? NSArray0__struct : r3);

label_0x4b8cb8: ;
    return (id)DYVal();
}

// [0x4b8cd0..0x4b8d68]
- (void)ensureSearchIndexLoaded {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self searchIndex];
    if (!r1) goto label_0x4b8d00;
    return;
    r2 = [NSMutableSet set];
    r3 = [NSMutableArray array];
    r4 = hook_or_fn_0x4c54c4(r3);
    r5 = hook_or_fn_0x4bf5ac(r4, @"", 0, r2);
    r6 = [self setSearchIndex:r3];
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
    r1 = [self searchField];
    r2 = [(id)r1 text];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 stringByTrimmingCharactersInSet:r3];
    r5 = [self searchField];
    r6 = [(id)r5 text];
    r7 = [(id)r6 length];
    r8 = [self searchClearBtn];
    r9 = [(id)r8 setHidden:(r7 == 0)];
    r10 = [(id)r4 length];
    if (!r10) goto label_0x4b9038;
    r11 = [self ensureSearchIndexLoaded];
    r12 = [self setIsSearching:1];
    r13 = [(id)r4 lowercaseString];
    r14 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r15 = [(id)r13 componentsSeparatedByCharactersInSet:r14];
    r16 = [NSMutableArray array];
    r17 = [self searchIndex];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r18) goto label_0x4b8f7c;

label_0x4b8eac: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4b8ebc;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x4b8ebc: ;
    r20 = [(id)r15 countByEnumeratingWithState:&local_0x30 objects:&local_0xc0 count:16];
    if (!r20) goto label_0x4b8f38;

label_0x4b8ee0: ;
    if ((*v8) == (*v8)) goto label_0x4b8ef0;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x4b8ef0: ;
    r22 = [v8[0] length];
    if (!r22) goto label_0x4b8f20;
    r23 = [v8[0] searchableText];
    r24 = [(id)r23 containsString:v8[0]];
    if (!r24) goto label_0x4b8f5c;
    if ((0 + 1) < r20) goto label_0x4b8ee4;
    r25 = [(id)r15 countByEnumeratingWithState:&local_0x30 objects:&local_0xc0 count:16];
    if (r25) goto label_0x4b8ee0;
    r26 = [v8[0] item];
    r27 = [(id)r16 addObject:r26];
    goto label_0x4b8f60;

label_0x4b8f5c: ;
    if ((0 + 1) < r18) goto label_0x4b8eb0;
    r28 = [(id)r17 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r28) goto label_0x4b8eac;
    r29 = [(id)r16 count];
    if (!r29) goto label_0x4b90a0;
    r30 = [(id)r16 count];
    r31 = [NSString stringWithFormat:@"搜索结果 · %lu（长按条目跳转所在位置）"];
    r32 = hook_or_fn_0x4bf510(r31, 0, r16, (v29 - 0xe0));
    r33 = [NSArray arrayWithObjects:&local_0xb8 count:1];
    r34 = [self setFilteredSections:r33];
    r35 = [self filteredSections];
    r36 = hook_or_fn_0x4bef54(r35, 0, r33, 1);
    r37 = [self emptySearchLabel];
    r38 = [(id)r37 setHidden:1];
    goto label_0x4b90c0;
    r39 = [(0 + 1) setIsSearching:0];
    r40 = [(0 + 1) setFilteredSections:0];
    r41 = [(0 + 1) emptySearchLabel];
    r42 = [(id)r41 setHidden:1];
    r43 = [(0 + 1) sections];
    r44 = hook_or_fn_0x4bef54(r43, 0, 1, 1);
    r45 = [(0 + 1) setCachedVisibleItems:0];
    r46 = [(0 + 1) tableView];
    r47 = [(id)r46 reloadData];
    goto label_0x4b90f0;
    r48 = [self setFilteredSections:NSArray0__struct];
    r49 = [self emptySearchLabel];
    r50 = [(id)r49 setHidden:0];
    r51 = [self setCachedVisibleItems:0];
    r52 = [self tableView];
    r53 = [(id)r52 reloadData];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4b9108;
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
    r1 = [self searchField];
    r2 = [(id)r1 setText:@""];
    [self handleSearchTextChanged];
    return;
}

// [0x4b914c..0x4b9164]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = [textFieldShouldReturn resignFirstResponder];
    return 1;
}

// [0x4b9164..0x4b919c]
- (void)textFieldDidBeginEditing:(id)textFieldDidBeginEditing {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x4b919c..0x4b91d4]
- (void)textFieldDidEndEditing:(id)textFieldDidEndEditing {
    DYVal r1;
    DYVal local_0x8;
    DYVal v3;
    r1 = [UIView animateWithDuration:&local_0x8 animations:v3];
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
    r1 = [self view];
    r2 = [(id)r1 bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, v30);
    r4 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 160)];
    r5 = [self isRootPage];
    if (!r5) goto label_0x4b9834;
    r6 = [[DISettingsHeroCardView alloc] initWithFrame:CGRectMake(0.0, 6, d2, 175)];
    r7 = [(id)r6 setAutoresizingMask:2];
    r8 = hook_or_fn_0x4bf23c(r7, v30, 2);
    r9 = [(id)r8 objectForKeyedSubscript:@"DYInsStyleEnabled"];
    if (!r9) goto label_0x4b92c8;
    r10 = (r9[0x10])(r9, v30, @"DYInsStyleEnabled");
    r11 = [self setHeroMasterItem:r10];
    r12 = [self heroMasterItem];
    r13 = [(id)r6 setMasterItem:r12];

label_0x4b92c8: ;
    *&local_0x48 = /* weak */ self;
    r14 = [(id)r6 setOnToggleChanged:&local_0x20];
    r15 = [(id)r6 refreshState];
    r16 = [(id)r6 preferredHeightForWidth:&local_0x20];
    r17 = [(id)r6 setFrame:CGRectMake(0.0, 6, d2, d3)];
    r18 = [(id)r4 addSubview:r6];
    r19 = [self setHeroCard:r6];
    r20 = [[UIView alloc] initWithFrame:CGRectMake(16, (d9 + 6), (d8 + -32), 42)];
    r21 = [(id)r20 setAutoresizingMask:2];
    r22 = hook_or_fn_0x4be804(r21, &local_0x48, 2);
    r23 = [(id)r20 setBackgroundColor:r22];
    r24 = [(id)r20 layer];
    r25 = [(id)r24 setCornerRadius:21];
    r26 = [(id)r20 layer];
    r27 = [(id)r26 setCornerCurve:(*kCACornerCurveContinuous)];
    r28 = [(id)r20 layer];
    r29 = [(id)r28 setBorderWidth:0.5];
    r30 = hook_or_fn_0x4b1798(r28, &local_0x48, (*kCACornerCurveContinuous));
    r31 = [(id)r30 CGColor];
    r32 = [(id)r20 layer];
    r33 = [(id)r32 setBorderColor:r31];
    r34 = [UIColor blackColor];
    r35 = [(id)r34 CGColor];
    r36 = [(id)r20 layer];
    r37 = [(id)r36 setShadowColor:r35];
    r38 = [(id)r20 layer];
    r39 = [(id)r38 setShadowOpacity:r35];
    r40 = [(id)r20 layer];
    r41 = [(id)r40 setShadowRadius:r35];
    r42 = [(id)r20 layer];
    r43 = [(id)r42 setShadowOffset:r35];
    r44 = [[UIImageView alloc] initWithFrame:CGRectMake(13, 12, 16, 16)];
    r45 = hook_or_fn_0x41bf20(@"search", &local_0x48, r35);
    r46 = [(id)r45 imageWithRenderingMode:2];
    r47 = [(id)r44 setImage:r46];
    r48 = hook_or_fn_0x4b079c(r45, &local_0x48, r46);
    r49 = [(id)r44 setTintColor:r48];
    r50 = [(id)r44 setContentMode:1];
    r51 = [(id)r20 addSubview:r44];
    r52 = [(id)r20 bounds];
    r53 = DY_SDK_CALL(CGRectGetWidth, r52, &local_0x48, r44);
    r54 = [[UITextField alloc] initWithFrame:CGRectMake(36, 0.0, (16 + -70), 40)];
    r55 = [(id)r54 setAutoresizingMask:2];
    r56 = [(id)r54 setDelegate:self];
    r57 = [UIFont systemFontOfSize:self weight:v3];
    r58 = [(id)r54 setFont:r57];
    r59 = hook_or_fn_0x4b078c(r57, &local_0x48, r57);
    r60 = [(id)r54 setTextColor:r59];
    r61 = hook_or_fn_0x4be7f4(r59, &local_0x48, r59);
    r62 = [(id)r54 setTintColor:r61];
    r63 = [(id)r54 setReturnKeyType:6];
    r64 = hook_or_fn_0x4b17ac([NSAttributedString alloc], &local_0x48, 6);
    r65 = [UIFont systemFontOfSize:6 weight:v3];
    r66 = [NSDictionary dictionaryWithObjects:&local_0x60 forKeys:&local_0x50 count:2];
    r67 = [[NSAttributedString alloc] initWithString:@"搜索" attributes:r66];
    r68 = [(id)r54 setAttributedPlaceholder:r67];
    r69 = [(id)r54 addTarget:self action:@selector(handleSearchTextChanged) forControlEvents:0x20000];
    r70 = [(id)r20 addSubview:r54];
    r71 = [UIButton buttonWithType:1];
    r72 = [(id)r20 bounds];
    r73 = DY_SDK_CALL(CGRectGetWidth, r72, &local_0x48, 1, @selector(handleSearchTextChanged));
    r74 = [(id)r71 setFrame:CGRectMake((14.5 + -34), 4, 30, 32)];
    r75 = [(id)r71 setAutoresizingMask:1];
    r76 = [(id)r71 setTitle:@"✕" forState:0];
    r77 = hook_or_fn_0x4b079c(r76, &local_0x48, @"✕", 0);
    r78 = [(id)r71 setTitleColor:r77 forState:0];
    r79 = [UIFont systemFontOfSize:r77 weight:0];
    r80 = [(id)r71 titleLabel];
    r81 = [(id)r80 setFont:r79];
    r82 = [(id)r71 setHidden:1];
    r83 = [(id)r71 addTarget:self action:@selector(handleSearchClearTap) forControlEvents:64];
    r84 = [(id)r20 addSubview:r71];
    r85 = [(id)r4 addSubview:r20];
    r86 = [self setSearchCardView:r20];
    r87 = [self setSearchField:r54];
    r88 = [self setSearchClearBtn:r71];
    r89 = [self emptySearchLabel];
    if (!(r89 == 0)) goto label_0x4b9808;
    r90 = [[UILabel alloc] initWithFrame:CGRectMake(24, 316, (d8 + -48), 28)];
    r91 = [(id)r90 setAutoresizingMask:2];
    r92 = [(id)r90 setText:@"未找到匹配功能"];
    r93 = [(id)r90 setTextAlignment:1];
    r94 = [UIFont systemFontOfSize:1 weight:@selector(handleSearchClearTap)];
    r95 = [(id)r90 setFont:r94];
    r96 = hook_or_fn_0x4b079c(r94, &local_0x48, r94, @selector(handleSearchClearTap));
    r97 = [(id)r90 setTextColor:r96];
    r98 = [(id)r90 setHidden:1];
    r99 = [self tableView];
    r100 = [(id)r99 addSubview:r90];
    r101 = [self setEmptySearchLabel:r90];
    goto label_0x4b9a50;

label_0x4b9834: ;
    r102 = [[r90[0xbf8] alloc] initWithFrame:CGRectMake(20, 6, (d8 + -40), 34)];
    r103 = [(id)r102 setAutoresizingMask:2];
    r104 = [self pageTitle];
    r105 = [(id)r102 setText:r104];
    r106 = [r71[0xc20] systemFontOfSize:r104 weight:v3];
    r107 = [(id)r102 setFont:r106];
    r108 = hook_or_fn_0x4b078c(r106, r106);
    r109 = [(id)r102 setTextColor:r108];
    r110 = [(id)r4 addSubview:r102];
    r111 = [self pageNote];
    r112 = [(id)r111 length];
    if (!r112) goto label_0x4b9a48;
    r113 = [UIView new];
    r114 = hook_or_fn_0x4be804(r113, r102);
    r115 = [(id)r113 setBackgroundColor:r114];
    r116 = [(id)r113 layer];
    r117 = [(id)r116 setCornerRadius:14];
    r118 = [(id)r113 layer];
    r119 = [(id)r118 setCornerCurve:(*r44)];
    r120 = [(id)r113 layer];
    r121 = [(id)r120 setBorderWidth:0.5];
    r122 = hook_or_fn_0x4b1798(r120, (*r44));
    r123 = [(id)r122 CGColor];
    r124 = [(id)r113 layer];
    r125 = [(id)r124 setBorderColor:r123];
    r126 = [(id)r113 setAutoresizingMask:2];
    r127 = [r90[0xbf8] new];
    r128 = [self pageNote];
    r129 = [(id)r127 setText:r128];
    r130 = [(id)r127 setNumberOfLines:0];
    r131 = [r71[0xc20] systemFontOfSize:0 weight:v3];
    r132 = [(id)r127 setFont:r131];
    r133 = hook_or_fn_0x4b079c(r131, r131);
    r134 = [(id)r127 setTextColor:r133];
    r135 = [(id)r127 sizeThatFits:r133];
    r136 = [(id)r127 setFrame:CGRectMake(16, 12, (d8 + -40), 34)];
    r137 = [(id)r113 addSubview:r127];
    r138 = [(id)r113 setFrame:CGRectMake(16, 52, (d8 + -40), 34)];
    r139 = [(id)r4 addSubview:r113];
    goto label_0x4b9a4c;
    r140 = [(id)r4 setFrame:CGRectMake(0.0, 0.0, (d8 + -40), 34)];
    r141 = [self tableView];
    r142 = [(id)r141 setTableHeaderView:r4];
    r143 = [self isRootPage];
    if (!r143) goto label_0x4b9b64;
    r144 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, (d8 + -40), 52)];
    r145 = [[UILabel alloc] initWithFrame:CGRectMake(20, 12, (d8 + -40), 20)];
    r146 = [(id)r145 setAutoresizingMask:2];
    r147 = hook_or_fn_0x4bf2ac(r146, 2);
    r148 = [NSString stringWithFormat:@"%@ · v%@"];
    r149 = [(id)r145 setText:r148];
    r150 = [(id)r145 setTextAlignment:1];
    r151 = [UIFont monospacedDigitSystemFontOfSize:1 weight:v3];
    r152 = [(id)r145 setFont:r151];
    r153 = hook_or_fn_0x4b17ac(r151, r151);
    r154 = [(id)r145 setTextColor:r153];
    r155 = [(id)r144 addSubview:r145];
    r156 = [self setFooterSigLabel:r145];
    r157 = [self tableView];
    r158 = [(id)r157 setTableFooterView:r144];
    goto label_0x4b9b88;
    r159 = [(id)r157 initWithFrame:CGRectMake(0.0, 0.0, (d8 + -40), 24)];
    r160 = [(id)r157 tableView];
    r161 = [(id)r160 setTableFooterView:r159];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4b9ba8;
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
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = [self view];
    r6 = [(id)r5 safeAreaInsets];
    r7 = [self topBarView];
    r8 = [(id)r7 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r9 = [self topBarMist];
    r10 = [(id)r9 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r11 = [self topBarView];
    r12 = [(id)r11 bounds];
    r13 = [self topBarBlur];
    r14 = [(id)r13 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r15 = UIScreen.mainScreen;
    r16 = [(id)r15 scale];
    r17 = [self topBarHairline];
    r18 = [(id)r17 setFrame:CGRectMake(0.0, 1, d2, d3)];
    r19 = [self topBarView];
    r20 = [self topBarMist];
    r21 = [(id)r19 sendSubviewToBack:r20];
    r22 = [self topBarView];
    r23 = [self backButton];
    r24 = [(id)r22 bringSubviewToFront:r23];
    r25 = [self topBarView];
    r26 = [self navTitleLabel];
    r27 = [(id)r25 bringSubviewToFront:r26];
    r28 = [self backButton];
    r29 = [(id)r28 setFrame:CGRectMake(16, 1, 36, d3)];
    r30 = [self navTitleLabel];
    r31 = [(id)r30 setFrame:CGRectMake(64, 1, 36, 32)];
    r32 = [self tableView];
    r33 = [(id)r32 contentInset];
    if (1 != 0.0) goto label_0x4b9e2c;
    if (32 != 0.0) goto label_0x4b9e2c;
    if ((d9 + -128) != 16) goto label_0x4b9e30;
    goto label_0x4b9e8c;

label_0x4b9e30: ;
    r34 = [self tableView];
    r35 = [(id)r34 setContentInset:v2];
    r36 = [self tableView];
    r37 = [(id)r36 setScrollIndicatorInsets:v2];

label_0x4b9e8c: ;
    r38 = [self hasPositionedTopOffset];
    if ((r38 & 1)) goto label_0x4b9f14;
    r39 = [self view];
    r40 = [(id)r39 window];
    if (!r40) goto label_0x4b9f14;
    r41 = [self setHasPositionedTopOffset:1];
    r42 = [self tableView];
    r43 = [(id)r42 contentOffset];
    if (d9 <= 0.5) goto label_0x4b9f14;
    r44 = [self tableView];
    r45 = [(id)r44 setContentOffset:1];

label_0x4b9f14: ;
    return;

label_0x4b9e2c: ;
    return;
}

// [0x4b9f1c..0x4ba074]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = [super viewWillAppear:viewWillAppear];
    *0x891058 = /* weak */ self;
    r2 = hook_or_fn_0x3813b0(self, self, viewWillAppear);
    r3 = [self navigationController];
    if (!r3) goto label_0x4ba060;
    r4 = [self hasSavedNavState];
    if ((r4 & 1)) goto label_0x4b9f8c;
    r5 = [self setHasSavedNavState:1];
    r6 = [(id)r3 isNavigationBarHidden];
    r7 = [self setPrevNavBarHidden:r6];
    r8 = [(id)r3 setNavigationBarHidden:1 animated:viewWillAppear];
    r9 = [(id)r3 interactivePopGestureRecognizer];
    if (!r9) goto label_0x4ba060;
    r10 = [self prevPopDelegate];
    if (r10) goto label_0x4ba024;
    r11 = [(id)r3 interactivePopGestureRecognizer];
    r12 = [(id)r11 delegate];
    if (r12 == self) goto label_0x4ba028;
    r13 = [(id)r3 interactivePopGestureRecognizer];
    r14 = [(id)r13 delegate];
    r15 = [self setPrevPopDelegate:r14];

label_0x4ba028: ;
    r16 = [(id)r3 interactivePopGestureRecognizer];
    r17 = [(id)r16 setDelegate:self];
    r18 = [(id)r3 interactivePopGestureRecognizer];
    r19 = [(id)r18 setEnabled:1];

label_0x4ba060: ;
    r20 = [self reloadSettingsUI];
    return;

label_0x4b9f8c: ;
label_0x4ba024: ;
    return;
}

// [0x4ba074..0x4ba174]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self navigationController];
    if (!r2) goto label_0x4ba168;
    r3 = [(id)r2 topViewController];
    r4 = [DISettingsViewController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, viewWillDisappear);
    if ((r5 & 1)) goto label_0x4ba164;
    r6 = [self prevNavBarHidden];
    r7 = [(id)r2 setNavigationBarHidden:r6 animated:viewWillDisappear];
    r8 = [(id)r2 interactivePopGestureRecognizer];
    if (!r8) goto label_0x4ba164;
    r9 = [(id)r2 interactivePopGestureRecognizer];
    r10 = [(id)r9 delegate];
    if (r10 != self) goto label_0x4ba164;
    r11 = [self prevPopDelegate];
    r12 = [(id)r2 interactivePopGestureRecognizer];
    r13 = [(id)r12 setDelegate:r11];
    return;

label_0x4ba164: ;
label_0x4ba168: ;
    return;
}

// [0x4ba174..0x4ba1c0]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3;
    r1 = [self navigationController];
    r2 = [(id)r1 viewControllers];
    r3 = [(id)r2 count];
    return (r3 hi 1);
}

// [0x4ba1c0..0x4ba278]
- (void)handleBackTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self navigationController];
    if (!r1) goto label_0x4ba24c;
    r2 = [self navigationController];
    r3 = [(id)r2 viewControllers];
    r4 = [(id)r3 count];
    if (r4 < 2) goto label_0x4ba24c;
    r5 = [self navigationController];
    r6 = [(id)r5 popViewControllerAnimated:1];
    return;

label_0x4ba24c: ;
    r7 = [(id)r5 presentingViewController];
    if (!r7) goto label_0x4ba270;
    [(id)r5 dismissViewControllerAnimated:1 completion:0];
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
    r1 = [self applyThemeAppearance];
    r2 = [self activeSections];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0x100) count:16];
    if (!r3) goto label_0x4ba4b4;

label_0x4ba2d4: ;

label_0x4ba2d8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4ba2e8;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x4ba2e8: ;
    r5 = [v8[0] itemArray];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0xe0 objects:&local_0x260 count:16];
    if (!r6) goto label_0x4ba494;

label_0x4ba31c: ;

label_0x4ba320: ;
    if ((*v8) == (*v8)) goto label_0x4ba330;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x4ba330: ;
    r8 = [v8[0] identifier];
    r9 = [(id)r8 isEqualToString:@"DYInsAuthStatusEntry"];
    if (!r9) goto label_0x4ba36c;
    r10 = hook_or_fn_0x47c758(r8, @"DYInsAuthStatusEntry");
    r11 = [v8[0] setDetail:r10];
    goto label_0x4ba3b4;
    r12 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf49, r10);
    if (!r12) goto label_0x4ba3b4;
    r13 = (r12[0x10])(r12, 0x88bf49, r10);
    r14 = [v8[0] setDetail:((r13 == 0) ? @"" : r13)];
    r15 = [v8[0] type];
    if (r15 != 6) goto label_0x4ba47c;
    r16 = [v8[0] identifier];
    r17 = [(id)r16 length];
    if (!r17) goto label_0x4ba478;
    r18 = [v8[0] identifier];
    r19 = [(id)r18 isEqualToString:@"DYInsStyleEnabled"];
    if ((r19 & 1)) goto label_0x4ba47c;
    r20 = NSUserDefaults.standardUserDefaults;
    r21 = [v8[0] identifier];
    r22 = [(id)r20 objectForKey:r21];
    if (!r22) goto label_0x4ba47c;
    r23 = NSUserDefaults.standardUserDefaults;
    r24 = [v8[0] identifier];
    r25 = [(id)r23 boolForKey:r24];
    r26 = [v8[0] setIsSwitchOn:r25];
    if ((0 + 1) < r6) goto label_0x4ba320;
    r27 = [(id)r5 countByEnumeratingWithState:&local_0xe0 objects:&local_0x260 count:16];
    if (r27) goto label_0x4ba31c;
    if ((r24 + 1) < @selector(iconOnlyMode)) goto label_0x4ba2d8;
    r28 = [(id)r2 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0x100) count:16];
    if (r28) goto label_0x4ba2d4;
    r29 = [self activeSections];
    r30 = hook_or_fn_0x4bef54(r29, 0x88bf49, &local_0x120, (v29 - 0x100));
    r31 = [self heroCard];
    r32 = [(id)r31 refreshState];
    r33 = [self isRootPage];
    if (!r33) goto label_0x4ba674;
    r34 = [self heroCard];
    if (!r34) goto label_0x4ba674;
    r35 = [self tableView];
    r36 = [(id)r35 tableHeaderView];
    if (!r36) goto label_0x4ba674;
    r37 = [self view];
    r38 = [(id)r37 bounds];
    r39 = DY_SDK_CALL(CGRectGetWidth, r38, 0x88bf49, &local_0x120, (v29 - 0x100));
    r40 = [self heroCard];
    r41 = [(id)r40 preferredHeightForWidth:&local_0x120];
    r42 = [self heroCard];
    r43 = [(id)r42 frame];
    r44 = DY_SDK_CALL(CGRectGetHeight, r43, 0x88bf49, &local_0x120, (v29 - 0x100));
    if (d10 <= 0.5) goto label_0x4ba674;
    r45 = [self tableView];
    r46 = [(id)r45 tableHeaderView];
    r47 = [self heroCard];
    r48 = [(id)r47 setFrame:CGRectMake(0.0, 6, d2, d3)];
    r49 = [self searchCardView];
    if (!r49) goto label_0x4ba644;
    r50 = [self searchCardView];
    r51 = [(id)r50 setFrame:CGRectMake(16, 6, d2, 42)];

label_0x4ba644: ;
    r52 = [(id)r46 setFrame:CGRectMake(0.0, 0.0, d2, (d9 + 4))];
    r53 = [self tableView];
    r54 = [(id)r53 setTableHeaderView:r46];
    if (!*0x891070) goto label_0x4ba770;
    r55 = [self tableView];
    r56 = [(id)r55 visibleCells];
    r57 = [(id)r56 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e0 count:16];
    if (!r57) goto label_0x4ba718;

label_0x4ba6c8: ;
    if ((*v8) == (*v8)) goto label_0x4ba6d8;
    r58 = DY_SDK_CALL(objc_enumerationMutation, r56);

label_0x4ba6d8: ;
    r59 = [DISettingsRowCell class];
    r60 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r59);
    if (!(r60 & 1)) goto label_0x4ba700;
    r61 = [v8[0] refreshAppearanceInPlaceExcludingSwitch:*0x891070];
    if ((0 + 1) < r57) goto label_0x4ba6cc;
    r62 = [(id)r56 countByEnumeratingWithState:&local_0xa0 objects:&local_0x1e0 count:16];
    if (r62) goto label_0x4ba6c8;
    *&local_0x98 = /* weak */ self;
    r63 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500, &local_0xa0, &local_0x1e0);
    r64 = DY_SDK_CALL(dispatch_after, r63, dispatch_main_q, &local_0x70, &local_0x1e0);
    goto label_0x4ba8bc;

label_0x4ba770: ;
    r65 = [self cachedVisibleItems];
    r66 = [(id)r65 count];
    r67 = [self activeSections];
    r68 = [(id)r67 count];
    if (r66 != r68) goto label_0x4ba880;
    r69 = [self cachedVisibleItems];
    r70 = [(id)r69 count];
    r71 = [self tableView];
    r72 = [(id)r71 numberOfSections];
    if (r70 != r72) goto label_0x4ba888;
    r73 = [self applyAnimatedVisibilityDiff];
    r74 = [self tableView];
    r75 = [(id)r74 visibleCells];
    r76 = [(id)r75 countByEnumeratingWithState:&local_0x30 objects:&local_0x160 count:16];
    if (!r76) goto label_0x4ba8b8;

label_0x4ba830: ;
    if ((*v8) == (*v8)) goto label_0x4ba840;
    r77 = DY_SDK_CALL(objc_enumerationMutation, r75);

label_0x4ba840: ;
    r78 = [DISettingsRowCell class];
    r79 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r78);
    if (!(r79 & 1)) goto label_0x4ba860;
    r80 = [v8[0] refreshAppearanceInPlaceExcludingSwitch:0];
    if ((0 + 1) < r76) goto label_0x4ba834;
    r81 = [(id)r75 countByEnumeratingWithState:&local_0x30 objects:&local_0x160 count:16];
    if (r81) goto label_0x4ba830;
    goto label_0x4ba8b8;

label_0x4ba888: ;
    r82 = [self computeVisibleSnapshot];
    r83 = [self setCachedVisibleItems:r82];
    r84 = [self tableView];
    r85 = [(id)r84 reloadData];
    if ((*stack_chk_guard) != v8) goto label_0x4ba8d0;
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
    r1 = [self tableView];
    r2 = [(id)r1 adjustedContentInset];
    r3 = [scrollViewDidScroll contentOffset];
    r4 = [self topBarBlur];
    r5 = [(id)r4 setAlpha:0.0];
    r6 = [self topBarHairline];
    r7 = [(id)r6 setAlpha:0.0];
    r8 = [self navTitleLabel];
    r9 = [(id)r8 setAlpha:0.0];
    return;
}

// [0x4ba980..0x4ba9fc]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self activeSections];
    r2 = [self cachedVisibleItems];
    r3 = [(id)r2 count];
    r4 = [(id)r1 count];
    if (r3 == r4) goto label_0x4ba9e8;
    r5 = [self computeVisibleSnapshot];
    r6 = [self setCachedVisibleItems:r5];
    r7 = [(id)r1 count];
    return r7;

label_0x4ba9e8: ;
    return (NSInteger)DYVal();
}

// [0x4ba9fc..0x4baa54]
- (BOOL)isSectionCollapsible:(id)isSectionCollapsible {
    DYVal r1, r2, r3;
    r1 = [self isSearching];
    if (!(r1 & 1)) goto label_0x4baa24;
    goto label_0x4baa44;

label_0x4baa24: ;
    r2 = DY_SDK_CALL(objc_getAssociatedObject, isSectionCollapsible, 0x88bf51);
    r3 = [(id)r2 boolValue];
    return r3;

label_0x4baa44: ;
    return (BOOL)DYVal();
}

// [0x4baa54..0x4baacc]
- (BOOL)isSectionExpanded:(id)isSectionExpanded {
    DYVal r1, r2, r3, r4;
    r1 = [self isSectionCollapsible:isSectionExpanded];
    if (!r1) goto label_0x4baab8;
    r2 = [isSectionExpanded sectionHeaderTitle];
    r3 = [self expandedSections];
    r4 = [(id)r3 containsObject:((r2 == 0) ? @"" : r2)];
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
    r1 = [handleToggleCollapsibleSection tag];
    r2 = [self activeSections];
    if (((r1 >> 63) & 1)) goto label_0x4bac18;
    r3 = [(id)r2 count];
    if (r1 >= r3) goto label_0x4bac18;
    r4 = [(id)r2 objectAtIndexedSubscript:r1];
    r5 = [(id)r4 sectionHeaderTitle];
    r6 = [self expandedSections];
    if (r6) goto label_0x4bab70;
    r7 = [NSMutableSet set];
    r8 = [self setExpandedSections:r7];

label_0x4bab70: ;
    r9 = [self expandedSections];
    r10 = [(id)r9 containsObject:((r5 == 0) ? @"" : r5)];
    r11 = [self expandedSections];
    if (!r10) goto label_0x4babac;
    r12 = [(id)r11 removeObject:((r5 == 0) ? @"" : r5)];
    goto label_0x4babb0;

label_0x4babac: ;
    r13 = [(id)v0 addObject:v2];
    r14 = [self computeVisibleSnapshot];
    r15 = [self setCachedVisibleItems:r14];
    r16 = [self tableView];
    r17 = [NSIndexSet indexSetWithIndex:r1];
    r18 = [(id)r16 reloadSections:r17 withRowAnimation:100];

label_0x4bac18: ;
    return;

label_0x4babb0: ;
    return;
}

// [0x4bac24..0x4bac54]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = [self visibleItemsForSectionIndex:numberOfRowsInSection];
    r2 = [(id)r1 count];
    return r2;
}

// [0x4bac54..0x4bad3c]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30;
    r1 = [self activeSections];
    r2 = [heightForRowAtIndexPath section];
    if (((r2 >> 63) & 1)) goto label_0x4bad10;
    r3 = [heightForRowAtIndexPath section];
    r4 = [(id)r1 count];
    if (r3 >= r4) goto label_0x4bad10;
    r5 = [heightForRowAtIndexPath section];
    r6 = [(id)r1 objectAtIndexedSubscript:r5];
    r7 = [self visibleItemsInSection:r6];
    r8 = [heightForRowAtIndexPath row];
    if (((r8 >> 63) & 1)) goto label_0x4bad18;
    r9 = [heightForRowAtIndexPath row];
    r10 = [(id)r7 count];
    if (r9 >= r10) goto label_0x4bad18;
    r11 = [heightForRowAtIndexPath row];
    r12 = [(id)r7 objectAtIndexedSubscript:r11];
    r13 = tableView.bounds;
    r14 = DY_SDK_CALL(CGRectGetWidth, r13, v30, r11, heightForRowAtIndexPath);
    r15 = [DISettingsRowCell preferredHeightForItem:r12 tableWidth:heightForRowAtIndexPath];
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
    r1 = [self activeSections];
    if (((heightForHeaderInSection >> 63) & 1)) goto label_0x4badf8;
    r2 = [(id)r1 count];
    if (heightForHeaderInSection >= r2) goto label_0x4badf8;
    r3 = [(id)r1 objectAtIndexedSubscript:heightForHeaderInSection];
    r4 = [self visibleItemsInSection:r3];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x4badc0;
    r6 = [self isSectionCollapsible:r3];
    if (!(r6 & 1)) goto label_0x4badc8;
    goto label_0x4badf4;

label_0x4badc0: ;
    goto label_0x4badf4;

label_0x4badc8: ;
    r7 = [(id)r3 sectionHeaderTitle];
    r8 = [(id)r7 length];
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
    r1 = [self activeSections];
    r2 = tableView.bounds;
    r3 = DY_SDK_CALL(CGRectGetWidth, tableView, v30, tableView, viewForHeaderInSection);
    if (((viewForHeaderInSection >> 63) & 1)) goto label_0x4bb06c;
    r4 = [(id)r1 count];
    if (viewForHeaderInSection >= r4) goto label_0x4bb06c;
    r5 = [(id)r1 objectAtIndexedSubscript:viewForHeaderInSection];
    r6 = [self visibleItemsInSection:r5];
    r7 = [(id)r6 count];
    if (!r7) goto label_0x4bb084;
    r8 = [(id)r5 sectionHeaderTitle];
    r9 = [self isSectionCollapsible:r5];
    if (!r9) goto label_0x4bb09c;
    r10 = [self isSectionExpanded:r5];
    r11 = [[DISettingsBlockLayoutView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 52)];
    r12 = [UIColor clearColor];
    r13 = [(id)r11 setBackgroundColor:r12];
    r14 = [UIButton buttonWithType:0];
    r15 = hook_or_fn_0x4b07bc(16777215, 0x212124, 0, viewForHeaderInSection);
    r16 = [(id)r14 setBackgroundColor:r15];
    r17 = [(id)r14 layer];
    r18 = [(id)r17 setCornerRadius:14];
    r19 = [(id)r14 layer];
    r20 = [(id)r19 setCornerCurve:(*kCACornerCurveContinuous)];
    r21 = [(id)r14 setTag:viewForHeaderInSection];
    r22 = [(id)r14 addTarget:self action:@selector(handleToggleCollapsibleSection:) forControlEvents:64];
    r23 = [UILabel new];
    r24 = [(id)r23 setText:r8];
    r25 = [UIFont systemFontOfSize:r8 weight:@selector(handleToggleCollapsibleSection:)];
    r26 = [(id)r23 setFont:r25];
    r27 = [(id)r23 setLineBreakMode:4];
    r28 = hook_or_fn_0x4b078c(r27, 0x212124, 4, @selector(handleToggleCollapsibleSection:));
    r29 = [(id)r23 setTextColor:r28];
    r30 = [(id)r23 setUserInteractionEnabled:0];
    r31 = [(id)r14 addSubview:r23];
    r32 = [UILabel new];
    r33 = [(id)r32 setText:((r10 != 0) ? @"收起 ⌃" : @"展开 ⌄")];
    r34 = [(id)r32 setTextAlignment:1];
    r35 = [UIFont systemFontOfSize:1 weight:@selector(handleToggleCollapsibleSection:)];
    r36 = [(id)r32 setFont:r35];
    if (!r10) goto label_0x4bb168;
    r37 = [UIColor colorWithRed:r35 green:@selector(handleToggleCollapsibleSection:) blue:64 alpha:v5];
    goto label_0x4bb17c;
    r38 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 0.964706, 0.01)];
    goto label_0x4bb2a4;
    r39 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 0.964706, 0.01)];
    goto label_0x4bb2a0;
    r40 = [[DISettingsBlockLayoutView alloc] initWithFrame:CGRectMake(0.0, 0.0, 0.964706, 34)];
    r41 = [UIColor clearColor];
    r42 = [(id)r40 setBackgroundColor:r41];
    r43 = [@selector(iconOnlyMode) length];
    if (!r43) goto label_0x4bb29c;
    r44 = [UILabel new];
    r45 = [(id)r44 setText:@selector(iconOnlyMode)];
    r46 = [UIFont systemFontOfSize:@selector(iconOnlyMode) weight:@selector(handleToggleCollapsibleSection:)];
    r47 = [(id)r44 setFont:r46];
    r48 = hook_or_fn_0x4b079c(r46, 0x212124, r46, @selector(handleToggleCollapsibleSection:));
    r49 = [(id)r44 setTextColor:r48];
    r50 = [(id)r40 addSubview:r44];
    r51 = [(id)r40 setOnLayout:&local_0x10];
    r52 = [(id)r40 onLayout];
    return (r52[0x10])(r52, r40, &local_0x10, @selector(handleToggleCollapsibleSection:));
    goto label_0x4bb294;

label_0x4bb168: ;
    r53 = hook_or_fn_0x4b079c();
    r54 = [(id)r32 setTextColor:r53];
    if (!(r10 & 1)) goto label_0x4bb1bc;
    r55 = [UIColor colorWithRed:r53 green:v3 blue:v4 alpha:v5];
    goto label_0x4bb1e4;

label_0x4bb1bc: ;
    r56 = hook_or_fn_0x4b07bc(0, 16777215);

label_0x4bb1e4: ;
    r57 = [(id)r32 setBackgroundColor:v0];
    r58 = [(id)r32 layer];
    r59 = [(id)r58 setCornerRadius:11];
    r60 = [(id)r32 setClipsToBounds:1];
    r61 = [(id)r32 setUserInteractionEnabled:0];
    r62 = [(id)r44 addSubview:r32];
    r63 = [(id)r40 addSubview:r44];
    r64 = [(id)r40 setOnLayout:&local_0x38];
    r65 = [(id)r40 onLayout];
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
    r1 = [self activeSections];
    if (((heightForFooterInSection >> 63) & 1)) goto label_0x4bb418;
    r2 = [(id)r1 count];
    if (heightForFooterInSection >= r2) goto label_0x4bb418;
    r3 = [(id)r1 objectAtIndexedSubscript:heightForFooterInSection];
    r4 = [self visibleItemsInSection:r3];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x4bb404;
    r6 = [(id)r3 sectionFooterTitle];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x4bb40c;
    r8 = tableView.bounds;
    r9 = DY_SDK_CALL(CGRectGetWidth, r8, v30, r3, heightForFooterInSection);
    if (0.01 <= 200) goto label_0x4bb384;
    r10 = UIScreen.mainScreen;
    r11 = [(id)r10 bounds];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11, v30, r3, heightForFooterInSection);

label_0x4bb384: ;
    r13 = [UIFont systemFontOfSize:v2 weight:v3];
    r14 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r15 = [(id)r6 boundingRectWithSize:3 options:r14 attributes:0 context:v5];
    goto label_0x4bb410;

label_0x4bb404: ;
    goto label_0x4bb414;

label_0x4bb40c: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4bb434;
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
    r1 = tableView.bounds;
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30, tableView, viewForFooterInSection);
    if (d8 <= 200) goto label_0x4bb488;
    r3 = UIScreen.mainScreen;
    r4 = [(id)r3 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, v30, tableView, viewForFooterInSection);

label_0x4bb488: ;
    r6 = [self activeSections];
    if (((viewForFooterInSection >> 63) & 1)) goto label_0x4bb5ec;
    r7 = [(id)r6 count];
    if (viewForFooterInSection >= r7) goto label_0x4bb5ec;
    r8 = [(id)r6 objectAtIndexedSubscript:viewForFooterInSection];
    r9 = [self visibleItemsInSection:r8];
    r10 = [(id)r9 count];
    if (!r10) goto label_0x4bb604;
    r11 = [(id)r8 sectionFooterTitle];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x4bb61c;
    r13 = [UILabel new];
    r14 = [(id)r13 setText:r11];
    r15 = [(id)r13 setNumberOfLines:0];
    r16 = [(id)r13 setLineBreakMode:0];
    r17 = [UIFont systemFontOfSize:0 weight:v3];
    r18 = [(id)r13 setFont:r17];
    r19 = hook_or_fn_0x4b079c(r17, r17);
    r20 = [(id)r13 setTextColor:r19];
    r21 = [(id)r13 sizeThatFits:r19];
    r22 = [[DISettingsBlockLayoutView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r23 = [UIColor clearColor];
    r24 = [(id)r22 setBackgroundColor:r23];
    r25 = [(id)r22 addSubview:r13];
    r26 = [(id)r22 setOnLayout:&local_0x8];
    r27 = [(id)r22 onLayout];
    r28 = (r27[0x10])(r27, r22, &local_0x8);
    goto label_0x4bb630;
    r29 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 0.01)];
    goto label_0x4bb638;
    r30 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 0.01)];
    goto label_0x4bb634;
    r31 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, 4)];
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
    r1 = [tableView dequeueReusableCellWithIdentifier:@"di_row" forIndexPath:cellForRowAtIndexPath];
    r2 = [self activeSections];
    r3 = [cellForRowAtIndexPath section];
    r4 = [(id)r2 objectAtIndexedSubscript:r3];
    r5 = [self visibleItemsInSection:r4];
    r6 = [cellForRowAtIndexPath row];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = [(id)r5 count];
    if (r8 >= 2) goto label_0x4bb6e0;
    goto label_0x4bb70c;
    r9 = [cellForRowAtIndexPath row];
    if (!r9) goto label_0x4bb708;
    r10 = [cellForRowAtIndexPath row];
    r11 = [(id)r5 count];
    goto label_0x4bb70c;

label_0x4bb708: ;
    r12 = [(id)r1 configureWithItem:r7 position:1];
    return r1;

label_0x4bb6e0: ;
label_0x4bb70c: ;
    return (id)DYVal();
}

// [0x4bb730..0x4bb878]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:0];
    r2 = [self activeSections];
    r3 = [didSelectRowAtIndexPath section];
    r4 = [(id)r2 objectAtIndexedSubscript:r3];
    r5 = [self visibleItemsInSection:r4];
    r6 = [didSelectRowAtIndexPath row];
    if (((r6 >> 63) & 1)) goto label_0x4bb864;
    r7 = [didSelectRowAtIndexPath row];
    r8 = [(id)r5 count];
    if (r7 >= r8) goto label_0x4bb864;
    r9 = [didSelectRowAtIndexPath row];
    r10 = [(id)r5 objectAtIndexedSubscript:r9];
    if (!r10) goto label_0x4bb860;
    r11 = [(id)r10 isEnable];
    if (!r11) goto label_0x4bb860;
    r12 = [(id)r10 cellType];
    if (r12 == 6) goto label_0x4bb860;
    r13 = DY_SDK_CALL(objc_getAssociatedObject, r10, 0x88bf4c, r9, 0);
    if (r13) goto label_0x4bb85c;
    r14 = DY_SDK_CALL(objc_getAssociatedObject, r10, 0x88bf4d, r9, 0);
    if (r14) goto label_0x4bb85c;
    *0x891058 = /* weak */ self;
    r15 = [(id)r10 cellTappedBlock];
    if (!r15) goto label_0x4bb85c;
    r16 = hook_or_fn_0x4b0764(r15, self, r9, 0);
    r17 = [(id)r10 cellTappedBlock];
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

// [0x4bbd8c..0x4bbe10]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
