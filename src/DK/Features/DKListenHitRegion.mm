// ============================================================================
//  DKListenHitRegion.mm
//  Subsystem : DK / Features
//  Hierarchy : DKListenHitRegion : NSObject
//  Layout    : Binary Class @ 0x889878 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 5 methods, 42 helper/hook funcs
//  Pref Keys : DYInsChatUnreadTipGlass, DYInsChatUnreadTipGlassClear, DYInsListenFeedGlass, DYInsListenFeedGlassClear
//  Class Refs: AWEListenFeedContentFilterView, CAGradientLayer, DKChatGlassStore, DKListenHitLayer, NSArray, NSNumber, NSThread, UIControl (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4d4664..0x4d46b4] // Keys: DYInsChatUnreadTipGlass
DYVal hook_or_fn_0x4d4664(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x4d46a0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4d46a0;
    r2 = DKPrefBool(@"DYInsChatUnreadTipGlass", arg1, arg2, arg3);
    if ((r2 & 1)) goto label_0x4d4694;
    r3 = hook_or_fn_0x4e4be0(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x4d46a0;
    r4 = DYMsg(arg0, @selector(isViewLoaded));
    goto label_0x4d46a4;

label_0x4d46a0: ;
    return 0;

label_0x4d4694: ;
label_0x4d46a4: ;
    return (DYVal)DYVal();
}

// [0x4d46b4..0x4d4790] // Refs: DKChatGlassStore
DYVal hook_or_fn_0x4d46b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal v0, v2, v7;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4d4784;
    r2 = hook_or_fn_0x4d4790(arg0, g_data_0x891370, 0, 0);
    if (!r2) goto label_0x4d4780;
    r3 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r4 = DYMsg(r3, @selector(syncing));
    if ((r4 & 1)) goto label_0x4d4774;
    r5 = hook_or_fn_0x4e4c24(r4, g_data_0x891370, arg0, 1);
    r6 = hook_or_fn_0x501eb0(r2, g_data_0x891370, arg0, 1);
    r7 = DYMsg(r3, @selector(beginWithClear:style:), r5, r6);
    r8 = DYMsg(r3, @selector(clearBackingOfView:), arg0);
    r9 = DYMsg(r3, @selector(clearShadowOfView:), arg0);
    r10 = DYMsg(arg0, @selector(bounds));
    r11 = DYMsg(arg0, @selector(bounds));
    r12 = DYCallSDK(CGRectGetHeight, r11, g_data_0x891370, arg0, r6);
    r13 = DYMsg(r3, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), arg0, arg0, 0, 1, 0, v7, @selector(iconOnlyMode));
    r14 = DYMsg(r3, @selector(end));
    goto label_0x4d4784;

label_0x4d4780: ;
    r15 = DYMsg(v0, @selector(removeStoreForOwner:), v2);

label_0x4d4784: ;
    return arg0;

label_0x4d4774: ;
    return (DYVal)DYVal();
}

// [0x4d4790..0x4d480c]
DYVal hook_or_fn_0x4d4790(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x4e4b60(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4d47e4;
    r2 = DYMsg(arg1, @selector(addObject:), arg0);
    r3 = hook_or_fn_0x4e4be0(r1, arg1, arg0, arg3);
    if (!r3) goto label_0x4d47ec;
    r4 = DYMsg(arg0, @selector(bounds));
    r5 = DYCallSDK(CGRectIsEmpty, r4, arg1, arg0, arg3);
    goto label_0x4d47f0;

label_0x4d47e4: ;
    goto label_0x4d47f4;

label_0x4d47ec: ;
    return 0;

label_0x4d47f0: ;
label_0x4d47f4: ;
    return (DYVal)DYVal();
}

// [0x4d480c..0x4d4994] // Refs: DKChatGlassStore
DYVal hook_or_fn_0x4d480c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v0, v2, v7;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4d4988;
    r2 = hook_or_fn_0x4d4994(arg0, 26, 0, 0);
    if (!r2) goto label_0x4d4988;
    r3 = hook_or_fn_0x4d4790(arg0, g_data_0x891368, 0, 0);
    if (!r3) goto label_0x4d497c;
    r4 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r5 = DYMsg(r4, @selector(syncing));
    if ((r5 & 1)) goto label_0x4d4970;
    r6 = hook_or_fn_0x4d4b04(arg0, g_data_0x891368, arg0, 1);
    r7 = DYMsg(arg0, @selector(contentView));
    r8 = hook_or_fn_0x4e4c24(r7, g_data_0x891368, arg0, 1);
    r9 = hook_or_fn_0x501eb0(r3, g_data_0x891368, arg0, 1);
    r10 = DYMsg(r4, @selector(beginWithClear:style:), r8, r9);
    r11 = DYMsg(r4, @selector(clearBackingOfView:), arg0);
    r12 = DYMsg(r4, @selector(clearBackingOfView:), r7);
    r13 = hook_or_fn_0x4e49b0(arg0, "_backgroundContainer", r7, r9);
    r14 = DYMsg(r4, @selector(clearBackingOfView:), r13);
    r15 = hook_or_fn_0x4e49b0(arg0, "_blurView", r13, r9);
    r16 = DYMsg(r4, @selector(clearBackingOfView:), r15);
    r17 = DYMsg(r7, @selector(bounds));
    r18 = DYMsg(r4, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), arg0, r7, 0, 1, 0, v7, @selector(iconOnlyMode));
    r19 = DYMsg(r4, @selector(end));
    r20 = DYMsg(arg0, @selector(setClipsToBounds:), 0);
    r21 = DYMsg(arg0, @selector(layer));
    r22 = DYMsg(r21, @selector(setCornerRadius:), 0.0);
    goto label_0x4d4988;

label_0x4d497c: ;
    r23 = DYMsg(v0, @selector(removeStoreForOwner:), v2);
    r24 = hook_or_fn_0x4d4a0c(arg0);

label_0x4d4988: ;
    return arg0;

label_0x4d4970: ;
    return (DYVal)DYVal();
}

// [0x4d4994..0x4d4a0c]
DYVal hook_or_fn_0x4d4994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(superview));
    if (!r1) goto label_0x4d49f8;
    r2 = hook_or_fn_0x4e4978(r1, @"AWEIMQuickPhotoPickerView", arg2, arg3);
    if (r2) goto label_0x4d49f4;
    r3 = DYMsg(r1, @selector(superview));
    if (!r3) goto label_0x4d49f8;
    goto label_0x4d49c8;
    return r3;

label_0x4d49c8: ;
label_0x4d49f4: ;
label_0x4d49f8: ;
    return (DYVal)DYVal();
}

// [0x4d4a0c..0x4d4b04]
DYVal hook_or_fn_0x4d4a0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0;
    if (!arg0) goto label_0x4d4af8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf5c, arg2, arg3);
    if (!r1) goto label_0x4d4a60;
    r2 = DYMsg(r1, @selector(boolValue));
    r3 = DYMsg(arg0, @selector(setClipsToBounds:), r2);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf5c, 0, 1);

label_0x4d4a60: ;
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf5d);
    if (!r5) goto label_0x4d4aa8;
    r6 = DYMsg(r5, @selector(doubleValue));
    r7 = DYMsg(arg0, @selector(layer));
    r8 = DYMsg(r7, @selector(setCornerRadius:), d0);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf5d, 0, 1);

label_0x4d4aa8: ;
    r10 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf5e);
    if (!r10) goto label_0x4d4aec;
    r11 = DYMsg(arg0, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerCurve:), r10);
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf5e, 0, 1);

label_0x4d4af8: ;
    return arg0;

label_0x4d4aec: ;
    return (DYVal)DYVal();
}

// [0x4d4b04..0x4d4c30] // Refs: NSNumber
DYVal hook_or_fn_0x4d4b04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0;
    if (!arg0) goto label_0x4d4c24;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf5c, arg2, arg3);
    if (r1) goto label_0x4d4b6c;
    r2 = DYMsg(arg0, @selector(clipsToBounds));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r2);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf5c, r3, 1);

label_0x4d4b6c: ;
    r5 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf5d);
    if (r5) goto label_0x4d4bcc;
    r6 = DYMsg(arg0, @selector(layer));
    r7 = DYMsg(r6, @selector(cornerRadius));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf5d, r8, 1);

label_0x4d4bcc: ;
    r10 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bf5e);
    if (r10) goto label_0x4d4c24;
    r11 = DYMsg(arg0, @selector(layer));
    r12 = DYMsg(r11, @selector(cornerCurve));
    r13 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bf5e, r12, 1);

label_0x4d4c24: ;
    return arg0;
}

// [0x4d4c30..0x4d4e94] // Refs: DKChatGlassStore
DYVal hook_or_fn_0x4d4c30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x0;
    DYVal v0, v2, v30, v7;
    double d8 = 0.0;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4d4e7c;
    r2 = hook_or_fn_0x4d4994(arg0, 26, 0, 0);
    if (!r2) goto label_0x4d4e7c;
    r3 = hook_or_fn_0x4d4790(arg0, g_data_0x891360, 0, 0);
    r4 = DYMsg(arg0, @selector(contentView));
    if (!r3) goto label_0x4d4e54;
    r5 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r6 = DYMsg(r5, @selector(syncing));
    if ((r6 & 1)) goto label_0x4d4e48;
    r7 = hook_or_fn_0x4d4b04(arg0, g_data_0x891360, arg0, 1);
    r8 = hook_or_fn_0x4d4b04(r4, g_data_0x891360, arg0, 1);
    r9 = hook_or_fn_0x4e4c24(r8, g_data_0x891360, arg0, 1);
    r10 = hook_or_fn_0x501eb0(r3, g_data_0x891360, arg0, 1);
    r11 = DYMsg(r5, @selector(beginWithClear:style:), r9, r10);
    r12 = DYMsg(r5, @selector(clearBackingOfView:), arg0);
    r13 = DYMsg(r5, @selector(clearBackingOfView:), r4);
    r14 = DYMsg(arg0, @selector(bounds));
    r15 = DYMsg(r5, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), arg0, arg0, 0, 1, 0, v7, @selector(iconOnlyMode));
    r16 = hook_or_fn_0x4e49b0(arg0, "_livePhotoTag", arg0, arg0);
    if (!r16) goto label_0x4d4d90;
    r17 = DYMsg(r16, @selector(bounds));
    r18 = DYCallSDK(CGRectIsEmpty, r17, "_livePhotoTag", arg0, arg0);
    if ((r18 & 1)) goto label_0x4d4d90;
    r19 = DYMsg(r5, @selector(clearBackingOfView:), r16);
    r20 = DYMsg(r16, @selector(bounds));
    r21 = DYMsg(r16, @selector(bounds));
    r22 = DYCallSDK(CGRectGetHeight, r21, "_livePhotoTag", r16, arg0);
    r23 = DYMsg(r5, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), r16, r16, 0, 0, 0, v7, @selector(iconOnlyMode));
    r24 = DYMsg(r5, @selector(end));
    r25 = DYMsg(arg0, @selector(setClipsToBounds:), 0);
    r26 = DYMsg(arg0, @selector(layer));
    r27 = DYMsg(r26, @selector(setCornerRadius:), 0.0);
    r28 = DYMsg(arg0, @selector(bounds));
    r29 = DYCallSDK(CGRectGetWidth, r28, "_livePhotoTag", 0, r16);
    r30 = DYMsg(arg0, @selector(bounds));
    r31 = DYCallSDK(CGRectGetHeight, r30, "_livePhotoTag", 0, r16);
    if (d8 <= 8) goto label_0x4d4e44;
    r32 = DYCallSDK(CGAffineTransformMakeScale, r31, "_livePhotoTag", 0, r16);
    r33 = hook_or_fn_0x02cf4c(r4, &local_0x0, 0, r16);
    r34 = DYMsg(r4, @selector(setClipsToBounds:), 1);
    r35 = DYMsg(r4, @selector(layer));
    r36 = DYMsg(r35, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r37 = DYMsg(r4, @selector(layer));
    r38 = DYMsg(r37, @selector(setCornerRadius:), 0.0);
    goto label_0x4d4e78;

label_0x4d4e54: ;
    r39 = DYMsg(v0, @selector(removeStoreForOwner:), v2);
    r40 = hook_or_fn_0x02cf4c(r4, &local_0x0);
    r41 = hook_or_fn_0x4d4a0c(arg0, &local_0x0);
    r42 = hook_or_fn_0x4d4a0c(r4, &local_0x0);
    return v30;

label_0x4d4d90: ;
label_0x4d4e44: ;
label_0x4d4e48: ;
label_0x4d4e78: ;
label_0x4d4e7c: ;
    return (DYVal)DYVal();
}

// [0x4d4e94..0x4d5030] // Refs: DKChatGlassStore
DYVal hook_or_fn_0x4d4e94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4d5018;
    r2 = hook_or_fn_0x4d4790(arg0, g_data_0x891358, 0, 0);
    r3 = DYMsg(arg0, @selector(superview));
    if (!r2) goto label_0x4d500c;
    if (!r3) goto label_0x4d500c;
    r4 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r5 = DYMsg(r4, @selector(syncing));
    if ((r5 & 1)) goto label_0x4d5004;
    r6 = hook_or_fn_0x4e49b0(arg0, "_collectionView", arg0, 1);
    r7 = hook_or_fn_0x4e4c24(r6, "_collectionView", arg0, 1);
    r8 = hook_or_fn_0x501eb0(r2, "_collectionView", arg0, 1);
    r9 = DYMsg(r4, @selector(beginWithClear:style:), r7, r8);
    r10 = DYMsg(r4, @selector(clearBackingOfView:), arg0);
    r11 = DYMsg(r4, @selector(clearBackingOfView:), r6);
    r12 = DYMsg(r4, @selector(end));
    r13 = DYMsg(r6, @selector(visibleCells));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r14) goto label_0x4d4ff8;

label_0x4d4fa0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x4d4fb0;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x4d4fb0: ;
    r16 = hook_or_fn_0x4e4978(v8[0], @"AWEIMAssetListCollectionViewCell");
    if (!r16) goto label_0x4d4fd0;
    r17 = hook_or_fn_0x4d4c30(v8[0], @"AWEIMAssetListCollectionViewCell");
    goto label_0x4d4fe4;
    r18 = hook_or_fn_0x4e4978(v8[0], @"AWEIMPhotoAddMoreCollectionViewCell");
    if (!r18) goto label_0x4d4fe4;
    r19 = hook_or_fn_0x4d480c(v8[0], @"AWEIMPhotoAddMoreCollectionViewCell");
    if ((0 + 1) < r14) goto label_0x4d4fa4;
    r20 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r20) goto label_0x4d4fa0;
    goto label_0x4d5010;
    r21 = DYMsg(r4, @selector(removeStoreForOwner:), arg0);
    if (stack_chk_guard != v8) goto label_0x4d502c;
    return arg0;

label_0x4d502c: ;

label_0x4d4fa4: ;
label_0x4d4fd0: ;
label_0x4d4fe4: ;
label_0x4d4ff8: ;
label_0x4d5004: ;
label_0x4d500c: ;
label_0x4d5010: ;
label_0x4d5018: ;
    return (DYVal)DYVal();
}

// [0x4d5030..0x4d5190] // Refs: DKChatGlassStore
DYVal hook_or_fn_0x4d5030(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v0, v2, v3, v7, v8;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4d5184;
    r2 = hook_or_fn_0x4d4790(arg0, g_data_0x891350, 0, 0);
    if (!r2) goto label_0x4d50c8;
    r3 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r4 = DYMsg(r3, @selector(syncing));
    if ((r4 & 1)) goto label_0x4d517c;
    r5 = hook_or_fn_0x4e49b0(arg0, "_blurView", arg0, 1);
    r6 = DYMsg(r5, @selector(superview));
    if (!r6) goto label_0x4d50d0;
    goto label_0x4d50e4;

label_0x4d50c8: ;
    r7 = DYMsg(v0, @selector(removeStoreForOwner:), v2);
    goto label_0x4d5184;

label_0x4d50d0: ;
    r8 = DYMsg(arg0, @selector(contentView));
    r9 = DYMsg(arg0, @selector(bounds));
    r10 = DYMsg(arg0, @selector(convertRect:toView:), r8, v3);
    r11 = hook_or_fn_0x4e4c24(r10, r8);
    r12 = hook_or_fn_0x501eb0(r2, r8);
    r13 = DYMsg(r3, @selector(beginWithClear:style:), r11, r12);
    r14 = DYMsg(r3, @selector(clearBackingOfView:), r5);
    r15 = hook_or_fn_0x4e49b0(arg0, "_backgroundAboveView", r5, r12);
    r16 = DYMsg(r3, @selector(clearBackingOfView:), r15);
    r17 = DYCallSDK(CGRectGetHeight, r15, "_backgroundAboveView", r15, r12);
    r18 = DYMsg(r3, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), arg0, r8, 0, 1, 0, v7, v8);
    r19 = DYMsg(r3, @selector(end));

label_0x4d5184: ;
    return arg0;

label_0x4d50e4: ;
label_0x4d517c: ;
    return (DYVal)DYVal();
}

// [0x4d5190..0x4d51e8] // GlobalBlock struct @ 0x750798 | Keys: DYInsChatUnreadTipGlass, DYInsChatUnreadTipGlassClear
DYVal __global_block_invoke_0x4d5190(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c4244(@"DYInsChatUnreadTipGlass", @"DYInsChatUnreadTipGlassClear", @"右上角未读提示", __global_block_0x4d51e8);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsChatUnreadTipGlassClear", @"右上角未读提示", __global_block_0x4d51e8);
    return r1;
}

// [0x4d51e8..0x4d51ec] // GlobalBlock struct @ 0x7507b8
DYVal __global_block_invoke_0x4d51e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4d51ec(arg0, arg1, arg2, arg3);
}

// [0x4d51ec..0x4d54c8] // Refs: NSThread
DYVal hook_or_fn_0x4d51ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x0, local_0x100, local_0x140, local_0x188, local_0x208, local_0x288, local_0x308, local_0x388, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x4d5498;
    r2 = DYMsg(g_data_0x891350, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xb8), 16);
    if (!r3) goto label_0x4d527c;

label_0x4d5244: ;

label_0x4d5248: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d5258;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x4d5258: ;
    r5 = hook_or_fn_0x4d5030(v8[0]);
    if ((0 + 1) < r3) goto label_0x4d5248;
    r6 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xb8), 16);
    if (r6) goto label_0x4d5244;
    r7 = DYMsg(g_data_0x891358, @selector(allObjects));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x388, 16);
    if (!r8) goto label_0x4d52ec;

label_0x4d52b0: ;

label_0x4d52b4: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d52c4;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x4d52c4: ;
    r10 = hook_or_fn_0x4d4e94(v8[0]);
    if ((0 + 1) < r8) goto label_0x4d52b4;
    r11 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x388, 16);
    if (r11) goto label_0x4d52b0;
    r12 = DYMsg(g_data_0x891360, @selector(allObjects));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x308, 16);
    if (!r13) goto label_0x4d5354;

label_0x4d5320: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d5330;
    r14 = DYCallSDK(objc_enumerationMutation, r12);
    r15 = hook_or_fn_0x4d4c30((*DYVal(v8))[0]);
    if ((0 + 1) < r13) goto label_0x4d5324;
    r16 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x308, 16);
    if (r16) goto label_0x4d5320;
    r17 = DYMsg(g_data_0x891368, @selector(allObjects));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x288, 16);
    if (!r18) goto label_0x4d53b8;

label_0x4d5384: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d5394;
    r19 = DYCallSDK(objc_enumerationMutation, r17);
    r20 = hook_or_fn_0x4d480c((*DYVal(v8))[0]);
    if ((0 + 1) < r18) goto label_0x4d5388;
    r21 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x288, 16);
    if (r21) goto label_0x4d5384;
    r22 = DYMsg(g_data_0x891370, @selector(allObjects));
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x208, 16);
    if (!r23) goto label_0x4d5420;

label_0x4d53ec: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d53fc;
    r24 = DYCallSDK(objc_enumerationMutation, r22);
    r25 = hook_or_fn_0x4d46b4((*DYVal(v8))[0]);
    if ((0 + 1) < r23) goto label_0x4d53f0;
    r26 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x208, 16);
    if (r26) goto label_0x4d53ec;
    r27 = DYMsg(g_data_0x891378, @selector(allObjects));
    r28 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x188, 16);
    if (!r28) goto label_0x4d5480;

label_0x4d544c: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d545c;
    r29 = DYCallSDK(objc_enumerationMutation, r27);
    r30 = hook_or_fn_0x4d4510((*DYVal(v8))[0]);
    if ((0 + 1) < r28) goto label_0x4d5450;
    r31 = DYMsg(r27, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x188, 16);
    if (r31) goto label_0x4d544c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4d54c4;
    return r27;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4d54c4;
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x4d54c8, &local_0x0, &local_0x188);

label_0x4d54c4: ;

label_0x4d527c: ;
label_0x4d52ec: ;
label_0x4d5324: ;
label_0x4d5330: ;
label_0x4d5354: ;
label_0x4d5388: ;
label_0x4d5394: ;
label_0x4d53b8: ;
label_0x4d53f0: ;
label_0x4d53fc: ;
label_0x4d5420: ;
label_0x4d5450: ;
label_0x4d545c: ;
label_0x4d5480: ;
label_0x4d5498: ;
    return (DYVal)DYVal();
}

// [0x4d54c8..0x4d54cc] // GlobalBlock struct @ 0x750778
DYVal __global_block_invoke_0x4d54c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4d51ec(arg0, arg1, arg2, arg3);
}

// [0x4d556c..0x4d56e8] // Keys: DYInsListenFeedGlass | Refs: NSNumber
DYVal hook_or_fn_0x4d556c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v2, v30;
    double d0 = 0.0, d11 = 0.0, d2 = 0.0;
    return (g_data_0x891468)(arg0, arg1, arg2, v30);
    r1 = DYCallSDK(objc_getAssociatedObject, arg2, 0x88bf60, arg2, v30);
    r2 = hook_or_fn_0x02b0e4(r1, 0x88bf60, arg2, v30);
    if (!r2) goto label_0x4d5680;
    r3 = DKPrefBool(@"DYInsListenFeedGlass", 0x88bf60, arg2, v30);
    if (!(r3 & 1)) goto label_0x4d5680;
    r4 = DYMsg(arg2, @selector(frame));
    r5 = DYCallSDK(CGRectGetMinY, r4, 0x88bf60, arg2, v30);
    if (d0 <= 0.0) goto label_0x4d56d4;
    r6 = DYMsg(arg2, @selector(setFrame:), CGRectMake(d0, 0.0, d2, (d0 + d11)));
    if (r1) goto label_0x4d56d4;
    r7 = DYMsg(arg2, @selector(contentInsetAdjustmentBehavior));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r7);
    r9 = DYCallSDK(objc_setAssociatedObject, arg2, 0x88bf61, r8, 1);
    r10 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r11 = DYCallSDK(objc_setAssociatedObject, arg2, 0x88bf60, r10, 1);
    r12 = DYMsg(arg2, @selector(setContentInsetAdjustmentBehavior:), 2);
    r13 = DYMsg(arg2, @selector(contentOffset));
    r14 = DYMsg(arg2, @selector(contentInset));
    r15 = DYMsg(arg2, @selector(setContentInset:), 2);
    r16 = DYMsg(arg2, @selector(setVerticalScrollIndicatorInsets:), 2);
    r17 = DYMsg(arg2, @selector(setContentOffset:), 2);
    goto label_0x4d56d4;

label_0x4d5680: ;
    if (!r1) goto label_0x4d56d4;
    r18 = DYMsg(arg2, @selector(contentInset));
    r19 = DYMsg(r1, @selector(doubleValue));
    r20 = DYMsg(arg2, @selector(setContentInset:), v2);
    r21 = DYMsg(arg2, @selector(setVerticalScrollIndicatorInsets:), v2);
    r22 = DYCallSDK(objc_getAssociatedObject, arg2, 0x88bf61);
    r23 = DYMsg(r22, @selector(integerValue));
    r24 = DYMsg(arg2, @selector(setContentInsetAdjustmentBehavior:), r23);
    r25 = DYCallSDK(objc_setAssociatedObject, arg2, 0x88bf60, 0, 1);
    return arg2;

label_0x4d56d4: ;
    return (DYVal)DYVal();
}

// [0x4d56e8..0x4d575c]
DYVal hook_or_fn_0x4d56e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    return (g_data_0x891470)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(g_data_0x891458, @selector(addObject:), arg0);
    r2 = DYMsg(arg0, @selector(view));
    r3 = DYMsg(arg0, @selector(backButton));
    r4 = DYMsg(arg0, @selector(titleLabel));
    r5 = hook_or_fn_0x4d5804(r2, r3, r4, arg3);
    return r2;
}

// [0x4d575c..0x4d5804] // Refs: NSNumber
DYVal hook_or_fn_0x4d575c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x4d57f8;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88bd31, arg2, arg3);
    if (!arg1) goto label_0x4d57d8;
    if (r1) goto label_0x4d57c8;
    r2 = DYMsg(arg0, @selector(clipsToBounds));
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r2);
    r4 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd31, r3, 1);
    r5 = DYMsg(arg0, @selector(clipsToBounds));
    if (!r5) goto label_0x4d57f4;
    r6 = DYMsg(arg0, @selector(setClipsToBounds:), 0);
    goto label_0x4d57f4;

label_0x4d57d8: ;
    if (!r1) goto label_0x4d57f4;
    r7 = DYMsg(r1, @selector(boolValue));
    r8 = DYMsg(arg0, @selector(setClipsToBounds:), r7);
    r9 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88bd31, 0, 1);

label_0x4d57f8: ;
    return arg0;

label_0x4d57c8: ;
label_0x4d57f4: ;
    return (DYVal)DYVal();
}

// [0x4d5804..0x4d5dd0] // Keys: DYInsListenFeedGlass, DYInsListenFeedGlassClear | Refs: DKChatGlassStore, DKListenHitLayer, NSArray, UIControl
DYVal hook_or_fn_0x4d5804(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71;
    DYVal local_0x40, local_0x70, local_0xb0, local_0xb8, local_0xc0;
    DYVal stack_chk_guard, v3, v5, v7, v8;
    r1 = hook_or_fn_0x038560(arg2, 26, 0, 0);
    if (!r1) goto label_0x4d59a8;
    r2 = hook_or_fn_0x02b0e4(r1, 26, 0, 0);
    if (!r2) goto label_0x4d5930;
    r3 = DKPrefBool(@"DYInsListenFeedGlass", 26, 0, 0);
    if (!(r3 & 1)) goto label_0x4d5930;
    if (!arg1) goto label_0x4d59a8;
    r4 = DYMsg(arg1, @selector(isHidden));
    if ((r4 & 1)) goto label_0x4d59a8;
    r5 = DYMsg(arg1, @selector(superview));
    if (r5 != arg0) goto label_0x4d59a8;
    r6 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r7 = DYMsg(r6, @selector(syncing));
    if ((r7 & 1)) goto label_0x4d5dc4;
    r8 = DYMsg(objc_getClass("DKListenHitLayer"), @selector(layerInHost:create:), arg0, 1);
    if (!arg2) goto label_0x4d590c;
    r9 = DYMsg(arg0, @selector(subviews));
    r10 = DYMsg(r9, @selector(indexOfObject:), arg2);
    r11 = DYMsg(arg0, @selector(subviews));
    r12 = DYMsg(r11, @selector(indexOfObject:), arg1);
    if (r10 >= r12) goto label_0x4d590c;

label_0x4d590c: ;
    r13 = DYMsg(r8, @selector(superview));
    if (r13 == arg0) goto label_0x4d59c4;
    goto label_0x4d5a0c;
    r14 = DYMsg(r9[0xd28], @selector(storeForOwner:create:), arg0, 0);
    if (!r14) goto label_0x4d5998;
    r15 = DYMsg(r9[0xd28], @selector(removeStoreForOwner:), arg0);
    r16 = DYMsg(r8[0xf0], @selector(removeFromHost:), arg0);
    r17 = hook_or_fn_0x02cf4c(arg1, &local_0xc0, arg0, 0);
    r18 = hook_or_fn_0x02cf4c(arg2, &local_0xc0, arg0, 0);

label_0x4d59a4: ;
    if (stack_chk_guard != v8) goto label_0x4d5dcc;
    return arg0;

label_0x4d59c4: ;
    r19 = DYMsg(arg0, @selector(subviews));
    r20 = DYMsg(r19, @selector(indexOfObject:), r8);
    r21 = DYMsg(arg0, @selector(subviews));
    r22 = DYMsg(r21, @selector(indexOfObject:), arg2);
    if (r20 <= r22) goto label_0x4d5a18;
    r23 = DYMsg(arg0, @selector(insertSubview:belowSubview:), r8, arg2);

label_0x4d5a18: ;
    r24 = DYMsg(r8, @selector(removeAllRegions));
    r25 = DKPrefBool(@"DYInsListenFeedGlassClear");
    r26 = DYMsg(objc_getClass("CGAffineTransformIdentity"), @selector(beginWithClear:style:), r25, 0);
    r27 = hook_or_fn_0x02cef0(arg1, r25, 0);
    r28 = DYCallSDK(CGRectGetMidY, r27, r25, 0);
    r29 = DYMsg(objc_getClass("CGAffineTransformIdentity"), @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), arg1, r8, 0, 1, 0, v7, 0x4046000000000000);
    r30 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb8, 1);
    r31 = DYMsg(r8, @selector(addRegionForGlass:targets:), r29, r30);
    r32 = DYCallSDK(CGRectGetMidX, r30, r29, r30);
    r33 = DYCallSDK(CGRectGetMidY, r32, r29, r30);
    r34 = DYMsg(arg1, @selector(imageView));
    r35 = DYMsg(r34, @selector(image));
    if (!r35) goto label_0x4d5b08;
    r36 = DYMsg(arg1, @selector(imageView));
    goto label_0x4d5b0c;

label_0x4d5b08: ;
    if (!0) goto label_0x4d5b28;

label_0x4d5b18: ;
    r37 = hook_or_fn_0x02b334(0);
    goto label_0x4d5bec;

label_0x4d5b28: ;
    r38 = DYMsg(arg1, @selector(subviews));
    r39 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xc0, 16);
    if (!r39) goto label_0x4d5bb8;

label_0x4d5b5c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d5b6c;
    r40 = DYCallSDK(objc_enumerationMutation, r38);

label_0x4d5b6c: ;
    r41 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r42 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r41);
    if (!(r42 & 1)) goto label_0x4d5b9c;
    r43 = DYMsg(v8[0], @selector(image));
    if (r43) goto label_0x4d5bc8;
    if ((0 + 1) < r39) goto label_0x4d5b60;
    r44 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xc0, 16);
    if (r44) goto label_0x4d5b5c;
    goto label_0x4d5bdc;
    if (v8[0]) goto label_0x4d5b18;

label_0x4d5bdc: ;
    r45 = DYCallSDK(CGRectIsNull);
    if (!r45) goto label_0x4d5c00;
    r46 = DYMsg(arg1, @selector(bounds));
    goto label_0x4d5c0c;

label_0x4d5c00: ;
    r47 = DYMsg(0, @selector(convertRect:toView:), arg1, v3);

label_0x4d5c0c: ;
    r48 = hook_or_fn_0x02cef0(arg1);
    r49 = DYCallSDK(CGRectGetMinX, r48);
    r50 = DYCallSDK(CGRectGetMidX, r49);
    r51 = DYCallSDK(CGRectGetMinY, r50);
    r52 = DYCallSDK(CGRectGetMidY, r51);
    r53 = DYCallSDK(CGAffineTransformMakeTranslation, r52);
    r54 = hook_or_fn_0x02cf4c(arg1, &local_0x40);
    if (!arg2) goto label_0x4d5db4;
    r55 = DYMsg(arg2, @selector(isHidden));
    if ((r55 & 1)) goto label_0x4d5db4;
    r56 = hook_or_fn_0x02cef0(arg2, &local_0x40);
    r57 = DYCallSDK(CGRectGetWidth, r56, &local_0x40);
    r58 = DYMsg(arg0, @selector(bounds));
    r59 = DYCallSDK(CGRectGetMidX, r58, &local_0x40);
    r60 = DYCallSDK(CGRectGetMidY, r59, &local_0x40);
    r61 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r62 = DYCallSDK(objc_opt_isKindOfClass, arg2, r61);
    r63 = DYMsg((0 + 1), @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), arg2, @selector(iconOnlyMode), 0, v5, 0, v7, 0x4046000000000000);
    r64 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r65 = DYCallSDK(objc_opt_isKindOfClass, arg2, r64, arg2, @selector(iconOnlyMode));
    if (!(r65 & 1)) goto label_0x4d5d84;
    r66 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb0, 1);
    r67 = DYMsg(@selector(iconOnlyMode), @selector(addRegionForGlass:targets:), r63, r66);
    r68 = DYCallSDK(CGRectGetMinX, r66, r64, r63, r66);
    r69 = DYCallSDK(CGAffineTransformMakeTranslation, r68, r64, r63, r66);
    r70 = hook_or_fn_0x02cf4c(arg2, &local_0xc0, r63, r66);
    r71 = DYMsg((0 + 1), @selector(end));

label_0x4d5dc4: ;
    goto label_0x4d59a4;

label_0x4d5dcc: ;

label_0x4d5930: ;
label_0x4d5998: ;
label_0x4d59a8: ;
label_0x4d5a0c: ;
label_0x4d5b0c: ;
label_0x4d5b60: ;
label_0x4d5b9c: ;
label_0x4d5bb8: ;
label_0x4d5bc8: ;
label_0x4d5bec: ;
label_0x4d5d84: ;
label_0x4d5db4: ;
    return (DYVal)DYVal();
}

// [0x4d5f04..0x4d5f34]
DYVal hook_or_fn_0x4d5f04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x891490)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(g_data_0x891478, @selector(addObject:), arg0);
    return hook_or_fn_0x4d63c8(arg0, arg1, arg0, arg3);
}

// [0x4d5f34..0x4d5fa0]
DYVal hook_or_fn_0x4d5f34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v0;
    r1 = (g_data_0x891498)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4d6308(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4d5f98;
    r3 = DYMsg(arg0, @selector(contentFilterContainerView));
    r4 = DYMsg(r3, @selector(setMaskView:), 0);
    if (!arg2) goto label_0x4d5f94;
    r5 = DYMsg(r3, @selector(setAlpha:), 0.0);
    r6 = hook_or_fn_0x4d6330(&local_0x0, arg0, 0, arg3);
    r7 = DYMsg(r3, @selector(setTransform:), &local_0x0);

label_0x4d5f98: ;
    return v0;

label_0x4d5f94: ;
    return (DYVal)DYVal();
}

// [0x4d5fa0..0x4d6020]
DYVal hook_or_fn_0x4d5fa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x30;
    DYVal v0;
    r1 = (g_data_0x8914a0)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x4d6308(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4d6018;
    r3 = DYMsg(arg0, @selector(contentFilterContainerView));
    r4 = DYMsg(r3, @selector(setAlpha:), 0.0);
    if (!arg2) goto label_0x4d6000;
    goto label_0x4d600c;

label_0x4d6000: ;
    r5 = hook_or_fn_0x4d6330(&local_0x30, arg0);
    r6 = DYMsg(r3, @selector(setTransform:), &local_0x0);

label_0x4d6018: ;
    return v0;

label_0x4d600c: ;
    return (DYVal)DYVal();
}

// [0x4d6020..0x4d6064]
DYVal hook_or_fn_0x4d6020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = (g_data_0x8914a8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(contentFilterContainerView));
    r3 = DYMsg(r2, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x4d6064..0x4d6098]
DYVal hook_or_fn_0x4d6064(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x8914b8)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x891480, @selector(addObject:), arg0);
    return hook_or_fn_0x4d60cc(arg0, arg1, arg0, arg3);
}

// [0x4d6098..0x4d60cc]
DYVal hook_or_fn_0x4d6098(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x8914c0)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x891480, @selector(addObject:), arg0);
    return hook_or_fn_0x4d60cc(arg0, arg1, arg0, arg3);
}

// [0x4d60cc..0x4d6308] // Keys: DYInsListenFeedGlassClear | Refs: AWEListenFeedContentFilterView, CAGradientLayer, DKChatGlassStore
DYVal hook_or_fn_0x4d60cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v7, v8;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4d62ec;
    r2 = hook_or_fn_0x4d6308(r1, 26, 0, 0);
    r3 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, r2);
    if (!r3) goto label_0x4d62e8;
    r4 = DYMsg(r3, @selector(syncing));
    if ((r4 & 1)) goto label_0x4d62e8;
    if (!r2) goto label_0x4d6148;
    r5 = DKPrefBool(@"DYInsListenFeedGlassClear", 26, arg0, r2);
    r6 = DYMsg(r3, @selector(beginWithClear:style:), r5, 0);

label_0x4d6148: ;
    r7 = DYMsg(arg0, @selector(contentFilterScrollView));
    r8 = DYMsg(r7, @selector(subviews));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (!r9) goto label_0x4d62bc;

label_0x4d61a0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d61b4;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x4d61b4: ;
    r11 = DYCallSDK(objc_opt_isKindOfClass, v8[0], DYCallSDK(objc_getClass, "AWEListenFeedContentFilterView"));
    if (!(r11 & 1)) goto label_0x4d62a4;
    r12 = DYMsg(v8[0], @selector(layer));
    r13 = DYMsg(r12, @selector(sublayers));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r14) goto label_0x4d6250;

label_0x4d6208: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4d6218;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x4d6218: ;
    r16 = DYMsg(objc_getClass("CAGradientLayer"), @selector(class));
    r17 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r16);
    if (!(r17 & 1)) goto label_0x4d6238;
    r18 = DYMsg(v8[0], @selector(setHidden:), r2);
    if ((0 + 1) < r14) goto label_0x4d620c;
    r19 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r19) goto label_0x4d6208;
    if (!r2) goto label_0x4d62a4;
    r20 = DYMsg(v8[0], @selector(bounds));
    r21 = DYMsg(v8[0], @selector(layer));
    r22 = DYMsg(r21, @selector(cornerRadius));
    r23 = DYMsg(r3, @selector(placeGlassFor:in:frame:shape:radius:interactive:tint:), v8[0], v8[0], 0, 1, 0, v7, v8);
    if ((0 + 1) < DYCallSDK(objc_getClass, "AWEListenFeedContentFilterView")) goto label_0x4d61a8;
    r24 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0x100), 16);
    if (r24) goto label_0x4d61a0;
    if (!r2) goto label_0x4d62d4;
    r25 = DYMsg(r3, @selector(end));
    goto label_0x4d62e8;

label_0x4d62d4: ;
    r26 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(removeStoreForOwner:), arg0);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4d6304;
    return arg0;

label_0x4d6304: ;

label_0x4d61a8: ;
label_0x4d620c: ;
label_0x4d6238: ;
label_0x4d6250: ;
label_0x4d62a4: ;
label_0x4d62bc: ;
label_0x4d62e8: ;
label_0x4d62ec: ;
    return (DYVal)DYVal();
}

// [0x4d6308..0x4d6330] // Keys: DYInsListenFeedGlass
DYVal hook_or_fn_0x4d6308(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4d6328;
    return DKPrefBool(@"DYInsListenFeedGlass", arg1, arg2, arg3);

label_0x4d6328: ;
    return v0;
}

// [0x4d6330..0x4d63c8]
DYVal hook_or_fn_0x4d6330(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg1, @selector(contentFilterContainerView));
    r2 = DYMsg(arg1, @selector(titleButton));
    r3 = DYMsg(r2, @selector(frame));
    r4 = DYCallSDK(CGRectGetMaxY, r3, arg1, arg2, arg3);
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYCallSDK(CGRectGetMidY, r5, arg1, arg2, arg3);
    *arg0 = 0x3fed70a3d70a3d71;
    *(arg0 + 0x28) = ((d8 - d0) * 0.08);
    return r1;
}

// [0x4d63c8..0x4d6494]
DYVal hook_or_fn_0x4d63c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30;
    r1 = DYMsg(arg0, @selector(titleButton));
    r2 = DYMsg(arg0, @selector(secondPageTitleLabel));
    if (!r1) goto label_0x4d6448;
    r3 = DYMsg(r1, @selector(isHidden));
    if ((r3 & 1)) goto label_0x4d6448;
    r4 = DYMsg(arg0, @selector(titleArrowImageView));
    r5 = DYMsg(r4, @selector(frame));
    r6 = DYCallSDK(CGRectGetMaxX, r5, v30, arg2, arg3);
    r7 = DYMsg(r1, @selector(bounds));
    r8 = DYCallSDK(CGRectGetWidth, r7, v30, arg2, arg3);

label_0x4d6448: ;
    r9 = DYMsg(arg0, @selector(view));
    r10 = DYMsg(arg0, @selector(backButton));
    r11 = hook_or_fn_0x4d5804(r9, r10, r1);
    return arg0;
}

// [0x4d6494..0x4d64fc] // GlobalBlock struct @ 0x7507d8 | Keys: DYInsListenFeedGlass, DYInsListenFeedGlassClear
DYVal __global_block_invoke_0x4d6494(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x4c4244(@"DYInsListenFeedGlass", @"DYInsListenFeedGlassClear", @"听抖音液态玻璃", __global_block_0x4d64fc);
    r2 = hook_or_fn_0x4c30b8(r1, @"DYInsListenFeedGlassClear", @"听抖音液态玻璃", __global_block_0x4d64fc);
    r3 = hook_or_fn_0x4c31b0(r2, @"DYInsListenFeedGlassClear", @"听抖音液态玻璃", __global_block_0x4d64fc);
    return r1;
}

// [0x4d64fc..0x4d67a8] // GlobalBlock struct @ 0x7507f8
DYVal __global_block_invoke_0x4d64fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(g_data_0x891478, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r2) goto label_0x4d6568;

label_0x4d653c: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d654c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x4d63c8((*DYVal(v8))[0]);
    if ((0 + 1) < r2) goto label_0x4d6540;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r5) goto label_0x4d653c;
    r6 = DYMsg(g_data_0x891480, @selector(allObjects));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r7) goto label_0x4d65c4;

label_0x4d6594: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d65a4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = hook_or_fn_0x4d60cc((*DYVal(v8))[0]);
    if ((0 + 1) < r7) goto label_0x4d6598;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r10) goto label_0x4d6594;
    r11 = DYMsg(g_data_0x8914c8, @selector(allObjects));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (!r12) goto label_0x4d661c;

label_0x4d65f0: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d6600;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = hook_or_fn_0x4d6cac((*DYVal(v8))[0]);
    if ((0 + 1) < r12) goto label_0x4d65f4;
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xc8), 16);
    if (r15) goto label_0x4d65f0;
    r16 = DYMsg(g_data_0x8914d0, @selector(allObjects));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r17) goto label_0x4d6678;

label_0x4d6648: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d6658;
    r18 = DYCallSDK(objc_enumerationMutation, r16);
    r19 = hook_or_fn_0x4d6974((*DYVal(v8))[0]);
    if ((0 + 1) < r17) goto label_0x4d664c;
    r20 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r20) goto label_0x4d6648;
    r21 = DYMsg(g_data_0x891320, @selector(allObjects));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (!r22) goto label_0x4d66d4;

label_0x4d66a4: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d66b4;
    r23 = DYCallSDK(objc_enumerationMutation, r21);
    r24 = hook_or_fn_0x4d28e0((*DYVal(v8))[0]);
    if ((0 + 1) < r22) goto label_0x4d66a8;
    r25 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (r25) goto label_0x4d66a4;
    r26 = DYMsg(g_data_0x891458, @selector(allObjects));
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (!r27) goto label_0x4d6790;

label_0x4d6704: ;
    if ((*DYVal(v8)) == g_data_0x891000) goto label_0x4d6714;
    r28 = DYCallSDK(objc_enumerationMutation, r26);

label_0x4d6714: ;
    r29 = DYMsg(v8[0], @selector(view));
    r30 = DYMsg(r29, @selector(setNeedsLayout));
    r31 = DYMsg(v8[0], @selector(view));
    r32 = DYMsg(v8[0], @selector(backButton));
    r33 = DYMsg(v8[0], @selector(titleLabel));
    r34 = hook_or_fn_0x4d5804(r31, r32, r33);
    if ((0 + 1) < r27) goto label_0x4d6708;
    r35 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xc8), 16);
    if (r35) goto label_0x4d6704;
    if (stack_chk_guard != v8) goto label_0x4d67a4;
    return r26;

label_0x4d67a4: ;

label_0x4d6540: ;
label_0x4d654c: ;
label_0x4d6568: ;
label_0x4d6598: ;
label_0x4d65a4: ;
label_0x4d65c4: ;
label_0x4d65f4: ;
label_0x4d6600: ;
label_0x4d661c: ;
label_0x4d664c: ;
label_0x4d6658: ;
label_0x4d6678: ;
label_0x4d66a8: ;
label_0x4d66b4: ;
label_0x4d66d4: ;
label_0x4d6708: ;
label_0x4d6790: ;
    return (DYVal)DYVal();
}

// [0x4d68a0..0x4d68d0]
DYVal hook_or_fn_0x4d68a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x8914e0)(arg0, arg1, arg2, arg3);
    r1 = DYMsg(g_data_0x8914c8, @selector(addObject:), arg0);
    return hook_or_fn_0x4d6cac(arg0, arg1, arg0, arg3);
}

// [0x4d68d0..0x4d6908]
DYVal hook_or_fn_0x4d68d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4d6a1c(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4d68f4;
    return r1;

label_0x4d68f4: ;
    return (g_data_0x8914e8)(arg0, arg1, arg2, g_data_0x8914e8);
}

// [0x4d6908..0x4d6940]
DYVal hook_or_fn_0x4d6908(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x4d6a1c(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x4d692c;
    return 0;

label_0x4d692c: ;
    return (g_data_0x8914f0)(arg0, arg1, g_data_0x8914f0);
}

// [0x4d6940..0x4d6974]
DYVal hook_or_fn_0x4d6940(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = (g_data_0x891500)(arg0, arg1, arg2, arg3);
    r2 = DYMsg(g_data_0x8914d0, @selector(addObject:), arg0);
    return hook_or_fn_0x4d6974(arg0, arg1, arg0, arg3);
}

// [0x4d6974..0x4d6a1c] // Refs: DKChatGlassStore
DYVal hook_or_fn_0x4d6974(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0, v2;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4d6a10;
    r2 = hook_or_fn_0x4d6a1c(r1, 26, 0, 0);
    r3 = DYMsg(arg0, @selector(containerView));
    r4 = hook_or_fn_0x4d575c(r3, r2, 0, 0);
    if (!(r2 & 1)) goto label_0x4d6a0c;
    r5 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r6 = DYMsg(r5, @selector(syncing));
    if ((r6 & 1)) goto label_0x4d6a04;
    r7 = hook_or_fn_0x4d6a44(r5, r2, arg0, 1);
    r8 = DYMsg(arg0, @selector(coverImageView));
    r9 = hook_or_fn_0x4d6a74(r5, r8, arg0, 1);
    r10 = DYMsg(r5, @selector(end));
    goto label_0x4d6a10;

label_0x4d6a0c: ;
    r11 = DYMsg(v0, @selector(removeStoreForOwner:), v2);

label_0x4d6a10: ;
    return arg0;

label_0x4d6a04: ;
    return (DYVal)DYVal();
}

// [0x4d6a1c..0x4d6a44] // Keys: DYInsListenFeedGlass
DYVal hook_or_fn_0x4d6a1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = hook_or_fn_0x02b0e4(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x4d6a3c;
    return DKPrefBool(@"DYInsListenFeedGlass", arg1, arg2, arg3);

label_0x4d6a3c: ;
    return v0;
}

// [0x4d6a44..0x4d6a74] // Keys: DYInsListenFeedGlassClear
DYVal hook_or_fn_0x4d6a44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKPrefBool(@"DYInsListenFeedGlassClear", arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(beginWithClear:style:), r1, 0);
    return arg0;
}

// [0x4d6a74..0x4d6b30]
DYVal hook_or_fn_0x4d6a74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v7;
    r1 = DYMsg(arg1, @selector(superview));
    if (!r1) goto label_0x4d6b20;
    r2 = DYMsg(arg1, @selector(superview));
    r3 = DYMsg(arg1, @selector(layer));
    r4 = DYMsg(r3, @selector(cornerRadius));
    r5 = DYMsg(arg0, @selector(pinGlassFor:in:shape:radius:interactive:constraints:), arg1, r2, 0, 0, &local_0x8, v7);
    return arg0;

label_0x4d6b20: ;
    return (DYVal)DYVal();
}

// [0x4d6b30..0x4d6cac] // Refs: NSArray
DYVal hook_or_fn_0x4d6b30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x18;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg1, @selector(topAnchor));
    r2 = DYMsg(arg0[0x20], @selector(topAnchor));
    r3 = DYMsg(r1, @selector(constraintEqualToAnchor:constant:), r2, arg3);
    r4 = DYMsg(arg1, @selector(leadingAnchor));
    r5 = DYMsg(arg0[0x20], @selector(leadingAnchor));
    r6 = DYMsg(r4, @selector(constraintEqualToAnchor:constant:), r5, arg3);
    r7 = DYMsg(arg1, @selector(trailingAnchor));
    r8 = DYMsg(arg0[0x20], @selector(trailingAnchor));
    r9 = DYMsg(r7, @selector(constraintEqualToAnchor:constant:), r8, arg3);
    r10 = DYMsg(arg1, @selector(bottomAnchor));
    r11 = DYMsg(arg0[0x20], @selector(bottomAnchor));
    r12 = DYMsg(r10, @selector(constraintEqualToAnchor:constant:), r11, arg3);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4d6ca8;
    return r13;

label_0x4d6ca8: ;
    return (DYVal)DYVal();
}

// [0x4d6cac..0x4d6e64] // Refs: DKChatGlassStore, UIView
DYVal hook_or_fn_0x4d6cac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v0, v2, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x038560(arg0, 26, 0, 0);
    if (!r1) goto label_0x4d6e4c;
    r2 = hook_or_fn_0x4d6a1c(r1, 26, 0, 0);
    if (!(r2 & 1)) goto label_0x4d6e04;
    r3 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r4 = DYMsg(r3, @selector(syncing));
    if ((r4 & 1)) goto label_0x4d6e48;
    r5 = hook_or_fn_0x4d6a44(r3, 26, arg0, 1);
    r6 = DYMsg(arg0, @selector(coverImageView));
    r7 = hook_or_fn_0x4d6a74(r3, r6, arg0, 1);
    r8 = DYMsg(arg0, @selector(container));
    r9 = DYMsg(r8, @selector(view));
    r10 = DYMsg(r9, @selector(subviews));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r11) goto label_0x4d6e18;

label_0x4d6d70: ;
    if ((*DYVal(v8)) == (*DYVal(r2))) goto label_0x4d6d80;
    r12 = DYCallSDK(objc_enumerationMutation, r10);
    r13 = DYMsg(objc_getClass("UIView"), @selector(class));
    r14 = DYMsg((*DYVal(v8))[0], @selector(isMemberOfClass:), r13);
    if (!r14) goto label_0x4d6de8;
    r15 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r16 = DYCallSDK(CGRectGetMinY, r15, r13);
    if (d0 != 0.0) goto label_0x4d6de8;
    r17 = DYMsg((*DYVal(v8))[0], @selector(layer));
    r18 = DYMsg(r17, @selector(cornerRadius));
    if (d0 <= 0.0) goto label_0x4d6de4;
    r19 = DYMsg((*DYVal(v8))[0], @selector(frame));
    r20 = DYCallSDK(CGRectGetMaxY, r19, r13);
    r21 = DYMsg(r9, @selector(bounds));
    r22 = DYCallSDK(CGRectGetHeight, r21, r13);
    if (d8 > d9) goto label_0x4d6e0c;
    goto label_0x4d6de8;
    if ((0 + 1) < r11) goto label_0x4d6d74;
    r23 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r23) goto label_0x4d6d70;
    goto label_0x4d6e10;

label_0x4d6e04: ;
    r24 = DYMsg(v0, @selector(removeStoreForOwner:), v2);
    goto label_0x4d6e4c;

label_0x4d6e10: ;
    goto label_0x4d6e1c;

label_0x4d6e18: ;
    if (!0) goto label_0x4d6e40;
    r25 = DYMsg(r3, @selector(clearBackingOfView:), 0);
    r26 = DYMsg(r3, @selector(end));
    if (stack_chk_guard != v8) goto label_0x4d6e60;
    return arg0;

label_0x4d6e60: ;

label_0x4d6d74: ;
label_0x4d6d80: ;
label_0x4d6de4: ;
label_0x4d6de8: ;
label_0x4d6e0c: ;
label_0x4d6e1c: ;
label_0x4d6e40: ;
label_0x4d6e48: ;
label_0x4d6e4c: ;
    return (DYVal)DYVal();
}

// [0x4d6ec8..0x4d6fd8] // Keys: DYInsListenFeedGlass | Refs: DKChatGlassStore
DYVal hook_or_fn_0x4d6ec8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v0, v7;
    r1 = (g_data_0x891510)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x038560(r1, 26, 0, 0);
    if (!r2) goto label_0x4d6fd0;
    r3 = hook_or_fn_0x02b0e4(r2, 26, 0, 0);
    if (!r3) goto label_0x4d6fd0;
    r4 = DKPrefBool(@"DYInsListenFeedGlass", 26, 0, 0);
    if (!r4) goto label_0x4d6fd0;
    r5 = DYMsg(arg0, @selector(contentView));
    if (!r5) goto label_0x4d6fcc;
    r6 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(storeForOwner:create:), arg0, 1);
    r7 = DYMsg(r6, @selector(syncing));
    if ((r7 & 1)) goto label_0x4d6fc8;
    r8 = DYMsg(r6, @selector(beginWithClear:style:), 0, 0);
    r9 = DYMsg(r6, @selector(clearBackingOfView:), r5);
    r10 = DYMsg(r5, @selector(layer));
    r11 = DYMsg(r10, @selector(setMask:), 0);
    r12 = DYMsg(r6, @selector(pinGlassFor:in:shape:radius:interactive:constraints:), r5, r5, 1, 0, &local_0x8, v7);
    r13 = DYMsg(r6, @selector(end));

label_0x4d6fd0: ;
    return v0;

label_0x4d6fc8: ;
label_0x4d6fcc: ;
    return (DYVal)DYVal();
}

// [0x4d6fd8..0x4d7150] // Refs: NSArray
DYVal hook_or_fn_0x4d6fd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x18;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg1, @selector(topAnchor));
    r2 = DYMsg(arg0[0x20], @selector(topAnchor));
    r3 = DYMsg(r1, @selector(constraintEqualToAnchor:constant:), r2, arg3);
    r4 = DYMsg(arg1, @selector(leadingAnchor));
    r5 = DYMsg(arg0[0x20], @selector(leadingAnchor));
    r6 = DYMsg(r4, @selector(constraintEqualToAnchor:constant:), r5, arg3);
    r7 = DYMsg(arg1, @selector(trailingAnchor));
    r8 = DYMsg(arg0[0x20], @selector(trailingAnchor));
    r9 = DYMsg(r7, @selector(constraintEqualToAnchor:constant:), r8, arg3);
    r10 = DYMsg(arg1, @selector(bottomAnchor));
    r11 = DYMsg(arg0[0x20], @selector(bottomAnchor));
    r12 = DYMsg(r10, @selector(constraintEqualToAnchor:constant:), r11, arg3);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 4);
    if (stack_chk_guard != stack_chk_guard) goto label_0x4d714c;
    return r13;

label_0x4d714c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKListenHitRegion

@implementation DKListenHitRegion

// [0x4d7150..0x4d7154]
- (id)glass {
    return self->_glass;
}

// [0x4d7154..0x4d7170]
- (void)setGlass:(id)glass {
    self->_glass = glass;
    return;
}

// [0x4d7170..0x4d7174]
- (id)targets {
    return self->_targets;
}

// [0x4d7174..0x4d7178]
- (void)setTargets:(id)targets {
    self->_targets = targets;
    return;
}


@end
