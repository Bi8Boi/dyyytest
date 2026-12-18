// ============================================================================
//  DISettingsSliderSheet.mm
//  Subsystem : DI / Settings
//  Hierarchy : DISettingsSliderSheet : UIViewController
//  Layout    : Binary Class @ 0x889440 | Instance Size: 112 bytes
//  Members   : 13 ivars, 13 properties, 37 methods, 6 helper/hook funcs
//  Class Refs: DIInsRulerSlider, NSString, UIAlertAction, UIAlertController, UIApplication, UIButton, UIColor, UIFont (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4b1ffc..0x4b203c]
DYVal hook_or_fn_0x4b1ffc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20]->_knob setTransform:&local_0x0];
    return r2;
}

// [0x4b3370..0x4b33c8]
DYVal hook_or_fn_0x4b3370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = [arg0[0x20] panelHeight];
    r4 = [arg0[0x20] panelView];
    r5 = [(id)r4 setFrame:CGRectMake(0.0, d1, d2, d3)];
    return r4;
}

// [0x4b33c8..0x4b341c]
DYVal hook_or_fn_0x4b33c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v20;
    r1 = [(id)v20 dismissViewControllerAnimated:0 completion:&local_0x0];
    return r1;
}

// [0x4b341c..0x4b3434]
DYVal hook_or_fn_0x4b341c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x4b3430;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x28], arg0[0x20][0x10], arg3);

label_0x4b3430: ;
    return v0;
}

// [0x4b3434..0x4b3458] // Refs: UIImpactFeedbackGenerator
DYVal hook_or_fn_0x4b3434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    return r1;
}

// [0x4b3458..0x4b34c0] // Refs: NSString
DYVal hook_or_fn_0x4b3458(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg1 setKeyboardType:2];
    r2 = [arg0[0x20] currentVal];
    r3 = [NSString stringWithFormat:@"%ld"];
    r4 = [(id)arg1 setText:r3];
    r5 = [(id)arg1 setClearButtonMode:1];
    return arg1;
}

#pragma mark - @implementation DISettingsSliderSheet

@implementation DISettingsSliderSheet

// [0x4b203c..0x4b2140]
- (id)initWithTitle:(id)title min:(NSInteger)min max:(NSInteger)max defaultVal:(NSInteger)defaultVal current:(NSInteger)current unit:(id)unit onLiveChange:(id /* block */)onLiveChange onDone:(id /* block */)onDone {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v21, v22;
    r1 = [super initWithNibName:0 bundle:0];
    if (!r1) goto label_0x4b2124;
    r2 = title.copy;
    r1->_sheetTitle = r2;
    r1->_minVal = min;
    r1->_maxVal = max;
    r1->_defaultVal = defaultVal;
    r1->_currentVal = current;
    r3 = unit.copy;
    r1->_unit = ((r3 == 0) ? @"" : r3);
    r4 = [(id)v21 copy];
    r1->_onLiveChange = r4;
    r5 = [(id)v22 copy];
    r1->_onDone = r5;
    r6 = [(id)r1 setModalPresentationStyle:5];
    r7 = [(id)r1 setModalTransitionStyle:2];
    return r1;

label_0x4b2124: ;
    return (id)DYVal();
}

// [0x4b2140..0x4b2198]
- (id)formattedValue:(NSInteger)formattedValue {
    DYVal r1, r2;
    r1 = [self unit];
    r2 = [NSString stringWithFormat:@"%ld%@"];
    return r2;
}

// [0x4b2198..0x4b2284]
- (void)applyNewValue:(NSInteger)applyNewValue notify:(BOOL)notify {
    DYVal r1, r2, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, tmp3;
    r1 = [self maxVal];
    r2 = [self minVal];
    tmp3 = ((r1 < ((r2 > applyNewValue) ? r2 : applyNewValue)) ? r1 : ((r2 > applyNewValue) ? r2 : applyNewValue));
    r4 = [self setCurrentVal:tmp3];
    r5 = [self rulerSlider];
    r6 = [(id)r5 setValue:tmp3];
    r7 = [self rulerSlider];
    r8 = [(id)r7 setNeedsLayout];
    r9 = [self valuePillBtn];
    r10 = [self formattedValue:tmp3];
    r11 = [(id)r9 setTitle:r10 forState:0];
    if (!notify) goto label_0x4b227c;
    r12 = [self onLiveChange];
    if (!r12) goto label_0x4b227c;
    r13 = [self onLiveChange];
    (r13[0x10])(r13, tmp3, r10, 0);
    return;
    return;

label_0x4b227c: ;
    return;
}

// [0x4b2284..0x4b2e08]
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177;
    DYVal local_0x30, local_0x58, local_0x60, local_0xb0;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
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
    r12 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleDone)];
    r13 = [self->_dimView addGestureRecognizer:r12];
    r14 = [self view];
    r15 = [(id)r14 addSubview:self->_dimView];
    r16 = [UIView new];
    self->_panelView = r16;
    r17 = hook_or_fn_0x4b177c(self->_panelView, @selector(viewDidLoad), self->_dimView, @selector(handleDone));
    r18 = [self->_panelView setBackgroundColor:r17];
    r19 = [self->_panelView layer];
    r20 = [(id)r19 setCornerRadius:28];
    r21 = [self->_panelView layer];
    r22 = [(id)r21 setCornerCurve:(*kCACornerCurveContinuous)];
    r23 = [self->_panelView layer];
    r24 = [(id)r23 setMaskedCorners:3];
    r25 = [self->_panelView layer];
    r26 = [(id)r25 setBorderWidth:0.5];
    r27 = hook_or_fn_0x4b1798(r25, @selector(viewDidLoad), 3, @selector(handleDone));
    r28 = [(id)r27 CGColor];
    r29 = [self->_panelView layer];
    r30 = [(id)r29 setBorderColor:r28];
    r31 = [self view];
    r32 = [(id)r31 addSubview:self->_panelView];
    r33 = [self view];
    r34 = [(id)r33 bounds];
    r35 = DY_SDK_CALL(CGRectGetWidth, r34, @selector(viewDidLoad), self->_panelView, @selector(handleDone));
    r36 = UIApplication.sharedApplication;
    r37 = [(id)r36 connectedScenes];
    r38 = [(id)r37 countByEnumeratingWithState:&local_0x60 objects:&local_0xb0 count:16];
    if (!r38) goto label_0x4b255c;

label_0x4b24e8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4b24f8;
    r39 = DY_SDK_CALL(objc_enumerationMutation, r37);
    r40 = [UIWindowScene class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r40);
    if (!(r41 & 1)) goto label_0x4b2544;
    r42 = [(*v8)[0] windows];
    r43 = [(id)r42 firstObject];
    r44 = [(id)r43 safeAreaInsets];
    if (d2 > 0.0) goto label_0x4b2568;
    if ((0 + 1) < r38) goto label_0x4b24ec;
    r45 = [(id)r37 countByEnumeratingWithState:&local_0x60 objects:&local_0xb0 count:16];
    if (r45) goto label_0x4b24e8;

label_0x4b255c: ;
    goto label_0x4b257c;
    r46 = [(id)r43 safeAreaInsets];
    r47 = [[UIView alloc] initWithFrame:CGRectMake(((d8 + -36) * 0.5), 10, 36, 4)];
    r48 = hook_or_fn_0x4b17ac(r47);
    r49 = [(id)r47 setBackgroundColor:r48];
    r50 = [(id)r47 setAlpha:0.45];
    r51 = [(id)r47 layer];
    r52 = [(id)r51 setCornerRadius:2];
    r53 = [self->_panelView addSubview:r47];
    r54 = [[UILabel alloc] initWithFrame:CGRectMake(68, 26, 36, 24)];
    r55 = [self sheetTitle];
    r56 = [(id)r54 setText:r55];
    r57 = [(id)r54 setTextAlignment:1];
    r58 = [UIFont systemFontOfSize:1 weight:v3];
    r59 = [(id)r54 setFont:r58];
    r60 = hook_or_fn_0x4b078c(r58, r58);
    r61 = [(id)r54 setTextColor:r60];
    r62 = [self->_panelView addSubview:r54];
    r63 = [UIButton buttonWithType:1];
    r64 = [(id)r63 setFrame:CGRectMake((d8 + -68), 23, 52, 30)];
    r65 = hook_or_fn_0x4b17cc(r64, 1);
    r66 = [(id)r63 setBackgroundColor:r65];
    r67 = [(id)r63 layer];
    r68 = [(id)r67 setCornerRadius:15];
    r69 = [UIFont systemFontOfSize:r65 weight:v3];
    r70 = [(id)r63 titleLabel];
    r71 = [(id)r70 setFont:r69];
    r72 = [(id)r63 setTitle:@"重置" forState:0];
    r73 = hook_or_fn_0x4b079c(r72, @"重置", 0);
    r74 = [(id)r63 setTitleColor:r73 forState:0];
    r75 = [(id)r63 addTarget:self action:@selector(handleReset) forControlEvents:64];
    r76 = [self->_panelView addSubview:r63];
    r77 = [UIButton buttonWithType:1];
    r78 = [(id)r77 setFrame:CGRectMake(28, 23, 38, 30)];
    r79 = hook_or_fn_0x4b17cc(r78, 1, @selector(handleReset));
    r80 = [(id)r77 setBackgroundColor:r79];
    r81 = [(id)r77 layer];
    r82 = [(id)r81 setCornerRadius:19];
    r83 = [UIFont systemFontOfSize:r79 weight:@selector(handleReset)];
    r84 = [(id)r77 titleLabel];
    r85 = [(id)r84 setFont:r83];
    r86 = [(id)r77 setTitle:@"−" forState:0];
    r87 = hook_or_fn_0x4b078c(r86, @"−", 0);
    r88 = [(id)r77 setTitleColor:r87 forState:0];
    r89 = [(id)r77 addTarget:self action:@selector(handleStepMinus) forControlEvents:64];
    r90 = [self->_panelView addSubview:r77];
    r91 = [UIButton buttonWithType:1];
    r92 = [(id)r91 setFrame:CGRectMake((d8 + -66), 23, 38, 30)];
    r93 = hook_or_fn_0x4b17cc(r92, 1, @selector(handleStepMinus));
    r94 = [(id)r91 setBackgroundColor:r93];
    r95 = [(id)r91 layer];
    r96 = [(id)r95 setCornerRadius:19];
    r97 = [UIFont systemFontOfSize:r93 weight:@selector(handleStepMinus)];
    r98 = [(id)r91 titleLabel];
    r99 = [(id)r98 setFont:r97];
    r100 = [(id)r91 setTitle:@"+" forState:0];
    r101 = hook_or_fn_0x4b078c(r100, @"+", 0);
    r102 = [(id)r91 setTitleColor:r101 forState:0];
    r103 = [(id)r91 addTarget:self action:@selector(handleStepPlus) forControlEvents:64];
    r104 = [self->_panelView addSubview:r91];
    r105 = [UIButton buttonWithType:1];
    self->_valuePillBtn = r105;
    r106 = [self->_valuePillBtn setFrame:CGRectMake(((d8 + -136) * 0.5), 66, 136, 46)];
    r107 = hook_or_fn_0x4b17cc(r106, 1, @selector(handleStepPlus));
    r108 = [self->_valuePillBtn setBackgroundColor:r107];
    r109 = [self->_valuePillBtn layer];
    r110 = [(id)r109 setCornerRadius:23];
    r111 = [UIFont monospacedDigitSystemFontOfSize:r107 weight:@selector(handleStepPlus)];
    r112 = [self->_valuePillBtn titleLabel];
    r113 = [(id)r112 setFont:r111];
    r114 = [self currentVal];
    r115 = [self formattedValue:r114];
    r116 = [self->_valuePillBtn setTitle:r115 forState:0];
    r117 = hook_or_fn_0x4b078c(r115, r115, 0);
    r118 = [self->_valuePillBtn setTitleColor:r117 forState:0];
    r119 = [self->_valuePillBtn addTarget:self action:@selector(handleTapValueInput) forControlEvents:64];
    r120 = [self->_panelView addSubview:self->_valuePillBtn];
    r121 = [[UILabel alloc] initWithFrame:CGRectMake(24, 115, (d8 + -48), 14)];
    r122 = [(id)r121 setText:@"拖动标尺或轻点数字精确输入"];
    r123 = [(id)r121 setTextAlignment:1];
    r124 = [UIFont systemFontOfSize:1 weight:@selector(handleTapValueInput)];
    r125 = [(id)r121 setFont:r124];
    r126 = hook_or_fn_0x4b17ac(r124, r124, @selector(handleTapValueInput));
    r127 = [(id)r121 setTextColor:r126];
    r128 = [self->_panelView addSubview:r121];
    r129 = [[DIInsRulerSlider alloc] initWithFrame:CGRectMake(14, 134, (d8 + -28), 50)];
    self->_rulerSlider = r129;
    r130 = [self minVal];
    r131 = [self->_rulerSlider setMinVal:r130];
    r132 = [self maxVal];
    r133 = [self->_rulerSlider setMaxVal:r132];
    r134 = [self currentVal];
    r135 = [self->_rulerSlider setValue:r134];
    *&local_0x58 = /* weak */ self;
    r136 = [self->_rulerSlider setOnValueChanged:&local_0x30];
    r137 = [self->_panelView addSubview:self->_rulerSlider];
    r138 = [[UILabel alloc] initWithFrame:CGRectMake(28, 184, (d8 + -28), 16)];
    r139 = [self minVal];
    r140 = [self formattedValue:r139];
    r141 = [(id)r138 setText:r140];
    r142 = [UIFont monospacedDigitSystemFontOfSize:r140 weight:@selector(handleTapValueInput)];
    r143 = [(id)r138 setFont:r142];
    r144 = hook_or_fn_0x4b17ac(r142, &local_0x58, r142, @selector(handleTapValueInput));
    r145 = [(id)r138 setTextColor:r144];
    r146 = [self->_panelView addSubview:r138];
    r147 = [[UILabel alloc] initWithFrame:CGRectMake((d8 + -118), 184, (d8 + -28), 16)];
    r148 = [self maxVal];
    r149 = [self formattedValue:r148];
    r150 = [(id)r147 setText:r149];
    r151 = [(id)r147 setTextAlignment:2];
    r152 = [UIFont monospacedDigitSystemFontOfSize:2 weight:@selector(handleTapValueInput)];
    r153 = [(id)r147 setFont:r152];
    r154 = hook_or_fn_0x4b17ac(r152, &local_0x58, r152, @selector(handleTapValueInput));
    r155 = [(id)r147 setTextColor:r154];
    r156 = [self->_panelView addSubview:r147];
    r157 = [UIButton buttonWithType:1];
    r158 = [(id)r157 setFrame:CGRectMake(20, 212, (d8 + -40), 48)];
    r159 = hook_or_fn_0x4b07bc(0x111113, 0xf5f5f7, 1, @selector(handleTapValueInput));
    r160 = [(id)r157 setBackgroundColor:r159];
    r161 = [(id)r157 layer];
    r162 = [(id)r161 setCornerRadius:24];
    r163 = [(id)r157 layer];
    r164 = [(id)r163 setCornerCurve:(*kCACornerCurveContinuous)];
    r165 = [UIFont systemFontOfSize:(*kCACornerCurveContinuous) weight:@selector(handleTapValueInput)];
    r166 = [(id)r157 titleLabel];
    r167 = [(id)r166 setFont:r165];
    r168 = [(id)r157 setTitle:@"应用" forState:0];
    r169 = hook_or_fn_0x4b07bc(16777215, 0x111113, @"应用", 0);
    r170 = [(id)r157 setTitleColor:r169 forState:0];
    r171 = [(id)r157 addTarget:self action:@selector(handleDone) forControlEvents:64];
    r172 = [self->_panelView addSubview:r157];
    self->_panelHeight = (20 + 260);
    r173 = [self view];
    r174 = [(id)r173 bounds];
    r175 = DY_SDK_CALL(CGRectGetHeight, r174, 0x111113, r157, @selector(handleDone));
    r176 = [self->_panelView setFrame:CGRectMake(0.0, 260, (d8 + -40), self->_panelHeight)];
    if ((*stack_chk_guard) != &local_0x30) goto label_0x4b2dd8;
    return;

label_0x4b2dd8: ;
    goto label_0x4b2df0;
    goto label_0x4b2df0;
    goto label_0x4b2df0;
    goto label_0x4b2df0;
    goto label_0x4b2df0;

label_0x4b2df0: ;
    goto label_0x4b2e04;
    r177 = __Unwind_Resume(&local_0x58);

label_0x4b24ec: ;
label_0x4b24f8: ;
label_0x4b2544: ;
label_0x4b2568: ;
label_0x4b257c: ;
label_0x4b2e04: ;
    return;
}

// [0x4b2e08..0x4b2ea4]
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

// [0x4b2ea4..0x4b2ec8]
- (void)handleStepMinus {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4b3434(self);
    r2 = [self currentVal];
    [self applyNewValue:(r2 - 1) notify:1];
    return;
}

// [0x4b2ec8..0x4b2eec]
- (void)handleStepPlus {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4b3434(self);
    r2 = [self currentVal];
    [self applyNewValue:(r2 + 1) notify:1];
    return;
}

// [0x4b2eec..0x4b306c]
- (void)handleTapValueInput {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x18, local_0x48, local_0x50, local_0x58;
    r1 = [self sheetTitle];
    r2 = [self minVal];
    r3 = [self maxVal];
    r4 = [NSString stringWithFormat:@"输入 %ld 到 %ld 之间的整数"];
    r5 = [UIAlertController alertControllerWithTitle:r1 message:r4 preferredStyle:1];
    r6 = [(id)r5 addTextFieldWithConfigurationHandler:&local_0x58];
    *&local_0x50 = /* weak */ self;
    *&local_0x48 = /* weak */ r5;
    r7 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r8 = [(id)r5 addAction:r7];
    r9 = [UIAlertAction actionWithTitle:@"确定" style:0 handler:&local_0x18];
    r10 = [(id)r5 addAction:r9];
    r11 = [self presentViewController:r5 animated:1 completion:0];
    return;
    goto label_0x4b3050;
    goto label_0x4b3060;
    r12 = __Unwind_Resume((&local_0x18 + 0x20), &local_0x50, r5, 1);

label_0x4b3050: ;
label_0x4b3060: ;
    return;
}

// [0x4b306c..0x4b3094]
- (void)handleReset {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4b3434(self);
    r2 = [self defaultVal];
    [self applyNewValue:r2 notify:1];
    return;
}

// [0x4b3094..0x4b3174]
- (void)handleDone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x38;
    DYVal v30, v5, v6;
    r1 = [self currentVal];
    r2 = [self onDone];
    r3 = [self view];
    r4 = [(id)r3 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, v30);
    r6 = [self view];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30);
    r9 = [UIView animateWithDuration:0x10000 delay:&local_0x38 options:&local_0x0 animations:v5 completion:v6];
    return;
}

// [0x4b3174..0x4b3180]
- (id)sheetTitle {
    return self->_sheetTitle;
}

// [0x4b3180..0x4b318c]
- (void)setSheetTitle:(id)sheetTitle {
    self->_sheetTitle = sheetTitle;
    return;
}

// [0x4b318c..0x4b3198]
- (id)unit {
    return self->_unit;
}

// [0x4b3198..0x4b31a4]
- (void)setUnit:(id)unit {
    self->_unit = unit;
    return;
}

// [0x4b31a4..0x4b31b0]
- (NSInteger)minVal {
    return self->_minVal;
}

// [0x4b31b0..0x4b31bc]
- (void)setMinVal:(NSInteger)minVal {
    self->_minVal = minVal;
    return;
}

// [0x4b31bc..0x4b31c8]
- (NSInteger)maxVal {
    return self->_maxVal;
}

// [0x4b31c8..0x4b31d4]
- (void)setMaxVal:(NSInteger)maxVal {
    self->_maxVal = maxVal;
    return;
}

// [0x4b31d4..0x4b31e0]
- (NSInteger)defaultVal {
    return self->_defaultVal;
}

// [0x4b31e0..0x4b31ec]
- (void)setDefaultVal:(NSInteger)defaultVal {
    self->_defaultVal = defaultVal;
    return;
}

// [0x4b31ec..0x4b31f8]
- (NSInteger)currentVal {
    return self->_currentVal;
}

// [0x4b31f8..0x4b3204]
- (void)setCurrentVal:(NSInteger)currentVal {
    self->_currentVal = currentVal;
    return;
}

// [0x4b3204..0x4b3210]
- (id /* block */)onLiveChange {
    return self->_onLiveChange;
}

// [0x4b3210..0x4b321c]
- (void)setOnLiveChange:(id /* block */)onLiveChange {
    self->_onLiveChange = onLiveChange;
    return;
}

// [0x4b321c..0x4b3228]
- (id /* block */)onDone {
    return self->_onDone;
}

// [0x4b3228..0x4b3234]
- (void)setOnDone:(id /* block */)onDone {
    self->_onDone = onDone;
    return;
}

// [0x4b3234..0x4b3240]
- (id)dimView {
    return self->_dimView;
}

// [0x4b3240..0x4b326c]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x4b326c..0x4b3278]
- (id)panelView {
    return self->_panelView;
}

// [0x4b3278..0x4b32a4]
- (void)setPanelView:(id)panelView {
    self->_panelView = panelView;
    return;
}

// [0x4b32a4..0x4b32b0]
- (id)valuePillBtn {
    return self->_valuePillBtn;
}

// [0x4b32b0..0x4b32dc]
- (void)setValuePillBtn:(id)valuePillBtn {
    self->_valuePillBtn = valuePillBtn;
    return;
}

// [0x4b32dc..0x4b32e8]
- (id)rulerSlider {
    return self->_rulerSlider;
}

// [0x4b32e8..0x4b3314]
- (void)setRulerSlider:(id)rulerSlider {
    self->_rulerSlider = rulerSlider;
    return;
}

// [0x4b3314..0x4b3320]
- (double)panelHeight {
    return self->_panelHeight;
}

// [0x4b3320..0x4b332c]
- (void)setPanelHeight:(double)panelHeight {
    self->_panelHeight = panelHeight;
    return;
}

// [0x4b332c..0x4b3370]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
