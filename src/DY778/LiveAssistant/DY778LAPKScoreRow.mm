// ============================================================================
//  DY778LAPKScoreRow.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPKScoreRow : UIView
//  Layout    : Binary Class @ 0x885700 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 15 methods, 0 helper/hook funcs
//  Class Refs: DAITheme, NSArray, UIColor, UIFont, UIFontMetrics, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LAPKScoreRow

@implementation DY778LAPKScoreRow

// [0x2c7cb4..0x2c7fe0]
- (id)initWithTeam:(BOOL)team {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal stack_chk_guard, v0, v2, v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKScoreRow")), @selector(initWithFrame:), CGRectMake(team, d1, d2, d3));
    if (!r1) goto label_0x2c7fac;
    r2 = DYMsg(r1, @selector(setIsAccessibilityElement:), 1);
    r3 = hook_or_fn_0x2c6a7c(r2, @selector(initWithFrame:), 1);
    ((DY778LAPKScoreRow *)(id)DYVal(r1))->_rank = r3;
    r4 = hook_or_fn_0x2c236c(((DY778LAPKScoreRow *)(id)DYVal(r1))->_rank, @selector(initWithFrame:), 1);
    ((DY778LAPKScoreRow *)(id)DYVal(r1))->_avatar = r4;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r6 = hook_or_fn_0x2bf874(r5, 0, 1);
    ((DY778LAPKScoreRow *)(id)DYVal(r1))->_name = r6;
    r7 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_name, @selector(setNumberOfLines:), 2);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r9 = hook_or_fn_0x2bf874(r8, 1, 2);
    ((DY778LAPKScoreRow *)(id)DYVal(r1))->_value = r9;
    r10 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_value, @selector(setNumberOfLines:), 0);
    r11 = DYMsg(objc_getClass("UIFontMetrics"), @selector(metricsForTextStyle:), DYVal(UIFontTextStyleCaption1));
    r12 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), DYVal(UIFontTextStyleCaption1), v3);
    r13 = DYMsg(r11, @selector(scaledFontForFont:maximumPointSize:), r12, v3);
    r14 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_value, @selector(setFont:), r13);
    r15 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_value, @selector(setLineBreakMode:), 1);
    r16 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_value, @selector(setTextAlignment:), 1);
    r17 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DY778LAPKScoreRow *)(id)DYVal(r1))->_valuePill = r17;
    r18 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_valuePill, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    if (!team) goto label_0x2c7e58;
    r20 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    goto label_0x2c7e68;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(systemIndigoColor));

label_0x2c7e68: ;
    r22 = DYMsg(v0, @selector(colorWithAlphaComponent:), v2);
    r23 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_valuePill, @selector(setBackgroundColor:), r22);
    r24 = hook_or_fn_0x2c021c(((DY778LAPKScoreRow *)(id)DYVal(r1))->_value, ((DY778LAPKScoreRow *)(id)DYVal(r1))->_valuePill, r22);
    r25 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_name, @selector(setContentCompressionResistancePriority:forAxis:), 0, v3);
    r26 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_name, @selector(setContentHuggingPriority:forAxis:), 0, v3);
    r27 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_rank, @selector(setContentCompressionResistancePriority:forAxis:), 0, v3);
    r28 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_value, @selector(setContentHuggingPriority:forAxis:), 0, v3);
    r29 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_value, @selector(setContentCompressionResistancePriority:forAxis:), 0, v3);
    if (!(team & 1)) goto label_0x2c7f00;
    goto label_0x2c7f1c;

label_0x2c7f1c: ;
    r30 = DYMsg(v0, @selector(arrayWithObjects:count:), v2, v3);
    r31 = hook_or_fn_0x2bf950(r30, 0);
    r32 = hook_or_fn_0x2c021c(r31, r1);
    r33 = DYMsg(((DY778LAPKScoreRow *)(id)DYVal(r1))->_valuePill, @selector(widthAnchor));
    r34 = DYMsg(r1, @selector(widthAnchor));
    r35 = DYMsg(r33, @selector(constraintLessThanOrEqualToAnchor:multiplier:), r34, v3);
    r36 = DYMsg(r35, @selector(setActive:), 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2c7fdc;
    return r1;

label_0x2c7fdc: ;

label_0x2c7e58: ;
label_0x2c7f00: ;
label_0x2c7fac: ;
    return (id)DYVal();
}

// [0x2c7fe0..0x2c8064]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKScoreRow")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(valuePill));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, @selector(layoutSubviews));
    r5 = DYMsg(self, @selector(valuePill));
    r6 = DYMsg(r5, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerRadius:), 20);
    return;
}

// [0x2c8064..0x2c8070]
- (id)rank {
    return self->_rank;
}

// [0x2c8070..0x2c809c]
- (void)setRank:(id)rank {
    self->_rank = rank;
    return;
}

// [0x2c809c..0x2c80a8]
- (id)name {
    return self->_name;
}

// [0x2c80a8..0x2c80d4]
- (void)setName:(id)name {
    self->_name = name;
    return;
}

// [0x2c80d4..0x2c80e0]
- (id)value {
    return self->_value;
}

// [0x2c80e0..0x2c810c]
- (void)setValue:(id)value {
    self->_value = value;
    return;
}

// [0x2c810c..0x2c8118]
- (id)avatar {
    return self->_avatar;
}

// [0x2c8118..0x2c8144]
- (void)setAvatar:(id)avatar {
    self->_avatar = avatar;
    return;
}

// [0x2c8144..0x2c8150]
- (id)valuePill {
    return self->_valuePill;
}

// [0x2c8150..0x2c817c]
- (void)setValuePill:(id)valuePill {
    self->_valuePill = valuePill;
    return;
}

// [0x2c817c..0x2c8188]
- (id)uid {
    return self->_uid;
}

// [0x2c8188..0x2c8194]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}


@end
