// ============================================================================
//  DY778FansWebClient.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansWebClient : NSObject <NSURLSessionDataDelegate>
//  Layout    : Binary Class @ 0x8845a8 | Instance Size: 48 bytes
//  Members   : 5 ivars, 9 properties, 19 methods, 6 helper/hook funcs
//  Class Refs: DY778FansQueryController, DY778LAOverlay, NSArray, NSDictionary, NSHTTPCookieStorage, NSHTTPURLResponse, NSJSONSerialization, NSMutableArray (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x254d28..0x254d54]
DYVal hook_or_fn_0x254d28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(table));
    r2 = DYMsg(r1, @selector(reloadData));
    return r1;
}

// [0x254d54..0x254d84]
DYVal hook_or_fn_0x254d54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setRenderPending:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(render));
    return *(arg0 + 0x20);
}

// [0x254d84..0x255018] // Refs: DY778FansQueryController, DY778LAOverlay
DYVal hook_or_fn_0x254d84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x18, local_0x40, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x190cc4(@"fans.enabled", v30, arg2, arg3);
    if (!r1) goto label_0x254fe4;
    r2 = hook_or_fn_0x246e74(arg0, v30, arg2, arg3);
    r3 = DYMsg(g_data_0x88e430, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r4) goto label_0x254ef8;

label_0x254dec: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x254dfc;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x254dfc: ;
    r6 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88be4c);
    r7 = DYMsg(v8[0], @selector(window));
    if (!r7) goto label_0x254ea0;
    r8 = DYMsg(r6, @selector(level));
    if (!r8) goto label_0x254e9c;
    r9 = DYMsg(r6, @selector(account));
    r10 = DYMsg(r9, @selector(isEqual:), r2);
    if (!r10) goto label_0x254e94;
    r11 = DYMsg(r6, @selector(person));
    r12 = hook_or_fn_0x23ea8c(r11, arg0, r2);
    if (r12) goto label_0x254ec0;
    goto label_0x254ea0;
    if ((0 + 1) < r4) goto label_0x254df0;
    r13 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r13) goto label_0x254dec;
    goto label_0x254ef8;

label_0x254ec0: ;
    r14 = DYMsg(r6, @selector(person));
    r15 = DYMsg(r6, @selector(level));
    r16 = hook_or_fn_0x251f48(r14, r15);
    if (!g_data_0x88e540) goto label_0x254f28;
    g_data_0x88e540 = 0;
    r17 = DYMsg(g_data_0x88e540, @selector(closeAnimated:), 0);

label_0x254f28: ;
    r18 = hook_or_fn_0x19161c();
    if (!r18) goto label_0x254fdc;
    r19 = DYMsg(objc_getClass("DY778FansQueryController"), @selector(new));
    r20 = DYMsg(r19, @selector(setPerson:), arg0);
    r21 = DYMsg(DYMsg(objc_getClass("DY778LAOverlay"), @selector(alloc)), @selector(initWithPage:), r19);
    g_data_0x88e540 = r21;
    *&local_0x80 = /* weak */ r21;
    r22 = DYMsg(r21, @selector(setDidClose:), &local_0x18);
    r23 = DYMsg(r21, @selector(showFromController:), r18);
    if ((r23 & 1)) goto label_0x254fcc;
    g_data_0x88e540 = 0;
    r24 = hook_or_fn_0x1912a8(r18, r19, r18);
    if (stack_chk_guard != &hook_or_fn_0x255018) goto label_0x254ff8;
    return arg0;

label_0x254ff8: ;
    goto label_0x255000;

label_0x255000: ;
    goto label_0x255014;
    r25 = __Unwind_Resume(&local_0x80);

label_0x254df0: ;
label_0x254e94: ;
label_0x254e9c: ;
label_0x254ea0: ;
label_0x254ef8: ;
label_0x254fcc: ;
label_0x254fdc: ;
label_0x254fe4: ;
label_0x255014: ;
    return (DYVal)DYVal();
}

// [0x255018..0x255058]
DYVal hook_or_fn_0x255018(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88e540 == *(arg0 + 0x20)) goto label_0x255048;
    return *(arg0 + 0x20);

label_0x255048: ;
    g_data_0x88e540 = 0;
    return g_data_0x88e540;
}

// [0x255d90..0x256170] // Refs: NSArray, NSHTTPCookieStorage, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x255d90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x160, local_0x1e0, local_0x20, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    double d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = hook_or_fn_0x256170(3, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(stringByAppendingString:), @"/");
    r4 = hook_or_fn_0x256170(2, arg1, @"/", arg3);
    r5 = DYMsg(r4, @selector(stringByAppendingString:), @"/");
    r6 = hook_or_fn_0x256170(1, arg1, @"/", arg3);
    r7 = DYMsg(r6, @selector(stringByAppendingString:), @"/");
    r8 = hook_or_fn_0x256170(0, arg1, @"/", arg3);
    r9 = DYMsg(r8, @selector(stringByAppendingString:), @"/");
    r10 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1e0, 4);
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf0), 16);
    if (!r11) goto label_0x255ffc;

label_0x255ecc: ;

label_0x255ed0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x255ee0;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x255ee0: ;
    r13 = DYMsg(objc_getClass("NSHTTPCookieStorage"), @selector(sharedHTTPCookieStorage));
    r14 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), v8[0]);
    r15 = DYMsg(r13, @selector(cookiesForURL:), r14);
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r16) goto label_0x255fe0;

label_0x255f48: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x255f58;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x255f58: ;
    r18 = DYMsg(v8[0], @selector(expiresDate));
    if (!r18) goto label_0x255f98;
    r19 = DYMsg(v8[0], @selector(expiresDate));
    r20 = DYMsg(r19, @selector(timeIntervalSinceNow));
    if (d8 <= 0.0) goto label_0x255fc8;

label_0x255f98: ;
    r21 = DYMsg(v8[0], @selector(value));
    r22 = DYMsg(v8[0], @selector(name));
    r23 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r21, r22);
    if ((0 + 1) < r16) goto label_0x255f4c;
    r24 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r24) goto label_0x255f48;
    if ((0 + 1) < r11) goto label_0x255ed0;
    r25 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xf0), 16);
    if (r25) goto label_0x255ecc;
    r26 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"sessionid");
    r27 = DYMsg(r26, @selector(length));
    if (!r27) goto label_0x256028;
    goto label_0x256050;

label_0x256028: ;
    r28 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"sessionid_ss");
    r29 = DYMsg(r28, @selector(length));
    if (!r29) goto label_0x256160;

label_0x256050: ;
    r30 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r31 = DYMsg(r1, @selector(allKeys));
    r32 = DYMsg(r31, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r33 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (!r33) goto label_0x256124;

label_0x2560b8: ;
    if ((*DYVal(v8)) == @selector(cardActionDisabled)) goto label_0x2560c8;
    r34 = DYCallSDK(objc_enumerationMutation, r32);

label_0x2560c8: ;
    r35 = DYMsg(r1, @selector(objectForKeyedSubscript:), v8[0]);
    r36 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@=%@");
    r37 = DYMsg(r30, @selector(addObject:), r36);
    if ((0 + 1) < r33) goto label_0x2560bc;
    r38 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0xe0, 16);
    if (r38) goto label_0x2560b8;
    r39 = DYMsg(r30, @selector(componentsJoinedByString:), @"; ");
    if (stack_chk_guard != v8) goto label_0x25616c;
    return r39;

label_0x256160: ;
    goto label_0x256144;

label_0x25616c: ;

label_0x255f4c: ;
label_0x255fc8: ;
label_0x255fe0: ;
label_0x255ffc: ;
label_0x2560bc: ;
label_0x256124: ;
label_0x256144: ;
    return (DYVal)DYVal();
}

// [0x256170..0x2564bc] // Refs: NSString
DYVal hook_or_fn_0x256170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x4;
    DYVal stack_chk_guard, v10, v8, v9;
    return ((0x25619c + (DYVal(0x5c22c3)[arg0] << 2)))(arg0, arg1, arg2, arg3);

label_0x2561ac: ;
    if (v8 == 23) goto label_0x256284;
    v10[v8] = v9[v8];
    goto label_0x2561ac;

label_0x2561d4: ;
    if (v8 == 18) goto label_0x2561ec;
    v10[v8] = v9[v8];
    goto label_0x2561d4;
    goto label_0x2564a0;

label_0x25620c: ;
    if (v8 == 29) goto label_0x256224;
    v10[v8] = v9[v8];
    goto label_0x25620c;
    goto label_0x2564a0;

label_0x256244: ;
    if (v8 == 22) goto label_0x25638c;
    v10[v8] = v9[v8];
    goto label_0x256244;

label_0x25626c: ;
    if (v8 == 23) goto label_0x256284;
    v10[v8] = v9[v8];
    goto label_0x25626c;
    goto label_0x2564a0;

label_0x2562a4: ;
    if (v8 == 36) goto label_0x2562bc;
    v10[v8] = v9[v8];
    goto label_0x2562a4;
    goto label_0x2564a0;

label_0x2562dc: ;
    if (v8 == 24) goto label_0x2562f4;
    v10[v8] = v9[v8];
    goto label_0x2562dc;
    goto label_0x2564a0;

label_0x256314: ;
    if (v8 == 25) goto label_0x25632c;
    v10[v8] = v9[v8];
    goto label_0x256314;
    goto label_0x2564a0;

label_0x25634c: ;
    if (v8 == 22) goto label_0x25638c;
    v10[v8] = v9[v8];
    goto label_0x25634c;

label_0x256374: ;
    if (v8 == 22) goto label_0x25638c;
    v10[v8] = v9[v8];
    goto label_0x256374;
    goto label_0x2564a0;

label_0x2563ac: ;
    if (v8 == 33) goto label_0x256494;
    v10[v8] = v9[v8];
    goto label_0x2563ac;

label_0x2563d4: ;
    if (v8 == 9) goto label_0x2563ec;
    v10[v8] = v9[v8];
    goto label_0x2563d4;
    goto label_0x2564a0;

label_0x25640c: ;
    if (v8 == 14) goto label_0x256424;
    v10[v8] = v9[v8];
    goto label_0x25640c;
    goto label_0x2564a0;

label_0x256444: ;
    if (v8 == 30) goto label_0x25645c;
    v10[v8] = v9[v8];
    goto label_0x256444;
    goto label_0x2564a0;

label_0x25647c: ;
    if (v8 == 33) goto label_0x256494;
    v10[v8] = v9[v8];
    goto label_0x25647c;
    r1 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithBytes:length:encoding:), &local_0x4, 33, 4);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2564b8;
    return r1;

label_0x2564b8: ;

label_0x2561ec: ;
label_0x256224: ;
label_0x256284: ;
label_0x2562bc: ;
label_0x2562f4: ;
label_0x25632c: ;
label_0x25638c: ;
label_0x2563ec: ;
label_0x256424: ;
label_0x25645c: ;
label_0x256494: ;
label_0x2564a0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansWebClient

@implementation DY778FansWebClient

// [0x255058..0x2550a4]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(generation));
    r2 = DYMsg(self, @selector(setGeneration:), (r1 + 1));
    r3 = DYMsg(self, @selector(setCompletion:), 0);
    r4 = DYMsg(self, @selector(session));
    r5 = DYMsg(r4, @selector(invalidateAndCancel));
    r6 = DYMsg(self, @selector(setSession:), 0);
    r7 = DYMsg(self, @selector(setTask:), 0);
    DYMsg(self, @selector(setData:), 0);
    return;
}

// [0x2550a4..0x2550f4]
- (void)finish:(id)finish error:(id)error {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(completion));
    r2 = DYMsg(self, @selector(cancel));
    if (!r1) goto label_0x2550e0;
    (r1[0x10])(r1, finish, error, error);
    return;
    return;

label_0x2550e0: ;
    return;
}

// [0x2550f4..0x2552ec]
- (void)requestURL:(id)requestURL origin:(id)origin cookie:(id)cookie quick:(BOOL)quick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    r1 = DYMsg(objc_getClass("NSURLSessionConfiguration"), @selector(ephemeralSessionConfiguration));
    r2 = DYMsg(r1, @selector(setHTTPCookieStorage:), 0);
    r3 = DYMsg(r1, @selector(setURLCache:), 0);
    r4 = DYMsg(r1, @selector(setTimeoutIntervalForRequest:), 0);
    r5 = DYMsg(r1, @selector(setTimeoutIntervalForResource:), 0);
    r6 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r7 = DYMsg(objc_getClass("NSURLSession"), @selector(sessionWithConfiguration:delegate:delegateQueue:), r1, self, r6);
    r8 = DYMsg(self, @selector(setSession:), r7);
    r9 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), requestURL);
    r10 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:), r9);
    r11 = DYMsg(cookie, @selector(length));
    if (!r11) goto label_0x255204;
    r12 = DYMsg(r10, @selector(setValue:forHTTPHeaderField:), cookie, @"Cookie");

label_0x255204: ;
    r13 = DYMsg(r10, @selector(setValue:forHTTPHeaderField:), @"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36", @"User-Agent");
    r14 = DYMsg(origin, @selector(stringByAppendingString:), @"/");
    r15 = DYMsg(r10, @selector(setValue:forHTTPHeaderField:), r14, @"Referer");
    r16 = DYMsg(r10, @selector(setValue:forHTTPHeaderField:), @"application/json, text/plain, */*", @"Accept");
    r17 = DYMsg(r10, @selector(setValue:forHTTPHeaderField:), @"zh-CN,zh;q=0.9", @"Accept-Language");
    r18 = DYMsg(objc_getClass("NSMutableData"), @selector(data));
    r19 = DYMsg(self, @selector(setData:), r18);
    r20 = DYMsg(self, @selector(session));
    r21 = DYMsg(r20, @selector(dataTaskWithRequest:), r10);
    r22 = DYMsg(self, @selector(setTask:), r21);
    r23 = DYMsg(self, @selector(task));
    r24 = DYMsg(r23, @selector(resume));
    return;
}

// [0x2552ec..0x2558a8]
- (void)get:(id)get params:(id)params completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x110, local_0x80, local_0xd0;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    r1 = DYMsg(self, @selector(cancel));
    r2 = hook_or_fn_0x255d90(r1, v30, get, params);
    r3 = DYMsg(@[@"card", @"members", @"user"], @selector(containsObject:), get);
    r4 = DYMsg(get, @selector(isEqual:), @"lookup");
    if (!r3) goto label_0x255360;
    r5 = DYMsg(r2, @selector(length));
    if (!r5) goto label_0x255878;

label_0x255360: ;
    r6 = hook_or_fn_0x256170(4);
    r7 = hook_or_fn_0x256170(5);
    r8 = hook_or_fn_0x256170(6);
    r9 = hook_or_fn_0x256170(7);
    r10 = hook_or_fn_0x256170(8);
    r11 = hook_or_fn_0x256170(9);
    r12 = hook_or_fn_0x256170(10);
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x98), (v29 - 0xd0), 7);
    r14 = DYMsg(r13, @selector(objectForKeyedSubscript:), get);
    r15 = hook_or_fn_0x256170(r14, get, (v29 - 0xd0));
    if (!r14) goto label_0x2554e0;
    r16 = DYMsg(r13, @selector(setCompletion:), get);
    r17 = DYMsg(r13, @selector(generation));
    r18 = DYMsg(@{@"aid": @"6383", @"app_name": @"douyin_web", @"device_platform": @"web", @"language": @"zh", @"live_id": @"1"}, @selector(mutableCopy));
    if (!(r3 & 1)) goto label_0x255514;
    goto label_0x255520;

label_0x2554e0: ;
    r19 = hook_or_fn_0x246dd8(400, @"不支持的查询。");
    (r7[0x10])(r7, 0, r19);
    return;
    goto label_0x255840;

label_0x255514: ;
    r20 = DYMsg(r18, @selector(removeAllObjects));

label_0x255520: ;
    r21 = DYMsg(get, @selector(isEqual:), @"card");
    if (r21) goto label_0x255534;
    if ((r4 & 1)) goto label_0x255540;

label_0x255534: ;
    r22 = DYMsg(r18, @selector(addEntriesFromDictionary:), @{@"browser_language": @"zh-CN", @"browser_name": @"Chrome", @"browser_online": @"true", @"browser_platform": @"Win32", @"browser_version": @"135.0.0.0", @"channel": @"channel_pc_web", @"cookie_enabled": @"true", @"cpu_core_num": @"8", @"device_memory": @"8", @"downlink": @"10", @"effective_type": @"4g", @"engine_name": @"Blink", /* +11 more */});

label_0x255540: ;
    r23 = DYMsg(get, @selector(isEqual:), @"card");
    if (!r23) goto label_0x25555c;
    r24 = DYMsg(r18, @selector(addEntriesFromDictionary:), @{@"click_source": @"pc_audience_list", @"height": @"853", @"width": @"394"});

label_0x25555c: ;
    if ((r4 & 1)) goto label_0x25556c;
    r25 = DYMsg(r18, @selector(addEntriesFromDictionary:), @{@"aid": @"6383", @"device_platform": @"webapp"});

label_0x25556c: ;
    r26 = DYMsg(get, @selector(isEqual:), @"user");
    if (!r26) goto label_0x255588;
    r27 = DYMsg(r18, @selector(addEntriesFromDictionary:), @{@"packed_level": @"2", @"request_from": @"", @"room_id": @"0", @"source": @"0", @"target_display_role": @"0", @"with_host_info": @"1"});

label_0x255588: ;
    r28 = DYMsg(r18, @selector(addEntriesFromDictionary:), v2);
    if ((r4 & 1)) goto label_0x255604;
    r29 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    if (!107) goto label_0x2555f4;
    r30 = DYMsg(@"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789=", @selector(length));
    r31 = DYCallSDK(arc4random_uniform, r30);
    r32 = DYMsg(@"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789=", @selector(characterAtIndex:), r31);
    r33 = DYMsg(r29, @selector(appendFormat:), @"%C");
    if ((107 - 1)) goto label_0x2555cc;

label_0x2555f4: ;
    r34 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), r29, @"msToken");

label_0x255604: ;
    r35 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r36 = DYMsg(r18, @selector(allKeys));
    r37 = DYMsg(r36, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r38 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x110, 16);
    if (!r38) goto label_0x255734;

label_0x255674: ;

label_0x255678: ;
    if ((*DYVal(v8)) == @selector(cardActionDisabled)) goto label_0x255688;
    r39 = DYCallSDK(objc_enumerationMutation, r37);

label_0x255688: ;
    r40 = hook_or_fn_0x2564bc(v8[0]);
    r41 = DYMsg(r40, @selector(objectForKeyedSubscript:), v8[0]);
    r42 = hook_or_fn_0x246b88(r41, v8[0]);
    r43 = hook_or_fn_0x2564bc(r42, v8[0]);
    r44 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@=%@");
    r45 = DYMsg(r44, @selector(addObject:), r44);
    if ((0 + 1) < r38) goto label_0x255678;
    r46 = DYMsg(r37, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x110, 16);
    if (r46) goto label_0x255674;
    r47 = DYMsg(r37, @selector(componentsJoinedByString:), @"&");
    if (!r4) goto label_0x2557a0;
    r48 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%@?%@");
    r49 = DYMsg(r48, @selector(requestURL:origin:cookie:quick:), r48, r44, r41, 1);
    goto label_0x255824;
    r50 = DYCallSDK(dispatch_get_global_queue, 25, 0, r48, r44);
    r51 = DYCallSDK(dispatch_async, r50, &local_0x80, r48, r44);

label_0x255824: ;

label_0x255850: ;
    if (stack_chk_guard != v8) goto label_0x2558a4;
    return;

label_0x255878: ;
    r52 = hook_or_fn_0x246dd8(401, @"当前登录状态暂未返回可查询的数据，请稍后重试。");
    (g_data_0x79adb8)(@"%@=%@", 0, r52);
    return;
    goto label_0x255850;

label_0x2558a4: ;

label_0x2555cc: ;
label_0x255734: ;
label_0x2557a0: ;
label_0x255840: ;
    return;
}

// [0x2558a8..0x255920]
- (void)URLSession:(id)URLSession task:(id)task willPerformHTTPRedirection:(id)willPerformHTTPRedirection newRequest:(id)newRequest completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4;
    r1 = (completionHandler[0x10])(completionHandler, 0, URLSession, task);
    r2 = DYMsg(self, @selector(session));
    if (URLSession == r2) goto label_0x2558f8;
    return;

label_0x2558f8: ;
    r3 = hook_or_fn_0x246dd8(403, @"当前登录暂未取得可查询资料，请稍后重试。");
    r4 = DYMsg(self, @selector(finish:error:), 0, r3);
    return;
}

// [0x255920..0x255a10]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveResponse:(id)didReceiveResponse completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, didReceiveResponse, r1, URLSession, dataTask);
    if (!(r2 & 1)) goto label_0x255968;
    r3 = DYMsg(didReceiveResponse, @selector(statusCode));
    goto label_0x25596c;

label_0x255968: ;

label_0x25596c: ;
    r4 = DYMsg(self, @selector(session));
    if (URLSession != r4) goto label_0x2559a8;
    if (0 != 0xc8) goto label_0x2559a8;
    r5 = DYMsg(didReceiveResponse, @selector(expectedContentLength));
    r6 = (completionHandler[0x10])(completionHandler, (r5 < 0x1e8481));
    r7 = DYMsg(self, @selector(session));
    if (URLSession != r7) goto label_0x255a00;
    if (((r5 < 0x1e8481) & 1)) goto label_0x255a00;
    r8 = hook_or_fn_0x246dd8(0, @"暂时无法查询，请稍后重试。");
    r9 = DYMsg(self, @selector(finish:error:), 0, r8);
    return;

label_0x2559a8: ;
label_0x255a00: ;
    return;
}

// [0x255a10..0x255acc]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveData:(id)didReceiveData {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(session));
    if (URLSession != r1) goto label_0x255ac0;
    r2 = DYMsg(self, @selector(data));
    r3 = DYMsg(r2, @selector(length));
    r4 = DYMsg(didReceiveData, @selector(length));
    if ((r4 + r3) < 0x1e8481) goto label_0x255aa4;
    r5 = hook_or_fn_0x246dd8(413, @"资料过多，请缩小查询范围。", URLSession, dataTask);
    r6 = DYMsg(self, @selector(finish:error:), 0, r5);
    goto label_0x255abc;

label_0x255aa4: ;
    r7 = DYMsg(self, @selector(data));
    r8 = DYMsg(r7, @selector(appendData:), didReceiveData);

label_0x255ac0: ;
    return;

label_0x255abc: ;
    return;
}

// [0x255acc..0x255cfc]
- (void)URLSession:(id)URLSession task:(id)task didCompleteWithError:(id)didCompleteWithError {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x8;
    DYVal v0, v2, v3;
    r1 = DYMsg(self, @selector(session));
    if (URLSession != r1) goto label_0x255c94;
    if (!didCompleteWithError) goto label_0x255b48;
    r2 = DYMsg(didCompleteWithError, @selector(code));
    r3 = hook_or_fn_0x246dd8(((r2 == -0x3e9) ? DYVal(408 ) : DYVal(502)), @"连接暂不可用，请稍后重试。", URLSession, task);
    r4 = DYMsg(self, @selector(finish:error:), 0, r3);
    goto label_0x255c90;

label_0x255b48: ;
    r5 = DYMsg(self, @selector(data));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x255ba0;
    r7 = DYMsg(self, @selector(data));
    r8 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r7, 0, &local_0x8);
    goto label_0x255ba4;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, 0, r9, r7, 0);
    if (!(r10 & 1)) goto label_0x255c68;
    r11 = DYMsg(0, @selector(objectForKeyedSubscript:), @"status_code");
    r12 = hook_or_fn_0x246c08(r11, r9, @"status_code", 0);
    r13 = DYMsg(0, @selector(objectForKeyedSubscript:), @"status_code");
    r14 = DYMsg(r13, @selector(isEqual:), 0x801750);
    if ((r14 & 1)) goto label_0x255c3c;
    r15 = DYMsg(0, @selector(objectForKeyedSubscript:), @"status_code");
    r16 = DYMsg(r15, @selector(isEqual:), @(9007199261256542));
    if (!(r16 & 1)) goto label_0x255ca0;

label_0x255c40: ;

label_0x255c4c: ;
    r17 = hook_or_fn_0x246dd8();
    r18 = DYMsg(self, @selector(finish:error:), 0, r17);
    goto label_0x255c8c;

label_0x255c68: ;
    r19 = hook_or_fn_0x246dd8(502, @"暂时无法取得资料，请稍后重试。");

label_0x255c88: ;
    r20 = DYMsg(v0, @selector(finish:error:), v2, v3);
    return;

label_0x255ca0: ;
    r21 = DYMsg(0, @selector(objectForKeyedSubscript:), @"status_code");
    r22 = DYMsg(r21, @selector(isEqual:), 0x801780);
    if ((r22 & 1)) goto label_0x255c40;
    if (!r19) goto label_0x255ce4;
    r23 = DYMsg(r19, @selector(integerValue));
    if (!r23) goto label_0x255cf4;

label_0x255ce4: ;
    goto label_0x255c4c;
    goto label_0x255c88;

label_0x255ba0: ;
label_0x255ba4: ;
label_0x255c3c: ;
label_0x255c8c: ;
label_0x255c90: ;
label_0x255c94: ;
label_0x255cf4: ;
    return;
}

// [0x255cfc..0x255d00]
- (id)session {
    return self->_session;
}

// [0x255d00..0x255d1c]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x255d1c..0x255d20]
- (id)task {
    return self->_task;
}

// [0x255d20..0x255d3c]
- (void)setTask:(id)task {
    self->_task = task;
    return;
}

// [0x255d3c..0x255d40]
- (id)data {
    return self->_data;
}

// [0x255d40..0x255d5c]
- (void)setData:(id)data {
    self->_data = data;
    return;
}

// [0x255d5c..0x255d60]
- (id /* block */)completion {
    return self->_completion;
}

// [0x255d60..0x255d64]
- (void)setCompletion:(id /* block */)completion {
    self->_completion = completion;
    return;
}

// [0x255d64..0x255d68]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x255d68..0x255d6c]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}


@end
