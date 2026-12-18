// ============================================================================
//  TKKSCoverFlowHeaderView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCoverFlowHeaderView : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x882a28 | Instance Size: 160 bytes
//  Members   : 20 ivars, 24 properties, 58 methods, 10 helper/hook funcs
//  Pref Keys : tkks.shimmer
//  Class Refs: CABasicAnimation, CADisplayLink, CAGradientLayer, CAMediaTimingFunction, CATransaction, NSArray, NSMutableArray, NSMutableString (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x145dd8..0x145de8]
DYVal hook_or_fn_0x145dd8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x145de4;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg2, arg3);

label_0x145de4: ;
    return v0;
}

// [0x145de8..0x145e0c]
DYVal hook_or_fn_0x145de8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(presentCardMaterialSheet));
    return *(arg0 + 0x20);
}

// [0x145e0c..0x145e54] // Refs: TKKSConfig
DYVal hook_or_fn_0x145e0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(removePiecesImageAtIndex:forScope:), arg0[0x30], arg0[0x20]);
    if (!arg0[0x28]) goto label_0x145e4c;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg0[0x30], arg0[0x20]);

label_0x145e4c: ;
    return v0;
}

// [0x145e54..0x145e98] // Refs: TKKSConfig
DYVal hook_or_fn_0x145e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(clearPiecesImagesForScope:), arg0[0x20]);
    if (!arg0[0x28]) goto label_0x145e90;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg0[0x20], arg3);

label_0x145e90: ;
    return v0;
}

// [0x145e98..0x145f1c]
DYVal hook_or_fn_0x145e98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30;
    r1 = DYCallSDK(CGAffineTransformMakeTranslation, arg0, arg1, arg2, arg3);
    r2 = DYCallSDK(CGAffineTransformRotate, &local_0x0, arg1, arg2, arg3);
    r3 = DYCallSDK(CGAffineTransformScale, &local_0x0, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x30);
    r5 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    return r5;
}

// [0x145f1c..0x145fd0]
DYVal hook_or_fn_0x145f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(arg0[0x20], @selector(polaroidCards));
    r2 = DYMsg(r1, @selector(removeObjectAtIndex:), 0);
    r3 = DYMsg(arg0[0x20], @selector(polaroidCards));
    r4 = DYMsg(r3, @selector(addObject:), arg0[0x28]);
    r5 = DYMsg(arg0[0x20], @selector(photoDeck));
    r6 = DYMsg(r5, @selector(count));
    if (!r6) goto label_0x145fb4;
    r7 = DYMsg(arg0[0x20], @selector(deckCursor));
    r8 = DYMsg(arg0[0x20], @selector(photoDeck));
    r9 = DYMsg(r8, @selector(count));
    r10 = DYMsg(arg0[0x20], @selector(setDeckCursor:), arg0[0x28]);
    r11 = DYMsg(arg0[0x20], @selector(applyPolaroidStackTransformsAnimated:), 1);
    return DYMsg(arg0[0x20], @selector(setIsFlipping:), 0);

label_0x145fb4: ;
    return (DYVal)DYVal();
}

// [0x145fd0..0x1462e0] // Refs: TKKSConfig
DYVal hook_or_fn_0x145fd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x30, local_0x60, local_0x90;
    DYVal cond, v0, v2;
    double d0 = 0.0;
    if (((2 >> 63) & 1)) goto label_0x1462d8;

label_0x14602c: ;
    r1 = DYMsg(arg0[0x20], @selector(polaroidCards));
    r2 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 2);
    r3 = DYMsg(arg0[0x20], @selector(stackContainer));
    r4 = DYMsg(r3, @selector(bringSubviewToFront:), r2);
    r5 = DYMsg(r2, @selector(viewWithTag:), 201);
    r6 = DYMsg(r2, @selector(viewWithTag:), 202);
    r7 = DYMsg(r2, @selector(viewWithTag:), 203);
    r8 = DYMsg(arg0[0x20], @selector(photoDeck));
    r9 = DYMsg(r8, @selector(count));
    if (!r9) goto label_0x1461fc;
    r10 = DYMsg(arg0[0x20], @selector(deckCursor));
    r11 = DYMsg(arg0[0x20], @selector(photoDeck));
    r12 = DYMsg(r11, @selector(count));
    r13 = DYMsg(arg0[0x20], @selector(photoDeck));
    r14 = DYMsg(r13, @selector(objectAtIndexedSubscript:), (r10 + 2));
    r15 = DYMsg(r5, @selector(setImage:), r14);
    if (2) goto label_0x14619c;
    r16 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r17 = DYMsg(r16, @selector(piecesTitle));
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x14619c;
    r19 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r20 = DYMsg(r19, @selector(piecesTitle));
    goto label_0x1461c8;

label_0x14619c: ;
    r21 = DYMsg(arg0[0x28], @selector(count));
    r22 = DYMsg(arg0[0x28], @selector(objectAtIndexedSubscript:), v2);
    r23 = DYMsg(r6, @selector(setText:), r22);
    if (!1) goto label_0x1461d8;

label_0x1461d8: ;
    if (!0) goto label_0x1461e8;

label_0x1461e8: ;
    if (2) goto label_0x1461f4;

label_0x1461f4: ;
    r24 = DYMsg(r5, @selector(setText:), arg0[0x30]);

label_0x1461fc: ;
    if (cond == 0) goto label_0x146240;
    if (2) goto label_0x146280;
    r25 = DYCallSDK(CGAffineTransformRotate, &local_0x90);
    r26 = DYMsg(r2, @selector(setTransform:), &local_0x90);
    goto label_0x1462bc;

label_0x146240: ;
    r27 = DYCallSDK(CGAffineTransformMakeTranslation);
    r28 = DYCallSDK(CGAffineTransformRotate, &local_0x30);
    r29 = DYCallSDK(CGAffineTransformScale, &local_0x30);
    r30 = DYMsg(r2, @selector(setTransform:), &local_0x60);
    goto label_0x1462bc;

label_0x146280: ;
    r31 = DYCallSDK(CGAffineTransformMakeTranslation);
    r32 = DYCallSDK(CGAffineTransformRotate, &local_0x30);
    r33 = DYCallSDK(CGAffineTransformScale, &local_0x30);
    r34 = DYMsg(r2, @selector(setTransform:), &local_0x60);

label_0x1462bc: ;
    r35 = DYMsg(v0, @selector(setAlpha:), d0);
    if (!(((2 - 1) >> 63) & 1)) goto label_0x14602c;

label_0x1462d8: ;
    return v0;

label_0x1461c8: ;
    return (DYVal)DYVal();
}

// [0x1462e0..0x146344] // GlobalBlock struct @ 0x73e5b0 | Refs: UIColor
DYVal __global_block_invoke_0x1462e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x146324;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    goto label_0x14633c;

label_0x146324: ;
    r3 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);

label_0x14633c: ;
    return v0;
}

// [0x146344..0x1463a8] // GlobalBlock struct @ 0x73e590 | Refs: UIColor
DYVal __global_block_invoke_0x146344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = DYMsg(arg1, @selector(userInterfaceStyle));
    if (r1 != 2) goto label_0x146374;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), arg2, arg3);
    goto label_0x1463a0;

label_0x146374: ;
    r3 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);

label_0x1463a0: ;
    return v0;
}

// [0x148c30..0x14906c] // GlobalBlock struct @ 0x73e570 | Refs: NSArray, UIColor
DYVal __global_block_invoke_0x148c30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x68, local_0x78, local_0x88, local_0x98, local_0xa8, local_0xb8, local_0xc8;
    DYVal stack_chk_guard, v29, v30, v4, v5;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r2 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xc8, 2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xc8, 2, v4, v5);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xc8, 2, v4, v5);
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb8, 2);
    r7 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xb8, 2, v4, v5);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xb8, 2, v4, v5);
    r9 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa8, 2);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xa8, 2, v4, v5);
    r11 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xa8, 2, v4, v5);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x98, 2);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x98, 2, v4, v5);
    r14 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x98, 2, v4, v5);
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x88, 2);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x88, 2, v4, v5);
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x88, 2, v4, v5);
    r18 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x78, 2);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x78, 2, v4, v5);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0x78, 2, v4, v5);
    r21 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x68, 2);
    r22 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xc8), 7);
    g_data_0x88d2e8 = r22;
    if (stack_chk_guard != g_data_0x88d2e8) goto label_0x149068;
    return v30;

label_0x149068: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSCoverFlowHeaderView

@implementation TKKSCoverFlowHeaderView

// [0x1463a8..0x146424]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCoverFlowHeaderView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x146418;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSCoverFlowHeaderView *)(id)DYVal(r1))->_slotViews = r2;
    ((TKKSCoverFlowHeaderView *)(id)DYVal(r1))->_displayChats = NSArray0__struct;
    ((TKKSCoverFlowHeaderView *)(id)DYVal(r1))->_scrollPos = 0;
    ((TKKSCoverFlowHeaderView *)(id)DYVal(r1))->_targetPos = 0;
    ((TKKSCoverFlowHeaderView *)(id)DYVal(r1))->_lastHapticIndex = -1;
    ((TKKSCoverFlowHeaderView *)(id)DYVal(r1))->_activeShimmerIndex = -1;
    r3 = DYMsg(r1, @selector(setupUI));
    r4 = DYMsg(r1, @selector(reloadFromConfig));

label_0x146418: ;
    return r1;
}

// [0x146424..0x146458]
- (void)dealloc {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(stopPhysicsLoop));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCoverFlowHeaderView")), @selector(dealloc));
    return;
}

// [0x146458..0x1464b0]
- (void)willMoveToWindow:(id)willMoveToWindow {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCoverFlowHeaderView")), @selector(willMoveToWindow:), willMoveToWindow);
    if (!willMoveToWindow) goto label_0x1464a0;
    r2 = DYMsg(self->_slotViews, @selector(count));
    if (!r2) goto label_0x1464a8;
    r3 = DYMsg(self, @selector(applyContinuousTransforms));
    goto label_0x1464a8;

label_0x1464a0: ;
    r4 = DYMsg(self, @selector(stopPhysicsLoop));

label_0x1464a8: ;
    return;
}

// [0x1464b0..0x146618]
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(self, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_ambientGlowLayer = r3;
    r4 = DYMsg(self->_ambientGlowLayer, @selector(setType:), DYVal(kCAGradientLayerRadial));
    r5 = DYMsg(self->_ambientGlowLayer, @selector(setStartPoint:), DYVal(kCAGradientLayerRadial));
    r6 = DYMsg(self->_ambientGlowLayer, @selector(setEndPoint:), DYVal(kCAGradientLayerRadial));
    r7 = DYMsg(self, @selector(layer));
    r8 = DYMsg(r7, @selector(addSublayer:), self->_ambientGlowLayer);
    r9 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_stageView = r9;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(self->_stageView, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(self->_stageView, @selector(setClipsToBounds:), 1);
    r13 = DYMsg(self, @selector(addSubview:), self->_stageView);
    r14 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handlePan:));
    self->_panGR = r14;
    r15 = DYMsg(self->_panGR, @selector(setDelegate:), self);
    r16 = DYMsg(self->_stageView, @selector(addGestureRecognizer:), self->_panGR);
    r17 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleTap:));
    self->_tapGR = r17;
    r18 = DYMsg(self->_stageView, @selector(addGestureRecognizer:), self->_tapGR);
    r19 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_hintLabel = r19;
    r20 = DYMsg(self->_hintLabel, @selector(setText:), @"← 左右跟手滑动切换 · 点正中卡片直达聊天 →");
    r21 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"← 左右跟手滑动切换 · 点正中卡片直达聊天 →", @selector(handleTap:));
    r22 = DYMsg(self->_hintLabel, @selector(setFont:), r21);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r24 = DYMsg(self->_hintLabel, @selector(setTextColor:), r23);
    r25 = DYMsg(self->_hintLabel, @selector(setTextAlignment:), 1);
    DYMsg(self, @selector(addSubview:), self->_hintLabel);
    return;
}

// [0x146618..0x147420]
- (id)buildCardSlotForItem:(id)buildCardSlotForItem paletteIndex:(NSUInteger)paletteIndex {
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
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221;
    DYVal local_0x90, local_0xa0, local_0xb0;
    DYVal stack_chk_guard, v2, v29, v3, v4, v5;
    r1 = DYMsg(objc_getClass("TKKSCoverFlowHeaderView"), @selector(cardPalettes));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), buildCardSlotForItem);
    r4 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r6 = DYMsg(r4, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r8 = DYMsg(r7, @selector(setTag:), 400);
    r9 = DYMsg(r7, @selector(layer));
    r10 = DYMsg(r9, @selector(setCornerRadius:), 22);
    r11 = DYMsg(r7, @selector(layer));
    r12 = DYMsg(r11, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r13 = DYMsg(r7, @selector(layer));
    r14 = DYMsg(r13, @selector(setBorderWidth:), 1.4);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), paletteIndex);
    r16 = DYMsg(r15, @selector(CGColor));
    r17 = DYMsg(r7, @selector(layer));
    r18 = DYMsg(r17, @selector(setBorderColor:), r16);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r20 = DYMsg(r19, @selector(CGColor));
    r21 = DYMsg(r7, @selector(layer));
    r22 = DYMsg(r21, @selector(setShadowColor:), r20);
    r23 = DYMsg(r7, @selector(layer));
    r24 = DYMsg(r23, @selector(setShadowOpacity:), r20);
    r25 = DYMsg(r7, @selector(layer));
    r26 = DYMsg(r25, @selector(setShadowRadius:), r20);
    r27 = DYMsg(r7, @selector(layer));
    r28 = DYMsg(r27, @selector(setShadowOffset:), r20);
    r29 = DYMsg(r4, @selector(addSubview:), r7);
    r30 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r31 = DYMsg(r30, @selector(setTag:), 401);
    r32 = DYMsg(r30, @selector(layer));
    r33 = DYMsg(r32, @selector(setCornerRadius:), 22);
    r34 = DYMsg(r30, @selector(layer));
    r35 = DYMsg(r34, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r36 = DYMsg(r30, @selector(setClipsToBounds:), 1);
    r37 = DYMsg(r7, @selector(addSubview:), r30);
    r38 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r39 = DYMsg(r38, @selector(setTag:), 402);
    r40 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r41 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r42 = DYMsg(r41, @selector(CGColor));
    r43 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 1);
    r44 = DYMsg(r43, @selector(CGColor));
    r45 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x90), 2);
    r46 = DYMsg(r40, @selector(setColors:), r45);
    r47 = DYMsg(r40, @selector(setStartPoint:), r45);
    r48 = DYMsg(r40, @selector(setEndPoint:), r45);
    r49 = DYMsg(r38, @selector(layer));
    r50 = DYMsg(r49, @selector(addSublayer:), r40);
    r51 = DYCallSDK(objc_setAssociatedObject, r38, g_data_0x88b3a8, r40, 1);
    r52 = DYMsg(r30, @selector(addSubview:), r38);
    r53 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r54 = DYMsg(r53, @selector(setTag:), 403);
    r55 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r56 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 403, 1);
    r57 = DYMsg(r56, @selector(CGColor));
    r58 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 403, 1);
    r59 = DYMsg(r58, @selector(CGColor));
    r60 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 403, 1);
    r61 = DYMsg(r60, @selector(CGColor));
    r62 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 3);
    r63 = DYMsg(r55, @selector(setColors:), r62);
    r64 = DYMsg(r55, @selector(setLocations:), @[@(0.0), @(0.45), @(1.0)]);
    r65 = DYMsg(r55, @selector(setStartPoint:), @[@(0.0), @(0.45), @(1.0)]);
    r66 = DYMsg(r55, @selector(setEndPoint:), @[@(0.0), @(0.45), @(1.0)]);
    r67 = DYMsg(r53, @selector(layer));
    r68 = DYMsg(r67, @selector(addSublayer:), r55);
    r69 = DYCallSDK(objc_setAssociatedObject, r53, g_data_0x88b3b0, r55, 1);
    r70 = DYMsg(r30, @selector(addSubview:), r53);
    r71 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r72 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r53, 1);
    r73 = DYMsg(r72, @selector(CGColor));
    r74 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r53, 1);
    r75 = DYMsg(r74, @selector(CGColor));
    r76 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r53, 1);
    r77 = DYMsg(r76, @selector(CGColor));
    r78 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb0, 3);
    r79 = DYMsg(r71, @selector(setColors:), r78);
    r80 = DYMsg(r71, @selector(setLocations:), @[@(0.32), @(0.5), @(0.68)]);
    r81 = DYMsg(r71, @selector(setStartPoint:), @[@(0.32), @(0.5), @(0.68)]);
    r82 = DYMsg(r71, @selector(setEndPoint:), @[@(0.32), @(0.5), @(0.68)]);
    r83 = DYMsg(r71, @selector(setOpacity:), @[@(0.32), @(0.5), @(0.68)]);
    r84 = DYMsg(r30, @selector(layer));
    r85 = DYMsg(r84, @selector(addSublayer:), r71);
    r86 = DYCallSDK(objc_setAssociatedObject, r4, g_data_0x88b3b8, r71, 1);
    r87 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    r88 = DYMsg(r87, @selector(setTag:), 404);
    r89 = DYMsg(r87, @selector(setContentMode:), 2);
    r90 = DYMsg(r87, @selector(setClipsToBounds:), 1);
    r91 = DYMsg(r87, @selector(layer));
    r92 = DYMsg(r91, @selector(setCornerRadius:), 24);
    r93 = DYMsg(r87, @selector(layer));
    r94 = DYMsg(r93, @selector(setBorderWidth:), 2);
    r95 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 1, 1);
    r96 = DYMsg(r95, @selector(CGColor));
    r97 = DYMsg(r87, @selector(layer));
    r98 = DYMsg(r97, @selector(setBorderColor:), r96);
    r99 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r100 = DYMsg(buildCardSlotForItem, @selector(avatarURL));
    r101 = DYMsg(buildCardSlotForItem, @selector(placeholderAvatar));
    r102 = DYMsg(buildCardSlotForItem, @selector(title));
    r103 = DYMsg(r99, @selector(loadURL:placeholder:title:intoImageView:), r100, r101, r102, r87);
    r104 = DYMsg(r30, @selector(addSubview:), r87);
    r105 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r106 = DYMsg(r105, @selector(setTag:), 405);
    r107 = DYMsg(r105, @selector(setTextAlignment:), 1);
    r108 = DYMsg(r105, @selector(setClipsToBounds:), 1);
    r109 = DYMsg(buildCardSlotForItem, @selector(unreadCount));
    if (r109 < 1) goto label_0x146cc8;
    r110 = DYMsg(buildCardSlotForItem, @selector(isMuted));
    if (!(r110 & 1)) goto label_0x146d64;
    r111 = DYMsg(buildCardSlotForItem, @selector(isPinned));
    if (!(r111 & 1)) goto label_0x146cdc;
    goto label_0x146cfc;

label_0x146cdc: ;
    r112 = DYMsg(buildCardSlotForItem, @selector(category));
    r113 = DYMsg(r105, @selector(setText:), ((r112 == 1) ? DYVal(@"群聊" ) : DYVal(@"活跃")));
    r114 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((r112 == 1) ? DYVal(@"群聊" ) : DYVal(@"活跃")), v3);
    r115 = DYMsg(r105, @selector(setFont:), r114);
    r116 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r117 = DYMsg(r105, @selector(setTextColor:), r116);
    r118 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r116, v3);
    goto label_0x146e30;
    r119 = DYMsg(buildCardSlotForItem, @selector(unreadCount));
    if (r119 > 0x63) goto label_0x146da4;
    r120 = DYMsg(buildCardSlotForItem, @selector(unreadCount));
    r121 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld");
    goto label_0x146dac;

label_0x146da4: ;
    r122 = DYMsg(r105, @selector(setText:), @"99+");
    if (r119 > 0x63) goto label_0x146dc0;

label_0x146dc0: ;
    r123 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), v2, v3);
    r124 = DYMsg(r105, @selector(setFont:), r123);
    r125 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r126 = DYMsg(r105, @selector(setTextColor:), r125);
    r127 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r125, v3, v4, v5);
    r128 = DYMsg(r105, @selector(setBackgroundColor:), r127);
    r129 = DYMsg(r105, @selector(layer));
    r130 = DYMsg(r129, @selector(setCornerRadius:), 0.96);
    r131 = DYMsg(r30, @selector(addSubview:), r105);
    r132 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r133 = DYMsg(r132, @selector(setTag:), 406);
    r134 = DYMsg(buildCardSlotForItem, @selector(title));
    r135 = DYMsg(r134, @selector(length));
    if (!r135) goto label_0x146ea8;
    r136 = DYMsg(buildCardSlotForItem, @selector(title));
    goto label_0x146eb0;

label_0x146ea8: ;

label_0x146eb0: ;
    r137 = DYMsg(r132, @selector(setText:), @"好友");
    if (!r135) goto label_0x146ec0;
    r138 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"好友", v3);
    r139 = DYMsg(r132, @selector(setFont:), r138);
    r140 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r141 = DYMsg(r132, @selector(setTextColor:), r140);
    r142 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r143 = DYMsg(r142, @selector(CGColor));
    r144 = DYMsg(r132, @selector(layer));
    r145 = DYMsg(r144, @selector(setShadowColor:), r143);
    r146 = DYMsg(r132, @selector(layer));
    r147 = DYMsg(r146, @selector(setShadowOpacity:), r143);
    r148 = DYMsg(r132, @selector(layer));
    r149 = DYMsg(r148, @selector(setShadowRadius:), r143);
    r150 = DYMsg(r132, @selector(layer));
    r151 = DYMsg(r150, @selector(setShadowOffset:), r143);
    r152 = DYMsg(r30, @selector(addSubview:), r132);
    r153 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r154 = DYMsg(r153, @selector(setTag:), 407);
    r155 = DYMsg(buildCardSlotForItem, @selector(subtitle));
    r156 = DYMsg(r155, @selector(length));
    if (!r156) goto label_0x146fe0;
    r157 = DYMsg(buildCardSlotForItem, @selector(subtitle));
    goto label_0x146fe8;

label_0x146fe0: ;

label_0x146fe8: ;
    r158 = DYMsg(r153, @selector(setText:), @"点击查看最新消息");
    if (!r156) goto label_0x146ff8;
    r159 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"点击查看最新消息", v3);
    r160 = DYMsg(r153, @selector(setFont:), r159);
    r161 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r159, v3);
    r162 = DYMsg(r153, @selector(setTextColor:), r161);
    r163 = DYMsg(r30, @selector(addSubview:), r153);
    r164 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r165 = DYMsg(r164, @selector(setTag:), 408);
    r166 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), 408, v3);
    r167 = DYMsg(r164, @selector(setBackgroundColor:), r166);
    r168 = DYMsg(r30, @selector(addSubview:), r164);
    r169 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r170 = DYMsg(r169, @selector(setTag:), 409);
    r171 = DYMsg(buildCardSlotForItem, @selector(timeText));
    r172 = DYMsg(r171, @selector(length));
    if (!r172) goto label_0x1470cc;
    r173 = DYMsg(buildCardSlotForItem, @selector(timeText));
    goto label_0x1470d4;

label_0x1470cc: ;

label_0x1470d4: ;
    r174 = DYMsg(r169, @selector(setText:), @"刚刚");
    if (!r172) goto label_0x1470ec;
    r175 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), @"刚刚", v3);
    r176 = DYMsg(r169, @selector(setFont:), r175);
    r177 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r175, v3);
    r178 = DYMsg(r169, @selector(setTextColor:), r177);
    r179 = DYMsg(r30, @selector(addSubview:), r169);
    r180 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    r181 = DYMsg(r180, @selector(setTag:), 410);
    r182 = DYMsg(r180, @selector(setText:), @"点击进聊 ›");
    r183 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"点击进聊 ›", v3);
    r184 = DYMsg(r180, @selector(setFont:), r183);
    r185 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r183, v3);
    r186 = DYMsg(r180, @selector(setTextColor:), r185);
    r187 = DYMsg(r180, @selector(setTextAlignment:), 2);
    r188 = DYMsg(r30, @selector(addSubview:), r180);
    r189 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r190 = DYMsg(r189, @selector(setTag:), 411);
    r191 = DYMsg(r189, @selector(layer));
    r192 = DYMsg(r191, @selector(setCornerRadius:), 18);
    r193 = DYMsg(r189, @selector(layer));
    r194 = DYMsg(r193, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r195 = DYMsg(r189, @selector(setClipsToBounds:), 1);
    r196 = DYMsg(r189, @selector(setUserInteractionEnabled:), 0);
    r197 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r198 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 1);
    r199 = DYMsg(r198, @selector(CGColor));
    r200 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r201 = DYMsg(r200, @selector(CGColor));
    r202 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa0, 2);
    r203 = DYMsg(r197, @selector(setColors:), r202);
    r204 = DYMsg(r197, @selector(setStartPoint:), r202);
    r205 = DYMsg(r197, @selector(setEndPoint:), r202);
    r206 = DYMsg(r189, @selector(layer));
    r207 = DYMsg(r206, @selector(addSublayer:), r197);
    r208 = DYCallSDK(objc_setAssociatedObject, r189, g_data_0x88b3c0, r197, 1);
    r209 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    r210 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r197, 1);
    r211 = DYMsg(r210, @selector(CGColor));
    r212 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r197, 1);
    r213 = DYMsg(r212, @selector(CGColor));
    r214 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x90, 2);
    r215 = DYMsg(r209, @selector(setColors:), r214);
    r216 = DYMsg(r209, @selector(setStartPoint:), r214);
    r217 = DYMsg(r209, @selector(setEndPoint:), r214);
    r218 = DYMsg(r189, @selector(layer));
    r219 = DYMsg(r218, @selector(setMask:), r209);
    r220 = DYCallSDK(objc_setAssociatedObject, r189, g_data_0x88b3c8, r209, 1);
    r221 = DYMsg(r4, @selector(addSubview:), r189);
    if (stack_chk_guard != 0x88b3c0) goto label_0x14741c;
    return r4;

label_0x14741c: ;

label_0x146cc8: ;
label_0x146cfc: ;
label_0x146d64: ;
label_0x146dac: ;
label_0x146e30: ;
label_0x146ec0: ;
label_0x146ff8: ;
label_0x1470ec: ;
    return (id)DYVal();
}

// [0x147420..0x147484]
- (void)reloadFromConfig {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(textColorForZone:), 0);
    self->_ambientThemeColor = r2;
    r3 = DYMsg(self->_displayChats, @selector(count));
    if (r3) goto label_0x147478;
    r4 = DYMsg(self, @selector(updateWithChats:), NSArray0__struct);

label_0x147478: ;
    DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x147484..0x14783c]
- (void)updateWithChats:(id)chats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x70, local_0xb0, local_0xf8;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    r1 = hook_or_fn_0x145598(chats, 7, chats);
    r2 = DYMsg(r1, @selector(count));
    if (r2) goto label_0x147530;
    r3 = DYMsg(DYMsg(objc_getClass("TKKSChatItem"), @selector(alloc)), @selector(init));
    r4 = DYMsg(r3, @selector(setIdentifier:), @"cf_demo_0");
    r5 = DYMsg(r3, @selector(setTitle:), @"好友消息");
    r6 = DYMsg(r3, @selector(setSubtitle:), @"左右滑动浏览最近好友");
    r7 = DYMsg(r3, @selector(setTimeText:), @"刚刚");
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 1);

label_0x147530: ;
    r9 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r10 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf8), 16);
    if (!r10) goto label_0x147658;

label_0x147570: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x147584;
    r11 = DYCallSDK(objc_enumerationMutation, r8);

label_0x147584: ;
    r12 = DYMsg(v8[0], @selector(identifier));
    r13 = DYMsg(v8[0], @selector(title));
    r14 = DYMsg(v8[0], @selector(subtitle));
    r15 = DYMsg(v8[0], @selector(avatarURL));
    r16 = DYMsg(v8[0], @selector(unreadCount));
    r17 = DYMsg(v8[0], @selector(isPinned));
    r18 = DYMsg(r9, @selector(appendFormat:), @"%@|%@|%@|%@|%ld|%d;");
    if ((0 + 1) < r10) goto label_0x147574;
    r19 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, (v29 - 0xf8), 16);
    if (r19) goto label_0x147570;
    r20 = DYMsg(r9, @selector(isEqualToString:), self->_appliedChatsSignature);
    if (!r20) goto label_0x147698;
    r21 = DYMsg(self->_slotViews, @selector(count));
    r22 = DYMsg(r8, @selector(count));
    if (r21 == r22) goto label_0x147818;
    self->_appliedChatsSignature = r9;
    r23 = DYMsg(r8, @selector(copy));
    self->_displayChats = r23;
    r24 = DYMsg(self->_slotViews, @selector(copy));
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf8, 16);
    if (!r25) goto label_0x147720;

label_0x1476ec: ;
    if ((*DYVal(v8)) == (*self->_displayChats)) goto label_0x1476fc;
    r26 = DYCallSDK(objc_enumerationMutation, r24);
    r27 = DYMsg((*DYVal(v8))[0], @selector(removeFromSuperview));
    if ((0 + 1) < r25) goto label_0x1476f0;
    r28 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xf8, 16);
    if (r28) goto label_0x1476ec;
    r29 = DYMsg(self->_slotViews, @selector(removeAllObjects));
    self->_activeShimmerIndex = -1;

label_0x147744: ;
    r30 = DYMsg(self->_displayChats, @selector(count));
    if (0 >= r30) goto label_0x1477a0;
    r31 = DYMsg(self->_displayChats, @selector(objectAtIndexedSubscript:), 0);
    r32 = DYMsg(self, @selector(buildCardSlotForItem:paletteIndex:), r31, 0);
    r33 = DYMsg(self->_stageView, @selector(addSubview:), r32);
    r34 = DYMsg(self->_slotViews, @selector(addObject:), r32);
    goto label_0x147744;

label_0x1477a0: ;
    r35 = DYMsg(self->_slotViews, @selector(count));
    if (self->_scrollPos < d0) goto label_0x1477d0;
    r36 = DYMsg(self->_slotViews, @selector(count));
    self->_scrollPos = (d0 + -1);
    r37 = DYMsg(self->_slotViews, @selector(count));
    if (r37 < 3) goto label_0x1477f8;
    if (!((self->_lastHapticIndex >> 63) & 1)) goto label_0x1477f8;
    self->_scrollPos = 0x3ff0000000000000;

label_0x1477f8: ;
    self->_targetPos = self->_scrollPos;
    r38 = DYMsg(self, @selector(setNeedsLayout));
    r39 = DYMsg(self, @selector(applyContinuousTransforms));
    if (stack_chk_guard != 0) goto label_0x147838;
    return;

label_0x147838: ;

label_0x147574: ;
label_0x147658: ;
label_0x147698: ;
label_0x1476f0: ;
label_0x1476fc: ;
label_0x147720: ;
label_0x1477d0: ;
label_0x147818: ;
    return;
}

// [0x14783c..0x147890]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1;
    DYVal v0, v8;
    double d0 = 0.0, d1 = 0.0;
    if (gestureRecognizerShouldBegin == self->_panGR) goto label_0x147854;
    return 1;

label_0x147854: ;
    r1 = DYMsg(v8, @selector(velocityInView:), ((TKKSCoverFlowHeaderView *)(id)DYVal(v0))->_stageView);
    return (d0 > (d1 * 1.15));
}

// [0x147890..0x147940]
- (void)startPhysicsLoop {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (self->_physicsLink) goto label_0x147938;
    r1 = DYMsg(self, @selector(window));
    if (!r1) goto label_0x147938;
    r2 = DYMsg(objc_getClass("CADisplayLink"), @selector(displayLinkWithTarget:selector:), self, @selector(stepPhysics));
    self->_physicsLink = r2;
    r3 = hook_or_fn_0x038560(self->_physicsLink, 15, 0, 0);
    if (!r3) goto label_0x147904;
    r4 = DYCallSDK(CAFrameRateRangeMake, r3, 15, 0, 0);
    r5 = DYMsg(self->_physicsLink, @selector(setPreferredFrameRateRange:), 0);

label_0x147904: ;
    r6 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r7 = DYMsg(self->_physicsLink, @selector(addToRunLoop:forMode:), r6, DYVal(NSRunLoopCommonModes));
    return;

label_0x147938: ;
    return;
}

// [0x147940..0x14796c]
- (void)stopPhysicsLoop {
    DYVal r1;
    r1 = DYMsg(self->_physicsLink, @selector(invalidate));
    self->_physicsLink = 0;
    return;
}

// [0x14796c..0x147b0c]
- (void)handlePan:(id)handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v3, v8;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self->_slotViews, @selector(count));
    if (r1 < 2) goto label_0x147b00;
    r2 = DYMsg(self->_slotViews, @selector(count));
    r3 = DYMsg(handlePan, @selector(state));
    if (r3 != 1) goto label_0x1479dc;
    self->_isDragging = 1;
    self->_hasCustomTarget = 0;
    self->_velocity = 0;
    r4 = DYMsg(self, @selector(stopPhysicsLoop));
    goto label_0x147b00;
    r5 = DYMsg(handlePan, @selector(state));
    if (r5 != 2) goto label_0x147a8c;
    r6 = DYMsg(handlePan, @selector(translationInView:), self->_stageView);
    r7 = DYMsg(handlePan, @selector(setTranslation:inView:), self->_stageView, v3);
    if (self->_scrollPos <= 0.0) goto label_0x147a40;
    if ((d8 / -124) > 0.0) goto label_0x147a50;

label_0x147a40: ;
    if (d1 <= d9) goto label_0x147a5c;
    if (d0 <= 0.0) goto label_0x147a5c;

label_0x147a50: ;

label_0x147a5c: ;
    self[v8] = (d1 + d0);
    r8 = DYMsg(self, @selector(applyContinuousTransforms));
    goto label_0x147b00;
    r9 = DYMsg(handlePan, @selector(state));
    if (r9 == 3) goto label_0x147aa4;
    r10 = DYMsg(handlePan, @selector(state));
    if (r10 != 4) goto label_0x147b00;

label_0x147aa4: ;
    self->_isDragging = 0;
    r11 = DYMsg(handlePan, @selector(velocityInView:), self->_stageView);
    self->_velocity = (d0 / -5200);
    self->_hasCustomTarget = 0;
    r12 = DYMsg(self, @selector(startPhysicsLoop));

label_0x147b00: ;
    return;

label_0x1479dc: ;
label_0x147a8c: ;
    return;
}

// [0x147b0c..0x147c74]
- (void)handleTap:(id)handleTap {
    DYVal r1, r2, r3, r4, r6, r7, r8, r9, r10, r11, r12, r13, r14, tmp5;
    double d0 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = DYMsg(self->_slotViews, @selector(count));
    if (!r1) goto label_0x147c68;
    r2 = DYMsg(handleTap, @selector(locationInView:), self->_stageView);
    r3 = DYMsg(self->_stageView, @selector(bounds));
    r4 = DYMsg(self->_slotViews, @selector(count));
    if (self->_scrollPos <= 78) goto label_0x147ba8;
    if (d8 <= (d2 * 0.5)) goto label_0x147c1c;
    tmp5 = (((((r4 - 1) < 0) ? (r4 - 1) : 0) > 1) ? (((r4 - 1) < 0) ? (r4 - 1) : 0) : (0 + 1));
    goto label_0x147c30;

label_0x147ba8: ;
    r6 = hook_or_fn_0x1458d4();
    r7 = DYMsg(self->_displayChats, @selector(count));
    if (0x87e24c >= r7) goto label_0x147c68;
    r8 = DYMsg(self, @selector(onSelectChatItem));
    if (!r8) goto label_0x147c68;
    r9 = DYMsg(self, @selector(onSelectChatItem));
    r10 = DYMsg(self->_displayChats, @selector(objectAtIndexedSubscript:), 0x87e24c);
    r11 = (r9[0x10])(r9, r10, 0x87e24c);
    goto label_0x147c68;
    r12 = DYMsg(r10[r9], @selector(count));

label_0x147c30: ;
    if ((((r12 - 1) < 0x87e24d) ? (r12 - 1) : (0x87e24c + 1)) == 0x87e24c) goto label_0x147c68;
    r13 = hook_or_fn_0x1458d4();
    ((TKKSCoverFlowHeaderView *)(id)DYVal(r10))->_velocity = 0;
    ((TKKSCoverFlowHeaderView *)(id)DYVal(r10))->_targetPos = d0;
    ((TKKSCoverFlowHeaderView *)(id)DYVal(r10))->_hasCustomTarget = 1;
    r14 = DYMsg(r10, @selector(startPhysicsLoop));

label_0x147c68: ;
    return;

label_0x147c1c: ;
    return;
}

// [0x147c74..0x147ddc]
- (void)stepPhysics {
    DYVal r1, r2, r3;
    DYVal v10, v11, v8, v9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if ((self->_isDragging & 1)) goto label_0x147cd4;
    r1 = DYMsg(self->_slotViews, @selector(count));
    if (!r1) goto label_0x147cd4;
    r2 = DYMsg(self->_slotViews, @selector(count));
    if (self[v10] != 1) goto label_0x147cdc;
    goto label_0x147d20;

label_0x147cd4: ;
    return;

label_0x147cdc: ;
    if (d3 >= 0.008) goto label_0x147d74;
    self->_targetPos = (d0 + -1);

label_0x147d20: ;
    self[v8] = 0;
    self[v9] = (self[v11] - self[v9]);
    if (self[v11] <= 0.0025) goto label_0x147dcc;
    self[v9] = self[v11];
    self[v10] = 0;
    r3 = DYMsg(self, @selector(applyContinuousTransforms));
    DYMsg(self, @selector(stopPhysicsLoop));
    return;

label_0x147d74: ;
    self[v9] = (d1 + d2);
    self[v8] = (self[v8] * 0.9);
    if (self[v9] > -0.22) goto label_0x147db8;
    if (self[v9] <= (d0 + 0.22)) goto label_0x147dcc;

label_0x147db8: ;
    self[v9] = d1;
    self[v8] = (self[v8] * -0.25);

label_0x147dcc: ;
    DYMsg(self, @selector(applyContinuousTransforms));
    return;
}

// [0x147ddc..0x147f4c] // Keys: tkks.shimmer
- (void)updateShimmerForActiveIndex:(NSInteger)updateShimmerForActiveIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v2;
    if (updateShimmerForActiveIndex == self->_activeShimmerIndex) goto label_0x147f48;
    self->_activeShimmerIndex = updateShimmerForActiveIndex;

label_0x147e38: ;
    r1 = DYMsg(self->_slotViews, @selector(count));
    if (0 >= r1) goto label_0x147f38;
    r2 = DYMsg(self->_slotViews, @selector(objectAtIndexedSubscript:), 0);
    r3 = DYCallSDK(objc_getAssociatedObject, r2, g_data_0x88b3b8, 0);
    if (!r3) goto label_0x147f28;
    r4 = DYMsg(r3, @selector(removeAnimationForKey:), @"tkks.shimmer");
    if (updateShimmerForActiveIndex != 0) goto label_0x147f1c;
    r5 = DYMsg(r3, @selector(setOpacity:), @"tkks.shimmer");
    r6 = DYMsg(objc_getClass("CABasicAnimation"), @selector(animationWithKeyPath:), @"transform.translation.x");
    r7 = DYMsg(r6, @selector(setFromValue:), @(-190.0));
    r8 = DYMsg(r6, @selector(setToValue:), @(210.0));
    r9 = DYMsg(r6, @selector(setDuration:), @(210.0));
    r10 = DYMsg(r6, @selector(setRepeatCount:), @(210.0));
    r11 = DYMsg(objc_getClass("CAMediaTimingFunction"), @selector(functionWithName:), DYVal(kCAMediaTimingFunctionEaseInEaseOut));
    r12 = DYMsg(r6, @selector(setTimingFunction:), r11);
    r13 = DYMsg(r3, @selector(addAnimation:forKey:), r6, @"tkks.shimmer");
    goto label_0x147f28;

label_0x147f1c: ;
    r14 = DYMsg(r3, @selector(setOpacity:), v2);
    goto label_0x147e38;

label_0x147f38: ;

label_0x147f48: ;
    return;

label_0x147f28: ;
    return;
}

// [0x147f4c..0x1487e0]
- (void)applyContinuousTransforms {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81;
    DYVal local_0x150, local_0x1f8, local_0xd0;
    DYVal stack_chk_guard, v2, v29, v9;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self->_stageView, @selector(bounds));
    r2 = DYMsg(self->_stageView, @selector(bounds));
    if (d8 > 60) goto label_0x1487c8;
    r3 = DYMsg(self->_slotViews, @selector(count));
    if (!r3) goto label_0x1487c8;
    r4 = DYMsg(self->_slotViews, @selector(count));
    if (((self->_lastHapticIndex >> 63) & 1)) goto label_0x148018;
    if ((((r4 - 1) < 0) ? (r4 - 1) : 0) == self->_lastHapticIndex) goto label_0x148018;
    if ((self->_isDragging & 1)) goto label_0x148010;
    if (!self->_physicsLink) goto label_0x148018;

label_0x148010: ;
    r5 = hook_or_fn_0x1458d4();

label_0x148018: ;
    self->_lastHapticIndex = v9;
    r6 = DYMsg(objc_getClass("TKKSCoverFlowHeaderView"), @selector(cardPalettes));
    if (!self->_ambientThemeColor) goto label_0x148058;
    goto label_0x148088;
    r7 = DYMsg(self->_ambientThemeColor, @selector(count));
    r8 = DYMsg(self->_ambientThemeColor, @selector(objectAtIndexedSubscript:), v2);
    r9 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);

label_0x148088: ;
    r10 = DYMsg(r9, @selector(colorWithAlphaComponent:), v2);
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(r9, @selector(colorWithAlphaComponent:), v2);
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xb0), 2);
    r15 = DYMsg(self->_ambientGlowLayer, @selector(setColors:), r14);
    r16 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r17 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r18 = DYMsg(self->_slotViews, @selector(count));
    if (0 >= r18) goto label_0x1487a8;
    r19 = DYMsg(self->_slotViews, @selector(objectAtIndexedSubscript:), 0);
    r20 = DYCallSDK(memcpy, &local_0xd0, CATransform3DIdentity, 88, 2);
    r21 = DYCallSDK(CATransform3DTranslate, &local_0xd0, CATransform3DIdentity, 88, 2);
    r22 = DYCallSDK(memcpy, &local_0x1f8, &local_0x150, 88, 2);
    r23 = DYCallSDK(memcpy, &local_0xd0, &local_0x1f8, 88, 2);
    r24 = DYCallSDK(CATransform3DRotate, &local_0xd0, &local_0x1f8, 88, 2);
    r25 = DYCallSDK(memcpy, &local_0x1f8, &local_0x150, 88, 2);
    r26 = DYCallSDK(memcpy, &local_0xd0, &local_0x1f8, 88, 2);
    r27 = DYCallSDK(CATransform3DScale, &local_0xd0, &local_0x1f8, 88, 2);
    r28 = DYCallSDK(memcpy, &local_0x1f8, &local_0x150, 88, 2);
    r29 = DYMsg(r19, @selector(setBounds:), 88);
    r30 = DYMsg(r19, @selector(setCenter:), 88);
    r31 = DYMsg(r19, @selector(layer));
    r32 = DYMsg(r31, @selector(setZPosition:), 88);
    r33 = DYMsg(r19, @selector(layer));
    r34 = DYCallSDK(memcpy, &local_0x150, &local_0x1f8, 88, 2);
    r35 = DYMsg(r33, @selector(setTransform:), &local_0x150);
    r36 = DYMsg(r19, @selector(setAlpha:), 0.0);
    r37 = DYMsg(r19, @selector(viewWithTag:), 400);
    r38 = DYMsg(r37, @selector(setFrame:), CGRectMake(0.0, 0.0, 1, 160));
    r39 = DYMsg(r37, @selector(viewWithTag:), 401);
    r40 = DYMsg(r37, @selector(bounds));
    r41 = DYMsg(r39, @selector(setFrame:), CGRectMake(0.0, 0.0, 1, 160));
    r42 = DYMsg(r39, @selector(viewWithTag:), 402);
    r43 = DYMsg(r42, @selector(setFrame:), CGRectMake((d8 + -14), -6, 1, 160));
    r44 = DYCallSDK(objc_getAssociatedObject, r42, g_data_0x88b3a8, 402, 2);
    if (!r44) goto label_0x1484d4;
    r45 = DYMsg(r42, @selector(bounds));
    r46 = DYMsg(r44, @selector(setFrame:), CGRectMake((d8 + -14), -6, 1, 160));

label_0x1484d4: ;
    r47 = DYMsg(r39, @selector(viewWithTag:), 403);
    r48 = DYMsg(r39, @selector(bounds));
    r49 = DYMsg(r47, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r50 = DYCallSDK(objc_getAssociatedObject, r47, g_data_0x88b3b0, 403);
    if (!r50) goto label_0x14851c;
    r51 = DYMsg(r47, @selector(bounds));
    r52 = DYMsg(r50, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x14851c: ;
    r53 = DYCallSDK(objc_getAssociatedObject, r19, g_data_0x88b3b8);
    if (!r53) goto label_0x14855c;
    r54 = DYMsg(r53, @selector(setFrame:), CGRectMake(-40, -20, 238, 200));

label_0x14855c: ;
    r55 = DYMsg(r39, @selector(viewWithTag:), 404);
    r56 = DYMsg(r55, @selector(setFrame:), CGRectMake(12, 12, 48, d3));
    r57 = DYMsg(r39, @selector(viewWithTag:), 405);
    r58 = DYMsg(r57, @selector(sizeThatFits:), 405);
    r59 = DYMsg(r57, @selector(layer));
    r60 = DYMsg(r59, @selector(cornerRadius));
    r61 = DYMsg(r57, @selector(setFrame:), CGRectMake((19 - d8), 12, 48, d3));
    r62 = DYMsg(r39, @selector(viewWithTag:), 406);
    r63 = DYMsg(r62, @selector(setFrame:), CGRectMake(12, 96, 48, 20));
    r64 = DYMsg(r39, @selector(viewWithTag:), 407);
    r65 = DYMsg(r64, @selector(setFrame:), CGRectMake(12, 96, 48, 15));
    r66 = DYMsg(r39, @selector(viewWithTag:), 408);
    r67 = DYMsg(r66, @selector(setFrame:), CGRectMake(12, 137, 48, 0.6));
    r68 = DYMsg(r39, @selector(viewWithTag:), 409);
    r69 = DYMsg(r68, @selector(setFrame:), CGRectMake(12, 137, 71.1, 14));
    r70 = DYMsg(r39, @selector(viewWithTag:), 410);
    r71 = DYMsg(r70, @selector(setFrame:), CGRectMake(75.84, 137, 70.16, 14));
    r72 = DYMsg(r19, @selector(viewWithTag:), 411);
    r73 = DYMsg(r72, @selector(setFrame:), CGRectMake(4, 164, 150, 34));
    r74 = DYCallSDK(objc_getAssociatedObject, r72, g_data_0x88b3c0, 411);
    if (!r74) goto label_0x148740;
    r75 = DYMsg(r72, @selector(bounds));
    r76 = DYMsg(r74, @selector(setFrame:), CGRectMake(4, 164, 150, 34));

label_0x148740: ;
    r77 = DYCallSDK(objc_getAssociatedObject, r72, g_data_0x88b3c8);
    if (!r77) goto label_0x148768;
    r78 = DYMsg(r72, @selector(bounds));
    r79 = DYMsg(r77, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    goto label_0x1481e8;

label_0x1487a8: ;
    r80 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r81 = DYMsg(r50, @selector(updateShimmerForActiveIndex:), (((r4 - 1) < 0) ? (r4 - 1) : 0));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x1487dc;
    return;

label_0x1487dc: ;

label_0x148058: ;
label_0x1481e8: ;
label_0x148768: ;
label_0x1487c8: ;
    return;
}

// [0x1487e0..0x1488a8]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSCoverFlowHeaderView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYMsg(objc_getClass("CATransaction"), @selector(begin));
    r5 = DYMsg(objc_getClass("CATransaction"), @selector(setDisableActions:), 1);
    r6 = DYMsg(self->_ambientGlowLayer, @selector(setFrame:), CGRectMake(((d8 + -280) * 0.5), -16, 280, 210));
    r7 = DYMsg(objc_getClass("CATransaction"), @selector(commit));
    r8 = DYMsg(self->_stageView, @selector(setFrame:), CGRectMake(0.0, 0.0, 280, 210));
    r9 = DYMsg(self->_hintLabel, @selector(setFrame:), CGRectMake(16, 0.0, (d8 + -32), 14));
    r10 = DYMsg(self, @selector(applyContinuousTransforms));
    return;
}

// [0x1488a8..0x1488b4]
- (id /* block */)onSelectChatItem {
    return self->_onSelectChatItem;
}

// [0x1488b4..0x1488c0]
- (void)setOnSelectChatItem:(id /* block */)onSelectChatItem {
    self->_onSelectChatItem = onSelectChatItem;
    return;
}

// [0x1488c0..0x1488cc]
- (id /* block */)onTapEditCouple {
    return self->_onTapEditCouple;
}

// [0x1488cc..0x1488d8]
- (void)setOnTapEditCouple:(id /* block */)onTapEditCouple {
    self->_onTapEditCouple = onTapEditCouple;
    return;
}

// [0x1488d8..0x1488e4]
- (id /* block */)onTapOpenSettings {
    return self->_onTapOpenSettings;
}

// [0x1488e4..0x1488f0]
- (void)setOnTapOpenSettings:(id /* block */)onTapOpenSettings {
    self->_onTapOpenSettings = onTapOpenSettings;
    return;
}

// [0x1488f0..0x1488fc]
- (id)stageView {
    return self->_stageView;
}

// [0x1488fc..0x148928]
- (void)setStageView:(id)stageView {
    self->_stageView = stageView;
    return;
}

// [0x148928..0x148934]
- (id)ambientGlowLayer {
    return self->_ambientGlowLayer;
}

// [0x148934..0x148960]
- (void)setAmbientGlowLayer:(id)ambientGlowLayer {
    self->_ambientGlowLayer = ambientGlowLayer;
    return;
}

// [0x148960..0x14896c]
- (id)ambientThemeColor {
    return self->_ambientThemeColor;
}

// [0x14896c..0x148998]
- (void)setAmbientThemeColor:(id)ambientThemeColor {
    self->_ambientThemeColor = ambientThemeColor;
    return;
}

// [0x148998..0x1489a4]
- (id)slotViews {
    return self->_slotViews;
}

// [0x1489a4..0x1489d0]
- (void)setSlotViews:(id)slotViews {
    self->_slotViews = slotViews;
    return;
}

// [0x1489d0..0x1489dc]
- (id)displayChats {
    return self->_displayChats;
}

// [0x1489dc..0x1489e8]
- (void)setDisplayChats:(id)displayChats {
    self->_displayChats = displayChats;
    return;
}

// [0x1489e8..0x1489f4]
- (id)appliedChatsSignature {
    return self->_appliedChatsSignature;
}

// [0x1489f4..0x148a00]
- (void)setAppliedChatsSignature:(id)appliedChatsSignature {
    self->_appliedChatsSignature = appliedChatsSignature;
    return;
}

// [0x148a00..0x148a0c]
- (id)panGR {
    return self->_panGR;
}

// [0x148a0c..0x148a38]
- (void)setPanGR:(id)panGR {
    self->_panGR = panGR;
    return;
}

// [0x148a38..0x148a44]
- (id)tapGR {
    return self->_tapGR;
}

// [0x148a44..0x148a70]
- (void)setTapGR:(id)tapGR {
    self->_tapGR = tapGR;
    return;
}

// [0x148a70..0x148a7c]
- (id)physicsLink {
    return self->_physicsLink;
}

// [0x148a7c..0x148aa8]
- (void)setPhysicsLink:(id)physicsLink {
    self->_physicsLink = physicsLink;
    return;
}

// [0x148aa8..0x148ab4]
- (double)scrollPos {
    return self->_scrollPos;
}

// [0x148ab4..0x148ac0]
- (void)setScrollPos:(double)scrollPos {
    self->_scrollPos = scrollPos;
    return;
}

// [0x148ac0..0x148acc]
- (double)velocity {
    return self->_velocity;
}

// [0x148acc..0x148ad8]
- (void)setVelocity:(double)velocity {
    self->_velocity = velocity;
    return;
}

// [0x148ad8..0x148ae4]
- (double)targetPos {
    return self->_targetPos;
}

// [0x148ae4..0x148af0]
- (void)setTargetPos:(double)targetPos {
    self->_targetPos = targetPos;
    return;
}

// [0x148af0..0x148afc]
- (BOOL)isDragging {
    return self->_isDragging;
}

// [0x148afc..0x148b08]
- (void)setIsDragging:(BOOL)isDragging {
    self->_isDragging = isDragging;
    return;
}

// [0x148b08..0x148b14]
- (BOOL)hasCustomTarget {
    return self->_hasCustomTarget;
}

// [0x148b14..0x148b20]
- (void)setHasCustomTarget:(BOOL)hasCustomTarget {
    self->_hasCustomTarget = hasCustomTarget;
    return;
}

// [0x148b20..0x148b2c]
- (NSInteger)lastHapticIndex {
    return self->_lastHapticIndex;
}

// [0x148b2c..0x148b38]
- (void)setLastHapticIndex:(NSInteger)lastHapticIndex {
    self->_lastHapticIndex = lastHapticIndex;
    return;
}

// [0x148b38..0x148b44]
- (NSInteger)activeShimmerIndex {
    return self->_activeShimmerIndex;
}

// [0x148b44..0x148b50]
- (void)setActiveShimmerIndex:(NSInteger)activeShimmerIndex {
    self->_activeShimmerIndex = activeShimmerIndex;
    return;
}

// [0x148b50..0x148b5c]
- (id)hintLabel {
    return self->_hintLabel;
}

// [0x148b5c..0x148b88]
- (void)setHintLabel:(id)hintLabel {
    self->_hintLabel = hintLabel;
    return;
}


// [0x148be4..0x148c30]
+ (id)cardPalettes {
    DYVal r1;
    if (g_data_0x88d2f0 != -1) goto label_0x148c18;

label_0x148c00: ;
    return g_data_0x88d2e8;

label_0x148c18: ;
    r1 = DYCallSDK(dispatch_once, 0x88d2f0, __global_block_0x148c30);
    goto label_0x148c00;
    return (id)DYVal();
}

@end
