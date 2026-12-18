// ============================================================================
//  DIInsRepostToastView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsRepostToastView : UIView
//  Layout    : Binary Class @ 0x8887e8 | Instance Size: 72 bytes
//  Members   : 8 ivars, 8 properties, 22 methods, 23 helper/hook funcs
//  Pref Keys : DYInsTwoFingerLongPressMenu
//  Class Refs: DAIVideoExtractor, DIInsFloatingRepostBubbleView, DIQPNoKeyWindow, DIQuickPanelSheetVC, NSMutableArray, NSNotificationCenter, NSString, NSThread (+16 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x44323c..0x4432bc]
DYVal hook_or_fn_0x44323c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x20)) goto label_0x4432b0;
    r1 = [(id)*(arg0 + 0x20) viewIfLoaded];
    r2 = [(id)r1 window];
    if (!r2) goto label_0x4432ac;
    r3 = hook_or_fn_0x442c1c(r2, arg1, arg2, arg3);
    if (r3 != *(arg0 + 0x20)) goto label_0x4432b0;
    r4 = hook_or_fn_0x442f90(*(arg0 + 0x20), arg1, arg2, arg3);
    goto label_0x4432b0;

label_0x4432b0: ;
    return *(arg0 + 0x20);

label_0x4432ac: ;
    return (DYVal)DYVal();
}

// [0x4432bc..0x443314]
DYVal hook_or_fn_0x4432bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    r1 = [(id)arg0 window];
    *(v29 - 0x18) = /* weak */ r1;
    r2 = DY_SDK_CALL(dispatch_time, 0, 0x7270e00, arg2, arg3);
    r3 = DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return (v29 - 0x18);
}

// [0x443314..0x443414] // Refs: NSMutableArray, UITextField, UITextView
DYVal hook_or_fn_0x443314(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v30;
    if (!*(arg0 + 0x20)) goto label_0x443408;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"setAllowKeyInput:", v30, arg2, arg3);
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, *(arg0 + 0x20), r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x443408;
    r3 = [NSMutableArray arrayWithObject:*(arg0 + 0x20)];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x4433f4;
    r5 = [(id)r3 firstObject];
    r6 = [(id)r3 removeObjectAtIndex:0];
    r7 = [(id)r5 isFirstResponder];
    if (!r7) goto label_0x4433b0;
    r8 = [UITextField class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r8, 0, arg3);
    if ((r9 & 1)) goto label_0x4433f0;
    r10 = [UITextView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r10, 0, arg3);
    if ((r11 & 1)) goto label_0x4433f0;

label_0x4433b0: ;
    r12 = [(id)r5 subviews];
    r13 = [(id)r12 count];
    if (!r13) goto label_0x4433e8;
    r14 = [(id)r5 subviews];
    r15 = [(id)r3 addObjectsFromArray:r14];
    goto label_0x443364;

label_0x4433f0: ;
    if (r5) goto label_0x443400;
    r16 = objc_msgSend(*(arg0 + 0x20), r1, 0);

label_0x443408: ;
    return *(arg0 + 0x20);

label_0x443364: ;
label_0x4433e8: ;
label_0x4433f4: ;
label_0x443400: ;
    return (DYVal)DYVal();
}

// [0x443414..0x443468]
DYVal hook_or_fn_0x443414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg0 window];
    if (!r1) goto label_0x44345c;
    r2 = DY_SDK_CALL(NSSelectorFromString, @"setAllowKeyInput:", arg1, arg2, arg3);
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x44345c;
    r4 = objc_msgSend(r1, r2, 1);
    r5 = [(id)r1 isKeyWindow];
    if ((r5 & 1)) goto label_0x44345c;
    r6 = [(id)r1 makeKeyWindow];

label_0x44345c: ;
    return r1;
}

// [0x443468..0x443500] // GlobalBlock struct @ 0x74c818 | Keys: DYInsTwoFingerLongPressMenu | Refs: NSUserDefaults
DYVal __global_block_invoke_0x443468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"DYInsTwoFingerLongPressMenu"];
    if (r2) goto label_0x4434b4;
    r3 = [(id)r1 setBool:1 forKey:@"DYInsTwoFingerLongPressMenu"];

label_0x4434b4: ;
    r4 = DKMakeSwitchSettingItem(@"DYInsTwoFingerLongPressMenu", @"双指呼出插件面板", 0);
    r5 = DKSettingsAttachOnChangeBlock(r4, __global_block_0x443500, 0);
    return r4;
}

// [0x443500..0x443504] // GlobalBlock struct @ 0x74c838
DYVal __global_block_invoke_0x443500(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x443504(arg0, arg1, arg2, arg3);
}

// [0x443504..0x4435e8] // Refs: UIApplication
DYVal hook_or_fn_0x443504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0, v2, v3;
    r1 = hook_or_fn_0x4435e8(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x443550;
    if ((g_data_0x88bf07 & 1)) goto label_0x44355c;
    r2 = UIApplication.sharedApplication;
    if (!r2) goto label_0x443564;
    r3 = DY_SDK_CALL(object_getClass, r2, arg1, arg2, arg3);
    goto label_0x44356c;
    g_data_0x890320 = (g_data_0x890320 + 1);
    g_data_0x88bf06 = 0;

label_0x44355c: ;
    return v0;

label_0x443564: ;
    r4 = [UIApplication class];

label_0x44356c: ;
    r5 = DY_SDK_CALL(class_getInstanceMethod, @selector(sendEvent:));
    if (r5) goto label_0x443594;
    r6 = [UIApplication class];
    r7 = DY_SDK_CALL(class_getInstanceMethod, r6, @selector(sendEvent:));
    if (!r7) goto label_0x4435dc;

label_0x443594: ;
    r8 = DY_SDK_CALL(method_getTypeEncoding);
    DY_SDK_CALL(class_addMethod, r6, @selector(sendEvent:), &hook_or_fn_0x443660, r8);
    if (!r6) goto label_0x4435bc;
    r9 = DY_SDK_CALL(method_getImplementation, v0, @selector(sendEvent:), &hook_or_fn_0x443660, r8);
    goto label_0x4435cc;

label_0x4435bc: ;
    DY_SDK_CALL(method_setImplementation, v0, &hook_or_fn_0x443660, v2, v3);

label_0x4435cc: ;
    g_data_0x890328 = v0;
    g_data_0x88bf07 = 1;

label_0x4435dc: ;
    return r2;

label_0x443550: ;
    return (DYVal)DYVal();
}

// [0x4435e8..0x443660] // Keys: DYInsTwoFingerLongPressMenu | Refs: NSUserDefaults
DYVal hook_or_fn_0x4435e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x3812a4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x443644;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 objectForKey:@"DYInsTwoFingerLongPressMenu"];
    if (!r3) goto label_0x44364c;
    r4 = [(id)r2 boolForKey:@"DYInsTwoFingerLongPressMenu"];
    goto label_0x443650;

label_0x443644: ;
    goto label_0x443654;

label_0x44364c: ;

label_0x443654: ;
    return 1;

label_0x443650: ;
    return (DYVal)DYVal();
}

// [0x443660..0x443968]
DYVal hook_or_fn_0x443660(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x18, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v30, v8;
    double d11 = 0.0, d14 = 0.0, d9 = 0.0;
    if (!arg2) goto label_0x44384c;
    r1 = [(id)arg2 type];
    if (r1) goto label_0x44384c;
    r2 = hook_or_fn_0x4435e8(arg2, arg1, arg2, v30);
    if (!(r2 & 1)) goto label_0x4436d4;
    r3 = [(id)arg2 type];
    if (r3) goto label_0x443848;
    r4 = [(id)arg2 allTouches];
    r5 = [(id)r4 count];
    if (r5 hi 1) goto label_0x4436e4;
    if (g_data_0x88bf06 != 1) goto label_0x443844;
    g_data_0x890320 = (g_data_0x890320 + 1);
    g_data_0x88bf06 = 0;
    goto label_0x443844;
    if (g_data_0x88bf06 != 1) goto label_0x443848;
    g_data_0x890320 = (g_data_0x890320 + 1);
    g_data_0x88bf06 = 0;
    goto label_0x443848;

label_0x4436e4: ;
    r6 = [(id)r4 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r6) goto label_0x443800;

label_0x443708: ;
    if ((*v8) == (*v8)) goto label_0x443718;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x443718: ;
    r8 = [v8[0] phase];
    if (r8 hi 2) goto label_0x443748;
    if (0 hi 1) goto label_0x443744;
    (v29 - 0xb0)[0] = v8[0];

label_0x443744: ;
    if ((0 + 1) < r6) goto label_0x44370c;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r9) goto label_0x443708;
    if ((0 + 1) != 2) goto label_0x443804;
    r10 = [(*v8) window];
    r11 = [(v29 - 0xb0) window];
    if (!r10) goto label_0x443814;
    if (r10 != r11) goto label_0x443814;
    r12 = [(id)r10 class];
    r13 = DY_SDK_CALL(NSStringFromClass, r12, &local_0x40, &local_0x80);
    r14 = [(id)r13 containsString:@"TextEffects"];
    if ((r14 & 1)) goto label_0x4437ec;
    r15 = [(id)r13 containsString:@"Keyboard"];
    if ((r15 & 1)) goto label_0x4437ec;
    r16 = [(id)r13 containsString:@"StatusBar"];
    if (!r16) goto label_0x443878;
    if (g_data_0x88bf06 != 1) goto label_0x4437f8;
    g_data_0x890320 = (g_data_0x890320 + 1);
    g_data_0x88bf06 = 0;
    goto label_0x443820;
    if (g_data_0x88bf06 != 1) goto label_0x443828;
    g_data_0x890320 = (g_data_0x890320 + 1);
    g_data_0x88bf06 = 0;
    goto label_0x443828;
    if (g_data_0x88bf06 != 1) goto label_0x443820;
    g_data_0x890320 = (g_data_0x890320 + 1);
    g_data_0x88bf06 = 0;

label_0x443828: ;

label_0x443830: ;
    if ((8 - 8) != -8) goto label_0x443830;

label_0x44384c: ;
    if (!g_data_0x890328) goto label_0x443860;
    r17 = (g_data_0x890328)(arg0, arg1, arg2);
    if ((*stack_chk_guard) != g_data_0x890328) goto label_0x443964;
    return arg0;
    r18 = [(*v8) locationInView:(8 - 8)];
    r19 = [(v29 - 0xb0) locationInView:(v29 - 0xb0)];
    if (!(g_data_0x88bf06 & 1)) goto label_0x44390c;
    r20 = DY_SDK_CALL(hypot, r19, arg1, (v29 - 0xb0));
    r21 = DY_SDK_CALL(hypot, r20, arg1, (v29 - 0xb0));
    r22 = DY_SDK_CALL(hypot, r21, arg1, (v29 - 0xb0));
    r23 = DY_SDK_CALL(hypot, r22, arg1, (v29 - 0xb0));
    if ((d9 - (d11 - d14)) <= 18) goto label_0x4437f8;
    g_data_0x890320 = (g_data_0x890320 + 1);
    g_data_0x88bf06 = 0;
    goto label_0x4437f8;

label_0x44390c: ;
    g_data_0x88bf06 = 1;
    g_data_0x890320 = (g_data_0x890320 + 1);
    r24 = DY_SDK_CALL(dispatch_time, 0, 0x1908b100);
    r25 = DY_SDK_CALL(dispatch_after, r24, dispatch_main_q, &local_0x18);
    goto label_0x4437f8;

label_0x443964: ;

label_0x4436d4: ;
label_0x44370c: ;
label_0x443748: ;
label_0x4437ec: ;
label_0x4437f8: ;
label_0x443800: ;
label_0x443804: ;
label_0x443814: ;
label_0x443820: ;
label_0x443844: ;
label_0x443848: ;
label_0x443860: ;
label_0x443878: ;
    return (DYVal)DYVal();
}

// [0x443968..0x443a4c] // Refs: UIImpactFeedbackGenerator
DYVal hook_or_fn_0x443968(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    if (g_data_0x88bf06 != 1) goto label_0x443a44;
    if (g_data_0x890320 != arg0[0x20]) goto label_0x443a44;
    g_data_0x88bf06 = 0;
    r1 = hook_or_fn_0x4435e8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x443a44;
    if ((g_data_0x88bf05 & 1)) goto label_0x443a44;
    if (!*0x890260) goto label_0x443a18;
    if (!g_data_0x890258) goto label_0x443a0c;
    r2 = [(id)g_data_0x890258 isHidden];
    if ((r2 & 1)) goto label_0x443a0c;
    r3 = [*0x890260 viewIfLoaded];
    r4 = [(id)r3 window];
    if (r4) goto label_0x443a44;

label_0x443a0c: ;
    *0x890260 = /* weak */ 0;
    r5 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r6 = [(id)r5 impactOccurred];
    r7 = hook_or_fn_0x3812a4(r5, 0, 1);
    if (!r7) goto label_0x443a44;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x443a4c, 1);

label_0x443a44: ;
    return v0;

label_0x443a18: ;
    return (DYVal)DYVal();
}

// [0x443a4c..0x443c1c] // GlobalBlock struct @ 0x74c778 | Refs: DAIVideoExtractor, DIQPNoKeyWindow, DIQuickPanelSheetVC, TKKSChatBackingState
DYVal __global_block_invoke_0x443a4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x4412bc(v30, arg1, arg2, arg3);
    if (!*0x890260) goto label_0x443a9c;
    r2 = [*0x890260 dismissSheet];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x443c18;
    return *0x890260;

label_0x443a9c: ;
    r3 = [DAIVideoExtractor activeKeyWindow];
    r4 = [(id)r3 windowScene];
    if (!r4) goto label_0x443adc;
    r5 = [[DIQPNoKeyWindow alloc] initWithWindowScene:r4];
    goto label_0x443b98;
    r6 = UIApplication.sharedApplication;
    r7 = [(id)r6 connectedScenes];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r8) goto label_0x443b58;

label_0x443b14: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x443b24;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x443b24: ;
    r10 = [UIWindowScene class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x443b44;
    r12 = [v8[0] activationState];
    if (!r12) goto label_0x443b60;
    if ((0 + 1) < r8) goto label_0x443b18;
    r13 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x443b14;
    goto label_0x443b6c;
    if (v8[0]) goto label_0x443ac8;
    r14 = UIScreen.mainScreen;
    r15 = [(id)r14 bounds];
    r16 = [[DIQPNoKeyWindow alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r17 = [UIColor clearColor];
    r18 = [(id)r16 setBackgroundColor:r17];
    r19 = [(id)r16 setWindowLevel:r17];
    r20 = [(id)r16 setAllowKeyInput:0];
    r21 = [DIQuickPanelSheetVC new];
    r22 = [(id)r16 setRootViewController:r21];
    *0x890258 = /* weak */ r21;
    r23 = [(id)r16 setHidden:0];
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x443c18;
    return r3;

label_0x443c18: ;

label_0x443ac8: ;
label_0x443adc: ;
label_0x443b18: ;
label_0x443b44: ;
label_0x443b58: ;
label_0x443b60: ;
label_0x443b6c: ;
label_0x443b98: ;
    return (DYVal)DYVal();
}

// [0x443c1c..0x443c3c] // GlobalBlock struct @ 0x74c7f8
DYVal __global_block_invoke_0x443c1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x4435e8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x443c34;
    return hook_or_fn_0x443504(r1, arg1, arg2, arg3);

label_0x443c34: ;
    return v0;
}

// [0x443c3c..0x443c64] // GlobalBlock struct @ 0x74c7d8
DYVal __global_block_invoke_0x443c3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    g_data_0x88bf05 = 0;
    r1 = hook_or_fn_0x4435e8(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x443c5c;
    return hook_or_fn_0x443504(r1, arg1, arg2, arg3);

label_0x443c5c: ;
    return v0;
}

// [0x443c64..0x443c68] // GlobalBlock struct @ 0x74c7b8
DYVal __global_block_invoke_0x443c64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88bf05 = 1;
    g_data_0x890268 = 0;
    g_data_0x890320 = (g_data_0x890320 + 1);
    return arg0;
}

// [0x443c68..0x443c6c] // GlobalBlock struct @ 0x74c798
DYVal __global_block_invoke_0x443c68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88bf05 = 1;
    g_data_0x890268 = 0;
    g_data_0x890320 = (g_data_0x890320 + 1);
    return arg0;
}

// [0x443c6c..0x443ca0] // Refs: NSThread
DYVal hook_or_fn_0x443c6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x443c8c;
    return __global_block_invoke_0x443ca0(r1, arg1, arg2, arg3);
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x443ca0, arg2, arg3);

label_0x443c8c: ;
    return (DYVal)DYVal();
}

// [0x443ca0..0x443dd0] // GlobalBlock struct @ 0x74c758
DYVal __global_block_invoke_0x443ca0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0;
    if (0x890258) goto label_0x443ce8;
    if ((*stack_chk_guard) != g_data_0x890258) goto label_0x443dcc;
    return *0x890260;
    r1 = hook_or_fn_0x4412bc(*0x890260, arg1, arg2, arg3);
    if (!*0x890260) goto label_0x443d2c;
    r2 = [*0x890260 dismissSheet];
    if ((*stack_chk_guard) != g_data_0x890258) goto label_0x443dcc;
    return *0x890260;

label_0x443d2c: ;
    if (!g_data_0x890258) goto label_0x443cd8;
    r3 = [(id)g_data_0x890258 windowScene];
    r4 = [(id)g_data_0x890258 setHidden:1];
    r5 = [(id)g_data_0x890258 setRootViewController:0];
    g_data_0x890258 = 0;
    r6 = [(id)r3 windows];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r7) goto label_0x443dc0;

label_0x443d7c: ;
    if ((*v8) == (*v8)) goto label_0x443d8c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [(*v8)[0] windowLevel];
    if (d0 != d8) goto label_0x443da4;
    r10 = [(*v8)[0] isHidden];
    if (!(r10 & 1)) goto label_0x443dbc;
    if ((0 + 1) < r7) goto label_0x443d80;
    r11 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x443d7c;
    goto label_0x443dc0;
    r12 = [(*v8)[0] makeKeyWindow];
    goto label_0x443cd8;

label_0x443dcc: ;

label_0x443cd8: ;
label_0x443ce8: ;
label_0x443d80: ;
label_0x443d8c: ;
label_0x443da4: ;
label_0x443dbc: ;
label_0x443dc0: ;
    return (DYVal)DYVal();
}

// [0x443dd0..0x443f8c] // Refs: DAIVideoExtractor, DIQPNoKeyWindow, DIQuickPanelSheetVC, TKKSChatBackingState
DYVal hook_or_fn_0x443dd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x4412bc(arg0, v30, arg2, arg3);
    if (!*0x890260) goto label_0x443e04;
    r2 = [*0x890260 dismissSheet];

label_0x443e04: ;
    r3 = [DAIVideoExtractor activeKeyWindow];
    r4 = [(id)r3 windowScene];
    if (!r4) goto label_0x443e44;
    r5 = [[DIQPNoKeyWindow alloc] initWithWindowScene:r4];
    goto label_0x443efc;
    r6 = UIApplication.sharedApplication;
    r7 = [(id)r6 connectedScenes];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r8) goto label_0x443ebc;

label_0x443e7c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x443e8c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [UIWindowScene class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r10);
    if (!(r11 & 1)) goto label_0x443ea8;
    r12 = [(*v8)[0] activationState];
    if (!r12) goto label_0x443ec4;
    if ((0 + 1) < r8) goto label_0x443e80;
    r13 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r13) goto label_0x443e7c;
    goto label_0x443ed0;
    if ((*v8)[0]) goto label_0x443e30;
    r14 = UIScreen.mainScreen;
    r15 = [(id)r14 bounds];
    r16 = [[DIQPNoKeyWindow alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r17 = [UIColor clearColor];
    r18 = [(id)r16 setBackgroundColor:r17];
    r19 = [(id)r16 setWindowLevel:r17];
    r20 = [(id)r16 setAllowKeyInput:0];
    r21 = [DIQuickPanelSheetVC new];
    r22 = [(id)r21 setInitialPageTitle:arg0[0x20]];
    r23 = [(id)r16 setRootViewController:r21];
    *0x890258 = /* weak */ r21;
    r24 = [(id)r16 setHidden:0];
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x443f88;
    return r3;

label_0x443f88: ;

label_0x443e30: ;
label_0x443e44: ;
label_0x443e80: ;
label_0x443e8c: ;
label_0x443ea8: ;
label_0x443ebc: ;
label_0x443ec4: ;
label_0x443ed0: ;
label_0x443efc: ;
    return (DYVal)DYVal();
}

// [0x444ab4..0x444ad4]
DYVal hook_or_fn_0x444ab4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] setFrame:CGRectMake(d0, d1, d2, d3)];
    return [arg0[0x20] setAlpha:0.0];
}

// [0x444ad4..0x444b04]
DYVal hook_or_fn_0x444ad4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] dismissGen];
    if (r1 != arg0[0x28]) goto label_0x444afc;
    return [arg0[0x20] setHidden:1];

label_0x444afc: ;
    return v0;
}

// [0x444b04..0x444b24]
DYVal hook_or_fn_0x444b04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] setFrame:CGRectMake(d0, d1, d2, d3)];
    return [arg0[0x20] setAlpha:1];
}

// [0x444b24..0x444b5c]
DYVal hook_or_fn_0x444b24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x20)) goto label_0x444b50;
    r1 = [(id)*(arg0 + 0x20) dismissGen];
    if (r1 != arg0[0x28]) goto label_0x444b50;
    r2 = [(id)*(arg0 + 0x20) dismissAnimated];

label_0x444b50: ;
    return *(arg0 + 0x20);
}

// [0x444b5c..0x444d14] // Refs: DIInsFloatingRepostBubbleView, NSNotificationCenter, UIView
DYVal hook_or_fn_0x444b5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x28, local_0x50, local_0x90;
    DYVal stack_chk_guard, v30, v4, v8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x444cfc;
    r2 = hook_or_fn_0x444d14(r1, v30, arg2, arg3);
    r3 = [(id)r2 removeObject:arg0];
    r4 = hook_or_fn_0x444d60(r2, v30, arg0, arg3);
    r5 = [(id)r4 removeObjectForKey:arg0];
    r6 = hook_or_fn_0x444dac(r4, v30, arg0, arg3);
    r7 = [(id)r6 removeObjectForKey:arg0];
    r8 = [(id)g_data_0x890360 allObjects];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r9) goto label_0x444ccc;

label_0x444c08: ;
    if ((*v8) == g_data_0x890000) goto label_0x444c18;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);
    r11 = [DIInsFloatingRepostBubbleView class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r11);
    if (!(r12 & 1)) goto label_0x444cb4;
    r13 = [(*v8)[0] itemID];
    r14 = [(id)r13 isEqualToString:arg0];
    if (!r14) goto label_0x444cb0;
    r15 = [(*v8)[0] stopFloatingAnimation];
    r16 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    if ((0 + 1) < r9) goto label_0x444c0c;
    r17 = [(id)r8 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r17) goto label_0x444c08;
    r18 = hook_or_fn_0x3e5f94(arg0, 0, &local_0x50, &local_0x90);
    r19 = NSNotificationCenter.defaultCenter;
    r20 = [(id)r19 postNotificationName:@"DIInsRepostStateChangedNotification" object:arg0];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x444d10;
    return arg0;

label_0x444d10: ;

label_0x444c0c: ;
label_0x444c18: ;
label_0x444cb0: ;
label_0x444cb4: ;
label_0x444ccc: ;
label_0x444cfc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsRepostToastView

@implementation DIInsRepostToastView

// [0x443f8c..0x4444c4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x4444b8;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerRadius:28];
    r6 = [(id)r1 layer];
    r7 = [(id)r6 setCornerCurve:(*kCACornerCurveContinuous)];
    r8 = [UIColor blackColor];
    r9 = [(id)r8 CGColor];
    r10 = [(id)r1 layer];
    r11 = [(id)r10 setShadowColor:r9];
    r12 = [(id)r1 layer];
    r13 = [(id)r12 setShadowOpacity:r9];
    r14 = [(id)r1 layer];
    r15 = [(id)r14 setShadowRadius:r9];
    r16 = [(id)r1 layer];
    r17 = [(id)r16 setShadowOffset:r9];
    r18 = hook_or_fn_0x45f1dc(0, 0, r9);
    r19 = [[UIVisualEffectView alloc] initWithEffect:r18];
    r1->_blurView = r19;
    r20 = [r1->_blurView setClipsToBounds:1];
    r21 = [r1->_blurView layer];
    r22 = [(id)r21 setCornerRadius:28];
    r23 = [r1->_blurView layer];
    r24 = [(id)r23 setCornerCurve:(*kCACornerCurveContinuous)];
    r25 = hook_or_fn_0x45a5f0(r23, 0, (*kCACornerCurveContinuous));
    r26 = [r1->_blurView layer];
    r27 = [(id)r26 setBorderWidth:0.6];
    r28 = [UIColor colorWithWhite:(*kCACornerCurveContinuous) alpha:v3];
    r29 = [(id)r28 CGColor];
    r30 = [r1->_blurView layer];
    r31 = [(id)r30 setBorderColor:r29];
    r32 = hook_or_fn_0x45f55c(r1->_blurView, 0, 0);
    r33 = [(id)r1 addSubview:r1->_blurView];
    r34 = [UIView new];
    r1->_tintOverlay = r34;
    r35 = hook_or_fn_0x45a5f0(r1->_tintOverlay, 0, r1->_blurView);
    r36 = [UIColor colorWithWhite:r1->_blurView alpha:v3];
    r37 = [r1->_tintOverlay setBackgroundColor:r36];
    r38 = [r1->_tintOverlay setUserInteractionEnabled:0];
    r39 = [r1->_blurView contentView];
    r40 = [(id)r39 addSubview:r1->_tintOverlay];
    r41 = [UIColor colorWithRed:r1->_tintOverlay green:v3 blue:v4 alpha:v5];
    if (!r41) goto label_0x444254;
    goto label_0x444268;
    r42 = [UIColor whiteColor];
    r43 = hook_or_fn_0x41aee8(r42, 0, r1->_tintOverlay);
    r44 = [NSString stringWithFormat:@"rpchk2|%@|%.1f"];
    r45 = hook_or_fn_0x41afb8(r43, 0, @"rpchk2|%@|%.1f");
    r46 = [(id)r45 objectForKey:r44];
    if (!r46) goto label_0x4442d4;
    goto label_0x444330;

label_0x4442d4: ;
    r47 = hook_or_fn_0x41b148(/* Embedded Asset: Resources/asset_png_27_0x60f243.png */ &kAsset_0x60f243, 827);
    r48 = hook_or_fn_0x41b1a4(r47, r42, 0);
    if (!r48) goto label_0x444330;
    r49 = hook_or_fn_0x41afb8(r47, r42, 0);
    r50 = [(id)r49 setObject:r48 forKey:r44];
    r51 = [[UIImageView alloc] initWithImage:r48];
    r1->_iconView = r51;
    r52 = [r1->_iconView setContentMode:1];
    r53 = [r1->_iconView setUserInteractionEnabled:0];
    r54 = [r1->_blurView contentView];
    r55 = [(id)r54 addSubview:r1->_iconView];
    r56 = [UILabel new];
    r1->_titleLabel = r56;
    r57 = [r1->_titleLabel setText:@"已转发"];
    r58 = [UIFont systemFontOfSize:@"已转发" weight:r44];
    r59 = [r1->_titleLabel setFont:r58];
    r60 = [r1->_titleLabel setTextColor:r41];
    r61 = [r1->_titleLabel setUserInteractionEnabled:0];
    r62 = [r1->_blurView contentView];
    r63 = [(id)r62 addSubview:r1->_titleLabel];
    r64 = [UIButton buttonWithType:1];
    r1->_undoButton = r64;
    r65 = [r1->_undoButton setTitle:@"撤销" forState:0];
    r66 = [r1->_undoButton setTitleColor:r41 forState:0];
    r67 = [UIFont systemFontOfSize:r41 weight:0];
    r68 = [r1->_undoButton titleLabel];
    r69 = [(id)r68 setFont:r67];
    r70 = [r1->_undoButton setContentHorizontalAlignment:2];
    r71 = [r1->_undoButton addTarget:r1 action:@selector(handleUndoTap) forControlEvents:64];
    r72 = [r1->_blurView contentView];
    r73 = [(id)r72 addSubview:r1->_undoButton];
    r74 = [[UISwipeGestureRecognizer alloc] initWithTarget:r1 action:@selector(dismissAnimated)];
    r75 = [(id)r74 setDirection:4];
    r76 = [(id)r1 addGestureRecognizer:r74];

label_0x4444b8: ;
    return r1;

label_0x444254: ;
label_0x444268: ;
label_0x444330: ;
    return (id)DYVal();
}

// [0x4444c4..0x4445f4]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self blurView];
    r4 = [(id)r3 setFrame:CGRectMake(d0, d1, d2, d3)];
    r5 = [self blurView];
    r6 = hook_or_fn_0x45f670(r5, @selector(layoutSubviews));
    r7 = [self tintOverlay];
    r8 = [(id)r7 setFrame:CGRectMake(28, d1, d2, d3)];
    r9 = [self iconView];
    r10 = [(id)r9 setFrame:CGRectMake(24, d1, 24, 24)];
    r11 = [self titleLabel];
    r12 = [(id)r11 setFrame:CGRectMake(60, d1, 160, 20)];
    r13 = [self undoButton];
    r14 = [(id)r13 setFrame:CGRectMake((d9 + -24), 0.0, 64, 20)];
    return;
}

// [0x4445f4..0x444670]
- (void)handleUndoTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = hook_or_fn_0x45c5d0(self);
    if (!r1) goto label_0x44461c;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];

label_0x44461c: ;
    r4 = [self targetItemID];
    r5 = [self onUndoBlock];
    r6 = [self setOnUndoBlock:0];
    r7 = [self dismissAnimated];
    r8 = [(id)r4 length];
    if (!r8) goto label_0x444658;
    r9 = hook_or_fn_0x444b5c(r4, 0);

label_0x444658: ;
    if (!r5) goto label_0x444660;
    (r5[0x10])(r5);
    return;
    return;

label_0x444660: ;
    return;
}

// [0x444670..0x444844]
- (void)showInWindow:(id)showInWindow itemID:(id)itemID onUndo:(id /* block */)onUndo {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x30, local_0x38;
    DYVal v5, v6, v7;
    if (!showInWindow) goto label_0x444824;
    r1 = [self setTargetItemID:itemID];
    r2 = [self setOnUndoBlock:onUndo];
    r3 = [self dismissGen];
    r4 = [self setDismissGen:(r3 + 1)];
    r5 = showInWindow.bounds;
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, (r3 + 1), itemID);
    r7 = [showInWindow safeAreaInsets];
    r8 = [self superview];
    if (r8 == showInWindow) goto label_0x444720;
    r9 = [showInWindow addSubview:self];
    r10 = [showInWindow bringSubviewToFront:self];
    r11 = [self layer];
    r12 = [(id)r11 removeAllAnimations];
    r13 = [self setHidden:0];
    r14 = [self setFrame:CGRectMake(16, -72, 20, 56)];
    r15 = [self setAlpha:0.0];
    r16 = [self setNeedsLayout];
    r17 = [self layoutIfNeeded];
    r18 = NSNotificationCenter.defaultCenter;
    r19 = [(id)r18 postNotificationName:@"DIInsRepostToastVisibilityChanged" object:kCFBooleanTrue];
    r20 = [UIView animateWithDuration:6 delay:&local_0x38 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    *&local_0x30 = /* weak */ self;
    r21 = DY_SDK_CALL(dispatch_time, 0, 0xcaa7e200, 6, &local_0x38);
    r22 = DY_SDK_CALL(dispatch_after, r21, dispatch_main_q, &local_0x0, &local_0x38);
    return;

label_0x444720: ;
label_0x444824: ;
    return;
}

// [0x444844..0x444918]
- (void)dismissAnimated {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x38, local_0x8;
    DYVal v5, v6;
    r1 = [self dismissGen];
    r2 = [self setDismissGen:(r1 + 1)];
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 postNotificationName:@"DIInsRepostToastVisibilityChanged" object:kCFBooleanFalse];
    r5 = [self frame];
    r6 = [UIView animateWithDuration:0x10004 delay:&local_0x38 options:&local_0x8 animations:v5 completion:v6];
    return;
}

// [0x444918..0x444924]
- (id)blurView {
    return self->_blurView;
}

// [0x444924..0x444950]
- (void)setBlurView:(id)blurView {
    self->_blurView = blurView;
    return;
}

// [0x444950..0x44495c]
- (id)tintOverlay {
    return self->_tintOverlay;
}

// [0x44495c..0x444988]
- (void)setTintOverlay:(id)tintOverlay {
    self->_tintOverlay = tintOverlay;
    return;
}

// [0x444988..0x444994]
- (id)iconView {
    return self->_iconView;
}

// [0x444994..0x4449c0]
- (void)setIconView:(id)iconView {
    self->_iconView = iconView;
    return;
}

// [0x4449c0..0x4449cc]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x4449cc..0x4449f8]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x4449f8..0x444a04]
- (id)undoButton {
    return self->_undoButton;
}

// [0x444a04..0x444a30]
- (void)setUndoButton:(id)undoButton {
    self->_undoButton = undoButton;
    return;
}

// [0x444a30..0x444a3c]
- (id)targetItemID {
    return self->_targetItemID;
}

// [0x444a3c..0x444a48]
- (void)setTargetItemID:(id)targetItemID {
    self->_targetItemID = targetItemID;
    return;
}

// [0x444a48..0x444a54]
- (id /* block */)onUndoBlock {
    return self->_onUndoBlock;
}

// [0x444a54..0x444a60]
- (void)setOnUndoBlock:(id /* block */)onUndoBlock {
    self->_onUndoBlock = onUndoBlock;
    return;
}

// [0x444a60..0x444a6c]
- (NSUInteger)dismissGen {
    return self->_dismissGen;
}

// [0x444a6c..0x444a78]
- (void)setDismissGen:(NSUInteger)dismissGen {
    self->_dismissGen = dismissGen;
    return;
}

// [0x444a78..0x444ab4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
