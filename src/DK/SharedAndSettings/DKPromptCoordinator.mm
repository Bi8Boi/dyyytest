// ============================================================================
//  DKPromptCoordinator.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKPromptCoordinator : NSObject
//  Layout    : Binary Class @ 0x889288 | Instance Size: 40 bytes
//  Members   : 4 ivars, 0 properties, 12 methods, 10 helper/hook funcs
//  Class Refs: DKPromptScenePresenter, NSArray, NSDictionary, NSMapTable, NSMutableArray, NSNotificationCenter, NSNumber, NSOperationQueue (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x02fc28..0x02fcf4]
DYVal hook_or_fn_0x02fc28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(*(arg0 + 0x28), @selector(queue));
    r2 = DYMsg(r1, @selector(identifiers));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x02fc7c;

label_0x02fc70: ;
    return *(arg0 + 0x28);
    r4 = DYMsg(*(arg0 + 0x28), @selector(view));
    if (r4 == arg0[0x20]) goto label_0x02fcb4;
    return *(arg0 + 0x28);
    r5 = DYMsg(*(arg0 + 0x28), @selector(setView:), 0);
    r6 = DYMsg(*(arg0 + 0x28), @selector(observer));
    r7 = DYMsg(r6, @selector(removeFromSuperview));
    r8 = DYMsg(*(arg0 + 0x28), @selector(setObserver:), 0);
    goto label_0x02fc70;

label_0x02fc7c: ;
label_0x02fcb4: ;
    return (DYVal)DYVal();
}

// [0x02fcf4..0x02fd18]
DYVal hook_or_fn_0x02fcf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(pump));
    return *(arg0 + 0x20);
}

// [0x02fd18..0x02fd3c]
DYVal hook_or_fn_0x02fd18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(refreshGeometry));
    return *(arg0 + 0x20);
}

// [0x02fd3c..0x02fd68]
DYVal hook_or_fn_0x02fd3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(invoke:), arg1);
    return *(arg0 + 0x20);
}

// [0x02fd68..0x02fe04]
DYVal hook_or_fn_0x02fd68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    if (!arg1) goto label_0x02fdd4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(queue));
    r2 = DYCallSDK(CACurrentMediaTime, r1, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(setInteracting:atTime:), 1, arg3);
    r4 = DYMsg(*(arg0 + 0x20), @selector(timer));
    r5 = DYMsg(r4, @selector(invalidate));
    return *(arg0 + 0x20);
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, 1, arg3);
    return (&local_0x8 + 0x20);

label_0x02fdd4: ;
    return (DYVal)DYVal();
}

// [0x02fe04..0x02fe54]
DYVal hook_or_fn_0x02fe04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x20), @selector(queue));
    r2 = DYCallSDK(CACurrentMediaTime, r1, arg1, arg2, arg3);
    r3 = DYMsg(r1, @selector(setInteracting:atTime:), 0, arg3);
    r4 = DYMsg(*(arg0 + 0x20), @selector(pump));
    return *(arg0 + 0x20);
}

// [0x030f0c..0x030f50]
DYVal hook_or_fn_0x030f0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0, @selector(actions));
    r2 = DYMsg(r1, @selector(count));
    return r1;
}

// [0x030f50..0x030f7c]
DYVal hook_or_fn_0x030f50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(lifecycle:), arg1);
    return *(arg0 + 0x20);
}

// [0x030fe0..0x031004]
DYVal hook_or_fn_0x030fe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(arg0[0x20], @selector(new));
    g_data_0x88cef8 = r1;
    return g_data_0x88cef8;
}

// [0x031004..0x031174] // Refs: UIView, UIViewController
DYVal hook_or_fn_0x031004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    if (!arg0) goto label_0x0310d8;

label_0x031030: ;
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1);
    if (!(r2 & 1)) goto label_0x03106c;
    r3 = DYMsg(arg0, @selector(window));
    r4 = DYMsg(r3, @selector(windowScene));
    if (r4) goto label_0x031100;

label_0x03106c: ;
    r5 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, arg0, r5);
    if (!(r6 & 1)) goto label_0x0310bc;
    r7 = DYMsg(arg0, @selector(viewIfLoaded));
    r8 = DYMsg(r7, @selector(window));
    r9 = DYMsg(r8, @selector(windowScene));
    if (r9) goto label_0x031128;

label_0x0310bc: ;
    r10 = DYMsg(arg0, @selector(nextResponder));
    if (r10) goto label_0x031030;

label_0x0310d8: ;
    r11 = hook_or_fn_0x02fa7c(0);
    r12 = DYMsg(r11, @selector(windowScene));
    goto label_0x031160;

label_0x031100: ;
    r13 = DYMsg(r11, @selector(window));
    r14 = DYMsg(r13, @selector(windowScene));
    goto label_0x03115c;

label_0x031128: ;
    r15 = DYMsg(r11, @selector(viewIfLoaded));
    r16 = DYMsg(r15, @selector(window));
    r17 = DYMsg(r16, @selector(windowScene));
    return r17;

label_0x03115c: ;
label_0x031160: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKPromptCoordinator

@implementation DKPromptCoordinator

// [0x02fe54..0x0300c8]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x18, local_0x40, local_0x80, local_0x98;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptCoordinator")), @selector(init));
    if (!r1) goto label_0x030064;
    r2 = DYMsg(objc_getClass("NSMapTable"), @selector(weakToStrongObjectsMapTable));
    *(r1 + 0x8) = r2;
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x10) = r3;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(r1 + 0x20) = r4;
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    *&local_0x80 = /* weak */ r1;
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 7);
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x98, 16);
    if (!r7) goto label_0x030054;

label_0x02ffcc: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x02ffdc;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r10 = DYMsg(r5, @selector(addObserverForName:object:queue:usingBlock:), (*DYVal(v8))[0], 0, r9, &local_0x18);
    r11 = DYMsg(r1[0x20], @selector(addObject:), r10);
    if ((0 + 1) < r7) goto label_0x02ffd0;
    r12 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x98, 16);
    if (r12) goto label_0x02ffcc;
    if (stack_chk_guard != r1) goto label_0x030088;
    return r1;

label_0x030088: ;
    goto label_0x0300b4;
    goto label_0x0300b4;
    goto label_0x0300b4;
    goto label_0x0300b4;
    goto label_0x0300b8;
    goto label_0x0300b8;

label_0x0300b4: ;
    goto label_0x0300c4;
    r13 = __Unwind_Resume(&local_0x80);

label_0x02ffd0: ;
label_0x02ffdc: ;
label_0x030054: ;
label_0x030064: ;
label_0x0300b8: ;
label_0x0300c4: ;
    return (id)DYVal();
}

// [0x0300c8..0x030128]
- (id)presenterForScene:(id)presenterForScene {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self[0x8], @selector(objectForKey:), presenterForScene);
    if (r1) goto label_0x030118;
    r2 = DYMsg(objc_getClass("DKPromptScenePresenter"), @selector(new));
    r3 = DYMsg(r2, @selector(setScene:), presenterForScene);
    r4 = DYMsg(self[0x8], @selector(setObject:forKey:), r2, presenterForScene);
    return r2;

label_0x030118: ;
    return (id)DYVal();
}

// [0x030128..0x030408]
- (void)submit:(id)submit {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v3, v4, v8;
    r1 = DYMsg(submit, @selector(closed));
    if ((r1 & 1)) goto label_0x0303f0;
    r2 = DYMsg(submit, @selector(sceneWasSpecified));
    if (!r2) goto label_0x030170;
    r3 = DYMsg(submit, @selector(scene));
    if (!r3) goto label_0x0301b8;

label_0x030170: ;
    r4 = DYMsg(submit, @selector(scene));
    if (r4) goto label_0x0301dc;
    r5 = hook_or_fn_0x02fa7c(r4);
    r6 = DYMsg(r5, @selector(windowScene));
    if (!r6) goto label_0x0301c4;
    goto label_0x0301d0;
    r7 = hook_or_fn_0x02f9f8(submit, 4);
    goto label_0x0303f0;

label_0x0301c4: ;
    if (!*(self + 0x18)) goto label_0x030320;

label_0x0301dc: ;
    r8 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r9 = DYMsg(r8, @selector(connectedScenes));
    r10 = DYMsg(r9, @selector(containsObject:), *(self + 0x18));
    if (!(r10 & 1)) goto label_0x0302f4;
    r11 = DYMsg(self[0x10], @selector(count));
    if (!r11) goto label_0x030280;
    r12 = DYMsg(self[0x10], @selector(copy));
    r13 = DYMsg(self[0x10], @selector(removeAllObjects));
    r14 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r14) goto label_0x030278;

label_0x030240: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x030250;
    r15 = DYCallSDK(objc_enumerationMutation, r12);
    r16 = DYMsg((*DYVal(v8))[0], @selector(setScene:), *(self + 0x18));
    r17 = DYMsg(self, @selector(submit:), (*DYVal(v8))[0]);
    if ((0 + 1) < r14) goto label_0x030244;
    r18 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r18) goto label_0x030240;
    r19 = DYMsg(submit, @selector(setScene:), *(self + 0x18));
    r20 = DYMsg(*(self + 0x18), @selector(activationState));
    if (r20) goto label_0x030298;
    *(self + 0x18) = /* weak */ *(self + 0x18);
    r21 = DYMsg(self, @selector(presenterForScene:), *(self + 0x18));
    r22 = DYMsg(submit, @selector(setPresenter:), r21);
    r23 = DYMsg(r21, @selector(sessions));
    r24 = DYMsg(submit, @selector(identifier));
    r25 = DYMsg(r23, @selector(setObject:forKeyedSubscript:), submit, r24);
    r26 = DYMsg(*(self + 0x18), @selector(activationState));
    if (!r26) goto label_0x030300;
    goto label_0x030348;
    r27 = hook_or_fn_0x02f9f8(submit, 4, submit, r24);
    goto label_0x0303ec;

label_0x030300: ;
    r28 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r29 = DYMsg(r28, @selector(applicationState));
    if (!r29) goto label_0x03032c;
    goto label_0x030344;

label_0x030320: ;
    r30 = DYMsg(r21[0x10], @selector(addObject:), submit);
    goto label_0x0303f0;

label_0x03032c: ;
    r31 = hook_or_fn_0x02fa7c(*(self + 0x18));

label_0x030348: ;
    r32 = DYMsg(r21, @selector(queue));
    r33 = DYCallSDK(CACurrentMediaTime, r32);
    r34 = DYMsg(r32, @selector(setActive:atTime:), (r31 != 0), v3);
    r35 = DYMsg(r21, @selector(queue));
    r36 = DYMsg(submit, @selector(identifier));
    r37 = DYMsg(submit, @selector(finished));
    if (!r37) goto label_0x0303bc;
    r38 = DYMsg(submit, @selector(content));
    r39 = hook_or_fn_0x030f0c(r38, (r31 != 0));
    goto label_0x0303c0;

label_0x0303bc: ;

label_0x0303c0: ;
    r40 = DYCallSDK(CACurrentMediaTime);
    r41 = DYMsg(r35, @selector(enqueueIdentifier:resultDuration:atTime:), r36, v3, v4);
    if (!r37) goto label_0x0303dc;
    r42 = DYMsg(r21, @selector(pump));
    if (stack_chk_guard != v8) goto label_0x030404;
    return;

label_0x030404: ;

label_0x0301b8: ;
label_0x0301d0: ;
label_0x030244: ;
label_0x030250: ;
label_0x030278: ;
label_0x030280: ;
label_0x030298: ;
label_0x0302f4: ;
label_0x030344: ;
label_0x0303dc: ;
label_0x0303ec: ;
label_0x0303f0: ;
    return;
}

// [0x030408..0x030510]
- (void)update:(id)update content:(id)content finished:(BOOL)finished {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(update, @selector(closed));
    if ((r1 & 1)) goto label_0x030500;
    r2 = DYMsg(update, @selector(finished));
    if ((r2 & 1)) goto label_0x030500;
    r3 = DYMsg(update, @selector(setContent:), content);
    r4 = DYMsg(update, @selector(setFinished:), finished);
    if (!finished) goto label_0x0304e4;
    r5 = DYMsg(content, @selector(cardAction));
    if (r5) goto label_0x03046c;
    r6 = DYMsg(content, @selector(setCardActionDismisses:), 1);
    r7 = DYMsg(update, @selector(setCardConsumed:), 0);
    r8 = DYMsg(update, @selector(consumedActions));
    r9 = DYMsg(r8, @selector(removeAllObjects));
    r10 = DYMsg(update, @selector(presenter));
    r11 = DYMsg(r10, @selector(queue));
    r12 = DYMsg(update, @selector(identifier));
    r13 = hook_or_fn_0x030f0c(content, 0, content);
    r14 = DYCallSDK(CACurrentMediaTime, r13, 0, content);
    r15 = DYMsg(r11, @selector(finishIdentifier:duration:atTime:), r12, content, finished);

label_0x0304e4: ;
    r16 = DYMsg(update, @selector(presenter));
    r17 = DYMsg(r16, @selector(pump));
    return;

label_0x03046c: ;
label_0x030500: ;
    return;
}

// [0x030510..0x0305d0]
- (void)dismiss:(id)dismiss reason:(NSInteger)reason {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(dismiss, @selector(closed));
    if ((r1 & 1)) goto label_0x0305c4;
    r2 = DYMsg(dismiss, @selector(presenter));
    r3 = DYMsg(r2, @selector(sessions));
    r4 = DYMsg(dismiss, @selector(identifier));
    r5 = DYMsg(r3, @selector(removeObjectForKey:), r4);
    r6 = DYMsg(r2, @selector(queue));
    r7 = DYMsg(dismiss, @selector(identifier));
    r8 = DYCallSDK(CACurrentMediaTime, r7, r4, reason);
    r9 = DYMsg(r6, @selector(withdrawIdentifier:atTime:), r7, reason);
    r10 = DYMsg(self[0x10], @selector(removeObjectIdenticalTo:), dismiss);
    r11 = hook_or_fn_0x02f9f8(dismiss, reason, dismiss, reason);
    r12 = DYMsg(r2, @selector(pump));

label_0x0305c4: ;
    return;
}

// [0x0305d0..0x03067c]
- (void)nudge:(id)nudge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(nudge, @selector(presenter));
    r2 = DYMsg(nudge, @selector(closed));
    if ((r2 & 1)) goto label_0x03066c;
    r3 = DYMsg(r1, @selector(view));
    r4 = DYMsg(r3, @selector(isHidden));
    if ((r4 & 1)) goto label_0x030668;
    r5 = DYMsg(r1, @selector(displayedIdentifier));
    r6 = DYMsg(nudge, @selector(identifier));
    r7 = DYMsg(r5, @selector(isEqual:), r6);
    if (!r7) goto label_0x03066c;
    r8 = DYMsg(r1, @selector(view));
    r9 = DYMsg(r8, @selector(nudge));
    return;

label_0x030668: ;
label_0x03066c: ;
    return;
}

// [0x03067c..0x030800]
- (void)dismissOwner:(id)dismissOwner scene:(id)scene {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(dismissOwner, @selector(length));
    if (!r1) goto label_0x0307e4;
    r2 = DYMsg(self[0x10], @selector(mutableCopy));
    r3 = DYMsg(self[0x8], @selector(objectEnumerator));
    r4 = DYMsg(r3, @selector(allObjects));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r5) goto label_0x030748;

label_0x0306ec: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x0306fc;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x0306fc: ;
    r7 = DYMsg(v8[0], @selector(sessions));
    r8 = DYMsg(r7, @selector(allValues));
    r9 = DYMsg(r2, @selector(addObjectsFromArray:), r8);
    if ((0 + 1) < r5) goto label_0x0306f0;
    r10 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r10) goto label_0x0306ec;
    r11 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r11) goto label_0x0307dc;

label_0x03075c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x03076c;
    r12 = DYCallSDK(objc_enumerationMutation, r2);
    r13 = DYMsg((*DYVal(v8))[0], @selector(ownerIdentifier));
    r14 = DYMsg(r13, @selector(isEqual:), dismissOwner);
    if (!r14) goto label_0x0307b0;
    if (!scene) goto label_0x0307b8;
    r15 = DYMsg((*DYVal(v8))[0], @selector(scene));
    if (r15 == scene) goto label_0x0307bc;
    goto label_0x0307c8;
    goto label_0x0307c8;
    r16 = DYMsg(self, @selector(dismiss:reason:), (*DYVal(v8))[0], 3);
    if ((0 + 1) < r11) goto label_0x030760;
    r17 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r17) goto label_0x03075c;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x0307fc;
    return;

label_0x0307fc: ;

label_0x0306f0: ;
label_0x030748: ;
label_0x030760: ;
label_0x03076c: ;
label_0x0307b0: ;
label_0x0307b8: ;
label_0x0307bc: ;
label_0x0307c8: ;
label_0x0307dc: ;
label_0x0307e4: ;
    return;
}

// [0x030800..0x030bb4]
- (void)lifecycle:(id)lifecycle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x0, local_0x148, local_0x40, local_0x80, local_0xc8;
    DYVal stack_chk_guard, v29, v3, v8;
    r1 = DYMsg(lifecycle, @selector(object));
    r2 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, lifecycle);
    if (!(r3 & 1)) goto label_0x03085c;
    r4 = DYMsg(lifecycle, @selector(object));
    goto label_0x030860;

label_0x03085c: ;
    r5 = DYMsg(lifecycle, @selector(name));
    r6 = DYMsg(r5, @selector(isEqual:), DYVal(UISceneDidDisconnectNotification));
    if (!r6) goto label_0x0308d8;
    if (!0) goto label_0x0308d8;
    r7 = DYMsg(self[0x8], @selector(objectForKey:), 0);
    r8 = DYMsg(self[0x8], @selector(removeObjectForKey:), 0);
    r9 = DYMsg(r7, @selector(disconnect));
    if (*(self + 0x18) != 0) goto label_0x030b8c;
    *(self + 0x18) = /* weak */ 0;
    goto label_0x030b8c;

label_0x0308d8: ;
    r10 = DYMsg(lifecycle, @selector(name));
    r11 = DYMsg(r10, @selector(isEqual:), DYVal(UISceneWillDeactivateNotification));
    if (!r11) goto label_0x030970;
    if (!0) goto label_0x030970;
    r12 = DYMsg(self[0x8], @selector(objectForKey:), 0);
    r13 = DYMsg(r12, @selector(queue));
    r14 = DYCallSDK(CACurrentMediaTime, r13, 0);
    r15 = DYMsg(r13, @selector(setActive:atTime:), 0, v3);
    r16 = DYMsg(r12, @selector(timer));
    r17 = DYMsg(r16, @selector(invalidate));
    r18 = DYMsg(r12, @selector(view));
    r19 = DYMsg(r18, @selector(setHidden:), 1);
    goto label_0x030a54;

label_0x030970: ;
    r20 = DYMsg(lifecycle, @selector(name));
    r21 = DYMsg(r20, @selector(isEqual:), DYVal(UIApplicationWillResignActiveNotification));
    if (!r21) goto label_0x030a5c;
    r22 = DYMsg(r12[0x8], @selector(objectEnumerator));
    r23 = DYMsg(r22, @selector(allObjects));
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xd8), 16);
    if (!r24) goto label_0x030a54;

label_0x0309d4: ;

label_0x0309d8: ;
    if ((*DYVal(v8)) == DYVal(UIApplicationWillResignActiveNotification)) goto label_0x0309e8;
    r25 = DYCallSDK(objc_enumerationMutation, r23);

label_0x0309e8: ;
    r26 = DYMsg(v8[0], @selector(queue));
    r27 = DYCallSDK(CACurrentMediaTime, r26);
    r28 = DYMsg(r26, @selector(setActive:atTime:), 0, v3);
    r29 = DYMsg(v8[0], @selector(timer));
    r30 = DYMsg(r29, @selector(invalidate));
    r31 = DYMsg(v8[0], @selector(view));
    r32 = DYMsg(r31, @selector(setHidden:), 1);
    if ((0 + 1) < r24) goto label_0x0309d8;
    r33 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, (v29 - 0xd8), 16);
    if (r33) goto label_0x0309d4;

label_0x030a54: ;
    goto label_0x030b90;
    r34 = DYMsg(0, @selector(activationState));
    if (!r34) goto label_0x030a90;
    r35 = hook_or_fn_0x02fa7c(0);
    r36 = DYMsg(r35, @selector(windowScene));
    if (r36) goto label_0x030a9c;
    goto label_0x030b20;
    if (!0) goto label_0x030b20;

label_0x030a9c: ;
    *(r23 + 0x18) = /* weak */ 0;
    r37 = DYMsg(r23[0x10], @selector(count));
    if (!r37) goto label_0x030b20;
    r38 = DYMsg(r23[0x10], @selector(copy));
    r39 = DYMsg(r23[0x10], @selector(removeAllObjects));
    r40 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (!r40) goto label_0x030b18;

label_0x030ad8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x030ae8;
    r41 = DYCallSDK(objc_enumerationMutation, r38);

label_0x030ae8: ;
    r42 = DYMsg(v8[0], @selector(setScene:), 0);
    r43 = DYMsg(r23, @selector(submit:), v8[0]);
    if ((0 + 1) < r40) goto label_0x030adc;
    r44 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x148, 16);
    if (r44) goto label_0x030ad8;
    r45 = DYMsg(r23[0x8], @selector(objectEnumerator));
    r46 = DYMsg(r45, @selector(allObjects));
    r47 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (!r47) goto label_0x030b88;

label_0x030b58: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x030b68;
    r48 = DYCallSDK(objc_enumerationMutation, r46);
    r49 = DYMsg((*DYVal(v8))[0], @selector(pump));
    if ((0 + 1) < r47) goto label_0x030b5c;
    r50 = DYMsg(r46, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0xc8, 16);
    if (r50) goto label_0x030b58;

label_0x030b8c: ;

label_0x030b90: ;
    if (stack_chk_guard != v8) goto label_0x030bb0;
    return;

label_0x030bb0: ;

label_0x030860: ;
label_0x030a5c: ;
label_0x030a90: ;
label_0x030adc: ;
label_0x030b18: ;
label_0x030b20: ;
label_0x030b5c: ;
label_0x030b68: ;
label_0x030b88: ;
    return;
}

// [0x030bb4..0x030c4c]
- (void)refreshAppearance {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self[0x8], @selector(objectEnumerator));
    r2 = DYMsg(r1, @selector(allObjects));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x030c34;

label_0x030bfc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x030c0c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x030c0c: ;
    r5 = DYMsg(v8[0], @selector(setDisplayedContent:), 0);
    r6 = DYMsg(v8[0], @selector(pump));
    if ((0 + 1) < r3) goto label_0x030c00;
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x030bfc;
    if (stack_chk_guard != v8) goto label_0x030c48;
    return;

label_0x030c48: ;

label_0x030c00: ;
label_0x030c34: ;
    return;
}

// [0x030c4c..0x030ee8]
- (id)diagnostics {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x30, local_0x70, local_0x80, local_0x90, local_0xb0, local_0xd0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(self[0x8], @selector(objectEnumerator));
    r3 = DYMsg(r2, @selector(allObjects));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xd0, 16);
    if (!r4) goto label_0x030e4c;

label_0x030cc0: ;

label_0x030cc4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x030cd4;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x030cd4: ;
    r6 = DYMsg(v8[0], @selector(scene));
    r7 = DYMsg(r6, @selector(session));
    r8 = DYMsg(r7, @selector(persistentIdentifier));
    r9 = DYMsg(v8[0], @selector(queue));
    r10 = DYMsg(r9, @selector(identifiers));
    r11 = DYMsg(r10, @selector(count));
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r11);
    r13 = DYMsg(v8[0], @selector(displayedIdentifier));
    r14 = DYMsg(v8[0], @selector(scene));
    r15 = DYMsg(r14, @selector(activationState));
    r16 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r15 == 0));
    r17 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xb0, &local_0x90, 4);
    r18 = DYMsg(r1, @selector(addObject:), r17);
    if ((0 + 1) < r4) goto label_0x030cc4;
    r19 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xd0, 16);
    if (r19) goto label_0x030cc0;
    r20 = DYMsg(self[0x10], @selector(count));
    r21 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), r20);
    r22 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x80, &local_0x70, 2);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x030ee4;
    return r22;

label_0x030ee4: ;

label_0x030e4c: ;
    return (id)DYVal();
}


// [0x030f7c..0x030fe0]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88cf00 != -1) goto label_0x030fd0;

label_0x030fb8: ;
    return g_data_0x88cef8;

label_0x030fd0: ;
    r1 = DYCallSDK(dispatch_once, 0x88cf00, &local_0x8);
    goto label_0x030fb8;
    return (id)DYVal();
}

@end
