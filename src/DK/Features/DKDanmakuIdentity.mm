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
    r6 = [(id)r3 isEqual:r5];
    if (!r6) goto label_0x2a6034;

label_0x2a5f98: ;
    if (!((r5 != 0) ? r5 : r3)) goto label_0x2a6034;
    r7 = hook_or_fn_0x2a5074(r1, 3);
    r8 = hook_or_fn_0x2a4ffc(r1, 9);
    r9 = hook_or_fn_0x2a6308(r8, 9);
    r10 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    goto label_0x2a6038;

label_0x2a6034: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2a6058;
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
    r2 = [(id)r1 length];
    if (!r2) goto label_0x2a6098;
    goto label_0x2a62f4;
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x2a61bc;
    r4 = [(id)arg0 stringByReplacingOccurrencesOfString:@"," withString:@""];
    r5 = [(id)r4 stringByReplacingOccurrencesOfString:@"，" withString:@""];
    r6 = [(id)r5 stringByReplacingOccurrencesOfString:@"+" withString:@""];
    r7 = [(id)r6 stringByReplacingOccurrencesOfString:@"＋" withString:@""];
    r8 = [(id)r7 stringByReplacingOccurrencesOfString:@"钻" withString:@""];
    r9 = [(id)r8 stringByReplacingOccurrencesOfString:@"分" withString:@""];
    r10 = [(id)r9 stringByReplacingOccurrencesOfString:@"音浪" withString:@""];
    r11 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r12 = [(id)r10 stringByTrimmingCharactersInSet:r11];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x2a62f0;
    r14 = [(id)r12 hasSuffix:@"亿"];
    if (!(r14 & 1)) goto label_0x2a61c4;
    goto label_0x2a6238;
    goto label_0x2a62f4;

label_0x2a61c4: ;
    r15 = [(id)r12 hasSuffix:@"万"];
    if ((r15 & 1)) goto label_0x2a6238;
    r16 = [(id)r12 hasSuffix:@"w"];
    if ((r16 & 1)) goto label_0x2a6238;
    r17 = [(id)r12 hasSuffix:@"W"];
    if ((r17 & 1)) goto label_0x2a6238;
    r18 = [(id)r12 hasSuffix:@"千"];
    if ((r18 & 1)) goto label_0x2a6238;
    r19 = [(id)r12 hasSuffix:@"k"];
    if ((r19 & 1)) goto label_0x2a6238;
    r20 = [(id)r12 hasSuffix:@"K"];
    if (!r20) goto label_0x2a625c;
    r21 = [(id)r12 length];
    r22 = [(id)r12 substringToIndex:(r21 - 1)];

label_0x2a625c: ;
    r23 = [NSScanner scannerWithString:r22];
    r24 = [(id)r23 scanDouble:&local_0x8];
    if (!r24) goto label_0x2a62e8;
    r25 = [(id)r23 isAtEnd];
    if (!r25) goto label_0x2a62e8;
    if (@selector(iconOnlyMode) hi 0) goto label_0x2a62e8;
    if (!1022) goto label_0x2a62e8;
    r26 = [NSString stringWithFormat:@"%llu"];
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
    r2 = [NSMutableArray new];
    r3 = [(id)r1 objectForKeyedSubscript:@(9007199261256542)];
    r4 = hook_or_fn_0x2a1970(r3, v30, @(9007199261256542), arg3);
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x60 count:16];
    if (!r5) goto label_0x2a63ec;

label_0x2a6378: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a6388;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [NSData class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r7);
    if (!(r8 & 1)) goto label_0x2a63d4;
    r9 = [(*v8)[0] length];
    if (r9 hi 0x1000) goto label_0x2a63d4;
    r10 = [[NSString alloc] initWithData:(*v8)[0] encoding:4];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x2a63c4;
    r12 = [(id)r2 addObject:r10];
    r13 = [(id)r2 count];
    if (r13 == 12) goto label_0x2a63ec;
    if ((0 + 1) < r5) goto label_0x2a637c;
    r14 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x60 count:16];
    if (r14) goto label_0x2a6378;
    r15 = [NSDictionary dictionaryWithObjects:&local_0x48 forKeys:&local_0x40 count:1];
    r16 = [NSDictionary dictionaryWithObjects:&local_0x58 forKeys:&local_0x50 count:1];
    r17 = hook_or_fn_0x2a1c74(r16, r7, &local_0x58, &local_0x50);
    r18 = [(id)r17 objectForKeyedSubscript:@"avatarURLs"];
    if ((*stack_chk_guard) != @"url_list") goto label_0x2a649c;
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
    r1 = [(id)arg1 objectForKeyedSubscript:@"rank"];
    r2 = hook_or_fn_0x2a19ac(r1, arg1, @"rank", arg3);
    r3 = [(id)r2 UTF8String];
    r4 = DY_SDK_CALL(strtoull, r3, 0, 10, arg3);
    r5 = [(id)arg2 objectForKeyedSubscript:@"rank"];
    r6 = hook_or_fn_0x2a19ac(r5, 0, @"rank", arg3);
    r7 = [(id)r6 UTF8String];
    r8 = DY_SDK_CALL(strtoull, r7, 0, 10, arg3);
    if (!r4) goto label_0x2a6548;
    if (!r8) goto label_0x2a6548;
    if (r4 == r8) goto label_0x2a6548;
    goto label_0x2a65c4;

label_0x2a6548: ;
    if (((r4 < r8) ? -1 : (-1 + 1)) != r8) goto label_0x2a65b8;
    r9 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r10 = hook_or_fn_0x2a1c1c(r9, @"uid");
    r11 = [(id)arg2 objectForKeyedSubscript:@"uid"];
    r12 = hook_or_fn_0x2a1c1c(r11, @"uid");
    r13 = [(id)r10 compare:r12];
    goto label_0x2a65c4;

label_0x2a65b8: ;
    return ((r13 == 0) ? 1 : (1 + 1));

label_0x2a65c4: ;
    return (DYVal)DYVal();
}

// [0x2a65d8..0x2a6670] // Refs: NSMutableData
DYVal hook_or_fn_0x2a65d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSMutableData new];
    if (!arg1) goto label_0x2a6620;
    r2 = hook_or_fn_0x2a6670(r1, 16, arg2, arg3);
    r3 = [(id)arg1 unsignedLongLongValue];
    r4 = hook_or_fn_0x2a6670(r1, r3, arg2, arg3);
    r5 = [(id)arg0 dataUsingEncoding:4];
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
    r1 = [(id)arg0 appendBytes:&local_0xf length:1];
    if (arg1 hi 0x7f) goto label_0x2a668c;
    return r1;
}

// [0x2a66c0..0x2a6710]
DYVal hook_or_fn_0x2a66c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v21;
    r1 = hook_or_fn_0x2a6670(arg0, v21, arg2, arg3);
    r2 = [(id)arg2 length];
    r3 = hook_or_fn_0x2a6670(arg0, r2, arg2, arg3);
    r4 = [(id)arg0 appendData:arg2];
    return arg0;
}

// [0x2a6710..0x2a6864] // Refs: NSMutableData
DYVal hook_or_fn_0x2a6710(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x78, local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = (chkstk_darwin)(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x2a6754;
    r3 = [(id)r1 length];
    if (r3 ls 0x400000) goto label_0x2a675c;

label_0x2a6754: ;
    goto label_0x2a6840;
    r4 = [(id)r1 bytes];
    r5 = [(id)r1 length];
    if (r5 < 2) goto label_0x2a6838;
    if ((*r4) != 31) goto label_0x2a6838;
    if (r4[0x1] != 0x8b) goto label_0x2a6838;
    r6 = [(id)r1 bytes];
    r7 = [(id)r1 length];
    r8 = DY_SDK_CALL(inflateInit2_, &local_0x8, 31, "1.2.12", 112);
    if (r8) goto label_0x2a6840;
    r9 = [NSMutableData new];

label_0x2a67d8: ;
    if (0) goto label_0x2a6814;
    r10 = DY_SDK_CALL(inflate, &local_0x8, 0);
    r11 = [(id)r9 appendBytes:&local_0x78 length:(0x4000 - 0x4000)];
    r12 = [(id)r9 length];
    if (r12 ls 0x400000) goto label_0x2a67d8;

label_0x2a6814: ;
    r13 = DY_SDK_CALL(inflateEnd, &local_0x8);
    goto label_0x2a6840;
    if ((*stack_chk_guard) != v8) goto label_0x2a6860;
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
    r1 = [(id)arg0 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r1) goto label_0x2a6970;

label_0x2a68a4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2a68b4;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x2a68b4: ;
    r3 = hook_or_fn_0x2a19ac(v8[0]);
    r4 = [(id)r3 length];
    if (!r4) goto label_0x2a68ec;
    r5 = hook_or_fn_0x2a6b2c(@"0", r3);
    goto label_0x2a6950;

label_0x2a68ec: ;
    r6 = hook_or_fn_0x2a1ab4(@"0");
    r7 = [(id)r6 hasPrefix:@"-"];
    if (!r7) goto label_0x2a6950;
    r8 = [(id)r6 substringFromIndex:1];
    r9 = hook_or_fn_0x2a6b2c(@"0", r8, 1);
    if ((0 + 1) < r1) goto label_0x2a68a8;
    r10 = [(id)arg0 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r10) goto label_0x2a68a4;
    goto label_0x2a697c;

label_0x2a6970: ;
    r11 = [@"0" length];
    r12 = [@"0" length];
    if (r11 != r12) goto label_0x2a69a0;
    r13 = [@"0" compare:@"0"];
    goto label_0x2a69b8;
    r14 = [@"0" length];
    r15 = [@"0" length];

label_0x2a69b8: ;
    r16 = [((v0 == -1) ? @"0" : @"0") length];
    r17 = [((v0 == -1) ? @"0" : @"0") length];
    r18 = [NSMutableString new];

label_0x2a69f0: ;
    if (r16 <= 0) goto label_0x2a6a88;
    r19 = [((v0 == -1) ? @"0" : @"0") characterAtIndex:(r16 - 1)];
    if ((((r17 - 1) >> 63) & 1)) goto label_0x2a6a34;
    r20 = [((v0 == -1) ? @"0" : @"0") characterAtIndex:(r17 - 1)];
    goto label_0x2a6a38;

label_0x2a6a34: ;

label_0x2a6a38: ;
    r21 = [NSString stringWithFormat:@"%d"];
    r22 = [(id)r18 insertString:r21 atIndex:0];
    goto label_0x2a69f0;

label_0x2a6a88: ;
    r23 = [(id)r18 length];
    if (r23 < 2) goto label_0x2a6ab8;
    r24 = [(id)r18 hasPrefix:@"0"];
    if (!r24) goto label_0x2a6ab8;
    r25 = [(id)r18 deleteCharactersInRange:0];
    goto label_0x2a6a90;

label_0x2a6ab8: ;
    if (v0 != -1) goto label_0x2a6ad4;
    r26 = [(id)r18 isEqual:@"0"];
    if (!r26) goto label_0x2a6b08;
    if ((*stack_chk_guard) != v0) goto label_0x2a6b28;
    return r18;

label_0x2a6b08: ;
    r27 = [@"-" stringByAppendingString:r18];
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
    r1 = [(id)arg0 length];
    r2 = [(id)arg1 length];
    r3 = [NSMutableString new];
    if (0) goto label_0x2a6b8c;

label_0x2a6b84: ;
    if (!(((r1 - 1) >> 63) & 1)) goto label_0x2a6b8c;
    if ((((r2 - 1) >> 63) & 1)) goto label_0x2a6c10;

label_0x2a6b8c: ;
    if ((((r1 - 1) >> 63) & 1)) goto label_0x2a6bc4;
    r4 = [(id)arg0 characterAtIndex:(r1 - 1)];
    if ((((r2 - 1) >> 63) & 1)) goto label_0x2a6bcc;

label_0x2a6bac: ;
    r5 = [(id)arg1 characterAtIndex:(r2 - 1)];
    goto label_0x2a6bd0;

label_0x2a6bc4: ;
    if (!((((r2 - 1) - 1) >> 63) & 1)) goto label_0x2a6bac;

label_0x2a6bcc: ;

label_0x2a6bd0: ;
    r6 = [NSString stringWithFormat:@"%u"];
    r7 = [(id)r3 insertString:r6 atIndex:0];
    if (!0) goto label_0x2a6b84;
    goto label_0x2a6b8c;

label_0x2a6c10: ;
    r8 = [(id)r3 length];
    if (r8 < 2) goto label_0x2a6c40;
    r9 = [(id)r3 hasPrefix:@"0"];
    if (!r9) goto label_0x2a6c40;
    r10 = [(id)r3 deleteCharactersInRange:0];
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
    r2 = [NSMutableArray new];
    r3 = [NSMutableArray new];
    r4 = [NSMutableSet new];
    r5 = [(id)r1 objectForKeyedSubscript:@(9007199261256542)];
    r6 = hook_or_fn_0x2a1970(r5, arg1, @(9007199261256542), arg3);
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x2a6e7c;

label_0x2a6ce8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a6cfc;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x2a4d9c((*v8)[0]);
    r10 = hook_or_fn_0x2a50d0(r9, 1);
    r11 = hook_or_fn_0x2a1c1c(r10, 1);
    if (!r11) goto label_0x2a6e50;
    r12 = [(id)r4 containsObject:r11];
    if ((r12 & 1)) goto label_0x2a6e50;
    r13 = [(id)r4 addObject:r11];
    r14 = hook_or_fn_0x2a517c(r9, 2, r11);
    r15 = [(id)r14 length];
    if (!r15) goto label_0x2a6d74;
    r16 = [(id)r3 addObject:r14];

label_0x2a6d74: ;
    r17 = hook_or_fn_0x2a5074(r9, 3);
    r18 = [(id)r14 length];
    r19 = hook_or_fn_0x2a4ffc(r9, 4);
    r20 = hook_or_fn_0x2a6308(r19, 4);
    r21 = [NSDictionary dictionaryWithObjects:&local_0xe0 forKeys:&local_0xc0 count:4];
    r22 = [(id)r2 addObject:r21];
    r23 = [(id)r2 count];
    if (r23 == 0xc8) goto label_0x2a6e74;
    if ((0 + 1) < r7) goto label_0x2a6cf0;
    r24 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r24) goto label_0x2a6ce8;
    goto label_0x2a6e7c;
    r25 = [(id)r2 count];
    if (!r25) goto label_0x2a6eec;
    r26 = [(0 + 1) count];
    if (!r26) goto label_0x2a6efc;
    r27 = hook_or_fn_0x2a6864((0 + 1), 4, &local_0x40, (v29 - 0xe0));
    goto label_0x2a6f04;

label_0x2a6eec: ;
    goto label_0x2a6f58;

label_0x2a6efc: ;

label_0x2a6f04: ;
    r28 = hook_or_fn_0x2a50d0(r1, 2);
    r29 = [NSDictionary dictionaryWithObjects:&local_0xa0 forKeys:&local_0x80 count:4];
    if (!r26) goto label_0x2a6f54;

label_0x2a6f54: ;
    if ((*stack_chk_guard) != v8) goto label_0x2a6f80;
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
    r1 = hook_or_fn_0x2a717c(DY_SDK_CALL(NSClassFromString, @"IESLiveHTTPClientWrapper"), @"getCurrentHostURL", arg2, arg3);
    r2 = [NSURL class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2a6fe4;
    r4 = [(id)r1 absoluteString];
    goto label_0x2a6ff4;

label_0x2a6fe4: ;
    r5 = hook_or_fn_0x2a18cc(r1);

label_0x2a6ff4: ;
    r6 = [NSURLComponents componentsWithString:v0];
    r7 = [(id)r6 host];
    r8 = [(id)r7 lowercaseString];
    r9 = [(id)r8 isEqual:@"webcast.amemv.com"];
    if (!(r9 & 1)) goto label_0x2a70b0;

label_0x2a7044: ;
    r10 = [(id)r6 scheme];
    r11 = [(id)r10 lowercaseString];
    r12 = [(id)r11 isEqual:@"https"];
    if (!r12) goto label_0x2a70a4;
    r13 = [(id)r6 user];
    if (r13) goto label_0x2a70a0;
    r14 = [(id)r6 password];
    if (!r14) goto label_0x2a70f8;

label_0x2a70a0: ;
    goto label_0x2a70d4;

label_0x2a70b0: ;
    r15 = [(id)r8 hasPrefix:@"webcast"];
    if (!r15) goto label_0x2a70d4;
    r16 = [(id)r8 hasSuffix:@".douyin.com"];
    if (r16) goto label_0x2a7044;

label_0x2a70d4: ;
    return @"https://webcast.amemv.com";

label_0x2a70f8: ;
    r17 = [(id)r6 port];
    if (!r17) goto label_0x2a713c;
    r18 = [(id)r6 port];
    r19 = [(id)r18 integerValue];
    if (r19 != 0x1bb) goto label_0x2a70d4;
    goto label_0x2a7144;

label_0x2a7144: ;
    r20 = [(id)r6 setPath:@""];
    r21 = [(id)r6 setQuery:0];
    r22 = [(id)r6 setFragment:0];
    r23 = [(id)r6 string];
    goto label_0x2a70dc;

label_0x2a70a4: ;
label_0x2a70dc: ;
label_0x2a713c: ;
    return (DYVal)DYVal();
}

// [0x2a717c..0x2a71f4]
DYVal hook_or_fn_0x2a717c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!arg0) goto label_0x2a71d8;
    r2 = hook_or_fn_0x2a71f4(arg0, r1, "@", "");
    if (!r2) goto label_0x2a71d8;
    r3 = objc_msgSend(arg0, r1, "@");
    goto label_0x2a71dc;
    if (r1 != 1) goto label_0x2a71f0;
    r4 = DY_SDK_CALL(objc_begin_catch, r3, r1, "@", "");
    r5 = DY_SDK_CALL(objc_end_catch, r4, r1, "@", "");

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
    r1 = [(id)arg0 methodSignatureForSelector:arg1];
    if (!r1) goto label_0x2a72ac;
    r2 = [(id)r1 numberOfArguments];
    r3 = DY_SDK_CALL(strlen, arg3, arg1, arg1, arg3);
    if (r2 != (r3 + 2)) goto label_0x2a72ac;
    r4 = [(id)r1 methodReturnType];
    r5 = DY_SDK_CALL(strchr, arg2, (*r4), arg1, arg3);
    if (!r5) goto label_0x2a72ac;
    r6 = DY_SDK_CALL(strlen, arg3, (*r4), arg1, arg3);
    if (0 >= r6) goto label_0x2a72c4;
    r7 = [(id)r1 getArgumentTypeAtIndex:(0 + 2)];

label_0x2a7274: ;
    if (!(*r7)) goto label_0x2a7298;
    r8 = DY_SDK_CALL(memchr, "rnNoORV", (*r7), 8);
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
    r3 = hook_or_fn_0x2a717c(DY_SDK_CALL(NSClassFromString, @"AWEUserService"), @"sharedService", arg2, arg3);
    r4 = [@[@"currentLoginUser", @"currentUser"] countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r4) goto label_0x2a7488;

label_0x2a7354: ;

label_0x2a7358: ;
    if ((*v8) == v9) goto label_0x2a7370;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser"]);

label_0x2a7370: ;
    r6 = hook_or_fn_0x2a717c(r3, v8[0]);
    r7 = hook_or_fn_0x2a717c(r6, @"userID");
    r8 = hook_or_fn_0x2a1c1c(r7, @"userID");
    r9 = hook_or_fn_0x2a717c(r6, @"secUserID");
    r10 = [NSString class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10);
    r12 = [(id)r8 isEqual:r2];
    if (!r12) goto label_0x2a7434;
    r13 = [(((*v8) != v9) ? r9 : 0) length];
    if (!r13) goto label_0x2a7434;
    r14 = hook_or_fn_0x191df0(r13, r10, r2);
    r15 = hook_or_fn_0x2a1c1c(r14, r10, r2);
    r16 = [(id)r2 isEqual:r15];
    if (!r16) goto label_0x2a743c;
    goto label_0x2a7440;

label_0x2a7434: ;
    goto label_0x2a744c;

label_0x2a743c: ;

label_0x2a7440: ;
    if (!1) goto label_0x2a7494;
    if ((0 + 1) < r4) goto label_0x2a7358;
    r17 = [@[@"currentLoginUser", @"currentUser"] countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r17) goto label_0x2a7354;

label_0x2a7488: ;
    goto label_0x2a7498;

label_0x2a7494: ;
    goto label_0x2a74a8;

label_0x2a74a0: ;
    if ((*stack_chk_guard) != v8) goto label_0x2a74c0;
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
    r1 = [(id)arg0 isEqual:@"/webcast/ranklist/hour_detail/"];
    if (!r1) goto label_0x2a7548;
    r2 = [(id)arg1 mutableCopy];
    if (!r2) goto label_0x2a7514;
    goto label_0x2a751c;
    r3 = [NSMutableDictionary new];
    r4 = hook_or_fn_0x2a72cc(r2, arg1, @"/webcast/ranklist/hour_detail/", arg3);
    r5 = [(id)r3 setObject:r4 forKeyedSubscript:@"sec_user_id"];

label_0x2a7548: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWENetworkService")) goto label_0x2a7578;
    r6 = [(id)arg0 isEqual:@"/webcast/ranklist/hot"];
    if (!(r6 & 1)) goto label_0x2a7580;
    goto label_0x2a7590;

label_0x2a7578: ;
    goto label_0x2a76e4;

label_0x2a7580: ;
    r7 = hook_or_fn_0x2a6f84();
    r8 = [(id)r7 stringByAppendingString:arg0];
    r9 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:timeout:completion:", arg0);
    r10 = hook_or_fn_0x2a71f4(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r9, "@", "@@d@");
    if (!r10) goto label_0x2a7610;
    r11 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r9, r8);
    *0 = r11;
    goto label_0x2a76d4;
    if (r9 != 1) goto label_0x2a77d8;
    r12 = DY_SDK_CALL(objc_begin_catch, r11, r9, r8, r3);
    r13 = DY_SDK_CALL(objc_end_catch, r12, r9, r8, r3);

label_0x2a7610: ;
    r14 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:needCommonParams:completion:");
    r15 = hook_or_fn_0x2a71f4(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r14, "@v", "@@B@");
    if ((r15 & 1)) goto label_0x2a7654;
    r16 = hook_or_fn_0x2a71f4(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r14, "@v", "@@c@");
    if (!r16) goto label_0x2a7720;

label_0x2a7654: ;
    r17 = [DY_SDK_CALL(NSClassFromString, @"AWENetworkService") methodSignatureForSelector:r14];
    r18 = [(id)r17 methodReturnType];
    if ((*r18) != 64) goto label_0x2a76b8;
    r19 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r14, r8);
    *0 = r19;
    goto label_0x2a76cc;
    r20 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r19, r8);

label_0x2a76d4: ;
    return 1;
    goto label_0x2a770c;

label_0x2a770c: ;
    if (w1 != 1) goto label_0x2a77d8;
    r21 = DY_SDK_CALL(objc_begin_catch);
    r22 = DY_SDK_CALL(objc_end_catch, r21);

label_0x2a7720: ;
    r23 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:completion:");
    r24 = hook_or_fn_0x2a71f4(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r23, "@v", "@@@");
    if (!r24) goto label_0x2a77d0;
    r25 = [DY_SDK_CALL(NSClassFromString, @"AWENetworkService") methodSignatureForSelector:r23];
    r26 = [(id)r25 methodReturnType];
    if ((*r26) != 64) goto label_0x2a77a8;
    r27 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r23, r8);
    *0 = r27;
    goto label_0x2a76cc;
    r28 = objc_msgSend(r27, r23, r8);
    goto label_0x2a76cc;
    goto label_0x2a77c0;

label_0x2a77c0: ;
    if (w1 != 1) goto label_0x2a77d8;
    r29 = DY_SDK_CALL(objc_begin_catch);
    r30 = DY_SDK_CALL(objc_end_catch, r29);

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
    r1 = DY_SDK_CALL(NSSelectorFromString, @"cancel", arg1, arg2, arg3);
    r2 = hook_or_fn_0x2a71f4(arg0, r1, "v", "");
    if (!r2) goto label_0x2a7810;
    r3 = objc_msgSend(arg0, r1, "v");

label_0x2a7810: ;
    return arg0;
    if (w1 != 1) goto label_0x2a7830;
    r4 = DY_SDK_CALL(objc_begin_catch, arg0);
    r5 = DY_SDK_CALL(objc_end_catch, r4);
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
    return DY_SDK_CALL(dispatch_once, 0x88e630, __global_block_0x2a7894);
}

// [0x2a7894..0x2a7a8c] // GlobalBlock struct @ 0x745730 | Refs: NSString, r3
DYVal __global_block_invoke_0x2a7894(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x10, local_0x40, local_0x60, local_0xa0, local_0xb0, local_0xc0;
    DYVal stack_chk_guard, v8;
    r1 = [@[@[@"IESLiveIMMessageNormalDispatcher", @"didRecievePacket:"], @[@"IESLiveIMMessageNormalDispatcher", @"didReceivePacket:"], @[@"IESLiveIMMessageDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMMessageDispatcher", @"didReceiveMessages:"], @[@"IESLiveIMMessageDispatcher", @"dispatchMessage:"], @[@"IESLiveIMBaseDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMBaseDispatcher", @"didReceiveMessages:"], @[@"IESLiveIMBaseDispatcher", @"dispatchMessage:"]] countByEnumeratingWithState:&local_0x60 objects:&local_0xc0 count:16];
    if (!r1) goto label_0x2a7a64;

label_0x2a78e8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2a78f8;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@[@"IESLiveIMMessageNormalDispatcher", @"didRecievePacket:"], @[@"IESLiveIMMessageNormalDispatcher", @"didReceivePacket:"], @[@"IESLiveIMMessageDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMMessageDispatcher", @"didReceiveMessages:"], @[@"IESLiveIMMessageDispatcher", @"dispatchMessage:"], @[@"IESLiveIMBaseDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMBaseDispatcher", @"didReceiveMessages:"], @[@"IESLiveIMBaseDispatcher", @"dispatchMessage:"]]);

label_0x2a78f8: ;
    r3 = [v8[0] objectAtIndexedSubscript:0];
    r4 = [v8[0] objectAtIndexedSubscript:1];
    r5 = DY_SDK_CALL(NSSelectorFromString, r4, 1);
    r6 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, r3), r5, 1);
    if (!r6) goto label_0x2a7a4c;
    r7 = DY_SDK_CALL(method_getNumberOfArguments, r6, r5, 1);
    if (r7 != 3) goto label_0x2a7a4c;
    r8 = DY_SDK_CALL(method_getReturnType, r6, &local_0xb0, 12);
    r9 = DY_SDK_CALL(method_getArgumentType, r6, 2, &local_0xa0, 12);
    if (0 != 0x76) goto label_0x2a7a4c;
    if (0 != 64) goto label_0x2a7a4c;
    r10 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x10, 2, &local_0xa0, 12);
    r11 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, r3), r5, r10, 0x745de8);
    if ((r11 & 1)) goto label_0x2a79e4;
    r12 = DY_SDK_CALL(imp_removeBlock, r10, r5, r10, 0x745de8);

label_0x2a79e4: ;
    r13 = [v8[0] objectAtIndexedSubscript:0];
    r14 = [v8[0] objectAtIndexedSubscript:1];
    r15 = [NSString stringWithFormat:@"LiveAnalysis.%@.%@"];
    r16 = hook_or_fn_0x19213c(r15, r11, @"LiveAnalysis.%@.%@");
    r17 = __Block_object_dispose(&local_0x40, 8, @"LiveAnalysis.%@.%@");
    if ((0 + 1) < r1) goto label_0x2a78ec;
    r18 = [@[@[@"IESLiveIMMessageNormalDispatcher", @"didRecievePacket:"], @[@"IESLiveIMMessageNormalDispatcher", @"didReceivePacket:"], @[@"IESLiveIMMessageDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMMessageDispatcher", @"didReceiveMessages:"], @[@"IESLiveIMMessageDispatcher", @"dispatchMessage:"], @[@"IESLiveIMBaseDispatcher", @"didRecieveMessages:"], @[@"IESLiveIMBaseDispatcher", @"didReceiveMessages:"], @[@"IESLiveIMBaseDispatcher", @"dispatchMessage:"]] countByEnumeratingWithState:&local_0x60 objects:&local_0xc0 count:16];
    if (r18) goto label_0x2a78e8;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2a7a74;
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
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x2a7b38;
    r3 = [(id)arg2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x2a7c00;

label_0x2a7afc: ;
    if ((*v8) == g_data_0x88bfbc) goto label_0x2a7b0c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, arg2);

label_0x2a7b0c: ;
    if (!500) goto label_0x2a7b30;
    r5 = hook_or_fn_0x2a7c2c(v8[0], v22);
    if ((0 + 1) < r3) goto label_0x2a7b00;
    r6 = [(id)arg2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x2a7afc;

label_0x2a7b30: ;
    goto label_0x2a7c00;

label_0x2a7b38: ;
    r7 = hook_or_fn_0x2a717c(arg2, @"object");
    r8 = hook_or_fn_0x2a717c(r7, @"messagesArray");
    r9 = [(500 - 1)[0xc48] class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9);
    if ((r10 & 1)) goto label_0x2a7b98;
    r11 = hook_or_fn_0x2a717c(arg2, @"messages");
    r12 = [(500 - 1)[0xc48] class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12);
    if (!(r13 & 1)) goto label_0x2a7bf8;
    r14 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r14) goto label_0x2a7bf0;

label_0x2a7bbc: ;
    if ((*v8) == (*v8)) goto label_0x2a7bcc;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x2a7bcc: ;
    if (!500) goto label_0x2a7bf0;
    r16 = hook_or_fn_0x2a7c2c(v8[0], v22);
    if ((0 + 1) < r14) goto label_0x2a7bc0;
    r17 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r17) goto label_0x2a7bbc;
    goto label_0x2a7c00;

label_0x2a7bf8: ;
    r18 = hook_or_fn_0x2a7c2c(arg2, v22);
    return (v8[0x8][0x18])(arg1, v22, arg2);
    if ((*stack_chk_guard) != v8[0x8][0x18]) goto label_0x2a7c28;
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
    r10 = [(id)arg0 class];
    r11 = DY_SDK_CALL(NSStringFromClass, r10);
    r12 = [(id)r7 length];
    if (r12) goto label_0x2a7da4;
    r13 = [((r11 == 0) ? @"" : r11) containsString:@"RoomRankMessage"];
    if (!r13) goto label_0x2a7da4;
    r14 = hook_or_fn_0x2a717c(arg0, @"data", @"RoomRankMessage");

label_0x2a7da4: ;
    r15 = hook_or_fn_0x2a8990(@"WebcastRoomRankMessage");
    if (!r15) goto label_0x2a8968;
    r16 = [@"WebcastRoomRankMessage" isEqual:@"WebcastRoomRankMessage"];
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
    r22 = [(id)r21 length];
    if (!r22) goto label_0x2a7eac;
    goto label_0x2a7eb0;

label_0x2a7eac: ;
    r23 = [@[@"ranksListArray", @"audienceRanksArray", @"ranksArray", @"ranks", @"rankList"] countByEnumeratingWithState:&local_0x160 objects:&local_0x350 count:16];
    if (!r23) goto label_0x2a7f50;

label_0x2a7ee0: ;

label_0x2a7ee4: ;
    if ((*v8) == (*v8)) goto label_0x2a7ef4;
    r24 = DY_SDK_CALL(objc_enumerationMutation, @[@"ranksListArray", @"audienceRanksArray", @"ranksArray", @"ranks", @"rankList"]);

label_0x2a7ef4: ;
    r25 = hook_or_fn_0x2a89e8(arg0, v8[0]);
    r26 = [NSArray class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r26);
    if (!(r27 & 1)) goto label_0x2a7f28;
    r28 = [(id)r25 count];
    if (r28) goto label_0x2a7f48;
    if ((0 + 1) < r23) goto label_0x2a7ee4;
    r29 = [@[@"ranksListArray", @"audienceRanksArray", @"ranksArray", @"ranks", @"rankList"] countByEnumeratingWithState:&local_0x160 objects:&local_0x350 count:16];
    if (r29) goto label_0x2a7ee0;

label_0x2a7f48: ;
    goto label_0x2a7f54;

label_0x2a7f50: ;
    r30 = [0 count];
    if (!r30) goto label_0x2a87f4;
    r31 = [NSMutableDictionary new];
    r32 = [0 countByEnumeratingWithState:&local_0x120 objects:&local_0x2d0 count:16];
    if (!r32) goto label_0x2a87d0;

label_0x2a7fac: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2a7fc0;
    r33 = DY_SDK_CALL(objc_enumerationMutation, 0);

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
    r41 = [(id)r40 length];
    if (!r41) goto label_0x2a87a4;
    r42 = hook_or_fn_0x2a89e8(v8[0], @"profileHidden");
    r43 = [(id)r42 boolValue];
    if (!(r43 & 1)) goto label_0x2a8140;
    goto label_0x2a8668;

label_0x2a8140: ;
    r44 = hook_or_fn_0x2a89e8(@"", @"isHidden");
    r45 = [(id)r44 boolValue];
    if (!(r45 & 1)) goto label_0x2a8174;
    goto label_0x2a8660;

label_0x2a8174: ;
    r46 = hook_or_fn_0x2a89e8(@"", @"hideScore");
    r47 = [(id)r46 boolValue];
    if (!(r47 & 1)) goto label_0x2a81b4;
    goto label_0x2a866c;
    r48 = [@[@"exactlyScore", @"scoreStr", @"scoreDescription", @"scoreDesc", @"score"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x250 count:16];
    if (!r48) goto label_0x2a859c;

label_0x2a81d8: ;
    if ((*v8) == (*v8)) goto label_0x2a81f4;
    r49 = DY_SDK_CALL(objc_enumerationMutation, @[@"exactlyScore", @"scoreStr", @"scoreDescription", @"scoreDesc", @"score"]);

label_0x2a81f4: ;
    r50 = hook_or_fn_0x2a89e8(@"", v8[0]);
    r51 = [NSNumber class];
    r52 = DY_SDK_CALL(objc_opt_isKindOfClass, r50, r51);
    if (!(r52 & 1)) goto label_0x2a8254;
    r53 = [(id)r50 unsignedLongLongValue];
    if (!r53) goto label_0x2a84f0;
    r54 = [NSString stringWithFormat:@"%llu"];
    goto label_0x2a853c;

label_0x2a8254: ;
    r55 = hook_or_fn_0x2a18cc(r50);
    r56 = [(id)r55 length];
    if (!r56) goto label_0x2a84fc;
    r57 = [(id)r55 stringByReplacingOccurrencesOfString:@"," withString:@""];
    r58 = [(id)r57 stringByReplacingOccurrencesOfString:@"，" withString:@""];
    r59 = [(id)r58 stringByReplacingOccurrencesOfString:@"+" withString:@""];
    r60 = [(id)r59 stringByReplacingOccurrencesOfString:@"＋" withString:@""];
    r61 = [(id)r60 stringByReplacingOccurrencesOfString:@"钻" withString:@""];
    r62 = [(id)r61 stringByReplacingOccurrencesOfString:@"分" withString:@""];
    r63 = [(id)r62 stringByReplacingOccurrencesOfString:@"音浪" withString:@""];
    r64 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r65 = [(id)r63 stringByTrimmingCharactersInSet:r64];
    r66 = [(id)r65 length];
    if (!r66) goto label_0x2a8528;
    r67 = [(id)r65 hasSuffix:@"亿"];
    if ((r67 & 1)) goto label_0x2a8438;
    r68 = [(id)r65 hasSuffix:@"万"];
    if ((r68 & 1)) goto label_0x2a8438;
    r69 = [(id)r65 hasSuffix:@"w"];
    if ((r69 & 1)) goto label_0x2a8438;
    r70 = [(id)r65 hasSuffix:@"W"];
    if ((r70 & 1)) goto label_0x2a8438;
    r71 = [(id)r65 hasSuffix:@"千"];
    if ((r71 & 1)) goto label_0x2a8438;
    r72 = [(id)r65 hasSuffix:@"k"];
    if ((r72 & 1)) goto label_0x2a8438;
    r73 = [(id)r65 hasSuffix:@"K"];
    if (!r73) goto label_0x2a845c;
    r74 = [(id)r65 length];
    r75 = [(id)r65 substringToIndex:(r74 - 1)];

label_0x2a845c: ;
    r76 = [NSScanner scannerWithString:r75];
    r77 = [(id)r76 scanDouble:&local_0x1a8];
    if (!r77) goto label_0x2a8508;
    r78 = [(id)r76 isAtEnd];
    if (!r78) goto label_0x2a8508;
    if (@selector(iconOnlyMode) hi 0) goto label_0x2a8508;
    if (!1022) goto label_0x2a856c;
    r79 = [NSString stringWithFormat:@"%llu"];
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
    r81 = [(*v8) length];
    if (!r81) goto label_0x2a855c;
    r82 = [(*v8) UTF8String];
    r83 = DY_SDK_CALL(strtoull, r82, 0, 10);
    if (r83 hi 1) goto label_0x2a85a4;
    if ((0 + 1) < r48) goto label_0x2a81e0;
    goto label_0x2a8578;

label_0x2a856c: ;
    goto label_0x2a851c;

label_0x2a8578: ;
    r84 = [@[@"exactlyScore", @"scoreStr", @"scoreDescription", @"scoreDesc", @"score"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x250 count:16];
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
    r91 = [NSNumber numberWithUnsignedInteger:(0 + 1)];
    r92 = [(id)r91 stringValue];
    r93 = [NSNumber numberWithBool:r45];
    r94 = [NSDictionary dictionaryWithObjects:&local_0x210 forKeys:&local_0x1d0 count:8];
    r95 = [(id)r31 setObject:r94 forKeyedSubscript:r40];
    if ((0 + 1) < r32) goto label_0x2a7fb0;
    r96 = [0 countByEnumeratingWithState:&local_0x120 objects:&local_0x2d0 count:16];
    if (r96) goto label_0x2a7fac;
    r97 = [(id)r31 count];
    goto label_0x2a87f8;

label_0x2a87f4: ;

label_0x2a880c: ;
    r98 = [NSData class];
    r99 = DY_SDK_CALL(objc_opt_isKindOfClass, r91, r98);
    if (!(r99 & 1)) goto label_0x2a8840;
    r100 = [(id)r91 length];
    if (!r100) goto label_0x2a8840;
    r101 = [(id)r91 length];
    if (r101 hi 0x400000) goto label_0x2a8840;
    r102 = [(id)r91 copy];
    goto label_0x2a884c;
    r103 = [0 count];
    if (!r103) goto label_0x2a895c;

label_0x2a884c: ;
    r104 = [NSNumber numberWithBool:1];
    r105 = [NSDictionary dictionaryWithObjects:&local_0x1c0 forKeys:&local_0x1b0 count:2];
    r106 = [NSMutableDictionary dictionaryWithDictionary:r105];
    if (!0) goto label_0x2a88d4;
    r107 = [(id)r106 setObject:0 forKeyedSubscript:@"payload"];
    r108 = [0 count];
    if (!r108) goto label_0x2a88ec;
    r109 = [(id)r106 setObject:0 forKeyedSubscript:@"decodedScores"];
    r110 = [0 length];
    if (!r110) goto label_0x2a8904;
    r111 = [(id)r106 setObject:0 forKeyedSubscript:@"room"];
    r112 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0xb0, 0, @"room");
    if ((*stack_chk_guard) != arg1) goto label_0x2a898c;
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
    r1 = [(id)g_data_0x88e638 containsObject:arg0];
    return r1;

label_0x2a89d0: ;
    r2 = DY_SDK_CALL(dispatch_once, 0x88e640, __global_block_0x2a8ae0);
    goto label_0x2a89b4;
    return (DYVal)DYVal();
}

// [0x2a89e8..0x2a8a5c]
DYVal hook_or_fn_0x2a89e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!arg0) goto label_0x2a8a40;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x2a8a40;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2a8a40;
    r4 = [(id)arg0 valueForKey:arg1];
    goto label_0x2a8a44;
    if (r2 != 1) goto label_0x2a8a58;
    r5 = DY_SDK_CALL(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DY_SDK_CALL(objc_end_catch, r5, r2, arg1, arg3);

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
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [(id)r2 postNotificationName:@"DY778LANativeMessageNotification" object:0 userInfo:arg0[0x20]];
    return r2;

label_0x2a8ad8: ;
    return v0;
}

// [0x2a8ae0..0x2a8b1c] // GlobalBlock struct @ 0x745750 | Refs: NSSet
DYVal __global_block_invoke_0x2a8ae0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSSet setWithArray:@[@"LinkMicMethod", @"WebcastLinkMicMethod", @"WebcastLinkMicBattleFinishMethod", @"WebcastGiftMessage", @"WebcastRoomRankMessage", @"WebcastBattleStatusMessage", @"WebcastLinkMicBattleMethod", @"WebcastLinkmicBattleMessage", @"WebcastLinkMicArmiesMethod", @"WebcastLinkMicArmiesMessage", @"WebcastLinkmicTeamfightMessage", @"WebcastLinkmicTeamfightScoreMessage", /* +1 more */]];
    g_data_0x88e638 = r1;
    return g_data_0x88e638;
}

// [0x2a8b1c..0x2a8ce0] // Refs: NSString, NSURLComponents
DYVal hook_or_fn_0x2a8b1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v2;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2a8b4c;
    r3 = [(id)arg0 length];
    if (r3 ls 0x800) goto label_0x2a8b54;

label_0x2a8b4c: ;
    goto label_0x2a8c18;

label_0x2a8b54: ;
    r4 = [NSURLComponents componentsWithString:arg0];
    r5 = [(id)r4 scheme];
    r6 = [(id)r5 lowercaseString];
    r7 = [(id)r6 isEqual:@"wss"];
    if (!r7) goto label_0x2a8c08;
    r8 = [(id)r4 host];
    r9 = [(id)r8 lowercaseString];
    r10 = [@[@"webcast100-ws-web-hl.douyin.com", @"webcast100-ws-web-lf.douyin.com", @"webcast100-ws-web-lq.douyin.com"] containsObject:r9];
    if (!r10) goto label_0x2a8c04;
    r11 = [(id)r4 user];
    if (r11) goto label_0x2a8c00;
    r12 = [(id)r4 password];
    if (!r12) goto label_0x2a8c28;

label_0x2a8c00: ;

label_0x2a8c10: ;
    return 0;

label_0x2a8c28: ;
    r13 = [(id)r4 port];
    if (!r13) goto label_0x2a8c64;
    r14 = [(id)r4 port];
    r15 = [(id)r14 integerValue];
    if (r15 == 0x1bb) goto label_0x2a8c64;
    goto label_0x2a8c90;

label_0x2a8c64: ;
    r16 = [(id)r4 path];
    r17 = [@[@"/webcast/im/push/v2/", @"/webcast/im/push/v2"] containsObject:r16];
    if (!r13) goto label_0x2a8c98;
    if ((1 & 1)) goto label_0x2a8c10;
    r18 = [(id)r4 setPath:@"/webcast/im/push/v2/"];
    r19 = [(id)r4 setQuery:0];
    r20 = [(id)r4 setFragment:0];
    r21 = [(id)r4 URL];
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
    r1 = [(id)arg1 isEqual:@"audience"];
    if (!r1) goto label_0x2a8d50;
    r2 = [NSData class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, @"audience", arg3);
    if (!(r3 & 1)) goto label_0x2a8d50;
    r4 = [(id)arg0 length];
    if (!r4) goto label_0x2a8d44;
    r5 = [(id)arg0 length];
    if (r5 ls 0x200000) goto label_0x2a8e24;
    goto label_0x2a98a4;

label_0x2a8d50: ;

label_0x2a8d58: ;
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x2a8e18;
    r8 = [(id)arg0 objectForKeyedSubscript:@"status_code"];
    r9 = hook_or_fn_0x2a19ac(r8, r6, @"status_code");
    r10 = [(id)r9 isEqual:@"0"];
    if (!r10) goto label_0x2a8e18;
    r11 = [(id)arg0 objectForKeyedSubscript:@"data"];
    r12 = hook_or_fn_0x2a1934(r11, r6, @"data");
    r13 = [(id)arg1 isEqual:@"room"];
    if ((r13 & 1)) goto label_0x2a8df4;
    r14 = [(id)arg1 isEqual:@"room-detail"];
    if (!r14) goto label_0x2a91d0;

label_0x2a8df4: ;
    r15 = [(id)r12 objectForKeyedSubscript:@"status"];
    if (!r15) goto label_0x2a9158;
    goto label_0x2a91ac;

label_0x2a8e18: ;
    goto label_0x2a98a4;

label_0x2a8e24: ;
    r16 = [NSJSONSerialization JSONObjectWithData:arg0 options:0 error:0];
    if (r16) goto label_0x2a98f0;
    r17 = hook_or_fn_0x212438(@"HTSLivePBResponse", arg0, arg0, 0);
    r18 = [(id)r17 valueForKey:@"hasHeader"];
    r19 = [(id)r18 boolValue];
    if (!(r19 & 1)) goto label_0x2a94e4;
    r20 = [(id)r17 valueForKey:@"header"];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, DY_SDK_CALL(NSClassFromString, @"HTSLivePBResponse_Header"), @"header", 0);
    if (!(r21 & 1)) goto label_0x2a9578;
    r22 = [(id)r20 valueForKey:@"statusCode"];
    r23 = [(id)r22 isEqual:0x801510];
    if (!(r23 & 1)) goto label_0x2a9578;
    r24 = [(id)r17 valueForKey:@"body"];
    r25 = hook_or_fn_0x212438(@"RanklistRoomResponse", r24, @"body", 0);
    r26 = [(id)r25 valueForKey:@"hasData_p"];
    r27 = [(id)r26 boolValue];
    if (!(r27 & 1)) goto label_0x2a983c;
    r28 = [(id)r25 valueForKey:@"data_p"];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, DY_SDK_CALL(NSClassFromString, @"RanklistRoomResponse_ResponseData"), @"data_p", 0);
    if (!(r29 & 1)) goto label_0x2a98d8;
    r30 = DY_SDK_CALL(object_getClass, r28, DY_SDK_CALL(NSClassFromString, @"RanklistRoomResponse_ResponseData"), @"data_p", 0);
    r31 = DY_SDK_CALL(class_getInstanceMethod, r30, @selector(ieslive_toJsonWithInt64ToString:), @"data_p", 0);
    if (!r31) goto label_0x2a98d8;
    r32 = DY_SDK_CALL(method_getNumberOfArguments, r31, @selector(ieslive_toJsonWithInt64ToString:), @"data_p", 0);
    if (r32 != 3) goto label_0x2a98d8;
    r33 = DY_SDK_CALL(method_getReturnType, r31, (v29 - 0x80), 32, 0);
    if (@selector(handleSegmentViewLayout:) != 64) goto label_0x2a98d8;
    r34 = DY_SDK_CALL(method_getArgumentType, r31, 2, (v29 - 0x80), 32);
    r35 = DY_SDK_CALL(memchr, "BcC", 2, 4, 32);
    if (!r35) goto label_0x2a98d8;
    r36 = [(id)r28 ieslive_toJsonWithInt64ToString:1];
    r37 = [NSDictionary class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r37, 1, 32);
    if (!(r38 & 1)) goto label_0x2a990c;
    r39 = [(id)r36 objectForKeyedSubscript:@"ranks"];
    if (r39) goto label_0x2a9074;
    r40 = [(id)r28 valueForKey:@"ranksArray_Count"];
    r41 = [(id)r40 isEqual:0x801510];
    if (!r41) goto label_0x2a9078;
    r42 = [(id)r36 mutableCopy];
    r43 = [(id)r42 setObject:NSArray0__struct forKeyedSubscript:@"ranks"];

label_0x2a9074: ;

label_0x2a9078: ;
    r44 = [(id)r42 objectForKeyedSubscript:@"ranks"];
    r45 = [NSArray class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, r44, r45, @"ranks");
    if (!(r46 & 1)) goto label_0x2a990c;
    r47 = [(id)r20 valueForKey:@"now"];
    r48 = [NSDictionary dictionaryWithObjects:(v29 - 0xb8) forKeys:(v29 - 0xc0) count:1];
    r49 = [NSDictionary dictionaryWithObjects:(v29 - 0x98) forKeys:(v29 - 0xb0) count:3];
    goto label_0x2a9910;

label_0x2a9158: ;
    r50 = [(id)r20 objectForKeyedSubscript:@"room"];
    r51 = [r16[0xc18] class];
    r52 = DY_SDK_CALL(objc_opt_isKindOfClass, r50, r51, @"room");
    if (!(r52 & 1)) goto label_0x2a91ac;
    r53 = [(id)r20 objectForKeyedSubscript:@"room"];
    goto label_0x2a95b4;

label_0x2a91ac: ;
    r54 = [(id)r53 objectForKeyedSubscript:@"status"];
    if (!r54) goto label_0x2a9298;
    goto label_0x2a95b4;

label_0x2a91d0: ;
    r55 = [(id)arg1 isEqual:@"club"];
    if (!r55) goto label_0x2a9470;
    r56 = [(id)r53 objectForKeyedSubscript:@"club_info"];
    r57 = hook_or_fn_0x2a1934(r56, @"club_info");
    r58 = [(id)r57 count];
    if (!r58) goto label_0x2a9890;
    r59 = [(id)r53 objectForKeyedSubscript:@"room_id_str"];
    if (r59) goto label_0x2a924c;
    r60 = [(id)r53 objectForKeyedSubscript:@"room_id"];

label_0x2a924c: ;
    r61 = hook_or_fn_0x2a1c1c(r60);
    if (r59) goto label_0x2a9268;
    r62 = [(id)arg2 length];
    if (!r62) goto label_0x2a928c;
    r63 = [(id)r61 length];
    if (!r63) goto label_0x2a928c;
    r64 = [(id)r61 isEqual:arg2];
    if (!r64) goto label_0x2a9834;
    goto label_0x2a9724;
    r65 = [(id)r53 objectForKeyedSubscript:@"data"];
    r66 = [r61[0xc48] class];
    r67 = DY_SDK_CALL(objc_opt_isKindOfClass, r65, r66, @"data");
    if (!(r67 & 1)) goto label_0x2a95b4;
    r68 = [(id)r53 objectForKeyedSubscript:@"data"];
    r69 = [(id)r68 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r69) goto label_0x2a9580;

label_0x2a92fc: ;

label_0x2a9304: ;
    if ((*v8) == (*r69)) goto label_0x2a9314;
    r70 = DY_SDK_CALL(objc_enumerationMutation, r68);

label_0x2a9314: ;
    r71 = hook_or_fn_0x2a1934(v8[0]);
    r72 = [(id)r71 objectForKeyedSubscript:@"id_str"];
    r73 = hook_or_fn_0x2a1c1c(r72, @"id_str");
    if (!r73) goto label_0x2a9364;
    goto label_0x2a93d0;

label_0x2a9364: ;
    r74 = [(id)r71 objectForKeyedSubscript:@"id"];
    r75 = hook_or_fn_0x2a1c1c(r74, @"id");
    if (!r75) goto label_0x2a93a0;
    goto label_0x2a93c8;

label_0x2a93a0: ;
    r76 = [(id)r71 objectForKeyedSubscript:@"room_id"];
    r77 = hook_or_fn_0x2a1c1c(r76, @"room_id");
    r78 = [(id)arg2 length];
    if (!r78) goto label_0x2a93fc;
    r79 = [(id)arg2 isEqual:r77];
    if (!r79) goto label_0x2a9424;

label_0x2a93ec: ;
    if (!v9) goto label_0x2a942c;
    goto label_0x2a9438;

label_0x2a93fc: ;
    r80 = [(id)r53 objectForKeyedSubscript:@"data"];
    r81 = [(id)r80 count];
    if (((r81 == 1) & 1)) goto label_0x2a93ec;

label_0x2a9424: ;
    goto label_0x2a9438;
    if (!1) goto label_0x2a94ec;
    if ((0 + 1) < r69) goto label_0x2a9304;
    r82 = [(id)r68 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r82) goto label_0x2a92fc;
    goto label_0x2a9584;

label_0x2a9470: ;
    r83 = [(id)arg1 isEqual:@"hot"];
    if (!r83) goto label_0x2a94f4;
    r84 = [(0 + 1) objectForKeyedSubscript:@"ranks"];
    r85 = [r77[0xc48] class];
    r86 = DY_SDK_CALL(objc_opt_isKindOfClass, r84, r85, @"ranks");
    if (!(r86 & 1)) goto label_0x2a9890;
    r87 = [(0 + 1) objectForKeyedSubscript:@"updated_at"];
    r88 = hook_or_fn_0x2a1c1c(r87, r85, @"updated_at");
    if (r88) goto label_0x2a9724;
    goto label_0x2a9894;

label_0x2a94e4: ;
    goto label_0x2a98e8;

label_0x2a94ec: ;
    goto label_0x2a9588;

label_0x2a94f4: ;
    r89 = [(id)arg1 isEqual:@"rank"];
    if ((r89 & 1)) goto label_0x2a950c;
    r90 = [(id)arg1 isEqual:@"audience"];
    if (!r90) goto label_0x2a9894;

label_0x2a950c: ;
    r91 = [(0 + 1) objectForKeyedSubscript:@"ranks"];
    r92 = [r88[0xc48] class];
    r93 = DY_SDK_CALL(objc_opt_isKindOfClass, r91, r92, @"ranks");
    if (!(r93 & 1)) goto label_0x2a9894;
    r94 = [(0 + 1) objectForKeyedSubscript:@"room_id_str"];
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
    r96 = [0 count];
    if (!r96) goto label_0x2a9600;
    r97 = [0 objectForKeyedSubscript:@"status"];
    r98 = hook_or_fn_0x2a19ac(r97, @"status");
    r99 = [(id)r98 length];
    if (((r99 == 0) & 1)) goto label_0x2a96fc;

label_0x2a9600: ;
    r100 = [0 objectForKeyedSubscript:@"id_str"];
    r101 = hook_or_fn_0x2a1c1c(r100, @"id_str");
    if (!r101) goto label_0x2a963c;
    goto label_0x2a96a8;

label_0x2a963c: ;
    r102 = [0 objectForKeyedSubscript:@"id"];
    r103 = hook_or_fn_0x2a1c1c(r102, @"id");
    if (!r103) goto label_0x2a9678;
    goto label_0x2a96a0;
    r104 = [0 objectForKeyedSubscript:@"room_id"];
    r105 = hook_or_fn_0x2a1c1c(r104, @"room_id");
    r106 = [(id)arg2 length];
    if (!r106) goto label_0x2a96c4;
    r107 = [(id)r105 isEqual:arg2];
    if (!r107) goto label_0x2a96f8;

label_0x2a96c4: ;
    if (!r105) goto label_0x2a96f0;
    r108 = [0 objectForKeyedSubscript:@"id_str"];
    if ((r108 == 0)) goto label_0x2a9708;

label_0x2a96f0: ;
    goto label_0x2a9720;

label_0x2a96fc: ;
    goto label_0x2a9898;
    r109 = [0 mutableCopy];
    r110 = [(id)r109 setObject:0 forKeyedSubscript:@"id_str"];
    r111 = [0 mutableCopy];
    r112 = [(id)r111 setObject:r109 forKeyedSubscript:@"data"];
    r113 = [NSNumber numberWithBool:r11];
    r114 = [(id)r111 setObject:r113 forKeyedSubscript:@"dy778_authenticated"];
    r115 = [(id)arg1 isEqual:@"audience"];
    if (!(r115 & 1)) goto label_0x2a977c;
    goto label_0x2a9798;

label_0x2a977c: ;
    r116 = [(id)arg1 isEqual:@"rank"];

label_0x2a9798: ;
    r117 = [(id)r111 setObject:v2 forKeyedSubscript:@"dy778_source"];
    r118 = [(id)arg1 isEqual:@"audience"];
    if (!r118) goto label_0x2a97fc;
    r119 = [(id)r109 objectForKeyedSubscript:@"rank_type"];
    r120 = hook_or_fn_0x2a19ac(r119, @"rank_type", @"dy778_source");
    r121 = [(id)r111 setObject:((r120 == 0) ? @"" : r120) forKeyedSubscript:@"dy778_rank_type"];
    goto label_0x2a9898;

label_0x2a97fc: ;
    r122 = [(id)arg1 isEqual:@"rank"];
    if ((r122 & 1)) goto label_0x2a981c;
    r123 = [(id)arg1 isEqual:@"hot"];
    if (!r123) goto label_0x2a9898;

label_0x2a981c: ;
    r124 = [(id)r111 setObject:@"3" forKeyedSubscript:@"dy778_rank_type"];
    goto label_0x2a9898;
    goto label_0x2a9890;

label_0x2a983c: ;
    goto label_0x2a98e0;
    r125 = [(id)r109 objectForKeyedSubscript:@"room_id"];
    r126 = hook_or_fn_0x2a1c1c(r125, @"room_id");
    r127 = [(id)r101 length];
    if (!r127) goto label_0x2a9290;
    r128 = [(id)r126 length];
    if (!r128) goto label_0x2a9290;
    r129 = [(id)r101 isEqual:r126];
    if (r129) goto label_0x2a9290;

label_0x2a9894: ;
    if ((*stack_chk_guard) != v8) goto label_0x2a9918;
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
    r130 = DY_SDK_CALL(objc_begin_catch);
    r131 = DY_SDK_CALL(objc_end_catch, r130);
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
    r1 = [NSData class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x2a999c;
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x2a999c;
    r4 = [(id)arg0 length];
    if (r4 ls 0x400000) goto label_0x2a99bc;

label_0x2a999c: ;
    if ((*stack_chk_guard) != v8) goto label_0x2aa414;
    return 0;

label_0x2a99bc: ;
    r5 = hook_or_fn_0x2a6710(arg0);
    r6 = [(id)r5 length];
    if (!r6) goto label_0x2a9bb8;
    r7 = [NSMutableDictionary new];
    r8 = [NSMutableArray new];
    r9 = [(id)r5 bytes];
    r10 = [(id)r5 length];
    if (0 >= r10) goto label_0x2a9a38;
    if (r9[0] == 32) goto label_0x2a9a38;
    goto label_0x2a9a0c;
    r11 = [(id)r5 length];
    if ((0 + 1) >= r11) goto label_0x2a9b1c;
    if (r9[(0 + 1)] != 0x7b) goto label_0x2a9b1c;
    if ((arg1 & 1)) goto label_0x2a9c44;
    r12 = [NSJSONSerialization JSONObjectWithData:r5 options:0 error:0];
    r13 = hook_or_fn_0x2a1934(r12, r5, 0);
    r14 = [(id)r13 objectForKeyedSubscript:@"status_code"];
    if (!r14) goto label_0x2a9ad4;
    r15 = [(id)r13 objectForKeyedSubscript:@"status_code"];
    r16 = hook_or_fn_0x2a19ac(r15, @"status_code", 0);
    r17 = [(id)r16 isEqual:@"0"];
    if (!r17) goto label_0x2aa29c;
    r18 = [(id)r13 objectForKeyedSubscript:@"data"];
    r19 = [NSDictionary class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19, @"data", 0);
    if (!(r20 & 1)) goto label_0x2aa014;
    r21 = [(id)r13 objectForKeyedSubscript:@"data"];
    goto label_0x2aa01c;

label_0x2a9b1c: ;
    r22 = hook_or_fn_0x2a4d9c(r5);
    r23 = hook_or_fn_0x2a5074(r22, 7);
    r24 = hook_or_fn_0x2a4ffc(r22, 8);
    r25 = [(id)r24 length];
    if (!r25) goto label_0x2a9bc0;
    r26 = [(id)r23 length];
    if (!r26) goto label_0x2a9b84;
    r27 = [(id)r23 isEqual:@"msg"];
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
    r30 = [(id)r22 objectForKeyedSubscript:@(9007199261256542)];
    r31 = hook_or_fn_0x2a1970(r30, @(9007199261256542));
    r32 = [(id)r31 count];
    if (r32 ls 0x3e8) goto label_0x2a9c58;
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
    r36 = [(id)r35 length];
    if (!r36) goto label_0x2a9cb4;
    goto label_0x2a9cd0;

label_0x2a9cb4: ;
    r37 = hook_or_fn_0x2a5074(r22, 10);
    r38 = [(id)r31 count];
    if (r38) goto label_0x2a9cf0;
    r39 = [(id)r33 length];
    if (r39) goto label_0x2a9cf0;
    r40 = [(id)r34 length];
    if (r40) goto label_0x2a9cf0;
    r41 = [(id)r37 length];
    if (!r41) goto label_0x2aa39c;

label_0x2a9cf0: ;
    r42 = [(id)r31 countByEnumeratingWithState:&local_0x60 objects:&local_0xe0 count:16];
    if (!r42) goto label_0x2a9de0;

label_0x2a9d1c: ;
    if ((*v8) == (*v8)) goto label_0x2a9d2c;
    r43 = DY_SDK_CALL(objc_enumerationMutation, r31);
    r44 = hook_or_fn_0x2a4d9c((*v8)[0]);
    r45 = hook_or_fn_0x2a5074(r44, 1);
    r46 = hook_or_fn_0x2a4ffc(r44, 2);
    r47 = hook_or_fn_0x2aa460(r45, r46);
    r48 = [(id)r47 objectForKeyedSubscript:@"payload"];
    r49 = [(id)r48 length];
    if ((r49 + 0) >= 0x400001) goto label_0x2a9fd0;
    if (!r47) goto label_0x2a9dc0;
    r50 = [(id)r8 addObject:r47];
    if ((0 + 1) < r42) goto label_0x2a9d20;
    r51 = [(id)r31 countByEnumeratingWithState:&local_0x60 objects:&local_0xe0 count:16];
    if (r51) goto label_0x2a9d1c;
    r52 = hook_or_fn_0x2aa418(r33, 0x800, &local_0x60, &local_0xe0);
    r53 = [(id)r7 setObject:r52 forKeyedSubscript:@"cursor"];
    r54 = hook_or_fn_0x2aa418(r34, 0x2000, r52, @"cursor");
    r55 = [(id)r7 setObject:r54 forKeyedSubscript:@"internal_ext"];
    r56 = hook_or_fn_0x2a8b1c(r37, 0x2000, r54, @"internal_ext");
    if (!r56) goto label_0x2a9e64;
    r57 = [(id)r7 setObject:r56 forKeyedSubscript:@"server"];

label_0x2a9e64: ;
    r58 = hook_or_fn_0x2a50d0(r22, 8);
    r59 = [(id)r58 length];
    if (!r59) goto label_0x2a9e98;
    r60 = [(id)r7 setObject:r58 forKeyedSubscript:@"heartbeat"];

label_0x2a9e98: ;
    r61 = hook_or_fn_0x2a50d0(r22, 3);
    r62 = [(id)r61 length];
    if (!r62) goto label_0x2a9ec8;
    r63 = [(id)r7 setObject:r61 forKeyedSubscript:@"fetch_interval"];

label_0x2a9ec8: ;
    if (!1) goto label_0x2a9f78;
    r64 = hook_or_fn_0x2a50d0(r22, 9);
    r65 = [(id)r64 isEqual:@"1"];
    if (!r65) goto label_0x2a9f78;
    r66 = hook_or_fn_0x2a50d0((*v8), 2, @"1");
    r67 = [(id)r66 length];
    if (!r67) goto label_0x2a9f70;
    r68 = [(id)r7 setObject:r66 forKeyedSubscript:@"ack_log"];
    r69 = hook_or_fn_0x2a4ffc(r22, 5, r66, @"ack_log");
    if (r69) goto label_0x2a9f54;
    r70 = [NSData data];

label_0x2a9f54: ;
    r71 = [(id)r7 setObject:r70 forKeyedSubscript:@"ack_payload"];
    if (r69) goto label_0x2a9f6c;
    r72 = [(id)r7 setObject:r8 forKeyedSubscript:@"messages"];
    goto label_0x2a9c48;

label_0x2a9ff4: ;

label_0x2aa004: ;
    goto label_0x2a9c48;
    r73 = [(*v8) objectForKeyedSubscript:@"messages"];
    r74 = [NSArray class];
    r75 = DY_SDK_CALL(objc_opt_isKindOfClass, r73, r74, @"messages");
    if (!(r75 & 1)) goto label_0x2aa294;
    r76 = [(*v8) objectForKeyedSubscript:@"messages"];
    r77 = [(id)r76 count];
    if (r77 hi 0x3e8) goto label_0x2aa298;
    r78 = [(*v8) objectForKeyedSubscript:@"messages"];
    r79 = [(id)r78 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (!r79) goto label_0x2aa1d4;

label_0x2aa0b0: ;

label_0x2aa0b4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2aa0c4;
    r80 = DY_SDK_CALL(objc_enumerationMutation, r78);

label_0x2aa0c4: ;
    r81 = hook_or_fn_0x2a1934(v8[0]);
    r82 = [(id)r81 objectForKeyedSubscript:@"payload"];
    r83 = hook_or_fn_0x2aa418(r82, 0x400000, @"payload");
    r84 = [[r58[0xda0] alloc] initWithBase64EncodedString:r83 options:0];
    r85 = [(id)r81 objectForKeyedSubscript:@"method"];
    r86 = hook_or_fn_0x2aa418(r85, 160, @"method", 0);
    r87 = hook_or_fn_0x2aa460(r86, r84, @"method", 0);
    r88 = [(id)r87 objectForKeyedSubscript:@"payload"];
    r89 = [(id)r88 length];
    if ((r89 + 0) >= 0x400001) goto label_0x2aa2a8;
    if (!r87) goto label_0x2aa1a0;
    r90 = [(id)r8 addObject:r87];
    if ((0 + 1) < r79) goto label_0x2aa0b4;
    r91 = [(id)r78 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (r91) goto label_0x2aa0b0;
    r92 = [(*v8) objectForKeyedSubscript:@"cursor"];
    r93 = hook_or_fn_0x2aa418(r92, 0x800, @"cursor", (v29 - 0xe0));
    r94 = [(id)r7 setObject:r93 forKeyedSubscript:@"cursor"];
    r95 = [(*v8) objectForKeyedSubscript:@"internal_ext"];
    r96 = hook_or_fn_0x2aa418(r95, 0x2000, @"internal_ext", @"cursor");
    r97 = [(id)r7 setObject:r96 forKeyedSubscript:@"internal_ext"];
    r98 = [(*v8) objectForKeyedSubscript:@"push_server_v2"];
    r99 = hook_or_fn_0x2a8b1c(r98, 0x2000, @"push_server_v2", @"internal_ext");
    if (!r99) goto label_0x2aa2c0;
    goto label_0x2aa2ec;
    goto label_0x2a9c40;
    goto label_0x2a9ff4;

label_0x2aa2c0: ;
    r100 = [(*v8) objectForKeyedSubscript:@"push_server"];
    r101 = hook_or_fn_0x2a8b1c(r100, @"push_server");

label_0x2aa2ec: ;
    if (!r101) goto label_0x2aa30c;
    r102 = [(id)r7 setObject:r101 forKeyedSubscript:@"server"];

label_0x2aa30c: ;
    r103 = [(*v8) objectForKeyedSubscript:@"heartbeat_duration"];
    r104 = hook_or_fn_0x2a19ac(r103, @"heartbeat_duration");
    r105 = [(id)r104 length];
    if (!r105) goto label_0x2aa354;
    r106 = [(id)r7 setObject:r104 forKeyedSubscript:@"heartbeat"];

label_0x2aa354: ;
    r107 = [(*v8) objectForKeyedSubscript:@"fetch_interval"];
    r108 = hook_or_fn_0x2a19ac(r107, @"fetch_interval");
    r109 = [(id)r108 length];
    if (!r109) goto label_0x2a9f98;
    r110 = [(id)r7 setObject:r108 forKeyedSubscript:@"fetch_interval"];
    goto label_0x2a9f98;

label_0x2aa39c: ;
    if (!1) goto label_0x2aa3f0;
    r111 = hook_or_fn_0x2a50d0((*v8), 9);
    r112 = [(id)r111 isEqual:@"1"];
    if (!r112) goto label_0x2aa3cc;
    goto label_0x2a9cf0;

label_0x2aa3cc: ;
    r113 = hook_or_fn_0x2a50d0((*v8), 8);
    r114 = [(id)r113 length];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2aa44c;
    r3 = [(id)arg0 length];
    return ((r3 hi arg1) ? @"" : arg0);

label_0x2aa44c: ;
    return (DYVal)DYVal();
}

// [0x2aa460..0x2aa554] // Refs: NSDictionary
DYVal hook_or_fn_0x2aa460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x2aa524;
    r2 = [(id)arg0 length];
    if (r2 hi 0xa0) goto label_0x2aa524;
    r3 = [(id)arg0 hasPrefix:@"Webcast"];
    if ((r3 & 1)) goto label_0x2aa4b4;
    r4 = [(id)arg0 isEqual:@"LinkMicMethod"];
    if (!r4) goto label_0x2aa524;
    r5 = [(id)arg1 length];
    if (!r5) goto label_0x2aa524;
    r6 = hook_or_fn_0x2a6710(arg1, arg1, @"LinkMicMethod", arg3);
    r7 = [(id)r6 length];
    if (!r7) goto label_0x2aa544;
    r8 = hook_or_fn_0x2a4d9c(r6, arg1, @"LinkMicMethod", arg3);
    if (!r8) goto label_0x2aa548;
    r9 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    goto label_0x2aa548;

label_0x2aa524: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2aa550;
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

// [0x2aa56c..0x2aa570]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
