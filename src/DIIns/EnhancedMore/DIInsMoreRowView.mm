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
    r1 = DYMsg(arg0[0x20], @selector(iconView));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x3ce3f4..0x3ce434]
DYVal hook_or_fn_0x3ce3f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(iconView));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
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
    if (!DYCallSDK(NSClassFromString, @"AWEPlayInteractionLongPressPanelController")) goto label_0x3cfa3c;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = hook_or_fn_0x3cd778(arg0, @"panelController", arg2, arg3);
    if (!r3) goto label_0x3cf910;
    r4 = DYMsg(r2, @selector(addObject:), r3);
    r5 = hook_or_fn_0x3cd778(r3, @"panelsDic", r3, arg3);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, r3, arg3);
    if (!(r7 & 1)) goto label_0x3cf90c;
    r8 = DYMsg(r5, @selector(allValues));
    r9 = DYMsg(r2, @selector(addObjectsFromArray:), r8);

label_0x3cf910: ;
    r10 = DYMsg(arg0, @selector(childViewControllers));
    r11 = DYMsg(r10, @selector(count));
    if (!r11) goto label_0x3cf948;
    r12 = DYMsg(arg0, @selector(childViewControllers));
    r13 = DYMsg(r2, @selector(addObjectsFromArray:), r12);

label_0x3cf948: ;
    r14 = DYCallSDK(NSSelectorFromString, @"showPanel");
    r15 = DYCallSDK(NSSelectorFromString, @"showOnVideo");
    r16 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r16) goto label_0x3cfa14;

label_0x3cf984: ;

label_0x3cf988: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3cf998;
    r17 = DYCallSDK(objc_enumerationMutation, r2);

label_0x3cf998: ;
    r18 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEPlayInteractionLongPressPanelController"));
    if (!(r18 & 1)) goto label_0x3cf9fc;
    r19 = DYCallSDK(objc_opt_respondsToSelector, v8[0], r14);
    if (!(r19 & 1)) goto label_0x3cf9d4;
    r20 = DYMsg(v8[0], r14, v2);
    goto label_0x3cfa28;
    if (r14 != 1) goto label_0x3cfd5c;
    r21 = DYCallSDK(objc_begin_catch, r20, r14);
    r22 = DYCallSDK(objc_end_catch, r21, r14);

label_0x3cf9d4: ;
    r23 = DYCallSDK(objc_opt_respondsToSelector, v8[0], r15);
    if (!(r23 & 1)) goto label_0x3cf9fc;
    r24 = DYMsg(v8[0], r15, v2);
    goto label_0x3cfa28;
    if (r15 != 1) goto label_0x3cfd5c;
    r25 = DYCallSDK(objc_begin_catch, r24, r15);
    r26 = DYCallSDK(objc_end_catch, r25, r15);
    if ((0 + 1) < r16) goto label_0x3cf988;
    r27 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r27) goto label_0x3cf984;
    goto label_0x3cfa40;
    goto label_0x3cfcc8;
    r28 = DYCallSDK(NSSelectorFromString, @"showDislikeOnVideo", r15, &local_0xa0, (v29 - 0xe0));
    r29 = DYMsg(@[@"panelDelegate", @"panelController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r29) goto label_0x3cfaf0;

label_0x3cfa6c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3cfa7c;
    r30 = DYCallSDK(objc_enumerationMutation, @[@"panelDelegate", @"panelController"]);

label_0x3cfa7c: ;
    r31 = hook_or_fn_0x3cd778(arg0, v8[0]);
    if (!r31) goto label_0x3cfabc;
    r32 = DYCallSDK(objc_opt_respondsToSelector, r31, r28);
    if (!(r32 & 1)) goto label_0x3cfabc;
    r33 = DYMsg(r31, r28, v2);

label_0x3cfab0: ;
    r34 = hook_or_fn_0x3cfd60(arg0);
    if ((r34 & 1)) goto label_0x3cfca8;
    if ((0 + 1) < r29) goto label_0x3cfa70;
    goto label_0x3cfae0;
    if (w1 != 1) goto label_0x3cfd5c;
    r35 = DYCallSDK(objc_begin_catch, r31);
    r36 = DYCallSDK(objc_end_catch, r35);
    goto label_0x3cfab0;
    r37 = DYMsg(@[@"panelDelegate", @"panelController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r37) goto label_0x3cfa6c;

label_0x3cfaf0: ;
    r38 = DYMsg(arg0, @selector(viewIfLoaded));
    r39 = hook_or_fn_0x3cd778(arg0, @"dislikeGesture");
    r40 = DYMsg(objc_getClass("UIGestureRecognizer"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r39, r40);
    if (!(r41 & 1)) goto label_0x3cfb48;
    r42 = hook_or_fn_0x3cfed8(r41, r40);
    if ((r42 & 1)) goto label_0x3cfcc0;

label_0x3cfb60: ;
    if (!r38) goto label_0x3cfcec;
    r43 = DYMsg(r38, @selector(window));
    if (((r38 == r43) & 1)) goto label_0x3cfce4;
    r44 = DYMsg(r38, @selector(gestureRecognizers));
    r45 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (!r45) goto label_0x3cfc5c;

label_0x3cfbb4: ;
    if ((*DYVal(v8)) == (*DYVal(r38))) goto label_0x3cfbc4;
    r46 = DYCallSDK(objc_enumerationMutation, r44);

label_0x3cfbc4: ;
    r47 = DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r47);
    if (!(r48 & 1)) goto label_0x3cfc44;
    r49 = DYMsg(v8[0], @selector(description));
    r50 = DYMsg(((r49 == 0) ? DYVal(@"" ) : DYVal(r49)), @selector(containsString:), @"Speed");
    if ((r50 & 1)) goto label_0x3cfc40;
    r51 = DYMsg(((r49 == 0) ? DYVal(@"" ) : DYVal(r49)), @selector(containsString:), @"speed");
    if ((r51 & 1)) goto label_0x3cfc40;
    r52 = DYMsg(((r49 == 0) ? DYVal(@"" ) : DYVal(r49)), @selector(containsString:), @"Rate");
    if ((r52 & 1)) goto label_0x3cfc40;
    r53 = hook_or_fn_0x3cfed8(v8[0], r38, @"Rate");
    if ((r53 & 1)) goto label_0x3cfcb0;
    if ((0 + 1) < r45) goto label_0x3cfbb8;
    r54 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (r54) goto label_0x3cfbb4;
    r55 = DYMsg(r38, @selector(class));
    r56 = DYCallSDK(NSStringFromClass, r55, r38, &local_0x20, &local_0xe0);
    r57 = DYMsg(r56, @selector(containsString:), @"FeedViewCell");
    if ((r57 & 1)) goto label_0x3cfce4;
    r58 = DYMsg(r38, @selector(superview));
    goto label_0x3cfb60;
    goto label_0x3cfcc8;

label_0x3cfcc8: ;
    if (stack_chk_guard != v8) goto label_0x3cfd40;
    return arg0;

label_0x3cfce4: ;
    goto label_0x3cfcf0;

label_0x3cfcec: ;

label_0x3cfcf0: ;
    r59 = hook_or_fn_0x3cd778(arg0, @"awemeBaseViewController");
    r60 = DYCallSDK(NSSelectorFromString, @"pinch_showLongPressPanelWithContext:completion:", @"awemeBaseViewController");
    if (!r59) goto label_0x3cfd38;
    r61 = DYCallSDK(objc_opt_respondsToSelector, r59, r60);
    if (!(r61 & 1)) goto label_0x3cfd54;
    r62 = DYMsg(r59, r60, 0);
    goto label_0x3cfcbc;

label_0x3cfd38: ;
    goto label_0x3cfcbc;

label_0x3cfd40: ;
    if (w1 != 1) goto label_0x3cfd5c;
    r63 = DYCallSDK(objc_begin_catch);
    r64 = DYCallSDK(objc_end_catch, r63);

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
    r1 = DYCallSDK(NSSelectorFromString, @"isLongPressPanelShowing", v30, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3cfdb4;
    r3 = DYMsg(arg0, r1, arg2);
    if (!(r3 & 1)) goto label_0x3cfdb8;
    goto label_0x3cfeb8;
    if (r1 != 1) goto label_0x3cfed4;
    r4 = DYCallSDK(objc_begin_catch, arg0, r1, arg2, arg3);
    r5 = DYCallSDK(objc_end_catch, r4, r1, arg2, arg3);

label_0x3cfdb8: ;
    r6 = DYMsg(arg0, @selector(viewIfLoaded));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x3cfea0;
    r8 = DYMsg(r7, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r9) goto label_0x3cfeb0;

label_0x3cfe1c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3cfe2c;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x3cfe2c: ;
    r11 = DYMsg(v8[0], @selector(class));
    r12 = DYCallSDK(NSStringFromClass, r11);
    r13 = DYMsg(v8[0], @selector(isHidden));
    if ((r13 & 1)) goto label_0x3cfe84;
    r14 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d8) goto label_0x3cfe84;
    r15 = DYMsg(r12, @selector(containsString:), @"LongPress");
    if ((r15 & 1)) goto label_0x3cfea8;
    r16 = DYMsg(r12, @selector(containsString:), @"DUXSheet");
    if ((r16 & 1)) goto label_0x3cfea8;
    r17 = DYMsg(r12, @selector(containsString:), @"DUXBasicSheet");
    if ((r17 & 1)) goto label_0x3cfea8;
    if ((0 + 1) < r9) goto label_0x3cfe20;
    r18 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r18) goto label_0x3cfe1c;
    goto label_0x3cfeb0;

label_0x3cfea0: ;
    goto label_0x3cfeb4;
    if (stack_chk_guard != v8) goto label_0x3cfed0;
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
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r2) goto label_0x3d00f8;

label_0x3cff58: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3cff6c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x3cff6c: ;
    r4 = hook_or_fn_0x3cd778(v8[0], @"_target");
    r5 = DYMsg(v8[0], @selector(description));
    r6 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(rangeOfString:), @"action=");
    if (r4 == 0) goto label_0x3d0064;
    r7 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(substringFromIndex:), (r6 + @"_target"));
    r8 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @", )>");
    r9 = DYMsg(r7, @selector(rangeOfCharacterFromSet:), r8);
    if (r9 != 9223372036854775807) goto label_0x3d0024;
    goto label_0x3d0038;

label_0x3d0024: ;
    r10 = DYMsg(v0, @selector(substringToIndex:), r9);
    r11 = DYCallSDK(NSSelectorFromString, r10, r9);
    if (!r11) goto label_0x3d0048;
    r12 = DYCallSDK(objc_opt_respondsToSelector, r4, r11, r9);
    if ((r12 & 1)) goto label_0x3d0094;
    if ((0 + 1) < r2) goto label_0x3cff60;
    r13 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r13) goto label_0x3cff58;
    goto label_0x3d00fc;

label_0x3d008c: ;
    goto label_0x3d0108;

label_0x3d0094: ;
    r14 = DYMsg(objc_getClass("DIInsFakeLongPressGesture"), @selector(new));
    r15 = DYMsg((0 + 1), @selector(view));
    r16 = DYMsg(r14, @selector(setDi_hostView:), ((r15 == 0) ? (*stack_chk_guard) : r15));
    r17 = DYMsg(r4, @selector(performSelector:withObject:), 0, r14);
    goto label_0x3d00fc;

label_0x3d00f8: ;

label_0x3d00fc: ;
    if (stack_chk_guard != v8) goto label_0x3d0124;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsMoreRowView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3ce5e4;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    ((DIInsMoreRowView *)(id)DYVal(r1))->_appliedMusicMode = -1;
    r5 = DYMsg(DYMsg(objc_getClass("DIInsMoreHitView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    ((DIInsMoreRowView *)(id)DYVal(r1))->_hitView = r5;
    *&local_0x28 = /* weak */ r1;
    r6 = DYMsg(((DIInsMoreRowView *)(id)DYVal(r1))->_hitView, @selector(setOnTap:), &local_0x0);
    r7 = DYMsg(r1, @selector(addSubview:), ((DIInsMoreRowView *)(id)DYVal(r1))->_hitView);
    r8 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsMoreRowView *)(id)DYVal(r1))->_musicCoverIV = r8;
    r9 = DYMsg(((DIInsMoreRowView *)(id)DYVal(r1))->_musicCoverIV, @selector(setContentMode:), 2);
    r10 = DYMsg(((DIInsMoreRowView *)(id)DYVal(r1))->_musicCoverIV, @selector(setClipsToBounds:), 1);
    r11 = DYMsg(((DIInsMoreRowView *)(id)DYVal(r1))->_musicCoverIV, @selector(setUserInteractionEnabled:), 0);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, v3);
    r13 = DYMsg(((DIInsMoreRowView *)(id)DYVal(r1))->_musicCoverIV, @selector(setBackgroundColor:), r12);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r12, v3);
    r15 = DYMsg(r14, @selector(CGColor));
    r16 = DYMsg(((DIInsMoreRowView *)(id)DYVal(r1))->_musicCoverIV, @selector(layer));
    r17 = DYMsg(r16, @selector(setBorderColor:), r15);
    r18 = DYMsg(((DIInsMoreRowView *)(id)DYVal(r1))->_musicCoverIV, @selector(layer));
    r19 = DYMsg(r18, @selector(setBorderWidth:), 1.8);
    r20 = DYMsg(((DIInsMoreRowView *)(id)DYVal(r1))->_musicCoverIV, @selector(setHidden:), 1);
    r21 = DYMsg(r1, @selector(addSubview:), ((DIInsMoreRowView *)(id)DYVal(r1))->_musicCoverIV);
    if (g_data_0x88f688) goto label_0x3ce5d8;
    r22 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88f688 = r22;
    r23 = DYMsg(g_data_0x88f688, @selector(addObject:), r1);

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
    r1 = DYMsg(self->_altTimer, @selector(invalidate));
    self->_altTimer = 0;
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsMoreRowView")), @selector(dealloc));
    return;
}

// [0x3ce650..0x3ce6a4]
- (void)stopAltTimer {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(altTimer));
    if (!r1) goto label_0x3ce69c;
    r2 = DYMsg(self, @selector(altTimer));
    r3 = DYMsg(r2, @selector(invalidate));
    DYMsg(self, @selector(setAltTimer:), 0);
    return;

label_0x3ce69c: ;
    return;
}

// [0x3ce6a4..0x3ce7b0]
- (void)startAltTimerIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsg(self, @selector(appliedMusicMode));
    if (r1 != 3) goto label_0x3ce788;
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x3ce788;
    r3 = DYMsg(self, @selector(altTimer));
    if (r3) goto label_0x3ce780;
    *&local_0x28 = /* weak */ self;
    r4 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    r5 = DYMsg(self, @selector(setAltTimer:), r4);
    r6 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r7 = DYMsg(self, @selector(altTimer));
    r8 = DYMsg(r6, @selector(addTimer:forMode:), r7, DYVal(NSRunLoopCommonModes));

label_0x3ce780: ;
    return;

label_0x3ce788: ;
    DYMsg(r7, @selector(stopAltTimer));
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
    r1 = DYMsg(self, @selector(altShowingMusic));
    if (!applyAltVisibilityAnimated) goto label_0x3ce868;
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x68, &local_0x40, v5, v6, v7, 0x5c0000);
    goto label_0x3ce8f0;
    (DYVal(&local_0x68[0x10]))(&local_0x68, _cmd, 6, &local_0x68);
    return;
    r3 = DYMsg(self, @selector(musicCoverIV));
    r4 = DYMsg(r3, @selector(setHidden:), 6);
    r5 = DYMsg(self, @selector(hitView));
    r6 = DYMsg(r5, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x98, 16);
    if (!r7) goto label_0x3ce8ec;

label_0x3ce8bc: ;
    if ((*DYVal(v8)) == (*&local_0x68[0x10])) goto label_0x3ce8cc;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg((*DYVal(v8))[0], @selector(setHidden:), r1);
    if ((0 + 1) < r7) goto label_0x3ce8c0;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x98, 16);
    if (r10) goto label_0x3ce8bc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3ce918;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsMoreRowView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x3ce960;
    r3 = DYMsg(self, @selector(startAltTimerIfNeeded));
    goto label_0x3ce964;

label_0x3ce960: ;
    r4 = DYMsg(v0, @selector(stopAltTimer));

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
    r5 = DYMsg(self, @selector(stopAltTimer));
    r6 = DYMsg(self, @selector(musicCoverIV));
    r7 = DYMsg(r6, @selector(setHidden:), 1);
    r8 = DYMsg(self, @selector(musicCoverIV));
    r9 = DYMsg(r8, @selector(setAlpha:), 1);
    r10 = DYMsg(self, @selector(musicCoverIV));
    r11 = DYMsg(r10, @selector(setTransform:), &local_0xe0);
    r12 = DYMsg(self, @selector(musicCoverIV));
    r13 = DYMsg(r12, @selector(layer));
    r14 = DYMsg(r13, @selector(removeAllAnimations));
    r15 = DYMsg(self, @selector(hitView));
    r16 = DYMsg(r15, @selector(subviews));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r17) goto label_0x3ceaf8;

label_0x3ceab4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3ceac4;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x3ceac4: ;
    r19 = DYMsg(v8[0], @selector(setHidden:), 0);
    r20 = DYMsg(v8[0], @selector(setAlpha:), 1);
    r21 = DYMsg(v8[0], @selector(setTransform:), &local_0xe0);
    if ((0 + 1) < r17) goto label_0x3ceab8;
    r22 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r22) goto label_0x3ceab4;
    r23 = DYMsg(self, @selector(setAppliedMusicMode:), 0);
    goto label_0x3cf054;

label_0x3ceb08: ;
    r24 = hook_or_fn_0x3cd778(r16, @"idStr");
    r25 = DYCallSDK(objc_opt_respondsToSelector, r24, @selector(description));
    if (!(r25 & 1)) goto label_0x3ceb54;
    r26 = DYMsg(r24, @selector(description));
    goto label_0x3ceb58;

label_0x3ceb54: ;

label_0x3ceb58: ;
    r27 = DYMsg(self, @selector(setCurrentMusicID:), v2);
    r28 = DYMsg(syncMusicModeForVC, @selector(view));
    r29 = hook_or_fn_0x3d0128(r28, @"AWEMusicCoverButton", 0);
    r30 = hook_or_fn_0x45c090(r29, @"AWEMusicCoverButton", 0);
    if (!r30) goto label_0x3cebdc;
    r31 = DYMsg(self, @selector(musicCoverIV));
    r32 = DYMsg(r31, @selector(setImage:), r30);
    r33 = DYMsg(self, @selector(setLoadedMusicCoverURL:), @"");
    goto label_0x3cecd0;

label_0x3cebdc: ;
    r34 = hook_or_fn_0x45c1e4(r2);
    r35 = DYMsg(r34, @selector(length));
    if (!r35) goto label_0x3ceccc;
    r36 = DYMsg(self, @selector(loadedMusicCoverURL));
    r37 = DYMsg(r34, @selector(isEqualToString:), r36);
    if ((r37 & 1)) goto label_0x3ceccc;
    r38 = DYMsg(self, @selector(setLoadedMusicCoverURL:), r34);
    r39 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r34);
    if (!r39) goto label_0x3cecc8;
    *&local_0xe0 = /* weak */ self;
    r40 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r41 = DYMsg(r40, @selector(dataTaskWithURL:completionHandler:), r39, &local_0x70);
    r42 = DYMsg(r41, @selector(resume));

label_0x3cecd0: ;
    r43 = DYMsg(self, @selector(appliedMusicMode));
    if (r43 != r1) goto label_0x3cecf4;
    if (r1 != 3) goto label_0x3cf03c;
    r44 = DYMsg(self, @selector(startAltTimerIfNeeded));
    goto label_0x3cf03c;
    r45 = DYMsg(self, @selector(setAppliedMusicMode:), r1);
    r46 = DYMsg(self, @selector(musicCoverIV));
    r47 = DYMsg(r46, @selector(layer));
    r48 = DYMsg(r47, @selector(removeAllAnimations));
    if (r1 != 3) goto label_0x3ced80;
    r49 = DYMsg(self, @selector(musicCoverIV));
    r50 = DYMsg(r49, @selector(layer));
    r51 = DYMsg(r50, @selector(setCornerRadius:), 7);
    r52 = DYMsg(self, @selector(setAltShowingMusic:), 1);
    r53 = DYMsg(self, @selector(applyAltVisibilityAnimated:), 0);
    r54 = DYMsg(self, @selector(startAltTimerIfNeeded));
    goto label_0x3cf038;

label_0x3ced80: ;
    r55 = DYMsg(self, @selector(stopAltTimer));
    r56 = DYMsg(self, @selector(hitView));
    r57 = DYMsg(r56, @selector(subviews));
    r58 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x110, 16);
    if (!r58) goto label_0x3cee14;

label_0x3cedc8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3cedd8;
    r59 = DYCallSDK(objc_enumerationMutation, r57);

label_0x3cedd8: ;
    r60 = DYMsg(v8[0], @selector(setHidden:), 1);
    r61 = DYMsg(v8[0], @selector(setAlpha:), 1);
    r62 = DYMsg(v8[0], @selector(setTransform:), &local_0xe0);
    if ((0 + 1) < r58) goto label_0x3cedcc;
    r63 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x110, 16);
    if (r63) goto label_0x3cedc8;
    r64 = DYMsg(self, @selector(musicCoverIV));
    r65 = DYMsg(r64, @selector(setHidden:), 0);
    r66 = DYMsg(self, @selector(musicCoverIV));
    r67 = DYMsg(r66, @selector(setAlpha:), 1);
    r68 = DYMsg(self, @selector(musicCoverIV));
    r69 = DYMsg(r68, @selector(setTransform:), &local_0xe0);
    r70 = DYMsg(self, @selector(musicCoverIV));
    r71 = DYMsg(r70, @selector(layer));
    if (!(r1 == 1)) goto label_0x3cef88;
    r72 = DYMsg(r71, @selector(setCornerRadius:), 7);
    r73 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.scale");
    r74 = DYMsg(r73, @selector(setFromValue:), @(0.96));
    r75 = DYMsg(r73, @selector(setToValue:), @(1.06));
    r76 = DYMsg(r73, @selector(setDuration:), @(1.06));
    r77 = DYMsg(r73, @selector(setAutoreverses:), 1);
    r78 = DYMsg(r73, @selector(setRepeatCount:), 1);
    r79 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseInEaseOut));
    r80 = DYMsg(r73, @selector(setTimingFunction:), r79);
    r81 = DYMsg(r73, @selector(setRemovedOnCompletion:), 0);
    r82 = DYMsg(self, @selector(musicCoverIV));
    r83 = DYMsg(r82, @selector(layer));
    r84 = DYMsg(r83, @selector(addAnimation:forKey:), r73, @"di_music_sq_pulse");
    goto label_0x3cf038;

label_0x3cef88: ;
    r85 = DYMsg(r73, @selector(setCornerRadius:), 15);
    r86 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.rotation.z");
    r87 = DYMsg(r86, @selector(setFromValue:), @(0.0));
    r88 = DYMsg(r86, @selector(setToValue:), @(6.283185307179586));
    r89 = DYMsg(r86, @selector(setDuration:), @(6.283185307179586));
    r90 = DYMsg(r86, @selector(setRepeatCount:), @(6.283185307179586));
    r91 = DYMsg(r86, @selector(setRemovedOnCompletion:), 0);
    r92 = DYMsg(self, @selector(musicCoverIV));
    r93 = DYMsg(r92, @selector(layer));
    r94 = DYMsg(r93, @selector(addAnimation:forKey:), r86, @"di_music_disc_spin");
    r95 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != 0x7f800000) goto label_0x3cf06c;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsMoreRowView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(hitView));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake((d9 + -44), 51, 48, 44));
    r8 = DYMsg(self, @selector(appliedMusicMode));
    r9 = DYMsg(self, @selector(musicCoverIV));
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake((d9 - (d12 + -24)), 30, 48, 44));
    return;
}

// [0x3cf18c..0x3cf1f4]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsMoreRowView")), @selector(pointInside:withEvent:), pointInside, withEvent);
    if (!(r1 & 1)) goto label_0x3cf1c8;
    goto label_0x3cf1e8;

label_0x3cf1c8: ;
    r2 = DYMsg(1, @selector(hitView));
    r3 = DYMsg(r2, @selector(frame));
    r4 = DYCallSDK(CGRectInset, r3);
    r5 = DYCallSDK(CGRectContainsPoint, r4);

label_0x3cf1e8: ;
    return r5;
}

// [0x3cf1f4..0x3cf388]
- (BOOL)isVisiblyActiveInWindow:(id)isVisiblyActiveInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(window));
    if (!r1) goto label_0x3cf28c;
    if (!isVisiblyActiveInWindow) goto label_0x3cf24c;
    r2 = DYMsg(self, @selector(window));
    if (r2 == isVisiblyActiveInWindow) goto label_0x3cf250;
    goto label_0x3cf28c;
    r3 = DYMsg(self, @selector(isHidden));
    if ((r3 & 1)) goto label_0x3cf28c;
    r4 = DYMsg(self, @selector(alpha));
    if (isVisiblyActiveInWindow > 0.05) goto label_0x3cf28c;
    r5 = DYMsg(self, @selector(hitView));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectIsEmpty, r6, v30, isVisiblyActiveInWindow);
    if (!(r7 & 1)) goto label_0x3cf2a0;

label_0x3cf28c: ;
    return 0;

label_0x3cf2a0: ;
    r8 = DYMsg(0, @selector(superview));
    if (!r8) goto label_0x3cf304;

label_0x3cf2b8: ;
    r9 = DYMsg(0, @selector(window));
    if (r8 == r9) goto label_0x3cf304;
    r10 = DYMsg(r8, @selector(isHidden));
    if ((r10 & 1)) goto label_0x3cf37c;
    r11 = DYMsg(r8, @selector(alpha));
    if (d0 > d8) goto label_0x3cf37c;
    r12 = DYMsg(r8, @selector(superview));
    if (r12) goto label_0x3cf2b8;
    r13 = DYMsg(0, @selector(hitView));
    r14 = DYMsg(0, @selector(hitView));
    r15 = DYMsg(r14, @selector(bounds));
    r16 = DYMsg(0, @selector(window));
    r17 = DYMsg(r13, @selector(convertRect:toView:), r16, v3);
    r18 = DYMsg(0, @selector(window));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYCallSDK(CGRectIntersectsRect, r19, r16);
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
    r1 = DYMsg(self, @selector(window));
    r2 = DYMsg(self, @selector(isVisiblyActiveInWindow:), r1);
    if (!r2) goto label_0x3cf410;
    r3 = DYMsg(self, @selector(hitView));
    r4 = DYMsg(self, @selector(window));
    r5 = DYMsg(r3, @selector(convertPoint:fromView:), r4, v3);
    r6 = DYMsg(self, @selector(hitView));
    r7 = DYMsg(r6, @selector(pointInside:withEvent:), 0, v3);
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
    r1 = DYCallSDK(CACurrentMediaTime, self, v30);
    if ((d0 - 0) > 0.25) goto label_0x3cf688;
    g_data_0x88bc70 = d0;
    r2 = hook_or_fn_0x45c5d0(r1, v30);
    if (!r2) goto label_0x3cf464;
    r3 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r4 = DYMsg(r3, @selector(impactOccurred));

label_0x3cf464: ;
    r5 = DYMsg(self, @selector(interactionVC));
    if (!r5) goto label_0x3cf488;
    goto label_0x3cf49c;

label_0x3cf488: ;
    r6 = hook_or_fn_0x02c6b4(self);
    r7 = hook_or_fn_0x45e65c(r5);
    if ((r7 - 1) >= 2) goto label_0x3cf5e4;

label_0x3cf4ac: ;
    r8 = DYMsg(self, @selector(currentMusicID));
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x3cf608;
    r10 = DYMsg(self, @selector(currentMusicID));
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"aweme://music/detail/%@");
    if (DYCallSDK(NSClassFromString, @"AWEOpenURLMessage")) goto label_0x3cf510;
    if (!DYCallSDK(NSClassFromString, @"AWERouter")) goto label_0x3cf594;

label_0x3cf510: ;
    r12 = DYMsg(@[@"transferToURLString:", @"openURLString:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x88, 16);
    if (!r12) goto label_0x3cf594;

label_0x3cf53c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3cf54c;
    r13 = DYCallSDK(objc_enumerationMutation, @[@"transferToURLString:", @"openURLString:"]);
    r14 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r15 = DYCallSDK(objc_opt_respondsToSelector, v0, r14);
    if (!(r15 & 1)) goto label_0x3cf578;
    r16 = DYMsg(v0, r14, r11);
    goto label_0x3cf5fc;
    if (r14 != 1) goto label_0x3cf6b0;
    r17 = DYCallSDK(objc_begin_catch, r16, r14, r11);
    r18 = DYCallSDK(objc_end_catch, r17, r14, r11);
    if ((0 + 1) < r12) goto label_0x3cf540;
    r19 = DYMsg(@[@"transferToURLString:", @"openURLString:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x88, 16);
    if (r19) goto label_0x3cf53c;

label_0x3cf594: ;
    r20 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r11);
    if (!r20) goto label_0x3cf604;
    r21 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r22 = DYMsg(r21, @selector(openURL:options:completionHandler:), r20, NSDictionary0__struct, 0);
    goto label_0x3cf684;

label_0x3cf5e4: ;
    if (v0 != 3) goto label_0x3cf608;
    r23 = DYMsg(r11, @selector(altShowingMusic));
    if (r23) goto label_0x3cf4ac;
    goto label_0x3cf608;
    goto label_0x3cf684;

label_0x3cf608: ;
    r24 = hook_or_fn_0x3bdcf8();
    if (!r6) goto label_0x3cf680;
    r25 = DYCallSDK(NSSelectorFromString, @"showDislikeOnVideo");
    r26 = DYCallSDK(objc_opt_respondsToSelector, r6, r25);
    if (!(r26 & 1)) goto label_0x3cf678;
    r27 = DYMsg(r6, r25, v2);

label_0x3cf624: ;
    *&local_0x80 = /* weak */ r6;
    r28 = DYCallSDK(dispatch_time, 0, 0x7270e00);
    r29 = DYCallSDK(dispatch_after, r28, dispatch_main_q, &local_0x58);
    goto label_0x3cf680;

label_0x3cf678: ;
    r30 = hook_or_fn_0x3cf848(r6);
    if (stack_chk_guard != v8) goto label_0x3cf698;
    return;

label_0x3cf698: ;
    if (w1 != 1) goto label_0x3cf6b0;
    r31 = DYCallSDK(objc_begin_catch);
    r32 = DYCallSDK(objc_end_catch, r31);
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


@end
