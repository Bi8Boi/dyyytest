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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(0));
}

// [0x35e798..0x35e870] // Refs: NSNumber
DYVal hook_or_fn_0x35e798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35e7ec;
    r3 = DYMsg(arg0, @selector(objCType));
    if (!r3) goto label_0x35e848;
    if (!(*DYVal(r3))) goto label_0x35e848;
    r4 = DYCallSDK(memchr, "sSiIlLqQ", (*DYVal(r3)), 9, arg3);
    if (!r4) goto label_0x35e848;
    r5 = DYMsg(arg0, @selector(stringValue));

label_0x35e7ec: ;
    r6 = hook_or_fn_0x35eab8(r5, 32);
    if (!r6) goto label_0x35e840;
    r7 = DYMsg(r6, @selector(length));
    if (0 >= r7) goto label_0x35e850;
    r8 = DYMsg(r6, @selector(characterAtIndex:), 0);
    if ((r8 - 0x30) > 9) goto label_0x35e840;
    goto label_0x35e810;

label_0x35e840: ;
    goto label_0x35e85c;

label_0x35e848: ;
    goto label_0x35e860;

label_0x35e850: ;
    return ((r8 != 48) ? DYVal(r6 ) : DYVal(0));

label_0x35e810: ;
label_0x35e85c: ;
label_0x35e860: ;
    return (DYVal)DYVal();
}

// [0x35e870..0x35e8e4] // Refs: NSNumber
DYVal hook_or_fn_0x35e870(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35e8d0;
    r3 = DYMsg(arg0, @selector(objCType));
    if (!r3) goto label_0x35e8d0;
    if (!(*DYVal(r3))) goto label_0x35e8d0;
    r4 = DYCallSDK(memchr, "cCsSiIlLqQB", (*DYVal(r3)), 12, arg3);
    if (!r4) goto label_0x35e8d0;
    r5 = DYMsg(arg0, @selector(longLongValue));
    if (r5 > 1) goto label_0x35e8d0;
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
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35e964;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYMsg(kCFBooleanTrue, @selector(class));
    if (r3 == r4) goto label_0x35e964;
    r5 = DYMsg(arg0, @selector(doubleValue));
    if (d1 != d0) goto label_0x35e968;
    if (d0 > 2.14748e+09) goto label_0x35e968;
    if (((@selector(iconOnlyMode) > 9218868437227405311) & 1)) goto label_0x35e968;
    r6 = DYMsg(arg0, @selector(longLongValue));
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
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x35e9f8;
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x35e9c0;
    r4 = DYMsg(arg0, @selector(length));
    if (!r4) goto label_0x35e9f8;

label_0x35e9c0: ;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5);
    if ((r6 & 1)) goto label_0x35e9e4;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, arg0, r7);
    if (!(r8 & 1)) goto label_0x35ea00;
    r9 = DYMsg(arg0, @selector(count));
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
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35eaa4;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYMsg(kCFBooleanTrue, @selector(class));
    if (r3 == r4) goto label_0x35eaa4;
    r5 = DYMsg(arg0, @selector(doubleValue));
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
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x35eaf8;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x35eaf8;
    r4 = DYMsg(arg0, @selector(length));
    if (r4 > arg1) goto label_0x35eaf8;
    r5 = DYMsg(arg0, @selector(isEqual:), @"<redacted>");
    if (!(r5 & 1)) goto label_0x35eb0c;

label_0x35eaf8: ;
    return 0;
    r6 = DYMsg(arg0, @selector(copy));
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
    r1 = DYMsg(@[@"price", @"fee", @"amount", @"cost", @"pay_amount", @"join_price", @"join_cost", @"required_amount", @"diamond_count", @"gift_count"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xc8), 16);
    if (!r1) goto label_0x35ebcc;

label_0x35eb5c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x35eb6c;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"price", @"fee", @"amount", @"cost", @"pay_amount", @"join_price", @"join_cost", @"required_amount", @"diamond_count", @"gift_count"]);

label_0x35eb6c: ;
    r3 = DYMsg(arg0, @selector(objectForKey:), v8[0]);
    r4 = hook_or_fn_0x35e978(r3, v8[0]);
    if ((r4 & 1)) goto label_0x35ebac;
    r5 = hook_or_fn_0x35e8e4(r3, &local_0x48, v8[0]);
    if (!r5) goto label_0x35ec60;
    if (0) goto label_0x35ec60;
    if ((0 + 1) < r1) goto label_0x35eb60;
    r6 = DYMsg(@[@"price", @"fee", @"amount", @"cost", @"pay_amount", @"join_price", @"join_cost", @"required_amount", @"diamond_count", @"gift_count"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xc8), 16);
    if (r6) goto label_0x35eb5c;
    r7 = DYMsg(@[@"need_pay", @"requires_payment", @"need_purchase", @"need_gift"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x98, 16);
    if (!r7) goto label_0x35ec58;

label_0x35ebf0: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x35ec00;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"need_pay", @"requires_payment", @"need_purchase", @"need_gift"]);
    r9 = DYMsg(arg0, @selector(objectForKey:), (*DYVal(v8))[0]);
    r10 = hook_or_fn_0x35e978(r9, (*DYVal(v8))[0]);
    if ((r10 & 1)) goto label_0x35ec3c;
    r11 = hook_or_fn_0x35e870(r9, &local_0x48, (*DYVal(v8))[0]);
    if (!r11) goto label_0x35ec60;
    if ((0 & 1)) goto label_0x35ec60;
    if ((0 + 1) < r7) goto label_0x35ebf4;
    r12 = DYMsg(@[@"need_pay", @"requires_payment", @"need_purchase", @"need_gift"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x98, 16);
    if (r12) goto label_0x35ebf0;

label_0x35ec58: ;
    goto label_0x35ec68;
    if (stack_chk_guard != v8) goto label_0x35ec94;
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
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x35ed10;
    r2 = DYMsg(@[@"支付", @"付款", @"付费", @"购买", @"下单", @"消费", @"充值", @"送礼", @"赠送礼物", @"抖币", @"钻石", @"开通会员", /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x35ed10;

label_0x35ecdc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x35ecec;
    r3 = DYCallSDK(objc_enumerationMutation, @[@"支付", @"付款", @"付费", @"购买", @"下单", @"消费", @"充值", @"送礼", @"赠送礼物", @"抖币", @"钻石", @"开通会员", /* +2 more */]);
    r4 = DYMsg(arg0, @selector(rangeOfString:), (*DYVal(v8))[0]);
    if (r4 != 9223372036854775807) goto label_0x35ed18;
    if ((0 + 1) < r2) goto label_0x35ece0;
    r5 = DYMsg(@[@"支付", @"付款", @"付费", @"购买", @"下单", @"消费", @"充值", @"送礼", @"赠送礼物", @"抖币", @"钻石", @"开通会员", /* +2 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x35ecdc;

label_0x35ed10: ;
    goto label_0x35ed1c;

label_0x35ed18: ;
    if (stack_chk_guard != v8) goto label_0x35ed34;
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
    r3 = DYMsg(r2, @selector(hasPrefix:), @"sslocal://webcast_lynxview?");
    if (!r3) goto label_0x35edbc;
    r4 = DYMsg(r2, @selector(containsString:), @"#");
    if (!(r4 & 1)) goto label_0x35ee64;

label_0x35edbc: ;
    goto label_0x35ee40;

label_0x35edc4: ;
    r5 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), r2);
    if (!r5) goto label_0x35ee38;
    r6 = DYMsg(r5, @selector(user));
    if (r6) goto label_0x35ee34;
    r7 = DYMsg(r5, @selector(password));
    if (r7) goto label_0x35ee34;
    r8 = DYMsg(r5, @selector(fragment));
    if (r8) goto label_0x35ee34;
    r9 = DYMsg(r5, @selector(port));
    if (!r9) goto label_0x35f03c;

label_0x35ee34: ;

label_0x35ee38: ;
    if (stack_chk_guard != v8) goto label_0x35f234;
    return 0;

label_0x35ee64: ;
    r10 = DYMsg(@"sslocal://webcast_lynxview?", @selector(length));
    r11 = DYMsg(r2, @selector(substringFromIndex:), r10);
    r12 = DYMsg(r11, @selector(componentsSeparatedByString:), @"&");
    r13 = DYMsg(r12, @selector(count));
    if (r13 > 64) goto label_0x35ee38;
    r14 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r15 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r15) goto label_0x35efb8;

label_0x35eed4: ;

label_0x35eed8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x35eeec;
    r16 = DYCallSDK(objc_enumerationMutation, r12);
    r17 = DYMsg((*DYVal(v8))[0], @selector(rangeOfString:), @"=");
    if (r17 == 9223372036854775807) goto label_0x35f020;
    r18 = DYMsg((*DYVal(v8))[0], @selector(substringToIndex:), r17);
    r19 = DYMsg(r18, @selector(stringByRemovingPercentEncoding));
    r20 = DYMsg((*DYVal(v8))[0], @selector(substringFromIndex:), (r17 + v1));
    r21 = DYMsg(r20, @selector(stringByRemovingPercentEncoding));
    r22 = DYMsg(r19, @selector(length));
    if (!r22) goto label_0x35f018;
    if (!r21) goto label_0x35f018;
    r23 = DYMsg(r14, @selector(objectForKey:), r19);
    if (r23) goto label_0x35f018;
    r24 = DYMsg(r14, @selector(setObject:forKey:), r21, r19);
    if ((0 + 1) < r15) goto label_0x35eed8;
    r25 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r25) goto label_0x35eed4;
    r26 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf8), &local_0x160, 3);
    goto label_0x35f034;

label_0x35f020: ;
    goto label_0x35ee3c;

label_0x35f03c: ;
    r27 = DYMsg(r12, @selector(queryItems));
    r28 = DYMsg(r27, @selector(count));
    if (r28 > 64) goto label_0x35ee38;
    r29 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r30 = DYMsg(r12, @selector(queryItems));
    r31 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (!r31) goto label_0x35f160;

label_0x35f090: ;

label_0x35f094: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x35f0a4;
    r32 = DYCallSDK(objc_enumerationMutation, r30);

label_0x35f0a4: ;
    r33 = DYMsg(v8[0], @selector(name));
    r34 = DYMsg(r33, @selector(length));
    if (!r34) goto label_0x35f218;
    r35 = DYMsg(v8[0], @selector(name));
    r36 = DYMsg(r29, @selector(objectForKey:), r35);
    if (r36) goto label_0x35f224;
    r37 = DYMsg(v8[0], @selector(value));
    r38 = DYMsg(v8[0], @selector(name));
    r39 = DYMsg(r29, @selector(setObject:forKey:), ((r37 == 0) ? DYVal(@"" ) : DYVal(r37)), r38);
    if ((0 + 1) < r31) goto label_0x35f094;
    r40 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (r40) goto label_0x35f090;
    r41 = DYMsg(r12, @selector(scheme));
    r42 = DYMsg(r12, @selector(host));
    r43 = DYMsg(r12, @selector(path));
    r44 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xc0, &local_0xa0, 4);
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
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r2 = DYMsg(arg0, @selector(componentsSeparatedByCharactersInSet:), r1);
    r3 = DYMsg(r2, @selector(componentsJoinedByString:), @"");
    r4 = DYMsg(r3, @selector(hasPrefix:), @"观看直播");
    if (!r4) goto label_0x35f344;
    r5 = DYMsg(r3, @selector(hasSuffix:), @"分钟");
    if (!r5) goto label_0x35f344;
    r6 = DYMsg(r3, @selector(length));
    if (r6 < 7) goto label_0x35f344;
    r7 = DYMsg(r3, @selector(length));
    if (r7 > 10) goto label_0x35f344;
    r8 = DYMsg(r3, @selector(length));
    r9 = DYMsg(r3, @selector(substringWithRange:), 4);
    r10 = DYMsg(r9, @selector(length));
    if (0 >= r10) goto label_0x35f320;
    r11 = DYMsg(r9, @selector(characterAtIndex:), 0);
    if ((r11 - 0x30) > 9) goto label_0x35f33c;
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
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x360370;
    r3 = DYMsg(arg0, @selector(length));
    if (r3 <= arg1) goto label_0x36037c;
    r4 = DYMsg(arg0, @selector(substringToIndex:), arg1);
    r5 = DYMsg(r4, @selector(stringByAppendingString:), @"…");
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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x3603d0;

label_0x3603d0: ;
    r3 = DYMsg(NSDictionary0__struct, @selector(objectForKey:), @"detail");
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"detail");
    if (!(r5 & 1)) goto label_0x360418;
    r6 = DYMsg(NSDictionary0__struct, @selector(objectForKey:), @"detail");
    goto label_0x36041c;
    r7 = DYMsg(NSDictionary0__struct, @selector(objectForKey:), @"product_info");
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, @"product_info");
    if (!(r9 & 1)) goto label_0x360468;
    r10 = DYMsg(NSDictionary0__struct, @selector(objectForKey:), @"product_info");
    goto label_0x360470;

label_0x360468: ;
    r11 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r12 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(new));
    r13 = DYMsg(NSDictionary0__struct, @selector(objectForKey:), @"tasks");
    r14 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14, @"tasks");
    if (!(r15 & 1)) goto label_0x3605e0;
    r16 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (!r16) goto label_0x3605d4;

label_0x3604e8: ;

label_0x3604ec: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3604fc;
    r17 = DYCallSDK(objc_enumerationMutation, r13);

label_0x3604fc: ;
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r18);
    if (!(r19 & 1)) goto label_0x3605bc;
    r20 = DYMsg(r11, @selector(count));
    if (r20 > 31) goto label_0x3605bc;
    r21 = DYMsg(v8[0], @selector(objectForKey:), @"desc");
    r22 = hook_or_fn_0x36030c(r21, 1024, @"desc");
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x3605b4;
    r24 = DYMsg(v8[0], @selector(objectForKey:), @"fulfilled");
    r25 = hook_or_fn_0x360ae8(r24, 1024, @"fulfilled");
    r26 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    r27 = DYMsg(r11, @selector(addObject:), r26);
    if ((0 + 1) < r16) goto label_0x3604ec;
    r28 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xe0), 16);
    if (r28) goto label_0x3604e8;

label_0x3605e0: ;
    r29 = DYMsg((0 + 1), @selector(objectForKey:), @"conditionLabel");
    r30 = hook_or_fn_0x36030c(r29, 1024, @"conditionLabel");
    r31 = DYMsg(r30, @selector(length));
    if (!r31) goto label_0x360618;
    r32 = DYMsg(r11, @selector(addObject:), r30);

label_0x360618: ;
    r33 = DYMsg(r24, @selector(objectForKey:), @"text");
    r34 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, r33, r34, @"text");
    if (!(r35 & 1)) goto label_0x3606d0;
    r36 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x150, 16);
    if (!r36) goto label_0x3606c4;

label_0x360668: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x360678;
    r37 = DYCallSDK(objc_enumerationMutation, r33);
    r38 = hook_or_fn_0x36030c((*DYVal(v8))[0], 256);
    r39 = DYMsg(r38, @selector(length));
    if (!r39) goto label_0x3606a4;
    r40 = DYMsg(r12, @selector(count));
    if (r40 > 3) goto label_0x3606a4;
    r41 = DYMsg(r12, @selector(addObject:), r38);
    if ((0 + 1) < r36) goto label_0x36066c;
    r42 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x150, 16);
    if (r42) goto label_0x360668;

label_0x3606d0: ;
    r43 = DYMsg((0 + 1), @selector(objectForKey:), @"product_describe");
    r44 = hook_or_fn_0x36030c(r43, 512, @"product_describe");
    r45 = DYMsg(r44, @selector(length));
    if (!r45) goto label_0x36070c;
    r46 = DYMsg(r12, @selector(addObject:), r44);

label_0x36070c: ;
    r47 = DYMsg(r38, @selector(objectForKey:), @"sub_title");
    r48 = hook_or_fn_0x36030c(r47, 512, @"sub_title");
    r49 = DYMsg(r48, @selector(length));
    if (!r49) goto label_0x360748;
    r50 = DYMsg(r12, @selector(addObject:), r48);

label_0x360748: ;
    r51 = DYMsg((0 + 1), @selector(objectForKey:), @"remainingSeconds");
    r52 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r53 = DYCallSDK(objc_opt_isKindOfClass, r51, r52, @"remainingSeconds");
    if (!(r53 & 1)) goto label_0x360780;
    r54 = DYMsg(r51, @selector(doubleValue));
    if (@selector(iconOnlyMode) <= 9218868437227405311) goto label_0x360a00;

label_0x360780: ;

label_0x360788: ;
    r55 = DYMsg((0 + 1), @selector(objectForKey:), @"watchRemainingSeconds");
    r56 = DYMsg((0 + 1), @selector(objectForKey:), @"watchAdmitted");
    r57 = hook_or_fn_0x360ae8(r56, @"watchAdmitted");
    if (!r57) goto label_0x360804;
    r58 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r59 = DYCallSDK(objc_opt_isKindOfClass, r55, r58, @"watchAdmitted");
    if (!(r59 & 1)) goto label_0x360804;
    r60 = DYMsg(r55, @selector(doubleValue));
    if (r51 <= 9218868437227405311) goto label_0x360a44;
    goto label_0x360810;

label_0x360804: ;

label_0x360808: ;

label_0x360810: ;
    r61 = DYMsg(@"等待活动时间", @selector(objectForKey:), @"title");
    r62 = hook_or_fn_0x36030c(r61, 256, @"title");
    r63 = DYMsg(r62, @selector(length));
    if (r63) goto label_0x360880;
    r64 = DYMsg(r63, @selector(objectForKey:), @"product_name");
    r65 = hook_or_fn_0x36030c(r64, 256, @"product_name");

label_0x360880: ;
    r66 = DYMsg(r65, @selector(length));
    r67 = DYMsg(r12, @selector(array));
    r68 = DYMsg(r11, @selector(array));
    r69 = DYMsg(@"等待活动时间", @selector(objectForKey:), @"statusText");
    r70 = hook_or_fn_0x36030c(r69, 1024, @"statusText");
    r71 = DYMsg(@"等待活动时间", @selector(objectForKey:), @"hasParticipated");
    r72 = hook_or_fn_0x360ae8(r71, 1024, @"hasParticipated");
    r73 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r72);
    r74 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x120, &local_0xf0, 6);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x360ae4;
    return r74;
    r75 = DYMsg(r70, @selector(doubleValue));
    if (!0x5c1000) goto label_0x360a9c;
    r76 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%02ld:%02ld 后开奖");
    goto label_0x360788;
    r77 = DYMsg(r71, @selector(doubleValue));
    if (0x5c0000 < 1) goto label_0x360aac;
    r78 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"还需观看 %02ld:%02ld");
    goto label_0x360ab8;

label_0x360a9c: ;
    goto label_0x360788;

label_0x360aac: ;

label_0x360ab8: ;
    r79 = DYMsg(v8[0xb88], @selector(stringWithFormat:), @"%@\n%@");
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SLRecords")), @selector(init));
    if (!r1) goto label_0x35fa04;
    *(r1 + 0x8) = defaults;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    *(r1 + 0x10) = r2;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x18) = r3;
    r4 = DYMsg(defaults, @selector(objectForKey:), @"superLucky.records");
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, @"superLucky.records");
    if (!(r6 & 1)) goto label_0x35fa00;
    r7 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1f0, 16);
    if (!r7) goto label_0x35f9f8;

label_0x35f418: ;

label_0x35f41c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x35f42c;
    r8 = DYCallSDK(objc_enumerationMutation, r4);

label_0x35f42c: ;
    r9 = DYMsg(r1[0x10], @selector(count));
    if (r9 > 0xc7) goto label_0x35f9f8;
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x35f83c;
    r12 = DYMsg(@[@"key", @"account", @"room", @"activity", @"stage", @"roomTitle", @"title", @"message"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, (v29 - 0xe0), 16);
    if (!r12) goto label_0x35f504;

label_0x35f47c: ;

label_0x35f480: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x35f498;
    r13 = DYCallSDK(objc_enumerationMutation, @[@"key", @"account", @"room", @"activity", @"stage", @"roomTitle", @"title", @"message"]);

label_0x35f498: ;
    r14 = DYMsg(v8[0], @selector(objectForKey:), v8[0]);
    r15 = DYMsg(objc_getClass("NSString"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, v8[0]);
    if (!(r16 & 1)) goto label_0x35f858;
    r17 = DYMsg(v8[0], @selector(objectForKey:), v8[0]);
    r18 = DYMsg(r17, @selector(length));
    if (r18 > 0x400) goto label_0x35f83c;
    if ((0 + 1) < r12) goto label_0x35f480;
    r19 = DYMsg(@[@"key", @"account", @"room", @"activity", @"stage", @"roomTitle", @"title", @"message"], @selector(countByEnumeratingWithState:objects:count:), &local_0x1b0, (v29 - 0xe0), 16);
    if (r19) goto label_0x35f47c;

label_0x35f504: ;
    r20 = DYMsg(v8[0], @selector(objectForKey:), @"account");
    r21 = DYMsg(r20, @selector(length));
    if (!r21) goto label_0x35f858;
    r22 = DYMsg(v8[0], @selector(objectForKey:), @"room");
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x35f830;
    r24 = DYMsg(v8[0], @selector(objectForKey:), @"activity");
    r25 = DYMsg(r24, @selector(length));
    if (!r25) goto label_0x35f83c;
    r26 = DYMsg(v8[0], @selector(objectForKey:), @"account");
    r27 = DYMsg(v8[0], @selector(objectForKey:), @"room");
    r28 = DYMsg(v8[0], @selector(objectForKey:), @"activity");
    r29 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@/%@/%@");
    r30 = DYMsg(v8[0], @selector(objectForKey:), @"key");
    r31 = DYMsg(r30, @selector(isEqual:), r29);
    if (!r31) goto label_0x35f858;
    r32 = DYMsg(@[@"created", @"updated", @"confirmed"], @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x3f0, 16);
    if (!r32) goto label_0x35f6d8;

label_0x35f640: ;

label_0x35f644: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x35f65c;
    r33 = DYCallSDK(objc_enumerationMutation, @[@"created", @"updated", @"confirmed"]);

label_0x35f65c: ;
    r34 = DYMsg(v8[0], @selector(objectForKey:), v8[0]);
    r35 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, r34, r35, v8[0]);
    if (!(r36 & 1)) goto label_0x35f884;
    r37 = DYMsg(v8[0], @selector(objectForKey:), v8[0]);
    r38 = DYMsg(r37, @selector(doubleValue));
    if (v8[0] > 9218868437227405311) goto label_0x35f890;
    if ((0 + 1) < r32) goto label_0x35f644;
    r39 = DYMsg(@[@"created", @"updated", @"confirmed"], @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x3f0, 16);
    if (r39) goto label_0x35f640;
    r40 = DYMsg(@[@"conditions", @"information"], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x370, 16);
    if (!r40) goto label_0x35f7f8;

label_0x35f6fc: ;

label_0x35f704: ;
    if ((*DYVal(v8)) == (*9218868437227405311)) goto label_0x35f71c;
    r41 = DYCallSDK(objc_enumerationMutation, @[@"conditions", @"information"]);

label_0x35f71c: ;
    r42 = DYMsg(v8[0], @selector(objectForKey:), v8[0]);
    r43 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, r42, r43, v8[0]);
    if (!(r44 & 1)) goto label_0x35f830;
    r45 = DYMsg(r42, @selector(count));
    if (r45 > 33) goto label_0x35f830;
    r46 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2f0, 16);
    if (!r46) goto label_0x35f7c4;

label_0x35f774: ;

label_0x35f778: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x35f788;
    r47 = DYCallSDK(objc_enumerationMutation, r42);

label_0x35f788: ;
    r48 = DYMsg(objc_getClass("NSString"), @selector(class));
    r49 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r48);
    if (!(r49 & 1)) goto label_0x35f89c;
    r50 = DYMsg(v8[0], @selector(length));
    if (r50 > 0x44c) goto label_0x35f89c;
    if ((0 + 1) < r46) goto label_0x35f778;
    r51 = DYMsg(r42, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2f0, 16);
    if (r51) goto label_0x35f774;
    if ((0 + 1) < r40) goto label_0x35f704;
    r52 = DYMsg(@[@"conditions", @"information"], @selector(countByEnumeratingWithState:objects:count:), &local_0x130, &local_0x370, 16);
    if (r52) goto label_0x35f6fc;

label_0x35f7f8: ;
    r53 = DYMsg(v8[0], @selector(objectForKey:), @"events");
    r54 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r55 = DYCallSDK(objc_opt_isKindOfClass, r53, r54, @"events");
    if (!(r55 & 1)) goto label_0x35f884;
    r56 = DYMsg(r53, @selector(count));
    if (r56 <= 20) goto label_0x35f8ac;

label_0x35f830: ;
    goto label_0x35f85c;

label_0x35f83c: ;

label_0x35f840: ;

label_0x35f844: ;
    if ((0 + 1) < r7) goto label_0x35f41c;
    goto label_0x35f9e4;

label_0x35f858: ;
    if (!0) goto label_0x35f844;
    r57 = DYMsg(v8[0], @selector(copy));
    r58 = DYMsg(r1[0x10], @selector(addObject:), r57);
    goto label_0x35f840;

label_0x35f884: ;
    goto label_0x35f834;

label_0x35f890: ;
    goto label_0x35f85c;

label_0x35f89c: ;
    goto label_0x35f834;
    r59 = DYMsg(r53, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x270, 16);
    if (!r59) goto label_0x35f9c8;

label_0x35f8d4: ;

label_0x35f8d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x35f8e8;
    r60 = DYCallSDK(objc_enumerationMutation, r53);

label_0x35f8e8: ;
    r61 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r62 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r61);
    if (!(r62 & 1)) goto label_0x35f9dc;
    r63 = DYMsg(v8[0], @selector(objectForKey:), @"time");
    r64 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r65 = DYCallSDK(objc_opt_isKindOfClass, r63, r64, @"time");
    if (!(r65 & 1)) goto label_0x35f9d8;
    r66 = DYMsg(v8[0], @selector(objectForKey:), @"time");
    r67 = DYMsg(r66, @selector(doubleValue));
    if (@selector(iconOnlyMode) > 9218868437227405311) goto label_0x35f9d4;
    r68 = DYMsg(v8[0], @selector(objectForKey:), @"stage");
    r69 = DYMsg(objc_getClass("NSString"), @selector(class));
    r70 = DYCallSDK(objc_opt_isKindOfClass, r68, r69, @"stage");
    if (!(r70 & 1)) goto label_0x35f9d0;
    r71 = DYMsg(v8[0], @selector(objectForKey:), @"message");
    r72 = DYMsg(objc_getClass("NSString"), @selector(class));
    r73 = DYCallSDK(objc_opt_isKindOfClass, r71, r72, @"message");
    if (!(r73 & 1)) goto label_0x35f9dc;
    if ((0 + 1) < r59) goto label_0x35f8d8;
    r74 = DYMsg(r53, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x270, 16);
    if (r74) goto label_0x35f8d4;

label_0x35f9c8: ;
    goto label_0x35f8a4;

label_0x35f9dc: ;
    goto label_0x35f8a4;

label_0x35f9e4: ;
    r75 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1f0, 16);
    if (r75) goto label_0x35f418;

label_0x35f9f8: ;
    if (stack_chk_guard != v8) goto label_0x35fa20;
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
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, observe, r1, observe, roomTitle);
    if (!(r2 & 1)) goto label_0x35fc18;
    r3 = DYMsg(observe, @selector(objectForKey:), @"accountID");
    r4 = hook_or_fn_0x36030c(r3, 96, @"accountID", roomTitle);
    r5 = DYMsg(observe, @selector(objectForKey:), @"roomID");
    r6 = hook_or_fn_0x36030c(r5, 96, @"roomID", roomTitle);
    r7 = DYMsg(observe, @selector(objectForKey:), @"activityID");
    r8 = hook_or_fn_0x36030c(r7, 96, @"activityID", roomTitle);
    r9 = DYMsg(r4, @selector(length));
    if (!r9) goto label_0x35fc20;
    r10 = DYMsg(r6, @selector(length));
    if (!r10) goto label_0x35fc20;
    r11 = DYMsg(r8, @selector(length));
    if (stack_chk_guard > 9218868437227405311) goto label_0x35fc24;
    if (!r11) goto label_0x35fc24;
    r12 = DYMsg(observe, @selector(objectForKey:), @"detail");
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"detail", roomTitle);
    if (!(r14 & 1)) goto label_0x35fc20;
    r15 = DYMsg(observe, @selector(objectForKey:), @"status");
    r16 = hook_or_fn_0x36030c(r15, 64, @"status", roomTitle);
    r17 = DYMsg(r16, @selector(isEqual:), @"paused");
    if ((r17 & 1)) goto label_0x35fc50;
    r18 = DYMsg(r16, @selector(length));
    if (!r18) goto label_0x35fc50;
    r19 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@/%@/%@");
    r20 = DYMsg(self[0x10], @selector(count));
    if (0 >= r20) goto label_0x35fc64;
    r21 = DYMsg(self[0x10], @selector(objectAtIndex:), 0);
    r22 = DYMsg(r21, @selector(objectForKey:), @"key");
    r23 = DYMsg(r22, @selector(isEqual:), r19);
    if ((r23 & 1)) goto label_0x35fc58;
    goto label_0x35fbc0;

label_0x35fc18: ;
    goto label_0x35fc30;

label_0x35fc20: ;
    if (stack_chk_guard != v8) goto label_0x36018c;
    return 0;

label_0x35fc50: ;
    goto label_0x360184;

label_0x35fc58: ;
    if ((0 + 1) != 9223372036854775807) goto label_0x35fc74;

label_0x35fc64: ;
    goto label_0x35fc90;

label_0x35fc74: ;
    r24 = DYMsg(self[0x10], @selector(objectAtIndex:), 9223372036854775807);

label_0x35fc90: ;
    r25 = hook_or_fn_0x360394(observe);
    r26 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithDictionary:), r25);
    r27 = DYMsg(r26, @selector(removeObjectForKey:), @"countdown");
    r28 = hook_or_fn_0x36030c(roomTitle, 256, @"countdown");
    r29 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xa0), (v29 - 0xd0), 6);
    r30 = DYMsg(r26, @selector(addEntriesFromDictionary:), r29);
    r31 = DYMsg(r26, @selector(copy));
    r32 = DYMsg(r24, @selector(objectForKey:), @"confirmed");
    r33 = DYMsg(r32, @selector(boolValue));
    if (!r33) goto label_0x35fda0;
    r34 = DYMsg(r26, @selector(setObject:forKey:), kCFBooleanTrue, @"confirmed");

label_0x35fda0: ;
    if (!r24) goto label_0x35fdc8;
    r35 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionaryWithDictionary:), r24);
    goto label_0x35fdcc;

label_0x35fdc8: ;
    r36 = DYMsg(@[@"created", @"updated", @"events"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x130, 16);
    if (!r36) goto label_0x35fe30;

label_0x35fdf8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x35fe08;
    r37 = DYCallSDK(objc_enumerationMutation, @[@"created", @"updated", @"events"]);

label_0x35fe08: ;
    r38 = DYMsg(0, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r36) goto label_0x35fdfc;
    r39 = DYMsg(@[@"created", @"updated", @"events"], @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x130, 16);
    if (r39) goto label_0x35fdf8;

label_0x35fe30: ;
    r40 = DYMsg(0, @selector(isEqual:), r26);
    if (!(r40 & 1)) goto label_0x35fe4c;
    goto label_0x35fe74;

label_0x35fe4c: ;
    r41 = DYMsg(self[0x18], @selector(objectForKey:), r19);
    r42 = DYMsg(r41, @selector(isEqual:), r31);

label_0x35fe74: ;
    r43 = DYMsg(self[0x18], @selector(count));
    if (r43 < 0x200) goto label_0x35feb0;
    r44 = DYMsg(self[0x18], @selector(objectForKey:), r19);
    if (r44) goto label_0x35feb0;
    r45 = DYMsg(self[0x18], @selector(removeAllObjects));

label_0x35feb0: ;
    r46 = DYMsg(self[0x18], @selector(setObject:forKey:), r31, r19);
    if ((r42 & 1)) goto label_0x360168;
    r47 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r48 = DYMsg(r24, @selector(objectForKey:), @"events");
    r49 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, r48, r49, @"events", r19);
    if (!(r50 & 1)) goto label_0x35ff20;
    r51 = DYMsg(r47, @selector(addObjectsFromArray:), r48);

label_0x35ff20: ;
    r52 = DYMsg(r26, @selector(objectForKey:), @"message");
    r53 = DYMsg(r24, @selector(objectForKey:), @"stage");
    r54 = DYMsg(r53, @selector(isEqual:), r16);
    if (!(r54 & 1)) goto label_0x35ff9c;
    r55 = DYMsg(r24, @selector(objectForKey:), @"message");
    r56 = DYMsg(r55, @selector(isEqual:), r52);
    if (!(r56 & 1)) goto label_0x35ffa0;
    goto label_0x360010;

label_0x35ffa0: ;
    r57 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r58 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x118, &local_0x100, 3);
    r59 = DYMsg(r47, @selector(addObject:), r58);

label_0x360010: ;
    r60 = DYMsg(r47, @selector(count));
    if (r60 < 21) goto label_0x36002c;
    r61 = DYMsg(r47, @selector(removeObjectAtIndex:), 0);
    goto label_0x360014;

label_0x36002c: ;
    r62 = DYMsg(r24, @selector(objectForKey:), @"created");
    if (r62) goto label_0x360068;
    r63 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);

label_0x360068: ;
    r64 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r65 = DYMsg(r47, @selector(copy));
    r66 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xe8, &local_0xd0, 3);
    r67 = DYMsg(r26, @selector(addEntriesFromDictionary:), r66);
    if (r62) goto label_0x3600e8;
    if ((0 & 1)) goto label_0x360100;
    r68 = DYMsg(self[0x10], @selector(removeObjectAtIndex:), 9223372036854775807);

label_0x360100: ;
    r69 = DYMsg(r26, @selector(copy));
    r70 = DYMsg(self[0x10], @selector(insertObject:atIndex:), r69, 0);
    r71 = DYMsg(self[0x10], @selector(count));
    if (r71 < 0xc9) goto label_0x360134;
    r72 = DYMsg(self[0x10], @selector(removeLastObject));
    goto label_0x36011c;

label_0x360134: ;
    r73 = DYMsg(v0, @selector(copy));
    r74 = DYMsg(self[0x10], @selector(setObject:forKey:), r73, @"superLucky.records");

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
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r2 = DYMsg(self[0x10], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r2) goto label_0x360218;

label_0x3601cc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3601dc;
    r3 = DYCallSDK(objc_enumerationMutation, self[0x10]);
    r4 = DYMsg((*DYVal(v8))[0], @selector(objectForKey:), @"account");
    r5 = DYMsg(r4, @selector(isEqual:), recordsForAccount);
    if (!r5) goto label_0x360204;
    r6 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x3601d0;
    r7 = DYMsg(self[0x10], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r7) goto label_0x3601cc;
    r8 = DYMsg(r1, @selector(copy));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x36023c;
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
    r1 = DYMsg(self[0x10], @selector(count));

label_0x36026c: ;
    if (r1 <= 0) goto label_0x3602c0;
    r2 = DYMsg(self[0x10], @selector(objectAtIndex:), (r1 - 1));
    r3 = DYMsg(r2, @selector(objectForKey:), @"account");
    r4 = DYMsg(r3, @selector(isEqual:), clearAccount);
    if (!r4) goto label_0x36026c;
    r5 = DYMsg(self[0x10], @selector(removeObjectAtIndex:), (r1 - 1));
    goto label_0x36026c;

label_0x3602c0: ;
    r6 = DYMsg(v0, @selector(copy));
    r7 = DYMsg((r1 - 1), @selector(setObject:forKey:), r6, @"superLucky.records");
    return;
}


@end
