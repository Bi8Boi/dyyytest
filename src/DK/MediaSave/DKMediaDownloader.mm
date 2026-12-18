// ============================================================================
//  DKMediaDownloader.mm
//  Subsystem : DK / MediaSave
//  Hierarchy : DKMediaDownloader : NSObject
//  Layout    : Binary Class @ 0x889c88 | Instance Size: 48 bytes
//  Members   : 5 ivars, 6 properties, 16 methods, 38 helper/hook funcs
//  Pref Keys : DYInsCustomParseEnabled, DYInsFeedMenuHidePage, DYInsMediaSaveAllImages, DYInsMediaSaveCover, DYInsMediaSaveCurrentImage, DYInsMediaSaveMusic, DYInsMediaSaveVideo
//  Class Refs: AVAssetReader, AVAssetReaderTrackOutput, AVAssetWriter, AVAssetWriterInput, AVAssetWriterInputMetadataAdaptor, AVMutableMetadataItem, AVTimedMetadataGroup, AVURLAsset (+28 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4df948..0x4e0014] // Keys: DYInsCustomParseEnabled, DYInsMediaSaveAllImages, DYInsMediaSaveCover, DYInsMediaSaveCurrentImage | Refs: AWEAwemeModel, AWELongPressPanelBaseViewModel, NSArray, NSDictionary
DYVal hook_or_fn_0x4df948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x50, local_0x80, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8, w8;
    r1 = DKPrefBool(@"DYInsMediaSaveVideo", arg1, arg2, v30);
    r2 = DKPrefBool(@"DYInsMediaSaveCurrentImage", arg1, arg2, v30);
    r3 = DKPrefBool(@"DYInsMediaSaveAllImages", arg1, arg2, v30);
    r4 = DKPrefBool(@"DYInsMediaSaveCover", arg1, arg2, v30);
    r5 = DKPrefBool(@"DYInsMediaSaveMusic", arg1, arg2, v30);
    r6 = hook_or_fn_0x3812a4(r5, arg1, arg2, v30);
    if (!r6) goto label_0x4dfa0c;
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = [(id)r7 boolForKey:@"DYInsCustomParseEnabled"];
    if (!r8) goto label_0x4dfa10;
    r9 = hook_or_fn_0x3b06d0(r7, arg1, @"DYInsCustomParseEnabled", v30);
    r10 = [(id)r9 length];
    goto label_0x4dfa10;

label_0x4dfa0c: ;

label_0x4dfa10: ;
    if ((v8 & 1)) goto label_0x4dfa28;
    if (!(0 & 1)) goto label_0x4dfbc8;

label_0x4dfa28: ;
    r11 = [NSArray class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r11);
    if (!(r12 & 1)) goto label_0x4dfbc8;
    r13 = hook_or_fn_0x4e2fb0(arg0, @"awemeModel");
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, DY_SDK_CALL(NSClassFromString, @"AWEAwemeModel"));
    if (!(r14 & 1)) goto label_0x4dfbd8;
    r15 = hook_or_fn_0x4e2fb0(r13, @"currentImageIndex");
    r16 = [NSString stringWithFormat:@"%p|%lu|%@"];
    r17 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bd36, @"%p|%lu|%@");
    r18 = [(id)r17 objectForKeyedSubscript:@"signature"];
    r19 = [(id)r18 isEqualToString:r16];
    if (!r19) goto label_0x4dfbe4;
    r20 = [(id)r17 objectForKeyedSubscript:@"added"];
    r21 = [(id)r20 count];
    if (!r21) goto label_0x4dff88;
    r22 = [(id)r17 objectForKeyedSubscript:@"remove"];
    r23 = [(id)r22 boolValue];
    r24 = hook_or_fn_0x4e0014(arg1, r20, r23);
    goto label_0x4dff90;

label_0x4dfbc8: ;
    goto label_0x4dffd8;
    goto label_0x4dffd4;

label_0x4dfbe4: ;
    r25 = hook_or_fn_0x4e435c(arg2);
    r26 = hook_or_fn_0x4e303c(r13);
    r27 = hook_or_fn_0x4ea7a8(r26);
    r28 = [NSMutableArray array];
    if (&hook_or_fn_0x4e02f8 != 1) goto label_0x4dfcd0;
    r29 = hook_or_fn_0x4eab40(r26);
    if (((r29 == 0) & 1)) goto label_0x4dfcd0;
    r30 = hook_or_fn_0x4eb428(r26);
    r31 = (&hook_or_fn_0x4e02f8)(&local_0x88, r30, 0, 0);
    goto label_0x4dfcd4;

label_0x4dfcd0: ;

label_0x4dfcd4: ;
    if (w8 != 1) goto label_0x4dfd38;
    r32 = hook_or_fn_0x4ea998(r26, 0);
    r33 = [(id)r32 count];
    if (((r33 == 0) & 1)) goto label_0x4dfd38;
    r34 = hook_or_fn_0x4eb46c(r26, 0);
    r35 = (v8)(&local_0x88, r34, 1, 1);

label_0x4dfd38: ;
    if (w8 != 1) goto label_0x4dfd9c;
    r36 = [(id)r26 objectForKeyedSubscript:@"images"];
    r37 = [(id)r36 count];
    if (!(r37 hi 1)) goto label_0x4dfd9c;
    r38 = hook_or_fn_0x4eb570(r26, @"images");
    r39 = (v8)(&local_0x88, r38, 2, 2);

label_0x4dfd9c: ;
    if (w8 != 1) goto label_0x4dfde8;
    r40 = hook_or_fn_0x4ead04(r26);
    if (((r40 == 0) & 1)) goto label_0x4dfde8;
    r41 = (&local_0x88[0x10])(&local_0x88, @"保存封面", 3, 3);

label_0x4dfde8: ;
    if (!r5) goto label_0x4dfe2c;
    r42 = hook_or_fn_0x4eadf4(r26);
    if (((r42 == 0) & 1)) goto label_0x4dfe2c;
    r43 = (&local_0x88[0x10])(&local_0x88, @"下载音频", 4, 4);

label_0x4dfe2c: ;
    if (!w8) goto label_0x4dfed4;
    if (!DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelBaseViewModel")) goto label_0x4dfed4;
    r44 = [DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelBaseViewModel") new];
    r45 = [(id)r44 setAwemeModel:r13];
    r46 = [(id)r44 setActionType:0x1e29];
    r47 = [(id)r44 setDuxIconName:@"ic_link_outlined"];
    r48 = [(id)r44 setDescribeString:@"自定义解析"];
    *&local_0x80 = /* weak */ arg0;
    r49 = [(id)r44 setAction:&local_0x50];
    r50 = [(id)r28 addObject:r44];

label_0x4dfed4: ;
    r51 = [(id)r28 copy];
    r52 = [NSNumber numberWithBool:1];
    r53 = [NSDictionary dictionaryWithObjects:(v29 - 0x88) forKeys:(v29 - 0xa0) count:3];
    r54 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bd36, r53, 1);
    r55 = [(id)r28 count];
    if (!r55) goto label_0x4dff98;
    r56 = hook_or_fn_0x4e0014(arg1, r28, 1, 1);
    goto label_0x4dffa0;
    goto label_0x4dffc8;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4dfff4;
    return arg1;

label_0x4dfff4: ;
    goto label_0x4dfffc;

label_0x4dfffc: ;
    goto label_0x4e0010;
    r57 = __Unwind_Resume(&local_0x80);

label_0x4dfbd8: ;
label_0x4dff88: ;
label_0x4dff90: ;
label_0x4dff98: ;
label_0x4dffa0: ;
label_0x4dffc8: ;
label_0x4dffd4: ;
label_0x4dffd8: ;
label_0x4e0010: ;
    return (DYVal)DYVal();
}

// [0x4e0014..0x4e02f8] // Refs: NSArray, NSIndexSet
DYVal hook_or_fn_0x4e0014(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v0, v2, v3, v30;
    r1 = [(id)arg0 count];
    if (0 >= r1) goto label_0x4e0114;
    r2 = [(id)arg0 objectAtIndexedSubscript:0];
    r3 = hook_or_fn_0x4e2fb0(r2, @"groupArr", 0, v30);
    r4 = [NSArray class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, 0, v30);
    if (!(r5 & 1)) goto label_0x4e0108;
    r6 = [(id)r3 count];
    if (0 >= r6) goto label_0x4e00fc;
    r7 = [(id)r3 objectAtIndexedSubscript:0];
    r8 = hook_or_fn_0x4e0830(r7, r4, 0, v30);
    goto label_0x4e00a4;

label_0x4e00fc: ;
    goto label_0x4e0054;
    r9 = [(id)arg0 mutableCopy];
    if (((((-1 != 0) ? 0 : -1) >> 63) & 1)) goto label_0x4e01e0;
    r10 = [(id)arg0 objectAtIndexedSubscript:((-1 != 0) ? 0 : -1)];
    r11 = hook_or_fn_0x4e2fb0(r10, @"groupArr", ((-1 != 0) ? 0 : -1));
    r12 = [(id)r11 mutableCopy];
    if (!arg2) goto label_0x4e0164;
    r13 = [(id)r12 removeObjectAtIndex:((-1 != 0) ? 0 : -1)];

label_0x4e0164: ;
    r14 = [(id)arg1 count];
    r15 = [NSIndexSet indexSetWithIndexesInRange:(((-1 != 0) ? 0 : -1) + r11)];
    r16 = [(id)r12 insertObjects:arg1 atIndexes:r15];
    r17 = [(id)arg0 objectAtIndexedSubscript:((-1 != 0) ? 0 : -1)];
    r18 = hook_or_fn_0x4e0888(r17, r12, ((-1 != 0) ? 0 : -1), r15);
    if (!r18) goto label_0x4e02c8;
    goto label_0x4e025c;

label_0x4e01e0: ;
    if (((r11 >> 63) & 1)) goto label_0x4e0264;
    r19 = [(id)v0 objectAtIndexedSubscript:r11];
    r20 = hook_or_fn_0x4e2fb0(r19, @"groupArr", r11);
    r21 = [(id)r20 mutableCopy];
    r22 = [(id)r21 addObjectsFromArray:arg1];
    r23 = [(id)arg0 objectAtIndexedSubscript:r11];
    r24 = hook_or_fn_0x4e0888(r23, r21, r11);
    if (!r24) goto label_0x4e02c8;

label_0x4e025c: ;
    r25 = [(id)v0 setObject:v2 atIndexedSubscript:v3];
    goto label_0x4e02c8;

label_0x4e0264: ;
    r26 = [(id)v0 lastObject];
    r27 = hook_or_fn_0x4e2fb0(r26, @"groupArr");
    r28 = hook_or_fn_0x4e0888(r26, arg1);
    if (!r28) goto label_0x4e02c4;
    r29 = [r23[0xc48] class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r29);
    if (!(r30 & 1)) goto label_0x4e02c0;
    r31 = [(id)r27 count];
    if (!r31) goto label_0x4e02e4;
    r32 = [(id)r9 addObject:r28];
    return r9;
    r33 = [(id)r9 count];
    r34 = [(id)r9 setObject:r28 atIndexedSubscript:(r33 - 1)];
    goto label_0x4e02c4;

label_0x4e0054: ;
label_0x4e00a4: ;
label_0x4e0108: ;
label_0x4e0114: ;
label_0x4e02c0: ;
label_0x4e02c4: ;
label_0x4e02c8: ;
label_0x4e02e4: ;
    return (DYVal)DYVal();
}

// [0x4e02f8..0x4e0428] // Refs: AWELongPressPanelBaseViewModel
DYVal hook_or_fn_0x4e02f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x48, local_0x8;
    DYVal v21, v22;
    if (!DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelBaseViewModel")) goto label_0x4e03ec;
    r1 = [DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelBaseViewModel") new];
    r2 = [(id)r1 setAwemeModel:v21];
    r3 = [(id)r1 setActionType:(arg2 + 0x1e15)];
    r4 = [(id)r1 setDuxIconName:@"ic_boxarrowdownhigh_outlined"];
    r5 = [(id)r1 setDescribeString:arg1];
    r6 = [@"长按面板·" stringByAppendingString:arg1];
    *&local_0x48 = /* weak */ v22;
    r7 = [(id)r1 setAction:&local_0x8];
    goto label_0x4e03f0;

label_0x4e03ec: ;
    if (!0) goto label_0x4e0408;
    r8 = [arg0[0x30] addObject:0];
    return arg1;
    r9 = __Unwind_Resume(arg1, 0);

label_0x4e03f0: ;
label_0x4e0408: ;
    return (DYVal)DYVal();
}

// [0x4e0428..0x4e056c] // Refs: AWELongPressPanelManager
DYVal hook_or_fn_0x4e0428(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x28;
    DYVal v0, v29;
    r1 = hook_or_fn_0x031004(*(arg0 + 0x28), arg1, arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelManager"), @selector(shareInstance), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4e04d8;
    r3 = [DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelManager") shareInstance];
    goto label_0x4e04dc;

label_0x4e04d8: ;

label_0x4e04dc: ;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(dismissWithAnimation:completion:));
    if (!(r4 & 1)) goto label_0x4e0520;
    r5 = [0 dismissWithAnimation:1 completion:&local_0x0];
    r6 = DY_SDK_CALL(dispatch_time, 0, 0x1ad27480, 1, &local_0x0);
    r7 = DY_SDK_CALL(dispatch_after, r6, dispatch_main_q, &local_0x28, &local_0x0);
    r8 = __Block_object_dispose((v29 - 0x50), 8, &local_0x28, &local_0x0);
    return r1;
    goto label_0x4e0560;

label_0x4e0560: ;
    r9 = __Block_object_dispose((v29 - 0x50), 8);
    r10 = __Unwind_Resume(v0, 8);

label_0x4e0520: ;
    return (DYVal)DYVal();
}

// [0x4e056c..0x4e0598]
DYVal hook_or_fn_0x4e056c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v30, v8;
    if (!(arg0[0x30][0x8][0x18] & 1)) goto label_0x4e0580;
    return arg0;

label_0x4e0580: ;
    *(v8 + 0x18) = 1;
    return hook_or_fn_0x3b0784(v8, v30);
}

// [0x4e0598..0x4e059c]
DYVal hook_or_fn_0x4e0598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, arg0[0x20], arg2, arg3);
}

// [0x4e059c..0x4e0720] // Refs: AWELongPressPanelManager
DYVal hook_or_fn_0x4e059c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x28, local_0x70;
    DYVal v0, v30;
    r1 = hook_or_fn_0x031004(*(arg0 + 0x30), v30, arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelManager"), @selector(shareInstance), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4e067c;
    r3 = [DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelManager") shareInstance];
    goto label_0x4e0680;

label_0x4e067c: ;

label_0x4e0680: ;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, @selector(dismissWithAnimation:completion:));
    if (!(r4 & 1)) goto label_0x4e06c4;
    r5 = [0 dismissWithAnimation:1 completion:&local_0x0];
    r6 = DY_SDK_CALL(dispatch_time, 0, 0x23c34600, 1, &local_0x0);
    r7 = DY_SDK_CALL(dispatch_after, r6, dispatch_main_q, &local_0x28, &local_0x0);
    r8 = __Block_object_dispose(&local_0x70, 8, &local_0x28, &local_0x0);
    return *(arg0 + 0x30);
    goto label_0x4e0710;

label_0x4e0710: ;
    r9 = __Block_object_dispose(&local_0x70, 8);
    r10 = __Unwind_Resume(v0, 8);

label_0x4e06c4: ;
    return (DYVal)DYVal();
}

// [0x4e0720..0x4e082c] // Refs: NSArray
DYVal hook_or_fn_0x4e0720(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal stack_chk_guard, v0;
    if ((arg0[0x38][0x8][0x18] & 1)) goto label_0x4e0818;
    *(arg0[0x38][0x8] + 0x18) = 1;
    r1 = hook_or_fn_0x4e303c(arg0[0x20], arg1, arg2, arg3);
    if (arg0[0x40] hi 4) goto label_0x4e07e8;
    return ((0x4e077c + (0x5c2412[arg0[0x40]] << 2)))(r1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4eab40(r1, arg1, arg2, arg3);
    goto label_0x4e07bc;
    r3 = hook_or_fn_0x4eadf4(r1, arg1, arg2, arg3);
    goto label_0x4e07bc;
    goto label_0x4e07f4;
    r4 = hook_or_fn_0x4ead04(r1, 1, arg2, arg3);

label_0x4e07bc: ;
    if (!v0) goto label_0x4e07e8;
    r5 = [NSArray arrayWithObjects:&local_0x0 count:1];
    goto label_0x4e0804;
    goto label_0x4e0804;

label_0x4e07f4: ;
    r6 = hook_or_fn_0x4ea998();
    r7 = hook_or_fn_0x4e972c(r6);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4e0828;
    return r6;

label_0x4e0828: ;

label_0x4e07e8: ;
label_0x4e0804: ;
label_0x4e0818: ;
    return (DYVal)DYVal();
}

// [0x4e082c..0x4e0830]
DYVal hook_or_fn_0x4e082c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, arg0[0x20], arg2, arg3);
}

// [0x4e0830..0x4e0888]
DYVal hook_or_fn_0x4e0830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4e2fb0(arg0, @"actionType", arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, @selector(unsignedLongLongValue), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4e0874;
    r3 = [(id)r1 unsignedLongLongValue];
    goto label_0x4e0878;

label_0x4e0874: ;
    return 0;

label_0x4e0878: ;
    return (DYVal)DYVal();
}

// [0x4e0888..0x4e096c] // Refs: AWELongPressPanelViewGroupModel
DYVal hook_or_fn_0x4e0888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    if (!DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelViewGroupModel")) goto label_0x4e0954;
    r1 = [DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelViewGroupModel") new];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWELongPressPanelViewGroupModel"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4e0948;
    r3 = [(id)arg0 groupType];
    r4 = [(id)r1 setGroupType:r3];
    r5 = [(id)arg0 isModern];
    r6 = [(id)r1 setIsModern:r5];
    r7 = [(id)arg0 cellHeight];
    r8 = [(id)r1 setCellHeight:r7];
    r9 = [(id)arg0 hasMore];
    r10 = [(id)r1 setHasMore:r9];
    r11 = [(id)arg0 numberOfRowsInSection];
    r12 = [(id)arg0 groupArr];
    r13 = [(id)r12 count];
    if (r11 != r13) goto label_0x4e0938;
    r14 = [(id)arg1 count];
    r15 = [(id)r1 setNumberOfRowsInSection:r14];
    r16 = [(id)r1 setGroupArr:arg1];
    goto label_0x4e0958;

label_0x4e0954: ;
    return 0;

label_0x4e0938: ;
label_0x4e0948: ;
label_0x4e0958: ;
    return (DYVal)DYVal();
}

// [0x4e096c..0x4e0980] // GlobalBlock struct @ 0x750af8 | Keys: DYInsMediaSaveMusic
DYVal __global_block_invoke_0x4e096c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsMediaSaveMusic", @"下载音频", 0, arg3);
}

// [0x4e0980..0x4e0a0c] // GlobalBlock struct @ 0x750a98 | Keys: DYInsFeedMenuHidePage | Refs: NSString
DYVal __global_block_invoke_0x4e0980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4d9ea0(0, arg1, arg2, arg3);
    if (r1 < 1) goto label_0x4e09cc;
    r2 = [NSString stringWithFormat:@"已屏蔽 %ld 项"];
    goto label_0x4e09d4;

label_0x4e09cc: ;

label_0x4e09d4: ;
    r3 = hook_or_fn_0x4c2740(@"DYInsFeedMenuHidePage", @"长按菜单项屏蔽", @"", __global_block_0x4e0a0c);
    return r3;
}

// [0x4e0a0c..0x4e0bb4] // GlobalBlock struct @ 0x750ad8 | Refs: DAITheme, NSMutableArray
DYVal __global_block_invoke_0x4e0a0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8, v9;
    r1 = hook_or_fn_0x4d9a58(0, arg1, arg2, arg3);
    r2 = [(id)r1 count];
    if (!r2) goto label_0x4e0b64;
    r3 = [(id)r1 count];
    r4 = [NSMutableArray arrayWithCapacity:r3];
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r5) goto label_0x4e0b3c;
    if (@selector(iconOnlyMode) == @selector(iconOnlyMode)) goto label_0x4e0a9c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r1, arg1, &local_0x20, &local_0x60);

label_0x4e0a9c: ;
    r7 = [v8[0] objectForKeyedSubscript:@"id"];
    r8 = [v8[0] objectForKeyedSubscript:@"title"];
    r9 = [(id)r7 length];
    if (!r9) goto label_0x4e0b18;
    r10 = hook_or_fn_0x4d9e24(0, r7, @"title");
    r11 = DKMakeSwitchSettingItem(r10, ((r8 == 0) ? r7 : r8), 0);
    r12 = [(id)r4 addObject:r11];
    if ((0 + 1) < r5) goto label_0x4e0a90;
    r13 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r13) goto label_0x4e0a8c;
    r14 = hook_or_fn_0x4c51d4(@selector(iconOnlyMode), @"长按菜单项屏蔽", @"勾选即隐藏对应原生菜单项", r1);
    goto label_0x4e0b98;

label_0x4e0b64: ;
    if (!@selector(iconOnlyMode)) goto label_0x4e0b98;
    r15 = [DAITheme presentInsDialogFromViewController:@selector(iconOnlyMode) symbolName:@"hand.tap" title:@"长按菜单项屏蔽" message:@"请先在视频页面长按呼出一次菜单，插件会自动收录所有原生菜单项供你逐项屏蔽。" primaryButtonTitle:@"好" secondaryButtonTitle:0 onPrimary:@selector(iconOnlyMode) onSecondary:v9];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4e0bb0;
    return @selector(iconOnlyMode);

label_0x4e0bb0: ;

label_0x4e0a8c: ;
label_0x4e0a90: ;
label_0x4e0b18: ;
label_0x4e0b3c: ;
label_0x4e0b98: ;
    return (DYVal)DYVal();
}

// [0x4e0bb4..0x4e0bc8] // GlobalBlock struct @ 0x750a78 | Keys: DYInsMediaSaveCover
DYVal __global_block_invoke_0x4e0bb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsMediaSaveCover", @"下载封面", 0, arg3);
}

// [0x4e0bc8..0x4e0bdc] // GlobalBlock struct @ 0x750a58 | Keys: DYInsMediaSaveAllImages
DYVal __global_block_invoke_0x4e0bc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsMediaSaveAllImages", @"下载全部图片", 0, arg3);
}

// [0x4e0bdc..0x4e0bf8] // GlobalBlock struct @ 0x750a38 | Keys: DYInsMediaSaveCurrentImage
DYVal __global_block_invoke_0x4e0bdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsMediaSaveCurrentImage", @"下载当前图片", @"长按图文出现「下载当前图片」，无水印下载正在看的这一项：图片存原图，实况存为实况，混排视频存为视频。开启后移除原生「保存至相册」。", arg3);
}

// [0x4e0bf8..0x4e0c14] // GlobalBlock struct @ 0x750a18 | Keys: DYInsMediaSaveVideo
DYVal __global_block_invoke_0x4e0bf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsMediaSaveVideo", @"下载视频", @"长按视频出现「下载视频」，无水印下载高清播放源（HEVC 或 H.264）；视频形式的实况存为实况。开启后移除原生「保存至相册」，作者禁止下载的作品同样可下载。", arg3);
}

// [0x4e1218..0x4e1250]
DYVal hook_or_fn_0x4e1218(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v5, v6, v8, v9;
    r1 = [(id)v8 attempt:arg2 candidate:arg3 url:(v9 + 1) accept:v5 validate:v6 lastError:arg1 completion:v8];
    return r1;
}

// [0x4e1250..0x4e1424] // Refs: NSFileManager, NSHTTPURLResponse, NSString
DYVal hook_or_fn_0x4e1250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x10;
    if (!*(arg0 + 0x50)) goto label_0x4e140c;
    r1 = [NSHTTPURLResponse class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4e12a0;
    r3 = [(id)arg2 statusCode];
    goto label_0x4e12a4;

label_0x4e12a0: ;

label_0x4e12a4: ;
    r4 = [(id)*(arg0 + 0x50) cancelled];
    if (!(r4 & 1)) goto label_0x4e12bc;
    goto label_0x4e1354;

label_0x4e12bc: ;
    if (!arg3) goto label_0x4e12e8;
    r5 = [(id)arg3 localizedDescription];
    goto label_0x4e1354;

label_0x4e12e8: ;
    if ((((r5 == 0) ? @"下载失败" : r5) - 0x12c) hi -0x65) goto label_0x4e131c;
    r6 = [NSString stringWithFormat:@"HTTP %ld"];
    goto label_0x4e1354;

label_0x4e131c: ;
    r7 = [NSFileManager defaultManager];
    r8 = [(id)r7 moveItemAtURL:arg1 toURL:arg0[0x20] error:0];

label_0x4e1354: ;
    r9 = [(id)*(arg0 + 0x50) queue];
    r10 = DY_SDK_CALL(dispatch_async, r9, &local_0x10);
    return arg1;

label_0x4e140c: ;
    return (DYVal)DYVal();
}

// [0x4e1424..0x4e1454]
DYVal hook_or_fn_0x4e1424(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x48), arg1[0x48], 7, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x50), (arg1 + 0x50), 7, arg3);
}

// [0x4e1454..0x4e1714] // Refs: NSFileHandle, NSFileManager
DYVal hook_or_fn_0x4e1454(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x8;
    DYVal v0;
    r1 = [arg0[0x20] cancelled];
    if (!r1) goto label_0x4e14a4;
    return (arg0[0x48][0x10])(arg0[0x48], 0, 0, 0);

label_0x4e14a4: ;
    if (arg0[0x28]) goto label_0x4e16c4;
    r2 = [arg0[0x30] getResourceValue:&local_0x8 forKey:(*NSURLFileSizeKey) error:0];
    r3 = [0 longLongValue];
    if (r3 < 1) goto label_0x4e1504;
    r4 = hook_or_fn_0x4e1714(arg0[0x30], &local_0x8, (*NSURLFileSizeKey));
    if ((r4 - 1) >= 6) goto label_0x4e150c;
    goto label_0x4e1618;

label_0x4e1504: ;
    goto label_0x4e166c;

label_0x4e150c: ;
    r5 = [NSFileHandle fileHandleForReadingFromURL:arg0[0x30] error:0];
    r6 = [(id)r5 readDataOfLength:12];
    r7 = [(id)r5 closeFile];
    r8 = [(id)r6 length];
    if (r8 >= 12) goto label_0x4e1554;

label_0x4e154c: ;
    goto label_0x4e1610;
    r9 = [(id)r6 bytes];
    if (r9[0x4] == 0x70797466) goto label_0x4e15ac;
    r10 = DY_SDK_CALL(memcmp, r9, "ID3", 3);
    if (!r10) goto label_0x4e15a0;
    if ((*r9) != 0xff) goto label_0x4e154c;
    if (r9[0x1] < 0xe0) goto label_0x4e154c;

label_0x4e15a0: ;
    goto label_0x4e1610;

label_0x4e15ac: ;
    r11 = hook_or_fn_0x4e1a20(0x78a2f0);
    r12 = [(id)r11 isEqualToString:@"M4A "];
    if ((r12 & 1)) goto label_0x4e15e0;
    r13 = [(id)r11 isEqualToString:@"M4B "];
    if (!(r13 & 1)) goto label_0x4e15ec;

label_0x4e15e0: ;
    goto label_0x4e160c;

label_0x4e15ec: ;
    r14 = [(id)r11 isEqualToString:@"qt  "];
    if (!((r14 != 0) ? @"mov" : @"mp4")) goto label_0x4e166c;
    r15 = [arg0[0x30] URLByAppendingPathExtension:((r14 != 0) ? @"mov" : @"mp4")];
    if (!r15) goto label_0x4e1670;
    r16 = [NSFileManager defaultManager];
    r17 = [(id)r16 moveItemAtURL:arg0[0x30] toURL:r15 error:0];
    if (!r17) goto label_0x4e1670;
    goto label_0x4e1670;

label_0x4e166c: ;
    r18 = [0 longLongValue];
    if (r18 < 1) goto label_0x4e16a0;
    if (!arg0[0x50]) goto label_0x4e16ac;
    r19 = (arg0[0x50][0x10])(arg0[0x50], r15);
    goto label_0x4e16b4;

label_0x4e16a0: ;
    goto label_0x4e16b0;

label_0x4e16ac: ;
    if (!0) goto label_0x4e1700;

label_0x4e16c4: ;
    r20 = [NSFileManager defaultManager];
    r21 = [(id)r20 removeItemAtURL:r15 error:0];
    r22 = (arg0[0x58][0x10])(arg0[0x58], 0, r15, 0);
    return 0;

label_0x4e1700: ;
    return (v0[0x10])(r15, arg0[0x38]);
    goto label_0x4e16f0;

label_0x4e1554: ;
label_0x4e160c: ;
label_0x4e1610: ;
label_0x4e1618: ;
label_0x4e1670: ;
label_0x4e16b0: ;
label_0x4e16b4: ;
label_0x4e16f0: ;
    return (DYVal)DYVal();
}

// [0x4e1714..0x4e1a20] // Refs: NSFileHandle, NSMutableArray, NSSet
DYVal hook_or_fn_0x4e1714(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v22, v8;
    r1 = [NSFileHandle fileHandleForReadingFromURL:arg0 error:0];
    r2 = [(id)r1 readDataOfLength:256];
    r3 = [(id)r1 closeFile];
    r4 = [(id)r2 length];
    if (r4 < 12) goto label_0x4e183c;
    r5 = [(id)r2 bytes];
    if ((*r5) == 0x47) goto label_0x4e17e0;
    if ((*r5) == 0x89) goto label_0x4e17b4;
    if ((*r5) != 0xff) goto label_0x4e1800;
    if (r5[0x1] != 0xd8) goto label_0x4e1800;
    if (r5[0x2] != 0xff) goto label_0x4e1800;
    goto label_0x4e1840;

label_0x4e17b4: ;
    if (r5[0x1] != 0x50) goto label_0x4e1800;
    if (r5[0x2] != 0x4e) goto label_0x4e1800;
    if (r5[0x3] != 0x47) goto label_0x4e1800;
    goto label_0x4e1840;

label_0x4e17e0: ;
    if (r5[0x1] != 0x49) goto label_0x4e1800;
    if (r5[0x2] != 0x46) goto label_0x4e1800;
    goto label_0x4e1840;

label_0x4e1800: ;
    if ((*r5) != 0x46464952) goto label_0x4e1828;
    if (r5[0x8] == 0x50424557) goto label_0x4e1960;

label_0x4e1828: ;
    if (r5[0x4] == 0x70797466) goto label_0x4e1860;

label_0x4e183c: ;
    if ((*stack_chk_guard) != v8) goto label_0x4e1a1c;
    return 0;

label_0x4e1860: ;
    r6 = [(id)r2 length];
    r7 = hook_or_fn_0x4e1a20((r5 + 8));
    r8 = [NSMutableArray arrayWithObject:r7];
    if (20 hi ((v22 < r6) ? v22 : r6)) goto label_0x4e18e8;
    r9 = hook_or_fn_0x4e1a20((r5 + 16), r7);
    r10 = [(id)r8 addObject:r9];
    goto label_0x4e18bc;

label_0x4e18e8: ;
    r11 = [(id)r8 containsObject:@"vvic"];
    if (!(r11 & 1)) goto label_0x4e1900;
    goto label_0x4e1a14;

label_0x4e1900: ;
    r12 = [NSSet setWithArray:@[@"heic", @"heix", @"hevc", @"hevx", @"heim", @"heis", @"mif1", @"msf1", @"avif"]];
    r13 = [NSSet setWithArray:@[@"isom", @"iso2", @"iso4", @"iso5", @"iso6", @"mp41", @"mp42", @"avc1", @"qt  ", @"M4V ", @"dash", @"3gp4", /* +1 more */]];
    r14 = [(id)r8 firstObject];
    r15 = [(id)r12 containsObject:r14];
    if (!(r15 & 1)) goto label_0x4e1968;
    goto label_0x4e1a0c;

label_0x4e1960: ;
    goto label_0x4e1840;

label_0x4e1968: ;
    r16 = [(id)r8 firstObject];
    r17 = [(id)r13 containsObject:r16];
    if (!(r17 & 1)) goto label_0x4e1990;
    goto label_0x4e1a0c;
    r18 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r18) goto label_0x4e19f8;

label_0x4e19ac: ;
    if ((*v8) == (*v8)) goto label_0x4e19bc;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x4e19bc: ;
    r20 = [(id)r12 containsObject:v8[0]];
    if ((r20 & 1)) goto label_0x4e1a04;
    r21 = [(id)r13 containsObject:v8[0]];
    if ((r21 & 1)) goto label_0x4e1a00;
    if ((0 + 1) < r18) goto label_0x4e19b0;
    r22 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r22) goto label_0x4e19ac;
    goto label_0x4e1a04;

label_0x4e19f8: ;
    goto label_0x4e1a08;

label_0x4e1a00: ;

label_0x4e1a04: ;
    goto label_0x4e1840;

label_0x4e1a1c: ;

label_0x4e1840: ;
label_0x4e18bc: ;
label_0x4e1990: ;
label_0x4e19b0: ;
label_0x4e1a08: ;
label_0x4e1a0c: ;
label_0x4e1a14: ;
    return (DYVal)DYVal();
}

// [0x4e1a20..0x4e1a6c] // Refs: NSString
DYVal hook_or_fn_0x4e1a20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [[NSString alloc] initWithBytes:arg0 length:4 encoding:1];
    return ((r1 == 0) ? @"" : r1);
}

// [0x4e1a6c..0x4e1ad0] // Refs: NSData
DYVal hook_or_fn_0x4e1a6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [NSData dataWithContentsOfURL:arg0 options:1 error:0];
    r2 = hook_or_fn_0x4e1ad0(r1, arg1, arg0, 1);
    if (!r2) goto label_0x4e1ac0;
    r3 = DY_SDK_CALL(CGImageSourceCreateWithData, r1, 0, arg0, 1);
    r4 = hook_or_fn_0x4e1c18(r3, r2, arg0, 1);
    if (!r3) goto label_0x4e1ac0;
    r5 = DY_SDK_CALL(CFRelease, r3, r2, arg0, 1);
    return r4;

label_0x4e1ac0: ;
    return (DYVal)DYVal();
}

// [0x4e1ad0..0x4e1c18]
DYVal hook_or_fn_0x4e1ad0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v10, v11, v12;
    r1 = [(id)arg0 bytes];
    r2 = [(id)arg0 length];
    if (r2 < 13) goto label_0x4e1bf0;
    r3 = DY_SDK_CALL(memcmp, r1, "GIF87a", 6, arg3);
    if (!r3) goto label_0x4e1b24;
    r4 = DY_SDK_CALL(memcmp, r1, "GIF89a", 6, arg3);
    if (r4) goto label_0x4e1bf0;

label_0x4e1b24: ;
    if (((r1[0xa] >> 31) & 1)) goto label_0x4e1b34;
    goto label_0x4e1b4c;

label_0x4e1b34: ;

label_0x4e1b4c: ;

label_0x4e1b58: ;
    if (v11 >= r2) goto label_0x4e1bf0;
    if ((*(r1 + v11)) == 33) goto label_0x4e1bc0;
    if ((*(r1 + v11)) != 44) goto label_0x4e1c04;
    if ((r2 - (v11 + 1)) < 9) goto label_0x4e1bf0;
    if (((((r1 + v11) > -1) ? v10 : (((r1 + v11)[0x9] + 1) + 9)) + (v11 + 1)) >= r2) goto label_0x4e1bf0;
    goto label_0x4e1bcc;

label_0x4e1bc0: ;
    if (r2 ls v12) goto label_0x4e1bf0;

label_0x4e1bcc: ;
    if (v12 >= r2) goto label_0x4e1bf0;
    if (!r1[v12]) goto label_0x4e1b58;
    if ((r2 - (v12 + 1)) >= r1[v12]) goto label_0x4e1bcc;

label_0x4e1bf0: ;
    return 0;

label_0x4e1c04: ;
    goto label_0x4e1bf4;

label_0x4e1bf4: ;
    return (DYVal)DYVal();
}

// [0x4e1c18..0x4e1d58] // Refs: NSDictionary
DYVal hook_or_fn_0x4e1c18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x4e1d20;
    r1 = DY_SDK_CALL(CGImageSourceGetType, arg0, arg1, v30, arg3);
    if (!r1) goto label_0x4e1d20;
    r2 = DY_SDK_CALL(CGImageSourceGetType, arg0, arg1, v30, arg3);
    r3 = [(*UTTypeGIF) identifier];
    r4 = DY_SDK_CALL(CFEqual, r2, r3, v30, arg3);
    if (!r4) goto label_0x4e1d1c;
    r5 = DY_SDK_CALL(CGImageSourceGetStatus, arg0, r3, v30, arg3);
    if (r5) goto label_0x4e1d20;
    r6 = DY_SDK_CALL(CGImageSourceGetCount, arg0, r3, v30, arg3);
    if (r6 != arg1) goto label_0x4e1d20;
    r7 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];

label_0x4e1cc8: ;
    if (arg1 == v8) goto label_0x4e1d40;
    r8 = DY_SDK_CALL(CGImageSourceCreateImageAtIndex, arg0, v8, r7);
    if (!r8) goto label_0x4e1d44;
    r9 = DY_SDK_CALL(CGImageGetWidth, r8, v8, r7);
    if (!r9) goto label_0x4e1d38;
    r10 = DY_SDK_CALL(CGImageGetHeight, r8, v8, r7);
    if (!r10) goto label_0x4e1d38;
    r11 = DY_SDK_CALL(CGImageSourceGetStatusAtIndex, arg0, v8, r7);
    r12 = DY_SDK_CALL(CGImageRelease, r8, v8, r7);
    if (!r11) goto label_0x4e1cc8;
    goto label_0x4e1d44;

label_0x4e1d20: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4e1d54;
    return 0;
    r13 = DY_SDK_CALL(CGImageRelease, r8);
    goto label_0x4e1d44;

label_0x4e1d40: ;

label_0x4e1d44: ;
    goto label_0x4e1d24;

label_0x4e1d54: ;

label_0x4e1d1c: ;
label_0x4e1d24: ;
label_0x4e1d38: ;
    return (DYVal)DYVal();
}

// [0x4e1d58..0x4e1d70]
DYVal hook_or_fn_0x4e1d58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], ((arg1 - 3) < 2), arg0[0x20][0x10], arg3);
}

// [0x4e1d70..0x4e1db8]
DYVal hook_or_fn_0x4e1d70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x4e1df4(&local_0x8, arg1, arg2, arg3);
    return arg0;
}

// [0x4e1db8..0x4e1df4] // Refs: PHAssetCreationRequest
DYVal hook_or_fn_0x4e1db8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [PHAssetCreationRequest creationRequestForAsset];
    r2 = [(id)r1 addResourceWithType:2 fileURL:arg0[0x20] options:0];
    return r1;
}

// [0x4e1df4..0x4e1e70] // Refs: PHPhotoLibrary
DYVal hook_or_fn_0x4e1df4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = [PHPhotoLibrary sharedPhotoLibrary];
    r2 = [(id)r1 performChanges:arg0 completionHandler:&local_0x8];
    return arg1;
}

// [0x4e1e70..0x4e1ed8]
DYVal hook_or_fn_0x4e1e70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!(arg1 & 1)) goto label_0x4e1e98;
    goto label_0x4e1ebc;

label_0x4e1e98: ;
    r1 = [(id)arg2 localizedDescription];
    r2 = (arg0[0x20][0x10])(arg0[0x20], ((r1 == 0) ? @"写入相册失败" : r1));
    if ((arg1 & 1)) goto label_0x4e1ecc;

label_0x4e1ecc: ;
    return arg2;

label_0x4e1ebc: ;
    return (DYVal)DYVal();
}

// [0x4e1ed8..0x4e1f44] // Refs: PHAssetCreationRequest, PHAssetResourceCreationOptions
DYVal hook_or_fn_0x4e1ed8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [PHAssetResourceCreationOptions new];
    r2 = [arg0[0x20] length];
    if (!r2) goto label_0x4e1f0c;
    r3 = [(id)r1 setUniformTypeIdentifier:arg0[0x20]];

label_0x4e1f0c: ;
    r4 = [PHAssetCreationRequest creationRequestForAsset];
    r5 = [(id)r4 addResourceWithType:1 data:arg0[0x28] options:r1];
    return r1;
}

// [0x4e1f44..0x4e1f90] // Refs: PHAssetCreationRequest
DYVal hook_or_fn_0x4e1f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [PHAssetCreationRequest creationRequestForAsset];
    r2 = [(id)r1 addResourceWithType:1 fileURL:arg0[0x20] options:0];
    r3 = [(id)r1 addResourceWithType:9 fileURL:arg0[0x28] options:0];
    return r1;
}

// [0x4e1f90..0x4e2020]
DYVal hook_or_fn_0x4e1f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [arg0[0x20] status];
    if (r1 != 3) goto label_0x4e1fc4;
    goto label_0x4e1ff8;

label_0x4e1fc4: ;
    r2 = [arg0[0x20] error];
    r3 = [(id)r2 localizedDescription];
    r4 = (arg0[0x30][0x10])(arg0[0x30], 0, ((r3 == 0) ? @"合成失败" : r3));
    if (r1 != 3) goto label_0x4e2010;
    return r4;
    return r2;

label_0x4e1ff8: ;
label_0x4e2010: ;
    return (DYVal)DYVal();
}

// [0x4e2020..0x4e224c] // Refs: NSArray, UIActivityViewController, UIApplication
DYVal hook_or_fn_0x4e2020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x30, local_0x8;
    DYVal stack_chk_guard, v0, v30;
    if (!arg1) goto label_0x4e2104;
    r1 = [(id)arg1 activationState];
    if (r1) goto label_0x4e2104;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 connectedScenes];
    r4 = [(id)r3 containsObject:arg1];
    if (!(r4 & 1)) goto label_0x4e2104;
    r5 = hook_or_fn_0x02fa7c(arg1, arg1, arg1, v30);
    r6 = [(id)r5 rootViewController];

label_0x4e20b0: ;
    r7 = [(id)v0 presentedViewController];
    if (!r7) goto label_0x4e2124;
    r8 = [(id)v0 presentedViewController];
    r9 = [(id)r8 isBeingDismissed];
    if ((r9 & 1)) goto label_0x4e2124;
    r10 = [(id)v0 presentedViewController];
    goto label_0x4e20b0;
    return (arg2[0x10])(arg2, r5);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4e2248;
    return arg0;
    if (!v0) goto label_0x4e223c;
    r11 = [NSArray arrayWithObjects:&local_0x30 count:1];
    r12 = [[UIActivityViewController alloc] initWithActivityItems:r11 applicationActivities:0];
    r13 = [(id)r12 setCompletionWithItemsHandler:&local_0x8];
    r14 = [(id)v0 view];
    r15 = [(id)r12 popoverPresentationController];
    r16 = [(id)r15 setSourceView:r14];
    r17 = [(id)v0 view];
    r18 = [(id)r17 bounds];
    r19 = DY_SDK_CALL(CGRectGetMidX, r18, r5, r14, 0);
    r20 = [(id)v0 view];
    r21 = [(id)r20 bounds];
    r22 = DY_SDK_CALL(CGRectGetMidY, r21, r5, r14, 0);
    r23 = [(id)r12 popoverPresentationController];
    r24 = [(id)r23 setSourceRect:r14];
    r25 = [(id)v0 presentViewController:r12 animated:1 completion:0];
    goto label_0x4e2240;
    return (arg2[0x10])(arg2, r5, r12, 1);
    goto label_0x4e2108;

label_0x4e2248: ;

label_0x4e2104: ;
label_0x4e2108: ;
label_0x4e2124: ;
label_0x4e223c: ;
label_0x4e2240: ;
    return (DYVal)DYVal();
}

// [0x4e224c..0x4e225c]
DYVal hook_or_fn_0x4e224c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x4e2258;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x4e2258: ;
    return v0;
}

// [0x4e225c..0x4e2dcc] // Refs: AVAssetReader, AVAssetReaderTrackOutput, AVAssetWriter, AVAssetWriterInput
DYVal hook_or_fn_0x4e225c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103;
    DYVal local_0x110, local_0x150, local_0x158, local_0x160, local_0x1b0, local_0x230, local_0x270, local_0x278, local_0x70, local_0xa8;
    DYVal stack_chk_guard, v0, v29, v8;
    r1 = [NSUUID UUID];
    r2 = [(id)r1 UUIDString];
    r3 = [(id)r2 stringByAppendingPathExtension:@"jpg"];
    r4 = [arg0[0x20] URLByAppendingPathComponent:r3];
    r5 = [(id)r2 stringByAppendingPathExtension:@"mov"];
    r6 = [arg0[0x20] URLByAppendingPathComponent:r5];
    r7 = DY_SDK_CALL(CGImageSourceCreateWithURL, arg0[0x28], 0, r5, arg3);
    if (!r7) goto label_0x4e2948;
    r8 = DY_SDK_CALL(CGImageSourceCopyPropertiesAtIndex, r7, 0, 0, arg3);
    r9 = [(id)r8 mutableCopy];
    if (!r9) goto label_0x4e234c;
    goto label_0x4e2360;

label_0x4e234c: ;
    r10 = [NSMutableDictionary dictionary];
    r11 = [(id)r10 objectForKeyedSubscript:(*kCGImagePropertyMakerAppleDictionary)];
    r12 = [(id)r11 mutableCopy];
    if (!r12) goto label_0x4e239c;
    goto label_0x4e23b0;

label_0x4e239c: ;
    r13 = [NSMutableDictionary dictionary];
    r14 = [(id)r13 setObject:r2 forKeyedSubscript:@"17"];
    r15 = [(id)r10 setObject:r13 forKeyedSubscript:(*kCGImagePropertyMakerAppleDictionary)];
    r16 = [(*UTTypeJPEG) identifier];
    r17 = DY_SDK_CALL(CGImageDestinationCreateWithURL, r4, r16, 1, 0);
    if (!r17) goto label_0x4e293c;
    r18 = DY_SDK_CALL(CGImageDestinationAddImageFromSource, r17, r7, 0, r10);
    r19 = DY_SDK_CALL(CGImageDestinationFinalize, r17, r7, 0, r10);
    r20 = DY_SDK_CALL(CFRelease, r17, r7, 0, r10);
    r21 = DY_SDK_CALL(CFRelease, r7, r7, 0, r10);
    if (!(r19 & 1)) goto label_0x4e2950;
    r22 = [AVURLAsset URLAssetWithURL:r7 options:0];
    r23 = [AVAssetReader assetReaderWithAsset:r22 error:&local_0x158];
    if (!r23) goto label_0x4e2988;
    r24 = [AVAssetWriter assetWriterWithURL:r6 fileType:(*AVFileTypeQuickTimeMovie) error:&local_0x150];
    if (!r24) goto label_0x4e2990;
    r25 = [AVMutableMetadataItem metadataItem];
    r26 = [(id)r25 setKeySpace:(*AVMetadataKeySpaceQuickTimeMetadata)];
    r27 = [(id)r25 setKey:(*AVMetadataQuickTimeMetadataKeyContentIdentifier)];
    r28 = [(id)r25 setValue:r2];
    r29 = [NSArray arrayWithObjects:(v29 - 0x78) count:1];
    r30 = [(id)r24 setMetadata:r29];
    r31 = [NSMutableArray array];
    r32 = [(id)r22 tracks];
    r33 = [(id)r32 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xf8) count:16];
    if (!r33) goto label_0x4e29c8;

label_0x4e2610: ;

label_0x4e2614: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4e2624;
    r34 = DY_SDK_CALL(objc_enumerationMutation, r32);

label_0x4e2624: ;
    r35 = [v8[0] mediaType];
    r36 = [(id)r35 isEqualToString:(*AVMediaTypeVideo)];
    if (!r36) goto label_0x4e2650;
    goto label_0x4e2678;

label_0x4e2650: ;
    r37 = [v8[0] mediaType];
    r38 = [(id)r37 isEqualToString:(*AVMediaTypeAudio)];
    if (!r38) goto label_0x4e27e4;

label_0x4e2678: ;
    r39 = [AVAssetReaderTrackOutput assetReaderTrackOutputWithTrack:v8[0] outputSettings:0];
    r40 = [v8[0] formatDescriptions];
    r41 = [(id)r40 firstObject];
    r42 = [v8[0] mediaType];
    r43 = [AVAssetWriterInput assetWriterInputWithMediaType:r42 outputSettings:0 sourceFormatHint:r41];
    r44 = [(id)r43 setExpectsMediaDataInRealTime:0];
    r45 = [v8[0] mediaType];
    r46 = [(id)r45 isEqualToString:(*AVMediaTypeVideo)];
    if (!r46) goto label_0x4e274c;
    if (!v8[0]) goto label_0x4e2728;
    r47 = [v8[0] preferredTransform];
    goto label_0x4e2734;

label_0x4e2728: ;

label_0x4e2734: ;
    r48 = [(id)r43 setTransform:&local_0x1b0];

label_0x4e274c: ;
    r49 = [(id)r23 canAddOutput:r39];
    if (!r49) goto label_0x4e27dc;
    r50 = [(id)r24 canAddInput:r43];
    if (!r50) goto label_0x4e27dc;
    r51 = [(id)r23 addOutput:r39];
    r52 = [(id)r24 addInput:r43];
    r53 = [NSArray arrayWithObjects:&local_0x278 count:2];
    r54 = [(id)r31 addObject:r53];
    if (!(0 & 1)) goto label_0x4e27c0;
    goto label_0x4e27dc;

label_0x4e27c0: ;
    r55 = [v8[0] mediaType];
    r56 = [(id)r55 isEqualToString:(*AVMediaTypeVideo)];
    if ((0 + 1) < r33) goto label_0x4e2614;
    r57 = [(id)r32 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xf8) count:16];
    if (r57) goto label_0x4e2610;
    if (!(r56 & 1)) goto label_0x4e29cc;
    r58 = [NSString stringWithFormat:@"mdta/%@"];
    r59 = [NSDictionary dictionaryWithObjects:&local_0x1b0 forKeys:&local_0x160 count:2];
    r60 = [NSArray arrayWithObjects:&local_0x230 count:1];
    r61 = DY_SDK_CALL(CMMetadataFormatDescriptionCreateWithMetadataSpecifications, (*kCFAllocatorDefault), 0x6d656278, r60, &local_0xa8);
    if (!0) goto label_0x4e29e0;
    r62 = [AVAssetWriterInput assetWriterInputWithMediaType:(*AVMediaTypeMetadata) outputSettings:0 sourceFormatHint:0];
    r63 = DY_SDK_CALL(CFRelease, 0, 0x6d656278, (*AVMediaTypeMetadata), 0);
    r64 = [(id)r24 canAddInput:r62];
    if (!r64) goto label_0x4e29e8;
    r65 = [(id)r24 addInput:r62];
    r66 = [AVAssetWriterInputMetadataAdaptor assetWriterInputMetadataAdaptorWithAssetWriterInput:r62];
    goto label_0x4e29ec;
    r67 = DY_SDK_CALL(CFRelease, r60, 0x6d656278, r62, 0);

label_0x4e2950: ;
    r68 = ((*kCMMetadataBaseDataType_SInt8)[0x38][0x10])((*kCMMetadataBaseDataType_SInt8)[0x38], 0, 0, @"实况封面写入失败");
    if ((*stack_chk_guard) != (*kCMMetadataBaseDataType_SInt8)[0x38][0x10]) goto label_0x4e2db4;
    return r2;

label_0x4e2988: ;
    goto label_0x4e2994;

label_0x4e2990: ;

label_0x4e2994: ;
    r69 = [(id)v0 localizedDescription];
    return (@"无法读取实况视频")(&local_0x70, ((r69 == 0) ? @"无法读取实况视频" : r69));
    goto label_0x4e2d74;

label_0x4e29cc: ;
    return (v8)(&local_0x70, @"实况视频没有视频轨");
    goto label_0x4e2d70;

label_0x4e29e0: ;
    goto label_0x4e29f0;

label_0x4e29e8: ;
    r70 = [(id)r69 startWriting];
    if (!r70) goto label_0x4e2cf0;
    r71 = [(id)r23 startReading];
    if (!(r71 & 1)) goto label_0x4e2cf0;
    r72 = [(id)r69 startSessionAtSourceTime:&local_0x1b0];
    if (!0) goto label_0x4e2b30;
    r73 = [AVMutableMetadataItem metadataItem];
    r74 = [(id)r73 setKeySpace:(*AVMetadataKeySpaceQuickTimeMetadata)];
    r75 = [(id)r73 setKey:@"com.apple.quicktime.still-image-time"];
    r76 = [(id)r73 setValue:@(9007199261256542)];
    r77 = [(id)r73 setDataType:(*kCMMetadataBaseDataType_SInt8)];
    r78 = DY_SDK_CALL(CMTimeMake, 0, 1000, (*kCMMetadataBaseDataType_SInt8));
    r79 = DY_SDK_CALL(CMTimeMake, 200, 0xbb8, (*kCMMetadataBaseDataType_SInt8));
    r80 = DY_SDK_CALL(CMTimeRangeMake, &local_0x160, &local_0x230, (*kCMMetadataBaseDataType_SInt8));
    r81 = [NSArray arrayWithObjects:&local_0x270 count:1];
    r82 = [[AVTimedMetadataGroup alloc] initWithItems:r81 timeRange:&local_0x160];
    r83 = [0 appendTimedMetadataGroup:r82];
    r84 = [0 assetWriterInput];
    r85 = [(id)r84 markAsFinished];

label_0x4e2b30: ;
    r86 = DY_SDK_CALL(dispatch_group_create);
    r87 = [(id)r31 countByEnumeratingWithState:&local_0x230 objects:&local_0x1b0 count:16];
    if (!r87) goto label_0x4e2c6c;

label_0x4e2b74: ;

label_0x4e2b78: ;
    if ((*v8) == (*v8)) goto label_0x4e2b88;
    r88 = DY_SDK_CALL(objc_enumerationMutation, r31);

label_0x4e2b88: ;
    r89 = [v8[0] objectAtIndexedSubscript:0];
    r90 = [v8[0] objectAtIndexedSubscript:1];
    r91 = DY_SDK_CALL(dispatch_queue_create, "com.dykiller.mediasave.livephoto", 0, 1);
    r92 = DY_SDK_CALL(dispatch_group_enter, r86, 0, 1);
    r93 = [(id)r90 requestMediaDataWhenReadyOnQueue:r91 usingBlock:&local_0x160];
    r94 = __Block_object_dispose(&local_0xa8, 8, r91, &local_0x160);
    if ((0 + 1) < r87) goto label_0x4e2b78;
    r95 = [(id)r31 countByEnumeratingWithState:&local_0x230 objects:&local_0x1b0 count:16];
    if (r95) goto label_0x4e2b74;
    r96 = DY_SDK_CALL(dispatch_get_global_queue, 17, 0, &local_0x230, &local_0x1b0);
    r97 = DY_SDK_CALL(dispatch_group_notify, r86, r96, &local_0xa8, &local_0x1b0);
    goto label_0x4e2d64;

label_0x4e2cf0: ;
    r98 = [(id)r69 error];
    r99 = [(id)r98 localizedDescription];
    if (r99) goto label_0x4e2d44;
    r100 = [(id)r23 error];
    r101 = [(id)r100 localizedDescription];

label_0x4e2d44: ;
    return (v8)(&local_0x70);
    if (!(r99 == 0)) goto label_0x4e2d64;
    goto label_0x4e2968;

label_0x4e2db4: ;
    r102 = __Block_object_dispose(&local_0xa8, 8);
    goto label_0x4e2dc8;
    r103 = __Unwind_Resume(r102, 8);

label_0x4e2360: ;
label_0x4e23b0: ;
label_0x4e27dc: ;
label_0x4e27e4: ;
label_0x4e293c: ;
label_0x4e2948: ;
label_0x4e2968: ;
label_0x4e29c8: ;
label_0x4e29ec: ;
label_0x4e29f0: ;
label_0x4e2c6c: ;
label_0x4e2d64: ;
label_0x4e2d70: ;
label_0x4e2d74: ;
label_0x4e2dc8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKMediaDownloader

@implementation DKMediaDownloader

// [0x4e0c14..0x4e0cd0]
- (id)initWithDirectory:(id)directory {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [super init];
    if (!r1) goto label_0x4e0cc0;
    *(r1 + 0x10) = directory;
    r2 = [NSURLSessionConfiguration ephemeralSessionConfiguration];
    r3 = [(id)r2 setTimeoutIntervalForRequest:directory];
    r4 = [(id)r2 setTimeoutIntervalForResource:directory];
    r5 = [(id)r2 setHTTPMaximumConnectionsPerHost:4];
    r6 = [NSURLSession sessionWithConfiguration:r2];
    *(r1 + 0x18) = r6;
    r7 = DY_SDK_CALL(dispatch_queue_create, "com.dykiller.mediasave.download", 0, r2);
    *(r1 + 0x28) = r7;
    return r1;

label_0x4e0cc0: ;
    return (id)DYVal();
}

// [0x4e0cd0..0x4e0d3c]
- (double)fraction {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    r1 = [self task];
    if (!r1) goto label_0x4e0d2c;
    r2 = [(id)r1 countOfBytesExpectedToReceive];
    if (r2 < 1) goto label_0x4e0d2c;
    r3 = [(id)r1 countOfBytesReceived];
    r4 = [(id)r1 countOfBytesExpectedToReceive];
    return (0.0 / d0);

label_0x4e0d2c: ;
    return (double)DYVal();
}

// [0x4e0d3c..0x4e0d8c]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self setCancelled:1];
    r2 = [self task];
    r3 = [(id)r2 cancel];
    r4 = [self session];
    r5 = [(id)r4 invalidateAndCancel];
    return;
}

// [0x4e0d8c..0x4e0df8]
- (void)fetch:(id)fetch accept:(id)accept validate:(id /* block */)validate completion:(id /* block */)completion {
    DYVal r1, r2;
    DYVal v8;
    r1 = [self setTask:0];
    r2 = [self attempt:fetch candidate:0 url:0 accept:accept validate:validate lastError:0 completion:v8];
    return;
}

// [0x4e0df8..0x4e1174]
- (void)attempt:(id)attempt candidate:(NSUInteger)candidate url:(NSUInteger)url accept:(id)accept validate:(id /* block */)validate lastError:(id)lastError completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x40, local_0x98;
    DYVal v0, v29, v8;
    r1 = [self cancelled];
    if (!r1) goto label_0x4e0e54;
    goto label_0x4e10c4;
    r2 = attempt.count;
    if (candidate >= r2) goto label_0x4e10b0;
    r3 = [attempt objectAtIndexedSubscript:candidate];
    r4 = [(id)r3 urls];
    r5 = [(id)r4 count];
    if (url >= r5) goto label_0x4e10d4;
    r6 = [(id)r3 urls];
    r7 = [(id)r6 objectAtIndexedSubscript:url];
    r8 = [NSURL URLWithString:r7];
    if (!r8) goto label_0x4e1104;
    r9 = [NSMutableURLRequest requestWithURL:r8];
    r10 = accept.length;
    if (!r10) goto label_0x4e0f70;
    r11 = [(id)r9 setValue:accept forHTTPHeaderField:@"Accept"];

label_0x4e0f70: ;
    r12 = [self directory];
    r13 = [NSUUID UUID];
    r14 = [(id)r13 UUIDString];
    r15 = [(id)r12 URLByAppendingPathComponent:r14];
    *&local_0x98 = /* weak */ self;
    r16 = [self session];
    r17 = [(id)r16 downloadTaskWithRequest:r9 completionHandler:&local_0x40];
    r18 = [self setTask:r17];
    r19 = [(id)r17 resume];
    goto label_0x4e1118;

label_0x4e10b0: ;

label_0x4e10c4: ;
    r20 = (v8)(v29[0x10], 0, 0, 0);
    goto label_0x4e1138;

label_0x4e10d4: ;
    r21 = [self attempt:attempt candidate:(r17 + 1) url:0 accept:accept validate:validate lastError:lastError completion:v8];
    goto label_0x4e1134;

label_0x4e1104: ;
    r22 = (r15[0x10])(r15, @"地址无效");
    return;
    goto label_0x4e1160;
    goto label_0x4e116c;

label_0x4e1160: ;
    r23 = __Unwind_Resume(v0);

label_0x4e0e54: ;
label_0x4e1118: ;
label_0x4e1134: ;
label_0x4e1138: ;
label_0x4e116c: ;
    return;
}

// [0x4e1174..0x4e1178]
- (id)directory {
    return self->_directory;
}

// [0x4e1178..0x4e1194]
- (void)setDirectory:(id)directory {
    self->_directory = directory;
    return;
}

// [0x4e1194..0x4e1198]
- (id)session {
    return self->_session;
}

// [0x4e1198..0x4e11b4]
- (void)setSession:(id)session {
    self->_session = session;
    return;
}

// [0x4e11b4..0x4e11c0]
- (id)task {
    return self->_task;
}

// [0x4e11c0..0x4e11c8]
- (void)setTask:(id)task {
    self->_task = task;
    return;
}

// [0x4e11c8..0x4e11d0]
- (BOOL)cancelled {
    return self->_cancelled;
}

// [0x4e11d0..0x4e11d4]
- (void)setCancelled:(BOOL)cancelled {
    self->_cancelled = cancelled;
    return;
}

// [0x4e11d4..0x4e11d8]
- (id)queue {
    return self->_queue;
}

// [0x4e11d8..0x4e11f4]
- (void)setQueue:(id)queue {
    self->_queue = queue;
    return;
}

// [0x4e11f4..0x4e1218]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
