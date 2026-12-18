// ============================================================================
//  DKChatGlassStore.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKChatGlassStore : NSObject
//  Layout    : Binary Class @ 0x88a0c0 | Instance Size: 73 bytes
//  Members   : 10 ivars, 1 properties, 26 methods, 6 helper/hook funcs
//  Pref Keys : DYInsMediaSaveCommentSticker
//  Class Refs: AWECommentModel, CAShapeLayer, CATransaction, DKChatGlassBacking, DKChatGlassLayerBacking, DKChatGlassMask, DKChatGlassShadowBacking, DKChatGlassSlot (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4ddb10..0x4ddb1c]
DYVal hook_or_fn_0x4ddb10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return DYMsg(v8, @selector(applyEffect:), arg2);
}

// [0x4ddb1c..0x4ddb78]
DYVal hook_or_fn_0x4ddb1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(glass));
    r2 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r3 = DYMsg(r1, @selector(glass));
    r4 = DYMsg(r1, @selector(insertSubview:atIndex:), r3, 0);
    return r3;
}

// [0x4ddb78..0x4ddbb4]
DYVal hook_or_fn_0x4ddb78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal tmp1;
    DYVal v10, v12;
    tmp1 = ((v12 != 0x7ff0000000000000) ? 0 : ((v12 != 0x7ff0000000000000) ? 0 : (v12 < 0x7ff0000000000000)));
    return ((v10 > 9218868437227405311) ? DYVal(0 ) : DYVal(tmp1));
}

// [0x4ddbb4..0x4ddc18]
DYVal hook_or_fn_0x4ddbb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(retirement));
    if (r1 == arg0[0x28]) goto label_0x4ddbe8;
    return r1;

label_0x4ddbe8: ;
    r2 = DYMsg(arg0[0x20], @selector(glass));
    r3 = DYMsg(r2, @selector(removeFromSuperview));
    r4 = DYMsg(*(arg0 + 0x30), @selector(removeSlot:), arg0[0x20]);
    return *(arg0 + 0x30);
}

// [0x4dde70..0x4dde98] // Keys: DYInsMediaSaveCommentSticker
DYVal hook_or_fn_0x4dde70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (arg2 == @selector(dk_saveCommentSticker:)) goto label_0x4dde8c;
    return (g_data_0x891658)(arg0, arg1, arg2, arg3);

label_0x4dde8c: ;
    return DKPrefBool(@"DYInsMediaSaveCommentSticker");
}

// [0x4dde98..0x4de0fc] // Refs: AWECommentModel, NSArray, UICollectionView
DYVal hook_or_fn_0x4dde98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30;
    r1 = hook_or_fn_0x4e435c(6, v30, arg2, arg3);
    r2 = DYMsg(arg0, @selector(superview));
    if (!r2) goto label_0x4ddf14;

label_0x4ddee0: ;
    r3 = DYMsg(objc_getClass("UICollectionView"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3);
    if ((r4 & 1)) goto label_0x4ddf10;
    r5 = DYMsg(r2, @selector(superview));
    if (!r5) goto label_0x4ddf14;
    goto label_0x4ddee0;
    r6 = DYMsg(r5, @selector(indexPathForCell:), arg0);
    r7 = hook_or_fn_0x4e522c(arg0, @"AWECommentPanelListSwiftImpl.CommentViewController", arg0);
    r8 = hook_or_fn_0x4e2fb0(r7, @"viewModel", arg0);
    r9 = hook_or_fn_0x4e2fb0(r8, @"sectionViewModelsArray", arg0);
    if (!r6) goto label_0x4de034;
    r10 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, arg0);
    if (!(r11 & 1)) goto label_0x4de034;
    r12 = DYMsg(r6, @selector(section));
    r13 = DYMsg(r9, @selector(count));
    if (r12 >= r13) goto label_0x4de034;
    r14 = DYMsg(r6, @selector(section));
    r15 = DYMsg(r9, @selector(objectAtIndexedSubscript:), r14);
    r16 = hook_or_fn_0x4e2fb0(r15, @"modelsArray", r14);
    r17 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r16, r17, r14);
    if (!(r18 & 1)) goto label_0x4de0ec;
    r19 = DYMsg(r6, @selector(item));
    r20 = DYMsg(r16, @selector(count));
    if (r19 >= r20) goto label_0x4de0ec;
    r21 = DYMsg(r6, @selector(item));
    r22 = DYMsg(r16, @selector(objectAtIndexedSubscript:), r21);
    r23 = DYCallSDK(objc_opt_isKindOfClass, r22, DYCallSDK(NSClassFromString, @"AWECommentModel"), r21);
    goto label_0x4de0f0;

label_0x4de034: ;
    if (!0) goto label_0x4de09c;
    r24 = hook_or_fn_0x4e3af8(0);
    r25 = hook_or_fn_0x4eb2cc(r24);
    if (!r25) goto label_0x4de09c;
    r26 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    goto label_0x4de0a4;

label_0x4de0a4: ;
    r27 = hook_or_fn_0x031004(arg0);
    r28 = hook_or_fn_0x4e972c(NSArray0__struct, @"评论表情长按", r27);
    if ((1 & 1)) goto label_0x4de0d4;
    if (stack_chk_guard != stack_chk_guard) goto label_0x4de0f8;
    return arg2;

label_0x4de0ec: ;
    goto label_0x4de038;

label_0x4de0f8: ;

label_0x4ddf10: ;
label_0x4ddf14: ;
label_0x4de038: ;
label_0x4de09c: ;
label_0x4de0d4: ;
label_0x4de0f0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKChatGlassStore

@implementation DKChatGlassStore

// [0x4dbdf4..0x4dbeb0]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKChatGlassStore")), @selector(init));
    if (!r1) goto label_0x4dbea4;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x8) = r2;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x10) = r3;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x18) = r4;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x20) = r5;
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x28) = r6;
    r7 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    *(r1 + 0x30) = r7;

label_0x4dbea4: ;
    return r1;
}

// [0x4dbeb0..0x4dbeb8]
- (void)beginWithClear:(BOOL)clear style:(NSInteger)style {
    DYMsg(self, @selector(beginWithClear:style:animateSlotChanges:), clear, style, 0);
    return;
}

// [0x4dbeb8..0x4dbf10]
- (void)beginWithClear:(BOOL)clear style:(NSInteger)style animateSlotChanges:(BOOL)animateSlotChanges {
    DYVal r1, r2;
    *(self + 0x48) = 1;
    *(self + 0x38) = clear;
    *(self + 0x40) = style;
    *(self + 0x39) = animateSlotChanges;
    r1 = DYMsg(self[0x30], @selector(removeAllObjects));
    r2 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    if (!(animateSlotChanges & 1)) goto label_0x4dbefc;
    return;

label_0x4dbefc: ;
    DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    return;
}

// [0x4dbf10..0x4dc350]
- (void)end {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x0, local_0x100, local_0x140, local_0x1c0, local_0x240, local_0x2c0, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v29, v3, v8;
    double d8 = 0.0;
    r1 = DYMsg(self[0x10], @selector(copy));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xf0), 16);
    if (!r2) goto label_0x4dc03c;

label_0x4dbf50: ;

label_0x4dbf54: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4dbf64;
    r3 = DYCallSDK(objc_enumerationMutation, r1);

label_0x4dbf64: ;
    r4 = DYMsg(self[0x30], @selector(containsObject:), v8[0]);
    if ((r4 & 1)) goto label_0x4dc024;
    r5 = DYMsg(v8[0], @selector(layer));
    if (!r5) goto label_0x4dc01c;
    r6 = DYMsg(v8[0], @selector(layer));
    r7 = DYMsg(r6, @selector(fillColor));
    if (!r7) goto label_0x4dbfdc;
    r8 = DYMsg(v8[0], @selector(layer));
    r9 = DYMsg(r8, @selector(fillColor));
    r10 = DYCallSDK(CGColorGetAlpha, r9, v8[0]);
    if (d8 == 0.0) goto label_0x4dbfe4;
    goto label_0x4dc01c;

label_0x4dbfe4: ;
    r11 = DYMsg(v8[0], @selector(color));
    r12 = DYMsg(r11, @selector(CGColor));
    r13 = DYMsg(v8[0], @selector(layer));
    r14 = DYMsg(r13, @selector(setFillColor:), r12);

label_0x4dc01c: ;
    r15 = DYMsg(self[0x10], @selector(removeObject:), v8[0]);
    if ((0 + 1) < r2) goto label_0x4dbf54;
    r16 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xf0), 16);
    if (r16) goto label_0x4dbf50;
    r17 = DYMsg(self[0x18], @selector(copy));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x2c0, 16);
    if (!r18) goto label_0x4dc0fc;

label_0x4dc064: ;

label_0x4dc068: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4dc078;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x4dc078: ;
    r20 = DYMsg(self[0x30], @selector(containsObject:), v8[0]);
    if ((r20 & 1)) goto label_0x4dc0e0;
    r21 = DYMsg(v8[0], @selector(layer));
    r22 = DYMsg(r21, @selector(shadowOpacity));
    if (d8 != 0.0) goto label_0x4dc0d8;
    r23 = DYMsg(v8[0], @selector(opacity));
    r24 = DYMsg(v8[0], @selector(layer));
    r25 = DYMsg(r24, @selector(setShadowOpacity:), v8[0]);

label_0x4dc0d8: ;
    r26 = DYMsg(self[0x18], @selector(removeObject:), v8[0]);
    if ((0 + 1) < r18) goto label_0x4dc068;
    r27 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x2c0, 16);
    if (r27) goto label_0x4dc064;
    r28 = DYMsg(self[0x20], @selector(copy));
    r29 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x240, 16);
    if (!r29) goto label_0x4dc1c0;

label_0x4dc124: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4dc134;
    r30 = DYCallSDK(objc_enumerationMutation, r28);

label_0x4dc134: ;
    r31 = DYMsg(self[0x30], @selector(containsObject:), v8[0]);
    if ((r31 & 1)) goto label_0x4dc1a4;
    r32 = DYMsg(v8[0], @selector(retirement));
    if (r32) goto label_0x4dc1a4;
    r33 = DYMsg(v8[0], @selector(glass));
    if (self[0x39] != 1) goto label_0x4dc194;
    r34 = DYMsg(r33, @selector(frame));
    r35 = DYMsg(self, @selector(retireSlot:toFrame:), v8[0], v3);
    goto label_0x4dc1a4;

label_0x4dc194: ;
    r36 = DYMsg(v0, @selector(removeFromSuperview));
    r37 = DYMsg(self[0x20], @selector(removeObject:), v8[0]);
    if ((0 + 1) < r29) goto label_0x4dc128;
    r38 = DYMsg(r28, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x240, 16);
    if (r38) goto label_0x4dc124;
    r39 = DYMsg(self[0x28], @selector(copy));
    r40 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x1c0, 16);
    if (!r40) goto label_0x4dc2b0;

label_0x4dc1e4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4dc1f4;
    r41 = DYCallSDK(objc_enumerationMutation, r39);
    r42 = DYMsg(self[0x30], @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r42 & 1)) goto label_0x4dc294;
    r43 = DYMsg((*DYVal(v8))[0], @selector(view));
    r44 = DYMsg(r43, @selector(layer));
    r45 = DYMsg(r44, @selector(mask));
    r46 = DYMsg((*DYVal(v8))[0], @selector(layer));
    if (r45 != r46) goto label_0x4dc28c;
    r47 = DYMsg((*DYVal(v8))[0], @selector(view));
    r48 = DYMsg(r47, @selector(layer));
    r49 = DYMsg(r48, @selector(setMask:), 0);

label_0x4dc28c: ;
    r50 = DYMsg(self[0x28], @selector(removeObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r40) goto label_0x4dc1e8;
    r51 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x1c0, 16);
    if (r51) goto label_0x4dc1e4;
    r52 = DYMsg(self[0x8], @selector(copy));
    r53 = DYMsg(r52, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x140, 16);
    if (!r53) goto label_0x4dc31c;

label_0x4dc2d0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4dc2e0;
    r54 = DYCallSDK(objc_enumerationMutation, r52);
    r55 = DYMsg(self[0x30], @selector(containsObject:), (*DYVal(v8))[0]);
    if ((r55 & 1)) goto label_0x4dc300;
    r56 = DYMsg(self, @selector(restoreBacking:), (*DYVal(v8))[0]);
    r57 = DYMsg(self[0x8], @selector(removeObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r53) goto label_0x4dc2d4;
    r58 = DYMsg(r52, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x140, 16);
    if (r58) goto label_0x4dc2d0;
    r59 = DYMsg(self[0x30], @selector(removeAllObjects));
    r60 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    *(self + 0x48) = 0;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x4dc34c;
    return;

label_0x4dc34c: ;

label_0x4dbfdc: ;
label_0x4dc024: ;
label_0x4dc03c: ;
label_0x4dc0e0: ;
label_0x4dc0fc: ;
label_0x4dc128: ;
label_0x4dc1a4: ;
label_0x4dc1c0: ;
label_0x4dc1e8: ;
label_0x4dc1f4: ;
label_0x4dc294: ;
label_0x4dc2b0: ;
label_0x4dc2d4: ;
label_0x4dc2e0: ;
label_0x4dc300: ;
label_0x4dc31c: ;
    return;
}

// [0x4dc350..0x4dc4c4]
- (void)clearFillOfShapeLayer:(id)clearFillOfShapeLayer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    if (!clearFillOfShapeLayer) goto label_0x4dc4ac;
    r1 = DYMsg(self[0x10], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x4dc3d0;

label_0x4dc388: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4dc398;
    r2 = DYCallSDK(objc_enumerationMutation, self[0x10]);

label_0x4dc398: ;
    r3 = DYMsg(v8[0], @selector(layer));
    if (r3 == clearFillOfShapeLayer) goto label_0x4dc3d8;
    if ((0 + 1) < r1) goto label_0x4dc38c;
    r4 = DYMsg(self[0x10], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x4dc388;
    goto label_0x4dc3e4;
    if (v8[0]) goto label_0x4dc440;

label_0x4dc3e4: ;
    r5 = DYMsg(objc_getClass("DKChatGlassLayerBacking"), @selector(new));
    r6 = DYMsg(r5, @selector(setLayer:), clearFillOfShapeLayer);
    r7 = DYMsg(clearFillOfShapeLayer, @selector(fillColor));
    if (!r7) goto label_0x4dc424;
    r8 = DYMsg(clearFillOfShapeLayer, @selector(fillColor));
    r9 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), r8);
    goto label_0x4dc428;

label_0x4dc424: ;
    r10 = DYMsg(r5, @selector(setColor:), 0);
    if (!r7) goto label_0x4dc438;

label_0x4dc438: ;
    r11 = DYMsg(self[0x10], @selector(addObject:), r5);
    r12 = DYMsg(clearFillOfShapeLayer, @selector(fillColor));
    if (!r12) goto label_0x4dc47c;
    r13 = DYMsg(clearFillOfShapeLayer, @selector(fillColor));
    r14 = DYCallSDK(CGColorGetAlpha, r13, r5);
    if (d0 <= 0.0) goto label_0x4dc47c;
    r15 = DYMsg(clearFillOfShapeLayer, @selector(fillColor));
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithCGColor:), r15);
    r17 = DYMsg(r5, @selector(setColor:), r16);

label_0x4dc47c: ;
    r18 = DYMsg(self[0x30], @selector(addObject:), r5);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r20 = DYMsg(r19, @selector(CGColor));
    r21 = DYMsg(clearFillOfShapeLayer, @selector(setFillColor:), r20);
    if (stack_chk_guard != v8) goto label_0x4dc4c0;
    return;

label_0x4dc4c0: ;

label_0x4dc38c: ;
label_0x4dc3d0: ;
label_0x4dc3d8: ;
label_0x4dc428: ;
label_0x4dc440: ;
label_0x4dc4ac: ;
    return;
}

// [0x4dc4c4..0x4dc5cc]
- (void)clearShadowOfView:(id)clearShadowOfView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0;
    r1 = DYMsg(clearShadowOfView, @selector(layer));
    if (!r1) goto label_0x4dc5b4;
    r2 = DYMsg(self[0x18], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x4dc548;

label_0x4dc508: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4dc518;
    r3 = DYCallSDK(objc_enumerationMutation, self[0x18]);
    r4 = DYMsg((*DYVal(v8))[0], @selector(layer));
    if (r4 == r1) goto label_0x4dc550;
    if ((0 + 1) < r2) goto label_0x4dc50c;
    r5 = DYMsg(self[0x18], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x4dc508;
    goto label_0x4dc55c;
    if ((*DYVal(v8))[0]) goto label_0x4dc578;

label_0x4dc55c: ;
    r6 = DYMsg(objc_getClass("DKChatGlassShadowBacking"), @selector(new));
    r7 = DYMsg(r6, @selector(setLayer:), r1);
    r8 = DYMsg(self[0x18], @selector(addObject:), r6);
    r9 = DYMsg(r1, @selector(shadowOpacity));
    if (d0 <= 0.0) goto label_0x4dc590;
    r10 = DYMsg(r1, @selector(shadowOpacity));
    r11 = DYMsg(r6, @selector(setOpacity:), r6);

label_0x4dc590: ;
    r12 = DYMsg(self[0x30], @selector(addObject:), r6);
    r13 = DYMsg(r1, @selector(shadowOpacity));
    if (d0 == 0.0) goto label_0x4dc5b0;
    r14 = DYMsg(r1, @selector(setShadowOpacity:), r6);
    if (stack_chk_guard != v8) goto label_0x4dc5c8;
    return;

label_0x4dc5c8: ;

label_0x4dc50c: ;
label_0x4dc518: ;
label_0x4dc548: ;
label_0x4dc550: ;
label_0x4dc578: ;
label_0x4dc5b0: ;
label_0x4dc5b4: ;
    return;
}

// [0x4dc5cc..0x4dc668]
- (id)backingOfView:(id)backingOfView {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self[0x8], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x4dc63c;

label_0x4dc5fc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4dc60c;
    r2 = DYCallSDK(objc_enumerationMutation, self[0x8]);
    r3 = DYMsg((*DYVal(v8))[0], @selector(view));
    if (r3 == backingOfView) goto label_0x4dc644;
    if ((0 + 1) < r1) goto label_0x4dc600;
    r4 = DYMsg(self[0x8], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x4dc5fc;

label_0x4dc63c: ;
    goto label_0x4dc648;
    if (stack_chk_guard != v8) goto label_0x4dc664;
    return 0;

label_0x4dc664: ;

label_0x4dc600: ;
label_0x4dc60c: ;
label_0x4dc644: ;
label_0x4dc648: ;
    return (id)DYVal();
}

// [0x4dc668..0x4dc69c]
- (BOOL)tracksBackingOfView:(id)tracksBackingOfView {
    DYVal r1;
    if (!tracksBackingOfView) goto label_0x4dc68c;
    r1 = DYMsg(self, @selector(backingOfView:), tracksBackingOfView);
    goto label_0x4dc690;

label_0x4dc68c: ;

label_0x4dc690: ;
    return 0;
}

// [0x4dc69c..0x4dc86c]
- (id)clearBackingOfView:(id)clearBackingOfView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    if (!clearBackingOfView) goto label_0x4dc858;
    r1 = DYMsg(self, @selector(backingOfView:), clearBackingOfView);
    if (r1) goto label_0x4dc714;
    r2 = DYMsg(objc_getClass("DKChatGlassBacking"), @selector(new));
    r3 = DYMsg(r2, @selector(setView:), clearBackingOfView);
    r4 = DYMsg(clearBackingOfView, @selector(backgroundColor));
    r5 = DYMsg(r2, @selector(setColor:), r4);
    r6 = DYMsg(clearBackingOfView, @selector(isOpaque));
    r7 = DYMsg(r2, @selector(setOpaque:), r6);
    r8 = DYMsg(self[0x8], @selector(addObject:), r2);

label_0x4dc714: ;
    r9 = DYMsg(self[0x30], @selector(addObject:), r2);
    r10 = DYMsg(clearBackingOfView, @selector(backgroundColor));
    if (!r10) goto label_0x4dc788;
    r11 = DYMsg(clearBackingOfView, @selector(backgroundColor));
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(r11, @selector(isEqual:), r12);
    if ((r13 & 1)) goto label_0x4dc788;
    r14 = DYMsg(clearBackingOfView, @selector(backgroundColor));
    r15 = DYMsg(r2, @selector(setColor:), r14);
    r16 = DYMsg(clearBackingOfView, @selector(isOpaque));
    if (!r16) goto label_0x4dc798;
    r17 = DYMsg(r2, @selector(setOpaque:), 1);
    r18 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, clearBackingOfView, r18, 1);
    if (!(r19 & 1)) goto label_0x4dc7e8;
    r20 = DYMsg(clearBackingOfView, @selector(effect));
    if (!r20) goto label_0x4dc7e4;
    r21 = DYMsg(clearBackingOfView, @selector(effect));
    r22 = DYMsg(r2, @selector(setEffect:), r21);
    r23 = DYMsg(clearBackingOfView, @selector(setEffect:), 0);

label_0x4dc7e8: ;
    r24 = DYMsg(clearBackingOfView, @selector(backgroundColor));
    r25 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r26 = DYMsg(r24, @selector(isEqual:), r25);
    if ((r26 & 1)) goto label_0x4dc834;
    r27 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r28 = DYMsg(clearBackingOfView, @selector(setBackgroundColor:), r27);
    r29 = DYMsg(clearBackingOfView, @selector(isOpaque));
    if (!r29) goto label_0x4dc840;
    r30 = DYMsg(clearBackingOfView, @selector(setOpaque:), 0);

label_0x4dc840: ;
    r31 = DYMsg(r2, @selector(color));
    goto label_0x4dc85c;

label_0x4dc858: ;
    return 0;

label_0x4dc788: ;
label_0x4dc798: ;
label_0x4dc7e4: ;
label_0x4dc834: ;
label_0x4dc85c: ;
    return (id)DYVal();
}

// [0x4dc86c..0x4dc970]
- (void)restoreBacking:(id)restoreBacking {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(restoreBacking, @selector(view));
    if (!r1) goto label_0x4dc960;
    r2 = DYMsg(r1, @selector(backgroundColor));
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r2, @selector(isEqual:), r3);
    if (!r4) goto label_0x4dc8ec;
    r5 = DYMsg(restoreBacking, @selector(color));
    r6 = DYMsg(r1, @selector(setBackgroundColor:), r5);

label_0x4dc8ec: ;
    r7 = DYMsg(restoreBacking, @selector(opaque));
    if (!r7) goto label_0x4dc908;
    r8 = DYMsg(r1, @selector(isOpaque));
    if ((r8 & 1)) goto label_0x4dc908;
    r9 = DYMsg(r1, @selector(setOpaque:), 1);
    r10 = DYMsg(objc_getClass("UIVisualEffectView"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r1, r10, 1);
    if (!(r11 & 1)) goto label_0x4dc960;
    r12 = DYMsg(r1, @selector(effect));
    if (r12) goto label_0x4dc95c;
    r13 = DYMsg(restoreBacking, @selector(effect));
    if (!r13) goto label_0x4dc960;
    r14 = DYMsg(restoreBacking, @selector(effect));
    r15 = DYMsg(r1, @selector(setEffect:), r14);
    return;

label_0x4dc908: ;
label_0x4dc95c: ;
label_0x4dc960: ;
    return;
}

// [0x4dc970..0x4dcaa0]
- (void)retireSlot:(id)retireSlot toFrame:(CGRect)toFrame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x38;
    double d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("NSObject"), @selector(new));
    r2 = DYMsg(retireSlot, @selector(setRetirement:), r1);
    r3 = DYMsg(retireSlot, @selector(setConfigured:), 0);
    *&local_0x38 = /* weak */ self;
    r4 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r5 = DYMsg(objc_getClass("CATransaction"), @selector(setCompletionBlock:), &local_0x0);
    r6 = DYMsg(retireSlot, @selector(glass));
    r7 = DYMsg(r6, @selector(frame));
    r8 = DYCallSDK(CGRectEqualToRect, r7, &local_0x38, &local_0x0, toFrame);
    if ((r8 & 1)) goto label_0x4dca30;
    r9 = DYMsg(retireSlot, @selector(glass));
    r10 = DYMsg(r9, @selector(setFrame:), CGRectMake(1.60807e-314, toFrame, d2, d3));

label_0x4dca30: ;
    r11 = DYMsg(retireSlot, @selector(glass));
    r12 = DYMsg(r11, @selector(applyEffect:), 0);
    r13 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    return;
    goto label_0x4dca94;
    goto label_0x4dca98;
    r14 = __Unwind_Resume(retireSlot, 0);

label_0x4dca94: ;
label_0x4dca98: ;
    return;
}

// [0x4dcaa0..0x4dcaa8]
- (void)removeSlot:(id)removeSlot {
    DYMsg(self[0x20], @selector(removeObject:), removeSlot);
    return;
}

// [0x4dcaa8..0x4dcb4c]
- (id)existingSlotForSource:(id)existingSlotForSource {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!existingSlotForSource) goto label_0x4dcb2c;
    r1 = DYMsg(self[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x4dcb18;

label_0x4dcad8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4dcae8;
    r2 = DYCallSDK(objc_enumerationMutation, self[0x20]);
    r3 = DYMsg((*DYVal(v8))[0], @selector(source));
    if (r3 == existingSlotForSource) goto label_0x4dcb20;
    if ((0 + 1) < r1) goto label_0x4dcadc;
    r4 = DYMsg(self[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x4dcad8;

label_0x4dcb18: ;
    goto label_0x4dcb24;
    goto label_0x4dcb30;

label_0x4dcb2c: ;
    if (stack_chk_guard != v8) goto label_0x4dcb48;
    return 0;

label_0x4dcb48: ;

label_0x4dcadc: ;
label_0x4dcae8: ;
label_0x4dcb20: ;
label_0x4dcb24: ;
label_0x4dcb30: ;
    return (id)DYVal();
}

// [0x4dcb4c..0x4dcc50]
- (BOOL)moveSlotFromSource:(id)moveSlotFromSource toSource:(id)toSource {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(existingSlotForSource:), moveSlotFromSource);
    if (!toSource) goto label_0x4dcc38;
    if (!r1) goto label_0x4dcc38;
    r2 = DYMsg(r1, @selector(retirement));
    if (!r2) goto label_0x4dcba8;
    goto label_0x4dcc38;

label_0x4dcba8: ;
    if (moveSlotFromSource == toSource) goto label_0x4dcc34;
    r3 = DYMsg(self, @selector(existingSlotForSource:), toSource);
    if (!r3) goto label_0x4dcbe0;
    r4 = DYMsg(r3, @selector(retirement));
    if (!r4) goto label_0x4dcc2c;
    r5 = DYMsg(r3, @selector(setSource:), 0);
    r6 = DYMsg(r3, @selector(glass));
    r7 = DYMsg(r6, @selector(setFlexSourceView:), 0);
    r8 = DYMsg(r1, @selector(setSource:), toSource);
    r9 = DYMsg(r1, @selector(glass));
    r10 = DYMsg(r9, @selector(setFlexSourceView:), toSource);
    goto label_0x4dcc38;

label_0x4dcc34: ;
    return 1;

label_0x4dcbe0: ;
label_0x4dcc2c: ;
label_0x4dcc38: ;
    return (BOOL)DYVal();
}

// [0x4dcc50..0x4dccd4]
- (void)prepareGlassFor:(id)prepareGlassFor in:(id)in fromFrame:(CGRect)fromFrame {
    DYVal r1, r2, r3, r4;
    DYVal v30;
    if (!in) goto label_0x4dccc4;
    if (!prepareGlassFor) goto label_0x4dccc4;
    if (!(self[0x39] & 1)) goto label_0x4dccc4;
    r1 = DYCallSDK(CGRectIsEmpty, in, v30, prepareGlassFor, in);
    if ((r1 & 1)) goto label_0x4dccc4;
    r2 = hook_or_fn_0x4ddb78(r1, v30, prepareGlassFor, in);
    if (!r2) goto label_0x4dccc4;
    r3 = DYMsg(self, @selector(existingSlotForSource:), prepareGlassFor);
    if (r3) goto label_0x4dccc4;
    r4 = DYMsg(self, @selector(slotForSource:in:initialFrame:), prepareGlassFor, in, fromFrame);
    return;

label_0x4dccc4: ;
    return;
}

// [0x4dccd4..0x4dcd60]
- (void)retireGlassFor:(id)retireGlassFor toFrame:(CGRect)toFrame {
    DYVal r1, r2, r3, r4, r5;
    DYVal v30;
    if (self[0x39] != 1) goto label_0x4dcd54;
    r1 = DYCallSDK(CGRectIsEmpty, retireGlassFor, v30, retireGlassFor, toFrame);
    if ((r1 & 1)) goto label_0x4dcd54;
    r2 = hook_or_fn_0x4ddb78(r1, v30, retireGlassFor, toFrame);
    if (!r2) goto label_0x4dcd54;
    r3 = DYMsg(self, @selector(existingSlotForSource:), retireGlassFor);
    if (!r3) goto label_0x4dcd50;
    r4 = DYMsg(r3, @selector(retirement));
    if (r4) goto label_0x4dcd50;
    r5 = DYMsg(self, @selector(retireSlot:toFrame:), r3, toFrame);

label_0x4dcd54: ;
    return;

label_0x4dcd50: ;
    return;
}

// [0x4dcd60..0x4dce78]
- (id)placeGlassFor:(id)placeGlassFor in:(id)in frame:(CGRect)frame shape:(NSInteger)shape radius:(double)radius interactive:(BOOL)interactive tint:(id)tint {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30, v4, v6;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!placeGlassFor) goto label_0x4dce60;
    if (!in) goto label_0x4dce60;
    r1 = DYCallSDK(CGRectIsEmpty, radius, v30, placeGlassFor, in);
    if ((r1 & 1)) goto label_0x4dcdcc;
    r2 = hook_or_fn_0x4ddb78(r1, v30, placeGlassFor, in);
    if (!r2) goto label_0x4dcdcc;
    if (!(self[0x39] & 1)) goto label_0x4dcdd4;
    goto label_0x4dcdd8;

label_0x4dcdcc: ;
    goto label_0x4dce60;

label_0x4dcdd8: ;
    r3 = DYMsg(self, @selector(slotForSource:in:initialFrame:), placeGlassFor, in, v4);
    r4 = DYMsg(r3, @selector(glass));
    r5 = DYMsg(r4, @selector(frame));
    r6 = DYCallSDK(CGRectEqualToRect, r5, placeGlassFor, in);
    if ((r6 & 1)) goto label_0x4dce38;
    r7 = DYMsg(r3, @selector(glass));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r9 = DYMsg(self, @selector(configureSlot:shape:radius:interactive:tint:), r3, frame, shape, radius, v6);
    r10 = DYMsg(r3, @selector(glass));
    return r10;

label_0x4dcdd4: ;
label_0x4dce38: ;
label_0x4dce60: ;
    return (id)DYVal();
}

// [0x4dce78..0x4dd048]
- (id)pinGlassFor:(id)pinGlassFor in:(id)in shape:(NSInteger)shape radius:(double)radius interactive:(BOOL)interactive constraints:(id /* block */)constraints {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v6, v8;
    if (!pinGlassFor) goto label_0x4dd02c;
    if (!in) goto label_0x4dd02c;
    r1 = DYMsg(self, @selector(slotForSource:in:initialFrame:), pinGlassFor, in, shape);
    r2 = DYMsg(r1, @selector(pins));
    r3 = DYMsg(r2, @selector(count));
    r4 = DYMsg(r1, @selector(pins));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r5) goto label_0x4dcf58;

label_0x4dcf18: ;
    if ((*DYVal(v8)) == DYVal(CGRectZero)) goto label_0x4dcf28;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x4dcf28: ;
    if (!((r3 != 0) & 1)) goto label_0x4dcf3c;
    r7 = DYMsg(v8[0], @selector(isActive));
    goto label_0x4dcf40;

label_0x4dcf3c: ;
    if ((0 + 1) < r5) goto label_0x4dcf1c;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r8) goto label_0x4dcf18;
    if ((0 & 1)) goto label_0x4dd000;
    r9 = DYMsg(r1, @selector(pins));
    r10 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(deactivateConstraints:), ((r9 == 0) ? DYVal(NSArray0__struct ) : DYVal(r9)));
    r11 = DYMsg(r1, @selector(glass));
    r12 = DYMsg(r11, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r13 = DYMsg(r1, @selector(glass));
    r14 = (interactive[0x10])(interactive, r13, 0, &local_0x40);
    r15 = DYMsg(r1, @selector(setPins:), r14);
    r16 = DYMsg(r1, @selector(pins));
    r17 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r16);
    r18 = DYMsg(self, @selector(configureSlot:shape:radius:interactive:tint:), r1, shape, radius, 0, v6);
    r19 = DYMsg(r1, @selector(glass));
    if (stack_chk_guard != interactive[0x10]) goto label_0x4dd044;
    return r19;

label_0x4dd044: ;

label_0x4dcf1c: ;
label_0x4dcf40: ;
label_0x4dcf58: ;
label_0x4dd000: ;
label_0x4dd02c: ;
    return (id)DYVal();
}

// [0x4dd048..0x4dd280]
- (id)slotForSource:(id)slotForSource in:(id)in initialFrame:(CGRect)initialFrame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x50, local_0x90;
    DYVal stack_chk_guard, v8;
    double d3 = 0.0;
    r1 = DYMsg(self, @selector(existingSlotForSource:), slotForSource);
    if (r1) goto label_0x4dd0f8;
    r2 = DYMsg(objc_getClass("DKChatGlassSlot"), @selector(new));
    r3 = DYMsg(r2, @selector(setSource:), slotForSource);
    r4 = DYMsg(DYMsg(objc_getClass("DKChatGlassView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(slotForSource, in, initialFrame, d3));
    r5 = DYMsg(r2, @selector(setGlass:), r4);
    r6 = DYMsg(r2, @selector(glass));
    r7 = DYMsg(r6, @selector(setUserInteractionEnabled:), 0);
    r8 = DYMsg(r2, @selector(glass));
    r9 = DYMsg(r8, @selector(setFlexSourceView:), slotForSource);
    r10 = DYMsg(self[0x20], @selector(addObject:), r2);
    r11 = DYMsg(r2, @selector(setRetirement:), 0);
    r12 = DYMsg(self[0x30], @selector(addObject:), r2);
    if (r1) goto label_0x4dd168;
    if (self[0x39] != 1) goto label_0x4dd168;
    r13 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    goto label_0x4dd23c;

label_0x4dd168: ;
    r14 = DYMsg(r2, @selector(glass));
    r15 = DYMsg(r14, @selector(superview));
    if (r15 != in) goto label_0x4dd214;
    r16 = DYMsg(in, @selector(subviews));
    r17 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r17) goto label_0x4dd210;

label_0x4dd1c8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x4dd1d8;
    r18 = DYCallSDK(objc_enumerationMutation, r16);

label_0x4dd1d8: ;
    if (v8[0] == r14) goto label_0x4dd26c;
    r19 = DYMsg(objc_getClass("DKGlassFlexView"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r19);
    if (!(r20 & 1)) goto label_0x4dd210;
    if ((0 + 1) < r17) goto label_0x4dd1cc;
    r21 = DYMsg(r16, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r21) goto label_0x4dd1c8;
    r22 = DYMsg(r2, @selector(glass));
    r23 = DYMsg(in, @selector(insertSubview:atIndex:), r22, 0);

label_0x4dd238: ;

label_0x4dd23c: ;
    if (stack_chk_guard != v8) goto label_0x4dd27c;
    return r2;
    goto label_0x4dd238;

label_0x4dd27c: ;

label_0x4dd0f8: ;
label_0x4dd1cc: ;
label_0x4dd210: ;
label_0x4dd214: ;
label_0x4dd26c: ;
    return (id)DYVal();
}

// [0x4dd280..0x4dd548]
- (void)configureSlot:(id)configureSlot shape:(NSInteger)shape radius:(double)radius interactive:(BOOL)interactive tint:(id)tint {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x0;
    DYVal v2;
    double d8 = 0.0;
    r1 = DYMsg(configureSlot, @selector(glass));
    r2 = DYMsg(configureSlot, @selector(configured));
    if (!r2) goto label_0x4dd2e8;
    r3 = DYMsg(configureSlot, @selector(shape));
    if (r3 != shape) goto label_0x4dd2e8;
    r4 = DYMsg(configureSlot, @selector(radius));
    if (configureSlot == d8) goto label_0x4dd388;
    r5 = DYMsg(configureSlot, @selector(setShape:), shape);
    r6 = DYMsg(configureSlot, @selector(setRadius:), shape);
    r7 = DYMsg(objc_getClass("UICornerRadius"), @selector(fixedRadius:), shape);
    if (shape != 1) goto label_0x4dd354;
    r8 = DYMsg(objc_getClass("UICornerRadius"), @selector(containerConcentricRadiusWithMinimum:), shape);
    r9 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(configurationWithUniformTopRadius:uniformBottomRadius:), r7, r8);
    goto label_0x4dd368;
    r10 = DYMsg(r9, @selector(configurationWithUniformRadius:), r7);
    r11 = DYMsg(r1, @selector(setCornerConfiguration:), r10);
    if (shape != 1) goto label_0x4dd380;

label_0x4dd388: ;
    r12 = DYMsg(configureSlot, @selector(tint));
    if (r12 == interactive) goto label_0x4dd3c4;
    r13 = DYMsg(configureSlot, @selector(tint));
    r14 = DYMsg(r13, @selector(isEqual:), interactive);
    goto label_0x4dd3c8;

label_0x4dd3c4: ;
    r15 = DYMsg(configureSlot, @selector(configured));
    if (!r15) goto label_0x4dd410;
    r16 = DYMsg(configureSlot, @selector(clear));
    if (self[0x38] != r16) goto label_0x4dd410;
    r17 = DYMsg(configureSlot, @selector(style));
    if (r17 != self[0x40]) goto label_0x4dd410;
    r18 = DYMsg(configureSlot, @selector(interactive));
    if (!(self[0x40] & 1)) goto label_0x4dd52c;

label_0x4dd410: ;
    r19 = DYMsg(configureSlot, @selector(setClear:), self[0x38]);
    r20 = DYMsg(configureSlot, @selector(setStyle:), self[0x40]);
    r21 = DYMsg(configureSlot, @selector(setInteractive:), radius);
    r22 = DYMsg(configureSlot, @selector(setTint:), interactive);
    if (!(self[0x38] & 1)) goto label_0x4dd448;
    goto label_0x4dd44c;

label_0x4dd448: ;

label_0x4dd44c: ;
    r23 = DYMsg(r1, @selector(setOverrideUserInterfaceStyle:), v2);
    r24 = DYMsg(objc_getClass("UIGlassEffect"), @selector(effectWithStyle:), self[0x38]);
    r25 = DYMsg(r24, @selector(setInteractive:), radius);
    if (!interactive) goto label_0x4dd484;
    goto label_0x4dd4b4;

label_0x4dd484: ;
    if (self[0x38] != 1) goto label_0x4dd4ac;
    r26 = hook_or_fn_0x02c874(self[0x40]);
    goto label_0x4dd4b4;

label_0x4dd4ac: ;
    r27 = DYMsg(r24, @selector(setTintColor:), 0);
    if (!0) goto label_0x4dd4c4;

label_0x4dd4c4: ;
    if (self[0x39] != 1) goto label_0x4dd4dc;
    r28 = DYMsg(configureSlot, @selector(configured));
    if (!(r28 & 1)) goto label_0x4dd520;

label_0x4dd4dc: ;
    r29 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    goto label_0x4dd528;
    r30 = DYMsg(r1, @selector(applyEffect:), r24);
    r31 = DYMsg(configureSlot, @selector(setConfigured:), 1);
    return;

label_0x4dd2e8: ;
label_0x4dd354: ;
label_0x4dd368: ;
label_0x4dd380: ;
label_0x4dd3c8: ;
label_0x4dd4b4: ;
label_0x4dd520: ;
label_0x4dd528: ;
label_0x4dd52c: ;
    return;
}

// [0x4dd548..0x4dd948]
- (void)maskView:(id)maskView toGlass:(id)toGlass {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x20, local_0x68;
    DYVal stack_chk_guard, v3, v4, v5, v6, v8;
    double d0 = 0.0, d10 = 0.0, d12 = 0.0, d14 = 0.0, d2 = 0.0;
    if (!maskView) goto label_0x4dd8e0;
    r1 = DYMsg(toGlass, @selector(superview));
    if (!r1) goto label_0x4dd8e0;
    r2 = DYMsg(self[0x28], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x68, 16);
    if (!r2) goto label_0x4dd5f0;

label_0x4dd5a4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4dd5b4;
    r3 = DYCallSDK(objc_enumerationMutation, self[0x28]);

label_0x4dd5b4: ;
    r4 = DYMsg(v8[0], @selector(view));
    if (r4 == maskView) goto label_0x4dd5f8;
    if ((0 + 1) < r2) goto label_0x4dd5a8;
    r5 = DYMsg(self[0x28], @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x68, 16);
    if (r5) goto label_0x4dd5a4;

label_0x4dd5f0: ;
    goto label_0x4dd5fc;
    r6 = DYMsg(maskView, @selector(layer));
    r7 = DYMsg(r6, @selector(mask));
    if (!r7) goto label_0x4dd8fc;
    r8 = DYMsg(maskView, @selector(layer));
    r9 = DYMsg(r8, @selector(mask));
    r10 = DYMsg(0, @selector(layer));
    if (r9 != r10) goto label_0x4dd8dc;
    if (!0) goto label_0x4dd904;

label_0x4dd674: ;
    r11 = DYMsg(self[0x30], @selector(addObject:), 0);
    r12 = DYMsg(toGlass, @selector(superview));
    r13 = DYMsg(toGlass, @selector(frame));
    r14 = DYMsg(r12, @selector(convertRect:toView:), maskView, v3);
    r15 = DYMsg(maskView, @selector(bounds));
    r16 = DYCallSDK(CGRectGetMinX, r15, maskView);
    r17 = DYMsg(maskView, @selector(bounds));
    r18 = DYCallSDK(CGRectGetMinY, r17, maskView);
    r19 = DYMsg(toGlass, @selector(effectiveRadiusForCorner:), 1);
    r20 = DYMsg(toGlass, @selector(effectiveRadiusForCorner:), 2);
    r21 = DYMsg(toGlass, @selector(effectiveRadiusForCorner:), 8);
    r22 = DYMsg(toGlass, @selector(effectiveRadiusForCorner:), 4);
    r23 = DYCallSDK(CGRectGetWidth, r22, 4);
    r24 = DYCallSDK(CGRectGetHeight, r23, 4);
    r25 = DYCallSDK(CGRectGetMinX, r24, 4);
    r26 = DYCallSDK(CGRectGetMaxX, r25, 4);
    r27 = DYCallSDK(CGRectGetMinY, r26, 4);
    r28 = DYCallSDK(CGRectGetMaxY, r27, 4);
    r29 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));
    r30 = DYMsg(r29, @selector(moveToPoint:), 4);
    r31 = DYMsg(r29, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r32 = DYMsg(r29, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r33 = DYMsg(r29, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r34 = DYMsg(r29, @selector(addArcWithCenter:radius:startAngle:endAngle:clockwise:), 1, v3, v4, v5, v6);
    r35 = DYMsg(r29, @selector(closePath));
    r36 = DYMsg(maskView, @selector(bounds));
    r37 = DYMsg(0, @selector(layer));
    r38 = DYMsg(r37, @selector(setFrame:), CGRectMake((d14 + d2), (d10 + (d12 - d0)), d2, 0.0));
    r39 = DYMsg(r29, @selector(CGPath));
    r40 = DYMsg(0, @selector(layer));
    r41 = DYMsg(r40, @selector(setPath:), r39);
    r42 = DYMsg(maskView, @selector(layer));
    r43 = DYMsg(r42, @selector(mask));
    r44 = DYMsg(0, @selector(layer));
    if (r43 == r44) goto label_0x4dd8d8;
    r45 = DYMsg(0, @selector(layer));
    r46 = DYMsg(maskView, @selector(layer));
    r47 = DYMsg(r46, @selector(setMask:), r45);
    if (stack_chk_guard != 0x5c0000) goto label_0x4dd944;
    return;
    if (0) goto label_0x4dd674;

label_0x4dd904: ;
    r48 = DYMsg(objc_getClass("DKChatGlassMask"), @selector(new));
    r49 = DYMsg(r48, @selector(setView:), maskView);
    r50 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    r51 = DYMsg(r48, @selector(setLayer:), r50);
    r52 = DYMsg(r29[0x28], @selector(addObject:), r48);
    goto label_0x4dd674;

label_0x4dd944: ;

label_0x4dd5a8: ;
label_0x4dd5f8: ;
label_0x4dd5fc: ;
label_0x4dd8d8: ;
label_0x4dd8dc: ;
label_0x4dd8e0: ;
label_0x4dd8fc: ;
    return;
}

// [0x4dd948..0x4ddadc]
- (void)followBoundsOfMaskedView:(id)followBoundsOfMaskedView {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self[0x28], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r1) goto label_0x4ddac0;

label_0x4dd98c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4dd99c;
    r2 = DYCallSDK(objc_enumerationMutation, self[0x28]);

label_0x4dd99c: ;
    r3 = DYMsg(v8[0], @selector(view));
    if (r3 == followBoundsOfMaskedView) goto label_0x4dd9c8;
    goto label_0x4ddaa8;

label_0x4dd9c8: ;
    r4 = DYMsg(followBoundsOfMaskedView, @selector(layer));
    r5 = DYMsg(r4, @selector(mask));
    r6 = DYMsg(v8[0], @selector(layer));
    if (r5 == r6) goto label_0x4dda1c;
    goto label_0x4ddaa8;

label_0x4dda1c: ;
    r7 = DYMsg(v8[0], @selector(layer));
    r8 = DYMsg(r7, @selector(frame));
    r9 = DYMsg(followBoundsOfMaskedView, @selector(bounds));
    r10 = DYCallSDK(CGRectEqualToRect, r9);
    if ((r10 & 1)) goto label_0x4ddaa8;
    r11 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r12 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r13 = DYMsg(followBoundsOfMaskedView, @selector(bounds));
    r14 = DYMsg(v8[0], @selector(layer));
    r15 = DYMsg(r14, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r16 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    if ((0 + 1) < r1) goto label_0x4dd990;
    r17 = DYMsg(self[0x28], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r17) goto label_0x4dd98c;
    if (stack_chk_guard != r10) goto label_0x4ddad8;
    return;

label_0x4ddad8: ;

label_0x4dd990: ;
label_0x4ddaa8: ;
label_0x4ddac0: ;
    return;
}

// [0x4ddadc..0x4ddae4]
- (BOOL)syncing {
    return self->_syncing;
}


// [0x4ddc18..0x4ddc8c]
+ (id)storeForOwner:(id)storeForOwner create:(BOOL)create {
    DYVal r1, r2, r3;
    if (!storeForOwner) goto label_0x4ddc78;
    r1 = DYCallSDK(objc_getAssociatedObject, storeForOwner, 0x88bd34, storeForOwner, create);
    if (!create) goto label_0x4ddc7c;
    if (r1) goto label_0x4ddc7c;
    r2 = DYMsg(objc_getClass("DKChatGlassStore"), @selector(new));
    r3 = DYCallSDK(objc_setAssociatedObject, storeForOwner, 0x88bd34, r2, 1);
    goto label_0x4ddc7c;

label_0x4ddc78: ;
    return 0;

label_0x4ddc7c: ;
    return (id)DYVal();
}

// [0x4ddc8c..0x4ddd44]
+ (void)removeStoreForOwner:(id)removeStoreForOwner {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(storeForOwner:create:), removeStoreForOwner, 0);
    if (!r1) goto label_0x4ddd28;
    r2 = DYMsg(r1, @selector(syncing));
    if ((r2 & 1)) goto label_0x4ddd28;
    r3 = DYMsg(r1[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x4ddd0c;

label_0x4ddcdc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x4ddcec;
    r4 = DYCallSDK(objc_enumerationMutation, r1[0x20]);
    r5 = DYMsg((*DYVal(v8))[0], @selector(setRetirement:), 0);
    if ((0 + 1) < r3) goto label_0x4ddce0;
    r6 = DYMsg(r1[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x4ddcdc;
    r7 = DYMsg(r1, @selector(beginWithClear:style:), 0, 0);
    r8 = DYMsg(r1, @selector(end));
    r9 = DYCallSDK(objc_setAssociatedObject, removeStoreForOwner, 0x88bd34, 0, 1);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x4ddd40;
    return;

label_0x4ddd40: ;

label_0x4ddce0: ;
label_0x4ddcec: ;
label_0x4ddd0c: ;
label_0x4ddd28: ;
    return;
}

@end
