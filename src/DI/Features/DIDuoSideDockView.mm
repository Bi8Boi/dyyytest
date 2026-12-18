// ============================================================================
//  DIDuoSideDockView.mm
//  Subsystem : DI / Features
//  Hierarchy : DIDuoSideDockView : UIView <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x888f68 | Instance Size: 328 bytes
//  Members   : 35 ivars, 39 properties, 99 methods, 6 helper/hook funcs
//  Pref Keys : DYInsCleanHideBottomTabBar, DYInsDYskinDockGlow, DYInsDockCustomIconsEnabled, DYInsDuoDockOrder, DYInsDuoExtraBtnPosition, DYInsDuoExtraSearchBtn, DYInsJokerProfileDidChangeNotification, DYInsXStyleHideDockFriends (+4 more)
//  Class Refs: AWEUserService, CAGradientLayer, CAShapeLayer, CMMotionManager, DAIJokerProfile, DAIVideoExtractor, NSArray, NSMutableArray (+29 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4886a4..0x48898c] // Refs: DAIVideoExtractor, DIDuoSideDockView, UIApplication, UIWindowScene
DYVal hook_or_fn_0x4886a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal local_0x10, local_0x50, local_0x90;
    DYVal stack_chk_guard, v0, v2, v29, v30, v8;
    double d0 = 0.0, d2 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x45a55c(v30, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x488710;
    if (!*0x890ec8) goto label_0x48874c;
    r2 = [*0x890ec8 window];
    if (!r2) goto label_0x48874c;
    r3 = [*0x890ec8 window];
    goto label_0x488764;
    if (g_data_0x88bf3e != 1) goto label_0x488720;
    r4 = [(id)g_data_0x890ed0 stopDeviceMotionUpdates];
    g_data_0x88bf3e = 0;

label_0x488720: ;
    if (!g_data_0x890ec0) goto label_0x488974;
    r5 = [(id)g_data_0x890ec0 removeFromSuperview];
    g_data_0x890ec0 = 0;
    if ((*stack_chk_guard) != v8) goto label_0x488988;
    return g_data_0x890ec0;
    r6 = [DAIVideoExtractor activeKeyWindow];
    if (!*0x890ec8) goto label_0x488768;
    if (!r6) goto label_0x488788;
    r7 = [(id)r6 windowLevel];
    if (d0 == (*UIWindowLevelNormal)) goto label_0x48888c;
    r8 = UIApplication.sharedApplication;
    r9 = [(id)r8 connectedScenes];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (!r10) goto label_0x488884;

label_0x4887d0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x4887e0;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = [UIWindowScene class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r12);
    if (!(r13 & 1)) goto label_0x48886c;
    r14 = [(*v8)[0] windows];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (!r15) goto label_0x488868;

label_0x48881c: ;
    if ((*v8) == (*(*v8))) goto label_0x48882c;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);
    r17 = [(*v8)[0] windowLevel];
    if (d0 != d8) goto label_0x488844;
    r18 = [(*v8)[0] isHidden];
    if (!(r18 & 1)) goto label_0x488860;
    if ((0 + 1) < r15) goto label_0x488820;
    r19 = [(id)r14 countByEnumeratingWithState:&local_0x10 objects:&local_0x90 count:16];
    if (r19) goto label_0x48881c;
    goto label_0x488868;
    if ((0 + 1) < r10) goto label_0x4887d4;
    r20 = [(id)r9 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xf0) count:16];
    if (r20) goto label_0x4887d0;
    if (!r6) goto label_0x488970;

label_0x48888c: ;
    if (g_data_0x890ec0) goto label_0x488900;
    r21 = [(id)r6 bounds];
    r22 = [[DIDuoSideDockView alloc] initWithFrame:CGRectMake((d2 + -58), 280, 48, 318)];
    g_data_0x890ec0 = r22;
    r23 = [(id)g_data_0x890ec0 layer];
    r24 = [(id)r23 setZPosition:v2];

label_0x488900: ;
    r25 = [(id)v0 superview];
    if (r25 == r6) goto label_0x488928;
    r26 = [(id)g_data_0x890ec0 removeFromSuperview];
    r27 = [(id)r6 addSubview:g_data_0x890ec0];

label_0x488928: ;
    r28 = hook_or_fn_0x48898c(r6);
    r29 = [(id)g_data_0x890ec0 setHidden:r28];
    if (!r28) goto label_0x48895c;
    if (g_data_0x88bf3e != 1) goto label_0x488970;
    r30 = [(id)g_data_0x890ed0 stopDeviceMotionUpdates];
    g_data_0x88bf3e = 0;
    goto label_0x488970;

label_0x48895c: ;
    r31 = [(id)r6 bringSubviewToFront:g_data_0x890ec0];
    r32 = [(id)g_data_0x890ec0 rebuildAndSync];
    if ((*stack_chk_guard) != v8) goto label_0x488988;
    return r6;

label_0x488988: ;

label_0x488710: ;
label_0x48874c: ;
label_0x488764: ;
label_0x488768: ;
label_0x488788: ;
label_0x4887d4: ;
label_0x4887e0: ;
label_0x488820: ;
label_0x48882c: ;
label_0x488844: ;
label_0x488860: ;
label_0x488868: ;
label_0x48886c: ;
label_0x488884: ;
label_0x488970: ;
label_0x488974: ;
    return (DYVal)DYVal();
}

// [0x48898c..0x488c94] // Keys: DYInsCleanHideBottomTabBar | Refs: NSUserDefaults, UINavigationController
DYVal hook_or_fn_0x48898c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal v3, v30;
    double d12 = 0.0, d8 = 0.0;
    if (!(g_data_0x88bf39 & 1)) goto label_0x4889b4;
    goto label_0x488a88;

label_0x4889b4: ;
    if (!(g_data_0x88bf3c & 1)) goto label_0x4889c8;
    goto label_0x488a88;

label_0x4889c8: ;
    r1 = hook_or_fn_0x45a55c();
    if (!arg0) goto label_0x488a88;
    if (!r1) goto label_0x488a88;
    if (g_data_0x88bec7 != 1) goto label_0x488a44;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 objectForKey:@"DYInsCleanHideBottomTabBar"];
    if (!r3) goto label_0x488a84;
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 boolForKey:@"DYInsCleanHideBottomTabBar"];
    if ((r5 & 1)) goto label_0x488a88;

label_0x488a44: ;
    r6 = hook_or_fn_0x45a55c();
    if (!r6) goto label_0x488a88;
    if (g_data_0x8905c8 > 0) goto label_0x488a88;
    if (!*0x890580) goto label_0x488a84;
    r7 = [*0x890580 window];
    if (!r7) goto label_0x488a80;
    r8 = [*0x890580 isHidden];
    if (!(r8 & 1)) goto label_0x488aa4;
    return 1;
    r9 = [*0x890580 alpha];
    if (d8 ls 0.05) goto label_0x488a84;
    r10 = [*0x890580 window];
    r11 = [*0x890580 bounds];
    r12 = [*0x890580 convertRect:r10 toView:v3];
    r13 = DY_SDK_CALL(CGRectGetMaxX, r12, v30, r10);
    if (0.05 > 12) goto label_0x488a80;
    r14 = DY_SDK_CALL(CGRectGetMinX, r13, v30, r10);
    r15 = [(id)r10 bounds];
    r16 = DY_SDK_CALL(CGRectGetWidth, r15, v30, r10);
    if (d12 > (0.05 + -12)) goto label_0x488a80;
    r17 = DY_SDK_CALL(CGRectGetMinY, r16, v30, r10);
    r18 = [(id)r10 bounds];
    r19 = DY_SDK_CALL(CGRectGetHeight, r18, v30, r10);
    if (d8 > ((0.05 + -12) + -4)) goto label_0x488a80;
    if (!*0x8905c0) goto label_0x488b30;
    goto label_0x488b48;

label_0x488b30: ;
    r20 = hook_or_fn_0x468398(*0x890580);
    if (!r20) goto label_0x488c74;

label_0x488b48: ;
    r21 = [(id)r20 presentedViewController];
    if (!r21) goto label_0x488b7c;
    r22 = [(id)r20 presentedViewController];
    r23 = [(id)r22 isBeingDismissed];
    if (!r23) goto label_0x488c5c;

label_0x488b7c: ;
    r24 = [(id)r20 selectedViewController];
    r25 = [(id)r24 presentedViewController];
    if (!r25) goto label_0x488bc4;
    r26 = [(id)r24 presentedViewController];
    r27 = [(id)r26 isBeingDismissed];
    if (!r27) goto label_0x488c6c;
    r28 = [UINavigationController class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r28);
    if (!(r29 & 1)) goto label_0x488c64;
    r30 = [(id)r24 viewControllers];
    r31 = [(id)r30 count];
    if (r31 hi 1) goto label_0x488c54;
    r32 = [(id)r24 topViewController];
    r33 = [(id)r32 presentedViewController];
    if (!r33) goto label_0x488c7c;
    r34 = [(id)r24 topViewController];
    r35 = [(id)r34 presentedViewController];
    r36 = [(id)r35 isBeingDismissed];
    if ((r36 & 1)) goto label_0x488c80;

label_0x488c54: ;
    goto label_0x488c84;

label_0x488c5c: ;
    goto label_0x488c8c;

label_0x488c64: ;
    goto label_0x488c88;

label_0x488c6c: ;
    goto label_0x488c88;

label_0x488c74: ;
    goto label_0x488c8c;

label_0x488c80: ;
    goto label_0x488a80;

label_0x488a80: ;
label_0x488a84: ;
label_0x488a88: ;
label_0x488aa4: ;
label_0x488bc4: ;
label_0x488c7c: ;
label_0x488c84: ;
label_0x488c88: ;
label_0x488c8c: ;
    return (DYVal)DYVal();
}

// [0x48e304..0x48e344]
DYVal hook_or_fn_0x48e304(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] extraSearchBtn];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r2;
}

// [0x48e344..0x48e3a4] // Refs: UIView
DYVal hook_or_fn_0x48e344(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:UIView];
    return r1;
}

// [0x48e3a4..0x48e3d4]
DYVal hook_or_fn_0x48e3a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] extraSearchBtn];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

// [0x48e3d4..0x48e414]
DYVal hook_or_fn_0x48e3d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(CGAffineTransformMakeScale, arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] extraCircleBtn];
    r3 = [(id)r2 setTransform:&local_0x0];
    return r2;
}

#pragma mark - @implementation DIDuoSideDockView

@implementation DIDuoSideDockView

// [0x488c94..0x4891b8] // Keys: DYInsJokerProfileDidChangeNotification
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x4891ac;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setClipsToBounds:0];
    r5 = [NSMutableArray array];
    r1->_slotButtons = r5;
    r6 = [NSMutableArray array];
    r1->_iconBgViews = r6;
    r7 = [NSMutableArray array];
    r1->_slotIDs = r7;
    r1->_hoverSlotIndex = -1;
    r8 = [[UIVisualEffectView alloc] initWithEffect:0];
    r1->_capsuleGlass = r8;
    r9 = [r1->_capsuleGlass setFrame:CGRectMake(0.0, 0.0, d2, 260)];
    r10 = [UIColor blackColor];
    r11 = [(id)r10 CGColor];
    r12 = [r1->_capsuleGlass layer];
    r13 = [(id)r12 setShadowColor:r11];
    r14 = [r1->_capsuleGlass layer];
    r15 = [(id)r14 setShadowOpacity:r11];
    r16 = [r1->_capsuleGlass layer];
    r17 = [(id)r16 setShadowRadius:r11];
    r18 = [r1->_capsuleGlass layer];
    r19 = [(id)r18 setShadowOffset:r11];
    r20 = [(id)r1 addSubview:r1->_capsuleGlass];
    r21 = [UIBlurEffect effectWithStyle:11];
    r22 = [[UIVisualEffectView alloc] initWithEffect:r21];
    r1->_dragHighlightBubble = r22;
    r23 = [r1->_dragHighlightBubble setBounds:r21];
    r24 = [r1->_dragHighlightBubble setCenter:r21];
    r25 = [r1->_dragHighlightBubble setClipsToBounds:1];
    r26 = [r1->_dragHighlightBubble layer];
    r27 = [(id)r26 setCornerRadius:20];
    r28 = [r1->_dragHighlightBubble layer];
    r29 = [(id)r28 setBorderWidth:0.0];
    r30 = [r1->_dragHighlightBubble layer];
    r31 = [(id)r30 setCornerCurve:(*kCACornerCurveContinuous)];
    r32 = [r1->_dragHighlightBubble setUserInteractionEnabled:0];
    r33 = [r1->_dragHighlightBubble setAlpha:0.0];
    r34 = [r1->_dragHighlightBubble setHidden:1];
    r35 = [UISelectionFeedbackGenerator new];
    r1->_slideHaptic = r35;
    r36 = [[UIImageView alloc] initWithFrame:CGRectMake(8, 8, 32, 52)];
    r1->_collapsedAvatarIV = r36;
    r37 = [r1->_collapsedAvatarIV layer];
    r38 = [(id)r37 setCornerRadius:16];
    r39 = [r1->_collapsedAvatarIV setClipsToBounds:1];
    r40 = [r1->_collapsedAvatarIV setContentMode:2];
    r41 = [UIColor colorWithWhite:2 alpha:v3];
    r42 = [r1->_collapsedAvatarIV setBackgroundColor:r41];
    r43 = [r1->_collapsedAvatarIV layer];
    r44 = [(id)r43 setBorderWidth:1.4];
    r45 = [UIColor colorWithWhite:r41 alpha:v3];
    r46 = [(id)r45 CGColor];
    r47 = [r1->_collapsedAvatarIV layer];
    r48 = [(id)r47 setBorderColor:r46];
    r49 = [UIColor whiteColor];
    r50 = [r1->_collapsedAvatarIV setTintColor:r49];
    r51 = [UIImage systemImageNamed:@"person.crop.circle.fill"];
    r52 = [r1->_collapsedAvatarIV setImage:r51];
    r53 = [r1->_collapsedAvatarIV setUserInteractionEnabled:0];
    r54 = [r1->_collapsedAvatarIV setHidden:1];
    r55 = [r1->_collapsedAvatarIV setAlpha:0.0];
    r56 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleCollapsedExpandTap)];
    r57 = [(id)r56 setDelegate:r1];
    r58 = [r1->_capsuleGlass addGestureRecognizer:r56];
    r59 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleSlidePan:)];
    r1->_slidePanGesture = r59;
    r60 = [r1->_slidePanGesture setMaximumNumberOfTouches:1];
    r61 = [r1->_slidePanGesture setCancelsTouchesInView:1];
    r62 = [r1->_slidePanGesture setDelegate:r1];
    r63 = [r1->_capsuleGlass addGestureRecognizer:r1->_slidePanGesture];
    r64 = [[UILongPressGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleLongPressSlide:)];
    r1->_slideHoldGesture = r64;
    r65 = [r1->_slideHoldGesture setMinimumPressDuration:r1];
    r66 = [r1->_slideHoldGesture setAllowableMovement:r1];
    r67 = [r1->_slideHoldGesture setCancelsTouchesInView:0];
    r68 = [r1->_slideHoldGesture setDelegate:r1];
    r69 = [r1->_capsuleGlass addGestureRecognizer:r1->_slideHoldGesture];
    r70 = [[UIVisualEffectView alloc] initWithEffect:0];
    r1->_extraCircleGlass = r70;
    r71 = [r1->_extraCircleGlass setFrame:CGRectMake(0.0, 270, 32, 52)];
    r72 = [(id)r1 addSubview:r1->_extraCircleGlass];
    r73 = [UIButton buttonWithType:0];
    r1->_extraCircleBtn = r73;
    r74 = [r1->_extraCircleGlass bounds];
    r75 = [r1->_extraCircleBtn setFrame:CGRectMake(0.0, 270, 32, 52)];
    r76 = [r1->_extraCircleBtn addTarget:r1 action:@selector(handleExtraCircleTap) forControlEvents:64];
    r77 = [r1->_extraCircleGlass contentView];
    r78 = [(id)r77 addSubview:r1->_extraCircleBtn];
    r79 = [[UIVisualEffectView alloc] initWithEffect:0];
    r1->_extraSearchGlass = r79;
    r80 = [r1->_extraSearchGlass setFrame:CGRectMake(0.0, 328, 32, 52)];
    r81 = [r1->_extraSearchGlass setHidden:1];
    r82 = [(id)r1 addSubview:r1->_extraSearchGlass];
    r83 = [UIButton buttonWithType:0];
    r1->_extraSearchBtn = r83;
    r84 = [r1->_extraSearchGlass bounds];
    r85 = [r1->_extraSearchBtn setFrame:CGRectMake(0.0, 328, 32, 52)];
    r86 = [r1->_extraSearchBtn addTarget:r1 action:@selector(handleExtraSearchTap) forControlEvents:64];
    r87 = [r1->_extraSearchGlass contentView];
    r88 = [(id)r87 addSubview:r1->_extraSearchBtn];
    r89 = NSNotificationCenter.defaultCenter;
    r90 = [(id)r89 addObserver:r1 selector:@selector(handleAvatarChange:) name:@"DYInsJokerProfileDidChangeNotification" object:0];

label_0x4891ac: ;
    return r1;
}

// [0x4891b8..0x489214]
- (void)dealloc {
    DYVal r1, r2, r3, r4;
    r1 = [self->_collapseTimer invalidate];
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [(id)r2 removeObserver:self];
    r4 = [super dealloc];
    return;
}

// [0x489214..0x48932c]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [UITapGestureRecognizer class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, gestureRecognizerShouldBegin, r1, gestureRecognizerShouldBegin);
    r3 = [self isIdleCollapsed];
    if ((r2 & 1)) goto label_0x48931c;
    if (!r3) goto label_0x489280;
    r4 = [self slidePanGesture];
    if (gestureRecognizerShouldBegin == r4) goto label_0x489314;
    r5 = [self slideHoldGesture];
    if (gestureRecognizerShouldBegin == r5) goto label_0x489318;

label_0x489280: ;
    r6 = [self slidePanGesture];
    if (gestureRecognizerShouldBegin == r6) goto label_0x4892a4;
    goto label_0x48931c;

label_0x4892a4: ;
    r7 = [self slotButtons];
    r8 = [(id)r7 count];
    if (!r8) goto label_0x489318;
    r9 = [self slidePanGesture];
    r10 = [self capsuleGlass];
    r11 = [(id)r9 velocityInView:r10];
    r12 = [self isDraggingSelect];
    goto label_0x48931c;

label_0x489318: ;
    return 0;

label_0x489314: ;
label_0x48931c: ;
    return (BOOL)DYVal();
}

// [0x48932c..0x4893e4]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2, r3, r4;
    r1 = [self slidePanGesture];
    if (gestureRecognizer != r1) goto label_0x489378;
    r2 = [self slideHoldGesture];
    if (shouldRecognizeSimultaneouslyWithGestureRecognizer == r2) goto label_0x4893c4;

label_0x489378: ;
    r3 = [self slideHoldGesture];
    if (gestureRecognizer == r3) goto label_0x489398;
    goto label_0x4893b4;

label_0x489398: ;
    r4 = [0 slidePanGesture];
    if (gestureRecognizer == r1) goto label_0x4893c8;
    goto label_0x4893cc;

label_0x4893c4: ;
    return 1;

label_0x4893b4: ;
label_0x4893c8: ;
label_0x4893cc: ;
    return (BOOL)DYVal();
}

// [0x4893e4..0x489430]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1;
    r1 = [super hitTest:hitTest withEvent:withEvent];
    return ((r1 == self) ? 0 : r1);
}

// [0x489430..0x48945c]
- (void)handleAvatarChange:(id)handleAvatarChange {
    DYVal r1, r2;
    r1 = [self setCachedAvatar:0];
    r2 = [self setFetchedAvatarURL:0];
    [self fetchMyAvatarIfNeeded];
    return;
}

// [0x48945c..0x4897a8]
- (void)fetchMyAvatarIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x30, local_0x78, local_0x8;
    DYVal stack_chk_guard, v0, v2, v8, w1;
    r1 = [DAIJokerProfile activeTargetAvatarURLString];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x48949c;
    goto label_0x4895fc;

label_0x48949c: ;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"sharedService");
    if (!DY_SDK_CALL(NSClassFromString, @"AWEUserService")) goto label_0x4895fc;
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r3);
    if (!(r4 & 1)) goto label_0x4895f0;
    r5 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWEUserService"), r3, v2);
    r6 = DY_SDK_CALL(NSSelectorFromString, @"currentLoginUser", r3);
    if (!r5) goto label_0x489514;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r6);
    if (!(r7 & 1)) goto label_0x489514;
    r8 = objc_msgSend(r5, r6, v2);
    if (!r8) goto label_0x489514;
    goto label_0x489564;

label_0x489514: ;
    r9 = hook_or_fn_0x494254(r5, @"serviceImp");
    if (!r9) goto label_0x489554;
    r10 = DY_SDK_CALL(objc_opt_respondsToSelector, r9, r6);
    if (!(r10 & 1)) goto label_0x489554;
    r11 = objc_msgSend(r9, r6, v2);
    goto label_0x489558;

label_0x489554: ;
    if (!0) goto label_0x4895f0;
    r12 = [@[@"avatarMedium", @"avatarThumb", @"avatarLarger"] countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (!r12) goto label_0x4895ec;

label_0x48958c: ;
    if ((*v8) == (*v8)) goto label_0x48959c;
    r13 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarMedium", @"avatarThumb", @"avatarLarger"]);

label_0x48959c: ;
    r14 = hook_or_fn_0x494254(0, v8[0]);
    r15 = hook_or_fn_0x4942d0(r14, v8[0]);
    r16 = [(id)r15 length];
    if (r16) goto label_0x4895f8;
    if ((0 + 1) < r12) goto label_0x489590;
    r17 = [@[@"avatarMedium", @"avatarThumb", @"avatarLarger"] countByEnumeratingWithState:&local_0x30 objects:&local_0x78 count:16];
    if (r17) goto label_0x48958c;

label_0x4895f0: ;
    goto label_0x4895fc;
    r18 = [0 length];
    if (!r18) goto label_0x489754;
    r19 = [self cachedAvatar];
    if (!r19) goto label_0x4896a0;
    r20 = [self fetchedAvatarURL];
    r21 = [(id)r20 isEqualToString:0];
    if (!r21) goto label_0x4896a0;
    r22 = [self cachedAvatar];
    r23 = [self meAvatarIV];
    r24 = [(id)r23 setImage:r22];
    r25 = [self cachedAvatar];
    r26 = [self collapsedAvatarIV];
    r27 = [(id)r26 setImage:r25];
    goto label_0x489750;

label_0x4896a0: ;
    r28 = [(id)r26 fetchedAvatarURL];
    r29 = [(id)r28 isEqualToString:0];
    if ((r29 & 1)) goto label_0x489754;
    r30 = [(id)r26 setFetchedAvatarURL:0];
    r31 = [NSURL URLWithString:0];
    if (!r31) goto label_0x489750;
    *&local_0x78 = /* weak */ r26;
    r32 = [NSURLSession sharedSession];
    r33 = [(id)r32 dataTaskWithURL:r31 completionHandler:&local_0x8];
    r34 = [(id)r33 resume];
    if ((*stack_chk_guard) != &hook_or_fn_0x494468) goto label_0x489768;
    return;

label_0x489768: ;
    goto label_0x48977c;
    goto label_0x489798;
    goto label_0x48977c;
    if (w1 != 1) goto label_0x4897a4;
    r35 = DY_SDK_CALL(objc_begin_catch, v0);
    r36 = DY_SDK_CALL(objc_end_catch, r35);
    goto label_0x4895f0;
    goto label_0x4897a4;
    r37 = __Unwind_Resume(&local_0x78);

label_0x489558: ;
label_0x489564: ;
label_0x489590: ;
label_0x4895ec: ;
label_0x4895f8: ;
label_0x4895fc: ;
label_0x489750: ;
label_0x489754: ;
label_0x48977c: ;
label_0x489798: ;
label_0x4897a4: ;
    return;
}

// [0x4897a8..0x4898a8]
- (void)resetAutoCollapseTimer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x28;
    DYVal v0, v30, v4;
    r1 = [self collapseTimer];
    r2 = [(id)r1 invalidate];
    r3 = [self setCollapseTimer:0];
    r4 = hook_or_fn_0x45c014(r3, v30, 0);
    if (!r4) goto label_0x48986c;
    if ((g_data_0x88bf39 & 1)) goto label_0x48986c;
    r5 = [self isDraggingSelect];
    if ((r5 & 1)) goto label_0x489894;
    r6 = [self slotIDs];
    r7 = [(id)r6 count];
    if (!r7) goto label_0x489894;
    *&local_0x28 = /* weak */ self;
    r8 = [NSTimer scheduledTimerWithTimeInterval:0 repeats:&local_0x0 block:v4];
    r9 = [self setCollapseTimer:r8];
    goto label_0x489894;

label_0x48986c: ;
    if (r8) goto label_0x489894;
    r10 = [self isIdleCollapsed];
    if (!r10) goto label_0x489894;
    [self setIdleCollapsed:0 animated:1];
    return;

label_0x489894: ;
    return;
    r11 = __Unwind_Resume(v0);
    return;
}

// [0x4898a8..0x489e4c]
- (void)setIdleCollapsed:(BOOL)idleCollapsed animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal local_0x118, local_0x140, local_0x200, local_0x238, local_0xd0;
    DYVal stack_chk_guard, v0, v30, v5, v6, v7, v8;
    double d3 = 0.0;
    r1 = [self isIdleCollapsed];
    if (idleCollapsed == r1) goto label_0x489e30;
    if (!idleCollapsed) goto label_0x489948;
    r2 = [self slotIDs];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x489e30;
    if ((g_data_0x88bf39 & 1)) goto label_0x489e30;
    r4 = [self setIsIdleCollapsed:1];
    r5 = [self expandedCapsuleFrame];
    r6 = DY_SDK_CALL(CGRectGetMinY, r5, v30, 1, animated);
    r7 = [self expandedCapsuleFrame];
    r8 = DY_SDK_CALL(CGRectGetMaxY, r7, v30, 1, animated);
    goto label_0x489964;

label_0x489948: ;
    r9 = [(id)v0 setIsIdleCollapsed:0];
    r10 = [self expandedCapsuleFrame];

label_0x489964: ;
    r11 = DY_SDK_CALL(CGRectGetMidX);
    r12 = DY_SDK_CALL(CGRectGetMidY, r11);
    r13 = DY_SDK_CALL(CGRectGetWidth, r12);
    r14 = DY_SDK_CALL(CGRectGetHeight, r13);
    r15 = [self capsuleGlass];
    r16 = [(id)r15 setTransform:&local_0x200];
    r17 = [self extraCircleGlass];
    r18 = [(id)r17 setTransform:&local_0x200];
    r19 = [self expandedExtraFrame];
    r20 = DY_SDK_CALL(CGRectGetWidth, r19, &local_0x200);
    r21 = [self expandedExtraFrame];
    r22 = DY_SDK_CALL(CGRectGetHeight, r21, &local_0x200);
    r23 = [self extraCircleGlass];
    r24 = [(id)r23 setBounds:&local_0x200];
    r25 = [self extraSearchGlass];
    r26 = [(id)r25 setTransform:&local_0x200];
    r27 = [self expandedSearchFrame];
    r28 = DY_SDK_CALL(CGRectGetWidth, r27, &local_0x200);
    r29 = [self expandedSearchFrame];
    r30 = DY_SDK_CALL(CGRectGetHeight, r29, &local_0x200);
    r31 = [self extraSearchGlass];
    r32 = [(id)r31 setBounds:&local_0x200];
    if (!idleCollapsed) goto label_0x489bb8;
    r33 = [self collapsedAvatarIV];
    r34 = [(id)r33 setHidden:0];
    r35 = [self collapsedAvatarIV];
    r36 = [(id)r35 setTransform:&local_0x200];
    r37 = [self cachedAvatar];
    if (r37) goto label_0x489ad4;
    r38 = [UIImage systemImageNamed:@"person.crop.circle.fill"];

label_0x489ad4: ;
    r39 = [self collapsedAvatarIV];
    r40 = [(id)r39 setImage:r38];
    if (r37) goto label_0x489af4;
    r41 = [self collapsedAvatarIV];
    r42 = [(id)r41 setFrame:CGRectMake(8, 8, 32, d3)];
    r43 = [self collapsedAvatarIV];
    r44 = [(id)r43 superview];
    r45 = [self capsuleGlass];
    r46 = [(id)r45 contentView];
    if (r44 == r46) goto label_0x489bb8;
    r47 = [self capsuleGlass];
    r48 = [(id)r47 contentView];
    r49 = [self collapsedAvatarIV];
    r50 = [(id)r48 addSubview:r49];
    r51 = [self expandedExtraFrame];
    r52 = DY_SDK_CALL(CGRectGetMidX, r51, r49);
    r53 = [self expandedExtraFrame];
    r54 = DY_SDK_CALL(CGRectGetMidY, r53, r49);
    r55 = [self expandedExtraFrame];
    r56 = DY_SDK_CALL(CGRectGetMidX, r55, r49);
    r57 = DY_SDK_CALL(CGRectGetMidY, r56, r49);
    r58 = [self expandedSearchFrame];
    r59 = DY_SDK_CALL(CGRectGetMidX, r58, r49);
    r60 = [self expandedSearchFrame];
    r61 = DY_SDK_CALL(CGRectGetMidY, r60, r49);
    r62 = [self expandedSearchFrame];
    r63 = DY_SDK_CALL(CGRectGetMidX, r62, r49);
    r64 = DY_SDK_CALL(CGRectGetMidY, r63, r49);
    if (!animated) goto label_0x489cec;
    if (!(idleCollapsed & 1)) goto label_0x489cfc;
    r65 = DY_SDK_CALL(CGAffineTransformMakeScale, &local_0x118, r49);
    r66 = [self collapsedAvatarIV];
    goto label_0x489df0;
    (&local_0x140[0x10])(&local_0x140, r49);
    return;
    (&local_0x118[0x10])(&local_0x118, 1, r49);
    return;
    goto label_0x489e28;
    r67 = [self slotButtons];
    r68 = [(id)r67 countByEnumeratingWithState:&local_0xd0 objects:&local_0x238 count:16];
    if (!r68) goto label_0x489d80;

label_0x489d2c: ;

label_0x489d30: ;
    if ((*v8) == (*&local_0x118[0x10])) goto label_0x489d40;
    r69 = DY_SDK_CALL(objc_enumerationMutation, r67);

label_0x489d40: ;
    r70 = DY_SDK_CALL(CGAffineTransformMakeScale);
    r71 = [v8[0] setTransform:&local_0x200];
    if ((0 + 1) < r68) goto label_0x489d30;
    r72 = [(id)r67 countByEnumeratingWithState:&local_0xd0 objects:&local_0x238 count:16];
    if (r72) goto label_0x489d2c;
    r73 = [self extraCircleGlass];
    r74 = [(id)r73 isHidden];
    if ((r74 & 1)) goto label_0x489e00;
    r75 = [self extraCircleGlass];
    r76 = [(id)r75 setCenter:&local_0xd0];
    r77 = DY_SDK_CALL(CGAffineTransformMakeScale, r75, &local_0xd0, &local_0x238);
    r78 = [self extraCircleBtn];

label_0x489df0: ;
    r79 = [(id)v0 setTransform:&local_0x200];
    r80 = [UIView animateWithDuration:6 delay:&local_0x140 usingSpringWithDamping:&local_0x118 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x489e30: ;
    if ((*stack_chk_guard) != v8) goto label_0x489e48;
    return;

label_0x489e48: ;

label_0x489af4: ;
label_0x489bb8: ;
label_0x489cec: ;
label_0x489cfc: ;
label_0x489d80: ;
label_0x489e00: ;
label_0x489e28: ;
    return;
}

// [0x489e4c..0x489e94]
- (void)handleCollapsedExpandTap {
    DYVal r1, r2, r3, r4;
    r1 = [self isIdleCollapsed];
    if (!r1) goto label_0x489e8c;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];
    r4 = [self setIdleCollapsed:0 animated:1];
    [self resetAutoCollapseTimer];
    return;

label_0x489e8c: ;
    return;
}

// [0x489e94..0x48a008]
- (void)applyDragBubbleMaterial {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v0, v2, v3;
    r1 = hook_or_fn_0x45c7b8(self);
    if (!r1) goto label_0x489ebc;
    r2 = hook_or_fn_0x45c7f0(r1);
    if (r2 != 1) goto label_0x489f74;

label_0x489ebc: ;

label_0x489ec4: ;
    r3 = [self dragHighlightBubble];
    r4 = [(id)r3 setOverrideUserInterfaceStyle:2];
    r5 = hook_or_fn_0x45c78c(r3, 2);
    if (!(r5 & 1)) goto label_0x489f1c;
    r6 = [self dragHighlightBubble];
    r7 = [(id)r6 setEffect:0];
    if (!(1 & 1)) goto label_0x489f88;
    goto label_0x489f94;

label_0x489f1c: ;
    r8 = [UIBlurEffect effectWithStyle:((r2 != 1) ? 11 : 16)];
    r9 = [self dragHighlightBubble];
    r10 = [(id)r9 setEffect:r8];
    r11 = [UIColor clearColor];
    goto label_0x489fa0;

label_0x489f74: ;
    r12 = hook_or_fn_0x45c7f0();
    if (!r12) goto label_0x489ff0;
    goto label_0x489ec4;

label_0x489f88: ;

label_0x489f94: ;
    r13 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r14 = [self dragHighlightBubble];
    r15 = [(id)r14 setBackgroundColor:r13];
    r16 = [self dragHighlightBubble];
    r17 = [(id)r16 layer];
    r18 = [(id)r17 setBorderWidth:0.0];
    return;
    r19 = hook_or_fn_0x457224(r16, r13);
    goto label_0x489ec4;

label_0x489fa0: ;
label_0x489ff0: ;
    return;
}

// [0x48a008..0x48a130]
- (double)clampedIndicatorCenterY:(double)clampedIndicatorCenterY outRubberBand:(double *)outRubberBand {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!clampedIndicatorCenterY) goto label_0x48a02c;
    *clampedIndicatorCenterY = 0;

label_0x48a02c: ;
    r1 = [self slotButtons];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x48a124;
    r3 = [self slotButtons];
    r4 = [(id)r3 firstObject];
    r5 = [(id)r4 frame];
    r6 = DY_SDK_CALL(CGRectGetMidY, r5);
    r7 = [self slotButtons];
    r8 = [(id)r7 lastObject];
    r9 = [(id)r8 frame];
    r10 = DY_SDK_CALL(CGRectGetMidY, r9);
    if (d8 <= d9) goto label_0x48a0e8;
    if (!clampedIndicatorCenterY) goto label_0x48a0d4;
    *clampedIndicatorCenterY = -7;
    goto label_0x48a124;

label_0x48a0e8: ;
    if (d8 <= d10) goto label_0x48a124;
    if (!clampedIndicatorCenterY) goto label_0x48a114;
    *clampedIndicatorCenterY = 7;

label_0x48a124: ;
    return d0;

label_0x48a0d4: ;
label_0x48a114: ;
    return (double)DYVal();
}

// [0x48a130..0x48a258]
- (void)applyHoverSlotVisual:(NSInteger)applyHoverSlotVisual animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    DYVal v30, v6, v7;
    if (((applyHoverSlotVisual >> 63) & 1)) goto label_0x48a254;
    r1 = [self slotButtons];
    r2 = [(id)r1 count];
    if (applyHoverSlotVisual >= r2) goto label_0x48a240;
    r3 = [self hoverSlotIndex];
    r4 = [self setHoverSlotIndex:applyHoverSlotVisual];
    if (r3 == applyHoverSlotVisual) goto label_0x48a1e0;
    r5 = hook_or_fn_0x45c5d0(r4, v30, applyHoverSlotVisual, animated);
    if (!r5) goto label_0x48a1a4;
    r6 = [self slideHaptic];
    r7 = [(id)r6 selectionChanged];

label_0x48a1a4: ;
    r8 = hook_or_fn_0x45bd90();
    r9 = hook_or_fn_0x464340(r8);
    r10 = hook_or_fn_0x45c7b8(r9);
    r11 = [self updateSlotIconsWithStyle:r8 badgeText:((r9 == 0) ? @"" : r9) insHome:r10 overrideIndex:applyHoverSlotVisual];
    if (!animated) goto label_0x48a238;
    r12 = [UIView animateWithDuration:6 delay:&local_0x0 usingSpringWithDamping:0 initialSpringVelocity:applyHoverSlotVisual options:v6 animations:v7 completion:0x5c0000];
    goto label_0x48a23c;
    (&local_0x0[0x10])(&local_0x0, 6, &local_0x0);
    return;

label_0x48a240: ;

label_0x48a254: ;
    return;

label_0x48a1e0: ;
label_0x48a238: ;
label_0x48a23c: ;
    return;
}

// [0x48a258..0x48a5b4]
- (void)beginInteractiveSlideAtY:(double)beginInteractiveSlideAtY {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x40, local_0x8;
    DYVal v0, v2, v29, v3, v5, v6, v7;
    r1 = [self isDraggingSelect];
    if ((r1 & 1)) goto label_0x48a578;
    r2 = [self slotButtons];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x48a578;
    r4 = [self setIsDraggingSelect:1];
    r5 = [self collapseTimer];
    r6 = [(id)r5 invalidate];
    r7 = [self setCollapseTimer:0];
    r8 = [self isIdleCollapsed];
    if (!r8) goto label_0x48a2dc;
    r9 = [self setIdleCollapsed:0 animated:1];

label_0x48a2dc: ;
    r10 = hook_or_fn_0x45c5d0();
    if (!r10) goto label_0x48a2fc;
    r11 = [self slideHaptic];
    r12 = [(id)r11 prepare];

label_0x48a2fc: ;
    r13 = [self applyDragBubbleMaterial];
    r14 = [self dragHighlightBubble];
    r15 = [(id)r14 superview];
    r16 = [self capsuleGlass];
    r17 = [(id)r16 contentView];
    r18 = [self capsuleGlass];
    r19 = [(id)r18 contentView];
    r20 = [self dragHighlightBubble];
    if (r15 == r17) goto label_0x48a398;
    r21 = [(id)r19 insertSubview:r20 atIndex:0];
    goto label_0x48a39c;

label_0x48a398: ;
    r22 = [(id)v0 sendSubviewToBack:v2];
    r23 = [self clampedIndicatorCenterY:(v29 - 0x68) outRubberBand:v3];
    r24 = [self capsuleGlass];
    r25 = [(id)r24 bounds];
    r26 = DY_SDK_CALL(CGRectGetMidX, r25, (v29 - 0x68));
    r27 = [self setDragRubberBandY:(v29 - 0x68)];
    r28 = hook_or_fn_0x45c7b8(r27, (v29 - 0x68));
    if (!r28) goto label_0x48a3f4;
    r29 = hook_or_fn_0x45c7f0(r28, (v29 - 0x68));
    if (r29 != 1) goto label_0x48a598;

label_0x48a3f4: ;

label_0x48a3f8: ;
    r30 = hook_or_fn_0x45c78c();
    r31 = [self dragHighlightBubble];
    r32 = [(id)r31 setHidden:0];
    r33 = [self dragHighlightBubble];
    r34 = [(id)r33 setBounds:0];
    r35 = [self dragHighlightBubble];
    r36 = [(id)r35 layer];
    r37 = [(id)r36 setCornerRadius:20];
    r38 = [self dragHighlightBubble];
    r39 = [(id)r38 setCenter:0];
    r40 = [self dragHighlightBubble];
    r41 = [(id)r40 setAlpha:0.0];
    r42 = DY_SDK_CALL(CGAffineTransformMakeScale, r40, 0);
    r43 = [self dragHighlightBubble];
    r44 = [(id)r43 setTransform:&local_0x40];
    r45 = [self slotIndexForPointY:&local_0x40];
    r46 = [self setHoverSlotIndex:-1];
    r47 = [self applyHoverSlotVisual:r45 animated:1];
    r48 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x48a578: ;
    return;

label_0x48a598: ;
    r49 = hook_or_fn_0x45c7f0();
    if (!r49) goto label_0x48a5a8;
    goto label_0x48a3f8;
    r50 = hook_or_fn_0x457224(self);
    goto label_0x48a3f8;

label_0x48a39c: ;
label_0x48a5a8: ;
    return;
}

// [0x48a5b4..0x48a714]
- (void)updateInteractiveSlideAtY:(double)updateInteractiveSlideAtY velocityY:(double)velocityY {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    DYVal v2, v29, v5, v6;
    r1 = [self isDraggingSelect];
    if (!(r1 & 1)) goto label_0x48a6f8;
    r2 = [self clampedIndicatorCenterY:(v29 - 0x38) outRubberBand:velocityY];
    r3 = [self capsuleGlass];
    r4 = [(id)r3 bounds];
    r5 = DY_SDK_CALL(CGRectGetMidX, r4, (v29 - 0x38), velocityY);
    r6 = [self setDragRubberBandY:(v29 - 0x38)];
    r7 = DY_SDK_CALL(CGAffineTransformMakeScale, r6, (v29 - 0x38), velocityY);
    r8 = [UIView animateWithDuration:0x20006 delay:&local_0x8 options:0 animations:v5 completion:v6];
    r9 = [self slotIndexForPointY:0x20006];
    r10 = [self hoverSlotIndex];
    if (r9 == r10) goto label_0x48a6e4;
    r11 = [self applyHoverSlotVisual:r9 animated:1];

label_0x48a6e4: ;
    return;
    [self beginInteractiveSlideAtY:v2];
    return;

label_0x48a6f8: ;
    return;
}

// [0x48a714..0x48a8d8]
- (void)endInteractiveSlideAndCommit:(BOOL)endInteractiveSlideAndCommit {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x0, local_0x28;
    DYVal v30, v5, v6, v7;
    r1 = [self isDraggingSelect];
    if (!r1) goto label_0x48a8d0;
    r2 = [self hoverSlotIndex];
    r3 = [self setIsDraggingSelect:0];
    r4 = [self setHoverSlotIndex:-1];
    r5 = [self setDragRubberBandY:-1];
    r6 = [self capsuleGlass];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectGetMidX, r7, v30, -1);
    r9 = [self dragHighlightBubble];
    r10 = [(id)r9 center];
    if (((r2 >> 63) & 1)) goto label_0x48a7e4;
    r11 = [self slotButtons];
    r12 = [(id)r11 count];
    if (r2 >= r12) goto label_0x48a7e4;
    r13 = [self slotButtons];
    r14 = [(id)r13 objectAtIndexedSubscript:r2];
    r15 = [(id)r14 frame];
    r16 = DY_SDK_CALL(CGRectGetMidY, r15, v30, r2);
    r17 = [UIView animateWithDuration:6 delay:&local_0x28 usingSpringWithDamping:&local_0x0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    if (!endInteractiveSlideAndCommit) goto label_0x48a890;
    if (((r2 >> 63) & 1)) goto label_0x48a890;
    r18 = [self slotButtons];
    r19 = [(id)r18 count];
    if (r2 >= r19) goto label_0x48a890;
    r20 = [self slotButtons];
    r21 = [(id)r20 objectAtIndexedSubscript:r2];
    r22 = [(id)r21 tag];
    r23 = [self triggerSlotID:r22];
    goto label_0x48a8c4;

label_0x48a890: ;
    r24 = hook_or_fn_0x45bd90();
    r25 = hook_or_fn_0x464340(r24);
    r26 = hook_or_fn_0x45c7b8(r25);
    r27 = [self updateSlotIconsWithStyle:r24 badgeText:((r25 == 0) ? @"" : r25) insHome:r26 overrideIndex:-1];
    r28 = [self resetAutoCollapseTimer];

label_0x48a8d0: ;
    return;

label_0x48a7e4: ;
label_0x48a8c4: ;
    return;
}

// [0x48a8d8..0x48a970]
- (void)handleSlidePan:(id)handleSlidePan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v3;
    r1 = [self capsuleGlass];
    r2 = [handleSlidePan locationInView:r1];
    r3 = [self capsuleGlass];
    r4 = [handleSlidePan velocityInView:r3];
    r5 = [handleSlidePan state];
    if (r5 != 1) goto label_0x48a940;
    r6 = [self beginInteractiveSlideAtY:r3];
    goto label_0x48a964;
    r7 = [handleSlidePan state];
    if (r7 != 2) goto label_0x48a958;
    r8 = [self updateInteractiveSlideAtY:r3 velocityY:v3];
    goto label_0x48a964;
    r9 = [handleSlidePan state];
    r10 = [self endInteractiveSlideAndCommit:(r9 == 3)];

label_0x48a964: ;
    return;

label_0x48a940: ;
label_0x48a958: ;
    return;
}

// [0x48a970..0x48aa18]
- (void)handleLongPressSlide:(id)handleLongPressSlide {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v2, v3;
    r1 = [self capsuleGlass];
    r2 = [handleLongPressSlide locationInView:r1];
    r3 = [handleLongPressSlide state];
    if (r3 != 1) goto label_0x48a9c4;
    r4 = [self beginInteractiveSlideAtY:r1];

label_0x48a9b8: ;
    return;
    r5 = [handleLongPressSlide state];
    r6 = [self slidePanGesture];
    r7 = [(id)r6 state];
    if (r5 != 2) goto label_0x48aa00;
    if (r7 == 2) goto label_0x48a9b8;
    r8 = [self updateInteractiveSlideAtY:v2 velocityY:v3];
    goto label_0x48a9b8;

label_0x48aa00: ;
    if (r7 == 2) goto label_0x48a9b8;
    r9 = [handleLongPressSlide state];
    r10 = [self endInteractiveSlideAndCommit:(r9 == 3)];
    goto label_0x48a9b8;

label_0x48a9c4: ;
    return;
}

// [0x48aa18..0x48aad8]
- (NSInteger)slotIndexForPointY:(double)slotIndexForPointY {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self slotButtons];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x48aabc;

label_0x48aa54: ;
    r3 = [self slotButtons];
    r4 = [(id)r3 count];
    if (0 >= r4) goto label_0x48aac0;
    r5 = [self slotButtons];
    r6 = [(id)r5 objectAtIndexedSubscript:0];
    r7 = [(id)r6 frame];
    r8 = DY_SDK_CALL(CGRectGetMidY, r7, 0);
    goto label_0x48aa54;

label_0x48aabc: ;

label_0x48aac0: ;
    return -1;
}

// [0x48aad8..0x48ca40] // Keys: DYInsDockCustomIconsEnabled, DYInsDuoDockOrder, DYInsDuoExtraBtnPosition, DYInsDuoExtraSearchBtn
- (void)rebuildAndSync {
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
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327, r328, r329, r330, r331, r332, r333, r334, r335, r336;
    DYVal r337, r338, r339, r340, r341, r342, r343, r344, r345, r346, r347, r348, r349, r350, r351, r352;
    DYVal r353, r354, r355, r356, r357, r358, r359, r360, r361, r362, r363, r364, r365, r366, r367, r368;
    DYVal r369, r370, r371, r372, r373, r374, r375, r376, r377, r378, r379, r380, r381, r382, r383, r384;
    DYVal r385, r386, r387, r388, r389, r390, r391, r392, r393, r394, r395, r396, r397, r398, r399, r400;
    DYVal r401, r402, r403, r404, r405, r406, r407, r408, r409, r410, r411, r412, r413, r414, r415, r416;
    DYVal r417, r418, r419, r420, r421, r422, r423;
    DYVal local_0x150, local_0x190, local_0x2c0, local_0x330, local_0x370, local_0x390, local_0x410, local_0x490, local_0x510, local_0x540;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5, v8, v9;
    double d0 = 0.0, d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = hook_or_fn_0x493138(@"DYInsDuoDockOrder", @[@"home", @"friends", @"publish", @"message", @"me"]);
    r2 = [NSMutableArray array];
    r3 = [(id)r1 countByEnumeratingWithState:&local_0x330 objects:&local_0x540 count:16];
    if (!r3) goto label_0x48acb4;

label_0x48ab88: ;

label_0x48ab8c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x48aba0;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x48aba0: ;
    r5 = [v8[0] isEqualToString:@"home"];
    if (!r5) goto label_0x48abc4;
    r6 = hook_or_fn_0x493300(r5, @"home");
    if (!r6) goto label_0x48ac64;
    r7 = DKPrefBool(@"DYInsXStyleHideDockHome", @"home");
    if (!r7) goto label_0x48ac64;
    r8 = [v8[0] isEqualToString:@"friends"];
    if (!r8) goto label_0x48abe8;
    r9 = hook_or_fn_0x493300(r8, @"friends");
    if (!r9) goto label_0x48ac6c;
    r10 = DKPrefBool(@"DYInsXStyleHideDockFriends", @"friends");
    if (!r10) goto label_0x48ac6c;
    r11 = [v8[0] isEqualToString:@"publish"];
    if (!r11) goto label_0x48ac0c;
    r12 = hook_or_fn_0x493300(r11, @"publish");
    if (!r12) goto label_0x48ac78;
    r13 = DKPrefBool(@"DYInsXStyleHideDockPublish", @"publish");
    if (!r13) goto label_0x48ac78;
    r14 = [v8[0] isEqualToString:@"message"];
    if (!r14) goto label_0x48ac2c;
    r15 = hook_or_fn_0x493300(r14, @"message");
    if (!r15) goto label_0x48ac84;
    r16 = DKPrefBool(@"DYInsXStyleHideDockMessage", @"message");
    if (!r16) goto label_0x48ac84;

label_0x48ac2c: ;
    r17 = [v8[0] isEqualToString:@"me"];
    if (!r17) goto label_0x48ac94;
    r18 = hook_or_fn_0x493300(r17, @"me");
    if (!r18) goto label_0x48ac58;
    r19 = DKPrefBool(@"DYInsXStyleHideDockMe", @"me");
    if ((r19 & 1)) goto label_0x48ac94;

label_0x48ac58: ;
    goto label_0x48ac8c;

label_0x48ac64: ;
    goto label_0x48ac8c;

label_0x48ac6c: ;
    goto label_0x48ac8c;

label_0x48ac78: ;
    goto label_0x48ac8c;

label_0x48ac84: ;

label_0x48ac8c: ;
    r20 = [(id)r2 addObject:v2];
    if ((0 + 1) < r3) goto label_0x48ab8c;
    r21 = [(id)r1 countByEnumeratingWithState:&local_0x330 objects:&local_0x540 count:16];
    if (r21) goto label_0x48ab88;
    r22 = [self window];
    if (!r22) goto label_0x48acdc;
    goto label_0x48acf4;
    r23 = [DAIVideoExtractor activeKeyWindow];
    r24 = hook_or_fn_0x45bfb4(r22, &local_0x330, &local_0x540);
    r25 = NSUserDefaults.standardUserDefaults;
    r26 = [(id)r25 objectForKey:@"DYInsDuoExtraBtnPosition"];
    if (!r26) goto label_0x48ad4c;
    r27 = [(id)r25 integerForKey:@"DYInsDuoExtraBtnPosition"];
    goto label_0x48ad50;

label_0x48ad4c: ;

label_0x48ad50: ;
    r28 = NSUserDefaults.standardUserDefaults;
    r29 = [(id)r28 boolForKey:@"DYInsDuoExtraSearchBtn"];
    if (!r23) goto label_0x48adb8;
    r30 = [(id)r2 count];
    if (!((r30 != 0) & 1)) goto label_0x48adb8;
    r31 = hook_or_fn_0x45c7b8(r30, @"DYInsDuoExtraSearchBtn");
    if (!r31) goto label_0x48adc4;
    r32 = hook_or_fn_0x41a3c0(r31, @"DYInsDuoExtraSearchBtn");
    if (!(r32 & 1)) goto label_0x48ae40;
    goto label_0x48aefc;

label_0x48adb8: ;
    r33 = [self setHidden:1];
    goto label_0x48c9d0;

label_0x48adc4: ;

label_0x48ae00: ;
    if (0 == 4) goto label_0x48ae38;
    if (!&local_0x510[0]) goto label_0x48ae30;
    r34 = hook_or_fn_0x463fbc(&local_0x510[0], @"status");
    r35 = [(id)r34 longLongValue];
    if (r35 == 2) goto label_0x48aec0;

label_0x48ae30: ;
    goto label_0x48ae00;

label_0x48ae38: ;
    goto label_0x48aee0;
    if (!*0x890590) goto label_0x48ae7c;
    r36 = hook_or_fn_0x463fbc(*0x890590, @"status");
    r37 = [(id)r36 longLongValue];
    if (r37 == 2) goto label_0x48ca34;
    if (!*0x8905a0) goto label_0x48c9f0;
    r38 = hook_or_fn_0x463fbc(*0x8905a0, @"status");
    r39 = [(id)r38 longLongValue];
    if (r39 != 2) goto label_0x48c9f0;
    goto label_0x48aefc;

label_0x48aec0: ;

label_0x48aee0: ;

label_0x48aee8: ;
    if ((24 - 8) != -8) goto label_0x48aee8;

label_0x48aefc: ;
    r40 = hook_or_fn_0x45bd90();
    r41 = hook_or_fn_0x45bdcc(r40);
    if (r39 != 2) goto label_0x48af38;
    r42 = [self isHidden];
    if (!(r42 & 1)) goto label_0x48af50;
    if (g_data_0x88bf3e) goto label_0x48af40;
    goto label_0x48afc4;

label_0x48af38: ;
    if (!(g_data_0x88bf3e & 1)) goto label_0x48afc4;

label_0x48af40: ;
    r43 = [(id)g_data_0x890ed0 stopDeviceMotionUpdates];
    g_data_0x88bf3e = 0;
    goto label_0x48afc4;

label_0x48af50: ;
    if ((v8 & 1)) goto label_0x48afc4;
    if (g_data_0x890ed0) goto label_0x48af78;
    r44 = [CMMotionManager new];
    g_data_0x890ed0 = r44;

label_0x48af78: ;
    r45 = [(id)v0 isDeviceMotionAvailable];
    if (!r45) goto label_0x48afc4;
    r46 = [(id)g_data_0x890ed0 setDeviceMotionUpdateInterval:v2];
    g_data_0x88bf3e = 1;
    r47 = [NSOperationQueue mainQueue];
    r48 = [(id)g_data_0x890ed0 startDeviceMotionUpdatesToQueue:r47 withHandler:__global_block_0x4934e8];

label_0x48afc4: ;
    r49 = hook_or_fn_0x45be44();
    r50 = hook_or_fn_0x45bec4(r49);
    r51 = hook_or_fn_0x45bf40(r50);
    r52 = hook_or_fn_0x45c7b8(r51);
    r53 = hook_or_fn_0x464340(r52);
    r54 = hook_or_fn_0x46a44c(r53);
    r55 = hook_or_fn_0x45c014(r54);
    r56 = [(id)r23 bounds];
    r57 = DY_SDK_CALL(CGRectGetWidth, r56);
    r58 = [(id)r23 bounds];
    r59 = DY_SDK_CALL(CGRectGetHeight, r58);
    r60 = [(id)r23 safeAreaInsets];
    r61 = [(id)r2 count];
    if (!r61) goto label_0x48b0a0;
    r62 = [(id)r2 count];
    goto label_0x48b0a4;

label_0x48b0a0: ;

label_0x48b0a4: ;
    r63 = [(id)r23 safeAreaInsets];
    r64 = [(id)r2 componentsJoinedByString:@","];
    r65 = [NSString stringWithFormat:@"%@|%ld|%ld|%ld|%d|%ld|%ld|%d|%ld|%d|%.2f|%.0f,%.0f|%.0f,%.0f|%@|%@|%llu"];
    r66 = [self glassReady];
    if (!r66) goto label_0x48b2a4;
    r67 = [self lastSyncSignature];
    r68 = [(id)r65 isEqualToString:r67];
    if (!(r68 & 1)) goto label_0x48b29c;
    r69 = [self slotButtons];
    r70 = [(id)r69 count];
    r71 = [(id)r2 count];
    if (r70 != r71) goto label_0x48b2a4;
    if (r55) goto label_0x48b28c;
    r72 = [self isIdleCollapsed];
    if (!r72) goto label_0x48b28c;
    r73 = [self setIdleCollapsed:0 animated:1];

label_0x48b28c: ;
    r74 = [self fetchMyAvatarIfNeeded];
    goto label_0x48c9c0;
    r75 = [self setLastSyncSignature:r65];
    r76 = [self bounds];
    r77 = DY_SDK_CALL(CGRectGetHeight, r76, r65);
    if (d0 <= d14) goto label_0x48b2c8;
    goto label_0x48b2e0;

label_0x48b2c8: ;
    r78 = [self expandedCapsuleFrame];
    r79 = DY_SDK_CALL(CGRectGetHeight, r78);

label_0x48b2e0: ;
    r80 = [self setTransform:&local_0x510];
    r81 = [self setBounds:&local_0x510];
    r82 = [self setCenter:&local_0x510];
    r83 = DY_SDK_CALL(CGAffineTransformMakeScale, r82, &local_0x510);
    r84 = [self setTransform:&local_0x510];
    r85 = [self setExpandedExtraFrame:&local_0x510];
    r86 = [self setExpandedSearchFrame:&local_0x510];
    if (!((r53 == 0) ? @"" : r53)) goto label_0x48b3cc;
    if (!r29) goto label_0x48b39c;
    r87 = [self setExpandedSearchFrame:&local_0x510];

label_0x48b39c: ;
    if (r24 == 3) goto label_0x48b43c;
    r88 = [self setExpandedExtraFrame:v2];
    goto label_0x48b440;
    r89 = [self setExpandedCapsuleFrame:v2];
    if (r24 == 3) goto label_0x48b418;
    r90 = [self setExpandedExtraFrame:v2];

label_0x48b418: ;
    if (!r29) goto label_0x48b454;
    r91 = [self setExpandedSearchFrame:v2];
    goto label_0x48b454;

label_0x48b43c: ;
    r92 = [self setExpandedCapsuleFrame:v2];

label_0x48b454: ;
    if (!r55) goto label_0x48b474;
    r93 = [(id)r2 count];
    if (!r93) goto label_0x48b474;
    if (!g_data_0x88bf39) goto label_0x48b558;

label_0x48b474: ;
    r94 = [self isIdleCollapsed];
    if (!r94) goto label_0x48b558;
    r95 = [self setIsIdleCollapsed:0];
    r96 = [self collapsedAvatarIV];
    r97 = [(id)r96 setHidden:1];
    r98 = [self collapsedAvatarIV];
    r99 = [(id)r98 setAlpha:0.0];
    r100 = [self slotButtons];
    r101 = [(id)r100 countByEnumeratingWithState:&local_0x2c0 objects:&local_0x490 count:16];
    if (!r101) goto label_0x48b54c;

label_0x48b4f0: ;

label_0x48b4f4: ;
    if ((*v8) == (*v8)) goto label_0x48b504;
    r102 = DY_SDK_CALL(objc_enumerationMutation, r100);

label_0x48b504: ;
    r103 = [v8[0] setAlpha:1];
    r104 = [v8[0] setTransform:&local_0x510];
    r105 = [v8[0] setUserInteractionEnabled:1];
    if ((0 + 1) < r101) goto label_0x48b4f4;
    r106 = [(id)r100 countByEnumeratingWithState:&local_0x2c0 objects:&local_0x490 count:16];
    if (r106) goto label_0x48b4f0;

label_0x48b558: ;
    r107 = [(id)r2 count];
    r108 = [self capsuleGlass];
    r109 = [(id)r108 setHidden:(r107 == 0)];
    r110 = [self capsuleGlass];
    r111 = [(id)r110 setTransform:&local_0x510];
    r112 = [self isIdleCollapsed];
    r113 = [self expandedCapsuleFrame];
    if (!r112) goto label_0x48b5fc;
    r114 = DY_SDK_CALL(CGRectGetMinY, r113, &local_0x510);
    r115 = [self expandedCapsuleFrame];
    r116 = DY_SDK_CALL(CGRectGetMaxY, r115, &local_0x510);
    r117 = DY_SDK_CALL(CGRectGetWidth, r116, &local_0x510);
    r118 = DY_SDK_CALL(CGRectGetHeight, r117, &local_0x510);
    r119 = [self capsuleGlass];
    r120 = [(id)r119 setBounds:&local_0x510];
    r121 = DY_SDK_CALL(CGRectGetMidX, r119, &local_0x510);
    r122 = DY_SDK_CALL(CGRectGetMidY, r121, &local_0x510);
    r123 = [self capsuleGlass];
    r124 = [(id)r123 setCenter:&local_0x510];
    r125 = [self window];
    if (!r125) goto label_0x48b744;
    r126 = [self capsuleGlass];
    r127 = [(id)r126 isHidden];
    if (!(r127 & 1)) goto label_0x48b6a0;
    goto label_0x48b744;

label_0x48b6a0: ;
    r128 = [self glassReady];
    if (!(v8 & 1)) goto label_0x48b704;

label_0x48b6b8: ;
    r129 = [self capsuleGlass];
    r130 = hook_or_fn_0x492394(r129, 1, 1);
    r131 = [self capsuleGlass];
    r132 = hook_or_fn_0x45f5ac(r131, 1, 1);
    r133 = [self setGlassReady:1];
    goto label_0x48b744;

label_0x48b704: ;
    r134 = [self capsuleGlass];
    r135 = [(id)r134 effect];
    if (!r135) goto label_0x48b6b8;
    if ((g_data_0x88bf39 & 1)) goto label_0x48b6b8;

label_0x48b744: ;
    r136 = [self extraCircleGlass];
    r137 = [(id)r136 setHidden:(r24 == 3)];
    if (r24 == 3) goto label_0x48bc7c;
    r138 = [self extraCircleGlass];
    r139 = [(id)r138 setTransform:&local_0x510];
    r140 = [self expandedExtraFrame];
    r141 = DY_SDK_CALL(CGRectGetWidth, r140, &local_0x510);
    r142 = [self expandedExtraFrame];
    r143 = DY_SDK_CALL(CGRectGetHeight, r142, &local_0x510);
    r144 = [self extraCircleGlass];
    r145 = [(id)r144 setBounds:&local_0x510];
    r146 = [self expandedExtraFrame];
    r147 = DY_SDK_CALL(CGRectGetMidX, r146, &local_0x510);
    r148 = [self expandedExtraFrame];
    r149 = DY_SDK_CALL(CGRectGetMidY, r148, &local_0x510);
    r150 = [self extraCircleGlass];
    r151 = [(id)r150 setCenter:&local_0x510];
    r152 = [self isIdleCollapsed];
    r153 = [self extraCircleGlass];
    r154 = [(id)r153 setAlpha:1];
    r155 = [self isIdleCollapsed];
    r156 = [self extraCircleGlass];
    r157 = [(id)r156 setUserInteractionEnabled:&local_0x510];
    r158 = [self extraCircleBtn];
    r159 = [(id)r158 setTransform:&local_0x510];
    r160 = [self extraCircleGlass];
    r161 = [(id)r160 bounds];
    r162 = [self extraCircleBtn];
    r163 = [(id)r162 setFrame:CGRectMake(CGAffineTransformIdentity[0x20], 0.0, d2, d3)];
    r164 = [self window];
    if (!r164) goto label_0x48b944;
    r165 = [self extraGlassReady];
    if (!(r165 & 1)) goto label_0x48b91c;
    r166 = [self extraCircleGlass];
    r167 = [(id)r166 effect];
    if (!r167) goto label_0x48b920;
    goto label_0x48b944;

label_0x48b920: ;
    r168 = [self extraCircleGlass];
    r169 = hook_or_fn_0x492394(r168, 1, 1);
    r170 = [self setExtraGlassReady:1];

label_0x48b944: ;
    r171 = NSUserDefaults.standardUserDefaults;
    r172 = [(id)r171 boolForKey:@"DYInsDockCustomIconsEnabled"];
    if (!r172) goto label_0x48b9c0;
    r173 = hook_or_fn_0x492c50(@"dock_fab", @"DYInsDockCustomIconsEnabled");
    if (!r173) goto label_0x48b9c0;
    r174 = DY_SDK_CALL(UIGraphicsBeginImageContextWithOptions, 0, @"DYInsDockCustomIconsEnabled");
    r175 = [(id)r173 drawInRect:@"DYInsDockCustomIconsEnabled"];
    r176 = DY_SDK_CALL(UIGraphicsGetImageFromCurrentImageContext, r175, @"DYInsDockCustomIconsEnabled");
    r177 = [(id)r176 imageWithRenderingMode:1];
    r178 = DY_SDK_CALL(UIGraphicsEndImageContext, r176, 1);
    goto label_0x48bab4;

label_0x48b9c0: ;
    if (@selector(iconOnlyMode) != 2) goto label_0x48ba5c;
    r179 = [UIGraphicsImageRendererFormat preferredFormat];
    r180 = [(id)r179 setOpaque:0];
    r181 = [[UIGraphicsImageRenderer alloc] initWithSize:r179 format:v3];
    r182 = [(id)r181 imageWithActions:&local_0x510];
    r183 = [(id)r182 imageWithRenderingMode:2];
    goto label_0x48bab0;

label_0x48ba5c: ;
    r184 = [r182[0xe98] configurationWithPointSize:6 weight:v3];
    r185 = [UIImage systemImageNamed:((@selector(iconOnlyMode) == 1) ? @"slider.horizontal.3" : @"magnifyingglass") withConfiguration:r184];
    r186 = [self extraCircleBtn];
    r187 = [(id)r186 setImage:r185 forState:0];
    r188 = [UIColor clearColor];
    r189 = [self extraCircleBtn];
    r190 = [(id)r189 setBackgroundColor:r188];
    r191 = [UIColor whiteColor];
    r192 = [self extraCircleBtn];
    r193 = [(id)r192 setTintColor:r191];
    r194 = [UIColor blackColor];
    r195 = [(id)r194 CGColor];
    r196 = [self extraCircleBtn];
    r197 = [(id)r196 imageView];
    r198 = [(id)r197 layer];
    r199 = [(id)r198 setShadowColor:r195];
    r200 = [self extraCircleBtn];
    r201 = [(id)r200 imageView];
    r202 = [(id)r201 layer];
    r203 = [(id)r202 setShadowOpacity:r195];
    r204 = [self extraCircleBtn];
    r205 = [(id)r204 imageView];
    r206 = [(id)r205 layer];
    r207 = [(id)r206 setShadowRadius:r195];
    r208 = [self extraCircleBtn];
    r209 = [(id)r208 imageView];
    r210 = [(id)r209 layer];
    r211 = [(id)r210 setShadowOffset:r195];

label_0x48bc7c: ;
    r212 = [self extraSearchGlass];
    r213 = [(id)r212 setHidden:r208];
    if ((r208 & 1)) goto label_0x48c0e4;
    r214 = [self extraSearchGlass];
    r215 = [(id)r214 setTransform:&local_0x510];
    r216 = [self expandedSearchFrame];
    r217 = DY_SDK_CALL(CGRectGetWidth, r216, &local_0x510);
    r218 = [self expandedSearchFrame];
    r219 = DY_SDK_CALL(CGRectGetHeight, r218, &local_0x510);
    r220 = [self extraSearchGlass];
    r221 = [(id)r220 setBounds:&local_0x510];
    r222 = [self expandedSearchFrame];
    r223 = DY_SDK_CALL(CGRectGetMidX, r222, &local_0x510);
    r224 = [self expandedSearchFrame];
    r225 = DY_SDK_CALL(CGRectGetMidY, r224, &local_0x510);
    r226 = [self extraSearchGlass];
    r227 = [(id)r226 setCenter:&local_0x510];
    r228 = [self isIdleCollapsed];
    r229 = [self extraSearchGlass];
    r230 = [(id)r229 setAlpha:1];
    r231 = [self isIdleCollapsed];
    r232 = [self extraSearchGlass];
    r233 = [(id)r232 setUserInteractionEnabled:&local_0x510];
    r234 = [self extraSearchBtn];
    r235 = [(id)r234 setTransform:&local_0x510];
    r236 = [self extraSearchGlass];
    r237 = [(id)r236 bounds];
    r238 = [self extraSearchBtn];
    r239 = [(id)r238 setFrame:CGRectMake(CGAffineTransformIdentity[0x20], 0.0, d2, d3)];
    r240 = [self window];
    if (!r240) goto label_0x48be70;
    r241 = [self extraSearchGlassReady];
    if (!(r241 & 1)) goto label_0x48be48;
    r242 = [self extraSearchGlass];
    r243 = [(id)r242 effect];
    if (!r243) goto label_0x48be4c;
    goto label_0x48be70;

label_0x48be4c: ;
    r244 = [self extraSearchGlass];
    r245 = hook_or_fn_0x492394(r244, 1, 1);
    r246 = [self setExtraSearchGlassReady:1];

label_0x48be70: ;
    r247 = NSUserDefaults.standardUserDefaults;
    r248 = [(id)r247 boolForKey:@"DYInsDockCustomIconsEnabled"];
    if (!r248) goto label_0x48bee4;
    r249 = hook_or_fn_0x492c50(@"dock_search", @"DYInsDockCustomIconsEnabled");
    if (!r249) goto label_0x48bee4;
    r250 = DY_SDK_CALL(UIGraphicsBeginImageContextWithOptions, 0, @"DYInsDockCustomIconsEnabled");
    r251 = [(id)r249 drawInRect:@"DYInsDockCustomIconsEnabled"];
    r252 = DY_SDK_CALL(UIGraphicsGetImageFromCurrentImageContext, r251, @"DYInsDockCustomIconsEnabled");
    r253 = [(id)r252 imageWithRenderingMode:1];
    r254 = DY_SDK_CALL(UIGraphicsEndImageContext, r252, 1);
    goto label_0x48bf20;
    r255 = [r182[0xe98] configurationWithPointSize:6 weight:v3];
    r256 = [UIImage systemImageNamed:@"magnifyingglass" withConfiguration:r255];
    r257 = [self extraSearchBtn];
    r258 = [(id)r257 setImage:r256 forState:0];
    r259 = [UIColor clearColor];
    r260 = [self extraSearchBtn];
    r261 = [(id)r260 setBackgroundColor:r259];
    r262 = [UIColor whiteColor];
    r263 = [self extraSearchBtn];
    r264 = [(id)r263 setTintColor:r262];
    r265 = [UIColor blackColor];
    r266 = [(id)r265 CGColor];
    r267 = [self extraSearchBtn];
    r268 = [(id)r267 imageView];
    r269 = [(id)r268 layer];
    r270 = [(id)r269 setShadowColor:r266];
    r271 = [self extraSearchBtn];
    r272 = [(id)r271 imageView];
    r273 = [(id)r272 layer];
    r274 = [(id)r273 setShadowOpacity:r266];
    r275 = [self extraSearchBtn];
    r276 = [(id)r275 imageView];
    r277 = [(id)r276 layer];
    r278 = [(id)r277 setShadowRadius:r266];
    r279 = [self extraSearchBtn];
    r280 = [(id)r279 imageView];
    r281 = [(id)r280 layer];
    r282 = [(id)r281 setShadowOffset:r266];

label_0x48c0e4: ;
    r283 = [self slotIDs];
    r284 = [(id)r2 isEqualToArray:r283];
    if ((r284 & 1)) goto label_0x48c910;
    r285 = [self capsuleGlass];
    r286 = [(id)r285 contentView];
    r287 = [(id)r286 subviews];
    r288 = [(id)r287 copy];
    r289 = [(id)r288 countByEnumeratingWithState:&local_0x190 objects:&local_0x410 count:16];
    if (!r289) goto label_0x48c19c;

label_0x48c168: ;

label_0x48c16c: ;
    if ((*v8) == (*v8)) goto label_0x48c17c;
    r290 = DY_SDK_CALL(objc_enumerationMutation, r288);

label_0x48c17c: ;
    r291 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r289) goto label_0x48c16c;
    r292 = [(id)r288 countByEnumeratingWithState:&local_0x190 objects:&local_0x410 count:16];
    if (r292) goto label_0x48c168;

label_0x48c19c: ;
    r293 = [self slotButtons];
    r294 = [(id)r293 removeAllObjects];
    r295 = [self iconBgViews];
    r296 = [(id)r295 removeAllObjects];
    r297 = [(id)r2 mutableCopy];
    r298 = [self setSlotIDs:r297];
    r299 = [self setMeAvatarIV:0];
    r300 = [self setMsgBadgeLbl:0];
    r301 = [self setFriendBadgeLbl:0];
    r302 = [self capsuleGlass];
    r303 = [(id)r302 contentView];
    r304 = [self dragHighlightBubble];
    r305 = [(id)r303 addSubview:r304];
    r306 = [(id)r2 countByEnumeratingWithState:&local_0x150 objects:&local_0x390 count:16];
    if (!r306) goto label_0x48c8c0;

label_0x48c2fc: ;
    if ((*@selector(handleSlotTap:)) == (*v9)) goto label_0x48c320;
    r307 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x48c320: ;
    r308 = [v8[0] integerValue];
    r309 = [UIButton buttonWithType:0];
    r310 = [(id)r309 setFrame:CGRectMake(0.0, d1, d2, d3)];
    r311 = [(id)r309 setTag:r308];
    r312 = [self isIdleCollapsed];
    r313 = [(id)r309 setAlpha:0.0];
    r314 = [self isIdleCollapsed];
    r315 = [(id)r309 setUserInteractionEnabled:r308];
    r316 = [(id)r309 addTarget:self action:@selector(handleSlotTap:) forControlEvents:64];
    r317 = [[UIView alloc] initWithFrame:CGRectMake(6, 5, d2, d3)];
    r318 = [(id)r317 layer];
    r319 = [(id)r318 setCornerRadius:18];
    r320 = [(id)r317 setUserInteractionEnabled:0];
    r321 = [(id)r317 setHidden:1];
    r322 = [(id)r309 addSubview:r317];
    r323 = [self iconBgViews];
    r324 = [(id)r323 addObject:r317];
    if (r308 != 1) goto label_0x48c4bc;
    r325 = [[UILabel alloc] initWithFrame:CGRectMake(26, 6, 15, 14)];
    r326 = [UIColor colorWithRed:r317 green:@selector(handleSlotTap:) blue:64 alpha:v5];
    r327 = [(id)r325 setBackgroundColor:r326];
    r328 = [UIColor whiteColor];
    r329 = [(id)r325 setTextColor:r328];
    r330 = [UIFont systemFontOfSize:r328 weight:@selector(handleSlotTap:)];
    r331 = [(id)r325 setFont:r330];
    r332 = [(id)r325 setTextAlignment:1];
    r333 = [(id)r325 layer];
    r334 = [(id)r333 setCornerRadius:7];
    r335 = [(id)r325 setClipsToBounds:1];
    r336 = [(id)r325 setHidden:1];
    r337 = [(id)r325 setUserInteractionEnabled:0];
    r338 = [(id)r309 addSubview:r325];
    if (r308 != 3) goto label_0x48c84c;
    r339 = [self setMsgBadgeLbl:r325];
    goto label_0x48c850;

label_0x48c4bc: ;
    if (r308 != 4) goto label_0x48c854;
    r340 = [[UIView alloc] initWithFrame:CGRectMake(7.5, 6.5, d2, d3)];
    r341 = [(id)r340 setUserInteractionEnabled:0];
    r342 = [(id)r340 setHidden:1];
    r343 = CAGradientLayer.layer;
    r344 = [(id)r340 bounds];
    r345 = [(id)r343 setFrame:CGRectMake(7.5, 6.5, d2, d3)];
    r346 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r347 = [(id)r346 CGColor];
    r348 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r349 = [(id)r348 CGColor];
    r350 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r351 = [(id)r350 CGColor];
    r352 = [UIColor colorWithRed:1 green:v3 blue:v4 alpha:v5];
    r353 = [(id)r352 CGColor];
    r354 = [NSArray arrayWithObjects:&local_0x370 count:4];
    r355 = [(id)r343 setColors:r354];
    r356 = [(id)r343 setStartPoint:r354];
    r357 = [(id)r343 setEndPoint:r354];
    r358 = CAShapeLayer.layer;
    r359 = [(id)r358 setLineWidth:r354];
    r360 = [UIColor clearColor];
    r361 = [(id)r360 CGColor];
    r362 = [(id)r358 setFillColor:r361];
    r363 = [UIColor blackColor];
    r364 = [(id)r363 CGColor];
    r365 = [(id)r358 setStrokeColor:r364];
    r366 = [(id)r340 bounds];
    r367 = DY_SDK_CALL(CGRectInset, r366, r364, 4);
    r368 = [UIBezierPath bezierPathWithOvalInRect:r364];
    r369 = [(id)r368 CGPath];
    r370 = [(id)r358 setPath:r369];
    r371 = [(id)r343 setMask:r358];
    r372 = [(id)r340 layer];
    r373 = [(id)r372 addSublayer:r343];
    r374 = [(id)r309 addSubview:r340];
    r375 = [self setMeAvatarInsRing:r340];
    r376 = [[UIImageView alloc] initWithFrame:CGRectMake(10.5, 9.5, 27, 27)];
    r377 = [(id)r376 layer];
    r378 = [(id)r377 setCornerRadius:13.5];
    r379 = [(id)r376 setClipsToBounds:1];
    r380 = [(id)r376 setContentMode:2];
    r381 = [UIColor colorWithWhite:2 alpha:4];
    r382 = [(id)r376 setBackgroundColor:r381];
    r383 = [(id)r376 layer];
    r384 = [(id)r383 setBorderWidth:1.1];
    r385 = [UIColor colorWithWhite:r381 alpha:4];
    r386 = [(id)r385 CGColor];
    r387 = [(id)r376 layer];
    r388 = [(id)r387 setBorderColor:r386];
    r389 = [self cachedAvatar];
    if (r389) goto label_0x48c7f0;
    r390 = [UIImage systemImageNamed:@"person.crop.circle.fill"];

label_0x48c7f0: ;
    r391 = [(id)r376 setImage:v2];
    if (r389) goto label_0x48c800;
    r392 = [UIColor whiteColor];
    r393 = [(id)r376 setTintColor:r392];
    r394 = [(id)r376 setUserInteractionEnabled:0];
    r395 = [(id)r309 addSubview:r376];
    r396 = [self setMeAvatarIV:r376];
    goto label_0x48c850;

label_0x48c84c: ;
    r397 = [(id)v0 setFriendBadgeLbl:v2];

label_0x48c854: ;
    r398 = [self capsuleGlass];
    r399 = [(id)r398 contentView];
    r400 = [(id)r399 addSubview:r309];
    r401 = [self slotButtons];
    r402 = [(id)r401 addObject:r309];
    if ((0 + 1) < r306) goto label_0x48c310;
    r403 = [(id)r2 countByEnumeratingWithState:&local_0x150 objects:&local_0x390 count:16];
    if (r403) goto label_0x48c2fc;
    r404 = [self capsuleGlass];
    r405 = [(id)r404 contentView];
    r406 = [self collapsedAvatarIV];
    r407 = [(id)r405 addSubview:r406];
    r408 = [self setSelectedSlot:((r39 == 0) ? r39 : ((r39 == 1) ? 1 : ((r39 == 2) ? 3 : (3 + 1))))];
    r409 = [self isDraggingSelect];
    if (!r409) goto label_0x48c934;
    r410 = [self hoverSlotIndex];
    goto label_0x48c938;

label_0x48c934: ;

label_0x48c938: ;
    r411 = [self updateSlotIconsWithStyle:v2 badgeText:((r53 == 0) ? @"" : r53) insHome:v4 overrideIndex:v5];
    r412 = [self fetchMyAvatarIfNeeded];
    if (!r55) goto label_0x48c990;
    r413 = [self isIdleCollapsed];
    if ((r413 & 1)) goto label_0x48c9c0;
    r414 = [self isDraggingSelect];
    if ((r414 & 1)) goto label_0x48c9c0;
    r415 = [self collapseTimer];
    if (r415) goto label_0x48c9c0;
    r416 = [self resetAutoCollapseTimer];
    goto label_0x48c9c0;

label_0x48c990: ;
    r417 = [self collapseTimer];
    r418 = [(id)r417 invalidate];
    r419 = [self setCollapseTimer:0];
    r420 = [self isIdleCollapsed];
    if (!r420) goto label_0x48c9c0;
    r421 = [self setIdleCollapsed:0 animated:1];
    if ((*stack_chk_guard) != v8) goto label_0x48ca3c;
    return;
    if (!*0x8905a8) goto label_0x48ca34;
    r422 = hook_or_fn_0x463fbc(*0x8905a8, @"status", 0, 1);
    r423 = [(id)r422 longLongValue];
    goto label_0x48aefc;

label_0x48ca34: ;
    goto label_0x48aefc;

label_0x48ca3c: ;

label_0x48abc4: ;
label_0x48abe8: ;
label_0x48ac0c: ;
label_0x48ac94: ;
label_0x48acb4: ;
label_0x48acdc: ;
label_0x48acf4: ;
label_0x48ae40: ;
label_0x48ae7c: ;
label_0x48b29c: ;
label_0x48b2a4: ;
label_0x48b3cc: ;
label_0x48b440: ;
label_0x48b54c: ;
label_0x48b5fc: ;
label_0x48b91c: ;
label_0x48bab0: ;
label_0x48bab4: ;
label_0x48be48: ;
label_0x48bee4: ;
label_0x48bf20: ;
label_0x48c310: ;
label_0x48c800: ;
label_0x48c850: ;
label_0x48c8c0: ;
label_0x48c910: ;
label_0x48c9c0: ;
label_0x48c9d0: ;
label_0x48c9f0: ;
    return;
}

// [0x48ca40..0x48d4bc] // Keys: DYInsDockCustomIconsEnabled
- (void)updateSlotIconsWithStyle:(NSInteger)style badgeText:(id)badgeText insHome:(BOOL)insHome overrideIndex:(NSInteger)overrideIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r44, r45, r46, r47, r48, r49, r50, r51;
    DYVal r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66, r67;
    DYVal r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81, r82, r83;
    DYVal r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98, r99;
    DYVal r100, r101, r102, r103, r104, r105, tmp41, tmp42, tmp43;
    DYVal v0, v2, v3, v4, w8;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;

label_0x48cb08: ;
    r1 = [self slotButtons];
    r2 = [(id)r1 count];
    if (0 >= r2) goto label_0x48d494;
    r3 = [self slotButtons];
    r4 = [(id)r3 objectAtIndexedSubscript:0];
    r5 = [self iconBgViews];
    r6 = [(id)r5 count];
    if (0 >= r6) goto label_0x48cb90;
    r7 = [self iconBgViews];
    r8 = [(id)r7 objectAtIndexedSubscript:0];
    goto label_0x48cb94;

label_0x48cb90: ;
    r9 = [0 setHidden:1];
    r10 = [(id)r4 tag];
    if (((overrideIndex >> 63) & 1)) goto label_0x48cbb0;
    goto label_0x48cbbc;

label_0x48cbb0: ;
    r11 = [self selectedSlot];

label_0x48cbbc: ;
    r12 = NSUserDefaults.standardUserDefaults;
    r13 = [(id)r12 boolForKey:@"DYInsDockCustomIconsEnabled"];
    if (r10 != 4) goto label_0x48cc2c;
    if (!r13) goto label_0x48cc3c;
    r14 = hook_or_fn_0x492c50(@"dock_profile", @"DYInsDockCustomIconsEnabled");
    if (!r14) goto label_0x48cc3c;
    r15 = [self meAvatarIV];
    r16 = [(id)r15 setImage:r14];
    goto label_0x48cc8c;
    if (!((r10 == r11) & 1)) goto label_0x48cc98;
    goto label_0x48cc9c;

label_0x48cc3c: ;
    r17 = [self cachedAvatar];
    if (!r17) goto label_0x48cde0;
    r18 = [self cachedAvatar];
    r19 = [self meAvatarIV];
    r20 = [(id)r19 setImage:r18];

label_0x48cc8c: ;
    goto label_0x48cde4;

label_0x48cc9c: ;
    r21 = [(id)v0 colorWithWhite:v2 alpha:v3];
    if (((r18 >= 4) ? 0 : 0) != 1) goto label_0x48cd38;
    r22 = hook_or_fn_0x492c50(0x74f930[r18]);
    if (!r22) goto label_0x48cd38;
    r23 = DY_SDK_CALL(UIGraphicsBeginImageContextWithOptions, 0);
    r24 = [(id)r22 drawInRect:0 blendMode:v3 alpha:v4];
    r25 = DY_SDK_CALL(UIGraphicsGetImageFromCurrentImageContext, r24, 0);
    r26 = [(id)r25 imageWithRenderingMode:1];
    r27 = DY_SDK_CALL(UIGraphicsEndImageContext, r25, 1);
    if (!0) goto label_0x48cd44;
    goto label_0x48cd8c;

label_0x48cd38: ;
    if (0) goto label_0x48cd8c;

label_0x48cd44: ;
    if (0) goto label_0x48cd8c;
    if ((r18 - 1) hi 2) goto label_0x48cd68;

label_0x48cd68: ;
    r28 = hook_or_fn_0x41ab98((r10 == r11), 0);
    if (r28) goto label_0x48d06c;
    goto label_0x48d1dc;

label_0x48cd8c: ;
    if (0 != 1) goto label_0x48ceb8;
    if (r28) goto label_0x48ceb8;
    if (r18 hi 3) goto label_0x48cfd0;
    ((0x48cdd8 + (0x5c23fd[r18] << 2)))((((r10 == r11) != 0) ? @"house.fill" : @"house"));
    return;
    goto label_0x48cfd0;

label_0x48cde0: ;

label_0x48cde4: ;
    r29 = [self meAvatarIV];
    r30 = [(id)r29 setAlpha:d0];
    r31 = [self meAvatarInsRing];
    r32 = [(id)r31 setHidden:v2];
    r33 = [self meAvatarIV];
    r34 = [(id)r33 layer];
    r35 = [(id)r34 setBorderWidth:d0];
    r36 = [UIColor colorWithWhite:v2 alpha:v3];
    r37 = [(id)r36 CGColor];
    r38 = [self meAvatarIV];
    r39 = [(id)r38 layer];
    r40 = [(id)r39 setBorderColor:r37];
    goto label_0x48d47c;

label_0x48ceb8: ;
    if (r39) goto label_0x48d06c;
    if (r37 == 3) goto label_0x48d000;
    if (r37 == 2) goto label_0x48cff0;
    if (r37 != 1) goto label_0x48d028;
    tmp41 = ((insHome != 0) ? ((r36 != 0) ? @"play.rectangle.fill" : @"play.rectangle") : ((r36 != 0) ? @"person.2.fill" : @"person.2"));
    goto label_0x48d018;
    goto label_0x48cfcc;
    tmp42 = ((r36 != 0) ? @"bubble.left.and.bubble.right.fill" : @"bubble.left.and.bubble.right");
    goto label_0x48cfcc;
    tmp43 = ((insHome != 0) ? ((r36 != 0) ? @"play.rectangle.fill" : @"play.rectangle") : ((r36 != 0) ? @"person.2.fill" : @"person.2"));

label_0x48cfcc: ;
    goto label_0x48d038;

label_0x48cff0: ;
    goto label_0x48d020;

label_0x48d000: ;

label_0x48d038: ;
    r44 = [(id)v0 configurationWithPointSize:v2 weight:v3];
    r45 = [UIImage systemImageNamed:((r36 != 0) ? @"paperplane.fill" : @"paperplane") withConfiguration:r44];
    if (!r45) goto label_0x48d1dc;

label_0x48d06c: ;
    if ((((r44 == 0) ? 0 : w8) & 1)) goto label_0x48d0a0;
    r46 = [(id)r45 imageWithRenderingMode:1];
    r47 = [(id)r4 setImage:r46 forState:0];
    goto label_0x48d0c8;

label_0x48d0a0: ;
    r48 = [(id)v0 imageWithRenderingMode:2];
    r49 = [(id)r4 setImage:r48 forState:0];
    r50 = [(id)r4 setTintColor:0];
    if (!r36) goto label_0x48d0ec;
    r51 = [UIColor whiteColor];
    goto label_0x48d104;

label_0x48d0ec: ;
    r52 = [(id)v0 blackColor];
    r53 = [(id)r52 CGColor];
    r54 = [(id)r4 imageView];
    r55 = [(id)r54 layer];
    r56 = [(id)r55 setShadowColor:r53];
    r57 = [(id)r4 imageView];
    r58 = [(id)r57 layer];
    r59 = [(id)r58 setShadowOpacity:r53];
    r60 = [(id)r4 imageView];
    r61 = [(id)r60 layer];
    r62 = [(id)r61 setShadowRadius:r53];
    r63 = [(id)r4 imageView];
    r64 = [(id)r63 layer];
    r65 = [(id)r64 setShadowOffset:r53];

label_0x48d1dc: ;
    if (r37 == 1) goto label_0x48d2b4;
    if (r37 != 3) goto label_0x48d480;
    r66 = [self msgBadgeLbl];
    if (!r66) goto label_0x48d480;
    r67 = badgeText.length;
    r68 = [self msgBadgeLbl];
    r69 = [(id)r68 setHidden:(r67 == 0)];
    r70 = badgeText.length;
    if (!r70) goto label_0x48d3ac;
    r71 = [badgeText isEqualToString:@"•"];
    r72 = [self msgBadgeLbl];
    if (!r71) goto label_0x48d3b4;
    r73 = [(id)r72 setText:@""];
    r74 = [self msgBadgeLbl];
    r75 = [(id)r74 layer];
    r76 = [(id)r75 setCornerRadius:4];
    r77 = [self msgBadgeLbl];
    goto label_0x48d410;

label_0x48d2b4: ;
    r78 = [self friendBadgeLbl];
    if (!r78) goto label_0x48d480;
    if ((insHome & 1)) goto label_0x48d308;
    r79 = hook_or_fn_0x46a44c(r78);
    r80 = [((r79 == 0) ? @"" : r79) length];
    r81 = [self friendBadgeLbl];
    r82 = [(id)r81 setHidden:(r80 == 0)];
    r83 = [((r79 == 0) ? @"" : r79) length];
    if (!r83) goto label_0x48d478;
    r84 = [((r79 == 0) ? @"" : r79) isEqualToString:@"•"];
    r85 = [self friendBadgeLbl];
    if (!r84) goto label_0x48d418;
    r86 = [(id)r85 setText:@""];
    r87 = [self friendBadgeLbl];
    r88 = [(id)r87 layer];
    r89 = [(id)r88 setCornerRadius:4];
    r90 = [self friendBadgeLbl];
    goto label_0x48d470;

label_0x48d3ac: ;
    goto label_0x48d480;
    r91 = [(id)v0 setText:r90];
    r92 = [self msgBadgeLbl];
    r93 = [(id)r92 layer];
    r94 = [(id)r93 setCornerRadius:7];
    r95 = [(id)r90 length];
    r96 = [self msgBadgeLbl];

label_0x48d410: ;
    r97 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];
    goto label_0x48d478;
    r98 = [(id)r97 setText:r96];
    r99 = [self friendBadgeLbl];
    r100 = [(id)r99 layer];
    r101 = [(id)r100 setCornerRadius:7];
    r102 = [(id)r96 length];
    r103 = [self friendBadgeLbl];

label_0x48d470: ;
    r104 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x48d478: ;
    goto label_0x48cb08;

label_0x48d494: ;
    r105 = [self syncMarqueeRims];
    return;

label_0x48cb94: ;
label_0x48cc2c: ;
label_0x48cc98: ;
label_0x48cfd0: ;
label_0x48d018: ;
label_0x48d020: ;
label_0x48d028: ;
label_0x48d0c8: ;
label_0x48d104: ;
label_0x48d308: ;
label_0x48d3b4: ;
label_0x48d418: ;
label_0x48d47c: ;
label_0x48d480: ;
    return;
}

// [0x48d4bc..0x48d5f4]
- (void)syncSingleRim:(id *)syncSingleRim forHost:(id)forHost enabled:(BOOL)enabled cornerRadius:(double)cornerRadius {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v2, v30, v4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!enabled) goto label_0x48d524;
    if (!forHost) goto label_0x48d524;
    r1 = forHost.isHidden;
    if ((r1 & 1)) goto label_0x48d524;
    r2 = forHost.alpha;
    if (syncSingleRim > 0.05) goto label_0x48d524;
    r3 = forHost.bounds;
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, v30, syncSingleRim, forHost);
    if (syncSingleRim > 8) goto label_0x48d524;
    r5 = forHost.bounds;
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, v30, syncSingleRim, forHost);
    if (syncSingleRim <= 8) goto label_0x48d550;

label_0x48d524: ;
    if (!(*syncSingleRim)) goto label_0x48d544;
    r7 = [(*syncSingleRim) syncWithEnabled:0 speed:0 lightBackdrop:v4];
    r8 = [(*syncSingleRim) setHidden:1];

label_0x48d544: ;
    return;

label_0x48d550: ;
    if ((*syncSingleRim)) goto label_0x48d584;
    r9 = [[TKKSOrbitalRimGlowView alloc] initWithCornerRadius:v2];
    *syncSingleRim = r9;
    r10 = [(*syncSingleRim) setUserInteractionEnabled:0];
    r11 = [(*syncSingleRim) setAccessibilityElementsHidden:1];
    r12 = [(*syncSingleRim) superview];
    if (r12 == self) goto label_0x48d5a8;
    r13 = [self addSubview:(*syncSingleRim)];
    r14 = forHost.frame;
    r15 = [(*syncSingleRim) frame];
    r16 = DY_SDK_CALL(CGRectEqualToRect, r15, (*syncSingleRim));
    if ((r16 & 1)) goto label_0x48d5c4;
    r17 = [(*syncSingleRim) setFrame:CGRectMake(d0, d1, d2, d3)];

label_0x48d5c4: ;
    r18 = [(*syncSingleRim) setCornerRadius:d0];
    r19 = [(*syncSingleRim) setHidden:0];
    r20 = [self bringSubviewToFront:(*syncSingleRim)];
    r21 = [(*syncSingleRim) syncWithEnabled:1 speed:0 lightBackdrop:v4];
    goto label_0x48d544;

label_0x48d584: ;
label_0x48d5a8: ;
    return;
}

// [0x48d5f4..0x48d810] // Keys: DYInsDYskinDockGlow
- (void)syncMarqueeRims {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal v30, v5;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 boolForKey:@"DYInsDYskinDockGlow"];
    r3 = [self capsuleGlass];
    r4 = [(id)r3 bounds];
    r5 = DY_SDK_CALL(CGRectGetWidth, r4, v30, @"DYInsDYskinDockGlow");
    r6 = [self capsuleGlass];
    r7 = [(id)r6 bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30, @"DYInsDYskinDockGlow");
    r9 = [self capsuleGlass];
    r10 = [self syncSingleRim:&(self->_capsuleRim) forHost:r9 enabled:r2 cornerRadius:v5];
    if (!r2) goto label_0x48d6bc;
    r11 = [self isIdleCollapsed];
    if (!(r11 & 1)) goto label_0x48d6c4;

label_0x48d6bc: ;
    goto label_0x48d6e0;

label_0x48d6c4: ;
    r12 = [self extraCircleGlass];
    r13 = [(id)r12 isHidden];

label_0x48d6e0: ;
    r14 = [self extraCircleGlass];
    r15 = [(id)r14 bounds];
    r16 = DY_SDK_CALL(CGRectGetWidth, r15);
    r17 = [self extraCircleGlass];
    r18 = [(id)r17 bounds];
    r19 = DY_SDK_CALL(CGRectGetHeight, r18);
    r20 = [self extraCircleGlass];
    r21 = [self syncSingleRim:&(self->_extraCircleRim) forHost:r20 enabled:0 cornerRadius:v5];
    if (!r2) goto label_0x48d790;
    r22 = [self isIdleCollapsed];
    if (!(r22 & 1)) goto label_0x48d774;
    goto label_0x48d790;

label_0x48d774: ;
    r23 = [self extraSearchGlass];
    r24 = [(id)r23 isHidden];

label_0x48d790: ;
    r25 = [self extraSearchGlass];
    r26 = [(id)r25 bounds];
    r27 = DY_SDK_CALL(CGRectGetWidth, r26);
    r28 = [self extraSearchGlass];
    r29 = [(id)r28 bounds];
    r30 = DY_SDK_CALL(CGRectGetHeight, r29);
    r31 = [self extraSearchGlass];
    r32 = [self syncSingleRim:&(self->_extraSearchRim) forHost:r31 enabled:0 cornerRadius:v5];
    return;
}

// [0x48d810..0x48d978]
- (void)triggerSlotID:(NSInteger)triggerSlotID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x28;
    DYVal v0, v30;
    if (triggerSlotID hi 4) goto label_0x48d938;
    ((0x48d848 + (0x5c2401[triggerSlotID] << 2)))(self, v30, triggerSlotID);
    return;
    g_data_0x88bf10 = 1;
    r1 = hook_or_fn_0x45c7b8(self, v30, triggerSlotID);
    if (!r1) goto label_0x48d8b4;
    r2 = hook_or_fn_0x41a3c0(r1, v30, triggerSlotID);
    if (!r2) goto label_0x48d8c4;
    r3 = hook_or_fn_0x41a7e4(r2, v30, triggerSlotID);
    goto label_0x48d920;
    r4 = hook_or_fn_0x46a400(r3, v30, triggerSlotID);
    goto label_0x48d938;
    r5 = hook_or_fn_0x46a294(r4, v30, triggerSlotID);
    goto label_0x48d938;
    r6 = hook_or_fn_0x41a3d8(0, v30, triggerSlotID);
    r7 = hook_or_fn_0x468578(*0x890580, *0x8905a0, triggerSlotID);
    r8 = hook_or_fn_0x463bd4(0, *0x8905a0, triggerSlotID);
    r9 = hook_or_fn_0x3e642c(0, *0x8905a0, triggerSlotID);
    r10 = hook_or_fn_0x4684d8(r9, *0x8905a0, triggerSlotID);
    goto label_0x48d928;
    g_data_0x88bf10 = 1;
    r11 = hook_or_fn_0x45c7b8(0x890580, *0x8905a0, triggerSlotID);
    if (!r11) goto label_0x48d8bc;
    r12 = hook_or_fn_0x46a30c(r11, *0x8905a0, triggerSlotID);
    goto label_0x48d920;

label_0x48d8b4: ;
    r13 = hook_or_fn_0x46a30c();
    goto label_0x48d938;

label_0x48d8bc: ;
    r14 = hook_or_fn_0x46a3c0();
    goto label_0x48d920;
    if (!*0x890590) goto label_0x48d91c;
    r15 = hook_or_fn_0x463fbc(*0x890590, @"status");
    r16 = [(id)r15 longLongValue];
    if (r16 == 2) goto label_0x48d91c;
    r17 = hook_or_fn_0x468578(*0x890580, *0x890590);
    r18 = hook_or_fn_0x41a3d8(1, *0x890590);

label_0x48d920: ;

label_0x48d928: ;
    r19 = hook_or_fn_0x4acb8c(*v0);
    *&local_0x28 = /* weak */ self;
    r20 = DY_SDK_CALL(dispatch_time, 0, 0x55d4a80);
    r21 = DY_SDK_CALL(dispatch_after, r20, dispatch_main_q, &local_0x0);
    return;

label_0x48d8c4: ;
label_0x48d91c: ;
label_0x48d938: ;
    return;
}

// [0x48d978..0x48da38]
- (void)handleSlotTap:(id)handleSlotTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [self isIdleCollapsed];
    if (!r1) goto label_0x48d9a8;
    r2 = [self handleCollapsedExpandTap];
    goto label_0x48da2c;
    r3 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r4 = [(id)r3 impactOccurred];
    r5 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    r6 = [handleSlotTap tag];
    r7 = [self triggerSlotID:r6];
    r8 = [self resetAutoCollapseTimer];
    return;

label_0x48d9a8: ;
label_0x48da2c: ;
    return;
}

// [0x48da38..0x48db80]
- (void)applyDynamicSideLeft:(BOOL)applyDynamicSideLeft animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0;
    DYVal v30, v5, v6, v7;
    if (g_data_0x88bf3a == applyDynamicSideLeft) goto label_0x48db7c;
    g_data_0x88bf3a = applyDynamicSideLeft;
    r1 = [self window];
    if (r1) goto label_0x48da8c;
    r2 = [DAIVideoExtractor activeKeyWindow];
    if (!r2) goto label_0x48db68;
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetWidth, r3, v30, applyDynamicSideLeft, animated);
    r5 = hook_or_fn_0x45be44(r4, v30, applyDynamicSideLeft, animated);
    r6 = hook_or_fn_0x45bec4(r5, v30, applyDynamicSideLeft, animated);
    r7 = [self setLastSyncSignature:0];
    if (!animated) goto label_0x48db58;
    r8 = [UIView animateWithDuration:6 delay:&local_0x0 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x48db64;
    r9 = [self center];
    r10 = [self setCenter:6];

label_0x48db68: ;

label_0x48db7c: ;
    return;

label_0x48da8c: ;
label_0x48db58: ;
label_0x48db64: ;
    return;
}

// [0x48db80..0x48dc10]
- (void)handleExtraCircleTap {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    r4 = hook_or_fn_0x45bfb4(r3, &local_0x28, &local_0x0);
    if (r4 == 2) goto label_0x48dc04;
    if (r4 == 1) goto label_0x48dbfc;
    if (r4) goto label_0x48dc08;
    r5 = hook_or_fn_0x3e55fc(r4, &local_0x28, &local_0x0);
    goto label_0x48dc08;

label_0x48dbfc: ;
    r6 = hook_or_fn_0x48e474();
    goto label_0x48dc08;

label_0x48dc04: ;
    r7 = hook_or_fn_0x48e48c();

label_0x48dc08: ;
    return;
}

// [0x48dc10..0x48dc78]
- (void)handleExtraSearchTap {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [UIView animateWithDuration:&local_0x28 animations:&local_0x0 completion:v4];
    r4 = hook_or_fn_0x3e55fc(r3, &local_0x28, &local_0x0);
    return;
}

// [0x48dc78..0x48dc84]
- (id)capsuleGlass {
    return self->_capsuleGlass;
}

// [0x48dc84..0x48dcb0]
- (void)setCapsuleGlass:(id)capsuleGlass {
    self->_capsuleGlass = capsuleGlass;
    return;
}

// [0x48dcb0..0x48dcbc]
- (id)extraCircleGlass {
    return self->_extraCircleGlass;
}

// [0x48dcbc..0x48dce8]
- (void)setExtraCircleGlass:(id)extraCircleGlass {
    self->_extraCircleGlass = extraCircleGlass;
    return;
}

// [0x48dce8..0x48dcf4]
- (id)extraCircleBtn {
    return self->_extraCircleBtn;
}

// [0x48dcf4..0x48dd20]
- (void)setExtraCircleBtn:(id)extraCircleBtn {
    self->_extraCircleBtn = extraCircleBtn;
    return;
}

// [0x48dd20..0x48dd2c]
- (id)extraSearchGlass {
    return self->_extraSearchGlass;
}

// [0x48dd2c..0x48dd58]
- (void)setExtraSearchGlass:(id)extraSearchGlass {
    self->_extraSearchGlass = extraSearchGlass;
    return;
}

// [0x48dd58..0x48dd64]
- (id)extraSearchBtn {
    return self->_extraSearchBtn;
}

// [0x48dd64..0x48dd90]
- (void)setExtraSearchBtn:(id)extraSearchBtn {
    self->_extraSearchBtn = extraSearchBtn;
    return;
}

// [0x48dd90..0x48dd9c]
- (id)capsuleRim {
    return self->_capsuleRim;
}

// [0x48dd9c..0x48ddc8]
- (void)setCapsuleRim:(id)capsuleRim {
    self->_capsuleRim = capsuleRim;
    return;
}

// [0x48ddc8..0x48ddd4]
- (id)extraCircleRim {
    return self->_extraCircleRim;
}

// [0x48ddd4..0x48de00]
- (void)setExtraCircleRim:(id)extraCircleRim {
    self->_extraCircleRim = extraCircleRim;
    return;
}

// [0x48de00..0x48de0c]
- (id)extraSearchRim {
    return self->_extraSearchRim;
}

// [0x48de0c..0x48de38]
- (void)setExtraSearchRim:(id)extraSearchRim {
    self->_extraSearchRim = extraSearchRim;
    return;
}

// [0x48de38..0x48de44]
- (id)slotButtons {
    return self->_slotButtons;
}

// [0x48de44..0x48de70]
- (void)setSlotButtons:(id)slotButtons {
    self->_slotButtons = slotButtons;
    return;
}

// [0x48de70..0x48de7c]
- (id)iconBgViews {
    return self->_iconBgViews;
}

// [0x48de7c..0x48dea8]
- (void)setIconBgViews:(id)iconBgViews {
    self->_iconBgViews = iconBgViews;
    return;
}

// [0x48dea8..0x48deb4]
- (id)slotIDs {
    return self->_slotIDs;
}

// [0x48deb4..0x48dee0]
- (void)setSlotIDs:(id)slotIDs {
    self->_slotIDs = slotIDs;
    return;
}

// [0x48dee0..0x48deec]
- (id)meAvatarIV {
    return self->_meAvatarIV;
}

// [0x48deec..0x48df18]
- (void)setMeAvatarIV:(id)meAvatarIV {
    self->_meAvatarIV = meAvatarIV;
    return;
}

// [0x48df18..0x48df24]
- (id)meAvatarInsRing {
    return self->_meAvatarInsRing;
}

// [0x48df24..0x48df50]
- (void)setMeAvatarInsRing:(id)meAvatarInsRing {
    self->_meAvatarInsRing = meAvatarInsRing;
    return;
}

// [0x48df50..0x48df5c]
- (id)collapsedAvatarIV {
    return self->_collapsedAvatarIV;
}

// [0x48df5c..0x48df88]
- (void)setCollapsedAvatarIV:(id)collapsedAvatarIV {
    self->_collapsedAvatarIV = collapsedAvatarIV;
    return;
}

// [0x48df88..0x48df94]
- (id)dragHighlightBubble {
    return self->_dragHighlightBubble;
}

// [0x48df94..0x48dfc0]
- (void)setDragHighlightBubble:(id)dragHighlightBubble {
    self->_dragHighlightBubble = dragHighlightBubble;
    return;
}

// [0x48dfc0..0x48dfcc]
- (id)slidePanGesture {
    return self->_slidePanGesture;
}

// [0x48dfcc..0x48dff8]
- (void)setSlidePanGesture:(id)slidePanGesture {
    self->_slidePanGesture = slidePanGesture;
    return;
}

// [0x48dff8..0x48e004]
- (id)slideHoldGesture {
    return self->_slideHoldGesture;
}

// [0x48e004..0x48e030]
- (void)setSlideHoldGesture:(id)slideHoldGesture {
    self->_slideHoldGesture = slideHoldGesture;
    return;
}

// [0x48e030..0x48e03c]
- (id)slideHaptic {
    return self->_slideHaptic;
}

// [0x48e03c..0x48e068]
- (void)setSlideHaptic:(id)slideHaptic {
    self->_slideHaptic = slideHaptic;
    return;
}

// [0x48e068..0x48e074]
- (double)dragRubberBandY {
    return self->_dragRubberBandY;
}

// [0x48e074..0x48e080]
- (void)setDragRubberBandY:(double)dragRubberBandY {
    self->_dragRubberBandY = dragRubberBandY;
    return;
}

// [0x48e080..0x48e08c]
- (id)msgBadgeLbl {
    return self->_msgBadgeLbl;
}

// [0x48e08c..0x48e0b8]
- (void)setMsgBadgeLbl:(id)msgBadgeLbl {
    self->_msgBadgeLbl = msgBadgeLbl;
    return;
}

// [0x48e0b8..0x48e0c4]
- (id)friendBadgeLbl {
    return self->_friendBadgeLbl;
}

// [0x48e0c4..0x48e0f0]
- (void)setFriendBadgeLbl:(id)friendBadgeLbl {
    self->_friendBadgeLbl = friendBadgeLbl;
    return;
}

// [0x48e0f0..0x48e0fc]
- (id)cachedAvatar {
    return self->_cachedAvatar;
}

// [0x48e0fc..0x48e128]
- (void)setCachedAvatar:(id)cachedAvatar {
    self->_cachedAvatar = cachedAvatar;
    return;
}

// [0x48e128..0x48e134]
- (id)fetchedAvatarURL {
    return self->_fetchedAvatarURL;
}

// [0x48e134..0x48e140]
- (void)setFetchedAvatarURL:(id)fetchedAvatarURL {
    self->_fetchedAvatarURL = fetchedAvatarURL;
    return;
}

// [0x48e140..0x48e14c]
- (NSInteger)selectedSlot {
    return self->_selectedSlot;
}

// [0x48e14c..0x48e158]
- (void)setSelectedSlot:(NSInteger)selectedSlot {
    self->_selectedSlot = selectedSlot;
    return;
}

// [0x48e158..0x48e164]
- (NSInteger)hoverSlotIndex {
    return self->_hoverSlotIndex;
}

// [0x48e164..0x48e170]
- (void)setHoverSlotIndex:(NSInteger)hoverSlotIndex {
    self->_hoverSlotIndex = hoverSlotIndex;
    return;
}

// [0x48e170..0x48e17c]
- (BOOL)isDraggingSelect {
    return self->_isDraggingSelect;
}

// [0x48e17c..0x48e188]
- (void)setIsDraggingSelect:(BOOL)isDraggingSelect {
    self->_isDraggingSelect = isDraggingSelect;
    return;
}

// [0x48e188..0x48e194]
- (BOOL)isIdleCollapsed {
    return self->_isIdleCollapsed;
}

// [0x48e194..0x48e1a0]
- (void)setIsIdleCollapsed:(BOOL)isIdleCollapsed {
    self->_isIdleCollapsed = isIdleCollapsed;
    return;
}

// [0x48e1a0..0x48e1ac]
- (id)collapseTimer {
    return self->_collapseTimer;
}

// [0x48e1ac..0x48e1d8]
- (void)setCollapseTimer:(id)collapseTimer {
    self->_collapseTimer = collapseTimer;
    return;
}

// [0x48e1d8..0x48e1e4]
- (CGRect)expandedCapsuleFrame {
    return self->_expandedCapsuleFrame;
}

// [0x48e1e4..0x48e1f0]
- (void)setExpandedCapsuleFrame:(CGRect)expandedCapsuleFrame {
    self->_expandedCapsuleFrame = expandedCapsuleFrame;
    return;
}

// [0x48e1f0..0x48e1fc]
- (CGRect)expandedExtraFrame {
    return self->_expandedExtraFrame;
}

// [0x48e1fc..0x48e208]
- (void)setExpandedExtraFrame:(CGRect)expandedExtraFrame {
    self->_expandedExtraFrame = expandedExtraFrame;
    return;
}

// [0x48e208..0x48e214]
- (CGRect)expandedSearchFrame {
    return self->_expandedSearchFrame;
}

// [0x48e214..0x48e220]
- (void)setExpandedSearchFrame:(CGRect)expandedSearchFrame {
    self->_expandedSearchFrame = expandedSearchFrame;
    return;
}

// [0x48e220..0x48e22c]
- (BOOL)glassReady {
    return self->_glassReady;
}

// [0x48e22c..0x48e238]
- (void)setGlassReady:(BOOL)glassReady {
    self->_glassReady = glassReady;
    return;
}

// [0x48e238..0x48e244]
- (BOOL)extraGlassReady {
    return self->_extraGlassReady;
}

// [0x48e244..0x48e250]
- (void)setExtraGlassReady:(BOOL)extraGlassReady {
    self->_extraGlassReady = extraGlassReady;
    return;
}

// [0x48e250..0x48e25c]
- (BOOL)extraSearchGlassReady {
    return self->_extraSearchGlassReady;
}

// [0x48e25c..0x48e268]
- (void)setExtraSearchGlassReady:(BOOL)extraSearchGlassReady {
    self->_extraSearchGlassReady = extraSearchGlassReady;
    return;
}

// [0x48e268..0x48e274]
- (id)lastSyncSignature {
    return self->_lastSyncSignature;
}

// [0x48e274..0x48e280]
- (void)setLastSyncSignature:(id)lastSyncSignature {
    self->_lastSyncSignature = lastSyncSignature;
    return;
}

// [0x48e280..0x48e304]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
