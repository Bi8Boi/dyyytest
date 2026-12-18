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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x3c66c0;
    r2 = [NSJSONSerialization JSONObjectWithData:arg1 options:0 error:0];
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg1, 0);
    if (!(r4 & 1)) goto label_0x3c66c8;
    r5 = [(id)r2 objectForKeyedSubscript:@"pets"];
    goto label_0x3c66d4;

label_0x3c66c0: ;
    goto label_0x3c67d0;
    r6 = [NSArray class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r6);
    r8 = [((cond != 0) ? r2 : 0) countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r8) goto label_0x3c6794;

label_0x3c66fc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3c670c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, ((cond != 0) ? r2 : 0));

label_0x3c670c: ;
    r10 = [NSDictionary class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x3c6744;
    r12 = [v8[0] objectForKeyedSubscript:@"slug"];
    r13 = [(id)r12 isEqualToString:arg0[0x20]];
    if (r13) goto label_0x3c6768;
    if ((0 + 1) < r8) goto label_0x3c6700;
    r14 = [((cond != 0) ? r2 : 0) countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r14) goto label_0x3c66fc;
    goto label_0x3c67c4;

label_0x3c6768: ;
    r15 = [v8[0] objectForKeyedSubscript:@"spritesheetUrl"];
    if (!r15) goto label_0x3c679c;
    goto label_0x3c67bc;

label_0x3c6794: ;
    goto label_0x3c67c4;

label_0x3c679c: ;
    r16 = [v8[0] objectForKeyedSubscript:@"spritesheetPath"];

label_0x3c67bc: ;
    r17 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x18);
    if ((*stack_chk_guard) != &hook_or_fn_0x3c6834) goto label_0x3c6830;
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
    r1 = [(id)*(arg0 + 0x30) downloadAndApplyPet:arg2 spriteURLString:((v8 == 0) ? @"" : v8)];
    return *(arg0 + 0x30);
}

// [0x3c686c..0x3c6970]
DYVal hook_or_fn_0x3c686c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    if (arg3) goto label_0x3c689c;
    r1 = [(id)arg1 length];
    if (r1 hi 0x7f) goto label_0x3c68e8;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x48, arg2, arg3);
    return arg1;

label_0x3c68e8: ;
    r3 = hook_or_fn_0x3bcc68(arg1);
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);
    goto label_0x3c68d0;

label_0x3c689c: ;
label_0x3c68d0: ;
    return (DYVal)DYVal();
}

// [0x3c6970..0x3c69c8]
DYVal hook_or_fn_0x3c6970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x20) setDownloadingSlug:0];
    r2 = [(id)*(arg0 + 0x20) collectionView];
    r3 = [(id)r2 reloadData];
    return hook_or_fn_0x3ba01c(@"下载桌宠失败", @"请稍后重试", 4, arg3);
}

// [0x3c69c8..0x3c6b10] // Keys: DYInsEnhancedMore_PetName, DYInsEnhancedMore_PetSlug | Refs: NSString, NSUserDefaults, UIImpactFeedbackGenerator
DYVal hook_or_fn_0x3c69c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    if (!*(arg0 + 0x40)) goto label_0x3c6b04;
    r1 = [(id)*(arg0 + 0x40) setDownloadingSlug:0];
    if (!arg0[0x20]) goto label_0x3c6adc;
    r2 = hook_or_fn_0x3c6b10(r1, v30, arg0[0x38], arg3);
    r3 = hook_or_fn_0x3bcc10(r2, v30, arg0[0x38], arg3);
    r4 = [arg0[0x38] writeToFile:r3 atomically:1];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 setObject:arg0[0x30] forKey:@"DYInsEnhancedMore_PetSlug"];
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = [(id)r7 setObject:arg0[0x28] forKey:@"DYInsEnhancedMore_PetName"];
    g_data_0x88f348 = arg0[0x20];
    g_data_0x88bec9 = 1;
    r9 = hook_or_fn_0x3c6cd4(g_data_0x88f348, v30, arg0[0x28], @"DYInsEnhancedMore_PetName");
    r10 = hook_or_fn_0x4b5278(r9, v30, arg0[0x28], @"DYInsEnhancedMore_PetName");
    r11 = [(id)*(arg0 + 0x40) refreshTabAndChrome];
    r12 = [(id)*(arg0 + 0x40) collectionView];
    r13 = [(id)r12 reloadData];
    r14 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r15 = [(id)r14 impactOccurred];
    r16 = [NSString stringWithFormat:@"已换上桌宠 · %@"];
    r17 = hook_or_fn_0x3ba01c(r16, 0, 2, @"DYInsEnhancedMore_PetName");
    goto label_0x3c6b04;

label_0x3c6adc: ;
    r18 = [(id)*(arg0 + 0x40) collectionView];
    r19 = [(id)r18 reloadData];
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
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3c6cb4;
    r2 = [(id)arg2 length];
    if (!r2) goto label_0x3c6cb4;
    r3 = hook_or_fn_0x3bcb2c(arg0, arg1, arg2, v30);
    r4 = [(id)arg2 writeToFile:r3 atomically:1];
    r5 = hook_or_fn_0x3c6d6c(r3, arg1, r3, 1);
    r6 = [NSMutableArray array];
    r7 = [(id)r5 countByEnumeratingWithState:&local_0x10 objects:&local_0x80 count:16];
    if (!r7) goto label_0x3c6c00;

label_0x3c6bb4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3c6bc4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r9 = [(*v8)[0] objectForKeyedSubscript:@"slug"];
    r10 = [(id)r9 isEqualToString:arg0];
    if ((r10 & 1)) goto label_0x3c6be8;
    r11 = [(id)r6 addObject:(*v8)[0]];
    if ((0 + 1) < r7) goto label_0x3c6bb8;
    r12 = [(id)r5 countByEnumeratingWithState:&local_0x10 objects:&local_0x80 count:16];
    if (r12) goto label_0x3c6bb4;
    r13 = [(id)arg1 length];
    r14 = [NSDate date];
    r15 = [(id)r14 timeIntervalSince1970];
    r16 = [NSNumber numberWithDouble:d0];
    r17 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x50 count:3];
    r18 = [(id)r6 insertObject:r17 atIndex:0];
    r19 = hook_or_fn_0x3c762c(r6, r17, 0);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3c6cd0;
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
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x3c6cec, arg2, arg3);
}

// [0x3c6cec..0x3c6d6c] // GlobalBlock struct @ 0x74a638
DYVal __global_block_invoke_0x3c6cec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88f3a0 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x3c6d4c;

label_0x3c6d20: ;
    if ((*v8) == g_data_0x88f000) goto label_0x3c6d30;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] refreshIcon];
    if ((0 + 1) < r2) goto label_0x3c6d24;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x3c6d20;
    r6 = hook_or_fn_0x3bba9c(r1, &local_0x0, &local_0x48);
    r7 = hook_or_fn_0x3bb500(r6, &local_0x0, &local_0x48);
    if ((*stack_chk_guard) != (*v8)) goto label_0x3c6d68;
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [NSFileManager defaultManager];
    r3 = [NSMutableArray array];
    r4 = [NSMutableSet set];
    r5 = [NSMutableDictionary dictionary];
    r6 = hook_or_fn_0x3c76f4(r5, arg1, arg2, arg3);
    r7 = [NSData dataWithContentsOfFile:r6];
    r8 = [(id)r7 length];
    if (!r8) goto label_0x3c6e58;
    r9 = [NSJSONSerialization JSONObjectWithData:r7 options:0 error:0];
    r10 = [NSArray class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, r7, 0);
    goto label_0x3c6e5c;

label_0x3c6e58: ;
    r12 = [NSArray class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r12);
    if (!(r13 & 1)) goto label_0x3c6f30;
    r14 = [0 countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xe0) count:16];
    if (!r14) goto label_0x3c6f2c;

label_0x3c6e94: ;

label_0x3c6e98: ;
    if ((*v8) == (*v8)) goto label_0x3c6ea8;
    r15 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x3c6ea8: ;
    r16 = [NSDictionary class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r16);
    if (!(r17 & 1)) goto label_0x3c6f10;
    r18 = [v8[0] objectForKeyedSubscript:@"slug"];
    r19 = [NSString class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19, @"slug");
    if (!(r20 & 1)) goto label_0x3c6ef4;
    r21 = [v8[0] objectForKeyedSubscript:@"slug"];
    goto label_0x3c6ef8;

label_0x3c6ef4: ;
    r22 = [0 length];
    if (!r22) goto label_0x3c6f0c;
    r23 = [(id)r5 setObject:v8[0] forKeyedSubscript:0];
    if ((0 + 1) < r14) goto label_0x3c6e98;
    r24 = [0 countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xe0) count:16];
    if (r24) goto label_0x3c6e94;

label_0x3c6f30: ;
    r25 = [(id)r1 arrayForKey:@"DYInsEnhancedMore_DownloadedPets_v1"];
    r26 = [NSArray class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r26, @"DYInsEnhancedMore_DownloadedPets_v1");
    if (!(r27 & 1)) goto label_0x3c7064;
    r28 = [(id)r25 countByEnumeratingWithState:&local_0x100 objects:&local_0x2e0 count:16];
    if (!r28) goto label_0x3c705c;

label_0x3c6f90: ;

label_0x3c6f94: ;
    if ((*v8) == (*v8)) goto label_0x3c6fa4;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r25);

label_0x3c6fa4: ;
    r30 = [NSDictionary class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r30);
    if (!(r31 & 1)) goto label_0x3c7040;
    r32 = [v8[0] objectForKeyedSubscript:@"slug"];
    r33 = [NSString class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r33, @"slug");
    if (!(r34 & 1)) goto label_0x3c6ff0;
    r35 = [v8[0] objectForKeyedSubscript:@"slug"];
    goto label_0x3c6ff4;

label_0x3c6ff0: ;
    r36 = [0 length];
    if (!r36) goto label_0x3c703c;
    r37 = [(id)r4 containsObject:0];
    if ((r37 & 1)) goto label_0x3c703c;
    r38 = hook_or_fn_0x3bcb2c(0, 0);
    r39 = [(id)r2 fileExistsAtPath:r38];
    if (!r39) goto label_0x3c703c;
    r40 = [(id)r4 addObject:0];
    r41 = [(id)r3 addObject:v8[0]];
    if ((0 + 1) < r28) goto label_0x3c6f94;
    r42 = [(id)r25 countByEnumeratingWithState:&local_0x100 objects:&local_0x2e0 count:16];
    if (r42) goto label_0x3c6f90;
    r43 = [NSArray class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r43, &local_0x100, &local_0x2e0);
    if (!(r44 & 1)) goto label_0x3c716c;
    r45 = [0 countByEnumeratingWithState:&local_0xc0 objects:&local_0x260 count:16];
    if (!r45) goto label_0x3c7174;

label_0x3c7098: ;

label_0x3c709c: ;
    if ((*v8) == (*v8)) goto label_0x3c70ac;
    r46 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x3c70ac: ;
    r47 = [NSDictionary class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r47);
    if (!(r48 & 1)) goto label_0x3c714c;
    r49 = [v8[0] objectForKeyedSubscript:@"slug"];
    r50 = [NSString class];
    r51 = DY_SDK_CALL(objc_opt_isKindOfClass, r49, r50, @"slug");
    if (!(r51 & 1)) goto label_0x3c70f8;
    r52 = [v8[0] objectForKeyedSubscript:@"slug"];
    goto label_0x3c70fc;

label_0x3c70f8: ;
    r53 = [0 length];
    if (!r53) goto label_0x3c7148;
    r54 = [(id)r4 containsObject:0];
    if ((r54 & 1)) goto label_0x3c7148;
    r55 = hook_or_fn_0x3bcb2c(0, 0);
    r56 = [(id)r2 fileExistsAtPath:r55];
    if (!r56) goto label_0x3c7148;
    r57 = [(id)r4 addObject:0];
    r58 = [(id)r3 addObject:v8[0]];
    if ((0 + 1) < r45) goto label_0x3c709c;
    r59 = [0 countByEnumeratingWithState:&local_0xc0 objects:&local_0x260 count:16];
    if (r59) goto label_0x3c7098;
    goto label_0x3c7178;

label_0x3c716c: ;
    goto label_0x3c717c;

label_0x3c7174: ;

label_0x3c717c: ;
    r60 = hook_or_fn_0x3bd0ec();
    r61 = [(id)r2 contentsOfDirectoryAtPath:r60 error:0];
    r62 = [(id)r61 countByEnumeratingWithState:&local_0x80 objects:&local_0x1e0 count:16];
    if (!r62) goto label_0x3c745c;

label_0x3c71dc: ;

label_0x3c71e4: ;
    if ((*v8) == (*v8)) goto label_0x3c71f4;
    r63 = DY_SDK_CALL(objc_enumerationMutation, r61);

label_0x3c71f4: ;
    r64 = [v8[0] pathExtension];
    r65 = [(id)r64 lowercaseString];
    r66 = [(id)r65 isEqualToString:@"webp"];
    if (!r66) goto label_0x3c7440;
    r67 = [v8[0] stringByDeletingPathExtension];
    r68 = [(id)r67 length];
    if (!r68) goto label_0x3c7434;
    r69 = [(id)r4 containsObject:r67];
    if ((r69 & 1)) goto label_0x3c7434;
    r70 = [(id)r60 stringByAppendingPathComponent:v8[0]];
    r71 = [(id)r2 attributesOfItemAtPath:r70 error:0];
    r72 = [(id)r71 objectForKeyedSubscript:r70];
    r73 = [(id)r5 objectForKeyedSubscript:r67];
    r74 = [(id)r73 objectForKeyedSubscript:@"displayName"];
    r75 = [NSString class];
    r76 = DY_SDK_CALL(objc_opt_isKindOfClass, r74, r75, @"displayName", 0);
    if (!(r76 & 1)) goto label_0x3c7318;
    r77 = [(id)r73 objectForKeyedSubscript:@"displayName"];
    r78 = [(id)r77 length];
    if (!r78) goto label_0x3c7318;
    r79 = [(id)r73 objectForKeyedSubscript:@"displayName"];
    goto label_0x3c736c;

label_0x3c7318: ;
    r80 = hook_or_fn_0x3bcad4();
    r81 = [(id)r67 isEqualToString:r80];
    if (!(r81 & 1)) goto label_0x3c735c;
    r82 = hook_or_fn_0x3c7734(r81, r80);
    goto label_0x3c7364;
    if (!(r76 & 1)) goto label_0x3c7370;
    r83 = [(id)r4 addObject:r67];
    if (r72) goto label_0x3c73c0;
    r84 = [NSDate date];

label_0x3c73c0: ;
    r85 = [(id)v0 timeIntervalSince1970];
    r86 = [NSNumber numberWithDouble:d0];
    r87 = [NSDictionary dictionaryWithObjects:&local_0x1c8 forKeys:&local_0x1b0 count:3];
    r88 = [(id)r3 addObject:r87];
    if (r72) goto label_0x3c7418;
    if ((0 + 1) < r62) goto label_0x3c71e4;
    r89 = [(id)r61 countByEnumeratingWithState:&local_0x80 objects:&local_0x1e0 count:16];
    if (r89) goto label_0x3c71dc;

label_0x3c745c: ;
    r90 = hook_or_fn_0x3bcad4();
    r91 = [(id)r90 length];
    if (!r91) goto label_0x3c747c;
    r92 = [(id)r4 containsObject:r90];
    if (!(r92 & 1)) goto label_0x3c74b0;

label_0x3c747c: ;
    if ((1 & 1)) goto label_0x3c75d0;
    r93 = [(id)r3 count];
    if (!r93) goto label_0x3c75ec;
    r94 = hook_or_fn_0x3c76f4(r93);
    r95 = [(id)r2 fileExistsAtPath:r94];
    if (!(r95 & 1)) goto label_0x3c75d0;
    goto label_0x3c75ec;

label_0x3c74b0: ;
    r96 = hook_or_fn_0x3bcc10();
    r97 = hook_or_fn_0x3bcb2c(r90);
    r98 = [(id)r2 fileExistsAtPath:r96];
    if (!r98) goto label_0x3c74fc;
    r99 = [(id)r2 fileExistsAtPath:r97];
    if ((r99 & 1)) goto label_0x3c74fc;
    r100 = [(id)r2 copyItemAtPath:r96 toPath:r97 error:0];
    r101 = [(id)r2 fileExistsAtPath:r97];
    if (!r101) goto label_0x3c75c4;
    r102 = hook_or_fn_0x3c7734(r101, r97, r97);
    r103 = [NSDate date];
    r104 = [(id)r103 timeIntervalSince1970];
    r105 = [NSNumber numberWithDouble:d0];
    r106 = [NSDictionary dictionaryWithObjects:&local_0x198 forKeys:&local_0x180 count:3];
    r107 = [(id)r3 insertObject:r106 atIndex:0];
    goto label_0x3c75d0;
    if (!(1 & 1)) goto label_0x3c7488;

label_0x3c75d0: ;
    r108 = [(id)r1 setObject:r3 forKey:@"DYInsEnhancedMore_DownloadedPets_v1"];
    r109 = hook_or_fn_0x3c7694(r3, r3, @"DYInsEnhancedMore_DownloadedPets_v1");
    if ((*stack_chk_guard) != v8) goto label_0x3c7628;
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
    r1 = [super viewDidLoad];
    r2 = [DAITheme canvasBg];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [NSMutableArray array];
    r6 = [self setPets:r5];
    r7 = [NSMutableArray array];
    r8 = [self setRankPets:r7];
    r9 = hook_or_fn_0x3c6d6c(r7, @selector(viewDidLoad), r7);
    r10 = [self setDownloadedPets:r9];
    r11 = [NSMutableSet set];
    r12 = [self setSelectedSlugs:r11];
    r13 = [NSCache new];
    r14 = [self setPreviewCache:r13];
    r15 = [self previewCache];
    r16 = [(id)r15 setCountLimit:240];
    r17 = [DAITheme makeTopBarPillButtonWithTitle:@"关闭桌宠" target:self action:@selector(handleRightTopAction)];
    self->_rightActionBtn = r17;
    r18 = [NSArray arrayWithObjects:(v29 - 0x88) count:1];
    r19 = [DAITheme buildDYinsTopBarForViewController:self title:@"Petdex 桌宠" rightButtons:r18];
    self->_topBar = r19;
    r20 = [self view];
    r21 = [(id)r20 addSubview:self->_topBar];
    r22 = [[UISegmentedControl alloc] initWithItems:@[@"在线精选", @"下载排行榜", @"已下载 (0)"]];
    self->_tabSegment = r22;
    r23 = [self->_tabSegment setTranslatesAutoresizingMaskIntoConstraints:0];
    r24 = [self->_tabSegment setSelectedSegmentIndex:0];
    r25 = [DAITheme monoSoftBg];
    r26 = [self->_tabSegment setBackgroundColor:r25];
    r27 = [DAITheme monoAccentBg];
    r28 = [self->_tabSegment setSelectedSegmentTintColor:r27];
    r29 = [DAITheme secondaryText];
    r30 = [UIFont systemFontOfSize:r27 weight:@"Petdex 桌宠"];
    r31 = [NSDictionary dictionaryWithObjects:(v29 - 0x98) forKeys:(v29 - 0xa8) count:2];
    r32 = [self->_tabSegment setTitleTextAttributes:r31 forState:0];
    r33 = [DAITheme monoAccentFg];
    r34 = [UIFont systemFontOfSize:r31 weight:0];
    r35 = [NSDictionary dictionaryWithObjects:(v29 - 0xb8) forKeys:(v29 - 0xc8) count:2];
    r36 = [self->_tabSegment setTitleTextAttributes:r35 forState:4];
    r37 = [self->_tabSegment addTarget:self action:@selector(handleTabChanged) forControlEvents:0x1000];
    r38 = [self view];
    r39 = [(id)r38 addSubview:self->_tabSegment];
    r40 = [UIView new];
    r41 = [(id)r40 setTranslatesAutoresizingMaskIntoConstraints:0];
    r42 = [DAITheme cardBg];
    r43 = [(id)r40 setBackgroundColor:r42];
    r44 = [(id)r40 layer];
    r45 = [(id)r44 setCornerRadius:18];
    r46 = [(id)r40 layer];
    r47 = [(id)r46 setBorderWidth:18];
    r48 = [DAITheme cardBorder];
    r49 = [(id)r48 CGColor];
    r50 = [(id)r40 layer];
    r51 = [(id)r50 setBorderColor:r49];
    r52 = [self view];
    r53 = [(id)r52 addSubview:r40];
    r54 = [DAITheme secondaryText];
    r55 = [DAITheme amberSymbol:@"magnifyingglass" tint:r54];
    r56 = [[UIImageView alloc] initWithImage:r55];
    r57 = [(id)r56 setTranslatesAutoresizingMaskIntoConstraints:0];
    r58 = [(id)r56 setContentMode:1];
    r59 = [(id)r40 addSubview:r56];
    r60 = [UITextField new];
    self->_searchField = r60;
    r61 = [self->_searchField setTranslatesAutoresizingMaskIntoConstraints:0];
    r62 = [self->_searchField setPlaceholder:@"搜索桌宠名称或作者"];
    r63 = [UIFont systemFontOfSize:14];
    r64 = [self->_searchField setFont:r63];
    r65 = [DAITheme primaryText];
    r66 = [self->_searchField setTextColor:r65];
    r67 = [self->_searchField setClearButtonMode:1];
    r68 = [self->_searchField setReturnKeyType:6];
    r69 = [self->_searchField setDelegate:self];
    r70 = [self->_searchField addTarget:self action:@selector(handleSearchChanged) forControlEvents:0x20000];
    r71 = [(id)r40 addSubview:self->_searchField];
    r72 = [UICollectionViewFlowLayout new];
    r73 = [(id)r72 setMinimumInteritemSpacing:self->_searchField];
    r74 = [(id)r72 setMinimumLineSpacing:self->_searchField];
    r75 = [(id)r72 setSectionInset:self->_searchField];
    r76 = [[UICollectionView alloc] initWithFrame:r72 collectionViewLayout:@selector(handleSearchChanged)];
    self->_collectionView = r76;
    r77 = [self->_collectionView setTranslatesAutoresizingMaskIntoConstraints:0];
    r78 = [UIColor clearColor];
    r79 = [self->_collectionView setBackgroundColor:r78];
    r80 = [self->_collectionView setAlwaysBounceVertical:1];
    r81 = [self->_collectionView setKeyboardDismissMode:1];
    r82 = [self->_collectionView setDataSource:self];
    r83 = [self->_collectionView setDelegate:self];
    r84 = [DIPetdexGridCell class];
    r85 = [self->_collectionView registerClass:r84 forCellWithReuseIdentifier:@"PetCell"];
    r86 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleCellLongPress:)];
    r87 = [(id)r86 setMinimumPressDuration:self];
    r88 = [self->_collectionView addGestureRecognizer:r86];
    r89 = [self view];
    r90 = [(id)r89 addSubview:self->_collectionView];
    r91 = [UILabel new];
    self->_statusLabel = r91;
    r92 = [self->_statusLabel setTranslatesAutoresizingMaskIntoConstraints:0];
    r93 = [UIFont systemFontOfSize:0 weight:@selector(handleCellLongPress:)];
    r94 = [self->_statusLabel setFont:r93];
    r95 = [DAITheme secondaryText];
    r96 = [self->_statusLabel setTextColor:r95];
    r97 = [self->_statusLabel setTextAlignment:1];
    r98 = [self->_statusLabel setNumberOfLines:0];
    r99 = [self->_statusLabel setHidden:1];
    r100 = [self view];
    r101 = [(id)r100 addSubview:self->_statusLabel];
    r102 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:100];
    self->_loadingIndicator = r102;
    r103 = [self->_loadingIndicator setTranslatesAutoresizingMaskIntoConstraints:0];
    r104 = [self->_loadingIndicator setHidesWhenStopped:1];
    r105 = [self view];
    r106 = [(id)r105 addSubview:self->_loadingIndicator];
    r107 = [UIView new];
    self->_editBar = r107;
    r108 = [self->_editBar setTranslatesAutoresizingMaskIntoConstraints:0];
    r109 = [DAITheme cardBg];
    r110 = [self->_editBar setBackgroundColor:r109];
    r111 = [self->_editBar layer];
    r112 = [(id)r111 setCornerRadius:22];
    r113 = [self->_editBar layer];
    r114 = [(id)r113 setCornerCurve:(*kCACornerCurveContinuous)];
    r115 = [self->_editBar layer];
    r116 = [(id)r115 setBorderWidth:22];
    r117 = [DAITheme cardBorder];
    r118 = [(id)r117 CGColor];
    r119 = [self->_editBar layer];
    r120 = [(id)r119 setBorderColor:r118];
    r121 = [UIColor blackColor];
    r122 = [(id)r121 CGColor];
    r123 = [self->_editBar layer];
    r124 = [(id)r123 setShadowColor:r122];
    r125 = [self->_editBar layer];
    r126 = [(id)r125 setShadowOpacity:r122];
    r127 = [self->_editBar layer];
    r128 = [(id)r127 setShadowRadius:r122];
    r129 = [self->_editBar layer];
    r130 = [(id)r129 setShadowOffset:r122];
    r131 = [self->_editBar setHidden:1];
    r132 = [self view];
    r133 = [(id)r132 addSubview:self->_editBar];
    r134 = [UIButton buttonWithType:1];
    self->_selectAllBtn = r134;
    r135 = [self->_selectAllBtn setTranslatesAutoresizingMaskIntoConstraints:0];
    r136 = [self->_selectAllBtn setTitle:@"全选" forState:0];
    r137 = [UIFont systemFontOfSize:@"全选" weight:0];
    r138 = [self->_selectAllBtn titleLabel];
    r139 = [(id)r138 setFont:r137];
    r140 = [DAITheme primaryText];
    r141 = [self->_selectAllBtn setTitleColor:r140 forState:0];
    r142 = [self->_selectAllBtn addTarget:self action:@selector(handleToggleSelectAll) forControlEvents:64];
    r143 = [self->_editBar addSubview:self->_selectAllBtn];
    r144 = [UIButton buttonWithType:1];
    self->_deleteSelectedBtn = r144;
    r145 = [self->_deleteSelectedBtn setTranslatesAutoresizingMaskIntoConstraints:0];
    r146 = [self->_deleteSelectedBtn setTitle:@"删除已选" forState:0];
    r147 = [UIFont systemFontOfSize:@"删除已选" weight:0];
    r148 = [self->_deleteSelectedBtn titleLabel];
    r149 = [(id)r148 setFont:r147];
    r150 = [UIColor whiteColor];
    r151 = [self->_deleteSelectedBtn setTitleColor:r150 forState:0];
    r152 = [UIColor systemRedColor];
    r153 = [self->_deleteSelectedBtn setBackgroundColor:r152];
    r154 = [self->_deleteSelectedBtn layer];
    r155 = [(id)r154 setCornerRadius:16];
    r156 = [self->_deleteSelectedBtn addTarget:self action:@selector(handleDeleteSelected) forControlEvents:64];
    r157 = [self->_editBar addSubview:self->_deleteSelectedBtn];
    r158 = [self->_topBar topAnchor];
    r159 = [self view];
    r160 = [(id)r159 topAnchor];
    r161 = [(id)r158 constraintEqualToAnchor:r160];
    r162 = [self->_topBar leadingAnchor];
    r163 = [self view];
    r164 = [(id)r163 leadingAnchor];
    r165 = [(id)r162 constraintEqualToAnchor:r164];
    r166 = [self->_topBar trailingAnchor];
    r167 = [self view];
    r168 = [(id)r167 trailingAnchor];
    r169 = [(id)r166 constraintEqualToAnchor:r168];
    r170 = [self->_topBar bottomAnchor];
    r171 = [self view];
    r172 = [(id)r171 safeAreaLayoutGuide];
    r173 = [(id)r172 topAnchor];
    r174 = [(id)r170 constraintEqualToAnchor:r173 constant:@selector(handleDeleteSelected)];
    r175 = [self->_tabSegment topAnchor];
    r176 = [self->_topBar bottomAnchor];
    r177 = [(id)r175 constraintEqualToAnchor:r176 constant:@selector(handleDeleteSelected)];
    r178 = [self->_tabSegment leadingAnchor];
    r179 = [self view];
    r180 = [(id)r179 leadingAnchor];
    r181 = [(id)r178 constraintEqualToAnchor:r180 constant:@selector(handleDeleteSelected)];
    r182 = [self->_tabSegment trailingAnchor];
    r183 = [self view];
    r184 = [(id)r183 trailingAnchor];
    r185 = [(id)r182 constraintEqualToAnchor:r184 constant:@selector(handleDeleteSelected)];
    r186 = [self->_tabSegment heightAnchor];
    r187 = [(id)r186 constraintEqualToConstant:r184];
    r188 = [(id)r40 topAnchor];
    r189 = [self->_tabSegment bottomAnchor];
    r190 = [(id)r188 constraintEqualToAnchor:r189 constant:@selector(handleDeleteSelected)];
    r191 = [(id)r40 leadingAnchor];
    r192 = [self view];
    r193 = [(id)r192 leadingAnchor];
    r194 = [(id)r191 constraintEqualToAnchor:r193 constant:@selector(handleDeleteSelected)];
    r195 = [(id)r40 trailingAnchor];
    r196 = [self view];
    r197 = [(id)r196 trailingAnchor];
    r198 = [(id)r195 constraintEqualToAnchor:r197 constant:@selector(handleDeleteSelected)];
    r199 = [(id)r40 heightAnchor];
    r200 = [(id)r199 constraintEqualToConstant:r197];
    r201 = [(id)r56 leadingAnchor];
    r202 = [(id)r40 leadingAnchor];
    r203 = [(id)r201 constraintEqualToAnchor:r202 constant:@selector(handleDeleteSelected)];
    r204 = [(id)r56 centerYAnchor];
    r205 = [(id)r40 centerYAnchor];
    r206 = [(id)r204 constraintEqualToAnchor:r205];
    r207 = [(id)r56 widthAnchor];
    r208 = [(id)r207 constraintEqualToConstant:r205];
    r209 = [(id)r56 heightAnchor];
    r210 = [(id)r209 constraintEqualToConstant:r205];
    r211 = [self->_searchField leadingAnchor];
    r212 = [(id)r56 trailingAnchor];
    r213 = [(id)r211 constraintEqualToAnchor:r212 constant:@selector(handleDeleteSelected)];
    r214 = [self->_searchField trailingAnchor];
    r215 = [(id)r40 trailingAnchor];
    r216 = [(id)r214 constraintEqualToAnchor:r215 constant:@selector(handleDeleteSelected)];
    r217 = [self->_searchField topAnchor];
    r218 = [(id)r40 topAnchor];
    r219 = [(id)r217 constraintEqualToAnchor:r218];
    r220 = [self->_searchField bottomAnchor];
    r221 = [(id)r40 bottomAnchor];
    r222 = [(id)r220 constraintEqualToAnchor:r221];
    r223 = [self->_collectionView topAnchor];
    r224 = [(id)r40 bottomAnchor];
    r225 = [(id)r223 constraintEqualToAnchor:r224 constant:@selector(handleDeleteSelected)];
    r226 = [self->_collectionView leadingAnchor];
    r227 = [self view];
    r228 = [(id)r227 leadingAnchor];
    r229 = [(id)r226 constraintEqualToAnchor:r228];
    r230 = [self->_collectionView trailingAnchor];
    r231 = [self view];
    r232 = [(id)r231 trailingAnchor];
    r233 = [(id)r230 constraintEqualToAnchor:r232];
    r234 = [self->_collectionView bottomAnchor];
    r235 = [self view];
    r236 = [(id)r235 bottomAnchor];
    r237 = [(id)r234 constraintEqualToAnchor:r236];
    r238 = [self->_statusLabel centerXAnchor];
    r239 = [self->_collectionView centerXAnchor];
    r240 = [(id)r238 constraintEqualToAnchor:r239];
    r241 = [self->_statusLabel centerYAnchor];
    r242 = [self->_collectionView centerYAnchor];
    r243 = [(id)r241 constraintEqualToAnchor:r242];
    r244 = [self->_statusLabel leadingAnchor];
    r245 = [self view];
    r246 = [(id)r245 leadingAnchor];
    r247 = [(id)r244 constraintGreaterThanOrEqualToAnchor:r246 constant:@selector(handleDeleteSelected)];
    r248 = [self->_loadingIndicator centerXAnchor];
    r249 = [self->_collectionView centerXAnchor];
    r250 = [(id)r248 constraintEqualToAnchor:r249];
    r251 = [self->_loadingIndicator centerYAnchor];
    r252 = [self->_collectionView centerYAnchor];
    r253 = [(id)r251 constraintEqualToAnchor:r252];
    r254 = [self->_editBar leadingAnchor];
    r255 = [self view];
    r256 = [(id)r255 leadingAnchor];
    r257 = [(id)r254 constraintEqualToAnchor:r256 constant:@selector(handleDeleteSelected)];
    r258 = [self->_editBar trailingAnchor];
    r259 = [self view];
    r260 = [(id)r259 trailingAnchor];
    r261 = [(id)r258 constraintEqualToAnchor:r260 constant:@selector(handleDeleteSelected)];
    r262 = [self->_editBar bottomAnchor];
    r263 = [self view];
    r264 = [(id)r263 safeAreaLayoutGuide];
    r265 = [(id)r264 bottomAnchor];
    r266 = [(id)r262 constraintEqualToAnchor:r265 constant:@selector(handleDeleteSelected)];
    r267 = [self->_editBar heightAnchor];
    r268 = [(id)r267 constraintEqualToConstant:r265];
    r269 = [self->_selectAllBtn leadingAnchor];
    r270 = [self->_editBar leadingAnchor];
    r271 = [(id)r269 constraintEqualToAnchor:r270 constant:@selector(handleDeleteSelected)];
    r272 = [self->_selectAllBtn centerYAnchor];
    r273 = [self->_editBar centerYAnchor];
    r274 = [(id)r272 constraintEqualToAnchor:r273];
    r275 = [self->_deleteSelectedBtn trailingAnchor];
    r276 = [self->_editBar trailingAnchor];
    r277 = [(id)r275 constraintEqualToAnchor:r276 constant:@selector(handleDeleteSelected)];
    r278 = [self->_deleteSelectedBtn centerYAnchor];
    r279 = [self->_editBar centerYAnchor];
    r280 = [(id)r278 constraintEqualToAnchor:r279];
    r281 = [self->_deleteSelectedBtn heightAnchor];
    r282 = [(id)r281 constraintEqualToConstant:r279];
    r283 = [self->_deleteSelectedBtn widthAnchor];
    r284 = [(id)r283 constraintGreaterThanOrEqualToConstant:r279];
    r285 = [NSArray arrayWithObjects:&local_0x3f0 count:39];
    r286 = [NSLayoutConstraint activateConstraints:r285];
    r287 = [self refreshTabAndChrome];
    r288 = [self fetchPetsReset:1];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3c3d8c;
    return;

label_0x3c3d8c: ;
    return;
}

// [0x3c3d90..0x3c3ddc]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    return;
}

// [0x3c3ddc..0x3c3fd8]
- (id)filteredDownloadedPets {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = [self currentQuery];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x3c3fac;
    r3 = [self currentQuery];
    r4 = [(id)r3 lowercaseString];
    r5 = [NSMutableArray array];
    r6 = [self downloadedPets];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r7) goto label_0x3c3fa0;

label_0x3c3e7c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3c3e8c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x3c3e8c: ;
    r9 = [v8[0] objectForKeyedSubscript:@"displayName"];
    r10 = [NSString class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, @"displayName");
    if (!(r11 & 1)) goto label_0x3c3ee0;
    r12 = [v8[0] objectForKeyedSubscript:@"displayName"];
    r13 = [(id)r12 lowercaseString];
    r14 = [v8[0] objectForKeyedSubscript:@"slug"];
    r15 = [NSString class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, @"slug");
    if (!(r16 & 1)) goto label_0x3c3f5c;
    r17 = [v8[0] objectForKeyedSubscript:@"slug"];
    r18 = [(id)r17 lowercaseString];
    r19 = [(id)r13 containsString:r4];
    if ((r19 & 1)) goto label_0x3c3f78;
    r20 = [(id)r18 containsString:r4];
    if (!r20) goto label_0x3c3f80;

label_0x3c3f78: ;
    r21 = [(id)r5 addObject:v8[0]];
    if ((0 + 1) < r7) goto label_0x3c3e80;
    r22 = [(id)r6 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r22) goto label_0x3c3e7c;
    goto label_0x3c3fc0;

label_0x3c3fac: ;
    r23 = [@"displayName" downloadedPets];
    if ((*stack_chk_guard) != v8) goto label_0x3c3fd4;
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
    r1 = [self activeTab];
    if (r1 != 2) goto label_0x3c4008;
    r2 = [self filteredDownloadedPets];
    goto label_0x3c4038;
    r3 = [self activeTab];
    if (r3 != 1) goto label_0x3c4028;
    r4 = [self rankPets];
    goto label_0x3c4038;

label_0x3c4028: ;
    r5 = [self pets];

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
    r1 = [self rankPets];
    goto label_0x3c406c;

label_0x3c4060: ;
    r2 = [(id)v0 pets];

label_0x3c406c: ;
    return v0;
}

// [0x3c4074..0x3c40a8]
- (id)cursorForTab:(NSInteger)cursorForTab {
    DYVal r1, r2;
    DYVal v0;
    if (cursorForTab != 1) goto label_0x3c4094;
    r1 = [self rankNextCursor];
    goto label_0x3c40a0;

label_0x3c4094: ;
    r2 = [(id)v0 nextCursor];

label_0x3c40a0: ;
    return v0;
}

// [0x3c40a8..0x3c40b8]
- (void)setCursor:(id)cursor forTab:(NSInteger)forTab {
    DYVal v0, v2;
    if (forTab != 1) goto label_0x3c40b4;
    [self setRankNextCursor:cursor];
    return;

label_0x3c40b4: ;
    [(id)v0 setNextCursor:v2];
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
    r2 = [self setDownloadedPets:r1];
    r3 = [self tabSegment];
    r4 = [self downloadedPets];
    r5 = [(id)r4 count];
    r6 = [NSString stringWithFormat:@"已下载 (%lu)"];
    r7 = [(id)r3 setTitle:r6 forSegmentAtIndex:2];
    r8 = [self activeTab];
    if (r8 != 2) goto label_0x3c41b8;
    r9 = [self downloadedPets];
    r10 = [(id)r9 count];
    r11 = [self rightActionBtn];
    r12 = [(id)r11 setHidden:(r10 == 0)];
    r13 = [self rightActionBtn];
    r14 = [self multiSelectMode];
    goto label_0x3c4220;
    r15 = [self setMultiSelectMode:0];
    r16 = [self selectedSlugs];
    r17 = [(id)r16 removeAllObjects];
    r18 = hook_or_fn_0x3bcad4(r16, v30, 0, 2);
    r19 = [self rightActionBtn];
    r20 = [(id)r19 setHidden:(r18 == 0)];
    r21 = [self rightActionBtn];
    r22 = [(id)r21 setTitle:@"关闭桌宠" forState:0];
    r23 = [self activeTab];
    if (r23 != 2) goto label_0x3c4240;
    r24 = [self multiSelectMode];
    goto label_0x3c4244;

label_0x3c4240: ;

label_0x3c4244: ;
    r25 = [self editBar];
    r26 = [(id)r25 setHidden:1];
    r27 = [self editBar];
    r28 = [(id)r27 isHidden];
    if ((r28 & 1)) goto label_0x3c4384;
    r29 = [self activeDisplayList];
    r30 = [(id)r29 count];
    r31 = [self selectedSlugs];
    r32 = [(id)r31 count];
    r33 = [self selectAllBtn];
    r34 = [(id)r33 setTitle:(((r30 - 1) < r32) ? @"取消全选" : @"全选") forState:0];
    r35 = [self deleteSelectedBtn];
    if (!r32) goto label_0x3c431c;
    r36 = [NSString stringWithFormat:@"删除已选 (%lu)"];
    goto label_0x3c4324;

label_0x3c431c: ;
    r37 = [(id)r35 setTitle:@"删除已选" forState:0];
    if (!r32) goto label_0x3c433c;
    goto label_0x3c4344;

label_0x3c433c: ;

label_0x3c4344: ;
    r38 = [self deleteSelectedBtn];
    r39 = [(id)r38 setAlpha:d0];
    r40 = [self deleteSelectedBtn];
    r41 = [(id)r40 setEnabled:(r32 != 0)];
    r42 = [self activeTab];
    if (r42 != 2) goto label_0x3c442c;
    r43 = [self loadingIndicator];
    r44 = [(id)r43 stopAnimating];
    r45 = [self activeDisplayList];
    r46 = [(id)r45 count];
    r47 = [self statusLabel];
    r48 = [(id)r47 setHidden:(r46 != 0)];
    r49 = [(id)r45 count];
    if (r49) goto label_0x3c4474;
    r50 = [self downloadedPets];
    r51 = [(id)r50 count];
    r52 = [self statusLabel];
    r53 = [(id)r52 setText:((r51 == 0) ? @"还没有已下载的桌宠" : @"没有匹配的已下载桌宠")];
    goto label_0x3c4470;
    r54 = [(id)r52 activeTab];
    r55 = [(id)r52 onlineListForTab:r54];
    r56 = [(id)r55 count];
    if (r56) goto label_0x3c4454;
    r57 = [(id)r52 isLoading];
    if (!(r57 & 1)) goto label_0x3c4480;

label_0x3c4454: ;

label_0x3c4458: ;
    r58 = [(id)r52 statusLabel];
    r59 = [(id)r58 setHidden:1];

label_0x3c4474: ;
    return;

label_0x3c4480: ;
    r60 = [(id)r52 statusLabel];
    r61 = [(id)r60 setText:@"没有找到匹配的桌宠"];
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
    r1 = [self tabSegment];
    r2 = [(id)r1 selectedSegmentIndex];
    r3 = [self setActiveTab:r2];
    r4 = [self activeTab];
    if (r4 == 2) goto label_0x3c44fc;
    r5 = [self setMultiSelectMode:0];
    r6 = [self selectedSlugs];
    r7 = [(id)r6 removeAllObjects];
    r8 = [self refreshTabAndChrome];
    r9 = [self activeTab];
    if (r9 == 2) goto label_0x3c452c;
    r10 = [self activeTab];
    r11 = [self onlineListForTab:r10];
    r12 = [(id)r11 count];
    if (!r12) goto label_0x3c454c;

label_0x3c452c: ;
    r13 = [self collectionView];
    r14 = [(id)r13 reloadData];
    return;

label_0x3c454c: ;
    r15 = [(id)r13 searchToken];
    r16 = [(id)r13 setSearchToken:(r15 + 1)];
    [(id)r13 fetchPetsReset:1];
    return;

label_0x3c44fc: ;
    return;
}

// [0x3c4570..0x3c46d0] // Keys: DYInsEnhancedMore_PetName, DYInsEnhancedMore_PetSlug
- (void)handleRightTopAction {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v0, v2;
    r1 = [self activeTab];
    if (r1 != 2) goto label_0x3c45e0;
    r2 = [self multiSelectMode];
    r3 = [self setMultiSelectMode:v2];
    r4 = [self multiSelectMode];
    if ((r4 & 1)) goto label_0x3c45bc;
    r5 = [self selectedSlugs];
    r6 = [(id)r5 removeAllObjects];
    r7 = [self refreshTabAndChrome];
    r8 = [self collectionView];
    r9 = [(id)r8 reloadData];
    return;
    r10 = NSUserDefaults.standardUserDefaults;
    r11 = [0 length];
    if (!r11) goto label_0x3c4668;
    r12 = [0 length];
    if (!r12) goto label_0x3c4668;
    r13 = hook_or_fn_0x3c6b10(0, 0, 0);
    r14 = hook_or_fn_0x3bcc10(r13, 0, 0);
    r15 = [0 writeToFile:r14 atomically:1];
    r16 = [(id)r10 setObject:0 forKey:@"DYInsEnhancedMore_PetSlug"];
    r17 = [0 length];
    r18 = [(id)r10 setObject:0 forKey:@"DYInsEnhancedMore_PetName"];
    r19 = hook_or_fn_0x3bcc68(0, 0, 0, @"DYInsEnhancedMore_PetName");
    goto label_0x3c4684;

label_0x3c4668: ;
    r20 = [(id)r10 removeObjectForKey:@"DYInsEnhancedMore_PetSlug"];
    r21 = [(id)r10 removeObjectForKey:@"DYInsEnhancedMore_PetName"];

label_0x3c4684: ;
    g_data_0x88f348 = v0;
    g_data_0x88bec9 = 1;
    r22 = hook_or_fn_0x3c6cd4(g_data_0x88f348);
    r23 = hook_or_fn_0x4b5278(r10);
    r24 = [(id)r8 refreshTabAndChrome];
    r25 = [(id)r8 collectionView];
    r26 = [(id)r25 reloadData];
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
    r1 = [handleCellLongPress state];
    if (r1 != 1) goto label_0x3c4870;
    r2 = [self collectionView];
    r3 = [handleCellLongPress locationInView:r2];
    r4 = [self collectionView];
    r5 = [(id)r4 indexPathForItemAtPoint:r2];
    if (!r5) goto label_0x3c486c;
    r6 = [self activeDisplayList];
    r7 = [(id)r5 item];
    if (((r7 >> 63) & 1)) goto label_0x3c4868;
    r8 = [(id)r5 item];
    r9 = [(id)r6 count];
    if (r8 >= r9) goto label_0x3c4868;
    r10 = [(id)r5 item];
    r11 = [(id)r6 objectAtIndexedSubscript:r10];
    r12 = [(id)r11 objectForKeyedSubscript:@"slug"];
    r13 = [((r12 == 0) ? @"" : r12) length];
    if (!r13) goto label_0x3c4864;
    r14 = [self activeTab];
    if (r14 == 2) goto label_0x3c4810;
    r15 = [NSFileManager defaultManager];
    r16 = hook_or_fn_0x3bcb2c(((r12 == 0) ? @"" : r12), v30, @"slug");
    r17 = [(id)r15 fileExistsAtPath:r16];
    if (!r17) goto label_0x3c4864;
    r18 = [self setActiveTab:2];
    r19 = [self tabSegment];
    r20 = [(id)r19 setSelectedSegmentIndex:2];
    r21 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r22 = [(id)r21 impactOccurred];
    r23 = [self setMultiSelectMode:1];
    r24 = [self selectedSlugs];
    r25 = [(id)r24 addObject:((r12 == 0) ? @"" : r12)];
    r26 = [self refreshTabAndChrome];
    r27 = [self collectionView];
    r28 = [(id)r27 reloadData];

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
    r1 = [self activeDisplayList];
    r2 = [self selectedSlugs];
    r3 = [(id)r2 count];
    r4 = [(id)r1 count];
    if (r3 >= r4) goto label_0x3c48cc;
    goto label_0x3c48f4;
    r5 = [(id)r1 count];
    if (!r5) goto label_0x3c48f4;
    r6 = [self selectedSlugs];
    r7 = [(id)r6 removeAllObjects];
    goto label_0x3c4970;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r8) goto label_0x3c496c;

label_0x3c4910: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3c4920;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r10 = [(*v8)[0] objectForKeyedSubscript:@"slug"];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x3c4954;
    r12 = [self selectedSlugs];
    r13 = [(id)r12 addObject:r10];
    if ((0 + 1) < r8) goto label_0x3c4914;
    r14 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r14) goto label_0x3c4910;

label_0x3c496c: ;

label_0x3c4970: ;
    r15 = [self refreshTabAndChrome];
    r16 = [self collectionView];
    r17 = [(id)r16 reloadData];
    if ((*stack_chk_guard) != v8) goto label_0x3c49a8;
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
    r1 = [self selectedSlugs];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x3c4c6c;
    r3 = [self selectedSlugs];
    r4 = [(id)r3 copy];
    r5 = [(id)r4 count];
    r6 = [(id)r4 count];
    if (!r6) goto label_0x3c4be8;
    r7 = [NSFileManager defaultManager];
    r8 = hook_or_fn_0x3bcad4(r7, v30);
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r9) goto label_0x3c4ab4;

label_0x3c4a50: ;

label_0x3c4a54: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3c4a64;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x3c4a64: ;
    r11 = hook_or_fn_0x3bcb2c(v8[0]);
    r12 = [(id)r7 removeItemAtPath:r11 error:0];
    r13 = [(id)r8 length];
    if (!r13) goto label_0x3c4a98;
    r14 = [(id)r8 isEqualToString:v8[0]];
    if ((0 + 1) < r9) goto label_0x3c4a54;
    r15 = [(id)r4 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r15) goto label_0x3c4a50;
    goto label_0x3c4ab8;

label_0x3c4ab4: ;

label_0x3c4ab8: ;
    r16 = hook_or_fn_0x3c6d6c(r4);
    r17 = [NSMutableArray array];
    r18 = [(id)r16 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r18) goto label_0x3c4b6c;

label_0x3c4b0c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3c4b1c;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x3c4b1c: ;
    r20 = [v8[0] objectForKeyedSubscript:@"slug"];
    r21 = [(id)r20 length];
    if (!r21) goto label_0x3c4b50;
    r22 = [(id)r4 containsObject:r20];
    if ((r22 & 1)) goto label_0x3c4b50;
    r23 = [(id)r17 addObject:v8[0]];
    if ((0 + 1) < r18) goto label_0x3c4b10;
    r24 = [(id)r16 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r24) goto label_0x3c4b0c;
    r25 = hook_or_fn_0x3c762c(r17, &local_0x30, &local_0xb0);
    if (!(0 & 1)) goto label_0x3c4bd0;
    r26 = hook_or_fn_0x3bcc10(r25, &local_0x30, &local_0xb0);
    r27 = [(id)r7 removeItemAtPath:r26 error:0];
    r28 = NSUserDefaults.standardUserDefaults;
    r29 = [(id)r28 removeObjectForKey:@"DYInsEnhancedMore_PetSlug"];
    r30 = NSUserDefaults.standardUserDefaults;
    r31 = [(id)r30 removeObjectForKey:@"DYInsEnhancedMore_PetName"];
    g_data_0x88f348 = 0;
    g_data_0x88bec9 = 1;
    r32 = hook_or_fn_0x3c6cd4(g_data_0x88f348, @"DYInsEnhancedMore_PetName", 0);
    r33 = [(id)r7 selectedSlugs];
    r34 = [(id)r33 removeAllObjects];
    r35 = [(id)r7 setMultiSelectMode:0];
    r36 = hook_or_fn_0x4b5278(r35, 0, 0);
    r37 = [(id)r7 refreshTabAndChrome];
    r38 = [(id)r7 collectionView];
    r39 = [(id)r38 reloadData];
    r40 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r41 = [(id)r40 impactOccurred];
    r42 = [NSString stringWithFormat:@"已删除 %lu 个本地桌宠"];
    r43 = hook_or_fn_0x3ba01c(r42, 0, 2, 0);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3c4c80;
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
    r1 = [self searchToken];
    r2 = [self setSearchToken:(r1 + 1)];
    r3 = [self searchField];
    r4 = [(id)r3 text];
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r4 stringByTrimmingCharactersInSet:r5];
    r7 = [self activeTab];
    if (r7 != 2) goto label_0x3c4d44;
    r8 = [self setCurrentQuery:((r6 == 0) ? @"" : r6)];
    r9 = [self refreshTabAndChrome];
    r10 = [self collectionView];
    r11 = [(id)r10 reloadData];
    goto label_0x3c4d8c;

label_0x3c4d44: ;
    r12 = DY_SDK_CALL(dispatch_time, 0, 0x1312d000);
    r13 = DY_SDK_CALL(dispatch_after, r12, dispatch_main_q, &local_0x8);

label_0x3c4d8c: ;
    return;
}

// [0x3c4d9c..0x3c4e9c]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = [textFieldShouldReturn resignFirstResponder];
    r2 = [self searchToken];
    r3 = [self setSearchToken:(r2 + 1)];
    r4 = [textFieldShouldReturn text];
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r4 stringByTrimmingCharactersInSet:r5];
    r7 = [self setCurrentQuery:((r6 == 0) ? @"" : r6)];
    r8 = [self activeTab];
    if (r8 != 2) goto label_0x3c4e48;
    r9 = [self refreshTabAndChrome];
    r10 = [self collectionView];
    r11 = [(id)r10 reloadData];
    goto label_0x3c4e90;

label_0x3c4e48: ;
    r12 = [(id)r10 pets];
    r13 = [(id)r12 removeAllObjects];
    r14 = [(id)r10 rankPets];
    r15 = [(id)r14 removeAllObjects];
    r16 = [(id)r10 setNextCursor:0];
    r17 = [(id)r10 setRankNextCursor:0];
    r18 = [(id)r10 fetchPetsReset:1];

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
    r1 = [self activeTab];
    r2 = [self isLoading];
    if ((fetchPetsReset & 1)) goto label_0x3c4ed8;
    if (r2) goto label_0x3c51d4;
    r3 = [self setIsLoading:1];
    r4 = [self onlineListForTab:(r1 == 1)];
    if (!fetchPetsReset) goto label_0x3c4f64;
    r5 = [self setCursor:0 forTab:(r1 == 1)];
    r6 = [(id)r4 removeAllObjects];
    r7 = [self activeTab];
    if (r7 != (r1 == 1)) goto label_0x3c4f64;
    r8 = [self collectionView];
    r9 = [(id)r8 reloadData];
    r10 = [self statusLabel];
    r11 = [(id)r10 setHidden:1];
    r12 = [self loadingIndicator];
    r13 = [(id)r12 startAnimating];

label_0x3c4f64: ;
    r14 = [NSURLComponents componentsWithString:@"https://petdex.dev/api/pets/search"];
    r15 = [NSURLQueryItem queryItemWithName:@"sort" value:((r1 == 1) ? @"installed" : @"featured")];
    r16 = [NSURLQueryItem queryItemWithName:@"limit" value:@"100"];
    r17 = [NSURLQueryItem queryItemWithName:@"includeMeta" value:@"0"];
    r18 = [NSMutableArray arrayWithObjects:r15];
    r19 = [self currentQuery];
    r20 = [(id)r19 length];
    if (!r20) goto label_0x3c5098;
    r21 = [self currentQuery];
    r22 = [NSURLQueryItem queryItemWithName:@"q" value:r21];
    r23 = [(id)r18 addObject:r22];
    r24 = [self cursorForTab:(r1 == 1)];
    if ((fetchPetsReset & 1)) goto label_0x3c50dc;
    r25 = [(id)r24 length];
    if (!r25) goto label_0x3c50dc;
    r26 = [NSURLQueryItem queryItemWithName:@"cursor" value:r24];
    r27 = [(id)r18 addObject:r26];
    r28 = [(id)r14 setQueryItems:r18];
    r29 = [(id)r14 URL];
    if (!r29) goto label_0x3c51b0;
    r30 = [self searchToken];
    r31 = [NSMutableURLRequest requestWithURL:r29 cachePolicy:1 timeoutInterval:v4];
    r32 = [(id)r31 setValue:@"Mozilla/5.0" forHTTPHeaderField:@"User-Agent"];
    *&local_0x58 = /* weak */ self;
    r33 = [NSURLSession sharedSession];
    r34 = [(id)r33 dataTaskWithRequest:r31 completionHandler:&local_0x20];
    r35 = [(id)r34 resume];
    goto label_0x3c51b8;
    r36 = [(id)r33 setIsLoading:0];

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
    r1 = [self activeDisplayList];
    r2 = [(id)r1 count];
    return r2;
}

// [0x3c5220..0x3c526c]
- (CGSize)collectionView:(id)collectionView layout:(id)layout sizeForItemAtIndexPath:(id)sizeForItemAtIndexPath {
    DYVal r1, r2;
    r1 = collectionView.bounds;
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, collectionView, layout);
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
    r1 = [collectionView dequeueReusableCellWithReuseIdentifier:@"PetCell" forIndexPath:cellForItemAtIndexPath];
    r2 = [self activeDisplayList];
    r3 = [cellForItemAtIndexPath item];
    r4 = [(id)r2 objectAtIndexedSubscript:r3];
    r5 = [(id)r4 objectForKeyedSubscript:@"slug"];
    r6 = [(id)r4 objectForKeyedSubscript:@"displayName"];
    r7 = [NSString class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7, @"displayName", cellForItemAtIndexPath);
    if (!(r8 & 1)) goto label_0x3c5344;
    r9 = [(id)r4 objectForKeyedSubscript:@"displayName"];
    goto label_0x3c534c;
    r10 = [(id)r1 setBoundSlug:((r5 == 0) ? @"" : r5)];
    r11 = [(id)r1 nameLabel];
    r12 = [(id)r11 setText:((r5 == 0) ? @"" : r5)];
    r13 = [self activeTab];
    if (r13 != 2) goto label_0x3c53bc;
    r14 = [self multiSelectMode];
    r15 = [(id)r1 metaLabel];
    r16 = [(id)r15 setText:((r14 != 0) ? @"点选删除" : @"已下载")];
    goto label_0x3c55b4;

label_0x3c53bc: ;
    r17 = [(id)r4 objectForKeyedSubscript:@"metrics"];
    r18 = [NSDictionary class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r18, @"metrics");
    if (!(r19 & 1)) goto label_0x3c5404;
    r20 = [(id)r4 objectForKeyedSubscript:@"metrics"];
    goto label_0x3c5408;

label_0x3c5404: ;
    r21 = [0 objectForKeyedSubscript:@"installCount"];
    r22 = DY_SDK_CALL(objc_opt_respondsToSelector, r21, @selector(integerValue), @"installCount");
    if (!(r22 & 1)) goto label_0x3c545c;
    r23 = [0 objectForKeyedSubscript:@"installCount"];
    r24 = [(id)r23 integerValue];
    goto label_0x3c5460;

label_0x3c545c: ;
    r25 = [NSFileManager defaultManager];
    r26 = hook_or_fn_0x3bcb2c(((r5 == 0) ? @"" : r5));
    r27 = [(id)r25 fileExistsAtPath:r26];
    r28 = [self activeTab];
    if (r28 != 1) goto label_0x3c5504;
    r29 = [cellForItemAtIndexPath item];
    r30 = [NSString stringWithFormat:@"#%ld"];
    if (!r27) goto label_0x3c5514;
    r31 = [NSString stringWithFormat:@"%@ · 已下载"];
    goto label_0x3c5548;

label_0x3c5504: ;
    if (!(r27 & 1)) goto label_0x3c5578;
    goto label_0x3c558c;

label_0x3c5514: ;
    r32 = hook_or_fn_0x3c7964(r31);
    r33 = [NSString stringWithFormat:@"%@ · %@"];

label_0x3c5548: ;
    r34 = [(id)r1 metaLabel];
    r35 = [(id)r34 setText:r33];
    if ((r27 & 1)) goto label_0x3c5570;
    goto label_0x3c55ac;

label_0x3c5578: ;
    r36 = hook_or_fn_0x3c7964(r32);

label_0x3c558c: ;
    r37 = [(id)r1 metaLabel];
    r38 = [(id)r37 setText:r36];
    if ((r27 & 1)) goto label_0x3c55b0;

label_0x3c55b0: ;
    r39 = hook_or_fn_0x3bcad4(0);
    r40 = [((r5 == 0) ? @"" : r5) isEqualToString:r39];
    r41 = [self activeTab];
    if (r41 != 2) goto label_0x3c5674;
    r42 = [self multiSelectMode];
    if (!r42) goto label_0x3c5674;
    r43 = [self selectedSlugs];
    r44 = [(id)r43 containsObject:((r5 == 0) ? @"" : r5)];
    r45 = [(id)r1 checkBadge];
    r46 = [(id)r45 setHidden:1];
    r47 = [(id)r1 multiSelectIcon];
    r48 = [(id)r47 setHidden:0];
    if (!r44) goto label_0x3c571c;
    r49 = [UIColor systemRedColor];
    goto label_0x3c5730;

label_0x3c5674: ;
    r50 = [(id)r1 multiSelectIcon];
    r51 = [(id)r50 setHidden:1];
    r52 = [(id)r1 checkBadge];
    r53 = [(id)r52 setHidden:r50];
    r54 = [(id)r1 cardBg];
    r55 = [(id)r54 layer];
    r56 = [(id)r55 setBorderWidth:0.7];
    if ((r50 & 1)) goto label_0x3c5708;
    r57 = [DAITheme primaryText];
    goto label_0x3c5714;

label_0x3c5708: ;
    r58 = [(id)v0 cardBorder];

label_0x3c5714: ;
    goto label_0x3c580c;

label_0x3c571c: ;
    r59 = [(id)r50 secondaryText];
    r60 = [(id)r50 amberSymbol:((r44 != 0) ? @"checkmark.circle.fill" : @"circle") tint:r59];
    r61 = [(id)r1 multiSelectIcon];
    r62 = [(id)r61 setImage:r60];
    if (!(v0 & 1)) goto label_0x3c57b8;
    r63 = [(id)r1 cardBg];
    r64 = [(id)r63 layer];
    r65 = [(id)r64 setBorderWidth:1.8];
    r66 = [v8[0xbb0] systemRedColor];
    goto label_0x3c5804;

label_0x3c57b8: ;
    r67 = [(id)r1 cardBg];
    r68 = [(id)r67 layer];
    r69 = [(id)r68 setBorderWidth:0.7];
    r70 = [DAITheme cardBorder];

label_0x3c5804: ;
    r71 = [(id)v0 CGColor];
    r72 = [(id)r1 cardBg];
    r73 = [(id)r72 layer];
    r74 = [(id)r73 setBorderColor:r71];
    r75 = [self downloadingSlug];
    r76 = [((r5 == 0) ? @"" : r5) isEqualToString:r75];
    r77 = [(id)r1 spinner];
    if (!r76) goto label_0x3c5884;
    r78 = [(id)r77 startAnimating];
    goto label_0x3c5888;

label_0x3c5884: ;
    r79 = [(id)v0 stopAnimating];
    r80 = [self previewCache];
    r81 = [(id)r80 objectForKey:((r5 == 0) ? @"" : r5)];
    r82 = [(id)r1 previewIV];
    r83 = [(id)r82 setImage:r81];
    if (r81) goto label_0x3c5a94;
    r84 = [((r5 == 0) ? @"" : r5) length];
    if (!r84) goto label_0x3c5a94;
    r85 = hook_or_fn_0x3bcb2c(((r5 == 0) ? @"" : r5), r81);
    r86 = [self activeTab];
    if (r86 != 2) goto label_0x3c59a8;
    r87 = [NSFileManager defaultManager];
    r88 = [(id)r87 fileExistsAtPath:r85];
    if (!r88) goto label_0x3c59a8;
    *(v29 - 0x70) = /* weak */ self;
    *(v29 - 0x78) = /* weak */ r1;
    r89 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0, r85);
    r90 = DY_SDK_CALL(dispatch_async, r89, &local_0x78, r85);
    goto label_0x3c5a90;
    r91 = [NSString stringWithFormat:@"https://assets.petdex.dev/pets/%@/preview.webp"];
    r92 = [NSURL URLWithString:r91];
    if (!r92) goto label_0x3c5a84;
    *(v29 - 0x70) = /* weak */ self;
    *(v29 - 0x78) = /* weak */ r1;
    r93 = [NSURLSession sharedSession];
    r94 = [(id)r93 dataTaskWithURL:r92 completionHandler:&local_0x40];
    r95 = [(id)r94 resume];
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
    r1 = [self activeTab];
    if (r1 == 2) goto label_0x3c5b64;
    r2 = [self isLoading];
    if ((r2 & 1)) goto label_0x3c5b64;
    r3 = [self activeTab];
    r4 = [self cursorForTab:r3];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x3c5b60;
    r6 = [scrollViewDidScroll contentOffset];
    r7 = [scrollViewDidScroll contentSize];
    r8 = scrollViewDidScroll.bounds;
    r9 = DY_SDK_CALL(CGRectGetHeight, r8, r3);
    if (d9 <= 0.0) goto label_0x3c5b60;
    if ((d8 + scrollViewDidScroll) <= (d9 + -260)) goto label_0x3c5b60;
    r10 = [self fetchPetsReset:0];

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
    r2 = [NSData dataWithContentsOfFile:r1];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x3c5c54;
    r4 = [self setDownloadingSlug:slug];
    r5 = [self collectionView];
    r6 = [(id)r5 reloadData];
    *(v29 - 0x38) = /* weak */ self;
    r7 = DY_SDK_CALL(dispatch_get_global_queue, 25, 0, slug, name);
    r8 = DY_SDK_CALL(dispatch_async, r7, &local_0x8, slug, name);
    return;

label_0x3c5c54: ;
    return;
}

// [0x3c5c68..0x3c5e40]
- (void)downloadAndApplyPet:(id)downloadAndApplyPet spriteURLString:(id)spriteURLString {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x38;
    DYVal v4;
    r1 = [downloadAndApplyPet objectForKeyedSubscript:@"slug"];
    r2 = [downloadAndApplyPet objectForKeyedSubscript:@"displayName"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"displayName", spriteURLString);
    if (!(r4 & 1)) goto label_0x3c5cec;
    r5 = [downloadAndApplyPet objectForKeyedSubscript:@"displayName"];
    goto label_0x3c5cf4;
    r6 = [NSURL URLWithString:spriteURLString];
    if (!r6) goto label_0x3c5dd8;
    r7 = [NSMutableURLRequest requestWithURL:r6 cachePolicy:2 timeoutInterval:v4];
    r8 = [(id)r7 setValue:@"Mozilla/5.0" forHTTPHeaderField:@"User-Agent"];
    *&local_0x38 = /* weak */ self;
    r9 = [NSURLSession sharedSession];
    r10 = [(id)r9 dataTaskWithRequest:r7 completionHandler:&local_0x0];
    r11 = [(id)r10 resume];
    goto label_0x3c5e0c;
    r12 = [(id)r9 setDownloadingSlug:0];
    r13 = [(id)r9 collectionView];
    r14 = [(id)r13 reloadData];
    r15 = hook_or_fn_0x3ba01c(@"桌宠地址无效", ((r1 == 0) ? @"" : r1), 4, &local_0x0);
    return;
    goto label_0x3c5e38;
    r16 = __Unwind_Resume(downloadAndApplyPet, ((r1 == 0) ? @"" : r1), 4, &local_0x0);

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
    r1 = [self downloadingSlug];
    r2 = [(id)r1 length];
    if (r2) goto label_0x3c6198;
    r3 = [self activeDisplayList];
    r4 = [didSelectItemAtIndexPath item];
    if (((r4 >> 63) & 1)) goto label_0x3c6194;
    r5 = [didSelectItemAtIndexPath item];
    r6 = [(id)r3 count];
    if (r5 >= r6) goto label_0x3c6194;
    r7 = [didSelectItemAtIndexPath item];
    r8 = [(id)r3 objectAtIndexedSubscript:r7];
    r9 = [(id)r8 objectForKeyedSubscript:@"slug"];
    r10 = [(id)r8 objectForKeyedSubscript:@"displayName"];
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, @"displayName", didSelectItemAtIndexPath);
    if (!(r12 & 1)) goto label_0x3c5f30;
    r13 = [(id)r8 objectForKeyedSubscript:@"displayName"];
    goto label_0x3c5f38;
    r14 = [((r9 == 0) ? @"" : r9) length];
    if (!r14) goto label_0x3c6188;
    r15 = [self activeTab];
    if (r15 != 2) goto label_0x3c5f9c;
    r16 = [self multiSelectMode];
    if (!r16) goto label_0x3c5f9c;
    r17 = [self selectedSlugs];
    r18 = [(id)r17 containsObject:((r9 == 0) ? @"" : r9)];
    r19 = [self selectedSlugs];
    if (!r18) goto label_0x3c6140;
    r20 = [(id)r19 removeObject:((r9 == 0) ? @"" : r9)];
    goto label_0x3c6144;
    r21 = [NSFileManager defaultManager];
    r22 = hook_or_fn_0x3bcb2c(((r9 == 0) ? @"" : r9), r11, ((r9 == 0) ? @"" : r9), didSelectItemAtIndexPath);
    r23 = [(id)r21 fileExistsAtPath:r22];
    if (!r23) goto label_0x3c5fe0;
    r24 = [self applyLocalPetWithSlug:((r9 == 0) ? @"" : r9) name:((r9 == 0) ? @"" : r9)];
    goto label_0x3c6188;
    r25 = [self setDownloadingSlug:((r9 == 0) ? @"" : r9)];
    r26 = [collectionView reloadData];
    r27 = [(id)r8 objectForKeyedSubscript:@"spritesheetPath"];
    r28 = [NSString class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r27, r28, @"spritesheetPath", ((r9 == 0) ? @"" : r9));
    if (!(r29 & 1)) goto label_0x3c6034;
    r30 = [(id)r8 objectForKeyedSubscript:@"spritesheetPath"];
    goto label_0x3c6038;

label_0x3c6034: ;
    r31 = [0 length];
    if (!r31) goto label_0x3c6084;
    r32 = [0 hasPrefix:@"/"];
    if (!r32) goto label_0x3c6074;
    r33 = [@"https://petdex.dev" stringByAppendingString:0];
    r34 = [self downloadAndApplyPet:r8 spriteURLString:r33];
    goto label_0x3c6138;

label_0x3c6084: ;
    r35 = [NSURL URLWithString:@"https://petdex.dev/api/manifest"];
    *&local_0x48 = /* weak */ self;
    r36 = [NSURLSession sharedSession];
    r37 = [(id)r36 dataTaskWithURL:r35 completionHandler:&local_0x10];
    r38 = [(id)r37 resume];
    goto label_0x3c6188;

label_0x3c6140: ;
    r39 = [(id)v0 addObject:v2];
    r40 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r41 = [(id)r40 impactOccurred];
    r42 = [(id)r36 refreshTabAndChrome];
    r43 = [NSArray arrayWithObjects:&local_0x50 count:1];
    r44 = [collectionView reloadItemsAtIndexPaths:r43];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3c61b4;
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

// [0x3c65e0..0x3c6650]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
