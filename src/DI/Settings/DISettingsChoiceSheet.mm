// ============================================================================
//  DISettingsChoiceSheet.mm
//  Subsystem : DI / Settings
//  Hierarchy : DISettingsChoiceSheet : UIViewController
//  Layout    : Binary Class @ 0x8893a0 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 21 methods, 4 helper/hook funcs
//  Class Refs: UIApplication, UIButton, UIColor, UIFont, UIImage, UIImageSymbolConfiguration, UIImageView, UILabel (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4b16a4..0x4b16bc]
DYVal hook_or_fn_0x4b16a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x4b16b8;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x28], arg0[0x20][0x10], arg3);

label_0x4b16b8: ;
    return v0;
}

// [0x4b16bc..0x4b1714]
DYVal hook_or_fn_0x4b16bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] panelHeight];
    r4 = [arg0[0x20] panelView];
    r5 = [(id)r4 setFrame:CGRectMake(0.0, d1, d2, d3)];
    return r4;
}

// [0x4b1714..0x4b1724]
DYVal hook_or_fn_0x4b1714(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 dismissViewControllerAnimated:0 completion:arg3];
}

// [0x4b1724..0x4b177c]
DYVal hook_or_fn_0x4b1724(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] panelHeight];
    r4 = [arg0[0x20] panelHeight];
    r5 = [arg0[0x20] panelView];
    r6 = [(id)r5 setFrame:CGRectMake(0.0, d1, d2, d3)];
    return r5;
}

#pragma mark - @implementation DISettingsChoiceSheet

@implementation DISettingsChoiceSheet

// [0x4b08f4..0x4b098c]
- (id)initWithTitle:(id)title options:(id)options selectedIndex:(NSInteger)selectedIndex onPick:(id /* block */)onPick {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [super initWithNibName:0 bundle:0];
    if (!r1) goto label_0x4b0974;
    r2 = title.copy;
    r1->_sheetTitle = r2;
    r3 = options.copy;
    r1->_options = r3;
    r1->_selectedIndex = selectedIndex;
    r4 = onPick.copy;
    r1->_onPick = r4;
    r5 = [(id)r1 setModalPresentationStyle:5];
    r6 = [(id)r1 setModalTransitionStyle:2];
    return r1;

label_0x4b0974: ;
    return (id)DYVal();
}

// [0x4b098c..0x4b13bc]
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
    DYVal r145, r146, r147;
    DYVal local_0x90, local_0xe0;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d13 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super viewDidLoad];
    r2 = [UIColor clearColor];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    self->_dimView = r7;
    r8 = [self->_dimView setAutoresizingMask:18];
    r9 = [UIColor colorWithWhite:18 alpha:v3];
    r10 = [self->_dimView setBackgroundColor:r9];
    r11 = [self->_dimView setAlpha:0.0];
    r12 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleCancel)];
    r13 = [self->_dimView addGestureRecognizer:r12];
    r14 = [self view];
    r15 = [(id)r14 addSubview:self->_dimView];
    r16 = [UIView new];
    self->_panelView = r16;
    r17 = hook_or_fn_0x4b177c(self->_panelView, @selector(viewDidLoad), self->_dimView, @selector(handleCancel));
    r18 = [self->_panelView setBackgroundColor:r17];
    r19 = [self->_panelView layer];
    r20 = [(id)r19 setCornerRadius:26];
    r21 = [self->_panelView layer];
    r22 = [(id)r21 setCornerCurve:(*kCACornerCurveContinuous)];
    r23 = [self->_panelView layer];
    r24 = [(id)r23 setMaskedCorners:3];
    r25 = [self->_panelView layer];
    r26 = [(id)r25 setBorderWidth:0.5];
    r27 = hook_or_fn_0x4b1798(r25, @selector(viewDidLoad), 3, @selector(handleCancel));
    r28 = [(id)r27 CGColor];
    r29 = [self->_panelView layer];
    r30 = [(id)r29 setBorderColor:r28];
    r31 = [self view];
    r32 = [(id)r31 addSubview:self->_panelView];
    r33 = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(handleCancel)];
    r34 = [(id)r33 setDirection:8];
    r35 = [self->_panelView addGestureRecognizer:r33];
    r36 = [self view];
    r37 = [(id)r36 bounds];
    r38 = DY_SDK_CALL(CGRectGetWidth, r37, @selector(viewDidLoad), r33, @selector(handleCancel));
    r39 = UIApplication.sharedApplication;
    r40 = [(id)r39 connectedScenes];
    r41 = [(id)r40 countByEnumeratingWithState:&local_0x90 objects:&local_0xe0 count:16];
    if (!r41) goto label_0x4b0cac;

label_0x4b0c14: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4b0c24;
    r42 = DY_SDK_CALL(objc_enumerationMutation, r40);

label_0x4b0c24: ;
    r43 = [UIWindowScene class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r43);
    if (!(r44 & 1)) goto label_0x4b0c70;
    r45 = [v8[0] windows];
    r46 = [(id)r45 firstObject];
    r47 = [(id)r46 safeAreaInsets];
    if (d2 > 0.0) goto label_0x4b0c94;
    if ((0 + 1) < r41) goto label_0x4b0c18;
    r48 = [(id)r40 countByEnumeratingWithState:&local_0x90 objects:&local_0xe0 count:16];
    if (r48) goto label_0x4b0c14;
    goto label_0x4b0ca4;
    r49 = [(id)r46 safeAreaInsets];

label_0x4b0ca4: ;
    goto label_0x4b0cb0;
    r50 = [[UIView alloc] initWithFrame:CGRectMake(((d13 + -36) * d9), 10, 36, 4)];
    r51 = hook_or_fn_0x4b17ac(r50);
    r52 = [(id)r50 setBackgroundColor:r51];
    r53 = [(id)r50 setAlpha:0.45];
    r54 = [(id)r50 layer];
    r55 = [(id)r54 setCornerRadius:2];
    r56 = [self->_panelView addSubview:r50];
    r57 = [[UILabel alloc] initWithFrame:CGRectMake(24, 26, (d13 + -48), 24)];
    r58 = [self sheetTitle];
    r59 = [(id)r57 setText:r58];
    r60 = [(id)r57 setTextAlignment:1];
    r61 = [UIFont systemFontOfSize:1 weight:v3];
    r62 = [(id)r57 setFont:r61];
    r63 = hook_or_fn_0x4b078c(r61, r61);
    r64 = [(id)r57 setTextColor:r63];
    r65 = [self->_panelView addSubview:r57];
    r66 = [self view];
    r67 = [(id)r66 bounds];
    r68 = DY_SDK_CALL(CGRectGetHeight, r67, r57);
    r69 = [self options];
    r70 = [(id)r69 count];
    if (!r70) goto label_0x4b0e30;
    r71 = [self options];
    r72 = [(id)r71 count];
    r73 = [self options];
    r74 = [(id)r73 count];
    r75 = [[UIScrollView alloc] initWithFrame:CGRectMake(0.0, 62, (d13 + -48), 24)];
    r76 = [(id)r75 setContentSize:r57];
    r77 = [(id)r75 setScrollEnabled:(d12 > ((((((d8 * 0.56) + -62) + -12) + -46) - 32) + 1))];
    r78 = [(id)r75 setShowsVerticalScrollIndicator:(d12 > ((((((d8 * 0.56) + -62) + -12) + -46) - 32) + 1))];
    r79 = [(id)r75 setAlwaysBounceVertical:(d12 > ((((((d8 * 0.56) + -62) + -12) + -46) - 32) + 1))];
    r80 = [(id)r75 setClipsToBounds:1];
    r81 = [self->_panelView addSubview:r75];

label_0x4b0f30: ;
    r82 = [self options];
    r83 = [(id)r82 count];
    if (0 >= r83) goto label_0x4b1218;
    r84 = [self selectedIndex];
    r85 = [UIButton buttonWithType:0];
    r86 = [(id)r85 setFrame:CGRectMake(16, d1, d2, d3)];
    r87 = [(id)r85 setTag:0];
    if (0 != r84) goto label_0x4b0fb0;
    r88 = hook_or_fn_0x4b07bc(0, 16777215, 0);
    goto label_0x4b0fc4;

label_0x4b0fb0: ;
    r89 = hook_or_fn_0x4b17cc();
    r90 = [(id)r85 setBackgroundColor:r89];
    if (0 != r84) goto label_0x4b106c;
    r91 = [(id)r85 layer];
    r92 = [(id)r91 setCornerRadius:14];
    r93 = [(id)r85 layer];
    r94 = [(id)r93 setCornerCurve:(*kCACornerCurveContinuous)];
    r95 = [(id)r85 layer];
    r96 = [(id)r95 setBorderWidth:1];
    r97 = hook_or_fn_0x4b078c(r95, (*kCACornerCurveContinuous));
    r98 = [(id)r97 colorWithAlphaComponent:(*kCACornerCurveContinuous)];
    r99 = [(id)r98 CGColor];
    r100 = [(id)r85 layer];
    r101 = [(id)r100 setBorderColor:r99];
    goto label_0x4b10a4;
    r102 = [(id)r85 layer];
    r103 = [(id)r102 setCornerRadius:14];
    r104 = [(id)r85 layer];
    r105 = [(id)r104 setCornerCurve:(*kCACornerCurveContinuous)];
    r106 = [(id)r85 addTarget:self action:@selector(handleOptionTap:) forControlEvents:64];
    r107 = [[UILabel alloc] initWithFrame:CGRectMake(18, 0.0, d2, d3)];
    r108 = [self options];
    r109 = [(id)r108 objectAtIndexedSubscript:0];
    r110 = [(id)r107 setText:r109];
    r111 = [UIFont systemFontOfSize:r109 weight:@selector(handleOptionTap:)];
    r112 = [(id)r107 setFont:r111];
    r113 = hook_or_fn_0x4b078c(r111, r111, @selector(handleOptionTap:));
    r114 = [(id)r107 setTextColor:r113];
    r115 = [(id)r107 setUserInteractionEnabled:0];
    r116 = [(id)r85 addSubview:r107];
    if (0 != r84) goto label_0x4b11f8;
    r117 = [UIImageSymbolConfiguration configurationWithPointSize:7 weight:@selector(handleOptionTap:)];
    r118 = [UIImage systemImageNamed:@"checkmark" withConfiguration:r117];
    r119 = [(id)r118 imageWithRenderingMode:2];
    r120 = [[UIImageView alloc] initWithImage:r119];
    r121 = hook_or_fn_0x4b078c(r118, r119, r117);
    r122 = [(id)r120 setTintColor:r121];
    r123 = [(id)r120 setFrame:CGRectMake(14.5, 15, 18, 18)];
    r124 = [(id)r120 setUserInteractionEnabled:0];
    r125 = [(id)r85 addSubview:r120];

label_0x4b11f8: ;
    r126 = [(id)r75 addSubview:r85];
    goto label_0x4b0f30;

label_0x4b1218: ;
    if (d1 <= d2) goto label_0x4b1260;
    r127 = [(id)r75 setContentOffset:0 animated:v3];

label_0x4b1260: ;
    r128 = [UIButton buttonWithType:1];
    r129 = [(id)r128 setFrame:CGRectMake(16, 12, d2, d3)];
    r130 = hook_or_fn_0x4b17cc(r129, 1);
    r131 = [(id)r128 setBackgroundColor:r130];
    r132 = [(id)r128 layer];
    r133 = [(id)r132 setCornerRadius:14];
    r134 = [(id)r128 layer];
    r135 = [(id)r134 setCornerCurve:(*kCACornerCurveContinuous)];
    r136 = [UIFont systemFontOfSize:(*kCACornerCurveContinuous) weight:v3];
    r137 = [(id)r128 titleLabel];
    r138 = [(id)r137 setFont:r136];
    r139 = [(id)r128 setTitle:@"取消" forState:0];
    r140 = hook_or_fn_0x4b079c(r139, @"取消", 0);
    r141 = [(id)r128 setTitleColor:r140 forState:0];
    r142 = [(id)r128 addTarget:self action:@selector(handleCancel) forControlEvents:64];
    r143 = [self->_panelView addSubview:r128];
    self->_panelHeight = ((*UIFontWeightMedium) + (((d9 + 62) + 12) + 46));
    r144 = [self view];
    r145 = [(id)r144 bounds];
    r146 = DY_SDK_CALL(CGRectGetHeight, r145, r128, @selector(handleCancel));
    r147 = [self->_panelView setFrame:CGRectMake(0.0, (*UIFontWeightMedium), d2, self->_panelHeight)];
    if ((*stack_chk_guard) != 0x87f000) goto label_0x4b13b8;
    return;

label_0x4b13b8: ;

label_0x4b0c18: ;
label_0x4b0c70: ;
label_0x4b0c94: ;
label_0x4b0cac: ;
label_0x4b0cb0: ;
label_0x4b0e30: ;
label_0x4b0fc4: ;
label_0x4b106c: ;
label_0x4b10a4: ;
    return;
}

// [0x4b13bc..0x4b1458]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(viewDidAppear:), viewDidAppear);
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(viewDidAppear:), viewDidAppear);
    r8 = [UIView animateWithDuration:0x20000 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;
}

// [0x4b1458..0x4b1514]
- (void)dismissWithCompletion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x38, local_0x8;
    DYVal v30, v5, v6;
    r1 = [self view];
    r2 = [(id)r1 bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, v30, completion);
    r4 = [self view];
    r5 = [(id)r4 bounds];
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, v30, completion);
    r7 = [UIView animateWithDuration:0x10000 delay:&local_0x38 options:&local_0x8 animations:v5 completion:v6];
    return;
}

// [0x4b1514..0x4b1580]
- (void)handleOptionTap:(id)handleOptionTap {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [handleOptionTap tag];
    r2 = hook_or_fn_0x4b0764(r1, handleOptionTap);
    r3 = [self onPick];
    r4 = [self dismissWithCompletion:&local_0x0];
    return;
}

// [0x4b1580..0x4b1588]
- (void)handleCancel {
    [self dismissWithCompletion:0];
    return;
}

// [0x4b1588..0x4b1594]
- (id)sheetTitle {
    return self->_sheetTitle;
}

// [0x4b1594..0x4b15a0]
- (void)setSheetTitle:(id)sheetTitle {
    self->_sheetTitle = sheetTitle;
    return;
}

// [0x4b15a0..0x4b15ac]
- (id)options {
    return self->_options;
}

// [0x4b15ac..0x4b15b8]
- (void)setOptions:(id)options {
    self->_options = options;
    return;
}

// [0x4b15b8..0x4b15c4]
- (NSInteger)selectedIndex {
    return self->_selectedIndex;
}

// [0x4b15c4..0x4b15d0]
- (void)setSelectedIndex:(NSInteger)selectedIndex {
    self->_selectedIndex = selectedIndex;
    return;
}

// [0x4b15d0..0x4b15dc]
- (id /* block */)onPick {
    return self->_onPick;
}

// [0x4b15dc..0x4b15e8]
- (void)setOnPick:(id /* block */)onPick {
    self->_onPick = onPick;
    return;
}

// [0x4b15e8..0x4b15f4]
- (id)dimView {
    return self->_dimView;
}

// [0x4b15f4..0x4b1620]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x4b1620..0x4b162c]
- (id)panelView {
    return self->_panelView;
}

// [0x4b162c..0x4b1658]
- (void)setPanelView:(id)panelView {
    self->_panelView = panelView;
    return;
}

// [0x4b1658..0x4b1664]
- (double)panelHeight {
    return self->_panelHeight;
}

// [0x4b1664..0x4b1670]
- (void)setPanelHeight:(double)panelHeight {
    self->_panelHeight = panelHeight;
    return;
}

// [0x4b1670..0x4b16a4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
