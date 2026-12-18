// ============================================================================
//  DIMoreIconPickerDelegate.mm
//  Subsystem : DI / Features
//  Hierarchy : DIMoreIconPickerDelegate : NSObject <PHPickerViewControllerDelegate>
//  Layout    : Binary Class @ 0x887870 | Instance Size: 8 bytes
//  Members   : 0 ivars, 4 properties, 1 methods, 16 helper/hook funcs
//  Pref Keys : DYInsEnhancedMore_DownloadedPets_v1, DYInsEnhancedMore_PetName, DYInsEnhancedMore_PetSlug
//  Class Refs: NSArray, NSData, NSDictionary, NSJSONSerialization, NSMutableSet, NSString, NSUserDefaults, UIImage (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3c762c..0x3c7694] // Keys: DYInsEnhancedMore_DownloadedPets_v1 | Refs: NSUserDefaults
DYVal hook_or_fn_0x3c762c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(setObject:forKey:), ((arg0 == 0) ? DYVal(NSArray0__struct ) : DYVal(arg0)), @"DYInsEnhancedMore_DownloadedPets_v1");
    r3 = hook_or_fn_0x3c7694(((arg0 == 0) ? DYVal(NSArray0__struct ) : DYVal(arg0)), arg1, ((arg0 == 0) ? DYVal(NSArray0__struct ) : DYVal(arg0)), @"DYInsEnhancedMore_DownloadedPets_v1");
    return arg0;
}

// [0x3c7694..0x3c76f4] // Refs: NSJSONSerialization
DYVal hook_or_fn_0x3c7694(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(dataWithJSONObject:options:error:), ((arg0 == 0) ? DYVal(NSArray0__struct ) : DYVal(arg0)), 0, 0);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x3c76e4;
    r3 = hook_or_fn_0x3c76f4(r2, arg1, ((arg0 == 0) ? DYVal(NSArray0__struct ) : DYVal(arg0)), 0);
    r4 = DYMsg(r1, @selector(writeToFile:atomically:), r3, 1);
    return ((arg0 == 0) ? DYVal(NSArray0__struct ) : DYVal(arg0));

label_0x3c76e4: ;
    return (DYVal)DYVal();
}

// [0x3c76f4..0x3c7734]
DYVal hook_or_fn_0x3c76f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3bd0ec(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(stringByAppendingPathComponent:), @"index.json");
    return r2;
}

// [0x3c7734..0x3c77a0] // Keys: DYInsEnhancedMore_PetName | Refs: NSUserDefaults
DYVal hook_or_fn_0x3c7734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(stringForKey:), @"DYInsEnhancedMore_PetName");
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x3c7780;
    goto label_0x3c7790;

label_0x3c7780: ;
    r4 = hook_or_fn_0x3bcad4();
    return r4;

label_0x3c7790: ;
    return (DYVal)DYVal();
}

// [0x3c77a0..0x3c7830]
DYVal hook_or_fn_0x3c77a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = hook_or_fn_0x3bcc68(arg0[0x20], arg1, arg2, arg3);
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x40);
}

// [0x3c7830..0x3c7964] // Keys: DYInsEnhancedMore_PetName, DYInsEnhancedMore_PetSlug | Refs: NSString, NSUserDefaults, UIImpactFeedbackGenerator
DYVal hook_or_fn_0x3c7830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    if (!*(arg0 + 0x40)) goto label_0x3c7958;
    r1 = DYMsg(*(arg0 + 0x40), @selector(setDownloadingSlug:), 0);
    if (!arg0[0x20]) goto label_0x3c7940;
    r2 = hook_or_fn_0x3c6b10(r1, v30, arg0[0x38], arg3);
    r3 = hook_or_fn_0x3bcc10(r2, v30, arg0[0x38], arg3);
    r4 = DYMsg(arg0[0x38], @selector(writeToFile:atomically:), r3, 1);
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(setObject:forKey:), arg0[0x28], @"DYInsEnhancedMore_PetSlug");
    r7 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r8 = DYMsg(r7, @selector(setObject:forKey:), arg0[0x30], @"DYInsEnhancedMore_PetName");
    g_data_0x88f348 = arg0[0x20];
    g_data_0x88bec9 = 1;
    r9 = hook_or_fn_0x3c6cd4(g_data_0x88f348, v30, arg0[0x30], @"DYInsEnhancedMore_PetName");
    r10 = hook_or_fn_0x4b5278(r9, v30, arg0[0x30], @"DYInsEnhancedMore_PetName");
    r11 = DYMsg(*(arg0 + 0x40), @selector(refreshTabAndChrome));
    r12 = DYMsg(*(arg0 + 0x40), @selector(collectionView));
    r13 = DYMsg(r12, @selector(reloadData));
    r14 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r15 = DYMsg(r14, @selector(impactOccurred));
    r16 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已换上桌宠 · %@");
    r17 = hook_or_fn_0x3ba01c(r16, 0, 2, @"DYInsEnhancedMore_PetName");
    goto label_0x3c7954;

label_0x3c7940: ;
    r18 = DYMsg(*(arg0 + 0x40), @selector(collectionView));
    r19 = DYMsg(r18, @selector(reloadData));

label_0x3c7958: ;
    return *(arg0 + 0x40);

label_0x3c7954: ;
    return (DYVal)DYVal();
}

// [0x3c7964..0x3c79f0] // Refs: NSString
DYVal hook_or_fn_0x3c7964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v2, v8;
    if (arg0 < 0x2710) goto label_0x3c79a0;
    goto label_0x3c79d8;

label_0x3c79a0: ;
    if (v0 < 0x3e8) goto label_0x3c79cc;
    goto label_0x3c79d8;

label_0x3c79cc: ;

label_0x3c79d8: ;
    r1 = DYMsg(v8, @selector(stringWithFormat:), v2);
    return r1;
}

// [0x3c79f0..0x3c7acc] // Refs: NSData
DYVal hook_or_fn_0x3c79f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSData"), @selector(dataWithContentsOfFile:), arg0[0x20]);
    r2 = hook_or_fn_0x3bcc68(r1, v30, arg0[0x20], arg3);
    r3 = DYMsg(r2, @selector(images));
    r4 = DYMsg(r3, @selector(firstObject));
    if (!((r4 == 0) ? DYVal(r2 ) : DYVal(r4))) goto label_0x3c7ab8;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg0[0x20], arg3);
    return r1;

label_0x3c7ab8: ;
    return (DYVal)DYVal();
}

// [0x3c7acc..0x3c7bc0] // Refs: UIImage
DYVal hook_or_fn_0x3c7acc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0;
    DYVal v30, v4;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x3c7bb4;
    r2 = DYMsg(arg1, @selector(length));
    if (!r2) goto label_0x3c7b54;
    r3 = DYCallSDK(CGImageSourceCreateWithData, arg1, 0, v30, arg3);
    if (!r3) goto label_0x3c7b38;
    r4 = DYCallSDK(CGImageSourceCreateImageAtIndex, r3, 0, 0, arg3);
    r5 = DYCallSDK(CFRelease, r3, 0, 0, arg3);
    if (!r4) goto label_0x3c7b38;
    r6 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r4, 0, v4);
    r7 = DYCallSDK(CGImageRelease, r4, 0, r4, 0);
    goto label_0x3c7b58;
    r8 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:), arg1);
    goto label_0x3c7b58;

label_0x3c7b54: ;
    if (!0) goto label_0x3c7bb0;
    r9 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
    return arg1;

label_0x3c7b38: ;
label_0x3c7b58: ;
label_0x3c7bb0: ;
label_0x3c7bb4: ;
    return (DYVal)DYVal();
}

// [0x3c7bc0..0x3c7c48]
DYVal hook_or_fn_0x3c7bc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x30), @selector(previewCache));
    r2 = DYMsg(r1, @selector(setObject:forKey:), arg2, arg3);
    r3 = DYMsg(*(arg0 + 0x38), @selector(boundSlug));
    r4 = DYMsg(r3, @selector(isEqualToString:), arg0[0x28]);
    if (!r4) goto label_0x3c7c40;
    r5 = DYMsg(*(arg0 + 0x38), @selector(previewIV));
    r6 = DYMsg(r5, @selector(setImage:), arg0[0x20]);
    return *(arg0 + 0x38);

label_0x3c7c40: ;
    return v0;
}

// [0x3c7c48..0x3c7cd0]
DYVal hook_or_fn_0x3c7c48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x30), @selector(previewCache));
    r2 = DYMsg(r1, @selector(setObject:forKey:), arg2, arg3);
    r3 = DYMsg(*(arg0 + 0x38), @selector(boundSlug));
    r4 = DYMsg(r3, @selector(isEqualToString:), arg0[0x28]);
    if (!r4) goto label_0x3c7cc8;
    r5 = DYMsg(*(arg0 + 0x38), @selector(previewIV));
    r6 = DYMsg(r5, @selector(setImage:), arg0[0x20]);
    return *(arg0 + 0x38);

label_0x3c7cc8: ;
    return v0;
}

// [0x3c7cd0..0x3c7d4c]
DYVal hook_or_fn_0x3c7cd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x30);
}

// [0x3c7d4c..0x3c80ec] // Refs: NSArray, NSDictionary, NSJSONSerialization, NSMutableSet
DYVal hook_or_fn_0x3c7d4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v2, v29, v8;
    if (!*(arg0 + 0x30)) goto label_0x3c80d0;
    r1 = DYMsg(*(arg0 + 0x30), @selector(searchToken));
    if (arg0[0x38] != r1) goto label_0x3c80d0;
    r2 = DYMsg(*(arg0 + 0x30), @selector(setIsLoading:), 0);
    r3 = DYMsg(*(arg0 + 0x30), @selector(loadingIndicator));
    r4 = DYMsg(r3, @selector(stopAnimating));
    r5 = DYMsg(*(arg0 + 0x30), @selector(onlineListForTab:), arg0[0x40]);
    if (arg0[0x20]) goto label_0x3c7fe8;
    r6 = DYMsg(arg0[0x28], @selector(length));
    if (!r6) goto label_0x3c7fe8;
    r7 = DYMsg(objc_getClass("NSJSONSerialization"), @selector(JSONObjectWithData:options:error:), arg0[0x28], 0, 0);
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8, arg0[0x28], 0);
    if (!(r9 & 1)) goto label_0x3c80c4;
    r10 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"pets");
    r11 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"pets", 0);
    if (!(r12 & 1)) goto label_0x3c7fb0;
    r13 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r14 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r14) goto label_0x3c7eec;

label_0x3c7e7c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3c7e8c;
    r15 = DYCallSDK(objc_enumerationMutation, r5);

label_0x3c7e8c: ;
    r16 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"slug");
    r17 = DYMsg(objc_getClass("NSString"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17, @"slug");
    if (!(r18 & 1)) goto label_0x3c7ed4;
    r19 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"slug");
    r20 = DYMsg(r13, @selector(addObject:), r19);
    if ((0 + 1) < r14) goto label_0x3c7e80;
    r21 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r21) goto label_0x3c7e7c;
    r22 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r22) goto label_0x3c7fa0;

label_0x3c7f14: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3c7f24;
    r23 = DYCallSDK(objc_enumerationMutation, r10);
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r24);
    if (!(r25 & 1)) goto label_0x3c7f88;
    r26 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"slug");
    r27 = DYMsg(objc_getClass("NSString"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, r26, r27, @"slug");
    if (!(r28 & 1)) goto label_0x3c7f88;
    r29 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"slug");
    r30 = DYMsg(r13, @selector(containsObject:), r29);
    if ((r30 & 1)) goto label_0x3c7f84;
    r31 = DYMsg(r13, @selector(addObject:), r29);
    r32 = DYMsg(r5, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r22) goto label_0x3c7f18;
    r33 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r33) goto label_0x3c7f14;

label_0x3c7fb0: ;
    r34 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"nextCursor");
    r35 = DYMsg(objc_getClass("NSString"), @selector(class));
    r36 = DYCallSDK(objc_opt_isKindOfClass, r34, r35, @"nextCursor");
    if (!(r36 & 1)) goto label_0x3c8040;
    r37 = DYMsg(r34, @selector(length));
    goto label_0x3c8044;

label_0x3c7fe8: ;
    r38 = DYMsg((*DYVal(v8)), @selector(activeTab));
    if (r38 != r26[0x40]) goto label_0x3c80cc;
    r39 = DYMsg(r5, @selector(count));
    if (r39) goto label_0x3c80cc;
    r40 = DYMsg((*DYVal(v8)), @selector(statusLabel));
    r41 = DYMsg(r40, @selector(setText:), @"加载失败，请检查网络连接");
    r42 = DYMsg((*DYVal(v8)), @selector(statusLabel));
    r43 = DYMsg(r42, @selector(setHidden:), 0);
    goto label_0x3c80c8;

label_0x3c8040: ;

label_0x3c8044: ;
    r44 = DYMsg((*DYVal(v8)), @selector(setCursor:forTab:), v2, r26[0x40]);
    r45 = DYMsg((*DYVal(v8)), @selector(activeTab));
    if (r45 != r26[0x40]) goto label_0x3c80bc;
    r46 = DYMsg(r5, @selector(count));
    r47 = DYMsg((*DYVal(v8)), @selector(statusLabel));
    r48 = DYMsg(r47, @selector(setHidden:), (r46 != 0));
    r49 = DYMsg(r5, @selector(count));
    if (r49) goto label_0x3c80a4;
    r50 = DYMsg((*DYVal(v8)), @selector(statusLabel));
    r51 = DYMsg(r50, @selector(setText:), @"没有找到匹配的桌宠");

label_0x3c80a4: ;
    r52 = DYMsg((*DYVal(v8)), @selector(collectionView));
    r53 = DYMsg(r52, @selector(reloadData));

label_0x3c80c4: ;

label_0x3c80c8: ;
    if (stack_chk_guard != v8) goto label_0x3c80e8;
    return (*DYVal(v8));

label_0x3c80e8: ;

label_0x3c7e80: ;
label_0x3c7ed4: ;
label_0x3c7eec: ;
label_0x3c7f18: ;
label_0x3c7f24: ;
label_0x3c7f84: ;
label_0x3c7f88: ;
label_0x3c7fa0: ;
label_0x3c80bc: ;
label_0x3c80cc: ;
label_0x3c80d0: ;
    return (DYVal)DYVal();
}

// [0x3c80ec..0x3c8170]
DYVal hook_or_fn_0x3c80ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(searchToken));
    if (arg0[0x30] != r1) goto label_0x3c8168;
    r2 = DYMsg(r1, @selector(setCurrentQuery:), arg2);
    r3 = DYMsg(arg0[0x20], @selector(pets));
    r4 = DYMsg(r3, @selector(removeAllObjects));
    r5 = DYMsg(arg0[0x20], @selector(rankPets));
    r6 = DYMsg(r5, @selector(removeAllObjects));
    r7 = DYMsg(arg0[0x20], @selector(setNextCursor:), 0);
    r8 = DYMsg(arg0[0x20], @selector(setRankNextCursor:), 0);
    return DYMsg(arg0[0x20], @selector(fetchPetsReset:), 1);

label_0x3c8168: ;
    return v0;
}

// [0x3c8238..0x3c8288] // GlobalBlock struct @ 0x74a018
DYVal __global_block_invoke_0x3c8238(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(arg1, @selector(length));
    if (arg2) goto label_0x3c827c;
    if (!r1) goto label_0x3c827c;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;

label_0x3c827c: ;
    return (DYVal)DYVal();
}

// [0x3c8288..0x3c82b8]
DYVal hook_or_fn_0x3c8288(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3c82b8(arg0[0x20], arg1, arg2, arg3);
    r2 = hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
    return hook_or_fn_0x3ba01c(@"快捷按钮图标已更换", @"支持静态图与 GIF 动图", 2, arg3);
}

#pragma mark - @implementation DIMoreIconPickerDelegate

@implementation DIMoreIconPickerDelegate

// [0x3c8170..0x3c8238]
- (void)picker:(id)picker didFinishPicking:(id)didFinishPicking {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(picker, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    r2 = DYMsg(didFinishPicking, @selector(firstObject));
    if (!r2) goto label_0x3c822c;
    r3 = DYMsg(r2, @selector(itemProvider));
    r4 = DYMsg(DYVal(UTTypeGIF), @selector(identifier));
    r5 = DYMsg(r3, @selector(hasItemConformingToTypeIdentifier:), r4);
    if (!r5) goto label_0x3c81ec;
    goto label_0x3c8208;

label_0x3c81ec: ;
    r6 = DYMsg(DYVal(UTTypeImage), @selector(identifier));

label_0x3c8208: ;
    r7 = DYMsg(r3, @selector(loadDataRepresentationForTypeIdentifier:completionHandler:), r6, __global_block_0x3c8238);

label_0x3c822c: ;
    return;
}

@end
