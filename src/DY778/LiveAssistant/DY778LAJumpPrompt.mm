// ============================================================================
//  DY778LAJumpPrompt.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAJumpPrompt : UIView
//  Layout    : Binary Class @ 0x885458 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 19 methods, 5 helper/hook funcs
//  Class Refs: DAITheme, DY778LAPillButton, NSArray, NSLayoutConstraint, UIActivityIndicatorView, UIButton, UIColor, UIFont (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2c15b8..0x2c15dc]
DYVal hook_or_fn_0x2c15b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) finishClose];
    return *(arg0 + 0x20);
}

// [0x2c2334..0x2c236c]
DYVal hook_or_fn_0x2c2334(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] card];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r2;
}

// [0x2c236c..0x2c24b0] // Refs: DAITheme, NSArray, NSLayoutConstraint, UIColor
DYVal hook_or_fn_0x2c236c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = [UIImageView new];
    r2 = [(id)r1 setContentMode:2];
    r3 = [(id)r1 layer];
    r4 = [(id)r3 setCornerRadius:0.5];
    r5 = [(id)r1 setClipsToBounds:1];
    r6 = [DAITheme canvasBg];
    r7 = [(id)r1 setBackgroundColor:r6];
    r8 = [UIColor secondaryLabelColor];
    r9 = [(id)r1 setTintColor:r8];
    r10 = [(id)r1 widthAnchor];
    r11 = [(id)r10 constraintEqualToConstant:r8];
    r12 = [(id)r1 heightAnchor];
    r13 = [(id)r12 constraintEqualToConstant:r8];
    r14 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r15 = [NSLayoutConstraint activateConstraints:r14];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2c24ac;
    return r1;

label_0x2c24ac: ;
    return (DYVal)DYVal();
}

// [0x2c24b0..0x2c24e4]
DYVal hook_or_fn_0x2c24b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2a18cc(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 length];
    return ((r2 == 0) ? 0 : r1);
}

// [0x2c24e4..0x2c280c] // Refs: DAITheme, DY778LAPillButton, UIColor, UIFont
DYVal hook_or_fn_0x2c24e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal v0, v2, v3, v4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [[DY778LAPillButton alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r2 = [(id)arg0 length];
    r3 = [(id)r1 setRoundIcon:(r2 == 0)];
    r4 = [(id)r1 roundIcon];
    r5 = [(id)r1 widthAnchor];
    if (!r4) goto label_0x2c2568;
    r6 = [(id)r5 constraintEqualToConstant:(r2 == 0)];
    goto label_0x2c2574;

label_0x2c2568: ;
    r7 = [(id)v0 constraintGreaterThanOrEqualToConstant:v2];
    r8 = [(id)r1 setHitWidth:r7];
    r9 = [(id)r1 heightAnchor];
    r10 = [(id)r9 constraintGreaterThanOrEqualToConstant:r7];
    r11 = [(id)r1 setHitHeight:r10];
    r12 = [(id)r1 hitWidth];
    r13 = [(id)r12 setActive:1];
    r14 = [(id)r1 hitHeight];
    r15 = [(id)r14 setActive:1];
    r16 = [(id)r1 setContentHuggingPriority:0 forAxis:v3];
    r17 = [UIView new];
    r18 = [(id)r1 setFill:r17];
    r19 = [(id)r1 fill];
    r20 = [(id)r19 setUserInteractionEnabled:0];
    r21 = [DAITheme monoAccentBg];
    r22 = [(id)r21 colorWithAlphaComponent:0];
    r23 = [(id)r1 fill];
    r24 = [(id)r23 setBackgroundColor:r22];
    r25 = [(id)r1 fill];
    r26 = [(id)r1 insertSubview:r25 atIndex:0];
    r27 = [(id)arg0 length];
    r28 = [(id)arg0 length];
    r29 = [(id)r1 setContentEdgeInsets:r25];
    r30 = [DAITheme monoAccentBg];
    r31 = [(id)r1 setTintColor:r30];
    r32 = [UIFont systemFontOfSize:r30 weight:0];
    r33 = [(id)r1 titleLabel];
    r34 = [(id)r33 setFont:r32];
    r35 = [(id)r1 setTitle:arg0 forState:0];
    r36 = [DAITheme monoAccentBg];
    r37 = [(id)r1 setTitleColor:r36 forState:0];
    r38 = [UIColor secondaryLabelColor];
    r39 = [(id)r1 setTitleColor:r38 forState:2];
    r40 = [(id)arg1 length];
    if (!r40) goto label_0x2c27a0;
    r41 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:2];
    r42 = [UIImage systemImageNamed:arg1 withConfiguration:r41];
    r43 = [(id)r1 setImage:r42 forState:0];
    r44 = [(id)arg1 length];
    if (!r44) goto label_0x2c27c8;
    r45 = [(id)arg0 length];
    if (!r45) goto label_0x2c27c8;
    r46 = [(id)r1 setTitleEdgeInsets:r42];

label_0x2c27c8: ;
    r47 = [(id)r1 setAccessibilityLabel:((arg2 == 0) ? arg0 : arg2)];
    r48 = [(id)r1 addTarget:arg3 action:v4 forControlEvents:64];
    r49 = [(id)r1 setContentCompressionResistancePriority:0 forAxis:v4];
    return r1;

label_0x2c2574: ;
label_0x2c27a0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAJumpPrompt

@implementation DY778LAJumpPrompt

// [0x2c15dc..0x2c1f3c]
- (id)initWithAnchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106;
    DYVal local_0x178;
    DYVal stack_chk_guard, v29, v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(anchor, d1, d2, d3)];
    if (!r1) goto label_0x2c1f1c;
    r2 = [(id)r1 setAccessibilityViewIsModal:1];
    r3 = [UIColor colorWithWhite:1 alpha:v3];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [UIButton buttonWithType:0];
    r6 = [(id)r5 setIsAccessibilityElement:0];
    r7 = [(id)r5 addTarget:r1 action:@selector(tapCancel) forControlEvents:64];
    r8 = hook_or_fn_0x2c021c(r5, r1, r1, @selector(tapCancel));
    r9 = [UIScrollView new];
    r10 = [(id)r9 setTranslatesAutoresizingMaskIntoConstraints:0];
    r11 = [DAITheme cardBg];
    r12 = [(id)r9 setBackgroundColor:r11];
    r13 = [(id)r9 layer];
    r14 = [(id)r13 setCornerRadius:24];
    r15 = [(id)r9 layer];
    r16 = [(id)r15 setCornerCurve:(*kCACornerCurveContinuous)];
    r17 = [(id)r9 setContentInsetAdjustmentBehavior:2];
    r18 = [(id)r1 addSubview:r9];
    r19 = [(id)r1 setCard:r9];
    r20 = hook_or_fn_0x2c236c(r19, r1, r9, @selector(tapCancel));
    r21 = [anchor objectForKeyedSubscript:@"avatarURLs"];
    r22 = hook_or_fn_0x2a1970(r21, r1, @"avatarURLs", @selector(tapCancel));
    r23 = [anchor objectForKeyedSubscript:@"key"];
    r24 = hook_or_fn_0x214234(r20, r22, r23, @selector(tapCancel));
    r25 = [UIColor labelColor];
    r26 = hook_or_fn_0x2bf874(r25, 0, r23, @selector(tapCancel));
    r27 = [anchor objectForKeyedSubscript:@"name"];
    r28 = hook_or_fn_0x2c24b0(r27, 0, @"name", @selector(tapCancel));
    r29 = [(id)r26 setText:((r28 == 0) ? @"这位主播" : r28)];
    r30 = [(id)r26 setNumberOfLines:2];
    r31 = [(id)r26 setTextAlignment:1];
    r32 = [UIColor secondaryLabelColor];
    r33 = hook_or_fn_0x2bf874(r32, 0, 1, @selector(tapCancel));
    r1->_message = r33;
    r34 = [r1->_message setNumberOfLines:0];
    r35 = [r1->_message setTextAlignment:1];
    r36 = hook_or_fn_0x2c24e4(@"取消", 0, 0, r1);
    r37 = hook_or_fn_0x2c24e4(@"一键跳转", 0, 0, r1);
    r1->_jump = r37;
    r38 = [DAITheme monoAccentBg];
    r39 = [r1->_jump fill];
    r40 = [(id)r39 setBackgroundColor:r38];
    r41 = [DAITheme monoAccentFg];
    r42 = [r1->_jump setTitleColor:r41 forState:0];
    r43 = [NSArray arrayWithObjects:(v29 - 0x80) count:2];
    r44 = hook_or_fn_0x2bf950(r43, 0, (v29 - 0x80), 2);
    r45 = [(id)r44 setDistribution:1];
    r46 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:100];
    r1->_spinner = r46;
    r47 = [DAITheme monoAccentBg];
    r48 = [r1->_spinner setColor:r47];
    r49 = [r1->_spinner setHidesWhenStopped:1];
    r50 = [NSArray arrayWithObjects:(v29 - 0xa8) count:5];
    r51 = hook_or_fn_0x2bf950(r50, 1, (v29 - 0xa8), 5);
    r52 = [(id)r51 setTranslatesAutoresizingMaskIntoConstraints:0];
    r53 = [(id)r51 setAlignment:3];
    r54 = [(id)r9 addSubview:r51];
    r55 = [(id)r1 safeAreaLayoutGuide];
    r56 = [(id)r9 widthAnchor];
    r57 = [(id)r56 constraintEqualToConstant:r51];
    r58 = [(id)r57 setPriority:r51];
    r59 = [(id)r9 heightAnchor];
    r60 = [(id)r51 heightAnchor];
    r61 = [(id)r59 constraintEqualToAnchor:r60 constant:5];
    r62 = [(id)r61 setPriority:r60];
    r63 = [(id)r9 widthAnchor];
    r64 = [(id)r55 widthAnchor];
    r65 = [(id)r63 constraintLessThanOrEqualToAnchor:r64 constant:5];
    r66 = [(id)r9 heightAnchor];
    r67 = [(id)r55 heightAnchor];
    r68 = [(id)r66 constraintLessThanOrEqualToAnchor:r67 constant:5];
    r69 = [(id)r9 centerXAnchor];
    r70 = [(id)r55 centerXAnchor];
    r71 = [(id)r69 constraintEqualToAnchor:r70];
    r72 = [(id)r9 centerYAnchor];
    r73 = [(id)r55 centerYAnchor];
    r74 = [(id)r72 constraintEqualToAnchor:r73];
    r75 = [(id)r51 leadingAnchor];
    r76 = [(id)r9 contentLayoutGuide];
    r77 = [(id)r76 leadingAnchor];
    r78 = [(id)r75 constraintEqualToAnchor:r77 constant:5];
    r79 = [(id)r51 trailingAnchor];
    r80 = [(id)r9 contentLayoutGuide];
    r81 = [(id)r80 trailingAnchor];
    r82 = [(id)r79 constraintEqualToAnchor:r81 constant:5];
    r83 = [(id)r51 topAnchor];
    r84 = [(id)r9 contentLayoutGuide];
    r85 = [(id)r84 topAnchor];
    r86 = [(id)r83 constraintEqualToAnchor:r85 constant:5];
    r87 = [(id)r51 bottomAnchor];
    r88 = [(id)r9 contentLayoutGuide];
    r89 = [(id)r88 bottomAnchor];
    r90 = [(id)r87 constraintEqualToAnchor:r89 constant:5];
    r91 = [(id)r51 widthAnchor];
    r92 = [(id)r9 frameLayoutGuide];
    r93 = [(id)r92 widthAnchor];
    r94 = [(id)r91 constraintEqualToAnchor:r93 constant:5];
    r95 = [(id)r44 widthAnchor];
    r96 = [(id)r51 widthAnchor];
    r97 = [(id)r95 constraintEqualToAnchor:r96];
    r98 = [r1->_message widthAnchor];
    r99 = [(id)r51 widthAnchor];
    r100 = [(id)r98 constraintEqualToAnchor:r99];
    r101 = [(id)r26 widthAnchor];
    r102 = [(id)r51 widthAnchor];
    r103 = [(id)r101 constraintEqualToAnchor:r102];
    r104 = [NSArray arrayWithObjects:&local_0x178 count:14];
    r105 = [NSLayoutConstraint activateConstraints:r104];
    r106 = [(id)r1 setMessage:@"要进入这位主播的直播间吗？" canJump:1];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2c1f38;
    return r1;

label_0x2c1f38: ;

label_0x2c1f1c: ;
    return (id)DYVal();
}

// [0x2c1f3c..0x2c2014]
- (void)showIn:(id)showIn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = hook_or_fn_0x2c021c(self, showIn, showIn);
    r2 = [showIn layoutIfNeeded];
    r3 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, showIn, showIn, showIn);
    if ((r3 & 1)) goto label_0x2c1fdc;
    r4 = [self setAlpha:0.0];
    r5 = DY_SDK_CALL(CGAffineTransformMakeScale, r4, showIn, showIn);
    r6 = [self card];
    r7 = [(id)r6 setTransform:&local_0x30];
    r8 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x2c1fdc: ;
    r9 = [self message];
    r10 = DY_SDK_CALL(UIAccessibilityPostNotification, (*UIAccessibilityScreenChangedNotification), r9);
    return;
}

// [0x2c2014..0x2c211c]
- (void)setMessage:(id)message canJump:(BOOL)canJump {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [self message];
    r2 = hook_or_fn_0x2bf78c(r1, message, message, canJump);
    r3 = [self jump];
    r4 = [(id)r3 setEnabled:canJump];
    r5 = [self jump];
    r6 = [(id)r5 setAlpha:0.55];
    if (!(canJump & 1)) goto label_0x2c20b4;
    r7 = [self spinner];
    r8 = [(id)r7 setHidden:1];
    goto label_0x2c20f8;

label_0x2c20b4: ;
    r9 = [message hasPrefix:@"正在"];
    r10 = [self spinner];
    r11 = [(id)r10 setHidden:r7];
    if ((r7 & 1)) goto label_0x2c20f8;
    r12 = [self spinner];
    r13 = [(id)r12 startAnimating];
    goto label_0x2c210c;

label_0x2c20f8: ;
    r14 = [(id)r12 spinner];
    r15 = [(id)r14 stopAnimating];
    return;

label_0x2c210c: ;
    return;
}

// [0x2c211c..0x2c2168]
- (void)tapCancel {
    DYVal r1, r2;
    r1 = [self cancel];
    if (!r1) goto label_0x2c2160;
    r2 = [self cancel];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x2c2160: ;
    return;
}

// [0x2c2168..0x2c21d4]
- (void)tapJump {
    DYVal r1, r2, r3, r4;
    r1 = [self jump];
    r2 = [(id)r1 isEnabled];
    if (!r2) goto label_0x2c21c0;
    r3 = [self confirm];
    if (!r3) goto label_0x2c21cc;
    r4 = [self confirm];
    (r4[0x10])(r4, _cmd);
    return;

label_0x2c21c0: ;
    return;

label_0x2c21cc: ;
    return;
}

// [0x2c21d4..0x2c21ec]
- (BOOL)accessibilityPerformEscape {
    DYVal r1;
    r1 = [self tapCancel];
    return 1;
}

// [0x2c21ec..0x2c21f8]
- (id /* block */)confirm {
    return self->_confirm;
}

// [0x2c21f8..0x2c2204]
- (void)setConfirm:(id /* block */)confirm {
    self->_confirm = confirm;
    return;
}

// [0x2c2204..0x2c2210]
- (id /* block */)cancel {
    return self->_cancel;
}

// [0x2c2210..0x2c221c]
- (void)setCancel:(id /* block */)cancel {
    self->_cancel = cancel;
    return;
}

// [0x2c221c..0x2c2228]
- (id)message {
    return self->_message;
}

// [0x2c2228..0x2c2254]
- (void)setMessage:(id)message {
    self->_message = message;
    return;
}

// [0x2c2254..0x2c2260]
- (id)jump {
    return self->_jump;
}

// [0x2c2260..0x2c228c]
- (void)setJump:(id)jump {
    self->_jump = jump;
    return;
}

// [0x2c228c..0x2c2298]
- (id)card {
    return self->_card;
}

// [0x2c2298..0x2c22c4]
- (void)setCard:(id)card {
    self->_card = card;
    return;
}

// [0x2c22c4..0x2c22d0]
- (id)spinner {
    return self->_spinner;
}

// [0x2c22d0..0x2c22fc]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x2c22fc..0x2c2334]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
