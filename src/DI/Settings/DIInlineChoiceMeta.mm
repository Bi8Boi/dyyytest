// ============================================================================
//  DIInlineChoiceMeta.mm
//  Subsystem : DI / Settings
//  Hierarchy : DIInlineChoiceMeta : NSObject
//  Layout    : Binary Class @ 0x8892d8 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 7 methods, 45 helper/hook funcs
//  Pref Keys : DYInsMediaSaveGlass, DYInsMediaSaveGlassClear, DYInsNumberUnitStyle, DYInsPromptInsSolid, DYInsPromptMaterialMode, DYInsTouchVisualizerEnabled, DYInsTouchVisualizerImage
//  Class Refs: AWEElementStackView, DAIVideoExtractor, DIDuoDockLiveAdjustVC, DIXPassthroughWindow, DKPromptContent, DKPromptCoordinator, NSAttributedString, NSCharacterSet (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4ad024..0x4ad11c] // Refs: DAIVideoExtractor, DIDuoDockLiveAdjustVC, DIXPassthroughWindow, UIColor
DYVal hook_or_fn_0x4ad024(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x4412bc(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4aba2c(arg0[0x20], arg1, arg2, arg3);
    if (!g_data_0x890ed8) goto label_0x4ad05c;
    return r2;
    r3 = [DAIVideoExtractor activeKeyWindow];
    r4 = [(id)r3 windowScene];
    if (!r4) goto label_0x4ad098;
    r5 = [[DIXPassthroughWindow alloc] initWithWindowScene:r4];
    goto label_0x4ad0b4;
    r6 = UIScreen.mainScreen;
    r7 = [(id)r6 bounds];
    r8 = [(id)r5 initWithFrame:CGRectMake(1.5, d1, d2, d3)];
    r9 = [UIColor clearColor];
    r10 = [(id)r8 setBackgroundColor:r9];
    r11 = [(id)r8 setWindowLevel:r9];
    r12 = [DIDuoDockLiveAdjustVC new];
    r13 = [(id)r8 setRootViewController:r12];
    g_data_0x890ed8 = r8;
    r14 = [(id)r8 setHidden:0];
    return r3;

label_0x4ad05c: ;
label_0x4ad098: ;
label_0x4ad0b4: ;
    return (DYVal)DYVal();
}

// [0x4ad11c..0x4ad214]
DYVal hook_or_fn_0x4ad11c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = hook_or_fn_0x4a2440(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4ad198;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x4ad198;
    r3 = [(id)r1 view];
    r4 = DY_SDK_CALL(objc_getAssociatedObject, r3, 0x88bf3d, arg2, arg3);
    if (!r4) goto label_0x4ad198;
    r5 = [(id)r4 isDigged];
    *arg0 = r5;
    r6 = [(id)r4 isCollected];
    *arg1 = r6;
    goto label_0x4ad204;

label_0x4ad198: ;
    r7 = hook_or_fn_0x3cc308();
    if (!r7) goto label_0x4ad1b0;
    goto label_0x4ad1bc;
    if (!*0x890eb8) goto label_0x4ad204;

label_0x4ad1bc: ;
    r8 = hook_or_fn_0x494254(*0x890eb8, @"userDigged");
    r9 = [(id)r8 boolValue];
    *arg0 = r9;
    r10 = hook_or_fn_0x494254(*0x890eb8, @"userCollected");
    r11 = [(id)r10 boolValue];
    *arg1 = r11;
    return r1;

label_0x4ad1b0: ;
label_0x4ad204: ;
    return (DYVal)DYVal();
}

// [0x4ad214..0x4ad400] // Refs: NSMutableArray
DYVal hook_or_fn_0x4ad214(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x4ad3e8;
    r2 = hook_or_fn_0x4a2440(r1, v30, arg2, arg3);
    if (!r2) goto label_0x4ad3e4;
    r3 = [(id)r2 isViewLoaded];
    if (!r3) goto label_0x4ad3e4;
    r4 = [(id)r2 view];
    r5 = DY_SDK_CALL(objc_getAssociatedObject, r4, 0x88bf3d, arg2, arg3);
    if (!r5) goto label_0x4ad2d8;
    r6 = [(id)arg0 isEqualToString:@"like"];
    if (!r6) goto label_0x4ad298;
    r7 = [(id)r5 handleLikeTap];
    goto label_0x4ad3e0;
    r8 = [(id)arg0 isEqualToString:@"comment"];
    if (!r8) goto label_0x4ad2b0;
    r9 = [(id)r5 handleCommentTap];
    goto label_0x4ad3e0;
    r10 = [(id)arg0 isEqualToString:@"fav"];
    if (!r10) goto label_0x4ad2c4;
    r11 = [(id)r5 handleFavTap];
    goto label_0x4ad3e0;
    r12 = [(id)arg0 isEqualToString:@"share"];
    if (!r12) goto label_0x4ad2d8;
    r13 = [(id)r5 handleShareTap];
    goto label_0x4ad3e0;
    r14 = [(id)arg0 isEqualToString:@"comment"];
    if (!(r14 & 1)) goto label_0x4ad2ec;
    goto label_0x4ad30c;
    r15 = [(id)arg0 isEqualToString:@"fav"];
    if (!(r15 & 1)) goto label_0x4ad2fc;
    goto label_0x4ad30c;
    r16 = [(id)arg0 isEqualToString:@"share"];
    r17 = [NSMutableArray array];
    r18 = [(id)r2 view];
    r19 = hook_or_fn_0x49462c(r18, @"AWEFeedVideoButton", 0, r17);
    r20 = [(id)r17 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r20) goto label_0x4ad388;

label_0x4ad354: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4ad364;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r17);
    r22 = hook_or_fn_0x4946e4((*v8)[0], 0);
    if (r22 == ((r16 != 0) ? 3 : 0)) goto label_0x4ad390;
    if ((0 + 1) < r20) goto label_0x4ad358;
    r23 = [(id)r17 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r23) goto label_0x4ad354;

label_0x4ad388: ;
    goto label_0x4ad394;
    r24 = hook_or_fn_0x3cc308(r17);
    if (!r24) goto label_0x4ad3b8;
    goto label_0x4ad3c0;
    r25 = hook_or_fn_0x4a295c(0, ((r16 != 0) ? 3 : 0), r2, *0x890eb8);
    if ((*stack_chk_guard) != v8) goto label_0x4ad3fc;
    return arg0;

label_0x4ad3fc: ;

label_0x4ad298: ;
label_0x4ad2b0: ;
label_0x4ad2c4: ;
label_0x4ad2d8: ;
label_0x4ad2ec: ;
label_0x4ad2fc: ;
label_0x4ad30c: ;
label_0x4ad358: ;
label_0x4ad364: ;
label_0x4ad390: ;
label_0x4ad394: ;
label_0x4ad3b8: ;
label_0x4ad3c0: ;
label_0x4ad3e0: ;
label_0x4ad3e4: ;
label_0x4ad3e8: ;
    return (DYVal)DYVal();
}

// [0x4ad400..0x4ad484] // Refs: UIView
DYVal hook_or_fn_0x4ad400(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v0, v4;
    if (g_data_0x88bf3c == arg0[0x20]) goto label_0x4ad480;
    g_data_0x88bf3c = arg0[0x20];
    r1 = [UIView animateWithDuration:&local_0x8 animations:__global_block_0x4ad5c4 completion:v4];

label_0x4ad480: ;
    return v0;
}

// [0x4ad484..0x4ad5c4]
DYVal hook_or_fn_0x4ad484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    r1 = [(id)g_data_0x890ee0 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x4ad55c;

label_0x4ad4cc: ;
    if ((*v8) == g_data_0x890000) goto label_0x4ad4dc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if (!(*v8)[0]) goto label_0x4ad548;
    r4 = [(*v8)[0] isViewLoaded];
    if (!r4) goto label_0x4ad548;
    r5 = [(*v8)[0] view];
    r6 = DY_SDK_CALL(objc_getAssociatedObject, r5, 0x88bf3d);
    if (!r6) goto label_0x4ad544;
    if ((arg0[0x20] & 1)) goto label_0x4ad540;
    if ((g_data_0x88bec7 & 1)) goto label_0x4ad540;
    r7 = [(id)r6 setHidden:0];
    r8 = [(id)r6 setAlpha:1];
    if ((0 + 1) < r2) goto label_0x4ad4d0;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x4ad4cc;
    if (!g_data_0x890ec0) goto label_0x4ad5b0;
    if ((arg0[0x20] & 1)) goto label_0x4ad59c;
    r10 = [(id)g_data_0x890ec0 window];
    r11 = hook_or_fn_0x48898c(r10, 0x88bf3d, &local_0x0, &local_0x48);
    if ((r11 & 1)) goto label_0x4ad59c;
    r12 = [(id)g_data_0x890ec0 setHidden:0];

label_0x4ad59c: ;
    r13 = [(id)v0 setAlpha:1];
    if ((*stack_chk_guard) != arg0[0x20]) goto label_0x4ad5c0;
    return r13;

label_0x4ad5c0: ;

label_0x4ad4d0: ;
label_0x4ad4dc: ;
label_0x4ad540: ;
label_0x4ad544: ;
label_0x4ad548: ;
label_0x4ad55c: ;
label_0x4ad5b0: ;
    return (DYVal)DYVal();
}

// [0x4ad5c4..0x4ad6cc] // GlobalBlock struct @ 0x74f290
DYVal __global_block_invoke_0x4ad5c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!(g_data_0x88bf3c & 1)) goto label_0x4ad6ac;
    r1 = [(id)g_data_0x890ee0 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x4ad678;

label_0x4ad614: ;
    if ((*v8) == g_data_0x890000) goto label_0x4ad624;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    if (!(*v8)[0]) goto label_0x4ad664;
    r4 = [(*v8)[0] isViewLoaded];
    if (!r4) goto label_0x4ad664;
    r5 = [(*v8)[0] view];
    r6 = DY_SDK_CALL(objc_getAssociatedObject, r5, 0x88bf3d);
    if (!r6) goto label_0x4ad660;
    r7 = [(id)r6 setHidden:1];
    if ((0 + 1) < r2) goto label_0x4ad618;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x4ad614;
    if (!g_data_0x890ec0) goto label_0x4ad69c;
    r9 = [(id)g_data_0x890ec0 setHidden:1];
    if (g_data_0x88bf3e != 1) goto label_0x4ad69c;
    r10 = [(id)g_data_0x890ed0 stopDeviceMotionUpdates];
    g_data_0x88bf3e = 0;
    if ((*stack_chk_guard) != 0x890000) goto label_0x4ad6c8;
    return r10;
    if ((*stack_chk_guard) != 0x890000) goto label_0x4ad6c8;
    return hook_or_fn_0x4886a4(v30, 0x88bf3d, 1, &local_0x48);

label_0x4ad6c8: ;

label_0x4ad618: ;
label_0x4ad624: ;
label_0x4ad660: ;
label_0x4ad664: ;
label_0x4ad678: ;
label_0x4ad69c: ;
label_0x4ad6ac: ;
    return (DYVal)DYVal();
}

// [0x4ad768..0x4ad884] // Refs: NSString
DYVal hook_or_fn_0x4ad768(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v8;
    r1 = hook_or_fn_0x4adc68(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x4ad854;
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x4ad854;
    r4 = [(id)arg2 length];
    if (!r4) goto label_0x4ad854;
    r5 = [(id)arg2 length];
    if (r5 hi 48) goto label_0x4ad854;
    r6 = [(id)arg2 rangeOfString:@"万"];
    if (r6 != 9223372036854775807) goto label_0x4ad7dc;
    if (r1 != 2) goto label_0x4ad7e4;
    r7 = [(id)arg2 rangeOfString:@"亿"];
    goto label_0x4ad7e8;

label_0x4ad7dc: ;
    goto label_0x4ad82c;

label_0x4ad7e4: ;

label_0x4ad7e8: ;
    if (r1 != 2) goto label_0x4ad824;
    if ((0 & 1)) goto label_0x4ad824;
    r8 = [(id)arg2 length];
    if (r8 < 4) goto label_0x4ad820;
    r9 = [(id)arg2 length];
    if (r9 hi 7) goto label_0x4ad820;
    r10 = hook_or_fn_0x4adca8(arg0, 0);
    goto label_0x4ad824;

label_0x4ad820: ;

label_0x4ad824: ;
    if (!(v8 & 1)) goto label_0x4ad854;
    r11 = hook_or_fn_0x4adf08(arg2, r1);
    if (!r11) goto label_0x4ad850;
    r12 = [(id)r11 isEqualToString:arg2];
    if (!(r12 & 1)) goto label_0x4ad86c;

label_0x4ad854: ;
    return (g_data_0x890fc0)(arg0, arg1, arg2);

label_0x4ad860: ;
    return arg2;

label_0x4ad86c: ;
    r13 = (g_data_0x890fc0)(arg0, arg1, r11);
    goto label_0x4ad860;

label_0x4ad82c: ;
label_0x4ad850: ;
    return (DYVal)DYVal();
}

// [0x4ad884..0x4adc68] // Refs: NSAttributedString, NSString
DYVal hook_or_fn_0x4ad884(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x50, local_0x90;
    DYVal stack_chk_guard, v0, v1, v30, v8;
    r1 = hook_or_fn_0x4adc68(arg2, arg1, arg2, v30);
    if (!r1) goto label_0x4ad9d4;
    r2 = [NSAttributedString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r2, arg2, v30);
    if (!(r3 & 1)) goto label_0x4ad9d4;
    r4 = [(id)arg2 length];
    if (!r4) goto label_0x4ad9d4;
    r5 = [(id)arg2 length];
    if (r5 hi 64) goto label_0x4ad9d4;
    r6 = [(id)arg2 string];
    r7 = [(id)r6 rangeOfString:@"万"];
    if (r7 != 9223372036854775807) goto label_0x4ad924;
    if (r1 != 2) goto label_0x4ad92c;
    r8 = [(id)r6 rangeOfString:@"亿"];
    goto label_0x4ad930;

label_0x4ad924: ;
    goto label_0x4ad974;

label_0x4ad92c: ;

label_0x4ad930: ;
    if (r1 != 2) goto label_0x4ad96c;
    if ((0 & 1)) goto label_0x4ad96c;
    r9 = [(id)r6 length];
    if (r9 < 4) goto label_0x4ad968;
    r10 = [(id)r6 length];
    if (r10 hi 7) goto label_0x4ad968;
    r11 = hook_or_fn_0x4adca8(arg0);
    goto label_0x4ad96c;

label_0x4ad968: ;

label_0x4ad96c: ;
    if (!(v8 & 1)) goto label_0x4ad9d0;
    r12 = [NSAttributedString class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r12);
    if (!(r13 & 1)) goto label_0x4ad99c;
    r14 = [(id)arg2 length];
    if (!r14) goto label_0x4ad99c;
    r15 = [(id)arg2 length];
    if (r15 < 0x41) goto label_0x4ada04;
    if (arg2 == arg2) goto label_0x4ad9cc;
    return (g_data_0x890fc8)(arg0, arg1, arg2);
    goto label_0x4ad9e4;

label_0x4ad9d4: ;
    return (g_data_0x890fc8)(arg0, arg1, arg2);
    if ((*stack_chk_guard) != g_data_0x890fc8) goto label_0x4adc64;
    return v30;

label_0x4ada04: ;
    r16 = [(id)arg2 string];
    r17 = hook_or_fn_0x4adf08(r16, r1, 0);
    if (!r17) goto label_0x4ada38;
    r18 = [(id)r17 isEqualToString:r16];
    if (!r18) goto label_0x4ada44;
    goto label_0x4adc40;

label_0x4ada44: ;
    if (g_data_0x890fe8 != -1) goto label_0x4adc4c;

label_0x4ada54: ;
    if (!g_data_0x890fe0) goto label_0x4ada84;
    r19 = [(id)r16 length];
    r20 = [(id)g_data_0x890fe0 matchesInString:r16 options:0 range:0];
    goto label_0x4ada88;

label_0x4ada84: ;
    r21 = [(id)arg2 mutableCopy];
    r22 = [0 count];
    if (!r22) goto label_0x4adc28;
    r23 = [0 reverseObjectEnumerator];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r24) goto label_0x4adc10;

label_0x4adae4: ;

label_0x4adae8: ;
    if ((*v8) == (*v8)) goto label_0x4adaf8;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x4adaf8: ;
    r26 = [v8[0] rangeAtIndex:1];
    r27 = [(id)r16 substringWithRange:r26];
    r28 = [v8[0] rangeAtIndex:2];
    r29 = [(id)r16 substringWithRange:r28];
    r30 = [v8[0] rangeAtIndex:3];
    r31 = [(id)r16 substringWithRange:r30];
    if (r1 == 2) goto label_0x4adb98;
    if (r1 != 1) goto label_0x4adbec;
    r32 = [(id)r29 isEqualToString:@"万"];
    if (!r32) goto label_0x4adbec;
    r33 = [NSString stringWithFormat:@"%@W%@"];
    goto label_0x4adbc8;
    r34 = [(id)r27 doubleValue];
    r35 = [(id)r29 isEqualToString:@"亿"];
    r36 = hook_or_fn_0x4ae2d8(r31, @"亿", v1);

label_0x4adbc8: ;
    if (!v0) goto label_0x4adbec;
    r37 = [v8[0] range];
    r38 = [(id)r37 replaceCharactersInRange:r37 withString:v1];
    if ((0 + 1) < r24) goto label_0x4adae8;
    r39 = [(id)r23 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r39) goto label_0x4adae4;
    goto label_0x4adc3c;
    r40 = [(id)v0 length];
    r41 = [(id)v0 replaceCharactersInRange:0 withString:r40];
    goto label_0x4ad9a4;

label_0x4adc4c: ;
    r42 = DY_SDK_CALL(dispatch_once, 0x890fe8, __global_block_0x4ae4a4);
    goto label_0x4ada54;

label_0x4adc64: ;

label_0x4ad974: ;
label_0x4ad99c: ;
label_0x4ad9a4: ;
label_0x4ad9cc: ;
label_0x4ad9d0: ;
label_0x4ad9e4: ;
label_0x4ada38: ;
label_0x4ada88: ;
label_0x4adb98: ;
label_0x4adbec: ;
label_0x4adc10: ;
label_0x4adc28: ;
label_0x4adc3c: ;
label_0x4adc40: ;
    return (DYVal)DYVal();
}

// [0x4adc68..0x4adca8] // Keys: DYInsNumberUnitStyle | Refs: NSUserDefaults
DYVal hook_or_fn_0x4adc68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 integerForKey:@"DYInsNumberUnitStyle"];
    return ((r2 < 3) ? r2 : 0);
}

// [0x4adca8..0x4adf08] // Refs: UICollectionViewCell, UITableViewCell
DYVal hook_or_fn_0x4adca8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v30;
    if (!arg0) goto label_0x4aded8;
    if (!arg0) goto label_0x4aded8;
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, v30, arg2, arg3);
    r3 = [(id)r2 hasPrefix:@"DI"];
    if (!r3) goto label_0x4add64;
    r4 = [(id)r2 containsString:@"InsFeed"];
    if ((r4 & 1)) goto label_0x4add64;
    r5 = [(id)r2 containsString:@"HomePost"];
    if ((r5 & 1)) goto label_0x4add64;
    r6 = [(id)r2 containsString:@"XStyle"];
    if (!r6) goto label_0x4adf00;
    r7 = [(id)r2 containsString:@"FeedVideoButton"];
    if ((r7 & 1)) goto label_0x4adec4;
    r8 = [(id)r2 containsString:@"PlayInteraction"];
    if ((r8 & 1)) goto label_0x4adec4;
    r9 = [(id)r2 containsString:@"ProfileHeader"];
    if ((r9 & 1)) goto label_0x4adec4;
    r10 = [(id)r2 containsString:@"UserDetail"];
    if ((r10 & 1)) goto label_0x4adec4;
    r11 = [(id)r2 containsString:@"TKKSProfile"];
    if ((r11 & 1)) goto label_0x4adec4;
    r12 = [(id)r2 containsString:@"TKKSUserDetail"];
    if ((r12 & 1)) goto label_0x4adec4;
    r13 = [(id)r2 containsString:@"Stats"];
    if ((r13 & 1)) goto label_0x4adec4;
    r14 = [(id)r2 containsString:@"Count"];
    if ((r14 & 1)) goto label_0x4adec4;
    r15 = [(id)r2 containsString:@"Digg"];
    if ((r15 & 1)) goto label_0x4adec4;
    r16 = [(id)r2 containsString:@"Like"];
    if ((r16 & 1)) goto label_0x4adec4;
    r17 = [(id)r2 containsString:@"Favorite"];
    if ((r17 & 1)) goto label_0x4adec4;
    r18 = [(id)r2 containsString:@"Comment"];
    if ((r18 & 1)) goto label_0x4adec4;
    r19 = [(id)r2 containsString:@"Share"];
    if ((r19 & 1)) goto label_0x4adec4;
    r20 = [(id)r2 containsString:@"Follower"];
    if ((r20 & 1)) goto label_0x4adec4;
    r21 = [(id)r2 containsString:@"Fans"];
    if ((r21 & 1)) goto label_0x4adec4;
    r22 = [(id)r2 containsString:@"AwemeWork"];
    if ((r22 & 1)) goto label_0x4adec4;
    r23 = [UITableViewCell class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r23, @"AwemeWork", arg3);
    if ((r24 & 1)) goto label_0x4adeec;
    r25 = [UICollectionViewCell class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r25, @"AwemeWork", arg3);
    if ((r26 & 1)) goto label_0x4adef4;
    r27 = [(id)arg0 superview];
    if (!r27) goto label_0x4aded8;
    goto label_0x4add0c;

label_0x4adec4: ;
    if (!0) goto label_0x4adedc;

label_0x4aded8: ;
    return arg0;

label_0x4adeec: ;
    goto label_0x4adecc;
    goto label_0x4aded8;
    goto label_0x4adecc;

label_0x4add0c: ;
label_0x4add64: ;
label_0x4adecc: ;
label_0x4adedc: ;
label_0x4adef4: ;
label_0x4adf00: ;
    return (DYVal)DYVal();
}

// [0x4adf08..0x4ae2d8] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x4adf08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v0, v2, v3, v30, v8;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x4adf4c;
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x4adf4c;
    r4 = [(id)arg0 length];
    if (r4 < 49) goto label_0x4adf78;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4ae2d4;
    return arg0;
    r5 = [(id)arg0 rangeOfString:@"万"];
    if (arg1 != 2) goto label_0x4adfa0;
    r6 = [(id)arg0 rangeOfString:@"亿"];
    goto label_0x4adfa4;

label_0x4adfa0: ;

label_0x4adfa4: ;
    if (r5 != 9223372036854775807) goto label_0x4ae034;
    if ((v8 & 1)) goto label_0x4ae034;
    if (arg1 != 2) goto label_0x4adf4c;
    if (!(arg2 & 1)) goto label_0x4adf4c;
    r7 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r8 = [(id)arg0 stringByTrimmingCharactersInSet:r7];
    r9 = [(id)r8 length];
    if (r9 < 4) goto label_0x4ae200;
    r10 = [(id)r8 length];
    if (r10 >= 8) goto label_0x4ae200;
    r11 = [(id)r8 hasSuffix:@"+"];
    if (!(r11 & 1)) goto label_0x4ae210;
    r12 = [(id)r8 length];
    r13 = [(id)r8 substringToIndex:(r12 - 1)];
    goto label_0x4ae218;

label_0x4ae034: ;
    if (g_data_0x890fd8 != -1) goto label_0x4ae2bc;

label_0x4ae044: ;
    if (!g_data_0x890fd0) goto label_0x4adf4c;
    r14 = [(id)arg0 length];
    r15 = [(id)g_data_0x890fd0 matchesInString:arg0 options:0 range:0];
    r16 = [(id)r15 count];
    if (!r16) goto label_0x4ae200;
    r17 = [(id)arg0 mutableCopy];
    r18 = [(id)r15 reverseObjectEnumerator];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r19) goto label_0x4ae1f4;

label_0x4ae0b8: ;
    if ((*v8) == g_data_0x890000) goto label_0x4ae0c8;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);
    r21 = [(*v8)[0] rangeAtIndex:1];
    r22 = [(id)arg0 substringWithRange:r21];
    r23 = [(*v8)[0] rangeAtIndex:2];
    r24 = [(id)arg0 substringWithRange:r23];
    r25 = [(*v8)[0] rangeAtIndex:3];
    r26 = [(id)arg0 substringWithRange:r25];
    if (arg1 != 1) goto label_0x4ae16c;
    r27 = [(id)r24 isEqualToString:@"万"];
    if (!r27) goto label_0x4ae1d0;
    r28 = [(*v8)[0] range];
    r29 = [NSString stringWithFormat:@"%@W%@"];
    goto label_0x4ae1c0;

label_0x4ae16c: ;
    if (r28 != 2) goto label_0x4ae1d0;
    r30 = [(id)r22 doubleValue];
    r31 = [(id)r24 isEqualToString:@"亿"];
    r32 = [(id)r29 range];
    r33 = hook_or_fn_0x4ae2d8(r26, @"亿");

label_0x4ae1c0: ;
    r34 = [(id)v0 replaceCharactersInRange:v2 withString:v3];
    if ((0 + 1) < r19) goto label_0x4ae0bc;
    r35 = [(id)r18 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r35) goto label_0x4ae0b8;
    goto label_0x4ae208;
    goto label_0x4adf54;
    r36 = [(id)r15 length];
    if (r36 < 4) goto label_0x4ae2ac;
    r37 = [(id)r15 length];
    if (r37 hi 6) goto label_0x4ae2ac;
    r38 = [(id)r15 length];
    if (0 >= r38) goto label_0x4ae25c;
    r39 = [(id)r15 characterAtIndex:0];
    if ((r39 - 0x30) < 10) goto label_0x4ae234;
    goto label_0x4ae2ac;
    r40 = [(id)r15 longLongValue];
    if (r40 <= 0x3e7) goto label_0x4ae2ac;
    r41 = [(id)r15 length];
    if (!((((r40 - 0x834) == -0xc8) ? g_data_0x890000 : (0 + 1)) & 1)) goto label_0x4ae2ac;
    r42 = hook_or_fn_0x4ae2d8(((g_data_0x890000 != 0) ? r32 : @""), 0, &local_0x70);
    goto label_0x4ae2b4;
    goto label_0x4ae208;

label_0x4ae2bc: ;
    r43 = DY_SDK_CALL(dispatch_once, 0x890fd8, __global_block_0x4ae4e4);
    goto label_0x4ae044;

label_0x4ae2d4: ;

label_0x4adf4c: ;
label_0x4adf54: ;
label_0x4adf78: ;
label_0x4ae0bc: ;
label_0x4ae0c8: ;
label_0x4ae1d0: ;
label_0x4ae1f4: ;
label_0x4ae200: ;
label_0x4ae208: ;
label_0x4ae210: ;
label_0x4ae218: ;
label_0x4ae234: ;
label_0x4ae25c: ;
label_0x4ae2ac: ;
label_0x4ae2b4: ;
    return (DYVal)DYVal();
}

// [0x4ae2d8..0x4ae4a4] // Refs: NSString
DYVal hook_or_fn_0x4ae2d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v2;
    double d1 = 0.0, d8 = 0.0;
    if (d8 >= 1e+09) goto label_0x4ae348;
    if (d8 >= 1e+06) goto label_0x4ae390;
    if (d8 >= 1000) goto label_0x4ae3ec;
    goto label_0x4ae46c;

label_0x4ae348: ;
    if (10 <= 0.05) goto label_0x4ae3d8;
    goto label_0x4ae46c;

label_0x4ae390: ;
    if (10 <= 0.05) goto label_0x4ae448;
    goto label_0x4ae46c;

label_0x4ae3d8: ;
    goto label_0x4ae46c;

label_0x4ae3ec: ;
    if (((d8 / d1) / 10) >= d1) goto label_0x4ae45c;
    if (((d8 / d1) / 10) >= 100) goto label_0x4ae430;
    if (100 <= 0.05) goto label_0x4ae48c;
    goto label_0x4ae46c;

label_0x4ae448: ;
    goto label_0x4ae46c;

label_0x4ae46c: ;
    r1 = [(id)v0 stringWithFormat:v2];
    return r1;
    goto label_0x4ae46c;

label_0x4ae430: ;
label_0x4ae45c: ;
label_0x4ae48c: ;
    return (DYVal)DYVal();
}

// [0x4ae4a4..0x4ae4e4] // GlobalBlock struct @ 0x74f9e8 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x4ae4a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSRegularExpression regularExpressionWithPattern:@"(\\d+(?:\\.\\d+)?)([万亿])(\\+?)" options:0 error:0];
    g_data_0x890fe0 = r1;
    return g_data_0x890fe0;
}

// [0x4ae4e4..0x4ae524] // GlobalBlock struct @ 0x74f9c8 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x4ae4e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSRegularExpression regularExpressionWithPattern:@"(\\d+(?:\\.\\d+)?)([万亿])(\\+?)" options:0 error:0];
    g_data_0x890fd0 = r1;
    return g_data_0x890fd0;
}

// [0x4ae524..0x4ae57c] // GlobalBlock struct @ 0x74f988 | Keys: DYInsNumberUnitStyle
DYVal __global_block_invoke_0x4ae524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsNumberUnitStyle", @"数字单位样式", @[@"原版", @"W 样式", @"K / M 样式"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4ae57c, @[@"原版", @"W 样式", @"K / M 样式"], arg3);
    return r1;
}

// [0x4ae57c..0x4ae5b8] // GlobalBlock struct @ 0x74f9a8 | Refs: NSNotificationCenter
DYVal __global_block_invoke_0x4ae57c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 postNotificationName:@"TKKSConfigDidChangeNotification" object:0];
    return r1;
}

// [0x4ae670..0x4ae774] // Keys: DYInsTouchVisualizerEnabled | Refs: NSUserDefaults, UIScreen
DYVal hook_or_fn_0x4ae670(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsTouchVisualizerEnabled"];
    g_data_0x88bf43 = r2;
    r3 = UIScreen.mainScreen;
    r4 = [(id)r3 isCaptured];
    g_data_0x88bf44 = r4;
    if (g_data_0x88bf43 != 1) goto label_0x4ae6f4;
    if ((g_data_0x88bf44 & 1)) goto label_0x4ae760;

label_0x4ae6f4: ;
    if (!g_data_0x890ff0) goto label_0x4ae754;
    r5 = [(id)g_data_0x890ff0 allValues];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r6) goto label_0x4ae748;

label_0x4ae71c: ;
    if ((*v8) == (*v8)) goto label_0x4ae72c;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [(*v8)[0] removeFromSuperview];
    if ((0 + 1) < r6) goto label_0x4ae720;
    r9 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x4ae71c;
    r10 = [(id)g_data_0x890ff0 removeAllObjects];

label_0x4ae754: ;
    r11 = [(id)g_data_0x890ff8 removeAllObjects];
    if ((*stack_chk_guard) != 0x890000) goto label_0x4ae770;
    return r11;

label_0x4ae770: ;

label_0x4ae720: ;
label_0x4ae72c: ;
label_0x4ae748: ;
label_0x4ae760: ;
    return (DYVal)DYVal();
}

// [0x4ae774..0x4ae79c]
DYVal hook_or_fn_0x4ae774(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bd08 != -1) goto label_0x4ae788;
    return arg0;

label_0x4ae788: ;
    return DY_SDK_CALL(dispatch_once, 0x88bd08, __global_block_0x4ae9a4);
}

// [0x4ae79c..0x4ae80c] // GlobalBlock struct @ 0x74fa88 | Keys: DYInsTouchVisualizerImage
DYVal __global_block_invoke_0x4ae79c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4accec(@"touch_visualizer_dot", arg1, arg2, arg3);
    r2 = hook_or_fn_0x4c2740(@"DYInsTouchVisualizerImage", @"自定义触摸图片", ((r1 != 0) ? @"已自定义 · 长按清除" : @"默认红点"), __global_block_0x4ae888);
    r3 = hook_or_fn_0x4c30f0(r2, __global_block_0x4ae80c, ((r1 != 0) ? @"已自定义 · 长按清除" : @"默认红点"), __global_block_0x4ae888);
    return r2;
}

// [0x4ae80c..0x4ae888] // GlobalBlock struct @ 0x74fb08 | Refs: DKPromptContent
DYVal __global_block_invoke_0x4ae80c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = hook_or_fn_0x4accec(@"touch_visualizer_dot", arg1, arg2, arg3);
    if (!r1) goto label_0x4ae880;
    r2 = hook_or_fn_0x4acdc0(@"touch_visualizer_dot", arg1, arg2, arg3);
    r3 = hook_or_fn_0x4b5278(r2, arg1, arg2, arg3);
    r4 = [DKPromptContent new];
    r5 = [(id)r4 setTitle:@"已清除自定义触摸图片"];
    r6 = [(id)r4 setSubtitle:@"已恢复默认红色触摸点"];
    r7 = [(id)r4 setTone:2];
    r8 = hook_or_fn_0x02e570(r4, 0, @"dyins.touch.img", arg3);
    return r4;

label_0x4ae880: ;
    return v0;
}

// [0x4ae888..0x4ae8a0] // GlobalBlock struct @ 0x74faa8
DYVal __global_block_invoke_0x4ae888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4acd28(arg2, @"touch_visualizer_dot", __global_block_0x4ae8a0, arg3);
}

// [0x4ae8a0..0x4ae908] // GlobalBlock struct @ 0x74fae8 | Refs: DKPromptContent
DYVal __global_block_invoke_0x4ae8a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    if (!arg1) goto label_0x4ae904;
    r1 = hook_or_fn_0x4b5278(arg0, arg1, arg2, arg3);
    r2 = [DKPromptContent new];
    r3 = [(id)r2 setTitle:@"已设置自定义触摸图片"];
    r4 = [(id)r2 setSubtitle:@"长按此项可清除"];
    r5 = [(id)r2 setTone:2];
    r6 = hook_or_fn_0x02e570(r2, 0, @"dyins.touch.img", arg3);
    return r2;

label_0x4ae904: ;
    return v0;
}

// [0x4ae908..0x4ae960] // GlobalBlock struct @ 0x74fa48 | Keys: DYInsTouchVisualizerEnabled
DYVal __global_block_invoke_0x4ae908(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsTouchVisualizerEnabled", @"开启触摸录制", @"开启后仅在系统录屏时自动显示触摸点与滑动轨迹，平时隐藏不干扰。", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x4ae960, @"开启后仅在系统录屏时自动显示触摸点与滑动轨迹，平时隐藏不干扰。", arg3);
    return r1;
}

// [0x4ae960..0x4ae980] // GlobalBlock struct @ 0x74fa68
DYVal __global_block_invoke_0x4ae960(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4ae670(arg0, arg1, arg2, arg3);
    if (g_data_0x88bf43 != 1) goto label_0x4ae978;
    r2 = hook_or_fn_0x4ae774(r1, arg1, arg2, arg3);

label_0x4ae978: ;
    return hook_or_fn_0x4b5278();
}

// [0x4ae980..0x4ae9a4] // GlobalBlock struct @ 0x74fa28
DYVal __global_block_invoke_0x4ae980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x4ae670(arg0, arg1, arg2, arg3);
    if (g_data_0x88bf43 != 1) goto label_0x4ae99c;
    return hook_or_fn_0x4ae774(r1, arg1, arg2, arg3);

label_0x4ae99c: ;
    return v0;
}

// [0x4ae9a4..0x4ae9e8] // GlobalBlock struct @ 0x74fb28 | Refs: UIWindow
DYVal __global_block_invoke_0x4ae9a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DY_SDK_CALL(class_getSuperclass, DY_SDK_CALL(objc_getClass, "UIWindow"), arg1, arg2, arg3);
    return DYins_GatedHookMethod("DITouchVisualizer", DY_SDK_CALL(objc_getClass, "UIWindow"), @selector(sendEvent:), &hook_or_fn_0x4ae9e8);
}

// [0x4ae9e8..0x4aefb4] // Refs: NSMutableDictionary, NSValue, UIColor, UIImageView
DYVal hook_or_fn_0x4ae9e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x120, local_0x40, local_0x68, local_0x90, local_0xd0, local_0xf8;
    DYVal stack_chk_guard, v0, v2, v3, v30, v4, v5, v6, v8;
    double d0 = 0.0, d11 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = (g_data_0x891008)(arg0, arg1, arg2, v30);
    if (g_data_0x88bf43 != 1) goto label_0x4aef98;
    if (!(g_data_0x88bf44 & 1)) goto label_0x4aef98;
    r2 = [(id)arg2 type];
    if (r2) goto label_0x4aef98;
    if (g_data_0x890ff0) goto label_0x4aea70;
    r3 = [NSMutableDictionary dictionary];
    g_data_0x890ff0 = r3;

label_0x4aea70: ;
    if (g_data_0x890ff8) goto label_0x4aea9c;
    r4 = [NSMutableDictionary dictionary];
    g_data_0x890ff8 = r4;

label_0x4aea9c: ;
    r5 = hook_or_fn_0x492c50(@"touch_visualizer_dot");
    r6 = [(id)arg2 touchesForWindow:arg0];
    if (!r6) goto label_0x4aeadc;
    goto label_0x4aeaf0;

label_0x4aeadc: ;
    r7 = [(id)arg2 allTouches];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x90 objects:&local_0x120 count:16];
    if (!r8) goto label_0x4aef88;

label_0x4aeb80: ;
    if ((*v8) == (*v8)) goto label_0x4aeb90;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x4aeb90: ;
    r10 = [NSValue valueWithPointer:v8[0]];
    r11 = [v8[0] locationInView:arg0];
    r12 = [(id)g_data_0x890ff0 objectForKeyedSubscript:r10];
    r13 = [v8[0] phase];
    if ((r13 - 1) < 2) goto label_0x4aec78;
    if ((r13 - 3) >= 2) goto label_0x4aedb0;
    if (!r12) goto label_0x4aef68;
    r14 = [(id)g_data_0x890ff0 removeObjectForKey:r10];
    r15 = [(id)g_data_0x890ff8 removeObjectForKey:r10];
    r16 = [UIView animateWithDuration:0x20000 delay:&local_0x68 options:&local_0x40 animations:v5 completion:v6];
    goto label_0x4aef64;

label_0x4aec78: ;
    if (!r12) goto label_0x4aee14;
    r17 = [(id)r12 superview];
    if (r17 == arg0) goto label_0x4aec9c;
    r18 = [(id)arg0 addSubview:r12];
    r19 = [(id)arg0 bringSubviewToFront:r12];
    r20 = [(id)r12 setCenter:r12];
    r21 = [(id)g_data_0x890ff8 objectForKeyedSubscript:r10];
    if (!r21) goto label_0x4aecdc;
    r22 = [(id)r21 CGPointValue];
    r23 = DY_SDK_CALL(hypot, r22, r10);
    if ((d11 - d0) < d14) goto label_0x4aef64;
    if (!arg0) goto label_0x4aef30;
    r24 = [[UIView alloc] initWithFrame:CGRectMake((d11 - d0), 0.5, d2, d3)];
    r25 = [(id)r24 setUserInteractionEnabled:0];
    r26 = [(id)r24 layer];
    r27 = [(id)r26 setZPosition:0];
    if (!r5) goto label_0x4aee68;
    r28 = [(id)r24 bounds];
    r29 = [[UIImageView alloc] initWithFrame:CGRectMake((d11 - d0), 0.5, d2, d3)];
    r30 = [(id)r5 imageWithRenderingMode:1];
    r31 = [(id)r29 setImage:r30];
    r32 = [(id)r29 setContentMode:1];
    r33 = [(id)r29 layer];
    r34 = [(id)r33 setCornerRadius:13];
    r35 = [(id)r29 setClipsToBounds:1];
    r36 = [(id)r29 setAlpha:13];
    r37 = [(id)r24 addSubview:r29];
    goto label_0x4aeeac;

label_0x4aedb0: ;
    if (v0) goto label_0x4aef68;
    if (!r12) goto label_0x4aedbc;
    r38 = [(id)r12 removeFromSuperview];
    r39 = hook_or_fn_0x4aefb4(arg0, r24);
    r40 = [(id)g_data_0x890ff0 setObject:r39 forKeyedSubscript:r10];
    r41 = [NSValue valueWithCGPoint:r39];
    r42 = [(id)g_data_0x890ff8 setObject:r41 forKeyedSubscript:r10];
    goto label_0x4aef64;
    r43 = hook_or_fn_0x4aefb4(arg0, r39, r41, r10);
    r44 = [(id)g_data_0x890ff0 setObject:r43 forKeyedSubscript:r10];
    r45 = [NSValue valueWithCGPoint:r43];
    r46 = [(id)g_data_0x890ff8 setObject:r45 forKeyedSubscript:r10];
    goto label_0x4aef64;

label_0x4aee68: ;
    r47 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r48 = [(id)r39 setBackgroundColor:r47];
    r49 = [(id)r39 layer];
    r50 = [(id)r49 setCornerRadius:8];
    r51 = [(id)arg0 addSubview:r39];
    r52 = [UIView animateWithDuration:0x20000 delay:&local_0xf8 options:&local_0xd0 animations:v5 completion:v6];
    r53 = [NSValue valueWithCGPoint:0x20000];
    r54 = [(id)g_data_0x890ff8 setObject:r53 forKeyedSubscript:r10];
    if ((0 + 1) < r8) goto label_0x4aeb84;
    r55 = [(id)r53 countByEnumeratingWithState:&local_0x90 objects:&local_0x120 count:16];
    if (r55) goto label_0x4aeb80;
    if ((*stack_chk_guard) != 0x890000) goto label_0x4aefb0;
    return arg2;

label_0x4aefb0: ;

label_0x4aeaf0: ;
label_0x4aeb84: ;
label_0x4aec9c: ;
label_0x4aecdc: ;
label_0x4aedbc: ;
label_0x4aee14: ;
label_0x4aeeac: ;
label_0x4aef30: ;
label_0x4aef64: ;
label_0x4aef68: ;
label_0x4aef88: ;
label_0x4aef98: ;
    return (DYVal)DYVal();
}

// [0x4aefb4..0x4af3dc] // Refs: UIColor, UIImageView, UIView
DYVal hook_or_fn_0x4aefb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x30, local_0x8, local_0x98;
    DYVal v2, v29, v3, v4, v5, v6;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [[UIView alloc] initWithFrame:CGRectMake(42, 0.5, d2, d3)];
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [(id)r1 layer];
    r4 = [(id)r3 setZPosition:0];
    if (!arg1) goto label_0x4af0a8;
    r5 = [(id)r1 bounds];
    r6 = [[UIImageView alloc] initWithFrame:CGRectMake(999999, 0.5, d2, d3)];
    r7 = [(id)arg1 imageWithRenderingMode:1];
    r8 = [(id)r6 setImage:r7];
    r9 = [(id)r6 setContentMode:1];
    r10 = [(id)r6 layer];
    r11 = [(id)r10 setCornerRadius:21];
    r12 = [(id)r6 setClipsToBounds:1];
    r13 = [(id)r1 addSubview:r6];
    goto label_0x4af34c;

label_0x4af0a8: ;
    r14 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r15 = [(id)r1 setBackgroundColor:r14];
    r16 = [(id)r1 layer];
    r17 = [(id)r16 setCornerRadius:17];
    r18 = [(id)r1 layer];
    r19 = [(id)r18 setBorderWidth:2];
    r20 = [UIColor colorWithRed:r14 green:v3 blue:v4 alpha:v5];
    r21 = [(id)r20 CGColor];
    r22 = [(id)r1 layer];
    r23 = [(id)r22 setBorderColor:r21];
    r24 = [[UIView alloc] initWithFrame:CGRectMake(12, 12, 10, 10)];
    r25 = [UIColor colorWithRed:r21 green:v3 blue:v4 alpha:v5];
    r26 = [(id)r24 setBackgroundColor:r25];
    r27 = [(id)r24 layer];
    r28 = [(id)r27 setCornerRadius:5];
    r29 = [(id)r24 setUserInteractionEnabled:0];
    r30 = [(id)r1 addSubview:r24];
    r31 = [[UIView alloc] initWithFrame:CGRectMake((d9 + -16), (d8 + -16), 32, 0.95)];
    r32 = [(id)r31 setUserInteractionEnabled:0];
    r33 = [UIColor clearColor];
    r34 = [(id)r31 setBackgroundColor:r33];
    r35 = [(id)r31 layer];
    r36 = [(id)r35 setCornerRadius:16];
    r37 = [(id)r31 layer];
    r38 = [(id)r37 setBorderWidth:2];
    r39 = [UIColor colorWithRed:r33 green:v3 blue:v4 alpha:v5];
    r40 = [(id)r39 CGColor];
    r41 = [(id)r31 layer];
    r42 = [(id)r41 setBorderColor:r40];
    r43 = [(id)r31 layer];
    r44 = [(id)r43 setZPosition:r40];
    r45 = [(id)arg0 addSubview:r31];
    r46 = [UIView animateWithDuration:0x20000 delay:(v29 - 0xa0) options:&local_0x98 animations:v5 completion:v6];

label_0x4af34c: ;
    r47 = [(id)arg0 addSubview:r1];
    r48 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, r1);
    r49 = [(id)r1 setTransform:&local_0x30];
    r50 = [UIView animateWithDuration:&local_0x30 delay:&local_0x8 options:0 animations:v5 completion:v6];
    return r1;
}

// [0x4af3dc..0x4af408]
DYVal hook_or_fn_0x4af3dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] setTransform:&local_0x0];
    return r3;
}

// [0x4af408..0x4af40c]
DYVal hook_or_fn_0x4af408(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x4af40c..0x4af438]
DYVal hook_or_fn_0x4af40c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] setTransform:&local_0x0];
    return r3;
}

// [0x4af438..0x4af43c]
DYVal hook_or_fn_0x4af438(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x4af43c..0x4af46c]
DYVal hook_or_fn_0x4af43c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setTransform:&local_0x0];
    r3 = [arg0[0x20] setAlpha:0.0];
    return r3;
}

// [0x4af46c..0x4af470]
DYVal hook_or_fn_0x4af46c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x4af470..0x4af48c]
DYVal hook_or_fn_0x4af470(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x4af4c0..0x4af594] // Keys: DYInsMediaSaveGlass, DYInsMediaSaveGlassClear, DYInsPromptInsSolid, DYInsPromptMaterialMode | Refs: NSUserDefaults
DYVal hook_or_fn_0x4af4c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsPromptMaterialMode"];
    if (r2) goto label_0x4af588;
    r3 = [(id)r1 boolForKey:@"DYInsMediaSaveGlass"];
    if (!r3) goto label_0x4af528;
    r4 = [(id)r1 boolForKey:@"DYInsMediaSaveGlassClear"];
    goto label_0x4af57c;

label_0x4af528: ;
    r5 = [(id)r1 boolForKey:@"DYInsPromptInsSolid"];
    if (!(r5 & 1)) goto label_0x4af540;
    goto label_0x4af57c;

label_0x4af540: ;
    r6 = hook_or_fn_0x02b0e4();
    if (!r6) goto label_0x4af578;
    r7 = [(id)r1 setBool:0 forKey:@"DYInsPromptInsSolid"];
    r8 = [(id)r1 setBool:1 forKey:@"DYInsMediaSaveGlass"];
    r9 = [(id)r1 setBool:1 forKey:@"DYInsMediaSaveGlassClear"];
    goto label_0x4af57c;

label_0x4af578: ;

label_0x4af57c: ;
    r10 = [(id)r1 setInteger:v2 forKey:@"DYInsPromptMaterialMode"];

label_0x4af588: ;
    return r1;
}

// [0x4af594..0x4af5fc] // GlobalBlock struct @ 0x74fb48 | Keys: DYInsPromptMaterialMode
DYVal __global_block_invoke_0x4af594(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x4af4c0(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4c37e0(@"DYInsPromptMaterialMode", @"提示弹窗材质", @[@"磨砂", @"纯色", @"标准", @"清透"], arg3);
    r3 = DKSettingsAttachOnChangeBlock(r2, __global_block_0x4af5fc, @[@"磨砂", @"纯色", @"标准", @"清透"], arg3);
    r4 = hook_or_fn_0x4c30b8(r3, __global_block_0x4af5fc, @[@"磨砂", @"纯色", @"标准", @"清透"], arg3);
    return r2;
}

// [0x4af5fc..0x4af6e4] // GlobalBlock struct @ 0x74fb68 | Keys: DYInsMediaSaveGlass, DYInsMediaSaveGlassClear, DYInsPromptInsSolid, DYInsPromptMaterialMode | Refs: DKPromptCoordinator, NSUserDefaults
DYVal __global_block_invoke_0x4af5fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 integerForKey:@"DYInsPromptMaterialMode"];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 setBool:(r2 == 1) forKey:@"DYInsPromptInsSolid"];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 setBool:(v8 == 2) forKey:@"DYInsMediaSaveGlass"];
    r7 = NSUserDefaults.standardUserDefaults;
    r8 = [(id)r7 setBool:(r2 == 3) forKey:@"DYInsMediaSaveGlassClear"];
    r9 = [DKPromptCoordinator shared];
    r10 = [(id)r9 refreshAppearance];
    return r9;
}

// [0x4af7c0..0x4af838]
DYVal hook_or_fn_0x4af7c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v2;
    double d8 = 0.0;
    if ((g_data_0x88bed3 & 1)) goto label_0x4af824;
    r1 = hook_or_fn_0x3e2820(arg0, arg1, arg2, arg3);
    if (d8 == 0.05) goto label_0x4af824;
    r2 = hook_or_fn_0x44d098(r1, arg1, arg2, arg3);
    if (0.05 <= 0.995) goto label_0x4af824;
    goto label_0x4af830;

label_0x4af824: ;

label_0x4af830: ;
    return (v2)();
}

// [0x4af838..0x4af90c]
DYVal hook_or_fn_0x4af838(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v30;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [(id)arg0 frame];
    r2 = (g_data_0x891020)(arg0, arg1, v30, arg3);
    r3 = [(id)arg0 superview];
    if (!r3) goto label_0x4af8e8;
    r4 = hook_or_fn_0x4afd34(arg0, arg1, v30, arg3);
    if (!r4) goto label_0x4af8e8;
    if (d0 <= 0.5) goto label_0x4af8c0;
    goto label_0x4af8d0;

label_0x4af8c0: ;
    if (d8 <= d9) goto label_0x4af8f4;

label_0x4af8d0: ;
    r5 = [(id)arg0 superview];
    r6 = hook_or_fn_0x006e90(r5);

label_0x4af8e8: ;
    return r5;

label_0x4af8f4: ;
    return v0;
}

// [0x4af90c..0x4af98c]
DYVal hook_or_fn_0x4af90c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = [(id)arg0 isHidden];
    return (g_data_0x891028)(arg0, arg1, arg2, arg3);
    if (arg2 == r1) goto label_0x4af984;
    r2 = [(id)arg0 superview];
    if (!r2) goto label_0x4af984;
    r3 = hook_or_fn_0x4afd34(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4af984;
    r4 = [(id)arg0 superview];
    r5 = hook_or_fn_0x006e90(r4, arg1, arg2, arg3);
    return r4;

label_0x4af984: ;
    return v0;
}

// [0x4af98c..0x4af9d8]
DYVal hook_or_fn_0x4af98c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x891030)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 window];
    if (!r2) goto label_0x4af9d0;
    return hook_or_fn_0x009cbc(arg0, arg1, arg2, arg3);

label_0x4af9d0: ;
    return v0;
}

// [0x4af9d8..0x4afcc8] // Refs: NSHashTable
DYVal hook_or_fn_0x4af9d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x4afa38;
    r2 = DY_SDK_CALL(object_getClass, r1, arg1, v30, arg3);
    r3 = DY_SDK_CALL(class_getName, r2, arg1, v30, arg3);
    if (!r3) goto label_0x4afa38;
    r4 = DY_SDK_CALL(strstr, r3, "PGHostedWindow", v30, arg3);
    if (!r4) goto label_0x4afc84;
    goto label_0x4afc98;
    if (!arg0) goto label_0x4afc2c;
    r5 = hook_or_fn_0x02c6b4(arg0, "PGHostedWindow", v30, arg3);
    if (!r5) goto label_0x4afc2c;
    if (g_data_0x891bb8) goto label_0x4afa90;
    r6 = [NSHashTable weakObjectsHashTable];
    g_data_0x891bb8 = r6;
    r7 = [(id)g_data_0x891bb8 addObject:arg0];
    r8 = [(id)arg0 arrangedSubviews];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r9) goto label_0x4afc24;

label_0x4afadc: ;
    if ((*v8) == (*g_data_0x891bb8)) goto label_0x4afaf0;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x4afaf0: ;
    r11 = hook_or_fn_0x4fd0c8(v8[0]);
    if (!r11) goto label_0x4afc00;
    r12 = hook_or_fn_0x4fb824(v8[0]);
    r13 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bf89);
    if (r12 == 1) goto label_0x4afbdc;
    r14 = [v8[0] subviews];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0x100) count:16];
    if (!r15) goto label_0x4afbac;

label_0x4afb74: ;
    if ((*v8) == (*v8)) goto label_0x4afb84;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x4afb84: ;
    r17 = hook_or_fn_0x02d0ac(v8[0]);
    if ((0 + 1) < r15) goto label_0x4afb78;
    r18 = [(id)r14 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0x100) count:16];
    if (r18) goto label_0x4afb74;
    r19 = DY_SDK_CALL(objc_setAssociatedObject, v8[0], 0x88bf89, ((r12 == 1) ? kCFBooleanTrue : 0), 1);
    r20 = hook_or_fn_0x4f9d20(v8[0], 0x88bf89, ((r12 == 1) ? kCFBooleanTrue : 0), 1);
    r21 = hook_or_fn_0x4fdb00(r11, __global_block_0x4fba00, ((r12 == 1) ? kCFBooleanTrue : 0), 1);
    r22 = hook_or_fn_0x4fde50(r11, __global_block_0x4fb9fc, ((r12 == 1) ? kCFBooleanTrue : 0), 1);

label_0x4afc00: ;
    r23 = hook_or_fn_0x4cf570(v8[0]);
    if ((0 + 1) < (*v8)) goto label_0x4afae4;
    r24 = [(id)r8 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r24) goto label_0x4afadc;
    r25 = (g_data_0x891038)(r24, __global_block_0x4fba00, &local_0x30, &local_0xb0);
    r26 = hook_or_fn_0x4fe410(r24, __global_block_0x4fba00, &local_0x30, &local_0xb0);
    r27 = hook_or_fn_0x009cbc(r24, __global_block_0x4fba00, &local_0x30, &local_0xb0);
    r28 = hook_or_fn_0x4509b4(r27, __global_block_0x4fba00, &local_0x30, &local_0xb0);
    if ((r28 & 1)) goto label_0x4afc60;
    r29 = hook_or_fn_0x4cf90c(r24, __global_block_0x4fba00, &local_0x30, &local_0xb0);
    if ((*stack_chk_guard) != g_data_0x891038) goto label_0x4afcc4;
    return hook_or_fn_0x3dc4e4(r24, v30, &local_0x30, &local_0xb0);

label_0x4afc84: ;
    r30 = DY_SDK_CALL(strstr, r14, "PictureInPicture");
    if (!r30) goto label_0x4afa3c;

label_0x4afc98: ;
    if ((*stack_chk_guard) != 0x891000) goto label_0x4afcc4;
    return (g_data_0x891038)(r24, __global_block_0x4fba00, g_data_0x891038, v30);

label_0x4afcc4: ;

label_0x4afa38: ;
label_0x4afa3c: ;
label_0x4afa90: ;
label_0x4afae4: ;
label_0x4afb78: ;
label_0x4afbac: ;
label_0x4afbdc: ;
label_0x4afc24: ;
label_0x4afc2c: ;
label_0x4afc60: ;
    return (DYVal)DYVal();
}

// [0x4afcc8..0x4afd34] // Refs: AWEElementStackView
DYVal hook_or_fn_0x4afcc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x891048)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 superview];
    if (g_data_0x891050) goto label_0x4afd14;
    g_data_0x891050 = DY_SDK_CALL(objc_getClass, "AWEElementStackView");
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, DY_SDK_CALL(objc_getClass, "AWEElementStackView"), arg2, arg3);
    if (!(r3 & 1)) goto label_0x4afd28;
    r4 = [(id)r2 setNeedsLayout];

label_0x4afd28: ;
    return r2;

label_0x4afd14: ;
    return (DYVal)DYVal();
}

// [0x4afd34..0x4afe74]
DYVal hook_or_fn_0x4afd34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    double d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x4afd80;
    r1 = [(id)arg0 accessibilityLabel];
    r2 = [(id)r1 isEqualToString:@"bottom"];
    if (!(r2 & 1)) goto label_0x4afd88;
    goto label_0x4afe44;

label_0x4afd80: ;
    goto label_0x4afe44;

label_0x4afd88: ;
    r3 = [(id)arg0 superview];
    if (!r3) goto label_0x4afe3c;
    r4 = [(id)r3 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4);
    r6 = [(id)r3 bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6);
    r8 = [(id)arg0 accessibilityLabel];
    r9 = [(id)r8 length];
    if (r9) goto label_0x4afe34;
    if (d9 <= 200) goto label_0x4afe34;
    if (d8 <= 300) goto label_0x4afe34;
    r10 = [(id)arg0 frame];
    r11 = DY_SDK_CALL(CGRectGetMinX, r10);
    if (300 hi 4) goto label_0x4afe30;
    r12 = [(id)arg0 frame];
    r13 = DY_SDK_CALL(CGRectGetWidth, r12);
    if (300 < (d9 * 0.85)) goto label_0x4afe30;
    r14 = [(id)arg0 frame];
    r15 = DY_SDK_CALL(CGRectGetHeight, r14);
    if (300 < 16) goto label_0x4afe30;
    r16 = [(id)arg0 frame];
    r17 = DY_SDK_CALL(CGRectGetHeight, r16);
    if (300 ls 120) goto label_0x4afe54;

label_0x4afe30: ;
    goto label_0x4afe40;

label_0x4afe3c: ;
    return 0;
    r18 = [(id)arg0 frame];
    r19 = DY_SDK_CALL(CGRectGetMinY, r18);
    goto label_0x4afe34;

label_0x4afe34: ;
label_0x4afe40: ;
label_0x4afe44: ;
label_0x4afe54: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInlineChoiceMeta

@implementation DIInlineChoiceMeta

// [0x4afe74..0x4afe78]
- (id)key {
    return self->_key;
}

// [0x4afe78..0x4afe7c]
- (void)setKey:(id)key {
    self->_key = key;
    return;
}

// [0x4afe7c..0x4afe80]
- (id)options {
    return self->_options;
}

// [0x4afe80..0x4afe84]
- (void)setOptions:(id)options {
    self->_options = options;
    return;
}

// [0x4afe84..0x4afe88]
- (id /* block */)selectIndex {
    return self->_selectIndex;
}

// [0x4afe88..0x4afe8c]
- (void)setSelectIndex:(id /* block */)selectIndex {
    self->_selectIndex = selectIndex;
    return;
}

// [0x4afe8c..0x4afeac]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
