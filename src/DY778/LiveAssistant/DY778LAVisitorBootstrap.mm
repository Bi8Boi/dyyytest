// ============================================================================
//  DY778LAVisitorBootstrap.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAVisitorBootstrap : NSObject <NSURLSessionDataDelegate>
//  Layout    : Binary Class @ 0x8850c0 | Instance Size: 48 bytes
//  Members   : 6 ivars, 10 properties, 18 methods, 20 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: NSArray, NSCharacterSet, NSDate, NSDictionary, NSHTTPCookie, NSHTTPURLResponse, NSJSONSerialization, NSMutableArray (+14 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2b3c84..0x2b3ca4]
DYVal hook_or_fn_0x2b3c84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)arg0 UTF8String];
    return DY_SDK_CALL(strtoull, r1, 0, 10, arg3);
}

// [0x2b3ca4..0x2b3d7c] // Refs: NSDictionary
DYVal hook_or_fn_0x2b3ca4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x28, local_0x8;
    DYVal stack_chk_guard;
    r1 = hook_or_fn_0x2b3818(arg1, arg1, arg2, arg3);
    r2 = [(id)arg3 stringByAppendingString:r1];
    r3 = [NSDictionary dictionaryWithObjects:&local_0x28 forKeys:&local_0x8 count:4];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2b3d78;
    return r3;

label_0x2b3d78: ;
    return (DYVal)DYVal();
}

// [0x2b3d7c..0x2b3dbc] // Refs: NSRegularExpression
DYVal hook_or_fn_0x2b3d7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSRegularExpression regularExpressionWithPattern:@"^(≥)?([0-9]{1,3}(?:,[0-9]{3})+|[0-9]+)(?:[.]([0-9]+))?([万亿]?)([+＋]|以上)?$" options:0 error:0];
    g_data_0x88bb88 = r1;
    return g_data_0x88bb88;
}

// [0x2b3dbc..0x2b3e08]
DYVal hook_or_fn_0x2b3dbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [arg0[0x20] rangeAtIndex:arg1];
    if (r1 != 9223372036854775807) goto label_0x2b3de8;
    goto label_0x2b3e00;

label_0x2b3de8: ;
    r2 = [arg0[0x28] substringWithRange:v0];

label_0x2b3e00: ;
    return v0;
}

// [0x2b3e08..0x2b3f54] // Refs: NSString
DYVal hook_or_fn_0x2b3e08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30, v9;
    r1 = hook_or_fn_0x2a19ac(arg0, arg1, arg2, v30);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x2b3e70;
    r3 = [(id)arg0 length];
    if (r3 < 5) goto label_0x2b3e74;
    r4 = hook_or_fn_0x2b3c84(arg0, arg1, arg2, v30);
    if (!arg2) goto label_0x2b3e8c;
    if (-100) goto label_0x2b3e98;
    goto label_0x2b3e9c;

label_0x2b3e74: ;
    r5 = hook_or_fn_0x2b3818(arg0);
    goto label_0x2b3f44;

label_0x2b3e8c: ;
    if (!arg1) goto label_0x2b3e9c;
    if (v9 < 50) goto label_0x2b3e9c;

label_0x2b3e98: ;

label_0x2b3e9c: ;
    r6 = [NSString stringWithFormat:@"%02u"];
    r7 = [(id)r6 hasSuffix:@"0"];
    if (!r7) goto label_0x2b3f04;
    r8 = [(id)r6 length];
    r9 = [(id)r6 substringToIndex:(r8 - 1)];
    goto label_0x2b3ed8;

label_0x2b3f04: ;
    r10 = [(id)r9 length];
    r11 = [NSString stringWithFormat:@"%llu%@%@万"];
    return r11;

label_0x2b3e70: ;
label_0x2b3ed8: ;
label_0x2b3f44: ;
    return (DYVal)DYVal();
}

// [0x2b3f54..0x2b4188] // Refs: NSMutableArray, NSMutableSet, NSNumber
DYVal hook_or_fn_0x2b3f54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x18, local_0x40, local_0x80;
    DYVal stack_chk_guard, v2, v30, v8;
    r1 = hook_or_fn_0x2b4188(arg1, arg1, v30, arg3);
    r2 = [NSMutableArray new];
    r3 = [NSMutableSet new];
    r4 = hook_or_fn_0x2a1970(arg0, arg1, v30, arg3);
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r5) goto label_0x2b4054;

label_0x2b3fc4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2b3fd4;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x2b3fd4: ;
    r7 = hook_or_fn_0x2a1934(v8[0]);
    r8 = [(id)r7 objectForKeyedSubscript:@"uid"];
    r9 = hook_or_fn_0x2a1c1c(r8, @"uid");
    if (!r9) goto label_0x2b4034;
    r10 = [(id)r3 containsObject:r9];
    if ((r10 & 1)) goto label_0x2b4034;
    r11 = [(id)r7 mutableCopy];
    r12 = [(id)r11 setObject:r9 forKeyedSubscript:@"uid"];
    r13 = [(id)r3 addObject:r9];
    r14 = [(id)r2 addObject:r11];
    if ((0 + 1) < r5) goto label_0x2b3fc8;
    r15 = [(id)r4 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r15) goto label_0x2b3fc4;
    r16 = [(id)r2 sortUsingComparator:&local_0x18];
    r17 = [NSMutableArray new];
    r18 = [(id)r2 count];
    if (0 >= r18) goto label_0x2b4158;
    r19 = [(id)r2 objectAtIndexedSubscript:0];
    r20 = [(id)r19 mutableCopy];
    r21 = [(id)r20 objectForKeyedSubscript:@"score"];
    r22 = hook_or_fn_0x2a1ab4(r21, @"score", &local_0x80);
    r23 = [(id)r22 length];
    if (!r23) goto label_0x2b411c;
    r24 = [NSNumber numberWithUnsignedInteger:(0 + 1)];
    r25 = [(id)r24 stringValue];
    goto label_0x2b4124;

label_0x2b411c: ;

label_0x2b4124: ;
    r26 = [(id)r20 setObject:v2 forKeyedSubscript:@"displayRank"];
    if (!r23) goto label_0x2b4140;
    r27 = [(id)r17 addObject:r20];
    goto label_0x2b4098;
    if ((*stack_chk_guard) != v8) goto label_0x2b4184;
    return r17;

label_0x2b4184: ;

label_0x2b3fc8: ;
label_0x2b4034: ;
label_0x2b4054: ;
label_0x2b4098: ;
label_0x2b4140: ;
label_0x2b4158: ;
    return (DYVal)DYVal();
}

// [0x2b4188..0x2b4264] // Refs: NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x2b4188(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = [NSMutableDictionary new];
    r2 = hook_or_fn_0x2a1970(arg0, v30, arg2, arg3);
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x2b4244;

label_0x2b41c8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2b41d8;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x2a1c1c((*v8)[0]);
    if (!r5) goto label_0x2b422c;
    r6 = [(id)r1 objectForKeyedSubscript:r5];
    if (r6) goto label_0x2b422c;
    r7 = [(id)r1 count];
    r8 = [NSNumber numberWithUnsignedInteger:r7];
    r9 = [(id)r1 setObject:r8 forKeyedSubscript:r5];
    if ((0 + 1) < r3) goto label_0x2b41cc;
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x2b41c8;
    if ((*stack_chk_guard) != (*v8)) goto label_0x2b4260;
    return r1;

label_0x2b4260: ;

label_0x2b41cc: ;
label_0x2b41d8: ;
label_0x2b422c: ;
label_0x2b4244: ;
    return (DYVal)DYVal();
}

// [0x2b4264..0x2b439c]
DYVal hook_or_fn_0x2b4264(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v30;
    r1 = [(id)arg1 objectForKeyedSubscript:@"score"];
    r2 = hook_or_fn_0x2a1ab4(r1, arg1, @"score", v30);
    r3 = [(id)arg2 objectForKeyedSubscript:@"score"];
    r4 = hook_or_fn_0x2a1ab4(r3, arg1, @"score", v30);
    r5 = [(id)r2 length];
    if (!r5) goto label_0x2b42e0;
    r6 = [(id)r4 length];
    if (!r6) goto label_0x2b4374;
    r7 = [(id)r4 length];
    if (!r7) goto label_0x2b42f0;
    r8 = [(id)r2 length];
    if (!r8) goto label_0x2b437c;
    r9 = [(id)r2 length];
    if (!r9) goto label_0x2b432c;
    r10 = [(id)r4 length];
    if (!r10) goto label_0x2b432c;
    r11 = [(id)r2 UTF8String];
    r12 = DY_SDK_CALL(strtoll, r11, 0, 10, v30);
    r13 = [(id)r4 UTF8String];
    r14 = DY_SDK_CALL(strtoll, r13, 0, 10, v30);
    if (r12 != r14) goto label_0x2b4380;

label_0x2b432c: ;
    r15 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r16 = [(id)arg2 objectForKeyedSubscript:@"uid"];
    r17 = hook_or_fn_0x2b439c(r15, r16, arg0[0x20]);
    goto label_0x2b4380;

label_0x2b4374: ;
    goto label_0x2b4380;

label_0x2b437c: ;
    return 1;

label_0x2b42e0: ;
label_0x2b42f0: ;
label_0x2b4380: ;
    return (DYVal)DYVal();
}

// [0x2b439c..0x2b4460]
DYVal hook_or_fn_0x2b439c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v2;
    r1 = [(id)arg2 objectForKeyedSubscript:arg0];
    r2 = [(id)arg2 objectForKeyedSubscript:arg1];
    if (!r1) goto label_0x2b43fc;
    if (!r2) goto label_0x2b43fc;
    r3 = [(id)r1 isEqual:r2];
    if ((r3 & 1)) goto label_0x2b440c;
    goto label_0x2b443c;

label_0x2b43fc: ;
    if (!r1) goto label_0x2b4404;
    if (!r2) goto label_0x2b4424;

label_0x2b4404: ;
    if (r1) goto label_0x2b440c;
    if (r2) goto label_0x2b4430;

label_0x2b440c: ;
    r4 = hook_or_fn_0x2b3c84(arg0);
    r5 = hook_or_fn_0x2b3c84(arg1);
    if (r4 >= r5) goto label_0x2b442c;

label_0x2b4424: ;
    goto label_0x2b4444;

label_0x2b442c: ;
    if (r4 ls r5) goto label_0x2b4438;

label_0x2b4430: ;
    goto label_0x2b4444;

label_0x2b443c: ;
    r6 = [(id)v0 compare:v2];
    return r6;

label_0x2b4438: ;
label_0x2b4444: ;
    return (DYVal)DYVal();
}

// [0x2b4460..0x2b44c4]
DYVal hook_or_fn_0x2b4460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 objectForKeyedSubscript:@"id"];
    r2 = [(id)arg2 objectForKeyedSubscript:@"id"];
    r3 = hook_or_fn_0x2b439c(r1, r2, arg0[0x20], arg3);
    return r3;
}

// [0x2b44c4..0x2b4a14] // Refs: NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x2b44c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x40, local_0x80, local_0xa0, local_0xc0;
    DYVal stack_chk_guard, v2, v30, v8;
    r1 = hook_or_fn_0x2a1970(arg1, arg1, v30, arg3);
    r2 = [(id)r1 count];
    if (!r2) goto label_0x2b45b0;
    r3 = [(id)arg1 count];
    if (r3 != 2) goto label_0x2b45d8;
    r4 = [(id)arg1 objectAtIndexedSubscript:0];
    r5 = [(id)r4 objectForKeyedSubscript:@"side"];
    r6 = hook_or_fn_0x2a1c1c(r5, arg1, @"side", arg3);
    r7 = [(id)arg1 objectAtIndexedSubscript:1];
    r8 = [(id)r7 objectForKeyedSubscript:@"side"];
    r9 = hook_or_fn_0x2a1c1c(r8, arg1, @"side", arg3);
    if (!r6) goto label_0x2b46d8;
    if (!r9) goto label_0x2b46d8;
    r10 = [(id)r6 isEqual:r9];
    if (!(r10 & 1)) goto label_0x2b46c4;
    goto label_0x2b46d8;
    r11 = hook_or_fn_0x2b3f54(arg0, 0, r9, arg3);
    r12 = [(id)r11 count];
    if (r12 >= 2) goto label_0x2b45e0;
    goto label_0x2b49ec;

label_0x2b45d8: ;
    goto label_0x2b4834;
    r13 = [(id)r11 countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (!r13) goto label_0x2b4664;

label_0x2b4604: ;
    if ((*v8) == (*v8)) goto label_0x2b4614;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x2b4614: ;
    r15 = [v8[0] objectForKeyedSubscript:@"score"];
    r16 = hook_or_fn_0x2a1ab4(r15, @"score");
    r17 = [(id)r16 length];
    if (!r17) goto label_0x2b46b8;
    if ((0 + 1) < r13) goto label_0x2b4608;
    r18 = [(id)r11 countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (r18) goto label_0x2b4604;
    r19 = [(id)r11 subarrayWithRange:0];
    r20 = [(id)r11 count];
    goto label_0x2b46ec;

label_0x2b46b8: ;
    goto label_0x2b49e4;
    if (!(1 & 1)) goto label_0x2b4834;
    r21 = [(id)arg1 objectAtIndexedSubscript:0];
    r22 = [(id)r21 objectForKeyedSubscript:@"score"];
    r23 = hook_or_fn_0x2a1ab4(r22, @"score");
    r24 = [(id)arg1 objectAtIndexedSubscript:1];
    r25 = [(id)r24 objectForKeyedSubscript:@"score"];
    r26 = hook_or_fn_0x2a1ab4(r25, @"score");
    r27 = [(id)r23 length];
    if (!r27) goto label_0x2b483c;
    r28 = [(id)r26 length];
    if (!r28) goto label_0x2b483c;
    r29 = [(id)r23 UTF8String];
    r30 = DY_SDK_CALL(strtoll, r29, 0, 10);
    r31 = [(id)r26 UTF8String];
    r32 = DY_SDK_CALL(strtoll, r31, 0, 10);
    r33 = [NSNumber numberWithUnsignedLongLong:((r20 > 2) ? (r30 - r32) : (r32 - r30))];
    r34 = [(id)r33 stringValue];
    if (((r20 > 2) ? (r30 - r32) : (r32 - r30)) hi 0x3e7) goto label_0x2b4844;
    r35 = [NSNumber numberWithUnsignedLongLong:((r20 > 2) ? (r30 - r32) : (r32 - r30))];
    r36 = [(id)r35 stringValue];
    goto label_0x2b4908;

label_0x2b4834: ;
    goto label_0x2b49f0;

label_0x2b483c: ;
    goto label_0x2b49e4;

label_0x2b4844: ;
    if (0 hi 0x26dd) goto label_0x2b4898;
    goto label_0x2b48f4;

label_0x2b4898: ;

label_0x2b48f4: ;
    r37 = [NSString stringWithFormat:v2];

label_0x2b4908: ;
    r38 = [NSString stringWithFormat:@"%@ %@"];
    r39 = [NSNumber numberWithUnsignedLongLong:0];
    r40 = [(id)r39 stringValue];
    r41 = hook_or_fn_0x2b3818(r40, 0);
    r42 = [NSString stringWithFormat:@"%@相差 %@ 分"];
    r43 = [NSDictionary dictionaryWithObjects:&local_0xa0 forKeys:&local_0x80 count:4];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2b4a10;
    return r43;

label_0x2b4a10: ;

label_0x2b45b0: ;
label_0x2b45e0: ;
label_0x2b4608: ;
label_0x2b4664: ;
label_0x2b46c4: ;
label_0x2b46d8: ;
label_0x2b46ec: ;
label_0x2b49e4: ;
label_0x2b49ec: ;
label_0x2b49f0: ;
    return (DYVal)DYVal();
}

// [0x2b4a14..0x2b50d8] // Refs: NSArray, NSDictionary, NSMutableDictionary, NSMutableSet
DYVal hook_or_fn_0x2b4a14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x100, local_0x120, local_0x140, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v29, v8;
    r1 = hook_or_fn_0x2a1c1c(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2a1c1c(arg1, arg1, arg2, arg3);
    if (!r1) goto label_0x2b4f18;
    if (!r2) goto label_0x2b4f18;
    r3 = hook_or_fn_0x2a1970(arg2, arg1, arg2, arg3);
    r4 = [(id)r3 count];
    if (r4 hi 1) goto label_0x2b4a94;
    goto label_0x2b4f14;
    r5 = [(id)arg2 count];
    if (r5 hi 16) goto label_0x2b4f14;
    if (!arg3) goto label_0x2b4abc;
    r6 = [NSArray class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg3, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x2b4f14;
    r8 = [(id)arg3 count];
    if (!r8) goto label_0x2b4ad0;
    goto label_0x2b4ad4;

label_0x2b4ad0: ;

label_0x2b4ad4: ;
    r9 = [(id)v0 count];
    if (r9 != 2) goto label_0x2b4f14;
    r10 = [NSMutableDictionary new];
    r11 = [(id)arg3 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (!r11) goto label_0x2b4bdc;

label_0x2b4b08: ;

label_0x2b4b0c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2b4b1c;
    r12 = DY_SDK_CALL(objc_enumerationMutation, arg3);

label_0x2b4b1c: ;
    r13 = hook_or_fn_0x2a1934(v8[0]);
    r14 = [(id)r13 objectForKeyedSubscript:@"side"];
    r15 = hook_or_fn_0x2a1c1c(r14, @"side");
    r16 = [(id)r13 objectForKeyedSubscript:@"score"];
    r17 = hook_or_fn_0x2a1ab4(r16, @"score");
    if (!r15) goto label_0x2b4f40;
    r18 = [(id)r17 length];
    if (!r18) goto label_0x2b4f40;
    r19 = [(id)r10 objectForKeyedSubscript:r15];
    if (r19) goto label_0x2b5098;
    r20 = [(id)r10 setObject:r17 forKeyedSubscript:r15];
    if ((0 + 1) < r11) goto label_0x2b4b0c;
    r21 = [(id)arg3 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (r21) goto label_0x2b4b08;
    r22 = [NSMutableSet new];
    r23 = [NSMutableSet new];
    r24 = [(id)arg2 countByEnumeratingWithState:&local_0x60 objects:&local_0x140 count:16];
    if (!r24) goto label_0x2b4f0c;

label_0x2b4c24: ;

label_0x2b4c28: ;
    if ((*v8) == (*v8)) goto label_0x2b4c38;
    r25 = DY_SDK_CALL(objc_enumerationMutation, arg2);

label_0x2b4c38: ;
    r26 = hook_or_fn_0x2a1934(v8[0]);
    r27 = [(id)r26 objectForKeyedSubscript:@"uid"];
    r28 = hook_or_fn_0x2a1c1c(r27, @"uid");
    r29 = [(id)r26 objectForKeyedSubscript:@"side"];
    r30 = hook_or_fn_0x2a1c1c(r29, @"side");
    if (!r28) goto label_0x2b4cd8;
    r31 = [(id)r22 containsObject:r28];
    if ((r31 & 1)) goto label_0x2b4cd8;
    r32 = [(id)r26 objectForKeyedSubscript:@"final"];
    r33 = [(id)r32 boolValue];
    if (!(r33 & 1)) goto label_0x2b4d00;

label_0x2b4cd8: ;
    if (!0) goto label_0x2b4f50;
    if ((0 + 1) < r24) goto label_0x2b4c28;
    goto label_0x2b4ef8;

label_0x2b4d00: ;
    r34 = [(id)r22 addObject:r28];
    if (!r8) goto label_0x2b4dcc;
    if (!r30) goto label_0x2b4e10;
    r35 = [(id)r10 objectForKeyedSubscript:r30];
    if (!r35) goto label_0x2b4ce0;
    r36 = [(id)r26 objectForKeyedSubscript:@"teamScore"];
    r37 = hook_or_fn_0x2a18cc(r36, @"teamScore");
    r38 = [(id)r37 length];
    if (!r38) goto label_0x2b4eac;
    r39 = [(id)r10 objectForKeyedSubscript:r30];
    r40 = [(id)r26 objectForKeyedSubscript:@"teamScore"];
    r41 = hook_or_fn_0x2a1ab4(r40, @"teamScore");
    r42 = [(id)r39 isEqual:r41];
    if (!(r42 & 1)) goto label_0x2b4cd8;
    goto label_0x2b4ebc;

label_0x2b4dcc: ;
    r43 = [(id)r26 objectForKeyedSubscript:@"side"];
    r44 = hook_or_fn_0x2a18cc(r43, @"side");
    r45 = [(id)r44 length];
    if (!r45) goto label_0x2b4e18;
    goto label_0x2b4edc;

label_0x2b4e10: ;
    goto label_0x2b4ce0;

label_0x2b4e18: ;
    r46 = [(id)r26 objectForKeyedSubscript:@"teamScore"];
    r47 = hook_or_fn_0x2a18cc(r46, @"teamScore");
    r48 = [(id)r47 length];
    if (r48) goto label_0x2b4cd8;
    r49 = [(id)r26 objectForKeyedSubscript:@"score"];
    r50 = hook_or_fn_0x2a1ab4(r49, @"score");
    r51 = [(id)r50 length];
    if (!r51) goto label_0x2b4eec;
    r52 = [(id)r10 setObject:r50 forKeyedSubscript:r28];
    goto label_0x2b4eb4;
    r53 = [(id)r23 addObject:r28];
    r54 = [(id)r2 isEqual:r28];
    if (!r54) goto label_0x2b4ee4;
    goto label_0x2b4ce0;

label_0x2b4ee4: ;
    goto label_0x2b4ce0;

label_0x2b4eec: ;
    goto label_0x2b4edc;

label_0x2b4ef8: ;
    r55 = [(id)arg2 countByEnumeratingWithState:&local_0x60 objects:&local_0x140 count:16];
    if (r55) goto label_0x2b4c24;

label_0x2b4f0c: ;
    goto label_0x2b4f54;

label_0x2b4f14: ;
    if ((*stack_chk_guard) != v8) goto label_0x2b50d4;
    return 0;

label_0x2b4f40: ;
    goto label_0x2b50b4;

label_0x2b4f50: ;
    if ((1 & 1)) goto label_0x2b50b8;
    if (!r28) goto label_0x2b50b8;
    r56 = [(id)r23 count];
    if (r56 != 2) goto label_0x2b50a4;
    r57 = [(id)r23 removeObject:r28];
    r58 = [(id)r23 anyObject];
    r59 = hook_or_fn_0x2b44c4(arg2, arg3, r28);
    r60 = [(id)r59 objectForKeyedSubscript:@"value"];
    r61 = [(id)r60 length];
    if (!r61) goto label_0x2b50ac;
    r62 = [NSArray arrayWithObjects:&local_0xe0 count:4];
    r63 = [(id)r10 objectForKeyedSubscript:r28];
    r64 = [(id)r10 objectForKeyedSubscript:r58];
    r65 = [NSDictionary dictionaryWithObjects:&local_0x120 forKeys:&local_0x100 count:4];
    goto label_0x2b50b0;

label_0x2b5098: ;
    goto label_0x2b50b4;

label_0x2b50a4: ;
    goto label_0x2b50bc;

label_0x2b50ac: ;

label_0x2b50b8: ;
    goto label_0x2b4f18;

label_0x2b50d4: ;

label_0x2b4a94: ;
label_0x2b4abc: ;
label_0x2b4bdc: ;
label_0x2b4ce0: ;
label_0x2b4eac: ;
label_0x2b4eb4: ;
label_0x2b4ebc: ;
label_0x2b4edc: ;
label_0x2b4f18: ;
label_0x2b4f54: ;
label_0x2b50b0: ;
label_0x2b50b4: ;
label_0x2b50bc: ;
    return (DYVal)DYVal();
}

// [0x2b5aac..0x2b5c00] // Refs: NSArray, NSDictionary, NSURL
DYVal hook_or_fn_0x2b5aac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x18, local_0x8;
    DYVal stack_chk_guard;
    r1 = [NSURL URLWithString:@"https://live.douyin.com/"];
    r2 = hook_or_fn_0x29b45c(arg0, r1, @"https://live.douyin.com/", arg3);
    r3 = [(id)r2 objectForKeyedSubscript:@"ttwid"];
    if (!r3) goto label_0x2b5be0;
    r4 = hook_or_fn_0x2b5c00(r1, r1, @"ttwid", arg3);
    r5 = [(id)r4 objectForKeyedSubscript:@"paused"];
    r6 = [(id)r5 boolValue];
    if ((r6 & 1)) goto label_0x2b5be0;
    r7 = hook_or_fn_0x29bb80(r3, r1, @"paused", arg3);
    r8 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r9 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r10 = hook_or_fn_0x2b5cfc(r9, r1, &local_0x18, &local_0x8);
    if (!r10) goto label_0x2b5be0;
    r11 = hook_or_fn_0x2b5e10(0, r1, &local_0x18, &local_0x8);
    goto label_0x2b5be4;

label_0x2b5be0: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2b5bfc;
    return 0;

label_0x2b5bfc: ;

label_0x2b5be4: ;
    return (DYVal)DYVal();
}

// [0x2b5c00..0x2b5cfc] // Refs: NSDictionary, NSPropertyListSerialization
DYVal hook_or_fn_0x2b5c00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    r1 = [@"guest" length];
    if (!r1) goto label_0x2b5cd8;
    r2 = hook_or_fn_0x2b5e84(r1, arg1, arg2, arg3);
    r3 = [(id)r2 mutableCopy];
    r4 = [(id)r3 setObject:kCFBooleanTrue forKeyedSubscript:(*kSecReturnData)];
    r5 = DY_SDK_CALL(SecItemCopyMatching, r3, &local_0x8, kCFBooleanTrue, (*kSecReturnData));
    if (r5) goto label_0x2b5c88;
    r6 = [0 length];
    if (r6 hi 0x10000) goto label_0x2b5c88;
    r7 = [NSPropertyListSerialization propertyListWithData:0 options:0 format:0 error:0];
    goto label_0x2b5c8c;

label_0x2b5c88: ;

label_0x2b5c8c: ;
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r8);
    if (!(r9 & 1)) goto label_0x2b5ce0;
    r10 = [0 objectForKeyedSubscript:@"owner"];
    r11 = [(id)r10 isEqual:@"guest"];
    goto label_0x2b5ce4;

label_0x2b5cd8: ;
    goto label_0x2b5cf0;

label_0x2b5ce0: ;

label_0x2b5cf0: ;
    return 0;

label_0x2b5ce4: ;
    return (DYVal)DYVal();
}

// [0x2b5cfc..0x2b5e10] // Refs: NSDictionary, NSPropertyListSerialization
DYVal hook_or_fn_0x2b5cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    r1 = [NSPropertyListSerialization dataWithPropertyList:arg0 format:200 options:0 error:0];
    r2 = [@"guest" length];
    if (!r2) goto label_0x2b5d54;
    r3 = [(id)r1 length];
    if (!r3) goto label_0x2b5d54;
    r4 = [(id)r1 length];
    if (r4 ls 0x10000) goto label_0x2b5d70;

label_0x2b5d54: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2b5e0c;
    return 0;

label_0x2b5d70: ;
    r5 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r6 = hook_or_fn_0x2b5e84(r5, &local_0x18, &local_0x8);
    r7 = DY_SDK_CALL(SecItemUpdate, r6, r5, &local_0x18, &local_0x8);
    if (r7 != -25300) goto label_0x2b5dfc;
    r8 = hook_or_fn_0x2b5e84(r7, r5, &local_0x18, &local_0x8);
    r9 = [(id)r8 mutableCopy];
    r10 = [(id)r9 addEntriesFromDictionary:r5];
    r11 = DY_SDK_CALL(SecItemAdd, r9, 0, r5, &local_0x8);

label_0x2b5dfc: ;
    goto label_0x2b5d58;

label_0x2b5e0c: ;

label_0x2b5d58: ;
    return (DYVal)DYVal();
}

// [0x2b5e10..0x2b5e84] // Keys: DYInsSparkPreferencesChangedNotification | Refs: NSNotificationCenter
DYVal hook_or_fn_0x2b5e10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x2b5e54;
    g_data_0x88e660 = (g_data_0x88e660 + 1);
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"DY778LAWillInvalidateCredentialsNotification" object:0];

label_0x2b5e54: ;
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 postNotificationName:@"DYInsSparkPreferencesChangedNotification" object:0 userInfo:@{@"key": @"liveAnalysis.credentials"}];
    return r3;
}

// [0x2b5e84..0x2b5f24] // Refs: NSDictionary
DYVal hook_or_fn_0x2b5e84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2b5f20;
    return r1;

label_0x2b5f20: ;
    return (DYVal)DYVal();
}

// [0x2b5f24..0x2b5f28]
DYVal hook_or_fn_0x2b5f24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x190cc4(@"liveAnalysis.enabled", arg1, arg2, arg3);
}

// [0x2b5f28..0x2b5f2c]
DYVal hook_or_fn_0x2b5f28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x190cc4(@"liveAnalysis.enabled", arg1, arg2, arg3);
}

// [0x2b5f2c..0x2b5fe4]
DYVal hook_or_fn_0x2b5f2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg2) goto label_0x2b5f50;
    *arg2 = 0;

label_0x2b5f50: ;
    r1 = hook_or_fn_0x2b5f28();
    if (!r1) goto label_0x2b5fd4;
    r2 = [(id)arg0 HTTPCookieStorage];
    if (!r2) goto label_0x2b5fd4;
    r3 = hook_or_fn_0x2b5c00(r2);
    r4 = hook_or_fn_0x2b5fe4(r3, arg1);
    r5 = [(id)r4 objectForKeyedSubscript:@"ttwid"];
    if (!r5) goto label_0x2b5fd0;
    r6 = [(id)arg0 HTTPCookieStorage];
    r7 = [(id)r6 setCookie:r5];
    r8 = [(id)arg0 setHTTPShouldSetCookies:1];
    return arg0;

label_0x2b5fd0: ;
label_0x2b5fd4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAVisitorBootstrap

@implementation DY778LAVisitorBootstrap

// [0x2b50d8..0x2b5284]
- (void)start:(BOOL)start {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r13, r14, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, tmp12;
    r1 = [self setRegistration:start];
    r2 = [self setResponseAccepted:0];
    r3 = [self setBodyBytes:0];
    r4 = [NSURLSessionConfiguration ephemeralSessionConfiguration];
    r5 = [(id)r4 setURLCache:0];
    r6 = [(id)r4 setURLCredentialStorage:0];
    r7 = [(id)r4 setTimeoutIntervalForRequest:0];
    r8 = [(id)r4 setTimeoutIntervalForResource:0];
    r9 = [NSOperationQueue mainQueue];
    r10 = [NSURLSession sessionWithConfiguration:r4 delegate:self delegateQueue:r9];
    r11 = [self setSession:r10];
    tmp12 = ((start != 0) ? @"https://ttwid.bytedance.com/ttwid/union/register/" : @"https://live.douyin.com/");
    r13 = [NSURL URLWithString:tmp12];
    r14 = [NSMutableURLRequest requestWithURL:r13];
    r15 = [(id)r14 setValue:@"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36" forHTTPHeaderField:@"User-Agent"];
    if (!start) goto label_0x2b5230;
    r16 = [(id)r14 setHTTPMethod:@"POST"];
    r17 = [(id)r14 setValue:@"application/json" forHTTPHeaderField:@"Content-Type"];
    r18 = [NSJSONSerialization dataWithJSONObject:@{@"aid": 0x801bd0, @"cbUrlProtocol": @"https", @"migrate_info": @{@"source": @"node", @"ticket": @""}, @"needFid": 0x0001ef, @"region": @"cn", @"service": @"www.ixigua.com", @"union": 0x0001f0} options:0 error:0];
    r19 = [(id)r14 setHTTPBody:r18];
    goto label_0x2b5244;

label_0x2b5230: ;
    r20 = [(id)r14 setValue:@"bytes=0-0" forHTTPHeaderField:@"Range"];

label_0x2b5244: ;
    r21 = [self session];
    r22 = [(id)r21 dataTaskWithRequest:r14];
    r23 = [(id)r22 resume];
    return;
}

// [0x2b5284..0x2b5294]
- (void)URLSession:(id)URLSession task:(id)task willPerformHTTPRedirection:(id)willPerformHTTPRedirection newRequest:(id)newRequest completionHandler:(id /* block */)completionHandler {
    (completionHandler[0x10])(completionHandler, 0, completionHandler[0x10], task);
    return;
}

// [0x2b5294..0x2b53e0]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveResponse:(id)didReceiveResponse completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal cond, v2;
    r1 = [NSHTTPURLResponse class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, didReceiveResponse, r1, URLSession, dataTask);
    r3 = [self registration];
    if (!(r3 & 1)) goto label_0x2b52f0;
    goto label_0x2b5314;
    r4 = [NSURL URLWithString:@"https://live.douyin.com/"];
    r5 = [(id)r4 host];

label_0x2b5314: ;
    r6 = [self session];
    if (URLSession != r6) goto label_0x2b5378;
    if (!((cond != 0) ? didReceiveResponse : 0)) goto label_0x2b53a0;
    r7 = [didReceiveResponse statusCode];
    if (r7 != 0xc8) goto label_0x2b5380;

label_0x2b5348: ;
    r8 = [didReceiveResponse URL];
    r9 = [(id)r8 host];
    r10 = [(id)r9 isEqual:r5];
    goto label_0x2b53a0;

label_0x2b5378: ;
    goto label_0x2b53a0;

label_0x2b5380: ;
    r11 = [self registration];
    if ((r11 & 1)) goto label_0x2b5398;
    r12 = [didReceiveResponse statusCode];
    if (r12 == 0xce) goto label_0x2b5348;

label_0x2b5398: ;

label_0x2b53a0: ;
    r13 = [self setResponseAccepted:v2];
    if (!0) goto label_0x2b53b4;
    r14 = [self responseAccepted];
    (completionHandler[0x10])(completionHandler, r14);
    return;
    return;

label_0x2b52f0: ;
label_0x2b53b4: ;
    return;
}

// [0x2b53e0..0x2b5460]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveData:(id)didReceiveData {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self session];
    if (URLSession != r1) goto label_0x2b5450;
    r2 = didReceiveData.length;
    r3 = [self bodyBytes];
    r4 = [self setBodyBytes:(r3 + r2)];
    r5 = [self bodyBytes];
    if (r5 ls 0x10000) goto label_0x2b5450;
    r6 = [dataTask cancel];
    return;

label_0x2b5450: ;
    return;
}

// [0x2b5460..0x2b5a30]
- (void)URLSession:(id)URLSession task:(id)task didCompleteWithError:(id)didCompleteWithError {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x40, local_0x80, local_0xc8;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    if (g_data_0x88e668 != self) goto label_0x2b595c;
    r1 = [self session];
    if (URLSession != r1) goto label_0x2b595c;
    r2 = [task response];
    r3 = [NSHTTPURLResponse class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, URLSession, task);
    if (!(r4 & 1)) goto label_0x2b54f0;
    r5 = [task response];
    goto label_0x2b54f4;

label_0x2b54f0: ;
    r6 = [self revision];
    if (r6 != g_data_0x88e660) goto label_0x2b5854;
    r7 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled");
    if (!r7) goto label_0x2b5854;
    r8 = [self responseAccepted];
    if (!r8) goto label_0x2b59dc;
    if (!0) goto label_0x2b585c;
    r9 = [self registration];
    if (!r9) goto label_0x2b5978;
    r10 = [0 URL];
    r11 = [(id)r10 host];
    r12 = [(id)r11 lowercaseString];
    r13 = [(id)r12 isEqual:@"ttwid.bytedance.com"];
    if (!r13) goto label_0x2b59f8;
    r14 = [0 URL];
    r15 = [(id)r14 path];
    r16 = [NSCharacterSet characterSetWithCharactersInString:@"/"];
    r17 = [(id)r15 stringByTrimmingCharactersInSet:r16];
    r18 = [(id)r17 isEqual:@"ttwid/union/register"];
    if (!r18) goto label_0x2b59e4;
    r19 = [0 statusCode];
    if (r19 != 0xc8) goto label_0x2b5a04;
    r20 = [0 allHeaderFields];
    r21 = [0 URL];
    r22 = [NSHTTPCookie cookiesWithResponseHeaderFields:r20 forURL:r21];
    r23 = [(id)r22 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xf0) count:16];
    if (!r23) goto label_0x2b5a14;

label_0x2b56bc: ;

label_0x2b56c0: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x2b56d0;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r22);

label_0x2b56d0: ;
    r25 = [v8[0] name];
    r26 = [(id)r25 isEqual:@"ttwid"];
    if (!r26) goto label_0x2b5824;
    r27 = [v8[0] domain];
    r28 = [(id)r27 lowercaseString];
    r29 = [(id)r28 isEqual:@".bytedance.com"];
    if (!r29) goto label_0x2b5828;
    r30 = hook_or_fn_0x29bb80(v8[0], @".bytedance.com");
    r31 = [(id)r30 mutableCopy];
    r32 = [(id)r31 setObject:@".douyin.com" forKeyedSubscript:(*NSHTTPCookieDomain)];
    r33 = [(id)r31 setObject:@"/" forKeyedSubscript:(*NSHTTPCookiePath)];
    r34 = [(id)r31 setObject:@"TRUE" forKeyedSubscript:(*NSHTTPCookieSecure)];
    r35 = [v8[0] expiresDate];
    if (r35) goto label_0x2b57c8;
    r36 = [NSDate dateWithTimeIntervalSinceNow:@"TRUE"];
    r37 = [(id)r31 setObject:r36 forKeyedSubscript:(*NSHTTPCookieExpires)];

label_0x2b57c8: ;
    r38 = [NSHTTPCookie cookieWithProperties:r31];
    if (!r38) goto label_0x2b5824;
    r39 = [NSArray arrayWithObjects:(v29 - 0xf8) count:1];
    r40 = hook_or_fn_0x2b5aac(r39, (v29 - 0xf8), 1);
    if ((r40 & 1)) goto label_0x2b584c;
    goto label_0x2b5828;

label_0x2b5828: ;
    if ((0 + 1) < r23) goto label_0x2b56c0;
    r41 = [(id)r22 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xf0) count:16];
    if (r41) goto label_0x2b56bc;

label_0x2b584c: ;
    goto label_0x2b5a18;

label_0x2b5854: ;

label_0x2b585c: ;
    r42 = [URLSession finishTasksAndInvalidate];
    r43 = [self setSession:0];
    if ((1 & 1)) goto label_0x2b5888;
    r44 = [self registration];
    if (!r44) goto label_0x2b5888;
    r45 = [self start:0];
    goto label_0x2b5958;

label_0x2b5888: ;
    if (!0) goto label_0x2b5898;
    g_data_0x88e670 = 0;
    goto label_0x2b58c0;

label_0x2b5898: ;
    r46 = [NSProcessInfo processInfo];
    r47 = [(id)r46 systemUptime];
    g_data_0x88e670 = (d0 + 30);

label_0x2b58c0: ;
    r48 = [self waiters];
    r49 = [(id)r48 copy];
    r50 = [self waiters];
    r51 = [(id)r50 removeAllObjects];
    g_data_0x88e668 = 0;
    r52 = [(id)r49 countByEnumeratingWithState:&local_0x40 objects:&local_0xc8 count:16];
    if (!r52) goto label_0x2b5950;

label_0x2b591c: ;
    if ((*v8) == (*v8)) goto label_0x2b592c;
    r53 = DY_SDK_CALL(objc_enumerationMutation, r49);
    ((*v8)[0][0x10])((*v8)[0]);
    return;
    if ((0 + 1) < r52) goto label_0x2b5920;
    r54 = [(id)r49 countByEnumeratingWithState:&local_0x40 objects:&local_0xc8 count:16];
    if (r54) goto label_0x2b591c;
    if ((*stack_chk_guard) != (*v8)[0][0x10]) goto label_0x2b5a2c;
    return;

label_0x2b5978: ;
    r55 = [URLSession configuration];
    r56 = [(id)r55 HTTPCookieStorage];
    r57 = [NSURL URLWithString:@"https://live.douyin.com/"];
    r58 = [(id)r56 cookiesForURL:r57];
    r59 = hook_or_fn_0x2b5aac(r58, r57);

label_0x2b59d8: ;

label_0x2b59dc: ;
    goto label_0x2b585c;
    goto label_0x2b585c;

label_0x2b5a14: ;

label_0x2b5a18: ;
    goto label_0x2b59d8;

label_0x2b5a2c: ;

label_0x2b54f4: ;
label_0x2b5824: ;
label_0x2b5920: ;
label_0x2b592c: ;
label_0x2b5950: ;
label_0x2b5958: ;
label_0x2b595c: ;
label_0x2b59e4: ;
label_0x2b59f8: ;
label_0x2b5a04: ;
    return;
}

// [0x2b5a30..0x2b5a34]
- (id)session {
    return self->_session;
}

// [0x2b5a34..0x2b5a50]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x2b5a50..0x2b5a54]
- (id)waiters {
    return self->_waiters;
}

// [0x2b5a54..0x2b5a70]
- (void)setWaiters:(id)waiters {
    self->_waiters = waiters;
    return;
}

// [0x2b5a70..0x2b5a74]
- (NSUInteger)revision {
    return self->_revision;
}

// [0x2b5a74..0x2b5a78]
- (void)setRevision:(NSUInteger)revision {
    self->_revision = revision;
    return;
}

// [0x2b5a78..0x2b5a7c]
- (BOOL)responseAccepted {
    return self->_responseAccepted;
}

// [0x2b5a7c..0x2b5a80]
- (void)setResponseAccepted:(BOOL)responseAccepted {
    self->_responseAccepted = responseAccepted;
    return;
}

// [0x2b5a80..0x2b5a84]
- (BOOL)registration {
    return self->_registration;
}

// [0x2b5a84..0x2b5a88]
- (void)setRegistration:(BOOL)registration {
    self->_registration = registration;
    return;
}

// [0x2b5a88..0x2b5a8c]
- (NSUInteger)bodyBytes {
    return self->_bodyBytes;
}

// [0x2b5a8c..0x2b5a90]
- (void)setBodyBytes:(NSUInteger)bodyBytes {
    self->_bodyBytes = bodyBytes;
    return;
}

// [0x2b5a90..0x2b5aac]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
