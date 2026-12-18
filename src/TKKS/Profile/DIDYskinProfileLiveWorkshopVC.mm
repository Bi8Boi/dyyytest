// ============================================================================
//  DIDYskinProfileLiveWorkshopVC.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : DIDYskinProfileLiveWorkshopVC : UIViewController
//  Layout    : Binary Class @ 0x881790 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 28 methods, 0 helper/hook funcs
//  Pref Keys : DYInsDYskinProfileBgMode, DYInsDYskinProfileMode, DYInsDYskinProfileStatsGlow
//  Class Refs: DAITheme, NSDictionary, NSMutableArray, NSString, NSUserDefaults, TKKSConfig, UIBlurEffect, UIButton (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIDYskinProfileLiveWorkshopVC

@implementation DIDYskinProfileLiveWorkshopVC

// [0x118240..0x118d14]
- (void)viewDidLoad {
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
    DYVal local_0x38, local_0x40;
    DYVal stack_chk_guard, v2, v3, v5;
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [NSMutableArray array];
    r6 = [self setModeButtons:r5];
    r7 = [NSMutableArray array];
    r8 = [self setToggleButtons:r7];
    r9 = [UIBlurEffect effectWithStyle:10];
    r10 = [[UIVisualEffectView alloc] initWithEffect:r9];
    r11 = [self setSheetCard:r10];
    r12 = [self sheetCard];
    r13 = [(id)r12 layer];
    r14 = [(id)r13 setCornerRadius:24];
    r15 = [self sheetCard];
    r16 = [(id)r15 layer];
    r17 = [(id)r16 setCornerCurve:(*kCACornerCurveContinuous)];
    r18 = [self sheetCard];
    r19 = [(id)r18 setClipsToBounds:1];
    r20 = [self sheetCard];
    r21 = [(id)r20 layer];
    r22 = [(id)r21 setBorderWidth:0.6];
    r23 = [UIColor colorWithWhite:1 alpha:v3];
    r24 = [(id)r23 CGColor];
    r25 = [self sheetCard];
    r26 = [(id)r25 layer];
    r27 = [(id)r26 setBorderColor:r24];
    r28 = [self view];
    r29 = [self sheetCard];
    r30 = [(id)r28 addSubview:r29];
    r31 = [self sheetCard];
    r32 = [(id)r31 contentView];
    r33 = [[UILabel alloc] initWithFrame:CGRectMake(16, 12, 180, 22)];
    r34 = [(id)r33 setText:@"我的主页实时装扮"];
    r35 = [UIFont systemFontOfSize:@"我的主页实时装扮" weight:v3];
    r36 = [(id)r33 setFont:r35];
    r37 = [DAITheme primaryText];
    r38 = [(id)r33 setTextColor:r37];
    r39 = [(id)r32 addSubview:r33];
    r40 = [[UILabel alloc] initWithFrame:CGRectMake(16, 33, 210, 15)];
    r41 = [self setSubLabel:r40];
    r42 = [UIFont systemFontOfSize:r40 weight:v3];
    r43 = [self subLabel];
    r44 = [(id)r43 setFont:r42];
    r45 = [DAITheme secondaryText];
    r46 = [self subLabel];
    r47 = [(id)r46 setTextColor:r45];
    r48 = [self subLabel];
    r49 = [(id)r32 addSubview:r48];
    r50 = [UIButton buttonWithType:1];
    r51 = [(id)r50 setTag:0x2329];
    r52 = [(id)r50 setTitle:@"收起" forState:0];
    r53 = [DAITheme primaryText];
    r54 = [(id)r50 setTitleColor:r53 forState:0];
    r55 = [UIFont systemFontOfSize:r53 weight:0];
    r56 = [(id)r50 titleLabel];
    r57 = [(id)r56 setFont:r55];
    r58 = [UIColor colorWithWhite:r55 alpha:0];
    r59 = [(id)r50 setBackgroundColor:r58];
    r60 = [(id)r50 layer];
    r61 = [(id)r60 setCornerRadius:13];
    r62 = [(id)r50 addTarget:self action:@selector(handleFold) forControlEvents:64];
    r63 = [(id)r32 addSubview:r50];
    r64 = [UIButton buttonWithType:1];
    r65 = [(id)r64 setTag:0x232a];
    r66 = [(id)r64 setTitle:@"完成" forState:0];
    r67 = [UIColor whiteColor];
    r68 = [(id)r64 setTitleColor:r67 forState:0];
    r69 = [UIFont systemFontOfSize:r67 weight:0];
    r70 = [(id)r64 titleLabel];
    r71 = [(id)r70 setFont:r69];
    r72 = [UIColor colorWithRed:r69 green:0 blue:64 alpha:v5];
    r73 = [(id)r64 setBackgroundColor:r72];
    r74 = [(id)r64 layer];
    r75 = [(id)r74 setCornerRadius:13];
    r76 = [(id)r64 addTarget:self action:@selector(handleDone) forControlEvents:64];
    r77 = [(id)r32 addSubview:r64];
    r78 = [[UIScrollView alloc] init];
    r79 = [self setModeScroll:r78];
    r80 = [self modeScroll];
    r81 = [(id)r80 setShowsHorizontalScrollIndicator:0];
    r82 = [self modeScroll];
    r83 = [(id)r82 setAlwaysBounceHorizontal:1];
    r84 = [self modeScroll];
    r85 = [(id)r32 addSubview:r84];

label_0x1187e4: ;
    r86 = [self modeOptions];
    r87 = [(id)r86 count];
    if (0 >= r87) goto label_0x118964;
    r88 = [self modeOptions];
    r89 = [(id)r88 objectAtIndexedSubscript:0];
    r90 = [UIButton buttonWithType:1];
    r91 = [(id)r90 setTag:0];
    r92 = [(id)r90 setTitle:r89 forState:0];
    r93 = [UIFont systemFontOfSize:r89 weight:0];
    r94 = [(id)r90 titleLabel];
    r95 = [(id)r94 setFont:r93];
    r96 = [(id)r90 layer];
    r97 = [(id)r96 setCornerRadius:15];
    r98 = [(id)r90 setContentEdgeInsets:r93];
    r99 = [(id)r90 titleLabel];
    r100 = [(id)r99 font];
    r101 = [NSDictionary dictionaryWithObjects:&local_0x40 forKeys:&local_0x38 count:1];
    r102 = [(id)r89 sizeWithAttributes:r101];
    r103 = [(id)r90 setFrame:CGRectMake(0.0, 2, 0.0, 32)];
    r104 = [(id)r90 addTarget:self action:@selector(handleSelectMode:) forControlEvents:64];
    r105 = [self modeScroll];
    r106 = [(id)r105 addSubview:r90];
    r107 = [self modeButtons];
    r108 = [(id)r107 addObject:r90];
    goto label_0x1187e4;

label_0x118964: ;
    r109 = [self modeScroll];
    r110 = [(id)r109 setContentSize:v2];
    r111 = [[UISegmentedControl alloc] initWithItems:@[@"自定义共享壁纸", @"封面全屏延展流光"]];
    r112 = [self setBgSeg:r111];
    r113 = [self bgSeg];
    r114 = [(id)r113 addTarget:self action:@selector(handleBgChanged:) forControlEvents:0x1000];
    r115 = [self bgSeg];
    r116 = [(id)r32 addSubview:r115];
    r117 = [@[@"界面净化", @"数据流光", @"网格玻璃", @"网格流光"] count];
    r118 = [UIButton buttonWithType:1];
    if (0 >= r117) goto label_0x118acc;
    r119 = [(id)r118 setTag:(0 + 0x1f4)];
    r120 = [@[@"界面净化", @"数据流光", @"网格玻璃", @"网格流光"] objectAtIndexedSubscript:0];
    r121 = [(id)r118 setTitle:r120 forState:0];
    r122 = [UIFont systemFontOfSize:r120 weight:0];
    r123 = [(id)r118 titleLabel];
    r124 = [(id)r123 setFont:r122];
    r125 = [(id)r118 layer];
    r126 = [(id)r125 setCornerRadius:14];
    r127 = [(id)r118 addTarget:self action:@selector(handleToggleChip:) forControlEvents:64];
    r128 = [(id)r32 addSubview:r118];
    r129 = [self toggleButtons];
    r130 = [(id)r129 addObject:r118];
    goto label_0x118a00;
    r131 = [self setMiniPillBtn:r118];
    r132 = [self miniPillBtn];
    r133 = [(id)r132 setTitle:@"展开主页装扮" forState:0];
    r134 = [self miniPillBtn];
    r135 = [UIColor whiteColor];
    r136 = [(id)r134 setTitleColor:r135 forState:0];
    r137 = [UIFont systemFontOfSize:r135 weight:0];
    r138 = [self miniPillBtn];
    r139 = [(id)r138 titleLabel];
    r140 = [(id)r139 setFont:r137];
    r141 = [UIColor colorWithRed:r137 green:0 blue:64 alpha:v5];
    r142 = [self miniPillBtn];
    r143 = [(id)r142 setBackgroundColor:r141];
    r144 = [self miniPillBtn];
    r145 = [(id)r144 layer];
    r146 = [(id)r145 setCornerRadius:18];
    r147 = [self miniPillBtn];
    r148 = [(id)r147 layer];
    r149 = [(id)r148 setBorderWidth:0.8];
    r150 = [UIColor colorWithWhite:r141 alpha:0];
    r151 = [(id)r150 CGColor];
    r152 = [self miniPillBtn];
    r153 = [(id)r152 layer];
    r154 = [(id)r153 setBorderColor:r151];
    r155 = [self miniPillBtn];
    r156 = [(id)r155 setHidden:1];
    r157 = [self miniPillBtn];
    r158 = [(id)r157 addTarget:self action:@selector(handleExpand) forControlEvents:64];
    r159 = [self view];
    r160 = [self miniPillBtn];
    r161 = [(id)r159 addSubview:r160];
    r162 = [self syncControlVisuals];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x118d10;
    return;

label_0x118d10: ;

label_0x118a00: ;
label_0x118acc: ;
    return;
}

// [0x118d14..0x118fb4]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = [self view];
    r5 = [(id)r4 bounds];
    r6 = [self view];
    r7 = [(id)r6 safeAreaInsets];
    r8 = [self sheetCard];
    r9 = [(id)r8 setFrame:CGRectMake(((d10 - d0) + -196), -8, 0.5, 196)];
    r10 = [self sheetCard];
    r11 = [(id)r10 contentView];
    r12 = [(id)r11 viewWithTag:0x232a];
    r13 = [(id)r12 setFrame:CGRectMake(-66, 14, 52, 28)];
    r14 = [(id)r11 viewWithTag:0x2329];
    r15 = [(id)r14 setFrame:CGRectMake(-124, 14, 50, 28)];
    r16 = [self modeScroll];
    r17 = [(id)r16 setFrame:CGRectMake(0.0, 54, 50, 38)];
    r18 = [self bgSeg];
    r19 = [(id)r18 setFrame:CGRectMake(14, 102, 50, 32)];

label_0x118f04: ;
    r20 = [self toggleButtons];
    r21 = [(id)r20 count];
    if (0 >= r21) goto label_0x118f6c;
    r22 = [self toggleButtons];
    r23 = [(id)r22 objectAtIndexedSubscript:0];
    r24 = [(id)r23 setFrame:CGRectMake(d0, d1, d2, 34)];
    goto label_0x118f04;

label_0x118f6c: ;
    r25 = [self miniPillBtn];
    r26 = [(id)r25 setFrame:CGRectMake(-44, d1, 118, 36)];
    return;
}

// [0x118fb4..0x119318]
- (void)syncControlVisuals {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x2c, local_0x30, local_0x70;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 profileMode];
    if (((r2 >> 63) & 1)) goto label_0x119034;
    r3 = [self modeOptions];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x119040;
    r5 = [self modeOptions];
    r6 = [(id)r5 objectAtIndexedSubscript:r2];
    goto label_0x119048;

label_0x119034: ;
    goto label_0x11904c;

label_0x119040: ;
    r7 = [NSString stringWithFormat:@"可上下滑动上方真实主页 · %@"];
    r8 = [self subLabel];
    r9 = [(id)r8 setText:r7];
    r10 = [self modeButtons];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r11) goto label_0x119194;

label_0x1190cc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x1190dc;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);
    r13 = [(*v8)[0] tag];
    if (r13 != r2) goto label_0x11911c;
    r14 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x119138;

label_0x11911c: ;
    r15 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r16 = [(*v8)[0] setBackgroundColor:r15];
    if (r13 != r2) goto label_0x11915c;
    r17 = [UIColor whiteColor];
    goto label_0x119170;
    r18 = [DAITheme primaryText];
    r19 = [(*v8)[0] setTitleColor:r18 forState:0];
    if ((0 + 1) < r11) goto label_0x1190d0;
    r20 = [(id)r10 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r20) goto label_0x1190cc;
    r21 = [(id)r1 profileBackgroundMode];
    r22 = [self bgSeg];
    r23 = [(id)r22 setSelectedSegmentIndex:(r21 == 1)];
    r24 = [(id)r1 profilePurifyEnabled];
    r25 = [(id)r1 profileStatsGlowEnabled];
    r26 = [(id)r1 profileGridGlassEnabled];
    r27 = [(id)r1 profileGridGlowEnabled];

label_0x119218: ;
    r28 = [self toggleButtons];
    r29 = [(id)r28 count];
    if (0 >= r29) goto label_0x1192fc;
    r30 = [self toggleButtons];
    r31 = [(id)r30 objectAtIndexedSubscript:0];
    if (&local_0x2c[0] != 1) goto label_0x119290;
    r32 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    goto label_0x1192ac;

label_0x119290: ;
    r33 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x1192ac: ;
    r34 = [(id)r31 setBackgroundColor:v2];
    if (!(&local_0x2c[0] & 1)) goto label_0x1192d0;
    r35 = [UIColor whiteColor];
    goto label_0x1192e4;
    r36 = [DAITheme primaryText];
    r37 = [(id)r31 setTitleColor:r36 forState:0];
    goto label_0x119218;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x119314;
    return;

label_0x119314: ;

label_0x119048: ;
label_0x11904c: ;
label_0x1190d0: ;
label_0x1190dc: ;
label_0x119138: ;
label_0x11915c: ;
label_0x119170: ;
label_0x119194: ;
label_0x1192d0: ;
label_0x1192e4: ;
label_0x1192fc: ;
    return;
}

// [0x119318..0x119380] // Keys: DYInsDYskinProfileMode
- (void)handleSelectMode:(id)handleSelectMode {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [handleSelectMode tag];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 setInteger:r1 forKey:@"DYInsDYskinProfileMode"];
    r4 = [(id)r2 synchronize];
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 setProfileMode:r1];
    r7 = [self syncControlVisuals];
    return;
}

// [0x119380..0x1193e8] // Keys: DYInsDYskinProfileBgMode
- (void)handleBgChanged:(id)handleBgChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [handleBgChanged selectedSegmentIndex];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 setInteger:r1 forKey:@"DYInsDYskinProfileBgMode"];
    r4 = [(id)r2 synchronize];
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 setProfileBackgroundMode:r1];
    r7 = [self syncControlVisuals];
    return;
}

// [0x1193e8..0x119514] // Keys: DYInsDYskinProfileStatsGlow
- (void)handleToggleChip:(id)handleToggleChip {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = [TKKSConfig shared];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [handleToggleChip tag];
    if ((r3 - 0x1f4) hi 3) goto label_0x1194fc;
    ((0x119464 + (0x5c2232[(r3 - 0x1f4)] << 2)))(handleToggleChip, _cmd, handleToggleChip);
    return;
    r4 = [(id)r1 profilePurifyEnabled];
    r5 = [(id)r1 setProfilePurifyEnabled:handleToggleChip];
    r6 = [(id)r1 profilePurifyEnabled];
    goto label_0x1194f8;
    r7 = [(id)r1 profileGridGlassEnabled];
    r8 = [(id)r1 setProfileGridGlassEnabled:r6];
    r9 = [(id)r1 profileGridGlassEnabled];
    goto label_0x1194f8;
    r10 = [(id)r1 profileGridGlowEnabled];
    r11 = [(id)r1 setProfileGridGlowEnabled:r9];
    r12 = [(id)r1 profileGridGlowEnabled];
    goto label_0x1194f8;
    r13 = [(id)r1 profileStatsGlowEnabled];
    r14 = [(id)r1 setProfileStatsGlowEnabled:r12];
    r15 = [(id)r1 profileStatsGlowEnabled];
    r16 = [(id)r2 setBool:r15 forKey:@"DYInsDYskinProfileStatsGlow"];
    r17 = [(id)r2 synchronize];
    r18 = [self syncControlVisuals];
    return;

label_0x1194f8: ;
label_0x1194fc: ;
    return;
}

// [0x119514..0x119560]
- (void)handleFold {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self setCollapsed:1];
    r2 = [self sheetCard];
    r3 = [(id)r2 setHidden:1];
    r4 = [self miniPillBtn];
    r5 = [(id)r4 setHidden:0];
    return;
}

// [0x119560..0x1195ac]
- (void)handleExpand {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self setCollapsed:0];
    r2 = [self miniPillBtn];
    r3 = [(id)r2 setHidden:1];
    r4 = [self sheetCard];
    r5 = [(id)r4 setHidden:0];
    return;
}

// [0x1195ac..0x1195b0]
- (void)handleDone {
    return;
}

// [0x1195b0..0x1195bc]
- (id)modeOptions {
    return self->_modeOptions;
}

// [0x1195bc..0x1195c8]
- (void)setModeOptions:(id)modeOptions {
    self->_modeOptions = modeOptions;
    return;
}

// [0x1195c8..0x1195d4]
- (id)sheetCard {
    return self->_sheetCard;
}

// [0x1195d4..0x119600]
- (void)setSheetCard:(id)sheetCard {
    self->_sheetCard = sheetCard;
    return;
}

// [0x119600..0x11960c]
- (id)miniPillBtn {
    return self->_miniPillBtn;
}

// [0x11960c..0x119638]
- (void)setMiniPillBtn:(id)miniPillBtn {
    self->_miniPillBtn = miniPillBtn;
    return;
}

// [0x119638..0x119644]
- (id)subLabel {
    return self->_subLabel;
}

// [0x119644..0x119670]
- (void)setSubLabel:(id)subLabel {
    self->_subLabel = subLabel;
    return;
}

// [0x119670..0x11967c]
- (id)modeScroll {
    return self->_modeScroll;
}

// [0x11967c..0x1196a8]
- (void)setModeScroll:(id)modeScroll {
    self->_modeScroll = modeScroll;
    return;
}

// [0x1196a8..0x1196b4]
- (id)modeButtons {
    return self->_modeButtons;
}

// [0x1196b4..0x1196e0]
- (void)setModeButtons:(id)modeButtons {
    self->_modeButtons = modeButtons;
    return;
}

// [0x1196e0..0x1196ec]
- (id)bgSeg {
    return self->_bgSeg;
}

// [0x1196ec..0x119718]
- (void)setBgSeg:(id)bgSeg {
    self->_bgSeg = bgSeg;
    return;
}

// [0x119718..0x119724]
- (id)toggleButtons {
    return self->_toggleButtons;
}

// [0x119724..0x119750]
- (void)setToggleButtons:(id)toggleButtons {
    self->_toggleButtons = toggleButtons;
    return;
}

// [0x119750..0x11975c]
- (BOOL)collapsed {
    return self->_collapsed;
}

// [0x11975c..0x119768]
- (void)setCollapsed:(BOOL)collapsed {
    self->_collapsed = collapsed;
    return;
}

// [0x119768..0x1197ac]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
