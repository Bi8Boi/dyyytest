// ============================================================================
//  DY778LiveToolsEditorController.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveToolsEditorController : UIViewController <UITableViewDataSource, UITableViewDelegate, UITextViewDelegate>
//  Layout    : Binary Class @ 0x886380 | Instance Size: 272 bytes
//  Members   : 35 ivars, 39 properties, 100 methods, 36 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: DAITheme, DY778LiveToolsState, DY778RoomHistory, IESLiveAudienceViewController, NSArray, NSAttributedString, NSCharacterSet, NSDictionary (+26 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x303b60..0x303ba0]
DYVal hook_or_fn_0x303b60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3029a4(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303b90;
    r2 = (g_data_0x88ea68)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303b90: ;
    return (DYVal)DYVal();
}

// [0x303ba0..0x303bec]
DYVal hook_or_fn_0x303ba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x3029a4(arg3, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303bd8;
    return (g_data_0x88ea70)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303bd8: ;
    return (DYVal)DYVal();
}

// [0x303bec..0x303c3c]
DYVal hook_or_fn_0x303bec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v4;
    r1 = hook_or_fn_0x3029a4(v4, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303c28;
    return (g_data_0x88ea78)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303c28: ;
    return (DYVal)DYVal();
}

// [0x303c3c..0x303cac]
DYVal hook_or_fn_0x303c3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v5;
    r1 = hook_or_fn_0x3029a4(v5, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x303c90;
    r2 = (g_data_0x88ea80)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303c90: ;
    return (DYVal)DYVal();
}

// [0x303cac..0x303d1c]
DYVal hook_or_fn_0x303cac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x190d78(arg0, @"delegate", arg2, arg3);
    r2 = hook_or_fn_0x2fea24(r1, @"delegate", arg2, arg3);
    if ((r2 & 1)) goto label_0x303d0c;
    r3 = hook_or_fn_0x30420c(r1, 0, arg2, arg3);
    r4 = DYMsg(r3, @selector(leaveRoom));
    return (g_data_0x88e960)(arg0, arg1, arg2, arg3);
    return arg0;

label_0x303d0c: ;
    return (DYVal)DYVal();
}

// [0x303d1c..0x303d8c]
DYVal hook_or_fn_0x303d1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x190d78(arg0, @"delegate", arg2, arg3);
    r2 = hook_or_fn_0x2fea24(r1, @"delegate", arg2, arg3);
    if (!(r2 & 1)) goto label_0x303d60;
    goto label_0x303d74;

label_0x303d60: ;
    r3 = (g_data_0x88e968)(arg0, 1, arg2);
    return r3;

label_0x303d74: ;
    return (DYVal)DYVal();
}

// [0x303d8c..0x303ff0] // Refs: IESLiveAudienceViewController, NSString
DYVal hook_or_fn_0x303d8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x38, local_0x60, local_0x88, local_0xb0;
    DYVal v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"IESLiveAudienceViewController.%@");
    r2 = DYMsg(g_data_0x88e940, @selector(containsObject:), r1);
    if ((r2 & 1)) goto label_0x303f60;
    r3 = DYCallSDK(NSSelectorFromString, arg0, arg1, r1, v30);
    r4 = hook_or_fn_0x302a20(DYCallSDK(NSClassFromString, @"IESLiveAudienceViewController"), r3, "v", arg1);
    if (!r4) goto label_0x303f60;
    r5 = DYMsg(arg0, @selector(isEqualToString:), @"didCloseRoom:closeType:");
    r6 = DYMsg(arg0, @selector(isEqualToString:), @"viewWillDisappear:");
    r7 = DYMsg(arg0, @selector(isEqualToString:), @"viewDidDisappear:");
    if ((*DYVal(arg1)) == 64) goto label_0x303ee8;
    if ((*DYVal(arg1)) != 0x42) goto label_0x303f00;
    if (arg1[0x1]) goto label_0x303f00;
    r8 = DYCallSDK(imp_implementationWithBlock, &local_0x88, r3, @"viewDidDisappear:", arg1);
    goto label_0x303f30;

label_0x303ee8: ;
    if (!r8[0x1]) goto label_0x303f70;
    if (r8[0x1] != 0x51) goto label_0x303f00;
    if (!r8[0x2]) goto label_0x303fa8;
    r9 = DYCallSDK(imp_implementationWithBlock, &local_0x10);

label_0x303f30: ;
    r10 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"IESLiveAudienceViewController"), r3, r9, (v8 + 0x18));
    if (!r10) goto label_0x303f54;
    r11 = DYMsg(g_data_0x88e940, @selector(addObject:), r1);
    goto label_0x303f58;
    r12 = DYCallSDK(imp_removeBlock, r9, r3, r1, (v8 + 0x18));
    r13 = __Block_object_dispose((v29 - 0x88), 8, r1, (v8 + 0x18));
    return arg0;

label_0x303f70: ;
    r14 = DYCallSDK(imp_implementationWithBlock, &local_0x38);
    goto label_0x303f30;

label_0x303fa8: ;
    r15 = DYCallSDK(imp_implementationWithBlock, &local_0x60);
    goto label_0x303f30;
    r16 = __Block_object_dispose((v29 - 0x88), 8);
    r17 = __Unwind_Resume(&local_0xb0, 8);

label_0x303f00: ;
label_0x303f54: ;
label_0x303f58: ;
label_0x303f60: ;
    return (DYVal)DYVal();
}

// [0x303ff0..0x304044]
DYVal hook_or_fn_0x303ff0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2fea24(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x304038;
    r2 = hook_or_fn_0x30420c(arg0, 0, arg2, arg3);
    r3 = DYMsg(r2, @selector(leaveRoom));
    return (g_data_0x88e970)(arg0, arg1, arg2, arg3);

label_0x304038: ;
    return arg0;
}

// [0x304044..0x304094]
DYVal hook_or_fn_0x304044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    return (g_data_0x88e978)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x302c44(&local_0x8, arg1, arg2, arg3);
    return arg0;
}

// [0x304094..0x304110]
DYVal hook_or_fn_0x304094(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = (g_data_0x88e980)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x302c44(&local_0x0, arg1, arg2, arg3);
    return arg0;
}

// [0x304110..0x30411c]
DYVal hook_or_fn_0x304110(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x30411c(v8, arg1, arg2, arg3);
}

// [0x30411c..0x304198]
DYVal hook_or_fn_0x30411c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x30418c;
    if (!g_data_0x88e958) goto label_0x30418c;
    r1 = DYMsg(g_data_0x88e958, @selector(addObject:), arg0);
    r2 = hook_or_fn_0x2f7764(arg1, arg1, arg0, arg3);
    r3 = DYMsg(r2, @selector(length));
    if (r3) goto label_0x30417c;
    r4 = hook_or_fn_0x2f7764(arg0, arg1, arg0, arg3);

label_0x30417c: ;
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be8a, r4, 3);

label_0x30418c: ;
    return arg0;
}

// [0x304198..0x30420c]
DYVal hook_or_fn_0x304198(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x190d78(arg0[0x20], @"room", arg2, arg3);
    if (r1) goto label_0x3041f0;
    r2 = hook_or_fn_0x190d78(arg0[0x20], @"roomModel", arg2, arg3);
    r3 = hook_or_fn_0x30411c(arg0[0x20], r2, arg2, arg3);
    if (r1) goto label_0x304200;

label_0x304200: ;
    return r1;

label_0x3041f0: ;
    return (DYVal)DYVal();
}

// [0x30420c..0x304284] // Refs: DY778LiveToolsState
DYVal hook_or_fn_0x30420c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x304270;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be88, arg2, arg3);
    if (!arg1) goto label_0x304274;
    if (r1) goto label_0x304274;
    r2 = DYMsg(DYMsg(objc_getClass("DY778LiveToolsState"), @selector(alloc)), @selector(initWithOwner:), arg0);
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be88, r2, 1);
    r4 = DYMsg(g_data_0x88e948, @selector(addObject:), r2);
    goto label_0x304274;

label_0x304270: ;
    return 0;

label_0x304274: ;
    return (DYVal)DYVal();
}

// [0x304284..0x304510] // Refs: NSThread
DYVal hook_or_fn_0x304284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x18, local_0x60;
    DYVal v4, v8;
    r1 = hook_or_fn_0x30420c(arg1, (arg0[0x28] != 2), arg2, arg3);
    if (arg0[0x40] != 1) goto label_0x3042f4;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x3042f4;
    r3 = hook_or_fn_0x279a70(arg1, arg2, arg2, arg3);
    goto label_0x3042f8;

label_0x3042f4: ;

label_0x3042f8: ;
    if (arg0[0x28] != 2) goto label_0x304348;
    r4 = hook_or_fn_0x302c44(&local_0x60);

label_0x304348: ;
    if (arg0[0x41] != 1) goto label_0x3043cc;
    r5 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r5) goto label_0x3043c8;
    r6 = hook_or_fn_0x2fe688(arg1);
    if (!r6) goto label_0x3043c4;
    r7 = DYMsg(r6, @selector(changing));
    if ((r7 & 1)) goto label_0x3043c4;
    r8 = DYMsg(r6, @selector(pending));
    if (!r8) goto label_0x3043a0;

label_0x304398: ;
    goto label_0x3043c4;

label_0x3043a0: ;
    r9 = DYMsg(r6, @selector(currentOwner));
    if (r9 == arg1) goto label_0x3044c0;

label_0x3043cc: ;
    if ((*arg0[0x30]) == 64) goto label_0x304404;
    if ((*arg0[0x30]) != 0x42) goto label_0x30441c;
    if (arg0[0x30][0x1]) goto label_0x30441c;
    r10 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x38], arg3);
    goto label_0x304428;

label_0x304404: ;
    if (!v8[0x1]) goto label_0x304498;
    if (v8[0x1] != 0x51) goto label_0x30441c;
    if (!v8[0x2]) goto label_0x3044a8;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x38]);

label_0x304428: ;
    r11 = hook_or_fn_0x302c44(&local_0x18);
    return r1;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x38], arg2);
    goto label_0x304428;
    r12 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x38], arg2, v4);
    goto label_0x304428;

label_0x3044c0: ;
    r13 = DYMsg(r6, @selector(currentMember));
    r14 = DYMsg(arg1, @selector(isMovingFromParentViewController));
    if ((r14 & 1)) goto label_0x3044e8;
    r15 = DYMsg(r13, @selector(isMovingFromParentViewController));
    if (!r15) goto label_0x304508;

label_0x3044e8: ;
    r16 = DYMsg(arg1, @selector(viewIfLoaded));
    r17 = DYMsg(r6, @selector(prepareReturnTransitionFromView:), r16);

label_0x304508: ;
    goto label_0x304398;

label_0x3043c4: ;
label_0x3043c8: ;
label_0x30441c: ;
label_0x304498: ;
label_0x3044a8: ;
    return (DYVal)DYVal();
}

// [0x304510..0x304528]
DYVal hook_or_fn_0x304510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, 0, arg2);
}

// [0x304528..0x30453c]
DYVal hook_or_fn_0x304528(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, 0);
}

// [0x30453c..0x304548]
DYVal hook_or_fn_0x30453c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, 0);
}

// [0x304548..0x304558]
DYVal hook_or_fn_0x304548(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, 0, 0);
}

// [0x304558..0x3045d4]
DYVal hook_or_fn_0x304558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0[0x20], @selector(roomID));
    if (!r1) goto label_0x30458c;
    goto label_0x3045a0;

label_0x30458c: ;
    r2 = DYMsg(arg0[0x20], @selector(preservedIdentityRoomID));
    r3 = DYMsg(arg0[0x28], @selector(length));
    if (!r3) goto label_0x3045c0;
    r4 = DYMsg(r2, @selector(length));
    if (!r4) goto label_0x3045c0;
    r5 = DYMsg(arg0[0x28], @selector(isEqualToString:), r2);
    if (!r5) goto label_0x3045c8;

label_0x3045c0: ;
    r6 = DYMsg(arg0[0x20], @selector(closeRoomKeepingIdentity));

label_0x3045c8: ;
    return r2;

label_0x3045a0: ;
    return (DYVal)DYVal();
}

// [0x3045d4..0x304960] // Refs: DY778RoomHistory, NSThread
DYVal hook_or_fn_0x3045d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal v21, v22, v8, v9;
    r1 = hook_or_fn_0x30420c(arg0[0x20], (arg0[0x38] != 2), arg2, arg3);
    if (arg0[0x40] != 1) goto label_0x3046b8;
    if (v22) goto label_0x304638;
    r2 = hook_or_fn_0x279a70(v21, arg0[0x30], arg2, arg3);
    if (!g_data_0x88e5f0) goto label_0x3046a4;
    r3 = DYMsg(g_data_0x88e5f0, @selector(route));
    if (!r3) goto label_0x3046a4;
    r4 = DYMsg(g_data_0x88e5f0, @selector(route));
    r5 = DYMsg(r4, @selector(sourceExited));
    if ((r5 & 1)) goto label_0x30469c;
    r6 = DYMsg(g_data_0x88e5f0, @selector(source));
    if (r6 == v21) goto label_0x304860;
    if (v22) goto label_0x3046b8;

label_0x3046b8: ;
    if (v9 != 3) goto label_0x3048ec;
    r7 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0[0x20]) goto label_0x3048e4;
    if (!r7) goto label_0x3048e4;
    r8 = hook_or_fn_0x2fc630(arg0[0x20], @"roomAisle");
    if (!r8) goto label_0x304710;
    r9 = DYCallSDK(objc_getAssociatedObject, r8, 0x88be87);
    goto label_0x304714;

label_0x304710: ;

label_0x304714: ;
    r10 = DYMsg(objc_getClass("DY778RoomHistory"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, 0, r10);
    if (!(r11 & 1)) goto label_0x3048dc;
    r12 = DYMsg(0, @selector(changing));
    if ((r12 & 1)) goto label_0x3048dc;
    r13 = hook_or_fn_0x2fc630(r8, @"roomContext");
    r14 = hook_or_fn_0x2f751c(r13, @"forbidEnter");
    r15 = DYMsg(r14, @selector(boolValue));
    if (!(r15 & 1)) goto label_0x304844;
    r16 = DYMsg(arg0[0x20], @selector(navigationController));
    r17 = hook_or_fn_0x2fc878(arg0[0x20], r16);
    if (!r17) goto label_0x30483c;
    r18 = DYMsg(r16, @selector(topViewController));
    if (r18 != r17) goto label_0x30483c;
    r19 = DYMsg(0, @selector(setChanging:), 1);
    r20 = hook_or_fn_0x2fbf74(arg0[0x20], r17, 1);
    r21 = DYMsg(r16, @selector(viewControllers));
    r22 = DYMsg(r21, @selector(indexOfObjectIdenticalTo:), r17);
    if (!r20) goto label_0x304830;
    if (r22 == 9223372036854775807) goto label_0x304830;
    if (!r22) goto label_0x304830;
    r23 = DYMsg(r16, @selector(viewControllers));
    r24 = DYMsg(r23, @selector(subarrayWithRange:), 0);
    r25 = DYMsg(r16, @selector(setViewControllers:animated:), r24, 0);
    r26 = DYMsg(0, @selector(setChanging:), 0);
    goto label_0x3048d8;

label_0x304844: ;
    r27 = DYMsg(0, @selector(pending));
    if (!r27) goto label_0x30489c;
    goto label_0x3048c0;

label_0x304860: ;
    r28 = DYMsg(0, @selector(room));
    r29 = DYMsg(r28, @selector(isEqual:), r23);
    if (!r29) goto label_0x3046a4;
    r30 = DYMsg(0, @selector(cancel));
    goto label_0x3046a4;

label_0x30489c: ;
    r31 = DYMsg(0, @selector(currentOwner));
    if (r31 != arg0[0x20]) goto label_0x3048c0;
    r32 = DYMsg(0, @selector(finishTransitionAnimated:), 0);

label_0x3048c0: ;
    r33 = DYMsg(0, @selector(pending));
    r34 = DYMsg(r33, @selector(check));

label_0x3048ec: ;
    if ((v8 - 1) > 4) goto label_0x304954;
    return ((0x304910 + (DYVal(0x5c22f0)[(v8 - 1)] << 2)))();
    r35 = DYMsg(r1, @selector(activate));
    goto label_0x304954;
    r36 = DYMsg(r1, @selector(refreshAfterLayout));
    goto label_0x304954;
    r37 = DYMsg(r1, @selector(enterRoom:), arg0[0x30]);
    goto label_0x304954;
    r38 = DYMsg(r1, @selector(temporarilyDisappear));
    if (arg0[0x41] != 1) goto label_0x304954;
    r39 = hook_or_fn_0x2feafc(arg0[0x20], arg0[0x30]);

label_0x304954: ;
    return r1;

label_0x304638: ;
label_0x30469c: ;
label_0x3046a4: ;
label_0x304830: ;
label_0x30483c: ;
label_0x3048d8: ;
label_0x3048dc: ;
label_0x3048e4: ;
    return (DYVal)DYVal();
}

// [0x304960..0x304a74] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x304960(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x304a4c;
    r3 = hook_or_fn_0x2f7764(arg0, r1, arg2, arg3);
    r4 = hook_or_fn_0x2dad14(r3, r1, arg2, arg3);
    if ((r4 & 1)) goto label_0x3049cc;
    r5 = hook_or_fn_0x2db9dc(r3, r1, arg2, arg3);
    if (!r5) goto label_0x304a58;
    r6 = hook_or_fn_0x191df0(r5, r1, arg2, arg3);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x304a58;
    r8 = DYMsg(arg0, @selector(mutableCopy));
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), arg2);
    r10 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r9, @"is_login");
    r11 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"isLogin");
    if (!r11) goto label_0x304a60;
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), @"isLogin");
    r13 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r12, @"isLogin");
    goto label_0x304a60;
    goto label_0x304a64;
    return arg0;

label_0x3049cc: ;
label_0x304a4c: ;
label_0x304a58: ;
label_0x304a60: ;
label_0x304a64: ;
    return (DYVal)DYVal();
}

// [0x304a74..0x304b74] // GlobalBlock struct @ 0x746d78 | Keys: DYInsSparkPreferencesChangedNotification | Refs: NSHashTable, NSMutableSet, NSNotificationCenter, NSOperationQueue
DYVal __global_block_invoke_0x304a74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e948 = r1;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e958 = r2;
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88e940 = r3;
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r6 = DYMsg(r4, @selector(addObserverForName:object:queue:usingBlock:), @"DYInsSparkPreferencesChangedNotification", 0, r5, __global_block_0x304c08);
    r7 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r8 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r9 = DYMsg(r7, @selector(addObserverForName:object:queue:usingBlock:), DYVal(UIApplicationWillResignActiveNotification), 0, r8, __global_block_0x304b74);
    return r7;
}

// [0x304b74..0x304c08] // GlobalBlock struct @ 0x746db8
DYVal __global_block_invoke_0x304b74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88e948, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x304bf0;

label_0x304ba8: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x304bb8;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(stopSchedule));
    r5 = DYMsg((*DYVal(v8))[0], @selector(owner));
    r6 = hook_or_fn_0x2dbb6c(r5);
    if ((0 + 1) < r2) goto label_0x304bac;
    r7 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x304ba8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x304c04;
    return r1;

label_0x304c04: ;

label_0x304bac: ;
label_0x304bb8: ;
label_0x304bf0: ;
    return (DYVal)DYVal();
}

// [0x304c08..0x304da4] // GlobalBlock struct @ 0x746d98
DYVal __global_block_invoke_0x304c08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"key");
    r3 = DYMsg(r2, @selector(hasPrefix:), @"liveAnalysis.");
    if ((r3 & 1)) goto label_0x304c74;
    r4 = DYMsg(r2, @selector(hasPrefix:), @"livePK.");
    if (!r4) goto label_0x304d34;
    r5 = DYMsg(g_data_0x88e948, @selector(allObjects));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r6) goto label_0x304d14;

label_0x304c98: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x304ca8;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(owner));
    r9 = DYMsg((*DYVal(v8))[0], @selector(active));
    if (!r9) goto label_0x304ce8;
    r10 = DYMsg((*DYVal(v8))[0], @selector(roomID));
    goto label_0x304cec;

label_0x304ce8: ;

label_0x304cec: ;
    r11 = hook_or_fn_0x278904(r8);
    if (!r9) goto label_0x304cfc;
    if ((0 + 1) < r6) goto label_0x304c9c;
    r12 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r12) goto label_0x304c98;
    if (stack_chk_guard != v8) goto label_0x304da0;
    return arg1;
    r13 = DYMsg(r2, @selector(length));
    if (!r13) goto label_0x304d4c;
    r14 = DYMsg(r2, @selector(hasPrefix:), @"liveTools.");
    if (!r14) goto label_0x304d18;
    r15 = DYMsg(g_data_0x88e948, @selector(allObjects));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r16) goto label_0x304d14;

label_0x304d70: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x304d80;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = DYMsg((*DYVal(v8))[0], @selector(refresh));
    if ((0 + 1) < r16) goto label_0x304d74;
    r19 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r19) goto label_0x304d70;
    goto label_0x304d14;

label_0x304da0: ;

label_0x304c74: ;
label_0x304c9c: ;
label_0x304ca8: ;
label_0x304cfc: ;
label_0x304d14: ;
label_0x304d18: ;
label_0x304d34: ;
label_0x304d4c: ;
label_0x304d74: ;
label_0x304d80: ;
    return (DYVal)DYVal();
}

// [0x304da4..0x304e70]
DYVal hook_or_fn_0x304da4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88e948, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x304e58;

label_0x304ddc: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x304dec;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(owner));
    r5 = DYMsg((*DYVal(v8))[0], @selector(active));
    if (!r5) goto label_0x304e28;
    r6 = DYMsg((*DYVal(v8))[0], @selector(roomID));
    goto label_0x304e2c;

label_0x304e28: ;

label_0x304e2c: ;
    r7 = hook_or_fn_0x278904(r4);
    if (!r5) goto label_0x304e3c;
    r8 = DYMsg((*DYVal(v8))[0], @selector(refresh));
    if ((0 + 1) < r2) goto label_0x304de0;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x304ddc;
    if (stack_chk_guard != v8) goto label_0x304e6c;
    return r1;

label_0x304e6c: ;

label_0x304de0: ;
label_0x304dec: ;
label_0x304e3c: ;
label_0x304e58: ;
    return (DYVal)DYVal();
}

// [0x309428..0x309448] // GlobalBlock struct @ 0x746ec8
DYVal __global_block_invoke_0x309428(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x192894(@"liveTools", @"定时弹幕已停止", 0, 0);
}

// [0x309448..0x309468]
DYVal hook_or_fn_0x309448(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28]) goto label_0x309464;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20], arg0[0x28][0x10], arg3);

label_0x309464: ;
    return v0;
}

// [0x309468..0x309534]
DYVal hook_or_fn_0x309468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0, v3;
    r1 = DYMsg(arg0[0x20], @selector(view));
    r2 = DYMsg(r1, @selector(layoutIfNeeded));
    if (!(arg0[0x28] & 1)) goto label_0x3094a4;
    return r1;

label_0x3094a4: ;
    r3 = DYMsg(arg0[0x20], @selector(composing));
    if (!(r3 & 1)) goto label_0x3094c4;
    r4 = DYMsg(arg0[0x20], @selector(textView));
    goto label_0x3094d0;

label_0x3094c4: ;
    r5 = DYMsg(v0, @selector(intervalField));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(arg0[0x20], @selector(scrollView));
    r8 = DYMsg(r5, @selector(convertRect:toView:), r7, v3);
    r9 = DYMsg(arg0[0x20], @selector(scrollView));
    r10 = DYCallSDK(CGRectInset, r9, r7);
    r11 = DYMsg(r9, @selector(scrollRectToVisible:animated:), 0, v3);
    return r5;

label_0x3094d0: ;
    return (DYVal)DYVal();
}

// [0x309534..0x3095dc]
DYVal hook_or_fn_0x309534(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!*(arg0 + 0x28)) goto label_0x3095d0;
    r1 = DYMsg(*(arg0 + 0x28), @selector(closing));
    if ((r1 & 1)) goto label_0x3095d0;
    r2 = DYMsg(*(arg0 + 0x28), @selector(presets));
    r3 = DYMsg(r2, @selector(removeObject:), arg0[0x20]);
    r4 = DYMsg(*(arg0 + 0x28), @selector(selectedText));
    r5 = DYMsg(r4, @selector(isEqualToString:), arg0[0x20]);
    if (!r5) goto label_0x3095c0;
    r6 = DYMsg(*(arg0 + 0x28), @selector(presets));
    r7 = DYMsg(r6, @selector(firstObject));
    r8 = DYMsg(*(arg0 + 0x28), @selector(setSelectedText:), r7);

label_0x3095c0: ;
    r9 = DYMsg(*(arg0 + 0x28), @selector(persistPresets));
    r10 = DYMsg(*(arg0 + 0x28), @selector(reloadPresets));

label_0x3095d0: ;
    return *(arg0 + 0x28);
}

// [0x3095dc..0x309670] // Refs: NSString
DYVal hook_or_fn_0x3095dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x30964c;
    r3 = DYMsg(arg0, @selector(length));
    if (0 >= r3) goto label_0x309628;
    if (0 > 0x77) goto label_0x309628;
    r4 = DYMsg(arg0, @selector(rangeOfComposedCharacterSequenceAtIndex:), 0);
    goto label_0x309600;
    r5 = DYMsg(arg0, @selector(length));
    if ((r4 + r1) >= r5) goto label_0x309658;
    r6 = DYMsg(arg0, @selector(substringToIndex:), (r4 + r1));
    goto label_0x309660;

label_0x30964c: ;
    goto label_0x309660;
    return arg0;

label_0x309600: ;
label_0x309628: ;
label_0x309658: ;
label_0x309660: ;
    return (DYVal)DYVal();
}

// [0x309670..0x3096e8] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x309670(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3096d0;
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(arg0, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = hook_or_fn_0x3095dc(r4, r1, r3, arg3);
    goto label_0x3096d8;

label_0x3096d0: ;
    return @"";

label_0x3096d8: ;
    return (DYVal)DYVal();
}

// [0x3096e8..0x309828] // Refs: NSArray, NSMutableArray
DYVal hook_or_fn_0x3096e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, v30);
    if (!(r3 & 1)) goto label_0x3097a4;
    r4 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x3097a0;

label_0x309748: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x309758;
    r5 = DYCallSDK(objc_enumerationMutation, arg0);
    r6 = hook_or_fn_0x309670((*DYVal(v8))[0]);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x30977c;
    r8 = DYMsg(r1, @selector(containsObject:), r6);
    if ((r8 & 1)) goto label_0x30977c;
    r9 = DYMsg(r1, @selector(addObject:), r6);
    r10 = DYMsg(r1, @selector(count));
    if (r10 == 50) goto label_0x3097a0;
    if ((0 + 1) < r4) goto label_0x30974c;
    r11 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r11) goto label_0x309748;

label_0x3097a4: ;
    if (!(arg2 & 1)) goto label_0x3097b4;
    goto label_0x3097c8;

label_0x3097b4: ;
    r12 = hook_or_fn_0x309670(arg1);
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x3097ec;
    r14 = DYMsg(r1, @selector(count));
    if (r14 > 49) goto label_0x3097ec;
    r15 = DYMsg(r1, @selector(containsObject:), r12);
    if ((r15 & 1)) goto label_0x3097ec;
    r16 = DYMsg(r1, @selector(addObject:), r12);

label_0x3097ec: ;
    r17 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithArray:), r1);
    if (stack_chk_guard != v8) goto label_0x309824;
    return r17;

label_0x309824: ;

label_0x30974c: ;
label_0x309758: ;
label_0x30977c: ;
label_0x3097a0: ;
label_0x3097c8: ;
    return (DYVal)DYVal();
}

// [0x309828..0x3098c4]
DYVal hook_or_fn_0x309828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x190d78(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x309864;
    goto label_0x3098a8;
    r2 = hook_or_fn_0x309e84(arg0, arg1, "@", "");
    if (!r2) goto label_0x3098a4;
    r3 = DYCallSDK(NSSelectorFromString, arg1, arg1, "@", "");
    r4 = DYMsg(arg0, r3, "@");
    goto label_0x3098a8;
    if (r3 != 1) goto label_0x3098c0;
    r5 = DYCallSDK(objc_begin_catch, r4, r3, "@", "");
    r6 = DYCallSDK(objc_end_catch, r5, r3, "@", "");

label_0x3098a4: ;
    return 0;

label_0x3098c0: ;
    r7 = __Unwind_Resume();

label_0x309864: ;
label_0x3098a8: ;
    return (DYVal)DYVal();
}

// [0x3098c4..0x309938] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x3098c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3098f4;
    goto label_0x309928;

label_0x3098f4: ;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x309920;
    r5 = DYMsg(arg0, @selector(stringValue));
    goto label_0x309928;

label_0x309920: ;
    return @"";

label_0x309928: ;
    return (DYVal)DYVal();
}

// [0x309938..0x3099f4] // Refs: NSAttributedString, NSCharacterSet
DYVal hook_or_fn_0x309938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x309978;
    r3 = DYMsg(arg0, @selector(string));
    goto label_0x309988;

label_0x309978: ;
    r4 = hook_or_fn_0x3098c4(arg0);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x3099dc;
    r6 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r7 = DYMsg(r4, @selector(componentsSeparatedByCharactersInSet:), r6);
    r8 = DYMsg(r7, @selector(componentsJoinedByString:), @"");
    goto label_0x3099e4;

label_0x3099dc: ;
    return @"";

label_0x309988: ;
label_0x3099e4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveToolsEditorController

@implementation DY778LiveToolsEditorController

// [0x304e70..0x304ef0]
- (id)label:(id)label style:(id)style color:(id)color {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r2 = DYMsg(r1, @selector(setText:), label);
    r3 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), style);
    r4 = DYMsg(r1, @selector(setFont:), r3);
    r5 = DYMsg(r1, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r6 = DYMsg(r1, @selector(setTextColor:), color);
    r7 = DYMsg(r1, @selector(setNumberOfLines:), 0);
    return r1;
}

// [0x304ef0..0x304f50]
- (id)stack:(id)stack vertical:(BOOL)vertical {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), stack);
    r2 = DYMsg(r1, @selector(setAxis:), vertical);
    r3 = DYMsg(r1, @selector(setSpacing:), vertical);
    r4 = DYMsg(r1, @selector(setAlignment:), 0);
    return r1;
}

// [0x304f50..0x3050e8]
- (id)button:(id)button primary:(BOOL)primary action:(SEL)action {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v0;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r2 = DYMsg(r1, @selector(setTitle:forState:), button, 0);
    if (!primary) goto label_0x304fb8;
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    goto label_0x304fc4;

label_0x304fb8: ;
    r4 = DYMsg(v0, @selector(monoAccentBg));
    r5 = DYMsg(r1, @selector(setTitleColor:forState:), r4, 0);
    r6 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleSubheadline));
    r7 = DYMsg(r1, @selector(titleLabel));
    r8 = DYMsg(r7, @selector(setFont:), r6);
    r9 = DYMsg(r1, @selector(titleLabel));
    r10 = DYMsg(r9, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r11 = DYMsg(r1, @selector(titleLabel));
    r12 = DYMsg(r11, @selector(setAdjustsFontSizeToFitWidth:), 1);
    if (!primary) goto label_0x305054;
    r13 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    goto label_0x305064;
    r14 = DYMsg(objc_getClass("UIColor"), @selector(secondarySystemBackgroundColor));
    r15 = DYMsg(r1, @selector(setBackgroundColor:), r14);
    r16 = DYMsg(r1, @selector(layer));
    r17 = DYMsg(r16, @selector(setCornerRadius:), 12);
    r18 = DYMsg(r1, @selector(setContentEdgeInsets:), r14);
    r19 = DYMsg(r1, @selector(heightAnchor));
    r20 = DYMsg(r19, @selector(constraintGreaterThanOrEqualToConstant:), r14);
    r21 = DYMsg(r20, @selector(setPriority:), r14);
    r22 = DYMsg(r20, @selector(setActive:), 1);
    r23 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), self, action, 64);
    return r1;

label_0x304fc4: ;
label_0x305054: ;
label_0x305064: ;
    return (id)DYVal();
}

// [0x3050e8..0x3060cc]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196;
    DYVal local_0x230, local_0x250;
    DYVal stack_chk_guard, v29, v3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveToolsEditorController")), @selector(viewDidLoad));
    r2 = hook_or_fn_0x192208(r1, @selector(viewDidLoad));
    r3 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r5 = DYMsg(r4, @selector(colorWithAlphaComponent:), r2);
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(setBackgroundColor:), r5);
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(setAccessibilityViewIsModal:), 1);
    r10 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r11 = DYMsg(r10, @selector(objectForKey:), @"liveTools.presets");
    r12 = hook_or_fn_0x191bfc(@"liveTools.text", @selector(viewDidLoad), @"liveTools.presets");
    r13 = hook_or_fn_0x190cc4(@"liveTools.presetsMigrated", @selector(viewDidLoad), @"liveTools.presets");
    r14 = hook_or_fn_0x3096e8(r11, r12, r13);
    r15 = DYMsg(r14, @selector(mutableCopy));
    r16 = DYMsg(self, @selector(setPresets:), r15);
    r17 = hook_or_fn_0x191bfc(@"liveTools.selectedText", r12, r15);
    r18 = DYMsg(self, @selector(scheduleActive));
    if (!(r18 & 1)) goto label_0x305254;
    r19 = DYMsg(self, @selector(initialText));
    goto label_0x305258;

label_0x305258: ;
    r20 = DYMsg(self, @selector(presets));
    r21 = DYMsg(r20, @selector(containsObject:), ((r19 == 0) ? DYVal(@"" ) : DYVal(r19)));
    if (!(r21 & 1)) goto label_0x305298;
    goto label_0x30530c;

label_0x305298: ;
    r22 = DYMsg(self, @selector(presets));
    r23 = DYMsg(self, @selector(initialText));
    r24 = DYMsg(r22, @selector(containsObject:), ((r23 == 0) ? DYVal(0 ) : DYVal(r23)));
    if (!r24) goto label_0x3052e4;
    r25 = DYMsg(self, @selector(initialText));
    goto label_0x305308;

label_0x3052e4: ;
    r26 = DYMsg(self, @selector(presets));
    r27 = DYMsg(r26, @selector(firstObject));

label_0x305308: ;
    r28 = DYMsg(self, @selector(setSelectedText:), r27);
    if (0) goto label_0x3060b0;
    if (r24) goto label_0x3060bc;

label_0x30531c: ;
    if ((r21 & 1)) goto label_0x305328;
    r29 = DYMsg(self, @selector(persistPresets));
    r30 = DYMsg(objc_getClass("UIScrollView"), @selector(new));
    r31 = DYMsg(self, @selector(setScrollView:), r30);
    r32 = DYMsg(self, @selector(scrollView));
    r33 = DYMsg(r32, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r34 = DYMsg(self, @selector(scrollView));
    r35 = DYMsg(r34, @selector(setKeyboardDismissMode:), 2);
    r36 = DYMsg(self, @selector(scrollView));
    r37 = DYMsg(r36, @selector(setAlwaysBounceVertical:), 0);
    r38 = DYMsg(self, @selector(view));
    r39 = DYMsg(self, @selector(scrollView));
    r40 = DYMsg(r38, @selector(addSubview:), r39);
    r41 = DYMsg(self, @selector(scrollView));
    r42 = DYMsg(r41, @selector(bottomAnchor));
    r43 = DYMsg(self, @selector(view));
    r44 = DYMsg(r43, @selector(safeAreaLayoutGuide));
    r45 = DYMsg(r44, @selector(bottomAnchor));
    r46 = DYMsg(r42, @selector(constraintEqualToAnchor:), r45);
    r47 = DYMsg(self, @selector(setScrollBottom:), r46);
    r48 = DYMsg(objc_getClass("UIView"), @selector(new));
    r49 = DYMsg(r48, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r50 = DYMsg(self, @selector(scrollView));
    r51 = DYMsg(r50, @selector(addSubview:), r48);
    r52 = DYMsg(objc_getClass("UIView"), @selector(new));
    r53 = DYMsg(self, @selector(setCard:), r52);
    r54 = DYMsg(self, @selector(card));
    r55 = DYMsg(r54, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r56 = DYMsg(objc_getClass("UIColor"), @selector(systemBackgroundColor));
    r57 = DYMsg(self, @selector(card));
    r58 = DYMsg(r57, @selector(setBackgroundColor:), r56);
    r59 = DYMsg(self, @selector(card));
    r60 = DYMsg(r59, @selector(layer));
    r61 = DYMsg(r60, @selector(setCornerRadius:), 20);
    r62 = DYMsg(self, @selector(card));
    r63 = DYMsg(r48, @selector(addSubview:), r62);
    r64 = DYMsg(self, @selector(card));
    r65 = DYMsg(r64, @selector(widthAnchor));
    r66 = DYMsg(r48, @selector(widthAnchor));
    r67 = DYMsg(r65, @selector(constraintEqualToAnchor:constant:), r66, v3);
    r68 = DYMsg(r67, @selector(setPriority:), r66);
    r69 = DYMsg(self, @selector(scrollView));
    r70 = DYMsg(r69, @selector(topAnchor));
    r71 = DYMsg(self, @selector(view));
    r72 = DYMsg(r71, @selector(safeAreaLayoutGuide));
    r73 = DYMsg(r72, @selector(topAnchor));
    r74 = DYMsg(r70, @selector(constraintEqualToAnchor:), r73);
    r75 = DYMsg(self, @selector(scrollView));
    r76 = DYMsg(r75, @selector(leadingAnchor));
    r77 = DYMsg(self, @selector(view));
    r78 = DYMsg(r77, @selector(safeAreaLayoutGuide));
    r79 = DYMsg(r78, @selector(leadingAnchor));
    r80 = DYMsg(r76, @selector(constraintEqualToAnchor:), r79);
    r81 = DYMsg(self, @selector(scrollView));
    r82 = DYMsg(r81, @selector(trailingAnchor));
    r83 = DYMsg(self, @selector(view));
    r84 = DYMsg(r83, @selector(safeAreaLayoutGuide));
    r85 = DYMsg(r84, @selector(trailingAnchor));
    r86 = DYMsg(r82, @selector(constraintEqualToAnchor:), r85);
    r87 = DYMsg(self, @selector(scrollBottom));
    r88 = DYMsg(r48, @selector(topAnchor));
    r89 = DYMsg(self, @selector(scrollView));
    r90 = DYMsg(r89, @selector(contentLayoutGuide));
    r91 = DYMsg(r90, @selector(topAnchor));
    r92 = DYMsg(r88, @selector(constraintEqualToAnchor:), r91);
    r93 = DYMsg(r48, @selector(bottomAnchor));
    r94 = DYMsg(self, @selector(scrollView));
    r95 = DYMsg(r94, @selector(contentLayoutGuide));
    r96 = DYMsg(r95, @selector(bottomAnchor));
    r97 = DYMsg(r93, @selector(constraintEqualToAnchor:), r96);
    r98 = DYMsg(r48, @selector(leadingAnchor));
    r99 = DYMsg(self, @selector(scrollView));
    r100 = DYMsg(r99, @selector(contentLayoutGuide));
    r101 = DYMsg(r100, @selector(leadingAnchor));
    r102 = DYMsg(r98, @selector(constraintEqualToAnchor:), r101);
    r103 = DYMsg(r48, @selector(trailingAnchor));
    r104 = DYMsg(self, @selector(scrollView));
    r105 = DYMsg(r104, @selector(contentLayoutGuide));
    r106 = DYMsg(r105, @selector(trailingAnchor));
    r107 = DYMsg(r103, @selector(constraintEqualToAnchor:), r106);
    r108 = DYMsg(r48, @selector(widthAnchor));
    r109 = DYMsg(self, @selector(scrollView));
    r110 = DYMsg(r109, @selector(frameLayoutGuide));
    r111 = DYMsg(r110, @selector(widthAnchor));
    r112 = DYMsg(r108, @selector(constraintEqualToAnchor:), r111);
    r113 = DYMsg(r48, @selector(heightAnchor));
    r114 = DYMsg(self, @selector(scrollView));
    r115 = DYMsg(r114, @selector(frameLayoutGuide));
    r116 = DYMsg(r115, @selector(heightAnchor));
    r117 = DYMsg(r113, @selector(constraintGreaterThanOrEqualToAnchor:), r116);
    r118 = DYMsg(self, @selector(card));
    r119 = DYMsg(r118, @selector(widthAnchor));
    r120 = DYMsg(r119, @selector(constraintLessThanOrEqualToConstant:), r116);
    r121 = DYMsg(self, @selector(card));
    r122 = DYMsg(r121, @selector(centerXAnchor));
    r123 = DYMsg(r48, @selector(centerXAnchor));
    r124 = DYMsg(r122, @selector(constraintEqualToAnchor:), r123);
    r125 = DYMsg(self, @selector(card));
    r126 = DYMsg(r125, @selector(centerYAnchor));
    r127 = DYMsg(r48, @selector(centerYAnchor));
    r128 = DYMsg(r126, @selector(constraintEqualToAnchor:), r127);
    r129 = DYMsg(self, @selector(card));
    r130 = DYMsg(r129, @selector(topAnchor));
    r131 = DYMsg(r48, @selector(topAnchor));
    r132 = DYMsg(r130, @selector(constraintGreaterThanOrEqualToAnchor:constant:), r131, v3);
    r133 = DYMsg(self, @selector(card));
    r134 = DYMsg(r133, @selector(bottomAnchor));
    r135 = DYMsg(r48, @selector(bottomAnchor));
    r136 = DYMsg(r134, @selector(constraintLessThanOrEqualToAnchor:constant:), r135, v3);
    r137 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 16);
    r138 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r137);
    r139 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r140 = DYMsg(self, @selector(label:style:color:), @"定时发送弹幕", DYVal(UIFontTextStyleHeadline), r139);
    r141 = DYMsg(self, @selector(setTitleLabel:), r140);
    r142 = DYMsg(self, @selector(titleLabel));
    r143 = DYMsg(r142, @selector(accessibilityTraits));
    r144 = DYMsg(r142, @selector(setAccessibilityTraits:), r140);
    r145 = DYMsg(self, @selector(button:primary:action:), @"", 0, @selector(addPreset));
    r146 = DYMsg(self, @selector(setAddButton:), r145);
    r147 = DYMsg(self, @selector(addButton));
    r148 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"plus");
    r149 = DYMsg(r147, @selector(setImage:forState:), r148, 0);
    r150 = DYMsg(self, @selector(addButton));
    r151 = DYMsg(r150, @selector(setAccessibilityLabel:), @"添加预选弹幕");
    r152 = DYMsg(self, @selector(addButton));
    r153 = DYMsg(r152, @selector(widthAnchor));
    r154 = DYMsg(r153, @selector(constraintEqualToConstant:), @"添加预选弹幕");
    r155 = DYMsg(r154, @selector(setPriority:), @"添加预选弹幕");
    r156 = DYMsg(r154, @selector(setActive:), 1);
    r157 = DYMsg(self, @selector(titleLabel));
    r158 = DYMsg(self, @selector(addButton));
    r159 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x100), 2);
    r160 = DYMsg(self, @selector(stack:vertical:), r159, 0);
    r161 = DYMsg(r160, @selector(setAlignment:), 3);
    r162 = DYMsg(self, @selector(makeBrowser));
    r163 = DYMsg(self, @selector(setBrowser:), r162);
    r164 = DYMsg(self, @selector(makeComposer));
    r165 = DYMsg(self, @selector(setComposer:), r164);
    r166 = DYMsg(self, @selector(browser));
    r167 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x250, 2);
    r168 = DYMsg(self, @selector(stack:vertical:), r167, 1);
    r169 = DYMsg(self, @selector(setBody:), r168);
    r170 = DYMsg(r168, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r171 = DYMsg(self, @selector(card));
    r172 = DYMsg(r171, @selector(addSubview:), r168);
    r173 = DYMsg(r168, @selector(topAnchor));
    r174 = DYMsg(self, @selector(card));
    r175 = DYMsg(r174, @selector(topAnchor));
    r176 = DYMsg(r173, @selector(constraintEqualToAnchor:constant:), r175, 1);
    r177 = DYMsg(r168, @selector(bottomAnchor));
    r178 = DYMsg(self, @selector(card));
    r179 = DYMsg(r178, @selector(bottomAnchor));
    r180 = DYMsg(r177, @selector(constraintEqualToAnchor:constant:), r179, 1);
    r181 = DYMsg(r168, @selector(leadingAnchor));
    r182 = DYMsg(self, @selector(card));
    r183 = DYMsg(r182, @selector(leadingAnchor));
    r184 = DYMsg(r181, @selector(constraintEqualToAnchor:constant:), r183, 1);
    r185 = DYMsg(r168, @selector(trailingAnchor));
    r186 = DYMsg(self, @selector(card));
    r187 = DYMsg(r186, @selector(trailingAnchor));
    r188 = DYMsg(r185, @selector(constraintEqualToAnchor:constant:), r187, 1);
    r189 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x230, 4);
    r190 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r189);
    r191 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r192 = DYMsg(r191, @selector(addObserver:selector:name:object:), self, @selector(keyboardChanged:), DYVal(UIKeyboardWillChangeFrameNotification), 0);
    r193 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r194 = DYMsg(r193, @selector(addObserver:selector:name:object:), self, @selector(keyboardChanged:), DYVal(UIKeyboardWillHideNotification), 0);
    r195 = DYMsg(self, @selector(reloadPresets));
    r196 = DYMsg(self, @selector(updateStatus));
    if (stack_chk_guard != UIKeyboardWillHideNotification) goto label_0x3060c8;
    return;
    if (!r184) goto label_0x30531c;
    if (!(@selector(keyboardChanged:) & 1)) goto label_0x305320;
    goto label_0x305328;

label_0x3060c8: ;

label_0x305254: ;
label_0x30530c: ;
label_0x305320: ;
label_0x305328: ;
label_0x3060b0: ;
label_0x3060bc: ;
    return;
}

// [0x3060cc..0x306ea4]
- (id)makeBrowser {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178;
    DYVal local_0x40, local_0x90, local_0xa8, local_0xb0, local_0xb8, local_0xc0;
    DYVal stack_chk_guard, v29, v30;
    double d3 = 0.0;
    r1 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"单条重复", @"顺序循环", @"随机发送"]);
    r2 = DYMsg(self, @selector(setSendMode:), r1);
    r3 = DYMsg(self, @selector(sendMode));
    r4 = DYMsg(r3, @selector(setAccessibilityLabel:), @"定时弹幕发送模式");
    r5 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r6 = DYMsg(self, @selector(sendMode));
    r7 = DYMsg(r6, @selector(setSelectedSegmentTintColor:), r5);
    r8 = DYMsg(self, @selector(sendMode));
    r9 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x78), (v29 - 0x80), 1);
    r11 = DYMsg(r8, @selector(setTitleTextAttributes:forState:), r10, 4);
    r12 = hook_or_fn_0x191ba4(@"liveTools.sendMode", v30, r10, 4);
    r13 = DYMsg(self, @selector(sendMode));
    r14 = DYMsg(r13, @selector(setSelectedSegmentIndex:), ((@selector(iconOnlyMode) < 3) ? @selector(iconOnlyMode) : 0));
    r15 = DYMsg(self, @selector(sendMode));
    r16 = DYMsg(r15, @selector(addTarget:action:forControlEvents:), self, @selector(updateModeHint), 0x1000);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r18 = DYMsg(self, @selector(label:style:color:), @"", DYVal(UIFontTextStyleFootnote), r17);
    r19 = DYMsg(self, @selector(setModeHint:), r18);
    r20 = DYMsg(self, @selector(updateModeHint));
    r21 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r22 = DYMsg(self, @selector(label:style:color:), @"预选弹幕", DYVal(UIFontTextStyleSubheadline), r21);
    r23 = DYMsg(self, @selector(setListLabel:), r22);
    r24 = DYMsg(self, @selector(button:primary:action:), @"编辑", 0, @selector(editSelected));
    r25 = DYMsg(self, @selector(setEditButton:), r24);
    r26 = DYMsg(self, @selector(button:primary:action:), @"删除", 0, @selector(deleteSelected));
    r27 = DYMsg(self, @selector(setDeleteButton:), r26);
    r28 = DYMsg(self, @selector(deleteButton));
    r29 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r30 = DYMsg(r28, @selector(setTitleColor:forState:), r29, 0);
    r31 = DYMsg(self, @selector(editButton));
    r32 = DYMsg(r31, @selector(widthAnchor));
    r33 = DYMsg(r32, @selector(constraintEqualToConstant:), r29);
    r34 = DYMsg(r33, @selector(setActive:), 1);
    r35 = DYMsg(self, @selector(deleteButton));
    r36 = DYMsg(r35, @selector(widthAnchor));
    r37 = DYMsg(r36, @selector(constraintEqualToConstant:), 1);
    r38 = DYMsg(r37, @selector(setActive:), 1);
    r39 = DYMsg(self, @selector(listLabel));
    r40 = DYMsg(self, @selector(editButton));
    r41 = DYMsg(self, @selector(deleteButton));
    r42 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x98), 3);
    r43 = DYMsg(self, @selector(stack:vertical:), r42, 0);
    r44 = DYMsg(r43, @selector(setAlignment:), 3);
    r45 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 0, 0);
    r46 = DYMsg(self, @selector(setTableView:), r45);
    r47 = DYMsg(self, @selector(tableView));
    r48 = DYMsg(r47, @selector(setDataSource:), self);
    r49 = DYMsg(self, @selector(tableView));
    r50 = DYMsg(r49, @selector(setDelegate:), self);
    r51 = DYMsg(self, @selector(tableView));
    r52 = DYMsg(r51, @selector(setRowHeight:), self);
    r53 = DYMsg(self, @selector(tableView));
    r54 = DYMsg(r53, @selector(setEstimatedRowHeight:), self);
    r55 = DYMsg(objc_getClass("UIColor"), @selector(secondarySystemBackgroundColor));
    r56 = DYMsg(self, @selector(tableView));
    r57 = DYMsg(r56, @selector(setBackgroundColor:), r55);
    r58 = DYMsg(self, @selector(tableView));
    r59 = DYMsg(r58, @selector(layer));
    r60 = DYMsg(r59, @selector(setCornerRadius:), 12);
    r61 = DYMsg(self, @selector(tableView));
    r62 = DYMsg(r61, @selector(setClipsToBounds:), 1);
    r63 = DYMsg(objc_getClass("UIView"), @selector(new));
    r64 = DYMsg(self, @selector(tableView));
    r65 = DYMsg(r64, @selector(setTableFooterView:), r63);
    r66 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r67 = DYMsg(self, @selector(tableView));
    r68 = DYMsg(r67, @selector(setTintColor:), r66);
    r69 = DYMsg(self, @selector(tableView));
    r70 = DYMsg(r69, @selector(setAccessibilityLabel:), @"预选弹幕列表");
    r71 = DYMsg(self, @selector(tableView));
    r72 = DYMsg(r71, @selector(heightAnchor));
    r73 = DYMsg(r72, @selector(constraintEqualToConstant:), @"预选弹幕列表");
    r74 = DYMsg(self, @selector(setTableHeight:), r73);
    r75 = DYMsg(self, @selector(tableHeight));
    r76 = DYMsg(r75, @selector(setPriority:), r73);
    r77 = DYMsg(self, @selector(tableHeight));
    r78 = DYMsg(r77, @selector(setActive:), 1);
    r79 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r80 = DYMsg(self, @selector(label:style:color:), @"发送间隔", DYVal(UIFontTextStyleSubheadline), r79);
    r81 = DYMsg(objc_getClass("UITextField"), @selector(new));
    r82 = DYMsg(self, @selector(setIntervalField:), r81);
    r83 = DYMsg(self, @selector(initialInterval));
    r84 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0.0f");
    r85 = DYMsg(self, @selector(intervalField));
    r86 = DYMsg(r85, @selector(setText:), r84);
    r87 = DYMsg(self, @selector(intervalField));
    r88 = DYMsg(r87, @selector(setPlaceholder:), @"10");
    r89 = DYMsg(self, @selector(intervalField));
    r90 = DYMsg(r89, @selector(setKeyboardType:), 4);
    r91 = DYMsg(self, @selector(intervalField));
    r92 = DYMsg(r91, @selector(setBorderStyle:), 3);
    r93 = DYMsg(self, @selector(intervalField));
    r94 = DYMsg(r93, @selector(setTextAlignment:), 1);
    r95 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r96 = DYMsg(self, @selector(intervalField));
    r97 = DYMsg(r96, @selector(setTextColor:), r95);
    r98 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleBody));
    r99 = DYMsg(self, @selector(intervalField));
    r100 = DYMsg(r99, @selector(setFont:), r98);
    r101 = DYMsg(self, @selector(intervalField));
    r102 = DYMsg(r101, @selector(setAccessibilityLabel:), @"自定义发送间隔，3 到 600 秒");
    r103 = DYMsg(self, @selector(intervalField));
    r104 = DYMsg(r103, @selector(widthAnchor));
    r105 = DYMsg(r104, @selector(constraintEqualToConstant:), @"自定义发送间隔，3 到 600 秒");
    r106 = DYMsg(r105, @selector(setActive:), 1);
    r107 = DYMsg(self, @selector(intervalField));
    r108 = DYMsg(r107, @selector(heightAnchor));
    r109 = DYMsg(r108, @selector(constraintGreaterThanOrEqualToConstant:), 1);
    r110 = DYMsg(r109, @selector(setActive:), 1);
    r111 = DYMsg(self, @selector(intervalField));
    r112 = DYMsg(r111, @selector(addTarget:action:forControlEvents:), self, @selector(intervalChanged), 0x20000);
    r113 = DYMsg(DYMsg(objc_getClass("UIToolbar"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 320, d3));
    r114 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithBarButtonSystemItem:target:action:), 5, 0, 0);
    r115 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithTitle:style:target:action:), @"完成", 2, self, @selector(endInput));
    r116 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 2);
    r117 = DYMsg(r113, @selector(setItems:), r116);
    r118 = DYMsg(self, @selector(intervalField));
    r119 = DYMsg(r118, @selector(setInputAccessoryView:), r113);
    r120 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r121 = DYMsg(self, @selector(label:style:color:), @"秒", DYVal(UIFontTextStyleSubheadline), r120);
    r122 = DYMsg(r121, @selector(setContentHuggingPriority:forAxis:), 0, DYVal(UIFontTextStyleSubheadline));
    r123 = DYMsg(self, @selector(intervalField));
    r124 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xc0, 3);
    r125 = DYMsg(self, @selector(stack:vertical:), r124, 0);
    r126 = DYMsg(r125, @selector(setAlignment:), 3);
    r127 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"10 秒", @"30 秒", @"60 秒", @"300 秒", @"600 秒"]);
    r128 = DYMsg(self, @selector(setQuickIntervals:), r127);
    r129 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r130 = DYMsg(self, @selector(quickIntervals));
    r131 = DYMsg(r130, @selector(setSelectedSegmentTintColor:), r129);
    r132 = DYMsg(self, @selector(quickIntervals));
    r133 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r134 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xb8, &local_0xb0, 1);
    r135 = DYMsg(r132, @selector(setTitleTextAttributes:forState:), r134, 4);
    r136 = DYMsg(self, @selector(quickIntervals));
    r137 = DYMsg(r136, @selector(addTarget:action:forControlEvents:), self, @selector(quickIntervalChanged), 0x1000);
    r138 = DYMsg(self, @selector(quickIntervals));
    r139 = DYMsg(r138, @selector(setAccessibilityLabel:), @"常用发送间隔");
    r140 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r141 = DYMsg(self, @selector(label:style:color:), @"", DYVal(UIFontTextStyleFootnote), r140);
    r142 = DYMsg(self, @selector(setIntervalHint:), r141);
    r143 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r144 = DYMsg(self, @selector(label:style:color:), @"注意抖音风控\n频繁或重复发送可能被限制，无法保证每次正常发送。建议延长发送间隔。", DYVal(UIFontTextStyleFootnote), r143);
    r145 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa8, 1);
    r146 = DYMsg(self, @selector(stack:vertical:), r145, 1);
    r147 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r148 = DYMsg(r147, @selector(colorWithAlphaComponent:), r145);
    r149 = DYMsg(r146, @selector(setBackgroundColor:), r148);
    r150 = DYMsg(r146, @selector(layer));
    r151 = DYMsg(r150, @selector(setCornerRadius:), 10);
    r152 = DYMsg(r146, @selector(setLayoutMarginsRelativeArrangement:), 1);
    r153 = DYMsg(r146, @selector(setLayoutMargins:), 1);
    r154 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r155 = DYMsg(self, @selector(label:style:color:), @"", DYVal(UIFontTextStyleFootnote), r154);
    r156 = DYMsg(self, @selector(setStatusLabel:), r155);
    r157 = DYMsg(self, @selector(button:primary:action:), @"关闭", 0, @selector(close));
    r158 = DYMsg(self, @selector(button:primary:action:), @"停止", 0, @selector(stop));
    r159 = DYMsg(self, @selector(setStopButton:), r158);
    r160 = DYMsg(self, @selector(stopButton));
    r161 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r162 = DYMsg(r160, @selector(setTitleColor:forState:), r161, 0);
    r163 = DYMsg(self, @selector(button:primary:action:), @"开始定时", 1, @selector(start));
    r164 = DYMsg(self, @selector(setStartButton:), r163);
    r165 = DYMsg(self, @selector(stopButton));
    r166 = DYMsg(self, @selector(startButton));
    r167 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x90, 3);
    r168 = DYMsg(self, @selector(stack:vertical:), r167, 0);
    r169 = DYMsg(r168, @selector(setDistribution:), 1);
    r170 = DYMsg(self, @selector(sendMode));
    r171 = DYMsg(self, @selector(modeHint));
    r172 = DYMsg(self, @selector(tableView));
    r173 = DYMsg(self, @selector(quickIntervals));
    r174 = DYMsg(self, @selector(intervalHint));
    r175 = DYMsg(self, @selector(statusLabel));
    r176 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 10);
    r177 = DYMsg(self, @selector(stack:vertical:), r176, 1);
    r178 = DYMsg(r177, @selector(setSpacing:), r176);
    if (stack_chk_guard != r43) goto label_0x306ea0;
    return r177;

label_0x306ea0: ;
    return (id)DYVal();
}

// [0x306ea4..0x3074d0]
- (id)makeComposer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75;
    DYVal local_0x78;
    DYVal stack_chk_guard, v29;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r2 = DYMsg(self, @selector(label:style:color:), @"保存后加入预选列表，选中后即可定时发送。", DYVal(UIFontTextStyleFootnote), r1);
    r3 = DYMsg(objc_getClass("UITextView"), @selector(new));
    r4 = DYMsg(self, @selector(setTextView:), r3);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(secondarySystemBackgroundColor));
    r6 = DYMsg(self, @selector(textView));
    r7 = DYMsg(r6, @selector(setBackgroundColor:), r5);
    r8 = DYMsg(self, @selector(textView));
    r9 = DYMsg(r8, @selector(layer));
    r10 = DYMsg(r9, @selector(setCornerRadius:), 12);
    r11 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleBody));
    r12 = DYMsg(self, @selector(textView));
    r13 = DYMsg(r12, @selector(setFont:), r11);
    r14 = DYMsg(self, @selector(textView));
    r15 = DYMsg(r14, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r17 = DYMsg(self, @selector(textView));
    r18 = DYMsg(r17, @selector(setTextColor:), r16);
    r19 = DYMsg(self, @selector(textView));
    r20 = DYMsg(r19, @selector(setTextContainerInset:), r16);
    r21 = DYMsg(self, @selector(textView));
    r22 = DYMsg(r21, @selector(setDelegate:), self);
    r23 = DYMsg(self, @selector(textView));
    r24 = DYMsg(r23, @selector(setAccessibilityLabel:), @"预选弹幕内容，最多 120 字");
    r25 = DYMsg(self, @selector(textView));
    r26 = DYMsg(r25, @selector(heightAnchor));
    r27 = DYMsg(r26, @selector(constraintEqualToConstant:), @"预选弹幕内容，最多 120 字");
    r28 = DYMsg(r27, @selector(setPriority:), @"预选弹幕内容，最多 120 字");
    r29 = DYMsg(r27, @selector(setActive:), 1);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(placeholderTextColor));
    r31 = DYMsg(self, @selector(label:style:color:), @"输入弹幕内容（最多 120 字）", DYVal(UIFontTextStyleBody), r30);
    r32 = DYMsg(self, @selector(setPlaceholder:), r31);
    r33 = DYMsg(self, @selector(placeholder));
    r34 = DYMsg(r33, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r35 = DYMsg(self, @selector(placeholder));
    r36 = DYMsg(r35, @selector(setUserInteractionEnabled:), 0);
    r37 = DYMsg(self, @selector(textView));
    r38 = DYMsg(self, @selector(placeholder));
    r39 = DYMsg(r37, @selector(addSubview:), r38);
    r40 = DYMsg(self, @selector(placeholder));
    r41 = DYMsg(r40, @selector(topAnchor));
    r42 = DYMsg(self, @selector(textView));
    r43 = DYMsg(r42, @selector(frameLayoutGuide));
    r44 = DYMsg(r43, @selector(topAnchor));
    r45 = DYMsg(r41, @selector(constraintEqualToAnchor:constant:), r44, DYVal(UIFontTextStyleBody));
    r46 = DYMsg(self, @selector(placeholder));
    r47 = DYMsg(r46, @selector(leadingAnchor));
    r48 = DYMsg(self, @selector(textView));
    r49 = DYMsg(r48, @selector(frameLayoutGuide));
    r50 = DYMsg(r49, @selector(leadingAnchor));
    r51 = DYMsg(r47, @selector(constraintEqualToAnchor:constant:), r50, DYVal(UIFontTextStyleBody));
    r52 = DYMsg(self, @selector(placeholder));
    r53 = DYMsg(r52, @selector(trailingAnchor));
    r54 = DYMsg(self, @selector(textView));
    r55 = DYMsg(r54, @selector(frameLayoutGuide));
    r56 = DYMsg(r55, @selector(trailingAnchor));
    r57 = DYMsg(r53, @selector(constraintLessThanOrEqualToAnchor:constant:), r56, DYVal(UIFontTextStyleBody));
    r58 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 3);
    r59 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r58);
    r60 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r61 = DYMsg(self, @selector(label:style:color:), @"0 / 120 字", DYVal(UIFontTextStyleFootnote), r60);
    r62 = DYMsg(self, @selector(setTextCount:), r61);
    r63 = DYMsg(self, @selector(textCount));
    r64 = DYMsg(r63, @selector(setTextAlignment:), 2);
    r65 = DYMsg(self, @selector(button:primary:action:), @"取消", 0, @selector(cancelCompose));
    r66 = DYMsg(self, @selector(button:primary:action:), @"保存并选中", 1, @selector(savePreset));
    r67 = DYMsg(self, @selector(setSaveButton:), r66);
    r68 = DYMsg(self, @selector(saveButton));
    r69 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x88), 2);
    r70 = DYMsg(self, @selector(stack:vertical:), r69, 0);
    r71 = DYMsg(r70, @selector(setDistribution:), 1);
    r72 = DYMsg(self, @selector(textView));
    r73 = DYMsg(self, @selector(textCount));
    r74 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x78, 4);
    r75 = DYMsg(self, @selector(stack:vertical:), r74, 1);
    if (stack_chk_guard != @selector(searchChanged)) goto label_0x3074cc;
    return r75;

label_0x3074cc: ;
    return (id)DYVal();
}

// [0x3074d0..0x307550]
- (void)persistPresets {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(presets));
    r2 = DYMsg(r1, @selector(copy));
    r3 = hook_or_fn_0x191c70(@"liveTools.presets", r2);
    r4 = hook_or_fn_0x191c70(@"liveTools.presetsMigrated", kCFBooleanTrue);
    r5 = DYMsg(self, @selector(selectedText));
    r6 = hook_or_fn_0x191c70(@"liveTools.selectedText", ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    return;
}

// [0x307550..0x3077bc]
- (void)reloadPresets {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v2;
    r1 = DYMsg(self, @selector(presets));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"预选弹幕（%lu）");
    r4 = DYMsg(self, @selector(listLabel));
    r5 = DYMsg(r4, @selector(setText:), r3);
    r6 = DYMsg(self, @selector(selectedText));
    r7 = DYMsg(r6, @selector(length));
    r8 = DYMsg(self, @selector(deleteButton));
    r9 = DYMsg(r8, @selector(setEnabled:), (r7 != 0));
    r10 = DYMsg(self, @selector(editButton));
    r11 = DYMsg(r10, @selector(setEnabled:), (r7 != 0));
    r12 = DYMsg(self, @selector(selectedText));
    r13 = DYMsg(r12, @selector(length));
    r14 = DYMsg(self, @selector(deleteButton));
    r15 = DYMsg(r14, @selector(setAlpha:), 0.4);
    r16 = DYMsg(self, @selector(editButton));
    r17 = DYMsg(r16, @selector(setAlpha:), 0.4);
    r18 = DYMsg(self, @selector(presets));
    r19 = DYMsg(r18, @selector(count));
    if (!r19) goto label_0x3076c4;
    r20 = DYMsg(self, @selector(presets));
    r21 = DYMsg(r20, @selector(count));
    goto label_0x3076cc;

label_0x3076c4: ;

label_0x3076cc: ;
    r22 = DYMsg(self, @selector(tableHeight));
    r23 = DYMsg(r22, @selector(setConstant:), v2);
    r24 = DYMsg(self, @selector(presets));
    r25 = DYMsg(r24, @selector(count));
    if (!r25) goto label_0x307724;
    r26 = DYMsg(self, @selector(tableView));
    r27 = DYMsg(r26, @selector(setBackgroundView:), 0);
    goto label_0x307780;
    r28 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r29 = DYMsg(self, @selector(label:style:color:), @"暂无预选弹幕\n点击右上角＋添加", DYVal(UIFontTextStyleSubheadline), r28);
    r30 = DYMsg(r29, @selector(setTextAlignment:), 1);
    r31 = DYMsg(self, @selector(tableView));
    r32 = DYMsg(r31, @selector(setBackgroundView:), r29);
    r33 = DYMsg(self, @selector(tableView));
    r34 = DYMsg(r33, @selector(reloadData));
    DYMsg(self, @selector(intervalChanged));
    return;

label_0x307724: ;
label_0x307780: ;
    return;
}

// [0x3077bc..0x3077e8]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(presets));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x3077e8..0x307a5c]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:), @"preset");
    if (r1) goto label_0x307840;
    r2 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, @"preset");

label_0x307840: ;
    r3 = DYMsg(self, @selector(presets));
    r4 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), r4);
    r6 = DYMsg(self, @selector(selectedText));
    r7 = DYMsg(r5, @selector(isEqualToString:), r6);
    if (!r7) goto label_0x3078c4;
    r8 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r9 = DYMsg(r8, @selector(colorWithAlphaComponent:), r6);
    goto label_0x3078d8;

label_0x3078c4: ;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(r2, @selector(setBackgroundColor:), r10);
    if (!r7) goto label_0x3078f0;
    goto label_0x3078f8;

label_0x3078f0: ;
    r12 = DYMsg(r2, @selector(textLabel));
    r13 = DYMsg(r12, @selector(setText:), r5);
    r14 = DYMsg(r2, @selector(textLabel));
    r15 = DYMsg(r14, @selector(setNumberOfLines:), 2);
    r16 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleBody));
    r17 = DYMsg(r2, @selector(textLabel));
    r18 = DYMsg(r17, @selector(setFont:), r16);
    r19 = DYMsg(r2, @selector(textLabel));
    r20 = DYMsg(r19, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r22 = DYMsg(r2, @selector(textLabel));
    r23 = DYMsg(r22, @selector(setTextColor:), r21);
    r24 = DYMsg(r2, @selector(detailTextLabel));
    r25 = DYMsg(r24, @selector(setText:), @"点击选中");
    if (!r7) goto label_0x3079e8;
    r26 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    goto label_0x307a08;

label_0x3079e8: ;
    r27 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));

label_0x307a08: ;
    r28 = DYMsg(r2, @selector(detailTextLabel));
    r29 = DYMsg(r28, @selector(setTextColor:), r27);
    r30 = DYMsg(r2, @selector(setAccessoryType:), 0);
    r31 = DYMsg(r2, @selector(setAccessibilityTraits:), 0);
    r32 = DYMsg(r2, @selector(setAccessibilityLabel:), r5);
    r33 = DYMsg(r2, @selector(setAccessibilityValue:), @"未选中");
    return r2;

label_0x3078d8: ;
label_0x3078f8: ;
    return (id)DYVal();
}

// [0x307a5c..0x307b20]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r2 = DYMsg(self, @selector(presets));
    r3 = DYMsg(r2, @selector(count));
    if (r1 >= r3) goto label_0x307b14;
    r4 = DYMsg(self, @selector(presets));
    r5 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(self, @selector(setSelectedText:), r6);
    r8 = DYMsg(self, @selector(selectedText));
    r9 = hook_or_fn_0x191c70(@"liveTools.selectedText", r8, r6, didSelectRowAtIndexPath);
    r10 = DYMsg(self, @selector(view));
    r11 = DYMsg(r10, @selector(endEditing:), 1);
    r12 = DYMsg(self, @selector(reloadPresets));

label_0x307b14: ;
    return;
}

// [0x307b20..0x307b88]
- (void)addPreset {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(presets));
    r2 = DYMsg(r1, @selector(count));
    if (r2 < 50) goto label_0x307b74;
    hook_or_fn_0x192f04(self, @"预选已满", @"最多保存 50 条，请先删除不再使用的弹幕。");
    return;
    DYMsg(self, @selector(beginCompose:), 0);
    return;

label_0x307b74: ;
    return;
}

// [0x307b88..0x307be0]
- (void)editSelected {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(selectedText));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x307bd8;
    r3 = DYMsg(self, @selector(selectedText));
    r4 = DYMsg(self, @selector(beginCompose:), r3);
    return;

label_0x307bd8: ;
    return;
}

// [0x307be0..0x307d70]
- (void)beginCompose:(id)beginCompose {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v3;
    r1 = DYMsg(self, @selector(closing));
    if ((r1 & 1)) goto label_0x307d64;
    r2 = DYMsg(self, @selector(setComposing:), 1);
    r3 = DYMsg(self, @selector(setEditingText:), beginCompose);
    r4 = DYMsg(self, @selector(titleLabel));
    r5 = DYMsg(r4, @selector(setText:), ((beginCompose == 0) ? DYVal(@"添加预选弹幕" ) : DYVal(@"编辑预选弹幕")));
    r6 = DYMsg(self, @selector(addButton));
    r7 = DYMsg(r6, @selector(setHidden:), 1);
    r8 = DYMsg(self, @selector(body));
    r9 = DYMsg(self, @selector(browser));
    r10 = DYMsg(r8, @selector(removeArrangedSubview:), r9);
    r11 = DYMsg(self, @selector(browser));
    r12 = DYMsg(r11, @selector(removeFromSuperview));
    r13 = DYMsg(self, @selector(body));
    r14 = DYMsg(self, @selector(composer));
    r15 = DYMsg(r13, @selector(addArrangedSubview:), r14);
    r16 = DYMsg(self, @selector(textView));
    r17 = DYMsg(r16, @selector(setText:), ((beginCompose == 0) ? DYVal(@"" ) : DYVal(beginCompose)));
    r18 = DYMsg(self, @selector(textView));
    r19 = DYMsg(self, @selector(textViewDidChange:), r18);
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(r20, @selector(layoutIfNeeded));
    r22 = DYMsg(self, @selector(scrollView));
    r23 = DYMsg(r22, @selector(setContentOffset:animated:), 0, v3);
    r24 = DYMsg(self, @selector(textView));
    r25 = DYMsg(r24, @selector(becomeFirstResponder));

label_0x307d64: ;
    return;
}

// [0x307d70..0x307e70]
- (void)cancelCompose {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    r3 = DYMsg(self, @selector(setComposing:), 0);
    r4 = DYMsg(self, @selector(setEditingText:), 0);
    r5 = DYMsg(self, @selector(titleLabel));
    r6 = DYMsg(r5, @selector(setText:), @"定时发送弹幕");
    r7 = DYMsg(self, @selector(addButton));
    r8 = DYMsg(r7, @selector(setHidden:), 0);
    r9 = DYMsg(self, @selector(body));
    r10 = DYMsg(self, @selector(composer));
    r11 = DYMsg(r9, @selector(removeArrangedSubview:), r10);
    r12 = DYMsg(self, @selector(composer));
    r13 = DYMsg(r12, @selector(removeFromSuperview));
    r14 = DYMsg(self, @selector(body));
    r15 = DYMsg(self, @selector(browser));
    r16 = DYMsg(r14, @selector(addArrangedSubview:), r15);
    DYMsg(self, @selector(reloadPresets));
    return;
}

// [0x307e70..0x30807c]
- (void)savePreset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    r1 = DYMsg(self, @selector(textView));
    r2 = DYMsg(r1, @selector(markedTextRange));
    if (!r2) goto label_0x307eb8;

label_0x307eac: ;
    return;
    r3 = DYMsg(self, @selector(closing));
    if (!(r3 & 1)) goto label_0x307ecc;
    return;

label_0x307ecc: ;
    r4 = DYMsg(self, @selector(textView));
    r5 = DYMsg(r4, @selector(text));
    r6 = hook_or_fn_0x309670(r5);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x307eac;
    r8 = DYMsg(self, @selector(presets));
    r9 = DYMsg(r8, @selector(indexOfObject:), r6);
    r10 = DYMsg(self, @selector(editingText));
    if (!r10) goto label_0x307f78;
    r11 = DYMsg(self, @selector(presets));
    r12 = DYMsg(self, @selector(editingText));
    r13 = DYMsg(r11, @selector(indexOfObject:), r12);
    goto label_0x307f7c;

label_0x307f78: ;
    if (r9 != 9223372036854775807) goto label_0x307fe8;
    r14 = DYMsg(self, @selector(presets));
    if (9223372036854775807 != 9223372036854775807) goto label_0x307fdc;
    r15 = DYMsg(r14, @selector(count));
    if (r15 > 49) goto label_0x307eac;
    r16 = DYMsg(self, @selector(presets));
    r17 = DYMsg(r16, @selector(addObject:), r6);
    goto label_0x307fe4;
    r18 = DYMsg(r17, @selector(setObject:atIndexedSubscript:), r6, r15);
    r19 = DYMsg(self, @selector(setSelectedText:), r6);
    r20 = DYMsg(self, @selector(persistPresets));
    r21 = DYMsg(self, @selector(cancelCompose));
    r22 = DYMsg(self, @selector(presets));
    r23 = DYMsg(r22, @selector(indexOfObject:), r6);
    if (r23 == 9223372036854775807) goto label_0x308060;
    r24 = DYMsg(self, @selector(tableView));
    r25 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), r23, 0);
    r26 = DYMsg(r24, @selector(scrollToRowAtIndexPath:atScrollPosition:animated:), r25, 2, 0);

label_0x308060: ;
    if (!((r9 == 9223372036854775807) ? 0 : (r9 != 9223372036854775807))) goto label_0x307eac;
    r27 = hook_or_fn_0x192894(@"liveTools", @"已有相同内容，已选中该条", 0, 0);
    goto label_0x307eac;

label_0x307eb8: ;
label_0x307f7c: ;
label_0x307fdc: ;
label_0x307fe4: ;
label_0x307fe8: ;
    return;
}

// [0x30807c..0x308124]
- (void)deleteSelected {
    DYVal r1, r2, r3, r4, r5;
    DYVal v29;
    r1 = DYMsg(self, @selector(selectedText));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x308118;
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(endEditing:), 1);
    *(v29 - 0x28) = /* weak */ self;
    r5 = hook_or_fn_0x192fe4(self, @"删除这条预选弹幕？", @"删除后将从预选列表移除。正在运行的任务会保留已设置的内容，如需停止请点击“停止”。", @"删除");
    return;

label_0x308118: ;
    return;
}

// [0x308124..0x30834c]
- (void)textViewDidChange:(id)textViewDidChange {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v30;
    r1 = DYMsg(textViewDidChange, @selector(markedTextRange));
    if (r1) goto label_0x3081c0;
    r2 = DYMsg(textViewDidChange, @selector(text));
    r3 = hook_or_fn_0x3095dc(r2, v30, textViewDidChange);
    r4 = DYMsg(textViewDidChange, @selector(text));
    r5 = DYMsg(r3, @selector(isEqualToString:), r4);
    if ((r5 & 1)) goto label_0x3081bc;
    r6 = DYMsg(textViewDidChange, @selector(selectedRange));
    r7 = DYMsg(textViewDidChange, @selector(setText:), r3);
    r8 = DYMsg(r3, @selector(length));
    r9 = DYMsg(textViewDidChange, @selector(setSelectedRange:), ((r6 < r8) ? DYVal(r6 ) : DYVal(r8)));

label_0x3081c0: ;
    r10 = DYMsg(textViewDidChange, @selector(text));
    r11 = DYMsg(r10, @selector(length));
    r12 = DYMsg(self, @selector(placeholder));
    r13 = DYMsg(r12, @selector(setHidden:), (r11 != 0));
    r14 = DYMsg(textViewDidChange, @selector(text));
    r15 = DYMsg(r14, @selector(length));
    if (0 >= r15) goto label_0x308238;
    r16 = DYMsg(r14, @selector(rangeOfComposedCharacterSequenceAtIndex:), 0);
    goto label_0x308218;
    r17 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu / 120 字");
    r18 = DYMsg(self, @selector(textCount));
    r19 = DYMsg(r18, @selector(setText:), r17);
    r20 = DYMsg(textViewDidChange, @selector(markedTextRange));
    if (!r20) goto label_0x308298;
    goto label_0x3082c4;

label_0x308298: ;
    r21 = DYMsg(textViewDidChange, @selector(text));
    r22 = hook_or_fn_0x309670(r21);
    r23 = DYMsg(r22, @selector(length));

label_0x3082c4: ;
    r24 = DYMsg(self, @selector(saveButton));
    r25 = DYMsg(r24, @selector(setEnabled:), (r23 != 0));
    if (r20) goto label_0x3082ec;
    r26 = DYMsg(self, @selector(saveButton));
    r27 = DYMsg(r26, @selector(isEnabled));
    r28 = DYMsg(self, @selector(saveButton));
    r29 = DYMsg(r28, @selector(setAlpha:), 0.45);
    return;

label_0x3081bc: ;
label_0x308218: ;
label_0x308238: ;
label_0x3082ec: ;
    return;
}

// [0x30834c..0x30842c]
- (BOOL)readInterval:(double *)readInterval {
    DYVal r1, r2, r3, r4, r5;
    DYVal w10, w8;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(intervalField));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(UTF8String));
    if (!r5) goto label_0x308404;
    if (!(*DYVal(r5))) goto label_0x308404;
    if (!(*DYVal(r5))) goto label_0x3083fc;

label_0x3083d8: ;
    if ((w10 - 0x3a) < -10) goto label_0x308404;
    if ((w8 - 0x30) > 0x258) goto label_0x308404;
    if (w10) goto label_0x3083d8;

label_0x3083fc: ;
    if (w8 >= 3) goto label_0x308418;

label_0x308404: ;
    return 0;

label_0x308418: ;
    if (!0) goto label_0x308424;
    *0 = d0;

label_0x308424: ;
    goto label_0x308408;

label_0x308408: ;
    return (BOOL)DYVal();
}

// [0x30842c..0x3085fc]
- (void)intervalChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x8;
    DYVal v0;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(readInterval:), &local_0x8);
    r2 = DYMsg(self, @selector(intervalHint));
    r3 = DYMsg(r2, @selector(setText:), ((r1 != 0) ? DYVal(@"支持 3–600 秒的整数 · 默认 10 秒" ) : DYVal(@"请输入 3–600 的整数秒数")));
    if (!r1) goto label_0x308494;
    r4 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    goto label_0x3084a0;

label_0x308494: ;
    r5 = DYMsg(v0, @selector(systemRedColor));
    r6 = DYMsg(self, @selector(intervalHint));
    r7 = DYMsg(r6, @selector(setTextColor:), r5);
    if (!r1) goto label_0x308558;
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r9 = DYMsg(@[@(0x801d50), @(9007199261256542), @(0x801d80), @(9007199261256542), @(0x801db0)], @selector(indexOfObject:), r8);
    r10 = DYMsg(self, @selector(quickIntervals));
    r11 = DYMsg(r10, @selector(setSelectedSegmentIndex:), ((r9 != 9223372036854775807) ? DYVal(r9 ) : DYVal(0)));
    r12 = DYMsg(self, @selector(presets));
    r13 = DYMsg(self, @selector(selectedText));
    r14 = DYMsg(r12, @selector(containsObject:), ((r13 == 0) ? DYVal(@"" ) : DYVal(r13)));
    if (!r14) goto label_0x308584;
    r15 = DYMsg(self, @selector(closing));
    goto label_0x308588;

label_0x308558: ;
    r16 = DYMsg(self, @selector(quickIntervals));
    r17 = DYMsg(r16, @selector(setSelectedSegmentIndex:), -1);
    goto label_0x308588;

label_0x308584: ;

label_0x308588: ;
    r18 = DYMsg(self, @selector(startButton));
    r19 = DYMsg(r18, @selector(setEnabled:), 0);
    if (!r1) goto label_0x3085b0;

label_0x3085b0: ;
    r20 = DYMsg(self, @selector(startButton));
    r21 = DYMsg(r20, @selector(isEnabled));
    r22 = DYMsg(self, @selector(startButton));
    r23 = DYMsg(r22, @selector(setAlpha:), 0.45);
    return;

label_0x3084a0: ;
    return;
}

// [0x3085fc..0x3086b8]
- (void)quickIntervalChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(quickIntervals));
    r2 = DYMsg(r1, @selector(selectedSegmentIndex));
    if (((r2 >> 63) & 1)) goto label_0x3086b0;
    r3 = DYMsg(@[@(0x801d50), @(9007199261256542), @(0x801d80), @(9007199261256542), @(0x801db0)], @selector(count));
    if (r2 >= r3) goto label_0x3086b0;
    r4 = DYMsg(@[@(0x801d50), @(9007199261256542), @(0x801d80), @(9007199261256542), @(0x801db0)], @selector(objectAtIndexedSubscript:), r2);
    r5 = DYMsg(r4, @selector(stringValue));
    r6 = DYMsg(self, @selector(intervalField));
    r7 = DYMsg(r6, @selector(setText:), r5);
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(endEditing:), 1);
    DYMsg(self, @selector(intervalChanged));
    return;

label_0x3086b0: ;
    return;
}

// [0x3086b8..0x3086f4]
- (void)setScheduleActive:(BOOL)scheduleActive {
    DYVal r1;
    self->_scheduleActive = scheduleActive;
    r1 = DYMsg(self, @selector(isViewLoaded));
    if (!r1) goto label_0x3086ec;
    DYMsg(self, @selector(updateStatus));
    return;

label_0x3086ec: ;
    return;
}

// [0x3086f4..0x308768]
- (void)updateModeHint {
    DYVal r1, r2, r3, r5, tmp4;
    r1 = DYMsg(self, @selector(sendMode));
    r2 = DYMsg(r1, @selector(selectedSegmentIndex));
    r3 = DYMsg(self, @selector(modeHint));
    tmp4 = ((r2 == 1) ? @"从选中项开始，按列表顺序循环发送全部预选。" : ((r2 == 2) ? DYVal(@"从全部预选中随机发送，多条时不会连续发送同一条。" ) : DYVal(@"仅定时发送选中的一条弹幕。")));
    r5 = DYMsg(r3, @selector(setText:), tmp4);
    return;
}

// [0x308768..0x308808]
- (void)updateStatus {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2;
    r1 = DYMsg(self, @selector(scheduleActive));
    r2 = DYMsg(self, @selector(stopButton));
    r3 = DYMsg(r2, @selector(setHidden:), v2);
    r4 = DYMsg(self, @selector(startButton));
    r5 = DYMsg(self, @selector(scheduleActive));
    r6 = DYMsg(r4, @selector(setTitle:forState:), ((r5 != 0) ? DYVal(@"更新并开始" ) : DYVal(@"开始定时")), 0);
    r7 = DYMsg(self, @selector(scheduleActive));
    r8 = DYMsg(self, @selector(statusLabel));
    r9 = DYMsg(r8, @selector(setText:), ((r7 != 0) ? DYVal(@"已有任务继续运行；修改模式、列表或间隔后，点击“更新并开始”生效。" ) : DYVal(@"首次发送会等待一个完整间隔；离开直播间或进入后台后停止。")));
    return;
}

// [0x308808..0x308830]
- (void)endInput {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(endEditing:), 1);
    return;
}

// [0x308830..0x308a58]
- (void)keyboardChanged:(id)keyboardChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0;
    DYVal v2, v3, v30;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(keyboardChanged, @selector(userInfo));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardFrameEndUserInfoKey));
    r4 = DYMsg(r3, @selector(CGRectValue));
    r5 = DYMsg(r1, @selector(convertRect:fromView:), 0, v3);
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYCallSDK(CGRectIntersection, r7, v30, 0);
    r9 = DYMsg(keyboardChanged, @selector(name));
    r10 = DYMsg(r9, @selector(isEqualToString:), DYVal(UIKeyboardWillHideNotification));
    if ((r10 & 1)) goto label_0x3088f0;
    r11 = DYCallSDK(CGRectIsNull, r10, v30, DYVal(UIKeyboardWillHideNotification));
    if (!r11) goto label_0x3089f8;

label_0x3088f4: ;

label_0x3088fc: ;
    r12 = DYMsg(self, @selector(view));
    r13 = DYMsg(r12, @selector(bounds));
    r14 = DYMsg(self, @selector(view));
    r15 = DYMsg(r14, @selector(safeAreaInsets));
    r16 = DYMsg(self, @selector(view));
    r17 = DYMsg(r16, @selector(safeAreaInsets));
    r18 = DYMsg(self, @selector(scrollBottom));
    r19 = DYMsg(r18, @selector(setConstant:), v2);
    r20 = DYMsg(keyboardChanged, @selector(userInfo));
    r21 = DYMsg(r20, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardAnimationDurationUserInfoKey));
    r22 = DYMsg(r21, @selector(doubleValue));
    r23 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x0, v3);
    return;
    r24 = DYCallSDK(CGRectIsEmpty, keyboardChanged, &local_0x0);
    if ((r24 & 1)) goto label_0x3088f4;
    r25 = DYMsg(self, @selector(view));
    r26 = DYMsg(r25, @selector(bounds));
    r27 = DYCallSDK(CGRectGetMaxY, r26, &local_0x0);
    r28 = DYMsg(self, @selector(view));
    r29 = DYMsg(r28, @selector(safeAreaInsets));
    r30 = DYCallSDK(CGRectGetMinY, r29, &local_0x0);
    goto label_0x3088fc;

label_0x3088f0: ;
label_0x3089f8: ;
    return;
}

// [0x308a58..0x308bd4]
- (void)start {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(self, @selector(closing));
    if ((r1 & 1)) goto label_0x308bcc;
    r2 = DYMsg(self, @selector(readInterval:), (v29 - 0x28));
    if (!r2) goto label_0x308bcc;
    r3 = DYMsg(self, @selector(presets));
    r4 = DYMsg(self, @selector(selectedText));
    r5 = DYMsg(r3, @selector(containsObject:), ((r4 == 0) ? DYVal(@"" ) : DYVal(r4)));
    if (!r5) goto label_0x308bcc;
    r6 = DYMsg(self, @selector(setClosing:), 1);
    r7 = DYMsg(self, @selector(selectedText));
    r8 = DYMsg(self, @selector(sendMode));
    r9 = DYMsg(r8, @selector(selectedSegmentIndex));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r9);
    r11 = hook_or_fn_0x191c70(@"liveTools.sendMode", r10, r9);
    r12 = DYMsg(self, @selector(view));
    r13 = DYMsg(r12, @selector(endEditing:), 1);
    r14 = DYMsg(self, @selector(startAction));
    r15 = DYMsg(self, @selector(setStartAction:), 0);
    r16 = DYMsg(self, @selector(setStopAction:), 0);
    r17 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r16, r10, 0);
    r18 = DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 0, &local_0x0);

label_0x308bcc: ;
    return;
}

// [0x308bd4..0x308c58]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2;
    r1 = DYMsg(self, @selector(closing));
    if (!(r1 & 1)) goto label_0x308bf0;
    return;
    r2 = DYMsg(self, @selector(setClosing:), 1);
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(endEditing:), 1);
    r5 = DYMsg(self, @selector(stopAction));
    r6 = DYMsg(self, @selector(setStartAction:), 0);
    r7 = DYMsg(self, @selector(setStopAction:), 0);
    if (!r5) goto label_0x308c38;
    (r5[0x10])(r5, _cmd, 0);
    return;

label_0x308c38: ;
    r8 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled);
    r9 = DYMsg(self, @selector(dismissViewControllerAnimated:completion:), v2, __global_block_0x309428);
    return;

label_0x308bf0: ;
    return;
}

// [0x308c58..0x308cb8]
- (void)close {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(closing));
    if (!(r1 & 1)) goto label_0x308c74;
    return;
    r2 = DYMsg(self, @selector(setClosing:), 1);
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(endEditing:), 1);
    r5 = DYMsg(self, @selector(setStartAction:), 0);
    r6 = DYMsg(self, @selector(setStopAction:), 0);
    r7 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r6, 0);
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 0, 0);
    return;

label_0x308c74: ;
    return;
}

// [0x308cb8..0x308d08]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveToolsEditorController")), @selector(dealloc));
    return;
}

// [0x308d08..0x308d14]
- (id)initialText {
    return self->_initialText;
}

// [0x308d14..0x308d20]
- (void)setInitialText:(id)initialText {
    self->_initialText = initialText;
    return;
}

// [0x308d20..0x308d2c]
- (double)initialInterval {
    return self->_initialInterval;
}

// [0x308d2c..0x308d38]
- (void)setInitialInterval:(double)initialInterval {
    self->_initialInterval = initialInterval;
    return;
}

// [0x308d38..0x308d44]
- (BOOL)scheduleActive {
    return self->_scheduleActive;
}

// [0x308d44..0x308d50]
- (id /* block */)startAction {
    return self->_startAction;
}

// [0x308d50..0x308d5c]
- (void)setStartAction:(id /* block */)startAction {
    self->_startAction = startAction;
    return;
}

// [0x308d5c..0x308d68]
- (id /* block */)stopAction {
    return self->_stopAction;
}

// [0x308d68..0x308d74]
- (void)setStopAction:(id /* block */)stopAction {
    self->_stopAction = stopAction;
    return;
}

// [0x308d74..0x308d80]
- (id)presets {
    return self->_presets;
}

// [0x308d80..0x308dac]
- (void)setPresets:(id)presets {
    self->_presets = presets;
    return;
}

// [0x308dac..0x308db8]
- (id)selectedText {
    return self->_selectedText;
}

// [0x308db8..0x308dc4]
- (void)setSelectedText:(id)selectedText {
    self->_selectedText = selectedText;
    return;
}

// [0x308dc4..0x308dd0]
- (id)sendMode {
    return self->_sendMode;
}

// [0x308dd0..0x308dfc]
- (void)setSendMode:(id)sendMode {
    self->_sendMode = sendMode;
    return;
}

// [0x308dfc..0x308e08]
- (id)modeHint {
    return self->_modeHint;
}

// [0x308e08..0x308e34]
- (void)setModeHint:(id)modeHint {
    self->_modeHint = modeHint;
    return;
}

// [0x308e34..0x308e40]
- (id)editingText {
    return self->_editingText;
}

// [0x308e40..0x308e4c]
- (void)setEditingText:(id)editingText {
    self->_editingText = editingText;
    return;
}

// [0x308e4c..0x308e58]
- (BOOL)composing {
    return self->_composing;
}

// [0x308e58..0x308e64]
- (void)setComposing:(BOOL)composing {
    self->_composing = composing;
    return;
}

// [0x308e64..0x308e70]
- (BOOL)closing {
    return self->_closing;
}

// [0x308e70..0x308e7c]
- (void)setClosing:(BOOL)closing {
    self->_closing = closing;
    return;
}

// [0x308e7c..0x308e88]
- (id)card {
    return self->_card;
}

// [0x308e88..0x308eb4]
- (void)setCard:(id)card {
    self->_card = card;
    return;
}

// [0x308eb4..0x308ec0]
- (id)scrollView {
    return self->_scrollView;
}

// [0x308ec0..0x308eec]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x308eec..0x308ef8]
- (id)scrollBottom {
    return self->_scrollBottom;
}

// [0x308ef8..0x308f24]
- (void)setScrollBottom:(id)scrollBottom {
    self->_scrollBottom = scrollBottom;
    return;
}

// [0x308f24..0x308f30]
- (id)body {
    return self->_body;
}

// [0x308f30..0x308f5c]
- (void)setBody:(id)body {
    self->_body = body;
    return;
}

// [0x308f5c..0x308f68]
- (id)browser {
    return self->_browser;
}

// [0x308f68..0x308f94]
- (void)setBrowser:(id)browser {
    self->_browser = browser;
    return;
}

// [0x308f94..0x308fa0]
- (id)composer {
    return self->_composer;
}

// [0x308fa0..0x308fcc]
- (void)setComposer:(id)composer {
    self->_composer = composer;
    return;
}

// [0x308fcc..0x308fd8]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x308fd8..0x309004]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x309004..0x309010]
- (id)addButton {
    return self->_addButton;
}

// [0x309010..0x30903c]
- (void)setAddButton:(id)addButton {
    self->_addButton = addButton;
    return;
}

// [0x30903c..0x309048]
- (id)tableView {
    return self->_tableView;
}

// [0x309048..0x309074]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x309074..0x309080]
- (id)tableHeight {
    return self->_tableHeight;
}

// [0x309080..0x3090ac]
- (void)setTableHeight:(id)tableHeight {
    self->_tableHeight = tableHeight;
    return;
}

// [0x3090ac..0x3090b8]
- (id)listLabel {
    return self->_listLabel;
}

// [0x3090b8..0x3090e4]
- (void)setListLabel:(id)listLabel {
    self->_listLabel = listLabel;
    return;
}

// [0x3090e4..0x3090f0]
- (id)editButton {
    return self->_editButton;
}

// [0x3090f0..0x30911c]
- (void)setEditButton:(id)editButton {
    self->_editButton = editButton;
    return;
}

// [0x30911c..0x309128]
- (id)deleteButton {
    return self->_deleteButton;
}

// [0x309128..0x309154]
- (void)setDeleteButton:(id)deleteButton {
    self->_deleteButton = deleteButton;
    return;
}

// [0x309154..0x309160]
- (id)textView {
    return self->_textView;
}

// [0x309160..0x30918c]
- (void)setTextView:(id)textView {
    self->_textView = textView;
    return;
}

// [0x30918c..0x309198]
- (id)placeholder {
    return self->_placeholder;
}

// [0x309198..0x3091c4]
- (void)setPlaceholder:(id)placeholder {
    self->_placeholder = placeholder;
    return;
}

// [0x3091c4..0x3091d0]
- (id)textCount {
    return self->_textCount;
}

// [0x3091d0..0x3091fc]
- (void)setTextCount:(id)textCount {
    self->_textCount = textCount;
    return;
}

// [0x3091fc..0x309208]
- (id)saveButton {
    return self->_saveButton;
}

// [0x309208..0x309234]
- (void)setSaveButton:(id)saveButton {
    self->_saveButton = saveButton;
    return;
}

// [0x309234..0x309240]
- (id)intervalField {
    return self->_intervalField;
}

// [0x309240..0x30926c]
- (void)setIntervalField:(id)intervalField {
    self->_intervalField = intervalField;
    return;
}

// [0x30926c..0x309278]
- (id)quickIntervals {
    return self->_quickIntervals;
}

// [0x309278..0x3092a4]
- (void)setQuickIntervals:(id)quickIntervals {
    self->_quickIntervals = quickIntervals;
    return;
}

// [0x3092a4..0x3092b0]
- (id)intervalHint {
    return self->_intervalHint;
}

// [0x3092b0..0x3092dc]
- (void)setIntervalHint:(id)intervalHint {
    self->_intervalHint = intervalHint;
    return;
}

// [0x3092dc..0x3092e8]
- (id)statusLabel {
    return self->_statusLabel;
}

// [0x3092e8..0x309314]
- (void)setStatusLabel:(id)statusLabel {
    self->_statusLabel = statusLabel;
    return;
}

// [0x309314..0x309320]
- (id)startButton {
    return self->_startButton;
}

// [0x309320..0x30934c]
- (void)setStartButton:(id)startButton {
    self->_startButton = startButton;
    return;
}

// [0x30934c..0x309358]
- (id)stopButton {
    return self->_stopButton;
}

// [0x309358..0x309384]
- (void)setStopButton:(id)stopButton {
    self->_stopButton = stopButton;
    return;
}


@end
