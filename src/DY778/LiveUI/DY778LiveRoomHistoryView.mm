// ============================================================================
//  DY778LiveRoomHistoryView.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveRoomHistoryView : UIViewController
//  Layout    : Binary Class @ 0x886240 | Instance Size: 88 bytes
//  Members   : 12 ivars, 12 properties, 36 methods, 35 helper/hook funcs
//  Pref Keys : DYInsFilterAdChapter
//  Class Refs: DKPromptContent, NSArray, NSDictionary, NSHashTable, NSLayoutConstraint, NSMutableSet, NSNull, NSNumber (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2f74cc..0x2f74fc]
DYVal hook_or_fn_0x2f74cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x48), arg1[0x48], 7, arg3);
    return __Block_object_assign((arg0 + 0x50), arg1[0x50], 8, arg3);
}

// [0x2f74fc..0x2f751c]
DYVal hook_or_fn_0x2f74fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2f5878(arg0, @"GET", arg1, arg2);
}

// [0x2f751c..0x2f7764] // Refs: NSDictionary, NSNull, NSObject
DYVal hook_or_fn_0x2f751c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal v0, v30, v9;
    if (!arg0) goto label_0x2f76c8;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x2f76c4;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x2f7700;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if ((r4 & 1)) goto label_0x2f769c;
    r5 = DYCallSDK(NSSelectorFromString, arg1, r3, v30, arg3);
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, r5, v30, arg3);
    if ((r6 & 1)) goto label_0x2f769c;
    r7 = DYCallSDK(object_getClass, arg0, r5, v30, arg3);
    r8 = DYCallSDK(class_getMethodImplementation, r7, @selector(valueForUndefinedKey:), v30, arg3);
    r9 = DYMsg(objc_getClass("NSObject"), @selector(class));
    r10 = DYCallSDK(class_getMethodImplementation, r9, @selector(valueForUndefinedKey:), v30, arg3);
    r11 = DYCallSDK(class_getMethodImplementation, r7, @selector(valueForKey:), v30, arg3);
    r12 = DYMsg(objc_getClass("NSObject"), @selector(class));
    r13 = DYCallSDK(class_getMethodImplementation, r12, @selector(valueForKey:), v30, arg3);
    r14 = DYMsg(arg1, @selector(substringToIndex:), 1);
    r15 = DYMsg(r14, @selector(uppercaseString));
    r16 = DYMsg(arg1, @selector(stringByReplacingCharactersInRange:withString:), 0, 1);
    r17 = DYMsg(@"get", @selector(stringByAppendingString:), r16);
    r18 = DYCallSDK(NSSelectorFromString, r17, @selector(valueForKey:), r16, 1);
    r19 = DYCallSDK(objc_opt_respondsToSelector, arg0, r18, r16, 1);
    if ((r19 & 1)) goto label_0x2f7668;
    r20 = DYMsg(@"is", @selector(stringByAppendingString:), r16);
    r21 = DYCallSDK(NSSelectorFromString, r20, r18, r16, 1);
    r22 = DYCallSDK(objc_opt_respondsToSelector, arg0, r21, r16, 1);
    if (@selector(tableHeaderContainer) != v9) goto label_0x2f7698;
    if ((r22 & 1)) goto label_0x2f7698;
    r23 = DYMsg(arg1, @selector(UTF8String));
    r24 = DYCallSDK(class_getInstanceVariable, r7, r23, r16, 1);
    if (!r24) goto label_0x2f7714;

label_0x2f769c: ;
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r26 = DYCallSDK(objc_opt_isKindOfClass, arg0, r25);
    if (!(r26 & 1)) goto label_0x2f76d0;
    r27 = DYMsg(arg0, @selector(objectForKey:), arg1);
    goto label_0x2f76e0;

label_0x2f76c8: ;
    goto label_0x2f7700;
    r28 = DYMsg(arg0, @selector(valueForKey:), arg1);

label_0x2f76e0: ;
    r29 = DYMsg(objc_getClass("NSNull"), @selector(null));
    return ((v0 == r29) ? DYVal(0 ) : DYVal(v0));

label_0x2f7714: ;
    r30 = DYMsg(@"_", @selector(stringByAppendingString:), arg1);
    r31 = DYMsg(r30, @selector(UTF8String));
    r32 = DYCallSDK(class_getInstanceVariable, v0, r31, arg1);
    if (r32) goto label_0x2f769c;
    goto label_0x2f76c8;
    if (r31 != 1) goto label_0x2f7760;
    r33 = DYCallSDK(objc_begin_catch, ((v0 == r29) ? DYVal(0 ) : DYVal(v0)), r31, arg1);
    r34 = DYCallSDK(objc_end_catch, r33, r31, arg1);
    goto label_0x2f76c8;

label_0x2f7760: ;
    r35 = __Unwind_Resume();

label_0x2f7668: ;
label_0x2f7698: ;
label_0x2f76c4: ;
label_0x2f76d0: ;
label_0x2f7700: ;
    return (DYVal)DYVal();
}

// [0x2f7764..0x2f77d0] // Refs: NSHashTable
DYVal hook_or_fn_0x2f7764(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(hashTableWithOptions:), 512);
    r2 = hook_or_fn_0x2f77d0(arg0, 0, r1, &local_0x8);
    return r2;
}

// [0x2f77d0..0x2f796c]
DYVal hook_or_fn_0x2f77d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x2f783c;
    if (arg1 > 5) goto label_0x2f783c;
    if (!(*DYVal(arg3))) goto label_0x2f7814;
    r1 = DYMsg(arg2, @selector(containsObject:), arg0);
    if (!(r1 & 1)) goto label_0x2f781c;

label_0x2f7814: ;
    goto label_0x2f783c;
    *arg3 = ((*DYVal(arg3)) - 1);
    r2 = DYMsg(arg2, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x2f796c(arg0, arg0);
    if (!r3) goto label_0x2f7858;
    if (stack_chk_guard != ((*DYVal(arg3)) - 1)) goto label_0x2f7968;
    return r3;
    r4 = DYMsg(@[@"roomID", @"roomIdStr", @"roomId", @"room_id_str", @"room_id", @"idStr", @"id_str", @"identifier"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r4) goto label_0x2f78d0;

label_0x2f787c: ;
    if ((*DYVal(v8)) == (*((*DYVal(arg3)) - 1))) goto label_0x2f788c;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"roomID", @"roomIdStr", @"roomId", @"room_id_str", @"room_id", @"idStr", @"id_str", @"identifier"]);

label_0x2f788c: ;
    r6 = hook_or_fn_0x2f751c(arg0, v8[0]);
    r7 = hook_or_fn_0x2f796c(r6, v8[0]);
    if (r7) goto label_0x2f783c;
    if ((0 + 1) < r4) goto label_0x2f7880;
    r8 = DYMsg(@[@"roomID", @"roomIdStr", @"roomId", @"room_id_str", @"room_id", @"idStr", @"id_str", @"identifier"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r8) goto label_0x2f787c;
    r9 = DYMsg(@[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"enterProcess", @"rawRoom", @"rawHTSLiveRoomModel", @"liveRoom", @"roomAisle", @"originRoom"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r9) goto label_0x2f7814;

label_0x2f78f0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2f7900;
    r10 = DYCallSDK(objc_enumerationMutation, @[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"enterProcess", @"rawRoom", @"rawHTSLiveRoomModel", @"liveRoom", @"roomAisle", @"originRoom"]);
    r11 = hook_or_fn_0x2f751c(arg0, (*DYVal(v8))[0]);
    if (r11 == 0) goto label_0x2f7938;
    r12 = hook_or_fn_0x2f77d0(r11, (arg1 + 1), arg2, arg3);
    if (r12) goto label_0x2f7958;
    if ((0 + 1) < r9) goto label_0x2f78f4;
    r13 = DYMsg(@[@"roomModel", @"roomGuarder", @"room", @"currentRoom", @"roomConfig", @"enterProcess", @"rawRoom", @"rawHTSLiveRoomModel", @"liveRoom", @"roomAisle", @"originRoom"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r13) goto label_0x2f7814;
    goto label_0x2f78f0;
    goto label_0x2f783c;

label_0x2f7968: ;

label_0x2f781c: ;
label_0x2f783c: ;
label_0x2f7858: ;
label_0x2f7880: ;
label_0x2f78d0: ;
label_0x2f78f4: ;
label_0x2f7900: ;
label_0x2f7938: ;
label_0x2f7958: ;
    return (DYVal)DYVal();
}

// [0x2f796c..0x2f7a48] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x2f796c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x2f79c8;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x2f79c4;
    r5 = DYMsg(arg0, @selector(stringValue));
    goto label_0x2f79cc;

label_0x2f79c4: ;
    r6 = DYMsg(0, @selector(length));
    if (!r6) goto label_0x2f7a24;
    r7 = DYMsg(0, @selector(length));
    if (r7 > 0x5f) goto label_0x2f7a24;
    r8 = DYMsg(0, @selector(isEqualToString:), @"0");
    if ((r8 & 1)) goto label_0x2f7a24;
    r9 = DYMsg(0, @selector(length));
    if (0 >= r9) goto label_0x2f7a3c;
    r10 = DYMsg(0, @selector(characterAtIndex:), 0);
    if (r10 < 48) goto label_0x2f7a24;
    r11 = DYMsg(0, @selector(characterAtIndex:), 0);
    if (r11 <= 57) goto label_0x2f79f4;

label_0x2f7a24: ;
    return 0;
    goto label_0x2f7a28;

label_0x2f79c8: ;
label_0x2f79cc: ;
label_0x2f79f4: ;
label_0x2f7a28: ;
label_0x2f7a3c: ;
    return (DYVal)DYVal();
}

// [0x2f7c0c..0x2f7c44]
DYVal hook_or_fn_0x2f7c0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x2f8948(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2f7c30;
    return 1;

label_0x2f7c30: ;
    return (g_data_0x88e8b0)(arg0, arg1, g_data_0x88e8b0);
}

// [0x2f7c44..0x2f7c7c]
DYVal hook_or_fn_0x2f7c44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x2f8948(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x2f7c68;
    return 1;

label_0x2f7c68: ;
    return (g_data_0x88e8c0)(arg0, arg1, g_data_0x88e8c0);
}

// [0x2f7c7c..0x2f7d0c] // Refs: NSArray
DYVal hook_or_fn_0x2f7c7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x88e8d0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2f8948(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2f7cf4;
    r3 = hook_or_fn_0x2f89e4(arg0, @selector(adChapterIndexArray), arg2, arg3);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x2f7ce4;
    r6 = DYMsg(r3, @selector(count));
    if (r6) goto label_0x2f7ce8;

label_0x2f7ce4: ;
    goto label_0x2f7cfc;
    return r1;

label_0x2f7ce8: ;
label_0x2f7cf4: ;
label_0x2f7cfc: ;
    return (DYVal)DYVal();
}

// [0x2f7d0c..0x2f7d38]
DYVal hook_or_fn_0x2f7d0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88e8e0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x2f920c(arg0, arg1, arg2, arg3);
}

// [0x2f7d38..0x2f7d70]
DYVal hook_or_fn_0x2f7d38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88e8e8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2f920c(arg0, arg1, arg2, arg3);
    return r1;
}

// [0x2f7d70..0x2f7e1c]
DYVal hook_or_fn_0x2f7d70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0;
    r1 = (g_data_0x88e8f8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2f8948(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x2f7e14;
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be82, 0, 1);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be83, 0, 1);
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be84, 0, 1);
    if (!r5) goto label_0x2f7dcc;
    r6 = DYCallSDK(objc_setAssociatedObject, r5, 0x88be85, 0, 1);
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be84, 0, 0);
    r8 = hook_or_fn_0x2f89e4(arg0, @selector(model), 0, 0);
    if (!r8) goto label_0x2f7e04;
    r9 = DYCallSDK(objc_setAssociatedObject, r8, 0x88be86, 0, 1);
    return r5;

label_0x2f7e14: ;
    return v0;

label_0x2f7dcc: ;
label_0x2f7e04: ;
    return (DYVal)DYVal();
}

// [0x2f7e1c..0x2f892c] // Refs: NSNumber, NSObject, UIResponder
DYVal hook_or_fn_0x2f7e1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18;
    DYVal r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34;
    DYVal r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50;
    DYVal r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66;
    DYVal r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81, r82;
    DYVal r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, tmp3;
    DYVal tmp4;
    DYVal local_0x120, local_0x160, local_0x1e0, local_0x268, local_0x28, local_0x70, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v30, v8, w1;
    double d14 = 0.0, d9 = 0.0;
    r1 = (g_data_0x88e900)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x2f8948(r1, arg1, v30, arg3);
    if (g_data_0x88e900 > 9218868437227405311) goto label_0x2f8844;
    if (!r2) goto label_0x2f8844;
    tmp3 = ((9218868437227405311 != 0) ? ((9218868437227405311 >= 0) ? 0 : ((g_data_0x88e900 - 1) < 4503599627370495)) : (0 + 1));
    tmp4 = ((9218868437227405311 <= 0x7ff0000000000000) ? ((9218868437227405311 != 0x7ff0000000000000) ? tmp3 : (0 + 1)) : (0 + 1));
    if (d9 > 0.0) goto label_0x2f8844;
    if ((((9218868437227405311 >= 0) ? 0 : ((g_data_0x88e900 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x2f8844;
    r5 = hook_or_fn_0x2f89e4(arg0, @selector(model), v30, arg3);
    if (!r5) goto label_0x2f8840;
    if (!arg0) goto label_0x2f7fb0;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be82, v30, arg3);
    r7 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be83, v30, arg3);
    r8 = DYMsg(r6, @selector(count));
    if (!r8) goto label_0x2f7f2c;
    r9 = hook_or_fn_0x2f8a7c(r7, r5, v30, arg3);
    if (!r9) goto label_0x2f7f2c;
    goto label_0x2f8284;

label_0x2f7f2c: ;
    r10 = hook_or_fn_0x2f8b10(arg0, @"chapterController");
    if (!r10) goto label_0x2f7fc4;

label_0x2f7f4c: ;
    r11 = hook_or_fn_0x2f89e4(v8[0x1e0]);
    r12 = hook_or_fn_0x2f8b64(v0, v8[0x1e0]);
    r13 = DYMsg(r12, @selector(count));
    if (!r13) goto label_0x2f7fb8;
    if (!r11) goto label_0x2f7f90;
    r14 = hook_or_fn_0x2f8a7c(r11, r6);
    if (!r14) goto label_0x2f7fb8;
    r15 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be82, r12, 1);
    r16 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be83, r6, 1);
    goto label_0x2f8278;

label_0x2f7fb0: ;
    goto label_0x2f8290;
    goto label_0x2f8098;

label_0x2f7fc4: ;
    if (g_data_0x88e910 != -1) goto label_0x2f8858;
    r17 = DYMsg(g_data_0x88e908, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x268, 16);
    if (!r17) goto label_0x2f8094;

label_0x2f8008: ;

label_0x2f800c: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x2f801c;
    r18 = DYCallSDK(objc_enumerationMutation, g_data_0x88e908);

label_0x2f801c: ;
    r19 = hook_or_fn_0x2f8b10(arg0, v8[0]);
    if (!r19) goto label_0x2f807c;
    r20 = hook_or_fn_0x2f8b64(r19, v8[0]);
    r21 = DYMsg(r20, @selector(count));
    if (r21) goto label_0x2f8698;
    r22 = hook_or_fn_0x2f8b10(r19, @"chapterController");
    if (!(r22 == 0)) goto label_0x2f86b8;
    if ((0 + 1) < r17) goto label_0x2f800c;
    r23 = DYMsg(g_data_0x88e908, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x268, 16);
    if (r23) goto label_0x2f8008;

label_0x2f8094: ;
    r24 = DYCallSDK(objc_sync_enter, g_data_0x88e8a0);
    r25 = DYMsg(g_data_0x88e8a0, @selector(allObjects));
    r26 = DYCallSDK(objc_sync_exit, g_data_0x88e8a0);
    r27 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1e0, 16);
    if (!r27) goto label_0x2f8194;

label_0x2f80e8: ;

label_0x2f80f4: ;
    if ((*DYVal(v8)) == (*&local_0xa0)) goto label_0x2f8104;
    r28 = DYCallSDK(objc_enumerationMutation, r25);

label_0x2f8104: ;
    r29 = hook_or_fn_0x2f89e4(v8[0], @selector(awemeModel));
    if (r29 == r6) goto label_0x2f812c;
    goto label_0x2f817c;

label_0x2f812c: ;
    r30 = hook_or_fn_0x2f8b64(v8[0]);
    r31 = DYMsg(r30, @selector(count));
    if (!r31) goto label_0x2f8168;
    r32 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be82, r30, 1);
    r33 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be83, r6, 1);

label_0x2f8168: ;
    if (!(r31 == 0)) goto label_0x2f8274;
    if ((0 + 1) < r27) goto label_0x2f80f4;
    r34 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1e0, 16);
    if (r34) goto label_0x2f80e8;
    r35 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x160, 16);
    if (!r35) goto label_0x2f8270;

label_0x2f81c0: ;

label_0x2f81cc: ;
    if ((*DYVal(v8)) == (*&local_0xa0)) goto label_0x2f81dc;
    r36 = DYCallSDK(objc_enumerationMutation, r25);

label_0x2f81dc: ;
    r37 = hook_or_fn_0x2f89e4(v8[0], @selector(awemeModel));
    r38 = hook_or_fn_0x2f8a7c(r37, r6);
    if (!(r38 & 1)) goto label_0x2f8254;
    r39 = hook_or_fn_0x2f8b64(v8[0], r6);
    r40 = DYMsg(r39, @selector(count));
    if (!r40) goto label_0x2f823c;
    r41 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be82, r39, 1);
    r42 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be83, r6, 1);

label_0x2f823c: ;
    if (!(r40 == 0)) goto label_0x2f8274;
    goto label_0x2f8258;
    if ((0 + 1) < r35) goto label_0x2f81cc;
    r43 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x160, 16);
    if (r43) goto label_0x2f81c0;

label_0x2f8270: ;

label_0x2f8278: ;

label_0x2f8290: ;
    r44 = DYMsg(0, @selector(count));
    if (!r44) goto label_0x2f8838;
    if (!arg0) goto label_0x2f8308;
    r45 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be84);
    if (!r45) goto label_0x2f82e4;
    r46 = DYCallSDK(objc_opt_respondsToSelector, r45, @selector(setPlayerSeekTime:completion:));
    if (!(r46 & 1)) goto label_0x2f82e4;
    goto label_0x2f83cc;
    r47 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setPlayerSeekTime:completion:));
    if (!(r47 & 1)) goto label_0x2f8310;
    r48 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be84, arg0, 0);
    goto label_0x2f83cc;

label_0x2f8308: ;
    goto label_0x2f83d0;

label_0x2f8310: ;
    if (g_data_0x88e930 != -1) goto label_0x2f8870;
    r49 = DYMsg(g_data_0x88e928, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x268, 16);
    if (!r49) goto label_0x2f83b0;

label_0x2f8354: ;

label_0x2f8358: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x2f8368;
    r50 = DYCallSDK(objc_enumerationMutation, g_data_0x88e928);

label_0x2f8368: ;
    r51 = hook_or_fn_0x2f8b10(arg0, v8[0]);
    if (!r51) goto label_0x2f8390;
    r52 = DYCallSDK(objc_opt_respondsToSelector, r51, @selector(setPlayerSeekTime:completion:));
    if ((r52 & 1)) goto label_0x2f83bc;
    if ((0 + 1) < r49) goto label_0x2f8358;
    r53 = DYMsg(g_data_0x88e928, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x268, 16);
    if (r53) goto label_0x2f8354;
    goto label_0x2f83cc;
    r54 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be84, 0, 0);
    if (!0) goto label_0x2f8834;
    r55 = DYCallSDK(objc_getAssociatedObject, 0, 0x88be85, 0, 0);
    if (!(r55 == 0)) goto label_0x2f8834;
    r56 = hook_or_fn_0x2f8bc4(r6, 0x88be85, 0, 0);
    r57 = DYMsg(0, @selector(count));
    if (0 >= r57) goto label_0x2f8830;
    r58 = DYMsg(0, @selector(objectAtIndexedSubscript:), 0);
    if ((((r58 != 0) ? 0x5c0000 : (0 + 1)) & 1)) goto label_0x2f8668;
    r59 = DYCallSDK(object_getClass, r58, 0x88be85, 0, 0);
    r60 = DYCallSDK(class_getInstanceMethod, r59, @selector(isAd), 0, 0);
    if (!r60) goto label_0x2f8668;
    r61 = DYCallSDK(method_getReturnType, r60, &local_0x268, 16, 0);
    r62 = hook_or_fn_0x2f8c28(&local_0x268, &local_0x268, 16, 0);
    if (((*DYVal(r62)) - 0x42) < 2) goto label_0x2f84f0;
    if ((*DYVal(r62)) == 64) goto label_0x2f861c;
    if ((*DYVal(r62)) == 0x49) goto label_0x2f8534;
    if ((*DYVal(r62)) == 0x4c) goto label_0x2f854c;
    if ((*DYVal(r62)) == 0x51) goto label_0x2f854c;
    if ((*DYVal(r62)) == 0x53) goto label_0x2f8534;
    if ((*DYVal(r62)) == 0x73) goto label_0x2f851c;
    if ((*DYVal(r62)) == 0x69) goto label_0x2f851c;
    if ((*DYVal(r62)) == 0x6c) goto label_0x2f8504;
    if ((*DYVal(r62)) == 0x71) goto label_0x2f8504;
    if ((*DYVal(r62)) != 0x63) goto label_0x2f8664;
    r63 = DYMsg(r58, @selector(isAd));
    if (r63) goto label_0x2f8564;
    goto label_0x2f866c;
    r64 = DYMsg(r58, @selector(isAd));
    goto label_0x2f8560;
    r65 = DYMsg(r58, @selector(isAd));
    goto label_0x2f8560;
    r66 = DYMsg(r58, @selector(isAd));
    goto label_0x2f8560;
    r67 = DYMsg(r58, @selector(isAd));

label_0x2f8560: ;
    if (((r67 == 0) & 1)) goto label_0x2f866c;
    r68 = hook_or_fn_0x2f8c5c(r58, @selector(timestamp));
    if (v8 != -1) goto label_0x2f866c;
    r69 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v2);
    r70 = DYMsg(r56, @selector(containsObject:), r69);
    if ((r70 & 1)) goto label_0x2f8668;
    r71 = DYMsg(0, @selector(count));
    if ((0 + 1) >= r71) goto label_0x2f8608;
    r72 = DYMsg(0, @selector(objectAtIndexedSubscript:), (0 + 1));
    r73 = hook_or_fn_0x2f8c5c(r72, @selector(timestamp), (0 + 1));
    if (@selector(iconOnlyMode) <= 9218868437227405311) goto label_0x2f8608;

label_0x2f8608: ;
    if (d9 > d14) goto label_0x2f86cc;
    goto label_0x2f8668;
    r74 = DYMsg(r58, @selector(isAd));
    r75 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r76 = DYCallSDK(objc_opt_isKindOfClass, r74, r75);
    if (!(r76 & 1)) goto label_0x2f8660;
    r77 = DYMsg(r74, @selector(boolValue));
    if ((r77 & 1)) goto label_0x2f8564;
    goto label_0x2f866c;

label_0x2f8664: ;
    goto label_0x2f8430;
    goto label_0x2f867c;

label_0x2f867c: ;
    if (w1 != 1) goto label_0x2f8924;
    r78 = DYCallSDK(objc_begin_catch, v0);
    r79 = DYCallSDK(objc_end_catch, r78);
    goto label_0x2f8664;
    r80 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be82, 0, 1);
    r81 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be83, @selector(searchChanged), 1);
    goto label_0x2f827c;
    goto label_0x2f7f4c;

label_0x2f86cc: ;
    r82 = DYMsg(objc_getClass("NSObject"), @selector(new));
    r83 = DYCallSDK(objc_setAssociatedObject, 0, 0x88be85, r82, 1);
    *&local_0x268 = /* weak */ 0;
    *&local_0x1e0 = /* weak */ r6;
    r84 = DYMsg(objc_getClass("UIResponder"), @selector(class));
    r85 = DYCallSDK(objc_opt_isKindOfClass, arg0, r84, r82, 1);
    *&local_0x160 = /* weak */ ((w1 != 1) ? DYVal(arg0 ) : DYVal(0));
    r86 = DYCallSDK(dispatch_time, 0, 0x9502f900, r82, 1);
    r87 = DYCallSDK(dispatch_after, r86, dispatch_main_q, &local_0x70, 1);
    r88 = DYMsg(0, @selector(setPlayerSeekTime:completion:), &local_0x28, 1);
    if (stack_chk_guard != &hook_or_fn_0x2f8e30) goto label_0x2f8888;
    return r6;

label_0x2f8858: ;
    r89 = DYCallSDK(dispatch_once, 0x88e910, __global_block_0x2f9090);
    goto label_0x2f7fd8;

label_0x2f8870: ;
    r90 = DYCallSDK(dispatch_once, 0x88e930, __global_block_0x2f9078);
    goto label_0x2f8320;

label_0x2f8888: ;
    if (w1 != 1) goto label_0x2f88e8;
    r91 = DYCallSDK(objc_begin_catch, v0);
    r92 = DYCallSDK(objc_getAssociatedObject, 0, 0x88be85);
    if (!(r92 == r82)) goto label_0x2f88d4;
    r93 = DYCallSDK(objc_setAssociatedObject, 0, 0x88be85, 0, 1);
    r94 = DYCallSDK(objc_end_catch, r91, 0x88be85, 0, 1);
    goto label_0x2f87e8;
    r95 = DYCallSDK(objc_end_catch, r94, 0x88be85, 0, 1);
    goto label_0x2f8904;
    goto label_0x2f8924;
    r96 = DYCallSDK(objc_sync_exit, (r92 == r82), 0x88be85, 0, 1);
    goto label_0x2f8924;

label_0x2f8924: ;
    r97 = __Unwind_Resume(r96);

label_0x2f7f90: ;
label_0x2f7fb8: ;
label_0x2f7fd8: ;
label_0x2f807c: ;
label_0x2f8098: ;
label_0x2f817c: ;
label_0x2f8194: ;
label_0x2f8254: ;
label_0x2f8258: ;
label_0x2f8274: ;
label_0x2f827c: ;
label_0x2f8284: ;
label_0x2f82e4: ;
label_0x2f8320: ;
label_0x2f8390: ;
label_0x2f83b0: ;
label_0x2f83bc: ;
label_0x2f83cc: ;
label_0x2f83d0: ;
label_0x2f8430: ;
label_0x2f84f0: ;
label_0x2f8504: ;
label_0x2f851c: ;
label_0x2f8534: ;
label_0x2f854c: ;
label_0x2f8564: ;
label_0x2f861c: ;
label_0x2f8660: ;
label_0x2f8668: ;
label_0x2f866c: ;
label_0x2f8698: ;
label_0x2f86b8: ;
label_0x2f87e8: ;
label_0x2f8830: ;
label_0x2f8834: ;
label_0x2f8838: ;
label_0x2f8840: ;
label_0x2f8844: ;
label_0x2f88d4: ;
label_0x2f88e8: ;
label_0x2f8904: ;
    return (DYVal)DYVal();
}

// [0x2f892c..0x2f8948] // GlobalBlock struct @ 0x746bb8 | Keys: DYInsFilterAdChapter
DYVal __global_block_invoke_0x2f892c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsFilterAdChapter", @"跳过长视频广告章节", @"自动跳过长视频中标记为广告或推广的章节片段", arg3);
}

// [0x2f8948..0x2f89e4] // Keys: DYInsFilterAdChapter | Refs: NSUserDefaults
DYVal hook_or_fn_0x2f8948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2f8984;
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfc0, arg1, arg2, arg3);
    if (g_data_0x88be80 != 1) goto label_0x2f898c;
    goto label_0x2f89cc;

label_0x2f8984: ;
    goto label_0x2f89d8;

label_0x2f898c: ;
    r3 = DYCallSDK(os_unfair_lock_unlock, 0x88bfc0);
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(boolForKey:), @"DYInsFilterAdChapter");
    r6 = DYCallSDK(os_unfair_lock_lock, 0x88bfc0, @"DYInsFilterAdChapter");
    g_data_0x88be81 = r5;
    g_data_0x88be80 = 1;

label_0x2f89cc: ;
    r7 = DYCallSDK(os_unfair_lock_unlock, 0x88bfc0);

label_0x2f89d8: ;
    return v0;
}

// [0x2f89e4..0x2f8a7c]
DYVal hook_or_fn_0x2f89e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    if (!arg0) goto label_0x2f8a5c;
    if (!arg1) goto label_0x2f8a5c;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(class_getInstanceMethod, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x2f8a58;
    r3 = DYCallSDK(method_getReturnType, r2, &local_0x8, 16, arg3);
    r4 = hook_or_fn_0x2f8c28(&local_0x8, &local_0x8, 16, arg3);
    if ((*DYVal(r4)) != 64) goto label_0x2f8a58;
    r5 = DYMsg(arg0, arg1, 16);
    goto label_0x2f8a5c;
    if (arg1 != 1) goto label_0x2f8a78;
    r6 = DYCallSDK(objc_begin_catch, r5, arg1, 16, arg3);
    r7 = DYCallSDK(objc_end_catch, r6, arg1, 16, arg3);

label_0x2f8a58: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x2f8a74;
    return 0;

label_0x2f8a74: ;

label_0x2f8a78: ;
    r8 = __Unwind_Resume();

label_0x2f8a5c: ;
    return (DYVal)DYVal();
}

// [0x2f8a7c..0x2f8b10]
DYVal hook_or_fn_0x2f8a7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x2f8ae0;
    if (arg0 == arg1) goto label_0x2f8af8;
    r1 = hook_or_fn_0x2f90a8(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2f90a8(arg1, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(length));
    if (!r3) goto label_0x2f8ae8;
    r4 = DYMsg(r2, @selector(length));
    if (!r4) goto label_0x2f8ae8;
    r5 = DYMsg(r1, @selector(isEqualToString:), r2);
    goto label_0x2f8aec;

label_0x2f8ae0: ;
    goto label_0x2f8afc;

label_0x2f8ae8: ;
    goto label_0x2f8afc;

label_0x2f8af8: ;
    return 1;

label_0x2f8aec: ;
label_0x2f8afc: ;
    return (DYVal)DYVal();
}

// [0x2f8b10..0x2f8b64]
DYVal hook_or_fn_0x2f8b10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x2f8b4c;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x2f89e4(arg0, r2, arg2, arg3);
    goto label_0x2f8b50;

label_0x2f8b4c: ;
    return 0;

label_0x2f8b50: ;
    return (DYVal)DYVal();
}

// [0x2f8b64..0x2f8bc4] // Refs: NSArray
DYVal hook_or_fn_0x2f8b64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x2f8ba4;
    r1 = hook_or_fn_0x2f89e4(arg0, @selector(chapterPointList), arg2, arg3);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2f8bac;
    r4 = DYMsg(r1, @selector(count));
    goto label_0x2f8bb0;

label_0x2f8ba4: ;
    goto label_0x2f8bb8;

label_0x2f8bac: ;

label_0x2f8bb8: ;
    return 0;

label_0x2f8bb0: ;
    return (DYVal)DYVal();
}

// [0x2f8bc4..0x2f8c28] // Refs: NSMutableSet
DYVal hook_or_fn_0x2f8bc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be86, arg2, arg3);
    if (r1) goto label_0x2f8c18;
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be86, r2, 1);
    return r2;

label_0x2f8c18: ;
    return (DYVal)DYVal();
}

// [0x2f8c28..0x2f8c5c]
DYVal hook_or_fn_0x2f8c28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;

label_0x2f8c34: ;
    if (((*DYVal(v0)) - 0x4e) == 36) goto label_0x2f8c58;
    goto label_0x2f8c34;

label_0x2f8c58: ;
    return v0;
}

// [0x2f8c5c..0x2f8de0]
DYVal hook_or_fn_0x2f8c5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x8;
    DYVal stack_chk_guard, v2, v9, w1;
    if (!arg0) goto label_0x2f8db4;
    if (!arg1) goto label_0x2f8db4;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(class_getInstanceMethod, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x2f8db0;
    r3 = DYCallSDK(method_getReturnType, r2, &local_0x8, 16, arg3);
    r4 = hook_or_fn_0x2f8c28(&local_0x8, &local_0x8, 16, arg3);
    if (((*DYVal(r4)) - 0x64) <= 8) goto label_0x2f8cf0;
    if ((*DYVal(r4)) == 64) goto label_0x2f8d60;
    if ((*DYVal(r4)) == 0x49) goto label_0x2f8d44;
    if ((*DYVal(r4)) == 0x4c) goto label_0x2f8d34;
    if ((*DYVal(r4)) == 0x51) goto label_0x2f8d34;
    if ((*DYVal(r4)) == 0x53) goto label_0x2f8d44;
    if ((*DYVal(r4)) == 0x71) goto label_0x2f8d18;
    if ((*DYVal(r4)) == 0x73) goto label_0x2f8d28;
    goto label_0x2f8db4;

label_0x2f8cf0: ;
    return ((0x2f8d08 + (DYVal(0x5c22e7)[v9] << 2)))();
    r5 = DYMsg(arg0, arg1, v2);
    goto label_0x2f8db4;
    r6 = DYMsg(arg0, arg1, v2);
    goto label_0x2f8db4;
    r7 = DYMsg(arg0, arg1, v2);
    goto label_0x2f8db4;
    r8 = DYMsg(arg0, arg1, v2);
    goto label_0x2f8db4;
    r9 = DYMsg(arg0, arg1, v2);
    goto label_0x2f8db4;
    r10 = DYMsg(arg0, arg1, v2);
    goto label_0x2f8db4;
    r11 = DYMsg(arg0, arg1, v2);
    r12 = DYCallSDK(objc_opt_respondsToSelector, r11, @selector(doubleValue));
    if (!(r12 & 1)) goto label_0x2f8d90;
    r13 = DYMsg(r11, @selector(doubleValue));
    goto label_0x2f8d94;
    goto label_0x2f8db4;
    goto label_0x2f8da0;

label_0x2f8da0: ;
    if (w1 != 1) goto label_0x2f8ddc;
    r14 = DYCallSDK(objc_begin_catch);
    r15 = DYCallSDK(objc_end_catch, r14);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2f8dd8;
    return arg0;

label_0x2f8dd8: ;

label_0x2f8ddc: ;
    r16 = __Unwind_Resume();

label_0x2f8d18: ;
label_0x2f8d28: ;
label_0x2f8d34: ;
label_0x2f8d44: ;
label_0x2f8d60: ;
label_0x2f8d90: ;
label_0x2f8d94: ;
label_0x2f8db0: ;
label_0x2f8db4: ;
    return (DYVal)DYVal();
}

// [0x2f8de0..0x2f8e30]
DYVal hook_or_fn_0x2f8de0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x28)) goto label_0x2f8e24;
    r1 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x28), 0x88be85, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x2f8e24;
    r2 = DYCallSDK(objc_setAssociatedObject, *(arg0 + 0x28), 0x88be85, 0, 1);

label_0x2f8e24: ;
    return *(arg0 + 0x28);
}

// [0x2f8e30..0x2f8ebc]
DYVal hook_or_fn_0x2f8e30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x30);
}

// [0x2f8ebc..0x2f8ee4]
DYVal hook_or_fn_0x2f8ebc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), arg2, arg3);
}

// [0x2f8ee4..0x2f8f0c]
DYVal hook_or_fn_0x2f8ee4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x20];
}

// [0x2f8f0c..0x2f8fc4]
DYVal hook_or_fn_0x2f8f0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    if (!*(arg0 + 0x30)) goto label_0x2f8f54;
    r1 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x30), 0x88be85, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x2f8f54;
    r2 = DYCallSDK(objc_setAssociatedObject, *(arg0 + 0x30), 0x88be85, 0, 1);

label_0x2f8f54: ;
    if (arg0[0x48] != 1) goto label_0x2f8fb8;
    if (!*(arg0 + 0x38)) goto label_0x2f8f88;
    r3 = hook_or_fn_0x2f8bc4(*(arg0 + 0x38));
    r4 = DYMsg(r3, @selector(addObject:), arg0[0x28]);
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg0[0x28]);
    return *(arg0 + 0x30);

label_0x2f8f88: ;
label_0x2f8fb8: ;
    return (DYVal)DYVal();
}

// [0x2f8fc4..0x2f9078] // Refs: DKPromptContent, UIImpactFeedbackGenerator, UIResponder
DYVal hook_or_fn_0x2f8fc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r2 = DYMsg(r1, @selector(prepare));
    r3 = DYMsg(r1, @selector(impactOccurred));
    r4 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r5 = DYMsg(r4, @selector(setTitle:), @"已跳过广告章节");
    r6 = DYMsg(r4, @selector(setTone:), 2);
    r7 = DYMsg(objc_getClass("UIResponder"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r7, 2, arg3);
    if (!(r8 & 1)) goto label_0x2f904c;
    r9 = hook_or_fn_0x031004(arg0[0x20], r7, 2, arg3);

label_0x2f904c: ;
    r10 = hook_or_fn_0x02e570(r4, r9, @"dyins.adChapterSkip");
    return r1;
}

// [0x2f9078..0x2f9090] // GlobalBlock struct @ 0x746c78
DYVal __global_block_invoke_0x2f9078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88e928 = @[@"videoDelegate", @"playerDelegate", @"delegate", @"videoController", @"playbackController", @"player"];
    return g_data_0x88e928;
}

// [0x2f9090..0x2f90a8] // GlobalBlock struct @ 0x746c38
DYVal __global_block_invoke_0x2f9090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88e908 = @[@"progressChapterContainer", @"chapterProgressContainer", @"chapterContainer"];
    return g_data_0x88e908;
}

// [0x2f90a8..0x2f91f4] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x2f90a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    if (g_data_0x88e920 != -1) goto label_0x2f91d8;
    r1 = DYMsg(g_data_0x88e918, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r1) goto label_0x2f91b0;

label_0x2f90f8: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x2f9108;
    r2 = DYCallSDK(objc_enumerationMutation, g_data_0x88e918);

label_0x2f9108: ;
    r3 = hook_or_fn_0x2f8b10(arg0, v8[0]);
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if (!(r5 & 1)) goto label_0x2f9138;
    r6 = DYMsg(r3, @selector(length));
    if (r6) goto label_0x2f91b8;

label_0x2f9138: ;
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r3, r7);
    if (!(r8 & 1)) goto label_0x2f917c;
    r9 = DYMsg(r3, @selector(stringValue));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x2f9174;
    r11 = DYMsg(r9, @selector(isEqualToString:), @"0");
    if (!(r11 & 1)) goto label_0x2f9184;

label_0x2f9174: ;
    goto label_0x2f9190;
    goto label_0x2f919c;
    if (!0) goto label_0x2f91bc;
    if ((0 + 1) < r1) goto label_0x2f90fc;
    r12 = DYMsg(g_data_0x88e918, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r12) goto label_0x2f90f8;

label_0x2f91b0: ;
    goto label_0x2f91bc;

label_0x2f91b8: ;
    if (stack_chk_guard != v8) goto label_0x2f91f0;
    return r3;

label_0x2f91d8: ;
    r13 = DYCallSDK(dispatch_once, 0x88e920, __global_block_0x2f91f4);
    goto label_0x2f90d0;

label_0x2f91f0: ;

label_0x2f90d0: ;
label_0x2f90fc: ;
label_0x2f917c: ;
label_0x2f9184: ;
label_0x2f9190: ;
label_0x2f919c: ;
label_0x2f91bc: ;
    return (DYVal)DYVal();
}

// [0x2f91f4..0x2f920c] // GlobalBlock struct @ 0x746c58
DYVal __global_block_invoke_0x2f91f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88e918 = @[@"awemeID", @"itemID", @"groupID"];
    return g_data_0x88e918;
}

// [0x2f920c..0x2f9288] // Refs: NSHashTable
DYVal hook_or_fn_0x2f920c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x2f9274;
    r1 = hook_or_fn_0x2f8948(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2f9274;
    r2 = DYCallSDK(objc_sync_enter, g_data_0x88e8a0, arg1, arg2, arg3);
    if (g_data_0x88e8a0) goto label_0x2f9268;
    r3 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e8a0 = r3;
    r4 = DYMsg(g_data_0x88e8a0, @selector(addObject:), arg0);
    r5 = DYCallSDK(objc_sync_exit, g_data_0x88e8a0, arg1, arg0, arg3);

label_0x2f9274: ;
    return arg0;
    r6 = DYCallSDK(objc_sync_exit, g_data_0x88e8a0);
    r7 = __Unwind_Resume(arg0);

label_0x2f9268: ;
    return (DYVal)DYVal();
}

// [0x2f9288..0x2f92b4] // GlobalBlock struct @ 0x746b98
DYVal __global_block_invoke_0x2f9288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfc0, arg1, arg2, arg3);
    g_data_0x88be80 = 0;
    return DYCallSDK(os_unfair_lock_unlock, 0x88bfc0, arg1, arg2, arg3);
}

// [0x2f9fdc..0x2fa170] // Refs: UIColor
DYVal hook_or_fn_0x2f9fdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v0, v2, v3;
    if (arg0[0x30] != 1) goto label_0x2fa010;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    goto label_0x2fa028;

label_0x2fa010: ;
    r2 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r3 = DYMsg(arg0[0x20], @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(arg0[0x20], @selector(view));
    r6 = DYMsg(r5, @selector(setOpaque:), r2);
    r7 = DYMsg(arg0[0x20], @selector(spinner));
    r8 = DYMsg(r7, @selector(setHidden:), arg0[0x30]);
    r9 = DYMsg(arg0[0x20], @selector(message));
    r10 = DYMsg(r9, @selector(setHidden:), arg0[0x30]);
    r11 = DYMsg(r9, @selector(message));
    r12 = DYMsg(r11, @selector(setText:), arg0[0x30]);
    if ((arg0[0x30] & 1)) goto label_0x2fa0cc;

label_0x2fa0cc: ;
    r13 = DYMsg(arg0[0x20], @selector(retry));
    r14 = DYMsg(r13, @selector(setHidden:), v2);
    r15 = DYMsg(arg0[0x20], @selector(back));
    r16 = DYMsg(r15, @selector(setHidden:), arg0[0x30]);
    r17 = DYMsg(arg0[0x20], @selector(back));
    r18 = DYMsg(r17, @selector(setTitle:forState:), ((arg0[0x30] != 0) ? DYVal(@"取消并返回上一直播间" ) : DYVal(@"返回上一直播间")), 0);
    r19 = DYMsg(arg0[0x20], @selector(spinner));
    r20 = DYMsg(r19, @selector(stopAnimating));
    r21 = DYMsg(arg0[0x20], @selector(view));
    r22 = DYMsg(r21, @selector(layoutIfNeeded));
    return r21;

label_0x2fa028: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveRoomHistoryView

@implementation DY778LiveRoomHistoryView

// [0x2f92b4..0x2f92bc]
- (void)captureTransitionFromView:(id)captureTransitionFromView {
    DYMsg(self, @selector(captureTransitionFromView:forReturn:), captureTransitionFromView, 0);
    return;
}

// [0x2f92bc..0x2f92c4]
- (void)prepareReturnTransitionFromView:(id)prepareReturnTransitionFromView {
    DYMsg(self, @selector(captureTransitionFromView:forReturn:), prepareReturnTransitionFromView, 1);
    return;
}

// [0x2f92c4..0x2f9418]
- (void)captureTransitionFromView:(id)captureTransitionFromView forReturn:(BOOL)forReturn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v30;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(captureTransitionFromView, @selector(window));
    if (!r1) goto label_0x2f9408;
    r2 = DYMsg(captureTransitionFromView, @selector(bounds));
    r3 = DYCallSDK(CGRectIsEmpty, r2, v30, captureTransitionFromView, forReturn);
    if ((r3 & 1)) goto label_0x2f9408;
    r4 = DYMsg(captureTransitionFromView, @selector(snapshotViewAfterScreenUpdates:), 0);
    if (!r4) goto label_0x2f9404;
    r5 = DYMsg(self, @selector(finishTransitionAnimated:), 0);
    r6 = DYMsg(captureTransitionFromView, @selector(bounds));
    r7 = DYMsg(captureTransitionFromView, @selector(convertRect:toView:), r1, forReturn);
    r8 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(captureTransitionFromView, forReturn, d2, d3));
    r9 = DYMsg(r8, @selector(setAutoresizingMask:), 18);
    r10 = DYMsg(captureTransitionFromView, @selector(backgroundColor));
    if (r10) goto label_0x2f9374;
    r11 = DYMsg(objc_getClass("UIColor"), @selector(systemBackgroundColor));
    r12 = DYMsg(r8, @selector(setBackgroundColor:), r11);
    if (r10) goto label_0x2f9384;
    r13 = DYMsg(r8, @selector(setAccessibilityElementsHidden:), 1);
    r14 = DYMsg(r8, @selector(bounds));
    r15 = DYMsg(r4, @selector(setFrame:), CGRectMake(captureTransitionFromView, forReturn, d2, d3));
    r16 = DYMsg(r4, @selector(setAutoresizingMask:), 18);
    r17 = DYMsg(r8, @selector(addSubview:), r4);
    if (!forReturn) goto label_0x2f93e4;
    r18 = DYMsg(self, @selector(view));
    r19 = DYMsg(r18, @selector(bounds));
    r20 = DYMsg(r8, @selector(setFrame:), CGRectMake(captureTransitionFromView, forReturn, d2, d3));
    r21 = DYMsg(self, @selector(view));
    r22 = DYMsg(r21, @selector(insertSubview:atIndex:), r8, 0);
    goto label_0x2f93e8;
    r23 = DYMsg(r1, @selector(addSubview:), r8);
    r24 = DYMsg(self, @selector(setTransitionCover:), r8);
    r25 = DYMsg(self, @selector(setTransitionWindow:), r1);
    r26 = DYMsg(self, @selector(setReturnTransitionPrepared:), forReturn);
    return;

label_0x2f9374: ;
label_0x2f9384: ;
label_0x2f93e4: ;
label_0x2f93e8: ;
label_0x2f9404: ;
label_0x2f9408: ;
    return;
}

// [0x2f9418..0x2f94c4]
- (void)showPreparedReturnTransition {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(returnTransitionPrepared));
    if (!r1) goto label_0x2f94a8;
    r2 = DYMsg(self, @selector(transitionWindow));
    if (!r2) goto label_0x2f94b0;
    r3 = DYMsg(self, @selector(transitionCover));
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(self, @selector(view));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(r4, @selector(convertRect:toView:), r2, v3);
    r8 = DYMsg(r3, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r9 = DYMsg(r2, @selector(addSubview:), r3);
    r10 = DYMsg(self, @selector(setReturnTransitionPrepared:), 0);
    goto label_0x2f94b8;

label_0x2f94a8: ;
    return;
    r11 = DYMsg(self, @selector(finishTransitionAnimated:), 0);

label_0x2f94b8: ;
    return;

label_0x2f94b0: ;
    return;
}

// [0x2f94c4..0x2f9580]
- (void)finishTransitionAnimated:(BOOL)finishTransitionAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    DYVal v30, v4;
    r1 = DYMsg(self, @selector(transitionCover));
    r2 = DYMsg(self, @selector(setTransitionCover:), 0);
    r3 = DYMsg(self, @selector(setTransitionWindow:), 0);
    r4 = DYMsg(self, @selector(setReturnTransitionPrepared:), 0);
    if (!r1) goto label_0x2f9574;
    if (!finishTransitionAnimated) goto label_0x2f9518;
    r5 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r4, v30, 0);
    if (!r5) goto label_0x2f9520;
    r6 = DYMsg(r1, @selector(removeFromSuperview));
    goto label_0x2f9574;
    r7 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    return;

label_0x2f9518: ;
label_0x2f9520: ;
label_0x2f9574: ;
    return;
}

// [0x2f9580..0x2f95c4]
- (void)dealloc {
    DYVal r1, r2;
    r1 = DYMsg(self->_transitionCover, @selector(removeFromSuperview));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LiveRoomHistoryView")), @selector(dealloc));
    return;
}

// [0x2f95c4..0x2f9c84]
- (void)loadView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93;
    DYVal local_0x50, local_0x98, local_0xb0, local_0xd0, local_0xe0;
    DYVal stack_chk_guard, v3, v8;
    r1 = DYMsg(objc_getClass("UIView"), @selector(new));
    r2 = DYMsg(self, @selector(setView:), r1);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(setBackgroundColor:), r3);
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(setOpaque:), 0);
    r8 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 101);
    r9 = DYMsg(self, @selector(setSpinner:), r8);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r11 = DYMsg(self, @selector(spinner));
    r12 = DYMsg(r11, @selector(setColor:), r10);
    r13 = DYMsg(self, @selector(spinner));
    r14 = DYMsg(r13, @selector(setHidesWhenStopped:), 1);
    r15 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r16 = DYMsg(self, @selector(setMessage:), r15);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r18 = DYMsg(self, @selector(message));
    r19 = DYMsg(r18, @selector(setTextColor:), r17);
    r20 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleBody));
    r21 = DYMsg(self, @selector(message));
    r22 = DYMsg(r21, @selector(setFont:), r20);
    r23 = DYMsg(self, @selector(message));
    r24 = DYMsg(r23, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r25 = DYMsg(self, @selector(message));
    r26 = DYMsg(r25, @selector(setNumberOfLines:), 0);
    r27 = DYMsg(self, @selector(message));
    r28 = DYMsg(r27, @selector(setTextAlignment:), 1);
    r29 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r30 = DYMsg(self, @selector(setRetry:), r29);
    r31 = DYMsg(self, @selector(retry));
    r32 = DYMsg(r31, @selector(setTitle:forState:), @"重新进入", 0);
    r33 = DYMsg(self, @selector(retry));
    r34 = DYMsg(r33, @selector(addTarget:action:forControlEvents:), self, @selector(retryTapped), 64);
    r35 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r36 = DYMsg(self, @selector(setBack:), r35);
    r37 = DYMsg(self, @selector(back));
    r38 = DYMsg(r37, @selector(setTitle:forState:), @"返回上一直播间", 0);
    r39 = DYMsg(self, @selector(back));
    r40 = DYMsg(r39, @selector(addTarget:action:forControlEvents:), self, @selector(backTapped), 64);
    r41 = DYMsg(self, @selector(retry));
    r42 = DYMsg(self, @selector(back));
    r43 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xd0, 2);
    r44 = DYMsg(r43, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xe0, 16);
    if (!r44) goto label_0x2f99cc;

label_0x2f98cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2f98dc;
    r45 = DYCallSDK(objc_enumerationMutation, r43);
    r46 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r47 = DYMsg((*DYVal(v8))[0], @selector(setTintColor:), r46);
    r48 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleHeadline));
    r49 = DYMsg((*DYVal(v8))[0], @selector(titleLabel));
    r50 = DYMsg(r49, @selector(setFont:), r48);
    r51 = DYMsg((*DYVal(v8))[0], @selector(titleLabel));
    r52 = DYMsg(r51, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r53 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r54 = DYMsg(r53, @selector(setCornerRadius:), 14);
    r55 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, v3);
    r56 = DYMsg((*DYVal(v8))[0], @selector(setBackgroundColor:), r55);
    r57 = DYMsg((*DYVal(v8))[0], @selector(heightAnchor));
    r58 = DYMsg(r57, @selector(constraintGreaterThanOrEqualToConstant:), r55);
    r59 = DYMsg(r58, @selector(setActive:), 1);
    if ((0 + 1) < r44) goto label_0x2f98d0;
    r60 = DYMsg(r43, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xe0, 16);
    if (r60) goto label_0x2f98cc;
    r61 = DYMsg(self, @selector(spinner));
    r62 = DYMsg(self, @selector(message));
    r63 = DYMsg(self, @selector(retry));
    r64 = DYMsg(self, @selector(back));
    r65 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb0, 4);
    r66 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), r65);
    r67 = DYMsg(r66, @selector(setAxis:), 1);
    r68 = DYMsg(r66, @selector(setAlignment:), 0);
    r69 = DYMsg(r66, @selector(setSpacing:), 0);
    r70 = DYMsg(r66, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r71 = DYMsg(self, @selector(view));
    r72 = DYMsg(r71, @selector(addSubview:), r66);
    r73 = DYMsg(r66, @selector(centerYAnchor));
    r74 = DYMsg(self, @selector(view));
    r75 = DYMsg(r74, @selector(safeAreaLayoutGuide));
    r76 = DYMsg(r75, @selector(centerYAnchor));
    r77 = DYMsg(r73, @selector(constraintEqualToAnchor:), r76);
    r78 = DYMsg(r66, @selector(leadingAnchor));
    r79 = DYMsg(self, @selector(view));
    r80 = DYMsg(r79, @selector(safeAreaLayoutGuide));
    r81 = DYMsg(r80, @selector(leadingAnchor));
    r82 = DYMsg(r78, @selector(constraintEqualToAnchor:constant:), r81, 4);
    r83 = DYMsg(r66, @selector(trailingAnchor));
    r84 = DYMsg(self, @selector(view));
    r85 = DYMsg(r84, @selector(safeAreaLayoutGuide));
    r86 = DYMsg(r85, @selector(trailingAnchor));
    r87 = DYMsg(r83, @selector(constraintEqualToAnchor:constant:), r86, 4);
    r88 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x98, 3);
    r89 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r88);
    r90 = DYMsg(self, @selector(status));
    r91 = DYMsg(self, @selector(loading));
    r92 = DYMsg(self, @selector(canRetry));
    r93 = DYMsg(self, @selector(showStatus:loading:canRetry:), ((r90 == 0) ? DYVal(@"正在切换直播间…" ) : DYVal(r90)), r91, r92);
    if (stack_chk_guard != @"正在切换直播间…") goto label_0x2f9c80;
    return;

label_0x2f9c80: ;

label_0x2f98d0: ;
label_0x2f98dc: ;
label_0x2f99cc: ;
    return;
}

// [0x2f9c84..0x2f9d24]
- (void)showStatus:(id)showStatus loading:(BOOL)loading canRetry:(BOOL)canRetry {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(setStatus:), showStatus);
    r2 = DYMsg(self, @selector(setLoading:), loading);
    r3 = DYMsg(self, @selector(setCanRetry:), canRetry);
    if ((loading & 1)) goto label_0x2f9ccc;
    r4 = DYMsg(self, @selector(finishTransitionAnimated:), 0);
    r5 = DYMsg(self, @selector(isViewLoaded));
    if (!r5) goto label_0x2f9d18;
    (DYVal(&local_0x8[0x10]))(&local_0x8, _cmd, 0, loading);
    return;
    return;

label_0x2f9ccc: ;
label_0x2f9d18: ;
    return;
}

// [0x2f9d24..0x2f9d70]
- (void)retryTapped {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(retryAction));
    if (!r1) goto label_0x2f9d68;
    r2 = DYMsg(self, @selector(retryAction));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x2f9d68: ;
    return;
}

// [0x2f9d70..0x2f9dbc]
- (void)backTapped {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(backAction));
    if (!r1) goto label_0x2f9db4;
    r2 = DYMsg(self, @selector(backAction));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x2f9db4: ;
    return;
}

// [0x2f9dbc..0x2f9dc0]
- (BOOL)prefersStatusBarHidden {
    return 1;
}

// [0x2f9dc0..0x2f9dcc]
- (id /* block */)retryAction {
    return self->_retryAction;
}

// [0x2f9dcc..0x2f9dd8]
- (void)setRetryAction:(id /* block */)retryAction {
    self->_retryAction = retryAction;
    return;
}

// [0x2f9dd8..0x2f9de4]
- (id /* block */)backAction {
    return self->_backAction;
}

// [0x2f9de4..0x2f9df0]
- (void)setBackAction:(id /* block */)backAction {
    self->_backAction = backAction;
    return;
}

// [0x2f9df0..0x2f9dfc]
- (id)spinner {
    return self->_spinner;
}

// [0x2f9dfc..0x2f9e28]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x2f9e28..0x2f9e34]
- (id)message {
    return self->_message;
}

// [0x2f9e34..0x2f9e60]
- (void)setMessage:(id)message {
    self->_message = message;
    return;
}

// [0x2f9e60..0x2f9e6c]
- (id)retry {
    return self->_retry;
}

// [0x2f9e6c..0x2f9e98]
- (void)setRetry:(id)retry {
    self->_retry = retry;
    return;
}

// [0x2f9e98..0x2f9ea4]
- (id)back {
    return self->_back;
}

// [0x2f9ea4..0x2f9ed0]
- (void)setBack:(id)back {
    self->_back = back;
    return;
}

// [0x2f9ed0..0x2f9edc]
- (id)status {
    return self->_status;
}

// [0x2f9edc..0x2f9ee8]
- (void)setStatus:(id)status {
    self->_status = status;
    return;
}

// [0x2f9ee8..0x2f9ef4]
- (BOOL)loading {
    return self->_loading;
}

// [0x2f9ef4..0x2f9f00]
- (void)setLoading:(BOOL)loading {
    self->_loading = loading;
    return;
}

// [0x2f9f00..0x2f9f0c]
- (BOOL)canRetry {
    return self->_canRetry;
}

// [0x2f9f0c..0x2f9f18]
- (void)setCanRetry:(BOOL)canRetry {
    self->_canRetry = canRetry;
    return;
}

// [0x2f9f18..0x2f9f24]
- (id)transitionCover {
    return self->_transitionCover;
}

// [0x2f9f24..0x2f9f50]
- (void)setTransitionCover:(id)transitionCover {
    self->_transitionCover = transitionCover;
    return;
}

// [0x2f9f50..0x2f9f6c]
- (id)transitionWindow {
    return self->_transitionWindow;
}

// [0x2f9f6c..0x2f9f7c]
- (void)setTransitionWindow:(id)transitionWindow {
    self->_transitionWindow = transitionWindow;
    return;
}

// [0x2f9f7c..0x2f9f88]
- (BOOL)returnTransitionPrepared {
    return self->_returnTransitionPrepared;
}

// [0x2f9f88..0x2f9f94]
- (void)setReturnTransitionPrepared:(BOOL)returnTransitionPrepared {
    self->_returnTransitionPrepared = returnTransitionPrepared;
    return;
}


@end
