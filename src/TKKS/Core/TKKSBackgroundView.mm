// ============================================================================
//  TKKSBackgroundView.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSBackgroundView : UIView
//  Layout    : Binary Class @ 0x882258 | Instance Size: 200 bytes
//  Members   : 34 ivars, 34 properties, 90 methods, 10 helper/hook funcs
//  Class Refs: CAEmitterCell, CAEmitterLayer, CAGradientLayer, CATransaction, NSArray, NSHashTable, NSNotificationCenter, TKKSConfig (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x11b954..0x11b97c]
DYVal hook_or_fn_0x11b954(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    if (!arg1) goto label_0x11b978;
    r1 = [(id)*(arg0 + 0x20) reloadFromConfig];
    return *(arg0 + 0x20);

label_0x11b978: ;
    return v0;
}

// [0x11b97c..0x11b9c8]
DYVal hook_or_fn_0x11b97c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v20, v8;
    r1 = [(id)arg0 wallpaperImageView];
    r2 = [(id)r1 setImage:v20];
    r3 = [(id)r1 wallpaperImageView];
    r4 = [(id)r3 setHidden:(v8 == 0)];
    return r3;
}

// [0x11b9c8..0x11ba58] // GlobalBlock struct @ 0x73e030 | Refs: UIBezierPath, UIColor
DYVal __global_block_invoke_0x11b9c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [UIBezierPath bezierPath];
    r2 = [(id)r1 moveToPoint:arg2];
    r3 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r4 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r5 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r6 = [(id)r1 addQuadCurveToPoint:arg2 controlPoint:arg3];
    r7 = [(id)r1 closePath];
    r8 = [UIColor colorWithWhite:arg2 alpha:arg3];
    r9 = [(id)r8 setFill];
    r10 = [(id)r1 fill];
    return r1;
}

// [0x11ba58..0x11ba7c]
DYVal hook_or_fn_0x11ba58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] requestExternalThemeSyncIfNeeded];
    return [arg0[0x20] reloadFromConfigAnimated:1];
}

// [0x11ba7c..0x11baac]
DYVal hook_or_fn_0x11ba7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) requestExternalThemeSyncIfNeeded];
    r2 = [(id)*(arg0 + 0x20) reloadFromConfigAnimated:1];
    return *(arg0 + 0x20);
}

// [0x11baac..0x11badc]
DYVal hook_or_fn_0x11baac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) requestExternalThemeSyncIfNeeded];
    r2 = [(id)*(arg0 + 0x20) reloadFromConfigAnimated:1];
    return *(arg0 + 0x20);
}

// [0x11badc..0x11bb18]
DYVal hook_or_fn_0x11badc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x20);
}

// [0x11bb18..0x11bb48]
DYVal hook_or_fn_0x11bb18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) requestExternalThemeSyncIfNeeded];
    r2 = [(id)*(arg0 + 0x20) reloadFromConfigAnimated:1];
    return *(arg0 + 0x20);
}

// [0x11bef8..0x11c158] // Refs: UIImageView
DYVal hook_or_fn_0x11bef8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r22, r23, r24, r25, tmp21, tmp26;
    DYVal v4;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg1) goto label_0x11c14c;
    r1 = [arg0[0x18] containsObject:arg1];
    if ((r1 & 1)) goto label_0x11c14c;
    r2 = [arg0[0x18] addObject:arg1];
    r3 = hook_or_fn_0x11c3a0(arg1, arg0[0x8], arg1, arg3);
    if ((r3 & 1)) goto label_0x11c14c;
    if (!arg0[0x10]) goto label_0x11bf5c;
    r4 = [arg0[0x10] containsObject:arg1];
    if (!(r4 & 1)) goto label_0x11bf5c;
    goto label_0x11bf88;
    r5 = [(id)arg1 isHidden];
    if ((r5 & 1)) goto label_0x11c14c;
    r6 = [(id)arg1 alpha];
    if (d0 > 0.05) goto label_0x11c14c;
    r7 = hook_or_fn_0x11c414(arg1, arg0[0x8], arg1, arg3);
    if ((r7 & 1)) goto label_0x11c14c;
    r8 = [(id)arg1 class];
    r9 = DY_SDK_CALL(NSStringFromClass, r8, arg0[0x8], arg1, arg3);
    r10 = hook_or_fn_0x11c488(r9, arg0[0x8], arg1, arg3);
    if ((r10 & 1)) goto label_0x11c148;
    r11 = [(id)arg1 bounds];
    r12 = [(id)arg1 window];
    if (!r12) goto label_0x11bfec;
    r13 = [(*arg0) window];
    if (!r13) goto label_0x11bfec;
    r14 = [(id)arg1 bounds];
    r15 = [(id)arg1 convertRect:(*arg0) toView:arg3];
    goto label_0x11c008;

label_0x11bfec: ;
    r16 = [(id)arg1 superview];
    if (!r16) goto label_0x11c00c;
    r17 = [(id)arg1 frame];

label_0x11c00c: ;
    if (d9 > (arg0[0x20] * 0.85)) goto label_0x11c148;
    if (d8 > (arg0[0x28] * 0.65)) goto label_0x11c148;
    r18 = hook_or_fn_0x11c5a0(arg1);
    if (!r18) goto label_0x11c144;
    r19 = [UIImageView class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r19);
    tmp21 = ((arg3 != 0) ? (((arg3 != 0) ? (((arg2 != 0) ? 50 : 0) + 0x28) : ((arg2 != 0) ? 50 : 0)) + 0x1e) : ((arg3 != 0) ? (((arg2 != 0) ? 50 : 0) + 0x28) : ((arg2 != 0) ? 50 : 0)));
    r22 = [(id)r9 hasPrefix:@"AWE"];
    if ((r22 & 1)) goto label_0x11c0c8;
    r23 = [(id)r9 hasPrefix:@"IES"];
    if ((r23 & 1)) goto label_0x11c0c8;
    r24 = [(id)r9 hasPrefix:@"BD"];
    if ((r24 & 1)) goto label_0x11c0c8;
    r25 = [(id)r9 hasPrefix:@"DUX"];

label_0x11c0c8: ;
    if (d9 < (arg0[0x20] * 0.95)) goto label_0x11c0f4;
    if (d8 < (arg0[0x28] * 0.88)) goto label_0x11c0f4;

label_0x11c0f4: ;
    tmp26 = ((v4 < 2) ? ((((r25 != 0) ? tmp21 : (tmp21 + 0x19)) + 0x14) + 15) : (((r25 != 0) ? tmp21 : (tmp21 + 0x19)) + 0x14));
    if (((0 != 0) ? (tmp26 + 10) : tmp26) <= arg0[0x40]) goto label_0x11c144;
    *(arg0 + 0x40) = ((0 != 0) ? (tmp26 + 10) : tmp26);
    if (!arg0[0x30]) goto label_0x11c12c;
    *arg0[0x30] = arg1;

label_0x11c12c: ;
    if (!arg0[0x38]) goto label_0x11c144;
    *arg0[0x38] = r18;

label_0x11c14c: ;
    return arg1;

label_0x11bf5c: ;
label_0x11bf88: ;
label_0x11c008: ;
label_0x11c144: ;
label_0x11c148: ;
    return (DYVal)DYVal();
}

// [0x11c158..0x11c3a0] // Refs: UICollectionView, UICollectionViewCell, UITableView, UITableViewCell
DYVal hook_or_fn_0x11c158(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal v30;
    double d0 = 0.0;
    if (!arg1) goto label_0x11c394;
    r1 = hook_or_fn_0x11c3a0(arg1, arg0[0x8], arg2, v30);
    if ((r1 & 1)) goto label_0x11c394;
    r2 = [UITableViewCell class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r2, arg2, v30);
    if ((r3 & 1)) goto label_0x11c394;
    r4 = [UICollectionViewCell class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r4, arg2, v30);
    if ((r5 & 1)) goto label_0x11c394;
    if (!arg0[0x10]) goto label_0x11c1bc;
    r6 = [arg0[0x10] containsObject:arg1];
    if ((r6 & 1)) goto label_0x11c1e4;
    r7 = [(id)arg1 isHidden];
    if ((r7 & 1)) goto label_0x11c394;
    r8 = [(id)arg1 alpha];
    if (d0 > 0.05) goto label_0x11c394;
    r9 = hook_or_fn_0x11c414(arg1, r4, arg1, v30);
    if ((r9 & 1)) goto label_0x11c394;
    r10 = [(id)arg1 class];
    r11 = DY_SDK_CALL(NSStringFromClass, r10, r4, arg1, v30);
    r12 = hook_or_fn_0x11c488(r11, r4, arg1, v30);
    if ((r12 & 1)) goto label_0x11c394;
    r13 = [UITableView class];
    r14 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r13, arg1, v30);
    if (!(r14 & 1)) goto label_0x11c28c;
    r15 = [(id)arg1 backgroundView];
    if (!r15) goto label_0x11c31c;
    r16 = hook_or_fn_0x11bef8(arg0, r15, 1, 1);
    r17 = [(id)r15 subviews];
    r18 = [(id)r17 count];
    if (0 >= r18) goto label_0x11c318;
    r19 = [(id)r17 objectAtIndexedSubscript:0];
    r20 = hook_or_fn_0x11bef8(arg0, r19, 1, 1);
    goto label_0x11c250;

label_0x11c28c: ;
    r21 = [UICollectionView class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r21);
    if (!(r22 & 1)) goto label_0x11c320;
    r23 = [(id)arg1 backgroundView];
    if (!r23) goto label_0x11c31c;
    r24 = hook_or_fn_0x11bef8(arg0, r23, 1, 1);
    r25 = [(id)r23 subviews];
    r26 = [(id)r25 count];
    if (0 >= r26) goto label_0x11c318;
    r27 = [(id)r25 objectAtIndexedSubscript:0];
    r28 = hook_or_fn_0x11bef8(arg0, r27, 1, 1);
    goto label_0x11c2dc;

label_0x11c320: ;
    r29 = [(id)arg1 subviews];
    r30 = [(id)r29 count];
    if (0 >= r30) goto label_0x11c390;
    r31 = [(id)r29 objectAtIndexedSubscript:0];
    r32 = hook_or_fn_0x11c3a0(r31, arg0[0x8], 0);
    if ((r32 & 1)) goto label_0x11c384;
    r33 = hook_or_fn_0x11bef8(arg0, r31, 1, 0);
    if (!arg2) goto label_0x11c384;
    r34 = hook_or_fn_0x11c158(arg0, r31, (arg2 - 1), 0);
    goto label_0x11c338;

label_0x11c394: ;
    return arg1;

label_0x11c1bc: ;
label_0x11c1e4: ;
label_0x11c250: ;
label_0x11c2dc: ;
label_0x11c318: ;
label_0x11c31c: ;
label_0x11c338: ;
label_0x11c384: ;
label_0x11c390: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSBackgroundView

@implementation TKKSBackgroundView

// [0x1197ac..0x119804]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x1197f8;
    r1->_wallpaperScope = 0;
    r2 = [(id)r1 setupLayers];
    r3 = [(id)r1 registerAppearanceObservers];
    r4 = [(id)r1 reloadFromConfigAnimated:0];

label_0x1197f8: ;
    return r1;
}

// [0x119804..0x119898]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = hook_or_fn_0x038560(r1, 17, 0, 0);
    if (!r3) goto label_0x119878;
    if (!self->_observedWindowScene) goto label_0x119878;
    if (!self->_sceneTraitRegistration) goto label_0x119878;
    r4 = [self->_observedWindowScene unregisterForTraitChanges:self->_sceneTraitRegistration];

label_0x119878: ;
    r5 = [super dealloc];
    return;
}

// [0x119898..0x119968]
- (void)registerAppearanceObservers {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 addObserver:self selector:@selector(handleConfigDidChange) name:@"TKKSConfigDidChangeNotification" object:0];
    r3 = [(id)r1 addObserver:self selector:@selector(handleAppDidBecomeActive) name:(*UIApplicationDidBecomeActiveNotification) object:0];
    r4 = [(id)r1 addObserver:self selector:@selector(handleAppDidBecomeActive) name:@"AWEUIThemeChangeNotification" object:0];
    r5 = hook_or_fn_0x038560(r4, 17, 0, 0);
    if (!r5) goto label_0x119950;
    r6 = [UITraitUserInterfaceStyle class];
    r7 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r8 = [self registerForTraitChanges:r7 withAction:@selector(handleUserInterfaceStyleChanged)];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x119964;
    return;

label_0x119964: ;

label_0x119950: ;
    return;
}

// [0x119968..0x119ad0]
- (void)attachWindowSceneTraitObserverIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28, local_0x30;
    DYVal stack_chk_guard;
    r1 = hook_or_fn_0x038560(self, 17, 0, 0);
    if (!r1) goto label_0x119a9c;
    r2 = [self window];
    r3 = [(id)r2 windowScene];
    if (!r3) goto label_0x119a98;
    if (r3 == self->_observedWindowScene) goto label_0x119a98;
    if (!self->_observedWindowScene) goto label_0x119a0c;
    if (!self->_sceneTraitRegistration) goto label_0x119a0c;
    r4 = [self->_observedWindowScene unregisterForTraitChanges:self->_sceneTraitRegistration];
    self->_sceneTraitRegistration = 0;

label_0x119a0c: ;
    self->_observedWindowScene = /* weak */ r3;
    *&local_0x28 = /* weak */ self;
    r5 = [UITraitUserInterfaceStyle class];
    r6 = [NSArray arrayWithObjects:&local_0x30 count:1];
    r7 = [(id)r3 registerForTraitChanges:r6 withHandler:&local_0x0];
    self->_sceneTraitRegistration = r7;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x119aac;
    return;

label_0x119aac: ;
    goto label_0x119ac0;
    goto label_0x119acc;
    r8 = __Unwind_Resume(&local_0x28);

label_0x119a98: ;
label_0x119a9c: ;
label_0x119ac0: ;
label_0x119acc: ;
    return;
}

// [0x119ad0..0x119b34]
- (void)requestExternalThemeSyncIfNeeded {
    DYVal r1, r2;
    if ((self->_isSyncingExternalTheme & 1)) goto label_0x119b2c;
    r1 = [self onRequestExternalThemeSync];
    if (!r1) goto label_0x119b2c;
    self->_isSyncingExternalTheme = 1;
    r2 = [self onRequestExternalThemeSync];
    (r2[0x10])(r2, _cmd);
    return;
    self->_isSyncingExternalTheme = 0;

label_0x119b2c: ;
    return;
}

// [0x119b34..0x119bcc]
- (void)handleAppDidBecomeActive {
    DYVal r1, r2, r3;
    DYVal local_0x30, local_0x8;
    DYVal v29;
    *(v29 - 0x48) = /* weak */ self;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30);
    r2 = DY_SDK_CALL(dispatch_time, 0, 0xaba9500);
    r3 = DY_SDK_CALL(dispatch_after, r2, dispatch_main_q, &local_0x8);
    return;
}

// [0x119bcc..0x119bf8]
- (void)handleConfigDidChange {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return;
}

// [0x119bf8..0x119c1c]
- (void)handleUserInterfaceStyleChanged {
    DYVal r1;
    r1 = [self requestExternalThemeSyncIfNeeded];
    [self reloadFromConfigAnimated:1];
    return;
}

// [0x119c1c..0x119c90]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [super traitCollectionDidChange:traitCollectionDidChange];
    r2 = hook_or_fn_0x038560(r1, 17, 0, 0);
    if (r2) goto label_0x119c84;
    r3 = [traitCollectionDidChange userInterfaceStyle];
    r4 = [self traitCollection];
    r5 = [(id)r4 userInterfaceStyle];
    if (r3 == r5) goto label_0x119c84;
    r6 = [self reloadFromConfigAnimated:1];
    return;

label_0x119c84: ;
    return;
}

// [0x119c90..0x119ce4]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x119cdc;
    r3 = [self attachWindowSceneTraitObserverIfNeeded];
    r4 = [self reloadFromConfigAnimated:0];

label_0x119cdc: ;
    return;
}

// [0x119ce4..0x119f94]
- (void)setupLayers {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v29, v3, v4, v5, v8;
    r1 = [self setUserInteractionEnabled:0];
    r2 = [self setClipsToBounds:1];
    r3 = CAGradientLayer.layer;
    self->_baseGradientLayer = r3;
    r4 = [self->_baseGradientLayer setStartPoint:1];
    r5 = [self->_baseGradientLayer setEndPoint:1];
    r6 = [self layer];
    r7 = [(id)r6 addSublayer:self->_baseGradientLayer];
    r8 = [UIColor colorWithRed:self->_baseGradientLayer green:v3 blue:v4 alpha:v5];
    r9 = [self makeOrbWithColor:r8];
    r10 = [UIColor colorWithRed:r8 green:v3 blue:v4 alpha:v5];
    r11 = [self makeOrbWithColor:r10];
    r12 = [UIColor colorWithRed:r10 green:v3 blue:v4 alpha:v5];
    r13 = [self makeOrbWithColor:r12];
    r14 = [NSArray arrayWithObjects:(v29 - 0x88) count:3];
    self->_glowOrbs = r14;
    r15 = [self->_glowOrbs countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r15) goto label_0x119eb4;

label_0x119e70: ;
    if ((*v8) == (*self->_glowOrbs)) goto label_0x119e80;
    r16 = DY_SDK_CALL(objc_enumerationMutation, self->_glowOrbs);
    r17 = [self layer];
    r18 = [(id)r17 addSublayer:(*v8)[0]];
    if ((0 + 1) < r15) goto label_0x119e74;
    r19 = [self->_glowOrbs countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r19) goto label_0x119e70;
    r20 = [[UIImageView alloc] init];
    self->_wallpaperImageView = r20;
    r21 = [self->_wallpaperImageView setContentMode:2];
    r22 = [self->_wallpaperImageView setClipsToBounds:1];
    r23 = [self addSubview:self->_wallpaperImageView];
    r24 = [UIBlurEffect effectWithStyle:11];
    r25 = [[UIVisualEffectView alloc] initWithEffect:r24];
    self->_blurEffectView = r25;
    r26 = [self addSubview:self->_blurEffectView];
    r27 = [[UIView alloc] init];
    self->_veilOverlayView = r27;
    r28 = [UIColor colorWithWhite:self->_blurEffectView alpha:&local_0x48];
    r29 = [self->_veilOverlayView setBackgroundColor:r28];
    r30 = [self addSubview:self->_veilOverlayView];
    r31 = [self setupSparkles];
    r32 = [self applyAmbientGradientForDark:0];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x119f90;
    return;

label_0x119f90: ;

label_0x119e74: ;
label_0x119e80: ;
label_0x119eb4: ;
    return;
}

// [0x119f94..0x11a394]
- (void)applyAmbientGradientForDark:(BOOL)applyAmbientGradientForDark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5;
    r1 = [CATransaction begin];
    r2 = [CATransaction setDisableActions:1];
    if (!applyAmbientGradientForDark) goto label_0x11a194;
    r3 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r4 = [(id)r3 CGColor];
    r5 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r6 = [(id)r5 CGColor];
    r7 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r8 = [(id)r7 CGColor];
    r9 = [NSArray arrayWithObjects:&local_0x20 count:3];
    r10 = [self->_baseGradientLayer setColors:r9];
    r11 = [self->_glowOrbs count];
    if (r11 != 3) goto label_0x11a378;
    r12 = [self->_glowOrbs objectAtIndexedSubscript:0];
    r13 = [UIColor colorWithRed:0 green:3 blue:v4 alpha:v5];
    r14 = [self updateOrb:r12 color:r13];
    r15 = [self->_glowOrbs objectAtIndexedSubscript:1];
    r16 = [UIColor colorWithRed:1 green:r13 blue:v4 alpha:v5];
    r17 = [self updateOrb:r15 color:r16];
    r18 = [self->_glowOrbs objectAtIndexedSubscript:2];
    goto label_0x11a358;

label_0x11a194: ;
    r19 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r20 = [(id)r19 CGColor];
    r21 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r22 = [(id)r21 CGColor];
    r23 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r24 = [(id)r23 CGColor];
    r25 = [NSArray arrayWithObjects:&local_0x8 count:3];
    r26 = [self->_baseGradientLayer setColors:r25];
    r27 = [self->_glowOrbs count];
    if (r27 != 3) goto label_0x11a378;
    r28 = [self->_glowOrbs objectAtIndexedSubscript:0];
    r29 = [UIColor colorWithRed:0 green:3 blue:v4 alpha:v5];
    r30 = [self updateOrb:r28 color:r29];
    r31 = [self->_glowOrbs objectAtIndexedSubscript:1];
    r32 = [UIColor colorWithRed:1 green:r29 blue:v4 alpha:v5];
    r33 = [self updateOrb:r31 color:r32];
    r34 = [self->_glowOrbs objectAtIndexedSubscript:2];

label_0x11a358: ;
    r35 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r36 = [self updateOrb:r34 color:r35];

label_0x11a378: ;
    r37 = [CATransaction commit];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x11a390;
    return;

label_0x11a390: ;
    return;
}

// [0x11a394..0x11a424]
- (void)updateOrb:(id)updateOrb color:(id)color {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = [color CGColor];
    r2 = [color colorWithAlphaComponent:updateOrb];
    r3 = [(id)r2 CGColor];
    r4 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r5 = [updateOrb setColors:r4];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x11a420;
    return;

label_0x11a420: ;
    return;
}

// [0x11a424..0x11a470]
- (id)createSparkleStarImage {
    DYVal r1, r2;
    DYVal v2;
    r1 = [[UIGraphicsImageRenderer alloc] initWithSize:v2];
    r2 = [(id)r1 imageWithActions:__global_block_0x11b9c8];
    return r2;
}

// [0x11a470..0x11a618]
- (void)setupSparkles {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0;
    DYVal stack_chk_guard, v3;
    r1 = CAEmitterLayer.layer;
    self->_sparkleEmitterLayer = r1;
    r2 = [self->_sparkleEmitterLayer setEmitterShape:(*kCAEmitterLayerRectangle)];
    r3 = [self->_sparkleEmitterLayer setRenderMode:(*kCAEmitterLayerAdditive)];
    r4 = [CAEmitterCell emitterCell];
    r5 = [self createSparkleStarImage];
    r6 = [(id)r5 CGImage];
    r7 = [(id)r4 setContents:r6];
    r8 = [(id)r4 setBirthRate:r6];
    r9 = [(id)r4 setLifetime:r6];
    r10 = [(id)r4 setLifetimeRange:r6];
    r11 = [(id)r4 setVelocity:r6];
    r12 = [(id)r4 setVelocityRange:r6];
    r13 = [(id)r4 setEmissionRange:r6];
    r14 = [(id)r4 setScale:r6];
    r15 = [(id)r4 setScaleRange:r6];
    r16 = [(id)r4 setAlphaSpeed:r6];
    r17 = [UIColor colorWithWhite:r6 alpha:v3];
    r18 = [(id)r17 CGColor];
    r19 = [(id)r4 setColor:r18];
    r20 = [NSArray arrayWithObjects:&local_0x0 count:1];
    r21 = [self->_sparkleEmitterLayer setEmitterCells:r20];
    r22 = [self layer];
    r23 = [(id)r22 addSublayer:self->_sparkleEmitterLayer];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x11a614;
    return;

label_0x11a614: ;
    return;
}

// [0x11a618..0x11a6e8]
- (id)makeOrbWithColor:(id)color {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x8;
    DYVal stack_chk_guard;
    r1 = CAGradientLayer.layer;
    r2 = [(id)r1 setType:(*kCAGradientLayerRadial)];
    r3 = [color CGColor];
    r4 = [color colorWithAlphaComponent:(*kCAGradientLayerRadial)];
    r5 = [(id)r4 CGColor];
    r6 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r7 = [(id)r1 setColors:r6];
    r8 = [(id)r1 setStartPoint:r6];
    r9 = [(id)r1 setEndPoint:r6];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x11a6e4;
    return r1;

label_0x11a6e4: ;
    return (id)DYVal();
}

// [0x11a6e8..0x11a844]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self->_baseGradientLayer setFrame:CGRectMake(d0, d1, d2, d3)];
    r4 = [self->_wallpaperImageView setFrame:CGRectMake(d0, d1, d2, d3)];
    r5 = [self->_blurEffectView setFrame:CGRectMake(d0, d1, d2, d3)];
    r6 = [self->_veilOverlayView setFrame:CGRectMake(d0, d1, d2, d3)];
    r7 = [self->_glowOrbs count];
    if (r7 != 3) goto label_0x11a80c;
    r8 = [self->_glowOrbs objectAtIndexedSubscript:0];
    r9 = [(id)r8 setFrame:CGRectMake(0.95, d1, d2, d3)];
    r10 = [self->_glowOrbs objectAtIndexedSubscript:1];
    r11 = [(id)r10 setFrame:CGRectMake(0.98, d1, d2, d3)];
    r12 = [self->_glowOrbs objectAtIndexedSubscript:2];
    r13 = [(id)r12 setFrame:CGRectMake(0.48, d1, d2, d3)];
    r14 = [self->_sparkleEmitterLayer setEmitterPosition:2];
    r15 = [self->_sparkleEmitterLayer setEmitterSize:2];
    return;

label_0x11a80c: ;
    return;
}

// [0x11a844..0x11a868]
- (void)setWallpaperScope:(NSInteger)wallpaperScope {
    DYVal v0, v2, v8;
    if (self->_wallpaperScope != wallpaperScope) goto label_0x11a85c;
    return;

label_0x11a85c: ;
    v0[v8] = v2;
    [(id)v0 reloadFromConfigAnimated:0];
    return;
}

// [0x11a868..0x11a8b4]
- (void)setOverrideWallpaperURL:(id)overrideWallpaperURL {
    DYVal r1, r2, r3;
    if (self->_overrideWallpaperURL == overrideWallpaperURL) goto label_0x11a8a8;
    r1 = [self->_overrideWallpaperURL isEqualToString:overrideWallpaperURL];
    if ((r1 & 1)) goto label_0x11a8a8;
    r2 = overrideWallpaperURL.copy;
    self->_overrideWallpaperURL = r2;
    r3 = [self reloadFromConfigAnimated:0];

label_0x11a8a8: ;
    return;
}

// [0x11a8b4..0x11a924]
- (void)setExternalThemeImage:(id)externalThemeImage {
    DYVal r1, r2, r3, r4;
    if (self->_externalThemeImage == externalThemeImage) goto label_0x11a918;
    if (!externalThemeImage) goto label_0x11a908;
    if (!self->_externalThemeImage) goto label_0x11a908;
    r1 = [self->_externalThemeImage CGImage];
    if (!r1) goto label_0x11a908;
    r2 = [self->_externalThemeImage CGImage];
    r3 = [externalThemeImage CGImage];
    if (r2 == r3) goto label_0x11a918;
    self->_externalThemeImage = externalThemeImage;
    r4 = [self reloadFromConfigAnimated:0];

label_0x11a918: ;
    return;

label_0x11a908: ;
    return;
}

// [0x11a924..0x11a92c]
- (void)reloadFromConfig {
    [self reloadFromConfigAnimated:0];
    return;
}

// [0x11a92c..0x11b2b0]
- (void)reloadFromConfigAnimated:(BOOL)reloadFromConfigAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71;
    DYVal local_0xa0;
    DYVal v0, v2, v29, v3, v4, v5, v6, v8, v9;
    double d0 = 0.0;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 preferredInterfaceStyle];
    r3 = [self overrideUserInterfaceStyle];
    if (r3 == r2) goto label_0x11a980;
    r4 = [self setOverrideUserInterfaceStyle:r2];

label_0x11a980: ;
    r5 = [self attachWindowSceneTraitObserverIfNeeded];
    r6 = [self window];
    if (!r6) goto label_0x11a9c8;
    r7 = [self window];
    r8 = [(id)r7 traitCollection];
    goto label_0x11a9dc;

label_0x11a9c8: ;
    r9 = [self traitCollection];
    r10 = [(id)r1 isDarkActiveForTraitCollection:r9];
    if (self->_hasLoadedInitialWallpaper != 1) goto label_0x11aa18;
    goto label_0x11aa1c;

label_0x11aa18: ;

label_0x11aa1c: ;
    if (self[v8] != 1) goto label_0x11aa48;
    if (self[0x87dc58] == r10) goto label_0x11aa94;

label_0x11aa48: ;
    self[v8] = 1;
    self[v9] = r10;
    r11 = [self applyAmbientGradientForDark:r10];
    r12 = [UIBlurEffect effectWithStyle:((r10 != 0) ? 16 : 11)];
    r13 = [self->_blurEffectView setEffect:r12];

label_0x11aa94: ;
    r14 = [self->_overrideWallpaperURL length];
    if (!r14) goto label_0x11abd8;
    self->_appliedUsingExternalTheme = 0;
    self->_appliedExternalThemeImage = 0;
    r15 = [self->_wallpaperImageView setHidden:0];
    r16 = [self->_appliedOverrideURL isEqualToString:self->_overrideWallpaperURL];
    if ((r16 & 1)) goto label_0x11abb4;
    r17 = [self->_overrideWallpaperURL copy];
    self->_appliedOverrideURL = r17;
    r18 = [(id)r1 effectiveWallpaperForScope:self->_wallpaperScope dark:r10 isFallbackFromOtherTheme:0];
    r19 = [self->_wallpaperImageView setImage:r18];
    *(v29 - 0x88) = /* weak */ self;
    r20 = [TKKSImageLoader shared];
    r21 = [(id)r20 loadURL:self->_overrideWallpaperURL placeholder:r18 title:@"" intoImageView:self->_wallpaperImageView completion:(v29 - 0xb0)];

label_0x11abb4: ;
    r22 = [self->_wallpaperImageView image];
    goto label_0x11aee8;

label_0x11abd8: ;
    r23 = [self->_wallpaperImageView setAccessibilityIdentifier:0];
    r24 = [(id)r1 wallpaperRevision];
    r25 = [(id)r1 effectiveWallpaperForScope:self->_wallpaperScope dark:r10 isFallbackFromOtherTheme:(v29 - 0x79)];
    if (!r25) goto label_0x11ac48;
    goto label_0x11ac64;

label_0x11ac48: ;
    if (!self[v8[0xc4c]]) goto label_0x11ac60;
    goto label_0x11ac64;

label_0x11ac60: ;

label_0x11ac64: ;
    if (self->_appliedUsingExternalTheme != 0) goto label_0x11acf8;
    if ((v9 & 1)) goto label_0x11acf8;
    if (self->_appliedExternalThemeImage == self->_externalThemeImage) goto label_0x11ace0;
    r26 = [self->_appliedExternalThemeImage CGImage];
    if (!r26) goto label_0x11ace8;
    r27 = [self->_appliedExternalThemeImage CGImage];
    r28 = [self->_externalThemeImage CGImage];
    goto label_0x11acec;

label_0x11ace0: ;
    goto label_0x11acec;

label_0x11ace8: ;

label_0x11acec: ;

label_0x11acf8: ;
    if (self->_wallpaperImageView != 1) goto label_0x11ad68;
    r29 = [self->_appliedOverrideURL length];
    if (r29) goto label_0x11ad68;
    if (self->_appliedWallpaperRevision != v9) goto label_0x11ad68;
    if (self->_appliedDarkStyle != r10) goto label_0x11ad68;
    if (!((self->_appliedScope != self[v9]) & 1)) goto label_0x11b284;

label_0x11ad68: ;
    if (!r22) goto label_0x11adc4;
    if (self->_wallpaperImageView != 1) goto label_0x11adc4;
    r30 = [self window];
    if (!r30) goto label_0x11add0;
    r31 = [self->_wallpaperImageView image];
    goto label_0x11add4;

label_0x11adc4: ;
    goto label_0x11addc;

label_0x11add0: ;

label_0x11add4: ;

label_0x11addc: ;
    self->_appliedOverrideURL = 0;
    self->_wallpaperImageView = 1;
    self->_appliedWallpaperRevision = v9;
    self->_appliedDarkStyle = r10;
    self->_appliedScope = self->_appliedDarkStyle;
    self->_appliedUsingExternalTheme = 0;
    if (!0) goto label_0x11ae38;

label_0x11ae38: ;
    self->_appliedExternalThemeImage = self->_externalThemeImage;
    if (!0) goto label_0x11aebc;
    r32 = [UIView transitionWithView:self->_wallpaperImageView duration:0x500002 options:&local_0xa0 animations:0 completion:v6];
    goto label_0x11aed8;

label_0x11aebc: ;
    r33 = [self->_wallpaperImageView setImage:self[v8[0xc4c]]];
    r34 = [self->_wallpaperImageView setHidden:(self[v8[0xc4c]] == 0)];

label_0x11aed8: ;

label_0x11aee0: ;
    self->_hasUserExplicitWallpaper = (r25 != 0);
    r35 = [(id)r1 backgroundBlurIntensity];
    if (!0) goto label_0x11af24;
    if (!self[v8[0xc4c]]) goto label_0x11af24;
    r36 = [self->_blurEffectView setAlpha:0.0];
    goto label_0x11b09c;

label_0x11af24: ;
    if (!self[v8[0xc4c]]) goto label_0x11afcc;
    r37 = [self->_overrideWallpaperURL length];
    r38 = [self->_blurEffectView setAlpha:0.18];
    if (!r10) goto label_0x11b028;
    r39 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r40 = [self->_veilOverlayView setBackgroundColor:r39];
    goto label_0x11b060;

label_0x11afcc: ;
    r41 = [self->_blurEffectView setAlpha:0.65];
    if (!r10) goto label_0x11b068;
    r42 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    goto label_0x11b084;
    r43 = [(id)r42 colorWithWhite:v2 alpha:v3];
    r44 = [self->_veilOverlayView setBackgroundColor:r43];

label_0x11b060: ;
    goto label_0x11b09c;
    r45 = [self->_veilOverlayView colorWithWhite:v2 alpha:v3];
    r46 = [self->_veilOverlayView setBackgroundColor:r45];

label_0x11b09c: ;
    r47 = [(id)v0 setAlpha:d0];
    r48 = [(id)r1 sparklesEnabled];
    r49 = [self->_sparkleEmitterLayer setHidden:v2];
    if (!1) goto label_0x11b248;
    r50 = [self window];
    r51 = [(id)r50 windowScene];
    if (!r51) goto label_0x11b104;
    r52 = [(id)r51 traitCollection];
    r53 = [(id)r52 userInterfaceStyle];
    goto label_0x11b108;

label_0x11b104: ;

label_0x11b108: ;
    r54 = hook_or_fn_0x038560(17, 0, 0);
    if (!r51) goto label_0x11b148;
    if (!r54) goto label_0x11b148;
    r55 = [(id)r51 traitOverrides];
    r56 = [UITraitUserInterfaceStyle class];
    r57 = [(id)r55 containsTrait:r56];

label_0x11b148: ;
    r58 = [self window];
    if (!r58) goto label_0x11b198;
    r59 = [self window];
    r60 = [(id)r59 traitCollection];
    r61 = [(id)r60 userInterfaceStyle];
    goto label_0x11b19c;

label_0x11b198: ;

label_0x11b19c: ;
    r62 = UIScreen.mainScreen;
    r63 = [(id)r62 traitCollection];
    r64 = [(id)r63 userInterfaceStyle];
    r65 = [(id)r1 useSeparatePageWallpapers];
    r66 = [(id)r1 appearanceMode];
    r67 = [TKKSRuntime log:@"[ThemeSync] scope=%ld sep=%d mode=%ld scene=%ld(ov=%d) win=%ld scr=%ld -> isDark=%d img=%d fb=%d"];

label_0x11b248: ;
    r68 = [self->_wallpaperImageView image];
    r69 = [self updateLuminanceForImage:r68 hasImage:(self[v8[0xc4c]] != 0) isDark:r10];
    return;

label_0x11b284: ;
    r70 = [self->_wallpaperImageView setHidden:(r68 == 0)];
    goto label_0x11aee0;
    goto label_0x11b2a8;
    r71 = __Unwind_Resume(((self[v8[0xc4c]] != 0) + 0x20), (r68 == 0));

label_0x11a9dc: ;
label_0x11aee8: ;
label_0x11b028: ;
label_0x11b068: ;
label_0x11b084: ;
label_0x11b2a8: ;
    return;
}

// [0x11b2b0..0x11b4bc]
- (void)updateLuminanceForImage:(id)updateLuminanceForImage hasImage:(BOOL)hasImage isDark:(BOOL)isDark {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v11, v12, v8, w10, w9;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    self->_hasActiveBackdropImage = ((updateLuminanceForImage == 0) ? 0 : hasImage);
    if (((updateLuminanceForImage == 0) ? 0 : hasImage) != 1) goto label_0x11b3b0;
    r1 = [self lastSampledImage];
    if (r1 == updateLuminanceForImage) goto label_0x11b358;
    r2 = [self setLastSampledImage:updateLuminanceForImage];
    r3 = hook_or_fn_0x13f624(updateLuminanceForImage, 0, updateLuminanceForImage, hasImage);
    r4 = [self setCachedImageBodyLuma:updateLuminanceForImage];
    r5 = hook_or_fn_0x13f624(updateLuminanceForImage, 1, updateLuminanceForImage, hasImage);
    r6 = [self setCachedImageTopLuma:updateLuminanceForImage];

label_0x11b358: ;
    r7 = [self cachedImageBodyLuma];
    r8 = [self cachedImageTopLuma];
    r9 = [self->_veilOverlayView alpha];
    if (d0 <= 0.01) goto label_0x11b3b0;

label_0x11b3b0: ;
    self->_bodyLuminance = d8;
    self->_topLuminance = d9;
    if (!(self->_hasNotifiedLuminance & 1)) goto label_0x11b43c;
    if (self[self->_hasNotifiedLuminance] != isDark) goto label_0x11b44c;
    if (self[0x87dc88] != (d8 >= 0.58)) goto label_0x11b44c;
    self->_isTopLightBackdrop = (d9 >= 0.58);
    self[self->_hasNotifiedLuminance] = isDark;
    self->_hasNotifiedLuminance = 1;
    if (self->_isTopLightBackdrop != (d9 >= 0.58)) goto label_0x11b464;
    goto label_0x11b4b0;

label_0x11b43c: ;

label_0x11b44c: ;
    self[v12] = w10;
    self->_isTopLightBackdrop = w9;
    self[v11] = isDark;
    self[v8] = 1;

label_0x11b464: ;
    r10 = [self onBackdropLuminanceChanged];
    if (!r10) goto label_0x11b4b0;
    r11 = [self onBackdropLuminanceChanged];
    r12 = (r11[0x10])(r11, (d8 >= d10), (d9 >= d10));

label_0x11b4b0: ;
    return;
}

// [0x11b4bc..0x11b4c8]
- (NSInteger)wallpaperScope {
    return self->_wallpaperScope;
}

// [0x11b4c8..0x11b4d4]
- (id)overrideWallpaperURL {
    return self->_overrideWallpaperURL;
}

// [0x11b4d4..0x11b4e0]
- (id)externalThemeImage {
    return self->_externalThemeImage;
}

// [0x11b4e0..0x11b4ec]
- (BOOL)hasUserExplicitWallpaper {
    return self->_hasUserExplicitWallpaper;
}

// [0x11b4ec..0x11b4f8]
- (void)setHasUserExplicitWallpaper:(BOOL)hasUserExplicitWallpaper {
    self->_hasUserExplicitWallpaper = hasUserExplicitWallpaper;
    return;
}

// [0x11b4f8..0x11b504]
- (BOOL)hasActiveBackdropImage {
    return self->_hasActiveBackdropImage;
}

// [0x11b504..0x11b510]
- (void)setHasActiveBackdropImage:(BOOL)hasActiveBackdropImage {
    self->_hasActiveBackdropImage = hasActiveBackdropImage;
    return;
}

// [0x11b510..0x11b51c]
- (double)bodyLuminance {
    return self->_bodyLuminance;
}

// [0x11b51c..0x11b528]
- (void)setBodyLuminance:(double)bodyLuminance {
    self->_bodyLuminance = bodyLuminance;
    return;
}

// [0x11b528..0x11b534]
- (double)topLuminance {
    return self->_topLuminance;
}

// [0x11b534..0x11b540]
- (void)setTopLuminance:(double)topLuminance {
    self->_topLuminance = topLuminance;
    return;
}

// [0x11b540..0x11b54c]
- (BOOL)isLightBackdrop {
    return self->_isLightBackdrop;
}

// [0x11b54c..0x11b558]
- (void)setIsLightBackdrop:(BOOL)isLightBackdrop {
    self->_isLightBackdrop = isLightBackdrop;
    return;
}

// [0x11b558..0x11b564]
- (BOOL)isTopLightBackdrop {
    return self->_isTopLightBackdrop;
}

// [0x11b564..0x11b570]
- (void)setIsTopLightBackdrop:(BOOL)isTopLightBackdrop {
    self->_isTopLightBackdrop = isTopLightBackdrop;
    return;
}

// [0x11b570..0x11b57c]
- (id /* block */)onBackdropLuminanceChanged {
    return self->_onBackdropLuminanceChanged;
}

// [0x11b57c..0x11b588]
- (void)setOnBackdropLuminanceChanged:(id /* block */)onBackdropLuminanceChanged {
    self->_onBackdropLuminanceChanged = onBackdropLuminanceChanged;
    return;
}

// [0x11b588..0x11b594]
- (id /* block */)onRequestExternalThemeSync {
    return self->_onRequestExternalThemeSync;
}

// [0x11b594..0x11b5a0]
- (void)setOnRequestExternalThemeSync:(id /* block */)onRequestExternalThemeSync {
    self->_onRequestExternalThemeSync = onRequestExternalThemeSync;
    return;
}

// [0x11b5a0..0x11b5ac]
- (id)wallpaperImageView {
    return self->_wallpaperImageView;
}

// [0x11b5ac..0x11b5d8]
- (void)setWallpaperImageView:(id)wallpaperImageView {
    self->_wallpaperImageView = wallpaperImageView;
    return;
}

// [0x11b5d8..0x11b5e4]
- (id)blurEffectView {
    return self->_blurEffectView;
}

// [0x11b5e4..0x11b610]
- (void)setBlurEffectView:(id)blurEffectView {
    self->_blurEffectView = blurEffectView;
    return;
}

// [0x11b610..0x11b61c]
- (id)veilOverlayView {
    return self->_veilOverlayView;
}

// [0x11b61c..0x11b644]
- (void)setVeilOverlayView:(id)veilOverlayView {
    self->_veilOverlayView = veilOverlayView;
    return;
}

// [0x11b644..0x11b650]
- (id)baseGradientLayer {
    return self->_baseGradientLayer;
}

// [0x11b650..0x11b67c]
- (void)setBaseGradientLayer:(id)baseGradientLayer {
    self->_baseGradientLayer = baseGradientLayer;
    return;
}

// [0x11b67c..0x11b688]
- (id)glowOrbs {
    return self->_glowOrbs;
}

// [0x11b688..0x11b6b4]
- (void)setGlowOrbs:(id)glowOrbs {
    self->_glowOrbs = glowOrbs;
    return;
}

// [0x11b6b4..0x11b6c0]
- (id)sparkleEmitterLayer {
    return self->_sparkleEmitterLayer;
}

// [0x11b6c0..0x11b6ec]
- (void)setSparkleEmitterLayer:(id)sparkleEmitterLayer {
    self->_sparkleEmitterLayer = sparkleEmitterLayer;
    return;
}

// [0x11b6ec..0x11b6f8]
- (id)appliedOverrideURL {
    return self->_appliedOverrideURL;
}

// [0x11b6f8..0x11b704]
- (void)setAppliedOverrideURL:(id)appliedOverrideURL {
    self->_appliedOverrideURL = appliedOverrideURL;
    return;
}

// [0x11b704..0x11b710]
- (BOOL)hasLoadedInitialWallpaper {
    return self->_hasLoadedInitialWallpaper;
}

// [0x11b710..0x11b71c]
- (void)setHasLoadedInitialWallpaper:(BOOL)hasLoadedInitialWallpaper {
    self->_hasLoadedInitialWallpaper = hasLoadedInitialWallpaper;
    return;
}

// [0x11b71c..0x11b728]
- (NSUInteger)appliedWallpaperRevision {
    return self->_appliedWallpaperRevision;
}

// [0x11b728..0x11b734]
- (void)setAppliedWallpaperRevision:(NSUInteger)appliedWallpaperRevision {
    self->_appliedWallpaperRevision = appliedWallpaperRevision;
    return;
}

// [0x11b734..0x11b740]
- (BOOL)appliedDarkStyle {
    return self->_appliedDarkStyle;
}

// [0x11b740..0x11b74c]
- (void)setAppliedDarkStyle:(BOOL)appliedDarkStyle {
    self->_appliedDarkStyle = appliedDarkStyle;
    return;
}

// [0x11b74c..0x11b758]
- (NSInteger)appliedScope {
    return self->_appliedScope;
}

// [0x11b758..0x11b764]
- (void)setAppliedScope:(NSInteger)appliedScope {
    self->_appliedScope = appliedScope;
    return;
}

// [0x11b764..0x11b770]
- (BOOL)hasAppliedBlurStyle {
    return self->_hasAppliedBlurStyle;
}

// [0x11b770..0x11b77c]
- (void)setHasAppliedBlurStyle:(BOOL)hasAppliedBlurStyle {
    self->_hasAppliedBlurStyle = hasAppliedBlurStyle;
    return;
}

// [0x11b77c..0x11b788]
- (BOOL)appliedBlurDarkStyle {
    return self->_appliedBlurDarkStyle;
}

// [0x11b788..0x11b794]
- (void)setAppliedBlurDarkStyle:(BOOL)appliedBlurDarkStyle {
    self->_appliedBlurDarkStyle = appliedBlurDarkStyle;
    return;
}

// [0x11b794..0x11b7a0]
- (id)appliedExternalThemeImage {
    return self->_appliedExternalThemeImage;
}

// [0x11b7a0..0x11b7cc]
- (void)setAppliedExternalThemeImage:(id)appliedExternalThemeImage {
    self->_appliedExternalThemeImage = appliedExternalThemeImage;
    return;
}

// [0x11b7cc..0x11b7d8]
- (BOOL)appliedUsingExternalTheme {
    return self->_appliedUsingExternalTheme;
}

// [0x11b7d8..0x11b7e4]
- (void)setAppliedUsingExternalTheme:(BOOL)appliedUsingExternalTheme {
    self->_appliedUsingExternalTheme = appliedUsingExternalTheme;
    return;
}

// [0x11b7e4..0x11b7f0]
- (BOOL)isSyncingExternalTheme {
    return self->_isSyncingExternalTheme;
}

// [0x11b7f0..0x11b7fc]
- (void)setIsSyncingExternalTheme:(BOOL)isSyncingExternalTheme {
    self->_isSyncingExternalTheme = isSyncingExternalTheme;
    return;
}

// [0x11b7fc..0x11b818]
- (id)lastSampledImage {
    return self->_lastSampledImage;
}

// [0x11b818..0x11b828]
- (void)setLastSampledImage:(id)lastSampledImage {
    self->_lastSampledImage = lastSampledImage;
    return;
}

// [0x11b828..0x11b834]
- (double)cachedImageBodyLuma {
    return self->_cachedImageBodyLuma;
}

// [0x11b834..0x11b840]
- (void)setCachedImageBodyLuma:(double)cachedImageBodyLuma {
    self->_cachedImageBodyLuma = cachedImageBodyLuma;
    return;
}

// [0x11b840..0x11b84c]
- (double)cachedImageTopLuma {
    return self->_cachedImageTopLuma;
}

// [0x11b84c..0x11b858]
- (void)setCachedImageTopLuma:(double)cachedImageTopLuma {
    self->_cachedImageTopLuma = cachedImageTopLuma;
    return;
}

// [0x11b858..0x11b864]
- (BOOL)hasNotifiedLuminance {
    return self->_hasNotifiedLuminance;
}

// [0x11b864..0x11b870]
- (void)setHasNotifiedLuminance:(BOOL)hasNotifiedLuminance {
    self->_hasNotifiedLuminance = hasNotifiedLuminance;
    return;
}

// [0x11b870..0x11b87c]
- (BOOL)lastNotifiedDarkStyle {
    return self->_lastNotifiedDarkStyle;
}

// [0x11b87c..0x11b888]
- (void)setLastNotifiedDarkStyle:(BOOL)lastNotifiedDarkStyle {
    self->_lastNotifiedDarkStyle = lastNotifiedDarkStyle;
    return;
}

// [0x11b888..0x11b8a4]
- (id)observedWindowScene {
    return self->_observedWindowScene;
}

// [0x11b8a4..0x11b8b4]
- (void)setObservedWindowScene:(id)observedWindowScene {
    self->_observedWindowScene = observedWindowScene;
    return;
}

// [0x11b8b4..0x11b8c0]
- (id)sceneTraitRegistration {
    return self->_sceneTraitRegistration;
}

// [0x11b8c0..0x11b8ec]
- (void)setSceneTraitRegistration:(id)sceneTraitRegistration {
    self->_sceneTraitRegistration = sceneTraitRegistration;
    return;
}

// [0x11b8ec..0x11b954]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x11bb48..0x11bef8]
+ (id)detectExternalThemeBackgroundViewInRootView:(id)detectExternalThemeBackgroundViewInRootView excludingView:(id)excludingView includeMaskedViews:(id)includeMaskedViews extractedImage:(id *)extractedImage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x20, local_0x68, local_0xc0;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!extractedImage) goto label_0x11bb80;
    *extractedImage = 0;

label_0x11bb80: ;
    if (!detectExternalThemeBackgroundViewInRootView) goto label_0x11bbd4;
    r1 = detectExternalThemeBackgroundViewInRootView.bounds;
    r2 = UIScreen.mainScreen;
    r3 = [(id)r2 bounds];
    if (d8 <= 100) goto label_0x11bbdc;
    goto label_0x11bec0;

label_0x11bbd4: ;
    goto label_0x11bec4;

label_0x11bbdc: ;
    r4 = [NSHashTable weakObjectsHashTable];
    r5 = [includeMaskedViews countByEnumeratingWithState:&local_0x20 objects:&local_0xc0 count:16];
    if (!r5) goto label_0x11bc94;

label_0x11bc38: ;
    if ((*v8) == (*0x8000000000000000)) goto label_0x11bc48;
    r6 = DY_SDK_CALL(objc_enumerationMutation, includeMaskedViews);

label_0x11bc48: ;
    r7 = [v8[0] superview];
    if (!r7) goto label_0x11bc7c;
    r8 = [v8[0] isDescendantOfView:detectExternalThemeBackgroundViewInRootView];
    r9 = hook_or_fn_0x11bef8(&local_0x68, v8[0], r8, 0);
    if ((0 + 1) < r5) goto label_0x11bc3c;
    r10 = [includeMaskedViews countByEnumeratingWithState:&local_0x20 objects:&local_0xc0 count:16];
    if (r10) goto label_0x11bc38;
    r11 = hook_or_fn_0x11bef8(&local_0x68, detectExternalThemeBackgroundViewInRootView, 1, 0);
    r12 = hook_or_fn_0x11c158(&local_0x68, detectExternalThemeBackgroundViewInRootView, 5, 0);
    if (r10) goto label_0x11be74;
    r13 = detectExternalThemeBackgroundViewInRootView.superview;

label_0x11bce4: ;
    if (!r13) goto label_0x11be68;
    if (0 hi 7) goto label_0x11be68;
    r14 = hook_or_fn_0x11bef8(&local_0x68, r13, 0, 0);
    r15 = [(id)r13 subviews];
    r16 = [(id)r15 count];
    if (0 >= r16) goto label_0x11be2c;
    r17 = [(id)r15 objectAtIndexedSubscript:0];
    if (r17 == detectExternalThemeBackgroundViewInRootView) goto label_0x11be20;
    r18 = hook_or_fn_0x11c3a0(r17, excludingView, 0, 0);
    if ((r18 & 1)) goto label_0x11be20;
    r19 = [(id)r17 isHidden];
    if ((r19 & 1)) goto label_0x11be20;
    r20 = [(id)r17 alpha];
    if (d0 > d8) goto label_0x11be20;
    r21 = hook_or_fn_0x11c414(r17, excludingView, 0, 0);
    if ((r21 & 1)) goto label_0x11be20;
    r22 = [(id)r17 class];
    r23 = DY_SDK_CALL(NSStringFromClass, r22, excludingView, 0, 0);
    r24 = hook_or_fn_0x11c488(r23, excludingView, 0, 0);
    if ((r24 & 1)) goto label_0x11be20;
    r25 = hook_or_fn_0x11bef8(&local_0x68, r17, 0, 0);
    r26 = [(id)r17 subviews];
    r27 = [(id)r26 count];
    if (!r27) goto label_0x11be18;
    r28 = [(id)r26 count];
    if (r28 hi 4) goto label_0x11be18;
    r29 = [(id)r26 count];
    if (0 >= r29) goto label_0x11be18;
    r30 = [(id)r26 objectAtIndexedSubscript:0];
    r31 = hook_or_fn_0x11bef8(&local_0x68, r30, 0, 0);
    goto label_0x11bdd8;
    goto label_0x11bd24;

label_0x11be2c: ;
    if (v8) goto label_0x11be64;
    r32 = [(id)r13 superview];
    goto label_0x11bce4;
    if (r32) goto label_0x11be9c;
    if (!r13) goto label_0x11be9c;
    r33 = hook_or_fn_0x11c5a0(r13);
    goto label_0x11bea0;

label_0x11bea0: ;
    if (!extractedImage) goto label_0x11beb0;
    *extractedImage = r33;

label_0x11bec0: ;
    if ((*stack_chk_guard) != v8) goto label_0x11bef4;
    return r13;

label_0x11bef4: ;

label_0x11bc3c: ;
label_0x11bc7c: ;
label_0x11bc94: ;
label_0x11bd24: ;
label_0x11bdd8: ;
label_0x11be18: ;
label_0x11be20: ;
label_0x11be64: ;
label_0x11be68: ;
label_0x11be74: ;
label_0x11be9c: ;
label_0x11beb0: ;
label_0x11bec4: ;
    return (id)DYVal();
}

@end
