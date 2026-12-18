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
    return [(id)arg0 setText:arg2];
}

// [0x2bf874..0x2bf950] // Refs: UIFont, UIFontMetrics, UILabel
DYVal hook_or_fn_0x2bf874(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v2, v3, v30;
    double d8 = 0.0;
    r1 = [UILabel new];
    if (!(arg1 & 1)) goto label_0x2bf8d4;
    r2 = [UIFont monospacedDigitSystemFontOfSize:v30 weight:arg3];
    goto label_0x2bf8e0;

label_0x2bf8d4: ;
    r3 = [(id)v0 systemFontOfSize:v2 weight:v3];

label_0x2bf8e0: ;
    r4 = [UIFontMetrics metricsForTextStyle:(*((d8 >= 16) ? UIFontTextStyleHeadline : UIFontTextStyleFootnote))];
    r5 = [(id)r4 scaledFontForFont:v0];
    r6 = [(id)r1 setFont:r5];
    r7 = [(id)r1 setAdjustsFontForContentSizeCategory:1];
    r8 = [(id)r1 setTextColor:arg0];
    return r1;
}

// [0x2bf950..0x2bf9c0] // Refs: UIStackView
DYVal hook_or_fn_0x2bf950(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [[UIStackView alloc] initWithArrangedSubviews:arg0];
    r2 = [(id)r1 setAxis:arg1];
    r3 = [(id)r1 setSpacing:arg1];
    if ((arg1 & 1)) goto label_0x2bf9b4;
    r4 = [(id)r1 setAlignment:3];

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
    r1 = [super initWithFrame:CGRectMake(initIn, d1, d2, d3)];
    if (!r1) goto label_0x2bfd40;
    r2 = [(id)r1 setTranslatesAutoresizingMaskIntoConstraints:0];
    r3 = [DAITheme cardBg];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [(id)r1 layer];
    r6 = [(id)r5 setCornerCurve:(*kCACornerCurveContinuous)];
    r7 = [(id)r1 setClipsToBounds:1];
    r8 = [initIn addSubview:r1];
    r9 = [(id)r1 topAnchor];
    r10 = [initIn topAnchor];
    r11 = [(id)r9 constraintEqualToAnchor:r10 constant:v3];
    r1->_topInset = r11;
    r12 = [(id)r1 bottomAnchor];
    r13 = [initIn bottomAnchor];
    r14 = [(id)r12 constraintEqualToAnchor:r13 constant:v3];
    r1->_bottomInset = r14;
    r15 = [(id)r1 leadingAnchor];
    r16 = [initIn leadingAnchor];
    r17 = [(id)r15 constraintEqualToAnchor:r16 constant:v3];
    r18 = [(id)r1 trailingAnchor];
    r19 = [initIn trailingAnchor];
    r20 = [(id)r18 constraintEqualToAnchor:r19 constant:v3];
    r21 = [NSArray arrayWithObjects:&local_0x58 count:4];
    r22 = [NSLayoutConstraint activateConstraints:r21];
    r23 = [UIView new];
    r1->_divider = r23;
    r24 = [r1->_divider setTranslatesAutoresizingMaskIntoConstraints:0];
    r25 = [UIColor separatorColor];
    r26 = [(id)r25 colorWithAlphaComponent:0];
    r27 = [r1->_divider setBackgroundColor:r26];
    r28 = [(id)r1 addSubview:r1->_divider];
    r29 = [r1->_divider leadingAnchor];
    r30 = [(id)r1 leadingAnchor];
    r31 = [(id)r29 constraintEqualToAnchor:r30 constant:4];
    r32 = [r1->_divider trailingAnchor];
    r33 = [(id)r1 trailingAnchor];
    r34 = [(id)r32 constraintEqualToAnchor:r33 constant:4];
    r35 = [r1->_divider bottomAnchor];
    r36 = [(id)r1 bottomAnchor];
    r37 = [(id)r35 constraintEqualToAnchor:r36];
    r38 = [r1->_divider heightAnchor];
    r39 = [(id)r38 constraintEqualToConstant:r36];
    r40 = [NSArray arrayWithObjects:&local_0x38 count:4];
    r41 = [NSLayoutConstraint activateConstraints:r40];
    r42 = [(id)r1 setGrouped:0 last:1];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2bfd58;
    return r1;

label_0x2bfd58: ;

label_0x2bfd40: ;
    return (id)DYVal();
}

// [0x2bfd5c..0x2bfe3c]
- (void)setGrouped:(BOOL)grouped last:(BOOL)last {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self topInset];
    r2 = [(id)r1 setConstant:grouped];
    r3 = [self bottomInset];
    r4 = [(id)r3 setConstant:grouped];
    r5 = [self layer];
    r6 = [(id)r5 setCornerRadius:20];
    r7 = [self layer];
    r8 = [(id)r7 setMaskedCorners:((grouped != 0) ? 12 : 15)];
    r9 = [self divider];
    r10 = [(id)r9 setHidden:((grouped != 0) ? 12 : 15)];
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

// [0x2bfee4..0x2bff10]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
