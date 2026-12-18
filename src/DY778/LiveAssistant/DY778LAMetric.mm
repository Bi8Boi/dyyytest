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
    r1 = [arg0[0x20] resolvedColorWithTraitCollection:arg1];
    r2 = [(id)arg1 userInterfaceStyle];
    r3 = [(id)r1 colorWithAlphaComponent:arg1];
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
    r1 = [super initWithFrame:CGRectMake(title, tint, d2, d3)];
    if (!r1) goto label_0x2c3bc8;
    r2 = [(id)r1 setAxis:1];
    r3 = [(id)r1 setSpacing:1];
    r4 = [(id)r1 setLayoutMarginsRelativeArrangement:1];
    r5 = [(id)r1 setInsetsLayoutMarginsFromSafeArea:0];
    r6 = [(id)r1 setLayoutMargins:0];
    r7 = [UIColor colorWithDynamicProvider:&local_0xa8];
    r8 = [(id)r1 setBackgroundColor:r7];
    r9 = [UIColor secondaryLabelColor];
    r10 = hook_or_fn_0x2bf874(r9, 0, r7, tint);
    r1->_caption = r10;
    r11 = [r1->_caption setText:title];
    r12 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:100];
    r1->_spinner = r12;
    r13 = [r1->_spinner setColor:tint];
    r14 = [r1->_spinner setHidesWhenStopped:1];
    r15 = DY_SDK_CALL(CGAffineTransformMakeScale, r14, 0, 1, tint);
    r16 = [r1->_spinner setTransform:&local_0x40];
    r17 = [r1->_spinner setTranslatesAutoresizingMaskIntoConstraints:0];
    r18 = [UIView new];
    r19 = [(id)r18 addSubview:r1->_spinner];
    r20 = [(id)r18 widthAnchor];
    r21 = [(id)r20 constraintEqualToConstant:r1->_spinner];
    r22 = [(id)r18 heightAnchor];
    r23 = [(id)r22 constraintEqualToConstant:r1->_spinner];
    r24 = [r1->_spinner centerXAnchor];
    r25 = [(id)r18 centerXAnchor];
    r26 = [(id)r24 constraintEqualToAnchor:r25];
    r27 = [r1->_spinner centerYAnchor];
    r28 = [(id)r18 centerYAnchor];
    r29 = [(id)r27 constraintEqualToAnchor:r28];
    r30 = [NSArray arrayWithObjects:(v29 - 0x90) count:4];
    r31 = [NSLayoutConstraint activateConstraints:r30];
    r32 = [UIColor labelColor];
    r33 = hook_or_fn_0x2bf874(r32, 1, r30, 4);
    r1->_value = r33;
    r34 = [r1->_value setAdjustsFontSizeToFitWidth:1];
    r35 = [r1->_value setMinimumScaleFactor:1];
    r36 = [r1->_value setContentCompressionResistancePriority:0 forAxis:4];
    r37 = [NSArray arrayWithObjects:(v29 - 0xa0) count:2];
    r38 = hook_or_fn_0x2bf950(r37, 0, (v29 - 0xa0), 2);
    r39 = [(id)r1 addArrangedSubview:r38];
    r40 = [(id)r1 addArrangedSubview:r1->_value];
    r41 = [(id)r1 setIsAccessibilityElement:0];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2c3bf0;
    return r1;

label_0x2c3bf0: ;

label_0x2c3bc8: ;
    return (id)DYVal();
}

// [0x2c3bf4..0x2c3c40]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, @selector(layoutSubviews));
    r4 = [self layer];
    r5 = [(id)r4 setCornerRadius:(d0 * 0.5)];
    return;
}

// [0x2c3c40..0x2c3d84]
- (void)setDisplay:(id)display loading:(BOOL)loading {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v0;
    r1 = [self setLoading:loading];
    r2 = [self value];
    r3 = display.length;
    r4 = hook_or_fn_0x2bf78c(r2, ((r3 == 0) ? ((loading != 0) ? @"获取中" : @"—") : display), loading, loading);
    r5 = display.length;
    if (!r5) goto label_0x2c3cc8;
    r6 = [UIColor labelColor];
    goto label_0x2c3cd4;

label_0x2c3cc8: ;
    r7 = [(id)v0 tertiaryLabelColor];
    r8 = [self value];
    r9 = [(id)r8 setTextColor:r7];
    if (!loading) goto label_0x2c3d28;
    r10 = [self window];
    if (!r10) goto label_0x2c3d28;
    r11 = [self spinner];
    r12 = [(id)r11 startAnimating];
    goto label_0x2c3d3c;

label_0x2c3d28: ;
    r13 = [self spinner];
    r14 = [(id)r13 stopAnimating];
    r15 = [self value];
    if (!loading) goto label_0x2c3d68;
    r16 = display.length;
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
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x2c3de4;
    r3 = [self loading];
    if (!r3) goto label_0x2c3de4;
    r4 = [self spinner];
    r5 = [(id)r4 startAnimating];
    goto label_0x2c3df8;

label_0x2c3de4: ;
    r6 = [self spinner];
    r7 = [(id)r6 stopAnimating];
    r8 = [self value];
    r9 = [self loading];
    if (!r9) goto label_0x2c3e54;
    r10 = [self value];
    r11 = [(id)r10 text];
    r12 = [(id)r11 isEqual:@"获取中"];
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

// [0x2c3f38..0x2c3f64]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
