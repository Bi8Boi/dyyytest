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
    r2 = [(id)arg0 viewIfLoaded];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x242130;
    return r2;

label_0x242130: ;
    r4 = [(id)arg0 viewIfLoaded];
    r5 = hook_or_fn_0x2424b4(r4);
    r6 = hook_or_fn_0x241484(arg0);
    return [(id)g_data_0x88e488 removeObject:arg0];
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
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(mediaContainerView), arg2, arg3);
    if (!(r1 & 1)) goto label_0x242224;
    r2 = [(id)arg0 mediaContainerView];
    goto label_0x242228;

label_0x242224: ;

label_0x242228: ;
    r3 = hook_or_fn_0x2423d8(((0 == 0) ? arg0 : 0), 0);
    if (!r3) goto label_0x2423b4;

label_0x242244: ;
    r4 = hook_or_fn_0x241160();
    if (!r4) goto label_0x24226c;
    r5 = [(id)arg0 window];
    goto label_0x242270;

label_0x24226c: ;
    r6 = [(id)v0 subviews];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r7) goto label_0x242390;

label_0x2422a4: ;
    if ((*v8) == (*v8)) goto label_0x2422b4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x2422b4: ;
    r9 = [UIImageView class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x2422d8;
    goto label_0x2422fc;
    r11 = [v8[0] class];
    r12 = DY_SDK_CALL(NSStringFromClass, r11, r9);
    r13 = [(id)r12 isEqualToString:@"PHLivePhotoView"];
    if (!r13) goto label_0x24237c;

label_0x2422fc: ;
    if (!0) goto label_0x242374;
    if (!v8[0]) goto label_0x24236c;
    r14 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88be56);
    if (r14) goto label_0x242358;
    r15 = [v8[0] contentMode];
    r16 = [NSNumber numberWithInteger:r15];
    r17 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88be56, r16, 1);
    r18 = [(id)g_data_0x88e480 addObject:v8[0]];
    r19 = [v8[0] contentMode];
    if (r19 == 1) goto label_0x24236c;
    r20 = [v8[0] setContentMode:1];
    goto label_0x24237c;

label_0x242374: ;
    r21 = hook_or_fn_0x241338(v8[0]);
    if ((0 + 1) < r7) goto label_0x2422a8;
    r22 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r22) goto label_0x2422a4;
    if ((*stack_chk_guard) != v8) goto label_0x2423d4;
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
    if (arg1 hi 12) goto label_0x242498;
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, arg1, v30, arg3);
    r3 = [(id)r2 isEqualToString:@"AWECommentMediaFeedSwfitImpl.CommentMediaFeedImagePreviewView"];
    if (!r3) goto label_0x242434;
    goto label_0x242498;
    r4 = [(id)arg0 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x242488;

label_0x242450: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x242460;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x2423d8((*v8)[0], (arg1 + 1));
    if (r7) goto label_0x242494;
    if ((0 + 1) < r5) goto label_0x242454;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x242450;
    goto label_0x242498;
    if ((*stack_chk_guard) != (*v8)) goto label_0x2424b0;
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
    r1 = [(id)g_data_0x88e480 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x242534;

label_0x2424f0: ;
    if ((*v8) == g_data_0x88e000) goto label_0x242500;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if ((*v8)[0] == arg0) goto label_0x242518;
    r4 = [(*v8)[0] isDescendantOfView:arg0];
    if (!r4) goto label_0x242520;

label_0x242518: ;
    r5 = hook_or_fn_0x241338((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x2424f4;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x2424f0;
    if ((*stack_chk_guard) != v8) goto label_0x24254c;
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
    r2 = [(id)arg0 view];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, arg1, v30, arg3);
    r5 = [(id)arg0 view];
    r6 = [(id)r5 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6, arg1, v30, arg3);
    if (d8 ls 0.0) goto label_0x2427f0;
    if (d9 ls 0.0) goto label_0x2427f0;
    r8 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88be58, v30, arg3);
    r9 = [(id)r8 boolValue];
    r10 = DY_SDK_CALL(objc_getAssociatedObject, r1, 0x88be59, v30, arg3);
    if (!r9) goto label_0x242638;
    if (!r10) goto label_0x242638;
    r11 = [(id)r10 CGSizeValue];

label_0x242638: ;
    r12 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88be58, kCFBooleanTrue, 1);
    r13 = [NSValue valueWithCGSize:kCFBooleanTrue];
    r14 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88be59, r13, 1);
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be57, 0, 1);
    if (!((d0 ls 0.5) ? (d0 hi 0.5) : (0 + 1))) goto label_0x242690;
    r16 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be5a, kCFBooleanTrue, 1);

label_0x242690: ;
    r17 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be5a);
    r18 = [(id)r17 boolValue];
    r19 = [(id)r1 frame];
    r20 = hook_or_fn_0x24172c(r19, 0x88be5a);
    if (!(r20 & 1)) goto label_0x242754;
    goto label_0x242770;

label_0x2426d4: ;
    r21 = hook_or_fn_0x241484();
    r22 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be57);
    r23 = [(id)r22 boolValue];
    if (!r23) goto label_0x2427f0;
    r24 = [UIView performWithoutAnimation:&local_0x60];
    r25 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be57, 0, 1);
    goto label_0x2427ec;

label_0x242754: ;
    r26 = [(id)r1 frame];
    r27 = [0[0xc38] valueWithCGRect:v2];

label_0x242770: ;
    r28 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88be50, r27, 1);
    if ((r20 & 1)) goto label_0x242788;

label_0x242788: ;
    r29 = [UIView performWithoutAnimation:&local_0x8];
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be51, arg2, arg3);
    r2 = [(id)r1 boolValue];
    if ((r2 & 1)) goto label_0x242900;
    r3 = [(id)arg0 alpha];
    r4 = [NSNumber numberWithDouble:d0];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be52, r4, 1);
    r6 = [(id)arg0 isHidden];
    r7 = [NSNumber numberWithBool:r6];
    r8 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be53, r7, 1);
    r9 = [(id)arg0 isUserInteractionEnabled];
    r10 = [NSNumber numberWithBool:r9];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be54, r10, 1);
    r12 = [(id)arg0 accessibilityElementsHidden];
    r13 = [NSNumber numberWithBool:r12];
    r14 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be55, r13, 1);
    r15 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be51, kCFBooleanTrue, 1);
    r16 = [(id)g_data_0x88e480 addObject:arg0];
    r17 = [(id)arg0 alpha];
    if (d0 == 0.0) goto label_0x242910;
    r18 = [(id)arg0 setAlpha:0.0];
    r19 = [(id)arg0 isHidden];
    if ((r19 & 1)) goto label_0x24291c;
    r20 = [(id)arg0 setHidden:1];
    r21 = [(id)arg0 isUserInteractionEnabled];
    if (!r21) goto label_0x242928;
    r22 = [(id)arg0 setUserInteractionEnabled:0];
    r23 = [(id)arg0 accessibilityElementsHidden];
    if ((r23 & 1)) goto label_0x242934;
    r24 = [(id)arg0 setAccessibilityElementsHidden:1];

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
    r1 = [NSMutableArray array];
    r2 = hook_or_fn_0x242d4c(arg0, arg1, r1, 0);
    return r1;
}

// [0x242998..0x242a70]
DYVal hook_or_fn_0x242998(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x242a50;
    if (arg2 hi 12) goto label_0x242a50;
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, arg1, arg2, v30);
    r3 = [(id)r2 isEqualToString:arg1];
    if (!(r3 & 1)) goto label_0x2429f0;
    goto label_0x242a50;
    r4 = [(id)arg0 subviews];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x242a4c;

label_0x242a10: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x242a20;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x242998((*v8)[0], arg1, (arg2 + 1));
    if ((r7 & 1)) goto label_0x242a48;
    if ((0 + 1) < r5) goto label_0x242a14;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x242a10;
    goto label_0x242a4c;

label_0x242a48: ;
    if ((*stack_chk_guard) != v8) goto label_0x242a6c;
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
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x242b34;

label_0x242ab0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x242ac0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4);
    r6 = [(id)r5 isEqualToString:@"AWEGradientView"];
    if (!r6) goto label_0x242b08;
    r7 = hook_or_fn_0x242b4c((*v8)[0], 1, @"AWEGradientView");
    if ((r7 & 1)) goto label_0x242afc;
    r8 = hook_or_fn_0x242b4c((*v8)[0], 0, @"AWEGradientView");
    if (!r8) goto label_0x242b1c;

label_0x242afc: ;
    r9 = hook_or_fn_0x242818((*v8)[0]);
    goto label_0x242b10;

label_0x242b08: ;
    r10 = hook_or_fn_0x242a70((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x242ab4;
    goto label_0x242b28;

label_0x242b1c: ;
    r11 = hook_or_fn_0x241338((*v8)[0]);
    goto label_0x242b10;
    r12 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r12) goto label_0x242ab0;
    if ((*stack_chk_guard) != v8) goto label_0x242b48;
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
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = [(id)r2 isEqualToString:@"AWEGradientView"];
    if (!r3) goto label_0x242c6c;
    r4 = [(id)arg0 superview];
    if (!r4) goto label_0x242c60;
    r5 = [(id)arg0 bounds];
    r6 = [(id)arg0 convertRect:r4 toView:arg3];
    r7 = [(id)r4 bounds];
    r8 = UIScreen.mainScreen;
    r9 = [(id)r8 scale];
    r10 = DY_SDK_CALL(CGRectGetMinX, r8, arg1, r4, arg3);
    r11 = DY_SDK_CALL(CGRectGetMinX, r10, arg1, r4, arg3);
    if (0.5 hi d9) goto label_0x242c60;
    r12 = DY_SDK_CALL(CGRectGetWidth, r11, arg1, r4, arg3);
    r13 = DY_SDK_CALL(CGRectGetWidth, r12, arg1, r4, arg3);
    if (0.5 ls d9) goto label_0x242c98;

label_0x242c60: ;
    goto label_0x242c70;

label_0x242c6c: ;
    return 0;

label_0x242c98: ;
    if (!0) goto label_0x242cf4;
    r14 = DY_SDK_CALL(CGRectGetMinY);
    r15 = DY_SDK_CALL(CGRectGetMinY, r14);
    if (d0 hi d9) goto label_0x242c60;
    r16 = DY_SDK_CALL(CGRectGetMaxY, r15);
    r17 = DY_SDK_CALL(CGRectGetMaxY, r16);
    goto label_0x242c64;

label_0x242cf4: ;
    r18 = DY_SDK_CALL(CGRectGetMaxY);
    r19 = DY_SDK_CALL(CGRectGetMaxY, r18);
    if (d0 hi d9) goto label_0x242c60;
    r20 = DY_SDK_CALL(CGRectGetMinY, r19);
    r21 = DY_SDK_CALL(CGRectGetMinY, r20);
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
    if (arg3 hi 12) goto label_0x242df4;
    r1 = [(id)arg0 childViewControllers];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r2) goto label_0x242df0;

label_0x242d98: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x242da8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] class];
    r5 = DY_SDK_CALL(NSStringFromClass, r4);
    r6 = [(id)r5 isEqualToString:arg1];
    if (!r6) goto label_0x242dcc;
    r7 = [(id)arg2 addObject:(*v8)[0]];

label_0x242dcc: ;
    r8 = hook_or_fn_0x242d4c((*v8)[0], arg1, arg2, (arg3 + 1));
    if ((0 + 1) < r2) goto label_0x242d9c;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r9) goto label_0x242d98;
    if ((*stack_chk_guard) != v8) goto label_0x242e0c;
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
    g_data_0x88e4e0 = DY_SDK_CALL(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView");
    return DY_SDK_CALL(NSClassFromString, @"AWECommentInputViewSwiftImpl.CommentInputContainerView");
}

// [0x242e34..0x242e70]
DYVal hook_or_fn_0x242e34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] collectionViewLayout];
    r2 = [(id)r1 invalidateLayout];
    r3 = [arg0[0x20] layoutIfNeeded];
    return hook_or_fn_0x242efc(r3, arg1, arg2, arg3);
}

// [0x242e70..0x242efc]
DYVal hook_or_fn_0x242e70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (arg0[0x50] != 1) goto label_0x242e94;
    r1 = [arg0[0x20] setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x242e94: ;
    if (arg0[0x51] != 1) goto label_0x242ec0;
    r2 = [arg0[0x20] collectionViewLayout];
    r3 = [(id)r2 invalidateLayout];
    r4 = [arg0[0x20] layoutIfNeeded];

label_0x242ec0: ;
    if (arg0[0x52] != 1) goto label_0x242ef4;
    r5 = hook_or_fn_0x242efc();
    if (!r5) goto label_0x242ef4;
    return DY_SDK_CALL(objc_setAssociatedObject, arg0[0x28], 0x88be5a, 0, 1);

label_0x242ef4: ;
    return v0;
}

// [0x242efc..0x242f7c] // Refs: NSIndexPath
DYVal hook_or_fn_0x242efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 currentIndex];
    if (((r1 >> 63) & 1)) goto label_0x242f68;
    r2 = [(id)arg1 numberOfSections];
    if (!r2) goto label_0x242f68;
    r3 = [(id)arg1 numberOfItemsInSection:0];
    if (r1 >= r3) goto label_0x242f68;
    r4 = [NSIndexPath indexPathForItem:r1 inSection:0];
    r5 = [(id)arg1 scrollToItemAtIndexPath:r4 atScrollPosition:2 animated:0];
    goto label_0x242f6c;

label_0x242f68: ;
    return 0;

label_0x242f6c: ;
    return (DYVal)DYVal();
}

// [0x242f7c..0x243068] // Refs: NSDictionary
DYVal hook_or_fn_0x242f7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [(id)arg0 objectForKeyedSubscript:@"id"];
    r2 = hook_or_fn_0x243068(r1, arg1, @"id", arg3);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x242fd4;
    goto label_0x243054;

label_0x242fd4: ;
    r4 = [(id)arg0 objectForKeyedSubscript:@"entry"];
    r5 = [NSDictionary class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, @"entry");
    if (!(r6 & 1)) goto label_0x24301c;
    r7 = [(id)arg0 objectForKeyedSubscript:@"entry"];
    goto label_0x243020;
    r8 = [NSDictionary0__struct objectForKeyedSubscript:@"id"];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? arg0 : @"");
}

// [0x2430a8..0x2431c0] // GlobalBlock struct @ 0x744280
DYVal __global_block_invoke_0x2430a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [(id)arg1 objectForKeyedSubscript:@"clubState"];
    r2 = [(id)r1 isEqual:@"joined"];
    if (!r2) goto label_0x243108;
    r3 = [(id)arg1 objectForKeyedSubscript:@"clubLevel"];
    r4 = hook_or_fn_0x2431c0(r3, arg1, @"clubLevel", arg3);
    goto label_0x24310c;

label_0x243108: ;
    r5 = [(id)arg2 objectForKeyedSubscript:@"clubState"];
    r6 = [(id)r5 isEqual:@"joined"];
    if (!r6) goto label_0x24315c;
    r7 = [(id)arg2 objectForKeyedSubscript:@"clubLevel"];
    r8 = hook_or_fn_0x2431c0(r7, @"clubLevel");
    goto label_0x243160;

label_0x24315c: ;
    if (-2 != -2) goto label_0x2431a4;
    r9 = hook_or_fn_0x242f7c(arg1);
    r10 = hook_or_fn_0x242f7c(arg2);
    r11 = [(id)r9 compare:r10 options:2];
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
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x243258;
    r3 = [(id)arg0 objCType];
    if (!r3) goto label_0x243258;
    if ((*r3) == 0x42) goto label_0x243208;
    if ((*r3) == 0x43) goto label_0x243208;
    if ((*r3) != 0x63) goto label_0x243210;

label_0x243208: ;
    if (!v0[0x1]) goto label_0x243258;
    r4 = [(id)arg0 doubleValue];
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
    r2 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r3 = [(id)r1 stringByTrimmingCharactersInSet:r2];
    r4 = [NSMutableArray new];
    r5 = [(id)arg0 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r5) goto label_0x2433ec;

label_0x2432f4: ;

label_0x2432f8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x243308;
    r6 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x243308: ;
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x2433cc;
    r9 = [(id)r3 length];
    if (!r9) goto label_0x2433c4;
    r10 = [@[@"name", @"handle", @"uid", @"secUID"] countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r10) goto label_0x2433cc;

label_0x243344: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x24335c;
    r11 = DY_SDK_CALL(objc_enumerationMutation, @[@"name", @"handle", @"uid", @"secUID"]);

label_0x24335c: ;
    r12 = [v8[0] objectForKeyedSubscript:v8[0]];
    r13 = hook_or_fn_0x243068(r12, v8[0]);
    r14 = [(id)r13 rangeOfString:r3 options:129];
    if (r14 != 9223372036854775807) goto label_0x2433c4;
    if ((0 + 1) < r10) goto label_0x243348;
    r15 = [@[@"name", @"handle", @"uid", @"secUID"] countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r15) goto label_0x243344;
    goto label_0x2433cc;

label_0x2433c4: ;
    r16 = [(id)r4 addObject:v8[0]];

label_0x2433cc: ;
    if ((0 + 1) < r5) goto label_0x2432f8;
    r17 = [(id)arg0 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r17) goto label_0x2432f4;
    r18 = [(id)r4 copy];
    if ((*stack_chk_guard) != r5) goto label_0x243418;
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
    r1 = [(id)arg0 objectForKeyedSubscript:@"clubState"];
    r2 = [(id)r1 isEqual:@"not_joined"];
    if (!(r2 & 1)) goto label_0x243468;
    goto label_0x2435d0;
    r3 = [(id)arg0 objectForKeyedSubscript:@"clubState"];
    r4 = [(id)r3 isEqual:@"joined"];
    if (!r4) goto label_0x2434fc;
    r5 = [(id)arg0 objectForKeyedSubscript:@"clubLevel"];
    r6 = hook_or_fn_0x2431c0(r5, v30, @"clubLevel", arg3);
    r7 = [(id)arg0 objectForKeyedSubscript:@"clubName"];
    r8 = hook_or_fn_0x243068(r7, v30, @"clubName", arg3);
    r9 = [(id)r8 length];
    if (!r9) goto label_0x243508;
    r10 = [(id)arg0 objectForKeyedSubscript:@"clubName"];
    goto label_0x243510;

label_0x2434fc: ;
    goto label_0x2435d0;

label_0x243508: ;
    r11 = [(id)arg0 objectForKeyedSubscript:@"light"];
    r12 = [(id)r11 isEqual:@"lit"];
    if (!(r12 & 1)) goto label_0x243550;
    goto label_0x243590;

label_0x243550: ;
    r13 = [(id)arg0 objectForKeyedSubscript:@"light"];
    r14 = [(id)r13 isEqual:@"unlit"];
    if (((@"灯牌状态待确认" >> 63) & 1)) goto label_0x2435b0;
    goto label_0x2435bc;

label_0x2435b0: ;

label_0x2435bc: ;
    r15 = [(id)v0 stringWithFormat:v2];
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
    r1 = [(id)arg0 objectForKeyedSubscript:@"memberState"];
    r2 = [(id)r1 isEqual:@"not_member"];
    if (!(r2 & 1)) goto label_0x243634;
    goto label_0x2436bc;

label_0x243634: ;
    r3 = [(id)arg0 objectForKeyedSubscript:@"memberState"];
    r4 = [(id)r3 isEqual:@"member"];
    if (!r4) goto label_0x2436a8;
    r5 = [(id)arg0 objectForKeyedSubscript:@"memberLevel"];
    r6 = hook_or_fn_0x2431c0(r5, @"memberLevel");
    if (((r6 >> 63) & 1)) goto label_0x2436b4;
    r7 = [NSString stringWithFormat:@"专属会员 Lv.%ld"];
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
    r1 = [(id)arg0 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r1) goto label_0x24383c;

label_0x24370c: ;

label_0x243710: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x243720;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x243720: ;
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r3);
    if (!(r4 & 1)) goto label_0x24381c;
    r5 = [@[@"id", @"uid", @"secUID", @"handle"] countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r5) goto label_0x24381c;

label_0x243754: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x24376c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@"id", @"uid", @"secUID", @"handle"]);
    r7 = [v8[0] objectForKeyedSubscript:(*v8)[0]];
    r8 = hook_or_fn_0x243068(r7, (*v8)[0]);
    r9 = [(id)arg1 objectForKeyedSubscript:(*v8)[0]];
    r10 = hook_or_fn_0x243068(r9, (*v8)[0]);
    r11 = [(id)r8 length];
    if (!r11) goto label_0x2437f4;
    r12 = [(id)r10 length];
    if (!r12) goto label_0x2437f4;
    r13 = [(*v8)[0] isEqual:@"handle"];
    if (!r13) goto label_0x2437ec;
    r14 = [(id)r8 caseInsensitiveCompare:r10];
    if (!r14) goto label_0x243844;
    goto label_0x2437f4;
    r15 = [(id)r8 isEqual:r10];
    if ((r15 & 1)) goto label_0x243844;
    if ((0 + 1) < r5) goto label_0x243758;
    r16 = [@[@"id", @"uid", @"secUID", @"handle"] countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r16) goto label_0x243754;

label_0x24381c: ;
    if ((0 + 1) < r1) goto label_0x243710;
    r17 = [(id)arg0 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r17) goto label_0x24370c;

label_0x24383c: ;
    goto label_0x243850;

label_0x243850: ;
    if ((*stack_chk_guard) != v8) goto label_0x243878;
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
    r1 = [NSMutableArray new];
    r2 = [(id)arg0 countByEnumeratingWithState:&local_0x10 objects:&local_0x70 count:16];
    if (!r2) goto label_0x2439b4;

label_0x2438bc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2438cc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x2438cc: ;
    r4 = [NSDictionary class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r4);
    if (!(r5 & 1)) goto label_0x24399c;
    r6 = [v8[0] objectForKeyedSubscript:@"id"];
    r7 = hook_or_fn_0x243068(r6, r4, @"id");
    r8 = [(id)r7 length];
    if (!r8) goto label_0x24399c;
    r9 = [v8[0] objectForKeyedSubscript:@"id"];
    r10 = [v8[0] objectForKeyedSubscript:@"enabled"];
    r11 = [(id)r10 boolValue];
    r12 = [NSNumber numberWithBool:r11];
    r13 = [NSDictionary dictionaryWithObjects:&local_0x60 forKeys:&local_0x50 count:2];
    r14 = [(id)r1 addObject:r13];
    if ((0 + 1) < r2) goto label_0x2438c0;
    r15 = [(id)arg0 countByEnumeratingWithState:&local_0x10 objects:&local_0x70 count:16];
    if (r15) goto label_0x2438bc;
    r16 = [(id)r1 copy];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2439dc;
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
    r1 = [(id)*(arg0 + 0x20) busy];
    if (!r1) goto label_0x2445b4;
    r2 = [(id)*(arg0 + 0x20) generation];
    if (r2 != arg0[0x28]) goto label_0x2445bc;
    r3 = [(id)*(arg0 + 0x20) account];
    r4 = [(id)*(arg0 + 0x20) accountGeneration];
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
    r1 = [(id)*(arg0 + 0x28) setStatus:arg1];
    r2 = [(id)*(arg0 + 0x28) publish:0];

label_0x244618: ;
    return arg1;
}

// [0x244624..0x244670]
DYVal hook_or_fn_0x244624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x244664;
    r1 = [(id)*(arg0 + 0x28) setResult:arg1];
    r2 = [(id)*(arg0 + 0x28) publish:1];

label_0x244664: ;
    return arg1;
}

// [0x244670..0x244794] // Refs: UIApplication
DYVal hook_or_fn_0x244670(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    if (!arg0[0x20]) goto label_0x244784;
    r1 = [(id)*(arg0 + 0x28) setBusy:0];
    if (!arg1) goto label_0x2446f0;
    r2 = [(id)*(arg0 + 0x28) setResult:arg1];
    r3 = [(id)arg1 person];
    if (r3) goto label_0x2446dc;
    r4 = [(id)*(arg0 + 0x28) person];
    r5 = [(id)*(arg0 + 0x28) setPerson:r4];
    if (r3) goto label_0x2446ec;

label_0x2446f0: ;
    r6 = [(id)arg1 libraryComplete];
    r7 = [(id)*(arg0 + 0x28) setComplete:r6];
    r8 = [(id)arg2 localizedDescription];
    if (r8) goto label_0x24473c;
    r9 = [(id)*(arg0 + 0x28) complete];
    r10 = [(id)*(arg0 + 0x28) setStatus:((r9 != 0) ? @"查询完成" : @"查询已暂停，可继续")];
    r11 = [(id)*(arg0 + 0x28) complete];
    if ((r11 & 1)) goto label_0x244778;
    r12 = UIApplication.sharedApplication;
    r13 = [(id)r12 applicationState];
    if (!r13) goto label_0x244778;
    r14 = [(id)*(arg0 + 0x28) setResumeWhenActive:1];
    r15 = [(id)*(arg0 + 0x28) publish:1];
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
    r2 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 14, 1, 1, arg3);
    r3 = [(id)r2 firstObject];
    r4 = [(id)r3 stringByAppendingPathComponent:@"DY778/FansQueries"];
    r5 = [(id)r4 stringByAppendingPathComponent:arg0];
    goto label_0x244814;

label_0x244810: ;
    return 0;

label_0x244814: ;
    return (DYVal)DYVal();
}

// [0x244824..0x2448a8] // Refs: NSFileManager, NSPropertyListSerialization
DYVal hook_or_fn_0x244824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSFileManager defaultManager];
    r2 = [(id)r1 createDirectoryAtPath:arg0[0x20] withIntermediateDirectories:1 attributes:0 error:0];
    r3 = [NSPropertyListSerialization dataWithPropertyList:arg0[0x28] format:200 options:0 error:0];
    if (!r3) goto label_0x24489c;
    r4 = [arg0[0x20] stringByAppendingPathComponent:arg0[0x30]];
    r5 = [(id)r3 writeToFile:r4 options:1 error:0];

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
    r1 = [super init];
    if (!r1) goto label_0x243a9c;
    r2 = [DY778FansService new];
    r3 = [(id)r1 setService:r2];
    r4 = [(id)r1 setStatus:@"等待查询"];
    r5 = NSNotificationCenter.defaultCenter;
    r6 = [(id)r5 addObserver:r1 selector:@selector(scopeChanged) name:@"DY778.AccountScopeChanged" object:0];
    r7 = [(id)r5 addObserver:r1 selector:@selector(scopeChanged) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    r8 = [(id)r5 addObserver:r1 selector:@selector(background) name:(*UIApplicationDidEnterBackgroundNotification) object:0];
    r9 = [(id)r5 addObserver:r1 selector:@selector(active) name:(*UIApplicationDidBecomeActiveNotification) object:0];
    return r1;

label_0x243a9c: ;
    return (id)DYVal();
}

// [0x243aac..0x243b14]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self service];
    r4 = [(id)r3 cancel];
    r5 = [super dealloc];
    return;
}

// [0x243b14..0x243e04]
- (id)record {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0, local_0x40, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [self identifier];
    r2 = [self account];
    r3 = [self person];
    r4 = [self entries];
    r5 = [self complete];
    r6 = [NSNumber numberWithBool:r5];
    r7 = [self status];
    r8 = [NSDictionary dictionaryWithObjects:(v29 - 0x98) forKeys:&local_0xc0 count:7];
    r9 = [(id)r8 mutableCopy];
    r10 = [self anchor];
    if (!r10) goto label_0x243cc4;
    r11 = [self anchor];
    r12 = [(id)r9 setObject:r11 forKeyedSubscript:@"anchor"];

label_0x243cc4: ;
    r13 = [self startedAt];
    if (!r13) goto label_0x243d00;
    r14 = [self startedAt];
    r15 = [(id)r9 setObject:r14 forKeyedSubscript:@"started"];

label_0x243d00: ;
    r16 = [self updatedAt];
    if (!r16) goto label_0x243d3c;
    r17 = [self updatedAt];
    r18 = [(id)r9 setObject:r17 forKeyedSubscript:@"updated"];

label_0x243d3c: ;
    r19 = [self result];
    if (!r19) goto label_0x243de4;
    r20 = [NSMutableDictionary new];
    r21 = [@[@"person", @"anchor", @"level", @"minimum", @"maximum", @"clubs", @"date", @"notice", @"source", @"libraryRows", @"libraryTotal", @"libraryCompleted", /* +2 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r21) goto label_0x243dd4;

label_0x243d78: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x243d88;
    r22 = DY_SDK_CALL(objc_enumerationMutation, @[@"person", @"anchor", @"level", @"minimum", @"maximum", @"clubs", @"date", @"notice", @"source", @"libraryRows", @"libraryTotal", @"libraryCompleted", /* +2 more */]);
    r23 = [self result];
    r24 = [(id)r23 valueForKey:(*v8)[0]];
    if (!r24) goto label_0x243dbc;
    r25 = [(id)r20 setObject:r24 forKeyedSubscript:(*v8)[0]];
    if ((0 + 1) < r21) goto label_0x243d7c;
    r26 = [@[@"person", @"anchor", @"level", @"minimum", @"maximum", @"clubs", @"date", @"notice", @"source", @"libraryRows", @"libraryTotal", @"libraryCompleted", /* +2 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r26) goto label_0x243d78;

label_0x243dd4: ;
    r27 = [(id)r9 setObject:r20 forKeyedSubscript:@"result"];
    r28 = [(id)r9 copy];
    if ((*stack_chk_guard) != v8) goto label_0x243e00;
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
    r1 = [self startedAt];
    if (!r1) goto label_0x243f34;
    r2 = [NSDate date];
    r3 = [self setUpdatedAt:r2];
    r4 = [self record];
    r5 = [self account];
    r6 = hook_or_fn_0x244794(r5, v30, r2);
    r7 = [self identifier];
    r8 = [(id)r7 stringByAppendingPathExtension:@"plist"];
    if (!r6) goto label_0x243f28;
    r9 = [(id)r8 lastPathComponent];
    r10 = [(id)r9 isEqual:r8];
    if (!r10) goto label_0x243f28;
    r11 = DY_SDK_CALL(dispatch_async, g_data_0x88e4f8, &local_0x8, r8);

label_0x243f34: ;
    r12 = NSNotificationCenter.defaultCenter;
    r13 = [(id)r12 postNotificationName:@"DY778FansQuerySessionChanged" object:self];
    return;

label_0x243f28: ;
    return;
}

// [0x243f64..0x243fc8]
- (void)pause {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self busy];
    if (!r1) goto label_0x243fc0;
    r2 = [self setResumeWhenActive:0];
    r3 = [self generation];
    r4 = [self setGeneration:(r3 + 1)];
    r5 = [self service];
    r6 = [(id)r5 cancel];
    r7 = [self setBusy:0];
    r8 = [self setStatus:@"查询已暂停，点击继续从未完成的主播开始"];
    [self publish:1];
    return;

label_0x243fc0: ;
    return;
}

// [0x243fc8..0x244084]
- (void)scopeChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [self busy];
    if (!r1) goto label_0x244030;
    r2 = [self account];
    r3 = [self accountGeneration];
    r4 = hook_or_fn_0x211eb8(r2, r3);
    if (!(r4 & 1)) goto label_0x244014;
    r5 = hook_or_fn_0x190cc4(@"fans.enabled", r3);
    if (!(r5 & 1)) goto label_0x244018;
    goto label_0x244030;
    r6 = [self pause];
    r7 = [self setStatus:@"账号或设置已变化，进度已保存"];
    r8 = [self publish:1];
    r9 = hook_or_fn_0x190cc4(@"fans.enabled", r3, 1);
    if (!r9) goto label_0x244070;
    r10 = [self account];
    r11 = hook_or_fn_0x21179c(r10, r3, 1);
    r12 = [(id)r10 isEqual:r11];
    if (!(r12 & 1)) goto label_0x244070;
    return;
    [self setResumeWhenActive:0];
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
    r1 = [self busy];
    if (!(r1 & 1)) goto label_0x2440a0;
    goto label_0x2440ac;

label_0x2440a0: ;
    r2 = [self resumeWhenActive];
    r3 = [self pause];
    [self setResumeWhenActive:r2];
    return;

label_0x2440ac: ;
    return;
}

// [0x2440c0..0x244128]
- (void)active {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self resumeWhenActive];
    if (!r1) goto label_0x244120;
    r2 = [self setResumeWhenActive:0];
    r3 = [self account];
    r4 = [self accountGeneration];
    r5 = hook_or_fn_0x211eb8(r3, r4, 0);
    if (!r5) goto label_0x244120;
    [self resume];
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
    r1 = [self busy];
    if ((r1 & 1)) goto label_0x2443c4;
    r2 = [self complete];
    if ((r2 & 1)) goto label_0x2443c4;
    r3 = hook_or_fn_0x190cc4(@"fans.enabled", v30);
    if (!r3) goto label_0x2443c4;
    r4 = [self account];
    r5 = hook_or_fn_0x21179c(r4, v30);
    r6 = [(id)r4 isEqual:r5];
    if (!r6) goto label_0x2443cc;
    r7 = UIApplication.sharedApplication;
    r8 = [(id)r7 applicationState];
    if (r8) goto label_0x2443c4;
    r9 = hook_or_fn_0x211e74(r4, v30, r5);
    r10 = [self setAccountGeneration:r9];
    r11 = [self generation];
    r12 = [self setGeneration:(r11 + 1)];
    r13 = [self setBusy:1];
    r14 = [self startedAt];
    r15 = [self setStatus:((r14 == 0) ? @"正在查询主播库…" : @"正在继续上次查询…")];
    r16 = [self startedAt];
    if (r16) goto label_0x244230;
    r17 = [NSDate date];
    r18 = [self setStartedAt:r17];

label_0x244230: ;
    *(v29 - 0x68) = /* weak */ self;
    r19 = [self service];
    r20 = [(id)r19 setProgress:&local_0x68];
    r21 = [self service];
    r22 = [(id)r21 setPartialResult:&local_0x38];
    r23 = [self publish:1];
    r24 = [self service];
    r25 = [self person];
    r26 = [self entries];
    r27 = [self result];
    r28 = [(id)r24 resumeLibraryForTarget:r25 entries:r26 result:r27 completion:&local_0x8];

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

// [0x2444f0..0x24452c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x2448a8..0x2448fc]
+ (void)initialize {
    DYVal r1, r2, r3;
    r1 = [DY778FansQuerySession class];
    if (self == r1) goto label_0x2448d4;
    return;
    r2 = [NSMutableDictionary new];
    g_data_0x88e4f0 = r2;
    r3 = DY_SDK_CALL(dispatch_queue_create, "com.dy778.fans.history", 0);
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
    r2 = [(id)g_data_0x88e4f0 allValues];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x20 objects:&local_0x70 count:16];
    if (!r3) goto label_0x244a04;

label_0x244968: ;
    if ((*v8) == g_data_0x88e000) goto label_0x244978;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x244978: ;
    r5 = [v8[0] busy];
    if (!r5) goto label_0x2449ec;
    r6 = [v8[0] account];
    r7 = [(id)r6 isEqual:r1];
    if (!(r7 & 1)) goto label_0x2449e8;
    r8 = [v8[0] person];
    r9 = [v8[0] anchor];
    r10 = hook_or_fn_0x245480(r9, r8, r9);
    if ((r10 & 1)) goto label_0x244af0;
    goto label_0x2449ec;
    if ((0 + 1) < r3) goto label_0x24496c;
    r11 = [(id)r2 countByEnumeratingWithState:&local_0x20 objects:&local_0x70 count:16];
    if (r11) goto label_0x244968;
    r12 = [self new];
    r13 = [NSUUID UUID];
    r14 = [(id)r13 UUIDString];
    r15 = [(id)r12 setIdentifier:r14];
    r16 = hook_or_fn_0x21179c(r13, r14, &local_0x70);
    r17 = [(id)r12 setAccount:r16];
    r18 = [(id)r12 setPerson:newSessionForPerson];
    r19 = [(id)r12 setAnchor:anchor];
    r20 = hook_or_fn_0x211e74(r19, anchor, &local_0x70);
    r21 = [(id)r12 setAccountGeneration:r20];
    if (!anchor) goto label_0x244afc;
    r22 = anchor.mutableCopy;
    r23 = [(id)r22 setObject:kCFBooleanTrue forKeyedSubscript:@"enabled"];
    r24 = [NSArray arrayWithObjects:&local_0x68 count:1];
    r25 = hook_or_fn_0x236a18(r24, 0, &local_0x68, 1);
    r26 = [(id)r12 setEntries:((r25 == 0) ? NSArray0__struct : r25)];
    goto label_0x244b24;
    goto label_0x244b4c;

label_0x244afc: ;
    r27 = [(id)r12 account];
    r28 = hook_or_fn_0x237c00(r27);
    r29 = [(id)r12 setEntries:r28];

label_0x244b24: ;
    r30 = [(id)r12 identifier];
    r31 = [(id)g_data_0x88e4f0 setObject:r12 forKeyedSubscript:r30];
    if ((*stack_chk_guard) != v8) goto label_0x244b7c;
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
    r3 = DY_SDK_CALL(dispatch_sync, g_data_0x88e4f8, __global_block_0x24554c, historyForPerson);
    r4 = [NSMutableDictionary new];
    r5 = [NSFileManager defaultManager];
    r6 = [(id)r5 contentsOfDirectoryAtPath:r2 error:0];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x244dac;

label_0x244c38: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x244c48;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x244c48: ;
    r9 = [v8[0] pathExtension];
    r10 = [(id)r9 isEqual:@"plist"];
    if (!r10) goto label_0x244d94;
    r11 = [(id)r2 stringByAppendingPathComponent:v8[0]];
    r12 = [NSDictionary dictionaryWithContentsOfFile:r11];
    r13 = [(id)r12 objectForKeyedSubscript:@"account"];
    r14 = [(id)r13 isEqual:r1];
    if (!r14) goto label_0x244d88;
    r15 = [(id)r12 objectForKeyedSubscript:@"person"];
    r16 = hook_or_fn_0x23ea8c(historyForPerson, r15, @"person");
    if (!r16) goto label_0x244d84;
    r17 = [(id)r12 objectForKeyedSubscript:@"id"];
    r18 = [NSString class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18, @"id");
    if (!(r19 & 1)) goto label_0x244d80;
    r20 = [(id)r12 objectForKeyedSubscript:@"started"];
    r21 = [NSDate class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, @"started");
    if (!(r22 & 1)) goto label_0x244d8c;
    r23 = [(id)r12 objectForKeyedSubscript:@"id"];
    r24 = [(id)r4 setObject:r12 forKeyedSubscript:r23];
    goto label_0x244d88;
    if ((0 + 1) < r7) goto label_0x244c3c;
    r25 = [(id)r6 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r25) goto label_0x244c38;
    r26 = [(id)g_data_0x88e4f0 allValues];
    r27 = [(id)r26 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r27) goto label_0x244e98;

label_0x244ddc: ;

label_0x244de0: ;
    if ((*v8) == g_data_0x88e000) goto label_0x244df0;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r26);

label_0x244df0: ;
    r29 = [v8[0] account];
    r30 = [(id)r29 isEqual:r1];
    if (!r30) goto label_0x244e7c;
    r31 = [v8[0] startedAt];
    if (!r31) goto label_0x244e7c;
    r32 = [v8[0] person];
    r33 = hook_or_fn_0x23ea8c(historyForPerson, r32, r1);
    if (!r33) goto label_0x244e80;
    r34 = [v8[0] record];
    r35 = [v8[0] identifier];
    r36 = [(id)r4 setObject:r34 forKeyedSubscript:r35];
    if ((0 + 1) < r27) goto label_0x244de0;
    r37 = [(id)r26 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r37) goto label_0x244ddc;
    r38 = [(id)r4 allValues];
    r39 = [(id)r38 sortedArrayUsingComparator:__global_block_0x2454ec];
    goto label_0x244edc;
    if ((*stack_chk_guard) != v8) goto label_0x244f00;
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
    r1 = [record objectForKeyedSubscript:@"account"];
    r2 = hook_or_fn_0x21179c(r1, v30, @"account");
    r3 = [(id)r1 isEqual:r2];
    if (!r3) goto label_0x244fb4;
    r4 = [record objectForKeyedSubscript:@"id"];
    r5 = [NSString class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, @"id");
    if (!(r6 & 1)) goto label_0x244fbc;
    r7 = [record objectForKeyedSubscript:@"id"];
    r8 = [(id)g_data_0x88e4f0 objectForKeyedSubscript:r7];
    if (!r8) goto label_0x244fc4;

label_0x244fac: ;
    goto label_0x2450e0;

label_0x244fbc: ;
    goto label_0x2450e4;
    r9 = [record objectForKeyedSubscript:@"person"];
    r10 = [NSDictionary class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, @"person");
    if (!(r11 & 1)) goto label_0x2450d8;
    r12 = [record objectForKeyedSubscript:@"entries"];
    r13 = [NSArray class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, @"entries");
    if (!(r14 & 1)) goto label_0x2450dc;
    r15 = [0 new];
    r16 = [record objectForKeyedSubscript:@"id"];
    r17 = [(id)r15 setIdentifier:r16];
    r18 = [record objectForKeyedSubscript:@"account"];
    r19 = [(id)r15 setAccount:r18];
    r20 = [record objectForKeyedSubscript:@"person"];
    r21 = [(id)r15 setPerson:r20];
    r22 = [record objectForKeyedSubscript:@"anchor"];
    r23 = [NSDictionary class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23, @"anchor");
    if (!(r24 & 1)) goto label_0x2450fc;
    r25 = [record objectForKeyedSubscript:@"anchor"];
    goto label_0x245100;
    if ((*stack_chk_guard) != v8) goto label_0x245368;
    return 0;

label_0x2450fc: ;
    r26 = [0 setAnchor:0];
    if (!(r24 & 1)) goto label_0x245110;
    r27 = [record objectForKeyedSubscript:@"entries"];
    r28 = hook_or_fn_0x236a18(r27, 0, @"entries");
    r29 = [0 setEntries:r28];
    r30 = [0 entries];
    if (!r30) goto label_0x2450e0;
    r31 = [record objectForKeyedSubscript:@"started"];
    r32 = [0 setStartedAt:r31];
    r33 = [record objectForKeyedSubscript:@"updated"];
    r34 = [0 setUpdatedAt:r33];
    r35 = [record objectForKeyedSubscript:@"complete"];
    r36 = [(id)r35 boolValue];
    r37 = [0 setComplete:r36];
    r38 = [0 complete];
    r39 = [0 setStatus:((r38 != 0) ? @"已保存的查询结果" : @"查询已暂停，可继续上次进度")];
    r40 = [record objectForKeyedSubscript:@"result"];
    r41 = [NSDictionary class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, r40, r41, @"result");
    if (!(r42 & 1)) goto label_0x24532c;
    r43 = [(id)r40 objectForKeyedSubscript:@"person"];
    r44 = [NSDictionary class];
    r45 = DY_SDK_CALL(objc_opt_isKindOfClass, r43, r44, @"person");
    if (!(r45 & 1)) goto label_0x245328;
    r46 = [(id)r40 objectForKeyedSubscript:@"libraryRows"];
    r47 = [NSArray class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, r46, r47, @"libraryRows");
    if (!(r48 & 1)) goto label_0x24532c;
    r49 = [DY778FansResult new];
    r50 = [0 setResult:r49];
    r51 = [@[@"person", @"anchor", @"level", @"minimum", @"maximum", @"clubs", @"date", @"notice", @"source", @"libraryRows", @"libraryTotal", @"libraryCompleted", /* +2 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r51) goto label_0x24532c;

label_0x2452ac: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x2452bc;
    r52 = DY_SDK_CALL(objc_enumerationMutation, @[@"person", @"anchor", @"level", @"minimum", @"maximum", @"clubs", @"date", @"notice", @"source", @"libraryRows", @"libraryTotal", @"libraryCompleted", /* +2 more */]);
    r53 = [(id)r40 objectForKeyedSubscript:(*v8)[0]];
    if (!r53) goto label_0x245310;
    r54 = [0 result];
    r55 = [(id)r40 objectForKeyedSubscript:(*v8)[0]];
    r56 = [(id)r54 setValue:r55 forKey:(*v8)[0]];
    if ((0 + 1) < r51) goto label_0x2452b0;
    r57 = [@[@"person", @"anchor", @"level", @"minimum", @"maximum", @"clubs", @"date", @"notice", @"source", @"libraryRows", @"libraryTotal", @"libraryCompleted", /* +2 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r57) goto label_0x2452ac;
    goto label_0x24532c;

label_0x24532c: ;
    r58 = hook_or_fn_0x211e74();
    r59 = [0 setAccountGeneration:r58];
    r60 = [0 identifier];
    r61 = [(id)g_data_0x88e4f0 setObject:0 forKeyedSubscript:r60];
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
    r1 = [self historyForPerson:sessionForPerson];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r2) goto label_0x245440;

label_0x2453bc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2453cc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x2453cc: ;
    r4 = [v8[0] objectForKeyedSubscript:@"person"];
    r5 = [v8[0] objectForKeyedSubscript:@"anchor"];
    r6 = hook_or_fn_0x245480(sessionForPerson, anchor, r4, r5);
    if (!r6) goto label_0x24542c;
    r7 = [self sessionWithRecord:v8[0]];
    if (r7) goto label_0x245458;
    if ((0 + 1) < r2) goto label_0x2453c0;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r8) goto label_0x2453bc;
    r9 = [self newSessionForPerson:sessionForPerson anchor:anchor];
    goto label_0x245460;

label_0x245458: ;
    if ((*stack_chk_guard) != v8) goto label_0x24547c;
    return v0;

label_0x24547c: ;

label_0x2453c0: ;
label_0x24542c: ;
label_0x245440: ;
label_0x245460: ;
    return (id)DYVal();
}

@end
