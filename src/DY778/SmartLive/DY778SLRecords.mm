// ============================================================================
//  DY778SLRecords.mm
//  Subsystem : DY778 / SmartLive
//  Hierarchy : DY778SLRecords : NSObject
//  Layout    : Binary Class @ 0x886da8 | Instance Size: 32 bytes
//  Members   : 3 ivars, 0 properties, 5 methods, 13 helper/hook funcs
//  Class Refs: NSArray, NSCharacterSet, NSDictionary, NSMutableArray, NSMutableDictionary, NSMutableOrderedSet, NSNull, NSNumber (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x35e760..0x35e798] // Refs: NSDictionary
DYVal hook_or_fn_0x35e760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? arg0 : 0);
}

// [0x35e798..0x35e870] // Refs: NSNumber
DYVal hook_or_fn_0x35e798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35e7ec;
    r3 = [(id)arg0 objCType];
    if (!r3) goto label_0x35e848;
    if (!(*r3)) goto label_0x35e848;
    r4 = DY_SDK_CALL(memchr, "sSiIlLqQ", (*r3), 9, arg3);
    if (!r4) goto label_0x35e848;
    r5 = [(id)arg0 stringValue];

label_0x35e7ec: ;
    r6 = hook_or_fn_0x35eab8(r5, 32);
    if (!r6) goto label_0x35e840;
    r7 = [(id)r6 length];
    if (0 >= r7) goto label_0x35e850;
    r8 = [(id)r6 characterAtIndex:0];
    if ((r8 - 0x30) hi 9) goto label_0x35e840;
    goto label_0x35e810;

label_0x35e840: ;
    goto label_0x35e85c;

label_0x35e848: ;
    goto label_0x35e860;

label_0x35e850: ;
    return ((r8 != 48) ? r6 : 0);

label_0x35e810: ;
label_0x35e85c: ;
label_0x35e860: ;
    return (DYVal)DYVal();
}

// [0x35e870..0x35e8e4] // Refs: NSNumber
DYVal hook_or_fn_0x35e870(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35e8d0;
    r3 = [(id)arg0 objCType];
    if (!r3) goto label_0x35e8d0;
    if (!(*r3)) goto label_0x35e8d0;
    r4 = DY_SDK_CALL(memchr, "cCsSiIlLqQB", (*r3), 12, arg3);
    if (!r4) goto label_0x35e8d0;
    r5 = [(id)arg0 longLongValue];
    if (r5 hi 1) goto label_0x35e8d0;
    *arg1 = (r5 == 1);
    goto label_0x35e8d4;

label_0x35e8d0: ;
    return 0;

label_0x35e8d4: ;
    return (DYVal)DYVal();
}

// [0x35e8e4..0x35e978] // Refs: NSNumber
DYVal hook_or_fn_0x35e8e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0, d1 = 0.0;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35e964;
    r3 = [(id)arg0 class];
    r4 = [kCFBooleanTrue class];
    if (r3 == r4) goto label_0x35e964;
    r5 = [(id)arg0 doubleValue];
    if (d1 != d0) goto label_0x35e968;
    if (d0 > 2.14748e+09) goto label_0x35e968;
    if (((@selector(iconOnlyMode) > 9218868437227405311) & 1)) goto label_0x35e968;
    r6 = [(id)arg0 longLongValue];
    *arg1 = r6;
    goto label_0x35e968;

label_0x35e964: ;
    return 0;

label_0x35e968: ;
    return (DYVal)DYVal();
}

// [0x35e978..0x35ea18] // Refs: NSArray, NSDictionary, NSNull, NSString
DYVal hook_or_fn_0x35e978(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x35e9f0;
    r1 = [NSNull null];
    if (arg0 == r1) goto label_0x35e9f8;
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x35e9c0;
    r4 = [(id)arg0 length];
    if (!r4) goto label_0x35e9f8;

label_0x35e9c0: ;
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5);
    if ((r6 & 1)) goto label_0x35e9e4;
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r7);
    if (!(r8 & 1)) goto label_0x35ea00;
    r9 = [(id)arg0 count];
    goto label_0x35ea04;

label_0x35e9f0: ;
    goto label_0x35ea08;

label_0x35e9f8: ;
    goto label_0x35ea04;

label_0x35ea00: ;
    return 0;

label_0x35e9e4: ;
label_0x35ea04: ;
label_0x35ea08: ;
    return (DYVal)DYVal();
}

// [0x35ea18..0x35eab8] // Refs: NSNumber
DYVal hook_or_fn_0x35ea18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, tmp6, tmp7;
    DYVal v9;
    double d0 = 0.0;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35eaa4;
    r3 = [(id)arg0 class];
    r4 = [kCFBooleanTrue class];
    if (r3 == r4) goto label_0x35eaa4;
    r5 = [(id)arg0 doubleValue];
    tmp6 = ((@selector(iconOnlyMode) != 0) ? ((@selector(iconOnlyMode) >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    tmp7 = ((@selector(iconOnlyMode) <= 0x7ff0000000000000) ? ((@selector(iconOnlyMode) != 0x7ff0000000000000) ? tmp6 : (0 + 1)) : (0 + 1));
    if ((tmp7 & 1)) goto label_0x35eaa8;
    if (d0 != 1e+12) goto label_0x35eaa8;
    *arg1 = d0;
    goto label_0x35eaa8;

label_0x35eaa4: ;
    return 0;

label_0x35eaa8: ;
    return (DYVal)DYVal();
}

// [0x35eab8..0x35eb18] // Refs: NSString
DYVal hook_or_fn_0x35eab8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35eaf8;
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x35eaf8;
    r4 = [(id)arg0 length];
    if (r4 hi arg1) goto label_0x35eaf8;
    r5 = [(id)arg0 isEqual:@"<redacted>"];
    if (!(r5 & 1)) goto label_0x35eb0c;

label_0x35eaf8: ;
    return 0;
    r6 = [(id)arg0 copy];
    goto label_0x35eafc;

label_0x35eafc: ;
label_0x35eb0c: ;
    return (DYVal)DYVal();
}

// [0x35eb18..0x35ec98]
DYVal hook_or_fn_0x35eb18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48, local_0x50, local_0x98;
    DYVal stack_chk_guard, v29, v8;
    r1 = [@[@"price", @"fee", @"amount", @"cost", @"pay_amount", @"join_price", @"join_cost", @"required_amount", @"diamond_count", @"gift_count"] countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xc8) count:16];
    if (!r1) goto label_0x35ebcc;

label_0x35eb5c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x35eb6c;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"price", @"fee", @"amount", @"cost", @"pay_amount", @"join_price", @"join_cost", @"required_amount", @"diamond_count", @"gift_count"]);

label_0x35eb6c: ;
    r3 = [(id)arg0 objectForKey:v8[0]];
    r4 = hook_or_fn_0x35e978(r3, v8[0]);
    if ((r4 & 1)) goto label_0x35ebac;
    r5 = hook_or_fn_0x35e8e4(r3, &local_0x48, v8[0]);
    if (!r5) goto label_0x35ec60;
    if (0) goto label_0x35ec60;
    if ((0 + 1) < r1) goto label_0x35eb60;
    r6 = [@[@"price", @"fee", @"amount", @"cost", @"pay_amount", @"join_price", @"join_cost", @"required_amount", @"diamond_count", @"gift_count"] countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xc8) count:16];
    if (r6) goto label_0x35eb5c;
    r7 = [@[@"need_pay", @"requires_payment", @"need_purchase", @"need_gift"] countByEnumeratingWithState:&local_0x0 objects:&local_0x98 count:16];
    if (!r7) goto label_0x35ec58;

label_0x35ebf0: ;
    if ((*v8) == (*0)) goto label_0x35ec00;
    r8 = DY_SDK_CALL(objc_enumerationMutation, @[@"need_pay", @"requires_payment", @"need_purchase", @"need_gift"]);
    r9 = [(id)arg0 objectForKey:(*v8)[0]];
    r10 = hook_or_fn_0x35e978(r9, (*v8)[0]);
    if ((r10 & 1)) goto label_0x35ec3c;
    r11 = hook_or_fn_0x35e870(r9, &local_0x48, (*v8)[0]);
    if (!r11) goto label_0x35ec60;
    if ((0 & 1)) goto label_0x35ec60;
    if ((0 + 1) < r7) goto label_0x35ebf4;
    r12 = [@[@"need_pay", @"requires_payment", @"need_purchase", @"need_gift"] countByEnumeratingWithState:&local_0x0 objects:&local_0x98 count:16];
    if (r12) goto label_0x35ebf0;

label_0x35ec58: ;
    goto label_0x35ec68;
    if ((*stack_chk_guard) != v8) goto label_0x35ec94;
    return 1;

label_0x35ec94: ;

label_0x35eb60: ;
label_0x35ebac: ;
label_0x35ebcc: ;
label_0x35ebf4: ;
label_0x35ec00: ;
label_0x35ec3c: ;
label_0x35ec60: ;
label_0x35ec68: ;
    return (DYVal)DYVal();
}

// [0x35ec98..0x35ed38]
DYVal hook_or_fn_0x35ec98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x35ed10;
    r2 = [@[@"支付", @"付款", @"付费", @"购买", @"下单", @"消费", @"充值", @"送礼", @"赠送礼物", @"抖币", @"钻石", @"开通会员", /* +2 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x35ed10;

label_0x35ecdc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x35ecec;
    r3 = DY_SDK_CALL(objc_enumerationMutation, @[@"支付", @"付款", @"付费", @"购买", @"下单", @"消费", @"充值", @"送礼", @"赠送礼物", @"抖币", @"钻石", @"开通会员", /* +2 more */]);
    r4 = [(id)arg0 rangeOfString:(*v8)[0]];
    if (r4 != 9223372036854775807) goto label_0x35ed18;
    if ((0 + 1) < r2) goto label_0x35ece0;
    r5 = [@[@"支付", @"付款", @"付费", @"购买", @"下单", @"消费", @"充值", @"送礼", @"赠送礼物", @"抖币", @"钻石", @"开通会员", /* +2 more */] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x35ecdc;

label_0x35ed10: ;
    goto label_0x35ed1c;

label_0x35ed18: ;
    if ((*stack_chk_guard) != v8) goto label_0x35ed34;
    return 1;

label_0x35ed34: ;

label_0x35ece0: ;
label_0x35ecec: ;
label_0x35ed1c: ;
    return (DYVal)DYVal();
}

// [0x35ed38..0x35f238] // Refs: NSDictionary, NSMutableDictionary, NSURLComponents
DYVal hook_or_fn_0x35ed38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x160, local_0x20, local_0x60, local_0xa0, local_0xc0, local_0xe0;
    DYVal stack_chk_guard, v1, v29, v30, v8;
    r1 = hook_or_fn_0x35e760(arg0, arg1, v30, arg3);
    if (!r1) goto label_0x35ed7c;
    goto label_0x35ee44;

label_0x35ed7c: ;
    r2 = hook_or_fn_0x35eab8(arg0, 0x8000);
    if (!r2) goto label_0x35edbc;
    if (!arg1) goto label_0x35edc4;
    r3 = [(id)r2 hasPrefix:@"sslocal://webcast_lynxview?"];
    if (!r3) goto label_0x35edbc;
    r4 = [(id)r2 containsString:@"#"];
    if (!(r4 & 1)) goto label_0x35ee64;

label_0x35edbc: ;
    goto label_0x35ee40;

label_0x35edc4: ;
    r5 = [NSURLComponents componentsWithString:r2];
    if (!r5) goto label_0x35ee38;
    r6 = [(id)r5 user];
    if (r6) goto label_0x35ee34;
    r7 = [(id)r5 password];
    if (r7) goto label_0x35ee34;
    r8 = [(id)r5 fragment];
    if (r8) goto label_0x35ee34;
    r9 = [(id)r5 port];
    if (!r9) goto label_0x35f03c;

label_0x35ee34: ;

label_0x35ee38: ;
    if ((*stack_chk_guard) != v8) goto label_0x35f234;
    return 0;

label_0x35ee64: ;
    r10 = [@"sslocal://webcast_lynxview?" length];
    r11 = [(id)r2 substringFromIndex:r10];
    r12 = [(id)r11 componentsSeparatedByString:@"&"];
    r13 = [(id)r12 count];
    if (r13 hi 64) goto label_0x35ee38;
    r14 = [NSMutableDictionary new];
    r15 = [(id)r12 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r15) goto label_0x35efb8;

label_0x35eed4: ;

label_0x35eed8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x35eeec;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r12);
    r17 = [(*v8)[0] rangeOfString:@"="];
    if (r17 == 9223372036854775807) goto label_0x35f020;
    r18 = [(*v8)[0] substringToIndex:r17];
    r19 = [(id)r18 stringByRemovingPercentEncoding];
    r20 = [(*v8)[0] substringFromIndex:(r17 + v1)];
    r21 = [(id)r20 stringByRemovingPercentEncoding];
    r22 = [(id)r19 length];
    if (!r22) goto label_0x35f018;
    if (!r21) goto label_0x35f018;
    r23 = [(id)r14 objectForKey:r19];
    if (r23) goto label_0x35f018;
    r24 = [(id)r14 setObject:r21 forKey:r19];
    if ((0 + 1) < r15) goto label_0x35eed8;
    r25 = [(id)r12 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r25) goto label_0x35eed4;
    r26 = [NSDictionary dictionaryWithObjects:(v29 - 0xf8) forKeys:&local_0x160 count:3];
    goto label_0x35f034;

label_0x35f020: ;
    goto label_0x35ee3c;

label_0x35f03c: ;
    r27 = [(id)r12 queryItems];
    r28 = [(id)r27 count];
    if (r28 hi 64) goto label_0x35ee38;
    r29 = [NSMutableDictionary new];
    r30 = [(id)r12 queryItems];
    r31 = [(id)r30 countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (!r31) goto label_0x35f160;

label_0x35f090: ;

label_0x35f094: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x35f0a4;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x35f0a4: ;
    r33 = [v8[0] name];
    r34 = [(id)r33 length];
    if (!r34) goto label_0x35f218;
    r35 = [v8[0] name];
    r36 = [(id)r29 objectForKey:r35];
    if (r36) goto label_0x35f224;
    r37 = [v8[0] value];
    r38 = [v8[0] name];
    r39 = [(id)r29 setObject:((r37 == 0) ? @"" : r37) forKey:r38];
    if ((0 + 1) < r31) goto label_0x35f094;
    r40 = [(id)r30 countByEnumeratingWithState:&local_0x20 objects:&local_0xe0 count:16];
    if (r40) goto label_0x35f090;
    r41 = [(id)r12 scheme];
    r42 = [(id)r12 host];
    r43 = [(id)r12 path];
    r44 = [NSDictionary dictionaryWithObjects:&local_0xc0 forKeys:&local_0xa0 count:4];
    goto label_0x35f21c;

label_0x35f218: ;
    goto label_0x35f22c;

label_0x35f224: ;
    goto label_0x35f034;

label_0x35f234: ;

label_0x35ee3c: ;
label_0x35ee40: ;
label_0x35ee44: ;
label_0x35eeec: ;
label_0x35efb8: ;
label_0x35f018: ;
label_0x35f034: ;
label_0x35f160: ;
label_0x35f21c: ;
label_0x35f22c: ;
    return (DYVal)DYVal();
}

// [0x35f238..0x35f358] // Refs: NSCharacterSet
DYVal hook_or_fn_0x35f238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r2 = [(id)arg0 componentsSeparatedByCharactersInSet:r1];
    r3 = [(id)r2 componentsJoinedByString:@""];
    r4 = [(id)r3 hasPrefix:@"观看直播"];
    if (!r4) goto label_0x35f344;
    r5 = [(id)r3 hasSuffix:@"分钟"];
    if (!r5) goto label_0x35f344;
    r6 = [(id)r3 length];
    if (r6 < 7) goto label_0x35f344;
    r7 = [(id)r3 length];
    if (r7 hi 10) goto label_0x35f344;
    r8 = [(id)r3 length];
    r9 = [(id)r3 substringWithRange:4];
    r10 = [(id)r9 length];
    if (0 >= r10) goto label_0x35f320;
    r11 = [(id)r9 characterAtIndex:0];
    if ((r11 - 0x30) hi 9) goto label_0x35f33c;
    goto label_0x35f2f4;

label_0x35f320: ;
    goto label_0x35f340;

label_0x35f33c: ;
    return arg0;

label_0x35f2f4: ;
label_0x35f340: ;
label_0x35f344: ;
    return (DYVal)DYVal();
}

// [0x36030c..0x360394] // Refs: NSString
DYVal hook_or_fn_0x36030c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x360370;
    r3 = [(id)arg0 length];
    if (r3 ls arg1) goto label_0x36037c;
    r4 = [(id)arg0 substringToIndex:arg1];
    r5 = [(id)r4 stringByAppendingString:@"…"];
    goto label_0x360384;

label_0x360370: ;
    goto label_0x360384;
    return arg0;

label_0x36037c: ;
label_0x360384: ;
    return (DYVal)DYVal();
}

// [0x360394..0x360ae8] // Refs: NSArray, NSDictionary, NSMutableOrderedSet, NSNumber
DYVal hook_or_fn_0x360394(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79;
    DYVal local_0x120, local_0x150, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x3603d0;

label_0x3603d0: ;
    r3 = [NSDictionary0__struct objectForKey:@"detail"];
    r4 = [NSDictionary class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"detail");
    if (!(r5 & 1)) goto label_0x360418;
    r6 = [NSDictionary0__struct objectForKey:@"detail"];
    goto label_0x36041c;
    r7 = [NSDictionary0__struct objectForKey:@"product_info"];
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"product_info");
    if (!(r9 & 1)) goto label_0x360468;
    r10 = [NSDictionary0__struct objectForKey:@"product_info"];
    goto label_0x360470;

label_0x360468: ;
    r11 = [NSMutableOrderedSet new];
    r12 = [NSMutableOrderedSet new];
    r13 = [NSDictionary0__struct objectForKey:@"tasks"];
    r14 = [NSArray class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14, @"tasks");
    if (!(r15 & 1)) goto label_0x3605e0;
    r16 = [(id)r13 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xe0) count:16];
    if (!r16) goto label_0x3605d4;

label_0x3604e8: ;

label_0x3604ec: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3604fc;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x3604fc: ;
    r18 = [NSDictionary class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r18);
    if (!(r19 & 1)) goto label_0x3605bc;
    r20 = [(id)r11 count];
    if (r20 hi 31) goto label_0x3605bc;
    r21 = [v8[0] objectForKey:@"desc"];
    r22 = hook_or_fn_0x36030c(r21, 1024, @"desc");
    r23 = [(id)r22 length];
    if (!r23) goto label_0x3605b4;
    r24 = [v8[0] objectForKey:@"fulfilled"];
    r25 = hook_or_fn_0x360ae8(r24, 1024, @"fulfilled");
    r26 = [NSString stringWithFormat:@"%@ · %@"];
    r27 = [(id)r11 addObject:r26];
    if ((0 + 1) < r16) goto label_0x3604ec;
    r28 = [(id)r13 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xe0) count:16];
    if (r28) goto label_0x3604e8;

label_0x3605e0: ;
    r29 = [(0 + 1) objectForKey:@"conditionLabel"];
    r30 = hook_or_fn_0x36030c(r29, 1024, @"conditionLabel");
    r31 = [(id)r30 length];
    if (!r31) goto label_0x360618;
    r32 = [(id)r11 addObject:r30];

label_0x360618: ;
    r33 = [(id)r24 objectForKey:@"text"];
    r34 = [NSArray class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, r33, r34, @"text");
    if (!(r35 & 1)) goto label_0x3606d0;
    r36 = [(id)r33 countByEnumeratingWithState:&local_0x70 objects:&local_0x150 count:16];
    if (!r36) goto label_0x3606c4;

label_0x360668: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x360678;
    r37 = DY_SDK_CALL(objc_enumerationMutation, r33);
    r38 = hook_or_fn_0x36030c((*v8)[0], 256);
    r39 = [(id)r38 length];
    if (!r39) goto label_0x3606a4;
    r40 = [(id)r12 count];
    if (r40 hi 3) goto label_0x3606a4;
    r41 = [(id)r12 addObject:r38];
    if ((0 + 1) < r36) goto label_0x36066c;
    r42 = [(id)r33 countByEnumeratingWithState:&local_0x70 objects:&local_0x150 count:16];
    if (r42) goto label_0x360668;

label_0x3606d0: ;
    r43 = [(0 + 1) objectForKey:@"product_describe"];
    r44 = hook_or_fn_0x36030c(r43, 512, @"product_describe");
    r45 = [(id)r44 length];
    if (!r45) goto label_0x36070c;
    r46 = [(id)r12 addObject:r44];

label_0x36070c: ;
    r47 = [(id)r38 objectForKey:@"sub_title"];
    r48 = hook_or_fn_0x36030c(r47, 512, @"sub_title");
    r49 = [(id)r48 length];
    if (!r49) goto label_0x360748;
    r50 = [(id)r12 addObject:r48];

label_0x360748: ;
    r51 = [(0 + 1) objectForKey:@"remainingSeconds"];
    r52 = [NSNumber class];
    r53 = DY_SDK_CALL(objc_opt_isKindOfClass, r51, r52, @"remainingSeconds");
    if (!(r53 & 1)) goto label_0x360780;
    r54 = [(id)r51 doubleValue];
    if (@selector(iconOnlyMode) <= 9218868437227405311) goto label_0x360a00;

label_0x360780: ;

label_0x360788: ;
    r55 = [(0 + 1) objectForKey:@"watchRemainingSeconds"];
    r56 = [(0 + 1) objectForKey:@"watchAdmitted"];
    r57 = hook_or_fn_0x360ae8(r56, @"watchAdmitted");
    if (!r57) goto label_0x360804;
    r58 = [NSNumber class];
    r59 = DY_SDK_CALL(objc_opt_isKindOfClass, r55, r58, @"watchAdmitted");
    if (!(r59 & 1)) goto label_0x360804;
    r60 = [(id)r55 doubleValue];
    if (r51 <= 9218868437227405311) goto label_0x360a44;
    goto label_0x360810;

label_0x360804: ;

label_0x360808: ;

label_0x360810: ;
    r61 = [@"等待活动时间" objectForKey:@"title"];
    r62 = hook_or_fn_0x36030c(r61, 256, @"title");
    r63 = [(id)r62 length];
    if (r63) goto label_0x360880;
    r64 = [(id)r63 objectForKey:@"product_name"];
    r65 = hook_or_fn_0x36030c(r64, 256, @"product_name");

label_0x360880: ;
    r66 = [(id)r65 length];
    r67 = [(id)r12 array];
    r68 = [(id)r11 array];
    r69 = [@"等待活动时间" objectForKey:@"statusText"];
    r70 = hook_or_fn_0x36030c(r69, 1024, @"statusText");
    r71 = [@"等待活动时间" objectForKey:@"hasParticipated"];
    r72 = hook_or_fn_0x360ae8(r71, 1024, @"hasParticipated");
    r73 = [NSNumber numberWithBool:r72];
    r74 = [NSDictionary dictionaryWithObjects:&local_0x120 forKeys:&local_0xf0 count:6];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x360ae4;
    return r74;
    r75 = [(id)r70 doubleValue];
    if (!0x5c1000) goto label_0x360a9c;
    r76 = [NSString stringWithFormat:@"%02ld:%02ld 后开奖"];
    goto label_0x360788;
    r77 = [(id)r71 doubleValue];
    if (0x5c0000 < 1) goto label_0x360aac;
    r78 = [NSString stringWithFormat:@"还需观看 %02ld:%02ld"];
    goto label_0x360ab8;

label_0x360a9c: ;
    goto label_0x360788;

label_0x360aac: ;

label_0x360ab8: ;
    r79 = [v8[0xb88] stringWithFormat:@"%@\n%@"];
    goto label_0x360808;

label_0x360ae4: ;

label_0x360418: ;
label_0x36041c: ;
label_0x360470: ;
label_0x3605b4: ;
label_0x3605bc: ;
label_0x3605d4: ;
label_0x36066c: ;
label_0x360678: ;
label_0x3606a4: ;
label_0x3606c4: ;
label_0x360a00: ;
label_0x360a44: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778SLRecords

@implementation DY778SLRecords

// [0x35f358..0x35fa24]
- (id)initWithDefaults:(id)defaults {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f0, local_0x270, local_0x2f0, local_0x370, local_0x3f0, local_0x60, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [super init];
    if (!r1) goto label_0x35fa04;
    *(r1 + 0x8) = defaults;
    r2 = [NSMutableArray new];
    *(r1 + 0x10) = r2;
    r3 = [NSMutableDictionary new];
    *(r1 + 0x18) = r3;
    r4 = [defaults objectForKey:@"superLucky.records"];
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, @"superLucky.records");
    if (!(r6 & 1)) goto label_0x35fa00;
    r7 = [(id)r4 countByEnumeratingWithState:&local_0x60 objects:&local_0x1f0 count:16];
    if (!r7) goto label_0x35f9f8;

label_0x35f418: ;

label_0x35f41c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x35f42c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x35f42c: ;
    r9 = [r1[0x10] count];
    if (r9 hi 0xc7) goto label_0x35f9f8;
    r10 = [NSDictionary class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x35f83c;
    r12 = [@[@"key", @"account", @"room", @"activity", @"stage", @"roomTitle", @"title", @"message"] countByEnumeratingWithState:&local_0x1b0 objects:(v29 - 0xe0) count:16];
    if (!r12) goto label_0x35f504;

label_0x35f47c: ;

label_0x35f480: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x35f498;
    r13 = DY_SDK_CALL(objc_enumerationMutation, @[@"key", @"account", @"room", @"activity", @"stage", @"roomTitle", @"title", @"message"]);

label_0x35f498: ;
    r14 = [v8[0] objectForKey:v8[0]];
    r15 = [NSString class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, v8[0]);
    if (!(r16 & 1)) goto label_0x35f858;
    r17 = [v8[0] objectForKey:v8[0]];
    r18 = [(id)r17 length];
    if (r18 hi 0x400) goto label_0x35f83c;
    if ((0 + 1) < r12) goto label_0x35f480;
    r19 = [@[@"key", @"account", @"room", @"activity", @"stage", @"roomTitle", @"title", @"message"] countByEnumeratingWithState:&local_0x1b0 objects:(v29 - 0xe0) count:16];
    if (r19) goto label_0x35f47c;

label_0x35f504: ;
    r20 = [v8[0] objectForKey:@"account"];
    r21 = [(id)r20 length];
    if (!r21) goto label_0x35f858;
    r22 = [v8[0] objectForKey:@"room"];
    r23 = [(id)r22 length];
    if (!r23) goto label_0x35f830;
    r24 = [v8[0] objectForKey:@"activity"];
    r25 = [(id)r24 length];
    if (!r25) goto label_0x35f83c;
    r26 = [v8[0] objectForKey:@"account"];
    r27 = [v8[0] objectForKey:@"room"];
    r28 = [v8[0] objectForKey:@"activity"];
    r29 = [NSString stringWithFormat:@"%@/%@/%@"];
    r30 = [v8[0] objectForKey:@"key"];
    r31 = [(id)r30 isEqual:r29];
    if (!r31) goto label_0x35f858;
    r32 = [@[@"created", @"updated", @"confirmed"] countByEnumeratingWithState:&local_0x170 objects:&local_0x3f0 count:16];
    if (!r32) goto label_0x35f6d8;

label_0x35f640: ;

label_0x35f644: ;
    if ((*v8) == (*v8)) goto label_0x35f65c;
    r33 = DY_SDK_CALL(objc_enumerationMutation, @[@"created", @"updated", @"confirmed"]);

label_0x35f65c: ;
    r34 = [v8[0] objectForKey:v8[0]];
    r35 = [NSNumber class];
    r36 = DY_SDK_CALL(objc_opt_isKindOfClass, r34, r35, v8[0]);
    if (!(r36 & 1)) goto label_0x35f884;
    r37 = [v8[0] objectForKey:v8[0]];
    r38 = [(id)r37 doubleValue];
    if (v8[0] > 9218868437227405311) goto label_0x35f890;
    if ((0 + 1) < r32) goto label_0x35f644;
    r39 = [@[@"created", @"updated", @"confirmed"] countByEnumeratingWithState:&local_0x170 objects:&local_0x3f0 count:16];
    if (r39) goto label_0x35f640;
    r40 = [@[@"conditions", @"information"] countByEnumeratingWithState:&local_0x130 objects:&local_0x370 count:16];
    if (!r40) goto label_0x35f7f8;

label_0x35f6fc: ;

label_0x35f704: ;
    if ((*v8) == (*9218868437227405311)) goto label_0x35f71c;
    r41 = DY_SDK_CALL(objc_enumerationMutation, @[@"conditions", @"information"]);

label_0x35f71c: ;
    r42 = [v8[0] objectForKey:v8[0]];
    r43 = [NSArray class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r43, v8[0]);
    if (!(r44 & 1)) goto label_0x35f830;
    r45 = [(id)r42 count];
    if (r45 hi 33) goto label_0x35f830;
    r46 = [(id)r42 countByEnumeratingWithState:&local_0xf0 objects:&local_0x2f0 count:16];
    if (!r46) goto label_0x35f7c4;

label_0x35f774: ;

label_0x35f778: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x35f788;
    r47 = DY_SDK_CALL(objc_enumerationMutation, r42);

label_0x35f788: ;
    r48 = [NSString class];
    r49 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r48);
    if (!(r49 & 1)) goto label_0x35f89c;
    r50 = [v8[0] length];
    if (r50 hi 0x44c) goto label_0x35f89c;
    if ((0 + 1) < r46) goto label_0x35f778;
    r51 = [(id)r42 countByEnumeratingWithState:&local_0xf0 objects:&local_0x2f0 count:16];
    if (r51) goto label_0x35f774;
    if ((0 + 1) < r40) goto label_0x35f704;
    r52 = [@[@"conditions", @"information"] countByEnumeratingWithState:&local_0x130 objects:&local_0x370 count:16];
    if (r52) goto label_0x35f6fc;

label_0x35f7f8: ;
    r53 = [v8[0] objectForKey:@"events"];
    r54 = [NSArray class];
    r55 = DY_SDK_CALL(objc_opt_isKindOfClass, r53, r54, @"events");
    if (!(r55 & 1)) goto label_0x35f884;
    r56 = [(id)r53 count];
    if (r56 ls 20) goto label_0x35f8ac;

label_0x35f830: ;
    goto label_0x35f85c;

label_0x35f83c: ;

label_0x35f840: ;

label_0x35f844: ;
    if ((0 + 1) < r7) goto label_0x35f41c;
    goto label_0x35f9e4;

label_0x35f858: ;
    if (!0) goto label_0x35f844;
    r57 = [v8[0] copy];
    r58 = [r1[0x10] addObject:r57];
    goto label_0x35f840;

label_0x35f884: ;
    goto label_0x35f834;

label_0x35f890: ;
    goto label_0x35f85c;

label_0x35f89c: ;
    goto label_0x35f834;
    r59 = [(id)r53 countByEnumeratingWithState:&local_0xb0 objects:&local_0x270 count:16];
    if (!r59) goto label_0x35f9c8;

label_0x35f8d4: ;

label_0x35f8d8: ;
    if ((*v8) == (*v8)) goto label_0x35f8e8;
    r60 = DY_SDK_CALL(objc_enumerationMutation, r53);

label_0x35f8e8: ;
    r61 = [NSDictionary class];
    r62 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r61);
    if (!(r62 & 1)) goto label_0x35f9dc;
    r63 = [v8[0] objectForKey:@"time"];
    r64 = [NSNumber class];
    r65 = DY_SDK_CALL(objc_opt_isKindOfClass, r63, r64, @"time");
    if (!(r65 & 1)) goto label_0x35f9d8;
    r66 = [v8[0] objectForKey:@"time"];
    r67 = [(id)r66 doubleValue];
    if (@selector(iconOnlyMode) > 9218868437227405311) goto label_0x35f9d4;
    r68 = [v8[0] objectForKey:@"stage"];
    r69 = [NSString class];
    r70 = DY_SDK_CALL(objc_opt_isKindOfClass, r68, r69, @"stage");
    if (!(r70 & 1)) goto label_0x35f9d0;
    r71 = [v8[0] objectForKey:@"message"];
    r72 = [NSString class];
    r73 = DY_SDK_CALL(objc_opt_isKindOfClass, r71, r72, @"message");
    if (!(r73 & 1)) goto label_0x35f9dc;
    if ((0 + 1) < r59) goto label_0x35f8d8;
    r74 = [(id)r53 countByEnumeratingWithState:&local_0xb0 objects:&local_0x270 count:16];
    if (r74) goto label_0x35f8d4;

label_0x35f9c8: ;
    goto label_0x35f8a4;

label_0x35f9dc: ;
    goto label_0x35f8a4;

label_0x35f9e4: ;
    r75 = [(id)r4 countByEnumeratingWithState:&local_0x60 objects:&local_0x1f0 count:16];
    if (r75) goto label_0x35f418;

label_0x35f9f8: ;
    if ((*stack_chk_guard) != v8) goto label_0x35fa20;
    return r1;

label_0x35fa20: ;

label_0x35f6d8: ;
label_0x35f7c4: ;
label_0x35f834: ;
label_0x35f85c: ;
label_0x35f8a4: ;
label_0x35f8ac: ;
label_0x35f9d0: ;
label_0x35f9d4: ;
label_0x35f9d8: ;
label_0x35fa00: ;
label_0x35fa04: ;
    return (id)DYVal();
}

// [0x35fa24..0x360190]
- (BOOL)observe:(id)observe roomTitle:(id)roomTitle time:(double)time {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74;
    DYVal local_0x100, local_0x118, local_0x130, local_0x90, local_0xd0, local_0xe8;
    DYVal stack_chk_guard, v0, v29, v8;
    double d0 = 0.0;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, observe, r1, observe, roomTitle);
    if (!(r2 & 1)) goto label_0x35fc18;
    r3 = [observe objectForKey:@"accountID"];
    r4 = hook_or_fn_0x36030c(r3, 96, @"accountID", roomTitle);
    r5 = [observe objectForKey:@"roomID"];
    r6 = hook_or_fn_0x36030c(r5, 96, @"roomID", roomTitle);
    r7 = [observe objectForKey:@"activityID"];
    r8 = hook_or_fn_0x36030c(r7, 96, @"activityID", roomTitle);
    r9 = [(id)r4 length];
    if (!r9) goto label_0x35fc20;
    r10 = [(id)r6 length];
    if (!r10) goto label_0x35fc20;
    r11 = [(id)r8 length];
    if ((*stack_chk_guard) > 9218868437227405311) goto label_0x35fc24;
    if (!r11) goto label_0x35fc24;
    r12 = [observe objectForKey:@"detail"];
    r13 = [NSDictionary class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r13, @"detail", roomTitle);
    if (!(r14 & 1)) goto label_0x35fc20;
    r15 = [observe objectForKey:@"status"];
    r16 = hook_or_fn_0x36030c(r15, 64, @"status", roomTitle);
    r17 = [(id)r16 isEqual:@"paused"];
    if ((r17 & 1)) goto label_0x35fc50;
    r18 = [(id)r16 length];
    if (!r18) goto label_0x35fc50;
    r19 = [NSString stringWithFormat:@"%@/%@/%@"];
    r20 = [self[0x10] count];
    if (0 >= r20) goto label_0x35fc64;
    r21 = [self[0x10] objectAtIndex:0];
    r22 = [(id)r21 objectForKey:@"key"];
    r23 = [(id)r22 isEqual:r19];
    if ((r23 & 1)) goto label_0x35fc58;
    goto label_0x35fbc0;

label_0x35fc18: ;
    goto label_0x35fc30;

label_0x35fc20: ;
    if ((*stack_chk_guard) != v8) goto label_0x36018c;
    return 0;

label_0x35fc50: ;
    goto label_0x360184;

label_0x35fc58: ;
    if ((0 + 1) != 9223372036854775807) goto label_0x35fc74;

label_0x35fc64: ;
    goto label_0x35fc90;

label_0x35fc74: ;
    r24 = [self[0x10] objectAtIndex:9223372036854775807];

label_0x35fc90: ;
    r25 = hook_or_fn_0x360394(observe);
    r26 = [NSMutableDictionary dictionaryWithDictionary:r25];
    r27 = [(id)r26 removeObjectForKey:@"countdown"];
    r28 = hook_or_fn_0x36030c(roomTitle, 256, @"countdown");
    r29 = [NSDictionary dictionaryWithObjects:(v29 - 0xa0) forKeys:(v29 - 0xd0) count:6];
    r30 = [(id)r26 addEntriesFromDictionary:r29];
    r31 = [(id)r26 copy];
    r32 = [(id)r24 objectForKey:@"confirmed"];
    r33 = [(id)r32 boolValue];
    if (!r33) goto label_0x35fda0;
    r34 = [(id)r26 setObject:kCFBooleanTrue forKey:@"confirmed"];

label_0x35fda0: ;
    if (!r24) goto label_0x35fdc8;
    r35 = [NSMutableDictionary dictionaryWithDictionary:r24];
    goto label_0x35fdcc;

label_0x35fdc8: ;
    r36 = [@[@"created", @"updated", @"events"] countByEnumeratingWithState:&local_0x90 objects:&local_0x130 count:16];
    if (!r36) goto label_0x35fe30;

label_0x35fdf8: ;
    if ((*v8) == (*v8)) goto label_0x35fe08;
    r37 = DY_SDK_CALL(objc_enumerationMutation, @[@"created", @"updated", @"events"]);

label_0x35fe08: ;
    r38 = [0 removeObjectForKey:v8[0]];
    if ((0 + 1) < r36) goto label_0x35fdfc;
    r39 = [@[@"created", @"updated", @"events"] countByEnumeratingWithState:&local_0x90 objects:&local_0x130 count:16];
    if (r39) goto label_0x35fdf8;

label_0x35fe30: ;
    r40 = [0 isEqual:r26];
    if (!(r40 & 1)) goto label_0x35fe4c;
    goto label_0x35fe74;

label_0x35fe4c: ;
    r41 = [self[0x18] objectForKey:r19];
    r42 = [(id)r41 isEqual:r31];

label_0x35fe74: ;
    r43 = [self[0x18] count];
    if (r43 < 0x200) goto label_0x35feb0;
    r44 = [self[0x18] objectForKey:r19];
    if (r44) goto label_0x35feb0;
    r45 = [self[0x18] removeAllObjects];

label_0x35feb0: ;
    r46 = [self[0x18] setObject:r31 forKey:r19];
    if ((r42 & 1)) goto label_0x360168;
    r47 = [NSMutableArray array];
    r48 = [(id)r24 objectForKey:@"events"];
    r49 = [NSArray class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, r48, r49, @"events", r19);
    if (!(r50 & 1)) goto label_0x35ff20;
    r51 = [(id)r47 addObjectsFromArray:r48];

label_0x35ff20: ;
    r52 = [(id)r26 objectForKey:@"message"];
    r53 = [(id)r24 objectForKey:@"stage"];
    r54 = [(id)r53 isEqual:r16];
    if (!(r54 & 1)) goto label_0x35ff9c;
    r55 = [(id)r24 objectForKey:@"message"];
    r56 = [(id)r55 isEqual:r52];
    if (!(r56 & 1)) goto label_0x35ffa0;
    goto label_0x360010;

label_0x35ffa0: ;
    r57 = [NSNumber numberWithDouble:d0];
    r58 = [NSDictionary dictionaryWithObjects:&local_0x118 forKeys:&local_0x100 count:3];
    r59 = [(id)r47 addObject:r58];

label_0x360010: ;
    r60 = [(id)r47 count];
    if (r60 < 21) goto label_0x36002c;
    r61 = [(id)r47 removeObjectAtIndex:0];
    goto label_0x360014;

label_0x36002c: ;
    r62 = [(id)r24 objectForKey:@"created"];
    if (r62) goto label_0x360068;
    r63 = [NSNumber numberWithDouble:d0];

label_0x360068: ;
    r64 = [NSNumber numberWithDouble:d0];
    r65 = [(id)r47 copy];
    r66 = [NSDictionary dictionaryWithObjects:&local_0xe8 forKeys:&local_0xd0 count:3];
    r67 = [(id)r26 addEntriesFromDictionary:r66];
    if (r62) goto label_0x3600e8;
    if ((0 & 1)) goto label_0x360100;
    r68 = [self[0x10] removeObjectAtIndex:9223372036854775807];

label_0x360100: ;
    r69 = [(id)r26 copy];
    r70 = [self[0x10] insertObject:r69 atIndex:0];
    r71 = [self[0x10] count];
    if (r71 < 0xc9) goto label_0x360134;
    r72 = [self[0x10] removeLastObject];
    goto label_0x36011c;

label_0x360134: ;
    r73 = [(id)v0 copy];
    r74 = [self[0x10] setObject:r73 forKey:@"superLucky.records"];

label_0x360168: ;
    goto label_0x35fc24;

label_0x36018c: ;

label_0x35fbc0: ;
label_0x35fc24: ;
label_0x35fc30: ;
label_0x35fdcc: ;
label_0x35fdfc: ;
label_0x35ff9c: ;
label_0x360014: ;
label_0x3600e8: ;
label_0x36011c: ;
label_0x360184: ;
    return (BOOL)DYVal();
}

// [0x360190..0x360240]
- (id)recordsForAccount:(id)recordsForAccount {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray new];
    r2 = [self[0x10] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r2) goto label_0x360218;

label_0x3601cc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3601dc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, self[0x10]);
    r4 = [(*v8)[0] objectForKey:@"account"];
    r5 = [(id)r4 isEqual:recordsForAccount];
    if (!r5) goto label_0x360204;
    r6 = [(id)r1 addObject:(*v8)[0]];
    if ((0 + 1) < r2) goto label_0x3601d0;
    r7 = [self[0x10] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r7) goto label_0x3601cc;
    r8 = [(id)r1 copy];
    if ((*stack_chk_guard) != (*v8)) goto label_0x36023c;
    return r8;

label_0x36023c: ;

label_0x3601d0: ;
label_0x3601dc: ;
label_0x360204: ;
label_0x360218: ;
    return (id)DYVal();
}

// [0x360240..0x3602ec]
- (void)clearAccount:(id)clearAccount {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = [self[0x10] count];

label_0x36026c: ;
    if (r1 <= 0) goto label_0x3602c0;
    r2 = [self[0x10] objectAtIndex:(r1 - 1)];
    r3 = [(id)r2 objectForKey:@"account"];
    r4 = [(id)r3 isEqual:clearAccount];
    if (!r4) goto label_0x36026c;
    r5 = [self[0x10] removeObjectAtIndex:(r1 - 1)];
    goto label_0x36026c;

label_0x3602c0: ;
    r6 = [(id)v0 copy];
    r7 = [(r1 - 1) setObject:r6 forKey:@"superLucky.records"];
    return;
}

// [0x3602ec..0x36030c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
