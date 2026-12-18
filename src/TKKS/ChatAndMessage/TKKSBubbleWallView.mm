// ============================================================================
//  TKKSBubbleWallView.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSBubbleWallView : UIView
//  Layout    : Binary Class @ 0x882960 | Instance Size: 888 bytes
//  Members   : 24 ivars, 13 properties, 49 methods, 7 helper/hook funcs
//  Class Refs: CADisplayLink, CMMotionManager, NSMutableArray, NSMutableString, NSNotificationCenter, NSRunLoop, NSString, TKKSBackgroundView (+13 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x11c3a0..0x11c414] // Refs: TKKSBackgroundView, TKKSGlassCardView
DYVal hook_or_fn_0x11c3a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0) goto label_0x11c3e4;
    if (!arg1) goto label_0x11c3d0;
    if (arg0 == arg1) goto label_0x11c3e4;
    r1 = DYMsg(arg0, @selector(isDescendantOfView:), arg1);
    if ((r1 & 1)) goto label_0x11c3e4;

label_0x11c3d0: ;
    r2 = DYMsg(objc_getClass("TKKSBackgroundView"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2);
    if (!(r3 & 1)) goto label_0x11c3fc;

label_0x11c3e4: ;
    return arg0;

label_0x11c3fc: ;
    r4 = DYMsg(objc_getClass("TKKSGlassCardView"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0, r4);
    goto label_0x11c3e8;

label_0x11c3e8: ;
    return (DYVal)DYVal();
}

// [0x11c414..0x11c488]
DYVal hook_or_fn_0x11c414(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x11c46c;
    r1 = DYMsg(arg0, @selector(layer));
    r2 = DYMsg(r1, @selector(mask));
    if (!r2) goto label_0x11c474;
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectIsEmpty, r3, arg1, arg2, arg3);
    goto label_0x11c478;

label_0x11c46c: ;
    goto label_0x11c47c;

label_0x11c474: ;

label_0x11c47c: ;
    return 0;

label_0x11c478: ;
    return (DYVal)DYVal();
}

// [0x11c488..0x11c5a0]
DYVal hook_or_fn_0x11c488(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg0, @selector(length));
    if (!r1) goto label_0x11c55c;
    r2 = DYMsg(arg0, @selector(hasPrefix:), @"AWE");
    if ((r2 & 1)) goto label_0x11c4f8;
    r3 = DYMsg(arg0, @selector(hasPrefix:), @"IES");
    if ((r3 & 1)) goto label_0x11c4f8;
    r4 = DYMsg(arg0, @selector(hasPrefix:), @"TT");
    if ((r4 & 1)) goto label_0x11c4f8;
    r5 = DYMsg(arg0, @selector(hasPrefix:), @"BD");
    if ((r5 & 1)) goto label_0x11c4f8;
    r6 = DYMsg(arg0, @selector(hasPrefix:), @"DUX");
    if (!r6) goto label_0x11c55c;

label_0x11c4f8: ;
    if (g_data_0x88d1e0 != -1) goto label_0x11c584;
    r7 = DYMsg(g_data_0x88d1d8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x11c568;

label_0x11c528: ;
    if ((*DYVal(v8)) == g_data_0x88d000) goto label_0x11c538;
    r8 = DYCallSDK(objc_enumerationMutation, g_data_0x88d1d8);
    r9 = DYMsg(arg0, @selector(containsString:), (*DYVal(v8))[0]);
    if ((r9 & 1)) goto label_0x11c564;
    if ((0 + 1) < r7) goto label_0x11c52c;
    r10 = DYMsg(g_data_0x88d1d8, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x11c528;
    goto label_0x11c568;

label_0x11c55c: ;
    goto label_0x11c56c;

label_0x11c564: ;
    if (stack_chk_guard != v8) goto label_0x11c59c;
    return 1;

label_0x11c584: ;
    r11 = DYCallSDK(dispatch_once, 0x88d1e0, __global_block_0x11c858);
    goto label_0x11c508;

label_0x11c59c: ;

label_0x11c508: ;
label_0x11c52c: ;
label_0x11c538: ;
label_0x11c568: ;
label_0x11c56c: ;
    return (DYVal)DYVal();
}

// [0x11c5a0..0x11c710] // Refs: UIImage, UIImageView, UIScreen
DYVal hook_or_fn_0x11c5a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v4;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("UIImageView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x11c658;
    r3 = DYMsg(arg0, @selector(image));
    if (!r3) goto label_0x11c654;
    r4 = DYMsg(r3, @selector(size));
    r5 = DYMsg(r3, @selector(scale));
    r6 = DYMsg(r3, @selector(size));
    r7 = DYMsg(r3, @selector(scale));
    r8 = DYMsg(r3, @selector(CGImage));
    if (!r8) goto label_0x11c634;
    r9 = DYMsg(r3, @selector(CGImage));
    r10 = DYCallSDK(CGImageGetWidth, r9, r1, arg2, arg3);
    r11 = DYMsg(r3, @selector(CGImage));
    r12 = DYCallSDK(CGImageGetHeight, r11, r1, arg2, arg3);
    if ((d8 * d0) < 64) goto label_0x11c654;
    r13 = hook_or_fn_0x11c710(r3, r1, arg2, arg3);
    if ((r13 & 1)) goto label_0x11c700;

label_0x11c658: ;
    r14 = DYMsg(arg0, @selector(layer));
    r15 = DYMsg(r14, @selector(contents));
    if (!r15) goto label_0x11c6f8;
    r16 = DYCallSDK(CFGetTypeID, r15);
    r17 = DYCallSDK(CGImageGetTypeID, r16);
    if (r16 != r17) goto label_0x11c6f8;
    r18 = DYCallSDK(CGImageGetWidth, r15);
    if (r18 < 64) goto label_0x11c6f8;
    r19 = DYCallSDK(CGImageGetHeight, r15);
    if (r19 < 64) goto label_0x11c6f8;
    r20 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r21 = DYMsg(r20, @selector(scale));
    r22 = DYMsg(objc_getClass("UIImage"), @selector(imageWithCGImage:scale:orientation:), r15, 0, v4);
    r23 = hook_or_fn_0x11c710(r22, r15, 0);
    if ((r23 & 1)) goto label_0x11c6fc;

label_0x11c6f8: ;
    return 0;

label_0x11c634: ;
label_0x11c654: ;
label_0x11c6fc: ;
label_0x11c700: ;
    return (DYVal)DYVal();
}

// [0x11c710..0x11c858]
DYVal hook_or_fn_0x11c710(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    DYVal stack_chk_guard, v8, v9;
    double d0 = 0.0;
    if (!arg0) goto label_0x11c818;
    r1 = DYMsg(arg0, @selector(CGImage));
    if (!r1) goto label_0x11c818;
    r2 = DYMsg(arg0, @selector(CGImage));
    r3 = DYCallSDK(CGImageGetAlphaInfo, r2, arg1, arg2, arg3);
    if (r3 > 6) goto label_0x11c768;
    if (r3 != 6) goto label_0x11c81c;

label_0x11c768: ;
    r4 = DYCallSDK(bzero, &local_0x8, 576);
    r5 = DYCallSDK(CGColorSpaceCreateDeviceRGB, r4, 576);
    r6 = DYCallSDK(CGBitmapContextCreate, &local_0x8, 12, 12, 8);
    if (!r6) goto label_0x11c7bc;
    r7 = DYCallSDK(CGContextSetInterpolationQuality, r6, 2, 12, 8);
    r8 = DYCallSDK(CGContextDrawImage, r6, r2, 12, 8);
    r9 = DYCallSDK(CGContextRelease, r6, r2, 12, 8);
    r10 = DYCallSDK(CGColorSpaceRelease, r5, r2, 12, 8);

label_0x11c7d4: ;
    if (v9 == 0x243) goto label_0x11c7fc;
    goto label_0x11c7d4;

label_0x11c7fc: ;
    if ((d0 / 144) >= 0.55) goto label_0x11c838;

label_0x11c818: ;
    if (stack_chk_guard != v8) goto label_0x11c854;
    return 0;

label_0x11c838: ;
    goto label_0x11c81c;

label_0x11c854: ;

label_0x11c7bc: ;
label_0x11c81c: ;
    return (DYVal)DYVal();
}

// [0x11c858..0x11c870] // GlobalBlock struct @ 0x73e050
DYVal __global_block_invoke_0x11c858(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88d1d8 = @[@"Player", @"Video", @"Feed", @"Cover", @"Banner", @"Avatar", @"Launch", @"Splash", @"Guide", @"Sticker", @"Effect", @"Snapshot", /* +6 more */];
    return g_data_0x88d1d8;
}

// [0x11e718..0x11e7dc]
DYVal hook_or_fn_0x11e718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v0;

label_0x11e740: ;
    if (0 == 9) goto label_0x11e7d4;
    r1 = DYMsg(arg0[0x20], @selector(containers));
    r2 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r3 = DYMsg(r2, @selector(setCenter:), 0);
    r4 = DYMsg(arg0[0x20], @selector(avatarViews));
    r5 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(setTransform:), &local_0x0);
    goto label_0x11e740;

label_0x11e7d4: ;
    return v0;
}

#pragma mark - @implementation TKKSBubbleWallView

@implementation TKKSBubbleWallView

// [0x11c870..0x11c988]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSBubbleWallView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x11c97c;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 9);
    ((TKKSBubbleWallView *)(id)DYVal(r1))->_containers = r2;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), 9);
    ((TKKSBubbleWallView *)(id)DYVal(r1))->_avatarViews = r3;
    ((TKKSBubbleWallView *)(id)DYVal(r1))->_items = NSArray0__struct;
    ((TKKSBubbleWallView *)(id)DYVal(r1))->_hostScreenActive = 1;
    r4 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r5 = DYMsg(r4, @selector(applicationState));
    ((TKKSBubbleWallView *)(id)DYVal(r1))->_appForegroundActive = (r5 != 2);
    r6 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r7 = DYMsg(r6, @selector(bubbleWallGravityEnabled));
    ((TKKSBubbleWallView *)(id)DYVal(r1))->_physicsEnabled = r7;
    ((TKKSBubbleWallView *)(id)DYVal(r1))->_smoothGx = 0;
    ((TKKSBubbleWallView *)(id)DYVal(r1))->_smoothGy = (0 | (0x3feb << 48));
    ((TKKSBubbleWallView *)(id)DYVal(r1))->_lastSettledGx = 0;
    ((TKKSBubbleWallView *)(id)DYVal(r1))->_lastSettledGy = (0 | (0x3feb << 48));
    r8 = DYMsg(r1, @selector(setupBubbles));
    r9 = DYMsg(r1, @selector(registerAppLifecycleObservers));

label_0x11c97c: ;
    return r1;
}

// [0x11c988..0x11c9dc]
- (void)dealloc {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self, @selector(stopPhysicsLoop));
    r4 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSBubbleWallView")), @selector(dealloc));
    return;
}

// [0x11c9dc..0x11ca44]
- (void)registerAppLifecycleObservers {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(addObserver:selector:name:object:), self, @selector(handleAppDidBecomeActive), DYVal(UIApplicationDidBecomeActiveNotification), 0);
    r3 = DYMsg(r1, @selector(addObserver:selector:name:object:), self, @selector(handleAppWillResignActive), DYVal(UIApplicationWillResignActiveNotification), 0);
    r4 = DYMsg(r1, @selector(addObserver:selector:name:object:), self, @selector(handleAppWillResignActive), DYVal(UIApplicationDidEnterBackgroundNotification), 0);
    return;
}

// [0x11ca44..0x11ca58]
- (void)handleAppDidBecomeActive {
    self->_appForegroundActive = 1;
    DYMsg(self, @selector(syncMotionLoopState));
    return;
}

// [0x11ca58..0x11ca68]
- (void)handleAppWillResignActive {
    self->_appForegroundActive = 0;
    DYMsg(self, @selector(stopPhysicsLoop));
    return;
}

// [0x11ca68..0x11cdd4]
- (void)setupBubbles {
    DYVal r1, r2, r3, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    double ftmp4 = 0.0;
    DYVal v2, v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(self, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(self, @selector(setClipsToBounds:), 0);

label_0x11cb38: ;
    if (0 == 9) goto label_0x11cdcc;
    ftmp4 = ((DYVal(0x5c2440)[0] * 0.5) * (((DYVal(0x5c2440)[0] * 0.5) * (DYVal(0x5c2440)[0] * 0.5)) / d1));
    r5 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r7 = DYMsg(r6, @selector(CGColor));
    r8 = DYMsg(r5, @selector(layer));
    r9 = DYMsg(r8, @selector(setShadowColor:), r7);
    r10 = DYMsg(r5, @selector(layer));
    r11 = DYMsg(r10, @selector(setShadowOpacity:), r7);
    r12 = DYMsg(r5, @selector(layer));
    r13 = DYMsg(r12, @selector(setShadowRadius:), r7);
    r14 = DYMsg(r5, @selector(layer));
    r15 = DYMsg(r14, @selector(setShadowOffset:), r7);
    r16 = DYMsg(r5, @selector(bounds));
    r17 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithOvalInRect:), r7);
    r18 = DYMsg(r17, @selector(CGPath));
    r19 = DYMsg(r5, @selector(layer));
    r20 = DYMsg(r19, @selector(setShadowPath:), r18);
    r21 = DYMsg(r5, @selector(bounds));
    r22 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(7, 0.0, d2, 1));
    r23 = DYMsg(r22, @selector(setContentMode:), 2);
    r24 = DYMsg(r22, @selector(setClipsToBounds:), 1);
    r25 = DYMsg(r22, @selector(layer));
    r26 = DYMsg(r25, @selector(setCornerRadius:), 7);
    r27 = DYMsg(r22, @selector(layer));
    r28 = DYMsg(r27, @selector(setBorderWidth:), 2);
    r29 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 1, v3, v4, v5);
    r30 = DYMsg(r29, @selector(CGColor));
    r31 = DYMsg(r22, @selector(layer));
    r32 = DYMsg(r31, @selector(setBorderColor:), r30);
    r33 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r30, v3);
    r34 = DYMsg(r22, @selector(setBackgroundColor:), r33);
    r35 = DYMsg(r22, @selector(setUserInteractionEnabled:), 1);
    r36 = DYMsg(r22, @selector(setTag:), 0);
    r37 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleTap:));
    r38 = DYMsg(r22, @selector(addGestureRecognizer:), r37);
    r39 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleLongPress:));
    r40 = DYMsg(r22, @selector(addGestureRecognizer:), r39);
    r41 = DYMsg(r5, @selector(addSubview:), r22);
    r42 = DYMsg(self, @selector(addSubview:), r5);
    r43 = DYMsg(self->_containers, @selector(addObject:), r5);
    r44 = DYMsg(self->_avatarViews, @selector(addObject:), r22);
    goto label_0x11cb38;

label_0x11cdcc: ;
    return;
}

// [0x11cdd4..0x11cf94]
- (void)handleTap:(id)handleTap {
    DYVal r1, r2, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x28;
    double ftmp3 = 0.0;
    DYVal v4;
    r1 = DYMsg(handleTap, @selector(view));
    r2 = DYMsg(r1, @selector(tag));
    if (r2 > 8) goto label_0x11cefc;
    if (self->_physicsEnabled != 1) goto label_0x11ce68;
    *(&(self->_bodies) + 0x18) = (&(self->_bodies)[0x18] + -145);
    ftmp3 = (DYVal(0x610d20)[((self->_physicsEnabled == 1) ? DYVal(8 ) : DYVal(0))] + &(self->_bodies)[0x48]);
    *(&(self->_bodies) + 0x48) = ftmp3;
    r4 = DYMsg(self, @selector(setDisplayLinkHighRate:), 1);

label_0x11ce68: ;
    r5 = DYMsg(self, @selector(containers));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r2);
    r7 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:completion:), &local_0x28, &local_0x0, v4);
    goto label_0x11cf00;

label_0x11cefc: ;
    if (((r2 >> 63) & 1)) goto label_0x11cf8c;

label_0x11cf00: ;
    r8 = DYMsg(self, @selector(items));
    r9 = DYMsg(r8, @selector(count));
    if (r2 >= r9) goto label_0x11cf44;
    r10 = DYMsg(self, @selector(items));
    r11 = DYMsg(r10, @selector(objectAtIndexedSubscript:), r2);
    goto label_0x11cf48;

label_0x11cf44: ;

label_0x11cf4c: ;
    r12 = DYMsg(self, @selector(onTapBubbleItem));
    if (!r12) goto label_0x11cf80;
    r13 = DYMsg(self, @selector(onTapBubbleItem));
    (r13[0x10])(r13, 0, r2);
    return;
    return;

label_0x11cf8c: ;
    goto label_0x11cf4c;

label_0x11cf48: ;
label_0x11cf80: ;
    return;
}

// [0x11cf94..0x11d00c]
- (void)handleLongPress:(id)handleLongPress {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(handleLongPress, @selector(state));
    if (r1 != 1) goto label_0x11d000;
    r2 = DYMsg(self, @selector(onLongPressBubbleIndex));
    if (!r2) goto label_0x11d000;
    r3 = DYMsg(self, @selector(onLongPressBubbleIndex));
    r4 = DYMsg(handleLongPress, @selector(view));
    r5 = DYMsg(r4, @selector(tag));
    (r3[0x10])(r3, r5, handleLongPress);
    return;

label_0x11d000: ;
    return;
}

// [0x11d00c..0x11d400]
- (void)updateWithAvatars:(id)avatars {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal v0, v2, v3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(cardInstanceId));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x11d0a4;
    r4 = DYMsg(self, @selector(cardInstanceId));
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@_bubble_");
    goto label_0x11d0b0;

label_0x11d0a4: ;
    r6 = DYMsg(r4, @selector(count));
    r7 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithFormat:), @"%lu:");

label_0x11d0f8: ;
    if (0 == 9) goto label_0x11d1f8;
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%ld");
    r9 = DYMsg(r1, @selector(namedImageForKey:), r8);
    if (!r9) goto label_0x11d148;

label_0x11d140: ;
    r10 = DYMsg(v0, @selector(appendFormat:), v2);
    goto label_0x11d1d4;
    r11 = DYMsg(r4, @selector(count));
    if (!r11) goto label_0x11d1e4;
    r12 = DYMsg(r4, @selector(count));
    r13 = DYMsg(r4, @selector(objectAtIndexedSubscript:), v2);
    r14 = DYMsg(r13, @selector(identifier));
    r15 = DYMsg(r13, @selector(avatarURL));
    r16 = DYMsg(r15, @selector(appendFormat:), @"%@|%@;");
    goto label_0x11d0f8;

label_0x11d1e4: ;
    goto label_0x11d140;

label_0x11d1f8: ;
    r17 = DYMsg((0 + 1), @selector(setItems:), ((r14 == 0) ? DYVal(@"" ) : DYVal(r14)));
    r18 = DYMsg((0 + 1), @selector(appliedSignature));
    if (!r18) goto label_0x11d260;
    r19 = DYMsg((0 + 1), @selector(appliedSignature));
    r20 = DYMsg(r19, @selector(isEqualToString:), ((r14 == 0) ? DYVal(@"" ) : DYVal(r14)));
    if (!(r20 & 1)) goto label_0x11d260;
    return;

label_0x11d260: ;
    r21 = DYMsg((0 + 1), @selector(setAppliedSignature:), v2);

label_0x11d278: ;
    if (0 == 9) goto label_0x11d244;
    r22 = DYMsg((0 + 1), @selector(avatarViews));
    r23 = DYMsg(r22, @selector(objectAtIndexedSubscript:), 0);
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%ld");
    r25 = DYMsg(r13, @selector(namedImageForKey:), r24);
    if (!r25) goto label_0x11d2e4;
    r26 = DYMsg(r23, @selector(setImage:), r25);
    goto label_0x11d3ec;

label_0x11d2e4: ;
    r27 = DYMsg((0 + 1), @selector(items));
    r28 = DYMsg(r27, @selector(count));
    if (!r28) goto label_0x11d3b4;
    r29 = DYMsg((0 + 1), @selector(items));
    r30 = DYMsg((0 + 1), @selector(items));
    r31 = DYMsg(r30, @selector(count));
    r32 = DYMsg(r29, @selector(objectAtIndexedSubscript:), v2);
    r33 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(shared));
    r34 = DYMsg(r32, @selector(avatarURL));
    r35 = DYMsg(r32, @selector(fallbackImage));
    r36 = DYMsg(r32, @selector(displayName));
    r37 = DYMsg(r33, @selector(loadURL:placeholder:title:intoImageView:), r34, r35, r36, r23);
    goto label_0x11d3e0;

label_0x11d3b4: ;
    r38 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(pastelArtworkForIndex:size:), 0, v3);
    r39 = DYMsg(r23, @selector(setImage:), r38);

label_0x11d3e0: ;
    goto label_0x11d278;

label_0x11d0b0: ;
label_0x11d148: ;
label_0x11d1d4: ;
label_0x11d244: ;
label_0x11d3ec: ;
    return;
}

// [0x11d400..0x11d4f0]
- (void)computeStaticCentersForWidth:(double)computeStaticCentersForWidth height:(double)height outCenters:(CGPoint *)outCenters {
    DYVal v9;

label_0x11d44c: ;
    if (v9 == 32) goto label_0x11d474;
    goto label_0x11d44c;

label_0x11d474: ;

label_0x11d4c0: ;
    if (v9 == 40) goto label_0x11d4ec;
    goto label_0x11d4c0;

label_0x11d4ec: ;
    return;
}

// [0x11d4f0..0x11d608]
- (void)applyStaticLayoutAnimated:(BOOL)applyStaticLayoutAnimated {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x28;
    DYVal stack_chk_guard, v3, v4, v5, v6, v7, v8;
    double d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYMsg(self, @selector(bounds));
    if (d8 <= 0.0) goto label_0x11d5e8;
    if (d3 <= 0.0) goto label_0x11d5e8;
    r3 = DYMsg(self, @selector(computeStaticCentersForWidth:height:outCenters:), &local_0x28, v3, v4);

label_0x11d554: ;
    if (v8 == 0x90) goto label_0x11d578;
    goto label_0x11d554;

label_0x11d578: ;
    self->_bodiesInitialized = 1;
    if (!(applyStaticLayoutAnimated & 1)) goto label_0x11d5e0;
    r4 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x0, 0, v5, v6, v7, 0x5c0000);
    goto label_0x11d5e4;
    (DYVal(&local_0x0[0x10]))(&local_0x0, 2, &local_0x0);
    return;
    if (stack_chk_guard != &local_0x0[0x10]) goto label_0x11d604;
    return;

label_0x11d604: ;

label_0x11d5e0: ;
label_0x11d5e4: ;
label_0x11d5e8: ;
    return;
}

// [0x11d608..0x11d788]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v10, v8, w9;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSBubbleWallView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(bounds));
    if (d2 <= 0.0) goto label_0x11d780;
    if (d3 <= 0.0) goto label_0x11d780;
    if (d1 <= 1) goto label_0x11d678;
    goto label_0x11d688;

label_0x11d678: ;

label_0x11d688: ;
    self[v8] = d2;
    self[v10] = d3;
    if (!(self->_physicsEnabled & 1)) goto label_0x11d760;
    if (!(self->_bodiesInitialized & 1)) goto label_0x11d774;
    if (!w9) goto label_0x11d780;

label_0x11d6e4: ;
    if (0 == 9) goto label_0x11d780;
    r4 = DYMsg(self, @selector(containers));
    r5 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r6 = DYMsg(r5, @selector(setCenter:), 0);
    goto label_0x11d6e4;

label_0x11d760: ;
    if (!(v8 & 1)) goto label_0x11d780;
    r7 = DYMsg(self, @selector(applyStaticLayoutAnimated:), 0);
    goto label_0x11d780;
    r8 = DYMsg(self, @selector(applyStaticLayoutAnimated:), 0);
    r9 = DYMsg(self, @selector(syncMotionLoopState));

label_0x11d780: ;
    return;

label_0x11d774: ;
    return;
}

// [0x11d788..0x11d7bc]
- (void)didMoveToWindow {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSBubbleWallView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(syncMotionLoopState));
    return;
}

// [0x11d7bc..0x11d808]
- (void)setHidden:(BOOL)hidden {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(isHidden));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSBubbleWallView")), @selector(setHidden:), hidden);
    if (hidden == r1) goto label_0x11d800;
    r3 = DYMsg(self, @selector(syncMotionLoopState));

label_0x11d800: ;
    return;
}

// [0x11d808..0x11d818]
- (void)setMotionActive:(BOOL)motionActive {
    self->_hostScreenActive = motionActive;
    DYMsg(self, @selector(syncMotionLoopState));
    return;
}

// [0x11d818..0x11d8ac]
- (void)reloadPhysicsConfig {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(bubbleWallGravityEnabled));
    self->_physicsEnabled = r2;
    if (!(r2 & 1)) goto label_0x11d884;
    r3 = DYMsg(self, @selector(syncMotionLoopState));
    if (self->_physicsEnabled == r2) goto label_0x11d890;
    DYMsg(self, @selector(setDisplayLinkHighRate:), 1);
    return;

label_0x11d884: ;
    r4 = DYMsg(v0, @selector(stopPhysicsLoop));
    if (self->_physicsEnabled != r2) goto label_0x11d898;

label_0x11d890: ;
    return;
    DYMsg(self, @selector(applyStaticLayoutAnimated:), 1);
    return;

label_0x11d898: ;
    return;
}

// [0x11d8ac..0x11d944]
- (BOOL)shouldRunPhysics {
    DYVal r1, r2, r3;
    if (self->_physicsEnabled != 1) goto label_0x11d8fc;
    if (self->_hostScreenActive != 1) goto label_0x11d8fc;
    if (self->_appForegroundActive != 1) goto label_0x11d8fc;
    r1 = DYMsg(self, @selector(isHidden));
    if (!(r1 & 1)) goto label_0x11d90c;

label_0x11d8fc: ;

label_0x11d900: ;
    return 0;

label_0x11d90c: ;
    r2 = DYMsg(0, @selector(window));
    if (!r2) goto label_0x11d938;
    r3 = DYMsg(0, @selector(bounds));
    goto label_0x11d93c;

label_0x11d938: ;
    goto label_0x11d900;

label_0x11d93c: ;
    return (BOOL)DYVal();
}

// [0x11d944..0x11d97c]
- (void)syncMotionLoopState {
    DYVal r1;
    r1 = DYMsg(self, @selector(shouldRunPhysics));
    if (!r1) goto label_0x11d96c;
    DYMsg(self, @selector(startPhysicsLoop));
    return;

label_0x11d96c: ;
    DYMsg(self, @selector(stopPhysicsLoop));
    return;
}

// [0x11d97c..0x11da20]
- (void)setDisplayLinkHighRate:(BOOL)displayLinkHighRate {
    DYVal r1, r2;
    DYVal v2, v8, w9;
    if (!self->_displayLink) goto label_0x11d9b4;
    if (displayLinkHighRate == self->_isRestingLowRate) goto label_0x11d9bc;

label_0x11d9b4: ;
    return;

label_0x11d9bc: ;
    self[v8] = w9;
    r1 = hook_or_fn_0x038560(15, 0, 0);
    if (!r1) goto label_0x11d9d8;
    if (!displayLinkHighRate) goto label_0x11d9fc;
    goto label_0x11da08;

label_0x11d9d8: ;
    DYMsg(self->_displayLink, @selector(setPreferredFramesPerSecond:), ((displayLinkHighRate != 0) ? DYVal(60 ) : DYVal(20)));
    return;

label_0x11d9fc: ;

label_0x11da08: ;
    r2 = DYCallSDK(CAFrameRateRangeMake);
    DYMsg(self->_displayLink, @selector(setPreferredFrameRateRange:), v2);
    return;
}

// [0x11da20..0x11db48]
- (void)startPhysicsLoop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v0, v2;
    double d0 = 0.0;
    if (self->_motionManager) goto label_0x11da64;
    r1 = DYMsg(DYMsg(objc_getClass("CMMotionManager"), @selector(alloc)), @selector(init));
    self->_motionManager = r1;
    r2 = DYMsg(self->_motionManager, @selector(setDeviceMotionUpdateInterval:), v2);

label_0x11da64: ;
    r3 = DYMsg(v0, @selector(isDeviceMotionAvailable));
    if (!r3) goto label_0x11da80;
    r4 = DYMsg(self->_motionManager, @selector(isDeviceMotionActive));
    if ((r4 & 1)) goto label_0x11da80;
    r5 = DYMsg(self->_motionManager, @selector(startDeviceMotionUpdates));

label_0x11da80: ;
    if (self->_impactGen) goto label_0x11daa4;
    r6 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    self->_impactGen = r6;

label_0x11daa4: ;
    if (!self->_displayLink) goto label_0x11dabc;
    return;

label_0x11dabc: ;
    r7 = DYCallSDK(CACurrentMediaTime);
    self->_lastStepTime = d0;
    self->_isRestingLowRate = 0;
    r8 = DYMsg(objc_getClass("CADisplayLink"), @selector(displayLinkWithTarget:selector:), self, @selector(stepPhysics:));
    self->_displayLink = r8;
    r9 = hook_or_fn_0x038560(self->_displayLink, 15, 0, 0);
    if (!r9) goto label_0x11db14;
    r10 = DYCallSDK(CAFrameRateRangeMake, r9, 15, 0, 0);
    r11 = DYMsg(self->_displayLink, @selector(setPreferredFrameRateRange:), 0);

label_0x11db14: ;
    r12 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r13 = DYMsg(self->_displayLink, @selector(addToRunLoop:forMode:), r12, DYVal(NSRunLoopCommonModes));
    return;
}

// [0x11db48..0x11dba4]
- (void)stopPhysicsLoop {
    DYVal r1, r2, r3;
    if (!self->_displayLink) goto label_0x11db70;
    r1 = DYMsg(self->_displayLink, @selector(invalidate));
    self->_displayLink = 0;

label_0x11db70: ;
    if (!self->_motionManager) goto label_0x11db90;
    r2 = DYMsg(self->_motionManager, @selector(isDeviceMotionActive));
    if (!r2) goto label_0x11db90;
    r3 = DYMsg(self->_motionManager, @selector(stopDeviceMotionUpdates));

label_0x11db90: ;
    self->_isRestingLowRate = 0;
    return;
}

// [0x11dba4..0x11e4f0]
- (void)stepPhysics:(id)stepPhysics {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r18, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0xc0;
    double ftmp17 = 0.0, ftmp19 = 0.0, ftmp20 = 0.0, ftmp21 = 0.0, ftmp22 = 0.0;
    DYVal v2, v22, v27, v30, v8, v9;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d4 = 0.0, d5 = 0.0, d7 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(shouldRunPhysics));
    if (!(r1 & 1)) goto label_0x11dca8;
    r2 = DYCallSDK(CACurrentMediaTime, r1, v30, stepPhysics);
    self->_lastStepTime = stepPhysics;
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYMsg(self->_motionManager, @selector(deviceMotion));
    if (!r5) goto label_0x11dcb4;
    r6 = DYMsg(r5, @selector(gravity));
    r7 = DYMsg(r5, @selector(gravity));
    r8 = DYMsg(r5, @selector(userAcceleration));
    r9 = DYMsg(r5, @selector(userAcceleration));
    r10 = DYCallSDK(hypot, r9, v30, stepPhysics);
    goto label_0x11dcc8;

label_0x11dca8: ;
    r11 = DYMsg(self, @selector(stopPhysicsLoop));
    goto label_0x11e4e4;

label_0x11dcb4: ;

label_0x11dcc8: ;
    self->_smoothGx = self->_smoothGx;
    self->_smoothGy = (d13 - self->_smoothGy);
    r12 = DYCallSDK(hypot);
    if (self->_isRestingLowRate != 1) goto label_0x11dd54;
    if ((self->_smoothGx - self[v22]) == 0.035) goto label_0x11e4e0;

label_0x11dd54: ;
    if (!((d0 >= v8[0xc68]) & 1)) goto label_0x11dd84;
    r13 = DYMsg(self, @selector(setDisplayLinkHighRate:), 1);

label_0x11dd84: ;
    r14 = DYCallSDK(exp);
    r15 = DYCallSDK(exp, r14);

label_0x11de28: ;
    if (0 == 2) goto label_0x11e36c;
    if (!9) goto label_0x11defc;

label_0x11de3c: ;
    *(&(self->_bodies) + 0x10) = self[v8];
    *(&(self->_bodies) + 0x48) = (1020 * &(self->_bodies)[0x48]);
    r16 = DYCallSDK(hypot);
    if (&(self->_bodies)[0x48] <= 1350) goto label_0x11debc;

label_0x11debc: ;
    if (d0 <= 28) goto label_0x11dee0;
    *(&(self->_bodies) + 0x48) = 28;

label_0x11dee0: ;
    if ((9 - 1)) goto label_0x11de3c;

label_0x11defc: ;

label_0x11df04: ;
    if (0 == 3) goto label_0x11e340;

label_0x11df14: ;
    if (v8 == 9) goto label_0x11e134;

label_0x11df38: ;
    if ((v8 + 1) == 9) goto label_0x11e128;
    ftmp17 = (((&(self->_bodies)[0x20] + v27[0x20]) + d15) * ((&(self->_bodies)[0x20] + v27[0x20]) + d15));
    if (((d1 - d8) * (d1 - d8)) >= ftmp17) goto label_0x11e11c;
    if (d9 <= 0.0001) goto label_0x11df90;
    goto label_0x11dfb0;

label_0x11df90: ;
    r18 = ___sincos_stret();

label_0x11dfb0: ;
    ftmp19 = (v27[0x30] * ((((d14 - d9) + -0.15) * 0.85) / (&(self->_bodies)[0x30] + v27[0x30])));
    if (0) goto label_0x11e11c;
    if ((d7 - 0.85) <= 0.0) goto label_0x11e11c;
    ftmp20 = ((((d7 - 0.85) * -1.44) / (&(self->_bodies)[0x30] + v27[0x30])) * &(self->_bodies)[0x30]);
    ftmp21 = (v27[0x30] * (((d7 - 0.85) * -1.44) / (&(self->_bodies)[0x30] + v27[0x30])));
    ftmp22 = (((d1 * (ftmp21 - -1)) - (d12 * v27[0x48])) / (&(self->_bodies)[0x30] + v27[0x30]));
    *(&(self->_bodies) + 0x48) = d0;
    *(v27 + 0x48) = v27[0x48];

label_0x11e11c: ;
    goto label_0x11df38;

label_0x11e128: ;
    goto label_0x11df14;

label_0x11e134: ;
    if (!9) goto label_0x11e338;

label_0x11e168: ;
    if ((0.0 - d0) >= (d0 + 6)) goto label_0x11e1a8;
    goto label_0x11e208;

label_0x11e1a8: ;
    if (d5 <= 0.0) goto label_0x11e1e0;

label_0x11e1e0: ;
    *v8 = ((d5 / d0) - (*DYVal(v8)));

label_0x11e208: ;
    if (d4 > d3) goto label_0x11e260;
    if (d3 <= 0.0) goto label_0x11e234;

label_0x11e234: ;
    *v8 = ((d4 / d0) - (*DYVal(v8)));

label_0x11e260: ;
    if (d3 <= d2) goto label_0x11e274;
    goto label_0x11e2c0;

label_0x11e274: ;
    if (d3 <= 0.0) goto label_0x11e298;

label_0x11e298: ;
    *v8 = ((d3 / d0) - (*DYVal(v8)));

label_0x11e2c0: ;
    if (d2 < d1) goto label_0x11e32c;
    if (d1 <= 0.0) goto label_0x11e300;

label_0x11e300: ;
    *v8 = ((d2 / d0) - (*DYVal(v8)));

label_0x11e32c: ;
    if ((v9 - 1)) goto label_0x11e168;

label_0x11e338: ;
    goto label_0x11df04;

label_0x11e340: ;
    if (!9) goto label_0x11e364;

label_0x11e34c: ;
    if ((v8 - 1)) goto label_0x11e34c;

label_0x11e364: ;
    goto label_0x11de28;

label_0x11e36c: ;
    if (d1 <= 420) goto label_0x11e3c4;
    if ((d1 - (0 + 1)->_lastHapticTime) <= 0.28) goto label_0x11e3c4;
    (0 + 1)->_lastHapticTime = (d1 - (0 + 1)->_lastHapticTime);
    r23 = DYMsg((0 + 1)->_impactGen, @selector(impactOccurredWithIntensity:), v2);

label_0x11e3c4: ;

label_0x11e3dc: ;
    if (0 == 9) goto label_0x11e4a0;
    r24 = DYCallSDK(hypot);
    r25 = DYMsg((0 + 1), @selector(containers));
    r26 = DYMsg(r25, @selector(objectAtIndexedSubscript:), 0);
    r27 = DYMsg(r26, @selector(setCenter:), 0);
    r28 = DYCallSDK(CGAffineTransformMakeRotation, r27, 0);
    r29 = DYMsg((0 + 1), @selector(avatarViews));
    r30 = DYMsg(r29, @selector(objectAtIndexedSubscript:), 0);
    r31 = DYMsg(r30, @selector(setTransform:), &local_0xc0);
    goto label_0x11e3dc;

label_0x11e4a0: ;
    if ((((d9 > 0.08) ? (d8 <= 2.5) : (0 + 1)) & 1)) goto label_0x11e4e0;
    r30[&(self->_bodies)] = r30[0x5c0000];
    r30[((v8 + 1) + 1)] = r30[((d9 > 0.08) ? (d8 <= 2.5) : (0 + 1))];
    r32 = DYMsg(r30, @selector(setDisplayLinkHighRate:), 0);
    return;

label_0x11e4e0: ;
label_0x11e4e4: ;
    return;
}

// [0x11e4f0..0x11e4fc]
- (id)cardInstanceId {
    return self->_cardInstanceId;
}

// [0x11e4fc..0x11e508]
- (void)setCardInstanceId:(id)cardInstanceId {
    self->_cardInstanceId = cardInstanceId;
    return;
}

// [0x11e508..0x11e514]
- (id /* block */)onTapBubbleItem {
    return self->_onTapBubbleItem;
}

// [0x11e514..0x11e520]
- (void)setOnTapBubbleItem:(id /* block */)onTapBubbleItem {
    self->_onTapBubbleItem = onTapBubbleItem;
    return;
}

// [0x11e520..0x11e52c]
- (id /* block */)onLongPressBubbleIndex {
    return self->_onLongPressBubbleIndex;
}

// [0x11e52c..0x11e538]
- (void)setOnLongPressBubbleIndex:(id /* block */)onLongPressBubbleIndex {
    self->_onLongPressBubbleIndex = onLongPressBubbleIndex;
    return;
}

// [0x11e538..0x11e544]
- (id)containers {
    return self->_containers;
}

// [0x11e544..0x11e570]
- (void)setContainers:(id)containers {
    self->_containers = containers;
    return;
}

// [0x11e570..0x11e57c]
- (id)avatarViews {
    return self->_avatarViews;
}

// [0x11e57c..0x11e5a8]
- (void)setAvatarViews:(id)avatarViews {
    self->_avatarViews = avatarViews;
    return;
}

// [0x11e5a8..0x11e5b4]
- (id)items {
    return self->_items;
}

// [0x11e5b4..0x11e5c0]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}

// [0x11e5c0..0x11e5cc]
- (id)appliedSignature {
    return self->_appliedSignature;
}

// [0x11e5cc..0x11e5d8]
- (void)setAppliedSignature:(id)appliedSignature {
    self->_appliedSignature = appliedSignature;
    return;
}

// [0x11e5d8..0x11e5e4]
- (id)motionManager {
    return self->_motionManager;
}

// [0x11e5e4..0x11e610]
- (void)setMotionManager:(id)motionManager {
    self->_motionManager = motionManager;
    return;
}

// [0x11e610..0x11e61c]
- (id)displayLink {
    return self->_displayLink;
}

// [0x11e61c..0x11e648]
- (void)setDisplayLink:(id)displayLink {
    self->_displayLink = displayLink;
    return;
}

// [0x11e648..0x11e654]
- (id)impactGen {
    return self->_impactGen;
}

// [0x11e654..0x11e680]
- (void)setImpactGen:(id)impactGen {
    self->_impactGen = impactGen;
    return;
}

// [0x11e680..0x11e68c]
- (BOOL)hostScreenActive {
    return self->_hostScreenActive;
}

// [0x11e68c..0x11e698]
- (void)setHostScreenActive:(BOOL)hostScreenActive {
    self->_hostScreenActive = hostScreenActive;
    return;
}

// [0x11e698..0x11e6a4]
- (BOOL)appForegroundActive {
    return self->_appForegroundActive;
}

// [0x11e6a4..0x11e6b0]
- (void)setAppForegroundActive:(BOOL)appForegroundActive {
    self->_appForegroundActive = appForegroundActive;
    return;
}

// [0x11e6b0..0x11e6bc]
- (BOOL)physicsEnabled {
    return self->_physicsEnabled;
}

// [0x11e6bc..0x11e6c8]
- (void)setPhysicsEnabled:(BOOL)physicsEnabled {
    self->_physicsEnabled = physicsEnabled;
    return;
}


@end
