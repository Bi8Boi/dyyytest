// ============================================================================
//  DKMediaSaveHUD.mm
//  Subsystem : DK / MediaSave
//  Hierarchy : DKMediaSaveHUD : NSObject
//  Layout    : Binary Class @ 0x889cb0 | Instance Size: 41 bytes
//  Members   : 5 ivars, 0 properties, 8 methods, 17 helper/hook funcs
//  Class Refs: DKPromptContent, NSArray, NSCharacterSet, NSDate, NSDateFormatter, NSDictionary, NSHashTable, NSMutableArray (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4e2dcc..0x4e2df8]
DYVal hook_or_fn_0x4e2dcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg1) goto label_0x4e2dec;
    goto label_0x4e2df0;

label_0x4e2dec: ;

label_0x4e2df0: ;
    return (v0[0x10])();
}

// [0x4e2df8..0x4e2e7c]
DYVal hook_or_fn_0x4e2df8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    if ((arg0[0x40][0x8][0x18] & 1)) goto label_0x4e2e74;
    r1 = [arg0[0x20] isReadyForMoreMediaData];
    if (!r1) goto label_0x4e2e74;
    r2 = [arg0[0x28] status];
    if (r2 != 1) goto label_0x4e2e58;
    r3 = [arg0[0x30] copyNextSampleBuffer];
    if (!r3) goto label_0x4e2e58;
    r4 = [arg0[0x20] appendSampleBuffer:r3];
    r5 = DY_SDK_CALL(CFRelease, r3, arg1, r3, arg3);
    if ((r4 & 1)) goto label_0x4e2e10;
    *(arg0[0x40][0x8] + 0x18) = 1;
    r6 = [arg0[0x20] markAsFinished];
    r7 = DY_SDK_CALL(dispatch_group_leave, arg0[0x38], arg1, r3, arg3);
    goto label_0x4e2e10;

label_0x4e2e74: ;
    return v0;

label_0x4e2e10: ;
label_0x4e2e58: ;
    return (DYVal)DYVal();
}

// [0x4e2e7c..0x4e2f30]
DYVal hook_or_fn_0x4e2e7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = [arg0[0x20] status];
    if (r1 != 3) goto label_0x4e2ef0;
    r2 = [arg0[0x28] cancelWriting];
    r3 = [arg0[0x20] error];
    r4 = [(id)r3 localizedDescription];
    return (arg0[0x30][0x10])(arg0[0x30], ((r4 == 0) ? @"实况视频读取失败" : r4), arg2, arg3);
    return r3;
    r5 = [arg0[0x30] finishWritingWithCompletionHandler:&local_0x0];
    return r3[0x30];

label_0x4e2ef0: ;
    return (DYVal)DYVal();
}

// [0x4e2f30..0x4e2fb0]
DYVal hook_or_fn_0x4e2f30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v19;
    r1 = [(id)arg0 status];
    if (r1 != 2) goto label_0x4e2f60;
    goto label_0x4e2f88;

label_0x4e2f60: ;
    r2 = [arg0[0x20] error];
    r3 = [(id)r2 localizedDescription];

label_0x4e2f88: ;
    return (v19[0x10])(v19);
    if (r1 != 2) goto label_0x4e2fa0;
    return v19;
    return r2;

label_0x4e2fa0: ;
    return (DYVal)DYVal();
}

// [0x4e2fb0..0x4e303c] // Refs: NSNull
DYVal hook_or_fn_0x4e2fb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x4e3020;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x4e3020;
    r2 = [(id)arg0 valueForKey:arg1];
    r3 = [NSNull null];
    goto label_0x4e3024;
    if (arg1 != 1) goto label_0x4e3038;
    r4 = DY_SDK_CALL(objc_begin_catch, r2, arg1, arg1, arg3);
    r5 = DY_SDK_CALL(objc_end_catch, r4, arg1, arg1, arg3);

label_0x4e3020: ;
    return 0;

label_0x4e3038: ;
    r6 = __Unwind_Resume();

label_0x4e3024: ;
    return (DYVal)DYVal();
}

// [0x4e303c..0x4e360c] // Refs: NSArray, NSCharacterSet, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x4e303c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x110, local_0x120, local_0x130, local_0x1b0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x4e329c;
    r1 = [NSMutableDictionary dictionary];
    r2 = hook_or_fn_0x4e2fb0(arg0, @"awemeType", arg2, arg3);
    r3 = hook_or_fn_0x4e2fb0(arg0, @"currentImageIndex", arg2, arg3);
    if (!r2) goto label_0x4e30c0;
    r4 = [(id)r1 setObject:r2 forKeyedSubscript:@"type"];

label_0x4e30c0: ;
    if (!r3) goto label_0x4e30d8;
    r5 = [(id)r1 setObject:r3 forKeyedSubscript:@"currentIndex"];

label_0x4e30d8: ;
    r6 = hook_or_fn_0x4e2fb0(arg0, @"animatedImageVideoInfo");
    r7 = [NSNumber numberWithInt:(r6 != 0)];
    r8 = [(id)r1 setObject:r7 forKeyedSubscript:@"animated"];
    r9 = hook_or_fn_0x4e2fb0(arg0, @"video", r7, @"animated");
    r10 = hook_or_fn_0x4e360c(r9, @"video", r7, @"animated");
    if (!r10) goto label_0x4e3170;
    r11 = [(id)r1 setObject:r10 forKeyedSubscript:@"video"];

label_0x4e3170: ;
    r12 = hook_or_fn_0x4e2fb0(arg0, @"music");
    r13 = hook_or_fn_0x4e2fb0(r12, @"playURL");
    r14 = hook_or_fn_0x4e38e0(r13, @"playURL");
    if (!r14) goto label_0x4e31d0;
    r15 = [(id)r1 setObject:r14 forKeyedSubscript:@"music"];

label_0x4e31d0: ;
    r16 = [@[@"descriptionString", @"desc", @"itemTitle", @"previewTitle"] countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (!r16) goto label_0x4e3294;

label_0x4e3204: ;
    if ((*v8) == (*v8)) goto label_0x4e3214;
    r17 = DY_SDK_CALL(objc_enumerationMutation, @[@"descriptionString", @"desc", @"itemTitle", @"previewTitle"]);

label_0x4e3214: ;
    r18 = hook_or_fn_0x4e2fb0(arg0, v8[0]);
    r19 = [NSString class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19);
    if (!(r20 & 1)) goto label_0x4e3278;
    r21 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r22 = [(id)r18 stringByTrimmingCharactersInSet:r21];
    r23 = [(id)r22 length];
    if (r23) goto label_0x4e32a4;
    if ((0 + 1) < r16) goto label_0x4e3208;
    r24 = [@[@"descriptionString", @"desc", @"itemTitle", @"previewTitle"] countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (r24) goto label_0x4e3204;

label_0x4e3294: ;
    goto label_0x4e32a8;
    goto label_0x4e35ec;
    r25 = [0 length];
    if (r25) goto label_0x4e33a4;
    r26 = hook_or_fn_0x4e2fb0(arg0, @"music");
    r27 = [@[@"title", @"musicName", @"authorName"] countByEnumeratingWithState:&local_0x90 objects:&local_0x1b0 count:16];
    if (!r27) goto label_0x4e3398;

label_0x4e32fc: ;
    if ((*v8) == (*v8)) goto label_0x4e330c;
    r28 = DY_SDK_CALL(objc_enumerationMutation, @[@"title", @"musicName", @"authorName"]);

label_0x4e330c: ;
    r29 = hook_or_fn_0x4e2fb0(r26, v8[0]);
    r30 = [NSString class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, r29, r30);
    if (!(r31 & 1)) goto label_0x4e3364;
    r32 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r33 = [(id)r29 stringByTrimmingCharactersInSet:r32];
    r34 = [(id)r33 length];
    if (r34) goto label_0x4e3388;
    if ((0 + 1) < r27) goto label_0x4e3300;
    r35 = [@[@"title", @"musicName", @"authorName"] countByEnumeratingWithState:&local_0x90 objects:&local_0x1b0 count:16];
    if (r35) goto label_0x4e32fc;
    goto label_0x4e3390;

label_0x4e3390: ;
    goto label_0x4e339c;

label_0x4e3398: ;
    r36 = [(id)r29 length];
    if (!r36) goto label_0x4e33bc;
    r37 = [(0 + 1) setObject:r29 forKeyedSubscript:@"desc"];

label_0x4e33bc: ;
    r38 = [NSMutableArray array];
    r39 = hook_or_fn_0x4e2fb0((*v8), @"albumImages");
    r40 = [NSArray class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r39, r40);
    r42 = [(((0 + 1) != r27) ? r39 : NSArray0__struct) countByEnumeratingWithState:&local_0x50 objects:&local_0x130 count:16];
    if (!r42) goto label_0x4e35b0;

label_0x4e3428: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x4e3438;
    r43 = DY_SDK_CALL(objc_enumerationMutation, (((0 + 1) != r27) ? r39 : NSArray0__struct));
    r44 = hook_or_fn_0x4e2fb0((*v8)[0], @"urlList");
    r45 = hook_or_fn_0x4e3a40(r44, @"urlList");
    r46 = hook_or_fn_0x4e2fb0((*v8)[0], @"watermarkFreeUrlList");
    r47 = hook_or_fn_0x4e3a40(r46, @"watermarkFreeUrlList");
    r48 = [NSDictionary dictionaryWithObjects:&local_0x120 forKeys:&local_0x110 count:2];
    r49 = [(id)r48 mutableCopy];
    r50 = hook_or_fn_0x4e2fb0((*v8)[0], @"type", &local_0x120, &local_0x110);
    r51 = hook_or_fn_0x4e2fb0((*v8)[0], @"livePhotoType", &local_0x120, &local_0x110);
    if (!r50) goto label_0x4e352c;
    r52 = [(id)r49 setObject:r50 forKeyedSubscript:@"clipType"];

label_0x4e352c: ;
    if (!r51) goto label_0x4e3540;
    r53 = [(id)r49 setObject:r51 forKeyedSubscript:@"livePhotoType"];

label_0x4e3540: ;
    r54 = hook_or_fn_0x4e2fb0((*v8)[0], @"clipVideo");
    r55 = hook_or_fn_0x4e360c(r54, @"clipVideo");
    if (!r55) goto label_0x4e3580;
    r56 = [(id)r49 setObject:r55 forKeyedSubscript:@"clip"];
    r57 = [(id)r38 addObject:r49];
    if ((0 + 1) < r42) goto label_0x4e342c;
    r58 = [(((0 + 1) != r27) ? r39 : NSArray0__struct) countByEnumeratingWithState:&local_0x50 objects:&local_0x130 count:16];
    if (r58) goto label_0x4e3428;
    r59 = [(id)r49 setObject:r38 forKeyedSubscript:@"images"];
    if ((*stack_chk_guard) != v8) goto label_0x4e3608;
    return r49;

label_0x4e3608: ;

label_0x4e3208: ;
label_0x4e3278: ;
label_0x4e329c: ;
label_0x4e32a4: ;
label_0x4e32a8: ;
label_0x4e3300: ;
label_0x4e3364: ;
label_0x4e3388: ;
label_0x4e339c: ;
label_0x4e33a4: ;
label_0x4e342c: ;
label_0x4e3438: ;
label_0x4e3580: ;
label_0x4e35b0: ;
label_0x4e35ec: ;
    return (DYVal)DYVal();
}

// [0x4e360c..0x4e38e0] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x4e360c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x20, local_0x60, local_0x68, local_0x70;
    DYVal cond, stack_chk_guard, v0, v8;
    if (!arg0) goto label_0x4e38c0;
    r1 = [NSMutableDictionary dictionary];
    r2 = [NSMutableArray array];
    r3 = hook_or_fn_0x4e2fb0(arg0, @"bitrateModels", arg2, arg3);
    r4 = [NSArray class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    r6 = [((cond != 0) ? r3 : NSArray0__struct) countByEnumeratingWithState:&local_0x20 objects:&local_0x70 count:16];
    if (!r6) goto label_0x4e37d0;

label_0x4e36ac: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x4e36bc;
    r7 = DY_SDK_CALL(objc_enumerationMutation, ((cond != 0) ? r3 : NSArray0__struct));

label_0x4e36bc: ;
    r8 = hook_or_fn_0x4e2fb0(v8[0], @"playAddr");
    r9 = hook_or_fn_0x4e38e0(r8, @"playAddr");
    if (!r9) goto label_0x4e37b4;
    r10 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x60 count:1];
    r11 = [(id)r10 mutableCopy];
    r12 = hook_or_fn_0x4e2fb0(v8[0], @"isH265", &local_0x68, &local_0x60);
    r13 = hook_or_fn_0x4e2fb0(v8[0], @"bitrate", &local_0x68, &local_0x60);
    r14 = hook_or_fn_0x4e2fb0(v8[0], @"gearName", &local_0x68, &local_0x60);
    if (!r12) goto label_0x4e3774;
    r15 = [(id)r11 setObject:r12 forKeyedSubscript:@"codec"];

label_0x4e3774: ;
    if (!r13) goto label_0x4e3780;
    r16 = [(id)r11 setObject:r13 forKeyedSubscript:@"bitrate"];
    r17 = [NSString class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r17, r13, @"bitrate");
    if (!(r18 & 1)) goto label_0x4e379c;
    r19 = [(id)r11 setObject:r14 forKeyedSubscript:@"gear"];

label_0x4e379c: ;
    r20 = [(id)v0 addObject:r11];
    if ((0 + 1) < r6) goto label_0x4e36b0;
    r21 = [((cond != 0) ? r3 : NSArray0__struct) countByEnumeratingWithState:&local_0x20 objects:&local_0x70 count:16];
    if (r21) goto label_0x4e36ac;
    r22 = [(id)r1 setObject:&local_0x20 forKeyedSubscript:@"bitrates"];
    r23 = hook_or_fn_0x4e2fb0((*NSArray0__struct), @"h264URL", &local_0x20, @"bitrates");
    r24 = hook_or_fn_0x4e38e0(r23, @"h264URL", &local_0x20, @"bitrates");
    r25 = hook_or_fn_0x4e2fb0((*NSArray0__struct), @"playURL", &local_0x20, @"bitrates");
    r26 = hook_or_fn_0x4e38e0(r25, @"playURL", &local_0x20, @"bitrates");
    r27 = hook_or_fn_0x4e2fb0((*NSArray0__struct), @"coverURL", &local_0x20, @"bitrates");
    r28 = hook_or_fn_0x4e38e0(r27, @"coverURL", &local_0x20, @"bitrates");
    if (!r24) goto label_0x4e3880;
    r29 = [(id)r1 setObject:r24 forKeyedSubscript:@"h264"];

label_0x4e3880: ;
    if (!r26) goto label_0x4e3894;
    r30 = [(id)r1 setObject:r26 forKeyedSubscript:@"play"];

label_0x4e3894: ;
    if (!r28) goto label_0x4e38a8;
    r31 = [(id)r1 setObject:r28 forKeyedSubscript:@"cover"];
    goto label_0x4e38c4;

label_0x4e38c0: ;
    if ((*stack_chk_guard) != v8) goto label_0x4e38dc;
    return 0;

label_0x4e38dc: ;

label_0x4e36b0: ;
label_0x4e3780: ;
label_0x4e37b4: ;
label_0x4e37d0: ;
label_0x4e38a8: ;
label_0x4e38c4: ;
    return (DYVal)DYVal();
}

// [0x4e38e0..0x4e3a40] // Refs: NSDictionary, NSNumber, NSString
DYVal hook_or_fn_0x4e38e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    if (!arg0) goto label_0x4e3a14;
    r1 = hook_or_fn_0x4e2fb0(arg0, @"originURLList", arg2, arg3);
    r2 = hook_or_fn_0x4e3a40(r1, @"originURLList", arg2, arg3);
    r3 = [(id)r2 count];
    if (!r3) goto label_0x4e3a1c;
    r4 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r5 = [(id)r4 mutableCopy];
    r6 = hook_or_fn_0x4e2fb0(arg0, @"URLKey", &local_0x10, &local_0x8);
    r7 = [NSString class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, &local_0x10, &local_0x8);
    if (!(r8 & 1)) goto label_0x4e398c;
    r9 = [(id)r5 setObject:r6 forKeyedSubscript:@"key"];

label_0x4e398c: ;
    r10 = hook_or_fn_0x4e2fb0(arg0, @"imageWidth");
    r11 = hook_or_fn_0x4e2fb0(arg0, @"imageHeight");
    r12 = [NSNumber class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r12);
    if (!(r13 & 1)) goto label_0x4e39e4;
    r14 = [(id)r5 setObject:r10 forKeyedSubscript:@"w"];

label_0x4e39e4: ;
    r15 = [NSNumber class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r15);
    if (!(r16 & 1)) goto label_0x4e3a04;
    r17 = [(id)r5 setObject:r11 forKeyedSubscript:@"h"];
    goto label_0x4e3a20;

label_0x4e3a14: ;
    goto label_0x4e3a24;

label_0x4e3a1c: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4e3a3c;
    return 0;

label_0x4e3a3c: ;

label_0x4e3a04: ;
label_0x4e3a20: ;
label_0x4e3a24: ;
    return (DYVal)DYVal();
}

// [0x4e3a40..0x4e3af8] // Refs: NSArray, NSMutableArray, NSString
DYVal hook_or_fn_0x4e3a40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4e3ad8;
    r3 = [NSMutableArray array];
    r4 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r4) goto label_0x4e3ad0;

label_0x4e3a8c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4e3a9c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r6 = [NSString class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r6);
    if (!(r7 & 1)) goto label_0x4e3abc;
    r8 = [(*v8)[0] length];
    if (!r8) goto label_0x4e3abc;
    r9 = [(id)r3 addObject:(*v8)[0]];
    if ((0 + 1) < r4) goto label_0x4e3a90;
    r10 = [(id)arg0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x4e3a8c;
    goto label_0x4e3adc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4e3af4;
    return NSArray0__struct;

label_0x4e3af4: ;

label_0x4e3a90: ;
label_0x4e3a9c: ;
label_0x4e3abc: ;
label_0x4e3ad0: ;
label_0x4e3ad8: ;
label_0x4e3adc: ;
    return (DYVal)DYVal();
}

// [0x4e3af8..0x4e3f14] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableDictionary
DYVal hook_or_fn_0x4e3af8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x20, local_0x60, local_0xa0, local_0xb0, local_0xc0;
    DYVal cond, stack_chk_guard, v29, v8;
    r1 = [NSMutableArray array];
    r2 = hook_or_fn_0x4e2fb0(arg0, @"imageList", arg2, arg3);
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    r5 = [((cond != 0) ? r2 : NSArray0__struct) countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r5) goto label_0x4e3ca8;

label_0x4e3b80: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x4e3b90;
    r6 = DY_SDK_CALL(objc_enumerationMutation, ((cond != 0) ? r2 : NSArray0__struct));

label_0x4e3b90: ;
    r7 = [NSMutableDictionary dictionary];
    r8 = hook_or_fn_0x4e2fb0(v8[0], @"originUrl");
    r9 = hook_or_fn_0x4e38e0(r8, @"originUrl");
    r10 = hook_or_fn_0x4e2fb0(v8[0], @"mediumUrl");
    r11 = hook_or_fn_0x4e38e0(r10, @"mediumUrl");
    if (!r9) goto label_0x4e3c14;
    r12 = [(id)r7 setObject:r9 forKeyedSubscript:@"origin"];

label_0x4e3c14: ;
    if (!r11) goto label_0x4e3c28;
    r13 = [(id)r7 setObject:r11 forKeyedSubscript:@"medium"];

label_0x4e3c28: ;
    r14 = hook_or_fn_0x4e2fb0(v8[0], @"livePhotoModel");
    r15 = hook_or_fn_0x4e2fb0(r14, @"videoUrl");
    r16 = hook_or_fn_0x4e3a40(r15, @"videoUrl");
    r17 = [(id)r7 setObject:r16 forKeyedSubscript:@"live"];
    r18 = [(id)r1 addObject:r7];
    if ((0 + 1) < r5) goto label_0x4e3b84;
    r19 = [((cond != 0) ? r2 : NSArray0__struct) countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r19) goto label_0x4e3b80;
    r20 = [NSMutableArray array];
    r21 = hook_or_fn_0x4e2fb0(arg0, @"commentVideoReplyStruct", &local_0x60, (v29 - 0xe0));
    r22 = [NSArray class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22, &local_0x60, (v29 - 0xe0));
    r24 = [(((0 + 1) != r5) ? r21 : NSArray0__struct) countByEnumeratingWithState:&local_0x20 objects:&local_0xc0 count:16];
    if (!r24) goto label_0x4e3d80;

label_0x4e3d1c: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x4e3d2c;
    r25 = DY_SDK_CALL(objc_enumerationMutation, (((0 + 1) != r5) ? r21 : NSArray0__struct));

label_0x4e3d2c: ;
    r26 = hook_or_fn_0x4e2fb0(v8[0], @"awemeModel");
    if (!r26) goto label_0x4e3d64;
    r27 = hook_or_fn_0x4e303c(r26, @"awemeModel");
    r28 = [(id)r20 addObject:r27];
    if ((0 + 1) < r24) goto label_0x4e3d20;
    r29 = [(((0 + 1) != r5) ? r21 : NSArray0__struct) countByEnumeratingWithState:&local_0x20 objects:&local_0xc0 count:16];
    if (r29) goto label_0x4e3d1c;
    r30 = hook_or_fn_0x4e2fb0(arg0, @"replyVideoModel", &local_0x20, &local_0xc0);
    if (!r30) goto label_0x4e3dc8;
    r31 = [(id)r20 count];
    if (r31) goto label_0x4e3dc8;
    r32 = hook_or_fn_0x4e303c(r30, @"replyVideoModel", &local_0x20, &local_0xc0);
    r33 = [(id)r20 addObject:r32];

label_0x4e3dc8: ;
    r34 = [NSDictionary dictionaryWithObjects:&local_0xb0 forKeys:&local_0xa0 count:2];
    r35 = [(id)r34 mutableCopy];
    r36 = hook_or_fn_0x4e2fb0(arg0, @"sticker", &local_0xb0, &local_0xa0);
    if (!r36) goto label_0x4e3ee0;
    r37 = [NSMutableDictionary dictionary];
    r38 = hook_or_fn_0x4e2fb0(r36, @"animateURLModel", &local_0xb0, &local_0xa0);
    r39 = hook_or_fn_0x4e38e0(r38, @"animateURLModel", &local_0xb0, &local_0xa0);
    r40 = hook_or_fn_0x4e2fb0(r36, @"staticURLModel", &local_0xb0, &local_0xa0);
    r41 = hook_or_fn_0x4e38e0(r40, @"staticURLModel", &local_0xb0, &local_0xa0);
    if (!r39) goto label_0x4e3ea8;
    r42 = [(id)r37 setObject:r39 forKeyedSubscript:@"animate"];

label_0x4e3ea8: ;
    if (!r41) goto label_0x4e3ebc;
    r43 = [(id)r37 setObject:r41 forKeyedSubscript:@"static"];
    r44 = [(id)r37 count];
    if (!r44) goto label_0x4e3ed4;
    r45 = [(id)r35 setObject:r37 forKeyedSubscript:@"sticker"];
    if ((*stack_chk_guard) != v8) goto label_0x4e3f10;
    return r35;

label_0x4e3f10: ;

label_0x4e3b84: ;
label_0x4e3ca8: ;
label_0x4e3d20: ;
label_0x4e3d64: ;
label_0x4e3d80: ;
label_0x4e3ebc: ;
label_0x4e3ed4: ;
label_0x4e3ee0: ;
    return (DYVal)DYVal();
}

// [0x4e3f14..0x4e3fb0] // Refs: NSHashTable, NSMutableArray
DYVal hook_or_fn_0x4e3f14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSMutableArray array];
    r2 = [NSMutableArray array];
    r3 = [NSHashTable hashTableWithOptions:512];
    r4 = hook_or_fn_0x4e3fb0(arg0, r1, r2, r3);
    r5 = [(id)r1 count];
    return ((r5 == 0) ? r2 : r1);
}

// [0x4e3fb0..0x4e4284]
DYVal hook_or_fn_0x4e3fb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x10, local_0x110, local_0x190, local_0x210, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x4e425c;
    r1 = [(id)arg3 containsObject:arg0];
    if ((r1 & 1)) goto label_0x4e425c;
    r2 = [(id)arg3 addObject:arg0];
    r3 = [@[@"animationURL", @"animateURL", @"animate_url"] countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x4e4064;

label_0x4e4018: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4e4028;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"animationURL", @"animateURL", @"animate_url"]);

label_0x4e4028: ;
    r5 = hook_or_fn_0x4e2fb0(arg0, v8[0]);
    r6 = hook_or_fn_0x4e4284(arg1, r5);
    if ((0 + 1) < r3) goto label_0x4e401c;
    r7 = [@[@"animationURL", @"animateURL", @"animate_url"] countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xe0) count:16];
    if (r7) goto label_0x4e4018;

label_0x4e4064: ;
    r8 = [@[@"giphyURL", @"animateURLModel"] countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (!r8) goto label_0x4e4114;

label_0x4e4090: ;
    if ((*v8) == (*v8)) goto label_0x4e40a8;
    r9 = DY_SDK_CALL(objc_enumerationMutation, @[@"giphyURL", @"animateURLModel"]);

label_0x4e40a8: ;
    r10 = hook_or_fn_0x4e2fb0(arg0, v8[0]);
    r11 = hook_or_fn_0x4e2fb0(r10, @"originURLList");
    r12 = hook_or_fn_0x4e3a40(r11, @"originURLList");
    r13 = hook_or_fn_0x4e42fc(arg1, r12);
    if ((0 + 1) < r8) goto label_0x4e4094;
    r14 = [@[@"giphyURL", @"animateURLModel"] countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (r14) goto label_0x4e4090;
    r15 = [@[@"staticURL", @"static_url", @"displayIconURL"] countByEnumeratingWithState:&local_0x50 objects:&local_0x190 count:16];
    if (!r15) goto label_0x4e418c;

label_0x4e4140: ;
    if ((*v8) == (*v8)) goto label_0x4e4150;
    r16 = DY_SDK_CALL(objc_enumerationMutation, @[@"staticURL", @"static_url", @"displayIconURL"]);

label_0x4e4150: ;
    r17 = hook_or_fn_0x4e2fb0(arg0, v8[0]);
    r18 = hook_or_fn_0x4e4284(arg2, r17);
    if ((0 + 1) < r15) goto label_0x4e4144;
    r19 = [@[@"staticURL", @"static_url", @"displayIconURL"] countByEnumeratingWithState:&local_0x50 objects:&local_0x190 count:16];
    if (r19) goto label_0x4e4140;

label_0x4e418c: ;
    r20 = hook_or_fn_0x4e2fb0(arg0, @"staticURLModel");
    r21 = hook_or_fn_0x4e2fb0(r20, @"originURLList");
    r22 = hook_or_fn_0x4e3a40(r21, @"originURLList");
    r23 = hook_or_fn_0x4e42fc(arg2, r22);
    r24 = [@[@"emoticonModel", @"giphyMessage"] countByEnumeratingWithState:&local_0x10 objects:&local_0x110 count:16];
    if (!r24) goto label_0x4e425c;

label_0x4e420c: ;
    if ((*v8) == (*v8)) goto label_0x4e421c;
    r25 = DY_SDK_CALL(objc_enumerationMutation, @[@"emoticonModel", @"giphyMessage"]);

label_0x4e421c: ;
    r26 = hook_or_fn_0x4e2fb0(arg0, v8[0]);
    r27 = hook_or_fn_0x4e3fb0(r26, arg1, arg2, arg3);
    if ((0 + 1) < r24) goto label_0x4e4210;
    r28 = [@[@"emoticonModel", @"giphyMessage"] countByEnumeratingWithState:&local_0x10 objects:&local_0x110 count:16];
    if (r28) goto label_0x4e420c;
    if ((*stack_chk_guard) != v8) goto label_0x4e4280;
    return arg0;

label_0x4e4280: ;

label_0x4e401c: ;
label_0x4e4094: ;
label_0x4e4114: ;
label_0x4e4144: ;
label_0x4e4210: ;
label_0x4e425c: ;
    return (DYVal)DYVal();
}

// [0x4e4284..0x4e42fc] // Refs: NSArray, NSString
DYVal hook_or_fn_0x4e4284(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4e42e0;
    r3 = [(id)arg1 length];
    if (!r3) goto label_0x4e42e0;
    r4 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r5 = hook_or_fn_0x4e42fc(arg0, r4, &local_0x0, 1);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4e42f8;
    return arg0;

label_0x4e42f8: ;

label_0x4e42e0: ;
    return (DYVal)DYVal();
}

// [0x4e42fc..0x4e4338]
DYVal hook_or_fn_0x4e42fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 count];
    if (!r1) goto label_0x4e4328;
    r2 = [(id)arg0 containsObject:arg1];
    if ((r2 & 1)) goto label_0x4e4328;
    r3 = [(id)arg0 addObject:arg1];
    return arg0;

label_0x4e4328: ;
    return (DYVal)DYVal();
}

// [0x4e4338..0x4e435c]
DYVal hook_or_fn_0x4e4338(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfd8, arg1, arg2, arg3);
    return DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfd8, arg1, arg2, arg3);
}

// [0x4e435c..0x4e439c]
DYVal hook_or_fn_0x4e435c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfd8, arg1, arg2, arg3);
    *((0x891d38 + (arg0 << 3)) + 0x3d8) = ((0x891d38 + (arg0 << 3))[0x3d8] + 1);
    return DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfd8, arg1, arg2, arg3);
}

// [0x4e439c..0x4e44b0] // Refs: NSDate, NSDateFormatter, NSMutableArray, NSString
DYVal hook_or_fn_0x4e439c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x4e44a4;
    r2 = [NSDateFormatter new];
    r3 = [(id)r2 setDateFormat:@"HH:mm:ss"];
    r4 = [NSDate date];
    r5 = [(id)r2 stringFromDate:r4];
    r6 = [NSString stringWithFormat:@"%@ %@"];
    r7 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfd8, v30, @"%@ %@", arg3);
    if (g_data_0x8916b0) goto label_0x4e4468;
    r8 = [NSMutableArray array];
    g_data_0x8916b0 = r8;
    r9 = [(id)g_data_0x8916b0 addObject:r6];
    r10 = [(id)g_data_0x8916b0 count];
    if (r10 < 41) goto label_0x4e4490;
    r11 = [(id)g_data_0x8916b0 count];
    r12 = [(id)g_data_0x8916b0 removeObjectsInRange:0];

label_0x4e4490: ;
    r13 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfd8);

label_0x4e44a4: ;
    return arg0;

label_0x4e4468: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKMediaSaveHUD

@implementation DKMediaSaveHUD

// [0x4e44b0..0x4e4520]
- (id)initWithScene:(NSInteger)scene windowScene:(id)windowScene onCancel:(id /* block */)onCancel {
    DYVal r1, r2;
    r1 = [super init];
    if (!r1) goto label_0x4e450c;
    *(r1 + 0x8) = scene;
    *(r1 + 16) = /* weak */ windowScene;
    r2 = onCancel.copy;
    *(r1 + 0x18) = r2;
    return r1;

label_0x4e450c: ;
    return (id)DYVal();
}

// [0x4e4520..0x4e45b4]
- (id)glyphForState:(NSInteger)glyphForState {
    DYVal r1, r2, r3;
    DYVal v0, v3;
    if ((glyphForState - 1) >= 3) goto label_0x4e454c;
    goto label_0x4e4568;

label_0x4e454c: ;
    r1 = [@[@"arrow.down", @"photo", @"livephoto", @"photo.on.rectangle.angled", @"square.stack.3d.up", @"face.smiling", @"music.note"] objectAtIndexedSubscript:v0[0x8]];

label_0x4e4568: ;
    r2 = [UIImageSymbolConfiguration configurationWithPointSize:7 weight:v3];
    r3 = [UIImage systemImageNamed:r1 withConfiguration:r2];
    return r3;
}

// [0x4e45b4..0x4e4650]
- (id)contentForState:(NSInteger)contentForState title:(id)title subtitle:(id)subtitle {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v2;
    r1 = [DKPromptContent new];
    r2 = [self glyphForState:contentForState];
    r3 = [(id)r1 setIcon:r2];
    r4 = [(id)r1 setTitle:title];
    r5 = [(id)r1 setSubtitle:subtitle];
    if ((contentForState - 1) hi 2) goto label_0x4e4638;
    goto label_0x4e463c;

label_0x4e4638: ;

label_0x4e463c: ;
    r6 = [(id)r1 setTone:v2];
    return r1;
}

// [0x4e4650..0x4e4754]
- (void)showProgress:(id)showProgress fraction:(double)fraction {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v2, v9;
    if (!(self[0x28] & 1)) goto label_0x4e465c;
    return;

label_0x4e465c: ;
    r1 = [(id)v2 stringByReplacingOccurrencesOfString:@"保存" withString:@"下载"];
    r2 = [(id)v0 contentForState:0 title:r1 subtitle:0];
    r3 = [(id)r2 setProgressMode:1];
    r4 = [(id)r2 setProgress:1];
    if (((v9 + 0xfff0000000000000) < 0x3ff) != 1) goto label_0x4e46fc;
    r5 = [NSString stringWithFormat:@"%d%%"];
    goto label_0x4e4700;

label_0x4e46fc: ;
    r6 = [(id)r2 setProgressText:0];
    if (!((v9 + 0xfff0000000000000) < 0x3ff)) goto label_0x4e4710;

label_0x4e4710: ;
    r7 = [(id)r2 setCardAction:v0[0x18]];
    r8 = hook_or_fn_0x02dd28(r2, *(v0 + 16), @"media_save");
    *(v0 + 0x20) = r8;
    return;

label_0x4e4700: ;
    return;
}

// [0x4e4754..0x4e4838]
- (void)updateProgress:(id)updateProgress fraction:(double)fraction {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0, v2, v9;
    if (!(self[0x28] & 1)) goto label_0x4e4760;
    return;

label_0x4e4760: ;
    r1 = [(id)v2 stringByReplacingOccurrencesOfString:@"保存" withString:@"下载"];
    r2 = [(id)v0 contentForState:0 title:r1 subtitle:0];
    r3 = [(id)r2 setProgressMode:1];
    r4 = [(id)r2 setProgress:1];
    if (((v9 + 0xfff0000000000000) < 0x3ff) != 1) goto label_0x4e47fc;
    r5 = [NSString stringWithFormat:@"%d%%"];
    goto label_0x4e4800;

label_0x4e47fc: ;
    r6 = [(id)r2 setProgressText:0];
    if (!((v9 + 0xfff0000000000000) < 0x3ff)) goto label_0x4e4810;

label_0x4e4810: ;
    r7 = [(id)r2 setCardAction:v0[0x18]];
    r8 = [v0[0x20] update:r2];
    return;

label_0x4e4800: ;
    return;
}

// [0x4e4838..0x4e4928]
- (void)showResult:(NSInteger)showResult title:(id)title subtitle:(id)subtitle {
    DYVal r1, r2, r3, r4, r5, r6;
    if ((self[0x28] & 1)) goto label_0x4e491c;
    *(self + 0x28) = 1;
    *(self + 0x18) = 0;
    r1 = [title stringByReplacingOccurrencesOfString:@"保存" withString:@"下载"];
    if (showResult != 3) goto label_0x4e48bc;
    r2 = subtitle.length;
    if (!r2) goto label_0x4e48bc;
    r3 = [subtitle stringByReplacingOccurrencesOfString:@"保存" withString:@"下载"];
    goto label_0x4e48c0;

label_0x4e48bc: ;
    r4 = [self contentForState:showResult title:r1 subtitle:0];
    if (!self[0x20]) goto label_0x4e48e8;
    r5 = [self[0x20] finish:r4];
    goto label_0x4e4910;
    r6 = hook_or_fn_0x02e570(r4, *(self + 16), @"media_save", r1);
    *(self + 0x20) = r6;

label_0x4e491c: ;
    return;

label_0x4e48c0: ;
label_0x4e48e8: ;
label_0x4e4910: ;
    return;
}

// [0x4e4928..0x4e493c]
- (void)nudge {
    DYVal v0;
    if (!(self[0x28] & 1)) goto label_0x4e4934;
    return;

label_0x4e4934: ;
    [v0[0x20] nudge];
    return;
}

// [0x4e493c..0x4e495c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
