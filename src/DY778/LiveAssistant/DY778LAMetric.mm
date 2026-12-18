// ============================================================================
//  DY778LAMetric.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAMetric : UIStackView
//  Layout    : Binary Class @ 0x885570 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 13 methods, 1 helper/hook funcs
//  Class Refs: NSArray, NSLayoutConstraint, UIActivityIndicatorView, UIColor, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2c3f64..0x2c3fcc]
DYVal hook_or_fn_0x2c3f64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(resolvedColorWithTraitCollection:), arg1);
    r2 = DYMsg(arg1, @selector(userInterfaceStyle));
    r3 = DYMsg(r1, @selector(colorWithAlphaComponent:), arg1);
    return r3;
}

#pragma mark - @implementation DY778LAMetric

@implementation DY778LAMetric

// [0x2c3858..0x2c3bf4]
- (id)initWithTitle:(id)title tint:(id)tint {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x40, local_0xa8;
    DYVal stack_chk_guard, v29;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAMetric")), @selector(initWithFrame:), CGRectMake(title, tint, d2, d3));
    if (!r1) goto label_0x2c3bc8;
    r2 = DYMsg(r1, @selector(setAxis:), 1);
    r3 = DYMsg(r1, @selector(setSpacing:), 1);
    r4 = DYMsg(r1, @selector(setLayoutMarginsRelativeArrangement:), 1);
    r5 = DYMsg(r1, @selector(setInsetsLayoutMarginsFromSafeArea:), 0);
    r6 = DYMsg(r1, @selector(setLayoutMargins:), 0);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), &local_0xa8);
    r8 = DYMsg(r1, @selector(setBackgroundColor:), r7);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r10 = hook_or_fn_0x2bf874(r9, 0, r7, tint);
    ((DY778LAMetric *)(id)DYVal(r1))->_caption = r10;
    r11 = DYMsg(((DY778LAMetric *)(id)DYVal(r1))->_caption, @selector(setText:), title);
    r12 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 100);
    ((DY778LAMetric *)(id)DYVal(r1))->_spinner = r12;
    r13 = DYMsg(((DY778LAMetric *)(id)DYVal(r1))->_spinner, @selector(setColor:), tint);
    r14 = DYMsg(((DY778LAMetric *)(id)DYVal(r1))->_spinner, @selector(setHidesWhenStopped:), 1);
    r15 = DYCallSDK(CGAffineTransformMakeScale, r14, 0, 1, tint);
    r16 = DYMsg(((DY778LAMetric *)(id)DYVal(r1))->_spinner, @selector(setTransform:), &local_0x40);
    r17 = DYMsg(((DY778LAMetric *)(id)DYVal(r1))->_spinner, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r18 = DYMsg(objc_getClass("UIView"), @selector(new));
    r19 = DYMsg(r18, @selector(addSubview:), ((DY778LAMetric *)(id)DYVal(r1))->_spinner);
    r20 = DYMsg(r18, @selector(widthAnchor));
    r21 = DYMsg(r20, @selector(constraintEqualToConstant:), ((DY778LAMetric *)(id)DYVal(r1))->_spinner);
    r22 = DYMsg(r18, @selector(heightAnchor));
    r23 = DYMsg(r22, @selector(constraintEqualToConstant:), ((DY778LAMetric *)(id)DYVal(r1))->_spinner);
    r24 = DYMsg(((DY778LAMetric *)(id)DYVal(r1))->_spinner, @selector(centerXAnchor));
    r25 = DYMsg(r18, @selector(centerXAnchor));
    r26 = DYMsg(r24, @selector(constraintEqualToAnchor:), r25);
    r27 = DYMsg(((DY778LAMetric *)(id)DYVal(r1))->_spinner, @selector(centerYAnchor));
    r28 = DYMsg(r18, @selector(centerYAnchor));
    r29 = DYMsg(r27, @selector(constraintEqualToAnchor:), r28);
    r30 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 4);
    r31 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r30);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r33 = hook_or_fn_0x2bf874(r32, 1, r30, 4);
    ((DY778LAMetric *)(id)DYVal(r1))->_value = r33;
    r34 = DYMsg(((DY778LAMetric *)(id)DYVal(r1))->_value, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r35 = DYMsg(((DY778LAMetric *)(id)DYVal(r1))->_value, @selector(setMinimumScaleFactor:), 1);
    r36 = DYMsg(((DY778LAMetric *)(id)DYVal(r1))->_value, @selector(setContentCompressionResistancePriority:forAxis:), 0, 4);
    r37 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa0), 2);
    r38 = hook_or_fn_0x2bf950(r37, 0, (v29 - 0xa0), 2);
    r39 = DYMsg(r1, @selector(addArrangedSubview:), r38);
    r40 = DYMsg(r1, @selector(addArrangedSubview:), ((DY778LAMetric *)(id)DYVal(r1))->_value);
    r41 = DYMsg(r1, @selector(setIsAccessibilityElement:), 0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2c3bf0;
    return r1;

label_0x2c3bf0: ;

label_0x2c3bc8: ;
    return (id)DYVal();
}

// [0x2c3bf4..0x2c3c40]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAMetric")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetHeight, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), (d0 * 0.5));
    return;
}

// [0x2c3c40..0x2c3d84]
- (void)setDisplay:(id)display loading:(BOOL)loading {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0;
    r1 = DYMsg(self, @selector(setLoading:), loading);
    r2 = DYMsg(self, @selector(value));
    r3 = DYMsg(display, @selector(length));
    r4 = hook_or_fn_0x2bf78c(r2, ((r3 == 0) ? ((loading != 0) ? DYVal(@"获取中" ) : DYVal(@"—")) : display), loading, loading);
    r5 = DYMsg(display, @selector(length));
    if (!r5) goto label_0x2c3cc8;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    goto label_0x2c3cd4;

label_0x2c3cc8: ;
    r7 = DYMsg(v0, @selector(tertiaryLabelColor));
    r8 = DYMsg(self, @selector(value));
    r9 = DYMsg(r8, @selector(setTextColor:), r7);
    if (!loading) goto label_0x2c3d28;
    r10 = DYMsg(self, @selector(window));
    if (!r10) goto label_0x2c3d28;
    r11 = DYMsg(self, @selector(spinner));
    r12 = DYMsg(r11, @selector(startAnimating));
    goto label_0x2c3d3c;

label_0x2c3d28: ;
    r13 = DYMsg(self, @selector(spinner));
    r14 = DYMsg(r13, @selector(stopAnimating));
    r15 = DYMsg(self, @selector(value));
    if (!loading) goto label_0x2c3d68;
    r16 = DYMsg(display, @selector(length));
    goto label_0x2c3d6c;

label_0x2c3d68: ;

label_0x2c3d6c: ;
    r17 = hook_or_fn_0x2bf654(r15);
    return;

label_0x2c3cd4: ;
label_0x2c3d3c: ;
    return;
}

// [0x2c3d84..0x2c3e78]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAMetric")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x2c3de4;
    r3 = DYMsg(self, @selector(loading));
    if (!r3) goto label_0x2c3de4;
    r4 = DYMsg(self, @selector(spinner));
    r5 = DYMsg(r4, @selector(startAnimating));
    goto label_0x2c3df8;

label_0x2c3de4: ;
    r6 = DYMsg(self, @selector(spinner));
    r7 = DYMsg(r6, @selector(stopAnimating));
    r8 = DYMsg(self, @selector(value));
    r9 = DYMsg(self, @selector(loading));
    if (!r9) goto label_0x2c3e54;
    r10 = DYMsg(self, @selector(value));
    r11 = DYMsg(r10, @selector(text));
    r12 = DYMsg(r11, @selector(isEqual:), @"获取中");
    goto label_0x2c3e58;

label_0x2c3e54: ;

label_0x2c3e58: ;
    r13 = hook_or_fn_0x2bf654(r8);
    if (!r9) goto label_0x2c3e6c;
    return;

label_0x2c3df8: ;
label_0x2c3e6c: ;
    return;
}

// [0x2c3e78..0x2c3e84]
- (id)caption {
    return self->_caption;
}

// [0x2c3e84..0x2c3eb0]
- (void)setCaption:(id)caption {
    self->_caption = caption;
    return;
}

// [0x2c3eb0..0x2c3ebc]
- (id)value {
    return self->_value;
}

// [0x2c3ebc..0x2c3ee8]
- (void)setValue:(id)value {
    self->_value = value;
    return;
}

// [0x2c3ee8..0x2c3ef4]
- (id)spinner {
    return self->_spinner;
}

// [0x2c3ef4..0x2c3f20]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x2c3f20..0x2c3f2c]
- (BOOL)loading {
    return self->_loading;
}

// [0x2c3f2c..0x2c3f38]
- (void)setLoading:(BOOL)loading {
    self->_loading = loading;
    return;
}


@end
