// ============================================================================
//  TKKSCardSizeInputModalVC.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCardSizeInputModalVC : UIViewController
//  Layout    : Binary Class @ 0x881858 | Instance Size: 72 bytes
//  Members   : 8 ivars, 8 properties, 22 methods, 4 helper/hook funcs
//  Class Refs: DAITheme, NSString, UIButton, UIColor, UIFont, UILabel, UITapGestureRecognizer, UITextField (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x11e7dc..0x11e80c]
DYVal hook_or_fn_0x11e7dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x11e80c..0x11e878] // Refs: UIView
DYVal hook_or_fn_0x11e80c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return arg0[0x20];
}

// [0x11e878..0x11e894]
DYVal hook_or_fn_0x11e878(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x11f344..0x11f37c]
DYVal hook_or_fn_0x11f344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x11f378;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x11f378: ;
    return v0;
}

#pragma mark - @implementation TKKSCardSizeInputModalVC

@implementation TKKSCardSizeInputModalVC

// [0x11e894..0x11edf4]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89;
    DYVal v3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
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
    r11 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleCancel)];
    r12 = [self->_dimView addGestureRecognizer:r11];
    r13 = [self view];
    r14 = [(id)r13 addSubview:self->_dimView];
    r15 = [UIView new];
    self->_cardView = r15;
    r16 = [DAITheme cardBg];
    r17 = [self->_cardView setBackgroundColor:r16];
    r18 = [self->_cardView layer];
    r19 = [(id)r18 setCornerRadius:22];
    r20 = [self->_cardView layer];
    r21 = [(id)r20 setCornerCurve:(*kCACornerCurveContinuous)];
    r22 = [self->_cardView layer];
    r23 = [(id)r22 setBorderWidth:0.5];
    r24 = [DAITheme cardBorder];
    r25 = [(id)r24 CGColor];
    r26 = [self->_cardView layer];
    r27 = [(id)r26 setBorderColor:r25];
    r28 = [self view];
    r29 = [(id)r28 addSubview:self->_cardView];
    r30 = [UILabel new];
    r31 = [self modalTitle];
    r32 = [(id)r30 setText:((r31 == 0) ? @"调整外置卡尺寸" : r31)];
    r33 = [UIFont systemFontOfSize:((r31 == 0) ? @"调整外置卡尺寸" : r31) weight:@selector(handleCancel)];
    r34 = [(id)r30 setFont:r33];
    r35 = [DAITheme primaryText];
    r36 = [(id)r30 setTextColor:r35];
    r37 = [(id)r30 setTextAlignment:1];
    r38 = [(id)r30 setTag:101];
    r39 = [self->_cardView addSubview:r30];
    r40 = [UILabel new];
    r41 = [(id)r40 setText:@"高度填 0 为自适应高度，宽度百分比范围 50~100"];
    r42 = [UIFont systemFontOfSize:@"高度填 0 为自适应高度，宽度百分比范围 50~100" weight:@selector(handleCancel)];
    r43 = [(id)r40 setFont:r42];
    r44 = [DAITheme secondaryText];
    r45 = [(id)r40 setTextColor:r44];
    r46 = [(id)r40 setTextAlignment:1];
    r47 = [(id)r40 setNumberOfLines:0];
    r48 = [(id)r40 setTag:102];
    r49 = [self->_cardView addSubview:r40];
    r50 = [self initialHeight];
    r51 = [NSString stringWithFormat:@"%.0f"];
    r52 = [self makeInputFieldWithPlaceholder:@"高度（如 180，0 = 自动）" text:r51];
    self->_heightField = r52;
    r53 = [self->_cardView addSubview:self->_heightField];
    r54 = [self initialWidthPercent];
    r55 = [NSString stringWithFormat:@"%.0f"];
    r56 = [self makeInputFieldWithPlaceholder:@"宽度百分比（50 ~ 100）" text:r55];
    self->_widthField = r56;
    r57 = [self->_cardView addSubview:self->_widthField];
    r58 = [UIButton buttonWithType:0];
    r59 = [(id)r58 setTitle:@"保存" forState:0];
    r60 = [DAITheme monoAccentFg];
    r61 = [(id)r58 setTitleColor:r60 forState:0];
    r62 = [DAITheme monoAccentBg];
    r63 = [(id)r58 setBackgroundColor:r62];
    r64 = [UIFont systemFontOfSize:r62 weight:0];
    r65 = [(id)r58 titleLabel];
    r66 = [(id)r65 setFont:r64];
    r67 = [(id)r58 layer];
    r68 = [(id)r67 setCornerRadius:14];
    r69 = [(id)r58 layer];
    r70 = [(id)r69 setCornerCurve:(*kCACornerCurveContinuous)];
    r71 = [(id)r58 addTarget:self action:@selector(handleSave) forControlEvents:64];
    r72 = [(id)r58 setTag:103];
    r73 = [self->_cardView addSubview:r58];
    r74 = [UIButton buttonWithType:0];
    r75 = [(id)r74 setTitle:@"取消" forState:0];
    r76 = [DAITheme primaryText];
    r77 = [(id)r74 setTitleColor:r76 forState:0];
    r78 = [DAITheme monoSoftBg];
    r79 = [(id)r74 setBackgroundColor:r78];
    r80 = [UIFont systemFontOfSize:r78 weight:0];
    r81 = [(id)r74 titleLabel];
    r82 = [(id)r81 setFont:r80];
    r83 = [(id)r74 layer];
    r84 = [(id)r83 setCornerRadius:14];
    r85 = [(id)r74 layer];
    r86 = [(id)r85 setCornerCurve:(*kCACornerCurveContinuous)];
    r87 = [(id)r74 addTarget:self action:@selector(handleCancel) forControlEvents:64];
    r88 = [(id)r74 setTag:104];
    r89 = [self->_cardView addSubview:r74];
    return;
}

// [0x11edf4..0x11ef30]
- (id)makeInputFieldWithPlaceholder:(id)placeholder text:(id)text {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = [UITextField new];
    r2 = [(id)r1 setKeyboardType:4];
    r3 = [DAITheme monoSoftBg];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [DAITheme primaryText];
    r6 = [(id)r1 setTextColor:r5];
    r7 = [UIFont systemFontOfSize:r5 weight:text];
    r8 = [(id)r1 setFont:r7];
    r9 = [(id)r1 setPlaceholder:placeholder];
    r10 = [(id)r1 setText:text];
    r11 = [(id)r1 layer];
    r12 = [(id)r11 setCornerRadius:12];
    r13 = [(id)r1 layer];
    r14 = [(id)r13 setCornerCurve:(*kCACornerCurveContinuous)];
    r15 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 14, 1)];
    r16 = [(id)r1 setLeftView:r15];
    r17 = [(id)r1 setLeftViewMode:3];
    r18 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 14, 1)];
    r19 = [(id)r1 setRightView:r18];
    r20 = [(id)r1 setRightViewMode:3];
    return r1;
}

// [0x11ef30..0x11f114]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    double d10 = 0.0, d13 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super viewDidLayoutSubviews];
    r2 = [self view];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = [self view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, @selector(viewDidLayoutSubviews));
    r8 = [self->_cardView viewWithTag:101];
    r9 = [self->_cardView viewWithTag:102];
    r10 = [self->_cardView viewWithTag:103];
    r11 = [self->_cardView viewWithTag:104];
    r12 = [(id)r8 setFrame:CGRectMake(20, 22, 336, 24)];
    r13 = [(id)r9 sizeThatFits:104];
    r14 = [(id)r9 setFrame:CGRectMake(20, 18, 336, 24)];
    r15 = [self->_heightField setFrame:CGRectMake(20, 18, 336, 24)];
    r16 = [self->_widthField setFrame:CGRectMake(20, 18, 336, 24)];
    r17 = [(id)r10 setFrame:CGRectMake(20, 18, 336, 46)];
    r18 = [(id)r11 setFrame:CGRectMake(20, 18, 336, 42)];
    r19 = [self->_cardView setFrame:CGRectMake(((d8 - d10) * 0.5), ((d9 - ((((((d13 + 16) + 54) + 54) + 60) + 56) + 62)) * 0.42), 0.42, ((((((d13 + 16) + 54) + 54) + 60) + 56) + 62))];
    return;
}

// [0x11f114..0x11f1c8]
- (void)handleSave {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    r1 = [self->_heightField text];
    r2 = [(id)r1 doubleValue];
    r3 = [self->_widthField text];
    r4 = [(id)r3 doubleValue];
    r5 = [self onSave];
    r6 = [self dismissViewControllerAnimated:1 completion:&local_0x8];
    return;
}

// [0x11f1c8..0x11f1cc]
- (void)handleCancel {
    [self dismissViewControllerAnimated:1 completion:0];
    return;
}

// [0x11f1cc..0x11f1d8]
- (id)modalTitle {
    return self->_modalTitle;
}

// [0x11f1d8..0x11f1e4]
- (void)setModalTitle:(id)modalTitle {
    self->_modalTitle = modalTitle;
    return;
}

// [0x11f1e4..0x11f1f0]
- (double)initialHeight {
    return self->_initialHeight;
}

// [0x11f1f0..0x11f1fc]
- (void)setInitialHeight:(double)initialHeight {
    self->_initialHeight = initialHeight;
    return;
}

// [0x11f1fc..0x11f208]
- (double)initialWidthPercent {
    return self->_initialWidthPercent;
}

// [0x11f208..0x11f214]
- (void)setInitialWidthPercent:(double)initialWidthPercent {
    self->_initialWidthPercent = initialWidthPercent;
    return;
}

// [0x11f214..0x11f220]
- (id /* block */)onSave {
    return self->_onSave;
}

// [0x11f220..0x11f22c]
- (void)setOnSave:(id /* block */)onSave {
    self->_onSave = onSave;
    return;
}

// [0x11f22c..0x11f238]
- (id)dimView {
    return self->_dimView;
}

// [0x11f238..0x11f264]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x11f264..0x11f270]
- (id)cardView {
    return self->_cardView;
}

// [0x11f270..0x11f29c]
- (void)setCardView:(id)cardView {
    self->_cardView = cardView;
    return;
}

// [0x11f29c..0x11f2a8]
- (id)heightField {
    return self->_heightField;
}

// [0x11f2a8..0x11f2d4]
- (void)setHeightField:(id)heightField {
    self->_heightField = heightField;
    return;
}

// [0x11f2d4..0x11f2e0]
- (id)widthField {
    return self->_widthField;
}

// [0x11f2e0..0x11f30c]
- (void)setWidthField:(id)widthField {
    self->_widthField = widthField;
    return;
}

// [0x11f30c..0x11f344]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
