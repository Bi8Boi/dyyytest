// ============================================================================
//  DY778RadarLinkResolver.mm
//  Subsystem : DY778 / Radar
//  Hierarchy : DY778RadarLinkResolver : NSObject <NSURLSessionDataDelegate>
//  Layout    : Binary Class @ 0x8863f8 | Instance Size: 48 bytes
//  Members   : 5 ivars, 9 properties, 17 methods, 6 helper/hook funcs
//  Class Refs: NSDictionary, NSHTTPURLResponse, NSMutableURLRequest, NSNumber, NSOperationQueue, NSString, NSURLSession, NSURLSessionConfiguration (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3099f4..0x309aec] // Refs: UIView
DYVal hook_or_fn_0x3099f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x309ad4;
    r3 = DYMsg(arg0, @selector(window));
    if (!r3) goto label_0x309ad0;
    r4 = DYMsg(arg0, @selector(isDescendantOfView:), arg1);
    if (!(r4 & 1)) goto label_0x309ad0;
    r5 = DYMsg(arg0, @selector(bounds));
    r6 = DYCallSDK(CGRectIsEmpty, r5, r1, arg1, arg3);
    if ((r6 & 1)) goto label_0x309ad4;
    if (!arg0) goto label_0x309a98;
    r7 = DYMsg(arg0, @selector(isHidden));
    if ((r7 & 1)) goto label_0x309ad0;
    r8 = DYMsg(arg0, @selector(alpha));
    if (d0 > 0.05) goto label_0x309ad0;
    if (arg0 == arg1) goto label_0x309a98;
    r9 = DYMsg(arg0, @selector(superview));
    if (r9) goto label_0x309a60;
    r10 = DYMsg(arg0, @selector(bounds));
    r11 = DYMsg(arg0, @selector(convertRect:toView:), arg1, arg3);
    r12 = DYMsg(arg1, @selector(bounds));
    r13 = DYCallSDK(CGRectIntersection, r12, r1, arg1, arg3);
    r14 = DYCallSDK(CGRectIsNull, r13, r1, arg1, arg3);
    goto label_0x309ad8;

label_0x309ad4: ;
    return 0;

label_0x309a60: ;
label_0x309a98: ;
label_0x309ad0: ;
label_0x309ad8: ;
    return (DYVal)DYVal();
}

// [0x309aec..0x309cec] // Refs: NSDictionary, NSNumber, NSString, UIControl
DYVal hook_or_fn_0x309aec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x309828(arg0, @"lynxProps", arg2, arg3);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x309c38;
    r4 = DYMsg(@[@"disabled", @"aria-disabled", @"ariaDisabled"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x309bec;

label_0x309b58: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x309b68;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"disabled", @"aria-disabled", @"ariaDisabled"]);

label_0x309b68: ;
    r6 = DYMsg(r1, @selector(objectForKeyedSubscript:), v8[0]);
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, v8[0]);
    if (!(r8 & 1)) goto label_0x309b9c;
    r9 = DYMsg(r6, @selector(boolValue));
    if ((r9 & 1)) goto label_0x309c7c;

label_0x309b9c: ;
    r10 = DYMsg(objc_getClass("NSString"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r6, r10);
    if (!(r11 & 1)) goto label_0x309bd4;
    r12 = DYMsg(r6, @selector(lowercaseString));
    r13 = DYMsg(@[@"true", @"1", @"disabled"], @selector(containsObject:), r12);
    if ((r13 & 1)) goto label_0x309c7c;
    if ((0 + 1) < r4) goto label_0x309b5c;
    r14 = DYMsg(@[@"disabled", @"aria-disabled", @"ariaDisabled"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r14) goto label_0x309b58;

label_0x309bec: ;
    r15 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"accessibility-status");
    r16 = hook_or_fn_0x3098c4(r15, @"accessibility-status");
    r17 = DYMsg(r16, @selector(isEqualToString:), @"disabled");
    if (!(r17 & 1)) goto label_0x309c38;
    goto label_0x309ccc;

label_0x309c38: ;
    r18 = hook_or_fn_0x309828(arg0, @"lynxAccessibilityStatus");
    r19 = hook_or_fn_0x3098c4(r18, @"lynxAccessibilityStatus");
    r20 = DYMsg(r19, @selector(isEqualToString:), @"disabled");
    if (!(r20 & 1)) goto label_0x309c88;
    goto label_0x309cc8;

label_0x309c7c: ;
    goto label_0x309cc8;
    r21 = hook_or_fn_0x309828(arg0, @"view");
    r22 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x309cc0;
    r24 = DYMsg(r21, @selector(isEnabled));
    goto label_0x309cc4;

label_0x309cc0: ;
    if (stack_chk_guard != v8) goto label_0x309ce8;
    return 1;

label_0x309ce8: ;

label_0x309b5c: ;
label_0x309bd4: ;
label_0x309c88: ;
label_0x309cc4: ;
label_0x309cc8: ;
label_0x309ccc: ;
    return (DYVal)DYVal();
}

// [0x309cec..0x309db0] // Refs: NSDictionary
DYVal hook_or_fn_0x309cec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x309828(arg0, @"eventSet", arg2, arg3);
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x309d88;
    r4 = DYMsg(@[@"tap", @"click"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x309d88;

label_0x309d48: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x309d58;
    r5 = DYCallSDK(objc_enumerationMutation, @[@"tap", @"click"]);
    r6 = DYMsg(r1, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    if (r6) goto label_0x309d90;
    if ((0 + 1) < r4) goto label_0x309d4c;
    r7 = DYMsg(@[@"tap", @"click"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x309d48;

label_0x309d88: ;
    goto label_0x309d94;
    if (stack_chk_guard != v8) goto label_0x309dac;
    return 0;

label_0x309dac: ;

label_0x309d4c: ;
label_0x309d58: ;
label_0x309d90: ;
label_0x309d94: ;
    return (DYVal)DYVal();
}

// [0x309db0..0x309e84]
DYVal hook_or_fn_0x309db0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    DYVal cond, stack_chk_guard, w8, w9;
    if (!arg0) goto label_0x309e70;
    r1 = DYCallSDK(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x309e70;
    r2 = DYCallSDK(method_getNumberOfArguments, r1, arg1, arg2, arg3);
    r3 = DYCallSDK(strlen, arg3, arg1, arg2, arg3);
    if (cond != 0) goto label_0x309e64;
    r4 = DYCallSDK(method_getReturnType, r1, &local_0x0, 32, arg3);
    r5 = hook_or_fn_0x309fb8(&local_0x0, &local_0x0, 32, arg3);
    r6 = DYCallSDK(strchr, arg2, (*DYVal(r5)), 32, arg3);
    if (!r6) goto label_0x309e70;
    r7 = DYCallSDK(strlen, arg3, (*DYVal(r5)), 32, arg3);
    if (0 >= r7) goto label_0x309e6c;
    r8 = DYCallSDK(method_getArgumentType, r1, (0 + 2), &local_0x0, 32);
    r9 = hook_or_fn_0x309fb8(&local_0x0, (0 + 2), &local_0x0, 32);
    if (arg3[0] == 0x71) goto label_0x309e48;
    if (arg3[0] != 0x42) goto label_0x309e54;
    if ((*DYVal(r9)) == 0x42) goto label_0x309e5c;
    if ((*DYVal(r9)) != 0x63) goto label_0x309e64;
    goto label_0x309e5c;
    if ((*DYVal(r9)) != 0x51) goto label_0x309e64;
    goto label_0x309e5c;

label_0x309e54: ;
    if (w8 != w9) goto label_0x309e64;

label_0x309e5c: ;
    goto label_0x309e04;

label_0x309e64: ;
    goto label_0x309e70;

label_0x309e6c: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x309e80;
    return 1;

label_0x309e80: ;

label_0x309e04: ;
label_0x309e48: ;
label_0x309e70: ;
    return (DYVal)DYVal();
}

// [0x309e84..0x309fb8]
DYVal hook_or_fn_0x309e84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal w1, w8, w9;
    if (!arg0) goto label_0x309f9c;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYCallSDK(object_getClass, arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x309db0(r2, r1, arg2, arg3);
    if (!(r3 & 1)) goto label_0x309ec8;
    goto label_0x309fa0;
    r4 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    if (!r4) goto label_0x309f74;
    r5 = DYMsg(r4, @selector(numberOfArguments));
    r6 = DYCallSDK(strlen, 1, r1, r1, arg3);
    if (r5 != (r6 + 2)) goto label_0x309f74;
    r7 = DYMsg(r4, @selector(methodReturnType));
    r8 = hook_or_fn_0x309fb8(r7, r1, r1, arg3);
    r9 = DYCallSDK(strchr, arg2, (*DYVal(r8)), r1, arg3);
    if (!r9) goto label_0x309f74;
    r10 = DYCallSDK(strlen, 1, (*DYVal(r8)), r1, arg3);
    if (0 >= r10) goto label_0x309f80;
    r11 = DYMsg(r4, @selector(getArgumentTypeAtIndex:), (0 + 2));
    r12 = hook_or_fn_0x309fb8(r11, (*DYVal(r8)), (0 + 2), arg3);
    if (DYVal(1)[0] == 0x71) goto label_0x309f58;
    if (DYVal(1)[0] != 0x42) goto label_0x309f64;
    if ((*DYVal(r12)) == 0x42) goto label_0x309f6c;
    if ((*DYVal(r12)) != 0x63) goto label_0x309f74;
    goto label_0x309f6c;
    if ((*DYVal(r12)) != 0x51) goto label_0x309f74;
    goto label_0x309f6c;

label_0x309f64: ;
    if (w8 != w9) goto label_0x309f74;

label_0x309f6c: ;
    goto label_0x309f10;

label_0x309f74: ;
    goto label_0x309fa0;

label_0x309f80: ;
    goto label_0x309f78;
    goto label_0x309f8c;

label_0x309f8c: ;
    if (w1 != 1) goto label_0x309fb4;
    r13 = DYCallSDK(objc_begin_catch);
    r14 = DYCallSDK(objc_end_catch, r13);

label_0x309f9c: ;
    return 0;

label_0x309fb4: ;
    r15 = __Unwind_Resume();

label_0x309ec8: ;
label_0x309f10: ;
label_0x309f58: ;
label_0x309f78: ;
label_0x309fa0: ;
    return (DYVal)DYVal();
}

// [0x309fb8..0x309ff8]
DYVal hook_or_fn_0x309fb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0) goto label_0x309fe8;

label_0x309fd0: ;
    if (!(*DYVal(arg0))) goto label_0x309fec;
    r1 = DYCallSDK(memchr, "rnNoORV", (*DYVal(arg0)), 8);
    if (!r1) goto label_0x309fec;
    if ((arg0 + 1)) goto label_0x309fd0;

label_0x309fe8: ;

label_0x309fec: ;
    return "";
}

#pragma mark - @implementation DY778RadarLinkResolver

@implementation DY778RadarLinkResolver

// [0x309ff8..0x30a178]
- (void)open:(id)open current:(id /* block */)current completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    r1 = DYMsg(self, @selector(setCompletion:), completion);
    r2 = DYMsg(self, @selector(setCurrent:), current);
    r3 = (current[0x10])(current, _cmd, current, current);
    if (!r3) goto label_0x30a150;
    r4 = hook_or_fn_0x30e3f4(open, current, current);
    if (!(r4 & 1)) goto label_0x30a150;
    r5 = DYMsg(objc_getClass("NSURLSessionConfiguration"), @selector(ephemeralSessionConfiguration));
    r6 = DYMsg(r5, @selector(setTimeoutIntervalForRequest:), current);
    r7 = DYMsg(r5, @selector(setTimeoutIntervalForResource:), current);
    r8 = DYMsg(r5, @selector(setHTTPCookieStorage:), 0);
    r9 = DYMsg(r5, @selector(setHTTPShouldSetCookies:), 0);
    r10 = DYMsg(r5, @selector(setURLCache:), 0);
    r11 = DYMsg(r5, @selector(setRequestCachePolicy:), 1);
    r12 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r13 = DYMsg(objc_getClass("NSURLSession"), @selector(sessionWithConfiguration:delegate:delegateQueue:), r5, self, r12);
    r14 = DYMsg(self, @selector(setSession:), r13);
    r15 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:), open);
    r16 = DYMsg(r15, @selector(setHTTPShouldHandleCookies:), 0);
    r17 = DYMsg(r15, @selector(setValue:forHTTPHeaderField:), @"Mozilla/5.0 (iPhone; CPU iPhone OS 16_0 like Mac OS X) AppleWebKit/605.1.15 Mobile/15E148", @"User-Agent");
    r18 = DYMsg(self, @selector(session));
    r19 = DYMsg(r18, @selector(dataTaskWithRequest:), r15);
    r20 = DYMsg(self, @selector(setTask:), r19);
    r21 = DYMsg(self, @selector(task));
    r22 = DYMsg(r21, @selector(resume));
    goto label_0x30a168;
    r23 = hook_or_fn_0x313cb0(-999, @"链接解析已暂停。", r19, @"User-Agent");
    r24 = DYMsg(r21, @selector(finish:error:), 0, r23);
    return;

label_0x30a150: ;
label_0x30a168: ;
    return;
}

// [0x30a178..0x30a224]
- (void)finish:(id)finish error:(id)error {
    DYVal r1, r2, r3, r4, r5;
    DYVal v30;
    r1 = DYMsg(self, @selector(completion));
    r2 = DYMsg(self, @selector(current));
    if (!r2) goto label_0x30a200;
    r3 = DYMsg(self, @selector(current));
    (r3[0x10])(r3, v30, finish, error);
    return;
    if ((r3 & 1)) goto label_0x30a200;
    r4 = hook_or_fn_0x313cb0(-999, @"链接解析已暂停。", finish, error);
    r5 = DYMsg(self, @selector(cancel));
    if (!r1) goto label_0x30a210;
    (r1[0x10])(r1, 0, r4, error);
    return;
    return;

label_0x30a200: ;
label_0x30a210: ;
    return;
}

// [0x30a224..0x30a26c]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(setCompletion:), 0);
    r2 = DYMsg(self, @selector(setCurrent:), 0);
    r3 = DYMsg(self, @selector(session));
    r4 = DYMsg(r3, @selector(invalidateAndCancel));
    r5 = DYMsg(self, @selector(setSession:), 0);
    DYMsg(self, @selector(setTask:), 0);
    return;
}

// [0x30a26c..0x30a444]
- (void)URLSession:(id)URLSession task:(id)task willPerformHTTPRedirection:(id)willPerformHTTPRedirection newRequest:(id)newRequest completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x8;
    r1 = DYMsg(newRequest, @selector(URL));
    r2 = hook_or_fn_0x30e62c(r1, &local_0x8, URLSession, task);
    r3 = DYMsg(self, @selector(completion));
    if (!r3) goto label_0x30a374;
    r4 = DYMsg(self, @selector(current));
    if (!r4) goto label_0x30a370;
    r5 = DYMsg(self, @selector(current));
    (r5[0x10])(r5, &local_0x8, URLSession, task);
    return;
    if (!(r5 & 1)) goto label_0x30a374;
    if (!r2) goto label_0x30a334;
    r6 = DYMsg(self, @selector(redirects));
    r7 = DYMsg(self, @selector(setRedirects:), (r6 + 1));
    if ((r6 + 1) < 9) goto label_0x30a3b8;
    r8 = (completionHandler[0x10])(completionHandler, 0, (r6 + 1), task);
    if (0) goto label_0x30a360;
    r9 = hook_or_fn_0x313cb0(400, @"分享链接跳转过多，请重新复制主页链接。", (r6 + 1), task);
    r10 = DYMsg(self, @selector(finish:error:), 0, r9);
    if (!0) goto label_0x30a398;
    goto label_0x30a3a0;
    r11 = (completionHandler[0x10])(completionHandler, 0, 0, r9);
    r12 = hook_or_fn_0x313cb0(-999, @"链接解析已暂停。", 0, r9);
    r13 = DYMsg(self, @selector(finish:error:), 0, r12);

label_0x30a398: ;

label_0x30a39c: ;
    return;
    r14 = DYMsg(r2, @selector(count));
    if (!r14) goto label_0x30a3d4;
    r15 = (completionHandler[0x10])(completionHandler, 0);
    r16 = DYMsg(self, @selector(finish:error:), r2, 0);
    goto label_0x30a3a0;

label_0x30a3d4: ;
    r17 = DYMsg(newRequest, @selector(URL));
    r18 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:), r17);
    r19 = DYMsg(r18, @selector(setHTTPShouldHandleCookies:), 0);
    r20 = DYMsg(newRequest, @selector(valueForHTTPHeaderField:), @"User-Agent");
    r21 = DYMsg(r18, @selector(setValue:forHTTPHeaderField:), r20, @"User-Agent");
    r22 = (completionHandler[0x10])(completionHandler, r18, r20, @"User-Agent");
    goto label_0x30a39c;

label_0x30a334: ;
label_0x30a360: ;
label_0x30a370: ;
label_0x30a374: ;
label_0x30a3a0: ;
label_0x30a3b8: ;
    return;
}

// [0x30a444..0x30a53c]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveResponse:(id)didReceiveResponse completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    (completionHandler[0x10])(completionHandler, 0, URLSession, dataTask);
    return;
    r1 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, didReceiveResponse, r1, URLSession, dataTask);
    if (!(r2 & 1)) goto label_0x30a484;
    r3 = DYMsg(didReceiveResponse, @selector(statusCode));

label_0x30a484: ;
    r4 = DYMsg(didReceiveResponse, @selector(URL));
    r5 = hook_or_fn_0x30e62c(r4, &local_0x8);
    if ((r3 - 0x190) > -0xc9) goto label_0x30a4e8;
    r6 = hook_or_fn_0x313cb0(((r3 == 0) ? DYVal(502 ) : DYVal(r3)), @"分享链接暂不可用，请检查链接后重试。");

label_0x30a4e8: ;
    if (r6) goto label_0x30a518;
    r7 = DYMsg(r5, @selector(count));
    if (!r7) goto label_0x30a4fc;
    goto label_0x30a518;

label_0x30a4fc: ;
    r8 = hook_or_fn_0x313cb0(404, @"链接未返回用户标识，请从对方主页重新复制分享链接。");

label_0x30a518: ;
    r9 = DYMsg(self, @selector(finish:error:), ((r8 == 0) ? DYVal(r5 ) : DYVal(0)), r8);
    return;
}

// [0x30a53c..0x30a5a8]
- (void)URLSession:(id)URLSession task:(id)task didCompleteWithError:(id)didCompleteWithError {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(completion));
    if (!r1) goto label_0x30a59c;
    if (didCompleteWithError) goto label_0x30a590;
    r2 = hook_or_fn_0x313cb0(502, @"无法展开主页分享链接。", URLSession, task);
    r3 = DYMsg(self, @selector(finish:error:), 0, r2);
    if (didCompleteWithError) goto label_0x30a59c;

label_0x30a59c: ;
    return;

label_0x30a590: ;
    return;
}

// [0x30a5a8..0x30a5ac]
- (id /* block */)completion {
    return self->_completion;
}

// [0x30a5ac..0x30a5b0]
- (void)setCompletion:(id /* block */)completion {
    self->_completion = completion;
    return;
}

// [0x30a5b0..0x30a5b4]
- (id /* block */)current {
    return self->_current;
}

// [0x30a5b4..0x30a5b8]
- (void)setCurrent:(id /* block */)current {
    self->_current = current;
    return;
}

// [0x30a5b8..0x30a5bc]
- (id)session {
    return self->_session;
}

// [0x30a5bc..0x30a5d8]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x30a5d8..0x30a5dc]
- (id)task {
    return self->_task;
}

// [0x30a5dc..0x30a5f8]
- (void)setTask:(id)task {
    self->_task = task;
    return;
}

// [0x30a5f8..0x30a5fc]
- (NSUInteger)redirects {
    return self->_redirects;
}

// [0x30a5fc..0x30a600]
- (void)setRedirects:(NSUInteger)redirects {
    self->_redirects = redirects;
    return;
}


@end
