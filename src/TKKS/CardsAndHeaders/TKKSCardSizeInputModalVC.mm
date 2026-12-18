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
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x11e80c..0x11e878] // Refs: UIView
DYVal hook_or_fn_0x11e80c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return arg0[0x20];
}

// [0x11e878..0x11e894]
DYVal hook_or_fn_0x11e878(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardSizeInputModalVC")), @selector(viewDidLoad));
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
    r11 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleCancel));
    r12 = DYMsg(self->_dimView, @selector(addGestureRecognizer:), r11);
    r13 = DYMsg(self, @selector(view));
    r14 = DYMsg(r13, @selector(addSubview:), self->_dimView);
    r15 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_cardView = r15;
    r16 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r17 = DYMsg(self->_cardView, @selector(setBackgroundColor:), r16);
    r18 = DYMsg(self->_cardView, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 22);
    r20 = DYMsg(self->_cardView, @selector(layer));
    r21 = DYMsg(r20, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r22 = DYMsg(self->_cardView, @selector(layer));
    r23 = DYMsg(r22, @selector(setBorderWidth:), 0.5);
    r24 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r25 = DYMsg(r24, @selector(CGColor));
    r26 = DYMsg(self->_cardView, @selector(layer));
    r27 = DYMsg(r26, @selector(setBorderColor:), r25);
    r28 = DYMsg(self, @selector(view));
    r29 = DYMsg(r28, @selector(addSubview:), self->_cardView);
    r30 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r31 = DYMsg(self, @selector(modalTitle));
    r32 = DYMsg(r30, @selector(setText:), ((r31 == 0) ? DYVal(@"调整外置卡尺寸" ) : DYVal(r31)));
    r33 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r31 == 0) ? DYVal(@"调整外置卡尺寸" ) : DYVal(r31)), @selector(handleCancel));
    r34 = DYMsg(r30, @selector(setFont:), r33);
    r35 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r36 = DYMsg(r30, @selector(setTextColor:), r35);
    r37 = DYMsg(r30, @selector(setTextAlignment:), 1);
    r38 = DYMsg(r30, @selector(setTag:), 101);
    r39 = DYMsg(self->_cardView, @selector(addSubview:), r30);
    r40 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r41 = DYMsg(r40, @selector(setText:), @"高度填 0 为自适应高度，宽度百分比范围 50~100");
    r42 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"高度填 0 为自适应高度，宽度百分比范围 50~100", @selector(handleCancel));
    r43 = DYMsg(r40, @selector(setFont:), r42);
    r44 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r45 = DYMsg(r40, @selector(setTextColor:), r44);
    r46 = DYMsg(r40, @selector(setTextAlignment:), 1);
    r47 = DYMsg(r40, @selector(setNumberOfLines:), 0);
    r48 = DYMsg(r40, @selector(setTag:), 102);
    r49 = DYMsg(self->_cardView, @selector(addSubview:), r40);
    r50 = DYMsg(self, @selector(initialHeight));
    r51 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f");
    r52 = DYMsg(self, @selector(makeInputFieldWithPlaceholder:text:), @"高度（如 180，0 = 自动）", r51);
    self->_heightField = r52;
    r53 = DYMsg(self->_cardView, @selector(addSubview:), self->_heightField);
    r54 = DYMsg(self, @selector(initialWidthPercent));
    r55 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f");
    r56 = DYMsg(self, @selector(makeInputFieldWithPlaceholder:text:), @"宽度百分比（50 ~ 100）", r55);
    self->_widthField = r56;
    r57 = DYMsg(self->_cardView, @selector(addSubview:), self->_widthField);
    r58 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r59 = DYMsg(r58, @selector(setTitle:forState:), @"保存", 0);
    r60 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r61 = DYMsg(r58, @selector(setTitleColor:forState:), r60, 0);
    r62 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r63 = DYMsg(r58, @selector(setBackgroundColor:), r62);
    r64 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r62, 0);
    r65 = DYMsg(r58, @selector(titleLabel));
    r66 = DYMsg(r65, @selector(setFont:), r64);
    r67 = DYMsg(r58, @selector(layer));
    r68 = DYMsg(r67, @selector(setCornerRadius:), 14);
    r69 = DYMsg(r58, @selector(layer));
    r70 = DYMsg(r69, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r71 = DYMsg(r58, @selector(addTarget:action:forControlEvents:), self, @selector(handleSave), 64);
    r72 = DYMsg(r58, @selector(setTag:), 103);
    r73 = DYMsg(self->_cardView, @selector(addSubview:), r58);
    r74 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r75 = DYMsg(r74, @selector(setTitle:forState:), @"取消", 0);
    r76 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r77 = DYMsg(r74, @selector(setTitleColor:forState:), r76, 0);
    r78 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r79 = DYMsg(r74, @selector(setBackgroundColor:), r78);
    r80 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r78, 0);
    r81 = DYMsg(r74, @selector(titleLabel));
    r82 = DYMsg(r81, @selector(setFont:), r80);
    r83 = DYMsg(r74, @selector(layer));
    r84 = DYMsg(r83, @selector(setCornerRadius:), 14);
    r85 = DYMsg(r74, @selector(layer));
    r86 = DYMsg(r85, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r87 = DYMsg(r74, @selector(addTarget:action:forControlEvents:), self, @selector(handleCancel), 64);
    r88 = DYMsg(r74, @selector(setTag:), 104);
    r89 = DYMsg(self->_cardView, @selector(addSubview:), r74);
    return;
}

// [0x11edf4..0x11ef30]
- (id)makeInputFieldWithPlaceholder:(id)placeholder text:(id)text {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsg(objc_getClass("UITextField"), @selector(new));
    r2 = DYMsg(r1, @selector(setKeyboardType:), 4);
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r6 = DYMsg(r1, @selector(setTextColor:), r5);
    r7 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r5, text);
    r8 = DYMsg(r1, @selector(setFont:), r7);
    r9 = DYMsg(r1, @selector(setPlaceholder:), placeholder);
    r10 = DYMsg(r1, @selector(setText:), text);
    r11 = DYMsg(r1, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerRadius:), 12);
    r13 = DYMsg(r1, @selector(layer));
    r14 = DYMsg(r13, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r15 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 14, 1));
    r16 = DYMsg(r1, @selector(setLeftView:), r15);
    r17 = DYMsg(r1, @selector(setLeftViewMode:), 3);
    r18 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 14, 1));
    r19 = DYMsg(r1, @selector(setRightView:), r18);
    r20 = DYMsg(r1, @selector(setRightViewMode:), 3);
    return r1;
}

// [0x11ef30..0x11f114]
- (void)viewDidLayoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    double d10 = 0.0, d13 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCardSizeInputModalVC")), @selector(viewDidLayoutSubviews));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, @selector(viewDidLayoutSubviews));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, @selector(viewDidLayoutSubviews));
    r8 = DYMsg(self->_cardView, @selector(viewWithTag:), 101);
    r9 = DYMsg(self->_cardView, @selector(viewWithTag:), 102);
    r10 = DYMsg(self->_cardView, @selector(viewWithTag:), 103);
    r11 = DYMsg(self->_cardView, @selector(viewWithTag:), 104);
    r12 = DYMsg(r8, @selector(setFrame:), CGRectMake(20, 22, 336, 24));
    r13 = DYMsg(r9, @selector(sizeThatFits:), 104);
    r14 = DYMsg(r9, @selector(setFrame:), CGRectMake(20, 18, 336, 24));
    r15 = DYMsg(self->_heightField, @selector(setFrame:), CGRectMake(20, 18, 336, 24));
    r16 = DYMsg(self->_widthField, @selector(setFrame:), CGRectMake(20, 18, 336, 24));
    r17 = DYMsg(r10, @selector(setFrame:), CGRectMake(20, 18, 336, 46));
    r18 = DYMsg(r11, @selector(setFrame:), CGRectMake(20, 18, 336, 42));
    r19 = DYMsg(self->_cardView, @selector(setFrame:), CGRectMake(((d8 - d10) * 0.5), ((d9 - ((((((d13 + 16) + 54) + 54) + 60) + 56) + 62)) * 0.42), 0.42, ((((((d13 + 16) + 54) + 54) + 60) + 56) + 62)));
    return;
}

// [0x11f114..0x11f1c8]
- (void)handleSave {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    r1 = DYMsg(self->_heightField, @selector(text));
    r2 = DYMsg(r1, @selector(doubleValue));
    r3 = DYMsg(self->_widthField, @selector(text));
    r4 = DYMsg(r3, @selector(doubleValue));
    r5 = DYMsg(self, @selector(onSave));
    r6 = DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, &local_0x8);
    return;
}

// [0x11f1c8..0x11f1cc]
- (void)handleCancel {
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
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


@end
