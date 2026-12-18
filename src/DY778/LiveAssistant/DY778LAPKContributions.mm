// ============================================================================
//  DY778LAPKContributions.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPKContributions : NSObject
//  Layout    : Binary Class @ 0x885020 | Instance Size: 104 bytes
//  Members   : 12 ivars, 12 properties, 34 methods, 6 helper/hook funcs
//  Class Refs: DY778LAClient, DY778LAPush, NSArray, NSDecimalNumber, NSDictionary, NSMutableArray, NSMutableDictionary, NSMutableOrderedSet (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x29a4d0..0x29a5d4]
DYVal hook_or_fn_0x29a4d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    r2 = hook_or_fn_0x2a1c1c(r1, arg1, @"uid", arg3);
    if (!r2) goto label_0x29a544;
    r3 = DYMsg(r2, @selector(isEqual:), @"111111");
    if ((r3 & 1)) goto label_0x29a544;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"hidden");
    r5 = DYMsg(r4, @selector(boolValue));
    if (!(r5 & 1)) goto label_0x29a5b4;

label_0x29a544: ;
    r6 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"ledgerKey");
    r7 = hook_or_fn_0x2a18cc(r6, @"ledgerKey");
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x29a598;
    r9 = DYMsg(@"gift:", @selector(stringByAppendingString:), r7);
    goto label_0x29a59c;

label_0x29a598: ;
    return 0;

label_0x29a5b4: ;
    r10 = DYMsg(@"uid:", @selector(stringByAppendingString:), r2);
    goto label_0x29a5a0;

label_0x29a59c: ;
label_0x29a5a0: ;
    return (DYVal)DYVal();
}

// [0x29a5d4..0x29ace8] // Refs: NSArray, NSMutableArray, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x29a5d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d8, local_0x258, local_0x2d8, local_0x358, local_0x370, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v8, v9;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r3 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, (v29 - 0xe0), 16);
    if (!r3) goto label_0x29a764;

label_0x29a64c: ;

label_0x29a650: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x29a660;
    r4 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x29a660: ;
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), v8[0]);
    r6 = hook_or_fn_0x2a1934(r5, v8[0]);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"uid");
    r8 = hook_or_fn_0x2a1c1c(r7, @"uid");
    r9 = DYMsg(r8, @selector(isEqual:), v8[0]);
    if (!r9) goto label_0x29a73c;
    r10 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"source");
    r11 = DYMsg(r10, @selector(isEqual:), @"room_contribution");
    if (!r11) goto label_0x29a744;
    r12 = DYMsg(r6, @selector(mutableCopy));
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"score");
    r14 = hook_or_fn_0x2a19ac(r13, @"score");
    r15 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), r14, @"contribution");
    r16 = DYMsg(r2, @selector(addObject:), r12);
    goto label_0x29a740;
    if ((0 + 1) < r3) goto label_0x29a650;
    r17 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x190, (v29 - 0xe0), 16);
    if (r17) goto label_0x29a64c;
    r18 = hook_or_fn_0x2a1970(arg2, &local_0x190, (v29 - 0xe0));
    r19 = hook_or_fn_0x2a1970(arg0, &local_0x190, (v29 - 0xe0));
    r20 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x358, 3);
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x370, 16);
    if (!r21) goto label_0x29abbc;

label_0x29a7f0: ;

label_0x29a7f4: ;
    if ((*DYVal(v8)) == (*DYVal(r2))) goto label_0x29a80c;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x29a80c: ;
    r23 = DYMsg(v8[v10], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x2d8, 16);
    if (!r23) goto label_0x29ab90;

label_0x29a83c: ;

label_0x29a840: ;
    if ((*DYVal(v8)) == v9) goto label_0x29a850;
    r24 = DYCallSDK(objc_enumerationMutation, v8[v10]);

label_0x29a850: ;
    r25 = hook_or_fn_0x29a4d0(v8[0]);
    if (!r25) goto label_0x29ab68;
    r26 = DYMsg(r1, @selector(objectForKeyedSubscript:), r25);
    if (!r26) goto label_0x29a89c;
    goto label_0x29a8a4;
    r27 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r28 = DYMsg(@[@"uid", @"name", @"sec", @"ledgerKey", @"ledgerKeys", @"recipientUID", @"avatarURLs", @"gifts", @"hidden"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x258, 16);
    if (!r28) goto label_0x29a950;

label_0x29a8c4: ;
    if (@selector(instances) == @selector(iconOnlyMode)) goto label_0x29a8dc;
    r29 = DYCallSDK(objc_enumerationMutation, @[@"uid", @"name", @"sec", @"ledgerKey", @"ledgerKeys", @"recipientUID", @"avatarURLs", @"gifts", @"hidden"]);

label_0x29a8dc: ;
    r30 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r31 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r30, r31, v8[0]);
    if (!(r32 & 1)) goto label_0x29a910;
    r33 = DYMsg(r30, @selector(count));
    if (!r33) goto label_0x29a930;

label_0x29a910: ;
    if (!r30) goto label_0x29a930;
    r34 = DYCallSDK(objc_opt_respondsToSelector, r30, @selector(length));
    if (!(r34 & 1)) goto label_0x29a928;
    r35 = DYMsg(r30, @selector(length));
    if (!r35) goto label_0x29a930;
    r36 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), r30, v8[0]);
    if ((0 + 1) < r28) goto label_0x29a8d0;
    r37 = DYMsg(@[@"uid", @"name", @"sec", @"ledgerKey", @"ledgerKeys", @"recipientUID", @"avatarURLs", @"gifts", @"hidden"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x258, 16);
    if (r37) goto label_0x29a8c4;

label_0x29a950: ;
    if (@selector(length) == @selector(iconOnlyMode)) goto label_0x29a97c;
    r38 = hook_or_fn_0x29af28(v8[0]);
    goto label_0x29a9a8;

label_0x29a97c: ;
    r39 = DYMsg(v0, @selector(objectForKeyedSubscript:), @"contribution");
    r40 = hook_or_fn_0x2a1ab4(r39, @"contribution");

label_0x29a9a8: ;
    r41 = DYMsg(r40, @selector(length));
    if (!r41) goto label_0x29aa68;
    r42 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), r40, @"contribution");
    if (@selector(length) == @selector(iconOnlyMode)) goto label_0x29a9fc;
    r43 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"source");
    r44 = hook_or_fn_0x2a18cc(r43, @"source", @"contribution");
    goto label_0x29aa04;

label_0x29a9fc: ;

label_0x29aa04: ;
    r45 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), v2, @"source");
    if (@selector(length) == @selector(iconOnlyMode)) goto label_0x29aa48;
    r46 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"sourceLabel");
    r47 = hook_or_fn_0x2a18cc(r46, @"sourceLabel", @"source");
    goto label_0x29aa50;

label_0x29aa48: ;

label_0x29aa50: ;
    r48 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), v2, @"sourceLabel");
    if (@selector(length) == @selector(iconOnlyMode)) goto label_0x29aa68;

label_0x29aa68: ;
    r49 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"uid");
    r50 = hook_or_fn_0x2a18cc(r49, @"uid");
    r51 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), r50, @"uid");
    r52 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"name");
    r53 = hook_or_fn_0x2a18cc(r52, @"name", @"uid");
    r54 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), r53, @"name");
    r55 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r56 = hook_or_fn_0x2a1970(r55, @"avatarURLs", @"name");
    r57 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), r56, @"avatarURLs");
    r58 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"contribution");
    r59 = hook_or_fn_0x2a18cc(r58, @"contribution", @"avatarURLs");
    r60 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), r59, @"contribution");
    r61 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r27, r25);
    if ((0 + 1) < r23) goto label_0x29a840;
    r62 = DYMsg(@selector(length), @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x2d8, 16);
    if (r62) goto label_0x29a83c;
    if ((v10 + 1) < r21) goto label_0x29a7f4;
    r63 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0x150, &local_0x370, 16);
    if (r63) goto label_0x29a7f0;
    r64 = DYMsg(r1, @selector(allValues));
    r65 = DYMsg(r64, @selector(sortedArrayUsingComparator:), __global_block_0x29afbc);
    r66 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r67 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1d8, 16);
    if (!r67) goto label_0x29acb0;

label_0x29ac20: ;

label_0x29ac24: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x29ac34;
    r68 = DYCallSDK(objc_enumerationMutation, r65);

label_0x29ac34: ;
    r69 = DYMsg(v8[0], @selector(mutableCopy));
    r70 = DYMsg(r66, @selector(count));
    r71 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (r70 + 1));
    r72 = DYMsg(r71, @selector(stringValue));
    r73 = DYMsg(r69, @selector(setObject:forKeyedSubscript:), r72, @"rank");
    r74 = DYMsg(r66, @selector(addObject:), r69);
    r75 = DYMsg(r66, @selector(count));
    if (r75 == 0xc8) goto label_0x29acb0;
    if ((0 + 1) < r67) goto label_0x29ac24;
    r76 = DYMsg(r65, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1d8, 16);
    if (r76) goto label_0x29ac20;
    if (stack_chk_guard != v8) goto label_0x29ace4;
    return r66;

label_0x29ace4: ;

label_0x29a73c: ;
label_0x29a740: ;
label_0x29a744: ;
label_0x29a764: ;
label_0x29a89c: ;
label_0x29a8a4: ;
label_0x29a8d0: ;
label_0x29a928: ;
label_0x29a930: ;
label_0x29ab68: ;
label_0x29ab90: ;
label_0x29abbc: ;
label_0x29acb0: ;
    return (DYVal)DYVal();
}

// [0x29ace8..0x29af28] // Refs: NSMutableArray, NSMutableSet, NSNumber
DYVal hook_or_fn_0x29ace8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(mutableCopy));
    r2 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), arg1, @"members");
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r5 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r5) goto label_0x29adf0;

label_0x29ad54: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x29ad68;
    r6 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x29ad68: ;
    r7 = hook_or_fn_0x29af28(v8[0]);
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x29add4;
    r9 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"source");
    r10 = hook_or_fn_0x2a18cc(r9, @"source");
    r11 = DYMsg(r3, @selector(addObject:), r10);
    r12 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"contribution");
    r13 = DYMsg(r4, @selector(addObject:), r12);
    if ((0 + 1) < r5) goto label_0x29ad5c;
    r14 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r14) goto label_0x29ad54;
    r15 = DYMsg(r3, @selector(count));
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r15 > 1));
    r17 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r16, @"mixedSources");
    r18 = DYMsg(r3, @selector(count));
    if (r18 != 1) goto label_0x29ae84;
    r19 = DYMsg(arg1, @selector(firstObject));
    r20 = DYMsg(r19, @selector(objectForKey:), @"sourceLabel");
    r21 = hook_or_fn_0x2a18cc(r20, @"sourceLabel", @"mixedSources");
    goto label_0x29ae8c;

label_0x29ae84: ;

label_0x29ae8c: ;
    r22 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), @"", @"sourceLabel");
    if (r18 != 1) goto label_0x29aeb0;
    r23 = DYMsg(r3, @selector(count));
    if (r23 != 1) goto label_0x29aee4;
    r24 = DYMsg(r4, @selector(count));
    if (!r24) goto label_0x29aee4;
    r25 = hook_or_fn_0x2a6864(r4, @"", @"sourceLabel");
    goto label_0x29aef0;

label_0x29aee4: ;

label_0x29aef0: ;
    r26 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), @"", @"visibleSum");
    if (!0) goto label_0x29af04;
    if (stack_chk_guard != v8) goto label_0x29af24;
    return r1;

label_0x29af24: ;

label_0x29ad5c: ;
label_0x29add4: ;
label_0x29adf0: ;
label_0x29aeb0: ;
label_0x29af04: ;
    return (DYVal)DYVal();
}

// [0x29af28..0x29afbc]
DYVal hook_or_fn_0x29af28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"source");
    r2 = DYMsg(r1, @selector(isEqual:), @"pk_contribution");
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"contribution");
    if (!(r2 & 1)) goto label_0x29af9c;
    r4 = hook_or_fn_0x2a1ab4(r3, arg1, @"contribution", arg3);
    goto label_0x29afa8;

label_0x29af9c: ;
    r5 = hook_or_fn_0x2a19ac();
    return r5;

label_0x29afa8: ;
    return (DYVal)DYVal();
}

// [0x29afbc..0x29b0c8] // GlobalBlock struct @ 0x745630 | Refs: NSDecimalNumber
DYVal __global_block_invoke_0x29afbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = hook_or_fn_0x29af28(arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x29af28(arg2, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(length));
    if (!r3) goto label_0x29b008;
    r4 = DYMsg(r2, @selector(length));
    if (!r4) goto label_0x29b0a0;
    r5 = DYMsg(r2, @selector(length));
    if (!r5) goto label_0x29b018;
    r6 = DYMsg(r1, @selector(length));
    if (!r6) goto label_0x29b0a8;
    r7 = DYMsg(r1, @selector(length));
    if (!r7) goto label_0x29b06c;
    r8 = DYMsg(r2, @selector(length));
    if (!r8) goto label_0x29b06c;
    r9 = DYMsg(objc_getClass("NSDecimalNumber"), @selector(decimalNumberWithString:), r2);
    r10 = DYMsg(objc_getClass("NSDecimalNumber"), @selector(decimalNumberWithString:), r1);
    r11 = DYMsg(r9, @selector(compare:), r10);
    if (r11) goto label_0x29b0ac;

label_0x29b06c: ;
    r12 = hook_or_fn_0x29a4d0(arg1);
    r13 = hook_or_fn_0x29a4d0(arg2);
    r14 = DYMsg(r12, @selector(compare:), r13);
    goto label_0x29b0ac;

label_0x29b0a0: ;
    goto label_0x29b0ac;

label_0x29b0a8: ;
    return 1;

label_0x29b008: ;
label_0x29b018: ;
label_0x29b0ac: ;
    return (DYVal)DYVal();
}

// [0x29b0c8..0x29b3a8] // Refs: NSNumber, NSProcessInfo
DYVal hook_or_fn_0x29b0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    double d0 = 0.0;
    if (!*(arg0 + 0x30)) goto label_0x29b148;
    r1 = DYMsg(*(arg0 + 0x30), @selector(generation));
    if (r1 != arg0[0x38]) goto label_0x29b140;
    r2 = DYMsg(*(arg0 + 0x30), @selector(requests));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), arg0[0x20]);
    if (r3 == arg0[0x28]) goto label_0x29b154;

label_0x29b148: ;
    return arg1;
    r4 = DYMsg(*(arg0 + 0x30), @selector(wanted));
    r5 = DYMsg(r4, @selector(containsObject:), arg0[0x20]);
    if (!r5) goto label_0x29b148;
    r6 = DYMsg(*(arg0 + 0x30), @selector(requests));
    r7 = DYMsg(r6, @selector(removeObjectForKey:), arg0[0x20]);
    if (!arg2) goto label_0x29b1d0;
    goto label_0x29b1e4;

label_0x29b1d0: ;
    r8 = hook_or_fn_0x2a388c(arg1);

label_0x29b1e4: ;
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"room");
    r10 = hook_or_fn_0x2a1c1c(r9, @"room");
    if (!r10) goto label_0x29b274;
    r11 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"uid");
    r12 = DYMsg(r11, @selector(isEqual:), arg0[0x20]);
    if (!(r12 & 1)) goto label_0x29b270;
    r13 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"live");
    r14 = DYMsg(r13, @selector(boolValue));
    if (!r14) goto label_0x29b274;
    r15 = DYMsg(*(arg0 + 0x30), @selector(subscribeAnchor:room:), arg0[0x20], r10);
    goto label_0x29b364;
    r16 = DYMsg(*(arg0 + 0x30), @selector(failures));
    r17 = DYMsg(r16, @selector(objectForKeyedSubscript:), arg0[0x20]);
    r18 = DYMsg(r17, @selector(unsignedIntegerValue));
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (r18 + 1));
    r20 = DYMsg(*(arg0 + 0x30), @selector(failures));
    r21 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r19, arg0[0x20]);
    r22 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r23 = DYMsg(r22, @selector(systemUptime));
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (8 + d0));
    r25 = DYMsg(*(arg0 + 0x30), @selector(retryAt));
    r26 = DYMsg(r25, @selector(setObject:forKeyedSubscript:), r24, arg0[0x20]);
    r27 = DYMsg(*(arg0 + 0x30), @selector(changed));
    if (!r27) goto label_0x29b140;
    r28 = DYMsg(*(arg0 + 0x30), @selector(changed));
    return (r28[0x10])(r28, r24, arg0[0x20]);
    goto label_0x29b138;

label_0x29b138: ;
label_0x29b140: ;
label_0x29b154: ;
label_0x29b270: ;
label_0x29b274: ;
label_0x29b364: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAPKContributions

@implementation DY778LAPKContributions

// [0x2987e4..0x29886c]
- (id)initWithPrimary:(id)primary {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKContributions")), @selector(init));
    if (!r1) goto label_0x29885c;
    *(r1 + 0x18) = primary;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x20) = r2;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x28) = r3;
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x30) = r4;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x38) = r5;
    r6 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x40) = r6;
    return r1;

label_0x29885c: ;
    return (id)DYVal();
}

// [0x29886c..0x2989a0]
- (void)closeRemoteRooms {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(generation));
    r2 = DYMsg(self, @selector(setGeneration:), (r1 + 1));
    r3 = DYMsg(self, @selector(rooms));
    r4 = DYMsg(r3, @selector(allValues));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r5) goto label_0x2988f8;

label_0x2988c4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2988d4;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x2988d4: ;
    r7 = DYMsg(v8[0], @selector(setChanged:), 0);
    r8 = DYMsg(v8[0], @selector(close));
    if ((0 + 1) < r5) goto label_0x2988c8;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r9) goto label_0x2988c4;
    r10 = DYMsg(self, @selector(requests));
    r11 = DYMsg(r10, @selector(allValues));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r12) goto label_0x298958;

label_0x29892c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x29893c;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg((*DYVal(v8))[0], @selector(cancel));
    if ((0 + 1) < r12) goto label_0x298930;
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r15) goto label_0x29892c;
    r16 = DYMsg(self, @selector(rooms));
    r17 = DYMsg(r16, @selector(removeAllObjects));
    r18 = DYMsg(self, @selector(requests));
    r19 = DYMsg(r18, @selector(removeAllObjects));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x29899c;
    return;

label_0x29899c: ;

label_0x2988c8: ;
label_0x2988f8: ;
label_0x298930: ;
label_0x29893c: ;
label_0x298958: ;
    return;
}

// [0x2989a0..0x298a24]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(closeRemoteRooms));
    r2 = DYMsg(self, @selector(retryAt));
    r3 = DYMsg(r2, @selector(removeAllObjects));
    r4 = DYMsg(self, @selector(failures));
    r5 = DYMsg(r4, @selector(removeAllObjects));
    r6 = DYMsg(self, @selector(metadata));
    r7 = DYMsg(r6, @selector(removeAllObjects));
    r8 = DYMsg(self, @selector(setWanted:), 0);
    r9 = DYMsg(self, @selector(setBattle:), 0);
    r10 = DYMsg(self, @selector(setLastTeams:), 0);
    DYMsg(self, @selector(setFrozen:), 0);
    return;
}

// [0x298a24..0x298b48]
- (void)retry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(retryAt));
    r2 = DYMsg(r1, @selector(removeAllObjects));
    r3 = DYMsg(self, @selector(failures));
    r4 = DYMsg(r3, @selector(removeAllObjects));
    r5 = DYMsg(self, @selector(rooms));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r6) goto label_0x298b30;

label_0x298a90: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x298aa0;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(self, @selector(metadata));
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"room");
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x298b18;
    r12 = DYMsg(self, @selector(rooms));
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r14 = DYMsg(r13, @selector(connectAudienceRoom:anchor:), r10, (*DYVal(v8))[0]);
    if ((0 + 1) < r6) goto label_0x298a94;
    r15 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r15) goto label_0x298a90;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x298b44;
    return;

label_0x298b44: ;

label_0x298a94: ;
label_0x298aa0: ;
label_0x298b18: ;
label_0x298b30: ;
    return;
}

// [0x298b48..0x298cf8]
- (void)subscribeAnchor:(id)subscribeAnchor room:(id)room {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x40, local_0x48, local_0x8;
    if (!subscribeAnchor) goto label_0x298cd0;
    if (!room) goto label_0x298cd0;
    r1 = DYMsg(self, @selector(wanted));
    r2 = DYMsg(r1, @selector(containsObject:), subscribeAnchor);
    if (!(r2 & 1)) goto label_0x298ccc;
    r3 = DYMsg(self, @selector(rooms));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), subscribeAnchor);
    if (!r4) goto label_0x298bb0;
    goto label_0x298cc8;

label_0x298bb0: ;
    r5 = DYMsg(self, @selector(frozen));
    if ((r5 & 1)) goto label_0x298cd0;
    r6 = DYMsg(objc_getClass("DY778LAPush"), @selector(new));
    r7 = DYMsg(self, @selector(rooms));
    r8 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r6, subscribeAnchor);
    r9 = DYMsg(self, @selector(metadata));
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), subscribeAnchor);
    r11 = DYMsg(r10, @selector(mutableCopy));
    if (!r11) goto label_0x298c24;
    goto label_0x298c2c;
    r12 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r13 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), room, @"room");
    r14 = DYMsg(self, @selector(metadata));
    r15 = DYMsg(r14, @selector(setObject:forKeyedSubscript:), r12, subscribeAnchor);
    *&local_0x48 = /* weak */ self;
    *&local_0x40 = /* weak */ r6;
    r16 = DYMsg(r6, @selector(setChanged:), &local_0x8);
    r17 = DYMsg(r6, @selector(connectAudienceRoom:anchor:), room, subscribeAnchor);
    return;
    goto label_0x298ce4;
    r18 = __Unwind_Resume(subscribeAnchor, &local_0x40, room, subscribeAnchor);

label_0x298c24: ;
label_0x298c2c: ;
label_0x298cc8: ;
label_0x298ccc: ;
label_0x298cd0: ;
label_0x298ce4: ;
    return;
}

// [0x298cf8..0x298ffc]
- (void)resolveAnchor:(id)resolveAnchor profile:(id)profile {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x10, local_0x50, local_0x58, local_0x60;
    DYVal stack_chk_guard;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(rooms));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), resolveAnchor);
    if (r2) goto label_0x298dc0;
    r3 = DYMsg(self, @selector(requests));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), resolveAnchor);
    if (r4) goto label_0x298db8;
    r5 = DYMsg(self, @selector(requests));
    r6 = DYMsg(r5, @selector(count));
    if (r6 > 2) goto label_0x298db4;
    r7 = DYMsg(self, @selector(failures));
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), resolveAnchor);
    r9 = DYMsg(r8, @selector(unsignedIntegerValue));
    if (r9 <= 2) goto label_0x298de4;

label_0x298db4: ;

label_0x298db8: ;

label_0x298dc0: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x298fd8;
    return;

label_0x298de4: ;
    r10 = DYMsg(self, @selector(retryAt));
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), resolveAnchor);
    r12 = DYMsg(r11, @selector(doubleValue));
    r13 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r14 = DYMsg(r13, @selector(systemUptime));
    if (d8 > d9) goto label_0x298dc8;
    r15 = DYMsg(profile, @selector(objectForKeyedSubscript:), @"room");
    r16 = hook_or_fn_0x2a1c1c(r15, @"room");
    if (!r16) goto label_0x298ef8;
    r17 = DYMsg(profile, @selector(objectForKeyedSubscript:), @"uid");
    r18 = hook_or_fn_0x2a1c1c(r17, @"uid");
    r19 = DYMsg(r18, @selector(isEqual:), resolveAnchor);
    if (!r19) goto label_0x298ef0;
    r20 = DYMsg(profile, @selector(objectForKeyedSubscript:), @"roomVerified");
    r21 = DYMsg(r20, @selector(boolValue));
    if (!r21) goto label_0x298ef8;
    r22 = DYMsg(self, @selector(subscribeAnchor:room:), resolveAnchor, r16);
    goto label_0x298fd0;

label_0x298ef8: ;
    r23 = DYMsg(objc_getClass("DY778LAClient"), @selector(new));
    r24 = DYMsg(self, @selector(requests));
    r25 = DYMsg(r24, @selector(setObject:forKeyedSubscript:), r23, resolveAnchor);
    r26 = DYMsg(self, @selector(generation));
    *&local_0x50 = /* weak */ self;
    r27 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x60, &local_0x58, 1);
    r28 = DYMsg(r23, @selector(get:params:completion:), @"room", r27, &local_0x10);
    goto label_0x298dc8;

label_0x298fd8: ;
    goto label_0x298fec;
    goto label_0x298ff8;
    r29 = __Unwind_Resume(&local_0x50);

label_0x298dc8: ;
label_0x298ef0: ;
label_0x298fd0: ;
label_0x298fec: ;
label_0x298ff8: ;
    return;
}

// [0x298ffc..0x299ef0]
- (id)teamsForAnchor:(id)teamsForAnchor profiles:(id)profiles {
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
    DYVal r177, r178, r179, r180;
    DYVal local_0x100, local_0x140, local_0x180, local_0x1c0, local_0x200, local_0x240, local_0x280, local_0x2c0, local_0x300, local_0x340, local_0x3c0, local_0x3c8;
    DYVal local_0x3d0, local_0x450, local_0x4d0, local_0x550, local_0x5d0, local_0x650, local_0x6d0, local_0x750, local_0x7d0, local_0x7e0, local_0x7f0, local_0x80;
    DYVal local_0xc0;
    DYVal stack_chk_guard, v2, v29, v8;
    r1 = DYMsg(self, @selector(primary));
    r2 = DYMsg(r1, @selector(battle));
    r3 = DYMsg(self, @selector(frozen));
    if (!r3) goto label_0x299080;
    r4 = DYMsg(self, @selector(primary));
    r5 = DYMsg(r4, @selector(battleFinished));
    if (!(r5 & 1)) goto label_0x2990e8;

label_0x299080: ;
    r6 = DYMsg(self, @selector(battle));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x2990c8;
    r8 = DYMsg(r2, @selector(length));
    if (!r8) goto label_0x2990c8;
    r9 = DYMsg(self, @selector(battle));
    r10 = DYMsg(r9, @selector(isEqual:), r2);
    goto label_0x2990cc;

label_0x2990c8: ;
    if (!r3) goto label_0x2990e0;
    if ((0 & 1)) goto label_0x2990ec;
    goto label_0x2990f4;

label_0x2990e0: ;
    if (0) goto label_0x2990ec;
    goto label_0x2990f4;

label_0x2990ec: ;
    r11 = DYMsg(self, @selector(stop));

label_0x2990f4: ;
    r12 = DYMsg(r2, @selector(length));
    if (!r12) goto label_0x299108;
    r13 = DYMsg(self, @selector(setBattle:), r2);

label_0x299108: ;
    r14 = DYMsg(self, @selector(primary));
    r15 = DYMsg(r14, @selector(battleFinished));
    if (!(r15 & 1)) goto label_0x299440;
    r16 = DYMsg(self, @selector(lastTeams));
    r17 = DYMsg(r16, @selector(count));
    if (!r17) goto label_0x299444;
    r18 = DYMsg(self, @selector(frozen));
    if ((r18 & 1)) goto label_0x299160;
    r19 = DYMsg(self, @selector(setFrozen:), 1);
    r20 = DYMsg(self, @selector(closeRemoteRooms));

label_0x299160: ;
    r21 = DYMsg(self, @selector(primary));
    r22 = DYMsg(r21, @selector(battleSettled));
    if (!(r22 & 1)) goto label_0x299424;
    r23 = DYMsg(self, @selector(primary));
    r24 = DYMsg(r23, @selector(teams));
    r25 = DYMsg(r24, @selector(count));
    if (!r25) goto label_0x299428;
    r26 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r27 = DYMsg(self, @selector(lastTeams));
    r28 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x750, 16);
    if (!r28) goto label_0x29940c;

label_0x299214: ;

label_0x299218: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x299228;
    r29 = DYCallSDK(objc_enumerationMutation, r27);

label_0x299228: ;
    r30 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r31 = DYMsg(r30, @selector(mutableCopy));
    r32 = DYMsg(self, @selector(primary));
    r33 = DYMsg(r32, @selector(teams));
    r34 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x6d0, 16);
    if (!r34) goto label_0x2993ac;

label_0x299298: ;

label_0x29929c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2992ac;
    r35 = DYCallSDK(objc_enumerationMutation, r33);

label_0x2992ac: ;
    r36 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r37 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r38 = DYMsg(r36, @selector(isEqual:), r37);
    if (!r38) goto label_0x29938c;
    r39 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r40 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x650, 16);
    if (!r40) goto label_0x299380;

label_0x29932c: ;

label_0x299330: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x299340;
    r41 = DYCallSDK(objc_enumerationMutation, r39);

label_0x299340: ;
    r42 = DYMsg(v8[0], @selector(mutableCopy));
    r43 = DYMsg(r42, @selector(setObject:forKeyedSubscript:), @"pk_contribution", @"source");
    r44 = DYMsg(r42, @selector(setObject:forKeyedSubscript:), @"本场 PK", @"sourceLabel");
    r45 = DYMsg(r31, @selector(addObject:), r42);
    if ((0 + 1) < r40) goto label_0x299330;
    r46 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x200, &local_0x650, 16);
    if (r46) goto label_0x29932c;

label_0x29938c: ;
    if ((r46 + 1) < v8) goto label_0x29929c;
    r47 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x240, &local_0x6d0, 16);
    if (r47) goto label_0x299298;
    r48 = hook_or_fn_0x29a5d4(0, 0, r31, &local_0x6d0);
    r49 = hook_or_fn_0x29ace8(v8[0], r48, r31, &local_0x6d0);
    r50 = DYMsg(r26, @selector(addObject:), r49);
    if ((r48 + 1) < v8) goto label_0x299218;
    r51 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x280, &local_0x750, 16);
    if (r51) goto label_0x299214;
    r52 = DYMsg(self, @selector(setLastTeams:), r26);

label_0x299428: ;
    r53 = DYMsg(self, @selector(lastTeams));
    goto label_0x299ec8;
    r54 = DYMsg(self, @selector(setFrozen:), 0);
    r55 = DYMsg(self, @selector(primary));
    r56 = DYMsg(r55, @selector(teams));
    r57 = DYMsg(self, @selector(primary));
    r58 = DYMsg(r57, @selector(seats));
    r59 = hook_or_fn_0x2a1970(r56, 0);
    r60 = DYMsg(r59, @selector(mutableCopy));
    r61 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r62 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x300, (v29 - 0xe0), 16);
    if (!r62) goto label_0x299540;

label_0x2994dc: ;

label_0x2994e0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2994f0;
    r63 = DYCallSDK(objc_enumerationMutation, r60);

label_0x2994f0: ;
    r64 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r65 = hook_or_fn_0x2a1c1c(r64, @"id");
    if (!r65) goto label_0x299524;
    r66 = DYMsg(r61, @selector(addObject:), r65);
    if ((0 + 1) < r62) goto label_0x2994e0;
    r67 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x300, (v29 - 0xe0), 16);
    if (r67) goto label_0x2994dc;
    r68 = hook_or_fn_0x2b3f54(r58, 0, &local_0x300, (v29 - 0xe0));
    r69 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, &local_0x7f0, 16);
    if (!r69) goto label_0x299638;

label_0x299590: ;

label_0x299594: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2995a4;
    r70 = DYCallSDK(objc_enumerationMutation, r68);

label_0x2995a4: ;
    r71 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r72 = DYMsg(r61, @selector(containsObject:), r71);
    if ((r72 & 1)) goto label_0x299618;
    r73 = DYMsg(r61, @selector(addObject:), r71);
    r74 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x7e0, &local_0x7d0, 2);
    r75 = DYMsg(r60, @selector(addObject:), r74);
    if ((0 + 1) < r69) goto label_0x299594;
    r76 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, &local_0x7f0, 16);
    if (r76) goto label_0x299590;
    r77 = DYMsg(teamsForAnchor, @selector(objectForKeyedSubscript:), @"uid");
    r78 = hook_or_fn_0x2a1c1c(r77, @"uid", &local_0x7f0);
    r79 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    if (!r78) goto label_0x29969c;
    r80 = DYMsg(r79, @selector(addObject:), r78);

label_0x29969c: ;
    r81 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x5d0, 16);
    if (!r81) goto label_0x299748;

label_0x2996d0: ;

label_0x2996d4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2996e4;
    r82 = DYCallSDK(objc_enumerationMutation, r60);

label_0x2996e4: ;
    r83 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r84 = hook_or_fn_0x2a1c1c(r83, @"id");
    if (!r84) goto label_0x29971c;
    r85 = DYMsg(r79, @selector(addObject:), r84);
    r86 = DYMsg(r79, @selector(count));
    if (r86 == 8) goto label_0x299748;
    if ((0 + 1) < r81) goto label_0x2996d4;
    r87 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x5d0, 16);
    if (r87) goto label_0x2996d0;
    r88 = DYMsg(r79, @selector(array));
    r89 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), r88);
    r90 = DYMsg(self, @selector(setWanted:), r89);
    r91 = DYMsg(self, @selector(rooms));
    r92 = DYMsg(r91, @selector(allKeys));
    r93 = DYMsg(r92, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x550, 16);
    if (!r93) goto label_0x2998b0;

label_0x2997c8: ;

label_0x2997cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2997dc;
    r94 = DYCallSDK(objc_enumerationMutation, r92);

label_0x2997dc: ;
    r95 = DYMsg(self, @selector(wanted));
    r96 = DYMsg(r95, @selector(containsObject:), v8[0]);
    if ((r96 & 1)) goto label_0x299894;
    r97 = DYMsg(self, @selector(rooms));
    r98 = DYMsg(r97, @selector(objectForKeyedSubscript:), v8[0]);
    r99 = DYMsg(r98, @selector(setChanged:), 0);
    r100 = DYMsg(self, @selector(rooms));
    r101 = DYMsg(r100, @selector(objectForKeyedSubscript:), v8[0]);
    r102 = DYMsg(r101, @selector(close));
    r103 = DYMsg(self, @selector(rooms));
    r104 = DYMsg(r103, @selector(removeObjectForKey:), v8[0]);
    r105 = DYMsg(self, @selector(metadata));
    r106 = DYMsg(r105, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r93) goto label_0x2997cc;
    r107 = DYMsg(r92, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x550, 16);
    if (r107) goto label_0x2997c8;
    r108 = DYMsg(self, @selector(requests));
    r109 = DYMsg(r108, @selector(allKeys));
    r110 = DYMsg(r109, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x4d0, 16);
    if (!r110) goto label_0x299990;

label_0x2998f4: ;

label_0x2998f8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x299908;
    r111 = DYCallSDK(objc_enumerationMutation, r109);

label_0x299908: ;
    r112 = DYMsg(self, @selector(wanted));
    r113 = DYMsg(r112, @selector(containsObject:), v8[0]);
    if ((r113 & 1)) goto label_0x299974;
    r114 = DYMsg(self, @selector(requests));
    r115 = DYMsg(r114, @selector(objectForKeyedSubscript:), v8[0]);
    r116 = DYMsg(r115, @selector(cancel));
    r117 = DYMsg(self, @selector(requests));
    r118 = DYMsg(r117, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r110) goto label_0x2998f8;
    r119 = DYMsg(r109, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x4d0, 16);
    if (r119) goto label_0x2998f4;
    r120 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r121 = DYMsg(r79, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x450, 16);
    if (!r121) goto label_0x299eac;

label_0x2999c0: ;

label_0x2999c4: ;
    if ((*DYVal(v8)) == r26) goto label_0x2999d4;
    r122 = DYCallSDK(objc_enumerationMutation, r79);

label_0x2999d4: ;
    r123 = DYMsg(v8[0], @selector(isEqual:), r78);
    r124 = DYMsg(self, @selector(primary));
    if ((r123 & 1)) goto label_0x299a64;
    r125 = DYMsg(r124, @selector(battleFinished));
    if ((r125 & 1)) goto label_0x299a40;
    r126 = DYMsg(profiles, @selector(objectForKeyedSubscript:), v8[0]);
    r127 = DYMsg(self, @selector(resolveAnchor:profile:), v8[0], r126);

label_0x299a40: ;
    r128 = DYMsg(self, @selector(rooms));
    r129 = DYMsg(r128, @selector(objectForKeyedSubscript:), v8[0]);
    r130 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x3d0, 16);
    if (!r130) goto label_0x299afc;

label_0x299a88: ;

label_0x299a8c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x299a9c;
    r131 = DYCallSDK(objc_enumerationMutation, r60);

label_0x299a9c: ;
    r132 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r133 = DYMsg(r132, @selector(isEqual:), v8[0]);
    if (r133) goto label_0x299af0;
    if ((0 + 1) < r130) goto label_0x299a8c;
    r134 = DYMsg(r60, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x3d0, 16);
    if (r134) goto label_0x299a88;
    goto label_0x299af4;

label_0x299af4: ;
    goto label_0x299b00;

label_0x299afc: ;
    r135 = DYMsg(0, @selector(mutableCopy));
    if (!r135) goto label_0x299b1c;
    goto label_0x299b54;

label_0x299b1c: ;
    r136 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x3c8, &local_0x3c0, 1);
    r137 = DYMsg(r136, @selector(mutableCopy));
    r138 = DYMsg(r129, @selector(giftLedger));
    r139 = DYMsg(r138, @selector(rowsForAnchor:), v8[0]);
    r140 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    if ((r123 & 1)) goto label_0x299c98;
    r141 = DYMsg(r2, @selector(length));
    if (!r141) goto label_0x299c98;
    r142 = DYMsg(r129, @selector(battle));
    r143 = DYMsg(r142, @selector(isEqual:), r2);
    if (!r143) goto label_0x299c94;
    r144 = DYMsg(r129, @selector(battleFinished));
    if ((r144 & 1)) goto label_0x299c98;
    r145 = DYMsg(r129, @selector(teams));
    r146 = DYMsg(r145, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x340, 16);
    if (!r146) goto label_0x299c8c;

label_0x299bfc: ;
    if ((*DYVal(v8)) == (*DYVal(r123))) goto label_0x299c0c;
    r147 = DYCallSDK(objc_enumerationMutation, r145);

label_0x299c0c: ;
    r148 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r149 = DYMsg(r148, @selector(isEqual:), v8[0]);
    if (!r149) goto label_0x299c6c;
    r150 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r151 = hook_or_fn_0x2a1970(r150, @"members");
    r152 = DYMsg(r140, @selector(addObjectsFromArray:), r151);
    if ((0 + 1) < r146) goto label_0x299c00;
    r153 = DYMsg(r145, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x340, 16);
    if (r153) goto label_0x299bfc;

label_0x299c8c: ;

label_0x299c98: ;
    r154 = DYMsg(0, @selector(objectForKeyedSubscript:), @"members");
    r155 = hook_or_fn_0x2a1970(r154, @"members");
    r156 = DYMsg(r140, @selector(addObjectsFromArray:), r155);
    r157 = DYMsg(r129, @selector(audienceScores));
    r158 = hook_or_fn_0x29a5d4(r140, r157, r139);
    r159 = hook_or_fn_0x29ace8(r137, r158, r139);
    r160 = DYMsg(r159, @selector(mutableCopy));
    r161 = DYMsg(self, @selector(metadata));
    r162 = DYMsg(r161, @selector(objectForKeyedSubscript:), v8[0]);
    r163 = DYMsg(r162, @selector(mutableCopy));
    if (!r163) goto label_0x299d5c;
    goto label_0x299d64;
    r164 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r165 = DYMsg(r129, @selector(giftLedger));
    r166 = DYMsg(r165, @selector(startedAt));
    if (!r166) goto label_0x299dd4;
    r167 = DYMsg(r129, @selector(giftLedger));
    r168 = DYMsg(r167, @selector(startedAt));
    r169 = DYMsg(r164, @selector(setObject:forKeyedSubscript:), r168, @"startedAt");

label_0x299dd4: ;
    r170 = DYMsg(r129, @selector(giftLedger));
    r171 = DYMsg(r170, @selector(incomplete));
    r172 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r171);
    r173 = DYMsg(r164, @selector(setObject:forKeyedSubscript:), r172, @"incomplete");
    r174 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r123);
    r175 = DYMsg(r164, @selector(setObject:forKeyedSubscript:), r174, @"primary");
    r176 = DYMsg(self, @selector(metadata));
    r177 = DYMsg(r176, @selector(setObject:forKeyedSubscript:), r164, v8[0]);
    r178 = DYMsg(r120, @selector(addObject:), r160);
    if ((r176 + 1) < v8) goto label_0x2999c4;
    r179 = DYMsg(r79, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x450, 16);
    if (r179) goto label_0x2999c0;

label_0x299eac: ;
    r180 = DYMsg(r79, @selector(setLastTeams:), v2);
    if (stack_chk_guard != v8) goto label_0x299eec;
    return r120;

label_0x299eec: ;

label_0x2990cc: ;
label_0x2990e8: ;
label_0x299380: ;
label_0x2993ac: ;
label_0x29940c: ;
label_0x299424: ;
label_0x299440: ;
label_0x299444: ;
label_0x299524: ;
label_0x299540: ;
label_0x299618: ;
label_0x299638: ;
label_0x29971c: ;
label_0x299748: ;
label_0x299894: ;
label_0x2998b0: ;
label_0x299974: ;
label_0x299990: ;
label_0x299a64: ;
label_0x299af0: ;
label_0x299b00: ;
label_0x299b54: ;
label_0x299c00: ;
label_0x299c6c: ;
label_0x299c94: ;
label_0x299d5c: ;
label_0x299d64: ;
label_0x299ec8: ;
    return (id)DYVal();
}

// [0x299ef0..0x29a288]
- (id)giftDetailsForAnchor:(id)giftDetailsForAnchor user:(id)user {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x29a4d0(user, v30, giftDetailsForAnchor, user);
    r2 = DYMsg(self, @selector(lastTeams));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r3) goto label_0x29a060;

label_0x299f64: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x299f78;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x299f78: ;
    r5 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r6 = DYMsg(r5, @selector(isEqual:), giftDetailsForAnchor);
    if (!r6) goto label_0x29a044;
    r7 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r8) goto label_0x29a040;

label_0x299fcc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x299fdc;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x299fdc: ;
    if (!r1) goto label_0x29a00c;
    r10 = hook_or_fn_0x29a4d0(v8[0]);
    r11 = DYMsg(r10, @selector(isEqual:), r1);
    if (r11) goto label_0x29a028;
    if ((0 + 1) < r8) goto label_0x299fd0;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r12) goto label_0x299fcc;
    goto label_0x29a034;

label_0x29a034: ;
    if ((0 + 1) < r10) goto label_0x299f6c;
    r13 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r13) goto label_0x299f64;
    goto label_0x29a064;

label_0x29a060: ;
    r14 = DYMsg(self, @selector(metadata));
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), (0 + 1));
    r16 = DYMsg(r15, @selector(mutableCopy));
    if (!r16) goto label_0x29a0a4;
    goto label_0x29a0ac;
    r17 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r18 = DYMsg(r17, @selector(setObject:forKeyedSubscript:), ((0 == 0) ? ((user == 0) ? DYVal(NSDictionary0__struct ) : DYVal(user)) : 0), @"user");
    r19 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"primary");
    r20 = DYMsg(r19, @selector(boolValue));
    if (!(r20 & 1)) goto label_0x29a124;
    r21 = DYMsg(self, @selector(primary));
    r22 = DYMsg(r21, @selector(giftLedger));
    goto label_0x29a158;

label_0x29a124: ;
    r23 = DYMsg(self, @selector(rooms));
    r24 = DYMsg(r23, @selector(objectForKeyedSubscript:), (0 + 1));
    r25 = DYMsg(r24, @selector(giftLedger));
    r26 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"user");
    r27 = DYMsg(r26, @selector(mutableCopy));
    r28 = DYMsg((0 + 1), @selector(length));
    if (!r28) goto label_0x29a198;
    r29 = DYMsg(r27, @selector(setObject:forKeyedSubscript:), (0 + 1), @"recipientUID");

label_0x29a198: ;
    r30 = DYMsg(self, @selector(frozen));
    if (!(((r25 != 0) ? r30 : (0 + 1)) & 1)) goto label_0x29a1e8;
    r31 = DYMsg(((0 == 0) ? DYVal(user ) : DYVal(0)), @selector(objectForKeyedSubscript:), @"gifts");
    r32 = hook_or_fn_0x2a1970(r31, @"gifts");
    goto label_0x29a1fc;
    r33 = DYMsg(r25, @selector(giftsForUser:), r27);

label_0x29a1fc: ;
    r34 = DYMsg(r17, @selector(setObject:forKeyedSubscript:), r33, @"gifts");
    if (!((r25 != 0) ? r30 : (0 + 1))) goto label_0x29a218;
    r35 = DYMsg(self, @selector(frozen));
    r36 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r35);
    r37 = DYMsg(r17, @selector(setObject:forKeyedSubscript:), r36, @"finished");
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x29a284;
    return r17;

label_0x29a284: ;

label_0x299f6c: ;
label_0x299fd0: ;
label_0x29a00c: ;
label_0x29a028: ;
label_0x29a040: ;
label_0x29a044: ;
label_0x29a064: ;
label_0x29a0a4: ;
label_0x29a0ac: ;
label_0x29a158: ;
label_0x29a1e8: ;
label_0x29a218: ;
    return (id)DYVal();
}

// [0x29a288..0x29a3a4]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x50, local_0x98;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self[0x20], @selector(allValues));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xc8), 16);
    if (!r2) goto label_0x29a304;

label_0x29a2cc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x29a2dc;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x29a2dc: ;
    r4 = DYMsg(v8[0], @selector(setChanged:), 0);
    r5 = DYMsg(v8[0], @selector(close));
    if ((0 + 1) < r2) goto label_0x29a2d0;
    r6 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xc8), 16);
    if (r6) goto label_0x29a2cc;
    r7 = DYMsg(self[0x28], @selector(allValues));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x98, 16);
    if (!r8) goto label_0x29a364;

label_0x29a330: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x29a340;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(cancel));
    if ((0 + 1) < r8) goto label_0x29a334;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x98, 16);
    if (r11) goto label_0x29a330;
    r12 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAPKContributions")), @selector(dealloc));
    if (stack_chk_guard != 0x85e000) goto label_0x29a3a0;
    return;

label_0x29a3a0: ;

label_0x29a2d0: ;
label_0x29a304: ;
label_0x29a334: ;
label_0x29a340: ;
label_0x29a364: ;
    return;
}

// [0x29a3a4..0x29a3a8]
- (id /* block */)changed {
    return self->_changed;
}

// [0x29a3a8..0x29a3ac]
- (void)setChanged:(id /* block */)changed {
    self->_changed = changed;
    return;
}

// [0x29a3ac..0x29a3b0]
- (id)primary {
    return self->_primary;
}

// [0x29a3b0..0x29a3cc]
- (void)setPrimary:(id)primary {
    self->_primary = primary;
    return;
}

// [0x29a3cc..0x29a3d0]
- (id)rooms {
    return self->_rooms;
}

// [0x29a3d0..0x29a3ec]
- (void)setRooms:(id)rooms {
    self->_rooms = rooms;
    return;
}

// [0x29a3ec..0x29a3f0]
- (id)requests {
    return self->_requests;
}

// [0x29a3f0..0x29a40c]
- (void)setRequests:(id)requests {
    self->_requests = requests;
    return;
}

// [0x29a40c..0x29a410]
- (id)retryAt {
    return self->_retryAt;
}

// [0x29a410..0x29a42c]
- (void)setRetryAt:(id)retryAt {
    self->_retryAt = retryAt;
    return;
}

// [0x29a42c..0x29a430]
- (id)failures {
    return self->_failures;
}

// [0x29a430..0x29a44c]
- (void)setFailures:(id)failures {
    self->_failures = failures;
    return;
}

// [0x29a44c..0x29a450]
- (id)metadata {
    return self->_metadata;
}

// [0x29a450..0x29a46c]
- (void)setMetadata:(id)metadata {
    self->_metadata = metadata;
    return;
}

// [0x29a46c..0x29a470]
- (id)wanted {
    return self->_wanted;
}

// [0x29a470..0x29a474]
- (void)setWanted:(id)wanted {
    self->_wanted = wanted;
    return;
}

// [0x29a474..0x29a478]
- (id)battle {
    return self->_battle;
}

// [0x29a478..0x29a47c]
- (void)setBattle:(id)battle {
    self->_battle = battle;
    return;
}

// [0x29a47c..0x29a480]
- (id)lastTeams {
    return self->_lastTeams;
}

// [0x29a480..0x29a484]
- (void)setLastTeams:(id)lastTeams {
    self->_lastTeams = lastTeams;
    return;
}

// [0x29a484..0x29a488]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x29a488..0x29a48c]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x29a48c..0x29a490]
- (BOOL)frozen {
    return self->_frozen;
}

// [0x29a490..0x29a494]
- (void)setFrozen:(BOOL)frozen {
    self->_frozen = frozen;
    return;
}


@end
