// ============================================================================
//  TKKSStreakSnapshot.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSStreakSnapshot : NSObject
//  Layout    : Binary Class @ 0x880f98 | Instance Size: 72 bytes
//  Members   : 8 ivars, 8 properties, 17 methods, 12 helper/hook funcs
//  Class Refs: TKKSConfig, TKKSHomeRailState, TKKSRuntime, TKKSTabBarHook, UISlider, UIViewController
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x090ac8..0x090afc]
DYVal hook_or_fn_0x090ac8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x20][0x8][0x18]) goto label_0x090aec;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidLayoutSubviews), arg2, arg3);
    r1 = hook_or_fn_0x091094(arg1, @selector(viewDidLayoutSubviews), arg2, arg3);
    return arg1;

label_0x090aec: ;
    return (DYVal)DYVal();
}

// [0x090afc..0x090b58]
DYVal hook_or_fn_0x090afc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b290, arg2, arg3);
    r2 = [(id)r1 setLeaving:0];
    if (!arg0[0x20][0x8][0x18]) goto label_0x090b40;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillAppear:), arg2, arg3);
    r3 = [(id)r1 syncRailForReveal:1];
    return arg1;

label_0x090b40: ;
    return (DYVal)DYVal();
}

// [0x090b58..0x090bbc]
DYVal hook_or_fn_0x090b58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x20][0x8][0x18]) goto label_0x090b80;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewDidAppear:), arg2, arg3);
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b290, arg2, arg3);
    r2 = [(id)r1 setLeaving:0];
    r3 = hook_or_fn_0x091094(arg1, g_data_0x88b290, 0, arg3);
    r4 = [(id)r1 expanded];
    if (!r4) goto label_0x090bac;
    r5 = [(id)r1 extendExpansion];
    return arg1;

label_0x090b80: ;
label_0x090bac: ;
    return (DYVal)DYVal();
}

// [0x090bbc..0x090c78]
DYVal hook_or_fn_0x090bbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b290, arg2, arg3);
    r2 = [(id)r1 setLeaving:1];
    if (!arg0[0x20][0x8][0x18]) goto label_0x090c04;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(viewWillDisappear:), arg2, arg3);

label_0x090c04: ;
    r3 = [(id)arg1 transitionCoordinator];
    if (!r1) goto label_0x090c58;
    if (!r3) goto label_0x090c58;
    *&local_0x28 = /* weak */ r1;
    r4 = [(id)r3 notifyWhenInteractionChangesUsingBlock:&local_0x0];
    return arg1;
    r5 = __Unwind_Resume(arg1, &local_0x28, &local_0x0);

label_0x090c58: ;
    return (DYVal)DYVal();
}

// [0x090c78..0x090cf8]
DYVal hook_or_fn_0x090c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b290, arg2, arg3);
    if ((arg2 & 1)) goto label_0x090cb8;
    r2 = [(id)r1 syncRailForReveal:1];
    if (!arg0[0x20][0x8][0x18]) goto label_0x090cd0;
    r3 = (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x090cd0: ;
    if (!arg2) goto label_0x090ce0;
    r4 = [(id)r1 suspendRailDecorations];
    goto label_0x090ce8;

label_0x090ce0: ;
    r5 = [(id)v0 syncRailForReveal:1];
    return arg1;

label_0x090cb8: ;
label_0x090ce8: ;
    return (DYVal)DYVal();
}

// [0x090cf8..0x090d6c]
DYVal hook_or_fn_0x090cf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (!arg0[0x28][0x8][0x18]) goto label_0x090d1c;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b290, arg2, arg3);
    r2 = [(id)r1 syncRailForReveal:1];
    r3 = [(id)r1 expanded];
    if (!r3) goto label_0x090d5c;
    r4 = [arg0[0x20] isEqualToString:@"commentVCDidDismiss"];
    if (!r4) goto label_0x090d5c;
    r5 = [(id)r1 extendExpansion];
    return arg1;

label_0x090d1c: ;
label_0x090d5c: ;
    return (DYVal)DYVal();
}

// [0x090d6c..0x090e20] // Refs: TKKSRuntime
DYVal hook_or_fn_0x090d6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v30;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg1, g_data_0x88b290, arg2, v30);
    r2 = [TKKSRuntime safeStringFrom:arg2 selectors:@[@"itemID"]];
    r3 = [(id)r1 videoID];
    if (!r3) goto label_0x090df4;
    r4 = [(id)r1 videoID];
    r5 = [(id)r4 isEqualToString:r2];
    if ((r5 & 1)) goto label_0x090df4;
    r6 = [(id)r1 resetRail];
    if (!arg0[0x20][0x8][0x18]) goto label_0x090e04;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, @[@"itemID"]);
    r7 = hook_or_fn_0x091094(arg1, arg0[0x28], arg2, @[@"itemID"]);
    return arg1;

label_0x090df4: ;
label_0x090e04: ;
    return (DYVal)DYVal();
}

// [0x090e20..0x090ee8] // Refs: TKKSRuntime, UIViewController
DYVal hook_or_fn_0x090e20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0[0x20][0x8][0x18]) goto label_0x090e40;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], arg2, arg3);

label_0x090e40: ;
    r1 = hook_or_fn_0x08b53c();
    if (!r1) goto label_0x090edc;
    r2 = [(id)arg1 viewIfLoaded];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x090edc;
    r4 = hook_or_fn_0x08b5d0(arg1, arg1);
    if ((r4 - 4) < -2) goto label_0x090edc;
    r5 = [TKKSRuntime safeObjectFrom:arg1 selectors:@[@"interactionController", @"interactionNewController"]];
    r6 = [UIViewController class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, arg1, @[@"interactionController", @"interactionNewController"]);
    if (!(r7 & 1)) goto label_0x090ed8;
    r8 = DY_SDK_CALL(NSSelectorFromString, @"rightContainerView", r6, arg1, @[@"interactionController", @"interactionNewController"]);
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r8, arg1, @[@"interactionController", @"interactionNewController"]);
    if (!(r9 & 1)) goto label_0x090ed8;
    r10 = hook_or_fn_0x090fd4(r5, arg1, arg1, @[@"interactionController", @"interactionNewController"]);

label_0x090edc: ;
    return arg1;

label_0x090ed8: ;
    return (DYVal)DYVal();
}

// [0x090ee8..0x090fd4] // Refs: TKKSConfig
DYVal hook_or_fn_0x090ee8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    if (!arg0[0x20][0x8][0x18]) goto label_0x090f1c;
    return (arg0[0x20][0x8][0x18])(arg1, @selector(sendEvent:), arg2, v30);
    r1 = [(id)arg2 type];
    if (r1) goto label_0x090fb8;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 homeRailAutoCollapse];
    if (!(r3 & 1)) goto label_0x090fb4;
    if ((g_data_0x88bddb & 1)) goto label_0x090fb8;
    r4 = [(id)arg2 allTouches];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x090fb4;

label_0x090f6c: ;
    if ((*v8) == g_data_0x88b000) goto label_0x090f7c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = [(*v8)[0] phase];
    if (!r7) goto label_0x090fac;
    r8 = [(*v8)[0] phase];
    if (r8 == 3) goto label_0x090fac;
    if ((0 + 1) < r5) goto label_0x090f70;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x090f6c;
    goto label_0x090fb4;

label_0x090fac: ;
    r10 = hook_or_fn_0x08ade0(0);
    if ((*stack_chk_guard) != v8) goto label_0x090fd0;
    return arg1;

label_0x090fd0: ;

label_0x090f1c: ;
label_0x090f70: ;
label_0x090f7c: ;
label_0x090fb4: ;
label_0x090fb8: ;
    return (DYVal)DYVal();
}

// [0x090fd4..0x091094] // Refs: TKKSHomeRailState
DYVal hook_or_fn_0x090fd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg0) goto label_0x091084;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88b290, arg2, arg3);
    if (r1) goto label_0x09106c;
    r2 = hook_or_fn_0x08b53c(r1, g_data_0x88b290, arg2, arg3);
    if (!r2) goto label_0x091068;
    r3 = [(id)arg0 viewIfLoaded];
    r4 = [(id)r3 window];
    if (!r4) goto label_0x091068;
    r5 = [[TKKSHomeRailState alloc] init];
    r6 = [(id)r5 setController:arg0];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88b290, r5, 1);
    goto label_0x09106c;

label_0x091068: ;

label_0x09106c: ;
    if (!arg1) goto label_0x091078;
    r8 = [0 setDetailHost:arg1];

label_0x091078: ;
    r9 = [0 syncRail];
    return arg0;

label_0x091084: ;
    return (DYVal)DYVal();
}

// [0x091094..0x091388] // Refs: TKKSConfig, TKKSRuntime, TKKSTabBarHook, UISlider
DYVal hook_or_fn_0x091094(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v2, v3, v8;
    double d0 = 0.0, d15 = 0.0;
    r1 = [(id)arg0 viewIfLoaded];
    r2 = [(id)r1 window];
    if (!r2) goto label_0x0910fc;
    r3 = hook_or_fn_0x08b5d0(arg0, 0, arg2, arg3);
    if (r3 != 1) goto label_0x091100;
    *0x88cff8 = /* weak */ arg0;
    goto label_0x091100;
    r4 = hook_or_fn_0x08cbcc(arg0, arg0, arg2, arg3);
    r5 = [TKKSConfig shared];
    r6 = [(id)r5 homeDockEnabled];
    if (!r6) goto label_0x091328;
    r7 = hook_or_fn_0x08b5d0(arg0, 0, arg2, arg3);
    if (r7 != 1) goto label_0x091368;
    r8 = [(id)arg0 viewIfLoaded];
    r9 = [(id)r8 window];
    if (!r9) goto label_0x091330;
    r10 = [TKKSRuntime safeObjectFrom:arg0 selectors:@[@"progressController"]];
    r11 = [@[@"fakeProgressSlider", @"progressSlider"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r11) goto label_0x091320;

label_0x0911b8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x0911c8;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"fakeProgressSlider", @"progressSlider"]);

label_0x0911c8: ;
    r13 = hook_or_fn_0x08380c(r10, v8[0]);
    r14 = hook_or_fn_0x083ee8(r13, r8);
    if (!r14) goto label_0x091304;
    r15 = [(id)r13 bounds];
    r16 = [UISlider class];
    r17 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r16);
    if (!(r17 & 1)) goto label_0x091218;
    r18 = [(id)r13 bounds];
    r19 = [(id)r13 trackRectForBounds:v2];
    goto label_0x091264;

label_0x091218: ;
    r20 = hook_or_fn_0x08380c(r13, @"thumbView");
    r21 = hook_or_fn_0x083ee8(r20, r13);
    if (!r21) goto label_0x091260;
    r22 = [(id)r20 bounds];
    r23 = [(id)r20 convertRect:r13 toView:v3];
    r24 = DY_SDK_CALL(CGRectGetMinY, r23, r13, r13);
    r25 = DY_SDK_CALL(CGRectGetHeight, r24, r13, r13);
    r26 = DY_SDK_CALL(CGRectGetWidth, r20, r13, r13);
    if (d0 > 120) goto label_0x091304;
    r27 = DY_SDK_CALL(CGRectGetHeight, r26, r13, r13);
    if (d0 ls 0.0) goto label_0x091304;
    r28 = DY_SDK_CALL(CGRectGetHeight, r27, r13, r13);
    if (d0 > d15) goto label_0x091304;
    r29 = [(id)r8 window];
    r30 = [(id)r29 bounds];
    r31 = [(id)r8 window];
    r32 = [(id)r13 convertRect:r31 toView:v3];
    r33 = DY_SDK_CALL(CGRectIntersection, r32, r13, r31);
    r34 = DY_SDK_CALL(CGRectIsEmpty, r29, r13, r31);
    if (!r34) goto label_0x091338;
    if ((0 + 1) < r11) goto label_0x0911bc;
    r35 = [@[@"fakeProgressSlider", @"progressSlider"] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r35) goto label_0x0911b8;
    goto label_0x091348;
    goto label_0x091368;
    goto label_0x091350;
    r36 = DY_SDK_CALL(CGRectIntegral, @selector(iconOnlyMode), r13, &local_0x10, &local_0x50);
    r37 = [@selector(iconOnlyMode) refreshDockForVideoProgressFrame:0x405e000000000000 owner:&local_0x50];
    r38 = hook_or_fn_0x090fd4(0x405e000000000000, 0, 0x405e000000000000, &local_0x50);
    if ((*stack_chk_guard) != CGRectNull) goto label_0x091384;
    return 0x405e000000000000;

label_0x091384: ;

label_0x0910fc: ;
label_0x091100: ;
label_0x0911bc: ;
label_0x091260: ;
label_0x091264: ;
label_0x091304: ;
label_0x091320: ;
label_0x091328: ;
label_0x091330: ;
label_0x091338: ;
label_0x091348: ;
label_0x091350: ;
label_0x091368: ;
    return (DYVal)DYVal();
}

// [0x091388..0x0913c8]
DYVal hook_or_fn_0x091388(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [(id)arg1 isCancelled];
    if (!r1) goto label_0x0913c0;
    r2 = [(id)*(arg0 + 0x20) setLeaving:0];
    r3 = [(id)*(arg0 + 0x20) syncRailForReveal:1];
    return *(arg0 + 0x20);

label_0x0913c0: ;
    return v0;
}

#pragma mark - @implementation TKKSStreakSnapshot

@implementation TKKSStreakSnapshot

// [0x0913c8..0x0913cc]
- (NSInteger)days {
    return self->_days;
}

// [0x0913cc..0x0913d0]
- (void)setDays:(NSInteger)days {
    self->_days = days;
    return;
}

// [0x0913d0..0x0913d4]
- (id)text {
    return self->_text;
}

// [0x0913d4..0x0913d8]
- (void)setText:(id)text {
    self->_text = text;
    return;
}

// [0x0913d8..0x0913dc]
- (id)iconURL {
    return self->_iconURL;
}

// [0x0913dc..0x0913e0]
- (void)setIconURL:(id)iconURL {
    self->_iconURL = iconURL;
    return;
}

// [0x0913e0..0x0913e4]
- (id)iconImage {
    return self->_iconImage;
}

// [0x0913e4..0x091400]
- (void)setIconImage:(id)iconImage {
    self->_iconImage = iconImage;
    return;
}

// [0x091400..0x091404]
- (id)textColor {
    return self->_textColor;
}

// [0x091404..0x091420]
- (void)setTextColor:(id)textColor {
    self->_textColor = textColor;
    return;
}

// [0x091420..0x091424]
- (id)level {
    return self->_level;
}

// [0x091424..0x091428]
- (void)setLevel:(id)level {
    self->_level = level;
    return;
}

// [0x091428..0x09142c]
- (BOOL)dimmed {
    return self->_dimmed;
}

// [0x09142c..0x091430]
- (void)setDimmed:(BOOL)dimmed {
    self->_dimmed = dimmed;
    return;
}

// [0x091430..0x091434]
- (NSInteger)nativeState {
    return self->_nativeState;
}

// [0x091434..0x091438]
- (void)setNativeState:(NSInteger)nativeState {
    self->_nativeState = nativeState;
    return;
}

// [0x091438..0x091460]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
