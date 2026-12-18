// ============================================================================
//  DKDanmakuIdentity.mm
//  Subsystem : DK / Features
//  Hierarchy : DKDanmakuIdentity : NSObject
//  Layout    : Binary Class @ 0x884f08 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 3 methods, 30 helper/hook funcs
//  Class Refs: AWENetworkService, AWEUserService, HTSLivePBResponse_Header, IESLiveHTTPClientWrapper, NSArray, NSCharacterSet, NSData, NSDictionary (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2a5f18..0x2a605c] // Refs: NSDictionary
DYVal hook_or_fn_0x2a5f18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x2a4d9c(arg0, v30, arg2, arg3);
    r2 = hook_or_fn_0x2a50d0(r1, 1, arg2, arg3);
    r3 = hook_or_fn_0x2a1c1c(r2, 1, arg2, arg3);
    r4 = hook_or_fn_0x2a50d0(r1, 0x404, arg2, arg3);
    r5 = hook_or_fn_0x2a1c1c(r4, 0x404, arg2, arg3);
    if (!r3) goto label_0x2a5f98;
    if (!r5) goto label_0x2a5f98;
    r6 = DYMsg(r3, @selector(isEqual:), r5);
    if (!r6) goto label_0x2a6034;

label_0x2a5f98: ;
    if (!((r5 != 0) ? DYVal(r5 ) : DYVal(r3))) goto label_0x2a6034;
    r7 = hook_or_fn_0x2a5074(r1, 3);
    r8 = hook_or_fn_0x2a4ffc(r1, 9);
    r9 = hook_or_fn_0x2a6308(r8, 9);
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    goto label_0x2a6038;

label_0x2a6034: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x2a6058;
    return 0;

label_0x2a6058: ;

label_0x2a6038: ;
    return (DYVal)DYVal();
}

// [0x2a605c..0x2a6308] // Refs: NSCharacterSet, NSScanner, NSString
DYVal hook_or_fn_0x2a605c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x2a19ac(arg0, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x2a6098;
    goto label_0x2a62f4;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x2a61bc;
    r4 = DYMsg(arg0, @selector(stringByReplacingOccurrencesOfString:withString:), @",", @"");
    r5 = DYMsg(r4, @selector(stringByReplacingOccurrencesOfString:withString:), @"，", @"");
    r6 = DYMsg(r5, @selector(stringByReplacingOccurrencesOfString:withString:), @"+", @"");
    r7 = DYMsg(r6, @selector(stringByReplacingOccurrencesOfString:withString:), @"＋", @"");
    r8 = DYMsg(r7, @selector(stringByReplacingOccurrencesOfString:withString:), @"钻", @"");
    r9 = DYMsg(r8, @selector(stringByReplacingOccurrencesOfString:withString:), @"分", @"");
    r10 = DYMsg(r9, @selector(stringByReplacingOccurrencesOfString:withString:), @"音浪", @"");
    r11 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r12 = DYMsg(r10, @selector(stringByTrimmingCharactersInSet:), r11);
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x2a62f0;
    r14 = DYMsg(r12, @selector(hasSuffix:), @"亿");
    if (!(r14 & 1)) goto label_0x2a61c4;
    goto label_0x2a6238;
    goto label_0x2a62f4;

label_0x2a61c4: ;
    r15 = DYMsg(r12, @selector(hasSuffix:), @"万");
    if ((r15 & 1)) goto label_0x2a6238;
    r16 = DYMsg(r12, @selector(hasSuffix:), @"w");
    if ((r16 & 1)) goto label_0x2a6238;
    r17 = DYMsg(r12, @selector(hasSuffix:), @"W");
    if ((r17 & 1)) goto label_0x2a6238;
    r18 = DYMsg(r12, @selector(hasSuffix:), @"千");
    if ((r18 & 1)) goto label_0x2a6238;
    r19 = DYMsg(r12, @selector(hasSuffix:), @"k");
    if ((r19 & 1)) goto label_0x2a6238;
    r20 = DYMsg(r12, @selector(hasSuffix:), @"K");
    if (!r20) goto label_0x2a625c;
    r21 = DYMsg(r12, @selector(length));
    r22 = DYMsg(r12, @selector(substringToIndex:), (r21 - 1));

label_0x2a625c: ;
    r23 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r22);
    r24 = DYMsg(r23, @selector(scanDouble:), &local_0x8);
    if (!r24) goto label_0x2a62e8;
    r25 = DYMsg(r23, @selector(isAtEnd));
    if (!r25) goto label_0x2a62e8;
    if (@selector(iconOnlyMode) > 0) goto label_0x2a62e8;
    if (!1022) goto label_0x2a62e8;
    r26 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%llu");
    goto label_0x2a62ec;
    return @"";

label_0x2a6098: ;
label_0x2a61bc: ;
label_0x2a6238: ;
label_0x2a62e8: ;
label_0x2a62ec: ;
label_0x2a62f0: ;
label_0x2a62f4: ;
    return (DYVal)DYVal();
}

// [0x2a6308..0x2a64a0] // Refs: NSData, NSDictionary, NSMutableArray, NSString
DYVal hook_or_fn_0x2a6308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40, local_0x48, local_0x50, local_0x58, local_0x60;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x2a4d9c(arg0, v30, arg2, arg3);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r4 = hook_or_fn_0x2a1970(r3, v30, @(9007199261256542), arg3);
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x60, 16);
    if (!r5) goto label_0x2a63ec;

label_0x2a6378: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a6388;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = DYMsg(objc_getClass("NSData"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r7);
    if (!(r8 & 1)) goto label_0x2a63d4;
    r9 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (r9 > 0x1000) goto label_0x2a63d4;
    r10 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithData:encoding:), (*DYVal(v8))[0], 4);
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x2a63c4;
    r12 = DYMsg(r2, @selector(addObject:), r10);
    r13 = DYMsg(r2, @selector(count));
    if (r13 == 12) goto label_0x2a63ec;
    if ((0 + 1) < r5) goto label_0x2a637c;
    r14 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x60, 16);
    if (r14) goto label_0x2a6378;
    r15 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x48, &local_0x40, 1);
    r16 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x58, &local_0x50, 1);
    r17 = hook_or_fn_0x2a1c74(r16, r7, &local_0x58, &local_0x50);
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"avatarURLs");
    if (stack_chk_guard != @"url_list") goto label_0x2a649c;
    return r18;

label_0x2a649c: ;

label_0x2a637c: ;
label_0x2a6388: ;
label_0x2a63c4: ;
label_0x2a63d4: ;
label_0x2a63ec: ;
    return (DYVal)DYVal();
}

// [0x2a64a0..0x2a65d8] // GlobalBlock struct @ 0x745710
DYVal __global_block_invoke_0x2a64a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"rank");
    r2 = hook_or_fn_0x2a19ac(r1, arg1, @"rank", arg3);
    r3 = DYMsg(r2, @selector(UTF8String));
    r4 = DYCallSDK(strtoull, r3, 0, 10, arg3);
    r5 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"rank");
    r6 = hook_or_fn_0x2a19ac(r5, 0, @"rank", arg3);
    r7 = DYMsg(r6, @selector(UTF8String));
    r8 = DYCallSDK(strtoull, r7, 0, 10, arg3);
    if (!r4) goto label_0x2a6548;
    if (!r8) goto label_0x2a6548;
    if (r4 == r8) goto label_0x2a6548;
    goto label_0x2a65c4;

label_0x2a6548: ;
    if (((r4 < r8) ? -1 : (-1 + 1)) != r8) goto label_0x2a65b8;
    r9 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r10 = hook_or_fn_0x2a1c1c(r9, @"uid");
    r11 = DYMsg(arg2, @selector(objectForKeyedSubscript:), @"uid");
    r12 = hook_or_fn_0x2a1c1c(r11, @"uid");
    r13 = DYMsg(r10, @selector(compare:), r12);
    goto label_0x2a65c4;

label_0x2a65b8: ;
    return ((r13 == 0) ? 1 : (1 + 1));

label_0x2a65c4: ;
    return (DYVal)DYVal();
}

// [0x2a65d8..0x2a6670] // Refs: NSMutableData
DYVal hook_or_fn_0x2a65d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSMutableData"), @selector(new));
    if (!arg1) goto label_0x2a6620;
    r2 = hook_or_fn_0x2a6670(r1, 16, arg2, arg3);
    r3 = DYMsg(arg1, @selector(unsignedLongLongValue));
    r4 = hook_or_fn_0x2a6670(r1, r3, arg2, arg3);
    r5 = DYMsg(arg0, @selector(dataUsingEncoding:), 4);
    r6 = hook_or_fn_0x2a66c0(r1, 7, r5, arg3);
    if (!arg2) goto label_0x2a6658;
    r7 = hook_or_fn_0x2a66c0(r1, 8, arg2, arg3);
    return r1;

label_0x2a6620: ;
label_0x2a6658: ;
    return (DYVal)DYVal();
}

// [0x2a6670..0x2a66c0]
DYVal hook_or_fn_0x2a6670(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0xf;

label_0x2a668c: ;
    r1 = DYMsg(arg0, @selector(appendBytes:length:), &local_0xf, 1);
    if (arg1 > 0x7f) goto label_0x2a668c;
    return r1;
}

// [0x2a66c0..0x2a6710]
DYVal hook_or_fn_0x2a66c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v21;
    r1 = hook_or_fn_0x2a6670(arg0, v21, arg2, arg3);
    r2 = DYMsg(arg2, @selector(length));
    r3 = hook_or_fn_0x2a6670(arg0, r2, arg2, arg3);
    r4 = DYMsg(arg0, @selector(appendData:), arg2);
    return arg0;
}

// [0x2a6710..0x2a6864] // Refs: NSMutableData
DYVal hook_or_fn_0x2a6710(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x78, local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = (chkstk_darwin)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x2a6754;
    r3 = DYMsg(r1, @selector(length));
    if (r3 <= 0x400000) goto label_0x2a675c;

label_0x2a6754: ;
    goto label_0x2a6840;
    r4 = DYMsg(r1, @selector(bytes));
    r5 = DYMsg(r1, @selector(length));
    if (r5 < 2) goto label_0x2a6838;
    if ((*DYVal(r4)) != 31) goto label_0x2a6838;
    if (r4[0x1] != 0x8b) goto label_0x2a6838;
    r6 = DYMsg(r1, @selector(bytes));
    r7 = DYMsg(r1, @selector(length));
    r8 = DYCallSDK(inflateInit2_, &local_0x8, 31, "1.2.12", 112);
    if (r8) goto label_0x2a6840;
    r9 = DYMsg(objc_getClass("NSMutableData"), @selector(new));

label_0x2a67d8: ;
    if (0) goto label_0x2a6814;
    r10 = DYCallSDK(inflate, &local_0x8, 0);
    r11 = DYMsg(r9, @selector(appendBytes:length:), &local_0x78, (0x4000 - 0x4000));
    r12 = DYMsg(r9, @selector(length));
    if (r12 <= 0x400000) goto label_0x2a67d8;

label_0x2a6814: ;
    r13 = DYCallSDK(inflateEnd, &local_0x8);
    goto label_0x2a6840;
    if (stack_chk_guard != v8) goto label_0x2a6860;
    return r1;

label_0x2a6860: ;

label_0x2a675c: ;
label_0x2a6838: ;
label_0x2a6840: ;
    return (DYVal)DYVal();
}

// [0x2a6864..0x2a6b2c] // Refs: NSMutableString, NSString
DYVal hook_or_fn_0x2a6864(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r1) goto label_0x2a6970;

label_0x2a68a4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2a68b4;
    r2 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x2a68b4: ;
    r3 = hook_or_fn_0x2a19ac(v8[0]);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x2a68ec;
    r5 = hook_or_fn_0x2a6b2c(@"0", r3);
    goto label_0x2a6950;

label_0x2a68ec: ;
    r6 = hook_or_fn_0x2a1ab4(@"0");
    r7 = DYMsg(r6, @selector(hasPrefix:), @"-");
    if (!r7) goto label_0x2a6950;
    r8 = DYMsg(r6, @selector(substringFromIndex:), 1);
    r9 = hook_or_fn_0x2a6b2c(@"0", r8, 1);
    if ((0 + 1) < r1) goto label_0x2a68a8;
    r10 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r10) goto label_0x2a68a4;
    goto label_0x2a697c;

label_0x2a6970: ;
    r11 = DYMsg(@"0", @selector(length));
    r12 = DYMsg(@"0", @selector(length));
    if (r11 != r12) goto label_0x2a69a0;
    r13 = DYMsg(@"0", @selector(compare:), @"0");
    goto label_0x2a69b8;
    r14 = DYMsg(@"0", @selector(length));
    r15 = DYMsg(@"0", @selector(length));

label_0x2a69b8: ;
    r16 = DYMsg(((v0 == -1) ? DYVal(@"0" ) : DYVal(@"0")), @selector(length));
    r17 = DYMsg(((v0 == -1) ? DYVal(@"0" ) : DYVal(@"0")), @selector(length));
    r18 = DYMsg(objc_getClass("NSMutableString"), @selector(new));

label_0x2a69f0: ;
    if (r16 <= 0) goto label_0x2a6a88;
    r19 = DYMsg(((v0 == -1) ? DYVal(@"0" ) : DYVal(@"0")), @selector(characterAtIndex:), (r16 - 1));
    if ((((r17 - 1) >> 63) & 1)) goto label_0x2a6a34;
    r20 = DYMsg(((v0 == -1) ? DYVal(@"0" ) : DYVal(@"0")), @selector(characterAtIndex:), (r17 - 1));
    goto label_0x2a6a38;

label_0x2a6a34: ;

label_0x2a6a38: ;
    r21 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%d");
    r22 = DYMsg(r18, @selector(insertString:atIndex:), r21, 0);
    goto label_0x2a69f0;

label_0x2a6a88: ;
    r23 = DYMsg(r18, @selector(length));
    if (r23 < 2) goto label_0x2a6ab8;
    r24 = DYMsg(r18, @selector(hasPrefix:), @"0");
    if (!r24) goto label_0x2a6ab8;
    r25 = DYMsg(r18, @selector(deleteCharactersInRange:), 0);
    goto label_0x2a6a90;

label_0x2a6ab8: ;
    if (v0 != -1) goto label_0x2a6ad4;
    r26 = DYMsg(r18, @selector(isEqual:), @"0");
    if (!r26) goto label_0x2a6b08;
    if (stack_chk_guard != v0) goto label_0x2a6b28;
    return r18;

label_0x2a6b08: ;
    r27 = DYMsg(@"-", @selector(stringByAppendingString:), r18);
    goto label_0x2a6adc;

label_0x2a6b28: ;

label_0x2a68a8: ;
label_0x2a6950: ;
label_0x2a697c: ;
label_0x2a69a0: ;
label_0x2a6a90: ;
label_0x2a6ad4: ;
label_0x2a6adc: ;
    return (DYVal)DYVal();
}

// [0x2a6b2c..0x2a6c54] // Refs: NSMutableString, NSString
DYVal hook_or_fn_0x2a6b2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(arg0, @selector(length));
    r2 = DYMsg(arg1, @selector(length));
    r3 = DYMsg(objc_getClass("NSMutableString"), @selector(new));
    if (0) goto label_0x2a6b8c;

label_0x2a6b84: ;
    if (!(((r1 - 1) >> 63) & 1)) goto label_0x2a6b8c;
    if ((((r2 - 1) >> 63) & 1)) goto label_0x2a6c10;

label_0x2a6b8c: ;
    if ((((r1 - 1) >> 63) & 1)) goto label_0x2a6bc4;
    r4 = DYMsg(arg0, @selector(characterAtIndex:), (r1 - 1));
    if ((((r2 - 1) >> 63) & 1)) goto label_0x2a6bcc;

label_0x2a6bac: ;
    r5 = DYMsg(arg1, @selector(characterAtIndex:), (r2 - 1));
    goto label_0x2a6bd0;

label_0x2a6bc4: ;
    if (!((((r2 - 1) - 1) >> 63) & 1)) goto label_0x2a6bac;

label_0x2a6bcc: ;

label_0x2a6bd0: ;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%u");
    r7 = DYMsg(r3, @selector(insertString:atIndex:), r6, 0);
    if (!0) goto label_0x2a6b84;
    goto label_0x2a6b8c;

label_0x2a6c10: ;
    r8 = DYMsg(r3, @selector(length));
    if (r8 < 2) goto label_0x2a6c40;
    r9 = DYMsg(r3, @selector(hasPrefix:), @"0");
    if (!r9) goto label_0x2a6c40;
    r10 = DYMsg(r3, @selector(deleteCharactersInRange:), 0);
    goto label_0x2a6c18;
    return r3;

label_0x2a6c18: ;
label_0x2a6c40: ;
    return (DYVal)DYVal();
}

// [0x2a6c54..0x2a6f84] // Refs: NSDictionary, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x2a6c54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x40, local_0x80, local_0xa0, local_0xc0, local_0xe0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x2a4d9c(arg0, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r5 = DYMsg(r1, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r6 = hook_or_fn_0x2a1970(r5, arg1, @(9007199261256542), arg3);
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r7) goto label_0x2a6e7c;

label_0x2a6ce8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a6cfc;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x2a4d9c((*DYVal(v8))[0]);
    r10 = hook_or_fn_0x2a50d0(r9, 1);
    r11 = hook_or_fn_0x2a1c1c(r10, 1);
    if (!r11) goto label_0x2a6e50;
    r12 = DYMsg(r4, @selector(containsObject:), r11);
    if ((r12 & 1)) goto label_0x2a6e50;
    r13 = DYMsg(r4, @selector(addObject:), r11);
    r14 = hook_or_fn_0x2a517c(r9, 2, r11);
    r15 = DYMsg(r14, @selector(length));
    if (!r15) goto label_0x2a6d74;
    r16 = DYMsg(r3, @selector(addObject:), r14);

label_0x2a6d74: ;
    r17 = hook_or_fn_0x2a5074(r9, 3);
    r18 = DYMsg(r14, @selector(length));
    r19 = hook_or_fn_0x2a4ffc(r9, 4);
    r20 = hook_or_fn_0x2a6308(r19, 4);
    r21 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xe0, &local_0xc0, 4);
    r22 = DYMsg(r2, @selector(addObject:), r21);
    r23 = DYMsg(r2, @selector(count));
    if (r23 == 0xc8) goto label_0x2a6e74;
    if ((0 + 1) < r7) goto label_0x2a6cf0;
    r24 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r24) goto label_0x2a6ce8;
    goto label_0x2a6e7c;
    r25 = DYMsg(r2, @selector(count));
    if (!r25) goto label_0x2a6eec;
    r26 = DYMsg((0 + 1), @selector(count));
    if (!r26) goto label_0x2a6efc;
    r27 = hook_or_fn_0x2a6864((0 + 1), 4, &local_0x40, (v29 - 0xe0));
    goto label_0x2a6f04;

label_0x2a6eec: ;
    goto label_0x2a6f58;

label_0x2a6efc: ;

label_0x2a6f04: ;
    r28 = hook_or_fn_0x2a50d0(r1, 2);
    r29 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa0, &local_0x80, 4);
    if (!r26) goto label_0x2a6f54;

label_0x2a6f54: ;
    if (stack_chk_guard != v8) goto label_0x2a6f80;
    return r29;

label_0x2a6f80: ;

label_0x2a6cf0: ;
label_0x2a6cfc: ;
label_0x2a6e50: ;
label_0x2a6e74: ;
label_0x2a6e7c: ;
label_0x2a6f58: ;
    return (DYVal)DYVal();
}

// [0x2a6f84..0x2a717c] // Refs: IESLiveHTTPClientWrapper, NSURL, NSURLComponents
DYVal hook_or_fn_0x2a6f84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v0;
    r1 = hook_or_fn_0x2a717c(DYCallSDK(NSClassFromString, @"IESLiveHTTPClientWrapper"), @"getCurrentHostURL", arg2, arg3);
    r2 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2a6fe4;
    r4 = DYMsg(r1, @selector(absoluteString));
    goto label_0x2a6ff4;

label_0x2a6fe4: ;
    r5 = hook_or_fn_0x2a18cc(r1);

label_0x2a6ff4: ;
    r6 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), v0);
    r7 = DYMsg(r6, @selector(host));
    r8 = DYMsg(r7, @selector(lowercaseString));
    r9 = DYMsg(r8, @selector(isEqual:), @"webcast.amemv.com");
    if (!(r9 & 1)) goto label_0x2a70b0;

label_0x2a7044: ;
    r10 = DYMsg(r6, @selector(scheme));
    r11 = DYMsg(r10, @selector(lowercaseString));
    r12 = DYMsg(r11, @selector(isEqual:), @"https");
    if (!r12) goto label_0x2a70a4;
    r13 = DYMsg(r6, @selector(user));
    if (r13) goto label_0x2a70a0;
    r14 = DYMsg(r6, @selector(password));
    if (!r14) goto label_0x2a70f8;

label_0x2a70a0: ;
    goto label_0x2a70d4;

label_0x2a70b0: ;
    r15 = DYMsg(r8, @selector(hasPrefix:), @"webcast");
    if (!r15) goto label_0x2a70d4;
    r16 = DYMsg(r8, @selector(hasSuffix:), @".douyin.com");
    if (r16) goto label_0x2a7044;

label_0x2a70d4: ;
    return @"https://webcast.amemv.com";

label_0x2a70f8: ;
    r17 = DYMsg(r6, @selector(port));
    if (!r17) goto label_0x2a713c;
    r18 = DYMsg(r6, @selector(port));
    r19 = DYMsg(r18, @selector(integerValue));
    if (r19 != 0x1bb) goto label_0x2a70d4;
    goto label_0x2a7144;

label_0x2a7144: ;
    r20 = DYMsg(r6, @selector(setPath:), @"");
    r21 = DYMsg(r6, @selector(setQuery:), 0);
    r22 = DYMsg(r6, @selector(setFragment:), 0);
    r23 = DYMsg(r6, @selector(string));
    goto label_0x2a70dc;

label_0x2a70a4: ;
label_0x2a70dc: ;
label_0x2a713c: ;
    return (DYVal)DYVal();
}

// [0x2a717c..0x2a71f4]
DYVal hook_or_fn_0x2a717c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!arg0) goto label_0x2a71d8;
    r2 = hook_or_fn_0x2a71f4(arg0, r1, "@", "");
    if (!r2) goto label_0x2a71d8;
    r3 = DYMsg(arg0, r1, "@");
    goto label_0x2a71dc;
    if (r1 != 1) goto label_0x2a71f0;
    r4 = DYCallSDK(objc_begin_catch, r3, r1, "@", "");
    r5 = DYCallSDK(objc_end_catch, r4, r1, "@", "");

label_0x2a71d8: ;
    return 0;

label_0x2a71f0: ;
    r6 = __Unwind_Resume();

label_0x2a71dc: ;
    return (DYVal)DYVal();
}

// [0x2a71f4..0x2a72cc]
DYVal hook_or_fn_0x2a71f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal w8;
    r1 = DYMsg(arg0, @selector(methodSignatureForSelector:), arg1);
    if (!r1) goto label_0x2a72ac;
    r2 = DYMsg(r1, @selector(numberOfArguments));
    r3 = DYCallSDK(strlen, arg3, arg1, arg1, arg3);
    if (r2 != (r3 + 2)) goto label_0x2a72ac;
    r4 = DYMsg(r1, @selector(methodReturnType));
    r5 = DYCallSDK(strchr, arg2, (*DYVal(r4)), arg1, arg3);
    if (!r5) goto label_0x2a72ac;
    r6 = DYCallSDK(strlen, arg3, (*DYVal(r4)), arg1, arg3);
    if (0 >= r6) goto label_0x2a72c4;
    r7 = DYMsg(r1, @selector(getArgumentTypeAtIndex:), (0 + 2));

label_0x2a7274: ;
    if (!(*DYVal(r7))) goto label_0x2a7298;
    r8 = DYCallSDK(memchr, "rnNoORV", (*DYVal(r7)), 8);
    if (r8) goto label_0x2a7274;
    goto label_0x2a729c;

label_0x2a7298: ;

label_0x2a729c: ;
    if (w8 == arg3[0]) goto label_0x2a7258;

label_0x2a72ac: ;
    return 0;

label_0x2a72c4: ;
    goto label_0x2a72b0;

label_0x2a7258: ;
label_0x2a72b0: ;
    return (DYVal)DYVal();
}

// [0x2a72cc..0x2a74c4] // Refs: AWEUserService, NSString
DYVal hook_or_fn_0x2a72cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8, v9;
    r1 = hook_or_fn_0x191df0(v30, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2a1c1c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x2a74a0;
    r3 = hook_or_fn_0x2a717c(DYCallSDK(NSClassFromString, @"AWEUserService"), @"sharedService", arg2, arg3);
    r4 = DYMsg(@[@"currentLoginUser", @"currentUser"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r4) goto label_0x2a7488;

label_0x2a7354: ;

label_0x2a7358: ;
    if ((*DYVal(v8)) == v9) goto label_0x2a7370;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser"]);

label_0x2a7370: ;
    r6 = hook_or_fn_0x2a717c(r3, v8[0]);
    r7 = hook_or_fn_0x2a717c(r6, @"userID");
    r8 = hook_or_fn_0x2a1c1c(r7, @"userID");
    r9 = hook_or_fn_0x2a717c(r6, @"secUserID");
    r10 = DYMsg(objc_getClass("NSString"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10);
    r12 = DYMsg(r8, @selector(isEqual:), r2);
    if (!r12) goto label_0x2a7434;
    r13 = DYMsg((((*DYVal(v8)) != v9) ? r9 : 0), @selector(length));
    if (!r13) goto label_0x2a7434;
    r14 = hook_or_fn_0x191df0(r13, r10, r2);
    r15 = hook_or_fn_0x2a1c1c(r14, r10, r2);
    r16 = DYMsg(r2, @selector(isEqual:), r15);
    if (!r16) goto label_0x2a743c;
    goto label_0x2a7440;

label_0x2a7434: ;
    goto label_0x2a744c;

label_0x2a743c: ;

label_0x2a7440: ;
    if (!1) goto label_0x2a7494;
    if ((0 + 1) < r4) goto label_0x2a7358;
    r17 = DYMsg(@[@"currentLoginUser", @"currentUser"], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r17) goto label_0x2a7354;

label_0x2a7488: ;
    goto label_0x2a7498;

label_0x2a7494: ;
    goto label_0x2a74a8;

label_0x2a74a0: ;
    if (stack_chk_guard != v8) goto label_0x2a74c0;
    return @"";

label_0x2a74c0: ;

label_0x2a744c: ;
label_0x2a7498: ;
label_0x2a74a8: ;
    return (DYVal)DYVal();
}

// [0x2a74c4..0x2a77dc] // Refs: AWENetworkService, NSMutableDictionary
DYVal hook_or_fn_0x2a74c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal w1;
    r1 = DYMsg(arg0, @selector(isEqual:), @"/webcast/ranklist/hour_detail/");
    if (!r1) goto label_0x2a7548;
    r2 = DYMsg(arg1, @selector(mutableCopy));
    if (!r2) goto label_0x2a7514;
    goto label_0x2a751c;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r4 = hook_or_fn_0x2a72cc(r2, arg1, @"/webcast/ranklist/hour_detail/", arg3);
    r5 = DYMsg(r3, @selector(setObject:forKeyedSubscript:), r4, @"sec_user_id");

label_0x2a7548: ;
    if (!DYCallSDK(NSClassFromString, @"AWENetworkService")) goto label_0x2a7578;
    r6 = DYMsg(arg0, @selector(isEqual:), @"/webcast/ranklist/hot");
    if (!(r6 & 1)) goto label_0x2a7580;
    goto label_0x2a7590;

label_0x2a7578: ;
    goto label_0x2a76e4;

label_0x2a7580: ;
    r7 = hook_or_fn_0x2a6f84();
    r8 = DYMsg(r7, @selector(stringByAppendingString:), arg0);
    r9 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:timeout:completion:", arg0);
    r10 = hook_or_fn_0x2a71f4(DYCallSDK(NSClassFromString, @"AWENetworkService"), r9, "@", "@@d@");
    if (!r10) goto label_0x2a7610;
    r11 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r9, r8);
    *0 = r11;
    goto label_0x2a76d4;
    if (r9 != 1) goto label_0x2a77d8;
    r12 = DYCallSDK(objc_begin_catch, r11, r9, r8, r3);
    r13 = DYCallSDK(objc_end_catch, r12, r9, r8, r3);

label_0x2a7610: ;
    r14 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:needCommonParams:completion:");
    r15 = hook_or_fn_0x2a71f4(DYCallSDK(NSClassFromString, @"AWENetworkService"), r14, "@v", "@@B@");
    if ((r15 & 1)) goto label_0x2a7654;
    r16 = hook_or_fn_0x2a71f4(DYCallSDK(NSClassFromString, @"AWENetworkService"), r14, "@v", "@@c@");
    if (!r16) goto label_0x2a7720;

label_0x2a7654: ;
    r17 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), @selector(methodSignatureForSelector:), r14);
    r18 = DYMsg(r17, @selector(methodReturnType));
    if ((*DYVal(r18)) != 64) goto label_0x2a76b8;
    r19 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r14, r8);
    *0 = r19;
    goto label_0x2a76cc;
    r20 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r19, r8);

label_0x2a76d4: ;
    return 1;
    goto label_0x2a770c;

label_0x2a770c: ;
    if (w1 != 1) goto label_0x2a77d8;
    r21 = DYCallSDK(objc_begin_catch);
    r22 = DYCallSDK(objc_end_catch, r21);

label_0x2a7720: ;
    r23 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:completion:");
    r24 = hook_or_fn_0x2a71f4(DYCallSDK(NSClassFromString, @"AWENetworkService"), r23, "@v", "@@@");
    if (!r24) goto label_0x2a77d0;
    r25 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), @selector(methodSignatureForSelector:), r23);
    r26 = DYMsg(r25, @selector(methodReturnType));
    if ((*DYVal(r26)) != 64) goto label_0x2a77a8;
    r27 = DYMsg(DYCallSDK(NSClassFromString, @"AWENetworkService"), r23, r8);
    *0 = r27;
    goto label_0x2a76cc;
    r28 = DYMsg(r27, r23, r8);
    goto label_0x2a76cc;
    goto label_0x2a77c0;

label_0x2a77c0: ;
    if (w1 != 1) goto label_0x2a77d8;
    r29 = DYCallSDK(objc_begin_catch);
    r30 = DYCallSDK(objc_end_catch, r29);

label_0x2a77d0: ;
    goto label_0x2a76dc;

label_0x2a77d8: ;
    r31 = __Unwind_Resume();

label_0x2a7514: ;
label_0x2a751c: ;
label_0x2a7590: ;
label_0x2a76b8: ;
label_0x2a76cc: ;
label_0x2a76dc: ;
label_0x2a76e4: ;
label_0x2a77a8: ;
    return (DYVal)DYVal();
}

// [0x2a77dc..0x2a7834]
DYVal hook_or_fn_0x2a77dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal w1;
    r1 = DYCallSDK(NSSelectorFromString, @"cancel", arg1, arg2, arg3);
    r2 = hook_or_fn_0x2a71f4(arg0, r1, "v", "");
    if (!r2) goto label_0x2a7810;
    r3 = DYMsg(arg0, r1, "v");

label_0x2a7810: ;
    return arg0;
    if (w1 != 1) goto label_0x2a7830;
    r4 = DYCallSDK(objc_begin_catch, arg0);
    r5 = DYCallSDK(objc_end_catch, r4);
    goto label_0x2a7810;

label_0x2a7830: ;
    r6 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x2a7834..0x2a7894]
DYVal hook_or_fn_0x2a7834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, w10, w9;
    if ((arg0 & 1)) goto label_0x2a785c;
    if (!w9) goto label_0x2a786c;

label_0x2a7848: ;
    if (w10) goto label_0x2a7848;

label_0x2a785c: ;
    if (w10) goto label_0x2a785c;

label_0x2a786c: ;
    if (g_data_0x88e630 != -1) goto label_0x2a7880;
    return v0;

label_0x2a7880: ;
    return DYCallSDK(dispatch_once, 0x88e630, __global_block_0x2a7894);
}

// [0x2a7894..0x2a7a8c] // GlobalBlock struct @ 0x745730 | Refs: NSString, r3
DYVal __global_block_invoke_0x2a7894(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x10, local_0x40, local_0x60, local_0xa0, local_0xb0, local_0xc0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@[@"IESLiveIMMessageNormalDispatcher", @"didRecievePacket:"], @[@"IESLiveIMMessageNormalDispatcher", @"didReceivePacket:"], @[@"IESLiveIMMessageDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMMessageDispatcher", @"didReceiveMessages:"], @[@"IESLiveIMMessageDispatcher", @"dispatchMessage:"], @[@"IESLiveIMBaseDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMBaseDispatcher", @"didReceiveMessages:"], @[@"IESLiveIMBaseDispatcher", @"dispatchMessage:"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xc0, 16);
    if (!r1) goto label_0x2a7a64;

label_0x2a78e8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2a78f8;
    r2 = DYCallSDK(objc_enumerationMutation, @[@[@"IESLiveIMMessageNormalDispatcher", @"didRecievePacket:"], @[@"IESLiveIMMessageNormalDispatcher", @"didReceivePacket:"], @[@"IESLiveIMMessageDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMMessageDispatcher", @"didReceiveMessages:"], @[@"IESLiveIMMessageDispatcher", @"dispatchMessage:"], @[@"IESLiveIMBaseDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMBaseDispatcher", @"didReceiveMessages:"], @[@"IESLiveIMBaseDispatcher", @"dispatchMessage:"]]);

label_0x2a78f8: ;
    r3 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r4 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r5 = DYCallSDK(NSSelectorFromString, r4, 1);
    r6 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, r3), r5, 1);
    if (!r6) goto label_0x2a7a4c;
    r7 = DYCallSDK(method_getNumberOfArguments, r6, r5, 1);
    if (r7 != 3) goto label_0x2a7a4c;
    r8 = DYCallSDK(method_getReturnType, r6, &local_0xb0, 12);
    r9 = DYCallSDK(method_getArgumentType, r6, 2, &local_0xa0, 12);
    if (0 != 0x76) goto label_0x2a7a4c;
    if (0 != 64) goto label_0x2a7a4c;
    r10 = DYCallSDK(imp_implementationWithBlock, &local_0x10, 2, &local_0xa0, 12);
    r11 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, r3), r5, r10, 0x745de8);
    if ((r11 & 1)) goto label_0x2a79e4;
    r12 = DYCallSDK(imp_removeBlock, r10, r5, r10, 0x745de8);

label_0x2a79e4: ;
    r13 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"LiveAnalysis.%@.%@");
    r16 = hook_or_fn_0x19213c(r15, r11, @"LiveAnalysis.%@.%@");
    r17 = __Block_object_dispose(&local_0x40, 8, @"LiveAnalysis.%@.%@");
    if ((0 + 1) < r1) goto label_0x2a78ec;
    r18 = DYMsg(@[@[@"IESLiveIMMessageNormalDispatcher", @"didRecievePacket:"], @[@"IESLiveIMMessageNormalDispatcher", @"didReceivePacket:"], @[@"IESLiveIMMessageDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMMessageDispatcher", @"didReceiveMessages:"], @[@"IESLiveIMMessageDispatcher", @"dispatchMessage:"], @[@"IESLiveIMBaseDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMBaseDispatcher", @"didReceiveMessages:"], @[@"IESLiveIMBaseDispatcher", @"dispatchMessage:"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xc0, 16);
    if (r18) goto label_0x2a78e8;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2a7a74;
    return r18;

label_0x2a7a74: ;
    goto label_0x2a7a7c;
    r19 = __Block_object_dispose(&local_0x40, 8);
    goto label_0x2a7a88;
    r20 = __Unwind_Resume(r19, 8);

label_0x2a78ec: ;
label_0x2a7a4c: ;
label_0x2a7a64: ;
label_0x2a7a7c: ;
label_0x2a7a88: ;
    return (DYVal)DYVal();
}

// [0x2a7a8c..0x2a7c2c] // Refs: NSArray
DYVal hook_or_fn_0x2a7a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v22, v30, v8;
    if (!arg2) goto label_0x2a7c04;
    if (!0x88bfb8) goto label_0x2a7c04;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x2a7b38;
    r3 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x2a7c00;

label_0x2a7afc: ;
    if ((*DYVal(v8)) == g_data_0x88bfbc) goto label_0x2a7b0c;
    r4 = DYCallSDK(objc_enumerationMutation, arg2);

label_0x2a7b0c: ;
    if (!500) goto label_0x2a7b30;
    r5 = hook_or_fn_0x2a7c2c(v8[0], v22);
    if ((0 + 1) < r3) goto label_0x2a7b00;
    r6 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x2a7afc;

label_0x2a7b30: ;
    goto label_0x2a7c00;

label_0x2a7b38: ;
    r7 = hook_or_fn_0x2a717c(arg2, @"object");
    r8 = hook_or_fn_0x2a717c(r7, @"messagesArray");
    r9 = DYMsg((500 - 1)[0xc48], @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9);
    if ((r10 & 1)) goto label_0x2a7b98;
    r11 = hook_or_fn_0x2a717c(arg2, @"messages");
    r12 = DYMsg((500 - 1)[0xc48], @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12);
    if (!(r13 & 1)) goto label_0x2a7bf8;
    r14 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r14) goto label_0x2a7bf0;

label_0x2a7bbc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2a7bcc;
    r15 = DYCallSDK(objc_enumerationMutation, r11);

label_0x2a7bcc: ;
    if (!500) goto label_0x2a7bf0;
    r16 = hook_or_fn_0x2a7c2c(v8[0], v22);
    if ((0 + 1) < r14) goto label_0x2a7bc0;
    r17 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r17) goto label_0x2a7bbc;
    goto label_0x2a7c00;

label_0x2a7bf8: ;
    r18 = hook_or_fn_0x2a7c2c(arg2, v22);
    return (v8[0x8][0x18])(arg1, v22, arg2);
    if (stack_chk_guard != v8[0x8][0x18]) goto label_0x2a7c28;
    return arg1;

label_0x2a7c28: ;

label_0x2a7b00: ;
label_0x2a7b98: ;
label_0x2a7bc0: ;
label_0x2a7bf0: ;
label_0x2a7c00: ;
label_0x2a7c04: ;
    return (DYVal)DYVal();
}

// [0x2a7c2c..0x2a8990] // Refs: NSArray, NSCharacterSet, NSData, NSDictionary
DYVal hook_or_fn_0x2a7c2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal local_0x120, local_0x160, local_0x1a8, local_0x1b0, local_0x1c0, local_0x1d0, local_0x210, local_0x250, local_0x2d0, local_0x350, local_0xb0, local_0xe0;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x2a8974;
    r1 = hook_or_fn_0x2a717c(arg0, @"method", v30, arg3);
    r2 = hook_or_fn_0x2a18cc(r1, @"method", v30, arg3);
    r3 = hook_or_fn_0x2a8990(r2, @"method", v30, arg3);
    if (!r3) goto label_0x2a7cb4;
    r4 = hook_or_fn_0x2a717c(arg0, @"payload", v30, arg3);
    goto label_0x2a7d3c;

label_0x2a7cb4: ;
    r5 = hook_or_fn_0x2a717c(arg0, @"common");
    r6 = hook_or_fn_0x2a717c(r5, @"method");
    r7 = hook_or_fn_0x2a18cc(r6, @"method");
    r8 = hook_or_fn_0x2a8990(r7, @"method");
    if (!r8) goto label_0x2a7d2c;
    r9 = hook_or_fn_0x2a717c(arg0, @"data");
    goto label_0x2a7d30;

label_0x2a7d2c: ;
    r10 = DYMsg(arg0, @selector(class));
    r11 = DYCallSDK(NSStringFromClass, r10);
    r12 = DYMsg(r7, @selector(length));
    if (r12) goto label_0x2a7da4;
    r13 = DYMsg(((r11 == 0) ? DYVal(@"" ) : DYVal(r11)), @selector(containsString:), @"RoomRankMessage");
    if (!r13) goto label_0x2a7da4;
    r14 = hook_or_fn_0x2a717c(arg0, @"data", @"RoomRankMessage");

label_0x2a7da4: ;
    r15 = hook_or_fn_0x2a8990(@"WebcastRoomRankMessage");
    if (!r15) goto label_0x2a8968;
    r16 = DYMsg(@"WebcastRoomRankMessage", @selector(isEqual:), @"WebcastRoomRankMessage");
    if (!r16) goto label_0x2a7e14;
    r17 = hook_or_fn_0x2a89e8(arg0, @"common", @"WebcastRoomRankMessage");
    r18 = hook_or_fn_0x2a89e8(r17, @"roomID", @"WebcastRoomRankMessage");
    if (!r18) goto label_0x2a7e20;
    goto label_0x2a7e6c;

label_0x2a7e14: ;
    goto label_0x2a880c;

label_0x2a7e20: ;
    r19 = hook_or_fn_0x2a89e8(0, @"roomId");
    if (!r19) goto label_0x2a7e4c;
    goto label_0x2a7e6c;

label_0x2a7e4c: ;
    r20 = hook_or_fn_0x2a89e8(0, @"room_id");

label_0x2a7e6c: ;
    r21 = hook_or_fn_0x2a1c1c(r20);
    if (!1) goto label_0x2a7e88;

label_0x2a7e88: ;
    if (0) goto label_0x2a7e90;
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x2a7eac;
    goto label_0x2a7eb0;

label_0x2a7eac: ;
    r23 = DYMsg(@[@"ranksListArray", @"audienceRanksArray", @"ranksArray", @"ranks", @"rankList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x350, 16);
    if (!r23) goto label_0x2a7f50;

label_0x2a7ee0: ;

label_0x2a7ee4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2a7ef4;
    r24 = DYCallSDK(objc_enumerationMutation, @[@"ranksListArray", @"audienceRanksArray", @"ranksArray", @"ranks", @"rankList"]);

label_0x2a7ef4: ;
    r25 = hook_or_fn_0x2a89e8(arg0, v8[0]);
    r26 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r25, r26);
    if (!(r27 & 1)) goto label_0x2a7f28;
    r28 = DYMsg(r25, @selector(count));
    if (r28) goto label_0x2a7f48;
    if ((0 + 1) < r23) goto label_0x2a7ee4;
    r29 = DYMsg(@[@"ranksListArray", @"audienceRanksArray", @"ranksArray", @"ranks", @"rankList"], @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x350, 16);
    if (r29) goto label_0x2a7ee0;

label_0x2a7f48: ;
    goto label_0x2a7f54;

label_0x2a7f50: ;
    r30 = DYMsg(0, @selector(count));
    if (!r30) goto label_0x2a87f4;
    r31 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r32 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2d0, 16);
    if (!r32) goto label_0x2a87d0;

label_0x2a7fac: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2a7fc0;
    r33 = DYCallSDK(objc_enumerationMutation, 0);

label_0x2a7fc0: ;
    r34 = hook_or_fn_0x2a89e8(v8[0], @"user");
    if (!r34) goto label_0x2a7ff8;
    goto label_0x2a8014;

label_0x2a7ff8: ;
    r35 = hook_or_fn_0x2a89e8(v8[0], @"simpleUser");
    r36 = hook_or_fn_0x2a89e8(r35, @"id_p");
    if (!r36) goto label_0x2a8048;
    goto label_0x2a80c4;

label_0x2a8048: ;
    r37 = hook_or_fn_0x2a89e8(0, @"userID");
    if (!r37) goto label_0x2a8070;
    goto label_0x2a80c4;

label_0x2a8070: ;
    r38 = hook_or_fn_0x2a89e8(0, @"idStr");
    if (!r38) goto label_0x2a809c;
    goto label_0x2a80c4;

label_0x2a809c: ;
    r39 = hook_or_fn_0x2a89e8(1, @"id");

label_0x2a80c4: ;
    r40 = hook_or_fn_0x2a1c1c();
    if (!1) goto label_0x2a80dc;

label_0x2a80dc: ;
    if (!1) goto label_0x2a80e4;

label_0x2a80e4: ;
    if (r36) goto label_0x2a80f4;

label_0x2a80f4: ;
    r41 = DYMsg(r40, @selector(length));
    if (!r41) goto label_0x2a87a4;
    r42 = hook_or_fn_0x2a89e8(v8[0], @"profileHidden");
    r43 = DYMsg(r42, @selector(boolValue));
    if (!(r43 & 1)) goto label_0x2a8140;
    goto label_0x2a8668;

label_0x2a8140: ;
    r44 = hook_or_fn_0x2a89e8(@"", @"isHidden");
    r45 = DYMsg(r44, @selector(boolValue));
    if (!(r45 & 1)) goto label_0x2a8174;
    goto label_0x2a8660;

label_0x2a8174: ;
    r46 = hook_or_fn_0x2a89e8(@"", @"hideScore");
    r47 = DYMsg(r46, @selector(boolValue));
    if (!(r47 & 1)) goto label_0x2a81b4;
    goto label_0x2a866c;
    r48 = DYMsg(@[@"exactlyScore", @"scoreStr", @"scoreDescription", @"scoreDesc", @"score"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x250, 16);
    if (!r48) goto label_0x2a859c;

label_0x2a81d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2a81f4;
    r49 = DYCallSDK(objc_enumerationMutation, @[@"exactlyScore", @"scoreStr", @"scoreDescription", @"scoreDesc", @"score"]);

label_0x2a81f4: ;
    r50 = hook_or_fn_0x2a89e8(@"", v8[0]);
    r51 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r52 = DYCallSDK(objc_opt_isKindOfClass, r50, r51);
    if (!(r52 & 1)) goto label_0x2a8254;
    r53 = DYMsg(r50, @selector(unsignedLongLongValue));
    if (!r53) goto label_0x2a84f0;
    r54 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%llu");
    goto label_0x2a853c;

label_0x2a8254: ;
    r55 = hook_or_fn_0x2a18cc(r50);
    r56 = DYMsg(r55, @selector(length));
    if (!r56) goto label_0x2a84fc;
    r57 = DYMsg(r55, @selector(stringByReplacingOccurrencesOfString:withString:), @",", @"");
    r58 = DYMsg(r57, @selector(stringByReplacingOccurrencesOfString:withString:), @"，", @"");
    r59 = DYMsg(r58, @selector(stringByReplacingOccurrencesOfString:withString:), @"+", @"");
    r60 = DYMsg(r59, @selector(stringByReplacingOccurrencesOfString:withString:), @"＋", @"");
    r61 = DYMsg(r60, @selector(stringByReplacingOccurrencesOfString:withString:), @"钻", @"");
    r62 = DYMsg(r61, @selector(stringByReplacingOccurrencesOfString:withString:), @"分", @"");
    r63 = DYMsg(r62, @selector(stringByReplacingOccurrencesOfString:withString:), @"音浪", @"");
    r64 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r65 = DYMsg(r63, @selector(stringByTrimmingCharactersInSet:), r64);
    r66 = DYMsg(r65, @selector(length));
    if (!r66) goto label_0x2a8528;
    r67 = DYMsg(r65, @selector(hasSuffix:), @"亿");
    if ((r67 & 1)) goto label_0x2a8438;
    r68 = DYMsg(r65, @selector(hasSuffix:), @"万");
    if ((r68 & 1)) goto label_0x2a8438;
    r69 = DYMsg(r65, @selector(hasSuffix:), @"w");
    if ((r69 & 1)) goto label_0x2a8438;
    r70 = DYMsg(r65, @selector(hasSuffix:), @"W");
    if ((r70 & 1)) goto label_0x2a8438;
    r71 = DYMsg(r65, @selector(hasSuffix:), @"千");
    if ((r71 & 1)) goto label_0x2a8438;
    r72 = DYMsg(r65, @selector(hasSuffix:), @"k");
    if ((r72 & 1)) goto label_0x2a8438;
    r73 = DYMsg(r65, @selector(hasSuffix:), @"K");
    if (!r73) goto label_0x2a845c;
    r74 = DYMsg(r65, @selector(length));
    r75 = DYMsg(r65, @selector(substringToIndex:), (r74 - 1));

label_0x2a845c: ;
    r76 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r75);
    r77 = DYMsg(r76, @selector(scanDouble:), &local_0x1a8);
    if (!r77) goto label_0x2a8508;
    r78 = DYMsg(r76, @selector(isAtEnd));
    if (!r78) goto label_0x2a8508;
    if (@selector(iconOnlyMode) > 0) goto label_0x2a8508;
    if (!1022) goto label_0x2a856c;
    r79 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%llu");
    goto label_0x2a8518;

label_0x2a84f0: ;
    goto label_0x2a853c;

label_0x2a84fc: ;
    goto label_0x2a8538;

label_0x2a8508: ;
    r80 = hook_or_fn_0x2a19ac(r75);

label_0x2a8518: ;
    goto label_0x2a8538;

label_0x2a8528: ;
    r81 = DYMsg((*DYVal(v8)), @selector(length));
    if (!r81) goto label_0x2a855c;
    r82 = DYMsg((*DYVal(v8)), @selector(UTF8String));
    r83 = DYCallSDK(strtoull, r82, 0, 10);
    if (r83 > 1) goto label_0x2a85a4;
    if ((0 + 1) < r48) goto label_0x2a81e0;
    goto label_0x2a8578;

label_0x2a856c: ;
    goto label_0x2a851c;

label_0x2a8578: ;
    r84 = DYMsg(@[@"exactlyScore", @"scoreStr", @"scoreDescription", @"scoreDesc", @"score"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x250, 16);
    if (r84) goto label_0x2a81d8;

label_0x2a859c: ;
    goto label_0x2a85ac;

label_0x2a85a4: ;

label_0x2a85ac: ;
    r85 = hook_or_fn_0x2a89e8(r35, @"nickname");
    if (r85) goto label_0x2a85e8;
    r86 = hook_or_fn_0x2a89e8(r35, @"nickName");

label_0x2a85e8: ;
    r87 = hook_or_fn_0x2a18cc();
    if (r85) goto label_0x2a8600;
    r88 = hook_or_fn_0x2a89e8(r35, @"avatarThumb");
    r89 = hook_or_fn_0x2a89e8(r88, @"urlListArray");
    r90 = hook_or_fn_0x2a1970(r89, @"urlListArray");

label_0x2a866c: ;
    r91 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), (0 + 1));
    r92 = DYMsg(r91, @selector(stringValue));
    r93 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r45);
    r94 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x210, &local_0x1d0, 8);
    r95 = DYMsg(r31, @selector(setObject:forKeyedSubscript:), r94, r40);
    if ((0 + 1) < r32) goto label_0x2a7fb0;
    r96 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x2d0, 16);
    if (r96) goto label_0x2a7fac;
    r97 = DYMsg(r31, @selector(count));
    goto label_0x2a87f8;

label_0x2a87f4: ;

label_0x2a880c: ;
    r98 = DYMsg(objc_getClass("NSData"), @selector(class));
    r99 = DYCallSDK(objc_opt_isKindOfClass, r91, r98);
    if (!(r99 & 1)) goto label_0x2a8840;
    r100 = DYMsg(r91, @selector(length));
    if (!r100) goto label_0x2a8840;
    r101 = DYMsg(r91, @selector(length));
    if (r101 > 0x400000) goto label_0x2a8840;
    r102 = DYMsg(r91, @selector(copy));
    goto label_0x2a884c;
    r103 = DYMsg(0, @selector(count));
    if (!r103) goto label_0x2a895c;

label_0x2a884c: ;
    r104 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 1);
    r105 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1c0, &local_0x1b0, 2);
    r106 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithDictionary:), r105);
    if (!0) goto label_0x2a88d4;
    r107 = DYMsg(r106, @selector(setObject:forKeyedSubscript:), 0, @"payload");
    r108 = DYMsg(0, @selector(count));
    if (!r108) goto label_0x2a88ec;
    r109 = DYMsg(r106, @selector(setObject:forKeyedSubscript:), 0, @"decodedScores");
    r110 = DYMsg(0, @selector(length));
    if (!r110) goto label_0x2a8904;
    r111 = DYMsg(r106, @selector(setObject:forKeyedSubscript:), 0, @"room");
    r112 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0xb0, 0, @"room");
    if (stack_chk_guard != arg1) goto label_0x2a898c;
    return arg0;

label_0x2a898c: ;

label_0x2a7d30: ;
label_0x2a7d3c: ;
label_0x2a7e90: ;
label_0x2a7eb0: ;
label_0x2a7f28: ;
label_0x2a7f54: ;
label_0x2a7fb0: ;
label_0x2a8014: ;
label_0x2a81b4: ;
label_0x2a81e0: ;
label_0x2a8438: ;
label_0x2a851c: ;
label_0x2a8538: ;
label_0x2a853c: ;
label_0x2a855c: ;
label_0x2a8600: ;
label_0x2a8660: ;
label_0x2a8668: ;
label_0x2a87a4: ;
label_0x2a87d0: ;
label_0x2a87f8: ;
label_0x2a8840: ;
label_0x2a88d4: ;
label_0x2a88ec: ;
label_0x2a8904: ;
label_0x2a895c: ;
label_0x2a8968: ;
label_0x2a8974: ;
    return (DYVal)DYVal();
}

// [0x2a8990..0x2a89e8]
DYVal hook_or_fn_0x2a8990(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (g_data_0x88e640 != -1) goto label_0x2a89d0;

label_0x2a89b4: ;
    r1 = DYMsg(g_data_0x88e638, @selector(containsObject:), arg0);
    return r1;

label_0x2a89d0: ;
    r2 = DYCallSDK(dispatch_once, 0x88e640, __global_block_0x2a8ae0);
    goto label_0x2a89b4;
    return (DYVal)DYVal();
}

// [0x2a89e8..0x2a8a5c]
DYVal hook_or_fn_0x2a89e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x2a8a40;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x2a8a40;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2a8a40;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x2a8a44;
    if (r2 != 1) goto label_0x2a8a58;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);

label_0x2a8a40: ;
    return 0;

label_0x2a8a58: ;
    r7 = __Unwind_Resume();

label_0x2a8a44: ;
    return (DYVal)DYVal();
}

// [0x2a8a5c..0x2a8ae0] // Refs: NSNotificationCenter
DYVal hook_or_fn_0x2a8a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    if (!0x88bfb8) goto label_0x2a8ad8;
    if (arg0[0x28] != 0x88bfbc) goto label_0x2a8ad8;
    r1 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled", arg1, arg2, arg3);
    if (!r1) goto label_0x2a8ad8;
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(postNotificationName:object:userInfo:), @"DY778LANativeMessageNotification", 0, arg0[0x20]);
    return r2;

label_0x2a8ad8: ;
    return v0;
}

// [0x2a8ae0..0x2a8b1c] // GlobalBlock struct @ 0x745750 | Refs: NSSet
DYVal __global_block_invoke_0x2a8ae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"LinkMicMethod", @"WebcastLinkMicMethod", @"WebcastLinkMicBattleFinishMethod", @"WebcastGiftMessage", @"WebcastRoomRankMessage", @"WebcastBattleStatusMessage", @"WebcastLinkMicBattleMethod", @"WebcastLinkmicBattleMessage", @"WebcastLinkMicArmiesMethod", @"WebcastLinkMicArmiesMessage", @"WebcastLinkmicTeamfightMessage", @"WebcastLinkmicTeamfightScoreMessage", /* +1 more */]);
    g_data_0x88e638 = r1;
    return g_data_0x88e638;
}

// [0x2a8b1c..0x2a8ce0] // Refs: NSString, NSURLComponents
DYVal hook_or_fn_0x2a8b1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v2;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2a8b4c;
    r3 = DYMsg(arg0, @selector(length));
    if (r3 <= 0x800) goto label_0x2a8b54;

label_0x2a8b4c: ;
    goto label_0x2a8c18;

label_0x2a8b54: ;
    r4 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), arg0);
    r5 = DYMsg(r4, @selector(scheme));
    r6 = DYMsg(r5, @selector(lowercaseString));
    r7 = DYMsg(r6, @selector(isEqual:), @"wss");
    if (!r7) goto label_0x2a8c08;
    r8 = DYMsg(r4, @selector(host));
    r9 = DYMsg(r8, @selector(lowercaseString));
    r10 = DYMsg(@[@"webcast100-ws-web-hl.douyin.com", @"webcast100-ws-web-lf.douyin.com", @"webcast100-ws-web-lq.douyin.com"], @selector(containsObject:), r9);
    if (!r10) goto label_0x2a8c04;
    r11 = DYMsg(r4, @selector(user));
    if (r11) goto label_0x2a8c00;
    r12 = DYMsg(r4, @selector(password));
    if (!r12) goto label_0x2a8c28;

label_0x2a8c00: ;

label_0x2a8c10: ;
    return 0;

label_0x2a8c28: ;
    r13 = DYMsg(r4, @selector(port));
    if (!r13) goto label_0x2a8c64;
    r14 = DYMsg(r4, @selector(port));
    r15 = DYMsg(r14, @selector(integerValue));
    if (r15 == 0x1bb) goto label_0x2a8c64;
    goto label_0x2a8c90;

label_0x2a8c64: ;
    r16 = DYMsg(r4, @selector(path));
    r17 = DYMsg(@[@"/webcast/im/push/v2/", @"/webcast/im/push/v2"], @selector(containsObject:), r16);
    if (!r13) goto label_0x2a8c98;
    if ((1 & 1)) goto label_0x2a8c10;
    r18 = DYMsg(r4, @selector(setPath:), @"/webcast/im/push/v2/");
    r19 = DYMsg(r4, @selector(setQuery:), 0);
    r20 = DYMsg(r4, @selector(setFragment:), 0);
    r21 = DYMsg(r4, @selector(URL));
    goto label_0x2a8c14;

label_0x2a8c04: ;
label_0x2a8c08: ;
label_0x2a8c14: ;
label_0x2a8c18: ;
label_0x2a8c90: ;
label_0x2a8c98: ;
    return (DYVal)DYVal();
}

// [0x2a8ce0..0x2a9954] // Refs: HTSLivePBResponse_Header, NSArray, NSData, NSDictionary
DYVal hook_or_fn_0x2a8ce0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v2, v29, v8, v9, w1;
    r1 = DYMsg(arg1, @selector(isEqual:), @"audience");
    if (!r1) goto label_0x2a8d50;
    r2 = DYMsg(objc_getClass("NSData"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, @"audience", arg3);
    if (!(r3 & 1)) goto label_0x2a8d50;
    r4 = DYMsg(arg0, @selector(length));
    if (!r4) goto label_0x2a8d44;
    r5 = DYMsg(arg0, @selector(length));
    if (r5 <= 0x200000) goto label_0x2a8e24;
    goto label_0x2a98a4;

label_0x2a8d50: ;

label_0x2a8d58: ;
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x2a8e18;
    r8 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"status_code");
    r9 = hook_or_fn_0x2a19ac(r8, r6, @"status_code");
    r10 = DYMsg(r9, @selector(isEqual:), @"0");
    if (!r10) goto label_0x2a8e18;
    r11 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"data");
    r12 = hook_or_fn_0x2a1934(r11, r6, @"data");
    r13 = DYMsg(arg1, @selector(isEqual:), @"room");
    if ((r13 & 1)) goto label_0x2a8df4;
    r14 = DYMsg(arg1, @selector(isEqual:), @"room-detail");
    if (!r14) goto label_0x2a91d0;

label_0x2a8df4: ;
    r15 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"status");
    if (!r15) goto label_0x2a9158;
    goto label_0x2a91ac;

label_0x2a8e18: ;
    goto label_0x2a98a4;

label_0x2a8e24: ;
    r16 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg0, 0, 0);
    if (r16) goto label_0x2a98f0;
    r17 = hook_or_fn_0x212438(@"HTSLivePBResponse", arg0, arg0, 0);
    r18 = DYMsg(r17, @selector(valueForKey:), @"hasHeader");
    r19 = DYMsg(r18, @selector(boolValue));
    if (!(r19 & 1)) goto label_0x2a94e4;
    r20 = DYMsg(r17, @selector(valueForKey:), @"header");
    r21 = DYCallSDK(objc_opt_isKindOfClass, r20, DYCallSDK(NSClassFromString, @"HTSLivePBResponse_Header"), @"header", 0);
    if (!(r21 & 1)) goto label_0x2a9578;
    r22 = DYMsg(r20, @selector(valueForKey:), @"statusCode");
    r23 = DYMsg(r22, @selector(isEqual:), 0x801510);
    if (!(r23 & 1)) goto label_0x2a9578;
    r24 = DYMsg(r17, @selector(valueForKey:), @"body");
    r25 = hook_or_fn_0x212438(@"RanklistRoomResponse", r24, @"body", 0);
    r26 = DYMsg(r25, @selector(valueForKey:), @"hasData_p");
    r27 = DYMsg(r26, @selector(boolValue));
    if (!(r27 & 1)) goto label_0x2a983c;
    r28 = DYMsg(r25, @selector(valueForKey:), @"data_p");
    r29 = DYCallSDK(objc_opt_isKindOfClass, r28, DYCallSDK(NSClassFromString, @"RanklistRoomResponse_ResponseData"), @"data_p", 0);
    if (!(r29 & 1)) goto label_0x2a98d8;
    r30 = DYCallSDK(object_getClass, r28, DYCallSDK(NSClassFromString, @"RanklistRoomResponse_ResponseData"), @"data_p", 0);
    r31 = DYCallSDK(class_getInstanceMethod, r30, @selector(ieslive_toJsonWithInt64ToString:), @"data_p", 0);
    if (!r31) goto label_0x2a98d8;
    r32 = DYCallSDK(method_getNumberOfArguments, r31, @selector(ieslive_toJsonWithInt64ToString:), @"data_p", 0);
    if (r32 != 3) goto label_0x2a98d8;
    r33 = DYCallSDK(method_getReturnType, r31, (v29 - 0x80), 32, 0);
    if (@selector(handleSegmentViewLayout:) != 64) goto label_0x2a98d8;
    r34 = DYCallSDK(method_getArgumentType, r31, 2, (v29 - 0x80), 32);
    r35 = DYCallSDK(memchr, "BcC", 2, 4, 32);
    if (!r35) goto label_0x2a98d8;
    r36 = DYMsg(r28, @selector(ieslive_toJsonWithInt64ToString:), 1);
    r37 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r36, r37, 1, 32);
    if (!(r38 & 1)) goto label_0x2a990c;
    r39 = DYMsg(r36, @selector(objectForKeyedSubscript:), @"ranks");
    if (r39) goto label_0x2a9074;
    r40 = DYMsg(r28, @selector(valueForKey:), @"ranksArray_Count");
    r41 = DYMsg(r40, @selector(isEqual:), 0x801510);
    if (!r41) goto label_0x2a9078;
    r42 = DYMsg(r36, @selector(mutableCopy));
    r43 = DYMsg(r42, @selector(setObject:forKeyedSubscript:), NSArray0__struct, @"ranks");

label_0x2a9074: ;

label_0x2a9078: ;
    r44 = DYMsg(r42, @selector(objectForKeyedSubscript:), @"ranks");
    r45 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, r44, r45, @"ranks");
    if (!(r46 & 1)) goto label_0x2a990c;
    r47 = DYMsg(r20, @selector(valueForKey:), @"now");
    r48 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb8), (v29 - 0xc0), 1);
    r49 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x98), (v29 - 0xb0), 3);
    goto label_0x2a9910;

label_0x2a9158: ;
    r50 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"room");
    r51 = DYMsg(r16[0xc18], @selector(class));
    r52 = DYCallSDK(objc_opt_isKindOfClass, r50, r51, @"room");
    if (!(r52 & 1)) goto label_0x2a91ac;
    r53 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"room");
    goto label_0x2a95b4;

label_0x2a91ac: ;
    r54 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"status");
    if (!r54) goto label_0x2a9298;
    goto label_0x2a95b4;

label_0x2a91d0: ;
    r55 = DYMsg(arg1, @selector(isEqual:), @"club");
    if (!r55) goto label_0x2a9470;
    r56 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"club_info");
    r57 = hook_or_fn_0x2a1934(r56, @"club_info");
    r58 = DYMsg(r57, @selector(count));
    if (!r58) goto label_0x2a9890;
    r59 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"room_id_str");
    if (r59) goto label_0x2a924c;
    r60 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"room_id");

label_0x2a924c: ;
    r61 = hook_or_fn_0x2a1c1c(r60);
    if (r59) goto label_0x2a9268;
    r62 = DYMsg(arg2, @selector(length));
    if (!r62) goto label_0x2a928c;
    r63 = DYMsg(r61, @selector(length));
    if (!r63) goto label_0x2a928c;
    r64 = DYMsg(r61, @selector(isEqual:), arg2);
    if (!r64) goto label_0x2a9834;
    goto label_0x2a9724;
    r65 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"data");
    r66 = DYMsg(r61[0xc48], @selector(class));
    r67 = DYCallSDK(objc_opt_isKindOfClass, r65, r66, @"data");
    if (!(r67 & 1)) goto label_0x2a95b4;
    r68 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"data");
    r69 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r69) goto label_0x2a9580;

label_0x2a92fc: ;

label_0x2a9304: ;
    if ((*DYVal(v8)) == (*DYVal(r69))) goto label_0x2a9314;
    r70 = DYCallSDK(objc_enumerationMutation, r68);

label_0x2a9314: ;
    r71 = hook_or_fn_0x2a1934(v8[0]);
    r72 = DYMsg(r71, @selector(objectForKeyedSubscript:), @"id_str");
    r73 = hook_or_fn_0x2a1c1c(r72, @"id_str");
    if (!r73) goto label_0x2a9364;
    goto label_0x2a93d0;

label_0x2a9364: ;
    r74 = DYMsg(r71, @selector(objectForKeyedSubscript:), @"id");
    r75 = hook_or_fn_0x2a1c1c(r74, @"id");
    if (!r75) goto label_0x2a93a0;
    goto label_0x2a93c8;

label_0x2a93a0: ;
    r76 = DYMsg(r71, @selector(objectForKeyedSubscript:), @"room_id");
    r77 = hook_or_fn_0x2a1c1c(r76, @"room_id");
    r78 = DYMsg(arg2, @selector(length));
    if (!r78) goto label_0x2a93fc;
    r79 = DYMsg(arg2, @selector(isEqual:), r77);
    if (!r79) goto label_0x2a9424;

label_0x2a93ec: ;
    if (!v9) goto label_0x2a942c;
    goto label_0x2a9438;

label_0x2a93fc: ;
    r80 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"data");
    r81 = DYMsg(r80, @selector(count));
    if (((r81 == 1) & 1)) goto label_0x2a93ec;

label_0x2a9424: ;
    goto label_0x2a9438;
    if (!1) goto label_0x2a94ec;
    if ((0 + 1) < r69) goto label_0x2a9304;
    r82 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r82) goto label_0x2a92fc;
    goto label_0x2a9584;

label_0x2a9470: ;
    r83 = DYMsg(arg1, @selector(isEqual:), @"hot");
    if (!r83) goto label_0x2a94f4;
    r84 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"ranks");
    r85 = DYMsg(r77[0xc48], @selector(class));
    r86 = DYCallSDK(objc_opt_isKindOfClass, r84, r85, @"ranks");
    if (!(r86 & 1)) goto label_0x2a9890;
    r87 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"updated_at");
    r88 = hook_or_fn_0x2a1c1c(r87, r85, @"updated_at");
    if (r88) goto label_0x2a9724;
    goto label_0x2a9894;

label_0x2a94e4: ;
    goto label_0x2a98e8;

label_0x2a94ec: ;
    goto label_0x2a9588;

label_0x2a94f4: ;
    r89 = DYMsg(arg1, @selector(isEqual:), @"rank");
    if ((r89 & 1)) goto label_0x2a950c;
    r90 = DYMsg(arg1, @selector(isEqual:), @"audience");
    if (!r90) goto label_0x2a9894;

label_0x2a950c: ;
    r91 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"ranks");
    r92 = DYMsg(r88[0xc48], @selector(class));
    r93 = DYCallSDK(objc_opt_isKindOfClass, r91, r92, @"ranks");
    if (!(r93 & 1)) goto label_0x2a9894;
    r94 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"room_id_str");
    r95 = hook_or_fn_0x2a1c1c(r94, r92, @"room_id_str");
    if (!r95) goto label_0x2a9844;
    goto label_0x2a986c;

label_0x2a9578: ;
    goto label_0x2a98e4;

label_0x2a9580: ;

label_0x2a9584: ;
    if (!(((0 != 0) ? 0 : (0 + 1)) & 1)) goto label_0x2a95ac;
    goto label_0x2a9898;

label_0x2a95b4: ;
    r96 = DYMsg(0, @selector(count));
    if (!r96) goto label_0x2a9600;
    r97 = DYMsg(0, @selector(objectForKeyedSubscript:), @"status");
    r98 = hook_or_fn_0x2a19ac(r97, @"status");
    r99 = DYMsg(r98, @selector(length));
    if (((r99 == 0) & 1)) goto label_0x2a96fc;

label_0x2a9600: ;
    r100 = DYMsg(0, @selector(objectForKeyedSubscript:), @"id_str");
    r101 = hook_or_fn_0x2a1c1c(r100, @"id_str");
    if (!r101) goto label_0x2a963c;
    goto label_0x2a96a8;

label_0x2a963c: ;
    r102 = DYMsg(0, @selector(objectForKeyedSubscript:), @"id");
    r103 = hook_or_fn_0x2a1c1c(r102, @"id");
    if (!r103) goto label_0x2a9678;
    goto label_0x2a96a0;
    r104 = DYMsg(0, @selector(objectForKeyedSubscript:), @"room_id");
    r105 = hook_or_fn_0x2a1c1c(r104, @"room_id");
    r106 = DYMsg(arg2, @selector(length));
    if (!r106) goto label_0x2a96c4;
    r107 = DYMsg(r105, @selector(isEqual:), arg2);
    if (!r107) goto label_0x2a96f8;

label_0x2a96c4: ;
    if (!r105) goto label_0x2a96f0;
    r108 = DYMsg(0, @selector(objectForKeyedSubscript:), @"id_str");
    if ((r108 == 0)) goto label_0x2a9708;

label_0x2a96f0: ;
    goto label_0x2a9720;

label_0x2a96fc: ;
    goto label_0x2a9898;
    r109 = DYMsg(0, @selector(mutableCopy));
    r110 = DYMsg(r109, @selector(setObject:forKeyedSubscript:), 0, @"id_str");
    r111 = DYMsg(0, @selector(mutableCopy));
    r112 = DYMsg(r111, @selector(setObject:forKeyedSubscript:), r109, @"data");
    r113 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r11);
    r114 = DYMsg(r111, @selector(setObject:forKeyedSubscript:), r113, @"dy778_authenticated");
    r115 = DYMsg(arg1, @selector(isEqual:), @"audience");
    if (!(r115 & 1)) goto label_0x2a977c;
    goto label_0x2a9798;

label_0x2a977c: ;
    r116 = DYMsg(arg1, @selector(isEqual:), @"rank");

label_0x2a9798: ;
    r117 = DYMsg(r111, @selector(setObject:forKeyedSubscript:), v2, @"dy778_source");
    r118 = DYMsg(arg1, @selector(isEqual:), @"audience");
    if (!r118) goto label_0x2a97fc;
    r119 = DYMsg(r109, @selector(objectForKeyedSubscript:), @"rank_type");
    r120 = hook_or_fn_0x2a19ac(r119, @"rank_type", @"dy778_source");
    r121 = DYMsg(r111, @selector(setObject:forKeyedSubscript:), ((r120 == 0) ? DYVal(@"" ) : DYVal(r120)), @"dy778_rank_type");
    goto label_0x2a9898;

label_0x2a97fc: ;
    r122 = DYMsg(arg1, @selector(isEqual:), @"rank");
    if ((r122 & 1)) goto label_0x2a981c;
    r123 = DYMsg(arg1, @selector(isEqual:), @"hot");
    if (!r123) goto label_0x2a9898;

label_0x2a981c: ;
    r124 = DYMsg(r111, @selector(setObject:forKeyedSubscript:), @"3", @"dy778_rank_type");
    goto label_0x2a9898;
    goto label_0x2a9890;

label_0x2a983c: ;
    goto label_0x2a98e0;
    r125 = DYMsg(r109, @selector(objectForKeyedSubscript:), @"room_id");
    r126 = hook_or_fn_0x2a1c1c(r125, @"room_id");
    r127 = DYMsg(r101, @selector(length));
    if (!r127) goto label_0x2a9290;
    r128 = DYMsg(r126, @selector(length));
    if (!r128) goto label_0x2a9290;
    r129 = DYMsg(r101, @selector(isEqual:), r126);
    if (r129) goto label_0x2a9290;

label_0x2a9894: ;
    if (stack_chk_guard != v8) goto label_0x2a9918;
    return 0;

label_0x2a98d8: ;
    if (0) goto label_0x2a9900;
    goto label_0x2a8d58;

label_0x2a990c: ;
    goto label_0x2a98dc;

label_0x2a9918: ;
    goto label_0x2a9938;
    goto label_0x2a9938;
    goto label_0x2a9938;
    goto label_0x2a9938;
    goto label_0x2a9938;
    goto label_0x2a9938;
    goto label_0x2a9938;

label_0x2a9938: ;
    if (w1 != 1) goto label_0x2a9950;
    r130 = DYCallSDK(objc_begin_catch);
    r131 = DYCallSDK(objc_end_catch, r130);
    goto label_0x2a98ec;

label_0x2a9950: ;
    r132 = __Unwind_Resume();

label_0x2a8d44: ;
label_0x2a9268: ;
label_0x2a928c: ;
label_0x2a9290: ;
label_0x2a9298: ;
label_0x2a93c8: ;
label_0x2a93d0: ;
label_0x2a942c: ;
label_0x2a9438: ;
label_0x2a9588: ;
label_0x2a95ac: ;
label_0x2a9678: ;
label_0x2a96a0: ;
label_0x2a96a8: ;
label_0x2a96f8: ;
label_0x2a9708: ;
label_0x2a9720: ;
label_0x2a9724: ;
label_0x2a9834: ;
label_0x2a9844: ;
label_0x2a986c: ;
label_0x2a9890: ;
label_0x2a9898: ;
label_0x2a98a4: ;
label_0x2a98dc: ;
label_0x2a98e0: ;
label_0x2a98e4: ;
label_0x2a98e8: ;
label_0x2a98ec: ;
label_0x2a98f0: ;
label_0x2a9900: ;
label_0x2a9910: ;
    return (DYVal)DYVal();
}

// [0x2a9954..0x2aa418] // Refs: NSArray, NSData, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x2a9954(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114;
    DYVal local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v30, v8, w0;
    r1 = DYMsg(objc_getClass("NSData"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x2a999c;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x2a999c;
    r4 = DYMsg(arg0, @selector(length));
    if (r4 <= 0x400000) goto label_0x2a99bc;

label_0x2a999c: ;
    if (stack_chk_guard != v8) goto label_0x2aa414;
    return 0;

label_0x2a99bc: ;
    r5 = hook_or_fn_0x2a6710(arg0);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x2a9bb8;
    r7 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r9 = DYMsg(r5, @selector(bytes));
    r10 = DYMsg(r5, @selector(length));
    if (0 >= r10) goto label_0x2a9a38;
    if (r9[0] == 32) goto label_0x2a9a38;
    goto label_0x2a9a0c;
    r11 = DYMsg(r5, @selector(length));
    if ((0 + 1) >= r11) goto label_0x2a9b1c;
    if (r9[(0 + 1)] != 0x7b) goto label_0x2a9b1c;
    if ((arg1 & 1)) goto label_0x2a9c44;
    r12 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r5, 0, 0);
    r13 = hook_or_fn_0x2a1934(r12, r5, 0);
    r14 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"status_code");
    if (!r14) goto label_0x2a9ad4;
    r15 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"status_code");
    r16 = hook_or_fn_0x2a19ac(r15, @"status_code", 0);
    r17 = DYMsg(r16, @selector(isEqual:), @"0");
    if (!r17) goto label_0x2aa29c;
    r18 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"data");
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, @"data", 0);
    if (!(r20 & 1)) goto label_0x2aa014;
    r21 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"data");
    goto label_0x2aa01c;

label_0x2a9b1c: ;
    r22 = hook_or_fn_0x2a4d9c(r5);
    r23 = hook_or_fn_0x2a5074(r22, 7);
    r24 = hook_or_fn_0x2a4ffc(r22, 8);
    r25 = DYMsg(r24, @selector(length));
    if (!r25) goto label_0x2a9bc0;
    r26 = DYMsg(r23, @selector(length));
    if (!r26) goto label_0x2a9b84;
    r27 = DYMsg(r23, @selector(isEqual:), @"msg");
    if (!r15) goto label_0x2a9b80;
    if (!(r27 & 1)) goto label_0x2a9c2c;

label_0x2a9b80: ;
    if (!w0) goto label_0x2a9bc8;

label_0x2a9b84: ;
    r28 = hook_or_fn_0x2a6710(r24);
    r29 = hook_or_fn_0x2a4d9c(r28);
    goto label_0x2a9bd4;

label_0x2a9bb8: ;
    goto label_0x2a9c50;

label_0x2a9bc0: ;
    if ((r15 & 1)) goto label_0x2a9c2c;

label_0x2a9bc8: ;

label_0x2a9bd4: ;
    if (!r22) goto label_0x2a9c24;
    r30 = DYMsg(r22, @selector(objectForKeyedSubscript:), @(9007199261256542));
    r31 = hook_or_fn_0x2a1970(r30, @(9007199261256542));
    r32 = DYMsg(r31, @selector(count));
    if (r32 <= 0x3e8) goto label_0x2a9c58;
    goto label_0x2a9c38;

label_0x2a9c24: ;

label_0x2a9c38: ;

label_0x2a9c40: ;

label_0x2a9c44: ;
    goto label_0x2a99a0;

label_0x2a9c58: ;
    r33 = hook_or_fn_0x2a5074(r22, 2);
    r34 = hook_or_fn_0x2a5074(r22, 5);
    r35 = hook_or_fn_0x2a5074(r22, 14);
    r36 = DYMsg(r35, @selector(length));
    if (!r36) goto label_0x2a9cb4;
    goto label_0x2a9cd0;

label_0x2a9cb4: ;
    r37 = hook_or_fn_0x2a5074(r22, 10);
    r38 = DYMsg(r31, @selector(count));
    if (r38) goto label_0x2a9cf0;
    r39 = DYMsg(r33, @selector(length));
    if (r39) goto label_0x2a9cf0;
    r40 = DYMsg(r34, @selector(length));
    if (r40) goto label_0x2a9cf0;
    r41 = DYMsg(r37, @selector(length));
    if (!r41) goto label_0x2aa39c;

label_0x2a9cf0: ;
    r42 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (!r42) goto label_0x2a9de0;

label_0x2a9d1c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2a9d2c;
    r43 = DYCallSDK(objc_enumerationMutation, r31);
    r44 = hook_or_fn_0x2a4d9c((*DYVal(v8))[0]);
    r45 = hook_or_fn_0x2a5074(r44, 1);
    r46 = hook_or_fn_0x2a4ffc(r44, 2);
    r47 = hook_or_fn_0x2aa460(r45, r46);
    r48 = DYMsg(r47, @selector(objectForKeyedSubscript:), @"payload");
    r49 = DYMsg(r48, @selector(length));
    if ((r49 + 0) >= 0x400001) goto label_0x2a9fd0;
    if (!r47) goto label_0x2a9dc0;
    r50 = DYMsg(r8, @selector(addObject:), r47);
    if ((0 + 1) < r42) goto label_0x2a9d20;
    r51 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xe0, 16);
    if (r51) goto label_0x2a9d1c;
    r52 = hook_or_fn_0x2aa418(r33, 0x800, &local_0x60, &local_0xe0);
    r53 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r52, @"cursor");
    r54 = hook_or_fn_0x2aa418(r34, 0x2000, r52, @"cursor");
    r55 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r54, @"internal_ext");
    r56 = hook_or_fn_0x2a8b1c(r37, 0x2000, r54, @"internal_ext");
    if (!r56) goto label_0x2a9e64;
    r57 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r56, @"server");

label_0x2a9e64: ;
    r58 = hook_or_fn_0x2a50d0(r22, 8);
    r59 = DYMsg(r58, @selector(length));
    if (!r59) goto label_0x2a9e98;
    r60 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r58, @"heartbeat");

label_0x2a9e98: ;
    r61 = hook_or_fn_0x2a50d0(r22, 3);
    r62 = DYMsg(r61, @selector(length));
    if (!r62) goto label_0x2a9ec8;
    r63 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r61, @"fetch_interval");

label_0x2a9ec8: ;
    if (!1) goto label_0x2a9f78;
    r64 = hook_or_fn_0x2a50d0(r22, 9);
    r65 = DYMsg(r64, @selector(isEqual:), @"1");
    if (!r65) goto label_0x2a9f78;
    r66 = hook_or_fn_0x2a50d0((*DYVal(v8)), 2, @"1");
    r67 = DYMsg(r66, @selector(length));
    if (!r67) goto label_0x2a9f70;
    r68 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r66, @"ack_log");
    r69 = hook_or_fn_0x2a4ffc(r22, 5, r66, @"ack_log");
    if (r69) goto label_0x2a9f54;
    r70 = DYMsg(objc_getClass("NSData"), @selector(data));

label_0x2a9f54: ;
    r71 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r70, @"ack_payload");
    if (r69) goto label_0x2a9f6c;
    r72 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r8, @"messages");
    goto label_0x2a9c48;

label_0x2a9ff4: ;

label_0x2aa004: ;
    goto label_0x2a9c48;
    r73 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"messages");
    r74 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r75 = DYCallSDK(objc_opt_isKindOfClass, r73, r74, @"messages");
    if (!(r75 & 1)) goto label_0x2aa294;
    r76 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"messages");
    r77 = DYMsg(r76, @selector(count));
    if (r77 > 0x3e8) goto label_0x2aa298;
    r78 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"messages");
    r79 = DYMsg(r78, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r79) goto label_0x2aa1d4;

label_0x2aa0b0: ;

label_0x2aa0b4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2aa0c4;
    r80 = DYCallSDK(objc_enumerationMutation, r78);

label_0x2aa0c4: ;
    r81 = hook_or_fn_0x2a1934(v8[0]);
    r82 = DYMsg(r81, @selector(objectForKeyedSubscript:), @"payload");
    r83 = hook_or_fn_0x2aa418(r82, 0x400000, @"payload");
    r84 = DYMsg(DYMsg(r58[0xda0], @selector(alloc)), @selector(initWithBase64EncodedString:options:), r83, 0);
    r85 = DYMsg(r81, @selector(objectForKeyedSubscript:), @"method");
    r86 = hook_or_fn_0x2aa418(r85, 160, @"method", 0);
    r87 = hook_or_fn_0x2aa460(r86, r84, @"method", 0);
    r88 = DYMsg(r87, @selector(objectForKeyedSubscript:), @"payload");
    r89 = DYMsg(r88, @selector(length));
    if ((r89 + 0) >= 0x400001) goto label_0x2aa2a8;
    if (!r87) goto label_0x2aa1a0;
    r90 = DYMsg(r8, @selector(addObject:), r87);
    if ((0 + 1) < r79) goto label_0x2aa0b4;
    r91 = DYMsg(r78, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r91) goto label_0x2aa0b0;
    r92 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"cursor");
    r93 = hook_or_fn_0x2aa418(r92, 0x800, @"cursor", (v29 - 0xe0));
    r94 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r93, @"cursor");
    r95 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"internal_ext");
    r96 = hook_or_fn_0x2aa418(r95, 0x2000, @"internal_ext", @"cursor");
    r97 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r96, @"internal_ext");
    r98 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"push_server_v2");
    r99 = hook_or_fn_0x2a8b1c(r98, 0x2000, @"push_server_v2", @"internal_ext");
    if (!r99) goto label_0x2aa2c0;
    goto label_0x2aa2ec;
    goto label_0x2a9c40;
    goto label_0x2a9ff4;

label_0x2aa2c0: ;
    r100 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"push_server");
    r101 = hook_or_fn_0x2a8b1c(r100, @"push_server");

label_0x2aa2ec: ;
    if (!r101) goto label_0x2aa30c;
    r102 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r101, @"server");

label_0x2aa30c: ;
    r103 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"heartbeat_duration");
    r104 = hook_or_fn_0x2a19ac(r103, @"heartbeat_duration");
    r105 = DYMsg(r104, @selector(length));
    if (!r105) goto label_0x2aa354;
    r106 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r104, @"heartbeat");

label_0x2aa354: ;
    r107 = DYMsg((*DYVal(v8)), @selector(objectForKeyedSubscript:), @"fetch_interval");
    r108 = hook_or_fn_0x2a19ac(r107, @"fetch_interval");
    r109 = DYMsg(r108, @selector(length));
    if (!r109) goto label_0x2a9f98;
    r110 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r108, @"fetch_interval");
    goto label_0x2a9f98;

label_0x2aa39c: ;
    if (!1) goto label_0x2aa3f0;
    r111 = hook_or_fn_0x2a50d0((*DYVal(v8)), 9);
    r112 = DYMsg(r111, @selector(isEqual:), @"1");
    if (!r112) goto label_0x2aa3cc;
    goto label_0x2a9cf0;

label_0x2aa3cc: ;
    r113 = hook_or_fn_0x2a50d0((*DYVal(v8)), 8);
    r114 = DYMsg(r113, @selector(length));
    if (r114) goto label_0x2a9cf0;
    goto label_0x2aa004;

label_0x2aa414: ;

label_0x2a99a0: ;
label_0x2a9a0c: ;
label_0x2a9a38: ;
label_0x2a9ad4: ;
label_0x2a9c2c: ;
label_0x2a9c48: ;
label_0x2a9c50: ;
label_0x2a9cd0: ;
label_0x2a9d20: ;
label_0x2a9d2c: ;
label_0x2a9dc0: ;
label_0x2a9de0: ;
label_0x2a9f6c: ;
label_0x2a9f70: ;
label_0x2a9f78: ;
label_0x2a9f98: ;
label_0x2a9fd0: ;
label_0x2aa014: ;
label_0x2aa01c: ;
label_0x2aa1a0: ;
label_0x2aa1d4: ;
label_0x2aa294: ;
label_0x2aa298: ;
label_0x2aa29c: ;
label_0x2aa2a8: ;
label_0x2aa3f0: ;
    return (DYVal)DYVal();
}

// [0x2aa418..0x2aa460] // Refs: NSString
DYVal hook_or_fn_0x2aa418(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2aa44c;
    r3 = DYMsg(arg0, @selector(length));
    return ((r3 > arg1) ? DYVal(@"" ) : DYVal(arg0));

label_0x2aa44c: ;
    return (DYVal)DYVal();
}

// [0x2aa460..0x2aa554] // Refs: NSDictionary
DYVal hook_or_fn_0x2aa460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x2aa524;
    r2 = DYMsg(arg0, @selector(length));
    if (r2 > 0xa0) goto label_0x2aa524;
    r3 = DYMsg(arg0, @selector(hasPrefix:), @"Webcast");
    if ((r3 & 1)) goto label_0x2aa4b4;
    r4 = DYMsg(arg0, @selector(isEqual:), @"LinkMicMethod");
    if (!r4) goto label_0x2aa524;
    r5 = DYMsg(arg1, @selector(length));
    if (!r5) goto label_0x2aa524;
    r6 = hook_or_fn_0x2a6710(arg1, arg1, @"LinkMicMethod", arg3);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x2aa544;
    r8 = hook_or_fn_0x2a4d9c(r6, arg1, @"LinkMicMethod", arg3);
    if (!r8) goto label_0x2aa548;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    goto label_0x2aa548;

label_0x2aa524: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x2aa550;
    return 0;

label_0x2aa544: ;
    goto label_0x2aa528;

label_0x2aa550: ;

label_0x2aa4b4: ;
label_0x2aa528: ;
label_0x2aa548: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKDanmakuIdentity

@implementation DKDanmakuIdentity

// [0x2aa554..0x2aa568]
- (id)model {
    return self->_model;
}

// [0x2aa568..0x2aa56c]
- (void)setModel:(id)model {
    self->_model = model;
    return;
}


@end
