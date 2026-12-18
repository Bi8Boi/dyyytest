// ============================================================================
//  DY778FansQuerySession.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansQuerySession : NSObject
//  Layout    : Binary Class @ 0x884530 | Instance Size: 112 bytes
//  Members   : 15 ivars, 15 properties, 45 methods, 34 helper/hook funcs
//  Pref Keys : DY778.AccountScopeChanged, DYInsSparkPreferencesChangedNotification
//  Class Refs: AWECommentInputViewSwiftImpl.CommentInputContainerView, DY778FansResult, DY778FansService, NSArray, NSCharacterSet, NSDate, NSDictionary, NSFileManager (+14 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2420dc..0x242170]
DYVal hook_or_fn_0x2420dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x88e4b0)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x242130;
    return r2;

label_0x242130: ;
    r4 = DYMsg(arg0, @selector(viewIfLoaded));
    r5 = hook_or_fn_0x2424b4(r4);
    r6 = hook_or_fn_0x241484(arg0);
    return DYMsg(g_data_0x88e488, @selector(removeObject:), arg0);
}

// [0x242170..0x24219c]
DYVal hook_or_fn_0x242170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88e4c0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x2421e4(arg0, arg1, arg2, arg3);
}

// [0x24219c..0x2421c8]
DYVal hook_or_fn_0x24219c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88e4c8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x2421e4(arg0, arg1, arg2, arg3);
}

// [0x2421c8..0x2421e4]
DYVal hook_or_fn_0x2421c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!(g_data_0x88be4f & 1)) goto label_0x2421d8;
    return 0;

label_0x2421d8: ;
    return (g_data_0x88e4d8)(g_data_0x88e4d8);
}

// [0x2421e4..0x2423d8] // Refs: NSNumber, UIImageView
DYVal hook_or_fn_0x2421e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(mediaContainerView), arg2, arg3);
    if (!(r1 & 1)) goto label_0x242224;
    r2 = DYMsg(arg0, @selector(mediaContainerView));
    goto label_0x242228;

label_0x242224: ;

label_0x242228: ;
    r3 = hook_or_fn_0x2423d8(((0 == 0) ? DYVal(arg0 ) : DYVal(0)), 0);
    if (!r3) goto label_0x2423b4;

label_0x242244: ;
    r4 = hook_or_fn_0x241160();
    if (!r4) goto label_0x24226c;
    r5 = DYMsg(arg0, @selector(window));
    goto label_0x242270;

label_0x24226c: ;
    r6 = DYMsg(v0, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r7) goto label_0x242390;

label_0x2422a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2422b4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x2422b4: ;
    r9 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x2422d8;
    goto label_0x2422fc;
    r11 = DYMsg(v8[0], @selector(class));
    r12 = DYCallSDK(NSStringFromClass, r11, r9);
    r13 = DYMsg(r12, @selector(isEqualToString:), @"PHLivePhotoView");
    if (!r13) goto label_0x24237c;

label_0x2422fc: ;
    if (!0) goto label_0x242374;
    if (!v8[0]) goto label_0x24236c;
    r14 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be56);
    if (r14) goto label_0x242358;
    r15 = DYMsg(v8[0], @selector(contentMode));
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r15);
    r17 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88be56, r16, 1);
    r18 = DYMsg(g_data_0x88e480, @selector(addObject:), v8[0]);
    r19 = DYMsg(v8[0], @selector(contentMode));
    if (r19 == 1) goto label_0x24236c;
    r20 = DYMsg(v8[0], @selector(setContentMode:), 1);
    goto label_0x24237c;

label_0x242374: ;
    r21 = hook_or_fn_0x241338(v8[0]);
    if ((0 + 1) < r7) goto label_0x2422a8;
    r22 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r22) goto label_0x2422a4;
    if (stack_chk_guard != v8) goto label_0x2423d4;
    return @selector(iconOnlyMode);

label_0x2423b4: ;
    if (0 == @selector(iconOnlyMode)) goto label_0x24239c;
    r23 = hook_or_fn_0x2423d8(@selector(iconOnlyMode), 0);
    if (r23) goto label_0x242244;
    goto label_0x24239c;

label_0x2423d4: ;

label_0x242270: ;
label_0x2422a8: ;
label_0x2422d8: ;
label_0x242358: ;
label_0x24236c: ;
label_0x24237c: ;
label_0x242390: ;
label_0x24239c: ;
    return (DYVal)DYVal();
}

// [0x2423d8..0x2424b4]
DYVal hook_or_fn_0x2423d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x242498;
    if (arg1 > 12) goto label_0x242498;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, v30, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWECommentMediaFeedSwfitImpl.CommentMediaFeedImagePreviewView");
    if (!r3) goto label_0x242434;
    goto label_0x242498;
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x242488;

label_0x242450: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x242460;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x2423d8((*DYVal(v8))[0], (arg1 + 1));
    if (r7) goto label_0x242494;
    if ((0 + 1) < r5) goto label_0x242454;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x242450;
    goto label_0x242498;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2424b0;
    return r4;

label_0x2424b0: ;

label_0x242434: ;
label_0x242454: ;
label_0x242460: ;
label_0x242488: ;
label_0x242494: ;
label_0x242498: ;
    return (DYVal)DYVal();
}

// [0x2424b4..0x242550]
DYVal hook_or_fn_0x2424b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x242538;
    r1 = DYMsg(g_data_0x88e480, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x242534;

label_0x2424f0: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x242500;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    if ((*DYVal(v8))[0] == arg0) goto label_0x242518;
    r4 = DYMsg((*DYVal(v8))[0], @selector(isDescendantOfView:), arg0);
    if (!r4) goto label_0x242520;

label_0x242518: ;
    r5 = hook_or_fn_0x241338((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x2424f4;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x2424f0;
    if (stack_chk_guard != v8) goto label_0x24254c;
    return arg0;

label_0x24254c: ;

label_0x2424f4: ;
label_0x242500: ;
label_0x242520: ;
label_0x242534: ;
label_0x242538: ;
    return (DYVal)DYVal();
}

// [0x242550..0x242818] // Refs: NSValue, UIView
DYVal hook_or_fn_0x242550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x60, local_0x8;
    DYVal v2, v30;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x241554(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x2427f0;
    if (!(arg1 & 1)) goto label_0x2426d4;
    r2 = DYMsg(arg0, @selector(view));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, arg1, v30, arg3);
    r5 = DYMsg(arg0, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6, arg1, v30, arg3);
    if (d8 <= 0.0) goto label_0x2427f0;
    if (d9 <= 0.0) goto label_0x2427f0;
    r8 = DYCallSDK(objc_getAssociatedObject, r1, 0x88be58, v30, arg3);
    r9 = DYMsg(r8, @selector(boolValue));
    r10 = DYCallSDK(objc_getAssociatedObject, r1, 0x88be59, v30, arg3);
    if (!r9) goto label_0x242638;
    if (!r10) goto label_0x242638;
    r11 = DYMsg(r10, @selector(CGSizeValue));

label_0x242638: ;
    r12 = DYCallSDK(objc_setAssociatedObject, r1, 0x88be58, kCFBooleanTrue, 1);
    r13 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGSize:), kCFBooleanTrue);
    r14 = DYCallSDK(objc_setAssociatedObject, r1, 0x88be59, r13, 1);
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be57, 0, 1);
    if (!((d0 <= 0.5) ? (d0 > 0.5) : (0 + 1))) goto label_0x242690;
    r16 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be5a, kCFBooleanTrue, 1);

label_0x242690: ;
    r17 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be5a);
    r18 = DYMsg(r17, @selector(boolValue));
    r19 = DYMsg(r1, @selector(frame));
    r20 = hook_or_fn_0x24172c(r19, 0x88be5a);
    if (!(r20 & 1)) goto label_0x242754;
    goto label_0x242770;

label_0x2426d4: ;
    r21 = hook_or_fn_0x241484();
    r22 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be57);
    r23 = DYMsg(r22, @selector(boolValue));
    if (!r23) goto label_0x2427f0;
    r24 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x60);
    r25 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be57, 0, 1);
    goto label_0x2427ec;

label_0x242754: ;
    r26 = DYMsg(r1, @selector(frame));
    r27 = DYMsg(DYVal(0)[0xc38], @selector(valueWithCGRect:), v2);

label_0x242770: ;
    r28 = DYCallSDK(objc_setAssociatedObject, r1, 0x88be50, r27, 1);
    if ((r20 & 1)) goto label_0x242788;

label_0x242788: ;
    r29 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    return arg0;

label_0x2427ec: ;
label_0x2427f0: ;
    return (DYVal)DYVal();
}

// [0x242818..0x242940] // Refs: NSNumber
DYVal hook_or_fn_0x242818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    double d0 = 0.0;
    if (!arg0) goto label_0x242934;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be51, arg2, arg3);
    r2 = DYMsg(r1, @selector(boolValue));
    if ((r2 & 1)) goto label_0x242900;
    r3 = DYMsg(arg0, @selector(alpha));
    r4 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be52, r4, 1);
    r6 = DYMsg(arg0, @selector(isHidden));
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r6);
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be53, r7, 1);
    r9 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r9);
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be54, r10, 1);
    r12 = DYMsg(arg0, @selector(accessibilityElementsHidden));
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r12);
    r14 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be55, r13, 1);
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be51, kCFBooleanTrue, 1);
    r16 = DYMsg(g_data_0x88e480, @selector(addObject:), arg0);
    r17 = DYMsg(arg0, @selector(alpha));
    if (d0 == 0.0) goto label_0x242910;
    r18 = DYMsg(arg0, @selector(setAlpha:), 0.0);
    r19 = DYMsg(arg0, @selector(isHidden));
    if ((r19 & 1)) goto label_0x24291c;
    r20 = DYMsg(arg0, @selector(setHidden:), 1);
    r21 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!r21) goto label_0x242928;
    r22 = DYMsg(arg0, @selector(setUserInteractionEnabled:), 0);
    r23 = DYMsg(arg0, @selector(accessibilityElementsHidden));
    if ((r23 & 1)) goto label_0x242934;
    r24 = DYMsg(arg0, @selector(setAccessibilityElementsHidden:), 1);

label_0x242934: ;
    return arg0;

label_0x242900: ;
label_0x242910: ;
label_0x24291c: ;
label_0x242928: ;
    return (DYVal)DYVal();
}

// [0x242940..0x242998] // Refs: NSMutableArray
DYVal hook_or_fn_0x242940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = hook_or_fn_0x242d4c(arg0, arg1, r1, 0);
    return r1;
}

// [0x242998..0x242a70]
DYVal hook_or_fn_0x242998(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x242a50;
    if (arg2 > 12) goto label_0x242a50;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, v30);
    r3 = DYMsg(r2, @selector(isEqualToString:), arg1);
    if (!(r3 & 1)) goto label_0x2429f0;
    goto label_0x242a50;
    r4 = DYMsg(arg0, @selector(subviews));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x242a4c;

label_0x242a10: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x242a20;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x242998((*DYVal(v8))[0], arg1, (arg2 + 1));
    if ((r7 & 1)) goto label_0x242a48;
    if ((0 + 1) < r5) goto label_0x242a14;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x242a10;
    goto label_0x242a4c;

label_0x242a48: ;
    if (stack_chk_guard != v8) goto label_0x242a6c;
    return 1;

label_0x242a6c: ;

label_0x2429f0: ;
label_0x242a14: ;
label_0x242a20: ;
label_0x242a4c: ;
label_0x242a50: ;
    return (DYVal)DYVal();
}

// [0x242a70..0x242b4c]
DYVal hook_or_fn_0x242a70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x242b38;
    r1 = DYMsg(arg0, @selector(subviews));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x242b34;

label_0x242ab0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x242ac0;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4);
    r6 = DYMsg(r5, @selector(isEqualToString:), @"AWEGradientView");
    if (!r6) goto label_0x242b08;
    r7 = hook_or_fn_0x242b4c((*DYVal(v8))[0], 1, @"AWEGradientView");
    if ((r7 & 1)) goto label_0x242afc;
    r8 = hook_or_fn_0x242b4c((*DYVal(v8))[0], 0, @"AWEGradientView");
    if (!r8) goto label_0x242b1c;

label_0x242afc: ;
    r9 = hook_or_fn_0x242818((*DYVal(v8))[0]);
    goto label_0x242b10;

label_0x242b08: ;
    r10 = hook_or_fn_0x242a70((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x242ab4;
    goto label_0x242b28;

label_0x242b1c: ;
    r11 = hook_or_fn_0x241338((*DYVal(v8))[0]);
    goto label_0x242b10;
    r12 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r12) goto label_0x242ab0;
    if (stack_chk_guard != v8) goto label_0x242b48;
    return r1;

label_0x242b48: ;

label_0x242ab4: ;
label_0x242ac0: ;
label_0x242b10: ;
label_0x242b28: ;
label_0x242b34: ;
label_0x242b38: ;
    return (DYVal)DYVal();
}

// [0x242b4c..0x242d4c] // Refs: UIScreen
DYVal hook_or_fn_0x242b4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    double d0 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"AWEGradientView");
    if (!r3) goto label_0x242c6c;
    r4 = DYMsg(arg0, @selector(superview));
    if (!r4) goto label_0x242c60;
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYMsg(arg0, @selector(convertRect:toView:), r4, arg3);
    r7 = DYMsg(r4, @selector(bounds));
    r8 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r9 = DYMsg(r8, @selector(scale));
    r10 = DYCallSDK(CGRectGetMinX, r8, arg1, r4, arg3);
    r11 = DYCallSDK(CGRectGetMinX, r10, arg1, r4, arg3);
    if (0.5 > d9) goto label_0x242c60;
    r12 = DYCallSDK(CGRectGetWidth, r11, arg1, r4, arg3);
    r13 = DYCallSDK(CGRectGetWidth, r12, arg1, r4, arg3);
    if (0.5 <= d9) goto label_0x242c98;

label_0x242c60: ;
    goto label_0x242c70;

label_0x242c6c: ;
    return 0;

label_0x242c98: ;
    if (!0) goto label_0x242cf4;
    r14 = DYCallSDK(CGRectGetMinY);
    r15 = DYCallSDK(CGRectGetMinY, r14);
    if (d0 > d9) goto label_0x242c60;
    r16 = DYCallSDK(CGRectGetMaxY, r15);
    r17 = DYCallSDK(CGRectGetMaxY, r16);
    goto label_0x242c64;

label_0x242cf4: ;
    r18 = DYCallSDK(CGRectGetMaxY);
    r19 = DYCallSDK(CGRectGetMaxY, r18);
    if (d0 > d9) goto label_0x242c60;
    r20 = DYCallSDK(CGRectGetMinY, r19);
    r21 = DYCallSDK(CGRectGetMinY, r20);
    goto label_0x242c64;

label_0x242c64: ;
label_0x242c70: ;
    return (DYVal)DYVal();
}

// [0x242d4c..0x242e10]
DYVal hook_or_fn_0x242d4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x242df4;
    if (arg3 > 12) goto label_0x242df4;
    r1 = DYMsg(arg0, @selector(childViewControllers));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x242df0;

label_0x242d98: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x242da8;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4);
    r6 = DYMsg(r5, @selector(isEqualToString:), arg1);
    if (!r6) goto label_0x242dcc;
    r7 = DYMsg(arg2, @selector(addObject:), (*DYVal(v8))[0]);

label_0x242dcc: ;
    r8 = hook_or_fn_0x242d4c((*DYVal(v8))[0], arg1, arg2, (arg3 + 1));
    if ((0 + 1) < r2) goto label_0x242d9c;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x242d98;
    if (stack_chk_guard != v8) goto label_0x242e0c;
    return arg1;

label_0x242e0c: ;

label_0x242d9c: ;
label_0x242da8: ;
label_0x242df0: ;
label_0x242df4: ;
    return (DYVal)DYVal();
}

// [0x242e10..0x242e34] // GlobalBlock struct @ 0x744260 | Refs: AWECommentInputViewSwiftImpl.CommentInputContainerView
DYVal __global_block_invoke_0x242e10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88e4e0 = DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView");
    return DYCallSDK(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView");
}

// [0x242e34..0x242e70]
DYVal hook_or_fn_0x242e34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0[0x20], @selector(collectionViewLayout));
    r2 = DYMsg(r1, @selector(invalidateLayout));
    r3 = DYMsg(arg0[0x20], @selector(layoutIfNeeded));
    return hook_or_fn_0x242efc(r3, arg1, arg2, arg3);
}

// [0x242e70..0x242efc]
DYVal hook_or_fn_0x242e70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (arg0[0x50] != 1) goto label_0x242e94;
    r1 = DYMsg(arg0[0x20], @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x242e94: ;
    if (arg0[0x51] != 1) goto label_0x242ec0;
    r2 = DYMsg(arg0[0x20], @selector(collectionViewLayout));
    r3 = DYMsg(r2, @selector(invalidateLayout));
    r4 = DYMsg(arg0[0x20], @selector(layoutIfNeeded));

label_0x242ec0: ;
    if (arg0[0x52] != 1) goto label_0x242ef4;
    r5 = hook_or_fn_0x242efc();
    if (!r5) goto label_0x242ef4;
    return DYCallSDK(objc_setAssociatedObject, arg0[0x28], 0x88be5a, 0, 1);

label_0x242ef4: ;
    return v0;
}

// [0x242efc..0x242f7c] // Refs: NSIndexPath
DYVal hook_or_fn_0x242efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(currentIndex));
    if (((r1 >> 63) & 1)) goto label_0x242f68;
    r2 = DYMsg(arg1, @selector(numberOfSections));
    if (!r2) goto label_0x242f68;
    r3 = DYMsg(arg1, @selector(numberOfItemsInSection:), 0);
    if (r1 >= r3) goto label_0x242f68;
    r4 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForItem:inSection:), r1, 0);
    r5 = DYMsg(arg1, @selector(scrollToItemAtIndexPath:atScrollPosition:animated:), r4, 2, 0);
    goto label_0x242f6c;

label_0x242f68: ;
    return 0;

label_0x242f6c: ;
    return (DYVal)DYVal();
}

// [0x242f7c..0x243068] // Refs: NSDictionary
DYVal hook_or_fn_0x242f7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"id");
    r2 = hook_or_fn_0x243068(r1, arg1, @"id", arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x242fd4;
    goto label_0x243054;

label_0x242fd4: ;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"entry");
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"entry");
    if (!(r6 & 1)) goto label_0x24301c;
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"entry");
    goto label_0x243020;
    r8 = DYMsg(NSDictionary0__struct, @selector(objectForKeyedSubscript:), @"id");
    r9 = hook_or_fn_0x243068(r8, r5, @"id");
    return r9;

label_0x24301c: ;
label_0x243020: ;
label_0x243054: ;
    return (DYVal)DYVal();
}

// [0x243068..0x2430a8] // Refs: NSString
DYVal hook_or_fn_0x243068(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(@""));
}

// [0x2430a8..0x2431c0] // GlobalBlock struct @ 0x744280
DYVal __global_block_invoke_0x2430a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"clubState");
    r2 = DYMsg(r1, @selector(isEqual:), @"joined");
    if (!r2) goto label_0x243108;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"clubLevel");
    r4 = hook_or_fn_0x2431c0(r3, arg1, @"clubLevel", arg3);
    goto label_0x24310c;

label_0x243108: ;
    r5 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"clubState");
    r6 = DYMsg(r5, @selector(isEqual:), @"joined");
    if (!r6) goto label_0x24315c;
    r7 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"clubLevel");
    r8 = hook_or_fn_0x2431c0(r7, @"clubLevel");
    goto label_0x243160;

label_0x24315c: ;
    if (-2 != -2) goto label_0x2431a4;
    r9 = hook_or_fn_0x242f7c(arg1);
    r10 = hook_or_fn_0x242f7c(arg2);
    r11 = DYMsg(r9, @selector(compare:options:), r10, 2);
    goto label_0x2431ac;

label_0x2431a4: ;
    return ((-2 > -2) ? -1 : (-1 + 1));

label_0x24310c: ;
label_0x243160: ;
label_0x2431ac: ;
    return (DYVal)DYVal();
}

// [0x2431c0..0x24326c] // Refs: NSNumber
DYVal hook_or_fn_0x2431c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x243258;
    r3 = DYMsg(arg0, @selector(objCType));
    if (!r3) goto label_0x243258;
    if ((*DYVal(r3)) == 0x42) goto label_0x243208;
    if ((*DYVal(r3)) == 0x43) goto label_0x243208;
    if ((*DYVal(r3)) != 0x63) goto label_0x243210;

label_0x243208: ;
    if (!v0[0x1]) goto label_0x243258;
    r4 = DYMsg(arg0, @selector(doubleValue));
    goto label_0x24325c;

label_0x243258: ;
    return -1;

label_0x243210: ;
label_0x24325c: ;
    return (DYVal)DYVal();
}

// [0x24326c..0x24341c] // Refs: NSCharacterSet, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x24326c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x243068(arg1, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r3 = DYMsg(r1, @selector(stringByTrimmingCharactersInSet:), r2);
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r5 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r5) goto label_0x2433ec;

label_0x2432f4: ;

label_0x2432f8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x243308;
    r6 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x243308: ;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x2433cc;
    r9 = DYMsg(r3, @selector(length));
    if (!r9) goto label_0x2433c4;
    r10 = DYMsg(@[@"name", @"handle", @"uid", @"secUID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r10) goto label_0x2433cc;

label_0x243344: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x24335c;
    r11 = DYCallSDK(objc_enumerationMutation, @[@"name", @"handle", @"uid", @"secUID"]);

label_0x24335c: ;
    r12 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r13 = hook_or_fn_0x243068(r12, v8[0]);
    r14 = DYMsg(r13, @selector(rangeOfString:options:), r3, 129);
    if (r14 != 9223372036854775807) goto label_0x2433c4;
    if ((0 + 1) < r10) goto label_0x243348;
    r15 = DYMsg(@[@"name", @"handle", @"uid", @"secUID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r15) goto label_0x243344;
    goto label_0x2433cc;

label_0x2433c4: ;
    r16 = DYMsg(r4, @selector(addObject:), v8[0]);

label_0x2433cc: ;
    if ((0 + 1) < r5) goto label_0x2432f8;
    r17 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r17) goto label_0x2432f4;
    r18 = DYMsg(r4, @selector(copy));
    if (stack_chk_guard != r5) goto label_0x243418;
    return r18;

label_0x243418: ;

label_0x243348: ;
label_0x2433ec: ;
    return (DYVal)DYVal();
}

// [0x24341c..0x2435e0] // Refs: NSString
DYVal hook_or_fn_0x24341c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v2, v30;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"clubState");
    r2 = DYMsg(r1, @selector(isEqual:), @"not_joined");
    if (!(r2 & 1)) goto label_0x243468;
    goto label_0x2435d0;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"clubState");
    r4 = DYMsg(r3, @selector(isEqual:), @"joined");
    if (!r4) goto label_0x2434fc;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"clubLevel");
    r6 = hook_or_fn_0x2431c0(r5, v30, @"clubLevel", arg3);
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"clubName");
    r8 = hook_or_fn_0x243068(r7, v30, @"clubName", arg3);
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x243508;
    r10 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"clubName");
    goto label_0x243510;

label_0x2434fc: ;
    goto label_0x2435d0;

label_0x243508: ;
    r11 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"light");
    r12 = DYMsg(r11, @selector(isEqual:), @"lit");
    if (!(r12 & 1)) goto label_0x243550;
    goto label_0x243590;

label_0x243550: ;
    r13 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"light");
    r14 = DYMsg(r13, @selector(isEqual:), @"unlit");
    if (((@"灯牌状态待确认" >> 63) & 1)) goto label_0x2435b0;
    goto label_0x2435bc;

label_0x2435b0: ;

label_0x2435bc: ;
    r15 = DYMsg(v0, @selector(stringWithFormat:), v2);
    return r15;

label_0x243468: ;
label_0x243510: ;
label_0x243590: ;
label_0x2435d0: ;
    return (DYVal)DYVal();
}

// [0x2435e0..0x2436cc] // Refs: NSString
DYVal hook_or_fn_0x2435e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"memberState");
    r2 = DYMsg(r1, @selector(isEqual:), @"not_member");
    if (!(r2 & 1)) goto label_0x243634;
    goto label_0x2436bc;

label_0x243634: ;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"memberState");
    r4 = DYMsg(r3, @selector(isEqual:), @"member");
    if (!r4) goto label_0x2436a8;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"memberLevel");
    r6 = hook_or_fn_0x2431c0(r5, @"memberLevel");
    if (((r6 >> 63) & 1)) goto label_0x2436b4;
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"专属会员 Lv.%ld");
    goto label_0x2436bc;

label_0x2436a8: ;
    goto label_0x2436bc;

label_0x2436b4: ;
    return @"已加入专属会员 · 等级待确认";

label_0x2436bc: ;
    return (DYVal)DYVal();
}

// [0x2436cc..0x24387c] // Refs: NSDictionary
DYVal hook_or_fn_0x2436cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r1) goto label_0x24383c;

label_0x24370c: ;

label_0x243710: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x243720;
    r2 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x243720: ;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r3);
    if (!(r4 & 1)) goto label_0x24381c;
    r5 = DYMsg(@[@"id", @"uid", @"secUID", @"handle"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r5) goto label_0x24381c;

label_0x243754: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x24376c;
    r6 = DYCallSDK(objc_enumerationMutation, @[@"id", @"uid", @"secUID", @"handle"]);
    r7 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r8 = hook_or_fn_0x243068(r7, (*DYVal(v8))[0]);
    r9 = DYMsg(arg1, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r10 = hook_or_fn_0x243068(r9, (*DYVal(v8))[0]);
    r11 = DYMsg(r8, @selector(length));
    if (!r11) goto label_0x2437f4;
    r12 = DYMsg(r10, @selector(length));
    if (!r12) goto label_0x2437f4;
    r13 = DYMsg((*DYVal(v8))[0], @selector(isEqual:), @"handle");
    if (!r13) goto label_0x2437ec;
    r14 = DYMsg(r8, @selector(caseInsensitiveCompare:), r10);
    if (!r14) goto label_0x243844;
    goto label_0x2437f4;
    r15 = DYMsg(r8, @selector(isEqual:), r10);
    if ((r15 & 1)) goto label_0x243844;
    if ((0 + 1) < r5) goto label_0x243758;
    r16 = DYMsg(@[@"id", @"uid", @"secUID", @"handle"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r16) goto label_0x243754;

label_0x24381c: ;
    if ((0 + 1) < r1) goto label_0x243710;
    r17 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r17) goto label_0x24370c;

label_0x24383c: ;
    goto label_0x243850;

label_0x243850: ;
    if (stack_chk_guard != v8) goto label_0x243878;
    return 1;

label_0x243878: ;

label_0x243758: ;
label_0x24376c: ;
label_0x2437ec: ;
label_0x2437f4: ;
label_0x243844: ;
    return (DYVal)DYVal();
}

// [0x24387c..0x2439e0] // Refs: NSDictionary, NSMutableArray, NSNumber
DYVal hook_or_fn_0x24387c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x50, local_0x60, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r2 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (!r2) goto label_0x2439b4;

label_0x2438bc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2438cc;
    r3 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x2438cc: ;
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r4);
    if (!(r5 & 1)) goto label_0x24399c;
    r6 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r7 = hook_or_fn_0x243068(r6, r4, @"id");
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x24399c;
    r9 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r10 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"enabled");
    r11 = DYMsg(r10, @selector(boolValue));
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r11);
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x50, 2);
    r14 = DYMsg(r1, @selector(addObject:), r13);
    if ((0 + 1) < r2) goto label_0x2438c0;
    r15 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (r15) goto label_0x2438bc;
    r16 = DYMsg(r1, @selector(copy));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2439dc;
    return r16;

label_0x2439dc: ;

label_0x2438c0: ;
label_0x24399c: ;
label_0x2439b4: ;
    return (DYVal)DYVal();
}

// [0x24452c..0x2445d8]
DYVal hook_or_fn_0x24452c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!*(arg0 + 0x20)) goto label_0x2445ac;
    r1 = DYMsg(*(arg0 + 0x20), @selector(busy));
    if (!r1) goto label_0x2445b4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r2 != arg0[0x28]) goto label_0x2445bc;
    r3 = DYMsg(*(arg0 + 0x20), @selector(account));
    r4 = DYMsg(*(arg0 + 0x20), @selector(accountGeneration));
    r5 = hook_or_fn_0x211eb8(r3, r4, arg2, arg3);
    goto label_0x2445c0;

label_0x2445ac: ;
    goto label_0x2445c8;

label_0x2445b4: ;
    goto label_0x2445c4;

label_0x2445bc: ;
    return 0;

label_0x2445c0: ;
label_0x2445c4: ;
label_0x2445c8: ;
    return (DYVal)DYVal();
}

// [0x2445d8..0x244624]
DYVal hook_or_fn_0x2445d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x244618;
    r1 = DYMsg(*(arg0 + 0x28), @selector(setStatus:), arg1);
    r2 = DYMsg(*(arg0 + 0x28), @selector(publish:), 0);

label_0x244618: ;
    return arg1;
}

// [0x244624..0x244670]
DYVal hook_or_fn_0x244624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x244664;
    r1 = DYMsg(*(arg0 + 0x28), @selector(setResult:), arg1);
    r2 = DYMsg(*(arg0 + 0x28), @selector(publish:), 1);

label_0x244664: ;
    return arg1;
}

// [0x244670..0x244794] // Refs: UIApplication
DYVal hook_or_fn_0x244670(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x244784;
    r1 = DYMsg(*(arg0 + 0x28), @selector(setBusy:), 0);
    if (!arg1) goto label_0x2446f0;
    r2 = DYMsg(*(arg0 + 0x28), @selector(setResult:), arg1);
    r3 = DYMsg(arg1, @selector(person));
    if (r3) goto label_0x2446dc;
    r4 = DYMsg(*(arg0 + 0x28), @selector(person));
    r5 = DYMsg(*(arg0 + 0x28), @selector(setPerson:), r4);
    if (r3) goto label_0x2446ec;

label_0x2446f0: ;
    r6 = DYMsg(arg1, @selector(libraryComplete));
    r7 = DYMsg(*(arg0 + 0x28), @selector(setComplete:), r6);
    r8 = DYMsg(arg2, @selector(localizedDescription));
    if (r8) goto label_0x24473c;
    r9 = DYMsg(*(arg0 + 0x28), @selector(complete));
    r10 = DYMsg(*(arg0 + 0x28), @selector(setStatus:), ((r9 != 0) ? DYVal(@"查询完成" ) : DYVal(@"查询已暂停，可继续")));
    r11 = DYMsg(*(arg0 + 0x28), @selector(complete));
    if ((r11 & 1)) goto label_0x244778;
    r12 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r13 = DYMsg(r12, @selector(applicationState));
    if (!r13) goto label_0x244778;
    r14 = DYMsg(*(arg0 + 0x28), @selector(setResumeWhenActive:), 1);
    r15 = DYMsg(*(arg0 + 0x28), @selector(publish:), 1);
    return arg1;

label_0x2446dc: ;
label_0x2446ec: ;
label_0x24473c: ;
label_0x244778: ;
label_0x244784: ;
    return (DYVal)DYVal();
}

// [0x244794..0x244824]
DYVal hook_or_fn_0x244794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x246c80(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x244810;
    r2 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 14, 1, 1, arg3);
    r3 = DYMsg(r2, @selector(firstObject));
    r4 = DYMsg(r3, @selector(stringByAppendingPathComponent:), @"DY778/FansQueries");
    r5 = DYMsg(r4, @selector(stringByAppendingPathComponent:), arg0);
    goto label_0x244814;

label_0x244810: ;
    return 0;

label_0x244814: ;
    return (DYVal)DYVal();
}

// [0x244824..0x2448a8] // Refs: NSFileManager, NSPropertyListSerialization
DYVal hook_or_fn_0x244824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(r1, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), arg0[0x20], 1, 0, 0);
    r3 = DYMsg(objc_getClass("NSPropertyListSerialization"), @selector(dataWithPropertyList:format:options:error:), arg0[0x28], 200, 0, 0);
    if (!r3) goto label_0x24489c;
    r4 = DYMsg(arg0[0x20], @selector(stringByAppendingPathComponent:), arg0[0x30]);
    r5 = DYMsg(r3, @selector(writeToFile:options:error:), r4, 1, 0);

label_0x24489c: ;
    return r3;
}

// [0x245480..0x2454ec]
DYVal hook_or_fn_0x245480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = hook_or_fn_0x23ea8c(arg0, arg2, arg2, arg3);
    if (!r1) goto label_0x2454cc;
    if (!v8) goto label_0x2454d4;
    if (!arg1) goto label_0x2454d8;
    if (!arg3) goto label_0x2454d8;
    r2 = hook_or_fn_0x23ea8c(arg1, arg3, arg2, arg3);
    goto label_0x2454d8;

label_0x2454cc: ;
    goto label_0x2454d8;

label_0x2454d4: ;
    return 1;

label_0x2454d8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansQuerySession

@implementation DY778FansQuerySession

// [0x2439e0..0x243aac] // Keys: DY778.AccountScopeChanged, DYInsSparkPreferencesChangedNotification
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansQuerySession")), @selector(init));
    if (!r1) goto label_0x243a9c;
    r2 = DYMsg(objc_getClass("DY778FansService"), @selector(new));
    r3 = DYMsg(r1, @selector(setService:), r2);
    r4 = DYMsg(r1, @selector(setStatus:), @"等待查询");
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(r5, @selector(addObserver:selector:name:object:), r1, @selector(scopeChanged), @"DY778.AccountScopeChanged", 0);
    r7 = DYMsg(r5, @selector(addObserver:selector:name:object:), r1, @selector(scopeChanged), @"DYInsSparkPreferencesChangedNotification", 0);
    r8 = DYMsg(r5, @selector(addObserver:selector:name:object:), r1, @selector(background), DYVal(UIApplicationDidEnterBackgroundNotification), 0);
    r9 = DYMsg(r5, @selector(addObserver:selector:name:object:), r1, @selector(active), DYVal(UIApplicationDidBecomeActiveNotification), 0);
    return r1;

label_0x243a9c: ;
    return (id)DYVal();
}

// [0x243aac..0x243b14]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self, @selector(service));
    r4 = DYMsg(r3, @selector(cancel));
    r5 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansQuerySession")), @selector(dealloc));
    return;
}

// [0x243b14..0x243e04]
- (id)record {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0, local_0x40, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(identifier));
    r2 = DYMsg(self, @selector(account));
    r3 = DYMsg(self, @selector(person));
    r4 = DYMsg(self, @selector(entries));
    r5 = DYMsg(self, @selector(complete));
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r5);
    r7 = DYMsg(self, @selector(status));
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x98), &local_0xc0, 7);
    r9 = DYMsg(r8, @selector(mutableCopy));
    r10 = DYMsg(self, @selector(anchor));
    if (!r10) goto label_0x243cc4;
    r11 = DYMsg(self, @selector(anchor));
    r12 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r11, @"anchor");

label_0x243cc4: ;
    r13 = DYMsg(self, @selector(startedAt));
    if (!r13) goto label_0x243d00;
    r14 = DYMsg(self, @selector(startedAt));
    r15 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r14, @"started");

label_0x243d00: ;
    r16 = DYMsg(self, @selector(updatedAt));
    if (!r16) goto label_0x243d3c;
    r17 = DYMsg(self, @selector(updatedAt));
    r18 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r17, @"updated");

label_0x243d3c: ;
    r19 = DYMsg(self, @selector(result));
    if (!r19) goto label_0x243de4;
    r20 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r21 = DYMsg(@[@"person", @"anchor", @"level", @"minimum", @"maximum", @"clubs", @"date", @"notice", @"source", @"libraryRows", @"libraryTotal", @"libraryCompleted", /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r21) goto label_0x243dd4;

label_0x243d78: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x243d88;
    r22 = DYCallSDK(objc_enumerationMutation, @[@"person", @"anchor", @"level", @"minimum", @"maximum", @"clubs", @"date", @"notice", @"source", @"libraryRows", @"libraryTotal", @"libraryCompleted", /* +2 more */]);
    r23 = DYMsg(self, @selector(result));
    r24 = DYMsg(r23, @selector(valueForKey:), (*DYVal(v8))[0]);
    if (!r24) goto label_0x243dbc;
    r25 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r24, (*DYVal(v8))[0]);
    if ((0 + 1) < r21) goto label_0x243d7c;
    r26 = DYMsg(@[@"person", @"anchor", @"level", @"minimum", @"maximum", @"clubs", @"date", @"notice", @"source", @"libraryRows", @"libraryTotal", @"libraryCompleted", /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r26) goto label_0x243d78;

label_0x243dd4: ;
    r27 = DYMsg(r9, @selector(setObject:forKeyedSubscript:), r20, @"result");
    r28 = DYMsg(r9, @selector(copy));
    if (stack_chk_guard != v8) goto label_0x243e00;
    return r28;

label_0x243e00: ;

label_0x243d7c: ;
label_0x243d88: ;
label_0x243dbc: ;
label_0x243de4: ;
    return (id)DYVal();
}

// [0x243e04..0x243f64]
- (void)publish:(BOOL)publish {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v30;
    if (!publish) goto label_0x243f34;
    r1 = DYMsg(self, @selector(startedAt));
    if (!r1) goto label_0x243f34;
    r2 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r3 = DYMsg(self, @selector(setUpdatedAt:), r2);
    r4 = DYMsg(self, @selector(record));
    r5 = DYMsg(self, @selector(account));
    r6 = hook_or_fn_0x244794(r5, v30, r2);
    r7 = DYMsg(self, @selector(identifier));
    r8 = DYMsg(r7, @selector(stringByAppendingPathExtension:), @"plist");
    if (!r6) goto label_0x243f28;
    r9 = DYMsg(r8, @selector(lastPathComponent));
    r10 = DYMsg(r9, @selector(isEqual:), r8);
    if (!r10) goto label_0x243f28;
    r11 = DYCallSDK(dispatch_async, g_data_0x88e4f8, &local_0x8, r8);

label_0x243f34: ;
    r12 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r13 = DYMsg(r12, @selector(postNotificationName:object:), @"DY778FansQuerySessionChanged", self);
    return;

label_0x243f28: ;
    return;
}

// [0x243f64..0x243fc8]
- (void)pause {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(busy));
    if (!r1) goto label_0x243fc0;
    r2 = DYMsg(self, @selector(setResumeWhenActive:), 0);
    r3 = DYMsg(self, @selector(generation));
    r4 = DYMsg(self, @selector(setGeneration:), (r3 + 1));
    r5 = DYMsg(self, @selector(service));
    r6 = DYMsg(r5, @selector(cancel));
    r7 = DYMsg(self, @selector(setBusy:), 0);
    r8 = DYMsg(self, @selector(setStatus:), @"查询已暂停，点击继续从未完成的主播开始");
    DYMsg(self, @selector(publish:), 1);
    return;

label_0x243fc0: ;
    return;
}

// [0x243fc8..0x244084]
- (void)scopeChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(busy));
    if (!r1) goto label_0x244030;
    r2 = DYMsg(self, @selector(account));
    r3 = DYMsg(self, @selector(accountGeneration));
    r4 = hook_or_fn_0x211eb8(r2, r3);
    if (!(r4 & 1)) goto label_0x244014;
    r5 = hook_or_fn_0x190cc4(@"fans.enabled", r3);
    if (!(r5 & 1)) goto label_0x244018;
    goto label_0x244030;
    r6 = DYMsg(self, @selector(pause));
    r7 = DYMsg(self, @selector(setStatus:), @"账号或设置已变化，进度已保存");
    r8 = DYMsg(self, @selector(publish:), 1);
    r9 = hook_or_fn_0x190cc4(@"fans.enabled", r3, 1);
    if (!r9) goto label_0x244070;
    r10 = DYMsg(self, @selector(account));
    r11 = hook_or_fn_0x21179c(r10, r3, 1);
    r12 = DYMsg(r10, @selector(isEqual:), r11);
    if (!(r12 & 1)) goto label_0x244070;
    return;
    DYMsg(self, @selector(setResumeWhenActive:), 0);
    return;

label_0x244014: ;
label_0x244018: ;
label_0x244030: ;
label_0x244070: ;
    return;
}

// [0x244084..0x2440c0]
- (void)background {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(busy));
    if (!(r1 & 1)) goto label_0x2440a0;
    goto label_0x2440ac;

label_0x2440a0: ;
    r2 = DYMsg(self, @selector(resumeWhenActive));
    r3 = DYMsg(self, @selector(pause));
    DYMsg(self, @selector(setResumeWhenActive:), r2);
    return;

label_0x2440ac: ;
    return;
}

// [0x2440c0..0x244128]
- (void)active {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(resumeWhenActive));
    if (!r1) goto label_0x244120;
    r2 = DYMsg(self, @selector(setResumeWhenActive:), 0);
    r3 = DYMsg(self, @selector(account));
    r4 = DYMsg(self, @selector(accountGeneration));
    r5 = hook_or_fn_0x211eb8(r3, r4, 0);
    if (!r5) goto label_0x244120;
    DYMsg(self, @selector(resume));
    return;

label_0x244120: ;
    return;
}

// [0x244128..0x244418]
- (void)resume {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x38, local_0x68, local_0x8;
    DYVal v0, v29, v30;
    r1 = DYMsg(self, @selector(busy));
    if ((r1 & 1)) goto label_0x2443c4;
    r2 = DYMsg(self, @selector(complete));
    if ((r2 & 1)) goto label_0x2443c4;
    r3 = hook_or_fn_0x190cc4(@"fans.enabled", v30);
    if (!r3) goto label_0x2443c4;
    r4 = DYMsg(self, @selector(account));
    r5 = hook_or_fn_0x21179c(r4, v30);
    r6 = DYMsg(r4, @selector(isEqual:), r5);
    if (!r6) goto label_0x2443cc;
    r7 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r8 = DYMsg(r7, @selector(applicationState));
    if (r8) goto label_0x2443c4;
    r9 = hook_or_fn_0x211e74(r4, v30, r5);
    r10 = DYMsg(self, @selector(setAccountGeneration:), r9);
    r11 = DYMsg(self, @selector(generation));
    r12 = DYMsg(self, @selector(setGeneration:), (r11 + 1));
    r13 = DYMsg(self, @selector(setBusy:), 1);
    r14 = DYMsg(self, @selector(startedAt));
    r15 = DYMsg(self, @selector(setStatus:), ((r14 == 0) ? DYVal(@"正在查询主播库…" ) : DYVal(@"正在继续上次查询…")));
    r16 = DYMsg(self, @selector(startedAt));
    if (r16) goto label_0x244230;
    r17 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r18 = DYMsg(self, @selector(setStartedAt:), r17);

label_0x244230: ;
    *(v29 - 0x68) = /* weak */ self;
    r19 = DYMsg(self, @selector(service));
    r20 = DYMsg(r19, @selector(setProgress:), &local_0x68);
    r21 = DYMsg(self, @selector(service));
    r22 = DYMsg(r21, @selector(setPartialResult:), &local_0x38);
    r23 = DYMsg(self, @selector(publish:), 1);
    r24 = DYMsg(self, @selector(service));
    r25 = DYMsg(self, @selector(person));
    r26 = DYMsg(self, @selector(entries));
    r27 = DYMsg(self, @selector(result));
    r28 = DYMsg(r24, @selector(resumeLibraryForTarget:entries:result:completion:), r25, r26, r27, &local_0x8);

label_0x2443c4: ;
    return;
    return;
    goto label_0x244404;
    goto label_0x244400;
    goto label_0x244408;

label_0x244400: ;
    r29 = __Unwind_Resume(v0);

label_0x2443cc: ;
label_0x244404: ;
label_0x244408: ;
    return;
}

// [0x244418..0x24441c]
- (id)identifier {
    return self->_identifier;
}

// [0x24441c..0x244420]
- (void)setIdentifier:(id)identifier {
    self->_identifier = identifier;
    return;
}

// [0x244420..0x244424]
- (id)account {
    return self->_account;
}

// [0x244424..0x244428]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x244428..0x24442c]
- (id)status {
    return self->_status;
}

// [0x24442c..0x244430]
- (void)setStatus:(id)status {
    self->_status = status;
    return;
}

// [0x244430..0x244434]
- (id)person {
    return self->_person;
}

// [0x244434..0x244438]
- (void)setPerson:(id)person {
    self->_person = person;
    return;
}

// [0x244438..0x24443c]
- (id)anchor {
    return self->_anchor;
}

// [0x24443c..0x244440]
- (void)setAnchor:(id)anchor {
    self->_anchor = anchor;
    return;
}

// [0x244440..0x244444]
- (id)entries {
    return self->_entries;
}

// [0x244444..0x244448]
- (void)setEntries:(id)entries {
    self->_entries = entries;
    return;
}

// [0x244448..0x24444c]
- (id)result {
    return self->_result;
}

// [0x24444c..0x244468]
- (void)setResult:(id)result {
    self->_result = result;
    return;
}

// [0x244468..0x24446c]
- (id)startedAt {
    return self->_startedAt;
}

// [0x24446c..0x244488]
- (void)setStartedAt:(id)startedAt {
    self->_startedAt = startedAt;
    return;
}

// [0x244488..0x24448c]
- (id)updatedAt {
    return self->_updatedAt;
}

// [0x24448c..0x2444a8]
- (void)setUpdatedAt:(id)updatedAt {
    self->_updatedAt = updatedAt;
    return;
}

// [0x2444a8..0x2444ac]
- (BOOL)busy {
    return self->_busy;
}

// [0x2444ac..0x2444b0]
- (void)setBusy:(BOOL)busy {
    self->_busy = busy;
    return;
}

// [0x2444b0..0x2444b4]
- (BOOL)complete {
    return self->_complete;
}

// [0x2444b4..0x2444b8]
- (void)setComplete:(BOOL)complete {
    self->_complete = complete;
    return;
}

// [0x2444b8..0x2444bc]
- (id)service {
    return self->_service;
}

// [0x2444bc..0x2444d8]
- (void)setService:(id)service {
    self->_service = service;
    return;
}

// [0x2444d8..0x2444dc]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x2444dc..0x2444e0]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x2444e0..0x2444e4]
- (NSUInteger)accountGeneration {
    return self->_accountGeneration;
}

// [0x2444e4..0x2444e8]
- (void)setAccountGeneration:(NSUInteger)accountGeneration {
    self->_accountGeneration = accountGeneration;
    return;
}

// [0x2444e8..0x2444ec]
- (BOOL)resumeWhenActive {
    return self->_resumeWhenActive;
}

// [0x2444ec..0x2444f0]
- (void)setResumeWhenActive:(BOOL)resumeWhenActive {
    self->_resumeWhenActive = resumeWhenActive;
    return;
}


// [0x2448a8..0x2448fc]
+ (void)initialize {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("DY778FansQuerySession"), @selector(class));
    if (self == r1) goto label_0x2448d4;
    return;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    g_data_0x88e4f0 = r2;
    r3 = DYCallSDK(dispatch_queue_create, "com.dy778.fans.history", 0);
    g_data_0x88e4f8 = r3;
    return;

label_0x2448d4: ;
    return;
}

// [0x2448fc..0x244b80]
+ (id)newSessionForPerson:(id)newSessionForPerson anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x20, local_0x68, local_0x70;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x21179c(anchor, v30, newSessionForPerson, anchor);
    r2 = DYMsg(g_data_0x88e4f0, @selector(allValues));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x70, 16);
    if (!r3) goto label_0x244a04;

label_0x244968: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x244978;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x244978: ;
    r5 = DYMsg(v8[0], @selector(busy));
    if (!r5) goto label_0x2449ec;
    r6 = DYMsg(v8[0], @selector(account));
    r7 = DYMsg(r6, @selector(isEqual:), r1);
    if (!(r7 & 1)) goto label_0x2449e8;
    r8 = DYMsg(v8[0], @selector(person));
    r9 = DYMsg(v8[0], @selector(anchor));
    r10 = hook_or_fn_0x245480(r9, r8, r9);
    if ((r10 & 1)) goto label_0x244af0;
    goto label_0x2449ec;
    if ((0 + 1) < r3) goto label_0x24496c;
    r11 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x70, 16);
    if (r11) goto label_0x244968;
    r12 = DYMsg(self, @selector(new));
    r13 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r14 = DYMsg(r13, @selector(UUIDString));
    r15 = DYMsg(r12, @selector(setIdentifier:), r14);
    r16 = hook_or_fn_0x21179c(r13, r14, &local_0x70);
    r17 = DYMsg(r12, @selector(setAccount:), r16);
    r18 = DYMsg(r12, @selector(setPerson:), newSessionForPerson);
    r19 = DYMsg(r12, @selector(setAnchor:), anchor);
    r20 = hook_or_fn_0x211e74(r19, anchor, &local_0x70);
    r21 = DYMsg(r12, @selector(setAccountGeneration:), r20);
    if (!anchor) goto label_0x244afc;
    r22 = DYMsg(anchor, @selector(mutableCopy));
    r23 = DYMsg(r22, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"enabled");
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x68, 1);
    r25 = hook_or_fn_0x236a18(r24, 0, &local_0x68, 1);
    r26 = DYMsg(r12, @selector(setEntries:), ((r25 == 0) ? DYVal(NSArray0__struct ) : DYVal(r25)));
    goto label_0x244b24;
    goto label_0x244b4c;

label_0x244afc: ;
    r27 = DYMsg(r12, @selector(account));
    r28 = hook_or_fn_0x237c00(r27);
    r29 = DYMsg(r12, @selector(setEntries:), r28);

label_0x244b24: ;
    r30 = DYMsg(r12, @selector(identifier));
    r31 = DYMsg(g_data_0x88e4f0, @selector(setObject:forKeyedSubscript:), r12, r30);
    if (stack_chk_guard != v8) goto label_0x244b7c;
    return r12;

label_0x244b7c: ;

label_0x24496c: ;
label_0x2449e8: ;
label_0x2449ec: ;
label_0x244a04: ;
label_0x244af0: ;
label_0x244b4c: ;
    return (id)DYVal();
}

// [0x244b80..0x244f04]
+ (id)historyForPerson:(id)historyForPerson {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x21179c(historyForPerson, historyForPerson);
    r2 = hook_or_fn_0x244794(r1, historyForPerson);
    if (!r2) goto label_0x244ed8;
    r3 = DYCallSDK(dispatch_sync, g_data_0x88e4f8, __global_block_0x24554c, historyForPerson);
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r5 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r6 = DYMsg(r5, @selector(contentsOfDirectoryAtPath:error:), r2, 0);
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r7) goto label_0x244dac;

label_0x244c38: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x244c48;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x244c48: ;
    r9 = DYMsg(v8[0], @selector(pathExtension));
    r10 = DYMsg(r9, @selector(isEqual:), @"plist");
    if (!r10) goto label_0x244d94;
    r11 = DYMsg(r2, @selector(stringByAppendingPathComponent:), v8[0]);
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithContentsOfFile:), r11);
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"account");
    r14 = DYMsg(r13, @selector(isEqual:), r1);
    if (!r14) goto label_0x244d88;
    r15 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"person");
    r16 = hook_or_fn_0x23ea8c(historyForPerson, r15, @"person");
    if (!r16) goto label_0x244d84;
    r17 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"id");
    r18 = DYMsg(objc_getClass("NSString"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, @"id");
    if (!(r19 & 1)) goto label_0x244d80;
    r20 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"started");
    r21 = DYMsg(objc_getClass("NSDate"), @selector(class));
    r22 = DYCallSDK(objc_opt_isKindOfClass, r20, r21, @"started");
    if (!(r22 & 1)) goto label_0x244d8c;
    r23 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"id");
    r24 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), r12, r23);
    goto label_0x244d88;
    if ((0 + 1) < r7) goto label_0x244c3c;
    r25 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r25) goto label_0x244c38;
    r26 = DYMsg(g_data_0x88e4f0, @selector(allValues));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r27) goto label_0x244e98;

label_0x244ddc: ;

label_0x244de0: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x244df0;
    r28 = DYCallSDK(objc_enumerationMutation, r26);

label_0x244df0: ;
    r29 = DYMsg(v8[0], @selector(account));
    r30 = DYMsg(r29, @selector(isEqual:), r1);
    if (!r30) goto label_0x244e7c;
    r31 = DYMsg(v8[0], @selector(startedAt));
    if (!r31) goto label_0x244e7c;
    r32 = DYMsg(v8[0], @selector(person));
    r33 = hook_or_fn_0x23ea8c(historyForPerson, r32, r1);
    if (!r33) goto label_0x244e80;
    r34 = DYMsg(v8[0], @selector(record));
    r35 = DYMsg(v8[0], @selector(identifier));
    r36 = DYMsg(r4, @selector(setObject:forKeyedSubscript:), r34, r35);
    if ((0 + 1) < r27) goto label_0x244de0;
    r37 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r37) goto label_0x244ddc;
    r38 = DYMsg(r4, @selector(allValues));
    r39 = DYMsg(r38, @selector(sortedArrayUsingComparator:), __global_block_0x2454ec);
    goto label_0x244edc;
    if (stack_chk_guard != v8) goto label_0x244f00;
    return NSArray0__struct;

label_0x244f00: ;

label_0x244c3c: ;
label_0x244d80: ;
label_0x244d84: ;
label_0x244d88: ;
label_0x244d8c: ;
label_0x244d94: ;
label_0x244dac: ;
label_0x244e7c: ;
label_0x244e80: ;
label_0x244e98: ;
label_0x244ed8: ;
label_0x244edc: ;
    return (id)DYVal();
}

// [0x244f04..0x24536c]
+ (id)sessionWithRecord:(id)record {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(record, @selector(objectForKeyedSubscript:), @"account");
    r2 = hook_or_fn_0x21179c(r1, v30, @"account");
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    if (!r3) goto label_0x244fb4;
    r4 = DYMsg(record, @selector(objectForKeyedSubscript:), @"id");
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"id");
    if (!(r6 & 1)) goto label_0x244fbc;
    r7 = DYMsg(record, @selector(objectForKeyedSubscript:), @"id");
    r8 = DYMsg(g_data_0x88e4f0, @selector(objectForKeyedSubscript:), r7);
    if (!r8) goto label_0x244fc4;

label_0x244fac: ;
    goto label_0x2450e0;

label_0x244fbc: ;
    goto label_0x2450e4;
    r9 = DYMsg(record, @selector(objectForKeyedSubscript:), @"person");
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, @"person");
    if (!(r11 & 1)) goto label_0x2450d8;
    r12 = DYMsg(record, @selector(objectForKeyedSubscript:), @"entries");
    r13 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"entries");
    if (!(r14 & 1)) goto label_0x2450dc;
    r15 = DYMsg(0, @selector(new));
    r16 = DYMsg(record, @selector(objectForKeyedSubscript:), @"id");
    r17 = DYMsg(r15, @selector(setIdentifier:), r16);
    r18 = DYMsg(record, @selector(objectForKeyedSubscript:), @"account");
    r19 = DYMsg(r15, @selector(setAccount:), r18);
    r20 = DYMsg(record, @selector(objectForKeyedSubscript:), @"person");
    r21 = DYMsg(r15, @selector(setPerson:), r20);
    r22 = DYMsg(record, @selector(objectForKeyedSubscript:), @"anchor");
    r23 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r24 = DYCallSDK(objc_opt_isKindOfClass, r22, r23, @"anchor");
    if (!(r24 & 1)) goto label_0x2450fc;
    r25 = DYMsg(record, @selector(objectForKeyedSubscript:), @"anchor");
    goto label_0x245100;
    if (stack_chk_guard != v8) goto label_0x245368;
    return 0;

label_0x2450fc: ;
    r26 = DYMsg(0, @selector(setAnchor:), 0);
    if (!(r24 & 1)) goto label_0x245110;
    r27 = DYMsg(record, @selector(objectForKeyedSubscript:), @"entries");
    r28 = hook_or_fn_0x236a18(r27, 0, @"entries");
    r29 = DYMsg(0, @selector(setEntries:), r28);
    r30 = DYMsg(0, @selector(entries));
    if (!r30) goto label_0x2450e0;
    r31 = DYMsg(record, @selector(objectForKeyedSubscript:), @"started");
    r32 = DYMsg(0, @selector(setStartedAt:), r31);
    r33 = DYMsg(record, @selector(objectForKeyedSubscript:), @"updated");
    r34 = DYMsg(0, @selector(setUpdatedAt:), r33);
    r35 = DYMsg(record, @selector(objectForKeyedSubscript:), @"complete");
    r36 = DYMsg(r35, @selector(boolValue));
    r37 = DYMsg(0, @selector(setComplete:), r36);
    r38 = DYMsg(0, @selector(complete));
    r39 = DYMsg(0, @selector(setStatus:), ((r38 != 0) ? DYVal(@"已保存的查询结果" ) : DYVal(@"查询已暂停，可继续上次进度")));
    r40 = DYMsg(record, @selector(objectForKeyedSubscript:), @"result");
    r41 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, r40, r41, @"result");
    if (!(r42 & 1)) goto label_0x24532c;
    r43 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"person");
    r44 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, r43, r44, @"person");
    if (!(r45 & 1)) goto label_0x245328;
    r46 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"libraryRows");
    r47 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, r46, r47, @"libraryRows");
    if (!(r48 & 1)) goto label_0x24532c;
    r49 = DYMsg(objc_getClass("DY778FansResult"), @selector(new));
    r50 = DYMsg(0, @selector(setResult:), r49);
    r51 = DYMsg(@[@"person", @"anchor", @"level", @"minimum", @"maximum", @"clubs", @"date", @"notice", @"source", @"libraryRows", @"libraryTotal", @"libraryCompleted", /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r51) goto label_0x24532c;

label_0x2452ac: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x2452bc;
    r52 = DYCallSDK(objc_enumerationMutation, @[@"person", @"anchor", @"level", @"minimum", @"maximum", @"clubs", @"date", @"notice", @"source", @"libraryRows", @"libraryTotal", @"libraryCompleted", /* +2 more */]);
    r53 = DYMsg(r40, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    if (!r53) goto label_0x245310;
    r54 = DYMsg(0, @selector(result));
    r55 = DYMsg(r40, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r56 = DYMsg(r54, @selector(setValue:forKey:), r55, (*DYVal(v8))[0]);
    if ((0 + 1) < r51) goto label_0x2452b0;
    r57 = DYMsg(@[@"person", @"anchor", @"level", @"minimum", @"maximum", @"clubs", @"date", @"notice", @"source", @"libraryRows", @"libraryTotal", @"libraryCompleted", /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r57) goto label_0x2452ac;
    goto label_0x24532c;

label_0x24532c: ;
    r58 = hook_or_fn_0x211e74();
    r59 = DYMsg(0, @selector(setAccountGeneration:), r58);
    r60 = DYMsg(0, @selector(identifier));
    r61 = DYMsg(g_data_0x88e4f0, @selector(setObject:forKeyedSubscript:), 0, r60);
    goto label_0x244fac;

label_0x245368: ;

label_0x244fb4: ;
label_0x244fc4: ;
label_0x2450d8: ;
label_0x2450dc: ;
label_0x2450e0: ;
label_0x2450e4: ;
label_0x245100: ;
label_0x245110: ;
label_0x2452b0: ;
label_0x2452bc: ;
label_0x245310: ;
label_0x245328: ;
    return (id)DYVal();
}

// [0x24536c..0x245480]
+ (id)sessionForPerson:(id)sessionForPerson anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(self, @selector(historyForPerson:), sessionForPerson);
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x245440;

label_0x2453bc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2453cc;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x2453cc: ;
    r4 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"person");
    r5 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"anchor");
    r6 = hook_or_fn_0x245480(sessionForPerson, anchor, r4, r5);
    if (!r6) goto label_0x24542c;
    r7 = DYMsg(self, @selector(sessionWithRecord:), v8[0]);
    if (r7) goto label_0x245458;
    if ((0 + 1) < r2) goto label_0x2453c0;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r8) goto label_0x2453bc;
    r9 = DYMsg(self, @selector(newSessionForPerson:anchor:), sessionForPerson, anchor);
    goto label_0x245460;

label_0x245458: ;
    if (stack_chk_guard != v8) goto label_0x24547c;
    return v0;

label_0x24547c: ;

label_0x2453c0: ;
label_0x24542c: ;
label_0x245440: ;
label_0x245460: ;
    return (id)DYVal();
}

@end
