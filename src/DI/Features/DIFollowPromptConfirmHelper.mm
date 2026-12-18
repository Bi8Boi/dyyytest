// ============================================================================
//  DIFollowPromptConfirmHelper.mm
//  Subsystem : DI / Features
//  Hierarchy : DIFollowPromptConfirmHelper : NSObject
//  Layout    : Binary Class @ 0x887b90 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 2 methods, 72 helper/hook funcs
//  Pref Keys : DYInsConfirmFavorite, DYInsConfirmFollow, DYInsConfirmLike, DYInsDYskinHomeRailEnabled, DYInsDYskinHomeRailVerticalOffset, DYInsStyleDoubleTapLeft
//  Class Refs: AWEDPlayerProgressContainerView, AWEElementStackView, AWEFeedProgressSlider, AWEFeedVideoButton, DIInsCaptionOverlayView, DIInsHomeReelsPageCell, DIInsMoreRowView, DIInsRepostRowView (+24 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3d840c..0x3d84c0]
DYVal hook_or_fn_0x3d840c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!arg0) goto label_0x3d84a0;
    if (arg2 > 12) goto label_0x3d84a0;
    r1 = hook_or_fn_0x3cd740(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3d844c;
    r2 = DYMsg(arg3, @selector(addObject:), arg0);
    r3 = DYMsg(arg0, @selector(subviews));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r4) goto label_0x3d849c;

label_0x3d8468: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3d8478;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = hook_or_fn_0x3d840c((*DYVal(v8))[0], arg1, (arg2 + 1), arg3);
    if ((0 + 1) < r4) goto label_0x3d846c;
    r7 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x3d8468;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3d84bc;
    return arg0;

label_0x3d84bc: ;

label_0x3d844c: ;
label_0x3d846c: ;
label_0x3d8478: ;
label_0x3d849c: ;
label_0x3d84a0: ;
    return (DYVal)DYVal();
}

// [0x3d84c0..0x3d84cc]
DYVal hook_or_fn_0x3d84c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(setAlpha:), arg0[0x28]);
}

// [0x3d8530..0x3d8554]
DYVal hook_or_fn_0x3d8530(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(new));
    g_data_0x88f6e0 = r1;
    return g_data_0x88f6e0;
}

// [0x3d85d8..0x3d888c] // Refs: NSMutableArray, UITapGestureRecognizer
DYVal hook_or_fn_0x3d85d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x100, local_0x180, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8, w1;
    if (!*(arg0 + 0x20)) goto label_0x3d886c;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), *(arg0 + 0x20));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x3d8860;
    r3 = DYMsg(r1, @selector(firstObject));
    r4 = DYMsg(r1, @selector(removeObjectAtIndex:), 0);
    r5 = DYMsg(r3, @selector(gestureRecognizers));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (!r6) goto label_0x3d87ec;

label_0x3d8688: ;

label_0x3d868c: ;
    if ((*DYVal(v8)) == (*DYVal(r6))) goto label_0x3d869c;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x3d869c: ;
    r8 = DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x3d87a0;
    r10 = DYMsg(v8[0], @selector(isEnabled));
    if (!r10) goto label_0x3d87a0;
    r11 = DYMsg(v8[0], @selector(valueForKey:), @"_targets");
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (!r12) goto label_0x3d8798;

label_0x3d8700: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3d8710;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg((*DYVal(v8))[0], @selector(valueForKey:), @"_target");
    r15 = DYMsg((*DYVal(v8))[0], @selector(class));
    r16 = DYCallSDK(class_getInstanceVariable, r15, "_action", @"_target");
    if (!r16) goto label_0x3d8760;
    r17 = DYCallSDK(ivar_getOffset, r16, "_action", @"_target");
    if (!r14) goto label_0x3d8760;
    if (!r17[(*DYVal(v8))[0]]) goto label_0x3d8760;
    r18 = DYCallSDK(objc_opt_respondsToSelector, r14, r17[(*DYVal(v8))[0]], @"_target");
    if (!(r18 & 1)) goto label_0x3d8760;
    r19 = DYMsg(r14, r17[(*DYVal(v8))[0]], v8[0]);
    if ((0 + 1) < r12) goto label_0x3d8704;
    goto label_0x3d878c;
    goto label_0x3d8778;

label_0x3d8778: ;
    if (w1 != 1) goto label_0x3d8888;
    r20 = DYCallSDK(objc_begin_catch);
    r21 = DYCallSDK(objc_end_catch, r20);
    goto label_0x3d8760;
    r22 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (r22) goto label_0x3d8700;

label_0x3d87a0: ;
    if ((0 + 1) < r6) goto label_0x3d868c;
    goto label_0x3d87cc;
    if (w1 != 1) goto label_0x3d8888;
    r23 = DYCallSDK(objc_begin_catch);
    r24 = DYCallSDK(objc_end_catch, r23);
    goto label_0x3d86e8;

label_0x3d87cc: ;
    r25 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe0), 16);
    if (r25) goto label_0x3d8688;
    if ((1 & 1)) goto label_0x3d885c;
    goto label_0x3d87f0;
    r26 = DYMsg(r3, @selector(subviews));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (!r27) goto label_0x3d8850;

label_0x3d8818: ;
    if ((*DYVal(v8)) == (*DYVal(r25))) goto label_0x3d8828;
    r28 = DYCallSDK(objc_enumerationMutation, r26);

label_0x3d8828: ;
    r29 = DYMsg(r1, @selector(addObject:), v8[0]);
    if ((0 + 1) < r27) goto label_0x3d881c;
    r30 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x100, 16);
    if (r30) goto label_0x3d8818;
    goto label_0x3d862c;
    if (stack_chk_guard != v8) goto label_0x3d8884;
    return *(arg0 + 0x20);

label_0x3d8884: ;

label_0x3d8888: ;
    r31 = __Unwind_Resume();

label_0x3d862c: ;
label_0x3d86e8: ;
label_0x3d8704: ;
label_0x3d8710: ;
label_0x3d8760: ;
label_0x3d878c: ;
label_0x3d8798: ;
label_0x3d87ec: ;
label_0x3d87f0: ;
label_0x3d881c: ;
label_0x3d8850: ;
label_0x3d885c: ;
label_0x3d8860: ;
label_0x3d886c: ;
    return (DYVal)DYVal();
}

// [0x3d8ed8..0x3d8f04]
DYVal hook_or_fn_0x3d8ed8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f6f8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3dbd3c(arg0, arg1, arg2, arg3);
}

// [0x3d8f04..0x3d8f30]
DYVal hook_or_fn_0x3d8f04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f700)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3dbd3c(arg0, arg1, arg2, arg3);
}

// [0x3d8f30..0x3d8fbc]
DYVal hook_or_fn_0x3d8f30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x3e285c(arg0, 1, arg2, arg3);
    if (!r1) goto label_0x3d8f9c;
    r2 = DYMsg(r1, @selector(depth));
    r3 = DYMsg(r1, @selector(setDepth:), (r2 + 1));
    if (r2) goto label_0x3d8f7c;
    r4 = hook_or_fn_0x3e28f0(arg0, r1, (r2 + 1), arg3);

label_0x3d8f7c: ;
    return (g_data_0x88f708)(arg0, arg1, arg2);
    r5 = DYMsg(r1, @selector(depth));
    if (!r5) goto label_0x3d8fa8;
    r6 = DYMsg(r1, @selector(depth));
    r7 = DYMsg(r1, @selector(setDepth:), (r6 - 1));
    goto label_0x3d8fa8;

label_0x3d8f9c: ;
    return (g_data_0x88f708)(arg0, arg1, arg2);
    r8 = hook_or_fn_0x3dbd3c(arg0, arg1, arg2);
    return arg2;

label_0x3d8fa8: ;
    return (DYVal)DYVal();
}

// [0x3d8fbc..0x3d9060]
DYVal hook_or_fn_0x3d8fbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x3e285c(arg0, 1, arg2, arg3);
    if (!r1) goto label_0x3d9034;
    r2 = DYMsg(r1, @selector(depth));
    r3 = DYMsg(r1, @selector(setDepth:), (r2 + 1));
    if (r2) goto label_0x3d9010;
    r4 = hook_or_fn_0x3e28f0(arg0, r1, (r2 + 1), arg3);

label_0x3d9010: ;
    return (g_data_0x88f710)(arg0, arg1, arg2, arg3);
    r5 = DYMsg(r1, @selector(depth));
    if (!r5) goto label_0x3d9044;
    r6 = DYMsg(r1, @selector(depth));
    r7 = DYMsg(r1, @selector(setDepth:), (r6 - 1));
    goto label_0x3d9044;

label_0x3d9034: ;
    return (g_data_0x88f710)(arg0, arg1, arg2, arg3);

label_0x3d9044: ;
    r8 = hook_or_fn_0x3dbd3c(arg0);
    return arg2;
}

// [0x3d9060..0x3d90ec]
DYVal hook_or_fn_0x3d9060(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x3e285c(arg0, 1, arg2, arg3);
    if (!r1) goto label_0x3d90cc;
    r2 = DYMsg(r1, @selector(depth));
    r3 = DYMsg(r1, @selector(setDepth:), (r2 + 1));
    if (r2) goto label_0x3d90ac;
    r4 = hook_or_fn_0x3e28f0(arg0, r1, (r2 + 1), arg3);

label_0x3d90ac: ;
    return (g_data_0x88f718)(arg0, arg1, arg2);
    r5 = DYMsg(r1, @selector(depth));
    if (!r5) goto label_0x3d90d8;
    r6 = DYMsg(r1, @selector(depth));
    r7 = DYMsg(r1, @selector(setDepth:), (r6 - 1));
    goto label_0x3d90d8;

label_0x3d90cc: ;
    return (g_data_0x88f718)(arg0, arg1, arg2);
    r8 = hook_or_fn_0x3dbd3c(arg0, arg1, arg2);
    return arg2;

label_0x3d90d8: ;
    return (DYVal)DYVal();
}

// [0x3d90ec..0x3d9190]
DYVal hook_or_fn_0x3d90ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x3e285c(arg0, 1, arg2, arg3);
    if (!r1) goto label_0x3d9164;
    r2 = DYMsg(r1, @selector(depth));
    r3 = DYMsg(r1, @selector(setDepth:), (r2 + 1));
    if (r2) goto label_0x3d9140;
    r4 = hook_or_fn_0x3e28f0(arg0, r1, (r2 + 1), arg3);

label_0x3d9140: ;
    return (g_data_0x88f720)(arg0, arg1, arg2, arg3);
    r5 = DYMsg(r1, @selector(depth));
    if (!r5) goto label_0x3d9174;
    r6 = DYMsg(r1, @selector(depth));
    r7 = DYMsg(r1, @selector(setDepth:), (r6 - 1));
    goto label_0x3d9174;

label_0x3d9164: ;
    return (g_data_0x88f720)(arg0, arg1, arg2, arg3);

label_0x3d9174: ;
    r8 = hook_or_fn_0x3dbd3c(arg0);
    return arg2;
}

// [0x3d9190..0x3d921c]
DYVal hook_or_fn_0x3d9190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x3e285c(arg0, 1, arg2, arg3);
    if (!r1) goto label_0x3d91fc;
    r2 = DYMsg(r1, @selector(depth));
    r3 = DYMsg(r1, @selector(setDepth:), (r2 + 1));
    if (r2) goto label_0x3d91dc;
    r4 = hook_or_fn_0x3e28f0(arg0, r1, (r2 + 1), arg3);

label_0x3d91dc: ;
    return (g_data_0x88f728)(arg0, arg1, arg2);
    r5 = DYMsg(r1, @selector(depth));
    if (!r5) goto label_0x3d9208;
    r6 = DYMsg(r1, @selector(depth));
    r7 = DYMsg(r1, @selector(setDepth:), (r6 - 1));
    goto label_0x3d9208;

label_0x3d91fc: ;
    return (g_data_0x88f728)(arg0, arg1, arg2);
    r8 = hook_or_fn_0x3dbd3c(arg0, arg1, arg2);
    return arg2;

label_0x3d9208: ;
    return (DYVal)DYVal();
}

// [0x3d921c..0x3d9374] // Keys: DYInsConfirmFavorite, DYInsConfirmLike
DYVal hook_or_fn_0x3d921c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x10, local_0x38, local_0x8;
    DYVal v0, v29, w9;
    r1 = hook_or_fn_0x3db588(arg0, (v29 - 0x21), arg2, arg3);
    if (r1 == 2) goto label_0x3d92b4;
    if (r1) goto label_0x3d92cc;
    r2 = DKPrefBool(@"DYInsConfirmLike", (v29 - 0x21), arg2, arg3);
    if (!r2) goto label_0x3d92cc;
    r3 = hook_or_fn_0x45e85c(@"DYInsConfirmLike", (v29 - 0x21), arg2, arg3);
    if ((r3 & 1)) goto label_0x3d92cc;
    *(v29 - 0x30) = /* weak */ arg0;
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", ((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x38, arg3);
    goto label_0x3d9350;
    r5 = DKPrefBool(@"DYInsConfirmFavorite", ((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x38, arg3);
    if (!r5) goto label_0x3d92cc;
    r6 = hook_or_fn_0x45e85c(@"DYInsConfirmFavorite", ((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x38, arg3);
    if (!(r6 & 1)) goto label_0x3d9304;

label_0x3d92cc: ;
    r7 = hook_or_fn_0x3e4a58(((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x8);
    return (g_data_0x88f730)(((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x38);
    r8 = hook_or_fn_0x3e4af4(((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), 0, r7);

label_0x3d92fc: ;
    return v0;

label_0x3d9304: ;
    *(v29 - 0x30) = /* weak */ ((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？"));
    r9 = hook_or_fn_0x45e8d4(@"DYInsConfirmFavorite", ((w9 != 0) ? DYVal(@"确认取消收藏？" ) : DYVal(@"确认收藏？")), &local_0x10);
    goto label_0x3d92fc;
    goto label_0x3d9364;
    r10 = __Unwind_Resume((v29 - 0x30), ((w9 != 0) ? DYVal(@"确认取消收藏？" ) : DYVal(@"确认收藏？")), &local_0x10);

label_0x3d92b4: ;
label_0x3d9350: ;
label_0x3d9364: ;
    return (DYVal)DYVal();
}

// [0x3d9374..0x3d951c] // Keys: DYInsConfirmFavorite, DYInsConfirmLike
DYVal hook_or_fn_0x3d9374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x10, local_0x48, local_0x8;
    DYVal v29, w9;
    r1 = hook_or_fn_0x3db588(arg0, (v29 - 0x31), arg2, arg3);
    if (r1 == 2) goto label_0x3d942c;
    if (r1) goto label_0x3d9444;
    r2 = DKPrefBool(@"DYInsConfirmLike", (v29 - 0x31), arg2, arg3);
    if (!r2) goto label_0x3d9444;
    r3 = hook_or_fn_0x45e85c(@"DYInsConfirmLike", (v29 - 0x31), arg2, arg3);
    if ((r3 & 1)) goto label_0x3d9444;
    *(v29 - 0x40) = /* weak */ arg0;
    r4 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", ((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x48, arg3);
    goto label_0x3d94f4;
    r5 = DKPrefBool(@"DYInsConfirmFavorite", ((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x48, arg3);
    if (!r5) goto label_0x3d9444;
    r6 = hook_or_fn_0x45e85c(@"DYInsConfirmFavorite", ((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x48, arg3);
    if (!(r6 & 1)) goto label_0x3d9488;
    r7 = hook_or_fn_0x3e4a58(((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x8, &local_0x48, arg3);
    return (g_data_0x88f738)(((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), &local_0x48, arg2, arg3);
    r8 = hook_or_fn_0x3e4af4(((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？")), 0, r7, arg3);
    return arg2;

label_0x3d9488: ;
    *(v29 - 0x40) = /* weak */ ((w9 != 0) ? DYVal(@"确认取消点赞？" ) : DYVal(@"确认点赞？"));
    r9 = hook_or_fn_0x45e8d4(@"DYInsConfirmFavorite", ((w9 != 0) ? DYVal(@"确认取消收藏？" ) : DYVal(@"确认收藏？")), &local_0x10);

label_0x3d94f4: ;
    goto label_0x3d9478;
    goto label_0x3d950c;
    r10 = __Unwind_Resume((v29 - 0x40));

label_0x3d942c: ;
label_0x3d9444: ;
label_0x3d9478: ;
label_0x3d950c: ;
    return (DYVal)DYVal();
}

// [0x3d951c..0x3d95bc]
DYVal hook_or_fn_0x3d951c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v4;
    r1 = hook_or_fn_0x45ed8c(v4, arg1, arg2, arg3);
    if (!r1) goto label_0x3d9558;
    r2 = hook_or_fn_0x3db588(arg0, 0, arg2, arg3);
    if (!r2) goto label_0x3d9580;

label_0x3d9558: ;
    r3 = (g_data_0x88f740)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x3d9580: ;
    if (!v4) goto label_0x3d95b0;
    r4 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);

label_0x3d95b0: ;
    r5 = hook_or_fn_0x3dbd3c(arg0);
    goto label_0x3d956c;

label_0x3d956c: ;
    return (DYVal)DYVal();
}

// [0x3d95bc..0x3d97a0] // Keys: DYInsConfirmLike
DYVal hook_or_fn_0x3d95bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x38, local_0x40, local_0x8, local_0x80;
    DYVal stack_chk_guard, v8, w8;
    r1 = DYMsg(g_data_0x88f670, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r2) goto label_0x3d96ac;

label_0x3d9608: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3d9618;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(window));
    if (((r4 == 0) & 1)) goto label_0x3d9670;
    r5 = hook_or_fn_0x02c6b4((*DYVal(v8))[0]);
    if (!(r5 == arg0)) goto label_0x3d9670;
    r6 = hook_or_fn_0x3db588((*DYVal(v8))[0], &local_0x38);
    if (!r6) goto label_0x3d9690;
    if ((0 + 1) < r2) goto label_0x3d960c;
    r7 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r7) goto label_0x3d9608;
    goto label_0x3d96b8;
    goto label_0x3d96b8;

label_0x3d96ac: ;
    r8 = DKPrefBool(@"DYInsConfirmLike");
    if (!r8) goto label_0x3d96cc;
    r9 = hook_or_fn_0x45e85c(@"DYInsConfirmLike");
    if (!(r9 & 1)) goto label_0x3d971c;

label_0x3d96cc: ;
    r10 = hook_or_fn_0x4509b4();
    if ((((0 != 0) ? w8 : (0 + 1)) & 1)) goto label_0x3d970c;
    r11 = hook_or_fn_0x3e4a58(0, &local_0x0);
    return (g_data_0x88f750)(arg0, arg1, arg2);
    if (!r11) goto label_0x3d976c;
    r12 = hook_or_fn_0x3e4af4(0, arg0, 1);
    goto label_0x3d976c;

label_0x3d970c: ;
    return (g_data_0x88f750)(arg0, arg1, arg2);
    goto label_0x3d976c;
    *&local_0x38 = /* weak */ arg0;
    r13 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", r11, &local_0x8);
    if (stack_chk_guard != &hook_or_fn_0x3e4a20) goto label_0x3d9784;
    return arg2;

label_0x3d9784: ;
    goto label_0x3d979c;
    r14 = __Unwind_Resume(&local_0x38);

label_0x3d960c: ;
label_0x3d9618: ;
label_0x3d9670: ;
label_0x3d9690: ;
label_0x3d96b8: ;
label_0x3d971c: ;
label_0x3d976c: ;
label_0x3d979c: ;
    return (DYVal)DYVal();
}

// [0x3d97a0..0x3d9824]
DYVal hook_or_fn_0x3d97a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = hook_or_fn_0x3dae08(arg0, arg3, &local_0x0, arg3);
    if ((r1 & 1)) goto label_0x3d9814;
    return (g_data_0x88f758)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x3d9814: ;
    return (DYVal)DYVal();
}

// [0x3d9824..0x3d989c]
DYVal hook_or_fn_0x3d9824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x3dae08(arg0, arg2, &local_0x8, arg3);
    if ((r1 & 1)) goto label_0x3d9890;
    return (g_data_0x88f760)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x3d9890: ;
    return (DYVal)DYVal();
}

// [0x3d989c..0x3d992c] // Refs: AWEFeedVideoButton
DYVal hook_or_fn_0x3d989c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = (g_data_0x88f770)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(superview));
    if (g_data_0x88f978) goto label_0x3d98ec;
    g_data_0x88f978 = DYCallSDK(objc_getClass, "AWEFeedVideoButton");
    r3 = DYCallSDK(objc_opt_isKindOfClass, r2, DYCallSDK(objc_getClass, "AWEFeedVideoButton"), arg2, arg3);
    if (!(r3 & 1)) goto label_0x3d9924;
    r4 = DYMsg(arg0, @selector(superview));
    r5 = hook_or_fn_0x3dbd3c(r4, DYCallSDK(objc_getClass, "AWEFeedVideoButton"), arg2, arg3);
    return r4;

label_0x3d9924: ;
    return v0;

label_0x3d98ec: ;
    return (DYVal)DYVal();
}

// [0x3d992c..0x3d9a8c]
DYVal hook_or_fn_0x3d992c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v3, v30;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0;
    r1 = (g_data_0x88f780)(arg0, arg1, arg2, v30);
    if (!(r1 & 1)) goto label_0x3d9968;
    goto label_0x3d9a28;

label_0x3d9968: ;
    r2 = hook_or_fn_0x4509b4();
    if (!r2) goto label_0x3d9a24;
    r3 = DYMsg(1, @selector(isHidden));
    if ((r3 & 1)) goto label_0x3d9a24;
    r4 = DYMsg(1, @selector(alpha));
    if (d0 <= 0.01) goto label_0x3d9a24;
    r5 = DYMsg(1, @selector(isUserInteractionEnabled));
    if (!r5) goto label_0x3d9a24;
    r6 = DYCallSDK(objc_getAssociatedObject, 1, 0x88bed7);
    if (!r6) goto label_0x3d99d4;
    r7 = DYMsg(r6, @selector(superview));
    if (r7 != 1) goto label_0x3d99d0;
    r8 = DYMsg(r6, @selector(isHidden));
    if (!r8) goto label_0x3d9a38;
    r9 = DYCallSDK(objc_getAssociatedObject, 1, 0x88bee1);
    if (!r9) goto label_0x3d9a14;
    r10 = DYMsg(r9, @selector(superview));
    if (r10 != 1) goto label_0x3d9a10;
    r11 = DYMsg(r9, @selector(isHidden));
    if (!r11) goto label_0x3d9a64;

label_0x3d9a14: ;
    goto label_0x3d9a28;

label_0x3d9a24: ;
    return 0;
    r12 = DYMsg(r6, @selector(alpha));
    if (d10 <= d11) goto label_0x3d99d4;
    r13 = DYMsg(r6, @selector(convertPoint:fromView:), 0, v3);
    r14 = DYMsg(r6, @selector(pointInside:withEvent:), arg2, v3);
    if (!(r14 & 1)) goto label_0x3d99d4;
    goto label_0x3d9a1c;
    r15 = DYMsg(r9, @selector(alpha));
    if (d10 <= d11) goto label_0x3d9a14;
    r16 = DYMsg(r9, @selector(convertPoint:fromView:), 1, v3);
    r17 = DYMsg(r9, @selector(pointInside:withEvent:), arg2, v3);
    goto label_0x3d9a18;

label_0x3d99d0: ;
label_0x3d99d4: ;
label_0x3d9a10: ;
label_0x3d9a18: ;
label_0x3d9a1c: ;
label_0x3d9a28: ;
label_0x3d9a38: ;
label_0x3d9a64: ;
    return (DYVal)DYVal();
}

// [0x3d9a8c..0x3d9c2c]
DYVal hook_or_fn_0x3d9a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v3, v30;
    double d0 = 0.0, d10 = 0.0, d12 = 0.0;
    r1 = hook_or_fn_0x4509b4(arg2, arg1, arg2, v30);
    if (!r1) goto label_0x3d9c00;
    r2 = DYMsg(arg0, @selector(isHidden));
    if ((r2 & 1)) goto label_0x3d9c00;
    r3 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.01) goto label_0x3d9c00;
    r4 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!r4) goto label_0x3d9c00;
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bee1, arg2, v30);
    if (!r5) goto label_0x3d9b10;
    r6 = DYMsg(r5, @selector(superview));
    if (r6 != arg0) goto label_0x3d9b0c;
    r7 = DYMsg(r5, @selector(isHidden));
    if (!r7) goto label_0x3d9b5c;
    r8 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bed7, arg2, v30);
    if (!r8) goto label_0x3d9bec;
    r9 = DYMsg(r8, @selector(superview));
    if (r9 != arg0) goto label_0x3d9b4c;
    r10 = DYMsg(r8, @selector(isHidden));
    if (!(r10 & 1)) goto label_0x3d9ba8;

label_0x3d9b4c: ;
    goto label_0x3d9bf4;
    r11 = DYMsg(r5, @selector(alpha));
    if (d10 <= d12) goto label_0x3d9b10;
    r12 = DYMsg(r5, @selector(convertPoint:fromView:), arg0, v3);
    r13 = DYMsg(r5, @selector(pointInside:withEvent:), arg2, v3);
    if (!r13) goto label_0x3d9b10;
    r14 = DYMsg(r5, @selector(hitTest:withEvent:), arg2, v3);
    if (!r14) goto label_0x3d9b10;
    goto label_0x3d9c1c;
    r15 = DYMsg(r8, @selector(alpha));
    if (d10 <= d12) goto label_0x3d9bec;
    r16 = DYMsg(r8, @selector(convertPoint:fromView:), arg0, v3);
    r17 = DYMsg(r8, @selector(hitTest:withEvent:), arg2, v3);
    if (!r17) goto label_0x3d9b4c;
    goto label_0x3d9b54;

label_0x3d9bec: ;
    if (!1) goto label_0x3d9c1c;

label_0x3d9c00: ;
    r18 = (g_data_0x88f788)(arg0, arg1, arg2);
    return r18;

label_0x3d9b0c: ;
label_0x3d9b10: ;
label_0x3d9b54: ;
label_0x3d9b5c: ;
label_0x3d9ba8: ;
label_0x3d9bf4: ;
label_0x3d9c1c: ;
    return (DYVal)DYVal();
}

// [0x3d9c2c..0x3d9cd8]
DYVal hook_or_fn_0x3d9c2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v30;
    double d0 = 0.0;
    r1 = DYMsg(arg0, @selector(center));
    r2 = (g_data_0x88f798)(arg0, arg1, v30, arg3);
    if ((g_data_0x88bee7 & 1)) goto label_0x3d9cc4;
    r3 = hook_or_fn_0x4509b4(r2, arg1, v30, arg3);
    if (!r3) goto label_0x3d9cc4;
    if (d0 <= 1) goto label_0x3d9cc4;
    r4 = DYMsg(arg0, @selector(window));
    if (!r4) goto label_0x3d9ccc;
    if (!g_data_0x88f678) goto label_0x3d9ccc;
    r5 = DYMsg(g_data_0x88f678, @selector(containsObject:), arg0);
    if (!r5) goto label_0x3d9cc4;
    g_data_0x88bee7 = 1;
    r6 = hook_or_fn_0x3dc4e4(arg0, arg1, arg0, arg3);
    g_data_0x88bee7 = 0;

label_0x3d9cc4: ;
    return v0;

label_0x3d9ccc: ;
    return r4;
}

// [0x3d9cd8..0x3d9e6c] // Refs: DIInsMoreRowView, DIInsRepostRowView
DYVal hook_or_fn_0x3d9cd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v3, v30, v8;
    double d0 = 0.0, d10 = 0.0;
    r1 = (g_data_0x88f7a0)(arg0, arg1, arg2, v30);
    if (!(r1 & 1)) goto label_0x3d9d18;
    goto label_0x3d9e38;

label_0x3d9d18: ;
    r2 = hook_or_fn_0x4509b4();
    if (!r2) goto label_0x3d9e34;
    r3 = DYMsg(1, @selector(isHidden));
    if ((r3 & 1)) goto label_0x3d9e34;
    r4 = DYMsg(1, @selector(alpha));
    if (d0 <= 0.01) goto label_0x3d9e34;
    r5 = DYMsg(1, @selector(isUserInteractionEnabled));
    if (!r5) goto label_0x3d9e34;
    r6 = DYMsg(1, @selector(arrangedSubviews));
    r7 = DYMsg(r6, @selector(reverseObjectEnumerator));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r8) goto label_0x3d9e2c;

label_0x3d9d88: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x3d9d98;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r10 & 1)) goto label_0x3d9e04;
    r11 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 <= d10) goto label_0x3d9e04;
    r12 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bee1);
    if (r12) goto label_0x3d9dec;
    r13 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bed7);
    if (r13) goto label_0x3d9dec;
    r14 = DYMsg(objc_getClass("DIInsMoreRowView"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r14);
    if (!(r15 & 1)) goto label_0x3d9e10;

label_0x3d9dec: ;

label_0x3d9df0: ;
    r16 = DYMsg((*DYVal(v8))[0], @selector(convertPoint:fromView:), 1, v3);
    r17 = DYMsg((*DYVal(v8))[0], @selector(pointInside:withEvent:), arg2, v3);
    if ((r17 & 1)) goto label_0x3d9e5c;
    if ((0 + 1) < r8) goto label_0x3d9d8c;
    goto label_0x3d9e20;
    r18 = DYMsg(objc_getClass("DIInsRepostRowView"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r18, arg2);
    if ((r19 & 1)) goto label_0x3d9df0;
    goto label_0x3d9e04;
    r20 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r20) goto label_0x3d9d88;

label_0x3d9e2c: ;
    goto label_0x3d9e60;

label_0x3d9e34: ;
    if (stack_chk_guard != v8) goto label_0x3d9e68;
    return 0;

label_0x3d9e5c: ;
    goto label_0x3d9e38;

label_0x3d9e68: ;

label_0x3d9d8c: ;
label_0x3d9d98: ;
label_0x3d9e04: ;
label_0x3d9e10: ;
label_0x3d9e20: ;
label_0x3d9e38: ;
label_0x3d9e60: ;
    return (DYVal)DYVal();
}

// [0x3d9e6c..0x3d9ff8] // Refs: DIInsMoreRowView, DIInsRepostRowView
DYVal hook_or_fn_0x3d9e6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v3, v30, v8;
    double d0 = 0.0, d10 = 0.0;
    r1 = hook_or_fn_0x4509b4(arg2, arg1, arg2, v30);
    if (!r1) goto label_0x3d9fac;
    r2 = DYMsg(arg0, @selector(isHidden));
    if ((r2 & 1)) goto label_0x3d9fac;
    r3 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.01) goto label_0x3d9fac;
    r4 = DYMsg(arg0, @selector(isUserInteractionEnabled));
    if (!r4) goto label_0x3d9fac;
    r5 = DYMsg(arg0, @selector(arrangedSubviews));
    r6 = DYMsg(r5, @selector(reverseObjectEnumerator));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r7) goto label_0x3d9fa8;

label_0x3d9ef8: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x3d9f08;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r9 & 1)) goto label_0x3d9f80;
    r10 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 <= d10) goto label_0x3d9f80;
    r11 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bee1);
    if (r11) goto label_0x3d9f60;
    r12 = DYCallSDK(objc_getAssociatedObject, (*DYVal(v8))[0], 0x88bed7);
    if (r12) goto label_0x3d9f60;
    r13 = DYMsg(objc_getClass("DIInsMoreRowView"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r13);
    if (!(r14 & 1)) goto label_0x3d9f8c;

label_0x3d9f60: ;

label_0x3d9f64: ;
    r15 = DYMsg((*DYVal(v8))[0], @selector(convertPoint:fromView:), arg0, v3);
    r16 = DYMsg((*DYVal(v8))[0], @selector(hitTest:withEvent:), arg2, v3);
    if (r16) goto label_0x3d9fec;
    if ((0 + 1) < r7) goto label_0x3d9efc;
    goto label_0x3d9f9c;
    r17 = DYMsg(objc_getClass("DIInsRepostRowView"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r17, arg2);
    if ((r18 & 1)) goto label_0x3d9f64;
    goto label_0x3d9f80;
    r19 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r19) goto label_0x3d9ef8;

label_0x3d9fac: ;
    r20 = (g_data_0x88f7a8)(arg0, arg1, arg2);
    if (stack_chk_guard != g_data_0x88f7a8) goto label_0x3d9ff4;
    return r20;
    goto label_0x3d9fc8;

label_0x3d9ff4: ;

label_0x3d9efc: ;
label_0x3d9f08: ;
label_0x3d9f80: ;
label_0x3d9f8c: ;
label_0x3d9f9c: ;
label_0x3d9fa8: ;
label_0x3d9fc8: ;
label_0x3d9fec: ;
    return (DYVal)DYVal();
}

// [0x3d9ff8..0x3da078]
DYVal hook_or_fn_0x3d9ff8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    return (g_data_0x88f7b8)(arg0, arg1, arg2, arg3);
    if (!arg2) goto label_0x3da03c;
    r1 = DYCallSDK(objc_setAssociatedObject, arg0, g_data_0x88ab98, arg2, 1);

label_0x3da03c: ;
    r2 = hook_or_fn_0x4509b4();
    if (!r2) goto label_0x3da06c;
    *&local_0x28 = /* weak */ arg0;
    r3 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
    return arg2;

label_0x3da06c: ;
    return (DYVal)DYVal();
}

// [0x3da078..0x3da140]
DYVal hook_or_fn_0x3da078(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x88f7c0)(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x4509b4(r1, arg1, v30, arg3);
    if (!r2) goto label_0x3da12c;
    r3 = hook_or_fn_0x02c6b4(arg0, arg1, v30, arg3);
    if (!r3) goto label_0x3da128;
    r4 = DYMsg(g_data_0x88f678, @selector(allObjects));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x3da124;

label_0x3da0dc: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3da0ec;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x02c6b4((*DYVal(v8))[0]);
    if (r7 != r3) goto label_0x3da110;
    r8 = hook_or_fn_0x3dc4e4((*DYVal(v8))[0]);
    if ((0 + 1) < r5) goto label_0x3da0e0;
    r9 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x3da0dc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3da13c;
    return r3;

label_0x3da13c: ;

label_0x3da0e0: ;
label_0x3da0ec: ;
label_0x3da110: ;
label_0x3da124: ;
label_0x3da128: ;
label_0x3da12c: ;
    return (DYVal)DYVal();
}

// [0x3da140..0x3da178]
DYVal hook_or_fn_0x3da140(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3da164;
    return 0;

label_0x3da164: ;
    return (g_data_0x88f7d0)(arg0, arg1, g_data_0x88f7d0);
}

// [0x3da178..0x3da1b0]
DYVal hook_or_fn_0x3da178(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3da19c;
    return 0;

label_0x3da19c: ;
    return (g_data_0x88f7e0)(arg0, arg1, g_data_0x88f7e0);
}

// [0x3da1b0..0x3da1e8]
DYVal hook_or_fn_0x3da1b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3da1d4;
    return 0;

label_0x3da1d4: ;
    return (g_data_0x88f7f0)(arg0, arg1, g_data_0x88f7f0);
}

// [0x3da1e8..0x3da234]
DYVal hook_or_fn_0x3da1e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4509b4(arg0, arg1, arg2, arg3);
    return (g_data_0x88f800)(arg0, arg1, g_data_0x88f800, arg3);
}

// [0x3da234..0x3da4d8]
DYVal hook_or_fn_0x3da234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0, local_0x30, local_0x60;
    DYVal v3, v30;
    double d0 = 0.0, d10 = 0.0, d12 = 0.0;
    if (g_data_0x88bee8 != 1) goto label_0x3da294;
    return (g_data_0x88f808)(arg0, arg1, g_data_0x88f808, v30);

label_0x3da294: ;
    g_data_0x88bee8 = 1;
    return (g_data_0x88f808)(arg0);
    r1 = hook_or_fn_0x4509b4(arg0);
    if (!(r1 & 1)) goto label_0x3da3a8;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bee9, kCFBooleanTrue, 1);
    r3 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x3da2dc;
    r4 = DYMsg(arg0, @selector(setAlpha:), 0.92);

label_0x3da2dc: ;
    r5 = hook_or_fn_0x45cc94();
    r6 = DYMsg(arg0, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerRadius:), 0.0);
    r8 = DYMsg(arg0, @selector(setClipsToBounds:), (r5 == 0));
    r9 = DYMsg(arg0, @selector(superview));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectGetWidth, r10, (r5 == 0));
    r12 = DYMsg(r9, @selector(bounds));
    r13 = DYCallSDK(CGRectGetHeight, r12, (r5 == 0));
    r14 = DYMsg(arg0, @selector(bounds));
    r15 = DYCallSDK(CGRectGetWidth, r14, (r5 == 0));
    r16 = DYMsg(arg0, @selector(bounds));
    r17 = DYCallSDK(CGRectGetHeight, r16, (r5 == 0));
    if (d10 >= 40) goto label_0x3da3e4;
    goto label_0x3da48c;

label_0x3da3a8: ;
    r18 = DYCallSDK(objc_getAssociatedObject, arg0);
    if (!r18) goto label_0x3da3dc;
    r19 = hook_or_fn_0x02cf4c(arg0, &local_0x60);
    r20 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bee9, 0, 1);

label_0x3da3dc: ;
    g_data_0x88bee8 = 0;
    goto label_0x3da4c0;
    r21 = DYMsg(arg0, @selector(frame));
    r22 = DYCallSDK(CGRectGetMinY, r21);
    if (!arg0) goto label_0x3da40c;
    r23 = DYMsg(arg0, @selector(transform));
    goto label_0x3da410;

label_0x3da40c: ;

label_0x3da410: ;
    r24 = hook_or_fn_0x02c6b4();
    r25 = hook_or_fn_0x3e1494(r24);
    if (d12 <= 120) goto label_0x3da484;
    r26 = DYMsg(r24, @selector(viewIfLoaded));
    if (!r18) goto label_0x3da484;
    if (!r26) goto label_0x3da484;
    r27 = DYMsg(r24, @selector(viewIfLoaded));
    r28 = DYMsg(r27, @selector(convertPoint:toView:), r18, v3);

label_0x3da484: ;

label_0x3da48c: ;
    r29 = DYCallSDK(CGAffineTransformMakeScale);
    r30 = DYCallSDK(CGAffineTransformMakeTranslation, r29);
    r31 = DYCallSDK(CGAffineTransformConcat, &local_0x30, &local_0x0);
    r32 = hook_or_fn_0x02cf4c(arg0, &local_0x30);
    g_data_0x88bee8 = 0;

label_0x3da4c0: ;
    return v30;

label_0x3da3e4: ;
    return (DYVal)DYVal();
}

// [0x3da4d8..0x3da504]
DYVal hook_or_fn_0x3da4d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f818)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3e3bbc(arg0, arg1, arg2, arg3);
}

// [0x3da504..0x3da550]
DYVal hook_or_fn_0x3da504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88f820)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x3da548;
    return hook_or_fn_0x3e3bbc(arg0, arg1, arg2, arg3);

label_0x3da548: ;
    return v0;
}

// [0x3da550..0x3da598]
DYVal hook_or_fn_0x3da550(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x45b3a4(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3da580;
    r2 = hook_or_fn_0x4590c8(r1, arg1, arg2, arg3);

label_0x3da580: ;
    return (g_data_0x88f828)(arg0, arg1, g_data_0x88f828);
}

// [0x3da598..0x3da5cc]
DYVal hook_or_fn_0x3da598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4590c8(arg0, arg1, arg2, arg3);
    return (g_data_0x88f838)(arg0, arg1, g_data_0x88f838, arg3);
}

// [0x3da5cc..0x3da600]
DYVal hook_or_fn_0x3da5cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88f848)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4590c8(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x3da5f0;
    r3 = hook_or_fn_0x45ecb0(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x3da5f8;

label_0x3da5f0: ;
    return hook_or_fn_0x3e3b2c();

label_0x3da5f8: ;
    return v0;
}

// [0x3da600..0x3da634]
DYVal hook_or_fn_0x3da600(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88f850)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4590c8(r1, arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x3da624;
    r3 = hook_or_fn_0x45ecb0(r2, arg1, arg2, arg3);
    if (!r3) goto label_0x3da62c;

label_0x3da624: ;
    return hook_or_fn_0x3e3b2c();

label_0x3da62c: ;
    return v0;
}

// [0x3da634..0x3da688]
DYVal hook_or_fn_0x3da634(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88f858)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45ecb0(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x3da680;
    r3 = hook_or_fn_0x4590c8(r2, arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x3da680;
    if ((g_data_0x88beea & 1)) goto label_0x3da680;
    g_data_0x88beea = 1;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x3e3b20, arg2, arg3);

label_0x3da680: ;
    return v0;
}

// [0x3da688..0x3da6e8]
DYVal hook_or_fn_0x3da688(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88f868)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(window));
    if (!r2) goto label_0x3da6e0;
    r3 = hook_or_fn_0x45ed28(r2, arg1, arg2, arg3);
    return hook_or_fn_0x02d0ac(arg0, arg1, arg2, arg3);

label_0x3da6e0: ;
    return v0;
}

// [0x3da6e8..0x3da728]
DYVal hook_or_fn_0x3da6e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88f870)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45ed28(r1, arg1, arg2, arg3);
    return hook_or_fn_0x02d0ac(arg0, arg1, arg2, arg3);
}

// [0x3da728..0x3da764]
DYVal hook_or_fn_0x3da728(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = (g_data_0x88f880)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bed1 != 1) goto label_0x3da75c;
    return hook_or_fn_0x3e35d8(arg0, 1, arg2, arg3);

label_0x3da75c: ;
    return v0;
}

// [0x3da764..0x3da7bc]
DYVal hook_or_fn_0x3da764(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88f888)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bed1 != 1) goto label_0x3da790;
    r2 = hook_or_fn_0x3e2fd4(arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3da798;

label_0x3da790: ;
    return v0;

label_0x3da798: ;
    r3 = hook_or_fn_0x3e34f8(arg0, 0);
    return hook_or_fn_0x3e34f8(arg0, 1);
}

// [0x3da7bc..0x3da804]
DYVal hook_or_fn_0x3da7bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = (g_data_0x88f890)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bed1 != 1) goto label_0x3da7e8;
    r2 = hook_or_fn_0x3e2fd4(arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3da7f0;

label_0x3da7e8: ;
    return v0;

label_0x3da7f0: ;
    return hook_or_fn_0x3e34f8(arg0, 0);
}

// [0x3da804..0x3da85c]
DYVal hook_or_fn_0x3da804(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88f898)(arg0, arg1, arg2, arg3);
    if (g_data_0x88bed1 != 1) goto label_0x3da830;
    r2 = hook_or_fn_0x3e2fd4(arg0, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3da838;

label_0x3da830: ;
    return v0;

label_0x3da838: ;
    r3 = hook_or_fn_0x3e34f8(arg0, 0);
    return hook_or_fn_0x3e34f8(arg0, 1);
}

// [0x3da85c..0x3da880]
DYVal hook_or_fn_0x3da85c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if ((g_data_0x88bed2 & 1)) goto label_0x3da874;
    g_data_0x88bed1 = 0;
    g_data_0x88f6c0 = 0;

label_0x3da874: ;
    return (g_data_0x88f8a8)(g_data_0x88f8a8);
}

// [0x3da880..0x3da89c]
DYVal hook_or_fn_0x3da880(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f8b8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3e2e90(r1, arg1, arg2, arg3);
}

// [0x3da89c..0x3da8cc]
DYVal hook_or_fn_0x3da89c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88f6b8 = 0;
    return (g_data_0x88f8c0)(arg0, arg1, g_data_0x88f8c0, arg3);
}

// [0x3da8cc..0x3da8e8]
DYVal hook_or_fn_0x3da8cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f8d0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3e2e90(r1, arg1, arg2, arg3);
}

// [0x3da8e8..0x3da944]
DYVal hook_or_fn_0x3da8e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88f8e0)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x88f6b8, @selector(length));
    if (!r2) goto label_0x3da93c;
    r3 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(isStoryTask), arg2, arg3);
    if (!(r3 & 1)) goto label_0x3da93c;
    r4 = DYMsg(arg0, @selector(isStoryTask));
    if (!r4) goto label_0x3da93c;
    return hook_or_fn_0x3e2e90(r4, @selector(isStoryTask), arg2, arg3);

label_0x3da93c: ;
    return v0;
}

// [0x3da944..0x3da980]
DYVal hook_or_fn_0x3da944(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88f8f0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4509b4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x3da978;
    r3 = DYCallSDK(dispatch_time, 0, 0x4c4b400, arg2, arg3);
    return DYCallSDK(dispatch_after, r3, dispatch_main_q, __global_block_0x3db7e0, arg3);

label_0x3da978: ;
    return v0;
}

// [0x3da980..0x3da9b8]
DYVal hook_or_fn_0x3da980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if ((arg2 & 1)) goto label_0x3da9a4;
    r1 = hook_or_fn_0x45e584(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x3da9a4;

label_0x3da9a4: ;
    return (g_data_0x88f900)(arg0, arg1, 1, g_data_0x88f900);
}

// [0x3da9b8..0x3da9f4]
DYVal hook_or_fn_0x3da9b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88f908)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x45e584(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x3da9ec;
    r3 = DYMsg(arg0, @selector(setHidden:), 1);
    return DYMsg(arg0, @selector(setAlpha:), 0.0);

label_0x3da9ec: ;
    return v0;
}

// [0x3da9f4..0x3daa80]
DYVal hook_or_fn_0x3da9f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg2, @selector(type));
    if (r1) goto label_0x3daa68;
    r2 = DYMsg(arg2, @selector(allTouches));
    r3 = DYMsg(r2, @selector(anyObject));
    if (!r3) goto label_0x3daa64;
    r4 = DYMsg(r3, @selector(phase));
    if (!r4) goto label_0x3daa50;
    r5 = DYMsg(r3, @selector(phase));
    if (r5 != 3) goto label_0x3daa64;
    r6 = DYMsg(r3, @selector(locationInView:), arg0);

label_0x3daa68: ;
    return (g_data_0x88f918)(arg0, arg1, arg2);
    return arg2;

label_0x3daa50: ;
label_0x3daa64: ;
    return (DYVal)DYVal();
}

// [0x3daa80..0x3dab04]
DYVal hook_or_fn_0x3daa80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = hook_or_fn_0x3dae08(arg0, arg3, &local_0x0, arg3);
    if ((r1 & 1)) goto label_0x3daaf4;
    return (g_data_0x88f928)(arg0, arg1, arg2, arg3);
    return arg2;

label_0x3daaf4: ;
    return (DYVal)DYVal();
}

// [0x3dab04..0x3dab30]
DYVal hook_or_fn_0x3dab04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f938)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3dacfc(arg0, arg1, arg2, arg3);
}

// [0x3dab30..0x3dab5c]
DYVal hook_or_fn_0x3dab30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88f940)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x3dacfc(arg0, arg1, arg2, arg3);
}

// [0x3dab5c..0x3dab8c]
DYVal hook_or_fn_0x3dab5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45e5c0(arg0, arg1, arg2, arg3);
    return (g_data_0x88f948)(arg0, arg1, arg2, g_data_0x88f948);
}

// [0x3dab8c..0x3dabc0]
DYVal hook_or_fn_0x3dab8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x45e5c0(arg0, arg1, arg2, arg3);
    return (g_data_0x88f950)(arg0, arg1, g_data_0x88f950, arg3);
}

// [0x3dabc0..0x3dacfc] // Keys: DYInsConfirmFollow | Refs: DIFollowPromptConfirmHelper, UIButton, UIColor
DYVal hook_or_fn_0x3dabc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = (g_data_0x88f960)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x3dace8;
    r2 = DKPrefBool(@"DYInsConfirmFollow", arg1, arg2, arg3);
    if (!r2) goto label_0x3dacdc;
    r3 = hook_or_fn_0x45e85c(@"DYInsConfirmFollow", arg1, arg2, arg3);
    if ((r3 & 1)) goto label_0x3dacdc;
    r4 = DYMsg(arg0, @selector(isHidden));
    if ((r4 & 1)) goto label_0x3dacdc;
    r5 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.05) goto label_0x3dacdc;
    r6 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88beeb, arg2, arg3);
    if (r6) goto label_0x3daca8;
    r7 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(r7, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(objc_getClass("DIFollowPromptConfirmHelper"), @selector(shared));
    r11 = DYMsg(r7, @selector(addTarget:action:forControlEvents:), r10, @selector(handleGuardTap:), 64);
    r12 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88beeb, r7, 1);

label_0x3daca8: ;
    r13 = DYMsg(r7, @selector(superview));
    if (r13 == arg0) goto label_0x3dacc8;
    r14 = DYMsg(arg0, @selector(addSubview:), r7);
    r15 = DYMsg(arg0, @selector(bounds));
    r16 = DYMsg(r7, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r17 = DYMsg(arg0, @selector(bringSubviewToFront:), r7);
    goto label_0x3dacec;
    goto label_0x3dacec;

label_0x3dace8: ;
    return 0;

label_0x3dacc8: ;
label_0x3dacdc: ;
label_0x3dacec: ;
    return (DYVal)DYVal();
}

// [0x3dacfc..0x3dadfc] // Refs: NSHashTable
DYVal hook_or_fn_0x3dacfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d0 = 0.0;
    if (!arg0) goto label_0x3dadf0;
    if (g_data_0x88f698) goto label_0x3dad44;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88f698 = r1;
    r2 = DYMsg(g_data_0x88f698, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x45e5c0(r2, arg1, arg0, arg3);
    if (!r3) goto label_0x3dadf0;
    r4 = DYMsg(arg0, @selector(isHidden));
    if ((r4 & 1)) goto label_0x3dad5c;
    r5 = DYMsg(arg0, @selector(setHidden:), 1);
    r6 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.001) goto label_0x3dad74;
    r7 = DYMsg(arg0, @selector(setAlpha:), 0.0);
    r8 = DYMsg(arg0, @selector(setUserInteractionEnabled:), 0);
    r9 = DYMsg(arg0, @selector(superview));
    if (!r9) goto label_0x3dadec;
    r10 = DYMsg(r9, @selector(class));
    r11 = DYCallSDK(NSStringFromClass, r10, arg1, 0, arg3);
    r12 = DYMsg(r11, @selector(isEqualToString:), @"AWEBaseElementView");
    if (!(r12 & 1)) goto label_0x3dade8;
    r13 = DYMsg(r9, @selector(subviews));
    r14 = DYMsg(r13, @selector(count));
    if (r14 > 1) goto label_0x3dadec;
    r15 = DYMsg(r9, @selector(isHidden));
    if ((r15 & 1)) goto label_0x3dadec;
    r16 = DYMsg(r9, @selector(setHidden:), 1);
    goto label_0x3dadec;

label_0x3dadf0: ;
    return arg0;

label_0x3dad44: ;
label_0x3dad5c: ;
label_0x3dad74: ;
label_0x3dade8: ;
label_0x3dadec: ;
    return (DYVal)DYVal();
}

// [0x3dadfc..0x3dae08]
DYVal hook_or_fn_0x3dadfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88f928)(0x88f000, arg1, arg2, arg3);
}

// [0x3dae08..0x3db4e4] // Keys: DYInsConfirmLike, DYInsStyleDoubleTapLeft | Refs: NSUserDefaults, UIEvent, UIGestureRecognizer, UIScreen
DYVal hook_or_fn_0x3dae08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79;
    DYVal local_0x100, local_0x28, local_0x30, local_0x70, local_0xb0, local_0xd8;
    DYVal stack_chk_guard, v10, v2, v29, v3, v8, w1;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!(g_data_0x88bee6 & 1)) goto label_0x3dae44;

label_0x3dae3c: ;
    goto label_0x3db238;

label_0x3dae44: ;
    r1 = hook_or_fn_0x4727b0();
    if (!r1) goto label_0x3daecc;
    r2 = DYCallSDK(CACurrentMediaTime, r1);
    r3 = hook_or_fn_0x45e814(r2);
    if ((d8 - d0) > 0.35) goto label_0x3db234;
    g_data_0x88fa10 = d8;
    r4 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r4) goto label_0x3daf54;
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYCallSDK(CGRectGetWidth, r5);
    if ((d8 - d0) <= 40) goto label_0x3daf54;
    r7 = DYMsg(r4, @selector(bounds));
    r8 = DYCallSDK(CGRectGetWidth, r7);
    goto label_0x3daf74;

label_0x3daecc: ;
    r9 = hook_or_fn_0x45e7d8();
    if (r9 <= 0) goto label_0x3daef0;
    r10 = DYCallSDK(CACurrentMediaTime, r9);
    if ((d0 - r4[0xa10]) <= 0.25) goto label_0x3daf98;
    r11 = hook_or_fn_0x45e814(r10);
    goto label_0x3db234;
    r12 = DKPrefBool(@"DYInsConfirmLike");
    if (!r12) goto label_0x3dae3c;
    r13 = hook_or_fn_0x45e85c(@"DYInsConfirmLike");
    if ((r13 & 1)) goto label_0x3dae3c;
    r14 = hook_or_fn_0x45e814(r13);
    r15 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", @"确认点赞？", &local_0xd8);
    goto label_0x3db234;

label_0x3daf54: ;
    r16 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r17 = DYMsg(r16, @selector(bounds));

label_0x3daf74: ;
    r18 = DYMsg(objc_getClass("UIGestureRecognizer"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, arg1, r18);
    if (!&local_0xd8) goto label_0x3dafdc;
    if (!(r19 & 1)) goto label_0x3dafdc;
    r20 = DYMsg(arg1, @selector(locationInView:), &local_0xd8);
    goto label_0x3db1d8;

label_0x3daf98: ;
    *(&local_0xd8 + 0xa10) = d0;
    r21 = DYMsg(arg0, @selector(viewIfLoaded));
    if (!r21) goto label_0x3dafd4;
    r22 = DYMsg(r21, @selector(bounds));
    r23 = DYCallSDK(CGRectGetWidth, r22);
    r24 = DYMsg(r21, @selector(bounds));
    r25 = DYCallSDK(CGRectGetHeight, r24);
    if (d8 <= 40) goto label_0x3db09c;

label_0x3dafd4: ;
    goto label_0x3db4d8;
    r26 = DYMsg(objc_getClass("UIEvent"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, arg1, r26);
    if (!r21) goto label_0x3db02c;
    if (!(r27 & 1)) goto label_0x3db02c;
    r28 = DYMsg(arg1, @selector(allTouches));
    r29 = DYMsg(r28, @selector(anyObject));
    if (!r29) goto label_0x3db1d0;
    r30 = DYMsg(r29, @selector(locationInView:), r21);
    goto label_0x3db1d4;

label_0x3db02c: ;
    r31 = DYMsg(objc_getClass("UITouch"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, arg1, r31);
    if (!r21) goto label_0x3db040;
    if ((r32 & 1)) goto label_0x3daf88;

label_0x3db040: ;
    r33 = DYMsg(r21, @selector(window));
    if (!r33) goto label_0x3db094;
    if (-1 < 0.0) goto label_0x3db094;
    r34 = DYMsg(r21, @selector(window));
    r35 = DYMsg(r21, @selector(convertPoint:fromView:), r34, v3);

label_0x3db094: ;
    if (r21) goto label_0x3db1d8;
    goto label_0x3db214;

label_0x3db09c: ;
    r36 = DYMsg(r28[0x68], @selector(class));
    r37 = DYCallSDK(objc_opt_isKindOfClass, arg1, r36);
    if (!(r37 & 1)) goto label_0x3db0c8;
    r38 = DYMsg(arg1, @selector(locationInView:), r21);
    goto label_0x3db118;

label_0x3db0c8: ;
    r39 = DYMsg(objc_getClass("UIEvent"), @selector(class));
    r40 = DYCallSDK(objc_opt_isKindOfClass, arg1, r39);
    if (!(r40 & 1)) goto label_0x3db25c;
    r41 = DYMsg(arg1, @selector(allTouches));
    r42 = DYMsg(r41, @selector(anyObject));
    if (!r42) goto label_0x3db114;
    r43 = DYMsg(r42, @selector(locationInView:), r21);

label_0x3db118: ;
    if ((((r34 == 1) ? (d8 <= d11) : ((d9 > d10) ? DYVal(2 ) : DYVal(3))) - 1) > 2) goto label_0x3db150;
    goto label_0x3db158;

label_0x3db150: ;
    r44 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r45 = DYMsg(r44, @selector(objectForKey:), @"DYInsStyleDoubleTapLeft");
    if (!r45) goto label_0x3db1a8;
    r46 = DYMsg(r44, @selector(integerForKey:), @"DYInsStyleDoubleTapLeft");
    if (r46 >= 5) goto label_0x3db1a8;
    if (!r46) goto label_0x3db1ac;
    if (r46 != 4) goto label_0x3db328;
    r47 = hook_or_fn_0x45e814(r44, @"DYInsStyleDoubleTapLeft");
    goto label_0x3db4d4;
    r48 = DKPrefBool(@"DYInsConfirmLike", @"DYInsStyleDoubleTapLeft");
    if (!r48) goto label_0x3db1bc;
    r49 = hook_or_fn_0x45e85c(@"DYInsConfirmLike", @"DYInsStyleDoubleTapLeft");
    if (!(r49 & 1)) goto label_0x3db2d8;

label_0x3db1bc: ;
    g_data_0x88c2be = 1;
    return (arg2[0x10])(arg2);
    g_data_0x88c2be = 0;
    goto label_0x3db4d8;

label_0x3db1d0: ;

label_0x3db1d8: ;
    r50 = DYMsg(r21, @selector(window));
    if (!r50) goto label_0x3db210;
    r51 = DYMsg(r21, @selector(window));
    r52 = DYMsg(r21, @selector(convertPoint:toView:), r51, v3);

label_0x3db214: ;
    r53 = DYMsg(r21, @selector(window));
    r54 = hook_or_fn_0x472fe8(r53);

label_0x3db234: ;
    if (stack_chk_guard != v8) goto label_0x3db370;
    return 1;

label_0x3db25c: ;
    r55 = DYMsg(objc_getClass("UITouch"), @selector(class));
    r56 = DYCallSDK(objc_opt_isKindOfClass, arg1, r55);
    if ((r56 & 1)) goto label_0x3db0b8;
    r57 = DYMsg(r21, @selector(window));
    if (!r57) goto label_0x3db360;
    if (r45[0x3d8] < 0.0) goto label_0x3db360;
    if (-1 < 0.0) goto label_0x3db118;
    r58 = DYMsg(r21, @selector(window));
    r59 = DYMsg(r21, @selector(convertPoint:fromView:), r58, v3);
    goto label_0x3db110;

label_0x3db2d8: ;
    r60 = hook_or_fn_0x45e814();
    r61 = hook_or_fn_0x45e8d4(@"DYInsConfirmLike", @"确认点赞？", &local_0xb0);
    goto label_0x3db4d4;

label_0x3db328: ;
    r62 = hook_or_fn_0x45e814();
    if ((&local_0xb0 - 2) < 2) goto label_0x3db388;
    if (&local_0xb0 != 1) goto label_0x3db384;
    r63 = DYCallSDK(NSSelectorFromString, @"performCommentAction");
    r64 = DYCallSDK(objc_opt_respondsToSelector, arg0, r63);
    if (!(r64 & 1)) goto label_0x3db384;
    r65 = DYMsg(arg0, r63, v2);
    goto label_0x3db4d4;

label_0x3db360: ;
    goto label_0x3db118;

label_0x3db370: ;
    if (w1 != 1) goto label_0x3db4e0;
    r66 = DYCallSDK(objc_begin_catch);
    r67 = DYCallSDK(objc_end_catch, r66);

label_0x3db384: ;
    r68 = DYMsg(g_data_0x88f678, @selector(allObjects));
    r69 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (!r69) goto label_0x3db4b8;

label_0x3db3b8: ;
    if ((*DYVal(v8)) == (*DYVal(r69))) goto label_0x3db3d4;
    r70 = DYCallSDK(objc_enumerationMutation, r68);

label_0x3db3d4: ;
    r71 = hook_or_fn_0x02c6b4(v8[v10]);
    if ((r71 == arg0)) goto label_0x3db410;

label_0x3db400: ;
    if ((v10 + 1) < v8) goto label_0x3db3bc;
    goto label_0x3db4a4;
    r72 = DYMsg(v8[v10], @selector(arrangedSubviews));
    r73 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x100, 16);
    if (!r73) goto label_0x3db49c;

label_0x3db440: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3db450;
    r74 = DYCallSDK(objc_enumerationMutation, r72);

label_0x3db450: ;
    r75 = hook_or_fn_0x3db52c(v8[0], &local_0x28);
    if (r75 != 1) goto label_0x3db4c0;
    if ((0 + 1) < r73) goto label_0x3db444;
    r76 = DYMsg(r72, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x100, 16);
    if (r76) goto label_0x3db440;
    goto label_0x3db400;
    r77 = DYMsg(r68, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (r77) goto label_0x3db3b8;
    goto label_0x3db4d4;

label_0x3db4c0: ;
    r78 = DYMsg(0, @selector(sendActionsForControlEvents:), 64);

label_0x3db4d4: ;
    goto label_0x3db238;

label_0x3db4e0: ;
    r79 = __Unwind_Resume();

label_0x3daef0: ;
label_0x3daf88: ;
label_0x3dafdc: ;
label_0x3db0b8: ;
label_0x3db110: ;
label_0x3db114: ;
label_0x3db158: ;
label_0x3db1a8: ;
label_0x3db1ac: ;
label_0x3db1d4: ;
label_0x3db210: ;
label_0x3db238: ;
label_0x3db388: ;
label_0x3db3bc: ;
label_0x3db410: ;
label_0x3db444: ;
label_0x3db49c: ;
label_0x3db4a4: ;
label_0x3db4b8: ;
label_0x3db4d8: ;
    return (DYVal)DYVal();
}

// [0x3db4e4..0x3db508]
DYVal hook_or_fn_0x3db4e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    g_data_0x88bee6 = 1;
    if (!arg0[0x20]) goto label_0x3db4fc;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);

label_0x3db4fc: ;
    g_data_0x88bee6 = 0;
    return v0;
}

// [0x3db508..0x3db52c]
DYVal hook_or_fn_0x3db508(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    g_data_0x88bee6 = 1;
    if (!arg0[0x20]) goto label_0x3db520;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);

label_0x3db520: ;
    g_data_0x88bee6 = 0;
    return v0;
}

// [0x3db52c..0x3db588]
DYVal hook_or_fn_0x3db52c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x3d0128(arg0, @"AWEFeedVideoButton", 0, arg3);
    if (!r1) goto label_0x3db574;
    *arg1 = r1;
    r2 = hook_or_fn_0x3db588(r1, 0, 0, arg3);
    goto label_0x3db578;

label_0x3db574: ;
    return -1;

label_0x3db578: ;
    return (DYVal)DYVal();
}

// [0x3db588..0x3db7e0]
DYVal hook_or_fn_0x3db588(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    if (!arg1) goto label_0x3db5a8;
    *arg1 = 0;

label_0x3db5a8: ;
    r1 = DYMsg(arg0, @selector(imageNameString));
    r2 = DYMsg(arg0, @selector(accessibilityLabel));
    r3 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(hasPrefix:), @"icon_home_like_after");
    if ((r3 & 1)) goto label_0x3db610;
    r4 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(containsString:), @"like_after");
    if (!r4) goto label_0x3db620;

label_0x3db610: ;
    if (!arg1) goto label_0x3db67c;

label_0x3db614: ;
    *arg1 = 1;
    goto label_0x3db680;

label_0x3db620: ;
    r5 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(hasPrefix:), @"icon_home_like_before");
    if ((r5 & 1)) goto label_0x3db650;
    r6 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(hasPrefix:), @"img_like_mask");
    if ((r6 & 1)) goto label_0x3db650;
    r7 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(containsString:), @"home_like");
    if (!r7) goto label_0x3db698;

label_0x3db650: ;
    if (!arg1) goto label_0x3db67c;
    r8 = DYMsg(arg0, @selector(isSelected));
    if ((r8 & 1)) goto label_0x3db614;
    r9 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(containsString:), @"已赞");
    if ((r9 & 1)) goto label_0x3db614;
    r10 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(containsString:), @"取消赞");
    if (r10) goto label_0x3db614;

label_0x3db67c: ;
    return 0;

label_0x3db698: ;
    r11 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(hasPrefix:), @"icon_home_comment");
    if (!(r11 & 1)) goto label_0x3db6b0;

label_0x3db6a8: ;
    goto label_0x3db680;

label_0x3db6b0: ;
    r12 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(hasPrefix:), @"icon_home_favorite_v2");
    if ((r12 & 1)) goto label_0x3db6f0;
    r13 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(hasPrefix:), @"icon_home_favorite_active");
    if ((r13 & 1)) goto label_0x3db6f0;
    r14 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(containsString:), @"favorite_after");
    if ((r14 & 1)) goto label_0x3db6f0;
    r15 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(containsString:), @"collect_after");
    if (!r15) goto label_0x3db700;

label_0x3db6f0: ;
    if (!arg1) goto label_0x3db6f8;
    *arg1 = 1;

label_0x3db6f8: ;
    goto label_0x3db680;

label_0x3db700: ;
    r16 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(hasPrefix:), @"icon_home_unfavorite_v2");
    if ((r16 & 1)) goto label_0x3db730;
    r17 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(hasPrefix:), @"img_collect_mask");
    if ((r17 & 1)) goto label_0x3db730;
    r18 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(containsString:), @"favorite");
    if (!r18) goto label_0x3db760;

label_0x3db730: ;
    if (!arg1) goto label_0x3db6f8;
    r19 = DYMsg(arg0, @selector(isSelected));
    if ((r19 & 1)) goto label_0x3db6f4;
    r20 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(containsString:), @"已收藏");
    if ((r20 & 1)) goto label_0x3db6f4;
    r21 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(containsString:), @"取消收藏");
    if (r21) goto label_0x3db6f4;
    goto label_0x3db6f8;

label_0x3db760: ;
    r22 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(hasPrefix:), @"iconHomeShareRight");
    if ((r22 & 1)) goto label_0x3db790;
    r23 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(hasPrefix:), @"icon_home_share_v2");
    if ((r23 & 1)) goto label_0x3db790;
    r24 = DYMsg(((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), @selector(hasPrefix:), @"img_share_mask");
    if (!(r24 & 1)) goto label_0x3db798;

label_0x3db790: ;
    goto label_0x3db680;

label_0x3db798: ;
    r25 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(containsString:), @"赞");
    if (r25) goto label_0x3db650;
    r26 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(containsString:), @"评论");
    if ((r26 & 1)) goto label_0x3db6a8;
    r27 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(containsString:), @"收藏");
    if (r27) goto label_0x3db730;
    r28 = DYMsg(((r2 == 0) ? DYVal(@"" ) : DYVal(r2)), @selector(containsString:), @"分享");
    goto label_0x3db680;

label_0x3db680: ;
label_0x3db6f4: ;
    return (DYVal)DYVal();
}

// [0x3db7e0..0x3db7e4] // GlobalBlock struct @ 0x74aa58
DYVal __global_block_invoke_0x3db7e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x3db7e4(arg0, arg1, arg2, arg3);
}

// [0x3db7e4..0x3dbd3c] // Refs: AWEElementStackView, DIInsHomeReelsPageCell, NSHashTable, NSMutableSet
DYVal hook_or_fn_0x3db7e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x2a0, local_0x320, local_0x3a0, local_0x420, local_0x4a0, local_0x60, local_0xa0;
    DYVal local_0xe0;
    DYVal stack_chk_guard, v29, v30, v8, v9;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x44d0c8(v30, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x3dbd24;
    r2 = DYMsg(g_data_0x88f670, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, (v29 - 0xf0), 16);
    if (!r3) goto label_0x3db870;

label_0x3db838: ;

label_0x3db83c: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3db84c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x3db84c: ;
    r5 = hook_or_fn_0x3dbd3c(v8[0]);
    if ((0 + 1) < r3) goto label_0x3db83c;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, (v29 - 0xf0), 16);
    if (r6) goto label_0x3db838;
    r7 = DYMsg(g_data_0x88f678, @selector(allObjects));
    r8 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), ((r7 == 0) ? DYVal(NSArray0__struct ) : DYVal(r7)));
    r9 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r10 = DYMsg(r9, @selector(connectedScenes));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x4a0, 16);
    if (!r11) goto label_0x3dbb0c;

label_0x3db938: ;

label_0x3db93c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3db958;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x3db958: ;
    r13 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, v8[v9], r13);
    if (!(r14 & 1)) goto label_0x3dbae8;
    r15 = DYMsg(v8[v9], @selector(windows));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x420, 16);
    if (!r16) goto label_0x3dbad4;

label_0x3db9b4: ;

label_0x3db9bc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3db9cc;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x3db9cc: ;
    r18 = DYMsg(v8[0], @selector(isHidden));
    if ((r18 & 1)) goto label_0x3dbab8;
    r19 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d8) goto label_0x3dbab8;
    if (!DYCallSDK(NSClassFromString, @"AWEElementStackView")) goto label_0x3db9f8;
    r20 = hook_or_fn_0x3dc378(v8[0], DYCallSDK(NSClassFromString, @"AWEElementStackView"), r8);

label_0x3db9f8: ;
    if (!DYCallSDK(NSClassFromString, @"DIInsHomeReelsPageCell")) goto label_0x3dba04;
    r21 = hook_or_fn_0x3dc434(v8[0], DYCallSDK(NSClassFromString, @"DIInsHomeReelsPageCell"));
    r22 = DYMsg(v8[0], @selector(subviews));
    r23 = DYMsg(r22, @selector(copy));
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x3a0, 16);
    if (!r24) goto label_0x3dbaa4;

label_0x3dba38: ;

label_0x3dba3c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3dba4c;
    r25 = DYCallSDK(objc_enumerationMutation, r23);

label_0x3dba4c: ;
    r26 = DYMsg(v8[0], @selector(class));
    r27 = DYCallSDK(NSStringFromClass, r26);
    r28 = DYMsg(r27, @selector(isEqualToString:), @"DIInsLiveRightStackHUD");
    if ((r28 & 1)) goto label_0x3dba7c;
    r29 = DYMsg(r27, @selector(isEqualToString:), @"DIInsLiveInfoHUD");
    if (!r29) goto label_0x3dba84;
    r30 = DYMsg(v8[0], @selector(bringSubviewToFront:), v8[0]);
    if ((0 + 1) < r24) goto label_0x3dba3c;
    r31 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x3a0, 16);
    if (r31) goto label_0x3dba38;
    if ((0 + 1) < r16) goto label_0x3db9bc;
    r32 = DYMsg(v8[0], @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x420, 16);
    if (r32) goto label_0x3db9b4;

label_0x3dbae8: ;
    if ((v9 + 1) < v8) goto label_0x3db93c;
    r33 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x1a0, &local_0x4a0, 16);
    if (r33) goto label_0x3db938;
    if (g_data_0x88f678) goto label_0x3dbb34;
    r34 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88f678 = r34;
    r35 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x320, 16);
    if (!r35) goto label_0x3dbc08;

label_0x3dbb54: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88f678))) goto label_0x3dbb64;
    r36 = DYCallSDK(objc_enumerationMutation, r8);

label_0x3dbb64: ;
    r37 = DYMsg(g_data_0x88f678, @selector(addObject:), v8[0]);
    r38 = DYMsg(v8[0], @selector(arrangedSubviews));
    r39 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x2a0, 16);
    if (!r39) goto label_0x3dbbe0;

label_0x3dbba4: ;

label_0x3dbba8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3dbbb8;
    r40 = DYCallSDK(objc_enumerationMutation, r38);

label_0x3dbbb8: ;
    r41 = hook_or_fn_0x4cf570(v8[0]);
    if ((0 + 1) < r39) goto label_0x3dbba8;
    r42 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x2a0, 16);
    if (r42) goto label_0x3dbba4;
    r43 = hook_or_fn_0x3dc4e4(v8[0], &local_0xa0, &local_0x2a0);
    if ((0 + 1) < r35) goto label_0x3dbb58;
    r44 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x320, 16);
    if (r44) goto label_0x3dbb54;
    r45 = hook_or_fn_0x45e5c0(r8, &local_0xe0, &local_0x320);
    r46 = DYMsg(g_data_0x88f698, @selector(allObjects));
    r47 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x220, 16);
    if (!r47) goto label_0x3dbd10;

label_0x3dbc5c: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3dbc6c;
    r48 = DYCallSDK(objc_enumerationMutation, r46);

label_0x3dbc6c: ;
    r49 = DYMsg(v8[0], @selector(setHidden:), r45);
    r50 = DYMsg(v8[0], @selector(setAlpha:), d0);
    r51 = DYMsg(v8[0], @selector(setUserInteractionEnabled:), r45);
    r52 = DYMsg(v8[0], @selector(superview));
    if (!r52) goto label_0x3dbcf0;
    r53 = DYMsg(r52, @selector(class));
    r54 = DYCallSDK(NSStringFromClass, r53, r45);
    r55 = DYMsg(r54, @selector(isEqualToString:), @"AWEBaseElementView");
    if (!(r55 & 1)) goto label_0x3dbcec;
    r56 = DYMsg(r52, @selector(subviews));
    r57 = DYMsg(r56, @selector(count));
    if (r57 > 1) goto label_0x3dbcf0;
    r58 = DYMsg(r52, @selector(setHidden:), r45);
    goto label_0x3dbcf0;
    if ((0 + 1) < r47) goto label_0x3dbc60;
    r59 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x220, 16);
    if (r59) goto label_0x3dbc5c;
    r60 = hook_or_fn_0x44d0c8(r46, &local_0x60, &local_0x220);
    if (!r60) goto label_0x3dbd20;
    r61 = hook_or_fn_0x487404(r60, &local_0x60, &local_0x220);
    if (stack_chk_guard != v8) goto label_0x3dbd38;
    return r8;

label_0x3dbd38: ;

label_0x3db870: ;
label_0x3dba04: ;
label_0x3dba7c: ;
label_0x3dba84: ;
label_0x3dbaa4: ;
label_0x3dbab8: ;
label_0x3dbad4: ;
label_0x3dbb0c: ;
label_0x3dbb34: ;
label_0x3dbb58: ;
label_0x3dbbe0: ;
label_0x3dbc08: ;
label_0x3dbc60: ;
label_0x3dbcec: ;
label_0x3dbcf0: ;
label_0x3dbd10: ;
label_0x3dbd20: ;
label_0x3dbd24: ;
    return (DYVal)DYVal();
}

// [0x3dbd3c..0x3dc378] // Refs: NSThread, UIColor, UIFont, UIView
DYVal hook_or_fn_0x3dbd3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100;
    DYVal local_0x30, local_0x8;
    DYVal v28, v29, v3, v4, v5, v8, w8;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0) goto label_0x3dc300;
    if (!r1) goto label_0x3dc300;
    r2 = hook_or_fn_0x3db588(arg0, (v29 - 0x59), arg2, arg3);
    r3 = hook_or_fn_0x02c6b4(arg0, (v29 - 0x59), arg2, arg3);
    r4 = hook_or_fn_0x3e285c(arg0, (r2 != -1), arg2, arg3);
    if (!r4) goto label_0x3dc2f8;
    r5 = DYMsg(r4, @selector(depth));
    if (r5) goto label_0x3dc2f8;
    r6 = hook_or_fn_0x4509b4(r5, (r2 != -1), arg2, arg3);
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x3dbe6c;
    r7 = DYMsg(arg0, @selector(buttonImageView));
    if (!r7) goto label_0x3dc2f4;
    r8 = DYMsg(r4, @selector(imageView));
    if (r8 == r7) goto label_0x3dbe78;
    r9 = hook_or_fn_0x3e28f0(arg0, r4, arg2, arg3);
    r10 = DYMsg(r4, @selector(setImageView:), r7);

label_0x3dbe0c: ;
    r11 = DYMsg(r7, @selector(image));
    r12 = DYMsg(r4, @selector(setNativeImage:), r11);

label_0x3dbe28: ;
    if (!r2) goto label_0x3dbec4;
    if (r2 != 2) goto label_0x3dc14c;
    r13 = hook_or_fn_0x45ed8c();
    if (!r13) goto label_0x3dc14c;
    r14 = hook_or_fn_0x3e2ad0(arg0);
    r15 = DYMsg(r7, @selector(isHidden));
    if (!r15) goto label_0x3dbe54;
    r16 = DYMsg(r7, @selector(setHidden:), 0);
    r17 = DYMsg(r7, @selector(alpha));
    if (d0 <= 0.99) goto label_0x3dc14c;
    r18 = DYMsg(r7, @selector(setAlpha:), 1);
    goto label_0x3dc14c;
    r19 = hook_or_fn_0x3e28f0(arg0, r4, 0);
    goto label_0x3dc2f8;

label_0x3dbe78: ;
    r20 = DYMsg(r4, @selector(replacement));
    if (!r20) goto label_0x3dbe0c;
    r21 = DYMsg(r7, @selector(image));
    r22 = DYMsg(r4, @selector(replacement));
    if (r21 != r22) goto label_0x3dbe0c;
    goto label_0x3dbe28;

label_0x3dbec4: ;
    r23 = hook_or_fn_0x3e2a28(r3, &local_0x30);
    if (w8 != 1) goto label_0x3dbeec;

label_0x3dbeec: ;
    r24 = hook_or_fn_0x45ed8c();
    if (!r24) goto label_0x3dbf18;
    r25 = hook_or_fn_0x3e2ad0(arg0);
    r26 = DYMsg(r7, @selector(isHidden));
    if (!r26) goto label_0x3dbf04;
    r27 = DYMsg(r7, @selector(setHidden:), 0);
    r28 = DYMsg(r7, @selector(alpha));
    if (d0 <= r21[0x428]) goto label_0x3dbf18;
    r29 = DYMsg(r7, @selector(setAlpha:), 1);

label_0x3dbf18: ;
    r30 = hook_or_fn_0x3cd184(r3);
    r31 = DYMsg(r4, @selector(initializedLikeState));
    if (!r31) goto label_0x3dbf88;
    r32 = DYMsg(((r30 == 0) ? DYVal(@"" ) : DYVal(r30)), @selector(length));
    if (!r32) goto label_0x3dc014;
    r33 = DYMsg(r4, @selector(boundItemID));
    r34 = DYMsg(r33, @selector(length));
    if (!r34) goto label_0x3dc010;
    r35 = DYMsg(r4, @selector(boundItemID));
    r36 = DYMsg(r35, @selector(isEqualToString:), ((r30 == 0) ? DYVal(@"" ) : DYVal(r30)));
    if ((r36 & 1)) goto label_0x3dc014;
    r37 = DYMsg(r4, @selector(setInitializedLikeState:), 1);
    r38 = DYMsg(r4, @selector(setBoundItemID:), ((r30 == 0) ? DYVal(@"" ) : DYVal(r30)));
    r39 = DYMsg(r4, @selector(setLastLikeActive:), ((r30 == 0) ? DYVal(@"" ) : DYVal(r30)));
    r40 = DYMsg(r4, @selector(setDeferLikeFill:), 0);
    r41 = DYMsg(r4, @selector(setInGradientTransition:), 0);
    r42 = DYMsg(r4, @selector(likeFadeGen));
    r43 = DYMsg(r4, @selector(setLikeFadeGen:), (r42 + 1));
    r44 = DYMsg(r4, @selector(setLikeGradientPreset:), -1);
    if (!(v28 & 1)) goto label_0x3dc0fc;
    r45 = DYMsg(((r30 == 0) ? DYVal(@"" ) : DYVal(r30)), @selector(length));
    if (!r45) goto label_0x3dc008;
    r46 = hook_or_fn_0x3e2bf0(r45, -1);
    r47 = DYMsg(r46, @selector(objectForKeyedSubscript:), ((r30 == 0) ? DYVal(@"" ) : DYVal(r30)));
    if (!r47) goto label_0x3dc004;
    r48 = DYMsg(r47, @selector(integerValue));
    r49 = DYMsg(r4, @selector(setLikeGradientPreset:), r48);

label_0x3dc008: ;
    goto label_0x3dc0fc;
    r50 = DYMsg(r4, @selector(lastLikeActive));
    if (w8 != 1) goto label_0x3dc04c;
    r51 = DYMsg(r4, @selector(setLastLikeActive:), 1);
    r52 = hook_or_fn_0x421a5c(r3, 1);
    if (!r52) goto label_0x3dc0fc;
    r53 = DYMsg(r4, @selector(setDeferLikeFill:), 1);
    goto label_0x3dc0fc;
    r54 = DYMsg(r4, @selector(lastLikeActive));
    if ((v8 & 1)) goto label_0x3dc0fc;
    r55 = DYMsg(r4, @selector(setLastLikeActive:), 0);
    r56 = DYMsg(r4, @selector(setDeferLikeFill:), 0);
    r57 = DYMsg(r4, @selector(setInGradientTransition:), 0);
    r58 = DYMsg(r4, @selector(likeFadeGen));
    r59 = DYMsg(r4, @selector(setLikeFadeGen:), (r58 + 1));
    r60 = DYMsg(r4, @selector(setLikeGradientPreset:), -1);
    r61 = DYMsg(((r30 == 0) ? DYVal(@"" ) : DYVal(r30)), @selector(length));
    if (!r61) goto label_0x3dc0a0;
    r62 = hook_or_fn_0x3e2bf0(r61, -1);
    r63 = DYMsg(r62, @selector(removeObjectForKey:), ((r30 == 0) ? DYVal(@"" ) : DYVal(r30)));

label_0x3dc0a0: ;
    r64 = DYCallSDK(CGAffineTransformMakeScale);
    r65 = DYMsg(r7, @selector(setTransform:), &local_0x30);
    r66 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);

label_0x3dc0fc: ;
    r67 = DYMsg(r4, @selector(deferLikeFill));
    if (r67) goto label_0x3dc14c;
    if (!(0 & 1)) goto label_0x3dc14c;
    r68 = hook_or_fn_0x45ed8c(((r30 == 0) ? DYVal(@"" ) : DYVal(r30)));
    if ((r68 & 1)) goto label_0x3dc128;
    r69 = DYMsg(r4, @selector(inGradientTransition));
    if (!r69) goto label_0x3dc368;

label_0x3dc128: ;
    r70 = hook_or_fn_0x3cd184(r3);
    if (!r70) goto label_0x3dc30c;
    goto label_0x3dc334;
    r71 = DYMsg(r7, @selector(bounds));

label_0x3dc15c: ;
    r72 = hook_or_fn_0x41b9b8();
    if (!r72) goto label_0x3dc19c;
    r73 = DYMsg(r4, @selector(setReplacement:), r72);
    r74 = DYMsg(r7, @selector(image));
    if (r74 == r72) goto label_0x3dc19c;
    r75 = DYMsg(r7, @selector(setImage:), r72);

label_0x3dc19c: ;
    r76 = hook_or_fn_0x3e2d54(arg0);
    if (!r76) goto label_0x3dc2ec;
    r77 = DYMsg(r4, @selector(nativeFont));
    if (r77) goto label_0x3dc204;
    r78 = DYMsg(r76, @selector(font));
    r79 = DYMsg(r4, @selector(setNativeFont:), r78);
    r80 = DYMsg(r76, @selector(textColor));
    r81 = DYMsg(r4, @selector(setNativeTextColor:), r80);
    r82 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r80, v3);
    r83 = DYMsg(r76, @selector(setFont:), r82);
    r84 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r82, v3, v4, v5);
    r85 = DYMsg(r76, @selector(setTextColor:), r84);
    r86 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r87 = DYMsg(r86, @selector(CGColor));
    r88 = DYMsg(r76, @selector(layer));
    r89 = DYMsg(r88, @selector(setShadowColor:), r87);
    r90 = DYMsg(r76, @selector(layer));
    r91 = DYMsg(r90, @selector(setShadowOpacity:), r87);
    r92 = DYMsg(r76, @selector(layer));
    r93 = DYMsg(r92, @selector(setShadowRadius:), r87);
    r94 = DYMsg(r76, @selector(layer));
    r95 = DYMsg(r94, @selector(setShadowOffset:), r87);
    return arg0;

label_0x3dc30c: ;
    r96 = DYMsg(r4, @selector(boundItemID));
    r97 = hook_or_fn_0x3e2c58(((r96 == 0) ? DYVal(@"" ) : DYVal(r96)), r4);
    r98 = DYMsg(r7, @selector(bounds));
    r99 = hook_or_fn_0x41b500(r97, r4);
    if (r99) goto label_0x3dc170;
    goto label_0x3dc19c;
    r100 = DYMsg(r7, @selector(bounds));
    goto label_0x3dc15c;

label_0x3dbe54: ;
label_0x3dbe6c: ;
label_0x3dbf04: ;
label_0x3dbf88: ;
label_0x3dc004: ;
label_0x3dc010: ;
label_0x3dc014: ;
label_0x3dc04c: ;
label_0x3dc14c: ;
label_0x3dc170: ;
label_0x3dc204: ;
label_0x3dc2ec: ;
label_0x3dc2f4: ;
label_0x3dc2f8: ;
label_0x3dc300: ;
label_0x3dc334: ;
label_0x3dc368: ;
    return (DYVal)DYVal();
}

// [0x3dc378..0x3dc434]
DYVal hook_or_fn_0x3dc378(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x3dc418;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x3dc418;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.01) goto label_0x3dc418;
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg1, arg2, v30);
    if (!(r3 & 1)) goto label_0x3dc3c8;
    r4 = DYMsg(arg2, @selector(addObject:), arg0);
    goto label_0x3dc418;
    r5 = DYMsg(arg0, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x3dc414;

label_0x3dc3e4: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x3dc3f4;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x3dc378((*DYVal(v8))[0], arg1, arg2);
    if ((0 + 1) < r6) goto label_0x3dc3e8;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x3dc3e4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3dc430;
    return arg0;

label_0x3dc430: ;

label_0x3dc3c8: ;
label_0x3dc3e8: ;
label_0x3dc3f4: ;
label_0x3dc414: ;
label_0x3dc418: ;
    return (DYVal)DYVal();
}

// [0x3dc434..0x3dc4e4]
DYVal hook_or_fn_0x3dc434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x3dc4cc;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x3dc4cc;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.01) goto label_0x3dc4cc;
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, arg1, v30, arg3);
    if (!(r3 & 1)) goto label_0x3dc480;
    r4 = DYMsg(arg0, @selector(setNeedsLayout));
    r5 = DYMsg(arg0, @selector(layoutIfNeeded));
    goto label_0x3dc4cc;
    r6 = DYMsg(arg0, @selector(subviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x3dc4c8;

label_0x3dc49c: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x3dc4ac;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x3dc434((*DYVal(v8))[0], arg1);
    if ((0 + 1) < r7) goto label_0x3dc4a0;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x3dc49c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x3dc4e0;
    return arg0;

label_0x3dc4e0: ;

label_0x3dc480: ;
label_0x3dc4a0: ;
label_0x3dc4ac: ;
label_0x3dc4c8: ;
label_0x3dc4cc: ;
    return (DYVal)DYVal();
}

// [0x3dc4e4..0x3def00] // Refs: AWEDPlayerProgressContainerView, AWEFeedProgressSlider, DIInsCaptionOverlayView, NSArray
DYVal hook_or_fn_0x3dc4e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421, r422, r423, r424, r425, r426, r427, r428, r429, r430, r431, r432;
    DYVal r433, r434, r435, r436, r437, r438, r439, r440, r441, r442, r443, r444, r445, r446, r447, r448;
    DYVal r449, r450, r451, r452, r453, r454, r455, r456, r457, r458, r459, r460, r461, r462, r463, r464;
    DYVal r465, r466, r467, r468, r469, r470, r471, r472, r473, r474, r475, r476, r477, r478, r479, r480;
    DYVal r481, r482, r483, r484, r485, r486, r487, r488, r489, r490, r491, r492, r493, r494, r495;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1d8, local_0x1e0, local_0x220, local_0x260, local_0x300, local_0x308, local_0x310, local_0x350, local_0x390;
    DYVal local_0x3d0, local_0x410, local_0x458, local_0x4d8, local_0x558, local_0x5d8, local_0x658, local_0x6d8, local_0x758, local_0x770, local_0x7f0, local_0x870;
    DYVal local_0x8f0, local_0x970, local_0xe0;
    DYVal stack_chk_guard, v0, v10, v2, v3, v4, v8, v9, w1, w8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(objc_getClass("UIStackView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3deed4;
    r3 = hook_or_fn_0x02c6b4(arg0, r1, arg2, arg3);
    if (!r3) goto label_0x3deec8;
    if (g_data_0x88f678) goto label_0x3dc560;
    r4 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88f678 = r4;

label_0x3dc560: ;
    r5 = DYMsg(v0, @selector(addObject:), arg0);
    if (g_data_0x88f6d8 != -1) goto label_0x3de7f0;
    r6 = DYMsg(arg0, @selector(arrangedSubviews));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x390, &local_0x870, 16);
    if (!r7) goto label_0x3dc6ec;

label_0x3dc5cc: ;

label_0x3dc5d0: ;
    if ((*DYVal(v8)) == (*DYVal(g_data_0x88f6d8))) goto label_0x3dc5e0;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x3dc5e0: ;
    if (g_data_0x88f9e8 != -1) goto label_0x3dc6ac;
    r9 = hook_or_fn_0x3cd778(v8[0], @"element");
    if (!g_data_0x88f9e0) goto label_0x3dc640;
    if (!r9) goto label_0x3dc640;
    r10 = DYMsg(r9, @selector(conformsToProtocol:), g_data_0x88f9e0);
    if (!r10) goto label_0x3dc64c;
    goto label_0x3dc648;

label_0x3dc648: ;
    r11 = hook_or_fn_0x3d0128(v8[0], @"AWEPlayInteractionDescriptionLabel", 0);
    if (((r11 == 0) & 1)) goto label_0x3dc67c;
    r12 = hook_or_fn_0x3d0128(v8[0], @"AWEFeedVideoButton", 0);
    if ((0 + 1) < r7) goto label_0x3dc5d0;
    goto label_0x3dc6c4;

label_0x3dc6ac: ;
    r13 = DYCallSDK(dispatch_once, 0x88f9e8, __global_block_0x3e2678);
    goto label_0x3dc5fc;

label_0x3dc6c4: ;
    r14 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x390, &local_0x870, 16);
    if (r14) goto label_0x3dc5cc;
    if (!(0 & 1)) goto label_0x3dc700;
    r15 = hook_or_fn_0x3def00(r6, &local_0x390, &local_0x870);
    goto label_0x3deec0;
    goto label_0x3dc708;

label_0x3dc700: ;

label_0x3dc708: ;
    if (!v8) goto label_0x3dc75c;
    r16 = DYMsg(r3, @selector(viewIfLoaded));
    if (!r16) goto label_0x3dc8cc;
    r17 = DYMsg(r16, @selector(bounds));
    r18 = DYCallSDK(CGRectGetWidth, r17);
    r19 = DYMsg(r16, @selector(bounds));
    r20 = DYCallSDK(CGRectGetHeight, r19);
    goto label_0x3dc8dc;

label_0x3dc75c: ;
    r21 = DYMsg(v0, @selector(accessibilityLabel));
    r22 = DYMsg(r21, @selector(isEqualToString:), @"bottom");
    if (!r22) goto label_0x3dc784;
    goto label_0x3dc7b4;

label_0x3dc784: ;
    r23 = hook_or_fn_0x3d0128(arg0, @"AFDStoryDiverseDiggCollectionView", 0);
    if (((r23 == 0) & 1)) goto label_0x3deec8;

label_0x3dc7b4: ;
    r24 = hook_or_fn_0x4509b4();
    if (!r24) goto label_0x3deec8;
    r25 = DYMsg(g_data_0x88f678, @selector(allObjects));
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x458, 16);
    if (!r26) goto label_0x3deec4;

label_0x3dc800: ;

label_0x3dc804: ;
    if ((*DYVal(v8)) == g_data_0x88f000) goto label_0x3dc814;
    r27 = DYCallSDK(objc_enumerationMutation, r25);

label_0x3dc814: ;
    if (v8[0] == arg0) goto label_0x3dc8a8;
    r28 = hook_or_fn_0x02c6b4(v8[0]);
    if (r28 == r3) goto label_0x3dc850;
    goto label_0x3dc8a8;

label_0x3dc850: ;
    r29 = DYMsg(v8[0], @selector(accessibilityLabel));
    r30 = DYMsg(r29, @selector(isEqualToString:), @"bottom");
    if (!(r30 & 1)) goto label_0x3dc878;
    goto label_0x3dc8a8;
    r31 = hook_or_fn_0x3d0128(v8[0], @"AFDStoryDiverseDiggCollectionView", 0);
    if (!(r31 == 0)) goto label_0x3dc8a8;
    r32 = hook_or_fn_0x3dc4e4(v8[0], @"AFDStoryDiverseDiggCollectionView", 0);
    if ((0 + 1) < r26) goto label_0x3dc804;
    r33 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x458, 16);
    if (r33) goto label_0x3dc800;
    goto label_0x3deec4;

label_0x3dc8cc: ;

label_0x3dc8dc: ;
    r34 = DYMsg(arg0, @selector(arrangedSubviews));
    r35 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x410, &local_0x970, 16);
    if (!r35) goto label_0x3dcbcc;

label_0x3dc92c: ;

label_0x3dc930: ;
    if ((*DYVal(v8)) == v9) goto label_0x3dc940;
    r36 = DYCallSDK(objc_enumerationMutation, r34);

label_0x3dc940: ;
    r37 = hook_or_fn_0x3d0128(v8[0], @"AWERiskNoticeView", 0);
    if (r37) goto label_0x3dc9f0;
    r38 = hook_or_fn_0x3cd778(v8[0], @"element", 0);
    if (!r38) goto label_0x3dc9a4;
    r39 = DYMsg(r38, @selector(class));
    r40 = DYCallSDK(NSStringFromClass, r39, @"element", 0);
    goto label_0x3dc9ac;

label_0x3dc9a4: ;

label_0x3dc9ac: ;
    r41 = DYMsg(@"", @selector(containsString:), @"RiskNotice");
    if ((r41 & 1)) goto label_0x3dc9d4;
    r42 = DYMsg(@"", @selector(containsString:), @"AIGCNotice");
    if (!r42) goto label_0x3dc9e0;
    goto label_0x3dc9e4;

label_0x3dc9e0: ;
    if (!0) goto label_0x3dcb94;
    r43 = hook_or_fn_0x3cd778(0, @"textLabel");
    r44 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r45 = DYCallSDK(objc_opt_isKindOfClass, r43, r44);
    if (!(r45 & 1)) goto label_0x3dca2c;
    goto label_0x3dcb20;
    r46 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), 0);
    r47 = DYMsg(r46, @selector(count));
    if (!r47) goto label_0x3dcb10;
    r48 = DYMsg(r46, @selector(firstObject));
    r49 = DYMsg(r46, @selector(removeObjectAtIndex:), 0);
    r50 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r51 = DYCallSDK(objc_opt_isKindOfClass, r48, r50, 0);
    if (!(r51 & 1)) goto label_0x3dca9c;
    r52 = DYMsg(r48, @selector(text));
    r53 = DYMsg(r52, @selector(length));
    if (!((r53 == 0) & 1)) goto label_0x3dcb18;
    r54 = DYMsg(r48, @selector(subviews));
    r55 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x3d0, &local_0x8f0, 16);
    if (!r55) goto label_0x3dcb04;

label_0x3dcacc: ;

label_0x3dcad0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3dcae0;
    r56 = DYCallSDK(objc_enumerationMutation, r54);

label_0x3dcae0: ;
    r57 = DYMsg(r46, @selector(addObject:), v8[0]);
    if ((0 + 1) < r55) goto label_0x3dcad0;
    r58 = DYMsg(r54, @selector(countByEnumeratingWithState:objects:count:), &local_0x3d0, &local_0x8f0, 16);
    if (r58) goto label_0x3dcacc;
    goto label_0x3dca44;

label_0x3dcb10: ;
    goto label_0x3dcb1c;
    r59 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r60 = DYCallSDK(objc_opt_isKindOfClass, r43, r59);
    if (!(r60 & 1)) goto label_0x3dcb78;
    r61 = DYMsg(r43, @selector(text));
    r62 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r63 = DYMsg(r61, @selector(stringByTrimmingCharactersInSet:), r62);

label_0x3dcb78: ;
    r64 = DYMsg(r63, @selector(length));
    if (r64) goto label_0x3dcbbc;

label_0x3dcb94: ;
    if ((0 + 1) < r35) goto label_0x3dc930;
    r65 = DYMsg(r34, @selector(countByEnumeratingWithState:objects:count:), &local_0x410, &local_0x970, 16);
    if (r65) goto label_0x3dc92c;
    goto label_0x3dcbd0;
    goto label_0x3dcbd4;

label_0x3dcbcc: ;

label_0x3dcbd0: ;
    r66 = DYMsg(0, @selector(length));
    if (!r66) goto label_0x3dcc10;
    r67 = hook_or_fn_0x45cd30(r66);
    if (!(r67 & 1)) goto label_0x3dcc10;
    r68 = hook_or_fn_0x45cd7c(0);
    goto label_0x3dcc24;

label_0x3dcc24: ;
    r69 = hook_or_fn_0x4509b4();
    if (!r69) goto label_0x3dcc50;
    r70 = hook_or_fn_0x45cce4(r69);
    if (!r70) goto label_0x3dcc50;
    r71 = DYMsg(((0 == 0) ? DYVal(@"" ) : DYVal(0)), @selector(length));
    goto label_0x3dcc54;

label_0x3dcc50: ;

label_0x3dcc54: ;
    if (!0) goto label_0x3dccd8;
    if (!(0 & 1)) goto label_0x3dcc74;
    goto label_0x3dcca4;

label_0x3dcc74: ;
    r72 = DYCallSDK(objc_getAssociatedObject, 0, 0x88bed4);
    if (((r72 == 0) & 1)) goto label_0x3dccd8;

label_0x3dcca4: ;
    r73 = DYMsg(0, @selector(bounds));
    r74 = hook_or_fn_0x02d0ac(0);
    r75 = DYMsg(0, @selector(setUserInteractionEnabled:), v2);
    r76 = DYCallSDK(objc_setAssociatedObject, 0, 0x88bed4, 0, 1);

label_0x3dccd8: ;
    r77 = hook_or_fn_0x45e584();
    r78 = DYMsg(arg0, @selector(arrangedSubviews));
    r79 = DYMsg(r78, @selector(countByEnumeratingWithState:objects:count:), &local_0x350, &local_0x7f0, 16);
    if (!r79) goto label_0x3dcddc;

label_0x3dcd2c: ;

label_0x3dcd30: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3dcd40;
    r80 = DYCallSDK(objc_enumerationMutation, r78);

label_0x3dcd40: ;
    r81 = hook_or_fn_0x3d0128(v8[0], @"AFDRecommendToFriendEntranceLabel", 0);
    if (!r81) goto label_0x3dcdbc;
    if (!(r77 & 1)) goto label_0x3dcd70;
    goto label_0x3dcd98;
    r82 = DYCallSDK(objc_getAssociatedObject, r81, 0x88bed5, 0);
    if (((r82 == 0) & 1)) goto label_0x3dcdbc;

label_0x3dcd98: ;
    r83 = DYMsg(r81, @selector(setHidden:), r77);
    r84 = DYMsg(r81, @selector(setAlpha:), d0);
    r85 = DYMsg(r81, @selector(setUserInteractionEnabled:), r77);
    r86 = DYCallSDK(objc_setAssociatedObject, r81, 0x88bed5, 0, 1);
    if ((0 + 1) < r79) goto label_0x3dcd30;
    r87 = DYMsg(r78, @selector(countByEnumeratingWithState:objects:count:), &local_0x350, &local_0x7f0, 16);
    if (r87) goto label_0x3dcd2c;
    r88 = hook_or_fn_0x4509b4(r78, 0x88bed5, &local_0x350, &local_0x7f0);
    if (!(r88 & 1)) goto label_0x3dcdf0;
    goto label_0x3dcdf8;

label_0x3dcdf0: ;
    r89 = hook_or_fn_0x45d250();

label_0x3dcdf8: ;
    r90 = hook_or_fn_0x45d250();
    r91 = DYMsg(arg0, @selector(arrangedSubviews));
    r92 = DYMsg(r91, @selector(countByEnumeratingWithState:objects:count:), &local_0x310, &local_0x770, 16);
    if (!r92) goto label_0x3dcf5c;

label_0x3dce5c: ;

label_0x3dce60: ;
    if ((*DYVal(v8)) == (*DYVal(r89))) goto label_0x3dce70;
    r93 = DYCallSDK(objc_enumerationMutation, r91);

label_0x3dce70: ;
    r94 = hook_or_fn_0x3cd778(v8[0], @"element");
    if (!r94) goto label_0x3dceac;
    r95 = DYMsg(r94, @selector(class));
    r96 = DYCallSDK(NSStringFromClass, r95, @"element");
    goto label_0x3dceb4;

label_0x3dceac: ;
    r97 = DYMsg(@"", @selector(containsString:), @"Timestamp");
    if ((r97 & 1)) goto label_0x3dced4;
    r98 = DYMsg(@"", @selector(containsString:), @"CreateTime");
    if (!r98) goto label_0x3dcf38;

label_0x3dced4: ;
    if (!((0 + 1) & 1)) goto label_0x3dcee4;
    goto label_0x3dcf14;

label_0x3dcee4: ;
    r99 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bed6);
    if (((r99 == 0) & 1)) goto label_0x3dcf38;
    r100 = DYMsg(v8[0], @selector(bounds));
    r101 = hook_or_fn_0x02d0ac(v8[0], 0x88bed6);
    r102 = DYMsg(v8[0], @selector(setUserInteractionEnabled:), v2);
    r103 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bed6, 0, 1);
    if ((0 + 1) < r92) goto label_0x3dce60;
    r104 = DYMsg(r91, @selector(countByEnumeratingWithState:objects:count:), &local_0x310, &local_0x770, 16);
    if (r104) goto label_0x3dce5c;

label_0x3dcf5c: ;
    if (!(v8 != 0)) goto label_0x3dd0a0;
    r105 = DYCallSDK(objc_getAssociatedObject, r25, 0x88bed7);
    if (!r105) goto label_0x3dcfac;
    r106 = DYMsg(r105, @selector(setRiskNoticeText:), ((0 != 0) ? ((0 == 0) ? DYVal(@"" ) : DYVal(0)) : @""));

label_0x3dcfac: ;
    r107 = hook_or_fn_0x3dfac8(r25, r3);
    r108 = DYCallSDK(objc_getAssociatedObject, r25, 0x88bed7);
    if (!r108) goto label_0x3dd098;
    r109 = DYMsg(r108, @selector(riskNoticeText));
    r110 = DYMsg(r109, @selector(isEqualToString:), ((0 != 0) ? ((0 == 0) ? DYVal(@"" ) : DYVal(0)) : @""));
    if ((r110 & 1)) goto label_0x3dd098;
    r111 = DYMsg(r108, @selector(setRiskNoticeText:), ((0 != 0) ? ((0 == 0) ? DYVal(@"" ) : DYVal(0)) : @""));
    r112 = DYMsg(r108, @selector(followPill));
    r113 = DYMsg(r112, @selector(isHidden));
    r114 = DYMsg(r108, @selector(followPill));
    r115 = DYMsg(r114, @selector(isHidden));
    if ((r115 & 1)) goto label_0x3dd064;
    r116 = DYMsg(r108, @selector(showingFollowedFeedback));

label_0x3dd064: ;
    r117 = DYMsg(r108, @selector(lastMaxWidth));
    if (d0 <= 0.0) goto label_0x3dd084;
    r118 = DYMsg(r108, @selector(lastMaxWidth));

label_0x3dd084: ;
    r119 = DYMsg(r108, @selector(relayoutNameAndFollowWithShowFollow:followWidth:maxWidth:), v2, v3, v4);

label_0x3dd0a0: ;
    if (!v8[0]) goto label_0x3dd164;
    r120 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bee1);
    r121 = hook_or_fn_0x4509b4(r120, 0x88bee1);
    if (!(r121 & 1)) goto label_0x3dd170;
    r122 = hook_or_fn_0x3d0128(v8[0], @"AWEPlayInteractionDescriptionLabel", 0);
    if (!r122) goto label_0x3dd27c;
    r123 = hook_or_fn_0x3cd778(r122, @"attributedText", 0);
    r124 = DYMsg(objc_getClass("NSAttributedString"), @selector(class));
    r125 = DYCallSDK(objc_opt_isKindOfClass, r123, r124, 0);
    if (!(r125 & 1)) goto label_0x3dd238;
    r126 = DYMsg(r123, @selector(string));
    r127 = DYMsg(r126, @selector(length));
    if (((r127 == 0) & 1)) goto label_0x3dd238;
    r128 = DYMsg(r123, @selector(string));
    goto label_0x3dd29c;

label_0x3dd164: ;
    goto label_0x3dd474;

label_0x3dd170: ;
    if (!r120) goto label_0x3dd184;
    r129 = DYMsg(r120, @selector(removeFromSuperview));
    r130 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bee1, 0, 1);

label_0x3dd184: ;
    r131 = DYMsg(v8[0], @selector(subviews));
    r132 = DYMsg(r131, @selector(countByEnumeratingWithState:objects:count:), &local_0x8f0, &local_0x970, 16);
    if (!r132) goto label_0x3dd424;

label_0x3dd1c4: ;

label_0x3dd1c8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3dd1d8;
    r133 = DYCallSDK(objc_enumerationMutation, r131);

label_0x3dd1d8: ;
    r134 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bee2);
    if (((r134 == 0) & 1)) goto label_0x3dd21c;
    r135 = DYMsg(v8[0], @selector(bounds));
    r136 = hook_or_fn_0x02d0ac(v8[0], 0x88bee2);
    r137 = DYMsg(v8[0], @selector(setUserInteractionEnabled:), 1);
    r138 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bee2, 0, 1);
    if ((0 + 1) < r132) goto label_0x3dd1c8;
    r139 = DYMsg(r131, @selector(countByEnumeratingWithState:objects:count:), &local_0x8f0, &local_0x970, 16);
    if (r139) goto label_0x3dd1c4;
    goto label_0x3dd424;

label_0x3dd238: ;
    r140 = hook_or_fn_0x3cd778(r139, @"text");
    r141 = DYMsg(objc_getClass("NSString"), @selector(class));
    r142 = DYCallSDK(objc_opt_isKindOfClass, r140, r141);
    if (!(r142 & 1)) goto label_0x3dd284;
    r143 = DYMsg(r140, @selector(length));
    if (!r143) goto label_0x3dd284;
    goto label_0x3dd298;

label_0x3dd27c: ;
    goto label_0x3dd2a0;

label_0x3dd284: ;
    r144 = DYMsg(r139, @selector(accessibilityLabel));
    r145 = DYMsg(v8[0], @selector(subviews));
    r146 = DYMsg(r145, @selector(countByEnumeratingWithState:objects:count:), &local_0x8f0, &local_0x970, 16);
    if (!r146) goto label_0x3dd34c;

label_0x3dd2ec: ;

label_0x3dd2f0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3dd300;
    r147 = DYCallSDK(objc_enumerationMutation, r145);

label_0x3dd300: ;
    r148 = DYMsg(objc_getClass("DIInsCaptionOverlayView"), @selector(class));
    r149 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r148);
    if ((r149 & 1)) goto label_0x3dd334;
    r150 = DYMsg(v8[0], @selector(bounds));
    r151 = hook_or_fn_0x02d0ac(v8[0], r148);
    r152 = DYMsg(v8[0], @selector(setUserInteractionEnabled:), 0);
    r153 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bee2, kCFBooleanTrue, 1);
    if ((0 + 1) < r146) goto label_0x3dd2f0;
    r154 = DYMsg(r145, @selector(countByEnumeratingWithState:objects:count:), &local_0x8f0, &local_0x970, 16);
    if (r154) goto label_0x3dd2ec;
    if (r120) goto label_0x3dd3d0;
    r155 = DYMsg(DYMsg(objc_getClass("DIInsCaptionOverlayView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, d1, d2, d3));
    *&local_0x410 = /* weak */ arg0;
    r156 = DYMsg(r155, @selector(setOnToggleExpand:), &local_0x3d0);
    r157 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88bee1, r155, 1);

label_0x3dd3d0: ;
    r158 = DYMsg(r155, @selector(superview));
    if (((r158 == v8[0]) & 1)) goto label_0x3dd3f8;
    r159 = DYMsg(v8[0], @selector(addSubview:), r155);

label_0x3dd3f8: ;
    r160 = DYMsg(v8[0], @selector(setClipsToBounds:), 0);
    r161 = DYMsg(r155, @selector(setTransform:), &local_0x410);
    r162 = DYMsg(r155, @selector(updateWithText:maxWidth:), r144, v3);
    if (!r155) goto label_0x3dd470;
    r163 = DYCallSDK(objc_getAssociatedObject, r155, 0x88bed8, r144);
    goto label_0x3dd478;

label_0x3dd470: ;

label_0x3dd474: ;

label_0x3dd478: ;
    if (!r25) goto label_0x3dd4e0;
    r164 = hook_or_fn_0x45d250();
    if (!r164) goto label_0x3dd4f0;
    r165 = hook_or_fn_0x45d294(r164);
    if (!r165) goto label_0x3dd4f8;
    r166 = DYCallSDK(objc_getAssociatedObject, r25, 0x88bed7);
    r167 = DYMsg(r166, @selector(publishDateText));
    goto label_0x3dd4f8;

label_0x3dd4e0: ;
    goto label_0x3dd4fc;

label_0x3dd4f8: ;

label_0x3dd4fc: ;
    if (!0) goto label_0x3dd780;
    r168 = DYMsg(@"", @selector(length));
    if (!r168) goto label_0x3dd780;
    if (0) goto label_0x3dd62c;
    r169 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r170 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r171 = DYMsg(r169, @selector(setFont:), r170);
    r172 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r170, v3);
    r173 = DYMsg(r169, @selector(setTextColor:), r172);
    r174 = DYMsg(r169, @selector(setLineBreakMode:), 4);
    r175 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r176 = DYMsg(r175, @selector(CGColor));
    r177 = DYMsg(r169, @selector(layer));
    r178 = DYMsg(r177, @selector(setShadowColor:), r176);
    r179 = DYMsg(r169, @selector(layer));
    r180 = DYMsg(r179, @selector(setShadowOpacity:), r176);
    r181 = DYMsg(r169, @selector(layer));
    r182 = DYMsg(r181, @selector(setShadowRadius:), r176);
    r183 = DYMsg(r169, @selector(layer));
    r184 = DYMsg(r183, @selector(setShadowOffset:), r176);
    r185 = DYMsg(r155, @selector(addSubview:), r169);
    r186 = DYCallSDK(objc_setAssociatedObject, r155, 0x88bed8, r169, 1);

label_0x3dd62c: ;
    r187 = DYMsg(v0, @selector(setHidden:), 0);
    r188 = DYMsg(v0, @selector(setTransform:), &local_0x970);
    r189 = DYMsg(v0, @selector(font));
    r190 = DYMsg(v0, @selector(textColor));
    r191 = hook_or_fn_0x45e488(@"", r189, r190);
    r192 = DYMsg(v0, @selector(setAttributedText:), r191);
    r193 = DYMsg(r155, @selector(desiredHeight));
    r194 = DYMsg(v0, @selector(setFrame:), CGRectMake(0.0, (d10 + 3), (d8 + -8), 16));
    r195 = hook_or_fn_0x45073c(@"publishDate", &local_0x410, &local_0x3d0, &local_0x308);
    if ((d10 + 3) >= 0.5) goto label_0x3dd700;
    if ((d10 + 3) >= 0.5) goto label_0x3dd700;
    if ((0.5 + -1) < 0.005) goto label_0x3dd760;

label_0x3dd700: ;
    r196 = DYMsg(v0, @selector(bounds));
    r197 = DYCallSDK(CGRectGetWidth, r196);
    r198 = DYCallSDK(CGAffineTransformMakeScale, r197);
    r199 = DYCallSDK(CGAffineTransformMakeTranslation, r198);
    r200 = DYCallSDK(CGAffineTransformConcat, &local_0x970, &local_0x8f0);
    r201 = DYMsg(v0, @selector(setTransform:), &local_0x970);

label_0x3dd760: ;
    r202 = DYMsg(v0, @selector(setAlpha:), d0);
    r203 = DYMsg(r155, @selector(setDesiredHeight:), v2);
    goto label_0x3dd78c;

label_0x3dd780: ;
    if (!v0) goto label_0x3dd794;
    r204 = DYMsg(v0, @selector(setHidden:), 1);

label_0x3dd78c: ;
    goto label_0x3dd798;

label_0x3dd794: ;

label_0x3dd798: ;
    r205 = DYCallSDK(objc_getAssociatedObject, v8, 0x88bed9);
    r206 = hook_or_fn_0x4509b4(r205, 0x88bed9);
    if (!(r206 & 1)) goto label_0x3ddadc;
    if (!r205) goto label_0x3dd7e0;
    r207 = DYMsg(arg0, @selector(removeArrangedSubview:), r205);
    r208 = DYMsg(r205, @selector(removeFromSuperview));
    r209 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bed9, 0, 1);

label_0x3dd7e0: ;
    r210 = hook_or_fn_0x009b9c();
    r211 = DYMsg(arg0, @selector(arrangedSubviews));
    r212 = DYMsg(r211, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x6d8, 16);
    if (!r212) goto label_0x3dd8d4;

label_0x3dd834: ;

label_0x3dd838: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3dd848;
    r213 = DYCallSDK(objc_enumerationMutation, r211);

label_0x3dd848: ;
    if (v8[0] == v9) goto label_0x3dd8b8;
    r214 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bed6);
    if (!(r214 == 0)) goto label_0x3dd8b8;
    r215 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bed4);
    if (!(r215 == 0)) goto label_0x3dd8b8;
    r216 = hook_or_fn_0x02d268(v8[0], 0x88bed4);
    if (d0 <= d11) goto label_0x3dd8b8;
    r217 = DYMsg(arg0, @selector(bounds));
    r218 = hook_or_fn_0x02d0ac(v8[0], 0x88bed4);
    if ((0 + 1) < r212) goto label_0x3dd838;
    r219 = DYMsg(r211, @selector(countByEnumeratingWithState:objects:count:), &local_0x260, &local_0x6d8, 16);
    if (r219) goto label_0x3dd834;

label_0x3dd8d4: ;
    if (((r16 == 0) & 1)) goto label_0x3ddb90;
    r220 = DYMsg(r16, @selector(subviews));
    r221 = DYMsg(r220, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x658, 16);
    if (!r221) goto label_0x3ddad4;

label_0x3dd944: ;

label_0x3dd948: ;
    if ((*DYVal(v8)) == (*DYVal(r221))) goto label_0x3dd958;
    r222 = DYCallSDK(objc_enumerationMutation, r220);

label_0x3dd958: ;
    if (!DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView")) goto label_0x3dd974;
    r223 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView"));
    if ((r223 & 1)) goto label_0x3dd994;
    goto label_0x3ddaac;
    r224 = DYMsg(v8[0], @selector(class));
    r225 = DYCallSDK(NSStringFromClass, r224, DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView"));
    r226 = DYMsg(r225, @selector(containsString:), @"ProgressContainer");
    if (!r226) goto label_0x3ddaac;
    r227 = DYMsg(v8[0], @selector(isHidden));
    if ((r227 & 1)) goto label_0x3ddaac;
    r228 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d14) goto label_0x3ddaac;
    r229 = DYMsg(v8[0], @selector(subviews));
    r230 = DYMsg(r229, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x5d8, 16);
    if (!r230) goto label_0x3dda68;

label_0x3dd9dc: ;

label_0x3dd9e0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3dd9f0;
    r231 = DYCallSDK(objc_enumerationMutation, r229);

label_0x3dd9f0: ;
    if (!DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider")) goto label_0x3dda08;
    r232 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"));
    if ((r232 & 1)) goto label_0x3dda28;
    r233 = DYMsg(v8[0], @selector(class));
    r234 = DYCallSDK(NSStringFromClass, r233, DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"));
    r235 = DYMsg(r234, @selector(containsString:), @"ProgressSlider");
    if (!r235) goto label_0x3dda4c;
    r236 = DYMsg(v8[0], @selector(isHidden));
    if ((r236 & 1)) goto label_0x3dda4c;
    r237 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d14) goto label_0x3dda4c;
    r238 = DYMsg(v8[0], @selector(bounds));
    r239 = DYCallSDK(CGRectGetWidth, r238, DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"), @"ProgressSlider");
    if (d0 > d11) goto label_0x3dda74;
    if ((0 + 1) < r230) goto label_0x3dd9e0;
    r240 = DYMsg(r229, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, &local_0x5d8, 16);
    if (r240) goto label_0x3dd9dc;
    goto label_0x3ddaa8;
    if (!0) goto label_0x3ddaa8;
    r241 = DYMsg(0, @selector(bounds));
    r242 = DYMsg(0, @selector(convertRect:toView:), r16, &local_0x5d8);
    r243 = DYCallSDK(CGRectGetMinY, r242, DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"), r16, &local_0x5d8);
    if (d12 > 160) goto label_0x3ddb98;

label_0x3ddaac: ;
    if ((0 + 1) < r221) goto label_0x3dd948;
    r244 = DYMsg(r220, @selector(countByEnumeratingWithState:objects:count:), &local_0x220, &local_0x658, 16);
    if (r244) goto label_0x3dd944;

label_0x3ddad4: ;
    goto label_0x3ddb9c;

label_0x3ddadc: ;
    if (!DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView")) goto label_0x3de7c4;
    r245 = hook_or_fn_0x3cd778(r3, @"model");
    if (r245) goto label_0x3ddb1c;
    r246 = hook_or_fn_0x3cd778(r3, @"awemeModel");
    if (!r246) goto label_0x3de7a0;
    r247 = DYCallSDK(NSSelectorFromString, @"createTime", @"awemeModel");
    r248 = DYCallSDK(objc_opt_respondsToSelector, r246, r247);
    if (!(r248 & 1)) goto label_0x3de840;
    r249 = DYMsg(r246, @selector(methodSignatureForSelector:), r247);
    if (!r249) goto label_0x3de548;
    r250 = DYMsg(r249, @selector(methodReturnType));
    if (!r250) goto label_0x3de548;
    if ((*DYVal(r250)) != 64) goto label_0x3de7d0;
    r251 = DYMsg(r246, r247, r247);
    r252 = DYCallSDK(objc_opt_respondsToSelector, r251, @selector(longLongValue), r247);
    if (!(r252 & 1)) goto label_0x3de7e0;
    r253 = DYMsg(r251, @selector(longLongValue));
    goto label_0x3de7e4;

label_0x3ddb90: ;
    goto label_0x3ddba0;

label_0x3ddba0: ;
    r254 = hook_or_fn_0x3e1494(r3);
    r255 = hook_or_fn_0x3e1764(r3);
    if (!r255) goto label_0x3ddc08;
    r256 = DYMsg(r255, @selector(frame));
    r257 = DYCallSDK(CGRectGetMinY, r256);
    r258 = hook_or_fn_0x45ec48(r257);
    if (!r258) goto label_0x3ddc4c;
    r259 = hook_or_fn_0x3e1aec(r3);

label_0x3ddc4c: ;
    r260 = DYMsg(arg0, @selector(center));
    r261 = DYMsg(arg0, @selector(bounds));
    r262 = DYCallSDK(CGRectGetHeight, r261);
    if (!0) goto label_0x3ddc7c;
    r263 = DYMsg(r155, @selector(desiredHeight));

label_0x3ddc7c: ;
    if ((((0 != 0) ? 0 : (0 + 1)) & 1)) goto label_0x3ddd54;
    r264 = hook_or_fn_0x45073c(@"notice", &local_0x3d0, &local_0x308, &local_0x300);
    if (d0 > 0.5) goto label_0x3ddce8;
    goto label_0x3ddd08;

label_0x3ddce8: ;
    if ((d0 + -1) <= 0.005) goto label_0x3ddd08;
    goto label_0x3ddd2c;

label_0x3ddd08: ;
    r265 = DYCallSDK(CGAffineTransformMakeScale);
    r266 = DYCallSDK(CGAffineTransformMakeTranslation, r265);
    r267 = DYCallSDK(CGAffineTransformConcat, &local_0x8f0, &local_0x410);

label_0x3ddd2c: ;
    r268 = hook_or_fn_0x02cf4c(0, &local_0x970);
    r269 = hook_or_fn_0x02d0ac(0, &local_0x970);

label_0x3ddd54: ;
    if ((((v8[0] != 0) ? 0 : (0 + 1)) & 1)) goto label_0x3dde4c;
    if (d9 <= 0.5) goto label_0x3dde4c;
    r270 = hook_or_fn_0x45073c(@"caption", &local_0x308, &local_0x300, &local_0x1d8);
    r271 = DYMsg(v8[0], @selector(bounds));
    r272 = DYCallSDK(CGRectGetHeight, r271, &local_0x308, &local_0x300, &local_0x1d8);
    r273 = DYMsg(r155, @selector(setTransform:), &local_0x970);
    r274 = DYMsg(r155, @selector(setFrame:), CGRectMake(0.0, (d10 - d9), d2, d3));
    if ((d11 + -1) <= 0.005) goto label_0x3ddeb0;
    r275 = DYCallSDK(CGAffineTransformMakeScale, r274, &local_0x308, &local_0x970, &local_0x1d8);
    r276 = DYCallSDK(CGAffineTransformMakeTranslation, r275, &local_0x308, &local_0x970, &local_0x1d8);
    r277 = DYCallSDK(CGAffineTransformConcat, &local_0x970, &local_0x8f0, &local_0x970, &local_0x1d8);
    goto label_0x3ddeb8;

label_0x3dde4c: ;
    if (!r25) goto label_0x3dee9c;
    r278 = DYCallSDK(objc_getAssociatedObject, r25, 0x88bed7);
    if (!r278) goto label_0x3de744;
    r279 = DYMsg(r278, @selector(setTransform:), &local_0x970);
    r280 = DYMsg(r278, @selector(bounds));
    r281 = DYCallSDK(CGRectGetWidth, r280, 0x88bed7, &local_0x970);
    if (CGAffineTransformIdentity[0x20] <= 1) goto label_0x3dde90;
    r282 = DYMsg(r278, @selector(bounds));
    r283 = DYCallSDK(CGRectGetWidth, r282, 0x88bed7, &local_0x970);
    r284 = DYMsg(r278, @selector(bounds));
    r285 = DYCallSDK(CGRectGetHeight, r284, 0x88bed7, &local_0x970);
    if (CGAffineTransformIdentity[0x20] <= 1) goto label_0x3de71c;
    r286 = DYMsg(r278, @selector(bounds));
    r287 = DYCallSDK(CGRectGetHeight, r286, 0x88bed7, &local_0x970);
    goto label_0x3de724;

label_0x3ddeb8: ;
    r288 = DYCallSDK(CGAffineTransformMakeTranslation);
    r289 = DYCallSDK(CGAffineTransformConcat, &local_0x410, &local_0x970);
    r290 = DYMsg(r155, @selector(setTransform:), &local_0x970);
    r291 = DYMsg(r155, @selector(setAlpha:), d0);
    r292 = hook_or_fn_0x02d0ac(r155, &local_0x970, &local_0x970);
    r293 = DYMsg(v8[0], @selector(frame));
    r294 = DYCallSDK(CGRectGetMaxY, r293, &local_0x970, &local_0x970);
    r295 = DYMsg(arg0, @selector(arrangedSubviews));
    r296 = DYMsg(r295, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x558, 16);
    if (!r296) goto label_0x3de474;

label_0x3ddf74: ;

label_0x3ddf7c: ;
    if ((*DYVal(v8)) == (*&local_0x1a0)) goto label_0x3ddf90;
    r297 = DYCallSDK(objc_enumerationMutation, r295);

label_0x3ddf90: ;
    if (v8[0] == r25) goto label_0x3de41c;
    r298 = DYMsg(v8[0], @selector(isHidden));
    if ((r298 & 1)) goto label_0x3de418;
    r299 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d10) goto label_0x3de418;
    r300 = hook_or_fn_0x02d268(v8[0]);
    if (d0 <= d10) goto label_0x3de418;
    r301 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bed4);
    if (!r301) goto label_0x3ddfec;
    goto label_0x3de418;

label_0x3ddfec: ;
    r302 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88bed6);
    if (!(r302 == 0)) goto label_0x3de418;
    r303 = DYMsg(v8[0], @selector(frame));
    r304 = DYCallSDK(CGRectGetMinY, r303, 0x88bed6);
    r305 = DYMsg(v8[0], @selector(bounds));
    r306 = DYCallSDK(CGRectGetHeight, r305, 0x88bed6);
    if ((d13 + d0) <= d11) goto label_0x3de418;
    if (!v8[0]) goto label_0x3de414;
    r307 = DYMsg(v8[0], @selector(isHidden));
    if ((r307 & 1)) goto label_0x3de414;
    r308 = DYMsg(v8[0], @selector(alpha));
    if ((d13 + d0) <= d10) goto label_0x3de414;
    r309 = hook_or_fn_0x02d268(v8[0], 0x88bed6);
    if ((d13 + d0) <= d10) goto label_0x3de414;
    r310 = DYMsg(v8[0], @selector(bounds));
    r311 = DYCallSDK(CGRectGetHeight, r310, 0x88bed6);
    if ((d13 + d0) <= 1) goto label_0x3de414;
    r312 = DYMsg(v8[0], @selector(bounds));
    r313 = DYCallSDK(CGRectGetWidth, r312, 0x88bed6);
    if ((d13 + d0) <= 1) goto label_0x3de414;
    r314 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r315 = DYMsg(v8[0], @selector(subviews));
    r316 = DYMsg(r315, @selector(countByEnumeratingWithState:objects:count:), &local_0x410, &local_0x970, 16);
    if (!r316) goto label_0x3de0fc;

label_0x3de0c4: ;

label_0x3de0c8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x3de0d8;
    r317 = DYCallSDK(objc_enumerationMutation, r315);

label_0x3de0d8: ;
    r318 = DYMsg(r314, @selector(addObject:), v8[0]);
    if ((0 + 1) < r316) goto label_0x3de0c8;
    r319 = DYMsg(r315, @selector(countByEnumeratingWithState:objects:count:), &local_0x410, &local_0x970, 16);
    if (r319) goto label_0x3de0c4;

label_0x3de0fc: ;

label_0x3de108: ;
    r320 = DYMsg(r314, @selector(count));
    if (!r320) goto label_0x3de428;
    if ((w8 + 1) == 49) goto label_0x3de428;
    r321 = DYMsg(r314, @selector(firstObject));
    r322 = DYMsg(r314, @selector(removeObjectAtIndex:), 0);
    r323 = DYMsg(r321, @selector(isHidden));
    if ((r323 & 1)) goto label_0x3de190;
    r324 = DYMsg(r321, @selector(alpha));
    if (d0 <= d10) goto label_0x3de190;
    r325 = hook_or_fn_0x02d268(r321, 0);
    if (d0 <= d10) goto label_0x3de190;
    r326 = DYMsg(r321, @selector(bounds));
    r327 = DYCallSDK(CGRectGetHeight, r326, 0);
    if (d0 <= 1) goto label_0x3de190;
    r328 = DYMsg(r321, @selector(bounds));
    r329 = DYCallSDK(CGRectGetWidth, r328, 0);
    if (d0 > 1) goto label_0x3de198;

label_0x3de190: ;
    goto label_0x3de108;
    r330 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r331 = DYCallSDK(objc_opt_isKindOfClass, r321, r330);
    if (!(r331 & 1)) goto label_0x3de1d4;
    r332 = DYMsg(r321, @selector(text));
    r333 = DYMsg(r332, @selector(length));
    if (!r333) goto label_0x3de1d4;
    goto label_0x3de364;

label_0x3de1d4: ;
    r334 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r335 = DYCallSDK(objc_opt_isKindOfClass, r321, r334);
    if (!(r335 & 1)) goto label_0x3de21c;
    r336 = DYMsg(r321, @selector(image));
    if (!r336) goto label_0x3de218;
    goto label_0x3de344;

label_0x3de218: ;

label_0x3de21c: ;
    r337 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r338 = DYCallSDK(objc_opt_isKindOfClass, r321, r337);
    if ((r338 & 1)) goto label_0x3de260;
    r339 = DYMsg(r321, @selector(class));
    r340 = DYCallSDK(NSStringFromClass, r339, r337);
    r341 = DYMsg(r340, @selector(containsString:), @"MusicInfo");
    if (!(r341 & 1)) goto label_0x3de26c;

label_0x3de260: ;
    goto label_0x3de340;

label_0x3de26c: ;
    r342 = DYMsg(r321, @selector(class));
    r343 = DYCallSDK(NSStringFromClass, r342);
    r344 = DYMsg(r343, @selector(containsString:), @"Anchor");
    if (!(r344 & 1)) goto label_0x3de2a0;
    goto label_0x3de338;

label_0x3de2a0: ;
    r345 = DYMsg(r321, @selector(subviews));
    r346 = DYMsg(r345, @selector(count));
    if (!r346) goto label_0x3de2c4;
    goto label_0x3de334;

label_0x3de2c4: ;
    r347 = DYMsg(r321, @selector(backgroundColor));
    if (!r347) goto label_0x3de32c;
    r348 = DYMsg(r321, @selector(backgroundColor));
    r349 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r350 = DYMsg(r348, @selector(isEqual:), r349);
    goto label_0x3de330;

label_0x3de32c: ;

label_0x3de340: ;
    if (!(r335 & 1)) goto label_0x3de348;

label_0x3de348: ;
    if (!(r331 & 1)) goto label_0x3de35c;
    if ((0 & 1)) goto label_0x3de364;
    goto label_0x3de3a4;

label_0x3de35c: ;
    if (!0) goto label_0x3de3a4;
    r351 = DYMsg(r321, @selector(bounds));
    r352 = DYMsg(r321, @selector(convertRect:toView:), v8[0], v3);
    r353 = DYCallSDK(CGRectGetMaxY, r352, v8[0]);
    if (d1 <= d0) goto label_0x3de3a4;
    r354 = DYMsg(v8[0], @selector(bounds));
    r355 = DYCallSDK(CGRectGetHeight, r354, v8[0]);
    if (8 hi (d0 + 8)) goto label_0x3de3a4;
    r356 = DYMsg(r321, @selector(subviews));
    r357 = DYMsg(r356, @selector(countByEnumeratingWithState:objects:count:), &local_0x3d0, &local_0x8f0, 16);
    if (!r357) goto label_0x3de40c;

label_0x3de3d4: ;

label_0x3de3d8: ;
    if ((*&hook_or_fn_0x3e1428) == (*&hook_or_fn_0x3e1428)) goto label_0x3de3e8;
    r358 = DYCallSDK(objc_enumerationMutation, r356);

label_0x3de3e8: ;
    r359 = DYMsg(r314, @selector(addObject:), 1.60807e-DYVal(314)[0]);
    if ((0 + 1) < r357) goto label_0x3de3d8;
    r360 = DYMsg(r356, @selector(countByEnumeratingWithState:objects:count:), &local_0x3d0, &local_0x8f0, 16);
    if (r360) goto label_0x3de3d4;
    goto label_0x3de190;

label_0x3de418: ;
    if ((0 + 1) < r296) goto label_0x3ddf7c;
    goto label_0x3de460;
    if (d1 <= 1) goto label_0x3de418;
    goto label_0x3de418;
    r361 = DYMsg(r295, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, &local_0x558, 16);
    if (r361) goto label_0x3ddf74;
    goto label_0x3de47c;

label_0x3de474: ;

label_0x3de47c: ;
    if (!(r25 != 0)) goto label_0x3de534;
    r362 = DYCallSDK(objc_getAssociatedObject, r25, 0x88bed7);
    if (!r362) goto label_0x3de550;
    r363 = DYMsg(v8[0], @selector(frame));
    r364 = DYCallSDK(CGRectGetMinY, r363, 0x88bed7);
    r365 = DYMsg(r25, @selector(frame));
    r366 = DYCallSDK(CGRectGetMinY, r365, 0x88bed7);
    r367 = DYMsg(r25, @selector(setClipsToBounds:), 0);
    r368 = DYMsg(r362, @selector(setTransform:), &local_0x970);
    r369 = DYMsg(r362, @selector(setFrame:), CGRectMake(0.0, -36, d2, 36));
    r370 = DYMsg(r362, @selector(setTransform:), &local_0x970);
    r371 = hook_or_fn_0x02d0ac(r362, 0x88bed7, &local_0x970);
    goto label_0x3de554;

label_0x3de534: ;
    r372 = DYMsg(arg0, @selector(setClipsToBounds:), 0);
    r373 = DYCallSDK(CGAffineTransformMakeTranslation, r372, 0);
    r374 = hook_or_fn_0x02cf4c(arg0, &local_0x970, 0);
    goto label_0x3dee9c;

label_0x3de548: ;
    goto label_0x3de7e8;

label_0x3de550: ;

label_0x3de554: ;
    r375 = DYMsg(r25, @selector(center));
    r376 = DYMsg(r25, @selector(bounds));
    r377 = DYCallSDK(CGRectGetHeight, r376);
    r378 = DYMsg(arg0, @selector(arrangedSubviews));
    r379 = DYMsg(r378, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x4d8, 16);
    if (!r379) goto label_0x3de6c8;

label_0x3de5c4: ;

label_0x3de5c8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3de5d8;
    r380 = DYCallSDK(objc_enumerationMutation, r378);

label_0x3de5d8: ;
    if (v8[0] == v10) goto label_0x3de6ac;
    r381 = DYMsg(v8[0], @selector(center));
    r382 = DYMsg(v8[0], @selector(bounds));
    r383 = DYCallSDK(CGRectGetHeight, r382);
    if (d0 <= d10) goto label_0x3de650;
    r384 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88beda);
    if (((r384 == 0) & 1)) goto label_0x3de6ac;
    r385 = hook_or_fn_0x02cf4c(v8[0], &local_0x970);
    goto label_0x3de6a0;

label_0x3de650: ;
    if (d11 <= d14) goto label_0x3de674;
    r386 = DYCallSDK(CGAffineTransformMakeTranslation);
    r387 = hook_or_fn_0x02cf4c(v8[0], &local_0x970);
    goto label_0x3de6a4;
    r388 = DYCallSDK(objc_getAssociatedObject, v8[0], 0x88beda, kCFBooleanTrue);
    if (((r388 == 0) & 1)) goto label_0x3de6ac;
    r389 = hook_or_fn_0x02cf4c(v8[0], &local_0x970, kCFBooleanTrue);

label_0x3de6a0: ;
    r390 = DYCallSDK(objc_setAssociatedObject, v8[0], 0x88beda, 0, 1);
    if ((0 + 1) < r379) goto label_0x3de5c8;
    r391 = DYMsg(r378, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x4d8, 16);
    if (r391) goto label_0x3de5c4;
    r392 = DYMsg(arg0, @selector(setClipsToBounds:), 0);
    r393 = DYCallSDK(CGAffineTransformMakeTranslation, r392, 0x88beda, 0, &local_0x4d8);
    r394 = hook_or_fn_0x02cf4c(arg0, &local_0x970, 0, &local_0x4d8);
    r395 = DYCallSDK(objc_getAssociatedObject, r25, 0x88bed7, 0, &local_0x4d8);
    r396 = hook_or_fn_0x3cd184(r3, 0x88bed7, 0, &local_0x4d8);
    r397 = hook_or_fn_0x449268(r3, r396, r395, &local_0x4d8);
    goto label_0x3dee9c;

label_0x3de71c: ;
    r398 = DYMsg(r362, @selector(setTransform:), &local_0x970);
    r399 = hook_or_fn_0x02d0ac(r362, &local_0x970);

label_0x3de744: ;
    r400 = DYMsg(r25, @selector(frame));
    r401 = DYCallSDK(CGRectGetMaxY, r400);
    r402 = DYMsg(arg0, @selector(setClipsToBounds:), 0);
    r403 = DYCallSDK(CGAffineTransformMakeTranslation, r402, 0);
    r404 = hook_or_fn_0x02cf4c(arg0, &local_0x970, 0);
    r405 = hook_or_fn_0x3cd184(r3, &local_0x970, 0);
    r406 = hook_or_fn_0x449268(r3, r405, r362);
    goto label_0x3dee9c;

label_0x3de7a0: ;
    r407 = hook_or_fn_0x3cd778(r3, @"currentAwemeModel");
    if (r407) goto label_0x3ddb24;

label_0x3de7c4: ;
    goto label_0x3dea50;
    r408 = DYMsg(r407, r396, v2);
    goto label_0x3de7e8;

label_0x3de7e0: ;
    goto label_0x3de844;

label_0x3de7f0: ;
    r409 = DYCallSDK(dispatch_once, 0x88f6d8, __global_block_0x3e26ac);
    goto label_0x3dc578;
    goto label_0x3de828;
    goto label_0x3de828;
    goto label_0x3de814;

label_0x3de814: ;
    goto label_0x3deefc;
    if (w1 != 1) goto label_0x3deefc;
    r410 = DYCallSDK(objc_begin_catch, &local_0x410);
    r411 = DYCallSDK(objc_end_catch, r410);

label_0x3de840: ;
    r412 = hook_or_fn_0x3cd778(r407, @"ipAttribution");
    if (!r412) goto label_0x3de86c;
    goto label_0x3de888;
    r413 = hook_or_fn_0x3cd778(r407, @"ipLocation");
    r414 = DYMsg(objc_getClass("NSString"), @selector(class));
    r415 = DYCallSDK(objc_opt_isKindOfClass, r413, r414);
    if (!(r415 & 1)) goto label_0x3de8b0;
    r416 = DYMsg(r413, @selector(length));
    if (!r416) goto label_0x3de8b0;
    goto label_0x3de918;
    r417 = hook_or_fn_0x3cd778(r407, @"author");
    r418 = hook_or_fn_0x3cd778(r417, @"ipLocation");
    if (r418) goto label_0x3de8f8;
    r419 = hook_or_fn_0x3cd778(r417, @"ipAttribution");

label_0x3de8f8: ;
    if (!(r418 == 0)) goto label_0x3de910;
    r420 = DYMsg(objc_getClass("NSString"), @selector(class));
    r421 = DYCallSDK(objc_opt_isKindOfClass, r419, r420);
    if (!(r421 & 1)) goto label_0x3de938;
    goto label_0x3de940;

label_0x3de938: ;

label_0x3de940: ;
    r422 = hook_or_fn_0x3cd778(r407, @"cityCode");
    if (!r422) goto label_0x3de96c;
    goto label_0x3de98c;

label_0x3de96c: ;
    r423 = hook_or_fn_0x3cd778(r407, @"city");
    r424 = DYMsg(objc_getClass("NSString"), @selector(class));
    r425 = DYCallSDK(objc_opt_isKindOfClass, r423, r424);
    if (!(r425 & 1)) goto label_0x3de9b0;
    goto label_0x3de9dc;

label_0x3de9b0: ;
    r426 = DYCallSDK(objc_opt_respondsToSelector, r423, @selector(stringValue));
    if (!(r426 & 1)) goto label_0x3de9d8;
    r427 = DYMsg(r423, @selector(stringValue));
    goto label_0x3de9dc;

label_0x3de9d8: ;

label_0x3de9dc: ;
    r428 = hook_or_fn_0x3cd778(r407, @"region");
    r429 = DYMsg(objc_getClass("NSString"), @selector(class));
    r430 = DYCallSDK(objc_opt_isKindOfClass, r428, r429);
    if (!(r430 & 1)) goto label_0x3dea18;
    goto label_0x3dea1c;

label_0x3dea18: ;
    r431 = hook_or_fn_0x45d314(0, @"", 0, 0);

label_0x3dea50: ;
    r432 = DYMsg(v0, @selector(length));
    if (!r432) goto label_0x3dedd0;
    if (r205) goto label_0x3ded00;
    r433 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, 18));
    r434 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r435 = DYMsg(r433, @selector(setBackgroundColor:), r434);
    r436 = DYMsg(r433, @selector(setUserInteractionEnabled:), 0);
    r437 = DYMsg(r433, @selector(heightAnchor));
    r438 = DYMsg(r437, @selector(constraintEqualToConstant:), 0);
    r439 = DYMsg(r438, @selector(setActive:), 1);
    r440 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r441 = DYMsg(r440, @selector(setTag:), 0x2289);
    r442 = DYMsg(r440, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r443 = DYMsg((r388 == 0)[0xc20], @selector(systemFontOfSize:weight:), 0, v3);
    r444 = DYMsg(r440, @selector(setFont:), r443);
    r445 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r443, v3);
    r446 = DYMsg(r440, @selector(setTextColor:), r445);
    r447 = DYMsg(r440, @selector(setLineBreakMode:), 4);
    r448 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r449 = DYMsg(r448, @selector(CGColor));
    r450 = DYMsg(r440, @selector(layer));
    r451 = DYMsg(r450, @selector(setShadowColor:), r449);
    r452 = DYMsg(r440, @selector(layer));
    r453 = DYMsg(r452, @selector(setShadowOpacity:), r449);
    r454 = DYMsg(r440, @selector(layer));
    r455 = DYMsg(r454, @selector(setShadowRadius:), r449);
    r456 = DYMsg(r440, @selector(layer));
    r457 = DYMsg(r456, @selector(setShadowOffset:), r449);
    r458 = DYMsg(r433, @selector(addSubview:), r440);
    r459 = DYMsg(r440, @selector(leadingAnchor));
    r460 = DYMsg(r433, @selector(leadingAnchor));
    r461 = DYMsg(r459, @selector(constraintEqualToAnchor:constant:), r460, v3);
    r462 = DYMsg(r440, @selector(trailingAnchor));
    r463 = DYMsg(r433, @selector(trailingAnchor));
    r464 = DYMsg(r462, @selector(constraintEqualToAnchor:constant:), r463, v3);
    r465 = DYMsg(r440, @selector(centerYAnchor));
    r466 = DYMsg(r433, @selector(centerYAnchor));
    r467 = DYMsg(r465, @selector(constraintEqualToAnchor:), r466);
    r468 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x758, 3);
    r469 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r468);
    r470 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bed9, r433, 1);

label_0x3ded00: ;
    r471 = DYMsg(v0, @selector(viewWithTag:), 0x2289);
    r472 = DYMsg(objc_getClass("UILabel"), @selector(class));
    r473 = DYCallSDK(objc_opt_isKindOfClass, r471, r472, 0x2289);
    if (!(r473 & 1)) goto label_0x3dee50;
    r474 = DYMsg(r471, @selector(font));
    r475 = DYMsg(r471, @selector(textColor));
    r476 = hook_or_fn_0x45e488(v0, r474, r475);
    r477 = DYMsg(r471, @selector(setAttributedText:), r476);
    r478 = hook_or_fn_0x45073c(@"publishDate", &local_0x410, &local_0x3d0, &local_0x308);
    if (d1 <= 0.5) goto label_0x3dedf0;
    if (d1 <= 0.5) goto label_0x3dedf8;
    if ((d9 + -1) <= 0.005) goto label_0x3dedf8;
    r479 = DYMsg(r471, @selector(setTransform:), &local_0x970);
    goto label_0x3dee48;

label_0x3dedd0: ;
    if (!v0) goto label_0x3deeec;
    r480 = DYMsg(arg0, @selector(removeArrangedSubview:), v0);
    r481 = DYMsg(v0, @selector(removeFromSuperview));
    r482 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bed9, 0, 1);
    goto label_0x3dee94;

label_0x3dedf0: ;
    r483 = DYMsg(r471, @selector(bounds));
    r484 = DYCallSDK(CGRectGetWidth, r483);
    r485 = DYCallSDK(CGAffineTransformMakeScale, r484);
    r486 = DYCallSDK(CGAffineTransformMakeTranslation, r485);
    r487 = DYCallSDK(CGAffineTransformConcat, &local_0x970, &local_0x8f0);
    r488 = DYMsg(r471, @selector(setTransform:), &local_0x970);

label_0x3dee48: ;
    r489 = DYMsg(r471, @selector(setAlpha:), d0);

label_0x3dee50: ;
    r490 = DYMsg(v0, @selector(setHidden:), 0);
    r491 = DYMsg(arg0, @selector(arrangedSubviews));
    r492 = DYMsg(r491, @selector(indexOfObjectIdenticalTo:), v0);
    if (!(r492 == 9223372036854775807)) goto label_0x3dee90;
    r493 = DYMsg(arg0, @selector(addArrangedSubview:), v0);

label_0x3dee94: ;

label_0x3dee98: ;
    r494 = hook_or_fn_0x4cf90c();
    if (stack_chk_guard != v8) goto label_0x3deef4;
    return arg0;

label_0x3deeec: ;
    goto label_0x3dee98;

label_0x3deef4: ;
    r495 = __Unwind_Resume(v0);

label_0x3dc578: ;
label_0x3dc5fc: ;
label_0x3dc640: ;
label_0x3dc64c: ;
label_0x3dc67c: ;
label_0x3dc6ec: ;
label_0x3dc878: ;
label_0x3dc8a8: ;
label_0x3dc9d4: ;
label_0x3dc9e4: ;
label_0x3dc9f0: ;
label_0x3dca2c: ;
label_0x3dca44: ;
label_0x3dca9c: ;
label_0x3dcb04: ;
label_0x3dcb18: ;
label_0x3dcb1c: ;
label_0x3dcb20: ;
label_0x3dcbbc: ;
label_0x3dcbd4: ;
label_0x3dcc10: ;
label_0x3dcd70: ;
label_0x3dcdbc: ;
label_0x3dcddc: ;
label_0x3dceb4: ;
label_0x3dcf14: ;
label_0x3dcf38: ;
label_0x3dd098: ;
label_0x3dd21c: ;
label_0x3dd298: ;
label_0x3dd29c: ;
label_0x3dd2a0: ;
label_0x3dd334: ;
label_0x3dd34c: ;
label_0x3dd424: ;
label_0x3dd4f0: ;
label_0x3dd8b8: ;
label_0x3dd974: ;
label_0x3dd994: ;
label_0x3dda08: ;
label_0x3dda28: ;
label_0x3dda4c: ;
label_0x3dda68: ;
label_0x3dda74: ;
label_0x3ddaa8: ;
label_0x3ddb1c: ;
label_0x3ddb24: ;
label_0x3ddb98: ;
label_0x3ddb9c: ;
label_0x3ddc08: ;
label_0x3dde90: ;
label_0x3ddeb0: ;
label_0x3de198: ;
label_0x3de330: ;
label_0x3de334: ;
label_0x3de338: ;
label_0x3de344: ;
label_0x3de364: ;
label_0x3de3a4: ;
label_0x3de40c: ;
label_0x3de414: ;
label_0x3de41c: ;
label_0x3de428: ;
label_0x3de460: ;
label_0x3de674: ;
label_0x3de6a4: ;
label_0x3de6ac: ;
label_0x3de6c8: ;
label_0x3de724: ;
label_0x3de7d0: ;
label_0x3de7e4: ;
label_0x3de7e8: ;
label_0x3de828: ;
label_0x3de844: ;
label_0x3de86c: ;
label_0x3de888: ;
label_0x3de8b0: ;
label_0x3de910: ;
label_0x3de918: ;
label_0x3de98c: ;
label_0x3dea1c: ;
label_0x3dedf8: ;
label_0x3dee90: ;
label_0x3dee9c: ;
label_0x3deec0: ;
label_0x3deec4: ;
label_0x3deec8: ;
label_0x3deed4: ;
label_0x3deefc: ;
    return (DYVal)DYVal();
}

// [0x3def00..0x3dfac8] // Keys: DYInsDYskinHomeRailEnabled, DYInsDYskinHomeRailVerticalOffset | Refs: AWEDPlayerProgressContainerView, AWEFeedProgressSlider, DIInsMoreRowView, DIInsRepostRowView
DYVal hook_or_fn_0x3def00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97;
    DYVal r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113;
    DYVal r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128, r129;
    DYVal r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144, r145;
    DYVal r146, r147, r148, r149, r150, r151, r152, r153, tmp69;
    DYVal local_0x100, local_0x148, local_0x150, local_0x158, local_0x168, local_0x170, local_0x178, local_0x180, local_0x1b0, local_0x1e0, local_0x210, local_0x290;
    DYVal local_0x310, local_0x70, local_0xb0, local_0xf8;
    DYVal stack_chk_guard, v0, v2, v30, v8;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x3e260c(arg0, arg1, v30, arg3);
    r2 = hook_or_fn_0x4509b4(r1, arg1, v30, arg3);
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bede, v30, arg3);
    r4 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bedf, v30, arg3);
    if (!(r2 & 1)) goto label_0x3df0b8;
    r5 = DYMsg(arg0, @selector(arrangedSubviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x310, 16);
    if (!r6) goto label_0x3df184;

label_0x3defa8: ;

label_0x3defb0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x3defc0;
    r7 = DYCallSDK(objc_enumerationMutation, r5);

label_0x3defc0: ;
    if (v8[0] == r3) goto label_0x3df098;
    r8 = hook_or_fn_0x3db52c(v8[0], &local_0xf8);
    if (r8 > 3) goto label_0x3df094;
    return ((0x3df014 + (DYVal(0x5c2391)[r8] << 2)))(v8[0], &local_0xf8);
    goto label_0x3df030;

label_0x3df030: ;
    goto label_0x3df088;

label_0x3df088: ;
    if ((0 + 1) < r6) goto label_0x3defb0;
    r9 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x310, 16);
    if (r9) goto label_0x3defa8;
    goto label_0x3df188;

label_0x3df0b8: ;
    if (!r3) goto label_0x3df0d0;
    r10 = DYMsg((0 + 1), @selector(removeArrangedSubview:), r3);
    r11 = DYMsg(r3, @selector(removeFromSuperview));
    r12 = DYCallSDK(objc_setAssociatedObject, (0 + 1), 0x88bede, 0, 1);

label_0x3df0d0: ;
    if (!r4) goto label_0x3df0e8;
    r13 = DYMsg((0 + 1), @selector(removeArrangedSubview:), r4);
    r14 = DYMsg(r4, @selector(removeFromSuperview));
    r15 = DYCallSDK(objc_setAssociatedObject, (0 + 1), 0x88bedf, 0, 1);

label_0x3df0e8: ;
    r16 = DYMsg((0 + 1), @selector(spacing));
    if (d0 == 0.0) goto label_0x3df100;
    r17 = DYMsg((0 + 1), @selector(setSpacing:), v2);

label_0x3df100: ;
    r18 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r19 = DYMsg(r18, @selector(boolForKey:), @"DYInsDYskinHomeRailEnabled");
    if ((r19 & 1)) goto label_0x3df2b4;
    r20 = hook_or_fn_0x44d008(r18, @"DYInsDYskinHomeRailEnabled");
    r21 = hook_or_fn_0x44d038(r20, @"DYInsDYskinHomeRailEnabled");
    r22 = hook_or_fn_0x44d098(r21, @"DYInsDYskinHomeRailEnabled");
    r23 = hook_or_fn_0x44d068(r22, @"DYInsDYskinHomeRailEnabled");
    if (d0 <= 0.5) goto label_0x3df264;
    if ((d11 + -1) <= 0.005) goto label_0x3df264;
    goto label_0x3df2a4;
    r24 = hook_or_fn_0x45efe8(r18, &local_0x1e0, @"DYInsDYskinHomeRailEnabled");
    if ((r24 & 1)) goto label_0x3df23c;
    if (!0) goto label_0x3df23c;
    if (r3) goto label_0x3df1cc;
    r25 = DYMsg(DYMsg(objc_getClass("DIInsRepostRowView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 80, 64));
    r26 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bede, r25, 1);

label_0x3df1cc: ;
    r27 = DYMsg(r25, @selector(setNativeShareButton:), 0);
    r28 = hook_or_fn_0x3cd184(arg1, 0);
    r29 = DYMsg(r25, @selector(syncForItemID:interactionVC:), r28, arg1);
    if (!((0 == 0) ? DYVal(0 ) : DYVal(0))) goto label_0x3df234;
    r30 = DYMsg(arg0, @selector(arrangedSubviews));
    r31 = DYMsg(r30, @selector(indexOfObjectIdenticalTo:), ((0 == 0) ? DYVal(0 ) : DYVal(0)));
    if (r31 != 9223372036854775807) goto label_0x3df408;

label_0x3df234: ;
    goto label_0x3df40c;

label_0x3df23c: ;
    if (!r25) goto label_0x3df4c8;
    r32 = DYMsg(arg0, @selector(removeArrangedSubview:), r25);
    r33 = DYMsg(r25, @selector(removeFromSuperview));
    r34 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bede, 0, 1);
    goto label_0x3df4c4;

label_0x3df264: ;
    r35 = DYMsg(arg0, @selector(setClipsToBounds:), 0);
    r36 = DYMsg(arg0, @selector(bounds));
    r37 = DYCallSDK(CGRectGetWidth, r36, 0);
    r38 = DYMsg(arg0, @selector(bounds));
    r39 = DYCallSDK(CGRectGetHeight, r38, 0);
    r40 = DYCallSDK(CGAffineTransformMakeScale, r39, 0);
    r41 = DYCallSDK(CGAffineTransformMakeTranslation, r40, 0);
    r42 = DYCallSDK(CGAffineTransformConcat, &local_0x1b0, &local_0x180, 0);

label_0x3df2a4: ;
    r43 = hook_or_fn_0x02cf4c(arg0);
    r44 = hook_or_fn_0x3e262c(arg0);

label_0x3df2b4: ;
    r45 = hook_or_fn_0x3d0128(arg0, @"AWEPlayInteractionUserProfileContainerView", 0);
    if (!r45) goto label_0x3df3fc;
    r46 = hook_or_fn_0x45073c(@"avatar", &local_0x178, &local_0x170, &local_0x168);
    if (d0 > 0.5) goto label_0x3df318;
    goto label_0x3df334;

label_0x3df318: ;
    if ((d0 + -1) <= 0.005) goto label_0x3df334;
    goto label_0x3df34c;

label_0x3df334: ;
    r47 = DYCallSDK(CGAffineTransformMakeScale);
    r48 = DYCallSDK(CGAffineTransformMakeTranslation, r47);
    r49 = DYCallSDK(CGAffineTransformConcat, &local_0x1b0, &local_0x180);

label_0x3df34c: ;
    r50 = hook_or_fn_0x02cf4c(r45, &local_0x1e0);
    r51 = hook_or_fn_0x02cdb8(r45, &local_0x1e0);
    r52 = hook_or_fn_0x3d0128(r45, @"AWEPlayInteractionFollowPromptView", 0);
    if (!r52) goto label_0x3df3f8;
    r53 = hook_or_fn_0x45073c(@"follow", &local_0x158, &local_0x150, &local_0x148);
    if (d0 > 0.5) goto label_0x3df3b4;
    goto label_0x3df3d0;

label_0x3df3b4: ;
    if ((d0 + -1) <= 0.005) goto label_0x3df3d0;
    goto label_0x3df3e8;

label_0x3df3d0: ;
    r54 = DYCallSDK(CGAffineTransformMakeScale);
    r55 = DYCallSDK(CGAffineTransformMakeTranslation, r54);
    r56 = DYCallSDK(CGAffineTransformConcat, &local_0x1b0, &local_0x180);

label_0x3df3e8: ;
    r57 = hook_or_fn_0x02cf4c(r52, &local_0x1e0);
    r58 = hook_or_fn_0x02cdb8(r52, &local_0x1e0);

label_0x3df3fc: ;
    r59 = hook_or_fn_0x3cc2a8(arg0);
    goto label_0x3dfa9c;

label_0x3df408: ;

label_0x3df40c: ;
    r60 = DYMsg(arg0, @selector(arrangedSubviews));
    r61 = DYMsg(r60, @selector(indexOfObjectIdenticalTo:), 0);
    if (r61 != 9223372036854775807) goto label_0x3df454;
    r62 = DYMsg(arg0, @selector(arrangedSubviews));
    r63 = DYMsg(r62, @selector(count));
    goto label_0x3df4bc;

label_0x3df454: ;
    if (r62 == (r31 + 1)) goto label_0x3df4c4;
    r64 = DYMsg(arg0, @selector(removeArrangedSubview:), 0);
    if (!r52) goto label_0x3df48c;
    r65 = DYMsg(arg0, @selector(arrangedSubviews));
    r66 = DYMsg(r65, @selector(indexOfObjectIdenticalTo:), r52);
    goto label_0x3df490;

label_0x3df48c: ;

label_0x3df490: ;
    r67 = DYMsg(arg0, @selector(arrangedSubviews));
    r68 = DYMsg(r67, @selector(count));
    tmp69 = ((9223372036854775807 == 9223372036854775807) ? 0 : (((9223372036854775807 + 1) >= r68) ? r68 : (9223372036854775807 + 1)));
    r70 = DYMsg(arg0, @selector(insertArrangedSubview:atIndex:), 0, tmp69);

label_0x3df4c8: ;
    if (!0) goto label_0x3df568;
    if (!v8[0]) goto label_0x3df568;
    r71 = DYMsg(arg0, @selector(arrangedSubviews));
    r72 = DYMsg(r71, @selector(indexOfObjectIdenticalTo:), 0);
    r73 = DYMsg(arg0, @selector(arrangedSubviews));
    r74 = DYMsg(r73, @selector(indexOfObjectIdenticalTo:), v8[0]);
    if (r72 <= 9223372036854775807) goto label_0x3df568;
    r75 = DYMsg(arg0, @selector(removeArrangedSubview:), 0);
    r76 = DYMsg(arg0, @selector(arrangedSubviews));
    r77 = DYMsg(r76, @selector(indexOfObjectIdenticalTo:), v8[0]);
    if (r77 == 9223372036854775807) goto label_0x3df568;
    r78 = DYMsg(arg0, @selector(insertArrangedSubview:atIndex:), 0, r77);

label_0x3df568: ;
    r79 = hook_or_fn_0x45f060();
    if (!r79) goto label_0x3df594;
    if (!r4) goto label_0x3df630;
    r80 = DYMsg(arg0, @selector(removeArrangedSubview:), r4);
    r81 = DYMsg(r4, @selector(removeFromSuperview));
    r82 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bedf, 0, 1);
    goto label_0x3df630;

label_0x3df594: ;
    if (0) goto label_0x3df5c0;
    r83 = DYMsg(DYMsg(objc_getClass("DIInsMoreRowView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 80, 34));
    r84 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bedf, r83, 1);

label_0x3df5c0: ;
    r85 = DYMsg(r83, @selector(setInteractionVC:), arg1);
    r86 = DYMsg(r83, @selector(syncMusicModeForVC:), arg1);
    r87 = DYMsg(arg0, @selector(arrangedSubviews));
    r88 = DYMsg(r87, @selector(indexOfObjectIdenticalTo:), r83);
    if (r88 == 9223372036854775807) goto label_0x3df628;
    r89 = DYMsg(arg0, @selector(arrangedSubviews));
    r90 = DYMsg(r89, @selector(count));
    if ((r88 + 1) == r90) goto label_0x3df630;
    r91 = DYMsg(arg0, @selector(removeArrangedSubview:), r83);
    r92 = DYMsg(arg0, @selector(addArrangedSubview:), r83);

label_0x3df630: ;
    r93 = hook_or_fn_0x3cc2a8(arg0);
    r94 = hook_or_fn_0x44dc74(r93);
    r95 = DYMsg(arg0, @selector(spacing));
    if (d0 <= 0.1) goto label_0x3df670;
    r96 = DYMsg(arg0, @selector(setSpacing:), v2);
    r97 = DYMsg(arg0, @selector(setNeedsLayout));
    r98 = DYMsg(arg0, @selector(layoutIfNeeded));

label_0x3df670: ;
    r99 = DYMsg(arg0, @selector(setClipsToBounds:), 0);
    r100 = DYMsg(arg1, @selector(viewIfLoaded));
    if (!r100) goto label_0x3df8ac;
    r101 = DYMsg(r100, @selector(bounds));
    r102 = DYCallSDK(CGRectGetHeight, r101, 0);
    r103 = DYMsg(r100, @selector(subviews));
    r104 = DYMsg(r103, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x290, 16);
    if (!r104) goto label_0x3df8bc;

label_0x3df700: ;

label_0x3df708: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3df718;
    r105 = DYCallSDK(objc_enumerationMutation, r103);

label_0x3df718: ;
    if (!DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView")) goto label_0x3df734;
    r106 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEDPlayerProgressContainerView"));
    if ((r106 & 1)) goto label_0x3df75c;
    goto label_0x3df880;

label_0x3df734: ;
    r107 = DYMsg(v0, @selector(class));
    r108 = DYCallSDK(NSStringFromClass, r107);
    r109 = DYMsg(r108, @selector(containsString:), @"ProgressContainer");
    if (!r109) goto label_0x3df880;
    r110 = DYMsg(v8[0], @selector(isHidden));
    if ((r110 & 1)) goto label_0x3df880;
    r111 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d12) goto label_0x3df880;
    r112 = DYMsg(v8[0], @selector(subviews));
    r113 = DYMsg(r112, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x210, 16);
    if (!r113) goto label_0x3df824;

label_0x3df79c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x3df7ac;
    r114 = DYCallSDK(objc_enumerationMutation, r112);

label_0x3df7ac: ;
    if (!DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider")) goto label_0x3df7c4;
    r115 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"));
    if ((r115 & 1)) goto label_0x3df7e4;
    r116 = DYMsg(v8[0], @selector(class));
    r117 = DYCallSDK(NSStringFromClass, r116, DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"));
    r118 = DYMsg(r117, @selector(containsString:), @"ProgressSlider");
    if (!r118) goto label_0x3df808;
    r119 = DYMsg(v8[0], @selector(isHidden));
    if ((r119 & 1)) goto label_0x3df808;
    r120 = DYMsg(v8[0], @selector(alpha));
    if (d0 <= d12) goto label_0x3df808;
    r121 = DYMsg(v8[0], @selector(bounds));
    r122 = DYCallSDK(CGRectGetWidth, r121, DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"), @"ProgressSlider");
    if (d0 > d10) goto label_0x3df830;
    if ((0 + 1) < r113) goto label_0x3df7a0;
    r123 = DYMsg(r112, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x210, 16);
    if (r123) goto label_0x3df79c;
    goto label_0x3df870;
    if (!0) goto label_0x3df870;
    r124 = DYMsg(0, @selector(bounds));
    r125 = DYMsg(0, @selector(convertRect:toView:), r100, &local_0x210);
    r126 = DYCallSDK(CGRectGetMinY, r125, DYCallSDK(NSClassFromString, @"AWEFeedProgressSlider"), r100, &local_0x210);
    if (d9 > 160) goto label_0x3df8c4;
    goto label_0x3df878;

label_0x3df870: ;
    if ((0 + 1) < r104) goto label_0x3df708;
    r127 = DYMsg(r117, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x290, 16);
    if (r127) goto label_0x3df700;
    goto label_0x3df8d0;

label_0x3df8ac: ;
    goto label_0x3df8d8;

label_0x3df8bc: ;
    goto label_0x3df8d4;

label_0x3df8d0: ;
    r128 = hook_or_fn_0x3e1494(arg1);
    r129 = hook_or_fn_0x3e1764(arg1);
    if (!r129) goto label_0x3df938;
    r130 = DYMsg(r129, @selector(frame));
    r131 = DYCallSDK(CGRectGetMinY, r130);

label_0x3df938: ;
    r132 = hook_or_fn_0x45ec48();
    if (!r132) goto label_0x3df97c;
    r133 = hook_or_fn_0x3e1aec(arg1);
    r134 = DYMsg(arg0, @selector(center));
    r135 = DYMsg(arg0, @selector(bounds));
    r136 = DYCallSDK(CGRectGetHeight, r135);
    r137 = hook_or_fn_0x44d008(r136);
    r138 = hook_or_fn_0x44d038(r137);
    r139 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r140 = DYMsg(r139, @selector(boolForKey:), @"DYInsDYskinHomeRailEnabled");
    if (!r140) goto label_0x3dfa0c;
    r141 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r142 = DYMsg(r141, @selector(integerForKey:), @"DYInsDYskinHomeRailVerticalOffset");

label_0x3dfa0c: ;
    r143 = hook_or_fn_0x44d098();
    r144 = hook_or_fn_0x44d068(r143);
    r145 = DYMsg(arg0, @selector(bounds));
    r146 = DYCallSDK(CGRectGetWidth, r145);
    r147 = DYMsg(arg0, @selector(bounds));
    r148 = DYCallSDK(CGRectGetHeight, r147);
    r149 = DYCallSDK(CGAffineTransformMakeScale, r148);
    r150 = DYCallSDK(CGAffineTransformMakeTranslation, r149);
    r151 = DYCallSDK(CGAffineTransformConcat, &local_0x1b0, &local_0x180);
    r152 = hook_or_fn_0x02cf4c(arg0, &local_0x1b0);
    r153 = hook_or_fn_0x3e262c(arg0, &local_0x1b0);
    if (stack_chk_guard != &local_0x1e0) goto label_0x3dfac4;
    return arg0;

label_0x3dfac4: ;

label_0x3df094: ;
label_0x3df098: ;
label_0x3df184: ;
label_0x3df188: ;
label_0x3df3f8: ;
label_0x3df4bc: ;
label_0x3df4c4: ;
label_0x3df628: ;
label_0x3df75c: ;
label_0x3df7a0: ;
label_0x3df7c4: ;
label_0x3df7e4: ;
label_0x3df808: ;
label_0x3df824: ;
label_0x3df830: ;
label_0x3df878: ;
label_0x3df880: ;
label_0x3df8c4: ;
label_0x3df8d4: ;
label_0x3df8d8: ;
label_0x3df97c: ;
label_0x3dfa9c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIFollowPromptConfirmHelper

@implementation DIFollowPromptConfirmHelper

// [0x3d84cc..0x3d8530]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88f6e8 != -1) goto label_0x3d8520;

label_0x3d8508: ;
    return g_data_0x88f6e0;

label_0x3d8520: ;
    r1 = DYCallSDK(dispatch_once, 0x88f6e8, &local_0x8);
    goto label_0x3d8508;
    return (id)DYVal();
}

// [0x3d8554..0x3d85d8] // Keys: DYInsConfirmFollow
- (void)handleGuardTap:(id)handleGuardTap {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(handleGuardTap, @selector(superview));
    if (!r1) goto label_0x3d85bc;
    *&local_0x28 = /* weak */ r1;
    r2 = hook_or_fn_0x45e8d4(@"DYInsConfirmFollow", @"确认关注该作者？", &local_0x0);
    return;
    r3 = __Unwind_Resume(handleGuardTap, @"确认关注该作者？", &local_0x0);

label_0x3d85bc: ;
    return;
}

@end
