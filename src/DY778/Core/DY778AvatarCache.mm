// ============================================================================
//  DY778AvatarCache.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778AvatarCache : NSObject <NSURLSessionDataDelegate>
//  Layout    : Binary Class @ 0x883cc0 | Instance Size: 64 bytes
//  Members   : 7 ivars, 11 properties, 22 methods, 7 helper/hook funcs
//  Class Refs: DY778AvatarRequest, NSCache, NSData, NSDate, NSDictionary, NSFileManager, NSHTTPURLResponse, NSMutableArray (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x212ecc..0x212fdc]
DYVal hook_or_fn_0x212ecc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x18;
    if (!arg0[0x20]) goto label_0x212ef4;
    goto label_0x212f8c;

label_0x212ef4: ;
    r1 = hook_or_fn_0x212fdc(arg0[0x28]);
    if (!r1) goto label_0x212f8c;
    r2 = DY_SDK_CALL(UIImageJPEGRepresentation, r1);
    r3 = [arg0[0x30] root];
    r4 = [arg0[0x38] url];
    r5 = hook_or_fn_0x2130b8(r4);
    r6 = [(id)r3 URLByAppendingPathComponent:r5];
    r7 = [(id)r2 writeToURL:r6 options:1 error:0];
    r8 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x18, r6, 1);
    return r1;

label_0x212f8c: ;
    return (DYVal)DYVal();
}

// [0x212fdc..0x2130b8] // Refs: NSDictionary, UIImage
DYVal hook_or_fn_0x212fdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x213088;
    r2 = [(id)arg0 length];
    if (r2 hi 0x400000) goto label_0x213088;
    r3 = DY_SDK_CALL(CGImageSourceCreateWithData, arg0, 0, arg2, arg3);
    if (!r3) goto label_0x213088;
    r4 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    r5 = DY_SDK_CALL(CGImageSourceCreateThumbnailAtIndex, r3, 0, r4, &local_0x8);
    if (!r5) goto label_0x2130a8;
    r6 = [UIImage imageWithCGImage:r5 scale:0 orientation:3];
    r7 = DY_SDK_CALL(CGImageRelease, r5, 0, r5, 0);
    goto label_0x2130ac;

label_0x213088: ;
    if ((*stack_chk_guard) != v8) goto label_0x2130b4;
    return 0;

label_0x2130a8: ;
    r8 = DY_SDK_CALL(CFRelease, r3);
    goto label_0x21308c;

label_0x2130b4: ;

label_0x21308c: ;
label_0x2130ac: ;
    return (DYVal)DYVal();
}

// [0x2130b8..0x21315c] // Refs: NSMutableString
DYVal hook_or_fn_0x2130b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = [(id)arg0 dataUsingEncoding:4];
    r2 = [(id)r1 bytes];
    r3 = [(id)r1 length];
    r4 = DY_SDK_CALL(CC_SHA256, r2, r3, &local_0x8, arg3);
    r5 = [NSMutableString string];

label_0x21311c: ;
    if (0 == 32) goto label_0x21313c;
    r6 = [(id)r5 appendFormat:@"%02x"];
    goto label_0x21311c;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x213158;
    return r5;

label_0x213158: ;

label_0x21313c: ;
    return (DYVal)DYVal();
}

// [0x21315c..0x21316c]
DYVal hook_or_fn_0x21315c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 complete:arg2 image:arg0[0x30]];
}

// [0x21316c..0x21320c] // Refs: NSData
DYVal hook_or_fn_0x21316c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x10;
    r1 = [NSData dataWithContentsOfURL:arg0[0x20] options:1 error:0];
    r2 = hook_or_fn_0x212fdc(r1, arg1, arg0[0x20], 1);
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x10, arg0[0x20], 1);
    return r2;
}

// [0x21320c..0x2132fc] // Refs: NSMutableData, NSNumber, NSURL
DYVal hook_or_fn_0x21320c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0[0x20]) goto label_0x21323c;
    return [(id)arg0 complete:arg2 image:arg0[0x20]];

label_0x21323c: ;
    r1 = [NSMutableData data];
    r2 = [arg0[0x30] setData:r1];
    r3 = [arg0[0x28] session];
    r4 = [NSURL URLWithString:arg0[0x38]];
    r5 = [(id)r3 dataTaskWithURL:r4];
    r6 = [(id)r3 tasks];
    r7 = [(id)r5 taskIdentifier];
    r8 = [NSNumber numberWithUnsignedInteger:r7];
    r9 = [(id)r6 setObject:r3 forKeyedSubscript:r8];
    r10 = [(id)r5 resume];
    return r5;
}

// [0x2132fc..0x213398] // Refs: NSDictionary, NSFileManager
DYVal hook_or_fn_0x2132fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = [NSFileManager defaultManager];
    r2 = [arg0[0x20] root];
    r3 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r4 = [(id)r1 createDirectoryAtURL:r2 withIntermediateDirectories:1 attributes:r3 error:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x213394;
    return r1;

label_0x213394: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778AvatarCache

@implementation DY778AvatarCache

// [0x2125bc..0x212784]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x8;
    r1 = [super init];
    if (!r1) goto label_0x212778;
    r2 = [NSCache new];
    *(r1 + 0x8) = r2;
    r3 = [r1[0x8] setTotalCostLimit:0x1000000];
    r4 = [NSMutableDictionary dictionary];
    *(r1 + 0x10) = r4;
    r5 = [NSMutableDictionary dictionary];
    *(r1 + 0x18) = r5;
    r6 = [NSMutableDictionary dictionary];
    *(r1 + 0x20) = r6;
    r7 = DY_SDK_CALL(dispatch_queue_create, "com.dy778.avatar-files", 0, 0x1000000);
    *(r1 + 0x30) = r7;
    r8 = [NSFileManager defaultManager];
    r9 = [(id)r8 URLsForDirectory:13 inDomains:1];
    r10 = [(id)r9 firstObject];
    r11 = [(id)r10 URLByAppendingPathComponent:@"DY778/Avatars" isDirectory:1];
    *(r1 + 0x38) = r11;
    r12 = [NSURLSessionConfiguration ephemeralSessionConfiguration];
    r13 = [(id)r12 setURLCache:0];
    r14 = [(id)r12 setHTTPShouldSetCookies:0];
    r15 = [(id)r12 setHTTPMaximumConnectionsPerHost:3];
    r16 = [(id)r12 setTimeoutIntervalForRequest:3];
    r17 = [(id)r12 setTimeoutIntervalForResource:3];
    r18 = [NSOperationQueue mainQueue];
    r19 = [NSURLSession sessionWithConfiguration:r12 delegate:r1 delegateQueue:r18];
    *(r1 + 0x28) = r19;
    r20 = DY_SDK_CALL(dispatch_async, r1[0x30], &local_0x8, r12, r1);

label_0x212778: ;
    return r1;
}

// [0x212784..0x212910]
- (void)complete:(id)complete image:(id)image {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v4, v8;
    double d0 = 0.0;
    if (!image) goto label_0x212800;
    r1 = [self images];
    r2 = [complete url];
    r3 = [image size];
    r4 = [image size];
    r5 = [image scale];
    r6 = [image scale];
    r7 = [(id)r1 setObject:image forKey:r2 cost:v4];
    goto label_0x212860;

label_0x212800: ;
    r8 = [NSDate date];
    r9 = [(id)r8 timeIntervalSince1970];
    r10 = [NSNumber numberWithDouble:d0];
    r11 = [self failed];
    r12 = [complete url];
    r13 = [(id)r11 setObject:r10 forKeyedSubscript:r12];
    r14 = [complete callbacks];
    r15 = [(id)r14 copy];
    r16 = [self requests];
    r17 = [complete url];
    r18 = [(id)r16 removeObjectForKey:r17];
    r19 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r19) goto label_0x2128ec;

label_0x2128c0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2128d0;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r15);
    ((*v8)[0][0x10])((*v8)[0], image);
    return;
    if ((0 + 1) < r19) goto label_0x2128c4;
    r21 = [(id)r15 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r21) goto label_0x2128c0;
    if ((*stack_chk_guard) != (*v8)[0][0x10]) goto label_0x21290c;
    return;

label_0x21290c: ;

label_0x212860: ;
label_0x2128c4: ;
label_0x2128d0: ;
label_0x2128ec: ;
    return;
}

// [0x212910..0x212b4c]
- (void)load:(id)load completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self images];
    r2 = [(id)r1 objectForKey:load];
    if (!r2) goto label_0x212960;
    r3 = (completion[0x10])(completion, r2, load, completion);
    goto label_0x212b38;

label_0x212960: ;
    r4 = [self failed];
    r5 = [(id)r4 objectForKeyedSubscript:load];
    if (!r5) goto label_0x2129c0;
    r6 = [NSDate date];
    r7 = [(id)r6 timeIntervalSince1970];
    r8 = [(id)r5 doubleValue];
    if ((d8 - d0) <= 30) goto label_0x2129c0;
    r9 = (completion[0x10])(completion, 0, load);
    goto label_0x212b34;

label_0x2129c0: ;
    r10 = [self failed];
    r11 = [(id)r10 removeObjectForKey:load];
    r12 = [self requests];
    r13 = [(id)r12 objectForKeyedSubscript:load];
    if (!r13) goto label_0x212a30;
    r14 = [(id)r13 callbacks];
    r15 = completion.copy;
    r16 = [(id)r14 addObject:r15];
    goto label_0x212b2c;

label_0x212a30: ;
    r17 = [DY778AvatarRequest new];
    r18 = [(id)r17 setUrl:load];
    r19 = completion.copy;
    r20 = [NSMutableArray arrayWithObject:r19];
    r21 = [(id)r17 setCallbacks:r20];
    r22 = [(id)r14 requests];
    r23 = [(id)r22 setObject:r17 forKeyedSubscript:load];
    r24 = [(id)r14 root];
    r25 = hook_or_fn_0x2130b8(load, r17, load);
    r26 = [(id)r24 URLByAppendingPathComponent:r25];
    r27 = [(id)r14 io];
    r28 = DY_SDK_CALL(dispatch_async, r27, &local_0x0, r25, load);

label_0x212b2c: ;
    return;

label_0x212b34: ;
label_0x212b38: ;
    return;
}

// [0x212b4c..0x212bb8]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveResponse:(id)didReceiveResponse completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4;
    r1 = [NSHTTPURLResponse class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, didReceiveResponse, r1, URLSession, dataTask);
    if (!(r2 & 1)) goto label_0x212ba0;
    r3 = [didReceiveResponse statusCode];
    if ((r3 - 0xc8) hi 0x63) goto label_0x212ba0;
    r4 = [didReceiveResponse expectedContentLength];
    goto label_0x212ba4;

label_0x212ba0: ;
    (completionHandler[0x10])(completionHandler, 0);
    return;
    return;

label_0x212ba4: ;
    return;
}

// [0x212bb8..0x212c84]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveData:(id)didReceiveData {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self tasks];
    r2 = [dataTask taskIdentifier];
    r3 = [NSNumber numberWithUnsignedInteger:r2];
    r4 = [(id)r1 objectForKeyedSubscript:r3];
    r5 = [(id)r4 data];
    r6 = [(id)r5 length];
    r7 = didReceiveData.length;
    if ((r7 + r6) ls 0x400000) goto label_0x212c54;
    r8 = [dataTask cancel];
    goto label_0x212c70;

label_0x212c54: ;
    r9 = [(id)r4 data];
    r10 = [(id)r9 appendData:didReceiveData];
    return;

label_0x212c70: ;
    return;
}

// [0x212c84..0x212dbc]
- (void)URLSession:(id)URLSession task:(id)task didCompleteWithError:(id)didCompleteWithError {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    r1 = [self tasks];
    r2 = [task taskIdentifier];
    r3 = [NSNumber numberWithUnsignedInteger:r2];
    r4 = [(id)r1 objectForKeyedSubscript:r3];
    r5 = [self tasks];
    r6 = [task taskIdentifier];
    r7 = [NSNumber numberWithUnsignedInteger:r6];
    r8 = [(id)r5 removeObjectForKey:r7];
    if (!r4) goto label_0x212dac;
    r9 = [(id)r4 data];
    r10 = [(id)r4 setData:0];
    r11 = [self io];
    r12 = DY_SDK_CALL(dispatch_async, r11, &local_0x0, 0, task);
    return;

label_0x212dac: ;
    return;
}

// [0x212dbc..0x212dc0]
- (id)images {
    return self->_images;
}

// [0x212dc0..0x212ddc]
- (void)setImages:(id)images {
    self->_images = images;
    return;
}

// [0x212ddc..0x212de0]
- (id)requests {
    return self->_requests;
}

// [0x212de0..0x212dfc]
- (void)setRequests:(id)requests {
    self->_requests = requests;
    return;
}

// [0x212dfc..0x212e00]
- (id)tasks {
    return self->_tasks;
}

// [0x212e00..0x212e1c]
- (void)setTasks:(id)tasks {
    self->_tasks = tasks;
    return;
}

// [0x212e1c..0x212e20]
- (id)failed {
    return self->_failed;
}

// [0x212e20..0x212e3c]
- (void)setFailed:(id)failed {
    self->_failed = failed;
    return;
}

// [0x212e3c..0x212e40]
- (id)session {
    return self->_session;
}

// [0x212e40..0x212e5c]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x212e5c..0x212e60]
- (id)io {
    return self->_io;
}

// [0x212e60..0x212e7c]
- (void)setIo:(id)io {
    self->_io = io;
    return;
}

// [0x212e7c..0x212e80]
- (id)root {
    return self->_root;
}

// [0x212e80..0x212e9c]
- (void)setRoot:(id)root {
    self->_root = root;
    return;
}

// [0x212e9c..0x212ecc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x213398..0x2133fc]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88e1b8 != -1) goto label_0x2133ec;

label_0x2133d4: ;
    return g_data_0x88e1b0;

label_0x2133ec: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88e1b8, &local_0x8);
    goto label_0x2133d4;
    return (id)DYVal();
}

@end
