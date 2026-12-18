// ============================================================================
//  DIXCaptionLink.mm
//  Subsystem : DIX / XStyle
//  Hierarchy : DIXCaptionLink : NSObject
//  Layout    : Binary Class @ 0x889148 | Instance Size: 56 bytes
//  Members   : 5 ivars, 5 properties, 11 methods, 21 helper/hook funcs
//  Pref Keys : DYInsXCtrl_%@_%@, DYInsXCtrl_actionsGlass_gap, DYInsXCtrl_actions_gap, DYInsXStyleActionIconPreset, DYInsXStyleActionOrder
//  Class Refs: AWEPlayInteractionViewController, DAIVideoExtractor, NSArray, NSCharacterSet, NSMutableArray, NSRegularExpression, NSString, NSUserDefaults (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4a1798..0x4a17d4] // Keys: DYInsXStyleActionIconPreset | Refs: NSUserDefaults
DYVal hook_or_fn_0x4a1798(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 integerForKey:@"DYInsXStyleActionIconPreset"];
    return ((r2 < 3) ? r2 : 0);
}

// [0x4a17d4..0x4a17e8] // Keys: DYInsXStyleActionOrder
DYVal hook_or_fn_0x4a17d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x493138(@"DYInsXStyleActionOrder", @[@"comment", @"like", @"fav", @"share"], arg2, arg3);
}

// [0x4a17e8..0x4a17f4]
DYVal hook_or_fn_0x4a17e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0) goto label_0x4a17f0;
    return hook_or_fn_0x4a1df0(arg0, arg1, arg2, arg3);

label_0x4a17f0: ;
    return hook_or_fn_0x4a1e54();
}

// [0x4a17f4..0x4a1940]
DYVal hook_or_fn_0x4a17f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x30, local_0x60, local_0x90;
    double d1 = 0.0, d12 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x4a191c;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x4a191c;
    r2 = hook_or_fn_0x4a1940(arg1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4a19e0(arg1, arg1, arg2, arg3);
    r4 = hook_or_fn_0x4a1c1c(arg1, arg1, arg2, arg3);
    r5 = hook_or_fn_0x4a1cdc(arg1, arg1, arg2, arg3);
    if ((d12 + -1) <= 0.005) goto label_0x4a1894;
    r6 = DY_SDK_CALL(CGAffineTransformScale, &local_0x90, arg1, arg2, arg3);

label_0x4a1894: ;
    if (d1 > 0.1) goto label_0x4a18b4;
    if (d1 <= 0.1) goto label_0x4a18e4;
    r7 = DY_SDK_CALL(CGAffineTransformMakeTranslation);
    r8 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x60, &local_0x30);

label_0x4a18e4: ;
    r9 = [(id)arg0 transform];
    r10 = DY_SDK_CALL(CGAffineTransformConcat, &local_0x90, &local_0x60);
    r11 = [(id)arg0 setTransform:&local_0x90];
    r12 = [(id)arg0 setAlpha:(d8 * d9)];
    return arg0;

label_0x4a18b4: ;
label_0x4a191c: ;
    return (DYVal)DYVal();
}

// [0x4a1940..0x4a19e0] // Keys: DYInsXCtrl_%@_%@ | Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x4a1940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r3 = [(id)r1 objectForKey:r2];
    if (!r3) goto label_0x4a19b0;
    r4 = [(id)r1 doubleForKey:r2];
    goto label_0x4a19c4;
    r5 = [(id)arg0 isEqualToString:@"actions"];
    return arg0;

label_0x4a19b0: ;
label_0x4a19c4: ;
    return (DYVal)DYVal();
}

// [0x4a19e0..0x4a1a98] // Keys: DYInsXCtrl_%@_%@ | Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x4a19e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r3 = [(id)r1 objectForKey:r2];
    if (!r3) goto label_0x4a1a4c;
    r4 = [(id)r1 doubleForKey:r2];
    goto label_0x4a1a7c;
    r5 = [(id)arg0 isEqualToString:@"caption"];
    if ((r5 & 1)) goto label_0x4a1a78;
    r6 = [(id)arg0 isEqualToString:@"actions"];
    return arg0;

label_0x4a1a4c: ;
label_0x4a1a78: ;
label_0x4a1a7c: ;
    return (DYVal)DYVal();
}

// [0x4a1a98..0x4a1b24] // Refs: UIImage
DYVal hook_or_fn_0x4a1a98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    if (arg3) goto label_0x4a1b18;
    r1 = [(id)arg1 length];
    if (r1 < 64) goto label_0x4a1b18;
    r2 = [UIImage imageWithData:arg1];
    if (!r2) goto label_0x4a1b14;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg1, arg3);
    return arg1;

label_0x4a1b14: ;
label_0x4a1b18: ;
    return (DYVal)DYVal();
}

// [0x4a1b24..0x4a1b8c]
DYVal hook_or_fn_0x4a1b24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x30) loadedMusicURL];
    r2 = [(id)r1 isEqualToString:arg0[0x20]];
    if (!r2) goto label_0x4a1b84;
    r3 = [(id)*(arg0 + 0x30) musicCoverIV];
    r4 = [(id)r3 setImage:arg0[0x28]];
    return *(arg0 + 0x30);

label_0x4a1b84: ;
    return v0;
}

// [0x4a1b8c..0x4a1bcc] // GlobalBlock struct @ 0x74f830 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x4a1b8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSRegularExpression regularExpressionWithPattern:@"[#@][^\\s#@，。！？、；：（）()\\[\\]【】]+" options:0 error:0];
    g_data_0x890fa8 = r1;
    return g_data_0x890fa8;
}

// [0x4a1c1c..0x4a1cdc] // Keys: DYInsXCtrl_%@_%@ | Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x4a1c1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r3 = [(id)r1 objectForKey:r2];
    if (!r3) goto label_0x4a1cb8;
    r4 = [(id)r1 doubleForKey:r2];
    if (d0 ls 1) goto label_0x4a1cc0;
    goto label_0x4a1cc8;

label_0x4a1cb8: ;
    goto label_0x4a1cc8;
    r5 = [(id)r1 removeObjectForKey:r2];
    return r1;

label_0x4a1cc0: ;
label_0x4a1cc8: ;
    return (DYVal)DYVal();
}

// [0x4a1cdc..0x4a1df0] // Keys: DYInsXCtrl_%@_%@ | Refs: NSString, NSUserDefaults
DYVal hook_or_fn_0x4a1cdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d0 = 0.0;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r3 = [(id)r1 objectForKey:r2];
    if (!r3) goto label_0x4a1da8;
    r4 = [(id)r1 doubleForKey:r2];
    if (d0 hi 0.0) goto label_0x4a1d94;
    r5 = [NSString stringWithFormat:@"DYInsXCtrl_%@_%@"];
    r6 = [(id)r1 objectForKey:r5];
    if (!r6) goto label_0x4a1d8c;
    r7 = [(id)r6 doubleValue];
    if (d0 ls 1) goto label_0x4a1db0;
    goto label_0x4a1dc8;

label_0x4a1da8: ;
    goto label_0x4a1dc8;
    r8 = [(id)r1 removeObjectForKey:r2];
    r9 = [(id)r1 removeObjectForKey:r5];
    return arg0;

label_0x4a1d8c: ;
label_0x4a1d94: ;
label_0x4a1db0: ;
label_0x4a1dc8: ;
    return (DYVal)DYVal();
}

// [0x4a1df0..0x4a1e54] // Keys: DYInsXCtrl_actionsGlass_gap | Refs: NSUserDefaults
DYVal hook_or_fn_0x4a1df0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsXCtrl_actionsGlass_gap"];
    if (!r2) goto label_0x4a1e3c;
    r3 = [(id)r1 doubleForKey:@"DYInsXCtrl_actionsGlass_gap"];
    goto label_0x4a1e40;

label_0x4a1e3c: ;
    return r1;

label_0x4a1e40: ;
    return (DYVal)DYVal();
}

// [0x4a1e54..0x4a1eb8] // Keys: DYInsXCtrl_actions_gap | Refs: NSUserDefaults
DYVal hook_or_fn_0x4a1e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsXCtrl_actions_gap"];
    if (!r2) goto label_0x4a1ea0;
    r3 = [(id)r1 doubleForKey:@"DYInsXCtrl_actions_gap"];
    goto label_0x4a1ea4;

label_0x4a1ea0: ;
    return r1;

label_0x4a1ea4: ;
    return (DYVal)DYVal();
}

// [0x4a1eb8..0x4a1f20]
DYVal hook_or_fn_0x4a1eb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x30) loadedAvatarURL];
    r2 = [(id)r1 isEqualToString:arg0[0x20]];
    if (!r2) goto label_0x4a1f18;
    r3 = [(id)*(arg0 + 0x30) avatarIV];
    r4 = [(id)r3 setImage:arg0[0x28]];
    return *(arg0 + 0x30);

label_0x4a1f18: ;
    return v0;
}

// [0x4a1f20..0x4a1f44]
DYVal hook_or_fn_0x4a1f20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    return __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
}

// [0x4a1f44..0x4a209c] // Refs: UIButton, UILabel
DYVal hook_or_fn_0x4a1f44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x4a2080;
    if (arg1 hi 5) goto label_0x4a2080;
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x4a207c;
    r2 = [(id)arg0 alpha];
    if (d0 ls 0.05) goto label_0x4a207c;
    r3 = [UILabel class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, v30, arg3);
    if (!(r4 & 1)) goto label_0x4a1fb0;
    r5 = [(id)arg0 text];
    goto label_0x4a1fd0;
    r6 = [UIButton class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r6, v30, arg3);
    if (!(r7 & 1)) goto label_0x4a2028;
    r8 = [(id)arg0 currentTitle];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x4a2024;
    r10 = [(id)r8 containsString:@"阅读文章"];
    if ((r10 & 1)) goto label_0x4a2018;
    r11 = [(id)r8 containsString:@"阅读全文"];
    if ((r11 & 1)) goto label_0x4a2018;
    r12 = [(id)r8 containsString:@"查看全文"];
    if ((r12 & 1)) goto label_0x4a2018;
    r13 = [(id)r8 containsString:@"展开全文"];
    if (!r13) goto label_0x4a2024;
    goto label_0x4a2080;
    r14 = [(id)arg0 subviews];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r15) goto label_0x4a2078;

label_0x4a2044: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4a2054;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);
    r17 = hook_or_fn_0x4a1f44((*v8)[0], (arg1 + 1));
    if ((r17 & 1)) goto label_0x4a2018;
    if ((0 + 1) < r15) goto label_0x4a2048;
    r18 = [(id)r14 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r18) goto label_0x4a2044;

label_0x4a207c: ;
    if ((*stack_chk_guard) != v8) goto label_0x4a2098;
    return 0;

label_0x4a2098: ;

label_0x4a1fb0: ;
label_0x4a1fd0: ;
label_0x4a2018: ;
label_0x4a2024: ;
label_0x4a2028: ;
label_0x4a2048: ;
label_0x4a2054: ;
label_0x4a2078: ;
label_0x4a2080: ;
    return (DYVal)DYVal();
}

// [0x4a209c..0x4a2350] // Refs: NSArray, NSCharacterSet, UILongPressGestureRecognizer, UIPanGestureRecognizer
DYVal hook_or_fn_0x4a209c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x4a2328;
    r1 = [(id)arg0 gestureRecognizers];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r2) goto label_0x4a22f8;

label_0x4a20f0: ;

label_0x4a20f4: ;
    if ((*v8) == (*r2)) goto label_0x4a2104;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x4a2104: ;
    r4 = [UILongPressGestureRecognizer class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r4);
    if ((r5 & 1)) goto label_0x4a22d4;
    r6 = [UIPanGestureRecognizer class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if ((r7 & 1)) goto label_0x4a22d4;
    r8 = hook_or_fn_0x494254(v8[0], @"_targets");
    r9 = [NSArray class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9);
    if (!(r10 & 1)) goto label_0x4a22d0;
    r11 = [(id)r8 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r11) goto label_0x4a22cc;

label_0x4a218c: ;

label_0x4a2190: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4a21a0;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x4a21a0: ;
    r13 = hook_or_fn_0x494254(v8[0], @"_target");
    r14 = [v8[0] description];
    r15 = [((r14 == 0) ? @"" : r14) rangeOfString:@"action="];
    if (r13 == 0) goto label_0x4a22ac;
    r16 = [((r14 == 0) ? @"" : r14) substringFromIndex:(r15 + @"_target")];
    r17 = [NSCharacterSet characterSetWithCharactersInString:@", )>"];
    r18 = [(id)r16 rangeOfCharacterFromSet:r17];
    if (r18 != 9223372036854775807) goto label_0x4a2258;
    goto label_0x4a226c;
    r19 = [(id)r16 substringToIndex:r18];
    r20 = DY_SDK_CALL(NSSelectorFromString, r19, @"_target", r18);
    if (!r20) goto label_0x4a22a4;
    r21 = DY_SDK_CALL(objc_opt_respondsToSelector, r13, r20, r18);
    if (!(r21 & 1)) goto label_0x4a22a4;
    r22 = [(id)r13 performSelector:r20 withObject:v8[0]];
    goto label_0x4a2300;
    if (r20 != 1) goto label_0x4a234c;
    r23 = DY_SDK_CALL(objc_begin_catch, r22, r20, r20, v8[0]);
    r24 = DY_SDK_CALL(objc_end_catch, r23, r20, r20, v8[0]);
    if ((0 + 1) < r11) goto label_0x4a2190;
    r25 = [(id)r8 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r25) goto label_0x4a218c;

label_0x4a22d4: ;
    if ((0 + 1) < r2) goto label_0x4a20f4;
    r26 = [(id)r1 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r26) goto label_0x4a20f0;

label_0x4a22f8: ;
    goto label_0x4a231c;
    goto label_0x4a232c;

label_0x4a2328: ;

label_0x4a232c: ;
    if ((*stack_chk_guard) != v8) goto label_0x4a2348;
    return 0;

label_0x4a2348: ;

label_0x4a234c: ;
    r27 = __Unwind_Resume();

label_0x4a2258: ;
label_0x4a226c: ;
label_0x4a22a4: ;
label_0x4a22ac: ;
label_0x4a22cc: ;
label_0x4a22d0: ;
label_0x4a2300: ;
label_0x4a231c: ;
    return (DYVal)DYVal();
}

// [0x4a2350..0x4a2440]
DYVal hook_or_fn_0x4a2350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x4a2414;
    r1 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x4a240c;

label_0x4a2394: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4a23a4;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r3 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    if (!r3) goto label_0x4a23f0;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r3);
    if (!(r4 & 1)) goto label_0x4a23f0;
    r5 = [(*v8)[0] hasSuffix:@":"];
    if (!r5) goto label_0x4a23d4;
    r6 = objc_msgSend(arg0, r3, arg2);
    goto label_0x4a2408;
    r7 = objc_msgSend(arg0, r3, arg2);
    goto label_0x4a2408;
    if (r3 != 1) goto label_0x4a243c;
    r8 = DY_SDK_CALL(objc_begin_catch, r7, r3, arg2);
    r9 = DY_SDK_CALL(objc_end_catch, r8, r3, arg2);
    if ((0 + 1) < r1) goto label_0x4a2398;
    r10 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x4a2394;
    goto label_0x4a240c;

label_0x4a2408: ;
    goto label_0x4a2418;

label_0x4a2414: ;
    if ((*stack_chk_guard) != v8) goto label_0x4a2438;
    return 0;

label_0x4a2438: ;

label_0x4a243c: ;
    r11 = __Unwind_Resume();

label_0x4a2398: ;
label_0x4a23a4: ;
label_0x4a23d4: ;
label_0x4a23f0: ;
label_0x4a240c: ;
label_0x4a2418: ;
    return (DYVal)DYVal();
}

// [0x4a2440..0x4a295c] // Refs: AWEPlayInteractionViewController, DAIVideoExtractor, NSMutableArray, UIApplication
DYVal hook_or_fn_0x4a2440(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x10, local_0x110, local_0x190, local_0x210, local_0x290, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d12 = 0.0, d14 = 0.0, d8 = 0.0;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0xd0 objects:&local_0x290 count:16];
    if (!r3) goto label_0x4a2584;

label_0x4a24a0: ;

label_0x4a24a4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4a24b4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x4a24b4: ;
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x4a256c;
    r7 = [v8[0] windows];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (!r8) goto label_0x4a2558;

label_0x4a24f8: ;

label_0x4a24fc: ;
    if ((*v8) == (*v8)) goto label_0x4a250c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x4a250c: ;
    r10 = [v8[0] windowLevel];
    if (d0 != d8) goto label_0x4a2540;
    r11 = [v8[0] isHidden];
    if ((r11 & 1)) goto label_0x4a2540;
    r12 = [v8[0] rootViewController];
    if (r12) goto label_0x4a2560;
    if ((0 + 1) < r8) goto label_0x4a24fc;
    r13 = [(id)r7 countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (r13) goto label_0x4a24f8;
    goto label_0x4a256c;
    if (v8[0]) goto label_0x4a25a0;
    if ((0 + 1) < r3) goto label_0x4a24a4;
    r14 = [(id)r2 countByEnumeratingWithState:&local_0xd0 objects:&local_0x290 count:16];
    if (r14) goto label_0x4a24a0;
    r15 = [DAIVideoExtractor activeKeyWindow];
    goto label_0x4a25a4;
    r16 = [(id)g_data_0x890ee0 allObjects];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x50 objects:&local_0x190 count:16];
    if (!r17) goto label_0x4a2728;

label_0x4a25e0: ;
    if ((*v8) == g_data_0x890000) goto label_0x4a25f0;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x4a25f0: ;
    if (!v8[0]) goto label_0x4a2650;
    r19 = [v8[0] isViewLoaded];
    if (!r19) goto label_0x4a2650;
    r20 = [v8[0] view];
    r21 = [(id)r20 isHidden];
    if ((r21 & 1)) goto label_0x4a263c;
    r22 = [v8[0] view];
    r23 = [(id)r22 alpha];
    if (d0 <= d14) goto label_0x4a265c;

label_0x4a263c: ;
    if ((0 + 1) < r17) goto label_0x4a25e4;
    goto label_0x4a270c;

label_0x4a265c: ;
    r24 = [0 view];
    r25 = [(id)r24 window];
    if (r25 == r15) goto label_0x4a26a0;
    goto label_0x4a2650;

label_0x4a26a0: ;
    r26 = [0 view];
    r27 = [0 view];
    r28 = [(id)r27 bounds];
    r29 = [(id)r26 convertRect:r15 toView:v3];
    r30 = [(id)r15 bounds];
    r31 = DY_SDK_CALL(CGRectIntersection, r30, r15);
    r32 = DY_SDK_CALL(CGRectIsNull, r31, r15);
    if (d8 <= d12) goto label_0x4a2650;
    goto label_0x4a2644;
    r33 = [(id)r16 countByEnumeratingWithState:&local_0x50 objects:&local_0x190 count:16];
    if (r33) goto label_0x4a25e0;
    if (!0) goto label_0x4a2730;
    goto label_0x4a293c;

label_0x4a2730: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController")) goto label_0x4a2928;
    r34 = [(id)r15 rootViewController];
    if (!r34) goto label_0x4a2928;
    r35 = [(id)r15 rootViewController];
    r36 = [NSMutableArray arrayWithObject:r35];
    r37 = [(id)r36 count];
    if (!r37) goto label_0x4a2930;
    r38 = [(id)r36 firstObject];
    r39 = [(id)r36 removeObjectAtIndex:0];
    r40 = DY_SDK_CALL(objc_opt_isKindOfClass, r38, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionViewController"), 0);
    if (!(r40 & 1)) goto label_0x4a288c;
    r41 = [(id)r38 isViewLoaded];
    if (!r41) goto label_0x4a288c;
    r42 = [(id)r38 view];
    r43 = [(id)r42 window];
    if (r43 == r15) goto label_0x4a27f0;
    goto label_0x4a288c;

label_0x4a27f0: ;
    r44 = [(id)r38 view];
    r45 = [(id)r44 isHidden];
    if ((r45 & 1)) goto label_0x4a2888;
    r46 = [(id)r38 view];
    r47 = [(id)r38 view];
    r48 = [(id)r47 bounds];
    r49 = [(id)r46 convertRect:r15 toView:v3];
    r50 = [(id)r15 bounds];
    r51 = DY_SDK_CALL(CGRectIntersection, r50, r15);
    r52 = DY_SDK_CALL(CGRectIsNull, r51, r15);
    if (d8 <= d12) goto label_0x4a2888;
    goto label_0x4a27e8;

label_0x4a2888: ;

label_0x4a288c: ;
    r53 = [(id)r38 presentedViewController];
    if (!r53) goto label_0x4a28bc;
    r54 = [(id)r38 presentedViewController];
    r55 = [(id)r36 addObject:r54];
    r56 = [(id)r38 childViewControllers];
    r57 = [(id)r56 countByEnumeratingWithState:&local_0x10 objects:&local_0x110 count:16];
    if (!r57) goto label_0x4a291c;

label_0x4a28e8: ;
    if ((*v8) == (*v8)) goto label_0x4a28f8;
    r58 = DY_SDK_CALL(objc_enumerationMutation, r56);

label_0x4a28f8: ;
    r59 = [(id)r36 addObject:v8[0]];
    if ((0 + 1) < r57) goto label_0x4a28ec;
    r60 = [(id)r56 countByEnumeratingWithState:&local_0x10 objects:&local_0x110 count:16];
    if (r60) goto label_0x4a28e8;
    goto label_0x4a278c;

label_0x4a2928: ;
    goto label_0x4a293c;
    if ((*stack_chk_guard) != v8) goto label_0x4a2958;
    return 0;

label_0x4a2958: ;

label_0x4a2540: ;
label_0x4a2558: ;
label_0x4a2560: ;
label_0x4a256c: ;
label_0x4a2584: ;
label_0x4a25a0: ;
label_0x4a25a4: ;
label_0x4a25e4: ;
label_0x4a2644: ;
label_0x4a2650: ;
label_0x4a270c: ;
label_0x4a2728: ;
label_0x4a278c: ;
label_0x4a27e8: ;
label_0x4a28bc: ;
label_0x4a28ec: ;
label_0x4a291c: ;
label_0x4a2930: ;
label_0x4a293c: ;
    return (DYVal)DYVal();
}

// [0x4a295c..0x4a2c3c] // Refs: UIControl
DYVal hook_or_fn_0x4a295c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v8;
    if (!arg0) goto label_0x4a29bc;
    r1 = hook_or_fn_0x4949c0(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4a29c4;
    r2 = hook_or_fn_0x494254(r1, @"viewModel", arg2, arg3);
    goto label_0x4a29c8;
    goto label_0x4a29c8;

label_0x4a29c4: ;

label_0x4a29c8: ;
    r3 = hook_or_fn_0x4a2350(0, 0x74f968[arg1], 0);
    if ((r3 & 1)) goto label_0x4a2ba8;
    r4 = hook_or_fn_0x4a2350(0, 0x74f968[arg1], 0);
    if ((r4 & 1)) goto label_0x4a2ba8;
    if (!arg0) goto label_0x4a2b6c;
    r5 = hook_or_fn_0x4a209c(arg0, 0x74f968[arg1], 0);
    if ((r5 & 1)) goto label_0x4a2ba8;
    r6 = [(id)arg0 subviews];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r7) goto label_0x4a2a5c;

label_0x4a2a28: ;
    if ((*v8) == g_data_0x74f968) goto label_0x4a2a38;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x4a209c((*v8)[0]);
    if ((r9 & 1)) goto label_0x4a2b20;
    if ((0 + 1) < r7) goto label_0x4a2a2c;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r10) goto label_0x4a2a28;
    r11 = [(id)arg0 superview];
    if (!r11) goto label_0x4a2ad4;

label_0x4a2a80: ;
    r12 = [(id)arg0 window];
    if (((r11 == r12) & 1)) goto label_0x4a2ad4;
    r13 = hook_or_fn_0x4a209c(r11);
    if ((r13 & 1)) goto label_0x4a2b28;
    r14 = hook_or_fn_0x494b7c(r11, @"AWEElementStackView");
    if ((r14 & 1)) goto label_0x4a2ad4;
    r15 = [(id)r11 superview];
    if (r15) goto label_0x4a2a80;
    r16 = [UIControl class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r16);
    if (!(r17 & 1)) goto label_0x4a2b6c;
    r18 = [(id)arg0 allTargets];
    r19 = [(id)r18 count];
    if (((r19 == 0) & 1)) goto label_0x4a2b30;
    r20 = [(id)arg0 sendActionsForControlEvents:64];
    goto label_0x4a2b50;
    goto label_0x4a2ba8;
    goto label_0x4a2ba8;
    r21 = DY_SDK_CALL(NSSelectorFromString, @"_onTouchUpInside", r16, 64);
    r22 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r21, 64);
    if (!(r22 & 1)) goto label_0x4a2b68;
    r23 = DY_SDK_CALL(NSSelectorFromString, @"_onTouchUpInside", r21, 64);
    r24 = objc_msgSend(arg0, r23, 64);
    goto label_0x4a2ba8;
    if (r23 != 1) goto label_0x4a2c38;
    r25 = DY_SDK_CALL(objc_begin_catch, arg0, r23, 64);
    r26 = DY_SDK_CALL(objc_end_catch, r25, r23, 64);

label_0x4a2b6c: ;
    if (arg1) goto label_0x4a2b88;
    if (!arg2) goto label_0x4a2b88;
    r27 = hook_or_fn_0x4a2350(arg2, @[@"onLikeButtonClicked:", @"onLikeButtonClicked", @"onDiggButtonClicked:", @"onDiggButtonClicked"], arg0);
    goto label_0x4a2ba4;

label_0x4a2b88: ;
    if (arg1 != 2) goto label_0x4a2bd4;
    if (!arg2) goto label_0x4a2bd4;
    r28 = hook_or_fn_0x4a2350(arg2, @[@"onFavoriteButtonClicked:", @"onFavoriteButtonClicked", @"onCollectButtonClicked:", @"onCollectButtonClicked"], arg0);

label_0x4a2ba4: ;
    if (!(v0 & 1)) goto label_0x4a2c2c;

label_0x4a2ba8: ;
    if ((*stack_chk_guard) != v8) goto label_0x4a2c34;
    return 1;

label_0x4a2bd4: ;
    if (1 != 1) goto label_0x4a2c0c;
    if (!arg3) goto label_0x4a2c0c;
    r29 = [(id)arg2 isViewLoaded];
    if (!r29) goto label_0x4a2c2c;
    r30 = [(id)arg2 view];
    r31 = hook_or_fn_0x3a6164(arg3, r30);
    if ((r31 & 1)) goto label_0x4a2ba8;
    goto label_0x4a2c2c;

label_0x4a2c0c: ;
    if (r30 != 3) goto label_0x4a2c2c;
    if (!arg2) goto label_0x4a2c2c;
    r32 = hook_or_fn_0x4a2350(arg2, @[@"showSharePanel", @"onShareButtonClicked"], 0);
    goto label_0x4a2ba4;

label_0x4a2c2c: ;
    goto label_0x4a2bac;

label_0x4a2c34: ;

label_0x4a2c38: ;
    r33 = __Unwind_Resume();

label_0x4a29bc: ;
label_0x4a2a2c: ;
label_0x4a2a38: ;
label_0x4a2a5c: ;
label_0x4a2ad4: ;
label_0x4a2b20: ;
label_0x4a2b28: ;
label_0x4a2b30: ;
label_0x4a2b50: ;
label_0x4a2b68: ;
label_0x4a2bac: ;
    return (DYVal)DYVal();
}

// [0x4a2c3c..0x4a32c4] // Refs: UIColor, UIImpactFeedbackGenerator, UIView
DYVal hook_or_fn_0x4a2c3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x100, local_0x140, local_0x50, local_0x78, local_0xd0, local_0xd8;
    DYVal v2, v29, v3, v4, v5, v6, v7;
    double d12 = 0.0, d3 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x4a32b4;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [(id)*(arg0 + 0x20) nativeFavBtn];
    r4 = [(id)*(arg0 + 0x20) freshNativeButtonForSlot:2 fallback:r3 targetVC:&local_0xd0];
    if (!0) goto label_0x4a2cfc;
    r5 = [(id)*(arg0 + 0x20) interactionVC];
    if (0 == r5) goto label_0x4a2cfc;
    r6 = hook_or_fn_0x494254(0, @"model", 2, r3);
    if (!r6) goto label_0x4a2d2c;
    goto label_0x4a2d40;

label_0x4a2cfc: ;
    r7 = [(id)*(arg0 + 0x20) currentAwemeModel];
    if (0) goto label_0x4a2d44;
    r8 = [(id)*(arg0 + 0x20) interactionVC];
    goto label_0x4a2d4c;

label_0x4a2d2c: ;
    r9 = [(id)*(arg0 + 0x20) currentAwemeModel];

label_0x4a2d4c: ;
    r10 = hook_or_fn_0x4a295c(r4, 2, 0, r9);
    if (0) goto label_0x4a2d68;

label_0x4a2d68: ;
    r11 = [(id)*(arg0 + 0x20) setIsCollected:arg0[0x28]];
    r12 = [(id)*(arg0 + 0x20) updateFavPillVisual];
    if (arg0[0x28] != 1) goto label_0x4a3264;
    r13 = [(id)*(arg0 + 0x20) favPill];
    r14 = [(id)r13 iconIV];
    if (!r14) goto label_0x4a31b0;
    r15 = [(id)r14 window];
    if (!r15) goto label_0x4a31b0;
    r16 = [(id)r14 window];
    r17 = [(id)r14 superview];
    r18 = [(id)r14 center];
    r19 = [(id)r17 convertPoint:r16 toView:v3];
    r20 = [UIColor colorWithRed:r16 green:v3 blue:v4 alpha:v5];
    r21 = [UIColor colorWithRed:r16 green:v3 blue:v4 alpha:v5];

label_0x4a2eac: ;
    if (0 == 2) goto label_0x4a3034;
    r22 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, (d12 + d12), d3)];
    r23 = [(id)r22 setCenter:v2];
    r24 = [(id)r22 layer];
    r25 = [(id)r24 setCornerRadius:0.0];
    r26 = [(id)r22 layer];
    r27 = [(id)r26 setBorderWidth:0.0];
    r28 = [((0 == 0) ? r20 : r21) CGColor];
    r29 = [(id)r22 layer];
    r30 = [(id)r29 setBorderColor:r28];
    r31 = [(id)r20 colorWithAlphaComponent:r28];
    r32 = [(id)r22 setBackgroundColor:r31];
    r33 = [(id)r22 setUserInteractionEnabled:0];
    r34 = DY_SDK_CALL(CGAffineTransformMakeScale, r33, 0);
    r35 = [(id)r22 setTransform:&local_0x100];
    r36 = [(id)r16 addSubview:r22];
    r37 = [UIView animateWithDuration:0x20000 delay:(v29 - 0xf8) options:&local_0x140 animations:v5 completion:v6];
    goto label_0x4a2eac;

label_0x4a3034: ;

label_0x4a3058: ;
    if (0 == 8) goto label_0x4a3190;
    r38 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 7, d3)];
    r39 = [(id)r38 setCenter:v2];
    r40 = [(id)r38 layer];
    r41 = [(id)r40 setCornerRadius:0.5];
    r42 = [(id)r38 setBackgroundColor:((0 == 8) ? r20 : r21)];
    r43 = [(id)r38 setUserInteractionEnabled:0];
    r44 = [(id)r16 addSubview:r38];
    r45 = ___sincos_stret(r44, r38);
    r46 = [UIView animateWithDuration:0x20000 delay:&local_0x100 options:&local_0xd8 animations:v5 completion:v6];
    goto label_0x4a3058;
    r47 = DY_SDK_CALL(CGAffineTransformMakeScale, UIView, 0x20000, &local_0x100);
    r48 = [(id)r16 favPill];
    r49 = [(id)r48 iconIV];
    r50 = [(id)r49 setTransform:&local_0x100];
    r51 = [UIView animateWithDuration:0 delay:&local_0x78 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    r52 = DY_SDK_CALL(dispatch_time, 0, 0x11e1a300, 0, &local_0x78);
    r53 = DY_SDK_CALL(dispatch_after, r52, dispatch_main_q, &local_0x50, &local_0x78);
    return r16;

label_0x4a2d40: ;
label_0x4a2d44: ;
label_0x4a3190: ;
label_0x4a31b0: ;
label_0x4a3264: ;
label_0x4a32b4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIXCaptionLink

@implementation DIXCaptionLink

// [0x4a1bcc..0x4a1bd4]
- (NSRange)range {
    return self->_range;
}

// [0x4a1bd4..0x4a1bdc]
- (void)setRange:(NSRange)range {
    self->_range = range;
    return;
}

// [0x4a1bdc..0x4a1be0]
- (BOOL)isMention {
    return self->_isMention;
}

// [0x4a1be0..0x4a1be4]
- (void)setIsMention:(BOOL)isMention {
    self->_isMention = isMention;
    return;
}

// [0x4a1be4..0x4a1be8]
- (id)text {
    return self->_text;
}

// [0x4a1be8..0x4a1bec]
- (void)setText:(id)text {
    self->_text = text;
    return;
}

// [0x4a1bec..0x4a1bf0]
- (id)uid {
    return self->_uid;
}

// [0x4a1bf0..0x4a1bf4]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}

// [0x4a1bf4..0x4a1bf8]
- (id)secUID {
    return self->_secUID;
}

// [0x4a1bf8..0x4a1bfc]
- (void)setSecUID:(id)secUID {
    self->_secUID = secUID;
    return;
}

// [0x4a1bfc..0x4a1c1c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
