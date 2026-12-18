// ============================================================================
//  DKMediaSaveTask.mm
//  Subsystem : DK / MediaSave
//  Hierarchy : DKMediaSaveTask : NSObject
//  Layout    : Binary Class @ 0x889d00 | Instance Size: 120 bytes
//  Members   : 15 ivars, 15 properties, 43 methods, 64 helper/hook funcs
//  Pref Keys : DYInsPro_ActiveVoicePackRel_v2, DYInsPro_VoicePackEnabled
//  Class Refs: AVAssetExportSession, AVMutableComposition, AVURLAsset, BDImageDecoderHeic, DITopDropCustomizeVC, DKMediaCandidate, DKMediaDownloader, DKMediaSaveHUD (+27 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4e52b0..0x4e533c] // Refs: NSHashTable
DYVal hook_or_fn_0x4e52b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg1) goto label_0x4e5330;
    r1 = hook_or_fn_0x02fa7c(arg1, arg1, arg2, arg3);
    r2 = [(id)r1 rootViewController];
    r3 = [NSHashTable weakObjectsHashTable];
    r4 = hook_or_fn_0x4e533c(r2, arg0, r3, arg3);

label_0x4e5330: ;
    return r4;
}

// [0x4e533c..0x4e5444]
DYVal hook_or_fn_0x4e533c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x4e5378;
    r1 = [(id)arg2 containsObject:arg0];
    if ((r1 & 1)) goto label_0x4e5378;
    r2 = [(id)arg2 count];
    if (r2 ls 0x190) goto label_0x4e539c;

label_0x4e5378: ;
    if ((*stack_chk_guard) != v8) goto label_0x4e5440;
    return 0;
    r3 = [(id)arg2 addObject:arg0];
    r4 = hook_or_fn_0x4e51d4(arg0, arg1, arg0);
    if (!r4) goto label_0x4e53b8;
    goto label_0x4e537c;
    r5 = [(id)arg0 childViewControllers];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x4e5410;

label_0x4e53d4: ;
    if ((*v8) == (*v8)) goto label_0x4e53e4;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x4e533c((*v8)[0], arg1, arg2);
    if (r8) goto label_0x4e5438;
    if ((0 + 1) < r6) goto label_0x4e53d8;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x4e53d4;
    r10 = [(id)arg0 presentedViewController];
    r11 = hook_or_fn_0x4e533c(r10, arg1, arg2, &local_0x48);
    goto label_0x4e537c;

label_0x4e5440: ;

label_0x4e537c: ;
label_0x4e539c: ;
label_0x4e53b8: ;
label_0x4e53d8: ;
label_0x4e53e4: ;
label_0x4e5410: ;
label_0x4e5438: ;
    return (DYVal)DYVal();
}

// [0x4e61b8..0x4e65e8] // Refs: NSCharacterSet, NSFileManager, NSMutableArray
DYVal hook_or_fn_0x4e61b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x28, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v4, v8;
    if (!v4) goto label_0x4e61f8;
    return (arg0[0x30][0x10])(arg0[0x30], v4, 0, arg3);
    goto label_0x4e65c8;

label_0x4e61f8: ;
    r1 = [(id)arg1 pathExtension];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x4e6228;
    r3 = [(id)arg1 pathExtension];
    goto label_0x4e6260;

label_0x4e6228: ;
    r4 = [(id)arg3 containsString:@"audio_mp4"];
    if ((r4 & 1)) goto label_0x4e625c;
    r5 = [(id)arg3 containsString:@".m4a"];
    r6 = [arg0[0x20] suggestedName];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x4e6444;
    r8 = [NSCharacterSet characterSetWithCharactersInString:@"/\\:?%*|\"<>\r\n\t"];
    r9 = [(id)r6 componentsSeparatedByCharactersInSet:r8];
    r10 = [NSMutableArray array];
    r11 = [(id)r9 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r11) goto label_0x4e635c;

label_0x4e62f8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4e6308;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x4e6308: ;
    r13 = [NSCharacterSet whitespaceCharacterSet];
    r14 = [v8[0] stringByTrimmingCharactersInSet:r13];
    r15 = [(id)r14 length];
    if (!r15) goto label_0x4e6340;
    r16 = [(id)r10 addObject:r14];
    if ((0 + 1) < r11) goto label_0x4e62fc;
    r17 = [(id)r9 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (r17) goto label_0x4e62f8;
    r18 = [(id)r10 componentsJoinedByString:@" "];
    r19 = [NSCharacterSet characterSetWithCharactersInString:@". "];
    r20 = [(id)r18 stringByTrimmingCharactersInSet:r19];
    r21 = [(id)r20 length];
    if (r21 < 61) goto label_0x4e640c;
    r22 = [(id)r20 rangeOfComposedCharacterSequencesForRange:0];
    r23 = [(id)r20 substringWithRange:r22];
    r24 = [NSCharacterSet characterSetWithCharactersInString:@". "];
    r25 = [(id)r23 stringByTrimmingCharactersInSet:r24];

label_0x4e640c: ;
    r26 = [(id)r25 length];
    r27 = [arg0[0x28] directory];
    r28 = [((r26 == 0) ? @"music" : r25) stringByAppendingPathExtension:r10];
    r29 = [(id)r27 URLByAppendingPathComponent:r28];
    r30 = [NSFileManager defaultManager];
    r31 = [(id)r30 removeItemAtURL:r29 error:0];
    r32 = [NSFileManager defaultManager];
    r33 = [(id)r32 moveItemAtURL:arg1 toURL:r29 error:0];
    if ((r33 & 1)) goto label_0x4e655c;
    r34 = [arg0[0x28] directory];
    r35 = [@"music" stringByAppendingPathExtension:r10];
    r36 = [(id)r34 URLByAppendingPathComponent:r35];
    r37 = [NSFileManager defaultManager];
    r38 = [(id)r37 removeItemAtURL:r36 error:0];
    r39 = [NSFileManager defaultManager];
    r40 = [(id)r39 moveItemAtURL:arg1 toURL:r36 error:0];
    r41 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x28, arg1, r36);
    if ((*stack_chk_guard) != &hook_or_fn_0x4e65e8) goto label_0x4e65e4;
    return arg1;

label_0x4e65e4: ;

label_0x4e625c: ;
label_0x4e6260: ;
label_0x4e62fc: ;
label_0x4e6340: ;
label_0x4e635c: ;
label_0x4e6444: ;
label_0x4e655c: ;
label_0x4e65c8: ;
    return (DYVal)DYVal();
}

// [0x4e65e8..0x4e6f6c] // Refs: UIAction, UIButton, UIColor, UIFont
DYVal hook_or_fn_0x4e65e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95;
    DYVal local_0x100, local_0x158, local_0x88, local_0xb8;
    DYVal v0, v2, v29, v3, v30, v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [arg0[0x20] timer];
    r2 = [(id)r1 invalidate];
    r3 = [arg0[0x20] setTimer:0];
    r4 = [arg0[0x20] hud];
    r5 = [(id)r4 showResult:1 title:@"音频已下载" subtitle:0];
    r6 = [arg0[0x20] windowScene];
    r7 = hook_or_fn_0x02fa7c(r6, v30, 1, @"音频已下载");
    if (!r7) goto label_0x4e676c;
    *(v29 - 0xa0) = /* weak */ arg0[0x20];
    r8 = [(id)r7 bounds];
    r9 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r10 = [(id)r9 setAutoresizingMask:18];
    r11 = [UIColor clearColor];
    r12 = [(id)r9 setBackgroundColor:r11];
    r13 = [(id)r7 traitCollection];
    r14 = [(id)r13 userInterfaceStyle];
    r15 = [(id)r7 safeAreaInsets];
    r16 = [(id)r7 bounds];
    r17 = [(id)r7 bounds];
    r18 = [(id)r7 bounds];
    r19 = [(id)r7 bounds];
    r20 = [[UIView alloc] initWithFrame:CGRectMake(((d9 - d8) * 0.5), (d3 + 20), d2, 248)];
    if (r14 != 2) goto label_0x4e67d0;
    r21 = [UIColor colorWithWhite:r11 alpha:@"音频已下载"];
    goto label_0x4e67ec;

label_0x4e676c: ;
    r22 = [arg0[0x20] windowScene];
    r23 = hook_or_fn_0x4e2020(arg0[0x30], r22, &local_0x88);
    goto label_0x4e6f08;

label_0x4e67d0: ;
    r24 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x4e67ec: ;
    r25 = [(id)r20 setBackgroundColor:v0];
    r26 = [(id)r20 layer];
    r27 = [(id)r26 setCornerRadius:24];
    r28 = [(id)r20 layer];
    r29 = [(id)r28 setCornerCurve:(*kCACornerCurveContinuous)];
    r30 = [UIColor blackColor];
    r31 = [(id)r30 CGColor];
    r32 = [(id)r20 layer];
    r33 = [(id)r32 setShadowColor:r31];
    r34 = [(id)r20 layer];
    r35 = [(id)r34 setShadowOpacity:r31];
    r36 = [(id)r20 layer];
    r37 = [(id)r36 setShadowRadius:r31];
    r38 = [(id)r20 layer];
    r39 = [(id)r38 setShadowOffset:r31];
    r40 = [(id)r9 addSubview:r20];
    r41 = [[UIView alloc] initWithFrame:CGRectMake(((d8 + -36) * 0.5), 10, 36, 4)];
    r42 = [UIColor colorWithWhite:r20 alpha:v3];
    r43 = [(id)r41 setBackgroundColor:r42];
    r44 = [(id)r41 layer];
    r45 = [(id)r44 setCornerRadius:2];
    r46 = [(id)r20 addSubview:r41];
    r47 = [[UILabel alloc] initWithFrame:CGRectMake(20, 24, (d8 + -40), 26)];
    r48 = [(id)r47 setText:@"音频已下载"];
    r49 = [(id)r47 setTextAlignment:1];
    r50 = [UIFont systemFontOfSize:1 weight:v3];
    r51 = [(id)r47 setFont:r50];
    if (r14 != 2) goto label_0x4e69e8;
    r52 = [UIColor colorWithWhite:r50 alpha:v3];
    goto label_0x4e69fc;

label_0x4e69e8: ;
    r53 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x4e69fc: ;
    r54 = [(id)r47 setTextColor:v0];
    r55 = [(id)r20 addSubview:r47];
    r56 = [UIButton buttonWithType:0];
    r57 = [(id)r9 bounds];
    r58 = [(id)r56 setFrame:CGRectMake(6.81691e-313, d1, d2, d3)];
    r59 = [(id)r56 setAutoresizingMask:18];
    r60 = [UIAction actionWithHandler:&local_0x158];
    r61 = [(id)r56 addAction:r60 forControlEvents:64];
    r62 = [(id)r9 insertSubview:r56 belowSubview:r20];
    r63 = [@[@"保存到语音包列表", @"系统分享", @"取消"] count];
    if (0 >= r63) goto label_0x4e6e44;
    r64 = [UIButton buttonWithType:1];
    r65 = [(id)r64 setFrame:CGRectMake(18, 54, d2, 44)];
    r66 = [(id)r64 layer];
    r67 = [(id)r66 setCornerRadius:13];
    r68 = [(id)r64 layer];
    r69 = [(id)r68 setCornerCurve:(*kCACornerCurveContinuous)];
    r70 = [@[@"保存到语音包列表", @"系统分享", @"取消"] objectAtIndexedSubscript:0];
    r71 = [(id)r64 setTitle:r70 forState:0];
    r72 = [UIFont systemFontOfSize:r70 weight:0];
    r73 = [(id)r64 titleLabel];
    r74 = [(id)r73 setFont:r72];
    if (!0) goto label_0x4e6c84;
    if (r14 != 2) goto label_0x4e6c9c;
    r75 = [UIColor colorWithWhite:r72 alpha:0];
    goto label_0x4e6cb4;

label_0x4e6c84: ;
    if (r14 != 2) goto label_0x4e6d18;
    r76 = [(id)v0 whiteColor];
    goto label_0x4e6d30;

label_0x4e6c9c: ;
    r77 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r78 = [(id)r64 setBackgroundColor:r77];
    if (r14 != 2) goto label_0x4e6ce4;
    r79 = [UIColor colorWithWhite:r77 alpha:v3];
    goto label_0x4e6d04;
    r80 = [UIColor colorWithWhite:r79 alpha:v3];

label_0x4e6d04: ;
    r81 = [(id)r64 setTitleColor:v2 forState:0];
    goto label_0x4e6d84;

label_0x4e6d18: ;
    r82 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r83 = [(id)r64 setBackgroundColor:r82];
    if (r14 != 2) goto label_0x4e6d58;
    r84 = [UIColor blackColor];
    goto label_0x4e6d70;
    r85 = [UIColor whiteColor];

label_0x4e6d70: ;
    r86 = [(id)r64 setTitleColor:v2 forState:0];

label_0x4e6d84: ;
    r87 = [UIAction actionWithHandler:&local_0x100];
    r88 = [(id)r64 addAction:r87 forControlEvents:64];
    r89 = [(id)r20 addSubview:r64];
    goto label_0x4e6b88;

label_0x4e6e44: ;
    r90 = [(id)r7 addSubview:r9];
    r91 = [(id)r7 bringSubviewToFront:r9];
    r92 = [UIView animateWithDuration:0x20000 delay:&local_0xb8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    r93 = __Block_object_dispose((v29 - 0xc0), 8, 0x20000, &local_0xb8);
    return r7;
    goto label_0x4e6f44;
    goto label_0x4e6f44;
    goto label_0x4e6f44;
    goto label_0x4e6f44;
    goto label_0x4e6f44;
    goto label_0x4e6f44;
    goto label_0x4e6f5c;
    goto label_0x4e6f44;
    goto label_0x4e6f5c;
    goto label_0x4e6f44;
    goto label_0x4e6f44;

label_0x4e6f44: ;
    goto label_0x4e6f64;
    goto label_0x4e6f5c;
    goto label_0x4e6f60;

label_0x4e6f5c: ;
    r94 = __Block_object_dispose((v29 - 0xc0), 8);
    r95 = __Unwind_Resume(v0, 8);

label_0x4e6b88: ;
label_0x4e6cb4: ;
label_0x4e6ce4: ;
label_0x4e6d30: ;
label_0x4e6d58: ;
label_0x4e6f08: ;
label_0x4e6f60: ;
label_0x4e6f64: ;
    return (DYVal)DYVal();
}

// [0x4e6f6c..0x4e7038] // Refs: UIView
DYVal hook_or_fn_0x4e6f6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0, local_0x30;
    DYVal v5, v6;
    if ((arg0[0x38][0x8][0x18] & 1)) goto label_0x4e702c;
    *(arg0[0x38][0x8] + 0x18) = 1;
    r1 = [UIView animateWithDuration:0x10000 delay:&local_0x30 options:&local_0x0 animations:v5 completion:v6];
    return arg1;

label_0x4e702c: ;
    return (DYVal)DYVal();
}

// [0x4e7038..0x4e7098]
DYVal hook_or_fn_0x4e7038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v20, v21;
    r1 = (v20[0x10])(v20, &local_0x0, arg2, arg3);
    return v21;
}

// [0x4e7098..0x4e722c]
DYVal hook_or_fn_0x4e7098(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x38, local_0x78, local_0x8;
    if (arg0[0x50] == 1) goto label_0x4e7148;
    if (arg0[0x50]) goto label_0x4e71b8;
    r1 = (arg0[0x38][0x10])(arg0[0x38], &local_0x78, arg2, arg3);
    goto label_0x4e7200;
    r2 = (arg0[0x38][0x10])(arg0[0x38], &local_0x38, arg2, arg3);
    goto label_0x4e7200;
    r3 = (arg0[0x38][0x10])(arg0[0x38], &local_0x8, arg2, arg3);

label_0x4e7200: ;
    return arg1;
    goto label_0x4e7220;
    r4 = __Unwind_Resume(arg1);

label_0x4e7148: ;
label_0x4e71b8: ;
label_0x4e7220: ;
    return (DYVal)DYVal();
}

// [0x4e722c..0x4e7260]
DYVal hook_or_fn_0x4e722c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    double d1 = 0.0, d2 = 0.0, d4 = 0.0;
    r1 = [arg0[0x28] bounds];
    return [arg0[0x20] setFrame:CGRectMake(((d2 - d4) * 0.5), d1, 0.5, arg0[0x40])];
}

// [0x4e7260..0x4e728c]
DYVal hook_or_fn_0x4e7260(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = [(id)arg0 tag];
    return (v19[0x10])(v19, 0, r1, arg3);
    return r1;
}

// [0x4e728c..0x4e751c] // Keys: DYInsPro_ActiveVoicePackRel_v2, DYInsPro_VoicePackEnabled | Refs: NSFileManager, NSString, NSURL, NSUserDefaults
DYVal hook_or_fn_0x4e728c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v21;
    r1 = [(id)arg0 suggestedName];
    r2 = [NSURL class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, v21, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4e74bc;
    r4 = [(id)v21 path];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x4e74bc;
    r6 = [NSFileManager defaultManager];
    r7 = [(id)v21 path];
    r8 = [(id)r6 fileExistsAtPath:r7];
    if (!r8) goto label_0x4e74bc;
    r9 = hook_or_fn_0x1e2e48(r6, r2, r7, arg3);
    r10 = [(id)r9 stringByAppendingPathComponent:@"提取音频"];
    r11 = [NSFileManager defaultManager];
    r12 = [(id)r11 createDirectoryAtPath:r10 withIntermediateDirectories:1 attributes:0 error:0];
    r13 = [(id)r1 length];
    if (!r13) goto label_0x4e737c;
    goto label_0x4e73a0;

label_0x4e737c: ;
    r14 = [(id)v21 lastPathComponent];
    r15 = [(id)r14 stringByDeletingPathExtension];
    r16 = hook_or_fn_0x1e2ec4(r10, r15);
    r17 = [(id)v21 path];
    r18 = hook_or_fn_0x1e301c(r17, r16);
    if (!r18) goto label_0x4e74b0;
    r19 = [(id)r16 lastPathComponent];
    r20 = [@"提取音频" stringByAppendingPathComponent:r19];
    r21 = NSUserDefaults.standardUserDefaults;
    r22 = [(id)r21 setObject:r20 forKey:@"DYInsPro_ActiveVoicePackRel_v2"];
    r23 = NSUserDefaults.standardUserDefaults;
    r24 = [(id)r23 setBool:1 forKey:@"DYInsPro_VoicePackEnabled"];
    r25 = [(id)r16 lastPathComponent];
    r26 = [(id)r25 stringByDeletingPathExtension];
    r27 = [NSString stringWithFormat:@"已保存到语音包「%@」"];
    r28 = hook_or_fn_0x1f7510(r27, r16, @"已保存到语音包「%@」", @"DYInsPro_VoicePackEnabled");
    goto label_0x4e74f4;
    r29 = [(id)*(arg0 + 0x40) hud];
    r30 = [(id)r29 showResult:3 title:@"保存语音包失败" subtitle:0];
    r31 = [(id)*(arg0 + 0x40) tag];
    return (*(arg0 + 0x40)[0x10])(*(arg0 + 0x40), 0, r31, @"保存语音包失败");
    return r31;

label_0x4e73a0: ;
label_0x4e74b0: ;
label_0x4e74bc: ;
label_0x4e74f4: ;
    return (DYVal)DYVal();
}

// [0x4e751c..0x4e7594]
DYVal hook_or_fn_0x4e751c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [(id)*(arg0 + 0x38) windowScene];
    r2 = hook_or_fn_0x4e2020(arg0[0x20], r1, &local_0x0, arg3);
    return arg0[0x30];
}

// [0x4e7594..0x4e75c0]
DYVal hook_or_fn_0x4e7594(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = [(id)arg0 tag];
    return (v19[0x10])(v19, 0, r1, arg3);
    return r1;
}

// [0x4e75c0..0x4e75ec]
DYVal hook_or_fn_0x4e75c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = [(id)arg0 tag];
    return (v19[0x10])(v19, 0, r1, arg3);
    return r1;
}

// [0x4e75ec..0x4e7618]
DYVal hook_or_fn_0x4e75ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = [(id)arg0 tag];
    return (v19[0x10])(v19, 0, r1, arg3);
    return r1;
}

// [0x4e7618..0x4e7654]
DYVal hook_or_fn_0x4e7618(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    double d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] frame];
    r2 = [arg0[0x28] bounds];
    return [arg0[0x20] setFrame:CGRectMake(20, (d3 + 20), d2, d3)];
}

// [0x4e7654..0x4e7680]
DYVal hook_or_fn_0x4e7654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] removeFromSuperview];
    if (!arg0[0x28]) goto label_0x4e7678;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg2, arg3);

label_0x4e7678: ;
    return v0;
}

// [0x4e7680..0x4e7750]
DYVal hook_or_fn_0x4e7680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v30, v4;
    if (!v4) goto label_0x4e76b4;
    return (arg0[0x30][0x10])(arg0[0x30], v4, 0, v30);
    goto label_0x4e7740;

label_0x4e76b4: ;
    r1 = [arg0[0x20] downloader];
    r2 = [arg0[0x28] paired];
    r3 = [(id)r1 fetch:r2 accept:0 validate:__global_block_0x4e794c completion:&local_0x0];
    return arg1;

label_0x4e7740: ;
    return (DYVal)DYVal();
}

// [0x4e7750..0x4e7758] // GlobalBlock struct @ 0x751118
DYVal __global_block_invoke_0x4e7750(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4e7758(arg1, arg1, arg2, arg3);
}

// [0x4e7758..0x4e77d4] // Refs: NSString
DYVal hook_or_fn_0x4e7758(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v8;
    r1 = hook_or_fn_0x4e1714(arg0, arg1, arg2, arg3);
    if ((r1 - 1) >= 5) goto label_0x4e7780;
    goto label_0x4e77c8;

label_0x4e7780: ;
    if (v8 hi 6) goto label_0x4e779c;
    goto label_0x4e77a4;

label_0x4e779c: ;
    r2 = [NSString stringWithFormat:@"格式 %@ 无法存入相册"];

label_0x4e77c8: ;
    return r2;

label_0x4e77a4: ;
    return (DYVal)DYVal();
}

// [0x4e77d4..0x4e794c] // Refs: NSString
DYVal hook_or_fn_0x4e77d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x40;
    DYVal v30, v4;
    if (!v4) goto label_0x4e7808;
    return (arg0[0x38][0x10])(arg0[0x38], v4, 0, v30);
    goto label_0x4e793c;

label_0x4e7808: ;
    r1 = [arg0[0x20] tag];
    r2 = [(id)arg2 tag];
    r3 = [NSString stringWithFormat:@"%@ + %@"];
    r4 = [(id)r1 directory];
    r5 = DY_SDK_CALL(dispatch_get_global_queue, 17, 0, @"%@ + %@");
    r6 = DY_SDK_CALL(dispatch_async, r5, &local_0x40, @"%@ + %@");
    return arg1;

label_0x4e793c: ;
    return (DYVal)DYVal();
}

// [0x4e794c..0x4e7954] // GlobalBlock struct @ 0x751138
DYVal __global_block_invoke_0x4e794c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4e7954(arg1, arg1, arg2, arg3);
}

// [0x4e7954..0x4e7b08] // Refs: AVURLAsset, NSString
DYVal hook_or_fn_0x4e7954(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0xb;
    DYVal v0, v30;
    r1 = hook_or_fn_0x4e1714(arg0, v30, arg2, arg3);
    if (r1 != 7) goto label_0x4e7a54;
    r2 = [AVURLAsset URLAssetWithURL:arg0 options:0];
    r3 = [(id)r2 tracksWithMediaType:(*AVMediaTypeVideo)];
    r4 = [(id)r3 firstObject];
    r5 = [(id)r4 formatDescriptions];
    r6 = [(id)r5 firstObject];
    if (!r6) goto label_0x4e7aa4;
    r7 = DY_SDK_CALL(CMFormatDescriptionGetMediaSubType, r6, v30, (*AVMediaTypeVideo), 0);
    r8 = [NSString stringWithUTF8String:&local_0xb];
    r9 = [@[@"avc1", @"hvc1", @"hev1"] containsObject:((r8 == 0) ? @"" : r8)];
    goto label_0x4e7ab0;

label_0x4e7a54: ;
    if ((v0 - 1) hi 6) goto label_0x4e7a74;
    goto label_0x4e7a7c;

label_0x4e7a74: ;
    r10 = [NSString stringWithFormat:@"不是视频（%@）"];
    goto label_0x4e7af4;

label_0x4e7aa4: ;
    if (!(0 & 1)) goto label_0x4e7acc;
    goto label_0x4e7af0;

label_0x4e7acc: ;
    r11 = [NSString stringWithFormat:@"编码 %@ 无法存入相册"];

label_0x4e7af0: ;

label_0x4e7af4: ;
    return r11;

label_0x4e7a7c: ;
label_0x4e7ab0: ;
    return (DYVal)DYVal();
}

// [0x4e7b08..0x4e7c14] // Refs: PHAssetCreationRequest
DYVal hook_or_fn_0x4e7b08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x30;
    DYVal v30, v8;
    if (!arg3) goto label_0x4e7b48;
    return (arg0[0x10])(arg0, arg3, arg2, v30);
    r1 = [PHAssetCreationRequest supportsAssetResourceTypes:@[@(9007199261271543), 0x802680]];
    if (!(r1 & 1)) goto label_0x4e7be0;
    r2 = hook_or_fn_0x4e1df4(&local_0x30, &local_0x0, @[@(9007199261271543), 0x802680], v30);
    goto label_0x4e7bf8;

label_0x4e7be0: ;
    r3 = (v8)(&local_0x0, @"系统不支持写入实况");
    return arg0[0x28];

label_0x4e7b48: ;
label_0x4e7bf8: ;
    return (DYVal)DYVal();
}

// [0x4e7c14..0x4e7c1c]
DYVal hook_or_fn_0x4e7c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, arg2, v8[0x10]);
}

// [0x4e7c1c..0x4e7de0] // Refs: AVURLAsset, NSString
DYVal hook_or_fn_0x4e7c1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal v30, v4;
    if (!v4) goto label_0x4e7c54;
    r1 = (arg0[0x30][0x10])(arg0[0x30], v4, 0, v30);
    goto label_0x4e7dd4;

label_0x4e7c54: ;
    r2 = [(id)arg2 tag];
    r3 = hook_or_fn_0x4e7de8(arg1);
    r4 = [NSString stringWithFormat:@"%@ %@"];
    r5 = [arg0[0x20] music];
    r6 = [(id)r5 count];
    if (!r6) goto label_0x4e7d88;
    r7 = [AVURLAsset URLAssetWithURL:arg1 options:0];
    r8 = [(id)r7 tracksWithMediaType:(*AVMediaTypeAudio)];
    r9 = [(id)r8 count];
    if (r9) goto label_0x4e7d8c;
    r10 = [arg0[0x28] downloader];
    r11 = [arg0[0x20] music];
    r12 = [(id)r10 fetch:r11 accept:0 validate:0 completion:&local_0x10];
    goto label_0x4e7dcc;
    r13 = hook_or_fn_0x4e1d70(arg1, &local_0x50, r11, 0);

label_0x4e7dcc: ;
    return arg1;

label_0x4e7d88: ;
label_0x4e7d8c: ;
label_0x4e7dd4: ;
    return (DYVal)DYVal();
}

// [0x4e7de0..0x4e7de8] // GlobalBlock struct @ 0x751038
DYVal __global_block_invoke_0x4e7de0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4e7954(arg1, arg1, arg2, arg3);
}

// [0x4e7de8..0x4e7e34] // Refs: NSByteCountFormatter
DYVal hook_or_fn_0x4e7de8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [(id)arg0 getResourceValue:&local_0x8 forKey:(*NSURLFileSizeKey) error:0];
    r2 = [0 longLongValue];
    r3 = [NSByteCountFormatter stringFromByteCount:r2 countStyle:0];
    return r3;
}

// [0x4e7e34..0x4e7e3c]
DYVal hook_or_fn_0x4e7e34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg1, arg2, v8[0x10]);
}

// [0x4e7e3c..0x4e82a4] // Refs: AVAssetExportSession, AVMutableComposition, AVURLAsset, NSUUID
DYVal hook_or_fn_0x4e7e3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x18, local_0x50, local_0x80, local_0xc0;
    DYVal v29, v30, v4, v8;
    if (!v4) goto label_0x4e7eb0;
    r1 = hook_or_fn_0x4e1d70(arg0[0x20], &local_0x50, v30, arg3);
    goto label_0x4e81d4;

label_0x4e7eb0: ;
    r2 = [arg0[0x28][0x30] directory];
    r3 = [NSUUID UUID];
    r4 = [(id)r3 UUIDString];
    r5 = [(id)r4 stringByAppendingPathExtension:@"mov"];
    r6 = [(id)r2 URLByAppendingPathComponent:r5];
    r7 = [AVURLAsset URLAssetWithURL:arg0[0x28][0x20] options:0];
    r8 = [AVURLAsset URLAssetWithURL:arg1 options:0];
    r9 = [(id)r7 tracksWithMediaType:(*AVMediaTypeVideo)];
    r10 = [(id)r9 firstObject];
    r11 = [(id)r8 tracksWithMediaType:(*AVMediaTypeAudio)];
    r12 = [(id)r11 firstObject];
    if (!r10) goto label_0x4e8030;
    if (!r12) goto label_0x4e8030;
    r13 = [AVMutableComposition composition];
    if (!r7) goto label_0x4e804c;
    r14 = [(id)r7 duration];
    goto label_0x4e8054;

label_0x4e8030: ;
    r15 = (v8)(&local_0x18, 0, @"缺少可合成的轨道");
    goto label_0x4e81ac;

label_0x4e804c: ;

label_0x4e8054: ;
    r16 = DY_SDK_CALL(CMTimeRangeMake, &local_0xc0, &local_0x80);
    r17 = [(id)r13 addMutableTrackWithMediaType:(*AVMediaTypeVideo) preferredTrackID:0];
    r18 = [(id)r13 addMutableTrackWithMediaType:(*AVMediaTypeAudio) preferredTrackID:0];
    r19 = [(id)r17 insertTimeRange:&local_0x80 ofTrack:r10 atTime:&local_0xc0 error:(v29 - 0xa8)];
    if (!r7) goto label_0x4e80f8;
    r20 = [(id)r7 duration];
    if (!r8) goto label_0x4e8104;

label_0x4e80e8: ;
    r21 = [(id)r8 duration];
    goto label_0x4e810c;

label_0x4e80f8: ;
    if (r8) goto label_0x4e80e8;

label_0x4e8104: ;

label_0x4e810c: ;
    r22 = DY_SDK_CALL(CMTimeMinimum, &local_0x80, &local_0xc0);
    if (r13) goto label_0x4e8170;
    r23 = DY_SDK_CALL(CMTimeRangeMake, &local_0xc0, (v29 - 0xe0));
    r24 = [(id)r18 insertTimeRange:&local_0x80 ofTrack:r12 atTime:&local_0xc0 error:(v29 - 0xe0)];
    if (!r13) goto label_0x4e81e4;

label_0x4e8170: ;
    r25 = [(id)r13 localizedDescription];
    return (v8)(&local_0x18, 0, r25);
    return arg1;

label_0x4e81e4: ;
    r26 = [(id)r10 preferredTransform];
    r27 = [(id)r17 setPreferredTransform:&local_0x80];
    r28 = [AVAssetExportSession exportSessionWithAsset:r13 presetName:(*AVAssetExportPresetPassthrough)];
    r29 = [(id)r28 setOutputURL:r6];
    r30 = [(id)r28 setOutputFileType:(*AVFileTypeQuickTimeMovie)];
    r31 = [(id)r28 exportAsynchronouslyWithCompletionHandler:&local_0x80];
    goto label_0x4e8194;

label_0x4e8194: ;
label_0x4e81ac: ;
label_0x4e81d4: ;
    return (DYVal)DYVal();
}

// [0x4e82a4..0x4e82ec]
DYVal hook_or_fn_0x4e82a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v20, v21;
    r1 = [(id)v21 stringByAppendingString:@" 无音轨"];
    return (v20[0x10])(v20, arg1, r1, arg3);
    return r1;
}

// [0x4e82ec..0x4e8368]
DYVal hook_or_fn_0x4e82ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    if (arg1) goto label_0x4e8310;
    r1 = hook_or_fn_0x4e1d70(arg0[0x20], &local_0x8, arg2, arg3);
    return arg1;

label_0x4e8310: ;
    return (DYVal)DYVal();
}

// [0x4e8368..0x4e83cc]
DYVal hook_or_fn_0x4e8368(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v20, v8;
    r1 = [arg0[0x20] stringByAppendingString:((v8 == 0) ? @" 补音轨失败" : @" 已补音轨")];
    return (v20[0x10])(v20, arg1, r1, arg3);
    return r1;
}

// [0x4e83cc..0x4e8420]
DYVal hook_or_fn_0x4e83cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (arg0[0x20] != 1) goto label_0x4e8404;
    r1 = hook_or_fn_0x4e1a6c(arg1, arg1, arg2, arg3);
    goto label_0x4e8414;

label_0x4e8404: ;
    r2 = hook_or_fn_0x4e7758();

label_0x4e8414: ;
    return r2;
}

// [0x4e8420..0x4e9234] // Refs: BDImageDecoderHeic, NSArray, NSByteCountFormatter, NSDictionary
DYVal hook_or_fn_0x4e8420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r74, r75, r76, r77, r78, r79, r80, r81, r82;
    DYVal r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98;
    DYVal r99, r100, r101, r102, r103, r104, r105, r106, tmp33, tmp73;
    DYVal local_0x108, local_0x140, local_0x180, local_0x188, local_0x190, local_0x198, local_0x1a0, local_0x1a8, local_0x1b0, local_0x1b8, local_0x1c0;
    DYVal stack_chk_guard, v0, v29, v4, v8, v9, w8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [arg0[0x20] cancelled];
    if (!r1) goto label_0x4e8468;
    goto label_0x4e8518;

label_0x4e8468: ;
    if (!v4) goto label_0x4e84d4;
    if (arg0[0x38] != 1) goto label_0x4e8510;
    r2 = [arg0[0x20] source];
    r3 = [NSString stringWithFormat:@"[%@] 网络 GIF 未取得，进入本地转换：%@"];
    r4 = hook_or_fn_0x4e439c(r3, @"[%@] 网络 GIF 未取得，进入本地转换：%@");
    r5 = [(id)r2 downloadPhoto:@"[%@] 网络 GIF 未取得，进入本地转换：%@" preferGIF:0 done:arg0[0x30]];
    goto label_0x4e91ac;

label_0x4e84d4: ;
    r6 = hook_or_fn_0x4e1714(arg1);
    r7 = DY_SDK_CALL(CGImageSourceCreateWithURL, arg1, 0);
    if (!r7) goto label_0x4e8520;
    r8 = DY_SDK_CALL(CGImageSourceGetCount, r7, 0);
    r9 = DY_SDK_CALL(CFRelease, r7, 0);
    goto label_0x4e8524;

label_0x4e8510: ;
    return (arg0[0x30][0x10])(arg0[0x30], v4, 0);
    goto label_0x4e91ac;

label_0x4e8520: ;

label_0x4e8524: ;
    if (r6 == 3) goto label_0x4e85e8;
    if (w8) goto label_0x4e85e8;
    if (r6 != 4) goto label_0x4e877c;
    r10 = [(*UTTypePNG) identifier];
    r11 = DY_SDK_CALL(CGImageSourceCreateWithURL, arg1, 0);
    if (!r11) goto label_0x4e8870;
    r12 = DY_SDK_CALL(CGImageSourceCreateImageAtIndex, r11, 0, 0);
    r13 = [NSMutableData data];
    if (!r12) goto label_0x4e8878;
    r14 = [(*UTTypePNG) identifier];
    r15 = DY_SDK_CALL(CGImageDestinationCreateWithData, r13, r14, 1, 0);
    if (!r15) goto label_0x4e88c8;
    r16 = DY_SDK_CALL(CGImageDestinationAddImage, r15, r12, 0, 0);
    r17 = DY_SDK_CALL(CGImageDestinationFinalize, r15, r12, 0, 0);
    r18 = DY_SDK_CALL(CFRelease, r15, r12, 0, 0);
    goto label_0x4e88cc;

label_0x4e85e8: ;
    r19 = [(*UTTypeGIF) identifier];
    if (r13 != 3) goto label_0x4e863c;
    r20 = hook_or_fn_0x4e1a6c(arg1);
    if (!(r20 & 1)) goto label_0x4e87d4;
    r21 = [((r17 != 0) ? r13 : 0)[0xda0] dataWithContentsOfURL:arg1];
    goto label_0x4e87d8;

label_0x4e863c: ;
    r22 = DY_SDK_CALL(CGImageSourceCreateWithURL, arg1, 0);
    if (!r22) goto label_0x4e8864;
    r23 = DY_SDK_CALL(CGImageSourceGetCount, r22, 0);
    if (r23 < 2) goto label_0x4e87e0;
    r24 = hook_or_fn_0x4e1714(arg1, 0);
    if (r24 != 5) goto label_0x4e87e0;

label_0x4e86d0: ;
    if (0 == 5) goto label_0x4e8e90;
    if (!DY_SDK_CALL(NSClassFromString, @"BDImageDecoderHeic")) goto label_0x4e8e6c;
    r25 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"BDImageDecoderHeic"), &local_0x1c0[0]);
    if (!r25) goto label_0x4e8e6c;
    r26 = DY_SDK_CALL(method_getTypeEncoding, r25, &local_0x1c0[0]);
    r27 = [NSMethodSignature signatureWithObjCTypes:r26];
    r28 = [(id)r27 numberOfArguments];
    if (r28 != (((0 - 3) >= -2) ? 2 : (2 + 1))) goto label_0x4e8e60;
    r29 = [(id)r27 methodReturnType];
    r30 = DY_SDK_CALL(strcmp, r29, 0x750cc8[0], r26);
    if (r30) goto label_0x4e8e60;
    if ((0 - 3) hi -3) goto label_0x4e8770;
    r31 = [(id)r27 getArgumentTypeAtIndex:2];
    r32 = DY_SDK_CALL(strcmp, r31, ((0 == 0) ? "@" : "Q"), 2);
    if (r32) goto label_0x4e8e60;
    goto label_0x4e86d0;

label_0x4e877c: ;
    tmp33 = ((DY_SDK_CALL(NSClassFromString, @"BDImageDecoderHeic") == 1) ? UTTypeJPEG : ((DY_SDK_CALL(NSClassFromString, @"BDImageDecoderHeic") == 2) ? UTTypePNG : UTTypeHEIC));
    r34 = [(*tmp33) identifier];
    r35 = [r21[0xda0] dataWithContentsOfURL:&local_0x1c0];
    goto label_0x4e8ef8;

label_0x4e87d4: ;

label_0x4e87d8: ;
    goto label_0x4e8ef8;

label_0x4e87e0: ;
    r36 = DY_SDK_CALL(CGImageSourceCopyProperties, r22, 0);
    r37 = [(id)r36 objectForKeyedSubscript:(*kCGImagePropertyWebPDictionary)];
    r38 = [(id)r37 objectForKeyedSubscript:(*kCGImagePropertyWebPLoopCount)];
    if (!r38) goto label_0x4e8880;
    goto label_0x4e8930;

label_0x4e8864: ;
    goto label_0x4e8ef4;

label_0x4e8870: ;
    goto label_0x4e8ef8;

label_0x4e8878: ;
    goto label_0x4e88d0;

label_0x4e8880: ;
    r39 = [(id)r36 objectForKeyedSubscript:(*kCGImagePropertyPNGDictionary)];
    r40 = [(id)r39 objectForKeyedSubscript:(*kCGImagePropertyAPNGLoopCount)];
    if (!r40) goto label_0x4e88e8;
    goto label_0x4e8918;

label_0x4e88c8: ;
    r41 = DY_SDK_CALL(CGImageRelease, r36);

label_0x4e88d0: ;
    r42 = DY_SDK_CALL(CFRelease, r37);
    goto label_0x4e8ef8;

label_0x4e88e8: ;
    r43 = [(id)r36 objectForKeyedSubscript:(*kCGImagePropertyGIFDictionary)];
    r44 = [(id)r43 objectForKeyedSubscript:(*kCGImagePropertyGIFLoopCount)];
    r45 = [r17[0xf08] data];
    if (!r17) goto label_0x4e89c8;
    r46 = [(id)arg0 identifier];
    r47 = DY_SDK_CALL(CGImageDestinationCreateWithData, r45, r46, r17, 0);
    if (!r47) goto label_0x4e89c8;
    if (!(1 & 1)) goto label_0x4e89e4;
    goto label_0x4e8a00;
    r48 = DY_SDK_CALL(CFRelease, r22, r46, r17, 0);
    goto label_0x4e8ee4;

label_0x4e89e4: ;
    r49 = [(id)v0 loopCount];
    r50 = [v9[0xba0] numberWithUnsignedInteger:r49];

label_0x4e8a00: ;
    r51 = [NSDictionary dictionaryWithObjects:&local_0x1a8 forKeys:&local_0x1a0 count:1];
    r52 = [NSDictionary dictionaryWithObjects:&local_0x1b8 forKeys:&local_0x1b0 count:1];
    if ((1 & 1)) goto label_0x4e8a60;

label_0x4e8a60: ;
    r53 = DY_SDK_CALL(CGImageDestinationSetProperties, r47, r52);

label_0x4e8ae4: ;
    if (0 == r52) goto label_0x4e8de4;
    if (!1) goto label_0x4e8ce8;
    r54 = DY_SDK_CALL(CGImageSourceCreateImageAtIndex, 0, 0, 0);
    if (!r54) goto label_0x4e8e40;
    r55 = DY_SDK_CALL(CGImageSourceCopyPropertiesAtIndex, 0, 0, 0);
    r56 = [NSArray arrayWithObjects:(v29 - 0xa0) count:3];
    r57 = [NSArray arrayWithObjects:(v29 - 0xb8) count:3];
    r58 = [NSArray arrayWithObjects:(v29 - 0xd0) count:3];
    r59 = [NSArray arrayWithObjects:(v29 - 0x88) count:3];
    r60 = [(id)r59 countByEnumeratingWithState:&local_0x140 objects:&local_0x1c0 count:16];
    if (!r60) goto label_0x4e8cc4;

label_0x4e8bf8: ;

label_0x4e8bfc: ;
    if ((*v8) == (*(*kCGImagePropertyAPNGDelayTime))) goto label_0x4e8c0c;
    r61 = DY_SDK_CALL(objc_enumerationMutation, r59);

label_0x4e8c0c: ;
    r62 = [v8[0] objectAtIndexedSubscript:0];
    r63 = [(id)r55 objectForKeyedSubscript:r62];
    r64 = [v8[0] objectAtIndexedSubscript:1];
    r65 = [(id)r63 objectForKeyedSubscript:r64];
    r66 = [(id)r65 doubleValue];
    if (d8 hi 0.0) goto label_0x4e8c98;
    r67 = [v8[0] objectAtIndexedSubscript:2];
    r68 = [(id)r63 objectForKeyedSubscript:r67];
    r69 = [(id)r68 doubleValue];
    if (d8 > 0.0) goto label_0x4e8cc4;
    if ((0 + 1) < r60) goto label_0x4e8bfc;
    r70 = [(id)r59 countByEnumeratingWithState:&local_0x140 objects:&local_0x1c0 count:16];
    if (r70) goto label_0x4e8bf8;
    goto label_0x4e8d0c;

label_0x4e8ce8: ;
    r71 = [(id)r70 copyImageAtIndex:r67];
    if (!r71) goto label_0x4e8e40;
    r72 = [(id)r70 frameDelayAtIndex:r67];

label_0x4e8d0c: ;
    tmp73 = ((v8 != 0x7ff0000000000000) ? ((v8 != 0) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1)) : (0 + 1));
    r74 = [NSNumber numberWithDouble:d0];
    r75 = [NSDictionary dictionaryWithObjects:&local_0x188 forKeys:&local_0x180 count:1];
    r76 = [NSDictionary dictionaryWithObjects:&local_0x198 forKeys:&local_0x190 count:1];
    r77 = DY_SDK_CALL(CGImageDestinationAddImage, r47, r71, r76, &local_0x190);
    r78 = DY_SDK_CALL(CGImageRelease, r71, r71, r76, &local_0x190);
    goto label_0x4e8ae4;

label_0x4e8de4: ;
    r79 = DY_SDK_CALL(CGImageDestinationFinalize, r47);
    r80 = DY_SDK_CALL(CFRelease, r47);
    r81 = DY_SDK_CALL(CFRelease, r63);
    if (!r79) goto label_0x4e8e84;
    r82 = DY_SDK_CALL(CGImageSourceCreateWithData, r45, 0);
    r83 = hook_or_fn_0x4e1ad0(r45, 0);
    if (r83 != r75) goto label_0x4e8ec8;
    r84 = hook_or_fn_0x4e1c18(r82, r75);
    if (!r82) goto label_0x4e8e30;
    r85 = DY_SDK_CALL(CFRelease, r82, r75);

label_0x4e8e30: ;
    if (!(r84 & 1)) goto label_0x4e91cc;
    goto label_0x4e91d0;

label_0x4e8e40: ;
    r86 = DY_SDK_CALL(CFRelease, r47);
    r87 = DY_SDK_CALL(CFRelease, r45);
    goto label_0x4e8ed8;

label_0x4e8e60: ;
    goto label_0x4e91dc;

label_0x4e8e6c: ;
    goto label_0x4e91f0;

label_0x4e8e84: ;
    goto label_0x4e8ed8;

label_0x4e8e90: ;
    r88 = [0[0xda0] dataWithContentsOfURL:&local_0x1c0 options:1 error:0];
    r89 = [(id)r88 length];
    if (!r89) goto label_0x4e91d8;
    r90 = [[(id)r13 alloc] initWithData:r88];
    goto label_0x4e91dc;

label_0x4e8ec8: ;
    if (!r90) goto label_0x4e8ed4;
    r91 = DY_SDK_CALL(CFRelease, r90);

label_0x4e8ed4: ;

label_0x4e8ed8: ;
    r92 = [arg0[0x20] cancelled];
    if (!r92) goto label_0x4e8f18;
    return (arg0[0x30][0x10])(arg0[0x30], @"已取消", 0);
    goto label_0x4e91a0;
    r93 = [0 length];
    if (!r93) goto label_0x4e8f3c;
    if (r13 == 3) goto label_0x4e8f6c;
    if (r13 != 4) goto label_0x4e8f78;
    goto label_0x4e8f9c;

label_0x4e8f3c: ;
    if ((r13 - 1) hi 6) goto label_0x4e915c;
    goto label_0x4e9164;

label_0x4e8f6c: ;
    goto label_0x4e8f9c;

label_0x4e8f78: ;
    r94 = [&local_0x1c0 isEqualToString:@"com.compuserve.gif"];

label_0x4e8f9c: ;
    r95 = [(id)arg2 tag];
    if (((*(*kCGImagePropertyAPNGDelayTime)) - 1) hi 6) goto label_0x4e8fe0;
    goto label_0x4e8fe8;

label_0x4e8fe0: ;
    r96 = hook_or_fn_0x4e7de8(NSString);
    r97 = [0 length];
    r98 = [NSByteCountFormatter stringFromByteCount:r97 countStyle:0];
    r99 = [NSString stringWithFormat:@"%@ %@ → %@ %@ 输入%@ 输出%@"];
    r100 = [0 length];
    if (!r100) goto label_0x4e911c;
    r101 = hook_or_fn_0x4e1df4(&local_0x1c0, &local_0x108, @"%@ %@ → %@ %@ 输入%@ 输出%@", 0);
    goto label_0x4e9134;

label_0x4e911c: ;
    r102 = (v8)(&local_0x108, @"图片数据为空");

label_0x4e9134: ;
    goto label_0x4e91a0;

label_0x4e915c: ;
    r103 = [NSString stringWithFormat:@"本地转换失败（%@ 解码或图片编码失败）"];
    return (&local_0x108[0x10])(&local_0x108, r103, 0);
    if ((*stack_chk_guard) != &local_0x108[0x10]) goto label_0x4e9230;
    return &local_0x1c0;

label_0x4e91cc: ;

label_0x4e91d0: ;
    goto label_0x4e8edc;

label_0x4e91d8: ;

label_0x4e91dc: ;
    if (!0) goto label_0x4e9208;
    r104 = [0 imageCount];
    if (r104 hi 1) goto label_0x4e9218;
    r105 = DY_SDK_CALL(CFRelease, 0);
    goto label_0x4e8ef0;

label_0x4e9218: ;
    r106 = [0 imageCount];
    goto label_0x4e87f0;

label_0x4e9230: ;

label_0x4e8518: ;
label_0x4e8770: ;
label_0x4e87f0: ;
label_0x4e88cc: ;
label_0x4e8918: ;
label_0x4e8930: ;
label_0x4e89c8: ;
label_0x4e8c98: ;
label_0x4e8cc4: ;
label_0x4e8edc: ;
label_0x4e8ee4: ;
label_0x4e8ef0: ;
label_0x4e8ef4: ;
label_0x4e8ef8: ;
label_0x4e8f18: ;
label_0x4e8fe8: ;
label_0x4e9164: ;
label_0x4e91a0: ;
label_0x4e91ac: ;
label_0x4e91f0: ;
label_0x4e9208: ;
    return (DYVal)DYVal();
}

// [0x4e9234..0x4e92a4] // Refs: NSString
DYVal hook_or_fn_0x4e9234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg1) goto label_0x4e9280;
    r1 = [NSString stringWithFormat:@"相册写入失败（%@）：%@"];
    goto label_0x4e9284;

label_0x4e9280: ;

label_0x4e9284: ;
    r2 = (arg0[0x30][0x10])(arg0[0x30], 0, arg0[0x28]);
    if (!arg1) goto label_0x4e9298;

label_0x4e9298: ;
    return arg1;
}

// [0x4e92a4..0x4e9428]
DYVal hook_or_fn_0x4e92a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0;
    r1 = [arg0[0x20] cancelled];
    if ((r1 & 1)) goto label_0x4e93c0;
    r2 = [arg0[0x20] index];
    r3 = [arg0[0x20] items];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x4e93c0;
    r5 = [arg0[0x20] hud];
    r6 = [arg0[0x20] progressTitle];
    r7 = [arg0[0x20] progressFraction];
    r8 = [(id)r5 updateProgress:r6 fraction:arg3];
    r9 = [arg0[0x20] items];
    r10 = [arg0[0x20] index];
    r11 = [(id)r9 objectAtIndexedSubscript:r10];
    r12 = [(id)r11 kind];
    if (r12 hi 4) goto label_0x4e9404;
    return ((0x4e93b0 + (0x5c2417[r12] << 2)))(r12, arg1, r10, arg3);
    r13 = [arg0[0x20] savePhoto:r11 done:&local_0x0];
    goto label_0x4e9404;

label_0x4e93c0: ;
    return [arg0[0x20] finish];
    r14 = [arg0[0x20] shareAudio:r11 done:&local_0x0];
    goto label_0x4e9404;
    r15 = [arg0[0x20] saveVideo:r11 done:&local_0x0];
    goto label_0x4e9404;
    r16 = [arg0[0x20] saveLivePhoto:r11 done:&local_0x0];

label_0x4e9404: ;
    r17 = [arg0[0x20] index];
    r18 = [arg0[0x20] setFetchingIndex:r17];
    return r11;
}

// [0x4e9428..0x4e94a0]
DYVal hook_or_fn_0x4e9428(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x10;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x10, arg2, arg3);
    return arg1;
}

// [0x4e94a0..0x4e95b4] // Refs: NSString
DYVal hook_or_fn_0x4e94a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0, v20, v8;
    if (!v8) goto label_0x4e94dc;
    r1 = [(id)v20 failed];
    r2 = [(id)v20 setFailed:(r1 + 1)];
    r3 = [(id)r2 setLastError:(r1 + 1)];
    goto label_0x4e94e8;

label_0x4e94dc: ;
    r4 = [(id)v0 saved];
    r5 = [(id)v20 setSaved:(r4 + 1)];

label_0x4e94e8: ;
    r6 = [arg0[0x28] source];
    r7 = [arg0[0x30] kind];
    if (r7 hi 4) goto label_0x4e9520;
    goto label_0x4e9528;

label_0x4e9520: ;
    if (!arg0[0x20]) goto label_0x4e9540;
    goto label_0x4e9558;

label_0x4e9540: ;

label_0x4e9558: ;
    r8 = [NSString stringWithFormat:@"[%@] %@ %@ %@"];
    r9 = hook_or_fn_0x4e439c(r8, @"[%@] %@ %@ %@");
    r10 = [arg0[0x28] index];
    r11 = [arg0[0x28] setIndex:(r10 + 1)];
    return [arg0[0x28] next];

label_0x4e9528: ;
    return (DYVal)DYVal();
}

// [0x4e95b4..0x4e95d4]
DYVal hook_or_fn_0x4e95b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) cancel];
    return *(arg0 + 0x20);
}

// [0x4e95d4..0x4e9644]
DYVal hook_or_fn_0x4e95d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)*(arg0 + 0x20) hud];
    r2 = [(id)*(arg0 + 0x20) progressTitle];
    r3 = [(id)*(arg0 + 0x20) progressFraction];
    r4 = [(id)r1 updateProgress:r2 fraction:arg3];
    return *(arg0 + 0x20);
}

// [0x4e9644..0x4e9698]
DYVal hook_or_fn_0x4e9644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x20);
}

// [0x4e9698..0x4e972c]
DYVal hook_or_fn_0x4e9698(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (arg0[0x28] != 1) goto label_0x4e96d0;
    r1 = [(id)*(arg0 + 0x20) next];
    goto label_0x4e9720;

label_0x4e96d0: ;
    r2 = [(id)*(arg0 + 0x20) setLastError:@"需要允许抖音添加照片"];
    r3 = [(id)*(arg0 + 0x20) items];
    r4 = [(id)r3 count];
    r5 = [(id)*(arg0 + 0x20) setFailed:r4];
    r6 = [(id)*(arg0 + 0x20) finish];

label_0x4e9720: ;
    return *(arg0 + 0x20);
}

// [0x4e972c..0x4e98c0] // Refs: DKMediaSaveHUD, DKMediaSaveTask, NSString, NSThread
DYVal hook_or_fn_0x4e972c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    DYVal v30;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x4e9780;
    if (!g_data_0x88bd38) goto label_0x4e97c0;
    r2 = [(id)g_data_0x88bd38 hud];
    r3 = [(id)r2 nudge];
    goto label_0x4e98a4;
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, v30);
    goto label_0x4e98a8;
    r5 = [(id)arg0 count];
    if (!r5) goto label_0x4e9838;
    r6 = [DKMediaSaveTask new];
    r7 = [(id)r6 setItems:arg0];
    r8 = [(id)r6 setSource:((arg1 == 0) ? @"" : arg1)];
    if (arg2) goto label_0x4e980c;
    r9 = hook_or_fn_0x031004(0, &local_0x8, ((arg1 == 0) ? @"" : arg1), v30);
    r10 = [(id)r6 setWindowScene:r9];
    if (arg2) goto label_0x4e981c;

label_0x4e981c: ;
    g_data_0x88bd38 = r6;
    r11 = [(id)r6 start];
    goto label_0x4e98a4;

label_0x4e9838: ;
    r12 = [NSString stringWithFormat:@"[%@] 没有可保存的内容"];
    r13 = hook_or_fn_0x4e439c(r12, @"[%@] 没有可保存的内容");
    r14 = [[DKMediaSaveHUD alloc] initWithScene:0 windowScene:arg2 onCancel:0];
    r15 = [(id)r14 showResult:3 title:@"保存失败" subtitle:@"没有可保存的内容"];

label_0x4e98a4: ;

label_0x4e98a8: ;
    return arg0;

label_0x4e9780: ;
label_0x4e97c0: ;
label_0x4e980c: ;
    return (DYVal)DYVal();
}

// [0x4e98c0..0x4e98c4]
DYVal hook_or_fn_0x4e98c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x4e972c(v8, arg1, arg0[0x30], arg3);
}

// [0x4e98c4..0x4e9990] // Refs: NSMutableArray
DYVal hook_or_fn_0x4e98c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = [NSMutableArray array];
    r2 = hook_or_fn_0x4e9990(arg0, v30, arg2, arg3);
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4e9970;

label_0x4e9914: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4e9924;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x4e99c8((*v8)[0]);
    r6 = [(id)r5 length];
    if (!r6) goto label_0x4e9958;
    r7 = [(id)r5 containsString:@"watermark=1"];
    if ((r7 & 1)) goto label_0x4e9958;
    r8 = [(id)r1 containsObject:r5];
    if ((r8 & 1)) goto label_0x4e9958;
    r9 = [(id)r1 addObject:r5];
    if ((0 + 1) < r3) goto label_0x4e9918;
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x4e9914;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4e998c;
    return r1;

label_0x4e998c: ;

label_0x4e9918: ;
label_0x4e9924: ;
label_0x4e9958: ;
label_0x4e9970: ;
    return (DYVal)DYVal();
}

// [0x4e9990..0x4e99c8] // Refs: NSArray
DYVal hook_or_fn_0x4e9990(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? arg0 : 0);
}

// [0x4e99c8..0x4e9a00] // Refs: NSString
DYVal hook_or_fn_0x4e99c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? arg0 : 0);
}

// [0x4e9a00..0x4e9ac0] // Refs: NSString
DYVal hook_or_fn_0x4e9a00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [@[@"bytevc2", @"bytevc1", @"h264"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r1) goto label_0x4e9a98;

label_0x4e9a48: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4e9a58;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"bytevc2", @"bytevc1", @"h264"]);
    r3 = [NSString stringWithFormat:@"_%@_"];
    r4 = [(id)arg0 containsString:r3];
    if ((r4 & 1)) goto label_0x4e9aa0;
    if ((0 + 1) < r1) goto label_0x4e9a4c;
    r5 = [@[@"bytevc2", @"bytevc1", @"h264"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r5) goto label_0x4e9a48;

label_0x4e9a98: ;
    goto label_0x4e9aa4;
    if ((*stack_chk_guard) != v8) goto label_0x4e9abc;
    return 0;

label_0x4e9abc: ;

label_0x4e9a4c: ;
label_0x4e9a58: ;
label_0x4e9aa0: ;
label_0x4e9aa4: ;
    return (DYVal)DYVal();
}

// [0x4e9ac0..0x4e9bf0] // Refs: DKMediaCandidate, NSMutableArray, NSString
DYVal hook_or_fn_0x4e9ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30;
    r1 = [NSMutableArray array];
    r2 = hook_or_fn_0x4e9bf0(arg1, arg1, v30, arg3);
    r3 = [(id)r2 count];
    if (!r3) goto label_0x4e9b3c;
    r4 = [DKMediaCandidate candidateWithURLs:r2 tag:@"watermark_free"];
    r5 = [(id)r1 addObject:r4];

label_0x4e9b3c: ;
    r6 = hook_or_fn_0x4e9bf0(arg0);
    r7 = [(id)r6 count];
    if (!r7) goto label_0x4e9bd8;
    r8 = [(id)r6 firstObject];
    r9 = hook_or_fn_0x4e9e38(r8);
    r10 = [(id)r9 pathExtension];
    r11 = [NSString stringWithFormat:@"url_list.%@"];
    r12 = [DKMediaCandidate candidateWithURLs:r6 tag:r11];
    r13 = [(id)r1 addObject:r12];
    return r1;

label_0x4e9bd8: ;
    return (DYVal)DYVal();
}

// [0x4e9bf0..0x4e9e38] // Refs: NSMutableArray
DYVal hook_or_fn_0x4e9bf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = [NSMutableArray array];
    r2 = hook_or_fn_0x4e98c4(arg0, v30, arg2, arg3);
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x4e9ce4;

label_0x4e9c58: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4e9c68;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x4e9c68: ;
    r5 = hook_or_fn_0x4e9e38(v8[0]);
    r6 = [(id)r5 hasSuffix:@".image"];
    if ((r6 & 1)) goto label_0x4e9c9c;
    r7 = [v8[0] containsString:@"dy-water"];
    if (!(r7 & 1)) goto label_0x4e9cb0;
    if ((0 + 1) < r3) goto label_0x4e9c5c;
    goto label_0x4e9cd4;

label_0x4e9cb0: ;
    r8 = [v8[0] containsString:@"-download-webp"];
    if ((r8 & 1)) goto label_0x4e9ca4;
    r9 = [(id)r1 addObject:v8[0]];
    goto label_0x4e9ca4;

label_0x4e9cd4: ;
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r10) goto label_0x4e9c58;
    r11 = [NSMutableArray array];

label_0x4e9d04: ;
    if (0 == 4) goto label_0x4e9e14;
    r12 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r12) goto label_0x4e9e08;

label_0x4e9d24: ;
    if ((*v8) == (*v8)) goto label_0x4e9d34;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x4e9d34: ;
    r14 = hook_or_fn_0x4e9e38(v8[0]);
    r15 = [(id)r14 pathExtension];
    r16 = [(id)r15 isEqualToString:@"jpeg"];
    if ((r16 & 1)) goto label_0x4e9d7c;
    r17 = [(id)r15 isEqualToString:@"jpg"];
    if (!(r17 & 1)) goto label_0x4e9d84;

label_0x4e9d7c: ;
    goto label_0x4e9dc4;

label_0x4e9d84: ;
    r18 = [(id)r15 isEqualToString:@"heic"];
    if ((r18 & 1)) goto label_0x4e9dc0;
    r19 = [(id)r15 isEqualToString:@"heif"];
    if ((r19 & 1)) goto label_0x4e9dc0;
    r20 = [(id)r15 isEqualToString:@"png"];
    if (!(r20 & 1)) goto label_0x4e9de0;

label_0x4e9dc0: ;
    if (1 != 0) goto label_0x4e9dd4;
    r21 = [(id)r11 addObject:v8[0]];
    if ((0 + 1) < r12) goto label_0x4e9d28;
    goto label_0x4e9dfc;

label_0x4e9de0: ;
    r22 = [(id)r15 isEqualToString:@"webp"];
    goto label_0x4e9dc4;
    r23 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r23) goto label_0x4e9d24;
    goto label_0x4e9d04;
    if ((*stack_chk_guard) != 2) goto label_0x4e9e34;
    return r11;

label_0x4e9e34: ;

label_0x4e9c5c: ;
label_0x4e9c9c: ;
label_0x4e9ca4: ;
label_0x4e9ce4: ;
label_0x4e9d28: ;
label_0x4e9dc4: ;
label_0x4e9dd4: ;
label_0x4e9dfc: ;
label_0x4e9e08: ;
label_0x4e9e14: ;
    return (DYVal)DYVal();
}

// [0x4e9e38..0x4e9eac] // Refs: NSURL
DYVal hook_or_fn_0x4e9e38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [NSURL URLWithString:arg0];
    r2 = [(id)r1 path];
    r3 = [((r2 == 0) ? arg0 : r2) lowercaseString];
    return r3;
}

// [0x4e9eac..0x4e9f44] // Refs: DKMediaCandidate, NSArray
DYVal hook_or_fn_0x4e9eac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = hook_or_fn_0x4e98c4(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 count];
    if (!r2) goto label_0x4e9f20;
    r3 = [DKMediaCandidate candidateWithURLs:r1 tag:arg1];
    r4 = [NSArray arrayWithObjects:&local_0x0 count:1];
    goto label_0x4e9f24;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4e9f40;
    return NSArray0__struct;

label_0x4e9f40: ;

label_0x4e9f20: ;
label_0x4e9f24: ;
    return (DYVal)DYVal();
}

// [0x4e9f44..0x4ea4ec] // Refs: NSMutableArray, NSMutableSet, NSString
DYVal hook_or_fn_0x4e9f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x110, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = [NSMutableArray array];
    r2 = [NSMutableSet set];
    r3 = [NSMutableArray array];
    r4 = [(id)arg0 objectForKeyedSubscript:@"bitrates"];
    r5 = hook_or_fn_0x4e9990(r4, v30, @"bitrates", arg3);
    r6 = [(id)r5 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (!r6) goto label_0x4ea15c;

label_0x4ea044: ;

label_0x4ea048: ;
    if ((*v8) == g_data_0x4ea4ec) goto label_0x4ea058;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);

label_0x4ea058: ;
    r8 = hook_or_fn_0x4ea5a8(v8[0]);
    r9 = [(id)r8 objectForKeyedSubscript:@"addr"];
    r10 = hook_or_fn_0x4ea5a8(r9, @"addr");
    r11 = [(id)r8 objectForKeyedSubscript:@"codec"];
    r12 = hook_or_fn_0x4ea5e0(r11, @"codec");
    if (r10 hi 0) goto label_0x4ea13c;
    r13 = [(id)r10 objectForKeyedSubscript:@"key"];
    r14 = hook_or_fn_0x4e99c8(r13, @"key");
    r15 = hook_or_fn_0x4e9a00(r14, @"key");
    r16 = [(id)r15 isEqualToString:@"bytevc2"];
    if ((r16 & 1)) goto label_0x4ea13c;
    r17 = [(id)r13 addObject:r8];
    if ((0 + 1) < r6) goto label_0x4ea048;
    r18 = [(id)r5 countByEnumeratingWithState:&local_0xa0 objects:(v29 - 0xe0) count:16];
    if (r18) goto label_0x4ea044;
    r19 = [(0 + 1) sortWithOptions:16 usingComparator:__global_block_0x4ea620];
    r20 = [(0 + 1) countByEnumeratingWithState:&local_0x60 objects:&local_0x110 count:16];
    if (!r20) goto label_0x4ea2e8;

label_0x4ea198: ;

label_0x4ea19c: ;
    if ((*v8) == (*r16)) goto label_0x4ea1ac;
    r21 = DY_SDK_CALL(objc_enumerationMutation);

label_0x4ea1ac: ;
    r22 = [v8[0] objectForKeyedSubscript:@"addr"];
    r23 = [v8[0] objectForKeyedSubscript:@"codec"];
    r24 = hook_or_fn_0x4ea5e0(r23, @"codec");
    r25 = [(id)r22 objectForKeyedSubscript:@"w"];
    r26 = hook_or_fn_0x4ea5e0(r25, @"w");
    r27 = [(id)r22 objectForKeyedSubscript:@"h"];
    r28 = hook_or_fn_0x4ea5e0(r27, @"h");
    r29 = [v8[0] objectForKeyedSubscript:@"gear"];
    r30 = hook_or_fn_0x4e99c8(r29, @"gear");
    r31 = [NSString stringWithFormat:@"%@ %lldx%lld %@"];
    return (&local_0xe0[0x10])(&local_0xe0, r22, r31);
    if ((0 + 1) < r20) goto label_0x4ea19c;
    r32 = [(id)r22 countByEnumeratingWithState:&local_0x60 objects:&local_0x110 count:16];
    if (r32) goto label_0x4ea198;
    r33 = [(id)r25 objectForKeyedSubscript:@"h264"];
    r34 = hook_or_fn_0x4ea5a8(r33, r22, @"h264", &local_0x110);
    if (!r34) goto label_0x4ea398;
    r35 = [(id)r34 objectForKeyedSubscript:@"w"];
    r36 = hook_or_fn_0x4ea5e0(r35, r22, @"w", &local_0x110);
    r37 = [(id)r34 objectForKeyedSubscript:@"h"];
    r38 = hook_or_fn_0x4ea5e0(r37, r22, @"h", &local_0x110);
    r39 = [NSString stringWithFormat:@"play_addr_h264 %lldx%lld"];
    return (&local_0xe0[0x10])(&local_0xe0, r34, r39, &local_0x110);

label_0x4ea398: ;
    r40 = [(id)r25 objectForKeyedSubscript:@"play"];
    r41 = hook_or_fn_0x4ea5a8(r40, @"play");
    r42 = [(id)r41 objectForKeyedSubscript:@"key"];
    r43 = hook_or_fn_0x4e99c8(r42, @"key");
    r44 = hook_or_fn_0x4e9a00(r43, @"key");
    if (!r41) goto label_0x4ea4a4;
    r45 = [(id)r44 isEqualToString:@"bytevc2"];
    if ((r45 & 1)) goto label_0x4ea4a4;
    r46 = [(id)r41 objectForKeyedSubscript:@"w"];
    r47 = hook_or_fn_0x4ea5e0(r46, @"w");
    r48 = [(id)r41 objectForKeyedSubscript:@"h"];
    r49 = hook_or_fn_0x4ea5e0(r48, @"h");
    r50 = [NSString stringWithFormat:@"play_addr %@ %lldx%lld"];
    return (&local_0xe0[0x10])(&local_0xe0, r41, r50);
    if ((*stack_chk_guard) != &local_0xe0[0x10]) goto label_0x4ea4e8;
    return r1;

label_0x4ea4e8: ;

label_0x4ea13c: ;
label_0x4ea15c: ;
label_0x4ea2e8: ;
label_0x4ea4a4: ;
    return (DYVal)DYVal();
}

// [0x4ea4ec..0x4ea5a8] // Refs: DKMediaCandidate
DYVal hook_or_fn_0x4ea4ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [(id)arg1 objectForKeyedSubscript:@"urls"];
    r2 = hook_or_fn_0x4e98c4(r1, arg1, @"urls", arg3);
    r3 = [(id)r2 count];
    if (!r3) goto label_0x4ea598;
    r4 = [(id)r2 firstObject];
    r5 = [arg0[0x20] containsObject:r4];
    if ((r5 & 1)) goto label_0x4ea598;
    r6 = [(id)r2 firstObject];
    r7 = [arg0[0x20] addObject:r6];
    r8 = [DKMediaCandidate candidateWithURLs:r2 tag:arg2];
    r9 = [arg0[0x28] addObject:r8];
    return arg2;

label_0x4ea598: ;
    return (DYVal)DYVal();
}

// [0x4ea5a8..0x4ea5e0] // Refs: NSDictionary
DYVal hook_or_fn_0x4ea5a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? arg0 : 0);
}

// [0x4ea5e0..0x4ea620]
DYVal hook_or_fn_0x4ea5e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(longLongValue), arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ea60c;
    r2 = [(id)arg0 longLongValue];
    goto label_0x4ea610;

label_0x4ea60c: ;
    return 0;

label_0x4ea610: ;
    return (DYVal)DYVal();
}

// [0x4ea620..0x4ea720] // GlobalBlock struct @ 0x751410
DYVal __global_block_invoke_0x4ea620(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [(id)arg1 objectForKeyedSubscript:@"addr"];
    r2 = [(id)arg1 objectForKeyedSubscript:@"gear"];
    r3 = hook_or_fn_0x4ea720(r1, r2, @"gear", arg3);
    r4 = [(id)arg2 objectForKeyedSubscript:@"addr"];
    r5 = [(id)arg2 objectForKeyedSubscript:@"gear"];
    r6 = hook_or_fn_0x4ea720(r4, r5, @"gear", arg3);
    if (r3 != r6) goto label_0x4ea704;
    r7 = [(id)arg1 objectForKeyedSubscript:@"bitrate"];
    r8 = hook_or_fn_0x4ea5e0(r7, r5, @"bitrate", arg3);
    r9 = [(id)arg2 objectForKeyedSubscript:@"bitrate"];
    r10 = hook_or_fn_0x4ea5e0(r9, r5, @"bitrate", arg3);
    goto label_0x4ea70c;

label_0x4ea704: ;
    return ((r10 > r8) ? -1 : (-1 + 1));

label_0x4ea70c: ;
    return (DYVal)DYVal();
}

// [0x4ea720..0x4ea7a8]
DYVal hook_or_fn_0x4ea720(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 objectForKeyedSubscript:@"w"];
    r2 = hook_or_fn_0x4ea5e0(r1, arg1, @"w", arg3);
    r3 = [(id)arg0 objectForKeyedSubscript:@"h"];
    r4 = hook_or_fn_0x4ea5e0(r3, arg1, @"h", arg3);
    if (arg0 > 0) goto label_0x4ea798;
    r5 = hook_or_fn_0x4ea5e0(arg1, arg1, @"h", arg3);
    return arg0;

label_0x4ea798: ;
    return (DYVal)DYVal();
}

// [0x4ea7a8..0x4ea834]
DYVal hook_or_fn_0x4ea7a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 objectForKeyedSubscript:@"type"];
    r2 = hook_or_fn_0x4ea5e0(r1, arg1, @"type", arg3);
    if (r2 != 0x44) goto label_0x4ea81c;
    r3 = [(id)arg0 objectForKeyedSubscript:@"images"];
    r4 = hook_or_fn_0x4e9990(r3, arg1, @"images", arg3);
    r5 = [(id)r4 count];
    goto label_0x4ea820;

label_0x4ea81c: ;
    return 0;

label_0x4ea820: ;
    return (DYVal)DYVal();
}

// [0x4ea834..0x4ea998] // Refs: DKMediaSaveItem
DYVal hook_or_fn_0x4ea834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v2, v3;
    r1 = [(id)arg0 objectForKeyedSubscript:@"urls"];
    r2 = [(id)arg0 objectForKeyedSubscript:@"free"];
    r3 = hook_or_fn_0x4e9ac0(r1, r2, @"free", arg3);
    r4 = [(id)arg0 objectForKeyedSubscript:@"clip"];
    r5 = hook_or_fn_0x4ea5a8(r4, r2, @"clip", arg3);
    if (!r5) goto label_0x4ea8dc;
    r6 = hook_or_fn_0x4e9f44(r5, r2, @"clip", arg3);
    goto label_0x4ea8e0;
    r7 = NSArray0__struct.count;
    if (!r7) goto label_0x4ea91c;
    r8 = [(id)arg0 objectForKeyedSubscript:@"clipType"];
    r9 = hook_or_fn_0x4ea5e0(r8, r2, @"clipType", arg3);
    if (r9 != 4) goto label_0x4ea91c;
    goto label_0x4ea964;
    r10 = NSArray0__struct.count;
    if (!r10) goto label_0x4ea950;
    r11 = [(id)r3 count];
    if (!r11) goto label_0x4ea950;
    r12 = [DKMediaSaveItem itemWithKind:2 primary:r3];
    r13 = [(id)r12 setPaired:NSArray0__struct];
    goto label_0x4ea97c;
    r14 = [(id)r3 count];
    if (!r14) goto label_0x4ea978;

label_0x4ea964: ;
    r15 = [(id)v0 itemWithKind:v2 primary:v3];
    goto label_0x4ea97c;

label_0x4ea978: ;
    return 0;

label_0x4ea8dc: ;
label_0x4ea8e0: ;
label_0x4ea91c: ;
label_0x4ea950: ;
label_0x4ea97c: ;
    return (DYVal)DYVal();
}

// [0x4ea998..0x4eab40] // Refs: NSMutableArray
DYVal hook_or_fn_0x4ea998(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 objectForKeyedSubscript:@"images"];
    r2 = hook_or_fn_0x4e9990(r1, arg1, @"images", arg3);
    r3 = hook_or_fn_0x4ea7a8(arg0, arg1, @"images", arg3);
    if (!r3) goto label_0x4eaa64;
    r4 = [NSMutableArray array];
    if (!arg1) goto label_0x4eaa6c;
    r5 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x4eaa5c;

label_0x4eaa08: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4eaa18;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r7 = hook_or_fn_0x4ea5a8((*v8)[0]);
    r8 = hook_or_fn_0x4ea834(r7);
    if (!r8) goto label_0x4eaa44;
    r9 = [(id)r4 addObject:r8];
    if ((0 + 1) < r5) goto label_0x4eaa0c;
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x4eaa08;

label_0x4eaa5c: ;
    goto label_0x4eab1c;
    goto label_0x4eab20;
    r11 = [(id)arg0 objectForKeyedSubscript:@"images"];
    r12 = hook_or_fn_0x4e9990(r11, @"images");
    r13 = [(id)r12 count];
    if (!r13) goto label_0x4eaad4;
    r14 = [(id)arg0 objectForKeyedSubscript:@"currentIndex"];
    r15 = hook_or_fn_0x4ea5e0(r14, @"currentIndex");
    r16 = [(id)r2 objectAtIndexedSubscript:(((((r15 > 1) ? r15 : (0 + 1)) < r13) ? ((r15 > 1) ? r15 : (0 + 1)) : r13) - 1)];
    r17 = hook_or_fn_0x4ea5a8(r16, (((((r15 > 1) ? r15 : (0 + 1)) < r13) ? ((r15 > 1) ? r15 : (0 + 1)) : r13) - 1));
    r18 = hook_or_fn_0x4ea834(r17, (((((r15 > 1) ? r15 : (0 + 1)) < r13) ? ((r15 > 1) ? r15 : (0 + 1)) : r13) - 1));
    if (!r18) goto label_0x4eab18;
    r19 = [NSArray0__struct addObject:r18];

label_0x4eab18: ;

label_0x4eab1c: ;
    if ((*stack_chk_guard) != v8) goto label_0x4eab3c;
    return NSArray0__struct;

label_0x4eab3c: ;

label_0x4eaa0c: ;
label_0x4eaa18: ;
label_0x4eaa44: ;
label_0x4eaa64: ;
label_0x4eaa6c: ;
label_0x4eaad4: ;
label_0x4eab20: ;
    return (DYVal)DYVal();
}

// [0x4eab40..0x4ead04] // Refs: DKMediaSaveItem
DYVal hook_or_fn_0x4eab40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v30;
    r1 = hook_or_fn_0x4ea7a8(arg0, v30, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4eab68;
    goto label_0x4eacf4;

label_0x4eab68: ;
    r2 = [(id)arg0 objectForKeyedSubscript:@"video"];
    r3 = hook_or_fn_0x4ea5a8(r2, @"video");
    if (!r3) goto label_0x4eabb0;
    r4 = hook_or_fn_0x4e9f44(r3, @"video");
    goto label_0x4eabb4;
    r5 = NSArray0__struct.count;
    if (!r5) goto label_0x4eac64;
    r6 = [(id)arg0 objectForKeyedSubscript:@"animated"];
    r7 = [(id)r6 boolValue];
    if (!r7) goto label_0x4eac70;
    r8 = [(id)r3 objectForKeyedSubscript:@"cover"];
    r9 = hook_or_fn_0x4ea5a8(r8, @"cover");
    r10 = [(id)r9 objectForKeyedSubscript:@"urls"];
    r11 = hook_or_fn_0x4e9ac0(r10, 0, @"urls");
    r12 = [(id)r11 count];
    if (!r12) goto label_0x4eac6c;
    r13 = [DKMediaSaveItem itemWithKind:2 primary:r11];
    r14 = [(id)r13 setPaired:NSArray0__struct];
    goto label_0x4eace8;

label_0x4eac64: ;
    goto label_0x4eacec;
    r15 = [DKMediaSaveItem itemWithKind:0 primary:NSArray0__struct];
    r16 = [(id)arg0 objectForKeyedSubscript:@"music"];
    r17 = hook_or_fn_0x4ea5a8(r16, @"music", NSArray0__struct);
    r18 = [(id)r17 objectForKeyedSubscript:@"urls"];
    r19 = hook_or_fn_0x4e9eac(r18, @"music", @"urls", NSArray0__struct);
    r20 = [(id)r15 setMusic:r19];
    return r15;

label_0x4eabb0: ;
label_0x4eabb4: ;
label_0x4eac6c: ;
label_0x4eac70: ;
label_0x4eace8: ;
label_0x4eacec: ;
label_0x4eacf4: ;
    return (DYVal)DYVal();
}

// [0x4ead04..0x4eadf4] // Refs: DKMediaSaveItem
DYVal hook_or_fn_0x4ead04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = hook_or_fn_0x4ea7a8(arg0, v30, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4ead2c;
    goto label_0x4eade4;

label_0x4ead2c: ;
    r2 = [(id)arg0 objectForKeyedSubscript:@"video"];
    r3 = hook_or_fn_0x4ea5a8(r2, @"video");
    r4 = [(id)r3 objectForKeyedSubscript:@"cover"];
    r5 = hook_or_fn_0x4ea5a8(r4, @"cover");
    r6 = [(id)r5 objectForKeyedSubscript:@"urls"];
    r7 = hook_or_fn_0x4e9ac0(r6, 0, @"urls");
    r8 = [(id)r7 count];
    if (!r8) goto label_0x4eaddc;
    r9 = [DKMediaSaveItem itemWithKind:1 primary:r7];
    goto label_0x4eade0;

label_0x4eaddc: ;
    return 0;

label_0x4eade0: ;
label_0x4eade4: ;
    return (DYVal)DYVal();
}

// [0x4eadf4..0x4eaf10] // Refs: DKMediaSaveItem, NSString
DYVal hook_or_fn_0x4eadf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [(id)arg0 objectForKeyedSubscript:@"music"];
    r2 = hook_or_fn_0x4ea5a8(r1, arg1, @"music", arg3);
    r3 = [(id)r2 objectForKeyedSubscript:@"urls"];
    r4 = hook_or_fn_0x4e9eac(r3, @"music", @"urls", arg3);
    r5 = [(id)r4 count];
    if (!r5) goto label_0x4eaed8;
    r6 = [DKMediaSaveItem itemWithKind:4 primary:r4];
    r7 = [(id)arg0 objectForKeyedSubscript:@"desc"];
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r7, r8, @"desc", r4);
    if (!(r9 & 1)) goto label_0x4eaee0;
    r10 = [(id)arg0 objectForKeyedSubscript:@"desc"];
    goto label_0x4eaee4;

label_0x4eaed8: ;
    goto label_0x4eaefc;

label_0x4eaee0: ;
    r11 = [0 length];
    if (!r11) goto label_0x4eaef8;
    r12 = [0 setSuggestedName:0];
    return 0;

label_0x4eaee4: ;
label_0x4eaef8: ;
label_0x4eaefc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKMediaSaveTask

@implementation DKMediaSaveTask

// [0x4e5444..0x4e5934]
- (void)start {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x108, local_0x30, local_0x58, local_0x8, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    r1 = DY_SDK_CALL(NSTemporaryDirectory, self, v30);
    r2 = [NSUUID UUID];
    r3 = [(id)r2 UUIDString];
    r4 = [@"DYinsMediaDownload" stringByAppendingPathComponent:r3];
    r5 = [(id)r1 stringByAppendingPathComponent:r4];
    r6 = [NSURL fileURLWithPath:r5 isDirectory:1];
    r7 = [self setDirectory:r6];
    r8 = [NSFileManager defaultManager];
    r9 = [self directory];
    r10 = [(id)r8 createDirectoryAtURL:r9 withIntermediateDirectories:1 attributes:0 error:0];
    r11 = [self directory];
    r12 = [[DKMediaDownloader alloc] initWithDirectory:r11];
    r13 = [self setDownloader:r12];
    r14 = [self setFetchingIndex:-1];
    r15 = [self setAudioOnly:1];
    r16 = [self items];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x80 objects:&local_0x108 count:16];
    if (!r17) goto label_0x4e560c;

label_0x4e55b4: ;
    if ((*v8) == DITopDropCustomizeVC) goto label_0x4e55c4;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x4e55c4: ;
    r19 = [self audioOnly];
    if (!r19) goto label_0x4e55e8;
    r20 = [v8[0] kind];
    goto label_0x4e55ec;

label_0x4e55e8: ;

label_0x4e55ec: ;
    r21 = [self setAudioOnly:v2];
    if ((0 + 1) < r17) goto label_0x4e55b8;
    r22 = [(id)r16 countByEnumeratingWithState:&local_0x80 objects:&local_0x108 count:16];
    if (r22) goto label_0x4e55b4;
    r23 = [self items];
    r24 = [(id)r23 count];
    if (r24 < 2) goto label_0x4e56a0;
    r25 = [(id)r23 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe8) count:16];
    if (!r25) goto label_0x4e5694;

label_0x4e5654: ;

label_0x4e5658: ;
    if ((*v8) == (*v8)) goto label_0x4e5668;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x4e5668: ;
    r27 = [v8[0] kind];
    if (r27 != 1) goto label_0x4e56d8;
    if ((0 + 1) < r25) goto label_0x4e5658;
    r28 = [(id)r23 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe8) count:16];
    if (r28) goto label_0x4e5654;
    goto label_0x4e56e8;

label_0x4e56a0: ;
    r29 = [(id)r23 firstObject];
    r30 = [(id)r29 kind];
    if ((r30 - 1) hi 3) goto label_0x4e56e4;
    goto label_0x4e56e8;
    goto label_0x4e56e8;

label_0x4e56e4: ;
    r31 = [self setScene:0];
    *&local_0xc0 = /* weak */ self;
    r32 = [self scene];
    r33 = [self windowScene];
    r34 = [[DKMediaSaveHUD alloc] initWithScene:r32 windowScene:r33 onCancel:&local_0x58];
    r35 = [self setHud:r34];
    r36 = [self hud];
    r37 = [self progressTitle];
    r38 = [self progressFraction];
    r39 = [(id)r36 showProgress:r37 fraction:r33];
    r40 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:&local_0x30 block:&local_0x58];
    r41 = [self setTimer:r40];
    r42 = [self audioOnly];
    if (!r42) goto label_0x4e5818;
    r43 = [self next];
    goto label_0x4e58bc;

label_0x4e5818: ;
    r44 = [PHPhotoLibrary authorizationStatusForAccessLevel:1];
    if ((r44 - 3) < 2) goto label_0x4e58a0;
    if (r44) goto label_0x4e58a0;
    r45 = [PHPhotoLibrary requestAuthorizationForAccessLevel:1 handler:(v29 - 0xe8)];
    goto label_0x4e58b4;

label_0x4e58a0: ;
    r46 = (v8)(&local_0x8, (v8 < 2));
    if ((*stack_chk_guard) != v8) goto label_0x4e58e0;
    return;

label_0x4e58e0: ;
    goto label_0x4e58f4;
    goto label_0x4e5920;
    goto label_0x4e5920;
    goto label_0x4e5924;
    goto label_0x4e5924;
    goto label_0x4e5930;
    r47 = __Unwind_Resume(&local_0xc0);

label_0x4e55b8: ;
label_0x4e560c: ;
label_0x4e5694: ;
label_0x4e56d8: ;
label_0x4e56e8: ;
label_0x4e58b4: ;
label_0x4e58bc: ;
label_0x4e58f4: ;
label_0x4e5920: ;
label_0x4e5924: ;
label_0x4e5930: ;
    return;
}

// [0x4e5934..0x4e59c8]
- (id)progressTitle {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = [self audioOnly];
    if (!(r1 & 1)) goto label_0x4e5960;
    goto label_0x4e59c0;

label_0x4e5960: ;
    r2 = [self items];
    r3 = [(id)r2 count];
    if (r3 >= 2) goto label_0x4e598c;
    goto label_0x4e59c0;

label_0x4e598c: ;
    r4 = [self index];
    r5 = [NSString stringWithFormat:@"正在保存 %lu/%lu"];

label_0x4e59c0: ;
    return v0;
}

// [0x4e59c8..0x4e5a60]
- (double)progressFraction {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    r1 = [self items];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x4e5a54;
    r3 = [self fetchingIndex];
    r4 = [self index];
    if (r3 != r4) goto label_0x4e5a30;
    r5 = [self downloader];
    r6 = [(id)r5 fraction];
    r7 = [self index];
    goto label_0x4e5a58;

label_0x4e5a54: ;

label_0x4e5a58: ;
    return d0;

label_0x4e5a30: ;
    return (double)DYVal();
}

// [0x4e5a60..0x4e5acc]
- (id)successTitle {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [self saved];
    if (r1 < 2) goto label_0x4e5a98;
    r2 = [self saved];
    r3 = [NSString stringWithFormat:@"已保存 %lu 项"];
    goto label_0x4e5ac4;

label_0x4e5a98: ;
    r4 = [self scene];
    if ((r4 - 1) hi 4) goto label_0x4e5abc;
    goto label_0x4e5ac4;

label_0x4e5abc: ;

label_0x4e5ac4: ;
    return v0;
}

// [0x4e5acc..0x4e5b00]
- (void)cancel {
    DYVal r1, r2, r3;
    r1 = [self setCancelled:1];
    r2 = [self downloader];
    r3 = [(id)r2 cancel];
    return;
}

// [0x4e5b00..0x4e5b2c]
- (void)next {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x4e5b2c..0x4e5b6c]
- (void)savePhoto:(id)savePhoto done:(id /* block */)done {
    DYVal r1, r2;
    r1 = [savePhoto kind];
    r2 = [self downloadPhoto:savePhoto preferGIF:(r1 == 3) done:done];
    return;
}

// [0x4e5b6c..0x4e5c80]
- (void)downloadPhoto:(id)downloadPhoto preferGIF:(BOOL)preferGIF done:(id /* block */)done {
    DYVal r1, r2, r3, r4, r6, tmp5;
    DYVal local_0x48, local_0x8;
    r1 = [self cancelled];
    if (!r1) goto label_0x4e5bb0;
    r2 = (done[0x10])(done, @"已取消", 0, preferGIF);
    goto label_0x4e5c70;

label_0x4e5bb0: ;
    r3 = [self downloader];
    r4 = [downloadPhoto primary];
    tmp5 = ((preferGIF != 0) ? @"image/gif" : @"image/heic,image/heif,image/webp,image/jpeg,image/*;q=0.8,*/*;q=0.5");
    r6 = [(id)r3 fetch:r4 accept:tmp5 validate:&local_0x48 completion:&local_0x8];
    return;

label_0x4e5c70: ;
    return;
}

// [0x4e5c80..0x4e5d1c]
- (void)saveVideo:(id)saveVideo done:(id /* block */)done {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [self downloader];
    r2 = [saveVideo primary];
    r3 = [(id)r1 fetch:r2 accept:0 validate:__global_block_0x4e7de0 completion:&local_0x8];
    return;
}

// [0x4e5d1c..0x4e5dc0]
- (void)saveLivePhoto:(id)saveLivePhoto done:(id /* block */)done {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [self downloader];
    r2 = [saveLivePhoto primary];
    r3 = [(id)r1 fetch:r2 accept:@"image/heic,image/heif,image/webp,image/jpeg,image/*;q=0.8,*/*;q=0.5" validate:__global_block_0x4e7750 completion:&local_0x8];
    return;
}

// [0x4e5dc0..0x4e5e58]
- (void)shareAudio:(id)shareAudio done:(id /* block */)done {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [self downloader];
    r2 = [shareAudio primary];
    r3 = [(id)r1 fetch:r2 accept:0 validate:0 completion:&local_0x8];
    return;
}

// [0x4e5e58..0x4e6098]
- (void)finish {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    r1 = [self timer];
    r2 = [(id)r1 invalidate];
    r3 = [self setTimer:0];
    r4 = [self downloader];
    r5 = [(id)r4 cancel];
    r6 = [NSFileManager defaultManager];
    r7 = [self directory];
    r8 = [(id)r6 removeItemAtURL:r7 error:0];
    r9 = [self cancelled];
    if (!r9) goto label_0x4e5f00;
    r10 = [self saved];
    if (!r10) goto label_0x4e5f74;
    r11 = [self saved];
    r12 = [NSString stringWithFormat:@"已保存 %lu 项"];
    goto label_0x4e5f78;

label_0x4e5f00: ;
    r13 = [self failed];
    if (!r13) goto label_0x4e5fd0;
    r14 = [self saved];
    if (!r14) goto label_0x4e6034;
    r15 = [self saved];
    r16 = [self failed];
    r17 = [NSString stringWithFormat:@"已保存 %lu 项，失败 %lu 项"];
    r18 = [self hud];
    r19 = [self lastError];
    r20 = [(id)r18 showResult:3 title:r17 subtitle:r19];
    goto label_0x4e5fb0;

label_0x4e5f74: ;

label_0x4e5f78: ;
    r21 = [(id)r19 hud];
    r22 = [(id)r19 audioOnly];
    r23 = [(id)r21 showResult:2 title:((r22 != 0) ? @"已取消下载" : @"已取消保存") subtitle:0];

label_0x4e5fb0: ;

label_0x4e5fb4: ;

label_0x4e5fbc: ;
    g_data_0x88bd38 = 0;
    return;

label_0x4e5fd0: ;
    r24 = [(id)r19 audioOnly];
    if ((r24 & 1)) goto label_0x4e6014;
    r25 = [(id)r19 hud];
    r26 = [(id)r19 successTitle];
    r27 = [(id)r25 showResult:1 title:r26 subtitle:0];
    r28 = [(id)r19 saved];
    if (!r28) goto label_0x4e5fbc;
    r29 = [UINotificationFeedbackGenerator new];
    r30 = [(id)r29 notificationOccurred:0];
    goto label_0x4e5fb8;

label_0x4e6034: ;
    r31 = [(id)r19 hud];
    r32 = [(id)r19 audioOnly];
    r33 = [(id)r19 lastError];
    r34 = [(id)r31 showResult:3 title:((r32 != 0) ? @"下载失败" : @"保存失败") subtitle:((r33 == 0) ? @"未知原因" : r33)];
    goto label_0x4e5fb4;

label_0x4e5fb8: ;
label_0x4e6014: ;
    return;
}

// [0x4e6098..0x4e609c]
- (id)items {
    return self->_items;
}

// [0x4e609c..0x4e60a0]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}

// [0x4e60a0..0x4e60a4]
- (id)source {
    return self->_source;
}

// [0x4e60a4..0x4e60a8]
- (void)setSource:(id)source {
    self->_source = source;
    return;
}

// [0x4e60a8..0x4e60ac]
- (id)directory {
    return self->_directory;
}

// [0x4e60ac..0x4e60c8]
- (void)setDirectory:(id)directory {
    self->_directory = directory;
    return;
}

// [0x4e60c8..0x4e60cc]
- (id)downloader {
    return self->_downloader;
}

// [0x4e60cc..0x4e60e8]
- (void)setDownloader:(id)downloader {
    self->_downloader = downloader;
    return;
}

// [0x4e60e8..0x4e60ec]
- (id)timer {
    return self->_timer;
}

// [0x4e60ec..0x4e6108]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x4e6108..0x4e610c]
- (NSUInteger)index {
    return self->_index;
}

// [0x4e610c..0x4e6110]
- (void)setIndex:(NSUInteger)index {
    self->_index = index;
    return;
}

// [0x4e6110..0x4e6114]
- (NSUInteger)saved {
    return self->_saved;
}

// [0x4e6114..0x4e6118]
- (void)setSaved:(NSUInteger)saved {
    self->_saved = saved;
    return;
}

// [0x4e6118..0x4e611c]
- (NSUInteger)failed {
    return self->_failed;
}

// [0x4e611c..0x4e6120]
- (void)setFailed:(NSUInteger)failed {
    self->_failed = failed;
    return;
}

// [0x4e6120..0x4e6124]
- (NSInteger)fetchingIndex {
    return self->_fetchingIndex;
}

// [0x4e6124..0x4e6128]
- (void)setFetchingIndex:(NSInteger)fetchingIndex {
    self->_fetchingIndex = fetchingIndex;
    return;
}

// [0x4e6128..0x4e612c]
- (id)lastError {
    return self->_lastError;
}

// [0x4e612c..0x4e6130]
- (void)setLastError:(id)lastError {
    self->_lastError = lastError;
    return;
}

// [0x4e6130..0x4e6138]
- (BOOL)cancelled {
    return self->_cancelled;
}

// [0x4e6138..0x4e613c]
- (void)setCancelled:(BOOL)cancelled {
    self->_cancelled = cancelled;
    return;
}

// [0x4e613c..0x4e6140]
- (BOOL)audioOnly {
    return self->_audioOnly;
}

// [0x4e6140..0x4e6144]
- (void)setAudioOnly:(BOOL)audioOnly {
    self->_audioOnly = audioOnly;
    return;
}

// [0x4e6144..0x4e6148]
- (NSInteger)scene {
    return self->_scene;
}

// [0x4e6148..0x4e614c]
- (void)setScene:(NSInteger)scene {
    self->_scene = scene;
    return;
}

// [0x4e614c..0x4e6160]
- (id)windowScene {
    return self->_windowScene;
}

// [0x4e6160..0x4e6164]
- (void)setWindowScene:(id)windowScene {
    self->_windowScene = windowScene;
    return;
}

// [0x4e6164..0x4e6168]
- (id)hud {
    return self->_hud;
}

// [0x4e6168..0x4e6184]
- (void)setHud:(id)hud {
    self->_hud = hud;
    return;
}

// [0x4e6184..0x4e61b8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
