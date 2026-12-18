// ============================================================================
//  DKCommentHeaderState.mm
//  Subsystem : DK / Features
//  Hierarchy : DKCommentHeaderState : NSObject
//  Layout    : Binary Class @ 0x8840f8 | Instance Size: 120 bytes
//  Members   : 19 ivars, 19 properties, 39 methods, 13 helper/hook funcs
//  Class Refs: NSArray, NSCharacterSet, NSDictionary, NSMutableArray, NSMutableOrderedSet, NSNull, NSNumber, NSString (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x22b08c..0x22b8e8] // Refs: NSArray, NSCharacterSet, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x22b08c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75;
    DYVal local_0x118, local_0x140, local_0x168, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v2, v29, v30, v8, v9;
    r1 = hook_or_fn_0x22a318(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x22b944(r1, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"user_auto_light_up_list");
    if (!r3) goto label_0x22b0f8;
    goto label_0x22b144;

label_0x22b0f8: ;
    r4 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"userAutoLightUpList");
    if (!r4) goto label_0x22b124;
    goto label_0x22b140;

label_0x22b124: ;
    r5 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"userAutoLightUpListArray");
    r6 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"has_more");
    if (!r6) goto label_0x22b174;
    goto label_0x22b190;

label_0x22b174: ;
    r7 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"hasMore");
    r8 = hook_or_fn_0x22b9d0(r1, @"hasMore");
    if (!r8) goto label_0x22b7ac;
    r9 = hook_or_fn_0x22bac0(r2, @"hasMore");
    if (!r9) goto label_0x22b1b8;
    r10 = hook_or_fn_0x22b9d0(r2, @"hasMore");
    if (!r10) goto label_0x22b7ac;
    r11 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r5, r11, @"hasMore");
    if (!(r12 & 1)) goto label_0x22b7ac;
    r13 = DYMsg(r5, @selector(count));
    if (r13 > 0xc8) goto label_0x22b7ac;
    if (r7) goto label_0x22b1f0;
    r14 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x22b1f0: ;
    r15 = DYMsg(@[@(9007199261256542), @(0x801600), @"0", @"1"], @selector(containsObject:), r14);
    if (!r7) goto label_0x22b7a4;
    if (!r15) goto label_0x22b7ac;

label_0x22b208: ;
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r17 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r18 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (!r18) goto label_0x22b7ec;

label_0x22b25c: ;

label_0x22b260: ;
    if ((*DYVal(v8)) == v9) goto label_0x22b270;
    r19 = DYCallSDK(objc_enumerationMutation, r5);

label_0x22b270: ;
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r20);
    if (!(r21 & 1)) goto label_0x22b7dc;
    r22 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"anchor_info");
    if (r22) goto label_0x22b2c0;
    r23 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"anchorInfo");

label_0x22b2c0: ;
    r24 = hook_or_fn_0x22a1ac();
    if (r22) goto label_0x22b2d8;
    r25 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"user_fansclub_info");
    if (r25) goto label_0x22b318;
    r26 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"userFansclubInfo");

label_0x22b318: ;
    r27 = hook_or_fn_0x22a1ac();
    if (r25) goto label_0x22b330;
    r28 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"id_str");
    if (r28) goto label_0x22b364;
    r29 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"idStr");

label_0x22b364: ;
    r30 = hook_or_fn_0x22bb20();
    if (r28) goto label_0x22b37c;
    r31 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"level");
    r32 = hook_or_fn_0x22a150(r31, @"level");
    r33 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"status");
    r34 = hook_or_fn_0x22a150(r33, @"status");
    if (!r30) goto label_0x22b73c;
    r35 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"idStr");
    if (!r35) goto label_0x22b41c;
    r36 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"idStr");
    r37 = hook_or_fn_0x22bb20(r36, @"idStr");
    r38 = DYMsg(r37, @selector(isEqual:), r30);
    if (!r38) goto label_0x22b4e4;

label_0x22b41c: ;
    r39 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"anchorId");
    if (!r39) goto label_0x22b46c;
    r40 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"anchorId");
    r41 = hook_or_fn_0x22bb20(r40, @"anchorId");
    r42 = DYMsg(r41, @selector(isEqual:), r30);
    if (!r42) goto label_0x22b4ec;

label_0x22b46c: ;
    r43 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"anchor_id");
    if (!r43) goto label_0x22b4b8;
    r44 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"anchor_id");
    r45 = hook_or_fn_0x22bb20(r44, @"anchor_id");
    r46 = DYMsg(r45, @selector(isEqual:), r30);
    if (!r46) goto label_0x22b4f4;

label_0x22b4b8: ;
    r47 = DYMsg(@[@"0", @"1", @"2", @"20"], @selector(containsObject:), ((r34 == 0) ? DYVal(@"" ) : DYVal(r34)));
    if (r43) goto label_0x22b4f8;
    if (r39) goto label_0x22b508;
    goto label_0x22b528;

label_0x22b4e4: ;
    goto label_0x22b530;

label_0x22b4ec: ;
    goto label_0x22b508;

label_0x22b4f4: ;
    if (!r39) goto label_0x22b528;
    if (!r35) goto label_0x22b520;
    goto label_0x22b530;

label_0x22b520: ;
    goto label_0x22b538;

label_0x22b528: ;
    if (!r35) goto label_0x22b538;
    if (!(1 & 1)) goto label_0x22b550;
    goto label_0x22b740;

label_0x22b550: ;
    r48 = DYMsg(@[@"0", @"20"], @selector(containsObject:), r34);
    if (!r48) goto label_0x22b574;
    r49 = DYMsg(r17, @selector(addObject:), r30);
    goto label_0x22b740;
    r50 = DYMsg(r32, @selector(length));
    if (!r50) goto label_0x22b73c;
    r51 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789");
    r52 = DYMsg(r51, @selector(invertedSet));
    r53 = DYMsg(r32, @selector(rangeOfCharacterFromSet:), r52);
    if (r53 != 9223372036854775807) goto label_0x22b76c;
    r54 = DYMsg(r32, @selector(integerValue));
    if (r54 <= 0) goto label_0x22b77c;
    r55 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"nickname");
    r56 = hook_or_fn_0x22a150(r55, @"nickname");
    r57 = DYMsg(r56, @selector(length));
    if (r57 < 0x79) goto label_0x22b62c;
    r58 = DYMsg(r56, @selector(substringToIndex:), 120);

label_0x22b62c: ;
    r59 = DYMsg(r58, @selector(length));
    if (r59) goto label_0x22b674;
    r60 = DYMsg(@"主播 ", @selector(stringByAppendingString:), r30);

label_0x22b674: ;
    r61 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r54);
    r62 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x168, &local_0x140, 5);
    r63 = DYMsg(r62, @selector(mutableCopy));
    if (r59) goto label_0x22b6f8;

label_0x22b6f8: ;
    r64 = hook_or_fn_0x22bbbc(r24);
    r65 = DYMsg(r64, @selector(count));
    if (!r65) goto label_0x22b724;
    r66 = DYMsg(r63, @selector(setObject:forKeyedSubscript:), r64, @"avatarURLs");

label_0x22b724: ;
    r67 = DYMsg(r16, @selector(addObject:), r63);
    goto label_0x22b784;

label_0x22b73c: ;
    if ((0 + 1) < v8) goto label_0x22b260;
    goto label_0x22b790;

label_0x22b76c: ;
    goto label_0x22b788;

label_0x22b77c: ;
    r68 = DYMsg(r17, @selector(addObject:), r30);

label_0x22b784: ;

label_0x22b788: ;
    goto label_0x22b740;

label_0x22b790: ;
    r69 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (r69) goto label_0x22b25c;
    goto label_0x22b7f0;
    if ((r59 & 1)) goto label_0x22b208;

label_0x22b7ac: ;
    if (stack_chk_guard != v8) goto label_0x22b8e4;
    return 0;

label_0x22b7dc: ;
    goto label_0x22b8d0;

label_0x22b7ec: ;
    r70 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), v2);
    r71 = DYMsg(r5, @selector(count));
    r72 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r71);
    r73 = hook_or_fn_0x22bef0(r24, r71);
    r74 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r73);
    r75 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x118, &local_0xf0, 5);
    goto label_0x22b7b0;

label_0x22b8e4: ;

label_0x22b140: ;
label_0x22b144: ;
label_0x22b190: ;
label_0x22b1b8: ;
label_0x22b2d8: ;
label_0x22b330: ;
label_0x22b37c: ;
label_0x22b4f8: ;
label_0x22b508: ;
label_0x22b530: ;
label_0x22b538: ;
label_0x22b574: ;
label_0x22b740: ;
label_0x22b7a4: ;
label_0x22b7b0: ;
label_0x22b7f0: ;
label_0x22b8d0: ;
    return (DYVal)DYVal();
}

// [0x22b8e8..0x22b944] // GlobalBlock struct @ 0x743bc0
DYVal __global_block_invoke_0x22b8e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r2 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"uid");
    r3 = DYMsg(r1, @selector(compare:), r2);
    return r3;
}

// [0x22b944..0x22b9d0] // Refs: NSDictionary
DYVal hook_or_fn_0x22b944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal cond;
    r1 = hook_or_fn_0x22a318(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"data");
    if (!r2) goto label_0x22b988;
    goto label_0x22b9a4;

label_0x22b988: ;
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"data_p");
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"data_p");
    return ((cond != 0) ? DYVal(r3 ) : DYVal(r1));

label_0x22b9a4: ;
    return (DYVal)DYVal();
}

// [0x22b9d0..0x22bac0]
DYVal hook_or_fn_0x22b9d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = hook_or_fn_0x22bac0(arg0, v30, arg2, arg3);
    if (!r1) goto label_0x22ba40;
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"status_code");
    if (!r2) goto label_0x22ba48;
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"status_code");
    r4 = hook_or_fn_0x22a150(r3, v30, @"status_code", arg3);
    r5 = DYMsg(r4, @selector(isEqual:), @"0");
    if (r5) goto label_0x22ba48;
    goto label_0x22ba98;

label_0x22ba40: ;
    goto label_0x22baa4;
    r6 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"statusCode");
    if (!r6) goto label_0x22bab4;
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"statusCode");
    r8 = hook_or_fn_0x22a150(r7, @"statusCode");
    r9 = DYMsg(r8, @selector(isEqual:), @"0");
    if (!r2) goto label_0x22baa0;
    return r9;

label_0x22bab4: ;
    if (r2) goto label_0x22ba98;
    goto label_0x22baa0;

label_0x22ba48: ;
label_0x22ba98: ;
label_0x22baa0: ;
label_0x22baa4: ;
    return (DYVal)DYVal();
}

// [0x22bac0..0x22bb20]
DYVal hook_or_fn_0x22bac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"status_code");
    if (!r1) goto label_0x22baf4;
    goto label_0x22bb0c;
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"statusCode");
    return (r2 != 0);

label_0x22baf4: ;
label_0x22bb0c: ;
    return (DYVal)DYVal();
}

// [0x22bb20..0x22bbbc] // Refs: NSCharacterSet
DYVal hook_or_fn_0x22bb20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x22a150(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x22bb94;
    r3 = DYMsg(r1, @selector(length));
    if (r3 > 20) goto label_0x22bb94;
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r5 = DYMsg(r4, @selector(invertedSet));
    r6 = DYMsg(r1, @selector(rangeOfCharacterFromSet:), r5);
    if (r6 != 9223372036854775807) goto label_0x22bb9c;
    r7 = DYMsg(r1, @selector(longLongValue));
    goto label_0x22bba0;

label_0x22bb94: ;
    goto label_0x22bbac;

label_0x22bb9c: ;
    return 0;

label_0x22bba0: ;
label_0x22bbac: ;
    return (DYVal)DYVal();
}

// [0x22bbbc..0x22bef0] // Refs: NSArray, NSDictionary, NSMutableOrderedSet, NSString
DYVal hook_or_fn_0x22bbbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x40, local_0x88, local_0x90;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(orderedSet));
    r2 = DYMsg(@[@"avatar_thumb", @"avatarThumb", @"avatar_medium", @"avatarMedium", @"avatar_large", @"avatarLarge"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (!r2) goto label_0x22beb4;

label_0x22bc1c: ;

label_0x22bc20: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x22bc38;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"avatar_thumb", @"avatarThumb", @"avatar_medium", @"avatarMedium", @"avatar_large", @"avatarLarge"]);

label_0x22bc38: ;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), v8[0]);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, v8[0]);
    if (!(r6 & 1)) goto label_0x22bcb4;
    r7 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"url_list");
    if (r7) goto label_0x22bc9c;
    r8 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"URLListArray");
    if (r7) goto label_0x22bcac;
    goto label_0x22bcb8;

label_0x22bcb4: ;
    r9 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r4, r9);
    if ((r10 & 1)) goto label_0x22bcf8;
    if (!r4) goto label_0x22bcf4;
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x88, 1);
    goto label_0x22bcfc;

label_0x22bcfc: ;
    r12 = NSArray0__struct.count;
    if (0 >= ((r12 < 8) ? DYVal(r12 ) : DYVal(8))) goto label_0x22be78;
    r13 = DYMsg(NSArray0__struct, @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg(objc_getClass("NSString"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, 0);
    if (!(r15 & 1)) goto label_0x22be10;
    r16 = DYMsg(r13, @selector(length));
    if (!r16) goto label_0x22be10;
    r17 = DYMsg(r13, @selector(length));
    if (r17 > 0x800) goto label_0x22be10;
    r18 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), r13);
    r19 = DYMsg(r18, @selector(scheme));
    r20 = DYMsg(r19, @selector(lowercaseString));
    r21 = DYMsg(r20, @selector(isEqual:), @"https");
    if (!r21) goto label_0x22bdf8;
    r22 = DYMsg(r18, @selector(host));
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x22bddc;
    r24 = DYMsg(r18, @selector(user));
    if (r24) goto label_0x22bdd8;
    r25 = DYMsg(r18, @selector(password));
    if (!r25) goto label_0x22be1c;

label_0x22bdd8: ;
    goto label_0x22be00;
    r26 = DYMsg(r1, @selector(count));
    if (r26 == 4) goto label_0x22be5c;
    goto label_0x22bd00;

label_0x22be1c: ;
    r27 = DYMsg(r18, @selector(URL));
    if (!r27) goto label_0x22be00;
    r28 = DYMsg(@selector(iconOnlyMode), @selector(addObject:), r13);
    goto label_0x22be00;

label_0x22be5c: ;
    r29 = DYMsg(@selector(iconOnlyMode), @selector(array));
    if ((0 + 1) < ((r12 < 8) ? DYVal(r12 ) : DYVal(8))) goto label_0x22becc;
    if ((r19 + 1) < r2) goto label_0x22bc20;
    r30 = DYMsg(@[@"avatar_thumb", @"avatarThumb", @"avatar_medium", @"avatarMedium", @"avatar_large", @"avatarLarge"], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x90, 16);
    if (r30) goto label_0x22bc1c;

label_0x22beb4: ;
    r31 = DYMsg(@selector(iconOnlyMode), @selector(array));
    goto label_0x22bed0;

label_0x22becc: ;
    if (stack_chk_guard != v8) goto label_0x22beec;
    return r29;

label_0x22beec: ;

label_0x22bc9c: ;
label_0x22bcac: ;
label_0x22bcb8: ;
label_0x22bcf4: ;
label_0x22bcf8: ;
label_0x22bd00: ;
label_0x22bddc: ;
label_0x22bdf8: ;
label_0x22be00: ;
label_0x22be10: ;
label_0x22be78: ;
label_0x22bed0: ;
    return (DYVal)DYVal();
}

// [0x22bef0..0x22bf4c] // Refs: NSNull
DYVal hook_or_fn_0x22bef0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (arg0) goto label_0x22bf24;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x22bf24: ;
    r2 = DYMsg(@[@(0x801600), @"1", @"true"], @selector(containsObject:), r1);
    if (arg0) goto label_0x22bf3c;
    return r2;

label_0x22bf3c: ;
    return (DYVal)DYVal();
}

// [0x22bf4c..0x22bf8c] // Refs: NSNumber
DYVal hook_or_fn_0x22bf4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x22bf78;
    r3 = DYMsg(arg0, @selector(doubleValue));
    goto label_0x22bf7c;

label_0x22bf78: ;
    return 0;

label_0x22bf7c: ;
    return (DYVal)DYVal();
}

// [0x22bf8c..0x22c0fc] // Refs: NSDictionary
DYVal hook_or_fn_0x22bf8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x30, local_0x58, local_0x8;
    DYVal stack_chk_guard, v29;
    r1 = hook_or_fn_0x22bb20(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x22c0d0;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x30, &local_0x8, 5);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x60), &local_0x58, 7);
    if (stack_chk_guard != @"official_lynx_ql") goto label_0x22c0f8;
    return r3;

label_0x22c0f8: ;

label_0x22c0d0: ;
    return (DYVal)DYVal();
}

// [0x22c0fc..0x22c144]
DYVal hook_or_fn_0x22c0fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x22a150(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(doubleValue));
    return r1;
}

// [0x22c144..0x22c258]
DYVal hook_or_fn_0x22c144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r2 = DYMsg(arg0[0x20], @selector(containsObject:), r1);
    r3 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"uid");
    r4 = DYMsg(arg0[0x20], @selector(containsObject:), r3);
    if (r2 == r4) goto label_0x22c1c0;
    goto label_0x22c244;

label_0x22c1c0: ;
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"level");
    r6 = DYMsg(r5, @selector(integerValue));
    r7 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"level");
    r8 = DYMsg(r7, @selector(integerValue));
    if (r6 != r8) goto label_0x22c23c;
    r9 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r10 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"uid");
    r11 = DYMsg(r9, @selector(compare:), r10);
    goto label_0x22c244;

label_0x22c23c: ;
    return ((r6 > r8) ? -1 : (-1 + 1));

label_0x22c244: ;
    return (DYVal)DYVal();
}

// [0x22c258..0x22c31c]
DYVal hook_or_fn_0x22c258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x229cfc(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(host));
    r3 = DYMsg(r2, @selector(lowercaseString));
    r4 = DYMsg(r3, @selector(isEqual:), @"webcast.amemv.com");
    if (!r4) goto label_0x22c308;
    r5 = DYMsg(r1, @selector(path));
    r6 = DYMsg(r5, @selector(hasSuffix:), @"/");
    if ((r6 & 1)) goto label_0x22c2f4;
    r7 = DYMsg(r5, @selector(stringByAppendingString:), @"/");

label_0x22c2f4: ;
    r8 = DYMsg(@[@"/webcast/user/profile/", @"/webcast/fansclub/user_auto_light_up_list/"], @selector(containsObject:), r7);
    goto label_0x22c30c;

label_0x22c308: ;
    return 0;

label_0x22c30c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKCommentHeaderState

@implementation DKCommentHeaderState

// [0x22c31c..0x22c330]
- (id)section {
    return self->_section;
}

// [0x22c330..0x22c334]
- (void)setSection:(id)section {
    self->_section = section;
    return;
}

// [0x22c334..0x22c348]
- (id)cell {
    return self->_cell;
}

// [0x22c348..0x22c34c]
- (void)setCell:(id)cell {
    self->_cell = cell;
    return;
}

// [0x22c34c..0x22c360]
- (id)model {
    return self->_model;
}

// [0x22c360..0x22c364]
- (void)setModel:(id)model {
    self->_model = model;
    return;
}

// [0x22c364..0x22c378]
- (id)leaf {
    return self->_leaf;
}

// [0x22c378..0x22c37c]
- (void)setLeaf:(id)leaf {
    self->_leaf = leaf;
    return;
}

// [0x22c37c..0x22c390]
- (id)countLabel {
    return self->_countLabel;
}

// [0x22c390..0x22c394]
- (void)setCountLabel:(id)countLabel {
    self->_countLabel = countLabel;
    return;
}

// [0x22c394..0x22c398]
- (id)key {
    return self->_key;
}

// [0x22c398..0x22c39c]
- (void)setKey:(id)key {
    self->_key = key;
    return;
}

// [0x22c39c..0x22c3a0]
- (NSInteger)mode {
    return self->_mode;
}

// [0x22c3a0..0x22c3a4]
- (void)setMode:(NSInteger)mode {
    self->_mode = mode;
    return;
}

// [0x22c3a4..0x22c3a8]
- (double)retainedHeight {
    return self->_retainedHeight;
}

// [0x22c3a8..0x22c3ac]
- (void)setRetainedHeight:(double)retainedHeight {
    self->_retainedHeight = retainedHeight;
    return;
}

// [0x22c3ac..0x22c3c0]
- (id)tabSection {
    return self->_tabSection;
}

// [0x22c3c0..0x22c3c4]
- (void)setTabSection:(id)tabSection {
    self->_tabSection = tabSection;
    return;
}

// [0x22c3c4..0x22c3c8]
- (id /* block */)nativeHeight {
    return self->_nativeHeight;
}

// [0x22c3c8..0x22c3cc]
- (void)setNativeHeight:(id /* block */)nativeHeight {
    self->_nativeHeight = nativeHeight;
    return;
}

// [0x22c3cc..0x22c3d0]
- (id /* block */)nativeTop {
    return self->_nativeTop;
}

// [0x22c3d0..0x22c3d4]
- (void)setNativeTop:(id /* block */)nativeTop {
    self->_nativeTop = nativeTop;
    return;
}

// [0x22c3d4..0x22c3d8]
- (double)height {
    return self->_height;
}

// [0x22c3d8..0x22c3dc]
- (void)setHeight:(double)height {
    self->_height = height;
    return;
}

// [0x22c3dc..0x22c3e0]
- (BOOL)onlyCount {
    return self->_onlyCount;
}

// [0x22c3e0..0x22c3e4]
- (void)setOnlyCount:(BOOL)onlyCount {
    self->_onlyCount = onlyCount;
    return;
}

// [0x22c3e4..0x22c3e8]
- (BOOL)hasBiz {
    return self->_hasBiz;
}

// [0x22c3e8..0x22c3ec]
- (void)setHasBiz:(BOOL)hasBiz {
    self->_hasBiz = hasBiz;
    return;
}

// [0x22c3ec..0x22c3f0]
- (BOOL)hasTopState {
    return self->_hasTopState;
}

// [0x22c3f0..0x22c3f4]
- (void)setHasTopState:(BOOL)hasTopState {
    self->_hasTopState = hasTopState;
    return;
}

// [0x22c3f4..0x22c3f8]
- (BOOL)collapsed {
    return self->_collapsed;
}

// [0x22c3f8..0x22c3fc]
- (void)setCollapsed:(BOOL)collapsed {
    self->_collapsed = collapsed;
    return;
}

// [0x22c3fc..0x22c400]
- (BOOL)scheduled {
    return self->_scheduled;
}

// [0x22c400..0x22c404]
- (void)setScheduled:(BOOL)scheduled {
    self->_scheduled = scheduled;
    return;
}

// [0x22c404..0x22c408]
- (BOOL)syncScheduled {
    return self->_syncScheduled;
}

// [0x22c408..0x22c40c]
- (void)setSyncScheduled:(BOOL)syncScheduled {
    self->_syncScheduled = syncScheduled;
    return;
}

// [0x22c40c..0x22c410]
- (id)regions {
    return self->_regions;
}

// [0x22c410..0x22c42c]
- (void)setRegions:(id)regions {
    self->_regions = regions;
    return;
}


@end
