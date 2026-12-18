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
    r1 = [(id)*(arg0 + 0x20) presentCardMaterialSheet];
    return *(arg0 + 0x20);
}

// [0x145e0c..0x145e54] // Refs: TKKSConfig
DYVal hook_or_fn_0x145e0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 removePiecesImageAtIndex:arg0[0x30] forScope:arg0[0x20]];
    if (!arg0[0x28]) goto label_0x145e4c;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg0[0x30], arg0[0x20]);

label_0x145e4c: ;
    return v0;
}

// [0x145e54..0x145e98] // Refs: TKKSConfig
DYVal hook_or_fn_0x145e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 clearPiecesImagesForScope:arg0[0x20]];
    if (!arg0[0x28]) goto label_0x145e90;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg0[0x20], arg3);

label_0x145e90: ;
    return v0;
}

// [0x145e98..0x145f1c]
DYVal hook_or_fn_0x145e98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x30;
    r1 = DY_SDK_CALL(CGAffineTransformMakeTranslation, arg0, arg1, arg2, arg3);
    r2 = DY_SDK_CALL(CGAffineTransformRotate, &local_0x0, arg1, arg2, arg3);
    r3 = DY_SDK_CALL(CGAffineTransformScale, &local_0x0, arg1, arg2, arg3);
    r4 = [arg0[0x20] setTransform:&local_0x30];
    r5 = [arg0[0x20] setAlpha:0.0];
    return r5;
}

// [0x145f1c..0x145fd0]
DYVal hook_or_fn_0x145f1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [arg0[0x20] polaroidCards];
    r2 = [(id)r1 removeObjectAtIndex:0];
    r3 = [arg0[0x20] polaroidCards];
    r4 = [(id)r3 addObject:arg0[0x28]];
    r5 = [arg0[0x20] photoDeck];
    r6 = [(id)r5 count];
    if (!r6) goto label_0x145fb4;
    r7 = [arg0[0x20] deckCursor];
    r8 = [arg0[0x20] photoDeck];
    r9 = [(id)r8 count];
    r10 = [arg0[0x20] setDeckCursor:arg0[0x28]];
    r11 = [arg0[0x20] applyPolaroidStackTransformsAnimated:1];
    return [arg0[0x20] setIsFlipping:0];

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
    r1 = [arg0[0x20] polaroidCards];
    r2 = [(id)r1 objectAtIndexedSubscript:2];
    r3 = [arg0[0x20] stackContainer];
    r4 = [(id)r3 bringSubviewToFront:r2];
    r5 = [(id)r2 viewWithTag:201];
    r6 = [(id)r2 viewWithTag:202];
    r7 = [(id)r2 viewWithTag:203];
    r8 = [arg0[0x20] photoDeck];
    r9 = [(id)r8 count];
    if (!r9) goto label_0x1461fc;
    r10 = [arg0[0x20] deckCursor];
    r11 = [arg0[0x20] photoDeck];
    r12 = [(id)r11 count];
    r13 = [arg0[0x20] photoDeck];
    r14 = [(id)r13 objectAtIndexedSubscript:(r10 + 2)];
    r15 = [(id)r5 setImage:r14];
    if (2) goto label_0x14619c;
    r16 = [TKKSConfig shared];
    r17 = [(id)r16 piecesTitle];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x14619c;
    r19 = [TKKSConfig shared];
    r20 = [(id)r19 piecesTitle];
    goto label_0x1461c8;

label_0x14619c: ;
    r21 = [arg0[0x28] count];
    r22 = [arg0[0x28] objectAtIndexedSubscript:v2];
    r23 = [(id)r6 setText:r22];
    if (!1) goto label_0x1461d8;

label_0x1461d8: ;
    if (!0) goto label_0x1461e8;

label_0x1461e8: ;
    if (2) goto label_0x1461f4;

label_0x1461f4: ;
    r24 = [(id)r5 setText:arg0[0x30]];

label_0x1461fc: ;
    if (cond == 0) goto label_0x146240;
    if (2) goto label_0x146280;
    r25 = DY_SDK_CALL(CGAffineTransformRotate, &local_0x90);
    r26 = [(id)r2 setTransform:&local_0x90];
    goto label_0x1462bc;

label_0x146240: ;
    r27 = DY_SDK_CALL(CGAffineTransformMakeTranslation);
    r28 = DY_SDK_CALL(CGAffineTransformRotate, &local_0x30);
    r29 = DY_SDK_CALL(CGAffineTransformScale, &local_0x30);
    r30 = [(id)r2 setTransform:&local_0x60];
    goto label_0x1462bc;

label_0x146280: ;
    r31 = DY_SDK_CALL(CGAffineTransformMakeTranslation);
    r32 = DY_SDK_CALL(CGAffineTransformRotate, &local_0x30);
    r33 = DY_SDK_CALL(CGAffineTransformScale, &local_0x30);
    r34 = [(id)r2 setTransform:&local_0x60];

label_0x1462bc: ;
    r35 = [(id)v0 setAlpha:d0];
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
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x146324;
    r2 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    goto label_0x14633c;

label_0x146324: ;
    r3 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x14633c: ;
    return v0;
}

// [0x146344..0x1463a8] // GlobalBlock struct @ 0x73e590 | Refs: UIColor
DYVal __global_block_invoke_0x146344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v2, v3, v4, v5;
    r1 = [(id)arg1 userInterfaceStyle];
    if (r1 != 2) goto label_0x146374;
    r2 = [UIColor colorWithWhite:arg2 alpha:arg3];
    goto label_0x1463a0;

label_0x146374: ;
    r3 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x1463a0: ;
    return v0;
}

// [0x148c30..0x14906c] // GlobalBlock struct @ 0x73e570 | Refs: NSArray, UIColor
DYVal __global_block_invoke_0x148c30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x68, local_0x78, local_0x88, local_0x98, local_0xa8, local_0xb8, local_0xc8;
    DYVal stack_chk_guard, v29, v30, v4, v5;
    r1 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r2 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    r3 = [NSArray arrayWithObjects:&local_0xc8 count:2];
    r4 = [UIColor colorWithRed:&local_0xc8 green:2 blue:v4 alpha:v5];
    r5 = [UIColor colorWithRed:&local_0xc8 green:2 blue:v4 alpha:v5];
    r6 = [NSArray arrayWithObjects:&local_0xb8 count:2];
    r7 = [UIColor colorWithRed:&local_0xb8 green:2 blue:v4 alpha:v5];
    r8 = [UIColor colorWithRed:&local_0xb8 green:2 blue:v4 alpha:v5];
    r9 = [NSArray arrayWithObjects:&local_0xa8 count:2];
    r10 = [UIColor colorWithRed:&local_0xa8 green:2 blue:v4 alpha:v5];
    r11 = [UIColor colorWithRed:&local_0xa8 green:2 blue:v4 alpha:v5];
    r12 = [NSArray arrayWithObjects:&local_0x98 count:2];
    r13 = [UIColor colorWithRed:&local_0x98 green:2 blue:v4 alpha:v5];
    r14 = [UIColor colorWithRed:&local_0x98 green:2 blue:v4 alpha:v5];
    r15 = [NSArray arrayWithObjects:&local_0x88 count:2];
    r16 = [UIColor colorWithRed:&local_0x88 green:2 blue:v4 alpha:v5];
    r17 = [UIColor colorWithRed:&local_0x88 green:2 blue:v4 alpha:v5];
    r18 = [NSArray arrayWithObjects:&local_0x78 count:2];
    r19 = [UIColor colorWithRed:&local_0x78 green:2 blue:v4 alpha:v5];
    r20 = [UIColor colorWithRed:&local_0x78 green:2 blue:v4 alpha:v5];
    r21 = [NSArray arrayWithObjects:&local_0x68 count:2];
    r22 = [NSArray arrayWithObjects:(v29 - 0xc8) count:7];
    g_data_0x88d2e8 = r22;
    if ((*stack_chk_guard) != g_data_0x88d2e8) goto label_0x149068;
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x146418;
    r2 = [NSMutableArray array];
    r1->_slotViews = r2;
    r1->_displayChats = NSArray0__struct;
    r1->_scrollPos = 0;
    r1->_targetPos = 0;
    r1->_lastHapticIndex = -1;
    r1->_activeShimmerIndex = -1;
    r3 = [(id)r1 setupUI];
    r4 = [(id)r1 reloadFromConfig];

label_0x146418: ;
    return r1;
}

// [0x146424..0x146458]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self stopPhysicsLoop];
    r2 = [super dealloc];
    return;
}

// [0x146458..0x1464b0]
- (void)willMoveToWindow:(id)willMoveToWindow {
    DYVal r1, r2, r3, r4;
    r1 = [super willMoveToWindow:willMoveToWindow];
    if (!willMoveToWindow) goto label_0x1464a0;
    r2 = [self->_slotViews count];
    if (!r2) goto label_0x1464a8;
    r3 = [self applyContinuousTransforms];
    goto label_0x1464a8;

label_0x1464a0: ;
    r4 = [self stopPhysicsLoop];

label_0x1464a8: ;
    return;
}

// [0x1464b0..0x146618]
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    r1 = [UIColor clearColor];
    r2 = [self setBackgroundColor:r1];
    r3 = CAGradientLayer.layer;
    self->_ambientGlowLayer = r3;
    r4 = [self->_ambientGlowLayer setType:(*kCAGradientLayerRadial)];
    r5 = [self->_ambientGlowLayer setStartPoint:(*kCAGradientLayerRadial)];
    r6 = [self->_ambientGlowLayer setEndPoint:(*kCAGradientLayerRadial)];
    r7 = [self layer];
    r8 = [(id)r7 addSublayer:self->_ambientGlowLayer];
    r9 = [[UIView alloc] init];
    self->_stageView = r9;
    r10 = [UIColor clearColor];
    r11 = [self->_stageView setBackgroundColor:r10];
    r12 = [self->_stageView setClipsToBounds:1];
    r13 = [self addSubview:self->_stageView];
    r14 = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(handlePan:)];
    self->_panGR = r14;
    r15 = [self->_panGR setDelegate:self];
    r16 = [self->_stageView addGestureRecognizer:self->_panGR];
    r17 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTap:)];
    self->_tapGR = r17;
    r18 = [self->_stageView addGestureRecognizer:self->_tapGR];
    r19 = [[UILabel alloc] init];
    self->_hintLabel = r19;
    r20 = [self->_hintLabel setText:@"← 左右跟手滑动切换 · 点正中卡片直达聊天 →"];
    r21 = [UIFont systemFontOfSize:@"← 左右跟手滑动切换 · 点正中卡片直达聊天 →" weight:@selector(handleTap:)];
    r22 = [self->_hintLabel setFont:r21];
    r23 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r24 = [self->_hintLabel setTextColor:r23];
    r25 = [self->_hintLabel setTextAlignment:1];
    [self addSubview:self->_hintLabel];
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
    r1 = [TKKSCoverFlowHeaderView cardPalettes];
    r2 = [(id)r1 count];
    r3 = [(id)r1 objectAtIndexedSubscript:buildCardSlotForItem];
    r4 = [[UIView alloc] init];
    r5 = [UIColor clearColor];
    r6 = [(id)r4 setBackgroundColor:r5];
    r7 = [[UIView alloc] init];
    r8 = [(id)r7 setTag:400];
    r9 = [(id)r7 layer];
    r10 = [(id)r9 setCornerRadius:22];
    r11 = [(id)r7 layer];
    r12 = [(id)r11 setCornerCurve:(*kCACornerCurveContinuous)];
    r13 = [(id)r7 layer];
    r14 = [(id)r13 setBorderWidth:1.4];
    r15 = [UIColor colorWithWhite:(*kCACornerCurveContinuous) alpha:paletteIndex];
    r16 = [(id)r15 CGColor];
    r17 = [(id)r7 layer];
    r18 = [(id)r17 setBorderColor:r16];
    r19 = [UIColor blackColor];
    r20 = [(id)r19 CGColor];
    r21 = [(id)r7 layer];
    r22 = [(id)r21 setShadowColor:r20];
    r23 = [(id)r7 layer];
    r24 = [(id)r23 setShadowOpacity:r20];
    r25 = [(id)r7 layer];
    r26 = [(id)r25 setShadowRadius:r20];
    r27 = [(id)r7 layer];
    r28 = [(id)r27 setShadowOffset:r20];
    r29 = [(id)r4 addSubview:r7];
    r30 = [[UIView alloc] init];
    r31 = [(id)r30 setTag:401];
    r32 = [(id)r30 layer];
    r33 = [(id)r32 setCornerRadius:22];
    r34 = [(id)r30 layer];
    r35 = [(id)r34 setCornerCurve:(*kCACornerCurveContinuous)];
    r36 = [(id)r30 setClipsToBounds:1];
    r37 = [(id)r7 addSubview:r30];
    r38 = [[UIView alloc] init];
    r39 = [(id)r38 setTag:402];
    r40 = CAGradientLayer.layer;
    r41 = [(id)r3 objectAtIndexedSubscript:0];
    r42 = [(id)r41 CGColor];
    r43 = [(id)r3 objectAtIndexedSubscript:1];
    r44 = [(id)r43 CGColor];
    r45 = [NSArray arrayWithObjects:(v29 - 0x90) count:2];
    r46 = [(id)r40 setColors:r45];
    r47 = [(id)r40 setStartPoint:r45];
    r48 = [(id)r40 setEndPoint:r45];
    r49 = [(id)r38 layer];
    r50 = [(id)r49 addSublayer:r40];
    r51 = DY_SDK_CALL(objc_setAssociatedObject, r38, g_data_0x88b3a8, r40, 1);
    r52 = [(id)r30 addSubview:r38];
    r53 = [[UIView alloc] init];
    r54 = [(id)r53 setTag:403];
    r55 = CAGradientLayer.layer;
    r56 = [UIColor colorWithWhite:403 alpha:1];
    r57 = [(id)r56 CGColor];
    r58 = [UIColor colorWithWhite:403 alpha:1];
    r59 = [(id)r58 CGColor];
    r60 = [UIColor colorWithWhite:403 alpha:1];
    r61 = [(id)r60 CGColor];
    r62 = [NSArray arrayWithObjects:(v29 - 0xa8) count:3];
    r63 = [(id)r55 setColors:r62];
    r64 = [(id)r55 setLocations:@[@(0.0), @(0.45), @(1.0)]];
    r65 = [(id)r55 setStartPoint:@[@(0.0), @(0.45), @(1.0)]];
    r66 = [(id)r55 setEndPoint:@[@(0.0), @(0.45), @(1.0)]];
    r67 = [(id)r53 layer];
    r68 = [(id)r67 addSublayer:r55];
    r69 = DY_SDK_CALL(objc_setAssociatedObject, r53, g_data_0x88b3b0, r55, 1);
    r70 = [(id)r30 addSubview:r53];
    r71 = CAGradientLayer.layer;
    r72 = [UIColor colorWithWhite:r53 alpha:1];
    r73 = [(id)r72 CGColor];
    r74 = [UIColor colorWithWhite:r53 alpha:1];
    r75 = [(id)r74 CGColor];
    r76 = [UIColor colorWithWhite:r53 alpha:1];
    r77 = [(id)r76 CGColor];
    r78 = [NSArray arrayWithObjects:&local_0xb0 count:3];
    r79 = [(id)r71 setColors:r78];
    r80 = [(id)r71 setLocations:@[@(0.32), @(0.5), @(0.68)]];
    r81 = [(id)r71 setStartPoint:@[@(0.32), @(0.5), @(0.68)]];
    r82 = [(id)r71 setEndPoint:@[@(0.32), @(0.5), @(0.68)]];
    r83 = [(id)r71 setOpacity:@[@(0.32), @(0.5), @(0.68)]];
    r84 = [(id)r30 layer];
    r85 = [(id)r84 addSublayer:r71];
    r86 = DY_SDK_CALL(objc_setAssociatedObject, r4, g_data_0x88b3b8, r71, 1);
    r87 = [[UIImageView alloc] init];
    r88 = [(id)r87 setTag:404];
    r89 = [(id)r87 setContentMode:2];
    r90 = [(id)r87 setClipsToBounds:1];
    r91 = [(id)r87 layer];
    r92 = [(id)r91 setCornerRadius:24];
    r93 = [(id)r87 layer];
    r94 = [(id)r93 setBorderWidth:2];
    r95 = [UIColor colorWithWhite:1 alpha:1];
    r96 = [(id)r95 CGColor];
    r97 = [(id)r87 layer];
    r98 = [(id)r97 setBorderColor:r96];
    r99 = [TKKSImageLoader shared];
    r100 = [buildCardSlotForItem avatarURL];
    r101 = [buildCardSlotForItem placeholderAvatar];
    r102 = [buildCardSlotForItem title];
    r103 = [(id)r99 loadURL:r100 placeholder:r101 title:r102 intoImageView:r87];
    r104 = [(id)r30 addSubview:r87];
    r105 = [[UILabel alloc] init];
    r106 = [(id)r105 setTag:405];
    r107 = [(id)r105 setTextAlignment:1];
    r108 = [(id)r105 setClipsToBounds:1];
    r109 = [buildCardSlotForItem unreadCount];
    if (r109 < 1) goto label_0x146cc8;
    r110 = [buildCardSlotForItem isMuted];
    if (!(r110 & 1)) goto label_0x146d64;
    r111 = [buildCardSlotForItem isPinned];
    if (!(r111 & 1)) goto label_0x146cdc;
    goto label_0x146cfc;

label_0x146cdc: ;
    r112 = [buildCardSlotForItem category];
    r113 = [(id)r105 setText:((r112 == 1) ? @"群聊" : @"活跃")];
    r114 = [UIFont systemFontOfSize:((r112 == 1) ? @"群聊" : @"活跃") weight:v3];
    r115 = [(id)r105 setFont:r114];
    r116 = [UIColor whiteColor];
    r117 = [(id)r105 setTextColor:r116];
    r118 = [UIColor colorWithWhite:r116 alpha:v3];
    goto label_0x146e30;
    r119 = [buildCardSlotForItem unreadCount];
    if (r119 > 0x63) goto label_0x146da4;
    r120 = [buildCardSlotForItem unreadCount];
    r121 = [NSString stringWithFormat:@"%ld"];
    goto label_0x146dac;

label_0x146da4: ;
    r122 = [(id)r105 setText:@"99+"];
    if (r119 > 0x63) goto label_0x146dc0;

label_0x146dc0: ;
    r123 = [UIFont monospacedDigitSystemFontOfSize:v2 weight:v3];
    r124 = [(id)r105 setFont:r123];
    r125 = [UIColor whiteColor];
    r126 = [(id)r105 setTextColor:r125];
    r127 = [UIColor colorWithRed:r125 green:v3 blue:v4 alpha:v5];
    r128 = [(id)r105 setBackgroundColor:r127];
    r129 = [(id)r105 layer];
    r130 = [(id)r129 setCornerRadius:0.96];
    r131 = [(id)r30 addSubview:r105];
    r132 = [[UILabel alloc] init];
    r133 = [(id)r132 setTag:406];
    r134 = [buildCardSlotForItem title];
    r135 = [(id)r134 length];
    if (!r135) goto label_0x146ea8;
    r136 = [buildCardSlotForItem title];
    goto label_0x146eb0;

label_0x146ea8: ;

label_0x146eb0: ;
    r137 = [(id)r132 setText:@"好友"];
    if (!r135) goto label_0x146ec0;
    r138 = [UIFont systemFontOfSize:@"好友" weight:v3];
    r139 = [(id)r132 setFont:r138];
    r140 = [UIColor whiteColor];
    r141 = [(id)r132 setTextColor:r140];
    r142 = [UIColor blackColor];
    r143 = [(id)r142 CGColor];
    r144 = [(id)r132 layer];
    r145 = [(id)r144 setShadowColor:r143];
    r146 = [(id)r132 layer];
    r147 = [(id)r146 setShadowOpacity:r143];
    r148 = [(id)r132 layer];
    r149 = [(id)r148 setShadowRadius:r143];
    r150 = [(id)r132 layer];
    r151 = [(id)r150 setShadowOffset:r143];
    r152 = [(id)r30 addSubview:r132];
    r153 = [[UILabel alloc] init];
    r154 = [(id)r153 setTag:407];
    r155 = [buildCardSlotForItem subtitle];
    r156 = [(id)r155 length];
    if (!r156) goto label_0x146fe0;
    r157 = [buildCardSlotForItem subtitle];
    goto label_0x146fe8;

label_0x146fe0: ;

label_0x146fe8: ;
    r158 = [(id)r153 setText:@"点击查看最新消息"];
    if (!r156) goto label_0x146ff8;
    r159 = [UIFont systemFontOfSize:@"点击查看最新消息" weight:v3];
    r160 = [(id)r153 setFont:r159];
    r161 = [UIColor colorWithWhite:r159 alpha:v3];
    r162 = [(id)r153 setTextColor:r161];
    r163 = [(id)r30 addSubview:r153];
    r164 = [[UIView alloc] init];
    r165 = [(id)r164 setTag:408];
    r166 = [UIColor colorWithWhite:408 alpha:v3];
    r167 = [(id)r164 setBackgroundColor:r166];
    r168 = [(id)r30 addSubview:r164];
    r169 = [[UILabel alloc] init];
    r170 = [(id)r169 setTag:409];
    r171 = [buildCardSlotForItem timeText];
    r172 = [(id)r171 length];
    if (!r172) goto label_0x1470cc;
    r173 = [buildCardSlotForItem timeText];
    goto label_0x1470d4;

label_0x1470cc: ;

label_0x1470d4: ;
    r174 = [(id)r169 setText:@"刚刚"];
    if (!r172) goto label_0x1470ec;
    r175 = [UIFont monospacedDigitSystemFontOfSize:@"刚刚" weight:v3];
    r176 = [(id)r169 setFont:r175];
    r177 = [UIColor colorWithWhite:r175 alpha:v3];
    r178 = [(id)r169 setTextColor:r177];
    r179 = [(id)r30 addSubview:r169];
    r180 = [[UILabel alloc] init];
    r181 = [(id)r180 setTag:410];
    r182 = [(id)r180 setText:@"点击进聊 ›"];
    r183 = [UIFont systemFontOfSize:@"点击进聊 ›" weight:v3];
    r184 = [(id)r180 setFont:r183];
    r185 = [UIColor colorWithWhite:r183 alpha:v3];
    r186 = [(id)r180 setTextColor:r185];
    r187 = [(id)r180 setTextAlignment:2];
    r188 = [(id)r30 addSubview:r180];
    r189 = [[UIView alloc] init];
    r190 = [(id)r189 setTag:411];
    r191 = [(id)r189 layer];
    r192 = [(id)r191 setCornerRadius:18];
    r193 = [(id)r189 layer];
    r194 = [(id)r193 setCornerCurve:(*kCACornerCurveContinuous)];
    r195 = [(id)r189 setClipsToBounds:1];
    r196 = [(id)r189 setUserInteractionEnabled:0];
    r197 = CAGradientLayer.layer;
    r198 = [(id)r3 objectAtIndexedSubscript:1];
    r199 = [(id)r198 CGColor];
    r200 = [(id)r3 objectAtIndexedSubscript:0];
    r201 = [(id)r200 CGColor];
    r202 = [NSArray arrayWithObjects:&local_0xa0 count:2];
    r203 = [(id)r197 setColors:r202];
    r204 = [(id)r197 setStartPoint:r202];
    r205 = [(id)r197 setEndPoint:r202];
    r206 = [(id)r189 layer];
    r207 = [(id)r206 addSublayer:r197];
    r208 = DY_SDK_CALL(objc_setAssociatedObject, r189, g_data_0x88b3c0, r197, 1);
    r209 = CAGradientLayer.layer;
    r210 = [UIColor colorWithWhite:r197 alpha:1];
    r211 = [(id)r210 CGColor];
    r212 = [UIColor colorWithWhite:r197 alpha:1];
    r213 = [(id)r212 CGColor];
    r214 = [NSArray arrayWithObjects:&local_0x90 count:2];
    r215 = [(id)r209 setColors:r214];
    r216 = [(id)r209 setStartPoint:r214];
    r217 = [(id)r209 setEndPoint:r214];
    r218 = [(id)r189 layer];
    r219 = [(id)r218 setMask:r209];
    r220 = DY_SDK_CALL(objc_setAssociatedObject, r189, g_data_0x88b3c8, r209, 1);
    r221 = [(id)r4 addSubview:r189];
    if ((*stack_chk_guard) != 0x88b3c0) goto label_0x14741c;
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 textColorForZone:0];
    self->_ambientThemeColor = r2;
    r3 = [self->_displayChats count];
    if (r3) goto label_0x147478;
    r4 = [self updateWithChats:NSArray0__struct];

label_0x147478: ;
    [self setNeedsLayout];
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
    r2 = [(id)r1 count];
    if (r2) goto label_0x147530;
    r3 = [[TKKSChatItem alloc] init];
    r4 = [(id)r3 setIdentifier:@"cf_demo_0"];
    r5 = [(id)r3 setTitle:@"好友消息"];
    r6 = [(id)r3 setSubtitle:@"左右滑动浏览最近好友"];
    r7 = [(id)r3 setTimeText:@"刚刚"];
    r8 = [NSArray arrayWithObjects:(v29 - 0x78) count:1];

label_0x147530: ;
    r9 = [NSMutableString string];
    r10 = [(id)r8 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xf8) count:16];
    if (!r10) goto label_0x147658;

label_0x147570: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x147584;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x147584: ;
    r12 = [v8[0] identifier];
    r13 = [v8[0] title];
    r14 = [v8[0] subtitle];
    r15 = [v8[0] avatarURL];
    r16 = [v8[0] unreadCount];
    r17 = [v8[0] isPinned];
    r18 = [(id)r9 appendFormat:@"%@|%@|%@|%@|%ld|%d;"];
    if ((0 + 1) < r10) goto label_0x147574;
    r19 = [(id)r8 countByEnumeratingWithState:&local_0xb0 objects:(v29 - 0xf8) count:16];
    if (r19) goto label_0x147570;
    r20 = [(id)r9 isEqualToString:self->_appliedChatsSignature];
    if (!r20) goto label_0x147698;
    r21 = [self->_slotViews count];
    r22 = [(id)r8 count];
    if (r21 == r22) goto label_0x147818;
    self->_appliedChatsSignature = r9;
    r23 = [(id)r8 copy];
    self->_displayChats = r23;
    r24 = [self->_slotViews copy];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x70 objects:&local_0xf8 count:16];
    if (!r25) goto label_0x147720;

label_0x1476ec: ;
    if ((*v8) == (*self->_displayChats)) goto label_0x1476fc;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);
    r27 = [(*v8)[0] removeFromSuperview];
    if ((0 + 1) < r25) goto label_0x1476f0;
    r28 = [(id)r24 countByEnumeratingWithState:&local_0x70 objects:&local_0xf8 count:16];
    if (r28) goto label_0x1476ec;
    r29 = [self->_slotViews removeAllObjects];
    self->_activeShimmerIndex = -1;

label_0x147744: ;
    r30 = [self->_displayChats count];
    if (0 >= r30) goto label_0x1477a0;
    r31 = [self->_displayChats objectAtIndexedSubscript:0];
    r32 = [self buildCardSlotForItem:r31 paletteIndex:0];
    r33 = [self->_stageView addSubview:r32];
    r34 = [self->_slotViews addObject:r32];
    goto label_0x147744;

label_0x1477a0: ;
    r35 = [self->_slotViews count];
    if (self->_scrollPos < d0) goto label_0x1477d0;
    r36 = [self->_slotViews count];
    self->_scrollPos = (d0 + -1);
    r37 = [self->_slotViews count];
    if (r37 < 3) goto label_0x1477f8;
    if (!((self->_lastHapticIndex >> 63) & 1)) goto label_0x1477f8;
    self->_scrollPos = 0x3ff0000000000000;

label_0x1477f8: ;
    self->_targetPos = self->_scrollPos;
    r38 = [self setNeedsLayout];
    r39 = [self applyContinuousTransforms];
    if ((*stack_chk_guard) != 0) goto label_0x147838;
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
    r1 = [(id)v8 velocityInView:v0->_stageView];
    return (d0 > (d1 * 1.15));
}

// [0x147890..0x147940]
- (void)startPhysicsLoop {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (self->_physicsLink) goto label_0x147938;
    r1 = [self window];
    if (!r1) goto label_0x147938;
    r2 = [CADisplayLink displayLinkWithTarget:self selector:@selector(stepPhysics)];
    self->_physicsLink = r2;
    r3 = hook_or_fn_0x038560(self->_physicsLink, 15, 0, 0);
    if (!r3) goto label_0x147904;
    r4 = DY_SDK_CALL(CAFrameRateRangeMake, r3, 15, 0, 0);
    r5 = [self->_physicsLink setPreferredFrameRateRange:0];

label_0x147904: ;
    r6 = [NSRunLoop mainRunLoop];
    r7 = [self->_physicsLink addToRunLoop:r6 forMode:(*NSRunLoopCommonModes)];
    return;

label_0x147938: ;
    return;
}

// [0x147940..0x14796c]
- (void)stopPhysicsLoop {
    DYVal r1;
    r1 = [self->_physicsLink invalidate];
    self->_physicsLink = 0;
    return;
}

// [0x14796c..0x147b0c]
- (void)handlePan:(id)handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v3, v8;
    double d0 = 0.0, d1 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self->_slotViews count];
    if (r1 < 2) goto label_0x147b00;
    r2 = [self->_slotViews count];
    r3 = [handlePan state];
    if (r3 != 1) goto label_0x1479dc;
    self->_isDragging = 1;
    self->_hasCustomTarget = 0;
    self->_velocity = 0;
    r4 = [self stopPhysicsLoop];
    goto label_0x147b00;
    r5 = [handlePan state];
    if (r5 != 2) goto label_0x147a8c;
    r6 = [handlePan translationInView:self->_stageView];
    r7 = [handlePan setTranslation:self->_stageView inView:v3];
    if (self->_scrollPos <= 0.0) goto label_0x147a40;
    if ((d8 / -124) > 0.0) goto label_0x147a50;

label_0x147a40: ;
    if (d1 <= d9) goto label_0x147a5c;
    if (d0 <= 0.0) goto label_0x147a5c;

label_0x147a50: ;

label_0x147a5c: ;
    self[v8] = (d1 + d0);
    r8 = [self applyContinuousTransforms];
    goto label_0x147b00;
    r9 = [handlePan state];
    if (r9 == 3) goto label_0x147aa4;
    r10 = [handlePan state];
    if (r10 != 4) goto label_0x147b00;

label_0x147aa4: ;
    self->_isDragging = 0;
    r11 = [handlePan velocityInView:self->_stageView];
    self->_velocity = (d0 / -5200);
    self->_hasCustomTarget = 0;
    r12 = [self startPhysicsLoop];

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
    r1 = [self->_slotViews count];
    if (!r1) goto label_0x147c68;
    r2 = [handleTap locationInView:self->_stageView];
    r3 = [self->_stageView bounds];
    r4 = [self->_slotViews count];
    if (self->_scrollPos ls 78) goto label_0x147ba8;
    if (d8 <= (d2 * 0.5)) goto label_0x147c1c;
    tmp5 = (((((r4 - 1) < 0) ? (r4 - 1) : 0) > 1) ? (((r4 - 1) < 0) ? (r4 - 1) : 0) : (0 + 1));
    goto label_0x147c30;

label_0x147ba8: ;
    r6 = hook_or_fn_0x1458d4();
    r7 = [self->_displayChats count];
    if (0x87e24c >= r7) goto label_0x147c68;
    r8 = [self onSelectChatItem];
    if (!r8) goto label_0x147c68;
    r9 = [self onSelectChatItem];
    r10 = [self->_displayChats objectAtIndexedSubscript:0x87e24c];
    r11 = (r9[0x10])(r9, r10, 0x87e24c);
    goto label_0x147c68;
    r12 = [r10[r9] count];

label_0x147c30: ;
    if ((((r12 - 1) < 0x87e24d) ? (r12 - 1) : (0x87e24c + 1)) == 0x87e24c) goto label_0x147c68;
    r13 = hook_or_fn_0x1458d4();
    r10->_velocity = 0;
    r10->_targetPos = d0;
    r10->_hasCustomTarget = 1;
    r14 = [(id)r10 startPhysicsLoop];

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
    r1 = [self->_slotViews count];
    if (!r1) goto label_0x147cd4;
    r2 = [self->_slotViews count];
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
    r3 = [self applyContinuousTransforms];
    [self stopPhysicsLoop];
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
    [self applyContinuousTransforms];
    return;
}

// [0x147ddc..0x147f4c] // Keys: tkks.shimmer
- (void)updateShimmerForActiveIndex:(NSInteger)updateShimmerForActiveIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v2;
    if (updateShimmerForActiveIndex == self->_activeShimmerIndex) goto label_0x147f48;
    self->_activeShimmerIndex = updateShimmerForActiveIndex;

label_0x147e38: ;
    r1 = [self->_slotViews count];
    if (0 >= r1) goto label_0x147f38;
    r2 = [self->_slotViews objectAtIndexedSubscript:0];
    r3 = DY_SDK_CALL(objc_getAssociatedObject, r2, g_data_0x88b3b8, 0);
    if (!r3) goto label_0x147f28;
    r4 = [(id)r3 removeAnimationForKey:@"tkks.shimmer"];
    if (updateShimmerForActiveIndex != 0) goto label_0x147f1c;
    r5 = [(id)r3 setOpacity:@"tkks.shimmer"];
    r6 = [CABasicAnimation animationWithKeyPath:@"transform.translation.x"];
    r7 = [(id)r6 setFromValue:@(-190.0)];
    r8 = [(id)r6 setToValue:@(210.0)];
    r9 = [(id)r6 setDuration:@(210.0)];
    r10 = [(id)r6 setRepeatCount:@(210.0)];
    r11 = [CAMediaTimingFunction functionWithName:(*kCAMediaTimingFunctionEaseInEaseOut)];
    r12 = [(id)r6 setTimingFunction:r11];
    r13 = [(id)r3 addAnimation:r6 forKey:@"tkks.shimmer"];
    goto label_0x147f28;

label_0x147f1c: ;
    r14 = [(id)r3 setOpacity:v2];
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
    r1 = [self->_stageView bounds];
    r2 = [self->_stageView bounds];
    if (d8 > 60) goto label_0x1487c8;
    r3 = [self->_slotViews count];
    if (!r3) goto label_0x1487c8;
    r4 = [self->_slotViews count];
    if (((self->_lastHapticIndex >> 63) & 1)) goto label_0x148018;
    if ((((r4 - 1) < 0) ? (r4 - 1) : 0) == self->_lastHapticIndex) goto label_0x148018;
    if ((self->_isDragging & 1)) goto label_0x148010;
    if (!self->_physicsLink) goto label_0x148018;

label_0x148010: ;
    r5 = hook_or_fn_0x1458d4();

label_0x148018: ;
    self->_lastHapticIndex = v9;
    r6 = [TKKSCoverFlowHeaderView cardPalettes];
    if (!self->_ambientThemeColor) goto label_0x148058;
    goto label_0x148088;
    r7 = [self->_ambientThemeColor count];
    r8 = [self->_ambientThemeColor objectAtIndexedSubscript:v2];
    r9 = [(id)r8 objectAtIndexedSubscript:0];

label_0x148088: ;
    r10 = [(id)r9 colorWithAlphaComponent:v2];
    r11 = [(id)r10 CGColor];
    r12 = [(id)r9 colorWithAlphaComponent:v2];
    r13 = [(id)r12 CGColor];
    r14 = [NSArray arrayWithObjects:(v29 - 0xb0) count:2];
    r15 = [self->_ambientGlowLayer setColors:r14];
    r16 = [CATransaction begin];
    r17 = [CATransaction setDisableActions:1];
    r18 = [self->_slotViews count];
    if (0 >= r18) goto label_0x1487a8;
    r19 = [self->_slotViews objectAtIndexedSubscript:0];
    r20 = DY_SDK_CALL(memcpy, &local_0xd0, CATransform3DIdentity, 88, 2);
    r21 = DY_SDK_CALL(CATransform3DTranslate, &local_0xd0, CATransform3DIdentity, 88, 2);
    r22 = DY_SDK_CALL(memcpy, &local_0x1f8, &local_0x150, 88, 2);
    r23 = DY_SDK_CALL(memcpy, &local_0xd0, &local_0x1f8, 88, 2);
    r24 = DY_SDK_CALL(CATransform3DRotate, &local_0xd0, &local_0x1f8, 88, 2);
    r25 = DY_SDK_CALL(memcpy, &local_0x1f8, &local_0x150, 88, 2);
    r26 = DY_SDK_CALL(memcpy, &local_0xd0, &local_0x1f8, 88, 2);
    r27 = DY_SDK_CALL(CATransform3DScale, &local_0xd0, &local_0x1f8, 88, 2);
    r28 = DY_SDK_CALL(memcpy, &local_0x1f8, &local_0x150, 88, 2);
    r29 = [(id)r19 setBounds:88];
    r30 = [(id)r19 setCenter:88];
    r31 = [(id)r19 layer];
    r32 = [(id)r31 setZPosition:88];
    r33 = [(id)r19 layer];
    r34 = DY_SDK_CALL(memcpy, &local_0x150, &local_0x1f8, 88, 2);
    r35 = [(id)r33 setTransform:&local_0x150];
    r36 = [(id)r19 setAlpha:0.0];
    r37 = [(id)r19 viewWithTag:400];
    r38 = [(id)r37 setFrame:CGRectMake(0.0, 0.0, 1, 160)];
    r39 = [(id)r37 viewWithTag:401];
    r40 = [(id)r37 bounds];
    r41 = [(id)r39 setFrame:CGRectMake(0.0, 0.0, 1, 160)];
    r42 = [(id)r39 viewWithTag:402];
    r43 = [(id)r42 setFrame:CGRectMake((d8 + -14), -6, 1, 160)];
    r44 = DY_SDK_CALL(objc_getAssociatedObject, r42, g_data_0x88b3a8, 402, 2);
    if (!r44) goto label_0x1484d4;
    r45 = [(id)r42 bounds];
    r46 = [(id)r44 setFrame:CGRectMake((d8 + -14), -6, 1, 160)];

label_0x1484d4: ;
    r47 = [(id)r39 viewWithTag:403];
    r48 = [(id)r39 bounds];
    r49 = [(id)r47 setFrame:CGRectMake(d0, d1, d2, d3)];
    r50 = DY_SDK_CALL(objc_getAssociatedObject, r47, g_data_0x88b3b0, 403);
    if (!r50) goto label_0x14851c;
    r51 = [(id)r47 bounds];
    r52 = [(id)r50 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x14851c: ;
    r53 = DY_SDK_CALL(objc_getAssociatedObject, r19, g_data_0x88b3b8);
    if (!r53) goto label_0x14855c;
    r54 = [(id)r53 setFrame:CGRectMake(-40, -20, 238, 200)];

label_0x14855c: ;
    r55 = [(id)r39 viewWithTag:404];
    r56 = [(id)r55 setFrame:CGRectMake(12, 12, 48, d3)];
    r57 = [(id)r39 viewWithTag:405];
    r58 = [(id)r57 sizeThatFits:405];
    r59 = [(id)r57 layer];
    r60 = [(id)r59 cornerRadius];
    r61 = [(id)r57 setFrame:CGRectMake((19 - d8), 12, 48, d3)];
    r62 = [(id)r39 viewWithTag:406];
    r63 = [(id)r62 setFrame:CGRectMake(12, 96, 48, 20)];
    r64 = [(id)r39 viewWithTag:407];
    r65 = [(id)r64 setFrame:CGRectMake(12, 96, 48, 15)];
    r66 = [(id)r39 viewWithTag:408];
    r67 = [(id)r66 setFrame:CGRectMake(12, 137, 48, 0.6)];
    r68 = [(id)r39 viewWithTag:409];
    r69 = [(id)r68 setFrame:CGRectMake(12, 137, 71.1, 14)];
    r70 = [(id)r39 viewWithTag:410];
    r71 = [(id)r70 setFrame:CGRectMake(75.84, 137, 70.16, 14)];
    r72 = [(id)r19 viewWithTag:411];
    r73 = [(id)r72 setFrame:CGRectMake(4, 164, 150, 34)];
    r74 = DY_SDK_CALL(objc_getAssociatedObject, r72, g_data_0x88b3c0, 411);
    if (!r74) goto label_0x148740;
    r75 = [(id)r72 bounds];
    r76 = [(id)r74 setFrame:CGRectMake(4, 164, 150, 34)];

label_0x148740: ;
    r77 = DY_SDK_CALL(objc_getAssociatedObject, r72, g_data_0x88b3c8);
    if (!r77) goto label_0x148768;
    r78 = [(id)r72 bounds];
    r79 = [(id)r77 setFrame:CGRectMake(d0, d1, d2, d3)];
    goto label_0x1481e8;

label_0x1487a8: ;
    r80 = [CATransaction commit];
    r81 = [(id)r50 updateShimmerForActiveIndex:(((r4 - 1) < 0) ? (r4 - 1) : 0)];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x1487dc;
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self bounds];
    r4 = [CATransaction begin];
    r5 = [CATransaction setDisableActions:1];
    r6 = [self->_ambientGlowLayer setFrame:CGRectMake(((d8 + -280) * 0.5), -16, 280, 210)];
    r7 = [CATransaction commit];
    r8 = [self->_stageView setFrame:CGRectMake(0.0, 0.0, 280, 210)];
    r9 = [self->_hintLabel setFrame:CGRectMake(16, 0.0, (d8 + -32), 14)];
    r10 = [self applyContinuousTransforms];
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

// [0x148b88..0x148be4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x148be4..0x148c30]
+ (id)cardPalettes {
    DYVal r1;
    if (g_data_0x88d2f0 != -1) goto label_0x148c18;

label_0x148c00: ;
    return g_data_0x88d2e8;

label_0x148c18: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88d2f0, __global_block_0x148c30);
    goto label_0x148c00;
    return (id)DYVal();
}

@end
