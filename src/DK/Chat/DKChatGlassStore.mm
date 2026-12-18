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
    return [(id)v8 applyEffect:arg2];
}

// [0x4ddb1c..0x4ddb78]
DYVal hook_or_fn_0x4ddb1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [arg0[0x20] glass];
    r2 = [(id)r1 setFrame:CGRectMake(d0, d1, d2, d3)];
    r3 = [(id)r1 glass];
    r4 = [(id)r1 insertSubview:r3 atIndex:0];
    return r3;
}

// [0x4ddb78..0x4ddbb4]
DYVal hook_or_fn_0x4ddb78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal tmp1;
    DYVal v10, v12;
    tmp1 = ((v12 != 0x7ff0000000000000) ? 0 : ((v12 != 0x7ff0000000000000) ? 0 : (v12 < 0x7ff0000000000000)));
    return ((v10 > 9218868437227405311) ? 0 : tmp1);
}

// [0x4ddbb4..0x4ddc18]
DYVal hook_or_fn_0x4ddbb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [arg0[0x20] retirement];
    if (r1 == arg0[0x28]) goto label_0x4ddbe8;
    return r1;

label_0x4ddbe8: ;
    r2 = [arg0[0x20] glass];
    r3 = [(id)r2 removeFromSuperview];
    r4 = [(id)*(arg0 + 0x30) removeSlot:arg0[0x20]];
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
    r2 = [(id)arg0 superview];
    if (!r2) goto label_0x4ddf14;

label_0x4ddee0: ;
    r3 = [UICollectionView class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3);
    if ((r4 & 1)) goto label_0x4ddf10;
    r5 = [(id)r2 superview];
    if (!r5) goto label_0x4ddf14;
    goto label_0x4ddee0;
    r6 = [(id)r5 indexPathForCell:arg0];
    r7 = hook_or_fn_0x4e522c(arg0, @"AWECommentPanelListSwiftImpl.CommentViewController", arg0);
    r8 = hook_or_fn_0x4e2fb0(r7, @"viewModel", arg0);
    r9 = hook_or_fn_0x4e2fb0(r8, @"sectionViewModelsArray", arg0);
    if (!r6) goto label_0x4de034;
    r10 = [NSArray class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, arg0);
    if (!(r11 & 1)) goto label_0x4de034;
    r12 = [(id)r6 section];
    r13 = [(id)r9 count];
    if (r12 >= r13) goto label_0x4de034;
    r14 = [(id)r6 section];
    r15 = [(id)r9 objectAtIndexedSubscript:r14];
    r16 = hook_or_fn_0x4e2fb0(r15, @"modelsArray", r14);
    r17 = [NSArray class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, r16, r17, r14);
    if (!(r18 & 1)) goto label_0x4de0ec;
    r19 = [(id)r6 item];
    r20 = [(id)r16 count];
    if (r19 >= r20) goto label_0x4de0ec;
    r21 = [(id)r6 item];
    r22 = [(id)r16 objectAtIndexedSubscript:r21];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, DY_SDK_CALL(NSClassFromString, @"AWECommentModel"), r21);
    goto label_0x4de0f0;

label_0x4de034: ;
    if (!0) goto label_0x4de09c;
    r24 = hook_or_fn_0x4e3af8(0);
    r25 = hook_or_fn_0x4eb2cc(r24);
    if (!r25) goto label_0x4de09c;
    r26 = [NSArray arrayWithObjects:&local_0x0 count:1];
    goto label_0x4de0a4;

label_0x4de0a4: ;
    r27 = hook_or_fn_0x031004(arg0);
    r28 = hook_or_fn_0x4e972c(NSArray0__struct, @"评论表情长按", r27);
    if ((1 & 1)) goto label_0x4de0d4;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x4de0f8;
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
    r1 = [super init];
    if (!r1) goto label_0x4dbea4;
    r2 = [NSMutableArray array];
    *(r1 + 0x8) = r2;
    r3 = [NSMutableArray array];
    *(r1 + 0x10) = r3;
    r4 = [NSMutableArray array];
    *(r1 + 0x18) = r4;
    r5 = [NSMutableArray array];
    *(r1 + 0x20) = r5;
    r6 = [NSMutableArray array];
    *(r1 + 0x28) = r6;
    r7 = [NSMutableSet set];
    *(r1 + 0x30) = r7;

label_0x4dbea4: ;
    return r1;
}

// [0x4dbeb0..0x4dbeb8]
- (void)beginWithClear:(BOOL)clear style:(NSInteger)style {
    [self beginWithClear:clear style:style animateSlotChanges:0];
    return;
}

// [0x4dbeb8..0x4dbf10]
- (void)beginWithClear:(BOOL)clear style:(NSInteger)style animateSlotChanges:(BOOL)animateSlotChanges {
    DYVal r1, r2;
    *(self + 0x48) = 1;
    *(self + 0x38) = clear;
    *(self + 0x40) = style;
    *(self + 0x39) = animateSlotChanges;
    r1 = [self[0x30] removeAllObjects];
    r2 = [CATransaction begin];
    if (!(animateSlotChanges & 1)) goto label_0x4dbefc;
    return;

label_0x4dbefc: ;
    [CATransaction setDisableActions:1];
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
    r1 = [self[0x10] copy];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xf0) count:16];
    if (!r2) goto label_0x4dc03c;

label_0x4dbf50: ;

label_0x4dbf54: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4dbf64;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x4dbf64: ;
    r4 = [self[0x30] containsObject:v8[0]];
    if ((r4 & 1)) goto label_0x4dc024;
    r5 = [v8[0] layer];
    if (!r5) goto label_0x4dc01c;
    r6 = [v8[0] layer];
    r7 = [(id)r6 fillColor];
    if (!r7) goto label_0x4dbfdc;
    r8 = [v8[0] layer];
    r9 = [(id)r8 fillColor];
    r10 = DY_SDK_CALL(CGColorGetAlpha, r9, v8[0]);
    if (d8 == 0.0) goto label_0x4dbfe4;
    goto label_0x4dc01c;

label_0x4dbfe4: ;
    r11 = [v8[0] color];
    r12 = [(id)r11 CGColor];
    r13 = [v8[0] layer];
    r14 = [(id)r13 setFillColor:r12];

label_0x4dc01c: ;
    r15 = [self[0x10] removeObject:v8[0]];
    if ((0 + 1) < r2) goto label_0x4dbf54;
    r16 = [(id)r1 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xf0) count:16];
    if (r16) goto label_0x4dbf50;
    r17 = [self[0x18] copy];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0xc0 objects:&local_0x2c0 count:16];
    if (!r18) goto label_0x4dc0fc;

label_0x4dc064: ;

label_0x4dc068: ;
    if ((*v8) == (*v8)) goto label_0x4dc078;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x4dc078: ;
    r20 = [self[0x30] containsObject:v8[0]];
    if ((r20 & 1)) goto label_0x4dc0e0;
    r21 = [v8[0] layer];
    r22 = [(id)r21 shadowOpacity];
    if (d8 != 0.0) goto label_0x4dc0d8;
    r23 = [v8[0] opacity];
    r24 = [v8[0] layer];
    r25 = [(id)r24 setShadowOpacity:v8[0]];

label_0x4dc0d8: ;
    r26 = [self[0x18] removeObject:v8[0]];
    if ((0 + 1) < r18) goto label_0x4dc068;
    r27 = [(id)r17 countByEnumeratingWithState:&local_0xc0 objects:&local_0x2c0 count:16];
    if (r27) goto label_0x4dc064;
    r28 = [self[0x20] copy];
    r29 = [(id)r28 countByEnumeratingWithState:&local_0x80 objects:&local_0x240 count:16];
    if (!r29) goto label_0x4dc1c0;

label_0x4dc124: ;
    if ((*v8) == (*v8)) goto label_0x4dc134;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x4dc134: ;
    r31 = [self[0x30] containsObject:v8[0]];
    if ((r31 & 1)) goto label_0x4dc1a4;
    r32 = [v8[0] retirement];
    if (r32) goto label_0x4dc1a4;
    r33 = [v8[0] glass];
    if (self[0x39] != 1) goto label_0x4dc194;
    r34 = [(id)r33 frame];
    r35 = [self retireSlot:v8[0] toFrame:v3];
    goto label_0x4dc1a4;

label_0x4dc194: ;
    r36 = [(id)v0 removeFromSuperview];
    r37 = [self[0x20] removeObject:v8[0]];
    if ((0 + 1) < r29) goto label_0x4dc128;
    r38 = [(id)r28 countByEnumeratingWithState:&local_0x80 objects:&local_0x240 count:16];
    if (r38) goto label_0x4dc124;
    r39 = [self[0x28] copy];
    r40 = [(id)r39 countByEnumeratingWithState:&local_0x40 objects:&local_0x1c0 count:16];
    if (!r40) goto label_0x4dc2b0;

label_0x4dc1e4: ;
    if ((*v8) == (*v8)) goto label_0x4dc1f4;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r39);
    r42 = [self[0x30] containsObject:(*v8)[0]];
    if ((r42 & 1)) goto label_0x4dc294;
    r43 = [(*v8)[0] view];
    r44 = [(id)r43 layer];
    r45 = [(id)r44 mask];
    r46 = [(*v8)[0] layer];
    if (r45 != r46) goto label_0x4dc28c;
    r47 = [(*v8)[0] view];
    r48 = [(id)r47 layer];
    r49 = [(id)r48 setMask:0];

label_0x4dc28c: ;
    r50 = [self[0x28] removeObject:(*v8)[0]];
    if ((0 + 1) < r40) goto label_0x4dc1e8;
    r51 = [(id)r39 countByEnumeratingWithState:&local_0x40 objects:&local_0x1c0 count:16];
    if (r51) goto label_0x4dc1e4;
    r52 = [self[0x8] copy];
    r53 = [(id)r52 countByEnumeratingWithState:&local_0x0 objects:&local_0x140 count:16];
    if (!r53) goto label_0x4dc31c;

label_0x4dc2d0: ;
    if ((*v8) == (*v8)) goto label_0x4dc2e0;
    r54 = DY_SDK_CALL(objc_enumerationMutation, r52);
    r55 = [self[0x30] containsObject:(*v8)[0]];
    if ((r55 & 1)) goto label_0x4dc300;
    r56 = [self restoreBacking:(*v8)[0]];
    r57 = [self[0x8] removeObject:(*v8)[0]];
    if ((0 + 1) < r53) goto label_0x4dc2d4;
    r58 = [(id)r52 countByEnumeratingWithState:&local_0x0 objects:&local_0x140 count:16];
    if (r58) goto label_0x4dc2d0;
    r59 = [self[0x30] removeAllObjects];
    r60 = [CATransaction commit];
    *(self + 0x48) = 0;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x4dc34c;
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
    r1 = [self[0x10] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x4dc3d0;

label_0x4dc388: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4dc398;
    r2 = DY_SDK_CALL(objc_enumerationMutation, self[0x10]);

label_0x4dc398: ;
    r3 = [v8[0] layer];
    if (r3 == clearFillOfShapeLayer) goto label_0x4dc3d8;
    if ((0 + 1) < r1) goto label_0x4dc38c;
    r4 = [self[0x10] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x4dc388;
    goto label_0x4dc3e4;
    if (v8[0]) goto label_0x4dc440;

label_0x4dc3e4: ;
    r5 = [DKChatGlassLayerBacking new];
    r6 = [(id)r5 setLayer:clearFillOfShapeLayer];
    r7 = [clearFillOfShapeLayer fillColor];
    if (!r7) goto label_0x4dc424;
    r8 = [clearFillOfShapeLayer fillColor];
    r9 = [UIColor colorWithCGColor:r8];
    goto label_0x4dc428;

label_0x4dc424: ;
    r10 = [(id)r5 setColor:0];
    if (!r7) goto label_0x4dc438;

label_0x4dc438: ;
    r11 = [self[0x10] addObject:r5];
    r12 = [clearFillOfShapeLayer fillColor];
    if (!r12) goto label_0x4dc47c;
    r13 = [clearFillOfShapeLayer fillColor];
    r14 = DY_SDK_CALL(CGColorGetAlpha, r13, r5);
    if (d0 <= 0.0) goto label_0x4dc47c;
    r15 = [clearFillOfShapeLayer fillColor];
    r16 = [UIColor colorWithCGColor:r15];
    r17 = [(id)r5 setColor:r16];

label_0x4dc47c: ;
    r18 = [self[0x30] addObject:r5];
    r19 = [UIColor clearColor];
    r20 = [(id)r19 CGColor];
    r21 = [clearFillOfShapeLayer setFillColor:r20];
    if ((*stack_chk_guard) != v8) goto label_0x4dc4c0;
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
    r1 = clearShadowOfView.layer;
    if (!r1) goto label_0x4dc5b4;
    r2 = [self[0x18] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x4dc548;

label_0x4dc508: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4dc518;
    r3 = DY_SDK_CALL(objc_enumerationMutation, self[0x18]);
    r4 = [(*v8)[0] layer];
    if (r4 == r1) goto label_0x4dc550;
    if ((0 + 1) < r2) goto label_0x4dc50c;
    r5 = [self[0x18] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x4dc508;
    goto label_0x4dc55c;
    if ((*v8)[0]) goto label_0x4dc578;

label_0x4dc55c: ;
    r6 = [DKChatGlassShadowBacking new];
    r7 = [(id)r6 setLayer:r1];
    r8 = [self[0x18] addObject:r6];
    r9 = [(id)r1 shadowOpacity];
    if (d0 <= 0.0) goto label_0x4dc590;
    r10 = [(id)r1 shadowOpacity];
    r11 = [(id)r6 setOpacity:r6];

label_0x4dc590: ;
    r12 = [self[0x30] addObject:r6];
    r13 = [(id)r1 shadowOpacity];
    if (d0 == 0.0) goto label_0x4dc5b0;
    r14 = [(id)r1 setShadowOpacity:r6];
    if ((*stack_chk_guard) != v8) goto label_0x4dc5c8;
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
    r1 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x4dc63c;

label_0x4dc5fc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4dc60c;
    r2 = DY_SDK_CALL(objc_enumerationMutation, self[0x8]);
    r3 = [(*v8)[0] view];
    if (r3 == backingOfView) goto label_0x4dc644;
    if ((0 + 1) < r1) goto label_0x4dc600;
    r4 = [self[0x8] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x4dc5fc;

label_0x4dc63c: ;
    goto label_0x4dc648;
    if ((*stack_chk_guard) != v8) goto label_0x4dc664;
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
    r1 = [self backingOfView:tracksBackingOfView];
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
    r1 = [self backingOfView:clearBackingOfView];
    if (r1) goto label_0x4dc714;
    r2 = [DKChatGlassBacking new];
    r3 = [(id)r2 setView:clearBackingOfView];
    r4 = [clearBackingOfView backgroundColor];
    r5 = [(id)r2 setColor:r4];
    r6 = [clearBackingOfView isOpaque];
    r7 = [(id)r2 setOpaque:r6];
    r8 = [self[0x8] addObject:r2];

label_0x4dc714: ;
    r9 = [self[0x30] addObject:r2];
    r10 = [clearBackingOfView backgroundColor];
    if (!r10) goto label_0x4dc788;
    r11 = [clearBackingOfView backgroundColor];
    r12 = [UIColor clearColor];
    r13 = [(id)r11 isEqual:r12];
    if ((r13 & 1)) goto label_0x4dc788;
    r14 = [clearBackingOfView backgroundColor];
    r15 = [(id)r2 setColor:r14];
    r16 = [clearBackingOfView isOpaque];
    if (!r16) goto label_0x4dc798;
    r17 = [(id)r2 setOpaque:1];
    r18 = [UIVisualEffectView class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, clearBackingOfView, r18, 1);
    if (!(r19 & 1)) goto label_0x4dc7e8;
    r20 = [clearBackingOfView effect];
    if (!r20) goto label_0x4dc7e4;
    r21 = [clearBackingOfView effect];
    r22 = [(id)r2 setEffect:r21];
    r23 = [clearBackingOfView setEffect:0];

label_0x4dc7e8: ;
    r24 = [clearBackingOfView backgroundColor];
    r25 = [UIColor clearColor];
    r26 = [(id)r24 isEqual:r25];
    if ((r26 & 1)) goto label_0x4dc834;
    r27 = [UIColor clearColor];
    r28 = [clearBackingOfView setBackgroundColor:r27];
    r29 = [clearBackingOfView isOpaque];
    if (!r29) goto label_0x4dc840;
    r30 = [clearBackingOfView setOpaque:0];

label_0x4dc840: ;
    r31 = [(id)r2 color];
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
    r1 = restoreBacking.view;
    if (!r1) goto label_0x4dc960;
    r2 = [(id)r1 backgroundColor];
    r3 = [UIColor clearColor];
    r4 = [(id)r2 isEqual:r3];
    if (!r4) goto label_0x4dc8ec;
    r5 = [restoreBacking color];
    r6 = [(id)r1 setBackgroundColor:r5];

label_0x4dc8ec: ;
    r7 = [restoreBacking opaque];
    if (!r7) goto label_0x4dc908;
    r8 = [(id)r1 isOpaque];
    if ((r8 & 1)) goto label_0x4dc908;
    r9 = [(id)r1 setOpaque:1];
    r10 = [UIVisualEffectView class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r10, 1);
    if (!(r11 & 1)) goto label_0x4dc960;
    r12 = [(id)r1 effect];
    if (r12) goto label_0x4dc95c;
    r13 = [restoreBacking effect];
    if (!r13) goto label_0x4dc960;
    r14 = [restoreBacking effect];
    r15 = [(id)r1 setEffect:r14];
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
    r1 = [NSObject new];
    r2 = [retireSlot setRetirement:r1];
    r3 = [retireSlot setConfigured:0];
    *&local_0x38 = /* weak */ self;
    r4 = [CATransaction begin];
    r5 = [CATransaction setCompletionBlock:&local_0x0];
    r6 = [retireSlot glass];
    r7 = [(id)r6 frame];
    r8 = DY_SDK_CALL(CGRectEqualToRect, r7, &local_0x38, &local_0x0, toFrame);
    if ((r8 & 1)) goto label_0x4dca30;
    r9 = [retireSlot glass];
    r10 = [(id)r9 setFrame:CGRectMake(1.60807e-314, toFrame, d2, d3)];

label_0x4dca30: ;
    r11 = [retireSlot glass];
    r12 = [(id)r11 applyEffect:0];
    r13 = [CATransaction commit];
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
    [self[0x20] removeObject:removeSlot];
    return;
}

// [0x4dcaa8..0x4dcb4c]
- (id)existingSlotForSource:(id)existingSlotForSource {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!existingSlotForSource) goto label_0x4dcb2c;
    r1 = [self[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x4dcb18;

label_0x4dcad8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4dcae8;
    r2 = DY_SDK_CALL(objc_enumerationMutation, self[0x20]);
    r3 = [(*v8)[0] source];
    if (r3 == existingSlotForSource) goto label_0x4dcb20;
    if ((0 + 1) < r1) goto label_0x4dcadc;
    r4 = [self[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r4) goto label_0x4dcad8;

label_0x4dcb18: ;
    goto label_0x4dcb24;
    goto label_0x4dcb30;

label_0x4dcb2c: ;
    if ((*stack_chk_guard) != v8) goto label_0x4dcb48;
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
    r1 = [self existingSlotForSource:moveSlotFromSource];
    if (!toSource) goto label_0x4dcc38;
    if (!r1) goto label_0x4dcc38;
    r2 = [(id)r1 retirement];
    if (!r2) goto label_0x4dcba8;
    goto label_0x4dcc38;

label_0x4dcba8: ;
    if (moveSlotFromSource == toSource) goto label_0x4dcc34;
    r3 = [self existingSlotForSource:toSource];
    if (!r3) goto label_0x4dcbe0;
    r4 = [(id)r3 retirement];
    if (!r4) goto label_0x4dcc2c;
    r5 = [(id)r3 setSource:0];
    r6 = [(id)r3 glass];
    r7 = [(id)r6 setFlexSourceView:0];
    r8 = [(id)r1 setSource:toSource];
    r9 = [(id)r1 glass];
    r10 = [(id)r9 setFlexSourceView:toSource];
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
    r1 = DY_SDK_CALL(CGRectIsEmpty, in, v30, prepareGlassFor, in);
    if ((r1 & 1)) goto label_0x4dccc4;
    r2 = hook_or_fn_0x4ddb78(r1, v30, prepareGlassFor, in);
    if (!r2) goto label_0x4dccc4;
    r3 = [self existingSlotForSource:prepareGlassFor];
    if (r3) goto label_0x4dccc4;
    r4 = [self slotForSource:prepareGlassFor in:in initialFrame:fromFrame];
    return;

label_0x4dccc4: ;
    return;
}

// [0x4dccd4..0x4dcd60]
- (void)retireGlassFor:(id)retireGlassFor toFrame:(CGRect)toFrame {
    DYVal r1, r2, r3, r4, r5;
    DYVal v30;
    if (self[0x39] != 1) goto label_0x4dcd54;
    r1 = DY_SDK_CALL(CGRectIsEmpty, retireGlassFor, v30, retireGlassFor, toFrame);
    if ((r1 & 1)) goto label_0x4dcd54;
    r2 = hook_or_fn_0x4ddb78(r1, v30, retireGlassFor, toFrame);
    if (!r2) goto label_0x4dcd54;
    r3 = [self existingSlotForSource:retireGlassFor];
    if (!r3) goto label_0x4dcd50;
    r4 = [(id)r3 retirement];
    if (r4) goto label_0x4dcd50;
    r5 = [self retireSlot:r3 toFrame:toFrame];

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
    r1 = DY_SDK_CALL(CGRectIsEmpty, radius, v30, placeGlassFor, in);
    if ((r1 & 1)) goto label_0x4dcdcc;
    r2 = hook_or_fn_0x4ddb78(r1, v30, placeGlassFor, in);
    if (!r2) goto label_0x4dcdcc;
    if (!(self[0x39] & 1)) goto label_0x4dcdd4;
    goto label_0x4dcdd8;

label_0x4dcdcc: ;
    goto label_0x4dce60;

label_0x4dcdd8: ;
    r3 = [self slotForSource:placeGlassFor in:in initialFrame:v4];
    r4 = [(id)r3 glass];
    r5 = [(id)r4 frame];
    r6 = DY_SDK_CALL(CGRectEqualToRect, r5, placeGlassFor, in);
    if ((r6 & 1)) goto label_0x4dce38;
    r7 = [(id)r3 glass];
    r8 = [(id)r7 setFrame:CGRectMake(d0, d1, d2, d3)];
    r9 = [self configureSlot:r3 shape:frame radius:shape interactive:radius tint:v6];
    r10 = [(id)r3 glass];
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
    r1 = [self slotForSource:pinGlassFor in:in initialFrame:shape];
    r2 = [(id)r1 pins];
    r3 = [(id)r2 count];
    r4 = [(id)r1 pins];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r5) goto label_0x4dcf58;

label_0x4dcf18: ;
    if ((*v8) == (*CGRectZero)) goto label_0x4dcf28;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x4dcf28: ;
    if (!((r3 != 0) & 1)) goto label_0x4dcf3c;
    r7 = [v8[0] isActive];
    goto label_0x4dcf40;

label_0x4dcf3c: ;
    if ((0 + 1) < r5) goto label_0x4dcf1c;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r8) goto label_0x4dcf18;
    if ((0 & 1)) goto label_0x4dd000;
    r9 = [(id)r1 pins];
    r10 = [NSLayoutConstraint deactivateConstraints:((r9 == 0) ? NSArray0__struct : r9)];
    r11 = [(id)r1 glass];
    r12 = [(id)r11 setTranslatesAutoresizingMaskIntoConstraints:0];
    r13 = [(id)r1 glass];
    r14 = (interactive[0x10])(interactive, r13, 0, &local_0x40);
    r15 = [(id)r1 setPins:r14];
    r16 = [(id)r1 pins];
    r17 = [NSLayoutConstraint activateConstraints:r16];
    r18 = [self configureSlot:r1 shape:shape radius:radius interactive:0 tint:v6];
    r19 = [(id)r1 glass];
    if ((*stack_chk_guard) != interactive[0x10]) goto label_0x4dd044;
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
    r1 = [self existingSlotForSource:slotForSource];
    if (r1) goto label_0x4dd0f8;
    r2 = [DKChatGlassSlot new];
    r3 = [(id)r2 setSource:slotForSource];
    r4 = [[DKChatGlassView alloc] initWithFrame:CGRectMake(slotForSource, in, initialFrame, d3)];
    r5 = [(id)r2 setGlass:r4];
    r6 = [(id)r2 glass];
    r7 = [(id)r6 setUserInteractionEnabled:0];
    r8 = [(id)r2 glass];
    r9 = [(id)r8 setFlexSourceView:slotForSource];
    r10 = [self[0x20] addObject:r2];
    r11 = [(id)r2 setRetirement:0];
    r12 = [self[0x30] addObject:r2];
    if (r1) goto label_0x4dd168;
    if (self[0x39] != 1) goto label_0x4dd168;
    r13 = [UIView performWithoutAnimation:&local_0x0];
    goto label_0x4dd23c;

label_0x4dd168: ;
    r14 = [(id)r2 glass];
    r15 = [(id)r14 superview];
    if (r15 != in) goto label_0x4dd214;
    r16 = in.subviews;
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r17) goto label_0x4dd210;

label_0x4dd1c8: ;
    if ((*v8) == (*v8)) goto label_0x4dd1d8;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x4dd1d8: ;
    if (v8[0] == r14) goto label_0x4dd26c;
    r19 = [DKGlassFlexView class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r19);
    if (!(r20 & 1)) goto label_0x4dd210;
    if ((0 + 1) < r17) goto label_0x4dd1cc;
    r21 = [(id)r16 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r21) goto label_0x4dd1c8;
    r22 = [(id)r2 glass];
    r23 = [in insertSubview:r22 atIndex:0];

label_0x4dd238: ;

label_0x4dd23c: ;
    if ((*stack_chk_guard) != v8) goto label_0x4dd27c;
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
    r1 = [configureSlot glass];
    r2 = [configureSlot configured];
    if (!r2) goto label_0x4dd2e8;
    r3 = [configureSlot shape];
    if (r3 != shape) goto label_0x4dd2e8;
    r4 = [configureSlot radius];
    if (configureSlot == d8) goto label_0x4dd388;
    r5 = [configureSlot setShape:shape];
    r6 = [configureSlot setRadius:shape];
    r7 = [UICornerRadius fixedRadius:shape];
    if (shape != 1) goto label_0x4dd354;
    r8 = [UICornerRadius containerConcentricRadiusWithMinimum:shape];
    r9 = [UICornerConfiguration configurationWithUniformTopRadius:r7 uniformBottomRadius:r8];
    goto label_0x4dd368;
    r10 = [(id)r9 configurationWithUniformRadius:r7];
    r11 = [(id)r1 setCornerConfiguration:r10];
    if (shape != 1) goto label_0x4dd380;

label_0x4dd388: ;
    r12 = [configureSlot tint];
    if (r12 == interactive) goto label_0x4dd3c4;
    r13 = [configureSlot tint];
    r14 = [(id)r13 isEqual:interactive];
    goto label_0x4dd3c8;

label_0x4dd3c4: ;
    r15 = [configureSlot configured];
    if (!r15) goto label_0x4dd410;
    r16 = [configureSlot clear];
    if (self[0x38] != r16) goto label_0x4dd410;
    r17 = [configureSlot style];
    if (r17 != self[0x40]) goto label_0x4dd410;
    r18 = [configureSlot interactive];
    if (!(self[0x40] & 1)) goto label_0x4dd52c;

label_0x4dd410: ;
    r19 = [configureSlot setClear:self[0x38]];
    r20 = [configureSlot setStyle:self[0x40]];
    r21 = [configureSlot setInteractive:radius];
    r22 = [configureSlot setTint:interactive];
    if (!(self[0x38] & 1)) goto label_0x4dd448;
    goto label_0x4dd44c;

label_0x4dd448: ;

label_0x4dd44c: ;
    r23 = [(id)r1 setOverrideUserInterfaceStyle:v2];
    r24 = [UIGlassEffect effectWithStyle:self[0x38]];
    r25 = [(id)r24 setInteractive:radius];
    if (!interactive) goto label_0x4dd484;
    goto label_0x4dd4b4;

label_0x4dd484: ;
    if (self[0x38] != 1) goto label_0x4dd4ac;
    r26 = hook_or_fn_0x02c874(self[0x40]);
    goto label_0x4dd4b4;

label_0x4dd4ac: ;
    r27 = [(id)r24 setTintColor:0];
    if (!0) goto label_0x4dd4c4;

label_0x4dd4c4: ;
    if (self[0x39] != 1) goto label_0x4dd4dc;
    r28 = [configureSlot configured];
    if (!(r28 & 1)) goto label_0x4dd520;

label_0x4dd4dc: ;
    r29 = [UIView performWithoutAnimation:&local_0x0];
    goto label_0x4dd528;
    r30 = [(id)r1 applyEffect:r24];
    r31 = [configureSlot setConfigured:1];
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
    r1 = toGlass.superview;
    if (!r1) goto label_0x4dd8e0;
    r2 = [self[0x28] countByEnumeratingWithState:&local_0x20 objects:&local_0x68 count:16];
    if (!r2) goto label_0x4dd5f0;

label_0x4dd5a4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4dd5b4;
    r3 = DY_SDK_CALL(objc_enumerationMutation, self[0x28]);

label_0x4dd5b4: ;
    r4 = [v8[0] view];
    if (r4 == maskView) goto label_0x4dd5f8;
    if ((0 + 1) < r2) goto label_0x4dd5a8;
    r5 = [self[0x28] countByEnumeratingWithState:&local_0x20 objects:&local_0x68 count:16];
    if (r5) goto label_0x4dd5a4;

label_0x4dd5f0: ;
    goto label_0x4dd5fc;
    r6 = maskView.layer;
    r7 = [(id)r6 mask];
    if (!r7) goto label_0x4dd8fc;
    r8 = maskView.layer;
    r9 = [(id)r8 mask];
    r10 = [0 layer];
    if (r9 != r10) goto label_0x4dd8dc;
    if (!0) goto label_0x4dd904;

label_0x4dd674: ;
    r11 = [self[0x30] addObject:0];
    r12 = toGlass.superview;
    r13 = toGlass.frame;
    r14 = [(id)r12 convertRect:maskView toView:v3];
    r15 = maskView.bounds;
    r16 = DY_SDK_CALL(CGRectGetMinX, r15, maskView);
    r17 = maskView.bounds;
    r18 = DY_SDK_CALL(CGRectGetMinY, r17, maskView);
    r19 = [toGlass effectiveRadiusForCorner:1];
    r20 = [toGlass effectiveRadiusForCorner:2];
    r21 = [toGlass effectiveRadiusForCorner:8];
    r22 = [toGlass effectiveRadiusForCorner:4];
    r23 = DY_SDK_CALL(CGRectGetWidth, r22, 4);
    r24 = DY_SDK_CALL(CGRectGetHeight, r23, 4);
    r25 = DY_SDK_CALL(CGRectGetMinX, r24, 4);
    r26 = DY_SDK_CALL(CGRectGetMaxX, r25, 4);
    r27 = DY_SDK_CALL(CGRectGetMinY, r26, 4);
    r28 = DY_SDK_CALL(CGRectGetMaxY, r27, 4);
    r29 = [UIBezierPath bezierPath];
    r30 = [(id)r29 moveToPoint:4];
    r31 = [(id)r29 addArcWithCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r32 = [(id)r29 addArcWithCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r33 = [(id)r29 addArcWithCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r34 = [(id)r29 addArcWithCenter:1 radius:v3 startAngle:v4 endAngle:v5 clockwise:v6];
    r35 = [(id)r29 closePath];
    r36 = maskView.bounds;
    r37 = [0 layer];
    r38 = [(id)r37 setFrame:CGRectMake((d14 + d2), (d10 + (d12 - d0)), d2, 0.0)];
    r39 = [(id)r29 CGPath];
    r40 = [0 layer];
    r41 = [(id)r40 setPath:r39];
    r42 = maskView.layer;
    r43 = [(id)r42 mask];
    r44 = [0 layer];
    if (r43 == r44) goto label_0x4dd8d8;
    r45 = [0 layer];
    r46 = maskView.layer;
    r47 = [(id)r46 setMask:r45];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x4dd944;
    return;
    if (0) goto label_0x4dd674;

label_0x4dd904: ;
    r48 = [DKChatGlassMask new];
    r49 = [(id)r48 setView:maskView];
    r50 = CAShapeLayer.layer;
    r51 = [(id)r48 setLayer:r50];
    r52 = [r29[0x28] addObject:r48];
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
    r1 = [self[0x28] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r1) goto label_0x4ddac0;

label_0x4dd98c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4dd99c;
    r2 = DY_SDK_CALL(objc_enumerationMutation, self[0x28]);

label_0x4dd99c: ;
    r3 = [v8[0] view];
    if (r3 == followBoundsOfMaskedView) goto label_0x4dd9c8;
    goto label_0x4ddaa8;

label_0x4dd9c8: ;
    r4 = followBoundsOfMaskedView.layer;
    r5 = [(id)r4 mask];
    r6 = [v8[0] layer];
    if (r5 == r6) goto label_0x4dda1c;
    goto label_0x4ddaa8;

label_0x4dda1c: ;
    r7 = [v8[0] layer];
    r8 = [(id)r7 frame];
    r9 = followBoundsOfMaskedView.bounds;
    r10 = DY_SDK_CALL(CGRectEqualToRect, r9);
    if ((r10 & 1)) goto label_0x4ddaa8;
    r11 = [CATransaction begin];
    r12 = [CATransaction setDisableActions:1];
    r13 = followBoundsOfMaskedView.bounds;
    r14 = [v8[0] layer];
    r15 = [(id)r14 setFrame:CGRectMake(d0, d1, d2, d3)];
    r16 = [CATransaction commit];
    if ((0 + 1) < r1) goto label_0x4dd990;
    r17 = [self[0x28] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r17) goto label_0x4dd98c;
    if ((*stack_chk_guard) != r10) goto label_0x4ddad8;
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

// [0x4ddae4..0x4ddb10]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x4ddc18..0x4ddc8c]
+ (id)storeForOwner:(id)storeForOwner create:(BOOL)create {
    DYVal r1, r2, r3;
    if (!storeForOwner) goto label_0x4ddc78;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, storeForOwner, 0x88bd34, storeForOwner, create);
    if (!create) goto label_0x4ddc7c;
    if (r1) goto label_0x4ddc7c;
    r2 = [DKChatGlassStore new];
    r3 = DY_SDK_CALL(objc_setAssociatedObject, storeForOwner, 0x88bd34, r2, 1);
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
    r1 = [self storeForOwner:removeStoreForOwner create:0];
    if (!r1) goto label_0x4ddd28;
    r2 = [(id)r1 syncing];
    if ((r2 & 1)) goto label_0x4ddd28;
    r3 = [r1[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x4ddd0c;

label_0x4ddcdc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x4ddcec;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r1[0x20]);
    r5 = [(*v8)[0] setRetirement:0];
    if ((0 + 1) < r3) goto label_0x4ddce0;
    r6 = [r1[0x20] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x4ddcdc;
    r7 = [(id)r1 beginWithClear:0 style:0];
    r8 = [(id)r1 end];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, removeStoreForOwner, 0x88bd34, 0, 1);
    if ((*stack_chk_guard) != (*v8)) goto label_0x4ddd40;
    return;

label_0x4ddd40: ;

label_0x4ddce0: ;
label_0x4ddcec: ;
label_0x4ddd0c: ;
label_0x4ddd28: ;
    return;
}

@end
