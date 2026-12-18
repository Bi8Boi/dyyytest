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
    r1 = [(id)*(arg0 + 0x28) queue];
    r2 = [(id)r1 identifiers];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x02fc7c;

label_0x02fc70: ;
    return *(arg0 + 0x28);
    r4 = [(id)*(arg0 + 0x28) view];
    if (r4 == arg0[0x20]) goto label_0x02fcb4;
    return *(arg0 + 0x28);
    r5 = [(id)*(arg0 + 0x28) setView:0];
    r6 = [(id)*(arg0 + 0x28) observer];
    r7 = [(id)r6 removeFromSuperview];
    r8 = [(id)*(arg0 + 0x28) setObserver:0];
    goto label_0x02fc70;

label_0x02fc7c: ;
label_0x02fcb4: ;
    return (DYVal)DYVal();
}

// [0x02fcf4..0x02fd18]
DYVal hook_or_fn_0x02fcf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) pump];
    return *(arg0 + 0x20);
}

// [0x02fd18..0x02fd3c]
DYVal hook_or_fn_0x02fd18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) refreshGeometry];
    return *(arg0 + 0x20);
}

// [0x02fd3c..0x02fd68]
DYVal hook_or_fn_0x02fd3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) invoke:arg1];
    return *(arg0 + 0x20);
}

// [0x02fd68..0x02fe04]
DYVal hook_or_fn_0x02fd68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    if (!arg1) goto label_0x02fdd4;
    r1 = [(id)*(arg0 + 0x20) queue];
    r2 = DY_SDK_CALL(CACurrentMediaTime, r1, arg1, arg2, arg3);
    r3 = [(id)r1 setInteracting:1 atTime:arg3];
    r4 = [(id)*(arg0 + 0x20) timer];
    r5 = [(id)r4 invalidate];
    return *(arg0 + 0x20);
    r6 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, 1, arg3);
    return (&local_0x8 + 0x20);

label_0x02fdd4: ;
    return (DYVal)DYVal();
}

// [0x02fe04..0x02fe54]
DYVal hook_or_fn_0x02fe04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)*(arg0 + 0x20) queue];
    r2 = DY_SDK_CALL(CACurrentMediaTime, r1, arg1, arg2, arg3);
    r3 = [(id)r1 setInteracting:0 atTime:arg3];
    r4 = [(id)*(arg0 + 0x20) pump];
    return *(arg0 + 0x20);
}

// [0x030f0c..0x030f50]
DYVal hook_or_fn_0x030f0c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg0 actions];
    r2 = [(id)r1 count];
    return r1;
}

// [0x030f50..0x030f7c]
DYVal hook_or_fn_0x030f50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) lifecycle:arg1];
    return *(arg0 + 0x20);
}

// [0x030fe0..0x031004]
DYVal hook_or_fn_0x030fe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] new];
    g_data_0x88cef8 = r1;
    return g_data_0x88cef8;
}

// [0x031004..0x031174] // Refs: UIView, UIViewController
DYVal hook_or_fn_0x031004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    if (!arg0) goto label_0x0310d8;

label_0x031030: ;
    r1 = [UIView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1);
    if (!(r2 & 1)) goto label_0x03106c;
    r3 = [(id)arg0 window];
    r4 = [(id)r3 windowScene];
    if (r4) goto label_0x031100;

label_0x03106c: ;
    r5 = [UIViewController class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5);
    if (!(r6 & 1)) goto label_0x0310bc;
    r7 = [(id)arg0 viewIfLoaded];
    r8 = [(id)r7 window];
    r9 = [(id)r8 windowScene];
    if (r9) goto label_0x031128;

label_0x0310bc: ;
    r10 = [(id)arg0 nextResponder];
    if (r10) goto label_0x031030;

label_0x0310d8: ;
    r11 = hook_or_fn_0x02fa7c(0);
    r12 = [(id)r11 windowScene];
    goto label_0x031160;

label_0x031100: ;
    r13 = [(id)r11 window];
    r14 = [(id)r13 windowScene];
    goto label_0x03115c;

label_0x031128: ;
    r15 = [(id)r11 viewIfLoaded];
    r16 = [(id)r15 window];
    r17 = [(id)r16 windowScene];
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
    r1 = [super init];
    if (!r1) goto label_0x030064;
    r2 = [NSMapTable weakToStrongObjectsMapTable];
    *(r1 + 0x8) = r2;
    r3 = [NSMutableArray array];
    *(r1 + 0x10) = r3;
    r4 = [NSMutableArray array];
    *(r1 + 0x20) = r4;
    r5 = NSNotificationCenter.defaultCenter;
    *&local_0x80 = /* weak */ r1;
    r6 = [NSArray arrayWithObjects:(v29 - 0xa8) count:7];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0x98 count:16];
    if (!r7) goto label_0x030054;

label_0x02ffcc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x02ffdc;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [NSOperationQueue mainQueue];
    r10 = [(id)r5 addObserverForName:(*v8)[0] object:0 queue:r9 usingBlock:&local_0x18];
    r11 = [r1[0x20] addObject:r10];
    if ((0 + 1) < r7) goto label_0x02ffd0;
    r12 = [(id)r6 countByEnumeratingWithState:&local_0x40 objects:&local_0x98 count:16];
    if (r12) goto label_0x02ffcc;
    if ((*stack_chk_guard) != r1) goto label_0x030088;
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
    r1 = [self[0x8] objectForKey:presenterForScene];
    if (r1) goto label_0x030118;
    r2 = [DKPromptScenePresenter new];
    r3 = [(id)r2 setScene:presenterForScene];
    r4 = [self[0x8] setObject:r2 forKey:presenterForScene];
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
    r1 = [submit closed];
    if ((r1 & 1)) goto label_0x0303f0;
    r2 = [submit sceneWasSpecified];
    if (!r2) goto label_0x030170;
    r3 = [submit scene];
    if (!r3) goto label_0x0301b8;

label_0x030170: ;
    r4 = [submit scene];
    if (r4) goto label_0x0301dc;
    r5 = hook_or_fn_0x02fa7c(r4);
    r6 = [(id)r5 windowScene];
    if (!r6) goto label_0x0301c4;
    goto label_0x0301d0;
    r7 = hook_or_fn_0x02f9f8(submit, 4);
    goto label_0x0303f0;

label_0x0301c4: ;
    if (!*(self + 0x18)) goto label_0x030320;

label_0x0301dc: ;
    r8 = UIApplication.sharedApplication;
    r9 = [(id)r8 connectedScenes];
    r10 = [(id)r9 containsObject:*(self + 0x18)];
    if (!(r10 & 1)) goto label_0x0302f4;
    r11 = [self[0x10] count];
    if (!r11) goto label_0x030280;
    r12 = [self[0x10] copy];
    r13 = [self[0x10] removeAllObjects];
    r14 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r14) goto label_0x030278;

label_0x030240: ;
    if ((*v8) == (*v8)) goto label_0x030250;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r12);
    r16 = [(*v8)[0] setScene:*(self + 0x18)];
    r17 = [self submit:(*v8)[0]];
    if ((0 + 1) < r14) goto label_0x030244;
    r18 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r18) goto label_0x030240;
    r19 = [submit setScene:*(self + 0x18)];
    r20 = [(id)*(self + 0x18) activationState];
    if (r20) goto label_0x030298;
    *(self + 0x18) = /* weak */ *(self + 0x18);
    r21 = [self presenterForScene:*(self + 0x18)];
    r22 = [submit setPresenter:r21];
    r23 = [(id)r21 sessions];
    r24 = [submit identifier];
    r25 = [(id)r23 setObject:submit forKeyedSubscript:r24];
    r26 = [(id)*(self + 0x18) activationState];
    if (!r26) goto label_0x030300;
    goto label_0x030348;
    r27 = hook_or_fn_0x02f9f8(submit, 4, submit, r24);
    goto label_0x0303ec;

label_0x030300: ;
    r28 = UIApplication.sharedApplication;
    r29 = [(id)r28 applicationState];
    if (!r29) goto label_0x03032c;
    goto label_0x030344;

label_0x030320: ;
    r30 = [r21[0x10] addObject:submit];
    goto label_0x0303f0;

label_0x03032c: ;
    r31 = hook_or_fn_0x02fa7c(*(self + 0x18));

label_0x030348: ;
    r32 = [(id)r21 queue];
    r33 = DY_SDK_CALL(CACurrentMediaTime, r32);
    r34 = [(id)r32 setActive:(r31 != 0) atTime:v3];
    r35 = [(id)r21 queue];
    r36 = [submit identifier];
    r37 = [submit finished];
    if (!r37) goto label_0x0303bc;
    r38 = [submit content];
    r39 = hook_or_fn_0x030f0c(r38, (r31 != 0));
    goto label_0x0303c0;

label_0x0303bc: ;

label_0x0303c0: ;
    r40 = DY_SDK_CALL(CACurrentMediaTime);
    r41 = [(id)r35 enqueueIdentifier:r36 resultDuration:v3 atTime:v4];
    if (!r37) goto label_0x0303dc;
    r42 = [(id)r21 pump];
    if ((*stack_chk_guard) != v8) goto label_0x030404;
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
    r1 = [update closed];
    if ((r1 & 1)) goto label_0x030500;
    r2 = [update finished];
    if ((r2 & 1)) goto label_0x030500;
    r3 = [update setContent:content];
    r4 = [update setFinished:finished];
    if (!finished) goto label_0x0304e4;
    r5 = [content cardAction];
    if (r5) goto label_0x03046c;
    r6 = [content setCardActionDismisses:1];
    r7 = [update setCardConsumed:0];
    r8 = [update consumedActions];
    r9 = [(id)r8 removeAllObjects];
    r10 = [update presenter];
    r11 = [(id)r10 queue];
    r12 = [update identifier];
    r13 = hook_or_fn_0x030f0c(content, 0, content);
    r14 = DY_SDK_CALL(CACurrentMediaTime, r13, 0, content);
    r15 = [(id)r11 finishIdentifier:r12 duration:content atTime:finished];

label_0x0304e4: ;
    r16 = [update presenter];
    r17 = [(id)r16 pump];
    return;

label_0x03046c: ;
label_0x030500: ;
    return;
}

// [0x030510..0x0305d0]
- (void)dismiss:(id)dismiss reason:(NSInteger)reason {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [dismiss closed];
    if ((r1 & 1)) goto label_0x0305c4;
    r2 = [dismiss presenter];
    r3 = [(id)r2 sessions];
    r4 = [dismiss identifier];
    r5 = [(id)r3 removeObjectForKey:r4];
    r6 = [(id)r2 queue];
    r7 = [dismiss identifier];
    r8 = DY_SDK_CALL(CACurrentMediaTime, r7, r4, reason);
    r9 = [(id)r6 withdrawIdentifier:r7 atTime:reason];
    r10 = [self[0x10] removeObjectIdenticalTo:dismiss];
    r11 = hook_or_fn_0x02f9f8(dismiss, reason, dismiss, reason);
    r12 = [(id)r2 pump];

label_0x0305c4: ;
    return;
}

// [0x0305d0..0x03067c]
- (void)nudge:(id)nudge {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [nudge presenter];
    r2 = [nudge closed];
    if ((r2 & 1)) goto label_0x03066c;
    r3 = [(id)r1 view];
    r4 = [(id)r3 isHidden];
    if ((r4 & 1)) goto label_0x030668;
    r5 = [(id)r1 displayedIdentifier];
    r6 = [nudge identifier];
    r7 = [(id)r5 isEqual:r6];
    if (!r7) goto label_0x03066c;
    r8 = [(id)r1 view];
    r9 = [(id)r8 nudge];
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
    r1 = dismissOwner.length;
    if (!r1) goto label_0x0307e4;
    r2 = [self[0x10] mutableCopy];
    r3 = [self[0x8] objectEnumerator];
    r4 = [(id)r3 allObjects];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (!r5) goto label_0x030748;

label_0x0306ec: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x0306fc;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x0306fc: ;
    r7 = [v8[0] sessions];
    r8 = [(id)r7 allValues];
    r9 = [(id)r2 addObjectsFromArray:r8];
    if ((0 + 1) < r5) goto label_0x0306f0;
    r10 = [(id)r4 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xe0) count:16];
    if (r10) goto label_0x0306ec;
    r11 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (!r11) goto label_0x0307dc;

label_0x03075c: ;
    if ((*v8) == (*v8)) goto label_0x03076c;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r13 = [(*v8)[0] ownerIdentifier];
    r14 = [(id)r13 isEqual:dismissOwner];
    if (!r14) goto label_0x0307b0;
    if (!scene) goto label_0x0307b8;
    r15 = [(*v8)[0] scene];
    if (r15 == scene) goto label_0x0307bc;
    goto label_0x0307c8;
    goto label_0x0307c8;
    r16 = [self dismiss:(*v8)[0] reason:3];
    if ((0 + 1) < r11) goto label_0x030760;
    r17 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x80 count:16];
    if (r17) goto label_0x03075c;
    if ((*stack_chk_guard) != (*v8)) goto label_0x0307fc;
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
    r1 = [lifecycle object];
    r2 = [UIWindowScene class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, lifecycle);
    if (!(r3 & 1)) goto label_0x03085c;
    r4 = [lifecycle object];
    goto label_0x030860;

label_0x03085c: ;
    r5 = [lifecycle name];
    r6 = [(id)r5 isEqual:(*UISceneDidDisconnectNotification)];
    if (!r6) goto label_0x0308d8;
    if (!0) goto label_0x0308d8;
    r7 = [self[0x8] objectForKey:0];
    r8 = [self[0x8] removeObjectForKey:0];
    r9 = [(id)r7 disconnect];
    if (*(self + 0x18) != 0) goto label_0x030b8c;
    *(self + 0x18) = /* weak */ 0;
    goto label_0x030b8c;

label_0x0308d8: ;
    r10 = [lifecycle name];
    r11 = [(id)r10 isEqual:(*UISceneWillDeactivateNotification)];
    if (!r11) goto label_0x030970;
    if (!0) goto label_0x030970;
    r12 = [self[0x8] objectForKey:0];
    r13 = [(id)r12 queue];
    r14 = DY_SDK_CALL(CACurrentMediaTime, r13, 0);
    r15 = [(id)r13 setActive:0 atTime:v3];
    r16 = [(id)r12 timer];
    r17 = [(id)r16 invalidate];
    r18 = [(id)r12 view];
    r19 = [(id)r18 setHidden:1];
    goto label_0x030a54;

label_0x030970: ;
    r20 = [lifecycle name];
    r21 = [(id)r20 isEqual:(*UIApplicationWillResignActiveNotification)];
    if (!r21) goto label_0x030a5c;
    r22 = [r12[0x8] objectEnumerator];
    r23 = [(id)r22 allObjects];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xd8) count:16];
    if (!r24) goto label_0x030a54;

label_0x0309d4: ;

label_0x0309d8: ;
    if ((*v8) == (*UIApplicationWillResignActiveNotification)) goto label_0x0309e8;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x0309e8: ;
    r26 = [v8[0] queue];
    r27 = DY_SDK_CALL(CACurrentMediaTime, r26);
    r28 = [(id)r26 setActive:0 atTime:v3];
    r29 = [v8[0] timer];
    r30 = [(id)r29 invalidate];
    r31 = [v8[0] view];
    r32 = [(id)r31 setHidden:1];
    if ((0 + 1) < r24) goto label_0x0309d8;
    r33 = [(id)r23 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xd8) count:16];
    if (r33) goto label_0x0309d4;

label_0x030a54: ;
    goto label_0x030b90;
    r34 = [0 activationState];
    if (!r34) goto label_0x030a90;
    r35 = hook_or_fn_0x02fa7c(0);
    r36 = [(id)r35 windowScene];
    if (r36) goto label_0x030a9c;
    goto label_0x030b20;
    if (!0) goto label_0x030b20;

label_0x030a9c: ;
    *(r23 + 0x18) = /* weak */ 0;
    r37 = [r23[0x10] count];
    if (!r37) goto label_0x030b20;
    r38 = [r23[0x10] copy];
    r39 = [r23[0x10] removeAllObjects];
    r40 = [(id)r38 countByEnumeratingWithState:&local_0x40 objects:&local_0x148 count:16];
    if (!r40) goto label_0x030b18;

label_0x030ad8: ;
    if ((*v8) == (*v8)) goto label_0x030ae8;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r38);

label_0x030ae8: ;
    r42 = [v8[0] setScene:0];
    r43 = [(id)r23 submit:v8[0]];
    if ((0 + 1) < r40) goto label_0x030adc;
    r44 = [(id)r38 countByEnumeratingWithState:&local_0x40 objects:&local_0x148 count:16];
    if (r44) goto label_0x030ad8;
    r45 = [r23[0x8] objectEnumerator];
    r46 = [(id)r45 allObjects];
    r47 = [(id)r46 countByEnumeratingWithState:&local_0x0 objects:&local_0xc8 count:16];
    if (!r47) goto label_0x030b88;

label_0x030b58: ;
    if ((*v8) == (*v8)) goto label_0x030b68;
    r48 = DY_SDK_CALL(objc_enumerationMutation, r46);
    r49 = [(*v8)[0] pump];
    if ((0 + 1) < r47) goto label_0x030b5c;
    r50 = [(id)r46 countByEnumeratingWithState:&local_0x0 objects:&local_0xc8 count:16];
    if (r50) goto label_0x030b58;

label_0x030b8c: ;

label_0x030b90: ;
    if ((*stack_chk_guard) != v8) goto label_0x030bb0;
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
    r1 = [self[0x8] objectEnumerator];
    r2 = [(id)r1 allObjects];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r3) goto label_0x030c34;

label_0x030bfc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x030c0c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x030c0c: ;
    r5 = [v8[0] setDisplayedContent:0];
    r6 = [v8[0] pump];
    if ((0 + 1) < r3) goto label_0x030c00;
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r7) goto label_0x030bfc;
    if ((*stack_chk_guard) != v8) goto label_0x030c48;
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
    r1 = [NSMutableArray array];
    r2 = [self[0x8] objectEnumerator];
    r3 = [(id)r2 allObjects];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x30 objects:&local_0xd0 count:16];
    if (!r4) goto label_0x030e4c;

label_0x030cc0: ;

label_0x030cc4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x030cd4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x030cd4: ;
    r6 = [v8[0] scene];
    r7 = [(id)r6 session];
    r8 = [(id)r7 persistentIdentifier];
    r9 = [v8[0] queue];
    r10 = [(id)r9 identifiers];
    r11 = [(id)r10 count];
    r12 = [NSNumber numberWithUnsignedInteger:r11];
    r13 = [v8[0] displayedIdentifier];
    r14 = [v8[0] scene];
    r15 = [(id)r14 activationState];
    r16 = [NSNumber numberWithInt:(r15 == 0)];
    r17 = [NSDictionary dictionaryWithObjects:&local_0xb0 forKeys:&local_0x90 count:4];
    r18 = [(id)r1 addObject:r17];
    if ((0 + 1) < r4) goto label_0x030cc4;
    r19 = [(id)r3 countByEnumeratingWithState:&local_0x30 objects:&local_0xd0 count:16];
    if (r19) goto label_0x030cc0;
    r20 = [self[0x10] count];
    r21 = [NSNumber numberWithUnsignedInteger:r20];
    r22 = [NSDictionary dictionaryWithObjects:&local_0x80 forKeys:&local_0x70 count:2];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x030ee4;
    return r22;

label_0x030ee4: ;

label_0x030e4c: ;
    return (id)DYVal();
}

// [0x030ee8..0x030f0c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x030f7c..0x030fe0]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88cf00 != -1) goto label_0x030fd0;

label_0x030fb8: ;
    return g_data_0x88cef8;

label_0x030fd0: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88cf00, &local_0x8);
    goto label_0x030fb8;
    return (id)DYVal();
}

@end
