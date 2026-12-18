// ============================================================================
//  DICustomColorPickerRelay.mm
//  Subsystem : DI / Settings
//  Hierarchy : DICustomColorPickerRelay : NSObject <UIColorPickerViewControllerDelegate>
//  Layout    : Binary Class @ 0x887258 | Instance Size: 24 bytes
//  Members   : 3 ivars, 7 properties, 10 methods, 72 helper/hook funcs
//  Pref Keys : DYInsBugFeedback, DYInsBugFeedbackHistory_v1, DYInsFeatureSuggestion, DYInsGentleTextCustomColors, DYInsInternal_LastMetaJSON, DYInsPlaybackMusicInfoMode
//  Class Refs: AVAssetImageGenerator, AVURLAsset, DAIInsDialogAction, DAITheme, DIBugFeedbackViewController, DIFeedbackAttachment, DKPromptContent, NSArray (+28 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x38beb0..0x38bf38] // Keys: DYInsBugFeedbackHistory_v1 | Refs: NSUserDefaults
DYVal hook_or_fn_0x38beb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg1, @selector(count));
    if (r1 <= 50) goto label_0x38bef0;
    r2 = DYMsg(arg1, @selector(subarrayWithRange:), 0);
    goto label_0x38bef8;
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(setObject:forKey:), arg1, ((arg0 == 0) ? DYVal(@"DYInsBugFeedbackHistory_v1" ) : DYVal(arg0)));
    return arg1;

label_0x38bef0: ;
label_0x38bef8: ;
    return (DYVal)DYVal();
}

// [0x38bf38..0x38bf50] // GlobalBlock struct @ 0x749188
DYVal __global_block_invoke_0x38bf38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88f0b0 = @{@"iPhone14,2": @"iPhone 13 Pro", @"iPhone14,3": @"iPhone 13 Pro Max", @"iPhone14,4": @"iPhone 13 mini", @"iPhone14,5": @"iPhone 13", @"iPhone14,7": @"iPhone 14", @"iPhone14,8": @"iPhone 14 Plus", @"iPhone15,2": @"iPhone 14 Pro", @"iPhone15,3": @"iPhone 14 Pro Max", @"iPhone15,4": @"iPhone 15", @"iPhone15,5": @"iPhone 15 Plus", @"iPhone16,1": @"iPhone 15 Pro", @"iPhone16,2": @"iPhone 15 Pro Max", /* +9 more */};
    return g_data_0x88f0b0;
}

// [0x38bf50..0x38c0ac] // Refs: DKPromptContent, UIApplication, UIImage, UIWindowScene
DYVal hook_or_fn_0x38bf50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0[0x20], @selector(window));
    r2 = DYMsg(r1, @selector(windowScene));
    if (r2) goto label_0x38c020;
    r3 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r4 = DYMsg(r3, @selector(connectedScenes));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x38c010;

label_0x38bfcc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x38bfdc;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x38bfdc: ;
    r7 = DYMsg(v8[0], @selector(activationState));
    if (r7) goto label_0x38bffc;
    r8 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if ((r9 & 1)) goto label_0x38c018;
    if ((0 + 1) < r5) goto label_0x38bfd0;
    r10 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x38bfcc;

label_0x38c010: ;
    goto label_0x38c01c;

label_0x38c020: ;
    r11 = DYMsg(objc_getClass("DKPromptContent"), @selector(new));
    r12 = DYMsg(r11, @selector(setTone:), arg0[0x38]);
    r13 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), ((arg0[0x28] == 0) ? DYVal(@"checkmark.circle.fill" ) : DYVal(arg0[0x28])));
    r14 = DYMsg(r11, @selector(setIcon:), r13);
    r15 = DYMsg(r11, @selector(setTitle:), ((arg0[0x30] == 0) ? DYVal(@"" ) : DYVal(arg0[0x30])));
    r16 = hook_or_fn_0x02e570(r11, 0, @"dyins.bugfeedback");
    if (stack_chk_guard != arg0[0x30]) goto label_0x38c0a8;
    return 0;

label_0x38c0a8: ;

label_0x38bfd0: ;
label_0x38bffc: ;
label_0x38c018: ;
label_0x38c01c: ;
    return (DYVal)DYVal();
}

// [0x38c0ac..0x38c188]
DYVal hook_or_fn_0x38c0ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x58);
}

// [0x38c188..0x38c4b0] // Refs: NSDictionary, NSHTTPURLResponse, NSJSONSerialization, NSNumber
DYVal hook_or_fn_0x38c188(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x18, local_0x38;
    DYVal stack_chk_guard;
    if (!*(arg0 + 0x58)) goto label_0x38c494;
    r1 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x38c1d0;
    r3 = DYMsg(arg0[0x20], @selector(statusCode));
    goto label_0x38c1d4;

label_0x38c1d0: ;

label_0x38c1d4: ;
    if (!arg0[0x28]) goto label_0x38c1fc;
    r4 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg0[0x28], 0, 0);
    goto label_0x38c200;

label_0x38c1fc: ;

label_0x38c200: ;
    if (arg0[0x30]) goto label_0x38c3d8;
    if (0 != 0xc8) goto label_0x38c3d8;
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, 0, r5);
    if (!(r6 & 1)) goto label_0x38c3d8;
    r7 = DYMsg(0, @selector(objectForKeyedSubscript:), @"ok");
    r8 = DYMsg(r7, @selector(boolValue));
    if (!(r8 & 1)) goto label_0x38c3d4;
    r9 = DYMsg(0, @selector(objectForKeyedSubscript:), @"stored_name");
    r10 = DYMsg(objc_getClass("NSString"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, @"stored_name");
    if (!(r11 & 1)) goto label_0x38c3d8;
    r12 = DYMsg(0, @selector(objectForKeyedSubscript:), @"stored_name");
    r13 = DYMsg(0, @selector(objectForKeyedSubscript:), @"orig_name");
    if (r13) goto label_0x38c2d0;
    r14 = DYMsg(arg0[0x38], @selector(origName));

label_0x38c2d0: ;
    r15 = DYMsg(0, @selector(objectForKeyedSubscript:), @"kind");
    if (r15) goto label_0x38c30c;
    r16 = DYMsg(arg0[0x38], @selector(kind));

label_0x38c30c: ;
    r17 = DYMsg(0, @selector(objectForKeyedSubscript:), @"size");
    if (r17) goto label_0x38c35c;
    r18 = DYMsg(arg0[0x38], @selector(fileSize));
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), r18);

label_0x38c35c: ;
    r20 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x38, &local_0x18, 4);
    if (r17) goto label_0x38c380;
    if (r15) goto label_0x38c38c;
    if (r13) goto label_0x38c398;
    r21 = DYMsg(arg0[0x38], @selector(setUploadedMeta:), r20);
    r22 = DYMsg(arg0[0x40], @selector(addObject:), r20);
    r23 = DYMsg(*(arg0 + 0x58), @selector(di_uploadAttachmentAtIndex:deviceID:collected:completion:), (arg0[0x60] + 1), &local_0x18, 4, arg0[0x50]);
    goto label_0x38c48c;

label_0x38c3d8: ;
    r24 = DYMsg(r20[0xc18], @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, 0, r24);
    if (!(r25 & 1)) goto label_0x38c430;
    r26 = DYMsg(0, @selector(objectForKeyedSubscript:), @"error");
    r27 = DYMsg(r17[0xb88], @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r26, r27, @"error");
    if (!(r28 & 1)) goto label_0x38c430;
    r29 = DYMsg(0, @selector(objectForKeyedSubscript:), @"error");
    goto label_0x38c478;

label_0x38c430: ;
    r30 = DYMsg(arg0[0x38], @selector(origName));
    r31 = DYMsg(r17[0xb88], @selector(stringWithFormat:), @"附件「%@」上传失败（%ld）");
    if (!(r25 & 1)) goto label_0x38c47c;

label_0x38c47c: ;
    if (!arg0[0x50]) goto label_0x38c488;
    return (arg0[0x50][0x10])(arg0[0x50], r31);

label_0x38c488: ;

label_0x38c48c: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x38c4ac;
    return *(arg0 + 0x58);

label_0x38c4ac: ;

label_0x38c380: ;
label_0x38c38c: ;
label_0x38c398: ;
label_0x38c3d4: ;
label_0x38c478: ;
label_0x38c494: ;
    return (DYVal)DYVal();
}

// [0x38c4b0..0x38c4e4]
DYVal hook_or_fn_0x38c4b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x50), arg1[0x50], 7, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x58), (arg1 + 0x58), 7, arg3);
}

// [0x38c4e4..0x38c550]
DYVal hook_or_fn_0x38c4e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(di_historyKey));
    r2 = hook_or_fn_0x38beb0(r1, NSArray0__struct, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(di_reloadHistoryUI));
    r4 = DYMsg(arg0[0x20], @selector(view));
    r5 = hook_or_fn_0x38aae8(r4, @"已清空全部本地记录", 2, @"checkmark.circle.fill");
    return r4;
}

// [0x38c550..0x38c7e4] // Refs: DIFeedbackAttachment, NSFileManager, NSString, NSURL
DYVal hook_or_fn_0x38c550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x10;
    if (!arg1) goto label_0x38c7d8;
    if (arg2) goto label_0x38c7d8;
    if (!*(arg0 + 0x28)) goto label_0x38c7d8;
    r1 = DYMsg(arg1, @selector(pathExtension));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x38c5c0;
    r3 = DYMsg(arg1, @selector(pathExtension));
    r4 = DYMsg(r3, @selector(lowercaseString));
    goto label_0x38c5c8;

label_0x38c5c0: ;
    r5 = hook_or_fn_0x38c8bc(r1);
    r6 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r7 = DYMsg(r6, @selector(UUIDString));
    r8 = DYMsg(r7, @selector(substringToIndex:), 8);
    r9 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"vid_%@.%@");
    r10 = DYMsg(r5, @selector(stringByAppendingPathComponent:), r9);
    r11 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r12 = DYMsg(r11, @selector(removeItemAtPath:error:), r10, 0);
    r13 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r14 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), r10);
    r15 = DYMsg(r13, @selector(copyItemAtURL:toURL:error:), arg1, r14, 0);
    if (!r15) goto label_0x38c7d0;
    r16 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r17 = DYMsg(r16, @selector(attributesOfItemAtPath:error:), r10, 0);
    r18 = DYMsg(r17, @selector(fileSize));
    r19 = hook_or_fn_0x38c918(r10, r10, 0);
    r20 = DYMsg(objc_getClass("DIFeedbackAttachment"), @selector(new));
    r21 = DYMsg(r20, @selector(setKind:), @"video");
    r22 = DYMsg(r20, @selector(setFilePath:), r10);
    r23 = DYMsg(arg0[0x20], @selector(length));
    if (!r23) goto label_0x38c750;
    r24 = DYMsg(arg0[0x20], @selector(stringByDeletingPathExtension));
    r25 = DYMsg(r24, @selector(stringByAppendingPathExtension:), @"mp4");
    goto label_0x38c764;

label_0x38c750: ;
    r26 = DYMsg(r10, @selector(lastPathComponent));
    r27 = DYMsg(r20, @selector(setOrigName:), r26);
    if (!r23) goto label_0x38c778;
    r28 = DYMsg(r20, @selector(setFileSize:), r18);
    r29 = DYMsg(r20, @selector(setThumb:), r19);
    r30 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10, r19);
    return arg1;

label_0x38c5c8: ;
label_0x38c764: ;
label_0x38c778: ;
label_0x38c7d0: ;
label_0x38c7d8: ;
    return (DYVal)DYVal();
}

// [0x38c7e4..0x38c83c] // Refs: UIImage
DYVal hook_or_fn_0x38c7e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (arg2) goto label_0x38c830;
    r1 = DYMsg(objc_getClass("UIImage"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x38c830;
    if (!*(arg0 + 0x28)) goto label_0x38c830;
    r3 = DYMsg(*(arg0 + 0x28), @selector(di_importImage:suggestedName:), arg1, arg0[0x20]);

label_0x38c830: ;
    return arg1;
}

// [0x38c83c..0x38c8bc] // Refs: UIImage
DYVal hook_or_fn_0x38c83c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg1) goto label_0x38c8b0;
    if (arg2) goto label_0x38c8b0;
    if (!*(arg0 + 0x28)) goto label_0x38c8b0;
    r1 = DYMsg(arg1, @selector(path));
    r2 = DYMsg(objc_getClass("UIImage"), @selector(imageWithContentsOfFile:), r1);
    if (!r2) goto label_0x38c8ac;
    r3 = DYMsg(*(arg0 + 0x28), @selector(di_importImage:suggestedName:), r2, arg0[0x20]);

label_0x38c8b0: ;
    return arg1;

label_0x38c8ac: ;
    return (DYVal)DYVal();
}

// [0x38c8bc..0x38c918] // Refs: NSFileManager
DYVal hook_or_fn_0x38c8bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYCallSDK(NSTemporaryDirectory, arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(stringByAppendingPathComponent:), @"DYinsFeedbackTmp");
    r3 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r4 = DYMsg(r3, @selector(createDirectoryAtPath:withIntermediateDirectories:attributes:error:), r2, 1, 0, 0);
    return r2;
}

// [0x38c918..0x38c9f4] // Refs: AVAssetImageGenerator, AVURLAsset, NSURL, UIImage
DYVal hook_or_fn_0x38c918(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x38c9d0;
    r2 = DYMsg(objc_getClass("NSURL"), @selector(fileURLWithPath:), arg0);
    r3 = DYMsg(objc_getClass("AVURLAsset"), @selector(assetWithURL:), r2);
    r4 = DYMsg(objc_getClass("AVAssetImageGenerator"), @selector(assetImageGeneratorWithAsset:), r3);
    r5 = DYMsg(r4, @selector(setAppliesPreferredTrackTransform:), 1);
    r6 = DYMsg(r4, @selector(setMaximumSize:), 1);
    r7 = DYCallSDK(CMTimeMake, 0, 1, 1, arg3);
    r8 = DYMsg(r4, @selector(copyCGImageAtTime:actualTime:error:), &local_0x8, 0, 0);
    if (!r8) goto label_0x38c9d8;
    r9 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:), r8);
    r10 = DYCallSDK(CGImageRelease, r8, 1, r8, 0);
    goto label_0x38c9dc;

label_0x38c9d0: ;
    goto label_0x38c9e4;

label_0x38c9d8: ;
    return 0;

label_0x38c9dc: ;
label_0x38c9e4: ;
    return (DYVal)DYVal();
}

// [0x38c9f4..0x38ca18]
DYVal hook_or_fn_0x38c9f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x28), @selector(di_appendAttachment:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x38ca18..0x38caf0] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat
DYVal hook_or_fn_0x38ca18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v2, v3;
    double d2 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x38ca58;
    r1 = DYMsg(arg0, @selector(size));
    if (d2 > d8) goto label_0x38ca60;
    goto label_0x38cae0;

label_0x38ca58: ;
    goto label_0x38cae0;

label_0x38ca60: ;
    r2 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(defaultFormat));
    r3 = DYMsg(r2, @selector(setScale:), v2);
    r4 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r2, v3);
    r5 = DYMsg(r4, @selector(imageWithActions:), &local_0x8);
    return r5;

label_0x38cae0: ;
    return (DYVal)DYVal();
}

// [0x38caf0..0x38caf4]
DYVal hook_or_fn_0x38caf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(di_appendAttachment:), arg2);
}

// [0x38caf4..0x38caf8]
DYVal hook_or_fn_0x38caf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(drawInRect:), arg2);
}

// [0x38caf8..0x38ccb8] // Refs: DIFeedbackAttachment, NSString, NSUUID
DYVal hook_or_fn_0x38caf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x10;
    DYVal v30;
    r1 = hook_or_fn_0x38ca18(arg0[0x20], v30, arg2, arg3);
    r2 = DYCallSDK(UIImageJPEGRepresentation, r1, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x38cca8;
    r4 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r5 = DYMsg(r4, @selector(UUIDString));
    r6 = DYMsg(r5, @selector(substringToIndex:), 8);
    r7 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"img_%@.jpg");
    r8 = hook_or_fn_0x38c8bc(r4, v30, @"img_%@.jpg", arg3);
    r9 = DYMsg(r8, @selector(stringByAppendingPathComponent:), r7);
    r10 = DYMsg(r2, @selector(writeToFile:atomically:), r9, 1);
    if (!r10) goto label_0x38cca0;
    r11 = hook_or_fn_0x38ca18(r1, v30, r9, 1);
    r12 = DYMsg(objc_getClass("DIFeedbackAttachment"), @selector(new));
    r13 = DYMsg(r12, @selector(setKind:), @"image");
    r14 = DYMsg(r12, @selector(setFilePath:), r9);
    r15 = DYMsg(arg0[0x28], @selector(length));
    if (!r15) goto label_0x38cc40;
    r16 = DYMsg(arg0[0x28], @selector(stringByDeletingPathExtension));
    r17 = DYMsg(r16, @selector(stringByAppendingPathExtension:), @"jpg");
    goto label_0x38cc48;
    r18 = DYMsg(r12, @selector(setOrigName:), r7);
    r19 = DYMsg(r2, @selector(length));
    r20 = DYMsg(r12, @selector(setFileSize:), r19);
    r21 = DYMsg(r12, @selector(setThumb:), r11);
    r22 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10, r11, 1);
    return r1;

label_0x38cc40: ;
label_0x38cc48: ;
label_0x38cca0: ;
label_0x38cca8: ;
    return (DYVal)DYVal();
}

// [0x38ccb8..0x38ccbc]
DYVal hook_or_fn_0x38ccb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(di_appendAttachment:), arg2);
}

// [0x38ccbc..0x38ccf8] // GlobalBlock struct @ 0x7491c8 | Refs: UIColor
DYVal __global_block_invoke_0x38ccbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    return r2;
}

// [0x38ccf8..0x38cd34] // GlobalBlock struct @ 0x7491a8 | Refs: UIColor
DYVal __global_block_invoke_0x38ccf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    return r2;
}

// [0x38cd78..0x38cd9c] // GlobalBlock struct @ 0x749148 | Keys: DYInsFeatureSuggestion
DYVal __global_block_invoke_0x38cd78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsFeatureSuggestion", @"功能建议", @"", __global_block_0x38cd9c);
}

// [0x38cd9c..0x38cda8] // GlobalBlock struct @ 0x749168
DYVal __global_block_invoke_0x38cd9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x38cda8(arg2, 1, arg2, arg3);
}

// [0x38cda8..0x38d008] // Keys: DYInsInternal_LastMetaJSON | Refs: NSDictionary, NSJSONSerialization, NSString, NSUserDefaults
DYVal hook_or_fn_0x38cda8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x30, local_0x38;
    if (!arg0) goto label_0x38cff0;
    *&local_0x30 = /* weak */ arg0;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsInternal_LastMetaJSON");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x38cfb0;
    r4 = DYMsg(r2, @selector(dataUsingEncoding:), 4);
    r5 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r4, 0, 0);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, r4, 0);
    if (!(r7 & 1)) goto label_0x38cfac;
    r8 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"update");
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9, @"update", 0);
    if (!(r10 & 1)) goto label_0x38cec0;
    r11 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"update");
    goto label_0x38cec4;

label_0x38cec0: ;
    r12 = DYMsg(0, @selector(objectForKeyedSubscript:), @"latest_version");
    r13 = DYMsg(objc_getClass("NSString"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r12, r13, @"latest_version");
    if (!(r14 & 1)) goto label_0x38cf08;
    r15 = DYMsg(0, @selector(objectForKeyedSubscript:), @"latest_version");
    goto label_0x38cf10;

label_0x38cf08: ;
    r16 = DYMsg(@"", @selector(length));
    if (!r16) goto label_0x38cfa4;
    r17 = hook_or_fn_0x370940(@"");
    if (r17 != 1) goto label_0x38cfa4;
    r18 = DYMsg(0, @selector(objectForKeyedSubscript:), @"url");
    r19 = hook_or_fn_0x37081c(r18, @"", @"url");
    r20 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x38, @"url");
    goto label_0x38cfdc;
    r21 = hook_or_fn_0x36d538(&local_0x38, &local_0x38, @"url");
    return arg0;
    r22 = __Unwind_Resume(arg0, &local_0x38, @"url");

label_0x38cec4: ;
label_0x38cf10: ;
label_0x38cfa4: ;
label_0x38cfac: ;
label_0x38cfb0: ;
label_0x38cfdc: ;
label_0x38cff0: ;
    return (DYVal)DYVal();
}

// [0x38d008..0x38d1b8] // Refs: DAIInsDialogAction, DAITheme, DIBugFeedbackViewController, NSMutableArray
DYVal hook_or_fn_0x38d008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x18;
    if (!*(arg0 + 0x20)) goto label_0x38d1a4;
    if (!arg1) goto label_0x38d12c;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"当前版本：v%@\n最新版本：v%@\n\n旧版本暂不支持提交反馈，请先更新至最新版本确认是否已修复后再反馈。");
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(arg3, @selector(length));
    if (!r3) goto label_0x38d0e0;
    r4 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"前往更新", 0, &local_0x18);
    r5 = DYMsg(r2, @selector(addObject:), r4);

label_0x38d0e0: ;
    r6 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"知道了", 3, 0);
    r7 = DYMsg(r2, @selector(addObject:), r6);
    r8 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), *(arg0 + 0x20), @"arrow.up.circle.fill", @"请先更新至最新版本", r1, r2);
    goto label_0x38d19c;

label_0x38d12c: ;
    r9 = DYMsg(DYMsg(objc_getClass("DIBugFeedbackViewController"), @selector(alloc)), @selector(init));
    r10 = DYMsg(r9, @selector(setSuggestionMode:), r2[0x28]);
    r11 = DYMsg(*(arg0 + 0x20), @selector(navigationController));
    if (!r11) goto label_0x38d178;
    r12 = DYMsg(*(arg0 + 0x20), @selector(navigationController));
    r13 = DYMsg(r12, @selector(pushViewController:animated:), r9, 1);
    goto label_0x38d19c;

label_0x38d178: ;
    r14 = DYMsg(DYMsg(objc_getClass("UINavigationController"), @selector(alloc)), @selector(initWithRootViewController:), r9);
    r15 = DYMsg(r14, @selector(setModalPresentationStyle:), 0);
    r16 = DYMsg(*(arg0 + 0x20), @selector(presentViewController:animated:completion:), r14, 1, 0);
    return arg2;

label_0x38d19c: ;
label_0x38d1a4: ;
    return (DYVal)DYVal();
}

// [0x38d1b8..0x38d210] // Refs: NSURL, UIApplication
DYVal hook_or_fn_0x38d1b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), arg0[0x20]);
    if (!r1) goto label_0x38d204;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(openURL:options:completionHandler:), r1, NSDictionary0__struct, 0);

label_0x38d204: ;
    return r1;
}

// [0x38d210..0x38d234] // GlobalBlock struct @ 0x749108 | Keys: DYInsBugFeedback
DYVal __global_block_invoke_0x38d210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2740(@"DYInsBugFeedback", @"反馈 Bug", @"", __global_block_0x38d234);
}

// [0x38d234..0x38d240] // GlobalBlock struct @ 0x749128
DYVal __global_block_invoke_0x38d234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x38cda8(arg2, 0, arg2, arg3);
}

// [0x38d294..0x38d2d8] // Keys: DYInsPlaybackMusicInfoMode
DYVal hook_or_fn_0x38d294(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x02c5e4(@"DYInsPlaybackMusicInfoMode", arg1, arg2, arg3);
    if (r1 != 2) goto label_0x38d2c4;
    return 1;

label_0x38d2c4: ;
    return (g_data_0x88f0c8)(arg0, arg1, g_data_0x88f0c8);
}

// [0x38d714..0x38d764]
DYVal hook_or_fn_0x38d714(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88f128)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beaf == 1) goto label_0x38d748;

label_0x38d73c: ;
    return arg2;
    if ((g_data_0x88beb0 & 1)) goto label_0x38d73c;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x38d73c;
    r2 = hook_or_fn_0x390e00(arg0);
    goto label_0x38d73c;

label_0x38d748: ;
    return (DYVal)DYVal();
}

// [0x38d764..0x38d7b4]
DYVal hook_or_fn_0x38d764(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88f130)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beaf == 1) goto label_0x38d798;

label_0x38d78c: ;
    return arg2;
    if ((g_data_0x88beb0 & 1)) goto label_0x38d78c;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x38d78c;
    r2 = hook_or_fn_0x390e00(arg0);
    goto label_0x38d78c;

label_0x38d798: ;
    return (DYVal)DYVal();
}

// [0x38d7b4..0x38d848]
DYVal hook_or_fn_0x38d7b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (g_data_0x88beaf == 1) goto label_0x38d7ec;

label_0x38d7d4: ;
    return (g_data_0x88f138)(arg0, arg1, arg2);

label_0x38d7e0: ;
    return arg2;

label_0x38d7ec: ;
    if ((g_data_0x88beb0 & 1)) goto label_0x38d7d4;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x38d7d4;
    r2 = hook_or_fn_0x391f24(arg0);
    if (!r2) goto label_0x38d7d4;
    g_data_0x88beb0 = 1;
    return (g_data_0x88f138)(arg0, arg1, r2);
    g_data_0x88beb0 = 0;
    goto label_0x38d7e0;
    return (DYVal)DYVal();
}

// [0x38d848..0x38d8c0]
DYVal hook_or_fn_0x38d848(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88f140)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beaf == 1) goto label_0x38d878;

label_0x38d870: ;
    return v0;
    if ((g_data_0x88beb0 & 1)) goto label_0x38d870;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x38d870;
    r3 = DYMsg(arg0, @selector(window));
    r4 = hook_or_fn_0x392eb4(r3);
    if ((r4 & 1)) goto label_0x38d870;
    return hook_or_fn_0x390e00(arg0);

label_0x38d878: ;
    return (DYVal)DYVal();
}

// [0x38d8c0..0x38d938]
DYVal hook_or_fn_0x38d8c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88f148)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beaf == 1) goto label_0x38d8f0;

label_0x38d8e8: ;
    return v0;
    if ((g_data_0x88beb0 & 1)) goto label_0x38d8e8;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x38d8e8;
    r3 = DYMsg(arg0, @selector(window));
    r4 = hook_or_fn_0x392eb4(r3);
    if ((r4 & 1)) goto label_0x38d8e8;
    return hook_or_fn_0x390e00(arg0);

label_0x38d8f0: ;
    return (DYVal)DYVal();
}

// [0x38d938..0x38d9b4]
DYVal hook_or_fn_0x38d938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88f158)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beaf == 1) goto label_0x38d968;

label_0x38d960: ;
    return v0;

label_0x38d968: ;
    if (!arg2) goto label_0x38d960;
    if ((g_data_0x88beb0 & 1)) goto label_0x38d960;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x38d960;
    r3 = DYMsg(arg0, @selector(window));
    r4 = hook_or_fn_0x392eb4(r3);
    if ((r4 & 1)) goto label_0x38d960;
    return hook_or_fn_0x392f1c(arg0);
}

// [0x38d9b4..0x38da2c]
DYVal hook_or_fn_0x38d9b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88f160)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beaf == 1) goto label_0x38d9e4;

label_0x38d9dc: ;
    return v0;
    if ((g_data_0x88beb0 & 1)) goto label_0x38d9dc;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x38d9dc;
    r3 = DYMsg(arg0, @selector(window));
    r4 = hook_or_fn_0x392eb4(r3);
    if ((r4 & 1)) goto label_0x38d9dc;
    return hook_or_fn_0x392f1c(arg0);

label_0x38d9e4: ;
    return (DYVal)DYVal();
}

// [0x38da2c..0x38daa4]
DYVal hook_or_fn_0x38da2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88f168)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beaf == 1) goto label_0x38da5c;

label_0x38da54: ;
    return v0;
    if ((g_data_0x88beb0 & 1)) goto label_0x38da54;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x38da54;
    r3 = DYMsg(arg0, @selector(window));
    r4 = hook_or_fn_0x392eb4(r3);
    if ((r4 & 1)) goto label_0x38da54;
    return hook_or_fn_0x392f1c(arg0);

label_0x38da5c: ;
    return (DYVal)DYVal();
}

// [0x38daa4..0x38db1c]
DYVal hook_or_fn_0x38daa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88f170)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beaf == 1) goto label_0x38dad4;

label_0x38dacc: ;
    return v0;
    if ((g_data_0x88beb0 & 1)) goto label_0x38dacc;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x38dacc;
    r3 = DYMsg(arg0, @selector(window));
    r4 = hook_or_fn_0x392eb4(r3);
    if ((r4 & 1)) goto label_0x38dacc;
    return hook_or_fn_0x392f1c(arg0);

label_0x38dad4: ;
    return (DYVal)DYVal();
}

// [0x38db1c..0x38dd4c] // Refs: NSNumber
DYVal hook_or_fn_0x38db1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    if (g_data_0x88beaf == 1) goto label_0x38db54;

label_0x38db3c: ;
    return (g_data_0x88f180)(arg0, arg1, arg2);

label_0x38db48: ;
    return arg2;

label_0x38db54: ;
    if (!arg2) goto label_0x38db3c;
    if ((g_data_0x88beb0 & 1)) goto label_0x38db3c;
    r1 = hook_or_fn_0x391b60(arg0);
    r2 = hook_or_fn_0x391e7c(r1, arg0);
    if (!r2) goto label_0x38dcfc;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg2, @selector(text));
    if (!(r3 & 1)) goto label_0x38dc08;
    r4 = DYMsg(arg2, @selector(text));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x38dc08;
    r6 = DYMsg(arg2, @selector(text));
    r7 = DYMsg(r6, @selector(copy));
    r8 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beba, r7, 3);
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r1);
    r10 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb2, r9, 1);
    r11 = hook_or_fn_0x38e824(arg0, 0x88beb2, r9, 1);
    r12 = DYCallSDK(objc_opt_respondsToSelector, arg2, @selector(text), r9, 1);
    if (!(r12 & 1)) goto label_0x38dd44;
    r13 = DYMsg(arg2, @selector(text));
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x38dd40;
    r15 = DYCallSDK(objc_opt_respondsToSelector, arg2, @selector(container), r9, 1);
    if (!(r15 & 1)) goto label_0x38dd40;
    r16 = DYMsg(arg2, @selector(container));
    if (!r16) goto label_0x38dd44;
    r17 = DYMsg(arg2, @selector(text));
    r18 = hook_or_fn_0x39032c(r17, r2, (r1 == 2), 1);
    r19 = DYMsg(arg2, @selector(class));
    if (!r18) goto label_0x38dd40;
    r20 = DYCallSDK(objc_opt_respondsToSelector, r19, @selector(layoutWithContainer:text:), (r1 == 2), 1);
    if (!(r20 & 1)) goto label_0x38dd40;
    r21 = DYMsg(arg2, @selector(container));
    r22 = DYMsg(r19, @selector(layoutWithContainer:text:), r21, r18);
    if (!r22) goto label_0x38dd40;
    g_data_0x88beb0 = 1;
    r23 = (g_data_0x88f180)(arg0, arg1, r22, r18);
    g_data_0x88beb0 = 0;
    goto label_0x38dd38;
    if (!0x88f0f8) goto label_0x38dd44;
    r24 = hook_or_fn_0x38f524(arg0, arg1, r22, r18);
    if (!r24) goto label_0x38dd44;
    r25 = hook_or_fn_0x38f6cc(arg0, arg1, r22, r18);
    if (r25) goto label_0x38dd44;
    return (g_data_0x88f180)(arg0, arg1, arg2, r18);
    r26 = hook_or_fn_0x38f604(arg0, arg1, arg2, r18);
    goto label_0x38db48;
    goto label_0x38db3c;

label_0x38dc08: ;
label_0x38dcfc: ;
label_0x38dd38: ;
label_0x38dd40: ;
label_0x38dd44: ;
    return (DYVal)DYVal();
}

// [0x38dd4c..0x38dd9c]
DYVal hook_or_fn_0x38dd4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x88f188)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beaf == 1) goto label_0x38dd80;

label_0x38dd74: ;
    return arg2;
    if ((g_data_0x88beb0 & 1)) goto label_0x38dd74;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x38dd74;
    r2 = hook_or_fn_0x39121c(arg0);
    goto label_0x38dd74;

label_0x38dd80: ;
    return (DYVal)DYVal();
}

// [0x38dd9c..0x38de38]
DYVal hook_or_fn_0x38dd9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (g_data_0x88beaf == 1) goto label_0x38ddd4;

label_0x38ddbc: ;
    return (g_data_0x88f190)(arg0, arg1, arg2);

label_0x38ddc8: ;
    return arg2;

label_0x38ddd4: ;
    if ((g_data_0x88beb0 & 1)) goto label_0x38ddbc;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x38ddbc;
    r2 = hook_or_fn_0x391b60(arg0);
    r3 = hook_or_fn_0x391e7c(r2, arg0);
    if (!r3) goto label_0x38ddbc;
    g_data_0x88beb0 = 1;
    return (g_data_0x88f190)(arg0, arg1, r3);
    g_data_0x88beb0 = 0;
    goto label_0x38ddc8;
    return (DYVal)DYVal();
}

// [0x38de38..0x38de94]
DYVal hook_or_fn_0x38de38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88f198)(arg0, arg1, arg2, arg3);
    if (g_data_0x88beaf == 1) goto label_0x38de64;

label_0x38de5c: ;
    return v0;
    if ((g_data_0x88beb0 & 1)) goto label_0x38de5c;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x38de5c;
    return hook_or_fn_0x39121c(arg0);

label_0x38de64: ;
    return (DYVal)DYVal();
}

// [0x38de94..0x38e124] // Refs: NSAttributedString, NSNumber
DYVal hook_or_fn_0x38de94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v30, v8, v9;
    if ((g_data_0x88beb0 & 1)) goto label_0x38df20;
    if (!arg2) goto label_0x38dedc;
    r1 = hook_or_fn_0x39020c(arg2, @"text", arg2, v30);
    goto label_0x38dee0;

label_0x38dedc: ;
    r2 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, 0, r2);
    if (!(r3 & 1)) goto label_0x38df10;
    r4 = DYMsg(0, @selector(length));
    if (!r4) goto label_0x38df10;
    r5 = DYMsg(0, @selector(copy));
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beba, r5, 3);
    goto label_0x38df1c;
    r7 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beba, 0, 3);

label_0x38df20: ;
    if (v8) goto label_0x38df58;
    if ((g_data_0x88beae & 1)) goto label_0x38df58;

label_0x38df40: ;
    return (g_data_0x88f1a8)(arg0, arg1, arg2);

label_0x38df4c: ;
    return arg2;

label_0x38df58: ;
    if (!arg2) goto label_0x38df40;
    if ((g_data_0x88beb0 & 1)) goto label_0x38df40;
    r8 = hook_or_fn_0x38f6cc(arg0);
    if (!((r8 == 1) ? g_data_0x88beb0 : ((r8 == 2) ? DYVal(v9 ) : DYVal(0)))) goto label_0x38e0b0;
    r9 = hook_or_fn_0x39020c(arg2, @"text");
    r10 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10);
    if (!(r11 & 1)) goto label_0x38dfe4;
    r12 = DYMsg(r9, @selector(length));
    if (!r12) goto label_0x38dfe4;
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r8);
    r14 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb2, r13, 1);
    r15 = hook_or_fn_0x38e824(arg0, 0x88beb2, r13, 1);

label_0x38dfe4: ;
    r16 = hook_or_fn_0x39020c(arg2, @"container");
    r17 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r9, r17);
    if (!(r18 & 1)) goto label_0x38e114;
    r19 = DYMsg(r9, @selector(length));
    if (!r19) goto label_0x38e114;
    r20 = hook_or_fn_0x39032c(r9, ((r8 == 1) ? g_data_0x88beb0 : ((r8 == 2) ? DYVal(v9 ) : DYVal(0))), 0);
    r21 = DYMsg(arg2, @selector(class));
    r22 = DYCallSDK(NSSelectorFromString, @"layoutWithContainer:text:", ((r8 == 1) ? g_data_0x88beb0 : ((r8 == 2) ? DYVal(v9 ) : DYVal(0))), 0);
    if (!r20) goto label_0x38e110;
    if (!r16) goto label_0x38e110;
    r23 = DYCallSDK(objc_opt_respondsToSelector, r21, r22, 0);
    if (!(r23 & 1)) goto label_0x38e110;
    r24 = DYMsg(r21, r22, r16);
    if (!r24) goto label_0x38e110;
    g_data_0x88beb0 = 1;
    return (g_data_0x88f1a8)(arg0, arg1, r24, r20);
    g_data_0x88beb0 = 0;
    goto label_0x38df4c;

label_0x38e0b0: ;
    if (!(r9[0xeae] & 1)) goto label_0x38e0f8;
    r25 = hook_or_fn_0x38f524(arg0);
    if (!r25) goto label_0x38e0f8;
    r26 = DYMsg(arg0, @selector(textColor));
    r27 = hook_or_fn_0x3900d8(arg0, r26);
    if (r27) goto label_0x38df8c;

label_0x38e0f8: ;
    return (g_data_0x88f1a8)(arg0, arg1, arg2);
    r28 = hook_or_fn_0x38e824(arg0, arg1, arg2);
    r29 = hook_or_fn_0x38f604(arg0, arg1, arg2);
    goto label_0x38df4c;
    goto label_0x38df40;

label_0x38dee0: ;
label_0x38df10: ;
label_0x38df1c: ;
label_0x38df8c: ;
label_0x38e110: ;
label_0x38e114: ;
    return (DYVal)DYVal();
}

// [0x38e124..0x38e2f8] // Refs: NSNumber
DYVal hook_or_fn_0x38e124(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v8, v9;
    if ((g_data_0x88beb0 & 1)) goto label_0x38e184;
    r1 = DYMsg(arg2, @selector(length));
    if (!r1) goto label_0x38e16c;
    r2 = DYMsg(arg2, @selector(copy));
    r3 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, r2, 3);
    goto label_0x38e178;
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, 0, 3);
    r5 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beba, 0, 3);

label_0x38e184: ;
    if (v8) goto label_0x38e1bc;
    if ((g_data_0x88beae & 1)) goto label_0x38e1bc;

label_0x38e1a4: ;
    return (g_data_0x88f1b0)(arg0, arg1, arg2);

label_0x38e1b0: ;
    return arg2;

label_0x38e1bc: ;
    if ((g_data_0x88beb0 & 1)) goto label_0x38e1a4;
    r6 = DYMsg(arg2, @selector(length));
    if (!r6) goto label_0x38e1a4;
    r7 = hook_or_fn_0x38f6cc(arg0);
    if (!((r7 == 1) ? g_data_0x88beb0 : ((r7 == 2) ? DYVal(v9 ) : DYVal(0)))) goto label_0x38e288;

label_0x38e1f4: ;
    r8 = hook_or_fn_0x38e844(arg0);
    r9 = DYMsg(arg2, @selector(copy));
    r10 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, r9, 3);
    r11 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r7);
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb2, r11, 1);
    r13 = hook_or_fn_0x38e824(arg0, 0x88beb2, r11, 1);
    r14 = hook_or_fn_0x39032c(arg2, ((r7 == 1) ? g_data_0x88beb0 : ((r7 == 2) ? DYVal(v9 ) : DYVal(0))), 0, 1);
    if (!r14) goto label_0x38e2f0;
    g_data_0x88beb0 = 1;
    r15 = (g_data_0x88f1b0)(arg0, arg1, r14, 1);
    g_data_0x88beb0 = 0;
    goto label_0x38e1b0;

label_0x38e288: ;
    if (!(g_data_0x88cd5f & 1)) goto label_0x38e2d0;
    r16 = hook_or_fn_0x38f524(arg0);
    if (!r16) goto label_0x38e2d0;
    r17 = DYMsg(arg0, @selector(textColor));
    r18 = hook_or_fn_0x3900d8(arg0, r17);
    if (r18) goto label_0x38e1f4;

label_0x38e2d0: ;
    return (g_data_0x88f1b0)(arg0, arg1, arg2);
    r19 = hook_or_fn_0x38e824(arg0, arg1, arg2);
    r20 = hook_or_fn_0x38e844(arg0, arg1, arg2);
    r21 = hook_or_fn_0x38f604(arg0, arg1, arg2);
    goto label_0x38e1b0;
    goto label_0x38e1a4;

label_0x38e16c: ;
label_0x38e178: ;
label_0x38e2f0: ;
    return (DYVal)DYVal();
}

// [0x38e2f8..0x38e458] // Refs: NSNumber
DYVal hook_or_fn_0x38e2f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v8, v9;
    if (v8) goto label_0x38e348;
    if ((g_data_0x88beae & 1)) goto label_0x38e348;

label_0x38e330: ;
    return (g_data_0x88f1b8)(arg0, arg1, arg2);

label_0x38e33c: ;
    return arg2;
    if ((g_data_0x88beb0 & 1)) goto label_0x38e330;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x38e330;
    r2 = hook_or_fn_0x38f6cc(arg0);
    if (!((r2 == 1) ? g_data_0x88beb0 : ((r2 == 2) ? DYVal(v9 ) : DYVal(0)))) goto label_0x38e40c;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb2);
    if (!arg2) goto label_0x38e3b8;
    if (r3) goto label_0x38e3b8;
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb3, arg2, 1);
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r2);
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb2, r5, 1);
    g_data_0x88beb0 = 1;
    return (g_data_0x88f1b8)(arg0, arg1, ((r2 == 1) ? g_data_0x88beb0 : ((r2 == 2) ? DYVal(v9 ) : DYVal(0))), 1);
    g_data_0x88beb0 = 0;
    goto label_0x38e33c;

label_0x38e40c: ;
    if (!(g_data_0x88cd5e & 1)) goto label_0x38e330;
    r7 = hook_or_fn_0x38f524(arg0);
    if (!r7) goto label_0x38e330;
    r8 = DYMsg(arg0, @selector(textColor));
    r9 = hook_or_fn_0x3900d8(arg0, r8);
    if (!r9) goto label_0x38e330;
    goto label_0x38e390;

label_0x38e348: ;
label_0x38e390: ;
label_0x38e3b8: ;
    return (DYVal)DYVal();
}

// [0x38e458..0x38e4b4]
DYVal hook_or_fn_0x38e458(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88f1c0)(arg0, arg1, arg2, arg3);
    if (g_data_0x88f1c0) goto label_0x38e488;
    if ((g_data_0x88beae & 1)) goto label_0x38e488;

label_0x38e480: ;
    return v0;
    if ((g_data_0x88beb0 & 1)) goto label_0x38e480;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x38e480;
    return hook_or_fn_0x38e864(arg0);

label_0x38e488: ;
    return (DYVal)DYVal();
}

// [0x38e4b4..0x38e510]
DYVal hook_or_fn_0x38e4b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88f1c8)(arg0, arg1, arg2, arg3);
    if (g_data_0x88f1c8) goto label_0x38e4e4;
    if ((g_data_0x88beae & 1)) goto label_0x38e4e4;

label_0x38e4dc: ;
    return v0;
    if ((g_data_0x88beb0 & 1)) goto label_0x38e4dc;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x38e4dc;
    return hook_or_fn_0x38e864(arg0);

label_0x38e4e4: ;
    return (DYVal)DYVal();
}

// [0x38e510..0x38e56c]
DYVal hook_or_fn_0x38e510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88f1d0)(arg0, arg1, arg2, arg3);
    if (g_data_0x88f1d0) goto label_0x38e540;
    if ((g_data_0x88beae & 1)) goto label_0x38e540;

label_0x38e538: ;
    return v0;
    if ((g_data_0x88beb0 & 1)) goto label_0x38e538;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x38e538;
    return hook_or_fn_0x38e864(arg0);

label_0x38e540: ;
    return (DYVal)DYVal();
}

// [0x38e56c..0x38e6b0] // Refs: NSAttributedString
DYVal hook_or_fn_0x38e56c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    return (g_data_0x88f1d8)(arg0, arg1, arg2, arg3);
    if ((g_data_0x88beb0 & 1)) goto label_0x38e6a4;
    r1 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg3, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x38e5c4;
    r3 = DYMsg(arg3, @selector(length));
    if (r3) goto label_0x38e5f0;

label_0x38e5c4: ;
    r4 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(attributedText));
    if (!(r4 & 1)) goto label_0x38e5ec;
    r5 = DYMsg(arg0, @selector(attributedText));
    goto label_0x38e5f4;

label_0x38e5ec: ;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb1);
    r7 = DYMsg(0, @selector(length));
    if (!r7) goto label_0x38e648;
    if (!r6) goto label_0x38e684;
    r8 = DYMsg(0, @selector(string));
    r9 = DYMsg(r6, @selector(string));
    r10 = DYMsg(r8, @selector(isEqualToString:), r9);
    if ((r10 & 1)) goto label_0x38e684;
    r11 = DYMsg(0, @selector(length));
    if (!r11) goto label_0x38e660;
    r12 = DYMsg(0, @selector(copy));
    goto label_0x38e664;

label_0x38e660: ;
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, 0, 3);
    if (!r11) goto label_0x38e678;
    r14 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beba, 0, 3);
    if (0x88f0f8) goto label_0x38e694;
    if (!(g_data_0x88beae & 1)) goto label_0x38e69c;

label_0x38e694: ;
    r15 = hook_or_fn_0x38e864(arg0);

label_0x38e6a4: ;
    return arg3;

label_0x38e5f0: ;
label_0x38e5f4: ;
label_0x38e648: ;
label_0x38e664: ;
label_0x38e678: ;
label_0x38e684: ;
label_0x38e69c: ;
    return (DYVal)DYVal();
}

// [0x38e6b0..0x38e70c]
DYVal hook_or_fn_0x38e6b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88f1e0)(arg0, arg1, arg2, arg3);
    if (g_data_0x88f1e0) goto label_0x38e6e0;
    if ((g_data_0x88beae & 1)) goto label_0x38e6e0;

label_0x38e6d8: ;
    return v0;
    if ((g_data_0x88beb0 & 1)) goto label_0x38e6d8;
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x38e6d8;
    return hook_or_fn_0x38e864(arg0);

label_0x38e6e0: ;
    return (DYVal)DYVal();
}

// [0x38e70c..0x38e824]
DYVal hook_or_fn_0x38e70c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = (g_data_0x88f1e8)(arg0, arg1, arg2, arg3);
    if (!(g_data_0x88beb0 & 1)) goto label_0x38e740;
    return r1;

label_0x38e740: ;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(attributedText));
    if (!(r2 & 1)) goto label_0x38e768;
    r3 = DYMsg(arg0, @selector(attributedText));
    goto label_0x38e76c;

label_0x38e768: ;
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb1);
    r5 = DYMsg(0, @selector(length));
    if (!r5) goto label_0x38e7bc;
    if (!r4) goto label_0x38e7f4;
    r6 = DYMsg(0, @selector(string));
    r7 = DYMsg(r4, @selector(string));
    r8 = DYMsg(r6, @selector(isEqualToString:), r7);
    if ((r8 & 1)) goto label_0x38e7f4;
    r9 = DYMsg(0, @selector(length));
    if (!r9) goto label_0x38e7d4;
    r10 = DYMsg(0, @selector(copy));
    goto label_0x38e7d8;

label_0x38e7d4: ;
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, 0, 3);
    if (!r9) goto label_0x38e7ec;
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beba, 0, 3);
    if (0x88f0f8) goto label_0x38e804;
    if (!(g_data_0x88beae & 1)) goto label_0x38e814;
    r13 = hook_or_fn_0x38e824(arg0, 0x88beba, 0, 3);
    r14 = hook_or_fn_0x38e844(arg0, 0x88beba, 0, 3);
    r15 = hook_or_fn_0x38e864(arg0, 0x88beba, 0, 3);
    return 0;

label_0x38e76c: ;
label_0x38e7bc: ;
label_0x38e7d8: ;
label_0x38e7ec: ;
label_0x38e7f4: ;
label_0x38e804: ;
label_0x38e814: ;
    return (DYVal)DYVal();
}

// [0x38e824..0x38e844]
DYVal hook_or_fn_0x38e824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0) goto label_0x38e840;
    return DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb4, 0, 1);

label_0x38e840: ;
    return v0;
}

// [0x38e844..0x38e864]
DYVal hook_or_fn_0x38e844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0) goto label_0x38e860;
    return DYCallSDK(objc_setAssociatedObject, arg0, 0x88bc12, 0, 1);

label_0x38e860: ;
    return v0;
}

// [0x38e864..0x38f524] // Refs: NSAttributedString, NSMutableAttributedString, NSNumber, UIColor
DYVal hook_or_fn_0x38e864(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149;
    DYVal local_0x60, local_0x68, local_0x70, local_0x78, local_0x80;
    DYVal v29, v30, v8, w1;
    double d1 = 0.0;
    if (!arg0) goto label_0x38f394;
    if ((g_data_0x88beb0 & 1)) goto label_0x38f394;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x38e8e8;
    if (!g_data_0x88beb0) goto label_0x38e904;
    r2 = hook_or_fn_0x38f6cc(arg0, v30, arg2, arg3);
    if (r2 == 2) goto label_0x38eb50;
    if (r2 != 1) goto label_0x38e908;
    goto label_0x38eb58;

label_0x38e8e8: ;
    r3 = hook_or_fn_0x38f524(arg0);
    if (r3) goto label_0x38eb48;
    goto label_0x38f394;

label_0x38e904: ;

label_0x38e908: ;
    if (!(g_data_0x88beae & 1)) goto label_0x38e964;
    r4 = hook_or_fn_0x38f524(arg0);
    if (!r4) goto label_0x38e964;
    r5 = DYMsg(arg0, @selector(textColor));
    r6 = hook_or_fn_0x3900d8(arg0, r5);
    if (!r6) goto label_0x38e968;
    goto label_0x38eb64;

label_0x38e964: ;
    if (!((0 == 0) ? DYVal(5 ) : DYVal(0))) goto label_0x38eb1c;
    r7 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb2);
    if (!r7) goto label_0x38efa8;
    r8 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb3);
    r9 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb1);
    r10 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beba);
    r11 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb2, 0, 1);
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb3, 0, 1);
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, 0, 1);
    r14 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beba, 0, 1);
    g_data_0x88beb0 = 1;
    if (!r10) goto label_0x38eee0;
    r15 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(textLayout), 0, 1);
    if (!(r15 & 1)) goto label_0x38eee0;
    r16 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setTextLayout:), 0, 1);
    if (!(r16 & 1)) goto label_0x38eee0;
    r17 = DYMsg(arg0, @selector(textLayout));
    r18 = hook_or_fn_0x39020c(r17, @"text", 0, 1);
    r19 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, 0, 1);
    r21 = hook_or_fn_0x39020c(r17, @"container", 0, 1);
    r22 = DYCallSDK(NSSelectorFromString, @"layoutWithContainer:text:", @"container", 0, 1);
    if (!r17) goto label_0x38eed0;
    if (!r21) goto label_0x38eed0;
    r23 = DYMsg(((0 != 0) ? DYVal(r18 ) : DYVal(0)), @selector(length));
    if (!r23) goto label_0x38eed0;
    r24 = DYMsg(r10, @selector(string));
    r25 = DYMsg(((0 != 0) ? DYVal(r18 ) : DYVal(0)), @selector(string));
    r26 = DYMsg(r24, @selector(isEqualToString:), r25);
    if (!r26) goto label_0x38eec0;
    r27 = DYMsg(r17, @selector(class));
    r28 = DYCallSDK(objc_opt_respondsToSelector, r27, r22, r25, 1);
    if (!(r28 & 1)) goto label_0x38eed0;
    r29 = DYMsg(r17, @selector(class));
    r30 = DYMsg(r29, r22, r21);
    if (!r30) goto label_0x38eecc;
    r31 = DYMsg(arg0, @selector(setTextLayout:), r30);
    goto label_0x38eecc;

label_0x38eb1c: ;
    if (v8) goto label_0x38eb30;
    if (!(r18[0xeae] & 1)) goto label_0x38e968;

label_0x38eb30: ;
    r32 = hook_or_fn_0x38f524(arg0);
    if (!r32) goto label_0x38e968;
    r33 = hook_or_fn_0x38f604(arg0);
    goto label_0x38f394;

label_0x38eb50: ;

label_0x38eb58: ;
    if (!(*DYVal(v8))) goto label_0x38e908;
    r34 = hook_or_fn_0x38e824(arg0);
    r35 = DYCallSDK(objc_opt_respondsToSelector, arg0, r17[0x2e0]);
    if (!(r35 & 1)) goto label_0x38eb94;
    r36 = DYMsg(arg0, @selector(textLayout));
    goto label_0x38eb98;

label_0x38eb94: ;
    r37 = hook_or_fn_0x39020c(0, @"text");
    r38 = DYMsg(((0 != 0) ? DYVal(r18 ) : DYVal(0))[0xc10], @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, r37, r38);
    if (!(r39 & 1)) goto label_0x38ebd0;
    goto label_0x38ebd4;

label_0x38ebd0: ;

label_0x38ebd4: ;
    r40 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beba);
    r41 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(attributedText));
    if (!(r41 & 1)) goto label_0x38ec1c;
    r42 = DYMsg(arg0, @selector(attributedText));
    goto label_0x38ec20;

label_0x38ec1c: ;
    r43 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb1);
    r44 = DYMsg(0, @selector(length));
    if (!r44) goto label_0x38ec7c;
    if (!r40) goto label_0x38ec84;
    r45 = DYMsg(0, @selector(string));
    r46 = DYMsg(r40, @selector(string));
    r47 = DYMsg(r45, @selector(isEqualToString:), r46);
    goto label_0x38ec88;

label_0x38ec7c: ;
    goto label_0x38ec88;

label_0x38ec84: ;
    r48 = DYMsg(0, @selector(length));
    if (!r48) goto label_0x38ecd0;
    if (!r43) goto label_0x38ecd8;
    r49 = DYMsg(0, @selector(string));
    r50 = DYMsg(r43, @selector(string));
    r51 = DYMsg(r49, @selector(isEqualToString:), r50);
    goto label_0x38ecdc;

label_0x38ecd0: ;
    goto label_0x38ecdc;

label_0x38ecd8: ;

label_0x38ecdc: ;
    r52 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb2);
    if (!r52) goto label_0x38ecfc;
    if (!(1 & 1)) goto label_0x38ed9c;

label_0x38ecfc: ;
    r53 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(textColor));
    if (!(r53 & 1)) goto label_0x38ed44;
    r54 = DYMsg(arg0, @selector(textColor));
    if (!r54) goto label_0x38ed44;
    r55 = DYMsg(arg0, @selector(textColor));
    r56 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb3, r55, 1);
    r57 = DYMsg(0, @selector(length));
    if (!r57) goto label_0x38ed64;
    r58 = DYMsg(0, @selector(copy));
    r59 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, r58, 3);
    goto label_0x38ed70;

label_0x38ed64: ;
    if (!(1 & 1)) goto label_0x38ed70;
    r60 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, 0, 3);
    r61 = DYMsg(0, @selector(length));
    if (!r61) goto label_0x38ed90;
    r62 = DYMsg(0, @selector(copy));
    r63 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beba, r62, 3);
    goto label_0x38ed9c;

label_0x38ed90: ;
    if (!(1 & 1)) goto label_0x38ed9c;
    r64 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beba, 0, 3);
    r65 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r9);
    r66 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb2, r65, 1);
    if (!r40) goto label_0x38ee14;
    if (!((0 == 0) ? DYVal(0 ) : DYVal(0))) goto label_0x38ee14;
    r67 = DYMsg(((0 == 0) ? DYVal(0 ) : DYVal(0)), @selector(string));
    r68 = DYMsg(r40, @selector(string));
    r69 = DYMsg(r67, @selector(isEqualToString:), r68);

label_0x38ee14: ;
    if (!r52) goto label_0x38f004;
    if (!(r52 & 1)) goto label_0x38f004;
    if (!r69) goto label_0x38f004;
    r70 = DYMsg(r52, @selector(integerValue));
    if (r70 != r9) goto label_0x38f004;
    if (!((0 == 0) ? DYVal(0 ) : DYVal(0))) goto label_0x38effc;
    r71 = DYMsg(((0 == 0) ? DYVal(0 ) : DYVal(0)), @selector(length));
    if (!r71) goto label_0x38effc;
    r72 = DYMsg(((0 == 0) ? DYVal(0 ) : DYVal(0)), @selector(attribute:atIndex:effectiveRange:), DYVal(NSForegroundColorAttributeName), 0, 0);
    if (r72) goto label_0x38efbc;
    r73 = DYMsg(((0 == 0) ? DYVal(0 ) : DYVal(0)), @selector(attribute:atIndex:effectiveRange:), DYVal(kCTForegroundColorAttributeName), 0, 0);
    if (!r73) goto label_0x38efb0;
    r74 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), r73);
    goto label_0x38efb4;

label_0x38eecc: ;

label_0x38eee0: ;
    r75 = DYCallSDK(objc_opt_respondsToSelector, arg0, kCTForegroundColorAttributeName[0x130]);
    if (!(r75 & 1)) goto label_0x38ef08;
    r76 = DYMsg(arg0, @selector(attributedText));
    if (r74) goto label_0x38ef10;
    goto label_0x38ef60;

label_0x38ef08: ;
    if (!r74) goto label_0x38ef60;

label_0x38ef10: ;
    r77 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setAttributedText:));
    if (!(r77 & 1)) goto label_0x38ef60;
    r78 = DYMsg(0, @selector(length));
    if (!r78) goto label_0x38ef60;
    r79 = DYMsg(r74, @selector(string));
    r80 = DYMsg(0, @selector(string));
    r81 = DYMsg(r79, @selector(isEqualToString:), r80);
    if (!r81) goto label_0x38ef60;
    r82 = DYMsg(arg0, @selector(setAttributedText:), r74);

label_0x38ef60: ;
    if (!@selector(iconOnlyMode)) goto label_0x38ef74;
    r83 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setTextColor:));
    if (!(r83 & 1)) goto label_0x38ef74;
    r84 = DYMsg(arg0, @selector(setTextColor:), @selector(iconOnlyMode));
    r85 = DYMsg(arg0, @selector(setNeedsDisplay));
    r86 = DYMsg(arg0, @selector(layer));
    r87 = DYMsg(r86, @selector(setNeedsDisplay));
    g_data_0x88beb0 = 0;

label_0x38efa8: ;
    goto label_0x38f390;

label_0x38efb0: ;

label_0x38efbc: ;
    r88 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r89 = DYCallSDK(objc_opt_isKindOfClass, 0, r88);
    if (!(r89 & 1)) goto label_0x38eff8;
    if (0 == (*DYVal(v8))) goto label_0x38efe0;
    r90 = DYMsg(0, @selector(isEqual:), (*DYVal(v8)));
    if (!(r90 & 1)) goto label_0x38f3a0;
    r91 = hook_or_fn_0x390278(arg0, r88, (*DYVal(v8)));
    goto label_0x38f1bc;
    g_data_0x88beb0 = 1;
    r92 = DYCallSDK(objc_opt_respondsToSelector, arg0, r81, (*DYVal(v8)));
    if (!(r92 & 1)) goto label_0x38f254;
    r93 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setTextLayout:), (*DYVal(v8)));
    if (!(r93 & 1)) goto label_0x38f254;
    r94 = DYMsg(arg0, @selector(textLayout));
    if (!r94) goto label_0x38f250;
    r95 = hook_or_fn_0x39020c(r94, @"text", (*DYVal(v8)));
    r96 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r97 = DYCallSDK(objc_opt_isKindOfClass, r95, r96, (*DYVal(v8)));
    r98 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beba, (*DYVal(v8)));
    if (!r98) goto label_0x38f0e4;
    r99 = DYMsg(((0 != (*DYVal(v8))) ? r95 : 0), @selector(length));
    if (!r99) goto label_0x38f0e4;
    r100 = DYMsg(r98, @selector(string));
    r101 = DYMsg(((0 != (*DYVal(v8))) ? r95 : 0), @selector(string));
    r102 = DYMsg(r100, @selector(isEqualToString:), r101);
    goto label_0x38f0ec;

label_0x38f0ec: ;
    r103 = hook_or_fn_0x39020c(r94, @"container");
    r104 = DYMsg(((0 != (*DYVal(v8))) ? r95 : 0), @selector(length));
    if (!r104) goto label_0x38f23c;
    r105 = hook_or_fn_0x39032c(((0 != (*DYVal(v8))) ? r95 : 0), (*DYVal(v8)), 0);
    r106 = DYMsg(r94, @selector(class));
    r107 = DYCallSDK(NSSelectorFromString, @"layoutWithContainer:text:", (*DYVal(v8)), 0);
    if (!r105) goto label_0x38f1c4;
    if (!r103) goto label_0x38f1c4;
    r108 = DYCallSDK(objc_opt_respondsToSelector, r106, r107, 0);
    if (!(r108 & 1)) goto label_0x38f1cc;
    r109 = DYMsg(r106, r107, 0);
    if (!r109) goto label_0x38f238;
    r110 = DYMsg(arg0, @selector(setTextLayout:), r109);
    r111 = DYMsg(arg0, @selector(setNeedsDisplay));
    r112 = DYMsg(arg0, @selector(layer));
    r113 = DYMsg(r112, @selector(setNeedsDisplay));
    g_data_0x88beb0 = 0;
    r114 = hook_or_fn_0x390278(arg0, r107, r109);

label_0x38f1bc: ;
    goto label_0x38f368;

label_0x38f1c4: ;
    if (!r105) goto label_0x38f238;

label_0x38f1cc: ;
    r115 = DYMsg(objc_getClass("NSMutableAttributedString"), @selector(class));
    r116 = DYCallSDK(objc_opt_isKindOfClass, r95, r115);
    if (!(r116 & 1)) goto label_0x38f238;
    r117 = DYMsg(r95, @selector(length));
    r118 = DYMsg(r95, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), (*DYVal(v8)), 0);
    r119 = DYMsg((*DYVal(v8)), @selector(CGColor));
    r120 = DYMsg(r95, @selector(addAttribute:value:range:), (*DYVal(r109)), r119, 0);
    r121 = DYMsg(arg0, @selector(setNeedsDisplay));
    r122 = DYMsg(arg0, @selector(layer));
    r123 = DYMsg(r122, @selector(setNeedsDisplay));

label_0x38f254: ;
    r124 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(attributedText));
    if (!(r124 & 1)) goto label_0x38f32c;
    r125 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setAttributedText:));
    if (!(r125 & 1)) goto label_0x38f32c;
    r126 = DYMsg(arg0, @selector(attributedText));
    r127 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb1);
    if (!r127) goto label_0x38f2e4;
    r128 = DYMsg(r126, @selector(length));
    if (!r128) goto label_0x38f2e4;
    r129 = DYMsg(r127, @selector(string));
    r130 = DYMsg(r126, @selector(string));
    r131 = DYMsg(r129, @selector(isEqualToString:), r130);
    goto label_0x38f2ec;
    r132 = DYMsg(r126, @selector(length));
    if (!r132) goto label_0x38f320;
    r133 = hook_or_fn_0x39032c(r126, (*DYVal(v8)), 0);
    if (!r133) goto label_0x38f31c;
    r134 = DYMsg(arg0, @selector(setAttributedText:), r133);
    r135 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setTextColor:), r133);
    if (!(r135 & 1)) goto label_0x38f340;
    r136 = DYMsg(arg0, @selector(setTextColor:), (*DYVal(v8)));
    r137 = DYMsg(arg0, @selector(setNeedsDisplay));
    r138 = DYMsg(arg0, @selector(layer));
    r139 = DYMsg(r138, @selector(setNeedsDisplay));

label_0x38f360: ;
    g_data_0x88beb0 = 0;
    r140 = hook_or_fn_0x390278(arg0);

label_0x38f368: ;

label_0x38f390: ;
    return arg0;

label_0x38f3a0: ;
    r141 = DYMsg(r43, @selector(getRed:green:blue:alpha:), (v29 - 0x60), (v29 - 0x68), (v29 - 0x70), (v29 - 0x78));
    if ((r141 & 1)) goto label_0x38f3e4;
    r142 = DYMsg(r43, @selector(getWhite:alpha:), &local_0x60, (v29 - 0x78));
    if (!r142) goto label_0x38f484;

label_0x38f3e4: ;
    r143 = DYMsg((*DYVal(v8)), @selector(getRed:green:blue:alpha:), &local_0x80, &local_0x78, &local_0x70, &local_0x68);
    if (!r143) goto label_0x38f40c;
    goto label_0x38f42c;

label_0x38f40c: ;
    r144 = DYMsg((*DYVal(v8)), @selector(getWhite:alpha:), &local_0x60, &local_0x68);
    if (!r144) goto label_0x38f484;

label_0x38f42c: ;
    if (d1 <= 0.01) goto label_0x38f484;
    if (d1 <= 0.01) goto label_0x38f484;
    if (d1 <= 0.01) goto label_0x38f484;
    goto label_0x38f488;

label_0x38f484: ;
    if ((0 & 1)) goto label_0x38efec;
    goto label_0x38f004;
    goto label_0x38f4f4;
    goto label_0x38f508;
    goto label_0x38f508;
    goto label_0x38f508;
    goto label_0x38f4f4;
    goto label_0x38f4f4;
    goto label_0x38f4f4;
    goto label_0x38f508;
    goto label_0x38f508;
    goto label_0x38f508;
    goto label_0x38f508;
    goto label_0x38f508;
    goto label_0x38f508;
    goto label_0x38f508;
    goto label_0x38f508;
    goto label_0x38f508;
    goto label_0x38f4f4;
    goto label_0x38f508;
    goto label_0x38f508;
    goto label_0x38f4f4;
    goto label_0x38f508;
    goto label_0x38f4f4;

label_0x38f4f4: ;
    if (w1 != 1) goto label_0x38f520;
    r145 = DYCallSDK(objc_begin_catch);
    r146 = DYCallSDK(objc_end_catch, r145);
    goto label_0x38ef98;

label_0x38f508: ;
    if (w1 != 1) goto label_0x38f520;
    r147 = DYCallSDK(objc_begin_catch);
    r148 = DYCallSDK(objc_end_catch, r147);
    goto label_0x38f360;

label_0x38f520: ;
    r149 = __Unwind_Resume();

label_0x38e968: ;
label_0x38eb48: ;
label_0x38eb64: ;
label_0x38eb98: ;
label_0x38ec20: ;
label_0x38ec88: ;
label_0x38ed44: ;
label_0x38ed70: ;
label_0x38ed9c: ;
label_0x38eec0: ;
label_0x38eed0: ;
label_0x38ef74: ;
label_0x38ef98: ;
label_0x38efb4: ;
label_0x38efe0: ;
label_0x38efec: ;
label_0x38eff8: ;
label_0x38effc: ;
label_0x38f004: ;
label_0x38f0e4: ;
label_0x38f238: ;
label_0x38f23c: ;
label_0x38f250: ;
label_0x38f2e4: ;
label_0x38f2ec: ;
label_0x38f31c: ;
label_0x38f320: ;
label_0x38f32c: ;
label_0x38f340: ;
label_0x38f394: ;
label_0x38f488: ;
    return (DYVal)DYVal();
}

// [0x38f524..0x38f604] // Refs: UICollectionViewCell, UITableViewCell
DYVal hook_or_fn_0x38f524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;

label_0x38f560: ;
    if (!arg0) goto label_0x38f5f0;
    if (0 > 15) goto label_0x38f5f0;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1);
    r3 = hook_or_fn_0x390d14(r2);
    if ((r3 & 1)) goto label_0x38f5e4;
    r4 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);
    if ((r5 & 1)) goto label_0x38f5ac;
    r6 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg0, r6);
    if (!(r7 & 1)) goto label_0x38f5c0;
    r8 = DYMsg(r2, @selector(containsString:), @"IM");
    if ((r8 & 1)) goto label_0x38f5e4;
    r9 = DYMsg(r2, @selector(containsString:), @"Message");
    if (r9) goto label_0x38f5e4;
    r10 = DYMsg(arg0, @selector(superview));
    goto label_0x38f560;
    return r10;

label_0x38f5ac: ;
label_0x38f5c0: ;
label_0x38f5e4: ;
label_0x38f5f0: ;
    return (DYVal)DYVal();
}

// [0x38f604..0x38f6cc] // Refs: NSNumber
DYVal hook_or_fn_0x38f604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    if (!arg0) goto label_0x38f6c0;
    if (0x88f0f8) goto label_0x38f630;
    if (!(g_data_0x88beae & 1)) goto label_0x38f6c0;

label_0x38f630: ;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb4);
    r2 = DYMsg(r1, @selector(integerValue));
    if (r2 > 7) goto label_0x38f6c0;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r2 + 1));
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb4, r3, 1);
    *&local_0x28 = /* weak */ arg0;
    r5 = DYCallSDK(dispatch_time, 0, arg0, r3, 1);
    r6 = DYCallSDK(dispatch_after, r5, dispatch_main_q, &local_0x0, 1);
    return arg0;

label_0x38f6c0: ;
    return (DYVal)DYVal();
}

// [0x38f6cc..0x3900d8] // Refs: NSArray, NSMutableArray, NSNull, NSString
DYVal hook_or_fn_0x38f6cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal local_0x120, local_0x160, local_0x1e0, local_0x260, local_0x280, local_0x300, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v10, v3, v30, v8, w1;
    double d0 = 0.0, d11 = 0.0, d13 = 0.0, d2 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x38f720;
    r1 = DYMsg(arg0, @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, v30, arg2, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"IESIMTextKitLabel");
    if (!(r3 & 1)) goto label_0x38f728;
    goto label_0x38f834;

label_0x38f720: ;
    goto label_0x3900a8;

label_0x38f738: ;
    if ((arg0 < 0) != 1) goto label_0x38f830;
    r4 = DYMsg(arg0, @selector(class));
    r5 = DYCallSDK(NSStringFromClass, r4);
    r6 = DYMsg(r5, @selector(containsString:), @"Bubble");
    if ((r6 & 1)) goto label_0x38f830;
    r7 = DYMsg(arg0, @selector(superview));
    r8 = DYMsg(r7, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x300, 16);
    if (!r9) goto label_0x38f808;

label_0x38f7b0: ;

label_0x38f7b4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x38f7c4;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x38f7c4: ;
    r11 = DYMsg(v8[0], @selector(class));
    r12 = DYCallSDK(NSStringFromClass, r11);
    r13 = DYMsg(r12, @selector(containsString:), @"Bubble");
    if ((r13 & 1)) goto label_0x38f82c;
    if ((0 + 1) < r9) goto label_0x38f7b4;
    r14 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x300, 16);
    if (r14) goto label_0x38f7b0;
    r15 = DYMsg(arg0, @selector(superview));
    goto label_0x38f738;

label_0x38f868: ;
    if (!arg0) goto label_0x39009c;
    if (0 > 15) goto label_0x39009c;
    r16 = DYMsg(arg0, @selector(class));
    r17 = DYCallSDK(NSStringFromClass, r16);
    r18 = DYMsg(r17, @selector(containsString:), @"Bubble");
    r19 = DYMsg(r17, @selector(hasPrefix:), @"DISettings");
    if ((r19 & 1)) goto label_0x38f940;
    r20 = DYMsg(r17, @selector(hasPrefix:), @"TKKSChatEditorial");
    if ((r20 & 1)) goto label_0x38f940;
    r21 = hook_or_fn_0x390d14(r17, @"TKKSChatEditorial");
    if ((r21 & 1)) goto label_0x38f930;
    r22 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, arg0, r22, @"TKKSChatEditorial");
    if ((r23 & 1)) goto label_0x38f8f0;
    r24 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, arg0, r24, @"TKKSChatEditorial");
    if (!(r25 & 1)) goto label_0x38f90c;
    r26 = DYMsg(r17, @selector(containsString:), @"IM");
    if ((r26 & 1)) goto label_0x38f930;
    r27 = DYMsg(r17, @selector(containsString:), @"Message");
    if (r27) goto label_0x38f930;
    r28 = DYMsg(arg0, @selector(superview));
    goto label_0x38f868;
    goto label_0x38f948;

label_0x38f940: ;
    if (((0 == 0) ? DYVal(0 ) : DYVal(0)) != 1) goto label_0x38f9a8;
    r29 = hook_or_fn_0x39020c(0, @"currentContext");
    r30 = hook_or_fn_0x39020c(0, @"viewModel");
    if (!r30) goto label_0x38f9b8;
    goto label_0x38f9d4;

label_0x38f9a8: ;
    goto label_0x39009c;

label_0x38f9b8: ;
    r31 = hook_or_fn_0x39020c(r29, @"messageViewModel");
    r32 = hook_or_fn_0x39020c(0, @"message");
    if (!r32) goto label_0x38fa04;
    goto label_0x38fa80;

label_0x38fa04: ;
    r33 = hook_or_fn_0x39020c(r29, @"message");
    if (!r33) goto label_0x38fa30;
    goto label_0x38fa7c;

label_0x38fa30: ;
    r34 = hook_or_fn_0x39020c(r31, @"message");
    if (!r34) goto label_0x38fa5c;
    goto label_0x38fa78;

label_0x38fa5c: ;
    r35 = hook_or_fn_0x39020c(r31, @"iesMessage");
    r36 = hook_or_fn_0x39020c(r31, @"iesMessage");
    if (r35) goto label_0x38fac4;
    r37 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x38fac4: ;
    if (r36) goto label_0x38fae8;
    r38 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x38fae8: ;
    if (r31) goto label_0x38fb10;
    r39 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x38fb10: ;
    r40 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x260, 4);
    if (!(v8 == 0)) goto label_0x38fb48;

label_0x38fb48: ;
    if (r36) goto label_0x38fb54;

label_0x38fb54: ;
    if (r35) goto label_0x38fb60;

label_0x38fb60: ;
    r41 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x280, 16);
    if (!r41) goto label_0x38fcd4;

label_0x38fb8c: ;

label_0x38fb90: ;
    if ((*DYVal(v8)) == (*DYVal(r41))) goto label_0x38fba8;
    r42 = DYCallSDK(objc_enumerationMutation, r40);

label_0x38fba8: ;
    r43 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (((v8[v10] == r43) & 1)) goto label_0x38fcb0;
    r44 = DYMsg(@[@"sendFromMe", @"realSendFromMe", @"sendFromMeOpt", @"isFromMe", @"isSendFromMe", @"isCurrentUser", @"isMine"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e0, 16);
    if (!r44) goto label_0x38fcb0;

label_0x38fbf0: ;

label_0x38fbfc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x38fc0c;
    r45 = DYCallSDK(objc_enumerationMutation, @[@"sendFromMe", @"realSendFromMe", @"sendFromMeOpt", @"isFromMe", @"isSendFromMe", @"isCurrentUser", @"isMine"]);

label_0x38fc0c: ;
    if (!v8[v10]) goto label_0x38fc70;
    r46 = DYMsg(v8[0], @selector(length));
    if (!r46) goto label_0x38fc70;
    r47 = DYCallSDK(NSSelectorFromString, v8[0]);
    r48 = DYCallSDK(objc_opt_respondsToSelector, v8[v10], r47);
    if (!(r48 & 1)) goto label_0x38fc70;
    r49 = DYMsg(v8[v10], @selector(valueForKey:), v8[0]);
    r50 = DYCallSDK(objc_opt_respondsToSelector, r49, @selector(boolValue), v8[0]);
    if (!(r50 & 1)) goto label_0x38fc6c;
    r51 = DYMsg(r49, @selector(boolValue));
    if ((r51 & 1)) goto label_0x390084;
    goto label_0x38fc78;
    if ((0 + 1) < r44) goto label_0x38fbfc;
    goto label_0x38fca0;
    goto label_0x38fc8c;
    if (!@selector(boolValue)) goto label_0x3900d4;

label_0x38fc8c: ;
    if (w1 != 1) goto label_0x3900d4;
    r52 = DYCallSDK(objc_begin_catch);
    r53 = DYCallSDK(objc_end_catch, r52);
    goto label_0x38fc70;
    r54 = DYMsg(@[@"sendFromMe", @"realSendFromMe", @"sendFromMeOpt", @"isFromMe", @"isSendFromMe", @"isCurrentUser", @"isMine"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e0, 16);
    if (r54) goto label_0x38fbf0;

label_0x38fcb0: ;
    if ((v10 + 1) < v8) goto label_0x38fb90;
    r55 = DYMsg(r40, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x280, 16);
    if (r55) goto label_0x38fb8c;
    r56 = hook_or_fn_0x39020c(r35, @"fromUid", &local_0xe0, &local_0x280);
    if (!r56) goto label_0x38fd04;
    goto label_0x38fd80;

label_0x38fd04: ;
    r57 = hook_or_fn_0x39020c(r35, @"sender");
    if (!r57) goto label_0x38fd30;
    goto label_0x38fd7c;

label_0x38fd30: ;
    r58 = hook_or_fn_0x39020c(r36, @"sender");
    if (!r58) goto label_0x38fd5c;
    goto label_0x38fd78;

label_0x38fd5c: ;
    r59 = hook_or_fn_0x39020c(r36, @"fromUid");
    r60 = DYMsg(objc_getClass("NSString"), @selector(class));
    r61 = DYCallSDK(objc_opt_isKindOfClass, r59, r60);
    if (!(r61 & 1)) goto label_0x38fe54;
    r62 = DYMsg(r59, @selector(length));
    if (!r62) goto label_0x38fe54;
    r63 = hook_or_fn_0x39020c(r29, @"conversation");
    if (!r63) goto label_0x38fdd0;
    goto label_0x38fdec;

label_0x38fdd0: ;
    r64 = hook_or_fn_0x39020c(0, @"conversation");
    r65 = hook_or_fn_0x39020c(r64, @"peerUserID");
    r66 = DYMsg(objc_getClass("NSString"), @selector(class));
    r67 = DYCallSDK(objc_opt_isKindOfClass, r65, r66);
    if (!(r67 & 1)) goto label_0x38fe40;
    r68 = DYMsg(r65, @selector(length));
    if (!r68) goto label_0x38fe40;
    r69 = DYMsg(r59, @selector(isEqualToString:), r65);
    goto label_0x38fe48;

label_0x38fe40: ;
    if (!1) goto label_0x390084;
    r70 = DYMsg(0, @selector(bounds));
    r71 = DYCallSDK(CGRectGetWidth, r70);
    if (d8 <= 100) goto label_0x38fe88;
    r72 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r73 = DYMsg(r72, @selector(bounds));

label_0x38fe88: ;
    r74 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), 0);
    r75 = DYMsg(r74, @selector(count));
    if (!r75) goto label_0x38ff8c;
    if (0 > 0x4f) goto label_0x38ff8c;
    r76 = DYMsg(r74, @selector(firstObject));
    r77 = DYMsg(r74, @selector(removeObjectAtIndex:), 0);
    r78 = DYMsg(r76, @selector(class));
    r79 = DYCallSDK(NSStringFromClass, r78, 0);
    r80 = DYMsg(r79, @selector(isEqualToString:), @"AWEIMMessageAvatarView");
    if (!r80) goto label_0x38ff1c;
    r81 = DYMsg(r76, @selector(isHidden));
    if ((r81 & 1)) goto label_0x38ff20;
    r82 = DYMsg(r76, @selector(bounds));
    r83 = DYMsg(r76, @selector(convertRect:toView:), 0, v3);
    if (d2 > 10) goto label_0x39004c;
    goto label_0x38ff20;
    r84 = DYMsg(r76, @selector(subviews));
    r85 = DYMsg(r84, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r85) goto label_0x38ff7c;

label_0x38ff48: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x38ff58;
    r86 = DYCallSDK(objc_enumerationMutation, r84);

label_0x38ff58: ;
    r87 = DYMsg(r74, @selector(addObject:), v8[0]);
    if ((0 + 1) < r85) goto label_0x38ff4c;
    r88 = DYMsg(r84, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r88) goto label_0x38ff48;
    goto label_0x38feb4;

label_0x38ff8c: ;
    r89 = DYMsg(arg0, @selector(superview));
    r90 = DYMsg(((r89 == 0) ? DYVal(arg0 ) : DYVal(r89)), @selector(bounds));
    r91 = DYMsg(((r89 == 0) ? DYVal(arg0 ) : DYVal(r89)), @selector(convertRect:toView:), 0, v3);
    if (d11 <= 8) goto label_0x390000;
    r92 = DYCallSDK(CGRectGetMinX, ((r89 == 0) ? DYVal(arg0 ) : DYVal(r89)), 0);
    r93 = DYCallSDK(CGRectGetMaxX, r92, 0);
    if (d13 <= 20) goto label_0x390008;

label_0x390000: ;
    goto label_0x390080;
    if (d13 > 72) goto label_0x390064;
    if (d0 > 72) goto label_0x39006c;
    if (d13 <= 72) goto label_0x390074;
    r94 = DYCallSDK(CGRectGetMidX);
    goto label_0x390080;

label_0x39004c: ;
    r95 = DYCallSDK(CGRectGetMidX);
    goto label_0x390080;

label_0x390064: ;
    goto label_0x390080;

label_0x39006c: ;
    goto label_0x390080;

label_0x390074: ;

label_0x39009c: ;
    if (stack_chk_guard != v8) goto label_0x3900d0;
    return ((d13 > d0) ? 2 : (0 + 1));

label_0x3900d0: ;

label_0x3900d4: ;
    r96 = __Unwind_Resume();

label_0x38f728: ;
label_0x38f808: ;
label_0x38f82c: ;
label_0x38f830: ;
label_0x38f834: ;
label_0x38f8f0: ;
label_0x38f90c: ;
label_0x38f930: ;
label_0x38f948: ;
label_0x38f9d4: ;
label_0x38fa78: ;
label_0x38fa7c: ;
label_0x38fa80: ;
label_0x38fc6c: ;
label_0x38fc70: ;
label_0x38fc78: ;
label_0x38fca0: ;
label_0x38fcd4: ;
label_0x38fd78: ;
label_0x38fd7c: ;
label_0x38fd80: ;
label_0x38fdec: ;
label_0x38fe48: ;
label_0x38fe54: ;
label_0x38feb4: ;
label_0x38ff1c: ;
label_0x38ff20: ;
label_0x38ff4c: ;
label_0x38ff7c: ;
label_0x390008: ;
label_0x390080: ;
label_0x390084: ;
label_0x3900a8: ;
    return (DYVal)DYVal();
}

// [0x3900d8..0x39020c]
DYVal hook_or_fn_0x3900d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x10, local_0x18, local_0x20, local_0x28, local_0x8;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    if (!(g_data_0x88beae & 1)) goto label_0x390188;
    if (!arg1) goto label_0x3901c8;
    r1 = hook_or_fn_0x3908b4(arg1, arg1, v30, arg3);
    if ((r1 & 1)) goto label_0x3901c8;
    r2 = DYMsg(arg0, @selector(traitCollection));
    r3 = DYMsg(arg1, @selector(resolvedColorWithTraitCollection:), r2);
    r4 = DYMsg(r3, @selector(getRed:green:blue:alpha:), &local_0x28, &local_0x20, &local_0x18, &local_0x10);
    if (!r4) goto label_0x390190;
    if (d0 <= 0.25) goto label_0x390190;
    goto label_0x3901a4;

label_0x390188: ;
    goto label_0x3901f8;
    r5 = DYMsg(0, @selector(getWhite:alpha:), &local_0x8, &local_0x10);

label_0x3901a4: ;
    if (d8 >= 0.0) goto label_0x3901e4;

label_0x3901c8: ;
    r6 = DYMsg(arg0, @selector(traitCollection));
    r7 = DYMsg(r6, @selector(userInterfaceStyle));

label_0x3901e4: ;
    r8 = hook_or_fn_0x390924((r7 == 2));
    return r8;

label_0x390190: ;
label_0x3901f8: ;
    return (DYVal)DYVal();
}

// [0x39020c..0x390278]
DYVal hook_or_fn_0x39020c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x390260;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x390260;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x390260;
    r4 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x390264;
    r5 = DYCallSDK(objc_begin_catch, r4, r2, arg1, arg3);
    r6 = DYCallSDK(objc_end_catch, r5, r2, arg1, arg3);

label_0x390260: ;
    return 0;

label_0x390264: ;
    return (DYVal)DYVal();
}

// [0x390278..0x39032c] // Refs: NSNumber
DYVal hook_or_fn_0x390278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x28;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bc12, arg2, arg3);
    r2 = DYMsg(r1, @selector(integerValue));
    if (r2 > 2) goto label_0x390320;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r2 + 1));
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bc12, r3, 1);
    *&local_0x28 = /* weak */ arg0;
    r5 = DYCallSDK(dispatch_time, 0, arg0, r3, 1);
    r6 = DYCallSDK(dispatch_after, r5, dispatch_main_q, &local_0x0, 1);
    return arg0;

label_0x390320: ;
    return (DYVal)DYVal();
}

// [0x39032c..0x390490]
DYVal hook_or_fn_0x39032c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x39044c;
    r2 = DYMsg(arg0, @selector(mutableCopy));
    r3 = DYMsg(r2, @selector(length));
    r4 = DYMsg(arg0, @selector(enumerateAttributesInRange:options:usingBlock:), 0, r3, 0);
    if (!arg2) goto label_0x390434;
    r5 = hook_or_fn_0x45c8b4(1, arg1, 0, r3);
    if (!r5) goto label_0x390430;
    if (g_data_0x88f218 != -1) goto label_0x390478;

label_0x3903d0: ;
    r6 = DYMsg(r2, @selector(string));
    r7 = DYMsg(g_data_0x88f210, @selector(enumerateMatchesInString:options:range:usingBlock:), r6, 0, 0, r3);

label_0x390434: ;
    goto label_0x390450;

label_0x39044c: ;
    return 0;

label_0x390478: ;
    r8 = DYCallSDK(dispatch_once, 0x88f218, __global_block_0x390820);
    goto label_0x3903d0;

label_0x390430: ;
label_0x390450: ;
    return (DYVal)DYVal();
}

// [0x390490..0x39079c] // Refs: NSString, UIColor, UITraitCollection
DYVal hook_or_fn_0x390490(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x10, local_0x50, local_0x58, local_0x60, local_0x68, local_0x70;
    DYVal stack_chk_guard, v0, v24, v3, v8;
    double d0 = 0.0, d2 = 0.0;
    if (!arg3) goto label_0x390540;
    r1 = DYMsg(arg1, @selector(count));
    if (!r1) goto label_0x3904e4;
    r2 = DYMsg(arg1, @selector(objectForKeyedSubscript:), DYVal(NSLinkAttributeName));
    if (!r2) goto label_0x39051c;

label_0x3904dc: ;
    goto label_0x39053c;

label_0x3904f0: ;
    r3 = DYMsg(v0, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), v3, arg2);
    r4 = DYMsg(r3, @selector(CGColor));
    r5 = DYMsg(v24, @selector(addAttribute:value:range:), DYVal(kCTForegroundColorAttributeName), r4, arg2);
    goto label_0x390540;

label_0x39051c: ;
    r6 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"YYTextHighlight");
    if (!r6) goto label_0x390554;
    if (stack_chk_guard != v8) goto label_0x390798;
    return arg1;
    r7 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (!r7) goto label_0x3905dc;

label_0x39057c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x39058c;
    r8 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x39058c: ;
    r9 = DYMsg(objc_getClass("NSString"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x3905c4;
    r11 = DYMsg(v8[0], @selector(containsString:), @"Highlight");
    if ((r11 & 1)) goto label_0x390624;
    r12 = DYMsg(v8[0], @selector(containsString:), @"Link");
    if ((r12 & 1)) goto label_0x390624;
    if ((0 + 1) < r7) goto label_0x390580;
    r13 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x70, 16);
    if (r13) goto label_0x39057c;
    r14 = DYMsg(arg1, @selector(objectForKeyedSubscript:), DYVal(NSForegroundColorAttributeName));
    r15 = DYMsg(objc_getClass("UIColor"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, DYVal(NSForegroundColorAttributeName), &local_0x70);
    if (!(r16 & 1)) goto label_0x39062c;
    goto label_0x390674;

label_0x390624: ;
    goto label_0x3904dc;

label_0x39062c: ;
    r17 = DYMsg(arg1, @selector(objectForKeyedSubscript:), DYVal(kCTForegroundColorAttributeName));
    if (!r17) goto label_0x39066c;
    r18 = DYMsg(r14[0xbb0], @selector(colorWithCGColor:), r17);
    goto label_0x390670;

label_0x39066c: ;
    if (!0) goto label_0x390748;
    r19 = DYMsg(objc_getClass("UITraitCollection"), @selector(currentTraitCollection));
    r20 = DYMsg(0, @selector(resolvedColorWithTraitCollection:), r19);
    r21 = DYMsg(r20, @selector(getRed:green:blue:alpha:), &local_0x68, &local_0x60, &local_0x58, &local_0x50);
    if (!(r21 & 1)) goto label_0x3906ec;
    if (d0 > 0.1) goto label_0x390740;
    goto label_0x390754;
    r22 = DYMsg(r20, @selector(CGColor));
    if (!r22) goto label_0x390740;
    r23 = DYCallSDK(CGColorGetNumberOfComponents, r22, &local_0x68, &local_0x60);
    r24 = DYCallSDK(CGColorGetComponents, r22, &local_0x68, &local_0x60);
    if (r23 < 3) goto label_0x390740;
    if (!r24) goto label_0x390740;
    if (r23 < 4) goto label_0x390754;
    if (r24[0x18] <= 0.1) goto label_0x390754;
    goto label_0x3904f0;

label_0x390754: ;
    if ((d2 - d0) <= 0.12) goto label_0x3904f0;
    goto label_0x390540;

label_0x390798: ;

label_0x3904e4: ;
label_0x39053c: ;
label_0x390540: ;
label_0x390554: ;
label_0x390580: ;
label_0x3905c4: ;
label_0x3905dc: ;
label_0x390670: ;
label_0x390674: ;
label_0x3906ec: ;
label_0x390740: ;
label_0x390748: ;
    return (DYVal)DYVal();
}

// [0x39079c..0x390820]
DYVal hook_or_fn_0x39079c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v22, v23;
    r1 = DYMsg(arg1, @selector(range));
    if (r1 == 9223372036854775807) goto label_0x390814;
    r2 = DYMsg(arg1, @selector(range));
    if (arg1 < 2) goto label_0x390814;
    r3 = DYMsg(arg1, @selector(range));
    r4 = DYMsg(v22, @selector(addAttribute:value:range:), DYVal(NSForegroundColorAttributeName), v23, r3);
    r5 = DYMsg(r4, @selector(CGColor));
    r6 = DYMsg(arg1, @selector(range));
    r7 = DYMsg(v22, @selector(addAttribute:value:range:), DYVal(kCTForegroundColorAttributeName), r5, r6);

label_0x390814: ;
    return arg1;
}

// [0x390820..0x390860] // GlobalBlock struct @ 0x749578 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x390820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"[#@][^\\s#@，。！？、；：（）()\\[\\]【】]+", 0, 0);
    g_data_0x88f210 = r1;
    return g_data_0x88f210;
}

// [0x390860..0x3908b4]
DYVal hook_or_fn_0x390860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x20)) goto label_0x3908a8;
    if ((g_data_0x88beb0 & 1)) goto label_0x3908a8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"IESIMTextKitLabel");
    if (!r3) goto label_0x3908a8;
    r4 = hook_or_fn_0x38e864(*(arg0 + 0x20), arg1, @"IESIMTextKitLabel", arg3);

label_0x3908a8: ;
    return *(arg0 + 0x20);
}

// [0x3908b4..0x390924]
DYVal hook_or_fn_0x3908b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v11, v8, v9;

label_0x3908d4: ;
    if (!v11) goto label_0x390908;
    if (arg0 == (*DYVal(v9))) goto label_0x39090c;
    if (arg0 != v9[0x78]) goto label_0x3908d4;
    goto label_0x39090c;

label_0x390908: ;

label_0x39090c: ;
    return (v8 < 15);
}

// [0x390924..0x390b24] // Refs: NSArray, UIColor
DYVal hook_or_fn_0x390924(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, tmp1;
    DYVal local_0x0, local_0x28, local_0x4c;
    DYVal stack_chk_guard, v25, v8;
    tmp1 = (0x891d38 + ((arg0 != 0) ? DYVal(0x488 ) : DYVal(0x500)))[((g_data_0x88f118 > 14) ? DYVal(0 ) : DYVal(g_data_0x88f118))];
    if (!tmp1) goto label_0x390984;
    goto label_0x390b04;

label_0x390984: ;
    r2 = hook_or_fn_0x390b24(((g_data_0x88f118 > 14) ? DYVal(0 ) : DYVal(g_data_0x88f118)), arg0, &local_0x4c);
    r3 = DYCallSDK(UIGraphicsBeginImageContextWithOptions, 0, arg0, &local_0x4c);
    r4 = DYCallSDK(UIGraphicsGetCurrentContext, r3, arg0, &local_0x4c);
    if (!r4) goto label_0x390a98;
    r5 = hook_or_fn_0x390cf8(v25, arg0, &local_0x4c);
    r6 = DYMsg(r5, @selector(CGColor));
    r7 = hook_or_fn_0x390cf8(r6, arg0, &local_0x4c);
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = hook_or_fn_0x390cf8(r8, arg0, &local_0x4c);
    r10 = DYMsg(r9, @selector(CGColor));
    r11 = hook_or_fn_0x390cf8(v25, arg0, &local_0x4c);
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 4);
    r14 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r5, arg0, &local_0x28, 4);
    r15 = DYCallSDK(CGGradientCreateWithColors, r14, r13, &local_0x0, 4);
    r16 = DYCallSDK(CGContextDrawLinearGradient, r4, r15, 0, 4);
    r17 = DYCallSDK(CGGradientRelease, r15, r15, 0, 4);
    r18 = DYCallSDK(CGColorSpaceRelease, r14, r15, 0, 4);

label_0x390a98: ;
    r19 = DYCallSDK(UIGraphicsGetImageFromCurrentImageContext);
    r20 = DYCallSDK(UIGraphicsEndImageContext, r19);
    if (!r19) goto label_0x390acc;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithPatternImage:), r19);
    goto label_0x390adc;

label_0x390acc: ;
    r22 = hook_or_fn_0x390cf8();
    if (!arg0) goto label_0x390af4;
    *((0x891d38 + (((g_data_0x88f118 > 14) ? DYVal(0 ) : DYVal(g_data_0x88f118)) << 3)) + 0x488) = r22;
    goto label_0x390afc;

label_0x390af4: ;
    *(v8 + 0x500) = r22;

label_0x390afc: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x390b20;
    return r22;

label_0x390b20: ;

label_0x390adc: ;
label_0x390b04: ;
    return (DYVal)DYVal();
}

// [0x390b24..0x390cf8] // Keys: DYInsGentleTextCustomColors | Refs: NSCharacterSet, NSScanner, NSString, NSUserDefaults
DYVal hook_or_fn_0x390b24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0xc;
    DYVal v0;
    if (arg0 != 14) goto label_0x390cac;
    *arg2 = 4.69212e-306;
    *(arg2 + 0x8) = 0x5ad1ff;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsGentleTextCustomColors");
    r3 = DYMsg(r2, @selector(componentsSeparatedByString:), @",");

label_0x390bb0: ;
    if (0 == 3) goto label_0x390ce8;
    r4 = DYMsg(r3, @selector(count));
    if (0 >= r4) goto label_0x390ce8;
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(objc_getClass("NSString"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, 0);
    if (!(r7 & 1)) goto label_0x390c9c;
    r8 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r9 = DYMsg(r5, @selector(stringByTrimmingCharactersInSet:), r8);
    r10 = DYMsg(r9, @selector(uppercaseString));
    r11 = DYMsg(r10, @selector(hasPrefix:), @"#");
    if (!r11) goto label_0x390c4c;
    r12 = DYMsg(r10, @selector(substringFromIndex:), 1);
    r13 = DYMsg(r12, @selector(length));
    if (r13 != 6) goto label_0x390c98;
    r14 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r12);
    r15 = DYMsg(r14, @selector(scanHexInt:), &local_0xc);
    if (!r15) goto label_0x390c94;
    r16 = DYMsg(r14, @selector(isAtEnd));

label_0x390c9c: ;
    arg2[0] = ((r16 != 0) ? DYVal(0 ) : DYVal(arg2[0]));
    goto label_0x390bb0;

label_0x390cac: ;
    *arg2 = (*((v0 > 13) ? DYVal(0 ) : DYVal(v0)));
    *(arg2 + 0x8) = ((v0 > 13) ? DYVal(0 ) : DYVal(v0))[0x8];
    goto label_0x390cf0;

label_0x390cf0: ;
    return v0;

label_0x390c4c: ;
label_0x390c94: ;
label_0x390c98: ;
label_0x390ce8: ;
    return (DYVal)DYVal();
}

// [0x390cf8..0x390d14] // Refs: UIColor
DYVal hook_or_fn_0x390cf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v5;
    return DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
}

// [0x390d14..0x390d8c]
DYVal hook_or_fn_0x390d14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(isEqualToString:), @"AWEIMReusableCommonCell");
    if ((r1 & 1)) goto label_0x390d64;
    r2 = DYMsg(arg0, @selector(containsString:), @"AWEIMMessageCell");
    if ((r2 & 1)) goto label_0x390d64;
    r3 = DYMsg(arg0, @selector(containsString:), @"AWEIMMessageBase");
    if ((r3 & 1)) goto label_0x390d64;
    r4 = DYMsg(arg0, @selector(containsString:), @"IESIMMessageBase");
    if (!(r4 & 1)) goto label_0x390d78;

label_0x390d64: ;
    return 1;

label_0x390d78: ;
    r5 = DYMsg(arg0, @selector(containsString:), @"IMMessageBase");
    goto label_0x390d68;

label_0x390d68: ;
    return (DYVal)DYVal();
}

// [0x390d8c..0x390e00] // Refs: UILabel
DYVal hook_or_fn_0x390d8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x20)) goto label_0x390df4;
    if ((g_data_0x88beb0 & 1)) goto label_0x390df4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(class));
    r2 = DYCallSDK(NSStringFromClass, r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(isEqualToString:), @"IESIMTextKitLabel");
    if (!r3) goto label_0x390dd0;
    r4 = hook_or_fn_0x38e864(*(arg0 + 0x20), arg1, @"IESIMTextKitLabel", arg3);
    goto label_0x390df0;
    r5 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, *(arg0 + 0x20), r5, @"IESIMTextKitLabel", arg3);
    if (!(r6 & 1)) goto label_0x390de8;
    r7 = hook_or_fn_0x390e00(*(arg0 + 0x20), r5, @"IESIMTextKitLabel", arg3);
    goto label_0x390df0;

label_0x390de8: ;
    r8 = hook_or_fn_0x39121c(*(arg0 + 0x20));

label_0x390df4: ;
    return *(arg0 + 0x20);

label_0x390dd0: ;
label_0x390df0: ;
    return (DYVal)DYVal();
}

// [0x390e00..0x39121c]
DYVal hook_or_fn_0x390e00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal v30, w1;
    if (!arg0) goto label_0x3911dc;
    if ((g_data_0x88beb0 & 1)) goto label_0x3911dc;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x3911dc;
    if (g_data_0x88beaf != 1) goto label_0x390ee0;
    r2 = hook_or_fn_0x391f24(arg0, v30, arg2, arg3);
    if (!r2) goto label_0x390ee0;
    r3 = hook_or_fn_0x38e824(arg0, v30, arg2, arg3);
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb1, arg2, arg3);
    r5 = DYMsg(arg0, @selector(attributedText));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x390fec;
    r7 = DYMsg(r4, @selector(length));
    if (!r7) goto label_0x390fec;
    r8 = DYMsg(arg0, @selector(attributedText));
    r9 = DYMsg(r8, @selector(string));
    r10 = DYMsg(r4, @selector(string));
    r11 = DYMsg(r9, @selector(isEqualToString:), r10);
    goto label_0x390ff0;
    if (!0x88f0f8) goto label_0x390f0c;
    r12 = hook_or_fn_0x38f524(arg0, 0x88beb1, r10, arg3);
    if (!r12) goto label_0x390f0c;
    r13 = hook_or_fn_0x38f6cc(arg0, 0x88beb1, r10, arg3);
    if (!r13) goto label_0x39117c;
    r14 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb2, r10, arg3);
    if (!r14) goto label_0x391174;
    r15 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb3, r10, arg3);
    r16 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb1, r10, arg3);
    r17 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb2, 0, 1);
    r18 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb3, 0, 1);
    r19 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, 0, 1);
    g_data_0x88beb0 = 1;
    if (!r16) goto label_0x391160;
    r20 = DYMsg(arg0, @selector(attributedText));
    r21 = DYMsg(r20, @selector(length));
    if (!r21) goto label_0x39115c;
    r22 = DYMsg(r16, @selector(string));
    r23 = DYMsg(arg0, @selector(attributedText));
    r24 = DYMsg(r23, @selector(string));
    r25 = DYMsg(r22, @selector(isEqualToString:), r24);
    if (!r25) goto label_0x391160;
    r26 = DYMsg(arg0, @selector(setAttributedText:), r16);
    goto label_0x391160;

label_0x390fec: ;
    r27 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb2);
    if (!r27) goto label_0x391010;
    if (!0) goto label_0x391098;

label_0x391010: ;
    r28 = DYMsg(arg0, @selector(textColor));
    if (!r28) goto label_0x391048;
    r29 = DYMsg(arg0, @selector(textColor));
    r30 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb3, r29, 1);

label_0x391048: ;
    r31 = DYMsg(arg0, @selector(attributedText));
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x391090;
    r33 = DYMsg(arg0, @selector(attributedText));
    r34 = DYMsg(r33, @selector(copy));
    r35 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, r34, 3);
    r36 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb2, kCFBooleanTrue, 1);

label_0x391098: ;
    r37 = DYMsg(arg0, @selector(textColor));
    if (r37 == r15) goto label_0x391100;

label_0x3910b4: ;
    g_data_0x88beb0 = 1;
    r38 = DYMsg(arg0, @selector(setTextColor:), r15);
    r39 = DYMsg(arg0, @selector(attributedText));
    r40 = DYMsg(r39, @selector(length));
    if (!r40) goto label_0x3911cc;
    r41 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb1, r15);
    if (!r41) goto label_0x391184;
    goto label_0x391198;

label_0x391100: ;
    r42 = DYMsg(arg0, @selector(attributedText));
    r43 = DYMsg(r42, @selector(length));
    if (!r43) goto label_0x3910b4;
    r44 = DYMsg(arg0, @selector(attributedText));
    r45 = DYMsg(r44, @selector(attribute:atIndex:effectiveRange:), DYVal(NSForegroundColorAttributeName), 0, 0);
    if (r45 != r15) goto label_0x3910b4;
    goto label_0x3911d0;

label_0x391160: ;
    if (!r15) goto label_0x391168;
    r46 = DYMsg(arg0, @selector(setTextColor:), r15);

label_0x391168: ;
    g_data_0x88beb0 = 0;

label_0x391174: ;
    goto label_0x3911d8;
    r47 = hook_or_fn_0x38f604(arg0);
    goto label_0x3911dc;

label_0x391184: ;
    r48 = DYMsg(arg0, @selector(attributedText));
    r49 = hook_or_fn_0x39032c(r48, r15, g_data_0x88beae);
    if (!r49) goto label_0x3911c4;
    r50 = DYMsg(arg0, @selector(setAttributedText:), r49);

label_0x3911cc: ;
    g_data_0x88beb0 = 0;

label_0x3911d8: ;

label_0x3911dc: ;
    return arg0;
    goto label_0x3911f0;
    goto label_0x3911f0;

label_0x3911f0: ;
    if (w1 != 1) goto label_0x391218;
    r51 = DYCallSDK(objc_begin_catch);
    r52 = DYCallSDK(objc_end_catch, r51);
    goto label_0x3911cc;
    if (w1 != 1) goto label_0x391218;
    r53 = DYCallSDK(objc_begin_catch, r52);
    r54 = DYCallSDK(objc_end_catch, r53);
    goto label_0x391168;

label_0x391218: ;
    r55 = __Unwind_Resume();

label_0x390ee0: ;
label_0x390f0c: ;
label_0x390ff0: ;
label_0x391090: ;
label_0x39115c: ;
label_0x39117c: ;
label_0x391198: ;
label_0x3911c4: ;
label_0x3911d0: ;
    return (DYVal)DYVal();
}

// [0x39121c..0x391b60] // Refs: NSNumber
DYVal hook_or_fn_0x39121c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116;
    DYVal v30, w1;
    if (!arg0) goto label_0x391aec;
    if ((g_data_0x88beb0 & 1)) goto label_0x391aec;
    r1 = DYMsg(arg0, @selector(window));
    if (!r1) goto label_0x391aec;
    if (g_data_0x88beaf != 1) goto label_0x391270;
    r2 = hook_or_fn_0x391b60(arg0, v30, arg2, arg3);
    goto label_0x391274;

label_0x391270: ;
    r3 = hook_or_fn_0x391e7c(0, arg0);
    if (!r3) goto label_0x391330;
    r4 = hook_or_fn_0x38e824(arg0, arg0);
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beba);
    r6 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(textLayout));
    if (!(r6 & 1)) goto label_0x391398;
    r7 = DYMsg(arg0, @selector(textLayout));
    if (!r7) goto label_0x391498;
    r8 = DYMsg(arg0, @selector(textLayout));
    r9 = DYCallSDK(objc_opt_respondsToSelector, r8, @selector(text));
    if (!(r9 & 1)) goto label_0x3914a0;
    r10 = DYMsg(arg0, @selector(textLayout));
    r11 = DYMsg(r10, @selector(text));
    goto label_0x3914a4;

label_0x391330: ;
    r12 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb2);
    r13 = DYMsg(r12, @selector(integerValue));
    if ((r13 - 5) > -3) goto label_0x391370;
    r14 = hook_or_fn_0x38f524(arg0, 0x88beb2);
    if (!r14) goto label_0x3913a8;
    if (!0x88f0f8) goto label_0x3913a0;
    r15 = hook_or_fn_0x38f6cc(arg0, 0x88beb2);
    if ((r13 - 5) >= -2) goto label_0x39138c;

label_0x39138c: ;
    if (r15) goto label_0x3913ac;
    r16 = hook_or_fn_0x38f604(arg0);
    goto label_0x391ae4;

label_0x391398: ;
    goto label_0x3914ac;

label_0x3913a0: ;
    if ((r13 - 5) > -3) goto label_0x3913ac;
    r17 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb2);
    if (!r17) goto label_0x391ae0;
    r18 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb3);
    r19 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb1);
    r20 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beba);
    r21 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb2, 0, 1);
    r22 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb3, 0, 1);
    r23 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, 0, 1);
    r24 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beba, 0, 1);
    g_data_0x88beb0 = 1;
    if (!r20) goto label_0x391a2c;
    r25 = DYCallSDK(objc_opt_respondsToSelector, arg0, DYVal(0)[0x2e0], 0, 1);
    if (!(r25 & 1)) goto label_0x391a2c;
    r26 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setTextLayout:), 0, 1);
    if (!(r26 & 1)) goto label_0x391a2c;
    r27 = DYMsg(arg0, @selector(textLayout));
    if (!r27) goto label_0x391794;
    r28 = DYCallSDK(objc_opt_respondsToSelector, r27, @selector(text), 0, 1);
    if (!(r28 & 1)) goto label_0x39179c;
    r29 = DYMsg(r27, @selector(text));
    goto label_0x3917a0;

label_0x391498: ;
    goto label_0x3914a8;

label_0x3914a0: ;
    r30 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb1);
    r31 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(attributedText));
    if (!(r31 & 1)) goto label_0x3914ec;
    r32 = DYMsg(arg0, @selector(attributedText));
    goto label_0x3914f0;

label_0x3914ec: ;
    r33 = DYMsg(0, @selector(length));
    if (!r33) goto label_0x391540;
    r34 = DYMsg(r20, @selector(length));
    if (!r34) goto label_0x391540;
    r35 = DYMsg(0, @selector(string));
    r36 = DYMsg(r20, @selector(string));
    r37 = DYMsg(r35, @selector(isEqualToString:), r36);
    goto label_0x391548;

label_0x391540: ;

label_0x391548: ;
    r38 = DYMsg(0, @selector(length));
    if (!r38) goto label_0x39159c;
    r39 = DYMsg(r30, @selector(length));
    if (!r39) goto label_0x39159c;
    r40 = DYMsg(0, @selector(string));
    r41 = DYMsg(r30, @selector(string));
    r42 = DYMsg(r40, @selector(isEqualToString:), r41);
    goto label_0x3915a0;

label_0x39159c: ;

label_0x3915a0: ;
    r43 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb2);
    if (!r43) goto label_0x3915c8;
    if (!(r41 & 1)) goto label_0x39166c;

label_0x3915c8: ;
    r44 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(textColor));
    if (!(r44 & 1)) goto label_0x391610;
    r45 = DYMsg(arg0, @selector(textColor));
    if (!r45) goto label_0x391610;
    r46 = DYMsg(arg0, @selector(textColor));
    r47 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb3, r46, 1);

label_0x391610: ;
    r48 = DYMsg(0, @selector(length));
    if (!r48) goto label_0x391634;
    r49 = DYMsg(0, @selector(copy));
    r50 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, r49, 3);
    goto label_0x391640;

label_0x391634: ;
    if (!(r41 & 1)) goto label_0x391640;
    r51 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb1, 0, 3);
    r52 = DYMsg(0, @selector(length));
    if (!r52) goto label_0x391660;
    r53 = DYMsg(0, @selector(copy));
    r54 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beba, r53, 3);
    goto label_0x39166c;

label_0x391660: ;
    if (!(r41 & 1)) goto label_0x39166c;
    r55 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beba, 0, 3);
    r56 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r20);
    r57 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beb2, r56, 1);
    g_data_0x88beb0 = 1;
    r58 = DYCallSDK(objc_opt_respondsToSelector, arg0, r29, r56, 1);
    if (!(r58 & 1)) goto label_0x391924;
    r59 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setTextLayout:), r56, 1);
    if (!(r59 & 1)) goto label_0x391924;
    r60 = DYMsg(arg0, @selector(textLayout));
    if (!r60) goto label_0x391920;
    r61 = DYCallSDK(objc_opt_respondsToSelector, r60, @selector(text), r56, 1);
    if (!(r61 & 1)) goto label_0x391920;
    r62 = DYMsg(r60, @selector(text));
    r63 = DYMsg(r62, @selector(length));
    if (!r63) goto label_0x39191c;
    r64 = DYCallSDK(objc_opt_respondsToSelector, r60, @selector(container), r56, 1);
    if (!(r64 & 1)) goto label_0x39191c;
    r65 = DYMsg(r60, @selector(container));
    if (!r65) goto label_0x391920;
    r66 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beba, r56, 1);
    if (!r66) goto label_0x391868;
    r67 = DYMsg(r66, @selector(string));
    r68 = DYMsg(r60, @selector(text));
    r69 = DYMsg(r68, @selector(string));
    r70 = DYMsg(r67, @selector(isEqualToString:), r69);
    if (!(r70 & 1)) goto label_0x391868;
    goto label_0x391880;

label_0x391794: ;
    goto label_0x391a24;

label_0x39179c: ;

label_0x3917a0: ;
    r71 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(container));
    if (!(r71 & 1)) goto label_0x391a24;
    r72 = DYMsg(0, @selector(container));
    if (!r72) goto label_0x391a20;
    r73 = DYMsg(0, @selector(length));
    if (!r73) goto label_0x391a20;
    r74 = DYMsg(r20, @selector(string));
    r75 = DYMsg(0, @selector(string));
    r76 = DYMsg(r74, @selector(isEqualToString:), r75);
    if (!r76) goto label_0x391a18;
    r77 = DYMsg(0, @selector(class));
    r78 = DYCallSDK(objc_opt_respondsToSelector, r77, @selector(layoutWithContainer:text:), r75);
    if (!(r78 & 1)) goto label_0x391a24;
    r79 = DYMsg(0, @selector(class));
    r80 = DYMsg(0, @selector(container));
    r81 = DYMsg(r79, @selector(layoutWithContainer:text:), r80, r20);
    if (!r81) goto label_0x391a20;
    r82 = DYMsg(arg0, @selector(setTextLayout:), r81);
    goto label_0x391a20;

label_0x391868: ;
    r83 = DYMsg(0, @selector(text));
    if (!r66) goto label_0x39188c;
    r84 = hook_or_fn_0x39032c(r83, r19, r81);
    r85 = DYMsg(0, @selector(class));
    if (!r84) goto label_0x391914;
    r86 = DYCallSDK(objc_opt_respondsToSelector, r85, @selector(layoutWithContainer:text:), r81);
    if (!(r86 & 1)) goto label_0x391914;
    r87 = DYMsg(0, @selector(container));
    r88 = DYMsg(r85, @selector(layoutWithContainer:text:), r87, r84);
    if (!r88) goto label_0x391914;
    r89 = DYMsg(arg0, @selector(setTextLayout:), r88);
    g_data_0x88beb0 = 0;
    goto label_0x391a04;

label_0x391924: ;
    r90 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(attributedText));
    if (!(r90 & 1)) goto label_0x39194c;
    r91 = DYMsg(arg0, @selector(attributedText));
    goto label_0x391950;

label_0x39194c: ;
    r92 = DYMsg(0, @selector(length));
    if (!r92) goto label_0x3919b0;
    r93 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beb1);
    if (!r93) goto label_0x3919c4;
    r94 = DYMsg(r93, @selector(string));
    r95 = DYMsg(0, @selector(string));
    r96 = DYMsg(r94, @selector(isEqualToString:), r95);
    goto label_0x3919cc;
    r97 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setTextColor:), r95);
    if (!(r97 & 1)) goto label_0x3919fc;
    r98 = DYMsg(arg0, @selector(setTextColor:), r19);
    goto label_0x3919fc;
    r99 = hook_or_fn_0x39032c(0, r19, r81);
    if (!r99) goto label_0x3919f0;
    r100 = DYMsg(arg0, @selector(setAttributedText:), r99);
    g_data_0x88beb0 = 0;
    goto label_0x391ae8;

label_0x391a2c: ;
    r101 = DYCallSDK(objc_opt_respondsToSelector, arg0, DYVal(0)[0x130]);
    if (!(r101 & 1)) goto label_0x391a54;
    r102 = DYMsg(arg0, @selector(attributedText));
    if (r19) goto label_0x391a5c;
    goto label_0x391ab4;

label_0x391a54: ;
    if (!r19) goto label_0x391ab4;

label_0x391a5c: ;
    r103 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setAttributedText:));
    if (!(r103 & 1)) goto label_0x391ab4;
    r104 = DYMsg(0, @selector(length));
    if (!r104) goto label_0x391ab4;
    r105 = DYMsg(r19, @selector(string));
    r106 = DYMsg(0, @selector(string));
    r107 = DYMsg(r105, @selector(isEqualToString:), r106);
    if (!r107) goto label_0x391ab4;
    r108 = DYMsg(arg0, @selector(setAttributedText:), r19);
    goto label_0x391ac8;

label_0x391ab4: ;
    if (!r99) goto label_0x391ac8;
    r109 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setTextColor:));
    if (!(r109 & 1)) goto label_0x391ac8;
    r110 = DYMsg(arg0, @selector(setTextColor:), r99);
    r111 = DYMsg(arg0, @selector(setNeedsDisplay));
    g_data_0x88beb0 = 0;

label_0x391ae4: ;

label_0x391aec: ;
    return arg0;
    goto label_0x391b30;
    goto label_0x391b44;
    goto label_0x391b44;
    goto label_0x391b44;
    goto label_0x391b44;
    goto label_0x391b44;
    goto label_0x391b30;
    goto label_0x391b30;
    goto label_0x391b30;
    goto label_0x391b44;
    goto label_0x391b44;
    goto label_0x391b44;
    goto label_0x391b44;
    goto label_0x391b44;

label_0x391b30: ;
    if (w1 != 1) goto label_0x391b5c;
    r112 = DYCallSDK(objc_begin_catch);
    r113 = DYCallSDK(objc_end_catch, r112);
    goto label_0x391ad0;

label_0x391b44: ;
    if (w1 != 1) goto label_0x391b5c;
    r114 = DYCallSDK(objc_begin_catch);
    r115 = DYCallSDK(objc_end_catch, r114);
    goto label_0x391a00;

label_0x391b5c: ;
    r116 = __Unwind_Resume();

label_0x391274: ;
label_0x391370: ;
label_0x3913a8: ;
label_0x3913ac: ;
label_0x3914a4: ;
label_0x3914a8: ;
label_0x3914ac: ;
label_0x3914f0: ;
label_0x391640: ;
label_0x39166c: ;
label_0x391880: ;
label_0x39188c: ;
label_0x391914: ;
label_0x39191c: ;
label_0x391920: ;
label_0x391950: ;
label_0x3919b0: ;
label_0x3919c4: ;
label_0x3919cc: ;
label_0x3919f0: ;
label_0x3919fc: ;
label_0x391a00: ;
label_0x391a04: ;
label_0x391a18: ;
label_0x391a20: ;
label_0x391a24: ;
label_0x391ac8: ;
label_0x391ad0: ;
label_0x391ae0: ;
label_0x391ae8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DICustomColorPickerRelay

@implementation DICustomColorPickerRelay

// [0x38d2d8..0x38d350]
- (void)fire:(id)fire {
    DYVal r1, r2, r3, r4, r5;
    if (!fire) goto label_0x38d344;
    r1 = DYMsg(self, @selector(onPick));
    if (!r1) goto label_0x38d344;
    r2 = DYMsg(self, @selector(onceOnly));
    if (!r2) goto label_0x38d320;
    r3 = DYMsg(self, @selector(fired));
    if ((r3 & 1)) goto label_0x38d344;
    r4 = DYMsg(self, @selector(setFired:), 1);
    r5 = DYMsg(self, @selector(onPick));
    (r5[0x10])(r5, fire, 1);
    return;

label_0x38d344: ;
    return;

label_0x38d320: ;
    return;
}

// [0x38d350..0x38d380]
- (void)colorPickerViewControllerDidFinish:(id)colorPickerViewControllerDidFinish {
    DYVal r1, r2;
    r1 = DYMsg(colorPickerViewControllerDidFinish, @selector(selectedColor));
    r2 = DYMsg(self, @selector(fire:), r1);
    return;
}

// [0x38d380..0x38d390]
- (void)colorPickerViewController:(id)colorPickerViewController didSelectColor:(id)didSelectColor continuously:(BOOL)continuously {
    DYVal v0, v3;
    if (!(continuously & 1)) goto label_0x38d388;
    return;

label_0x38d388: ;
    DYMsg(v0, @selector(fire:), v3);
    return;
}

// [0x38d390..0x38d394]
- (id /* block */)onPick {
    return self->_onPick;
}

// [0x38d394..0x38d398]
- (void)setOnPick:(id /* block */)onPick {
    self->_onPick = onPick;
    return;
}

// [0x38d398..0x38d39c]
- (BOOL)onceOnly {
    return self->_onceOnly;
}

// [0x38d39c..0x38d3a0]
- (void)setOnceOnly:(BOOL)onceOnly {
    self->_onceOnly = onceOnly;
    return;
}

// [0x38d3a0..0x38d3a4]
- (BOOL)fired {
    return self->_fired;
}

// [0x38d3a4..0x38d3a8]
- (void)setFired:(BOOL)fired {
    self->_fired = fired;
    return;
}


@end
