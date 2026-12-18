// ============================================================================
//  DY778FansLevelBinding.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansLevelBinding : NSObject
//  Layout    : Binary Class @ 0x8841c0 | Instance Size: 88 bytes
//  Members   : 13 ivars, 13 properties, 28 methods, 18 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: AWEProfileHeaderMyProfileViewController, AWEProfileHeaderSocialStatisticCollectionViewCellV2, AWEProfileNavigationBaseComponent, AWEProfileNavigationContainerView, AWEProfileNavigationPlatformV2BaseComponent, AWEProfileNavigationPlatformV2ContainerView, AWEProfileNavigationPlatformV2DualContainerView, AWEProfileSocialStatisticViewV2 (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x23156c..0x231678] // Refs: NSMethodSignature
DYVal hook_or_fn_0x23156c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0;
    DYVal v0, v30;
    if (!arg0) goto label_0x231674;
    if (((*DYVal(arg1)) & 1)) goto label_0x23165c;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, @selector(hitTest:withEvent:), v30, arg3);
    if (!r1) goto label_0x23165c;
    r2 = DYCallSDK(method_getTypeEncoding, r1, @selector(hitTest:withEvent:), v30, arg3);
    r3 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r2);
    r4 = DYMsg(r3, @selector(numberOfArguments));
    if (r4 != 4) goto label_0x231658;
    r5 = DYMsg(r3, @selector(methodReturnType));
    if ((*DYVal(r5)) != 64) goto label_0x231658;
    r6 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), 2);
    r7 = DYCallSDK(strcmp, r6, "{CGPoint=dd}", 2, arg3);
    if (r7) goto label_0x231658;
    r8 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), 3);
    if ((*DYVal(r8)) != 64) goto label_0x231658;
    r9 = DYCallSDK(method_getImplementation, r1, "{CGPoint=dd}", 3, arg3);
    r10 = DYCallSDK(imp_implementationWithBlock, &local_0x0, "{CGPoint=dd}", 3, arg3);
    r11 = DYCallSDK(method_getTypeEncoding, r1, "{CGPoint=dd}", 3, arg3);
    DYCallSDK(class_replaceMethod, arg0, @selector(hitTest:withEvent:), r10, r11);
    *arg1 = 1;

label_0x23165c: ;

label_0x231674: ;
    return v0;

label_0x231658: ;
    return (DYVal)DYVal();
}

// [0x231678..0x231750]
DYVal hook_or_fn_0x231678(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30, v8;
    double d0 = 0.0;
    r1 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be44, arg2, v30);
    r2 = hook_or_fn_0x246dcc(r1, 0x88be44, arg2, v30);
    if (!r2) goto label_0x23171c;
    r3 = DYMsg(arg1, @selector(isUserInteractionEnabled));
    if (!r3) goto label_0x23171c;
    r4 = DYMsg(arg1, @selector(isHidden));
    if ((r4 & 1)) goto label_0x23171c;
    r5 = DYMsg(arg1, @selector(alpha));
    if (d0 == 0.05) goto label_0x23171c;
    r6 = DYMsg(r1, @selector(isHidden));
    if ((r6 & 1)) goto label_0x23171c;
    r7 = DYMsg(r1, @selector(alpha));
    if (d0 <= 0.05) goto label_0x23171c;
    r8 = DYMsg(r1, @selector(convertPoint:fromView:), arg1, v30);
    r9 = DYMsg(r1, @selector(pointInside:withEvent:), arg2, v30);
    if (!r9) goto label_0x23171c;
    goto label_0x231738;

label_0x23171c: ;
    r10 = (v8)(arg1, arg2);
    return r10;

label_0x231738: ;
    return (DYVal)DYVal();
}

// [0x231750..0x2317e8] // Refs: NSMethodSignature
DYVal hook_or_fn_0x231750(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x2317d0;
    r1 = DYCallSDK(method_getTypeEncoding, arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r1);
    r3 = DYMsg(r2, @selector(methodReturnType));
    if ((*DYVal(r3)) != 0x76) goto label_0x2317c4;
    r4 = DYMsg(r2, @selector(numberOfArguments));
    r5 = DYCallSDK(strlen, arg1, arg1, r1, arg3);
    if (r4 != (r5 + 2)) goto label_0x2317c4;

label_0x2317ac: ;
    if (!arg1[0]) goto label_0x2317e0;
    r6 = DYMsg(r2, @selector(getArgumentTypeAtIndex:), (0 + 2));
    if ((*DYVal(r6)) == arg1[0]) goto label_0x2317ac;

label_0x2317c4: ;
    goto label_0x2317d4;

label_0x2317d0: ;

label_0x2317d4: ;
    return 0;

label_0x2317e0: ;
    goto label_0x2317c8;

label_0x2317c8: ;
    return (DYVal)DYVal();
}

// [0x2317e8..0x23184c]
DYVal hook_or_fn_0x2317e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v8;
    return (v8)(arg1, arg1, arg2, arg3);
    if (arg0[0x30] != 3) goto label_0x231838;
    r1 = DYMsg(g_data_0x88e420, @selector(removeObject:), arg1);
    r2 = DYCallSDK(objc_getAssociatedObject, arg1, 0x88be44, arg1, arg3);
    r3 = DYMsg(r2, @selector(setHidden:), 1);
    goto label_0x231840;

label_0x231838: ;
    r4 = hook_or_fn_0x230a24(arg1);

label_0x231840: ;
    return arg1;
}

// [0x23184c..0x23188c]
DYVal hook_or_fn_0x23184c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v21, v22;
    r1 = (v22)(arg1, v21, arg2, arg3);
    r2 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88be43, 0, 1);
    r3 = hook_or_fn_0x230a24(arg1, 0x88be43, 0, 1);
    return arg1;
}

// [0x23188c..0x231d10] // Refs: AWEProfileHeaderMyProfileViewController, AWEProfileHeaderSocialStatisticCollectionViewCellV2, AWEProfileNavigationBaseComponent, AWEProfileNavigationContainerView
DYVal hook_or_fn_0x23188c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x100, local_0x130, local_0x160, local_0x40, local_0x60, local_0x8, local_0xa0, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v8;
    r1 = hook_or_fn_0x2313a4(DYCallSDK(NSClassFromString, @"AWEProfileNavigationBaseComponent"), 0, 0x88bfe0, arg3);
    r2 = hook_or_fn_0x2313a4(DYCallSDK(NSClassFromString, @"AWEProfileNavigationPlatformV2BaseComponent"), 1, 0x88bfe5, arg3);
    r3 = hook_or_fn_0x23156c(DYCallSDK(NSClassFromString, @"AWEProfileNavigationContainerView"), 0x88bf99, 0x88bfe5, arg3);
    r4 = hook_or_fn_0x23156c(DYCallSDK(NSClassFromString, @"AWEProfileNavigationPlatformV2DualContainerView"), 0x88bf9a, 0x88bfe5, arg3);
    r5 = hook_or_fn_0x23156c(DYCallSDK(NSClassFromString, @"AWEProfileNavigationPlatformV2ContainerView"), 0x88bf9b, 0x88bfe5, arg3);
    r6 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEProfileHeaderMyProfileViewController"), @selector(viewDidAppear:), 0x88bfe5, arg3);
    if ((g_data_0x88be47 & 1)) goto label_0x2319a4;
    r7 = hook_or_fn_0x231750(r6, "B", 0x88bfe5, arg3);
    if (!r7) goto label_0x2319a4;
    r8 = DYCallSDK(method_getImplementation, r6, "B", 0x88bfe5, arg3);
    r9 = DYCallSDK(imp_implementationWithBlock, &local_0x160, "B", 0x88bfe5, arg3);
    r10 = DYCallSDK(method_getTypeEncoding, r6, "B", 0x88bfe5, arg3);
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"AWEProfileHeaderMyProfileViewController"), @selector(viewDidAppear:), r9, r10);
    g_data_0x88be47 = 1;

label_0x2319a4: ;
    r11 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEProfileHeaderMyProfileViewController"), @selector(viewDidLayoutSubviews));
    if ((g_data_0x88be48 & 1)) goto label_0x231a0c;
    r12 = hook_or_fn_0x231750(r11, "");
    if (!r12) goto label_0x231a0c;
    r13 = DYCallSDK(method_getImplementation, r11, "");
    r14 = DYCallSDK(imp_implementationWithBlock, &local_0x130, "");
    r15 = DYCallSDK(method_getTypeEncoding, r11, "");
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"AWEProfileHeaderMyProfileViewController"), @selector(viewDidLayoutSubviews), r14, r15);
    g_data_0x88be48 = 1;

label_0x231a0c: ;
    r16 = DYCallSDK(NSSelectorFromString, @"setContext:");
    r17 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEProfileHeaderMyProfileViewController"), r16);
    if ((g_data_0x88be49 & 1)) goto label_0x231a7c;
    r18 = hook_or_fn_0x231750(r17, "@");
    if (!r18) goto label_0x231a7c;
    r19 = DYCallSDK(method_getImplementation, r17, "@");
    r20 = DYCallSDK(imp_implementationWithBlock, &local_0x100, "@");
    r21 = DYCallSDK(method_getTypeEncoding, r17, "@");
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"AWEProfileHeaderMyProfileViewController"), r16, r20, r21);
    g_data_0x88be49 = 1;

label_0x231a7c: ;
    r22 = DYCallSDK(NSSelectorFromString, @"configWithContext:user:useCache:");
    r23 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEProfileHeaderMyProfileViewController"), r22);
    if ((g_data_0x88be4a & 1)) goto label_0x231af0;
    r24 = hook_or_fn_0x231750(r23, "@@B");
    if (!r24) goto label_0x231af0;
    r25 = DYCallSDK(method_getImplementation, r23, "@@B");
    r26 = DYCallSDK(imp_implementationWithBlock, &local_0xd0, "@@B");
    r27 = DYCallSDK(method_getTypeEncoding, r23, "@@B");
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"AWEProfileHeaderMyProfileViewController"), r22, r26, r27);
    g_data_0x88be4a = 1;

label_0x231af0: ;
    r28 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEProfileHeaderSocialStatisticCollectionViewCellV2"), @selector(layoutSubviews));
    if (!DYCallSDK(NSClassFromString, @"AWEProfileHeaderSocialStatisticCollectionViewCellV2")) goto label_0x231c5c;
    r29 = hook_or_fn_0x231750(r28, "");
    if (!r29) goto label_0x231c5c;
    if ((g_data_0x88be4b & 1)) goto label_0x231c5c;
    r30 = DYCallSDK(method_getImplementation, r28, "");
    r31 = DYCallSDK(imp_implementationWithBlock, &local_0xa0, "");
    r32 = DYCallSDK(method_getTypeEncoding, r28, "");
    DYCallSDK(class_replaceMethod, DYCallSDK(NSClassFromString, @"AWEProfileHeaderSocialStatisticCollectionViewCellV2"), @selector(layoutSubviews), r31, r32);
    r33 = DYMsg(@[@"prepareForReuse", @"didMoveToWindow"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (!r33) goto label_0x231c50;

label_0x231ba4: ;
    if ((*DYVal(v8)) == g_data_0x231e34) goto label_0x231bb4;
    r34 = DYCallSDK(objc_enumerationMutation, @[@"prepareForReuse", @"didMoveToWindow"]);

label_0x231bb4: ;
    r35 = DYCallSDK(NSSelectorFromString, v8[0]);
    r36 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEProfileHeaderSocialStatisticCollectionViewCellV2"), r35);
    r37 = hook_or_fn_0x231750(r36, "");
    if (!r37) goto label_0x231c38;
    r38 = DYMsg(v8[0], @selector(isEqual:), @"prepareForReuse");
    r39 = DYCallSDK(imp_implementationWithBlock, &local_0x8, "", @"prepareForReuse");
    r40 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"AWEProfileHeaderSocialStatisticCollectionViewCellV2"), r35, r39, 0x743fc8);
    if ((r40 & 1)) goto label_0x231c34;
    r41 = DYCallSDK(imp_removeBlock, r39, r35, r39, 0x743fc8);
    r42 = __Block_object_dispose(&local_0x40, 8, r39, 0x743fc8);
    if ((0 + 1) < r33) goto label_0x231ba8;
    r43 = DYMsg(@[@"prepareForReuse", @"didMoveToWindow"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xf0), 16);
    if (r43) goto label_0x231ba4;

label_0x231c50: ;
    g_data_0x88be4b = 1;

label_0x231c5c: ;
    if (g_data_0x88e440 != -1) goto label_0x231cc8;

label_0x231c6c: ;
    if (!DYCallSDK(NSClassFromString, @"AWEProfileSocialStatisticViewV2")) goto label_0x231ca4;
    if (g_data_0x88e450) goto label_0x231ca4;
    r44 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"AWEProfileSocialStatisticViewV2"), @selector(layoutSubviews), &hook_or_fn_0x234c74, 0x88e450);

label_0x231ca4: ;
    if (g_data_0x88e428 != -1) goto label_0x231ce0;
    if (stack_chk_guard != g_data_0x88e428) goto label_0x231cf8;
    return v0;

label_0x231cc8: ;
    r45 = DYCallSDK(dispatch_once, 0x88e440, __global_block_0x234da4);
    goto label_0x231c6c;

label_0x231ce0: ;
    r46 = DYCallSDK(dispatch_once, 0x88e428, __global_block_0x231f38);
    goto label_0x231cb4;

label_0x231cf8: ;
    goto label_0x231d00;
    r47 = __Block_object_dispose(&local_0x40, 8);
    goto label_0x231d0c;
    r48 = __Unwind_Resume(r47, 8);

label_0x231ba8: ;
label_0x231c34: ;
label_0x231c38: ;
label_0x231cb4: ;
label_0x231d00: ;
label_0x231d0c: ;
    return (DYVal)DYVal();
}

// [0x231d10..0x231d50]
DYVal hook_or_fn_0x231d10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v21, v22;
    r1 = (v22)(arg1, v21, arg2, arg3);
    r2 = hook_or_fn_0x2311d8(arg1, v21, arg2, arg3);
    return arg1;
}

// [0x231d50..0x231d80]
DYVal hook_or_fn_0x231d50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v20, v21;
    r1 = (v21)(arg1, v20, arg2, arg3);
    r2 = hook_or_fn_0x2311d8(arg1, v20, arg2, arg3);
    return arg1;
}

// [0x231d80..0x231dc4]
DYVal hook_or_fn_0x231d80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    r1 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88be43, 0, 1);
    r2 = (v8)(arg1, 0x88be43, arg2, 1);
    r3 = hook_or_fn_0x2311d8(arg1, 0x88be43, arg2, 1);
    return arg1;
}

// [0x231dc4..0x231e34]
DYVal hook_or_fn_0x231dc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v23, v24;
    r1 = (v24)(arg1, v23, arg2, arg3);
    r2 = hook_or_fn_0x23e2a8(arg3, v23, arg2, arg3);
    r3 = DYCallSDK(objc_setAssociatedObject, arg1, 0x88be43, r2, 1);
    r4 = hook_or_fn_0x2311d8(arg1, 0x88be43, r2, 1);
    return r2;
}

// [0x231e34..0x231e94]
DYVal hook_or_fn_0x231e34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v8;
    return (v8)(arg1, arg1, arg2, arg3);
    r1 = hook_or_fn_0x2321dc(arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x23060c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x231e80;
    r3 = hook_or_fn_0x234034(arg1, r2, arg2, arg3);
    return arg1;

label_0x231e80: ;
    return (DYVal)DYVal();
}

// [0x231e94..0x231f38]
DYVal hook_or_fn_0x231e94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v8;
    if ((arg0[0x30] & 1)) goto label_0x231ec8;
    r1 = DYMsg(arg1, @selector(window));
    if (r1) goto label_0x231ed0;

label_0x231ec8: ;
    r2 = hook_or_fn_0x233f38(arg1);
    r3 = (v8[0x8][0x18])(arg1);
    if ((arg0[0x30] & 1)) goto label_0x231f2c;
    r4 = DYMsg(arg1, @selector(window));
    if (!r4) goto label_0x231f2c;
    r5 = hook_or_fn_0x2321dc(arg1);
    r6 = hook_or_fn_0x23060c(r5);
    if (!r6) goto label_0x231f28;
    r7 = hook_or_fn_0x234034(arg1, r6);

label_0x231f2c: ;
    return arg1;

label_0x231ed0: ;
label_0x231f28: ;
    return (DYVal)DYVal();
}

// [0x231f38..0x232098] // GlobalBlock struct @ 0x743e20 | Keys: DYInsSparkPreferencesChangedNotification | Refs: NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x231f38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_source_create, dispatch_source_type_data_or, 0, 0, dispatch_main_q);
    r2 = DYCallSDK(dispatch_source_set_event_handler, r1, __global_block_0x2321c8, 0, dispatch_main_q);
    r3 = DYCallSDK(dispatch_resume, r1, __global_block_0x2321c8, 0, dispatch_main_q);
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(r4, @selector(addObserverForName:object:queue:usingBlock:), DYVal(NSBundleDidLoadNotification), 0, 0, &local_0x8);
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r8 = DYMsg(r6, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationDidBecomeActiveNotification), 0, r7, __global_block_0x2321c4);
    r9 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r10 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r11 = DYMsg(r9, @selector(addObserverForName:object:queue:usingBlock:), @"DYInsSparkPreferencesChangedNotification", 0, r10, __global_block_0x232148);
    return r1;
}

// [0x232098..0x232148]
DYVal hook_or_fn_0x232098(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), DYVal(NSLoadedClasses));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x232130;

label_0x2320f0: ;
    if ((*DYVal(v8)) == DYVal(NSLoadedClasses)) goto label_0x232100;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), @"AWEProfile");
    if (r5) goto label_0x232124;
    if ((0 + 1) < r3) goto label_0x2320f4;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x2320f0;
    goto label_0x232130;

label_0x232124: ;
    r7 = DYCallSDK(dispatch_source_merge_data, arg0[0x20], 1);
    if (stack_chk_guard != v8) goto label_0x232144;
    return r2;

label_0x232144: ;

label_0x2320f4: ;
label_0x232100: ;
label_0x232130: ;
    return (DYVal)DYVal();
}

// [0x232148..0x2321c4] // GlobalBlock struct @ 0x743eb0
DYVal __global_block_invoke_0x232148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88e420, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x2321ac;

label_0x232180: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x232190;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x230a24((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x232184;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x232180;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2321c0;
    return r1;

label_0x2321c0: ;

label_0x232184: ;
label_0x232190: ;
label_0x2321ac: ;
    return (DYVal)DYVal();
}

// [0x2321c4..0x2321c8] // GlobalBlock struct @ 0x743e90
DYVal __global_block_invoke_0x2321c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2309a8(arg0, arg1, arg2, arg3);
}

// [0x2321c8..0x2321dc] // GlobalBlock struct @ 0x743e40
DYVal __global_block_invoke_0x2321c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x23188c(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x2309a8(r1, arg1, arg2, arg3);
}

// [0x2321dc..0x23226c] // Refs: UIViewController
DYVal hook_or_fn_0x2321dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x232254;

label_0x232208: ;
    if (!32) goto label_0x232254;
    r1 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1);
    if (!(r2 & 1)) goto label_0x232234;
    r3 = hook_or_fn_0x23060c(arg0, r1);
    if (r3) goto label_0x23225c;

label_0x232234: ;
    r4 = DYMsg(arg0, @selector(nextResponder));
    if (r4) goto label_0x232208;
    return 0;

label_0x232254: ;
label_0x23225c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansLevelBinding

@implementation DY778FansLevelBinding

// [0x23226c..0x2322ac]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(self[0x40], @selector(cancel));
    r2 = DYMsg(self[0x20], @selector(removeFromSuperview));
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansLevelBinding")), @selector(dealloc));
    return;
}

// [0x2322ac..0x2322c0]
- (id)host {
    return self->_host;
}

// [0x2322c0..0x2322c4]
- (void)setHost:(id)host {
    self->_host = host;
    return;
}

// [0x2322c4..0x2322d8]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x2322d8..0x2322dc]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x2322dc..0x2322e0]
- (id)badge {
    return self->_badge;
}

// [0x2322e0..0x2322fc]
- (void)setBadge:(id)badge {
    self->_badge = badge;
    return;
}

// [0x2322fc..0x232300]
- (id)person {
    return self->_person;
}

// [0x232300..0x232304]
- (void)setPerson:(id)person {
    self->_person = person;
    return;
}

// [0x232304..0x232308]
- (id)account {
    return self->_account;
}

// [0x232308..0x23230c]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x23230c..0x232310]
- (id)level {
    return self->_level;
}

// [0x232310..0x23232c]
- (void)setLevel:(id)level {
    self->_level = level;
    return;
}

// [0x23232c..0x232330]
- (id)service {
    return self->_service;
}

// [0x232330..0x23234c]
- (void)setService:(id)service {
    self->_service = service;
    return;
}

// [0x23234c..0x232350]
- (BOOL)queryScheduled {
    return self->_queryScheduled;
}

// [0x232350..0x232354]
- (void)setQueryScheduled:(BOOL)queryScheduled {
    self->_queryScheduled = queryScheduled;
    return;
}

// [0x232354..0x232358]
- (BOOL)loading {
    return self->_loading;
}

// [0x232358..0x23235c]
- (void)setLoading:(BOOL)loading {
    self->_loading = loading;
    return;
}

// [0x23235c..0x232360]
- (BOOL)unavailable {
    return self->_unavailable;
}

// [0x232360..0x232364]
- (void)setUnavailable:(BOOL)unavailable {
    self->_unavailable = unavailable;
    return;
}

// [0x232364..0x232368]
- (id)displayedStyle {
    return self->_displayedStyle;
}

// [0x232368..0x23236c]
- (void)setDisplayedStyle:(id)displayedStyle {
    self->_displayedStyle = displayedStyle;
    return;
}

// [0x23236c..0x232370]
- (id)displayedLevel {
    return self->_displayedLevel;
}

// [0x232370..0x23238c]
- (void)setDisplayedLevel:(id)displayedLevel {
    self->_displayedLevel = displayedLevel;
    return;
}

// [0x23238c..0x232390]
- (BOOL)placing {
    return self->_placing;
}

// [0x232390..0x232394]
- (void)setPlacing:(BOOL)placing {
    self->_placing = placing;
    return;
}


@end
