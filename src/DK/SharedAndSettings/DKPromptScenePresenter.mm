// ============================================================================
//  DKPromptScenePresenter.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKPromptScenePresenter : NSObject
//  Layout    : Binary Class @ 0x8804f8 | Instance Size: 152 bytes
//  Members   : 12 ivars, 12 properties, 33 methods, 2 helper/hook funcs
//  Class Refs: DKPromptCoordinator, DKPromptQueue, DKPromptView, DKPromptWindowObserver, NSMutableDictionary, NSRunLoop, NSTimer, UIApplication (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x02f9f8..0x02fa7c]
DYVal hook_or_fn_0x02f9f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [(id)arg0 closed];
    if ((r1 & 1)) goto label_0x02fa70;
    r2 = [(id)arg0 setClosed:1];
    r3 = [(id)arg0 setPresenter:0];
    r4 = [(id)arg0 setContent:0];
    r5 = [(id)arg0 consumedActions];
    r6 = [(id)r5 removeAllObjects];
    r7 = [(id)arg0 onDismiss];
    r8 = [(id)arg0 setOnDismiss:0];
    if (!r7) goto label_0x02fa6c;
    r9 = (r7[0x10])(r7, arg1, 0, arg3);

label_0x02fa70: ;
    return arg0;

label_0x02fa6c: ;
    return (DYVal)DYVal();
}

// [0x02fa7c..0x02fc28] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x02fa7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v0, v29, v8;
    double d0 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x02fb3c;
    r1 = [(id)arg0 windows];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r2) goto label_0x02fbf0;

label_0x02facc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x02fadc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] isHidden];
    if ((r4 & 1)) goto label_0x02fb24;
    r5 = [(*v8)[0] alpha];
    if (d0 ls 0.0) goto label_0x02fb24;
    r6 = [(*v8)[0] windowLevel];
    if (d0 != d8) goto label_0x02fb24;
    r7 = [(*v8)[0] bounds];
    r8 = DY_SDK_CALL(CGRectIsEmpty, r7);
    if ((r8 & 1)) goto label_0x02fb24;
    r9 = [(*v8)[0] isKeyWindow];
    if ((r9 & 1)) goto label_0x02fbe4;
    if (0) goto label_0x02fb24;
    if ((0 + 1) < r2) goto label_0x02fad0;
    r10 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r10) goto label_0x02facc;
    goto label_0x02fbf4;
    r11 = UIApplication.sharedApplication;
    r12 = [(id)r11 connectedScenes];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe8) count:16];
    if (!r13) goto label_0x02fbdc;

label_0x02fb80: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x02fb90;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);

label_0x02fb90: ;
    r15 = [UIWindowScene class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r15);
    if (!(r16 & 1)) goto label_0x02fbc4;
    r17 = [v8[0] activationState];
    if (r17) goto label_0x02fbc4;
    r18 = hook_or_fn_0x02fa7c(v8[0], r15);
    if (r18) goto label_0x02fc04;
    if ((0 + 1) < r13) goto label_0x02fb84;
    r19 = [(id)r12 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe8) count:16];
    if (r19) goto label_0x02fb80;

label_0x02fbdc: ;
    goto label_0x02fc08;
    goto label_0x02fc08;

label_0x02fbf0: ;
    goto label_0x02fc08;

label_0x02fc04: ;
    if ((*stack_chk_guard) != v8) goto label_0x02fc24;
    return v0;

label_0x02fc24: ;

label_0x02fad0: ;
label_0x02fadc: ;
label_0x02fb24: ;
label_0x02fb3c: ;
label_0x02fb84: ;
label_0x02fbc4: ;
label_0x02fbe4: ;
label_0x02fbf4: ;
label_0x02fc08: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKPromptScenePresenter

@implementation DKPromptScenePresenter

// [0x02e7dc..0x02e838]
- (id)init {
    DYVal r1, r2, r3;
    r1 = [super init];
    if (!r1) goto label_0x02e82c;
    r2 = [DKPromptQueue new];
    *(r1 + 0x18) = r2;
    r3 = [NSMutableDictionary dictionary];
    *(r1 + 0x20) = r3;

label_0x02e82c: ;
    return r1;
}

// [0x02e838..0x02eb0c]
- (void)invoke:(id)invoke {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v0, v8;
    r1 = [self sessions];
    r2 = [self displayedIdentifier];
    r3 = [(id)r1 objectForKeyedSubscript:r2];
    if (!r3) goto label_0x02eaf0;
    r4 = [(id)r3 closed];
    if ((r4 & 1)) goto label_0x02eaf0;
    r5 = [self queue];
    r6 = [(id)r5 currentIdentifier];
    r7 = [(id)r3 identifier];
    r8 = [(id)r6 isEqual:r7];
    if (!r8) goto label_0x02eaf0;
    if (!invoke) goto label_0x02e978;
    r9 = [(id)r3 consumedActions];
    r10 = [(id)r9 containsObject:invoke];
    if ((r10 & 1)) goto label_0x02eaf0;
    r11 = [(id)r3 content];
    r12 = [(id)r11 actions];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r13) goto label_0x02eaec;

label_0x02e930: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x02e940;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);
    r15 = [(*v8)[0] identifier];
    r16 = [(id)r15 isEqual:invoke];
    if (r16) goto label_0x02e9c8;
    if ((0 + 1) < r13) goto label_0x02e934;
    r17 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r17) goto label_0x02e930;
    goto label_0x02eaec;

label_0x02e978: ;
    r18 = [(id)v0 cardConsumed];
    if ((r18 & 1)) goto label_0x02eaf0;
    r19 = [(id)r3 content];
    r20 = [(id)r19 cardAction];
    r21 = [(id)r3 content];
    r22 = [(id)r21 cardActionDismisses];
    if (!(r22 & 1)) goto label_0x02ea6c;
    goto label_0x02ea80;

label_0x02e9c8: ;
    r23 = [(id)r3 consumedActions];
    r24 = [(id)r23 addObject:invoke];
    r25 = [(id)r3 consumedActions];
    r26 = [(id)r25 copy];
    r27 = [self view];
    r28 = [(id)r27 setDisabledActions:r26];
    r29 = [1 handler];
    r30 = [1 dismissOnInvoke];
    if (!r30) goto label_0x02ea5c;
    r31 = [DKPromptCoordinator shared];
    r32 = [(id)r31 dismiss:r3 reason:2];

label_0x02ea5c: ;
    if (!r29) goto label_0x02ea64;
    (r29[0x10])(r29);
    return;
    goto label_0x02eaec;

label_0x02ea6c: ;
    if (!r20) goto label_0x02ea78;
    goto label_0x02ea80;
    r33 = [(id)r3 finished];
    if (r20) goto label_0x02ea8c;
    if (!r33) goto label_0x02eaec;
    r34 = [(id)r3 setCardConsumed:1];
    r35 = [(id)r29 view];
    r36 = [(id)r35 setCardActionDisabled:1];
    if (!r33) goto label_0x02eae4;
    r37 = [DKPromptCoordinator shared];
    r38 = [(id)r37 dismiss:r3 reason:((r20 == 0) ? 1 : (1 + 1))];

label_0x02eae4: ;
    if (!r20) goto label_0x02eaec;
    (r20[0x10])(r20);
    return;
    if ((*stack_chk_guard) != r20[0x10]) goto label_0x02eb08;
    return;

label_0x02eb08: ;

label_0x02e934: ;
label_0x02e940: ;
label_0x02ea64: ;
label_0x02ea78: ;
label_0x02ea80: ;
label_0x02ea8c: ;
label_0x02eaec: ;
label_0x02eaf0: ;
    return;
}

// [0x02eb0c..0x02ed44]
- (void)installInWindow:(id)installInWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x28, local_0x50;
    DYVal v29;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    *(v29 - 0x58) = /* weak */ self;
    r1 = [self observer];
    if (r1) goto label_0x02ebbc;
    r2 = installInWindow.bounds;
    r3 = [[DKPromptWindowObserver alloc] initWithFrame:CGRectMake(installInWindow, d1, d2, d3)];
    r4 = [self setObserver:r3];
    r5 = [self observer];
    r6 = [(id)r5 setOnLayout:&local_0x50];

label_0x02ebbc: ;
    r7 = [self observer];
    r8 = [(id)r7 superview];
    if (r8 == installInWindow) goto label_0x02ec40;
    r9 = [self observer];
    r10 = [(id)r9 removeFromSuperview];
    r11 = installInWindow.bounds;
    r12 = [self observer];
    r13 = [(id)r12 setFrame:CGRectMake(d0, d1, d2, d3)];
    r14 = [self observer];
    r15 = [installInWindow addSubview:r14];

label_0x02ec40: ;
    r16 = [self view];
    if (r16) goto label_0x02ecfc;
    r17 = [DKPromptView new];
    r18 = [self setView:r17];
    r19 = [self view];
    r20 = [(id)r19 setOnAction:&local_0x28];
    r21 = [self view];
    r22 = [(id)r21 setOnInteraction:&local_0x0];
    return;
    goto label_0x02ed30;
    goto label_0x02ed2c;

label_0x02ed2c: ;
    goto label_0x02ed3c;
    r23 = __Unwind_Resume((&local_0x28 + 0x20));

label_0x02ecfc: ;
label_0x02ed30: ;
label_0x02ed3c: ;
    return;
}

// [0x02ed44..0x02eef4]
- (void)refreshGeometry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal v2;
    double d1 = 0.0, d9 = 0.0;
    r1 = [self pumping];
    if ((r1 & 1)) goto label_0x02edac;
    r2 = [self view];
    r3 = [(id)r2 superview];
    if (!r3) goto label_0x02eee8;
    r4 = [self view];
    r5 = [(id)r4 isHidden];
    if (!(r5 & 1)) goto label_0x02edb4;

label_0x02edac: ;
    return;

label_0x02edb4: ;
    r6 = [self view];
    r7 = [(id)r6 window];
    r8 = [(id)r7 windowScene];
    r9 = [(id)r8 traitCollection];
    r10 = [(id)r9 userInterfaceStyle];
    r11 = [self observedBounds];
    r12 = [(id)r7 bounds];
    r13 = DY_SDK_CALL(CGRectEqualToRect, r12);
    if (!r13) goto label_0x02ee50;
    r14 = [self observedInsets];
    r15 = [(id)r7 safeAreaInsets];
    if (d9 != d1) goto label_0x02ee50;
    r16 = [self observedStyle];
    if (r16 == r10) goto label_0x02eee8;
    r17 = [(id)r7 bounds];
    r18 = [self setObservedBounds:v2];
    r19 = [(id)r7 safeAreaInsets];
    r20 = [self setObservedInsets:v2];
    r21 = [self setObservedStyle:r10];
    r22 = [self sessions];
    r23 = [self displayedIdentifier];
    r24 = [(id)r22 objectForKeyedSubscript:r23];
    if (!r24) goto label_0x02eee4;
    r25 = [self view];
    r26 = [(id)r24 content];
    r27 = [(id)r25 applyContent:r26 inWindow:r7 animated:0];

label_0x02eee8: ;
    return;

label_0x02ee50: ;
label_0x02eee4: ;
    return;
}

// [0x02eef4..0x02f6c0]
- (void)pump {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111;
    DYVal local_0x10, local_0x38, local_0x68, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v3, v30, v4, v8;
    double d1 = 0.0, d10 = 0.0;
    r1 = [self pumping];
    if ((r1 & 1)) goto label_0x02f628;
    r2 = [self setPumping:1];
    r3 = [self timer];
    r4 = [(id)r3 invalidate];
    r5 = [self setTimer:0];
    r6 = [self scene];
    r7 = hook_or_fn_0x02fa7c(r6, v30, 0);
    r8 = [self scene];
    r9 = [(id)r8 activationState];
    if (!r9) goto label_0x02ef80;
    goto label_0x02efa8;

label_0x02ef80: ;
    r10 = UIApplication.sharedApplication;
    r11 = [(id)r10 applicationState];
    r12 = [self queue];
    r13 = DY_SDK_CALL(CACurrentMediaTime, r12);
    r14 = [(id)r12 setActive:(r11 != 0) atTime:v3];
    r15 = [self queue];
    r16 = DY_SDK_CALL(CACurrentMediaTime, r15, (r11 != 0));
    r17 = [(id)r15 advanceTo:(r11 != 0)];
    r18 = [self queue];
    r19 = [(id)r18 takeExpiredIdentifiers];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r20) goto label_0x02f0ac;

label_0x02f028: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x02f038;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);

label_0x02f038: ;
    r22 = [self sessions];
    r23 = [(id)r22 objectForKeyedSubscript:v8[0]];
    r24 = [self sessions];
    r25 = [(id)r24 removeObjectForKey:v8[0]];
    if (!r23) goto label_0x02f090;
    r26 = hook_or_fn_0x02f9f8(r23, 0, v8[0]);
    if ((0 + 1) < r20) goto label_0x02f02c;
    r27 = [(id)r19 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (r27) goto label_0x02f028;
    r28 = [self queue];
    r29 = [(id)r28 currentIdentifier];
    if (!r29) goto label_0x02f2c0;
    r30 = [self sessions];
    r31 = [(id)r30 objectForKeyedSubscript:r29];
    if (!((r11 != 0) & 1)) goto label_0x02f2fc;
    if (!r31) goto label_0x02f2c4;
    r32 = [self installInWindow:r7];
    r33 = [self view];
    r34 = [(id)r33 setHidden:0];
    r35 = [(id)r31 consumedActions];
    r36 = [(id)r35 copy];
    r37 = [self view];
    r38 = [(id)r37 setDisabledActions:r36];
    r39 = [(id)r31 cardConsumed];
    r40 = [self view];
    r41 = [(id)r40 setCardActionDisabled:r39];
    r42 = [(id)r31 identifier];
    r43 = [self view];
    r44 = [(id)r43 setSessionIdentifier:r42];
    r45 = [self displayedIdentifier];
    r46 = [(id)r31 identifier];
    r47 = [(id)r45 isEqual:r46];
    if (!r47) goto label_0x02f4a8;
    r48 = [self displayedContent];
    r49 = [(id)r31 content];
    if (r48 != r49) goto label_0x02f238;
    r50 = [self observedBounds];
    r51 = [(id)r7 bounds];
    r52 = DY_SDK_CALL(CGRectEqualToRect, r51, 0, r46, &local_0xb0);
    if (!r52) goto label_0x02f238;
    r53 = [self observedInsets];
    r54 = [(id)r7 safeAreaInsets];
    if (d10 == d1) goto label_0x02f648;

label_0x02f238: ;
    r55 = [(id)r31 identifier];
    r56 = [self setDisplayedIdentifier:r55];
    r57 = [(id)r31 content];
    r58 = [self setDisplayedContent:r57];
    if ((1 & 1)) goto label_0x02f4e8;
    r59 = [self view];
    r60 = [(id)r59 superview];
    if (!((r60 == r7) & 1)) goto label_0x02f4e8;
    goto label_0x02f520;

label_0x02f2c0: ;
    if (!(r59 & 1)) goto label_0x02f2f8;

label_0x02f2c4: ;
    r61 = [self queue];
    r62 = [(id)r61 identifiers];
    r63 = [(id)r62 count];
    if (!r63) goto label_0x02f3fc;
    goto label_0x02f4a0;

label_0x02f2f8: ;

label_0x02f2fc: ;
    r64 = [self queue];
    r65 = [(id)r64 identifiers];
    r66 = [(id)r65 count];
    if ((r66 == 0)) goto label_0x02f350;
    r67 = [self view];
    r68 = [(id)r67 setHidden:1];
    goto label_0x02f544;

label_0x02f350: ;
    r69 = [self queue];
    r70 = DY_SDK_CALL(CACurrentMediaTime, r69);
    r71 = [(id)r69 setInteracting:0 atTime:v3];
    r72 = [self view];
    r73 = [(id)r72 setOnInteraction:0];
    r74 = [self view];
    r75 = [(id)r74 setOnAction:0];
    r76 = [self view];
    r77 = [(id)r76 removeFromSuperview];
    r78 = [self observer];
    r79 = [(id)r78 removeFromSuperview];
    r80 = [self setView:0];
    r81 = [self setObserver:0];
    r82 = [self setDisplayedIdentifier:0];
    r83 = [self setDisplayedContent:0];
    goto label_0x02f544;

label_0x02f3fc: ;
    r84 = [self view];
    if (((r84 == 0) & 1)) goto label_0x02f4a0;
    r85 = [self view];
    r86 = [self setDisplayedIdentifier:0];
    r87 = [self setDisplayedContent:0];
    *&local_0x68 = /* weak */ self;
    r88 = [(id)r85 dismissWithCompletion:&local_0x38];

label_0x02f4a0: ;
    goto label_0x02f544;
    r89 = [0 identifier];
    r90 = [self setDisplayedIdentifier:r89];
    r91 = [0 content];
    r92 = [self setDisplayedContent:r91];

label_0x02f4e8: ;
    r93 = [self view];
    r94 = [0 content];
    r95 = [(id)r93 applyContent:r94 inWindow:r7 animated:1];

label_0x02f520: ;
    r96 = [self view];
    r97 = [(id)r7 bringSubviewToFront:r96];
    r98 = [self refreshGeometryAfterPump:r7];

label_0x02f544: ;
    r99 = [self queue];
    r100 = [(id)r99 nextDelay];
    if (v8 > 9218868437227405311) goto label_0x02f614;
    *&local_0x68 = /* weak */ self;
    r101 = [NSTimer timerWithTimeInterval:0 repeats:&local_0x10 block:v4];
    r102 = [self setTimer:r101];
    r103 = [NSRunLoop mainRunLoop];
    r104 = [self timer];
    r105 = [(id)r103 addTimer:r104 forMode:(*NSRunLoopCommonModes)];
    r106 = [self setPumping:0];
    if ((*stack_chk_guard) != NSRunLoopCommonModes) goto label_0x02f690;
    return;

label_0x02f648: ;
    r107 = [self observedStyle];
    r108 = [(id)r7 windowScene];
    r109 = [(id)r108 traitCollection];
    r110 = [(id)r109 userInterfaceStyle];
    goto label_0x02f23c;

label_0x02f690: ;
    goto label_0x02f6bc;
    goto label_0x02f6a8;

label_0x02f6a8: ;
    goto label_0x02f6bc;
    r111 = __Unwind_Resume(&local_0x68);

label_0x02efa8: ;
label_0x02f02c: ;
label_0x02f090: ;
label_0x02f0ac: ;
label_0x02f23c: ;
label_0x02f4a8: ;
label_0x02f614: ;
label_0x02f628: ;
label_0x02f6bc: ;
    return;
}

// [0x02f6c0..0x02f72c]
- (void)refreshGeometryAfterPump:(id)refreshGeometryAfterPump {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = refreshGeometryAfterPump.bounds;
    r2 = [self setObservedBounds:refreshGeometryAfterPump];
    r3 = [refreshGeometryAfterPump safeAreaInsets];
    r4 = [self setObservedInsets:refreshGeometryAfterPump];
    r5 = [refreshGeometryAfterPump windowScene];
    r6 = [(id)r5 traitCollection];
    r7 = [(id)r6 userInterfaceStyle];
    r8 = [self setObservedStyle:r7];
    return;
}

// [0x02f72c..0x02f87c]
- (void)disconnect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [self timer];
    r2 = [(id)r1 invalidate];
    r3 = [self setTimer:0];
    r4 = [self view];
    r5 = [(id)r4 setOnInteraction:0];
    r6 = [self view];
    r7 = [(id)r6 setOnAction:0];
    r8 = [self view];
    r9 = [(id)r8 removeFromSuperview];
    r10 = [self observer];
    r11 = [(id)r10 removeFromSuperview];
    r12 = [self sessions];
    r13 = [(id)r12 allValues];
    r14 = [self sessions];
    r15 = [(id)r14 removeAllObjects];
    r16 = [DKPromptQueue new];
    r17 = [self setQueue:r16];
    r18 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r18) goto label_0x02f850;

label_0x02f820: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x02f830;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r13);
    r20 = hook_or_fn_0x02f9f8((*v8)[0], 4);
    if ((0 + 1) < r18) goto label_0x02f824;
    r21 = [(id)r13 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r21) goto label_0x02f820;
    r22 = [self setView:0];
    r23 = [self setObserver:0];
    if ((*stack_chk_guard) != (*v8)) goto label_0x02f878;
    return;

label_0x02f878: ;

label_0x02f824: ;
label_0x02f830: ;
label_0x02f850: ;
    return;
}

// [0x02f87c..0x02f8b4]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self[0x38] invalidate];
    r2 = [super dealloc];
    return;
}

// [0x02f8b4..0x02f8c8]
- (id)scene {
    return self->_scene;
}

// [0x02f8c8..0x02f8cc]
- (void)setScene:(id)scene {
    self->_scene = scene;
    return;
}

// [0x02f8cc..0x02f8d0]
- (id)queue {
    return self->_queue;
}

// [0x02f8d0..0x02f8ec]
- (void)setQueue:(id)queue {
    self->_queue = queue;
    return;
}

// [0x02f8ec..0x02f8f0]
- (id)sessions {
    return self->_sessions;
}

// [0x02f8f0..0x02f90c]
- (void)setSessions:(id)sessions {
    self->_sessions = sessions;
    return;
}

// [0x02f90c..0x02f910]
- (id)view {
    return self->_view;
}

// [0x02f910..0x02f92c]
- (void)setView:(id)view {
    self->_view = view;
    return;
}

// [0x02f92c..0x02f930]
- (id)observer {
    return self->_observer;
}

// [0x02f930..0x02f94c]
- (void)setObserver:(id)observer {
    self->_observer = observer;
    return;
}

// [0x02f94c..0x02f950]
- (id)timer {
    return self->_timer;
}

// [0x02f950..0x02f96c]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x02f96c..0x02f970]
- (id)displayedContent {
    return self->_displayedContent;
}

// [0x02f970..0x02f98c]
- (void)setDisplayedContent:(id)displayedContent {
    self->_displayedContent = displayedContent;
    return;
}

// [0x02f98c..0x02f990]
- (id)displayedIdentifier {
    return self->_displayedIdentifier;
}

// [0x02f990..0x02f994]
- (void)setDisplayedIdentifier:(id)displayedIdentifier {
    self->_displayedIdentifier = displayedIdentifier;
    return;
}

// [0x02f994..0x02f998]
- (CGRect)observedBounds {
    return self->_observedBounds;
}

// [0x02f998..0x02f99c]
- (void)setObservedBounds:(CGRect)observedBounds {
    self->_observedBounds = observedBounds;
    return;
}

// [0x02f99c..0x02f9a8]
- (UIEdgeInsets)observedInsets {
    return self->_observedInsets;
}

// [0x02f9a8..0x02f9b4]
- (void)setObservedInsets:(UIEdgeInsets)observedInsets {
    self->_observedInsets = observedInsets;
    return;
}

// [0x02f9b4..0x02f9b8]
- (NSInteger)observedStyle {
    return self->_observedStyle;
}

// [0x02f9b8..0x02f9bc]
- (void)setObservedStyle:(NSInteger)observedStyle {
    self->_observedStyle = observedStyle;
    return;
}

// [0x02f9bc..0x02f9c0]
- (BOOL)pumping {
    return self->_pumping;
}

// [0x02f9c0..0x02f9c4]
- (void)setPumping:(BOOL)pumping {
    self->_pumping = pumping;
    return;
}

// [0x02f9c4..0x02f9f8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
