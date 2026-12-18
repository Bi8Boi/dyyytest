// ============================================================================
//  TKKSGlassCardView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSGlassCardView : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x882dc0 | Instance Size: 216 bytes
//  Members   : 34 ivars, 38 properties, 90 methods, 2 helper/hook funcs
//  Pref Keys : DYInsCardMatBlur_, DYInsCardMatMode_, DYInsCardMatTone_
//  Class Refs: CAGradientLayer, CAShapeLayer, NSArray, NSNotificationCenter, NSString, NSUserDefaults, TKKSConfig, TKKSInsCardMaterialSheetVC (+21 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x138724..0x138758]
DYVal hook_or_fn_0x138724(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20]->_dimView, @selector(setAlpha:), 1);
    r2 = DYMsg(arg0[0x20]->_sheet, @selector(setTransform:), &local_0x0);
    return r2;
}

// [0x138758..0x1387e0] // Refs: NSString
DYVal hook_or_fn_0x138758(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x20)) goto label_0x1387d4;
    *(arg0 + 0x20)->_blurPct = arg1;
    r1 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld%%");
    r2 = DYMsg(*(arg0 + 0x20)->_blurValLbl, @selector(setText:), r1);
    r3 = DYMsg(*(arg0 + 0x20), @selector(targetCard));
    r4 = DYMsg(r3, @selector(saveCardFrostBlurPct:), arg1);

label_0x1387d4: ;
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSGlassCardView

@implementation TKKSGlassCardView

// [0x1387e0..0x1387f0]
- (id)initWithFrame:(CGRect)frame {
    DYVal v3;
    return DYMsg(self, @selector(initWithCornerRadius:tintAlpha:), frame, v3);
}

// [0x1387f0..0x138898]
- (id)initWithCornerRadius:(double)cornerRadius tintAlpha:(double)tintAlpha {
    DYVal r1, r2, r3, r4;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSGlassCardView")), @selector(initWithFrame:), CGRectMake(cornerRadius, tintAlpha, d2, d3));
    if (!r1) goto label_0x138884;
    ((TKKSGlassCardView *)(id)DYVal(r1))->_cornerRadius = d9;
    ((TKKSGlassCardView *)(id)DYVal(r1))->_tintAlpha = d8;
    ((TKKSGlassCardView *)(id)DYVal(r1))->_interactiveGlass = 0;
    ((TKKSGlassCardView *)(id)DYVal(r1))->_customBlurFraction = 0xbff0000000000000;
    ((TKKSGlassCardView *)(id)DYVal(r1))->_appliedCustomBlurFraction = 0xbff0000000000000;
    r2 = DYMsg(r1, @selector(setupGlassLayers));
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(addObserver:selector:name:object:), r1, @selector(refreshGlassAppearance), @"TKKSConfigDidChangeNotification", 0);

label_0x138884: ;
    return r1;
}

// [0x138898..0x138900]
- (void)dealloc {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    if (!self->_frostAnimator) goto label_0x1388e4;
    r3 = DYMsg(self->_frostAnimator, @selector(stopAnimation:), 1);
    self->_frostAnimator = 0;
    r4 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSGlassCardView")), @selector(dealloc));
    return;

label_0x1388e4: ;
    return;
}

// [0x138900..0x1389c8]
- (void)setCardMaterialKey:(id)cardMaterialKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2;
    r1 = DYMsg(self->_cardMaterialKey, @selector(isEqualToString:), cardMaterialKey);
    if ((r1 & 1)) goto label_0x1389bc;
    r2 = DYMsg(cardMaterialKey, @selector(copy));
    self->_cardMaterialKey = r2;
    r3 = DYMsg(self->_cardMaterialKey, @selector(length));
    if (!r3) goto label_0x13898c;
    if (self->_cardMatLongPress) goto label_0x1389a8;
    r4 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleCardMaterialLongPress:));
    r5 = DYMsg(r4, @selector(setMinimumPressDuration:), self);
    r6 = DYMsg(r4, @selector(setDelegate:), self);
    r7 = DYMsg(r4, @selector(setCancelsTouchesInView:), 1);
    r8 = DYMsg(self, @selector(addGestureRecognizer:), r4);
    goto label_0x13899c;

label_0x13898c: ;
    if (!v2) goto label_0x1389a8;
    r9 = DYMsg(self, @selector(removeGestureRecognizer:), v2);

label_0x13899c: ;
    self->_cardMatLongPress = 0;

label_0x1389a8: ;
    self->_hasAppliedGlass = 0;
    r10 = DYMsg(self, @selector(refreshGlassAppearance));

label_0x1389bc: ;
    return;
}

// [0x1389c8..0x138b94]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8, v9;
    if (gestureRecognizer == self->_cardMatLongPress) goto label_0x138a04;
    goto label_0x138b6c;
    r1 = DYMsg(shouldReceiveTouch, @selector(view));

label_0x138a20: ;
    if (!r1) goto label_0x138b64;
    if (r1 == self) goto label_0x138b64;
    if (r1 == self[v8[0xe8]]) goto label_0x138b64;
    if (r1 == self[v9[0xec]]) goto label_0x138b64;
    r2 = DYMsg(self[v9[0xec]], @selector(contentView));
    if (r1 == r2) goto label_0x138b88;
    r3 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, r3);
    if ((r4 & 1)) goto label_0x138b60;
    r5 = DYMsg(objc_getClass("UISlider"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r1, r5);
    if ((r6 & 1)) goto label_0x138b60;
    r7 = DYMsg(objc_getClass("UISwitch"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r1, r7);
    if ((r8 & 1)) goto label_0x138b60;
    r9 = DYMsg(objc_getClass("UITextField"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r1, r9);
    if ((r10 & 1)) goto label_0x138b60;
    r11 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r1, r11);
    if ((r12 & 1)) goto label_0x138b60;
    r13 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r14 = DYCallSDK(objc_opt_isKindOfClass, r1, r13);
    if ((r14 & 1)) goto label_0x138b60;
    r15 = DYMsg(r1, @selector(gestureRecognizers));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r16) goto label_0x138b38;

label_0x138af4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x138b04;
    r17 = DYCallSDK(objc_enumerationMutation, r15);
    r18 = DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r18);
    if (!(r19 & 1)) goto label_0x138b24;
    if ((*DYVal(v8))[0] != self->_cardMatLongPress) goto label_0x138b5c;
    if ((0 + 1) < r16) goto label_0x138af8;
    r20 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r20) goto label_0x138af4;
    r21 = DYMsg(r1, @selector(superview));
    goto label_0x138a20;

label_0x138b60: ;
    if (stack_chk_guard != v8) goto label_0x138b90;
    return 0;

label_0x138b88: ;
    goto label_0x138b64;

label_0x138b90: ;

label_0x138a04: ;
label_0x138af8: ;
label_0x138b04: ;
label_0x138b24: ;
label_0x138b38: ;
label_0x138b5c: ;
label_0x138b64: ;
label_0x138b6c: ;
    return (BOOL)DYVal();
}

// [0x138b94..0x138bf4]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2;
    if (gestureRecognizer != self->_cardMatLongPress) goto label_0x138bdc;
    r1 = DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, shouldRecognizeSimultaneouslyWithGestureRecognizer, r1, gestureRecognizer, shouldRecognizeSimultaneouslyWithGestureRecognizer);
    if (!(r2 & 1)) goto label_0x138bdc;
    goto label_0x138be0;

label_0x138bdc: ;
    return 0;

label_0x138be0: ;
    return (BOOL)DYVal();
}

// [0x138bf4..0x138c68] // Keys: DYInsCardMatMode_
- (NSInteger)savedCardMaterialMode {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self->_cardMaterialKey, @selector(length));
    if (!r1) goto label_0x138c58;
    r2 = DYMsg(@"DYInsCardMatMode_", @selector(stringByAppendingString:), self->_cardMaterialKey);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(integerForKey:), r2);
    goto label_0x138c5c;

label_0x138c58: ;

label_0x138c5c: ;
    return 0;
}

// [0x138c68..0x138cdc] // Keys: DYInsCardMatTone_
- (NSInteger)savedCardFrostTone {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self->_cardMaterialKey, @selector(length));
    if (!r1) goto label_0x138ccc;
    r2 = DYMsg(@"DYInsCardMatTone_", @selector(stringByAppendingString:), self->_cardMaterialKey);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(integerForKey:), r2);
    goto label_0x138cd0;

label_0x138ccc: ;

label_0x138cd0: ;
    return 0;
}

// [0x138cdc..0x138d7c] // Keys: DYInsCardMatBlur_
- (NSInteger)savedCardFrostBlurPct {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self->_cardMaterialKey, @selector(length));
    if (!r1) goto label_0x138d5c;
    r2 = DYMsg(@"DYInsCardMatBlur_", @selector(stringByAppendingString:), self->_cardMaterialKey);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(objectForKey:), r2);
    if (!r4) goto label_0x138d64;
    r5 = DYMsg(r4, @selector(integerValue));
    goto label_0x138d68;

label_0x138d5c: ;
    goto label_0x138d70;

label_0x138d64: ;

label_0x138d70: ;
    return 78;

label_0x138d68: ;
    return (NSInteger)DYVal();
}

// [0x138d7c..0x138e0c] // Keys: DYInsCardMatMode_
- (void)saveCardMaterialMode:(NSInteger)saveCardMaterialMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self->_cardMaterialKey, @selector(length));
    if (!r1) goto label_0x138e04;
    r2 = DYMsg(@"DYInsCardMatMode_", @selector(stringByAppendingString:), self->_cardMaterialKey);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(setInteger:forKey:), saveCardMaterialMode, r2);
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(synchronize));
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(r7, @selector(notifyChange));
    return;

label_0x138e04: ;
    return;
}

// [0x138e0c..0x138e9c] // Keys: DYInsCardMatTone_
- (void)saveCardFrostTone:(NSInteger)saveCardFrostTone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self->_cardMaterialKey, @selector(length));
    if (!r1) goto label_0x138e94;
    r2 = DYMsg(@"DYInsCardMatTone_", @selector(stringByAppendingString:), self->_cardMaterialKey);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r4 = DYMsg(r3, @selector(setInteger:forKey:), saveCardFrostTone, r2);
    r5 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r6 = DYMsg(r5, @selector(synchronize));
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(r7, @selector(notifyChange));
    return;

label_0x138e94: ;
    return;
}

// [0x138e9c..0x138f44] // Keys: DYInsCardMatBlur_
- (void)saveCardFrostBlurPct:(NSInteger)saveCardFrostBlurPct {
    DYVal r1, r2, r3, r5, r6, r7, r8, r9, tmp4;
    r1 = DYMsg(self->_cardMaterialKey, @selector(length));
    if (!r1) goto label_0x138f3c;
    r2 = DYMsg(@"DYInsCardMatBlur_", @selector(stringByAppendingString:), self->_cardMaterialKey);
    r3 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    tmp4 = ((((saveCardFrostBlurPct > 10) ? DYVal(saveCardFrostBlurPct ) : DYVal(10)) < 0x64) ? ((saveCardFrostBlurPct > 10) ? DYVal(saveCardFrostBlurPct ) : DYVal(10)) : 100);
    r5 = DYMsg(r3, @selector(setInteger:forKey:), tmp4, r2);
    r6 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r7 = DYMsg(r6, @selector(synchronize));
    r8 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r9 = DYMsg(r8, @selector(notifyChange));
    return;

label_0x138f3c: ;
    return;
}

// [0x138f44..0x139074]
- (id)topHostViewControllerForCardMenu {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(self, @selector(nextResponder));
    if (!r1) goto label_0x138fa0;

label_0x138f74: ;
    r2 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2);
    if ((r3 & 1)) goto label_0x13900c;
    r4 = DYMsg(r1, @selector(nextResponder));
    if (r4) goto label_0x138f74;

label_0x138fa0: ;
    r5 = DYMsg(self, @selector(window));
    r6 = DYMsg(r5, @selector(rootViewController));
    r7 = DYMsg(r6, @selector(presentedViewController));
    if (!r7) goto label_0x139068;
    r8 = DYMsg(r6, @selector(presentedViewController));
    r9 = DYMsg(r8, @selector(isBeingDismissed));
    if ((r9 & 1)) goto label_0x139068;
    r10 = DYMsg(r6, @selector(presentedViewController));
    goto label_0x138fc0;

label_0x139014: ;
    r11 = DYMsg(r7, @selector(presentedViewController));
    if (!r11) goto label_0x139064;
    r12 = DYMsg(r7, @selector(presentedViewController));
    r13 = DYMsg(r12, @selector(isBeingDismissed));
    if ((r13 & 1)) goto label_0x139064;
    r14 = DYMsg(r7, @selector(presentedViewController));
    goto label_0x139014;

label_0x139068: ;
    return r14;

label_0x138fc0: ;
label_0x13900c: ;
label_0x139064: ;
    return (id)DYVal();
}

// [0x139074..0x139100]
- (void)presentCardMaterialSheet {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self->_cardMaterialKey, @selector(length));
    if (!r1) goto label_0x1390f8;
    r2 = DYMsg(self, @selector(topHostViewControllerForCardMenu));
    if (!r2) goto label_0x1390ec;
    r3 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r4 = DYMsg(r3, @selector(impactOccurred));
    r5 = DYMsg(DYMsg(objc_getClass("TKKSInsCardMaterialSheetVC"), @selector(alloc)), @selector(init));
    r6 = DYMsg(r5, @selector(setTargetCard:), self);
    r7 = DYMsg(r5, @selector(setModalPresentationStyle:), 5);
    r8 = DYMsg(r5, @selector(setModalTransitionStyle:), 2);
    r9 = DYMsg(r2, @selector(presentViewController:animated:completion:), r5, 0, 0);

label_0x1390ec: ;
    return;

label_0x1390f8: ;
    return;
}

// [0x139100..0x139130]
- (void)handleCardMaterialLongPress:(id)handleCardMaterialLongPress {
    DYVal r1;
    r1 = DYMsg(handleCardMaterialLongPress, @selector(state));
    if (r1 != 1) goto label_0x139128;
    DYMsg(self, @selector(presentCardMaterialSheet));
    return;

label_0x139128: ;
    return;
}

// [0x139130..0x139498]
- (void)setupGlassLayers {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57;
    DYVal local_0x0;
    DYVal stack_chk_guard, v3, v4, v5;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(self, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r1, v3, v4, v5);
    r4 = DYMsg(r3, @selector(CGColor));
    r5 = DYMsg(self, @selector(layer));
    r6 = DYMsg(r5, @selector(setShadowColor:), r4);
    r7 = DYMsg(self, @selector(layer));
    r8 = DYMsg(r7, @selector(setShadowOpacity:), r4);
    r9 = DYMsg(self, @selector(layer));
    r10 = DYMsg(r9, @selector(setShadowRadius:), r4);
    r11 = DYMsg(self, @selector(layer));
    r12 = DYMsg(r11, @selector(setShadowOffset:), r4);
    r13 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), 0);
    self->_blurView = r13;
    r14 = DYMsg(self->_blurView, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), 0.0);
    r16 = DYMsg(self->_blurView, @selector(layer));
    r17 = DYMsg(r16, @selector(setMasksToBounds:), 1);
    r18 = DYMsg(self->_blurView, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r20 = DYMsg(self, @selector(addSubview:), self->_blurView);
    r21 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_tintOverlayView = r21;
    r22 = DYMsg(self->_tintOverlayView, @selector(setUserInteractionEnabled:), 0);
    r23 = DYMsg(self->_tintOverlayView, @selector(layer));
    r24 = DYMsg(r23, @selector(setCornerRadius:), 0.0);
    r25 = DYMsg(self->_tintOverlayView, @selector(setClipsToBounds:), 1);
    r26 = DYMsg(self->_tintOverlayView, @selector(layer));
    r27 = DYMsg(r26, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r28 = DYMsg(self->_blurView, @selector(contentView));
    r29 = DYMsg(r28, @selector(addSubview:), self->_tintOverlayView);
    r30 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_contentView = r30;
    r31 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r32 = DYMsg(self->_contentView, @selector(setBackgroundColor:), r31);
    r33 = DYMsg(self->_blurView, @selector(contentView));
    r34 = DYMsg(r33, @selector(addSubview:), self->_contentView);
    r35 = DYMsg(objc_getClass("CAGradientLayer"), @selector(layer));
    self->_rimBorderLayer = r35;
    r36 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_contentView, v3);
    r37 = DYMsg(r36, @selector(CGColor));
    r38 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_contentView, v3);
    r39 = DYMsg(r38, @selector(CGColor));
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_contentView, v3);
    r41 = DYMsg(r40, @selector(CGColor));
    r42 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 3);
    r43 = DYMsg(self->_rimBorderLayer, @selector(setColors:), r42);
    r44 = DYMsg(self->_rimBorderLayer, @selector(setStartPoint:), r42);
    r45 = DYMsg(self->_rimBorderLayer, @selector(setEndPoint:), r42);
    r46 = DYMsg(objc_getClass("CAShapeLayer"), @selector(layer));
    self->_rimMaskLayer = r46;
    r47 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r48 = DYMsg(r47, @selector(CGColor));
    r49 = DYMsg(self->_rimMaskLayer, @selector(setFillColor:), r48);
    r50 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r51 = DYMsg(r50, @selector(CGColor));
    r52 = DYMsg(self->_rimMaskLayer, @selector(setStrokeColor:), r51);
    r53 = DYMsg(self->_rimMaskLayer, @selector(setLineWidth:), r51);
    r54 = DYMsg(self->_rimBorderLayer, @selector(setMask:), self->_rimMaskLayer);
    r55 = DYMsg(self->_blurView, @selector(layer));
    r56 = DYMsg(r55, @selector(addSublayer:), self->_rimBorderLayer);
    r57 = DYMsg(self, @selector(refreshGlassAppearance));
    if (stack_chk_guard != stack_chk_guard) goto label_0x139494;
    return;

label_0x139494: ;
    return;
}

// [0x139498..0x13a360]
- (void)refreshGlassAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50;
    DYVal r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66;
    DYVal r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81, r82;
    DYVal r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98;
    DYVal r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113, r114;
    DYVal r115, r116, r117, r118, r119, r120, tmp22, tmp35;
    DYVal local_0x100, local_0x148, local_0x170, local_0x1b0, local_0x1e0, local_0x1e8, local_0x268, local_0x2e8, local_0x68, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v10, v11, v2, v27, v3, v4, v8, v9, w8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(savedCardMaterialMode));
    if (r1 != 1) goto label_0x1394e0;
    r2 = DYMsg(self, @selector(savedCardFrostTone));
    r3 = DYMsg(self, @selector(savedCardFrostBlurPct));
    goto label_0x1394ec;

label_0x1394e0: ;

label_0x1394ec: ;
    if (!(self->_prefersClearGlass & 1)) goto label_0x139504;
    goto label_0x139520;
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(liquidGlassMode));

label_0x139520: ;
    if (r1 != 1) goto label_0x139544;
    goto label_0x1395d0;

label_0x139544: ;
    if (r1 == 2) goto label_0x139560;
    if (r1 != 3) goto label_0x13956c;

label_0x139554: ;
    goto label_0x1395d0;

label_0x139560: ;
    goto label_0x1395d0;

label_0x13956c: ;
    if (v8) goto label_0x1395d0;
    if (!(self->_usesUntintedClearGlass & 1)) goto label_0x139554;
    if (self[v9[0x108]] != 1) goto label_0x139e34;
    if (self[v11[0x40]] != self[(*DYVal(v11))]) goto label_0x139e34;
    r6 = DYMsg(self->_blurView, @selector(effect));
    goto label_0x139e38;

label_0x1395d0: ;
    r7 = hook_or_fn_0x038560(self[v10[0x104]], 26, 0, 0);
    if (!r7) goto label_0x139658;
    if ((v27 & 1)) goto label_0x139658;
    if ((0 & 1)) goto label_0x139658;
    r8 = DYMsg(self, @selector(window));
    if (!r8) goto label_0x139630;
    r9 = DYMsg(self, @selector(bounds));
    r10 = DYCallSDK(CGRectIsEmpty, r9, 26, 0, 0);
    if (!r10) goto label_0x139640;

label_0x139634: ;
    self->_hasAppliedGlass = 0;
    goto label_0x13a300;
    r11 = DYMsg(self->_blurView, @selector(frame));
    r12 = DYMsg(self, @selector(bounds));
    r13 = DYCallSDK(CGRectEqualToRect, r12);
    if (!(r13 & 1)) goto label_0x139634;

label_0x139658: ;
    if (self->_appliedGlassTintColor == self[v10[0x104]]) goto label_0x13967c;
    r14 = DYMsg(self->_appliedGlassTintColor, @selector(isEqual:), self[v10[0x104]]);
    goto label_0x139680;

label_0x13967c: ;

label_0x139680: ;
    if (self->_hasAppliedGlass != 1) goto label_0x1397f8;
    if (r1 == 4) goto label_0x1396c4;
    if (self->_customBlurFraction < 0.0) goto label_0x1399d0;
    if (self->_customBlurFraction > 0.02) goto label_0x1399d0;

label_0x1396c4: ;

label_0x1396c8: ;
    if (self->_appliedCardOverride != r1) goto label_0x1397f0;
    if (self->_appliedFrostTone != 0) goto label_0x1397f0;
    if (self->_appliedFrostBlurPct != 78) goto label_0x1397f0;
    if (self->_appliedMode != 1) goto label_0x1397f0;
    if (self->_appliedCornerRadius <= 0.01) goto label_0x1397f0;
    if (self[78] != self[0x87e128]) goto label_0x1397f0;
    if (self->_tintAlpha <= 0.005) goto label_0x1397f0;
    if (self->_appliedInteractive != self->_interactiveGlass) goto label_0x1397f0;
    if (self->_appliedUntintedClearGlass != 0) goto label_0x1397f0;
    if (self[0] <= 0.005) goto label_0x1397f0;
    if (!(v8 & 1)) goto label_0x1397e8;

label_0x1397e8: ;
    if (!(1 & 1)) goto label_0x1397f8;
    goto label_0x13a300;

label_0x1397f0: ;
    if (!w8) goto label_0x1397f8;

label_0x1397f4: ;

label_0x1397f8: ;
    self->_hasAppliedGlass = 1;
    self->_appliedCardOverride = r1;
    self->_appliedFrostTone = 0;
    self->_appliedFrostBlurPct = 78;
    self->_appliedMode = 1;
    self->_appliedCornerRadius = self->_cornerRadius;
    self->_appliedCornerRadius = self[self[v10[0x104]]];
    self->_appliedTintAlpha = self->_tintAlpha;
    self->_appliedInteractive = self->_interactiveGlass;
    self->_appliedUntintedClearGlass = 0;
    self->_appliedUntintedClearGlass = self[1];
    self->_appliedGlassTintColor = self[v10[0x104]];
    if (!self->_frostAnimator) goto label_0x1398b0;
    r15 = DYMsg(self->_frostAnimator, @selector(stopAnimation:), 1);
    self->_frostAnimator = 0;

label_0x1398b0: ;
    r16 = DYMsg(self->_blurView, @selector(setOverrideUserInterfaceStyle:), 0);
    if (r1 != 4) goto label_0x139914;
    self->_mountedUntintedClearEffect = 0;
    r17 = DYMsg(self->_blurView, @selector(setEffect:), 0);
    r18 = DYMsg(self->_tintOverlayView, @selector(setHidden:), 1);
    r19 = DYMsg(self->_rimBorderLayer, @selector(setOpacity:), 1);
    r20 = DYMsg(self, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowOpacity:), 1);
    goto label_0x13a300;

label_0x139914: ;
    if (r1 != 1) goto label_0x139994;
    ((TKKSGlassCardView *)(id)DYVal(r20))->_mountedUntintedClearEffect = 0;
    tmp22 = (*((r20[self[v10[0x104]]] != 0) ? DYVal(kCACornerCurveCircular ) : DYVal(kCACornerCurveContinuous)));
    r23 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r20))->_blurView, @selector(layer));
    r24 = DYMsg(r23, @selector(setCornerCurve:), tmp22);
    r25 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r20))->_tintOverlayView, @selector(layer));
    r26 = DYMsg(r25, @selector(setCornerCurve:), tmp22);
    if (0 != 1) goto label_0x1399ec;
    goto label_0x1399fc;
    r27 = hook_or_fn_0x038560(r25, 26, 0, 0);
    if (!r27) goto label_0x139bd4;
    if (!(r20[tmp22] & 1)) goto label_0x139b84;
    r28 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(capsuleConfigurationWithMaximumRadius:), 0);
    goto label_0x139bb4;
    r29 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r20))->_blurView, @selector(effect));
    if (!r29) goto label_0x1397f4;
    goto label_0x1396c8;

label_0x1399ec: ;
    if (0 != 2) goto label_0x139a04;

label_0x1399fc: ;
    r30 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r20))->_blurView, @selector(setOverrideUserInterfaceStyle:), v2);
    r31 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r20))->_blurView, @selector(layer));
    r32 = DYMsg(r31, @selector(setCornerRadius:), d0);
    r33 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r20))->_blurView, @selector(layer));
    r34 = DYMsg(r33, @selector(setMasksToBounds:), 1);
    tmp35 = ((0 == 1) ? 13 : ((0 == 2) ? DYVal(18 ) : DYVal(8)));
    r36 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), tmp35);
    if (((TKKSGlassCardView *)(id)DYVal(r20))->_cornerRadius <= 0.96) goto label_0x139b3c;
    r37 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r20))->_blurView, @selector(setEffect:), 0);
    *&local_0x1e0 = /* weak */ ((TKKSGlassCardView *)(id)DYVal(r20))->_blurView;
    r38 = DYMsg(DYMsg(objc_getClass("UIViewPropertyAnimator"), @selector(alloc)), @selector(initWithDuration:curve:animations:), 3, &local_0x1b0, v4);
    r39 = DYMsg(r38, @selector(setPausesOnCompletion:), 1);
    r40 = DYMsg(r38, @selector(setFractionComplete:), 1);
    r20[UICornerConfiguration] = r38;
    goto label_0x139b40;
    r41 = DYMsg(&local_0x1e0, @selector(setEffect:), r36);

label_0x139b40: ;
    r42 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r20))->_tintOverlayView, @selector(setHidden:), 1);
    r43 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r20))->_rimBorderLayer, @selector(setOpacity:), 1);
    r44 = DYMsg(r20, @selector(layer));
    r45 = DYMsg(r44, @selector(setShadowOpacity:), 1);
    goto label_0x13a300;

label_0x139b84: ;
    r46 = DYMsg(objc_getClass("UICornerRadius"), @selector(fixedRadius:), v2);
    r47 = DYMsg(objc_getClass("UICornerConfiguration"), @selector(configurationWithRadius:), r46);

label_0x139bb4: ;
    if (v8 != 2) goto label_0x139e24;
    r48 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r44))->_blurView, @selector(setCornerConfiguration:), r47);
    r44[&local_0x1b0[0x18]] = 0;
    r49 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r44))->_blurView, @selector(layer));
    r50 = DYMsg(r49, @selector(setCornerCurve:), (*((r44[r36] != 0) ? DYVal(kCACornerCurveCircular ) : DYVal(kCACornerCurveContinuous))));
    r51 = DYMsg(r44[(*&local_0x1b0)], @selector(layer));
    r52 = DYMsg(r51, @selector(setCornerCurve:), (*((r44[r36] != 0) ? DYVal(kCACornerCurveCircular ) : DYVal(kCACornerCurveContinuous))));
    r53 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r44))->_blurView, @selector(layer));
    r54 = DYMsg(r53, @selector(setCornerRadius:), d0);
    r55 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r44))->_blurView, @selector(layer));
    r56 = DYMsg(r55, @selector(setMasksToBounds:), 1);
    if (((TKKSGlassCardView *)(id)DYVal(r44))->_tintOverlayView >= 0.0) goto label_0x139dbc;
    r57 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r44))->_blurView, @selector(subviews));
    r58 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1e8, 16);
    if (!r58) goto label_0x139cf4;

label_0x139c9c: ;
    if ((*DYVal(v8)) == (*((r44[r36] != 0) ? DYVal(kCACornerCurveCircular ) : DYVal(kCACornerCurveContinuous)))) goto label_0x139cac;
    r59 = DYCallSDK(objc_enumerationMutation, r57);

label_0x139cac: ;
    r60 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r44))->_blurView, @selector(contentView));
    if (((v8[0] == r60) & 1)) goto label_0x139cd8;
    r61 = DYMsg(v8[0], @selector(setAlpha:), 1);
    if ((0 + 1) < r58) goto label_0x139ca0;
    r62 = DYMsg(r57, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1e8, 16);
    if (r62) goto label_0x139c9c;
    r63 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), 7);
    r64 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r44))->_blurView, @selector(setEffect:), r63);
    r65 = DYMsg(r44[(*&local_0x1b0)], @selector(setHidden:), 0);
    r66 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), &local_0x68);
    r67 = DYMsg(r44[(*&local_0x1b0)], @selector(setBackgroundColor:), r66);
    r68 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r44))->_rimBorderLayer, @selector(setOpacity:), r66);
    r69 = DYMsg(r44, @selector(layer));
    r70 = DYMsg(r69, @selector(setShadowOpacity:), r66);
    goto label_0x13a300;
    if (1 <= 0.02) goto label_0x139e4c;
    r71 = DYMsg(objc_getClass("UIBlurEffect"), @selector(effectWithStyle:), ((1 > 0.35) ? 6 : ((1 > 0.72) ? DYVal(7 ) : DYVal(8))));
    goto label_0x139e50;

label_0x139e24: ;
    if (!(0 & 1)) goto label_0x139ff4;
    goto label_0x13a198;

label_0x139e34: ;
    goto label_0x1395e8;

label_0x139e4c: ;

label_0x139e50: ;
    r72 = DYMsg(r69[1], @selector(setEffect:), 0);
    if (d0 <= d9) goto label_0x139e84;
    r73 = DYMsg(r69[1], @selector(subviews));
    r74 = DYMsg(r73, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x268, 16);
    if (!r74) goto label_0x139f14;

label_0x139eb8: ;

label_0x139ebc: ;
    if ((*DYVal(v8)) == (*&local_0xd0)) goto label_0x139ecc;
    r75 = DYCallSDK(objc_enumerationMutation, r73);

label_0x139ecc: ;
    r76 = DYMsg(r69[1], @selector(contentView));
    if (((v8[0] == r76) & 1)) goto label_0x139efc;
    r77 = DYMsg(v8[0], @selector(setAlpha:), d0);
    if ((0 + 1) < r74) goto label_0x139ebc;
    r78 = DYMsg(r73, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x268, 16);
    if (r78) goto label_0x139eb8;
    r79 = DYMsg(r69[(*&local_0x1b0)], @selector(setHidden:), 0);
    r80 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), &local_0xd0);
    r81 = DYMsg(r69[(*&local_0x1b0)], @selector(setBackgroundColor:), r80);
    r82 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r69))->_rimBorderLayer, @selector(setOpacity:), r80);
    r83 = DYMsg(r69, @selector(layer));
    r84 = DYMsg(r83, @selector(setShadowOpacity:), r80);
    goto label_0x13a300;

label_0x139ff4: ;
    r85 = DYMsg(objc_getClass("UIGlassEffect"), @selector(effectWithStyle:), 0);
    r86 = DYMsg(r85, @selector(setInteractive:), r83[r80]);
    if (!(0 & 1)) goto label_0x13a144;
    r87 = DYMsg(DYMsg(objc_getClass("UIVisualEffectView"), @selector(alloc)), @selector(initWithEffect:), r85);
    r88 = DYMsg(r83, @selector(bounds));
    r89 = DYMsg(r87, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r90 = DYMsg(r83, @selector(insertSubview:belowSubview:), r87, r83[1]);
    r91 = DYMsg(r83[1], @selector(contentView));
    r92 = DYMsg(r91, @selector(subviews));
    r93 = DYMsg(r92, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x2e8, 16);
    if (!r93) goto label_0x13a0f0;

label_0x13a09c: ;

label_0x13a0a0: ;
    if ((*DYVal(v8)) == (*&local_0xd0)) goto label_0x13a0b0;
    r94 = DYCallSDK(objc_enumerationMutation, r92);

label_0x13a0b0: ;
    r95 = DYMsg(r87, @selector(contentView));
    r96 = DYMsg(r95, @selector(addSubview:), v8[0]);
    if ((0 + 1) < r93) goto label_0x13a0a0;
    r97 = DYMsg(r92, @selector(countByEnumeratingWithState:objects:count:), &local_0x170, &local_0x2e8, 16);
    if (r97) goto label_0x13a09c;
    r98 = DYMsg(r87, @selector(layer));
    r99 = DYMsg(r98, @selector(addSublayer:), ((TKKSGlassCardView *)(id)DYVal(r83))->_rimBorderLayer);
    r83[1] = r87;
    r100 = DYMsg(r83[1], @selector(removeFromSuperview));
    goto label_0x13a194;

label_0x13a144: ;
    if (!((TKKSGlassCardView *)(id)DYVal(r83))->_glassTintColor) goto label_0x13a160;
    r101 = DYMsg(r85, @selector(setTintColor:), ((TKKSGlassCardView *)(id)DYVal(r83))->_glassTintColor);
    goto label_0x13a18c;

label_0x13a160: ;
    if (!(*&local_0xd0)) goto label_0x13a18c;
    r102 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r103 = DYMsg(r85, @selector(setTintColor:), r102);

label_0x13a198: ;
    ((TKKSGlassCardView *)(id)DYVal(r83))->_mountedUntintedClearEffect = 1;
    r104 = DYMsg(r83[1], @selector(layer));
    r105 = DYMsg(r104, @selector(setMasksToBounds:), 0);
    r106 = DYMsg(r83[1], @selector(layer));
    r107 = DYMsg(r106, @selector(setCornerRadius:), 0.0);
    r108 = DYMsg(r83[1], @selector(setCornerConfiguration:), r47);
    if (!r85) goto label_0x13a1fc;
    r109 = DYMsg(r83[1], @selector(setEffect:), r85);

label_0x13a1fc: ;
    if ((0 & 1)) goto label_0x13a274;
    r110 = DYMsg(r83[1], @selector(effect));
    r111 = DYMsg(objc_getClass("TKKSRuntime"), @selector(safeIntegerFrom:selectors:defaultValue:), r110, @[@"style"], -1);
    r112 = DYMsg(r83[1], @selector(bounds));
    r113 = DYCallSDK(NSStringFromCGSize, r112, r110, @[@"style"]);
    r114 = DYMsg(objc_getClass("TKKSRuntime"), @selector(log:), @"DYMsg(ChatDockMaterial, @selector(r72)) requested=%ld mountedStyle=%ld size=%@");

label_0x13a274: ;
    r115 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r83))->_tintOverlayView, @selector(setHidden:), 1);
    r116 = DYMsg(((TKKSGlassCardView *)(id)DYVal(r83))->_rimBorderLayer, @selector(setOpacity:), 1);
    r117 = DYMsg(r83, @selector(layer));
    r118 = DYMsg(r117, @selector(setShadowOpacity:), 1);
    if (g_data_0x88b9c0 != -1) goto label_0x13a31c;
    if (stack_chk_guard != g_data_0x88b9c0) goto label_0x13a330;
    return;

label_0x13a31c: ;
    r119 = DYCallSDK(dispatch_once, 0x88b9c0, &local_0x148);
    goto label_0x13a2f8;

label_0x13a330: ;
    goto label_0x13a350;
    goto label_0x13a350;
    goto label_0x13a35c;
    r120 = __Unwind_Resume(&local_0x1e0);

label_0x139504: ;
label_0x1395e8: ;
label_0x139630: ;
label_0x139640: ;
label_0x139994: ;
label_0x1399d0: ;
label_0x139a04: ;
label_0x139b3c: ;
label_0x139bd4: ;
label_0x139ca0: ;
label_0x139cd8: ;
label_0x139cf4: ;
label_0x139dbc: ;
label_0x139e38: ;
label_0x139e84: ;
label_0x139efc: ;
label_0x139f14: ;
label_0x13a0f0: ;
label_0x13a18c: ;
label_0x13a194: ;
label_0x13a2f8: ;
label_0x13a300: ;
label_0x13a350: ;
label_0x13a35c: ;
    return;
}

// [0x13a360..0x13a38c]
- (void)setCornerRadius:(double)cornerRadius {
    DYVal r1;
    self->_cornerRadius = cornerRadius;
    r1 = DYMsg(self, @selector(refreshGlassAppearance));
    DYMsg(self, @selector(setNeedsLayout));
    return;
}

// [0x13a38c..0x13a3c8]
- (void)setCapsuleShape:(BOOL)capsuleShape {
    DYVal r1;
    DYVal v0, v8, w2;
    if (self->_capsuleShape != capsuleShape) goto label_0x13a3a4;
    return;

label_0x13a3a4: ;
    v0[v8] = w2;
    r1 = DYMsg(v0, @selector(refreshGlassAppearance));
    DYMsg(v0, @selector(setNeedsLayout));
    return;
}

// [0x13a3c8..0x13a3d8]
- (void)setTintAlpha:(double)tintAlpha {
    self->_tintAlpha = tintAlpha;
    return;
}

// [0x13a3d8..0x13a3e4]
- (void)setInteractiveGlass:(BOOL)interactiveGlass {
    self->_interactiveGlass = interactiveGlass;
    return;
}

// [0x13a3e4..0x13a400]
- (void)setPrefersClearGlass:(BOOL)prefersClearGlass {
    self->_prefersClearGlass = prefersClearGlass;
    return;
}

// [0x13a400..0x13a454]
- (void)setCustomBlurFraction:(double)customBlurFraction {
    DYVal v0, v8;
    double d0 = 0.0;
    if (self->_customBlurFraction <= 0.005) goto label_0x13a44c;
    return;

label_0x13a44c: ;
    v0[v8] = d0;
    DYMsg(v0, @selector(refreshGlassAppearance));
    return;
}

// [0x13a454..0x13a488]
- (void)setGlassTintColor:(id)glassTintColor {
    self->_glassTintColor = glassTintColor;
    DYMsg(self, @selector(refreshGlassAppearance));
    return;
}

// [0x13a488..0x13a4a4]
- (void)setUsesUntintedClearGlass:(BOOL)usesUntintedClearGlass {
    self->_usesUntintedClearGlass = usesUntintedClearGlass;
    return;
}

// [0x13a4a4..0x13a658]
- (void)ensureReadabilityFillViewIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (self->_readabilityFillColor) goto label_0x13a4dc;
    if (!self->_readabilityBorderColor) goto label_0x13a578;

label_0x13a4dc: ;
    if (self->_readabilityFillView) goto label_0x13a580;
    r1 = DYMsg(self->_blurView, @selector(bounds));
    r2 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    self->_readabilityFillView = r2;
    r3 = DYMsg(self->_readabilityFillView, @selector(setUserInteractionEnabled:), 0);
    r4 = DYMsg(self->_readabilityFillView, @selector(layer));
    r5 = DYMsg(r4, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r6 = DYMsg(self->_readabilityFillView, @selector(layer));
    r7 = DYMsg(r6, @selector(setCornerRadius:), d0);
    r8 = DYMsg(self->_blurView, @selector(contentView));
    r9 = DYMsg(r8, @selector(insertSubview:belowSubview:), self->_readabilityFillView, self->_contentView);
    goto label_0x13a580;

label_0x13a578: ;

label_0x13a580: ;
    if (!self->_readabilityFillView) goto label_0x13a598;
    if (!self->_readabilityFillColor) goto label_0x13a5a0;
    goto label_0x13a5b4;

label_0x13a598: ;
    return;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(self->_readabilityFillView, @selector(setBackgroundColor:), r10);
    if (self->_readabilityFillColor) goto label_0x13a5c0;

label_0x13a5c0: ;
    r12 = DYMsg(self->_readabilityFillView, @selector(layer));
    r13 = DYMsg(r12, @selector(setBorderWidth:), 1);
    if (!self->_readabilityBorderColor) goto label_0x13a608;
    r14 = DYMsg(self->_readabilityBorderColor, @selector(CGColor));
    goto label_0x13a60c;

label_0x13a608: ;

label_0x13a60c: ;
    r15 = DYMsg(self->_readabilityFillView, @selector(layer));
    r16 = DYMsg(r15, @selector(setBorderColor:), 0);
    if (!self->_readabilityFillColor) goto label_0x13a634;
    goto label_0x13a640;

label_0x13a634: ;

label_0x13a640: ;
    DYMsg(self->_readabilityFillView, @selector(setHidden:), v2);
    return;

label_0x13a5a0: ;
label_0x13a5b4: ;
    return;
}

// [0x13a658..0x13a6a8]
- (void)setReadabilityFillColor:(id)readabilityFillColor {
    DYVal r1, r2;
    if (self->_readabilityFillColor == readabilityFillColor) goto label_0x13a69c;
    r1 = DYMsg(self->_readabilityFillColor, @selector(isEqual:), readabilityFillColor);
    if ((r1 & 1)) goto label_0x13a69c;
    self->_readabilityFillColor = readabilityFillColor;
    r2 = DYMsg(self, @selector(ensureReadabilityFillViewIfNeeded));

label_0x13a69c: ;
    return;
}

// [0x13a6a8..0x13a6f8]
- (void)setReadabilityBorderColor:(id)readabilityBorderColor {
    DYVal r1, r2;
    if (self->_readabilityBorderColor == readabilityBorderColor) goto label_0x13a6ec;
    r1 = DYMsg(self->_readabilityBorderColor, @selector(isEqual:), readabilityBorderColor);
    if ((r1 & 1)) goto label_0x13a6ec;
    self->_readabilityBorderColor = readabilityBorderColor;
    r2 = DYMsg(self, @selector(ensureReadabilityFillViewIfNeeded));

label_0x13a6ec: ;
    return;
}

// [0x13a6f8..0x13a788]
- (void)setOrbitalRimEnabled:(BOOL)orbitalRimEnabled {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0, v2, v8, w2;
    if (self->_orbitalRimEnabled != orbitalRimEnabled) goto label_0x13a710;
    return;

label_0x13a710: ;
    v0[v8] = w2;
    if (!w2) goto label_0x13a778;
    if (((TKKSGlassCardView *)(id)DYVal(v0))->_orbitalRim) goto label_0x13a778;
    r1 = DYMsg(DYMsg(objc_getClass("TKKSOrbitalRimGlowView"), @selector(alloc)), @selector(initWithCornerRadius:), v2);
    ((TKKSGlassCardView *)(id)DYVal(v0))->_orbitalRim = r1;
    r2 = DYMsg(((TKKSGlassCardView *)(id)DYVal(v0))->_orbitalRim, @selector(setAlpha:), 0.92);
    r3 = DYMsg(((TKKSGlassCardView *)(id)DYVal(v0))->_orbitalRim, @selector(setUserInteractionEnabled:), 0);
    r4 = DYMsg(((TKKSGlassCardView *)(id)DYVal(v0))->_orbitalRim, @selector(setAccessibilityElementsHidden:), 1);
    r5 = DYMsg(v0, @selector(addSubview:), ((TKKSGlassCardView *)(id)DYVal(v0))->_orbitalRim);

label_0x13a778: ;
    DYMsg(v0, @selector(syncOrbitalRim));
    return;
}

// [0x13a788..0x13a7d0]
- (void)setHidden:(BOOL)hidden {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(isHidden));
    if (hidden == r1) goto label_0x13a7c8;
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSGlassCardView")), @selector(setHidden:), hidden);
    r3 = DYMsg(self, @selector(syncOrbitalRim));

label_0x13a7c8: ;
    return;
}

// [0x13a7d0..0x13a8a4]
- (void)syncOrbitalRim {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30, v4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!self->_orbitalRim) goto label_0x13a898;
    r1 = DYMsg(self->_orbitalRim, @selector(frame));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectEqualToRect, r2, v30);
    if ((r3 & 1)) goto label_0x13a814;
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYMsg(self->_orbitalRim, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x13a814: ;
    if (self->_capsuleShape != 1) goto label_0x13a834;
    r6 = DYMsg(self, @selector(bounds));
    r7 = DYCallSDK(CGRectGetHeight, r6);
    goto label_0x13a840;

label_0x13a834: ;
    r8 = DYMsg(self->_orbitalRim, @selector(setCornerRadius:), self->_cornerRadius);
    r9 = DYMsg(self, @selector(bringSubviewToFront:), self->_orbitalRim);
    if (self->_orbitalRimEnabled != 1) goto label_0x13a864;
    r10 = DYMsg(self, @selector(isHidden));
    goto label_0x13a868;

label_0x13a864: ;

label_0x13a868: ;
    r11 = DYMsg(self, @selector(traitCollection));
    r12 = DYMsg(r11, @selector(userInterfaceStyle));
    r13 = DYMsg(self->_orbitalRim, @selector(syncWithEnabled:speed:lightBackdrop:), 0, (r12 == 1), v4);

label_0x13a898: ;
    return;

label_0x13a840: ;
    return;
}

// [0x13a8a4..0x13a918]
- (void)didMoveToWindow {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSGlassCardView")), @selector(didMoveToWindow));
    if (self->_usesUntintedClearGlass != 1) goto label_0x13a910;
    self->_mountedUntintedClearEffect = 0;
    self->_hasAppliedGlass = 0;
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x13a910;
    r3 = DYMsg(self, @selector(setNeedsLayout));

label_0x13a910: ;
    return;
}

// [0x13a918..0x13ab9c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x0, local_0x58;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSGlassCardView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self->_blurView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    if (self->_usesUntintedClearGlass != 1) goto label_0x13a978;
    if ((self->_hasAppliedGlass & 1)) goto label_0x13a978;
    r4 = DYMsg(self, @selector(refreshGlassAppearance));

label_0x13a978: ;
    if (self->_customBlurFraction < 0.0) goto label_0x13aa74;
    if (DYCallSDK(NSClassFromString, @"UIGlassEffect")) goto label_0x13aa74;
    if (self->_customBlurFraction <= 0.02) goto label_0x13a9dc;
    r5 = DYMsg(self->_blurView, @selector(subviews));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r6) goto label_0x13aa70;

label_0x13aa08: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x13aa18;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = DYMsg(self->_blurView, @selector(contentView));
    if ((*DYVal(v8))[0] == r8) goto label_0x13aa54;
    r9 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d10 <= d9) goto label_0x13aa58;
    r10 = DYMsg((*DYVal(v8))[0], @selector(setAlpha:), d0);
    goto label_0x13aa58;
    if ((0 + 1) < r6) goto label_0x13aa0c;
    r11 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r11) goto label_0x13aa08;
    r12 = DYMsg(self->_blurView, @selector(bounds));
    r13 = DYMsg(self->_tintOverlayView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r14 = DYMsg(self->_tintOverlayView, @selector(layer));
    r15 = DYMsg(r14, @selector(setCornerRadius:), d0);
    r16 = DYMsg(self->_blurView, @selector(bounds));
    r17 = DYMsg(self->_readabilityFillView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r18 = DYMsg(self->_readabilityFillView, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), d0);
    r20 = DYMsg(self->_blurView, @selector(bounds));
    r21 = DYMsg(self->_contentView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r22 = DYMsg(self->_blurView, @selector(bounds));
    r23 = DYMsg(self->_rimBorderLayer, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r24 = DYMsg(self->_blurView, @selector(bounds));
    r25 = DYCallSDK(CGRectInset, r24, &local_0x0, &local_0x58);
    r26 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), &local_0x0, &local_0x58);
    r27 = DYMsg(r26, @selector(CGPath));
    r28 = DYMsg(self->_rimMaskLayer, @selector(setPath:), r27);
    r29 = DYMsg(self, @selector(syncOrbitalRim));
    r30 = DYMsg(self, @selector(bounds));
    r31 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), r27, &local_0x58);
    r32 = DYMsg(r31, @selector(CGPath));
    r33 = DYMsg(self, @selector(layer));
    r34 = DYMsg(r33, @selector(setShadowPath:), r32);
    if (stack_chk_guard != 0) goto label_0x13ab98;
    return;

label_0x13ab98: ;

label_0x13a9dc: ;
label_0x13aa0c: ;
label_0x13aa18: ;
label_0x13aa54: ;
label_0x13aa58: ;
label_0x13aa70: ;
label_0x13aa74: ;
    return;
}

// [0x13ab9c..0x13aba8]
- (id)blurView {
    return self->_blurView;
}

// [0x13aba8..0x13abd4]
- (void)setBlurView:(id)blurView {
    self->_blurView = blurView;
    return;
}

// [0x13abd4..0x13abe0]
- (id)contentView {
    return self->_contentView;
}

// [0x13abe0..0x13ac0c]
- (void)setContentView:(id)contentView {
    self->_contentView = contentView;
    return;
}

// [0x13ac0c..0x13ac18]
- (double)cornerRadius {
    return self->_cornerRadius;
}

// [0x13ac18..0x13ac24]
- (BOOL)capsuleShape {
    return self->_capsuleShape;
}

// [0x13ac24..0x13ac30]
- (double)tintAlpha {
    return self->_tintAlpha;
}

// [0x13ac30..0x13ac3c]
- (BOOL)interactiveGlass {
    return self->_interactiveGlass;
}

// [0x13ac3c..0x13ac48]
- (BOOL)prefersClearGlass {
    return self->_prefersClearGlass;
}

// [0x13ac48..0x13ac54]
- (BOOL)usesUntintedClearGlass {
    return self->_usesUntintedClearGlass;
}

// [0x13ac54..0x13ac60]
- (BOOL)orbitalRimEnabled {
    return self->_orbitalRimEnabled;
}

// [0x13ac60..0x13ac6c]
- (id)glassTintColor {
    return self->_glassTintColor;
}

// [0x13ac6c..0x13ac78]
- (id)readabilityFillColor {
    return self->_readabilityFillColor;
}

// [0x13ac78..0x13ac84]
- (id)readabilityBorderColor {
    return self->_readabilityBorderColor;
}

// [0x13ac84..0x13ac90]
- (id)cardMaterialKey {
    return self->_cardMaterialKey;
}

// [0x13ac90..0x13ac9c]
- (double)customBlurFraction {
    return self->_customBlurFraction;
}

// [0x13ac9c..0x13aca8]
- (id)tintOverlayView {
    return self->_tintOverlayView;
}

// [0x13aca8..0x13acd4]
- (void)setTintOverlayView:(id)tintOverlayView {
    self->_tintOverlayView = tintOverlayView;
    return;
}

// [0x13acd4..0x13ace0]
- (id)readabilityFillView {
    return self->_readabilityFillView;
}

// [0x13ace0..0x13ad0c]
- (void)setReadabilityFillView:(id)readabilityFillView {
    self->_readabilityFillView = readabilityFillView;
    return;
}

// [0x13ad0c..0x13ad18]
- (id)rimBorderLayer {
    return self->_rimBorderLayer;
}

// [0x13ad18..0x13ad44]
- (void)setRimBorderLayer:(id)rimBorderLayer {
    self->_rimBorderLayer = rimBorderLayer;
    return;
}

// [0x13ad44..0x13ad50]
- (id)rimMaskLayer {
    return self->_rimMaskLayer;
}

// [0x13ad50..0x13ad7c]
- (void)setRimMaskLayer:(id)rimMaskLayer {
    self->_rimMaskLayer = rimMaskLayer;
    return;
}

// [0x13ad7c..0x13ad88]
- (id)orbitalRim {
    return self->_orbitalRim;
}

// [0x13ad88..0x13adb4]
- (void)setOrbitalRim:(id)orbitalRim {
    self->_orbitalRim = orbitalRim;
    return;
}

// [0x13adb4..0x13adc0]
- (id)cardMatLongPress {
    return self->_cardMatLongPress;
}

// [0x13adc0..0x13adec]
- (void)setCardMatLongPress:(id)cardMatLongPress {
    self->_cardMatLongPress = cardMatLongPress;
    return;
}

// [0x13adec..0x13adf8]
- (id)frostAnimator {
    return self->_frostAnimator;
}

// [0x13adf8..0x13ae24]
- (void)setFrostAnimator:(id)frostAnimator {
    self->_frostAnimator = frostAnimator;
    return;
}

// [0x13ae24..0x13ae30]
- (BOOL)hasAppliedGlass {
    return self->_hasAppliedGlass;
}

// [0x13ae30..0x13ae3c]
- (void)setHasAppliedGlass:(BOOL)hasAppliedGlass {
    self->_hasAppliedGlass = hasAppliedGlass;
    return;
}

// [0x13ae3c..0x13ae48]
- (NSInteger)appliedMode {
    return self->_appliedMode;
}

// [0x13ae48..0x13ae54]
- (void)setAppliedMode:(NSInteger)appliedMode {
    self->_appliedMode = appliedMode;
    return;
}

// [0x13ae54..0x13ae60]
- (NSInteger)appliedCardOverride {
    return self->_appliedCardOverride;
}

// [0x13ae60..0x13ae6c]
- (void)setAppliedCardOverride:(NSInteger)appliedCardOverride {
    self->_appliedCardOverride = appliedCardOverride;
    return;
}

// [0x13ae6c..0x13ae78]
- (NSInteger)appliedFrostTone {
    return self->_appliedFrostTone;
}

// [0x13ae78..0x13ae84]
- (void)setAppliedFrostTone:(NSInteger)appliedFrostTone {
    self->_appliedFrostTone = appliedFrostTone;
    return;
}

// [0x13ae84..0x13ae90]
- (NSInteger)appliedFrostBlurPct {
    return self->_appliedFrostBlurPct;
}

// [0x13ae90..0x13ae9c]
- (void)setAppliedFrostBlurPct:(NSInteger)appliedFrostBlurPct {
    self->_appliedFrostBlurPct = appliedFrostBlurPct;
    return;
}

// [0x13ae9c..0x13aea8]
- (double)appliedCornerRadius {
    return self->_appliedCornerRadius;
}

// [0x13aea8..0x13aeb4]
- (void)setAppliedCornerRadius:(double)appliedCornerRadius {
    self->_appliedCornerRadius = appliedCornerRadius;
    return;
}

// [0x13aeb4..0x13aec0]
- (BOOL)appliedCapsuleShape {
    return self->_appliedCapsuleShape;
}

// [0x13aec0..0x13aecc]
- (void)setAppliedCapsuleShape:(BOOL)appliedCapsuleShape {
    self->_appliedCapsuleShape = appliedCapsuleShape;
    return;
}

// [0x13aecc..0x13aed8]
- (double)appliedTintAlpha {
    return self->_appliedTintAlpha;
}

// [0x13aed8..0x13aee4]
- (void)setAppliedTintAlpha:(double)appliedTintAlpha {
    self->_appliedTintAlpha = appliedTintAlpha;
    return;
}

// [0x13aee4..0x13aef0]
- (BOOL)appliedInteractive {
    return self->_appliedInteractive;
}

// [0x13aef0..0x13aefc]
- (void)setAppliedInteractive:(BOOL)appliedInteractive {
    self->_appliedInteractive = appliedInteractive;
    return;
}

// [0x13aefc..0x13af08]
- (BOOL)appliedUntintedClearGlass {
    return self->_appliedUntintedClearGlass;
}

// [0x13af08..0x13af14]
- (void)setAppliedUntintedClearGlass:(BOOL)appliedUntintedClearGlass {
    self->_appliedUntintedClearGlass = appliedUntintedClearGlass;
    return;
}

// [0x13af14..0x13af20]
- (BOOL)mountedUntintedClearEffect {
    return self->_mountedUntintedClearEffect;
}

// [0x13af20..0x13af2c]
- (void)setMountedUntintedClearEffect:(BOOL)mountedUntintedClearEffect {
    self->_mountedUntintedClearEffect = mountedUntintedClearEffect;
    return;
}

// [0x13af2c..0x13af38]
- (id)appliedGlassTintColor {
    return self->_appliedGlassTintColor;
}

// [0x13af38..0x13af64]
- (void)setAppliedGlassTintColor:(id)appliedGlassTintColor {
    self->_appliedGlassTintColor = appliedGlassTintColor;
    return;
}

// [0x13af64..0x13af70]
- (double)appliedCustomBlurFraction {
    return self->_appliedCustomBlurFraction;
}

// [0x13af70..0x13af7c]
- (void)setAppliedCustomBlurFraction:(double)appliedCustomBlurFraction {
    self->_appliedCustomBlurFraction = appliedCustomBlurFraction;
    return;
}


@end
