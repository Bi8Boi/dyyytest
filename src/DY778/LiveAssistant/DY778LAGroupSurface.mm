// ============================================================================
//  DY778LAGroupSurface.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAGroupSurface : UIView
//  Layout    : Binary Class @ 0x8852a0 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 9 methods, 3 helper/hook funcs
//  Class Refs: DAITheme, NSArray, NSLayoutConstraint, UIColor, UIFont, UIFontMetrics, UILabel, UIStackView (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2bf86c..0x2bf874]
DYVal hook_or_fn_0x2bf86c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0, @selector(setText:), arg2);
}

// [0x2bf874..0x2bf950] // Refs: UIFont, UIFontMetrics, UILabel
DYVal hook_or_fn_0x2bf874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v2, v3, v30;
    double d8 = 0.0;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(new));
    if (!(arg1 & 1)) goto label_0x2bf8d4;
    r2 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), v30, arg3);
    goto label_0x2bf8e0;

label_0x2bf8d4: ;
    r3 = DYMsg(v0, @selector(systemFontOfSize:weight:), v2, v3);

label_0x2bf8e0: ;
    r4 = DYMsg(objc_getClass("UIFontMetrics"), @selector(metricsForTextStyle:), (*((d8 >= 16) ? DYVal(UIFontTextStyleHeadline ) : DYVal(UIFontTextStyleFootnote))));
    r5 = DYMsg(r4, @selector(scaledFontForFont:), v0);
    r6 = DYMsg(r1, @selector(setFont:), r5);
    r7 = DYMsg(r1, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r8 = DYMsg(r1, @selector(setTextColor:), arg0);
    return r1;
}

// [0x2bf950..0x2bf9c0] // Refs: UIStackView
DYVal hook_or_fn_0x2bf950(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), arg0);
    r2 = DYMsg(r1, @selector(setAxis:), arg1);
    r3 = DYMsg(r1, @selector(setSpacing:), arg1);
    if ((arg1 & 1)) goto label_0x2bf9b4;
    r4 = DYMsg(r1, @selector(setAlignment:), 3);

label_0x2bf9b4: ;
    return r1;
}

#pragma mark - @implementation DY778LAGroupSurface

@implementation DY778LAGroupSurface

// [0x2bf9c0..0x2bfd5c]
- (id)initIn:(id)initIn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x38, local_0x58;
    DYVal stack_chk_guard, v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAGroupSurface")), @selector(initWithFrame:), CGRectMake(initIn, d1, d2, d3));
    if (!r1) goto label_0x2bfd40;
    r2 = DYMsg(r1, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(r1, @selector(layer));
    r6 = DYMsg(r5, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r7 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r8 = DYMsg(initIn, @selector(addSubview:), r1);
    r9 = DYMsg(r1, @selector(topAnchor));
    r10 = DYMsg(initIn, @selector(topAnchor));
    r11 = DYMsg(r9, @selector(constraintEqualToAnchor:constant:), r10, v3);
    ((DY778LAGroupSurface *)(id)DYVal(r1))->_topInset = r11;
    r12 = DYMsg(r1, @selector(bottomAnchor));
    r13 = DYMsg(initIn, @selector(bottomAnchor));
    r14 = DYMsg(r12, @selector(constraintEqualToAnchor:constant:), r13, v3);
    ((DY778LAGroupSurface *)(id)DYVal(r1))->_bottomInset = r14;
    r15 = DYMsg(r1, @selector(leadingAnchor));
    r16 = DYMsg(initIn, @selector(leadingAnchor));
    r17 = DYMsg(r15, @selector(constraintEqualToAnchor:constant:), r16, v3);
    r18 = DYMsg(r1, @selector(trailingAnchor));
    r19 = DYMsg(initIn, @selector(trailingAnchor));
    r20 = DYMsg(r18, @selector(constraintEqualToAnchor:constant:), r19, v3);
    r21 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 4);
    r22 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r21);
    r23 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DY778LAGroupSurface *)(id)DYVal(r1))->_divider = r23;
    r24 = DYMsg(((DY778LAGroupSurface *)(id)DYVal(r1))->_divider, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r25 = DYMsg(objc_getClass("UIColor"), @selector(separatorColor));
    r26 = DYMsg(r25, @selector(colorWithAlphaComponent:), 0);
    r27 = DYMsg(((DY778LAGroupSurface *)(id)DYVal(r1))->_divider, @selector(setBackgroundColor:), r26);
    r28 = DYMsg(r1, @selector(addSubview:), ((DY778LAGroupSurface *)(id)DYVal(r1))->_divider);
    r29 = DYMsg(((DY778LAGroupSurface *)(id)DYVal(r1))->_divider, @selector(leadingAnchor));
    r30 = DYMsg(r1, @selector(leadingAnchor));
    r31 = DYMsg(r29, @selector(constraintEqualToAnchor:constant:), r30, 4);
    r32 = DYMsg(((DY778LAGroupSurface *)(id)DYVal(r1))->_divider, @selector(trailingAnchor));
    r33 = DYMsg(r1, @selector(trailingAnchor));
    r34 = DYMsg(r32, @selector(constraintEqualToAnchor:constant:), r33, 4);
    r35 = DYMsg(((DY778LAGroupSurface *)(id)DYVal(r1))->_divider, @selector(bottomAnchor));
    r36 = DYMsg(r1, @selector(bottomAnchor));
    r37 = DYMsg(r35, @selector(constraintEqualToAnchor:), r36);
    r38 = DYMsg(((DY778LAGroupSurface *)(id)DYVal(r1))->_divider, @selector(heightAnchor));
    r39 = DYMsg(r38, @selector(constraintEqualToConstant:), r36);
    r40 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x38, 4);
    r41 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r40);
    r42 = DYMsg(r1, @selector(setGrouped:last:), 0, 1);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2bfd58;
    return r1;

label_0x2bfd58: ;

label_0x2bfd40: ;
    return (id)DYVal();
}

// [0x2bfd5c..0x2bfe3c]
- (void)setGrouped:(BOOL)grouped last:(BOOL)last {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(topInset));
    r2 = DYMsg(r1, @selector(setConstant:), grouped);
    r3 = DYMsg(self, @selector(bottomInset));
    r4 = DYMsg(r3, @selector(setConstant:), grouped);
    r5 = DYMsg(self, @selector(layer));
    r6 = DYMsg(r5, @selector(setCornerRadius:), 20);
    r7 = DYMsg(self, @selector(layer));
    r8 = DYMsg(r7, @selector(setMaskedCorners:), ((grouped != 0) ? DYVal(12 ) : DYVal(15)));
    r9 = DYMsg(self, @selector(divider));
    r10 = DYMsg(r9, @selector(setHidden:), ((grouped != 0) ? DYVal(12 ) : DYVal(15)));
    return;
}

// [0x2bfe3c..0x2bfe48]
- (id)topInset {
    return self->_topInset;
}

// [0x2bfe48..0x2bfe74]
- (void)setTopInset:(id)topInset {
    self->_topInset = topInset;
    return;
}

// [0x2bfe74..0x2bfe80]
- (id)bottomInset {
    return self->_bottomInset;
}

// [0x2bfe80..0x2bfeac]
- (void)setBottomInset:(id)bottomInset {
    self->_bottomInset = bottomInset;
    return;
}

// [0x2bfeac..0x2bfeb8]
- (id)divider {
    return self->_divider;
}

// [0x2bfeb8..0x2bfee4]
- (void)setDivider:(id)divider {
    self->_divider = divider;
    return;
}


@end
