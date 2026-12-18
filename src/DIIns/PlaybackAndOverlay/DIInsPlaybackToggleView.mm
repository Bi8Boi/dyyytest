// ============================================================================
//  DIInsPlaybackToggleView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsPlaybackToggleView : UIView
//  Layout    : Binary Class @ 0x8882e8 | Instance Size: 48 bytes
//  Members   : 5 ivars, 5 properties, 20 methods, 14 helper/hook funcs
//  Class Refs: AWEDPlayerViewController_Merge, AWEPlayVideoViewController, DIInsGlassCircleButton, DIInsMoreRowView, NSArray, NSNull, UIColor, UIImpactFeedbackGenerator (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x423f60..0x423fa0]
DYVal hook_or_fn_0x423f60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYCallSDK(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(glassView));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x424de8..0x424e44]
DYVal hook_or_fn_0x424de8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 1);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(playButton));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    r5 = DYMsg(arg0[0x20], @selector(audioButton));
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x0);
    return r5;
}

// [0x424e44..0x424eb0]
DYVal hook_or_fn_0x424e44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x30;
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(playButton));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x30);
    r5 = DYCallSDK(CGAffineTransformMakeScale, r3, arg1, &local_0x30, arg3);
    r6 = DYMsg(arg0[0x20], @selector(audioButton));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x30);
    return r6;
}

// [0x424eb0..0x424edc]
DYVal hook_or_fn_0x424eb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(shown));
    if (!(r1 & 1)) goto label_0x424ed0;
    return r1;
    return DYMsg(arg0[0x20], @selector(setHidden:), 1);

label_0x424ed0: ;
    return (DYVal)DYVal();
}

// [0x424edc..0x424f70] // Refs: AWEDPlayerViewController_Merge, AWEPlayVideoViewController
DYVal hook_or_fn_0x424edc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x424f5c;

label_0x424f20: ;
    if (!DYCallSDK(NSClassFromString, @"AWEDPlayerViewController_Merge")) goto label_0x424f2c;
    r1 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEDPlayerViewController_Merge"));
    if ((r1 & 1)) goto label_0x424f58;

label_0x424f2c: ;
    if (!DYCallSDK(NSClassFromString, @"AWEPlayVideoViewController")) goto label_0x424f38;
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEPlayVideoViewController"));
    if ((r2 & 1)) goto label_0x424f58;

label_0x424f38: ;
    r3 = DYMsg(arg0, @selector(nextResponder));
    if (!r3) goto label_0x424f5c;
    goto label_0x424f20;
    return r3;

label_0x424f58: ;
label_0x424f5c: ;
    return (DYVal)DYVal();
}

// [0x424f70..0x425278] // Refs: NSArray, NSNull
DYVal hook_or_fn_0x424f70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29, v30, v8;
    if (!arg0) goto label_0x425260;
    r1 = DYCallSDK(NSSelectorFromString, @"setMute:", arg1, v30, arg3);
    r2 = DYCallSDK(NSSelectorFromString, @"setMuted:", arg1, v30, arg3);
    r3 = DYCallSDK(NSSelectorFromString, @"setIsMute:", arg1, v30, arg3);
    r4 = DYCallSDK(NSSelectorFromString, @"setMuteWithInactiveAudio:", arg1, v30, arg3);
    r5 = hook_or_fn_0x4253e8(arg0, @"playerViewController", v30, arg3);
    r6 = hook_or_fn_0x4253e8(arg0, @"playerController", v30, arg3);
    r7 = hook_or_fn_0x4253e8(r5, @"playerController", v30, arg3);
    r8 = hook_or_fn_0x4253e8(arg0, @"dHandler", v30, arg3);
    r9 = hook_or_fn_0x4253e8(r8, @"playerAction", v30, arg3);
    r10 = hook_or_fn_0x4253e8(arg0, @"pageContext", v30, arg3);
    r11 = hook_or_fn_0x4253e8(arg0, @"videoController", v30, arg3);
    if (r5) goto label_0x4250ac;
    r12 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x4250ac: ;
    if (r6) goto label_0x4250cc;
    r13 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x4250cc: ;
    if (r7) goto label_0x4250f4;
    r14 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x4250f4: ;
    if (r9) goto label_0x425118;
    r15 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x425118: ;
    if (r11) goto label_0x42513c;
    r16 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x42513c: ;
    r17 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 6);
    if (r11) goto label_0x42516c;

label_0x42516c: ;
    if (r9) goto label_0x425178;

label_0x425178: ;
    if (r7) goto label_0x425184;

label_0x425184: ;
    if (r6) goto label_0x425190;

label_0x425190: ;
    if (r5) goto label_0x42519c;
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r18) goto label_0x425220;

label_0x4251b8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4251c8;
    r19 = DYCallSDK(objc_enumerationMutation, r17);
    if (!(*DYVal(v8))[0]) goto label_0x425208;
    r20 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if ((*DYVal(v8))[0] == r20) goto label_0x425208;
    r21 = hook_or_fn_0x425444((*DYVal(v8))[0], r2, arg1);
    r22 = hook_or_fn_0x425444((*DYVal(v8))[0], r1, arg1);
    r23 = hook_or_fn_0x425444((*DYVal(v8))[0], r4, arg1);
    if ((0 + 1) < r18) goto label_0x4251bc;
    r24 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r24) goto label_0x4251b8;
    r25 = hook_or_fn_0x425444(r10, r3, arg1, &local_0xa0);
    r26 = hook_or_fn_0x425444(r10, r1, arg1, &local_0xa0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x425274;
    return arg0;

label_0x425274: ;

label_0x42519c: ;
label_0x4251bc: ;
label_0x4251c8: ;
label_0x425208: ;
label_0x425220: ;
label_0x425260: ;
    return (DYVal)DYVal();
}

// [0x425278..0x4252b8]
DYVal hook_or_fn_0x425278(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (g_data_0x88bef7 != 1) goto label_0x4252b0;
    if (!*(arg0 + 0x20)) goto label_0x4252b0;
    r1 = hook_or_fn_0x424f70(*(arg0 + 0x20), 1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x4252b0: ;
    return v0;
}

// [0x4252b8..0x4253e8]
DYVal hook_or_fn_0x4252b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    *arg1 = 0;
    r1 = DYMsg(arg0, @selector(superview));
    r2 = DYMsg(r1, @selector(superview));
    if (!r2) goto label_0x4253c4;
    r3 = DYMsg(r2, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x4253bc;

label_0x42532c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x42533c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    if ((*DYVal(v8))[0] == r1) goto label_0x425390;
    r6 = DYMsg((*DYVal(v8))[0], @selector(nextResponder));
    if (!r6) goto label_0x425378;
    r7 = DYMsg(r6, @selector(class));
    r8 = DYCallSDK(NSStringFromClass, r7);
    goto label_0x425380;

label_0x425378: ;
    r9 = DYMsg(@"", @selector(containsString:), @"PlayInteraction");
    if (r9) goto label_0x4253a8;
    if ((0 + 1) < r4) goto label_0x425330;
    r10 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r10) goto label_0x42532c;
    goto label_0x4253bc;
    *arg1 = (*DYVal(v8))[0];
    if (stack_chk_guard != arg1) goto label_0x4253e4;
    return r2;

label_0x4253e4: ;

label_0x425330: ;
label_0x42533c: ;
label_0x425380: ;
label_0x425390: ;
label_0x4253a8: ;
label_0x4253bc: ;
label_0x4253c4: ;
    return (DYVal)DYVal();
}

// [0x4253e8..0x425444]
DYVal hook_or_fn_0x4253e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x42542c;
    r1 = DYMsg(arg1, @selector(length));
    if (!r1) goto label_0x42542c;
    r2 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x425430;
    r3 = DYCallSDK(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DYCallSDK(objc_end_catch, r3, arg1, arg1, arg3);

label_0x42542c: ;
    return 0;

label_0x425430: ;
    return (DYVal)DYVal();
}

// [0x425444..0x4254ac] // Refs: NSNull
DYVal hook_or_fn_0x425444(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x425494;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (!arg1) goto label_0x425494;
    if (arg0 == r1) goto label_0x425494;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x425494;
    r3 = DYMsg(arg0, arg1, arg2);

label_0x425494: ;
    return arg0;
    r4 = DYCallSDK(objc_begin_catch, arg0);
    r5 = DYCallSDK(objc_end_catch, r4);
    goto label_0x425494;
    return (DYVal)DYVal();
}

// [0x4254ac..0x4254f0]
DYVal hook_or_fn_0x4254ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(audioButton));
    r2 = DYMsg(r1, @selector(iconView));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x4254f0..0x425514]
DYVal hook_or_fn_0x4254f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(handleAudioToggle));
    return *(arg0 + 0x20);
}

// [0x425514..0x425538]
DYVal hook_or_fn_0x425514(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(handlePlayTap));
    return *(arg0 + 0x20);
}

// [0x425808..0x425d84] // Refs: DIInsMoreRowView
DYVal hook_or_fn_0x425808(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x88fde0)(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x45ed64(r1, arg1, arg2, v30);
    if (!r2) goto label_0x42588c;
    r3 = hook_or_fn_0x426a44(r1, arg1, arg2, v30);
    if ((r3 & 1)) goto label_0x42588c;
    r4 = hook_or_fn_0x426888(arg0, arg1, arg2, v30);
    if (!r4) goto label_0x425888;
    r5 = DYMsg(r4, @selector(hitButtonForWindowPoint:), arg2);
    if (!r5) goto label_0x425888;
    goto label_0x4259b4;
    if (g_data_0x88bec7 == 1) goto label_0x4258bc;
    r6 = DYMsg(g_data_0x88f360, @selector(isHidden));
    if (!(r6 & 1)) goto label_0x42594c;

label_0x4258bc: ;
    if (!arg0) goto label_0x425968;
    r7 = hook_or_fn_0x3bdcf8();
    if (!r7) goto label_0x425968;
    if ((*DYVal(0x88f398))) goto label_0x425968;
    r8 = DYMsg(g_data_0x88f3a0, @selector(allObjects));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r9) goto label_0x425944;

label_0x4258fc: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x42590c;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x42590c: ;
    r11 = DYMsg(v8[0], @selector(isVisiblyActiveInWindow:), arg0);
    if (!r11) goto label_0x425930;
    r12 = DYMsg(v8[0], @selector(isWindowPointInHotzone:), arg0);
    if ((r12 & 1)) goto label_0x425c14;
    if ((0 + 1) < r9) goto label_0x425900;
    r13 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r13) goto label_0x4258fc;
    goto label_0x425968;

label_0x42594c: ;
    r14 = DYMsg(r13[0x360], @selector(frame));
    r15 = DYCallSDK(CGRectContainsPoint, r14);
    if (!r15) goto label_0x425968;
    goto label_0x42596c;

label_0x425968: ;
    if (!0) goto label_0x425984;
    goto label_0x42599c;

label_0x425984: ;
    if (!arg0) goto label_0x425998;
    r16 = hook_or_fn_0x4509b4();
    if (!r16) goto label_0x425998;
    r17 = hook_or_fn_0x45f060(r16);
    if (!(r17 & 1)) goto label_0x4259d0;

label_0x425998: ;
    if (stack_chk_guard != v8) goto label_0x425d80;
    return ((0 == 0) ? DYVal(r1 ) : DYVal(0));

label_0x4259d0: ;
    if (!r1) goto label_0x425c48;
    r18 = hook_or_fn_0x02c6b4(r1);
    if (!r1) goto label_0x425bfc;
    r19 = DYMsg(r1, @selector(class));
    r20 = DYCallSDK(NSStringFromClass, r19);
    r21 = DYMsg(r20, @selector(containsString:), @"Comment");
    if ((r21 & 1)) goto label_0x425c2c;
    r22 = DYMsg(r20, @selector(containsString:), @"Share");
    if ((r22 & 1)) goto label_0x425c2c;
    r23 = DYMsg(r20, @selector(containsString:), @"LongPress");
    if ((r23 & 1)) goto label_0x425c2c;
    r24 = DYMsg(r20, @selector(containsString:), @"Setting");
    if ((r24 & 1)) goto label_0x425c2c;
    r25 = DYMsg(r20, @selector(containsString:), @"Alert");
    if ((r25 & 1)) goto label_0x425c2c;
    r26 = DYMsg(r20, @selector(containsString:), @"Sheet");
    if ((r26 & 1)) goto label_0x425c2c;
    r27 = DYMsg(r20, @selector(containsString:), @"DUXVisualEffect");
    if ((r27 & 1)) goto label_0x425c2c;
    r28 = DYMsg(r20, @selector(containsString:), @"Popup");
    if ((r28 & 1)) goto label_0x425c2c;
    r29 = DYMsg(r20, @selector(containsString:), @"DISettings");
    if ((r29 & 1)) goto label_0x425c2c;
    r30 = DYMsg(r20, @selector(hasPrefix:), @"DIInsLiquidGlass");
    if ((r30 & 1)) goto label_0x425c2c;
    r31 = DYMsg(r20, @selector(hasPrefix:), @"DIInsMore");
    if ((r31 & 1)) goto label_0x425bd8;
    r32 = DYMsg(r20, @selector(hasPrefix:), @"AWEDPlayer");
    if ((r32 & 1)) goto label_0x425bd8;
    r33 = DYMsg(r20, @selector(hasPrefix:), @"AWEPlayInteraction");
    if ((r33 & 1)) goto label_0x425bd8;
    r34 = DYMsg(r20, @selector(hasPrefix:), @"AWEElementStack");
    if ((r34 & 1)) goto label_0x425bd8;
    r35 = DYMsg(r20, @selector(hasPrefix:), @"AWEFeed");
    if ((r35 & 1)) goto label_0x425bd8;
    r36 = DYMsg(r20, @selector(hasPrefix:), @"AWEAwemePlay");
    if ((r36 & 1)) goto label_0x425bd8;
    r37 = DYMsg(r20, @selector(hasPrefix:), @"AWEStoryContainer");
    if ((r37 & 1)) goto label_0x425bd8;
    r38 = DYMsg(r20, @selector(hasPrefix:), @"AWEProgress");
    if ((r38 & 1)) goto label_0x425bd8;
    r39 = DYMsg(r20, @selector(hasPrefix:), @"TTPlayer");
    if ((r39 & 1)) goto label_0x425bd8;
    r40 = DYMsg(r20, @selector(hasPrefix:), @"TTMetal");
    if ((r40 & 1)) goto label_0x425bd8;
    r41 = DYMsg(r20, @selector(hasPrefix:), @"AWEGradient");
    if ((r41 & 1)) goto label_0x425bd8;
    r42 = DYMsg(r20, @selector(hasPrefix:), @"DDanmaku");
    if ((r42 & 1)) goto label_0x425bd8;
    r43 = DYMsg(r20, @selector(containsString:), @"KnowledgeTouchCapture");
    if (!r43) goto label_0x425bdc;

label_0x425bd8: ;
    r44 = DYMsg(r1, @selector(superview));
    if (r44) goto label_0x425a20;

label_0x425bfc: ;
    if (!(1 & 1)) goto label_0x425998;
    goto label_0x425c4c;

label_0x425c14: ;
    r45 = DYMsg(@"Share", @selector(dotBtn));
    goto label_0x42596c;
    goto label_0x42599c;

label_0x425c48: ;

label_0x425c4c: ;
    r46 = hook_or_fn_0x3e6120();
    r47 = DYMsg(g_data_0x88f688, @selector(allObjects));
    r48 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r48) goto label_0x425d68;

label_0x425c94: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x425ca4;
    r49 = DYCallSDK(objc_enumerationMutation, r47);

label_0x425ca4: ;
    r50 = DYMsg(objc_getClass("DIInsMoreRowView"), @selector(class));
    r51 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r50);
    if (!(r51 & 1)) goto label_0x425d14;
    r52 = DYMsg(v8[0], @selector(isVisiblyActiveInWindow:), arg0);
    if (!r52) goto label_0x425d10;
    r53 = DYMsg(v8[0], @selector(isWindowPointInHotzone:), arg0);
    if (!r53) goto label_0x425d10;
    if (!r46) goto label_0x425d04;
    r54 = hook_or_fn_0x3e6120(v8[0], r50, arg0);
    if (r54 == r46) goto label_0x425d48;
    if ((0 + 1) < r48) goto label_0x425c98;
    r55 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r55) goto label_0x425c94;
    if (!v8[0]) goto label_0x425d74;
    r56 = DYMsg(v8[0], @selector(hitView));
    goto label_0x425d60;

label_0x425d48: ;
    r57 = DYMsg(v8[0], @selector(hitView));

label_0x425d60: ;
    goto label_0x42599c;

label_0x425d74: ;
    goto label_0x425d6c;

label_0x425d80: ;

label_0x425888: ;
label_0x42588c: ;
label_0x425900: ;
label_0x425930: ;
label_0x425944: ;
label_0x42596c: ;
label_0x42599c: ;
label_0x4259b4: ;
label_0x425a20: ;
label_0x425bdc: ;
label_0x425c2c: ;
label_0x425c98: ;
label_0x425d04: ;
label_0x425d10: ;
label_0x425d14: ;
label_0x425d68: ;
label_0x425d6c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsPlaybackToggleView

@implementation DIInsPlaybackToggleView

// [0x423fa0..0x4241a0]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x30, local_0x58, local_0x8;
    DYVal v0, v3, v4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsPlaybackToggleView")), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 64, 112));
    if (!r1) goto label_0x424160;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r5 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r6 = DYMsg(r1, @selector(setHidden:), 1);
    *&local_0x58 = /* weak */ r1;
    r7 = DYMsg(DYMsg(objc_getClass("DIInsGlassCircleButton"), @selector(alloc)), @selector(initWithDiameter:iconSide:isPrimary:), 0, v3, v4);
    ((DIInsPlaybackToggleView *)(id)DYVal(r1))->_audioButton = r7;
    r8 = DYMsg(((DIInsPlaybackToggleView *)(id)DYVal(r1))->_audioButton, @selector(setFrame:), CGRectMake(14, 0.0, 36, 112));
    r9 = DYMsg(((DIInsPlaybackToggleView *)(id)DYVal(r1))->_audioButton, @selector(setAccessibilityLabel:), @"声音开关");
    r10 = DYMsg(((DIInsPlaybackToggleView *)(id)DYVal(r1))->_audioButton, @selector(setOnTap:), &local_0x30);
    r11 = DYMsg(r1, @selector(addSubview:), ((DIInsPlaybackToggleView *)(id)DYVal(r1))->_audioButton);
    r12 = DYMsg(DYMsg(objc_getClass("DIInsGlassCircleButton"), @selector(alloc)), @selector(initWithDiameter:iconSide:isPrimary:), 1, v3, v4);
    ((DIInsPlaybackToggleView *)(id)DYVal(r1))->_playButton = r12;
    r13 = DYMsg(((DIInsPlaybackToggleView *)(id)DYVal(r1))->_playButton, @selector(setFrame:), CGRectMake(0.0, 48, 64, 112));
    r14 = DYMsg(((DIInsPlaybackToggleView *)(id)DYVal(r1))->_playButton, @selector(setAccessibilityLabel:), @"继续播放");
    r15 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r16 = hook_or_fn_0x41bcc8(r15, &local_0x58, @"继续播放");
    r17 = DYMsg(((DIInsPlaybackToggleView *)(id)DYVal(r1))->_playButton, @selector(iconView));
    r18 = DYMsg(r17, @selector(setImage:), r16);
    r19 = DYMsg(((DIInsPlaybackToggleView *)(id)DYVal(r1))->_playButton, @selector(setOnTap:), &local_0x8);
    r20 = DYMsg(r1, @selector(addSubview:), ((DIInsPlaybackToggleView *)(id)DYVal(r1))->_playButton);
    r21 = DYMsg(r1, @selector(refreshAudioIcon));

label_0x424160: ;
    return r1;
    goto label_0x424180;
    goto label_0x424190;
    goto label_0x424194;
    goto label_0x424198;

label_0x424190: ;
    r22 = __Unwind_Resume(v0);

label_0x424180: ;
label_0x424194: ;
label_0x424198: ;
    return (id)DYVal();
}

// [0x4241a0..0x424264]
- (void)refreshAudioIcon {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r2 = hook_or_fn_0x41bddc(g_data_0x88bef7, r1);
    r3 = DYMsg(self, @selector(audioButton));
    r4 = DYMsg(r3, @selector(iconView));
    r5 = DYMsg(r4, @selector(setImage:), r2);
    r6 = DYMsg(self, @selector(audioButton));
    r7 = DYMsg(r6, @selector(setAccessibilityLabel:), ((g_data_0x88bef7 != 0) ? DYVal(@"已静音，轻触开启声音" ) : DYVal(@"已开启声音，轻触静音")));
    return;
}

// [0x424264..0x424338]
- (BOOL)isVisiblyActiveInWindow:(id)isVisiblyActiveInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3;
    r1 = DYMsg(self, @selector(shown));
    if (!r1) goto label_0x4242dc;
    r2 = DYMsg(self, @selector(isHidden));
    if ((r2 & 1)) goto label_0x4242dc;
    r3 = DYMsg(self, @selector(alpha));
    if (isVisiblyActiveInWindow > 0.05) goto label_0x4242dc;
    r4 = DYMsg(self, @selector(window));
    if (!r4) goto label_0x4242dc;
    if (!isVisiblyActiveInWindow) goto label_0x4242f0;
    r5 = DYMsg(self, @selector(window));
    if (r5 == isVisiblyActiveInWindow) goto label_0x4242f0;

label_0x4242dc: ;
    return 0;
    r6 = DYMsg(0, @selector(bounds));
    r7 = DYMsg(0, @selector(window));
    r8 = DYMsg(0, @selector(convertRect:toView:), r7, v3);
    r9 = DYMsg(0, @selector(window));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectIntersectsRect, r10, r7);
    goto label_0x4242e0;

label_0x4242e0: ;
label_0x4242f0: ;
    return (BOOL)DYVal();
}

// [0x424338..0x4243cc]
- (BOOL)isPointInAudioHotzoneInWindow:(CGPoint)isPointInAudioHotzoneInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v3;
    r1 = DYMsg(self, @selector(window));
    r2 = DYMsg(self, @selector(isVisiblyActiveInWindow:), r1);
    if (!r2) goto label_0x4243c0;
    r3 = DYMsg(self, @selector(audioButton));
    r4 = DYMsg(self, @selector(window));
    r5 = DYMsg(r3, @selector(convertPoint:fromView:), r4, v3);
    r6 = DYMsg(self, @selector(audioButton));
    r7 = DYMsg(r6, @selector(pointInside:withEvent:), 0, v3);
    goto label_0x4243c4;

label_0x4243c0: ;

label_0x4243c4: ;
    return v0;
}

// [0x4243cc..0x4244d8]
- (id)hitButtonForWindowPoint:(CGPoint)hitButtonForWindowPoint {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v0, v3;
    r1 = DYMsg(self, @selector(window));
    r2 = DYMsg(self, @selector(isVisiblyActiveInWindow:), r1);
    if (!r2) goto label_0x4244cc;
    r3 = DYMsg(self, @selector(audioButton));
    r4 = DYMsg(self, @selector(window));
    r5 = DYMsg(r3, @selector(convertPoint:fromView:), r4, v3);
    r6 = DYMsg(self, @selector(audioButton));
    r7 = DYMsg(r6, @selector(pointInside:withEvent:), 0, v3);
    if (!r7) goto label_0x424468;
    r8 = DYMsg(self, @selector(audioButton));
    goto label_0x4244d0;

label_0x424468: ;
    r9 = DYMsg(self, @selector(playButton));
    r10 = DYMsg(self, @selector(window));
    r11 = DYMsg(r9, @selector(convertPoint:fromView:), r10, v3);
    r12 = DYMsg(self, @selector(playButton));
    r13 = DYMsg(r12, @selector(pointInside:withEvent:), 0, v3);
    if (!r13) goto label_0x4244cc;
    r14 = DYMsg(self, @selector(playButton));
    goto label_0x4244d0;

label_0x4244cc: ;

label_0x4244d0: ;
    return v0;
}

// [0x4244d8..0x4245cc]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v3;
    r1 = DYMsg(self, @selector(isHidden));
    if ((r1 & 1)) goto label_0x4245b8;
    r2 = DYMsg(self, @selector(alpha));
    if (hitTest > 0.05) goto label_0x4245b8;
    r3 = DYMsg(self, @selector(isUserInteractionEnabled));
    if (!r3) goto label_0x4245b8;
    r4 = DYMsg(self, @selector(audioButton));
    r5 = DYMsg(r4, @selector(convertPoint:fromView:), self, withEvent);
    r6 = DYMsg(self, @selector(audioButton));
    r7 = DYMsg(r6, @selector(pointInside:withEvent:), hitTest, withEvent);
    if (!r7) goto label_0x424564;
    r8 = DYMsg(self, @selector(audioButton));
    goto label_0x4245b0;

label_0x424564: ;
    r9 = DYMsg(self, @selector(playButton));
    r10 = DYMsg(r9, @selector(convertPoint:fromView:), self, v3);
    r11 = DYMsg(self, @selector(playButton));
    r12 = DYMsg(r11, @selector(pointInside:withEvent:), hitTest, v3);
    if (!r12) goto label_0x4245b8;
    r13 = DYMsg(self, @selector(playButton));

label_0x4245b0: ;
    goto label_0x4245bc;

label_0x4245b8: ;
    return 0;

label_0x4245bc: ;
    return (id)DYVal();
}

// [0x4245cc..0x4247ac]
- (void)handleAudioToggle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x30, local_0x8, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v30, v5, v6, v7, v8;
    double d0 = 0.0;
    r1 = DYCallSDK(CACurrentMediaTime, self, v30);
    g_data_0x88fdd0 = d0;
    g_data_0x88bef7 = g_data_0x88bef7;
    r2 = DYMsg(self, @selector(boundPlayerVC));
    if (!r2) goto label_0x42462c;
    goto label_0x424650;

label_0x42462c: ;
    r3 = DYMsg(self, @selector(boundPauseIcon));
    r4 = hook_or_fn_0x424edc(r3);
    r5 = hook_or_fn_0x424f70(r4, g_data_0x88bef7);
    r6 = DYMsg(self, @selector(refreshAudioIcon));
    r7 = DYMsg(g_data_0x88fdc0, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xd8, 16);
    if (!r8) goto label_0x4246f4;

label_0x4246a0: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x4246b0;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bef8);
    if (r10 == 0) goto label_0x4246d8;
    r11 = DYMsg(r10, @selector(refreshAudioIcon));
    if ((0 + 1) < r8) goto label_0x4246a4;
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xd8, 16);
    if (r12) goto label_0x4246a0;
    r13 = hook_or_fn_0x45c5d0(r7, 0x88bef8, &local_0x90, &local_0xd8);
    if (!r13) goto label_0x424718;
    r14 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r15 = DYMsg(r14, @selector(impactOccurred));

label_0x424718: ;
    r16 = DYCallSDK(CGAffineTransformMakeScale);
    r17 = DYMsg(self, @selector(audioButton));
    r18 = DYMsg(r17, @selector(iconView));
    r19 = DYMsg(r18, @selector(setTransform:), &local_0x30);
    r20 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    if (stack_chk_guard != 0x5c0000) goto label_0x4247a8;
    return;

label_0x4247a8: ;

label_0x424650: ;
label_0x4246a4: ;
label_0x4246b0: ;
label_0x4246d8: ;
label_0x4246f4: ;
    return;
}

// [0x4247ac..0x424a18]
- (void)handlePlayTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x10, local_0x38, local_0x8;
    DYVal v2;
    r1 = DYMsg(self, @selector(boundPlayerVC));
    if (!r1) goto label_0x4247e4;
    goto label_0x424808;

label_0x4247e4: ;
    r2 = DYMsg(self, @selector(boundPauseIcon));
    r3 = hook_or_fn_0x424edc(r2);
    r4 = DYMsg(self, @selector(boundPauseIcon));
    r5 = DYMsg(self, @selector(setShown:animated:), 0, 1);
    if (!r3) goto label_0x4248a0;
    r6 = DYCallSDK(NSSelectorFromString, @"playWithAnimation", 0, 1);
    r7 = DYCallSDK(NSSelectorFromString, @"play", 0, 1);
    r8 = DYCallSDK(NSSelectorFromString, @"hidePauseIcon", 0, 1);
    r9 = DYCallSDK(NSSelectorFromString, @"setIsPausedByUserClick:", 0, 1);
    r10 = DYCallSDK(objc_opt_respondsToSelector, r3, r9, 0, 1);
    if (!(r10 & 1)) goto label_0x424884;
    r11 = DYMsg(r3, r9, 0);

label_0x424884: ;
    r12 = DYCallSDK(objc_opt_respondsToSelector, r3, r6);
    if (!(r12 & 1)) goto label_0x4248ac;
    r13 = DYMsg(r3, r6, v2);
    goto label_0x4248c4;

label_0x4248a0: ;
    if (r4) goto label_0x424928;
    goto label_0x4249fc;

label_0x4248ac: ;
    r14 = DYCallSDK(objc_opt_respondsToSelector, r3, r7);
    if (!(r14 & 1)) goto label_0x4248cc;
    r15 = DYMsg(r3, r7, v2);

label_0x4248c4: ;
    goto label_0x4248d0;

label_0x4248cc: ;
    r16 = DYCallSDK(objc_opt_respondsToSelector, r3, r8);
    if (!(r16 & 1)) goto label_0x4248e0;
    r17 = DYMsg(r3, r8, v2);
    if (g_data_0x88bef7 != 1) goto label_0x424924;
    r18 = hook_or_fn_0x424f70(r3, 1);
    *&local_0x38 = /* weak */ r3;
    r19 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x10);

label_0x424924: ;
    if (!r4) goto label_0x4249fc;
    r20 = hook_or_fn_0x4252b8(r4, &local_0x8);
    if (!&local_0x10) goto label_0x4249a4;
    r21 = DYMsg(&local_0x10, @selector(nextResponder));
    r22 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r23 = DYCallSDK(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x4249a4;
    r24 = DYMsg(&local_0x10, @selector(nextResponder));
    r25 = DYCallSDK(NSSelectorFromString, @"pause:", r22);
    if ((0 & 1)) goto label_0x4249a0;
    r26 = DYCallSDK(objc_opt_respondsToSelector, r24, r25);
    if (!(r26 & 1)) goto label_0x4249a0;
    r27 = DYMsg(r24, r25, 0);

label_0x4249a4: ;
    r28 = DYCallSDK(NSSelectorFromString, @"dimissPauseIcon");
    r29 = DYCallSDK(objc_opt_respondsToSelector, r4, r28);
    if (!(r29 & 1)) goto label_0x424a00;
    r30 = DYMsg(r4, r28, v2);
    goto label_0x424a00;
    if (r28 != 1) goto label_0x424a14;
    r31 = DYCallSDK(objc_begin_catch, r30, r28);
    r32 = DYCallSDK(objc_end_catch, r31, r28);
    goto label_0x4249a0;
    if (r28 != 1) goto label_0x424a14;
    r33 = DYCallSDK(objc_begin_catch, r32, r28);
    r34 = DYCallSDK(objc_end_catch, r33, r28);
    goto label_0x424a00;
    if (r28 != 1) goto label_0x424a14;
    r35 = DYCallSDK(objc_begin_catch, r34, r28);
    r36 = DYCallSDK(objc_end_catch, r35, r28);
    if (r4) goto label_0x424928;

label_0x4249fc: ;
    return;

label_0x424a14: ;
    r37 = __Unwind_Resume();

label_0x424808: ;
label_0x4248d0: ;
label_0x4248e0: ;
label_0x424928: ;
label_0x4249a0: ;
label_0x424a00: ;
    return;
}

// [0x424a18..0x424cd0]
- (void)setShown:(BOOL)shown animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x30, local_0x8, local_0x88;
    DYVal v0, v29, v5, v6, v7;
    if (!(shown & 1)) goto label_0x424aac;
    (*DYVal(0x88fdc8)) = /* weak */ self;
    if (self->_shown != shown) goto label_0x424b48;
    r1 = DYMsg(self, @selector(isHidden));
    if ((r1 & 1)) goto label_0x424b48;
    r2 = DYMsg(self, @selector(alpha));
    if (shown <= 0.95) goto label_0x424b48;
    r3 = DYMsg(self, @selector(refreshAudioIcon));
    r4 = DYMsg(self, @selector(superview));
    r5 = DYMsg(r4, @selector(bringSubviewToFront:), self);
    return;

label_0x424aac: ;
    if (*v0 != self) goto label_0x424ac4;
    (*DYVal(0x88fdc8)) = /* weak */ 0;

label_0x424ac4: ;
    if (self->_shown != shown) goto label_0x424ae0;
    r6 = DYMsg(self, @selector(isHidden));
    if ((r6 & 1)) goto label_0x424c9c;

label_0x424ae0: ;
    self->_shown = shown;
    if (!r4) goto label_0x424cb0;
    r7 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10006, &local_0x30, &local_0x8, v5, v6);
    goto label_0x424c9c;

label_0x424b48: ;
    self->_shown = shown;
    r8 = DYMsg(self, @selector(refreshAudioIcon));
    r9 = DYMsg(self, @selector(setHidden:), 0);
    r10 = DYMsg(self, @selector(superview));
    r11 = DYMsg(r10, @selector(bringSubviewToFront:), self);
    if (!r4) goto label_0x424c34;
    r12 = DYMsg(self, @selector(setAlpha:), 0.0);
    r13 = DYCallSDK(CGAffineTransformMakeScale, r12, self);
    r14 = DYMsg(self, @selector(playButton));
    r15 = DYMsg(r14, @selector(setTransform:), (v29 - 0x90));
    r16 = DYCallSDK(CGAffineTransformMakeScale, r14, (v29 - 0x90));
    r17 = DYMsg(self, @selector(audioButton));
    r18 = DYMsg(r17, @selector(setTransform:), (v29 - 0x90));
    r19 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x88, 0, v5, v6, v7, 0x5c0000);
    goto label_0x424c9c;
    r20 = DYMsg(self, @selector(setAlpha:), 1);
    r21 = DYCallSDK(CGAffineTransformMakeScale, r20, 6, &local_0x88);
    r22 = DYMsg(self, @selector(playButton));
    r23 = DYMsg(r22, @selector(setTransform:), (v29 - 0x90));
    r24 = DYMsg(self, @selector(audioButton));
    r25 = DYMsg(r24, @selector(setTransform:), (v29 - 0x90));

label_0x424c9c: ;
    return;
    r26 = DYMsg(r24, @selector(setAlpha:), 0.0);
    DYMsg(r24, @selector(setHidden:), 1);
    return;

label_0x424c34: ;
label_0x424cb0: ;
    return;
}

// [0x424cd0..0x424cdc]
- (id)audioButton {
    return self->_audioButton;
}

// [0x424cdc..0x424d08]
- (void)setAudioButton:(id)audioButton {
    self->_audioButton = audioButton;
    return;
}

// [0x424d08..0x424d14]
- (id)playButton {
    return self->_playButton;
}

// [0x424d14..0x424d40]
- (void)setPlayButton:(id)playButton {
    self->_playButton = playButton;
    return;
}

// [0x424d40..0x424d5c]
- (id)boundPauseIcon {
    return self->_boundPauseIcon;
}

// [0x424d5c..0x424d6c]
- (void)setBoundPauseIcon:(id)boundPauseIcon {
    self->_boundPauseIcon = boundPauseIcon;
    return;
}

// [0x424d6c..0x424d88]
- (id)boundPlayerVC {
    return self->_boundPlayerVC;
}

// [0x424d88..0x424d98]
- (void)setBoundPlayerVC:(id)boundPlayerVC {
    self->_boundPlayerVC = boundPlayerVC;
    return;
}

// [0x424d98..0x424da4]
- (BOOL)shown {
    return self->_shown;
}

// [0x424da4..0x424db0]
- (void)setShown:(BOOL)shown {
    self->_shown = shown;
    return;
}


@end
