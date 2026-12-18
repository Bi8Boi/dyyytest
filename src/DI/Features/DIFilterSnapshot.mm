// ============================================================================
//  DIFilterSnapshot.mm
//  Subsystem : DI / Features
//  Hierarchy : DIFilterSnapshot : NSObject
//  Layout    : Binary Class @ 0x8864e8 | Instance Size: 48 bytes
//  Members   : 11 ivars, 11 properties, 23 methods, 49 helper/hook funcs
//  Pref Keys : DYInsFilterAd, DYInsFilterAuthors, DYInsFilterKeywords, DYInsFilterLive, DYInsFilterLongVideo, DYInsFilterLowDigg, DYInsFilterPaid, DYInsFilterPhoto (+2 more)
//  Class Refs: AWEFeedTableViewController, AWESearchRequestManager, NSArray, NSCharacterSet, NSDictionary, NSError, NSJSONSerialization, NSMutableArray (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x30dd20..0x30ddac] // Refs: NSError
DYVal hook_or_fn_0x30dd20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSError"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x30dd4c;
    r3 = hook_or_fn_0x30da50(arg0, r1, arg2, arg3);
    if (!r3) goto label_0x30dd60;

label_0x30dd4c: ;
    return 0;

label_0x30dd60: ;
    r4 = DYMsg(arg0, @selector(domain));
    r5 = DYMsg(r4, @selector(isEqual:), @"DY778Radar");
    if (!r5) goto label_0x30dd90;
    r6 = DYMsg(arg0, @selector(code));
    if (r6 != 0x198) goto label_0x30dd98;

label_0x30dd90: ;
    goto label_0x30dda4;
    r7 = DYMsg(arg0, @selector(code));
    goto label_0x30dd50;

label_0x30dd50: ;
label_0x30dd98: ;
label_0x30dda4: ;
    return (DYVal)DYVal();
}

// [0x30ddac..0x30dfd4] // Refs: AWESearchRequestManager, NSDictionary, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x30ddac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x70, local_0x8;
    DYVal stack_chk_guard, v0, v30;
    r1 = hook_or_fn_0x31301c(DYCallSDK(NSClassFromString, @"AWESearchRequestManager"), @"shareInstance", NSArray0__struct, v30);
    r2 = hook_or_fn_0x31301c(r1, @"searchPublicParams", NSArray0__struct, v30);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, NSArray0__struct, v30);
    if (!(r4 & 1)) goto label_0x30de34;
    r5 = DYMsg(r2, @selector(mutableCopy));
    goto label_0x30de48;

label_0x30de34: ;
    r6 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));

label_0x30de48: ;
    r7 = DYMsg(v0, @selector(removeObjectForKey:), @"search_channel");
    r8 = DYMsg(v0, @selector(removeObjectForKey:), @"search_id");
    r9 = DYMsg(arg1, @selector(longLongValue));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r9 == 0));
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x70, &local_0x8, 13);
    r12 = DYMsg(v0, @selector(addEntriesFromDictionary:), r11);
    r13 = DYMsg(arg2, @selector(length));
    if (!r13) goto label_0x30dfa8;
    r14 = DYMsg(arg2, @selector(length));
    if (r14 > 0x100) goto label_0x30dfa8;
    r15 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), arg2, @"search_id");
    if (stack_chk_guard != @"need_filter_settings") goto label_0x30dfd0;
    return v0;

label_0x30dfd0: ;

label_0x30dfa8: ;
    return (DYVal)DYVal();
}

// [0x30dfd4..0x30e288] // Refs: NSDictionary, NSNumber
DYVal hook_or_fn_0x30dfd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = hook_or_fn_0x312bd4(arg0, @"data", arg2, arg3);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    r4 = hook_or_fn_0x312bd4(arg0, @"business_config", arg2, arg3);
    if (!r4) goto label_0x30e054;
    goto label_0x30e07c;

label_0x30e054: ;
    r5 = hook_or_fn_0x312bd4(r4, @"business_config");
    r6 = hook_or_fn_0x312ca0(((r5 == 0) ? DYVal(r4 ) : DYVal(r5)), @[@"next_page", @"nextPage"]);
    r7 = hook_or_fn_0x312ca0(r6, @[@"cursor", @"offset"]);
    r8 = hook_or_fn_0x312dd4(r7, @[@"cursor", @"offset"]);
    if (!r8) goto label_0x30e0dc;
    goto label_0x30e118;

label_0x30e0dc: ;
    r9 = hook_or_fn_0x312ca0(((r5 == 0) ? DYVal(r4 ) : DYVal(r5)), @[@"cursor", @"offset"]);
    r10 = hook_or_fn_0x312dd4(r9, @[@"cursor", @"offset"]);
    r11 = hook_or_fn_0x312ca0(((r5 == 0) ? DYVal(r4 ) : DYVal(r5)), @[@"has_more", @"hasMore"]);
    r12 = hook_or_fn_0x312dd4(r11, @[@"has_more", @"hasMore"]);
    r13 = hook_or_fn_0x312ca0(((r5 == 0) ? DYVal(r4 ) : DYVal(r5)), @[@"search_id", @"searchID"]);
    if (r13) goto label_0x30e1b4;
    r14 = hook_or_fn_0x312bd4(arg0, @"log_pb");
    r15 = hook_or_fn_0x312bd4(r14, @"impr_id");

label_0x30e1b4: ;
    r16 = hook_or_fn_0x312d38(r15);
    if (r13) goto label_0x30e1d4;
    r17 = DYMsg(((r12 == 0) ? DYVal(0x801e70 ) : DYVal(r12)), @selector(boolValue));
    r18 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r17);
    r19 = DYMsg(r16, @selector(length));
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    if (stack_chk_guard != stack_chk_guard) goto label_0x30e284;
    return r20;

label_0x30e284: ;

label_0x30e07c: ;
label_0x30e118: ;
label_0x30e1d4: ;
    return (DYVal)DYVal();
}

// [0x30e288..0x30e2f8] // Refs: NSString
DYVal hook_or_fn_0x30e288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x30e2cc;
    r3 = DYMsg(arg0, @selector(length));
    if (r3 < 4) goto label_0x30e2cc;
    r4 = DYMsg(arg0, @selector(length));
    if (r4 > 24) goto label_0x30e2cc;
    r5 = DYMsg(arg0, @selector(hasPrefix:), @"0");
    if (!(r5 & 1)) goto label_0x30e2e0;

label_0x30e2cc: ;
    return 0;

label_0x30e2e0: ;
    r6 = hook_or_fn_0x30e2f8(arg0, @"0123456789");
    goto label_0x30e2d0;

label_0x30e2d0: ;
    return (DYVal)DYVal();
}

// [0x30e2f8..0x30e360] // Refs: NSCharacterSet
DYVal hook_or_fn_0x30e2f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), arg1);
    r2 = DYMsg(r1, @selector(invertedSet));
    r3 = DYMsg(arg0, @selector(rangeOfCharacterFromSet:), r2);
    return (r3 == 9223372036854775807);
}

// [0x30e360..0x30e3f4] // Refs: NSString
DYVal hook_or_fn_0x30e360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x30e3d4;
    r3 = DYMsg(arg0, @selector(length));
    if (r3 < 20) goto label_0x30e3d4;
    r4 = DYMsg(arg0, @selector(length));
    if (r4 > 0x100) goto label_0x30e3d4;
    r5 = DYMsg(arg0, @selector(lowercaseString));
    r6 = DYMsg(r5, @selector(hasPrefix:), @"ms4w");
    if (!r6) goto label_0x30e3e8;
    r7 = hook_or_fn_0x30e2f8(arg0, @"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_-=", @"ms4w", arg3);
    goto label_0x30e3ec;

label_0x30e3d4: ;
    return 0;

label_0x30e3e8: ;
    goto label_0x30e3d8;

label_0x30e3d8: ;
label_0x30e3ec: ;
    return (DYVal)DYVal();
}

// [0x30e3f4..0x30e62c] // Refs: NSURLComponents
DYVal hook_or_fn_0x30e3f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x30e430;
    r1 = DYMsg(arg0, @selector(absoluteString));
    r2 = DYMsg(r1, @selector(length));
    if (r2 <= 0x1000) goto label_0x30e438;

label_0x30e430: ;
    goto label_0x30e504;

label_0x30e438: ;
    r3 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithURL:resolvingAgainstBaseURL:), arg0, 0);
    r4 = DYMsg(r3, @selector(scheme));
    r5 = DYMsg(r4, @selector(lowercaseString));
    r6 = DYMsg(r3, @selector(host));
    r7 = DYMsg(r6, @selector(lowercaseString));
    r8 = DYMsg(r5, @selector(isEqual:), @"http");
    if ((r8 & 1)) goto label_0x30e4b8;
    r9 = DYMsg(r5, @selector(isEqual:), @"https");
    if (!r9) goto label_0x30e4f4;
    r10 = DYMsg(r7, @selector(length));
    if (!r10) goto label_0x30e4f4;
    r11 = DYMsg(r3, @selector(user));
    if (!r11) goto label_0x30e4dc;
    goto label_0x30e4f4;

label_0x30e4dc: ;
    r12 = DYMsg(r3, @selector(password));
    if (!r12) goto label_0x30e51c;

label_0x30e4f4: ;
    if (stack_chk_guard != v8) goto label_0x30e628;
    return 0;

label_0x30e51c: ;
    r13 = DYMsg(r3, @selector(port));
    if (!r13) goto label_0x30e58c;
    r14 = DYMsg(r5, @selector(isEqual:), @"https");
    r15 = DYMsg(r3, @selector(port));
    if (!(r14 & 1)) goto label_0x30e574;
    r16 = DYMsg(r15, @selector(isEqual:), @(9007199261256542));
    if (!r16) goto label_0x30e4f4;
    goto label_0x30e58c;

label_0x30e574: ;
    r17 = DYMsg(r15, @selector(isEqual:), 0x801ed0);
    if (!(r17 & 1)) goto label_0x30e4f4;
    r18 = DYMsg(@[@"douyin.com", @"iesdouyin.com", @"amemv.com"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r18) goto label_0x30e4f4;

label_0x30e5b0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x30e5c8;
    r19 = DYCallSDK(objc_enumerationMutation, @[@"douyin.com", @"iesdouyin.com", @"amemv.com"]);

label_0x30e5c8: ;
    r20 = DYMsg(r7, @selector(isEqual:), v8[0]);
    if ((r20 & 1)) goto label_0x30e620;
    r21 = DYMsg(@".", @selector(stringByAppendingString:), v8[0]);
    r22 = DYMsg(r7, @selector(hasSuffix:), r21);
    if ((r22 & 1)) goto label_0x30e620;
    if ((0 + 1) < r18) goto label_0x30e5b4;
    r23 = DYMsg(@[@"douyin.com", @"iesdouyin.com", @"amemv.com"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r23) goto label_0x30e5b0;
    goto label_0x30e4f4;

label_0x30e620: ;
    goto label_0x30e4f8;

label_0x30e628: ;

label_0x30e4b8: ;
label_0x30e4f8: ;
label_0x30e504: ;
label_0x30e58c: ;
label_0x30e5b4: ;
    return (DYVal)DYVal();
}

// [0x30e62c..0x30e968] // Refs: NSMutableDictionary, NSURLComponents
DYVal hook_or_fn_0x30e62c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x30e3f4(arg0, arg1, v30, arg3);
    if (!(r1 & 1)) goto label_0x30e7b4;
    r2 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithURL:resolvingAgainstBaseURL:), arg0, 0);
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r4 = DYMsg(r2, @selector(path));
    r5 = DYMsg(r4, @selector(componentsSeparatedByString:), @"/");
    r6 = DYMsg(r5, @selector(containsObject:), @"video");
    if ((r6 & 1)) goto label_0x30e6f0;
    r7 = DYMsg(r5, @selector(containsObject:), @"note");
    if ((r7 & 1)) goto label_0x30e6f0;
    r8 = DYMsg(r5, @selector(containsObject:), @"share_item");
    if (!r8) goto label_0x30e95c;

label_0x30e6f0: ;

label_0x30e6f4: ;

label_0x30e710: ;
    if (!(0 & 1)) goto label_0x30e7dc;
    r9 = DYMsg(r5, @selector(count));
    if (0 >= r9) goto label_0x30e7dc;
    r10 = DYMsg(r5, @selector(objectAtIndexedSubscript:), 0);
    r11 = DYMsg(r10, @selector(isEqual:), @"user");
    if (!r11) goto label_0x30e7ac;
    r12 = DYMsg(r5, @selector(count));
    if ((0 + 1) >= r12) goto label_0x30e770;
    r13 = DYMsg(r5, @selector(objectAtIndexedSubscript:), (0 + 1));

label_0x30e770: ;
    r14 = DYMsg(r13, @selector(lowercaseString));
    r15 = DYMsg(r14, @selector(hasPrefix:), @"ms4w");
    r16 = hook_or_fn_0x30e968(r3, ((r15 != 0) ? DYVal(@"secUID" ) : DYVal(@"uid")), r13);
    goto label_0x30e710;

label_0x30e7ac: ;
    goto label_0x30e710;

label_0x30e7b4: ;
    r17 = hook_or_fn_0x313cb0(400, @"请使用抖音主页的官方分享链接。");
    g_data_0x75fac8 = r17;
    goto label_0x30e944;

label_0x30e7dc: ;
    r18 = DYMsg(r2, @selector(queryItems));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r19) goto label_0x30e8ec;

label_0x30e81c: ;

label_0x30e820: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x30e830;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x30e830: ;
    r21 = DYMsg(v8[0], @selector(name));
    r22 = DYMsg(@[@"uid", @"user_id"], @selector(containsObject:), r21);
    if (!r22) goto label_0x30e860;
    goto label_0x30e8a0;

label_0x30e860: ;
    r23 = DYMsg(v8[0], @selector(name));
    r24 = DYMsg(@[@"sec_uid", @"sec_user_id", @"secUserId", @"secUid"], @selector(containsObject:), r23);
    if (!r24) goto label_0x30e8d4;

label_0x30e8a0: ;
    r25 = DYMsg(v8[0], @selector(value));
    r26 = hook_or_fn_0x30e968(r3, @"secUID", ((r25 == 0) ? DYVal(@"" ) : DYVal(r25)));
    if ((0 + 1) < r19) goto label_0x30e820;
    r27 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r27) goto label_0x30e81c;
    if (!(1 & 1)) goto label_0x30e908;
    goto label_0x30e938;

label_0x30e908: ;
    r28 = hook_or_fn_0x313cb0(400, @"链接中的用户标识无效或不一致，请重新复制对方主页链接。");
    *v8 = r28;
    if (stack_chk_guard != v8) goto label_0x30e964;
    return 0;

label_0x30e95c: ;
    goto label_0x30e6f4;

label_0x30e964: ;

label_0x30e8d4: ;
label_0x30e8ec: ;
label_0x30e938: ;
label_0x30e944: ;
    return (DYVal)DYVal();
}

// [0x30e968..0x30ea14]
DYVal hook_or_fn_0x30e968(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg1, @selector(isEqual:), @"uid");
    if (!r1) goto label_0x30e9a4;
    r2 = hook_or_fn_0x30e288(arg2, arg1, @"uid", arg3);
    if ((r2 & 1)) goto label_0x30e9b0;
    goto label_0x30e9f8;

label_0x30e9a4: ;
    r3 = hook_or_fn_0x30e360(arg2);
    if (!r3) goto label_0x30e9f8;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), arg1);
    if (!r4) goto label_0x30e9e8;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), arg1);
    r6 = DYMsg(r5, @selector(isEqual:), arg2);
    if (!r6) goto label_0x30e9f8;
    r7 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), arg2, arg1);
    goto label_0x30e9fc;

label_0x30e9f8: ;
    return 0;

label_0x30e9b0: ;
label_0x30e9e8: ;
label_0x30e9fc: ;
    return (DYVal)DYVal();
}

// [0x30ea14..0x30eb58] // Refs: NSArray, NSString
DYVal hook_or_fn_0x30ea14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"handle");
    r2 = hook_or_fn_0x312d38(r1, arg1, @"handle", arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x30ea70;
    r4 = DYMsg(r2, @selector(caseInsensitiveCompare:), arg1);
    if (!r4) goto label_0x30eb20;

label_0x30ea70: ;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"lookupHandles");
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"lookupHandles");
    if (!(r7 & 1)) goto label_0x30eb18;
    r8 = DYMsg(r5, @selector(count));
    if (r8 > 16) goto label_0x30eb18;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r9) goto label_0x30eb2c;

label_0x30eabc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x30eacc;
    r10 = DYCallSDK(objc_enumerationMutation, r5);
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r11);
    if (!(r12 & 1)) goto label_0x30eb00;
    r13 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (!r13) goto label_0x30eb00;
    r14 = DYMsg((*DYVal(v8))[0], @selector(length));
    if (r14 > 64) goto label_0x30eb00;
    r15 = DYMsg((*DYVal(v8))[0], @selector(caseInsensitiveCompare:), arg1);
    if (!r15) goto label_0x30eb28;
    if ((0 + 1) < r9) goto label_0x30eac0;
    r16 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r16) goto label_0x30eabc;
    goto label_0x30eb2c;

label_0x30eb18: ;
    goto label_0x30eb30;

label_0x30eb20: ;
    goto label_0x30eb34;

label_0x30eb28: ;
    if (stack_chk_guard != v8) goto label_0x30eb54;
    return 1;

label_0x30eb54: ;

label_0x30eac0: ;
label_0x30eacc: ;
label_0x30eb00: ;
label_0x30eb2c: ;
label_0x30eb30: ;
label_0x30eb34: ;
    return (DYVal)DYVal();
}

// [0x30eb58..0x30ed04] // Refs: NSDictionary, NSMutableDictionary, NSMutableSet, NSNumber
DYVal hook_or_fn_0x30eb58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x18, local_0x28;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x30ed04(arg0, arg1, arg2, v30);
    if (!r1) goto label_0x30eba4;
    *arg2 = r1;
    goto label_0x30ece0;

label_0x30eba4: ;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r3 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r4 = hook_or_fn_0x30eed4(arg0, arg1, r2, r3);
    if ((0 & 1)) goto label_0x30ec14;
    r5 = DYMsg(r2, @selector(count));
    if (r5 < 2) goto label_0x30ec4c;
    r6 = DYMsg(r2, @selector(count));
    r7 = hook_or_fn_0x313cb0(((r6 > 1) ? DYVal(409 ) : DYVal(502)), @"搜索资料不完整或存在冲突，请改用用户 UID 或主页分享链接核对。", r2, r3);
    *arg2 = r7;
    goto label_0x30ecd8;

label_0x30ec4c: ;
    r8 = DYMsg(r2, @selector(allValues));
    r9 = DYMsg(r8, @selector(firstObject));
    r10 = DYMsg(r3, @selector(count));
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r10);
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x28, &local_0x18, 2);
    if (stack_chk_guard != stack_chk_guard) goto label_0x30ed00;
    return r12;

label_0x30ed00: ;

label_0x30ec14: ;
label_0x30ecd8: ;
label_0x30ece0: ;
    return (DYVal)DYVal();
}

// [0x30ed04..0x30eed4] // Refs: NSArray, NSNumber
DYVal hook_or_fn_0x30ed04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x10, local_0x50, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x312bd4(arg0, @"users", arg2, arg3);
    r2 = hook_or_fn_0x312bd4(arg0, @"data", arg2, arg3);
    r3 = hook_or_fn_0x312bd4(r1, @"data", arg2, arg3);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 4);
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (!r5) goto label_0x30eeac;

label_0x30ede0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x30edf0;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x312ca0((*DYVal(v8))[0], @[@"status_code", @"statusCode"]);
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x30ee28;
    if (r7) goto label_0x30ee40;
    goto label_0x30ee54;

label_0x30ee28: ;
    r10 = hook_or_fn_0x312dd4(r7);
    if (!r7) goto label_0x30ee54;

label_0x30ee40: ;
    if (!r10) goto label_0x30ee5c;
    r11 = DYMsg(r10, @selector(longLongValue));
    if (!r11) goto label_0x30ee54;
    r12 = DYMsg(r10, @selector(integerValue));
    goto label_0x30ee60;

label_0x30ee54: ;
    goto label_0x30ee7c;

label_0x30ee5c: ;

label_0x30ee60: ;
    r13 = hook_or_fn_0x313cb0(@"搜索或资料接口未成功返回，本次结果已忽略。");
    if (!0) goto label_0x30eea4;
    if ((0 + 1) < r5) goto label_0x30ede4;
    r14 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (r14) goto label_0x30ede0;

label_0x30eea4: ;
    goto label_0x30eeb0;

label_0x30eeac: ;
    if (stack_chk_guard != v8) goto label_0x30eed0;
    return 0;

label_0x30eed0: ;

label_0x30ede4: ;
label_0x30edf0: ;
label_0x30ee7c: ;
label_0x30eeb0: ;
    return (DYVal)DYVal();
}

// [0x30eed4..0x30f318] // Refs: NSArray, NSJSONSerialization, NSNull, NSString
DYVal hook_or_fn_0x30eed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v4, v5, v7, v8;
    if (!arg0) goto label_0x30efec;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x30efec;
    if (v4 > 12) goto label_0x30efe8;
    if (!(*DYVal(v5))) goto label_0x30efe8;
    *v5 = ((*DYVal(v5)) - 1);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x30f010;
    r4 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r4) goto label_0x30efd8;

label_0x30ef84: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x30ef94;
    r5 = DYCallSDK(objc_enumerationMutation, arg0);
    r6 = hook_or_fn_0x30eed4((*DYVal(v8))[0], arg1, arg2, arg3);
    if (((*DYVal(v7)) & 1)) goto label_0x30efd8;
    if ((0 + 1) < r4) goto label_0x30ef88;
    r7 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r7) goto label_0x30ef84;
    goto label_0x30efec;
    *v7 = 1;
    if (stack_chk_guard != 1) goto label_0x30f314;
    return arg0;

label_0x30f010: ;
    r8 = hook_or_fn_0x30f318(arg0);
    if (!r8) goto label_0x30f1a4;
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"uid");
    r10 = DYMsg(arg3, @selector(addObject:), r9);
    r11 = hook_or_fn_0x30ea14(r8, arg1, r9);
    if (!r11) goto label_0x30f1a4;
    r12 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"uid");
    r13 = DYMsg(arg2, @selector(objectForKeyedSubscript:), r12);
    r14 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"secUID");
    r15 = hook_or_fn_0x312d38(r14, arg1, @"secUID");
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x30f158;
    r17 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"secUID");
    r18 = hook_or_fn_0x312d38(r17, arg1, @"secUID");
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x30f164;
    r20 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"secUID");
    r21 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"secUID");
    r22 = DYMsg(r20, @selector(isEqual:), r21);
    if ((r22 & 1)) goto label_0x30f178;
    *v7 = 1;
    goto label_0x30f178;
    goto label_0x30f178;
    r23 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"uid");
    r24 = DYMsg(arg2, @selector(setObject:forKeyedSubscript:), r8, r23);

label_0x30f1a4: ;
    r25 = DYMsg(@[@"user_list", @"userList", @"users", @"userArray", @"user_info", @"userInfo", @"user", @"data", @"items", @"leafModels", @"dynamicPatch", @"dynamic_patch", /* +5 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (!r25) goto label_0x30f30c;

label_0x30f1cc: ;

label_0x30f1d0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x30f1e8;
    r26 = DYCallSDK(objc_enumerationMutation, @[@"user_list", @"userList", @"users", @"userArray", @"user_info", @"userInfo", @"user", @"data", @"items", @"leafModels", @"dynamicPatch", @"dynamic_patch", /* +5 more */]);

label_0x30f1e8: ;
    r27 = hook_or_fn_0x312bd4(arg0, v8[0]);
    r28 = DYMsg(objc_getClass("NSString"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x30f2a0;
    r30 = DYMsg(@[@"rawData", @"sourceRawData", @"raw_data"], @selector(containsObject:), v8[0]);
    if (!r30) goto label_0x30f2c8;
    r31 = DYMsg(r27, @selector(length));
    if (r31 > 0x40000) goto label_0x30f2f8;
    r32 = DYMsg(r27, @selector(dataUsingEncoding:), 4);
    r33 = DYMsg(r32, @selector(length));
    if (r33 > g_data_0x76b768) goto label_0x30f300;
    r34 = DYMsg(r32, @selector(length));
    g_data_0x76b768 = (g_data_0x76b768 - r34);
    r35 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r32, 0, 0);

label_0x30f2a0: ;
    r36 = hook_or_fn_0x30eed4(r35, arg1, arg2, arg3);
    if ((*DYVal(v7)) == 1) goto label_0x30f308;
    if ((0 + 1) < r25) goto label_0x30f1d0;
    r37 = DYMsg(@[@"user_list", @"userList", @"users", @"userArray", @"user_info", @"userInfo", @"user", @"data", @"items", @"leafModels", @"dynamicPatch", @"dynamic_patch", /* +5 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xd0, 16);
    if (r37) goto label_0x30f1cc;
    goto label_0x30f30c;
    *v7 = 1;
    goto label_0x30f308;
    *v7 = 1;
    goto label_0x30efec;

label_0x30f314: ;

label_0x30ef88: ;
label_0x30ef94: ;
label_0x30efd8: ;
label_0x30efe8: ;
label_0x30efec: ;
label_0x30f158: ;
label_0x30f164: ;
label_0x30f178: ;
label_0x30f2c8: ;
label_0x30f2f8: ;
label_0x30f300: ;
label_0x30f308: ;
label_0x30f30c: ;
    return (DYVal)DYVal();
}

// [0x30f318..0x30f548] // Refs: NSMutableOrderedSet, TKKSChatBackingState
DYVal hook_or_fn_0x30f318(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x20, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x312ca0(arg0, @[@"user", @"user_info", @"userInfo"], arg2, arg3);
    r2 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(orderedSet));
    r3 = DYMsg(@[@[@"handle", @"unique_id", @"uniqueIDForShow", @"uniqueID", @"userUniqueId", @"customID", /* +1 more */], @[@"short_id", @"shortID", @"shortId"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r3) goto label_0x30f4a8;

label_0x30f3a8: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x30f3c0;
    r4 = DYCallSDK(objc_enumerationMutation, @[@[@"handle", @"unique_id", @"uniqueIDForShow", @"uniqueID", @"userUniqueId", @"customID", /* +1 more */], @[@"short_id", @"shortID", @"shortId"]]);

label_0x30f3c0: ;
    r5 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (!r5) goto label_0x30f470;

label_0x30f3e8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x30f3f8;
    r6 = DYCallSDK(objc_enumerationMutation, v8[0]);

label_0x30f3f8: ;
    r7 = hook_or_fn_0x312bd4(((r1 == 0) ? DYVal(arg0 ) : DYVal(r1)), v8[0]);
    r8 = hook_or_fn_0x312d38(r7, v8[0]);
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x30f454;
    r10 = DYMsg(r8, @selector(isEqual:), @"0");
    if ((r10 & 1)) goto label_0x30f454;
    r11 = DYMsg(r8, @selector(length));
    if (r11 > 64) goto label_0x30f514;
    r12 = hook_or_fn_0x30e2f8(r8, @"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789._-", @"0");
    if (!r12) goto label_0x30f514;
    r13 = DYMsg(r2, @selector(addObject:), r8);
    if ((0 + 1) < r5) goto label_0x30f3ec;
    r14 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xa0, 16);
    if (r14) goto label_0x30f3e8;
    r15 = DYMsg(r2, @selector(count));
    if (r15) goto label_0x30f4a8;
    if (((0 + 1) + 1) < v8) goto label_0x30f3ac;
    r16 = DYMsg(@[@[@"handle", @"unique_id", @"uniqueIDForShow", @"uniqueID", @"userUniqueId", @"customID", /* +1 more */], @[@"short_id", @"shortID", @"shortId"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r16) goto label_0x30f3a8;
    r17 = hook_or_fn_0x313370(arg0, @"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789._-", &local_0x60, (v29 - 0xe0));
    r18 = DYMsg(r17, @selector(mutableCopy));
    r19 = DYMsg(r2, @selector(count));
    if (!r19) goto label_0x30f524;
    r20 = DYMsg(r2, @selector(firstObject));
    r21 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), r20, @"handle");
    r22 = DYMsg(r2, @selector(array));
    r23 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), r22, @"lookupHandles");
    goto label_0x30f520;
    if (stack_chk_guard != v8) goto label_0x30f544;
    return 0;

label_0x30f544: ;

label_0x30f3ac: ;
label_0x30f3ec: ;
label_0x30f454: ;
label_0x30f470: ;
label_0x30f4a8: ;
label_0x30f514: ;
label_0x30f520: ;
label_0x30f524: ;
    return (DYVal)DYVal();
}

// [0x30f548..0x30f7b8]
DYVal hook_or_fn_0x30f548(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    r1 = hook_or_fn_0x30ed04(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x312bd4(arg0, @"data", arg2, arg3);
    if (!r1) goto label_0x30f5b4;
    goto label_0x30f5c8;

label_0x30f5b4: ;
    r3 = hook_or_fn_0x30f318(((r2 == 0) ? DYVal(arg0 ) : DYVal(r2)));

label_0x30f5c8: ;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r5 = hook_or_fn_0x312d38(r4, @"uid");
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x30f604;
    goto label_0x30f640;
    r7 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"secUID");
    r8 = hook_or_fn_0x312d38(r7, @"secUID");
    r9 = DYMsg(r8, @selector(length));

label_0x30f640: ;
    r10 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r11 = hook_or_fn_0x312d38(r10, @"uid");
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x30f6b8;
    r13 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r14 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"uid");
    r15 = DYMsg(r13, @selector(isEqual:), r14);
    r16 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"secUID");
    r17 = hook_or_fn_0x312d38(r16, @"secUID");
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x30f72c;
    r19 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"secUID");
    r20 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"secUID");
    r21 = DYMsg(r19, @selector(isEqual:), r20);
    r22 = DYMsg(arg2, @selector(length));
    if (!r22) goto label_0x30f74c;
    r23 = hook_or_fn_0x30ea14(r3, arg2, r20);

label_0x30f74c: ;
    if (r1) goto label_0x30f770;
    if (((r9 != 0) & 1)) goto label_0x30f770;
    r24 = hook_or_fn_0x313cb0(502, @"主页资料与输入的账号不一致，请核对后重试。");

label_0x30f770: ;
    if (!r24) goto label_0x30f788;
    *arg3 = r24;
    goto label_0x30f790;

label_0x30f790: ;
    return r3;

label_0x30f604: ;
label_0x30f6b8: ;
label_0x30f72c: ;
label_0x30f788: ;
    return (DYVal)DYVal();
}

// [0x30fbec..0x30fc8c] // Refs: NSArray
DYVal hook_or_fn_0x30fbec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x88ea98)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x310b80(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(anyEnabled));
    if (!r3) goto label_0x30fc60;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r1, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x30fc60;
    r6 = hook_or_fn_0x311d88(r1, r2, arg2, arg3);
    if (!r6) goto label_0x30fc6c;
    r7 = DYMsg(r6, @selector(copy));
    goto label_0x30fc74;
    goto label_0x30fc78;
    return r1;

label_0x30fc60: ;
label_0x30fc6c: ;
label_0x30fc74: ;
label_0x30fc78: ;
    return (DYVal)DYVal();
}

// [0x30fc8c..0x30fd34] // Refs: NSArray
DYVal hook_or_fn_0x30fc8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x310b80(arg3, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x30fd10;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x30fd10;
    r5 = hook_or_fn_0x311d88(arg2, r1, 0, arg3);
    if (!r5) goto label_0x30fd10;
    r6 = DYMsg(r5, @selector(copy));
    r7 = (g_data_0x88eaa0)(arg0, arg1, r6, arg3);
    goto label_0x30fd20;

label_0x30fd10: ;
    return (g_data_0x88eaa0)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x30fd20: ;
    return (DYVal)DYVal();
}

// [0x30fd34..0x30fde0]
DYVal hook_or_fn_0x30fd34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x38, local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x310b80(arg2, arg1, arg2, v30);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!(r2 & 1)) goto label_0x30fdb4;
    *&local_0x38 = /* weak */ arg0;
    return (g_data_0x88eaa8)(arg0, arg1, &local_0x8, v30);
    goto label_0x30fdc4;

label_0x30fdb4: ;
    return (g_data_0x88eaa8)(arg0, arg1, arg2);
    return arg2;
    r3 = __Unwind_Resume(arg2, arg1, arg2);

label_0x30fdc4: ;
    return (DYVal)DYVal();
}

// [0x30fde0..0x30fe80] // Refs: NSArray
DYVal hook_or_fn_0x30fde0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x88eab8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x310b80(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(anyEnabled));
    if (!r3) goto label_0x30fe54;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r1, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x30fe54;
    r6 = hook_or_fn_0x311d88(r1, r2, arg2, arg3);
    if (!r6) goto label_0x30fe60;
    r7 = DYMsg(r6, @selector(copy));
    goto label_0x30fe68;
    goto label_0x30fe6c;
    return r1;

label_0x30fe54: ;
label_0x30fe60: ;
label_0x30fe68: ;
label_0x30fe6c: ;
    return (DYVal)DYVal();
}

// [0x30fe80..0x30ff20] // Refs: NSArray
DYVal hook_or_fn_0x30fe80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = (g_data_0x88eac8)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x310b80(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(anyEnabled));
    if (!r3) goto label_0x30fef4;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r1, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x30fef4;
    r6 = hook_or_fn_0x311d88(r1, r2, arg2, arg3);
    if (!r6) goto label_0x30ff00;
    r7 = DYMsg(r6, @selector(copy));
    goto label_0x30ff08;
    goto label_0x30ff0c;
    return r1;

label_0x30fef4: ;
label_0x30ff00: ;
label_0x30ff08: ;
label_0x30ff0c: ;
    return (DYVal)DYVal();
}

// [0x30ff20..0x30ffd8]
DYVal hook_or_fn_0x30ff20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x38, local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x310b80(arg2, arg1, arg2, v30);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x30ffac;
    r3 = hook_or_fn_0x311684(arg0, arg1, arg2, v30);
    if (!(r3 & 1)) goto label_0x30ffac;
    *&local_0x38 = /* weak */ arg0;
    return (g_data_0x88ead8)(arg0, arg1, &local_0x8, v30);
    goto label_0x30ffbc;

label_0x30ffac: ;
    return (g_data_0x88ead8)(arg0, arg1, arg2);
    return arg2;
    r4 = __Unwind_Resume(arg2, arg1, arg2);

label_0x30ffbc: ;
    return (DYVal)DYVal();
}

// [0x30ffd8..0x310090] // Refs: NSMutableArray
DYVal hook_or_fn_0x30ffd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if ((g_data_0x88be8c & 1)) goto label_0x310078;
    r1 = hook_or_fn_0x310b80(arg2, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x310074;
    r3 = hook_or_fn_0x311684(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x310074;
    g_data_0x88be8c = 1;
    r4 = hook_or_fn_0x311d80(arg2, r1, arg2, arg3);
    g_data_0x88be8c = 0;
    if (!r4) goto label_0x310074;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg2, r5, arg2, arg3);
    if (!(r6 & 1)) goto label_0x31005c;
    r7 = DYMsg(arg2, @selector(setArray:), r4);

label_0x31005c: ;
    return (g_data_0x88eae0)(arg0, arg1);
    goto label_0x310084;

label_0x310078: ;
    return (g_data_0x88eae0)(arg0, arg1, arg2);

label_0x310084: ;
    return arg2;

label_0x310074: ;
    return (DYVal)DYVal();
}

// [0x310090..0x310148] // Refs: NSMutableArray
DYVal hook_or_fn_0x310090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if ((g_data_0x88be8c & 1)) goto label_0x310130;
    r1 = hook_or_fn_0x310b80(arg2, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x31012c;
    r3 = hook_or_fn_0x311684(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x31012c;
    g_data_0x88be8c = 1;
    r4 = hook_or_fn_0x311d80(arg2, r1, arg2, arg3);
    g_data_0x88be8c = 0;
    if (!r4) goto label_0x31012c;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg2, r5, arg2, arg3);
    if (!(r6 & 1)) goto label_0x310114;
    r7 = DYMsg(arg2, @selector(setArray:), r4);

label_0x310114: ;
    return (g_data_0x88eae8)(arg0, arg1);
    goto label_0x31013c;

label_0x310130: ;
    return (g_data_0x88eae8)(arg0, arg1, arg2);

label_0x31013c: ;
    return arg2;

label_0x31012c: ;
    return (DYVal)DYVal();
}

// [0x310148..0x310208]
DYVal hook_or_fn_0x310148(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = (g_data_0x88eaf0)(arg0, arg1, arg2, arg3);
    if (!(g_data_0x88be8c & 1)) goto label_0x310180;
    return r1;

label_0x310180: ;
    r2 = hook_or_fn_0x310b80();
    r3 = DYMsg(r2, @selector(anyEnabled));
    if (!r3) goto label_0x3101fc;
    r4 = hook_or_fn_0x311684(arg0);
    if (!r4) goto label_0x3101fc;
    g_data_0x88be8c = 1;
    r5 = hook_or_fn_0x310f80(arg0, @selector(filteredDataSource));
    r6 = hook_or_fn_0x311d80(r5, r2);
    if (!r6) goto label_0x3101f0;
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setFilteredDataSource:));
    if (!(r7 & 1)) goto label_0x3101f0;
    r8 = DYMsg(arg0, @selector(setFilteredDataSource:), r6);

label_0x3101f0: ;
    g_data_0x88be8c = 0;

label_0x3101fc: ;
    return r2;
}

// [0x310208..0x3102d8] // Refs: NSArray
DYVal hook_or_fn_0x310208(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x310b80(arg3, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x3102b4;
    r3 = hook_or_fn_0x310ee4(arg0, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x3102b4;
    r4 = hook_or_fn_0x310f80(arg0, @selector(dataController), arg2, arg3);
    r5 = hook_or_fn_0x311c14(r4, @selector(dataController), arg2, arg3);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg2, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x3102b0;
    r8 = hook_or_fn_0x311d88(arg2, r1, 0, arg3);
    if (!r8) goto label_0x3102b0;
    r9 = DYMsg(r8, @selector(copy));
    r10 = (g_data_0x88eb00)(arg0, arg1, r9, arg3);
    goto label_0x3102c4;

label_0x3102b4: ;
    return (g_data_0x88eb00)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x3102b0: ;
label_0x3102c4: ;
    return (DYVal)DYVal();
}

// [0x3102d8..0x3103ac] // Refs: NSArray
DYVal hook_or_fn_0x3102d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x310b80(arg3, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x310380;
    r3 = hook_or_fn_0x310ee4(arg0, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x310380;
    r4 = hook_or_fn_0x310f80(arg0, @selector(dataController), arg2, arg3);
    r5 = hook_or_fn_0x311c14(r4, @selector(dataController), arg2, arg3);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg2, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x31037c;
    r8 = hook_or_fn_0x311d88(arg2, r1, 1, arg3);
    if (!r8) goto label_0x31037c;
    r9 = DYMsg(r8, @selector(copy));
    return (g_data_0x88eb08)(arg0, arg1, r9, arg3);
    goto label_0x310398;

label_0x310380: ;
    r10 = (g_data_0x88eb08)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x31037c: ;
label_0x310398: ;
    return (DYVal)DYVal();
}

// [0x3103ac..0x310480] // Refs: NSArray
DYVal hook_or_fn_0x3103ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = hook_or_fn_0x310b80(arg3, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x310454;
    r3 = hook_or_fn_0x310ee4(arg0, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x310454;
    r4 = hook_or_fn_0x310f80(arg0, @selector(dataController), arg2, arg3);
    r5 = hook_or_fn_0x311c14(r4, @selector(dataController), arg2, arg3);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg2, r6, arg2, arg3);
    if (!(r7 & 1)) goto label_0x310450;
    r8 = hook_or_fn_0x311d88(arg2, r1, 0, arg3);
    if (!r8) goto label_0x310450;
    r9 = DYMsg(r8, @selector(copy));
    return (g_data_0x88eb10)(arg0, arg1, r9, arg3);
    goto label_0x31046c;

label_0x310454: ;
    r10 = (g_data_0x88eb10)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x310450: ;
label_0x31046c: ;
    return (DYVal)DYVal();
}

// [0x310480..0x31052c] // Refs: NSArray
DYVal hook_or_fn_0x310480(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x310b80(arg2, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x310508;
    r3 = hook_or_fn_0x310ee4(arg0, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x310508;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg2, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x310508;
    r6 = hook_or_fn_0x311d88(arg2, r1, 0, arg3);
    if (!r6) goto label_0x310508;
    r7 = DYMsg(r6, @selector(copy));
    r8 = (g_data_0x88eb18)(arg0, arg1, r7, arg3);
    goto label_0x31051c;

label_0x310508: ;
    return (g_data_0x88eb18)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x31051c: ;
    return (DYVal)DYVal();
}

// [0x31052c..0x310594]
DYVal hook_or_fn_0x31052c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x310b80(arg3, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x310574;
    r3 = hook_or_fn_0x310ee4(arg0, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x310574;
    r4 = hook_or_fn_0x311fd0(arg3, r1, arg2, arg3);
    if ((r4 & 1)) goto label_0x310580;

label_0x310574: ;
    return (g_data_0x88eb20)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x310580: ;
    return (DYVal)DYVal();
}

// [0x310594..0x310608]
DYVal hook_or_fn_0x310594(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x310b80(arg3, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x3105e0;
    r3 = hook_or_fn_0x310ee4(arg0, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x3105e0;
    r4 = hook_or_fn_0x311fd0(arg3, r1, arg2, arg3);
    if ((r4 & 1)) goto label_0x3105f4;

label_0x3105e0: ;
    r5 = (g_data_0x88eb28)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x3105f4: ;
    return (DYVal)DYVal();
}

// [0x310608..0x31067c]
DYVal hook_or_fn_0x310608(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x310b80(arg3, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x310654;
    r3 = hook_or_fn_0x310ee4(arg0, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x310654;
    r4 = hook_or_fn_0x311fd0(arg3, r1, arg2, arg3);
    if ((r4 & 1)) goto label_0x310668;

label_0x310654: ;
    r5 = (g_data_0x88eb30)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x310668: ;
    return (DYVal)DYVal();
}

// [0x31067c..0x3106e8]
DYVal hook_or_fn_0x31067c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x310b80(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x3106cc;
    r3 = hook_or_fn_0x310ee4(arg0, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x3106cc;
    r4 = hook_or_fn_0x310f80(arg0, @selector(dataController), arg2, arg3);
    r5 = hook_or_fn_0x311c14(r4, @selector(dataController), arg2, arg3);

label_0x3106cc: ;
    r6 = (g_data_0x88eb38)(arg0, arg1);
    return r1;
}

// [0x3106e8..0x310750]
DYVal hook_or_fn_0x3106e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = (g_data_0x88eb40)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x310b80(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(anyEnabled));
    if (!r3) goto label_0x310744;
    r4 = hook_or_fn_0x310ee4(arg0, arg1, arg2, arg3);
    if ((r4 & 1)) goto label_0x310744;
    r5 = hook_or_fn_0x310f80(arg0, @selector(dataController), arg2, arg3);
    r6 = hook_or_fn_0x311c14(r5, @selector(dataController), arg2, arg3);

label_0x310744: ;
    return r2;
}

// [0x310750..0x3109b8] // Refs: NSArray
DYVal hook_or_fn_0x310750(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x8;
    DYVal v4;
    r1 = (g_data_0x88eb48)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x310b80(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(filterLive));
    if (!r3) goto label_0x3109a4;
    r4 = hook_or_fn_0x310ee4(arg0, arg1, arg2, arg3);
    if ((r4 & 1)) goto label_0x3109a4;
    r5 = hook_or_fn_0x310f80(arg0, @selector(dataController), arg2, arg3);
    if (!r5) goto label_0x3107d4;
    r6 = hook_or_fn_0x311684(r5, @selector(dataController), arg2, arg3);
    if (!r6) goto label_0x3109a0;

label_0x3107d4: ;
    r7 = DYCallSDK(NSSelectorFromString, @"dataSourceModelForIndexPath:");
    if (!v4) goto label_0x310808;
    r8 = DYCallSDK(objc_opt_respondsToSelector, arg0, r7);
    if (!(r8 & 1)) goto label_0x310808;
    r9 = DYMsg(arg0, r7, v4);
    goto label_0x31080c;

label_0x310808: ;

label_0x31080c: ;
    if (!r5) goto label_0x3108c8;
    if (0) goto label_0x3108c8;
    r10 = hook_or_fn_0x310f80(r5, @selector(filteredDataSource));
    r11 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x310858;
    r13 = DYMsg(r10, @selector(count));
    if (!r13) goto label_0x310858;
    goto label_0x310874;

label_0x310858: ;
    r14 = hook_or_fn_0x310f80(r5, @selector(dataSource));

label_0x310874: ;
    r15 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x3108bc;
    r17 = DYMsg(v4, @selector(row));
    if (((r17 >> 63) & 1)) goto label_0x3108bc;
    r18 = DYMsg(v4, @selector(row));
    r19 = DYMsg(r14, @selector(count));
    if (r18 >= r19) goto label_0x3108bc;
    r20 = DYMsg(v4, @selector(row));
    r21 = DYMsg(r14, @selector(objectAtIndexedSubscript:), r20);
    goto label_0x3108c0;

label_0x3108bc: ;

label_0x3108c8: ;
    r22 = hook_or_fn_0x310f80(arg3, @selector(viewController));
    if (!r22) goto label_0x31090c;
    r23 = DYMsg(r22, @selector(class));
    r24 = DYCallSDK(NSStringFromClass, r23, @selector(viewController));

label_0x31090c: ;
    r25 = DYMsg(((r24 == 0) ? DYVal(@"" ) : DYVal(r24)), @selector(containsString:), @"LiveNewPreStream");
    if (!(r25 & 1)) goto label_0x310928;
    if (!0) goto label_0x31093c;
    goto label_0x31095c;

label_0x310928: ;
    r26 = DYMsg(((r24 == 0) ? DYVal(@"" ) : DYVal(r24)), @selector(containsString:), @"LivePreStream");
    if (0) goto label_0x31095c;

label_0x31093c: ;
    if (!r22) goto label_0x31095c;
    r27 = hook_or_fn_0x310f80(r22, @selector(model));

label_0x31095c: ;
    if (!r27) goto label_0x310994;
    r28 = hook_or_fn_0x311184(r27, @selector(awemeType), &local_0x8);
    if ((r26 & 1)) goto label_0x31098c;
    r29 = hook_or_fn_0x311820(r27, r28, 0);
    if (!r29) goto label_0x310994;
    r30 = hook_or_fn_0x310fcc(arg0, r27, 0);
    return arg3;

label_0x3108c0: ;
label_0x31098c: ;
label_0x310994: ;
label_0x3109a0: ;
label_0x3109a4: ;
    return (DYVal)DYVal();
}

// [0x3109b8..0x310a48]
DYVal hook_or_fn_0x3109b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x310b80(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(filterLive));
    if (!r2) goto label_0x310a04;
    r3 = hook_or_fn_0x310e3c(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x310a00;
    r4 = hook_or_fn_0x310ee4(r3, arg1, arg2, arg3);
    if (!(r4 & 1)) goto label_0x310a20;

label_0x310a04: ;
    r5 = (g_data_0x88eb58)(arg0, arg1);

label_0x310a14: ;
    return r1;
    r6 = hook_or_fn_0x310f80(arg0, @selector(model));
    r7 = hook_or_fn_0x310fcc(r3, r6);
    goto label_0x310a14;

label_0x310a00: ;
label_0x310a20: ;
    return (DYVal)DYVal();
}

// [0x310a48..0x310aec]
DYVal hook_or_fn_0x310a48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x310b80(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(filterLive));
    if (!r2) goto label_0x310a98;
    r3 = hook_or_fn_0x310e3c(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x310a94;
    r4 = hook_or_fn_0x310ee4(r3, arg1, arg2, arg3);
    if (!(r4 & 1)) goto label_0x310ab4;

label_0x310a98: ;
    r5 = (g_data_0x88eb60)(arg0, arg1);

label_0x310aa8: ;
    return r1;

label_0x310ab4: ;
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(stop));
    if (!(r6 & 1)) goto label_0x310ac8;
    r7 = DYMsg(arg0, @selector(stop));
    r8 = hook_or_fn_0x310f80(arg0, @selector(model));
    r9 = hook_or_fn_0x310fcc(r3, r8);
    goto label_0x310aa8;

label_0x310a94: ;
label_0x310ac8: ;
    return (DYVal)DYVal();
}

// [0x310aec..0x310b80]
DYVal hook_or_fn_0x310aec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = (g_data_0x88eb68)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x310b80(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(filterLive));
    if (!r3) goto label_0x310b74;
    r4 = hook_or_fn_0x310e3c(arg0, arg1, arg2, arg3);
    if (!r4) goto label_0x310b70;
    r5 = hook_or_fn_0x310ee4(r4, arg1, arg2, arg3);
    if ((r5 & 1)) goto label_0x310b70;
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(stop), arg2, arg3);
    if (!(r6 & 1)) goto label_0x310b54;
    r7 = DYMsg(arg0, @selector(stop));
    r8 = hook_or_fn_0x310f80(arg0, @selector(model), arg2, arg3);
    r9 = hook_or_fn_0x310fcc(r4, r8, arg2, arg3);

label_0x310b74: ;
    return r2;

label_0x310b54: ;
label_0x310b70: ;
    return (DYVal)DYVal();
}

// [0x310b80..0x310e3c] // Keys: DYInsFilterAd, DYInsFilterAuthors, DYInsFilterKeywords, DYInsFilterLive | Refs: DIFilterSnapshot, NSUserDefaults
DYVal hook_or_fn_0x310b80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal v2, v30;
    r1 = hook_or_fn_0x3812a4(v30, arg1, arg2, arg3);
    if (!r1) goto label_0x310c90;
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfc4, arg1, arg2, arg3);
    if (g_data_0x88be8b != 1) goto label_0x310c98;
    r3 = DYCallSDK(os_unfair_lock_unlock, 0x88bfc4, arg1, arg2, arg3);
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(objc_getClass("DIFilterSnapshot"), @selector(new));
    r6 = DYMsg(r4, @selector(boolForKey:), @"DYInsFilterAd");
    r7 = DYMsg(r5, @selector(setFilterAd:), r6);
    r8 = DYMsg(r4, @selector(boolForKey:), @"DYInsFilterLive");
    r9 = DYMsg(r5, @selector(setFilterLive:), r8);
    r10 = DYMsg(r4, @selector(boolForKey:), @"DYInsFilterShopping");
    r11 = DYMsg(r5, @selector(setFilterShopping:), r10);
    r12 = DYMsg(r4, @selector(boolForKey:), @"DYInsFilterPhoto");
    r13 = DYMsg(r5, @selector(setFilterPhoto:), r12);
    r14 = DYMsg(r4, @selector(boolForKey:), @"DYInsFilterSpecialCard");
    r15 = DYMsg(r5, @selector(setFilterSpecialCard:), r14);
    r16 = DYMsg(r4, @selector(boolForKey:), @"DYInsFilterPaid");
    r17 = DYMsg(r5, @selector(setFilterPaid:), r16);
    r18 = DYMsg(r4, @selector(integerForKey:), @"DYInsFilterLowDigg");
    if ((r18 - 1) > 4) goto label_0x310ca4;
    goto label_0x310ca8;

label_0x310c90: ;
    goto label_0x310de8;
    r19 = DYCallSDK(os_unfair_lock_unlock, 0x88bfc4);
    goto label_0x310de8;

label_0x310ca4: ;

label_0x310ca8: ;
    r20 = DYMsg(0, @selector(setMinDigg:), v2);
    r21 = DYMsg(r4, @selector(integerForKey:), @"DYInsFilterLongVideo");
    r22 = DYMsg(0, @selector(setMaxSec:), (((r21 - 1) < 3) ? 120 : 0));
    r23 = DYMsg(r4, @selector(stringForKey:), @"DYInsFilterKeywords");
    r24 = hook_or_fn_0x311540(r23, @"DYInsFilterKeywords");
    r25 = DYMsg(0, @selector(setKwTerms:), r24);
    r26 = DYMsg(r4, @selector(stringForKey:), @"DYInsFilterAuthors");
    r27 = hook_or_fn_0x311540(r26, @"DYInsFilterAuthors");
    r28 = DYMsg(0, @selector(setAuthorTerms:), r27);
    r29 = DYMsg(0, @selector(filterAd));
    if ((r29 & 1)) goto label_0x310da0;
    r30 = DYMsg(0, @selector(filterLive));
    if ((r30 & 1)) goto label_0x310da0;
    r31 = DYMsg(0, @selector(filterShopping));
    if ((r31 & 1)) goto label_0x310da0;
    r32 = DYMsg(0, @selector(filterPhoto));
    if ((r32 & 1)) goto label_0x310da0;
    r33 = DYMsg(0, @selector(filterSpecialCard));
    if ((r33 & 1)) goto label_0x310da0;
    r34 = DYMsg(0, @selector(filterPaid));
    if ((r34 & 1)) goto label_0x310da0;
    r35 = DYMsg(0, @selector(minDigg));
    if (r35 > 0) goto label_0x310da0;
    r36 = DYMsg(0, @selector(maxSec));
    if (r36 <= 0) goto label_0x310df4;

label_0x310da8: ;
    r37 = DYMsg(0, @selector(setAnyEnabled:), v2);
    if (!0) goto label_0x310db8;

label_0x310db8: ;
    if (!0) goto label_0x310dc0;

label_0x310dc0: ;
    r38 = DYCallSDK(os_unfair_lock_lock, 0x88bfc4);
    g_data_0x88ea88 = 0;
    g_data_0x88be8b = 1;
    r39 = DYCallSDK(os_unfair_lock_unlock, 0x88bfc4);

label_0x310de8: ;
    return 0;

label_0x310df4: ;
    r40 = DYMsg(0, @selector(kwTerms));
    r41 = DYMsg(r40, @selector(count));
    if (!r41) goto label_0x310e1c;
    goto label_0x310da8;

label_0x310e1c: ;
    r42 = DYMsg(0, @selector(authorTerms));
    r43 = DYMsg(r42, @selector(count));
    goto label_0x310da8;

label_0x310c98: ;
label_0x310da0: ;
    return (DYVal)DYVal();
}

// [0x310e3c..0x310ee4] // Refs: AWEFeedTableViewController
DYVal hook_or_fn_0x310e3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(parentViewController));
    if (!r1) goto label_0x310ed0;

label_0x310e80: ;
    if (!DYCallSDK(NSClassFromString, @"AWEFeedTableViewController")) goto label_0x310e8c;
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWEFeedTableViewController"));
    if ((r2 & 1)) goto label_0x310ecc;
    r3 = DYMsg(r1, @selector(class));
    r4 = DYCallSDK(NSStringFromClass, r3, DYCallSDK(NSClassFromString, @"AWEFeedTableViewController"));
    r5 = DYMsg(r4, @selector(containsString:), @"FeedTableViewController");
    if (r5) goto label_0x310ecc;
    r6 = DYMsg(r1, @selector(parentViewController));
    if (!r6) goto label_0x310ed0;
    goto label_0x310e80;
    return r6;

label_0x310e8c: ;
label_0x310ecc: ;
label_0x310ed0: ;
    return (DYVal)DYVal();
}

// [0x310ee4..0x310f80] // Refs: NSString
DYVal hook_or_fn_0x310ee4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x310f58;
    r1 = hook_or_fn_0x310f80(arg0, @selector(referString), arg2, arg3);
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x310f60;
    r4 = DYMsg(r1, @selector(lowercaseString));
    r5 = DYMsg(r4, @selector(containsString:), @"live");
    if ((r5 & 1)) goto label_0x310f50;
    r6 = DYMsg(r4, @selector(containsString:), @"xtab_live");
    if (!r6) goto label_0x310f68;

label_0x310f50: ;
    goto label_0x310f6c;

label_0x310f58: ;
    goto label_0x310f74;

label_0x310f60: ;
    goto label_0x310f70;

label_0x310f68: ;

label_0x310f74: ;
    return 0;

label_0x310f6c: ;
label_0x310f70: ;
    return (DYVal)DYVal();
}

// [0x310f80..0x310fcc]
DYVal hook_or_fn_0x310f80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x311474(arg0, arg1, arg2, arg3);
    if (r1 != 1) goto label_0x310fb8;
    r2 = DYMsg(arg0, arg1, arg2);
    goto label_0x310fbc;

label_0x310fb8: ;
    return 0;

label_0x310fbc: ;
    return (DYVal)DYVal();
}

// [0x310fcc..0x311184] // Refs: NSMutableSet, NSString
DYVal hook_or_fn_0x310fcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x48, local_0x50;
    DYVal v29, v30;
    if (!arg0) goto label_0x311164;
    if (!arg1) goto label_0x311164;
    r1 = hook_or_fn_0x310ee4(arg0, arg1, v30, arg3);
    if ((r1 & 1)) goto label_0x311164;
    r2 = hook_or_fn_0x311184(arg0, @selector(dataSourceCount), (v29 - 0x48), arg3);
    if (!r2) goto label_0x311024;
    if (@selector(searchChanged) < 2) goto label_0x311164;

label_0x311024: ;
    r3 = hook_or_fn_0x310f80(arg1, @selector(itemID));
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    r6 = DYMsg(((@selector(searchChanged) != 2) ? r3 : @""), @selector(length));
    if (!r6) goto label_0x311074;
    goto label_0x311094;

label_0x311074: ;
    r7 = DYMsg(((@selector(searchChanged) != 2) ? r3 : @"")[0xb88], @selector(stringWithFormat:), @"%p");

label_0x311094: ;
    if (g_data_0x88bbe0) goto label_0x3110c4;
    r8 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    g_data_0x88bbe0 = r8;
    r9 = DYMsg(g_data_0x88bbe0, @selector(containsObject:), r7);
    if ((r9 & 1)) goto label_0x311158;
    r10 = DYMsg(g_data_0x88bbe0, @selector(count));
    if (r10 < 0xc9) goto label_0x3110e4;
    r11 = DYMsg(g_data_0x88bbe0, @selector(removeAllObjects));

label_0x3110e4: ;
    r12 = DYMsg(g_data_0x88bbe0, @selector(addObject:), r7);
    *&local_0x50 = /* weak */ arg0;
    *&local_0x48 = /* weak */ arg1;
    r13 = DYMsg(((@selector(searchChanged) != 2) ? r3 : @""), @selector(copy));
    r14 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10, r7);
    return arg0;
    r15 = __Unwind_Resume(arg0, &local_0x10, r7);

label_0x3110c4: ;
label_0x311158: ;
label_0x311164: ;
    return (DYVal)DYVal();
}

// [0x311184..0x311270] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x311184(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v8;
    r1 = hook_or_fn_0x311474(arg0, arg1, arg2, arg3);
    if ((r1 - 1) > 7) goto label_0x31125c;
    return ((0x3111c4 + (DYVal(0x5c22f5)[(r1 - 1)] << 2)))(r1, arg1, arg2, arg3);
    r2 = DYMsg(arg0, arg1, arg2);
    goto label_0x311244;
    r3 = DYMsg(arg0, arg1, arg2);
    *arg2 = r3;
    goto label_0x311248;
    r4 = DYMsg(arg0, arg1, arg2);
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg2, arg3);
    if ((r6 & 1)) goto label_0x31120c;
    r7 = DYMsg(objc_getClass("NSString"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r4, r7, arg2, arg3);
    if (!(r8 & 1)) goto label_0x311264;
    r9 = DYMsg(r4, @selector(length));
    if (!r9) goto label_0x311264;
    r10 = DYMsg(r4, @selector(longLongValue));
    *arg2 = r10;
    goto label_0x311268;
    r11 = DYMsg(arg0, r4, arg2);
    goto label_0x311244;
    r12 = DYMsg(arg0, r4, arg2);
    goto label_0x311244;
    r13 = DYMsg(arg0, r4, arg2);

label_0x311244: ;
    *1 = v8;

label_0x311248: ;
    return 1;

label_0x31125c: ;
    goto label_0x31124c;

label_0x311264: ;
    goto label_0x31124c;

label_0x31120c: ;
label_0x31124c: ;
label_0x311268: ;
    return (DYVal)DYVal();
}

// [0x311270..0x311398]
DYVal hook_or_fn_0x311270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    DYVal v30;
    if (!*(arg0 + 0x28)) goto label_0x311388;
    r1 = DYCallSDK(NSSelectorFromString, @"dataSourceDeleteAwemeWithID:animated:byBiz:", v30, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(length));
    if (!r2) goto label_0x3112d4;
    r3 = DYCallSDK(objc_opt_respondsToSelector, *(arg0 + 0x28), r1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3112d4;
    r4 = DYMsg(*(arg0 + 0x28), r1, arg0[0x20]);
    goto label_0x3112d8;

label_0x3112d4: ;

label_0x3112d8: ;
    r5 = DYCallSDK(NSSelectorFromString, @"onAwemeDeleted:isLiveFinish:isDislike:");
    if (0) goto label_0x311308;
    if (!*(arg0 + 0x30)) goto label_0x311308;
    r6 = DYCallSDK(objc_opt_respondsToSelector, *(arg0 + 0x28), r5);
    if (!(r6 & 1)) goto label_0x311308;
    r7 = DYMsg(*(arg0 + 0x28), r5, *(arg0 + 0x30));

label_0x311308: ;
    r8 = DYCallSDK(NSSelectorFromString, @"onAwemeDeleted:isDislike:silentlyDelete:");
    if (1) goto label_0x31132c;
    if (!*(arg0 + 0x30)) goto label_0x31132c;
    r9 = DYCallSDK(objc_opt_respondsToSelector, *(arg0 + 0x28), r8);
    if (!(r9 & 1)) goto label_0x31132c;
    r10 = DYMsg(*(arg0 + 0x28), r8, *(arg0 + 0x30));

label_0x31132c: ;
    r11 = DYCallSDK(dispatch_time, 0, 0x3938700);
    r12 = DYCallSDK(dispatch_after, r11, dispatch_main_q, &local_0x8);
    return *(arg0 + 0x28);

label_0x311388: ;
    return (DYVal)DYVal();
}

// [0x311398..0x311474] // Refs: NSString
DYVal hook_or_fn_0x311398(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v2;
    if (!*(arg0 + 0x28)) goto label_0x311464;
    if (!*(arg0 + 0x30)) goto label_0x311464;
    r1 = hook_or_fn_0x310f80(*(arg0 + 0x28), @selector(currentAweme), arg2, arg3);
    r2 = hook_or_fn_0x310f80(r1, @selector(itemID), arg2, arg3);
    if (r1 == *(arg0 + 0x30)) goto label_0x311420;
    r3 = DYMsg(arg0[0x20], @selector(length));
    if (!r3) goto label_0x31145c;
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r2, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x31145c;
    r6 = DYMsg(r2, @selector(isEqualToString:), arg0[0x20]);
    if (!r6) goto label_0x31145c;

label_0x311420: ;
    r7 = DYCallSDK(NSSelectorFromString, @"playNextVideoInner");
    r8 = DYCallSDK(objc_opt_respondsToSelector, *(arg0 + 0x28), r7);
    if (!(r8 & 1)) goto label_0x311440;
    r9 = DYMsg(*(arg0 + 0x28), r7, v2);
    goto label_0x31145c;

label_0x311440: ;
    r10 = DYCallSDK(NSSelectorFromString, @"scrollToNextVideo:");
    r11 = DYCallSDK(objc_opt_respondsToSelector, *(arg0 + 0x28), r10);
    if (!(r11 & 1)) goto label_0x31145c;
    r12 = DYMsg(*(arg0 + 0x28), r10, 0);
    return *(arg0 + 0x28);

label_0x31145c: ;
label_0x311464: ;
    return (DYVal)DYVal();
}

// [0x311474..0x311540]
DYVal hook_or_fn_0x311474(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal stack_chk_guard, v8, w9;
    if (!arg0) goto label_0x311524;
    if (!arg1) goto label_0x311524;
    r1 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(class_getInstanceMethod, r1, arg1, arg2, arg3);
    if (!r2) goto label_0x3114e0;
    r3 = DYCallSDK(method_getReturnType, r2, &local_0x8, 16, arg3);

label_0x3114bc: ;
    if ((w9 - 0x40) > 51) goto label_0x3114e0;
    return ((0x3114dc + (v8[(w9 - 0x40)] << 2)))();
    goto label_0x3114bc;

label_0x3114e0: ;
    goto label_0x311524;
    goto label_0x311524;
    goto label_0x311524;
    goto label_0x311524;
    goto label_0x311524;
    goto label_0x311524;
    goto label_0x311524;
    goto label_0x311524;
    if (stack_chk_guard != stack_chk_guard) goto label_0x31153c;
    return 8;

label_0x31153c: ;

label_0x311524: ;
    return (DYVal)DYVal();
}

// [0x311540..0x311684] // Refs: NSCharacterSet, NSMutableArray, NSString
DYVal hook_or_fn_0x311540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x311650;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x311650;
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @",，;；\n\t ");
    r5 = DYMsg(arg0, @selector(componentsSeparatedByCharactersInSet:), r4);
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r7) goto label_0x311638;

label_0x3115c8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3115d8;
    r8 = DYCallSDK(objc_enumerationMutation, r5);
    r9 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r10 = DYMsg((*DYVal(v8))[0], @selector(stringByTrimmingCharactersInSet:), r9);
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x311620;
    r12 = DYMsg(r10, @selector(lowercaseString));
    r13 = DYMsg(r6, @selector(addObject:), r12);
    if ((0 + 1) < r7) goto label_0x3115cc;
    r14 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r14) goto label_0x3115c8;
    r15 = DYMsg(r6, @selector(count));
    if (!r15) goto label_0x311658;
    r16 = DYMsg(r6, @selector(copy));
    goto label_0x31165c;

label_0x311650: ;
    goto label_0x311668;

label_0x311658: ;
    if (stack_chk_guard != v8) goto label_0x311680;
    return 0;

label_0x311680: ;

label_0x3115cc: ;
label_0x3115d8: ;
label_0x311620: ;
label_0x311638: ;
label_0x31165c: ;
label_0x311668: ;
    return (DYVal)DYVal();
}

// [0x311684..0x311820]
DYVal hook_or_fn_0x311684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40, local_0x80, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x311704;
    r1 = DYCallSDK(object_getClass, arg0, v30, arg2, arg3);
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfc8, v30, arg2, arg3);
    if (g_data_0x88eb70) goto label_0x3116d4;
    r3 = DYCallSDK(CFDictionaryCreateMutable, DYVal(kCFAllocatorDefault), 32, 0, 0);
    g_data_0x88eb70 = r3;

label_0x3116d4: ;
    r4 = DYCallSDK(CFDictionaryGetValueIfPresent, r1, &local_0x80);
    r5 = DYCallSDK(os_unfair_lock_unlock, 0x88bfc8, r1, &local_0x80);
    if (!r4) goto label_0x31170c;
    goto label_0x311808;

label_0x311704: ;
    goto label_0x311808;

label_0x31170c: ;
    r6 = DYCallSDK(NSStringFromClass, r1);
    r7 = DYMsg(@[@"Profile", @"Post", @"Favorite", @"Like", @"UserWork", @"Detail", @"Search", @"History", @"Mix", @"Comment", @"Message", @"Chat", /* +1 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r7) goto label_0x311784;

label_0x31174c: ;
    if ((*DYVal(v8)) == g_data_0x752ee8) goto label_0x31175c;
    r8 = DYCallSDK(objc_enumerationMutation, @[@"Profile", @"Post", @"Favorite", @"Like", @"UserWork", @"Detail", @"Search", @"History", @"Mix", @"Comment", @"Message", @"Chat", /* +1 more */]);

label_0x31175c: ;
    r9 = DYMsg(((r6 == 0) ? DYVal(@"" ) : DYVal(r6)), @selector(containsString:), v8[0]);
    if ((r9 & 1)) goto label_0x3117d4;
    if ((0 + 1) < r7) goto label_0x311750;
    r10 = DYMsg(@[@"Profile", @"Post", @"Favorite", @"Like", @"UserWork", @"Detail", @"Search", @"History", @"Mix", @"Comment", @"Message", @"Chat", /* +1 more */], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r10) goto label_0x31174c;
    r11 = DYMsg(@[@"Feed", @"Hot", @"Recommend", @"Familiar", @"Follow", @"Nearby", @"Playlet"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r11) goto label_0x3117d4;

label_0x3117a4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3117b4;
    r12 = DYCallSDK(objc_enumerationMutation, @[@"Feed", @"Hot", @"Recommend", @"Familiar", @"Follow", @"Nearby", @"Playlet"]);
    r13 = DYMsg(((r6 == 0) ? DYVal(@"" ) : DYVal(r6)), @selector(containsString:), (*DYVal(v8))[0]);
    if ((r13 & 1)) goto label_0x3117dc;
    if ((0 + 1) < r11) goto label_0x3117a8;
    r14 = DYMsg(@[@"Feed", @"Hot", @"Recommend", @"Familiar", @"Follow", @"Nearby", @"Playlet"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r14) goto label_0x3117a4;

label_0x3117d4: ;
    goto label_0x3117e0;

label_0x3117dc: ;

label_0x3117e0: ;
    r15 = DYCallSDK(os_unfair_lock_lock, 0x88bfc8);
    r16 = DYCallSDK(CFDictionarySetValue, g_data_0x88eb70, r1, 1);
    r17 = DYCallSDK(os_unfair_lock_unlock, 0x88bfc8, r1, 1);
    if (stack_chk_guard != v8) goto label_0x31181c;
    return 1;

label_0x31181c: ;

label_0x311750: ;
label_0x311784: ;
label_0x3117a8: ;
label_0x3117b4: ;
label_0x311808: ;
    return (DYVal)DYVal();
}

// [0x311820..0x311b60] // Refs: NSString
DYVal hook_or_fn_0x311820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x8;
    DYVal v30;
    if (!arg0) goto label_0x311948;
    r1 = hook_or_fn_0x311b60(arg0, @selector(isLive), arg2, v30);
    if ((r1 & 1)) goto label_0x311940;
    r2 = hook_or_fn_0x311b60(arg0, @selector(isLiveStream), arg2, v30);
    if ((r2 & 1)) goto label_0x311940;
    r3 = hook_or_fn_0x311b60(arg0, @selector(isLiveAweme), arg2, v30);
    if ((r3 & 1)) goto label_0x311940;
    r4 = hook_or_fn_0x311b60(arg0, @selector(isLiveReplay), arg2, v30);
    if ((r4 & 1)) goto label_0x311940;
    r5 = hook_or_fn_0x311b60(arg0, @selector(isVSLive), arg2, v30);
    if ((r5 & 1)) goto label_0x311940;
    r6 = hook_or_fn_0x311b60(arg0, @selector(isPaidLive), arg2, v30);
    if ((r6 & 1)) goto label_0x311940;
    if (!arg1) goto label_0x3118b0;
    if ((arg2 - 0x65) < 3) goto label_0x311940;

label_0x3118b0: ;
    r7 = hook_or_fn_0x310f80(arg0, @selector(cellRoom));
    if (r7) goto label_0x31193c;
    r8 = hook_or_fn_0x310f80(arg0, @selector(rawRoom));
    if (r8) goto label_0x31193c;
    r9 = hook_or_fn_0x310f80(arg0, @selector(liveRoomModel));
    if (r9) goto label_0x31193c;
    r10 = hook_or_fn_0x310f80(arg0, @selector(liveRoom));
    if (r10) goto label_0x31193c;
    r11 = hook_or_fn_0x310f80(arg0, @selector(room));
    if (!r11) goto label_0x31195c;

label_0x31193c: ;

label_0x311940: ;
    goto label_0x31194c;

label_0x311948: ;
    return 0;

label_0x31195c: ;
    r12 = hook_or_fn_0x310f80(arg0, @selector(rawLive));
    if (r12) goto label_0x311940;
    r13 = hook_or_fn_0x311184(arg0, @selector(liveRoomID), &local_0x8);
    if ((r13 & 1)) goto label_0x3119a8;
    r14 = hook_or_fn_0x311184(arg0, @selector(roomID), &local_0x8);
    if (!r14) goto label_0x3119b8;
    if (0 <= 0) goto label_0x3119b8;
    goto label_0x311b58;

label_0x3119b8: ;
    r15 = hook_or_fn_0x310f80(arg0, @selector(cellRoomRawdata));
    r16 = DYMsg(objc_getClass("NSString"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, r15, r16);
    if (!(r17 & 1)) goto label_0x3119f8;
    r18 = DYMsg(r15, @selector(length));
    if (r18 <= 2) goto label_0x3119f8;
    goto label_0x311b54;

label_0x3119f8: ;
    r19 = hook_or_fn_0x310f80(arg0, @selector(roomRawData));
    r20 = DYMsg(DYVal(1)[0xb88], @selector(class));
    r21 = DYCallSDK(objc_opt_isKindOfClass, r19, r20);
    if (!(r21 & 1)) goto label_0x311a34;
    r22 = DYMsg(r19, @selector(length));
    if (r22 <= 2) goto label_0x311a34;
    goto label_0x311b50;

label_0x311a34: ;
    r23 = hook_or_fn_0x310f80(arg0, @selector(liveReason));
    r24 = DYMsg(DYVal(1)[0xb88], @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24);
    if (!(r25 & 1)) goto label_0x311a6c;
    r26 = DYMsg(r23, @selector(length));
    if (!r26) goto label_0x311a6c;
    goto label_0x311b4c;

label_0x311a6c: ;
    r27 = hook_or_fn_0x310f80(arg0, @selector(videoFeedTag));
    r28 = DYMsg(DYVal(1)[0xb88], @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28);
    if (!(r29 & 1)) goto label_0x311aac;
    r30 = DYMsg(r27, @selector(containsString:), @"直播");
    if (!(r30 & 1)) goto label_0x311aac;
    goto label_0x311b48;

label_0x311aac: ;
    r31 = hook_or_fn_0x310f80(arg0, @selector(video));
    if (!r31) goto label_0x311ad4;
    goto label_0x311b48;

label_0x311ad4: ;
    r32 = hook_or_fn_0x310f80(arg0, @selector(rawData));
    r33 = DYMsg(DYVal(0)[0xb88], @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33);
    if (!(r34 & 1)) goto label_0x311b34;
    r35 = DYMsg(r32, @selector(length));
    if (r35 < 17) goto label_0x311b3c;
    r36 = DYMsg(r32, @selector(containsString:), @"\"stream_url\"");
    if ((r36 & 1)) goto label_0x311b2c;
    r37 = DYMsg(r32, @selector(containsString:), @"\"live_room\"");
    if (!r37) goto label_0x311b3c;

label_0x311b2c: ;
    goto label_0x311b40;

label_0x311b34: ;
    goto label_0x311b44;

label_0x311b3c: ;

label_0x311b58: ;
    goto label_0x31194c;

label_0x31194c: ;
label_0x3119a8: ;
label_0x311b40: ;
label_0x311b44: ;
label_0x311b48: ;
label_0x311b4c: ;
label_0x311b50: ;
label_0x311b54: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIFilterSnapshot

@implementation DIFilterSnapshot

// [0x30f7b8..0x30f7bc]
- (BOOL)anyEnabled {
    return self->_anyEnabled;
}

// [0x30f7bc..0x30f7c0]
- (void)setAnyEnabled:(BOOL)anyEnabled {
    self->_anyEnabled = anyEnabled;
    return;
}

// [0x30f7c0..0x30f7c4]
- (BOOL)filterAd {
    return self->_filterAd;
}

// [0x30f7c4..0x30f7c8]
- (void)setFilterAd:(BOOL)filterAd {
    self->_filterAd = filterAd;
    return;
}

// [0x30f7c8..0x30f7cc]
- (BOOL)filterLive {
    return self->_filterLive;
}

// [0x30f7cc..0x30f7d0]
- (void)setFilterLive:(BOOL)filterLive {
    self->_filterLive = filterLive;
    return;
}

// [0x30f7d0..0x30f7d4]
- (BOOL)filterShopping {
    return self->_filterShopping;
}

// [0x30f7d4..0x30f7d8]
- (void)setFilterShopping:(BOOL)filterShopping {
    self->_filterShopping = filterShopping;
    return;
}

// [0x30f7d8..0x30f7dc]
- (BOOL)filterPhoto {
    return self->_filterPhoto;
}

// [0x30f7dc..0x30f7e0]
- (void)setFilterPhoto:(BOOL)filterPhoto {
    self->_filterPhoto = filterPhoto;
    return;
}

// [0x30f7e0..0x30f7e4]
- (BOOL)filterSpecialCard {
    return self->_filterSpecialCard;
}

// [0x30f7e4..0x30f7e8]
- (void)setFilterSpecialCard:(BOOL)filterSpecialCard {
    self->_filterSpecialCard = filterSpecialCard;
    return;
}

// [0x30f7e8..0x30f7ec]
- (BOOL)filterPaid {
    return self->_filterPaid;
}

// [0x30f7ec..0x30f7f0]
- (void)setFilterPaid:(BOOL)filterPaid {
    self->_filterPaid = filterPaid;
    return;
}

// [0x30f7f0..0x30f7f4]
- (NSInteger)minDigg {
    return self->_minDigg;
}

// [0x30f7f4..0x30f7f8]
- (void)setMinDigg:(NSInteger)minDigg {
    self->_minDigg = minDigg;
    return;
}

// [0x30f7f8..0x30f7fc]
- (NSInteger)maxSec {
    return self->_maxSec;
}

// [0x30f7fc..0x30f800]
- (void)setMaxSec:(NSInteger)maxSec {
    self->_maxSec = maxSec;
    return;
}

// [0x30f800..0x30f804]
- (id)kwTerms {
    return self->_kwTerms;
}

// [0x30f804..0x30f808]
- (void)setKwTerms:(id)kwTerms {
    self->_kwTerms = kwTerms;
    return;
}

// [0x30f808..0x30f80c]
- (id)authorTerms {
    return self->_authorTerms;
}

// [0x30f80c..0x30f810]
- (void)setAuthorTerms:(id)authorTerms {
    self->_authorTerms = authorTerms;
    return;
}


@end
