// ============================================================================
//  DY778LAStateView.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAStateView : UIView
//  Layout    : Binary Class @ 0x885250 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 17 methods, 2 helper/hook funcs
//  Class Refs: CABasicAnimation, CAMediaTimingFunction, DAITheme, NSArray, NSLayoutConstraint, NSString, UIActivityIndicatorView, UIColor (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2bf654..0x2bf78c] // Refs: CABasicAnimation, CAMediaTimingFunction
DYVal hook_or_fn_0x2bf654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    if (!arg1) goto label_0x2bf75c;
    r1 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x2bf75c;
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x2bf75c;
    r3 = [(id)arg0 layer];
    r4 = [(id)r3 animationForKey:@"dy778.loading"];
    if (r4) goto label_0x2bf780;
    r5 = [CABasicAnimation animationWithKeyPath:@"opacity"];
    r6 = [(id)r5 setFromValue:@(9007199261256542)];
    r7 = [(id)r5 setToValue:@(0.42)];
    r8 = [(id)r5 setDuration:@(0.42)];
    r9 = [(id)r5 setAutoreverses:1];
    r10 = [(id)r5 setRepeatCount:1];
    r11 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseInEaseOut)];
    r12 = [(id)r5 setTimingFunction:r11];
    r13 = [(id)arg0 layer];
    r14 = [(id)r13 addAnimation:r5 forKey:@"dy778.loading"];
    goto label_0x2bf77c;

label_0x2bf75c: ;
    r15 = [(id)arg0 layer];
    r16 = [(id)r15 removeAnimationForKey:@"dy778.loading"];

label_0x2bf780: ;
    return arg0;

label_0x2bf77c: ;
    return (DYVal)DYVal();
}

// [0x2bf78c..0x2bf86c] // Refs: UIView
DYVal hook_or_fn_0x2bf78c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal v6;
    r1 = [(id)arg0 text];
    r2 = [(id)r1 isEqual:arg1];
    if ((r2 & 1)) goto label_0x2bf85c;
    r3 = [(id)arg0 window];
    if (!r3) goto label_0x2bf858;
    r4 = [(id)arg0 text];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x2bf850;
    r6 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r5, arg1, arg1, arg3);
    if ((r6 & 1)) goto label_0x2bf858;
    r7 = [UIView transitionWithView:arg0 duration:0x500006 options:&local_0x0 animations:0 completion:v6];
    goto label_0x2bf85c;
    r8 = [(id)arg0 setText:arg1];
    return arg0;

label_0x2bf850: ;
label_0x2bf858: ;
label_0x2bf85c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAStateView

@implementation DY778LAStateView

// [0x2beafc..0x2beb38]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self initCompact:0];
    if (!r1) goto label_0x2beb2c;
    r2 = [(id)r1 setFrame:CGRectMake(frame, d1, d2, d3)];

label_0x2beb2c: ;
    return r1;
}

// [0x2beb38..0x2bf300]
- (id)initCompact:(BOOL)initCompact {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83;
    DYVal local_0x100, local_0x110, local_0x120, local_0x60, local_0xb0, local_0xd8, local_0xe8, local_0xf0;
    DYVal stack_chk_guard, v8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super initWithFrame:CGRectMake(initCompact, d1, d2, d3)];
    if (!r1) goto label_0x2bf2d8;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [(id)r1 setIsAccessibilityElement:1];
    r4 = [UIColor clearColor];
    r5 = [(id)r1 setBackgroundColor:r4];
    r6 = [(id)r1 setOpaque:0];
    r7 = [UIView new];
    r1->_halo = r7;
    r8 = [DAITheme monoAccentBg];
    r9 = [(id)r8 colorWithAlphaComponent:0];
    r10 = [r1->_halo setBackgroundColor:r9];
    r11 = [r1->_halo layer];
    r12 = [(id)r11 setCornerRadius:(d8 * 0.5)];
    r13 = [r1->_halo widthAnchor];
    r14 = [(id)r13 constraintEqualToConstant:r9];
    r15 = [(id)r14 setActive:1];
    r16 = [r1->_halo heightAnchor];
    r17 = [(id)r16 constraintEqualToConstant:1];
    r18 = [(id)r17 setActive:1];
    r19 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:((initCompact != 0) ? 100 : (100 + 1))];
    r1->_spinner = r19;
    r20 = [DAITheme monoAccentBg];
    r21 = [r1->_spinner setColor:r20];
    r22 = [r1->_spinner setHidesWhenStopped:1];
    r23 = [UIImage systemImageNamed:@"person.2"];
    r24 = [[UIImageView alloc] initWithImage:r23];
    r1->_icon = r24;
    r25 = [DAITheme monoAccentBg];
    r26 = [r1->_icon setTintColor:r25];
    r27 = [r1->_icon setContentMode:1];
    r28 = [NSArray arrayWithObjects:&local_0x110 count:2];
    r29 = [(id)r28 countByEnumeratingWithState:&local_0x60 objects:&local_0x120 count:16];
    if (!r29) goto label_0x2beeb4;

label_0x2bedb4: ;

label_0x2bedb8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2bedc8;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x2bedc8: ;
    r31 = [v8[0] setTranslatesAutoresizingMaskIntoConstraints:0];
    r32 = [r1->_halo addSubview:v8[0]];
    r33 = [v8[0] centerXAnchor];
    r34 = [r1->_halo centerXAnchor];
    r35 = [(id)r33 constraintEqualToAnchor:r34];
    r36 = [v8[0] centerYAnchor];
    r37 = [r1->_halo centerYAnchor];
    r38 = [(id)r36 constraintEqualToAnchor:r37];
    r39 = [NSArray arrayWithObjects:&local_0x100 count:2];
    r40 = [NSLayoutConstraint activateConstraints:r39];
    if ((0 + 1) < r29) goto label_0x2bedb8;
    r41 = [(id)r28 countByEnumeratingWithState:&local_0x60 objects:&local_0x120 count:16];
    if (r41) goto label_0x2bedb4;
    r42 = [r1->_icon widthAnchor];
    r43 = [(id)r42 constraintEqualToConstant:&local_0x60];
    r44 = [(id)r43 setActive:1];
    r45 = [r1->_icon heightAnchor];
    r46 = [(id)r45 constraintEqualToConstant:1];
    r47 = [(id)r46 setActive:1];
    r48 = [UIColor labelColor];
    r49 = hook_or_fn_0x2bf874(r48, 0, 1, &local_0x120);
    r1->_titleLabel = r49;
    r50 = [r1->_titleLabel setNumberOfLines:0];
    r51 = [UIColor secondaryLabelColor];
    r52 = hook_or_fn_0x2bf874(r51, 0, 0, &local_0x120);
    r1->_detailLabel = r52;
    r53 = [r1->_detailLabel setNumberOfLines:0];
    r54 = [r1->_titleLabel setTextAlignment:@selector(iconOnlyMode)];
    r55 = [r1->_titleLabel textAlignment];
    r56 = [r1->_detailLabel setTextAlignment:r55];
    r57 = [NSArray arrayWithObjects:&local_0xf0 count:2];
    r58 = hook_or_fn_0x2bf950(r57, 1, &local_0xf0, 2);
    if (!(initCompact & 1)) goto label_0x2bf070;
    goto label_0x2bf0c8;

label_0x2bf070: ;
    r59 = [NSArray arrayWithObjects:&local_0xe8 count:1];
    r60 = hook_or_fn_0x2bf950(r59, 1, &local_0xe8, 1);
    r61 = [(id)r60 setAlignment:3];

label_0x2bf0c8: ;
    r62 = [NSArray arrayWithObjects:&local_0xd8 count:2];
    r63 = hook_or_fn_0x2bf950(r62, @selector(iconOnlyMode), &local_0xd8, 2);
    r64 = [(id)r63 setAlignment:0];
    r65 = [(id)r63 setTranslatesAutoresizingMaskIntoConstraints:0];
    r66 = [(id)r1 addSubview:r63];
    r67 = [(id)r63 centerXAnchor];
    r68 = [(id)r1 centerXAnchor];
    r69 = [(id)r67 constraintEqualToAnchor:r68];
    r70 = [(id)r63 centerYAnchor];
    r71 = [(id)r1 centerYAnchor];
    r72 = [(id)r70 constraintEqualToAnchor:r71];
    r73 = [(id)r63 topAnchor];
    r74 = [(id)r1 topAnchor];
    r75 = [(id)r73 constraintGreaterThanOrEqualToAnchor:r74 constant:2];
    r76 = [(id)r63 bottomAnchor];
    r77 = [(id)r1 bottomAnchor];
    r78 = [(id)r76 constraintLessThanOrEqualToAnchor:r77 constant:2];
    r79 = [(id)r63 widthAnchor];
    r80 = [(id)r1 widthAnchor];
    r81 = [(id)r79 constraintEqualToAnchor:r80 multiplier:2];
    r82 = [NSArray arrayWithObjects:&local_0xb0 count:5];
    r83 = [NSLayoutConstraint activateConstraints:r82];
    if ((*stack_chk_guard) != NSLayoutConstraint) goto label_0x2bf2fc;
    return r1;

label_0x2bf2fc: ;

label_0x2beeb4: ;
label_0x2bf2d8: ;
    return (id)DYVal();
}

// [0x2bf300..0x2bf43c]
- (void)setTitle:(id)title detail:(id)detail loading:(BOOL)loading {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [self setLoading:loading];
    r2 = [self titleLabel];
    r3 = hook_or_fn_0x2bf78c(r2, title, loading, detail);
    r4 = [self detailLabel];
    r5 = hook_or_fn_0x2bf78c(r4, detail, loading, detail);
    r6 = [self icon];
    r7 = [(id)r6 setHidden:loading];
    if (!loading) goto label_0x2bf3ac;
    r8 = [self window];
    if (!r8) goto label_0x2bf3ac;
    r9 = [self spinner];
    r10 = [(id)r9 startAnimating];
    goto label_0x2bf3c4;

label_0x2bf3ac: ;
    r11 = [self spinner];
    r12 = [(id)r11 stopAnimating];
    r13 = [self halo];
    r14 = hook_or_fn_0x2bf654(r13, loading);
    r15 = [NSString stringWithFormat:@"%@，%@"];
    r16 = [self setAccessibilityLabel:r15];
    return;

label_0x2bf3c4: ;
    return;
}

// [0x2bf43c..0x2bf4ec]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x2bf4a8;
    r3 = [self loading];
    if (!r3) goto label_0x2bf4a8;
    r4 = [self spinner];
    r5 = [(id)r4 startAnimating];
    goto label_0x2bf4bc;

label_0x2bf4a8: ;
    r6 = [self spinner];
    r7 = [(id)r6 stopAnimating];
    r8 = [self halo];
    r9 = [self loading];
    r10 = hook_or_fn_0x2bf654(r8, r9);
    return;

label_0x2bf4bc: ;
    return;
}

// [0x2bf4ec..0x2bf4f8]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x2bf4f8..0x2bf524]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x2bf524..0x2bf530]
- (id)detailLabel {
    return self->_detailLabel;
}

// [0x2bf530..0x2bf55c]
- (void)setDetailLabel:(id)detailLabel {
    self->_detailLabel = detailLabel;
    return;
}

// [0x2bf55c..0x2bf568]
- (id)spinner {
    return self->_spinner;
}

// [0x2bf568..0x2bf594]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x2bf594..0x2bf5a0]
- (id)icon {
    return self->_icon;
}

// [0x2bf5a0..0x2bf5cc]
- (void)setIcon:(id)icon {
    self->_icon = icon;
    return;
}

// [0x2bf5cc..0x2bf5d8]
- (id)halo {
    return self->_halo;
}

// [0x2bf5d8..0x2bf604]
- (void)setHalo:(id)halo {
    self->_halo = halo;
    return;
}

// [0x2bf604..0x2bf610]
- (BOOL)loading {
    return self->_loading;
}

// [0x2bf610..0x2bf61c]
- (void)setLoading:(BOOL)loading {
    self->_loading = loading;
    return;
}

// [0x2bf61c..0x2bf654]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
