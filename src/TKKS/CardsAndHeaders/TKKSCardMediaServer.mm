// ============================================================================
//  TKKSCardMediaServer.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCardMediaServer : NSObject <UIImagePickerControllerDelegate, UINavigationControllerDelegate, PHPickerViewControllerDelegate, WKURLSchemeHandler>
//  Layout    : Binary Class @ 0x882c58 | Instance Size: 72 bytes
//  Members   : 8 ivars, 12 properties, 33 methods, 27 helper/hook funcs
//  Class Refs: DAIInsDialogAction, DAITheme, NSArray, NSCache, NSData, NSDictionary, NSFileManager, NSHTTPURLResponse (+21 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0f7c60..0x0f7d30] // Refs: UIImage
DYVal hook_or_fn_0x0f7c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    DYVal v30;
    r1 = [UIImage class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x0f7cb0;
    r3 = DY_SDK_CALL(objc_sync_enter, arg0[0x20], r1, arg2, v30);
    r4 = [arg0[0x20] addObject:arg1];
    r5 = DY_SDK_CALL(objc_sync_exit, arg0[0x20], r1, arg1, v30);
    r6 = DY_SDK_CALL(dispatch_group_leave, arg0[0x28], r1, arg1, v30);
    goto label_0x0f7d14;
    r7 = [arg0[0x30] loadFileRepresentationForTypeIdentifier:@"public.image" completionHandler:&local_0x0];
    return arg1;
    r8 = DY_SDK_CALL(objc_sync_exit, arg0[0x30], r1, @"public.image", &local_0x0);
    r9 = __Unwind_Resume(arg1, r1, @"public.image", &local_0x0);

label_0x0f7cb0: ;
label_0x0f7d14: ;
    return (DYVal)DYVal();
}

// [0x0f7d30..0x0f7d3c]
DYVal hook_or_fn_0x0f7d30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 finishPickingWithImages:arg2];
}

// [0x0f7d3c..0x0f7de8] // Refs: NSData, UIImage
DYVal hook_or_fn_0x0f7d3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg1) goto label_0x0f7dbc;
    r1 = [NSData dataWithContentsOfURL:arg1];
    if (!r1) goto label_0x0f7dc0;
    r2 = [UIImage imageWithData:r1];
    if (!r2) goto label_0x0f7dc0;
    r3 = DY_SDK_CALL(objc_sync_enter, arg0[0x20], arg1, r1, arg3);
    r4 = [arg0[0x20] addObject:r2];
    r5 = DY_SDK_CALL(objc_sync_exit, arg0[0x20], arg1, r2, arg3);
    goto label_0x0f7dc0;

label_0x0f7dbc: ;

label_0x0f7dc0: ;
    r6 = DY_SDK_CALL(dispatch_group_leave, arg0[0x28]);
    return arg1;
    r7 = DY_SDK_CALL(objc_sync_exit, arg0[0x20]);
    r8 = __Unwind_Resume(arg1);
    return (DYVal)DYVal();
}

// [0x0f7de8..0x0f7dfc]
DYVal hook_or_fn_0x0f7de8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] finishPickingWithImages:NSArray0__struct];
}

// [0x0f7dfc..0x0f7e68] // Refs: NSArray
DYVal hook_or_fn_0x0f7dfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal stack_chk_guard, v19, v21;
    if (!v21) goto label_0x0f7e40;
    r1 = [NSArray arrayWithObjects:&local_0x0 count:1];
    goto label_0x0f7e44;
    r2 = [(id)v19 finishPickingWithImages:NSArray0__struct];
    if (!v21) goto label_0x0f7e54;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0f7e64;
    return NSArray0__struct;

label_0x0f7e64: ;

label_0x0f7e40: ;
label_0x0f7e44: ;
label_0x0f7e54: ;
    return (DYVal)DYVal();
}

// [0x0f7e68..0x0f7e90]
DYVal hook_or_fn_0x0f7e68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) openLocalSafariPhotoUploaderMultiple:arg0[0x28]];
    return *(arg0 + 0x20);
}

// [0x0f7e90..0x0f7edc] // Refs: UIImagePickerController
DYVal hook_or_fn_0x0f7e90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [[UIImagePickerController alloc] init];
    r2 = [(id)r1 setSourceType:0];
    r3 = [(id)r1 setDelegate:*(arg0 + 0x28)];
    r4 = [arg0[0x20] presentViewController:r1 animated:1 completion:0];
    return r1;
}

// [0x0f7edc..0x0f7f7c] // Refs: PHPickerConfiguration, PHPickerFilter, PHPickerViewController
DYVal hook_or_fn_0x0f7edc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [[PHPickerConfiguration alloc] init];
    r2 = [PHPickerFilter imagesFilter];
    r3 = [(id)r1 setFilter:r2];
    r4 = [(id)r1 setSelectionLimit:((arg0[0x30] != 0) ? 9 : (0 + 1))];
    r5 = [(id)r1 setPreferredAssetRepresentationMode:1];
    r6 = [[PHPickerViewController alloc] initWithConfiguration:r1];
    r7 = [(id)r6 setDelegate:*(arg0 + 0x28)];
    r8 = [arg0[0x20] presentViewController:r6 animated:1 completion:0];
    return r1;
}

// [0x0f7f7c..0x0f7fa4]
DYVal hook_or_fn_0x0f7f7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) finishPickingWithImages:NSArray0__struct];
    return *(arg0 + 0x20);
}

// [0x0f7fa4..0x0f802c] // Refs: UIApplication
DYVal hook_or_fn_0x0f7fa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 beginBackgroundTaskWithName:@"TKKSCardMediaUpload" expirationHandler:&local_0x8];
    r3 = [(id)*(arg0 + 0x20) setPhotoBgTask:r2];
    return (&local_0x8 + 0x20);
    r4 = __Unwind_Resume((&local_0x8 + 0x20), (arg0 + 0x20), r2, &local_0x8);
    return (DYVal)DYVal();
}

// [0x0f802c..0x0f84d0] // Refs: NSMutableData, NSString, UIImage
DYVal hook_or_fn_0x0f802c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x110, local_0x40, local_0x8c, local_0x90;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = (chkstk_darwin)(arg0, v30, arg2, arg3);
    if (!*(r1 + 0x30)) goto label_0x0f84b4;
    r2 = [(id)*(r1 + 0x30) photoServerFD];
    if (r2 != r1[0x38]) goto label_0x0f84b4;
    r3 = DY_SDK_CALL(accept, r1[0x38], (v29 - 0x70), &local_0x8c, arg3);
    if (((r3 >> 31) & 1)) goto label_0x0f84b4;
    r4 = [NSMutableData data];
    r5 = [@"\r\n\r\n" dataUsingEncoding:4];
    r6 = [(id)r4 length];
    if (16) goto label_0x0f8268;
    r7 = DY_SDK_CALL(recv, r3, &local_0x110, 0x2000, 0);
    if (r7 < 1) goto label_0x0f8268;
    r8 = [(id)r4 appendBytes:&local_0x110 length:r7];
    r9 = [(id)r4 length];
    r10 = [(id)r4 rangeOfData:r5 options:0 range:0];
    if (r10 == 9223372036854775807) goto label_0x0f80e8;
    r11 = [(id)r4 subdataWithRange:0];
    r12 = [[NSString alloc] initWithData:r11 encoding:4];
    r13 = [((r12 == 0) ? @"" : r12) componentsSeparatedByString:@"\r\n"];
    r14 = [(id)r13 firstObject];
    r15 = [((r14 == 0) ? @"" : r14) hasPrefix:@"GET "];
    if (!r15) goto label_0x0f827c;
    r16 = [r1[0x20] dataUsingEncoding:4];
    r17 = [(id)r16 length];
    r18 = [NSString stringWithFormat:@"HTTP/1.1 200 OK\r\nContent-Type: text/html; charset=utf-8\r\nContent-Length: %lu\r\nConnection: close\r\n\r\n"];
    r19 = [(id)r18 dataUsingEncoding:4];
    r20 = [(id)r19 bytes];
    r21 = [(id)r19 length];
    r22 = DY_SDK_CALL(send, r3, r20, r21, 0);
    r23 = [(id)r16 bytes];
    r24 = [(id)r16 length];
    r25 = DY_SDK_CALL(send, r3, r23, r24, 0);
    r26 = DY_SDK_CALL(close, r3, r23, r24, 0);
    goto label_0x0f8334;

label_0x0f8268: ;
    r27 = DY_SDK_CALL(close, r18);
    goto label_0x0f8070;

label_0x0f827c: ;
    r28 = [((r14 == 0) ? @"" : r14) hasPrefix:@"POST /img"];
    if (!r28) goto label_0x0f832c;
    r29 = [(id)r13 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (!r29) goto label_0x0f8368;

label_0x0f82b4: ;
    if ((*v8) == (*v8)) goto label_0x0f82c4;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x0f82c4: ;
    r31 = [v8[0] lowercaseString];
    r32 = [(id)r31 hasPrefix:@"content-length:"];
    if (!r32) goto label_0x0f8310;
    r33 = [v8[0] substringFromIndex:15];
    r34 = [(id)r33 longLongValue];
    if ((0 + 1) < r29) goto label_0x0f82b8;
    r35 = [(id)r13 countByEnumeratingWithState:&local_0x40 objects:&local_0x90 count:16];
    if (r35) goto label_0x0f82b4;
    goto label_0x0f836c;

label_0x0f832c: ;
    r36 = DY_SDK_CALL(close, r3);

label_0x0f8334: ;

label_0x0f833c: ;
    if (0 != 3) goto label_0x0f8070;
    goto label_0x0f84b4;

label_0x0f8368: ;
    r37 = [NSMutableData data];
    r38 = [(id)r4 length];
    if (r38 ls (r23 + r16)) goto label_0x0f83b4;
    r39 = [(id)r4 bytes];
    r40 = [(id)r4 length];
    r41 = [(id)r37 appendBytes:(r39 + (r23 + r16)) length:(r40 - (r23 + r16))];

label_0x0f83b4: ;
    r42 = [(id)r37 length];
    if (r42 >= 0) goto label_0x0f8400;
    r43 = [(id)r37 length];
    if (v8 hi 24) goto label_0x0f8400;
    r44 = DY_SDK_CALL(recv, r3, &local_0x110, 0x2000, 0);
    if (r44 < 1) goto label_0x0f8400;
    r45 = [(id)r37 appendBytes:&local_0x110 length:r44];
    goto label_0x0f83c0;
    r46 = [UIImage imageWithData:r37];
    if (!r46) goto label_0x0f8424;
    r47 = [r32[0x28] addObject:r46];

label_0x0f8424: ;
    r48 = DY_SDK_CALL(send, r3, "HTTP/1.1 200 OK\r\nContent-Length: 2\r\nConnection: close\r\n\r\nok", 59, 0);
    r49 = DY_SDK_CALL(close, r3, "HTTP/1.1 200 OK\r\nContent-Length: 2\r\nConnection: close\r\n\r\nok", 59, 0);
    r50 = [(id)r49 containsString:@"last=1"];
    if ((r50 & 1)) goto label_0x0f846c;
    if (!(r32[0x3c] & 1)) goto label_0x0f846c;
    goto label_0x0f84a0;

label_0x0f846c: ;
    r51 = [r32[0x28] copy];
    r52 = [(id)*(r32 + 0x30) stopPhotoServer];
    r53 = [(id)*(r32 + 0x30) finishPickingWithImages:r51];
    if ((0 & 1)) goto label_0x0f833c;
    goto label_0x0f8340;
    if ((*stack_chk_guard) != v8) goto label_0x0f84cc;
    return r37;

label_0x0f84cc: ;

label_0x0f8070: ;
label_0x0f80e8: ;
label_0x0f82b8: ;
label_0x0f8310: ;
label_0x0f8340: ;
label_0x0f836c: ;
label_0x0f83c0: ;
label_0x0f8400: ;
label_0x0f84a0: ;
label_0x0f84b4: ;
    return (DYVal)DYVal();
}

// [0x0f84d0..0x0f8518] // Refs: UIApplication
DYVal hook_or_fn_0x0f84d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!arg0[0x20]) goto label_0x0f8514;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 openURL:arg0[0x20] options:NSDictionary0__struct completionHandler:0];
    return r1;

label_0x0f8514: ;
    return v0;
}

// [0x0f8518..0x0f853c]
DYVal hook_or_fn_0x0f8518(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) stopPhotoServer];
    return *(arg0 + 0x20);
}

// [0x0f853c..0x0f8574] // Refs: UIApplication
DYVal hook_or_fn_0x0f853c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 endBackgroundTask:arg0[0x20]];
    return r1;
}

// [0x0f8574..0x0f8668] // Refs: NSMutableArray
DYVal hook_or_fn_0x0f8574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x30, local_0x78;
    DYVal stack_chk_guard, v0, v8;
    r1 = [NSMutableArray array];
    r2 = [arg0[0x20] countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (!r2) goto label_0x0f861c;

label_0x0f85c4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f85d4;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);

label_0x0f85d4: ;
    r4 = [(id)v0 saveImage:v8[0] forInstanceId:((v8 == 0) ? @"default" : v8)];
    if (!r4) goto label_0x0f8600;
    r5 = [(id)r1 addObject:r4];
    if ((0 + 1) < r2) goto label_0x0f85c8;
    r6 = [arg0[0x20] countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (r6) goto label_0x0f85c4;
    r7 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, &local_0x30, &local_0x78);
    if ((*stack_chk_guard) != &hook_or_fn_0x0f8668) goto label_0x0f8664;
    return r1;

label_0x0f8664: ;

label_0x0f85c8: ;
label_0x0f8600: ;
label_0x0f861c: ;
    return (DYVal)DYVal();
}

// [0x0f8668..0x0f866c]
DYVal hook_or_fn_0x0f8668(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, v8[0x10], arg3);
}

// [0x0f866c..0x0f874c] // Refs: NSMutableString
DYVal hook_or_fn_0x0f866c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x0f873c;
    r2 = [(id)arg0 length];
    r3 = [NSMutableString stringWithCapacity:((r2 < 48) ? r2 : 48)];
    r4 = [(id)arg0 length];
    if (0 >= r4) goto label_0x0f8728;
    r5 = [(id)r3 length];
    if (r5 >= 48) goto label_0x0f8728;
    r6 = [(id)arg0 characterAtIndex:0];
    r7 = [(id)r3 appendFormat:(((48 - 0x41) < 26) ? @"%C" : ((r6 < 0x5f) ? @"%C" : ((r6 == 45) ? @"%C" : @"_")))];
    goto label_0x0f86d0;
    r8 = [(id)r3 length];
    return ((r8 == 0) ? @"anon" : r3);

label_0x0f86d0: ;
label_0x0f8728: ;
label_0x0f873c: ;
    return (DYVal)DYVal();
}

// [0x0f874c..0x0f877c] // Refs: NSFileManager
DYVal hook_or_fn_0x0f874c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [NSFileManager defaultManager];
    r2 = [(id)r1 removeItemAtPath:arg0[0x20] error:0];
    return r1;
}

// [0x0f877c..0x0f8840] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x0f877c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    double d2 = 0.0, d8 = 0.0;
    r1 = [(id)arg0 size];
    if (d2 ls d8) goto label_0x0f8834;
    r2 = [UIGraphicsImageRendererFormat defaultFormat];
    r3 = [(id)r2 setScale:arg2];
    r4 = [[UIGraphicsImageRenderer alloc] initWithSize:r2 format:arg3];
    r5 = [(id)r4 imageWithActions:&local_0x8];

label_0x0f8834: ;
    return r5;
}

// [0x0f8840..0x0f8844]
DYVal hook_or_fn_0x0f8840(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] drawInRect:arg2];
}

// [0x0f8844..0x0f88c0]
DYVal hook_or_fn_0x0f8844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg0;
}

// [0x0f88c0..0x0f8980] // Refs: NSData
DYVal hook_or_fn_0x0f88c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [NSData dataWithContentsOfFile:arg0[0x20]];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x0f8944;
    r3 = [arg0[0x28] lowercaseString];
    r4 = [(id)r3 hasSuffix:@".png"];
    goto label_0x0f896c;

label_0x0f8944: ;
    r5 = [((r4 != 0) ? @"image/png" : @"image/jpeg")[0xda0] data];

label_0x0f896c: ;
    r6 = hook_or_fn_0x0f8844();
    return r1;
}

// [0x0f8980..0x0f8cc4] // Refs: NSData, NSURL, TKKSImageLoader
DYVal hook_or_fn_0x0f8980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x18;
    r1 = [arg0[0x20] urlString];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x0f89e0;
    r3 = [arg0[0x20] urlString];
    r4 = [TKKSImageLoader cachedDouyinImageForURLString:r3];
    if (r4) goto label_0x0f8a10;

label_0x0f89e0: ;
    r5 = [arg0[0x20] fallbackImage];
    if (!r5) goto label_0x0f8a88;
    r6 = [arg0[0x20] fallbackImage];
    if (!r6) goto label_0x0f8a88;

label_0x0f8a10: ;
    r7 = hook_or_fn_0x0f877c(r6);
    r8 = DY_SDK_CALL(UIImageJPEGRepresentation, r7);
    r9 = [(id)r8 length];
    if (!r9) goto label_0x0f8a84;
    r10 = [arg0[0x28] avatarMemCache];
    r11 = [(id)r8 length];
    r12 = [(id)r10 setObject:r8 forKey:arg0[0x30] cost:r11];
    r13 = hook_or_fn_0x0f8844(arg0[0x38], r8, @"image/jpeg", 200);
    goto label_0x0f8cb4;

label_0x0f8a88: ;
    r14 = [arg0[0x28] avatarDiskCacheDirectory];
    r15 = [arg0[0x30] stringByAppendingString:@".jpg"];
    r16 = [(id)r14 stringByAppendingPathComponent:r15];
    r17 = [NSData dataWithContentsOfFile:r16];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x0f8b24;
    r19 = [arg0[0x28] avatarMemCache];
    r20 = [(id)r17 length];
    r21 = [(id)r19 setObject:r17 forKey:arg0[0x30] cost:r20];
    r22 = hook_or_fn_0x0f8844(arg0[0x38], r17, @"image/jpeg", 200);
    goto label_0x0f8cb0;

label_0x0f8b24: ;
    r23 = [arg0[0x20] urlString];
    r24 = [(id)r23 length];
    if (!r24) goto label_0x0f8b9c;
    r25 = [arg0[0x20] urlString];
    r26 = [NSURL URLWithString:r25];
    if (!r26) goto label_0x0f8c6c;
    r27 = [(id)r26 scheme];
    r28 = [(id)r27 isEqualToString:@"https"];
    if (!r28) goto label_0x0f8ba8;
    goto label_0x0f8bd4;
    goto label_0x0f8c6c;

label_0x0f8ba8: ;
    r29 = [0 scheme];
    r30 = [(id)r29 isEqualToString:@"http"];
    if (!r30) goto label_0x0f8c6c;

label_0x0f8bd4: ;
    r31 = [arg0[0x28] avatarSession];
    r32 = [(id)r31 dataTaskWithURL:0 completionHandler:&local_0x18];
    r33 = [(id)r32 resume];
    goto label_0x0f8ca8;

label_0x0f8c6c: ;
    r34 = [r32[0x20] displayName];
    r35 = hook_or_fn_0x0f8de8(r34);
    r36 = hook_or_fn_0x0f8844(r32[0x38], r35, @"image/png", 200);

label_0x0f8ca8: ;
    return r6;

label_0x0f8a84: ;
label_0x0f8b9c: ;
label_0x0f8cb0: ;
label_0x0f8cb4: ;
    return (DYVal)DYVal();
}

// [0x0f8cc4..0x0f8de8] // Refs: UIImage
DYVal hook_or_fn_0x0f8cc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [(id)arg1 length];
    if (r1 < 0x65) goto label_0x0f8da0;
    r2 = [UIImage imageWithData:arg1];
    if (!r2) goto label_0x0f8d3c;
    r3 = hook_or_fn_0x0f877c(r2, arg1, arg1, arg3);
    r4 = DY_SDK_CALL(UIImageJPEGRepresentation, r3, arg1, arg1, arg3);
    goto label_0x0f8d44;
    r5 = [(id)arg1 length];
    if (!r5) goto label_0x0f8d98;
    r6 = [arg0[0x20] avatarMemCache];
    r7 = [(id)arg1 length];
    r8 = [(id)r6 setObject:arg1 forKey:arg0[0x28] cost:r7];
    r9 = [(id)arg1 writeToFile:arg0[0x30] atomically:1];
    r10 = hook_or_fn_0x0f8844(arg0[0x38], arg1, @"image/jpeg", 200);
    goto label_0x0f8dd8;

label_0x0f8da0: ;
    r11 = [arg0[0x40] displayName];
    r12 = hook_or_fn_0x0f8de8(r11);
    r13 = hook_or_fn_0x0f8844(arg0[0x38], r12, @"image/png", 200);
    return arg1;

label_0x0f8d3c: ;
label_0x0f8d44: ;
label_0x0f8d98: ;
label_0x0f8dd8: ;
    return (DYVal)DYVal();
}

// [0x0f8de8..0x0f8ec0] // Refs: NSData, UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x0f8de8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v30;
    r1 = [UIGraphicsImageRendererFormat defaultFormat];
    r2 = [(id)r1 setScale:arg2];
    r3 = [[UIGraphicsImageRenderer alloc] initWithSize:r1 format:arg3];
    r4 = [(id)r3 imageWithActions:&local_0x8];
    r5 = DY_SDK_CALL(UIImagePNGRepresentation, r4, v30, &local_0x8, arg3);
    if (!r5) goto label_0x0f8e88;
    goto label_0x0f8e9c;
    r6 = [NSData data];
    return r6;

label_0x0f8e88: ;
label_0x0f8e9c: ;
    return (DYVal)DYVal();
}

// [0x0f8ec0..0x0f9020] // Refs: NSDictionary, UIColor, UIFont
DYVal hook_or_fn_0x0f8ec0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard, v2, v3, v4, v5;
    r1 = [arg0[0x20] length];
    if (!r1) goto label_0x0f8f04;
    r2 = [arg0[0x20] hash];
    goto label_0x0f8f08;

label_0x0f8f08: ;
    r3 = [UIColor colorWithHue:v2 saturation:v3 brightness:v4 alpha:v5];
    r4 = [(id)r3 setFill];
    r5 = DY_SDK_CALL(UIRectFill, r3);
    r6 = [arg0[0x20] length];
    if (!r6) goto label_0x0f8f70;
    r7 = [arg0[0x20] substringToIndex:1];
    goto label_0x0f8f78;

label_0x0f8f70: ;
    r8 = [UIFont systemFontOfSize:v2 weight:v3];
    r9 = [UIColor whiteColor];
    r10 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r11 = [@"✦" sizeWithAttributes:r10];
    r12 = [@"✦" drawAtPoint:r10 withAttributes:&local_0x8];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0f901c;
    return @"✦";

label_0x0f901c: ;

label_0x0f8f04: ;
label_0x0f8f78: ;
    return (DYVal)DYVal();
}

// [0x0f9020..0x0f91c4] // Refs: NSDictionary, NSHTTPURLResponse, NSString, NSURL
DYVal hook_or_fn_0x0f9020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x28, local_0x8;
    DYVal stack_chk_guard, v0, v8, w1;
    r1 = [arg0[0x20] request];
    r2 = [(id)r1 URL];
    if (!r2) goto label_0x0f9070;
    goto label_0x0f9090;

label_0x0f9070: ;
    r3 = [NSURL URLWithString:@"tuki-media://empty"];
    r4 = [(id)r1 length];
    r5 = [NSString stringWithFormat:@"%lu"];
    r6 = [NSDictionary dictionaryWithObjects:&local_0x28 forKeys:&local_0x8 count:4];
    r7 = [[NSHTTPURLResponse alloc] initWithURL:r3 statusCode:arg0[0x38] HTTPVersion:@"HTTP/1.1" headerFields:r6];
    r8 = [arg0[0x20] didReceiveResponse:r7];
    r9 = [arg0[0x30] length];
    if (!r9) goto label_0x0f9178;
    r10 = [arg0[0x20] didReceiveData:arg0[0x30]];

label_0x0f9178: ;
    r11 = [arg0[0x20] didFinish];

label_0x0f918c: ;
    if ((*stack_chk_guard) != v8) goto label_0x0f91a0;
    return v0;

label_0x0f91a0: ;
    goto label_0x0f91b0;
    goto label_0x0f91b0;

label_0x0f91ac: ;
    r12 = __Unwind_Resume();

label_0x0f91b0: ;
    if (w1 != 1) goto label_0x0f91ac;
    r13 = DY_SDK_CALL(objc_begin_catch);
    r14 = DY_SDK_CALL(objc_end_catch, r13);
    goto label_0x0f918c;

label_0x0f9090: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSCardMediaServer

@implementation TKKSCardMediaServer

// [0x0f69c4..0x0f6aac]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [super init];
    if (!r1) goto label_0x0f6aa0;
    r2 = [[NSCache alloc] init];
    *(r1 + 0x10) = r2;
    r3 = [r1[0x10] setCountLimit:220];
    r4 = [r1[0x10] setTotalCostLimit:0x1400000];
    r5 = [NSMutableDictionary dictionary];
    *(r1 + 0x18) = r5;
    r6 = DY_SDK_CALL(dispatch_queue_create, "com.tukikingskin.cards.media", dispatch_queue_attr_concurrent, 0x1400000);
    *(r1 + 0x20) = r6;
    r7 = [NSURLSessionConfiguration defaultSessionConfiguration];
    r8 = [(id)r7 setTimeoutIntervalForRequest:0x1400000];
    r9 = [(id)r7 setHTTPMaximumConnectionsPerHost:6];
    r10 = [(id)r7 setHTTPAdditionalHeaders:@{@"User-Agent": @"Aweme/41.3.0 (iPhone; iOS 18.0; Scale/3.00)"}];
    r11 = [NSURLSession sessionWithConfiguration:r7];
    *(r1 + 0x28) = r11;
    *(r1 + 0x8) = -1;
    *(r1 + 0x40) = (*UIBackgroundTaskInvalid);

label_0x0f6aa0: ;
    return r1;
}

// [0x0f6aac..0x0f6b68]
- (id)cardMediaRootDirectory {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1);
    r2 = [(id)r1 firstObject];
    if (!r2) goto label_0x0f6af0;
    goto label_0x0f6b00;

label_0x0f6af0: ;
    r3 = DY_SDK_CALL(NSTemporaryDirectory);
    r4 = [(id)r3 stringByAppendingPathComponent:@"TukiKingskinAssets"];
    r5 = [(id)r4 stringByAppendingPathComponent:@"CardMedia"];
    r6 = [NSFileManager defaultManager];
    r7 = [(id)r6 createDirectoryAtPath:r5 withIntermediateDirectories:1 attributes:0 error:0];
    return r5;

label_0x0f6b00: ;
    return (id)DYVal();
}

// [0x0f6b68..0x0f6c24]
- (id)avatarDiskCacheDirectory {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 13, 1, 1);
    r2 = [(id)r1 firstObject];
    if (!r2) goto label_0x0f6bac;
    goto label_0x0f6bbc;

label_0x0f6bac: ;
    r3 = DY_SDK_CALL(NSTemporaryDirectory);
    r4 = [(id)r3 stringByAppendingPathComponent:@"TukiKingskin"];
    r5 = [(id)r4 stringByAppendingPathComponent:@"AvatarCache"];
    r6 = [NSFileManager defaultManager];
    r7 = [(id)r6 createDirectoryAtPath:r5 withIntermediateDirectories:1 attributes:0 error:0];
    return r5;

label_0x0f6bbc: ;
    return (id)DYVal();
}

// [0x0f6c24..0x0f6da0]
- (id)registerAvatarForKey:(id)registerAvatarForKey urlString:(id)urlString fallbackImage:(id)fallbackImage displayName:(id)displayName {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = registerAvatarForKey.length;
    if (!r1) goto label_0x0f6c64;
    goto label_0x0f6cac;
    r2 = urlString.length;
    if (!r2) goto label_0x0f6ca0;
    r3 = [urlString hash];
    r4 = [NSString stringWithFormat:@"u_%lu"];
    goto label_0x0f6cac;

label_0x0f6ca0: ;

label_0x0f6cac: ;
    r5 = hook_or_fn_0x0f866c(@"anon");
    if (!0) goto label_0x0f6cc8;

label_0x0f6cc8: ;
    r6 = DY_SDK_CALL(objc_sync_enter, self[0x18]);
    r7 = [self[0x18] objectForKeyedSubscript:r5];
    if (!r7) goto label_0x0f6cfc;
    goto label_0x0f6d0c;

label_0x0f6cfc: ;
    r8 = [[TKKSAvatarEntry alloc] init];
    r9 = [(id)r8 setKey:r5];
    r10 = urlString.length;
    if (!r10) goto label_0x0f6d28;
    r11 = [(id)r8 setUrlString:urlString];

label_0x0f6d28: ;
    if (!fallbackImage) goto label_0x0f6d34;
    r12 = [(id)r8 setFallbackImage:fallbackImage];
    r13 = displayName.length;
    if (!r13) goto label_0x0f6d44;
    r14 = [(id)r8 setDisplayName:displayName];

label_0x0f6d44: ;
    r15 = [self[0x18] setObject:r8 forKeyedSubscript:r5];
    r16 = DY_SDK_CALL(objc_sync_exit, self[0x18], r8, r5);
    r17 = [NSString stringWithFormat:@"tuki-avatar://%@"];
    return r17;
    r18 = DY_SDK_CALL(objc_sync_exit, self[0x18], @"tuki-avatar://%@", r5);
    r19 = __Unwind_Resume(r17, @"tuki-avatar://%@", r5);

label_0x0f6c64: ;
label_0x0f6d0c: ;
label_0x0f6d34: ;
    return (id)DYVal();
}

// [0x0f6da0..0x0f7090]
- (void)webView:(id)webView startURLSchemeTask:(id)startURLSchemeTask {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x48, local_0x8;
    DYVal v30;
    r1 = [startURLSchemeTask request];
    r2 = [(id)r1 URL];
    r3 = [(id)r2 scheme];
    r4 = [(id)r3 lowercaseString];
    r5 = [(id)r4 isEqualToString:@"tuki-media"];
    if (!r5) goto label_0x0f6ea8;
    r6 = [(id)r2 host];
    r7 = hook_or_fn_0x0f866c(((r6 == 0) ? @"" : r6), v30, @"tuki-media", startURLSchemeTask);
    r8 = [(id)r2 lastPathComponent];
    r9 = [(id)r7 length];
    if (!r9) goto label_0x0f6e78;
    r10 = [(id)r8 length];
    if (!r10) goto label_0x0f6e78;
    r11 = [(id)r8 containsString:@".."];
    if (!r11) goto label_0x0f6f48;
    r12 = [NSData data];
    r13 = hook_or_fn_0x0f8844(startURLSchemeTask, r12, @"application/octet-stream", 404);
    goto label_0x0f705c;

label_0x0f6ea8: ;
    r14 = [(id)r4 isEqualToString:@"tuki-avatar"];
    if (!r14) goto label_0x0f6f18;
    r15 = [(id)r2 host];
    r16 = hook_or_fn_0x0f866c(((r15 == 0) ? @"" : r15), @"tuki-avatar");
    r17 = [r12[0x10] objectForKey:r16];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x0f6fd8;
    r19 = hook_or_fn_0x0f8844(startURLSchemeTask, r17, @"image/jpeg", 200);
    goto label_0x0f7060;
    r20 = [NSData data];
    r21 = hook_or_fn_0x0f8844(startURLSchemeTask, r20, @"text/plain", 404);
    goto label_0x0f7068;

label_0x0f6f48: ;
    r22 = [(id)r20 cardMediaRootDirectory];
    r23 = [(id)r22 stringByAppendingPathComponent:r16];
    r24 = [(id)r23 stringByAppendingPathComponent:r17];
    r25 = DY_SDK_CALL(dispatch_async, r20[0x20], &local_0x48, r17);
    goto label_0x0f7054;

label_0x0f6fd8: ;
    r26 = DY_SDK_CALL(objc_sync_enter, r20[0x20][0x18]);
    r27 = [r20[0x20][0x18] objectForKeyedSubscript:r16];
    r28 = DY_SDK_CALL(objc_sync_exit, r20[0x20][0x18], r16);
    r29 = DY_SDK_CALL(dispatch_async, r20[0x20][0x20], &local_0x8, r16);

label_0x0f7054: ;

label_0x0f705c: ;

label_0x0f7068: ;
    return;
    r30 = DY_SDK_CALL(objc_sync_exit, r20[0x20][0x20]);
    r31 = __Unwind_Resume(webView);

label_0x0f6e78: ;
label_0x0f6f18: ;
label_0x0f7060: ;
    return;
}

// [0x0f7090..0x0f7094]
- (void)webView:(id)webView stopURLSchemeTask:(id)stopURLSchemeTask {
    return;
}

// [0x0f7094..0x0f72b4]
- (id)saveImage:(id)saveImage forInstanceId:(id)forInstanceId {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x18, local_0x30;
    DYVal stack_chk_guard, v30;
    if (!saveImage) goto label_0x0f7264;
    r1 = forInstanceId.length;
    if (!r1) goto label_0x0f7264;
    r2 = hook_or_fn_0x0f866c(forInstanceId, v30, saveImage, forInstanceId);
    r3 = [self cardMediaRootDirectory];
    r4 = [(id)r3 stringByAppendingPathComponent:r2];
    r5 = [NSFileManager defaultManager];
    r6 = [(id)r5 createDirectoryAtPath:r4 withIntermediateDirectories:1 attributes:0 error:0];
    r7 = hook_or_fn_0x0f877c(saveImage, v30, r4, 1);
    r8 = DY_SDK_CALL(UIImageJPEGRepresentation, r7, v30, r4, 1);
    r9 = [(id)r8 length];
    if (!r9) goto label_0x0f726c;
    r10 = [NSUUID UUID];
    r11 = [(id)r10 UUIDString];
    r12 = [(id)r11 substringToIndex:12];
    r13 = [(id)r12 lowercaseString];
    r14 = [NSString stringWithFormat:@"%@.jpg"];
    r15 = [(id)r4 stringByAppendingPathComponent:r14];
    r16 = [(id)r8 writeToFile:r15 atomically:1];
    if (!r16) goto label_0x0f7274;
    r17 = [NSString stringWithFormat:@"tuki-media://%@/%@"];
    r18 = [NSDictionary dictionaryWithObjects:&local_0x30 forKeys:&local_0x18 count:3];
    goto label_0x0f727c;

label_0x0f7264: ;
    goto label_0x0f7294;

label_0x0f726c: ;
    goto label_0x0f7284;

label_0x0f7274: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x0f72b0;
    return 0;

label_0x0f72b0: ;

label_0x0f727c: ;
label_0x0f7284: ;
label_0x0f7294: ;
    return (id)DYVal();
}

// [0x0f72b4..0x0f7350]
- (void)cleanupMediaForInstanceId:(id)cleanupMediaForInstanceId {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v30;
    r1 = cleanupMediaForInstanceId.length;
    if (!r1) goto label_0x0f7344;
    r2 = [self cardMediaRootDirectory];
    r3 = hook_or_fn_0x0f866c(cleanupMediaForInstanceId, v30, cleanupMediaForInstanceId);
    r4 = [(id)r2 stringByAppendingPathComponent:r3];
    r5 = DY_SDK_CALL(dispatch_async, self[0x20], &local_0x8, r3);
    return;

label_0x0f7344: ;
    return;
}

// [0x0f7350..0x0f73f8]
- (void)finishPickingWithImages:(id)images {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = [self pickingInstanceId];
    r2 = [self pickingCompletion];
    r3 = [self setPickingInstanceId:0];
    r4 = [self setPickingCompletion:0];
    if (!r2) goto label_0x0f73e4;
    r5 = DY_SDK_CALL(dispatch_async, self[0x20], &local_0x0, 0);
    return;

label_0x0f73e4: ;
    return;
}

// [0x0f73f8..0x0f7464]
- (void)stopPhotoServer {
    DYVal r1, r2;
    DYVal local_0x8;
    if (((self[0x8] >> 31) & 1)) goto label_0x0f7420;
    r1 = DY_SDK_CALL(close, self[0x8]);
    *(self + 0x8) = -1;

label_0x0f7420: ;
    if (self[0x40] == (*UIBackgroundTaskInvalid)) goto label_0x0f745c;
    *(self + 0x40) = (*UIBackgroundTaskInvalid);
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);

label_0x0f745c: ;
    return;
}

// [0x0f7464..0x0f76d0]
- (void)openLocalSafariPhotoUploaderMultiple:(BOOL)openLocalSafariPhotoUploaderMultiple {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x38, local_0x78;
    DYVal stack_chk_guard, v29;
    r1 = [self stopPhotoServer];
    r2 = DY_SDK_CALL(socket, 2, 1, 0);
    if (((r2 >> 31) & 1)) goto label_0x0f74cc;
    r3 = DY_SDK_CALL(setsockopt, r2, 0xffff, 4, (v29 - 0x84));
    r4 = DY_SDK_CALL(bind, r2, (v29 - 0x80), 16, (v29 - 0x84));
    if (r4) goto label_0x0f74c8;
    r5 = DY_SDK_CALL(listen, r2, 8, 16, (v29 - 0x84));
    if (!r5) goto label_0x0f74dc;
    r6 = DY_SDK_CALL(close, r2, 8, 16, (v29 - 0x84));
    if ((*stack_chk_guard) != 0x100007f) goto label_0x0f76a4;
    return;

label_0x0f74dc: ;
    r7 = DY_SDK_CALL(getsockname, r2, (v29 - 0x80), (v29 - 0x88));
    if (!r7) goto label_0x0f7500;
    r8 = DY_SDK_CALL(close, r2, (v29 - 0x80), (v29 - 0x88));
    goto label_0x0f74cc;

label_0x0f7500: ;
    r9 = [self setPhotoServerFD:r2];
    *(v29 - 0x90) = /* weak */ self;
    r10 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x78, r2);
    r11 = [NSString stringWithFormat:@"<!doctype html><html lang='zh-CN'><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1'><title>卡片选图</title><style>body{margin:0;padding:24px;font-family:-apple-system,sans-serif;background:#0f172a;color:#fff}.box{max-width:420px;margin:0 auto;background:rgba(255,255,255,.1);padding:20px;border-radius:20px;text-align:center}.btn{display:block;padding:14px;border-radius:14px;background:#6366f1;color:#fff;font-weight:700;margin-top:12px}input{display:none}#st{margin-top:12px;font-size:13px;color:#cbd5e1}</style></head><body><div class='box'><h3>🖼️ 为外置卡片选择图片</h3><p style='font-size:13px;color:#94a3b8'>本机直传 · 自动缩放落盘 · 零卡死</p><label class='btn' for='p'>选择照片</label><input id='p' type='file' accept='image/*' %@><div id='st'></div></div><script>const p=document.getElementById('p'),st=document.getElementById('st');p.addEventListener('change',async()=>{const fs=Array.from(p.files||[]);if(!fs.length)return;st.textContent='正在传输 '+fs.length+' 张…';for(let i=0;i<fs.length;i++){await fetch('/img?last='+(i===fs.length-1?1:0),{method:'POST',body:fs[i]});}st.textContent='✅ 已传入卡片，请切回抖音查看！';});</script></body></html>"];
    r12 = [NSMutableArray array];
    r13 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0, @"<!doctype html><html lang='zh-CN'><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1'><title>卡片选图</title><style>body{margin:0;padding:24px;font-family:-apple-system,sans-serif;background:#0f172a;color:#fff}.box{max-width:420px;margin:0 auto;background:rgba(255,255,255,.1);padding:20px;border-radius:20px;text-align:center}.btn{display:block;padding:14px;border-radius:14px;background:#6366f1;color:#fff;font-weight:700;margin-top:12px}input{display:none}#st{margin-top:12px;font-size:13px;color:#cbd5e1}</style></head><body><div class='box'><h3>🖼️ 为外置卡片选择图片</h3><p style='font-size:13px;color:#94a3b8'>本机直传 · 自动缩放落盘 · 零卡死</p><label class='btn' for='p'>选择照片</label><input id='p' type='file' accept='image/*' %@><div id='st'></div></div><script>const p=document.getElementById('p'),st=document.getElementById('st');p.addEventListener('change',async()=>{const fs=Array.from(p.files||[]);if(!fs.length)return;st.textContent='正在传输 '+fs.length+' 张…';for(let i=0;i<fs.length;i++){await fetch('/img?last='+(i===fs.length-1?1:0),{method:'POST',body:fs[i]});}st.textContent='✅ 已传入卡片，请切回抖音查看！';});</script></body></html>");
    r14 = DY_SDK_CALL(dispatch_async, r13, &local_0x38, @"<!doctype html><html lang='zh-CN'><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1'><title>卡片选图</title><style>body{margin:0;padding:24px;font-family:-apple-system,sans-serif;background:#0f172a;color:#fff}.box{max-width:420px;margin:0 auto;background:rgba(255,255,255,.1);padding:20px;border-radius:20px;text-align:center}.btn{display:block;padding:14px;border-radius:14px;background:#6366f1;color:#fff;font-weight:700;margin-top:12px}input{display:none}#st{margin-top:12px;font-size:13px;color:#cbd5e1}</style></head><body><div class='box'><h3>🖼️ 为外置卡片选择图片</h3><p style='font-size:13px;color:#94a3b8'>本机直传 · 自动缩放落盘 · 零卡死</p><label class='btn' for='p'>选择照片</label><input id='p' type='file' accept='image/*' %@><div id='st'></div></div><script>const p=document.getElementById('p'),st=document.getElementById('st');p.addEventListener('change',async()=>{const fs=Array.from(p.files||[]);if(!fs.length)return;st.textContent='正在传输 '+fs.length+' 张…';for(let i=0;i<fs.length;i++){await fetch('/img?last='+(i===fs.length-1?1:0),{method:'POST',body:fs[i]});}st.textContent='✅ 已传入卡片，请切回抖音查看！';});</script></body></html>");
    r15 = [NSString stringWithFormat:@"http://127.0.0.1:%u/"];
    r16 = [NSURL URLWithString:r15];
    r17 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x10, r15);
    goto label_0x0f74cc;

label_0x0f76a4: ;
    goto label_0x0f76ac;

label_0x0f76ac: ;
    goto label_0x0f76bc;
    goto label_0x0f76cc;
    r18 = __Unwind_Resume((v29 - 0x90));

label_0x0f74c8: ;
label_0x0f74cc: ;
label_0x0f76bc: ;
label_0x0f76cc: ;
    return;
}

// [0x0f76d0..0x0f791c]
- (void)pickMediaForInstanceId:(id)pickMediaForInstanceId multiple:(BOOL)multiple fromViewController:(id)fromViewController completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x28, local_0x60, local_0x90;
    DYVal v29;
    if (!fromViewController) goto label_0x0f78c0;
    r1 = [self setPickingInstanceId:pickMediaForInstanceId];
    r2 = [self setPickingCompletion:completion];
    *(v29 - 0x70) = /* weak */ self;
    r3 = [NSMutableArray array];
    r4 = [DAIInsDialogAction actionWithTitle:@"本机网页传图（推荐）" style:0 handler:&local_0x90];
    r5 = [(id)r3 addObject:r4];
    r6 = [DAIInsDialogAction actionWithTitle:@"经典系统相册" style:1 handler:&local_0x60];
    r7 = [(id)r3 addObject:r6];
    r8 = [DAIInsDialogAction actionWithTitle:@"现代相册选择器" style:1 handler:&local_0x28];
    r9 = [(id)r3 addObject:r8];
    r10 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:&local_0x0];
    r11 = [(id)r3 addObject:r10];
    r12 = [DAITheme presentInsActionsDialogFromViewController:fromViewController symbolName:@"photo.on.rectangle" title:@"为外置卡片选择图片" message:0 actions:r3];
    goto label_0x0f78d0;

label_0x0f78c0: ;
    r13 = (completion[0x10])(completion, NSArray0__struct);
    return;
    goto label_0x0f78f4;
    goto label_0x0f7914;
    goto label_0x0f78f4;
    goto label_0x0f7904;
    goto label_0x0f7910;
    r14 = __Unwind_Resume((&local_0x60 + 0x28), NSArray0__struct);

label_0x0f78d0: ;
label_0x0f78f4: ;
label_0x0f7904: ;
label_0x0f7910: ;
label_0x0f7914: ;
    return;
}

// [0x0f791c..0x0f7990]
- (void)imagePickerController:(id)imagePickerController didFinishPickingMediaWithInfo:(id)didFinishPickingMediaWithInfo {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [didFinishPickingMediaWithInfo objectForKeyedSubscript:(*UIImagePickerControllerOriginalImage)];
    r2 = [imagePickerController dismissViewControllerAnimated:1 completion:&local_0x0];
    return;
}

// [0x0f7990..0x0f79cc]
- (void)imagePickerControllerDidCancel:(id)imagePickerControllerDidCancel {
    DYVal r1;
    DYVal local_0x8;
    r1 = [imagePickerControllerDidCancel dismissViewControllerAnimated:1 completion:&local_0x8];
    return;
}

// [0x0f79cc..0x0f7b8c]
- (void)picker:(id)picker didFinishPicking:(id)didFinishPicking {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x38, local_0x70, local_0x8, local_0xb8;
    DYVal stack_chk_guard, v30, v8;
    r1 = [picker dismissViewControllerAnimated:1 completion:0];
    r2 = didFinishPicking.count;
    if (!r2) goto label_0x0f7b68;
    r3 = [NSMutableArray array];
    r4 = DY_SDK_CALL(dispatch_group_create, r3, v30, 1, 0);
    r5 = [didFinishPicking countByEnumeratingWithState:&local_0x70 objects:&local_0xb8 count:16];
    if (!r5) goto label_0x0f7b1c;

label_0x0f7a60: ;

label_0x0f7a64: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0f7a74;
    r6 = DY_SDK_CALL(objc_enumerationMutation, didFinishPicking);
    r7 = [(*v8)[0] itemProvider];
    r8 = [UIImage class];
    r9 = [(id)r7 canLoadObjectOfClass:r8];
    if (!r9) goto label_0x0f7afc;
    r10 = DY_SDK_CALL(dispatch_group_enter, r4, r8);
    r11 = [UIImage class];
    r12 = [(id)r7 loadObjectOfClass:r11 completionHandler:&local_0x38];
    if ((0 + 1) < r5) goto label_0x0f7a64;
    r13 = [didFinishPicking countByEnumeratingWithState:&local_0x70 objects:&local_0xb8 count:16];
    if (r13) goto label_0x0f7a60;
    r14 = DY_SDK_CALL(dispatch_group_notify, r4, dispatch_main_q, &local_0x8, &local_0xb8);
    goto label_0x0f7b74;
    r15 = [(0 + 1) finishPickingWithImages:NSArray0__struct];
    if ((*stack_chk_guard) != self) goto label_0x0f7b88;
    return;

label_0x0f7b88: ;

label_0x0f7a74: ;
label_0x0f7afc: ;
label_0x0f7b1c: ;
label_0x0f7b68: ;
label_0x0f7b74: ;
    return;
}

// [0x0f7b8c..0x0f7b90]
- (id)avatarMemCache {
    return self->_avatarMemCache;
}

// [0x0f7b90..0x0f7bac]
- (void)setAvatarMemCache:(id)avatarMemCache {
    self->_avatarMemCache = avatarMemCache;
    return;
}

// [0x0f7bac..0x0f7bb0]
- (id)avatarRegistry {
    return self->_avatarRegistry;
}

// [0x0f7bb0..0x0f7bcc]
- (void)setAvatarRegistry:(id)avatarRegistry {
    self->_avatarRegistry = avatarRegistry;
    return;
}

// [0x0f7bcc..0x0f7bd0]
- (id)mediaQueue {
    return self->_mediaQueue;
}

// [0x0f7bd0..0x0f7bec]
- (void)setMediaQueue:(id)mediaQueue {
    self->_mediaQueue = mediaQueue;
    return;
}

// [0x0f7bec..0x0f7bf0]
- (id)avatarSession {
    return self->_avatarSession;
}

// [0x0f7bf0..0x0f7c0c]
- (void)setAvatarSession:(id)avatarSession {
    self->_avatarSession = avatarSession;
    return;
}

// [0x0f7c0c..0x0f7c10]
- (id)pickingInstanceId {
    return self->_pickingInstanceId;
}

// [0x0f7c10..0x0f7c14]
- (void)setPickingInstanceId:(id)pickingInstanceId {
    self->_pickingInstanceId = pickingInstanceId;
    return;
}

// [0x0f7c14..0x0f7c18]
- (id /* block */)pickingCompletion {
    return self->_pickingCompletion;
}

// [0x0f7c18..0x0f7c1c]
- (void)setPickingCompletion:(id /* block */)pickingCompletion {
    self->_pickingCompletion = pickingCompletion;
    return;
}

// [0x0f7c1c..0x0f7c24]
- (int)photoServerFD {
    return self->_photoServerFD;
}

// [0x0f7c24..0x0f7c2c]
- (void)setPhotoServerFD:(int)photoServerFD {
    self->_photoServerFD = photoServerFD;
    return;
}

// [0x0f7c2c..0x0f7c30]
- (NSUInteger)photoBgTask {
    return self->_photoBgTask;
}

// [0x0f7c30..0x0f7c34]
- (void)setPhotoBgTask:(NSUInteger)photoBgTask {
    self->_photoBgTask = photoBgTask;
    return;
}

// [0x0f7c34..0x0f7c60]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x0f91c4..0x0f9210]
+ (id)shared {
    DYVal r1;
    if (g_data_0x88d1b0 != -1) goto label_0x0f91f8;

label_0x0f91e0: ;
    return g_data_0x88d1a8;

label_0x0f91f8: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88d1b0, __global_block_0x0f9210);
    goto label_0x0f91e0;
    return (id)DYVal();
}

@end
