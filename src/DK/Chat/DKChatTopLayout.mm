// ============================================================================
//  DKChatTopLayout.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatTopLayout : NSObject
//  Layout    : Binary Class @ 0x880278 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 13 methods, 37 helper/hook funcs
//  Pref Keys : DYInsChatRemoveMenu, DYInsChatTopCenter, DYInsChatTopOnlinePosition, DYInsChatTopStreakPosition
//  Class Refs: DKChatGlassStore, DKChatStreakTips, NSHashTable, NSMapTable, NSMutableArray, NSNumber, NSValue, UICollectionView (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x024484..0x024510]
DYVal hook_or_fn_0x024484(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 0);
    r2 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), 1);
    r3 = hook_or_fn_0x4c37e0(r1, r2, arg0[0x28], arg3);
    r4 = hook_or_fn_0x4c30b8(r3, r2, arg0[0x28], arg3);
    r5 = DKSettingsAttachOnChangeBlock(r3, __global_block_0x027f20, arg0[0x28], arg3);
    return r5;
}

// [0x024510..0x024540]
DYVal hook_or_fn_0x024510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88ccc0)(arg0, arg1, arg2, arg3);
    return DYMsg(g_data_0x88cca8, @selector(addObject:), arg0);
}

// [0x024540..0x024580]
DYVal hook_or_fn_0x024540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ccc8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(naviBar));
    r3 = hook_or_fn_0x0253c8(r2, arg1, arg2, arg3);
    return r2;
}

// [0x024580..0x0245d8] // Refs: UIView
DYVal hook_or_fn_0x024580(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = (g_data_0x88ccd8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    return r2;
}

// [0x0245d8..0x024604]
DYVal hook_or_fn_0x0245d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cce0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x027a88(arg0, arg1, arg2, arg3);
}

// [0x024604..0x024630]
DYVal hook_or_fn_0x024604(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88ccf0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x0253c8(arg0, arg1, arg2, arg3);
}

// [0x024630..0x02465c]
DYVal hook_or_fn_0x024630(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88ccf8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x0253c8(arg0, arg1, arg2, arg3);
}

// [0x02465c..0x0246ac]
DYVal hook_or_fn_0x02465c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88cd00)(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x024688;
    goto label_0x0246a0;
    r2 = hook_or_fn_0x02797c(1, arg1, arg2, arg3);

label_0x0246a0: ;
    return (r2 != 0);

label_0x024688: ;
    return (DYVal)DYVal();
}

// [0x0246ac..0x024868]
DYVal hook_or_fn_0x0246ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v3, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = (g_data_0x88cd08)(arg0, arg1, arg2, v30);
    r2 = hook_or_fn_0x4e4b60(arg0, arg1, arg2, v30);
    r3 = hook_or_fn_0x4e4be0(r2, arg1, arg2, v30);
    if (!(r3 & 1)) goto label_0x02473c;
    r4 = hook_or_fn_0x02797c(arg0, arg1, arg2, v30);
    if (!r4) goto label_0x024748;
    r5 = DYMsg(r4, @selector(source));
    r6 = DYMsg(r1, @selector(isDescendantOfView:), r5);
    if (!r6) goto label_0x024750;
    goto label_0x024844;
    goto label_0x024848;

label_0x024748: ;
    goto label_0x024844;

label_0x024750: ;
    r7 = DYMsg(r4, @selector(source));
    r8 = DYMsg(arg0, @selector(contentView));
    if (!r7) goto label_0x0247e0;

label_0x024798: ;
    if (r7 == arg0) goto label_0x0247e0;
    r9 = DYMsg(r7, @selector(isHidden));
    if ((r9 & 1)) goto label_0x024824;
    r10 = DYMsg(r7, @selector(alpha));
    if (d0 <= d8) goto label_0x024824;
    if (r7 == r7) goto label_0x0247c4;
    r11 = DYMsg(r7, @selector(isUserInteractionEnabled));
    if (!r11) goto label_0x024824;

label_0x0247c4: ;
    r12 = DYMsg(r7, @selector(superview));
    if (r12) goto label_0x024798;
    r13 = DYMsg(r7, @selector(isUserInteractionEnabled));
    if (!(r13 & 1)) goto label_0x02485c;
    r14 = hook_or_fn_0x027114(r7, r8);
    r15 = hook_or_fn_0x02731c(r14, r8);
    r16 = DYMsg(r8, @selector(convertPoint:toView:), r7, v3);
    r17 = DYMsg(r7, @selector(hitTest:withEvent:), arg2, v3);
    goto label_0x02482c;
    return 0;
    goto label_0x02482c;

label_0x02473c: ;
label_0x0247e0: ;
label_0x024824: ;
label_0x02482c: ;
label_0x024844: ;
label_0x024848: ;
label_0x02485c: ;
    return (DYVal)DYVal();
}

// [0x024868..0x0248b8]
DYVal hook_or_fn_0x024868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88cd18)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4e4a18(arg0, arg1, arg2, arg3);
    r3 = hook_or_fn_0x4e4be0(r2, arg1, arg2, arg3);
    return r2;
}

// [0x0248b8..0x0248f8]
DYVal hook_or_fn_0x0248b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88cd28)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x027950(r1, arg1, arg2, arg3);
    return r1;
}

// [0x0248f8..0x024938]
DYVal hook_or_fn_0x0248f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88cd38)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x027950(r1, arg1, arg2, arg3);
    return r1;
}

// [0x024938..0x024978]
DYVal hook_or_fn_0x024938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88cd48)(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x02496c;
    r2 = DYCallSDK(objc_setAssociatedObject, r1, 0x88bdcf, kCFBooleanTrue, 1);

label_0x02496c: ;
    return r1;
}

// [0x024978..0x0249b8]
DYVal hook_or_fn_0x024978(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x88cd58)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x027950(r1, arg1, arg2, arg3);
    return r1;
}

// [0x0249b8..0x0249e4]
DYVal hook_or_fn_0x0249b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cd68)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x025350(arg0, arg1, arg2, arg3);
}

// [0x0249e4..0x024a10]
DYVal hook_or_fn_0x0249e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cd78)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x025350(arg0, arg1, arg2, arg3);
}

// [0x024a10..0x024a74]
DYVal hook_or_fn_0x024a10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = (g_data_0x88cd88)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(superview));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r2, g_data_0x88ccb0, arg2, arg3);
    if (!(r3 & 1)) goto label_0x024a6c;
    return hook_or_fn_0x025350(arg0, g_data_0x88ccb0, arg2, arg3);

label_0x024a6c: ;
    return v0;
}

// [0x024a74..0x024b34] // Refs: DKChatStreakTips
DYVal hook_or_fn_0x024a74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v0, v29;
    r1 = DYMsg(arg0, @selector(isAnimationPlaying));
    return (g_data_0x88cd98)(arg0, arg1, arg2, arg3);
    if (arg2 == r1) goto label_0x024b2c;
    r2 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdd0, 0, 1);
    if (!arg2) goto label_0x024b28;
    r3 = hook_or_fn_0x4e4b60(arg0, 0x88bdd0, 0, 1);
    r4 = hook_or_fn_0x4e4be0(r3, 0x88bdd0, 0, 1);
    if (!r4) goto label_0x024b28;
    r5 = DYMsg(objc_getClass("DKChatStreakTips"), @selector(new));
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdd0, r5, 1);
    *(v29 - 0x28) = /* weak */ arg0;
    r7 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, r5, 1);
    r8 = DYMsg(arg0, @selector(invalidateIntrinsicContentSize));

label_0x024b2c: ;
    return v0;

label_0x024b28: ;
    return (DYVal)DYVal();
}

// [0x024b34..0x024bb4]
DYVal hook_or_fn_0x024b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdd0, arg2, arg3);
    r2 = DYMsg(r1, @selector(ended));
    if (!(r2 & 1)) goto label_0x024b90;
    r3 = DYMsg(arg0, @selector(class));
    r4 = DYMsg(arg0, @selector(currentViewConfig));
    r5 = DYMsg(r3, @selector(intrinsicContentSizeWithConfig:), r4);
    goto label_0x024ba4;

label_0x024b90: ;
    r6 = (g_data_0x88cda0)(r4, r3);
    return r1;

label_0x024ba4: ;
    return (DYVal)DYVal();
}

// [0x024bb4..0x024bdc]
DYVal hook_or_fn_0x024bb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cdb0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x024d48(arg0, 0, arg2, arg3);
}

// [0x024bdc..0x024c04]
DYVal hook_or_fn_0x024bdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cdb8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x024d48(arg0, 0, arg2, arg3);
}

// [0x024c04..0x024c2c]
DYVal hook_or_fn_0x024c04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cdc0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x024d48(arg0, 0, arg2, arg3);
}

// [0x024c2c..0x024c78]
DYVal hook_or_fn_0x024c2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x88cdc8)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x024cd0(arg3, arg1, arg2, arg3);
    return arg3;
}

// [0x024c78..0x024ca4]
DYVal hook_or_fn_0x024c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cdd8)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x024cd0(arg0, arg1, arg2, arg3);
}

// [0x024ca4..0x024cd0]
DYVal hook_or_fn_0x024ca4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88cde0)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x024cd0(arg0, arg1, arg2, arg3);
}

// [0x024cd0..0x024d48]
DYVal hook_or_fn_0x024cd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x024d38;
    r2 = hook_or_fn_0x4e4978(r1, @"AWEIMGroupImpl.GroupZoneEntryBarView", arg2, arg3);
    if (r2) goto label_0x024d30;
    r3 = DYMsg(r1, @selector(superview));
    if (!r3) goto label_0x024d38;
    goto label_0x024d04;
    r4 = hook_or_fn_0x024d48(r3, arg0, arg2, arg3);
    return arg0;

label_0x024d04: ;
label_0x024d30: ;
label_0x024d38: ;
    return (DYVal)DYVal();
}

// [0x024d48..0x024e64] // Keys: DYInsChatRemoveMenu | Refs: DKChatGlassStore, UIView
DYVal hook_or_fn_0x024d48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    r1 = hook_or_fn_0x038560(arg1, 26, 0, 0);
    if (!r1) goto label_0x024e48;
    r2 = hook_or_fn_0x4e4b60(arg0, 26, 0, 0);
    r3 = hook_or_fn_0x4e4be0(r2, 26, 0, 0);
    if (!r3) goto label_0x024e38;
    r4 = DKPrefBool(@"DYInsChatRemoveMenu", 26, 0, 0);
    if ((r4 & 1)) goto label_0x024e38;
    r5 = hook_or_fn_0x024e64(arg0, 26, 0, 0);
    if (!(r5 & 1)) goto label_0x024e38;
    r6 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r7 = DYMsg(r6, @selector(syncing));
    if ((r7 & 1)) goto label_0x024e30;
    r8 = hook_or_fn_0x4e4c24(r7, 26, arg0, 1);
    r9 = hook_or_fn_0x501eb0(r2, 26, arg0, 1);
    r10 = DYMsg(r6, @selector(beginWithClear:style:), r8, r9);
    r11 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    r12 = DYMsg(r6, @selector(end));
    goto label_0x024e44;

label_0x024e38: ;
    r13 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(removeStoreForOwner:), arg0);
    return arg0;

label_0x024e30: ;
label_0x024e44: ;
label_0x024e48: ;
    return (DYVal)DYVal();
}

// [0x024e64..0x024eb8]
DYVal hook_or_fn_0x024e64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0;
    if (!arg0) goto label_0x024ea4;
    r1 = DYMsg(arg0, @selector(isHidden));
    if ((r1 & 1)) goto label_0x024ea4;
    r2 = DYMsg(arg0, @selector(alpha));
    if (d0 <= 0.01) goto label_0x024ea4;
    r3 = DYMsg(arg0, @selector(bounds));
    r4 = DYCallSDK(CGRectIsEmpty, r3, arg1, arg2, arg3);
    goto label_0x024ea8;

label_0x024ea4: ;
    return 0;

label_0x024ea8: ;
    return (DYVal)DYVal();
}

// [0x024eb8..0x0250d8] // Refs: UICollectionView
DYVal hook_or_fn_0x024eb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x10, local_0x110, local_0x50, local_0x90;
    DYVal stack_chk_guard, v3, v7, v8;
    r1 = DYMsg(arg0[0x20], @selector(clearBackingOfView:), arg0[0x28]);
    r2 = DYMsg(arg0[0x28], @selector(subviews));
    r3 = DYMsg(r2, @selector(copy));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (!r4) goto label_0x0250bc;

label_0x024f28: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x024f3c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x024f3c: ;
    r6 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x0250a4;
    r8 = DYMsg(arg0[0x20], @selector(clearBackingOfView:), v8[0]);
    r9 = DYMsg(v8[0], @selector(visibleCells));
    r10 = DYMsg(r9, @selector(mutableCopy));
    r11 = DYMsg(arg0[0x30], @selector(superview));
    if (r11 == v8[0]) goto label_0x024fa0;
    goto label_0x024fb8;

label_0x024fa0: ;
    r12 = DYMsg(r10, @selector(containsObject:), arg0[0x30]);
    if ((r12 & 1)) goto label_0x024fb8;
    r13 = DYMsg(r10, @selector(addObject:), arg0[0x30]);
    r14 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (!r14) goto label_0x025094;

label_0x024fc8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x024fd8;
    r15 = DYCallSDK(objc_enumerationMutation, r10);

label_0x024fd8: ;
    r16 = hook_or_fn_0x024e64(v8[0]);
    if (!r16) goto label_0x025080;
    r17 = DYMsg(arg0[0x20], @selector(clearBackingOfView:), v8[0]);
    r18 = DYMsg(v8[0], @selector(contentView));
    r19 = DYMsg(arg0[0x20], @selector(clearBackingOfView:), r18);
    r20 = DYMsg(v8[0], @selector(contentView));
    r21 = DYMsg(v8[0], @selector(contentView));
    r22 = DYMsg(r21, @selector(bounds));
    r23 = DYMsg(r20, @selector(convertRect:toView:), arg0[0x28], v3);
    r24 = DYCallSDK(CGRectGetHeight, r20, arg0[0x28]);
    r25 = DYMsg(r20, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), v8[0], r21, 0, 1, 0, v7, v8);
    if ((0 + 1) < r14) goto label_0x024fcc;
    r26 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x90, 16);
    if (r26) goto label_0x024fc8;
    if ((0 + 1) < r4) goto label_0x024f30;
    r27 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x110, 16);
    if (r27) goto label_0x024f28;
    if (stack_chk_guard != v8) goto label_0x0250d4;
    return r3;

label_0x0250d4: ;

label_0x024f30: ;
label_0x024fb8: ;
label_0x024fcc: ;
label_0x025080: ;
label_0x025094: ;
label_0x0250a4: ;
label_0x0250bc: ;
    return (DYVal)DYVal();
}

// [0x0250d8..0x0252e0]
DYVal hook_or_fn_0x0250d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x30, local_0x78;
    DYVal stack_chk_guard, v0, v29, v3, v8;
    double d0 = 0.0, d9 = 0.0;
    if (!*(arg0 + 0x28)) goto label_0x0252a8;
    r1 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x28), 0x88bdd0, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x0252a8;
    r2 = DYMsg(*(arg0 + 0x28), @selector(streakTipsLabelBackgroundView));
    r3 = DYMsg(*(arg0 + 0x28), @selector(streakTipsTextLabel));
    r4 = DYMsg(*(arg0 + 0x28), @selector(streakTipsIconImageView));

label_0x025174: ;
    if (0 == 3) goto label_0x025230;
    r5 = DYMsg((v29 - 0x88)[0], @selector(layer));
    r6 = DYMsg(r5, @selector(animationKeys));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (!r7) goto label_0x025220;

label_0x0251b8: ;

label_0x0251bc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0251cc;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x0251cc: ;
    r9 = DYMsg(r5, @selector(animationForKey:), v8[0]);
    r10 = DYMsg(r9, @selector(beginTime));
    r11 = DYMsg(r5, @selector(convertTime:toLayer:), 0, v3);
    r12 = DYMsg(r9, @selector(duration));
    if ((0 + 1) < r7) goto label_0x0251bc;
    r13 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (r13) goto label_0x0251b8;
    goto label_0x025174;

label_0x025230: ;

label_0x025238: ;
    if ((16 - 8) != -8) goto label_0x025238;
    r14 = DYCallSDK(CACurrentMediaTime, *(arg0 + 0x28));
    if ((d9 - d0) <= 0.0) goto label_0x0252a8;
    r15 = DYCallSDK(dispatch_time, 0);
    r16 = DYCallSDK(dispatch_after, r15, dispatch_main_q, &local_0x0);
    if (stack_chk_guard != &hook_or_fn_0x0252fc) goto label_0x0252bc;
    return *(arg0 + 0x28);

label_0x0252bc: ;

label_0x0252c4: ;
    if (&local_0x0 != r15) goto label_0x0252c4;
    goto label_0x0252dc;
    r17 = __Unwind_Resume(v0);

label_0x025220: ;
label_0x0252a8: ;
label_0x0252dc: ;
    return (DYVal)DYVal();
}

// [0x0252e0..0x0252fc]
DYVal hook_or_fn_0x0252e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYCallSDK(objc_copyWeak, (arg0 + 0x28), (arg1 + 0x28), arg2, arg3);
}

// [0x0252fc..0x025350]
DYVal hook_or_fn_0x0252fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x28)) goto label_0x025344;
    r1 = DYCallSDK(objc_getAssociatedObject, *(arg0 + 0x28), 0x88bdd0, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x025344;
    r2 = DYMsg(arg0[0x20], @selector(setEnded:), 1);
    r3 = DYMsg(*(arg0 + 0x28), @selector(invalidateIntrinsicContentSize));

label_0x025344: ;
    return *(arg0 + 0x28);
}

// [0x025350..0x0253c8]
DYVal hook_or_fn_0x025350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x0253b8;
    r2 = hook_or_fn_0x4e4978(r1, @"AWENavigationBar", arg2, arg3);
    if (r2) goto label_0x0253b0;
    r3 = DYMsg(r1, @selector(superview));
    if (!r3) goto label_0x0253b8;
    goto label_0x025384;

label_0x0253b0: ;
    r4 = hook_or_fn_0x0253c8(r3);
    return arg0;

label_0x025384: ;
label_0x0253b8: ;
    return (DYVal)DYVal();
}

// [0x0253c8..0x0256a0] // Refs: DKChatGlassStore, DKChatTopLayout, UIView
DYVal hook_or_fn_0x0253c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x50, local_0x8;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x02564c;
    r2 = hook_or_fn_0x4e4b60(arg0, 26, 0, 0);
    r3 = DYMsg(r2, @selector(parentViewController));
    r4 = DYCallSDK(objc_getAssociatedObject, r3, 0x88bdcd, 0, 0);
    if (r4) goto label_0x025640;
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bdcc, 0, 0);
    r6 = hook_or_fn_0x4e4be0(r2, 0x88bdcc, 0, 0);
    if (!(r6 & 1)) goto label_0x0255f8;
    r7 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r8 = DYMsg(r7, @selector(syncing));
    if ((r8 & 1)) goto label_0x025638;
    r9 = DYMsg(arg0, @selector(contentView));
    r10 = DYMsg(r9, @selector(bounds));
    r11 = DYCallSDK(CGRectIsEmpty, r10, 0x88bdcc, arg0, 1);
    if ((r11 & 1)) goto label_0x025638;
    if (r5) goto label_0x0254a8;
    r12 = DYMsg(objc_getClass("DKChatTopLayout"), @selector(new));
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdcc, r12, 1);
    r14 = DYMsg(r12, @selector(onlineDot));
    r15 = DYMsg(arg0, @selector(contentView));
    r16 = hook_or_fn_0x4e4c24(r15, 0x88bdcc, r12, 1);
    r17 = hook_or_fn_0x501eb0(r2, 0x88bdcc, r12, 1);
    r18 = DYMsg(r7, @selector(beginWithClear:style:), r16, r17);
    r19 = hook_or_fn_0x0257e8(r15, 0x88bdcc, r16, r17);
    r20 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    r21 = DYMsg(r7, @selector(end));
    r22 = hook_or_fn_0x0cc9e0(r14, 0x88bdcc, &local_0x8, r17);
    r23 = DYMsg(r12, @selector(onlineDot));
    if (r23 == r14) goto label_0x025594;
    r24 = DYMsg(r12, @selector(onlineDot));
    r25 = hook_or_fn_0x0cc9e0(r24, 0x88bdcc, &local_0x8, r17);

label_0x025594: ;
    r26 = DYMsg(arg0, @selector(bounds));
    r27 = DYCallSDK(CGRectGetHeight, r26);
    r28 = hook_or_fn_0x0256a0(r3);
    r29 = DYMsg(r3, @selector(messageListVC));
    r30 = hook_or_fn_0x4e4978(r29, @"AWEIMMessageListViewController");
    if (!r30) goto label_0x025658;
    r31 = DYMsg(r29, @selector(isViewLoaded));
    if (!r31) goto label_0x025658;
    r32 = DYMsg(r29, @selector(tableView));
    goto label_0x02565c;

label_0x0255f8: ;
    r33 = DYMsg(r12, @selector(onlineDot));
    r34 = DYMsg(r12, @selector(reset));
    r35 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bdcc, 0, 1);
    r36 = hook_or_fn_0x0cc9e0(r33, 0x88bdcc, 0, 1);
    r37 = DYMsg(r14[0xd28], @selector(removeStoreForOwner:), arg0);
    r38 = hook_or_fn_0x02bdc8(arg0, 0, arg0, 1);
    r39 = hook_or_fn_0x0256a0(r3, 0, arg0, 1);
    return arg0;

label_0x025658: ;
    r40 = hook_or_fn_0x501eb0(r2);
    r41 = hook_or_fn_0x02bdc8(arg0, 0);
    r42 = __Block_object_dispose(&local_0x50, 8);
    goto label_0x025638;
    goto label_0x025698;
    goto label_0x025698;
    r43 = __Block_object_dispose(&local_0x50, 8);
    r44 = __Unwind_Resume(r42, 8);

label_0x0254a8: ;
label_0x025638: ;
label_0x025640: ;
label_0x02564c: ;
label_0x02565c: ;
label_0x025698: ;
    return (DYVal)DYVal();
}

// [0x0256a0..0x0257e8] // Refs: NSNumber
DYVal hook_or_fn_0x0256a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x30, local_0x78;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0, @selector(isViewLoaded));
    if (!r1) goto label_0x0257b8;
    r2 = hook_or_fn_0x02766c(arg0, arg1, arg2, arg3);
    if (d8 > 0.0) goto label_0x0256f0;
    if (d9 <= 0.0) goto label_0x0257b8;
    r3 = hook_or_fn_0x0276ac(arg0, arg1, arg2, arg3);
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (!r4) goto label_0x025760;

label_0x02571c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x02572c;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x02572c: ;
    r6 = DYCallSDK(CGAffineTransformMakeTranslation);
    r7 = hook_or_fn_0x02cf4c(v8[0], &local_0x0);
    if ((0 + 1) < r4) goto label_0x025720;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x78, 16);
    if (r8) goto label_0x02571c;
    if (0.0 > 0.5) goto label_0x0257b8;
    if (d8 <= 0.0) goto label_0x025798;
    r9 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), 0.0);
    goto label_0x02579c;

label_0x025798: ;

label_0x02579c: ;
    r10 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88b920, 0, 1);
    if (d8 <= 0.0) goto label_0x0257b4;

label_0x0257b4: ;
    r11 = hook_or_fn_0x00c7a8();
    if (stack_chk_guard != v8) goto label_0x0257e4;
    return arg0;

label_0x0257e4: ;

label_0x0256f0: ;
label_0x025720: ;
label_0x025760: ;
label_0x0257b8: ;
    return (DYVal)DYVal();
}

// [0x0257e8..0x025868]
DYVal hook_or_fn_0x0257e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(layoutIfNeeded));
    r2 = DYMsg(arg0, @selector(subviews));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x02584c;

label_0x025820: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x025830;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x0257e8((*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x025824;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x025820;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x025864;
    return arg0;

label_0x025864: ;

label_0x025824: ;
label_0x025830: ;
label_0x02584c: ;
    return (DYVal)DYVal();
}

// [0x025868..0x026d58] // Keys: DYInsChatTopCenter, DYInsChatTopOnlinePosition, DYInsChatTopStreakPosition | Refs: NSMutableArray, NSNumber, NSValue
DYVal hook_or_fn_0x025868(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r193, r194, r195, r196, r197, r198, r199, r200;
    DYVal local_0x140, local_0x180, local_0x1c0, local_0x200, local_0x280, local_0x300, local_0x340, local_0x3c0, local_0x408, local_0x500, local_0x580, local_0x600;
    DYVal local_0xd0;
    DYVal stack_chk_guard, v0, v10, v12, v13, v14, v15, v17, v19, v2, v3, v30, v4, v5, v6, v7, v8, v9;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(reset));
    r2 = DYMsg(r1, @selector(allowOverflow:), arg2);
    r3 = DYMsg(arg0[0x20], @selector(allowOverflow:), arg0[0x30]);
    r4 = DYMsg(arg0[0x38], @selector(clearBackingOfView:), arg0[0x28]);
    r5 = DYMsg(r4, @selector(clearBackingOfView:), arg0[0x28]);
    r6 = DYMsg(arg0[0x28], @selector(bottomLineView));
    r7 = DYMsg(arg0[0x38], @selector(clearBackingOfView:), r6);
    r8 = hook_or_fn_0x02c590(@"DYInsChatTopCenter", v30, r6, arg3);
    if (r8 != 1) goto label_0x025af4;
    r9 = DYMsg(arg0[0x30], @selector(bounds));
    r10 = DYCallSDK(CGRectGetHeight, r9, v30, r6, arg3);
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r12 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r13 = hook_or_fn_0x026dac(v19, v30, r6, arg3);
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x600, 16);
    if (!r14) goto label_0x025ca8;

label_0x0259b8: ;

label_0x0259bc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0259cc;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x0259cc: ;
    r16 = hook_or_fn_0x4e4978(v8[0], @"AWEIMMessageListNaviBarTitleView");
    if (!r16) goto label_0x0259f0;
    goto label_0x025ad4;

label_0x0259f0: ;
    r17 = hook_or_fn_0x0270bc(v8[0]);
    if (!r17) goto label_0x025a04;
    r18 = DYMsg(r12, @selector(addObject:), v8[0]);
    goto label_0x025ad4;

label_0x025a04: ;
    r19 = hook_or_fn_0x027114(v8[0]);
    r20 = DYCallSDK(CGRectIsNull, r19);
    if ((r20 & 1)) goto label_0x025ad4;
    r21 = DYCallSDK(CGRectIsEmpty, r20);
    if ((r21 & 1)) goto label_0x025ad4;
    r22 = DYCallSDK(CGRectGetMinY, r21);
    r23 = hook_or_fn_0x0272b8(v8[0]);
    r24 = hook_or_fn_0x02731c(r23);
    r25 = DYMsg(stack_chk_guard, @selector(move:content:to:scale:carrier:), v8[0], v3, v4, v5, v6);
    r26 = hook_or_fn_0x027354(v8[0], 1, v8[0]);
    r27 = DYMsg(r11, @selector(addObject:), r26);
    r28 = DYCallSDK(CGRectGetMaxX, r26, 1, r26);
    if ((0 + 1) < r14) goto label_0x0259bc;
    r29 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x1c0, &local_0x600, 16);
    if (r29) goto label_0x0259b8;
    goto label_0x025cb4;

label_0x025af4: ;
    r30 = DYMsg(r26, @selector(bounds));
    r31 = DYCallSDK(CGRectGetHeight, r30);
    r32 = DYMsg(r13[0xbe0], @selector(array));
    r33 = DYMsg(r13[0xbe0], @selector(array));
    r34 = DYMsg(r13[0xbe0], @selector(array));
    r35 = hook_or_fn_0x026dac(v19);
    r36 = DYMsg(r13[0xbe0], @selector(array));
    r37 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x600, &local_0x408, 16);
    if (!r37) goto label_0x025de8;

label_0x025bc8: ;

label_0x025bcc: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x025bdc;
    r38 = DYCallSDK(objc_enumerationMutation, r35);

label_0x025bdc: ;
    r39 = hook_or_fn_0x4e4978(v8[0], @"AWEIMMessageListNaviBarTitleView");
    if (!r39) goto label_0x025c84;
    r40 = DYMsg(v8[0], @selector(avatarStackView));
    r41 = hook_or_fn_0x024e64(r40, @"AWEIMMessageListNaviBarTitleView");
    if (!r41) goto label_0x025c2c;
    r42 = DYMsg(v8[0], @selector(avatarStackView));
    r43 = DYMsg(r36, @selector(addObject:), r42);

label_0x025c2c: ;
    r44 = DYMsg(v8[0], @selector(titleContainerStackView));
    r45 = hook_or_fn_0x024e64(r44);
    if (!r45) goto label_0x025c7c;
    r46 = DYMsg(v8[0], @selector(titleContainerStackView));
    r47 = DYMsg(r36, @selector(addObject:), r46);
    r48 = DYMsg(v8[0], @selector(titleContainerStackView));
    goto label_0x025c88;
    r49 = DYMsg(r36, @selector(addObject:), v8[0]);
    if ((0 + 1) < r37) goto label_0x025bcc;
    r50 = DYMsg(r35, @selector(countByEnumeratingWithState:objects:count:), &local_0x600, &local_0x408, 16);
    if (r50) goto label_0x025bc8;
    goto label_0x025dec;

label_0x025ca8: ;
    r51 = DYCallSDK(CGRectGetMaxX, r46);
    r52 = DYMsg((*DYVal(v8)), @selector(reverseObjectEnumerator));
    r53 = DYMsg(r52, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x580, 16);
    if (!r53) goto label_0x02618c;

label_0x025d10: ;

label_0x025d14: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x025d24;
    r54 = DYCallSDK(objc_enumerationMutation, r52);

label_0x025d24: ;
    r55 = hook_or_fn_0x027114(v8[0], r45);
    r56 = DYCallSDK(CGRectIsEmpty, r55, r45);
    if ((r56 & 1)) goto label_0x025dcc;
    r57 = DYCallSDK(CGRectGetMinY, r56, r45);
    r58 = hook_or_fn_0x02731c(r57, r45);
    r59 = DYMsg(stack_chk_guard, @selector(move:content:to:scale:carrier:), v8[0], r45, v4, v5, v6);
    r60 = hook_or_fn_0x027354(v8[0], 1, v8[0], r45);
    r61 = DYMsg(r11, @selector(addObject:), r60);
    r62 = DYCallSDK(CGRectGetMinX, r60, 1, r60, r45);
    if ((0 + 1) < r53) goto label_0x025d14;
    r63 = DYMsg(r52, @selector(countByEnumeratingWithState:objects:count:), &local_0x180, &local_0x580, 16);
    if (r63) goto label_0x025d10;
    goto label_0x026198;

label_0x025de8: ;
    r64 = DYMsg(r63, @selector(countByEnumeratingWithState:objects:count:), &local_0x580, &local_0x408, 16);
    if (!r64) goto label_0x025f18;

label_0x025e30: ;

label_0x025e34: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x025e44;
    r65 = DYCallSDK(objc_enumerationMutation, r63);

label_0x025e44: ;
    r66 = hook_or_fn_0x027114(v8[0]);
    r67 = DYCallSDK(CGRectIsNull, r66);
    if ((r67 & 1)) goto label_0x025efc;
    r68 = DYCallSDK(CGRectIsEmpty, r67);
    if ((r68 & 1)) goto label_0x025efc;
    if (v8[0] == 0) goto label_0x025e90;
    r69 = hook_or_fn_0x0272b8(v8[0]);
    goto label_0x025ea4;
    r70 = DYCallSDK(CGRectGetWidth, r69);

label_0x025ea4: ;
    r71 = DYMsg(r32, @selector(addObject:), v8[0]);
    r72 = DYMsg(objc_getClass("NSValue"), @selector(valueWithCGRect:), v8[0]);
    r73 = DYMsg(r33, @selector(addObject:), r72);
    r74 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d11 + d9));
    r75 = DYMsg(r34, @selector(addObject:), r74);
    if ((0 + 1) < r64) goto label_0x025e34;
    r76 = DYMsg(r63, @selector(countByEnumeratingWithState:objects:count:), &local_0x580, &local_0x408, 16);
    if (r76) goto label_0x025e30;
    r77 = DYMsg(r32, @selector(count));
    r78 = DYCallSDK(CGRectGetWidth, r77, &local_0x580, &local_0x408);

label_0x025f54: ;
    r79 = DYMsg(r32, @selector(count));
    if (0 >= r79) goto label_0x025ff4;
    r80 = DYMsg(r32, @selector(objectAtIndexedSubscript:), 0);
    if (r80 != 0) goto label_0x025fcc;
    r81 = DYMsg(r34, @selector(objectAtIndexedSubscript:), 0);
    r82 = DYMsg(r81, @selector(doubleValue));
    r83 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r84 = DYMsg(r34, @selector(setObject:atIndexedSubscript:), r83, 0);

label_0x025fcc: ;
    r85 = DYMsg(r34, @selector(objectAtIndexedSubscript:), 0);
    r86 = DYMsg(r85, @selector(doubleValue));
    goto label_0x025f54;
    r87 = DYCallSDK(CGRectGetWidth, r85, 0);
    r88 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r89 = DYMsg(r34, @selector(count));
    if (0 >= r89) goto label_0x026154;
    r90 = DYMsg(r34, @selector(objectAtIndexedSubscript:), 0);
    r91 = DYMsg(r34, @selector(objectAtIndexedSubscript:), 0);
    r92 = DYMsg(r91, @selector(doubleValue));
    r93 = hook_or_fn_0x0270bc(r90, 0);
    r94 = DYCallSDK(CGRectGetMinY, r93, 0);
    r95 = DYMsg(r33, @selector(objectAtIndexedSubscript:), 0);
    r96 = DYMsg(r95, @selector(CGRectValue));
    r97 = hook_or_fn_0x02731c(r96, 0);
    r98 = DYMsg(stack_chk_guard, @selector(move:content:to:scale:carrier:), r90, r85, v4, v5, v6);
    r99 = hook_or_fn_0x027354(r90, 1, r90, r85);
    r100 = DYMsg(r88, @selector(addObject:), r99);
    goto label_0x026034;

label_0x026154: ;
    r101 = DYMsg(stack_chk_guard, @selector(setSlots:), r88);
    r102 = DYCallSDK(CGRectGetMaxY, r101, r88);
    goto label_0x026bf0;

label_0x02618c: ;
    r103 = DYMsg(stack_chk_guard, @selector(setSlots:), r11);
    if (!0) goto label_0x0261dc;
    r104 = DYMsg(0, @selector(avatarStackView));
    r105 = hook_or_fn_0x024e64(r104, r11);
    if (!r105) goto label_0x0261f0;
    r106 = DYMsg(0, @selector(avatarStackView));
    goto label_0x0261f4;

label_0x0261dc: ;
    r107 = DYCallSDK(CGRectGetMaxY);
    goto label_0x026bd4;

label_0x0261f0: ;
    r108 = DYMsg(0, @selector(mainTitleStackView));
    r109 = DYMsg(r108, @selector(arrangedSubviews));
    r110 = DYMsg(r109, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x500, 16);
    if (!r110) goto label_0x026298;

label_0x02623c: ;

label_0x026240: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x026250;
    r111 = DYCallSDK(objc_enumerationMutation, r109);

label_0x026250: ;
    r112 = hook_or_fn_0x4e4978(v8[0], @"AWEIMStreakFlameView");
    if (!r112) goto label_0x02627c;
    r113 = hook_or_fn_0x024e64(v8[0], @"AWEIMStreakFlameView");
    if (!r113) goto label_0x02627c;
    if ((0 + 1) < r110) goto label_0x026240;
    r114 = DYMsg(r109, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, &local_0x500, 16);
    if (r114) goto label_0x02623c;
    goto label_0x02629c;

label_0x026298: ;
    r115 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r116 = DYMsg(0, @selector(mainTitleStackView));
    r117 = hook_or_fn_0x0273bc(r116, 0, @selector(iconOnlyMode), r115);
    r118 = DYMsg(0, @selector(subtitleStackView));
    r119 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r120 = hook_or_fn_0x0273bc(r118, 0, @selector(iconOnlyMode), r119);
    if (!0) goto label_0x02634c;
    r121 = DYMsg(0, @selector(bounds));
    r122 = DYMsg(0, @selector(convertRect:toView:), @selector(iconOnlyMode), r119);
    goto label_0x026358;

label_0x026358: ;
    r123 = DYCallSDK(CGRectIsNull);
    if (!(r123 & 1)) goto label_0x026374;
    goto label_0x026388;

label_0x026374: ;
    r124 = DYMsg(0, @selector(subtitleStackView));

label_0x026388: ;
    r125 = hook_or_fn_0x0274a4(0);
    r126 = hook_or_fn_0x024e64(r125);
    if (!r126) goto label_0x0263d0;
    if (!r124) goto label_0x0263d0;
    r127 = DYCallSDK(CGRectGetHeight, r126);

label_0x0263d0: ;
    r128 = DYMsg(stack_chk_guard, @selector(setOnlineDot:), r125);
    r129 = hook_or_fn_0x02cdb8(r125, r125);
    r130 = DYCallSDK(CGRectIsNull, r129, r125);
    r131 = hook_or_fn_0x027558(@"DYInsChatTopStreakPosition", r125);
    r132 = hook_or_fn_0x027558(@"DYInsChatTopOnlinePosition", r125);
    r133 = DYCallSDK(CGRectGetHeight, r132, r125);
    if (&local_0x408[0x20] <= 52) goto label_0x026518;
    r134 = DYCallSDK(CGRectGetMinY, r133, r125);
    goto label_0x026528;

label_0x026518: ;
    r135 = DYCallSDK(CGRectGetMidY);

label_0x026528: ;
    r136 = DYCallSDK(CGRectGetMidX);

label_0x026590: ;
    if (v8 == 16) goto label_0x0265fc;
    *(v9[v8] + 0x28) = v10;
    if ((*v9[v8]) <= 0.0) goto label_0x0265f4;
    if (v9[v8][0x8] <= 0.0) goto label_0x0265f4;
    if (v9[v8][0x10] == 2) goto label_0x0265e0;
    if (v9[v8][0x10] != 1) goto label_0x0265ec;
    v13[v17] = v9[v8];
    goto label_0x0265f4;

label_0x0265e0: ;
    v12[0] = v15;
    goto label_0x0265f4;

label_0x0265ec: ;
    v14[0] = v15;

label_0x0265f4: ;
    goto label_0x026590;

label_0x0265fc: ;

label_0x026628: ;
    if ((0 + 1) == v8) goto label_0x026650;
    goto label_0x026628;

label_0x026650: ;
    r137 = DYCallSDK(CGRectGetWidth);
    r138 = DYCallSDK(CGRectGetMidX, r137);
    r139 = DYCallSDK(CGRectGetMaxY, r138);
    r140 = DYCallSDK(CGRectGetMinY, r139);
    r141 = DYCallSDK(CGRectGetMidX, r140);

label_0x026700: ;
    if ((0 + 1) == 0) goto label_0x026730;
    r142 = DYCallSDK(CGRectGetMidX);
    goto label_0x026700;
    r143 = DYCallSDK(CGRectGetMinX, r142);
    r144 = hook_or_fn_0x048848(&local_0x3c0, v17, 0);
    r145 = DYCallSDK(CGRectGetMaxX, r144, v17, 0);
    r146 = hook_or_fn_0x048848(&local_0x300, (0 + 1), 1);
    if (!0) goto label_0x02686c;
    r147 = DYMsg(0, @selector(bounds));
    r148 = DYMsg(0, @selector(convertRect:toView:), @selector(iconOnlyMode), v3);
    r149 = DYCallSDK(CGRectGetWidth, r148, (0 + 1), @selector(iconOnlyMode));
    r150 = DYCallSDK(CGRectGetWidth, r149, (0 + 1), @selector(iconOnlyMode));
    r151 = hook_or_fn_0x02731c(r150, (0 + 1), @selector(iconOnlyMode));
    r152 = DYMsg(stack_chk_guard, @selector(move:content:to:scale:carrier:), 0, @selector(iconOnlyMode), v4, v5, v6);
    r153 = DYCallSDK(CGRectGetWidth, r152, (0 + 1), 0, @selector(iconOnlyMode));
    r154 = hook_or_fn_0x027354(0, 0, 0, @selector(iconOnlyMode));
    r155 = DYMsg(r11, @selector(insertObject:atIndex:), r154, 0);

label_0x02686c: ;
    r156 = DYMsg(r115, @selector(countByEnumeratingWithState:objects:count:), &local_0x3c0, &local_0x340, 16);
    if (!r156) goto label_0x0268f0;

label_0x02689c: ;

label_0x0268a0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x0268b0;
    r157 = DYCallSDK(objc_enumerationMutation, r115);

label_0x0268b0: ;
    r158 = DYMsg(stack_chk_guard, @selector(move:content:to:scale:carrier:), v8[0], @selector(iconOnlyMode), v4, v5, v6);
    if ((0 + 1) < r156) goto label_0x0268a0;
    r159 = DYMsg(r115, @selector(countByEnumeratingWithState:objects:count:), &local_0x3c0, &local_0x340, 16);
    if (r159) goto label_0x02689c;
    r160 = DYMsg(r115, @selector(count));
    if (!r160) goto label_0x02693c;
    r161 = DYMsg(0, @selector(mainTitleStackView));
    r162 = hook_or_fn_0x027354(r161, 1, &local_0x3c0, &local_0x340);
    r163 = DYMsg(r11, @selector(addObject:), r162);

label_0x02693c: ;
    if (!0) goto label_0x02695c;
    r164 = DYMsg(stack_chk_guard, @selector(move:content:to:scale:carrier:), 0, @selector(iconOnlyMode), v4, v5, v6);

label_0x02695c: ;
    if (!r124) goto label_0x026a14;
    r165 = DYMsg(stack_chk_guard, @selector(move:content:to:scale:carrier:), r124, @selector(iconOnlyMode), v4, v5, v6);
    if (d0 <= 0.0) goto label_0x026a14;
    r166 = DYMsg(r125, @selector(bounds));
    r167 = DYMsg(r125, @selector(convertRect:toView:), @selector(iconOnlyMode), @selector(iconOnlyMode));
    r168 = DYCallSDK(CGRectGetWidth, r167, @selector(iconOnlyMode), @selector(iconOnlyMode));
    r169 = DYCallSDK(CGRectGetWidth, r168, @selector(iconOnlyMode), @selector(iconOnlyMode));
    r170 = DYMsg(stack_chk_guard, @selector(move:content:to:scale:carrier:), r125, @selector(iconOnlyMode), v4, v5, v6);

label_0x026a14: ;
    r171 = DYMsg(@[@(0x800760), @(9007199261271543)], @selector(countByEnumeratingWithState:objects:count:), &local_0x300, &local_0x280, 16);
    if (!r171) goto label_0x026b48;

label_0x026a50: ;

label_0x026a54: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x026a64;
    r172 = DYCallSDK(objc_enumerationMutation, @[@(0x800760), @(9007199261271543)]);

label_0x026a64: ;
    r173 = DYMsg(v8[0], @selector(integerValue));
    r174 = DYCallSDK(CGRectIsNull, r173);
    if ((r174 & 1)) goto label_0x026b2c;
    r175 = DYCallSDK(CGRectIsEmpty, r174);
    if ((r175 & 1)) goto label_0x026b2c;
    if (!0) goto label_0x026aec;
    r176 = DYMsg(v8[0], @selector(integerValue));
    if (r131 == r176) goto label_0x026af0;

label_0x026aec: ;
    r177 = DYCallSDK(CGRectGetHeight, r124);
    r178 = hook_or_fn_0x027354(r124, 1);
    r179 = DYMsg(r11, @selector(addObject:), r178);
    if ((0 + 1) < r171) goto label_0x026a54;
    r180 = DYMsg(@[@(0x800760), @(9007199261271543)], @selector(countByEnumeratingWithState:objects:count:), &local_0x300, &local_0x280, 16);
    if (r180) goto label_0x026a50;

label_0x026b48: ;
    r181 = DYMsg(stack_chk_guard, @selector(setSlots:), r11);
    r182 = DYCallSDK(CGRectGetMaxY, r181, r11);
    r183 = DYMsg(r115, @selector(count));
    r184 = DYCallSDK(CGRectGetMaxY, r183, r11);

label_0x026bd4: ;

label_0x026bf0: ;
    r185 = DYMsg(v0, @selector(convertPoint:toView:), v2, v3);
    *(r115[0x40][0x8] + 0x18) = d1;
    r186 = DYMsg(r115[0x20], @selector(slots));
    r187 = DYMsg(r186, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x200, 16);
    if (!r187) goto label_0x026d3c;

label_0x026c40: ;

label_0x026c44: ;
    if ((*DYVal(v8)) == (*r115[0x40][0x8])) goto label_0x026c54;
    r188 = DYCallSDK(objc_enumerationMutation, r186);

label_0x026c54: ;
    r189 = DYMsg(v8[0], @selector(glass));
    if (!r189) goto label_0x026d20;
    r190 = DYMsg(v8[0], @selector(source));
    r191 = DYMsg(r115[0x38], @selector(clearBackingOfView:), r190);
    r192 = hook_or_fn_0x4e4978(r190, @"AWEIMNavigationUnreadView", r190);
    if (!r192) goto label_0x026ce8;
    r193 = DYMsg(r190, @selector(unreadCountView));
    r194 = DYMsg(r115[0x38], @selector(clearBackingOfView:), r193);
    r195 = DYMsg(r190, @selector(dotLayer));
    r196 = DYMsg(r115[0x38], @selector(clearFillOfShapeLayer:), r195);

label_0x026ce8: ;
    r197 = DYMsg(v8[0], @selector(frame));
    r198 = DYMsg(v8[0], @selector(radius));
    r199 = DYMsg(r115[0x38], @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), r190, r195, 0, 1, 0, v7, v8);
    if ((0 + 1) < r187) goto label_0x026c44;
    r200 = DYMsg(r186, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x200, 16);
    if (r200) goto label_0x026c40;
    if (stack_chk_guard != v8) goto label_0x026d54;
    return r186;

label_0x026d54: ;

label_0x025ad4: ;
label_0x025c7c: ;
label_0x025c84: ;
label_0x025c88: ;
label_0x025cb4: ;
label_0x025dcc: ;
label_0x025dec: ;
label_0x025e90: ;
label_0x025efc: ;
label_0x025f18: ;
label_0x025ff4: ;
label_0x026034: ;
label_0x026198: ;
label_0x0261f4: ;
label_0x02627c: ;
label_0x02629c: ;
label_0x02634c: ;
label_0x026730: ;
label_0x0268f0: ;
label_0x026af0: ;
label_0x026b2c: ;
label_0x026d20: ;
label_0x026d3c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKChatTopLayout

@implementation DKChatTopLayout

// [0x023afc..0x023b68]
- (id)init {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKChatTopLayout")), @selector(init));
    if (!r1) goto label_0x023b5c;
    r2 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    *(r1 + 0x10) = r2;
    r3 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0x18) = r3;

label_0x023b5c: ;
    return r1;
}

// [0x023b68..0x023d04]
- (void)reset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x40, local_0x70, local_0xb8;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(self, @selector(onlineDot));
    r2 = hook_or_fn_0x02cdb8(r1, v30);
    r3 = DYMsg(self, @selector(setOnlineDot:), 0);
    r4 = DYMsg(self, @selector(moved));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xd8), 16);
    if (!r5) goto label_0x023c20;

label_0x023bd4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x023be4;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x023be4: ;
    r7 = hook_or_fn_0x02cf4c(v8[0], &local_0x40);
    if ((0 + 1) < r5) goto label_0x023bd8;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xd8), 16);
    if (r8) goto label_0x023bd4;
    r9 = DYMsg(self, @selector(moved));
    r10 = DYMsg(r9, @selector(removeAllObjects));
    r11 = DYMsg(self, @selector(clips));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xb8, 16);
    if (!r12) goto label_0x023cc8;

label_0x023c5c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x023c6c;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYMsg((*DYVal(v8))[0], @selector(clipsToBounds));
    if ((r14 & 1)) goto label_0x023cac;
    r15 = DYMsg(self, @selector(clips));
    r16 = DYMsg(r15, @selector(objectForKey:), (*DYVal(v8))[0]);
    r17 = DYMsg(r16, @selector(boolValue));
    r18 = DYMsg((*DYVal(v8))[0], @selector(setClipsToBounds:), r17);
    if ((0 + 1) < r12) goto label_0x023c60;
    r19 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xb8, 16);
    if (r19) goto label_0x023c5c;
    r20 = DYMsg(self, @selector(clips));
    r21 = DYMsg(r20, @selector(removeAllObjects));
    r22 = DYMsg(self, @selector(setSlots:), 0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x023d00;
    return;

label_0x023d00: ;

label_0x023bd8: ;
label_0x023c20: ;
label_0x023c60: ;
label_0x023c6c: ;
label_0x023cac: ;
label_0x023cc8: ;
    return;
}

// [0x023d04..0x023d98]
- (void)allowOverflow:(id)allowOverflow {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (!allowOverflow) goto label_0x023d8c;
    r1 = DYMsg(self, @selector(clips));
    r2 = DYMsg(r1, @selector(objectForKey:), allowOverflow);
    if (r2) goto label_0x023d8c;
    r3 = DYMsg(self, @selector(clips));
    r4 = DYMsg(allowOverflow, @selector(clipsToBounds));
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r4);
    r6 = DYMsg(r3, @selector(setObject:forKey:), r5, allowOverflow);
    r7 = DYMsg(allowOverflow, @selector(setClipsToBounds:), 0);

label_0x023d8c: ;
    return;
}

// [0x023d98..0x023f2c]
- (void)move:(id)move content:(CGRect)content to:(CGPoint)to scale:(double)scale carrier:(id)carrier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x30;
    DYVal v30;
    r1 = DYMsg(move, @selector(superview));
    r2 = DYMsg(move, @selector(bounds));
    r3 = DYMsg(move, @selector(convertRect:toView:), r1, content);
    r4 = DYCallSDK(CGRectGetMidX, r3, v30, r1, content);
    r5 = DYCallSDK(CGRectGetMidY, r4, v30, r1, content);
    r6 = DYMsg(content, @selector(convertPoint:toView:), r1, content);
    r7 = DYMsg(content, @selector(convertPoint:toView:), r1, content);
    r8 = DYCallSDK(CGRectGetMidX, r7, v30, r1, content);
    r9 = DYCallSDK(CGRectGetMidY, r8, v30, r1, content);
    r10 = hook_or_fn_0x02cf4c(move, &local_0x30, r1, content);
    r11 = DYMsg(self, @selector(moved));
    r12 = DYMsg(r11, @selector(addObject:), move);
    r13 = DYMsg(move, @selector(superview));
    if (!r13) goto label_0x023ef4;

label_0x023ec8: ;
    if (r13 == content) goto label_0x023ef4;
    r14 = DYMsg(self, @selector(allowOverflow:), r13);
    r15 = DYMsg(r13, @selector(superview));
    if (r15) goto label_0x023ec8;
    return;

label_0x023ef4: ;
    return;
}

// [0x023f2c..0x023f30]
- (id)slots {
    return self->_slots;
}

// [0x023f30..0x023f4c]
- (void)setSlots:(id)slots {
    self->_slots = slots;
    return;
}

// [0x023f4c..0x023f50]
- (id)moved {
    return self->_moved;
}

// [0x023f50..0x023f6c]
- (void)setMoved:(id)moved {
    self->_moved = moved;
    return;
}

// [0x023f6c..0x023f70]
- (id)clips {
    return self->_clips;
}

// [0x023f70..0x023f8c]
- (void)setClips:(id)clips {
    self->_clips = clips;
    return;
}

// [0x023f8c..0x023fa0]
- (id)onlineDot {
    return self->_onlineDot;
}

// [0x023fa0..0x023fa4]
- (void)setOnlineDot:(id)onlineDot {
    self->_onlineDot = onlineDot;
    return;
}


@end
