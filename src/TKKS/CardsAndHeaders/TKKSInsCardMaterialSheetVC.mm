// ============================================================================
//  TKKSInsCardMaterialSheetVC.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSInsCardMaterialSheetVC : UIViewController
//  Layout    : Binary Class @ 0x881c40 | Instance Size: 152 bytes
//  Members   : 18 ivars, 1 properties, 13 methods, 5 helper/hook funcs
//  Class Refs: NSMutableArray, NSString, TKKSInsRulerSlider, UIButton, UIColor, UIFont, UIImage, UIImageSymbolConfiguration (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x137258..0x137278]
DYVal hook_or_fn_0x137258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20]->_knob setTransform:&local_0x0];
    return r1;
}

// [0x137278..0x1372ac]
DYVal hook_or_fn_0x137278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20]->_knob setTransform:&local_0x0];
    return r2;
}

// [0x138420..0x138468]
DYVal hook_or_fn_0x138420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20]->_dimView setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20]->_sheet setTransform:&local_0x0];
    return r3;
}

// [0x138468..0x13846c]
DYVal hook_or_fn_0x138468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] dismissViewControllerAnimated:0 completion:0];
}

// [0x13846c..0x138724]
DYVal hook_or_fn_0x13846c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v2;
    double d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [arg0[0x20]->_sheet setBounds:arg2];
    r2 = [arg0[0x20]->_sheet setCenter:arg2];
    r3 = [arg0[0x20]->_grabber setFrame:CGRectMake(((arg0[0x28] + -36) * 0.5), arg0[0x40], 36, 4)];
    r4 = [arg0[0x20]->_titleLbl setFrame:CGRectMake(((arg0[0x28] + -36) * 0.5), arg0[0x40], arg0[0x58], 22)];

label_0x138514: ;
    r5 = [arg0[0x20]->_modeButtons count];
    if (0 >= r5) goto label_0x1385a4;
    r6 = [arg0[0x20]->_modeButtons objectAtIndexedSubscript:0];
    r7 = [(id)r6 setFrame:CGRectMake(arg0[0x48], d1, d2, d3)];
    r8 = [(id)r6 viewWithTag:99];
    r9 = [(id)r8 setFrame:CGRectMake((arg0[0x58] + d9), ((arg0[0x68] + d10) * d8), 16, 16)];
    goto label_0x138514;

label_0x1385a4: ;
    r10 = [arg0[0x20]->_frostBox setAlpha:0.0];
    r11 = [arg0[0x20]->_frostBox setHidden:v2];
    r12 = [arg0[0x20]->_frostBox setFrame:CGRectMake(arg0[0x48], 1, arg0[0x58], d3)];
    if (!(arg0[0x90] & 1)) goto label_0x1386ec;
    r13 = [arg0[0x20]->_toneTitleLbl setFrame:CGRectMake(14, 14, 80, 24)];
    r14 = [arg0[0x20]->_toneSeg setFrame:CGRectMake(((arg0[0x58] + -14) + -156), 12, 156, 28)];
    r15 = [arg0[0x20]->_blurTitleLbl setFrame:CGRectMake(14, 12, 96, 22)];
    r16 = [arg0[0x20]->_blurResetBtn setFrame:CGRectMake(((arg0[0x58] + -14) + -44), -44, 44, 22)];
    r17 = [arg0[0x20]->_blurResetBtn frame];
    r18 = DY_SDK_CALL(CGRectGetMinX, r17);
    r19 = [arg0[0x20]->_blurValLbl setFrame:CGRectMake((((arg0[0x58] + -14) + -44) + -56), -56, 44, 22)];
    r20 = [arg0[0x20]->_ruler setFrame:CGRectMake(8, 78, (arg0[0x58] + -16), 22)];

label_0x1386ec: ;
    return [arg0[0x20]->_doneBtn setFrame:CGRectMake(arg0[0x48], arg0[0x88], arg0[0x58], 46)];
}

#pragma mark - @implementation TKKSInsCardMaterialSheetVC

@implementation TKKSInsCardMaterialSheetVC

// [0x1372ac..0x137aa0]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122;
    DYVal local_0x38, local_0x60;
    DYVal v3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self targetCard];
    r6 = [(id)r5 savedCardMaterialMode];
    self->_mode = r6;
    r7 = [self targetCard];
    r8 = [(id)r7 savedCardFrostTone];
    self->_tone = r8;
    r9 = [self targetCard];
    r10 = [(id)r9 savedCardFrostBlurPct];
    self->_blurPct = r10;
    r11 = [self view];
    r12 = [(id)r11 bounds];
    r13 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    self->_dimView = r13;
    r14 = [self->_dimView setAutoresizingMask:18];
    r15 = [UIColor colorWithWhite:18 alpha:v3];
    r16 = [self->_dimView setBackgroundColor:r15];
    r17 = [self->_dimView setAlpha:0.0];
    r18 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismissSheet)];
    r19 = [self->_dimView addGestureRecognizer:r18];
    r20 = [self view];
    r21 = [(id)r20 addSubview:self->_dimView];
    r22 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.32, d2, d3)];
    self->_sheet = r22;
    r23 = [self->_sheet layer];
    r24 = [(id)r23 setCornerRadius:24];
    r25 = [self->_sheet layer];
    r26 = [(id)r25 setCornerCurve:(*kCACornerCurveContinuous)];
    r27 = [self->_sheet layer];
    r28 = [(id)r27 setMaskedCorners:3];
    r29 = [self->_sheet setClipsToBounds:1];
    r30 = [self view];
    r31 = [(id)r30 addSubview:self->_sheet];
    r32 = [UIView new];
    self->_grabber = r32;
    r33 = [self->_grabber layer];
    r34 = [(id)r33 setCornerRadius:2];
    r35 = [self->_sheet addSubview:self->_grabber];
    r36 = [UILabel new];
    self->_titleLbl = r36;
    r37 = [self->_titleLbl setText:@"卡片容器材质"];
    r38 = [UIFont systemFontOfSize:@"卡片容器材质" weight:@selector(dismissSheet)];
    r39 = [self->_titleLbl setFont:r38];
    r40 = [self->_titleLbl setTextAlignment:1];
    r41 = [self->_sheet addSubview:self->_titleLbl];
    r42 = [@[@"跟随全局", @"磨砂", @"标准液态", @"清透液态", @"无容器"] count];
    r43 = [NSMutableArray arrayWithCapacity:r42];
    self->_modeButtons = r43;
    r44 = [@[@"跟随全局", @"磨砂", @"标准液态", @"清透液态", @"无容器"] count];
    if (0 >= r44) goto label_0x1376fc;
    r45 = [UIButton buttonWithType:0];
    r46 = [(id)r45 setTag:0];
    r47 = [(id)r45 layer];
    r48 = [(id)r47 setCornerRadius:13];
    r49 = [(id)r45 layer];
    r50 = [(id)r49 setCornerCurve:(*kCACornerCurveContinuous)];
    r51 = [(id)r45 setContentHorizontalAlignment:1];
    r52 = [(id)r45 setContentEdgeInsets:1];
    r53 = [UIFont systemFontOfSize:1 weight:@selector(dismissSheet)];
    r54 = [(id)r45 titleLabel];
    r55 = [(id)r54 setFont:r53];
    r56 = [@[@"跟随全局", @"磨砂", @"标准液态", @"清透液态", @"无容器"] objectAtIndexedSubscript:0];
    r57 = [(id)r45 setTitle:r56 forState:0];
    r58 = [(id)r45 addTarget:self action:@selector(handleModeBtnTap:) forControlEvents:64];
    r59 = [UIImageSymbolConfiguration configurationWithPointSize:@selector(iconOnlyMode) weight:@selector(handleModeBtnTap:)];
    r60 = [UIImage systemImageNamed:@"checkmark" withConfiguration:r59];
    r61 = [[UIImageView alloc] initWithImage:r60];
    r62 = [(id)r61 setTag:99];
    r63 = [(id)r61 setContentMode:1];
    r64 = [(id)r45 addSubview:r61];
    r65 = [self->_sheet addSubview:r45];
    r66 = [self->_modeButtons addObject:r45];
    goto label_0x13758c;
    r67 = [UIView new];
    self->_frostBox = r67;
    r68 = [self->_frostBox layer];
    r69 = [(id)r68 setCornerRadius:14];
    r70 = [self->_frostBox layer];
    r71 = [(id)r70 setCornerCurve:(*kCACornerCurveContinuous)];
    r72 = [self->_frostBox setClipsToBounds:1];
    r73 = [self->_sheet addSubview:self->_frostBox];
    r74 = [UILabel new];
    self->_toneTitleLbl = r74;
    r75 = [self->_toneTitleLbl setText:@"磨砂风格"];
    r76 = [UIFont systemFontOfSize:@"磨砂风格" weight:r59];
    r77 = [self->_toneTitleLbl setFont:r76];
    r78 = [self->_frostBox addSubview:self->_toneTitleLbl];
    r79 = [[UISegmentedControl alloc] initWithItems:@[@"跟随", @"浅色", @"深色"]];
    self->_toneSeg = r79;
    r80 = [self->_toneSeg setSelectedSegmentIndex:((self->_tone < 3) ? self->_tone : 0)];
    r81 = [self->_toneSeg addTarget:self action:@selector(handleToneChanged:) forControlEvents:0x1000];
    r82 = [self->_frostBox addSubview:self->_toneSeg];
    r83 = [UILabel new];
    self->_blurTitleLbl = r83;
    r84 = [self->_blurTitleLbl setText:@"磨砂模糊度"];
    r85 = [UIFont systemFontOfSize:@"磨砂模糊度" weight:@selector(handleToneChanged:)];
    r86 = [self->_blurTitleLbl setFont:r85];
    r87 = [self->_frostBox addSubview:self->_blurTitleLbl];
    r88 = [UILabel new];
    self->_blurValLbl = r88;
    r89 = [UIFont monospacedDigitSystemFontOfSize:self->_blurTitleLbl weight:@selector(handleToneChanged:)];
    r90 = [self->_blurValLbl setFont:r89];
    r91 = [self->_blurValLbl setTextAlignment:2];
    r92 = [NSString stringWithFormat:@"%ld%%"];
    r93 = [self->_blurValLbl setText:r92];
    r94 = [self->_frostBox addSubview:self->_blurValLbl];
    r95 = [UIButton buttonWithType:1];
    self->_blurResetBtn = r95;
    r96 = [self->_blurResetBtn setTitle:@"重置" forState:0];
    r97 = [UIFont systemFontOfSize:@"重置" weight:0];
    r98 = [self->_blurResetBtn titleLabel];
    r99 = [(id)r98 setFont:r97];
    r100 = [self->_blurResetBtn layer];
    r101 = [(id)r100 setCornerRadius:9];
    r102 = [self->_blurResetBtn addTarget:self action:@selector(handleBlurReset) forControlEvents:64];
    r103 = [self->_frostBox addSubview:self->_blurResetBtn];
    r104 = [[TKKSInsRulerSlider alloc] initWithFrame:CGRectMake(9, 14, 0.0, 14)];
    self->_ruler = r104;
    r105 = [self->_ruler setMinVal:10];
    r106 = [self->_ruler setMaxVal:100];
    r107 = [self->_ruler setValue:self->_blurPct];
    *&local_0x60 = /* weak */ self;
    r108 = [self->_ruler setOnValueChanged:&local_0x38];
    r109 = [self->_frostBox addSubview:self->_ruler];
    r110 = [UIButton buttonWithType:0];
    self->_doneBtn = r110;
    r111 = [self->_doneBtn setTitle:@"完成" forState:0];
    r112 = [UIFont systemFontOfSize:@"完成" weight:0];
    r113 = [self->_doneBtn titleLabel];
    r114 = [(id)r113 setFont:r112];
    r115 = [self->_doneBtn layer];
    r116 = [(id)r115 setCornerRadius:13];
    r117 = [self->_doneBtn layer];
    r118 = [(id)r117 setCornerCurve:(*kCACornerCurveContinuous)];
    r119 = [self->_doneBtn addTarget:self action:@selector(dismissSheet) forControlEvents:64];
    r120 = [self->_sheet addSubview:self->_doneBtn];
    r121 = [self applyThemeAndSelection];
    return;
    goto label_0x137a94;
    r122 = __Unwind_Resume(&local_0x60, &local_0x60, self->_doneBtn, @selector(dismissSheet));

label_0x13758c: ;
label_0x1376fc: ;
label_0x137a94: ;
    return;
}

// [0x137aa0..0x137b54]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = [super viewDidAppear:viewDidAppear];
    if ((self->_isDismissing & 1)) goto label_0x137b48;
    r2 = [self layoutSheetAnimated:0];
    r3 = [self->_sheet bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, @selector(viewDidAppear:), 0);
    r5 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r4, @selector(viewDidAppear:), 0);
    r6 = [self->_sheet setTransform:&local_0x30];
    r7 = [UIView animateWithDuration:0x20000 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x137b48: ;
    return;
}

// [0x137b54..0x137b9c]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3;
    r1 = [super viewDidLayoutSubviews];
    if ((self->_isDismissing & 1)) goto label_0x137b94;
    r2 = [self applyThemeAndSelection];
    r3 = [self layoutSheetAnimated:0];

label_0x137b94: ;
    return;
}

// [0x137b9c..0x137bcc]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2;
    r1 = [super traitCollectionDidChange:traitCollectionDidChange];
    r2 = [self applyThemeAndSelection];
    return;
}

// [0x137bcc..0x137fc0]
- (void)applyThemeAndSelection {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8, v9;
    r1 = [self traitCollection];
    r2 = [(id)r1 userInterfaceStyle];
    if (r2 != 2) goto label_0x137ce0;
    r3 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r4 = [UIColor colorWithWhite:v2 alpha:v3];
    r5 = [UIColor whiteColor];
    r6 = [UIColor whiteColor];
    r7 = [UIColor colorWithWhite:v2 alpha:v3];
    r8 = [UIColor colorWithWhite:v2 alpha:v3];
    r9 = [self->_sheet setBackgroundColor:r3];
    goto label_0x137d9c;

label_0x137ce0: ;
    r10 = [(id)v0 whiteColor];
    r11 = [UIColor colorWithWhite:v2 alpha:v3];
    r12 = [UIColor colorWithWhite:v2 alpha:v3];
    r13 = [UIColor colorWithWhite:v2 alpha:v3];
    r14 = [UIColor whiteColor];
    r15 = [UIColor colorWithWhite:v2 alpha:v3];
    r16 = [self->_sheet setBackgroundColor:r10];

label_0x137d9c: ;
    r17 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r18 = [self->_grabber setBackgroundColor:r17];
    r19 = [self->_titleLbl setTextColor:r13];
    r20 = [self->_modeButtons countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r20) goto label_0x137ecc;

label_0x137e04: ;
    if ((*v8) == (*0)) goto label_0x137e14;
    r21 = DY_SDK_CALL(objc_enumerationMutation, self->_modeButtons);

label_0x137e14: ;
    r22 = [v8[0] tag];
    r23 = [v8[0] setBackgroundColor:((r22 != self->_mode) ? self->_mode : v9)];
    r24 = [v8[0] setTitleColor:((r22 != self->_mode) ? r13 : r14) forState:0];
    r25 = [UIFont systemFontOfSize:((r22 != self->_mode) ? r13 : r14) weight:0];
    r26 = [v8[0] titleLabel];
    r27 = [(id)r26 setFont:r25];
    r28 = [v8[0] viewWithTag:99];
    r29 = [(id)r28 setHidden:(r22 != self->_mode)];
    r30 = [(id)r28 setTintColor:r14];
    if ((0 + 1) < r20) goto label_0x137e08;
    r31 = [self->_modeButtons countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r31) goto label_0x137e04;
    r32 = [self->_frostBox setBackgroundColor:r11];
    r33 = [self->_toneTitleLbl setTextColor:r13];
    r34 = [self->_blurTitleLbl setTextColor:r13];
    r35 = [self->_blurValLbl setTextColor:r13];
    if (r2 != 2) goto label_0x137f2c;
    goto label_0x137f38;

label_0x137f2c: ;

label_0x137f38: ;
    r36 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r37 = [self->_blurResetBtn setBackgroundColor:r36];
    r38 = [self->_blurResetBtn setTitleColor:r15 forState:0];
    r39 = [self->_doneBtn setBackgroundColor:r12];
    r40 = [self->_doneBtn setTitleColor:r14 forState:0];
    r41 = [self->_ruler setNeedsLayout];
    if ((*stack_chk_guard) != 0) goto label_0x137fbc;
    return;

label_0x137fbc: ;

label_0x137e08: ;
label_0x137ecc: ;
    return;
}

// [0x137fc0..0x1381c8]
- (void)layoutSheetAnimated:(BOOL)layoutSheetAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    double d8 = 0.0;
    r1 = [self view];
    r2 = [(id)r1 bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, layoutSheetAnimated);
    r4 = [self view];
    r5 = [(id)r4 bounds];
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, layoutSheetAnimated);
    if (d8 > 100) goto label_0x1381b4;
    r7 = [self view];
    r8 = [(id)r7 safeAreaInsets];
    r9 = [self->_modeButtons count];
    r10 = [self->_modeButtons count];
    if (!layoutSheetAnimated) goto label_0x1381ac;
    if (self->_mode != 1) goto label_0x13817c;
    r11 = [self->_frostBox setHidden:0];
    r12 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x1381b0;
    (&local_0x8[0x10])(&local_0x8, _cmd, 2, &local_0x8);
    return;

label_0x1381b4: ;
    return;

label_0x13817c: ;
label_0x1381ac: ;
label_0x1381b0: ;
    return;
}

// [0x1381c8..0x13822c]
- (void)handleModeBtnTap:(id)handleModeBtnTap {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [handleModeBtnTap tag];
    self->_mode = r1;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];
    r4 = [self targetCard];
    r5 = [(id)r4 saveCardMaterialMode:self->_mode];
    r6 = [self applyThemeAndSelection];
    [self layoutSheetAnimated:1];
    return;
}

// [0x13822c..0x138278]
- (void)handleToneChanged:(id)handleToneChanged {
    DYVal r1, r2, r3;
    DYVal v8;
    r1 = [handleToneChanged selectedSegmentIndex];
    self->_tone = ((v8 < 2) ? v8 : 2);
    r2 = [self targetCard];
    r3 = [(id)r2 saveCardFrostTone:self->_tone];
    return;
}

// [0x138278..0x138304]
- (void)handleBlurReset {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    self->_blurPct = 78;
    r1 = [self->_ruler setValue:78];
    r2 = [self->_ruler setNeedsLayout];
    r3 = [self->_blurValLbl setText:@"78%"];
    r4 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r5 = [(id)r4 impactOccurred];
    r6 = [self targetCard];
    r7 = [(id)r6 saveCardFrostBlurPct:78];
    return;
}

// [0x138304..0x13839c]
- (void)dismissSheet {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6;
    if ((self->_isDismissing & 1)) goto label_0x138398;
    self->_isDismissing = 1;
    r1 = [self->_dimView setUserInteractionEnabled:0];
    r2 = [self->_sheet setUserInteractionEnabled:0];
    r3 = [self->_sheet bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, 0);
    r5 = [UIView animateWithDuration:0x10004 delay:&local_0x30 options:&local_0x8 animations:v5 completion:v6];

label_0x138398: ;
    return;
}

// [0x13839c..0x1383b8]
- (id)targetCard {
    return self->_targetCard;
}

// [0x1383b8..0x1383c8]
- (void)setTargetCard:(id)targetCard {
    self->_targetCard = targetCard;
    return;
}

// [0x1383c8..0x138420]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
