// ============================================================================
//  DIPetdexPickerViewController.mm
//  Subsystem : DI / Features
//  Hierarchy : DIPetdexPickerViewController : UIViewController <UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, UITextFieldDelegate>
//  Layout    : Binary Class @ 0x8877f8 | Instance Size: 184 bytes
//  Members   : 23 ivars, 27 properties, 70 methods, 9 helper/hook funcs
//  Pref Keys : DYInsEnhancedMore_DownloadedPets_v1, DYInsEnhancedMore_PetName, DYInsEnhancedMore_PetSlug
//  Class Refs: DAITheme, DIPetdexGridCell, NSArray, NSCache, NSCharacterSet, NSData, NSDate, NSDictionary (+27 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3c6650..0x3c6834] // Refs: NSArray, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x3c6650(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x18, local_0x50, local_0x90;
    DYVal cond, stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3c66c0;
    r2 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg1, 0, 0);
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, arg1, 0);
    if (!(r4 & 1)) goto label_0x3c66c8;
    r5 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"pets");
    goto label_0x3c66d4;

label_0x3c66c0: ;
    goto label_0x3c67d0;
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r2, r6);
    r8 = DYMsg(((cond != 0) ? DYVal(r2 ) : DYVal(0)), @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r8) goto label_0x3c6794;

label_0x3c66fc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3c670c;
    r9 = DYCallSDK(objc_enumerationMutation, ((cond != 0) ? DYVal(r2 ) : DYVal(0)));

label_0x3c670c: ;
    r10 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x3c6744;
    r12 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"slug");
    r13 = DYMsg(r12, @selector(isEqualToString:), arg0[0x20]);
    if (r13) goto label_0x3c6768;
    if ((0 + 1) < r8) goto label_0x3c6700;
    r14 = DYMsg(((cond != 0) ? DYVal(r2 ) : DYVal(0)), @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r14) goto label_0x3c66fc;
    goto label_0x3c67c4;

label_0x3c6768: ;
    r15 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"spritesheetUrl");
    if (!r15) goto label_0x3c679c;
    goto label_0x3c67bc;

label_0x3c6794: ;
    goto label_0x3c67c4;

label_0x3c679c: ;
    r16 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"spritesheetPath");

label_0x3c67bc: ;
    r17 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x18);
    if (stack_chk_guard != &hook_or_fn_0x3c6834) goto label_0x3c6830;
    return @selector(iconOnlyMode);

label_0x3c6830: ;

label_0x3c66c8: ;
label_0x3c66d4: ;
label_0x3c6700: ;
label_0x3c6744: ;
label_0x3c67c4: ;
label_0x3c67d0: ;
    return (DYVal)DYVal();
}

// [0x3c6834..0x3c686c]
DYVal hook_or_fn_0x3c6834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v8;
    r1 = DYMsg(*(arg0 + 0x30), @selector(downloadAndApplyPet:spriteURLString:), arg2, ((v8 == 0) ? DYVal(@"" ) : DYVal(v8)));
    return *(arg0 + 0x30);
}

// [0x3c686c..0x3c6970]
DYVal hook_or_fn_0x3c686c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    if (arg3) goto label_0x3c689c;
    r1 = DYMsg(arg1, @selector(length));
    if (r1 > 0x7f) goto label_0x3c68e8;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x48, arg2, arg3);
    return arg1;

label_0x3c68e8: ;
    r3 = hook_or_fn_0x3bcc68(arg1);
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
    goto label_0x3c68d0;

label_0x3c689c: ;
label_0x3c68d0: ;
    return (DYVal)DYVal();
}

// [0x3c6970..0x3c69c8]
DYVal hook_or_fn_0x3c6970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setDownloadingSlug:), 0);
    r2 = DYMsg(*(arg0 + 0x20), @selector(collectionView));
    r3 = DYMsg(r2, @selector(reloadData));
    return hook_or_fn_0x3ba01c(@"下载桌宠失败", @"请稍后重试", 4, arg3);
}

// [0x3c69c8..0x3c6b10] // Keys: DYInsEnhancedMore_PetName, DYInsEnhancedMore_PetSlug | Refs: NSString, NSUserDefaults, UIImpactFeedbackGenerator
DYVal hook_or_fn_0x3c69c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    if (!*(arg0 + 0x40)) goto label_0x3c6b04;
    r1 = DYMsg(*(arg0 + 0x40), @selector(setDownloadingSlug:), 0);
    if (!arg0[0x20]) goto label_0x3c6adc;
    r2 = hook_or_fn_0x3c6b10(r1, v30, arg0[0x38], arg3);
    r3 = hook_or_fn_0x3bcc10(r2, v30, arg0[0x38], arg3);
    r4 = DYMsg(arg0[0x38], @selector(writeToFile:atomically:), r3, 1);
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(setObject:forKey:), arg0[0x30], @"DYInsEnhancedMore_PetSlug");
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(setObject:forKey:), arg0[0x28], @"DYInsEnhancedMore_PetName");
    g_data_0x88f348 = arg0[0x20];
    g_data_0x88bec9 = 1;
    r9 = hook_or_fn_0x3c6cd4(g_data_0x88f348, v30, arg0[0x28], @"DYInsEnhancedMore_PetName");
    r10 = hook_or_fn_0x4b5278(r9, v30, arg0[0x28], @"DYInsEnhancedMore_PetName");
    r11 = DYMsg(*(arg0 + 0x40), @selector(refreshTabAndChrome));
    r12 = DYMsg(*(arg0 + 0x40), @selector(collectionView));
    r13 = DYMsg(r12, @selector(reloadData));
    r14 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r15 = DYMsg(r14, @selector(impactOccurred));
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已换上桌宠 · %@");
    r17 = hook_or_fn_0x3ba01c(r16, 0, 2, @"DYInsEnhancedMore_PetName");
    goto label_0x3c6b04;

label_0x3c6adc: ;
    r18 = DYMsg(*(arg0 + 0x40), @selector(collectionView));
    r19 = DYMsg(r18, @selector(reloadData));
    r20 = hook_or_fn_0x3ba01c(@"精灵图解析失败", r16[0x28], 4);

label_0x3c6b04: ;
    return *(arg0 + 0x40);
}

// [0x3c6b10..0x3c6cd4] // Refs: NSDate, NSDictionary, NSMutableArray, NSNumber
DYVal hook_or_fn_0x3c6b10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x10, local_0x50, local_0x68, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x3c6cb4;
    r2 = DYMsg(arg2, @selector(length));
    if (!r2) goto label_0x3c6cb4;
    r3 = hook_or_fn_0x3bcb2c(arg0, arg1, arg2, v30);
    r4 = DYMsg(arg2, @selector(writeToFile:atomically:), r3, 1);
    r5 = hook_or_fn_0x3c6d6c(r3, arg1, r3, 1);
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r7 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x80, 16);
    if (!r7) goto label_0x3c6c00;

label_0x3c6bb4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3c6bc4;
    r8 = DYCallSDK(objc_enumerationMutation, r5);
    r9 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"slug");
    r10 = DYMsg(r9, @selector(isEqualToString:), arg0);
    if ((r10 & 1)) goto label_0x3c6be8;
    r11 = DYMsg(r6, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r7) goto label_0x3c6bb8;
    r12 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x80, 16);
    if (r12) goto label_0x3c6bb4;
    r13 = DYMsg(arg1, @selector(length));
    r14 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r15 = DYMsg(r14, @selector(timeIntervalSince1970));
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r17 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x50, 3);
    r18 = DYMsg(r6, @selector(insertObject:atIndex:), r17, 0);
    r19 = hook_or_fn_0x3c762c(r6, r17, 0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3c6cd0;
    return arg0;

label_0x3c6cd0: ;

label_0x3c6bb8: ;
label_0x3c6bc4: ;
label_0x3c6be8: ;
label_0x3c6c00: ;
label_0x3c6cb4: ;
    return (DYVal)DYVal();
}

// [0x3c6cd4..0x3c6cec]
DYVal hook_or_fn_0x3c6cd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x3c6cec, arg2, arg3);
}

// [0x3c6cec..0x3c6d6c] // GlobalBlock struct @ 0x74a638
DYVal __global_block_invoke_0x3c6cec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88f3a0, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x3c6d4c;

label_0x3c6d20: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3c6d30;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(refreshIcon));
    if ((0 + 1) < r2) goto label_0x3c6d24;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x3c6d20;
    r6 = hook_or_fn_0x3bba9c(r1, &local_0x0, &local_0x48);
    r7 = hook_or_fn_0x3bb500(r6, &local_0x0, &local_0x48);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3c6d68;
    return r7;

label_0x3c6d68: ;

label_0x3c6d24: ;
label_0x3c6d30: ;
label_0x3c6d4c: ;
    return (DYVal)DYVal();
}

// [0x3c6d6c..0x3c762c] // Keys: DYInsEnhancedMore_DownloadedPets_v1 | Refs: NSArray, NSData, NSDate, NSDictionary
DYVal hook_or_fn_0x3c6d6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109;
    DYVal local_0x100, local_0x140, local_0x180, local_0x198, local_0x1b0, local_0x1c8, local_0x1e0, local_0x260, local_0x2e0, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v29, v8;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r6 = hook_or_fn_0x3c76f4(r5, arg1, arg2, arg3);
    r7 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r6);
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x3c6e58;
    r9 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), r7, 0, 0);
    r10 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, r7, 0);
    goto label_0x3c6e5c;

label_0x3c6e58: ;
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, 0, r12);
    if (!(r13 & 1)) goto label_0x3c6f30;
    r14 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xe0), 16);
    if (!r14) goto label_0x3c6f2c;

label_0x3c6e94: ;

label_0x3c6e98: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3c6ea8;
    r15 = DYCallSDK(objc_enumerationMutation, 0);

label_0x3c6ea8: ;
    r16 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r16);
    if (!(r17 & 1)) goto label_0x3c6f10;
    r18 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"slug");
    r19 = DYMsg(objc_getClass("NSString"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, @"slug");
    if (!(r20 & 1)) goto label_0x3c6ef4;
    r21 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"slug");
    goto label_0x3c6ef8;

label_0x3c6ef4: ;
    r22 = DYMsg(0, @selector(length));
    if (!r22) goto label_0x3c6f0c;
    r23 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), v8[0], 0);
    if ((0 + 1) < r14) goto label_0x3c6e98;
    r24 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xe0), 16);
    if (r24) goto label_0x3c6e94;

label_0x3c6f30: ;
    r25 = DYMsg(r1, @selector(arrayForKey:), @"DYInsEnhancedMore_DownloadedPets_v1");
    r26 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r25, r26, @"DYInsEnhancedMore_DownloadedPets_v1");
    if (!(r27 & 1)) goto label_0x3c7064;
    r28 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x2e0, 16);
    if (!r28) goto label_0x3c705c;

label_0x3c6f90: ;

label_0x3c6f94: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3c6fa4;
    r29 = DYCallSDK(objc_enumerationMutation, r25);

label_0x3c6fa4: ;
    r30 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r31 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r30);
    if (!(r31 & 1)) goto label_0x3c7040;
    r32 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"slug");
    r33 = DYMsg(objc_getClass("NSString"), @selector(class));
    r34 = DYCallSDK(objc_opt_isKindOfClass, r32, r33, @"slug");
    if (!(r34 & 1)) goto label_0x3c6ff0;
    r35 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"slug");
    goto label_0x3c6ff4;

label_0x3c6ff0: ;
    r36 = DYMsg(0, @selector(length));
    if (!r36) goto label_0x3c703c;
    r37 = DYMsg(r4, @selector(containsObject:), 0);
    if ((r37 & 1)) goto label_0x3c703c;
    r38 = hook_or_fn_0x3bcb2c(0, 0);
    r39 = DYMsg(r2, @selector(fileExistsAtPath:), r38);
    if (!r39) goto label_0x3c703c;
    r40 = DYMsg(r4, @selector(addObject:), 0);
    r41 = DYMsg(r3, @selector(addObject:), v8[0]);
    if ((0 + 1) < r28) goto label_0x3c6f94;
    r42 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x2e0, 16);
    if (r42) goto label_0x3c6f90;
    r43 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, 0, r43, &local_0x100, &local_0x2e0);
    if (!(r44 & 1)) goto label_0x3c716c;
    r45 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x260, 16);
    if (!r45) goto label_0x3c7174;

label_0x3c7098: ;

label_0x3c709c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3c70ac;
    r46 = DYCallSDK(objc_enumerationMutation, 0);

label_0x3c70ac: ;
    r47 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r47);
    if (!(r48 & 1)) goto label_0x3c714c;
    r49 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"slug");
    r50 = DYMsg(objc_getClass("NSString"), @selector(class));
    r51 = DYCallSDK(objc_opt_isKindOfClass, r49, r50, @"slug");
    if (!(r51 & 1)) goto label_0x3c70f8;
    r52 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"slug");
    goto label_0x3c70fc;

label_0x3c70f8: ;
    r53 = DYMsg(0, @selector(length));
    if (!r53) goto label_0x3c7148;
    r54 = DYMsg(r4, @selector(containsObject:), 0);
    if ((r54 & 1)) goto label_0x3c7148;
    r55 = hook_or_fn_0x3bcb2c(0, 0);
    r56 = DYMsg(r2, @selector(fileExistsAtPath:), r55);
    if (!r56) goto label_0x3c7148;
    r57 = DYMsg(r4, @selector(addObject:), 0);
    r58 = DYMsg(r3, @selector(addObject:), v8[0]);
    if ((0 + 1) < r45) goto label_0x3c709c;
    r59 = DYMsg(0, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x260, 16);
    if (r59) goto label_0x3c7098;
    goto label_0x3c7178;

label_0x3c716c: ;
    goto label_0x3c717c;

label_0x3c7174: ;

label_0x3c717c: ;
    r60 = hook_or_fn_0x3bd0ec();
    r61 = DYMsg(r2, @selector(contentsOfDirectoryAtPath:error:), r60, 0);
    r62 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x1e0, 16);
    if (!r62) goto label_0x3c745c;

label_0x3c71dc: ;

label_0x3c71e4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3c71f4;
    r63 = DYCallSDK(objc_enumerationMutation, r61);

label_0x3c71f4: ;
    r64 = DYMsg(v8[0], @selector(pathExtension));
    r65 = DYMsg(r64, @selector(lowercaseString));
    r66 = DYMsg(r65, @selector(isEqualToString:), @"webp");
    if (!r66) goto label_0x3c7440;
    r67 = DYMsg(v8[0], @selector(stringByDeletingPathExtension));
    r68 = DYMsg(r67, @selector(length));
    if (!r68) goto label_0x3c7434;
    r69 = DYMsg(r4, @selector(containsObject:), r67);
    if ((r69 & 1)) goto label_0x3c7434;
    r70 = DYMsg(r60, @selector(stringByAppendingPathComponent:), v8[0]);
    r71 = DYMsg(r2, @selector(attributesOfItemAtPath:error:), r70, 0);
    r72 = DYMsg(r71, @selector(objectForKeyedSubscript:), r70);
    r73 = DYMsg(r5, @selector(objectForKeyedSubscript:), r67);
    r74 = DYMsg(r73, @selector(objectForKeyedSubscript:), @"displayName");
    r75 = DYMsg(objc_getClass("NSString"), @selector(class));
    r76 = DYCallSDK(objc_opt_isKindOfClass, r74, r75, @"displayName", 0);
    if (!(r76 & 1)) goto label_0x3c7318;
    r77 = DYMsg(r73, @selector(objectForKeyedSubscript:), @"displayName");
    r78 = DYMsg(r77, @selector(length));
    if (!r78) goto label_0x3c7318;
    r79 = DYMsg(r73, @selector(objectForKeyedSubscript:), @"displayName");
    goto label_0x3c736c;

label_0x3c7318: ;
    r80 = hook_or_fn_0x3bcad4();
    r81 = DYMsg(r67, @selector(isEqualToString:), r80);
    if (!(r81 & 1)) goto label_0x3c735c;
    r82 = hook_or_fn_0x3c7734(r81, r80);
    goto label_0x3c7364;
    if (!(r76 & 1)) goto label_0x3c7370;
    r83 = DYMsg(r4, @selector(addObject:), r67);
    if (r72) goto label_0x3c73c0;
    r84 = DYMsg(objc_getClass("NSDate"), @selector(date));

label_0x3c73c0: ;
    r85 = DYMsg(v0, @selector(timeIntervalSince1970));
    r86 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r87 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1c8, &local_0x1b0, 3);
    r88 = DYMsg(r3, @selector(addObject:), r87);
    if (r72) goto label_0x3c7418;
    if ((0 + 1) < r62) goto label_0x3c71e4;
    r89 = DYMsg(r61, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x1e0, 16);
    if (r89) goto label_0x3c71dc;

label_0x3c745c: ;
    r90 = hook_or_fn_0x3bcad4();
    r91 = DYMsg(r90, @selector(length));
    if (!r91) goto label_0x3c747c;
    r92 = DYMsg(r4, @selector(containsObject:), r90);
    if (!(r92 & 1)) goto label_0x3c74b0;

label_0x3c747c: ;
    if ((1 & 1)) goto label_0x3c75d0;
    r93 = DYMsg(r3, @selector(count));
    if (!r93) goto label_0x3c75ec;
    r94 = hook_or_fn_0x3c76f4(r93);
    r95 = DYMsg(r2, @selector(fileExistsAtPath:), r94);
    if (!(r95 & 1)) goto label_0x3c75d0;
    goto label_0x3c75ec;

label_0x3c74b0: ;
    r96 = hook_or_fn_0x3bcc10();
    r97 = hook_or_fn_0x3bcb2c(r90);
    r98 = DYMsg(r2, @selector(fileExistsAtPath:), r96);
    if (!r98) goto label_0x3c74fc;
    r99 = DYMsg(r2, @selector(fileExistsAtPath:), r97);
    if ((r99 & 1)) goto label_0x3c74fc;
    r100 = DYMsg(r2, @selector(copyItemAtPath:toPath:error:), r96, r97, 0);
    r101 = DYMsg(r2, @selector(fileExistsAtPath:), r97);
    if (!r101) goto label_0x3c75c4;
    r102 = hook_or_fn_0x3c7734(r101, r97, r97);
    r103 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r104 = DYMsg(r103, @selector(timeIntervalSince1970));
    r105 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r106 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x198, &local_0x180, 3);
    r107 = DYMsg(r3, @selector(insertObject:atIndex:), r106, 0);
    goto label_0x3c75d0;
    if (!(1 & 1)) goto label_0x3c7488;

label_0x3c75d0: ;
    r108 = DYMsg(r1, @selector(setObject:forKey:), r3, @"DYInsEnhancedMore_DownloadedPets_v1");
    r109 = hook_or_fn_0x3c7694(r3, r3, @"DYInsEnhancedMore_DownloadedPets_v1");
    if (stack_chk_guard != v8) goto label_0x3c7628;
    return r3;

label_0x3c7628: ;

label_0x3c6e5c: ;
label_0x3c6ef8: ;
label_0x3c6f0c: ;
label_0x3c6f10: ;
label_0x3c6f2c: ;
label_0x3c6ff4: ;
label_0x3c703c: ;
label_0x3c7040: ;
label_0x3c705c: ;
label_0x3c7064: ;
label_0x3c70fc: ;
label_0x3c7148: ;
label_0x3c714c: ;
label_0x3c7178: ;
label_0x3c735c: ;
label_0x3c7364: ;
label_0x3c736c: ;
label_0x3c7370: ;
label_0x3c7418: ;
label_0x3c7434: ;
label_0x3c7440: ;
label_0x3c7488: ;
label_0x3c74fc: ;
label_0x3c75c4: ;
label_0x3c75ec: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIPetdexPickerViewController

@implementation DIPetdexPickerViewController

// [0x3c2644..0x3c3d90]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal local_0x3f0;
    DYVal stack_chk_guard, v29;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIPetdexPickerViewController")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(self, @selector(setPets:), r5);
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r8 = DYMsg(self, @selector(setRankPets:), r7);
    r9 = hook_or_fn_0x3c6d6c(r7, @selector(viewDidLoad), r7);
    r10 = DYMsg(self, @selector(setDownloadedPets:), r9);
    r11 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r12 = DYMsg(self, @selector(setSelectedSlugs:), r11);
    r13 = DYMsg(objc_getClass("NSCache"), @selector(new));
    r14 = DYMsg(self, @selector(setPreviewCache:), r13);
    r15 = DYMsg(self, @selector(previewCache));
    r16 = DYMsg(r15, @selector(setCountLimit:), 240);
    r17 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), @"关闭桌宠", self, @selector(handleRightTopAction));
    self->_rightActionBtn = r17;
    r18 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x88), 1);
    r19 = DYMsg(objc_getClass("DAITheme"), @selector(buildDYinsTopBarForViewController:title:rightButtons:), self, @"Petdex 桌宠", r18);
    self->_topBar = r19;
    r20 = DYMsg(self, @selector(view));
    r21 = DYMsg(r20, @selector(addSubview:), self->_topBar);
    r22 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"在线精选", @"下载排行榜", @"已下载 (0)"]);
    self->_tabSegment = r22;
    r23 = DYMsg(self->_tabSegment, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r24 = DYMsg(self->_tabSegment, @selector(setSelectedSegmentIndex:), 0);
    r25 = DYMsg(objc_getClass("DAITheme"), @selector(monoSoftBg));
    r26 = DYMsg(self->_tabSegment, @selector(setBackgroundColor:), r25);
    r27 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r28 = DYMsg(self->_tabSegment, @selector(setSelectedSegmentTintColor:), r27);
    r29 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r30 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r27, @"Petdex 桌宠");
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x98), (v29 - 0xa8), 2);
    r32 = DYMsg(self->_tabSegment, @selector(setTitleTextAttributes:forState:), r31, 0);
    r33 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r34 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r31, 0);
    r35 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb8), (v29 - 0xc8), 2);
    r36 = DYMsg(self->_tabSegment, @selector(setTitleTextAttributes:forState:), r35, 4);
    r37 = DYMsg(self->_tabSegment, @selector(addTarget:action:forControlEvents:), self, @selector(handleTabChanged), 0x1000);
    r38 = DYMsg(self, @selector(view));
    r39 = DYMsg(r38, @selector(addSubview:), self->_tabSegment);
    r40 = DYMsg(objc_getClass("UIView"), @selector(new));
    r41 = DYMsg(r40, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r42 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r43 = DYMsg(r40, @selector(setBackgroundColor:), r42);
    r44 = DYMsg(r40, @selector(layer));
    r45 = DYMsg(r44, @selector(setCornerRadius:), 18);
    r46 = DYMsg(r40, @selector(layer));
    r47 = DYMsg(r46, @selector(setBorderWidth:), 18);
    r48 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r49 = DYMsg(r48, @selector(CGColor));
    r50 = DYMsg(r40, @selector(layer));
    r51 = DYMsg(r50, @selector(setBorderColor:), r49);
    r52 = DYMsg(self, @selector(view));
    r53 = DYMsg(r52, @selector(addSubview:), r40);
    r54 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r55 = DYMsg(objc_getClass("DAITheme"), @selector(amberSymbol:tint:), @"magnifyingglass", r54);
    r56 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithImage:), r55);
    r57 = DYMsg(r56, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r58 = DYMsg(r56, @selector(setContentMode:), 1);
    r59 = DYMsg(r40, @selector(addSubview:), r56);
    r60 = DYMsg(objc_getClass("UITextField"), @selector(new));
    self->_searchField = r60;
    r61 = DYMsg(self->_searchField, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r62 = DYMsg(self->_searchField, @selector(setPlaceholder:), @"搜索桌宠名称或作者");
    r63 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14);
    r64 = DYMsg(self->_searchField, @selector(setFont:), r63);
    r65 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r66 = DYMsg(self->_searchField, @selector(setTextColor:), r65);
    r67 = DYMsg(self->_searchField, @selector(setClearButtonMode:), 1);
    r68 = DYMsg(self->_searchField, @selector(setReturnKeyType:), 6);
    r69 = DYMsg(self->_searchField, @selector(setDelegate:), self);
    r70 = DYMsg(self->_searchField, @selector(addTarget:action:forControlEvents:), self, @selector(handleSearchChanged), 0x20000);
    r71 = DYMsg(r40, @selector(addSubview:), self->_searchField);
    r72 = DYMsg(objc_getClass("UICollectionViewFlowLayout"), @selector(new));
    r73 = DYMsg(r72, @selector(setMinimumInteritemSpacing:), self->_searchField);
    r74 = DYMsg(r72, @selector(setMinimumLineSpacing:), self->_searchField);
    r75 = DYMsg(r72, @selector(setSectionInset:), self->_searchField);
    r76 = DYMsg(DYMsg(objc_getClass("UICollectionView"), @selector(alloc)), @selector(initWithFrame:collectionViewLayout:), r72, @selector(handleSearchChanged));
    self->_collectionView = r76;
    r77 = DYMsg(self->_collectionView, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r78 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r79 = DYMsg(self->_collectionView, @selector(setBackgroundColor:), r78);
    r80 = DYMsg(self->_collectionView, @selector(setAlwaysBounceVertical:), 1);
    r81 = DYMsg(self->_collectionView, @selector(setKeyboardDismissMode:), 1);
    r82 = DYMsg(self->_collectionView, @selector(setDataSource:), self);
    r83 = DYMsg(self->_collectionView, @selector(setDelegate:), self);
    r84 = DYMsg(objc_getClass("DIPetdexGridCell"), @selector(class));
    r85 = DYMsg(self->_collectionView, @selector(registerClass:forCellWithReuseIdentifier:), r84, @"PetCell");
    r86 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleCellLongPress:));
    r87 = DYMsg(r86, @selector(setMinimumPressDuration:), self);
    r88 = DYMsg(self->_collectionView, @selector(addGestureRecognizer:), r86);
    r89 = DYMsg(self, @selector(view));
    r90 = DYMsg(r89, @selector(addSubview:), self->_collectionView);
    r91 = DYMsg(objc_getClass("UILabel"), @selector(new));
    self->_statusLabel = r91;
    r92 = DYMsg(self->_statusLabel, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r93 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 0, @selector(handleCellLongPress:));
    r94 = DYMsg(self->_statusLabel, @selector(setFont:), r93);
    r95 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r96 = DYMsg(self->_statusLabel, @selector(setTextColor:), r95);
    r97 = DYMsg(self->_statusLabel, @selector(setTextAlignment:), 1);
    r98 = DYMsg(self->_statusLabel, @selector(setNumberOfLines:), 0);
    r99 = DYMsg(self->_statusLabel, @selector(setHidden:), 1);
    r100 = DYMsg(self, @selector(view));
    r101 = DYMsg(r100, @selector(addSubview:), self->_statusLabel);
    r102 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 100);
    self->_loadingIndicator = r102;
    r103 = DYMsg(self->_loadingIndicator, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r104 = DYMsg(self->_loadingIndicator, @selector(setHidesWhenStopped:), 1);
    r105 = DYMsg(self, @selector(view));
    r106 = DYMsg(r105, @selector(addSubview:), self->_loadingIndicator);
    r107 = DYMsg(objc_getClass("UIView"), @selector(new));
    self->_editBar = r107;
    r108 = DYMsg(self->_editBar, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r109 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r110 = DYMsg(self->_editBar, @selector(setBackgroundColor:), r109);
    r111 = DYMsg(self->_editBar, @selector(layer));
    r112 = DYMsg(r111, @selector(setCornerRadius:), 22);
    r113 = DYMsg(self->_editBar, @selector(layer));
    r114 = DYMsg(r113, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r115 = DYMsg(self->_editBar, @selector(layer));
    r116 = DYMsg(r115, @selector(setBorderWidth:), 22);
    r117 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));
    r118 = DYMsg(r117, @selector(CGColor));
    r119 = DYMsg(self->_editBar, @selector(layer));
    r120 = DYMsg(r119, @selector(setBorderColor:), r118);
    r121 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r122 = DYMsg(r121, @selector(CGColor));
    r123 = DYMsg(self->_editBar, @selector(layer));
    r124 = DYMsg(r123, @selector(setShadowColor:), r122);
    r125 = DYMsg(self->_editBar, @selector(layer));
    r126 = DYMsg(r125, @selector(setShadowOpacity:), r122);
    r127 = DYMsg(self->_editBar, @selector(layer));
    r128 = DYMsg(r127, @selector(setShadowRadius:), r122);
    r129 = DYMsg(self->_editBar, @selector(layer));
    r130 = DYMsg(r129, @selector(setShadowOffset:), r122);
    r131 = DYMsg(self->_editBar, @selector(setHidden:), 1);
    r132 = DYMsg(self, @selector(view));
    r133 = DYMsg(r132, @selector(addSubview:), self->_editBar);
    r134 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_selectAllBtn = r134;
    r135 = DYMsg(self->_selectAllBtn, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r136 = DYMsg(self->_selectAllBtn, @selector(setTitle:forState:), @"全选", 0);
    r137 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"全选", 0);
    r138 = DYMsg(self->_selectAllBtn, @selector(titleLabel));
    r139 = DYMsg(r138, @selector(setFont:), r137);
    r140 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r141 = DYMsg(self->_selectAllBtn, @selector(setTitleColor:forState:), r140, 0);
    r142 = DYMsg(self->_selectAllBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleToggleSelectAll), 64);
    r143 = DYMsg(self->_editBar, @selector(addSubview:), self->_selectAllBtn);
    r144 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    self->_deleteSelectedBtn = r144;
    r145 = DYMsg(self->_deleteSelectedBtn, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r146 = DYMsg(self->_deleteSelectedBtn, @selector(setTitle:forState:), @"删除已选", 0);
    r147 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"删除已选", 0);
    r148 = DYMsg(self->_deleteSelectedBtn, @selector(titleLabel));
    r149 = DYMsg(r148, @selector(setFont:), r147);
    r150 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r151 = DYMsg(self->_deleteSelectedBtn, @selector(setTitleColor:forState:), r150, 0);
    r152 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r153 = DYMsg(self->_deleteSelectedBtn, @selector(setBackgroundColor:), r152);
    r154 = DYMsg(self->_deleteSelectedBtn, @selector(layer));
    r155 = DYMsg(r154, @selector(setCornerRadius:), 16);
    r156 = DYMsg(self->_deleteSelectedBtn, @selector(addTarget:action:forControlEvents:), self, @selector(handleDeleteSelected), 64);
    r157 = DYMsg(self->_editBar, @selector(addSubview:), self->_deleteSelectedBtn);
    r158 = DYMsg(self->_topBar, @selector(topAnchor));
    r159 = DYMsg(self, @selector(view));
    r160 = DYMsg(r159, @selector(topAnchor));
    r161 = DYMsg(r158, @selector(constraintEqualToAnchor:), r160);
    r162 = DYMsg(self->_topBar, @selector(leadingAnchor));
    r163 = DYMsg(self, @selector(view));
    r164 = DYMsg(r163, @selector(leadingAnchor));
    r165 = DYMsg(r162, @selector(constraintEqualToAnchor:), r164);
    r166 = DYMsg(self->_topBar, @selector(trailingAnchor));
    r167 = DYMsg(self, @selector(view));
    r168 = DYMsg(r167, @selector(trailingAnchor));
    r169 = DYMsg(r166, @selector(constraintEqualToAnchor:), r168);
    r170 = DYMsg(self->_topBar, @selector(bottomAnchor));
    r171 = DYMsg(self, @selector(view));
    r172 = DYMsg(r171, @selector(safeAreaLayoutGuide));
    r173 = DYMsg(r172, @selector(topAnchor));
    r174 = DYMsg(r170, @selector(constraintEqualToAnchor:constant:), r173, @selector(handleDeleteSelected));
    r175 = DYMsg(self->_tabSegment, @selector(topAnchor));
    r176 = DYMsg(self->_topBar, @selector(bottomAnchor));
    r177 = DYMsg(r175, @selector(constraintEqualToAnchor:constant:), r176, @selector(handleDeleteSelected));
    r178 = DYMsg(self->_tabSegment, @selector(leadingAnchor));
    r179 = DYMsg(self, @selector(view));
    r180 = DYMsg(r179, @selector(leadingAnchor));
    r181 = DYMsg(r178, @selector(constraintEqualToAnchor:constant:), r180, @selector(handleDeleteSelected));
    r182 = DYMsg(self->_tabSegment, @selector(trailingAnchor));
    r183 = DYMsg(self, @selector(view));
    r184 = DYMsg(r183, @selector(trailingAnchor));
    r185 = DYMsg(r182, @selector(constraintEqualToAnchor:constant:), r184, @selector(handleDeleteSelected));
    r186 = DYMsg(self->_tabSegment, @selector(heightAnchor));
    r187 = DYMsg(r186, @selector(constraintEqualToConstant:), r184);
    r188 = DYMsg(r40, @selector(topAnchor));
    r189 = DYMsg(self->_tabSegment, @selector(bottomAnchor));
    r190 = DYMsg(r188, @selector(constraintEqualToAnchor:constant:), r189, @selector(handleDeleteSelected));
    r191 = DYMsg(r40, @selector(leadingAnchor));
    r192 = DYMsg(self, @selector(view));
    r193 = DYMsg(r192, @selector(leadingAnchor));
    r194 = DYMsg(r191, @selector(constraintEqualToAnchor:constant:), r193, @selector(handleDeleteSelected));
    r195 = DYMsg(r40, @selector(trailingAnchor));
    r196 = DYMsg(self, @selector(view));
    r197 = DYMsg(r196, @selector(trailingAnchor));
    r198 = DYMsg(r195, @selector(constraintEqualToAnchor:constant:), r197, @selector(handleDeleteSelected));
    r199 = DYMsg(r40, @selector(heightAnchor));
    r200 = DYMsg(r199, @selector(constraintEqualToConstant:), r197);
    r201 = DYMsg(r56, @selector(leadingAnchor));
    r202 = DYMsg(r40, @selector(leadingAnchor));
    r203 = DYMsg(r201, @selector(constraintEqualToAnchor:constant:), r202, @selector(handleDeleteSelected));
    r204 = DYMsg(r56, @selector(centerYAnchor));
    r205 = DYMsg(r40, @selector(centerYAnchor));
    r206 = DYMsg(r204, @selector(constraintEqualToAnchor:), r205);
    r207 = DYMsg(r56, @selector(widthAnchor));
    r208 = DYMsg(r207, @selector(constraintEqualToConstant:), r205);
    r209 = DYMsg(r56, @selector(heightAnchor));
    r210 = DYMsg(r209, @selector(constraintEqualToConstant:), r205);
    r211 = DYMsg(self->_searchField, @selector(leadingAnchor));
    r212 = DYMsg(r56, @selector(trailingAnchor));
    r213 = DYMsg(r211, @selector(constraintEqualToAnchor:constant:), r212, @selector(handleDeleteSelected));
    r214 = DYMsg(self->_searchField, @selector(trailingAnchor));
    r215 = DYMsg(r40, @selector(trailingAnchor));
    r216 = DYMsg(r214, @selector(constraintEqualToAnchor:constant:), r215, @selector(handleDeleteSelected));
    r217 = DYMsg(self->_searchField, @selector(topAnchor));
    r218 = DYMsg(r40, @selector(topAnchor));
    r219 = DYMsg(r217, @selector(constraintEqualToAnchor:), r218);
    r220 = DYMsg(self->_searchField, @selector(bottomAnchor));
    r221 = DYMsg(r40, @selector(bottomAnchor));
    r222 = DYMsg(r220, @selector(constraintEqualToAnchor:), r221);
    r223 = DYMsg(self->_collectionView, @selector(topAnchor));
    r224 = DYMsg(r40, @selector(bottomAnchor));
    r225 = DYMsg(r223, @selector(constraintEqualToAnchor:constant:), r224, @selector(handleDeleteSelected));
    r226 = DYMsg(self->_collectionView, @selector(leadingAnchor));
    r227 = DYMsg(self, @selector(view));
    r228 = DYMsg(r227, @selector(leadingAnchor));
    r229 = DYMsg(r226, @selector(constraintEqualToAnchor:), r228);
    r230 = DYMsg(self->_collectionView, @selector(trailingAnchor));
    r231 = DYMsg(self, @selector(view));
    r232 = DYMsg(r231, @selector(trailingAnchor));
    r233 = DYMsg(r230, @selector(constraintEqualToAnchor:), r232);
    r234 = DYMsg(self->_collectionView, @selector(bottomAnchor));
    r235 = DYMsg(self, @selector(view));
    r236 = DYMsg(r235, @selector(bottomAnchor));
    r237 = DYMsg(r234, @selector(constraintEqualToAnchor:), r236);
    r238 = DYMsg(self->_statusLabel, @selector(centerXAnchor));
    r239 = DYMsg(self->_collectionView, @selector(centerXAnchor));
    r240 = DYMsg(r238, @selector(constraintEqualToAnchor:), r239);
    r241 = DYMsg(self->_statusLabel, @selector(centerYAnchor));
    r242 = DYMsg(self->_collectionView, @selector(centerYAnchor));
    r243 = DYMsg(r241, @selector(constraintEqualToAnchor:), r242);
    r244 = DYMsg(self->_statusLabel, @selector(leadingAnchor));
    r245 = DYMsg(self, @selector(view));
    r246 = DYMsg(r245, @selector(leadingAnchor));
    r247 = DYMsg(r244, @selector(constraintGreaterThanOrEqualToAnchor:constant:), r246, @selector(handleDeleteSelected));
    r248 = DYMsg(self->_loadingIndicator, @selector(centerXAnchor));
    r249 = DYMsg(self->_collectionView, @selector(centerXAnchor));
    r250 = DYMsg(r248, @selector(constraintEqualToAnchor:), r249);
    r251 = DYMsg(self->_loadingIndicator, @selector(centerYAnchor));
    r252 = DYMsg(self->_collectionView, @selector(centerYAnchor));
    r253 = DYMsg(r251, @selector(constraintEqualToAnchor:), r252);
    r254 = DYMsg(self->_editBar, @selector(leadingAnchor));
    r255 = DYMsg(self, @selector(view));
    r256 = DYMsg(r255, @selector(leadingAnchor));
    r257 = DYMsg(r254, @selector(constraintEqualToAnchor:constant:), r256, @selector(handleDeleteSelected));
    r258 = DYMsg(self->_editBar, @selector(trailingAnchor));
    r259 = DYMsg(self, @selector(view));
    r260 = DYMsg(r259, @selector(trailingAnchor));
    r261 = DYMsg(r258, @selector(constraintEqualToAnchor:constant:), r260, @selector(handleDeleteSelected));
    r262 = DYMsg(self->_editBar, @selector(bottomAnchor));
    r263 = DYMsg(self, @selector(view));
    r264 = DYMsg(r263, @selector(safeAreaLayoutGuide));
    r265 = DYMsg(r264, @selector(bottomAnchor));
    r266 = DYMsg(r262, @selector(constraintEqualToAnchor:constant:), r265, @selector(handleDeleteSelected));
    r267 = DYMsg(self->_editBar, @selector(heightAnchor));
    r268 = DYMsg(r267, @selector(constraintEqualToConstant:), r265);
    r269 = DYMsg(self->_selectAllBtn, @selector(leadingAnchor));
    r270 = DYMsg(self->_editBar, @selector(leadingAnchor));
    r271 = DYMsg(r269, @selector(constraintEqualToAnchor:constant:), r270, @selector(handleDeleteSelected));
    r272 = DYMsg(self->_selectAllBtn, @selector(centerYAnchor));
    r273 = DYMsg(self->_editBar, @selector(centerYAnchor));
    r274 = DYMsg(r272, @selector(constraintEqualToAnchor:), r273);
    r275 = DYMsg(self->_deleteSelectedBtn, @selector(trailingAnchor));
    r276 = DYMsg(self->_editBar, @selector(trailingAnchor));
    r277 = DYMsg(r275, @selector(constraintEqualToAnchor:constant:), r276, @selector(handleDeleteSelected));
    r278 = DYMsg(self->_deleteSelectedBtn, @selector(centerYAnchor));
    r279 = DYMsg(self->_editBar, @selector(centerYAnchor));
    r280 = DYMsg(r278, @selector(constraintEqualToAnchor:), r279);
    r281 = DYMsg(self->_deleteSelectedBtn, @selector(heightAnchor));
    r282 = DYMsg(r281, @selector(constraintEqualToConstant:), r279);
    r283 = DYMsg(self->_deleteSelectedBtn, @selector(widthAnchor));
    r284 = DYMsg(r283, @selector(constraintGreaterThanOrEqualToConstant:), r279);
    r285 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3f0, 39);
    r286 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r285);
    r287 = DYMsg(self, @selector(refreshTabAndChrome));
    r288 = DYMsg(self, @selector(fetchPetsReset:), 1);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3c3d8c;
    return;

label_0x3c3d8c: ;
    return;
}

// [0x3c3d90..0x3c3ddc]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIPetdexPickerViewController")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    return;
}

// [0x3c3ddc..0x3c3fd8]
- (id)filteredDownloadedPets {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(currentQuery));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x3c3fac;
    r3 = DYMsg(self, @selector(currentQuery));
    r4 = DYMsg(r3, @selector(lowercaseString));
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(self, @selector(downloadedPets));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r7) goto label_0x3c3fa0;

label_0x3c3e7c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3c3e8c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x3c3e8c: ;
    r9 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"displayName");
    r10 = DYMsg(objc_getClass("NSString"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, @"displayName");
    if (!(r11 & 1)) goto label_0x3c3ee0;
    r12 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"displayName");
    r13 = DYMsg(r12, @selector(lowercaseString));
    r14 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"slug");
    r15 = DYMsg(objc_getClass("NSString"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, @"slug");
    if (!(r16 & 1)) goto label_0x3c3f5c;
    r17 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"slug");
    r18 = DYMsg(r17, @selector(lowercaseString));
    r19 = DYMsg(r13, @selector(containsString:), r4);
    if ((r19 & 1)) goto label_0x3c3f78;
    r20 = DYMsg(r18, @selector(containsString:), r4);
    if (!r20) goto label_0x3c3f80;

label_0x3c3f78: ;
    r21 = DYMsg(r5, @selector(addObject:), v8[0]);
    if ((0 + 1) < r7) goto label_0x3c3e80;
    r22 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r22) goto label_0x3c3e7c;
    goto label_0x3c3fc0;

label_0x3c3fac: ;
    r23 = DYMsg(@"displayName", @selector(downloadedPets));
    if (stack_chk_guard != v8) goto label_0x3c3fd4;
    return r23;

label_0x3c3fd4: ;

label_0x3c3e80: ;
label_0x3c3ee0: ;
label_0x3c3f5c: ;
label_0x3c3f80: ;
label_0x3c3fa0: ;
label_0x3c3fc0: ;
    return (id)DYVal();
}

// [0x3c3fd8..0x3c4040]
- (id)activeDisplayList {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DYMsg(self, @selector(activeTab));
    if (r1 != 2) goto label_0x3c4008;
    r2 = DYMsg(self, @selector(filteredDownloadedPets));
    goto label_0x3c4038;
    r3 = DYMsg(self, @selector(activeTab));
    if (r3 != 1) goto label_0x3c4028;
    r4 = DYMsg(self, @selector(rankPets));
    goto label_0x3c4038;

label_0x3c4028: ;
    r5 = DYMsg(self, @selector(pets));

label_0x3c4038: ;
    return v0;

label_0x3c4008: ;
    return (id)DYVal();
}

// [0x3c4040..0x3c4074]
- (id)onlineListForTab:(NSInteger)onlineListForTab {
    DYVal r1, r2;
    DYVal v0;
    if (onlineListForTab != 1) goto label_0x3c4060;
    r1 = DYMsg(self, @selector(rankPets));
    goto label_0x3c406c;

label_0x3c4060: ;
    r2 = DYMsg(v0, @selector(pets));

label_0x3c406c: ;
    return v0;
}

// [0x3c4074..0x3c40a8]
- (id)cursorForTab:(NSInteger)cursorForTab {
    DYVal r1, r2;
    DYVal v0;
    if (cursorForTab != 1) goto label_0x3c4094;
    r1 = DYMsg(self, @selector(rankNextCursor));
    goto label_0x3c40a0;

label_0x3c4094: ;
    r2 = DYMsg(v0, @selector(nextCursor));

label_0x3c40a0: ;
    return v0;
}

// [0x3c40a8..0x3c40b8]
- (void)setCursor:(id)cursor forTab:(NSInteger)forTab {
    DYVal v0, v2;
    if (forTab != 1) goto label_0x3c40b4;
    DYMsg(self, @selector(setRankNextCursor:), cursor);
    return;

label_0x3c40b4: ;
    DYMsg(v0, @selector(setNextCursor:), v2);
    return;
}

// [0x3c40b8..0x3c44a0]
- (void)refreshTabAndChrome {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal v30;
    double d0 = 0.0;
    r1 = hook_or_fn_0x3c6d6c(self, v30);
    r2 = DYMsg(self, @selector(setDownloadedPets:), r1);
    r3 = DYMsg(self, @selector(tabSegment));
    r4 = DYMsg(self, @selector(downloadedPets));
    r5 = DYMsg(r4, @selector(count));
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已下载 (%lu)");
    r7 = DYMsg(r3, @selector(setTitle:forSegmentAtIndex:), r6, 2);
    r8 = DYMsg(self, @selector(activeTab));
    if (r8 != 2) goto label_0x3c41b8;
    r9 = DYMsg(self, @selector(downloadedPets));
    r10 = DYMsg(r9, @selector(count));
    r11 = DYMsg(self, @selector(rightActionBtn));
    r12 = DYMsg(r11, @selector(setHidden:), (r10 == 0));
    r13 = DYMsg(self, @selector(rightActionBtn));
    r14 = DYMsg(self, @selector(multiSelectMode));
    goto label_0x3c4220;
    r15 = DYMsg(self, @selector(setMultiSelectMode:), 0);
    r16 = DYMsg(self, @selector(selectedSlugs));
    r17 = DYMsg(r16, @selector(removeAllObjects));
    r18 = hook_or_fn_0x3bcad4(r16, v30, 0, 2);
    r19 = DYMsg(self, @selector(rightActionBtn));
    r20 = DYMsg(r19, @selector(setHidden:), (r18 == 0));
    r21 = DYMsg(self, @selector(rightActionBtn));
    r22 = DYMsg(r21, @selector(setTitle:forState:), @"关闭桌宠", 0);
    r23 = DYMsg(self, @selector(activeTab));
    if (r23 != 2) goto label_0x3c4240;
    r24 = DYMsg(self, @selector(multiSelectMode));
    goto label_0x3c4244;

label_0x3c4240: ;

label_0x3c4244: ;
    r25 = DYMsg(self, @selector(editBar));
    r26 = DYMsg(r25, @selector(setHidden:), 1);
    r27 = DYMsg(self, @selector(editBar));
    r28 = DYMsg(r27, @selector(isHidden));
    if ((r28 & 1)) goto label_0x3c4384;
    r29 = DYMsg(self, @selector(activeDisplayList));
    r30 = DYMsg(r29, @selector(count));
    r31 = DYMsg(self, @selector(selectedSlugs));
    r32 = DYMsg(r31, @selector(count));
    r33 = DYMsg(self, @selector(selectAllBtn));
    r34 = DYMsg(r33, @selector(setTitle:forState:), (((r30 - 1) < r32) ? @"取消全选" : @"全选"), 0);
    r35 = DYMsg(self, @selector(deleteSelectedBtn));
    if (!r32) goto label_0x3c431c;
    r36 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"删除已选 (%lu)");
    goto label_0x3c4324;

label_0x3c431c: ;
    r37 = DYMsg(r35, @selector(setTitle:forState:), @"删除已选", 0);
    if (!r32) goto label_0x3c433c;
    goto label_0x3c4344;

label_0x3c433c: ;

label_0x3c4344: ;
    r38 = DYMsg(self, @selector(deleteSelectedBtn));
    r39 = DYMsg(r38, @selector(setAlpha:), d0);
    r40 = DYMsg(self, @selector(deleteSelectedBtn));
    r41 = DYMsg(r40, @selector(setEnabled:), (r32 != 0));
    r42 = DYMsg(self, @selector(activeTab));
    if (r42 != 2) goto label_0x3c442c;
    r43 = DYMsg(self, @selector(loadingIndicator));
    r44 = DYMsg(r43, @selector(stopAnimating));
    r45 = DYMsg(self, @selector(activeDisplayList));
    r46 = DYMsg(r45, @selector(count));
    r47 = DYMsg(self, @selector(statusLabel));
    r48 = DYMsg(r47, @selector(setHidden:), (r46 != 0));
    r49 = DYMsg(r45, @selector(count));
    if (r49) goto label_0x3c4474;
    r50 = DYMsg(self, @selector(downloadedPets));
    r51 = DYMsg(r50, @selector(count));
    r52 = DYMsg(self, @selector(statusLabel));
    r53 = DYMsg(r52, @selector(setText:), ((r51 == 0) ? DYVal(@"还没有已下载的桌宠" ) : DYVal(@"没有匹配的已下载桌宠")));
    goto label_0x3c4470;
    r54 = DYMsg(r52, @selector(activeTab));
    r55 = DYMsg(r52, @selector(onlineListForTab:), r54);
    r56 = DYMsg(r55, @selector(count));
    if (r56) goto label_0x3c4454;
    r57 = DYMsg(r52, @selector(isLoading));
    if (!(r57 & 1)) goto label_0x3c4480;

label_0x3c4454: ;

label_0x3c4458: ;
    r58 = DYMsg(r52, @selector(statusLabel));
    r59 = DYMsg(r58, @selector(setHidden:), 1);

label_0x3c4474: ;
    return;

label_0x3c4480: ;
    r60 = DYMsg(r52, @selector(statusLabel));
    r61 = DYMsg(r60, @selector(setText:), @"没有找到匹配的桌宠");
    goto label_0x3c4458;

label_0x3c41b8: ;
label_0x3c4220: ;
label_0x3c4324: ;
label_0x3c4384: ;
label_0x3c442c: ;
label_0x3c4470: ;
    return;
}

// [0x3c44a0..0x3c4570]
- (void)handleTabChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(self, @selector(tabSegment));
    r2 = DYMsg(r1, @selector(selectedSegmentIndex));
    r3 = DYMsg(self, @selector(setActiveTab:), r2);
    r4 = DYMsg(self, @selector(activeTab));
    if (r4 == 2) goto label_0x3c44fc;
    r5 = DYMsg(self, @selector(setMultiSelectMode:), 0);
    r6 = DYMsg(self, @selector(selectedSlugs));
    r7 = DYMsg(r6, @selector(removeAllObjects));
    r8 = DYMsg(self, @selector(refreshTabAndChrome));
    r9 = DYMsg(self, @selector(activeTab));
    if (r9 == 2) goto label_0x3c452c;
    r10 = DYMsg(self, @selector(activeTab));
    r11 = DYMsg(self, @selector(onlineListForTab:), r10);
    r12 = DYMsg(r11, @selector(count));
    if (!r12) goto label_0x3c454c;

label_0x3c452c: ;
    r13 = DYMsg(self, @selector(collectionView));
    r14 = DYMsg(r13, @selector(reloadData));
    return;

label_0x3c454c: ;
    r15 = DYMsg(r13, @selector(searchToken));
    r16 = DYMsg(r13, @selector(setSearchToken:), (r15 + 1));
    DYMsg(r13, @selector(fetchPetsReset:), 1);
    return;

label_0x3c44fc: ;
    return;
}

// [0x3c4570..0x3c46d0] // Keys: DYInsEnhancedMore_PetName, DYInsEnhancedMore_PetSlug
- (void)handleRightTopAction {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v0, v2;
    r1 = DYMsg(self, @selector(activeTab));
    if (r1 != 2) goto label_0x3c45e0;
    r2 = DYMsg(self, @selector(multiSelectMode));
    r3 = DYMsg(self, @selector(setMultiSelectMode:), v2);
    r4 = DYMsg(self, @selector(multiSelectMode));
    if ((r4 & 1)) goto label_0x3c45bc;
    r5 = DYMsg(self, @selector(selectedSlugs));
    r6 = DYMsg(r5, @selector(removeAllObjects));
    r7 = DYMsg(self, @selector(refreshTabAndChrome));
    r8 = DYMsg(self, @selector(collectionView));
    r9 = DYMsg(r8, @selector(reloadData));
    return;
    r10 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r11 = DYMsg(0, @selector(length));
    if (!r11) goto label_0x3c4668;
    r12 = DYMsg(0, @selector(length));
    if (!r12) goto label_0x3c4668;
    r13 = hook_or_fn_0x3c6b10(0, 0, 0);
    r14 = hook_or_fn_0x3bcc10(r13, 0, 0);
    r15 = DYMsg(0, @selector(writeToFile:atomically:), r14, 1);
    r16 = DYMsg(r10, @selector(setObject:forKey:), 0, @"DYInsEnhancedMore_PetSlug");
    r17 = DYMsg(0, @selector(length));
    r18 = DYMsg(r10, @selector(setObject:forKey:), 0, @"DYInsEnhancedMore_PetName");
    r19 = hook_or_fn_0x3bcc68(0, 0, 0, @"DYInsEnhancedMore_PetName");
    goto label_0x3c4684;

label_0x3c4668: ;
    r20 = DYMsg(r10, @selector(removeObjectForKey:), @"DYInsEnhancedMore_PetSlug");
    r21 = DYMsg(r10, @selector(removeObjectForKey:), @"DYInsEnhancedMore_PetName");

label_0x3c4684: ;
    g_data_0x88f348 = v0;
    g_data_0x88bec9 = 1;
    r22 = hook_or_fn_0x3c6cd4(g_data_0x88f348);
    r23 = hook_or_fn_0x4b5278(r10);
    r24 = DYMsg(r8, @selector(refreshTabAndChrome));
    r25 = DYMsg(r8, @selector(collectionView));
    r26 = DYMsg(r25, @selector(reloadData));
    hook_or_fn_0x3ba01c(@"已关闭 Petdex 桌宠", 0, 2);
    return;

label_0x3c45bc: ;
label_0x3c45e0: ;
    return;
}

// [0x3c46d0..0x3c487c]
- (void)handleCellLongPress:(id)handleCellLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal v30;
    r1 = DYMsg(handleCellLongPress, @selector(state));
    if (r1 != 1) goto label_0x3c4870;
    r2 = DYMsg(self, @selector(collectionView));
    r3 = DYMsg(handleCellLongPress, @selector(locationInView:), r2);
    r4 = DYMsg(self, @selector(collectionView));
    r5 = DYMsg(r4, @selector(indexPathForItemAtPoint:), r2);
    if (!r5) goto label_0x3c486c;
    r6 = DYMsg(self, @selector(activeDisplayList));
    r7 = DYMsg(r5, @selector(item));
    if (((r7 >> 63) & 1)) goto label_0x3c4868;
    r8 = DYMsg(r5, @selector(item));
    r9 = DYMsg(r6, @selector(count));
    if (r8 >= r9) goto label_0x3c4868;
    r10 = DYMsg(r5, @selector(item));
    r11 = DYMsg(r6, @selector(objectAtIndexedSubscript:), r10);
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"slug");
    r13 = DYMsg(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), @selector(length));
    if (!r13) goto label_0x3c4864;
    r14 = DYMsg(self, @selector(activeTab));
    if (r14 == 2) goto label_0x3c4810;
    r15 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r16 = hook_or_fn_0x3bcb2c(((r12 == 0) ? DYVal(@"" ) : DYVal(r12)), v30, @"slug");
    r17 = DYMsg(r15, @selector(fileExistsAtPath:), r16);
    if (!r17) goto label_0x3c4864;
    r18 = DYMsg(self, @selector(setActiveTab:), 2);
    r19 = DYMsg(self, @selector(tabSegment));
    r20 = DYMsg(r19, @selector(setSelectedSegmentIndex:), 2);
    r21 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r22 = DYMsg(r21, @selector(impactOccurred));
    r23 = DYMsg(self, @selector(setMultiSelectMode:), 1);
    r24 = DYMsg(self, @selector(selectedSlugs));
    r25 = DYMsg(r24, @selector(addObject:), ((r12 == 0) ? DYVal(@"" ) : DYVal(r12)));
    r26 = DYMsg(self, @selector(refreshTabAndChrome));
    r27 = DYMsg(self, @selector(collectionView));
    r28 = DYMsg(r27, @selector(reloadData));

label_0x3c4870: ;
    return;

label_0x3c4810: ;
label_0x3c4864: ;
label_0x3c4868: ;
label_0x3c486c: ;
    return;
}

// [0x3c487c..0x3c49ac]
- (void)handleToggleSelectAll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(activeDisplayList));
    r2 = DYMsg(self, @selector(selectedSlugs));
    r3 = DYMsg(r2, @selector(count));
    r4 = DYMsg(r1, @selector(count));
    if (r3 >= r4) goto label_0x3c48cc;
    goto label_0x3c48f4;
    r5 = DYMsg(r1, @selector(count));
    if (!r5) goto label_0x3c48f4;
    r6 = DYMsg(self, @selector(selectedSlugs));
    r7 = DYMsg(r6, @selector(removeAllObjects));
    goto label_0x3c4970;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r8) goto label_0x3c496c;

label_0x3c4910: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3c4920;
    r9 = DYCallSDK(objc_enumerationMutation, r1);
    r10 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"slug");
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x3c4954;
    r12 = DYMsg(self, @selector(selectedSlugs));
    r13 = DYMsg(r12, @selector(addObject:), r10);
    if ((0 + 1) < r8) goto label_0x3c4914;
    r14 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r14) goto label_0x3c4910;

label_0x3c496c: ;

label_0x3c4970: ;
    r15 = DYMsg(self, @selector(refreshTabAndChrome));
    r16 = DYMsg(self, @selector(collectionView));
    r17 = DYMsg(r16, @selector(reloadData));
    if (stack_chk_guard != v8) goto label_0x3c49a8;
    return;

label_0x3c49a8: ;

label_0x3c48cc: ;
label_0x3c48f4: ;
label_0x3c4914: ;
label_0x3c4920: ;
label_0x3c4954: ;
    return;
}

// [0x3c49ac..0x3c4c84] // Keys: DYInsEnhancedMore_PetName, DYInsEnhancedMore_PetSlug
- (void)handleDeleteSelected {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(self, @selector(selectedSlugs));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x3c4c6c;
    r3 = DYMsg(self, @selector(selectedSlugs));
    r4 = DYMsg(r3, @selector(copy));
    r5 = DYMsg(r4, @selector(count));
    r6 = DYMsg(r4, @selector(count));
    if (!r6) goto label_0x3c4be8;
    r7 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r8 = hook_or_fn_0x3bcad4(r7, v30);
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r9) goto label_0x3c4ab4;

label_0x3c4a50: ;

label_0x3c4a54: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3c4a64;
    r10 = DYCallSDK(objc_enumerationMutation, r4);

label_0x3c4a64: ;
    r11 = hook_or_fn_0x3bcb2c(v8[0]);
    r12 = DYMsg(r7, @selector(removeItemAtPath:error:), r11, 0);
    r13 = DYMsg(r8, @selector(length));
    if (!r13) goto label_0x3c4a98;
    r14 = DYMsg(r8, @selector(isEqualToString:), v8[0]);
    if ((0 + 1) < r9) goto label_0x3c4a54;
    r15 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r15) goto label_0x3c4a50;
    goto label_0x3c4ab8;

label_0x3c4ab4: ;

label_0x3c4ab8: ;
    r16 = hook_or_fn_0x3c6d6c(r4);
    r17 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r18 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r18) goto label_0x3c4b6c;

label_0x3c4b0c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3c4b1c;
    r19 = DYCallSDK(objc_enumerationMutation, r16);

label_0x3c4b1c: ;
    r20 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"slug");
    r21 = DYMsg(r20, @selector(length));
    if (!r21) goto label_0x3c4b50;
    r22 = DYMsg(r4, @selector(containsObject:), r20);
    if ((r22 & 1)) goto label_0x3c4b50;
    r23 = DYMsg(r17, @selector(addObject:), v8[0]);
    if ((0 + 1) < r18) goto label_0x3c4b10;
    r24 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r24) goto label_0x3c4b0c;
    r25 = hook_or_fn_0x3c762c(r17, &local_0x30, &local_0xb0);
    if (!(0 & 1)) goto label_0x3c4bd0;
    r26 = hook_or_fn_0x3bcc10(r25, &local_0x30, &local_0xb0);
    r27 = DYMsg(r7, @selector(removeItemAtPath:error:), r26, 0);
    r28 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r29 = DYMsg(r28, @selector(removeObjectForKey:), @"DYInsEnhancedMore_PetSlug");
    r30 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r31 = DYMsg(r30, @selector(removeObjectForKey:), @"DYInsEnhancedMore_PetName");
    g_data_0x88f348 = 0;
    g_data_0x88bec9 = 1;
    r32 = hook_or_fn_0x3c6cd4(g_data_0x88f348, @"DYInsEnhancedMore_PetName", 0);
    r33 = DYMsg(r7, @selector(selectedSlugs));
    r34 = DYMsg(r33, @selector(removeAllObjects));
    r35 = DYMsg(r7, @selector(setMultiSelectMode:), 0);
    r36 = hook_or_fn_0x4b5278(r35, 0, 0);
    r37 = DYMsg(r7, @selector(refreshTabAndChrome));
    r38 = DYMsg(r7, @selector(collectionView));
    r39 = DYMsg(r38, @selector(reloadData));
    r40 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r41 = DYMsg(r40, @selector(impactOccurred));
    r42 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已删除 %lu 个本地桌宠");
    r43 = hook_or_fn_0x3ba01c(r42, 0, 2, 0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3c4c80;
    return;

label_0x3c4c80: ;

label_0x3c4a98: ;
label_0x3c4b10: ;
label_0x3c4b50: ;
label_0x3c4b6c: ;
label_0x3c4bd0: ;
label_0x3c4be8: ;
label_0x3c4c6c: ;
    return;
}

// [0x3c4c84..0x3c4d9c]
- (void)handleSearchChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(searchToken));
    r2 = DYMsg(self, @selector(setSearchToken:), (r1 + 1));
    r3 = DYMsg(self, @selector(searchField));
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r4, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(self, @selector(activeTab));
    if (r7 != 2) goto label_0x3c4d44;
    r8 = DYMsg(self, @selector(setCurrentQuery:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    r9 = DYMsg(self, @selector(refreshTabAndChrome));
    r10 = DYMsg(self, @selector(collectionView));
    r11 = DYMsg(r10, @selector(reloadData));
    goto label_0x3c4d8c;

label_0x3c4d44: ;
    r12 = DYCallSDK(dispatch_time, 0, 0x1312d000);
    r13 = DYCallSDK(dispatch_after, r12, dispatch_main_q, &local_0x8);

label_0x3c4d8c: ;
    return;
}

// [0x3c4d9c..0x3c4e9c]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = DYMsg(textFieldShouldReturn, @selector(resignFirstResponder));
    r2 = DYMsg(self, @selector(searchToken));
    r3 = DYMsg(self, @selector(setSearchToken:), (r2 + 1));
    r4 = DYMsg(textFieldShouldReturn, @selector(text));
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r4, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(self, @selector(setCurrentQuery:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    r8 = DYMsg(self, @selector(activeTab));
    if (r8 != 2) goto label_0x3c4e48;
    r9 = DYMsg(self, @selector(refreshTabAndChrome));
    r10 = DYMsg(self, @selector(collectionView));
    r11 = DYMsg(r10, @selector(reloadData));
    goto label_0x3c4e90;

label_0x3c4e48: ;
    r12 = DYMsg(r10, @selector(pets));
    r13 = DYMsg(r12, @selector(removeAllObjects));
    r14 = DYMsg(r10, @selector(rankPets));
    r15 = DYMsg(r14, @selector(removeAllObjects));
    r16 = DYMsg(r10, @selector(setNextCursor:), 0);
    r17 = DYMsg(r10, @selector(setRankNextCursor:), 0);
    r18 = DYMsg(r10, @selector(fetchPetsReset:), 1);

label_0x3c4e90: ;
    return 1;
}

// [0x3c4e9c..0x3c51f4]
- (void)fetchPetsReset:(BOOL)fetchPetsReset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x20, local_0x58;
    DYVal v0, v4;
    r1 = DYMsg(self, @selector(activeTab));
    r2 = DYMsg(self, @selector(isLoading));
    if ((fetchPetsReset & 1)) goto label_0x3c4ed8;
    if (r2) goto label_0x3c51d4;
    r3 = DYMsg(self, @selector(setIsLoading:), 1);
    r4 = DYMsg(self, @selector(onlineListForTab:), (r1 == 1));
    if (!fetchPetsReset) goto label_0x3c4f64;
    r5 = DYMsg(self, @selector(setCursor:forTab:), 0, (r1 == 1));
    r6 = DYMsg(r4, @selector(removeAllObjects));
    r7 = DYMsg(self, @selector(activeTab));
    if (r7 != (r1 == 1)) goto label_0x3c4f64;
    r8 = DYMsg(self, @selector(collectionView));
    r9 = DYMsg(r8, @selector(reloadData));
    r10 = DYMsg(self, @selector(statusLabel));
    r11 = DYMsg(r10, @selector(setHidden:), 1);
    r12 = DYMsg(self, @selector(loadingIndicator));
    r13 = DYMsg(r12, @selector(startAnimating));

label_0x3c4f64: ;
    r14 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), @"https://petdex.dev/api/pets/search");
    r15 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"sort", ((r1 == 1) ? DYVal(@"installed" ) : DYVal(@"featured")));
    r16 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"limit", @"100");
    r17 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"includeMeta", @"0");
    r18 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObjects:), r15);
    r19 = DYMsg(self, @selector(currentQuery));
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x3c5098;
    r21 = DYMsg(self, @selector(currentQuery));
    r22 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"q", r21);
    r23 = DYMsg(r18, @selector(addObject:), r22);
    r24 = DYMsg(self, @selector(cursorForTab:), (r1 == 1));
    if ((fetchPetsReset & 1)) goto label_0x3c50dc;
    r25 = DYMsg(r24, @selector(length));
    if (!r25) goto label_0x3c50dc;
    r26 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"cursor", r24);
    r27 = DYMsg(r18, @selector(addObject:), r26);
    r28 = DYMsg(r14, @selector(setQueryItems:), r18);
    r29 = DYMsg(r14, @selector(URL));
    if (!r29) goto label_0x3c51b0;
    r30 = DYMsg(self, @selector(searchToken));
    r31 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:cachePolicy:timeoutInterval:), r29, 1, v4);
    r32 = DYMsg(r31, @selector(setValue:forHTTPHeaderField:), @"Mozilla/5.0", @"User-Agent");
    *&local_0x58 = /* weak */ self;
    r33 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r34 = DYMsg(r33, @selector(dataTaskWithRequest:completionHandler:), r31, &local_0x20);
    r35 = DYMsg(r34, @selector(resume));
    goto label_0x3c51b8;
    r36 = DYMsg(r33, @selector(setIsLoading:), 0);

label_0x3c51b8: ;

label_0x3c51d4: ;
    return;
    goto label_0x3c51ec;
    r37 = __Unwind_Resume(v0);

label_0x3c4ed8: ;
label_0x3c5098: ;
label_0x3c50dc: ;
label_0x3c51b0: ;
label_0x3c51ec: ;
    return;
}

// [0x3c51f4..0x3c5220]
- (NSInteger)collectionView:(id)collectionView numberOfItemsInSection:(NSInteger)numberOfItemsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(activeDisplayList));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x3c5220..0x3c526c]
- (CGSize)collectionView:(id)collectionView layout:(id)layout sizeForItemAtIndexPath:(id)sizeForItemAtIndexPath {
    DYVal r1, r2;
    r1 = DYMsg(collectionView, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, collectionView, layout);
    return CGSizeMake(86, (3 + 26));
}

// [0x3c526c..0x3c5adc]
- (id)collectionView:(id)collectionView cellForItemAtIndexPath:(id)cellForItemAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal local_0x40, local_0x78;
    DYVal v0, v29, v8;
    r1 = DYMsg(collectionView, @selector(dequeueReusableCellWithReuseIdentifier:forIndexPath:), @"PetCell", cellForItemAtIndexPath);
    r2 = DYMsg(self, @selector(activeDisplayList));
    r3 = DYMsg(cellForItemAtIndexPath, @selector(item));
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"slug");
    r6 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"displayName");
    r7 = DYMsg(objc_getClass("NSString"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, @"displayName", cellForItemAtIndexPath);
    if (!(r8 & 1)) goto label_0x3c5344;
    r9 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"displayName");
    goto label_0x3c534c;
    r10 = DYMsg(r1, @selector(setBoundSlug:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    r11 = DYMsg(r1, @selector(nameLabel));
    r12 = DYMsg(r11, @selector(setText:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    r13 = DYMsg(self, @selector(activeTab));
    if (r13 != 2) goto label_0x3c53bc;
    r14 = DYMsg(self, @selector(multiSelectMode));
    r15 = DYMsg(r1, @selector(metaLabel));
    r16 = DYMsg(r15, @selector(setText:), ((r14 != 0) ? DYVal(@"点选删除" ) : DYVal(@"已下载")));
    goto label_0x3c55b4;

label_0x3c53bc: ;
    r17 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"metrics");
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, r17, r18, @"metrics");
    if (!(r19 & 1)) goto label_0x3c5404;
    r20 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"metrics");
    goto label_0x3c5408;

label_0x3c5404: ;
    r21 = DYMsg(0, @selector(objectForKeyedSubscript:), @"installCount");
    r22 = DYCallSDK(objc_opt_respondsToSelector, r21, @selector(integerValue), @"installCount");
    if (!(r22 & 1)) goto label_0x3c545c;
    r23 = DYMsg(0, @selector(objectForKeyedSubscript:), @"installCount");
    r24 = DYMsg(r23, @selector(integerValue));
    goto label_0x3c5460;

label_0x3c545c: ;
    r25 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r26 = hook_or_fn_0x3bcb2c(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    r27 = DYMsg(r25, @selector(fileExistsAtPath:), r26);
    r28 = DYMsg(self, @selector(activeTab));
    if (r28 != 1) goto label_0x3c5504;
    r29 = DYMsg(cellForItemAtIndexPath, @selector(item));
    r30 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"#%ld");
    if (!r27) goto label_0x3c5514;
    r31 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · 已下载");
    goto label_0x3c5548;

label_0x3c5504: ;
    if (!(r27 & 1)) goto label_0x3c5578;
    goto label_0x3c558c;

label_0x3c5514: ;
    r32 = hook_or_fn_0x3c7964(r31);
    r33 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");

label_0x3c5548: ;
    r34 = DYMsg(r1, @selector(metaLabel));
    r35 = DYMsg(r34, @selector(setText:), r33);
    if ((r27 & 1)) goto label_0x3c5570;
    goto label_0x3c55ac;

label_0x3c5578: ;
    r36 = hook_or_fn_0x3c7964(r32);

label_0x3c558c: ;
    r37 = DYMsg(r1, @selector(metaLabel));
    r38 = DYMsg(r37, @selector(setText:), r36);
    if ((r27 & 1)) goto label_0x3c55b0;

label_0x3c55b0: ;
    r39 = hook_or_fn_0x3bcad4(0);
    r40 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(isEqualToString:), r39);
    r41 = DYMsg(self, @selector(activeTab));
    if (r41 != 2) goto label_0x3c5674;
    r42 = DYMsg(self, @selector(multiSelectMode));
    if (!r42) goto label_0x3c5674;
    r43 = DYMsg(self, @selector(selectedSlugs));
    r44 = DYMsg(r43, @selector(containsObject:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    r45 = DYMsg(r1, @selector(checkBadge));
    r46 = DYMsg(r45, @selector(setHidden:), 1);
    r47 = DYMsg(r1, @selector(multiSelectIcon));
    r48 = DYMsg(r47, @selector(setHidden:), 0);
    if (!r44) goto label_0x3c571c;
    r49 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    goto label_0x3c5730;

label_0x3c5674: ;
    r50 = DYMsg(r1, @selector(multiSelectIcon));
    r51 = DYMsg(r50, @selector(setHidden:), 1);
    r52 = DYMsg(r1, @selector(checkBadge));
    r53 = DYMsg(r52, @selector(setHidden:), r50);
    r54 = DYMsg(r1, @selector(cardBg));
    r55 = DYMsg(r54, @selector(layer));
    r56 = DYMsg(r55, @selector(setBorderWidth:), 0.7);
    if ((r50 & 1)) goto label_0x3c5708;
    r57 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    goto label_0x3c5714;

label_0x3c5708: ;
    r58 = DYMsg(v0, @selector(cardBorder));

label_0x3c5714: ;
    goto label_0x3c580c;

label_0x3c571c: ;
    r59 = DYMsg(r50, @selector(secondaryText));
    r60 = DYMsg(r50, @selector(amberSymbol:tint:), ((r44 != 0) ? DYVal(@"checkmark.circle.fill" ) : DYVal(@"circle")), r59);
    r61 = DYMsg(r1, @selector(multiSelectIcon));
    r62 = DYMsg(r61, @selector(setImage:), r60);
    if (!(v0 & 1)) goto label_0x3c57b8;
    r63 = DYMsg(r1, @selector(cardBg));
    r64 = DYMsg(r63, @selector(layer));
    r65 = DYMsg(r64, @selector(setBorderWidth:), 1.8);
    r66 = DYMsg(v8[0xbb0], @selector(systemRedColor));
    goto label_0x3c5804;

label_0x3c57b8: ;
    r67 = DYMsg(r1, @selector(cardBg));
    r68 = DYMsg(r67, @selector(layer));
    r69 = DYMsg(r68, @selector(setBorderWidth:), 0.7);
    r70 = DYMsg(objc_getClass("DAITheme"), @selector(cardBorder));

label_0x3c5804: ;
    r71 = DYMsg(v0, @selector(CGColor));
    r72 = DYMsg(r1, @selector(cardBg));
    r73 = DYMsg(r72, @selector(layer));
    r74 = DYMsg(r73, @selector(setBorderColor:), r71);
    r75 = DYMsg(self, @selector(downloadingSlug));
    r76 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(isEqualToString:), r75);
    r77 = DYMsg(r1, @selector(spinner));
    if (!r76) goto label_0x3c5884;
    r78 = DYMsg(r77, @selector(startAnimating));
    goto label_0x3c5888;

label_0x3c5884: ;
    r79 = DYMsg(v0, @selector(stopAnimating));
    r80 = DYMsg(self, @selector(previewCache));
    r81 = DYMsg(r80, @selector(objectForKey:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    r82 = DYMsg(r1, @selector(previewIV));
    r83 = DYMsg(r82, @selector(setImage:), r81);
    if (r81) goto label_0x3c5a94;
    r84 = DYMsg(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), @selector(length));
    if (!r84) goto label_0x3c5a94;
    r85 = hook_or_fn_0x3bcb2c(((r5 == 0) ? DYVal(@"" ) : DYVal(r5)), r81);
    r86 = DYMsg(self, @selector(activeTab));
    if (r86 != 2) goto label_0x3c59a8;
    r87 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r88 = DYMsg(r87, @selector(fileExistsAtPath:), r85);
    if (!r88) goto label_0x3c59a8;
    *(v29 - 0x70) = /* weak */ self;
    *(v29 - 0x78) = /* weak */ r1;
    r89 = DYCallSDK(dispatch_get_global_queue, 25, 0, r85);
    r90 = DYCallSDK(dispatch_async, r89, &local_0x78, r85);
    goto label_0x3c5a90;
    r91 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"https://assets.petdex.dev/pets/%@/preview.webp");
    r92 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r91);
    if (!r92) goto label_0x3c5a84;
    *(v29 - 0x70) = /* weak */ self;
    *(v29 - 0x78) = /* weak */ r1;
    r93 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r94 = DYMsg(r93, @selector(dataTaskWithURL:completionHandler:), r92, &local_0x40);
    r95 = DYMsg(r94, @selector(resume));
    return r1;
    goto label_0x3c5ad0;
    r96 = __Unwind_Resume(r1, (v29 - 0x78), r92, &local_0x40);

label_0x3c5344: ;
label_0x3c534c: ;
label_0x3c5408: ;
label_0x3c5460: ;
label_0x3c5570: ;
label_0x3c55ac: ;
label_0x3c55b4: ;
label_0x3c5730: ;
label_0x3c580c: ;
label_0x3c5888: ;
label_0x3c59a8: ;
label_0x3c5a84: ;
label_0x3c5a90: ;
label_0x3c5a94: ;
label_0x3c5ad0: ;
    return (id)DYVal();
}

// [0x3c5adc..0x3c5b70]
- (void)scrollViewDidScroll:(id)scrollViewDidScroll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(activeTab));
    if (r1 == 2) goto label_0x3c5b64;
    r2 = DYMsg(self, @selector(isLoading));
    if ((r2 & 1)) goto label_0x3c5b64;
    r3 = DYMsg(self, @selector(activeTab));
    r4 = DYMsg(self, @selector(cursorForTab:), r3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x3c5b60;
    r6 = DYMsg(scrollViewDidScroll, @selector(contentOffset));
    r7 = DYMsg(scrollViewDidScroll, @selector(contentSize));
    r8 = DYMsg(scrollViewDidScroll, @selector(bounds));
    r9 = DYCallSDK(CGRectGetHeight, r8, r3);
    if (d9 <= 0.0) goto label_0x3c5b60;
    if ((d8 + scrollViewDidScroll) <= (d9 + -260)) goto label_0x3c5b60;
    r10 = DYMsg(self, @selector(fetchPetsReset:), 0);

label_0x3c5b64: ;
    return;

label_0x3c5b60: ;
    return;
}

// [0x3c5b70..0x3c5c68]
- (void)applyLocalPetWithSlug:(id)slug name:(id)name {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v29, v30;
    r1 = hook_or_fn_0x3bcb2c(slug, v30, slug, name);
    r2 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), r1);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x3c5c54;
    r4 = DYMsg(self, @selector(setDownloadingSlug:), slug);
    r5 = DYMsg(self, @selector(collectionView));
    r6 = DYMsg(r5, @selector(reloadData));
    *(v29 - 0x38) = /* weak */ self;
    r7 = DYCallSDK(dispatch_get_global_queue, 25, 0, slug, name);
    r8 = DYCallSDK(dispatch_async, r7, &local_0x8, slug, name);
    return;

label_0x3c5c54: ;
    return;
}

// [0x3c5c68..0x3c5e40]
- (void)downloadAndApplyPet:(id)downloadAndApplyPet spriteURLString:(id)spriteURLString {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x38;
    DYVal v4;
    r1 = DYMsg(downloadAndApplyPet, @selector(objectForKeyedSubscript:), @"slug");
    r2 = DYMsg(downloadAndApplyPet, @selector(objectForKeyedSubscript:), @"displayName");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"displayName", spriteURLString);
    if (!(r4 & 1)) goto label_0x3c5cec;
    r5 = DYMsg(downloadAndApplyPet, @selector(objectForKeyedSubscript:), @"displayName");
    goto label_0x3c5cf4;
    r6 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), spriteURLString);
    if (!r6) goto label_0x3c5dd8;
    r7 = DYMsg(objc_getClass("NSMutableURLRequest"), @selector(requestWithURL:cachePolicy:timeoutInterval:), r6, 2, v4);
    r8 = DYMsg(r7, @selector(setValue:forHTTPHeaderField:), @"Mozilla/5.0", @"User-Agent");
    *&local_0x38 = /* weak */ self;
    r9 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r10 = DYMsg(r9, @selector(dataTaskWithRequest:completionHandler:), r7, &local_0x0);
    r11 = DYMsg(r10, @selector(resume));
    goto label_0x3c5e0c;
    r12 = DYMsg(r9, @selector(setDownloadingSlug:), 0);
    r13 = DYMsg(r9, @selector(collectionView));
    r14 = DYMsg(r13, @selector(reloadData));
    r15 = hook_or_fn_0x3ba01c(@"桌宠地址无效", ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), 4, &local_0x0);
    return;
    goto label_0x3c5e38;
    r16 = __Unwind_Resume(downloadAndApplyPet, ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), 4, &local_0x0);

label_0x3c5cec: ;
label_0x3c5cf4: ;
label_0x3c5dd8: ;
label_0x3c5e0c: ;
label_0x3c5e38: ;
    return;
}

// [0x3c5e40..0x3c61d8]
- (void)collectionView:(id)collectionView didSelectItemAtIndexPath:(id)didSelectItemAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x10, local_0x48, local_0x50;
    DYVal stack_chk_guard, v0, v2;
    r1 = DYMsg(self, @selector(downloadingSlug));
    r2 = DYMsg(r1, @selector(length));
    if (r2) goto label_0x3c6198;
    r3 = DYMsg(self, @selector(activeDisplayList));
    r4 = DYMsg(didSelectItemAtIndexPath, @selector(item));
    if (((r4 >> 63) & 1)) goto label_0x3c6194;
    r5 = DYMsg(didSelectItemAtIndexPath, @selector(item));
    r6 = DYMsg(r3, @selector(count));
    if (r5 >= r6) goto label_0x3c6194;
    r7 = DYMsg(didSelectItemAtIndexPath, @selector(item));
    r8 = DYMsg(r3, @selector(objectAtIndexedSubscript:), r7);
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"slug");
    r10 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"displayName");
    r11 = DYMsg(objc_getClass("NSString"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"displayName", didSelectItemAtIndexPath);
    if (!(r12 & 1)) goto label_0x3c5f30;
    r13 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"displayName");
    goto label_0x3c5f38;
    r14 = DYMsg(((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), @selector(length));
    if (!r14) goto label_0x3c6188;
    r15 = DYMsg(self, @selector(activeTab));
    if (r15 != 2) goto label_0x3c5f9c;
    r16 = DYMsg(self, @selector(multiSelectMode));
    if (!r16) goto label_0x3c5f9c;
    r17 = DYMsg(self, @selector(selectedSlugs));
    r18 = DYMsg(r17, @selector(containsObject:), ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)));
    r19 = DYMsg(self, @selector(selectedSlugs));
    if (!r18) goto label_0x3c6140;
    r20 = DYMsg(r19, @selector(removeObject:), ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)));
    goto label_0x3c6144;
    r21 = DYMsg(objc_getClass("NSFileManager"), @selector(defaultManager));
    r22 = hook_or_fn_0x3bcb2c(((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), r11, ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), didSelectItemAtIndexPath);
    r23 = DYMsg(r21, @selector(fileExistsAtPath:), r22);
    if (!r23) goto label_0x3c5fe0;
    r24 = DYMsg(self, @selector(applyLocalPetWithSlug:name:), ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)));
    goto label_0x3c6188;
    r25 = DYMsg(self, @selector(setDownloadingSlug:), ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)));
    r26 = DYMsg(collectionView, @selector(reloadData));
    r27 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"spritesheetPath");
    r28 = DYMsg(objc_getClass("NSString"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, @"spritesheetPath", ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)));
    if (!(r29 & 1)) goto label_0x3c6034;
    r30 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"spritesheetPath");
    goto label_0x3c6038;

label_0x3c6034: ;
    r31 = DYMsg(0, @selector(length));
    if (!r31) goto label_0x3c6084;
    r32 = DYMsg(0, @selector(hasPrefix:), @"/");
    if (!r32) goto label_0x3c6074;
    r33 = DYMsg(@"https://petdex.dev", @selector(stringByAppendingString:), 0);
    r34 = DYMsg(self, @selector(downloadAndApplyPet:spriteURLString:), r8, r33);
    goto label_0x3c6138;

label_0x3c6084: ;
    r35 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), @"https://petdex.dev/api/manifest");
    *&local_0x48 = /* weak */ self;
    r36 = DYMsg(objc_getClass("NSURLSession"), @selector(sharedSession));
    r37 = DYMsg(r36, @selector(dataTaskWithURL:completionHandler:), r35, &local_0x10);
    r38 = DYMsg(r37, @selector(resume));
    goto label_0x3c6188;

label_0x3c6140: ;
    r39 = DYMsg(v0, @selector(addObject:), v2);
    r40 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r41 = DYMsg(r40, @selector(impactOccurred));
    r42 = DYMsg(r36, @selector(refreshTabAndChrome));
    r43 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 1);
    r44 = DYMsg(collectionView, @selector(reloadItemsAtIndexPaths:), r43);
    if (stack_chk_guard != stack_chk_guard) goto label_0x3c61b4;
    return;

label_0x3c61b4: ;
    goto label_0x3c61c8;
    goto label_0x3c61d4;
    r45 = __Unwind_Resume(&local_0x48);

label_0x3c5f30: ;
label_0x3c5f38: ;
label_0x3c5f9c: ;
label_0x3c5fe0: ;
label_0x3c6038: ;
label_0x3c6074: ;
label_0x3c6138: ;
label_0x3c6144: ;
label_0x3c6188: ;
label_0x3c6194: ;
label_0x3c6198: ;
label_0x3c61c8: ;
label_0x3c61d4: ;
    return;
}

// [0x3c61d8..0x3c61e4]
- (id)topBar {
    return self->_topBar;
}

// [0x3c61e4..0x3c6210]
- (void)setTopBar:(id)topBar {
    self->_topBar = topBar;
    return;
}

// [0x3c6210..0x3c621c]
- (id)rightActionBtn {
    return self->_rightActionBtn;
}

// [0x3c621c..0x3c6248]
- (void)setRightActionBtn:(id)rightActionBtn {
    self->_rightActionBtn = rightActionBtn;
    return;
}

// [0x3c6248..0x3c6254]
- (id)tabSegment {
    return self->_tabSegment;
}

// [0x3c6254..0x3c6280]
- (void)setTabSegment:(id)tabSegment {
    self->_tabSegment = tabSegment;
    return;
}

// [0x3c6280..0x3c628c]
- (id)searchField {
    return self->_searchField;
}

// [0x3c628c..0x3c62b8]
- (void)setSearchField:(id)searchField {
    self->_searchField = searchField;
    return;
}

// [0x3c62b8..0x3c62c4]
- (id)collectionView {
    return self->_collectionView;
}

// [0x3c62c4..0x3c62f0]
- (void)setCollectionView:(id)collectionView {
    self->_collectionView = collectionView;
    return;
}

// [0x3c62f0..0x3c62fc]
- (id)statusLabel {
    return self->_statusLabel;
}

// [0x3c62fc..0x3c6328]
- (void)setStatusLabel:(id)statusLabel {
    self->_statusLabel = statusLabel;
    return;
}

// [0x3c6328..0x3c6334]
- (id)loadingIndicator {
    return self->_loadingIndicator;
}

// [0x3c6334..0x3c6360]
- (void)setLoadingIndicator:(id)loadingIndicator {
    self->_loadingIndicator = loadingIndicator;
    return;
}

// [0x3c6360..0x3c636c]
- (id)editBar {
    return self->_editBar;
}

// [0x3c636c..0x3c6398]
- (void)setEditBar:(id)editBar {
    self->_editBar = editBar;
    return;
}

// [0x3c6398..0x3c63a4]
- (id)selectAllBtn {
    return self->_selectAllBtn;
}

// [0x3c63a4..0x3c63d0]
- (void)setSelectAllBtn:(id)selectAllBtn {
    self->_selectAllBtn = selectAllBtn;
    return;
}

// [0x3c63d0..0x3c63dc]
- (id)deleteSelectedBtn {
    return self->_deleteSelectedBtn;
}

// [0x3c63dc..0x3c6408]
- (void)setDeleteSelectedBtn:(id)deleteSelectedBtn {
    self->_deleteSelectedBtn = deleteSelectedBtn;
    return;
}

// [0x3c6408..0x3c6414]
- (id)pets {
    return self->_pets;
}

// [0x3c6414..0x3c6440]
- (void)setPets:(id)pets {
    self->_pets = pets;
    return;
}

// [0x3c6440..0x3c644c]
- (id)rankPets {
    return self->_rankPets;
}

// [0x3c644c..0x3c6478]
- (void)setRankPets:(id)rankPets {
    self->_rankPets = rankPets;
    return;
}

// [0x3c6478..0x3c6484]
- (id)downloadedPets {
    return self->_downloadedPets;
}

// [0x3c6484..0x3c64b0]
- (void)setDownloadedPets:(id)downloadedPets {
    self->_downloadedPets = downloadedPets;
    return;
}

// [0x3c64b0..0x3c64bc]
- (NSInteger)activeTab {
    return self->_activeTab;
}

// [0x3c64bc..0x3c64c8]
- (void)setActiveTab:(NSInteger)activeTab {
    self->_activeTab = activeTab;
    return;
}

// [0x3c64c8..0x3c64d4]
- (BOOL)multiSelectMode {
    return self->_multiSelectMode;
}

// [0x3c64d4..0x3c64e0]
- (void)setMultiSelectMode:(BOOL)multiSelectMode {
    self->_multiSelectMode = multiSelectMode;
    return;
}

// [0x3c64e0..0x3c64ec]
- (id)selectedSlugs {
    return self->_selectedSlugs;
}

// [0x3c64ec..0x3c6518]
- (void)setSelectedSlugs:(id)selectedSlugs {
    self->_selectedSlugs = selectedSlugs;
    return;
}

// [0x3c6518..0x3c6524]
- (id)nextCursor {
    return self->_nextCursor;
}

// [0x3c6524..0x3c6530]
- (void)setNextCursor:(id)nextCursor {
    self->_nextCursor = nextCursor;
    return;
}

// [0x3c6530..0x3c653c]
- (id)rankNextCursor {
    return self->_rankNextCursor;
}

// [0x3c653c..0x3c6548]
- (void)setRankNextCursor:(id)rankNextCursor {
    self->_rankNextCursor = rankNextCursor;
    return;
}

// [0x3c6548..0x3c6554]
- (id)currentQuery {
    return self->_currentQuery;
}

// [0x3c6554..0x3c6560]
- (void)setCurrentQuery:(id)currentQuery {
    self->_currentQuery = currentQuery;
    return;
}

// [0x3c6560..0x3c656c]
- (BOOL)isLoading {
    return self->_isLoading;
}

// [0x3c656c..0x3c6578]
- (void)setIsLoading:(BOOL)isLoading {
    self->_isLoading = isLoading;
    return;
}

// [0x3c6578..0x3c6584]
- (NSInteger)searchToken {
    return self->_searchToken;
}

// [0x3c6584..0x3c6590]
- (void)setSearchToken:(NSInteger)searchToken {
    self->_searchToken = searchToken;
    return;
}

// [0x3c6590..0x3c659c]
- (id)downloadingSlug {
    return self->_downloadingSlug;
}

// [0x3c659c..0x3c65a8]
- (void)setDownloadingSlug:(id)downloadingSlug {
    self->_downloadingSlug = downloadingSlug;
    return;
}

// [0x3c65a8..0x3c65b4]
- (id)previewCache {
    return self->_previewCache;
}

// [0x3c65b4..0x3c65e0]
- (void)setPreviewCache:(id)previewCache {
    self->_previewCache = previewCache;
    return;
}


@end
