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
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(boolForKey:), @"DYInsCustomParseEnabled");
    if (!r8) goto label_0x4dfa10;
    r9 = hook_or_fn_0x3b06d0(r7, arg1, @"DYInsCustomParseEnabled", v30);
    r10 = DYMsg(r9, @selector(length));
    goto label_0x4dfa10;

label_0x4dfa0c: ;

label_0x4dfa10: ;
    if ((v8 & 1)) goto label_0x4dfa28;
    if (!(0 & 1)) goto label_0x4dfbc8;

label_0x4dfa28: ;
    r11 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, arg1, r11);
    if (!(r12 & 1)) goto label_0x4dfbc8;
    r13 = hook_or_fn_0x4e2fb0(arg0, @"awemeModel");
    r14 = DYCallSDK(objc_opt_isKindOfClass, r13, DYCallSDK(NSClassFromString, @"AWEAwemeModel"));
    if (!(r14 & 1)) goto label_0x4dfbd8;
    r15 = hook_or_fn_0x4e2fb0(r13, @"currentImageIndex");
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%p|%lu|%@");
    r17 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd36, @"%p|%lu|%@");
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"signature");
    r19 = DYMsg(r18, @selector(isEqualToString:), r16);
    if (!r19) goto label_0x4dfbe4;
    r20 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"added");
    r21 = DYMsg(r20, @selector(count));
    if (!r21) goto label_0x4dff88;
    r22 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"remove");
    r23 = DYMsg(r22, @selector(boolValue));
    r24 = hook_or_fn_0x4e0014(arg1, r20, r23);
    goto label_0x4dff90;

label_0x4dfbc8: ;
    goto label_0x4dffd8;
    goto label_0x4dffd4;

label_0x4dfbe4: ;
    r25 = hook_or_fn_0x4e435c(arg2);
    r26 = hook_or_fn_0x4e303c(r13);
    r27 = hook_or_fn_0x4ea7a8(r26);
    r28 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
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
    r33 = DYMsg(r32, @selector(count));
    if (((r33 == 0) & 1)) goto label_0x4dfd38;
    r34 = hook_or_fn_0x4eb46c(r26, 0);
    r35 = (v8)(&local_0x88, r34, 1, 1);

label_0x4dfd38: ;
    if (w8 != 1) goto label_0x4dfd9c;
    r36 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"images");
    r37 = DYMsg(r36, @selector(count));
    if (!(r37 > 1)) goto label_0x4dfd9c;
    r38 = hook_or_fn_0x4eb570(r26, @"images");
    r39 = (v8)(&local_0x88, r38, 2, 2);

label_0x4dfd9c: ;
    if (w8 != 1) goto label_0x4dfde8;
    r40 = hook_or_fn_0x4ead04(r26);
    if (((r40 == 0) & 1)) goto label_0x4dfde8;
    r41 = (DYVal(&local_0x88[0x10]))(&local_0x88, @"保存封面", 3, 3);

label_0x4dfde8: ;
    if (!r5) goto label_0x4dfe2c;
    r42 = hook_or_fn_0x4eadf4(r26);
    if (((r42 == 0) & 1)) goto label_0x4dfe2c;
    r43 = (DYVal(&local_0x88[0x10]))(&local_0x88, @"下载音频", 4, 4);

label_0x4dfe2c: ;
    if (!w8) goto label_0x4dfed4;
    if (!DYCallSDK(NSClassFromString, @"AWELongPressPanelBaseViewModel")) goto label_0x4dfed4;
    r44 = DYMsg(DYCallSDK(NSClassFromString, @"AWELongPressPanelBaseViewModel"), @selector(new));
    r45 = DYMsg(r44, @selector(setAwemeModel:), r13);
    r46 = DYMsg(r44, @selector(setActionType:), 0x1e29);
    r47 = DYMsg(r44, @selector(setDuxIconName:), @"ic_link_outlined");
    r48 = DYMsg(r44, @selector(setDescribeString:), @"自定义解析");
    *&local_0x80 = /* weak */ arg0;
    r49 = DYMsg(r44, @selector(setAction:), &local_0x50);
    r50 = DYMsg(r28, @selector(addObject:), r44);

label_0x4dfed4: ;
    r51 = DYMsg(r28, @selector(copy));
    r52 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 1);
    r53 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x88), (v29 - 0xa0), 3);
    r54 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd36, r53, 1);
    r55 = DYMsg(r28, @selector(count));
    if (!r55) goto label_0x4dff98;
    r56 = hook_or_fn_0x4e0014(arg1, r28, 1, 1);
    goto label_0x4dffa0;
    goto label_0x4dffc8;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4dfff4;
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
    r1 = DYMsg(arg0, @selector(count));
    if (0 >= r1) goto label_0x4e0114;
    r2 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), 0);
    r3 = hook_or_fn_0x4e2fb0(r2, @"groupArr", 0, v30);
    r4 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, 0, v30);
    if (!(r5 & 1)) goto label_0x4e0108;
    r6 = DYMsg(r3, @selector(count));
    if (0 >= r6) goto label_0x4e00fc;
    r7 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r8 = hook_or_fn_0x4e0830(r7, r4, 0, v30);
    goto label_0x4e00a4;

label_0x4e00fc: ;
    goto label_0x4e0054;
    r9 = DYMsg(arg0, @selector(mutableCopy));
    if (((((-1 != 0) ? DYVal(0 ) : DYVal(-1)) >> 63) & 1)) goto label_0x4e01e0;
    r10 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), ((-1 != 0) ? DYVal(0 ) : DYVal(-1)));
    r11 = hook_or_fn_0x4e2fb0(r10, @"groupArr", ((-1 != 0) ? DYVal(0 ) : DYVal(-1)));
    r12 = DYMsg(r11, @selector(mutableCopy));
    if (!arg2) goto label_0x4e0164;
    r13 = DYMsg(r12, @selector(removeObjectAtIndex:), ((-1 != 0) ? DYVal(0 ) : DYVal(-1)));

label_0x4e0164: ;
    r14 = DYMsg(arg1, @selector(count));
    r15 = DYMsg(objc_getClass("NSIndexSet"), @selector(indexSetWithIndexesInRange:), (((-1 != 0) ? DYVal(0 ) : DYVal(-1)) + r11));
    r16 = DYMsg(r12, @selector(insertObjects:atIndexes:), arg1, r15);
    r17 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), ((-1 != 0) ? DYVal(0 ) : DYVal(-1)));
    r18 = hook_or_fn_0x4e0888(r17, r12, ((-1 != 0) ? DYVal(0 ) : DYVal(-1)), r15);
    if (!r18) goto label_0x4e02c8;
    goto label_0x4e025c;

label_0x4e01e0: ;
    if (((r11 >> 63) & 1)) goto label_0x4e0264;
    r19 = DYMsg(v0, @selector(objectAtIndexedSubscript:), r11);
    r20 = hook_or_fn_0x4e2fb0(r19, @"groupArr", r11);
    r21 = DYMsg(r20, @selector(mutableCopy));
    r22 = DYMsg(r21, @selector(addObjectsFromArray:), arg1);
    r23 = DYMsg(arg0, @selector(objectAtIndexedSubscript:), r11);
    r24 = hook_or_fn_0x4e0888(r23, r21, r11);
    if (!r24) goto label_0x4e02c8;

label_0x4e025c: ;
    r25 = DYMsg(v0, @selector(setObject:atIndexedSubscript:), v2, v3);
    goto label_0x4e02c8;

label_0x4e0264: ;
    r26 = DYMsg(v0, @selector(lastObject));
    r27 = hook_or_fn_0x4e2fb0(r26, @"groupArr");
    r28 = hook_or_fn_0x4e0888(r26, arg1);
    if (!r28) goto label_0x4e02c4;
    r29 = DYMsg(r23[0xc48], @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r27, r29);
    if (!(r30 & 1)) goto label_0x4e02c0;
    r31 = DYMsg(r27, @selector(count));
    if (!r31) goto label_0x4e02e4;
    r32 = DYMsg(r9, @selector(addObject:), r28);
    return r9;
    r33 = DYMsg(r9, @selector(count));
    r34 = DYMsg(r9, @selector(setObject:atIndexedSubscript:), r28, (r33 - 1));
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
    if (!DYCallSDK(NSClassFromString, @"AWELongPressPanelBaseViewModel")) goto label_0x4e03ec;
    r1 = DYMsg(DYCallSDK(NSClassFromString, @"AWELongPressPanelBaseViewModel"), @selector(new));
    r2 = DYMsg(r1, @selector(setAwemeModel:), v21);
    r3 = DYMsg(r1, @selector(setActionType:), (arg2 + 0x1e15));
    r4 = DYMsg(r1, @selector(setDuxIconName:), @"ic_boxarrowdownhigh_outlined");
    r5 = DYMsg(r1, @selector(setDescribeString:), arg1);
    r6 = DYMsg(@"长按面板·", @selector(stringByAppendingString:), arg1);
    *&local_0x48 = /* weak */ v22;
    r7 = DYMsg(r1, @selector(setAction:), &local_0x8);
    goto label_0x4e03f0;

label_0x4e03ec: ;
    if (!0) goto label_0x4e0408;
    r8 = DYMsg(arg0[0x30], @selector(addObject:), 0);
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
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWELongPressPanelManager"), @selector(shareInstance), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4e04d8;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AWELongPressPanelManager"), @selector(shareInstance));
    goto label_0x4e04dc;

label_0x4e04d8: ;

label_0x4e04dc: ;
    r4 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(dismissWithAnimation:completion:));
    if (!(r4 & 1)) goto label_0x4e0520;
    r5 = DYMsg(0, @selector(dismissWithAnimation:completion:), 1, &local_0x0);
    r6 = DYCallSDK(dispatch_time, 0, 0x1ad27480, 1, &local_0x0);
    r7 = DYCallSDK(dispatch_after, r6, dispatch_main_q, &local_0x28, &local_0x0);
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
    return DYCallSDK(dispatch_async, dispatch_main_q, arg0[0x20], arg2, arg3);
}

// [0x4e059c..0x4e0720] // Refs: AWELongPressPanelManager
DYVal hook_or_fn_0x4e059c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x28, local_0x70;
    DYVal v0, v30;
    r1 = hook_or_fn_0x031004(*(arg0 + 0x30), v30, arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, DYCallSDK(NSClassFromString, @"AWELongPressPanelManager"), @selector(shareInstance), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4e067c;
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AWELongPressPanelManager"), @selector(shareInstance));
    goto label_0x4e0680;

label_0x4e067c: ;

label_0x4e0680: ;
    r4 = DYCallSDK(objc_opt_respondsToSelector, 0, @selector(dismissWithAnimation:completion:));
    if (!(r4 & 1)) goto label_0x4e06c4;
    r5 = DYMsg(0, @selector(dismissWithAnimation:completion:), 1, &local_0x0);
    r6 = DYCallSDK(dispatch_time, 0, 0x23c34600, 1, &local_0x0);
    r7 = DYCallSDK(dispatch_after, r6, dispatch_main_q, &local_0x28, &local_0x0);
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
    if (arg0[0x40] > 4) goto label_0x4e07e8;
    return ((0x4e077c + (DYVal(0x5c2412)[arg0[0x40]] << 2)))(r1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4eab40(r1, arg1, arg2, arg3);
    goto label_0x4e07bc;
    r3 = hook_or_fn_0x4eadf4(r1, arg1, arg2, arg3);
    goto label_0x4e07bc;
    goto label_0x4e07f4;
    r4 = hook_or_fn_0x4ead04(r1, 1, arg2, arg3);

label_0x4e07bc: ;
    if (!v0) goto label_0x4e07e8;
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    goto label_0x4e0804;
    goto label_0x4e0804;

label_0x4e07f4: ;
    r6 = hook_or_fn_0x4ea998();
    r7 = hook_or_fn_0x4e972c(r6);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4e0828;
    return r6;

label_0x4e0828: ;

label_0x4e07e8: ;
label_0x4e0804: ;
label_0x4e0818: ;
    return (DYVal)DYVal();
}

// [0x4e082c..0x4e0830]
DYVal hook_or_fn_0x4e082c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, arg0[0x20], arg2, arg3);
}

// [0x4e0830..0x4e0888]
DYVal hook_or_fn_0x4e0830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4e2fb0(arg0, @"actionType", arg2, arg3);
    r2 = DYCallSDK(objc_opt_respondsToSelector, r1, @selector(unsignedLongLongValue), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4e0874;
    r3 = DYMsg(r1, @selector(unsignedLongLongValue));
    goto label_0x4e0878;

label_0x4e0874: ;
    return 0;

label_0x4e0878: ;
    return (DYVal)DYVal();
}

// [0x4e0888..0x4e096c] // Refs: AWELongPressPanelViewGroupModel
DYVal hook_or_fn_0x4e0888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    if (!DYCallSDK(NSClassFromString, @"AWELongPressPanelViewGroupModel")) goto label_0x4e0954;
    r1 = DYMsg(DYCallSDK(NSClassFromString, @"AWELongPressPanelViewGroupModel"), @selector(new));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWELongPressPanelViewGroupModel"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x4e0948;
    r3 = DYMsg(arg0, @selector(groupType));
    r4 = DYMsg(r1, @selector(setGroupType:), r3);
    r5 = DYMsg(arg0, @selector(isModern));
    r6 = DYMsg(r1, @selector(setIsModern:), r5);
    r7 = DYMsg(arg0, @selector(cellHeight));
    r8 = DYMsg(r1, @selector(setCellHeight:), r7);
    r9 = DYMsg(arg0, @selector(hasMore));
    r10 = DYMsg(r1, @selector(setHasMore:), r9);
    r11 = DYMsg(arg0, @selector(numberOfRowsInSection));
    r12 = DYMsg(arg0, @selector(groupArr));
    r13 = DYMsg(r12, @selector(count));
    if (r11 != r13) goto label_0x4e0938;
    r14 = DYMsg(arg1, @selector(count));
    r15 = DYMsg(r1, @selector(setNumberOfRowsInSection:), r14);
    r16 = DYMsg(r1, @selector(setGroupArr:), arg1);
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
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已屏蔽 %ld 项");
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
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x4e0b64;
    r3 = DYMsg(r1, @selector(count));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r3);
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r5) goto label_0x4e0b3c;
    if (@selector(iconOnlyMode) == @selector(iconOnlyMode)) goto label_0x4e0a9c;
    r6 = DYCallSDK(objc_enumerationMutation, r1, arg1, &local_0x20, &local_0x60);

label_0x4e0a9c: ;
    r7 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r8 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"title");
    r9 = DYMsg(r7, @selector(length));
    if (!r9) goto label_0x4e0b18;
    r10 = hook_or_fn_0x4d9e24(0, r7, @"title");
    r11 = DKMakeSwitchSettingItem(r10, ((r8 == 0) ? DYVal(r7 ) : DYVal(r8)), 0);
    r12 = DYMsg(r4, @selector(addObject:), r11);
    if ((0 + 1) < r5) goto label_0x4e0a90;
    r13 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r13) goto label_0x4e0a8c;
    r14 = hook_or_fn_0x4c51d4(@selector(iconOnlyMode), @"长按菜单项屏蔽", @"勾选即隐藏对应原生菜单项", r1);
    goto label_0x4e0b98;

label_0x4e0b64: ;
    if (!@selector(iconOnlyMode)) goto label_0x4e0b98;
    r15 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsDialogFromViewController:symbolName:title:message:primaryButtonTitle:secondaryButtonTitle:onPrimary:onSecondary:), @selector(iconOnlyMode), @"hand.tap", @"长按菜单项屏蔽", @"请先在视频页面长按呼出一次菜单，插件会自动收录所有原生菜单项供你逐项屏蔽。", @"好", 0, @selector(iconOnlyMode), v9);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4e0bb0;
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
    r1 = DYMsg(v8, @selector(attempt:candidate:url:accept:validate:lastError:completion:), arg2, arg3, (v9 + 1), v5, v6, arg1, v8);
    return r1;
}

// [0x4e1250..0x4e1424] // Refs: NSFileManager, NSHTTPURLResponse, NSString
DYVal hook_or_fn_0x4e1250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x10;
    if (!*(arg0 + 0x50)) goto label_0x4e140c;
    r1 = DYMsg(objc_getClass("NSHTTPURLResponse"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4e12a0;
    r3 = DYMsg(arg2, @selector(statusCode));
    goto label_0x4e12a4;

label_0x4e12a0: ;

label_0x4e12a4: ;
    r4 = DYMsg(*(arg0 + 0x50), @selector(cancelled));
    if (!(r4 & 1)) goto label_0x4e12bc;
    goto label_0x4e1354;

label_0x4e12bc: ;
    if (!arg3) goto label_0x4e12e8;
    r5 = DYMsg(arg3, @selector(localizedDescription));
    goto label_0x4e1354;

label_0x4e12e8: ;
    if ((((r5 == 0) ? DYVal(@"下载失败" ) : DYVal(r5)) - 0x12c) > -0x65) goto label_0x4e131c;
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"HTTP %ld");
    goto label_0x4e1354;

label_0x4e131c: ;
    r7 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r8 = DYMsg(r7, @selector(moveItemAtURL:toURL:error:), arg1, arg0[0x20], 0);

label_0x4e1354: ;
    r9 = DYMsg(*(arg0 + 0x50), @selector(queue));
    r10 = DYCallSDK(dispatch_async, r9, &local_0x10);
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
    return DYCallSDK(objc_copyWeak, (arg0 + 0x50), (arg1 + 0x50), 7, arg3);
}

// [0x4e1454..0x4e1714] // Refs: NSFileHandle, NSFileManager
DYVal hook_or_fn_0x4e1454(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x8;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(cancelled));
    if (!r1) goto label_0x4e14a4;
    return (arg0[0x48][0x10])(arg0[0x48], 0, 0, 0);

label_0x4e14a4: ;
    if (arg0[0x28]) goto label_0x4e16c4;
    r2 = DYMsg(arg0[0x30], @selector(getResourceValue:forKey:error:), &local_0x8, DYVal(NSURLFileSizeKey), 0);
    r3 = DYMsg(0, @selector(longLongValue));
    if (r3 < 1) goto label_0x4e1504;
    r4 = hook_or_fn_0x4e1714(arg0[0x30], &local_0x8, DYVal(NSURLFileSizeKey));
    if ((r4 - 1) >= 6) goto label_0x4e150c;
    goto label_0x4e1618;

label_0x4e1504: ;
    goto label_0x4e166c;

label_0x4e150c: ;
    r5 = DYMsg(objc_getClass("NSFileHandle"), @selector(fileHandleForReadingFromURL:error:), arg0[0x30], 0);
    r6 = DYMsg(r5, @selector(readDataOfLength:), 12);
    r7 = DYMsg(r5, @selector(closeFile));
    r8 = DYMsg(r6, @selector(length));
    if (r8 >= 12) goto label_0x4e1554;

label_0x4e154c: ;
    goto label_0x4e1610;
    r9 = DYMsg(r6, @selector(bytes));
    if (r9[0x4] == 0x70797466) goto label_0x4e15ac;
    r10 = DYCallSDK(memcmp, r9, "ID3", 3);
    if (!r10) goto label_0x4e15a0;
    if ((*DYVal(r9)) != 0xff) goto label_0x4e154c;
    if (r9[0x1] < 0xe0) goto label_0x4e154c;

label_0x4e15a0: ;
    goto label_0x4e1610;

label_0x4e15ac: ;
    r11 = hook_or_fn_0x4e1a20(0x78a2f0);
    r12 = DYMsg(r11, @selector(isEqualToString:), @"M4A ");
    if ((r12 & 1)) goto label_0x4e15e0;
    r13 = DYMsg(r11, @selector(isEqualToString:), @"M4B ");
    if (!(r13 & 1)) goto label_0x4e15ec;

label_0x4e15e0: ;
    goto label_0x4e160c;

label_0x4e15ec: ;
    r14 = DYMsg(r11, @selector(isEqualToString:), @"qt  ");
    if (!((r14 != 0) ? DYVal(@"mov" ) : DYVal(@"mp4"))) goto label_0x4e166c;
    r15 = DYMsg(arg0[0x30], @selector(URLByAppendingPathExtension:), ((r14 != 0) ? DYVal(@"mov" ) : DYVal(@"mp4")));
    if (!r15) goto label_0x4e1670;
    r16 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r17 = DYMsg(r16, @selector(moveItemAtURL:toURL:error:), arg0[0x30], r15, 0);
    if (!r17) goto label_0x4e1670;
    goto label_0x4e1670;

label_0x4e166c: ;
    r18 = DYMsg(0, @selector(longLongValue));
    if (r18 < 1) goto label_0x4e16a0;
    if (!arg0[0x50]) goto label_0x4e16ac;
    r19 = (arg0[0x50][0x10])(arg0[0x50], r15);
    goto label_0x4e16b4;

label_0x4e16a0: ;
    goto label_0x4e16b0;

label_0x4e16ac: ;
    if (!0) goto label_0x4e1700;

label_0x4e16c4: ;
    r20 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r21 = DYMsg(r20, @selector(removeItemAtURL:error:), r15, 0);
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
    r1 = DYMsg(objc_getClass("NSFileHandle"), @selector(fileHandleForReadingFromURL:error:), arg0, 0);
    r2 = DYMsg(r1, @selector(readDataOfLength:), 256);
    r3 = DYMsg(r1, @selector(closeFile));
    r4 = DYMsg(r2, @selector(length));
    if (r4 < 12) goto label_0x4e183c;
    r5 = DYMsg(r2, @selector(bytes));
    if ((*DYVal(r5)) == 0x47) goto label_0x4e17e0;
    if ((*DYVal(r5)) == 0x89) goto label_0x4e17b4;
    if ((*DYVal(r5)) != 0xff) goto label_0x4e1800;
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
    if ((*DYVal(r5)) != 0x46464952) goto label_0x4e1828;
    if (r5[0x8] == 0x50424557) goto label_0x4e1960;

label_0x4e1828: ;
    if (r5[0x4] == 0x70797466) goto label_0x4e1860;

label_0x4e183c: ;
    if (stack_chk_guard != v8) goto label_0x4e1a1c;
    return 0;

label_0x4e1860: ;
    r6 = DYMsg(r2, @selector(length));
    r7 = hook_or_fn_0x4e1a20((r5 + 8));
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r7);
    if (20 hi ((v22 < r6) ? DYVal(v22 ) : DYVal(r6))) goto label_0x4e18e8;
    r9 = hook_or_fn_0x4e1a20((r5 + 16), r7);
    r10 = DYMsg(r8, @selector(addObject:), r9);
    goto label_0x4e18bc;

label_0x4e18e8: ;
    r11 = DYMsg(r8, @selector(containsObject:), @"vvic");
    if (!(r11 & 1)) goto label_0x4e1900;
    goto label_0x4e1a14;

label_0x4e1900: ;
    r12 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"heic", @"heix", @"hevc", @"hevx", @"heim", @"heis", @"mif1", @"msf1", @"avif"]);
    r13 = DYMsg(objc_getClass("NSSet"), @selector(setWithArray:), @[@"isom", @"iso2", @"iso4", @"iso5", @"iso6", @"mp41", @"mp42", @"avc1", @"qt  ", @"M4V ", @"dash", @"3gp4", /* +1 more */]);
    r14 = DYMsg(r8, @selector(firstObject));
    r15 = DYMsg(r12, @selector(containsObject:), r14);
    if (!(r15 & 1)) goto label_0x4e1968;
    goto label_0x4e1a0c;

label_0x4e1960: ;
    goto label_0x4e1840;

label_0x4e1968: ;
    r16 = DYMsg(r8, @selector(firstObject));
    r17 = DYMsg(r13, @selector(containsObject:), r16);
    if (!(r17 & 1)) goto label_0x4e1990;
    goto label_0x4e1a0c;
    r18 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r18) goto label_0x4e19f8;

label_0x4e19ac: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4e19bc;
    r19 = DYCallSDK(objc_enumerationMutation, r8);

label_0x4e19bc: ;
    r20 = DYMsg(r12, @selector(containsObject:), v8[0]);
    if ((r20 & 1)) goto label_0x4e1a04;
    r21 = DYMsg(r13, @selector(containsObject:), v8[0]);
    if ((r21 & 1)) goto label_0x4e1a00;
    if ((0 + 1) < r18) goto label_0x4e19b0;
    r22 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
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
    r1 = DYMsg(DYMsg(objc_getClass("NSString"), @selector(alloc)), @selector(initWithBytes:length:encoding:), arg0, 4, 1);
    return ((r1 == 0) ? DYVal(@"" ) : DYVal(r1));
}

// [0x4e1a6c..0x4e1ad0] // Refs: NSData
DYVal hook_or_fn_0x4e1a6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfURL:options:error:), arg0, 1, 0);
    r2 = hook_or_fn_0x4e1ad0(r1, arg1, arg0, 1);
    if (!r2) goto label_0x4e1ac0;
    r3 = DYCallSDK(CGImageSourceCreateWithData, r1, 0, arg0, 1);
    r4 = hook_or_fn_0x4e1c18(r3, r2, arg0, 1);
    if (!r3) goto label_0x4e1ac0;
    r5 = DYCallSDK(CFRelease, r3, r2, arg0, 1);
    return r4;

label_0x4e1ac0: ;
    return (DYVal)DYVal();
}

// [0x4e1ad0..0x4e1c18]
DYVal hook_or_fn_0x4e1ad0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v10, v11, v12;
    r1 = DYMsg(arg0, @selector(bytes));
    r2 = DYMsg(arg0, @selector(length));
    if (r2 < 13) goto label_0x4e1bf0;
    r3 = DYCallSDK(memcmp, r1, "GIF87a", 6, arg3);
    if (!r3) goto label_0x4e1b24;
    r4 = DYCallSDK(memcmp, r1, "GIF89a", 6, arg3);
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
    if (r2 <= v12) goto label_0x4e1bf0;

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
    r1 = DYCallSDK(CGImageSourceGetType, arg0, arg1, v30, arg3);
    if (!r1) goto label_0x4e1d20;
    r2 = DYCallSDK(CGImageSourceGetType, arg0, arg1, v30, arg3);
    r3 = DYMsg(DYVal(UTTypeGIF), @selector(identifier));
    r4 = DYCallSDK(CFEqual, r2, r3, v30, arg3);
    if (!r4) goto label_0x4e1d1c;
    r5 = DYCallSDK(CGImageSourceGetStatus, arg0, r3, v30, arg3);
    if (r5) goto label_0x4e1d20;
    r6 = DYCallSDK(CGImageSourceGetCount, arg0, r3, v30, arg3);
    if (r6 != arg1) goto label_0x4e1d20;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);

label_0x4e1cc8: ;
    if (arg1 == v8) goto label_0x4e1d40;
    r8 = DYCallSDK(CGImageSourceCreateImageAtIndex, arg0, v8, r7);
    if (!r8) goto label_0x4e1d44;
    r9 = DYCallSDK(CGImageGetWidth, r8, v8, r7);
    if (!r9) goto label_0x4e1d38;
    r10 = DYCallSDK(CGImageGetHeight, r8, v8, r7);
    if (!r10) goto label_0x4e1d38;
    r11 = DYCallSDK(CGImageSourceGetStatusAtIndex, arg0, v8, r7);
    r12 = DYCallSDK(CGImageRelease, r8, v8, r7);
    if (!r11) goto label_0x4e1cc8;
    goto label_0x4e1d44;

label_0x4e1d20: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x4e1d54;
    return 0;
    r13 = DYCallSDK(CGImageRelease, r8);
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
    r1 = DYMsg(objc_getClass("PHAssetCreationRequest"), @selector(creationRequestForAsset));
    r2 = DYMsg(r1, @selector(addResourceWithType:fileURL:options:), 2, arg0[0x20], 0);
    return r1;
}

// [0x4e1df4..0x4e1e70] // Refs: PHPhotoLibrary
DYVal hook_or_fn_0x4e1df4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("PHPhotoLibrary"), @selector(sharedPhotoLibrary));
    r2 = DYMsg(r1, @selector(performChanges:completionHandler:), arg0, &local_0x8);
    return arg1;
}

// [0x4e1e70..0x4e1ed8]
DYVal hook_or_fn_0x4e1e70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!(arg1 & 1)) goto label_0x4e1e98;
    goto label_0x4e1ebc;

label_0x4e1e98: ;
    r1 = DYMsg(arg2, @selector(localizedDescription));
    r2 = (arg0[0x20][0x10])(arg0[0x20], ((r1 == 0) ? DYVal(@"写入相册失败" ) : DYVal(r1)));
    if ((arg1 & 1)) goto label_0x4e1ecc;

label_0x4e1ecc: ;
    return arg2;

label_0x4e1ebc: ;
    return (DYVal)DYVal();
}

// [0x4e1ed8..0x4e1f44] // Refs: PHAssetCreationRequest, PHAssetResourceCreationOptions
DYVal hook_or_fn_0x4e1ed8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("PHAssetResourceCreationOptions"), @selector(new));
    r2 = DYMsg(arg0[0x20], @selector(length));
    if (!r2) goto label_0x4e1f0c;
    r3 = DYMsg(r1, @selector(setUniformTypeIdentifier:), arg0[0x20]);

label_0x4e1f0c: ;
    r4 = DYMsg(objc_getClass("PHAssetCreationRequest"), @selector(creationRequestForAsset));
    r5 = DYMsg(r4, @selector(addResourceWithType:data:options:), 1, arg0[0x28], r1);
    return r1;
}

// [0x4e1f44..0x4e1f90] // Refs: PHAssetCreationRequest
DYVal hook_or_fn_0x4e1f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("PHAssetCreationRequest"), @selector(creationRequestForAsset));
    r2 = DYMsg(r1, @selector(addResourceWithType:fileURL:options:), 1, arg0[0x20], 0);
    r3 = DYMsg(r1, @selector(addResourceWithType:fileURL:options:), 9, arg0[0x28], 0);
    return r1;
}

// [0x4e1f90..0x4e2020]
DYVal hook_or_fn_0x4e1f90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(status));
    if (r1 != 3) goto label_0x4e1fc4;
    goto label_0x4e1ff8;

label_0x4e1fc4: ;
    r2 = DYMsg(arg0[0x20], @selector(error));
    r3 = DYMsg(r2, @selector(localizedDescription));
    r4 = (arg0[0x30][0x10])(arg0[0x30], 0, ((r3 == 0) ? DYVal(@"合成失败" ) : DYVal(r3)));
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
    r1 = DYMsg(arg1, @selector(activationState));
    if (r1) goto label_0x4e2104;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(connectedScenes));
    r4 = DYMsg(r3, @selector(containsObject:), arg1);
    if (!(r4 & 1)) goto label_0x4e2104;
    r5 = hook_or_fn_0x02fa7c(arg1, arg1, arg1, v30);
    r6 = DYMsg(r5, @selector(rootViewController));

label_0x4e20b0: ;
    r7 = DYMsg(v0, @selector(presentedViewController));
    if (!r7) goto label_0x4e2124;
    r8 = DYMsg(v0, @selector(presentedViewController));
    r9 = DYMsg(r8, @selector(isBeingDismissed));
    if ((r9 & 1)) goto label_0x4e2124;
    r10 = DYMsg(v0, @selector(presentedViewController));
    goto label_0x4e20b0;
    return (arg2[0x10])(arg2, r5);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4e2248;
    return arg0;
    if (!v0) goto label_0x4e223c;
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x30, 1);
    r12 = DYMsg(DYMsg(objc_getClass("UIActivityViewController"), @selector(alloc)), @selector(initWithActivityItems:applicationActivities:), r11, 0);
    r13 = DYMsg(r12, @selector(setCompletionWithItemsHandler:), &local_0x8);
    r14 = DYMsg(v0, @selector(view));
    r15 = DYMsg(r12, @selector(popoverPresentationController));
    r16 = DYMsg(r15, @selector(setSourceView:), r14);
    r17 = DYMsg(v0, @selector(view));
    r18 = DYMsg(r17, @selector(bounds));
    r19 = DYCallSDK(CGRectGetMidX, r18, r5, r14, 0);
    r20 = DYMsg(v0, @selector(view));
    r21 = DYMsg(r20, @selector(bounds));
    r22 = DYCallSDK(CGRectGetMidY, r21, r5, r14, 0);
    r23 = DYMsg(r12, @selector(popoverPresentationController));
    r24 = DYMsg(r23, @selector(setSourceRect:), r14);
    r25 = DYMsg(v0, @selector(presentViewController:animated:completion:), r12, 1, 0);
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
    r1 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r2 = DYMsg(r1, @selector(UUIDString));
    r3 = DYMsg(r2, @selector(stringByAppendingPathExtension:), @"jpg");
    r4 = DYMsg(arg0[0x20], @selector(URLByAppendingPathComponent:), r3);
    r5 = DYMsg(r2, @selector(stringByAppendingPathExtension:), @"mov");
    r6 = DYMsg(arg0[0x20], @selector(URLByAppendingPathComponent:), r5);
    r7 = DYCallSDK(CGImageSourceCreateWithURL, arg0[0x28], 0, r5, arg3);
    if (!r7) goto label_0x4e2948;
    r8 = DYCallSDK(CGImageSourceCopyPropertiesAtIndex, r7, 0, 0, arg3);
    r9 = DYMsg(r8, @selector(mutableCopy));
    if (!r9) goto label_0x4e234c;
    goto label_0x4e2360;

label_0x4e234c: ;
    r10 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), DYVal(kCGImagePropertyMakerAppleDictionary));
    r12 = DYMsg(r11, @selector(mutableCopy));
    if (!r12) goto label_0x4e239c;
    goto label_0x4e23b0;

label_0x4e239c: ;
    r13 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r14 = DYMsg(r13, @selector(setObject:forKeyedSubscript:), r2, @"17");
    r15 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), r13, DYVal(kCGImagePropertyMakerAppleDictionary));
    r16 = DYMsg(DYVal(UTTypeJPEG), @selector(identifier));
    r17 = DYCallSDK(CGImageDestinationCreateWithURL, r4, r16, 1, 0);
    if (!r17) goto label_0x4e293c;
    r18 = DYCallSDK(CGImageDestinationAddImageFromSource, r17, r7, 0, r10);
    r19 = DYCallSDK(CGImageDestinationFinalize, r17, r7, 0, r10);
    r20 = DYCallSDK(CFRelease, r17, r7, 0, r10);
    r21 = DYCallSDK(CFRelease, r7, r7, 0, r10);
    if (!(r19 & 1)) goto label_0x4e2950;
    r22 = DYMsg(objc_getClass("AVURLAsset"), @selector(URLAssetWithURL:options:), r7, 0);
    r23 = DYMsg(objc_getClass("AVAssetReader"), @selector(assetReaderWithAsset:error:), r22, &local_0x158);
    if (!r23) goto label_0x4e2988;
    r24 = DYMsg(objc_getClass("AVAssetWriter"), @selector(assetWriterWithURL:fileType:error:), r6, DYVal(AVFileTypeQuickTimeMovie), &local_0x150);
    if (!r24) goto label_0x4e2990;
    r25 = DYMsg(objc_getClass("AVMutableMetadataItem"), @selector(metadataItem));
    r26 = DYMsg(r25, @selector(setKeySpace:), DYVal(AVMetadataKeySpaceQuickTimeMetadata));
    r27 = DYMsg(r25, @selector(setKey:), DYVal(AVMetadataQuickTimeMetadataKeyContentIdentifier));
    r28 = DYMsg(r25, @selector(setValue:), r2);
    r29 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 1);
    r30 = DYMsg(r24, @selector(setMetadata:), r29);
    r31 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r32 = DYMsg(r22, @selector(tracks));
    r33 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xf8), 16);
    if (!r33) goto label_0x4e29c8;

label_0x4e2610: ;

label_0x4e2614: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4e2624;
    r34 = DYCallSDK(objc_enumerationMutation, r32);

label_0x4e2624: ;
    r35 = DYMsg(v8[0], @selector(mediaType));
    r36 = DYMsg(r35, @selector(isEqualToString:), DYVal(AVMediaTypeVideo));
    if (!r36) goto label_0x4e2650;
    goto label_0x4e2678;

label_0x4e2650: ;
    r37 = DYMsg(v8[0], @selector(mediaType));
    r38 = DYMsg(r37, @selector(isEqualToString:), DYVal(AVMediaTypeAudio));
    if (!r38) goto label_0x4e27e4;

label_0x4e2678: ;
    r39 = DYMsg(objc_getClass("AVAssetReaderTrackOutput"), @selector(assetReaderTrackOutputWithTrack:outputSettings:), v8[0], 0);
    r40 = DYMsg(v8[0], @selector(formatDescriptions));
    r41 = DYMsg(r40, @selector(firstObject));
    r42 = DYMsg(v8[0], @selector(mediaType));
    r43 = DYMsg(objc_getClass("AVAssetWriterInput"), @selector(assetWriterInputWithMediaType:outputSettings:sourceFormatHint:), r42, 0, r41);
    r44 = DYMsg(r43, @selector(setExpectsMediaDataInRealTime:), 0);
    r45 = DYMsg(v8[0], @selector(mediaType));
    r46 = DYMsg(r45, @selector(isEqualToString:), DYVal(AVMediaTypeVideo));
    if (!r46) goto label_0x4e274c;
    if (!v8[0]) goto label_0x4e2728;
    r47 = DYMsg(v8[0], @selector(preferredTransform));
    goto label_0x4e2734;

label_0x4e2728: ;

label_0x4e2734: ;
    r48 = DYMsg(r43, @selector(setTransform:), &local_0x1b0);

label_0x4e274c: ;
    r49 = DYMsg(r23, @selector(canAddOutput:), r39);
    if (!r49) goto label_0x4e27dc;
    r50 = DYMsg(r24, @selector(canAddInput:), r43);
    if (!r50) goto label_0x4e27dc;
    r51 = DYMsg(r23, @selector(addOutput:), r39);
    r52 = DYMsg(r24, @selector(addInput:), r43);
    r53 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x278, 2);
    r54 = DYMsg(r31, @selector(addObject:), r53);
    if (!(0 & 1)) goto label_0x4e27c0;
    goto label_0x4e27dc;

label_0x4e27c0: ;
    r55 = DYMsg(v8[0], @selector(mediaType));
    r56 = DYMsg(r55, @selector(isEqualToString:), DYVal(AVMediaTypeVideo));
    if ((0 + 1) < r33) goto label_0x4e2614;
    r57 = DYMsg(r32, @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xf8), 16);
    if (r57) goto label_0x4e2610;
    if (!(r56 & 1)) goto label_0x4e29cc;
    r58 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"mdta/%@");
    r59 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1b0, &local_0x160, 2);
    r60 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x230, 1);
    r61 = DYCallSDK(CMMetadataFormatDescriptionCreateWithMetadataSpecifications, DYVal(kCFAllocatorDefault), 0x6d656278, r60, &local_0xa8);
    if (!0) goto label_0x4e29e0;
    r62 = DYMsg(objc_getClass("AVAssetWriterInput"), @selector(assetWriterInputWithMediaType:outputSettings:sourceFormatHint:), DYVal(AVMediaTypeMetadata), 0, 0);
    r63 = DYCallSDK(CFRelease, 0, 0x6d656278, DYVal(AVMediaTypeMetadata), 0);
    r64 = DYMsg(r24, @selector(canAddInput:), r62);
    if (!r64) goto label_0x4e29e8;
    r65 = DYMsg(r24, @selector(addInput:), r62);
    r66 = DYMsg(objc_getClass("AVAssetWriterInputMetadataAdaptor"), @selector(assetWriterInputMetadataAdaptorWithAssetWriterInput:), r62);
    goto label_0x4e29ec;
    r67 = DYCallSDK(CFRelease, r60, 0x6d656278, r62, 0);

label_0x4e2950: ;
    r68 = (DYVal(kCMMetadataBaseDataType_SInt8)[0x38][0x10])(DYVal(kCMMetadataBaseDataType_SInt8)[0x38], 0, 0, @"实况封面写入失败");
    if (stack_chk_guard != DYVal(kCMMetadataBaseDataType_SInt8)[0x38][0x10]) goto label_0x4e2db4;
    return r2;

label_0x4e2988: ;
    goto label_0x4e2994;

label_0x4e2990: ;

label_0x4e2994: ;
    r69 = DYMsg(v0, @selector(localizedDescription));
    return (@"无法读取实况视频")(&local_0x70, ((r69 == 0) ? DYVal(@"无法读取实况视频" ) : DYVal(r69)));
    goto label_0x4e2d74;

label_0x4e29cc: ;
    return (v8)(&local_0x70, @"实况视频没有视频轨");
    goto label_0x4e2d70;

label_0x4e29e0: ;
    goto label_0x4e29f0;

label_0x4e29e8: ;
    r70 = DYMsg(r69, @selector(startWriting));
    if (!r70) goto label_0x4e2cf0;
    r71 = DYMsg(r23, @selector(startReading));
    if (!(r71 & 1)) goto label_0x4e2cf0;
    r72 = DYMsg(r69, @selector(startSessionAtSourceTime:), &local_0x1b0);
    if (!0) goto label_0x4e2b30;
    r73 = DYMsg(objc_getClass("AVMutableMetadataItem"), @selector(metadataItem));
    r74 = DYMsg(r73, @selector(setKeySpace:), DYVal(AVMetadataKeySpaceQuickTimeMetadata));
    r75 = DYMsg(r73, @selector(setKey:), @"com.apple.quicktime.still-image-time");
    r76 = DYMsg(r73, @selector(setValue:), @(9007199261256542));
    r77 = DYMsg(r73, @selector(setDataType:), DYVal(kCMMetadataBaseDataType_SInt8));
    r78 = DYCallSDK(CMTimeMake, 0, 1000, DYVal(kCMMetadataBaseDataType_SInt8));
    r79 = DYCallSDK(CMTimeMake, 200, 0xbb8, DYVal(kCMMetadataBaseDataType_SInt8));
    r80 = DYCallSDK(CMTimeRangeMake, &local_0x160, &local_0x230, DYVal(kCMMetadataBaseDataType_SInt8));
    r81 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x270, 1);
    r82 = DYMsg(DYMsg(objc_getClass("AVTimedMetadataGroup"), @selector(alloc)), @selector(initWithItems:timeRange:), r81, &local_0x160);
    r83 = DYMsg(0, @selector(appendTimedMetadataGroup:), r82);
    r84 = DYMsg(0, @selector(assetWriterInput));
    r85 = DYMsg(r84, @selector(markAsFinished));

label_0x4e2b30: ;
    r86 = DYCallSDK(dispatch_group_create);
    r87 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x1b0, 16);
    if (!r87) goto label_0x4e2c6c;

label_0x4e2b74: ;

label_0x4e2b78: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4e2b88;
    r88 = DYCallSDK(objc_enumerationMutation, r31);

label_0x4e2b88: ;
    r89 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r90 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r91 = DYCallSDK(dispatch_queue_create, "com.dykiller.mediasave.livephoto", 0, 1);
    r92 = DYCallSDK(dispatch_group_enter, r86, 0, 1);
    r93 = DYMsg(r90, @selector(requestMediaDataWhenReadyOnQueue:usingBlock:), r91, &local_0x160);
    r94 = __Block_object_dispose(&local_0xa8, 8, r91, &local_0x160);
    if ((0 + 1) < r87) goto label_0x4e2b78;
    r95 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x230, &local_0x1b0, 16);
    if (r95) goto label_0x4e2b74;
    r96 = DYCallSDK(dispatch_get_global_queue, 17, 0, &local_0x230, &local_0x1b0);
    r97 = DYCallSDK(dispatch_group_notify, r86, r96, &local_0xa8, &local_0x1b0);
    goto label_0x4e2d64;

label_0x4e2cf0: ;
    r98 = DYMsg(r69, @selector(error));
    r99 = DYMsg(r98, @selector(localizedDescription));
    if (r99) goto label_0x4e2d44;
    r100 = DYMsg(r23, @selector(error));
    r101 = DYMsg(r100, @selector(localizedDescription));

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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKMediaDownloader")), @selector(init));
    if (!r1) goto label_0x4e0cc0;
    *(r1 + 0x10) = directory;
    r2 = DYMsg(objc_getClass("NSURLSessionConfiguration"), @selector(ephemeralSessionConfiguration));
    r3 = DYMsg(r2, @selector(setTimeoutIntervalForRequest:), directory);
    r4 = DYMsg(r2, @selector(setTimeoutIntervalForResource:), directory);
    r5 = DYMsg(r2, @selector(setHTTPMaximumConnectionsPerHost:), 4);
    r6 = DYMsg(objc_getClass("NSURLSession"), @selector(sessionWithConfiguration:), r2);
    *(r1 + 0x18) = r6;
    r7 = DYCallSDK(dispatch_queue_create, "com.dykiller.mediasave.download", 0, r2);
    *(r1 + 0x28) = r7;
    return r1;

label_0x4e0cc0: ;
    return (id)DYVal();
}

// [0x4e0cd0..0x4e0d3c]
- (double)fraction {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(task));
    if (!r1) goto label_0x4e0d2c;
    r2 = DYMsg(r1, @selector(countOfBytesExpectedToReceive));
    if (r2 < 1) goto label_0x4e0d2c;
    r3 = DYMsg(r1, @selector(countOfBytesReceived));
    r4 = DYMsg(r1, @selector(countOfBytesExpectedToReceive));
    return (0.0 / d0);

label_0x4e0d2c: ;
    return (double)DYVal();
}

// [0x4e0d3c..0x4e0d8c]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(setCancelled:), 1);
    r2 = DYMsg(self, @selector(task));
    r3 = DYMsg(r2, @selector(cancel));
    r4 = DYMsg(self, @selector(session));
    r5 = DYMsg(r4, @selector(invalidateAndCancel));
    return;
}

// [0x4e0d8c..0x4e0df8]
- (void)fetch:(id)fetch accept:(id)accept validate:(id /* block */)validate completion:(id /* block */)completion {
    DYVal r1, r2;
    DYVal v8;
    r1 = DYMsg(self, @selector(setTask:), 0);
    r2 = DYMsg(self, @selector(attempt:candidate:url:accept:validate:lastError:completion:), fetch, 0, 0, accept, validate, 0, v8);
    return;
}

// [0x4e0df8..0x4e1174]
- (void)attempt:(id)attempt candidate:(NSUInteger)candidate url:(NSUInteger)url accept:(id)accept validate:(id /* block */)validate lastError:(id)lastError completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x40, local_0x98;
    DYVal v0, v29, v8;
    r1 = DYMsg(self, @selector(cancelled));
    if (!r1) goto label_0x4e0e54;
    goto label_0x4e10c4;
    r2 = DYMsg(attempt, @selector(count));
    if (candidate >= r2) goto label_0x4e10b0;
    r3 = DYMsg(attempt, @selector(objectAtIndexedSubscript:), candidate);
    r4 = DYMsg(r3, @selector(urls));
    r5 = DYMsg(r4, @selector(count));
    if (url >= r5) goto label_0x4e10d4;
    r6 = DYMsg(r3, @selector(urls));
    r7 = DYMsg(r6, @selector(objectAtIndexedSubscript:), url);
    r8 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r7);
    if (!r8) goto label_0x4e1104;
    r9 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:), r8);
    r10 = DYMsg(accept, @selector(length));
    if (!r10) goto label_0x4e0f70;
    r11 = DYMsg(r9, @selector(setValue:forHTTPHeaderField:), accept, @"Accept");

label_0x4e0f70: ;
    r12 = DYMsg(self, @selector(directory));
    r13 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r14 = DYMsg(r13, @selector(UUIDString));
    r15 = DYMsg(r12, @selector(URLByAppendingPathComponent:), r14);
    *&local_0x98 = /* weak */ self;
    r16 = DYMsg(self, @selector(session));
    r17 = DYMsg(r16, @selector(downloadTaskWithRequest:completionHandler:), r9, &local_0x40);
    r18 = DYMsg(self, @selector(setTask:), r17);
    r19 = DYMsg(r17, @selector(resume));
    goto label_0x4e1118;

label_0x4e10b0: ;

label_0x4e10c4: ;
    r20 = (v8)(v29[0x10], 0, 0, 0);
    goto label_0x4e1138;

label_0x4e10d4: ;
    r21 = DYMsg(self, @selector(attempt:candidate:url:accept:validate:lastError:completion:), attempt, (r17 + 1), 0, accept, validate, lastError, v8);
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


@end
