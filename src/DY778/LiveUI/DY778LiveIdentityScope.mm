// ============================================================================
//  DY778LiveIdentityScope.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveIdentityScope : NSObject
//  Layout    : Binary Class @ 0x885ca0 | Instance Size: 72 bytes
//  Members   : 8 ivars, 0 properties, 21 methods, 16 helper/hook funcs
//  Pref Keys : DY778.LiveIdentity, DY778.liveIdentity.requestContext
//  Class Refs: NSArray, NSBlock, NSDate, NSDictionary, NSError, NSMethodSignature, NSMutableArray, NSMutableDictionary (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2de914..0x2ded68] // Refs: NSArray, NSMutableArray
DYVal hook_or_fn_0x2de914(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v0, v29, v30, v8, w1;
    r1 = hook_or_fn_0x2ddf94(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x2dea1c;
    r2 = [(id)arg0 bound];
    if (!r2) goto label_0x2dea1c;
    r3 = [NSMutableArray new];
    r4 = [(id)arg0 roomDI];
    r5 = hook_or_fn_0x2ddae0(r4, @"IESLivePrivilegeModulePrivilegeEntranceInterface", arg2, arg3);
    r6 = hook_or_fn_0x2dda78(r5, @"profileInterface", arg2, arg3);
    r7 = hook_or_fn_0x2dda78(r6, @"profileContainer", arg2, arg3);
    if (!r7) goto label_0x2de9d4;
    r8 = [(id)r6 addObject:arg2];

label_0x2de9d4: ;
    r9 = [(id)arg0 owner];
    r10 = hook_or_fn_0x2dda78(r9, @"viewIfLoaded");
    if (!r10) goto label_0x2dea3c;
    r11 = [NSMutableArray arrayWithObject:r10];
    goto label_0x2dea40;

label_0x2dea1c: ;
    if ((*stack_chk_guard) != v8) goto label_0x2ded24;
    return arg0;

label_0x2dea3c: ;
    r12 = [(id)v0 new];
    r13 = [(id)r12 count];
    if (0 >= r13) goto label_0x2deb78;
    if (0 hi 0x18f) goto label_0x2deb78;
    r14 = [(id)r12 objectAtIndexedSubscript:0];
    r15 = [(id)r14 class];
    r16 = DY_SDK_CALL(NSStringFromClass, r15, 0);
    r17 = [(id)r16 containsString:@"RoomProfileButtonContainer"];
    if (!r17) goto label_0x2deb1c;
    r18 = hook_or_fn_0x2dda78(r14, @"viewModel", @"RoomProfileButtonContainer");
    r19 = hook_or_fn_0x2dda78(r18, @"room", @"RoomProfileButtonContainer");
    r20 = [(id)arg0 service];
    if (r19 == r20) goto label_0x2deafc;
    goto label_0x2deb1c;

label_0x2deafc: ;
    r21 = [(id)r3 containsObject:r14];
    if ((r21 & 1)) goto label_0x2deb1c;
    r22 = [(id)r3 addObject:r14];
    r23 = hook_or_fn_0x2dda78(r14, @"subviews", r14);
    r24 = [NSArray class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24, r14);
    if (!(r25 & 1)) goto label_0x2deb64;
    r26 = [(id)r12 count];
    r27 = [(id)r23 count];
    if ((r27 + r26) hi 0x190) goto label_0x2deb64;
    r28 = [(id)r12 addObjectsFromArray:r23];
    goto label_0x2dea50;
    r29 = [(id)r3 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r29) goto label_0x2dec9c;

label_0x2debc8: ;
    if ((*v8) == (*(r27 + r26))) goto label_0x2debdc;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x2debdc: ;
    r31 = hook_or_fn_0x2de720(v8[0], @"reloadContainer", "v", NSArray0__struct);
    if (!r31) goto label_0x2dec84;
    r32 = DY_SDK_CALL(NSSelectorFromString, @"reloadContainer", @"reloadContainer", "v", NSArray0__struct);
    r33 = objc_msgSend(v8[0], r32, "v");
    r34 = [@[@"invalidateIntrinsicContentSize", @"setNeedsLayout"] countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (!r34) goto label_0x2dec80;

label_0x2dec20: ;
    if ((*v8) == (*v8)) goto label_0x2dec30;
    r35 = DY_SDK_CALL(objc_enumerationMutation, @[@"invalidateIntrinsicContentSize", @"setNeedsLayout"]);

label_0x2dec30: ;
    r36 = hook_or_fn_0x2de720(v8[0], v8[0], "v", NSArray0__struct);
    if (!r36) goto label_0x2dec58;
    r37 = DY_SDK_CALL(NSSelectorFromString, v8[0], v8[0], "v", NSArray0__struct);
    r38 = objc_msgSend(v8[0], r37, "v");
    if ((0 + 1) < r34) goto label_0x2dec24;
    r39 = [@[@"invalidateIntrinsicContentSize", @"setNeedsLayout"] countByEnumeratingWithState:&local_0x20 objects:&local_0xa0 count:16];
    if (r39) goto label_0x2dec20;
    goto label_0x2dec84;

label_0x2dec80: ;
    if ((0 + 1) < @"reloadContainer") goto label_0x2debd0;
    r40 = [(id)r3 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r40) goto label_0x2debc8;
    r41 = [(id)arg0 roomDI];
    r42 = hook_or_fn_0x2ddae0(r41, @"IESLivePrivilegeModulePrivilegeEntranceInterface", &local_0x60, (v29 - 0xe0));
    r43 = hook_or_fn_0x2dda78(r42, @"profileInterface", &local_0x60, (v29 - 0xe0));
    r44 = hook_or_fn_0x2de720(r43, @"reloadProfileViewIfNeeded", "v", NSArray0__struct);
    if (!r44) goto label_0x2ded18;
    r45 = DY_SDK_CALL(NSSelectorFromString, @"reloadProfileViewIfNeeded", @"reloadProfileViewIfNeeded", "v", NSArray0__struct);
    r46 = objc_msgSend(r43, r45, "v");
    goto label_0x2dea20;

label_0x2ded24: ;
    goto label_0x2ded54;
    goto label_0x2ded54;

label_0x2ded30: ;
    r47 = __Unwind_Resume();
    goto label_0x2ded40;
    goto label_0x2ded54;
    goto label_0x2ded50;

label_0x2ded40: ;
    goto label_0x2ded54;
    goto label_0x2ded54;
    goto label_0x2ded50;

label_0x2ded50: ;

label_0x2ded54: ;
    if (w1 != 1) goto label_0x2ded30;
    r48 = DY_SDK_CALL(objc_begin_catch);
    r49 = DY_SDK_CALL(objc_end_catch, r48);
    goto label_0x2dea20;

label_0x2dea20: ;
label_0x2dea40: ;
label_0x2dea50: ;
label_0x2deb1c: ;
label_0x2deb64: ;
label_0x2deb78: ;
label_0x2debd0: ;
label_0x2dec24: ;
label_0x2dec58: ;
label_0x2dec84: ;
label_0x2dec9c: ;
label_0x2ded18: ;
    return (DYVal)DYVal();
}

// [0x2ded68..0x2def74]
DYVal hook_or_fn_0x2ded68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x2ddf94(*(arg0 + 0x38), v30, arg2, arg3);
    if (!r1) goto label_0x2def68;
    r2 = [(id)*(arg0 + 0x38) setOwnerAPI:0];
    r3 = hook_or_fn_0x2dda78(arg0[0x20], @"user", 0, arg3);
    if (r3) goto label_0x2dedbc;
    r4 = hook_or_fn_0x2dda78(arg0[0x20], @"idStr", 0, arg3);
    r5 = hook_or_fn_0x2dda78(arg0[0x20], @"followInfo", 0, arg3);
    r6 = [(id)*(arg0 + 0x38) service];
    r7 = hook_or_fn_0x2dda78(r6, @"owner", 0, arg3);
    r8 = hook_or_fn_0x2de720(arg0[0x20], @"hasFollowInfo", "B", NSArray0__struct);
    if (!r8) goto label_0x2dee58;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"hasFollowInfo", @"hasFollowInfo", "B", NSArray0__struct);
    r10 = objc_msgSend(arg0[0x20], r9, "B");
    goto label_0x2dee5c;

label_0x2dee58: ;

label_0x2dee5c: ;
    if (arg0[0x28]) goto label_0x2def58;
    r11 = [(id)r4 isEqual:arg0[0x30]];
    if (!r11) goto label_0x2def58;
    r12 = hook_or_fn_0x2dda78(r7, @"idStr", arg0[0x30]);
    r13 = [(id)r12 isEqual:arg0[0x30]];
    if (arg0[0x28] != 1) goto label_0x2def50;
    r14 = hook_or_fn_0x2de720(r5, @"followStatus", "q", NSArray0__struct);
    if (!(r14 & 1)) goto label_0x2def50;
    r15 = hook_or_fn_0x2de720(r7, @"setFollowInfo:", "v", @[@"@"]);
    if (!r15) goto label_0x2def58;
    r16 = [(id)*(arg0 + 0x38) roomID];
    r17 = [(id)*(arg0 + 0x38) guest];
    r18 = hook_or_fn_0x2db6ac(r16, r17, &local_0x8, @[@"@"]);
    goto label_0x2def54;

label_0x2def50: ;

label_0x2def54: ;
    return *(arg0 + 0x38);

label_0x2dedbc: ;
label_0x2def58: ;
label_0x2def68: ;
    return (DYVal)DYVal();
}

// [0x2def74..0x2defc8]
DYVal hook_or_fn_0x2def74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"setFollowInfo:", arg1, arg2, arg3);
    r2 = objc_msgSend(arg0[0x20], r1, arg0[0x28]);
    r3 = [arg0[0x30] setOwnerLoaded:1];
    r4 = hook_or_fn_0x2de914(arg0[0x30], r1, 1, arg3);
    return [arg0[0x30] setProfileReloaded:r4];
}

// [0x2defc8..0x2deffc]
DYVal hook_or_fn_0x2defc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;

label_0x2defd8: ;
    if (!(*arg0)) goto label_0x2deff0;
    r1 = DY_SDK_CALL(memchr, "rnNoORV", (*arg0), 8);
    if (!r1) goto label_0x2deff0;
    goto label_0x2defd8;

label_0x2deff0: ;
    return (arg0 + 1);
}

// [0x2deffc..0x2df4e4] // Refs: NSDictionary, NSNumber, NSObject, NSString
DYVal hook_or_fn_0x2deffc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal local_0x10, local_0x50;
    DYVal v1, v30, v8;
    r1 = [arg0[0x20] isEqual:@"post:"];
    if (!r1) goto label_0x2df214;
    r2 = hook_or_fn_0x2dda78(arg2, @"path", @"post:", v30);
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"post:", v30);
    if (!(r4 & 1)) goto label_0x2df20c;
    r5 = [NSURLComponents componentsWithString:r2];
    r6 = [(id)r5 path];
    r7 = [(id)r6 hasSuffix:@"/"];
    if (!r7) goto label_0x2df0bc;
    r8 = [(id)r6 length];
    r9 = [(id)r6 substringToIndex:(r8 - 1)];

label_0x2df0bc: ;
    r10 = [@[@"/user/relation/update", @"/webcast/user/relation/update", @"/aweme/v1/commit/follow/user"] containsObject:r9];
    if (!r10) goto label_0x2df208;
    r11 = hook_or_fn_0x2dda78(arg2, @"parameters", r9);
    r12 = hook_or_fn_0x2d7ab8(0, r11, r9);
    r13 = [(id)r12 length];
    if (r13) goto label_0x2df17c;
    r14 = [NSDictionary class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r14, r9);
    if (!(r15 & 1)) goto label_0x2df17c;
    r16 = [(id)r11 objectForKeyedSubscript:@"current_room_id"];
    r17 = [NSString class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r17, @"current_room_id");
    if (!(r18 & 1)) goto label_0x2df148;
    goto label_0x2df170;

label_0x2df148: ;
    r19 = [NSNumber class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r19);
    if (!(r20 & 1)) goto label_0x2df178;
    r21 = [(id)r16 stringValue];

label_0x2df17c: ;
    r22 = hook_or_fn_0x2df7e0(r21);
    if (!r22) goto label_0x2df200;
    r23 = hook_or_fn_0x192488(r22);
    r24 = hook_or_fn_0x2dfa2c(arg2, @"callback");
    r25 = hook_or_fn_0x2dfa9c(r24, @"callback");
    if (!r25) goto label_0x2df1dc;
    r26 = hook_or_fn_0x2df998(r22, @"callback");
    return (r24[0x10])(r24, 0, r26);
    goto label_0x2df3b8;

label_0x2df214: ;
    r27 = hook_or_fn_0x2dda78(arg2, @"path");
    r28 = [NSString class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x2df390;
    r30 = [(id)r27 UTF8String];
    if (!r30) goto label_0x2df390;
    r31 = DY_SDK_CALL(strncmp, r30, "/webcast/", 9);
    r32 = DY_SDK_CALL(strlen, (r30 + ((r31 == 0) ? 8 : 0)), "/webcast/", 9);

label_0x2df27c: ;
    if (0 == 32) goto label_0x2df390;
    r33 = DY_SDK_CALL(strcmp, (r30 + ((r31 == 0) ? 8 : 0)), 0x7465d8[0]);
    if (!r33) goto label_0x2df2c0;
    r34 = DY_SDK_CALL(strlen, 0x7465d8[0], 0x7465d8[0]);
    if ((r32 + 1) != r34) goto label_0x2df2b8;
    r35 = DY_SDK_CALL(strncmp, (r30 + ((r31 == 0) ? 8 : 0)), 0x7465d8[0], r32);
    if (!r35) goto label_0x2df2c0;

label_0x2df2b8: ;
    goto label_0x2df27c;

label_0x2df2c0: ;
    r36 = hook_or_fn_0x2dda78(arg2, @"parameters");
    r37 = hook_or_fn_0x2d7ab8(0, r36);
    r38 = hook_or_fn_0x21179c(r36, r36);
    r39 = hook_or_fn_0x2ddd90(r37, 1);
    if (!r39) goto label_0x2df388;
    r40 = hook_or_fn_0x2dfa2c(arg2, @"callback");
    r41 = DY_SDK_CALL(objc_getAssociatedObject, arg2, 0x88bb98);
    if (r40 == r41) goto label_0x2df37c;
    r42 = hook_or_fn_0x2dfa9c(r40, 0x88bb98);
    if (!r42) goto label_0x2df37c;
    r43 = hook_or_fn_0x2dfa2c(arg2, @"responseCallback");
    if (!r43) goto label_0x2df3d8;

label_0x2df37c: ;

label_0x2df380: ;
    r44 = (v8[0x8][0x18])(arg1, arg2);
    return r44;

label_0x2df3d8: ;
    r45 = hook_or_fn_0x2de720(arg2, @"setCallback:", "v", @[@"@?"]);
    if (!(r45 & 1)) goto label_0x2df384;
    r46 = [(id)r40 copy];
    r47 = [NSObject new];
    r48 = [&local_0x10 copy];
    r49 = DY_SDK_CALL(NSSelectorFromString, @"setCallback:", @"setCallback:", "v", @[@"@?"]);
    r50 = objc_msgSend(arg2, r49, r48);
    r51 = DY_SDK_CALL(objc_setAssociatedObject, arg2, 0x88bb98, r48, 3);
    r52 = __Block_object_dispose(&local_0x50, 8, r48, 3);
    goto label_0x2df380;
    goto label_0x2df4dc;
    r53 = __Block_object_dispose(&local_0x50, 8, r48, 3);
    r54 = __Unwind_Resume(r46, 8, r48, 3);

label_0x2df170: ;
label_0x2df178: ;
label_0x2df1dc: ;
label_0x2df200: ;
label_0x2df208: ;
label_0x2df20c: ;
label_0x2df384: ;
label_0x2df388: ;
label_0x2df390: ;
label_0x2df3b8: ;
label_0x2df4dc: ;
    return (DYVal)DYVal();
}

// [0x2df4e4..0x2df650]
DYVal hook_or_fn_0x2df4e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v30, v8;
    r1 = hook_or_fn_0x2dda78(arg1, @"room", v30, arg3);
    r2 = hook_or_fn_0x2f7764(r1, @"room", v30, arg3);
    r3 = hook_or_fn_0x2ddd90(r2, 0, v30, arg3);
    r4 = [(id)r3 bound];
    if (!r4) goto label_0x2df5a8;
    r5 = [(id)r3 guest];
    if ((r5 & 1)) goto label_0x2df558;
    r6 = [(id)r3 ownerLoaded];
    if (!r6) goto label_0x2df5a8;

label_0x2df558: ;
    r7 = [(id)r3 service];
    if (r7 == r1) goto label_0x2df584;

label_0x2df574: ;
    goto label_0x2df5b0;

label_0x2df584: ;
    r8 = hook_or_fn_0x2ddf94(r3);
    if (!r8) goto label_0x2df5a8;
    r9 = [(id)r3 guest];
    if (!(r9 & 1)) goto label_0x2df5dc;
    goto label_0x2df5b0;

label_0x2df5a8: ;
    if ((0 & 1)) goto label_0x2df5cc;
    r10 = (v8[0x8][0x18])(arg1);
    return r10;

label_0x2df5dc: ;
    r11 = hook_or_fn_0x2dda78(r1, @"owner");
    r12 = hook_or_fn_0x2dda78(r11, @"followInfo");
    r13 = hook_or_fn_0x2de720(r12, @"followStatus", "q", NSArray0__struct);
    if (!r13) goto label_0x2df574;
    r14 = DY_SDK_CALL(NSSelectorFromString, @"followStatus", @"followStatus", "q", NSArray0__struct);
    r15 = objc_msgSend(r12, r14, "q");
    goto label_0x2df57c;

label_0x2df57c: ;
label_0x2df5b0: ;
label_0x2df5cc: ;
    return (DYVal)DYVal();
}

// [0x2df650..0x2df6e0]
DYVal hook_or_fn_0x2df650(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v8;
    r1 = hook_or_fn_0x2dda78(arg1, @"room", arg2, arg3);
    r2 = hook_or_fn_0x2f7764(r1, @"room", arg2, arg3);
    r3 = hook_or_fn_0x2df7e0(r2, @"room", arg2, arg3);
    if (!r3) goto label_0x2df6c0;
    r4 = hook_or_fn_0x192488(r3, @"room", arg2, arg3);
    goto label_0x2df6c8;
    return (v8[0x8][0x18])(arg1, @"room", arg2, arg3);
    return arg1;

label_0x2df6c0: ;
label_0x2df6c8: ;
    return (DYVal)DYVal();
}

// [0x2df6e0..0x2df7e0]
DYVal hook_or_fn_0x2df6e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v26, v4, v8;
    r1 = hook_or_fn_0x2df7e0(v4, arg1, arg2, arg3);
    if (!r1) goto label_0x2df790;
    r2 = hook_or_fn_0x192488(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x2df854(v26, "q@@", arg2, arg3);
    if (!r3) goto label_0x2df7b4;
    r4 = hook_or_fn_0x2df998(r1, "q@@", arg2, arg3);
    r5 = (v26[0x10])(v26, -1, r4, 0);
    goto label_0x2df7b4;

label_0x2df790: ;
    r6 = (v8[0x8][0x18])(arg1, arg2, arg3);
    return arg1;

label_0x2df7b4: ;
    return (DYVal)DYVal();
}

// [0x2df7e0..0x2df854] // Refs: NSString
DYVal hook_or_fn_0x2df7e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2df824;
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x2df824;
    r4 = hook_or_fn_0x2db9dc(arg0, r1, arg2, arg3);
    if (!r4) goto label_0x2df824;
    r5 = hook_or_fn_0x2dad14(arg0, r1, arg2, arg3);
    if (!(r5 & 1)) goto label_0x2df838;
    goto label_0x2df828;

label_0x2df824: ;
    return 0;

label_0x2df838: ;
    r6 = hook_or_fn_0x2dba18(arg0);
    goto label_0x2df828;

label_0x2df828: ;
    return (DYVal)DYVal();
}

// [0x2df854..0x2df998] // Refs: NSBlock, NSMethodSignature
DYVal hook_or_fn_0x2df854(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal cond, v0, w1, w8, w9;
    if (!DY_SDK_CALL(NSClassFromString, @"NSBlock")) goto label_0x2df980;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"NSBlock"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x2df980;
    if (!((arg0[0x8] >> 30) & 1)) goto label_0x2df980;
    if (!arg0[0x18]) goto label_0x2df980;
    if (!arg0[0x18][((cond == 0) ? 16 : 32)]) goto label_0x2df980;
    r2 = [NSMethodSignature signatureWithObjCTypes:arg0[0x18][((cond == 0) ? 16 : 32)]];
    r3 = [(id)r2 methodReturnType];
    if ((*r3) != 0x76) goto label_0x2df958;
    if (r3[0x1]) goto label_0x2df958;
    r4 = [(id)r2 numberOfArguments];
    r5 = DY_SDK_CALL(strlen, arg1, DY_SDK_CALL(NSClassFromString, @"NSBlock"), arg0[0x18][((cond == 0) ? 16 : 32)], arg3);
    if (r4 != (r5 + 1)) goto label_0x2df958;

label_0x2df8f4: ;
    if (!arg1[0]) goto label_0x2df964;
    r6 = [(id)r2 getArgumentTypeAtIndex:(0 + 1)];
    r7 = hook_or_fn_0x2defc8(r6, (0 + 1));
    if (arg1[0] != 64) goto label_0x2df944;
    if ((*r7) != 64) goto label_0x2df958;
    if (!r7[0x1]) goto label_0x2df8f4;
    if (r7[0x1] == 34) goto label_0x2df8f4;
    goto label_0x2df95c;

label_0x2df944: ;
    if (w8 != w9) goto label_0x2df958;
    if (!v0[0x1]) goto label_0x2df8f4;

label_0x2df958: ;
    goto label_0x2df984;

label_0x2df964: ;
    goto label_0x2df95c;
    goto label_0x2df970;

label_0x2df970: ;
    if (w1 != 1) goto label_0x2df994;
    r8 = DY_SDK_CALL(objc_begin_catch);
    r9 = DY_SDK_CALL(objc_end_catch, r8);

label_0x2df980: ;
    return 0;

label_0x2df994: ;
    r10 = __Unwind_Resume();

label_0x2df95c: ;
label_0x2df984: ;
    return (DYVal)DYVal();
}

// [0x2df998..0x2dfa2c] // Keys: DY778.LiveIdentity | Refs: NSDictionary, NSError
DYVal hook_or_fn_0x2df998(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r2 = [NSError errorWithDomain:@"DY778.LiveIdentity" code:1 userInfo:r1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2dfa28;
    return r2;

label_0x2dfa28: ;
    return (DYVal)DYVal();
}

// [0x2dfa2c..0x2dfa9c]
DYVal hook_or_fn_0x2dfa2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x2de720(arg0, arg1, "@?", NSArray0__struct);
    if (!r1) goto label_0x2dfa84;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, "@?", NSArray0__struct);
    r3 = objc_msgSend(arg0, r2, "@?");
    goto label_0x2dfa88;
    r4 = DY_SDK_CALL(objc_begin_catch, r3, r2, "@?", NSArray0__struct);
    r5 = DY_SDK_CALL(objc_end_catch, r4, r2, "@?", NSArray0__struct);

label_0x2dfa84: ;
    return 0;

label_0x2dfa88: ;
    return (DYVal)DYVal();
}

// [0x2dfa9c..0x2dfaa8]
DYVal hook_or_fn_0x2dfa9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x2df854(arg0, "@@", arg2, arg3);
}

// [0x2dfaa8..0x2dfb74] // Refs: NSThread
DYVal hook_or_fn_0x2dfaa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(objc_sync_enter, arg0[0x20], arg1, arg2, arg3);
    if (!(arg0[0x38][0x8][0x18] & 1)) goto label_0x2dfae8;
    r2 = DY_SDK_CALL(objc_sync_exit, arg0[0x20], arg1, arg2, arg3);
    goto label_0x2dfb60;
    *(arg0[0x38][0x8] + 0x18) = 1;
    r3 = DY_SDK_CALL(objc_sync_exit, arg0[0x20], arg1, arg2, arg3);
    r4 = [NSThread isMainThread];
    if (!r4) goto label_0x2dfb44;
    return (&local_0x0[0x10])(&local_0x0, arg1, arg2, arg3);
    goto label_0x2dfb4c;
    r5 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);

label_0x2dfb60: ;
    return arg1;

label_0x2dfae8: ;
label_0x2dfb44: ;
label_0x2dfb4c: ;
    return (DYVal)DYVal();
}

// [0x2dfb74..0x2dfc20]
DYVal hook_or_fn_0x2dfb74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal v0;
    r1 = hook_or_fn_0x2ddf94(arg0[0x20], arg1, arg2, arg3);
    if (!r1) goto label_0x2dfc18;
    r2 = [arg0[0x20] roomID];
    r3 = [arg0[0x20] guest];
    r4 = hook_or_fn_0x2db6ac(r2, r3, &local_0x0, arg3);

label_0x2dfc18: ;
    return v0;
}

// [0x2dfc20..0x2dfc5c]
DYVal hook_or_fn_0x2dfc20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (arg0[0x38][0x10])(arg0[0x38], arg1, arg2, arg3);
    if (!arg0[0x28]) goto label_0x2dfc4c;
    return r1;

label_0x2dfc4c: ;
    return hook_or_fn_0x2de914(arg0[0x30]);
}

#pragma mark - @implementation DY778LiveIdentityScope

@implementation DY778LiveIdentityScope

// [0x2dfc5c..0x2dfd4c]
- (id)retainPlaybackRoomID:(id)retainPlaybackRoomID guest:(BOOL)guest {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = retainPlaybackRoomID.length;
    if (!r1) goto label_0x2dfd1c;
    r2 = DY_SDK_CALL(objc_sync_enter, self, v30, retainPlaybackRoomID, guest);
    r3 = [NSObject new];
    r4 = retainPlaybackRoomID.copy;
    r5 = [NSNumber numberWithBool:guest];
    r6 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    *(self + 0x8) = r6;
    r7 = DY_SDK_CALL(objc_sync_exit, self, v30, &local_0x20, &local_0x8);
    goto label_0x2dfd20;

label_0x2dfd1c: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2dfd38;
    return 0;

label_0x2dfd38: ;
    r8 = DY_SDK_CALL(objc_sync_exit, self);
    goto label_0x2dfd48;
    r9 = __Unwind_Resume(r8);

label_0x2dfd20: ;
label_0x2dfd48: ;
    return (id)DYVal();
}

// [0x2dfd4c..0x2dfdb0]
- (void)releasePlaybackToken:(id)releasePlaybackToken {
    DYVal r1, r2, r3, r4, r5;
    r1 = DY_SDK_CALL(objc_sync_enter, self, releasePlaybackToken);
    if (!releasePlaybackToken) goto label_0x2dfd94;
    r2 = [self[0x8] objectForKey:@"token"];
    if (r2 != releasePlaybackToken) goto label_0x2dfd94;
    *(self + 0x8) = 0;
    r3 = DY_SDK_CALL(objc_sync_exit, self, @"token");
    return;
    r4 = DY_SDK_CALL(objc_sync_exit, self, @"token");
    r5 = __Unwind_Resume(releasePlaybackToken, @"token");

label_0x2dfd94: ;
    return;
}

// [0x2dfdb0..0x2dfdf0]
- (id)pendingOverrides {
    DYVal r1;
    if (self[0x28]) goto label_0x2dfde0;
    r1 = [NSMutableDictionary dictionary];
    *(self + 0x28) = r1;
    return self[0x28];

label_0x2dfde0: ;
    return (id)DYVal();
}

// [0x2dfdf0..0x2dfe30]
- (id)sessionOverrides {
    DYVal r1;
    if (self[0x30]) goto label_0x2dfe20;
    r1 = [NSMutableDictionary dictionary];
    *(self + 0x30) = r1;
    return self[0x30];

label_0x2dfe20: ;
    return (id)DYVal();
}

// [0x2dfe30..0x2dff28] // Keys: DY778.liveIdentity.requestContext
- (id)pushRequestGuest:(BOOL)pushRequestGuest roomID:(id)roomID {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    r1 = [NSThread currentThread];
    r2 = [(id)r1 threadDictionary];
    r3 = [(id)r2 objectForKey:@"DY778.liveIdentity.requestContext"];
    r4 = [NSNumber numberWithBool:pushRequestGuest];
    r5 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r6 = [(id)r2 setObject:r5 forKey:@"DY778.liveIdentity.requestContext"];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2dff24;
    return r3;

label_0x2dff24: ;
    return (id)DYVal();
}

// [0x2dff28..0x2dff98] // Keys: DY778.liveIdentity.requestContext
- (void)restoreRequestContext:(id)restoreRequestContext {
    DYVal r1, r2, r3, r4;
    r1 = [NSThread currentThread];
    r2 = [(id)r1 threadDictionary];
    if (!restoreRequestContext) goto label_0x2dff7c;
    r3 = [(id)r2 setObject:restoreRequestContext forKey:@"DY778.liveIdentity.requestContext"];
    goto label_0x2dff88;

label_0x2dff7c: ;
    r4 = [(id)r2 removeObjectForKey:@"DY778.liveIdentity.requestContext"];
    return;

label_0x2dff88: ;
    return;
}

// [0x2dff98..0x2e0048] // Keys: DY778.liveIdentity.requestContext
- (id)currentRoomID {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSThread currentThread];
    r2 = [(id)r1 threadDictionary];
    r3 = [(id)r2 objectForKey:@"DY778.liveIdentity.requestContext"];
    r4 = [(id)r3 objectForKey:@"room"];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x2e0020;
    goto label_0x2e0038;
    r6 = DY_SDK_CALL(objc_sync_enter, self, @"room");
    r7 = DY_SDK_CALL(objc_sync_exit, self, @"room");
    return self[0x10];

label_0x2e0020: ;
label_0x2e0038: ;
    return (id)DYVal();
}

// [0x2e0048..0x2e03a8]
- (BOOL)prepareRoomID:(id)prepareRoomID defaultGuest:(BOOL)defaultGuest {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v30, v8;
    r1 = prepareRoomID.length;
    if (!r1) goto label_0x2e010c;
    r2 = DY_SDK_CALL(objc_sync_enter, self, v30, prepareRoomID, defaultGuest);
    r3 = [self sessionOverrides];
    r4 = [(id)r3 objectForKey:prepareRoomID];
    if (r4) goto label_0x2e0248;
    r5 = [self pendingOverrides];
    r6 = [(id)r5 objectForKey:prepareRoomID];
    if (!r6) goto label_0x2e0120;
    r7 = [NSDate date];
    r8 = [(id)r7 timeIntervalSince1970];
    r9 = [(id)r6 objectForKey:@"time"];
    r10 = [(id)r9 doubleValue];
    goto label_0x2e0124;
    r11 = [self guestForRoomID:0 defaultGuest:defaultGuest];
    goto label_0x2e0358;

label_0x2e0120: ;

label_0x2e0124: ;
    r12 = [self[0x8] objectForKey:@"room"];
    r13 = [(id)r12 isEqual:prepareRoomID];
    if (!r13) goto label_0x2e016c;
    r14 = [self[0x8] objectForKey:@"guest"];
    if ((0 & 1)) goto label_0x2e0178;
    if (!r14) goto label_0x2e0198;
    goto label_0x2e01c8;
    if (!0) goto label_0x2e0198;
    r15 = [(id)r11 objectForKey:@"guest"];
    goto label_0x2e01b4;
    r16 = [NSNumber numberWithBool:0];
    if (!1) goto label_0x2e01c0;

label_0x2e01c0: ;
    if (!0) goto label_0x2e01c8;

label_0x2e01c8: ;
    r17 = [self sessionOverrides];
    r18 = [(id)r17 setObject:r16 forKey:prepareRoomID];
    if (!0) goto label_0x2e0230;
    r19 = [(id)r11 objectForKey:@"ticket"];
    if (!r19) goto label_0x2e0230;
    if (self[0x40]) goto label_0x2e0228;
    r20 = [NSMutableDictionary dictionary];
    *(self + 0x40) = r20;
    r21 = [self[0x40] setObject:r19 forKey:prepareRoomID];
    goto label_0x2e023c;

label_0x2e0230: ;
    r22 = [self[0x40] removeObjectForKey:prepareRoomID];

label_0x2e0248: ;
    r23 = [self pendingOverrides];
    r24 = [(id)r23 removeObjectForKey:prepareRoomID];

label_0x2e0264: ;
    r25 = [self sessionOverrides];
    r26 = [(id)r25 count];
    if (!(r26 hi 16)) goto label_0x2e0348;
    r27 = [self sessionOverrides];
    r28 = [(id)r27 allKeys];
    r29 = [(id)r28 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r29) goto label_0x2e0344;

label_0x2e02c0: ;
    if ((*v8) == (*v8)) goto label_0x2e02d0;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);
    r31 = [(*v8)[0] isEqualToString:self[0x10]];
    if ((r31 & 1)) goto label_0x2e02ec;
    r32 = [(*v8)[0] isEqualToString:prepareRoomID];
    if (!(r32 & 1)) goto label_0x2e0304;
    if ((0 + 1) < r29) goto label_0x2e02c4;
    r33 = [(id)r28 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r33) goto label_0x2e02c0;
    goto label_0x2e0344;
    if (!(*v8)[0]) goto label_0x2e0348;
    r34 = [self sessionOverrides];
    r35 = [(id)r34 removeObjectForKey:(*v8)[0]];
    r36 = [self[0x38] removeObjectForKey:(*v8)[0]];
    r37 = [self[0x40] removeObjectForKey:(*v8)[0]];
    goto label_0x2e0264;
    r38 = [(id)r16 boolValue];
    r39 = DY_SDK_CALL(objc_sync_exit, self, (*v8)[0], &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x2e0370;
    return r38;

label_0x2e0370: ;
    goto label_0x2e03a0;
    goto label_0x2e03a0;
    goto label_0x2e03a0;
    goto label_0x2e03a0;
    goto label_0x2e03a0;
    goto label_0x2e03a0;
    goto label_0x2e03a0;
    goto label_0x2e03a0;
    goto label_0x2e03a0;
    goto label_0x2e03a4;
    r40 = DY_SDK_CALL(objc_sync_exit, self);
    r41 = __Unwind_Resume(v0);

label_0x2e010c: ;
label_0x2e016c: ;
label_0x2e0178: ;
label_0x2e0198: ;
label_0x2e01b4: ;
label_0x2e0228: ;
label_0x2e023c: ;
label_0x2e02c4: ;
label_0x2e02d0: ;
label_0x2e02ec: ;
label_0x2e0304: ;
label_0x2e0344: ;
label_0x2e0348: ;
label_0x2e0358: ;
label_0x2e03a0: ;
label_0x2e03a4: ;
    return (BOOL)DYVal();
}

// [0x2e03a8..0x2e05a4]
- (void)bindRoomID:(id)bindRoomID token:(id)token defaultGuest:(BOOL)defaultGuest {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v30, v8;
    r1 = bindRoomID.length;
    if (!token) goto label_0x2e0568;
    if (!r1) goto label_0x2e0568;
    r2 = DY_SDK_CALL(objc_sync_enter, self, v30, bindRoomID, token);
    if (self[0x18] != token) goto label_0x2e0404;
    r3 = [self[0x10] isEqualToString:bindRoomID];
    if (!r3) goto label_0x2e0404;
    if (self[0x20]) goto label_0x2e0560;

label_0x2e0404: ;
    r4 = [self[0x10] length];
    if (!r4) goto label_0x2e0454;
    r5 = [self[0x10] isEqualToString:bindRoomID];
    if ((r5 & 1)) goto label_0x2e0454;
    r6 = [self sessionOverrides];
    r7 = [(id)r6 removeObjectForKey:self[0x10]];
    r8 = [self[0x38] removeObjectForKey:self[0x10]];
    r9 = [self[0x40] removeObjectForKey:self[0x10]];
    r10 = [self prepareRoomID:bindRoomID defaultGuest:defaultGuest];
    r11 = [self pendingOverrides];
    r12 = [(id)r11 removeAllObjects];
    r13 = bindRoomID.copy;
    *(self + 0x10) = r13;
    *(self + 0x18) = token;
    r14 = [NSNumber numberWithBool:r10];
    *(self + 0x20) = r14;
    if (self[0x38]) goto label_0x2e04c0;
    r15 = [NSMutableDictionary dictionary];
    *(self + 0x38) = r15;
    r16 = [self[0x38] setObject:token forKey:bindRoomID];
    r17 = [self[0x40] removeAllObjects];
    r18 = [self sessionOverrides];
    r19 = [(id)r18 allKeys];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r20) goto label_0x2e055c;

label_0x2e0508: ;
    if ((*v8) == (*self[0x38])) goto label_0x2e0518;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);
    r22 = [(*v8)[0] isEqualToString:bindRoomID];
    if ((r22 & 1)) goto label_0x2e0548;
    r23 = [self sessionOverrides];
    r24 = [(id)r23 removeObjectForKey:(*v8)[0]];
    r25 = [self[0x38] removeObjectForKey:(*v8)[0]];
    if ((0 + 1) < r20) goto label_0x2e050c;
    r26 = [(id)r19 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r26) goto label_0x2e0508;
    r27 = DY_SDK_CALL(objc_sync_exit, self, &local_0x0, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x2e0580;
    return;

label_0x2e0580: ;
    goto label_0x2e059c;
    goto label_0x2e059c;
    goto label_0x2e059c;
    goto label_0x2e059c;
    goto label_0x2e05a0;
    r28 = DY_SDK_CALL(objc_sync_exit, self);
    r29 = __Unwind_Resume(v0);

label_0x2e0454: ;
label_0x2e04c0: ;
label_0x2e050c: ;
label_0x2e0518: ;
label_0x2e0548: ;
label_0x2e055c: ;
label_0x2e0560: ;
label_0x2e0568: ;
label_0x2e059c: ;
label_0x2e05a0: ;
    return;
}

// [0x2e05a4..0x2e081c]
- (BOOL)storeNextRoomGuest:(BOOL)storeNextRoomGuest roomID:(id)roomID ticket:(id)ticket {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x18, local_0x28, local_0x40, local_0x8;
    DYVal stack_chk_guard, v0, v30;
    double d0 = 0.0;
    r1 = roomID.length;
    if (!r1) goto label_0x2e06dc;
    r2 = DY_SDK_CALL(objc_sync_enter, self, v30, storeNextRoomGuest, roomID);
    r3 = [self[0x10] isEqualToString:roomID];
    if (!r3) goto label_0x2e0620;
    r4 = [self sessionOverrides];
    r5 = [(id)r4 objectForKey:roomID];
    if (!r5) goto label_0x2e0620;
    goto label_0x2e07c8;

label_0x2e0620: ;
    r6 = [self sessionOverrides];
    r7 = [(id)r6 removeObjectForKey:roomID];
    r8 = [self[0x38] removeObjectForKey:roomID];
    r9 = [self[0x40] removeObjectForKey:roomID];
    r10 = [NSDate date];
    r11 = [(id)r10 timeIntervalSince1970];
    r12 = [NSNumber numberWithDouble:d0];
    if (!ticket) goto label_0x2e06e4;
    r13 = [NSNumber numberWithBool:storeNextRoomGuest];
    r14 = [NSDictionary dictionaryWithObjects:&local_0x40 forKeys:&local_0x28 count:3];
    goto label_0x2e071c;

label_0x2e06dc: ;
    goto label_0x2e07d0;

label_0x2e06e4: ;
    r15 = [NSNumber numberWithBool:storeNextRoomGuest];
    r16 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];

label_0x2e071c: ;
    r17 = [self pendingOverrides];
    r18 = [(id)r17 setObject:v0 forKey:roomID];
    r19 = [self pendingOverrides];
    r20 = [(id)r19 count];
    if (!(r20 hi 16)) goto label_0x2e07bc;
    r21 = [self pendingOverrides];
    r22 = [self pendingOverrides];
    r23 = [(id)r22 allKeys];
    r24 = [(id)r23 firstObject];
    r25 = [(id)r21 removeObjectForKey:r24];
    goto label_0x2e073c;
    r26 = DY_SDK_CALL(objc_sync_exit, self, r24, roomID);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2e07fc;
    return 1;

label_0x2e07fc: ;
    goto label_0x2e0814;
    goto label_0x2e0814;
    goto label_0x2e0814;
    goto label_0x2e0818;
    r27 = DY_SDK_CALL(objc_sync_exit, self);
    r28 = __Unwind_Resume(v0);

label_0x2e073c: ;
label_0x2e07bc: ;
label_0x2e07c8: ;
label_0x2e07d0: ;
label_0x2e0814: ;
label_0x2e0818: ;
    return (BOOL)DYVal();
}

// [0x2e081c..0x2e0824]
- (BOOL)setNextRoomGuest:(BOOL)nextRoomGuest roomID:(id)roomID {
    return [self storeNextRoomGuest:nextRoomGuest roomID:roomID ticket:0];
}

// [0x2e0824..0x2e087c]
- (id)prepareNextRoomGuest:(BOOL)prepareNextRoomGuest roomID:(id)roomID {
    DYVal r1, r2;
    r1 = [NSObject new];
    r2 = [self storeNextRoomGuest:prepareNextRoomGuest roomID:roomID ticket:r1];
    return ((r2 != 0) ? r1 : 0);
}

// [0x2e087c..0x2e0930]
- (void)cancelNextRoomID:(id)cancelNextRoomID token:(id)token {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = cancelNextRoomID.length;
    if (!token) goto label_0x2e0918;
    if (!r1) goto label_0x2e0918;
    r2 = DY_SDK_CALL(objc_sync_enter, self, cancelNextRoomID, token);
    r3 = [self pendingOverrides];
    r4 = [(id)r3 objectForKey:cancelNextRoomID];
    r5 = [(id)r4 objectForKey:@"ticket"];
    if (r5 != token) goto label_0x2e090c;
    r6 = [self pendingOverrides];
    r7 = [(id)r6 removeObjectForKey:cancelNextRoomID];
    r8 = DY_SDK_CALL(objc_sync_exit, self, cancelNextRoomID, token);
    return;
    r9 = DY_SDK_CALL(objc_sync_exit, self, cancelNextRoomID, token);
    r10 = __Unwind_Resume(cancelNextRoomID, cancelNextRoomID, token);

label_0x2e090c: ;
label_0x2e0918: ;
    return;
}

// [0x2e0930..0x2e09fc]
- (void)abandonNextRoomID:(id)abandonNextRoomID token:(id)token {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = abandonNextRoomID.length;
    if (!token) goto label_0x2e09ac;
    if (!r1) goto label_0x2e09ac;
    r2 = DY_SDK_CALL(objc_sync_enter, self, abandonNextRoomID, token);
    r3 = [self cancelNextRoomID:abandonNextRoomID token:token];
    r4 = [self[0x40] objectForKey:abandonNextRoomID];
    if (r4 != token) goto label_0x2e09a0;
    r5 = [self[0x38] objectForKey:abandonNextRoomID];
    if (!r5) goto label_0x2e09bc;
    r6 = DY_SDK_CALL(objc_sync_exit, self, abandonNextRoomID, token);
    return;

label_0x2e09bc: ;
    r7 = [self[0x10] isEqualToString:abandonNextRoomID];
    if ((r7 & 1)) goto label_0x2e09a4;
    r8 = [self sessionOverrides];
    r9 = [(id)r8 removeObjectForKey:abandonNextRoomID];
    r10 = [self[0x40] removeObjectForKey:abandonNextRoomID];
    goto label_0x2e09a4;
    r11 = DY_SDK_CALL(objc_sync_exit, self, abandonNextRoomID);
    r12 = __Unwind_Resume(r10, abandonNextRoomID);

label_0x2e09a0: ;
label_0x2e09a4: ;
label_0x2e09ac: ;
    return;
}

// [0x2e09fc..0x2e0b50]
- (BOOL)hasRoom:(id)hasRoom {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v30;
    r1 = DY_SDK_CALL(objc_sync_enter, self, v30, hasRoom);
    r2 = hasRoom.length;
    if (!r2) goto label_0x2e0a90;
    r3 = [self pendingOverrides];
    r4 = [(id)r3 objectForKey:hasRoom];
    if (!r4) goto label_0x2e0a90;
    r5 = [NSDate date];
    r6 = [(id)r5 timeIntervalSince1970];
    r7 = [(id)r4 objectForKey:@"time"];
    r8 = [(id)r7 doubleValue];
    goto label_0x2e0b30;
    r9 = hasRoom.length;
    if (!r9) goto label_0x2e0ab8;
    r10 = [self[0x30] objectForKey:hasRoom];
    if (!r10) goto label_0x2e0adc;
    goto label_0x2e0b00;

label_0x2e0ab8: ;
    if (!self[0x18]) goto label_0x2e0b2c;
    r11 = [self[0x10] length];
    if (!r11) goto label_0x2e0b2c;
    goto label_0x2e0b30;

label_0x2e0adc: ;
    r12 = [self[0x8] objectForKey:@"room"];
    r13 = [(id)r12 isEqual:hasRoom];
    if (!(r13 & 1)) goto label_0x2e0b08;

label_0x2e0b00: ;
    goto label_0x2e0b30;

label_0x2e0b08: ;
    if (!self[0x18]) goto label_0x2e0b2c;
    r14 = [self[0x10] length];
    if (!r14) goto label_0x2e0b2c;
    r15 = [self[0x10] isEqualToString:hasRoom];
    goto label_0x2e0b30;

label_0x2e0b2c: ;
    r16 = DY_SDK_CALL(objc_sync_exit, self);
    return 0;
    r17 = DY_SDK_CALL(objc_sync_exit, self);
    r18 = __Unwind_Resume(0);

label_0x2e0a90: ;
label_0x2e0b30: ;
    return (BOOL)DYVal();
}

// [0x2e0b50..0x2e0c78]
- (BOOL)setGuest:(BOOL)guest token:(id)token {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0;
    r1 = DY_SDK_CALL(objc_sync_enter, self, guest, token);
    if (!token) goto label_0x2e0b84;
    if (self[0x18] == token) goto label_0x2e0ba0;

label_0x2e0b84: ;
    r2 = DY_SDK_CALL(objc_sync_exit, self);
    return 0;

label_0x2e0ba0: ;
    r3 = [self[0x10] length];
    if (!r3) goto label_0x2e0b84;
    r4 = [NSNumber numberWithBool:0];
    *(self + 0x20) = r4;
    r5 = [self sessionOverrides];
    r6 = [(id)r5 setObject:self[0x20] forKey:self[0x10]];
    r7 = [self sessionOverrides];
    r8 = [(id)r7 count];
    if (r8 < 17) goto label_0x2e0c60;
    r9 = [self sessionOverrides];
    r10 = [(id)r9 allKeys];
    r11 = [(id)r10 firstObject];
    r12 = [self sessionOverrides];
    r13 = [(id)r12 removeObjectForKey:r11];
    r14 = [self[0x40] removeObjectForKey:r11];
    goto label_0x2e0be0;

label_0x2e0c60: ;
    goto label_0x2e0b88;
    goto label_0x2e0c70;
    goto label_0x2e0c70;
    r15 = DY_SDK_CALL(objc_sync_exit, self);
    r16 = __Unwind_Resume(v0);

label_0x2e0b88: ;
label_0x2e0be0: ;
label_0x2e0c70: ;
    return (BOOL)DYVal();
}

// [0x2e0c78..0x2e0d40]
- (void)clearRoomGuest:(id)clearRoomGuest token:(id)token {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = clearRoomGuest.length;
    if (!token) goto label_0x2e0d28;
    if (!r1) goto label_0x2e0d28;
    r2 = DY_SDK_CALL(objc_sync_enter, self, clearRoomGuest, token);
    r3 = [self[0x38] objectForKey:clearRoomGuest];
    if (r3 != token) goto label_0x2e0d20;
    r4 = [self sessionOverrides];
    r5 = [(id)r4 removeObjectForKey:clearRoomGuest];
    r6 = [self[0x38] removeObjectForKey:clearRoomGuest];
    r7 = [self[0x40] removeObjectForKey:clearRoomGuest];
    r8 = [self[0x10] isEqualToString:clearRoomGuest];
    if (!r8) goto label_0x2e0d20;
    *(self + 0x20) = 0;
    *(self + 0x18) = 0;
    *(self + 0x10) = 0;
    r9 = DY_SDK_CALL(objc_sync_exit, self, clearRoomGuest, token);
    return;
    r10 = DY_SDK_CALL(objc_sync_exit, self, clearRoomGuest, token);
    r11 = __Unwind_Resume(clearRoomGuest, clearRoomGuest, token);

label_0x2e0d20: ;
label_0x2e0d28: ;
    return;
}

// [0x2e0d40..0x2e0de0]
- (void)forgetRoomID:(id)forgetRoomID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = forgetRoomID.length;
    if (!r1) goto label_0x2e0dcc;
    r2 = DY_SDK_CALL(objc_sync_enter, self, forgetRoomID);
    r3 = [self sessionOverrides];
    r4 = [(id)r3 removeObjectForKey:forgetRoomID];
    r5 = [self[0x38] removeObjectForKey:forgetRoomID];
    r6 = [self[0x40] removeObjectForKey:forgetRoomID];
    r7 = [self pendingOverrides];
    r8 = [(id)r7 removeObjectForKey:forgetRoomID];
    r9 = [self[0x10] isEqualToString:forgetRoomID];
    if (!r9) goto label_0x2e0dc4;
    *(self + 0x20) = 0;
    *(self + 0x18) = 0;
    *(self + 0x10) = 0;
    r10 = DY_SDK_CALL(objc_sync_exit, self, forgetRoomID);

label_0x2e0dcc: ;
    return;
    r11 = DY_SDK_CALL(objc_sync_exit, self);
    r12 = __Unwind_Resume(forgetRoomID);

label_0x2e0dc4: ;
    return;
}

// [0x2e0de0..0x2e0e24]
- (void)clearToken:(id)clearToken {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(objc_sync_enter, self, clearToken);
    if (!clearToken) goto label_0x2e0e10;
    if (self[0x18] != clearToken) goto label_0x2e0e10;
    *(self + 0x18) = 0;
    r2 = DY_SDK_CALL(objc_sync_exit, self, clearToken);
    return;

label_0x2e0e10: ;
    return;
}

// [0x2e0e24..0x2e10c4] // Keys: DY778.liveIdentity.requestContext
- (BOOL)guestForRoomID:(id)guestForRoomID defaultGuest:(BOOL)defaultGuest {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal v0, v30;
    double d8 = 0.0;
    r1 = [NSThread currentThread];
    r2 = [(id)r1 threadDictionary];
    r3 = [(id)r2 objectForKey:@"DY778.liveIdentity.requestContext"];
    r4 = [(id)r3 objectForKey:@"room"];
    if (!r3) goto label_0x2e0edc;
    r5 = guestForRoomID.length;
    if (!r5) goto label_0x2e0ebc;
    r6 = [(id)r4 length];
    if (!r6) goto label_0x2e0ebc;
    r7 = [(id)r4 isEqualToString:guestForRoomID];
    if (!r7) goto label_0x2e0edc;
    r8 = [(id)r3 objectForKey:@"guest"];
    r9 = [(id)r8 boolValue];
    goto label_0x2e1090;
    r10 = DY_SDK_CALL(objc_sync_enter, r8, v30, @"guest", defaultGuest);
    r11 = guestForRoomID.length;
    if (!r11) goto label_0x2e0f20;
    r12 = [(id)r8 sessionOverrides];
    r13 = [(id)r12 objectForKey:guestForRoomID];
    if (!r13) goto label_0x2e0f20;
    r14 = [(id)r13 boolValue];
    goto label_0x2e1088;
    r15 = guestForRoomID.length;
    if (!r15) goto label_0x2e0fb0;
    r16 = [(id)r8 pendingOverrides];
    r17 = [(id)r16 objectForKey:guestForRoomID];
    if (!r17) goto label_0x2e0fb4;
    r18 = [NSDate date];
    r19 = [(id)r18 timeIntervalSince1970];
    r20 = [(id)r17 objectForKey:@"time"];
    r21 = [(id)r20 doubleValue];
    if ((d8 - guestForRoomID) ls 30) goto label_0x2e1060;
    r22 = [(id)r8 pendingOverrides];
    r23 = [(id)r22 removeObjectForKey:guestForRoomID];
    goto label_0x2e0fb4;

label_0x2e0fb0: ;
    r24 = guestForRoomID.length;
    if (!r24) goto label_0x2e0ffc;
    r25 = [r8[0x8] objectForKey:@"room"];
    r26 = [(id)r25 isEqual:guestForRoomID];
    if (!r26) goto label_0x2e0ffc;
    r27 = [r8[0x8] objectForKey:@"guest"];
    r28 = [(id)r27 boolValue];
    goto label_0x2e1078;

label_0x2e0ffc: ;
    if (!r8[0x20]) goto label_0x2e1028;
    r29 = guestForRoomID.length;
    if (!r29) goto label_0x2e1018;
    r30 = [guestForRoomID isEqualToString:r8[0x10]];
    if (!(r30 & 1)) goto label_0x2e1028;

label_0x2e1018: ;
    r31 = [r8[0x20] boolValue];
    goto label_0x2e1080;
    r32 = guestForRoomID.length;
    if (!r32) goto label_0x2e10ac;
    r33 = [(id)r8 sessionOverrides];
    r34 = [(id)r33 objectForKey:guestForRoomID];
    if (!r34) goto label_0x2e107c;
    r35 = [(id)r34 boolValue];
    goto label_0x2e1078;
    r36 = [0 objectForKey:@"guest"];
    r37 = [(id)r36 boolValue];

label_0x2e1078: ;
    r38 = DY_SDK_CALL(objc_sync_exit, r8);
    return v0;

label_0x2e10ac: ;
    goto label_0x2e107c;
    goto label_0x2e10bc;
    goto label_0x2e10bc;
    r39 = DY_SDK_CALL(objc_sync_exit, r8);
    r40 = __Unwind_Resume(v0);

label_0x2e0ebc: ;
label_0x2e0edc: ;
label_0x2e0f20: ;
label_0x2e0fb4: ;
label_0x2e1028: ;
label_0x2e1060: ;
label_0x2e107c: ;
label_0x2e1080: ;
label_0x2e1088: ;
label_0x2e1090: ;
label_0x2e10bc: ;
    return (BOOL)DYVal();
}

// [0x2e10c4..0x2e10f8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
