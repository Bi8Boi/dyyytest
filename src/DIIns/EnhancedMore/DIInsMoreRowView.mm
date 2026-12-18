// ============================================================================
//  DIInsMoreRowView.mm
//  Subsystem : DIIns / EnhancedMore
//  Hierarchy : DIInsMoreRowView : UIView
//  Layout    : Binary Class @ 0x887a28 | Instance Size: 72 bytes
//  Members   : 8 ivars, 8 properties, 30 methods, 6 helper/hook funcs
//  Class Refs: AWEOpenURLMessage, AWEPlayInteractionLongPressPanelController, AWERouter, CABasicAnimation, CAMediaTimingFunction, DIInsFakeLongPressGesture, DIInsMoreHitView, NSCharacterSet (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3ce3c4..0x3ce3f4]
DYVal hook_or_fn_0x3ce3c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] iconView];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

// [0x3ce3f4..0x3ce434]
DYVal hook_or_fn_0x3ce3f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] iconView];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r2;
}

// [0x3cf824..0x3cf848]
DYVal hook_or_fn_0x3cf824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3cf848(*(arg0 + 0x20), arg1, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x3cf848..0x3cfd60] // Refs: AWEPlayInteractionLongPressPanelController, NSDictionary, NSMutableArray, UIGestureRecognizer
DYVal hook_or_fn_0x3cf848(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x160, local_0x20, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v2, v29, v30, v8, w1;
    if (!arg0) goto label_0x3cfccc;
    r1 = hook_or_fn_0x3cfd60(arg0, v30, arg2, arg3);
    if ((r1 & 1)) goto label_0x3cfccc;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionLongPressPanelController")) goto label_0x3cfa3c;
    r2 = [NSMutableArray array];
    r3 = hook_or_fn_0x3cd778(arg0, @"panelController", arg2, arg3);
    if (!r3) goto label_0x3cf910;
    r4 = [(id)r2 addObject:r3];
    r5 = hook_or_fn_0x3cd778(r3, @"panelsDic", r3, arg3);
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, r3, arg3);
    if (!(r7 & 1)) goto label_0x3cf90c;
    r8 = [(id)r5 allValues];
    r9 = [(id)r2 addObjectsFromArray:r8];

label_0x3cf910: ;
    r10 = [(id)arg0 childViewControllers];
    r11 = [(id)r10 count];
    if (!r11) goto label_0x3cf948;
    r12 = [(id)arg0 childViewControllers];
    r13 = [(id)r2 addObjectsFromArray:r12];

label_0x3cf948: ;
    r14 = DY_SDK_CALL(NSSelectorFromString, @"showPanel");
    r15 = DY_SDK_CALL(NSSelectorFromString, @"showOnVideo");
    r16 = [(id)r2 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (!r16) goto label_0x3cfa14;

label_0x3cf984: ;

label_0x3cf988: ;
    if ((*v8) == (*v8)) goto label_0x3cf998;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x3cf998: ;
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionLongPressPanelController"));
    if (!(r18 & 1)) goto label_0x3cf9fc;
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], r14);
    if (!(r19 & 1)) goto label_0x3cf9d4;
    r20 = objc_msgSend(v8[0], r14, v2);
    goto label_0x3cfa28;
    if (r14 != 1) goto label_0x3cfd5c;
    r21 = DY_SDK_CALL(objc_begin_catch, r20, r14);
    r22 = DY_SDK_CALL(objc_end_catch, r21, r14);

label_0x3cf9d4: ;
    r23 = DY_SDK_CALL(objc_opt_respondsToSelector, v8[0], r15);
    if (!(r23 & 1)) goto label_0x3cf9fc;
    r24 = objc_msgSend(v8[0], r15, v2);
    goto label_0x3cfa28;
    if (r15 != 1) goto label_0x3cfd5c;
    r25 = DY_SDK_CALL(objc_begin_catch, r24, r15);
    r26 = DY_SDK_CALL(objc_end_catch, r25, r15);
    if ((0 + 1) < r16) goto label_0x3cf988;
    r27 = [(id)r2 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (r27) goto label_0x3cf984;
    goto label_0x3cfa40;
    goto label_0x3cfcc8;
    r28 = DY_SDK_CALL(NSSelectorFromString, @"showDislikeOnVideo", r15, &local_0xa0, (v29 - 0xe0));
    r29 = [@[@"panelDelegate", @"panelController"] countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (!r29) goto label_0x3cfaf0;

label_0x3cfa6c: ;
    if ((*v8) == (*v8)) goto label_0x3cfa7c;
    r30 = DY_SDK_CALL(objc_enumerationMutation, @[@"panelDelegate", @"panelController"]);

label_0x3cfa7c: ;
    r31 = hook_or_fn_0x3cd778(arg0, v8[0]);
    if (!r31) goto label_0x3cfabc;
    r32 = DY_SDK_CALL(objc_opt_respondsToSelector, r31, r28);
    if (!(r32 & 1)) goto label_0x3cfabc;
    r33 = objc_msgSend(r31, r28, v2);

label_0x3cfab0: ;
    r34 = hook_or_fn_0x3cfd60(arg0);
    if ((r34 & 1)) goto label_0x3cfca8;
    if ((0 + 1) < r29) goto label_0x3cfa70;
    goto label_0x3cfae0;
    if (w1 != 1) goto label_0x3cfd5c;
    r35 = DY_SDK_CALL(objc_begin_catch, r31);
    r36 = DY_SDK_CALL(objc_end_catch, r35);
    goto label_0x3cfab0;
    r37 = [@[@"panelDelegate", @"panelController"] countByEnumeratingWithState:&local_0x60 objects:&local_0x160 count:16];
    if (r37) goto label_0x3cfa6c;

label_0x3cfaf0: ;
    r38 = [(id)arg0 viewIfLoaded];
    r39 = hook_or_fn_0x3cd778(arg0, @"dislikeGesture");
    r40 = [UIGestureRecognizer class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r39, r40);
    if (!(r41 & 1)) goto label_0x3cfb48;
    r42 = hook_or_fn_0x3cfed8(r41, r40);
    if ((r42 & 1)) goto label_0x3cfcc0;

label_0x3cfb60: ;
    if (!r38) goto label_0x3cfcec;
    r43 = [(id)r38 window];
    if (((r38 == r43) & 1)) goto label_0x3cfce4;
    r44 = [(id)r38 gestureRecognizers];
    r45 = [(id)r44 countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (!r45) goto label_0x3cfc5c;

label_0x3cfbb4: ;
    if ((*v8) == (*r38)) goto label_0x3cfbc4;
    r46 = DY_SDK_CALL(objc_enumerationMutation, r44);

label_0x3cfbc4: ;
    r47 = [UILongPressGestureRecognizer class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r47);
    if (!(r48 & 1)) goto label_0x3cfc44;
    r49 = [v8[0] description];
    r50 = [((r49 == 0) ? @"" : r49) containsString:@"Speed"];
    if ((r50 & 1)) goto label_0x3cfc40;
    r51 = [((r49 == 0) ? @"" : r49) containsString:@"speed"];
    if ((r51 & 1)) goto label_0x3cfc40;
    r52 = [((r49 == 0) ? @"" : r49) containsString:@"Rate"];
    if ((r52 & 1)) goto label_0x3cfc40;
    r53 = hook_or_fn_0x3cfed8(v8[0], r38, @"Rate");
    if ((r53 & 1)) goto label_0x3cfcb0;
    if ((0 + 1) < r45) goto label_0x3cfbb8;
    r54 = [(id)r44 countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (r54) goto label_0x3cfbb4;
    r55 = [(id)r38 class];
    r56 = DY_SDK_CALL(NSStringFromClass, r55, r38, &local_0x20, &local_0xe0);
    r57 = [(id)r56 containsString:@"FeedViewCell"];
    if ((r57 & 1)) goto label_0x3cfce4;
    r58 = [(id)r38 superview];
    goto label_0x3cfb60;
    goto label_0x3cfcc8;

label_0x3cfcc8: ;
    if ((*stack_chk_guard) != v8) goto label_0x3cfd40;
    return arg0;

label_0x3cfce4: ;
    goto label_0x3cfcf0;

label_0x3cfcec: ;

label_0x3cfcf0: ;
    r59 = hook_or_fn_0x3cd778(arg0, @"awemeBaseViewController");
    r60 = DY_SDK_CALL(NSSelectorFromString, @"pinch_showLongPressPanelWithContext:completion:", @"awemeBaseViewController");
    if (!r59) goto label_0x3cfd38;
    r61 = DY_SDK_CALL(objc_opt_respondsToSelector, r59, r60);
    if (!(r61 & 1)) goto label_0x3cfd54;
    r62 = objc_msgSend(r59, r60, 0);
    goto label_0x3cfcbc;

label_0x3cfd38: ;
    goto label_0x3cfcbc;

label_0x3cfd40: ;
    if (w1 != 1) goto label_0x3cfd5c;
    r63 = DY_SDK_CALL(objc_begin_catch);
    r64 = DY_SDK_CALL(objc_end_catch, r63);

label_0x3cfd54: ;
    goto label_0x3cfcbc;

label_0x3cfd5c: ;
    r65 = __Unwind_Resume();

label_0x3cf90c: ;
label_0x3cf9fc: ;
label_0x3cfa14: ;
label_0x3cfa28: ;
label_0x3cfa3c: ;
label_0x3cfa40: ;
label_0x3cfa70: ;
label_0x3cfabc: ;
label_0x3cfae0: ;
label_0x3cfb48: ;
label_0x3cfbb8: ;
label_0x3cfc40: ;
label_0x3cfc44: ;
label_0x3cfc5c: ;
label_0x3cfca8: ;
label_0x3cfcb0: ;
label_0x3cfcbc: ;
label_0x3cfcc0: ;
label_0x3cfccc: ;
    return (DYVal)DYVal();
}

// [0x3cfd60..0x3cfed8]
DYVal hook_or_fn_0x3cfd60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"isLongPressPanelShowing", v30, arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3cfdb4;
    r3 = objc_msgSend(arg0, r1, arg2);
    if (!(r3 & 1)) goto label_0x3cfdb8;
    goto label_0x3cfeb8;
    if (r1 != 1) goto label_0x3cfed4;
    r4 = DY_SDK_CALL(objc_begin_catch, arg0, r1, arg2, arg3);
    r5 = DY_SDK_CALL(objc_end_catch, r4, r1, arg2, arg3);

label_0x3cfdb8: ;
    r6 = [(id)arg0 viewIfLoaded];
    r7 = [(id)r6 window];
    if (!r7) goto label_0x3cfea0;
    r8 = [(id)r7 subviews];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r9) goto label_0x3cfeb0;

label_0x3cfe1c: ;
    if ((*v8) == (*v8)) goto label_0x3cfe2c;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x3cfe2c: ;
    r11 = [v8[0] class];
    r12 = DY_SDK_CALL(NSStringFromClass, r11);
    r13 = [v8[0] isHidden];
    if ((r13 & 1)) goto label_0x3cfe84;
    r14 = [v8[0] alpha];
    if (d0 > d8) goto label_0x3cfe84;
    r15 = [(id)r12 containsString:@"LongPress"];
    if ((r15 & 1)) goto label_0x3cfea8;
    r16 = [(id)r12 containsString:@"DUXSheet"];
    if ((r16 & 1)) goto label_0x3cfea8;
    r17 = [(id)r12 containsString:@"DUXBasicSheet"];
    if ((r17 & 1)) goto label_0x3cfea8;
    if ((0 + 1) < r9) goto label_0x3cfe20;
    r18 = [(id)r8 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r18) goto label_0x3cfe1c;
    goto label_0x3cfeb0;

label_0x3cfea0: ;
    goto label_0x3cfeb4;
    if ((*stack_chk_guard) != v8) goto label_0x3cfed0;
    return 1;

label_0x3cfed0: ;

label_0x3cfed4: ;
    r19 = __Unwind_Resume();

label_0x3cfdb4: ;
label_0x3cfe20: ;
label_0x3cfe84: ;
label_0x3cfea8: ;
label_0x3cfeb0: ;
label_0x3cfeb4: ;
label_0x3cfeb8: ;
    return (DYVal)DYVal();
}

// [0x3cfed8..0x3d0128] // Refs: DIInsFakeLongPressGesture, NSCharacterSet
DYVal hook_or_fn_0x3cfed8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v30, v8;
    if (!arg0) goto label_0x3d008c;
    r1 = hook_or_fn_0x3cd778(arg0, @"_targets", v30, arg3);
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r2) goto label_0x3d00f8;

label_0x3cff58: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3cff6c;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x3cff6c: ;
    r4 = hook_or_fn_0x3cd778(v8[0], @"_target");
    r5 = [v8[0] description];
    r6 = [((r5 == 0) ? @"" : r5) rangeOfString:@"action="];
    if (r4 == 0) goto label_0x3d0064;
    r7 = [((r5 == 0) ? @"" : r5) substringFromIndex:(r6 + @"_target")];
    r8 = [NSCharacterSet characterSetWithCharactersInString:@", )>"];
    r9 = [(id)r7 rangeOfCharacterFromSet:r8];
    if (r9 != 9223372036854775807) goto label_0x3d0024;
    goto label_0x3d0038;

label_0x3d0024: ;
    r10 = [(id)v0 substringToIndex:r9];
    r11 = DY_SDK_CALL(NSSelectorFromString, r10, r9);
    if (!r11) goto label_0x3d0048;
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, r11, r9);
    if ((r12 & 1)) goto label_0x3d0094;
    if ((0 + 1) < r2) goto label_0x3cff60;
    r13 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r13) goto label_0x3cff58;
    goto label_0x3d00fc;

label_0x3d008c: ;
    goto label_0x3d0108;

label_0x3d0094: ;
    r14 = [DIInsFakeLongPressGesture new];
    r15 = [(0 + 1) view];
    r16 = [(id)r14 setDi_hostView:((r15 == 0) ? (*(*stack_chk_guard)) : r15)];
    r17 = [(id)r4 performSelector:0 withObject:r14];
    goto label_0x3d00fc;

label_0x3d00f8: ;

label_0x3d00fc: ;
    if ((*stack_chk_guard) != v8) goto label_0x3d0124;
    return 0;

label_0x3d0124: ;

label_0x3cff60: ;
label_0x3d0038: ;
label_0x3d0048: ;
label_0x3d0064: ;
label_0x3d0108: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsMoreRowView

@implementation DIInsMoreRowView

// [0x3ce434..0x3ce60c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x28;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3ce5e4;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setClipsToBounds:0];
    r1->_appliedMusicMode = -1;
    r5 = [[DIInsMoreHitView alloc] initWithFrame:CGRectMake(frame, d1, d2, d3)];
    r1->_hitView = r5;
    *&local_0x28 = /* weak */ r1;
    r6 = [r1->_hitView setOnTap:&local_0x0];
    r7 = [(id)r1 addSubview:r1->_hitView];
    r8 = [UIImageView new];
    r1->_musicCoverIV = r8;
    r9 = [r1->_musicCoverIV setContentMode:2];
    r10 = [r1->_musicCoverIV setClipsToBounds:1];
    r11 = [r1->_musicCoverIV setUserInteractionEnabled:0];
    r12 = [UIColor colorWithWhite:0 alpha:v3];
    r13 = [r1->_musicCoverIV setBackgroundColor:r12];
    r14 = [UIColor colorWithWhite:r12 alpha:v3];
    r15 = [(id)r14 CGColor];
    r16 = [r1->_musicCoverIV layer];
    r17 = [(id)r16 setBorderColor:r15];
    r18 = [r1->_musicCoverIV layer];
    r19 = [(id)r18 setBorderWidth:1.8];
    r20 = [r1->_musicCoverIV setHidden:1];
    r21 = [(id)r1 addSubview:r1->_musicCoverIV];
    if (g_data_0x88f688) goto label_0x3ce5d8;
    r22 = [NSHashTable weakObjectsHashTable];
    g_data_0x88f688 = r22;
    r23 = [(id)g_data_0x88f688 addObject:r1];

label_0x3ce5e4: ;
    return r1;
    goto label_0x3ce600;
    r24 = __Unwind_Resume(r1);

label_0x3ce5d8: ;
label_0x3ce600: ;
    return (id)DYVal();
}

// [0x3ce60c..0x3ce650]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self->_altTimer invalidate];
    self->_altTimer = 0;
    r2 = [super dealloc];
    return;
}

// [0x3ce650..0x3ce6a4]
- (void)stopAltTimer {
    DYVal r1, r2, r3;
    r1 = [self altTimer];
    if (!r1) goto label_0x3ce69c;
    r2 = [self altTimer];
    r3 = [(id)r2 invalidate];
    [self setAltTimer:0];
    return;

label_0x3ce69c: ;
    return;
}

// [0x3ce6a4..0x3ce7b0]
- (void)startAltTimerIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [self appliedMusicMode];
    if (r1 != 3) goto label_0x3ce788;
    r2 = [self window];
    if (!r2) goto label_0x3ce788;
    r3 = [self altTimer];
    if (r3) goto label_0x3ce780;
    *&local_0x28 = /* weak */ self;
    r4 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    r5 = [self setAltTimer:r4];
    r6 = [NSRunLoop mainRunLoop];
    r7 = [self altTimer];
    r8 = [(id)r6 addTimer:r7 forMode:(*NSRunLoopCommonModes)];

label_0x3ce780: ;
    return;

label_0x3ce788: ;
    [(id)r7 stopAltTimer];
    return;
    goto label_0x3ce7a4;
    r9 = __Unwind_Resume(r7);

label_0x3ce7a4: ;
    return;
}

// [0x3ce7b0..0x3ce91c]
- (void)applyAltVisibilityAnimated:(BOOL)applyAltVisibilityAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40, local_0x68, local_0x98;
    DYVal stack_chk_guard, v5, v6, v7, v8;
    r1 = [self altShowingMusic];
    if (!applyAltVisibilityAnimated) goto label_0x3ce868;
    r2 = [UIView animateWithDuration:6 delay:&local_0x68 usingSpringWithDamping:&local_0x40 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x3ce8f0;
    (&local_0x68[0x10])(&local_0x68, _cmd, 6, &local_0x68);
    return;
    r3 = [self musicCoverIV];
    r4 = [(id)r3 setHidden:6];
    r5 = [self hitView];
    r6 = [(id)r5 subviews];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x98 count:16];
    if (!r7) goto label_0x3ce8ec;

label_0x3ce8bc: ;
    if ((*v8) == (*&local_0x68[0x10])) goto label_0x3ce8cc;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [(*v8)[0] setHidden:r1];
    if ((0 + 1) < r7) goto label_0x3ce8c0;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x98 count:16];
    if (r10) goto label_0x3ce8bc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x3ce918;
    return;

label_0x3ce918: ;

label_0x3ce868: ;
label_0x3ce8c0: ;
label_0x3ce8cc: ;
label_0x3ce8ec: ;
label_0x3ce8f0: ;
    return;
}

// [0x3ce91c..0x3ce96c]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x3ce960;
    r3 = [self startAltTimerIfNeeded];
    goto label_0x3ce964;

label_0x3ce960: ;
    r4 = [(id)v0 stopAltTimer];

label_0x3ce964: ;
    return;
}

// [0x3ce96c..0x3cf094]
- (void)syncMusicModeForVC:(id)syncMusicModeForVC {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal local_0x110, local_0x30, local_0x70, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    r1 = hook_or_fn_0x45e65c(syncMusicModeForVC, v30, syncMusicModeForVC);
    if (!r1) goto label_0x3ce9f0;
    r2 = hook_or_fn_0x3cd778(syncMusicModeForVC, @"model", syncMusicModeForVC);
    r3 = hook_or_fn_0x3cd778(r2, @"music", syncMusicModeForVC);
    r4 = hook_or_fn_0x3cd778(r3, @"musicID", syncMusicModeForVC);
    if (!r4) goto label_0x3ceb08;
    goto label_0x3ceb24;

label_0x3ce9f0: ;
    r5 = [self stopAltTimer];
    r6 = [self musicCoverIV];
    r7 = [(id)r6 setHidden:1];
    r8 = [self musicCoverIV];
    r9 = [(id)r8 setAlpha:1];
    r10 = [self musicCoverIV];
    r11 = [(id)r10 setTransform:&local_0xe0];
    r12 = [self musicCoverIV];
    r13 = [(id)r12 layer];
    r14 = [(id)r13 removeAllAnimations];
    r15 = [self hitView];
    r16 = [(id)r15 subviews];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (!r17) goto label_0x3ceaf8;

label_0x3ceab4: ;
    if ((*v8) == (*v8)) goto label_0x3ceac4;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x3ceac4: ;
    r19 = [v8[0] setHidden:0];
    r20 = [v8[0] setAlpha:1];
    r21 = [v8[0] setTransform:&local_0xe0];
    if ((0 + 1) < r17) goto label_0x3ceab8;
    r22 = [(id)r16 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (r22) goto label_0x3ceab4;
    r23 = [self setAppliedMusicMode:0];
    goto label_0x3cf054;

label_0x3ceb08: ;
    r24 = hook_or_fn_0x3cd778(r16, @"idStr");
    r25 = DY_SDK_CALL(objc_opt_respondsToSelector, r24, @selector(description));
    if (!(r25 & 1)) goto label_0x3ceb54;
    r26 = [(id)r24 description];
    goto label_0x3ceb58;

label_0x3ceb54: ;

label_0x3ceb58: ;
    r27 = [self setCurrentMusicID:v2];
    r28 = syncMusicModeForVC.view;
    r29 = hook_or_fn_0x3d0128(r28, @"AWEMusicCoverButton", 0);
    r30 = hook_or_fn_0x45c090(r29, @"AWEMusicCoverButton", 0);
    if (!r30) goto label_0x3cebdc;
    r31 = [self musicCoverIV];
    r32 = [(id)r31 setImage:r30];
    r33 = [self setLoadedMusicCoverURL:@""];
    goto label_0x3cecd0;

label_0x3cebdc: ;
    r34 = hook_or_fn_0x45c1e4(r2);
    r35 = [(id)r34 length];
    if (!r35) goto label_0x3ceccc;
    r36 = [self loadedMusicCoverURL];
    r37 = [(id)r34 isEqualToString:r36];
    if ((r37 & 1)) goto label_0x3ceccc;
    r38 = [self setLoadedMusicCoverURL:r34];
    r39 = [NSURL URLWithString:r34];
    if (!r39) goto label_0x3cecc8;
    *&local_0xe0 = /* weak */ self;
    r40 = [NSURLSession sharedSession];
    r41 = [(id)r40 dataTaskWithURL:r39 completionHandler:&local_0x70];
    r42 = [(id)r41 resume];

label_0x3cecd0: ;
    r43 = [self appliedMusicMode];
    if (r43 != r1) goto label_0x3cecf4;
    if (r1 != 3) goto label_0x3cf03c;
    r44 = [self startAltTimerIfNeeded];
    goto label_0x3cf03c;
    r45 = [self setAppliedMusicMode:r1];
    r46 = [self musicCoverIV];
    r47 = [(id)r46 layer];
    r48 = [(id)r47 removeAllAnimations];
    if (r1 != 3) goto label_0x3ced80;
    r49 = [self musicCoverIV];
    r50 = [(id)r49 layer];
    r51 = [(id)r50 setCornerRadius:7];
    r52 = [self setAltShowingMusic:1];
    r53 = [self applyAltVisibilityAnimated:0];
    r54 = [self startAltTimerIfNeeded];
    goto label_0x3cf038;

label_0x3ced80: ;
    r55 = [self stopAltTimer];
    r56 = [self hitView];
    r57 = [(id)r56 subviews];
    r58 = [(id)r57 countByEnumeratingWithState:&local_0x30 objects:&local_0x110 count:16];
    if (!r58) goto label_0x3cee14;

label_0x3cedc8: ;
    if ((*v8) == (*v8)) goto label_0x3cedd8;
    r59 = DY_SDK_CALL(objc_enumerationMutation, r57);

label_0x3cedd8: ;
    r60 = [v8[0] setHidden:1];
    r61 = [v8[0] setAlpha:1];
    r62 = [v8[0] setTransform:&local_0xe0];
    if ((0 + 1) < r58) goto label_0x3cedcc;
    r63 = [(id)r57 countByEnumeratingWithState:&local_0x30 objects:&local_0x110 count:16];
    if (r63) goto label_0x3cedc8;
    r64 = [self musicCoverIV];
    r65 = [(id)r64 setHidden:0];
    r66 = [self musicCoverIV];
    r67 = [(id)r66 setAlpha:1];
    r68 = [self musicCoverIV];
    r69 = [(id)r68 setTransform:&local_0xe0];
    r70 = [self musicCoverIV];
    r71 = [(id)r70 layer];
    if (!(r1 == 1)) goto label_0x3cef88;
    r72 = [(id)r71 setCornerRadius:7];
    r73 = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
    r74 = [(id)r73 setFromValue:@(0.96)];
    r75 = [(id)r73 setToValue:@(1.06)];
    r76 = [(id)r73 setDuration:@(1.06)];
    r77 = [(id)r73 setAutoreverses:1];
    r78 = [(id)r73 setRepeatCount:1];
    r79 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseInEaseOut)];
    r80 = [(id)r73 setTimingFunction:r79];
    r81 = [(id)r73 setRemovedOnCompletion:0];
    r82 = [self musicCoverIV];
    r83 = [(id)r82 layer];
    r84 = [(id)r83 addAnimation:r73 forKey:@"di_music_sq_pulse"];
    goto label_0x3cf038;

label_0x3cef88: ;
    r85 = [(id)r73 setCornerRadius:15];
    r86 = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
    r87 = [(id)r86 setFromValue:@(0.0)];
    r88 = [(id)r86 setToValue:@(6.283185307179586)];
    r89 = [(id)r86 setDuration:@(6.283185307179586)];
    r90 = [(id)r86 setRepeatCount:@(6.283185307179586)];
    r91 = [(id)r86 setRemovedOnCompletion:0];
    r92 = [self musicCoverIV];
    r93 = [(id)r92 layer];
    r94 = [(id)r93 addAnimation:r86 forKey:@"di_music_disc_spin"];
    r95 = [self setNeedsLayout];
    if ((*stack_chk_guard) != 0x7f800000) goto label_0x3cf06c;
    return;

label_0x3cf06c: ;
    goto label_0x3cf080;

label_0x3cf080: ;
    goto label_0x3cf090;
    r96 = __Unwind_Resume(&local_0xe0);

label_0x3ceab8: ;
label_0x3ceaf8: ;
label_0x3ceb24: ;
label_0x3cecc8: ;
label_0x3ceccc: ;
label_0x3cecf4: ;
label_0x3cedcc: ;
label_0x3cee14: ;
label_0x3cf038: ;
label_0x3cf03c: ;
label_0x3cf054: ;
label_0x3cf090: ;
    return;
}

// [0x3cf094..0x3cf0b0]
- (CGSize)intrinsicContentSize {
    return CGSizeMake(80, 34);
}

// [0x3cf0b0..0x3cf18c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d12 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self hitView];
    r7 = [(id)r6 setFrame:CGRectMake((d9 + -44), 51, 48, 44)];
    r8 = [self appliedMusicMode];
    r9 = [self musicCoverIV];
    r10 = [(id)r9 setFrame:CGRectMake((d9 - (d12 + -24)), 30, 48, 44)];
    return;
}

// [0x3cf18c..0x3cf1f4]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super pointInside:pointInside withEvent:withEvent];
    if (!(r1 & 1)) goto label_0x3cf1c8;
    goto label_0x3cf1e8;

label_0x3cf1c8: ;
    r2 = [1 hitView];
    r3 = [(id)r2 frame];
    r4 = DY_SDK_CALL(CGRectInset, r3);
    r5 = DY_SDK_CALL(CGRectContainsPoint, r4);

label_0x3cf1e8: ;
    return r5;
}

// [0x3cf1f4..0x3cf388]
- (BOOL)isVisiblyActiveInWindow:(id)isVisiblyActiveInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self window];
    if (!r1) goto label_0x3cf28c;
    if (!isVisiblyActiveInWindow) goto label_0x3cf24c;
    r2 = [self window];
    if (r2 == isVisiblyActiveInWindow) goto label_0x3cf250;
    goto label_0x3cf28c;
    r3 = [self isHidden];
    if ((r3 & 1)) goto label_0x3cf28c;
    r4 = [self alpha];
    if (isVisiblyActiveInWindow > 0.05) goto label_0x3cf28c;
    r5 = [self hitView];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectIsEmpty, r6, v30, isVisiblyActiveInWindow);
    if (!(r7 & 1)) goto label_0x3cf2a0;

label_0x3cf28c: ;
    return 0;

label_0x3cf2a0: ;
    r8 = [0 superview];
    if (!r8) goto label_0x3cf304;

label_0x3cf2b8: ;
    r9 = [0 window];
    if (r8 == r9) goto label_0x3cf304;
    r10 = [(id)r8 isHidden];
    if ((r10 & 1)) goto label_0x3cf37c;
    r11 = [(id)r8 alpha];
    if (d0 > d8) goto label_0x3cf37c;
    r12 = [(id)r8 superview];
    if (r12) goto label_0x3cf2b8;
    r13 = [0 hitView];
    r14 = [0 hitView];
    r15 = [(id)r14 bounds];
    r16 = [0 window];
    r17 = [(id)r13 convertRect:r16 toView:v3];
    r18 = [0 window];
    r19 = [(id)r18 bounds];
    r20 = DY_SDK_CALL(CGRectIntersectsRect, r19, r16);
    goto label_0x3cf380;

label_0x3cf37c: ;
    goto label_0x3cf290;

label_0x3cf24c: ;
label_0x3cf250: ;
label_0x3cf290: ;
label_0x3cf304: ;
label_0x3cf380: ;
    return (BOOL)DYVal();
}

// [0x3cf388..0x3cf41c]
- (BOOL)isWindowPointInHotzone:(CGPoint)isWindowPointInHotzone {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v3;
    r1 = [self window];
    r2 = [self isVisiblyActiveInWindow:r1];
    if (!r2) goto label_0x3cf410;
    r3 = [self hitView];
    r4 = [self window];
    r5 = [(id)r3 convertPoint:r4 fromView:v3];
    r6 = [self hitView];
    r7 = [(id)r6 pointInside:0 withEvent:v3];
    goto label_0x3cf414;

label_0x3cf410: ;

label_0x3cf414: ;
    return v0;
}

// [0x3cf41c..0x3cf6b4]
- (void)handleMoreTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x10, local_0x58, local_0x80, local_0x88;
    DYVal stack_chk_guard, v0, v2, v30, v8, w1;
    double d0 = 0.0;
    r1 = DY_SDK_CALL(CACurrentMediaTime, self, v30);
    if ((d0 - 0) > 0.25) goto label_0x3cf688;
    g_data_0x88bc70 = d0;
    r2 = hook_or_fn_0x45c5d0(r1, v30);
    if (!r2) goto label_0x3cf464;
    r3 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r4 = [(id)r3 impactOccurred];

label_0x3cf464: ;
    r5 = [self interactionVC];
    if (!r5) goto label_0x3cf488;
    goto label_0x3cf49c;

label_0x3cf488: ;
    r6 = hook_or_fn_0x02c6b4(self);
    r7 = hook_or_fn_0x45e65c(r5);
    if ((r7 - 1) >= 2) goto label_0x3cf5e4;

label_0x3cf4ac: ;
    r8 = [self currentMusicID];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x3cf608;
    r10 = [self currentMusicID];
    r11 = [NSString stringWithFormat:@"aweme://music/detail/%@"];
    if (DY_SDK_CALL(NSClassFromString, @"AWEOpenURLMessage")) goto label_0x3cf510;
    if (!DY_SDK_CALL(NSClassFromString, @"AWERouter")) goto label_0x3cf594;

label_0x3cf510: ;
    r12 = [@[@"transferToURLString:", @"openURLString:"] countByEnumeratingWithState:&local_0x10 objects:&local_0x88 count:16];
    if (!r12) goto label_0x3cf594;

label_0x3cf53c: ;
    if ((*v8) == (*v8)) goto label_0x3cf54c;
    r13 = DY_SDK_CALL(objc_enumerationMutation, @[@"transferToURLString:", @"openURLString:"]);
    r14 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, v0, r14);
    if (!(r15 & 1)) goto label_0x3cf578;
    r16 = objc_msgSend(v0, r14, r11);
    goto label_0x3cf5fc;
    if (r14 != 1) goto label_0x3cf6b0;
    r17 = DY_SDK_CALL(objc_begin_catch, r16, r14, r11);
    r18 = DY_SDK_CALL(objc_end_catch, r17, r14, r11);
    if ((0 + 1) < r12) goto label_0x3cf540;
    r19 = [@[@"transferToURLString:", @"openURLString:"] countByEnumeratingWithState:&local_0x10 objects:&local_0x88 count:16];
    if (r19) goto label_0x3cf53c;

label_0x3cf594: ;
    r20 = [NSURL URLWithString:r11];
    if (!r20) goto label_0x3cf604;
    r21 = UIApplication.sharedApplication;
    r22 = [(id)r21 openURL:r20 options:NSDictionary0__struct completionHandler:0];
    goto label_0x3cf684;

label_0x3cf5e4: ;
    if (v0 != 3) goto label_0x3cf608;
    r23 = [(id)r11 altShowingMusic];
    if (r23) goto label_0x3cf4ac;
    goto label_0x3cf608;
    goto label_0x3cf684;

label_0x3cf608: ;
    r24 = hook_or_fn_0x3bdcf8();
    if (!r6) goto label_0x3cf680;
    r25 = DY_SDK_CALL(NSSelectorFromString, @"showDislikeOnVideo");
    r26 = DY_SDK_CALL(objc_opt_respondsToSelector, r6, r25);
    if (!(r26 & 1)) goto label_0x3cf678;
    r27 = objc_msgSend(r6, r25, v2);

label_0x3cf624: ;
    *&local_0x80 = /* weak */ r6;
    r28 = DY_SDK_CALL(dispatch_time, 0, 0x7270e00);
    r29 = DY_SDK_CALL(dispatch_after, r28, dispatch_main_q, &local_0x58);
    goto label_0x3cf680;

label_0x3cf678: ;
    r30 = hook_or_fn_0x3cf848(r6);
    if ((*stack_chk_guard) != v8) goto label_0x3cf698;
    return;

label_0x3cf698: ;
    if (w1 != 1) goto label_0x3cf6b0;
    r31 = DY_SDK_CALL(objc_begin_catch);
    r32 = DY_SDK_CALL(objc_end_catch, r31);
    goto label_0x3cf624;

label_0x3cf6b0: ;
    r33 = __Unwind_Resume();

label_0x3cf49c: ;
label_0x3cf540: ;
label_0x3cf54c: ;
label_0x3cf578: ;
label_0x3cf5fc: ;
label_0x3cf604: ;
label_0x3cf680: ;
label_0x3cf684: ;
label_0x3cf688: ;
    return;
}

// [0x3cf6b4..0x3cf6c0]
- (id)hitView {
    return self->_hitView;
}

// [0x3cf6c0..0x3cf6ec]
- (void)setHitView:(id)hitView {
    self->_hitView = hitView;
    return;
}

// [0x3cf6ec..0x3cf6f8]
- (id)musicCoverIV {
    return self->_musicCoverIV;
}

// [0x3cf6f8..0x3cf724]
- (void)setMusicCoverIV:(id)musicCoverIV {
    self->_musicCoverIV = musicCoverIV;
    return;
}

// [0x3cf724..0x3cf730]
- (id)loadedMusicCoverURL {
    return self->_loadedMusicCoverURL;
}

// [0x3cf730..0x3cf73c]
- (void)setLoadedMusicCoverURL:(id)loadedMusicCoverURL {
    self->_loadedMusicCoverURL = loadedMusicCoverURL;
    return;
}

// [0x3cf73c..0x3cf748]
- (id)currentMusicID {
    return self->_currentMusicID;
}

// [0x3cf748..0x3cf754]
- (void)setCurrentMusicID:(id)currentMusicID {
    self->_currentMusicID = currentMusicID;
    return;
}

// [0x3cf754..0x3cf760]
- (NSInteger)appliedMusicMode {
    return self->_appliedMusicMode;
}

// [0x3cf760..0x3cf76c]
- (void)setAppliedMusicMode:(NSInteger)appliedMusicMode {
    self->_appliedMusicMode = appliedMusicMode;
    return;
}

// [0x3cf76c..0x3cf778]
- (BOOL)altShowingMusic {
    return self->_altShowingMusic;
}

// [0x3cf778..0x3cf784]
- (void)setAltShowingMusic:(BOOL)altShowingMusic {
    self->_altShowingMusic = altShowingMusic;
    return;
}

// [0x3cf784..0x3cf790]
- (id)altTimer {
    return self->_altTimer;
}

// [0x3cf790..0x3cf7bc]
- (void)setAltTimer:(id)altTimer {
    self->_altTimer = altTimer;
    return;
}

// [0x3cf7bc..0x3cf7d8]
- (id)interactionVC {
    return self->_interactionVC;
}

// [0x3cf7d8..0x3cf7e8]
- (void)setInteractionVC:(id)interactionVC {
    self->_interactionVC = interactionVC;
    return;
}

// [0x3cf7e8..0x3cf824]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
