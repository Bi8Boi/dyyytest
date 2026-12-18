// ============================================================================
//  DIInsHomeImageLoader.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomeImageLoader : NSObject
//  Layout    : Binary Class @ 0x887c58 | Instance Size: 24 bytes
//  Members   : 2 ivars, 0 properties, 5 methods, 4 helper/hook funcs
//  Class Refs: NSCache, NSURL, NSURLSession, NSURLSessionConfiguration, UIImage
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3e6788..0x3e679c]
DYVal hook_or_fn_0x3e6788(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x28]) goto label_0x3e6798;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x20], arg0[0x28][0x10], arg3);

label_0x3e6798: ;
    return v0;
}

// [0x3e6a5c..0x3e6a88]
DYVal hook_or_fn_0x3e6a5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = [(id)arg0 firstObject];
    return (v19[0x10])(v19, 0, r1, arg3);
    return r1;
}

// [0x3e6a88..0x3e6c30] // Refs: UIImage
DYVal hook_or_fn_0x3e6a88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x8;
    DYVal v2, v4;
    if (arg3) goto label_0x3e6b48;
    r1 = [(id)arg1 length];
    if (r1 < 0x41) goto label_0x3e6b48;
    r2 = [UIImage imageWithData:arg1];
    if (!r2) goto label_0x3e6b10;
    r3 = hook_or_fn_0x038560(r2, 15, 0, 0);
    if (!r3) goto label_0x3e6b4c;
    r4 = [(id)r2 imageByPreparingForDisplay];
    goto label_0x3e6b4c;
    r5 = DY_SDK_CALL(CGImageSourceCreateWithData, arg1, 0, 0, 0);
    if (!r5) goto label_0x3e6b48;
    r6 = DY_SDK_CALL(CGImageSourceCreateImageAtIndex, r5, 0, 0, 0);
    if (!r6) goto label_0x3e6c1c;
    r7 = [UIImage imageWithCGImage:r6];
    r8 = DY_SDK_CALL(CGImageRelease, r6, 0, r6, 0);
    goto label_0x3e6c20;

label_0x3e6b48: ;
    if (!*(arg0 + 0x38)) goto label_0x3e6c00;
    if (!0) goto label_0x3e6bec;
    r9 = [0 size];
    r10 = [0 size];
    r11 = [0 scale];
    r12 = [0 scale];
    r13 = [*(arg0 + 0x38)[0x8] setObject:0 forKey:arg0[0x20] cost:v4];
    if (!arg0[0x30]) goto label_0x3e6c00;
    r14 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, 0, arg0[0x20]);
    goto label_0x3e6c00;

label_0x3e6bec: ;
    r15 = [(id)*(arg0 + 0x38) loadURLs:v2 index:(arg0[0x20][0x40] + 1) completion:v4];
    return arg1;

label_0x3e6c1c: ;

label_0x3e6c20: ;
    r16 = DY_SDK_CALL(CFRelease, *(arg0 + 0x38));
    if (0) goto label_0x3e6adc;
    goto label_0x3e6b4c;

label_0x3e6adc: ;
label_0x3e6b10: ;
label_0x3e6b4c: ;
label_0x3e6c00: ;
    return (DYVal)DYVal();
}

// [0x3e6c30..0x3e6c34]
DYVal hook_or_fn_0x3e6c30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg0[0x20], arg2, v8[0x10]);
}

#pragma mark - @implementation DIInsHomeImageLoader

@implementation DIInsHomeImageLoader

// [0x3e679c..0x3e6844]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [super init];
    if (!r1) goto label_0x3e6838;
    r2 = [NSCache new];
    *(r1 + 0x8) = r2;
    r3 = [r1[0x8] setCountLimit:140];
    r4 = [r1[0x8] setTotalCostLimit:0x4000000];
    r5 = [NSURLSessionConfiguration defaultSessionConfiguration];
    r6 = [(id)r5 setRequestCachePolicy:2];
    r7 = [(id)r5 setTimeoutIntervalForRequest:2];
    r8 = [(id)r5 setHTTPMaximumConnectionsPerHost:6];
    r9 = [NSURLSession sessionWithConfiguration:r5];
    *(r1 + 0x10) = r9;

label_0x3e6838: ;
    return r1;
}

// [0x3e6844..0x3e688c]
- (id)cachedImageForURL:(id)cachedImageForURL {
    DYVal r1, r2;
    r1 = cachedImageForURL.length;
    if (!r1) goto label_0x3e6878;
    r2 = [self[0x8] objectForKey:cachedImageForURL];
    goto label_0x3e687c;

label_0x3e6878: ;
    return 0;

label_0x3e687c: ;
    return (id)DYVal();
}

// [0x3e688c..0x3e6a40]
- (void)loadURLs:(id)loadURLs index:(NSUInteger)index completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48, local_0x50;
    r1 = loadURLs.count;
    if (!r1) goto label_0x3e690c;
    r2 = loadURLs.count;
    if (index >= r2) goto label_0x3e690c;
    r3 = loadURLs.firstObject;
    r4 = [self[0x8] objectForKey:r3];
    if (!r4) goto label_0x3e6950;
    if (!completion) goto label_0x3e6a18;
    r5 = (completion[0x10])(completion, r4, r3, index);
    goto label_0x3e6a18;

label_0x3e690c: ;
    if (!completion) goto label_0x3e6a20;
    r6 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x50);
    goto label_0x3e6a1c;

label_0x3e6950: ;
    r7 = [loadURLs objectAtIndexedSubscript:index];
    r8 = [NSURL URLWithString:r7];
    if (!r8) goto label_0x3e6a04;
    *&local_0x48 = /* weak */ self;
    r9 = [self[0x10] dataTaskWithURL:r8 completionHandler:&local_0x0];
    r10 = [(id)r9 resume];
    goto label_0x3e6a14;

label_0x3e6a04: ;
    r11 = [self[0x10] loadURLs:loadURLs index:(r9 + 1) completion:completion];
    return;
    r12 = __Unwind_Resume(loadURLs, loadURLs, (r9 + 1));

label_0x3e6a14: ;
label_0x3e6a18: ;
label_0x3e6a1c: ;
label_0x3e6a20: ;
    return;
}

// [0x3e6a40..0x3e6a5c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x3e6c34..0x3e6c98]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88fa20 != -1) goto label_0x3e6c88;

label_0x3e6c70: ;
    return g_data_0x88fa18;

label_0x3e6c88: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88fa20, &local_0x8);
    goto label_0x3e6c70;
    return (id)DYVal();
}

@end
