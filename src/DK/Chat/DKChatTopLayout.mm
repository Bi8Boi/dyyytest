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
    r1 = [arg0[0x20] objectAtIndexedSubscript:0];
    r2 = [arg0[0x20] objectAtIndexedSubscript:1];
    r3 = hook_or_fn_0x4c37e0(r1, r2, arg0[0x28], arg3);
    r4 = hook_or_fn_0x4c30b8(r3, r2, arg0[0x28], arg3);
    r5 = DKSettingsAttachOnChangeBlock(r3, __global_block_0x027f20, arg0[0x28], arg3);
    return r5;
}

// [0x024510..0x024540]
DYVal hook_or_fn_0x024510(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (g_data_0x88ccc0)(arg0, arg1, arg2, arg3);
    return [(id)g_data_0x88cca8 addObject:arg0];
}

// [0x024540..0x024580]
DYVal hook_or_fn_0x024540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = (g_data_0x88ccc8)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 naviBar];
    r3 = hook_or_fn_0x0253c8(r2, arg1, arg2, arg3);
    return r2;
}

// [0x024580..0x0245d8] // Refs: UIView
DYVal hook_or_fn_0x024580(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = (g_data_0x88ccd8)(arg0, arg1, arg2, arg3);
    r2 = [UIView performWithoutAnimation:&local_0x8];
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
    r5 = [(id)r4 source];
    r6 = [(id)r1 isDescendantOfView:r5];
    if (!r6) goto label_0x024750;
    goto label_0x024844;
    goto label_0x024848;

label_0x024748: ;
    goto label_0x024844;

label_0x024750: ;
    r7 = [(id)r4 source];
    r8 = [(id)arg0 contentView];
    if (!r7) goto label_0x0247e0;

label_0x024798: ;
    if (r7 == arg0) goto label_0x0247e0;
    r9 = [(id)r7 isHidden];
    if ((r9 & 1)) goto label_0x024824;
    r10 = [(id)r7 alpha];
    if (d0 ls d8) goto label_0x024824;
    if (r7 == r7) goto label_0x0247c4;
    r11 = [(id)r7 isUserInteractionEnabled];
    if (!r11) goto label_0x024824;

label_0x0247c4: ;
    r12 = [(id)r7 superview];
    if (r12) goto label_0x024798;
    r13 = [(id)r7 isUserInteractionEnabled];
    if (!(r13 & 1)) goto label_0x02485c;
    r14 = hook_or_fn_0x027114(r7, r8);
    r15 = hook_or_fn_0x02731c(r14, r8);
    r16 = [(id)r8 convertPoint:r7 toView:v3];
    r17 = [(id)r7 hitTest:arg2 withEvent:v3];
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
    r2 = DY_SDK_CALL(objc_setAssociatedObject, r1, 0x88bdcf, kCFBooleanTrue, 1);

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
    r2 = [(id)arg0 superview];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, g_data_0x88ccb0, arg2, arg3);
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
    r1 = [(id)arg0 isAnimationPlaying];
    return (g_data_0x88cd98)(arg0, arg1, arg2, arg3);
    if (arg2 == r1) goto label_0x024b2c;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdd0, 0, 1);
    if (!arg2) goto label_0x024b28;
    r3 = hook_or_fn_0x4e4b60(arg0, 0x88bdd0, 0, 1);
    r4 = hook_or_fn_0x4e4be0(r3, 0x88bdd0, 0, 1);
    if (!r4) goto label_0x024b28;
    r5 = [DKChatStreakTips new];
    r6 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdd0, r5, 1);
    *(v29 - 0x28) = /* weak */ arg0;
    r7 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, r5, 1);
    r8 = [(id)arg0 invalidateIntrinsicContentSize];

label_0x024b2c: ;
    return v0;

label_0x024b28: ;
    return (DYVal)DYVal();
}

// [0x024b34..0x024bb4]
DYVal hook_or_fn_0x024b34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdd0, arg2, arg3);
    r2 = [(id)r1 ended];
    if (!(r2 & 1)) goto label_0x024b90;
    r3 = [(id)arg0 class];
    r4 = [(id)arg0 currentViewConfig];
    r5 = [(id)r3 intrinsicContentSizeWithConfig:r4];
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
    r1 = [(id)arg0 superview];
    if (!r1) goto label_0x024d38;
    r2 = hook_or_fn_0x4e4978(r1, @"AWEIMGroupImpl.GroupZoneEntryBarView", arg2, arg3);
    if (r2) goto label_0x024d30;
    r3 = [(id)r1 superview];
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
    r6 = [DKChatGlassStore storeForOwner:arg0 create:1];
    r7 = [(id)r6 syncing];
    if ((r7 & 1)) goto label_0x024e30;
    r8 = hook_or_fn_0x4e4c24(r7, 26, arg0, 1);
    r9 = hook_or_fn_0x501eb0(r2, 26, arg0, 1);
    r10 = [(id)r6 beginWithClear:r8 style:r9];
    r11 = [UIView performWithoutAnimation:&local_0x8];
    r12 = [(id)r6 end];
    goto label_0x024e44;

label_0x024e38: ;
    r13 = [DKChatGlassStore removeStoreForOwner:arg0];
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
    r1 = [(id)arg0 isHidden];
    if ((r1 & 1)) goto label_0x024ea4;
    r2 = [(id)arg0 alpha];
    if (d0 <= 0.01) goto label_0x024ea4;
    r3 = [(id)arg0 bounds];
    r4 = DY_SDK_CALL(CGRectIsEmpty, r3, arg1, arg2, arg3);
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
    r1 = [arg0[0x20] clearBackingOfView:arg0[0x28]];
    r2 = [arg0[0x28] subviews];
    r3 = [(id)r2 copy];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (!r4) goto label_0x0250bc;

label_0x024f28: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x024f3c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x024f3c: ;
    r6 = [UICollectionView class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r6);
    if (!(r7 & 1)) goto label_0x0250a4;
    r8 = [arg0[0x20] clearBackingOfView:v8[0]];
    r9 = [v8[0] visibleCells];
    r10 = [(id)r9 mutableCopy];
    r11 = [arg0[0x30] superview];
    if (r11 == v8[0]) goto label_0x024fa0;
    goto label_0x024fb8;

label_0x024fa0: ;
    r12 = [(id)r10 containsObject:arg0[0x30]];
    if ((r12 & 1)) goto label_0x024fb8;
    r13 = [(id)r10 addObject:arg0[0x30]];
    r14 = [(id)r10 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r14) goto label_0x025094;

label_0x024fc8: ;
    if ((*v8) == (*v8)) goto label_0x024fd8;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x024fd8: ;
    r16 = hook_or_fn_0x024e64(v8[0]);
    if (!r16) goto label_0x025080;
    r17 = [arg0[0x20] clearBackingOfView:v8[0]];
    r18 = [v8[0] contentView];
    r19 = [arg0[0x20] clearBackingOfView:r18];
    r20 = [v8[0] contentView];
    r21 = [v8[0] contentView];
    r22 = [(id)r21 bounds];
    r23 = [(id)r20 convertRect:arg0[0x28] toView:v3];
    r24 = DY_SDK_CALL(CGRectGetHeight, r20, arg0[0x28]);
    r25 = [(id)r20 placeGlassFor:v8[0] in:r21 frame:0 shape:1 radius:0 interactive:v7 tint:v8];
    if ((0 + 1) < r14) goto label_0x024fcc;
    r26 = [(id)r10 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r26) goto label_0x024fc8;
    if ((0 + 1) < r4) goto label_0x024f30;
    r27 = [(id)r3 countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (r27) goto label_0x024f28;
    if ((*stack_chk_guard) != v8) goto label_0x0250d4;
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
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x28), 0x88bdd0, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x0252a8;
    r2 = [(id)*(arg0 + 0x28) streakTipsLabelBackgroundView];
    r3 = [(id)*(arg0 + 0x28) streakTipsTextLabel];
    r4 = [(id)*(arg0 + 0x28) streakTipsIconImageView];

label_0x025174: ;
    if (0 == 3) goto label_0x025230;
    r5 = [(v29 - 0x88)[0] layer];
    r6 = [(id)r5 animationKeys];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (!r7) goto label_0x025220;

label_0x0251b8: ;

label_0x0251bc: ;
    if ((*v8) == (*v8)) goto label_0x0251cc;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x0251cc: ;
    r9 = [(id)r5 animationForKey:v8[0]];
    r10 = [(id)r9 beginTime];
    r11 = [(id)r5 convertTime:0 toLayer:v3];
    r12 = [(id)r9 duration];
    if ((0 + 1) < r7) goto label_0x0251bc;
    r13 = [(id)r6 countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (r13) goto label_0x0251b8;
    goto label_0x025174;

label_0x025230: ;

label_0x025238: ;
    if ((16 - 8) != -8) goto label_0x025238;
    r14 = DY_SDK_CALL(CACurrentMediaTime, *(arg0 + 0x28));
    if ((d9 - d0) ls 0.0) goto label_0x0252a8;
    r15 = DY_SDK_CALL(dispatch_time, 0);
    r16 = DY_SDK_CALL(dispatch_after, r15, dispatch_main_q, &local_0x0);
    if ((*stack_chk_guard) != &hook_or_fn_0x0252fc) goto label_0x0252bc;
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
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x28), (arg1 + 0x28), arg2, arg3);
}

// [0x0252fc..0x025350]
DYVal hook_or_fn_0x0252fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x28)) goto label_0x025344;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, *(arg0 + 0x28), 0x88bdd0, arg2, arg3);
    if (r1 != arg0[0x20]) goto label_0x025344;
    r2 = [arg0[0x20] setEnded:1];
    r3 = [(id)*(arg0 + 0x28) invalidateIntrinsicContentSize];

label_0x025344: ;
    return *(arg0 + 0x28);
}

// [0x025350..0x0253c8]
DYVal hook_or_fn_0x025350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)arg0 superview];
    if (!r1) goto label_0x0253b8;
    r2 = hook_or_fn_0x4e4978(r1, @"AWENavigationBar", arg2, arg3);
    if (r2) goto label_0x0253b0;
    r3 = [(id)r1 superview];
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
    r3 = [(id)r2 parentViewController];
    r4 = DY_SDK_CALL(objc_getAssociatedObject, r3, 0x88bdcd, 0, 0);
    if (r4) goto label_0x025640;
    r5 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdcc, 0, 0);
    r6 = hook_or_fn_0x4e4be0(r2, 0x88bdcc, 0, 0);
    if (!(r6 & 1)) goto label_0x0255f8;
    r7 = [DKChatGlassStore storeForOwner:arg0 create:1];
    r8 = [(id)r7 syncing];
    if ((r8 & 1)) goto label_0x025638;
    r9 = [(id)arg0 contentView];
    r10 = [(id)r9 bounds];
    r11 = DY_SDK_CALL(CGRectIsEmpty, r10, 0x88bdcc, arg0, 1);
    if ((r11 & 1)) goto label_0x025638;
    if (r5) goto label_0x0254a8;
    r12 = [DKChatTopLayout new];
    r13 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdcc, r12, 1);
    r14 = [(id)r12 onlineDot];
    r15 = [(id)arg0 contentView];
    r16 = hook_or_fn_0x4e4c24(r15, 0x88bdcc, r12, 1);
    r17 = hook_or_fn_0x501eb0(r2, 0x88bdcc, r12, 1);
    r18 = [(id)r7 beginWithClear:r16 style:r17];
    r19 = hook_or_fn_0x0257e8(r15, 0x88bdcc, r16, r17);
    r20 = [UIView performWithoutAnimation:&local_0x8];
    r21 = [(id)r7 end];
    r22 = hook_or_fn_0x0cc9e0(r14, 0x88bdcc, &local_0x8, r17);
    r23 = [(id)r12 onlineDot];
    if (r23 == r14) goto label_0x025594;
    r24 = [(id)r12 onlineDot];
    r25 = hook_or_fn_0x0cc9e0(r24, 0x88bdcc, &local_0x8, r17);

label_0x025594: ;
    r26 = [(id)arg0 bounds];
    r27 = DY_SDK_CALL(CGRectGetHeight, r26);
    r28 = hook_or_fn_0x0256a0(r3);
    r29 = [(id)r3 messageListVC];
    r30 = hook_or_fn_0x4e4978(r29, @"AWEIMMessageListViewController");
    if (!r30) goto label_0x025658;
    r31 = [(id)r29 isViewLoaded];
    if (!r31) goto label_0x025658;
    r32 = [(id)r29 tableView];
    goto label_0x02565c;

label_0x0255f8: ;
    r33 = [(id)r12 onlineDot];
    r34 = [(id)r12 reset];
    r35 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdcc, 0, 1);
    r36 = hook_or_fn_0x0cc9e0(r33, 0x88bdcc, 0, 1);
    r37 = [r14[0xd28] removeStoreForOwner:arg0];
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
    r1 = [(id)arg0 isViewLoaded];
    if (!r1) goto label_0x0257b8;
    r2 = hook_or_fn_0x02766c(arg0, arg1, arg2, arg3);
    if (d8 hi 0.0) goto label_0x0256f0;
    if (d9 ls 0.0) goto label_0x0257b8;
    r3 = hook_or_fn_0x0276ac(arg0, arg1, arg2, arg3);
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (!r4) goto label_0x025760;

label_0x02571c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x02572c;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x02572c: ;
    r6 = DY_SDK_CALL(CGAffineTransformMakeTranslation);
    r7 = hook_or_fn_0x02cf4c(v8[0], &local_0x0);
    if ((0 + 1) < r4) goto label_0x025720;
    r8 = [(id)r3 countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (r8) goto label_0x02571c;
    if (0.0 > 0.5) goto label_0x0257b8;
    if (d8 <= 0.0) goto label_0x025798;
    r9 = [NSNumber numberWithDouble:0.0];
    goto label_0x02579c;

label_0x025798: ;

label_0x02579c: ;
    r10 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88b920, 0, 1);
    if (d8 <= 0.0) goto label_0x0257b4;

label_0x0257b4: ;
    r11 = hook_or_fn_0x00c7a8();
    if ((*stack_chk_guard) != v8) goto label_0x0257e4;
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
    r1 = [(id)arg0 layoutIfNeeded];
    r2 = [(id)arg0 subviews];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x02584c;

label_0x025820: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x025830;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = hook_or_fn_0x0257e8((*v8)[0]);
    if ((0 + 1) < r3) goto label_0x025824;
    r6 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x025820;
    if ((*stack_chk_guard) != (*v8)) goto label_0x025864;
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
    r1 = [arg0[0x20] reset];
    r2 = [(id)r1 allowOverflow:arg2];
    r3 = [arg0[0x20] allowOverflow:arg0[0x30]];
    r4 = [arg0[0x38] clearBackingOfView:arg0[0x28]];
    r5 = [(id)r4 clearBackingOfView:arg0[0x28]];
    r6 = [arg0[0x28] bottomLineView];
    r7 = [arg0[0x38] clearBackingOfView:r6];
    r8 = hook_or_fn_0x02c590(@"DYInsChatTopCenter", v30, r6, arg3);
    if (r8 != 1) goto label_0x025af4;
    r9 = [arg0[0x30] bounds];
    r10 = DY_SDK_CALL(CGRectGetHeight, r9, v30, r6, arg3);
    r11 = [NSMutableArray array];
    r12 = [NSMutableArray array];
    r13 = hook_or_fn_0x026dac(v19, v30, r6, arg3);
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x1c0 objects:&local_0x600 count:16];
    if (!r14) goto label_0x025ca8;

label_0x0259b8: ;

label_0x0259bc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0259cc;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x0259cc: ;
    r16 = hook_or_fn_0x4e4978(v8[0], @"AWEIMMessageListNaviBarTitleView");
    if (!r16) goto label_0x0259f0;
    goto label_0x025ad4;

label_0x0259f0: ;
    r17 = hook_or_fn_0x0270bc(v8[0]);
    if (!r17) goto label_0x025a04;
    r18 = [(id)r12 addObject:v8[0]];
    goto label_0x025ad4;

label_0x025a04: ;
    r19 = hook_or_fn_0x027114(v8[0]);
    r20 = DY_SDK_CALL(CGRectIsNull, r19);
    if ((r20 & 1)) goto label_0x025ad4;
    r21 = DY_SDK_CALL(CGRectIsEmpty, r20);
    if ((r21 & 1)) goto label_0x025ad4;
    r22 = DY_SDK_CALL(CGRectGetMinY, r21);
    r23 = hook_or_fn_0x0272b8(v8[0]);
    r24 = hook_or_fn_0x02731c(r23);
    r25 = [(*stack_chk_guard) move:v8[0] content:v3 to:v4 scale:v5 carrier:v6];
    r26 = hook_or_fn_0x027354(v8[0], 1, v8[0]);
    r27 = [(id)r11 addObject:r26];
    r28 = DY_SDK_CALL(CGRectGetMaxX, r26, 1, r26);
    if ((0 + 1) < r14) goto label_0x0259bc;
    r29 = [(id)r13 countByEnumeratingWithState:&local_0x1c0 objects:&local_0x600 count:16];
    if (r29) goto label_0x0259b8;
    goto label_0x025cb4;

label_0x025af4: ;
    r30 = [(id)r26 bounds];
    r31 = DY_SDK_CALL(CGRectGetHeight, r30);
    r32 = [r13[0xbe0] array];
    r33 = [r13[0xbe0] array];
    r34 = [r13[0xbe0] array];
    r35 = hook_or_fn_0x026dac(v19);
    r36 = [r13[0xbe0] array];
    r37 = [(id)r35 countByEnumeratingWithState:&local_0x600 objects:&local_0x408 count:16];
    if (!r37) goto label_0x025de8;

label_0x025bc8: ;

label_0x025bcc: ;
    if ((*v8) == (*v8)) goto label_0x025bdc;
    r38 = DY_SDK_CALL(objc_enumerationMutation, r35);

label_0x025bdc: ;
    r39 = hook_or_fn_0x4e4978(v8[0], @"AWEIMMessageListNaviBarTitleView");
    if (!r39) goto label_0x025c84;
    r40 = [v8[0] avatarStackView];
    r41 = hook_or_fn_0x024e64(r40, @"AWEIMMessageListNaviBarTitleView");
    if (!r41) goto label_0x025c2c;
    r42 = [v8[0] avatarStackView];
    r43 = [(id)r36 addObject:r42];

label_0x025c2c: ;
    r44 = [v8[0] titleContainerStackView];
    r45 = hook_or_fn_0x024e64(r44);
    if (!r45) goto label_0x025c7c;
    r46 = [v8[0] titleContainerStackView];
    r47 = [(id)r36 addObject:r46];
    r48 = [v8[0] titleContainerStackView];
    goto label_0x025c88;
    r49 = [(id)r36 addObject:v8[0]];
    if ((0 + 1) < r37) goto label_0x025bcc;
    r50 = [(id)r35 countByEnumeratingWithState:&local_0x600 objects:&local_0x408 count:16];
    if (r50) goto label_0x025bc8;
    goto label_0x025dec;

label_0x025ca8: ;
    r51 = DY_SDK_CALL(CGRectGetMaxX, r46);
    r52 = [(*v8) reverseObjectEnumerator];
    r53 = [(id)r52 countByEnumeratingWithState:&local_0x180 objects:&local_0x580 count:16];
    if (!r53) goto label_0x02618c;

label_0x025d10: ;

label_0x025d14: ;
    if ((*v8) == (*v8)) goto label_0x025d24;
    r54 = DY_SDK_CALL(objc_enumerationMutation, r52);

label_0x025d24: ;
    r55 = hook_or_fn_0x027114(v8[0], r45);
    r56 = DY_SDK_CALL(CGRectIsEmpty, r55, r45);
    if ((r56 & 1)) goto label_0x025dcc;
    r57 = DY_SDK_CALL(CGRectGetMinY, r56, r45);
    r58 = hook_or_fn_0x02731c(r57, r45);
    r59 = [(*stack_chk_guard) move:v8[0] content:r45 to:v4 scale:v5 carrier:v6];
    r60 = hook_or_fn_0x027354(v8[0], 1, v8[0], r45);
    r61 = [(id)r11 addObject:r60];
    r62 = DY_SDK_CALL(CGRectGetMinX, r60, 1, r60, r45);
    if ((0 + 1) < r53) goto label_0x025d14;
    r63 = [(id)r52 countByEnumeratingWithState:&local_0x180 objects:&local_0x580 count:16];
    if (r63) goto label_0x025d10;
    goto label_0x026198;

label_0x025de8: ;
    r64 = [(id)r63 countByEnumeratingWithState:&local_0x580 objects:&local_0x408 count:16];
    if (!r64) goto label_0x025f18;

label_0x025e30: ;

label_0x025e34: ;
    if ((*v8) == (*v8)) goto label_0x025e44;
    r65 = DY_SDK_CALL(objc_enumerationMutation, r63);

label_0x025e44: ;
    r66 = hook_or_fn_0x027114(v8[0]);
    r67 = DY_SDK_CALL(CGRectIsNull, r66);
    if ((r67 & 1)) goto label_0x025efc;
    r68 = DY_SDK_CALL(CGRectIsEmpty, r67);
    if ((r68 & 1)) goto label_0x025efc;
    if (v8[0] == 0) goto label_0x025e90;
    r69 = hook_or_fn_0x0272b8(v8[0]);
    goto label_0x025ea4;
    r70 = DY_SDK_CALL(CGRectGetWidth, r69);

label_0x025ea4: ;
    r71 = [(id)r32 addObject:v8[0]];
    r72 = [NSValue valueWithCGRect:v8[0]];
    r73 = [(id)r33 addObject:r72];
    r74 = [NSNumber numberWithDouble:(d11 + d9)];
    r75 = [(id)r34 addObject:r74];
    if ((0 + 1) < r64) goto label_0x025e34;
    r76 = [(id)r63 countByEnumeratingWithState:&local_0x580 objects:&local_0x408 count:16];
    if (r76) goto label_0x025e30;
    r77 = [(id)r32 count];
    r78 = DY_SDK_CALL(CGRectGetWidth, r77, &local_0x580, &local_0x408);

label_0x025f54: ;
    r79 = [(id)r32 count];
    if (0 >= r79) goto label_0x025ff4;
    r80 = [(id)r32 objectAtIndexedSubscript:0];
    if (r80 != 0) goto label_0x025fcc;
    r81 = [(id)r34 objectAtIndexedSubscript:0];
    r82 = [(id)r81 doubleValue];
    r83 = [NSNumber numberWithDouble:d0];
    r84 = [(id)r34 setObject:r83 atIndexedSubscript:0];

label_0x025fcc: ;
    r85 = [(id)r34 objectAtIndexedSubscript:0];
    r86 = [(id)r85 doubleValue];
    goto label_0x025f54;
    r87 = DY_SDK_CALL(CGRectGetWidth, r85, 0);
    r88 = [NSMutableArray array];
    r89 = [(id)r34 count];
    if (0 >= r89) goto label_0x026154;
    r90 = [(id)r34 objectAtIndexedSubscript:0];
    r91 = [(id)r34 objectAtIndexedSubscript:0];
    r92 = [(id)r91 doubleValue];
    r93 = hook_or_fn_0x0270bc(r90, 0);
    r94 = DY_SDK_CALL(CGRectGetMinY, r93, 0);
    r95 = [(id)r33 objectAtIndexedSubscript:0];
    r96 = [(id)r95 CGRectValue];
    r97 = hook_or_fn_0x02731c(r96, 0);
    r98 = [(*stack_chk_guard) move:r90 content:r85 to:v4 scale:v5 carrier:v6];
    r99 = hook_or_fn_0x027354(r90, 1, r90, r85);
    r100 = [(id)r88 addObject:r99];
    goto label_0x026034;

label_0x026154: ;
    r101 = [(*stack_chk_guard) setSlots:r88];
    r102 = DY_SDK_CALL(CGRectGetMaxY, r101, r88);
    goto label_0x026bf0;

label_0x02618c: ;
    r103 = [(*stack_chk_guard) setSlots:r11];
    if (!0) goto label_0x0261dc;
    r104 = [0 avatarStackView];
    r105 = hook_or_fn_0x024e64(r104, r11);
    if (!r105) goto label_0x0261f0;
    r106 = [0 avatarStackView];
    goto label_0x0261f4;

label_0x0261dc: ;
    r107 = DY_SDK_CALL(CGRectGetMaxY);
    goto label_0x026bd4;

label_0x0261f0: ;
    r108 = [0 mainTitleStackView];
    r109 = [(id)r108 arrangedSubviews];
    r110 = [(id)r109 countByEnumeratingWithState:&local_0x140 objects:&local_0x500 count:16];
    if (!r110) goto label_0x026298;

label_0x02623c: ;

label_0x026240: ;
    if ((*v8) == (*v8)) goto label_0x026250;
    r111 = DY_SDK_CALL(objc_enumerationMutation, r109);

label_0x026250: ;
    r112 = hook_or_fn_0x4e4978(v8[0], @"AWEIMStreakFlameView");
    if (!r112) goto label_0x02627c;
    r113 = hook_or_fn_0x024e64(v8[0], @"AWEIMStreakFlameView");
    if (!r113) goto label_0x02627c;
    if ((0 + 1) < r110) goto label_0x026240;
    r114 = [(id)r109 countByEnumeratingWithState:&local_0x140 objects:&local_0x500 count:16];
    if (r114) goto label_0x02623c;
    goto label_0x02629c;

label_0x026298: ;
    r115 = [NSMutableArray array];
    r116 = [0 mainTitleStackView];
    r117 = hook_or_fn_0x0273bc(r116, 0, @selector(iconOnlyMode), r115);
    r118 = [0 subtitleStackView];
    r119 = [NSMutableArray array];
    r120 = hook_or_fn_0x0273bc(r118, 0, @selector(iconOnlyMode), r119);
    if (!0) goto label_0x02634c;
    r121 = [0 bounds];
    r122 = [0 convertRect:@selector(iconOnlyMode) toView:r119];
    goto label_0x026358;

label_0x026358: ;
    r123 = DY_SDK_CALL(CGRectIsNull);
    if (!(r123 & 1)) goto label_0x026374;
    goto label_0x026388;

label_0x026374: ;
    r124 = [0 subtitleStackView];

label_0x026388: ;
    r125 = hook_or_fn_0x0274a4(0);
    r126 = hook_or_fn_0x024e64(r125);
    if (!r126) goto label_0x0263d0;
    if (!r124) goto label_0x0263d0;
    r127 = DY_SDK_CALL(CGRectGetHeight, r126);

label_0x0263d0: ;
    r128 = [(*stack_chk_guard) setOnlineDot:r125];
    r129 = hook_or_fn_0x02cdb8(r125, r125);
    r130 = DY_SDK_CALL(CGRectIsNull, r129, r125);
    r131 = hook_or_fn_0x027558(@"DYInsChatTopStreakPosition", r125);
    r132 = hook_or_fn_0x027558(@"DYInsChatTopOnlinePosition", r125);
    r133 = DY_SDK_CALL(CGRectGetHeight, r132, r125);
    if (&local_0x408[0x20] <= 52) goto label_0x026518;
    r134 = DY_SDK_CALL(CGRectGetMinY, r133, r125);
    goto label_0x026528;

label_0x026518: ;
    r135 = DY_SDK_CALL(CGRectGetMidY);

label_0x026528: ;
    r136 = DY_SDK_CALL(CGRectGetMidX);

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
    r137 = DY_SDK_CALL(CGRectGetWidth);
    r138 = DY_SDK_CALL(CGRectGetMidX, r137);
    r139 = DY_SDK_CALL(CGRectGetMaxY, r138);
    r140 = DY_SDK_CALL(CGRectGetMinY, r139);
    r141 = DY_SDK_CALL(CGRectGetMidX, r140);

label_0x026700: ;
    if ((0 + 1) == 0) goto label_0x026730;
    r142 = DY_SDK_CALL(CGRectGetMidX);
    goto label_0x026700;
    r143 = DY_SDK_CALL(CGRectGetMinX, r142);
    r144 = hook_or_fn_0x048848(&local_0x3c0, v17, 0);
    r145 = DY_SDK_CALL(CGRectGetMaxX, r144, v17, 0);
    r146 = hook_or_fn_0x048848(&local_0x300, (0 + 1), 1);
    if (!0) goto label_0x02686c;
    r147 = [0 bounds];
    r148 = [0 convertRect:@selector(iconOnlyMode) toView:v3];
    r149 = DY_SDK_CALL(CGRectGetWidth, r148, (0 + 1), @selector(iconOnlyMode));
    r150 = DY_SDK_CALL(CGRectGetWidth, r149, (0 + 1), @selector(iconOnlyMode));
    r151 = hook_or_fn_0x02731c(r150, (0 + 1), @selector(iconOnlyMode));
    r152 = [(*stack_chk_guard) move:0 content:@selector(iconOnlyMode) to:v4 scale:v5 carrier:v6];
    r153 = DY_SDK_CALL(CGRectGetWidth, r152, (0 + 1), 0, @selector(iconOnlyMode));
    r154 = hook_or_fn_0x027354(0, 0, 0, @selector(iconOnlyMode));
    r155 = [(id)r11 insertObject:r154 atIndex:0];

label_0x02686c: ;
    r156 = [(id)r115 countByEnumeratingWithState:&local_0x3c0 objects:&local_0x340 count:16];
    if (!r156) goto label_0x0268f0;

label_0x02689c: ;

label_0x0268a0: ;
    if ((*v8) == (*v8)) goto label_0x0268b0;
    r157 = DY_SDK_CALL(objc_enumerationMutation, r115);

label_0x0268b0: ;
    r158 = [(*stack_chk_guard) move:v8[0] content:@selector(iconOnlyMode) to:v4 scale:v5 carrier:v6];
    if ((0 + 1) < r156) goto label_0x0268a0;
    r159 = [(id)r115 countByEnumeratingWithState:&local_0x3c0 objects:&local_0x340 count:16];
    if (r159) goto label_0x02689c;
    r160 = [(id)r115 count];
    if (!r160) goto label_0x02693c;
    r161 = [0 mainTitleStackView];
    r162 = hook_or_fn_0x027354(r161, 1, &local_0x3c0, &local_0x340);
    r163 = [(id)r11 addObject:r162];

label_0x02693c: ;
    if (!0) goto label_0x02695c;
    r164 = [(*stack_chk_guard) move:0 content:@selector(iconOnlyMode) to:v4 scale:v5 carrier:v6];

label_0x02695c: ;
    if (!r124) goto label_0x026a14;
    r165 = [(*stack_chk_guard) move:r124 content:@selector(iconOnlyMode) to:v4 scale:v5 carrier:v6];
    if (d0 <= 0.0) goto label_0x026a14;
    r166 = [(id)r125 bounds];
    r167 = [(id)r125 convertRect:@selector(iconOnlyMode) toView:@selector(iconOnlyMode)];
    r168 = DY_SDK_CALL(CGRectGetWidth, r167, @selector(iconOnlyMode), @selector(iconOnlyMode));
    r169 = DY_SDK_CALL(CGRectGetWidth, r168, @selector(iconOnlyMode), @selector(iconOnlyMode));
    r170 = [(*stack_chk_guard) move:r125 content:@selector(iconOnlyMode) to:v4 scale:v5 carrier:v6];

label_0x026a14: ;
    r171 = [@[0x800760, @(9007199261271543)] countByEnumeratingWithState:&local_0x300 objects:&local_0x280 count:16];
    if (!r171) goto label_0x026b48;

label_0x026a50: ;

label_0x026a54: ;
    if ((*v8) == (*v8)) goto label_0x026a64;
    r172 = DY_SDK_CALL(objc_enumerationMutation, @[0x800760, @(9007199261271543)]);

label_0x026a64: ;
    r173 = [v8[0] integerValue];
    r174 = DY_SDK_CALL(CGRectIsNull, r173);
    if ((r174 & 1)) goto label_0x026b2c;
    r175 = DY_SDK_CALL(CGRectIsEmpty, r174);
    if ((r175 & 1)) goto label_0x026b2c;
    if (!0) goto label_0x026aec;
    r176 = [v8[0] integerValue];
    if (r131 == r176) goto label_0x026af0;

label_0x026aec: ;
    r177 = DY_SDK_CALL(CGRectGetHeight, r124);
    r178 = hook_or_fn_0x027354(r124, 1);
    r179 = [(id)r11 addObject:r178];
    if ((0 + 1) < r171) goto label_0x026a54;
    r180 = [@[0x800760, @(9007199261271543)] countByEnumeratingWithState:&local_0x300 objects:&local_0x280 count:16];
    if (r180) goto label_0x026a50;

label_0x026b48: ;
    r181 = [(*stack_chk_guard) setSlots:r11];
    r182 = DY_SDK_CALL(CGRectGetMaxY, r181, r11);
    r183 = [(id)r115 count];
    r184 = DY_SDK_CALL(CGRectGetMaxY, r183, r11);

label_0x026bd4: ;

label_0x026bf0: ;
    r185 = [(id)v0 convertPoint:v2 toView:v3];
    *(r115[0x40][0x8] + 0x18) = d1;
    r186 = [r115[0x20] slots];
    r187 = [(id)r186 countByEnumeratingWithState:&local_0xd0 objects:&local_0x200 count:16];
    if (!r187) goto label_0x026d3c;

label_0x026c40: ;

label_0x026c44: ;
    if ((*v8) == (*r115[0x40][0x8])) goto label_0x026c54;
    r188 = DY_SDK_CALL(objc_enumerationMutation, r186);

label_0x026c54: ;
    r189 = [v8[0] glass];
    if (!r189) goto label_0x026d20;
    r190 = [v8[0] source];
    r191 = [r115[0x38] clearBackingOfView:r190];
    r192 = hook_or_fn_0x4e4978(r190, @"AWEIMNavigationUnreadView", r190);
    if (!r192) goto label_0x026ce8;
    r193 = [(id)r190 unreadCountView];
    r194 = [r115[0x38] clearBackingOfView:r193];
    r195 = [(id)r190 dotLayer];
    r196 = [r115[0x38] clearFillOfShapeLayer:r195];

label_0x026ce8: ;
    r197 = [v8[0] frame];
    r198 = [v8[0] radius];
    r199 = [r115[0x38] placeGlassFor:r190 in:r195 frame:0 shape:1 radius:0 interactive:v7 tint:v8];
    if ((0 + 1) < r187) goto label_0x026c44;
    r200 = [(id)r186 countByEnumeratingWithState:&local_0xd0 objects:&local_0x200 count:16];
    if (r200) goto label_0x026c40;
    if ((*stack_chk_guard) != v8) goto label_0x026d54;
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
    r1 = [super init];
    if (!r1) goto label_0x023b5c;
    r2 = [NSHashTable weakObjectsHashTable];
    *(r1 + 0x10) = r2;
    r3 = [NSMapTable weakToStrongObjectsMapTable];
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
    r1 = [self onlineDot];
    r2 = hook_or_fn_0x02cdb8(r1, v30);
    r3 = [self setOnlineDot:0];
    r4 = [self moved];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xd8) count:16];
    if (!r5) goto label_0x023c20;

label_0x023bd4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x023be4;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x023be4: ;
    r7 = hook_or_fn_0x02cf4c(v8[0], &local_0x40);
    if ((0 + 1) < r5) goto label_0x023bd8;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xd8) count:16];
    if (r8) goto label_0x023bd4;
    r9 = [self moved];
    r10 = [(id)r9 removeAllObjects];
    r11 = [self clips];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0xb8 count:16];
    if (!r12) goto label_0x023cc8;

label_0x023c5c: ;
    if ((*v8) == (*v8)) goto label_0x023c6c;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = [(*v8)[0] clipsToBounds];
    if ((r14 & 1)) goto label_0x023cac;
    r15 = [self clips];
    r16 = [(id)r15 objectForKey:(*v8)[0]];
    r17 = [(id)r16 boolValue];
    r18 = [(*v8)[0] setClipsToBounds:r17];
    if ((0 + 1) < r12) goto label_0x023c60;
    r19 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0xb8 count:16];
    if (r19) goto label_0x023c5c;
    r20 = [self clips];
    r21 = [(id)r20 removeAllObjects];
    r22 = [self setSlots:0];
    if ((*stack_chk_guard) != (*v8)) goto label_0x023d00;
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
    r1 = [self clips];
    r2 = [(id)r1 objectForKey:allowOverflow];
    if (r2) goto label_0x023d8c;
    r3 = [self clips];
    r4 = [allowOverflow clipsToBounds];
    r5 = [NSNumber numberWithBool:r4];
    r6 = [(id)r3 setObject:r5 forKey:allowOverflow];
    r7 = [allowOverflow setClipsToBounds:0];

label_0x023d8c: ;
    return;
}

// [0x023d98..0x023f2c]
- (void)move:(id)move content:(CGRect)content to:(CGPoint)to scale:(double)scale carrier:(id)carrier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x30;
    DYVal v30;
    r1 = move.superview;
    r2 = move.bounds;
    r3 = [move convertRect:r1 toView:content];
    r4 = DY_SDK_CALL(CGRectGetMidX, r3, v30, r1, content);
    r5 = DY_SDK_CALL(CGRectGetMidY, r4, v30, r1, content);
    r6 = [content convertPoint:r1 toView:content];
    r7 = [content convertPoint:r1 toView:content];
    r8 = DY_SDK_CALL(CGRectGetMidX, r7, v30, r1, content);
    r9 = DY_SDK_CALL(CGRectGetMidY, r8, v30, r1, content);
    r10 = hook_or_fn_0x02cf4c(move, &local_0x30, r1, content);
    r11 = [self moved];
    r12 = [(id)r11 addObject:move];
    r13 = move.superview;
    if (!r13) goto label_0x023ef4;

label_0x023ec8: ;
    if (r13 == content) goto label_0x023ef4;
    r14 = [self allowOverflow:r13];
    r15 = [(id)r13 superview];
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

// [0x023fa4..0x023fc8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
