// ============================================================================
//  DIInsAuthorBarView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsAuthorBarView : UIView
//  Layout    : Binary Class @ 0x887a78 | Instance Size: 232 bytes
//  Members   : 30 ivars, 30 properties, 71 methods, 11 helper/hook funcs
//  Pref Keys : DYInsConfirmFollow
//  Class Refs: AWERouter, CAAnimationGroup, CABasicAnimation, CAGradientLayer, CAMediaTimingFunction, CAShapeLayer, CATransaction, NSArray (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3d0128..0x3d01f8]
DYVal hook_or_fn_0x3d0128(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x3d01d8;
    if (arg2 hi 12) goto label_0x3d01d8;
    r1 = hook_or_fn_0x3cd740(arg0, arg1, arg2, v30);
    if (!r1) goto label_0x3d0170;
    goto label_0x3d01d8;
    r2 = [(id)arg0 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x3d01c8;

label_0x3d018c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3d019c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x3d0128((*v8)[0], arg1, (arg2 + 1));
    if (r5) goto label_0x3d01d4;
    if ((0 + 1) < r3) goto label_0x3d0190;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x3d018c;
    goto label_0x3d01d8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x3d01f4;
    return r2;

label_0x3d01f4: ;

label_0x3d0170: ;
label_0x3d0190: ;
label_0x3d019c: ;
label_0x3d01c8: ;
label_0x3d01d4: ;
label_0x3d01d8: ;
    return (DYVal)DYVal();
}

// [0x3d01f8..0x3d027c] // Refs: UIImage
DYVal hook_or_fn_0x3d01f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x3d0270;
    r2 = [UIImage imageWithData:arg1];
    if (!r2) goto label_0x3d026c;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
    return arg1;

label_0x3d026c: ;
label_0x3d0270: ;
    return (DYVal)DYVal();
}

// [0x3d027c..0x3d02f8]
DYVal hook_or_fn_0x3d027c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    if (!*(arg0 + 0x30)) goto label_0x3d02f0;
    r1 = [(id)*(arg0 + 0x30) loadedMusicCoverURL];
    r2 = [(id)r1 isEqualToString:arg0[0x20]];
    if (!r2) goto label_0x3d02f0;
    r3 = [(id)*(arg0 + 0x30) musicCoverIV];
    r4 = [(id)r3 setImage:arg0[0x28]];
    return *(arg0 + 0x30);

label_0x3d02f0: ;
    return v0;
}

// [0x3d02f8..0x3d04a0]
DYVal hook_or_fn_0x3d02f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x30, local_0x70, local_0xd8;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    r1 = [arg0[0x20] musicCoverIV];
    r2 = [(id)r1 setHidden:0];
    r3 = [arg0[0x20] musicCoverIV];
    r4 = [(id)r3 setAlpha:0.0];
    if (arg0[0x28] != 1) goto label_0x3d0388;
    goto label_0x3d0394;

label_0x3d0388: ;
    r5 = DY_SDK_CALL(CGAffineTransformMakeScale);

label_0x3d0394: ;
    r6 = [arg0[0x20] musicCoverIV];
    r7 = [(id)r6 setTransform:&local_0x70];
    r8 = [arg0[0x20] hitView];
    r9 = [(id)r8 subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x30 objects:&local_0xd8 count:16];
    if (!r10) goto label_0x3d0470;

label_0x3d0400: ;
    if ((*v8) == (*v8)) goto label_0x3d0410;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x3d0410: ;
    r12 = [v8[0] setHidden:0];
    r13 = [v8[0] setAlpha:d0];
    if (arg0[0x28] != 1) goto label_0x3d043c;
    r14 = DY_SDK_CALL(CGAffineTransformMakeScale, r13, 0);
    goto label_0x3d0440;

label_0x3d0440: ;
    r15 = [v8[0] setTransform:&local_0x70];
    if ((0 + 1) < r10) goto label_0x3d0404;
    r16 = [(id)r9 countByEnumeratingWithState:&local_0x30 objects:&local_0xd8 count:16];
    if (r16) goto label_0x3d0400;
    if ((*stack_chk_guard) != v8) goto label_0x3d049c;
    return r9;

label_0x3d049c: ;

label_0x3d0404: ;
label_0x3d043c: ;
label_0x3d0470: ;
    return (DYVal)DYVal();
}

// [0x3d04a0..0x3d0560]
DYVal hook_or_fn_0x3d04a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] altShowingMusic];
    r2 = [arg0[0x20] musicCoverIV];
    r3 = [(id)r2 setHidden:arg2];
    r4 = [arg0[0x20] hitView];
    r5 = [(id)r4 subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x3d0548;

label_0x3d0510: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3d0520;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [arg0[0x20] altShowingMusic];
    r9 = [(*v8)[0] setHidden:r8];
    if ((0 + 1) < r6) goto label_0x3d0514;
    r10 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x3d0510;
    if ((*stack_chk_guard) != (*v8)) goto label_0x3d055c;
    return r5;

label_0x3d055c: ;

label_0x3d0514: ;
label_0x3d0520: ;
label_0x3d0548: ;
    return (DYVal)DYVal();
}

// [0x3d0560..0x3d061c]
DYVal hook_or_fn_0x3d0560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v2;
    if (!*(arg0 + 0x20)) goto label_0x3d0614;
    r1 = [(id)*(arg0 + 0x20) window];
    if (!r1) goto label_0x3d05a8;
    r2 = [(id)*(arg0 + 0x20) isHidden];
    if (!(r2 & 1)) goto label_0x3d05b8;

label_0x3d05ac: ;
    return *(arg0 + 0x20);
    r3 = [(id)*(arg0 + 0x20) appliedMusicMode];
    if (r3 != 3) goto label_0x3d0614;
    r4 = [(id)*(arg0 + 0x20) altShowingMusic];
    r5 = [(id)*(arg0 + 0x20) setAltShowingMusic:v2];
    r6 = [(id)*(arg0 + 0x20) applyAltVisibilityAnimated:1];
    goto label_0x3d05ac;

label_0x3d0614: ;
    return v0;

label_0x3d05a8: ;
label_0x3d05b8: ;
    return (DYVal)DYVal();
}

// [0x3d061c..0x3d0640]
DYVal hook_or_fn_0x3d061c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) handleMoreTap];
    return *(arg0 + 0x20);
}

// [0x3d3e04..0x3d3e50]
DYVal hook_or_fn_0x3d3e04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88f998 != -1) goto label_0x3d3e38;

label_0x3d3e20: ;
    return g_data_0x88f990;

label_0x3d3e38: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88f998, __global_block_0x3d3e50);
    goto label_0x3d3e20;
    return (DYVal)DYVal();
}

// [0x3d3e50..0x3d3e80] // GlobalBlock struct @ 0x74a7f8 | Refs: NSMutableDictionary
DYVal __global_block_invoke_0x3d3e50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSMutableDictionary dictionary];
    g_data_0x88f990 = r1;
    return g_data_0x88f990;
}

// [0x3d3e80..0x3d4020] // Refs: UIControl
DYVal hook_or_fn_0x3d3e80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x3d3eb8;
    r1 = [UIControl class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3d3ec0;
    r3 = [(id)arg0 sendActionsForControlEvents:64];
    goto label_0x3d3ff4;

label_0x3d3eb8: ;
    goto label_0x3d3ff8;
    r4 = [(id)arg0 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (!r5) goto label_0x3d3f20;

label_0x3d3ee4: ;
    if ((*v8) == (*v8)) goto label_0x3d3ef4;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [UIControl class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r7);
    if ((r8 & 1)) goto label_0x3d3fe8;
    if ((0 + 1) < r5) goto label_0x3d3ee8;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (r9) goto label_0x3d3ee4;
    r10 = hook_or_fn_0x3cd810(arg0, r7, &local_0x40, (v29 - 0xc8));
    if ((r10 & 1)) goto label_0x3d3ff4;
    r11 = [(id)arg0 subviews];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r12) goto label_0x3d3f80;

label_0x3d3f50: ;
    if ((*v8) == (*(*v8))) goto label_0x3d3f60;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = hook_or_fn_0x3cd810((*v8)[0]);
    if ((r14 & 1)) goto label_0x3d3ff0;
    if ((0 + 1) < r12) goto label_0x3d3f54;
    r15 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r15) goto label_0x3d3f50;
    r16 = [(id)arg0 superview];
    if (!r16) goto label_0x3d3fe0;

label_0x3d3f9c: ;
    r17 = [(id)arg0 window];
    if (r16 == r17) goto label_0x3d3fe0;
    r18 = hook_or_fn_0x3cd810(r16);
    if ((r18 & 1)) goto label_0x3d4010;
    r19 = [(id)r16 superview];
    if (r19) goto label_0x3d3f9c;

label_0x3d3fe0: ;
    goto label_0x3d4014;

label_0x3d3fe8: ;
    r20 = [(*(*v8)) sendActionsForControlEvents:64];

label_0x3d3ff4: ;
    if ((*stack_chk_guard) != v8) goto label_0x3d401c;
    return 1;

label_0x3d4010: ;
    goto label_0x3d3ff8;

label_0x3d401c: ;

label_0x3d3ec0: ;
label_0x3d3ee8: ;
label_0x3d3ef4: ;
label_0x3d3f20: ;
label_0x3d3f54: ;
label_0x3d3f60: ;
label_0x3d3f80: ;
label_0x3d3ff0: ;
label_0x3d3ff8: ;
label_0x3d4014: ;
    return (DYVal)DYVal();
}

// [0x3d4020..0x3d40d8] // Refs: UIView
DYVal hook_or_fn_0x3d4020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x38, local_0x8;
    DYVal v5, v6;
    if (!*(arg0 + 0x20)) goto label_0x3d40cc;
    r1 = [(id)*(arg0 + 0x20) followFeedbackGen];
    if (r1 != arg0[0x28]) goto label_0x3d40cc;
    r2 = [(id)*(arg0 + 0x20) showingFollowedFeedback];
    if (!r2) goto label_0x3d40cc;
    r3 = [UIView animateWithDuration:arg2 delay:&local_0x38 options:&local_0x8 animations:v5 completion:v6];
    return *(arg0 + 0x20);

label_0x3d40cc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsAuthorBarView

@implementation DIInsAuthorBarView

// [0x3d0640..0x3d0d64]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133;
    DYVal local_0x18;
    DYVal stack_chk_guard, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3d0d4c;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setClipsToBounds:0];
    r5 = [UIButton buttonWithType:0];
    r1->_avatarBtn = r5;
    r6 = [r1->_avatarBtn setFrame:CGRectMake(0.0, 0.0, 36, d3)];
    r7 = [r1->_avatarBtn setClipsToBounds:0];
    r8 = [r1->_avatarBtn addTarget:r1 action:@selector(tapAvatar) forControlEvents:64];
    r9 = [(id)r1 addSubview:r1->_avatarBtn];
    r10 = CAGradientLayer.layer;
    r1->_ringGradientLayer = r10;
    r11 = [r1->_ringGradientLayer setStartPoint:r1->_avatarBtn];
    r12 = [r1->_ringGradientLayer setEndPoint:r1->_avatarBtn];
    r13 = [r1->_ringGradientLayer setHidden:1];
    r14 = CAShapeLayer.layer;
    r1->_ringMaskLayer = r14;
    r15 = [UIColor clearColor];
    r16 = [(id)r15 CGColor];
    r17 = [r1->_ringMaskLayer setFillColor:r16];
    r18 = [UIColor whiteColor];
    r19 = [(id)r18 CGColor];
    r20 = [r1->_ringMaskLayer setStrokeColor:r19];
    r21 = [r1->_ringMaskLayer setLineWidth:r19];
    r22 = [r1->_ringGradientLayer setMask:r1->_ringMaskLayer];
    r23 = [r1->_avatarBtn layer];
    r24 = [(id)r23 addSublayer:r1->_ringGradientLayer];
    r25 = [UIView new];
    r1->_livePulseRing = r25;
    r26 = [UIColor clearColor];
    r27 = [r1->_livePulseRing setBackgroundColor:r26];
    r28 = [r1->_livePulseRing layer];
    r29 = [(id)r28 setBorderWidth:1.4];
    r30 = [UIColor colorWithRed:r26 green:@selector(tapAvatar) blue:64 alpha:v5];
    r31 = [(id)r30 CGColor];
    r32 = [r1->_livePulseRing layer];
    r33 = [(id)r32 setBorderColor:r31];
    r34 = [r1->_livePulseRing setUserInteractionEnabled:0];
    r35 = [r1->_livePulseRing setHidden:1];
    r36 = [r1->_avatarBtn addSubview:r1->_livePulseRing];
    r37 = [r1->_avatarBtn bounds];
    r38 = [[UIImageView alloc] initWithFrame:CGRectMake(1, 0.0, 36, 0.65)];
    r1->_avatarView = r38;
    r39 = [r1->_avatarView setContentMode:2];
    r40 = [r1->_avatarView setClipsToBounds:1];
    r41 = [r1->_avatarView layer];
    r42 = [(id)r41 setCornerRadius:18];
    r43 = [r1->_avatarView layer];
    r44 = [(id)r43 setBorderWidth:0.5];
    r45 = [UIColor colorWithWhite:1 alpha:@selector(tapAvatar)];
    r46 = [(id)r45 CGColor];
    r47 = [r1->_avatarView layer];
    r48 = [(id)r47 setBorderColor:r46];
    r49 = [UIColor colorWithWhite:r46 alpha:@selector(tapAvatar)];
    r50 = [r1->_avatarView setBackgroundColor:r49];
    r51 = [r1->_avatarView setUserInteractionEnabled:0];
    r52 = [r1->_avatarBtn addSubview:r1->_avatarView];
    r53 = [UIView new];
    r1->_liveBadgeView = r53;
    r54 = [r1->_liveBadgeView setClipsToBounds:1];
    r55 = [r1->_liveBadgeView layer];
    r56 = [(id)r55 setCornerRadius:3.5];
    r57 = [r1->_liveBadgeView layer];
    r58 = [(id)r57 setBorderWidth:1];
    r59 = [UIColor blackColor];
    r60 = [(id)r59 CGColor];
    r61 = [r1->_liveBadgeView layer];
    r62 = [(id)r61 setBorderColor:r60];
    r63 = [r1->_liveBadgeView setUserInteractionEnabled:0];
    r64 = [r1->_liveBadgeView setHidden:1];
    r65 = CAGradientLayer.layer;
    r1->_liveBadgeGrad = r65;
    r66 = [r1->_liveBadgeGrad setStartPoint:1];
    r67 = [r1->_liveBadgeGrad setEndPoint:1];
    r68 = [UIColor colorWithRed:1 green:@selector(tapAvatar) blue:64 alpha:v5];
    r69 = [(id)r68 CGColor];
    r70 = [UIColor colorWithRed:1 green:@selector(tapAvatar) blue:64 alpha:v5];
    r71 = [(id)r70 CGColor];
    r72 = [NSArray arrayWithObjects:&local_0x18 count:2];
    r73 = [r1->_liveBadgeGrad setColors:r72];
    r74 = [r1->_liveBadgeView layer];
    r75 = [(id)r74 addSublayer:r1->_liveBadgeGrad];
    r76 = [UILabel new];
    r1->_liveBadgeLabel = r76;
    r77 = [r1->_liveBadgeLabel setText:@"LIVE"];
    r78 = [UIFont systemFontOfSize:@"LIVE" weight:2];
    r79 = [r1->_liveBadgeLabel setFont:r78];
    r80 = [UIColor whiteColor];
    r81 = [r1->_liveBadgeLabel setTextColor:r80];
    r82 = [r1->_liveBadgeLabel setTextAlignment:1];
    r83 = [r1->_liveBadgeView addSubview:r1->_liveBadgeLabel];
    r84 = [r1->_avatarBtn addSubview:r1->_liveBadgeView];
    r85 = [UIButton buttonWithType:0];
    r1->_nameBtn = r85;
    r86 = [UIFont systemFontOfSize:0 weight:2];
    r87 = [r1->_nameBtn titleLabel];
    r88 = [(id)r87 setFont:r86];
    r89 = [r1->_nameBtn titleLabel];
    r90 = [(id)r89 setLineBreakMode:4];
    r91 = [r1->_nameBtn setContentHorizontalAlignment:1];
    r92 = [UIColor whiteColor];
    r93 = [r1->_nameBtn setTitleColor:r92 forState:0];
    r94 = [r1->_nameBtn addTarget:r1 action:@selector(tapName) forControlEvents:64];
    r95 = [(id)r1 addSubview:r1->_nameBtn];
    r96 = [UIButton buttonWithType:0];
    r1->_followPill = r96;
    r97 = [UIColor clearColor];
    r98 = [r1->_followPill setBackgroundColor:r97];
    r99 = [r1->_followPill layer];
    r100 = [(id)r99 setCornerRadius:8];
    r101 = [r1->_followPill layer];
    r102 = [(id)r101 setCornerCurve:(*kCACornerCurveContinuous)];
    r103 = [r1->_followPill layer];
    r104 = [(id)r103 setBorderWidth:1];
    r105 = [UIColor colorWithWhite:(*kCACornerCurveContinuous) alpha:@selector(tapName)];
    r106 = [(id)r105 CGColor];
    r107 = [r1->_followPill layer];
    r108 = [(id)r107 setBorderColor:r106];
    r109 = [UIFont systemFontOfSize:r106 weight:@selector(tapName)];
    r110 = [r1->_followPill titleLabel];
    r111 = [(id)r110 setFont:r109];
    r112 = [r1->_followPill setTitle:@"关注" forState:0];
    r113 = [UIColor whiteColor];
    r114 = [r1->_followPill setTitleColor:r113 forState:0];
    r115 = [r1->_followPill addTarget:r1 action:@selector(tapFollow) forControlEvents:64];
    r116 = [(id)r1 addSubview:r1->_followPill];
    r117 = [UILabel new];
    r1->_dateLabel = r117;
    r118 = [UIFont systemFontOfSize:r1->_followPill weight:@selector(tapFollow)];
    r119 = [r1->_dateLabel setFont:r118];
    r120 = [UIColor colorWithWhite:r118 alpha:@selector(tapFollow)];
    r121 = [r1->_dateLabel setTextColor:r120];
    r122 = [r1->_dateLabel setHidden:1];
    r123 = [r1->_dateLabel setUserInteractionEnabled:0];
    r124 = [(id)r1 addSubview:r1->_dateLabel];
    r125 = [UILabel new];
    r1->_noticeLabel = r125;
    r126 = [UIFont systemFontOfSize:r1->_dateLabel weight:@selector(tapFollow)];
    r127 = [r1->_noticeLabel setFont:r126];
    r128 = [UIColor colorWithWhite:r126 alpha:@selector(tapFollow)];
    r129 = [r1->_noticeLabel setTextColor:r128];
    r130 = [r1->_noticeLabel setLineBreakMode:4];
    r131 = [r1->_noticeLabel setHidden:1];
    r132 = [r1->_noticeLabel setUserInteractionEnabled:0];
    r133 = [(id)r1 addSubview:r1->_noticeLabel];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3d0d60;
    return r1;

label_0x3d0d60: ;

label_0x3d0d4c: ;
    return (id)DYVal();
}

// [0x3d0d64..0x3d13e8]
- (void)applyRingMode:(NSInteger)applyRingMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88;
    DYVal local_0x0, local_0x10, local_0x28, local_0x38;
    DYVal stack_chk_guard, v2, v3, v30, v4, v5, v8;
    self->_ringMode = applyRingMode;
    if (!applyRingMode) goto label_0x3d0f6c;
    r1 = hook_or_fn_0x45ee4c(self, v30, applyRingMode);
    if (!(r1 & 1)) goto label_0x3d0f6c;
    r2 = [self avatarView];
    r3 = [(id)r2 layer];
    r4 = [(id)r3 setBorderWidth:0.0];
    r5 = [self ringGradientLayer];
    r6 = [(id)r5 setHidden:0];
    if (applyRingMode == 3) goto label_0x3d112c;
    if (applyRingMode == 2) goto label_0x3d102c;
    if (applyRingMode != 1) goto label_0x3d13d4;
    r7 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r8 = [(id)r7 CGColor];
    r9 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r10 = [(id)r9 CGColor];
    r11 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r12 = [(id)r11 CGColor];
    r13 = [UIColor colorWithRed:0 green:v3 blue:v4 alpha:v5];
    r14 = [(id)r13 CGColor];
    r15 = [NSArray arrayWithObjects:&local_0x38 count:4];
    r16 = [self ringGradientLayer];
    r17 = [(id)r16 setColors:r15];
    r18 = [self ringGradientLayer];
    r19 = [(id)r18 setLocations:@[@(0.14), @(0.38), @(0.61), @(0.83)]];
    r20 = [self livePulseRing];
    r21 = [(id)r20 setHidden:1];
    r22 = [self livePulseRing];
    r23 = [(id)r22 layer];
    r24 = [(id)r23 removeAllAnimations];
    r25 = [self liveBadgeView];
    r26 = [(id)r25 setHidden:1];
    goto label_0x3d13d0;

label_0x3d0f6c: ;
    r27 = [(id)r25 ringGradientLayer];
    r28 = [(id)r27 setHidden:1];
    r29 = [(id)r25 livePulseRing];
    r30 = [(id)r29 setHidden:1];
    r31 = [(id)r25 livePulseRing];
    r32 = [(id)r31 layer];
    r33 = [(id)r32 removeAllAnimations];
    r34 = [(id)r25 liveBadgeView];
    r35 = [(id)r34 setHidden:1];
    r36 = [(id)r25 avatarView];
    r37 = [(id)r36 layer];
    r38 = [(id)r37 setBorderWidth:0.5];
    if ((*stack_chk_guard) != v8) goto label_0x3d13e4;
    return;
    r39 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r40 = [(id)r39 CGColor];
    r41 = [(id)r39 CGColor];
    r42 = [NSArray arrayWithObjects:&local_0x28 count:2];
    r43 = [(id)r36 ringGradientLayer];
    r44 = [(id)r43 setColors:r42];
    r45 = [(id)r36 ringGradientLayer];
    r46 = [(id)r45 setLocations:@[@(0.0), @(1.0)]];
    r47 = [(id)r36 livePulseRing];
    r48 = [(id)r47 setHidden:1];
    r49 = [(id)r36 livePulseRing];
    r50 = [(id)r49 layer];
    r51 = [(id)r50 removeAllAnimations];
    r52 = [(id)r36 liveBadgeView];
    r53 = [(id)r52 setHidden:1];
    goto label_0x3d13c8;

label_0x3d112c: ;
    r54 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r55 = [(id)r54 CGColor];
    r56 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r57 = [(id)r56 CGColor];
    r58 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r59 = [(id)r58 CGColor];
    r60 = [NSArray arrayWithObjects:&local_0x10 count:3];
    r61 = [(id)r52 ringGradientLayer];
    r62 = [(id)r61 setColors:r60];
    r63 = [(id)r52 ringGradientLayer];
    r64 = [(id)r63 setLocations:@[@(0.0), @(0.52), @(1.0)]];
    r65 = [(id)r52 liveBadgeView];
    r66 = [(id)r65 setHidden:0];
    r67 = [(id)r52 livePulseRing];
    r68 = [(id)r67 setHidden:0];
    r69 = [(id)r52 livePulseRing];
    r70 = [(id)r69 layer];
    r71 = [(id)r70 animationForKey:@"di_live_pulse"];
    if (r71) goto label_0x3d13d4;
    r72 = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    r73 = [(id)r72 setFromValue:@(1.0)];
    r74 = [(id)r72 setToValue:@(1.2)];
    r75 = [CABasicAnimation animationWithKeyPath:@"opacity"];
    r76 = [(id)r75 setFromValue:@(0.75)];
    r77 = [(id)r75 setToValue:@(0.0)];
    r78 = [CAAnimationGroup animation];
    r79 = [NSArray arrayWithObjects:&local_0x0 count:2];
    r80 = [(id)r78 setAnimations:r79];
    r81 = [(id)r78 setDuration:r79];
    r82 = [(id)r78 setRepeatCount:r79];
    r83 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseOut)];
    r84 = [(id)r78 setTimingFunction:r83];
    r85 = [(id)r78 setRemovedOnCompletion:0];
    r86 = [(id)r52 livePulseRing];
    r87 = [(id)r86 layer];
    r88 = [(id)r87 addAnimation:r78 forKey:@"di_live_pulse"];

label_0x3d13c8: ;

label_0x3d13d0: ;
    if ((*stack_chk_guard) != v8) goto label_0x3d13e4;
    return;

label_0x3d13e4: ;

label_0x3d102c: ;
label_0x3d13d4: ;
    return;
}

// [0x3d13e8..0x3d1c14]
- (void)tapAvatar {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal local_0x58, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v2, v30, v8;
    r1 = [self nativeAvatarElement];
    r2 = [self boundAuthorID];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x3d1454;
    r4 = hook_or_fn_0x3d3e04(r2, v30);
    r5 = [self boundAuthorID];
    r6 = [(id)r4 removeObjectForKey:r5];
    r7 = [self boundHasStory];
    if (!r7) goto label_0x3d1b58;
    if (!r1) goto label_0x3d14cc;
    r8 = hook_or_fn_0x3cd778(r1, @"colorRingFacade", r5);
    if (!r8) goto label_0x3d14cc;
    r9 = [self boundAuthorID];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x3d14c4;
    r11 = [self boundAuthorID];
    r12 = hook_or_fn_0x3d41cc(r8, r11, r5);

label_0x3d14c4: ;
    goto label_0x3d14d4;

label_0x3d14cc: ;

label_0x3d14d4: ;
    r13 = [self nativeRingTarget];
    if ((self & 1)) goto label_0x3d1514;
    if (r13) goto label_0x3d1514;
    r14 = hook_or_fn_0x3cd778(0, @"colorRingView");
    goto label_0x3d151c;
    r15 = [self boundAuthorID];
    r16 = hook_or_fn_0x44b418(r15, @"colorRingView");
    g_data_0x88bf09 = 1;
    if (!(1 & 1)) goto label_0x3d1564;
    if (!(1 & 1)) goto label_0x3d15c0;
    goto label_0x3d165c;

label_0x3d1564: ;
    r17 = [self boundAuthorModel];
    r18 = [self boundAuthorID];
    r19 = [self avatarBtn];
    r20 = hook_or_fn_0x44ba28(r17, r18, r19);
    if (!(v8 & 1)) goto label_0x3d15c0;
    if (!(r20 & 1)) goto label_0x3d165c;
    goto label_0x3d16dc;

label_0x3d15c0: ;
    r21 = DY_SDK_CALL(NSSelectorFromString, @"colorRingViewDidTap:");
    r22 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r21);
    if (!(r22 & 1)) goto label_0x3d1600;
    r23 = objc_msgSend(0, r21, r13);
    goto label_0x3d16dc;
    if (r21 != 1) goto label_0x3d1c10;
    r24 = DY_SDK_CALL(objc_begin_catch, r23, r21, r13);
    r25 = DY_SDK_CALL(objc_end_catch, r24, r21, r13);

label_0x3d1600: ;
    r26 = hook_or_fn_0x3cd778(0, @"transitionManager");
    r27 = DY_SDK_CALL(NSSelectorFromString, @"transferToStory25Feed", @"transitionManager");
    if (!r26) goto label_0x3d1658;
    r28 = DY_SDK_CALL(objc_opt_respondsToSelector, r26, r27);
    if (!(r28 & 1)) goto label_0x3d1658;
    r29 = objc_msgSend(r26, r27, v2);
    goto label_0x3d16dc;
    if (r27 != 1) goto label_0x3d1c10;
    r30 = DY_SDK_CALL(objc_begin_catch, r26, r27);
    r31 = DY_SDK_CALL(objc_end_catch, r30, r27);
    r32 = [self boundAuthorModel];
    r33 = [self boundAuthorID];
    r34 = [self avatarBtn];
    r35 = hook_or_fn_0x44ba28(r32, r33, r34);
    if ((r35 & 1)) goto label_0x3d16d8;
    if (!r13) goto label_0x3d16d8;
    r36 = DY_SDK_CALL(NSSelectorFromString, @"p_handleTap:", r33, r34);
    r37 = DY_SDK_CALL(objc_opt_respondsToSelector, r13, r36, r34);
    if (!(r37 & 1)) goto label_0x3d16d8;
    r38 = objc_msgSend(r13, r36, 0);
    goto label_0x3d16dc;

label_0x3d16d8: ;
    if (!(r35 & 1)) goto label_0x3d1798;
    g_data_0x88bf09 = 0;
    r39 = [self boundAuthorID];
    r40 = [(id)r39 length];
    if (((r40 == 0) & 1)) goto label_0x3d177c;
    r41 = [self boundAuthorID];
    r42 = hook_or_fn_0x44b5e4(r41);
    r43 = [self boundAuthorID];
    r44 = hook_or_fn_0x44b4e0(r43);
    r45 = hook_or_fn_0x45ee4c(r43);
    if (!r45) goto label_0x3d177c;
    r46 = DY_SDK_CALL(dispatch_time, 0, 0x14dc9380);
    r47 = DY_SDK_CALL(dispatch_after, r46, dispatch_main_q, &local_0x58);
    goto label_0x3d1bf8;
    if (dispatch_main_q != 1) goto label_0x3d1c10;
    r48 = DY_SDK_CALL(objc_begin_catch, 0, dispatch_main_q, &local_0x58);
    r49 = DY_SDK_CALL(objc_end_catch, r48, dispatch_main_q, &local_0x58);
    r50 = [self boundAuthorID];
    r51 = [self boundAuthorSecUID];
    r52 = [(id)r50 length];
    if (!r52) goto label_0x3d18f4;
    r53 = [NSMutableDictionary dictionary];
    r54 = hook_or_fn_0x3d4304(r53, dispatch_main_q, &local_0x58);
    r55 = [(id)r54 objectForKeyedSubscript:r50];
    r56 = [NSDictionary class];
    r57 = DY_SDK_CALL(objc_opt_isKindOfClass, r55, r56, r50);
    if (!(r57 & 1)) goto label_0x3d1830;
    r58 = [(id)r55 count];
    if (!r58) goto label_0x3d1830;
    r59 = [(id)r53 addEntriesFromDictionary:r55];
    goto label_0x3d18b4;

label_0x3d1830: ;
    r60 = [(id)r53 setObject:r50 forKeyedSubscript:@"author_id"];
    r61 = [(id)r51 length];
    if (!r61) goto label_0x3d1860;
    r62 = [(id)r53 setObject:r51 forKeyedSubscript:@"sec_uid"];

label_0x3d1860: ;
    r63 = hook_or_fn_0x3d4350();
    r64 = [(id)r63 objectForKeyedSubscript:r50];
    r65 = [(id)r64 length];
    if (!r65) goto label_0x3d189c;
    r66 = [(id)r53 setObject:r64 forKeyedSubscript:@"item_id"];

label_0x3d189c: ;
    r67 = [(id)r53 setObject:@"homepage_hot" forKeyedSubscript:@"enter_from"];

label_0x3d18b4: ;
    r68 = DY_SDK_CALL(NSSelectorFromString, @"AWERouter_stringByAddingQueryDict:");
    r69 = DY_SDK_CALL(objc_opt_respondsToSelector, @"aweme://story25/feed", r68);
    if (!(r69 & 1)) goto label_0x3d1918;
    r70 = objc_msgSend(@"aweme://story25/feed", r68, r53);
    goto label_0x3d191c;
    goto label_0x3d1b48;
    if (r68 != 1) goto label_0x3d1c10;
    r71 = DY_SDK_CALL(objc_begin_catch, r50, r68, r53);
    r72 = DY_SDK_CALL(objc_end_catch, r71, r68, r53);

label_0x3d1918: ;
    r73 = [NSString class];
    r74 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r73);
    if (!(r74 & 1)) goto label_0x3d1930;
    r75 = [0 length];
    if (r75) goto label_0x3d1ab0;

label_0x3d1930: ;
    r76 = [NSURLComponents componentsWithString:@"aweme://story25/feed"];
    r77 = [(id)r53 count];
    r78 = [NSMutableArray arrayWithCapacity:r77];
    r79 = [(id)r53 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (!r79) goto label_0x3d1a6c;

label_0x3d1994: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3d19a4;
    r80 = DY_SDK_CALL(objc_enumerationMutation, r53);

label_0x3d19a4: ;
    r81 = [(id)r53 objectForKeyedSubscript:v8[0]];
    r82 = [NSString class];
    r83 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r82, v8[0]);
    if ((r81 != 0) != 1) goto label_0x3d1a50;
    r84 = [NSNull null];
    if (((r81 == r84) & 1)) goto label_0x3d1a50;
    r85 = [NSString stringWithFormat:@"%@"];
    r86 = [NSURLQueryItem queryItemWithName:v8[0] value:r85];
    r87 = [(id)r78 addObject:r86];
    if ((0 + 1) < r79) goto label_0x3d1998;
    r88 = [(id)r53 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (r88) goto label_0x3d1994;
    r89 = [(id)r76 setQueryItems:r78];
    r90 = [(id)r76 URL];
    r91 = [(id)r90 absoluteString];

label_0x3d1ab0: ;
    r92 = [(id)r91 length];
    if (!r92) goto label_0x3d1b2c;
    r93 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:");
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x3d1ad4;
    r94 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r93);
    if ((r94 & 1)) goto label_0x3d1ae8;

label_0x3d1ad4: ;
    r95 = DY_SDK_CALL(NSSelectorFromString, @"openURLString:");
    if (((DY_SDK_CALL(NSClassFromString, @"AWERouter") == 0) & 1)) goto label_0x3d1b2c;
    r96 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r95);
    if (!(r96 & 1)) goto label_0x3d1b2c;
    r97 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r95, r91);
    goto label_0x3d16dc;
    if (r95 != 1) goto label_0x3d1c10;
    r98 = DY_SDK_CALL(objc_begin_catch, r50, r95, r91);
    r99 = DY_SDK_CALL(objc_end_catch, r98, r95, r91);
    g_data_0x88bf09 = 0;
    r100 = [self boundIsLive];
    if (((r1 == 0) ? 0 : r100) != 1) goto label_0x3d1bf0;
    r101 = hook_or_fn_0x3cd778(r1, @"viewModel", r91);
    r102 = DY_SDK_CALL(NSSelectorFromString, @"onNewLiveMarkViewClicked", @"viewModel", r91);
    if (!r101) goto label_0x3d1bbc;
    r103 = DY_SDK_CALL(objc_opt_respondsToSelector, r101, r102, r91);
    if (!(r103 & 1)) goto label_0x3d1bbc;
    r104 = objc_msgSend(r101, r102, r91);
    goto label_0x3d1bd4;
    if (r102 != 1) goto label_0x3d1c10;
    r105 = DY_SDK_CALL(objc_begin_catch, r104, r102, r91);
    r106 = DY_SDK_CALL(objc_end_catch, r105, r102, r91);

label_0x3d1bbc: ;
    r107 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r102);
    if (!(r107 & 1)) goto label_0x3d1bec;
    r108 = objc_msgSend(r1, r102, v2);
    goto label_0x3d1bf8;
    if (r102 != 1) goto label_0x3d1c10;
    r109 = DY_SDK_CALL(objc_begin_catch, r101, r102);
    r110 = DY_SDK_CALL(objc_end_catch, r109, r102);

label_0x3d1bf0: ;
    r111 = [self tapName];
    if ((*stack_chk_guard) != v8) goto label_0x3d1c0c;
    return;

label_0x3d1c0c: ;

label_0x3d1c10: ;
    r112 = __Unwind_Resume();

label_0x3d1454: ;
label_0x3d1514: ;
label_0x3d151c: ;
label_0x3d1658: ;
label_0x3d165c: ;
label_0x3d16dc: ;
label_0x3d177c: ;
label_0x3d1798: ;
label_0x3d18f4: ;
label_0x3d191c: ;
label_0x3d1998: ;
label_0x3d1a50: ;
label_0x3d1a6c: ;
label_0x3d1ae8: ;
label_0x3d1b2c: ;
label_0x3d1b48: ;
label_0x3d1b58: ;
label_0x3d1bd4: ;
label_0x3d1bec: ;
label_0x3d1bf8: ;
    return;
}

// [0x3d1c14..0x3d1ef8]
- (void)tapName {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal v30;
    r1 = [self boundAuthorID];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x3d1c70;
    r3 = hook_or_fn_0x3d3e04(r1, v30);
    r4 = [self boundAuthorID];
    r5 = [(id)r3 removeObjectForKey:r4];

label_0x3d1c70: ;
    r6 = [self nativeAuthorElement];
    r7 = DY_SDK_CALL(NSSelectorFromString, @"onAuthorLabelClicked:");
    if (!r6) goto label_0x3d1d28;
    r8 = hook_or_fn_0x3cd778(r6, @"viewModel");
    if (!r8) goto label_0x3d1ce8;
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, r7);
    if (!(r9 & 1)) goto label_0x3d1ce8;
    r10 = [self nativeAuthorButton];
    r11 = objc_msgSend(r8, r7, r10);
    goto label_0x3d1d0c;
    if (r7 != 1) goto label_0x3d1ef4;
    r12 = DY_SDK_CALL(objc_begin_catch, r11, r7, r10);
    r13 = DY_SDK_CALL(objc_end_catch, r12, r7, r10);
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, r6, r7, r10);
    if (!(r14 & 1)) goto label_0x3d1d24;
    r15 = [self nativeAuthorButton];
    r16 = objc_msgSend(r6, r7, r15);
    goto label_0x3d1ee4;
    if (r7 != 1) goto label_0x3d1ef4;
    r17 = DY_SDK_CALL(objc_begin_catch, r15, r7, r15);
    r18 = DY_SDK_CALL(objc_end_catch, r17, r7, r15);

label_0x3d1d28: ;
    r19 = [self nativeAuthorButton];
    if (!r19) goto label_0x3d1d60;
    r20 = [self nativeAuthorButton];
    r21 = hook_or_fn_0x3d3e80(r20);
    if ((r21 & 1)) goto label_0x3d1ee8;
    r22 = [self boundHasStory];
    if ((r22 & 1)) goto label_0x3d1dcc;
    r23 = [self boundIsLive];
    if ((r23 & 1)) goto label_0x3d1dcc;
    r24 = [self nativeAvatarElement];
    r25 = DY_SDK_CALL(NSSelectorFromString, @"onUserAvatarViewClicked:");
    if (!r24) goto label_0x3d1dc8;
    r26 = DY_SDK_CALL(objc_opt_respondsToSelector, r24, r25);
    if (!(r26 & 1)) goto label_0x3d1dc8;
    r27 = [self nativeAvatarTarget];
    r28 = objc_msgSend(r24, r25, r27);
    goto label_0x3d1d0c;
    if (r25 != 1) goto label_0x3d1ef4;
    r29 = DY_SDK_CALL(objc_begin_catch, r28, r25, r27);
    r30 = DY_SDK_CALL(objc_end_catch, r29, r25, r27);

label_0x3d1dcc: ;
    r31 = [self boundAuthorID];
    r32 = [(id)r31 length];
    if (!r32) goto label_0x3d1ecc;
    r33 = DY_SDK_CALL(NSSelectorFromString, @"transferToURLString:");
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x3d1e00;
    r34 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r33);
    if ((r34 & 1)) goto label_0x3d1e0c;
    r35 = DY_SDK_CALL(NSSelectorFromString, @"openURLString:", r33);
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x3d1ecc;
    r36 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWERouter"), r35);
    if (!(r36 & 1)) goto label_0x3d1ecc;
    r37 = [self boundAuthorSecUID];
    r38 = [(id)r37 length];
    r39 = [self boundAuthorID];
    if (!r38) goto label_0x3d1e84;
    r40 = [self boundAuthorSecUID];
    r41 = [NSString stringWithFormat:@"snssdk1128://user/profile/%@?sec_uid=%@"];
    goto label_0x3d1ea4;

label_0x3d1e84: ;
    r42 = [(id)r41 stringWithFormat:@"snssdk1128://user/profile/%@"];
    r43 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWERouter"), r35, r42);
    goto label_0x3d1ee4;
    if (r35 != 1) goto label_0x3d1ef4;
    r44 = DY_SDK_CALL(objc_begin_catch, r43, r35, r42);
    r45 = DY_SDK_CALL(objc_end_catch, r44, r35, r42);

label_0x3d1ecc: ;
    r46 = [self nativeAvatarTarget];
    r47 = hook_or_fn_0x3d3e80(r46);

label_0x3d1ee8: ;
    return;

label_0x3d1ef4: ;
    r48 = __Unwind_Resume();

label_0x3d1ce8: ;
label_0x3d1d0c: ;
label_0x3d1d24: ;
label_0x3d1d60: ;
label_0x3d1dc8: ;
label_0x3d1e00: ;
label_0x3d1e0c: ;
label_0x3d1ea4: ;
label_0x3d1ee4: ;
    return;
}

// [0x3d1ef8..0x3d1f78] // Keys: DYInsConfirmFollow
- (void)tapFollow {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    r1 = [self showingFollowedFeedback];
    *(v29 - 0x18) = /* weak */ self;
    r2 = hook_or_fn_0x45e8d4(@"DYInsConfirmFollow", ((r1 != 0) ? @"确认取消关注？" : @"确认关注该作者？"), &local_0x0);
    return;
    r3 = __Unwind_Resume((v29 - 0x18), ((r1 != 0) ? @"确认取消关注？" : @"确认关注该作者？"), &local_0x0);
    return;
}

// [0x3d1f78..0x3d2538]
- (void)performFollowAction {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99;
    DYVal local_0x38, local_0x8;
    DYVal v0, v3, v30, v4, w0, w1;
    double d0 = 0.0;
    r1 = [self nativeAvatarElement];
    r2 = [self nativeFollowTarget];
    r3 = [self boundAuthorID];
    r4 = [self showingFollowedFeedback];
    r5 = hook_or_fn_0x45c5d0(r4, v30);
    if (!r4) goto label_0x3d2040;
    if (!r5) goto label_0x3d1fe4;
    r6 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r7 = [(id)r6 impactOccurred];

label_0x3d1fe4: ;
    r8 = [self followFeedbackGen];
    r9 = [self setFollowFeedbackGen:(r8 + 1)];
    r10 = [self setShowingFollowedFeedback:0];
    r11 = [(id)r3 length];
    if (!r11) goto label_0x3d201c;
    r12 = hook_or_fn_0x3d3e04(r11, 0);
    r13 = [(id)r12 removeObjectForKey:r3];

label_0x3d201c: ;
    r14 = DY_SDK_CALL(NSSelectorFromString, @"onUnFollowViewClicked:");
    if (!r1) goto label_0x3d2078;
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r14);
    if (!(r15 & 1)) goto label_0x3d232c;
    r16 = objc_msgSend(r1, r14, r2);
    goto label_0x3d2388;

label_0x3d2040: ;
    if (!w0) goto label_0x3d2054;
    r17 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r18 = [(id)r17 impactOccurred];

label_0x3d2054: ;
    r19 = DY_SDK_CALL(NSSelectorFromString, @"onFollowViewClicked:");
    if (!r1) goto label_0x3d2084;
    r20 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r19);
    if (!(r20 & 1)) goto label_0x3d20a0;
    r21 = objc_msgSend(r1, r19, r2);
    goto label_0x3d20fc;

label_0x3d2078: ;
    if (!(0 & 1)) goto label_0x3d237c;
    goto label_0x3d2388;

label_0x3d2084: ;
    if (!(0 & 1)) goto label_0x3d20f0;
    goto label_0x3d20fc;
    if (w1 != 1) goto label_0x3d2534;
    r22 = DY_SDK_CALL(objc_begin_catch);
    r23 = DY_SDK_CALL(objc_end_catch, r22);
    r24 = hook_or_fn_0x3cd778(r1, @"viewModel");
    if (!r24) goto label_0x3d20e4;
    r25 = DY_SDK_CALL(objc_opt_respondsToSelector, r24, 0);
    if (!(r25 & 1)) goto label_0x3d20e4;
    r26 = objc_msgSend(r24, 0, r2);
    goto label_0x3d20e8;
    if (0 != 1) goto label_0x3d2534;
    r27 = DY_SDK_CALL(objc_begin_catch, r26, 0, r2);
    r28 = DY_SDK_CALL(objc_end_catch, r27, 0, r2);

label_0x3d20e4: ;
    if ((0 & 1)) goto label_0x3d20fc;

label_0x3d20f0: ;
    if (!r2) goto label_0x3d20fc;
    r29 = hook_or_fn_0x3d3e80(r2);
    r30 = [self setShowingFollowedFeedback:1];
    r31 = [(id)r3 length];
    if (!r31) goto label_0x3d214c;
    r32 = DY_SDK_CALL(CACurrentMediaTime, r31, 1);
    r33 = [NSNumber numberWithDouble:(d0 + 4)];
    r34 = hook_or_fn_0x3d3e04(r33, 1);
    r35 = [(id)r34 setObject:r33 forKeyedSubscript:r3];

label_0x3d214c: ;
    r36 = [self followFeedbackGen];
    r37 = [self setFollowFeedbackGen:(r36 + 1)];
    r38 = [self followPill];
    r39 = [(id)r38 setUserInteractionEnabled:1];
    r40 = [self followPill];
    r41 = [(id)r40 setHidden:0];
    r42 = [self followPill];
    r43 = [(id)r42 setAlpha:1];
    r44 = [self followPill];
    r45 = [(id)r44 setTitle:@"已关注" forState:0];
    r46 = [self followPill];
    r47 = [UIColor colorWithWhite:@"已关注" alpha:0];
    r48 = [(id)r46 setTitleColor:r47 forState:0];
    r49 = [UIColor colorWithWhite:r47 alpha:0];
    r50 = [(id)r49 CGColor];
    r51 = [self followPill];
    r52 = [(id)r51 layer];
    r53 = [(id)r52 setBorderColor:r50];
    r54 = [UIColor colorWithWhite:r50 alpha:0];
    r55 = [self followPill];
    r56 = [(id)r55 setBackgroundColor:r54];
    r57 = [self lastMaxWidth];
    if (1 <= 100) goto label_0x3d22c4;
    r58 = [self lastMaxWidth];
    goto label_0x3d22cc;

label_0x3d22c4: ;
    r59 = [(id)v0 bounds];
    r60 = DY_SDK_CALL(CGRectGetWidth, r59);

label_0x3d22cc: ;
    r61 = [self relayoutNameAndFollowWithShowFollow:1 followWidth:v3 maxWidth:v4];
    *&local_0x38 = /* weak */ self;
    r62 = DY_SDK_CALL(dispatch_time, 0, 0x14dc9380, 1);
    r63 = DY_SDK_CALL(dispatch_after, r62, dispatch_main_q, &local_0x8);
    goto label_0x3d2520;
    if (dispatch_main_q != 1) goto label_0x3d2534;
    r64 = DY_SDK_CALL(objc_begin_catch, &local_0x38, dispatch_main_q, &local_0x8);
    r65 = DY_SDK_CALL(objc_end_catch, r64, dispatch_main_q, &local_0x8);
    r66 = hook_or_fn_0x3cd778(r1, @"viewModel", &local_0x8);
    if (!r66) goto label_0x3d2370;
    r67 = DY_SDK_CALL(objc_opt_respondsToSelector, r66, (r36 + 1), &local_0x8);
    if (!(r67 & 1)) goto label_0x3d2370;
    r68 = objc_msgSend(r66, (r36 + 1), r2);
    goto label_0x3d2374;
    if ((r36 + 1) != 1) goto label_0x3d2534;
    r69 = DY_SDK_CALL(objc_begin_catch, r68, (r36 + 1), r2);
    r70 = DY_SDK_CALL(objc_end_catch, r69, (r36 + 1), r2);

label_0x3d2370: ;
    if ((0 & 1)) goto label_0x3d2388;

label_0x3d237c: ;
    if (!r2) goto label_0x3d2388;
    r71 = hook_or_fn_0x3d3e80(r2);

label_0x3d2388: ;
    r72 = [(id)r62 followPill];
    r73 = [(id)r72 layer];
    r74 = [(id)r73 removeAllAnimations];
    r75 = [(id)r62 followPill];
    r76 = [(id)r75 setHidden:0];
    r77 = [(id)r62 followPill];
    r78 = [(id)r77 setAlpha:1];
    r79 = [(id)r62 followPill];
    r80 = [(id)r79 setUserInteractionEnabled:1];
    r81 = [(id)r62 followPill];
    r82 = [(id)r81 setTitle:@"关注" forState:0];
    r83 = [(id)r62 followPill];
    r84 = [UIColor whiteColor];
    r85 = [(id)r83 setTitleColor:r84 forState:0];
    r86 = [UIColor colorWithWhite:r84 alpha:0];
    r87 = [(id)r86 CGColor];
    r88 = [(id)r62 followPill];
    r89 = [(id)r88 layer];
    r90 = [(id)r89 setBorderColor:r87];
    r91 = [UIColor clearColor];
    r92 = [(id)r62 followPill];
    r93 = [(id)r92 setBackgroundColor:r91];
    r94 = [(id)r62 lastMaxWidth];
    if (1 <= 100) goto label_0x3d2508;
    r95 = [(id)r62 lastMaxWidth];
    goto label_0x3d2510;

label_0x3d2508: ;
    r96 = [(id)v0 bounds];
    r97 = DY_SDK_CALL(CGRectGetWidth, r96);

label_0x3d2510: ;
    r98 = [(id)r62 relayoutNameAndFollowWithShowFollow:1 followWidth:v3 maxWidth:v4];
    return;

label_0x3d2534: ;
    r99 = __Unwind_Resume();

label_0x3d20a0: ;
label_0x3d20e8: ;
label_0x3d20fc: ;
label_0x3d232c: ;
label_0x3d2374: ;
label_0x3d2520: ;
    return;
}

// [0x3d2538..0x3d2748]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x10, local_0x50, local_0x68;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d12 = 0.0;
    r1 = [self isHidden];
    if ((r1 & 1)) goto label_0x3d2718;
    r2 = [self alpha];
    if (hitTest ls 0.01) goto label_0x3d2718;
    r3 = [self isUserInteractionEnabled];
    if (!r3) goto label_0x3d2718;
    r4 = [self followPill];
    if (r4) goto label_0x3d25b8;
    r5 = [NSNull null];

label_0x3d25b8: ;
    r6 = [self avatarBtn];
    if (r6) goto label_0x3d25e8;
    r7 = [NSNull null];

label_0x3d25e8: ;
    r8 = [self nameBtn];
    if (r8) goto label_0x3d2618;
    r9 = [NSNull null];

label_0x3d2618: ;
    r10 = [NSArray arrayWithObjects:&local_0x50 count:3];
    if (r8) goto label_0x3d263c;
    if (r6) goto label_0x3d2648;
    if (r4) goto label_0x3d2654;
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x10 objects:&local_0x68 count:16];
    if (!r11) goto label_0x3d26e4;

label_0x3d2670: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3d2680;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x3d2680: ;
    r13 = [UIView class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r13);
    if (!(r14 & 1)) goto label_0x3d26cc;
    r15 = [v8[0] isHidden];
    if ((r15 & 1)) goto label_0x3d26cc;
    r16 = [v8[0] alpha];
    if (d0 ls d12) goto label_0x3d26cc;
    r17 = [v8[0] isUserInteractionEnabled];
    if (!r17) goto label_0x3d26cc;
    r18 = [v8[0] convertPoint:self fromView:v3];
    r19 = [v8[0] bounds];
    r20 = DY_SDK_CALL(CGRectInset, r19, r13, self);
    r21 = DY_SDK_CALL(CGRectContainsPoint, r20, r13, self);
    if ((r21 & 1)) goto label_0x3d2738;
    if ((0 + 1) < r11) goto label_0x3d2674;
    r22 = [(id)r10 countByEnumeratingWithState:&local_0x10 objects:&local_0x68 count:16];
    if (r22) goto label_0x3d2670;
    r23 = [super hitTest:hitTest withEvent:&local_0x68];
    goto label_0x3d271c;

label_0x3d2718: ;
    if ((*stack_chk_guard) != v8) goto label_0x3d2744;
    return 0;
    goto label_0x3d271c;

label_0x3d2744: ;

label_0x3d263c: ;
label_0x3d2648: ;
label_0x3d2654: ;
label_0x3d2674: ;
label_0x3d26cc: ;
label_0x3d26e4: ;
label_0x3d271c: ;
label_0x3d2738: ;
    return (id)DYVal();
}

// [0x3d2748..0x3d2944]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x50, local_0x68;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d12 = 0.0;
    r1 = [super pointInside:pointInside withEvent:withEvent];
    if (!(r1 & 1)) goto label_0x3d2794;
    goto label_0x3d2910;
    r2 = [1 followPill];
    if (r2) goto label_0x3d27c8;
    r3 = [NSNull null];

label_0x3d27c8: ;
    r4 = [1 avatarBtn];
    if (r4) goto label_0x3d27f8;
    r5 = [NSNull null];

label_0x3d27f8: ;
    r6 = [1 nameBtn];
    if (r6) goto label_0x3d2828;
    r7 = [NSNull null];

label_0x3d2828: ;
    r8 = [NSArray arrayWithObjects:&local_0x50 count:3];
    if (r6) goto label_0x3d284c;
    if (r4) goto label_0x3d2858;
    if (r2) goto label_0x3d2864;
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x68 count:16];
    if (!r9) goto label_0x3d2900;

label_0x3d2884: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3d2894;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = [UIView class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r11);
    if (!(r12 & 1)) goto label_0x3d28e8;
    r13 = [(*v8)[0] isHidden];
    if ((r13 & 1)) goto label_0x3d28e8;
    r14 = [(*v8)[0] alpha];
    if (d0 ls d12) goto label_0x3d28e8;
    r15 = [(*v8)[0] isUserInteractionEnabled];
    if (!r15) goto label_0x3d28e8;
    r16 = [(*v8)[0] convertPoint:1 fromView:v3];
    r17 = [(*v8)[0] bounds];
    r18 = DY_SDK_CALL(CGRectInset, r17, r11, 1);
    r19 = DY_SDK_CALL(CGRectContainsPoint, r18, r11, 1);
    if ((r19 & 1)) goto label_0x3d2908;
    if ((0 + 1) < r9) goto label_0x3d2888;
    r20 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x68 count:16];
    if (r20) goto label_0x3d2884;

label_0x3d2900: ;
    goto label_0x3d290c;

label_0x3d2908: ;

label_0x3d2910: ;
    if ((*stack_chk_guard) != v8) goto label_0x3d2940;
    return 1;

label_0x3d2940: ;

label_0x3d2794: ;
label_0x3d284c: ;
label_0x3d2858: ;
label_0x3d2864: ;
label_0x3d2888: ;
label_0x3d2894: ;
label_0x3d28e8: ;
label_0x3d290c: ;
    return (BOOL)DYVal();
}

// [0x3d2944..0x3d3494]
- (void)relayoutNameAndFollowWithShowFollow:(BOOL)showFollow followWidth:(double)followWidth maxWidth:(double)maxWidth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97;
    DYVal r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161;
    DYVal r162;
    DYVal local_0x100, local_0x108, local_0x148, local_0x150, local_0x158, local_0x190, local_0x58, local_0x60, local_0x68, local_0xa8, local_0xb0, local_0xb8;
    DYVal local_0xf8;
    double ftmp22 = 0.0;
    DYVal v0, v2, v29, v3, v30;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self ringMode];
    if (!r1) goto label_0x3d2990;
    r2 = hook_or_fn_0x45ee4c(r1, v30, showFollow, followWidth);
    goto label_0x3d2998;

label_0x3d2990: ;

label_0x3d2998: ;
    r3 = hook_or_fn_0x45d250();
    if (!r3) goto label_0x3d29b8;
    r4 = hook_or_fn_0x45d294(r3);
    if (!r4) goto label_0x3d3118;

label_0x3d29b8: ;

label_0x3d29bc: ;
    r5 = hook_or_fn_0x45cce4();
    if (!r5) goto label_0x3d29e4;
    r6 = [self riskNoticeText];
    r7 = [(id)r6 length];
    goto label_0x3d29e8;

label_0x3d29e4: ;

label_0x3d29e8: ;
    r8 = [self noticeLabel];
    r9 = [(id)r8 setHidden:r6];
    if ((r6 & 1)) goto label_0x3d2a34;
    r10 = [self riskNoticeText];
    r11 = [self noticeLabel];
    r12 = [(id)r11 setText:r10];

label_0x3d2a34: ;
    r13 = [self nameBtn];
    r14 = [(id)r13 titleLabel];
    r15 = [(id)r14 sizeThatFits:v2];
    if (!0) goto label_0x3d2c30;
    r16 = [UIFont systemFontOfSize:v2 weight:v3];
    r17 = [self publishDateText];
    r18 = [self dateLabel];
    r19 = [(id)r18 textColor];
    r20 = hook_or_fn_0x45e488(r17, r16, r19);
    r21 = [(id)r20 size];
    if ((11.5 + 4) <= ((((((d9 - d8) + -8) - d11) - d8) - d12) + -8)) goto label_0x3d2b80;
    ftmp22 = ((((d9 - d8) + -8) - d11) - ((((((d9 - d8) + -8) - d10) - d12) + -8) - (11.5 + 4)));

label_0x3d2b80: ;
    r23 = [self dateLabel];
    r24 = [(id)r23 setFont:r16];
    r25 = [self dateLabel];
    r26 = [(id)r25 setAttributedText:r20];
    r27 = [self dateLabel];
    r28 = [(id)r27 setLineBreakMode:4];
    r29 = [self dateLabel];
    r30 = [(id)r29 setAdjustsFontSizeToFitWidth:0];
    r31 = [self dateLabel];
    r32 = [(id)r31 setMinimumScaleFactor:0];
    goto label_0x3d2c38;

label_0x3d2c30: ;
    r33 = [self avatarBtn];
    r34 = [(id)r33 setTransform:(v29 - 0xd0)];
    r35 = [self nameBtn];
    r36 = [(id)r35 setTransform:(v29 - 0xd0)];
    r37 = [self followPill];
    r38 = [(id)r37 setTransform:(v29 - 0xd0)];
    r39 = [self dateLabel];
    r40 = [(id)r39 setTransform:(v29 - 0xd0)];
    r41 = [self noticeLabel];
    r42 = [(id)r41 setTransform:(v29 - 0xd0)];
    r43 = [self avatarBtn];
    if (!(0 & 1)) goto label_0x3d2f2c;
    r44 = [(id)r43 setFrame:CGRectMake(0.0, -3.8, 43.6, d3)];
    r45 = [self avatarView];
    r46 = [(id)r45 setFrame:CGRectMake(3.8, -3.8, 36, d3)];
    r47 = [CATransaction begin];
    r48 = [CATransaction setDisableActions:1];
    r49 = [self avatarBtn];
    r50 = [(id)r49 bounds];
    r51 = [self ringGradientLayer];
    r52 = [(id)r51 setFrame:CGRectMake(3.8, -3.8, 36, d3)];
    r53 = [self avatarBtn];
    r54 = [(id)r53 bounds];
    r55 = [self ringMaskLayer];
    r56 = [(id)r55 setFrame:CGRectMake(3.8, -3.8, 36, d3)];
    r57 = [self avatarBtn];
    r58 = [(id)r57 bounds];
    r59 = DY_SDK_CALL(CGRectInset, r58, 1);
    r60 = [UIBezierPath bezierPathWithOvalInRect:1];
    r61 = [(id)r60 CGPath];
    r62 = [self ringMaskLayer];
    r63 = [(id)r62 setPath:r61];
    r64 = [CATransaction commit];
    r65 = [self avatarBtn];
    r66 = [(id)r65 bounds];
    r67 = [self livePulseRing];
    r68 = [(id)r67 setFrame:CGRectMake(3.8, -3.8, 36, d3)];
    r69 = [self livePulseRing];
    r70 = [(id)r69 layer];
    r71 = [(id)r70 setCornerRadius:21.8];
    r72 = [self liveBadgeView];
    r73 = [(id)r72 setFrame:CGRectMake(7.8, 33.6, 28, 12)];
    r74 = [self liveBadgeView];
    r75 = [(id)r74 bounds];
    r76 = [self liveBadgeGrad];
    r77 = [(id)r76 setFrame:CGRectMake(7.8, 33.6, 28, 12)];
    r78 = [self liveBadgeView];
    r79 = [(id)r78 bounds];
    r80 = [self liveBadgeLabel];
    goto label_0x3d2f68;

label_0x3d2f2c: ;
    r81 = [(id)r76 setFrame:CGRectMake(0.0, 0.0, 36, d3)];
    r82 = [self avatarBtn];
    r83 = [(id)r82 bounds];
    r84 = [self avatarView];

label_0x3d2f68: ;
    r85 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];
    r86 = [self nameBtn];
    if (!0) goto label_0x3d3054;
    r87 = [(id)r86 setFrame:CGRectMake(8, -2, d2, 19)];
    r88 = [self followPill];
    r89 = [(id)r88 setHidden:v2];
    if (!showFollow) goto label_0x3d3018;
    r90 = [self nameBtn];
    r91 = [(id)r90 frame];
    r92 = DY_SDK_CALL(CGRectGetMaxX, r91);
    r93 = [self followPill];
    r94 = [(id)r93 setFrame:CGRectMake(8, -3, d2, 21)];

label_0x3d3018: ;
    r95 = [self dateLabel];
    r96 = [(id)r95 setHidden:r90];
    if ((r90 & 1)) goto label_0x3d3178;
    if (!(showFollow & 1)) goto label_0x3d3138;
    r97 = [self followPill];
    goto label_0x3d3144;

label_0x3d3054: ;
    r98 = [(id)r90 setFrame:CGRectMake(d0, 9.5, d2, 17)];
    r99 = [self followPill];
    r100 = [(id)r99 setHidden:v2];
    if (!showFollow) goto label_0x3d30d4;
    r101 = [self nameBtn];
    r102 = [(id)r101 frame];
    r103 = DY_SDK_CALL(CGRectGetMaxX, r102);
    r104 = [self followPill];
    r105 = [(id)r104 setFrame:CGRectMake(d0, 5.65, d2, 24.7)];

label_0x3d30d4: ;
    r106 = [self dateLabel];
    r107 = [(id)r106 setHidden:r101];
    if ((r101 & 1)) goto label_0x3d31f8;
    if (!(showFollow & 1)) goto label_0x3d31ac;
    r108 = [self followPill];
    goto label_0x3d31c0;

label_0x3d3118: ;
    r109 = [self publishDateText];
    r110 = [(id)r109 length];
    goto label_0x3d29bc;

label_0x3d3138: ;
    r111 = [(id)v0 nameBtn];
    r112 = [(id)r111 frame];
    r113 = DY_SDK_CALL(CGRectGetMaxX, r112);
    r114 = [self dateLabel];
    r115 = [(id)r114 setFrame:CGRectMake(d0, -0.5, d2, 16)];

label_0x3d3178: ;
    r116 = [self noticeLabel];
    goto label_0x3d31f0;

label_0x3d31ac: ;
    r117 = [(id)v0 nameBtn];
    r118 = [(id)r117 frame];
    r119 = DY_SDK_CALL(CGRectGetMaxX, r118);
    r120 = [self dateLabel];

label_0x3d31f0: ;
    r121 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x3d31f8: ;
    r122 = hook_or_fn_0x45073c(@"avatar", (v29 - 0xd8), (v29 - 0xe0), (v29 - 0xe8));
    r123 = DY_SDK_CALL(CGAffineTransformMakeScale, r122, (v29 - 0xd8), (v29 - 0xe0), (v29 - 0xe8));
    r124 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r123, (v29 - 0xd8), (v29 - 0xe0), (v29 - 0xe8));
    r125 = DY_SDK_CALL(CGAffineTransformConcat, (v29 - 0xd0), &local_0x190, (v29 - 0xe0), (v29 - 0xe8));
    r126 = [self avatarBtn];
    r127 = [(id)r126 setTransform:(v29 - 0xd0)];
    r128 = [self avatarBtn];
    r129 = [(id)r128 setAlpha:d0];
    r130 = hook_or_fn_0x45073c(@"nickname", &local_0x158, &local_0x150, &local_0x148);
    r131 = DY_SDK_CALL(CGAffineTransformMakeScale, r130, &local_0x158, &local_0x150, &local_0x148);
    r132 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r131, &local_0x158, &local_0x150, &local_0x148);
    r133 = DY_SDK_CALL(CGAffineTransformConcat, (v29 - 0xd0), &local_0x190, &local_0x150, &local_0x148);
    r134 = [self nameBtn];
    r135 = [(id)r134 setTransform:(v29 - 0xd0)];
    r136 = [self nameBtn];
    r137 = [(id)r136 setAlpha:d0];
    r138 = hook_or_fn_0x45073c(@"follow", &local_0x108, &local_0x100, &local_0xf8);
    r139 = DY_SDK_CALL(CGAffineTransformMakeScale, r138, &local_0x108, &local_0x100, &local_0xf8);
    r140 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r139, &local_0x108, &local_0x100, &local_0xf8);
    r141 = DY_SDK_CALL(CGAffineTransformConcat, (v29 - 0xd0), &local_0x190, &local_0x100, &local_0xf8);
    r142 = [self followPill];
    r143 = [(id)r142 setTransform:(v29 - 0xd0)];
    r144 = [self showingFollowedFeedback];
    if ((r144 & 1)) goto label_0x3d3384;
    r145 = [self followPill];
    r146 = [(id)r145 setAlpha:d0];

label_0x3d3384: ;
    r147 = hook_or_fn_0x45073c(@"notice", &local_0xb8, &local_0xb0, &local_0xa8);
    r148 = DY_SDK_CALL(CGAffineTransformMakeScale, r147, &local_0xb8, &local_0xb0, &local_0xa8);
    r149 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r148, &local_0xb8, &local_0xb0, &local_0xa8);
    r150 = DY_SDK_CALL(CGAffineTransformConcat, (v29 - 0xd0), &local_0x190, &local_0xb0, &local_0xa8);
    r151 = [self noticeLabel];
    r152 = [(id)r151 setTransform:(v29 - 0xd0)];
    r153 = [self noticeLabel];
    r154 = [(id)r153 setAlpha:d0];
    r155 = hook_or_fn_0x45073c(@"publishDate", &local_0x68, &local_0x60, &local_0x58);
    r156 = DY_SDK_CALL(CGAffineTransformMakeScale, r155, &local_0x68, &local_0x60, &local_0x58);
    r157 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r156, &local_0x68, &local_0x60, &local_0x58);
    r158 = DY_SDK_CALL(CGAffineTransformConcat, (v29 - 0xd0), &local_0x190, &local_0x60, &local_0x58);
    r159 = [self dateLabel];
    r160 = [(id)r159 setTransform:(v29 - 0xd0)];
    r161 = [self dateLabel];
    r162 = [(id)r161 setAlpha:d0];
    return;

label_0x3d2c38: ;
label_0x3d3144: ;
label_0x3d31c0: ;
    return;
}

// [0x3d3494..0x3d3888]
- (void)layoutWithName:(id)name authorID:(id)authorID showFollow:(BOOL)showFollow maxWidth:(double)maxWidth {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal v0, v2, v3, v4;
    double d9 = 0.0;
    r1 = [self setLastMaxWidth:name];
    r2 = [((name == 0) ? @"" : name) hasPrefix:@"@"];
    if (!r2) goto label_0x3d34f8;
    r3 = [((name == 0) ? @"" : name) length];
    if (r3 < 2) goto label_0x3d34f8;
    r4 = [((name == 0) ? @"" : name) substringFromIndex:1];

label_0x3d34f8: ;
    r5 = [self nameBtn];
    r6 = [(id)r5 setTitle:r4 forState:0];
    r7 = [self nameBtn];
    r8 = hook_or_fn_0x394ed4(r7, r4, 0);
    if (!r8) goto label_0x3d354c;
    goto label_0x3d3584;

label_0x3d354c: ;
    r9 = hook_or_fn_0x394ea0();
    if (!r9) goto label_0x3d356c;
    goto label_0x3d3584;

label_0x3d356c: ;
    r10 = [0[0xbb0] whiteColor];

label_0x3d3584: ;
    r11 = [(id)r7 setTitleColor:r10 forState:0];
    if (!1) goto label_0x3d3594;

label_0x3d3594: ;
    if (r8) goto label_0x3d359c;
    r12 = authorID.length;
    if (!r12) goto label_0x3d35ec;
    r13 = [self boundAuthorID];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x3d35f4;
    r15 = [self boundAuthorID];
    r16 = [(id)r15 isEqualToString:authorID];
    if (!(r16 & 1)) goto label_0x3d3648;
    goto label_0x3d35f8;

label_0x3d35ec: ;
    goto label_0x3d35f8;

label_0x3d35f4: ;
    r17 = authorID.length;
    if (!r17) goto label_0x3d3634;
    r18 = [self boundAuthorID];
    r19 = [(id)r18 length];
    if (!0) goto label_0x3d3624;

label_0x3d3624: ;
    if (!r12) goto label_0x3d3640;
    if (((r19 == 0) & 1)) goto label_0x3d3650;
    goto label_0x3d36a8;

label_0x3d3634: ;
    if ((0 & 1)) goto label_0x3d3620;
    goto label_0x3d3624;

label_0x3d3640: ;
    if (0) goto label_0x3d3650;
    goto label_0x3d36a8;
    r20 = [self setBoundAuthorID:authorID];
    r21 = [self setShowingFollowedFeedback:0];
    r22 = [self followFeedbackGen];
    r23 = [self setFollowFeedbackGen:(r22 + 1)];
    r24 = [self followPill];
    r25 = [(id)r24 setAlpha:1];
    r26 = [self followPill];
    r27 = [(id)r26 setUserInteractionEnabled:1];

label_0x3d36a8: ;
    r28 = [self showingFollowedFeedback];
    if (!r28) goto label_0x3d36c0;
    goto label_0x3d386c;
    r29 = authorID.length;
    if (!r29) goto label_0x3d370c;
    r30 = hook_or_fn_0x3d3e04(r29, 1);
    r31 = [(id)r30 objectForKeyedSubscript:authorID];
    if (!r31) goto label_0x3d373c;
    r32 = DY_SDK_CALL(CACurrentMediaTime, r30, authorID);
    r33 = [(id)r31 doubleValue];
    if (d9 <= 56) goto label_0x3d3720;
    goto label_0x3d3860;

label_0x3d370c: ;
    if (showFollow) goto label_0x3d3744;

label_0x3d3714: ;
    goto label_0x3d3864;

label_0x3d3720: ;
    r34 = hook_or_fn_0x3d3e04();
    r35 = [(id)r34 removeObjectForKey:authorID];

label_0x3d373c: ;
    if (!(showFollow & 1)) goto label_0x3d3714;

label_0x3d3744: ;
    r36 = [self followPill];
    r37 = [(id)r36 setTitle:@"关注" forState:0];
    r38 = [self followPill];
    r39 = [UIColor whiteColor];
    r40 = [(id)r38 setTitleColor:r39 forState:0];
    r41 = [UIColor colorWithWhite:r39 alpha:0];
    r42 = [(id)r41 CGColor];
    r43 = [self followPill];
    r44 = [(id)r43 layer];
    r45 = [(id)r44 setBorderColor:r42];
    r46 = [UIColor clearColor];
    r47 = [self followPill];
    r48 = [(id)r47 setBackgroundColor:r46];
    r49 = [self followPill];
    r50 = [(id)r49 setAlpha:1];
    r51 = [self followPill];
    r52 = [(id)r51 setUserInteractionEnabled:1];

label_0x3d386c: ;
    r53 = [(id)v0 relayoutNameAndFollowWithShowFollow:v2 followWidth:v3 maxWidth:v4];
    return;

label_0x3d359c: ;
label_0x3d35f8: ;
label_0x3d3620: ;
label_0x3d3648: ;
label_0x3d3650: ;
label_0x3d36c0: ;
label_0x3d3860: ;
label_0x3d3864: ;
    return;
}

// [0x3d3888..0x3d3894]
- (id)avatarBtn {
    return self->_avatarBtn;
}

// [0x3d3894..0x3d38c0]
- (void)setAvatarBtn:(id)avatarBtn {
    self->_avatarBtn = avatarBtn;
    return;
}

// [0x3d38c0..0x3d38cc]
- (id)avatarView {
    return self->_avatarView;
}

// [0x3d38cc..0x3d38f8]
- (void)setAvatarView:(id)avatarView {
    self->_avatarView = avatarView;
    return;
}

// [0x3d38f8..0x3d3904]
- (id)ringGradientLayer {
    return self->_ringGradientLayer;
}

// [0x3d3904..0x3d3930]
- (void)setRingGradientLayer:(id)ringGradientLayer {
    self->_ringGradientLayer = ringGradientLayer;
    return;
}

// [0x3d3930..0x3d393c]
- (id)ringMaskLayer {
    return self->_ringMaskLayer;
}

// [0x3d393c..0x3d3968]
- (void)setRingMaskLayer:(id)ringMaskLayer {
    self->_ringMaskLayer = ringMaskLayer;
    return;
}

// [0x3d3968..0x3d3974]
- (id)livePulseRing {
    return self->_livePulseRing;
}

// [0x3d3974..0x3d39a0]
- (void)setLivePulseRing:(id)livePulseRing {
    self->_livePulseRing = livePulseRing;
    return;
}

// [0x3d39a0..0x3d39ac]
- (id)liveBadgeView {
    return self->_liveBadgeView;
}

// [0x3d39ac..0x3d39d8]
- (void)setLiveBadgeView:(id)liveBadgeView {
    self->_liveBadgeView = liveBadgeView;
    return;
}

// [0x3d39d8..0x3d39e4]
- (id)liveBadgeGrad {
    return self->_liveBadgeGrad;
}

// [0x3d39e4..0x3d3a10]
- (void)setLiveBadgeGrad:(id)liveBadgeGrad {
    self->_liveBadgeGrad = liveBadgeGrad;
    return;
}

// [0x3d3a10..0x3d3a1c]
- (id)liveBadgeLabel {
    return self->_liveBadgeLabel;
}

// [0x3d3a1c..0x3d3a48]
- (void)setLiveBadgeLabel:(id)liveBadgeLabel {
    self->_liveBadgeLabel = liveBadgeLabel;
    return;
}

// [0x3d3a48..0x3d3a54]
- (NSInteger)ringMode {
    return self->_ringMode;
}

// [0x3d3a54..0x3d3a60]
- (void)setRingMode:(NSInteger)ringMode {
    self->_ringMode = ringMode;
    return;
}

// [0x3d3a60..0x3d3a7c]
- (id)nativeRingTarget {
    return self->_nativeRingTarget;
}

// [0x3d3a7c..0x3d3a8c]
- (void)setNativeRingTarget:(id)nativeRingTarget {
    self->_nativeRingTarget = nativeRingTarget;
    return;
}

// [0x3d3a8c..0x3d3a98]
- (id)nameBtn {
    return self->_nameBtn;
}

// [0x3d3a98..0x3d3ac4]
- (void)setNameBtn:(id)nameBtn {
    self->_nameBtn = nameBtn;
    return;
}

// [0x3d3ac4..0x3d3ad0]
- (id)followPill {
    return self->_followPill;
}

// [0x3d3ad0..0x3d3afc]
- (void)setFollowPill:(id)followPill {
    self->_followPill = followPill;
    return;
}

// [0x3d3afc..0x3d3b08]
- (id)dateLabel {
    return self->_dateLabel;
}

// [0x3d3b08..0x3d3b34]
- (void)setDateLabel:(id)dateLabel {
    self->_dateLabel = dateLabel;
    return;
}

// [0x3d3b34..0x3d3b40]
- (id)noticeLabel {
    return self->_noticeLabel;
}

// [0x3d3b40..0x3d3b6c]
- (void)setNoticeLabel:(id)noticeLabel {
    self->_noticeLabel = noticeLabel;
    return;
}

// [0x3d3b6c..0x3d3b78]
- (id)publishDateText {
    return self->_publishDateText;
}

// [0x3d3b78..0x3d3b84]
- (void)setPublishDateText:(id)publishDateText {
    self->_publishDateText = publishDateText;
    return;
}

// [0x3d3b84..0x3d3b90]
- (id)riskNoticeText {
    return self->_riskNoticeText;
}

// [0x3d3b90..0x3d3b9c]
- (void)setRiskNoticeText:(id)riskNoticeText {
    self->_riskNoticeText = riskNoticeText;
    return;
}

// [0x3d3b9c..0x3d3bb8]
- (id)nativeAvatarTarget {
    return self->_nativeAvatarTarget;
}

// [0x3d3bb8..0x3d3bc8]
- (void)setNativeAvatarTarget:(id)nativeAvatarTarget {
    self->_nativeAvatarTarget = nativeAvatarTarget;
    return;
}

// [0x3d3bc8..0x3d3be4]
- (id)nativeFollowTarget {
    return self->_nativeFollowTarget;
}

// [0x3d3be4..0x3d3bf4]
- (void)setNativeFollowTarget:(id)nativeFollowTarget {
    self->_nativeFollowTarget = nativeFollowTarget;
    return;
}

// [0x3d3bf4..0x3d3c10]
- (id)nativeAvatarElement {
    return self->_nativeAvatarElement;
}

// [0x3d3c10..0x3d3c20]
- (void)setNativeAvatarElement:(id)nativeAvatarElement {
    self->_nativeAvatarElement = nativeAvatarElement;
    return;
}

// [0x3d3c20..0x3d3c3c]
- (id)nativeAuthorElement {
    return self->_nativeAuthorElement;
}

// [0x3d3c3c..0x3d3c4c]
- (void)setNativeAuthorElement:(id)nativeAuthorElement {
    self->_nativeAuthorElement = nativeAuthorElement;
    return;
}

// [0x3d3c4c..0x3d3c68]
- (id)nativeAuthorButton {
    return self->_nativeAuthorButton;
}

// [0x3d3c68..0x3d3c78]
- (void)setNativeAuthorButton:(id)nativeAuthorButton {
    self->_nativeAuthorButton = nativeAuthorButton;
    return;
}

// [0x3d3c78..0x3d3c84]
- (id)boundAuthorID {
    return self->_boundAuthorID;
}

// [0x3d3c84..0x3d3c90]
- (void)setBoundAuthorID:(id)boundAuthorID {
    self->_boundAuthorID = boundAuthorID;
    return;
}

// [0x3d3c90..0x3d3c9c]
- (id)boundAuthorSecUID {
    return self->_boundAuthorSecUID;
}

// [0x3d3c9c..0x3d3ca8]
- (void)setBoundAuthorSecUID:(id)boundAuthorSecUID {
    self->_boundAuthorSecUID = boundAuthorSecUID;
    return;
}

// [0x3d3ca8..0x3d3cc4]
- (id)boundAuthorModel {
    return self->_boundAuthorModel;
}

// [0x3d3cc4..0x3d3cd4]
- (void)setBoundAuthorModel:(id)boundAuthorModel {
    self->_boundAuthorModel = boundAuthorModel;
    return;
}

// [0x3d3cd4..0x3d3ce0]
- (id)requestedAvatarURL {
    return self->_requestedAvatarURL;
}

// [0x3d3ce0..0x3d3cec]
- (void)setRequestedAvatarURL:(id)requestedAvatarURL {
    self->_requestedAvatarURL = requestedAvatarURL;
    return;
}

// [0x3d3cec..0x3d3cf8]
- (BOOL)boundHasStory {
    return self->_boundHasStory;
}

// [0x3d3cf8..0x3d3d04]
- (void)setBoundHasStory:(BOOL)boundHasStory {
    self->_boundHasStory = boundHasStory;
    return;
}

// [0x3d3d04..0x3d3d10]
- (BOOL)boundIsLive {
    return self->_boundIsLive;
}

// [0x3d3d10..0x3d3d1c]
- (void)setBoundIsLive:(BOOL)boundIsLive {
    self->_boundIsLive = boundIsLive;
    return;
}

// [0x3d3d1c..0x3d3d28]
- (BOOL)showingFollowedFeedback {
    return self->_showingFollowedFeedback;
}

// [0x3d3d28..0x3d3d34]
- (void)setShowingFollowedFeedback:(BOOL)showingFollowedFeedback {
    self->_showingFollowedFeedback = showingFollowedFeedback;
    return;
}

// [0x3d3d34..0x3d3d40]
- (NSUInteger)followFeedbackGen {
    return self->_followFeedbackGen;
}

// [0x3d3d40..0x3d3d4c]
- (void)setFollowFeedbackGen:(NSUInteger)followFeedbackGen {
    self->_followFeedbackGen = followFeedbackGen;
    return;
}

// [0x3d3d4c..0x3d3d58]
- (double)lastMaxWidth {
    return self->_lastMaxWidth;
}

// [0x3d3d58..0x3d3d64]
- (void)setLastMaxWidth:(double)lastMaxWidth {
    self->_lastMaxWidth = lastMaxWidth;
    return;
}

// [0x3d3d64..0x3d3e04]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
