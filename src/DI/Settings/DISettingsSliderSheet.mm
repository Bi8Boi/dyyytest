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
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20]->_knob, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x4b3370..0x4b33c8]
DYVal hook_or_fn_0x4b3370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYMsg(arg0[0x20], @selector(panelHeight));
    r4 = DYMsg(arg0[0x20], @selector(panelView));
    r5 = DYMsg(r4, @selector(setFrame:), CGRectMake(0.0, d1, d2, d3));
    return r4;
}

// [0x4b33c8..0x4b341c]
DYVal hook_or_fn_0x4b33c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v20;
    r1 = DYMsg(v20, @selector(dismissViewControllerAnimated:completion:), 0, &local_0x0);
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
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(impactOccurred));
    return r1;
}

// [0x4b3458..0x4b34c0] // Refs: NSString
DYVal hook_or_fn_0x4b3458(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg1, @selector(setKeyboardType:), 2);
    r2 = DYMsg(arg0[0x20], @selector(currentVal));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    r4 = DYMsg(arg1, @selector(setText:), r3);
    r5 = DYMsg(arg1, @selector(setClearButtonMode:), 1);
    return arg1;
}

#pragma mark - @implementation DISettingsSliderSheet

@implementation DISettingsSliderSheet

// [0x4b203c..0x4b2140]
- (id)initWithTitle:(id)title min:(NSInteger)min max:(NSInteger)max defaultVal:(NSInteger)defaultVal current:(NSInteger)current unit:(id)unit onLiveChange:(id /* block */)onLiveChange onDone:(id /* block */)onDone {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v21, v22;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsSliderSheet")), @selector(initWithNibName:bundle:), 0, 0);
    if (!r1) goto label_0x4b2124;
    r2 = DYMsg(title, @selector(copy));
    ((DISettingsSliderSheet *)(id)DYVal(r1))->_sheetTitle = r2;
    ((DISettingsSliderSheet *)(id)DYVal(r1))->_minVal = min;
    ((DISettingsSliderSheet *)(id)DYVal(r1))->_maxVal = max;
    ((DISettingsSliderSheet *)(id)DYVal(r1))->_defaultVal = defaultVal;
    ((DISettingsSliderSheet *)(id)DYVal(r1))->_currentVal = current;
    r3 = DYMsg(unit, @selector(copy));
    ((DISettingsSliderSheet *)(id)DYVal(r1))->_unit = ((r3 == 0) ? DYVal(@"" ) : DYVal(r3));
    r4 = DYMsg(v21, @selector(copy));
    ((DISettingsSliderSheet *)(id)DYVal(r1))->_onLiveChange = r4;
    r5 = DYMsg(v22, @selector(copy));
    ((DISettingsSliderSheet *)(id)DYVal(r1))->_onDone = r5;
    r6 = DYMsg(r1, @selector(setModalPresentationStyle:), 5);
    r7 = DYMsg(r1, @selector(setModalTransitionStyle:), 2);
    return r1;

label_0x4b2124: ;
    return (id)DYVal();
}

// [0x4b2140..0x4b2198]
- (id)formattedValue:(NSInteger)formattedValue {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(unit));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld%@");
    return r2;
}

// [0x4b2198..0x4b2284]
- (void)applyNewValue:(NSInteger)applyNewValue notify:(BOOL)notify {
    DYVal r1, r2, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, tmp3;
    r1 = DYMsg(self, @selector(maxVal));
    r2 = DYMsg(self, @selector(minVal));
    tmp3 = ((r1 < ((r2 > applyNewValue) ? DYVal(r2 ) : DYVal(applyNewValue))) ? r1 : ((r2 > applyNewValue) ? DYVal(r2 ) : DYVal(applyNewValue)));
    r4 = DYMsg(self, @selector(setCurrentVal:), tmp3);
    r5 = DYMsg(self, @selector(rulerSlider));
    r6 = DYMsg(r5, @selector(setValue:), tmp3);
    r7 = DYMsg(self, @selector(rulerSlider));
    r8 = DYMsg(r7, @selector(setNeedsLayout));
    r9 = DYMsg(self, @selector(valuePillBtn));
    r10 = DYMsg(self, @selector(formattedValue:), tmp3);
    r11 = DYMsg(r9, @selector(setTitle:forState:), r10, 0);
    if (!notify) goto label_0x4b227c;
    r12 = DYMsg(self, @selector(onLiveChange));
    if (!r12) goto label_0x4b227c;
    r13 = DYMsg(self, @selector(onLiveChange));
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsSliderSheet")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_dimView = r7;
    r8 = DYMsg(self->_dimView, @selector(setAutoresizingMask:), 18);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 18, v3);
    r10 = DYMsg(self->_dimView, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(self->_dimView, @selector(setAlpha:), 0.0);
    r12 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleDone));
    r13 = DYMsg(self->_dimView, @selector(addGestureRecognizer:), r12);
    r14 = DYMsg(self, @selector(view));
    r15 = DYMsg(r14, @selector(addSubview:), self->_dimView);
    r16 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_panelView = r16;
    r17 = hook_or_fn_0x4b177c(self->_panelView, @selector(viewDidLoad), self->_dimView, @selector(handleDone));
    r18 = DYMsg(self->_panelView, @selector(setBackgroundColor:), r17);
    r19 = DYMsg(self->_panelView, @selector(layer));
    r20 = DYMsg(r19, @selector(setCornerRadius:), 28);
    r21 = DYMsg(self->_panelView, @selector(layer));
    r22 = DYMsg(r21, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r23 = DYMsg(self->_panelView, @selector(layer));
    r24 = DYMsg(r23, @selector(setMaskedCorners:), 3);
    r25 = DYMsg(self->_panelView, @selector(layer));
    r26 = DYMsg(r25, @selector(setBorderWidth:), 0.5);
    r27 = hook_or_fn_0x4b1798(r25, @selector(viewDidLoad), 3, @selector(handleDone));
    r28 = DYMsg(r27, @selector(CGColor));
    r29 = DYMsg(self->_panelView, @selector(layer));
    r30 = DYMsg(r29, @selector(setBorderColor:), r28);
    r31 = DYMsg(self, @selector(view));
    r32 = DYMsg(r31, @selector(addSubview:), self->_panelView);
    r33 = DYMsg(self, @selector(view));
    r34 = DYMsg(r33, @selector(bounds));
    r35 = DYCallSDK(CGRectGetWidth, r34, @selector(viewDidLoad), self->_panelView, @selector(handleDone));
    r36 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r37 = DYMsg(r36, @selector(connectedScenes));
    r38 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xb0, 16);
    if (!r38) goto label_0x4b255c;

label_0x4b24e8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4b24f8;
    r39 = DYCallSDK(objc_enumerationMutation, r37);
    r40 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r40);
    if (!(r41 & 1)) goto label_0x4b2544;
    r42 = DYMsg((*DYVal(v8))[0], @selector(windows));
    r43 = DYMsg(r42, @selector(firstObject));
    r44 = DYMsg(r43, @selector(safeAreaInsets));
    if (d2 > 0.0) goto label_0x4b2568;
    if ((0 + 1) < r38) goto label_0x4b24ec;
    r45 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xb0, 16);
    if (r45) goto label_0x4b24e8;

label_0x4b255c: ;
    goto label_0x4b257c;
    r46 = DYMsg(r43, @selector(safeAreaInsets));
    r47 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((d8 + -36) * 0.5), 10, 36, 4));
    r48 = hook_or_fn_0x4b17ac(r47);
    r49 = DYMsg(r47, @selector(setBackgroundColor:), r48);
    r50 = DYMsg(r47, @selector(setAlpha:), 0.45);
    r51 = DYMsg(r47, @selector(layer));
    r52 = DYMsg(r51, @selector(setCornerRadius:), 2);
    r53 = DYMsg(self->_panelView, @selector(addSubview:), r47);
    r54 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(68, 26, 36, 24));
    r55 = DYMsg(self, @selector(sheetTitle));
    r56 = DYMsg(r54, @selector(setText:), r55);
    r57 = DYMsg(r54, @selector(setTextAlignment:), 1);
    r58 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, v3);
    r59 = DYMsg(r54, @selector(setFont:), r58);
    r60 = hook_or_fn_0x4b078c(r58, r58);
    r61 = DYMsg(r54, @selector(setTextColor:), r60);
    r62 = DYMsg(self->_panelView, @selector(addSubview:), r54);
    r63 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r64 = DYMsg(r63, @selector(setFrame:), CGRectMake((d8 + -68), 23, 52, 30));
    r65 = hook_or_fn_0x4b17cc(r64, 1);
    r66 = DYMsg(r63, @selector(setBackgroundColor:), r65);
    r67 = DYMsg(r63, @selector(layer));
    r68 = DYMsg(r67, @selector(setCornerRadius:), 15);
    r69 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r65, v3);
    r70 = DYMsg(r63, @selector(titleLabel));
    r71 = DYMsg(r70, @selector(setFont:), r69);
    r72 = DYMsg(r63, @selector(setTitle:forState:), @"重置", 0);
    r73 = hook_or_fn_0x4b079c(r72, @"重置", 0);
    r74 = DYMsg(r63, @selector(setTitleColor:forState:), r73, 0);
    r75 = DYMsg(r63, @selector(addTarget:action:forControlEvents:), self, @selector(handleReset), 64);
    r76 = DYMsg(self->_panelView, @selector(addSubview:), r63);
    r77 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r78 = DYMsg(r77, @selector(setFrame:), CGRectMake(28, 23, 38, 30));
    r79 = hook_or_fn_0x4b17cc(r78, 1, @selector(handleReset));
    r80 = DYMsg(r77, @selector(setBackgroundColor:), r79);
    r81 = DYMsg(r77, @selector(layer));
    r82 = DYMsg(r81, @selector(setCornerRadius:), 19);
    r83 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r79, @selector(handleReset));
    r84 = DYMsg(r77, @selector(titleLabel));
    r85 = DYMsg(r84, @selector(setFont:), r83);
    r86 = DYMsg(r77, @selector(setTitle:forState:), @"−", 0);
    r87 = hook_or_fn_0x4b078c(r86, @"−", 0);
    r88 = DYMsg(r77, @selector(setTitleColor:forState:), r87, 0);
    r89 = DYMsg(r77, @selector(addTarget:action:forControlEvents:), self, @selector(handleStepMinus), 64);
    r90 = DYMsg(self->_panelView, @selector(addSubview:), r77);
    r91 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r92 = DYMsg(r91, @selector(setFrame:), CGRectMake((d8 + -66), 23, 38, 30));
    r93 = hook_or_fn_0x4b17cc(r92, 1, @selector(handleStepMinus));
    r94 = DYMsg(r91, @selector(setBackgroundColor:), r93);
    r95 = DYMsg(r91, @selector(layer));
    r96 = DYMsg(r95, @selector(setCornerRadius:), 19);
    r97 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r93, @selector(handleStepMinus));
    r98 = DYMsg(r91, @selector(titleLabel));
    r99 = DYMsg(r98, @selector(setFont:), r97);
    r100 = DYMsg(r91, @selector(setTitle:forState:), @"+", 0);
    r101 = hook_or_fn_0x4b078c(r100, @"+", 0);
    r102 = DYMsg(r91, @selector(setTitleColor:forState:), r101, 0);
    r103 = DYMsg(r91, @selector(addTarget:action:forControlEvents:), self, @selector(handleStepPlus), 64);
    r104 = DYMsg(self->_panelView, @selector(addSubview:), r91);
    r105 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_valuePillBtn = r105;
    r106 = DYMsg(self->_valuePillBtn, @selector(setFrame:), CGRectMake(((d8 + -136) * 0.5), 66, 136, 46));
    r107 = hook_or_fn_0x4b17cc(r106, 1, @selector(handleStepPlus));
    r108 = DYMsg(self->_valuePillBtn, @selector(setBackgroundColor:), r107);
    r109 = DYMsg(self->_valuePillBtn, @selector(layer));
    r110 = DYMsg(r109, @selector(setCornerRadius:), 23);
    r111 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r107, @selector(handleStepPlus));
    r112 = DYMsg(self->_valuePillBtn, @selector(titleLabel));
    r113 = DYMsg(r112, @selector(setFont:), r111);
    r114 = DYMsg(self, @selector(currentVal));
    r115 = DYMsg(self, @selector(formattedValue:), r114);
    r116 = DYMsg(self->_valuePillBtn, @selector(setTitle:forState:), r115, 0);
    r117 = hook_or_fn_0x4b078c(r115, r115, 0);
    r118 = DYMsg(self->_valuePillBtn, @selector(setTitleColor:forState:), r117, 0);
    r119 = DYMsg(self->_valuePillBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleTapValueInput), 64);
    r120 = DYMsg(self->_panelView, @selector(addSubview:), self->_valuePillBtn);
    r121 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(24, 115, (d8 + -48), 14));
    r122 = DYMsg(r121, @selector(setText:), @"拖动标尺或轻点数字精确输入");
    r123 = DYMsg(r121, @selector(setTextAlignment:), 1);
    r124 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleTapValueInput));
    r125 = DYMsg(r121, @selector(setFont:), r124);
    r126 = hook_or_fn_0x4b17ac(r124, r124, @selector(handleTapValueInput));
    r127 = DYMsg(r121, @selector(setTextColor:), r126);
    r128 = DYMsg(self->_panelView, @selector(addSubview:), r121);
    r129 = DYMsg(DYMsg(objc_getClass("DIInsRulerSlider"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(14, 134, (d8 + -28), 50));
    self->_rulerSlider = r129;
    r130 = DYMsg(self, @selector(minVal));
    r131 = DYMsg(self->_rulerSlider, @selector(setMinVal:), r130);
    r132 = DYMsg(self, @selector(maxVal));
    r133 = DYMsg(self->_rulerSlider, @selector(setMaxVal:), r132);
    r134 = DYMsg(self, @selector(currentVal));
    r135 = DYMsg(self->_rulerSlider, @selector(setValue:), r134);
    *&local_0x58 = /* weak */ self;
    r136 = DYMsg(self->_rulerSlider, @selector(setOnValueChanged:), &local_0x30);
    r137 = DYMsg(self->_panelView, @selector(addSubview:), self->_rulerSlider);
    r138 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(28, 184, (d8 + -28), 16));
    r139 = DYMsg(self, @selector(minVal));
    r140 = DYMsg(self, @selector(formattedValue:), r139);
    r141 = DYMsg(r138, @selector(setText:), r140);
    r142 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), r140, @selector(handleTapValueInput));
    r143 = DYMsg(r138, @selector(setFont:), r142);
    r144 = hook_or_fn_0x4b17ac(r142, &local_0x58, r142, @selector(handleTapValueInput));
    r145 = DYMsg(r138, @selector(setTextColor:), r144);
    r146 = DYMsg(self->_panelView, @selector(addSubview:), r138);
    r147 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d8 + -118), 184, (d8 + -28), 16));
    r148 = DYMsg(self, @selector(maxVal));
    r149 = DYMsg(self, @selector(formattedValue:), r148);
    r150 = DYMsg(r147, @selector(setText:), r149);
    r151 = DYMsg(r147, @selector(setTextAlignment:), 2);
    r152 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 2, @selector(handleTapValueInput));
    r153 = DYMsg(r147, @selector(setFont:), r152);
    r154 = hook_or_fn_0x4b17ac(r152, &local_0x58, r152, @selector(handleTapValueInput));
    r155 = DYMsg(r147, @selector(setTextColor:), r154);
    r156 = DYMsg(self->_panelView, @selector(addSubview:), r147);
    r157 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r158 = DYMsg(r157, @selector(setFrame:), CGRectMake(20, 212, (d8 + -40), 48));
    r159 = hook_or_fn_0x4b07bc(0x111113, 0xf5f5f7, 1, @selector(handleTapValueInput));
    r160 = DYMsg(r157, @selector(setBackgroundColor:), r159);
    r161 = DYMsg(r157, @selector(layer));
    r162 = DYMsg(r161, @selector(setCornerRadius:), 24);
    r163 = DYMsg(r157, @selector(layer));
    r164 = DYMsg(r163, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r165 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), DYVal(kCACornerCurveContinuous), @selector(handleTapValueInput));
    r166 = DYMsg(r157, @selector(titleLabel));
    r167 = DYMsg(r166, @selector(setFont:), r165);
    r168 = DYMsg(r157, @selector(setTitle:forState:), @"应用", 0);
    r169 = hook_or_fn_0x4b07bc(16777215, 0x111113, @"应用", 0);
    r170 = DYMsg(r157, @selector(setTitleColor:forState:), r169, 0);
    r171 = DYMsg(r157, @selector(addTarget:action:forControlEvents:), self, @selector(handleDone), 64);
    r172 = DYMsg(self->_panelView, @selector(addSubview:), r157);
    self->_panelHeight = (20 + 260);
    r173 = DYMsg(self, @selector(view));
    r174 = DYMsg(r173, @selector(bounds));
    r175 = DYCallSDK(CGRectGetHeight, r174, 0x111113, r157, @selector(handleDone));
    r176 = DYMsg(self->_panelView, @selector(setFrame:), CGRectMake(0.0, 260, (d8 + -40), self->_panelHeight));
    if (stack_chk_guard != &local_0x30) goto label_0x4b2dd8;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DISettingsSliderSheet")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidAppear:), viewDidAppear);
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(viewDidAppear:), viewDidAppear);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;
}

// [0x4b2ea4..0x4b2ec8]
- (void)handleStepMinus {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4b3434(self);
    r2 = DYMsg(self, @selector(currentVal));
    DYMsg(self, @selector(applyNewValue:notify:), (r2 - 1), 1);
    return;
}

// [0x4b2ec8..0x4b2eec]
- (void)handleStepPlus {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4b3434(self);
    r2 = DYMsg(self, @selector(currentVal));
    DYMsg(self, @selector(applyNewValue:notify:), (r2 + 1), 1);
    return;
}

// [0x4b2eec..0x4b306c]
- (void)handleTapValueInput {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x18, local_0x48, local_0x50, local_0x58;
    r1 = DYMsg(self, @selector(sheetTitle));
    r2 = DYMsg(self, @selector(minVal));
    r3 = DYMsg(self, @selector(maxVal));
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"输入 %ld 到 %ld 之间的整数");
    r5 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), r1, r4, 1);
    r6 = DYMsg(r5, @selector(addTextFieldWithConfigurationHandler:), &local_0x58);
    *&local_0x50 = /* weak */ self;
    *&local_0x48 = /* weak */ r5;
    r7 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r8 = DYMsg(r5, @selector(addAction:), r7);
    r9 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"确定", 0, &local_0x18);
    r10 = DYMsg(r5, @selector(addAction:), r9);
    r11 = DYMsg(self, @selector(presentViewController:animated:completion:), r5, 1, 0);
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
    r2 = DYMsg(self, @selector(defaultVal));
    DYMsg(self, @selector(applyNewValue:notify:), r2, 1);
    return;
}

// [0x4b3094..0x4b3174]
- (void)handleDone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x38;
    DYVal v30, v5, v6;
    r1 = DYMsg(self, @selector(currentVal));
    r2 = DYMsg(self, @selector(onDone));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(bounds));
    r5 = DYCallSDK(CGRectGetWidth, r4, v30);
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectGetHeight, r7, v30);
    r9 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x38, &local_0x0, v5, v6);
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


@end
