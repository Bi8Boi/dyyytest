// ============================================================================
//  DY778RoomHistory.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778RoomHistory : DY778LiveRoomHistoryView
//  Layout    : Binary Class @ 0x8861c8 | Instance Size: 104 bytes
//  Members   : 13 ivars, 14 properties, 37 methods, 2 helper/hook funcs
//  Class Refs: DY778LiveRoomPlayerProbe, DY778LiveRoomRoute, DY778RoomRetirement, IESLiveEnterRoomAisle, NSDictionary, NSMutableArray, NSNotificationCenter, NSProcessInfo
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2fbf74..0x2fc434] // Refs: DY778LiveRoomPlayerProbe, DY778RoomRetirement, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x2fbf74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v30, v8, w1;
    r1 = hook_or_fn_0x2fc434(arg0, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r3 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (!r3) goto label_0x2fc0ec;

label_0x2fbfe8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2fc000;
    r4 = DYCallSDK(objc_enumerationMutation, r1);

label_0x2fc000: ;
    r5 = hook_or_fn_0x2fc58c(v8[0]);
    if (!r5) goto label_0x2fc36c;
    r6 = hook_or_fn_0x2fc630(v8[0], @"exitProcess");
    r7 = DYMsg(objc_getClass("DY778RoomRetirement"), @selector(new));
    r8 = DYMsg(r7, @selector(setProcess:), r6);
    r9 = hook_or_fn_0x2fc698(v8[0], @"exitProcess", r6);
    if (!r9) goto label_0x2fc064;
    goto label_0x2fc078;

label_0x2fc064: ;
    r10 = hook_or_fn_0x2f7764(v8[0]);
    r11 = DYMsg(objc_getClass("DY778LiveRoomPlayerProbe"), @selector(captureForRetirementFromOwner:room:), v8[0], r10);
    r12 = DYMsg(r7, @selector(setPlayer:), r11);
    r13 = DYMsg(r7, @selector(player));
    if (((r13 == 0) & 1)) goto label_0x2fc378;
    r14 = DYMsg(r2, @selector(addObject:), r7);
    if ((0 + 1) < r3) goto label_0x2fbff4;
    r15 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x60, 16);
    if (r15) goto label_0x2fbfe8;
    r16 = DYMsg(r1, @selector(count));
    if (0 >= r16) goto label_0x2fc384;
    r17 = DYMsg(r1, @selector(objectAtIndexedSubscript:), 0);
    r18 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r19 = hook_or_fn_0x2fc630(r17, @"exitProcess", 0, &local_0x60);
    r20 = DYMsg(r18, @selector(process));
    if (!((r19 == r20) & 1)) goto label_0x2fc3e4;
    r21 = hook_or_fn_0x2f751c(r19, @"closed", 0, &local_0x60);
    r22 = DYMsg(r21, @selector(boolValue));
    if ((r22 & 1)) goto label_0x2fc2ac;
    r23 = DYMsg(r18, @selector(player));
    r24 = DYMsg(r18, @selector(player));
    r25 = DYMsg(r24, @selector(roomID));
    r26 = DYMsg(r23, @selector(matchesOwner:room:), r17, r25);
    if (!r26) goto label_0x2fc3e4;
    r27 = DYCallSDK(NSSelectorFromString, @"closeAllRoomWithAllowSmoothLeave:allowPostLiveDidCloseService:preferOptions:callTrace:", @"closed", r17, r25);
    r28 = hook_or_fn_0x2fc754(r19, @"generateCloseAllRoomPreferenceOptionsWithParams:", "@", "@");
    if (!r28) goto label_0x2fc250;
    r29 = DYCallSDK(NSSelectorFromString, @"generateCloseAllRoomPreferenceOptionsWithParams:", @"generateCloseAllRoomPreferenceOptionsWithParams:", "@", "@");
    r30 = DYMsg(r19, r29, 0);
    r31 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r32 = DYCallSDK(objc_opt_isKindOfClass, r30, r31, 0, "@");
    if ((r32 & 1)) goto label_0x2fc250;
    r33 = DYMsg(r19, r27, 0);
    r34 = DYCallSDK(objc_setAssociatedObject, r19, 0x88bbc8, kCFBooleanTrue, 1);
    r35 = DYCallSDK(NSSelectorFromString, @"prepareForClose:reuseFlag:", 0x88bbc8, kCFBooleanTrue, 1);
    r36 = DYMsg(r19, r35, 0);
    r37 = DYCallSDK(objc_setAssociatedObject, r19, 0x88bbc8, 0, 1);
    r38 = DYMsg(r18, @selector(setRequested:), 1);
    r39 = hook_or_fn_0x2fc630(r17, @"roomAisle", 1, 1);
    r40 = hook_or_fn_0x2fc630(r39, @"roomContext", 1, 1);
    r41 = hook_or_fn_0x2fc754(r40, @"setForbidEnter:", "v", "B");
    if (!r41) goto label_0x2fc31c;
    r42 = DYMsg(r40, @selector(setValue:forKey:), kCFBooleanTrue, @"forbidEnter");

label_0x2fc31c: ;
    r43 = hook_or_fn_0x2fc754(r39, @"cancelRoomAisle", "v", "");
    if (!r43) goto label_0x2fc344;
    r44 = DYCallSDK(NSSelectorFromString, @"cancelRoomAisle", @"cancelRoomAisle", "v", "");
    r45 = DYMsg(r39, r44, "v");
    goto label_0x2fc0fc;
    goto label_0x2fc358;

label_0x2fc358: ;
    if (w1 != 1) goto label_0x2fc3d4;
    r46 = DYCallSDK(objc_begin_catch);
    r47 = DYCallSDK(objc_end_catch, r46);
    goto label_0x2fc24c;

label_0x2fc36c: ;
    goto label_0x2fc3fc;

label_0x2fc378: ;
    goto label_0x2fc3f0;

label_0x2fc384: ;
    r48 = hook_or_fn_0x2fc754(@"unmountInnerFeed", "v", "");
    if (!r48) goto label_0x2fc3b4;
    r49 = DYCallSDK(NSSelectorFromString, @"unmountInnerFeed", @"unmountInnerFeed", "v", "");
    r50 = DYMsg(r49, r49, "v");
    goto label_0x2fc3f0;
    if (r49 != 1) goto label_0x2fc430;
    r51 = DYCallSDK(objc_begin_catch, r2, r49, "v", "");
    r52 = DYCallSDK(objc_end_catch, r51, r49, "v", "");
    goto label_0x2fc3f0;

label_0x2fc3d4: ;
    if (w1 != 1) goto label_0x2fc430;
    r53 = DYCallSDK(objc_begin_catch);
    r54 = DYCallSDK(objc_end_catch, r53);
    if (stack_chk_guard != v8) goto label_0x2fc42c;
    return 0;

label_0x2fc42c: ;

label_0x2fc430: ;
    r55 = __Unwind_Resume();

label_0x2fbff4: ;
label_0x2fc078: ;
label_0x2fc0ec: ;
label_0x2fc0fc: ;
label_0x2fc24c: ;
label_0x2fc250: ;
label_0x2fc2ac: ;
label_0x2fc344: ;
label_0x2fc3b4: ;
label_0x2fc3e4: ;
label_0x2fc3f0: ;
label_0x2fc3fc: ;
    return (DYVal)DYVal();
}

// [0x2fc434..0x2fc58c] // Refs: NSMutableArray
DYVal hook_or_fn_0x2fc434(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), arg0);
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if (!arg1) goto label_0x2fc494;
    if (arg1 == arg0) goto label_0x2fc494;
    r3 = DYMsg(r2, @selector(addObject:), arg1);

label_0x2fc494: ;
    r4 = DYMsg(r2, @selector(count));
    if (0 >= r4) goto label_0x2fc568;
    if (0 >= 64) goto label_0x2fc568;
    r5 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    if (r5 == arg0) goto label_0x2fc4e8;
    r6 = hook_or_fn_0x2fc630(r5, @"exitProcess", 0);
    if (!r6) goto label_0x2fc4e8;
    r7 = DYMsg(r1, @selector(addObject:), r5);
    r8 = DYMsg(r5, @selector(childViewControllers));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r9) goto label_0x2fc558;

label_0x2fc510: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2fc520;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x2fc520: ;
    r11 = DYMsg(r2, @selector(containsObject:), v8[0]);
    if ((r11 & 1)) goto label_0x2fc540;
    if (v8[0] == r5) goto label_0x2fc540;
    r12 = DYMsg(r2, @selector(addObject:), v8[0]);
    if ((0 + 1) < r9) goto label_0x2fc514;
    r13 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r13) goto label_0x2fc510;
    goto label_0x2fc49c;
    if (stack_chk_guard != v8) goto label_0x2fc588;
    return r1;

label_0x2fc588: ;

label_0x2fc49c: ;
label_0x2fc4e8: ;
label_0x2fc514: ;
label_0x2fc540: ;
label_0x2fc558: ;
label_0x2fc568: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778RoomHistory

@implementation DY778RoomHistory

// [0x2fb134..0x2fb2d8]
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x30, local_0x58, local_0x8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RoomHistory")), @selector(init));
    if (!r1) goto label_0x2fb29c;
    r2 = DYMsg(r1, @selector(setHidesBottomBarWhenPushed:), 1);
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DY778RoomHistory *)(id)DYVal(r1))->_rooms = r3;
    r4 = hook_or_fn_0x191df0(((DY778RoomHistory *)(id)DYVal(r1))->_rooms, @selector(init), 1);
    ((DY778RoomHistory *)(id)DYVal(r1))->_account = ((r4 == 0) ? DYVal(@"" ) : DYVal(r4));
    ((DY778RoomHistory *)(id)DYVal(r1))->_credentialRevision = g_data_0x88e660;
    *&local_0x58 = /* weak */ r1;
    r5 = DYMsg(r1, @selector(setRetryAction:), &local_0x30);
    r6 = DYMsg(r1, @selector(setBackAction:), &local_0x8);
    r7 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r8 = DYMsg(r7, @selector(addObserver:selector:name:object:), r1, @selector(interrupt), DYVal(UIApplicationWillResignActiveNotification), 0);
    r9 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r10 = DYMsg(r9, @selector(addObserver:selector:name:object:), r1, @selector(invalidate), @"DY778LAWillInvalidateCredentialsNotification", 0);

label_0x2fb29c: ;
    return r1;
    goto label_0x2fb2c8;
    goto label_0x2fb2cc;
    r11 = __Unwind_Resume(r1);

label_0x2fb2c8: ;
label_0x2fb2cc: ;
    return (id)DYVal();
}

// [0x2fb2d8..0x2fb328]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RoomHistory")), @selector(dealloc));
    return;
}

// [0x2fb328..0x2fb424]
- (BOOL)valid {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(invalidated));
    if (!(r1 & 1)) goto label_0x2fb350;
    goto label_0x2fb418;

label_0x2fb350: ;
    r2 = DYMsg(0, @selector(window));
    if (!r2) goto label_0x2fb3f0;
    r3 = DYMsg(0, @selector(navigation));
    r4 = DYMsg(r3, @selector(viewControllers));
    r5 = DYMsg(r4, @selector(containsObject:), 0);
    if (!r5) goto label_0x2fb3f8;
    r6 = DYMsg(0, @selector(account));
    r7 = hook_or_fn_0x191df0(r6, 0);
    r8 = DYMsg(r6, @selector(isEqual:), ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)));
    if (!r8) goto label_0x2fb400;
    r9 = DYMsg(0, @selector(credentialRevision));
    if (r9 != g_data_0x88e660) goto label_0x2fb400;
    r10 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled", ((r7 == 0) ? DYVal(@"" ) : DYVal(r7)));
    goto label_0x2fb404;

label_0x2fb3f0: ;
    goto label_0x2fb414;

label_0x2fb3f8: ;
    goto label_0x2fb40c;

label_0x2fb400: ;

label_0x2fb418: ;
    return 0;

label_0x2fb404: ;
label_0x2fb40c: ;
label_0x2fb414: ;
    return (BOOL)DYVal();
}

// [0x2fb424..0x2fb458]
- (void)interrupt {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(pending));
    r2 = DYMsg(r1, @selector(cancel));
    DYMsg(self, @selector(finishTransitionAnimated:), 0);
    return;
}

// [0x2fb458..0x2fb4b4]
- (void)invalidate {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(setInvalidated:), 1);
    r2 = DYMsg(self, @selector(rooms));
    r3 = DYMsg(r2, @selector(removeAllObjects));
    r4 = DYMsg(self, @selector(setRetryTarget:), 0);
    r5 = DYMsg(self, @selector(pending));
    r6 = DYMsg(r5, @selector(cancel));
    DYMsg(self, @selector(finishTransitionAnimated:), 0);
    return;
}

// [0x2fb4b4..0x2fb54c]
- (void)removeLiveMember {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(navigation));
    r2 = DYMsg(r1, @selector(viewControllers));
    r3 = DYMsg(r2, @selector(indexOfObjectIdenticalTo:), self);
    if (r3 == 9223372036854775807) goto label_0x2fb530;
    r4 = DYMsg(r1, @selector(viewControllers));
    r5 = DYMsg(r4, @selector(subarrayWithRange:), 0);
    r6 = DYMsg(r1, @selector(setViewControllers:animated:), r5, 0);
    r7 = DYMsg(self, @selector(setCurrentOwner:), 0);
    r8 = DYMsg(self, @selector(setCurrentMember:), 0);
    return;

label_0x2fb530: ;
    return;
}

// [0x2fb54c..0x2fb840]
- (id)prepareTarget:(id)prepareTarget {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal w1;
    r1 = DYMsg(self, @selector(pending));
    if (!r1) goto label_0x2fb594;

label_0x2fb57c: ;
    return 0;

label_0x2fb594: ;
    r2 = hook_or_fn_0x2fc908(prepareTarget);
    if (!r2) goto label_0x2fb810;
    r3 = DYMsg(objc_getClass("DY778LiveRoomRoute"), @selector(new));
    r4 = DYMsg(r3, @selector(setHistory:), 0);
    r5 = hook_or_fn_0x2fc908(prepareTarget, 0);
    r6 = DYMsg(r3, @selector(setTarget:), r5);
    r7 = DYMsg(r3, @selector(setSourceExited:), 1);
    r8 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r9 = DYMsg(r8, @selector(systemUptime));
    r10 = DYMsg(r3, @selector(setDeadline:), 1);
    r11 = DYMsg(r3, @selector(setVisibleSince:), 1);
    r12 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveEnterRoomAisle"), @selector(new));
    r13 = DYMsg(r3, @selector(setAisle:), r12);
    r14 = DYMsg(r3, @selector(aisle));
    r15 = hook_or_fn_0x2fc630(r14, @"roomContext", r12);
    if (!r15) goto label_0x2fb818;
    r16 = DYMsg(r14, @selector(setValue:forKey:), 0, @"sourceController");
    r17 = DYMsg(r3, @selector(target));
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), @"room");
    r19 = hook_or_fn_0x2fca6c(r18, @"roomContext", @"room", @"sourceController");
    r20 = DYMsg(r14, @selector(setValue:forKey:), r19, @"roomID");
    r21 = DYMsg(r3, @selector(target));
    r22 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"ownerID");
    r23 = DYMsg(r14, @selector(setValue:forKey:), r22, @"anchorID");
    r24 = DYMsg(r3, @selector(target));
    r25 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"secOwnerID");
    r26 = DYMsg(r14, @selector(setValue:forKey:), r25, @"secAnchorID");
    r27 = DYMsg(r14, @selector(setValue:forKey:), @"live_merge", @"enterFrom");
    r28 = DYMsg(r14, @selector(setValue:forKey:), @"live_cover", @"enterMethod");
    r29 = DYMsg(r15, @selector(setValue:forKey:), kCFBooleanTrue, @"singleRoom");
    r30 = DYMsg(r15, @selector(setValue:forKey:), kCFBooleanTrue, @"forceSingleRoom");
    r31 = DYMsg(r15, @selector(setValue:forKey:), 0x801cf0, @"showVCStyle");
    r32 = DYMsg(r15, @selector(setValue:forKey:), kCFBooleanTrue, @"disableReplace");
    r33 = DYCallSDK(objc_setAssociatedObject, r14, 0x88be87, 0, 1);
    r34 = DYMsg(0, @selector(setPending:), r3);
    r35 = DYMsg(r3, @selector(target));
    r36 = DYMsg(0, @selector(setRetryTarget:), r35);
    r37 = DYMsg(0, @selector(showStatus:loading:canRetry:), @"正在进入直播间…", 1, 0);
    goto label_0x2fb580;

label_0x2fb810: ;
    goto label_0x2fb584;
    goto label_0x2fb57c;
    goto label_0x2fb828;
    goto label_0x2fb828;

label_0x2fb828: ;
    if (w1 != 1) goto label_0x2fb83c;
    r38 = DYCallSDK(objc_begin_catch);
    r39 = DYCallSDK(objc_end_catch, r38);
    goto label_0x2fb57c;

label_0x2fb83c: ;
    r40 = __Unwind_Resume();

label_0x2fb580: ;
label_0x2fb584: ;
label_0x2fb818: ;
    return (id)DYVal();
}

// [0x2fb840..0x2fb9c8]
- (BOOL)closeOwner:(id)closeOwner {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal v0;
    r1 = DYMsg(self, @selector(changing));
    if (!(r1 & 1)) goto label_0x2fb86c;
    goto label_0x2fb8c8;

label_0x2fb86c: ;
    r2 = DYMsg(self, @selector(navigation));
    r3 = hook_or_fn_0x2fc878(closeOwner, r2);
    if (!r3) goto label_0x2fb8c0;
    if (r3 == self) goto label_0x2fb8c0;
    r4 = DYMsg(r2, @selector(topViewController));
    if (r4 == r3) goto label_0x2fb8d8;
    return (r4 == r3);

label_0x2fb8d8: ;
    r5 = DYMsg(r2, @selector(viewControllers));
    r6 = DYMsg(r5, @selector(containsObject:), self);
    if (!r6) goto label_0x2fb9a0;
    r7 = DYMsg(self, @selector(setChanging:), 1);
    r8 = DYMsg(self, @selector(pending));
    r9 = DYMsg(r8, @selector(setUserClosed:), 1);
    r10 = DYMsg(r8, @selector(cancel));
    r11 = DYMsg(closeOwner, @selector(viewIfLoaded));
    r12 = DYMsg(self, @selector(captureTransitionFromView:), r11);
    r13 = hook_or_fn_0x2fbf74(closeOwner, r3, r11);
    r14 = DYMsg(self, @selector(setRetired:), r13);
    r15 = DYMsg(self, @selector(retired));
    if (!r15) goto label_0x2fb9a8;
    r16 = DYMsg(self, @selector(removeLiveMember));
    r17 = DYMsg(self, @selector(setCurrentTarget:), 0);
    r18 = DYMsg(self, @selector(setRetryTarget:), 0);
    r19 = DYMsg(self, @selector(setChanging:), 0);
    r20 = DYMsg(self, @selector(returnPrevious));
    goto label_0x2fb8bc;

label_0x2fb9a0: ;
    goto label_0x2fb8c0;

label_0x2fb9a8: ;
    r21 = DYMsg(v0, @selector(finishTransitionAnimated:), 0);
    r22 = DYMsg(self, @selector(setChanging:), 0);
    r23 = hook_or_fn_0x192488(@"直播间尚未完成退出，请再试一次", 0);
    goto label_0x2fb8bc;

label_0x2fb8bc: ;
label_0x2fb8c0: ;
label_0x2fb8c8: ;
    return (BOOL)DYVal();
}

// [0x2fb9c8..0x2fbbd4]
- (void)returnPrevious {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal v2;
    r1 = DYMsg(self, @selector(changing));
    if (!(r1 & 1)) goto label_0x2fb9ec;
    return;

label_0x2fb9ec: ;
    r2 = DYMsg(self, @selector(currentOwner));
    if (!r2) goto label_0x2fba50;
    r3 = DYMsg(self, @selector(navigation));
    r4 = DYMsg(r3, @selector(topViewController));
    if (r4 == self) goto label_0x2fba50;
    r5 = DYMsg(self, @selector(currentOwner));
    r6 = DYMsg(self, @selector(closeOwner:), r5);
    goto label_0x2fbbc8;

label_0x2fba50: ;
    r7 = DYMsg(self, @selector(pending));
    r8 = DYMsg(r7, @selector(setUserClosed:), 1);
    r9 = DYMsg(r7, @selector(cancel));
    r10 = DYMsg(self, @selector(valid));
    if (!r10) goto label_0x2fbaf4;
    r11 = DYMsg(self, @selector(rooms));
    r12 = DYMsg(r11, @selector(count));
    if (!r12) goto label_0x2fbaf4;
    r13 = DYMsg(self, @selector(rooms));
    r14 = DYMsg(r13, @selector(lastObject));
    r15 = DYMsg(self, @selector(rooms));
    r16 = DYMsg(r15, @selector(removeLastObject));
    r17 = DYMsg(self, @selector(prepareTarget:), r14);
    if (!r17) goto label_0x2fbba4;
    r18 = DYMsg(r17, @selector(check));
    goto label_0x2fbbc0;
    r19 = DYMsg(self, @selector(finishTransitionAnimated:), 0);
    r20 = DYMsg(self, @selector(rooms));
    r21 = DYMsg(r20, @selector(removeAllObjects));
    r22 = DYMsg(self, @selector(setRetryTarget:), 0);
    r23 = DYMsg(self, @selector(navigation));
    r24 = DYMsg(r23, @selector(viewControllers));
    r25 = DYMsg(r24, @selector(indexOfObjectIdenticalTo:), self);
    if (!r25) goto label_0x2fbb90;
    if (r25 == 9223372036854775807) goto label_0x2fbbc4;
    r26 = DYMsg(r23, @selector(viewControllers));
    r27 = DYMsg(r26, @selector(subarrayWithRange:), 0);
    r28 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, r27, 0, r25);
    r29 = DYMsg(r23, @selector(setViewControllers:animated:), r27, r25);
    goto label_0x2fbbc0;

label_0x2fbb90: ;
    r30 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled);
    r31 = DYMsg(r23, @selector(dismissViewControllerAnimated:completion:), v2, 0);
    goto label_0x2fbbc4;
    r32 = DYMsg(r27, @selector(setRetryTarget:), r23);
    r33 = DYMsg(r27, @selector(showStatus:loading:canRetry:), @"暂时无法重新进入直播间，可重试或返回上一房间", 0, 1);

label_0x2fbbc8: ;
    return;

label_0x2fbaf4: ;
label_0x2fbba4: ;
label_0x2fbbc0: ;
label_0x2fbbc4: ;
    return;
}

// [0x2fbbd4..0x2fbd30]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778RoomHistory")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(changing));
    if ((r2 & 1)) goto label_0x2fbc40;
    r3 = DYMsg(self, @selector(pending));
    if (r3) goto label_0x2fbc38;
    r4 = DYMsg(self, @selector(retryTarget));
    if (!r4) goto label_0x2fbc48;

label_0x2fbc38: ;

label_0x2fbc40: ;
    return;

label_0x2fbc48: ;
    r5 = DYMsg(self, @selector(navigation));
    r6 = DYMsg(r5, @selector(topViewController));
    if (r6 != self) goto label_0x2fbc40;
    r7 = DYMsg(self, @selector(currentOwner));
    r8 = DYMsg(self, @selector(currentMember));
    r9 = DYMsg(self, @selector(showPreparedReturnTransition));
    if (!r7) goto label_0x2fbd08;
    r10 = hook_or_fn_0x2fbf74(r7, r8);
    r11 = DYMsg(self, @selector(setRetired:), r10);
    r12 = DYMsg(self, @selector(setCurrentOwner:), 0);
    r13 = DYMsg(self, @selector(setCurrentMember:), 0);
    r14 = DYMsg(self, @selector(setCurrentTarget:), 0);
    r15 = DYMsg(self, @selector(retired));
    if (r15) goto label_0x2fbd20;
    r16 = DYMsg(self, @selector(showStatus:loading:canRetry:), @"上一直播间尚未退出，请返回后重试", 0, 0);
    goto label_0x2fbd28;
    r17 = DYMsg(self, @selector(setCurrentOwner:), 0);
    r18 = DYMsg(self, @selector(setCurrentMember:), 0);
    r19 = DYMsg(self, @selector(setCurrentTarget:), 0);

label_0x2fbd20: ;
    r20 = DYMsg(self, @selector(returnPrevious));
    goto label_0x2fbc3c;

label_0x2fbc3c: ;
label_0x2fbd08: ;
label_0x2fbd28: ;
    return;
}

// [0x2fbd30..0x2fbd4c]
- (id)navigation {
    return self->_navigation;
}

// [0x2fbd4c..0x2fbd5c]
- (void)setNavigation:(id)navigation {
    self->_navigation = navigation;
    return;
}

// [0x2fbd5c..0x2fbd78]
- (id)window {
    return self->_window;
}

// [0x2fbd78..0x2fbd88]
- (void)setWindow:(id)window {
    self->_window = window;
    return;
}

// [0x2fbd88..0x2fbda4]
- (id)currentOwner {
    return self->_currentOwner;
}

// [0x2fbda4..0x2fbdb4]
- (void)setCurrentOwner:(id)currentOwner {
    self->_currentOwner = currentOwner;
    return;
}

// [0x2fbdb4..0x2fbdd0]
- (id)currentMember {
    return self->_currentMember;
}

// [0x2fbdd0..0x2fbde0]
- (void)setCurrentMember:(id)currentMember {
    self->_currentMember = currentMember;
    return;
}

// [0x2fbde0..0x2fbdec]
- (id)account {
    return self->_account;
}

// [0x2fbdec..0x2fbdf8]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x2fbdf8..0x2fbe04]
- (NSUInteger)credentialRevision {
    return self->_credentialRevision;
}

// [0x2fbe04..0x2fbe10]
- (void)setCredentialRevision:(NSUInteger)credentialRevision {
    self->_credentialRevision = credentialRevision;
    return;
}

// [0x2fbe10..0x2fbe1c]
- (id)rooms {
    return self->_rooms;
}

// [0x2fbe1c..0x2fbe48]
- (void)setRooms:(id)rooms {
    self->_rooms = rooms;
    return;
}

// [0x2fbe48..0x2fbe54]
- (id)retired {
    return self->_retired;
}

// [0x2fbe54..0x2fbe80]
- (void)setRetired:(id)retired {
    self->_retired = retired;
    return;
}

// [0x2fbe80..0x2fbe8c]
- (id)currentTarget {
    return self->_currentTarget;
}

// [0x2fbe8c..0x2fbe98]
- (void)setCurrentTarget:(id)currentTarget {
    self->_currentTarget = currentTarget;
    return;
}

// [0x2fbe98..0x2fbea4]
- (id)retryTarget {
    return self->_retryTarget;
}

// [0x2fbea4..0x2fbeb0]
- (void)setRetryTarget:(id)retryTarget {
    self->_retryTarget = retryTarget;
    return;
}

// [0x2fbeb0..0x2fbebc]
- (id)pending {
    return self->_pending;
}

// [0x2fbebc..0x2fbee8]
- (void)setPending:(id)pending {
    self->_pending = pending;
    return;
}

// [0x2fbee8..0x2fbef4]
- (BOOL)changing {
    return self->_changing;
}

// [0x2fbef4..0x2fbf00]
- (void)setChanging:(BOOL)changing {
    self->_changing = changing;
    return;
}

// [0x2fbf00..0x2fbf0c]
- (BOOL)invalidated {
    return self->_invalidated;
}

// [0x2fbf0c..0x2fbf18]
- (void)setInvalidated:(BOOL)invalidated {
    self->_invalidated = invalidated;
    return;
}


@end
