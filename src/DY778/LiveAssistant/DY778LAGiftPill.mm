// ============================================================================
//  DY778LAGiftPill.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAGiftPill : UIView
//  Layout    : Binary Class @ 0x884df0 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 5 methods, 3 helper/hook funcs
//  Class Refs: NSArray, NSLayoutConstraint, NSMutableDictionary, NSNumber, UIFont, UIFontMetrics, UILabel
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x29c24c..0x29c330] // Refs: NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x29c24c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r2 = hook_or_fn_0x29c0a4(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r3) goto label_0x29c30c;

label_0x29c294: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x29c2a4;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"key");
    r6 = hook_or_fn_0x29c0fc(r5, @"key");
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r6);
    r8 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"key");
    r9 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r7, r8);
    if ((0 + 1) < r3) goto label_0x29c298;
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r10) goto label_0x29c294;
    r11 = DYMsg(r1, @selector(copy));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x29c32c;
    return r11;

label_0x29c32c: ;

label_0x29c298: ;
label_0x29c2a4: ;
label_0x29c30c: ;
    return (DYVal)DYVal();
}

// [0x29c4a0..0x29c574] // Refs: UIFont, UIFontMetrics, UILabel
DYVal hook_or_fn_0x29c4a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0, v2, v3, v30;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(new));
    if (!(arg1 & 1)) goto label_0x29c504;
    r2 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), v30, arg3);
    goto label_0x29c510;

label_0x29c504: ;
    r3 = DYMsg(v0, @selector(systemFontOfSize:weight:), v2, v3);

label_0x29c510: ;
    r4 = DYMsg(objc_getClass("UIFontMetrics"), @selector(metricsForTextStyle:), DYVal(UIFontTextStyleBody));
    r5 = DYMsg(r4, @selector(scaledFontForFont:), v0);
    r6 = DYMsg(r1, @selector(setFont:), r5);
    r7 = DYMsg(r1, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r8 = DYMsg(r1, @selector(setTextColor:), arg0);
    r9 = DYMsg(r1, @selector(setNumberOfLines:), 0);
    return r1;
}

// [0x29c574..0x29c724] // Refs: NSArray, NSLayoutConstraint
DYVal hook_or_fn_0x29c574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x28;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg0, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r2 = DYMsg(arg1, @selector(addSubview:), arg0);
    r3 = DYMsg(arg0, @selector(leadingAnchor));
    r4 = DYMsg(arg1, @selector(leadingAnchor));
    r5 = DYMsg(r3, @selector(constraintEqualToAnchor:constant:), r4, arg3);
    r6 = DYMsg(arg0, @selector(trailingAnchor));
    r7 = DYMsg(arg1, @selector(trailingAnchor));
    r8 = DYMsg(r6, @selector(constraintEqualToAnchor:constant:), r7, arg3);
    r9 = DYMsg(arg0, @selector(topAnchor));
    r10 = DYMsg(arg1, @selector(topAnchor));
    r11 = DYMsg(r9, @selector(constraintEqualToAnchor:constant:), r10, arg3);
    r12 = DYMsg(arg0, @selector(bottomAnchor));
    r13 = DYMsg(arg1, @selector(bottomAnchor));
    r14 = DYMsg(r12, @selector(constraintEqualToAnchor:constant:), r13, arg3);
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 4);
    r16 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r15);
    if (stack_chk_guard != stack_chk_guard) goto label_0x29c720;
    return r3;

label_0x29c720: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAGiftPill

@implementation DY778LAGiftPill

// [0x29c330..0x29c3fc]
- (id)initWithColor:(id)color {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAGiftPill")), @selector(initWithFrame:), CGRectMake(color, d1, d2, d3));
    if (!r1) goto label_0x29c3ec;
    r2 = DYMsg(color, @selector(colorWithAlphaComponent:), color);
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r6 = hook_or_fn_0x29c4a0(color, 1, DYVal(kCACornerCurveContinuous));
    ((DY778LAGiftPill *)(id)DYVal(r1))->_label = r6;
    r7 = DYMsg(((DY778LAGiftPill *)(id)DYVal(r1))->_label, @selector(setTextAlignment:), 1);
    r8 = DYMsg(((DY778LAGiftPill *)(id)DYVal(r1))->_label, @selector(setLineBreakMode:), 1);
    r9 = hook_or_fn_0x29c574(((DY778LAGiftPill *)(id)DYVal(r1))->_label, r1, 1);
    return r1;

label_0x29c3ec: ;
    return (id)DYVal();
}

// [0x29c3fc..0x29c45c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAGiftPill")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetHeight, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerRadius:), (d0 * 0.5));
    return;
}

// [0x29c45c..0x29c468]
- (id)label {
    return self->_label;
}

// [0x29c468..0x29c494]
- (void)setLabel:(id)label {
    self->_label = label;
    return;
}


@end
