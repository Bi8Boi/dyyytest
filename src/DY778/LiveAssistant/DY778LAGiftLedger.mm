// ============================================================================
//  DY778LAGiftLedger.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAGiftLedger : NSObject
//  Layout    : Binary Class @ 0x885188 | Instance Size: 72 bytes
//  Members   : 8 ivars, 9 properties, 26 methods, 34 helper/hook funcs
//  Class Refs: NSArray, NSCharacterSet, NSData, NSDate, NSDictionary, NSMutableArray, NSMutableDictionary, NSMutableOrderedSet (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x29ea2c..0x29ea84]
DYVal hook_or_fn_0x29ea2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 objectForKeyedSubscript:@"giftID"];
    r2 = hook_or_fn_0x2a18cc(r1, arg1, @"giftID", arg3);
    r3 = [(id)r2 isEqual:arg0[0x20]];
    return r3;
}

// [0x29ea84..0x29ea88]
DYVal hook_or_fn_0x29ea84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 displayChanged:arg2];
}

// [0x29ea88..0x29eab4]
DYVal hook_or_fn_0x29ea88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] table];
    r2 = [(id)r1 reloadData];
    return r1;
}

// [0x2a14c0..0x2a1564] // GlobalBlock struct @ 0x7456d0
DYVal __global_block_invoke_0x2a14c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 objectForKeyedSubscript:@"contribution"];
    r2 = [(id)arg2 objectForKeyedSubscript:@"contribution"];
    r3 = hook_or_fn_0x2a1564(r1, r2, @"contribution", arg3);
    if (r3) goto label_0x2a1550;
    r4 = [(id)arg1 objectForKeyedSubscript:@"ledgerKey"];
    r5 = [(id)arg2 objectForKeyedSubscript:@"ledgerKey"];
    r6 = [(id)r4 compare:r5];
    return r6;

label_0x2a1550: ;
    return (DYVal)DYVal();
}

// [0x2a1564..0x2a15a0]
DYVal hook_or_fn_0x2a1564(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2a15a0(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2a15a0(arg1, arg1, arg2, arg3);
    return ((r2 >= r1) ? (r2 hi r1) : 0);
}

// [0x2a15a0..0x2a15e0]
DYVal hook_or_fn_0x2a15a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x2a15cc;
    r2 = [(id)arg0 UTF8String];
    r3 = DY_SDK_CALL(strtoull, r2, 0, 10, arg3);
    goto label_0x2a15d0;

label_0x2a15cc: ;
    return 0;

label_0x2a15d0: ;
    return (DYVal)DYVal();
}

// [0x2a15e0..0x2a1628]
DYVal hook_or_fn_0x2a15e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [((arg0 == 0) ? NSDictionary0__struct : arg0) allValues];
    r2 = [(id)r1 sortedArrayUsingComparator:__global_block_0x2a1628];
    return r2;
}

// [0x2a1628..0x2a1714] // GlobalBlock struct @ 0x7456f0
DYVal __global_block_invoke_0x2a1628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [(id)arg1 objectForKeyedSubscript:@"total"];
    r2 = [(id)arg2 objectForKeyedSubscript:@"total"];
    r3 = hook_or_fn_0x2a1564(r1, r2, @"total", arg3);
    if (!r3) goto label_0x2a1698;
    if (!r3) goto label_0x2a16d4;
    return r3;

label_0x2a1698: ;
    r4 = [(id)arg1 objectForKeyedSubscript:@"count"];
    r5 = [(id)arg2 objectForKeyedSubscript:@"count"];
    r6 = hook_or_fn_0x2a1564(r4, r5, @"count");
    if (r6) goto label_0x2a1684;

label_0x2a16d4: ;
    r7 = [(id)arg1 objectForKeyedSubscript:@"giftID"];
    r8 = [(id)arg2 objectForKeyedSubscript:@"giftID"];
    r9 = [(id)r7 compare:r8 options:64];
    goto label_0x2a1684;

label_0x2a1684: ;
    return (DYVal)DYVal();
}

// [0x2a1714..0x2a17b8] // GlobalBlock struct @ 0x7456b0
DYVal __global_block_invoke_0x2a1714(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 objectForKeyedSubscript:@"contribution"];
    r2 = [(id)arg2 objectForKeyedSubscript:@"contribution"];
    r3 = hook_or_fn_0x2a1564(r1, r2, @"contribution", arg3);
    if (r3) goto label_0x2a17a4;
    r4 = [(id)arg1 objectForKeyedSubscript:@"ledgerKey"];
    r5 = [(id)arg2 objectForKeyedSubscript:@"ledgerKey"];
    r6 = [(id)r4 compare:r5];
    return r6;

label_0x2a17a4: ;
    return (DYVal)DYVal();
}

// [0x2a17b8..0x2a1834] // Refs: NSNumber
DYVal hook_or_fn_0x2a17b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [NSNumber numberWithUnsignedInteger:arg1];
    r2 = [(id)arg0 objectForKeyedSubscript:r1];
    r3 = [(id)r2 count];
    if (r3 != 1) goto label_0x2a1818;
    r4 = hook_or_fn_0x2a50d0(arg0, arg1, r1, arg3);
    goto label_0x2a181c;

label_0x2a1818: ;
    return 0;

label_0x2a181c: ;
    return (DYVal)DYVal();
}

// [0x2a1834..0x2a18cc] // Refs: NSNumber
DYVal hook_or_fn_0x2a1834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v30;
    r1 = [NSNumber numberWithUnsignedInteger:arg1];
    r2 = [(id)arg0 objectForKeyedSubscript:r1];
    r3 = [(id)r2 count];
    if (r3 != 1) goto label_0x2a18a0;
    r4 = hook_or_fn_0x2a5074(arg0, arg1, r1, v30);
    r5 = [(id)r4 length];
    return ((r5 hi arg2) ? @"" : r4);

label_0x2a18a0: ;
    return (DYVal)DYVal();
}

// [0x2a18cc..0x2a1934] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x2a18cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x2a1920;
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x2a1918;
    r5 = [(id)arg0 stringValue];
    goto label_0x2a1924;

label_0x2a1918: ;
    return @"";

label_0x2a1920: ;
label_0x2a1924: ;
    return (DYVal)DYVal();
}

// [0x2a1934..0x2a1970] // Refs: NSDictionary
DYVal hook_or_fn_0x2a1934(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? arg0 : NSDictionary0__struct);
}

// [0x2a1970..0x2a19ac] // Refs: NSArray
DYVal hook_or_fn_0x2a1970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? arg0 : NSArray0__struct);
}

// [0x2a19ac..0x2a1ab4] // Refs: NSNumber
DYVal hook_or_fn_0x2a19ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2a1a04;
    r3 = [(id)arg0 class];
    r4 = [kCFBooleanTrue class];
    if (r3 == r4) goto label_0x2a1a34;
    r5 = [(id)arg0 objCType];
    if (!(*r5)) goto label_0x2a1a38;
    if ((*r5) == 0x64) goto label_0x2a1a38;
    if ((*r5) == 0x66) goto label_0x2a1a38;

label_0x2a1a04: ;
    r6 = hook_or_fn_0x2a18cc(arg0);
    r7 = [(id)r6 length];
    if (!r7) goto label_0x2a1a28;
    r8 = [(id)r6 length];
    if (r8 ls 20) goto label_0x2a1a48;
    goto label_0x2a1a38;
    return @"";

label_0x2a1a48: ;
    r9 = [(id)r6 length];
    if (0 >= r9) goto label_0x2a1a84;
    r10 = [(id)r6 characterAtIndex:0];
    if (r10 < 48) goto label_0x2a1a2c;
    r11 = [(id)r6 characterAtIndex:0];
    if (r11 ls 57) goto label_0x2a1a50;
    goto label_0x2a1a2c;
    r12 = [(id)r6 length];
    if (r12 != 20) goto label_0x2a1aa8;
    r13 = [(id)r6 compare:@"18446744073709551615"];
    if (r13 == 1) goto label_0x2a1a28;
    goto label_0x2a1a2c;

label_0x2a1a28: ;
label_0x2a1a2c: ;
label_0x2a1a34: ;
label_0x2a1a38: ;
label_0x2a1a50: ;
label_0x2a1a84: ;
label_0x2a1aa8: ;
    return (DYVal)DYVal();
}

// [0x2a1ab4..0x2a1c1c] // Refs: NSNumber
DYVal hook_or_fn_0x2a1ab4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2a1b18;
    r3 = [(id)arg0 class];
    r4 = [kCFBooleanTrue class];
    if (r3 == r4) goto label_0x2a1ba8;
    r5 = [(id)arg0 objCType];
    if (!(*r5)) goto label_0x2a1c0c;
    if ((*r5) == 0x64) goto label_0x2a1c0c;
    if ((*r5) == 0x66) goto label_0x2a1c0c;

label_0x2a1b18: ;
    r6 = hook_or_fn_0x2a18cc(arg0);
    r7 = [(id)r6 hasPrefix:@"-"];
    if (!r7) goto label_0x2a1b58;
    r8 = [(id)r6 substringFromIndex:1];

label_0x2a1b58: ;
    r9 = hook_or_fn_0x2a19ac(r8);
    if (!r7) goto label_0x2a1b80;
    goto label_0x2a1b88;

label_0x2a1b80: ;
    r10 = [(id)r9 length];
    if (!r10) goto label_0x2a1ba0;
    r11 = [(id)r9 length];
    r12 = [@"9223372036854775807" length];
    if (r11 ls r12) goto label_0x2a1bb0;
    goto label_0x2a1c04;
    goto label_0x2a1c0c;
    r13 = [(id)r9 length];
    r14 = [@"" length];
    if (r13 != r14) goto label_0x2a1bd0;
    r15 = [(id)r9 compare:@""];
    if (r15 == 1) goto label_0x2a1ba0;

label_0x2a1bd0: ;
    r16 = [(id)r6 UTF8String];
    r17 = DY_SDK_CALL(strtoll, r16, 0, 10);
    r18 = [NSNumber numberWithLongLong:r17];
    r19 = [(id)r18 stringValue];
    return r19;

label_0x2a1b88: ;
label_0x2a1ba0: ;
label_0x2a1ba8: ;
label_0x2a1bb0: ;
label_0x2a1c04: ;
label_0x2a1c0c: ;
    return (DYVal)DYVal();
}

// [0x2a1c1c..0x2a1c74]
DYVal hook_or_fn_0x2a1c1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2a19ac(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 length];
    if (0 >= r2) goto label_0x2a1c60;
    r3 = [(id)r1 characterAtIndex:0];
    if (r3 == 48) goto label_0x2a1c38;
    goto label_0x2a1c64;

label_0x2a1c60: ;
    return 0;

label_0x2a1c38: ;
label_0x2a1c64: ;
    return (DYVal)DYVal();
}

// [0x2a1c74..0x2a2298] // Refs: NSDictionary, NSMutableOrderedSet, NSString, NSURL
DYVal hook_or_fn_0x2a1c74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x110, local_0x148, local_0x180, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v30, v8, v9;
    r1 = hook_or_fn_0x2a1934(arg0, v30, arg2, arg3);
    r2 = [(id)r1 objectForKeyedSubscript:@"id_str"];
    r3 = hook_or_fn_0x2a1c1c(r2, v30, @"id_str", arg3);
    if (!r3) goto label_0x2a1cdc;
    goto label_0x2a1d54;

label_0x2a1cdc: ;
    r4 = [(id)r1 objectForKeyedSubscript:@"id"];
    r5 = hook_or_fn_0x2a1c1c(r4, @"id");
    if (!r5) goto label_0x2a1d18;
    goto label_0x2a1d4c;
    r6 = [(id)r1 objectForKeyedSubscript:@"uid"];
    r7 = hook_or_fn_0x2a1c1c(r6, @"uid");
    r8 = [(id)r1 objectForKeyedSubscript:@"own_room"];
    r9 = hook_or_fn_0x2a1934(r8, @"own_room");
    r10 = [(id)r9 objectForKeyedSubscript:@"room_ids_str"];
    r11 = hook_or_fn_0x2a1970(r10, @"room_ids_str");
    r12 = [(id)r1 objectForKeyedSubscript:@"sec_uid"];
    if (r12) goto label_0x2a1e10;
    r13 = [(id)r1 objectForKeyedSubscript:@"sec_user_id"];

label_0x2a1e10: ;
    r14 = hook_or_fn_0x2a18cc(v8);
    r15 = [(id)r1 objectForKeyedSubscript:@"nickname"];
    r16 = hook_or_fn_0x2a18cc(r15, @"nickname");
    r17 = [(id)r1 objectForKeyedSubscript:@"display_id"];
    if (r17) goto label_0x2a1eac;
    r18 = [(id)r1 objectForKeyedSubscript:@"unique_id"];

label_0x2a1eac: ;
    r19 = hook_or_fn_0x2a18cc();
    r20 = [(id)r11 firstObject];
    r21 = hook_or_fn_0x2a1c1c(r20);
    r22 = [NSMutableOrderedSet orderedSet];
    r23 = [@[@"avatar_thumb", @"avatar_medium", @"avatar_large"] countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (!r23) goto label_0x2a2158;

label_0x2a1f5c: ;

label_0x2a1f60: ;
    if ((*v8) == v9) goto label_0x2a1f78;
    r24 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatar_thumb", @"avatar_medium", @"avatar_large"]);

label_0x2a1f78: ;
    r25 = [(id)r1 objectForKeyedSubscript:v8[0]];
    r26 = hook_or_fn_0x2a1934(r25, v8[0]);
    r27 = [(id)r26 objectForKeyedSubscript:@"url_list"];
    r28 = hook_or_fn_0x2a1970(r27, @"url_list");
    r29 = [(id)r28 countByEnumeratingWithState:&local_0x90 objects:&local_0x180 count:16];
    if (!r29) goto label_0x2a2128;

label_0x2a1ff4: ;
    if ((*v8) == (*v8)) goto label_0x2a2004;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x2a2004: ;
    r31 = [NSString class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r31);
    if (!(r32 & 1)) goto label_0x2a20d0;
    r33 = [v8[0] length];
    if (r33 hi 0x1000) goto label_0x2a20d0;
    r34 = [(id)r22 count];
    if (r34 hi 11) goto label_0x2a20d0;
    r35 = [NSURL URLWithString:v8[0]];
    r36 = [(id)r35 scheme];
    r37 = [(id)r36 lowercaseString];
    r38 = [(id)r37 isEqual:@"https"];
    if (!r38) goto label_0x2a20c4;
    r39 = [(id)r35 host];
    r40 = [(id)r39 length];
    if (!r40) goto label_0x2a20b0;
    r41 = [(id)r35 user];
    if (!r41) goto label_0x2a20dc;
    goto label_0x2a20cc;
    if ((0 + 1) < r29) goto label_0x2a1ff8;
    goto label_0x2a2114;

label_0x2a20dc: ;
    r42 = [(id)r35 password];
    if (v8) goto label_0x2a20cc;
    r43 = [(id)r22 addObject:v8[0]];
    goto label_0x2a20cc;

label_0x2a2114: ;
    r44 = [(id)r28 countByEnumeratingWithState:&local_0x90 objects:&local_0x180 count:16];
    if (r44) goto label_0x2a1ff4;
    if ((r37 + 1) < v8) goto label_0x2a1f60;
    r45 = [@[@"avatar_thumb", @"avatar_medium", @"avatar_large"] countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (r45) goto label_0x2a1f5c;

label_0x2a2158: ;
    r46 = [(id)r22 array];
    r47 = [v8[0] objectForKeyedSubscript:@"fans_club"];
    r48 = hook_or_fn_0x2a1934(r47, @"fans_club");
    r49 = [(id)r48 objectForKeyedSubscript:@"data"];
    r50 = hook_or_fn_0x2a1934(r49, @"data");
    r51 = [(id)r50 objectForKeyedSubscript:@"club_name"];
    r52 = hook_or_fn_0x2a18cc(r51, @"club_name");
    r53 = [NSDictionary dictionaryWithObjects:&local_0x148 forKeys:&local_0x110 count:7];
    if (r17) goto label_0x2a224c;
    if (r12) goto label_0x2a226c;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2a2294;
    return r53;

label_0x2a2294: ;

label_0x2a1d18: ;
label_0x2a1d4c: ;
label_0x2a1d54: ;
label_0x2a1ff8: ;
label_0x2a20b0: ;
label_0x2a20c4: ;
label_0x2a20cc: ;
label_0x2a20d0: ;
label_0x2a2128: ;
label_0x2a224c: ;
label_0x2a226c: ;
    return (DYVal)DYVal();
}

// [0x2a2298..0x2a35d4] // Refs: NSMutableArray, NSMutableSet, NSNumber, NSRegularExpression
DYVal hook_or_fn_0x2a2298(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191;
    DYVal local_0x110, local_0x150, local_0x190;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    double d0 = 0.0;
    r1 = hook_or_fn_0x2a1934(arg0, v30, arg2, arg3);
    r2 = [(id)r1 objectForKeyedSubscript:@"dy778_rank_type"];
    r3 = hook_or_fn_0x2a19ac(r2, v30, @"dy778_rank_type", arg3);
    r4 = [(id)r1 objectForKeyedSubscript:@"dy778_source"];
    r5 = hook_or_fn_0x2a18cc(r4, v30, @"dy778_source", arg3);
    r6 = [(id)r3 length];
    if (!r6) goto label_0x2a233c;
    r7 = [(id)r3 isEqual:@"3"];
    if (!r7) goto label_0x2a35a0;
    r8 = [(id)r5 length];
    if (!r8) goto label_0x2a2354;
    r9 = [@[@"popularity", @"popularity_rank", @"hour_detail", @"hot"] containsObject:r5];
    if (!r9) goto label_0x2a35a0;

label_0x2a2354: ;
    r10 = [NSMutableArray new];
    r11 = [NSMutableSet new];
    r12 = hook_or_fn_0x2a1934(arg0);
    r13 = [(id)r12 objectForKeyedSubscript:@"data"];
    r14 = hook_or_fn_0x2a1934(r13, @"data");
    r15 = [(id)r14 objectForKeyedSubscript:@"ranks"];
    r16 = hook_or_fn_0x2a1970(r15, @"ranks");
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x110 objects:&local_0x190 count:16];
    if (!r17) goto label_0x2a3584;

label_0x2a2418: ;

label_0x2a2420: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a2430;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x2a2430: ;
    r19 = hook_or_fn_0x2a1934(v8[0]);
    r20 = [(id)r19 objectForKeyedSubscript:@"user"];
    if (r20) goto label_0x2a2474;
    r21 = [(id)r19 objectForKeyedSubscript:@"simple_user"];

label_0x2a2474: ;
    r22 = hook_or_fn_0x2a1c74();
    r23 = [(id)r22 mutableCopy];
    if (r20) goto label_0x2a2498;
    r24 = [(id)r23 objectForKeyedSubscript:@"uid"];
    r25 = [(id)r24 length];
    r26 = [(id)r23 objectForKeyedSubscript:((r25 == 0) ? @"sec" : @"uid")];
    r27 = [(id)r26 length];
    if (!r27) goto label_0x2a24ec;
    r28 = [(id)r11 containsObject:r26];
    if (!(r28 & 1)) goto label_0x2a2508;

label_0x2a24f8: ;
    if ((0 + 1) < r17) goto label_0x2a2420;
    goto label_0x2a3570;

label_0x2a2508: ;
    r29 = [(0 + 1) setObject:r26 forKeyedSubscript:@"key"];
    r30 = [(id)r19 objectForKeyedSubscript:@"rank"];
    if (r30) goto label_0x2a2564;
    r31 = [(id)r19 objectForKeyedSubscript:@"index"];

label_0x2a2564: ;
    r32 = hook_or_fn_0x2a19ac();
    r33 = [(0 + 1) setObject:r32 forKeyedSubscript:@"rank"];
    if (r30) goto label_0x2a2590;
    r34 = [(id)r19 objectForKeyedSubscript:@"score_str"];
    if (r34) goto label_0x2a25dc;
    r35 = [(id)r19 objectForKeyedSubscript:@"gap_description"];

label_0x2a25dc: ;
    r36 = hook_or_fn_0x2a18cc();
    r37 = [(0 + 1) setObject:r36 forKeyedSubscript:@"popularity"];
    if (r34) goto label_0x2a260c;
    r38 = [(id)r19 mutableCopy];
    r39 = [(id)r5 length];
    if (!r39) goto label_0x2a2638;
    goto label_0x2a2690;
    r40 = [(id)r19 objectForKeyedSubscript:0];
    r41 = hook_or_fn_0x2a18cc(r40, 0, @"popularity");
    r42 = [(id)r41 length];
    if (!r42) goto label_0x2a2684;
    r43 = [(id)r19 objectForKeyedSubscript:0];
    goto label_0x2a2690;

label_0x2a2684: ;

label_0x2a2690: ;
    r44 = [(id)r38 setObject:v2 forKeyedSubscript:@"dy778_source"];
    if (!0) goto label_0x2a26ac;

label_0x2a26ac: ;
    if (r39) goto label_0x2a26b8;
    r45 = [(id)r38 objectForKeyedSubscript:@"dy778_source"];
    r46 = hook_or_fn_0x2a18cc(r45, @"dy778_source");
    r47 = [(id)r46 length];
    if (r47) goto label_0x2a272c;
    r48 = [(id)r38 objectForKeyedSubscript:@"source"];
    r49 = hook_or_fn_0x2a18cc(r48, @"source");
    r50 = [(id)r49 length];
    if (!r50) goto label_0x2a2744;
    r51 = [@[@"popularity", @"popularity_rank", @"hour_detail", @"hot"] containsObject:r49];
    if (!r51) goto label_0x2a27e0;

label_0x2a2744: ;
    r52 = [(id)r38 objectForKeyedSubscript:@"is_hidden"];
    r53 = hook_or_fn_0x2a18cc(r52, @"is_hidden");
    r54 = [(id)r53 boolValue];
    if (!(r54 & 1)) goto label_0x2a278c;
    goto label_0x2a2b54;

label_0x2a278c: ;
    r55 = [(id)r38 objectForKeyedSubscript:@"score_str"];
    r56 = hook_or_fn_0x2a18cc(r55, @"score_str");
    r57 = hook_or_fn_0x2b38d4(r56, @"score_str");
    if (!r57) goto label_0x2a27ec;
    goto label_0x2a282c;

label_0x2a27e0: ;
    goto label_0x2a2b54;

label_0x2a27ec: ;
    r58 = [(id)r38 objectForKeyedSubscript:@"gap_description"];
    r59 = hook_or_fn_0x2a18cc(r58, @"gap_description");
    r60 = hook_or_fn_0x2b38d4(r59, @"gap_description");

label_0x2a282c: ;
    r61 = [(id)r38 objectForKeyedSubscript:@"score_desc"];
    r62 = hook_or_fn_0x2a18cc(r61, @"score_desc");
    r63 = hook_or_fn_0x2b38d4(r62, @"score_desc");
    if (!r60) goto label_0x2a2920;
    r64 = [(id)r60 objectForKeyedSubscript:@"kind"];
    r65 = [(id)r64 isEqual:@"floor"];
    if (!r65) goto label_0x2a2934;
    if (!r63) goto label_0x2a2934;
    r66 = [(id)r63 objectForKeyedSubscript:@"kind"];
    r67 = [(id)r66 isEqual:@"floor"];
    if (!(r67 & 1)) goto label_0x2a28c4;
    goto label_0x2a2934;

label_0x2a28c4: ;
    r68 = [(id)r63 objectForKeyedSubscript:@"value"];
    r69 = hook_or_fn_0x2b3c84(r68, @"value");
    r70 = [(id)r60 objectForKeyedSubscript:@"value"];
    r71 = hook_or_fn_0x2b3c84(r70, @"value");
    if (r69 < r71) goto label_0x2a2938;

label_0x2a2920: ;

label_0x2a2938: ;
    r72 = [(id)r49 isEqual:@"hot"];
    r73 = [((r72 != 0) ? @[@"score"] : @[@"exactly_score", @"score"]) countByEnumeratingWithState:&local_0x150 objects:(v29 - 0xe0) count:16];
    if (!r73) goto label_0x2a2ac4;

label_0x2a2984: ;

label_0x2a2988: ;
    if ((*v8) == g_data_0x7fc440) goto label_0x2a2998;
    r74 = DY_SDK_CALL(objc_enumerationMutation, ((r72 != 0) ? @[@"score"] : @[@"exactly_score", @"score"]));

label_0x2a2998: ;
    r75 = [(id)r38 objectForKeyedSubscript:v8[0]];
    r76 = hook_or_fn_0x2a19ac(r75, v8[0]);
    r77 = [(id)r76 length];
    if (!r77) goto label_0x2a2aa4;
    r78 = hook_or_fn_0x2b3c84(r76, v8[0]);
    if ((r72 & 1)) goto label_0x2a2ad4;
    r79 = [v8[0] isEqual:@"score"];
    if (r79 < 0) goto label_0x2a2aa4;
    if (!((r63 == 0) ? r60 : r63)) goto label_0x2a2ad4;
    r80 = [((r63 == 0) ? r60 : r63) objectForKeyedSubscript:@"value"];
    r81 = hook_or_fn_0x2b3c84(r80, @"value");
    r82 = [((r63 == 0) ? r60 : r63) objectForKeyedSubscript:@"kind"];
    r83 = [(id)r82 isEqual:@"floor"];
    if (!r83) goto label_0x2a2a4c;
    if (r78 < r81) goto label_0x2a2aa4;
    r84 = [((r63 == 0) ? r60 : r63) objectForKeyedSubscript:@"kind"];
    r85 = [(id)r84 isEqual:@"rounded"];
    if (!(r85 & 1)) goto label_0x2a2ad0;
    r86 = [((r63 == 0) ? r60 : r63) objectForKeyedSubscript:@"step"];
    r87 = [(id)r86 unsignedIntegerValue];
    if (((r78 hi r81) ? (r78 - r81) : (r81 - r78)) ls (r87 << 1)) goto label_0x2a2ad4;
    if ((0 + 1) < r73) goto label_0x2a2988;
    r88 = [((r72 != 0) ? @[@"score"] : @[@"exactly_score", @"score"]) countByEnumeratingWithState:&local_0x150 objects:(v29 - 0xe0) count:16];
    if (r88) goto label_0x2a2984;
    goto label_0x2a2b2c;

label_0x2a2ad4: ;
    r89 = [NSNumber numberWithUnsignedLongLong:r38];
    r90 = [(id)r89 stringValue];
    r91 = hook_or_fn_0x2b3ca4(@"exact", r90, @"人气", @"");
    r92 = [(0 + 1) setObject:((r91 == 0) ? NSDictionary0__struct : r91) forKeyedSubscript:@"popularityReading"];
    r93 = [(id)r19 objectForKeyedSubscript:@"room"];
    r94 = hook_or_fn_0x2a1934(r93, r90, @"room", @"popularityReading");
    r95 = [(id)r19 objectForKeyedSubscript:@"stats"];
    r96 = hook_or_fn_0x2a1934(r95, r90, @"stats", @"popularityReading");
    r97 = [(id)r96 count];
    if (r97) goto label_0x2a2c14;
    r98 = [(id)r94 objectForKeyedSubscript:@"stats"];
    r99 = hook_or_fn_0x2a1934(r98, r90, @"stats", @"popularityReading");

label_0x2a2c14: ;
    r100 = [(id)r99 objectForKeyedSubscript:@"follow_count"];
    if (r100) goto label_0x2a2c5c;
    r101 = [(id)r99 objectForKeyedSubscript:@"followCount"];

label_0x2a2c5c: ;
    r102 = hook_or_fn_0x2a19ac();
    if (r100) goto label_0x2a2c78;
    r103 = [(id)r102 length];
    if (!r103) goto label_0x2a2c94;
    r104 = [(0 + 1) setObject:r102 forKeyedSubscript:@"newFollowers"];

label_0x2a2c94: ;
    r105 = [(id)r5 isEqual:@"hot"];
    if (!r105) goto label_0x2a2dbc;
    r106 = [(id)r19 objectForKeyedSubscript:@"user"];
    if (r106) goto label_0x2a2cd8;
    r107 = [(id)r19 objectForKeyedSubscript:@"simple_user"];

label_0x2a2cd8: ;
    r108 = hook_or_fn_0x2a1934();
    if (r106) goto label_0x2a2d00;
    r109 = [(id)r108 objectForKeyedSubscript:@"id"];
    r110 = hook_or_fn_0x2a1c1c(r109, @"id");
    r111 = [(id)r108 objectForKeyedSubscript:@"id_str"];
    r112 = hook_or_fn_0x2a1c1c(r111, @"id_str");
    if (!r110) goto label_0x2a2d64;
    if (!r112) goto label_0x2a2d64;
    r113 = [(id)r110 isEqual:r112];
    if (!r113) goto label_0x2a2f60;

label_0x2a2d64: ;
    r114 = [(id)r94 objectForKeyedSubscript:@"id_str"];
    r115 = hook_or_fn_0x2a1c1c(r114, @"id_str");
    if (!r115) goto label_0x2a2dc4;
    goto label_0x2a2dfc;

label_0x2a2dbc: ;
    goto label_0x2a3344;

label_0x2a2dc4: ;
    r116 = [(id)r26 objectForKeyedSubscript:@"id"];
    r117 = hook_or_fn_0x2a1c1c(r116, @"id");
    r118 = [(id)r26 objectForKeyedSubscript:@"id"];
    r119 = hook_or_fn_0x2a1c1c(r118, @"id");
    r120 = [(id)r26 objectForKeyedSubscript:@"id_str"];
    r121 = hook_or_fn_0x2a1c1c(r120, @"id_str");
    if (!r117) goto label_0x2a2f4c;
    if (!r119) goto label_0x2a2e7c;
    if (!r121) goto label_0x2a2e7c;
    r122 = [(id)r119 isEqual:r121];
    if (!r122) goto label_0x2a2f80;

label_0x2a2e7c: ;
    r123 = [(0 + 1) objectForKeyedSubscript:@"uid"];
    r124 = [(id)r123 length];
    if (!r124) goto label_0x2a2f70;
    r125 = [(id)r94 objectForKeyedSubscript:@"owner"];
    r126 = hook_or_fn_0x2a1c74(r125, @"owner");
    r127 = [(id)r126 objectForKeyedSubscript:@"uid"];
    r128 = [(id)r127 length];
    if (!r128) goto label_0x2a2f94;
    r129 = [(id)r126 objectForKeyedSubscript:@"uid"];
    r130 = [(0 + 1) objectForKeyedSubscript:@"uid"];
    r131 = [(id)r129 isEqual:r130];
    if (r131) goto label_0x2a2f98;
    goto label_0x2a32f8;

label_0x2a2f4c: ;
    goto label_0x2a2f88;

label_0x2a2f60: ;
    goto label_0x2a3320;

label_0x2a2f70: ;
    goto label_0x2a3300;

label_0x2a2f80: ;

label_0x2a2f88: ;
    goto label_0x2a3308;

label_0x2a2f98: ;
    r132 = [(0 + 1) setObject:r117 forKeyedSubscript:@"room"];
    r133 = [(id)r94 objectForKeyedSubscript:@"user_count"];
    r134 = hook_or_fn_0x2a19ac(r133, @"user_count", @"room");
    r135 = [(0 + 1) setObject:r134 forKeyedSubscript:@"online"];
    r136 = [(id)r94 objectForKeyedSubscript:@"stats"];
    r137 = hook_or_fn_0x2a1934(r136, @"stats", @"online");
    r138 = [(id)r137 objectForKeyedSubscript:@"total_user"];
    r139 = hook_or_fn_0x2a19ac(r138, @"total_user", @"online");
    r140 = [(0 + 1) setObject:r139 forKeyedSubscript:@"total"];
    r141 = [(id)r94 objectForKeyedSubscript:@"like_count"];
    r142 = hook_or_fn_0x2a19ac(r141, @"like_count", @"total");
    r143 = [(0 + 1) setObject:r142 forKeyedSubscript:@"likes"];
    r144 = [(0 + 1) objectForKeyedSubscript:@"uid"];
    r145 = [(0 + 1) setObject:r144 forKeyedSubscript:@"roomOwnerUID"];
    r146 = [(0 + 1) objectForKeyedSubscript:@"sec"];
    r147 = [(0 + 1) setObject:r146 forKeyedSubscript:@"roomOwnerSec"];
    r148 = [(id)r94 objectForKeyedSubscript:@"title"];
    r149 = hook_or_fn_0x2a18cc(r148, @"title", @"roomOwnerSec");
    r150 = [(0 + 1) setObject:r149 forKeyedSubscript:@"title"];
    r151 = [(0 + 1) setObject:@"hot" forKeyedSubscript:@"source"];
    r152 = [(id)r1 objectForKeyedSubscript:@"data"];
    r153 = hook_or_fn_0x2a1934(r152, @"data", @"source");
    r154 = [(id)r153 objectForKeyedSubscript:@"updated_at"];
    r155 = hook_or_fn_0x2a19ac(r154, @"updated_at", @"source");
    r156 = [(0 + 1) setObject:r155 forKeyedSubscript:@"updated_at"];
    r157 = [(id)r94 objectForKeyedSubscript:@"status"];
    if (!r157) goto label_0x2a3214;
    r158 = [(id)r94 objectForKeyedSubscript:@"status"];
    r159 = hook_or_fn_0x2a19ac(r158, @"status", @"updated_at");
    r160 = [(id)r159 isEqual:@"2"];
    r161 = [NSNumber numberWithBool:r160];
    goto label_0x2a321c;

label_0x2a321c: ;
    r162 = [(0 + 1) setObject:v2 forKeyedSubscript:@"live"];
    if (!r157) goto label_0x2a3244;

label_0x2a3244: ;
    r163 = hook_or_fn_0x2a35d4((0 + 1), r94);
    r164 = [(0 + 1) objectForKeyedSubscript:@"pkChecked"];
    if (!r164) goto label_0x2a32ec;
    r165 = [(0 + 1) objectForKeyedSubscript:@"updated_at"];
    r166 = [(id)r165 length];
    if (!r166) goto label_0x2a32ec;
    r167 = [(0 + 1) objectForKeyedSubscript:@"updated_at"];
    r168 = [(id)r167 doubleValue];
    r169 = [NSNumber numberWithDouble:d0];
    r170 = [(0 + 1) setObject:r169 forKeyedSubscript:@"pkChecked"];

label_0x2a3300: ;
    if (0) goto label_0x2a3530;
    r171 = [(id)r11 addObject:r26];
    r172 = [(id)r19 objectForKeyedSubscript:@"contributor_count"];
    r173 = hook_or_fn_0x2a19ac(r172, @"contributor_count");
    r174 = [(id)r173 length];
    if (!r174) goto label_0x2a3390;
    goto label_0x2a34f0;

label_0x2a3390: ;
    r175 = [(id)r19 objectForKeyedSubscript:@"contributor_text"];
    r176 = hook_or_fn_0x2a18cc(r175, @"contributor_text");
    r177 = [(id)r176 length];
    if (!r177) goto label_0x2a33d8;
    goto label_0x2a34e8;

label_0x2a33d8: ;
    r178 = [NSRegularExpression regularExpressionWithPattern:@"^(?:已有)?[0-9]+(?:[.][0-9]+)?[万亿]?[+＋]?人(?:助力|已助力)$" options:0 error:0];
    r179 = [(id)r176 objectForKeyedSubscript:@"tags"];
    r180 = hook_or_fn_0x2a1970(r179, @"tags", 0);
    r181 = [(id)r180 countByEnumeratingWithState:&local_0x150 objects:(v29 - 0xe0) count:16];
    if (!r181) goto label_0x2a34c4;

label_0x2a3448: ;

label_0x2a344c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a345c;
    r182 = DY_SDK_CALL(objc_enumerationMutation, r180);

label_0x2a345c: ;
    r183 = hook_or_fn_0x2a18cc(v8[0]);
    r184 = [(id)r183 length];
    if (!r184) goto label_0x2a3498;
    r185 = [(id)r183 length];
    r186 = [(id)r178 firstMatchInString:r183 options:0 range:0];
    if (r186) goto label_0x2a34bc;
    if ((0 + 1) < r181) goto label_0x2a344c;
    r187 = [(id)r180 countByEnumeratingWithState:&local_0x150 objects:(v29 - 0xe0) count:16];
    if (r187) goto label_0x2a3448;

label_0x2a34bc: ;
    goto label_0x2a34cc;

label_0x2a34c4: ;
    r188 = [(0 + 1) setObject:@"" forKeyedSubscript:@"help"];
    r189 = [(id)r10 addObject:(0 + 1)];
    r190 = [(id)r10 count];
    if (((r190 == 0x64) ? 2 : 0) == 3) goto label_0x2a3568;
    if (((r190 == 0x64) ? 2 : 0)) goto label_0x2a3584;
    goto label_0x2a24f8;
    goto label_0x2a24f8;

label_0x2a3570: ;
    r191 = [(id)r16 countByEnumeratingWithState:&local_0x110 objects:&local_0x190 count:16];
    if (r191) goto label_0x2a2418;
    goto label_0x2a35a8;
    if ((*stack_chk_guard) != NSArray0__struct) goto label_0x2a35d0;
    return NSArray0__struct;

label_0x2a35d0: ;

label_0x2a233c: ;
label_0x2a2498: ;
label_0x2a24ec: ;
label_0x2a2590: ;
label_0x2a260c: ;
label_0x2a2638: ;
label_0x2a26b8: ;
label_0x2a272c: ;
label_0x2a2934: ;
label_0x2a2a4c: ;
label_0x2a2aa4: ;
label_0x2a2ac4: ;
label_0x2a2ad0: ;
label_0x2a2b2c: ;
label_0x2a2b54: ;
label_0x2a2c78: ;
label_0x2a2d00: ;
label_0x2a2dfc: ;
label_0x2a2f94: ;
label_0x2a3214: ;
label_0x2a32ec: ;
label_0x2a32f8: ;
label_0x2a3308: ;
label_0x2a3320: ;
label_0x2a3344: ;
label_0x2a3498: ;
label_0x2a34cc: ;
label_0x2a34e8: ;
label_0x2a34f0: ;
label_0x2a3530: ;
label_0x2a3568: ;
label_0x2a3584: ;
label_0x2a35a0: ;
label_0x2a35a8: ;
    return (DYVal)DYVal();
}

// [0x2a35d4..0x2a388c] // Refs: NSDate, NSNumber
DYVal hook_or_fn_0x2a35d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v2, v27;
    double d0 = 0.0;
    r1 = [(id)arg1 objectForKeyedSubscript:@"link_mic"];
    r2 = hook_or_fn_0x2a1934(r1, arg1, @"link_mic", arg3);
    r3 = [(id)r2 objectForKeyedSubscript:@"battle_settings"];
    r4 = hook_or_fn_0x2a1934(r3, arg1, @"battle_settings", arg3);
    r5 = [(id)r4 objectForKeyedSubscript:@"finished"];
    r6 = hook_or_fn_0x2a18cc(r5, arg1, @"finished", arg3);
    r7 = [(id)r4 objectForKeyedSubscript:@"battle_id"];
    r8 = hook_or_fn_0x2a1c1c(r7, arg1, @"battle_id", arg3);
    if (!r8) goto label_0x2a3874;
    r9 = [@[@"0", @"1"] containsObject:r6];
    if (!r9) goto label_0x2a3878;
    r10 = [(id)r4 objectForKeyedSubscript:@"start_time_ms"];
    r11 = hook_or_fn_0x2a19ac(r10, arg1, @"start_time_ms", arg3);
    r12 = [(id)r11 UTF8String];
    r13 = DY_SDK_CALL(strtoull, r12, 0, 10, arg3);
    r14 = [(id)r4 objectForKeyedSubscript:@"duration"];
    r15 = hook_or_fn_0x2a19ac(r14, 0, @"duration", arg3);
    r16 = [(id)r15 UTF8String];
    r17 = DY_SDK_CALL(strtoull, r16, 0, 10, arg3);
    if (!r13) goto label_0x2a3788;
    if ((r17 - 1) hi 0x2a2) goto label_0x2a3788;
    r18 = [NSDate date];
    r19 = [(id)r18 timeIntervalSince1970];

label_0x2a3788: ;
    r20 = [(id)r6 isEqual:@"0"];
    if (!(v27 & 1)) goto label_0x2a37b4;
    goto label_0x2a3804;

label_0x2a37b4: ;
    r21 = [(id)arg0 objectForKeyedSubscript:@"live"];
    if (!r21) goto label_0x2a37fc;
    r22 = [(id)arg0 objectForKeyedSubscript:@"live"];
    r23 = [(id)r22 boolValue];
    goto label_0x2a3804;

label_0x2a37fc: ;

label_0x2a3804: ;
    r24 = [NSNumber numberWithInt:v2];
    r25 = [(id)arg0 setObject:r24 forKeyedSubscript:@"pkActive"];
    if (!0) goto label_0x2a3830;

label_0x2a3830: ;
    if ((v27 & 1)) goto label_0x2a3838;

label_0x2a3838: ;
    r26 = [NSDate date];
    r27 = [(id)r26 timeIntervalSince1970];
    r28 = [NSNumber numberWithDouble:d0];
    r29 = [(id)arg0 setObject:r28 forKeyedSubscript:@"pkChecked"];
    return arg0;

label_0x2a3874: ;
label_0x2a3878: ;
    return (DYVal)DYVal();
}

// [0x2a388c..0x2a3e50] // Refs: NSArray, NSDate, NSDictionary, NSNumber
DYVal hook_or_fn_0x2a388c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v2, v30;
    double d0 = 0.0;
    r1 = hook_or_fn_0x2a1934(arg0, v30, arg2, arg3);
    r2 = [(id)r1 objectForKeyedSubscript:@"data"];
    r3 = hook_or_fn_0x2a1934(r2, v30, @"data", arg3);
    r4 = [(id)r3 objectForKeyedSubscript:@"data"];
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, @"data", arg3);
    if (!(r6 & 1)) goto label_0x2a3950;
    r7 = [(id)r3 objectForKeyedSubscript:@"data"];
    r8 = [(id)r7 firstObject];
    r9 = hook_or_fn_0x2a1934(r8, r5, @"data", arg3);
    goto label_0x2a3998;

label_0x2a3950: ;
    r10 = [(id)r7 objectForKeyedSubscript:@"room"];
    r11 = [NSDictionary class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, @"room");
    if (!(r12 & 1)) goto label_0x2a39a0;
    r13 = [(id)r7 objectForKeyedSubscript:@"room"];
    r14 = [(id)r13 count];
    if (!r14) goto label_0x2a3db0;
    r15 = [(id)r13 objectForKeyedSubscript:@"status"];
    r16 = hook_or_fn_0x2a19ac(r15, r11, @"status");
    r17 = [(id)r16 isEqual:@"2"];
    r18 = [(id)r13 objectForKeyedSubscript:@"owner"];
    r19 = hook_or_fn_0x2a1c74(r18, r11, @"owner");
    r20 = [(id)r19 mutableCopy];
    r21 = [(id)r20 objectForKeyedSubscript:@"uid"];
    r22 = [(id)r20 setObject:r21 forKeyedSubscript:@"roomOwnerUID"];
    r23 = [(id)r20 objectForKeyedSubscript:@"sec"];
    r24 = [(id)r20 setObject:r23 forKeyedSubscript:@"roomOwnerSec"];
    r25 = [(id)r13 objectForKeyedSubscript:@"id_str"];
    r26 = hook_or_fn_0x2a1c1c(r25, r11, @"id_str", @"roomOwnerSec");
    if (r26) goto label_0x2a3acc;
    r27 = [(id)r13 objectForKeyedSubscript:@"id"];
    r28 = hook_or_fn_0x2a1c1c(r27, r11, @"id", @"roomOwnerSec");

label_0x2a3acc: ;
    r29 = [(id)r20 setObject:v2 forKeyedSubscript:@"room"];
    if (r26) goto label_0x2a3ae4;
    r30 = [NSNumber numberWithBool:r17];
    r31 = [(id)r20 setObject:r30 forKeyedSubscript:@"live"];
    r32 = [(id)r13 objectForKeyedSubscript:@"user_count"];
    r33 = hook_or_fn_0x2a19ac(r32, @"user_count", @"live");
    r34 = [(id)r13 objectForKeyedSubscript:@"stats"];
    r35 = hook_or_fn_0x2a1934(r34, @"stats", @"live");
    r36 = [(id)r33 length];
    if (r36) goto label_0x2a3bc4;
    r37 = [(id)r13 objectForKeyedSubscript:@"stats"];
    r38 = hook_or_fn_0x2a1934(r37, @"stats", @"live");
    r39 = [(id)r38 objectForKeyedSubscript:@"user_count"];
    r40 = hook_or_fn_0x2a19ac(r39, @"user_count", @"live");

label_0x2a3bc4: ;
    r41 = [(id)r20 setObject:r40 forKeyedSubscript:@"online"];
    if (r36) goto label_0x2a3be8;
    r42 = [(id)r13 objectForKeyedSubscript:@"stats"];
    r43 = hook_or_fn_0x2a1934(r42, @"stats", @"online");
    r44 = [(id)r43 objectForKeyedSubscript:@"total_user"];
    r45 = hook_or_fn_0x2a19ac(r44, @"total_user", @"online");
    r46 = [(id)r20 setObject:r45 forKeyedSubscript:@"total"];
    r47 = [(id)r35 objectForKeyedSubscript:@"follow_count"];
    r48 = hook_or_fn_0x2a19ac(r47, @"follow_count", @"total");
    r49 = [(id)r48 length];
    if (!r49) goto label_0x2a3c98;
    r50 = [(id)r20 setObject:r48 forKeyedSubscript:@"newFollowers"];

label_0x2a3c98: ;
    r51 = [(id)r13 objectForKeyedSubscript:@"like_count"];
    r52 = hook_or_fn_0x2a19ac(r51, @"like_count");
    r53 = [(id)r20 setObject:r52 forKeyedSubscript:@"likes"];
    r54 = [(id)r13 objectForKeyedSubscript:@"title"];
    r55 = hook_or_fn_0x2a18cc(r54, @"title", @"likes");
    r56 = [(id)r20 setObject:r55 forKeyedSubscript:@"title"];
    r57 = [(id)r13 objectForKeyedSubscript:@"create_time"];
    r58 = hook_or_fn_0x2a19ac(r57, @"create_time", @"title");
    r59 = [(id)r20 setObject:r58 forKeyedSubscript:@"started"];
    r60 = [NSDate date];
    r61 = [(id)r60 timeIntervalSince1970];
    r62 = [NSNumber numberWithDouble:d0];
    r63 = [(id)r20 setObject:r62 forKeyedSubscript:@"checked"];
    r64 = hook_or_fn_0x2a35d4(r20, r13, r62, @"checked");
    goto label_0x2a3e2c;

label_0x2a3db0: ;
    r65 = [NSDate date];
    r66 = [(id)r65 timeIntervalSince1970];
    r67 = [NSNumber numberWithDouble:d0];
    r68 = [r48[0xc18] dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2a3e4c;
    return r68;

label_0x2a3e4c: ;

label_0x2a3998: ;
label_0x2a39a0: ;
label_0x2a3ae4: ;
label_0x2a3be8: ;
label_0x2a3e2c: ;
    return (DYVal)DYVal();
}

// [0x2a3e50..0x2a42bc] // Refs: NSArray, NSDictionary, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x2a3e50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x30, local_0x70, local_0xb8, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x2a1934(arg0, v30, arg2, arg3);
    r2 = [(id)r1 objectForKeyedSubscript:@"data"];
    r3 = hook_or_fn_0x2a1934(r2, v30, @"data", arg3);
    r4 = [(id)r3 objectForKeyedSubscript:@"ranks"];
    r5 = hook_or_fn_0x2a1970(r4, v30, @"ranks", arg3);
    r6 = [(id)r3 objectForKeyedSubscript:@"rank_type"];
    if (r6) goto label_0x2a3f10;
    r7 = [(id)r1 objectForKeyedSubscript:@"dy778_rank_type"];

label_0x2a3f10: ;
    r8 = hook_or_fn_0x2a19ac(r7);
    r9 = [@[@"18", @"22", @"30", @"34"] containsObject:((r8 == 0) ? @"" : r8)];
    if (!(r9 & 1)) goto label_0x2a3f44;
    goto label_0x2a3f88;

label_0x2a3f44: ;
    r10 = [(id)r1 objectForKeyedSubscript:@"dy778_source"];
    r11 = hook_or_fn_0x2a18cc(r10, @"dy778_source");
    r12 = [(id)r11 isEqual:@"audience_rank"];
    if (r6) goto label_0x2a3f94;
    if (!r12) goto label_0x2a40f0;
    r13 = [(id)r5 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r13) goto label_0x2a410c;

label_0x2a3fd8: ;
    if ((*v8) == (*r12)) goto label_0x2a3fe8;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x2a3fe8: ;
    r15 = [NSDictionary class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r15);
    if (!(r16 & 1)) goto label_0x2a40d4;
    r17 = hook_or_fn_0x2a42bc(v8[0], r15);
    if ((r17 & 1)) goto label_0x2a40d4;
    r18 = [v8[0] objectForKeyedSubscript:@"user"];
    if (r18) goto label_0x2a4034;
    r19 = [v8[0] objectForKeyedSubscript:@"simple_user"];

label_0x2a4034: ;
    r20 = hook_or_fn_0x2a1934();
    r21 = hook_or_fn_0x2a42bc(r20);
    if (r18) goto label_0x2a4054;
    if ((r21 & 1)) goto label_0x2a40d4;
    r22 = [v8[0] objectForKeyedSubscript:@"score"];
    r23 = hook_or_fn_0x2a19ac(r22, @"score");
    r24 = [v8[0] objectForKeyedSubscript:@"rank"];
    r25 = hook_or_fn_0x2a1c1c(r24, @"rank");
    r26 = [(id)r23 length];
    if (!r26) goto label_0x2a40cc;
    if (!r25) goto label_0x2a40fc;
    r27 = [(id)r23 isEqual:r25];
    if (!(r27 & 1)) goto label_0x2a40fc;
    if ((0 + 1) < r13) goto label_0x2a3fdc;
    r28 = [(id)r5 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r28) goto label_0x2a3fd8;
    goto label_0x2a4110;

label_0x2a40f0: ;
    goto label_0x2a4128;
    goto label_0x2a4114;

label_0x2a410c: ;

label_0x2a4110: ;

label_0x2a4114: ;
    r29 = [NSMutableDictionary new];
    r30 = [(id)r5 countByEnumeratingWithState:&local_0x30 objects:&local_0xc0 count:16];
    if (!r30) goto label_0x2a428c;

label_0x2a4154: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a4164;
    r31 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x2a4164: ;
    r32 = [NSDictionary class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r32);
    if (!(r33 & 1)) goto label_0x2a4274;
    r34 = [v8[0] mutableCopy];
    r35 = [(id)r34 removeObjectForKey:@"source"];
    r36 = [(id)r34 removeObjectForKey:@"sourceLabel"];
    if (!((0 ls 1) ? 0 : 1)) goto label_0x2a41ac;
    r37 = [(id)r34 removeObjectForKey:@"score"];
    r38 = [NSNumber numberWithBool:r12];
    r39 = [(id)r34 setObject:r38 forKeyedSubscript:@"dy778_audience_placeholder"];
    r40 = [(id)r34 setObject:kCFBooleanFalse forKeyedSubscript:@"dy778_authenticated"];
    r41 = [NSArray arrayWithObjects:&local_0xb8 count:1];
    r42 = hook_or_fn_0x2a4410(r41, r32, &local_0xb8, 1);
    r43 = [(id)r42 objectForKeyedSubscript:@"uid"];
    if (!r43) goto label_0x2a4264;
    r44 = [(id)r29 objectForKeyedSubscript:r43];
    r45 = [(id)r29 setObject:((r44 == 0) ? r42 : @{@"hidden": 0x0001f0}) forKeyedSubscript:r43];
    if ((0 + 1) < r30) goto label_0x2a4158;
    r46 = [(id)r5 countByEnumeratingWithState:&local_0x30 objects:&local_0xc0 count:16];
    if (r46) goto label_0x2a4154;
    if ((*stack_chk_guard) != @{@"hidden": 0x0001f0}) goto label_0x2a42b8;
    return r29;

label_0x2a42b8: ;

label_0x2a3f88: ;
label_0x2a3f94: ;
label_0x2a3fdc: ;
label_0x2a4054: ;
label_0x2a40cc: ;
label_0x2a40d4: ;
label_0x2a40fc: ;
label_0x2a4128: ;
label_0x2a4158: ;
label_0x2a41ac: ;
label_0x2a4264: ;
label_0x2a4274: ;
label_0x2a428c: ;
    return (DYVal)DYVal();
}

// [0x2a42bc..0x2a4374]
DYVal hook_or_fn_0x2a42bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [@[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"score_hidden", @"hide_score", @"is_anonymous"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x2a434c;

label_0x2a42f4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2a4304;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"score_hidden", @"hide_score", @"is_anonymous"]);
    r3 = [(id)arg0 objectForKeyedSubscript:(*v8)[0]];
    r4 = hook_or_fn_0x2a18cc(r3, (*v8)[0]);
    r5 = [(id)r4 boolValue];
    if ((r5 & 1)) goto label_0x2a4354;
    if ((0 + 1) < r1) goto label_0x2a42f8;
    r6 = [@[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"score_hidden", @"hide_score", @"is_anonymous"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x2a42f4;

label_0x2a434c: ;
    goto label_0x2a4358;

label_0x2a4354: ;
    if ((*stack_chk_guard) != v8) goto label_0x2a4370;
    return 1;

label_0x2a4370: ;

label_0x2a42f8: ;
label_0x2a4304: ;
label_0x2a4358: ;
    return (DYVal)DYVal();
}

// [0x2a4374..0x2a4410]
DYVal hook_or_fn_0x2a4374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [(id)arg0 setObject:kCFBooleanTrue forKeyedSubscript:@"hidden"];
    r2 = [(id)arg0 setObject:@"隐身用户" forKeyedSubscript:@"name"];
    r3 = [(id)arg0 setObject:NSArray0__struct forKeyedSubscript:@"avatarURLs"];
    r4 = [(id)arg0 setObject:@"" forKeyedSubscript:@"sec"];
    r5 = [(id)arg0 setObject:@"" forKeyedSubscript:@"handle"];
    r6 = [(id)arg0 setObject:@"" forKeyedSubscript:@"club"];
    r7 = [(id)arg0 setObject:@"未公开" forKeyedSubscript:@"contribution"];
    return arg0;
}

// [0x2a4410..0x2a4b8c] // Refs: NSDictionary, NSMutableSet, NSNumber
DYVal hook_or_fn_0x2a4410(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73;
    DYVal local_0x120, local_0x160, local_0x188, local_0x1b0, local_0x230, local_0x2b0, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v29, v8;
    r1 = [NSMutableSet new];
    r2 = [NSMutableSet new];
    r3 = [(id)arg0 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2b0 count:16];
    if (!r3) goto label_0x2a4a38;

label_0x2a449c: ;

label_0x2a44a0: ;
    if ((*v8) == g_data_0x7a3000) goto label_0x2a44b0;
    r4 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x2a44b0: ;
    r5 = hook_or_fn_0x2a1934(v8[0]);
    r6 = [(id)r5 objectForKeyedSubscript:@"user"];
    if (r6) goto label_0x2a44fc;
    r7 = [(id)r5 objectForKeyedSubscript:@"simple_user"];

label_0x2a44fc: ;
    r8 = hook_or_fn_0x2a1934();
    if (r6) goto label_0x2a4514;
    r9 = hook_or_fn_0x2a42bc(r5);
    if (!(r9 & 1)) goto label_0x2a4534;
    goto label_0x2a4540;

label_0x2a4534: ;
    r10 = hook_or_fn_0x2a42bc(r8);
    r11 = [@[@"user_id_str", @"userIdStr", @"userID", @"user_id", @"userId", @"uid", @"data-uid", @"data-user-id"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x230 count:16];
    if (!r11) goto label_0x2a45bc;

label_0x2a4558: ;

label_0x2a455c: ;
    if ((*v8) == (*v8)) goto label_0x2a456c;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"user_id_str", @"userIdStr", @"userID", @"user_id", @"userId", @"uid", @"data-uid", @"data-user-id"]);

label_0x2a456c: ;
    r13 = [(id)r5 objectForKeyedSubscript:v8[0]];
    r14 = hook_or_fn_0x2a1c1c(r13, v8[0]);
    if (!r14) goto label_0x2a45a0;
    r15 = [(id)r1 addObject:r14];
    if ((0 + 1) < r11) goto label_0x2a455c;
    r16 = [@[@"user_id_str", @"userIdStr", @"userID", @"user_id", @"userId", @"uid", @"data-uid", @"data-user-id"] countByEnumeratingWithState:&local_0xa0 objects:&local_0x230 count:16];
    if (r16) goto label_0x2a4558;
    r17 = [@[@"id_str", @"id", @"uid"] countByEnumeratingWithState:&local_0x60 objects:&local_0x1b0 count:16];
    if (!r17) goto label_0x2a4634;

label_0x2a45d4: ;
    if ((*v8) == (*v8)) goto label_0x2a45e4;
    r18 = DY_SDK_CALL(objc_enumerationMutation, @[@"id_str", @"id", @"uid"]);

label_0x2a45e4: ;
    r19 = [(id)r8 objectForKeyedSubscript:v8[0]];
    r20 = hook_or_fn_0x2a1c1c(r19, v8[0]);
    if (!r20) goto label_0x2a4618;
    r21 = [(id)r1 addObject:r20];
    if ((0 + 1) < r17) goto label_0x2a45d8;
    r22 = [@[@"id_str", @"id", @"uid"] countByEnumeratingWithState:&local_0x60 objects:&local_0x1b0 count:16];
    if (r22) goto label_0x2a45d4;
    r23 = [(id)r5 objectForKeyedSubscript:@"source"];
    r24 = [(id)r23 isEqual:@"pk_contribution"];
    r25 = [(id)r5 objectForKeyedSubscript:@"dy778_audience_placeholder"];
    r26 = hook_or_fn_0x2a18cc(r25, @"dy778_audience_placeholder", &local_0x1b0);
    r27 = [(id)r26 boolValue];
    r28 = [(id)r5 objectForKeyedSubscript:@"score_description"];
    if (r28) goto label_0x2a46dc;
    r29 = [(id)r5 objectForKeyedSubscript:@"score_desc"];

label_0x2a46dc: ;
    r30 = hook_or_fn_0x2a19ac(r29);
    if (r28) goto label_0x2a46f8;
    r31 = [@[@"exactly_score", @"exactlyScore", @"score_str", @"scoreStr", @"contribution_score", @"contributionScore"] countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xe0) count:16];
    if (!r31) goto label_0x2a47d8;

label_0x2a471c: ;

label_0x2a4720: ;
    if ((*v8) == (*v8)) goto label_0x2a4738;
    r32 = DY_SDK_CALL(objc_enumerationMutation, @[@"exactly_score", @"exactlyScore", @"score_str", @"scoreStr", @"contribution_score", @"contributionScore"]);

label_0x2a4738: ;
    r33 = [(id)r5 objectForKeyedSubscript:v8[0]];
    if (!(r24 & 1)) goto label_0x2a4770;
    r34 = hook_or_fn_0x2a1ab4(r33, v8[0]);
    goto label_0x2a4780;

label_0x2a4770: ;
    r35 = hook_or_fn_0x2a19ac(r33);
    r36 = [(id)r35 length];
    if (!r36) goto label_0x2a47b4;
    if (!r27) goto label_0x2a480c;
    r37 = [(id)r35 UTF8String];
    r38 = DY_SDK_CALL(strtoull, r37, 0, 10);
    if (r38 hi 1) goto label_0x2a480c;
    r39 = [(id)r35 isEqual:r30];
    if ((r39 & 1)) goto label_0x2a480c;
    if ((0 + 1) < r31) goto label_0x2a4720;
    r40 = [@[@"exactly_score", @"exactlyScore", @"score_str", @"scoreStr", @"contribution_score", @"contributionScore"] countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xe0) count:16];
    if (r40) goto label_0x2a471c;

label_0x2a47d8: ;
    r41 = [(id)r5 objectForKeyedSubscript:@"score"];
    if (!(r24 & 1)) goto label_0x2a4814;
    r42 = hook_or_fn_0x2a1ab4(r41, @"score");
    goto label_0x2a4824;
    goto label_0x2a4944;

label_0x2a4814: ;
    r43 = hook_or_fn_0x2a19ac(r41);

label_0x2a4824: ;
    if (!r27) goto label_0x2a4860;
    r44 = [(id)v0 length];
    if (!r44) goto label_0x2a4860;
    r45 = [(id)v0 UTF8String];
    r46 = DY_SDK_CALL(strtoull, r45, 0, 10);
    if (r46 hi 1) goto label_0x2a4860;
    r47 = [(id)v0 isEqual:r30];
    if (!r47) goto label_0x2a493c;
    r48 = [(id)r5 objectForKeyedSubscript:@"source"];
    r49 = hook_or_fn_0x2a18cc(r48, 0, @"source");
    r50 = [@[@"pk_contribution", @"room_contribution"] containsObject:r49];
    r51 = [(id)v0 length];
    if (!r51) goto label_0x2a4930;
    if ((r50 & 1)) goto label_0x2a4924;
    r52 = [(id)v0 UTF8String];
    r53 = DY_SDK_CALL(strtoull, r52, 0, 10);
    if (r53 hi 1) goto label_0x2a4924;
    r54 = [(id)r5 objectForKeyedSubscript:@"score_description"];
    if (r54) goto label_0x2a48f4;
    r55 = [(id)r5 objectForKeyedSubscript:@"score_desc"];

label_0x2a48f4: ;
    r56 = hook_or_fn_0x2a19ac(r55);
    r57 = [(id)v0 isEqual:r56];
    if (r54) goto label_0x2a4918;
    if (!r57) goto label_0x2a493c;
    goto label_0x2a4940;

label_0x2a4930: ;
    goto label_0x2a4940;

label_0x2a493c: ;
    if (!0) goto label_0x2a49ec;
    r58 = [(id)r2 addObject:0];
    r59 = [(id)r5 objectForKeyedSubscript:@"source"];
    r60 = hook_or_fn_0x2a18cc(r59, @"source");
    r61 = [(id)r60 length];
    if (!r61) goto label_0x2a49ec;
    r62 = [(id)r5 objectForKeyedSubscript:@"source"];
    r63 = hook_or_fn_0x2a18cc(r62, @"source");
    r64 = [(id)r5 objectForKeyedSubscript:@"sourceLabel"];
    r65 = hook_or_fn_0x2a18cc(r64, @"sourceLabel");

label_0x2a49ec: ;
    if ((0 + 1) < r3) goto label_0x2a44a0;
    r66 = [(id)arg0 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2b0 count:16];
    if (r66) goto label_0x2a449c;
    goto label_0x2a4a4c;

label_0x2a4a38: ;
    r67 = [(id)r1 count];
    if (r67 != 1) goto label_0x2a4aac;
    r68 = [(id)r1 anyObject];
    if (!(0 & 1)) goto label_0x2a4ab4;
    goto label_0x2a4ac0;

label_0x2a4aac: ;
    goto label_0x2a4b5c;
    r69 = [(id)r2 count];

label_0x2a4ac0: ;
    r70 = [NSNumber numberWithInt:v2];
    if ((0 & 1)) goto label_0x2a4b18;
    r71 = [(id)r2 count];
    if (r71 != 1) goto label_0x2a4b18;
    r72 = [(id)r2 anyObject];
    goto label_0x2a4b20;

label_0x2a4b18: ;

label_0x2a4b20: ;
    r73 = [NSDictionary dictionaryWithObjects:&local_0x188 forKeys:&local_0x160 count:5];
    if (!0) goto label_0x2a4b54;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2a4b88;
    return r73;

label_0x2a4b88: ;

label_0x2a4514: ;
label_0x2a4540: ;
label_0x2a45a0: ;
label_0x2a45bc: ;
label_0x2a45d8: ;
label_0x2a4618: ;
label_0x2a4634: ;
label_0x2a46f8: ;
label_0x2a4780: ;
label_0x2a47b4: ;
label_0x2a480c: ;
label_0x2a4860: ;
label_0x2a4918: ;
label_0x2a4924: ;
label_0x2a4940: ;
label_0x2a4944: ;
label_0x2a4a4c: ;
label_0x2a4ab4: ;
label_0x2a4b54: ;
label_0x2a4b5c: ;
    return (DYVal)DYVal();
}

// [0x2a4b8c..0x2a4d9c] // Refs: NSArray
DYVal hook_or_fn_0x2a4b8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 objectForKeyedSubscript:@"data"];
    r2 = hook_or_fn_0x2a1934(r1, arg1, @"data", arg3);
    r3 = [(id)arg0 objectForKeyedSubscript:@"status_code"];
    r4 = hook_or_fn_0x2a19ac(r3, arg1, @"status_code", arg3);
    r5 = [(id)r4 isEqual:@"0"];
    if (!r5) goto label_0x2a4d60;
    r6 = [(id)r2 objectForKeyedSubscript:@"ranks"];
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, @"ranks", arg3);
    if (!(r8 & 1)) goto label_0x2a4d5c;
    r9 = [(id)arg1 length];
    if (!r9) goto label_0x2a4d68;
    r10 = [@[@"room_id", @"room_id_str"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r10) goto label_0x2a4ce4;

label_0x2a4c54: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a4c6c;
    r11 = DY_SDK_CALL(objc_enumerationMutation, @[@"room_id", @"room_id_str"]);

label_0x2a4c6c: ;
    r12 = [(id)r2 objectForKeyedSubscript:v8[0]];
    if (!r12) goto label_0x2a4cc4;
    r13 = [(id)r2 objectForKeyedSubscript:v8[0]];
    r14 = hook_or_fn_0x2a1c1c(r13, v8[0]);
    r15 = [(id)r14 isEqual:arg1];
    if (!r15) goto label_0x2a4d68;
    if ((0 + 1) < r10) goto label_0x2a4c58;
    r16 = [@[@"room_id", @"room_id_str"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r16) goto label_0x2a4c54;

label_0x2a4ce4: ;
    r17 = [(id)r2 objectForKeyedSubscript:@"rank_type"];
    if (r17) goto label_0x2a4d20;
    r18 = [(id)arg0 objectForKeyedSubscript:@"dy778_rank_type"];

label_0x2a4d20: ;
    r19 = hook_or_fn_0x2a19ac(r18);
    if (r17) goto label_0x2a4d3c;
    r20 = [(id)r19 length];
    if (!r20) goto label_0x2a4d8c;
    r21 = [@[@"3", @"18", @"22", @"30", @"34"] containsObject:r19];
    goto label_0x2a4d90;

label_0x2a4d68: ;
    if ((*stack_chk_guard) != v8) goto label_0x2a4d98;
    return 0;

label_0x2a4d8c: ;
    goto label_0x2a4d6c;

label_0x2a4d98: ;

label_0x2a4c58: ;
label_0x2a4cc4: ;
label_0x2a4d3c: ;
label_0x2a4d5c: ;
label_0x2a4d60: ;
label_0x2a4d6c: ;
label_0x2a4d90: ;
    return (DYVal)DYVal();
}

// [0x2a4d9c..0x2a4fa8] // Refs: NSData, NSMutableArray, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x2a4d9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x10, local_0x18, local_0x8;
    DYVal v2, v26;
    r1 = [NSData class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2a4dcc;
    r3 = [(id)arg0 length];
    if (r3 ls 0x400000) goto label_0x2a4dd4;

label_0x2a4dcc: ;
    goto label_0x2a4f8c;
    r4 = [(id)arg0 bytes];
    r5 = [NSMutableDictionary new];
    r6 = [(id)arg0 length];
    if (0 >= r6) goto label_0x2a4f9c;
    if (!0x4e20) goto label_0x2a4f84;
    r7 = [(id)arg0 length];
    r8 = hook_or_fn_0x2a4fa8(r4, r7, &local_0x18, &local_0x10);
    if (!r8) goto label_0x2a4f84;
    if ((v26 + @selector(iconOnlyMode)) < 0x-fffffff8) goto label_0x2a4f84;
    if ((v26 + @selector(iconOnlyMode)) hi 5) goto label_0x2a4f84;
    return ((0x2a4e60 + (0x5c22d7[(v26 + @selector(iconOnlyMode))] << 2)))(r8, r7, &local_0x18, &local_0x10);
    r9 = [(id)arg0 length];
    if ((((v26 + @selector(iconOnlyMode)) == 1) ? 8 : 4) hi (r9 - 0)) goto label_0x2a4f84;
    goto label_0x2a4f7c;
    r10 = [(id)arg0 length];
    r11 = hook_or_fn_0x2a4fa8(r4, r10, &local_0x18, &local_0x8);
    if (!r11) goto label_0x2a4f84;
    r12 = [NSNumber numberWithUnsignedLongLong:&local_0x18];
    goto label_0x2a4f18;
    r13 = [(id)arg0 length];
    r14 = hook_or_fn_0x2a4fa8(r4, r13, &local_0x18, &local_0x8);
    if (!r14) goto label_0x2a4f84;
    r15 = [(id)arg0 length];
    if (@selector(iconOnlyMode) hi (r15 - (0 + (((v26 + @selector(iconOnlyMode)) == 1) ? 8 : 4)))) goto label_0x2a4f84;
    r16 = [(id)arg0 subdataWithRange:(0 + (((v26 + @selector(iconOnlyMode)) == 1) ? 8 : 4))];

label_0x2a4f18: ;
    r17 = [NSNumber numberWithUnsignedLongLong:v2];
    r18 = [(id)r5 objectForKeyedSubscript:r17];
    if (r18) goto label_0x2a4f54;
    r19 = [NSMutableArray new];
    r20 = [(id)r5 setObject:r19 forKeyedSubscript:r17];
    r21 = [(id)r5 objectForKeyedSubscript:r17];
    r22 = [(id)r21 addObject:r16];

label_0x2a4f7c: ;
    goto label_0x2a4e00;

label_0x2a4f84: ;
    return 0;
    goto label_0x2a4f88;

label_0x2a4dd4: ;
label_0x2a4e00: ;
label_0x2a4f54: ;
label_0x2a4f88: ;
label_0x2a4f8c: ;
label_0x2a4f9c: ;
    return (DYVal)DYVal();
}

// [0x2a4fa8..0x2a4ffc]
DYVal hook_or_fn_0x2a4fa8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v1, v2, v3, v8, v9;

label_0x2a4fb0: ;
    if (v9 hi 0x45) goto label_0x2a4ff8;
    if ((*v2) >= v1) goto label_0x2a4ff8;
    *v2 = ((*v2) + 1);
    if (v9 hi 63) goto label_0x2a4ff8;
    if (((v0[(*v2)] >> 7) & 1)) goto label_0x2a4fb0;
    *v3 = v8;
    return 1;
    return 0;

label_0x2a4ff8: ;
    return (DYVal)DYVal();
}

// [0x2a4ffc..0x2a5074] // Refs: NSData, NSNumber
DYVal hook_or_fn_0x2a4ffc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal cond;
    r1 = [NSNumber numberWithUnsignedInteger:arg1];
    r2 = [(id)arg0 objectForKeyedSubscript:r1];
    r3 = [(id)r2 firstObject];
    r4 = [NSData class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, r1, arg3);
    return ((cond != 0) ? r3 : 0);
}

// [0x2a5074..0x2a50d0] // Refs: NSString
DYVal hook_or_fn_0x2a5074(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2a4ffc(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2a50c0;
    r2 = [[NSString alloc] initWithData:r1 encoding:4];
    return ((r2 == 0) ? @"" : r2);

label_0x2a50c0: ;
    return (DYVal)DYVal();
}

// [0x2a50d0..0x2a517c] // Refs: NSData, NSNumber
DYVal hook_or_fn_0x2a50d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSNumber numberWithUnsignedInteger:arg1];
    r2 = [(id)arg0 objectForKeyedSubscript:r1];
    r3 = [(id)r2 firstObject];
    r4 = [NSData class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, r1, arg3);
    if (!(r5 & 1)) goto label_0x2a514c;
    r6 = hook_or_fn_0x2a5074(arg0, arg1, r1, arg3);

label_0x2a514c: ;
    r7 = hook_or_fn_0x2a19ac(r6);
    if (!(r5 & 1)) goto label_0x2a5168;
    return r7;

label_0x2a5168: ;
    return (DYVal)DYVal();
}

// [0x2a517c..0x2a5274] // Refs: NSData, NSNumber
DYVal hook_or_fn_0x2a517c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [NSNumber numberWithUnsignedInteger:arg1];
    r2 = [(id)arg0 objectForKeyedSubscript:r1];
    r3 = [(id)r2 firstObject];
    r4 = [NSData class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, r1, arg3);
    if (!(r5 & 1)) goto label_0x2a5208;
    r6 = hook_or_fn_0x2a5074(arg0, arg1, r1, arg3);
    r7 = hook_or_fn_0x2a1ab4(r6, arg1, r1, arg3);
    goto label_0x2a525c;

label_0x2a5208: ;
    r8 = hook_or_fn_0x2a19ac(r3);
    r9 = [(id)r8 length];
    if (!r9) goto label_0x2a5258;
    r10 = [(id)r8 UTF8String];
    r11 = DY_SDK_CALL(strtoull, r10, 0, 10);
    r12 = [NSNumber numberWithLongLong:r11];
    r13 = [(id)r12 stringValue];
    goto label_0x2a525c;
    return @"";

label_0x2a5258: ;
label_0x2a525c: ;
    return (DYVal)DYVal();
}

// [0x2a5274..0x2a56c4] // Refs: NSMutableDictionary
DYVal hook_or_fn_0x2a5274(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v2, v8, v9;
    r1 = hook_or_fn_0x2a4d9c(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2a4ffc(r1, 1, arg2, arg3);
    r3 = hook_or_fn_0x2a4d9c(r2, 1, arg2, arg3);
    r4 = hook_or_fn_0x2a50d0(r3, 3, arg2, arg3);
    r5 = hook_or_fn_0x2a1c1c(r4, 3, arg2, arg3);
    r6 = [(id)r5 isEqual:arg1];
    if (!r6) goto label_0x2a536c;
    r7 = hook_or_fn_0x2a50d0(r3, 4, arg1, arg3);
    r8 = hook_or_fn_0x2a1c1c(r7, 4, arg1, arg3);
    if (!r8) goto label_0x2a5364;
    r9 = [(id)r8 UTF8String];
    r10 = DY_SDK_CALL(strtoull, r9, 0, 10, arg3);
    if (((r10 < 0x174876e800) ? 1000 : r10) >= (*arg2)) goto label_0x2a5374;

label_0x2a5364: ;
    goto label_0x2a5698;

label_0x2a536c: ;
    goto label_0x2a569c;

label_0x2a5374: ;
    r11 = [(id)r1 objectForKeyedSubscript:0x801b40];
    r12 = hook_or_fn_0x2a1970(r11, 0x801b40);
    r13 = hook_or_fn_0x2a56c4(r12, 0, ((r10 < 0x174876e800) ? 1000 : r10));
    if (!arg3) goto label_0x2a5408;
    r14 = [(id)r1 objectForKeyedSubscript:@(9007199261256542)];
    r15 = hook_or_fn_0x2a1970(r14, 0, @(9007199261256542));
    r16 = hook_or_fn_0x2a56c4(r15, 1, ((r10 < 0x174876e800) ? 1000 : r10));
    goto label_0x2a540c;

label_0x2a5408: ;

label_0x2a540c: ;
    if (!v8) goto label_0x2a5434;
    r17 = [(id)r13 mutableCopy];
    if (!r17) goto label_0x2a543c;
    goto label_0x2a5444;

label_0x2a5434: ;
    goto label_0x2a568c;
    r18 = [NSMutableDictionary new];
    r19 = [0 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (!r19) goto label_0x2a5678;

label_0x2a5478: ;

label_0x2a547c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a548c;
    r20 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x2a548c: ;
    r21 = [0 objectForKeyedSubscript:v8[0]];
    r22 = [(id)r13 objectForKeyedSubscript:v8[0]];
    if (!r22) goto label_0x2a54ec;
    r23 = [(id)r22 objectForKeyedSubscript:@"hidden"];
    r24 = [(id)r23 boolValue];
    if (!(r24 & 1)) goto label_0x2a54fc;
    goto label_0x2a564c;

label_0x2a54ec: ;
    if (r13) goto label_0x2a5650;
    r25 = [(id)r18 setObject:r21 forKeyedSubscript:v8[0]];
    goto label_0x2a5650;

label_0x2a54fc: ;
    r26 = [(id)r21 objectForKeyedSubscript:@"hidden"];
    r27 = [(id)r26 boolValue];
    if (!r27) goto label_0x2a5554;
    r28 = [(id)r21 mutableCopy];
    r29 = [(id)r22 objectForKeyedSubscript:@"rank"];
    r30 = [(id)r28 setObject:r29 forKeyedSubscript:@"rank"];
    goto label_0x2a5634;

label_0x2a5554: ;
    r31 = [(id)v0 objectForKeyedSubscript:@"score"];
    r32 = [(id)r31 length];
    if (!r32) goto label_0x2a55f4;
    r33 = [(id)r22 mutableCopy];
    r34 = [(id)r22 objectForKeyedSubscript:@"score"];
    r35 = [(id)r34 length];
    if (!r35) goto label_0x2a55d4;
    r36 = [(id)r22 objectForKeyedSubscript:@"score"];
    r37 = [(id)r21 objectForKeyedSubscript:@"score"];
    r38 = [(id)r36 isEqual:r37];
    if (!r38) goto label_0x2a5600;
    r39 = [(id)r21 objectForKeyedSubscript:@"score"];
    goto label_0x2a5610;

label_0x2a55f4: ;
    goto label_0x2a5650;

label_0x2a5600: ;

label_0x2a5610: ;
    r40 = [@"hidden" setObject:v2 forKeyedSubscript:@"score"];
    if (!0) goto label_0x2a5620;

label_0x2a5620: ;
    if (!r35) goto label_0x2a5630;

label_0x2a5630: ;

label_0x2a5634: ;
    r41 = [(id)r18 setObject:@"hidden" forKeyedSubscript:v8[0]];

label_0x2a564c: ;
    if ((0 + 1) < r19) goto label_0x2a547c;
    r42 = [0 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (r42) goto label_0x2a5478;
    *r19 = v9;
    if ((*stack_chk_guard) != r19) goto label_0x2a56c0;
    return r18;

label_0x2a56c0: ;

label_0x2a543c: ;
label_0x2a5444: ;
label_0x2a55d4: ;
label_0x2a5650: ;
label_0x2a5678: ;
label_0x2a568c: ;
label_0x2a5698: ;
label_0x2a569c: ;
    return (DYVal)DYVal();
}

// [0x2a56c4..0x2a5f18] // Refs: NSCharacterSet, NSData, NSDictionary, NSMutableDictionary
DYVal hook_or_fn_0x2a56c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84;
    DYVal local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v8, v9;
    r1 = [(id)arg0 count];
    if (!r1) goto label_0x2a5704;
    r2 = [(id)arg0 count];
    if (r2 ls 0x7d0) goto label_0x2a570c;

label_0x2a5704: ;
    goto label_0x2a5ef4;

label_0x2a570c: ;
    r3 = [NSMutableDictionary new];
    r4 = [(id)arg0 count];
    if (0 >= r4) goto label_0x2a5d8c;
    r5 = [(id)arg0 objectAtIndexedSubscript:0];
    r6 = hook_or_fn_0x2a4d9c(r5, 0);
    r7 = hook_or_fn_0x2a4ffc(r6, 1, 0);
    r8 = hook_or_fn_0x2a5f18(r7, 1, 0);
    r9 = [(id)r8 objectForKeyedSubscript:@"uid"];
    r10 = [(id)r6 objectForKeyedSubscript:@(9007199261256542)];
    r11 = [(id)r10 firstObject];
    r12 = [(id)r6 objectForKeyedSubscript:0x801b40];
    r13 = [(id)r12 firstObject];
    r14 = [NSData class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r14, 0x801b40);
    r16 = [NSNumber class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r16, 0x801b40);
    if (!arg1) goto label_0x2a580c;
    goto label_0x2a5838;

label_0x2a580c: ;
    r18 = [(id)r6 objectForKeyedSubscript:0x801b70];
    r19 = [(id)r18 firstObject];

label_0x2a5838: ;
    r20 = [(id)r6 objectForKeyedSubscript:@(9007199261256542)];
    r21 = [(id)r20 firstObject];
    if (!r9) goto label_0x2a5a14;
    r22 = [(id)r20 objectForKeyedSubscript:r9];
    if (!r22) goto label_0x2a5888;
    goto label_0x2a5a80;

label_0x2a5888: ;
    r23 = [(id)r6 objectForKeyedSubscript:@(9007199261256542)];
    r24 = [(id)r23 count];
    if (r24 != 1) goto label_0x2a5a80;
    r25 = [(id)r6 objectForKeyedSubscript:@(9007199261256542)];
    r26 = [(id)r25 count];
    if (r26 ls 1) goto label_0x2a58d4;
    goto label_0x2a5968;

label_0x2a58d4: ;
    r27 = [(id)r6 objectForKeyedSubscript:0x801b40];
    r28 = [(id)r27 count];
    if (r28 hi 1) goto label_0x2a5960;
    if (!r11) goto label_0x2a5924;
    r29 = [(*((arg1 != 0) ? NSData : NSNumber)) class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r29, 0x801b40);
    if (!(r30 & 1)) goto label_0x2a5960;

label_0x2a5924: ;
    if (!r13) goto label_0x2a5934;
    r31 = [NSNumber class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r31);
    if (!(r32 & 1)) goto label_0x2a5960;

label_0x2a5934: ;
    if (!r19) goto label_0x2a5970;
    r33 = [NSNumber class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r33);
    if (!(r34 & 1)) goto label_0x2a5960;
    r35 = [(id)r19 unsignedLongLongValue];
    if ((arg1 & 1)) goto label_0x2a5a04;
    if (r35 ls 1) goto label_0x2a5988;
    goto label_0x2a5a04;

label_0x2a5960: ;
    goto label_0x2a5a84;

label_0x2a5970: ;
    if (!(arg1 & 1)) goto label_0x2a5988;
    goto label_0x2a5a24;

label_0x2a5988: ;
    r36 = [(id)r6 objectForKeyedSubscript:0x801b70];
    r37 = [(id)r36 count];
    if (r37 ls 1) goto label_0x2a59b8;
    goto label_0x2a5a00;

label_0x2a59b8: ;
    r38 = [(id)r6 objectForKeyedSubscript:@(9007199261256542)];
    r39 = [(id)r38 count];
    if (r39 ls 1) goto label_0x2a59e4;
    goto label_0x2a59fc;

label_0x2a59e4: ;
    if (!r21) goto label_0x2a59f8;
    r40 = [NSData class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r40);
    goto label_0x2a59fc;

label_0x2a59f8: ;
    if (!(0 & 1)) goto label_0x2a5a1c;

label_0x2a5a14: ;
    goto label_0x2a5a88;

label_0x2a5a1c: ;
    if (!(arg1 & 1)) goto label_0x2a5a50;
    r42 = [NSNumber numberWithUnsignedInteger:(0 + 1)];
    r43 = [(id)r42 stringValue];
    goto label_0x2a5a64;

label_0x2a5a50: ;
    r44 = hook_or_fn_0x2a1c1c(r13);

label_0x2a5a64: ;
    if (!r44) goto label_0x2a5a80;
    r45 = [(id)r44 length];
    if (r45 hi 4) goto label_0x2a5a80;
    r46 = [(id)r44 integerValue];
    if (r46 <= 0x7d0) goto label_0x2a5ab4;

label_0x2a5a80: ;

label_0x2a5a88: ;
    if ((0 & 1)) goto label_0x2a5730;
    goto label_0x2a5ee8;
    r47 = [(id)r19 boolValue];
    if ((arg1 & 1)) goto label_0x2a5b00;
    if ((r47 & 1)) goto label_0x2a5b00;
    r48 = hook_or_fn_0x2a5074(r6, 9);
    r49 = hook_or_fn_0x2a605c(r48, 9);

label_0x2a5b00: ;
    if ((arg1 & 1)) goto label_0x2a5b28;
    r50 = hook_or_fn_0x2a5074(r6, 2);

label_0x2a5b28: ;
    if (!(v10 & 1)) goto label_0x2a5b40;
    goto label_0x2a5c10;

label_0x2a5b40: ;
    if (!(arg1 & 1)) goto label_0x2a5b58;
    r51 = hook_or_fn_0x2a605c();
    goto label_0x2a5b68;

label_0x2a5b58: ;
    r52 = hook_or_fn_0x2a19ac(r11);

label_0x2a5b68: ;
    r53 = [@"" length];
    if (!arg1) goto label_0x2a5bc8;
    r54 = [(id)v0 length];
    if (!r54) goto label_0x2a5bc8;
    r55 = hook_or_fn_0x2a19ac(v0);
    r56 = [(id)r55 length];
    if (r56) goto label_0x2a5bc4;
    r57 = [NSCharacterSet characterSetWithCharactersInString:@"万亿千+＋"];
    r58 = [(id)v0 rangeOfCharacterFromSet:r57];

label_0x2a5bc8: ;
    r59 = [(id)v0 length];
    if (!r59) goto label_0x2a5c0c;
    r60 = [(id)v0 UTF8String];
    r61 = DY_SDK_CALL(strtoull, r60, 0, 10);
    r62 = [(id)v0 isEqual:r44];

label_0x2a5c0c: ;

label_0x2a5c10: ;
    r63 = [NSNumber numberWithBool:v10];
    r64 = [NSNumber numberWithUnsignedLongLong:arg2];
    if (!v10) goto label_0x2a5cec;
    goto label_0x2a5d28;

label_0x2a5cec: ;
    r65 = [(id)r8 objectForKeyedSubscript:v2];
    r66 = [(id)r8 objectForKeyedSubscript:@"avatarURLs"];

label_0x2a5d28: ;
    r67 = [NSDictionary dictionaryWithObjects:(v29 - 0xb0) forKeys:(v29 - 0x100) count:10];
    r68 = [(id)r67 mutableCopy];
    r69 = [(id)r68 setObject:r68 forKeyedSubscript:r9];
    if ((r47 & 1)) goto label_0x2a5d78;
    goto label_0x2a5964;
    r70 = [(id)v0 allValues];
    r71 = [(id)r70 countByEnumeratingWithState:&local_0x90 objects:&local_0xd0 count:16];
    if (!r71) goto label_0x2a5ed0;

label_0x2a5df0: ;
    if ((*v8) == (*r47)) goto label_0x2a5e00;
    r72 = DY_SDK_CALL(objc_enumerationMutation, r70);

label_0x2a5e00: ;
    r73 = [v8[0] objectForKeyedSubscript:@"rawScore"];
    r74 = [v8[0] objectForKeyedSubscript:@"explicitScore"];
    r75 = [(id)r74 length];
    if (!r75) goto label_0x2a5e64;
    r76 = [(id)r74 UTF8String];
    r77 = DY_SDK_CALL(strtoull, r76, 0, 10);
    if (r77 hi 1) goto label_0x2a5e80;
    if (((v9 == 1) & 1)) goto label_0x2a5e78;
    r78 = [(id)r73 isEqual:r74];
    if (!r78) goto label_0x2a5e78;
    goto label_0x2a5e80;
    goto label_0x2a5e80;

label_0x2a5e78: ;

label_0x2a5e80: ;
    r79 = [v8[0] setObject:v2 forKeyedSubscript:@"score"];
    r80 = [v8[0] objectForKeyedSubscript:@"score"];
    r81 = [(id)r80 length];
    r82 = [v8[0] removeObjectForKey:@"rawScore"];
    r83 = [v8[0] removeObjectForKey:@"explicitScore"];
    if ((0 + 1) < r71) goto label_0x2a5df4;
    r84 = [(id)r70 countByEnumeratingWithState:&local_0x90 objects:&local_0xd0 count:16];
    if (r84) goto label_0x2a5df0;
    goto label_0x2a5ef0;

label_0x2a5ee8: ;
    if ((*stack_chk_guard) != v8) goto label_0x2a5f14;
    return 0;

label_0x2a5f14: ;

label_0x2a5730: ;
label_0x2a5964: ;
label_0x2a5968: ;
label_0x2a59fc: ;
label_0x2a5a00: ;
label_0x2a5a04: ;
label_0x2a5a24: ;
label_0x2a5a84: ;
label_0x2a5ab4: ;
label_0x2a5bc4: ;
label_0x2a5d78: ;
label_0x2a5d8c: ;
label_0x2a5df4: ;
label_0x2a5e64: ;
label_0x2a5ed0: ;
label_0x2a5ef0: ;
label_0x2a5ef4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAGiftLedger

@implementation DY778LAGiftLedger

// [0x29eab4..0x29eb44]
- (id)initWithRoom:(id)room {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super init];
    if (!r1) goto label_0x29eb34;
    r2 = hook_or_fn_0x2a1c1c(room, @selector(init), room);
    *(r1 + 0x20) = r2;
    r3 = [NSDate date];
    *(r1 + 0x10) = r3;
    r4 = [NSMutableDictionary new];
    *(r1 + 0x28) = r4;
    r5 = [NSMutableDictionary new];
    *(r1 + 0x30) = r5;
    return r1;

label_0x29eb34: ;
    return (id)DYVal();
}

// [0x29eb44..0x29eb4c]
- (void)markGap {
    [self setIncomplete:1];
    return;
}

// [0x29eb4c..0x2a0428]
- (BOOL)consumePayload:(id)consumePayload {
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
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243;
    DYVal local_0x150, local_0x190, local_0x1d0, local_0x210, local_0x230, local_0x250, local_0x2b8, local_0x320, local_0x358, local_0x390, local_0x3b0, local_0x430;
    DYVal stack_chk_guard, v0, v29, v30, v8;
    r1 = hook_or_fn_0x2a6710(consumePayload, v30, consumePayload);
    r2 = hook_or_fn_0x2a4d9c(r1, v30, consumePayload);
    r3 = [self room];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x29eeb0;
    r5 = [(id)r2 objectForKeyedSubscript:@(9007199261256542)];
    r6 = [(id)r5 count];
    if (r6 != 1) goto label_0x29eeac;
    r7 = [(id)r2 objectForKeyedSubscript:0x801a20];
    r8 = [(id)r7 count];
    if (r8 != 1) goto label_0x29eeb4;
    r9 = [@[@(9007199261256542), 0x801a50, 0x801a20, @(9007199261256542), 0x801a80, @(9007199261256542)] countByEnumeratingWithState:&local_0x1d0 objects:(v29 - 0x100) count:16];
    if (!r9) goto label_0x29ec80;

label_0x29ec2c: ;

label_0x29ec30: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x29ec40;
    r10 = DY_SDK_CALL(objc_enumerationMutation, @[@(9007199261256542), 0x801a50, 0x801a20, @(9007199261256542), 0x801a80, @(9007199261256542)]);

label_0x29ec40: ;
    r11 = [(id)r2 objectForKeyedSubscript:v8[0]];
    r12 = [(id)r11 count];
    if (r12 >= 2) goto label_0x29eed8;
    if ((0 + 1) < r9) goto label_0x29ec30;
    r13 = [@[@(9007199261256542), 0x801a50, 0x801a20, @(9007199261256542), 0x801a80, @(9007199261256542)] countByEnumeratingWithState:&local_0x1d0 objects:(v29 - 0x100) count:16];
    if (r13) goto label_0x29ec2c;

label_0x29ec80: ;
    r14 = hook_or_fn_0x2a4ffc(r2, 1);
    r15 = hook_or_fn_0x2a4d9c(r14, 1);
    r16 = hook_or_fn_0x2a17b8(r15, 3);
    r17 = hook_or_fn_0x2a1c1c(r16, 3);
    r18 = hook_or_fn_0x2a1834(r15, 27, 20);
    r19 = hook_or_fn_0x2a1c1c(r18, 27, 20);
    if (!r17) goto label_0x29ed08;
    if (!r19) goto label_0x29ed08;
    r20 = [(id)r17 isEqual:r19];
    if (!r20) goto label_0x29eee0;

label_0x29ed08: ;
    r21 = [self room];
    r22 = [((r17 != 0) ? r17 : r19) isEqual:r21];
    if (!r22) goto label_0x29eee0;
    r23 = hook_or_fn_0x2a4ffc(r2, 7, r21);
    r24 = hook_or_fn_0x2a4d9c(r23, 7, r21);
    r25 = [@[@(9007199261256542), 0x801ab0, @(9007199261256542), 0x801ae0] countByEnumeratingWithState:&local_0x190 objects:&local_0x430 count:16];
    if (!r25) goto label_0x29ede8;

label_0x29ed90: ;

label_0x29ed94: ;
    if ((*v8) == (*v8)) goto label_0x29eda4;
    r26 = DY_SDK_CALL(objc_enumerationMutation, @[@(9007199261256542), 0x801ab0, @(9007199261256542), 0x801ae0]);

label_0x29eda4: ;
    r27 = [(id)r24 objectForKeyedSubscript:v8[0]];
    r28 = [(id)r27 count];
    if (r28 >= 2) goto label_0x29eee8;
    if ((0 + 1) < r25) goto label_0x29ed94;
    r29 = [@[@(9007199261256542), 0x801ab0, @(9007199261256542), 0x801ae0] countByEnumeratingWithState:&local_0x190 objects:&local_0x430 count:16];
    if (r29) goto label_0x29ed90;

label_0x29ede8: ;
    r30 = hook_or_fn_0x2a4ffc(r2, 7);
    r31 = hook_or_fn_0x2a5f18(r30, 7);
    r32 = [(id)r31 objectForKeyedSubscript:@"uid"];
    r33 = [(id)r32 length];
    if (!r33) goto label_0x29eef4;
    r34 = hook_or_fn_0x2a17b8(r2, 2, @"uid");
    r35 = hook_or_fn_0x2a1c1c(r34, 2, @"uid");
    r36 = hook_or_fn_0x2a4ffc(r2, 15, @"uid");
    r37 = hook_or_fn_0x2a4d9c(r36, 15, @"uid");
    r38 = [(id)r2 objectForKeyedSubscript:@(9007199261256542)];
    if (!r38) goto label_0x29eefc;
    if (r37) goto label_0x29eefc;
    r39 = [self markGap];
    goto label_0x29f410;

label_0x29eeb4: ;
    if ((*stack_chk_guard) != v8) goto label_0x29f7e8;
    return 0;
    r40 = [0 markGap];
    goto label_0x29eeb4;

label_0x29eee0: ;
    goto label_0x29f42c;
    r41 = [0 markGap];
    goto label_0x29f420;

label_0x29eef4: ;
    goto label_0x29f418;

label_0x29eefc: ;
    r42 = hook_or_fn_0x2a17b8(r37, 5);
    r43 = hook_or_fn_0x2a1c1c(r42, 5);
    if (!r35) goto label_0x29ef38;
    if (!r43) goto label_0x29ef38;
    r44 = [(id)r35 isEqual:r43];
    if (!r44) goto label_0x29f028;

label_0x29ef38: ;
    if (!((r43 != 0) ? r43 : r35)) goto label_0x29f028;
    r45 = [DY778LAGiftLedger class];
    r46 = DY_SDK_CALL(objc_sync_enter, r45);
    if (g_data_0x88bb80) goto label_0x29ef8c;
    g_data_0x88bb80 = @{@"11884": @[@"星光闪耀", @"9"], @"14206": @[@"穹顶之巅", @"30000"], @"15738": @[@"豪华跑车", @"1200"], @"165": @[@"棒棒糖", @"9"], @"168": @[@"撩一下", @"19"], @"2001": @[@"玫瑰", @"1"], @"2002": @[@"一杯大啤酒", @"2"], @"21063": @[@"大圣兔兔", @"299"], @"2110": @[@"一顶桂冠", @"10"], @"21155": @[@"鼓力全开", @"99"], @"3200": @[@"爱的纸鹤", @"99"], @"3773": @[@"热气球", @"520"], /* +7 more */};

label_0x29ef8c: ;
    r47 = DY_SDK_CALL(objc_sync_exit, r45);
    r48 = [(id)g_data_0x88bb80 objectForKeyedSubscript:((r43 != 0) ? r43 : r35)];
    if (!r48) goto label_0x29f030;
    r49 = [(id)r48 objectAtIndexedSubscript:0];
    r50 = [(id)r48 objectAtIndexedSubscript:1];
    r51 = [NSDictionary dictionaryWithObjects:(v29 - 0x70) forKeys:(v29 - 0x80) count:2];
    goto label_0x29f034;

label_0x29f028: ;
    goto label_0x29f40c;

label_0x29f030: ;

label_0x29f034: ;
    r52 = [(id)r37 objectForKeyedSubscript:@(9007199261256542)];
    if (!r52) goto label_0x29f080;
    r53 = hook_or_fn_0x2a17b8(r37, 12, @(9007199261256542));
    goto label_0x29f0a0;

label_0x29f080: ;
    r54 = [0 objectForKeyedSubscript:@"unit"];
    r55 = [(id)r54 length];
    if (!r55) goto label_0x29f0c8;
    r56 = hook_or_fn_0x2a15a0(r54, @"unit");
    if (!v8) goto label_0x29f0d8;
    r57 = [0 markGap];
    goto label_0x29f404;

label_0x29f0d8: ;
    r58 = [(id)r2 objectForKeyedSubscript:0x801a50];
    if (!r58) goto label_0x29f11c;
    r59 = hook_or_fn_0x2a17b8(r2, 5, 0x801a50);
    goto label_0x29f124;

label_0x29f11c: ;

label_0x29f124: ;
    r60 = hook_or_fn_0x2a15a0(@"1");
    r61 = [@"1" length];
    if (!r61) goto label_0x29f1d8;
    if (r60 <= 0) goto label_0x29f1d8;
    r62 = hook_or_fn_0x2a17b8(r2, 11);
    r63 = hook_or_fn_0x2a1c1c(r62, 11);
    r64 = hook_or_fn_0x2a17b8(r15, 2);
    r65 = hook_or_fn_0x2a1c1c(r64, 2);
    if (!v8) goto label_0x29f1e8;
    if (r63) goto label_0x29f1f8;
    if (r60 < 2) goto label_0x29f1f8;
    r66 = [0 markGap];
    goto label_0x29f3ec;
    r67 = [0 markGap];
    goto label_0x29f3fc;
    r68 = [0 markGap];
    goto label_0x29f3f4;

label_0x29f1f8: ;
    r69 = hook_or_fn_0x2a4ffc(r2, 8);
    r70 = hook_or_fn_0x2a5f18(r69, 8);
    r71 = [(id)r70 objectForKeyedSubscript:@"uid"];
    r72 = [(id)r2 objectForKeyedSubscript:@(9007199261256542)];
    if (!r72) goto label_0x29f288;
    r73 = [((r71 == 0) ? @"" : r71) length];
    if (!r73) goto label_0x29f3d4;

label_0x29f288: ;
    r74 = [NSMutableSet new];
    r75 = [(id)r2 objectForKeyedSubscript:0x801b10];
    r76 = hook_or_fn_0x2a1970(r75, 0x801b10);
    r77 = [(id)r76 countByEnumeratingWithState:&local_0x150 objects:&local_0x3b0 count:16];
    if (!r77) goto label_0x29f398;

label_0x29f2e8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x29f300;
    r78 = DY_SDK_CALL(objc_enumerationMutation, r76);

label_0x29f300: ;
    r79 = [NSData class];
    r80 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r79);
    if (!(r80 & 1)) goto label_0x29f330;
    r81 = [[NSString alloc] initWithData:v8[0] encoding:4];
    goto label_0x29f340;

label_0x29f330: ;
    r82 = hook_or_fn_0x2a18cc(v8[0]);
    r83 = hook_or_fn_0x2a1c1c(r82);
    if (!r83) goto label_0x29f36c;
    r84 = [(id)r74 addObject:r83];
    goto label_0x29f370;
    r85 = [0 markGap];
    if (!r83) goto label_0x29f3c4;
    if ((0 + 1) < r77) goto label_0x29f2ec;
    r86 = [(id)r76 countByEnumeratingWithState:&local_0x150 objects:&local_0x3b0 count:16];
    if (r86) goto label_0x29f2e8;
    r87 = [((r71 == 0) ? @"" : r71) length];
    if (!r87) goto label_0x29f3ac;
    r88 = [(id)r74 addObject:((r71 == 0) ? @"" : r71)];

label_0x29f3ac: ;
    r89 = [(id)r74 count];
    if (r89 < 2) goto label_0x29f43c;
    r90 = [0 markGap];
    goto label_0x29f3c8;

label_0x29f3c8: ;
    goto label_0x29f3dc;
    r91 = [0 markGap];

label_0x29f3ec: ;
    goto label_0x29eeb8;

label_0x29f43c: ;
    r92 = [(id)r74 anyObject];
    r93 = [(id)r32 isEqual:@"111111"];
    if (!(r93 & 1)) goto label_0x29f48c;
    goto label_0x29f4b8;

label_0x29f48c: ;
    r94 = hook_or_fn_0x2a17b8(r24, 71);
    r95 = [(id)r94 isEqual:@"1"];

label_0x29f4b8: ;
    r96 = hook_or_fn_0x2a1834(r24, 46, 512);
    if (!r95) goto label_0x29f54c;
    r97 = [(id)r96 length];
    if (!r97) goto label_0x29f50c;
    r98 = [@"anonymous-sec:" stringByAppendingString:r96];
    goto label_0x29f538;
    r99 = [NSString stringWithFormat:@"anonymous-group:%@:%@"];

label_0x29f538: ;

label_0x29f54c: ;
    r100 = [NSArray arrayWithObjects:&local_0x390 count:4];
    r101 = [0 groups];
    r102 = [(id)r101 objectForKeyedSubscript:r100];
    r103 = [(id)r102 objectForKeyedSubscript:@"recipientUID"];
    r104 = hook_or_fn_0x2a18cc(r103, @"recipientUID", 4);
    r105 = [((r92 == 0) ? @"" : r92) length];
    if (!r105) goto label_0x29f62c;
    r106 = [(id)r104 length];
    if (!r106) goto label_0x29f62c;
    r107 = [((r92 == 0) ? @"" : r92) isEqual:r104];
    if (!(r107 & 1)) goto label_0x29f7dc;

label_0x29f62c: ;
    r108 = [((r92 == 0) ? @"" : r92) length];
    if (r108) goto label_0x29f648;
    r109 = [NSString stringWithFormat:@"%@/%@"];
    if (!r102) goto label_0x29f6ac;
    r110 = [(id)r102 objectForKeyedSubscript:@"userKey"];
    r111 = [(id)r110 isEqual:r109];
    goto label_0x29f6b0;

label_0x29f6ac: ;

label_0x29f6b0: ;
    r112 = [(id)r102 objectForKeyedSubscript:@"count"];
    r113 = hook_or_fn_0x2a15a0(r112, @"count");
    if (!r102) goto label_0x29f704;
    r114 = [(id)r102 objectForKeyedSubscript:@"unit"];
    r115 = [(id)r114 isEqual:r54];
    if (!(r115 & 1)) goto label_0x29f7d0;

label_0x29f704: ;
    if (!((r60 hi r113) & 1)) goto label_0x29f7d4;
    r116 = [0 users];
    r117 = [(id)r116 objectForKeyedSubscript:r109];
    r118 = [(id)r117 objectForKeyedSubscript:@"gifts"];
    r119 = [(id)r118 objectForKeyedSubscript:((r43 != 0) ? r43 : r35)];
    if (r102) goto label_0x29f7b4;
    r120 = [0 groups];
    r121 = [(id)r120 count];
    if (r102) goto label_0x29f814;

label_0x29f7b4: ;
    if (!r117) goto label_0x29f7ec;
    if (!r119) goto label_0x29f81c;
    goto label_0x29f86c;
    r122 = [0 markGap];

label_0x29f7d4: ;
    goto label_0x29f8f4;
    r123 = [0 markGap];
    goto label_0x29f8f8;

label_0x29f7e8: ;

label_0x29f7ec: ;
    r124 = [0 users];
    r125 = [(id)r124 count];
    if (r125 < 0x7d0) goto label_0x29f820;
    if (r102) goto label_0x29f8e4;

label_0x29f814: ;
    goto label_0x29f8e0;

label_0x29f81c: ;
    goto label_0x29f834;

label_0x29f820: ;
    if (!r119) goto label_0x29f834;
    goto label_0x29f868;
    r126 = [(id)r117 objectForKeyedSubscript:@"gifts"];
    r127 = [(id)r126 count];
    if (r117) goto label_0x29f86c;

label_0x29f86c: ;
    if (!r102) goto label_0x29f87c;
    if (!(r127 hi 0xff)) goto label_0x29f884;
    goto label_0x29f8e4;
    if (((r127 hi 0xff) & 1)) goto label_0x29f8e4;

label_0x29f884: ;
    r128 = hook_or_fn_0x2a15a0(r54);
    if (0 != ((0 != 0) ? 0 : r113)) goto label_0x29f8e4;
    r129 = [(id)r119 objectForKeyedSubscript:@"count"];
    r130 = hook_or_fn_0x2a15a0(r129, @"count");
    if (0 < ((0 != 0) ? 0 : r113)) goto label_0x29f914;

label_0x29f8e0: ;
    r131 = [0 markGap];
    goto label_0x29f3cc;

label_0x29f914: ;
    r132 = [(id)r119 objectForKeyedSubscript:@"total"];
    r133 = hook_or_fn_0x2a15a0(r132, @"total");
    if (0 < ((0 != 0) ? 0 : r113)) goto label_0x29f954;
    goto label_0x29f984;

label_0x29f954: ;
    r134 = [(id)r117 objectForKeyedSubscript:@"contribution"];
    r135 = hook_or_fn_0x2a15a0(r134, @"contribution");
    if ((0 >= ((0 != 0) ? 0 : r113))) goto label_0x29f8e4;
    r136 = hook_or_fn_0x2a1834(r129, 16, 128);
    r137 = [(id)r136 length];
    if (r137) goto label_0x29f9f8;
    r138 = hook_or_fn_0x2a1834(r137, 2, 128);
    r139 = [(id)r138 hasPrefix:@"送出"];
    if (!r139) goto label_0x29f9f4;
    r140 = [(id)r138 substringFromIndex:2];
    goto label_0x29f9f8;

label_0x29f9f4: ;
    r141 = [(id)r138 length];
    if (!r141) goto label_0x29fa08;
    goto label_0x29fa60;

label_0x29fa08: ;
    r142 = [0 objectForKeyedSubscript:@"name"];
    if (r142) goto label_0x29fa4c;
    r143 = [NSString stringWithFormat:@"礼物 %@"];
    if (r142) goto label_0x29fa5c;

label_0x29fa60: ;
    r144 = hook_or_fn_0x2a4ffc(1);
    r145 = hook_or_fn_0x2a6308(r144, 1);
    r146 = [(id)r145 count];
    if (r146) goto label_0x29fac8;
    r147 = hook_or_fn_0x2a4ffc(r146, 21);
    r148 = hook_or_fn_0x2a6308(r147, 21);

label_0x29fac8: ;
    r149 = [NSNumber numberWithUnsignedLongLong:(r130 + (((r60 hi r113) ? r60 : r113) - ((0 != 0) ? 0 : r113)))];
    r150 = [(id)r149 stringValue];
    r151 = [NSNumber numberWithUnsignedLongLong:(r133 + r128)];
    r152 = [(id)r151 stringValue];
    r153 = [(id)r148 count];
    if (r153) goto label_0x29fbb4;
    r154 = [(id)r119 objectForKeyedSubscript:@"avatarURLs"];
    r155 = hook_or_fn_0x2a1970(r154, @"avatarURLs");

label_0x29fbb4: ;
    r156 = [(id)v0 objectForKeyedSubscript:@(9007199261256542)];
    r157 = [NSDictionary dictionaryWithObjects:&local_0x358 forKeys:&local_0x320 count:7];
    r158 = [(id)r157 mutableCopy];
    if (r153) goto label_0x29fc34;
    if ((1 & 1)) goto label_0x29fc8c;
    r159 = [(id)r119 objectForKeyedSubscript:@"unit"];
    r160 = [(id)r159 isEqual:r54];
    if ((r160 & 1)) goto label_0x29fc8c;
    r161 = [(id)r158 setObject:@"" forKeyedSubscript:@"unit"];
    r162 = [(id)r158 setObject:kCFBooleanTrue forKeyedSubscript:@"mixedPrice"];

label_0x29fc8c: ;
    r163 = [(id)r119 objectForKeyedSubscript:@"mixedPrice"];
    r164 = [(id)r163 boolValue];
    if (!r164) goto label_0x29fccc;
    r165 = [(id)r158 setObject:@"" forKeyedSubscript:@"unit"];
    r166 = [(id)r158 setObject:kCFBooleanTrue forKeyedSubscript:@"mixedPrice"];
    r167 = [(id)r117 objectForKeyedSubscript:@"gifts"];
    r168 = [(id)r167 mutableCopy];
    if (!r168) goto label_0x29fcf8;
    goto label_0x29fd08;
    r169 = [NSMutableDictionary new];
    r170 = [(id)r158 copy];
    r171 = [(id)r169 setObject:r170 forKeyedSubscript:((r43 != 0) ? r43 : r35)];
    r172 = [(id)r170 objectForKeyedSubscript:@"name"];
    r173 = hook_or_fn_0x2a18cc(r172, @"name", ((r43 != 0) ? r43 : r35));
    r174 = [(id)r173 length];
    if (r174 < 0x81) goto label_0x29fd88;
    r175 = [(id)r173 substringToIndex:128];

label_0x29fd88: ;
    if (!(r95 & 1)) goto label_0x29fde8;
    goto label_0x29fe18;
    r176 = [(id)v0 objectForKeyedSubscript:@"avatarURLs"];
    r177 = hook_or_fn_0x2a1970(r176, @"avatarURLs");

label_0x29fe18: ;
    r178 = [NSNumber numberWithBool:r95];
    r179 = [NSNumber numberWithBool:r95];
    r180 = [(id)r104 length];
    r181 = [NSNumber numberWithInt:(r180 != 0)];
    r182 = [NSNumber numberWithUnsignedLongLong:(r135 + 1)];
    r183 = [(id)r182 stringValue];
    r184 = [(id)r169 copy];
    r185 = [NSDictionary dictionaryWithObjects:&local_0x2b8 forKeys:&local_0x250 count:13];
    r186 = [(id)r185 mutableCopy];
    if ((r95 & 1)) goto label_0x2a0068;
    if (!r117) goto label_0x2a0068;
    r187 = [(id)r175 length];
    if (r187) goto label_0x29ffe8;
    r188 = [(id)r117 objectForKeyedSubscript:@"name"];
    r189 = [(id)r186 setObject:r188 forKeyedSubscript:@"name"];
    r190 = [(id)r186 objectForKeyedSubscript:@"avatarURLs"];
    r191 = [(id)r190 count];
    if (r191) goto label_0x2a0034;
    r192 = [(id)r117 objectForKeyedSubscript:@"avatarURLs"];
    r193 = [(id)r186 setObject:r192 forKeyedSubscript:@"avatarURLs"];
    r194 = [(id)r96 length];
    if (r194) goto label_0x2a0068;
    r195 = [(id)r117 objectForKeyedSubscript:@"sec"];
    r196 = [(id)r186 setObject:r195 forKeyedSubscript:@"sec"];

label_0x2a0068: ;
    if (!0) goto label_0x2a02f0;
    r197 = [(id)r102 objectForKeyedSubscript:@"userKey"];
    r198 = [0 users];
    r199 = [(id)r198 objectForKeyedSubscript:r197];
    r200 = [(id)r199 mutableCopy];
    r201 = [(id)r200 objectForKeyedSubscript:@"gifts"];
    r202 = [(id)r201 mutableCopy];
    r203 = [(id)r202 objectForKeyedSubscript:((r43 != 0) ? r43 : r35)];
    r204 = [(id)r203 mutableCopy];
    r205 = hook_or_fn_0x2a15a0(r54, ((r43 != 0) ? r43 : r35));
    r206 = [(id)r204 objectForKeyedSubscript:@"count"];
    r207 = hook_or_fn_0x2a15a0(r206, @"count");
    r208 = [NSNumber numberWithUnsignedLongLong:(r207 - r113)];
    r209 = [(id)r208 stringValue];
    r210 = [(id)r204 setObject:r209 forKeyedSubscript:@"count"];
    r211 = [(id)r204 objectForKeyedSubscript:@"total"];
    r212 = hook_or_fn_0x2a15a0(r211, @"total", @"count");
    r213 = [NSNumber numberWithUnsignedLongLong:(r212 - r95)];
    r214 = [(id)r213 stringValue];
    r215 = [(id)r204 setObject:r214 forKeyedSubscript:@"total"];
    r216 = [(id)r200 objectForKeyedSubscript:@"contribution"];
    r217 = hook_or_fn_0x2a15a0(r216, @"contribution", @"total");
    r218 = [NSNumber numberWithUnsignedLongLong:(r217 - r95)];
    r219 = [(id)r218 stringValue];
    r220 = [(id)r200 setObject:r219 forKeyedSubscript:@"contribution"];
    if (r207 != r113) goto label_0x2a0254;
    r221 = [(id)r202 removeObjectForKey:((r43 != 0) ? r43 : r35)];
    goto label_0x2a0274;

label_0x2a0254: ;
    r222 = [(id)r204 copy];
    r223 = [(id)r202 setObject:r222 forKeyedSubscript:((r43 != 0) ? r43 : r35)];

label_0x2a0274: ;
    r224 = [(id)r202 copy];
    r225 = [(id)r200 setObject:r224 forKeyedSubscript:@"gifts"];
    r226 = [(id)r202 count];
    if (!r226) goto label_0x2a02c0;
    r227 = [(id)r200 copy];
    r228 = [0 users];
    r229 = [(id)r228 setObject:r227 forKeyedSubscript:r197];
    goto label_0x2a02dc;

label_0x2a02c0: ;
    r230 = [0 users];
    r231 = [(id)r230 removeObjectForKey:r197];

label_0x2a02f0: ;
    r232 = [(id)r186 copy];
    r233 = [0 users];
    r234 = [(id)r233 setObject:r232 forKeyedSubscript:r109];
    r235 = [NSNumber numberWithUnsignedLongLong:((r60 hi r113) ? r60 : r113)];
    r236 = [(id)r235 stringValue];
    r237 = [NSDictionary dictionaryWithObjects:&local_0x230 forKeys:&local_0x210 count:4];
    r238 = [0 groups];
    r239 = [(id)r238 setObject:r237 forKeyedSubscript:r100];
    r240 = [0 setCachedRows:0];
    r241 = [0 setCachedSenders:0];
    r242 = [NSDate date];
    r243 = [0 setUpdated:r242];
    goto label_0x29f8ec;

label_0x29eeac: ;
label_0x29eeb0: ;
label_0x29eeb8: ;
label_0x29eed8: ;
label_0x29eee8: ;
label_0x29f0a0: ;
label_0x29f0c8: ;
label_0x29f1d8: ;
label_0x29f1e8: ;
label_0x29f2ec: ;
label_0x29f340: ;
label_0x29f36c: ;
label_0x29f370: ;
label_0x29f398: ;
label_0x29f3c4: ;
label_0x29f3cc: ;
label_0x29f3d4: ;
label_0x29f3dc: ;
label_0x29f3f4: ;
label_0x29f3fc: ;
label_0x29f404: ;
label_0x29f40c: ;
label_0x29f410: ;
label_0x29f418: ;
label_0x29f420: ;
label_0x29f42c: ;
label_0x29f50c: ;
label_0x29f648: ;
label_0x29f7d0: ;
label_0x29f7dc: ;
label_0x29f834: ;
label_0x29f868: ;
label_0x29f87c: ;
label_0x29f8e4: ;
label_0x29f8ec: ;
label_0x29f8f4: ;
label_0x29f8f8: ;
label_0x29f984: ;
label_0x29f9f8: ;
label_0x29fa4c: ;
label_0x29fa5c: ;
label_0x29fc34: ;
label_0x29fccc: ;
label_0x29fcf8: ;
label_0x29fd08: ;
label_0x29fde8: ;
label_0x29ffe8: ;
label_0x2a0034: ;
label_0x2a02dc: ;
    return (BOOL)DYVal();
}

// [0x2a0428..0x2a0574]
- (id)rows {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [self cachedRows];
    if (!r1) goto label_0x2a046c;
    r2 = [self cachedRows];
    goto label_0x2a055c;
    r3 = [NSMutableArray new];
    r4 = [(id)r2 users];
    r5 = [(id)r4 allValues];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r6) goto label_0x2a0520;

label_0x2a04ac: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a04bc;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [(*v8)[0] mutableCopy];
    r9 = [(*v8)[0] objectForKeyedSubscript:@"gifts"];
    r10 = hook_or_fn_0x2a15e0(r9, @"gifts");
    r11 = [(id)r8 setObject:r10 forKeyedSubscript:@"gifts"];
    r12 = [(id)r8 copy];
    r13 = [(id)r3 addObject:r12];
    if ((0 + 1) < r6) goto label_0x2a04b0;
    r14 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r14) goto label_0x2a04ac;
    r15 = [(id)r3 sortedArrayUsingComparator:__global_block_0x2a1714];
    r16 = [(id)r2 setCachedRows:r15];
    r17 = [(id)r2 cachedRows];
    if ((*stack_chk_guard) != (*v8)) goto label_0x2a0570;
    return r17;

label_0x2a0570: ;

label_0x2a046c: ;
label_0x2a04b0: ;
label_0x2a04bc: ;
label_0x2a0520: ;
label_0x2a055c: ;
    return (id)DYVal();
}

// [0x2a0574..0x2a09ac]
- (id)mergedGiftsForKeys:(id)mergedGiftsForKeys {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v8;
    r1 = [NSMutableDictionary new];
    r2 = [mergedGiftsForKeys countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (!r2) goto label_0x2a094c;

label_0x2a05d0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a05e0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, mergedGiftsForKeys);

label_0x2a05e0: ;
    r4 = [self users];
    r5 = [(id)r4 objectForKeyedSubscript:v8[0]];
    r6 = [(id)r5 objectForKeyedSubscript:@"gifts"];
    r7 = [(id)r6 allValues];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (!r8) goto label_0x2a0918;

label_0x2a0658: ;

label_0x2a065c: ;
    if ((*v8) == (*v8)) goto label_0x2a066c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x2a066c: ;
    r10 = [v8[0] objectForKeyedSubscript:@"giftID"];
    r11 = [(id)r1 objectForKeyedSubscript:r10];
    if (!r11) goto label_0x2a06f8;
    r12 = [(id)r11 objectForKeyedSubscript:@"count"];
    r13 = hook_or_fn_0x2a15a0(r12, @"count");
    r14 = [v8[0] objectForKeyedSubscript:@"count"];
    r15 = hook_or_fn_0x2a15a0(r14, @"count");
    if ((*v8) < (*v8)) goto label_0x2a0700;
    goto label_0x2a0750;
    r16 = [(id)r1 setObject:v8[0] forKeyedSubscript:1];
    goto label_0x2a08c0;

label_0x2a0700: ;
    r17 = [(id)r11 objectForKeyedSubscript:@"total"];
    r18 = hook_or_fn_0x2a15a0(r17, @"total");
    r19 = [v8[0] objectForKeyedSubscript:@"total"];
    r20 = hook_or_fn_0x2a15a0(r19, @"total");
    if ((((*v8) >= (*v8)) & 1)) goto label_0x2a0968;
    r21 = [v8[0] mutableCopy];
    r22 = [NSNumber numberWithUnsignedLongLong:(r13 + r15)];
    r23 = [(id)r22 stringValue];
    r24 = [(id)r21 setObject:r23 forKeyedSubscript:@"count"];
    r25 = [NSNumber numberWithUnsignedLongLong:(r18 + r20)];
    r26 = [(id)r25 stringValue];
    r27 = [(id)r21 setObject:r26 forKeyedSubscript:@"total"];
    r28 = [v8[0] objectForKeyedSubscript:@"unit"];
    r29 = [(id)r11 objectForKeyedSubscript:@"unit"];
    r30 = [(id)r28 isEqual:r29];
    if (!r30) goto label_0x2a0838;
    r31 = [(id)r11 objectForKeyedSubscript:@"mixedPrice"];
    r32 = [(id)r31 boolValue];
    if (!(r32 & 1)) goto label_0x2a08dc;

label_0x2a0840: ;
    r33 = [(id)r21 setObject:kCFBooleanTrue forKeyedSubscript:@"mixedPrice"];
    r34 = [(id)r21 setObject:@"" forKeyedSubscript:@"unit"];

label_0x2a0858: ;
    r35 = [v8[0] objectForKeyedSubscript:@"avatarURLs"];
    r36 = [(id)r35 count];
    if (r36) goto label_0x2a08a0;
    r37 = [(id)r11 objectForKeyedSubscript:@"avatarURLs"];
    r38 = [(id)r21 setObject:r37 forKeyedSubscript:@"avatarURLs"];
    r39 = [(id)r21 copy];
    r40 = [(id)r1 setObject:r39 forKeyedSubscript:r10];
    if ((0 + 1) < r8) goto label_0x2a065c;
    goto label_0x2a0908;
    r41 = [v8[0] objectForKeyedSubscript:r10];
    r42 = [(id)r41 boolValue];
    if ((r42 & 1)) goto label_0x2a0840;
    goto label_0x2a0858;
    r43 = [(id)r7 countByEnumeratingWithState:&local_0x50 objects:&local_0xd0 count:16];
    if (r43) goto label_0x2a0658;
    if ((r21 + 1) < r8) goto label_0x2a05d4;
    r44 = [(0 + 1) countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe0) count:16];
    if (r44) goto label_0x2a05d0;
    r45 = hook_or_fn_0x2a15e0(r42, &local_0x90, (v29 - 0xe0));
    goto label_0x2a098c;

label_0x2a0968: ;
    r46 = [(id)v0 markGap];
    if ((*stack_chk_guard) != v8) goto label_0x2a09a8;
    return NSArray0__struct;

label_0x2a09a8: ;

label_0x2a05d4: ;
label_0x2a06f8: ;
label_0x2a0750: ;
label_0x2a0838: ;
label_0x2a08a0: ;
label_0x2a08c0: ;
label_0x2a08dc: ;
label_0x2a0908: ;
label_0x2a0918: ;
label_0x2a094c: ;
label_0x2a098c: ;
    return (id)DYVal();
}

// [0x2a09ac..0x2a0f08]
- (id)senderRowsForRecipient:(id)senderRowsForRecipient {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66;
    DYVal local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v2, v29, v8, v9;
    r1 = [NSMutableDictionary new];
    r2 = [self rows];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x2a0d8c;

label_0x2a0a4c: ;

label_0x2a0a50: ;
    if ((*v8) == (*v9)) goto label_0x2a0a60;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x2a0a60: ;
    if (!senderRowsForRecipient) goto label_0x2a0ab4;
    r5 = [v8[0] objectForKeyedSubscript:@"recipientUID"];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x2a0ab0;
    r7 = [v8[0] objectForKeyedSubscript:@"recipientUID"];
    r8 = [(id)r7 isEqual:senderRowsForRecipient];
    if (r8) goto label_0x2a0ab4;
    goto label_0x2a0d74;
    r9 = [v8[0] objectForKeyedSubscript:@"uid"];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x2a0b10;
    r11 = [v8[0] objectForKeyedSubscript:@"uid"];
    r12 = [NSString stringWithFormat:@"owner/%@/%@"];
    goto label_0x2a0b2c;

label_0x2a0b10: ;
    r13 = [v8[0] objectForKeyedSubscript:@"ledgerKey"];

label_0x2a0b2c: ;
    r14 = [(id)r1 objectForKeyedSubscript:r13];
    if (!r14) goto label_0x2a0c58;
    r15 = [(id)r14 objectForKeyedSubscript:@"uid"];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x2a0ca8;
    r17 = [(id)r14 objectForKeyedSubscript:@"hidden"];
    r18 = [(id)r17 boolValue];
    if ((r18 & 1)) goto label_0x2a0c50;
    r19 = [(id)r14 objectForKeyedSubscript:@"name"];
    r20 = [(id)r19 length];
    if (r20) goto label_0x2a0bec;
    r21 = [v8[0] objectForKeyedSubscript:@"name"];
    r22 = [(id)r21 length];
    if (!r22) goto label_0x2a0bf0;
    r23 = [v8[0] objectForKeyedSubscript:@"name"];
    r24 = [(id)r14 setObject:r23 forKeyedSubscript:@"name"];

label_0x2a0bf0: ;
    r25 = [(id)r14 objectForKeyedSubscript:@"avatarURLs"];
    r26 = [(id)r25 count];
    if (r26) goto label_0x2a0c4c;
    r27 = [v8[0] objectForKeyedSubscript:@"avatarURLs"];
    r28 = [(id)r27 count];
    if (!r28) goto label_0x2a0c50;
    r29 = [v8[0] objectForKeyedSubscript:@"avatarURLs"];
    r30 = [(id)r14 setObject:r29 forKeyedSubscript:@"avatarURLs"];

label_0x2a0c50: ;
    goto label_0x2a0cac;

label_0x2a0c58: ;
    r31 = [v8[0] mutableCopy];
    r32 = [(id)r31 setObject:r13 forKeyedSubscript:@"ledgerKey"];
    r33 = [NSMutableArray new];
    r34 = [(id)r31 setObject:r33 forKeyedSubscript:@"ledgerKeys"];
    r35 = [(id)r31 setObject:r33 forKeyedSubscript:@"avatarURLs"];
    r36 = [(id)r14 setObject:r31 forKeyedSubscript:r13];
    goto label_0x2a0cb4;

label_0x2a0cac: ;
    r37 = [(id)r31 objectForKeyedSubscript:@"ledgerKeys"];
    r38 = [v8[0] objectForKeyedSubscript:@"ledgerKey"];
    r39 = [(id)r37 addObject:r38];
    r40 = [(id)r31 objectForKeyedSubscript:@"recipientKnown"];
    r41 = [(id)r40 boolValue];
    if (!r41) goto label_0x2a0d2c;
    r42 = [v8[0] objectForKeyedSubscript:@"recipientKnown"];
    r43 = [(id)r42 boolValue];
    goto label_0x2a0d30;

label_0x2a0d2c: ;

label_0x2a0d30: ;
    r44 = [NSNumber numberWithInt:v2];
    r45 = [(id)r31 setObject:r44 forKeyedSubscript:@"recipientKnown"];
    if (!r41) goto label_0x2a0d5c;
    if ((0 + 1) < r3) goto label_0x2a0a50;
    r46 = [(id)r2 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (r46) goto label_0x2a0a4c;
    r47 = [NSMutableArray new];
    r48 = [(id)r1 allValues];
    r49 = [(id)r48 countByEnumeratingWithState:&local_0x60 objects:&local_0xe0 count:16];
    if (!r49) goto label_0x2a0ec4;

label_0x2a0dcc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a0ddc;
    r50 = DY_SDK_CALL(objc_enumerationMutation, r48);

label_0x2a0ddc: ;
    r51 = [v8[0] objectForKeyedSubscript:@"ledgerKeys"];
    r52 = [(id)r51 copy];
    r53 = [self mergedGiftsForKeys:r52];
    r54 = [(id)r53 count];
    if (!r54) goto label_0x2a0ea4;
    r55 = [(id)r53 valueForKey:@"total"];
    r56 = hook_or_fn_0x2a6864(r55, @"total");
    r57 = hook_or_fn_0x2a19ac(r56, @"total");
    r58 = [(id)r57 length];
    if (!r58) goto label_0x2a0e98;
    r59 = [v8[0] setObject:r52 forKeyedSubscript:@"ledgerKeys"];
    r60 = [v8[0] setObject:r53 forKeyedSubscript:@"gifts"];
    r61 = [v8[0] setObject:r56 forKeyedSubscript:@"contribution"];
    r62 = [v8[0] copy];
    r63 = [(id)r47 addObject:r62];
    goto label_0x2a0ea0;

label_0x2a0e98: ;
    r64 = [self markGap];
    if ((0 + 1) < r49) goto label_0x2a0dd0;
    r65 = [(id)r48 countByEnumeratingWithState:&local_0x60 objects:&local_0xe0 count:16];
    if (r65) goto label_0x2a0dcc;
    r66 = [(id)r47 sortedArrayUsingComparator:__global_block_0x2a14c0];
    if ((*stack_chk_guard) != v8) goto label_0x2a0f04;
    return r66;

label_0x2a0f04: ;

label_0x2a0ab0: ;
label_0x2a0ab4: ;
label_0x2a0bec: ;
label_0x2a0c4c: ;
label_0x2a0ca8: ;
label_0x2a0cb4: ;
label_0x2a0d5c: ;
label_0x2a0d74: ;
label_0x2a0d8c: ;
label_0x2a0dd0: ;
label_0x2a0ea0: ;
label_0x2a0ea4: ;
label_0x2a0ec4: ;
    return (id)DYVal();
}

// [0x2a0f08..0x2a0f58]
- (id)rowsForAnchor:(id)rowsForAnchor {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2a1c1c(rowsForAnchor, rowsForAnchor);
    if (!r1) goto label_0x2a0f44;
    r2 = [self senderRowsForRecipient:r1];
    goto label_0x2a0f48;
    return NSArray0__struct;

label_0x2a0f44: ;
label_0x2a0f48: ;
    return (id)DYVal();
}

// [0x2a0f58..0x2a0fa8]
- (id)roomSenderRows {
    DYVal r1, r2, r3;
    r1 = [self cachedSenders];
    if (r1) goto label_0x2a0f98;
    r2 = [self senderRowsForRecipient:0];
    r3 = [self setCachedSenders:r2];

label_0x2a0f98: ;
    return [self cachedSenders];
}

// [0x2a0fa8..0x2a13f0]
- (id)giftsForUser:(id)giftsForUser {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x40, local_0x80, local_0xc8;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = [giftsForUser objectForKeyedSubscript:@"uid"];
    r2 = hook_or_fn_0x2a1c1c(r1, v30, @"uid");
    r3 = [giftsForUser objectForKeyedSubscript:@"recipientUID"];
    if (r3) goto label_0x2a1034;
    r4 = [giftsForUser objectForKeyedSubscript:@"anchor"];

label_0x2a1034: ;
    r5 = hook_or_fn_0x2a1c1c(r4);
    if (r3) goto label_0x2a1050;
    if (!r2) goto label_0x2a106c;
    r6 = [(id)r2 isEqual:@"111111"];
    if (!(r6 & 1)) goto label_0x2a1140;

label_0x2a106c: ;

label_0x2a1070: ;
    r7 = [giftsForUser objectForKeyedSubscript:@"ledgerKeys"];
    r8 = hook_or_fn_0x2a1970(r7, @"ledgerKeys");
    r9 = [(id)r8 count];
    if (!r9) goto label_0x2a10bc;
    r10 = [self mergedGiftsForKeys:r8];
    goto label_0x2a13c8;

label_0x2a10bc: ;
    r11 = [giftsForUser objectForKeyedSubscript:@"ledgerKey"];
    r12 = hook_or_fn_0x2a18cc(r11, @"ledgerKey");
    r13 = [(id)r12 length];
    if (!r13) goto label_0x2a12ac;
    r14 = [self users];
    r15 = [(id)r14 objectForKeyedSubscript:r12];
    if (!r15) goto label_0x2a12ac;
    r16 = [NSArray arrayWithObjects:(v29 - 0xe8) count:1];
    goto label_0x2a13a8;

label_0x2a1140: ;
    r17 = [giftsForUser objectForKeyedSubscript:@"hidden"];
    r18 = [(id)r17 boolValue];
    if ((r18 & 1)) goto label_0x2a1070;
    if (!r5) goto label_0x2a1070;
    r19 = [NSMutableArray new];
    r20 = [self rows];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (!r21) goto label_0x2a1284;

label_0x2a11c0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a11d0;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);
    r23 = [(*v8)[0] objectForKeyedSubscript:@"uid"];
    r24 = [(id)r23 isEqual:r2];
    if (!r24) goto label_0x2a1264;
    r25 = [(*v8)[0] objectForKeyedSubscript:@"recipientUID"];
    r26 = [(id)r25 length];
    if (!r26) goto label_0x2a1240;
    r27 = [(*v8)[0] objectForKeyedSubscript:@"recipientUID"];
    r28 = [(id)r27 isEqual:r5];
    if ((r28 & 1)) goto label_0x2a1248;
    goto label_0x2a1268;

label_0x2a1248: ;
    r29 = [(*v8)[0] objectForKeyedSubscript:@"ledgerKey"];
    r30 = [(id)r19 addObject:r29];
    if ((0 + 1) < r21) goto label_0x2a11c4;
    r31 = [(id)r20 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (r31) goto label_0x2a11c0;
    r32 = [self mergedGiftsForKeys:r19];
    goto label_0x2a13c8;

label_0x2a12ac: ;
    if (!(0 + 1)) goto label_0x2a13c0;
    r33 = [NSMutableArray new];
    r34 = [@"recipientUID" rows];
    r35 = [(id)r34 countByEnumeratingWithState:&local_0x40 objects:&local_0xc8 count:16];
    if (!r35) goto label_0x2a1398;

label_0x2a1300: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a1310;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r34);

label_0x2a1310: ;
    r37 = [v8[0] objectForKeyedSubscript:@"uid"];
    r38 = [(id)r37 isEqual:r2];
    if (!r38) goto label_0x2a1374;
    r39 = [v8[0] objectForKeyedSubscript:@"recipientUID"];
    r40 = [(id)r39 length];
    if (r40) goto label_0x2a1378;
    r41 = [v8[0] objectForKeyedSubscript:@"ledgerKey"];
    r42 = [(id)r33 addObject:r41];
    if ((0 + 1) < r35) goto label_0x2a1304;
    r43 = [(id)r34 countByEnumeratingWithState:&local_0x40 objects:&local_0xc8 count:16];
    if (r43) goto label_0x2a1300;
    r44 = [(id)r43 mergedGiftsForKeys:@selector(iconOnlyMode)];
    goto label_0x2a13c4;
    if ((*stack_chk_guard) != v8) goto label_0x2a13ec;
    return NSArray0__struct;

label_0x2a13ec: ;

label_0x2a1050: ;
label_0x2a11c4: ;
label_0x2a11d0: ;
label_0x2a1240: ;
label_0x2a1264: ;
label_0x2a1268: ;
label_0x2a1284: ;
label_0x2a1304: ;
label_0x2a1374: ;
label_0x2a1378: ;
label_0x2a1398: ;
label_0x2a13a8: ;
label_0x2a13c0: ;
label_0x2a13c4: ;
label_0x2a13c8: ;
    return (id)DYVal();
}

// [0x2a13f0..0x2a13f4]
- (id)startedAt {
    return self->_startedAt;
}

// [0x2a13f4..0x2a1410]
- (void)setStartedAt:(id)startedAt {
    self->_startedAt = startedAt;
    return;
}

// [0x2a1410..0x2a1414]
- (id)updated {
    return self->_updated;
}

// [0x2a1414..0x2a1430]
- (void)setUpdated:(id)updated {
    self->_updated = updated;
    return;
}

// [0x2a1430..0x2a1434]
- (BOOL)incomplete {
    return self->_incomplete;
}

// [0x2a1434..0x2a1438]
- (void)setIncomplete:(BOOL)incomplete {
    self->_incomplete = incomplete;
    return;
}

// [0x2a1438..0x2a143c]
- (id)room {
    return self->_room;
}

// [0x2a143c..0x2a1440]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x2a1440..0x2a1444]
- (id)users {
    return self->_users;
}

// [0x2a1444..0x2a1460]
- (void)setUsers:(id)users {
    self->_users = users;
    return;
}

// [0x2a1460..0x2a1464]
- (id)groups {
    return self->_groups;
}

// [0x2a1464..0x2a1480]
- (void)setGroups:(id)groups {
    self->_groups = groups;
    return;
}

// [0x2a1480..0x2a1484]
- (id)cachedRows {
    return self->_cachedRows;
}

// [0x2a1484..0x2a1488]
- (void)setCachedRows:(id)cachedRows {
    self->_cachedRows = cachedRows;
    return;
}

// [0x2a1488..0x2a148c]
- (id)cachedSenders {
    return self->_cachedSenders;
}

// [0x2a148c..0x2a1490]
- (void)setCachedSenders:(id)cachedSenders {
    self->_cachedSenders = cachedSenders;
    return;
}

// [0x2a1490..0x2a14c0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
