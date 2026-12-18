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
    r2 = DYCallSDK(UIImageJPEGRepresentation, r1);
    r3 = DYMsg(arg0[0x30], @selector(root));
    r4 = DYMsg(arg0[0x38], @selector(url));
    r5 = hook_or_fn_0x2130b8(r4);
    r6 = DYMsg(r3, @selector(URLByAppendingPathComponent:), r5);
    r7 = DYMsg(r2, @selector(writeToURL:options:error:), r6, 1, 0);
    r8 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x18, r6, 1);
    return r1;

label_0x212f8c: ;
    return (DYVal)DYVal();
}

// [0x212fdc..0x2130b8] // Refs: NSDictionary, UIImage
DYVal hook_or_fn_0x212fdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x213088;
    r2 = DYMsg(arg0, @selector(length));
    if (r2 > 0x400000) goto label_0x213088;
    r3 = DYCallSDK(CGImageSourceCreateWithData, arg0, 0, arg2, arg3);
    if (!r3) goto label_0x213088;
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r5 = DYCallSDK(CGImageSourceCreateThumbnailAtIndex, r3, 0, r4, &local_0x8);
    if (!r5) goto label_0x2130a8;
    r6 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r5, 0, 3);
    r7 = DYCallSDK(CGImageRelease, r5, 0, r5, 0);
    goto label_0x2130ac;

label_0x213088: ;
    if (stack_chk_guard != v8) goto label_0x2130b4;
    return 0;

label_0x2130a8: ;
    r8 = DYCallSDK(CFRelease, r3);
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
    r1 = DYMsg(arg0, @selector(dataUsingEncoding:), 4);
    r2 = DYMsg(r1, @selector(bytes));
    r3 = DYMsg(r1, @selector(length));
    r4 = DYCallSDK(CC_SHA256, r2, r3, &local_0x8, arg3);
    r5 = DYMsg(objc_getClass("NSMutableString"), @selector(string));

label_0x21311c: ;
    if (0 == 32) goto label_0x21313c;
    r6 = DYMsg(r5, @selector(appendFormat:), @"%02x");
    goto label_0x21311c;
    if (stack_chk_guard != stack_chk_guard) goto label_0x213158;
    return r5;

label_0x213158: ;

label_0x21313c: ;
    return (DYVal)DYVal();
}

// [0x21315c..0x21316c]
DYVal hook_or_fn_0x21315c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(complete:image:), arg2, arg0[0x30]);
}

// [0x21316c..0x21320c] // Refs: NSData
DYVal hook_or_fn_0x21316c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x10;
    r1 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfURL:options:error:), arg0[0x20], 1, 0);
    r2 = hook_or_fn_0x212fdc(r1, arg1, arg0[0x20], 1);
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10, arg0[0x20], 1);
    return r2;
}

// [0x21320c..0x2132fc] // Refs: NSMutableData, NSNumber, NSURL
DYVal hook_or_fn_0x21320c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0[0x20]) goto label_0x21323c;
    return DYMsg(arg0, @selector(complete:image:), arg2, arg0[0x20]);

label_0x21323c: ;
    r1 = DYMsg(objc_getClass("NSMutableData"), @selector(data));
    r2 = DYMsg(arg0[0x30], @selector(setData:), r1);
    r3 = DYMsg(arg0[0x28], @selector(session));
    r4 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), arg0[0x38]);
    r5 = DYMsg(r3, @selector(dataTaskWithURL:), r4);
    r6 = DYMsg(r3, @selector(tasks));
    r7 = DYMsg(r5, @selector(taskIdentifier));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r7);
    r9 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r3, r8);
    r10 = DYMsg(r5, @selector(resume));
    return r5;
}

// [0x2132fc..0x213398] // Refs: NSDictionary, NSFileManager
DYVal hook_or_fn_0x2132fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r2 = DYMsg(arg0[0x20], @selector(root));
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r4 = DYMsg(r1, @selector(createDirectoryAtURL:withIntermediateDirectories:attributes:error:), r2, 1, r3, 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x213394;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778AvatarCache")), @selector(init));
    if (!r1) goto label_0x212778;
    r2 = DYMsg(objc_getClass("NSCache"), @selector(new));
    *(r1 + 0x8) = r2;
    r3 = DYMsg(r1[0x8], @selector(setTotalCostLimit:), 0x1000000);
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x10) = r4;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x18) = r5;
    r6 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    *(r1 + 0x20) = r6;
    r7 = DYCallSDK(dispatch_queue_create, "com.dy778.avatar-files", 0, 0x1000000);
    *(r1 + 0x30) = r7;
    r8 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r9 = DYMsg(r8, @selector(URLsForDirectory:inDomains:), 13, 1);
    r10 = DYMsg(r9, @selector(firstObject));
    r11 = DYMsg(r10, @selector(URLByAppendingPathComponent:isDirectory:), @"DY778/Avatars", 1);
    *(r1 + 0x38) = r11;
    r12 = DYMsg(objc_getClass("NSURLSessionConfiguration"), @selector(ephemeralSessionConfiguration));
    r13 = DYMsg(r12, @selector(setURLCache:), 0);
    r14 = DYMsg(r12, @selector(setHTTPShouldSetCookies:), 0);
    r15 = DYMsg(r12, @selector(setHTTPMaximumConnectionsPerHost:), 3);
    r16 = DYMsg(r12, @selector(setTimeoutIntervalForRequest:), 3);
    r17 = DYMsg(r12, @selector(setTimeoutIntervalForResource:), 3);
    r18 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r19 = DYMsg(objc_getClass("NSURLSession"), @selector(sessionWithConfiguration:delegate:delegateQueue:), r12, r1, r18);
    *(r1 + 0x28) = r19;
    r20 = DYCallSDK(dispatch_async, r1[0x30], &local_0x8, r12, r1);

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
    r1 = DYMsg(self, @selector(images));
    r2 = DYMsg(complete, @selector(url));
    r3 = DYMsg(image, @selector(size));
    r4 = DYMsg(image, @selector(size));
    r5 = DYMsg(image, @selector(scale));
    r6 = DYMsg(image, @selector(scale));
    r7 = DYMsg(r1, @selector(setObject:forKey:cost:), image, r2, v4);
    goto label_0x212860;

label_0x212800: ;
    r8 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r9 = DYMsg(r8, @selector(timeIntervalSince1970));
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r11 = DYMsg(self, @selector(failed));
    r12 = DYMsg(complete, @selector(url));
    r13 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), r10, r12);
    r14 = DYMsg(complete, @selector(callbacks));
    r15 = DYMsg(r14, @selector(copy));
    r16 = DYMsg(self, @selector(requests));
    r17 = DYMsg(complete, @selector(url));
    r18 = DYMsg(r16, @selector(removeObjectForKey:), r17);
    r19 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r19) goto label_0x2128ec;

label_0x2128c0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2128d0;
    r20 = DYCallSDK(objc_enumerationMutation, r15);
    ((*DYVal(v8))[0][0x10])((*DYVal(v8))[0], image);
    return;
    if ((0 + 1) < r19) goto label_0x2128c4;
    r21 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r21) goto label_0x2128c0;
    if (stack_chk_guard != (*DYVal(v8))[0][0x10]) goto label_0x21290c;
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
    r1 = DYMsg(self, @selector(images));
    r2 = DYMsg(r1, @selector(objectForKey:), load);
    if (!r2) goto label_0x212960;
    r3 = (completion[0x10])(completion, r2, load, completion);
    goto label_0x212b38;

label_0x212960: ;
    r4 = DYMsg(self, @selector(failed));
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), load);
    if (!r5) goto label_0x2129c0;
    r6 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r7 = DYMsg(r6, @selector(timeIntervalSince1970));
    r8 = DYMsg(r5, @selector(doubleValue));
    if ((d8 - d0) <= 30) goto label_0x2129c0;
    r9 = (completion[0x10])(completion, 0, load);
    goto label_0x212b34;

label_0x2129c0: ;
    r10 = DYMsg(self, @selector(failed));
    r11 = DYMsg(r10, @selector(removeObjectForKey:), load);
    r12 = DYMsg(self, @selector(requests));
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), load);
    if (!r13) goto label_0x212a30;
    r14 = DYMsg(r13, @selector(callbacks));
    r15 = DYMsg(completion, @selector(copy));
    r16 = DYMsg(r14, @selector(addObject:), r15);
    goto label_0x212b2c;

label_0x212a30: ;
    r17 = DYMsg(objc_getClass("DY778AvatarRequest"), @selector(new));
    r18 = DYMsg(r17, @selector(setUrl:), load);
    r19 = DYMsg(completion, @selector(copy));
    r20 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r19);
    r21 = DYMsg(r17, @selector(setCallbacks:), r20);
    r22 = DYMsg(r14, @selector(requests));
    r23 = DYMsg(r22, @selector(setObject:forKeyedSubscript:), r17, load);
    r24 = DYMsg(r14, @selector(root));
    r25 = hook_or_fn_0x2130b8(load, r17, load);
    r26 = DYMsg(r24, @selector(URLByAppendingPathComponent:), r25);
    r27 = DYMsg(r14, @selector(io));
    r28 = DYCallSDK(dispatch_async, r27, &local_0x0, r25, load);

label_0x212b2c: ;
    return;

label_0x212b34: ;
label_0x212b38: ;
    return;
}

// [0x212b4c..0x212bb8]
- (void)URLSession:(id)URLSession dataTask:(id)dataTask didReceiveResponse:(id)didReceiveResponse completionHandler:(id /* block */)completionHandler {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, didReceiveResponse, r1, URLSession, dataTask);
    if (!(r2 & 1)) goto label_0x212ba0;
    r3 = DYMsg(didReceiveResponse, @selector(statusCode));
    if ((r3 - 0xc8) > 0x63) goto label_0x212ba0;
    r4 = DYMsg(didReceiveResponse, @selector(expectedContentLength));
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
    r1 = DYMsg(self, @selector(tasks));
    r2 = DYMsg(dataTask, @selector(taskIdentifier));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r2);
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), r3);
    r5 = DYMsg(r4, @selector(data));
    r6 = DYMsg(r5, @selector(length));
    r7 = DYMsg(didReceiveData, @selector(length));
    if ((r7 + r6) <= 0x400000) goto label_0x212c54;
    r8 = DYMsg(dataTask, @selector(cancel));
    goto label_0x212c70;

label_0x212c54: ;
    r9 = DYMsg(r4, @selector(data));
    r10 = DYMsg(r9, @selector(appendData:), didReceiveData);
    return;

label_0x212c70: ;
    return;
}

// [0x212c84..0x212dbc]
- (void)URLSession:(id)URLSession task:(id)task didCompleteWithError:(id)didCompleteWithError {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    r1 = DYMsg(self, @selector(tasks));
    r2 = DYMsg(task, @selector(taskIdentifier));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r2);
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), r3);
    r5 = DYMsg(self, @selector(tasks));
    r6 = DYMsg(task, @selector(taskIdentifier));
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r6);
    r8 = DYMsg(r5, @selector(removeObjectForKey:), r7);
    if (!r4) goto label_0x212dac;
    r9 = DYMsg(r4, @selector(data));
    r10 = DYMsg(r4, @selector(setData:), 0);
    r11 = DYMsg(self, @selector(io));
    r12 = DYCallSDK(dispatch_async, r11, &local_0x0, 0, task);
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


// [0x213398..0x2133fc]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88e1b8 != -1) goto label_0x2133ec;

label_0x2133d4: ;
    return g_data_0x88e1b0;

label_0x2133ec: ;
    r1 = DYCallSDK(dispatch_once, 0x88e1b8, &local_0x8);
    goto label_0x2133d4;
    return (id)DYVal();
}

@end
