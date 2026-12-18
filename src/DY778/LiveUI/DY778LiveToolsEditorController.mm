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
    r4 = [(id)r3 leaveRoom];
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
    r1 = [NSString stringWithFormat:@"IESLiveAudienceViewController.%@"];
    r2 = [(id)g_data_0x88e940 containsObject:r1];
    if ((r2 & 1)) goto label_0x303f60;
    r3 = DY_SDK_CALL(NSSelectorFromString, arg0, arg1, r1, v30);
    r4 = hook_or_fn_0x302a20(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceViewController"), r3, "v", arg1);
    if (!r4) goto label_0x303f60;
    r5 = [(id)arg0 isEqualToString:@"didCloseRoom:closeType:"];
    r6 = [(id)arg0 isEqualToString:@"viewWillDisappear:"];
    r7 = [(id)arg0 isEqualToString:@"viewDidDisappear:"];
    if ((*arg1) == 64) goto label_0x303ee8;
    if ((*arg1) != 0x42) goto label_0x303f00;
    if (arg1[0x1]) goto label_0x303f00;
    r8 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x88, r3, @"viewDidDisappear:", arg1);
    goto label_0x303f30;

label_0x303ee8: ;
    if (!r8[0x1]) goto label_0x303f70;
    if (r8[0x1] != 0x51) goto label_0x303f00;
    if (!r8[0x2]) goto label_0x303fa8;
    r9 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x10);

label_0x303f30: ;
    r10 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"IESLiveAudienceViewController"), r3, r9, (v8 + 0x18));
    if (!r10) goto label_0x303f54;
    r11 = [(id)g_data_0x88e940 addObject:r1];
    goto label_0x303f58;
    r12 = DY_SDK_CALL(imp_removeBlock, r9, r3, r1, (v8 + 0x18));
    r13 = __Block_object_dispose((v29 - 0x88), 8, r1, (v8 + 0x18));
    return arg0;

label_0x303f70: ;
    r14 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x38);
    goto label_0x303f30;

label_0x303fa8: ;
    r15 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x60);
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
    r3 = [(id)r2 leaveRoom];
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
    r1 = [(id)g_data_0x88e958 addObject:arg0];
    r2 = hook_or_fn_0x2f7764(arg1, arg1, arg0, arg3);
    r3 = [(id)r2 length];
    if (r3) goto label_0x30417c;
    r4 = hook_or_fn_0x2f7764(arg0, arg1, arg0, arg3);

label_0x30417c: ;
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be8a, r4, 3);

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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be88, arg2, arg3);
    if (!arg1) goto label_0x304274;
    if (r1) goto label_0x304274;
    r2 = [[DY778LiveToolsState alloc] initWithOwner:arg0];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be88, r2, 1);
    r4 = [(id)g_data_0x88e948 addObject:r2];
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
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x3042f4;
    r3 = hook_or_fn_0x279a70(arg1, arg2, arg2, arg3);
    goto label_0x3042f8;

label_0x3042f4: ;

label_0x3042f8: ;
    if (arg0[0x28] != 2) goto label_0x304348;
    r4 = hook_or_fn_0x302c44(&local_0x60);

label_0x304348: ;
    if (arg0[0x41] != 1) goto label_0x3043cc;
    r5 = [NSThread isMainThread];
    if (!r5) goto label_0x3043c8;
    r6 = hook_or_fn_0x2fe688(arg1);
    if (!r6) goto label_0x3043c4;
    r7 = [(id)r6 changing];
    if ((r7 & 1)) goto label_0x3043c4;
    r8 = [(id)r6 pending];
    if (!r8) goto label_0x3043a0;

label_0x304398: ;
    goto label_0x3043c4;

label_0x3043a0: ;
    r9 = [(id)r6 currentOwner];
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
    r13 = [(id)r6 currentMember];
    r14 = [(id)arg1 isMovingFromParentViewController];
    if ((r14 & 1)) goto label_0x3044e8;
    r15 = [(id)r13 isMovingFromParentViewController];
    if (!r15) goto label_0x304508;

label_0x3044e8: ;
    r16 = [(id)arg1 viewIfLoaded];
    r17 = [(id)r6 prepareReturnTransitionFromView:r16];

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
    r1 = [arg0[0x20] roomID];
    if (!r1) goto label_0x30458c;
    goto label_0x3045a0;

label_0x30458c: ;
    r2 = [arg0[0x20] preservedIdentityRoomID];
    r3 = [arg0[0x28] length];
    if (!r3) goto label_0x3045c0;
    r4 = [(id)r2 length];
    if (!r4) goto label_0x3045c0;
    r5 = [arg0[0x28] isEqualToString:r2];
    if (!r5) goto label_0x3045c8;

label_0x3045c0: ;
    r6 = [arg0[0x20] closeRoomKeepingIdentity];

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
    r3 = [(id)g_data_0x88e5f0 route];
    if (!r3) goto label_0x3046a4;
    r4 = [(id)g_data_0x88e5f0 route];
    r5 = [(id)r4 sourceExited];
    if ((r5 & 1)) goto label_0x30469c;
    r6 = [(id)g_data_0x88e5f0 source];
    if (r6 == v21) goto label_0x304860;
    if (v22) goto label_0x3046b8;

label_0x3046b8: ;
    if (v9 != 3) goto label_0x3048ec;
    r7 = [NSThread isMainThread];
    if (!arg0[0x20]) goto label_0x3048e4;
    if (!r7) goto label_0x3048e4;
    r8 = hook_or_fn_0x2fc630(arg0[0x20], @"roomAisle");
    if (!r8) goto label_0x304710;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, r8, 0x88be87);
    goto label_0x304714;

label_0x304710: ;

label_0x304714: ;
    r10 = [DY778RoomHistory class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r10);
    if (!(r11 & 1)) goto label_0x3048dc;
    r12 = [0 changing];
    if ((r12 & 1)) goto label_0x3048dc;
    r13 = hook_or_fn_0x2fc630(r8, @"roomContext");
    r14 = hook_or_fn_0x2f751c(r13, @"forbidEnter");
    r15 = [(id)r14 boolValue];
    if (!(r15 & 1)) goto label_0x304844;
    r16 = [arg0[0x20] navigationController];
    r17 = hook_or_fn_0x2fc878(arg0[0x20], r16);
    if (!r17) goto label_0x30483c;
    r18 = [(id)r16 topViewController];
    if (r18 != r17) goto label_0x30483c;
    r19 = [0 setChanging:1];
    r20 = hook_or_fn_0x2fbf74(arg0[0x20], r17, 1);
    r21 = [(id)r16 viewControllers];
    r22 = [(id)r21 indexOfObjectIdenticalTo:r17];
    if (!r20) goto label_0x304830;
    if (r22 == 9223372036854775807) goto label_0x304830;
    if (!r22) goto label_0x304830;
    r23 = [(id)r16 viewControllers];
    r24 = [(id)r23 subarrayWithRange:0];
    r25 = [(id)r16 setViewControllers:r24 animated:0];
    r26 = [0 setChanging:0];
    goto label_0x3048d8;

label_0x304844: ;
    r27 = [0 pending];
    if (!r27) goto label_0x30489c;
    goto label_0x3048c0;

label_0x304860: ;
    r28 = [0 room];
    r29 = [(id)r28 isEqual:r23];
    if (!r29) goto label_0x3046a4;
    r30 = [0 cancel];
    goto label_0x3046a4;

label_0x30489c: ;
    r31 = [0 currentOwner];
    if (r31 != arg0[0x20]) goto label_0x3048c0;
    r32 = [0 finishTransitionAnimated:0];

label_0x3048c0: ;
    r33 = [0 pending];
    r34 = [(id)r33 check];

label_0x3048ec: ;
    if ((v8 - 1) hi 4) goto label_0x304954;
    return ((0x304910 + (0x5c22f0[(v8 - 1)] << 2)))();
    r35 = [(id)r1 activate];
    goto label_0x304954;
    r36 = [(id)r1 refreshAfterLayout];
    goto label_0x304954;
    r37 = [(id)r1 enterRoom:arg0[0x30]];
    goto label_0x304954;
    r38 = [(id)r1 temporarilyDisappear];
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
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x304a4c;
    r3 = hook_or_fn_0x2f7764(arg0, r1, arg2, arg3);
    r4 = hook_or_fn_0x2dad14(r3, r1, arg2, arg3);
    if ((r4 & 1)) goto label_0x3049cc;
    r5 = hook_or_fn_0x2db9dc(r3, r1, arg2, arg3);
    if (!r5) goto label_0x304a58;
    r6 = hook_or_fn_0x191df0(r5, r1, arg2, arg3);
    r7 = [(id)r6 length];
    if (!r7) goto label_0x304a58;
    r8 = [(id)arg0 mutableCopy];
    r9 = [NSNumber numberWithInt:arg2];
    r10 = [(id)r8 setObject:r9 forKeyedSubscript:@"is_login"];
    r11 = [(id)r8 objectForKeyedSubscript:@"isLogin"];
    if (!r11) goto label_0x304a60;
    r12 = [NSNumber numberWithInt:@"isLogin"];
    r13 = [(id)r8 setObject:r12 forKeyedSubscript:@"isLogin"];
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
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x88e948 = r1;
    r2 = [NSHashTable weakObjectsHashTable];
    g_data_0x88e958 = r2;
    r3 = [NSMutableSet set];
    g_data_0x88e940 = r3;
    r4 = NSNotificationCenter.defaultCenter;
    r5 = [NSOperationQueue mainQueue];
    r6 = [(id)r4 addObserverForName:@"DYInsSparkPreferencesChangedNotification" object:0 queue:r5 usingBlock:__global_block_0x304c08];
    r7 = NSNotificationCenter.defaultCenter;
    r8 = [NSOperationQueue mainQueue];
    r9 = [(id)r7 addObserverForName:(*UIApplicationWillResignActiveNotification) object:0 queue:r8 usingBlock:__global_block_0x304b74];
    return r7;
}

// [0x304b74..0x304c08] // GlobalBlock struct @ 0x746db8
DYVal __global_block_invoke_0x304b74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88e948 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x304bf0;

label_0x304ba8: ;
    if ((*v8) == g_data_0x88e000) goto label_0x304bb8;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] stopSchedule];
    r5 = [(*v8)[0] owner];
    r6 = hook_or_fn_0x2dbb6c(r5);
    if ((0 + 1) < r2) goto label_0x304bac;
    r7 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x304ba8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x304c04;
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
    r1 = [(id)arg1 userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:@"key"];
    r3 = [(id)r2 hasPrefix:@"liveAnalysis."];
    if ((r3 & 1)) goto label_0x304c74;
    r4 = [(id)r2 hasPrefix:@"livePK."];
    if (!r4) goto label_0x304d34;
    r5 = [(id)g_data_0x88e948 allObjects];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r6) goto label_0x304d14;

label_0x304c98: ;
    if ((*v8) == g_data_0x88e000) goto label_0x304ca8;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [(*v8)[0] owner];
    r9 = [(*v8)[0] active];
    if (!r9) goto label_0x304ce8;
    r10 = [(*v8)[0] roomID];
    goto label_0x304cec;

label_0x304ce8: ;

label_0x304cec: ;
    r11 = hook_or_fn_0x278904(r8);
    if (!r9) goto label_0x304cfc;
    if ((0 + 1) < r6) goto label_0x304c9c;
    r12 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r12) goto label_0x304c98;
    if ((*stack_chk_guard) != v8) goto label_0x304da0;
    return arg1;
    r13 = [(id)r2 length];
    if (!r13) goto label_0x304d4c;
    r14 = [(id)r2 hasPrefix:@"liveTools."];
    if (!r14) goto label_0x304d18;
    r15 = [(id)g_data_0x88e948 allObjects];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r16) goto label_0x304d14;

label_0x304d70: ;
    if ((*v8) == g_data_0x88e000) goto label_0x304d80;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r18 = [(*v8)[0] refresh];
    if ((0 + 1) < r16) goto label_0x304d74;
    r19 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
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
    r1 = [(id)g_data_0x88e948 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x304e58;

label_0x304ddc: ;
    if ((*v8) == g_data_0x88e000) goto label_0x304dec;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] owner];
    r5 = [(*v8)[0] active];
    if (!r5) goto label_0x304e28;
    r6 = [(*v8)[0] roomID];
    goto label_0x304e2c;

label_0x304e28: ;

label_0x304e2c: ;
    r7 = hook_or_fn_0x278904(r4);
    if (!r5) goto label_0x304e3c;
    r8 = [(*v8)[0] refresh];
    if ((0 + 1) < r2) goto label_0x304de0;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x304ddc;
    if ((*stack_chk_guard) != v8) goto label_0x304e6c;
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
    r1 = [arg0[0x20] view];
    r2 = [(id)r1 layoutIfNeeded];
    if (!(arg0[0x28] & 1)) goto label_0x3094a4;
    return r1;

label_0x3094a4: ;
    r3 = [arg0[0x20] composing];
    if (!(r3 & 1)) goto label_0x3094c4;
    r4 = [arg0[0x20] textView];
    goto label_0x3094d0;

label_0x3094c4: ;
    r5 = [(id)v0 intervalField];
    r6 = [(id)r5 bounds];
    r7 = [arg0[0x20] scrollView];
    r8 = [(id)r5 convertRect:r7 toView:v3];
    r9 = [arg0[0x20] scrollView];
    r10 = DY_SDK_CALL(CGRectInset, r9, r7);
    r11 = [(id)r9 scrollRectToVisible:0 animated:v3];
    return r5;

label_0x3094d0: ;
    return (DYVal)DYVal();
}

// [0x309534..0x3095dc]
DYVal hook_or_fn_0x309534(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!*(arg0 + 0x28)) goto label_0x3095d0;
    r1 = [(id)*(arg0 + 0x28) closing];
    if ((r1 & 1)) goto label_0x3095d0;
    r2 = [(id)*(arg0 + 0x28) presets];
    r3 = [(id)r2 removeObject:arg0[0x20]];
    r4 = [(id)*(arg0 + 0x28) selectedText];
    r5 = [(id)r4 isEqualToString:arg0[0x20]];
    if (!r5) goto label_0x3095c0;
    r6 = [(id)*(arg0 + 0x28) presets];
    r7 = [(id)r6 firstObject];
    r8 = [(id)*(arg0 + 0x28) setSelectedText:r7];

label_0x3095c0: ;
    r9 = [(id)*(arg0 + 0x28) persistPresets];
    r10 = [(id)*(arg0 + 0x28) reloadPresets];

label_0x3095d0: ;
    return *(arg0 + 0x28);
}

// [0x3095dc..0x309670] // Refs: NSString
DYVal hook_or_fn_0x3095dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x30964c;
    r3 = [(id)arg0 length];
    if (0 >= r3) goto label_0x309628;
    if (0 hi 0x77) goto label_0x309628;
    r4 = [(id)arg0 rangeOfComposedCharacterSequenceAtIndex:0];
    goto label_0x309600;
    r5 = [(id)arg0 length];
    if ((r4 + r1) >= r5) goto label_0x309658;
    r6 = [(id)arg0 substringToIndex:(r4 + r1)];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3096d0;
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)arg0 stringByTrimmingCharactersInSet:r3];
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
    r1 = [NSMutableArray array];
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, arg2, v30);
    if (!(r3 & 1)) goto label_0x3097a4;
    r4 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r4) goto label_0x3097a0;

label_0x309748: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x309758;
    r5 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r6 = hook_or_fn_0x309670((*v8)[0]);
    r7 = [(id)r6 length];
    if (!r7) goto label_0x30977c;
    r8 = [(id)r1 containsObject:r6];
    if ((r8 & 1)) goto label_0x30977c;
    r9 = [(id)r1 addObject:r6];
    r10 = [(id)r1 count];
    if (r10 == 50) goto label_0x3097a0;
    if ((0 + 1) < r4) goto label_0x30974c;
    r11 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r11) goto label_0x309748;

label_0x3097a4: ;
    if (!(arg2 & 1)) goto label_0x3097b4;
    goto label_0x3097c8;

label_0x3097b4: ;
    r12 = hook_or_fn_0x309670(arg1);
    r13 = [(id)r12 length];
    if (!r13) goto label_0x3097ec;
    r14 = [(id)r1 count];
    if (r14 hi 49) goto label_0x3097ec;
    r15 = [(id)r1 containsObject:r12];
    if ((r15 & 1)) goto label_0x3097ec;
    r16 = [(id)r1 addObject:r12];

label_0x3097ec: ;
    r17 = [NSArray arrayWithArray:r1];
    if ((*stack_chk_guard) != v8) goto label_0x309824;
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
    r3 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, "@", "");
    r4 = objc_msgSend(arg0, r3, "@");
    goto label_0x3098a8;
    if (r3 != 1) goto label_0x3098c0;
    r5 = DY_SDK_CALL(objc_begin_catch, r4, r3, "@", "");
    r6 = DY_SDK_CALL(objc_end_catch, r5, r3, "@", "");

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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3098f4;
    goto label_0x309928;

label_0x3098f4: ;
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3);
    if (!(r4 & 1)) goto label_0x309920;
    r5 = [(id)arg0 stringValue];
    goto label_0x309928;

label_0x309920: ;
    return @"";

label_0x309928: ;
    return (DYVal)DYVal();
}

// [0x309938..0x3099f4] // Refs: NSAttributedString, NSCharacterSet
DYVal hook_or_fn_0x309938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [NSAttributedString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x309978;
    r3 = [(id)arg0 string];
    goto label_0x309988;

label_0x309978: ;
    r4 = hook_or_fn_0x3098c4(arg0);
    r5 = [(id)r4 length];
    if (!r5) goto label_0x3099dc;
    r6 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r7 = [(id)r4 componentsSeparatedByCharactersInSet:r6];
    r8 = [(id)r7 componentsJoinedByString:@""];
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
    r1 = [UILabel new];
    r2 = [(id)r1 setText:label];
    r3 = [UIFont preferredFontForTextStyle:style];
    r4 = [(id)r1 setFont:r3];
    r5 = [(id)r1 setAdjustsFontForContentSizeCategory:1];
    r6 = [(id)r1 setTextColor:color];
    r7 = [(id)r1 setNumberOfLines:0];
    return r1;
}

// [0x304ef0..0x304f50]
- (id)stack:(id)stack vertical:(BOOL)vertical {
    DYVal r1, r2, r3, r4;
    r1 = [[UIStackView alloc] initWithArrangedSubviews:stack];
    r2 = [(id)r1 setAxis:vertical];
    r3 = [(id)r1 setSpacing:vertical];
    r4 = [(id)r1 setAlignment:0];
    return r1;
}

// [0x304f50..0x3050e8]
- (id)button:(id)button primary:(BOOL)primary action:(SEL)action {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v0;
    r1 = [UIButton buttonWithType:1];
    r2 = [(id)r1 setTitle:button forState:0];
    if (!primary) goto label_0x304fb8;
    r3 = [DAITheme monoAccentFg];
    goto label_0x304fc4;

label_0x304fb8: ;
    r4 = [(id)v0 monoAccentBg];
    r5 = [(id)r1 setTitleColor:r4 forState:0];
    r6 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleSubheadline)];
    r7 = [(id)r1 titleLabel];
    r8 = [(id)r7 setFont:r6];
    r9 = [(id)r1 titleLabel];
    r10 = [(id)r9 setAdjustsFontForContentSizeCategory:1];
    r11 = [(id)r1 titleLabel];
    r12 = [(id)r11 setAdjustsFontSizeToFitWidth:1];
    if (!primary) goto label_0x305054;
    r13 = [DAITheme monoAccentBg];
    goto label_0x305064;
    r14 = [UIColor secondarySystemBackgroundColor];
    r15 = [(id)r1 setBackgroundColor:r14];
    r16 = [(id)r1 layer];
    r17 = [(id)r16 setCornerRadius:12];
    r18 = [(id)r1 setContentEdgeInsets:r14];
    r19 = [(id)r1 heightAnchor];
    r20 = [(id)r19 constraintGreaterThanOrEqualToConstant:r14];
    r21 = [(id)r20 setPriority:r14];
    r22 = [(id)r20 setActive:1];
    r23 = [(id)r1 addTarget:self action:action forControlEvents:64];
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
    r1 = [super viewDidLoad];
    r2 = hook_or_fn_0x192208(r1, @selector(viewDidLoad));
    r3 = [self setOverrideUserInterfaceStyle:r2];
    r4 = [UIColor blackColor];
    r5 = [(id)r4 colorWithAlphaComponent:r2];
    r6 = [self view];
    r7 = [(id)r6 setBackgroundColor:r5];
    r8 = [self view];
    r9 = [(id)r8 setAccessibilityViewIsModal:1];
    r10 = NSUserDefaults.standardUserDefaults;
    r11 = [(id)r10 objectForKey:@"liveTools.presets"];
    r12 = hook_or_fn_0x191bfc(@"liveTools.text", @selector(viewDidLoad), @"liveTools.presets");
    r13 = hook_or_fn_0x190cc4(@"liveTools.presetsMigrated", @selector(viewDidLoad), @"liveTools.presets");
    r14 = hook_or_fn_0x3096e8(r11, r12, r13);
    r15 = [(id)r14 mutableCopy];
    r16 = [self setPresets:r15];
    r17 = hook_or_fn_0x191bfc(@"liveTools.selectedText", r12, r15);
    r18 = [self scheduleActive];
    if (!(r18 & 1)) goto label_0x305254;
    r19 = [self initialText];
    goto label_0x305258;

label_0x305258: ;
    r20 = [self presets];
    r21 = [(id)r20 containsObject:((r19 == 0) ? @"" : r19)];
    if (!(r21 & 1)) goto label_0x305298;
    goto label_0x30530c;

label_0x305298: ;
    r22 = [self presets];
    r23 = [self initialText];
    r24 = [(id)r22 containsObject:((r23 == 0) ? 0 : r23)];
    if (!r24) goto label_0x3052e4;
    r25 = [self initialText];
    goto label_0x305308;

label_0x3052e4: ;
    r26 = [self presets];
    r27 = [(id)r26 firstObject];

label_0x305308: ;
    r28 = [self setSelectedText:r27];
    if (0) goto label_0x3060b0;
    if (r24) goto label_0x3060bc;

label_0x30531c: ;
    if ((r21 & 1)) goto label_0x305328;
    r29 = [self persistPresets];
    r30 = [UIScrollView new];
    r31 = [self setScrollView:r30];
    r32 = [self scrollView];
    r33 = [(id)r32 setTranslatesAutoresizingMaskIntoConstraints:0];
    r34 = [self scrollView];
    r35 = [(id)r34 setKeyboardDismissMode:2];
    r36 = [self scrollView];
    r37 = [(id)r36 setAlwaysBounceVertical:0];
    r38 = [self view];
    r39 = [self scrollView];
    r40 = [(id)r38 addSubview:r39];
    r41 = [self scrollView];
    r42 = [(id)r41 bottomAnchor];
    r43 = [self view];
    r44 = [(id)r43 safeAreaLayoutGuide];
    r45 = [(id)r44 bottomAnchor];
    r46 = [(id)r42 constraintEqualToAnchor:r45];
    r47 = [self setScrollBottom:r46];
    r48 = [UIView new];
    r49 = [(id)r48 setTranslatesAutoresizingMaskIntoConstraints:0];
    r50 = [self scrollView];
    r51 = [(id)r50 addSubview:r48];
    r52 = [UIView new];
    r53 = [self setCard:r52];
    r54 = [self card];
    r55 = [(id)r54 setTranslatesAutoresizingMaskIntoConstraints:0];
    r56 = [UIColor systemBackgroundColor];
    r57 = [self card];
    r58 = [(id)r57 setBackgroundColor:r56];
    r59 = [self card];
    r60 = [(id)r59 layer];
    r61 = [(id)r60 setCornerRadius:20];
    r62 = [self card];
    r63 = [(id)r48 addSubview:r62];
    r64 = [self card];
    r65 = [(id)r64 widthAnchor];
    r66 = [(id)r48 widthAnchor];
    r67 = [(id)r65 constraintEqualToAnchor:r66 constant:v3];
    r68 = [(id)r67 setPriority:r66];
    r69 = [self scrollView];
    r70 = [(id)r69 topAnchor];
    r71 = [self view];
    r72 = [(id)r71 safeAreaLayoutGuide];
    r73 = [(id)r72 topAnchor];
    r74 = [(id)r70 constraintEqualToAnchor:r73];
    r75 = [self scrollView];
    r76 = [(id)r75 leadingAnchor];
    r77 = [self view];
    r78 = [(id)r77 safeAreaLayoutGuide];
    r79 = [(id)r78 leadingAnchor];
    r80 = [(id)r76 constraintEqualToAnchor:r79];
    r81 = [self scrollView];
    r82 = [(id)r81 trailingAnchor];
    r83 = [self view];
    r84 = [(id)r83 safeAreaLayoutGuide];
    r85 = [(id)r84 trailingAnchor];
    r86 = [(id)r82 constraintEqualToAnchor:r85];
    r87 = [self scrollBottom];
    r88 = [(id)r48 topAnchor];
    r89 = [self scrollView];
    r90 = [(id)r89 contentLayoutGuide];
    r91 = [(id)r90 topAnchor];
    r92 = [(id)r88 constraintEqualToAnchor:r91];
    r93 = [(id)r48 bottomAnchor];
    r94 = [self scrollView];
    r95 = [(id)r94 contentLayoutGuide];
    r96 = [(id)r95 bottomAnchor];
    r97 = [(id)r93 constraintEqualToAnchor:r96];
    r98 = [(id)r48 leadingAnchor];
    r99 = [self scrollView];
    r100 = [(id)r99 contentLayoutGuide];
    r101 = [(id)r100 leadingAnchor];
    r102 = [(id)r98 constraintEqualToAnchor:r101];
    r103 = [(id)r48 trailingAnchor];
    r104 = [self scrollView];
    r105 = [(id)r104 contentLayoutGuide];
    r106 = [(id)r105 trailingAnchor];
    r107 = [(id)r103 constraintEqualToAnchor:r106];
    r108 = [(id)r48 widthAnchor];
    r109 = [self scrollView];
    r110 = [(id)r109 frameLayoutGuide];
    r111 = [(id)r110 widthAnchor];
    r112 = [(id)r108 constraintEqualToAnchor:r111];
    r113 = [(id)r48 heightAnchor];
    r114 = [self scrollView];
    r115 = [(id)r114 frameLayoutGuide];
    r116 = [(id)r115 heightAnchor];
    r117 = [(id)r113 constraintGreaterThanOrEqualToAnchor:r116];
    r118 = [self card];
    r119 = [(id)r118 widthAnchor];
    r120 = [(id)r119 constraintLessThanOrEqualToConstant:r116];
    r121 = [self card];
    r122 = [(id)r121 centerXAnchor];
    r123 = [(id)r48 centerXAnchor];
    r124 = [(id)r122 constraintEqualToAnchor:r123];
    r125 = [self card];
    r126 = [(id)r125 centerYAnchor];
    r127 = [(id)r48 centerYAnchor];
    r128 = [(id)r126 constraintEqualToAnchor:r127];
    r129 = [self card];
    r130 = [(id)r129 topAnchor];
    r131 = [(id)r48 topAnchor];
    r132 = [(id)r130 constraintGreaterThanOrEqualToAnchor:r131 constant:v3];
    r133 = [self card];
    r134 = [(id)r133 bottomAnchor];
    r135 = [(id)r48 bottomAnchor];
    r136 = [(id)r134 constraintLessThanOrEqualToAnchor:r135 constant:v3];
    r137 = [NSArray arrayWithObjects:(v29 - 0xf0) count:16];
    r138 = [NSLayoutConstraint activateConstraints:r137];
    r139 = [UIColor labelColor];
    r140 = [self label:@"定时发送弹幕" style:(*UIFontTextStyleHeadline) color:r139];
    r141 = [self setTitleLabel:r140];
    r142 = [self titleLabel];
    r143 = [(id)r142 accessibilityTraits];
    r144 = [(id)r142 setAccessibilityTraits:r140];
    r145 = [self button:@"" primary:0 action:@selector(addPreset)];
    r146 = [self setAddButton:r145];
    r147 = [self addButton];
    r148 = [UIImage systemImageNamed:@"plus"];
    r149 = [(id)r147 setImage:r148 forState:0];
    r150 = [self addButton];
    r151 = [(id)r150 setAccessibilityLabel:@"添加预选弹幕"];
    r152 = [self addButton];
    r153 = [(id)r152 widthAnchor];
    r154 = [(id)r153 constraintEqualToConstant:@"添加预选弹幕"];
    r155 = [(id)r154 setPriority:@"添加预选弹幕"];
    r156 = [(id)r154 setActive:1];
    r157 = [self titleLabel];
    r158 = [self addButton];
    r159 = [NSArray arrayWithObjects:(v29 - 0x100) count:2];
    r160 = [self stack:r159 vertical:0];
    r161 = [(id)r160 setAlignment:3];
    r162 = [self makeBrowser];
    r163 = [self setBrowser:r162];
    r164 = [self makeComposer];
    r165 = [self setComposer:r164];
    r166 = [self browser];
    r167 = [NSArray arrayWithObjects:&local_0x250 count:2];
    r168 = [self stack:r167 vertical:1];
    r169 = [self setBody:r168];
    r170 = [(id)r168 setTranslatesAutoresizingMaskIntoConstraints:0];
    r171 = [self card];
    r172 = [(id)r171 addSubview:r168];
    r173 = [(id)r168 topAnchor];
    r174 = [self card];
    r175 = [(id)r174 topAnchor];
    r176 = [(id)r173 constraintEqualToAnchor:r175 constant:1];
    r177 = [(id)r168 bottomAnchor];
    r178 = [self card];
    r179 = [(id)r178 bottomAnchor];
    r180 = [(id)r177 constraintEqualToAnchor:r179 constant:1];
    r181 = [(id)r168 leadingAnchor];
    r182 = [self card];
    r183 = [(id)r182 leadingAnchor];
    r184 = [(id)r181 constraintEqualToAnchor:r183 constant:1];
    r185 = [(id)r168 trailingAnchor];
    r186 = [self card];
    r187 = [(id)r186 trailingAnchor];
    r188 = [(id)r185 constraintEqualToAnchor:r187 constant:1];
    r189 = [NSArray arrayWithObjects:&local_0x230 count:4];
    r190 = [NSLayoutConstraint activateConstraints:r189];
    r191 = NSNotificationCenter.defaultCenter;
    r192 = [(id)r191 addObserver:self selector:@selector(keyboardChanged:) name:(*UIKeyboardWillChangeFrameNotification) object:0];
    r193 = NSNotificationCenter.defaultCenter;
    r194 = [(id)r193 addObserver:self selector:@selector(keyboardChanged:) name:(*UIKeyboardWillHideNotification) object:0];
    r195 = [self reloadPresets];
    r196 = [self updateStatus];
    if ((*stack_chk_guard) != UIKeyboardWillHideNotification) goto label_0x3060c8;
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
    r1 = [[UISegmentedControl alloc] initWithItems:@[@"单条重复", @"顺序循环", @"随机发送"]];
    r2 = [self setSendMode:r1];
    r3 = [self sendMode];
    r4 = [(id)r3 setAccessibilityLabel:@"定时弹幕发送模式"];
    r5 = [DAITheme monoAccentBg];
    r6 = [self sendMode];
    r7 = [(id)r6 setSelectedSegmentTintColor:r5];
    r8 = [self sendMode];
    r9 = [DAITheme monoAccentFg];
    r10 = [NSDictionary dictionaryWithObjects:(v29 - 0x78) forKeys:(v29 - 0x80) count:1];
    r11 = [(id)r8 setTitleTextAttributes:r10 forState:4];
    r12 = hook_or_fn_0x191ba4(@"liveTools.sendMode", v30, r10, 4);
    r13 = [self sendMode];
    r14 = [(id)r13 setSelectedSegmentIndex:((@selector(iconOnlyMode) < 3) ? @selector(iconOnlyMode) : 0)];
    r15 = [self sendMode];
    r16 = [(id)r15 addTarget:self action:@selector(updateModeHint) forControlEvents:0x1000];
    r17 = [UIColor secondaryLabelColor];
    r18 = [self label:@"" style:(*UIFontTextStyleFootnote) color:r17];
    r19 = [self setModeHint:r18];
    r20 = [self updateModeHint];
    r21 = [UIColor labelColor];
    r22 = [self label:@"预选弹幕" style:(*UIFontTextStyleSubheadline) color:r21];
    r23 = [self setListLabel:r22];
    r24 = [self button:@"编辑" primary:0 action:@selector(editSelected)];
    r25 = [self setEditButton:r24];
    r26 = [self button:@"删除" primary:0 action:@selector(deleteSelected)];
    r27 = [self setDeleteButton:r26];
    r28 = [self deleteButton];
    r29 = [UIColor systemRedColor];
    r30 = [(id)r28 setTitleColor:r29 forState:0];
    r31 = [self editButton];
    r32 = [(id)r31 widthAnchor];
    r33 = [(id)r32 constraintEqualToConstant:r29];
    r34 = [(id)r33 setActive:1];
    r35 = [self deleteButton];
    r36 = [(id)r35 widthAnchor];
    r37 = [(id)r36 constraintEqualToConstant:1];
    r38 = [(id)r37 setActive:1];
    r39 = [self listLabel];
    r40 = [self editButton];
    r41 = [self deleteButton];
    r42 = [NSArray arrayWithObjects:(v29 - 0x98) count:3];
    r43 = [self stack:r42 vertical:0];
    r44 = [(id)r43 setAlignment:3];
    r45 = [[UITableView alloc] initWithFrame:0 style:0];
    r46 = [self setTableView:r45];
    r47 = [self tableView];
    r48 = [(id)r47 setDataSource:self];
    r49 = [self tableView];
    r50 = [(id)r49 setDelegate:self];
    r51 = [self tableView];
    r52 = [(id)r51 setRowHeight:self];
    r53 = [self tableView];
    r54 = [(id)r53 setEstimatedRowHeight:self];
    r55 = [UIColor secondarySystemBackgroundColor];
    r56 = [self tableView];
    r57 = [(id)r56 setBackgroundColor:r55];
    r58 = [self tableView];
    r59 = [(id)r58 layer];
    r60 = [(id)r59 setCornerRadius:12];
    r61 = [self tableView];
    r62 = [(id)r61 setClipsToBounds:1];
    r63 = [UIView new];
    r64 = [self tableView];
    r65 = [(id)r64 setTableFooterView:r63];
    r66 = [DAITheme monoAccentBg];
    r67 = [self tableView];
    r68 = [(id)r67 setTintColor:r66];
    r69 = [self tableView];
    r70 = [(id)r69 setAccessibilityLabel:@"预选弹幕列表"];
    r71 = [self tableView];
    r72 = [(id)r71 heightAnchor];
    r73 = [(id)r72 constraintEqualToConstant:@"预选弹幕列表"];
    r74 = [self setTableHeight:r73];
    r75 = [self tableHeight];
    r76 = [(id)r75 setPriority:r73];
    r77 = [self tableHeight];
    r78 = [(id)r77 setActive:1];
    r79 = [UIColor labelColor];
    r80 = [self label:@"发送间隔" style:(*UIFontTextStyleSubheadline) color:r79];
    r81 = [UITextField new];
    r82 = [self setIntervalField:r81];
    r83 = [self initialInterval];
    r84 = [NSString stringWithFormat:@"%.0f"];
    r85 = [self intervalField];
    r86 = [(id)r85 setText:r84];
    r87 = [self intervalField];
    r88 = [(id)r87 setPlaceholder:@"10"];
    r89 = [self intervalField];
    r90 = [(id)r89 setKeyboardType:4];
    r91 = [self intervalField];
    r92 = [(id)r91 setBorderStyle:3];
    r93 = [self intervalField];
    r94 = [(id)r93 setTextAlignment:1];
    r95 = [UIColor labelColor];
    r96 = [self intervalField];
    r97 = [(id)r96 setTextColor:r95];
    r98 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleBody)];
    r99 = [self intervalField];
    r100 = [(id)r99 setFont:r98];
    r101 = [self intervalField];
    r102 = [(id)r101 setAccessibilityLabel:@"自定义发送间隔，3 到 600 秒"];
    r103 = [self intervalField];
    r104 = [(id)r103 widthAnchor];
    r105 = [(id)r104 constraintEqualToConstant:@"自定义发送间隔，3 到 600 秒"];
    r106 = [(id)r105 setActive:1];
    r107 = [self intervalField];
    r108 = [(id)r107 heightAnchor];
    r109 = [(id)r108 constraintGreaterThanOrEqualToConstant:1];
    r110 = [(id)r109 setActive:1];
    r111 = [self intervalField];
    r112 = [(id)r111 addTarget:self action:@selector(intervalChanged) forControlEvents:0x20000];
    r113 = [[UIToolbar alloc] initWithFrame:CGRectMake(0.0, 0.0, 320, d3)];
    r114 = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:5 target:0 action:0];
    r115 = [[UIBarButtonItem alloc] initWithTitle:@"完成" style:2 target:self action:@selector(endInput)];
    r116 = [NSArray arrayWithObjects:(v29 - 0xa8) count:2];
    r117 = [(id)r113 setItems:r116];
    r118 = [self intervalField];
    r119 = [(id)r118 setInputAccessoryView:r113];
    r120 = [UIColor secondaryLabelColor];
    r121 = [self label:@"秒" style:(*UIFontTextStyleSubheadline) color:r120];
    r122 = [(id)r121 setContentHuggingPriority:0 forAxis:(*UIFontTextStyleSubheadline)];
    r123 = [self intervalField];
    r124 = [NSArray arrayWithObjects:&local_0xc0 count:3];
    r125 = [self stack:r124 vertical:0];
    r126 = [(id)r125 setAlignment:3];
    r127 = [[UISegmentedControl alloc] initWithItems:@[@"10 秒", @"30 秒", @"60 秒", @"300 秒", @"600 秒"]];
    r128 = [self setQuickIntervals:r127];
    r129 = [DAITheme monoAccentBg];
    r130 = [self quickIntervals];
    r131 = [(id)r130 setSelectedSegmentTintColor:r129];
    r132 = [self quickIntervals];
    r133 = [DAITheme monoAccentFg];
    r134 = [NSDictionary dictionaryWithObjects:&local_0xb8 forKeys:&local_0xb0 count:1];
    r135 = [(id)r132 setTitleTextAttributes:r134 forState:4];
    r136 = [self quickIntervals];
    r137 = [(id)r136 addTarget:self action:@selector(quickIntervalChanged) forControlEvents:0x1000];
    r138 = [self quickIntervals];
    r139 = [(id)r138 setAccessibilityLabel:@"常用发送间隔"];
    r140 = [UIColor secondaryLabelColor];
    r141 = [self label:@"" style:(*UIFontTextStyleFootnote) color:r140];
    r142 = [self setIntervalHint:r141];
    r143 = [UIColor systemRedColor];
    r144 = [self label:@"注意抖音风控\n频繁或重复发送可能被限制，无法保证每次正常发送。建议延长发送间隔。" style:(*UIFontTextStyleFootnote) color:r143];
    r145 = [NSArray arrayWithObjects:&local_0xa8 count:1];
    r146 = [self stack:r145 vertical:1];
    r147 = [UIColor systemRedColor];
    r148 = [(id)r147 colorWithAlphaComponent:r145];
    r149 = [(id)r146 setBackgroundColor:r148];
    r150 = [(id)r146 layer];
    r151 = [(id)r150 setCornerRadius:10];
    r152 = [(id)r146 setLayoutMarginsRelativeArrangement:1];
    r153 = [(id)r146 setLayoutMargins:1];
    r154 = [UIColor secondaryLabelColor];
    r155 = [self label:@"" style:(*UIFontTextStyleFootnote) color:r154];
    r156 = [self setStatusLabel:r155];
    r157 = [self button:@"关闭" primary:0 action:@selector(close)];
    r158 = [self button:@"停止" primary:0 action:@selector(stop)];
    r159 = [self setStopButton:r158];
    r160 = [self stopButton];
    r161 = [UIColor systemRedColor];
    r162 = [(id)r160 setTitleColor:r161 forState:0];
    r163 = [self button:@"开始定时" primary:1 action:@selector(start)];
    r164 = [self setStartButton:r163];
    r165 = [self stopButton];
    r166 = [self startButton];
    r167 = [NSArray arrayWithObjects:&local_0x90 count:3];
    r168 = [self stack:r167 vertical:0];
    r169 = [(id)r168 setDistribution:1];
    r170 = [self sendMode];
    r171 = [self modeHint];
    r172 = [self tableView];
    r173 = [self quickIntervals];
    r174 = [self intervalHint];
    r175 = [self statusLabel];
    r176 = [NSArray arrayWithObjects:&local_0x40 count:10];
    r177 = [self stack:r176 vertical:1];
    r178 = [(id)r177 setSpacing:r176];
    if ((*stack_chk_guard) != r43) goto label_0x306ea0;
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
    r1 = [UIColor secondaryLabelColor];
    r2 = [self label:@"保存后加入预选列表，选中后即可定时发送。" style:(*UIFontTextStyleFootnote) color:r1];
    r3 = [UITextView new];
    r4 = [self setTextView:r3];
    r5 = [UIColor secondarySystemBackgroundColor];
    r6 = [self textView];
    r7 = [(id)r6 setBackgroundColor:r5];
    r8 = [self textView];
    r9 = [(id)r8 layer];
    r10 = [(id)r9 setCornerRadius:12];
    r11 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleBody)];
    r12 = [self textView];
    r13 = [(id)r12 setFont:r11];
    r14 = [self textView];
    r15 = [(id)r14 setAdjustsFontForContentSizeCategory:1];
    r16 = [UIColor labelColor];
    r17 = [self textView];
    r18 = [(id)r17 setTextColor:r16];
    r19 = [self textView];
    r20 = [(id)r19 setTextContainerInset:r16];
    r21 = [self textView];
    r22 = [(id)r21 setDelegate:self];
    r23 = [self textView];
    r24 = [(id)r23 setAccessibilityLabel:@"预选弹幕内容，最多 120 字"];
    r25 = [self textView];
    r26 = [(id)r25 heightAnchor];
    r27 = [(id)r26 constraintEqualToConstant:@"预选弹幕内容，最多 120 字"];
    r28 = [(id)r27 setPriority:@"预选弹幕内容，最多 120 字"];
    r29 = [(id)r27 setActive:1];
    r30 = [UIColor placeholderTextColor];
    r31 = [self label:@"输入弹幕内容（最多 120 字）" style:(*UIFontTextStyleBody) color:r30];
    r32 = [self setPlaceholder:r31];
    r33 = [self placeholder];
    r34 = [(id)r33 setTranslatesAutoresizingMaskIntoConstraints:0];
    r35 = [self placeholder];
    r36 = [(id)r35 setUserInteractionEnabled:0];
    r37 = [self textView];
    r38 = [self placeholder];
    r39 = [(id)r37 addSubview:r38];
    r40 = [self placeholder];
    r41 = [(id)r40 topAnchor];
    r42 = [self textView];
    r43 = [(id)r42 frameLayoutGuide];
    r44 = [(id)r43 topAnchor];
    r45 = [(id)r41 constraintEqualToAnchor:r44 constant:(*UIFontTextStyleBody)];
    r46 = [self placeholder];
    r47 = [(id)r46 leadingAnchor];
    r48 = [self textView];
    r49 = [(id)r48 frameLayoutGuide];
    r50 = [(id)r49 leadingAnchor];
    r51 = [(id)r47 constraintEqualToAnchor:r50 constant:(*UIFontTextStyleBody)];
    r52 = [self placeholder];
    r53 = [(id)r52 trailingAnchor];
    r54 = [self textView];
    r55 = [(id)r54 frameLayoutGuide];
    r56 = [(id)r55 trailingAnchor];
    r57 = [(id)r53 constraintLessThanOrEqualToAnchor:r56 constant:(*UIFontTextStyleBody)];
    r58 = [NSArray arrayWithObjects:(v29 - 0x78) count:3];
    r59 = [NSLayoutConstraint activateConstraints:r58];
    r60 = [UIColor secondaryLabelColor];
    r61 = [self label:@"0 / 120 字" style:(*UIFontTextStyleFootnote) color:r60];
    r62 = [self setTextCount:r61];
    r63 = [self textCount];
    r64 = [(id)r63 setTextAlignment:2];
    r65 = [self button:@"取消" primary:0 action:@selector(cancelCompose)];
    r66 = [self button:@"保存并选中" primary:1 action:@selector(savePreset)];
    r67 = [self setSaveButton:r66];
    r68 = [self saveButton];
    r69 = [NSArray arrayWithObjects:(v29 - 0x88) count:2];
    r70 = [self stack:r69 vertical:0];
    r71 = [(id)r70 setDistribution:1];
    r72 = [self textView];
    r73 = [self textCount];
    r74 = [NSArray arrayWithObjects:&local_0x78 count:4];
    r75 = [self stack:r74 vertical:1];
    if ((*stack_chk_guard) != @selector(searchChanged)) goto label_0x3074cc;
    return r75;

label_0x3074cc: ;
    return (id)DYVal();
}

// [0x3074d0..0x307550]
- (void)persistPresets {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self presets];
    r2 = [(id)r1 copy];
    r3 = hook_or_fn_0x191c70(@"liveTools.presets", r2);
    r4 = hook_or_fn_0x191c70(@"liveTools.presetsMigrated", kCFBooleanTrue);
    r5 = [self selectedText];
    r6 = hook_or_fn_0x191c70(@"liveTools.selectedText", ((r5 == 0) ? @"" : r5));
    return;
}

// [0x307550..0x3077bc]
- (void)reloadPresets {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v2;
    r1 = [self presets];
    r2 = [(id)r1 count];
    r3 = [NSString stringWithFormat:@"预选弹幕（%lu）"];
    r4 = [self listLabel];
    r5 = [(id)r4 setText:r3];
    r6 = [self selectedText];
    r7 = [(id)r6 length];
    r8 = [self deleteButton];
    r9 = [(id)r8 setEnabled:(r7 != 0)];
    r10 = [self editButton];
    r11 = [(id)r10 setEnabled:(r7 != 0)];
    r12 = [self selectedText];
    r13 = [(id)r12 length];
    r14 = [self deleteButton];
    r15 = [(id)r14 setAlpha:0.4];
    r16 = [self editButton];
    r17 = [(id)r16 setAlpha:0.4];
    r18 = [self presets];
    r19 = [(id)r18 count];
    if (!r19) goto label_0x3076c4;
    r20 = [self presets];
    r21 = [(id)r20 count];
    goto label_0x3076cc;

label_0x3076c4: ;

label_0x3076cc: ;
    r22 = [self tableHeight];
    r23 = [(id)r22 setConstant:v2];
    r24 = [self presets];
    r25 = [(id)r24 count];
    if (!r25) goto label_0x307724;
    r26 = [self tableView];
    r27 = [(id)r26 setBackgroundView:0];
    goto label_0x307780;
    r28 = [UIColor secondaryLabelColor];
    r29 = [self label:@"暂无预选弹幕\n点击右上角＋添加" style:(*UIFontTextStyleSubheadline) color:r28];
    r30 = [(id)r29 setTextAlignment:1];
    r31 = [self tableView];
    r32 = [(id)r31 setBackgroundView:r29];
    r33 = [self tableView];
    r34 = [(id)r33 reloadData];
    [self intervalChanged];
    return;

label_0x307724: ;
label_0x307780: ;
    return;
}

// [0x3077bc..0x3077e8]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = [self presets];
    r2 = [(id)r1 count];
    return r2;
}

// [0x3077e8..0x307a5c]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    r1 = [tableView dequeueReusableCellWithIdentifier:@"preset"];
    if (r1) goto label_0x307840;
    r2 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:@"preset"];

label_0x307840: ;
    r3 = [self presets];
    r4 = [cellForRowAtIndexPath row];
    r5 = [(id)r3 objectAtIndexedSubscript:r4];
    r6 = [self selectedText];
    r7 = [(id)r5 isEqualToString:r6];
    if (!r7) goto label_0x3078c4;
    r8 = [DAITheme monoAccentBg];
    r9 = [(id)r8 colorWithAlphaComponent:r6];
    goto label_0x3078d8;

label_0x3078c4: ;
    r10 = [UIColor clearColor];
    r11 = [(id)r2 setBackgroundColor:r10];
    if (!r7) goto label_0x3078f0;
    goto label_0x3078f8;

label_0x3078f0: ;
    r12 = [(id)r2 textLabel];
    r13 = [(id)r12 setText:r5];
    r14 = [(id)r2 textLabel];
    r15 = [(id)r14 setNumberOfLines:2];
    r16 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleBody)];
    r17 = [(id)r2 textLabel];
    r18 = [(id)r17 setFont:r16];
    r19 = [(id)r2 textLabel];
    r20 = [(id)r19 setAdjustsFontForContentSizeCategory:1];
    r21 = [UIColor labelColor];
    r22 = [(id)r2 textLabel];
    r23 = [(id)r22 setTextColor:r21];
    r24 = [(id)r2 detailTextLabel];
    r25 = [(id)r24 setText:@"点击选中"];
    if (!r7) goto label_0x3079e8;
    r26 = [DAITheme monoAccentBg];
    goto label_0x307a08;

label_0x3079e8: ;
    r27 = [UIColor secondaryLabelColor];

label_0x307a08: ;
    r28 = [(id)r2 detailTextLabel];
    r29 = [(id)r28 setTextColor:r27];
    r30 = [(id)r2 setAccessoryType:0];
    r31 = [(id)r2 setAccessibilityTraits:0];
    r32 = [(id)r2 setAccessibilityLabel:r5];
    r33 = [(id)r2 setAccessibilityValue:@"未选中"];
    return r2;

label_0x3078d8: ;
label_0x3078f8: ;
    return (id)DYVal();
}

// [0x307a5c..0x307b20]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [didSelectRowAtIndexPath row];
    r2 = [self presets];
    r3 = [(id)r2 count];
    if (r1 >= r3) goto label_0x307b14;
    r4 = [self presets];
    r5 = [didSelectRowAtIndexPath row];
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = [self setSelectedText:r6];
    r8 = [self selectedText];
    r9 = hook_or_fn_0x191c70(@"liveTools.selectedText", r8, r6, didSelectRowAtIndexPath);
    r10 = [self view];
    r11 = [(id)r10 endEditing:1];
    r12 = [self reloadPresets];

label_0x307b14: ;
    return;
}

// [0x307b20..0x307b88]
- (void)addPreset {
    DYVal r1, r2;
    r1 = [self presets];
    r2 = [(id)r1 count];
    if (r2 < 50) goto label_0x307b74;
    hook_or_fn_0x192f04(self, @"预选已满", @"最多保存 50 条，请先删除不再使用的弹幕。");
    return;
    [self beginCompose:0];
    return;

label_0x307b74: ;
    return;
}

// [0x307b88..0x307be0]
- (void)editSelected {
    DYVal r1, r2, r3, r4;
    r1 = [self selectedText];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x307bd8;
    r3 = [self selectedText];
    r4 = [self beginCompose:r3];
    return;

label_0x307bd8: ;
    return;
}

// [0x307be0..0x307d70]
- (void)beginCompose:(id)beginCompose {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v3;
    r1 = [self closing];
    if ((r1 & 1)) goto label_0x307d64;
    r2 = [self setComposing:1];
    r3 = [self setEditingText:beginCompose];
    r4 = [self titleLabel];
    r5 = [(id)r4 setText:((beginCompose == 0) ? @"添加预选弹幕" : @"编辑预选弹幕")];
    r6 = [self addButton];
    r7 = [(id)r6 setHidden:1];
    r8 = [self body];
    r9 = [self browser];
    r10 = [(id)r8 removeArrangedSubview:r9];
    r11 = [self browser];
    r12 = [(id)r11 removeFromSuperview];
    r13 = [self body];
    r14 = [self composer];
    r15 = [(id)r13 addArrangedSubview:r14];
    r16 = [self textView];
    r17 = [(id)r16 setText:((beginCompose == 0) ? @"" : beginCompose)];
    r18 = [self textView];
    r19 = [self textViewDidChange:r18];
    r20 = [self view];
    r21 = [(id)r20 layoutIfNeeded];
    r22 = [self scrollView];
    r23 = [(id)r22 setContentOffset:0 animated:v3];
    r24 = [self textView];
    r25 = [(id)r24 becomeFirstResponder];

label_0x307d64: ;
    return;
}

// [0x307d70..0x307e70]
- (void)cancelCompose {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    r3 = [self setComposing:0];
    r4 = [self setEditingText:0];
    r5 = [self titleLabel];
    r6 = [(id)r5 setText:@"定时发送弹幕"];
    r7 = [self addButton];
    r8 = [(id)r7 setHidden:0];
    r9 = [self body];
    r10 = [self composer];
    r11 = [(id)r9 removeArrangedSubview:r10];
    r12 = [self composer];
    r13 = [(id)r12 removeFromSuperview];
    r14 = [self body];
    r15 = [self browser];
    r16 = [(id)r14 addArrangedSubview:r15];
    [self reloadPresets];
    return;
}

// [0x307e70..0x30807c]
- (void)savePreset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    r1 = [self textView];
    r2 = [(id)r1 markedTextRange];
    if (!r2) goto label_0x307eb8;

label_0x307eac: ;
    return;
    r3 = [self closing];
    if (!(r3 & 1)) goto label_0x307ecc;
    return;

label_0x307ecc: ;
    r4 = [self textView];
    r5 = [(id)r4 text];
    r6 = hook_or_fn_0x309670(r5);
    r7 = [(id)r6 length];
    if (!r7) goto label_0x307eac;
    r8 = [self presets];
    r9 = [(id)r8 indexOfObject:r6];
    r10 = [self editingText];
    if (!r10) goto label_0x307f78;
    r11 = [self presets];
    r12 = [self editingText];
    r13 = [(id)r11 indexOfObject:r12];
    goto label_0x307f7c;

label_0x307f78: ;
    if (r9 != 9223372036854775807) goto label_0x307fe8;
    r14 = [self presets];
    if (9223372036854775807 != 9223372036854775807) goto label_0x307fdc;
    r15 = [(id)r14 count];
    if (r15 hi 49) goto label_0x307eac;
    r16 = [self presets];
    r17 = [(id)r16 addObject:r6];
    goto label_0x307fe4;
    r18 = [(id)r17 setObject:r6 atIndexedSubscript:r15];
    r19 = [self setSelectedText:r6];
    r20 = [self persistPresets];
    r21 = [self cancelCompose];
    r22 = [self presets];
    r23 = [(id)r22 indexOfObject:r6];
    if (r23 == 9223372036854775807) goto label_0x308060;
    r24 = [self tableView];
    r25 = [NSIndexPath indexPathForRow:r23 inSection:0];
    r26 = [(id)r24 scrollToRowAtIndexPath:r25 atScrollPosition:2 animated:0];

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
    r1 = [self selectedText];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x308118;
    r3 = [self view];
    r4 = [(id)r3 endEditing:1];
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
    r1 = [textViewDidChange markedTextRange];
    if (r1) goto label_0x3081c0;
    r2 = [textViewDidChange text];
    r3 = hook_or_fn_0x3095dc(r2, v30, textViewDidChange);
    r4 = [textViewDidChange text];
    r5 = [(id)r3 isEqualToString:r4];
    if ((r5 & 1)) goto label_0x3081bc;
    r6 = [textViewDidChange selectedRange];
    r7 = [textViewDidChange setText:r3];
    r8 = [(id)r3 length];
    r9 = [textViewDidChange setSelectedRange:((r6 < r8) ? r6 : r8)];

label_0x3081c0: ;
    r10 = [textViewDidChange text];
    r11 = [(id)r10 length];
    r12 = [self placeholder];
    r13 = [(id)r12 setHidden:(r11 != 0)];
    r14 = [textViewDidChange text];
    r15 = [(id)r14 length];
    if (0 >= r15) goto label_0x308238;
    r16 = [(id)r14 rangeOfComposedCharacterSequenceAtIndex:0];
    goto label_0x308218;
    r17 = [NSString stringWithFormat:@"%lu / 120 字"];
    r18 = [self textCount];
    r19 = [(id)r18 setText:r17];
    r20 = [textViewDidChange markedTextRange];
    if (!r20) goto label_0x308298;
    goto label_0x3082c4;

label_0x308298: ;
    r21 = [textViewDidChange text];
    r22 = hook_or_fn_0x309670(r21);
    r23 = [(id)r22 length];

label_0x3082c4: ;
    r24 = [self saveButton];
    r25 = [(id)r24 setEnabled:(r23 != 0)];
    if (r20) goto label_0x3082ec;
    r26 = [self saveButton];
    r27 = [(id)r26 isEnabled];
    r28 = [self saveButton];
    r29 = [(id)r28 setAlpha:0.45];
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
    r1 = [self intervalField];
    r2 = [(id)r1 text];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 UTF8String];
    if (!r5) goto label_0x308404;
    if (!(*r5)) goto label_0x308404;
    if (!(*r5)) goto label_0x3083fc;

label_0x3083d8: ;
    if ((w10 - 0x3a) < -10) goto label_0x308404;
    if ((w8 - 0x30) hi 0x258) goto label_0x308404;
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
    r1 = [self readInterval:&local_0x8];
    r2 = [self intervalHint];
    r3 = [(id)r2 setText:((r1 != 0) ? @"支持 3–600 秒的整数 · 默认 10 秒" : @"请输入 3–600 的整数秒数")];
    if (!r1) goto label_0x308494;
    r4 = [UIColor secondaryLabelColor];
    goto label_0x3084a0;

label_0x308494: ;
    r5 = [(id)v0 systemRedColor];
    r6 = [self intervalHint];
    r7 = [(id)r6 setTextColor:r5];
    if (!r1) goto label_0x308558;
    r8 = [NSNumber numberWithDouble:d0];
    r9 = [@[0x801d50, @(9007199261256542), 0x801d80, @(9007199261256542), 0x801db0] indexOfObject:r8];
    r10 = [self quickIntervals];
    r11 = [(id)r10 setSelectedSegmentIndex:((r9 != 9223372036854775807) ? r9 : 0)];
    r12 = [self presets];
    r13 = [self selectedText];
    r14 = [(id)r12 containsObject:((r13 == 0) ? @"" : r13)];
    if (!r14) goto label_0x308584;
    r15 = [self closing];
    goto label_0x308588;

label_0x308558: ;
    r16 = [self quickIntervals];
    r17 = [(id)r16 setSelectedSegmentIndex:-1];
    goto label_0x308588;

label_0x308584: ;

label_0x308588: ;
    r18 = [self startButton];
    r19 = [(id)r18 setEnabled:0];
    if (!r1) goto label_0x3085b0;

label_0x3085b0: ;
    r20 = [self startButton];
    r21 = [(id)r20 isEnabled];
    r22 = [self startButton];
    r23 = [(id)r22 setAlpha:0.45];
    return;

label_0x3084a0: ;
    return;
}

// [0x3085fc..0x3086b8]
- (void)quickIntervalChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self quickIntervals];
    r2 = [(id)r1 selectedSegmentIndex];
    if (((r2 >> 63) & 1)) goto label_0x3086b0;
    r3 = [@[0x801d50, @(9007199261256542), 0x801d80, @(9007199261256542), 0x801db0] count];
    if (r2 >= r3) goto label_0x3086b0;
    r4 = [@[0x801d50, @(9007199261256542), 0x801d80, @(9007199261256542), 0x801db0] objectAtIndexedSubscript:r2];
    r5 = [(id)r4 stringValue];
    r6 = [self intervalField];
    r7 = [(id)r6 setText:r5];
    r8 = [self view];
    r9 = [(id)r8 endEditing:1];
    [self intervalChanged];
    return;

label_0x3086b0: ;
    return;
}

// [0x3086b8..0x3086f4]
- (void)setScheduleActive:(BOOL)scheduleActive {
    DYVal r1;
    self->_scheduleActive = scheduleActive;
    r1 = [self isViewLoaded];
    if (!r1) goto label_0x3086ec;
    [self updateStatus];
    return;

label_0x3086ec: ;
    return;
}

// [0x3086f4..0x308768]
- (void)updateModeHint {
    DYVal r1, r2, r3, r5, tmp4;
    r1 = [self sendMode];
    r2 = [(id)r1 selectedSegmentIndex];
    r3 = [self modeHint];
    tmp4 = ((r2 == 1) ? @"从选中项开始，按列表顺序循环发送全部预选。" : ((r2 == 2) ? @"从全部预选中随机发送，多条时不会连续发送同一条。" : @"仅定时发送选中的一条弹幕。"));
    r5 = [(id)r3 setText:tmp4];
    return;
}

// [0x308768..0x308808]
- (void)updateStatus {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2;
    r1 = [self scheduleActive];
    r2 = [self stopButton];
    r3 = [(id)r2 setHidden:v2];
    r4 = [self startButton];
    r5 = [self scheduleActive];
    r6 = [(id)r4 setTitle:((r5 != 0) ? @"更新并开始" : @"开始定时") forState:0];
    r7 = [self scheduleActive];
    r8 = [self statusLabel];
    r9 = [(id)r8 setText:((r7 != 0) ? @"已有任务继续运行；修改模式、列表或间隔后，点击“更新并开始”生效。" : @"首次发送会等待一个完整间隔；离开直播间或进入后台后停止。")];
    return;
}

// [0x308808..0x308830]
- (void)endInput {
    DYVal r1, r2;
    r1 = [self view];
    r2 = [(id)r1 endEditing:1];
    return;
}

// [0x308830..0x308a58]
- (void)keyboardChanged:(id)keyboardChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0;
    DYVal v2, v3, v30;
    r1 = [self view];
    r2 = [keyboardChanged userInfo];
    r3 = [(id)r2 objectForKeyedSubscript:(*UIKeyboardFrameEndUserInfoKey)];
    r4 = [(id)r3 CGRectValue];
    r5 = [(id)r1 convertRect:0 fromView:v3];
    r6 = [self view];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectIntersection, r7, v30, 0);
    r9 = [keyboardChanged name];
    r10 = [(id)r9 isEqualToString:(*UIKeyboardWillHideNotification)];
    if ((r10 & 1)) goto label_0x3088f0;
    r11 = DY_SDK_CALL(CGRectIsNull, r10, v30, (*UIKeyboardWillHideNotification));
    if (!r11) goto label_0x3089f8;

label_0x3088f4: ;

label_0x3088fc: ;
    r12 = [self view];
    r13 = [(id)r12 bounds];
    r14 = [self view];
    r15 = [(id)r14 safeAreaInsets];
    r16 = [self view];
    r17 = [(id)r16 safeAreaInsets];
    r18 = [self scrollBottom];
    r19 = [(id)r18 setConstant:v2];
    r20 = [keyboardChanged userInfo];
    r21 = [(id)r20 objectForKeyedSubscript:(*UIKeyboardAnimationDurationUserInfoKey)];
    r22 = [(id)r21 doubleValue];
    r23 = [UIView animateWithDuration:&local_0x0 animations:v3];
    return;
    r24 = DY_SDK_CALL(CGRectIsEmpty, keyboardChanged, &local_0x0);
    if ((r24 & 1)) goto label_0x3088f4;
    r25 = [self view];
    r26 = [(id)r25 bounds];
    r27 = DY_SDK_CALL(CGRectGetMaxY, r26, &local_0x0);
    r28 = [self view];
    r29 = [(id)r28 safeAreaInsets];
    r30 = DY_SDK_CALL(CGRectGetMinY, r29, &local_0x0);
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
    r1 = [self closing];
    if ((r1 & 1)) goto label_0x308bcc;
    r2 = [self readInterval:(v29 - 0x28)];
    if (!r2) goto label_0x308bcc;
    r3 = [self presets];
    r4 = [self selectedText];
    r5 = [(id)r3 containsObject:((r4 == 0) ? @"" : r4)];
    if (!r5) goto label_0x308bcc;
    r6 = [self setClosing:1];
    r7 = [self selectedText];
    r8 = [self sendMode];
    r9 = [(id)r8 selectedSegmentIndex];
    r10 = [NSNumber numberWithInteger:r9];
    r11 = hook_or_fn_0x191c70(@"liveTools.sendMode", r10, r9);
    r12 = [self view];
    r13 = [(id)r12 endEditing:1];
    r14 = [self startAction];
    r15 = [self setStartAction:0];
    r16 = [self setStopAction:0];
    r17 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r16, r10, 0);
    r18 = [self dismissViewControllerAnimated:0 completion:&local_0x0];

label_0x308bcc: ;
    return;
}

// [0x308bd4..0x308c58]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v2;
    r1 = [self closing];
    if (!(r1 & 1)) goto label_0x308bf0;
    return;
    r2 = [self setClosing:1];
    r3 = [self view];
    r4 = [(id)r3 endEditing:1];
    r5 = [self stopAction];
    r6 = [self setStartAction:0];
    r7 = [self setStopAction:0];
    if (!r5) goto label_0x308c38;
    (r5[0x10])(r5, _cmd, 0);
    return;

label_0x308c38: ;
    r8 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled);
    r9 = [self dismissViewControllerAnimated:v2 completion:__global_block_0x309428];
    return;

label_0x308bf0: ;
    return;
}

// [0x308c58..0x308cb8]
- (void)close {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self closing];
    if (!(r1 & 1)) goto label_0x308c74;
    return;
    r2 = [self setClosing:1];
    r3 = [self view];
    r4 = [(id)r3 endEditing:1];
    r5 = [self setStartAction:0];
    r6 = [self setStopAction:0];
    r7 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r6, 0);
    [self dismissViewControllerAnimated:0 completion:0];
    return;

label_0x308c74: ;
    return;
}

// [0x308cb8..0x308d08]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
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

// [0x309384..0x309428]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
