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
    r1 = DYMsg(arg0, @selector(closed));
    if ((r1 & 1)) goto label_0x02fa70;
    r2 = DYMsg(arg0, @selector(setClosed:), 1);
    r3 = DYMsg(arg0, @selector(setPresenter:), 0);
    r4 = DYMsg(arg0, @selector(setContent:), 0);
    r5 = DYMsg(arg0, @selector(consumedActions));
    r6 = DYMsg(r5, @selector(removeAllObjects));
    r7 = DYMsg(arg0, @selector(onDismiss));
    r8 = DYMsg(arg0, @selector(setOnDismiss:), 0);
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
    r1 = DYMsg(arg0, @selector(windows));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r2) goto label_0x02fbf0;

label_0x02facc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x02fadc;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(isHidden));
    if ((r4 & 1)) goto label_0x02fb24;
    r5 = DYMsg((*DYVal(v8))[0], @selector(alpha));
    if (d0 <= 0.0) goto label_0x02fb24;
    r6 = DYMsg((*DYVal(v8))[0], @selector(windowLevel));
    if (d0 != d8) goto label_0x02fb24;
    r7 = DYMsg((*DYVal(v8))[0], @selector(bounds));
    r8 = DYCallSDK(CGRectIsEmpty, r7);
    if ((r8 & 1)) goto label_0x02fb24;
    r9 = DYMsg((*DYVal(v8))[0], @selector(isKeyWindow));
    if ((r9 & 1)) goto label_0x02fbe4;
    if (0) goto label_0x02fb24;
    if ((0 + 1) < r2) goto label_0x02fad0;
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r10) goto label_0x02facc;
    goto label_0x02fbf4;
    r11 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r12 = DYMsg(r11, @selector(connectedScenes));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe8), 16);
    if (!r13) goto label_0x02fbdc;

label_0x02fb80: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x02fb90;
    r14 = DYCallSDK(objc_enumerationMutation, r12);

label_0x02fb90: ;
    r15 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r15);
    if (!(r16 & 1)) goto label_0x02fbc4;
    r17 = DYMsg(v8[0], @selector(activationState));
    if (r17) goto label_0x02fbc4;
    r18 = hook_or_fn_0x02fa7c(v8[0], r15);
    if (r18) goto label_0x02fc04;
    if ((0 + 1) < r13) goto label_0x02fb84;
    r19 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe8), 16);
    if (r19) goto label_0x02fb80;

label_0x02fbdc: ;
    goto label_0x02fc08;
    goto label_0x02fc08;

label_0x02fbf0: ;
    goto label_0x02fc08;

label_0x02fc04: ;
    if (stack_chk_guard != v8) goto label_0x02fc24;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptScenePresenter")), @selector(init));
    if (!r1) goto label_0x02e82c;
    r2 = DYMsg(objc_getClass("DKPromptQueue"), @selector(new));
    *(r1 + 0x18) = r2;
    r3 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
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
    r1 = DYMsg(self, @selector(sessions));
    r2 = DYMsg(self, @selector(displayedIdentifier));
    r3 = DYMsg(r1, @selector(objectForKeyedSubscript:), r2);
    if (!r3) goto label_0x02eaf0;
    r4 = DYMsg(r3, @selector(closed));
    if ((r4 & 1)) goto label_0x02eaf0;
    r5 = DYMsg(self, @selector(queue));
    r6 = DYMsg(r5, @selector(currentIdentifier));
    r7 = DYMsg(r3, @selector(identifier));
    r8 = DYMsg(r6, @selector(isEqual:), r7);
    if (!r8) goto label_0x02eaf0;
    if (!invoke) goto label_0x02e978;
    r9 = DYMsg(r3, @selector(consumedActions));
    r10 = DYMsg(r9, @selector(containsObject:), invoke);
    if ((r10 & 1)) goto label_0x02eaf0;
    r11 = DYMsg(r3, @selector(content));
    r12 = DYMsg(r11, @selector(actions));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r13) goto label_0x02eaec;

label_0x02e930: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x02e940;
    r14 = DYCallSDK(objc_enumerationMutation, r12);
    r15 = DYMsg((*DYVal(v8))[0], @selector(identifier));
    r16 = DYMsg(r15, @selector(isEqual:), invoke);
    if (r16) goto label_0x02e9c8;
    if ((0 + 1) < r13) goto label_0x02e934;
    r17 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r17) goto label_0x02e930;
    goto label_0x02eaec;

label_0x02e978: ;
    r18 = DYMsg(v0, @selector(cardConsumed));
    if ((r18 & 1)) goto label_0x02eaf0;
    r19 = DYMsg(r3, @selector(content));
    r20 = DYMsg(r19, @selector(cardAction));
    r21 = DYMsg(r3, @selector(content));
    r22 = DYMsg(r21, @selector(cardActionDismisses));
    if (!(r22 & 1)) goto label_0x02ea6c;
    goto label_0x02ea80;

label_0x02e9c8: ;
    r23 = DYMsg(r3, @selector(consumedActions));
    r24 = DYMsg(r23, @selector(addObject:), invoke);
    r25 = DYMsg(r3, @selector(consumedActions));
    r26 = DYMsg(r25, @selector(copy));
    r27 = DYMsg(self, @selector(view));
    r28 = DYMsg(r27, @selector(setDisabledActions:), r26);
    r29 = DYMsg(1, @selector(handler));
    r30 = DYMsg(1, @selector(dismissOnInvoke));
    if (!r30) goto label_0x02ea5c;
    r31 = DYMsg(objc_getClass("DKPromptCoordinator"), @selector(shared));
    r32 = DYMsg(r31, @selector(dismiss:reason:), r3, 2);

label_0x02ea5c: ;
    if (!r29) goto label_0x02ea64;
    (r29[0x10])(r29);
    return;
    goto label_0x02eaec;

label_0x02ea6c: ;
    if (!r20) goto label_0x02ea78;
    goto label_0x02ea80;
    r33 = DYMsg(r3, @selector(finished));
    if (r20) goto label_0x02ea8c;
    if (!r33) goto label_0x02eaec;
    r34 = DYMsg(r3, @selector(setCardConsumed:), 1);
    r35 = DYMsg(r29, @selector(view));
    r36 = DYMsg(r35, @selector(setCardActionDisabled:), 1);
    if (!r33) goto label_0x02eae4;
    r37 = DYMsg(objc_getClass("DKPromptCoordinator"), @selector(shared));
    r38 = DYMsg(r37, @selector(dismiss:reason:), r3, ((r20 == 0) ? 1 : (1 + 1)));

label_0x02eae4: ;
    if (!r20) goto label_0x02eaec;
    (r20[0x10])(r20);
    return;
    if (stack_chk_guard != r20[0x10]) goto label_0x02eb08;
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
    r1 = DYMsg(self, @selector(observer));
    if (r1) goto label_0x02ebbc;
    r2 = DYMsg(installInWindow, @selector(bounds));
    r3 = DYMsg(DYMsg(objc_getClass("DKPromptWindowObserver"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(installInWindow, d1, d2, d3));
    r4 = DYMsg(self, @selector(setObserver:), r3);
    r5 = DYMsg(self, @selector(observer));
    r6 = DYMsg(r5, @selector(setOnLayout:), &local_0x50);

label_0x02ebbc: ;
    r7 = DYMsg(self, @selector(observer));
    r8 = DYMsg(r7, @selector(superview));
    if (r8 == installInWindow) goto label_0x02ec40;
    r9 = DYMsg(self, @selector(observer));
    r10 = DYMsg(r9, @selector(removeFromSuperview));
    r11 = DYMsg(installInWindow, @selector(bounds));
    r12 = DYMsg(self, @selector(observer));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r14 = DYMsg(self, @selector(observer));
    r15 = DYMsg(installInWindow, @selector(addSubview:), r14);

label_0x02ec40: ;
    r16 = DYMsg(self, @selector(view));
    if (r16) goto label_0x02ecfc;
    r17 = DYMsg(objc_getClass("DKPromptView"), @selector(new));
    r18 = DYMsg(self, @selector(setView:), r17);
    r19 = DYMsg(self, @selector(view));
    r20 = DYMsg(r19, @selector(setOnAction:), &local_0x28);
    r21 = DYMsg(self, @selector(view));
    r22 = DYMsg(r21, @selector(setOnInteraction:), &local_0x0);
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
    r1 = DYMsg(self, @selector(pumping));
    if ((r1 & 1)) goto label_0x02edac;
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(r2, @selector(superview));
    if (!r3) goto label_0x02eee8;
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(isHidden));
    if (!(r5 & 1)) goto label_0x02edb4;

label_0x02edac: ;
    return;

label_0x02edb4: ;
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(window));
    r8 = DYMsg(r7, @selector(windowScene));
    r9 = DYMsg(r8, @selector(traitCollection));
    r10 = DYMsg(r9, @selector(userInterfaceStyle));
    r11 = DYMsg(self, @selector(observedBounds));
    r12 = DYMsg(r7, @selector(bounds));
    r13 = DYCallSDK(CGRectEqualToRect, r12);
    if (!r13) goto label_0x02ee50;
    r14 = DYMsg(self, @selector(observedInsets));
    r15 = DYMsg(r7, @selector(safeAreaInsets));
    if (d9 != d1) goto label_0x02ee50;
    r16 = DYMsg(self, @selector(observedStyle));
    if (r16 == r10) goto label_0x02eee8;
    r17 = DYMsg(r7, @selector(bounds));
    r18 = DYMsg(self, @selector(setObservedBounds:), v2);
    r19 = DYMsg(r7, @selector(safeAreaInsets));
    r20 = DYMsg(self, @selector(setObservedInsets:), v2);
    r21 = DYMsg(self, @selector(setObservedStyle:), r10);
    r22 = DYMsg(self, @selector(sessions));
    r23 = DYMsg(self, @selector(displayedIdentifier));
    r24 = DYMsg(r22, @selector(objectForKeyedSubscript:), r23);
    if (!r24) goto label_0x02eee4;
    r25 = DYMsg(self, @selector(view));
    r26 = DYMsg(r24, @selector(content));
    r27 = DYMsg(r25, @selector(applyContent:inWindow:animated:), r26, r7, 0);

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
    r1 = DYMsg(self, @selector(pumping));
    if ((r1 & 1)) goto label_0x02f628;
    r2 = DYMsg(self, @selector(setPumping:), 1);
    r3 = DYMsg(self, @selector(timer));
    r4 = DYMsg(r3, @selector(invalidate));
    r5 = DYMsg(self, @selector(setTimer:), 0);
    r6 = DYMsg(self, @selector(scene));
    r7 = hook_or_fn_0x02fa7c(r6, v30, 0);
    r8 = DYMsg(self, @selector(scene));
    r9 = DYMsg(r8, @selector(activationState));
    if (!r9) goto label_0x02ef80;
    goto label_0x02efa8;

label_0x02ef80: ;
    r10 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r11 = DYMsg(r10, @selector(applicationState));
    r12 = DYMsg(self, @selector(queue));
    r13 = DYCallSDK(CACurrentMediaTime, r12);
    r14 = DYMsg(r12, @selector(setActive:atTime:), (r11 != 0), v3);
    r15 = DYMsg(self, @selector(queue));
    r16 = DYCallSDK(CACurrentMediaTime, r15, (r11 != 0));
    r17 = DYMsg(r15, @selector(advanceTo:), (r11 != 0));
    r18 = DYMsg(self, @selector(queue));
    r19 = DYMsg(r18, @selector(takeExpiredIdentifiers));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r20) goto label_0x02f0ac;

label_0x02f028: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x02f038;
    r21 = DYCallSDK(objc_enumerationMutation, r19);

label_0x02f038: ;
    r22 = DYMsg(self, @selector(sessions));
    r23 = DYMsg(r22, @selector(objectForKeyedSubscript:), v8[0]);
    r24 = DYMsg(self, @selector(sessions));
    r25 = DYMsg(r24, @selector(removeObjectForKey:), v8[0]);
    if (!r23) goto label_0x02f090;
    r26 = hook_or_fn_0x02f9f8(r23, 0, v8[0]);
    if ((0 + 1) < r20) goto label_0x02f02c;
    r27 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r27) goto label_0x02f028;
    r28 = DYMsg(self, @selector(queue));
    r29 = DYMsg(r28, @selector(currentIdentifier));
    if (!r29) goto label_0x02f2c0;
    r30 = DYMsg(self, @selector(sessions));
    r31 = DYMsg(r30, @selector(objectForKeyedSubscript:), r29);
    if (!((r11 != 0) & 1)) goto label_0x02f2fc;
    if (!r31) goto label_0x02f2c4;
    r32 = DYMsg(self, @selector(installInWindow:), r7);
    r33 = DYMsg(self, @selector(view));
    r34 = DYMsg(r33, @selector(setHidden:), 0);
    r35 = DYMsg(r31, @selector(consumedActions));
    r36 = DYMsg(r35, @selector(copy));
    r37 = DYMsg(self, @selector(view));
    r38 = DYMsg(r37, @selector(setDisabledActions:), r36);
    r39 = DYMsg(r31, @selector(cardConsumed));
    r40 = DYMsg(self, @selector(view));
    r41 = DYMsg(r40, @selector(setCardActionDisabled:), r39);
    r42 = DYMsg(r31, @selector(identifier));
    r43 = DYMsg(self, @selector(view));
    r44 = DYMsg(r43, @selector(setSessionIdentifier:), r42);
    r45 = DYMsg(self, @selector(displayedIdentifier));
    r46 = DYMsg(r31, @selector(identifier));
    r47 = DYMsg(r45, @selector(isEqual:), r46);
    if (!r47) goto label_0x02f4a8;
    r48 = DYMsg(self, @selector(displayedContent));
    r49 = DYMsg(r31, @selector(content));
    if (r48 != r49) goto label_0x02f238;
    r50 = DYMsg(self, @selector(observedBounds));
    r51 = DYMsg(r7, @selector(bounds));
    r52 = DYCallSDK(CGRectEqualToRect, r51, 0, r46, &local_0xb0);
    if (!r52) goto label_0x02f238;
    r53 = DYMsg(self, @selector(observedInsets));
    r54 = DYMsg(r7, @selector(safeAreaInsets));
    if (d10 == d1) goto label_0x02f648;

label_0x02f238: ;
    r55 = DYMsg(r31, @selector(identifier));
    r56 = DYMsg(self, @selector(setDisplayedIdentifier:), r55);
    r57 = DYMsg(r31, @selector(content));
    r58 = DYMsg(self, @selector(setDisplayedContent:), r57);
    if ((1 & 1)) goto label_0x02f4e8;
    r59 = DYMsg(self, @selector(view));
    r60 = DYMsg(r59, @selector(superview));
    if (!((r60 == r7) & 1)) goto label_0x02f4e8;
    goto label_0x02f520;

label_0x02f2c0: ;
    if (!(r59 & 1)) goto label_0x02f2f8;

label_0x02f2c4: ;
    r61 = DYMsg(self, @selector(queue));
    r62 = DYMsg(r61, @selector(identifiers));
    r63 = DYMsg(r62, @selector(count));
    if (!r63) goto label_0x02f3fc;
    goto label_0x02f4a0;

label_0x02f2f8: ;

label_0x02f2fc: ;
    r64 = DYMsg(self, @selector(queue));
    r65 = DYMsg(r64, @selector(identifiers));
    r66 = DYMsg(r65, @selector(count));
    if ((r66 == 0)) goto label_0x02f350;
    r67 = DYMsg(self, @selector(view));
    r68 = DYMsg(r67, @selector(setHidden:), 1);
    goto label_0x02f544;

label_0x02f350: ;
    r69 = DYMsg(self, @selector(queue));
    r70 = DYCallSDK(CACurrentMediaTime, r69);
    r71 = DYMsg(r69, @selector(setInteracting:atTime:), 0, v3);
    r72 = DYMsg(self, @selector(view));
    r73 = DYMsg(r72, @selector(setOnInteraction:), 0);
    r74 = DYMsg(self, @selector(view));
    r75 = DYMsg(r74, @selector(setOnAction:), 0);
    r76 = DYMsg(self, @selector(view));
    r77 = DYMsg(r76, @selector(removeFromSuperview));
    r78 = DYMsg(self, @selector(observer));
    r79 = DYMsg(r78, @selector(removeFromSuperview));
    r80 = DYMsg(self, @selector(setView:), 0);
    r81 = DYMsg(self, @selector(setObserver:), 0);
    r82 = DYMsg(self, @selector(setDisplayedIdentifier:), 0);
    r83 = DYMsg(self, @selector(setDisplayedContent:), 0);
    goto label_0x02f544;

label_0x02f3fc: ;
    r84 = DYMsg(self, @selector(view));
    if (((r84 == 0) & 1)) goto label_0x02f4a0;
    r85 = DYMsg(self, @selector(view));
    r86 = DYMsg(self, @selector(setDisplayedIdentifier:), 0);
    r87 = DYMsg(self, @selector(setDisplayedContent:), 0);
    *&local_0x68 = /* weak */ self;
    r88 = DYMsg(r85, @selector(dismissWithCompletion:), &local_0x38);

label_0x02f4a0: ;
    goto label_0x02f544;
    r89 = DYMsg(0, @selector(identifier));
    r90 = DYMsg(self, @selector(setDisplayedIdentifier:), r89);
    r91 = DYMsg(0, @selector(content));
    r92 = DYMsg(self, @selector(setDisplayedContent:), r91);

label_0x02f4e8: ;
    r93 = DYMsg(self, @selector(view));
    r94 = DYMsg(0, @selector(content));
    r95 = DYMsg(r93, @selector(applyContent:inWindow:animated:), r94, r7, 1);

label_0x02f520: ;
    r96 = DYMsg(self, @selector(view));
    r97 = DYMsg(r7, @selector(bringSubviewToFront:), r96);
    r98 = DYMsg(self, @selector(refreshGeometryAfterPump:), r7);

label_0x02f544: ;
    r99 = DYMsg(self, @selector(queue));
    r100 = DYMsg(r99, @selector(nextDelay));
    if (v8 > 9218868437227405311) goto label_0x02f614;
    *&local_0x68 = /* weak */ self;
    r101 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 0, &local_0x10, v4);
    r102 = DYMsg(self, @selector(setTimer:), r101);
    r103 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r104 = DYMsg(self, @selector(timer));
    r105 = DYMsg(r103, @selector(addTimer:forMode:), r104, DYVal(NSRunLoopCommonModes));
    r106 = DYMsg(self, @selector(setPumping:), 0);
    if (stack_chk_guard != NSRunLoopCommonModes) goto label_0x02f690;
    return;

label_0x02f648: ;
    r107 = DYMsg(self, @selector(observedStyle));
    r108 = DYMsg(r7, @selector(windowScene));
    r109 = DYMsg(r108, @selector(traitCollection));
    r110 = DYMsg(r109, @selector(userInterfaceStyle));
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
    r1 = DYMsg(refreshGeometryAfterPump, @selector(bounds));
    r2 = DYMsg(self, @selector(setObservedBounds:), refreshGeometryAfterPump);
    r3 = DYMsg(refreshGeometryAfterPump, @selector(safeAreaInsets));
    r4 = DYMsg(self, @selector(setObservedInsets:), refreshGeometryAfterPump);
    r5 = DYMsg(refreshGeometryAfterPump, @selector(windowScene));
    r6 = DYMsg(r5, @selector(traitCollection));
    r7 = DYMsg(r6, @selector(userInterfaceStyle));
    r8 = DYMsg(self, @selector(setObservedStyle:), r7);
    return;
}

// [0x02f72c..0x02f87c]
- (void)disconnect {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(timer));
    r2 = DYMsg(r1, @selector(invalidate));
    r3 = DYMsg(self, @selector(setTimer:), 0);
    r4 = DYMsg(self, @selector(view));
    r5 = DYMsg(r4, @selector(setOnInteraction:), 0);
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(setOnAction:), 0);
    r8 = DYMsg(self, @selector(view));
    r9 = DYMsg(r8, @selector(removeFromSuperview));
    r10 = DYMsg(self, @selector(observer));
    r11 = DYMsg(r10, @selector(removeFromSuperview));
    r12 = DYMsg(self, @selector(sessions));
    r13 = DYMsg(r12, @selector(allValues));
    r14 = DYMsg(self, @selector(sessions));
    r15 = DYMsg(r14, @selector(removeAllObjects));
    r16 = DYMsg(objc_getClass("DKPromptQueue"), @selector(new));
    r17 = DYMsg(self, @selector(setQueue:), r16);
    r18 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r18) goto label_0x02f850;

label_0x02f820: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x02f830;
    r19 = DYCallSDK(objc_enumerationMutation, r13);
    r20 = hook_or_fn_0x02f9f8((*DYVal(v8))[0], 4);
    if ((0 + 1) < r18) goto label_0x02f824;
    r21 = DYMsg(r13, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r21) goto label_0x02f820;
    r22 = DYMsg(self, @selector(setView:), 0);
    r23 = DYMsg(self, @selector(setObserver:), 0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x02f878;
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
    r1 = DYMsg(self[0x38], @selector(invalidate));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptScenePresenter")), @selector(dealloc));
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


@end
