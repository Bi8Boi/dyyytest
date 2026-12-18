// ============================================================================
//  DY778FansRedirector.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansRedirector : NSObject <NSURLSessionDataDelegate>
//  Layout    : Binary Class @ 0x884440 | Instance Size: 40 bytes
//  Members   : 4 ivars, 8 properties, 15 methods, 7 helper/hook funcs
//  Class Refs: NSDictionary, NSError, NSHTTPURLResponse, NSMutableURLRequest, NSNumber, NSOperationQueue, NSString, NSURLSession (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x246b88..0x246c08] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x246b88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x246bb0;
    goto label_0x246bf8;
    r3 = [NSNumber class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x246bd8;
    r5 = DY_SDK_CALL(CFGetTypeID, arg0, r3, arg2, arg3);
    r6 = DY_SDK_CALL(CFBooleanGetTypeID, r5, r3, arg2, arg3);
    if (r5 != r6) goto label_0x246be4;

label_0x246bd8: ;
    goto label_0x246bf8;

label_0x246be4: ;
    r7 = [(id)arg0 stringValue];
    return r7;

label_0x246bb0: ;
label_0x246bf8: ;
    return (DYVal)DYVal();
}

// [0x246c08..0x246c80] // Refs: NSNumber
DYVal hook_or_fn_0x246c08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = hook_or_fn_0x246b88(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 UTF8String];
    r3 = [(id)r1 lengthOfBytesUsingEncoding:4];
    r4 = hook_or_fn_0x241008(r2, r3, 9223372036854775807, &local_0x8);
    if (!r4) goto label_0x246c70;
    r5 = [NSNumber numberWithLongLong:0];
    return r5;

label_0x246c70: ;
    return (DYVal)DYVal();
}

// [0x246c80..0x246ce8] // Refs: NSString
DYVal hook_or_fn_0x246c80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x246cd4;
    r3 = [(id)arg0 UTF8String];
    r4 = [(id)arg0 lengthOfBytesUsingEncoding:4];
    r5 = hook_or_fn_0x241008(r3, r4, -1, &local_0x8);
    goto label_0x246cd8;

label_0x246cd4: ;
    return 0;

label_0x246cd8: ;
    return (DYVal)DYVal();
}

// [0x246ce8..0x246dcc] // Refs: NSString
DYVal hook_or_fn_0x246ce8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v8, v9;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x246d48;
    r3 = [(id)arg0 UTF8String];
    r4 = [(id)arg0 lengthOfBytesUsingEncoding:4];
    if (!r3) goto label_0x246d4c;
    if ((r4 - 0x101) < -0xed) goto label_0x246d4c;
    if ((*r3) == 0x42416a4c7734534d) goto label_0x246d5c;

label_0x246d48: ;
    return 0;

label_0x246d5c: ;
    if (!(v0 - 8)) goto label_0x246dc4;

label_0x246d78: ;
    if (((*v8) - 0x30) < 10) goto label_0x246db8;
    if (((*v8) - 0x2d) == 50) goto label_0x246d48;

label_0x246db8: ;
    if ((v9 - 1)) goto label_0x246d78;

label_0x246dc4: ;
    goto label_0x246d4c;

label_0x246d4c: ;
    return (DYVal)DYVal();
}

// [0x246dcc..0x246dd8]
DYVal hook_or_fn_0x246dcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x190cc4(@"fans.enabled", arg1, arg2, arg3);
}

// [0x246dd8..0x246e74] // Refs: NSDictionary, NSError
DYVal hook_or_fn_0x246dd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r2 = [NSError errorWithDomain:@"DY778Fans" code:arg0 userInfo:r1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x246e70;
    return r2;

label_0x246e70: ;
    return (DYVal)DYVal();
}

// [0x246e74..0x246eac]
DYVal hook_or_fn_0x246e74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x191df0(arg0, arg1, arg2, arg3);
    return ((r1 == 0) ? @"" : r1);
}

#pragma mark - @implementation DY778FansRedirector

@implementation DY778FansRedirector

// [0x246eac..0x246fd0]
- (void)open:(id)open completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [self setCompletion:completion];
    r2 = [NSURLSessionConfiguration ephemeralSessionConfiguration];
    r3 = [(id)r2 setTimeoutIntervalForRequest:completion];
    r4 = [(id)r2 setTimeoutIntervalForResource:completion];
    r5 = [(id)r2 setHTTPCookieStorage:0];
    r6 = [(id)r2 setURLCache:0];
    r7 = [NSOperationQueue mainQueue];
    r8 = [NSURLSession sessionWithConfiguration:r2 delegate:self delegateQueue:r7];
    r9 = [self setSession:r8];
    r10 = [NSMutableURLRequest requestWithURL:open];
    r11 = [(id)r10 setValue:@"Mozilla/5.0 (iPhone; CPU iPhone OS 16_0 like Mac OS X) AppleWebKit/605.1.15 Mobile/15E148" forHTTPHeaderField:@"User-Agent"];
    r12 = [self session];
    r13 = [(id)r12 dataTaskWithRequest:r10];
    r14 = [self setTask:r13];
    r15 = [self task];
    r16 = [(id)r15 resume];
    return;
}

// [0x246fd0..0x247050]
- (void)finish:(id)finish error:(id)error {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self completion];
    r2 = [self setCompletion:0];
    r3 = [self session];
    r4 = [(id)r3 invalidateAndCancel];
    r5 = [self setSession:0];
    r6 = [self setTask:0];
    if (!r1) goto label_0x24703c;
    (r1[0x10])(r1, finish, error, error);
    return;
    return;

label_0x24703c: ;
    return;
}

// [0x247050..0x247090]
- (void)cancel {
    DYVal r1, r2, r3, r4;
    r1 = [self setCompletion:0];
    r2 = [self session];
    r3 = [(id)r2 invalidateAndCancel];
    r4 = [self setSession:0];
    [self setTask:0];
    return;
}

// [0x247090..0x2471c8]
- (void)URLSession:(id)URLSession task:(id)task willPerformHTTPRedirection:(id)willPerformHTTPRedirection newRequest:(id)newRequest completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [newRequest URL];
    r2 = hook_or_fn_0x23ff64(r1, URLSession, task);
    if (!r2) goto label_0x247160;
    r3 = [self redirects];
    r4 = [self setRedirects:(r3 + 1)];
    if ((r3 + 1) hi 8) goto label_0x247164;
    r5 = [newRequest URL];
    r6 = [(id)r5 absoluteString];
    r7 = hook_or_fn_0x240114(r6, 0, 0, task);
    if (!r7) goto label_0x247158;
    r8 = [(id)r7 objectForKeyedSubscript:@"kind"];
    r9 = [(id)r8 isEqual:@"url"];
    if (!(r9 & 1)) goto label_0x2471a0;
    (completionHandler[0x10])(completionHandler, newRequest, @"url", task);
    return;
    goto label_0x24718c;
    r10 = (completionHandler[0x10])(completionHandler, 0, @"url", task);
    r11 = hook_or_fn_0x246dd8(400, @"分享链接跳转异常，请重新复制链接。", @"url", task);
    r12 = [self finish:0 error:r11];
    return;
    r13 = (completionHandler[0x10])(completionHandler, 0, 0, r11);
    r14 = [newRequest URL];
    r15 = [self finish:r14 error:0];
    goto label_0x24718c;

label_0x247158: ;
label_0x247160: ;
label_0x247164: ;
label_0x24718c: ;
label_0x2471a0: ;
    return;
}

// [0x2471c8..0x24724c]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveResponse:(id)didReceiveResponse completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v2, v3;
    (completionHandler[0x10])(completionHandler, 0, URLSession, dataTask);
    return;
    r1 = [NSHTTPURLResponse class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, didReceiveResponse, r1, URLSession, dataTask);
    if (!(r2 & 1)) goto label_0x247224;
    r3 = [didReceiveResponse statusCode];
    if (r3 < 0x190) goto label_0x247224;
    r4 = hook_or_fn_0x246dd8(r3, @"分享链接暂不可用，请检查链接后重试。", URLSession, dataTask);
    goto label_0x247238;

label_0x247224: ;
    r5 = [didReceiveResponse URL];

label_0x247238: ;
    r6 = [(id)v0 finish:v2 error:v3];
    return;
}

// [0x24724c..0x2472b8]
- (void)URLSession:(id)URLSession task:(id)task didCompleteWithError:(id)didCompleteWithError {
    DYVal r1, r2, r3;
    r1 = [self completion];
    if (!r1) goto label_0x2472ac;
    if (didCompleteWithError) goto label_0x2472a0;
    r2 = hook_or_fn_0x246dd8(502, @"无法展开分享链接。", URLSession, task);
    r3 = [self finish:0 error:r2];
    if (didCompleteWithError) goto label_0x2472ac;

label_0x2472ac: ;
    return;

label_0x2472a0: ;
    return;
}

// [0x2472b8..0x2472bc]
- (id /* block */)completion {
    return self->_completion;
}

// [0x2472bc..0x2472c0]
- (void)setCompletion:(id /* block */)completion {
    self->_completion = completion;
    return;
}

// [0x2472c0..0x2472c4]
- (id)session {
    return self->_session;
}

// [0x2472c4..0x2472e0]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x2472e0..0x2472e4]
- (id)task {
    return self->_task;
}

// [0x2472e4..0x247300]
- (void)setTask:(id)task {
    self->_task = task;
    return;
}

// [0x247300..0x247304]
- (NSUInteger)redirects {
    return self->_redirects;
}

// [0x247304..0x247308]
- (void)setRedirects:(NSUInteger)redirects {
    self->_redirects = redirects;
    return;
}

// [0x247308..0x247328]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
