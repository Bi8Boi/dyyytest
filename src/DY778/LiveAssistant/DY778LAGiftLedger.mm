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
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"giftID");
    r2 = hook_or_fn_0x2a18cc(r1, arg1, @"giftID", arg3);
    r3 = DYMsg(r2, @selector(isEqual:), arg0[0x20]);
    return r3;
}

// [0x29ea84..0x29ea88]
DYVal hook_or_fn_0x29ea84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(displayChanged:), arg2);
}

// [0x29ea88..0x29eab4]
DYVal hook_or_fn_0x29ea88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(table));
    r2 = DYMsg(r1, @selector(reloadData));
    return r1;
}

// [0x2a14c0..0x2a1564] // GlobalBlock struct @ 0x7456d0
DYVal __global_block_invoke_0x2a14c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"contribution");
    r2 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"contribution");
    r3 = hook_or_fn_0x2a1564(r1, r2, @"contribution", arg3);
    if (r3) goto label_0x2a1550;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"ledgerKey");
    r5 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"ledgerKey");
    r6 = DYMsg(r4, @selector(compare:), r5);
    return r6;

label_0x2a1550: ;
    return (DYVal)DYVal();
}

// [0x2a1564..0x2a15a0]
DYVal hook_or_fn_0x2a1564(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2a15a0(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2a15a0(arg1, arg1, arg2, arg3);
    return ((r2 >= r1) ? (r2 > r1) : 0);
}

// [0x2a15a0..0x2a15e0]
DYVal hook_or_fn_0x2a15a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x2a15cc;
    r2 = DYMsg(arg0, @selector(UTF8String));
    r3 = DYCallSDK(strtoull, r2, 0, 10, arg3);
    goto label_0x2a15d0;

label_0x2a15cc: ;
    return 0;

label_0x2a15d0: ;
    return (DYVal)DYVal();
}

// [0x2a15e0..0x2a1628]
DYVal hook_or_fn_0x2a15e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(((arg0 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(arg0)), @selector(allValues));
    r2 = DYMsg(r1, @selector(sortedArrayUsingComparator:), __global_block_0x2a1628);
    return r2;
}

// [0x2a1628..0x2a1714] // GlobalBlock struct @ 0x7456f0
DYVal __global_block_invoke_0x2a1628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"total");
    r2 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"total");
    r3 = hook_or_fn_0x2a1564(r1, r2, @"total", arg3);
    if (!r3) goto label_0x2a1698;
    if (!r3) goto label_0x2a16d4;
    return r3;

label_0x2a1698: ;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"count");
    r5 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"count");
    r6 = hook_or_fn_0x2a1564(r4, r5, @"count");
    if (r6) goto label_0x2a1684;

label_0x2a16d4: ;
    r7 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"giftID");
    r8 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"giftID");
    r9 = DYMsg(r7, @selector(compare:options:), r8, 64);
    goto label_0x2a1684;

label_0x2a1684: ;
    return (DYVal)DYVal();
}

// [0x2a1714..0x2a17b8] // GlobalBlock struct @ 0x7456b0
DYVal __global_block_invoke_0x2a1714(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"contribution");
    r2 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"contribution");
    r3 = hook_or_fn_0x2a1564(r1, r2, @"contribution", arg3);
    if (r3) goto label_0x2a17a4;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"ledgerKey");
    r5 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"ledgerKey");
    r6 = DYMsg(r4, @selector(compare:), r5);
    return r6;

label_0x2a17a4: ;
    return (DYVal)DYVal();
}

// [0x2a17b8..0x2a1834] // Refs: NSNumber
DYVal hook_or_fn_0x2a17b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), arg1);
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), r1);
    r3 = DYMsg(r2, @selector(count));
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
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), arg1);
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), r1);
    r3 = DYMsg(r2, @selector(count));
    if (r3 != 1) goto label_0x2a18a0;
    r4 = hook_or_fn_0x2a5074(arg0, arg1, r1, v30);
    r5 = DYMsg(r4, @selector(length));
    return ((r5 > arg2) ? DYVal(@"" ) : DYVal(r4));

label_0x2a18a0: ;
    return (DYVal)DYVal();
}

// [0x2a18cc..0x2a1934] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x2a18cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x2a1920;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x2a1918;
    r5 = DYMsg(arg0, @selector(stringValue));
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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(NSDictionary0__struct));
}

// [0x2a1970..0x2a19ac] // Refs: NSArray
DYVal hook_or_fn_0x2a1970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(NSArray0__struct));
}

// [0x2a19ac..0x2a1ab4] // Refs: NSNumber
DYVal hook_or_fn_0x2a19ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2a1a04;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYMsg(kCFBooleanTrue, @selector(class));
    if (r3 == r4) goto label_0x2a1a34;
    r5 = DYMsg(arg0, @selector(objCType));
    if (!(*DYVal(r5))) goto label_0x2a1a38;
    if ((*DYVal(r5)) == 0x64) goto label_0x2a1a38;
    if ((*DYVal(r5)) == 0x66) goto label_0x2a1a38;

label_0x2a1a04: ;
    r6 = hook_or_fn_0x2a18cc(arg0);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x2a1a28;
    r8 = DYMsg(r6, @selector(length));
    if (r8 <= 20) goto label_0x2a1a48;
    goto label_0x2a1a38;
    return @"";

label_0x2a1a48: ;
    r9 = DYMsg(r6, @selector(length));
    if (0 >= r9) goto label_0x2a1a84;
    r10 = DYMsg(r6, @selector(characterAtIndex:), 0);
    if (r10 < 48) goto label_0x2a1a2c;
    r11 = DYMsg(r6, @selector(characterAtIndex:), 0);
    if (r11 <= 57) goto label_0x2a1a50;
    goto label_0x2a1a2c;
    r12 = DYMsg(r6, @selector(length));
    if (r12 != 20) goto label_0x2a1aa8;
    r13 = DYMsg(r6, @selector(compare:), @"18446744073709551615");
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
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2a1b18;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYMsg(kCFBooleanTrue, @selector(class));
    if (r3 == r4) goto label_0x2a1ba8;
    r5 = DYMsg(arg0, @selector(objCType));
    if (!(*DYVal(r5))) goto label_0x2a1c0c;
    if ((*DYVal(r5)) == 0x64) goto label_0x2a1c0c;
    if ((*DYVal(r5)) == 0x66) goto label_0x2a1c0c;

label_0x2a1b18: ;
    r6 = hook_or_fn_0x2a18cc(arg0);
    r7 = DYMsg(r6, @selector(hasPrefix:), @"-");
    if (!r7) goto label_0x2a1b58;
    r8 = DYMsg(r6, @selector(substringFromIndex:), 1);

label_0x2a1b58: ;
    r9 = hook_or_fn_0x2a19ac(r8);
    if (!r7) goto label_0x2a1b80;
    goto label_0x2a1b88;

label_0x2a1b80: ;
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x2a1ba0;
    r11 = DYMsg(r9, @selector(length));
    r12 = DYMsg(@"9223372036854775807", @selector(length));
    if (r11 <= r12) goto label_0x2a1bb0;
    goto label_0x2a1c04;
    goto label_0x2a1c0c;
    r13 = DYMsg(r9, @selector(length));
    r14 = DYMsg(@"", @selector(length));
    if (r13 != r14) goto label_0x2a1bd0;
    r15 = DYMsg(r9, @selector(compare:), @"");
    if (r15 == 1) goto label_0x2a1ba0;

label_0x2a1bd0: ;
    r16 = DYMsg(r6, @selector(UTF8String));
    r17 = DYCallSDK(strtoll, r16, 0, 10);
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r17);
    r19 = DYMsg(r18, @selector(stringValue));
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
    r2 = DYMsg(r1, @selector(length));
    if (0 >= r2) goto label_0x2a1c60;
    r3 = DYMsg(r1, @selector(characterAtIndex:), 0);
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
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"id_str");
    r3 = hook_or_fn_0x2a1c1c(r2, v30, @"id_str", arg3);
    if (!r3) goto label_0x2a1cdc;
    goto label_0x2a1d54;

label_0x2a1cdc: ;
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"id");
    r5 = hook_or_fn_0x2a1c1c(r4, @"id");
    if (!r5) goto label_0x2a1d18;
    goto label_0x2a1d4c;
    r6 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"uid");
    r7 = hook_or_fn_0x2a1c1c(r6, @"uid");
    r8 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"own_room");
    r9 = hook_or_fn_0x2a1934(r8, @"own_room");
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"room_ids_str");
    r11 = hook_or_fn_0x2a1970(r10, @"room_ids_str");
    r12 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"sec_uid");
    if (r12) goto label_0x2a1e10;
    r13 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"sec_user_id");

label_0x2a1e10: ;
    r14 = hook_or_fn_0x2a18cc(v8);
    r15 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"nickname");
    r16 = hook_or_fn_0x2a18cc(r15, @"nickname");
    r17 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"display_id");
    if (r17) goto label_0x2a1eac;
    r18 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"unique_id");

label_0x2a1eac: ;
    r19 = hook_or_fn_0x2a18cc();
    r20 = DYMsg(r11, @selector(firstObject));
    r21 = hook_or_fn_0x2a1c1c(r20);
    r22 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(orderedSet));
    r23 = DYMsg(@[@"avatar_thumb", @"avatar_medium", @"avatar_large"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (!r23) goto label_0x2a2158;

label_0x2a1f5c: ;

label_0x2a1f60: ;
    if ((*DYVal(v8)) == v9) goto label_0x2a1f78;
    r24 = DYCallSDK(objc_enumerationMutation, @[@"avatar_thumb", @"avatar_medium", @"avatar_large"]);

label_0x2a1f78: ;
    r25 = DYMsg(r1, @selector(objectForKeyedSubscript:), v8[0]);
    r26 = hook_or_fn_0x2a1934(r25, v8[0]);
    r27 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"url_list");
    r28 = hook_or_fn_0x2a1970(r27, @"url_list");
    r29 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x180, 16);
    if (!r29) goto label_0x2a2128;

label_0x2a1ff4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2a2004;
    r30 = DYCallSDK(objc_enumerationMutation, r28);

label_0x2a2004: ;
    r31 = DYMsg(objc_getClass("NSString"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r31);
    if (!(r32 & 1)) goto label_0x2a20d0;
    r33 = DYMsg(v8[0], @selector(length));
    if (r33 > 0x1000) goto label_0x2a20d0;
    r34 = DYMsg(r22, @selector(count));
    if (r34 > 11) goto label_0x2a20d0;
    r35 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), v8[0]);
    r36 = DYMsg(r35, @selector(scheme));
    r37 = DYMsg(r36, @selector(lowercaseString));
    r38 = DYMsg(r37, @selector(isEqual:), @"https");
    if (!r38) goto label_0x2a20c4;
    r39 = DYMsg(r35, @selector(host));
    r40 = DYMsg(r39, @selector(length));
    if (!r40) goto label_0x2a20b0;
    r41 = DYMsg(r35, @selector(user));
    if (!r41) goto label_0x2a20dc;
    goto label_0x2a20cc;
    if ((0 + 1) < r29) goto label_0x2a1ff8;
    goto label_0x2a2114;

label_0x2a20dc: ;
    r42 = DYMsg(r35, @selector(password));
    if (v8) goto label_0x2a20cc;
    r43 = DYMsg(r22, @selector(addObject:), v8[0]);
    goto label_0x2a20cc;

label_0x2a2114: ;
    r44 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x180, 16);
    if (r44) goto label_0x2a1ff4;
    if ((r37 + 1) < v8) goto label_0x2a1f60;
    r45 = DYMsg(@[@"avatar_thumb", @"avatar_medium", @"avatar_large"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, (v29 - 0xe0), 16);
    if (r45) goto label_0x2a1f5c;

label_0x2a2158: ;
    r46 = DYMsg(r22, @selector(array));
    r47 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"fans_club");
    r48 = hook_or_fn_0x2a1934(r47, @"fans_club");
    r49 = DYMsg(r48, @selector(objectForKeyedSubscript:), @"data");
    r50 = hook_or_fn_0x2a1934(r49, @"data");
    r51 = DYMsg(r50, @selector(objectForKeyedSubscript:), @"club_name");
    r52 = hook_or_fn_0x2a18cc(r51, @"club_name");
    r53 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x148, &local_0x110, 7);
    if (r17) goto label_0x2a224c;
    if (r12) goto label_0x2a226c;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2a2294;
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
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"dy778_rank_type");
    r3 = hook_or_fn_0x2a19ac(r2, v30, @"dy778_rank_type", arg3);
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"dy778_source");
    r5 = hook_or_fn_0x2a18cc(r4, v30, @"dy778_source", arg3);
    r6 = DYMsg(r3, @selector(length));
    if (!r6) goto label_0x2a233c;
    r7 = DYMsg(r3, @selector(isEqual:), @"3");
    if (!r7) goto label_0x2a35a0;
    r8 = DYMsg(r5, @selector(length));
    if (!r8) goto label_0x2a2354;
    r9 = DYMsg(@[@"popularity", @"popularity_rank", @"hour_detail", @"hot"], @selector(containsObject:), r5);
    if (!r9) goto label_0x2a35a0;

label_0x2a2354: ;
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r11 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r12 = hook_or_fn_0x2a1934(arg0);
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"data");
    r14 = hook_or_fn_0x2a1934(r13, @"data");
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"ranks");
    r16 = hook_or_fn_0x2a1970(r15, @"ranks");
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x190, 16);
    if (!r17) goto label_0x2a3584;

label_0x2a2418: ;

label_0x2a2420: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a2430;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x2a2430: ;
    r19 = hook_or_fn_0x2a1934(v8[0]);
    r20 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"user");
    if (r20) goto label_0x2a2474;
    r21 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"simple_user");

label_0x2a2474: ;
    r22 = hook_or_fn_0x2a1c74();
    r23 = DYMsg(r22, @selector(mutableCopy));
    if (r20) goto label_0x2a2498;
    r24 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"uid");
    r25 = DYMsg(r24, @selector(length));
    r26 = DYMsg(r23, @selector(objectForKeyedSubscript:), ((r25 == 0) ? DYVal(@"sec" ) : DYVal(@"uid")));
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x2a24ec;
    r28 = DYMsg(r11, @selector(containsObject:), r26);
    if (!(r28 & 1)) goto label_0x2a2508;

label_0x2a24f8: ;
    if ((0 + 1) < r17) goto label_0x2a2420;
    goto label_0x2a3570;

label_0x2a2508: ;
    r29 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r26, @"key");
    r30 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"rank");
    if (r30) goto label_0x2a2564;
    r31 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"index");

label_0x2a2564: ;
    r32 = hook_or_fn_0x2a19ac();
    r33 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r32, @"rank");
    if (r30) goto label_0x2a2590;
    r34 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"score_str");
    if (r34) goto label_0x2a25dc;
    r35 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"gap_description");

label_0x2a25dc: ;
    r36 = hook_or_fn_0x2a18cc();
    r37 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r36, @"popularity");
    if (r34) goto label_0x2a260c;
    r38 = DYMsg(r19, @selector(mutableCopy));
    r39 = DYMsg(r5, @selector(length));
    if (!r39) goto label_0x2a2638;
    goto label_0x2a2690;
    r40 = DYMsg(r19, @selector(objectForKeyedSubscript:), 0);
    r41 = hook_or_fn_0x2a18cc(r40, 0, @"popularity");
    r42 = DYMsg(r41, @selector(length));
    if (!r42) goto label_0x2a2684;
    r43 = DYMsg(r19, @selector(objectForKeyedSubscript:), 0);
    goto label_0x2a2690;

label_0x2a2684: ;

label_0x2a2690: ;
    r44 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), v2, @"dy778_source");
    if (!0) goto label_0x2a26ac;

label_0x2a26ac: ;
    if (r39) goto label_0x2a26b8;
    r45 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"dy778_source");
    r46 = hook_or_fn_0x2a18cc(r45, @"dy778_source");
    r47 = DYMsg(r46, @selector(length));
    if (r47) goto label_0x2a272c;
    r48 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"source");
    r49 = hook_or_fn_0x2a18cc(r48, @"source");
    r50 = DYMsg(r49, @selector(length));
    if (!r50) goto label_0x2a2744;
    r51 = DYMsg(@[@"popularity", @"popularity_rank", @"hour_detail", @"hot"], @selector(containsObject:), r49);
    if (!r51) goto label_0x2a27e0;

label_0x2a2744: ;
    r52 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"is_hidden");
    r53 = hook_or_fn_0x2a18cc(r52, @"is_hidden");
    r54 = DYMsg(r53, @selector(boolValue));
    if (!(r54 & 1)) goto label_0x2a278c;
    goto label_0x2a2b54;

label_0x2a278c: ;
    r55 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"score_str");
    r56 = hook_or_fn_0x2a18cc(r55, @"score_str");
    r57 = hook_or_fn_0x2b38d4(r56, @"score_str");
    if (!r57) goto label_0x2a27ec;
    goto label_0x2a282c;

label_0x2a27e0: ;
    goto label_0x2a2b54;

label_0x2a27ec: ;
    r58 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"gap_description");
    r59 = hook_or_fn_0x2a18cc(r58, @"gap_description");
    r60 = hook_or_fn_0x2b38d4(r59, @"gap_description");

label_0x2a282c: ;
    r61 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"score_desc");
    r62 = hook_or_fn_0x2a18cc(r61, @"score_desc");
    r63 = hook_or_fn_0x2b38d4(r62, @"score_desc");
    if (!r60) goto label_0x2a2920;
    r64 = DYMsg(r60, @selector(objectForKeyedSubscript:), @"kind");
    r65 = DYMsg(r64, @selector(isEqual:), @"floor");
    if (!r65) goto label_0x2a2934;
    if (!r63) goto label_0x2a2934;
    r66 = DYMsg(r63, @selector(objectForKeyedSubscript:), @"kind");
    r67 = DYMsg(r66, @selector(isEqual:), @"floor");
    if (!(r67 & 1)) goto label_0x2a28c4;
    goto label_0x2a2934;

label_0x2a28c4: ;
    r68 = DYMsg(r63, @selector(objectForKeyedSubscript:), @"value");
    r69 = hook_or_fn_0x2b3c84(r68, @"value");
    r70 = DYMsg(r60, @selector(objectForKeyedSubscript:), @"value");
    r71 = hook_or_fn_0x2b3c84(r70, @"value");
    if (r69 < r71) goto label_0x2a2938;

label_0x2a2920: ;

label_0x2a2938: ;
    r72 = DYMsg(r49, @selector(isEqual:), @"hot");
    r73 = DYMsg(((r72 != 0) ? DYVal(@[@"score"] ) : DYVal(@[@"exactly_score", @"score"])), @selector(countByEnumeratingWithState:objects:count:), &local_0x150, (v29 - 0xe0), 16);
    if (!r73) goto label_0x2a2ac4;

label_0x2a2984: ;

label_0x2a2988: ;
    if ((*DYVal(v8)) == g_data_0x7fc440) goto label_0x2a2998;
    r74 = DYCallSDK(objc_enumerationMutation, ((r72 != 0) ? DYVal(@[@"score"] ) : DYVal(@[@"exactly_score", @"score"])));

label_0x2a2998: ;
    r75 = DYMsg(r38, @selector(objectForKeyedSubscript:), v8[0]);
    r76 = hook_or_fn_0x2a19ac(r75, v8[0]);
    r77 = DYMsg(r76, @selector(length));
    if (!r77) goto label_0x2a2aa4;
    r78 = hook_or_fn_0x2b3c84(r76, v8[0]);
    if ((r72 & 1)) goto label_0x2a2ad4;
    r79 = DYMsg(v8[0], @selector(isEqual:), @"score");
    if (r79 < 0) goto label_0x2a2aa4;
    if (!((r63 == 0) ? DYVal(r60 ) : DYVal(r63))) goto label_0x2a2ad4;
    r80 = DYMsg(((r63 == 0) ? DYVal(r60 ) : DYVal(r63)), @selector(objectForKeyedSubscript:), @"value");
    r81 = hook_or_fn_0x2b3c84(r80, @"value");
    r82 = DYMsg(((r63 == 0) ? DYVal(r60 ) : DYVal(r63)), @selector(objectForKeyedSubscript:), @"kind");
    r83 = DYMsg(r82, @selector(isEqual:), @"floor");
    if (!r83) goto label_0x2a2a4c;
    if (r78 < r81) goto label_0x2a2aa4;
    r84 = DYMsg(((r63 == 0) ? DYVal(r60 ) : DYVal(r63)), @selector(objectForKeyedSubscript:), @"kind");
    r85 = DYMsg(r84, @selector(isEqual:), @"rounded");
    if (!(r85 & 1)) goto label_0x2a2ad0;
    r86 = DYMsg(((r63 == 0) ? DYVal(r60 ) : DYVal(r63)), @selector(objectForKeyedSubscript:), @"step");
    r87 = DYMsg(r86, @selector(unsignedIntegerValue));
    if (((r78 > r81) ? (r78 - r81) : (r81 - r78)) ls (r87 << 1)) goto label_0x2a2ad4;
    if ((0 + 1) < r73) goto label_0x2a2988;
    r88 = DYMsg(((r72 != 0) ? DYVal(@[@"score"] ) : DYVal(@[@"exactly_score", @"score"])), @selector(countByEnumeratingWithState:objects:count:), &local_0x150, (v29 - 0xe0), 16);
    if (r88) goto label_0x2a2984;
    goto label_0x2a2b2c;

label_0x2a2ad4: ;
    r89 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), r38);
    r90 = DYMsg(r89, @selector(stringValue));
    r91 = hook_or_fn_0x2b3ca4(@"exact", r90, @"人气", @"");
    r92 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), ((r91 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r91)), @"popularityReading");
    r93 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"room");
    r94 = hook_or_fn_0x2a1934(r93, r90, @"room", @"popularityReading");
    r95 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"stats");
    r96 = hook_or_fn_0x2a1934(r95, r90, @"stats", @"popularityReading");
    r97 = DYMsg(r96, @selector(count));
    if (r97) goto label_0x2a2c14;
    r98 = DYMsg(r94, @selector(objectForKeyedSubscript:), @"stats");
    r99 = hook_or_fn_0x2a1934(r98, r90, @"stats", @"popularityReading");

label_0x2a2c14: ;
    r100 = DYMsg(r99, @selector(objectForKeyedSubscript:), @"follow_count");
    if (r100) goto label_0x2a2c5c;
    r101 = DYMsg(r99, @selector(objectForKeyedSubscript:), @"followCount");

label_0x2a2c5c: ;
    r102 = hook_or_fn_0x2a19ac();
    if (r100) goto label_0x2a2c78;
    r103 = DYMsg(r102, @selector(length));
    if (!r103) goto label_0x2a2c94;
    r104 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r102, @"newFollowers");

label_0x2a2c94: ;
    r105 = DYMsg(r5, @selector(isEqual:), @"hot");
    if (!r105) goto label_0x2a2dbc;
    r106 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"user");
    if (r106) goto label_0x2a2cd8;
    r107 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"simple_user");

label_0x2a2cd8: ;
    r108 = hook_or_fn_0x2a1934();
    if (r106) goto label_0x2a2d00;
    r109 = DYMsg(r108, @selector(objectForKeyedSubscript:), @"id");
    r110 = hook_or_fn_0x2a1c1c(r109, @"id");
    r111 = DYMsg(r108, @selector(objectForKeyedSubscript:), @"id_str");
    r112 = hook_or_fn_0x2a1c1c(r111, @"id_str");
    if (!r110) goto label_0x2a2d64;
    if (!r112) goto label_0x2a2d64;
    r113 = DYMsg(r110, @selector(isEqual:), r112);
    if (!r113) goto label_0x2a2f60;

label_0x2a2d64: ;
    r114 = DYMsg(r94, @selector(objectForKeyedSubscript:), @"id_str");
    r115 = hook_or_fn_0x2a1c1c(r114, @"id_str");
    if (!r115) goto label_0x2a2dc4;
    goto label_0x2a2dfc;

label_0x2a2dbc: ;
    goto label_0x2a3344;

label_0x2a2dc4: ;
    r116 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"id");
    r117 = hook_or_fn_0x2a1c1c(r116, @"id");
    r118 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"id");
    r119 = hook_or_fn_0x2a1c1c(r118, @"id");
    r120 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"id_str");
    r121 = hook_or_fn_0x2a1c1c(r120, @"id_str");
    if (!r117) goto label_0x2a2f4c;
    if (!r119) goto label_0x2a2e7c;
    if (!r121) goto label_0x2a2e7c;
    r122 = DYMsg(r119, @selector(isEqual:), r121);
    if (!r122) goto label_0x2a2f80;

label_0x2a2e7c: ;
    r123 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"uid");
    r124 = DYMsg(r123, @selector(length));
    if (!r124) goto label_0x2a2f70;
    r125 = DYMsg(r94, @selector(objectForKeyedSubscript:), @"owner");
    r126 = hook_or_fn_0x2a1c74(r125, @"owner");
    r127 = DYMsg(r126, @selector(objectForKeyedSubscript:), @"uid");
    r128 = DYMsg(r127, @selector(length));
    if (!r128) goto label_0x2a2f94;
    r129 = DYMsg(r126, @selector(objectForKeyedSubscript:), @"uid");
    r130 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"uid");
    r131 = DYMsg(r129, @selector(isEqual:), r130);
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
    r132 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r117, @"room");
    r133 = DYMsg(r94, @selector(objectForKeyedSubscript:), @"user_count");
    r134 = hook_or_fn_0x2a19ac(r133, @"user_count", @"room");
    r135 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r134, @"online");
    r136 = DYMsg(r94, @selector(objectForKeyedSubscript:), @"stats");
    r137 = hook_or_fn_0x2a1934(r136, @"stats", @"online");
    r138 = DYMsg(r137, @selector(objectForKeyedSubscript:), @"total_user");
    r139 = hook_or_fn_0x2a19ac(r138, @"total_user", @"online");
    r140 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r139, @"total");
    r141 = DYMsg(r94, @selector(objectForKeyedSubscript:), @"like_count");
    r142 = hook_or_fn_0x2a19ac(r141, @"like_count", @"total");
    r143 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r142, @"likes");
    r144 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"uid");
    r145 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r144, @"roomOwnerUID");
    r146 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"sec");
    r147 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r146, @"roomOwnerSec");
    r148 = DYMsg(r94, @selector(objectForKeyedSubscript:), @"title");
    r149 = hook_or_fn_0x2a18cc(r148, @"title", @"roomOwnerSec");
    r150 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r149, @"title");
    r151 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), @"hot", @"source");
    r152 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"data");
    r153 = hook_or_fn_0x2a1934(r152, @"data", @"source");
    r154 = DYMsg(r153, @selector(objectForKeyedSubscript:), @"updated_at");
    r155 = hook_or_fn_0x2a19ac(r154, @"updated_at", @"source");
    r156 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r155, @"updated_at");
    r157 = DYMsg(r94, @selector(objectForKeyedSubscript:), @"status");
    if (!r157) goto label_0x2a3214;
    r158 = DYMsg(r94, @selector(objectForKeyedSubscript:), @"status");
    r159 = hook_or_fn_0x2a19ac(r158, @"status", @"updated_at");
    r160 = DYMsg(r159, @selector(isEqual:), @"2");
    r161 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r160);
    goto label_0x2a321c;

label_0x2a321c: ;
    r162 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), v2, @"live");
    if (!r157) goto label_0x2a3244;

label_0x2a3244: ;
    r163 = hook_or_fn_0x2a35d4((0 + 1), r94);
    r164 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"pkChecked");
    if (!r164) goto label_0x2a32ec;
    r165 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"updated_at");
    r166 = DYMsg(r165, @selector(length));
    if (!r166) goto label_0x2a32ec;
    r167 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"updated_at");
    r168 = DYMsg(r167, @selector(doubleValue));
    r169 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r170 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), r169, @"pkChecked");

label_0x2a3300: ;
    if (0) goto label_0x2a3530;
    r171 = DYMsg(r11, @selector(addObject:), r26);
    r172 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"contributor_count");
    r173 = hook_or_fn_0x2a19ac(r172, @"contributor_count");
    r174 = DYMsg(r173, @selector(length));
    if (!r174) goto label_0x2a3390;
    goto label_0x2a34f0;

label_0x2a3390: ;
    r175 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"contributor_text");
    r176 = hook_or_fn_0x2a18cc(r175, @"contributor_text");
    r177 = DYMsg(r176, @selector(length));
    if (!r177) goto label_0x2a33d8;
    goto label_0x2a34e8;

label_0x2a33d8: ;
    r178 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"^(?:已有)?[0-9]+(?:[.][0-9]+)?[万亿]?[+＋]?人(?:助力|已助力)$", 0, 0);
    r179 = DYMsg(r176, @selector(objectForKeyedSubscript:), @"tags");
    r180 = hook_or_fn_0x2a1970(r179, @"tags", 0);
    r181 = DYMsg(r180, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, (v29 - 0xe0), 16);
    if (!r181) goto label_0x2a34c4;

label_0x2a3448: ;

label_0x2a344c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a345c;
    r182 = DYCallSDK(objc_enumerationMutation, r180);

label_0x2a345c: ;
    r183 = hook_or_fn_0x2a18cc(v8[0]);
    r184 = DYMsg(r183, @selector(length));
    if (!r184) goto label_0x2a3498;
    r185 = DYMsg(r183, @selector(length));
    r186 = DYMsg(r178, @selector(firstMatchInString:options:range:), r183, 0, 0);
    if (r186) goto label_0x2a34bc;
    if ((0 + 1) < r181) goto label_0x2a344c;
    r187 = DYMsg(r180, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, (v29 - 0xe0), 16);
    if (r187) goto label_0x2a3448;

label_0x2a34bc: ;
    goto label_0x2a34cc;

label_0x2a34c4: ;
    r188 = DYMsg((0 + 1), @selector(setObject:forKeyedSubscript:), @"", @"help");
    r189 = DYMsg(r10, @selector(addObject:), (0 + 1));
    r190 = DYMsg(r10, @selector(count));
    if (((r190 == 0x64) ? DYVal(2 ) : DYVal(0)) == 3) goto label_0x2a3568;
    if (((r190 == 0x64) ? DYVal(2 ) : DYVal(0))) goto label_0x2a3584;
    goto label_0x2a24f8;
    goto label_0x2a24f8;

label_0x2a3570: ;
    r191 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x190, 16);
    if (r191) goto label_0x2a2418;
    goto label_0x2a35a8;
    if (stack_chk_guard != NSArray0__struct) goto label_0x2a35d0;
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
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"link_mic");
    r2 = hook_or_fn_0x2a1934(r1, arg1, @"link_mic", arg3);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"battle_settings");
    r4 = hook_or_fn_0x2a1934(r3, arg1, @"battle_settings", arg3);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"finished");
    r6 = hook_or_fn_0x2a18cc(r5, arg1, @"finished", arg3);
    r7 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"battle_id");
    r8 = hook_or_fn_0x2a1c1c(r7, arg1, @"battle_id", arg3);
    if (!r8) goto label_0x2a3874;
    r9 = DYMsg(@[@"0", @"1"], @selector(containsObject:), r6);
    if (!r9) goto label_0x2a3878;
    r10 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"start_time_ms");
    r11 = hook_or_fn_0x2a19ac(r10, arg1, @"start_time_ms", arg3);
    r12 = DYMsg(r11, @selector(UTF8String));
    r13 = DYCallSDK(strtoull, r12, 0, 10, arg3);
    r14 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"duration");
    r15 = hook_or_fn_0x2a19ac(r14, 0, @"duration", arg3);
    r16 = DYMsg(r15, @selector(UTF8String));
    r17 = DYCallSDK(strtoull, r16, 0, 10, arg3);
    if (!r13) goto label_0x2a3788;
    if ((r17 - 1) > 0x2a2) goto label_0x2a3788;
    r18 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r19 = DYMsg(r18, @selector(timeIntervalSince1970));

label_0x2a3788: ;
    r20 = DYMsg(r6, @selector(isEqual:), @"0");
    if (!(v27 & 1)) goto label_0x2a37b4;
    goto label_0x2a3804;

label_0x2a37b4: ;
    r21 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"live");
    if (!r21) goto label_0x2a37fc;
    r22 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"live");
    r23 = DYMsg(r22, @selector(boolValue));
    goto label_0x2a3804;

label_0x2a37fc: ;

label_0x2a3804: ;
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), v2);
    r25 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r24, @"pkActive");
    if (!0) goto label_0x2a3830;

label_0x2a3830: ;
    if ((v27 & 1)) goto label_0x2a3838;

label_0x2a3838: ;
    r26 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r27 = DYMsg(r26, @selector(timeIntervalSince1970));
    r28 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r29 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r28, @"pkChecked");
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
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"data");
    r3 = hook_or_fn_0x2a1934(r2, v30, @"data", arg3);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"data");
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"data", arg3);
    if (!(r6 & 1)) goto label_0x2a3950;
    r7 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"data");
    r8 = DYMsg(r7, @selector(firstObject));
    r9 = hook_or_fn_0x2a1934(r8, r5, @"data", arg3);
    goto label_0x2a3998;

label_0x2a3950: ;
    r10 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"room");
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"room");
    if (!(r12 & 1)) goto label_0x2a39a0;
    r13 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"room");
    r14 = DYMsg(r13, @selector(count));
    if (!r14) goto label_0x2a3db0;
    r15 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"status");
    r16 = hook_or_fn_0x2a19ac(r15, r11, @"status");
    r17 = DYMsg(r16, @selector(isEqual:), @"2");
    r18 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"owner");
    r19 = hook_or_fn_0x2a1c74(r18, r11, @"owner");
    r20 = DYMsg(r19, @selector(mutableCopy));
    r21 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"uid");
    r22 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r21, @"roomOwnerUID");
    r23 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"sec");
    r24 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r23, @"roomOwnerSec");
    r25 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"id_str");
    r26 = hook_or_fn_0x2a1c1c(r25, r11, @"id_str", @"roomOwnerSec");
    if (r26) goto label_0x2a3acc;
    r27 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"id");
    r28 = hook_or_fn_0x2a1c1c(r27, r11, @"id", @"roomOwnerSec");

label_0x2a3acc: ;
    r29 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), v2, @"room");
    if (r26) goto label_0x2a3ae4;
    r30 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r17);
    r31 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r30, @"live");
    r32 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"user_count");
    r33 = hook_or_fn_0x2a19ac(r32, @"user_count", @"live");
    r34 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"stats");
    r35 = hook_or_fn_0x2a1934(r34, @"stats", @"live");
    r36 = DYMsg(r33, @selector(length));
    if (r36) goto label_0x2a3bc4;
    r37 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"stats");
    r38 = hook_or_fn_0x2a1934(r37, @"stats", @"live");
    r39 = DYMsg(r38, @selector(objectForKeyedSubscript:), @"user_count");
    r40 = hook_or_fn_0x2a19ac(r39, @"user_count", @"live");

label_0x2a3bc4: ;
    r41 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r40, @"online");
    if (r36) goto label_0x2a3be8;
    r42 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"stats");
    r43 = hook_or_fn_0x2a1934(r42, @"stats", @"online");
    r44 = DYMsg(r43, @selector(objectForKeyedSubscript:), @"total_user");
    r45 = hook_or_fn_0x2a19ac(r44, @"total_user", @"online");
    r46 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r45, @"total");
    r47 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"follow_count");
    r48 = hook_or_fn_0x2a19ac(r47, @"follow_count", @"total");
    r49 = DYMsg(r48, @selector(length));
    if (!r49) goto label_0x2a3c98;
    r50 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r48, @"newFollowers");

label_0x2a3c98: ;
    r51 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"like_count");
    r52 = hook_or_fn_0x2a19ac(r51, @"like_count");
    r53 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r52, @"likes");
    r54 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"title");
    r55 = hook_or_fn_0x2a18cc(r54, @"title", @"likes");
    r56 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r55, @"title");
    r57 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"create_time");
    r58 = hook_or_fn_0x2a19ac(r57, @"create_time", @"title");
    r59 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r58, @"started");
    r60 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r61 = DYMsg(r60, @selector(timeIntervalSince1970));
    r62 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r63 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r62, @"checked");
    r64 = hook_or_fn_0x2a35d4(r20, r13, r62, @"checked");
    goto label_0x2a3e2c;

label_0x2a3db0: ;
    r65 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r66 = DYMsg(r65, @selector(timeIntervalSince1970));
    r67 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r68 = DYMsg(r48[0xc18], @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2a3e4c;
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
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"data");
    r3 = hook_or_fn_0x2a1934(r2, v30, @"data", arg3);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"ranks");
    r5 = hook_or_fn_0x2a1970(r4, v30, @"ranks", arg3);
    r6 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"rank_type");
    if (r6) goto label_0x2a3f10;
    r7 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"dy778_rank_type");

label_0x2a3f10: ;
    r8 = hook_or_fn_0x2a19ac(r7);
    r9 = DYMsg(@[@"18", @"22", @"30", @"34"], @selector(containsObject:), ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)));
    if (!(r9 & 1)) goto label_0x2a3f44;
    goto label_0x2a3f88;

label_0x2a3f44: ;
    r10 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"dy778_source");
    r11 = hook_or_fn_0x2a18cc(r10, @"dy778_source");
    r12 = DYMsg(r11, @selector(isEqual:), @"audience_rank");
    if (r6) goto label_0x2a3f94;
    if (!r12) goto label_0x2a40f0;
    r13 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r13) goto label_0x2a410c;

label_0x2a3fd8: ;
    if ((*DYVal(v8)) == (*DYVal(r12))) goto label_0x2a3fe8;
    r14 = DYCallSDK(objc_enumerationMutation, r5);

label_0x2a3fe8: ;
    r15 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r15);
    if (!(r16 & 1)) goto label_0x2a40d4;
    r17 = hook_or_fn_0x2a42bc(v8[0], r15);
    if ((r17 & 1)) goto label_0x2a40d4;
    r18 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"user");
    if (r18) goto label_0x2a4034;
    r19 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"simple_user");

label_0x2a4034: ;
    r20 = hook_or_fn_0x2a1934();
    r21 = hook_or_fn_0x2a42bc(r20);
    if (r18) goto label_0x2a4054;
    if ((r21 & 1)) goto label_0x2a40d4;
    r22 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"score");
    r23 = hook_or_fn_0x2a19ac(r22, @"score");
    r24 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"rank");
    r25 = hook_or_fn_0x2a1c1c(r24, @"rank");
    r26 = DYMsg(r23, @selector(length));
    if (!r26) goto label_0x2a40cc;
    if (!r25) goto label_0x2a40fc;
    r27 = DYMsg(r23, @selector(isEqual:), r25);
    if (!(r27 & 1)) goto label_0x2a40fc;
    if ((0 + 1) < r13) goto label_0x2a3fdc;
    r28 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r28) goto label_0x2a3fd8;
    goto label_0x2a4110;

label_0x2a40f0: ;
    goto label_0x2a4128;
    goto label_0x2a4114;

label_0x2a410c: ;

label_0x2a4110: ;

label_0x2a4114: ;
    r29 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r30 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xc0, 16);
    if (!r30) goto label_0x2a428c;

label_0x2a4154: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a4164;
    r31 = DYCallSDK(objc_enumerationMutation, r5);

label_0x2a4164: ;
    r32 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r33 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r32);
    if (!(r33 & 1)) goto label_0x2a4274;
    r34 = DYMsg(v8[0], @selector(mutableCopy));
    r35 = DYMsg(r34, @selector(removeObjectForKey:), @"source");
    r36 = DYMsg(r34, @selector(removeObjectForKey:), @"sourceLabel");
    if (!((0 <= 1) ? DYVal(0 ) : DYVal(1))) goto label_0x2a41ac;
    r37 = DYMsg(r34, @selector(removeObjectForKey:), @"score");
    r38 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r12);
    r39 = DYMsg(r34, @selector(setObject:forKeyedSubscript:), r38, @"dy778_audience_placeholder");
    r40 = DYMsg(r34, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, @"dy778_authenticated");
    r41 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb8, 1);
    r42 = hook_or_fn_0x2a4410(r41, r32, &local_0xb8, 1);
    r43 = DYMsg(r42, @selector(objectForKeyedSubscript:), @"uid");
    if (!r43) goto label_0x2a4264;
    r44 = DYMsg(r29, @selector(objectForKeyedSubscript:), r43);
    r45 = DYMsg(r29, @selector(setObject:forKeyedSubscript:), ((r44 == 0) ? r42 : @{@"hidden": @(0x0001f0)}), r43);
    if ((0 + 1) < r30) goto label_0x2a4158;
    r46 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xc0, 16);
    if (r46) goto label_0x2a4154;
    if (stack_chk_guard != @{@"hidden": @(0x0001f0)}) goto label_0x2a42b8;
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
    r1 = DYMsg(@[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"score_hidden", @"hide_score", @"is_anonymous"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x2a434c;

label_0x2a42f4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2a4304;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"score_hidden", @"hide_score", @"is_anonymous"]);
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r4 = hook_or_fn_0x2a18cc(r3, (*DYVal(v8))[0]);
    r5 = DYMsg(r4, @selector(boolValue));
    if ((r5 & 1)) goto label_0x2a4354;
    if ((0 + 1) < r1) goto label_0x2a42f8;
    r6 = DYMsg(@[@"is_hidden", @"isHidden", @"profile_hidden", @"profileHidden", @"score_hidden", @"hide_score", @"is_anonymous"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x2a42f4;

label_0x2a434c: ;
    goto label_0x2a4358;

label_0x2a4354: ;
    if (stack_chk_guard != v8) goto label_0x2a4370;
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
    r1 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"hidden");
    r2 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), @"隐身用户", @"name");
    r3 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), NSArray0__struct, @"avatarURLs");
    r4 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), @"", @"sec");
    r5 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), @"", @"handle");
    r6 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), @"", @"club");
    r7 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), @"未公开", @"contribution");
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
    r1 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r3 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2b0, 16);
    if (!r3) goto label_0x2a4a38;

label_0x2a449c: ;

label_0x2a44a0: ;
    if ((*DYVal(v8)) == g_data_0x7a3000) goto label_0x2a44b0;
    r4 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x2a44b0: ;
    r5 = hook_or_fn_0x2a1934(v8[0]);
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"user");
    if (r6) goto label_0x2a44fc;
    r7 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"simple_user");

label_0x2a44fc: ;
    r8 = hook_or_fn_0x2a1934();
    if (r6) goto label_0x2a4514;
    r9 = hook_or_fn_0x2a42bc(r5);
    if (!(r9 & 1)) goto label_0x2a4534;
    goto label_0x2a4540;

label_0x2a4534: ;
    r10 = hook_or_fn_0x2a42bc(r8);
    r11 = DYMsg(@[@"user_id_str", @"userIdStr", @"userID", @"user_id", @"userId", @"uid", @"data-uid", @"data-user-id"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x230, 16);
    if (!r11) goto label_0x2a45bc;

label_0x2a4558: ;

label_0x2a455c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2a456c;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"user_id_str", @"userIdStr", @"userID", @"user_id", @"userId", @"uid", @"data-uid", @"data-user-id"]);

label_0x2a456c: ;
    r13 = DYMsg(r5, @selector(objectForKeyedSubscript:), v8[0]);
    r14 = hook_or_fn_0x2a1c1c(r13, v8[0]);
    if (!r14) goto label_0x2a45a0;
    r15 = DYMsg(r1, @selector(addObject:), r14);
    if ((0 + 1) < r11) goto label_0x2a455c;
    r16 = DYMsg(@[@"user_id_str", @"userIdStr", @"userID", @"user_id", @"userId", @"uid", @"data-uid", @"data-user-id"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x230, 16);
    if (r16) goto label_0x2a4558;
    r17 = DYMsg(@[@"id_str", @"id", @"uid"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1b0, 16);
    if (!r17) goto label_0x2a4634;

label_0x2a45d4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2a45e4;
    r18 = DYCallSDK(objc_enumerationMutation, @[@"id_str", @"id", @"uid"]);

label_0x2a45e4: ;
    r19 = DYMsg(r8, @selector(objectForKeyedSubscript:), v8[0]);
    r20 = hook_or_fn_0x2a1c1c(r19, v8[0]);
    if (!r20) goto label_0x2a4618;
    r21 = DYMsg(r1, @selector(addObject:), r20);
    if ((0 + 1) < r17) goto label_0x2a45d8;
    r22 = DYMsg(@[@"id_str", @"id", @"uid"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1b0, 16);
    if (r22) goto label_0x2a45d4;
    r23 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"source");
    r24 = DYMsg(r23, @selector(isEqual:), @"pk_contribution");
    r25 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"dy778_audience_placeholder");
    r26 = hook_or_fn_0x2a18cc(r25, @"dy778_audience_placeholder", &local_0x1b0);
    r27 = DYMsg(r26, @selector(boolValue));
    r28 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"score_description");
    if (r28) goto label_0x2a46dc;
    r29 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"score_desc");

label_0x2a46dc: ;
    r30 = hook_or_fn_0x2a19ac(r29);
    if (r28) goto label_0x2a46f8;
    r31 = DYMsg(@[@"exactly_score", @"exactlyScore", @"score_str", @"scoreStr", @"contribution_score", @"contributionScore"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xe0), 16);
    if (!r31) goto label_0x2a47d8;

label_0x2a471c: ;

label_0x2a4720: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2a4738;
    r32 = DYCallSDK(objc_enumerationMutation, @[@"exactly_score", @"exactlyScore", @"score_str", @"scoreStr", @"contribution_score", @"contributionScore"]);

label_0x2a4738: ;
    r33 = DYMsg(r5, @selector(objectForKeyedSubscript:), v8[0]);
    if (!(r24 & 1)) goto label_0x2a4770;
    r34 = hook_or_fn_0x2a1ab4(r33, v8[0]);
    goto label_0x2a4780;

label_0x2a4770: ;
    r35 = hook_or_fn_0x2a19ac(r33);
    r36 = DYMsg(r35, @selector(length));
    if (!r36) goto label_0x2a47b4;
    if (!r27) goto label_0x2a480c;
    r37 = DYMsg(r35, @selector(UTF8String));
    r38 = DYCallSDK(strtoull, r37, 0, 10);
    if (r38 > 1) goto label_0x2a480c;
    r39 = DYMsg(r35, @selector(isEqual:), r30);
    if ((r39 & 1)) goto label_0x2a480c;
    if ((0 + 1) < r31) goto label_0x2a4720;
    r40 = DYMsg(@[@"exactly_score", @"exactlyScore", @"score_str", @"scoreStr", @"contribution_score", @"contributionScore"], @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xe0), 16);
    if (r40) goto label_0x2a471c;

label_0x2a47d8: ;
    r41 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"score");
    if (!(r24 & 1)) goto label_0x2a4814;
    r42 = hook_or_fn_0x2a1ab4(r41, @"score");
    goto label_0x2a4824;
    goto label_0x2a4944;

label_0x2a4814: ;
    r43 = hook_or_fn_0x2a19ac(r41);

label_0x2a4824: ;
    if (!r27) goto label_0x2a4860;
    r44 = DYMsg(v0, @selector(length));
    if (!r44) goto label_0x2a4860;
    r45 = DYMsg(v0, @selector(UTF8String));
    r46 = DYCallSDK(strtoull, r45, 0, 10);
    if (r46 > 1) goto label_0x2a4860;
    r47 = DYMsg(v0, @selector(isEqual:), r30);
    if (!r47) goto label_0x2a493c;
    r48 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"source");
    r49 = hook_or_fn_0x2a18cc(r48, 0, @"source");
    r50 = DYMsg(@[@"pk_contribution", @"room_contribution"], @selector(containsObject:), r49);
    r51 = DYMsg(v0, @selector(length));
    if (!r51) goto label_0x2a4930;
    if ((r50 & 1)) goto label_0x2a4924;
    r52 = DYMsg(v0, @selector(UTF8String));
    r53 = DYCallSDK(strtoull, r52, 0, 10);
    if (r53 > 1) goto label_0x2a4924;
    r54 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"score_description");
    if (r54) goto label_0x2a48f4;
    r55 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"score_desc");

label_0x2a48f4: ;
    r56 = hook_or_fn_0x2a19ac(r55);
    r57 = DYMsg(v0, @selector(isEqual:), r56);
    if (r54) goto label_0x2a4918;
    if (!r57) goto label_0x2a493c;
    goto label_0x2a4940;

label_0x2a4930: ;
    goto label_0x2a4940;

label_0x2a493c: ;
    if (!0) goto label_0x2a49ec;
    r58 = DYMsg(r2, @selector(addObject:), 0);
    r59 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"source");
    r60 = hook_or_fn_0x2a18cc(r59, @"source");
    r61 = DYMsg(r60, @selector(length));
    if (!r61) goto label_0x2a49ec;
    r62 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"source");
    r63 = hook_or_fn_0x2a18cc(r62, @"source");
    r64 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"sourceLabel");
    r65 = hook_or_fn_0x2a18cc(r64, @"sourceLabel");

label_0x2a49ec: ;
    if ((0 + 1) < r3) goto label_0x2a44a0;
    r66 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2b0, 16);
    if (r66) goto label_0x2a449c;
    goto label_0x2a4a4c;

label_0x2a4a38: ;
    r67 = DYMsg(r1, @selector(count));
    if (r67 != 1) goto label_0x2a4aac;
    r68 = DYMsg(r1, @selector(anyObject));
    if (!(0 & 1)) goto label_0x2a4ab4;
    goto label_0x2a4ac0;

label_0x2a4aac: ;
    goto label_0x2a4b5c;
    r69 = DYMsg(r2, @selector(count));

label_0x2a4ac0: ;
    r70 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), v2);
    if ((0 & 1)) goto label_0x2a4b18;
    r71 = DYMsg(r2, @selector(count));
    if (r71 != 1) goto label_0x2a4b18;
    r72 = DYMsg(r2, @selector(anyObject));
    goto label_0x2a4b20;

label_0x2a4b18: ;

label_0x2a4b20: ;
    r73 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x188, &local_0x160, 5);
    if (!0) goto label_0x2a4b54;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2a4b88;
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
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"data");
    r2 = hook_or_fn_0x2a1934(r1, arg1, @"data", arg3);
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"status_code");
    r4 = hook_or_fn_0x2a19ac(r3, arg1, @"status_code", arg3);
    r5 = DYMsg(r4, @selector(isEqual:), @"0");
    if (!r5) goto label_0x2a4d60;
    r6 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"ranks");
    r7 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"ranks", arg3);
    if (!(r8 & 1)) goto label_0x2a4d5c;
    r9 = DYMsg(arg1, @selector(length));
    if (!r9) goto label_0x2a4d68;
    r10 = DYMsg(@[@"room_id", @"room_id_str"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r10) goto label_0x2a4ce4;

label_0x2a4c54: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a4c6c;
    r11 = DYCallSDK(objc_enumerationMutation, @[@"room_id", @"room_id_str"]);

label_0x2a4c6c: ;
    r12 = DYMsg(r2, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r12) goto label_0x2a4cc4;
    r13 = DYMsg(r2, @selector(objectForKeyedSubscript:), v8[0]);
    r14 = hook_or_fn_0x2a1c1c(r13, v8[0]);
    r15 = DYMsg(r14, @selector(isEqual:), arg1);
    if (!r15) goto label_0x2a4d68;
    if ((0 + 1) < r10) goto label_0x2a4c58;
    r16 = DYMsg(@[@"room_id", @"room_id_str"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r16) goto label_0x2a4c54;

label_0x2a4ce4: ;
    r17 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"rank_type");
    if (r17) goto label_0x2a4d20;
    r18 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"dy778_rank_type");

label_0x2a4d20: ;
    r19 = hook_or_fn_0x2a19ac(r18);
    if (r17) goto label_0x2a4d3c;
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x2a4d8c;
    r21 = DYMsg(@[@"3", @"18", @"22", @"30", @"34"], @selector(containsObject:), r19);
    goto label_0x2a4d90;

label_0x2a4d68: ;
    if (stack_chk_guard != v8) goto label_0x2a4d98;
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
    r1 = DYMsg(objc_getClass("NSData"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2a4dcc;
    r3 = DYMsg(arg0, @selector(length));
    if (r3 <= 0x400000) goto label_0x2a4dd4;

label_0x2a4dcc: ;
    goto label_0x2a4f8c;
    r4 = DYMsg(arg0, @selector(bytes));
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r6 = DYMsg(arg0, @selector(length));
    if (0 >= r6) goto label_0x2a4f9c;
    if (!0x4e20) goto label_0x2a4f84;
    r7 = DYMsg(arg0, @selector(length));
    r8 = hook_or_fn_0x2a4fa8(r4, r7, &local_0x18, &local_0x10);
    if (!r8) goto label_0x2a4f84;
    if ((v26 + @selector(iconOnlyMode)) < 0x-fffffff8) goto label_0x2a4f84;
    if ((v26 + @selector(iconOnlyMode)) > 5) goto label_0x2a4f84;
    return ((0x2a4e60 + (DYVal(0x5c22d7)[(v26 + @selector(iconOnlyMode))] << 2)))(r8, r7, &local_0x18, &local_0x10);
    r9 = DYMsg(arg0, @selector(length));
    if ((((v26 + @selector(iconOnlyMode)) == 1) ? 8 : 4) hi (r9 - 0)) goto label_0x2a4f84;
    goto label_0x2a4f7c;
    r10 = DYMsg(arg0, @selector(length));
    r11 = hook_or_fn_0x2a4fa8(r4, r10, &local_0x18, &local_0x8);
    if (!r11) goto label_0x2a4f84;
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), &local_0x18);
    goto label_0x2a4f18;
    r13 = DYMsg(arg0, @selector(length));
    r14 = hook_or_fn_0x2a4fa8(r4, r13, &local_0x18, &local_0x8);
    if (!r14) goto label_0x2a4f84;
    r15 = DYMsg(arg0, @selector(length));
    if (@selector(iconOnlyMode) hi (r15 - (0 + (((v26 + @selector(iconOnlyMode)) == 1) ? 8 : 4)))) goto label_0x2a4f84;
    r16 = DYMsg(arg0, @selector(subdataWithRange:), (0 + (((v26 + @selector(iconOnlyMode)) == 1) ? 8 : 4)));

label_0x2a4f18: ;
    r17 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), v2);
    r18 = DYMsg(r5, @selector(objectForKeyedSubscript:), r17);
    if (r18) goto label_0x2a4f54;
    r19 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r20 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r19, r17);
    r21 = DYMsg(r5, @selector(objectForKeyedSubscript:), r17);
    r22 = DYMsg(r21, @selector(addObject:), r16);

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
    if (v9 > 0x45) goto label_0x2a4ff8;
    if ((*DYVal(v2)) >= v1) goto label_0x2a4ff8;
    *v2 = ((*DYVal(v2)) + 1);
    if (v9 > 63) goto label_0x2a4ff8;
    if (((v0[(*DYVal(v2))] >> 7) & 1)) goto label_0x2a4fb0;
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
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), arg1);
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), r1);
    r3 = DYMsg(r2, @selector(firstObject));
    r4 = DYMsg(objc_getClass("NSData"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, r1, arg3);
    return ((cond != 0) ? DYVal(r3 ) : DYVal(0));
}

// [0x2a5074..0x2a50d0] // Refs: NSString
DYVal hook_or_fn_0x2a5074(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2a4ffc(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2a50c0;
    r2 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), r1, 4);
    return ((r2 == 0) ? DYVal(@"" ) : DYVal(r2));

label_0x2a50c0: ;
    return (DYVal)DYVal();
}

// [0x2a50d0..0x2a517c] // Refs: NSData, NSNumber
DYVal hook_or_fn_0x2a50d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), arg1);
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), r1);
    r3 = DYMsg(r2, @selector(firstObject));
    r4 = DYMsg(objc_getClass("NSData"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, r1, arg3);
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
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), arg1);
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), r1);
    r3 = DYMsg(r2, @selector(firstObject));
    r4 = DYMsg(objc_getClass("NSData"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, r1, arg3);
    if (!(r5 & 1)) goto label_0x2a5208;
    r6 = hook_or_fn_0x2a5074(arg0, arg1, r1, arg3);
    r7 = hook_or_fn_0x2a1ab4(r6, arg1, r1, arg3);
    goto label_0x2a525c;

label_0x2a5208: ;
    r8 = hook_or_fn_0x2a19ac(r3);
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x2a5258;
    r10 = DYMsg(r8, @selector(UTF8String));
    r11 = DYCallSDK(strtoull, r10, 0, 10);
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r11);
    r13 = DYMsg(r12, @selector(stringValue));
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
    r6 = DYMsg(r5, @selector(isEqual:), arg1);
    if (!r6) goto label_0x2a536c;
    r7 = hook_or_fn_0x2a50d0(r3, 4, arg1, arg3);
    r8 = hook_or_fn_0x2a1c1c(r7, 4, arg1, arg3);
    if (!r8) goto label_0x2a5364;
    r9 = DYMsg(r8, @selector(UTF8String));
    r10 = DYCallSDK(strtoull, r9, 0, 10, arg3);
    if (((r10 < 0x174876e800) ? DYVal(1000 ) : DYVal(r10)) >= (*DYVal(arg2))) goto label_0x2a5374;

label_0x2a5364: ;
    goto label_0x2a5698;

label_0x2a536c: ;
    goto label_0x2a569c;

label_0x2a5374: ;
    r11 = DYMsg(r1, @selector(objectForKeyedSubscript:), 0x801b40);
    r12 = hook_or_fn_0x2a1970(r11, 0x801b40);
    r13 = hook_or_fn_0x2a56c4(r12, 0, ((r10 < 0x174876e800) ? DYVal(1000 ) : DYVal(r10)));
    if (!arg3) goto label_0x2a5408;
    r14 = DYMsg(r1, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r15 = hook_or_fn_0x2a1970(r14, 0, @(9007199261256542));
    r16 = hook_or_fn_0x2a56c4(r15, 1, ((r10 < 0x174876e800) ? DYVal(1000 ) : DYVal(r10)));
    goto label_0x2a540c;

label_0x2a5408: ;

label_0x2a540c: ;
    if (!v8) goto label_0x2a5434;
    r17 = DYMsg(r13, @selector(mutableCopy));
    if (!r17) goto label_0x2a543c;
    goto label_0x2a5444;

label_0x2a5434: ;
    goto label_0x2a568c;
    r18 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r19 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (!r19) goto label_0x2a5678;

label_0x2a5478: ;

label_0x2a547c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a548c;
    r20 = DYCallSDK(objc_enumerationMutation, 0);

label_0x2a548c: ;
    r21 = DYMsg(0, @selector(objectForKeyedSubscript:), v8[0]);
    r22 = DYMsg(r13, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r22) goto label_0x2a54ec;
    r23 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"hidden");
    r24 = DYMsg(r23, @selector(boolValue));
    if (!(r24 & 1)) goto label_0x2a54fc;
    goto label_0x2a564c;

label_0x2a54ec: ;
    if (r13) goto label_0x2a5650;
    r25 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), r21, v8[0]);
    goto label_0x2a5650;

label_0x2a54fc: ;
    r26 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"hidden");
    r27 = DYMsg(r26, @selector(boolValue));
    if (!r27) goto label_0x2a5554;
    r28 = DYMsg(r21, @selector(mutableCopy));
    r29 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"rank");
    r30 = DYMsg(r28, @selector(setObject:forKeyedSubscript:), r29, @"rank");
    goto label_0x2a5634;

label_0x2a5554: ;
    r31 = DYMsg(v0, @selector(objectForKeyedSubscript:), @"score");
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x2a55f4;
    r33 = DYMsg(r22, @selector(mutableCopy));
    r34 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"score");
    r35 = DYMsg(r34, @selector(length));
    if (!r35) goto label_0x2a55d4;
    r36 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"score");
    r37 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"score");
    r38 = DYMsg(r36, @selector(isEqual:), r37);
    if (!r38) goto label_0x2a5600;
    r39 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"score");
    goto label_0x2a5610;

label_0x2a55f4: ;
    goto label_0x2a5650;

label_0x2a5600: ;

label_0x2a5610: ;
    r40 = DYMsg(@"hidden", @selector(setObject:forKeyedSubscript:), v2, @"score");
    if (!0) goto label_0x2a5620;

label_0x2a5620: ;
    if (!r35) goto label_0x2a5630;

label_0x2a5630: ;

label_0x2a5634: ;
    r41 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), @"hidden", v8[0]);

label_0x2a564c: ;
    if ((0 + 1) < r19) goto label_0x2a547c;
    r42 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (r42) goto label_0x2a5478;
    *r19 = v9;
    if (stack_chk_guard != r19) goto label_0x2a56c0;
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
    r1 = DYMsg(arg0, @selector(count));
    if (!r1) goto label_0x2a5704;
    r2 = DYMsg(arg0, @selector(count));
    if (r2 <= 0x7d0) goto label_0x2a570c;

label_0x2a5704: ;
    goto label_0x2a5ef4;

label_0x2a570c: ;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r4 = DYMsg(arg0, @selector(count));
    if (0 >= r4) goto label_0x2a5d8c;
    r5 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), 0);
    r6 = hook_or_fn_0x2a4d9c(r5, 0);
    r7 = hook_or_fn_0x2a4ffc(r6, 1, 0);
    r8 = hook_or_fn_0x2a5f18(r7, 1, 0);
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"uid");
    r10 = DYMsg(r6, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r11 = DYMsg(r10, @selector(firstObject));
    r12 = DYMsg(r6, @selector(objectForKeyedSubscript:), 0x801b40);
    r13 = DYMsg(r12, @selector(firstObject));
    r14 = DYMsg(objc_getClass("NSData"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r11, r14, 0x801b40);
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r11, r16, 0x801b40);
    if (!arg1) goto label_0x2a580c;
    goto label_0x2a5838;

label_0x2a580c: ;
    r18 = DYMsg(r6, @selector(objectForKeyedSubscript:), 0x801b70);
    r19 = DYMsg(r18, @selector(firstObject));

label_0x2a5838: ;
    r20 = DYMsg(r6, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r21 = DYMsg(r20, @selector(firstObject));
    if (!r9) goto label_0x2a5a14;
    r22 = DYMsg(r20, @selector(objectForKeyedSubscript:), r9);
    if (!r22) goto label_0x2a5888;
    goto label_0x2a5a80;

label_0x2a5888: ;
    r23 = DYMsg(r6, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r24 = DYMsg(r23, @selector(count));
    if (r24 != 1) goto label_0x2a5a80;
    r25 = DYMsg(r6, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r26 = DYMsg(r25, @selector(count));
    if (r26 <= 1) goto label_0x2a58d4;
    goto label_0x2a5968;

label_0x2a58d4: ;
    r27 = DYMsg(r6, @selector(objectForKeyedSubscript:), 0x801b40);
    r28 = DYMsg(r27, @selector(count));
    if (r28 > 1) goto label_0x2a5960;
    if (!r11) goto label_0x2a5924;
    r29 = DYMsg((*((arg1 != 0) ? objc_getClass("NSData") : objc_getClass("NSNumber"))), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r11, r29, 0x801b40);
    if (!(r30 & 1)) goto label_0x2a5960;

label_0x2a5924: ;
    if (!r13) goto label_0x2a5934;
    r31 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r13, r31);
    if (!(r32 & 1)) goto label_0x2a5960;

label_0x2a5934: ;
    if (!r19) goto label_0x2a5970;
    r33 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r19, r33);
    if (!(r34 & 1)) goto label_0x2a5960;
    r35 = DYMsg(r19, @selector(unsignedLongLongValue));
    if ((arg1 & 1)) goto label_0x2a5a04;
    if (r35 <= 1) goto label_0x2a5988;
    goto label_0x2a5a04;

label_0x2a5960: ;
    goto label_0x2a5a84;

label_0x2a5970: ;
    if (!(arg1 & 1)) goto label_0x2a5988;
    goto label_0x2a5a24;

label_0x2a5988: ;
    r36 = DYMsg(r6, @selector(objectForKeyedSubscript:), 0x801b70);
    r37 = DYMsg(r36, @selector(count));
    if (r37 <= 1) goto label_0x2a59b8;
    goto label_0x2a5a00;

label_0x2a59b8: ;
    r38 = DYMsg(r6, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r39 = DYMsg(r38, @selector(count));
    if (r39 <= 1) goto label_0x2a59e4;
    goto label_0x2a59fc;

label_0x2a59e4: ;
    if (!r21) goto label_0x2a59f8;
    r40 = DYMsg(objc_getClass("NSData"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r21, r40);
    goto label_0x2a59fc;

label_0x2a59f8: ;
    if (!(0 & 1)) goto label_0x2a5a1c;

label_0x2a5a14: ;
    goto label_0x2a5a88;

label_0x2a5a1c: ;
    if (!(arg1 & 1)) goto label_0x2a5a50;
    r42 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (0 + 1));
    r43 = DYMsg(r42, @selector(stringValue));
    goto label_0x2a5a64;

label_0x2a5a50: ;
    r44 = hook_or_fn_0x2a1c1c(r13);

label_0x2a5a64: ;
    if (!r44) goto label_0x2a5a80;
    r45 = DYMsg(r44, @selector(length));
    if (r45 > 4) goto label_0x2a5a80;
    r46 = DYMsg(r44, @selector(integerValue));
    if (r46 <= 0x7d0) goto label_0x2a5ab4;

label_0x2a5a80: ;

label_0x2a5a88: ;
    if ((0 & 1)) goto label_0x2a5730;
    goto label_0x2a5ee8;
    r47 = DYMsg(r19, @selector(boolValue));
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
    r53 = DYMsg(@"", @selector(length));
    if (!arg1) goto label_0x2a5bc8;
    r54 = DYMsg(v0, @selector(length));
    if (!r54) goto label_0x2a5bc8;
    r55 = hook_or_fn_0x2a19ac(v0);
    r56 = DYMsg(r55, @selector(length));
    if (r56) goto label_0x2a5bc4;
    r57 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"万亿千+＋");
    r58 = DYMsg(v0, @selector(rangeOfCharacterFromSet:), r57);

label_0x2a5bc8: ;
    r59 = DYMsg(v0, @selector(length));
    if (!r59) goto label_0x2a5c0c;
    r60 = DYMsg(v0, @selector(UTF8String));
    r61 = DYCallSDK(strtoull, r60, 0, 10);
    r62 = DYMsg(v0, @selector(isEqual:), r44);

label_0x2a5c0c: ;

label_0x2a5c10: ;
    r63 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v10);
    r64 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), arg2);
    if (!v10) goto label_0x2a5cec;
    goto label_0x2a5d28;

label_0x2a5cec: ;
    r65 = DYMsg(r8, @selector(objectForKeyedSubscript:), v2);
    r66 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"avatarURLs");

label_0x2a5d28: ;
    r67 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb0), (v29 - 0x100), 10);
    r68 = DYMsg(r67, @selector(mutableCopy));
    r69 = DYMsg(r68, @selector(setObject:forKeyedSubscript:), r68, r9);
    if ((r47 & 1)) goto label_0x2a5d78;
    goto label_0x2a5964;
    r70 = DYMsg(v0, @selector(allValues));
    r71 = DYMsg(r70, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xd0, 16);
    if (!r71) goto label_0x2a5ed0;

label_0x2a5df0: ;
    if ((*DYVal(v8)) == (*DYVal(r47))) goto label_0x2a5e00;
    r72 = DYCallSDK(objc_enumerationMutation, r70);

label_0x2a5e00: ;
    r73 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"rawScore");
    r74 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"explicitScore");
    r75 = DYMsg(r74, @selector(length));
    if (!r75) goto label_0x2a5e64;
    r76 = DYMsg(r74, @selector(UTF8String));
    r77 = DYCallSDK(strtoull, r76, 0, 10);
    if (r77 > 1) goto label_0x2a5e80;
    if (((v9 == 1) & 1)) goto label_0x2a5e78;
    r78 = DYMsg(r73, @selector(isEqual:), r74);
    if (!r78) goto label_0x2a5e78;
    goto label_0x2a5e80;
    goto label_0x2a5e80;

label_0x2a5e78: ;

label_0x2a5e80: ;
    r79 = DYMsg(v8[0], @selector(setObject:forKeyedSubscript:), v2, @"score");
    r80 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"score");
    r81 = DYMsg(r80, @selector(length));
    r82 = DYMsg(v8[0], @selector(removeObjectForKey:), @"rawScore");
    r83 = DYMsg(v8[0], @selector(removeObjectForKey:), @"explicitScore");
    if ((0 + 1) < r71) goto label_0x2a5df4;
    r84 = DYMsg(r70, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xd0, 16);
    if (r84) goto label_0x2a5df0;
    goto label_0x2a5ef0;

label_0x2a5ee8: ;
    if (stack_chk_guard != v8) goto label_0x2a5f14;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAGiftLedger")), @selector(init));
    if (!r1) goto label_0x29eb34;
    r2 = hook_or_fn_0x2a1c1c(room, @selector(init), room);
    *(r1 + 0x20) = r2;
    r3 = DYMsg(objc_getClass("NSDate"), @selector(date));
    *(r1 + 0x10) = r3;
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x28) = r4;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x30) = r5;
    return r1;

label_0x29eb34: ;
    return (id)DYVal();
}

// [0x29eb44..0x29eb4c]
- (void)markGap {
    DYMsg(self, @selector(setIncomplete:), 1);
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
    r3 = DYMsg(self, @selector(room));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x29eeb0;
    r5 = DYMsg(r2, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r6 = DYMsg(r5, @selector(count));
    if (r6 != 1) goto label_0x29eeac;
    r7 = DYMsg(r2, @selector(objectForKeyedSubscript:), 0x801a20);
    r8 = DYMsg(r7, @selector(count));
    if (r8 != 1) goto label_0x29eeb4;
    r9 = DYMsg(@[@(9007199261256542), @(0x801a50), @(0x801a20), @(9007199261256542), @(0x801a80), @(9007199261256542)], @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, (v29 - 0x100), 16);
    if (!r9) goto label_0x29ec80;

label_0x29ec2c: ;

label_0x29ec30: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x29ec40;
    r10 = DYCallSDK(objc_enumerationMutation, @[@(9007199261256542), @(0x801a50), @(0x801a20), @(9007199261256542), @(0x801a80), @(9007199261256542)]);

label_0x29ec40: ;
    r11 = DYMsg(r2, @selector(objectForKeyedSubscript:), v8[0]);
    r12 = DYMsg(r11, @selector(count));
    if (r12 >= 2) goto label_0x29eed8;
    if ((0 + 1) < r9) goto label_0x29ec30;
    r13 = DYMsg(@[@(9007199261256542), @(0x801a50), @(0x801a20), @(9007199261256542), @(0x801a80), @(9007199261256542)], @selector(countByEnumeratingWithState:objects:count:), &local_0x1d0, (v29 - 0x100), 16);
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
    r20 = DYMsg(r17, @selector(isEqual:), r19);
    if (!r20) goto label_0x29eee0;

label_0x29ed08: ;
    r21 = DYMsg(self, @selector(room));
    r22 = DYMsg(((r17 != 0) ? DYVal(r17 ) : DYVal(r19)), @selector(isEqual:), r21);
    if (!r22) goto label_0x29eee0;
    r23 = hook_or_fn_0x2a4ffc(r2, 7, r21);
    r24 = hook_or_fn_0x2a4d9c(r23, 7, r21);
    r25 = DYMsg(@[@(9007199261256542), @(0x801ab0), @(9007199261256542), @(0x801ae0)], @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x430, 16);
    if (!r25) goto label_0x29ede8;

label_0x29ed90: ;

label_0x29ed94: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x29eda4;
    r26 = DYCallSDK(objc_enumerationMutation, @[@(9007199261256542), @(0x801ab0), @(9007199261256542), @(0x801ae0)]);

label_0x29eda4: ;
    r27 = DYMsg(r24, @selector(objectForKeyedSubscript:), v8[0]);
    r28 = DYMsg(r27, @selector(count));
    if (r28 >= 2) goto label_0x29eee8;
    if ((0 + 1) < r25) goto label_0x29ed94;
    r29 = DYMsg(@[@(9007199261256542), @(0x801ab0), @(9007199261256542), @(0x801ae0)], @selector(countByEnumeratingWithState:objects:count:), &local_0x190, &local_0x430, 16);
    if (r29) goto label_0x29ed90;

label_0x29ede8: ;
    r30 = hook_or_fn_0x2a4ffc(r2, 7);
    r31 = hook_or_fn_0x2a5f18(r30, 7);
    r32 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"uid");
    r33 = DYMsg(r32, @selector(length));
    if (!r33) goto label_0x29eef4;
    r34 = hook_or_fn_0x2a17b8(r2, 2, @"uid");
    r35 = hook_or_fn_0x2a1c1c(r34, 2, @"uid");
    r36 = hook_or_fn_0x2a4ffc(r2, 15, @"uid");
    r37 = hook_or_fn_0x2a4d9c(r36, 15, @"uid");
    r38 = DYMsg(r2, @selector(objectForKeyedSubscript:), @(9007199261256542));
    if (!r38) goto label_0x29eefc;
    if (r37) goto label_0x29eefc;
    r39 = DYMsg(self, @selector(markGap));
    goto label_0x29f410;

label_0x29eeb4: ;
    if (stack_chk_guard != v8) goto label_0x29f7e8;
    return 0;
    r40 = DYMsg(0, @selector(markGap));
    goto label_0x29eeb4;

label_0x29eee0: ;
    goto label_0x29f42c;
    r41 = DYMsg(0, @selector(markGap));
    goto label_0x29f420;

label_0x29eef4: ;
    goto label_0x29f418;

label_0x29eefc: ;
    r42 = hook_or_fn_0x2a17b8(r37, 5);
    r43 = hook_or_fn_0x2a1c1c(r42, 5);
    if (!r35) goto label_0x29ef38;
    if (!r43) goto label_0x29ef38;
    r44 = DYMsg(r35, @selector(isEqual:), r43);
    if (!r44) goto label_0x29f028;

label_0x29ef38: ;
    if (!((r43 != 0) ? DYVal(r43 ) : DYVal(r35))) goto label_0x29f028;
    r45 = DYMsg(objc_getClass("DY778LAGiftLedger"), @selector(class));
    r46 = DYCallSDK(objc_sync_enter, r45);
    if (g_data_0x88bb80) goto label_0x29ef8c;
    g_data_0x88bb80 = @{@"11884": @[@"星光闪耀", @"9"], @"14206": @[@"穹顶之巅", @"30000"], @"15738": @[@"豪华跑车", @"1200"], @"165": @[@"棒棒糖", @"9"], @"168": @[@"撩一下", @"19"], @"2001": @[@"玫瑰", @"1"], @"2002": @[@"一杯大啤酒", @"2"], @"21063": @[@"大圣兔兔", @"299"], @"2110": @[@"一顶桂冠", @"10"], @"21155": @[@"鼓力全开", @"99"], @"3200": @[@"爱的纸鹤", @"99"], @"3773": @[@"热气球", @"520"], /* +7 more */};

label_0x29ef8c: ;
    r47 = DYCallSDK(objc_sync_exit, r45);
    r48 = DYMsg(g_data_0x88bb80, @selector(objectForKeyedSubscript:), ((r43 != 0) ? DYVal(r43 ) : DYVal(r35)));
    if (!r48) goto label_0x29f030;
    r49 = DYMsg(r48, @selector(objectAtIndexedSubscript:), 0);
    r50 = DYMsg(r48, @selector(objectAtIndexedSubscript:), 1);
    r51 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x70), (v29 - 0x80), 2);
    goto label_0x29f034;

label_0x29f028: ;
    goto label_0x29f40c;

label_0x29f030: ;

label_0x29f034: ;
    r52 = DYMsg(r37, @selector(objectForKeyedSubscript:), @(9007199261256542));
    if (!r52) goto label_0x29f080;
    r53 = hook_or_fn_0x2a17b8(r37, 12, @(9007199261256542));
    goto label_0x29f0a0;

label_0x29f080: ;
    r54 = DYMsg(0, @selector(objectForKeyedSubscript:), @"unit");
    r55 = DYMsg(r54, @selector(length));
    if (!r55) goto label_0x29f0c8;
    r56 = hook_or_fn_0x2a15a0(r54, @"unit");
    if (!v8) goto label_0x29f0d8;
    r57 = DYMsg(0, @selector(markGap));
    goto label_0x29f404;

label_0x29f0d8: ;
    r58 = DYMsg(r2, @selector(objectForKeyedSubscript:), 0x801a50);
    if (!r58) goto label_0x29f11c;
    r59 = hook_or_fn_0x2a17b8(r2, 5, 0x801a50);
    goto label_0x29f124;

label_0x29f11c: ;

label_0x29f124: ;
    r60 = hook_or_fn_0x2a15a0(@"1");
    r61 = DYMsg(@"1", @selector(length));
    if (!r61) goto label_0x29f1d8;
    if (r60 <= 0) goto label_0x29f1d8;
    r62 = hook_or_fn_0x2a17b8(r2, 11);
    r63 = hook_or_fn_0x2a1c1c(r62, 11);
    r64 = hook_or_fn_0x2a17b8(r15, 2);
    r65 = hook_or_fn_0x2a1c1c(r64, 2);
    if (!v8) goto label_0x29f1e8;
    if (r63) goto label_0x29f1f8;
    if (r60 < 2) goto label_0x29f1f8;
    r66 = DYMsg(0, @selector(markGap));
    goto label_0x29f3ec;
    r67 = DYMsg(0, @selector(markGap));
    goto label_0x29f3fc;
    r68 = DYMsg(0, @selector(markGap));
    goto label_0x29f3f4;

label_0x29f1f8: ;
    r69 = hook_or_fn_0x2a4ffc(r2, 8);
    r70 = hook_or_fn_0x2a5f18(r69, 8);
    r71 = DYMsg(r70, @selector(objectForKeyedSubscript:), @"uid");
    r72 = DYMsg(r2, @selector(objectForKeyedSubscript:), @(9007199261256542));
    if (!r72) goto label_0x29f288;
    r73 = DYMsg(((r71 == 0) ? DYVal(@"" ) : DYVal(r71)), @selector(length));
    if (!r73) goto label_0x29f3d4;

label_0x29f288: ;
    r74 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r75 = DYMsg(r2, @selector(objectForKeyedSubscript:), 0x801b10);
    r76 = hook_or_fn_0x2a1970(r75, 0x801b10);
    r77 = DYMsg(r76, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x3b0, 16);
    if (!r77) goto label_0x29f398;

label_0x29f2e8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x29f300;
    r78 = DYCallSDK(objc_enumerationMutation, r76);

label_0x29f300: ;
    r79 = DYMsg(objc_getClass("NSData"), @selector(class));
    r80 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r79);
    if (!(r80 & 1)) goto label_0x29f330;
    r81 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), v8[0], 4);
    goto label_0x29f340;

label_0x29f330: ;
    r82 = hook_or_fn_0x2a18cc(v8[0]);
    r83 = hook_or_fn_0x2a1c1c(r82);
    if (!r83) goto label_0x29f36c;
    r84 = DYMsg(r74, @selector(addObject:), r83);
    goto label_0x29f370;
    r85 = DYMsg(0, @selector(markGap));
    if (!r83) goto label_0x29f3c4;
    if ((0 + 1) < r77) goto label_0x29f2ec;
    r86 = DYMsg(r76, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x3b0, 16);
    if (r86) goto label_0x29f2e8;
    r87 = DYMsg(((r71 == 0) ? DYVal(@"" ) : DYVal(r71)), @selector(length));
    if (!r87) goto label_0x29f3ac;
    r88 = DYMsg(r74, @selector(addObject:), ((r71 == 0) ? DYVal(@"" ) : DYVal(r71)));

label_0x29f3ac: ;
    r89 = DYMsg(r74, @selector(count));
    if (r89 < 2) goto label_0x29f43c;
    r90 = DYMsg(0, @selector(markGap));
    goto label_0x29f3c8;

label_0x29f3c8: ;
    goto label_0x29f3dc;
    r91 = DYMsg(0, @selector(markGap));

label_0x29f3ec: ;
    goto label_0x29eeb8;

label_0x29f43c: ;
    r92 = DYMsg(r74, @selector(anyObject));
    r93 = DYMsg(r32, @selector(isEqual:), @"111111");
    if (!(r93 & 1)) goto label_0x29f48c;
    goto label_0x29f4b8;

label_0x29f48c: ;
    r94 = hook_or_fn_0x2a17b8(r24, 71);
    r95 = DYMsg(r94, @selector(isEqual:), @"1");

label_0x29f4b8: ;
    r96 = hook_or_fn_0x2a1834(r24, 46, 512);
    if (!r95) goto label_0x29f54c;
    r97 = DYMsg(r96, @selector(length));
    if (!r97) goto label_0x29f50c;
    r98 = DYMsg(@"anonymous-sec:", @selector(stringByAppendingString:), r96);
    goto label_0x29f538;
    r99 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"anonymous-group:%@:%@");

label_0x29f538: ;

label_0x29f54c: ;
    r100 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x390, 4);
    r101 = DYMsg(0, @selector(groups));
    r102 = DYMsg(r101, @selector(objectForKeyedSubscript:), r100);
    r103 = DYMsg(r102, @selector(objectForKeyedSubscript:), @"recipientUID");
    r104 = hook_or_fn_0x2a18cc(r103, @"recipientUID", 4);
    r105 = DYMsg(((r92 == 0) ? DYVal(@"" ) : DYVal(r92)), @selector(length));
    if (!r105) goto label_0x29f62c;
    r106 = DYMsg(r104, @selector(length));
    if (!r106) goto label_0x29f62c;
    r107 = DYMsg(((r92 == 0) ? DYVal(@"" ) : DYVal(r92)), @selector(isEqual:), r104);
    if (!(r107 & 1)) goto label_0x29f7dc;

label_0x29f62c: ;
    r108 = DYMsg(((r92 == 0) ? DYVal(@"" ) : DYVal(r92)), @selector(length));
    if (r108) goto label_0x29f648;
    r109 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@/%@");
    if (!r102) goto label_0x29f6ac;
    r110 = DYMsg(r102, @selector(objectForKeyedSubscript:), @"userKey");
    r111 = DYMsg(r110, @selector(isEqual:), r109);
    goto label_0x29f6b0;

label_0x29f6ac: ;

label_0x29f6b0: ;
    r112 = DYMsg(r102, @selector(objectForKeyedSubscript:), @"count");
    r113 = hook_or_fn_0x2a15a0(r112, @"count");
    if (!r102) goto label_0x29f704;
    r114 = DYMsg(r102, @selector(objectForKeyedSubscript:), @"unit");
    r115 = DYMsg(r114, @selector(isEqual:), r54);
    if (!(r115 & 1)) goto label_0x29f7d0;

label_0x29f704: ;
    if (!((r60 > r113) & 1)) goto label_0x29f7d4;
    r116 = DYMsg(0, @selector(users));
    r117 = DYMsg(r116, @selector(objectForKeyedSubscript:), r109);
    r118 = DYMsg(r117, @selector(objectForKeyedSubscript:), @"gifts");
    r119 = DYMsg(r118, @selector(objectForKeyedSubscript:), ((r43 != 0) ? DYVal(r43 ) : DYVal(r35)));
    if (r102) goto label_0x29f7b4;
    r120 = DYMsg(0, @selector(groups));
    r121 = DYMsg(r120, @selector(count));
    if (r102) goto label_0x29f814;

label_0x29f7b4: ;
    if (!r117) goto label_0x29f7ec;
    if (!r119) goto label_0x29f81c;
    goto label_0x29f86c;
    r122 = DYMsg(0, @selector(markGap));

label_0x29f7d4: ;
    goto label_0x29f8f4;
    r123 = DYMsg(0, @selector(markGap));
    goto label_0x29f8f8;

label_0x29f7e8: ;

label_0x29f7ec: ;
    r124 = DYMsg(0, @selector(users));
    r125 = DYMsg(r124, @selector(count));
    if (r125 < 0x7d0) goto label_0x29f820;
    if (r102) goto label_0x29f8e4;

label_0x29f814: ;
    goto label_0x29f8e0;

label_0x29f81c: ;
    goto label_0x29f834;

label_0x29f820: ;
    if (!r119) goto label_0x29f834;
    goto label_0x29f868;
    r126 = DYMsg(r117, @selector(objectForKeyedSubscript:), @"gifts");
    r127 = DYMsg(r126, @selector(count));
    if (r117) goto label_0x29f86c;

label_0x29f86c: ;
    if (!r102) goto label_0x29f87c;
    if (!(r127 > 0xff)) goto label_0x29f884;
    goto label_0x29f8e4;
    if (((r127 > 0xff) & 1)) goto label_0x29f8e4;

label_0x29f884: ;
    r128 = hook_or_fn_0x2a15a0(r54);
    if (0 != ((0 != 0) ? DYVal(0 ) : DYVal(r113))) goto label_0x29f8e4;
    r129 = DYMsg(r119, @selector(objectForKeyedSubscript:), @"count");
    r130 = hook_or_fn_0x2a15a0(r129, @"count");
    if (0 < ((0 != 0) ? DYVal(0 ) : DYVal(r113))) goto label_0x29f914;

label_0x29f8e0: ;
    r131 = DYMsg(0, @selector(markGap));
    goto label_0x29f3cc;

label_0x29f914: ;
    r132 = DYMsg(r119, @selector(objectForKeyedSubscript:), @"total");
    r133 = hook_or_fn_0x2a15a0(r132, @"total");
    if (0 < ((0 != 0) ? DYVal(0 ) : DYVal(r113))) goto label_0x29f954;
    goto label_0x29f984;

label_0x29f954: ;
    r134 = DYMsg(r117, @selector(objectForKeyedSubscript:), @"contribution");
    r135 = hook_or_fn_0x2a15a0(r134, @"contribution");
    if ((0 >= ((0 != 0) ? DYVal(0 ) : DYVal(r113)))) goto label_0x29f8e4;
    r136 = hook_or_fn_0x2a1834(r129, 16, 128);
    r137 = DYMsg(r136, @selector(length));
    if (r137) goto label_0x29f9f8;
    r138 = hook_or_fn_0x2a1834(r137, 2, 128);
    r139 = DYMsg(r138, @selector(hasPrefix:), @"送出");
    if (!r139) goto label_0x29f9f4;
    r140 = DYMsg(r138, @selector(substringFromIndex:), 2);
    goto label_0x29f9f8;

label_0x29f9f4: ;
    r141 = DYMsg(r138, @selector(length));
    if (!r141) goto label_0x29fa08;
    goto label_0x29fa60;

label_0x29fa08: ;
    r142 = DYMsg(0, @selector(objectForKeyedSubscript:), @"name");
    if (r142) goto label_0x29fa4c;
    r143 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"礼物 %@");
    if (r142) goto label_0x29fa5c;

label_0x29fa60: ;
    r144 = hook_or_fn_0x2a4ffc(1);
    r145 = hook_or_fn_0x2a6308(r144, 1);
    r146 = DYMsg(r145, @selector(count));
    if (r146) goto label_0x29fac8;
    r147 = hook_or_fn_0x2a4ffc(r146, 21);
    r148 = hook_or_fn_0x2a6308(r147, 21);

label_0x29fac8: ;
    r149 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), (r130 + (((r60 > r113) ? DYVal(r60 ) : DYVal(r113)) - ((0 != 0) ? DYVal(0 ) : DYVal(r113)))));
    r150 = DYMsg(r149, @selector(stringValue));
    r151 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), (r133 + r128));
    r152 = DYMsg(r151, @selector(stringValue));
    r153 = DYMsg(r148, @selector(count));
    if (r153) goto label_0x29fbb4;
    r154 = DYMsg(r119, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r155 = hook_or_fn_0x2a1970(r154, @"avatarURLs");

label_0x29fbb4: ;
    r156 = DYMsg(v0, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r157 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x358, &local_0x320, 7);
    r158 = DYMsg(r157, @selector(mutableCopy));
    if (r153) goto label_0x29fc34;
    if ((1 & 1)) goto label_0x29fc8c;
    r159 = DYMsg(r119, @selector(objectForKeyedSubscript:), @"unit");
    r160 = DYMsg(r159, @selector(isEqual:), r54);
    if ((r160 & 1)) goto label_0x29fc8c;
    r161 = DYMsg(r158, @selector(setObject:forKeyedSubscript:), @"", @"unit");
    r162 = DYMsg(r158, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"mixedPrice");

label_0x29fc8c: ;
    r163 = DYMsg(r119, @selector(objectForKeyedSubscript:), @"mixedPrice");
    r164 = DYMsg(r163, @selector(boolValue));
    if (!r164) goto label_0x29fccc;
    r165 = DYMsg(r158, @selector(setObject:forKeyedSubscript:), @"", @"unit");
    r166 = DYMsg(r158, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"mixedPrice");
    r167 = DYMsg(r117, @selector(objectForKeyedSubscript:), @"gifts");
    r168 = DYMsg(r167, @selector(mutableCopy));
    if (!r168) goto label_0x29fcf8;
    goto label_0x29fd08;
    r169 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r170 = DYMsg(r158, @selector(copy));
    r171 = DYMsg(r169, @selector(setObject:forKeyedSubscript:), r170, ((r43 != 0) ? DYVal(r43 ) : DYVal(r35)));
    r172 = DYMsg(r170, @selector(objectForKeyedSubscript:), @"name");
    r173 = hook_or_fn_0x2a18cc(r172, @"name", ((r43 != 0) ? DYVal(r43 ) : DYVal(r35)));
    r174 = DYMsg(r173, @selector(length));
    if (r174 < 0x81) goto label_0x29fd88;
    r175 = DYMsg(r173, @selector(substringToIndex:), 128);

label_0x29fd88: ;
    if (!(r95 & 1)) goto label_0x29fde8;
    goto label_0x29fe18;
    r176 = DYMsg(v0, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r177 = hook_or_fn_0x2a1970(r176, @"avatarURLs");

label_0x29fe18: ;
    r178 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r95);
    r179 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r95);
    r180 = DYMsg(r104, @selector(length));
    r181 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r180 != 0));
    r182 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), (r135 + 1));
    r183 = DYMsg(r182, @selector(stringValue));
    r184 = DYMsg(r169, @selector(copy));
    r185 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2b8, &local_0x250, 13);
    r186 = DYMsg(r185, @selector(mutableCopy));
    if ((r95 & 1)) goto label_0x2a0068;
    if (!r117) goto label_0x2a0068;
    r187 = DYMsg(r175, @selector(length));
    if (r187) goto label_0x29ffe8;
    r188 = DYMsg(r117, @selector(objectForKeyedSubscript:), @"name");
    r189 = DYMsg(r186, @selector(setObject:forKeyedSubscript:), r188, @"name");
    r190 = DYMsg(r186, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r191 = DYMsg(r190, @selector(count));
    if (r191) goto label_0x2a0034;
    r192 = DYMsg(r117, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r193 = DYMsg(r186, @selector(setObject:forKeyedSubscript:), r192, @"avatarURLs");
    r194 = DYMsg(r96, @selector(length));
    if (r194) goto label_0x2a0068;
    r195 = DYMsg(r117, @selector(objectForKeyedSubscript:), @"sec");
    r196 = DYMsg(r186, @selector(setObject:forKeyedSubscript:), r195, @"sec");

label_0x2a0068: ;
    if (!0) goto label_0x2a02f0;
    r197 = DYMsg(r102, @selector(objectForKeyedSubscript:), @"userKey");
    r198 = DYMsg(0, @selector(users));
    r199 = DYMsg(r198, @selector(objectForKeyedSubscript:), r197);
    r200 = DYMsg(r199, @selector(mutableCopy));
    r201 = DYMsg(r200, @selector(objectForKeyedSubscript:), @"gifts");
    r202 = DYMsg(r201, @selector(mutableCopy));
    r203 = DYMsg(r202, @selector(objectForKeyedSubscript:), ((r43 != 0) ? DYVal(r43 ) : DYVal(r35)));
    r204 = DYMsg(r203, @selector(mutableCopy));
    r205 = hook_or_fn_0x2a15a0(r54, ((r43 != 0) ? DYVal(r43 ) : DYVal(r35)));
    r206 = DYMsg(r204, @selector(objectForKeyedSubscript:), @"count");
    r207 = hook_or_fn_0x2a15a0(r206, @"count");
    r208 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), (r207 - r113));
    r209 = DYMsg(r208, @selector(stringValue));
    r210 = DYMsg(r204, @selector(setObject:forKeyedSubscript:), r209, @"count");
    r211 = DYMsg(r204, @selector(objectForKeyedSubscript:), @"total");
    r212 = hook_or_fn_0x2a15a0(r211, @"total", @"count");
    r213 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), (r212 - r95));
    r214 = DYMsg(r213, @selector(stringValue));
    r215 = DYMsg(r204, @selector(setObject:forKeyedSubscript:), r214, @"total");
    r216 = DYMsg(r200, @selector(objectForKeyedSubscript:), @"contribution");
    r217 = hook_or_fn_0x2a15a0(r216, @"contribution", @"total");
    r218 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), (r217 - r95));
    r219 = DYMsg(r218, @selector(stringValue));
    r220 = DYMsg(r200, @selector(setObject:forKeyedSubscript:), r219, @"contribution");
    if (r207 != r113) goto label_0x2a0254;
    r221 = DYMsg(r202, @selector(removeObjectForKey:), ((r43 != 0) ? DYVal(r43 ) : DYVal(r35)));
    goto label_0x2a0274;

label_0x2a0254: ;
    r222 = DYMsg(r204, @selector(copy));
    r223 = DYMsg(r202, @selector(setObject:forKeyedSubscript:), r222, ((r43 != 0) ? DYVal(r43 ) : DYVal(r35)));

label_0x2a0274: ;
    r224 = DYMsg(r202, @selector(copy));
    r225 = DYMsg(r200, @selector(setObject:forKeyedSubscript:), r224, @"gifts");
    r226 = DYMsg(r202, @selector(count));
    if (!r226) goto label_0x2a02c0;
    r227 = DYMsg(r200, @selector(copy));
    r228 = DYMsg(0, @selector(users));
    r229 = DYMsg(r228, @selector(setObject:forKeyedSubscript:), r227, r197);
    goto label_0x2a02dc;

label_0x2a02c0: ;
    r230 = DYMsg(0, @selector(users));
    r231 = DYMsg(r230, @selector(removeObjectForKey:), r197);

label_0x2a02f0: ;
    r232 = DYMsg(r186, @selector(copy));
    r233 = DYMsg(0, @selector(users));
    r234 = DYMsg(r233, @selector(setObject:forKeyedSubscript:), r232, r109);
    r235 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), ((r60 > r113) ? DYVal(r60 ) : DYVal(r113)));
    r236 = DYMsg(r235, @selector(stringValue));
    r237 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x230, &local_0x210, 4);
    r238 = DYMsg(0, @selector(groups));
    r239 = DYMsg(r238, @selector(setObject:forKeyedSubscript:), r237, r100);
    r240 = DYMsg(0, @selector(setCachedRows:), 0);
    r241 = DYMsg(0, @selector(setCachedSenders:), 0);
    r242 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r243 = DYMsg(0, @selector(setUpdated:), r242);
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
    r1 = DYMsg(self, @selector(cachedRows));
    if (!r1) goto label_0x2a046c;
    r2 = DYMsg(self, @selector(cachedRows));
    goto label_0x2a055c;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r4 = DYMsg(r2, @selector(users));
    r5 = DYMsg(r4, @selector(allValues));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r6) goto label_0x2a0520;

label_0x2a04ac: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a04bc;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg((*DYVal(v8))[0], @selector(mutableCopy));
    r9 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"gifts");
    r10 = hook_or_fn_0x2a15e0(r9, @"gifts");
    r11 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r10, @"gifts");
    r12 = DYMsg(r8, @selector(copy));
    r13 = DYMsg(r3, @selector(addObject:), r12);
    if ((0 + 1) < r6) goto label_0x2a04b0;
    r14 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r14) goto label_0x2a04ac;
    r15 = DYMsg(r3, @selector(sortedArrayUsingComparator:), __global_block_0x2a1714);
    r16 = DYMsg(r2, @selector(setCachedRows:), r15);
    r17 = DYMsg(r2, @selector(cachedRows));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2a0570;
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
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r2 = DYMsg(mergedGiftsForKeys, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r2) goto label_0x2a094c;

label_0x2a05d0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a05e0;
    r3 = DYCallSDK(objc_enumerationMutation, mergedGiftsForKeys);

label_0x2a05e0: ;
    r4 = DYMsg(self, @selector(users));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), v8[0]);
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"gifts");
    r7 = DYMsg(r6, @selector(allValues));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (!r8) goto label_0x2a0918;

label_0x2a0658: ;

label_0x2a065c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2a066c;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x2a066c: ;
    r10 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"giftID");
    r11 = DYMsg(r1, @selector(objectForKeyedSubscript:), r10);
    if (!r11) goto label_0x2a06f8;
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"count");
    r13 = hook_or_fn_0x2a15a0(r12, @"count");
    r14 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"count");
    r15 = hook_or_fn_0x2a15a0(r14, @"count");
    if ((*DYVal(v8)) < (*DYVal(v8))) goto label_0x2a0700;
    goto label_0x2a0750;
    r16 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), v8[0], 1);
    goto label_0x2a08c0;

label_0x2a0700: ;
    r17 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"total");
    r18 = hook_or_fn_0x2a15a0(r17, @"total");
    r19 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"total");
    r20 = hook_or_fn_0x2a15a0(r19, @"total");
    if ((((*DYVal(v8)) >= (*DYVal(v8))) & 1)) goto label_0x2a0968;
    r21 = DYMsg(v8[0], @selector(mutableCopy));
    r22 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), (r13 + r15));
    r23 = DYMsg(r22, @selector(stringValue));
    r24 = DYMsg(r21, @selector(setObject:forKeyedSubscript:), r23, @"count");
    r25 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), (r18 + r20));
    r26 = DYMsg(r25, @selector(stringValue));
    r27 = DYMsg(r21, @selector(setObject:forKeyedSubscript:), r26, @"total");
    r28 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"unit");
    r29 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"unit");
    r30 = DYMsg(r28, @selector(isEqual:), r29);
    if (!r30) goto label_0x2a0838;
    r31 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"mixedPrice");
    r32 = DYMsg(r31, @selector(boolValue));
    if (!(r32 & 1)) goto label_0x2a08dc;

label_0x2a0840: ;
    r33 = DYMsg(r21, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"mixedPrice");
    r34 = DYMsg(r21, @selector(setObject:forKeyedSubscript:), @"", @"unit");

label_0x2a0858: ;
    r35 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"avatarURLs");
    r36 = DYMsg(r35, @selector(count));
    if (r36) goto label_0x2a08a0;
    r37 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r38 = DYMsg(r21, @selector(setObject:forKeyedSubscript:), r37, @"avatarURLs");
    r39 = DYMsg(r21, @selector(copy));
    r40 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r39, r10);
    if ((0 + 1) < r8) goto label_0x2a065c;
    goto label_0x2a0908;
    r41 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), r10);
    r42 = DYMsg(r41, @selector(boolValue));
    if ((r42 & 1)) goto label_0x2a0840;
    goto label_0x2a0858;
    r43 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (r43) goto label_0x2a0658;
    if ((r21 + 1) < r8) goto label_0x2a05d4;
    r44 = DYMsg((0 + 1), @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r44) goto label_0x2a05d0;
    r45 = hook_or_fn_0x2a15e0(r42, &local_0x90, (v29 - 0xe0));
    goto label_0x2a098c;

label_0x2a0968: ;
    r46 = DYMsg(v0, @selector(markGap));
    if (stack_chk_guard != v8) goto label_0x2a09a8;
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
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r2 = DYMsg(self, @selector(rows));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r3) goto label_0x2a0d8c;

label_0x2a0a4c: ;

label_0x2a0a50: ;
    if ((*DYVal(v8)) == (*DYVal(v9))) goto label_0x2a0a60;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x2a0a60: ;
    if (!senderRowsForRecipient) goto label_0x2a0ab4;
    r5 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"recipientUID");
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x2a0ab0;
    r7 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"recipientUID");
    r8 = DYMsg(r7, @selector(isEqual:), senderRowsForRecipient);
    if (r8) goto label_0x2a0ab4;
    goto label_0x2a0d74;
    r9 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x2a0b10;
    r11 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"owner/%@/%@");
    goto label_0x2a0b2c;

label_0x2a0b10: ;
    r13 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"ledgerKey");

label_0x2a0b2c: ;
    r14 = DYMsg(r1, @selector(objectForKeyedSubscript:), r13);
    if (!r14) goto label_0x2a0c58;
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"uid");
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x2a0ca8;
    r17 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"hidden");
    r18 = DYMsg(r17, @selector(boolValue));
    if ((r18 & 1)) goto label_0x2a0c50;
    r19 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"name");
    r20 = DYMsg(r19, @selector(length));
    if (r20) goto label_0x2a0bec;
    r21 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x2a0bf0;
    r23 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"name");
    r24 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r23, @"name");

label_0x2a0bf0: ;
    r25 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r26 = DYMsg(r25, @selector(count));
    if (r26) goto label_0x2a0c4c;
    r27 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"avatarURLs");
    r28 = DYMsg(r27, @selector(count));
    if (!r28) goto label_0x2a0c50;
    r29 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"avatarURLs");
    r30 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r29, @"avatarURLs");

label_0x2a0c50: ;
    goto label_0x2a0cac;

label_0x2a0c58: ;
    r31 = DYMsg(v8[0], @selector(mutableCopy));
    r32 = DYMsg(r31, @selector(setObject:forKeyedSubscript:), r13, @"ledgerKey");
    r33 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r34 = DYMsg(r31, @selector(setObject:forKeyedSubscript:), r33, @"ledgerKeys");
    r35 = DYMsg(r31, @selector(setObject:forKeyedSubscript:), r33, @"avatarURLs");
    r36 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r31, r13);
    goto label_0x2a0cb4;

label_0x2a0cac: ;
    r37 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"ledgerKeys");
    r38 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"ledgerKey");
    r39 = DYMsg(r37, @selector(addObject:), r38);
    r40 = DYMsg(r31, @selector(objectForKeyedSubscript:), @"recipientKnown");
    r41 = DYMsg(r40, @selector(boolValue));
    if (!r41) goto label_0x2a0d2c;
    r42 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"recipientKnown");
    r43 = DYMsg(r42, @selector(boolValue));
    goto label_0x2a0d30;

label_0x2a0d2c: ;

label_0x2a0d30: ;
    r44 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), v2);
    r45 = DYMsg(r31, @selector(setObject:forKeyedSubscript:), r44, @"recipientKnown");
    if (!r41) goto label_0x2a0d5c;
    if ((0 + 1) < r3) goto label_0x2a0a50;
    r46 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r46) goto label_0x2a0a4c;
    r47 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r48 = DYMsg(r1, @selector(allValues));
    r49 = DYMsg(r48, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (!r49) goto label_0x2a0ec4;

label_0x2a0dcc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a0ddc;
    r50 = DYCallSDK(objc_enumerationMutation, r48);

label_0x2a0ddc: ;
    r51 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"ledgerKeys");
    r52 = DYMsg(r51, @selector(copy));
    r53 = DYMsg(self, @selector(mergedGiftsForKeys:), r52);
    r54 = DYMsg(r53, @selector(count));
    if (!r54) goto label_0x2a0ea4;
    r55 = DYMsg(r53, @selector(valueForKey:), @"total");
    r56 = hook_or_fn_0x2a6864(r55, @"total");
    r57 = hook_or_fn_0x2a19ac(r56, @"total");
    r58 = DYMsg(r57, @selector(length));
    if (!r58) goto label_0x2a0e98;
    r59 = DYMsg(v8[0], @selector(setObject:forKeyedSubscript:), r52, @"ledgerKeys");
    r60 = DYMsg(v8[0], @selector(setObject:forKeyedSubscript:), r53, @"gifts");
    r61 = DYMsg(v8[0], @selector(setObject:forKeyedSubscript:), r56, @"contribution");
    r62 = DYMsg(v8[0], @selector(copy));
    r63 = DYMsg(r47, @selector(addObject:), r62);
    goto label_0x2a0ea0;

label_0x2a0e98: ;
    r64 = DYMsg(self, @selector(markGap));
    if ((0 + 1) < r49) goto label_0x2a0dd0;
    r65 = DYMsg(r48, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (r65) goto label_0x2a0dcc;
    r66 = DYMsg(r47, @selector(sortedArrayUsingComparator:), __global_block_0x2a14c0);
    if (stack_chk_guard != v8) goto label_0x2a0f04;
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
    r2 = DYMsg(self, @selector(senderRowsForRecipient:), r1);
    goto label_0x2a0f48;
    return NSArray0__struct;

label_0x2a0f44: ;
label_0x2a0f48: ;
    return (id)DYVal();
}

// [0x2a0f58..0x2a0fa8]
- (id)roomSenderRows {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(cachedSenders));
    if (r1) goto label_0x2a0f98;
    r2 = DYMsg(self, @selector(senderRowsForRecipient:), 0);
    r3 = DYMsg(self, @selector(setCachedSenders:), r2);

label_0x2a0f98: ;
    return DYMsg(self, @selector(cachedSenders));
}

// [0x2a0fa8..0x2a13f0]
- (id)giftsForUser:(id)giftsForUser {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x40, local_0x80, local_0xc8;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(giftsForUser, @selector(objectForKeyedSubscript:), @"uid");
    r2 = hook_or_fn_0x2a1c1c(r1, v30, @"uid");
    r3 = DYMsg(giftsForUser, @selector(objectForKeyedSubscript:), @"recipientUID");
    if (r3) goto label_0x2a1034;
    r4 = DYMsg(giftsForUser, @selector(objectForKeyedSubscript:), @"anchor");

label_0x2a1034: ;
    r5 = hook_or_fn_0x2a1c1c(r4);
    if (r3) goto label_0x2a1050;
    if (!r2) goto label_0x2a106c;
    r6 = DYMsg(r2, @selector(isEqual:), @"111111");
    if (!(r6 & 1)) goto label_0x2a1140;

label_0x2a106c: ;

label_0x2a1070: ;
    r7 = DYMsg(giftsForUser, @selector(objectForKeyedSubscript:), @"ledgerKeys");
    r8 = hook_or_fn_0x2a1970(r7, @"ledgerKeys");
    r9 = DYMsg(r8, @selector(count));
    if (!r9) goto label_0x2a10bc;
    r10 = DYMsg(self, @selector(mergedGiftsForKeys:), r8);
    goto label_0x2a13c8;

label_0x2a10bc: ;
    r11 = DYMsg(giftsForUser, @selector(objectForKeyedSubscript:), @"ledgerKey");
    r12 = hook_or_fn_0x2a18cc(r11, @"ledgerKey");
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x2a12ac;
    r14 = DYMsg(self, @selector(users));
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), r12);
    if (!r15) goto label_0x2a12ac;
    r16 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe8), 1);
    goto label_0x2a13a8;

label_0x2a1140: ;
    r17 = DYMsg(giftsForUser, @selector(objectForKeyedSubscript:), @"hidden");
    r18 = DYMsg(r17, @selector(boolValue));
    if ((r18 & 1)) goto label_0x2a1070;
    if (!r5) goto label_0x2a1070;
    r19 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r20 = DYMsg(self, @selector(rows));
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (!r21) goto label_0x2a1284;

label_0x2a11c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a11d0;
    r22 = DYCallSDK(objc_enumerationMutation, r20);
    r23 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"uid");
    r24 = DYMsg(r23, @selector(isEqual:), r2);
    if (!r24) goto label_0x2a1264;
    r25 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"recipientUID");
    r26 = DYMsg(r25, @selector(length));
    if (!r26) goto label_0x2a1240;
    r27 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"recipientUID");
    r28 = DYMsg(r27, @selector(isEqual:), r5);
    if ((r28 & 1)) goto label_0x2a1248;
    goto label_0x2a1268;

label_0x2a1248: ;
    r29 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"ledgerKey");
    r30 = DYMsg(r19, @selector(addObject:), r29);
    if ((0 + 1) < r21) goto label_0x2a11c4;
    r31 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xe0), 16);
    if (r31) goto label_0x2a11c0;
    r32 = DYMsg(self, @selector(mergedGiftsForKeys:), r19);
    goto label_0x2a13c8;

label_0x2a12ac: ;
    if (!(0 + 1)) goto label_0x2a13c0;
    r33 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r34 = DYMsg(@"recipientUID", @selector(rows));
    r35 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc8, 16);
    if (!r35) goto label_0x2a1398;

label_0x2a1300: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a1310;
    r36 = DYCallSDK(objc_enumerationMutation, r34);

label_0x2a1310: ;
    r37 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r38 = DYMsg(r37, @selector(isEqual:), r2);
    if (!r38) goto label_0x2a1374;
    r39 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"recipientUID");
    r40 = DYMsg(r39, @selector(length));
    if (r40) goto label_0x2a1378;
    r41 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"ledgerKey");
    r42 = DYMsg(r33, @selector(addObject:), r41);
    if ((0 + 1) < r35) goto label_0x2a1304;
    r43 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0xc8, 16);
    if (r43) goto label_0x2a1300;
    r44 = DYMsg(r43, @selector(mergedGiftsForKeys:), @selector(iconOnlyMode));
    goto label_0x2a13c4;
    if (stack_chk_guard != v8) goto label_0x2a13ec;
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


@end
