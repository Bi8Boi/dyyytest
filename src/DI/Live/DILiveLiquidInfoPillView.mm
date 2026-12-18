// ============================================================================
//  DILiveLiquidInfoPillView.mm
//  Subsystem : DI / Live
//  Hierarchy : DILiveLiquidInfoPillView : UIView
//  Layout    : Binary Class @ 0x888d88 | Instance Size: 80 bytes
//  Members   : 12 ivars, 12 properties, 37 methods, 61 helper/hook funcs
//  Pref Keys : DYInsLiveInRoomDurationAttachMode, DYInsLiveInRoomDurationLocked, DYInsLiveInRoomDurationPosX, DYInsLiveInRoomDurationPosY, DYInsLivePrestreamHideLandscape
//  Class Refs: AFDSnackBar, AWEFavoriteNoticeView, AWELiveNewPreStreamViewController, AWELivePrestreamGuideView, AWEPlayInteractionSnackBar, CALayer, DAILiveLocalGift, DAIVideoExtractor (+28 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x472fb8..0x472fe8]
DYVal hook_or_fn_0x472fb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*(arg0 + 0x20)) goto label_0x472fdc;
    r1 = hook_or_fn_0x472fe8(*(arg0 + 0x20), arg1, arg2, arg3);

label_0x472fdc: ;
    return *(arg0 + 0x20);
}

// [0x472fe8..0x473040]
DYVal hook_or_fn_0x472fe8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg0;
}

// [0x473040..0x473204] // Refs: DAIVideoExtractor, DITopDropMenuVC, DITopDropNoKeyWindow, UIColor
DYVal hook_or_fn_0x473040(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DY_SDK_CALL(CACurrentMediaTime, arg0, v30, arg2, arg3);
    if ((d0 - d1) <= 0.35) goto label_0x47307c;
    return r1;

label_0x47307c: ;
    g_data_0x8907f8 = d0;
    r2 = hook_or_fn_0x4412bc();
    if (!g_data_0x8907e8) goto label_0x4730b4;
    r3 = [(id)g_data_0x8907e8 rootViewController];
    r4 = [(id)r3 dismissAnimated];
    goto label_0x4731f8;

label_0x4730b4: ;
    if (!arg0[0x20]) goto label_0x4730c4;
    goto label_0x4730d8;
    r5 = [DAIVideoExtractor activeKeyWindow];

label_0x4730d8: ;
    r6 = [(id)r5 windowScene];
    if (!r5) goto label_0x473104;
    r7 = [(id)r5 bounds];
    r8 = DY_SDK_CALL(CGRectGetWidth, r7);
    goto label_0x47311c;

label_0x473104: ;
    r9 = UIScreen.mainScreen;
    r10 = [(id)r9 bounds];

label_0x47311c: ;
    if (!r6) goto label_0x473148;
    r11 = [[DITopDropNoKeyWindow alloc] initWithWindowScene:r6];
    goto label_0x473164;

label_0x473148: ;
    r12 = UIScreen.mainScreen;
    r13 = [(id)r12 bounds];
    r14 = [(id)r11 initWithFrame:CGRectMake(d0, d1, d2, d3)];

label_0x473164: ;
    r15 = [UIColor clearColor];
    r16 = [(id)r14 setBackgroundColor:r15];
    r17 = [(id)r14 setWindowLevel:r15];
    r18 = [DITopDropMenuVC new];
    r19 = [(id)r18 setAlignRight:(d9 >= d8)];
    r20 = [(id)r18 setAnchorTapY:(d9 >= d8)];
    r21 = [(id)r14 setRootViewController:r18];
    g_data_0x8907e8 = r14;
    r22 = [(id)r14 setHidden:0];
    r23 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r24 = [(id)r23 impactOccurred];

label_0x4731f8: ;
    return r5;

label_0x4730c4: ;
    return (DYVal)DYVal();
}

// [0x473204..0x4733d4] // Refs: AFDSnackBar, AWEFavoriteNoticeView, AWEPlayInteractionSnackBar, NSString
DYVal hook_or_fn_0x473204(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0;
    if (!arg0) goto label_0x4733c8;
    r1 = DY_SDK_CALL(CACurrentMediaTime, arg0, v30, arg2, arg3);
    if (d0 >= d1) goto label_0x473360;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AFDSnackBar"), arg2, arg3);
    if (!(r2 & 1)) goto label_0x473290;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(delegate), arg2, arg3);
    if (!(r3 & 1)) goto label_0x47334c;
    r4 = [(id)arg0 delegate];
    if (!r4) goto label_0x473350;
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, DY_SDK_CALL(NSClassFromString, @"AWEFavoriteNoticeView"), arg2, arg3);
    if (!(r5 & 1)) goto label_0x473350;
    goto label_0x473398;

label_0x473290: ;
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWEPlayInteractionSnackBar"));
    if (!(r6 & 1)) goto label_0x473360;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, @selector(snakeBarConfig));
    if (!(r7 & 1)) goto label_0x47333c;
    r8 = [(id)arg0 snakeBarConfig];
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r8, @selector(identifier));
    if (!(r9 & 1)) goto label_0x473338;
    r10 = [(id)r8 identifier];
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11);
    if (!(r12 & 1)) goto label_0x473334;
    r13 = [(id)r10 rangeOfString:@"favorite" options:1];
    if (r13 != 9223372036854775807) goto label_0x473394;
    r14 = [(id)r10 rangeOfString:@"collect" options:1];
    if (r14 != 9223372036854775807) goto label_0x473394;
    r15 = hook_or_fn_0x4733d4(arg0, 0, @"collect", 1);
    if (!(r15 & 1)) goto label_0x473360;
    goto label_0x47339c;

label_0x47334c: ;
    r16 = hook_or_fn_0x4733d4(arg0, 0);
    if ((r16 & 1)) goto label_0x47339c;
    r17 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88ad50);
    r18 = [(id)r17 boolValue];
    if (!r18) goto label_0x4733c8;
    goto label_0x4733b0;

label_0x4733b0: ;
    r19 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88ad50, 1);
    r20 = [(id)arg0 setHidden:1];
    r21 = [(id)arg0 setAlpha:d0];
    r22 = [(id)arg0 setUserInteractionEnabled:0];

label_0x4733c8: ;
    return arg0;

label_0x473334: ;
label_0x473338: ;
label_0x47333c: ;
label_0x473350: ;
label_0x473360: ;
label_0x473394: ;
label_0x473398: ;
label_0x47339c: ;
    return (DYVal)DYVal();
}

// [0x4733d4..0x4734bc] // Refs: UILabel
DYVal hook_or_fn_0x4733d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0) goto label_0x4734a0;
    if (arg1 hi 5) goto label_0x4734a0;
    r1 = [UILabel class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x473448;
    r3 = [(id)arg0 text];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x473444;
    r5 = [(id)r3 containsString:@"收藏"];
    if (!(r5 & 1)) goto label_0x473444;
    goto label_0x4734a0;
    r6 = [(id)arg0 subviews];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r7) goto label_0x473498;

label_0x473464: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x473474;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x4733d4((*v8)[0], (arg1 + 1));
    if ((r9 & 1)) goto label_0x473438;
    if ((0 + 1) < r7) goto label_0x473468;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x473464;
    if ((*stack_chk_guard) != (*v8)) goto label_0x4734b8;
    return 0;

label_0x4734b8: ;

label_0x473438: ;
label_0x473444: ;
label_0x473448: ;
label_0x473468: ;
label_0x473474: ;
label_0x473498: ;
label_0x4734a0: ;
    return (DYVal)DYVal();
}

// [0x474624..0x4746f4] // Refs: UIGlassEffect
DYVal hook_or_fn_0x474624(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal w1;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"effectWithStyle:", arg1, arg2, arg3);
    if (!DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x4746d0;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x4746d0;
    r3 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"UIGlassEffect"), r1, arg0);
    if (!r3) goto label_0x4746d0;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"setInteractive:", r1, arg0, arg3);
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4, arg0, arg3);
    if (!(r5 & 1)) goto label_0x474698;
    r6 = objc_msgSend(r3, r4, 1);

label_0x474698: ;
    r7 = DY_SDK_CALL(NSSelectorFromString, @"setTintColor:");
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r7);
    if (!(r8 & 1)) goto label_0x4746e4;
    r9 = objc_msgSend(r3, r7, 0);
    goto label_0x4746e4;
    goto label_0x4746c0;
    goto label_0x4746c0;

label_0x4746c0: ;
    if (w1 != 1) goto label_0x4746f0;
    r10 = DY_SDK_CALL(objc_begin_catch);
    r11 = DY_SDK_CALL(objc_end_catch, r10);
    r12 = hook_or_fn_0x45f0b4(1, 1);

label_0x4746e4: ;
    return r12;

label_0x4746f0: ;
    r13 = __Unwind_Resume();

label_0x4746d0: ;
    return (DYVal)DYVal();
}

// [0x4746f4..0x474850] // Refs: DKPromptContent, UIApplication, UIImage, UIWindowScene
DYVal hook_or_fn_0x4746f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [arg0[0x20] window];
    r2 = [(id)r1 windowScene];
    if (r2) goto label_0x4747c4;
    r3 = UIApplication.sharedApplication;
    r4 = [(id)r3 connectedScenes];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x4747b4;

label_0x474770: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x474780;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x474780: ;
    r7 = [v8[0] activationState];
    if (r7) goto label_0x4747a0;
    r8 = [UIWindowScene class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r8);
    if ((r9 & 1)) goto label_0x4747bc;
    if ((0 + 1) < r5) goto label_0x474774;
    r10 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x474770;

label_0x4747b4: ;
    goto label_0x4747c0;

label_0x4747c4: ;
    r11 = [DKPromptContent new];
    r12 = [(id)r11 setTone:1];
    r13 = [UIImage systemImageNamed:((arg0[0x28] == 0) ? @"clock" : arg0[0x28])];
    r14 = [(id)r11 setIcon:r13];
    r15 = [(id)r11 setTitle:((arg0[0x30] == 0) ? @"" : arg0[0x30])];
    r16 = hook_or_fn_0x02e570(r11, 0, @"dyins.live.duration");
    if ((*stack_chk_guard) != arg0[0x30]) goto label_0x47484c;
    return 0;

label_0x47484c: ;

label_0x474774: ;
label_0x4747a0: ;
label_0x4747bc: ;
label_0x4747c0: ;
    return (DYVal)DYVal();
}

// [0x474850..0x47487c]
DYVal hook_or_fn_0x474850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x47487c..0x474898]
DYVal hook_or_fn_0x47487c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

// [0x474e58..0x474e94] // Refs: NSThread
DYVal hook_or_fn_0x474e58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x8908d8)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x474e8c;
    return hook_or_fn_0x475d54(arg0, arg1, arg2, arg3);

label_0x474e8c: ;
    return v0;
}

// [0x474e94..0x474efc] // Refs: UIColor
DYVal hook_or_fn_0x474e94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x4797c0(arg2, arg1, arg2, arg3);
    if (!r1) goto label_0x474ee8;
    r2 = [UIColor clearColor];
    r3 = (g_data_0x8908e0)(arg0, arg1, r2, arg3);
    r4 = hook_or_fn_0x475d54(arg0, arg1, r2, arg3);
    goto label_0x474ef0;
    r5 = (g_data_0x8908e0)(arg0, arg1, arg2, arg3);

label_0x474ef0: ;
    return arg2;

label_0x474ee8: ;
    return (DYVal)DYVal();
}

// [0x474efc..0x474f6c] // Refs: UIColor
DYVal hook_or_fn_0x474efc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v30;
    r1 = hook_or_fn_0x4797c0(arg2, arg1, arg2, v30);
    if (!r1) goto label_0x474f50;
    r2 = [UIColor clearColor];
    r3 = (g_data_0x8908e8)(arg0, arg1, r2, v30);
    goto label_0x474f60;
    r4 = (g_data_0x8908e8)(arg0, arg1, arg2, v30);

label_0x474f60: ;
    return arg2;

label_0x474f50: ;
    return (DYVal)DYVal();
}

// [0x474f6c..0x474fdc] // Refs: CALayer
DYVal hook_or_fn_0x474f6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x4797c0(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x474fc8;
    r2 = hook_or_fn_0x47810c(arg0, @"degradeBreathLayer", arg2, arg3);
    r3 = [CALayer class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x474fbc;
    r5 = [(id)r2 setHidden:1];
    r6 = [(id)r2 setOpacity:1];

label_0x474fbc: ;
    return r2;

label_0x474fc8: ;
    return (g_data_0x8908f8)(r2, arg1, g_data_0x8908f8);
}

// [0x474fdc..0x475010]
DYVal hook_or_fn_0x474fdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4797c0(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x474ffc;
    return r1;

label_0x474ffc: ;
    return (g_data_0x890900)(arg0, arg1, g_data_0x890900);
}

// [0x475010..0x475044]
DYVal hook_or_fn_0x475010(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4797c0(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x475030;
    return r1;

label_0x475030: ;
    return (g_data_0x890908)(arg0, arg1, g_data_0x890908);
}

// [0x475044..0x475078]
DYVal hook_or_fn_0x475044(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4797c0(arg2, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x47506c;
    return (g_data_0x890910)(arg0, arg1, arg2, arg3);

label_0x47506c: ;
    return arg2;
}

// [0x475078..0x4750b4] // Refs: NSThread
DYVal hook_or_fn_0x475078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890918)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x4750ac;
    return hook_or_fn_0x4761d4(arg0, arg1, arg2, arg3);

label_0x4750ac: ;
    return v0;
}

// [0x4750b4..0x475108] // Refs: NSThread
DYVal hook_or_fn_0x4750b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x4797b4(arg0, arg1, arg2, arg3);
    r2 = (g_data_0x890920)(arg0, arg1, arg2, arg3);
    r3 = [NSThread isMainThread];
    if (!r3) goto label_0x475100;
    return hook_or_fn_0x478274(arg0, arg1, arg2, arg3);

label_0x475100: ;
    return v0;
}

// [0x475108..0x475144] // Refs: NSThread
DYVal hook_or_fn_0x475108(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x890928)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47513c;
    return hook_or_fn_0x478274(arg0, arg1, arg2, arg3);

label_0x47513c: ;
    return v0;
}

// [0x475144..0x4751a4] // Refs: NSThread
DYVal hook_or_fn_0x475144(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x890930)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x475190;
    r3 = [(id)arg0 window];
    if (!r3) goto label_0x475198;
    return hook_or_fn_0x4761d4(arg0, arg1, arg2, arg3);

label_0x475190: ;
    return v0;

label_0x475198: ;
    return hook_or_fn_0x47855c();
}

// [0x4751a4..0x4751cc]
DYVal hook_or_fn_0x4751a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x47855c(arg0, arg1, arg2, arg3);
    return (g_data_0x890938)(arg0, arg1, g_data_0x890938, arg3);
}

// [0x4751cc..0x475218] // Refs: NSThread
DYVal hook_or_fn_0x4751cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x475204;
    r2 = hook_or_fn_0x47a438(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x47a554(r2, arg1, arg2, arg3);

label_0x475204: ;
    return (g_data_0x890948)(arg0, arg1, g_data_0x890948);
}

// [0x475218..0x475270] // Refs: NSThread
DYVal hook_or_fn_0x475218(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x890950)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x475268;
    r3 = hook_or_fn_0x47a438(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x47525c;
    r4 = hook_or_fn_0x47a554(r3, arg1, arg2, arg3);
    r5 = hook_or_fn_0x4761d4(r3, arg1, arg2, arg3);

label_0x47525c: ;
    return r3;

label_0x475268: ;
    return v0;
}

// [0x475270..0x4752c8] // Refs: NSThread
DYVal hook_or_fn_0x475270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x890958)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x4752c0;
    r3 = hook_or_fn_0x47a438(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4752b4;
    r4 = hook_or_fn_0x47a554(r3, arg1, arg2, arg3);
    r5 = hook_or_fn_0x4761d4(r3, arg1, arg2, arg3);

label_0x4752b4: ;
    return r3;

label_0x4752c0: ;
    return v0;
}

// [0x4752c8..0x475324] // Refs: NSThread
DYVal hook_or_fn_0x4752c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = (g_data_0x890960)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x47531c;
    r3 = hook_or_fn_0x47a438(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x47530c;
    r4 = hook_or_fn_0x47a554(r3, arg1, arg2, arg3);
    r5 = hook_or_fn_0x4761d4(r3, arg1, arg2, arg3);

label_0x47530c: ;
    r6 = hook_or_fn_0x3bb500();
    return r3;

label_0x47531c: ;
    return v0;
}

// [0x475324..0x47537c] // Refs: NSThread
DYVal hook_or_fn_0x475324(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x890968)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x475374;
    r3 = hook_or_fn_0x47a438(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x475364;
    r4 = hook_or_fn_0x4761d4(r3, arg1, arg2, arg3);

label_0x475364: ;
    r5 = hook_or_fn_0x3bb500();
    return r3;

label_0x475374: ;
    return v0;
}

// [0x47537c..0x4753e0] // Refs: NSThread
DYVal hook_or_fn_0x47537c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x890970)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x4753d8;
    r3 = hook_or_fn_0x47a438(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4753bc;
    r4 = hook_or_fn_0x47855c(r3, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x47a550, arg2, arg3);
    return r3;

label_0x4753d8: ;
    return v0;

label_0x4753bc: ;
    return (DYVal)DYVal();
}

// [0x4753e0..0x47543c]
DYVal hook_or_fn_0x4753e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    r1 = (g_data_0x890980)(arg0, arg1, arg2, arg3);
    *&local_0x28 = /* weak */ r1;
    r2 = DY_SDK_CALL(dispatch_time, 0, 0xee6b280, arg2, arg3);
    r3 = DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return r1;
}

// [0x47543c..0x475498]
DYVal hook_or_fn_0x47543c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    r1 = (g_data_0x890988)(arg0, arg1, arg2, arg3);
    *&local_0x28 = /* weak */ r1;
    r2 = DY_SDK_CALL(dispatch_time, 0, 0xee6b280, arg2, arg3);
    r3 = DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return r1;
}

// [0x475498..0x4754f4]
DYVal hook_or_fn_0x475498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    r1 = (g_data_0x890990)(arg0, arg1, arg2, arg3);
    *&local_0x28 = /* weak */ r1;
    r2 = DY_SDK_CALL(dispatch_time, 0, 0xee6b280, arg2, arg3);
    r3 = DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return r1;
}

// [0x4754f4..0x475550]
DYVal hook_or_fn_0x4754f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    r1 = (g_data_0x890998)(arg0, arg1, arg2, arg3);
    *&local_0x28 = /* weak */ r1;
    r2 = DY_SDK_CALL(dispatch_time, 0, 0xee6b280, arg2, arg3);
    r3 = DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return r1;
}

// [0x475550..0x475578]
DYVal hook_or_fn_0x475550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8909a0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a2f8(arg0, arg1, arg2, arg3);
}

// [0x475578..0x4755a0]
DYVal hook_or_fn_0x475578(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8909a8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a2f8(arg0, arg1, arg2, arg3);
}

// [0x4755a0..0x4755f4]
DYVal hook_or_fn_0x4755a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    DYVal v29;
    r1 = (g_data_0x8909b0)(arg0, arg1, arg2, arg3);
    *(v29 - 0x18) = /* weak */ arg0;
    r2 = DY_SDK_CALL(dispatch_time, 0, 0xbebc200, arg2, arg3);
    r3 = DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return (v29 - 0x18);
}

// [0x4755f4..0x475654]
DYVal hook_or_fn_0x4755f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    DYVal v29;
    r1 = (g_data_0x8909b8)(arg0, arg1, arg2, arg3);
    *(v29 - 0x18) = /* weak */ arg0;
    r2 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return r1;
}

// [0x475654..0x47567c]
DYVal hook_or_fn_0x475654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8909c0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a2f8(arg0, arg1, arg2, arg3);
}

// [0x47567c..0x4756a4]
DYVal hook_or_fn_0x47567c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8909c8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a2f8(arg0, arg1, arg2, arg3);
}

// [0x4756a4..0x4756cc]
DYVal hook_or_fn_0x4756a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x8909d0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a2f8(arg0, arg1, arg2, arg3);
}

// [0x4756cc..0x475730]
DYVal hook_or_fn_0x4756cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x47a228(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x475718;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x475718;
    r3 = [(id)r1 view];
    r4 = hook_or_fn_0x47a2dc(r3, arg1, arg2, arg3);

label_0x475718: ;
    return (g_data_0x8909d8)(arg0, arg1);
    return r1;
}

// [0x475730..0x475794]
DYVal hook_or_fn_0x475730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x47a228(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x47577c;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x47577c;
    r3 = [(id)r1 view];
    r4 = hook_or_fn_0x47a2dc(r3, arg1, arg2, arg3);

label_0x47577c: ;
    return (g_data_0x8909e0)(arg0, arg1);
    return r1;
}

// [0x475794..0x4757f8]
DYVal hook_or_fn_0x475794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x47a228(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4757e0;
    r2 = [(id)r1 isViewLoaded];
    if (!r2) goto label_0x4757e0;
    r3 = [(id)r1 view];
    r4 = hook_or_fn_0x47a2dc(r3, arg1, arg2, arg3);

label_0x4757e0: ;
    return (g_data_0x8909e8)(arg0, arg1);
    return r1;
}

// [0x4757f8..0x475854]
DYVal hook_or_fn_0x4757f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    r1 = (g_data_0x8909f8)(arg0, arg1, arg2, arg3);
    *&local_0x28 = /* weak */ r1;
    r2 = DY_SDK_CALL(dispatch_time, 0, 0xee6b280, arg2, arg3);
    r3 = DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, &local_0x0, arg3);
    return r1;
}

// [0x475854..0x47587c]
DYVal hook_or_fn_0x475854(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890a00)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a148(arg0, arg1, arg2, arg3);
}

// [0x47587c..0x4758a4]
DYVal hook_or_fn_0x47587c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890a08)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a148(arg0, arg1, arg2, arg3);
}

// [0x4758a4..0x4758cc]
DYVal hook_or_fn_0x4758a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890a10)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x47a148(arg0, arg1, arg2, arg3);
}

// [0x4758cc..0x47598c] // Refs: NSThread, UIViewController
DYVal hook_or_fn_0x4758cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    r1 = (g_data_0x890a18)(arg0, arg1, arg2, arg3);
    r2 = [NSThread isMainThread];
    if (!r2) goto label_0x475984;
    r3 = hook_or_fn_0x477af8(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x475984;
    r4 = hook_or_fn_0x47810c(arg0, @"audienceViewController", arg2, arg3);
    r5 = [UIViewController class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5, arg2, arg3);
    if (!(r6 & 1)) goto label_0x475938;
    r7 = [(id)r4 isViewLoaded];

label_0x475938: ;
    r8 = [((r7 != 0) ? r4 : arg0) view];
    if (!r8) goto label_0x475974;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, r8, 0x88bf23);
    if (!r9) goto label_0x475974;
    r10 = hook_or_fn_0x4774c4(r9, 0x88bf23);
    return r4;

label_0x475984: ;
    return v0;

label_0x475974: ;
    return (DYVal)DYVal();
}

// [0x47598c..0x4759c8]
DYVal hook_or_fn_0x47598c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890a28)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 view];
    r3 = hook_or_fn_0x479c9c(r2, arg0, arg2, arg3);
    return r2;
}

// [0x4759c8..0x475a04]
DYVal hook_or_fn_0x4759c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890a30)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 view];
    r3 = hook_or_fn_0x479c9c(r2, arg0, arg2, arg3);
    return r2;
}

// [0x475a04..0x475a40]
DYVal hook_or_fn_0x475a04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890a38)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 view];
    r3 = hook_or_fn_0x479c9c(r2, arg0, arg2, arg3);
    return r2;
}

// [0x475a40..0x475a7c]
DYVal hook_or_fn_0x475a40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x890a40)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 view];
    r3 = hook_or_fn_0x479c9c(r2, arg0, arg2, arg3);
    return r2;
}

// [0x475a7c..0x475ac4]
DYVal hook_or_fn_0x475a7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x890a48)(arg0, arg1, arg2, arg3);
    r1 = [(id)arg0 view];
    r2 = hook_or_fn_0x479c9c(r1, ((arg2 == 0) ? arg0 : arg2), arg2, arg3);
    return r1;
}

// [0x475ac4..0x475b0c]
DYVal hook_or_fn_0x475ac4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    return (g_data_0x890a50)(arg0, arg1, arg2, arg3);
    r1 = [(id)arg0 view];
    r2 = hook_or_fn_0x479c9c(r1, ((arg2 == 0) ? arg0 : arg2), arg2, arg3);
    return r1;
}

// [0x475b0c..0x475b34]
DYVal hook_or_fn_0x475b0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x890a58)(arg0, arg1, arg2, arg3);
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x47a144, arg2, arg3);
}

// [0x475b34..0x475c04]
DYVal hook_or_fn_0x475b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v4;
    r1 = (g_data_0x890a68)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x47810c(arg0, @"room", arg2, arg3);
    if (!r2) goto label_0x475b80;
    goto label_0x475bb0;

label_0x475b80: ;
    r3 = hook_or_fn_0x47810c(r2, @"roomService");
    r4 = hook_or_fn_0x47810c(r3, @"roomModel");
    r5 = hook_or_fn_0x478984(r4, @"roomModel");
    r6 = [(id)r5 length];
    if (!r6) goto label_0x475bd4;
    r7 = hook_or_fn_0x479c9c(0, r4);

label_0x475bd4: ;
    if (v4 < 1) goto label_0x475bf4;
    r8 = hook_or_fn_0x478544();
    if (!r8) goto label_0x475bf4;
    r9 = hook_or_fn_0x479adc(v4, r5, @"seqlist.trueValue");
    return r4;

label_0x475bb0: ;
label_0x475bf4: ;
    return (DYVal)DYVal();
}

// [0x475c04..0x475c5c] // GlobalBlock struct @ 0x74e7f0 | Keys: DYInsLivePrestreamHideLandscape
DYVal __global_block_invoke_0x475c04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsLivePrestreamHideLandscape", @"隐藏直播预览旋转方向图标", @"隐藏推荐流直播预览页「点击进入直播间」右侧的横竖屏方向切换圆钮。", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x475c5c, @"隐藏推荐流直播预览页「点击进入直播间」右侧的横竖屏方向切换圆钮。", arg3);
    return r1;
}

// [0x475c5c..0x475c60] // GlobalBlock struct @ 0x74e810
DYVal __global_block_invoke_0x475c5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x475c60(arg0, arg1, arg2, arg3);
}

// [0x475c60..0x475c78]
DYVal hook_or_fn_0x475c60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x475c78, arg2, arg3);
}

// [0x475c78..0x475d54] // GlobalBlock struct @ 0x74e9b0
DYVal __global_block_invoke_0x475c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = [(id)g_data_0x890880 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (!r2) goto label_0x475ce0;

label_0x475cb4: ;
    if ((*v8) == g_data_0x890000) goto label_0x475cc4;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x475d54((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x475cb8;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xb8) count:16];
    if (r5) goto label_0x475cb4;
    r6 = [(id)g_data_0x890888 allObjects];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r7) goto label_0x475d38;

label_0x475d0c: ;
    if ((*v8) == g_data_0x890000) goto label_0x475d1c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x4761d4((*v8)[0]);
    if ((0 + 1) < r7) goto label_0x475d10;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r10) goto label_0x475d0c;
    r11 = hook_or_fn_0x4774c4(r6, &local_0x0, &local_0x88);
    if ((*stack_chk_guard) != (*v8)) goto label_0x475d50;
    return r11;

label_0x475d50: ;

label_0x475cb8: ;
label_0x475cc4: ;
label_0x475ce0: ;
label_0x475d10: ;
label_0x475d1c: ;
label_0x475d38: ;
    return (DYVal)DYVal();
}

// [0x475d54..0x4761d4] // Refs: AWELivePrestreamGuideView, CALayer, NSHashTable, NSNumber
DYVal hook_or_fn_0x475d54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    if (!arg0) goto label_0x4761c8;
    if (g_data_0x890880) goto label_0x475da0;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x890880 = r1;
    r2 = [(id)g_data_0x890880 addObject:arg0];
    r3 = [(id)arg0 viewWithTag:0xf0492];
    r4 = hook_or_fn_0x4797c0(r3, v30, 0xf0492, arg3);
    if (!(r4 & 1)) goto label_0x475fd0;
    r5 = [(id)arg0 bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, v30, 0xf0492, arg3);
    r7 = [(id)arg0 bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30, 0xf0492, arg3);
    if (d9 > 60) goto label_0x4761c4;
    r9 = hook_or_fn_0x4797cc(r8, v30, 0xf0492, arg3);
    r10 = [UIColor clearColor];
    r11 = [(id)arg0 setBackgroundColor:r10];
    r12 = [(id)arg0 layer];
    r13 = [(id)r12 setBorderWidth:0.0];
    r14 = [(id)arg0 layer];
    r15 = [(id)r14 setCornerRadius:0.0];
    r16 = [(id)arg0 setClipsToBounds:1];
    r17 = [(id)arg0 layer];
    r18 = [(id)r17 setCornerCurve:(*kCACornerCurveContinuous)];
    r19 = hook_or_fn_0x47810c(arg0, @"bgView", (*kCACornerCurveContinuous), arg3);
    r20 = [UIView class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, r19, r20, (*kCACornerCurveContinuous), arg3);
    if (!(r21 & 1)) goto label_0x475e94;
    r22 = [(id)r19 setHidden:1];

label_0x475e94: ;
    r23 = [(id)arg0 superview];
    if (!r23) goto label_0x475f80;
    r24 = [(id)arg0 superview];
    r25 = [(id)r24 bounds];
    r26 = DY_SDK_CALL(CGRectGetWidth, r25);
    if (d9 <= 2) goto label_0x475f80;
    r27 = [UIColor clearColor];
    r28 = [(id)arg0 superview];
    r29 = [(id)r28 setBackgroundColor:r27];
    r30 = [(id)arg0 superview];
    r31 = [(id)r30 layer];
    r32 = [(id)r31 setBorderWidth:0.0];
    r33 = [UIColor clearColor];
    r34 = [(id)r33 CGColor];
    r35 = [(id)arg0 superview];
    r36 = [(id)r35 layer];
    r37 = [(id)r36 setBackgroundColor:r34];
    r38 = [(id)arg0 superview];
    if (!r38) goto label_0x475fc8;

label_0x475f9c: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWELivePrestreamGuideView")) goto label_0x475fac;
    r39 = DY_SDK_CALL(objc_opt_isKindOfClass, r38, DY_SDK_CALL(NSClassFromString, @"AWELivePrestreamGuideView"));
    if ((r39 & 1)) goto label_0x475fe0;

label_0x475fac: ;
    r40 = [(id)r38 superview];
    if (r40) goto label_0x475f9c;

label_0x475fc8: ;
    goto label_0x476024;

label_0x475fd0: ;
    if (!r3) goto label_0x4761c4;
    r41 = hook_or_fn_0x45f328(r3);
    r42 = [(id)r3 removeFromSuperview];
    goto label_0x4761c4;
    r43 = hook_or_fn_0x47810c(r40, @"degradeBreathLayer");
    r44 = [CALayer class];
    r45 = DY_SDK_CALL(objc_opt_isKindOfClass, r43, r44);
    if (!(r45 & 1)) goto label_0x47601c;
    r46 = [(id)r43 setHidden:1];
    r47 = [(id)r43 setOpacity:1];
    if (!r3) goto label_0x476068;
    r48 = [(id)arg0 subviews];
    r49 = [(id)r48 firstObject];
    if (r49 == r3) goto label_0x476090;
    r50 = [(id)arg0 sendSubviewToBack:r3];
    goto label_0x476090;
    r51 = [[UIVisualEffectView alloc] initWithEffect:0];
    r52 = [(id)r51 setTag:0xf0492];
    r53 = [(id)r51 setUserInteractionEnabled:0];
    r54 = [(id)r51 setClipsToBounds:1];
    r55 = hook_or_fn_0x45f284(r51, r44, 1);
    r56 = [(id)arg0 insertSubview:r51 atIndex:0];
    r57 = [(id)r51 setOverrideUserInterfaceStyle:0];
    r58 = [(id)arg0 bounds];
    r59 = [(id)r51 setFrame:CGRectMake(d0, d1, d2, d3)];
    r60 = [(id)r51 layer];
    r61 = [(id)r60 setCornerRadius:d0];
    r62 = [(id)r51 layer];
    r63 = [(id)r62 setCornerCurve:(*kCACornerCurveContinuous)];
    r64 = DY_SDK_CALL(objc_getAssociatedObject, r51, 0x88bf1c, (*kCACornerCurveContinuous), 0);
    r65 = hook_or_fn_0x45a5f0(r64, 0x88bf1c, (*kCACornerCurveContinuous), 0);
    if (!r65) goto label_0x476128;
    r66 = [(id)r51 effect];
    if (!r66) goto label_0x47615c;
    if (!r64) goto label_0x47615c;
    r67 = [(id)r64 boolValue];
    if (r9 != r67) goto label_0x476160;
    goto label_0x4761a4;

label_0x476128: ;
    r68 = [(id)arg0 traitCollection];
    r69 = [(id)r68 userInterfaceStyle];
    r70 = hook_or_fn_0x45f55c(r51, (r69 == 2), r9);
    goto label_0x47617c;

label_0x476160: ;
    r71 = hook_or_fn_0x474624(r9);
    r72 = [(id)r51 setEffect:r71];
    r73 = [NSNumber numberWithBool:r9];
    r74 = DY_SDK_CALL(objc_setAssociatedObject, r51, 0x88bf1c, r73, 1);

label_0x4761a4: ;
    if (!r40) goto label_0x4761b8;
    r75 = hook_or_fn_0x478c14(r40);
    r76 = hook_or_fn_0x478274(r40);

label_0x4761c8: ;
    return arg0;

label_0x475da0: ;
label_0x475f80: ;
label_0x475fe0: ;
label_0x47601c: ;
label_0x476024: ;
label_0x476068: ;
label_0x476090: ;
label_0x47615c: ;
label_0x47617c: ;
label_0x4761b8: ;
label_0x4761c4: ;
    return (DYVal)DYVal();
}

// [0x4761d4..0x4774c4] // Refs: AWELiveNewPreStreamViewController, DAILiveLocalGift, DILiveLiquidInfoPillView, NSArray
DYVal hook_or_fn_0x4761d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159;
    DYVal local_0x100, local_0x128, local_0x150, local_0x180, local_0x1c0, local_0x200, local_0x240, local_0x2c0, local_0x340, local_0x3a0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v4, v5, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x477464;
    if (g_data_0x890888) goto label_0x476228;
    r1 = [NSHashTable weakObjectsHashTable];
    g_data_0x890888 = r1;

label_0x476228: ;
    r2 = [(id)v0 addObject:arg0];
    r3 = hook_or_fn_0x478274(arg0, arg0);
    r4 = hook_or_fn_0x478544(r3, arg0);
    r5 = hook_or_fn_0x478550(r4, arg0);
    r6 = [(id)arg0 viewWithTag:0xf0493];
    r7 = [(id)arg0 viewWithTag:(0xf0493 + 2)];
    r8 = [(id)arg0 window];
    if (!r8) goto label_0x47636c;
    if (!(0xf0493 & 1)) goto label_0x47636c;
    if ((((r6 != 0) ? r4 : (0 + 1)) & 1)) goto label_0x4762bc;
    r9 = [(id)r6 removeFromSuperview];

label_0x4762bc: ;
    if ((((r7 != 0) ? r5 : (0 + 1)) & 1)) goto label_0x47630c;
    r10 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf1d);
    if (!r10) goto label_0x4762f8;
    r11 = [(id)r10 invalidate];
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf1d, 0, 1);

label_0x4762f8: ;
    r13 = [(id)r7 removeFromSuperview];

label_0x47630c: ;
    if (!r4) goto label_0x476314;
    r14 = [DAILiveLocalGift ensureLiveDispatcherObserverInstalled];
    if (!DY_SDK_CALL(NSClassFromString, @"AWELiveNewPreStreamViewController")) goto label_0x476390;
    r15 = [(id)arg0 nextResponder];
    if (!r15) goto label_0x47639c;
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r15, DY_SDK_CALL(NSClassFromString, @"AWELiveNewPreStreamViewController"));
    if ((r16 & 1)) goto label_0x476398;
    r17 = [(id)r15 nextResponder];
    if (!r17) goto label_0x47639c;
    goto label_0x476340;

label_0x47636c: ;
    r18 = hook_or_fn_0x47855c(arg0);
    if ((r4 & 1)) goto label_0x47637c;
    r19 = [0 removeFromSuperview];

label_0x47637c: ;
    if ((r17 & 1)) goto label_0x477454;
    r20 = [0 removeFromSuperview];
    goto label_0x477458;

label_0x476390: ;
    goto label_0x4763a0;

label_0x4763a0: ;
    if (!0) goto label_0x4767b0;
    r21 = hook_or_fn_0x47810c(0, @"model");
    r22 = hook_or_fn_0x47810c(0, @"viewModel");
    r23 = hook_or_fn_0x47810c(0, @"pageContext");
    r24 = hook_or_fn_0x47810c(0, @"roomService");
    r25 = hook_or_fn_0x47810c(0, @"previewRoomService");
    r26 = hook_or_fn_0x47810c(r21, @"cellRoom");
    r27 = hook_or_fn_0x47810c(r21, @"rawRoomData");
    r28 = hook_or_fn_0x4785e0(r27, @"rawRoomData");
    r29 = hook_or_fn_0x47810c(r26, @"rawData");
    r30 = hook_or_fn_0x4785e0(r29, @"rawData");
    r31 = hook_or_fn_0x47810c(r26, @"rawdata");
    r32 = hook_or_fn_0x4785e0(r31, @"rawdata");
    r33 = hook_or_fn_0x47810c(r22, @"rawRoomData");
    r34 = hook_or_fn_0x4785e0(r33, @"rawRoomData");
    r35 = [NSArray arrayWithObjects:(v29 - 0x90) count:4];
    r36 = [(id)r35 countByEnumeratingWithState:&local_0x200 objects:&local_0x3a0 count:16];
    if (!r36) goto label_0x4767d8;

label_0x4765bc: ;

label_0x4765c0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4765d4;
    r37 = DY_SDK_CALL(objc_enumerationMutation, r35);

label_0x4765d4: ;
    r38 = [v8[0] length];
    if (r38 < 3) goto label_0x47678c;
    r39 = [v8[0] dataUsingEncoding:4];
    if (!r39) goto label_0x47678c;
    r40 = [NSJSONSerialization JSONObjectWithData:r39 options:0 error:0];
    r41 = [NSDictionary class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, r40, r41, r39, 0);
    if (!(r42 & 1)) goto label_0x476784;
    r43 = [0 length];
    if (r43) goto label_0x476720;
    r44 = [(id)r40 objectForKeyedSubscript:@"id_str"];
    r45 = hook_or_fn_0x4785e0(r44, r41, @"id_str", 0);
    if (!r45) goto label_0x47667c;
    goto label_0x4766fc;

label_0x47667c: ;
    r46 = [(id)r40 objectForKeyedSubscript:@"id"];
    r47 = hook_or_fn_0x4785e0(r46, @"id");
    if (!r47) goto label_0x4766bc;
    goto label_0x4766f4;

label_0x4766bc: ;
    r48 = [(id)r40 objectForKeyedSubscript:@"room_id_str"];
    r49 = hook_or_fn_0x4785e0(r48, @"room_id_str");
    r50 = [(id)r49 length];
    if (r50 < 6) goto label_0x47671c;

label_0x476720: ;
    if (0 > 0) goto label_0x47674c;
    r51 = hook_or_fn_0x478644(r40, 0);

label_0x47674c: ;
    if (d8 hi 0.0) goto label_0x476764;
    r52 = hook_or_fn_0x478804(r40);
    r53 = [(id)r49 length];
    if (!((d8 > 0.0) ? (r53 == 0) : (0 + 1))) goto label_0x4767cc;
    if ((0 + 1) < r36) goto label_0x4765c0;
    r54 = [(id)r35 countByEnumeratingWithState:&local_0x200 objects:&local_0x3a0 count:16];
    if (r54) goto label_0x4765bc;
    goto label_0x4767ec;

label_0x4767b0: ;
    goto label_0x476ec4;
    goto label_0x4767ec;

label_0x4767d8: ;
    r55 = hook_or_fn_0x47810c(r21, @"rawDyliteRoomModel");
    if (r55) goto label_0x476828;
    r56 = [NSNull null];

label_0x476828: ;
    r57 = hook_or_fn_0x47810c(r21, @"liveRoomModel");
    if (r57) goto label_0x476868;
    r58 = [NSNull null];

label_0x476868: ;
    r59 = hook_or_fn_0x47810c(r21, @"room");
    if (r59) goto label_0x4768a4;
    r60 = [NSNull null];

label_0x4768a4: ;
    r61 = hook_or_fn_0x47810c(r21, @"liveRoom");
    if (r61) goto label_0x4768e8;
    r62 = [NSNull null];

label_0x4768e8: ;
    if (r26) goto label_0x476910;
    r63 = [NSNull null];

label_0x476910: ;
    r64 = hook_or_fn_0x47810c(r22, @"room");
    if (r64) goto label_0x47694c;
    r65 = [NSNull null];

label_0x47694c: ;
    r66 = hook_or_fn_0x47810c(r22, @"roomModel");
    if (r66) goto label_0x476988;
    r67 = [NSNull null];

label_0x476988: ;
    r68 = hook_or_fn_0x47810c(r23, @"room");
    if (r68) goto label_0x4769bc;
    r69 = [NSNull null];

label_0x4769bc: ;
    r70 = hook_or_fn_0x47810c(r23, @"roomModel");
    if (r70) goto label_0x4769f4;
    r71 = [NSNull null];

label_0x4769f4: ;
    r72 = hook_or_fn_0x47810c(r25, @"room");
    if (r72) goto label_0x476a28;
    r73 = [NSNull null];

label_0x476a28: ;
    r74 = hook_or_fn_0x47810c(r25, @"roomModel");
    if (r74) goto label_0x476a64;
    r75 = [NSNull null];

label_0x476a64: ;
    r76 = hook_or_fn_0x47810c(r24, @"roomModel");
    if (r76) goto label_0x476a9c;
    r77 = [NSNull null];

label_0x476a9c: ;
    r78 = [NSArray arrayWithObjects:&local_0x340 count:12];
    if (!(r76 == 0)) goto label_0x476ad0;

label_0x476ad0: ;
    if (!(r74 == 0)) goto label_0x476ae4;

label_0x476ae4: ;
    if (!(r72 == 0)) goto label_0x476af8;

label_0x476af8: ;
    if (!(r70 == 0)) goto label_0x476b0c;

label_0x476b0c: ;
    if (!(r68 == 0)) goto label_0x476b20;

label_0x476b20: ;
    if (!(r66 == 0)) goto label_0x476b34;

label_0x476b34: ;
    if (!(r64 == 0)) goto label_0x476b48;
    if (!(r26 == 0)) goto label_0x476b5c;

label_0x476b5c: ;
    if (r61) goto label_0x476b6c;

label_0x476b6c: ;
    if (!(r59 == 0)) goto label_0x476b80;

label_0x476b80: ;
    if (!(v8 == 0)) goto label_0x476b94;

label_0x476b94: ;
    if (!(v8 == 0)) goto label_0x476ba8;
    r79 = [(id)r78 countByEnumeratingWithState:&local_0x1c0 objects:&local_0x2c0 count:16];
    if (!r79) goto label_0x476d64;

label_0x476bd4: ;

label_0x476bd8: ;
    if ((*v8) == (*v8)) goto label_0x476be8;
    r80 = DY_SDK_CALL(objc_enumerationMutation, r78);

label_0x476be8: ;
    if (!v8[0]) goto label_0x476d48;
    r81 = [NSNull null];
    if (((v8[0] == r81) & 1)) goto label_0x476d48;
    r82 = [0 length];
    if (r82) goto label_0x476c48;
    r83 = hook_or_fn_0x478984(v8[0]);
    r84 = [(id)r83 length];
    if (r84 < 6) goto label_0x476c44;

label_0x476c48: ;
    if (0 > 0) goto label_0x476d18;
    r85 = [@[@"realUserCount", @"onlineUserCount", @"userCountNumber", @"userCount"] countByEnumeratingWithState:&local_0x180 objects:&local_0x240 count:16];
    if (!r85) goto label_0x476cec;

label_0x476c78: ;

label_0x476c7c: ;
    if ((*v8) == (*v8)) goto label_0x476c94;
    r86 = DY_SDK_CALL(objc_enumerationMutation, @[@"realUserCount", @"onlineUserCount", @"userCountNumber", @"userCount"]);

label_0x476c94: ;
    r87 = hook_or_fn_0x47810c(v8[0], v8[0]);
    r88 = hook_or_fn_0x478168(r87, v8[0]);
    if (r88 < 1) goto label_0x476cc8;
    if (r88 != 40) goto label_0x476cf4;
    if ((0 + 1) < r85) goto label_0x476c7c;
    r89 = [@[@"realUserCount", @"onlineUserCount", @"userCountNumber", @"userCount"] countByEnumeratingWithState:&local_0x180 objects:&local_0x240 count:16];
    if (r89) goto label_0x476c78;

label_0x476cec: ;
    goto label_0x476d18;

label_0x476cf4: ;
    r90 = [@"objc." stringByAppendingString:v8[0]];

label_0x476d18: ;
    if (d8 hi 0.0) goto label_0x476d30;
    r91 = hook_or_fn_0x477b4c(v8[0]);
    r92 = [(id)r83 length];
    if (!r92) goto label_0x476d48;
    if (0 < 1) goto label_0x476d48;
    if (d8 > 0.0) goto label_0x476d64;
    if ((0 + 1) < r79) goto label_0x476bd8;
    r93 = [(id)r78 countByEnumeratingWithState:&local_0x1c0 objects:&local_0x2c0 count:16];
    if (r93) goto label_0x476bd4;
    r94 = [(id)r83 length];
    if (r94) goto label_0x476db8;
    r95 = hook_or_fn_0x47810c(r21, @"liveRoomID", &local_0x1c0, &local_0x2c0);
    r96 = hook_or_fn_0x4785e0(r95, @"liveRoomID", &local_0x1c0, &local_0x2c0);
    r97 = [(id)r96 length];
    if (r97 < 6) goto label_0x476db4;
    r98 = [(id)r96 length];
    if (!r98) goto label_0x476e18;
    r99 = [(id)g_data_0x890890 objectForKeyedSubscript:r96];
    r100 = [(id)r99 longLongValue];
    if (!(r100 > 0)) goto label_0x476e18;
    r101 = [(id)g_data_0x890890 objectForKeyedSubscript:r96];
    r102 = [(id)r101 longLongValue];

label_0x476e18: ;
    if (d8 <= 0.0) goto label_0x476e34;
    r103 = [(id)r96 length];
    if (!r103) goto label_0x476e34;
    r104 = hook_or_fn_0x477f94(r96);
    goto label_0x476e88;
    r105 = [(id)r96 length];
    if (!r105) goto label_0x476e88;
    r106 = [(id)g_data_0x890898 objectForKeyedSubscript:r96];
    r107 = [(id)r106 doubleValue];
    if (!(d0 > 1e+09)) goto label_0x476e88;
    r108 = [(id)g_data_0x890898 objectForKeyedSubscript:r96];
    r109 = [(id)r108 doubleValue];

label_0x476e88: ;
    r110 = [(id)arg0 setClipsToBounds:0];
    r111 = [(id)arg0 superview];
    if (((r111 == 0) & 1)) goto label_0x476f1c;
    r112 = [(id)arg0 superview];
    r113 = [(id)r112 setClipsToBounds:0];

label_0x476f1c: ;
    if (((0 != 0) ? 0 : r4) != 1) goto label_0x476f9c;
    r114 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r115 = [[DILiveLiquidInfoPillView alloc] initWithDotColor:r114 draggable:0];
    r116 = [(id)r115 setTag:0xf0493];
    r117 = [(id)arg0 addSubview:r115];

label_0x476f9c: ;
    if (((0 != 0) ? 0 : r5) != 1) goto label_0x477010;
    r118 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r119 = [[DILiveLiquidInfoPillView alloc] initWithDotColor:r118 draggable:0];
    r120 = [(id)r119 setTag:(0xf0493 + 2)];
    r121 = [(id)r120 addSubview:(0xf0493 + 2)];
    r122 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf1e, (0xf0493 + 2), 0);
    r123 = [(id)r96 length];
    if (!r123) goto label_0x477040;
    r124 = [(id)r96 isEqualToString:r122];
    if (!(r124 & 1)) goto label_0x4770a0;

label_0x477040: ;
    if (d8 <= 0.0) goto label_0x477180;
    r125 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf21);
    r126 = [(id)r125 doubleValue];
    if (((d0 hi 1e+09) & 1)) goto label_0x477180;
    r127 = [NSNumber numberWithDouble:d0];
    r128 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf21, r127, 1);
    goto label_0x47717c;

label_0x4770a0: ;
    r129 = hook_or_fn_0x47855c(arg0);
    r130 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf1e, r96, 3);
    if (r102 < 1) goto label_0x4770dc;
    r131 = [NSNumber numberWithLongLong:r102];
    goto label_0x4770e0;

label_0x4770dc: ;

label_0x4770e0: ;
    r132 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf1f, 0, 1);
    if (!(r102 > 0)) goto label_0x477118;
    r133 = hook_or_fn_0x478a54(r102, 0x88bf1f, 0, 1);
    goto label_0x47711c;

label_0x477118: ;

label_0x47711c: ;
    r134 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf20, 0, 3);
    if (!(r102 > 0)) goto label_0x47713c;

label_0x47713c: ;
    if (d8 <= 0.0) goto label_0x477160;
    r135 = [NSNumber numberWithDouble:d0];
    goto label_0x477164;

label_0x477160: ;

label_0x477164: ;
    r136 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf21, 0, 1);
    if (!((d8 > 0.0) & 1)) goto label_0x477180;

label_0x477180: ;
    if (!r115) goto label_0x4771f0;
    r137 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf20);
    r138 = [(id)r137 length];
    if (!r138) goto label_0x4771b4;
    goto label_0x4771d4;

label_0x4771b4: ;
    if (r102 <= 0) goto label_0x47747c;
    r139 = hook_or_fn_0x478a54(r102);

label_0x4771d4: ;
    r140 = hook_or_fn_0x478b14();
    r141 = [(id)r115 updateDisplayText:r139 clear:r140];

label_0x4771f0: ;
    if (!v8) goto label_0x477200;
    r142 = hook_or_fn_0x478b20();

label_0x477200: ;
    r143 = hook_or_fn_0x478c14();
    if (!r5) goto label_0x47723c;
    r144 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf21);
    r145 = [(id)r144 doubleValue];
    goto label_0x477240;

label_0x47723c: ;
    r146 = [(id)r96 length];
    if (!r146) goto label_0x477388;
    if (!(r4 & 1)) goto label_0x477388;
    r147 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf22);
    if (!(r147 == 0)) goto label_0x477388;
    *&local_0x3a0 = /* weak */ arg0;
    r148 = [(id)r96 copy];
    r149 = (&local_0x150[0x10])(&local_0x150, &local_0x3a0);
    if (!r4) goto label_0x47736c;
    r150 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x128 block:v4];
    r151 = [NSRunLoop mainRunLoop];
    r152 = [(id)r151 addTimer:r150 forMode:(*NSRunLoopCommonModes)];
    r153 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf22, r150, 1);

label_0x477388: ;
    if (!r5) goto label_0x477444;
    r154 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bf1d);
    if (!(r154 == 0)) goto label_0x477444;
    *&local_0x3a0 = /* weak */ arg0;
    r155 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x100 block:v4];
    r156 = [NSRunLoop mainRunLoop];
    r157 = [(id)r156 addTimer:r155 forMode:(*NSRunLoopCommonModes)];
    r158 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bf1d, r155, 1);

label_0x477454: ;
    if ((*stack_chk_guard) != v8) goto label_0x477484;
    return arg0;

label_0x47747c: ;
    goto label_0x4771ac;

label_0x477484: ;
    goto label_0x4774ac;
    goto label_0x477498;
    goto label_0x4774a4;

label_0x477498: ;
    goto label_0x4774c0;

label_0x4774ac: ;
    goto label_0x4774c0;
    r159 = __Unwind_Resume(&local_0x3a0);

label_0x476314: ;
label_0x476340: ;
label_0x476398: ;
label_0x47639c: ;
label_0x4766f4: ;
label_0x4766fc: ;
label_0x47671c: ;
label_0x476764: ;
label_0x476784: ;
label_0x47678c: ;
label_0x4767cc: ;
label_0x4767ec: ;
label_0x476b48: ;
label_0x476ba8: ;
label_0x476c44: ;
label_0x476cc8: ;
label_0x476d30: ;
label_0x476d48: ;
label_0x476d64: ;
label_0x476db4: ;
label_0x476db8: ;
label_0x476e34: ;
label_0x476ec4: ;
label_0x477010: ;
label_0x47717c: ;
label_0x4771ac: ;
label_0x477240: ;
label_0x47736c: ;
label_0x477444: ;
label_0x477458: ;
label_0x477464: ;
label_0x4774a4: ;
label_0x4774c0: ;
    return (DYVal)DYVal();
}

// [0x4774c4..0x477af8] // Keys: DYInsLiveInRoomDurationAttachMode, DYInsLiveInRoomDurationLocked, DYInsLiveInRoomDurationPosX, DYInsLiveInRoomDurationPosY | Refs: DAIVideoExtractor, DILiveLiquidInfoPillView, NSRunLoop, NSThread
DYVal hook_or_fn_0x4774c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal v0, v2, v3, v30, v4, v5;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x477520;
    r2 = hook_or_fn_0x477af8(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x477540;
    if (!g_data_0x88f3a8) goto label_0x477554;
    r3 = [(id)g_data_0x88f3a8 window];
    if (!r3) goto label_0x477554;
    r4 = [(id)g_data_0x88f3a8 window];
    goto label_0x477568;
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x478270, v30, arg3);

label_0x477540: ;
    return hook_or_fn_0x477b04(v30);
    r5 = [DAIVideoExtractor activeKeyWindow];
    if (!r5) goto label_0x47757c;
    r6 = hook_or_fn_0x3bd57c(r5);
    goto label_0x477580;

label_0x47757c: ;

label_0x477580: ;
    if (!g_data_0x88f3a8) goto label_0x4775ac;
    r7 = [(id)g_data_0x88f3a8 isHidden];
    if ((r7 & 1)) goto label_0x4775ac;
    r8 = [(id)g_data_0x88f3a8 superview];
    if (r8 == r5) goto label_0x477924;
    if (!(((r5 == 0) ? 0 : 0) & 1)) goto label_0x477908;
    if (d12 hi 1e+09) goto label_0x477624;
    r9 = [(id)g_data_0x8908b8 length];
    if (!r9) goto label_0x477624;
    r10 = [(id)g_data_0x890898 objectForKeyedSubscript:g_data_0x8908b8];
    r11 = [(id)r10 doubleValue];
    if (d12 <= 1e+09) goto label_0x477624;
    g_data_0x8908c8 = d12;

label_0x477624: ;
    if (d12 hi d8) goto label_0x477668;
    if (!*0x8908c0) goto label_0x477668;
    r12 = hook_or_fn_0x477b4c(*0x8908c0);
    if (d12 <= d8) goto label_0x477668;
    g_data_0x8908c8 = d12;
    r13 = hook_or_fn_0x477f94(g_data_0x8908b8);

label_0x477668: ;
    r14 = hook_or_fn_0x478020();
    r15 = [(id)r14 length];
    if (!r15) goto label_0x477910;
    r16 = NSUserDefaults.standardUserDefaults;
    r17 = [(id)r16 integerForKey:@"DYInsLiveInRoomDurationAttachMode"];
    if (!g_data_0x8908a8) goto label_0x4776d0;
    r18 = [(id)g_data_0x8908a8 draggable];
    if ((((r17 < 3) ? r17 : 0) == 2) == r18) goto label_0x47778c;

label_0x4776d0: ;
    r19 = [(id)v0 removeFromSuperview];
    r20 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r21 = [[DILiveLiquidInfoPillView alloc] initWithDotColor:r20 draggable:(((r17 < 3) ? r17 : 0) == 2)];
    g_data_0x8908a8 = r21;
    r22 = [(id)g_data_0x8908a8 setTag:0xf0496];
    r23 = [(id)g_data_0x8908a8 layer];
    r24 = [(id)r23 setZPosition:0xf0496];
    r25 = [(id)g_data_0x8908a8 setPosXKey:@"DYInsLiveInRoomDurationPosX"];
    r26 = [(id)g_data_0x8908a8 setPosYKey:@"DYInsLiveInRoomDurationPosY"];
    r27 = [(id)g_data_0x8908a8 setLockedKey:@"DYInsLiveInRoomDurationLocked"];

label_0x47778c: ;
    r28 = [(id)g_data_0x8908a8 superview];
    if (r28 == r5) goto label_0x4777c4;
    r29 = [(id)g_data_0x8908a8 removeFromSuperview];
    r30 = [(id)r5 addSubview:g_data_0x8908a8];

label_0x4777c4: ;
    r31 = [(id)g_data_0x8908a8 updateDisplayText:r14 clear:1];
    r32 = [(id)g_data_0x8908a8 sizeThatFits:r14];
    r33 = [(id)r5 safeAreaInsets];
    r34 = [(id)r5 bounds];
    r35 = DY_SDK_CALL(CGRectGetWidth, r34, r14, 1);
    r36 = [(id)r5 bounds];
    r37 = DY_SDK_CALL(CGRectGetHeight, r36, r14, 1);
    r38 = [(id)g_data_0x8908a8 isDragging];
    if ((r38 & 1)) goto label_0x477a50;
    if (((r17 < 3) ? r17 : 0) == 2) goto label_0x477938;
    r39 = DY_SDK_CALL(CGRectGetWidth, r38, r14, 1);
    if ((((260 - d12) - d11) + -8) <= 10) goto label_0x477938;
    r40 = DY_SDK_CALL(CGRectGetMidX, r39, r14, 1);
    r41 = DY_SDK_CALL(CGRectGetMaxY, r40, r14, 1);
    r42 = DY_SDK_CALL(CGRectGetMinY, r41, r14, 1);
    r43 = DY_SDK_CALL(CGRectIntegral, r42, r14, 1);
    goto label_0x477a48;

label_0x477908: ;
    r44 = hook_or_fn_0x477b04();
    goto label_0x477ad8;

label_0x477910: ;
    if (!g_data_0x8908a8) goto label_0x477ad4;
    r45 = [(id)g_data_0x8908a8 setHidden:1];
    goto label_0x477ad4;

label_0x477924: ;
    r46 = [r23[0x3a8] frame];
    goto label_0x4775b8;
    r47 = [(id)r5 safeAreaInsets];
    if (d0 hi 0.0) goto label_0x477984;
    r48 = [(id)r5 window];
    if (!r48) goto label_0x477984;
    r49 = [(id)r5 window];
    r50 = [(id)r49 safeAreaInsets];
    r51 = [(id)r5 bounds];
    r52 = DY_SDK_CALL(CGRectGetWidth, r51);
    r53 = [(id)r5 bounds];
    r54 = DY_SDK_CALL(CGRectGetHeight, r53);
    if (d10 > d0) goto label_0x477a14;
    r55 = hook_or_fn_0x47810c(*0x8908c0, @"isLandscape");
    r56 = DY_SDK_CALL(objc_opt_respondsToSelector, r55, @selector(boolValue));
    if (!(r56 & 1)) goto label_0x4779d8;
    r57 = [(id)r55 boolValue];
    if (!(r57 & 1)) goto label_0x4779dc;
    goto label_0x477a14;

label_0x4779dc: ;
    r58 = hook_or_fn_0x47810c(*0x8908c0, @"orientation");
    r59 = hook_or_fn_0x478168(r58, @"orientation");
    if (r59 == 2) goto label_0x477a14;
    if (r59 == 0x10e) goto label_0x477a14;
    if (r59 != 0x5a) goto label_0x477af0;

label_0x477a14: ;

label_0x477a18: ;
    r60 = [(id)g_data_0x8908a8 frameApplyingSavedPositionToDefaultFrame:r5 inRoot:v3];

label_0x477a48: ;
    r61 = [(id)g_data_0x8908a8 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x477a50: ;
    r62 = [(id)g_data_0x8908a8 setHidden:0];
    r63 = [(id)r5 bringSubviewToFront:g_data_0x8908a8];
    if (!g_data_0x8908b0) goto label_0x477a78;
    r64 = [(id)g_data_0x8908b0 isValid];
    if ((r64 & 1)) goto label_0x477ad4;

label_0x477a78: ;
    r65 = [NSTimer timerWithTimeInterval:1 repeats:__global_block_0x4781e8 block:v4];
    g_data_0x8908b0 = r65;
    r66 = [NSRunLoop mainRunLoop];
    r67 = [(id)r66 addTimer:g_data_0x8908b0 forMode:(*NSRunLoopCommonModes)];

label_0x477ad8: ;
    return r5;
    goto label_0x477a18;

label_0x477520: ;
label_0x477554: ;
label_0x477568: ;
label_0x4775ac: ;
label_0x4775b8: ;
label_0x477938: ;
label_0x477984: ;
label_0x4779d8: ;
label_0x477ad4: ;
label_0x477af0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DILiveLiquidInfoPillView

@implementation DILiveLiquidInfoPillView

// [0x4734bc..0x473874]
- (id)initWithDotColor:(id)dotColor draggable:(BOOL)draggable {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal v3, v4, v5;
    double d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(dotColor, draggable, d2, d3)];
    if (!r1) goto label_0x473864;
    r1->_draggable = draggable;
    r2 = [(id)r1 setUserInteractionEnabled:draggable];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [(id)r1 setClipsToBounds:0];
    r1->_appliedClear = 0;
    r1->_effectApplied = 0;
    r6 = [[UIVisualEffectView alloc] initWithEffect:0];
    r1->_glassView = r6;
    r7 = [r1->_glassView setUserInteractionEnabled:0];
    r8 = [r1->_glassView setClipsToBounds:1];
    r9 = [r1->_glassView layer];
    r10 = [(id)r9 setCornerRadius:14];
    r11 = [r1->_glassView layer];
    r12 = [(id)r11 setCornerCurve:(*kCACornerCurveContinuous)];
    r13 = hook_or_fn_0x45f284(r1->_glassView, @selector(initWithFrame:), (*kCACornerCurveContinuous), draggable);
    r14 = [(id)r1 addSubview:r1->_glassView];
    r15 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 6.5, 6.5)];
    r1->_dotView = r15;
    if (dotColor) goto label_0x473614;
    r16 = [UIColor colorWithRed:r1->_glassView green:draggable blue:v4 alpha:v5];

label_0x473614: ;
    r17 = [r1->_dotView setBackgroundColor:r16];
    if (dotColor) goto label_0x473624;

label_0x473624: ;
    r18 = [r1->_dotView layer];
    r19 = [(id)r18 setCornerRadius:3.25];
    r20 = [r1->_dotView backgroundColor];
    r21 = [(id)r20 CGColor];
    r22 = [r1->_dotView layer];
    r23 = [(id)r22 setShadowColor:r21];
    r24 = [r1->_dotView layer];
    r25 = [(id)r24 setShadowRadius:r21];
    r26 = [r1->_dotView layer];
    r27 = [(id)r26 setShadowOpacity:r21];
    r28 = [r1->_dotView layer];
    r29 = [(id)r28 setShadowOffset:r21];
    r30 = [r1->_glassView contentView];
    r31 = [(id)r30 addSubview:r1->_dotView];
    r32 = [UILabel new];
    r1->_textLabel = r32;
    r33 = [UIFont monospacedDigitSystemFontOfSize:r1->_dotView weight:v3];
    r34 = [r1->_textLabel setFont:r33];
    r35 = [UIColor whiteColor];
    r36 = [r1->_textLabel setTextColor:r35];
    r37 = [UIColor colorWithWhite:r35 alpha:v3];
    r38 = [(id)r37 CGColor];
    r39 = [r1->_textLabel layer];
    r40 = [(id)r39 setShadowColor:r38];
    r41 = [r1->_textLabel layer];
    r42 = [(id)r41 setShadowRadius:r38];
    r43 = [r1->_textLabel layer];
    r44 = [(id)r43 setShadowOpacity:r38];
    r45 = [r1->_textLabel layer];
    r46 = [(id)r45 setShadowOffset:r38];
    r47 = [r1->_glassView contentView];
    r48 = [(id)r47 addSubview:r1->_textLabel];
    if (!draggable) goto label_0x473864;
    r49 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(di_handlePan:)];
    r50 = [(id)r49 setCancelsTouchesInView:0];
    r51 = [(id)r1 addGestureRecognizer:r49];
    r52 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(di_handleLongPress:)];
    r53 = [(id)r52 setMinimumPressDuration:r1];
    r54 = [(id)r1 addGestureRecognizer:r52];
    r55 = [(id)r49 requireGestureRecognizerToFail:r52];
    return r1;

label_0x473864: ;
    return (id)DYVal();
}

// [0x473874..0x4738e4]
- (BOOL)di_isPositionLocked {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self lockedKey];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x4738d0;
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [self lockedKey];
    r5 = [(id)r3 boolForKey:r4];
    goto label_0x4738d4;

label_0x4738d0: ;
    return 0;

label_0x4738d4: ;
    return (BOOL)DYVal();
}

// [0x4738e4..0x473950]
- (UIEdgeInsets)di_safeInsetsForRoot:(id)di_safeInsetsForRoot {
    DYVal r1, r2, r3, r4;
    r1 = [di_safeInsetsForRoot safeAreaInsets];
    if (di_safeInsetsForRoot hi 0.0) goto label_0x473940;
    r2 = di_safeInsetsForRoot.window;
    if (!r2) goto label_0x473940;
    r3 = di_safeInsetsForRoot.window;
    r4 = [(id)r3 safeAreaInsets];
    return di_safeInsetsForRoot;

label_0x473940: ;
    return (UIEdgeInsets)DYVal();
}

// [0x473950..0x473a2c]
- (CGRect)di_clampedFrame:(CGRect)di_clampedFrame inRoot:(id)inRoot {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v30;
    double d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d4 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!di_clampedFrame) goto label_0x473a1c;
    r1 = [self di_safeInsetsForRoot:di_clampedFrame];
    r2 = di_clampedFrame.bounds;
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, v30, di_clampedFrame, inRoot);
    r4 = di_clampedFrame.bounds;
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, v30, di_clampedFrame, inRoot);
    if (d12 > 40) goto label_0x473a1c;
    r6 = DY_SDK_CALL(CGRectIntegral, r5, v30, di_clampedFrame, inRoot);
    return CGRectMake((((di_clampedFrame - d13) - d8) + -6), (d14 + 8), (((d12 - d15) - d9) + -8), (d4 + 6));

label_0x473a1c: ;
    return (CGRect)DYVal();
}

// [0x473a2c..0x473bc0]
- (CGRect)frameApplyingSavedPositionToDefaultFrame:(CGRect)frameApplyingSavedPositionToDefaultFrame inRoot:(id)inRoot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v3, v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self draggable];
    if (!r1) goto label_0x473bb0;
    r2 = [self posXKey];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x473bac;
    r4 = [self posYKey];
    r5 = [(id)r4 length];
    if (!frameApplyingSavedPositionToDefaultFrame) goto label_0x473bb0;
    if (!r5) goto label_0x473bb0;
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [self posXKey];
    r8 = [(id)r6 objectForKey:r7];
    r9 = [self posYKey];
    r10 = [(id)r6 objectForKey:r9];
    if (!r8) goto label_0x473b90;
    if (!r10) goto label_0x473b90;
    r11 = [self di_safeInsetsForRoot:frameApplyingSavedPositionToDefaultFrame];
    r12 = frameApplyingSavedPositionToDefaultFrame.bounds;
    r13 = DY_SDK_CALL(CGRectGetWidth, r12, v30, frameApplyingSavedPositionToDefaultFrame, inRoot);
    r14 = frameApplyingSavedPositionToDefaultFrame.bounds;
    r15 = DY_SDK_CALL(CGRectGetHeight, r14, v30, frameApplyingSavedPositionToDefaultFrame, inRoot);
    r16 = [(id)r8 doubleValue];
    r17 = [(id)r10 doubleValue];

label_0x473b90: ;
    r18 = [self di_clampedFrame:frameApplyingSavedPositionToDefaultFrame inRoot:v3];
    return CGRectMake(d0, d1, d2, d3);

label_0x473bac: ;
label_0x473bb0: ;
    return (CGRect)DYVal();
}

// [0x473bc0..0x473d2c]
- (void)di_savePositionInRoot:(id)di_savePositionInRoot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3, v30;
    double d11 = 0.0, d12 = 0.0, d13 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!di_savePositionInRoot) goto label_0x473d20;
    r1 = [self posXKey];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x473d1c;
    r3 = [self posYKey];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x473d20;
    r5 = [self di_safeInsetsForRoot:di_savePositionInRoot];
    r6 = di_savePositionInRoot.bounds;
    r7 = DY_SDK_CALL(CGRectGetWidth, r6, v30, di_savePositionInRoot);
    r8 = di_savePositionInRoot.bounds;
    r9 = DY_SDK_CALL(CGRectGetHeight, r8, v30, di_savePositionInRoot);
    r10 = [self bounds];
    r11 = DY_SDK_CALL(CGRectGetWidth, r10, v30, di_savePositionInRoot);
    r12 = [self bounds];
    r13 = DY_SDK_CALL(CGRectGetHeight, r12, v30, di_savePositionInRoot);
    if ((d9 + 8) <= (((d12 - d11) - 8) + -8)) goto label_0x473c90;
    r14 = [self frame];

label_0x473c90: ;
    if (d8 <= d13) goto label_0x473ca8;
    r15 = [self frame];
    r16 = NSUserDefaults.standardUserDefaults;
    r17 = [self posXKey];
    r18 = [(id)r16 setDouble:r17 forKey:v3];
    r19 = [self posYKey];
    r20 = [(id)r16 setDouble:r19 forKey:v3];

label_0x473d20: ;
    return;

label_0x473ca8: ;
label_0x473d1c: ;
    return;
}

// [0x473d2c..0x473eac]
- (void)di_handlePan:(id)di_handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x28;
    DYVal v3;
    r1 = [self superview];
    if (!r1) goto label_0x473e88;
    r2 = [self di_isPositionLocked];
    if ((r2 & 1)) goto label_0x473e88;
    r3 = [di_handlePan state];
    if (r3 != 1) goto label_0x473dd4;
    r4 = [self setIsDragging:1];
    r5 = [self center];
    r6 = [self setPanStartCenter:1];
    r7 = [UIView animateWithDuration:&local_0x28 animations:v3];
    goto label_0x473e88;
    r8 = [di_handlePan state];
    if (r8 != 2) goto label_0x473e44;
    r9 = [di_handlePan translationInView:r1];
    r10 = [self bounds];
    r11 = [self panStartCenter];
    r12 = [self panStartCenter];
    r13 = [self di_clampedFrame:r1 inRoot:v3];
    r14 = DY_SDK_CALL(CGRectGetMidX, r13, r1);
    r15 = DY_SDK_CALL(CGRectGetMidY, r14, r1);
    r16 = [self setCenter:r1];
    goto label_0x473e88;
    r17 = [self setIsDragging:0];
    r18 = [UIView animateWithDuration:&local_0x0 animations:v3];
    r19 = [self di_savePositionInRoot:r1];
    return;

label_0x473dd4: ;
label_0x473e44: ;
label_0x473e88: ;
    return;
}

// [0x473eac..0x473fd8]
- (void)di_handleLongPress:(id)di_handleLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    r1 = [di_handleLongPress state];
    if (r1 != 1) goto label_0x473fd0;
    r2 = [self lockedKey];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x473fd0;
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [self lockedKey];
    r6 = [(id)r4 boolForKey:r5];
    r7 = [self lockedKey];
    r8 = [(id)r4 setBool:r5 forKey:r7];
    r9 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r10 = [(id)r9 impactOccurred];
    r11 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, 1, r7);

label_0x473fd0: ;
    return;
}

// [0x473fd8..0x474114]
- (void)applyGlassClear:(BOOL)applyGlassClear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d9 = 0.0;
    self->_clearStyle = applyGlassClear;
    r1 = [self glassView];
    r2 = [(id)r1 bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, applyGlassClear);
    r4 = [self glassView];
    r5 = [(id)r4 bounds];
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, applyGlassClear);
    if (d9 <= 10) goto label_0x474054;
    self->_effectApplied = 0;
    return;

label_0x474054: ;
    self->_appliedClear = applyGlassClear;
    self->_effectApplied = 1;
    r7 = [self glassView];
    r8 = [(id)r7 setOverrideUserInterfaceStyle:0];
    r9 = [self traitCollection];
    r10 = [(id)r9 userInterfaceStyle];
    r11 = hook_or_fn_0x45a5f0(r9, 0);
    if (!r11) goto label_0x4740dc;
    r12 = hook_or_fn_0x474624(applyGlassClear, 0);
    r13 = [self glassView];
    r14 = [(id)r13 setEffect:r12];
    goto label_0x47410c;

label_0x4740dc: ;
    r15 = [(id)r13 glassView];
    r16 = hook_or_fn_0x45f55c(r15, (r10 == 2), r12);

label_0x47410c: ;
    return;
}

// [0x474114..0x474248]
- (void)updateDisplayText:(id)updateDisplayText clear:(BOOL)clear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = updateDisplayText.length;
    if (!r1) goto label_0x47421c;
    r2 = [self setHidden:0];
    r3 = [self textLabel];
    r4 = [(id)r3 setText:updateDisplayText];
    if (self->_effectApplied != 1) goto label_0x4741c4;
    if (self->_appliedClear != clear) goto label_0x4741c4;
    r5 = hook_or_fn_0x45a5f0(r3, v30, updateDisplayText, clear);
    if (!r5) goto label_0x4741b4;
    r6 = [self glassView];
    r7 = [(id)r6 effect];
    if (!r7) goto label_0x47422c;

label_0x4741b4: ;
    r8 = hook_or_fn_0x45a5f0();
    if (r5) goto label_0x474230;
    goto label_0x474238;
    self->_clearStyle = clear;
    r9 = [self sizeToFit];
    r10 = [self setNeedsLayout];
    r11 = [self bounds];
    r12 = DY_SDK_CALL(CGRectGetWidth, r11);
    if (d0 < 10) goto label_0x474220;
    r13 = [self bounds];
    r14 = DY_SDK_CALL(CGRectGetHeight, r13);
    if (d0 < 10) goto label_0x474220;
    r15 = [self bounds];
    r16 = [self glassView];
    r17 = [(id)r16 setFrame:CGRectMake(d0, d1, d2, d3)];
    r18 = [self applyGlassClear:clear];
    goto label_0x474220;
    r19 = [self setHidden:1];

label_0x474220: ;
    return;

label_0x47422c: ;
    self->_clearStyle = clear;
    r20 = [self sizeToFit];
    r21 = [self setNeedsLayout];
    if ((1 & 1)) goto label_0x4741cc;
    goto label_0x474220;

label_0x4741c4: ;
label_0x4741cc: ;
label_0x47421c: ;
label_0x474230: ;
label_0x474238: ;
    return;
}

// [0x474248..0x47429c]
- (CGSize)sizeThatFits:(CGSize)sizeThatFits {
    DYVal r1, r2;
    r1 = [self textLabel];
    r2 = [(id)r1 sizeThatFits:sizeThatFits];
    return CGSizeMake((260 + 34), 28);
}

// [0x47429c..0x47446c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v2;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    if (d8 > 10) goto label_0x474464;
    r6 = [self bounds];
    r7 = [self glassView];
    r8 = [(id)r7 setFrame:CGRectMake(0.5, d1, d2, d3)];
    r9 = [self glassView];
    r10 = [(id)r9 layer];
    r11 = [(id)r10 setCornerRadius:0.5];
    if (!(self->_effectApplied & 1)) goto label_0x4743d0;
    if (self->_appliedClear != self->_clearStyle) goto label_0x4743d0;
    r12 = hook_or_fn_0x45a5f0(r9, @selector(layoutSubviews));
    if (!r12) goto label_0x4743a8;
    r13 = [self glassView];
    r14 = [(id)r13 effect];
    if (!r14) goto label_0x4743d0;

label_0x4743a8: ;
    r15 = hook_or_fn_0x45a5f0();
    if ((r15 & 1)) goto label_0x4743dc;
    r16 = [self glassView];
    r17 = hook_or_fn_0x45f670(r16);
    goto label_0x4743dc;

label_0x4743d0: ;
    r18 = [self applyGlassClear:self->_clearStyle];

label_0x4743dc: ;
    r19 = [self dotView];
    r20 = [(id)r19 setFrame:CGRectMake(12, d1, 6.5, 6.5)];
    r21 = [self textLabel];
    r22 = [(id)r21 sizeThatFits:v2];
    r23 = [self textLabel];
    r24 = [(id)r23 setFrame:CGRectMake(23.5, d1, 6.5, 6.5)];

label_0x474464: ;
    return;
}

// [0x47446c..0x474478]
- (id)glassView {
    return self->_glassView;
}

// [0x474478..0x4744a4]
- (void)setGlassView:(id)glassView {
    self->_glassView = glassView;
    return;
}

// [0x4744a4..0x4744b0]
- (id)dotView {
    return self->_dotView;
}

// [0x4744b0..0x4744dc]
- (void)setDotView:(id)dotView {
    self->_dotView = dotView;
    return;
}

// [0x4744dc..0x4744e8]
- (id)textLabel {
    return self->_textLabel;
}

// [0x4744e8..0x474514]
- (void)setTextLabel:(id)textLabel {
    self->_textLabel = textLabel;
    return;
}

// [0x474514..0x474520]
- (BOOL)clearStyle {
    return self->_clearStyle;
}

// [0x474520..0x47452c]
- (void)setClearStyle:(BOOL)clearStyle {
    self->_clearStyle = clearStyle;
    return;
}

// [0x47452c..0x474538]
- (BOOL)appliedClear {
    return self->_appliedClear;
}

// [0x474538..0x474544]
- (void)setAppliedClear:(BOOL)appliedClear {
    self->_appliedClear = appliedClear;
    return;
}

// [0x474544..0x474550]
- (BOOL)effectApplied {
    return self->_effectApplied;
}

// [0x474550..0x47455c]
- (void)setEffectApplied:(BOOL)effectApplied {
    self->_effectApplied = effectApplied;
    return;
}

// [0x47455c..0x474568]
- (BOOL)draggable {
    return self->_draggable;
}

// [0x474568..0x474574]
- (void)setDraggable:(BOOL)draggable {
    self->_draggable = draggable;
    return;
}

// [0x474574..0x474580]
- (BOOL)isDragging {
    return self->_isDragging;
}

// [0x474580..0x47458c]
- (void)setIsDragging:(BOOL)isDragging {
    self->_isDragging = isDragging;
    return;
}

// [0x47458c..0x474598]
- (CGPoint)panStartCenter {
    return self->_panStartCenter;
}

// [0x474598..0x4745a4]
- (void)setPanStartCenter:(CGPoint)panStartCenter {
    self->_panStartCenter = panStartCenter;
    return;
}

// [0x4745a4..0x4745b0]
- (id)posXKey {
    return self->_posXKey;
}

// [0x4745b0..0x4745bc]
- (void)setPosXKey:(id)posXKey {
    self->_posXKey = posXKey;
    return;
}

// [0x4745bc..0x4745c8]
- (id)posYKey {
    return self->_posYKey;
}

// [0x4745c8..0x4745d4]
- (void)setPosYKey:(id)posYKey {
    self->_posYKey = posYKey;
    return;
}

// [0x4745d4..0x4745e0]
- (id)lockedKey {
    return self->_lockedKey;
}

// [0x4745e0..0x4745ec]
- (void)setLockedKey:(id)lockedKey {
    self->_lockedKey = lockedKey;
    return;
}

// [0x4745ec..0x474624]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
