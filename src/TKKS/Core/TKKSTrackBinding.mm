// ============================================================================
//  TKKSTrackBinding.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSTrackBinding : NSObject
//  Layout    : Binary Class @ 0x880e30 | Instance Size: 104 bytes
//  Members   : 14 ivars, 14 properties, 36 methods, 3 helper/hook funcs
//  Class Refs: AWEPlayInteractionViewController, NSHashTable, TKKSConfig, TKKSRuntime, TKKSTabBarHook, UIColor, UIFont, UILabel
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x08f1ec..0x08f280]
DYVal hook_or_fn_0x08f1ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v8, v9;
    double d1 = 0.0, d2 = 0.0;
    if (v9 > 9218868437227405311) goto label_0x08f27c;
    if (((v8 > 9218868437227405311) & 1)) goto label_0x08f27c;
    if (d1 <= d2) goto label_0x08f27c;
    if (d2 == 150) goto label_0x08f27c;

label_0x08f27c: ;
    return v0;
}

// [0x08fcb0..0x08fd20] // Refs: AWEPlayInteractionViewController
DYVal hook_or_fn_0x08fcb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(nextResponder));
    if (!r1) goto label_0x08fd0c;
    r2 = DYCallSDK(objc_opt_isKindOfClass, r1, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), arg2, arg3);
    if ((r2 & 1)) goto label_0x08fd08;
    r3 = DYMsg(r1, @selector(nextResponder));
    if (!r3) goto label_0x08fd0c;
    goto label_0x08fce0;
    return r3;

label_0x08fce0: ;
label_0x08fd08: ;
label_0x08fd0c: ;
    return (DYVal)DYVal();
}

// [0x08fd20..0x08fd84]
DYVal hook_or_fn_0x08fd20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x20)) goto label_0x08fd78;
    r1 = DYCallSDK(objc_setAssociatedObject, *(arg0 + 0x20), g_data_0x88a2c0, 0, 1);
    r2 = DYMsg(*(arg0 + 0x20), @selector(viewIfLoaded));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x08fd78;
    r4 = hook_or_fn_0x08cbcc(*(arg0 + 0x20), g_data_0x88a2c0, 0, 1);

label_0x08fd78: ;
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSTrackBinding

@implementation TKKSTrackBinding

// [0x08f280..0x08f38c]
- (id)newReadout {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v3;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r2 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r3 = DYMsg(r1, @selector(setIsAccessibilityElement:), 0);
    r4 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 0, v3);
    r5 = DYMsg(r1, @selector(setFont:), r4);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r7 = DYMsg(r1, @selector(setTextColor:), r6);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r9 = DYMsg(r8, @selector(CGColor));
    r10 = DYMsg(r1, @selector(layer));
    r11 = DYMsg(r10, @selector(setShadowColor:), r9);
    r12 = DYMsg(r1, @selector(layer));
    r13 = DYMsg(r12, @selector(setShadowRadius:), r9);
    r14 = DYMsg(r1, @selector(layer));
    r15 = DYMsg(r14, @selector(setShadowOpacity:), r9);
    r16 = DYMsg(r1, @selector(layer));
    r17 = DYMsg(r16, @selector(setShadowOffset:), r9);
    return r1;
}

// [0x08f38c..0x08f390]
- (void)receiveTime:(NSInteger)receiveTime total:(double)total {
    return;
}

// [0x08f390..0x08f394]
- (void)prepareClock {
    return;
}

// [0x08f394..0x08f414]
- (void)drawTime {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(slider));
    r2 = DYMsg(self, @selector(container));
    r3 = DYMsg(self, @selector(left));
    r4 = DYMsg(r3, @selector(removeFromSuperview));
    r5 = DYMsg(self, @selector(right));
    r6 = DYMsg(r5, @selector(removeFromSuperview));
    r7 = DYMsg(self, @selector(setRight:), 0);
    r8 = DYMsg(self, @selector(setLeft:), 0);
    return;
}

// [0x08f414..0x08f49c]
- (void)scheduleSync {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(scheduled));
    if ((r1 & 1)) goto label_0x08f494;
    r2 = DYMsg(self, @selector(container));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x08f494;
    r4 = DYMsg(self, @selector(setScheduled:), 1);
    *&local_0x28 = /* weak */ self;
    r5 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, 1);

label_0x08f494: ;
    return;
}

// [0x08f49c..0x08fb38]
- (void)sync {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78;
    DYVal local_0x70, local_0xa0;
    DYVal v2, v3, v30;
    double d0 = 0.0, d10 = 0.0, d11 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(busy));
    if ((r1 & 1)) goto label_0x08fa90;
    r2 = DYMsg(self, @selector(setBusy:), 1);
    r3 = DYMsg(self, @selector(container));
    r4 = DYMsg(self, @selector(slider));
    r5 = hook_or_fn_0x08fcb0(r3, v30, 1);
    if (r5) goto label_0x08f5a4;
    r6 = DYMsg(r3, @selector(window));
    if (!r6) goto label_0x08f5a4;
    r7 = DYMsg(self, @selector(core));
    r8 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r7, @[@"interactionController"]);
    r9 = DYCallSDK(objc_opt_isKindOfClass, r8, DYCallSDK(NSClassFromString, @"AWEPlayInteractionViewController"), r7, @[@"interactionController"]);
    if (!(r9 & 1)) goto label_0x08f59c;
    r10 = DYMsg(r8, @selector(viewIfLoaded));
    r11 = DYMsg(r10, @selector(window));
    r12 = DYMsg(r3, @selector(window));
    if (r11 == r12) goto label_0x08f924;

label_0x08f59c: ;

label_0x08f5a4: ;
    r13 = DYMsg(self, @selector(page));
    if (0 == r13) goto label_0x08f648;
    r14 = DYMsg(self, @selector(page));
    r15 = DYCallSDK(objc_getAssociatedObject, r14, 0x88bddc);
    r16 = DYMsg(r15, @selector(removeObject:), self);
    r17 = DYMsg(self, @selector(setPage:), 0);
    if (!0) goto label_0x08f648;
    r18 = DYCallSDK(objc_getAssociatedObject, 0, 0x88bddc, 0);
    if (r18) goto label_0x08f640;
    r19 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    r20 = DYCallSDK(objc_setAssociatedObject, 0, 0x88bddc, r19, 1);
    r21 = DYMsg(r19, @selector(addObject:), self);

label_0x08f648: ;
    r22 = DYMsg(r3, @selector(window));
    r23 = DYMsg(self, @selector(placement));
    r24 = DYMsg(r23, @selector(moved));
    if (!r24) goto label_0x08f684;
    if (!r3) goto label_0x08f68c;
    r25 = DYMsg(r3, @selector(transform));
    goto label_0x08f698;

label_0x08f684: ;
    goto label_0x08f768;

label_0x08f68c: ;

label_0x08f698: ;
    r26 = DYMsg(self, @selector(placement));
    if (!r26) goto label_0x08f6c0;
    r27 = DYMsg(r26, @selector(appliedTransform));
    goto label_0x08f6cc;

label_0x08f6c0: ;

label_0x08f6cc: ;
    r28 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0xa0, &local_0x70);
    if (!(r28 & 1)) goto label_0x08f708;
    r29 = DYMsg(self, @selector(placement));
    if (!r29) goto label_0x08f710;
    r30 = DYMsg(r29, @selector(appliedTransform));
    goto label_0x08f720;

label_0x08f708: ;
    goto label_0x08f764;

label_0x08f710: ;

label_0x08f720: ;
    r31 = DYMsg(self, @selector(placement));
    if (!r31) goto label_0x08f74c;
    r32 = DYMsg(r31, @selector(nativeTransform));
    goto label_0x08f758;

label_0x08f758: ;
    if (!r22) goto label_0x08f9c0;
    r33 = DYMsg(r22, @selector(bounds));
    r34 = DYMsg(r22, @selector(bounds));
    if (d8 <= d2) goto label_0x08f9c0;
    if (!r4) goto label_0x08f9c0;
    r35 = DYMsg(r4, @selector(superview));
    if (r35 != r3) goto label_0x08f9bc;
    r36 = DYMsg(r4, @selector(bounds));
    r37 = DYCallSDK(CGRectIsEmpty, r36);
    if ((r37 & 1)) goto label_0x08f9bc;
    r38 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r39 = DYMsg(r38, @selector(homeVideoFullScreen));
    if (!(r39 & 1)) goto label_0x08f930;
    r40 = hook_or_fn_0x08edb0(r3);
    if (r40) goto label_0x08f810;
    if (!0) goto label_0x08f810;
    r41 = hook_or_fn_0x08b5d0(0, 0);
    if (r41 != 1) goto label_0x08f810;
    r42 = DYMsg((*DYVal(0x88cff8)), @selector(viewIfLoaded));
    if (0) goto label_0x08f844;
    if (!r42) goto label_0x08f844;
    r43 = DYMsg(r3, @selector(isDescendantOfView:), r42);
    if (!r43) goto label_0x08f9bc;

label_0x08f844: ;
    if (!(*DYVal(0x88cff8))) goto label_0x08f9bc;
    r44 = DYMsg(self, @selector(core));
    r45 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeObjectFrom:selectors:), r44, @[@"edc"]);
    if (r45) goto label_0x08f898;
    r46 = DYMsg(self, @selector(core));

label_0x08f898: ;
    r47 = DYCallSDK(objc_getAssociatedObject, r46, 0x88bddd);
    if (r45) goto label_0x08f8bc;

label_0x08f8bc: ;
    r48 = DYMsg(0, @selector(viewIfLoaded));
    if (!r48) goto label_0x08faa4;
    r49 = DYMsg(r48, @selector(bounds));
    r50 = DYMsg(r48, @selector(convertPoint:toView:), r22, v3);
    r51 = DYMsg(r4, @selector(bounds));
    r52 = DYMsg(r4, @selector(convertRect:toView:), r22, v3);
    r53 = DYCallSDK(CGRectGetMaxY, r52, r22);
    r54 = DYMsg(r22, @selector(bounds));
    if (((d0 - d8) - d10) >= (d3 * 0.55)) goto label_0x08f95c;
    goto label_0x08f9ac;
    goto label_0x08f5a0;

label_0x08f930: ;
    r55 = DYMsg(r45[0xd70], @selector(shared));
    r56 = DYMsg(r55, @selector(homeDockEnabled));
    if (!r56) goto label_0x08f9b0;
    r57 = hook_or_fn_0x020708(r56);
    if (!r57) goto label_0x08f9b0;
    goto label_0x08f7d0;
    r58 = DYMsg(r22, @selector(bounds));
    if (d12 hi (d3 + 32)) goto label_0x08f9ac;
    r59 = DYMsg(r47, @selector(doubleValue));
    r60 = DYMsg(r22, @selector(bounds));
    r61 = DYMsg(objc_getClass("TKKSTabBarHook"), @selector(homeBottomClearance:), (*DYVal(0x88cff8)));
    if ((d3 + 32) <= 0.0) goto label_0x08f9ac;
    r62 = hook_or_fn_0x08f1ec(r61, (*DYVal(0x88cff8)));

label_0x08f9c0: ;
    r63 = DYMsg(self, @selector(placement));
    r64 = DYMsg(r63, @selector(setVerticalOffset:), v2);
    if (!r22) goto label_0x08fa6c;
    if ((d10 + d9) <= 0.25) goto label_0x08fa6c;
    r65 = DYCallSDK(objc_getAssociatedObject, r22, g_data_0x88a2c0);
    if (r65) goto label_0x08fa68;
    r66 = DYCallSDK(objc_setAssociatedObject, r22, g_data_0x88a2c0, kCFBooleanTrue, 1);
    *&local_0x70 = /* weak */ r22;
    r67 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0xa0, kCFBooleanTrue, 1);

label_0x08fa6c: ;
    r68 = DYMsg(self, @selector(prepareClock));
    r69 = DYMsg(self, @selector(drawTime));
    r70 = DYMsg(self, @selector(setBusy:), 0);

label_0x08fa90: ;
    return;

label_0x08faa4: ;
    r71 = DYMsg(r3, @selector(superview));

label_0x08fac4: ;
    if (!r71) goto label_0x08f8e4;
    if (r71 == r22) goto label_0x08f8e4;
    r72 = DYMsg(r71, @selector(bounds));
    r73 = DYMsg(r22, @selector(bounds));
    if (d0 > d9) goto label_0x08fb1c;
    r74 = DYMsg(r71, @selector(bounds));
    r75 = DYMsg(r22, @selector(bounds));
    if (0.0 < (d3 * d11)) goto label_0x08fb1c;
    r76 = DYMsg(r71, @selector(bounds));
    r77 = DYMsg(r22, @selector(bounds));
    if (0.0 ls (d3 + d12)) goto label_0x08f8d4;

label_0x08fb1c: ;
    r78 = DYMsg(r71, @selector(superview));
    goto label_0x08fac4;

label_0x08f5a0: ;
label_0x08f640: ;
label_0x08f74c: ;
label_0x08f764: ;
label_0x08f768: ;
label_0x08f7d0: ;
label_0x08f810: ;
label_0x08f8d4: ;
label_0x08f8e4: ;
label_0x08f924: ;
label_0x08f95c: ;
label_0x08f9ac: ;
label_0x08f9b0: ;
label_0x08f9bc: ;
label_0x08fa68: ;
    return;
}

// [0x08fb38..0x08fb6c]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(self[0x38], @selector(removeFromSuperview));
    r2 = DYMsg(self[0x40], @selector(removeFromSuperview));
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSTrackBinding")), @selector(dealloc));
    return;
}

// [0x08fb6c..0x08fb80]
- (id)page {
    return self->_page;
}

// [0x08fb80..0x08fb84]
- (void)setPage:(id)page {
    self->_page = page;
    return;
}

// [0x08fb84..0x08fb88]
- (BOOL)scheduled {
    return self->_scheduled;
}

// [0x08fb88..0x08fb8c]
- (void)setScheduled:(BOOL)scheduled {
    self->_scheduled = scheduled;
    return;
}

// [0x08fb8c..0x08fba0]
- (id)container {
    return self->_container;
}

// [0x08fba0..0x08fba4]
- (void)setContainer:(id)container {
    self->_container = container;
    return;
}

// [0x08fba4..0x08fbb8]
- (id)slider {
    return self->_slider;
}

// [0x08fbb8..0x08fbbc]
- (void)setSlider:(id)slider {
    self->_slider = slider;
    return;
}

// [0x08fbbc..0x08fbd0]
- (id)core {
    return self->_core;
}

// [0x08fbd0..0x08fbd4]
- (void)setCore:(id)core {
    self->_core = core;
    return;
}

// [0x08fbd4..0x08fbd8]
- (id)placement {
    return self->_placement;
}

// [0x08fbd8..0x08fbf4]
- (void)setPlacement:(id)placement {
    self->_placement = placement;
    return;
}

// [0x08fbf4..0x08fbf8]
- (id)left {
    return self->_left;
}

// [0x08fbf8..0x08fc14]
- (void)setLeft:(id)left {
    self->_left = left;
    return;
}

// [0x08fc14..0x08fc18]
- (id)right {
    return self->_right;
}

// [0x08fc18..0x08fc34]
- (void)setRight:(id)right {
    self->_right = right;
    return;
}

// [0x08fc34..0x08fc38]
- (NSInteger)elapsed {
    return self->_elapsed;
}

// [0x08fc38..0x08fc3c]
- (void)setElapsed:(NSInteger)elapsed {
    self->_elapsed = elapsed;
    return;
}

// [0x08fc3c..0x08fc40]
- (NSInteger)duration {
    return self->_duration;
}

// [0x08fc40..0x08fc44]
- (void)setDuration:(NSInteger)duration {
    self->_duration = duration;
    return;
}

// [0x08fc44..0x08fc48]
- (id)clockItemID {
    return self->_clockItemID;
}

// [0x08fc48..0x08fc4c]
- (void)setClockItemID:(id)clockItemID {
    self->_clockItemID = clockItemID;
    return;
}

// [0x08fc4c..0x08fc60]
- (id)clockModel {
    return self->_clockModel;
}

// [0x08fc60..0x08fc64]
- (void)setClockModel:(id)clockModel {
    self->_clockModel = clockModel;
    return;
}

// [0x08fc64..0x08fc68]
- (BOOL)receivedTick {
    return self->_receivedTick;
}

// [0x08fc68..0x08fc6c]
- (void)setReceivedTick:(BOOL)receivedTick {
    self->_receivedTick = receivedTick;
    return;
}

// [0x08fc6c..0x08fc70]
- (BOOL)busy {
    return self->_busy;
}

// [0x08fc70..0x08fc74]
- (void)setBusy:(BOOL)busy {
    self->_busy = busy;
    return;
}


@end
