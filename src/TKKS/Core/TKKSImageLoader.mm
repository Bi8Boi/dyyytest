// ============================================================================
//  TKKSImageLoader.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSImageLoader : NSObject
//  Layout    : Binary Class @ 0x882fa0 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 17 methods, 7 helper/hook funcs
//  Class Refs: BDImageCache, BDWebImageManager, NSArray, NSCache, NSData, NSFileManager, NSMutableArray, NSString (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x13c140..0x13c1c0] // Refs: UIColor
DYVal hook_or_fn_0x13c140(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x13c19c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    goto label_0x13c1b8;

label_0x13c19c: ;
    r3 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x13c1b8: ;
    return v0;
}

// [0x13c8c4..0x13ca30] // Refs: UIImage
DYVal hook_or_fn_0x13c8c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40;
    if (!arg1) goto label_0x13ca24;
    if (arg3) goto label_0x13ca24;
    r1 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    if (!r1) goto label_0x13ca20;
    r2 = DYMsg(arg0[0x20], @selector(cache));
    r3 = DYMsg(r2, @selector(setObject:forKey:), r1, arg0[0x28]);
    r4 = DYMsg(arg0[0x30], @selector(length));
    if (!r4) goto label_0x13c9cc;
    r5 = DYMsg(arg0[0x20], @selector(cache));
    r6 = DYMsg(r5, @selector(setObject:forKey:), r1, arg0[0x30]);
    r7 = DYMsg(arg0[0x20], @selector(diskPathForStableKey:), arg0[0x30]);
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x13c9c8;
    r9 = DYMsg(arg0[0x20], @selector(diskIOQueue));
    r10 = DYCallSDK(dispatch_async, r9, &local_0x40, arg0[0x30], arg0[0x30]);

label_0x13c9cc: ;
    r11 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
    return arg1;

label_0x13c9c8: ;
label_0x13ca20: ;
label_0x13ca24: ;
    return (DYVal)DYVal();
}

// [0x13ca30..0x13ca58]
DYVal hook_or_fn_0x13ca30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), 7, arg3);
}

// [0x13ca58..0x13ca5c]
DYVal hook_or_fn_0x13ca58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(writeToFile:atomically:), arg2, 1);
}

// [0x13ca5c..0x13cb50] // Refs: UIView
DYVal hook_or_fn_0x13ca5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal v6;
    if (!*(arg0 + 0x38)) goto label_0x13cb44;
    r1 = DYMsg(*(arg0 + 0x38), @selector(accessibilityIdentifier));
    r2 = DYMsg(r1, @selector(isEqualToString:), arg0[0x20]);
    if (!r2) goto label_0x13cb44;
    r3 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x38), g_data_0x88a608, arg0[0x20], arg3);
    r4 = DYMsg(r3, @selector(boolValue));
    r5 = DYCallSDK(objc_setAssociatedObject, *(arg0 + 0x38), g_data_0x88a608, kCFBooleanTrue, 1);
    if ((r4 & 1)) goto label_0x13cb2c;
    r6 = DYMsg(*(arg0 + 0x38), @selector(window));
    if (!r6) goto label_0x13cb2c;
    r7 = DYMsg(objc_getClass("UIView"), @selector(transitionWithView:duration:options:animations:completion:), *(arg0 + 0x38), 0x500002, &local_0x0, 0, v6);
    goto label_0x13cb34;
    r8 = DYMsg(*(arg0 + 0x38), @selector(setImage:), arg0[0x28]);

label_0x13cb34: ;
    if (!arg0[0x30]) goto label_0x13cb44;
    return (arg0[0x30][0x10])(arg0[0x30], arg0[0x28]);
    return *(arg0 + 0x38);

label_0x13cb2c: ;
label_0x13cb44: ;
    return (DYVal)DYVal();
}

// [0x13cb50..0x13cb58]
DYVal hook_or_fn_0x13cb50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0, @selector(setImage:), arg2);
}

// [0x13d690..0x13d7fc] // Refs: NSArray, UIColor
DYVal hook_or_fn_0x13d690(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x8;
    DYVal stack_chk_guard, v30;
    r1 = DYCallSDK(CGColorSpaceCreateDeviceRGB, arg1, arg1, v30, arg3);
    r2 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 0);
    r3 = DYMsg(r2, @selector(CGColor));
    r4 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 1);
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x8, 2);
    r7 = DYCallSDK(CGGradientCreateWithColors, r1, r6, 0, 2);
    r8 = DYMsg(arg1, @selector(CGContext));
    r9 = DYCallSDK(CGContextDrawLinearGradient, r8, r7, 0, 2);
    r10 = DYCallSDK(CGGradientRelease, r7, r7, 0, 2);
    r11 = DYCallSDK(CGColorSpaceRelease, r1, r7, 0, 2);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 2);
    r13 = DYMsg(r12, @selector(setFill));
    r14 = DYMsg(arg1, @selector(CGContext));
    r15 = DYCallSDK(CGContextFillEllipseInRect, r14, r7, 0, 2);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 0, 2);
    r17 = DYMsg(r16, @selector(setFill));
    r18 = DYMsg(arg1, @selector(CGContext));
    r19 = DYCallSDK(CGContextFillEllipseInRect, r18, r7, 0, 2);
    if (stack_chk_guard != stack_chk_guard) goto label_0x13d7f8;
    return r6;

label_0x13d7f8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSImageLoader

@implementation TKKSImageLoader

// [0x13c1c0..0x13c28c]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSImageLoader")), @selector(init));
    if (!r1) goto label_0x13c280;
    r2 = DYMsg(DYMsg(objc_getClass("NSCache"), @selector(alloc)), @selector(init));
    *(r1 + 0x8) = r2;
    r3 = DYMsg(r1[0x8], @selector(setCountLimit:), 180);
    r4 = DYCallSDK(dispatch_queue_create, "com.tkks.imgloader.disk", 0, 180);
    *(r1 + 0x18) = r4;
    r5 = DYCallSDK(NSSearchPathForDirectoriesInDomains, 13, 1, 1);
    r6 = DYMsg(r5, @selector(firstObject));
    r7 = DYMsg(r6, @selector(stringByAppendingPathComponent:), @"TKKSImageCache");
    *(r1 + 0x10) = r7;
    r8 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r9 = DYMsg(r8, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r1[0x10], 1, 0, 0);

label_0x13c280: ;
    return r1;
}

// [0x13c28c..0x13c2f4]
- (id)stableCacheKeyForURLString:(id)stableCacheKeyForURLString {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(stableCacheKeyForURLString, @selector(length));
    if (!r1) goto label_0x13c2c8;
    r2 = DYMsg(stableCacheKeyForURLString, @selector(rangeOfString:), @"?");
    if (r2 >= 9223372036854775807) goto label_0x13c2d0;
    goto label_0x13c2e4;

label_0x13c2c8: ;
    goto label_0x13c2e4;
    r3 = DYMsg(stableCacheKeyForURLString, @selector(substringToIndex:), v0);
    return r3;

label_0x13c2d0: ;
label_0x13c2e4: ;
    return (id)DYVal();
}

// [0x13c2f4..0x13c3c8]
- (id)diskPathForStableKey:(id)diskPathForStableKey {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(diskPathForStableKey, @selector(length));
    if (!r1) goto label_0x13c374;
    r2 = DYMsg(self[0x10], @selector(length));
    if (!r2) goto label_0x13c374;
    r3 = DYMsg(diskPathForStableKey, @selector(dataUsingEncoding:), 4);
    r4 = DYMsg(r3, @selector(bytes));
    r5 = DYMsg(r3, @selector(length));
    if (0 >= r5) goto label_0x13c37c;
    goto label_0x13c354;

label_0x13c374: ;
    goto label_0x13c3b8;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%016llx.img");
    r7 = DYMsg(DYVal(0)[0x10], @selector(stringByAppendingPathComponent:), r6);
    return r7;

label_0x13c354: ;
label_0x13c37c: ;
label_0x13c3b8: ;
    return (id)DYVal();
}

// [0x13c3c8..0x13c3d0]
- (void)loadURL:(id)loadURL placeholder:(id)placeholder title:(id)title intoImageView:(id)intoImageView {
    DYMsg(self, @selector(loadURL:placeholder:title:intoImageView:completion:), loadURL, placeholder, title, intoImageView, 0);
    return;
}

// [0x13c3d0..0x13c85c]
- (void)loadURL:(id)loadURL placeholder:(id)placeholder title:(id)title intoImageView:(id)intoImageView completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x20;
    DYVal v2, v29, v3;
    if (!intoImageView) goto label_0x13c6e4;
    r1 = DYCallSDK(objc_getAssociatedObject, intoImageView, g_data_0x88a608, loadURL, placeholder);
    r2 = DYMsg(r1, @selector(boolValue));
    if (!r2) goto label_0x13c43c;
    r3 = DYMsg(intoImageView, @selector(image));
    goto label_0x13c440;

label_0x13c43c: ;
    r4 = DYMsg(intoImageView, @selector(setAccessibilityIdentifier:), loadURL);
    r5 = DYMsg(self, @selector(stableCacheKeyForURLString:), loadURL);
    r6 = DYMsg(loadURL, @selector(length));
    if (!r6) goto label_0x13c4e0;
    r7 = DYMsg(self, @selector(cache));
    r8 = DYMsg(r7, @selector(objectForKey:), loadURL);
    if (r8) goto label_0x13c554;
    if (!r5) goto label_0x13c554;
    r9 = DYMsg(self, @selector(cache));
    r10 = DYMsg(r9, @selector(objectForKey:), r5);
    goto label_0x13c55c;

label_0x13c4e0: ;
    if ((r10 & 1)) goto label_0x13c528;
    if (placeholder) goto label_0x13c518;
    r11 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(monogramAvatarForTitle:size:), ((title == 0) ? DYVal(@"友" ) : DYVal(title)), v3);
    r12 = DYMsg(intoImageView, @selector(setImage:), r11);
    if (placeholder) goto label_0x13c528;

label_0x13c528: ;
    if (!completion) goto label_0x13c6e0;
    r13 = DYMsg(intoImageView, @selector(image));
    r14 = (completion[0x10])(completion, r13);
    goto label_0x13c6dc;
    if (r8) goto label_0x13c6b8;
    r15 = DYMsg(r5, @selector(length));
    if (!r15) goto label_0x13c648;
    r16 = DYMsg(self, @selector(diskPathForStableKey:), r5);
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x13c644;
    r18 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r19 = DYMsg(r18, @selector(fileExistsAtPath:), r16);
    if (!r19) goto label_0x13c644;
    r20 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r16);
    if (!r20) goto label_0x13c72c;
    r21 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), r20);
    if (!r21) goto label_0x13c63c;
    r22 = DYMsg(self, @selector(cache));
    r23 = DYMsg(r22, @selector(setObject:forKey:), r21, r5);
    r24 = DYMsg(self, @selector(cache));
    r25 = DYMsg(r24, @selector(setObject:forKey:), r21, loadURL);

label_0x13c63c: ;
    goto label_0x13c730;

label_0x13c648: ;
    r26 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(cachedDouyinImageForURLString:), loadURL);
    if (!r26) goto label_0x13c700;
    r27 = DYMsg(self, @selector(cache));
    r28 = DYMsg(r27, @selector(setObject:forKey:), r26, loadURL);
    r29 = DYMsg(r5, @selector(length));
    if (!r29) goto label_0x13c6b4;
    r30 = DYMsg(self, @selector(cache));
    r31 = DYMsg(r30, @selector(setObject:forKey:), r26, r5);
    r32 = DYMsg(intoImageView, @selector(setImage:), r26);
    r33 = DYCallSDK(objc_setAssociatedObject, intoImageView, g_data_0x88a608, kCFBooleanTrue, 1);
    if (!completion) goto label_0x13c6d8;
    (completion[0x10])(completion, r26, kCFBooleanTrue, 1);
    return;

label_0x13c6d8: ;

label_0x13c6dc: ;
    return;

label_0x13c700: ;
    if ((0 & 1)) goto label_0x13c76c;
    r34 = DYMsg(intoImageView, @selector(setImage:), placeholder);
    if (placeholder) goto label_0x13c76c;
    if (!title) goto label_0x13c740;
    r35 = DYMsg(title, @selector(length));
    if (r35) goto label_0x13c748;
    goto label_0x13c76c;

label_0x13c72c: ;
    if (!0) goto label_0x13c648;
    goto label_0x13c6b8;

label_0x13c740: ;

label_0x13c748: ;
    r36 = DYMsg(r5[0x80], @selector(monogramAvatarForTitle:size:), v2, v3);
    r37 = DYMsg(intoImageView, @selector(setImage:), r36);

label_0x13c76c: ;
    r38 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), loadURL);
    if (!r38) goto label_0x13c830;
    *(v29 - 0x58) = /* weak */ intoImageView;
    r39 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r40 = DYMsg(r39, @selector(dataTaskWithURL:completionHandler:), r38, &local_0x20);
    r41 = DYMsg(r40, @selector(resume));
    goto label_0x13c6d8;
    goto label_0x13c844;

label_0x13c844: ;
    goto label_0x13c854;
    r42 = __Unwind_Resume((r5 + 0x40));

label_0x13c440: ;
label_0x13c518: ;
label_0x13c554: ;
label_0x13c55c: ;
label_0x13c644: ;
label_0x13c6b4: ;
label_0x13c6b8: ;
label_0x13c6e0: ;
label_0x13c6e4: ;
label_0x13c730: ;
label_0x13c830: ;
label_0x13c854: ;
    return;
}

// [0x13c85c..0x13c860]
- (id)cache {
    return self->_cache;
}

// [0x13c860..0x13c87c]
- (void)setCache:(id)cache {
    self->_cache = cache;
    return;
}

// [0x13c87c..0x13c880]
- (id)diskCacheDir {
    return self->_diskCacheDir;
}

// [0x13c880..0x13c884]
- (void)setDiskCacheDir:(id)diskCacheDir {
    self->_diskCacheDir = diskCacheDir;
    return;
}

// [0x13c884..0x13c888]
- (id)diskIOQueue {
    return self->_diskIOQueue;
}

// [0x13c888..0x13c8a4]
- (void)setDiskIOQueue:(id)diskIOQueue {
    self->_diskIOQueue = diskIOQueue;
    return;
}


// [0x13cb58..0x13cba4]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d288 != -1) goto label_0x13cb8c;

label_0x13cb74: ;
    return g_data_0x88d280;

label_0x13cb8c: ;
    r1 = DYCallSDK(dispatch_once, 0x88d288, __global_block_0x13da7c);
    goto label_0x13cb74;
    return (id)DYVal();
}

// [0x13cba4..0x13cf3c]
+ (id)cachedDouyinImageForURLString:(id)cachedDouyinImageForURLString {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v2, v29, v8, w1;
    r1 = DYMsg(cachedDouyinImageForURLString, @selector(length));
    if (!r1) goto label_0x13ceb4;
    r2 = DYCallSDK(NSSelectorFromString, @"sharedManager", cachedDouyinImageForURLString);
    if (!DYCallSDK(NSClassFromString, @"BDWebImageManager")) goto label_0x13ccd8;
    r3 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"BDWebImageManager"), r2, cachedDouyinImageForURLString);
    if (!(r3 & 1)) goto label_0x13cc7c;
    r4 = DYMsg(DYCallSDK(NSClassFromString, @"BDWebImageManager"), r2, cachedDouyinImageForURLString);
    r5 = DYCallSDK(NSSelectorFromString, @"cacheKeyForURL:", r2, cachedDouyinImageForURLString);
    r6 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), cachedDouyinImageForURLString);
    if (!r4) goto label_0x13cc94;
    if (!r6) goto label_0x13cc94;
    r7 = DYCallSDK(objc_opt_respondsToSelector, r4, r5, cachedDouyinImageForURLString);
    if (!(r7 & 1)) goto label_0x13cc84;
    r8 = DYMsg(r4, r5, r6);
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, r6);
    if (!(r10 & 1)) goto label_0x13cc8c;
    r11 = DYMsg(r8, @selector(length));
    if (!r11) goto label_0x13cc8c;
    goto label_0x13cc90;

label_0x13cc7c: ;
    goto label_0x13ccd8;

label_0x13cc84: ;
    goto label_0x13cc94;

label_0x13cc8c: ;

label_0x13cc94: ;
    r12 = DYCallSDK(NSSelectorFromString, @"imageCache");
    if (!r4) goto label_0x13ccc8;
    r13 = DYCallSDK(objc_opt_respondsToSelector, r4, r12);
    if (!(r13 & 1)) goto label_0x13ccc8;
    r14 = DYMsg(r4, r12, v2);
    goto label_0x13cccc;

label_0x13ccc8: ;
    if (0) goto label_0x13cd18;

label_0x13ccd8: ;
    r15 = DYCallSDK(NSSelectorFromString, @"sharedImageCache");
    if (!DYCallSDK(NSClassFromString, @"BDImageCache")) goto label_0x13ce8c;
    r16 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"BDImageCache"), r15);
    if (!(r16 & 1)) goto label_0x13ce8c;
    r17 = DYMsg(DYCallSDK(NSClassFromString, @"BDImageCache"), r15, v2);
    if (!r17) goto label_0x13ce8c;

label_0x13cd18: ;
    r18 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r19 = DYMsg(0, @selector(length));
    if (!r19) goto label_0x13cd38;
    r20 = DYMsg(r18, @selector(addObject:), 0);
    r21 = DYMsg(r18, @selector(addObject:), cachedDouyinImageForURLString);
    r22 = DYMsg(cachedDouyinImageForURLString, @selector(rangeOfString:), @"?");
    if (r22 < 9223372036854775807) goto label_0x13cd70;
    r23 = DYMsg(cachedDouyinImageForURLString, @selector(substringToIndex:), r22);
    r24 = DYMsg(r18, @selector(addObject:), r23);

label_0x13cd70: ;
    r25 = DYCallSDK(NSSelectorFromString, @"imageFromMemoryCacheForKey:");
    r26 = DYCallSDK(objc_opt_respondsToSelector, r17, r25);
    if (!(r26 & 1)) goto label_0x13ce04;
    r27 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r27) goto label_0x13ce00;

label_0x13cda8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x13cdb8;
    r28 = DYCallSDK(objc_enumerationMutation, r18);
    r29 = DYMsg(r17, r25, (*DYVal(v8))[0]);
    r30 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, r29, r30, (*DYVal(v8))[0]);
    if ((r31 & 1)) goto label_0x13ce94;
    if ((0 + 1) < r27) goto label_0x13cdac;
    r32 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r32) goto label_0x13cda8;

label_0x13ce04: ;
    r33 = DYCallSDK(NSSelectorFromString, @"imageFromCacheForKey:");
    r34 = DYCallSDK(objc_opt_respondsToSelector, r17, r33);
    if (!(r34 & 1)) goto label_0x13cea0;
    r35 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r35) goto label_0x13ce84;

label_0x13ce30: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x13ce40;
    r36 = DYCallSDK(objc_enumerationMutation, r18);
    r37 = DYMsg(r17, r33, (*DYVal(v8))[0]);
    r38 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, r37, r38, (*DYVal(v8))[0]);
    if ((r39 & 1)) goto label_0x13ce94;
    if ((0 + 1) < r35) goto label_0x13ce34;
    r40 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r40) goto label_0x13ce30;

label_0x13ce84: ;
    goto label_0x13ce98;
    goto label_0x13ceb4;

label_0x13ce94: ;
    goto label_0x13cea4;

label_0x13cea0: ;
    if (!1) goto label_0x13ceb8;

label_0x13ceb4: ;
    if (stack_chk_guard != v8) goto label_0x13ced0;
    return 0;

label_0x13ced0: ;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;
    goto label_0x13cf28;

label_0x13cf24: ;
    r41 = __Unwind_Resume();

label_0x13cf28: ;
    if (w1 != 1) goto label_0x13cf24;
    r42 = DYCallSDK(objc_begin_catch);
    r43 = DYCallSDK(objc_end_catch, r42);
    goto label_0x13ceb4;

label_0x13cc90: ;
label_0x13cccc: ;
label_0x13cd38: ;
label_0x13cdac: ;
label_0x13cdb8: ;
label_0x13ce00: ;
label_0x13ce34: ;
label_0x13ce40: ;
label_0x13ce8c: ;
label_0x13ce98: ;
label_0x13cea4: ;
label_0x13ceb8: ;
    return (id)DYVal();
}

// [0x13cf3c..0x13d038]
+ (id)softAvatarPlaceholderOfSize:(CGSize)softAvatarPlaceholderOfSize {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x10;
    if (g_data_0x88d298 != -1) goto label_0x13d020;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%.0fx%.0.0f");
    r2 = DYMsg(g_data_0x88d290, @selector(objectForKey:), r1);
    if (!r2) goto label_0x13cfb0;
    goto label_0x13d00c;
    r3 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), r1);
    r4 = DYMsg(r3, @selector(imageWithActions:), &local_0x10);
    if (!r4) goto label_0x13d008;
    r5 = DYMsg(g_data_0x88d290, @selector(setObject:forKey:), r4, r1);
    return r4;

label_0x13d020: ;
    r6 = DYCallSDK(dispatch_once, 0x88d298, __global_block_0x13da58);
    goto label_0x13cf64;

label_0x13cf64: ;
label_0x13cfb0: ;
label_0x13d008: ;
label_0x13d00c: ;
    return (id)DYVal();
}

// [0x13d038..0x13d38c]
+ (id)monogramAvatarForTitle:(id)monogramAvatarForTitle size:(CGSize)size {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x20, local_0x60, local_0x70, local_0x80, local_0x90, local_0xa0;
    DYVal stack_chk_guard, v2, v4, v5;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), monogramAvatarForTitle, size, v4, v5);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), monogramAvatarForTitle, size, v4, v5);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x90, 2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x90, 2, v4, v5);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x90, 2, v4, v5);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x80, 2);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x80, 2, v4, v5);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x80, 2, v4, v5);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x70, 2);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x70, 2, v4, v5);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x70, 2, v4, v5);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x60, 2);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa0, 4);
    r14 = DYMsg(monogramAvatarForTitle, @selector(hash));
    r15 = DYMsg(r13, @selector(count));
    r16 = DYMsg(r13, @selector(objectAtIndexedSubscript:), &local_0xa0);
    r17 = DYMsg(monogramAvatarForTitle, @selector(length));
    if (!r17) goto label_0x13d2f4;
    r18 = DYMsg(monogramAvatarForTitle, @selector(substringToIndex:), 1);
    goto label_0x13d2fc;

label_0x13d2f4: ;
    r19 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), v2);
    r20 = DYMsg(r19, @selector(imageWithActions:), &local_0x20);
    if (stack_chk_guard != &hook_or_fn_0x13d7fc) goto label_0x13d388;
    return r20;

label_0x13d388: ;

label_0x13d2fc: ;
    return (id)DYVal();
}

// [0x13d38c..0x13d690]
+ (id)pastelArtworkForIndex:(NSUInteger)pastelArtworkForIndex size:(CGSize)size {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x28, local_0x60, local_0x70, local_0x80, local_0x90, local_0xa0;
    DYVal stack_chk_guard, v4, v5;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), pastelArtworkForIndex, size, v4, v5);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), pastelArtworkForIndex, size, v4, v5);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x90, 2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x90, 2, v4, v5);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x90, 2, v4, v5);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x80, 2);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x80, 2, v4, v5);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x80, 2, v4, v5);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x70, 2);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x70, 2, v4, v5);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x70, 2, v4, v5);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x60, 2);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa0, 4);
    r14 = DYMsg(r13, @selector(count));
    r15 = DYMsg(r13, @selector(objectAtIndexedSubscript:), &local_0xa0);
    r16 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:), &local_0xa0);
    r17 = DYMsg(r16, @selector(imageWithActions:), &local_0x28);
    if (stack_chk_guard != &hook_or_fn_0x13d690) goto label_0x13d68c;
    return r17;

label_0x13d68c: ;
    return (id)DYVal();
}

@end
