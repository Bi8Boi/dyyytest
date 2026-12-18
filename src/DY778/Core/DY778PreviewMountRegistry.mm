// ============================================================================
//  DY778PreviewMountRegistry.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778PreviewMountRegistry : NSObject
//  Layout    : Binary Class @ 0x8860b0 | Instance Size: 16 bytes
//  Members   : 1 ivars, 0 properties, 6 methods, 12 helper/hook funcs
//  Class Refs: NSArray, NSData, NSDictionary, NSError, NSHashTable, NSJSONSerialization, NSMutableArray, NSNull (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2f3af0..0x2f3bb8]
DYVal hook_or_fn_0x2f3af0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [@[@"roomID", @"roomId", @"room_id", @"idStr", @"id_str", @"id"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x2f3b80;

label_0x2f3b28: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2f3b38;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"roomID", @"roomId", @"room_id", @"idStr", @"id_str", @"id"]);
    r3 = hook_or_fn_0x2f38b4(arg0, (*v8)[0]);
    r4 = hook_or_fn_0x2f39e0(r3, (*v8)[0]);
    r5 = [(id)r4 longLongValue];
    if (r5 > 0) goto label_0x2f3b88;
    if ((0 + 1) < r1) goto label_0x2f3b2c;
    r6 = [@[@"roomID", @"roomId", @"room_id", @"idStr", @"id_str", @"id"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x2f3b28;

label_0x2f3b80: ;
    goto label_0x2f3b9c;

label_0x2f3b88: ;
    r7 = [(id)r4 stringValue];
    if ((*stack_chk_guard) != v8) goto label_0x2f3bb4;
    return r7;

label_0x2f3bb4: ;

label_0x2f3b2c: ;
label_0x2f3b38: ;
label_0x2f3b9c: ;
    return (DYVal)DYVal();
}

// [0x2f3bb8..0x2f3da0] // Refs: NSNull
DYVal hook_or_fn_0x2f3bb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x2f3e68(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x2f3c20;
    r2 = [NSNull null];
    if (arg3 == 5) goto label_0x2f3c1c;
    r3 = [(id)arg1 count];
    if (r3 < 64) goto label_0x2f3c3c;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2f3d9c;
    return arg0;
    r4 = [(id)arg1 indexOfObjectIdenticalTo:r1];
    if (r4 != 9223372036854775807) goto label_0x2f3c20;
    r5 = [(id)arg1 addObject:r1];
    r6 = [@[@"rawHTSLiveRoomModel", @"rawDataRoomModel", @"rawRoom", @"roomModel", @"room", @"liveRoom", @"live_room", @"liveModel", @"roomService", @"roomInfo", @"room_info", @"liveRoomInfo", /* +3 more */] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r6) goto label_0x2f3d04;

label_0x2f3c78: ;
    if ((*v8) == (*9223372036854775807)) goto label_0x2f3c88;
    r7 = DY_SDK_CALL(objc_enumerationMutation, @[@"rawHTSLiveRoomModel", @"rawDataRoomModel", @"rawRoom", @"roomModel", @"room", @"liveRoom", @"live_room", @"liveModel", @"roomService", @"roomInfo", @"room_info", @"liveRoomInfo", /* +3 more */]);

label_0x2f3c88: ;
    r8 = hook_or_fn_0x2f38b4(r1, v8[0]);
    r9 = hook_or_fn_0x2f3e68(r8, v8[0]);
    if (!r9) goto label_0x2f3ce8;
    r10 = [NSNull null];
    if (r9 == r10) goto label_0x2f3ce8;
    r11 = hook_or_fn_0x2f3f30(arg0, r9);
    r12 = hook_or_fn_0x2f3bb8(arg0, arg1, r9, (arg3 + 1));
    if ((0 + 1) < r6) goto label_0x2f3c7c;
    r13 = [@[@"rawHTSLiveRoomModel", @"rawDataRoomModel", @"rawRoom", @"roomModel", @"room", @"liveRoom", @"live_room", @"liveModel", @"roomService", @"roomInfo", @"room_info", @"liveRoomInfo", /* +3 more */] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r13) goto label_0x2f3c78;

label_0x2f3d04: ;
    r14 = hook_or_fn_0x2f3da0(r1);
    if (!r14) goto label_0x2f3d24;
    r15 = hook_or_fn_0x2f3f30(arg0, r1);
    r16 = [@[@"model", @"viewModel", @"awemeModel", @"aweModel", @"cellModel", @"customCellModel", @"liveInfo", @"content", @"data"] countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r16) goto label_0x2f3c20;

label_0x2f3d44: ;
    if ((*v8) == (*v8)) goto label_0x2f3d54;
    r17 = DY_SDK_CALL(objc_enumerationMutation, @[@"model", @"viewModel", @"awemeModel", @"aweModel", @"cellModel", @"customCellModel", @"liveInfo", @"content", @"data"]);

label_0x2f3d54: ;
    r18 = hook_or_fn_0x2f38b4(r1, v8[0]);
    r19 = hook_or_fn_0x2f3bb8(arg0, arg1, r18, (arg3 + 1));
    if ((0 + 1) < r16) goto label_0x2f3d48;
    r20 = [@[@"model", @"viewModel", @"awemeModel", @"aweModel", @"cellModel", @"customCellModel", @"liveInfo", @"content", @"data"] countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r20) goto label_0x2f3d44;
    goto label_0x2f3c20;

label_0x2f3d9c: ;

label_0x2f3c1c: ;
label_0x2f3c20: ;
label_0x2f3c3c: ;
label_0x2f3c7c: ;
label_0x2f3ce8: ;
label_0x2f3d24: ;
label_0x2f3d48: ;
    return (DYVal)DYVal();
}

// [0x2f3da0..0x2f3e68]
DYVal hook_or_fn_0x2f3da0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [@[@"roomID", @"roomId", @"room_id"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x2f3e30;

label_0x2f3dd8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2f3de8;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"roomID", @"roomId", @"room_id"]);
    r3 = hook_or_fn_0x2f38b4(arg0, (*v8)[0]);
    r4 = hook_or_fn_0x2f39e0(r3, (*v8)[0]);
    r5 = [(id)r4 longLongValue];
    if (r5 > 0) goto label_0x2f3e38;
    if ((0 + 1) < r1) goto label_0x2f3ddc;
    r6 = [@[@"roomID", @"roomId", @"room_id"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x2f3dd8;

label_0x2f3e30: ;
    goto label_0x2f3e4c;

label_0x2f3e38: ;
    r7 = [(id)r4 stringValue];
    if ((*stack_chk_guard) != v8) goto label_0x2f3e64;
    return r7;

label_0x2f3e64: ;

label_0x2f3ddc: ;
label_0x2f3de8: ;
label_0x2f3e4c: ;
    return (DYVal)DYVal();
}

// [0x2f3e68..0x2f3f30] // Refs: NSData, NSDictionary, NSJSONSerialization, NSString
DYVal hook_or_fn_0x2f3e68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2f3ea0;
    r3 = [(id)arg0 dataUsingEncoding:4];
    goto label_0x2f3ec0;

label_0x2f3ea0: ;
    r4 = [NSData class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r4);
    if (!(r5 & 1)) goto label_0x2f3edc;
    r6 = [(id)arg0 length];
    if (!r6) goto label_0x2f3ed4;
    r7 = [(id)arg0 length];
    if (r7 ls 0x100000) goto label_0x2f3ee8;

label_0x2f3ed4: ;
    goto label_0x2f3f1c;

label_0x2f3edc: ;
    goto label_0x2f3f1c;

label_0x2f3ee8: ;
    r8 = [NSJSONSerialization JSONObjectWithData:0 options:0 error:0];
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9, 0, 0);
    return ((r7 != 0x100000) ? r8 : 0);

label_0x2f3ec0: ;
label_0x2f3f1c: ;
    return (DYVal)DYVal();
}

// [0x2f3f30..0x2f3f94] // Refs: NSNull
DYVal hook_or_fn_0x2f3f30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg1) goto label_0x2f3f84;
    r1 = [NSNull null];
    if (arg1 == r1) goto label_0x2f3f80;
    r2 = [(id)arg0 indexOfObjectIdenticalTo:arg1];
    if (r2 != 9223372036854775807) goto label_0x2f3f84;
    r3 = [(id)arg0 addObject:arg1];
    goto label_0x2f3f84;
    return arg0;

label_0x2f3f80: ;
label_0x2f3f84: ;
    return (DYVal)DYVal();
}

// [0x2f3f94..0x2f44f8] // Refs: NSMutableArray
DYVal hook_or_fn_0x2f3f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal local_0x100, local_0x140, local_0x180, local_0x1c0, local_0x200, local_0x280, local_0x300, local_0x380, local_0x40, local_0x400, local_0x480, local_0x80;
    DYVal local_0xc0;
    DYVal stack_chk_guard, v29, v8, v9;
    *arg2 = 0;
    r1 = [NSMutableArray array];
    r2 = [(id)arg0 countByEnumeratingWithState:&local_0xc0 objects:&local_0x300 count:16];
    if (!r2) goto label_0x2f44b0;

label_0x2f4010: ;

label_0x2f4014: ;
    if ((*v8) == v9) goto label_0x2f4024;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x2f4024: ;
    r4 = [NSMutableArray array];
    r5 = [NSMutableArray array];
    r6 = [@[@"model", @"awemeModel", @"cellModel", @"viewModel"] countByEnumeratingWithState:&local_0x1c0 objects:(v29 - 0xe0) count:16];
    if (!r6) goto label_0x2f40d8;

label_0x2f4080: ;

label_0x2f4084: ;
    if ((*v8) == (*v8)) goto label_0x2f4094;
    r7 = DY_SDK_CALL(objc_enumerationMutation, @[@"model", @"awemeModel", @"cellModel", @"viewModel"]);

label_0x2f4094: ;
    r8 = hook_or_fn_0x2f38b4(v8[0], v8[0]);
    r9 = hook_or_fn_0x2f3bb8(r4, r5, r8, 0);
    if ((0 + 1) < r6) goto label_0x2f4084;
    r10 = [@[@"model", @"awemeModel", @"cellModel", @"viewModel"] countByEnumeratingWithState:&local_0x1c0 objects:(v29 - 0xe0) count:16];
    if (r10) goto label_0x2f4080;
    r11 = hook_or_fn_0x2f3bb8(r4, r5, v8[0], 0);
    r12 = [@[@"model", @"awemeModel", @"cellModel"] countByEnumeratingWithState:&local_0x180 objects:&local_0x480 count:16];
    if (!r12) goto label_0x2f4168;

label_0x2f410c: ;

label_0x2f4110: ;
    if ((*v8) == (*v8)) goto label_0x2f4120;
    r13 = DY_SDK_CALL(objc_enumerationMutation, @[@"model", @"awemeModel", @"cellModel"]);

label_0x2f4120: ;
    r14 = hook_or_fn_0x2f38b4(v8[0], v8[0]);
    if ((0 + 1) < r12) goto label_0x2f4110;
    r15 = [@[@"model", @"awemeModel", @"cellModel"] countByEnumeratingWithState:&local_0x180 objects:&local_0x480 count:16];
    if (r15) goto label_0x2f410c;
    goto label_0x2f416c;

label_0x2f4168: ;
    r16 = [(id)r4 count];
    if (r16) goto label_0x2f4198;
    if ((0 & 1)) goto label_0x2f4198;
    r17 = hook_or_fn_0x2f38b4(v8[0], @"streamView");
    r18 = hook_or_fn_0x2f3bb8(r4, r5, r17, 0);
    r19 = [(id)r4 countByEnumeratingWithState:&local_0x140 objects:&local_0x400 count:16];
    if (!r19) goto label_0x2f4220;

label_0x2f41b8: ;

label_0x2f41bc: ;
    if ((*v8) == (*v8)) goto label_0x2f41cc;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x2f41cc: ;
    r21 = hook_or_fn_0x2f3da0(v8[0]);
    if (r21) goto label_0x2f4234;
    r22 = hook_or_fn_0x2f3af0(v8[0]);
    if (r22) goto label_0x2f423c;
    if ((0 + 1) < r19) goto label_0x2f41bc;
    r23 = [(id)r4 countByEnumeratingWithState:&local_0x140 objects:&local_0x400 count:16];
    if (r23) goto label_0x2f41b8;

label_0x2f4220: ;
    goto label_0x2f4340;
    r24 = hook_or_fn_0x2f38b4(arg1, @"viewModel");
    r25 = hook_or_fn_0x2f3bb8(r4, r5, r24, 0);
    r26 = hook_or_fn_0x2f38b4(v8[0], @"streamView", r24, 0);
    r27 = hook_or_fn_0x2f3bb8(r4, r5, r26, 0);
    r28 = [NSMutableArray array];
    r29 = [(id)r4 countByEnumeratingWithState:&local_0x100 objects:&local_0x380 count:16];
    if (!r29) goto label_0x2f4338;

label_0x2f42b8: ;

label_0x2f42bc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2f42cc;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x2f42cc: ;
    r31 = hook_or_fn_0x2f3da0(v8[0]);
    if (!r31) goto label_0x2f42f4;
    goto label_0x2f4308;

label_0x2f42f4: ;
    r32 = hook_or_fn_0x2f3af0(v8[0]);
    r33 = [(id)r32 isEqualToString:r4];
    if (!r33) goto label_0x2f431c;
    r34 = [(id)r28 addObject:v8[0]];
    if ((0 + 1) < r29) goto label_0x2f42bc;
    r35 = [(id)r4 countByEnumeratingWithState:&local_0x100 objects:&local_0x380 count:16];
    if (r35) goto label_0x2f42b8;

label_0x2f4340: ;
    r36 = [(*r4) length];
    if (r36) goto label_0x2f4378;
    r37 = [(id)r4 length];
    if (!r37) goto label_0x2f4378;
    *r4 = r4;
    r38 = [(*r4) length];
    if (!r38) goto label_0x2f43f0;
    r39 = [(id)r4 isEqualToString:(*r4)];
    if (!r39) goto label_0x2f43f0;
    r40 = [(id)r28 countByEnumeratingWithState:&local_0x80 objects:&local_0x280 count:16];
    if (!r40) goto label_0x2f43ec;

label_0x2f43b0: ;
    if ((*v8) == (*v8)) goto label_0x2f43c0;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x2f43c0: ;
    r42 = hook_or_fn_0x2f3f30(r32, v8[0]);
    if ((0 + 1) < r40) goto label_0x2f43b4;
    r43 = [(id)r28 countByEnumeratingWithState:&local_0x80 objects:&local_0x280 count:16];
    if (r43) goto label_0x2f43b0;
    r44 = [(*r4) length];
    if (!r44) goto label_0x2f4420;
    if ((0 + 1) < r2) goto label_0x2f4014;
    goto label_0x2f449c;
    r45 = [@[@"model", @"awemeModel", @"cellModel"] countByEnumeratingWithState:&local_0x40 objects:&local_0x200 count:16];
    if (!r45) goto label_0x2f43f8;

label_0x2f4440: ;
    if ((*v8) == (*r2)) goto label_0x2f4458;
    r46 = DY_SDK_CALL(objc_enumerationMutation, @[@"model", @"awemeModel", @"cellModel"]);

label_0x2f4458: ;
    r47 = hook_or_fn_0x2f38b4(v8[0], v8[0]);
    if (r47) goto label_0x2f44c0;
    if ((0 + 1) < r45) goto label_0x2f4444;
    r48 = [@[@"model", @"awemeModel", @"cellModel"] countByEnumeratingWithState:&local_0x40 objects:&local_0x200 count:16];
    if (r48) goto label_0x2f4440;
    goto label_0x2f43f8;

label_0x2f449c: ;
    r49 = [(id)r31 countByEnumeratingWithState:&local_0xc0 objects:&local_0x300 count:16];
    if (r49) goto label_0x2f4010;
    goto label_0x2f44d0;
    if ((*stack_chk_guard) != v8) goto label_0x2f44f4;
    return NSArray0__struct;

label_0x2f44f4: ;

label_0x2f40d8: ;
label_0x2f416c: ;
label_0x2f4198: ;
label_0x2f4234: ;
label_0x2f423c: ;
label_0x2f4308: ;
label_0x2f431c: ;
label_0x2f4338: ;
label_0x2f4378: ;
label_0x2f43b4: ;
label_0x2f43ec: ;
label_0x2f43f0: ;
label_0x2f43f8: ;
label_0x2f4420: ;
label_0x2f4444: ;
label_0x2f44b0: ;
label_0x2f44c0: ;
label_0x2f44d0: ;
    return (DYVal)DYVal();
}

// [0x2f44f8..0x2f460c]
DYVal hook_or_fn_0x2f44f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    r1 = [@[@"onlineCountByIM", @"userCount", @"user_count"] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r1) goto label_0x2f45e4;

label_0x2f452c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2f4544;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"onlineCountByIM", @"userCount", @"user_count"]);
    r3 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r3) goto label_0x2f45c0;

label_0x2f455c: ;
    if ((*v8) == (*(*v8))) goto label_0x2f456c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x2f456c: ;
    r5 = hook_or_fn_0x2f38b4(v8[0], (*v8)[0]);
    r6 = hook_or_fn_0x2f39e0(r5, (*v8)[0]);
    r7 = [(id)r6 longLongValue];
    if (r7 > 0) goto label_0x2f45ec;
    if ((0 + 1) < r3) goto label_0x2f4560;
    r8 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r8) goto label_0x2f455c;
    if ((0 + 1) < r1) goto label_0x2f4530;
    r9 = [@[@"onlineCountByIM", @"userCount", @"user_count"] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r9) goto label_0x2f452c;

label_0x2f45e4: ;
    goto label_0x2f45f0;
    if ((*stack_chk_guard) != v8) goto label_0x2f4608;
    return 0;

label_0x2f4608: ;

label_0x2f4530: ;
label_0x2f4544: ;
label_0x2f4560: ;
label_0x2f45c0: ;
label_0x2f45ec: ;
label_0x2f45f0: ;
    return (DYVal)DYVal();
}

// [0x2f460c..0x2f4688] // Refs: NSMutableArray
DYVal hook_or_fn_0x2f460c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x2f4670;
    r2 = [NSMutableArray array];
    r3 = [NSMutableArray array];
    r4 = hook_or_fn_0x2f4688(r2, r3, arg0, arg1);
    goto label_0x2f4674;
    return NSArray0__struct;

label_0x2f4670: ;
label_0x2f4674: ;
    return (DYVal)DYVal();
}

// [0x2f4688..0x2f4b2c] // Refs: NSArray, NSError, NSNull
DYVal hook_or_fn_0x2f4688(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x120, local_0x160, local_0x1e0, local_0x20, local_0x260, local_0x2e0, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v6, v8, w8;
    r1 = hook_or_fn_0x2f3e68(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x2f4724;
    r2 = [NSNull null];
    if (r1 == r2) goto label_0x2f471c;
    r3 = [NSError class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r3, arg2, arg3);
    if (v6 hi 7) goto label_0x2f471c;
    if ((r4 & 1)) goto label_0x2f471c;
    r5 = [(id)arg1 count];
    if (r5 < 0x60) goto label_0x2f474c;

label_0x2f471c: ;

label_0x2f4720: ;
    if ((*stack_chk_guard) != v8) goto label_0x2f4b28;
    return arg0;
    r6 = [(id)arg1 indexOfObjectIdenticalTo:r1];
    if (r6 != 9223372036854775807) goto label_0x2f4724;
    r7 = [(id)arg1 addObject:r1];
    r8 = hook_or_fn_0x2f38b4(r1, @"status_code", r1);
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, @selector(integerValue), r1);
    if (!(r9 & 1)) goto label_0x2f4798;
    r10 = [(id)r8 integerValue];
    if (r10) goto label_0x2f4b20;

label_0x2f4798: ;
    r11 = [NSArray class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r11);
    if (!(r12 & 1)) goto label_0x2f4838;
    r13 = [(id)r1 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xe0) count:16];
    if (!r13) goto label_0x2f4b1c;

label_0x2f47d4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2f47e4;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x2f47e4: ;
    r15 = [(id)arg1 count];
    if (r15 hi 0x5f) goto label_0x2f482c;
    r16 = hook_or_fn_0x2f4688(arg0, arg1, v8[0], arg3);
    if ((0 + 1) < r13) goto label_0x2f47d8;
    r17 = [(id)r1 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xe0) count:16];
    if (r17) goto label_0x2f47d4;

label_0x2f482c: ;
    goto label_0x2f4b1c;

label_0x2f4838: ;
    r18 = [@[@"data", @"response", @"result", @"rooms", @"data_list"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x2e0 count:16];
    if (!r18) goto label_0x2f48c8;

label_0x2f486c: ;

label_0x2f4870: ;
    if ((*v8) == (*v8)) goto label_0x2f4880;
    r19 = DY_SDK_CALL(objc_enumerationMutation, @[@"data", @"response", @"result", @"rooms", @"data_list"]);

label_0x2f4880: ;
    r20 = hook_or_fn_0x2f38b4(r1, v8[0]);
    if ((0 + 1) < r18) goto label_0x2f4870;
    r21 = [@[@"data", @"response", @"result", @"rooms", @"data_list"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x2e0 count:16];
    if (r21) goto label_0x2f486c;
    goto label_0x2f48cc;

label_0x2f48c8: ;

label_0x2f48cc: ;
    r22 = [@[@"onlineCountByIM", @"userCount", @"user_count", @"startTime", @"start_time"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x260 count:16];
    if (!r22) goto label_0x2f4958;

label_0x2f48fc: ;

label_0x2f4900: ;
    if ((*v8) == (*v8)) goto label_0x2f4910;
    r23 = DY_SDK_CALL(objc_enumerationMutation, @[@"onlineCountByIM", @"userCount", @"user_count", @"startTime", @"start_time"]);

label_0x2f4910: ;
    r24 = hook_or_fn_0x2f38b4(r1, v8[0]);
    if ((0 + 1) < r22) goto label_0x2f4900;
    r25 = [@[@"onlineCountByIM", @"userCount", @"user_count", @"startTime", @"start_time"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x260 count:16];
    if (r25) goto label_0x2f48fc;
    goto label_0x2f495c;

label_0x2f4958: ;

label_0x2f495c: ;
    r26 = hook_or_fn_0x2f3da0(r1);
    if (!r26) goto label_0x2f498c;

label_0x2f4978: ;
    r27 = [(id)r26 isEqualToString:arg3];
    if (r27) goto label_0x2f49c8;
    goto label_0x2f4b1c;

label_0x2f498c: ;
    if ((@selector(iconOnlyMode) & 1)) goto label_0x2f49ac;
    if ((w8 & 1)) goto label_0x2f49ac;
    goto label_0x2f49c4;

label_0x2f49ac: ;
    r28 = hook_or_fn_0x2f3af0(r1);
    if (r28) goto label_0x2f4978;

label_0x2f49c4: ;

label_0x2f49c8: ;
    r29 = [(0 + 1) isEqualToString:arg3];
    if (!r29) goto label_0x2f49e4;
    r30 = hook_or_fn_0x2f3f30(arg0, r1, arg3);
    r31 = [@[@"room", @"roomModel", @"room_info", @"roomInfo", @"liveRoom", @"live_room", @"rawRoom", @"rawHTSLiveRoomModel", @"rawDataRoomModel"] countByEnumeratingWithState:&local_0x60 objects:&local_0x1e0 count:16];
    if (!r31) goto label_0x2f4a7c;

label_0x2f4a04: ;
    if ((*v8) == (*v8)) goto label_0x2f4a1c;
    r32 = DY_SDK_CALL(objc_enumerationMutation, @[@"room", @"roomModel", @"room_info", @"roomInfo", @"liveRoom", @"live_room", @"rawRoom", @"rawHTSLiveRoomModel", @"rawDataRoomModel"]);

label_0x2f4a1c: ;
    r33 = hook_or_fn_0x2f38b4(r1, v8[0]);
    r34 = hook_or_fn_0x2f4688(arg0, arg1, r33, arg3);
    if ((0 + 1) < r31) goto label_0x2f4a08;
    r35 = [@[@"room", @"roomModel", @"room_info", @"roomInfo", @"liveRoom", @"live_room", @"rawRoom", @"rawHTSLiveRoomModel", @"rawDataRoomModel"] countByEnumeratingWithState:&local_0x60 objects:&local_0x1e0 count:16];
    if (r35) goto label_0x2f4a04;
    r36 = [@[@"data", @"response", @"result", @"data_list", @"rooms", @"stats", @"roomViewStats"] countByEnumeratingWithState:&local_0x20 objects:&local_0x160 count:16];
    if (!r36) goto label_0x2f4b14;

label_0x2f4a9c: ;
    if ((*v8) == (*v6)) goto label_0x2f4ab4;
    r37 = DY_SDK_CALL(objc_enumerationMutation, @[@"data", @"response", @"result", @"data_list", @"rooms", @"stats", @"roomViewStats"]);

label_0x2f4ab4: ;
    r38 = hook_or_fn_0x2f38b4(r1, v8[0]);
    r39 = hook_or_fn_0x2f4688(arg0, arg1, r38, arg3);
    if ((0 + 1) < r36) goto label_0x2f4aa0;
    r40 = [@[@"data", @"response", @"result", @"data_list", @"rooms", @"stats", @"roomViewStats"] countByEnumeratingWithState:&local_0x20 objects:&local_0x160 count:16];
    if (r40) goto label_0x2f4a9c;

label_0x2f4b20: ;
    goto label_0x2f4720;

label_0x2f4b28: ;

label_0x2f4724: ;
label_0x2f474c: ;
label_0x2f47d8: ;
label_0x2f49e4: ;
label_0x2f4a08: ;
label_0x2f4a7c: ;
label_0x2f4aa0: ;
label_0x2f4b14: ;
label_0x2f4b1c: ;
    return (DYVal)DYVal();
}

// [0x2f4b2c..0x2f4ca0]
DYVal hook_or_fn_0x2f4b2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0, d11 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x2f460c(arg0, arg1, v30, arg3);
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (!r2) goto label_0x2f4c68;

label_0x2f4b94: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2f4ba4;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [@[@"startTime", @"start_time", @"liveStartTime", @"createTime", @"create_time"] countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r4) goto label_0x2f4c48;

label_0x2f4bbc: ;
    if (@selector(creationRequestForAsset) == (*(*v8))) goto label_0x2f4bd4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"startTime", @"start_time", @"liveStartTime", @"createTime", @"create_time"]);
    r6 = hook_or_fn_0x2f38b4((*v8)[0], @selector(creationRequestForAsset)[0]);
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r6, @selector(doubleValue));
    if (!(r7 & 1)) goto label_0x2f4c04;
    r8 = [(id)r6 doubleValue];
    r9 = hook_or_fn_0x2f4ca0(r8, @selector(doubleValue));

label_0x2f4c04: ;
    r10 = hook_or_fn_0x2f4ca0();
    if (d0 > 0.0) goto label_0x2f4c30;
    if ((d8 - d0) <= d11) goto label_0x2f4c70;
    if ((0 + 1) < r4) goto label_0x2f4bc8;
    r11 = [@[@"startTime", @"start_time", @"liveStartTime", @"createTime", @"create_time"] countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r11) goto label_0x2f4bbc;

label_0x2f4c48: ;
    if ((0 + 1) < v8) goto label_0x2f4b98;
    r12 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0x100) count:16];
    if (r12) goto label_0x2f4b94;

label_0x2f4c68: ;
    goto label_0x2f4c74;
    if ((*stack_chk_guard) != v8) goto label_0x2f4c9c;
    return v30;

label_0x2f4c9c: ;

label_0x2f4b98: ;
label_0x2f4ba4: ;
label_0x2f4bc8: ;
label_0x2f4bd4: ;
label_0x2f4c30: ;
label_0x2f4c70: ;
label_0x2f4c74: ;
    return (DYVal)DYVal();
}

// [0x2f4ca0..0x2f4d50]
DYVal hook_or_fn_0x2f4ca0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal tmp1;
    DYVal v0, v8, v9;
    double d0 = 0.0;
    tmp1 = ((v8 != 0x7ff0000000000000) ? ((v8 != 0) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    if ((((v8 <= 0x7ff0000000000000) ? tmp1 : (0 + 1)) & 1)) goto label_0x2f4d4c;
    if (d0 <= 1e+17) goto label_0x2f4d00;
    goto label_0x2f4d30;

label_0x2f4d00: ;
    if (d0 <= 1e+14) goto label_0x2f4d1c;
    goto label_0x2f4d30;

label_0x2f4d1c: ;
    if (d0 <= v9[0x878]) goto label_0x2f4d34;

label_0x2f4d30: ;

label_0x2f4d34: ;
    return v0;

label_0x2f4d4c: ;
    return (DYVal)DYVal();
}

// [0x2f5000..0x2f509c]
DYVal hook_or_fn_0x2f5000(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal w0;
    if (!arg0) goto label_0x2f5088;

label_0x2f5028: ;
    r1 = [(id)arg0 dy778_previewIsCell];
    r2 = [(id)arg0 dy778_previewIsCard];
    if (r1) goto label_0x2f506c;
    if (!r2) goto label_0x2f504c;

label_0x2f504c: ;
    r3 = [(id)arg0 dy778_previewParent];
    if (!r3) goto label_0x2f5088;
    goto label_0x2f5028;

label_0x2f506c: ;
    if (!w0) goto label_0x2f5088;
    r4 = [(id)r3 dy778_previewContent];
    return r4;

label_0x2f5088: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778PreviewMountRegistry

@implementation DY778PreviewMountRegistry

// [0x2f4d50..0x2f4da4]
- (id)init {
    DYVal r1, r2;
    r1 = [super init];
    if (!r1) goto label_0x2f4d98;
    r2 = [NSHashTable weakObjectsHashTable];
    *(r1 + 0x8) = r2;

label_0x2f4d98: ;
    return r1;
}

// [0x2f4da4..0x2f4ec4]
- (id)mountForNode:(id)mountForNode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x2f5000(mountForNode, v30, mountForNode);
    if (!r1) goto label_0x2f4ea4;
    r2 = [self[0x8] allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x2f4e88;

label_0x2f4df0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2f4e00;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] previewHost];
    if (r5 == 0) goto label_0x2f4e70;
    r6 = hook_or_fn_0x2f5000(r5);
    if (r6 != r1) goto label_0x2f4e70;
    r7 = [(*v8)[0] retirePreviewMount];
    r8 = [(id)r5 dy778_previewMount];
    if (r8 != (*v8)[0]) goto label_0x2f4e64;
    r9 = [(id)r5 dy778_setPreviewMount:0];

label_0x2f4e64: ;
    r10 = [self[0x8] removeObject:(*v8)[0]];
    if ((0 + 1) < r3) goto label_0x2f4df4;
    r11 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x2f4df0;
    r12 = [(id)r1 dy778_previewMount];
    goto label_0x2f4ea8;

label_0x2f4ea4: ;
    if ((*stack_chk_guard) != v8) goto label_0x2f4ec0;
    return 0;

label_0x2f4ec0: ;

label_0x2f4df4: ;
label_0x2f4e00: ;
label_0x2f4e70: ;
label_0x2f4e88: ;
label_0x2f4ea8: ;
    return (id)DYVal();
}

// [0x2f4ec4..0x2f4f6c]
- (void)attachMount:(id)attachMount {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [attachMount previewHost];
    if (!r1) goto label_0x2f4f0c;
    r2 = hook_or_fn_0x2f5000(r1, attachMount);
    if (r2 == r1) goto label_0x2f4f18;

label_0x2f4f0c: ;
    r3 = [attachMount retirePreviewMount];
    goto label_0x2f4f5c;
    r4 = [self mountForNode:r1];
    if (!r4) goto label_0x2f4f48;
    if (r4 == attachMount) goto label_0x2f4f48;
    r5 = [(id)r4 retirePreviewMount];
    r6 = [self[0x8] removeObject:r4];
    r7 = [(id)r1 dy778_setPreviewMount:attachMount];
    r8 = [self[0x8] addObject:attachMount];
    return;

label_0x2f4f18: ;
label_0x2f4f48: ;
label_0x2f4f5c: ;
    return;
}

// [0x2f4f6c..0x2f4f74]
- (id)allMounts {
    return [self[0x8] allObjects];
}

// [0x2f4f74..0x2f4ffc]
- (BOOL)ownsMount:(id)ownsMount {
    DYVal r1, r2, r3;
    r1 = [ownsMount previewHost];
    if (!r1) goto label_0x2f4fc0;
    r2 = hook_or_fn_0x2f5000(r1, ownsMount);
    if (r2 == r1) goto label_0x2f4fc8;
    goto label_0x2f4fe4;

label_0x2f4fc0: ;
    goto label_0x2f4fe8;

label_0x2f4fc8: ;
    r3 = [(id)r1 dy778_previewMount];
    return (r3 == ownsMount);

label_0x2f4fe4: ;
label_0x2f4fe8: ;
    return (BOOL)DYVal();
}

// [0x2f4ffc..0x2f5000]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
