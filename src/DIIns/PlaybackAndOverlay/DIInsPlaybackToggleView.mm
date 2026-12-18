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
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] glassView];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r2;
}

// [0x424de8..0x424e44]
DYVal hook_or_fn_0x424de8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] playButton];
    r4 = [(id)r3 setTransform:&local_0x0];
    r5 = [arg0[0x20] audioButton];
    r6 = [(id)r5 setTransform:&local_0x0];
    return r5;
}

// [0x424e44..0x424eb0]
DYVal hook_or_fn_0x424e44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x30;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] playButton];
    r4 = [(id)r3 setTransform:&local_0x30];
    r5 = DY_SDK_CALL(CGAffineTransformMakeScale, r3, arg1, &local_0x30, arg3);
    r6 = [arg0[0x20] audioButton];
    r7 = [(id)r6 setTransform:&local_0x30];
    return r6;
}

// [0x424eb0..0x424edc]
DYVal hook_or_fn_0x424eb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] shown];
    if (!(r1 & 1)) goto label_0x424ed0;
    return r1;
    return [arg0[0x20] setHidden:1];

label_0x424ed0: ;
    return (DYVal)DYVal();
}

// [0x424edc..0x424f70] // Refs: AWEDPlayerViewController_Merge, AWEPlayVideoViewController
DYVal hook_or_fn_0x424edc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x424f5c;

label_0x424f20: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEDPlayerViewController_Merge")) goto label_0x424f2c;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWEDPlayerViewController_Merge"));
    if ((r1 & 1)) goto label_0x424f58;

label_0x424f2c: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEPlayVideoViewController")) goto label_0x424f38;
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWEPlayVideoViewController"));
    if ((r2 & 1)) goto label_0x424f58;

label_0x424f38: ;
    r3 = [(id)arg0 nextResponder];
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
    r1 = DY_SDK_CALL(NSSelectorFromString, @"setMute:", arg1, v30, arg3);
    r2 = DY_SDK_CALL(NSSelectorFromString, @"setMuted:", arg1, v30, arg3);
    r3 = DY_SDK_CALL(NSSelectorFromString, @"setIsMute:", arg1, v30, arg3);
    r4 = DY_SDK_CALL(NSSelectorFromString, @"setMuteWithInactiveAudio:", arg1, v30, arg3);
    r5 = hook_or_fn_0x4253e8(arg0, @"playerViewController", v30, arg3);
    r6 = hook_or_fn_0x4253e8(arg0, @"playerController", v30, arg3);
    r7 = hook_or_fn_0x4253e8(r5, @"playerController", v30, arg3);
    r8 = hook_or_fn_0x4253e8(arg0, @"dHandler", v30, arg3);
    r9 = hook_or_fn_0x4253e8(r8, @"playerAction", v30, arg3);
    r10 = hook_or_fn_0x4253e8(arg0, @"pageContext", v30, arg3);
    r11 = hook_or_fn_0x4253e8(arg0, @"videoController", v30, arg3);
    if (r5) goto label_0x4250ac;
    r12 = [NSNull null];

label_0x4250ac: ;
    if (r6) goto label_0x4250cc;
    r13 = [NSNull null];

label_0x4250cc: ;
    if (r7) goto label_0x4250f4;
    r14 = [NSNull null];

label_0x4250f4: ;
    if (r9) goto label_0x425118;
    r15 = [NSNull null];

label_0x425118: ;
    if (r11) goto label_0x42513c;
    r16 = [NSNull null];

label_0x42513c: ;
    r17 = [NSArray arrayWithObjects:(v29 - 0x90) count:6];
    if (r11) goto label_0x42516c;

label_0x42516c: ;
    if (r9) goto label_0x425178;

label_0x425178: ;
    if (r7) goto label_0x425184;

label_0x425184: ;
    if (r6) goto label_0x425190;

label_0x425190: ;
    if (r5) goto label_0x42519c;
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r18) goto label_0x425220;

label_0x4251b8: ;
    if ((*v8) == (*v8)) goto label_0x4251c8;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);
    if (!(*v8)[0]) goto label_0x425208;
    r20 = [NSNull null];
    if ((*v8)[0] == r20) goto label_0x425208;
    r21 = hook_or_fn_0x425444((*v8)[0], r2, arg1);
    r22 = hook_or_fn_0x425444((*v8)[0], r1, arg1);
    r23 = hook_or_fn_0x425444((*v8)[0], r4, arg1);
    if ((0 + 1) < r18) goto label_0x4251bc;
    r24 = [(id)r17 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r24) goto label_0x4251b8;
    r25 = hook_or_fn_0x425444(r10, r3, arg1, &local_0xa0);
    r26 = hook_or_fn_0x425444(r10, r1, arg1, &local_0xa0);
    if ((*stack_chk_guard) != (*v8)) goto label_0x425274;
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
    r1 = [(id)arg0 superview];
    r2 = [(id)r1 superview];
    if (!r2) goto label_0x4253c4;
    r3 = [(id)r2 subviews];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x4253bc;

label_0x42532c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x42533c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    if ((*v8)[0] == r1) goto label_0x425390;
    r6 = [(*v8)[0] nextResponder];
    if (!r6) goto label_0x425378;
    r7 = [(id)r6 class];
    r8 = DY_SDK_CALL(NSStringFromClass, r7);
    goto label_0x425380;

label_0x425378: ;
    r9 = [@"" containsString:@"PlayInteraction"];
    if (r9) goto label_0x4253a8;
    if ((0 + 1) < r4) goto label_0x425330;
    r10 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r10) goto label_0x42532c;
    goto label_0x4253bc;
    *arg1 = (*v8)[0];
    if ((*stack_chk_guard) != arg1) goto label_0x4253e4;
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
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x42542c;
    r2 = [(id)arg0 valueForKey:arg1];
    goto label_0x425430;
    r3 = DY_SDK_CALL(objc_begin_catch, r2, arg1, arg1, arg3);
    r4 = DY_SDK_CALL(objc_end_catch, r3, arg1, arg1, arg3);

label_0x42542c: ;
    return 0;

label_0x425430: ;
    return (DYVal)DYVal();
}

// [0x425444..0x4254ac] // Refs: NSNull
DYVal hook_or_fn_0x425444(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x425494;
    r1 = [NSNull null];
    if (!arg1) goto label_0x425494;
    if (arg0 == r1) goto label_0x425494;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x425494;
    r3 = objc_msgSend(arg0, arg1, arg2);

label_0x425494: ;
    return arg0;
    r4 = DY_SDK_CALL(objc_begin_catch, arg0);
    r5 = DY_SDK_CALL(objc_end_catch, r4);
    goto label_0x425494;
    return (DYVal)DYVal();
}

// [0x4254ac..0x4254f0]
DYVal hook_or_fn_0x4254ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] audioButton];
    r2 = [(id)r1 iconView];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r1;
}

// [0x4254f0..0x425514]
DYVal hook_or_fn_0x4254f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) handleAudioToggle];
    return *(arg0 + 0x20);
}

// [0x425514..0x425538]
DYVal hook_or_fn_0x425514(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) handlePlayTap];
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
    r5 = [(id)r4 hitButtonForWindowPoint:arg2];
    if (!r5) goto label_0x425888;
    goto label_0x4259b4;
    if (g_data_0x88bec7 == 1) goto label_0x4258bc;
    r6 = [(id)g_data_0x88f360 isHidden];
    if (!(r6 & 1)) goto label_0x42594c;

label_0x4258bc: ;
    if (!arg0) goto label_0x425968;
    r7 = hook_or_fn_0x3bdcf8();
    if (!r7) goto label_0x425968;
    if (*0x88f398) goto label_0x425968;
    r8 = [(id)g_data_0x88f3a0 allObjects];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r9) goto label_0x425944;

label_0x4258fc: ;
    if ((*v8) == g_data_0x88f000) goto label_0x42590c;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x42590c: ;
    r11 = [v8[0] isVisiblyActiveInWindow:arg0];
    if (!r11) goto label_0x425930;
    r12 = [v8[0] isWindowPointInHotzone:arg0];
    if ((r12 & 1)) goto label_0x425c14;
    if ((0 + 1) < r9) goto label_0x425900;
    r13 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r13) goto label_0x4258fc;
    goto label_0x425968;

label_0x42594c: ;
    r14 = [r13[0x360] frame];
    r15 = DY_SDK_CALL(CGRectContainsPoint, r14);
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
    if ((*stack_chk_guard) != v8) goto label_0x425d80;
    return ((0 == 0) ? r1 : 0);

label_0x4259d0: ;
    if (!r1) goto label_0x425c48;
    r18 = hook_or_fn_0x02c6b4(r1);
    if (!r1) goto label_0x425bfc;
    r19 = [(id)r1 class];
    r20 = DY_SDK_CALL(NSStringFromClass, r19);
    r21 = [(id)r20 containsString:@"Comment"];
    if ((r21 & 1)) goto label_0x425c2c;
    r22 = [(id)r20 containsString:@"Share"];
    if ((r22 & 1)) goto label_0x425c2c;
    r23 = [(id)r20 containsString:@"LongPress"];
    if ((r23 & 1)) goto label_0x425c2c;
    r24 = [(id)r20 containsString:@"Setting"];
    if ((r24 & 1)) goto label_0x425c2c;
    r25 = [(id)r20 containsString:@"Alert"];
    if ((r25 & 1)) goto label_0x425c2c;
    r26 = [(id)r20 containsString:@"Sheet"];
    if ((r26 & 1)) goto label_0x425c2c;
    r27 = [(id)r20 containsString:@"DUXVisualEffect"];
    if ((r27 & 1)) goto label_0x425c2c;
    r28 = [(id)r20 containsString:@"Popup"];
    if ((r28 & 1)) goto label_0x425c2c;
    r29 = [(id)r20 containsString:@"DISettings"];
    if ((r29 & 1)) goto label_0x425c2c;
    r30 = [(id)r20 hasPrefix:@"DIInsLiquidGlass"];
    if ((r30 & 1)) goto label_0x425c2c;
    r31 = [(id)r20 hasPrefix:@"DIInsMore"];
    if ((r31 & 1)) goto label_0x425bd8;
    r32 = [(id)r20 hasPrefix:@"AWEDPlayer"];
    if ((r32 & 1)) goto label_0x425bd8;
    r33 = [(id)r20 hasPrefix:@"AWEPlayInteraction"];
    if ((r33 & 1)) goto label_0x425bd8;
    r34 = [(id)r20 hasPrefix:@"AWEElementStack"];
    if ((r34 & 1)) goto label_0x425bd8;
    r35 = [(id)r20 hasPrefix:@"AWEFeed"];
    if ((r35 & 1)) goto label_0x425bd8;
    r36 = [(id)r20 hasPrefix:@"AWEAwemePlay"];
    if ((r36 & 1)) goto label_0x425bd8;
    r37 = [(id)r20 hasPrefix:@"AWEStoryContainer"];
    if ((r37 & 1)) goto label_0x425bd8;
    r38 = [(id)r20 hasPrefix:@"AWEProgress"];
    if ((r38 & 1)) goto label_0x425bd8;
    r39 = [(id)r20 hasPrefix:@"TTPlayer"];
    if ((r39 & 1)) goto label_0x425bd8;
    r40 = [(id)r20 hasPrefix:@"TTMetal"];
    if ((r40 & 1)) goto label_0x425bd8;
    r41 = [(id)r20 hasPrefix:@"AWEGradient"];
    if ((r41 & 1)) goto label_0x425bd8;
    r42 = [(id)r20 hasPrefix:@"DDanmaku"];
    if ((r42 & 1)) goto label_0x425bd8;
    r43 = [(id)r20 containsString:@"KnowledgeTouchCapture"];
    if (!r43) goto label_0x425bdc;

label_0x425bd8: ;
    r44 = [(id)r1 superview];
    if (r44) goto label_0x425a20;

label_0x425bfc: ;
    if (!(1 & 1)) goto label_0x425998;
    goto label_0x425c4c;

label_0x425c14: ;
    r45 = [@"Share" dotBtn];
    goto label_0x42596c;
    goto label_0x42599c;

label_0x425c48: ;

label_0x425c4c: ;
    r46 = hook_or_fn_0x3e6120();
    r47 = [(id)g_data_0x88f688 allObjects];
    r48 = [(id)r47 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r48) goto label_0x425d68;

label_0x425c94: ;
    if ((*v8) == g_data_0x88f000) goto label_0x425ca4;
    r49 = DY_SDK_CALL(objc_enumerationMutation, r47);

label_0x425ca4: ;
    r50 = [DIInsMoreRowView class];
    r51 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r50);
    if (!(r51 & 1)) goto label_0x425d14;
    r52 = [v8[0] isVisiblyActiveInWindow:arg0];
    if (!r52) goto label_0x425d10;
    r53 = [v8[0] isWindowPointInHotzone:arg0];
    if (!r53) goto label_0x425d10;
    if (!r46) goto label_0x425d04;
    r54 = hook_or_fn_0x3e6120(v8[0], r50, arg0);
    if (r54 == r46) goto label_0x425d48;
    if ((0 + 1) < r48) goto label_0x425c98;
    r55 = [(id)r47 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r55) goto label_0x425c94;
    if (!v8[0]) goto label_0x425d74;
    r56 = [v8[0] hitView];
    goto label_0x425d60;

label_0x425d48: ;
    r57 = [v8[0] hitView];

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
    r1 = [super initWithFrame:CGRectMake(0.0, 0.0, 64, 112)];
    if (!r1) goto label_0x424160;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setClipsToBounds:0];
    r5 = [(id)r1 setAlpha:0.0];
    r6 = [(id)r1 setHidden:1];
    *&local_0x58 = /* weak */ r1;
    r7 = [[DIInsGlassCircleButton alloc] initWithDiameter:0 iconSide:v3 isPrimary:v4];
    r1->_audioButton = r7;
    r8 = [r1->_audioButton setFrame:CGRectMake(14, 0.0, 36, 112)];
    r9 = [r1->_audioButton setAccessibilityLabel:@"声音开关"];
    r10 = [r1->_audioButton setOnTap:&local_0x30];
    r11 = [(id)r1 addSubview:r1->_audioButton];
    r12 = [[DIInsGlassCircleButton alloc] initWithDiameter:1 iconSide:v3 isPrimary:v4];
    r1->_playButton = r12;
    r13 = [r1->_playButton setFrame:CGRectMake(0.0, 48, 64, 112)];
    r14 = [r1->_playButton setAccessibilityLabel:@"继续播放"];
    r15 = [UIColor whiteColor];
    r16 = hook_or_fn_0x41bcc8(r15, &local_0x58, @"继续播放");
    r17 = [r1->_playButton iconView];
    r18 = [(id)r17 setImage:r16];
    r19 = [r1->_playButton setOnTap:&local_0x8];
    r20 = [(id)r1 addSubview:r1->_playButton];
    r21 = [(id)r1 refreshAudioIcon];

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
    r1 = [UIColor whiteColor];
    r2 = hook_or_fn_0x41bddc(g_data_0x88bef7, r1);
    r3 = [self audioButton];
    r4 = [(id)r3 iconView];
    r5 = [(id)r4 setImage:r2];
    r6 = [self audioButton];
    r7 = [(id)r6 setAccessibilityLabel:((g_data_0x88bef7 != 0) ? @"已静音，轻触开启声音" : @"已开启声音，轻触静音")];
    return;
}

// [0x424264..0x424338]
- (BOOL)isVisiblyActiveInWindow:(id)isVisiblyActiveInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3;
    r1 = [self shown];
    if (!r1) goto label_0x4242dc;
    r2 = [self isHidden];
    if ((r2 & 1)) goto label_0x4242dc;
    r3 = [self alpha];
    if (isVisiblyActiveInWindow > 0.05) goto label_0x4242dc;
    r4 = [self window];
    if (!r4) goto label_0x4242dc;
    if (!isVisiblyActiveInWindow) goto label_0x4242f0;
    r5 = [self window];
    if (r5 == isVisiblyActiveInWindow) goto label_0x4242f0;

label_0x4242dc: ;
    return 0;
    r6 = [0 bounds];
    r7 = [0 window];
    r8 = [0 convertRect:r7 toView:v3];
    r9 = [0 window];
    r10 = [(id)r9 bounds];
    r11 = DY_SDK_CALL(CGRectIntersectsRect, r10, r7);
    goto label_0x4242e0;

label_0x4242e0: ;
label_0x4242f0: ;
    return (BOOL)DYVal();
}

// [0x424338..0x4243cc]
- (BOOL)isPointInAudioHotzoneInWindow:(CGPoint)isPointInAudioHotzoneInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0, v3;
    r1 = [self window];
    r2 = [self isVisiblyActiveInWindow:r1];
    if (!r2) goto label_0x4243c0;
    r3 = [self audioButton];
    r4 = [self window];
    r5 = [(id)r3 convertPoint:r4 fromView:v3];
    r6 = [self audioButton];
    r7 = [(id)r6 pointInside:0 withEvent:v3];
    goto label_0x4243c4;

label_0x4243c0: ;

label_0x4243c4: ;
    return v0;
}

// [0x4243cc..0x4244d8]
- (id)hitButtonForWindowPoint:(CGPoint)hitButtonForWindowPoint {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v0, v3;
    r1 = [self window];
    r2 = [self isVisiblyActiveInWindow:r1];
    if (!r2) goto label_0x4244cc;
    r3 = [self audioButton];
    r4 = [self window];
    r5 = [(id)r3 convertPoint:r4 fromView:v3];
    r6 = [self audioButton];
    r7 = [(id)r6 pointInside:0 withEvent:v3];
    if (!r7) goto label_0x424468;
    r8 = [self audioButton];
    goto label_0x4244d0;

label_0x424468: ;
    r9 = [self playButton];
    r10 = [self window];
    r11 = [(id)r9 convertPoint:r10 fromView:v3];
    r12 = [self playButton];
    r13 = [(id)r12 pointInside:0 withEvent:v3];
    if (!r13) goto label_0x4244cc;
    r14 = [self playButton];
    goto label_0x4244d0;

label_0x4244cc: ;

label_0x4244d0: ;
    return v0;
}

// [0x4244d8..0x4245cc]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v3;
    r1 = [self isHidden];
    if ((r1 & 1)) goto label_0x4245b8;
    r2 = [self alpha];
    if (hitTest > 0.05) goto label_0x4245b8;
    r3 = [self isUserInteractionEnabled];
    if (!r3) goto label_0x4245b8;
    r4 = [self audioButton];
    r5 = [(id)r4 convertPoint:self fromView:withEvent];
    r6 = [self audioButton];
    r7 = [(id)r6 pointInside:hitTest withEvent:withEvent];
    if (!r7) goto label_0x424564;
    r8 = [self audioButton];
    goto label_0x4245b0;

label_0x424564: ;
    r9 = [self playButton];
    r10 = [(id)r9 convertPoint:self fromView:v3];
    r11 = [self playButton];
    r12 = [(id)r11 pointInside:hitTest withEvent:v3];
    if (!r12) goto label_0x4245b8;
    r13 = [self playButton];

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
    r1 = DY_SDK_CALL(CACurrentMediaTime, self, v30);
    g_data_0x88fdd0 = d0;
    g_data_0x88bef7 = g_data_0x88bef7;
    r2 = [self boundPlayerVC];
    if (!r2) goto label_0x42462c;
    goto label_0x424650;

label_0x42462c: ;
    r3 = [self boundPauseIcon];
    r4 = hook_or_fn_0x424edc(r3);
    r5 = hook_or_fn_0x424f70(r4, g_data_0x88bef7);
    r6 = [self refreshAudioIcon];
    r7 = [(id)g_data_0x88fdc0 allObjects];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x90 objects:&local_0xd8 count:16];
    if (!r8) goto label_0x4246f4;

label_0x4246a0: ;
    if ((*v8) == g_data_0x88f000) goto label_0x4246b0;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = DY_SDK_CALL(objc_getAssociatedObject, (*v8)[0], 0x88bef8);
    if (r10 == 0) goto label_0x4246d8;
    r11 = [(id)r10 refreshAudioIcon];
    if ((0 + 1) < r8) goto label_0x4246a4;
    r12 = [(id)r7 countByEnumeratingWithState:&local_0x90 objects:&local_0xd8 count:16];
    if (r12) goto label_0x4246a0;
    r13 = hook_or_fn_0x45c5d0(r7, 0x88bef8, &local_0x90, &local_0xd8);
    if (!r13) goto label_0x424718;
    r14 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r15 = [(id)r14 impactOccurred];

label_0x424718: ;
    r16 = DY_SDK_CALL(CGAffineTransformMakeScale);
    r17 = [self audioButton];
    r18 = [(id)r17 iconView];
    r19 = [(id)r18 setTransform:&local_0x30];
    r20 = [UIView animateWithDuration:2 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x4247a8;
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
    r1 = [self boundPlayerVC];
    if (!r1) goto label_0x4247e4;
    goto label_0x424808;

label_0x4247e4: ;
    r2 = [self boundPauseIcon];
    r3 = hook_or_fn_0x424edc(r2);
    r4 = [self boundPauseIcon];
    r5 = [self setShown:0 animated:1];
    if (!r3) goto label_0x4248a0;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"playWithAnimation", 0, 1);
    r7 = DY_SDK_CALL(NSSelectorFromString, @"play", 0, 1);
    r8 = DY_SDK_CALL(NSSelectorFromString, @"hidePauseIcon", 0, 1);
    r9 = DY_SDK_CALL(NSSelectorFromString, @"setIsPausedByUserClick:", 0, 1);
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r9, 0, 1);
    if (!(r10 & 1)) goto label_0x424884;
    r11 = objc_msgSend(r3, r9, 0);

label_0x424884: ;
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r6);
    if (!(r12 & 1)) goto label_0x4248ac;
    r13 = objc_msgSend(r3, r6, v2);
    goto label_0x4248c4;

label_0x4248a0: ;
    if (r4) goto label_0x424928;
    goto label_0x4249fc;

label_0x4248ac: ;
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r7);
    if (!(r14 & 1)) goto label_0x4248cc;
    r15 = objc_msgSend(r3, r7, v2);

label_0x4248c4: ;
    goto label_0x4248d0;

label_0x4248cc: ;
    r16 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r8);
    if (!(r16 & 1)) goto label_0x4248e0;
    r17 = objc_msgSend(r3, r8, v2);
    if (g_data_0x88bef7 != 1) goto label_0x424924;
    r18 = hook_or_fn_0x424f70(r3, 1);
    *&local_0x38 = /* weak */ r3;
    r19 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x10);

label_0x424924: ;
    if (!r4) goto label_0x4249fc;
    r20 = hook_or_fn_0x4252b8(r4, &local_0x8);
    if (!&local_0x10) goto label_0x4249a4;
    r21 = [&local_0x10 nextResponder];
    r22 = [UIViewController class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22);
    if (!(r23 & 1)) goto label_0x4249a4;
    r24 = [&local_0x10 nextResponder];
    r25 = DY_SDK_CALL(NSSelectorFromString, @"pause:", r22);
    if ((0 & 1)) goto label_0x4249a0;
    r26 = DY_SDK_CALL(objc_opt_respondsToSelector, r24, r25);
    if (!(r26 & 1)) goto label_0x4249a0;
    r27 = objc_msgSend(r24, r25, 0);

label_0x4249a4: ;
    r28 = DY_SDK_CALL(NSSelectorFromString, @"dimissPauseIcon");
    r29 = DY_SDK_CALL(objc_opt_respondsToSelector, r4, r28);
    if (!(r29 & 1)) goto label_0x424a00;
    r30 = objc_msgSend(r4, r28, v2);
    goto label_0x424a00;
    if (r28 != 1) goto label_0x424a14;
    r31 = DY_SDK_CALL(objc_begin_catch, r30, r28);
    r32 = DY_SDK_CALL(objc_end_catch, r31, r28);
    goto label_0x4249a0;
    if (r28 != 1) goto label_0x424a14;
    r33 = DY_SDK_CALL(objc_begin_catch, r32, r28);
    r34 = DY_SDK_CALL(objc_end_catch, r33, r28);
    goto label_0x424a00;
    if (r28 != 1) goto label_0x424a14;
    r35 = DY_SDK_CALL(objc_begin_catch, r34, r28);
    r36 = DY_SDK_CALL(objc_end_catch, r35, r28);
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
    *0x88fdc8 = /* weak */ self;
    if (self->_shown != shown) goto label_0x424b48;
    r1 = [self isHidden];
    if ((r1 & 1)) goto label_0x424b48;
    r2 = [self alpha];
    if (shown <= 0.95) goto label_0x424b48;
    r3 = [self refreshAudioIcon];
    r4 = [self superview];
    r5 = [(id)r4 bringSubviewToFront:self];
    return;

label_0x424aac: ;
    if (*v0 != self) goto label_0x424ac4;
    *0x88fdc8 = /* weak */ 0;

label_0x424ac4: ;
    if (self->_shown != shown) goto label_0x424ae0;
    r6 = [self isHidden];
    if ((r6 & 1)) goto label_0x424c9c;

label_0x424ae0: ;
    self->_shown = shown;
    if (!r4) goto label_0x424cb0;
    r7 = [UIView animateWithDuration:0x10006 delay:&local_0x30 options:&local_0x8 animations:v5 completion:v6];
    goto label_0x424c9c;

label_0x424b48: ;
    self->_shown = shown;
    r8 = [self refreshAudioIcon];
    r9 = [self setHidden:0];
    r10 = [self superview];
    r11 = [(id)r10 bringSubviewToFront:self];
    if (!r4) goto label_0x424c34;
    r12 = [self setAlpha:0.0];
    r13 = DY_SDK_CALL(CGAffineTransformMakeScale, r12, self);
    r14 = [self playButton];
    r15 = [(id)r14 setTransform:(v29 - 0x90)];
    r16 = DY_SDK_CALL(CGAffineTransformMakeScale, r14, (v29 - 0x90));
    r17 = [self audioButton];
    r18 = [(id)r17 setTransform:(v29 - 0x90)];
    r19 = [UIView animateWithDuration:6 delay:&local_0x88 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x424c9c;
    r20 = [self setAlpha:1];
    r21 = DY_SDK_CALL(CGAffineTransformMakeScale, r20, 6, &local_0x88);
    r22 = [self playButton];
    r23 = [(id)r22 setTransform:(v29 - 0x90)];
    r24 = [self audioButton];
    r25 = [(id)r24 setTransform:(v29 - 0x90)];

label_0x424c9c: ;
    return;
    r26 = [(id)r24 setAlpha:0.0];
    [(id)r24 setHidden:1];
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

// [0x424db0..0x424de8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
