// ============================================================================
//  DY778LAClient.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAClient : NSObject <NSURLSessionDataDelegate>
//  Layout    : Binary Class @ 0x8850e8 | Instance Size: 112 bytes
//  Members   : 15 ivars, 19 properties, 45 methods, 11 helper/hook funcs
//  Pref Keys : DY778.LiveAnalysis
//  Class Refs: DY778LAVisitorBootstrap, JSContext, NSArray, NSCharacterSet, NSDictionary, NSError, NSHTTPCookie, NSHTTPURLResponse (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2b5fe4..0x2b60cc] // Refs: NSDictionary, NSHTTPCookie, NSMutableArray
DYVal hook_or_fn_0x2b5fe4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"cookies");
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r3) goto label_0x2b6094;

label_0x2b6038: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2b6048;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x2b6080;
    r7 = DYMsg(objc_getClass("NSHTTPCookie"), @selector(cookieWithProperties:), (*DYVal(v8))[0]);
    if (!r7) goto label_0x2b607c;
    r8 = DYMsg(r1, @selector(addObject:), r7);
    if ((0 + 1) < r3) goto label_0x2b603c;
    r9 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x2b6038;
    r10 = hook_or_fn_0x29b45c(r1, arg1, &local_0x0, &local_0x40);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2b60c8;
    return r10;

label_0x2b60c8: ;

label_0x2b603c: ;
label_0x2b6048: ;
label_0x2b607c: ;
label_0x2b6080: ;
label_0x2b6094: ;
    return (DYVal)DYVal();
}

// [0x2b60cc..0x2b615c] // Refs: NSURL
DYVal hook_or_fn_0x2b60cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled", arg1, arg2, arg3);
    if (!r1) goto label_0x2b614c;
    r2 = hook_or_fn_0x2b5c00(r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"https://live.douyin.com/");
    r4 = hook_or_fn_0x2b5fe4(r2, r3, @"https://live.douyin.com/", arg3);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"ttwid");
    r6 = DYMsg(r5, @selector(value));
    goto label_0x2b6150;

label_0x2b614c: ;

label_0x2b6150: ;
    return 0;
}

// [0x2b615c..0x2b637c] // Refs: NSHTTPCookie, NSURL
DYVal hook_or_fn_0x2b615c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    if (!arg0) goto label_0x2b636c;
    r1 = DYMsg(arg0, @selector(URL));
    r2 = DYMsg(r1, @selector(host));
    r3 = DYMsg(r2, @selector(isEqual:), @"live.douyin.com");
    if (!r3) goto label_0x2b6364;
    r4 = DYMsg(arg0, @selector(statusCode));
    if (r4 != 0xc8) goto label_0x2b6364;
    r5 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled", arg1, @"live.douyin.com", arg3);
    if (!r5) goto label_0x2b6364;
    r6 = hook_or_fn_0x191df0(r5, arg1, @"live.douyin.com", arg3);
    r7 = DYMsg(arg1, @selector(isEqual:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    if (!r7) goto label_0x2b636c;
    r8 = DYMsg(arg0, @selector(allHeaderFields));
    r9 = DYMsg(arg0, @selector(URL));
    r10 = DYMsg(objc_getClass("NSHTTPCookie"), @selector(cookiesWithResponseHeaderFields:forURL:), r8, r9);
    r11 = DYMsg(r10, @selector(count));
    if (!r11) goto label_0x2b6368;
    r12 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"https://live.douyin.com/");
    r13 = hook_or_fn_0x29b45c(r10, r12, @"https://live.douyin.com/", r9);
    r14 = DYMsg(r13, @selector(objectForKeyedSubscript:), @"ttwid");
    if (!r14) goto label_0x2b6360;
    r15 = hook_or_fn_0x2b5c00(r14, r12, @"ttwid", r9);
    r16 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"https://live.douyin.com/");
    r17 = hook_or_fn_0x2b5fe4(r15, r16, @"https://live.douyin.com/", r9);
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"ttwid");
    r19 = DYMsg(r15, @selector(objectForKeyedSubscript:), @"paused");
    r20 = DYMsg(r19, @selector(boolValue));
    if (!(r20 & 1)) goto label_0x2b6304;
    goto label_0x2b6358;

label_0x2b6304: ;
    if (!r18) goto label_0x2b634c;
    r21 = hook_or_fn_0x29bb80(r14);
    r22 = hook_or_fn_0x29bb80(r18);
    r23 = DYMsg(r21, @selector(isEqual:), r22);
    if (!(r23 & 1)) goto label_0x2b6350;
    goto label_0x2b6358;

label_0x2b6350: ;
    r24 = hook_or_fn_0x2b5aac(r10);
    return arg0;

label_0x2b634c: ;
label_0x2b6358: ;
label_0x2b6360: ;
label_0x2b6364: ;
label_0x2b6368: ;
label_0x2b636c: ;
    return (DYVal)DYVal();
}

// [0x2b637c..0x2b64e4] // Refs: DY778LAVisitorBootstrap, NSMutableArray, NSProcessInfo
DYVal hook_or_fn_0x2b637c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    double d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled", arg1, arg2, arg3);
    if (!r1) goto label_0x2b63cc;
    r2 = hook_or_fn_0x2b5c00(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"paused");
    r4 = DYMsg(r3, @selector(boolValue));
    if (!r4) goto label_0x2b63e0;

label_0x2b63cc: ;
    if (!arg0) goto label_0x2b63d4;
    return (arg0[0x10])(arg0);

label_0x2b63d4: ;
    return arg0;

label_0x2b63e0: ;
    if (!g_data_0x88e668) goto label_0x2b6410;
    if (!arg0) goto label_0x2b63d4;
    r5 = DYMsg(g_data_0x88e668, @selector(waiters));
    r6 = DYMsg(arg0, @selector(copy));
    r7 = DYMsg(r5, @selector(addObject:), r6);
    goto label_0x2b64dc;

label_0x2b6410: ;
    r8 = hook_or_fn_0x2b60cc();
    r9 = DYMsg(r8, @selector(length));
    if (r9) goto label_0x2b63cc;
    if (g_data_0x88be6c != 1) goto label_0x2b6468;
    r10 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r11 = DYMsg(r10, @selector(systemUptime));
    if (d8 > d9) goto label_0x2b63cc;

label_0x2b6468: ;
    g_data_0x88be6c = 1;
    r12 = DYMsg(objc_getClass("DY778LAVisitorBootstrap"), @selector(new));
    g_data_0x88e668 = r12;
    r13 = DYMsg(r12, @selector(setRevision:), g_data_0x88e660);
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r15 = DYMsg(r12, @selector(setWaiters:), r14);
    if (!arg0) goto label_0x2b64d4;
    r16 = DYMsg(r12, @selector(waiters));
    r17 = DYMsg(arg0, @selector(copy));
    r18 = DYMsg(r16, @selector(addObject:), r17);
    r19 = DYMsg(r12, @selector(start:), 1);
    goto label_0x2b63d4;

label_0x2b64d4: ;
label_0x2b64dc: ;
    return (DYVal)DYVal();
}

// [0x2b64e4..0x2b6534] // GlobalBlock struct @ 0x745900
DYVal __global_block_invoke_0x2b64e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = hook_or_fn_0x2b5f24(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x2b652c;
    r2 = hook_or_fn_0x2b60cc(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(length));
    r4 = hook_or_fn_0x192488(((r3 == 0) ? DYVal(@"访客标识暂不可用，请稍后重试" ) : DYVal(@"直播访客标识已更新")), arg1, arg2, arg3);
    return r2;

label_0x2b652c: ;
    return v0;
}

// [0x2b82a4..0x2b832c] // Keys: DY778.LiveAnalysis | Refs: NSDictionary, NSError
DYVal hook_or_fn_0x2b82a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r2 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778.LiveAnalysis", arg0, r1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2b8328;
    return r2;

label_0x2b8328: ;
    return (DYVal)DYVal();
}

// [0x2b832c..0x2b8488] // Refs: NSMutableArray, NSString
DYVal hook_or_fn_0x2b832c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r2 = DYMsg(arg0, @selector(allKeys));
    r3 = DYMsg(r2, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r4) goto label_0x2b844c;

label_0x2b8398: ;
    if ((*DYVal(v8)) == @selector(cardActionDisabled)) goto label_0x2b83a8;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x2b83a8: ;
    r6 = hook_or_fn_0x2b8808(v8[0]);
    r7 = DYMsg(arg0, @selector(objectForKeyedSubscript:), v8[0]);
    r8 = hook_or_fn_0x2a18cc(r7, v8[0]);
    r9 = hook_or_fn_0x2b8808(r8, v8[0]);
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@=%@");
    r11 = DYMsg(r1, @selector(addObject:), r10);
    if ((0 + 1) < r4) goto label_0x2b839c;
    r12 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r12) goto label_0x2b8398;
    r13 = DYMsg(r1, @selector(componentsJoinedByString:), @"&");
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2b8484;
    return r13;

label_0x2b8484: ;

label_0x2b839c: ;
label_0x2b844c: ;
    return (DYVal)DYVal();
}

// [0x2b8488..0x2b8628] // Refs: JSContext, NSArray
DYVal hook_or_fn_0x2b8488(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x58, local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = DYMsg(objc_getClass("JSContext"), @selector(new));
    r2 = hook_or_fn_0x2566d8(r1, v30, arg2, arg3);
    r3 = DYMsg(r1, @selector(evaluateScript:), r2);
    r4 = hook_or_fn_0x256170(13, v30, r2, arg3);
    r5 = DYMsg(r1, @selector(objectForKeyedSubscript:), r4);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 2);
    r7 = DYMsg(r5, @selector(callWithArguments:), r6);
    r8 = DYMsg(r1, @selector(exception));
    if (r8) goto label_0x2b858c;
    r9 = DYMsg(r7, @selector(isString));
    if (!r9) goto label_0x2b858c;
    r10 = DYMsg(r7, @selector(toString));
    goto label_0x2b8590;

label_0x2b858c: ;
    r11 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    if (stack_chk_guard != arg0[0x40]) goto label_0x2b8624;
    return arg0;

label_0x2b8624: ;

label_0x2b8590: ;
    return (DYVal)DYVal();
}

// [0x2b8628..0x2b8808] // Refs: NSMutableData, NSMutableURLRequest, NSOperationQueue, NSString
DYVal hook_or_fn_0x2b8628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v30;
    if (!*(arg0 + 0x40)) goto label_0x2b87fc;
    r1 = DYMsg(*(arg0 + 0x40), @selector(generation));
    if (r1 != arg0[0x48]) goto label_0x2b87fc;
    r2 = DYMsg(*(arg0 + 0x40), @selector(reply));
    if (!r2) goto label_0x2b87fc;
    r3 = DYMsg(*(arg0 + 0x40), @selector(current));
    if (!(r3 & 1)) goto label_0x2b87d4;
    r4 = DYMsg(arg0[0x20], @selector(length));
    if (!r4) goto label_0x2b87dc;
    r5 = DYMsg(arg0[0x28], @selector(absoluteString));
    r6 = hook_or_fn_0x2b8808(arg0[0x20], v30, arg2, arg3);
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@?%@&a_bogus=%@");
    r8 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r7);
    r9 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:), r8);
    r10 = DYMsg(r9, @selector(setValue:forHTTPHeaderField:), @"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36", @"User-Agent");
    r11 = DYMsg(r9, @selector(setValue:forHTTPHeaderField:), @"https://live.douyin.com/", @"Referer");
    r12 = DYMsg(r9, @selector(setValue:forHTTPHeaderField:), @"application/json", @"Accept");
    r13 = hook_or_fn_0x2b8864(r9, arg0[0x38], arg0[0x28], @"Accept");
    r14 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r15 = DYMsg(objc_getClass("NSURLSession"), @selector(sessionWithConfiguration:delegate:delegateQueue:), arg0[0x38], *(arg0 + 0x40), r14);
    r16 = DYMsg(*(arg0 + 0x40), @selector(setSession:), r15);
    r17 = DYMsg(objc_getClass("NSMutableData"), @selector(new));
    r18 = DYMsg(*(arg0 + 0x40), @selector(setData:), r17);
    r19 = DYMsg(*(arg0 + 0x40), @selector(session));
    r20 = DYMsg(r19, @selector(dataTaskWithRequest:), r9);
    r21 = DYMsg(r20, @selector(resume));
    goto label_0x2b87f8;
    goto label_0x2b87e8;

label_0x2b87dc: ;

label_0x2b87e8: ;
    r22 = hook_or_fn_0x2b82a4();
    r23 = DYMsg(*(arg0 + 0x40), @selector(finish:error:), 0, r22);

label_0x2b87fc: ;
    return *(arg0 + 0x40);

label_0x2b87d4: ;
label_0x2b87f8: ;
    return (DYVal)DYVal();
}

// [0x2b8808..0x2b8864] // Refs: NSCharacterSet
DYVal hook_or_fn_0x2b8808(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~");
    r2 = DYMsg(arg0, @selector(stringByAddingPercentEncodingWithAllowedCharacters:), r1);
    return r2;
}

// [0x2b8864..0x2b890c] // Refs: NSHTTPCookie
DYVal hook_or_fn_0x2b8864(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg1, @selector(HTTPCookieStorage));
    r2 = DYMsg(r1, @selector(cookiesForURL:), arg2);
    r3 = DYMsg(objc_getClass("NSHTTPCookie"), @selector(requestHeaderFieldsWithCookies:), r2);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"Cookie");
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x2b88f0;
    r6 = DYMsg(arg0, @selector(setValue:forHTTPHeaderField:), r4, @"Cookie");
    r7 = DYMsg(arg0, @selector(setHTTPShouldHandleCookies:), 0);
    return arg0;

label_0x2b88f0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAClient

@implementation DY778LAClient

// [0x2b6534..0x2b6610]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAClient")), @selector(init));
    if (!r1) goto label_0x2b65e4;
    *&local_0x28 = /* weak */ r1;
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r4 = DYMsg(r2, @selector(addObserverForName:object:queue:usingBlock:), @"DY778LAWillInvalidateCredentialsNotification", 0, r3, &local_0x0);
    r5 = DYMsg(r1, @selector(setCredentialObserver:), r4);

label_0x2b65e4: ;
    return r1;
    goto label_0x2b6608;
    r6 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x2b6608: ;
    return (id)DYVal();
}

// [0x2b6610..0x2b6630]
- (id)initForPublicAudience {
    DYVal r1;
    DYVal v0;
    r1 = DYMsg(self, @selector(init));
    if (!r1) goto label_0x2b6628;
    *(r1 + 0xa) = 1;

label_0x2b6628: ;
    return v0;
}

// [0x2b6630..0x2b6690]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5;
    if (!self[0x68]) goto label_0x2b666c;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self[0x68]);

label_0x2b666c: ;
    r3 = hook_or_fn_0x2a77dc(self[0x60]);
    r4 = DYMsg(self[0x10], @selector(invalidateAndCancel));
    r5 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAClient")), @selector(dealloc));
    return;
}

// [0x2b6690..0x2b6704]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(self, @selector(generation));
    r2 = DYMsg(self, @selector(setGeneration:), (r1 + 1));
    r3 = DYMsg(self, @selector(attempt));
    r4 = DYMsg(self, @selector(setAttempt:), (r3 + 1));
    r5 = DYMsg(self, @selector(setReply:), 0);
    r6 = DYMsg(self, @selector(nativeTask));
    r7 = hook_or_fn_0x2a77dc(r6, 0);
    r8 = DYMsg(self, @selector(setNativeTask:), 0);
    r9 = DYMsg(self, @selector(session));
    r10 = DYMsg(r9, @selector(invalidateAndCancel));
    r11 = DYMsg(self, @selector(setSession:), 0);
    DYMsg(self, @selector(setData:), 0);
    return;
}

// [0x2b6704..0x2b67e0]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(publicAudienceOnly));
    if (!r1) goto label_0x2b674c;
    r2 = DYMsg(self, @selector(route));
    r3 = DYMsg(r2, @selector(isEqual:), @"audience");
    if (!r3) goto label_0x2b6758;
    r4 = hook_or_fn_0x2b5f28(r3, @"audience");
    goto label_0x2b675c;

label_0x2b674c: ;
    r5 = hook_or_fn_0x2b5f24();
    goto label_0x2b6760;

label_0x2b6758: ;

label_0x2b6760: ;
    r6 = DYMsg(self, @selector(reply));
    if (!r6) goto label_0x2b67d0;
    if (!0) goto label_0x2b67d0;
    r7 = DYMsg(self, @selector(owner));
    r8 = hook_or_fn_0x191df0(r7);
    r9 = DYMsg(r7, @selector(isEqual:), ((r8 == 0) ? DYVal(@"" ) : DYVal(r8)));
    if (!r9) goto label_0x2b67c4;
    r10 = DYMsg(self, @selector(credentialRevision));
    goto label_0x2b67c8;

label_0x2b67c4: ;
    return 0;

label_0x2b675c: ;
label_0x2b67c8: ;
label_0x2b67d0: ;
    return (BOOL)DYVal();
}

// [0x2b67e0..0x2b6868]
- (void)finish:(id)finish error:(id)error {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(reply));
    r2 = DYMsg(self, @selector(current));
    if ((r2 & 1)) goto label_0x2b6844;
    r3 = hook_or_fn_0x2b82a4(409, @"账号或凭据已变化，请重新打开面板", finish, error);
    r4 = DYMsg(self, @selector(cancel));
    if (!r1) goto label_0x2b6854;
    (r1[0x10])(r1, 0, r3, error);
    return;
    return;

label_0x2b6844: ;
label_0x2b6854: ;
    return;
}

// [0x2b6868..0x2b6bb4]
- (void)get:(id)get params:(id)params completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x0, local_0x30, local_0x60;
    DYVal v0, v30;
    double d10 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(cancel));
    r2 = DYMsg(@{@"audience": @"/webcast/ranklist/audience/", @"club": @"/webcast/fansclub/homepage/", @"hot": @"/webcast/ranklist/hot", @"rank": @"/webcast/ranklist/popularity/", @"room": @"/webcast/room/info_by_user/", @"room-detail": @"/webcast/room/web/enter/"}, @selector(objectForKeyedSubscript:), get);
    if (!r2) goto label_0x2b6b24;
    r3 = DYMsg(self, @selector(setReply:), completion);
    r4 = DYMsg(self, @selector(setRoute:), get);
    r5 = DYMsg(params, @selector(copy));
    r6 = DYMsg(self, @selector(setParams:), ((r5 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r5)));
    r7 = DYMsg(@{@"audience": @"/webcast/ranklist/audience/", @"club": @"/webcast/fansclub/homepage/", @"hot": @"/webcast/ranklist/hot", @"rank": @"/webcast/ranklist/popularity/", @"room": @"/webcast/room/info_by_user/", @"room-detail": @"/webcast/room/web/enter/"}, @selector(objectForKeyedSubscript:), get);
    r8 = DYMsg(self, @selector(setWebPath:), r7);
    r9 = DYMsg(self, @selector(setWebStarted:), 0);
    r10 = hook_or_fn_0x191df0(r9, v30, 0, params);
    r11 = DYMsg(self, @selector(setOwner:), ((r10 == 0) ? DYVal(@"" ) : DYVal(r10)));
    r12 = DYMsg(self, @selector(setCredentialRevision:), g_data_0x88e660);
    r13 = DYMsg(self, @selector(current));
    if (!(r13 & 1)) goto label_0x2b6b50;
    r14 = DYMsg(self, @selector(generation));
    *&local_0x60 = /* weak */ self;
    r15 = DYCallSDK(dispatch_time, 0, 0x60db88400, g_data_0x88e660, params);
    r16 = DYCallSDK(dispatch_after, r15, dispatch_main_q, &local_0x30, params);
    r17 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r18 = DYMsg(r17, @selector(systemUptime));
    r19 = DYMsg(get, @selector(isEqual:), @"rank");
    r20 = DYMsg(get, @selector(isEqual:), @"hot");
    r21 = DYMsg(get, @selector(isEqual:), @"audience");
    g_data_0x88e678 = ((d8 + d10) + 0.4);
    r22 = DYMsg(get, @selector(isEqual:), @"rank");
    if (!r22) goto label_0x2b6a8c;
    g_data_0x88e680 = ((d8 + d10) + 5);

label_0x2b6a8c: ;
    r23 = DYMsg(get, @selector(isEqual:), @"hot");
    if (!r23) goto label_0x2b6aa8;
    g_data_0x88e688 = (d8 + 5);

label_0x2b6aa8: ;
    r24 = DYMsg(get, @selector(isEqual:), @"audience");
    if (!r24) goto label_0x2b6ac8;
    g_data_0x88e690 = (d8 + 3);

label_0x2b6ac8: ;
    r25 = DYCallSDK(dispatch_time, 0);
    r26 = DYCallSDK(dispatch_after, r25, dispatch_main_q, &local_0x0);
    goto label_0x2b6b74;

label_0x2b6b24: ;
    if (!completion) goto label_0x2b6b74;
    r27 = hook_or_fn_0x2b82a4(400, @"直播分析请求无效");
    (completion[0x10])(completion, 0, r27);
    return;
    goto label_0x2b6b70;

label_0x2b6b50: ;
    r28 = hook_or_fn_0x2b82a4(409, @"账号正在切换，请稍后刷新");
    r29 = DYMsg(r25, @selector(finish:error:), 0, r28);
    return;
    goto label_0x2b6ba4;
    goto label_0x2b6ba4;

label_0x2b6ba4: ;
    r30 = __Unwind_Resume(v0);

label_0x2b6b70: ;
label_0x2b6b74: ;
    return;
}

// [0x2b6bb4..0x2b6f10]
- (void)startNative:(NSUInteger)startNative {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x0, local_0x38, local_0x40;
    DYVal v0, v2, v29;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x2b6c04;
    *(v29 - 0x68) = /* weak */ self;
    r2 = DYMsg(self, @selector(route));
    r3 = DYMsg(r2, @selector(isEqual:), @"rank");
    if (!(r3 & 1)) goto label_0x2b6c34;
    goto label_0x2b6c7c;
    r4 = hook_or_fn_0x2b82a4(409, @"账号或凭据已变化", @"rank");
    r5 = DYMsg(self, @selector(finish:error:), 0, r4);
    return;

label_0x2b6c34: ;
    r6 = DYMsg(self, @selector(route));
    r7 = DYMsg(r6, @selector(isEqual:), @"room-detail");
    if (!(r7 & 1)) goto label_0x2b6c64;
    goto label_0x2b6c78;

label_0x2b6c64: ;
    r8 = DYMsg(self, @selector(webPath));
    r9 = DYMsg(self, @selector(params));
    r10 = DYMsg(r9, @selector(mutableCopy));
    r11 = DYMsg(self, @selector(route));
    r12 = DYMsg(r11, @selector(isEqual:), @"rank");
    if (!r12) goto label_0x2b6cdc;
    r13 = DYMsg(r10, @selector(removeObjectsForKeys:), @[@"rank_type", @"count", @"offset"]);
    r14 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), @"3", @"ranklist_type");

label_0x2b6cdc: ;
    r15 = DYMsg(self, @selector(route));
    r16 = DYMsg(r15, @selector(isEqual:), @"hot");
    if (!r16) goto label_0x2b6d20;
    r17 = DYMsg(r10, @selector(removeObjectsForKeys:), @[@"room_id", @"anchor_id", @"sec_anchor_id", @"rank_type", @"ranklist_type", @"count", @"offset"]);
    r18 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), @"6383", @"aid");

label_0x2b6d20: ;
    r19 = hook_or_fn_0x2a6f84();
    r20 = DYMsg(r19, @selector(stringByAppendingString:), r8);
    r21 = DYMsg(self, @selector(params));
    r22 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"room_id");
    r23 = hook_or_fn_0x2a1c1c(r22, @"room_id");
    r24 = hook_or_fn_0x2d7d44(r20, @"room_id");
    if (!r24) goto label_0x2b6d9c;
    r25 = hook_or_fn_0x2dad14(r23, @"room_id");
    goto label_0x2b6da0;

label_0x2b6d9c: ;

label_0x2b6da0: ;
    r26 = DYMsg(self, @selector(owner));
    r27 = DYMsg(r26, @selector(length));
    r28 = DYMsg(self, @selector(setAuthenticated:), v2);
    r29 = DYMsg(self, @selector(authenticated));
    if (!(r29 & 1)) goto label_0x2b6ea0;
    r30 = DYMsg(self, @selector(attempt));
    r31 = DYMsg(self, @selector(setAttempt:), (r30 + 1));
    r32 = hook_or_fn_0x2a74c4(r8, r10, &local_0x40, &local_0x38);
    if (!(r32 & 1)) goto label_0x2b6eac;
    r33 = DYMsg(self, @selector(setNativeTask:), 0);
    r34 = DYCallSDK(dispatch_time, 0, 0x218711a00, 0, &local_0x38);
    r35 = DYCallSDK(dispatch_after, r34, dispatch_main_q, &local_0x0, &local_0x38);
    goto label_0x2b6eb4;

label_0x2b6ea0: ;
    r36 = DYMsg(r34, @selector(startWeb));
    goto label_0x2b6ec0;

label_0x2b6eac: ;
    r37 = DYMsg(r34, @selector(startWeb));

label_0x2b6eb4: ;
    return;
    goto label_0x2b6ee0;

label_0x2b6ee0: ;
    goto label_0x2b6f08;
    goto label_0x2b6f04;
    goto label_0x2b6f04;
    goto label_0x2b6f04;
    goto label_0x2b6f04;
    goto label_0x2b6f04;

label_0x2b6f04: ;
    r38 = __Unwind_Resume(v0);

label_0x2b6c04: ;
label_0x2b6c78: ;
label_0x2b6c7c: ;
label_0x2b6ec0: ;
label_0x2b6f08: ;
    return;
}

// [0x2b6f10..0x2b6fd4]
- (void)startWeb {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYMsg(self, @selector(webStarted));
    if ((r1 & 1)) goto label_0x2b6f94;
    r2 = DYMsg(self, @selector(reply));
    if (!r2) goto label_0x2b6f94;
    r3 = DYMsg(self, @selector(current));
    if (!(r3 & 1)) goto label_0x2b6f9c;
    r4 = DYMsg(self, @selector(setWebStarted:), 1);
    r5 = DYMsg(self, @selector(generation));
    *(v29 - 0x18) = /* weak */ self;
    r6 = hook_or_fn_0x2b637c(&local_0x8, (v29 - 0x18), 1);

label_0x2b6f94: ;
    return;
    r7 = hook_or_fn_0x2b82a4(409, @"账号或凭据已变化");
    r8 = DYMsg(&local_0x8, @selector(finish:error:), 0, r7);
    return;
    r9 = __Unwind_Resume(r7, @"账号或凭据已变化", 0, r7);

label_0x2b6f9c: ;
    return;
}

// [0x2b6fd4..0x2b7840]
- (void)readWeb:(NSUInteger)readWeb {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x110, local_0x150, local_0x200, local_0x2b0, local_0x2d8, local_0x40, local_0x8f, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(route));
    r2 = DYMsg(r1, @selector(isEqual:), @"hot");
    r3 = DYMsg(self, @selector(webPath));
    r4 = DYMsg(((r2 != 0) ? DYVal(@"https) : DYVal(//webcast.amemv.com" : @"https://live.douyin.com")), @selector(stringByAppendingString:), r3);
    r5 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r4);
    r6 = DYMsg(objc_getClass("NSURLSessionConfiguration"), @selector(ephemeralSessionConfiguration));
    r7 = DYMsg(r6, @selector(setURLCache:), 0);
    r8 = DYMsg(r6, @selector(setURLCredentialStorage:), 0);
    r9 = DYMsg(r6, @selector(setTimeoutIntervalForRequest:), 0);
    r10 = DYMsg(r6, @selector(setTimeoutIntervalForResource:), 0);
    r11 = hook_or_fn_0x2b5f2c(r6, r5, &local_0x8f);
    r12 = DYMsg(self, @selector(setAuthenticated:), 0);
    r13 = hook_or_fn_0x2b60cc(r12, r5, 0);
    r14 = DYMsg(r6, @selector(HTTPCookieStorage));
    r15 = DYMsg(r14, @selector(cookiesForURL:), r5);
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (!r16) goto label_0x2b738c;

label_0x2b72f0: ;
    if ((*DYVal(v8)) == g_data_0x79ad88) goto label_0x2b7300;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x2b7300: ;
    r18 = DYMsg(v8[0], @selector(name));
    r19 = DYMsg(r18, @selector(isEqual:), @"msToken");
    if (!r19) goto label_0x2b7370;
    r20 = DYMsg(v8[0], @selector(value));
    r21 = DYMsg(r20, @selector(length));
    if (r21 < 0x50) goto label_0x2b736c;
    r22 = DYMsg(v8[0], @selector(value));
    r23 = DYMsg(r22, @selector(length));
    if (r23 < 0x101) goto label_0x2b74ec;
    goto label_0x2b7374;
    if ((0 + 1) < r16) goto label_0x2b72f4;
    r24 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, (v29 - 0xe0), 16);
    if (r24) goto label_0x2b72f0;
    r25 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithCapacity:), 108);
    if (!107) goto label_0x2b73e8;

label_0x2b73c8: ;
    r26 = DYCallSDK(arc4random_uniform, 64);
    r27 = DYMsg(r25, @selector(appendFormat:), @"%c");
    if ((107 - 1)) goto label_0x2b73c8;

label_0x2b73e8: ;
    r28 = DYMsg(r25, @selector(appendString:), @"=");
    r29 = DYMsg(r24, @selector(host));
    r30 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2d8, &local_0x2b0, 5);
    r31 = DYMsg(objc_getClass("NSHTTPCookie"), @selector(cookieWithProperties:), r30);
    if (!r31) goto label_0x2b74e4;
    r32 = DYMsg(v8[0], @selector(HTTPCookieStorage));
    r33 = DYMsg(r32, @selector(setCookie:), r31);

label_0x2b74e4: ;
    goto label_0x2b7508;

label_0x2b74ec: ;
    r34 = DYMsg(v8[0], @selector(value));

label_0x2b7508: ;
    r35 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x200, &local_0x150, 22);
    r36 = DYMsg(r35, @selector(mutableCopy));
    r37 = DYMsg(self, @selector(params));
    r38 = DYMsg(r36, @selector(addEntriesFromDictionary:), r37);
    r39 = DYMsg(self, @selector(route));
    r40 = DYMsg(r39, @selector(isEqual:), @"hot");
    if (!r40) goto label_0x2b7598;
    r41 = DYMsg(r36, @selector(removeObjectsForKeys:), @[@"room_id", @"anchor_id", @"sec_anchor_id", @"rank_type", @"ranklist_type", @"count", @"offset"]);

label_0x2b7598: ;
    r42 = DYMsg(self, @selector(route));
    r43 = DYMsg(r42, @selector(isEqual:), @"rank");
    if (!r43) goto label_0x2b75ec;
    r44 = DYMsg(r36, @selector(removeObjectsForKeys:), @[@"ranklist_type", @"rank_type", @"count", @"offset"]);
    r45 = hook_or_fn_0x2a72cc(r44, @[@"ranklist_type", @"rank_type", @"count", @"offset"]);
    r46 = DYMsg(r36, @selector(setObject:forKeyedSubscript:), r45, @"sec_user_id");

label_0x2b75ec: ;
    r47 = DYMsg(self, @selector(route));
    r48 = DYMsg(r47, @selector(isEqual:), @"audience");
    if (!r48) goto label_0x2b7778;
    r49 = DYMsg(self, @selector(params));
    r50 = DYMsg(r49, @selector(objectForKeyedSubscript:), @"rank_type");
    r51 = hook_or_fn_0x2a19ac(r50, @"rank_type");
    r52 = DYMsg(r51, @selector(isEqual:), @"18");
    r53 = DYMsg(self, @selector(params));
    r54 = DYMsg(r53, @selector(objectForKeyedSubscript:), @"sec_anchor_id");
    r55 = hook_or_fn_0x2a18cc(r54, @"sec_anchor_id");
    r56 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x110, &local_0xd0, 8);
    r57 = DYMsg(r36, @selector(addEntriesFromDictionary:), r56);

label_0x2b7778: ;
    r58 = hook_or_fn_0x2b832c(r36);
    *(v29 - 0xe0) = /* weak */ self;
    r59 = DYCallSDK(dispatch_get_global_queue, 25, 0);
    r60 = DYCallSDK(dispatch_async, r59, &local_0x40);
    if (stack_chk_guard != &hook_or_fn_0x2b8488) goto label_0x2b783c;
    return;

label_0x2b783c: ;

label_0x2b72f4: ;
label_0x2b736c: ;
label_0x2b7370: ;
label_0x2b7374: ;
label_0x2b738c: ;
    return;
}

// [0x2b7840..0x2b78b8]
- (void)URLSession:(id)URLSession task:(id)task willPerformHTTPRedirection:(id)willPerformHTTPRedirection newRequest:(id)newRequest completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4;
    r1 = (completionHandler[0x10])(completionHandler, 0, URLSession, task);
    r2 = DYMsg(self, @selector(session));
    if (URLSession == r2) goto label_0x2b7890;
    return;

label_0x2b7890: ;
    r3 = hook_or_fn_0x2b82a4(403, @"当前直播会话需要验证，请稍后刷新");
    r4 = DYMsg(self, @selector(finish:error:), 0, r3);
    return;
}

// [0x2b78b8..0x2b79e8]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveResponse:(id)didReceiveResponse completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, didReceiveResponse, r1, URLSession, dataTask);
    if (!(r2 & 1)) goto label_0x2b78f4;
    r3 = DYMsg(didReceiveResponse, @selector(statusCode));
    goto label_0x2b78f8;

label_0x2b78f4: ;

label_0x2b78f8: ;
    r4 = DYMsg(self, @selector(session));
    if (URLSession != r4) goto label_0x2b7940;
    if (0 != 0xc8) goto label_0x2b7940;
    r5 = DYMsg(didReceiveResponse, @selector(expectedContentLength));
    (completionHandler[0x10])(completionHandler, (r5 <= 0x400000));
    return;
    if (r5 > 0x400000) goto label_0x2b7948;
    goto label_0x2b79d4;
    (completionHandler[0x10])(completionHandler, 0);
    return;

label_0x2b7948: ;
    r6 = DYMsg(self, @selector(session));
    if (URLSession != r6) goto label_0x2b79d4;
    if (0 != 0x191) goto label_0x2b798c;
    r7 = hook_or_fn_0x2b82a4(401, @"当前账号会话已失效，请重新登录抖音");
    goto label_0x2b79b8;
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"HTTP %ld · 读取失败，点击重试");
    r9 = hook_or_fn_0x2b82a4(0, r8, @"HTTP %ld · 读取失败，点击重试");
    r10 = DYMsg(self, @selector(finish:error:), 0, r9);
    if (0 == 0x191) goto label_0x2b79d4;
    return;

label_0x2b7940: ;
label_0x2b798c: ;
label_0x2b79b8: ;
label_0x2b79d4: ;
    return;
}

// [0x2b79e8..0x2b7a9c]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveData:(id)didReceiveData {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(session));
    if (URLSession != r1) goto label_0x2b7a90;
    r2 = DYMsg(self, @selector(data));
    r3 = DYMsg(r2, @selector(length));
    r4 = DYMsg(didReceiveData, @selector(length));
    if ((r4 + r3) <= 0x400000) goto label_0x2b7a74;
    r5 = hook_or_fn_0x2b82a4(413, @"响应过大，已停止读取", URLSession, dataTask);
    r6 = DYMsg(self, @selector(finish:error:), 0, r5);
    goto label_0x2b7a8c;

label_0x2b7a74: ;
    r7 = DYMsg(self, @selector(data));
    r8 = DYMsg(r7, @selector(appendData:), didReceiveData);

label_0x2b7a90: ;
    return;

label_0x2b7a8c: ;
    return;
}

// [0x2b7a9c..0x2b818c] // Keys: DY778.LiveAnalysis
- (void)URLSession:(id)URLSession task:(id)task didCompleteWithError:(id)didCompleteWithError {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74;
    DYVal local_0x60, local_0xa0, local_0xe0, local_0xe8, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(session));
    if (URLSession != r1) goto label_0x2b816c;
    if (!didCompleteWithError) goto label_0x2b7b3c;
    r2 = DYMsg(didCompleteWithError, @selector(code));
    r3 = DYMsg(didCompleteWithError, @selector(code));
    r4 = hook_or_fn_0x2b82a4(r2, ((r3 == -0x3e9) ? DYVal(@"读取超时，请点击重试" ) : DYVal(@"连接未完成，请点击重试")), URLSession, task);
    r5 = DYMsg(self, @selector(finish:error:), 0, r4);
    goto label_0x2b8168;

label_0x2b7b3c: ;
    r6 = DYMsg(self, @selector(data));
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x2b7b88;
    r8 = DYMsg(self, @selector(data));
    r9 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r8, 0, 0);
    goto label_0x2b7b8c;

label_0x2b7b88: ;
    r10 = hook_or_fn_0x2a1934(0);
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"data");
    r12 = hook_or_fn_0x2a1934(r11, @"data");
    r13 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"status_code");
    r14 = hook_or_fn_0x2a19ac(r13, @"status_code");
    r15 = DYMsg(@[@"8", @"20003", @"20011"], @selector(containsObject:), r14);
    if (!(r15 & 1)) goto label_0x2b7c0c;
    goto label_0x2b7c3c;

label_0x2b7c0c: ;
    r16 = DYMsg(r14, @selector(isEqual:), @"403");
    if (!(r16 & 1)) goto label_0x2b7c24;
    goto label_0x2b7c3c;

label_0x2b7c24: ;
    r17 = DYMsg(r14, @selector(isEqual:), @"429");

label_0x2b7c3c: ;
    r18 = DYMsg(r14, @selector(isEqual:), @"0");
    if ((r18 & 1)) goto label_0x2b7e20;
    r19 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 2);
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r20) goto label_0x2b7e10;

label_0x2b7cac: ;

label_0x2b7cb0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2b7cc0;
    r21 = DYCallSDK(objc_enumerationMutation, r19);

label_0x2b7cc0: ;
    r22 = DYMsg(@[@"message", @"status_msg", @"prompts"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xf0, 16);
    if (!r22) goto label_0x2b7df4;

label_0x2b7ce4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2b7cf4;
    r23 = DYCallSDK(objc_enumerationMutation, @[@"message", @"status_msg", @"prompts"]);

label_0x2b7cf4: ;
    r24 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r25 = hook_or_fn_0x2a18cc(r24, v8[0]);
    r26 = DYMsg(r25, @selector(length));
    if (r26 > 0x200) goto label_0x2b7d84;
    r27 = DYMsg(r25, @selector(lowercaseString));
    r28 = DYMsg(r27, @selector(containsString:), @"no permission");
    if ((r28 & 1)) goto label_0x2b7d7c;
    r29 = DYMsg(r27, @selector(containsString:), @"permission denied");
    if ((r29 & 1)) goto label_0x2b7d7c;
    r30 = DYMsg(r25, @selector(containsString:), @"无权限");
    if ((r30 & 1)) goto label_0x2b7d7c;
    r31 = DYMsg(r25, @selector(containsString:), @"没有权限");
    if (!(r31 & 1)) goto label_0x2b7d94;

label_0x2b7d7c: ;
    if ((0 + 1) < r22) goto label_0x2b7ce8;
    goto label_0x2b7de4;

label_0x2b7d94: ;
    if (403) goto label_0x2b7d80;
    r32 = DYMsg(r27, @selector(containsString:), @"doesn't login");
    if ((r32 & 1)) goto label_0x2b7dd4;
    r33 = DYMsg(r27, @selector(containsString:), @"not login");
    if ((r33 & 1)) goto label_0x2b7dd4;
    r34 = DYMsg(r25, @selector(containsString:), @"未登录");
    if (!r34) goto label_0x2b7ddc;

label_0x2b7dd4: ;
    goto label_0x2b7d80;

label_0x2b7ddc: ;
    goto label_0x2b7d80;
    r35 = DYMsg(@[@"message", @"status_msg", @"prompts"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xf0, 16);
    if (r35) goto label_0x2b7ce4;

label_0x2b7df4: ;
    if ((r27 + 1) < v8) goto label_0x2b7cb0;
    r36 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r36) goto label_0x2b7cac;

label_0x2b7e20: ;
    if (!0) goto label_0x2b7ea8;
    r37 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xe8, &local_0xe0, 1);
    r38 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778.LiveAnalysis", 0, r37);
    if (!r38) goto label_0x2b7ec8;
    r39 = DYMsg(r35, @selector(finish:error:), 0, r38);
    goto label_0x2b8164;

label_0x2b7ec8: ;
    r40 = hook_or_fn_0x2a1934((0 + 1));
    r41 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"status_code");
    r42 = hook_or_fn_0x2a19ac(r41, @"status_code");
    r43 = DYMsg(r42, @selector(isEqual:), @"10011");
    if (!r43) goto label_0x2b7f3c;
    r44 = hook_or_fn_0x2b82a4(422, @"接口参数校验未通过（10011），请稍后重试", @"10011");
    r45 = DYMsg(r35, @selector(finish:error:), 0, r44);
    goto label_0x2b815c;

label_0x2b7f3c: ;
    r46 = DYMsg(r42, @selector(isEqual:), @"0");
    if (!(r46 & 1)) goto label_0x2b80d8;
    r47 = DYMsg(r35, @selector(params));
    r48 = DYMsg(r47, @selector(objectForKeyedSubscript:), @"room_id");
    r49 = hook_or_fn_0x2a1c1c(r48, @"room_id");
    r50 = DYMsg(r35, @selector(route));
    r51 = DYMsg(r35, @selector(authenticated));
    r52 = hook_or_fn_0x2a8ce0((0 + 1), r50, r49, r51);
    if (!r52) goto label_0x2b8104;
    r53 = DYMsg(@[@"message", @"status_msg", @"prompts"], @selector(response));
    r54 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r55 = DYCallSDK(objc_opt_isKindOfClass, r53, r54, r49, r51);
    if (!(r55 & 1)) goto label_0x2b8020;
    r56 = DYMsg(r35, @selector(current));
    if (!r56) goto label_0x2b8024;
    r57 = DYMsg(@[@"message", @"status_msg", @"prompts"], @selector(response));
    r58 = DYMsg(r35, @selector(owner));
    r59 = hook_or_fn_0x2b615c(r57, r58, r49, r51);

label_0x2b8024: ;
    r60 = DYMsg(r52, @selector(mutableCopy));
    r61 = DYMsg(r35, @selector(route));
    r62 = DYMsg(r61, @selector(isEqual:), @"audience");
    if (!r62) goto label_0x2b80c8;
    r63 = DYMsg(r35, @selector(params));
    r64 = DYMsg(r63, @selector(objectForKeyedSubscript:), @"rank_type");
    r65 = hook_or_fn_0x2a19ac(r64, @"rank_type");
    r66 = DYMsg(r65, @selector(isEqual:), @"18");
    r67 = DYMsg(r60, @selector(setObject:forKeyedSubscript:), ((r66 != 0) ? DYVal(@"18" ) : DYVal(@"30")), @"dy778_rank_type");
    r68 = DYMsg(r35, @selector(finish:error:), r60, 0);
    goto label_0x2b8124;
    r69 = DYMsg(r42, @selector(length));
    if (!r69) goto label_0x2b8130;
    r70 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"直播接口暂不可用（%@），点击重试");
    goto label_0x2b8138;

label_0x2b8104: ;
    r71 = hook_or_fn_0x2b82a4(502, @"接口未返回对应房间的数据，请重新刷新");
    r72 = DYMsg(r64, @selector(finish:error:), 0, r71);
    goto label_0x2b815c;

label_0x2b8130: ;

label_0x2b8138: ;
    r73 = hook_or_fn_0x2b82a4(502, @"接口未返回有效数据，请稍后重试");
    r74 = DYMsg(r64, @selector(finish:error:), 0, r73);
    if (!r69) goto label_0x2b8160;
    if (stack_chk_guard != v8) goto label_0x2b8188;
    return;

label_0x2b8188: ;

label_0x2b7b8c: ;
label_0x2b7ce8: ;
label_0x2b7d80: ;
label_0x2b7d84: ;
label_0x2b7de4: ;
label_0x2b7e10: ;
label_0x2b7ea8: ;
label_0x2b8020: ;
label_0x2b80c8: ;
label_0x2b80d8: ;
label_0x2b8124: ;
label_0x2b815c: ;
label_0x2b8160: ;
label_0x2b8164: ;
label_0x2b8168: ;
label_0x2b816c: ;
    return;
}

// [0x2b818c..0x2b8190]
- (id)session {
    return self->_session;
}

// [0x2b8190..0x2b81ac]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x2b81ac..0x2b81b0]
- (id)data {
    return self->_data;
}

// [0x2b81b0..0x2b81cc]
- (void)setData:(id)data {
    self->_data = data;
    return;
}

// [0x2b81cc..0x2b81d0]
- (id /* block */)reply {
    return self->_reply;
}

// [0x2b81d0..0x2b81d4]
- (void)setReply:(id /* block */)reply {
    self->_reply = reply;
    return;
}

// [0x2b81d4..0x2b81d8]
- (id)owner {
    return self->_owner;
}

// [0x2b81d8..0x2b81dc]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x2b81dc..0x2b81e0]
- (id)route {
    return self->_route;
}

// [0x2b81e0..0x2b81e4]
- (void)setRoute:(id)route {
    self->_route = route;
    return;
}

// [0x2b81e4..0x2b81e8]
- (id)webPath {
    return self->_webPath;
}

// [0x2b81e8..0x2b81ec]
- (void)setWebPath:(id)webPath {
    self->_webPath = webPath;
    return;
}

// [0x2b81ec..0x2b81f0]
- (id)params {
    return self->_params;
}

// [0x2b81f0..0x2b81f4]
- (void)setParams:(id)params {
    self->_params = params;
    return;
}

// [0x2b81f4..0x2b81f8]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x2b81f8..0x2b81fc]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x2b81fc..0x2b8200]
- (NSUInteger)credentialRevision {
    return self->_credentialRevision;
}

// [0x2b8200..0x2b8204]
- (void)setCredentialRevision:(NSUInteger)credentialRevision {
    self->_credentialRevision = credentialRevision;
    return;
}

// [0x2b8204..0x2b8208]
- (NSUInteger)attempt {
    return self->_attempt;
}

// [0x2b8208..0x2b820c]
- (void)setAttempt:(NSUInteger)attempt {
    self->_attempt = attempt;
    return;
}

// [0x2b820c..0x2b8210]
- (BOOL)authenticated {
    return self->_authenticated;
}

// [0x2b8210..0x2b8214]
- (void)setAuthenticated:(BOOL)authenticated {
    self->_authenticated = authenticated;
    return;
}

// [0x2b8214..0x2b8218]
- (BOOL)webStarted {
    return self->_webStarted;
}

// [0x2b8218..0x2b821c]
- (void)setWebStarted:(BOOL)webStarted {
    self->_webStarted = webStarted;
    return;
}

// [0x2b821c..0x2b8220]
- (BOOL)publicAudienceOnly {
    return self->_publicAudienceOnly;
}

// [0x2b8220..0x2b8224]
- (void)setPublicAudienceOnly:(BOOL)publicAudienceOnly {
    self->_publicAudienceOnly = publicAudienceOnly;
    return;
}

// [0x2b8224..0x2b8228]
- (id)nativeTask {
    return self->_nativeTask;
}

// [0x2b8228..0x2b8244]
- (void)setNativeTask:(id)nativeTask {
    self->_nativeTask = nativeTask;
    return;
}

// [0x2b8244..0x2b8248]
- (id)credentialObserver {
    return self->_credentialObserver;
}

// [0x2b8248..0x2b8264]
- (void)setCredentialObserver:(id)credentialObserver {
    self->_credentialObserver = credentialObserver;
    return;
}


@end
