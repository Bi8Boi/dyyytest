// ============================================================================
//  TKKSWaveAvatarHeaderView.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSWaveAvatarHeaderView : UIView
//  Layout    : Binary Class @ 0x882f78 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 32 methods, 1 helper/hook funcs
//  Class Refs: CADisplayLink, CAShapeLayer, NSMutableArray, NSMutableString, NSRunLoop, TKKSImageLoader, TKKSOrbitBubbleNode, UIBezierPath (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x18ec54..0x18ed04] // GlobalBlock struct @ 0x73f3a0
DYVal __global_block_invoke_0x18ec54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [(id)arg1 layer];
    r2 = [(id)r1 zPosition];
    r3 = [(id)arg2 layer];
    r4 = [(id)r3 zPosition];
    if (d8 <= d9) goto label_0x18ecb4;
    goto label_0x18ecf0;

label_0x18ecb4: ;
    r5 = [(id)arg1 layer];
    r6 = [(id)r5 zPosition];
    r7 = [(id)arg2 layer];
    r8 = [(id)r7 zPosition];
    return (d8 > d0);

label_0x18ecf0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSWaveAvatarHeaderView

@implementation TKKSWaveAvatarHeaderView

// [0x18dd04..0x18de58]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x18de4c;
    r2 = [(id)r1 setClipsToBounds:0];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [NSMutableArray array];
    r1->_nodes = r5;
    r1->_orbitAngle = ((0 | (0xcccd << 0)) | (0x3fdc << 48));
    r6 = CAShapeLayer.layer;
    r1->_orbitRingLayer = r6;
    r7 = [UIColor clearColor];
    r8 = [(id)r7 CGColor];
    r9 = [r1->_orbitRingLayer setFillColor:r8];
    r10 = [UIColor colorWithWhite:r8 alpha:v3];
    r11 = [(id)r10 CGColor];
    r12 = [r1->_orbitRingLayer setStrokeColor:r11];
    r13 = [r1->_orbitRingLayer setLineWidth:r11];
    r14 = [r1->_orbitRingLayer setZPosition:r11];
    r15 = [(id)r1 layer];
    r16 = [(id)r15 addSublayer:r1->_orbitRingLayer];
    r17 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(handlePan:)];
    r18 = [(id)r17 setCancelsTouchesInView:0];
    r19 = [(id)r1 addGestureRecognizer:r17];

label_0x18de4c: ;
    return r1;
}

// [0x18de58..0x18dfe8]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d12 = 0.0;
    r1 = [self isHidden];
    if ((r1 & 1)) goto label_0x18df9c;
    r2 = [self isUserInteractionEnabled];
    if (!r2) goto label_0x18df9c;
    r3 = [self alpha];
    if (hitTest > 0.01) goto label_0x18df9c;
    r4 = [self pointInside:hitTest withEvent:withEvent];
    if (!r4) goto label_0x18df9c;
    r5 = [self nodes];
    r6 = [(id)r5 sortedArrayUsingComparator:__global_block_0x18ec54];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r7) goto label_0x18df68;

label_0x18df0c: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x18df1c;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x18df1c: ;
    r9 = [v8[0] isHidden];
    if ((r9 & 1)) goto label_0x18df50;
    r10 = [v8[0] alpha];
    if (d0 > d12) goto label_0x18df50;
    r11 = [v8[0] convertPoint:self fromView:v3];
    r12 = [v8[0] bounds];
    r13 = DY_SDK_CALL(CGRectContainsPoint, r12, self);
    if ((r13 & 1)) goto label_0x18dfd4;
    if ((0 + 1) < r7) goto label_0x18df10;
    r14 = [(id)r6 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r14) goto label_0x18df0c;
    r15 = [super hitTest:hitTest withEvent:&local_0x58];
    goto label_0x18dfdc;

label_0x18df9c: ;
    if ((*stack_chk_guard) != v8) goto label_0x18dfe4;
    return 0;
    goto label_0x18dfa0;

label_0x18dfe4: ;

label_0x18df10: ;
label_0x18df50: ;
label_0x18df68: ;
label_0x18dfa0: ;
label_0x18dfd4: ;
label_0x18dfdc: ;
    return (id)DYVal();
}

// [0x18dfe8..0x18e020]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self stopAnimating];
    r2 = [super dealloc];
    return;
}

// [0x18e020..0x18e0f0]
- (void)handlePan:(id)handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v3;
    r1 = [self bounds];
    r2 = [handlePan state];
    if (r2 != 1) goto label_0x18e05c;
    r3 = [self setIsDragging:1];
    r4 = [self setAngularVelocity:1];
    goto label_0x18e0e4;

label_0x18e05c: ;
    r5 = [handlePan state];
    if (r5 != 2) goto label_0x18e0bc;
    r6 = [handlePan translationInView:self];
    r7 = [handlePan setTranslation:self inView:v3];
    r8 = [self orbitAngle];
    r9 = [self setOrbitAngle:self];
    r10 = [self layoutOrbitNodes];
    goto label_0x18e0e4;
    r11 = [handlePan velocityInView:self];
    r12 = [self setAngularVelocity:self];
    r13 = [self setIsDragging:0];

label_0x18e0e4: ;
    return;

label_0x18e0bc: ;
    return;
}

// [0x18e0f0..0x18e44c]
- (void)updateWithAvatars:(id)avatars {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v2, v29, v8;
    double d2 = 0.0, d3 = 0.0;
    r1 = [NSMutableString string];
    r2 = [avatars countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xf0) count:16];
    if (!r2) goto label_0x18e1c8;

label_0x18e158: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x18e168;
    r3 = DY_SDK_CALL(objc_enumerationMutation, avatars);

label_0x18e168: ;
    r4 = [v8[0] identifier];
    r5 = [v8[0] avatarURL];
    r6 = [(id)r1 appendFormat:@"%@|%@;"];
    if ((0 + 1) < r2) goto label_0x18e15c;
    r7 = [avatars countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xf0) count:16];
    if (r7) goto label_0x18e158;
    r8 = [self lastAvatarSignature];
    r9 = [(id)r1 isEqualToString:r8];
    if (!(r9 & 1)) goto label_0x18e210;
    r10 = [self nodes];
    r11 = [(id)r10 count];
    if (!r11) goto label_0x18e214;
    goto label_0x18e42c;
    r12 = [self setLastAvatarSignature:r1];
    r13 = [self nodes];
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r14) goto label_0x18e274;

label_0x18e244: ;
    if ((*v8) == (*((r5 == 0) ? @"" : r5))) goto label_0x18e254;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x18e254: ;
    r16 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r14) goto label_0x18e248;
    r17 = [(id)r13 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r17) goto label_0x18e244;
    r18 = [self nodes];
    r19 = [(id)r18 removeAllObjects];
    r20 = avatars.count;
    if (!r20) goto label_0x18e42c;
    r21 = [NSMutableArray array];
    r22 = avatars.count;

label_0x18e2d0: ;
    if (((((r22 hi 6) ? r22 : 6) < 8) ? ((r22 hi 6) ? r22 : 6) : 8) == 0) goto label_0x18e300;
    r23 = avatars.count;
    r24 = [avatars objectAtIndexedSubscript:v2];
    r25 = [(id)r21 addObject:r24];
    goto label_0x18e2d0;

label_0x18e300: ;
    r26 = [(id)r21 count];
    if (0 >= r26) goto label_0x18e420;
    r27 = [(id)r21 objectAtIndexedSubscript:0];
    r28 = [[TKKSOrbitBubbleNode alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r29 = [(id)r28 setItem:r27];
    r30 = [TKKSImageLoader shared];
    r31 = [(id)r27 avatarURL];
    r32 = [(id)r27 fallbackImage];
    r33 = [(id)r27 displayName];
    r34 = [(id)r28 avatarView];
    r35 = [(id)r30 loadURL:r31 placeholder:r32 title:r33 intoImageView:r34];
    r36 = [(id)r28 addTarget:r33 action:r32 forControlEvents:64];
    r37 = [(id)r33 addSubview:r28];
    r38 = [(id)r33 nodes];
    r39 = [(id)r38 addObject:r28];
    goto label_0x18e318;

label_0x18e420: ;
    r40 = [self layoutOrbitNodes];
    if ((*stack_chk_guard) != v8) goto label_0x18e448;
    return;

label_0x18e448: ;

label_0x18e15c: ;
label_0x18e1c8: ;
label_0x18e210: ;
label_0x18e214: ;
label_0x18e248: ;
label_0x18e274: ;
label_0x18e318: ;
label_0x18e42c: ;
    return;
}

// [0x18e44c..0x18e4d0]
- (void)handleNodeTap:(id)handleNodeTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self onTapAvatar];
    if (!r1) goto label_0x18e4c4;
    r2 = [handleNodeTap item];
    if (!r2) goto label_0x18e4c4;
    r3 = [self onTapAvatar];
    r4 = [handleNodeTap item];
    r5 = (r3[0x10])(r3, r4, handleNodeTap);

label_0x18e4c4: ;
    return;
}

// [0x18e4d0..0x18e5d0]
- (void)startAnimating {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v2;
    r1 = [self displayLink];
    if (!r1) goto label_0x18e504;
    return;
    r2 = [self setLastTimestamp:v2];
    r3 = [CADisplayLink displayLinkWithTarget:self selector:@selector(tick:)];
    r4 = [self setDisplayLink:r3];
    r5 = hook_or_fn_0x038560(r3, 15, 0, 0);
    if (!r5) goto label_0x18e588;
    r6 = DY_SDK_CALL(CAFrameRateRangeMake, r5, 15, 0, 0);
    r7 = [self displayLink];
    r8 = [(id)r7 setPreferredFrameRateRange:0];

label_0x18e588: ;
    r9 = [self displayLink];
    r10 = [NSRunLoop mainRunLoop];
    r11 = [(id)r9 addToRunLoop:r10 forMode:(*NSRunLoopCommonModes)];
    return;

label_0x18e504: ;
    return;
}

// [0x18e5d0..0x18e60c]
- (void)stopAnimating {
    DYVal r1, r2, r3;
    r1 = [self displayLink];
    r2 = [(id)r1 invalidate];
    r3 = [self setDisplayLink:0];
    [self setLastTimestamp:0];
    return;
}

// [0x18e60c..0x18e670]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x18e654;
    r3 = [self isHidden];
    if (!(r3 & 1)) goto label_0x18e660;

label_0x18e654: ;
    r4 = [self stopAnimating];
    goto label_0x18e668;

label_0x18e660: ;
    r5 = [self startAnimating];

label_0x18e668: ;
    return;
}

// [0x18e670..0x18e778]
- (void)tick:(id)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v2;
    double d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self isHidden];
    if ((r1 & 1)) goto label_0x18e76c;
    r2 = [self alpha];
    if (tick > 0.01) goto label_0x18e76c;
    r3 = [self lastTimestamp];
    r4 = [tick timestamp];
    if (d9 != 0.0) goto label_0x18e6cc;
    r5 = [self setLastTimestamp:tick];
    goto label_0x18e76c;

label_0x18e6cc: ;
    r6 = [self lastTimestamp];
    r7 = [tick timestamp];
    r8 = [self setLastTimestamp:v2];
    r9 = [self isDragging];
    if ((r9 & 1)) goto label_0x18e76c;
    r10 = [self angularVelocity];
    r11 = [self orbitAngle];
    r12 = [self setOrbitAngle:v2];
    r13 = DY_SDK_CALL(pow, r12);
    r14 = [self angularVelocity];
    r15 = [self setAngularVelocity:v2];
    r16 = [self angularVelocity];
    if ((d8 * 0.08) <= d10) goto label_0x18e764;
    r17 = [self setAngularVelocity:v2];

label_0x18e764: ;
    r18 = [self layoutOrbitNodes];

label_0x18e76c: ;
    return;
}

// [0x18e778..0x18e7b4]
- (void)layoutSubviews {
    DYVal r1, r2, r3;
    r1 = [super layoutSubviews];
    r2 = [self updateOrbitRingPath];
    r3 = [self layoutOrbitNodes];
    return;
}

// [0x18e7b4..0x18e8d8]
- (void)updateOrbitRingPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self bounds];
    r2 = [self bounds];
    if (d8 ls 0.0) goto label_0x18e898;
    if (d3 ls 0.0) goto label_0x18e898;
    r3 = [UIBezierPath bezierPath];

label_0x18e848: ;
    if (0 == 0x49) goto label_0x18e8ac;
    r4 = ___sincos_stret();
    if (!0) goto label_0x18e88c;
    r5 = [(id)r3 addLineToPoint:v2];
    goto label_0x18e890;

label_0x18e88c: ;
    r6 = [(id)v0 moveToPoint:v2];

label_0x18e890: ;
    goto label_0x18e848;

label_0x18e898: ;
    return;
    r7 = [self bounds];
    r8 = [self->_orbitRingLayer setFrame:CGRectMake(d0, d1, d2, d3)];
    r9 = [(id)r3 CGPath];
    r10 = [self->_orbitRingLayer setPath:r9];
    return;

label_0x18e8ac: ;
    return;
}

// [0x18e8d8..0x18eae8]
- (void)layoutOrbitNodes {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x50;
    double d0 = 0.0, d10 = 0.0, d9 = 0.0;
    r1 = [self bounds];
    r2 = [self bounds];
    r3 = [self nodes];
    r4 = [(id)r3 count];
    if (d9 ls 0.0) goto label_0x18eac4;
    if (d10 ls 0.0) goto label_0x18eac4;
    if (!r4) goto label_0x18eac4;

label_0x18e9dc: ;
    if (r4 == 0) goto label_0x18eac4;
    r5 = [self nodes];
    r6 = [(id)r5 objectAtIndexedSubscript:0];
    r7 = [self orbitAngle];
    r8 = ___sincos_stret(r7, 0);
    r9 = DY_SDK_CALL(pow, r8, 0);
    r10 = [(id)r6 setCenter:0];
    r11 = DY_SDK_CALL(CGAffineTransformMakeScale, r10, 0);
    r12 = [(id)r6 setTransform:&local_0x50];
    r13 = [(id)r6 setAlpha:(d0 + 1)];
    r14 = [(id)r6 layer];
    r15 = [(id)r14 setZPosition:&local_0x50];
    goto label_0x18e9dc;

label_0x18eac4: ;
    return;
}

// [0x18eae8..0x18eaf4]
- (id /* block */)onTapAvatar {
    return self->_onTapAvatar;
}

// [0x18eaf4..0x18eb00]
- (void)setOnTapAvatar:(id /* block */)onTapAvatar {
    self->_onTapAvatar = onTapAvatar;
    return;
}

// [0x18eb00..0x18eb0c]
- (id)orbitRingLayer {
    return self->_orbitRingLayer;
}

// [0x18eb0c..0x18eb38]
- (void)setOrbitRingLayer:(id)orbitRingLayer {
    self->_orbitRingLayer = orbitRingLayer;
    return;
}

// [0x18eb38..0x18eb44]
- (id)nodes {
    return self->_nodes;
}

// [0x18eb44..0x18eb70]
- (void)setNodes:(id)nodes {
    self->_nodes = nodes;
    return;
}

// [0x18eb70..0x18eb7c]
- (id)displayLink {
    return self->_displayLink;
}

// [0x18eb7c..0x18eba8]
- (void)setDisplayLink:(id)displayLink {
    self->_displayLink = displayLink;
    return;
}

// [0x18eba8..0x18ebb4]
- (double)lastTimestamp {
    return self->_lastTimestamp;
}

// [0x18ebb4..0x18ebc0]
- (void)setLastTimestamp:(double)lastTimestamp {
    self->_lastTimestamp = lastTimestamp;
    return;
}

// [0x18ebc0..0x18ebcc]
- (double)orbitAngle {
    return self->_orbitAngle;
}

// [0x18ebcc..0x18ebd8]
- (void)setOrbitAngle:(double)orbitAngle {
    self->_orbitAngle = orbitAngle;
    return;
}

// [0x18ebd8..0x18ebe4]
- (double)angularVelocity {
    return self->_angularVelocity;
}

// [0x18ebe4..0x18ebf0]
- (void)setAngularVelocity:(double)angularVelocity {
    self->_angularVelocity = angularVelocity;
    return;
}

// [0x18ebf0..0x18ebfc]
- (BOOL)isDragging {
    return self->_isDragging;
}

// [0x18ebfc..0x18ec08]
- (void)setIsDragging:(BOOL)isDragging {
    self->_isDragging = isDragging;
    return;
}

// [0x18ec08..0x18ec14]
- (id)lastAvatarSignature {
    return self->_lastAvatarSignature;
}

// [0x18ec14..0x18ec20]
- (void)setLastAvatarSignature:(id)lastAvatarSignature {
    self->_lastAvatarSignature = lastAvatarSignature;
    return;
}

// [0x18ec20..0x18ec54]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
