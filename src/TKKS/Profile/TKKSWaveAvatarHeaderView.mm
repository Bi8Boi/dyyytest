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
    r1 = DYMsg(arg1, @selector(layer));
    r2 = DYMsg(r1, @selector(zPosition));
    r3 = DYMsg(arg2, @selector(layer));
    r4 = DYMsg(r3, @selector(zPosition));
    if (d8 <= d9) goto label_0x18ecb4;
    goto label_0x18ecf0;

label_0x18ecb4: ;
    r5 = DYMsg(arg1, @selector(layer));
    r6 = DYMsg(r5, @selector(zPosition));
    r7 = DYMsg(arg2, @selector(layer));
    r8 = DYMsg(r7, @selector(zPosition));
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSWaveAvatarHeaderView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x18de4c;
    r2 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSWaveAvatarHeaderView *)(id)DYVal(r1))->_nodes = r5;
    ((TKKSWaveAvatarHeaderView *)(id)DYVal(r1))->_orbitAngle = ((0 | (0xcccd << 0)) | (0x3fdc << 48));
    r6 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    ((TKKSWaveAvatarHeaderView *)(id)DYVal(r1))->_orbitRingLayer = r6;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r8 = DYMsg(r7, @selector(CGColor));
    r9 = DYMsg(((TKKSWaveAvatarHeaderView *)(id)DYVal(r1))->_orbitRingLayer, @selector(setFillColor:), r8);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r8, v3);
    r11 = DYMsg(r10, @selector(CGColor));
    r12 = DYMsg(((TKKSWaveAvatarHeaderView *)(id)DYVal(r1))->_orbitRingLayer, @selector(setStrokeColor:), r11);
    r13 = DYMsg(((TKKSWaveAvatarHeaderView *)(id)DYVal(r1))->_orbitRingLayer, @selector(setLineWidth:), r11);
    r14 = DYMsg(((TKKSWaveAvatarHeaderView *)(id)DYVal(r1))->_orbitRingLayer, @selector(setZPosition:), r11);
    r15 = DYMsg(r1, @selector(layer));
    r16 = DYMsg(r15, @selector(addSublayer:), ((TKKSWaveAvatarHeaderView *)(id)DYVal(r1))->_orbitRingLayer);
    r17 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handlePan:));
    r18 = DYMsg(r17, @selector(setCancelsTouchesInView:), 0);
    r19 = DYMsg(r1, @selector(addGestureRecognizer:), r17);

label_0x18de4c: ;
    return r1;
}

// [0x18de58..0x18dfe8]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v3, v8;
    double d0 = 0.0, d12 = 0.0;
    r1 = DYMsg(self, @selector(isHidden));
    if ((r1 & 1)) goto label_0x18df9c;
    r2 = DYMsg(self, @selector(isUserInteractionEnabled));
    if (!r2) goto label_0x18df9c;
    r3 = DYMsg(self, @selector(alpha));
    if (hitTest > 0.01) goto label_0x18df9c;
    r4 = DYMsg(self, @selector(pointInside:withEvent:), hitTest, withEvent);
    if (!r4) goto label_0x18df9c;
    r5 = DYMsg(self, @selector(nodes));
    r6 = DYMsg(r5, @selector(sortedArrayUsingComparator:), __global_block_0x18ec54);
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r7) goto label_0x18df68;

label_0x18df0c: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x18df1c;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x18df1c: ;
    r9 = DYMsg(v8[0], @selector(isHidden));
    if ((r9 & 1)) goto label_0x18df50;
    r10 = DYMsg(v8[0], @selector(alpha));
    if (d0 > d12) goto label_0x18df50;
    r11 = DYMsg(v8[0], @selector(convertPoint:fromView:), self, v3);
    r12 = DYMsg(v8[0], @selector(bounds));
    r13 = DYCallSDK(CGRectContainsPoint, r12, self);
    if ((r13 & 1)) goto label_0x18dfd4;
    if ((0 + 1) < r7) goto label_0x18df10;
    r14 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r14) goto label_0x18df0c;
    r15 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSWaveAvatarHeaderView")), @selector(hitTest:withEvent:), hitTest, &local_0x58);
    goto label_0x18dfdc;

label_0x18df9c: ;
    if (stack_chk_guard != v8) goto label_0x18dfe4;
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
    r1 = DYMsg(self, @selector(stopAnimating));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSWaveAvatarHeaderView")), @selector(dealloc));
    return;
}

// [0x18e020..0x18e0f0]
- (void)handlePan:(id)handlePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v3;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYMsg(handlePan, @selector(state));
    if (r2 != 1) goto label_0x18e05c;
    r3 = DYMsg(self, @selector(setIsDragging:), 1);
    r4 = DYMsg(self, @selector(setAngularVelocity:), 1);
    goto label_0x18e0e4;

label_0x18e05c: ;
    r5 = DYMsg(handlePan, @selector(state));
    if (r5 != 2) goto label_0x18e0bc;
    r6 = DYMsg(handlePan, @selector(translationInView:), self);
    r7 = DYMsg(handlePan, @selector(setTranslation:inView:), self, v3);
    r8 = DYMsg(self, @selector(orbitAngle));
    r9 = DYMsg(self, @selector(setOrbitAngle:), self);
    r10 = DYMsg(self, @selector(layoutOrbitNodes));
    goto label_0x18e0e4;
    r11 = DYMsg(handlePan, @selector(velocityInView:), self);
    r12 = DYMsg(self, @selector(setAngularVelocity:), self);
    r13 = DYMsg(self, @selector(setIsDragging:), 0);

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
    r1 = DYMsg(objc_getClass("NSMutableString"), @selector(string));
    r2 = DYMsg(avatars, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xf0), 16);
    if (!r2) goto label_0x18e1c8;

label_0x18e158: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x18e168;
    r3 = DYCallSDK(objc_enumerationMutation, avatars);

label_0x18e168: ;
    r4 = DYMsg(v8[0], @selector(identifier));
    r5 = DYMsg(v8[0], @selector(avatarURL));
    r6 = DYMsg(r1, @selector(appendFormat:), @"%@|%@;");
    if ((0 + 1) < r2) goto label_0x18e15c;
    r7 = DYMsg(avatars, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xf0), 16);
    if (r7) goto label_0x18e158;
    r8 = DYMsg(self, @selector(lastAvatarSignature));
    r9 = DYMsg(r1, @selector(isEqualToString:), r8);
    if (!(r9 & 1)) goto label_0x18e210;
    r10 = DYMsg(self, @selector(nodes));
    r11 = DYMsg(r10, @selector(count));
    if (!r11) goto label_0x18e214;
    goto label_0x18e42c;
    r12 = DYMsg(self, @selector(setLastAvatarSignature:), r1);
    r13 = DYMsg(self, @selector(nodes));
    r14 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r14) goto label_0x18e274;

label_0x18e244: ;
    if ((*DYVal(v8)) == (*((r5 == 0) ? DYVal(@"" ) : DYVal(r5)))) goto label_0x18e254;
    r15 = DYCallSDK(objc_enumerationMutation, r13);

label_0x18e254: ;
    r16 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r14) goto label_0x18e248;
    r17 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r17) goto label_0x18e244;
    r18 = DYMsg(self, @selector(nodes));
    r19 = DYMsg(r18, @selector(removeAllObjects));
    r20 = DYMsg(avatars, @selector(count));
    if (!r20) goto label_0x18e42c;
    r21 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r22 = DYMsg(avatars, @selector(count));

label_0x18e2d0: ;
    if (((((r22 > 6) ? DYVal(r22 ) : DYVal(6)) < 8) ? ((r22 > 6) ? DYVal(r22 ) : DYVal(6)) : 8) == 0) goto label_0x18e300;
    r23 = DYMsg(avatars, @selector(count));
    r24 = DYMsg(avatars, @selector(objectAtIndexedSubscript:), v2);
    r25 = DYMsg(r21, @selector(addObject:), r24);
    goto label_0x18e2d0;

label_0x18e300: ;
    r26 = DYMsg(r21, @selector(count));
    if (0 >= r26) goto label_0x18e420;
    r27 = DYMsg(r21, @selector(objectAtIndexedSubscript:), 0);
    r28 = DYMsg(DYMsg(objc_getClass("TKKSOrbitBubbleNode"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r29 = DYMsg(r28, @selector(setItem:), r27);
    r30 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r31 = DYMsg(r27, @selector(avatarURL));
    r32 = DYMsg(r27, @selector(fallbackImage));
    r33 = DYMsg(r27, @selector(displayName));
    r34 = DYMsg(r28, @selector(avatarView));
    r35 = DYMsg(r30, @selector(loadURL:placeholder:title:intoImageView:), r31, r32, r33, r34);
    r36 = DYMsg(r28, @selector(addTarget:action:forControlEvents:), r33, r32, 64);
    r37 = DYMsg(r33, @selector(addSubview:), r28);
    r38 = DYMsg(r33, @selector(nodes));
    r39 = DYMsg(r38, @selector(addObject:), r28);
    goto label_0x18e318;

label_0x18e420: ;
    r40 = DYMsg(self, @selector(layoutOrbitNodes));
    if (stack_chk_guard != v8) goto label_0x18e448;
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
    r1 = DYMsg(self, @selector(onTapAvatar));
    if (!r1) goto label_0x18e4c4;
    r2 = DYMsg(handleNodeTap, @selector(item));
    if (!r2) goto label_0x18e4c4;
    r3 = DYMsg(self, @selector(onTapAvatar));
    r4 = DYMsg(handleNodeTap, @selector(item));
    r5 = (r3[0x10])(r3, r4, handleNodeTap);

label_0x18e4c4: ;
    return;
}

// [0x18e4d0..0x18e5d0]
- (void)startAnimating {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v2;
    r1 = DYMsg(self, @selector(displayLink));
    if (!r1) goto label_0x18e504;
    return;
    r2 = DYMsg(self, @selector(setLastTimestamp:), v2);
    r3 = DYMsg(objc_getClass("CADisplayLink"), @selector(displayLinkWithTarget:selector:), self, @selector(tick:));
    r4 = DYMsg(self, @selector(setDisplayLink:), r3);
    r5 = hook_or_fn_0x038560(r3, 15, 0, 0);
    if (!r5) goto label_0x18e588;
    r6 = DYCallSDK(CAFrameRateRangeMake, r5, 15, 0, 0);
    r7 = DYMsg(self, @selector(displayLink));
    r8 = DYMsg(r7, @selector(setPreferredFrameRateRange:), 0);

label_0x18e588: ;
    r9 = DYMsg(self, @selector(displayLink));
    r10 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r11 = DYMsg(r9, @selector(addToRunLoop:forMode:), r10, DYVal(NSRunLoopCommonModes));
    return;

label_0x18e504: ;
    return;
}

// [0x18e5d0..0x18e60c]
- (void)stopAnimating {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(displayLink));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setDisplayLink:), 0);
    DYMsg(self, @selector(setLastTimestamp:), 0);
    return;
}

// [0x18e60c..0x18e670]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSWaveAvatarHeaderView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x18e654;
    r3 = DYMsg(self, @selector(isHidden));
    if (!(r3 & 1)) goto label_0x18e660;

label_0x18e654: ;
    r4 = DYMsg(self, @selector(stopAnimating));
    goto label_0x18e668;

label_0x18e660: ;
    r5 = DYMsg(self, @selector(startAnimating));

label_0x18e668: ;
    return;
}

// [0x18e670..0x18e778]
- (void)tick:(id)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v2;
    double d10 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(isHidden));
    if ((r1 & 1)) goto label_0x18e76c;
    r2 = DYMsg(self, @selector(alpha));
    if (tick > 0.01) goto label_0x18e76c;
    r3 = DYMsg(self, @selector(lastTimestamp));
    r4 = DYMsg(tick, @selector(timestamp));
    if (d9 != 0.0) goto label_0x18e6cc;
    r5 = DYMsg(self, @selector(setLastTimestamp:), tick);
    goto label_0x18e76c;

label_0x18e6cc: ;
    r6 = DYMsg(self, @selector(lastTimestamp));
    r7 = DYMsg(tick, @selector(timestamp));
    r8 = DYMsg(self, @selector(setLastTimestamp:), v2);
    r9 = DYMsg(self, @selector(isDragging));
    if ((r9 & 1)) goto label_0x18e76c;
    r10 = DYMsg(self, @selector(angularVelocity));
    r11 = DYMsg(self, @selector(orbitAngle));
    r12 = DYMsg(self, @selector(setOrbitAngle:), v2);
    r13 = DYCallSDK(pow, r12);
    r14 = DYMsg(self, @selector(angularVelocity));
    r15 = DYMsg(self, @selector(setAngularVelocity:), v2);
    r16 = DYMsg(self, @selector(angularVelocity));
    if ((d8 * 0.08) <= d10) goto label_0x18e764;
    r17 = DYMsg(self, @selector(setAngularVelocity:), v2);

label_0x18e764: ;
    r18 = DYMsg(self, @selector(layoutOrbitNodes));

label_0x18e76c: ;
    return;
}

// [0x18e778..0x18e7b4]
- (void)layoutSubviews {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSWaveAvatarHeaderView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(updateOrbitRingPath));
    r3 = DYMsg(self, @selector(layoutOrbitNodes));
    return;
}

// [0x18e7b4..0x18e8d8]
- (void)updateOrbitRingPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYMsg(self, @selector(bounds));
    if (d8 <= 0.0) goto label_0x18e898;
    if (d3 <= 0.0) goto label_0x18e898;
    r3 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPath));

label_0x18e848: ;
    if (0 == 0x49) goto label_0x18e8ac;
    r4 = ___sincos_stret();
    if (!0) goto label_0x18e88c;
    r5 = DYMsg(r3, @selector(addLineToPoint:), v2);
    goto label_0x18e890;

label_0x18e88c: ;
    r6 = DYMsg(v0, @selector(moveToPoint:), v2);

label_0x18e890: ;
    goto label_0x18e848;

label_0x18e898: ;
    return;
    r7 = DYMsg(self, @selector(bounds));
    r8 = DYMsg(self->_orbitRingLayer, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r9 = DYMsg(r3, @selector(CGPath));
    r10 = DYMsg(self->_orbitRingLayer, @selector(setPath:), r9);
    return;

label_0x18e8ac: ;
    return;
}

// [0x18e8d8..0x18eae8]
- (void)layoutOrbitNodes {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x50;
    double d0 = 0.0, d10 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(nodes));
    r4 = DYMsg(r3, @selector(count));
    if (d9 <= 0.0) goto label_0x18eac4;
    if (d10 <= 0.0) goto label_0x18eac4;
    if (!r4) goto label_0x18eac4;

label_0x18e9dc: ;
    if (r4 == 0) goto label_0x18eac4;
    r5 = DYMsg(self, @selector(nodes));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(self, @selector(orbitAngle));
    r8 = ___sincos_stret(r7, 0);
    r9 = DYCallSDK(pow, r8, 0);
    r10 = DYMsg(r6, @selector(setCenter:), 0);
    r11 = DYCallSDK(CGAffineTransformMakeScale, r10, 0);
    r12 = DYMsg(r6, @selector(setTransform:), &local_0x50);
    r13 = DYMsg(r6, @selector(setAlpha:), (d0 + 1));
    r14 = DYMsg(r6, @selector(layer));
    r15 = DYMsg(r14, @selector(setZPosition:), &local_0x50);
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


@end
