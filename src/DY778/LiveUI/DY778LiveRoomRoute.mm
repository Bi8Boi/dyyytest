// ============================================================================
//  DY778LiveRoomRoute.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveRoomRoute : NSObject
//  Layout    : Binary Class @ 0x886358 | Instance Size: 72 bytes
//  Members   : 12 ivars, 16 properties, 35 methods, 15 helper/hook funcs
//  Class Refs: DY778LiveRoomPlayerProbe, DY778RoomHistory, IESLiveEnterAudienceRoomTransactor, IESLiveEnterRoomAisle, IESLiveEnterRoomContext, NSDictionary, NSError, NSNumber (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2fc58c..0x2fc630]
DYVal hook_or_fn_0x2fc58c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x2fc630(arg0, @"exitProcess", arg2, arg3);
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88bbc8, arg2, arg3);
    r3 = DYMsg(r2, @selector(boolValue));
    if ((r3 & 1)) goto label_0x2fc618;
    r4 = hook_or_fn_0x2fc754(r1, @"closeAllRoomWithAllowSmoothLeave:allowPostLiveDidCloseService:preferOptions:callTrace:", "v", "BB@@");
    if (!r4) goto label_0x2fc618;
    r5 = hook_or_fn_0x2fc754(r1, @"prepareForClose:reuseFlag:", "v", "QB");
    if (!r5) goto label_0x2fc618;
    r6 = hook_or_fn_0x2fc754(r1, @"closed", "Bc", "");
    goto label_0x2fc61c;

label_0x2fc618: ;
    return 0;

label_0x2fc61c: ;
    return (DYVal)DYVal();
}

// [0x2fc630..0x2fc698] // Refs: NSDictionary
DYVal hook_or_fn_0x2fc630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x2fc668;
    r3 = hook_or_fn_0x2fc754(arg0, arg1, "@", "");
    if (!r3) goto label_0x2fc680;
    r4 = hook_or_fn_0x2f751c(arg0, arg1, "@", "");
    goto label_0x2fc684;

label_0x2fc680: ;
    return 0;

label_0x2fc668: ;
label_0x2fc684: ;
    return (DYVal)DYVal();
}

// [0x2fc698..0x2fc754]
DYVal hook_or_fn_0x2fc698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x2fc630(arg0, @"roomGuarder", arg2, arg3);
    r2 = hook_or_fn_0x2fc630(r1, @"roomModel", arg2, arg3);
    r3 = hook_or_fn_0x2f7764(r2, @"roomModel", arg2, arg3);
    if (r3) goto label_0x2fc744;
    r4 = hook_or_fn_0x2fc630(arg0, @"roomModel", arg2, arg3);
    r5 = hook_or_fn_0x2f7764(r4, @"roomModel", arg2, arg3);
    if (r5) goto label_0x2fc744;
    r6 = hook_or_fn_0x2fc630(arg0, @"roomID", arg2, arg3);
    r7 = hook_or_fn_0x2f7764(r6, @"roomID", arg2, arg3);
    return r7;

label_0x2fc744: ;
    return (DYVal)DYVal();
}

// [0x2fc754..0x2fc7a4]
DYVal hook_or_fn_0x2fc754(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0) goto label_0x2fc7a0;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    return hook_or_fn_0x2fc7a4(r1, r2, arg2, arg3);

label_0x2fc7a0: ;
    return v0;
}

// [0x2fc7a4..0x2fc878]
DYVal hook_or_fn_0x2fc7a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal cond, stack_chk_guard, w8, w9;
    if (!arg0) goto label_0x2fc864;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2fc864;
    r2 = DYCallSDK(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(strlen, arg3, arg1, arg2, arg3);
    if (cond != 0) goto label_0x2fc858;
    r4 = DYCallSDK(method_getReturnType, r1, &local_0x0, 32, arg3);
    r5 = DYCallSDK(strchr, arg2, &local_0x0, 32, arg3);
    if (!r5) goto label_0x2fc864;
    r6 = DYCallSDK(strlen, arg3, &local_0x0, 32, arg3);
    if (0 >= r6) goto label_0x2fc860;
    r7 = DYCallSDK(method_getArgumentType, r1, (0 + 2), &local_0x0, 32);
    if (arg3[0] == 0x51) goto label_0x2fc830;
    if (arg3[0] != 0x42) goto label_0x2fc848;
    if (!(r3 + 2)) goto label_0x2fc850;
    if ((r3 + 2) == 0x42) goto label_0x2fc850;
    if ((r3 + 2) != 0x63) goto label_0x2fc858;
    goto label_0x2fc850;

label_0x2fc830: ;
    if (!w8) goto label_0x2fc850;
    if (w8 == 0x51) goto label_0x2fc850;
    if (w8 != 0x71) goto label_0x2fc858;
    goto label_0x2fc850;

label_0x2fc848: ;
    if (w8 != w9) goto label_0x2fc858;

label_0x2fc850: ;
    goto label_0x2fc7f0;

label_0x2fc858: ;
    goto label_0x2fc864;

label_0x2fc860: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x2fc874;
    return 1;

label_0x2fc874: ;

label_0x2fc7f0: ;
label_0x2fc864: ;
    return (DYVal)DYVal();
}

// [0x2fc878..0x2fc908]
DYVal hook_or_fn_0x2fc878(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;

label_0x2fc89c: ;
    if (!arg0) goto label_0x2fc8f0;
    if (arg0 == arg1) goto label_0x2fc8f0;
    r1 = DYMsg(arg1, @selector(viewControllers));
    r2 = DYMsg(r1, @selector(containsObject:), arg0);
    if (r2) goto label_0x2fc8e8;
    r3 = DYMsg(arg0, @selector(parentViewController));
    goto label_0x2fc89c;

label_0x2fc8e8: ;
    return r3;

label_0x2fc8f0: ;
    return (DYVal)DYVal();
}

// [0x2fc908..0x2fca6c] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x2fc908(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room");
    r2 = hook_or_fn_0x2fca6c(r1, v30, @"room", arg3);
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"ownerID");
    r4 = hook_or_fn_0x2fca6c(r3, v30, @"ownerID", arg3);
    if (!r2) goto label_0x2fca48;
    if (!r4) goto label_0x2fca48;
    r5 = DYMsg(r2, @selector(stringValue));
    r6 = DYMsg(r4, @selector(stringValue));
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"secOwnerID");
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"secOwnerID", arg3);
    if (!(r9 & 1)) goto label_0x2fca0c;
    r10 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"secOwnerID");
    r11 = DYMsg(r10, @selector(copy));
    goto label_0x2fca14;

label_0x2fca0c: ;

label_0x2fca14: ;
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    if (!(r9 & 1)) goto label_0x2fca3c;
    if (stack_chk_guard != stack_chk_guard) goto label_0x2fca68;
    return r12;

label_0x2fca68: ;

label_0x2fca3c: ;
label_0x2fca48: ;
    return (DYVal)DYVal();
}

// [0x2fca6c..0x2fcb1c] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x2fca6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v9;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2fcaa0;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x2fcaa0;
    r4 = DYMsg(arg0, @selector(length));
    if (r4 <= 19) goto label_0x2fcab4;

label_0x2fcaa0: ;
    return 0;
    r5 = DYMsg(arg0, @selector(length));
    if (0 >= r5) goto label_0x2fcaf8;
    r6 = DYMsg(arg0, @selector(characterAtIndex:), 0);
    if ((r6 - 0x3a) < -10) goto label_0x2fcaa0;
    if (0 > v9) goto label_0x2fcaa0;
    goto label_0x2fcabc;

label_0x2fcaf8: ;
    if (!0) goto label_0x2fcaa4;
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), 0);
    goto label_0x2fcaa4;

label_0x2fcaa4: ;
label_0x2fcab4: ;
label_0x2fcabc: ;
    return (DYVal)DYVal();
}

// [0x2fd9fc..0x2fdaa4] // Refs: UIViewController
DYVal hook_or_fn_0x2fd9fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"currentShowAudienceViewController", @"currentAudienceViewController", @"currentCenterChildViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x2fda84;

label_0x2fda38: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2fda48;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"currentShowAudienceViewController", @"currentAudienceViewController", @"currentCenterChildViewController"]);
    r3 = hook_or_fn_0x2fc630(arg0, (*DYVal(v8))[0]);
    r4 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x2fda88;
    if ((0 + 1) < r1) goto label_0x2fda3c;
    r6 = DYMsg(@[@"currentShowAudienceViewController", @"currentAudienceViewController", @"currentCenterChildViewController"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x2fda38;

label_0x2fda84: ;
    if (stack_chk_guard != v8) goto label_0x2fdaa0;
    return 0;

label_0x2fdaa0: ;

label_0x2fda3c: ;
label_0x2fda48: ;
label_0x2fda88: ;
    return (DYVal)DYVal();
}

// [0x2fdaa4..0x2fdb80]
DYVal hook_or_fn_0x2fdaa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v30;
    if (!arg1) goto label_0x2fdb4c;
    r1 = hook_or_fn_0x2fc630(arg0, @"roomAisle", v30, arg3);
    if (r1 == arg1) goto label_0x2fdb54;
    r2 = hook_or_fn_0x2fc630(arg0, @"roomGuarder", v30, arg3);
    r3 = hook_or_fn_0x2fc630(r2, @"roomAisle", v30, arg3);
    if (r3 == arg1) goto label_0x2fdb5c;
    r4 = hook_or_fn_0x2fc630(arg0, @"context", v30, arg3);
    r5 = hook_or_fn_0x2fc630(r4, @"originRoomAisle", v30, arg3);
    goto label_0x2fdb60;

label_0x2fdb4c: ;
    goto label_0x2fdb6c;

label_0x2fdb54: ;
    goto label_0x2fdb68;

label_0x2fdb5c: ;
    return 1;

label_0x2fdb60: ;
label_0x2fdb68: ;
label_0x2fdb6c: ;
    return (DYVal)DYVal();
}

// [0x2fdb80..0x2fdc08] // Refs: IESLiveEnterAudienceRoomTransactor
DYVal hook_or_fn_0x2fdb80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x2fc754(DYCallSDK(NSClassFromString, @"IESLiveEnterAudienceRoomTransactor"), @"sharedTransactor", "@", "");
    if (!r1) goto label_0x2fdbf8;
    r2 = DYCallSDK(NSSelectorFromString, @"sharedTransactor", @"sharedTransactor", "@", "");
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveEnterAudienceRoomTransactor"), r2, "@");
    r4 = hook_or_fn_0x2fc754(r3, @"enterAudienceRoomWithRoomAisle:", "@", "@");
    goto label_0x2fdbfc;

label_0x2fdbf8: ;

label_0x2fdbfc: ;
    return 0;
}

// [0x2fdc08..0x2fdc2c]
DYVal hook_or_fn_0x2fdc08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(check));
    return *(arg0 + 0x20);
}

// [0x2fdc2c..0x2fdd3c]
DYVal hook_or_fn_0x2fdc2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;

label_0x2fdc64: ;
    if (!arg0) goto label_0x2fdd28;
    if (0 > 4) goto label_0x2fdd28;
    r1 = hook_or_fn_0x2f7764(arg0);
    r2 = DYMsg(arg1, @selector(isEqual:), r1);
    if (!r2) goto label_0x2fdd14;
    r3 = hook_or_fn_0x2f751c(arg0, @"roomModel", r1);
    if (!r3) goto label_0x2fdcb8;
    goto label_0x2fdcf4;
    r4 = hook_or_fn_0x2f751c(arg0, @"rawRoom", r1);
    if (!r4) goto label_0x2fdcdc;
    goto label_0x2fdcf0;
    r5 = hook_or_fn_0x2f751c(arg0, @"rawHTSLiveRoomModel", r1);
    if (!r5) goto label_0x2fdd1c;
    if (r5 == arg0) goto label_0x2fdd1c;
    goto label_0x2fdc64;

label_0x2fdd14: ;
    goto label_0x2fdd28;
    return r5;

label_0x2fdcb8: ;
label_0x2fdcdc: ;
label_0x2fdcf0: ;
label_0x2fdcf4: ;
label_0x2fdd1c: ;
label_0x2fdd28: ;
    return (DYVal)DYVal();
}

// [0x2fe40c..0x2fe688] // Refs: NSDictionary
DYVal hook_or_fn_0x2fe40c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x2fc698(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x2fca6c(r1, v30, arg2, arg3);
    if (!r2) goto label_0x2fe494;
    r3 = hook_or_fn_0x2fc630(arg0, @"roomGuarder", arg2, arg3);
    r4 = hook_or_fn_0x2fc630(r3, @"roomModel", arg2, arg3);
    r5 = hook_or_fn_0x2fdc2c(r4, r1, arg2, arg3);
    if (!r5) goto label_0x2fe49c;
    goto label_0x2fe4c8;

label_0x2fe494: ;
    goto label_0x2fe668;
    r6 = hook_or_fn_0x2fc630(arg0, @"roomModel");
    r7 = hook_or_fn_0x2fdc2c(r6, r1);
    r8 = hook_or_fn_0x2f751c(r7, @"owner");
    if (!r8) goto label_0x2fe500;
    goto label_0x2fe51c;

label_0x2fe500: ;
    r9 = hook_or_fn_0x2f751c(r7, @"ownerUser");
    r10 = hook_or_fn_0x2fc630(arg0, @"roomAisle");
    r11 = hook_or_fn_0x2f7764(r10, @"roomAisle");
    r12 = DYMsg(r1, @selector(isEqual:), r11);
    if ((r12 & 1)) goto label_0x2fe55c;

label_0x2fe55c: ;
    r13 = hook_or_fn_0x2fe834(r9, @[@"userID", @"userId", @"idStr", @"id_str", @"id_p", @"uid", @"id", @"identifier"], 1);
    r14 = DYMsg(r13, @selector(length));
    if (r14) goto label_0x2fe59c;
    r15 = hook_or_fn_0x2fe834(r7, @[@"ownerUserID", @"ownerUserId", @"owner_user_id"], 1);
    r16 = DYMsg(r15, @selector(length));
    if (r16) goto label_0x2fe5c4;
    r17 = hook_or_fn_0x2fe834(0, @[@"anchorID"], 1);

label_0x2fe5c4: ;
    r18 = hook_or_fn_0x2fe834(r9, @[@"secUserID", @"sec_uid", @"secUid", @"secUID"], 0);
    r19 = DYMsg(r18, @selector(length));
    if (r19) goto label_0x2fe604;
    r20 = hook_or_fn_0x2fe834(0, @[@"secAnchorID"], 0);
    r21 = DYMsg(r17, @selector(length));
    if (!r21) goto label_0x2fe650;
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    goto label_0x2fe654;

label_0x2fe650: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x2fe684;
    return 0;

label_0x2fe684: ;

label_0x2fe49c: ;
label_0x2fe4c8: ;
label_0x2fe51c: ;
label_0x2fe59c: ;
label_0x2fe604: ;
label_0x2fe654: ;
label_0x2fe668: ;
    return (DYVal)DYVal();
}

// [0x2fe688..0x2fe834] // Refs: DY778RoomHistory
DYVal hook_or_fn_0x2fe688(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x2fe6dc;
    r1 = hook_or_fn_0x2fc630(arg0, @"roomAisle", arg2, arg3);
    if (!r1) goto label_0x2fe6e4;
    r2 = DYCallSDK(objc_getAssociatedObject, r1, 0x88be87, arg2, arg3);
    goto label_0x2fe6e8;

label_0x2fe6dc: ;
    goto label_0x2fe818;

label_0x2fe6e4: ;

label_0x2fe6e8: ;
    r3 = DYMsg(objc_getClass("DY778RoomHistory"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, 0, r3);
    if (!(r4 & 1)) goto label_0x2fe704;
    goto label_0x2fe810;
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be87);
    r6 = DYMsg(objc_getClass("DY778RoomHistory"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6);
    if (!(r7 & 1)) goto label_0x2fe784;
    r8 = DYMsg(r5, @selector(changing));
    if ((r8 & 1)) goto label_0x2fe804;
    r9 = DYMsg(r5, @selector(currentOwner));
    if (r9 == arg0) goto label_0x2fe800;
    r10 = DYMsg(arg0, @selector(navigationController));
    r11 = DYMsg(r10, @selector(viewControllers));
    r12 = DYMsg(r11, @selector(containsObject:), r5);
    if (r12) goto label_0x2fe804;
    r13 = DYMsg(arg0, @selector(navigationController));
    r14 = DYMsg(r13, @selector(viewControllers));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r15) goto label_0x2fe7e8;

label_0x2fe7b4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2fe7c4;
    r16 = DYCallSDK(objc_enumerationMutation, r14);
    r17 = DYMsg(objc_getClass("DY778RoomHistory"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r17);
    if ((r18 & 1)) goto label_0x2fe7f4;
    if ((0 + 1) < r15) goto label_0x2fe7b8;
    r19 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r19) goto label_0x2fe7b4;
    goto label_0x2fe80c;
    goto label_0x2fe80c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2fe830;
    return r5;

label_0x2fe830: ;

label_0x2fe704: ;
label_0x2fe784: ;
label_0x2fe7b8: ;
label_0x2fe7c4: ;
label_0x2fe7e8: ;
label_0x2fe7f4: ;
label_0x2fe800: ;
label_0x2fe804: ;
label_0x2fe80c: ;
label_0x2fe810: ;
label_0x2fe818: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveRoomRoute

@implementation DY778LiveRoomRoute

// [0x2fcb1c..0x2fcb48]
- (BOOL)sourceAvailable {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(history));
    r2 = DYMsg(r1, @selector(valid));
    return r2;
}

// [0x2fcb48..0x2fcb7c]
- (BOOL)finished {
    DYVal r1;
    r1 = DYMsg(self, @selector(didArrive));
    if (!(r1 & 1)) goto label_0x2fcb6c;
    return 1;

label_0x2fcb6c: ;
    return DYMsg(self, @selector(userClosed));
}

// [0x2fcb7c..0x2fd180]
- (BOOL)arrived {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(didArrive));
    if (!(r1 & 1)) goto label_0x2fcba4;
    goto label_0x2fcc3c;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x2fcc38;
    r3 = DYMsg(1, @selector(aisle));
    if (!r3) goto label_0x2fcc38;
    r4 = DYMsg(1, @selector(started));
    if (!r4) goto label_0x2fcc38;
    r5 = DYMsg(1, @selector(history));
    r6 = DYMsg(r5, @selector(navigation));
    r7 = DYMsg(r6, @selector(topViewController));
    r8 = DYMsg(r6, @selector(viewControllers));
    r9 = DYMsg(r8, @selector(indexOfObjectIdenticalTo:), r5);
    if (!r7) goto label_0x2fcc30;
    if (r7 != r5) goto label_0x2fcc54;

label_0x2fcc30: ;
    goto label_0x2fce78;

label_0x2fcc38: ;

label_0x2fcc3c: ;
    return 0;

label_0x2fcc54: ;
    r10 = DYMsg(r6, @selector(viewControllers));
    r11 = DYMsg(r10, @selector(count));
    if ((r9 + 1) >= r11) goto label_0x2fcde8;
    r12 = DYMsg(r7, @selector(viewIfLoaded));
    r13 = DYMsg(r12, @selector(window));
    if (!r13) goto label_0x2fcdf0;
    r14 = DYMsg(0, @selector(aisle));
    r15 = hook_or_fn_0x2fc630(r14, @"targetController");

label_0x2fcce8: ;
    if (0 == 8) goto label_0x2fcdfc;
    r16 = DYMsg(r7, @selector(isBeingDismissed));
    if ((r16 & 1)) goto label_0x2fcdfc;
    r17 = DYMsg(r7, @selector(isMovingFromParentViewController));
    if ((r17 & 1)) goto label_0x2fcdfc;
    r18 = hook_or_fn_0x2fc878(r7, r6);
    if (r18 != r7) goto label_0x2fce60;
    r19 = DYMsg(r7, @selector(viewIfLoaded));
    r20 = DYMsg(r19, @selector(window));
    r21 = DYMsg(r7, @selector(viewIfLoaded));
    r22 = DYMsg(r21, @selector(window));
    if (r20 != r22) goto label_0x2fce04;
    if (!((r7 == r20) & 1)) goto label_0x2fcd98;
    goto label_0x2fcdb8;

label_0x2fcd98: ;
    r23 = DYMsg(0, @selector(aisle));
    r24 = hook_or_fn_0x2fdaa4(r7, r23);

label_0x2fcdb8: ;
    r25 = hook_or_fn_0x2fd9fc(r7);
    if (!r25) goto label_0x2fce14;
    if (r25 == r7) goto label_0x2fce60;
    goto label_0x2fcce8;

label_0x2fcde8: ;
    goto label_0x2fce74;

label_0x2fcdf0: ;
    goto label_0x2fce78;
    goto label_0x2fce68;

label_0x2fce04: ;
    goto label_0x2fce68;

label_0x2fce14: ;
    if (!r5) goto label_0x2fce5c;
    r26 = hook_or_fn_0x2fc754(r25, @"hasReleaseAudience", "Bc", "");
    if (!r26) goto label_0x2fce8c;
    r27 = hook_or_fn_0x2f751c(r25, @"hasReleaseAudience", "Bc", "");
    r28 = DYMsg(r27, @selector(boolValue));
    if (!(r28 & 1)) goto label_0x2fce88;
    goto label_0x2fd174;

label_0x2fce5c: ;

label_0x2fce68: ;
    goto label_0x2fcc3c;

label_0x2fce88: ;

label_0x2fce8c: ;
    r29 = DYMsg(((0 >= 8) ? DYVal(0 ) : DYVal(0)), @selector(target));
    r30 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"room");
    r31 = hook_or_fn_0x2fc698(r25, @"room");
    r32 = DYMsg(r30, @selector(isEqual:), r31);
    if (!r5) goto label_0x2fcef4;
    if ((r32 & 1)) goto label_0x2fcef8;

label_0x2fcee4: ;
    goto label_0x2fce64;

label_0x2fcef4: ;
    if (!0) goto label_0x2fcee4;

label_0x2fcef8: ;
    r33 = DYMsg(((0 >= 8) ? DYVal(0 ) : DYVal(0)), @selector(target));
    r34 = DYMsg(r33, @selector(objectForKeyedSubscript:), @"room");
    r35 = DYMsg(objc_getClass("DY778LiveRoomPlayerProbe"), @selector(captureFromOwner:room:), r25, r34);
    r36 = DYMsg(r35, @selector(rendered));
    r37 = hook_or_fn_0x2fc630(r25, @"roomGuarder", r25, r34);
    r38 = hook_or_fn_0x2fc630(r37, @"roomModel", r25, r34);
    r39 = DYMsg(((0 >= 8) ? DYVal(0 ) : DYVal(0)), @selector(target));
    r40 = DYMsg(r39, @selector(objectForKeyedSubscript:), @"room");
    r41 = hook_or_fn_0x2fdc2c(r38, r40, @"room", r34);
    if (!r41) goto label_0x2fcfd8;
    goto label_0x2fd044;
    r42 = hook_or_fn_0x2fc630(r25, @"roomModel", @"room", r34);
    r43 = DYMsg(((0 >= 8) ? DYVal(0 ) : DYVal(0)), @selector(target));
    r44 = DYMsg(r43, @selector(objectForKeyedSubscript:), @"room");
    r45 = hook_or_fn_0x2fdc2c(r42, r44, @"room", r34);
    r46 = hook_or_fn_0x2f751c(r45, @"liveTypeAudio", @"room", r34);
    r47 = DYMsg(r46, @selector(boolValue));
    if ((r47 & 1)) goto label_0x2fd0fc;
    if (!r36) goto label_0x2fd0fc;
    r48 = DYMsg(r36, @selector(boolValue));
    if ((r48 & 1)) goto label_0x2fd0fc;
    r49 = DYMsg(((0 >= 8) ? DYVal(0 ) : DYVal(0)), @selector(visibleSince));
    if (d0 <= 0.0) goto label_0x2fd0c0;
    r50 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r51 = DYMsg(r50, @selector(systemUptime));
    r52 = DYMsg(((0 >= 8) ? DYVal(0 ) : DYVal(0)), @selector(setVisibleSince:), @"room");

label_0x2fd0c0: ;
    r53 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r54 = DYMsg(r53, @selector(systemUptime));
    r55 = DYMsg(((0 >= 8) ? DYVal(0 ) : DYVal(0)), @selector(visibleSince));
    if ((d8 - d0) <= 1.5) goto label_0x2fd0fc;
    goto label_0x2fd16c;

label_0x2fd0fc: ;
    r56 = DYMsg(((0 >= 8) ? DYVal(0 ) : DYVal(0)), @selector(setDidArrive:), 1);
    r57 = DYMsg(r5, @selector(setCurrentOwner:), r25);
    r58 = DYMsg(r5, @selector(setCurrentMember:), r7);
    r59 = DYMsg(((0 >= 8) ? DYVal(0 ) : DYVal(0)), @selector(target));
    r60 = DYMsg(r5, @selector(setCurrentTarget:), r59);
    r61 = DYMsg(r5, @selector(setRetryTarget:), 0);
    r62 = DYMsg(r5, @selector(setPending:), 0);
    r63 = DYMsg(r5, @selector(setRetired:), 0);
    r64 = DYCallSDK(objc_setAssociatedObject, r25, 0x88be87, r5, 1);
    r65 = DYMsg(r5, @selector(finishTransitionAnimated:), 1);
    r66 = DYMsg(((0 >= 8) ? DYVal(0 ) : DYVal(0)), @selector(setResult:), 0);

label_0x2fd16c: ;
    goto label_0x2fce64;

label_0x2fcba4: ;
label_0x2fcdfc: ;
label_0x2fce60: ;
label_0x2fce64: ;
label_0x2fce74: ;
label_0x2fce78: ;
label_0x2fcfd8: ;
label_0x2fd044: ;
label_0x2fd174: ;
    return (BOOL)DYVal();
}

// [0x2fd180..0x2fd258]
- (id)error {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal cond;
    r1 = DYMsg(self, @selector(failure));
    if (!r1) goto label_0x2fd1c0;
    r2 = DYMsg(self, @selector(failure));
    goto label_0x2fd24c;

label_0x2fd1c0: ;
    r3 = DYMsg(self, @selector(result));
    if (r3) goto label_0x2fd208;
    r4 = DYMsg(self, @selector(aisle));
    r5 = hook_or_fn_0x2fc630(r4, @"result");

label_0x2fd208: ;
    r6 = hook_or_fn_0x2fc630(r5, @"error");
    if (r3) goto label_0x2fd230;
    r7 = DYMsg(objc_getClass("NSError"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7);

label_0x2fd24c: ;
    return ((cond != 0) ? DYVal(r6 ) : DYVal(0));

label_0x2fd230: ;
    return (id)DYVal();
}

// [0x2fd258..0x2fd5d4]
- (void)check {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x0, local_0x28, local_0x30, local_0x78;
    DYVal stack_chk_guard, v0, v2, v3, v8, w1, w8;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x2fd2c4;
    r2 = DYMsg(self, @selector(finished));
    if ((r2 & 1)) goto label_0x2fd2c4;
    r3 = DYMsg(self, @selector(history));
    r4 = DYMsg(r3, @selector(valid));
    if (!r4) goto label_0x2fd2bc;
    r5 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r6 = DYMsg(r5, @selector(applicationState));
    if (!r6) goto label_0x2fd2d4;
    r7 = DYMsg(self, @selector(cancel));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2fd578;
    return;

label_0x2fd2d4: ;
    r8 = DYMsg(self, @selector(arrived));
    if ((r8 & 1)) goto label_0x2fd2c0;
    r9 = DYMsg(self, @selector(error));
    if (!r9) goto label_0x2fd30c;
    r10 = DYMsg(self, @selector(error));
    goto label_0x2fd3dc;

label_0x2fd30c: ;
    r11 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r12 = DYMsg(r11, @selector(systemUptime));
    r13 = DYMsg(self, @selector(deadline));
    if (d8 >= d9) goto label_0x2fd3c4;
    r14 = DYMsg(self, @selector(started));
    if ((r14 & 1)) goto label_0x2fd35c;
    r15 = DYMsg(r3, @selector(retired));
    if (!r15) goto label_0x2fd53c;
    r16 = DYMsg(r3, @selector(retired));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (!r17) goto label_0x2fd3ec;

label_0x2fd388: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2fd398;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x2fd398: ;
    r19 = DYMsg(v8[0], @selector(complete));
    if ((0 + 1) < r17) goto label_0x2fd38c;
    r20 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (r20) goto label_0x2fd388;
    goto label_0x2fd3f0;

label_0x2fd3cc: ;
    r21 = DYMsg(v0, @selector(errorWithDomain:code:userInfo:), v2, v3, 0);
    r22 = DYMsg(self, @selector(fail:), r21);
    goto label_0x2fd2c0;

label_0x2fd3ec: ;
    r23 = DYMsg(self, @selector(started));
    if (w8 != 1) goto label_0x2fd500;
    r24 = DYMsg(r3, @selector(navigation));
    r25 = DYMsg(r24, @selector(topViewController));
    if (r25 != r3) goto label_0x2fd4f8;
    r26 = DYMsg(r3, @selector(viewIfLoaded));
    r27 = DYMsg(r26, @selector(window));
    if (!r27) goto label_0x2fd4f4;
    r28 = DYMsg(r3, @selector(navigation));
    r29 = DYMsg(r28, @selector(transitionCoordinator));
    if (!(r29 == 0)) goto label_0x2fd500;
    r30 = DYMsg(self, @selector(setStarted:), 1);
    r31 = hook_or_fn_0x2fdb80(r30, 1);
    if (!r31) goto label_0x2fd548;
    r32 = DYCallSDK(NSSelectorFromString, @"enterAudienceRoomWithRoomAisle:", 1);
    r33 = DYMsg(self, @selector(aisle));
    r34 = DYMsg(r31, r32, r33);
    r35 = DYMsg(self, @selector(setResult:), r34);
    *&local_0x28 = /* weak */ self;
    r36 = DYCallSDK(dispatch_time, 0, 0x2faf080, r34);
    r37 = DYCallSDK(dispatch_after, r36, dispatch_main_q, &local_0x0);
    goto label_0x2fd2c0;
    goto label_0x2fd3cc;

label_0x2fd548: ;
    r38 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778LiveRoomRoute", 1, 0);
    r39 = DYMsg(r36, @selector(fail:), r38);
    goto label_0x2fd2c0;

label_0x2fd578: ;
    if (w1 != 1) goto label_0x2fd5d0;
    r40 = DYCallSDK(objc_begin_catch, v0);
    r41 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778LiveRoomRoute", 1, 0);
    r42 = DYMsg(r36, @selector(fail:), r41);
    r43 = DYCallSDK(objc_end_catch, r40, r41, 1);
    goto label_0x2fd2c0;
    r44 = DYCallSDK(objc_end_catch, r43, r41, 1);
    goto label_0x2fd5d0;
    r45 = __Unwind_Resume(r44, r41, 1);

label_0x2fd2bc: ;
label_0x2fd2c0: ;
label_0x2fd2c4: ;
label_0x2fd35c: ;
label_0x2fd38c: ;
label_0x2fd3c4: ;
label_0x2fd3dc: ;
label_0x2fd3f0: ;
label_0x2fd4f4: ;
label_0x2fd4f8: ;
label_0x2fd500: ;
label_0x2fd53c: ;
label_0x2fd5d0: ;
    return;
}

// [0x2fd5d4..0x2fd610]
- (void)fail:(id)fail {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(stopped));
    if ((r1 & 1)) goto label_0x2fd604;
    r2 = DYMsg(self, @selector(didArrive));
    if ((r2 & 1)) goto label_0x2fd604;
    r3 = DYMsg(self, @selector(setFailure:), fail);
    r4 = DYMsg(self, @selector(cancel));

label_0x2fd604: ;
    return;
}

// [0x2fd610..0x2fd91c]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal v0, w1;
    r1 = DYMsg(self, @selector(stopped));
    if (!(r1 & 1)) goto label_0x2fd634;
    return;

label_0x2fd634: ;
    r2 = DYMsg(self, @selector(arrived));
    r3 = DYMsg(self, @selector(setStopped:), 1);
    if (!r2) goto label_0x2fd670;
    r4 = DYMsg(self, @selector(setAisle:), 0);
    DYMsg(self, @selector(setResult:), 0);
    return;

label_0x2fd670: ;
    r5 = DYMsg(v0, @selector(history));
    r6 = DYMsg(self, @selector(aisle));
    r7 = hook_or_fn_0x2fc630(r6, @"roomContext");
    r8 = hook_or_fn_0x2fc754(r7, @"setForbidEnter:", "v", "B");
    if (!r8) goto label_0x2fd6d4;
    r9 = DYMsg(r7, @selector(setValue:forKey:), kCFBooleanTrue, @"forbidEnter");

label_0x2fd6d4: ;
    r10 = DYMsg(self, @selector(aisle));
    r11 = hook_or_fn_0x2fc754(r10, @"cancelRoomAisle", "v", "");
    if (!r11) goto label_0x2fd728;
    r12 = DYMsg(self, @selector(aisle));
    r13 = DYCallSDK(NSSelectorFromString, @"cancelRoomAisle", @"cancelRoomAisle", "v", "");
    r14 = DYMsg(r12, r13, "v");

label_0x2fd72c: ;
    r15 = DYMsg(r5, @selector(navigation));
    r16 = DYMsg(r15, @selector(topViewController));
    if (!r16) goto label_0x2fd7a0;

label_0x2fd760: ;
    if (0 >= 8) goto label_0x2fd7a0;
    r17 = hook_or_fn_0x2fd9fc(r16);
    if (!r17) goto label_0x2fd79c;
    if (r17 == r16) goto label_0x2fd79c;
    if (!r17) goto label_0x2fd7a0;
    goto label_0x2fd760;

label_0x2fd7a0: ;
    r18 = DYMsg(r5, @selector(changing));
    if ((r18 & 1)) goto label_0x2fd838;
    if (r16 == r5) goto label_0x2fd838;
    r19 = DYMsg(self, @selector(aisle));
    r20 = hook_or_fn_0x2fdaa4(r16, r19);
    if (!r20) goto label_0x2fd7d8;
    goto label_0x2fd7fc;

label_0x2fd7d8: ;
    r21 = DYMsg(self, @selector(aisle));
    r22 = hook_or_fn_0x2fdaa4(r17, r21);
    if (!r22) goto label_0x2fd838;
    r23 = DYMsg(r5, @selector(setChanging:), 1);
    r24 = hook_or_fn_0x2fbf74(r17, r16, 1);
    if (!r24) goto label_0x2fd82c;
    r25 = DYMsg(r5, @selector(setRetired:), r24);
    r26 = DYMsg(r5, @selector(removeLiveMember));
    r27 = DYMsg(r5, @selector(setChanging:), 0);

label_0x2fd838: ;
    r28 = DYMsg(r5, @selector(pending));
    if (r28 != self) goto label_0x2fd85c;
    r29 = DYMsg(r5, @selector(setPending:), 0);
    r30 = DYMsg(r5, @selector(finishTransitionAnimated:), 0);
    r31 = DYMsg(self, @selector(userClosed));
    if ((r31 & 1)) goto label_0x2fd8e0;
    r32 = DYMsg(self, @selector(failure));
    r33 = DYMsg(r5, @selector(valid));
    if (!r33) goto label_0x2fd8c4;
    r34 = DYMsg(r5, @selector(retired));
    goto label_0x2fd8c8;

label_0x2fd8c4: ;
    r35 = DYMsg(r5, @selector(showStatus:loading:canRetry:), ((r32 == 0) ? DYVal(@"切换已取消，可重新进入或返回上一房间" ) : DYVal(@"暂时无法进入直播间，可重试或返回上一房间")), 0, 0);
    if (!r33) goto label_0x2fd8dc;
    r36 = DYMsg(self, @selector(setResult:), 0);
    r37 = DYMsg(self, @selector(setAisle:), 0);
    return;
    if (w1 != 1) goto label_0x2fd918;
    r38 = DYCallSDK(objc_begin_catch, r5, 0, 0);
    r39 = DYCallSDK(objc_end_catch, r38, 0, 0);
    goto label_0x2fd72c;

label_0x2fd918: ;
    r40 = __Unwind_Resume();

label_0x2fd728: ;
label_0x2fd79c: ;
label_0x2fd7fc: ;
label_0x2fd82c: ;
label_0x2fd85c: ;
label_0x2fd8c8: ;
label_0x2fd8dc: ;
label_0x2fd8e0: ;
    return;
}

// [0x2fd91c..0x2fd920]
- (BOOL)sourceExited {
    return self->_sourceExited;
}

// [0x2fd920..0x2fd924]
- (void)setSourceExited:(BOOL)sourceExited {
    self->_sourceExited = sourceExited;
    return;
}

// [0x2fd924..0x2fd928]
- (id)aisle {
    return self->_aisle;
}

// [0x2fd928..0x2fd944]
- (void)setAisle:(id)aisle {
    self->_aisle = aisle;
    return;
}

// [0x2fd944..0x2fd948]
- (id)result {
    return self->_result;
}

// [0x2fd948..0x2fd964]
- (void)setResult:(id)result {
    self->_result = result;
    return;
}

// [0x2fd964..0x2fd978]
- (id)history {
    return self->_history;
}

// [0x2fd978..0x2fd97c]
- (void)setHistory:(id)history {
    self->_history = history;
    return;
}

// [0x2fd97c..0x2fd980]
- (id)target {
    return self->_target;
}

// [0x2fd980..0x2fd984]
- (void)setTarget:(id)target {
    self->_target = target;
    return;
}

// [0x2fd984..0x2fd988]
- (id)failure {
    return self->_failure;
}

// [0x2fd988..0x2fd9a4]
- (void)setFailure:(id)failure {
    self->_failure = failure;
    return;
}

// [0x2fd9a4..0x2fd9a8]
- (BOOL)stopped {
    return self->_stopped;
}

// [0x2fd9a8..0x2fd9ac]
- (void)setStopped:(BOOL)stopped {
    self->_stopped = stopped;
    return;
}

// [0x2fd9ac..0x2fd9b0]
- (BOOL)didArrive {
    return self->_didArrive;
}

// [0x2fd9b0..0x2fd9b4]
- (void)setDidArrive:(BOOL)didArrive {
    self->_didArrive = didArrive;
    return;
}

// [0x2fd9b4..0x2fd9b8]
- (BOOL)userClosed {
    return self->_userClosed;
}

// [0x2fd9b8..0x2fd9bc]
- (void)setUserClosed:(BOOL)userClosed {
    self->_userClosed = userClosed;
    return;
}

// [0x2fd9bc..0x2fd9c0]
- (BOOL)started {
    return self->_started;
}

// [0x2fd9c0..0x2fd9c4]
- (void)setStarted:(BOOL)started {
    self->_started = started;
    return;
}

// [0x2fd9c4..0x2fd9c8]
- (double)deadline {
    return self->_deadline;
}

// [0x2fd9c8..0x2fd9cc]
- (void)setDeadline:(double)deadline {
    self->_deadline = deadline;
    return;
}

// [0x2fd9cc..0x2fd9d0]
- (double)visibleSince {
    return self->_visibleSince;
}

// [0x2fd9d0..0x2fd9d4]
- (void)setVisibleSince:(double)visibleSince {
    self->_visibleSince = visibleSince;
    return;
}


// [0x2fdd3c..0x2fe0d0]
+ (id)startIssueFrom:(id)startIssueFrom {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x10, local_0x150, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(startIssueFrom, @selector(navigationController));
    r2 = hook_or_fn_0x2fc878(startIssueFrom, r1, startIssueFrom);
    r3 = hook_or_fn_0x2fe688(startIssueFrom, r1, startIssueFrom);
    r4 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r4) goto label_0x2fde00;
    if (!r2) goto label_0x2fde00;
    r5 = DYMsg(r1, @selector(topViewController));
    if (r5 != r2) goto label_0x2fddf4;
    r6 = DYMsg(startIssueFrom, @selector(viewIfLoaded));
    r7 = DYMsg(r6, @selector(window));
    if (!r7) goto label_0x2fddec;
    r8 = DYMsg(startIssueFrom, @selector(isBeingDismissed));
    if (!(r8 & 1)) goto label_0x2fde28;

label_0x2fddf8: ;
    if (stack_chk_guard != v8) goto label_0x2fe0cc;
    return @"当前直播界面正在切换，请稍后重试";
    r9 = DYMsg(startIssueFrom, @selector(isMovingFromParentViewController));
    if ((r9 & 1)) goto label_0x2fddf8;
    if (!r3) goto label_0x2fde7c;
    r10 = DYMsg(r3, @selector(valid));
    if (!r10) goto label_0x2fde70;
    r11 = DYMsg(r3, @selector(pending));
    if (!r11) goto label_0x2fde64;
    goto label_0x2fde70;

label_0x2fde64: ;
    r12 = DYMsg(r3, @selector(changing));
    if (!(r12 & 1)) goto label_0x2fde7c;

label_0x2fde70: ;
    goto label_0x2fde00;

label_0x2fde7c: ;
    r13 = hook_or_fn_0x2fe40c(startIssueFrom);
    if (!r13) goto label_0x2fe0b4;
    r14 = hook_or_fn_0x2fc434(startIssueFrom, r2);
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r15) goto label_0x2fdef4;

label_0x2fdec0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2fded0;
    r16 = DYCallSDK(objc_enumerationMutation, r14);
    r17 = hook_or_fn_0x2fc58c((*DYVal(v8))[0]);
    if (!(r17 & 1)) goto label_0x2fe0a4;
    if ((0 + 1) < r15) goto label_0x2fdec4;
    r18 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r18) goto label_0x2fdec0;
    r19 = hook_or_fn_0x2fdb80(r14, &local_0x90, (v29 - 0xe0));
    if (!r19) goto label_0x2fe0c0;
    r20 = DYMsg(@[@"setSourceController:", @"setRoomID:", @"setAnchorID:", @"setSecAnchorID:", @"setEnterFrom:", @"setEnterMethod:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (!r20) goto label_0x2fdfb0;

label_0x2fdf58: ;
    if ((*DYVal(v8)) == (*(*DYVal(v8)))) goto label_0x2fdf70;
    r21 = DYCallSDK(objc_enumerationMutation, @[@"setSourceController:", @"setRoomID:", @"setAnchorID:", @"setSecAnchorID:", @"setEnterFrom:", @"setEnterMethod:"]);

label_0x2fdf70: ;
    r22 = DYCallSDK(NSSelectorFromString, v8[0]);
    r23 = hook_or_fn_0x2fc7a4(DYCallSDK(NSClassFromString, @"IESLiveEnterRoomAisle"), r22, "v", "@");
    if (!r23) goto label_0x2fde00;
    if ((0 + 1) < r20) goto label_0x2fdf5c;
    r24 = DYMsg(@[@"setSourceController:", @"setRoomID:", @"setAnchorID:", @"setSecAnchorID:", @"setEnterFrom:", @"setEnterMethod:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (r24) goto label_0x2fdf58;
    r25 = DYMsg(@[@"setSingleRoom:", @"setForceSingleRoom:", @"setDisableReplace:", @"setForbidEnter:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (!r25) goto label_0x2fe038;

label_0x2fdfe4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2fdffc;
    r26 = DYCallSDK(objc_enumerationMutation, @[@"setSingleRoom:", @"setForceSingleRoom:", @"setDisableReplace:", @"setForbidEnter:"]);
    r27 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r28 = hook_or_fn_0x2fc7a4(DYCallSDK(NSClassFromString, @"IESLiveEnterRoomContext"), r27, "v", "B");
    if (!r28) goto label_0x2fde00;
    if ((0 + 1) < r25) goto label_0x2fdfe8;
    r29 = DYMsg(@[@"setSingleRoom:", @"setForceSingleRoom:", @"setDisableReplace:", @"setForbidEnter:"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xd0, 16);
    if (r29) goto label_0x2fdfe4;
    r30 = DYCallSDK(NSSelectorFromString, @"cancelRoomAisle", r27, &local_0x10, &local_0xd0);
    r31 = hook_or_fn_0x2fc7a4(DYCallSDK(NSClassFromString, @"IESLiveEnterRoomAisle"), r30, "v", "");
    if (!r31) goto label_0x2fe0c0;
    r32 = DYCallSDK(NSSelectorFromString, @"roomContext", r30, "v", "");
    r33 = hook_or_fn_0x2fc7a4(DYCallSDK(NSClassFromString, @"IESLiveEnterRoomAisle"), r32, "@", "");
    if (!r33) goto label_0x2fe0c0;
    r34 = DYCallSDK(NSSelectorFromString, @"setShowVCStyle:", r32, "@", "");
    r35 = hook_or_fn_0x2fc7a4(DYCallSDK(NSClassFromString, @"IESLiveEnterRoomContext"), r34, "v", "Q");
    if (!(r35 & 1)) goto label_0x2fe0c0;
    goto label_0x2fde00;
    goto label_0x2fde00;

label_0x2fe0b4: ;
    goto label_0x2fde00;

label_0x2fe0c0: ;
    goto label_0x2fde00;

label_0x2fe0cc: ;

label_0x2fddec: ;
label_0x2fddf4: ;
label_0x2fde00: ;
label_0x2fde28: ;
label_0x2fdec4: ;
label_0x2fded0: ;
label_0x2fdef4: ;
label_0x2fdf5c: ;
label_0x2fdfb0: ;
label_0x2fdfe8: ;
label_0x2fdffc: ;
label_0x2fe038: ;
label_0x2fe0a4: ;
    return (id)DYVal();
}

// [0x2fe0d0..0x2fe0fc]
+ (BOOL)canStartFrom:(id)canStartFrom {
    DYVal r1;
    r1 = DYMsg(self, @selector(startIssueFrom:), canStartFrom);
    return (r1 == 0);
}

// [0x2fe0fc..0x2fe40c]
+ (id)startFrom:(id)startFrom target:(id)target {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal v30;
    r1 = hook_or_fn_0x2fc908(target, v30, startFrom, target);
    r2 = hook_or_fn_0x2fe40c(startFrom, v30, startFrom, target);
    r3 = hook_or_fn_0x2fc908(r2, v30, startFrom, target);
    if (!r1) goto label_0x2fe3f4;
    if (!r3) goto label_0x2fe3f4;
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"room");
    r5 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"room");
    r6 = DYMsg(r4, @selector(isEqual:), r5);
    if (!(r6 & 1)) goto label_0x2fe190;
    goto label_0x2fe3ec;
    r7 = DYMsg(self, @selector(canStartFrom:), startFrom);
    if (!r7) goto label_0x2fe2fc;
    r8 = DYMsg(startFrom, @selector(navigationController));
    r9 = hook_or_fn_0x2fc878(startFrom, r8, startFrom, target);
    r10 = hook_or_fn_0x2fe688(startFrom, r8, startFrom, target);
    if (r10) goto label_0x2fe224;
    r11 = DYMsg(objc_getClass("DY778RoomHistory"), @selector(new));
    r12 = DYMsg(r11, @selector(setNavigation:), r8);
    r13 = DYMsg(startFrom, @selector(viewIfLoaded));
    r14 = DYMsg(r13, @selector(window));
    r15 = DYMsg(r11, @selector(setWindow:), r14);

label_0x2fe224: ;
    r16 = DYMsg(r11, @selector(retryTarget));
    r17 = DYMsg(r11, @selector(prepareTarget:), r1);
    if (!r17) goto label_0x2fe304;
    r18 = DYMsg(r17, @selector(setSourceExited:), 0);
    r19 = DYMsg(r11, @selector(setChanging:), 1);
    r20 = DYMsg(startFrom, @selector(viewIfLoaded));
    r21 = DYMsg(r11, @selector(captureTransitionFromView:), r20);
    r22 = DYCallSDK(objc_getAssociatedObject, startFrom, 0x88be87, r20);
    r23 = DYCallSDK(objc_setAssociatedObject, startFrom, 0x88be87, r11, 1);
    r24 = hook_or_fn_0x2fbf74(startFrom, r9, r11, 1);
    if (!r24) goto label_0x2fe30c;
    r25 = DYMsg(r17, @selector(setSourceExited:), 1);
    r26 = DYMsg(r11, @selector(setRetired:), r24);
    r27 = DYMsg(r11, @selector(rooms));
    r28 = DYMsg(r27, @selector(addObject:), r3);
    if (!r10) goto label_0x2fe34c;
    r29 = DYMsg(r11, @selector(removeLiveMember));
    goto label_0x2fe3b0;

label_0x2fe2fc: ;
    goto label_0x2fe3f4;

label_0x2fe304: ;
    goto label_0x2fe3e0;
    r30 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778LiveRoomRoute", 3, 0);
    r31 = DYMsg(r17, @selector(fail:), r30);
    r32 = DYMsg(r11, @selector(setRetryTarget:), r16);
    r33 = DYCallSDK(objc_setAssociatedObject, startFrom, 0x88be87, r27, 1);
    r34 = DYMsg(r11, @selector(setChanging:), 0);
    goto label_0x2fe3d4;

label_0x2fe34c: ;
    r35 = DYMsg(r8, @selector(viewControllers));
    r36 = DYMsg(r35, @selector(indexOfObjectIdenticalTo:), r9);
    r37 = DYMsg(r8, @selector(viewControllers));
    r38 = DYMsg(r37, @selector(subarrayWithRange:), 0);
    r39 = DYMsg(r38, @selector(mutableCopy));
    r40 = DYMsg(r39, @selector(addObject:), r11);
    r41 = DYMsg(r8, @selector(setViewControllers:animated:), r39, 0);
    r42 = DYMsg(r11, @selector(setCurrentTarget:), 0);
    r43 = DYMsg(r11, @selector(setChanging:), 0);
    r44 = DYMsg(r17, @selector(check));
    return r17;

label_0x2fe190: ;
label_0x2fe30c: ;
label_0x2fe3b0: ;
label_0x2fe3d4: ;
label_0x2fe3e0: ;
label_0x2fe3ec: ;
label_0x2fe3f4: ;
    return (id)DYVal();
}

@end
