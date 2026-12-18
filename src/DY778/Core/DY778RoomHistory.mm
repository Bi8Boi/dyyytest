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
    r2 = [NSMutableArray array];
    r3 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r3) goto label_0x2fc0ec;

label_0x2fbfe8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2fc000;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x2fc000: ;
    r5 = hook_or_fn_0x2fc58c(v8[0]);
    if (!r5) goto label_0x2fc36c;
    r6 = hook_or_fn_0x2fc630(v8[0], @"exitProcess");
    r7 = [DY778RoomRetirement new];
    r8 = [(id)r7 setProcess:r6];
    r9 = hook_or_fn_0x2fc698(v8[0], @"exitProcess", r6);
    if (!r9) goto label_0x2fc064;
    goto label_0x2fc078;

label_0x2fc064: ;
    r10 = hook_or_fn_0x2f7764(v8[0]);
    r11 = [DY778LiveRoomPlayerProbe captureForRetirementFromOwner:v8[0] room:r10];
    r12 = [(id)r7 setPlayer:r11];
    r13 = [(id)r7 player];
    if (((r13 == 0) & 1)) goto label_0x2fc378;
    r14 = [(id)r2 addObject:r7];
    if ((0 + 1) < r3) goto label_0x2fbff4;
    r15 = [(id)r1 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r15) goto label_0x2fbfe8;
    r16 = [(id)r1 count];
    if (0 >= r16) goto label_0x2fc384;
    r17 = [(id)r1 objectAtIndexedSubscript:0];
    r18 = [(id)r2 objectAtIndexedSubscript:0];
    r19 = hook_or_fn_0x2fc630(r17, @"exitProcess", 0, &local_0x60);
    r20 = [(id)r18 process];
    if (!((r19 == r20) & 1)) goto label_0x2fc3e4;
    r21 = hook_or_fn_0x2f751c(r19, @"closed", 0, &local_0x60);
    r22 = [(id)r21 boolValue];
    if ((r22 & 1)) goto label_0x2fc2ac;
    r23 = [(id)r18 player];
    r24 = [(id)r18 player];
    r25 = [(id)r24 roomID];
    r26 = [(id)r23 matchesOwner:r17 room:r25];
    if (!r26) goto label_0x2fc3e4;
    r27 = DY_SDK_CALL(NSSelectorFromString, @"closeAllRoomWithAllowSmoothLeave:allowPostLiveDidCloseService:preferOptions:callTrace:", @"closed", r17, r25);
    r28 = hook_or_fn_0x2fc754(r19, @"generateCloseAllRoomPreferenceOptionsWithParams:", "@", "@");
    if (!r28) goto label_0x2fc250;
    r29 = DY_SDK_CALL(NSSelectorFromString, @"generateCloseAllRoomPreferenceOptionsWithParams:", @"generateCloseAllRoomPreferenceOptionsWithParams:", "@", "@");
    r30 = objc_msgSend(r19, r29, 0);
    r31 = [NSDictionary class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r30, r31, 0, "@");
    if ((r32 & 1)) goto label_0x2fc250;
    r33 = objc_msgSend(r19, r27, 0);
    r34 = DY_SDK_CALL(objc_setAssociatedObject, r19, 0x88bbc8, kCFBooleanTrue, 1);
    r35 = DY_SDK_CALL(NSSelectorFromString, @"prepareForClose:reuseFlag:", 0x88bbc8, kCFBooleanTrue, 1);
    r36 = objc_msgSend(r19, r35, 0);
    r37 = DY_SDK_CALL(objc_setAssociatedObject, r19, 0x88bbc8, 0, 1);
    r38 = [(id)r18 setRequested:1];
    r39 = hook_or_fn_0x2fc630(r17, @"roomAisle", 1, 1);
    r40 = hook_or_fn_0x2fc630(r39, @"roomContext", 1, 1);
    r41 = hook_or_fn_0x2fc754(r40, @"setForbidEnter:", "v", "B");
    if (!r41) goto label_0x2fc31c;
    r42 = [(id)r40 setValue:kCFBooleanTrue forKey:@"forbidEnter"];

label_0x2fc31c: ;
    r43 = hook_or_fn_0x2fc754(r39, @"cancelRoomAisle", "v", "");
    if (!r43) goto label_0x2fc344;
    r44 = DY_SDK_CALL(NSSelectorFromString, @"cancelRoomAisle", @"cancelRoomAisle", "v", "");
    r45 = objc_msgSend(r39, r44, "v");
    goto label_0x2fc0fc;
    goto label_0x2fc358;

label_0x2fc358: ;
    if (w1 != 1) goto label_0x2fc3d4;
    r46 = DY_SDK_CALL(objc_begin_catch);
    r47 = DY_SDK_CALL(objc_end_catch, r46);
    goto label_0x2fc24c;

label_0x2fc36c: ;
    goto label_0x2fc3fc;

label_0x2fc378: ;
    goto label_0x2fc3f0;

label_0x2fc384: ;
    r48 = hook_or_fn_0x2fc754(@"unmountInnerFeed", "v", "");
    if (!r48) goto label_0x2fc3b4;
    r49 = DY_SDK_CALL(NSSelectorFromString, @"unmountInnerFeed", @"unmountInnerFeed", "v", "");
    r50 = objc_msgSend(r49, r49, "v");
    goto label_0x2fc3f0;
    if (r49 != 1) goto label_0x2fc430;
    r51 = DY_SDK_CALL(objc_begin_catch, r2, r49, "v", "");
    r52 = DY_SDK_CALL(objc_end_catch, r51, r49, "v", "");
    goto label_0x2fc3f0;

label_0x2fc3d4: ;
    if (w1 != 1) goto label_0x2fc430;
    r53 = DY_SDK_CALL(objc_begin_catch);
    r54 = DY_SDK_CALL(objc_end_catch, r53);
    if ((*stack_chk_guard) != v8) goto label_0x2fc42c;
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
    r1 = [NSMutableArray arrayWithObject:arg0];
    r2 = [NSMutableArray array];
    if (!arg1) goto label_0x2fc494;
    if (arg1 == arg0) goto label_0x2fc494;
    r3 = [(id)r2 addObject:arg1];

label_0x2fc494: ;
    r4 = [(id)r2 count];
    if (0 >= r4) goto label_0x2fc568;
    if (0 >= 64) goto label_0x2fc568;
    r5 = [(id)r2 objectAtIndexedSubscript:0];
    if (r5 == arg0) goto label_0x2fc4e8;
    r6 = hook_or_fn_0x2fc630(r5, @"exitProcess", 0);
    if (!r6) goto label_0x2fc4e8;
    r7 = [(id)r1 addObject:r5];
    r8 = [(id)r5 childViewControllers];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r9) goto label_0x2fc558;

label_0x2fc510: ;
    if ((*v8) == (*v8)) goto label_0x2fc520;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x2fc520: ;
    r11 = [(id)r2 containsObject:v8[0]];
    if ((r11 & 1)) goto label_0x2fc540;
    if (v8[0] == r5) goto label_0x2fc540;
    r12 = [(id)r2 addObject:v8[0]];
    if ((0 + 1) < r9) goto label_0x2fc514;
    r13 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r13) goto label_0x2fc510;
    goto label_0x2fc49c;
    if ((*stack_chk_guard) != v8) goto label_0x2fc588;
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
    r1 = [super init];
    if (!r1) goto label_0x2fb29c;
    r2 = [(id)r1 setHidesBottomBarWhenPushed:1];
    r3 = [NSMutableArray array];
    r1->_rooms = r3;
    r4 = hook_or_fn_0x191df0(r1->_rooms, @selector(init), 1);
    r1->_account = ((r4 == 0) ? @"" : r4);
    r1->_credentialRevision = g_data_0x88e660;
    *&local_0x58 = /* weak */ r1;
    r5 = [(id)r1 setRetryAction:&local_0x30];
    r6 = [(id)r1 setBackAction:&local_0x8];
    r7 = NSNotificationCenter.defaultCenter;
    r8 = [(id)r7 addObserver:r1 selector:@selector(interrupt) name:(*UIApplicationWillResignActiveNotification) object:0];
    r9 = NSNotificationCenter.defaultCenter;
    r10 = [(id)r9 addObserver:r1 selector:@selector(invalidate) name:@"DY778LAWillInvalidateCredentialsNotification" object:0];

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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x2fb328..0x2fb424]
- (BOOL)valid {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self invalidated];
    if (!(r1 & 1)) goto label_0x2fb350;
    goto label_0x2fb418;

label_0x2fb350: ;
    r2 = [0 window];
    if (!r2) goto label_0x2fb3f0;
    r3 = [0 navigation];
    r4 = [(id)r3 viewControllers];
    r5 = [(id)r4 containsObject:0];
    if (!r5) goto label_0x2fb3f8;
    r6 = [0 account];
    r7 = hook_or_fn_0x191df0(r6, 0);
    r8 = [(id)r6 isEqual:((r7 == 0) ? @"" : r7)];
    if (!r8) goto label_0x2fb400;
    r9 = [0 credentialRevision];
    if (r9 != g_data_0x88e660) goto label_0x2fb400;
    r10 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled", ((r7 == 0) ? @"" : r7));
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
    r1 = [self pending];
    r2 = [(id)r1 cancel];
    [self finishTransitionAnimated:0];
    return;
}

// [0x2fb458..0x2fb4b4]
- (void)invalidate {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self setInvalidated:1];
    r2 = [self rooms];
    r3 = [(id)r2 removeAllObjects];
    r4 = [self setRetryTarget:0];
    r5 = [self pending];
    r6 = [(id)r5 cancel];
    [self finishTransitionAnimated:0];
    return;
}

// [0x2fb4b4..0x2fb54c]
- (void)removeLiveMember {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self navigation];
    r2 = [(id)r1 viewControllers];
    r3 = [(id)r2 indexOfObjectIdenticalTo:self];
    if (r3 == 9223372036854775807) goto label_0x2fb530;
    r4 = [(id)r1 viewControllers];
    r5 = [(id)r4 subarrayWithRange:0];
    r6 = [(id)r1 setViewControllers:r5 animated:0];
    r7 = [self setCurrentOwner:0];
    r8 = [self setCurrentMember:0];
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
    r1 = [self pending];
    if (!r1) goto label_0x2fb594;

label_0x2fb57c: ;
    return 0;

label_0x2fb594: ;
    r2 = hook_or_fn_0x2fc908(prepareTarget);
    if (!r2) goto label_0x2fb810;
    r3 = [DY778LiveRoomRoute new];
    r4 = [(id)r3 setHistory:0];
    r5 = hook_or_fn_0x2fc908(prepareTarget, 0);
    r6 = [(id)r3 setTarget:r5];
    r7 = [(id)r3 setSourceExited:1];
    r8 = [NSProcessInfo processInfo];
    r9 = [(id)r8 systemUptime];
    r10 = [(id)r3 setDeadline:1];
    r11 = [(id)r3 setVisibleSince:1];
    r12 = [DY_SDK_CALL(NSClassFromString, @"IESLiveEnterRoomAisle") new];
    r13 = [(id)r3 setAisle:r12];
    r14 = [(id)r3 aisle];
    r15 = hook_or_fn_0x2fc630(r14, @"roomContext", r12);
    if (!r15) goto label_0x2fb818;
    r16 = [(id)r14 setValue:0 forKey:@"sourceController"];
    r17 = [(id)r3 target];
    r18 = [(id)r17 objectForKeyedSubscript:@"room"];
    r19 = hook_or_fn_0x2fca6c(r18, @"roomContext", @"room", @"sourceController");
    r20 = [(id)r14 setValue:r19 forKey:@"roomID"];
    r21 = [(id)r3 target];
    r22 = [(id)r21 objectForKeyedSubscript:@"ownerID"];
    r23 = [(id)r14 setValue:r22 forKey:@"anchorID"];
    r24 = [(id)r3 target];
    r25 = [(id)r24 objectForKeyedSubscript:@"secOwnerID"];
    r26 = [(id)r14 setValue:r25 forKey:@"secAnchorID"];
    r27 = [(id)r14 setValue:@"live_merge" forKey:@"enterFrom"];
    r28 = [(id)r14 setValue:@"live_cover" forKey:@"enterMethod"];
    r29 = [(id)r15 setValue:kCFBooleanTrue forKey:@"singleRoom"];
    r30 = [(id)r15 setValue:kCFBooleanTrue forKey:@"forceSingleRoom"];
    r31 = [(id)r15 setValue:0x801cf0 forKey:@"showVCStyle"];
    r32 = [(id)r15 setValue:kCFBooleanTrue forKey:@"disableReplace"];
    r33 = DY_SDK_CALL(objc_setAssociatedObject, r14, 0x88be87, 0, 1);
    r34 = [0 setPending:r3];
    r35 = [(id)r3 target];
    r36 = [0 setRetryTarget:r35];
    r37 = [0 showStatus:@"正在进入直播间…" loading:1 canRetry:0];
    goto label_0x2fb580;

label_0x2fb810: ;
    goto label_0x2fb584;
    goto label_0x2fb57c;
    goto label_0x2fb828;
    goto label_0x2fb828;

label_0x2fb828: ;
    if (w1 != 1) goto label_0x2fb83c;
    r38 = DY_SDK_CALL(objc_begin_catch);
    r39 = DY_SDK_CALL(objc_end_catch, r38);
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
    r1 = [self changing];
    if (!(r1 & 1)) goto label_0x2fb86c;
    goto label_0x2fb8c8;

label_0x2fb86c: ;
    r2 = [self navigation];
    r3 = hook_or_fn_0x2fc878(closeOwner, r2);
    if (!r3) goto label_0x2fb8c0;
    if (r3 == self) goto label_0x2fb8c0;
    r4 = [(id)r2 topViewController];
    if (r4 == r3) goto label_0x2fb8d8;
    return (r4 == r3);

label_0x2fb8d8: ;
    r5 = [(id)r2 viewControllers];
    r6 = [(id)r5 containsObject:self];
    if (!r6) goto label_0x2fb9a0;
    r7 = [self setChanging:1];
    r8 = [self pending];
    r9 = [(id)r8 setUserClosed:1];
    r10 = [(id)r8 cancel];
    r11 = closeOwner.viewIfLoaded;
    r12 = [self captureTransitionFromView:r11];
    r13 = hook_or_fn_0x2fbf74(closeOwner, r3, r11);
    r14 = [self setRetired:r13];
    r15 = [self retired];
    if (!r15) goto label_0x2fb9a8;
    r16 = [self removeLiveMember];
    r17 = [self setCurrentTarget:0];
    r18 = [self setRetryTarget:0];
    r19 = [self setChanging:0];
    r20 = [self returnPrevious];
    goto label_0x2fb8bc;

label_0x2fb9a0: ;
    goto label_0x2fb8c0;

label_0x2fb9a8: ;
    r21 = [(id)v0 finishTransitionAnimated:0];
    r22 = [self setChanging:0];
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
    r1 = [self changing];
    if (!(r1 & 1)) goto label_0x2fb9ec;
    return;

label_0x2fb9ec: ;
    r2 = [self currentOwner];
    if (!r2) goto label_0x2fba50;
    r3 = [self navigation];
    r4 = [(id)r3 topViewController];
    if (r4 == self) goto label_0x2fba50;
    r5 = [self currentOwner];
    r6 = [self closeOwner:r5];
    goto label_0x2fbbc8;

label_0x2fba50: ;
    r7 = [self pending];
    r8 = [(id)r7 setUserClosed:1];
    r9 = [(id)r7 cancel];
    r10 = [self valid];
    if (!r10) goto label_0x2fbaf4;
    r11 = [self rooms];
    r12 = [(id)r11 count];
    if (!r12) goto label_0x2fbaf4;
    r13 = [self rooms];
    r14 = [(id)r13 lastObject];
    r15 = [self rooms];
    r16 = [(id)r15 removeLastObject];
    r17 = [self prepareTarget:r14];
    if (!r17) goto label_0x2fbba4;
    r18 = [(id)r17 check];
    goto label_0x2fbbc0;
    r19 = [self finishTransitionAnimated:0];
    r20 = [self rooms];
    r21 = [(id)r20 removeAllObjects];
    r22 = [self setRetryTarget:0];
    r23 = [self navigation];
    r24 = [(id)r23 viewControllers];
    r25 = [(id)r24 indexOfObjectIdenticalTo:self];
    if (!r25) goto label_0x2fbb90;
    if (r25 == 9223372036854775807) goto label_0x2fbbc4;
    r26 = [(id)r23 viewControllers];
    r27 = [(id)r26 subarrayWithRange:0];
    r28 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r27, 0, r25);
    r29 = [(id)r23 setViewControllers:r27 animated:r25];
    goto label_0x2fbbc0;

label_0x2fbb90: ;
    r30 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled);
    r31 = [(id)r23 dismissViewControllerAnimated:v2 completion:0];
    goto label_0x2fbbc4;
    r32 = [(id)r27 setRetryTarget:r23];
    r33 = [(id)r27 showStatus:@"暂时无法重新进入直播间，可重试或返回上一房间" loading:0 canRetry:1];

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
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self changing];
    if ((r2 & 1)) goto label_0x2fbc40;
    r3 = [self pending];
    if (r3) goto label_0x2fbc38;
    r4 = [self retryTarget];
    if (!r4) goto label_0x2fbc48;

label_0x2fbc38: ;

label_0x2fbc40: ;
    return;

label_0x2fbc48: ;
    r5 = [self navigation];
    r6 = [(id)r5 topViewController];
    if (r6 != self) goto label_0x2fbc40;
    r7 = [self currentOwner];
    r8 = [self currentMember];
    r9 = [self showPreparedReturnTransition];
    if (!r7) goto label_0x2fbd08;
    r10 = hook_or_fn_0x2fbf74(r7, r8);
    r11 = [self setRetired:r10];
    r12 = [self setCurrentOwner:0];
    r13 = [self setCurrentMember:0];
    r14 = [self setCurrentTarget:0];
    r15 = [self retired];
    if (r15) goto label_0x2fbd20;
    r16 = [self showStatus:@"上一直播间尚未退出，请返回后重试" loading:0 canRetry:0];
    goto label_0x2fbd28;
    r17 = [self setCurrentOwner:0];
    r18 = [self setCurrentMember:0];
    r19 = [self setCurrentTarget:0];

label_0x2fbd20: ;
    r20 = [self returnPrevious];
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

// [0x2fbf18..0x2fbf74]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
