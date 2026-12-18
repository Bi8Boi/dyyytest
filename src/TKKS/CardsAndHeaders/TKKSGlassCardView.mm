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
    r1 = [arg0[0x20]->_dimView setAlpha:1];
    r2 = [arg0[0x20]->_sheet setTransform:&local_0x0];
    return r2;
}

// [0x138758..0x1387e0] // Refs: NSString
DYVal hook_or_fn_0x138758(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x20)) goto label_0x1387d4;
    *(arg0 + 0x20)->_blurPct = arg1;
    r1 = [NSString stringWithFormat:@"%ld%%"];
    r2 = [*(arg0 + 0x20)->_blurValLbl setText:r1];
    r3 = [(id)*(arg0 + 0x20) targetCard];
    r4 = [(id)r3 saveCardFrostBlurPct:arg1];

label_0x1387d4: ;
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSGlassCardView

@implementation TKKSGlassCardView

// [0x1387e0..0x1387f0]
- (id)initWithFrame:(CGRect)frame {
    DYVal v3;
    return [self initWithCornerRadius:frame tintAlpha:v3];
}

// [0x1387f0..0x138898]
- (id)initWithCornerRadius:(double)cornerRadius tintAlpha:(double)tintAlpha {
    DYVal r1, r2, r3, r4;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super initWithFrame:CGRectMake(cornerRadius, tintAlpha, d2, d3)];
    if (!r1) goto label_0x138884;
    r1->_cornerRadius = d9;
    r1->_tintAlpha = d8;
    r1->_interactiveGlass = 0;
    r1->_customBlurFraction = 0xbff0000000000000;
    r1->_appliedCustomBlurFraction = 0xbff0000000000000;
    r2 = [(id)r1 setupGlassLayers];
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 addObserver:r1 selector:@selector(refreshGlassAppearance) name:@"TKKSConfigDidChangeNotification" object:0];

label_0x138884: ;
    return r1;
}

// [0x138898..0x138900]
- (void)dealloc {
    DYVal r1, r2, r3, r4;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    if (!self->_frostAnimator) goto label_0x1388e4;
    r3 = [self->_frostAnimator stopAnimation:1];
    self->_frostAnimator = 0;
    r4 = [super dealloc];
    return;

label_0x1388e4: ;
    return;
}

// [0x138900..0x1389c8]
- (void)setCardMaterialKey:(id)cardMaterialKey {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2;
    r1 = [self->_cardMaterialKey isEqualToString:cardMaterialKey];
    if ((r1 & 1)) goto label_0x1389bc;
    r2 = cardMaterialKey.copy;
    self->_cardMaterialKey = r2;
    r3 = [self->_cardMaterialKey length];
    if (!r3) goto label_0x13898c;
    if (self->_cardMatLongPress) goto label_0x1389a8;
    r4 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleCardMaterialLongPress:)];
    r5 = [(id)r4 setMinimumPressDuration:self];
    r6 = [(id)r4 setDelegate:self];
    r7 = [(id)r4 setCancelsTouchesInView:1];
    r8 = [self addGestureRecognizer:r4];
    goto label_0x13899c;

label_0x13898c: ;
    if (!v2) goto label_0x1389a8;
    r9 = [self removeGestureRecognizer:v2];

label_0x13899c: ;
    self->_cardMatLongPress = 0;

label_0x1389a8: ;
    self->_hasAppliedGlass = 0;
    r10 = [self refreshGlassAppearance];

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
    r1 = shouldReceiveTouch.view;

label_0x138a20: ;
    if (!r1) goto label_0x138b64;
    if (r1 == self) goto label_0x138b64;
    if (r1 == self[v8[0xe8]]) goto label_0x138b64;
    if (r1 == self[v9[0xec]]) goto label_0x138b64;
    r2 = [self[v9[0xec]] contentView];
    if (r1 == r2) goto label_0x138b88;
    r3 = [UIButton class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r3);
    if ((r4 & 1)) goto label_0x138b60;
    r5 = [UISlider class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r5);
    if ((r6 & 1)) goto label_0x138b60;
    r7 = [UISwitch class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r7);
    if ((r8 & 1)) goto label_0x138b60;
    r9 = [UITextField class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r9);
    if ((r10 & 1)) goto label_0x138b60;
    r11 = [UICollectionViewCell class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r11);
    if ((r12 & 1)) goto label_0x138b60;
    r13 = [UITableViewCell class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r13);
    if ((r14 & 1)) goto label_0x138b60;
    r15 = [(id)r1 gestureRecognizers];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r16) goto label_0x138b38;

label_0x138af4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x138b04;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);
    r18 = [UILongPressGestureRecognizer class];
    r19 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r18);
    if (!(r19 & 1)) goto label_0x138b24;
    if ((*v8)[0] != self->_cardMatLongPress) goto label_0x138b5c;
    if ((0 + 1) < r16) goto label_0x138af8;
    r20 = [(id)r15 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r20) goto label_0x138af4;
    r21 = [(id)r1 superview];
    goto label_0x138a20;

label_0x138b60: ;
    if ((*stack_chk_guard) != v8) goto label_0x138b90;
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
    r1 = [UIPanGestureRecognizer class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, shouldRecognizeSimultaneouslyWithGestureRecognizer, r1, gestureRecognizer, shouldRecognizeSimultaneouslyWithGestureRecognizer);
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
    r1 = [self->_cardMaterialKey length];
    if (!r1) goto label_0x138c58;
    r2 = [@"DYInsCardMatMode_" stringByAppendingString:self->_cardMaterialKey];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 integerForKey:r2];
    goto label_0x138c5c;

label_0x138c58: ;

label_0x138c5c: ;
    return 0;
}

// [0x138c68..0x138cdc] // Keys: DYInsCardMatTone_
- (NSInteger)savedCardFrostTone {
    DYVal r1, r2, r3, r4;
    r1 = [self->_cardMaterialKey length];
    if (!r1) goto label_0x138ccc;
    r2 = [@"DYInsCardMatTone_" stringByAppendingString:self->_cardMaterialKey];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 integerForKey:r2];
    goto label_0x138cd0;

label_0x138ccc: ;

label_0x138cd0: ;
    return 0;
}

// [0x138cdc..0x138d7c] // Keys: DYInsCardMatBlur_
- (NSInteger)savedCardFrostBlurPct {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self->_cardMaterialKey length];
    if (!r1) goto label_0x138d5c;
    r2 = [@"DYInsCardMatBlur_" stringByAppendingString:self->_cardMaterialKey];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 objectForKey:r2];
    if (!r4) goto label_0x138d64;
    r5 = [(id)r4 integerValue];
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
    r1 = [self->_cardMaterialKey length];
    if (!r1) goto label_0x138e04;
    r2 = [@"DYInsCardMatMode_" stringByAppendingString:self->_cardMaterialKey];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 setInteger:saveCardMaterialMode forKey:r2];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 synchronize];
    r7 = [TKKSConfig shared];
    r8 = [(id)r7 notifyChange];
    return;

label_0x138e04: ;
    return;
}

// [0x138e0c..0x138e9c] // Keys: DYInsCardMatTone_
- (void)saveCardFrostTone:(NSInteger)saveCardFrostTone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self->_cardMaterialKey length];
    if (!r1) goto label_0x138e94;
    r2 = [@"DYInsCardMatTone_" stringByAppendingString:self->_cardMaterialKey];
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 setInteger:saveCardFrostTone forKey:r2];
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 synchronize];
    r7 = [TKKSConfig shared];
    r8 = [(id)r7 notifyChange];
    return;

label_0x138e94: ;
    return;
}

// [0x138e9c..0x138f44] // Keys: DYInsCardMatBlur_
- (void)saveCardFrostBlurPct:(NSInteger)saveCardFrostBlurPct {
    DYVal r1, r2, r3, r5, r6, r7, r8, r9, tmp4;
    r1 = [self->_cardMaterialKey length];
    if (!r1) goto label_0x138f3c;
    r2 = [@"DYInsCardMatBlur_" stringByAppendingString:self->_cardMaterialKey];
    r3 = NSUserDefaults.standardUserDefaults;
    tmp4 = ((((saveCardFrostBlurPct > 10) ? saveCardFrostBlurPct : 10) < 0x64) ? ((saveCardFrostBlurPct > 10) ? saveCardFrostBlurPct : 10) : 100);
    r5 = [(id)r3 setInteger:tmp4 forKey:r2];
    r6 = NSUserDefaults.standardUserDefaults;
    r7 = [(id)r6 synchronize];
    r8 = [TKKSConfig shared];
    r9 = [(id)r8 notifyChange];
    return;

label_0x138f3c: ;
    return;
}

// [0x138f44..0x139074]
- (id)topHostViewControllerForCardMenu {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [self nextResponder];
    if (!r1) goto label_0x138fa0;

label_0x138f74: ;
    r2 = [UIViewController class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
    if ((r3 & 1)) goto label_0x13900c;
    r4 = [(id)r1 nextResponder];
    if (r4) goto label_0x138f74;

label_0x138fa0: ;
    r5 = [self window];
    r6 = [(id)r5 rootViewController];
    r7 = [(id)r6 presentedViewController];
    if (!r7) goto label_0x139068;
    r8 = [(id)r6 presentedViewController];
    r9 = [(id)r8 isBeingDismissed];
    if ((r9 & 1)) goto label_0x139068;
    r10 = [(id)r6 presentedViewController];
    goto label_0x138fc0;

label_0x139014: ;
    r11 = [(id)r7 presentedViewController];
    if (!r11) goto label_0x139064;
    r12 = [(id)r7 presentedViewController];
    r13 = [(id)r12 isBeingDismissed];
    if ((r13 & 1)) goto label_0x139064;
    r14 = [(id)r7 presentedViewController];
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
    r1 = [self->_cardMaterialKey length];
    if (!r1) goto label_0x1390f8;
    r2 = [self topHostViewControllerForCardMenu];
    if (!r2) goto label_0x1390ec;
    r3 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r4 = [(id)r3 impactOccurred];
    r5 = [[TKKSInsCardMaterialSheetVC alloc] init];
    r6 = [(id)r5 setTargetCard:self];
    r7 = [(id)r5 setModalPresentationStyle:5];
    r8 = [(id)r5 setModalTransitionStyle:2];
    r9 = [(id)r2 presentViewController:r5 animated:0 completion:0];

label_0x1390ec: ;
    return;

label_0x1390f8: ;
    return;
}

// [0x139100..0x139130]
- (void)handleCardMaterialLongPress:(id)handleCardMaterialLongPress {
    DYVal r1;
    r1 = [handleCardMaterialLongPress state];
    if (r1 != 1) goto label_0x139128;
    [self presentCardMaterialSheet];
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
    r1 = [UIColor clearColor];
    r2 = [self setBackgroundColor:r1];
    r3 = [UIColor colorWithRed:r1 green:v3 blue:v4 alpha:v5];
    r4 = [(id)r3 CGColor];
    r5 = [self layer];
    r6 = [(id)r5 setShadowColor:r4];
    r7 = [self layer];
    r8 = [(id)r7 setShadowOpacity:r4];
    r9 = [self layer];
    r10 = [(id)r9 setShadowRadius:r4];
    r11 = [self layer];
    r12 = [(id)r11 setShadowOffset:r4];
    r13 = [[UIVisualEffectView alloc] initWithEffect:0];
    self->_blurView = r13;
    r14 = [self->_blurView layer];
    r15 = [(id)r14 setCornerRadius:0.0];
    r16 = [self->_blurView layer];
    r17 = [(id)r16 setMasksToBounds:1];
    r18 = [self->_blurView layer];
    r19 = [(id)r18 setCornerCurve:(*kCACornerCurveContinuous)];
    r20 = [self addSubview:self->_blurView];
    r21 = [[UIView alloc] init];
    self->_tintOverlayView = r21;
    r22 = [self->_tintOverlayView setUserInteractionEnabled:0];
    r23 = [self->_tintOverlayView layer];
    r24 = [(id)r23 setCornerRadius:0.0];
    r25 = [self->_tintOverlayView setClipsToBounds:1];
    r26 = [self->_tintOverlayView layer];
    r27 = [(id)r26 setCornerCurve:(*kCACornerCurveContinuous)];
    r28 = [self->_blurView contentView];
    r29 = [(id)r28 addSubview:self->_tintOverlayView];
    r30 = [[UIView alloc] init];
    self->_contentView = r30;
    r31 = [UIColor clearColor];
    r32 = [self->_contentView setBackgroundColor:r31];
    r33 = [self->_blurView contentView];
    r34 = [(id)r33 addSubview:self->_contentView];
    r35 = CAGradientLayer.layer;
    self->_rimBorderLayer = r35;
    r36 = [UIColor colorWithWhite:self->_contentView alpha:v3];
    r37 = [(id)r36 CGColor];
    r38 = [UIColor colorWithWhite:self->_contentView alpha:v3];
    r39 = [(id)r38 CGColor];
    r40 = [UIColor colorWithWhite:self->_contentView alpha:v3];
    r41 = [(id)r40 CGColor];
    r42 = [NSArray arrayWithObjects:&local_0x0 count:3];
    r43 = [self->_rimBorderLayer setColors:r42];
    r44 = [self->_rimBorderLayer setStartPoint:r42];
    r45 = [self->_rimBorderLayer setEndPoint:r42];
    r46 = CAShapeLayer.layer;
    self->_rimMaskLayer = r46;
    r47 = [UIColor clearColor];
    r48 = [(id)r47 CGColor];
    r49 = [self->_rimMaskLayer setFillColor:r48];
    r50 = [UIColor whiteColor];
    r51 = [(id)r50 CGColor];
    r52 = [self->_rimMaskLayer setStrokeColor:r51];
    r53 = [self->_rimMaskLayer setLineWidth:r51];
    r54 = [self->_rimBorderLayer setMask:self->_rimMaskLayer];
    r55 = [self->_blurView layer];
    r56 = [(id)r55 addSublayer:self->_rimBorderLayer];
    r57 = [self refreshGlassAppearance];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x139494;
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
    r1 = [self savedCardMaterialMode];
    if (r1 != 1) goto label_0x1394e0;
    r2 = [self savedCardFrostTone];
    r3 = [self savedCardFrostBlurPct];
    goto label_0x1394ec;

label_0x1394e0: ;

label_0x1394ec: ;
    if (!(self->_prefersClearGlass & 1)) goto label_0x139504;
    goto label_0x139520;
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 liquidGlassMode];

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
    if (self[v11[0x40]] != self[(*v11)]) goto label_0x139e34;
    r6 = [self->_blurView effect];
    goto label_0x139e38;

label_0x1395d0: ;
    r7 = hook_or_fn_0x038560(self[v10[0x104]], 26, 0, 0);
    if (!r7) goto label_0x139658;
    if ((v27 & 1)) goto label_0x139658;
    if ((0 & 1)) goto label_0x139658;
    r8 = [self window];
    if (!r8) goto label_0x139630;
    r9 = [self bounds];
    r10 = DY_SDK_CALL(CGRectIsEmpty, r9, 26, 0, 0);
    if (!r10) goto label_0x139640;

label_0x139634: ;
    self->_hasAppliedGlass = 0;
    goto label_0x13a300;
    r11 = [self->_blurView frame];
    r12 = [self bounds];
    r13 = DY_SDK_CALL(CGRectEqualToRect, r12);
    if (!(r13 & 1)) goto label_0x139634;

label_0x139658: ;
    if (self->_appliedGlassTintColor == self[v10[0x104]]) goto label_0x13967c;
    r14 = [self->_appliedGlassTintColor isEqual:self[v10[0x104]]];
    goto label_0x139680;

label_0x13967c: ;

label_0x139680: ;
    if (self->_hasAppliedGlass != 1) goto label_0x1397f8;
    if (r1 == 4) goto label_0x1396c4;
    if (self->_customBlurFraction < 0.0) goto label_0x1399d0;
    if (self->_customBlurFraction hi 0.02) goto label_0x1399d0;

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
    r15 = [self->_frostAnimator stopAnimation:1];
    self->_frostAnimator = 0;

label_0x1398b0: ;
    r16 = [self->_blurView setOverrideUserInterfaceStyle:0];
    if (r1 != 4) goto label_0x139914;
    self->_mountedUntintedClearEffect = 0;
    r17 = [self->_blurView setEffect:0];
    r18 = [self->_tintOverlayView setHidden:1];
    r19 = [self->_rimBorderLayer setOpacity:1];
    r20 = [self layer];
    r21 = [(id)r20 setShadowOpacity:1];
    goto label_0x13a300;

label_0x139914: ;
    if (r1 != 1) goto label_0x139994;
    r20->_mountedUntintedClearEffect = 0;
    tmp22 = (*((r20[self[v10[0x104]]] != 0) ? kCACornerCurveCircular : kCACornerCurveContinuous));
    r23 = [r20->_blurView layer];
    r24 = [(id)r23 setCornerCurve:tmp22];
    r25 = [r20->_tintOverlayView layer];
    r26 = [(id)r25 setCornerCurve:tmp22];
    if (0 != 1) goto label_0x1399ec;
    goto label_0x1399fc;
    r27 = hook_or_fn_0x038560(r25, 26, 0, 0);
    if (!r27) goto label_0x139bd4;
    if (!(r20[tmp22] & 1)) goto label_0x139b84;
    r28 = [UICornerConfiguration capsuleConfigurationWithMaximumRadius:0];
    goto label_0x139bb4;
    r29 = [r20->_blurView effect];
    if (!r29) goto label_0x1397f4;
    goto label_0x1396c8;

label_0x1399ec: ;
    if (0 != 2) goto label_0x139a04;

label_0x1399fc: ;
    r30 = [r20->_blurView setOverrideUserInterfaceStyle:v2];
    r31 = [r20->_blurView layer];
    r32 = [(id)r31 setCornerRadius:d0];
    r33 = [r20->_blurView layer];
    r34 = [(id)r33 setMasksToBounds:1];
    tmp35 = ((0 == 1) ? 13 : ((0 == 2) ? 18 : 8));
    r36 = [UIBlurEffect effectWithStyle:tmp35];
    if (r20->_cornerRadius <= 0.96) goto label_0x139b3c;
    r37 = [r20->_blurView setEffect:0];
    *&local_0x1e0 = /* weak */ r20->_blurView;
    r38 = [[UIViewPropertyAnimator alloc] initWithDuration:3 curve:&local_0x1b0 animations:v4];
    r39 = [(id)r38 setPausesOnCompletion:1];
    r40 = [(id)r38 setFractionComplete:1];
    r20[UICornerConfiguration] = r38;
    goto label_0x139b40;
    r41 = [&local_0x1e0 setEffect:r36];

label_0x139b40: ;
    r42 = [r20->_tintOverlayView setHidden:1];
    r43 = [r20->_rimBorderLayer setOpacity:1];
    r44 = [(id)r20 layer];
    r45 = [(id)r44 setShadowOpacity:1];
    goto label_0x13a300;

label_0x139b84: ;
    r46 = [UICornerRadius fixedRadius:v2];
    r47 = [UICornerConfiguration configurationWithRadius:r46];

label_0x139bb4: ;
    if (v8 != 2) goto label_0x139e24;
    r48 = [r44->_blurView setCornerConfiguration:r47];
    r44[&local_0x1b0[0x18]] = 0;
    r49 = [r44->_blurView layer];
    r50 = [(id)r49 setCornerCurve:(*((r44[r36] != 0) ? kCACornerCurveCircular : kCACornerCurveContinuous))];
    r51 = [r44[(*&local_0x1b0)] layer];
    r52 = [(id)r51 setCornerCurve:(*((r44[r36] != 0) ? kCACornerCurveCircular : kCACornerCurveContinuous))];
    r53 = [r44->_blurView layer];
    r54 = [(id)r53 setCornerRadius:d0];
    r55 = [r44->_blurView layer];
    r56 = [(id)r55 setMasksToBounds:1];
    if (r44->_tintOverlayView >= 0.0) goto label_0x139dbc;
    r57 = [r44->_blurView subviews];
    r58 = [(id)r57 countByEnumeratingWithState:&local_0x90 objects:&local_0x1e8 count:16];
    if (!r58) goto label_0x139cf4;

label_0x139c9c: ;
    if ((*v8) == (*((r44[r36] != 0) ? kCACornerCurveCircular : kCACornerCurveContinuous))) goto label_0x139cac;
    r59 = DY_SDK_CALL(objc_enumerationMutation, r57);

label_0x139cac: ;
    r60 = [r44->_blurView contentView];
    if (((v8[0] == r60) & 1)) goto label_0x139cd8;
    r61 = [v8[0] setAlpha:1];
    if ((0 + 1) < r58) goto label_0x139ca0;
    r62 = [(id)r57 countByEnumeratingWithState:&local_0x90 objects:&local_0x1e8 count:16];
    if (r62) goto label_0x139c9c;
    r63 = [UIBlurEffect effectWithStyle:7];
    r64 = [r44->_blurView setEffect:r63];
    r65 = [r44[(*&local_0x1b0)] setHidden:0];
    r66 = [UIColor colorWithDynamicProvider:&local_0x68];
    r67 = [r44[(*&local_0x1b0)] setBackgroundColor:r66];
    r68 = [r44->_rimBorderLayer setOpacity:r66];
    r69 = [(id)r44 layer];
    r70 = [(id)r69 setShadowOpacity:r66];
    goto label_0x13a300;
    if (1 <= 0.02) goto label_0x139e4c;
    r71 = [UIBlurEffect effectWithStyle:((1 > 0.35) ? 6 : ((1 > 0.72) ? 7 : 8))];
    goto label_0x139e50;

label_0x139e24: ;
    if (!(0 & 1)) goto label_0x139ff4;
    goto label_0x13a198;

label_0x139e34: ;
    goto label_0x1395e8;

label_0x139e4c: ;

label_0x139e50: ;
    r72 = [r69[1] setEffect:0];
    if (d0 ls d9) goto label_0x139e84;
    r73 = [r69[1] subviews];
    r74 = [(id)r73 countByEnumeratingWithState:&local_0x100 objects:&local_0x268 count:16];
    if (!r74) goto label_0x139f14;

label_0x139eb8: ;

label_0x139ebc: ;
    if ((*v8) == (*&local_0xd0)) goto label_0x139ecc;
    r75 = DY_SDK_CALL(objc_enumerationMutation, r73);

label_0x139ecc: ;
    r76 = [r69[1] contentView];
    if (((v8[0] == r76) & 1)) goto label_0x139efc;
    r77 = [v8[0] setAlpha:d0];
    if ((0 + 1) < r74) goto label_0x139ebc;
    r78 = [(id)r73 countByEnumeratingWithState:&local_0x100 objects:&local_0x268 count:16];
    if (r78) goto label_0x139eb8;
    r79 = [r69[(*&local_0x1b0)] setHidden:0];
    r80 = [UIColor colorWithDynamicProvider:&local_0xd0];
    r81 = [r69[(*&local_0x1b0)] setBackgroundColor:r80];
    r82 = [r69->_rimBorderLayer setOpacity:r80];
    r83 = [(id)r69 layer];
    r84 = [(id)r83 setShadowOpacity:r80];
    goto label_0x13a300;

label_0x139ff4: ;
    r85 = [UIGlassEffect effectWithStyle:0];
    r86 = [(id)r85 setInteractive:r83[r80]];
    if (!(0 & 1)) goto label_0x13a144;
    r87 = [[UIVisualEffectView alloc] initWithEffect:r85];
    r88 = [(id)r83 bounds];
    r89 = [(id)r87 setFrame:CGRectMake(d0, d1, d2, d3)];
    r90 = [(id)r83 insertSubview:r87 belowSubview:r83[1]];
    r91 = [r83[1] contentView];
    r92 = [(id)r91 subviews];
    r93 = [(id)r92 countByEnumeratingWithState:&local_0x170 objects:&local_0x2e8 count:16];
    if (!r93) goto label_0x13a0f0;

label_0x13a09c: ;

label_0x13a0a0: ;
    if ((*v8) == (*&local_0xd0)) goto label_0x13a0b0;
    r94 = DY_SDK_CALL(objc_enumerationMutation, r92);

label_0x13a0b0: ;
    r95 = [(id)r87 contentView];
    r96 = [(id)r95 addSubview:v8[0]];
    if ((0 + 1) < r93) goto label_0x13a0a0;
    r97 = [(id)r92 countByEnumeratingWithState:&local_0x170 objects:&local_0x2e8 count:16];
    if (r97) goto label_0x13a09c;
    r98 = [(id)r87 layer];
    r99 = [(id)r98 addSublayer:r83->_rimBorderLayer];
    r83[1] = r87;
    r100 = [r83[1] removeFromSuperview];
    goto label_0x13a194;

label_0x13a144: ;
    if (!r83->_glassTintColor) goto label_0x13a160;
    r101 = [(id)r85 setTintColor:r83->_glassTintColor];
    goto label_0x13a18c;

label_0x13a160: ;
    if (!(*&local_0xd0)) goto label_0x13a18c;
    r102 = [UIColor colorWithWhite:v2 alpha:v3];
    r103 = [(id)r85 setTintColor:r102];

label_0x13a198: ;
    r83->_mountedUntintedClearEffect = 1;
    r104 = [r83[1] layer];
    r105 = [(id)r104 setMasksToBounds:0];
    r106 = [r83[1] layer];
    r107 = [(id)r106 setCornerRadius:0.0];
    r108 = [r83[1] setCornerConfiguration:r47];
    if (!r85) goto label_0x13a1fc;
    r109 = [r83[1] setEffect:r85];

label_0x13a1fc: ;
    if ((0 & 1)) goto label_0x13a274;
    r110 = [r83[1] effect];
    r111 = [TKKSRuntime safeIntegerFrom:r110 selectors:@[@"style"] defaultValue:-1];
    r112 = [r83[1] bounds];
    r113 = DY_SDK_CALL(NSStringFromCGSize, r112, r110, @[@"style"]);
    r114 = [TKKSRuntime log:@"[ChatDockMaterial r72] requested=%ld mountedStyle=%ld size=%@"];

label_0x13a274: ;
    r115 = [r83->_tintOverlayView setHidden:1];
    r116 = [r83->_rimBorderLayer setOpacity:1];
    r117 = [(id)r83 layer];
    r118 = [(id)r117 setShadowOpacity:1];
    if (g_data_0x88b9c0 != -1) goto label_0x13a31c;
    if ((*stack_chk_guard) != g_data_0x88b9c0) goto label_0x13a330;
    return;

label_0x13a31c: ;
    r119 = DY_SDK_CALL(dispatch_once, 0x88b9c0, &local_0x148);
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
    r1 = [self refreshGlassAppearance];
    [self setNeedsLayout];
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
    r1 = [(id)v0 refreshGlassAppearance];
    [(id)v0 setNeedsLayout];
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
    [(id)v0 refreshGlassAppearance];
    return;
}

// [0x13a454..0x13a488]
- (void)setGlassTintColor:(id)glassTintColor {
    self->_glassTintColor = glassTintColor;
    [self refreshGlassAppearance];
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
    r1 = [self->_blurView bounds];
    r2 = [[UIView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    self->_readabilityFillView = r2;
    r3 = [self->_readabilityFillView setUserInteractionEnabled:0];
    r4 = [self->_readabilityFillView layer];
    r5 = [(id)r4 setCornerCurve:(*kCACornerCurveContinuous)];
    r6 = [self->_readabilityFillView layer];
    r7 = [(id)r6 setCornerRadius:d0];
    r8 = [self->_blurView contentView];
    r9 = [(id)r8 insertSubview:self->_readabilityFillView belowSubview:self->_contentView];
    goto label_0x13a580;

label_0x13a578: ;

label_0x13a580: ;
    if (!self->_readabilityFillView) goto label_0x13a598;
    if (!self->_readabilityFillColor) goto label_0x13a5a0;
    goto label_0x13a5b4;

label_0x13a598: ;
    return;
    r10 = [UIColor clearColor];
    r11 = [self->_readabilityFillView setBackgroundColor:r10];
    if (self->_readabilityFillColor) goto label_0x13a5c0;

label_0x13a5c0: ;
    r12 = [self->_readabilityFillView layer];
    r13 = [(id)r12 setBorderWidth:1];
    if (!self->_readabilityBorderColor) goto label_0x13a608;
    r14 = [self->_readabilityBorderColor CGColor];
    goto label_0x13a60c;

label_0x13a608: ;

label_0x13a60c: ;
    r15 = [self->_readabilityFillView layer];
    r16 = [(id)r15 setBorderColor:0];
    if (!self->_readabilityFillColor) goto label_0x13a634;
    goto label_0x13a640;

label_0x13a634: ;

label_0x13a640: ;
    [self->_readabilityFillView setHidden:v2];
    return;

label_0x13a5a0: ;
label_0x13a5b4: ;
    return;
}

// [0x13a658..0x13a6a8]
- (void)setReadabilityFillColor:(id)readabilityFillColor {
    DYVal r1, r2;
    if (self->_readabilityFillColor == readabilityFillColor) goto label_0x13a69c;
    r1 = [self->_readabilityFillColor isEqual:readabilityFillColor];
    if ((r1 & 1)) goto label_0x13a69c;
    self->_readabilityFillColor = readabilityFillColor;
    r2 = [self ensureReadabilityFillViewIfNeeded];

label_0x13a69c: ;
    return;
}

// [0x13a6a8..0x13a6f8]
- (void)setReadabilityBorderColor:(id)readabilityBorderColor {
    DYVal r1, r2;
    if (self->_readabilityBorderColor == readabilityBorderColor) goto label_0x13a6ec;
    r1 = [self->_readabilityBorderColor isEqual:readabilityBorderColor];
    if ((r1 & 1)) goto label_0x13a6ec;
    self->_readabilityBorderColor = readabilityBorderColor;
    r2 = [self ensureReadabilityFillViewIfNeeded];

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
    if (v0->_orbitalRim) goto label_0x13a778;
    r1 = [[TKKSOrbitalRimGlowView alloc] initWithCornerRadius:v2];
    v0->_orbitalRim = r1;
    r2 = [v0->_orbitalRim setAlpha:0.92];
    r3 = [v0->_orbitalRim setUserInteractionEnabled:0];
    r4 = [v0->_orbitalRim setAccessibilityElementsHidden:1];
    r5 = [(id)v0 addSubview:v0->_orbitalRim];

label_0x13a778: ;
    [(id)v0 syncOrbitalRim];
    return;
}

// [0x13a788..0x13a7d0]
- (void)setHidden:(BOOL)hidden {
    DYVal r1, r2, r3;
    r1 = [self isHidden];
    if (hidden == r1) goto label_0x13a7c8;
    r2 = [super setHidden:hidden];
    r3 = [self syncOrbitalRim];

label_0x13a7c8: ;
    return;
}

// [0x13a7d0..0x13a8a4]
- (void)syncOrbitalRim {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v30, v4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!self->_orbitalRim) goto label_0x13a898;
    r1 = [self->_orbitalRim frame];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectEqualToRect, r2, v30);
    if ((r3 & 1)) goto label_0x13a814;
    r4 = [self bounds];
    r5 = [self->_orbitalRim setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x13a814: ;
    if (self->_capsuleShape != 1) goto label_0x13a834;
    r6 = [self bounds];
    r7 = DY_SDK_CALL(CGRectGetHeight, r6);
    goto label_0x13a840;

label_0x13a834: ;
    r8 = [self->_orbitalRim setCornerRadius:self->_cornerRadius];
    r9 = [self bringSubviewToFront:self->_orbitalRim];
    if (self->_orbitalRimEnabled != 1) goto label_0x13a864;
    r10 = [self isHidden];
    goto label_0x13a868;

label_0x13a864: ;

label_0x13a868: ;
    r11 = [self traitCollection];
    r12 = [(id)r11 userInterfaceStyle];
    r13 = [self->_orbitalRim syncWithEnabled:0 speed:(r12 == 1) lightBackdrop:v4];

label_0x13a898: ;
    return;

label_0x13a840: ;
    return;
}

// [0x13a8a4..0x13a918]
- (void)didMoveToWindow {
    DYVal r1, r2, r3;
    r1 = [super didMoveToWindow];
    if (self->_usesUntintedClearGlass != 1) goto label_0x13a910;
    self->_mountedUntintedClearEffect = 0;
    self->_hasAppliedGlass = 0;
    r2 = [self window];
    if (!r2) goto label_0x13a910;
    r3 = [self setNeedsLayout];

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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self->_blurView setFrame:CGRectMake(d0, d1, d2, d3)];
    if (self->_usesUntintedClearGlass != 1) goto label_0x13a978;
    if ((self->_hasAppliedGlass & 1)) goto label_0x13a978;
    r4 = [self refreshGlassAppearance];

label_0x13a978: ;
    if (self->_customBlurFraction < 0.0) goto label_0x13aa74;
    if (DY_SDK_CALL(NSClassFromString, @"UIGlassEffect")) goto label_0x13aa74;
    if (self->_customBlurFraction ls 0.02) goto label_0x13a9dc;
    r5 = [self->_blurView subviews];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r6) goto label_0x13aa70;

label_0x13aa08: ;
    if ((*v8) == g_data_0x5c0000) goto label_0x13aa18;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [self->_blurView contentView];
    if ((*v8)[0] == r8) goto label_0x13aa54;
    r9 = [(*v8)[0] alpha];
    if (d10 <= d9) goto label_0x13aa58;
    r10 = [(*v8)[0] setAlpha:d0];
    goto label_0x13aa58;
    if ((0 + 1) < r6) goto label_0x13aa0c;
    r11 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r11) goto label_0x13aa08;
    r12 = [self->_blurView bounds];
    r13 = [self->_tintOverlayView setFrame:CGRectMake(d0, d1, d2, d3)];
    r14 = [self->_tintOverlayView layer];
    r15 = [(id)r14 setCornerRadius:d0];
    r16 = [self->_blurView bounds];
    r17 = [self->_readabilityFillView setFrame:CGRectMake(d0, d1, d2, d3)];
    r18 = [self->_readabilityFillView layer];
    r19 = [(id)r18 setCornerRadius:d0];
    r20 = [self->_blurView bounds];
    r21 = [self->_contentView setFrame:CGRectMake(d0, d1, d2, d3)];
    r22 = [self->_blurView bounds];
    r23 = [self->_rimBorderLayer setFrame:CGRectMake(d0, d1, d2, d3)];
    r24 = [self->_blurView bounds];
    r25 = DY_SDK_CALL(CGRectInset, r24, &local_0x0, &local_0x58);
    r26 = [UIBezierPath bezierPathWithRoundedRect:&local_0x0 cornerRadius:&local_0x58];
    r27 = [(id)r26 CGPath];
    r28 = [self->_rimMaskLayer setPath:r27];
    r29 = [self syncOrbitalRim];
    r30 = [self bounds];
    r31 = [UIBezierPath bezierPathWithRoundedRect:r27 cornerRadius:&local_0x58];
    r32 = [(id)r31 CGPath];
    r33 = [self layer];
    r34 = [(id)r33 setShadowPath:r32];
    if ((*stack_chk_guard) != 0) goto label_0x13ab98;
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

// [0x13af7c..0x13afd8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
