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
    r1 = [super initWithFrame:CGRectMake(team, d1, d2, d3)];
    if (!r1) goto label_0x2c7fac;
    r2 = [(id)r1 setIsAccessibilityElement:1];
    r3 = hook_or_fn_0x2c6a7c(r2, @selector(initWithFrame:), 1);
    r1->_rank = r3;
    r4 = hook_or_fn_0x2c236c(r1->_rank, @selector(initWithFrame:), 1);
    r1->_avatar = r4;
    r5 = [UIColor labelColor];
    r6 = hook_or_fn_0x2bf874(r5, 0, 1);
    r1->_name = r6;
    r7 = [r1->_name setNumberOfLines:2];
    r8 = [UIColor labelColor];
    r9 = hook_or_fn_0x2bf874(r8, 1, 2);
    r1->_value = r9;
    r10 = [r1->_value setNumberOfLines:0];
    r11 = [UIFontMetrics metricsForTextStyle:(*UIFontTextStyleCaption1)];
    r12 = [UIFont monospacedDigitSystemFontOfSize:(*UIFontTextStyleCaption1) weight:v3];
    r13 = [(id)r11 scaledFontForFont:r12 maximumPointSize:v3];
    r14 = [r1->_value setFont:r13];
    r15 = [r1->_value setLineBreakMode:1];
    r16 = [r1->_value setTextAlignment:1];
    r17 = [UIView new];
    r1->_valuePill = r17;
    r18 = [r1->_valuePill layer];
    r19 = [(id)r18 setCornerCurve:(*kCACornerCurveContinuous)];
    if (!team) goto label_0x2c7e58;
    r20 = [DAITheme monoAccentBg];
    goto label_0x2c7e68;
    r21 = [UIColor systemIndigoColor];

label_0x2c7e68: ;
    r22 = [(id)v0 colorWithAlphaComponent:v2];
    r23 = [r1->_valuePill setBackgroundColor:r22];
    r24 = hook_or_fn_0x2c021c(r1->_value, r1->_valuePill, r22);
    r25 = [r1->_name setContentCompressionResistancePriority:0 forAxis:v3];
    r26 = [r1->_name setContentHuggingPriority:0 forAxis:v3];
    r27 = [r1->_rank setContentCompressionResistancePriority:0 forAxis:v3];
    r28 = [r1->_value setContentHuggingPriority:0 forAxis:v3];
    r29 = [r1->_value setContentCompressionResistancePriority:0 forAxis:v3];
    if (!(team & 1)) goto label_0x2c7f00;
    goto label_0x2c7f1c;

label_0x2c7f1c: ;
    r30 = [(id)v0 arrayWithObjects:v2 count:v3];
    r31 = hook_or_fn_0x2bf950(r30, 0);
    r32 = hook_or_fn_0x2c021c(r31, r1);
    r33 = [r1->_valuePill widthAnchor];
    r34 = [(id)r1 widthAnchor];
    r35 = [(id)r33 constraintLessThanOrEqualToAnchor:r34 multiplier:v3];
    r36 = [(id)r35 setActive:1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2c7fdc;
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
    r1 = [super layoutSubviews];
    r2 = [self valuePill];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, @selector(layoutSubviews));
    r5 = [self valuePill];
    r6 = [(id)r5 layer];
    r7 = [(id)r6 setCornerRadius:20];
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

// [0x2c8194..0x2c81cc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
