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
    r1 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x2bf75c;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x2bf75c;
    r3 = DYMsg(arg0, @selector(layer));
    r4 = DYMsg(r3, @selector(animationForKey:), @"dy778.loading");
    if (r4) goto label_0x2bf780;
    r5 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"opacity");
    r6 = DYMsg(r5, @selector(setFromValue:), @(9007199261256542));
    r7 = DYMsg(r5, @selector(setToValue:), @(0.42));
    r8 = DYMsg(r5, @selector(setDuration:), @(0.42));
    r9 = DYMsg(r5, @selector(setAutoreverses:), 1);
    r10 = DYMsg(r5, @selector(setRepeatCount:), 1);
    r11 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseInEaseOut));
    r12 = DYMsg(r5, @selector(setTimingFunction:), r11);
    r13 = DYMsg(arg0, @selector(layer));
    r14 = DYMsg(r13, @selector(addAnimation:forKey:), r5, @"dy778.loading");
    goto label_0x2bf77c;

label_0x2bf75c: ;
    r15 = DYMsg(arg0, @selector(layer));
    r16 = DYMsg(r15, @selector(removeAnimationForKey:), @"dy778.loading");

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
    r1 = DYMsg(arg0, @selector(text));
    r2 = DYMsg(r1, @selector(isEqual:), arg1);
    if ((r2 & 1)) goto label_0x2bf85c;
    r3 = DYMsg(arg0, @selector(window));
    if (!r3) goto label_0x2bf858;
    r4 = DYMsg(arg0, @selector(text));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x2bf850;
    r6 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r5, arg1, arg1, arg3);
    if ((r6 & 1)) goto label_0x2bf858;
    r7 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), arg0, 0x500006, &local_0x0, 0, v6);
    goto label_0x2bf85c;
    r8 = DYMsg(arg0, @selector(setText:), arg1);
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
    r1 = DYMsg(self, @selector(initCompact:), 0);
    if (!r1) goto label_0x2beb2c;
    r2 = DYMsg(r1, @selector(setFrame:), CGRectMake(frame, d1, d2, d3));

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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAStateView")), @selector(initWithFrame:), CGRectMake(initCompact, d1, d2, d3));
    if (!r1) goto label_0x2bf2d8;
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(r1, @selector(setIsAccessibilityElement:), 1);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(r1, @selector(setBackgroundColor:), r4);
    r6 = DYMsg(r1, @selector(setOpaque:), 0);
    r7 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DY778LAStateView *)(id)DYVal(r1))->_halo = r7;
    r8 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r9 = DYMsg(r8, @selector(colorWithAlphaComponent:), 0);
    r10 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_halo, @selector(setBackgroundColor:), r9);
    r11 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_halo, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerRadius:), (d8 * 0.5));
    r13 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_halo, @selector(widthAnchor));
    r14 = DYMsg(r13, @selector(constraintEqualToConstant:), r9);
    r15 = DYMsg(r14, @selector(setActive:), 1);
    r16 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_halo, @selector(heightAnchor));
    r17 = DYMsg(r16, @selector(constraintEqualToConstant:), 1);
    r18 = DYMsg(r17, @selector(setActive:), 1);
    r19 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), ((initCompact != 0) ? 100 : (100 + 1)));
    ((DY778LAStateView *)(id)DYVal(r1))->_spinner = r19;
    r20 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r21 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_spinner, @selector(setColor:), r20);
    r22 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_spinner, @selector(setHidesWhenStopped:), 1);
    r23 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"person.2");
    r24 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r23);
    ((DY778LAStateView *)(id)DYVal(r1))->_icon = r24;
    r25 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r26 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_icon, @selector(setTintColor:), r25);
    r27 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_icon, @selector(setContentMode:), 1);
    r28 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x110, 2);
    r29 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x120, 16);
    if (!r29) goto label_0x2beeb4;

label_0x2bedb4: ;

label_0x2bedb8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2bedc8;
    r30 = DYCallSDK(objc_enumerationMutation, r28);

label_0x2bedc8: ;
    r31 = DYMsg(v8[0], @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r32 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_halo, @selector(addSubview:), v8[0]);
    r33 = DYMsg(v8[0], @selector(centerXAnchor));
    r34 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_halo, @selector(centerXAnchor));
    r35 = DYMsg(r33, @selector(constraintEqualToAnchor:), r34);
    r36 = DYMsg(v8[0], @selector(centerYAnchor));
    r37 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_halo, @selector(centerYAnchor));
    r38 = DYMsg(r36, @selector(constraintEqualToAnchor:), r37);
    r39 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x100, 2);
    r40 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r39);
    if ((0 + 1) < r29) goto label_0x2bedb8;
    r41 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x120, 16);
    if (r41) goto label_0x2bedb4;
    r42 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_icon, @selector(widthAnchor));
    r43 = DYMsg(r42, @selector(constraintEqualToConstant:), &local_0x60);
    r44 = DYMsg(r43, @selector(setActive:), 1);
    r45 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_icon, @selector(heightAnchor));
    r46 = DYMsg(r45, @selector(constraintEqualToConstant:), 1);
    r47 = DYMsg(r46, @selector(setActive:), 1);
    r48 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r49 = hook_or_fn_0x2bf874(r48, 0, 1, &local_0x120);
    ((DY778LAStateView *)(id)DYVal(r1))->_titleLabel = r49;
    r50 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_titleLabel, @selector(setNumberOfLines:), 0);
    r51 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r52 = hook_or_fn_0x2bf874(r51, 0, 0, &local_0x120);
    ((DY778LAStateView *)(id)DYVal(r1))->_detailLabel = r52;
    r53 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_detailLabel, @selector(setNumberOfLines:), 0);
    r54 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_titleLabel, @selector(setTextAlignment:), @selector(iconOnlyMode));
    r55 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_titleLabel, @selector(textAlignment));
    r56 = DYMsg(((DY778LAStateView *)(id)DYVal(r1))->_detailLabel, @selector(setTextAlignment:), r55);
    r57 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xf0, 2);
    r58 = hook_or_fn_0x2bf950(r57, 1, &local_0xf0, 2);
    if (!(initCompact & 1)) goto label_0x2bf070;
    goto label_0x2bf0c8;

label_0x2bf070: ;
    r59 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xe8, 1);
    r60 = hook_or_fn_0x2bf950(r59, 1, &local_0xe8, 1);
    r61 = DYMsg(r60, @selector(setAlignment:), 3);

label_0x2bf0c8: ;
    r62 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xd8, 2);
    r63 = hook_or_fn_0x2bf950(r62, @selector(iconOnlyMode), &local_0xd8, 2);
    r64 = DYMsg(r63, @selector(setAlignment:), 0);
    r65 = DYMsg(r63, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r66 = DYMsg(r1, @selector(addSubview:), r63);
    r67 = DYMsg(r63, @selector(centerXAnchor));
    r68 = DYMsg(r1, @selector(centerXAnchor));
    r69 = DYMsg(r67, @selector(constraintEqualToAnchor:), r68);
    r70 = DYMsg(r63, @selector(centerYAnchor));
    r71 = DYMsg(r1, @selector(centerYAnchor));
    r72 = DYMsg(r70, @selector(constraintEqualToAnchor:), r71);
    r73 = DYMsg(r63, @selector(topAnchor));
    r74 = DYMsg(r1, @selector(topAnchor));
    r75 = DYMsg(r73, @selector(constraintGreaterThanOrEqualToAnchor:constant:), r74, 2);
    r76 = DYMsg(r63, @selector(bottomAnchor));
    r77 = DYMsg(r1, @selector(bottomAnchor));
    r78 = DYMsg(r76, @selector(constraintLessThanOrEqualToAnchor:constant:), r77, 2);
    r79 = DYMsg(r63, @selector(widthAnchor));
    r80 = DYMsg(r1, @selector(widthAnchor));
    r81 = DYMsg(r79, @selector(constraintEqualToAnchor:multiplier:), r80, 2);
    r82 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb0, 5);
    r83 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r82);
    if (stack_chk_guard != objc_getClass("NSLayoutConstraint")) goto label_0x2bf2fc;
    return r1;

label_0x2bf2fc: ;

label_0x2beeb4: ;
label_0x2bf2d8: ;
    return (id)DYVal();
}

// [0x2bf300..0x2bf43c]
- (void)setTitle:(id)title detail:(id)detail loading:(BOOL)loading {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(self, @selector(setLoading:), loading);
    r2 = DYMsg(self, @selector(titleLabel));
    r3 = hook_or_fn_0x2bf78c(r2, title, loading, detail);
    r4 = DYMsg(self, @selector(detailLabel));
    r5 = hook_or_fn_0x2bf78c(r4, detail, loading, detail);
    r6 = DYMsg(self, @selector(icon));
    r7 = DYMsg(r6, @selector(setHidden:), loading);
    if (!loading) goto label_0x2bf3ac;
    r8 = DYMsg(self, @selector(window));
    if (!r8) goto label_0x2bf3ac;
    r9 = DYMsg(self, @selector(spinner));
    r10 = DYMsg(r9, @selector(startAnimating));
    goto label_0x2bf3c4;

label_0x2bf3ac: ;
    r11 = DYMsg(self, @selector(spinner));
    r12 = DYMsg(r11, @selector(stopAnimating));
    r13 = DYMsg(self, @selector(halo));
    r14 = hook_or_fn_0x2bf654(r13, loading);
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@，%@");
    r16 = DYMsg(self, @selector(setAccessibilityLabel:), r15);
    return;

label_0x2bf3c4: ;
    return;
}

// [0x2bf43c..0x2bf4ec]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAStateView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x2bf4a8;
    r3 = DYMsg(self, @selector(loading));
    if (!r3) goto label_0x2bf4a8;
    r4 = DYMsg(self, @selector(spinner));
    r5 = DYMsg(r4, @selector(startAnimating));
    goto label_0x2bf4bc;

label_0x2bf4a8: ;
    r6 = DYMsg(self, @selector(spinner));
    r7 = DYMsg(r6, @selector(stopAnimating));
    r8 = DYMsg(self, @selector(halo));
    r9 = DYMsg(self, @selector(loading));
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


@end
