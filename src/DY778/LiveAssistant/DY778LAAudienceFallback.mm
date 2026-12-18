// ============================================================================
//  DY778LAAudienceFallback.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAAudienceFallback : UIView <UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x884be8 | Instance Size: 176 bytes
//  Members   : 25 ivars, 29 properties, 73 methods, 2 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: DAITheme, DY778LAAudienceCell, DY778LARoomGiftList, DY778LAStateView, NSArray, NSIndexPath, NSNotificationCenter, NSProcessInfo (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x27e530..0x27e55c]
DYVal hook_or_fn_0x27e530(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(table));
    r2 = DYMsg(r1, @selector(reloadData));
    return r1;
}

// [0x280b8c..0x280bb8]
DYVal hook_or_fn_0x280b8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(table));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    return r1;
}

#pragma mark - @implementation DY778LAAudienceFallback

@implementation DY778LAAudienceFallback

// [0x27e55c..0x27ea14] // Keys: DYInsSparkPreferencesChangedNotification
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x30, local_0x88, local_0xa0;
    DYVal stack_chk_guard, v2, v3, v8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAudienceFallback")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x27e9f0;
    r2 = DYCallSDK(objc_setAssociatedObject, r1, "dy778.audience.overlay", kCFBooleanTrue, 1);
    r3 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(systemBackgroundColor));
    r5 = DYMsg(r1, @selector(setBackgroundColor:), r4);
    r6 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778LAAudienceFallback *)(id)DYVal(r1))->_caption = r6;
    r7 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r4, 1);
    r8 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_caption, @selector(setFont:), r7);
    r9 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r10 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_caption, @selector(setTextColor:), r9);
    r11 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DY778LAAudienceFallback *)(id)DYVal(r1))->_original = r11;
    r12 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_original, @selector(setTitle:forState:), @"原榜", 0);
    r13 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_original, @selector(setAccessibilityLabel:), @"返回原始观众榜");
    r14 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_original, @selector(addTarget:action:forControlEvents:), r1, @selector(originalPressed), 64);
    r15 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DY778LAAudienceFallback *)(id)DYVal(r1))->_retry = r15;
    r16 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_retry, @selector(setTitle:forState:), @"刷新", 0);
    r17 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_retry, @selector(setAccessibilityLabel:), @"刷新在线观众贡献");
    r18 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_retry, @selector(addTarget:action:forControlEvents:), r1, @selector(refreshPressed), 64);
    r19 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DY778LAAudienceFallback *)(id)DYVal(r1))->_alternate = r19;
    r20 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_alternate, @selector(addTarget:action:forControlEvents:), r1, @selector(switchPressed), 64);
    r21 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_alternate, @selector(setHidden:), 1);
    r22 = DYMsg(r1, @selector(addSubview:), ((DY778LAAudienceFallback *)(id)DYVal(r1))->_alternate);
    r23 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_caption, @selector(setNumberOfLines:), 2);
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x88, 3);
    r25 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xa0, 16);
    if (!r25) goto label_0x27e874;

label_0x27e78c: ;

label_0x27e790: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x27e7a0;
    r26 = DYCallSDK(objc_enumerationMutation, r24);

label_0x27e7a0: ;
    r27 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r28 = DYMsg(v8[0], @selector(titleLabel));
    r29 = DYMsg(r28, @selector(setFont:), r27);
    r30 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r31 = DYMsg(v8[0], @selector(setTintColor:), r30);
    r32 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r33 = DYMsg(r32, @selector(colorWithAlphaComponent:), r30);
    r34 = DYMsg(v8[0], @selector(setBackgroundColor:), r33);
    r35 = DYMsg(v8[0], @selector(layer));
    r36 = DYMsg(r35, @selector(setCornerRadius:), 16);
    r37 = DYMsg(v8[0], @selector(layer));
    r38 = DYMsg(r37, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    if ((0 + 1) < r25) goto label_0x27e790;
    r39 = DYMsg(r24, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xa0, 16);
    if (r39) goto label_0x27e78c;
    r40 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 0, &local_0xa0);
    ((DY778LAAudienceFallback *)(id)DYVal(r1))->_table = r40;
    r41 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_table, @selector(setDataSource:), r1);
    r42 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_table, @selector(setDelegate:), r1);
    r43 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r44 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_table, @selector(setBackgroundColor:), r43);
    r45 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_table, @selector(setSeparatorStyle:), 0);
    r46 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_table, @selector(setRowHeight:), 0);
    r47 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_table, @selector(setEstimatedRowHeight:), 0);
    r48 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_table, @selector(setContentInsetAdjustmentBehavior:), 2);
    r49 = DYMsg(r1, @selector(installProfileTap));
    r50 = hook_or_fn_0x038560(r49, 15, 0, 0);
    if (!r50) goto label_0x27e914;
    r51 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_table, @selector(setSectionHeaderTopPadding:), 0);

label_0x27e914: ;
    r52 = DYMsg(objc_getClass("DY778LAAudienceCell"), @selector(class));
    r53 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_table, @selector(registerClass:forCellReuseIdentifier:), r52, @"audience");
    r54 = DYMsg(objc_getClass("UIRefreshControl"), @selector(new));
    r55 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_table, @selector(setRefreshControl:), r54);
    r56 = DYMsg(((DY778LAAudienceFallback *)(id)DYVal(r1))->_table, @selector(refreshControl));
    r57 = DYMsg(r56, @selector(addTarget:action:forControlEvents:), r1, @selector(refreshPressed), 0x1000);
    r58 = DYMsg(objc_getClass("DY778LAStateView"), @selector(new));
    ((DY778LAAudienceFallback *)(id)DYVal(r1))->_state = r58;
    r59 = DYMsg(r1, @selector(addSubview:), ((DY778LAAudienceFallback *)(id)DYVal(r1))->_caption);
    r60 = DYMsg(r1, @selector(addSubview:), ((DY778LAAudienceFallback *)(id)DYVal(r1))->_caption);
    r61 = DYMsg(r1, @selector(addSubview:), ((DY778LAAudienceFallback *)(id)DYVal(r1))->_caption);
    r62 = DYMsg(r1, @selector(addSubview:), ((DY778LAAudienceFallback *)(id)DYVal(r1))->_table);
    r63 = hook_or_fn_0x29c24c(r62, ((DY778LAAudienceFallback *)(id)DYVal(r1))->_table, @selector(refreshPressed));
    ((DY778LAAudienceFallback *)(id)DYVal(r1))->_displayPreferences = r63;
    r64 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r65 = DYMsg(r64, @selector(addObserver:selector:name:object:), r1, @selector(displayChanged:), @"DYInsSparkPreferencesChangedNotification", 0);
    if (stack_chk_guard != @selector(creationRequestForAsset)) goto label_0x27ea10;
    return r1;

label_0x27ea10: ;

label_0x27e874: ;
label_0x27e9f0: ;
    return (id)DYVal();
}

// [0x27ea14..0x27ea5c]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAudienceFallback")), @selector(dealloc));
    return;
}

// [0x27ea5c..0x27eb30]
- (void)displayChanged:(id)displayChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x30, local_0x8;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x27eafc;
    r2 = hook_or_fn_0x29c24c(r1, v30, displayChanged);
    r3 = DYMsg(self, @selector(displayPreferences));
    r4 = DYMsg(r2, @selector(isEqual:), r3);
    if ((r4 & 1)) goto label_0x27eaf4;
    r5 = DYMsg(self, @selector(setDisplayPreferences:), r2);
    r6 = DYMsg(self, @selector(setTouchedCell:), 0);
    r7 = DYMsg(self, @selector(setTouchedRow:), 0);
    r8 = DYMsg(self, @selector(setDisplayOnlyUpdate:), 1);
    r9 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    r10 = DYMsg(self, @selector(setDisplayOnlyUpdate:), 0);

label_0x27eaf4: ;
    goto label_0x27eb20;
    r11 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30);

label_0x27eb20: ;
    return;

label_0x27eafc: ;
    return;
}

// [0x27eb30..0x27eb94]
- (void)showProfileMessage:(id)showProfileMessage {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(setProfileMessage:), showProfileMessage);
    r2 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r3 = DYMsg(r2, @selector(systemUptime));
    r4 = DYMsg(self, @selector(setProfileMessageUntil:), showProfileMessage);
    r5 = DYMsg(self, @selector(caption));
    r6 = DYMsg(r5, @selector(setText:), showProfileMessage);
    return;
}

// [0x27eb94..0x27ec5c]
- (void)installProfileTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(profileTap));
    if (!r1) goto label_0x27ebc4;
    return;

label_0x27ebc4: ;
    r2 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(profileTapped:));
    r3 = DYMsg(r2, @selector(setCancelsTouchesInView:), 1);
    r4 = DYMsg(r2, @selector(setDelaysTouchesBegan:), 0);
    r5 = DYMsg(r2, @selector(setDelaysTouchesEnded:), 1);
    r6 = DYMsg(r2, @selector(setDelegate:), self);
    r7 = DYMsg(self, @selector(table));
    r8 = DYMsg(r7, @selector(panGestureRecognizer));
    r9 = DYMsg(r2, @selector(requireGestureRecognizerToFail:), r8);
    r10 = DYMsg(self, @selector(table));
    r11 = DYMsg(r10, @selector(addGestureRecognizer:), r2);
    r12 = DYMsg(self, @selector(setProfileTap:), r2);
    return;
}

// [0x27ec5c..0x27ee50]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    r1 = DYMsg(self, @selector(profileTap));
    if (gestureRecognizer != r1) goto label_0x27ed9c;
    r2 = DYMsg(self, @selector(setTouchedCell:), 0);
    r3 = DYMsg(self, @selector(setTouchedRow:), 0);
    r4 = DYMsg(self, @selector(originalMode));
    if ((r4 & 1)) goto label_0x27ed9c;
    r5 = DYMsg(self, @selector(window));
    if (!r5) goto label_0x27ed9c;
    r6 = DYMsg(self, @selector(table));
    r7 = DYMsg(r6, @selector(isDragging));
    if (!(r7 & 1)) goto label_0x27ecf0;

label_0x27ece0: ;
    goto label_0x27eda0;

label_0x27ecf0: ;
    r8 = DYMsg(0, @selector(table));
    r9 = DYMsg(r8, @selector(isDecelerating));
    if ((r9 & 1)) goto label_0x27ed9c;
    r10 = DYMsg(shouldReceiveTouch, @selector(view));
    r11 = DYMsg(0, @selector(table));
    r12 = DYMsg(r10, @selector(isDescendantOfView:), r11);
    if (!r12) goto label_0x27ed9c;
    r13 = DYMsg(0, @selector(table));
    r14 = DYMsg(0, @selector(table));
    r15 = DYMsg(shouldReceiveTouch, @selector(locationInView:), r14);
    r16 = DYMsg(r13, @selector(indexPathForRowAtPoint:), r14);
    if (!r16) goto label_0x27ed94;
    r17 = DYMsg(r16, @selector(section));
    if (!r17) goto label_0x27edb0;

label_0x27ed94: ;
    goto label_0x27ece8;

label_0x27ed9c: ;
    return 0;
    r18 = DYMsg(r16, @selector(row));
    if (((r18 >> 63) & 1)) goto label_0x27ed94;
    r19 = DYMsg(r16, @selector(row));
    r20 = DYMsg(0, @selector(rows));
    r21 = DYMsg(r20, @selector(count));
    if (r19 >= r21) goto label_0x27ed94;
    r22 = DYMsg(0, @selector(table));
    r23 = DYMsg(r22, @selector(cellForRowAtIndexPath:), r16);
    r24 = DYMsg(objc_getClass("DY778LAAudienceCell"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24, r16);
    if (!(r25 & 1)) goto label_0x27ece0;
    r26 = DYMsg(r23, @selector(audienceRow));
    if (!r26) goto label_0x27ece0;
    r27 = DYMsg(0, @selector(setTouchedCell:), r23);
    r28 = DYMsg(r23, @selector(audienceRow));
    r29 = DYMsg(0, @selector(setTouchedRow:), r28);
    goto label_0x27ece4;

label_0x27ece4: ;
label_0x27ece8: ;
label_0x27eda0: ;
label_0x27edb0: ;
    return (BOOL)DYVal();
}

// [0x27ee50..0x27eeb4]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(profileTap));
    if (gestureRecognizer == r1) goto label_0x27ee8c;
    goto label_0x27eea0;

label_0x27ee8c: ;
    r2 = DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, shouldRecognizeSimultaneouslyWithGestureRecognizer, r2);
    return shouldRecognizeSimultaneouslyWithGestureRecognizer;

label_0x27eea0: ;
    return (BOOL)DYVal();
}

// [0x27eeb4..0x27f1d8]
- (void)profileTapped:(id)profileTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    r1 = DYMsg(self, @selector(profileTap));
    if (profileTapped != r1) goto label_0x27f1c8;
    r2 = DYMsg(profileTapped, @selector(state));
    if (r2 != 3) goto label_0x27f1cc;
    r3 = DYMsg(self, @selector(touchedCell));
    r4 = DYMsg(self, @selector(touchedRow));
    r5 = DYMsg(self, @selector(setTouchedCell:), 0);
    r6 = DYMsg(self, @selector(setTouchedRow:), 0);
    r7 = DYMsg(self, @selector(originalMode));
    if ((r7 & 1)) goto label_0x27f1c4;
    r8 = DYMsg(self, @selector(window));
    if (!r8) goto label_0x27f1c4;
    r9 = DYMsg(self, @selector(table));
    r10 = DYMsg(r9, @selector(isDragging));
    if (!(r10 & 1)) goto label_0x27ef70;

label_0x27ef68: ;
    goto label_0x27f1c0;

label_0x27ef70: ;
    r11 = DYMsg(self, @selector(table));
    r12 = DYMsg(r11, @selector(isDecelerating));
    if ((r12 & 1)) goto label_0x27f1c4;
    if (!r4) goto label_0x27f1c4;
    r13 = DYMsg(self, @selector(table));
    r14 = DYMsg(self, @selector(table));
    r15 = DYMsg(profileTapped, @selector(locationInView:), r14);
    r16 = DYMsg(r13, @selector(indexPathForRowAtPoint:), r14);
    if (!r16) goto label_0x27f1b0;
    r17 = DYMsg(r16, @selector(section));
    if (r17) goto label_0x27f1b0;
    r18 = DYMsg(r16, @selector(row));
    if (((r18 >> 63) & 1)) goto label_0x27f1b0;
    r19 = DYMsg(r16, @selector(row));
    r20 = DYMsg(self, @selector(rows));
    r21 = DYMsg(r20, @selector(count));
    if (r19 >= r21) goto label_0x27f1ac;
    r22 = DYMsg(self, @selector(table));
    r23 = DYMsg(r22, @selector(cellForRowAtIndexPath:), r16);
    if (r23 != r3) goto label_0x27f1a4;
    r24 = DYMsg(r3, @selector(audienceRow));
    r25 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"uid");
    r26 = hook_or_fn_0x2a18cc(r25, @"uid");
    r27 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"uid");
    r28 = hook_or_fn_0x2a18cc(r27, @"uid");
    r29 = DYMsg(r26, @selector(isEqual:), r28);
    if (!r29) goto label_0x27f190;
    r30 = DYMsg(r3, @selector(audienceRow));
    r31 = DYMsg(r30, @selector(objectForKeyedSubscript:), @"sec");
    r32 = hook_or_fn_0x2a18cc(r31, @"sec");
    r33 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"sec");
    r34 = hook_or_fn_0x2a18cc(r33, @"sec");
    r35 = DYMsg(r32, @selector(isEqual:), r34);
    if (!(r35 & 1)) goto label_0x27f1b0;
    r36 = DYMsg(self, @selector(openProfile));
    if (!r36) goto label_0x27f1c0;
    r37 = DYMsg(self, @selector(openProfile));
    (r37[0x10])(r37, r4, r34);
    return;
    goto label_0x27ef68;

label_0x27f1b0: ;
    r38 = DYMsg(r37, @selector(showProfileMessage:), @"榜单刚刚更新，请再点一次");

label_0x27f1cc: ;
    return;

label_0x27f190: ;
label_0x27f1a4: ;
label_0x27f1ac: ;
label_0x27f1c0: ;
label_0x27f1c4: ;
label_0x27f1c8: ;
    return;
}

// [0x27f1d8..0x27f35c]
- (void)adoptHostStyle:(id)adoptHostStyle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x10, local_0x18, local_0x8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(adoptHostStyle, @selector(traitCollection));
    r2 = DYMsg(r1, @selector(userInterfaceStyle));
    r3 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(systemBackgroundColor));
    r5 = DYMsg(self, @selector(setBackgroundColor:), r4);
    if (!adoptHostStyle) goto label_0x27f328;

label_0x27f248: ;
    r6 = DYMsg(objc_getClass("UIWindow"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, adoptHostStyle, r6);
    if ((r7 & 1)) goto label_0x27f328;
    if (!8) goto label_0x27f328;
    r8 = DYMsg(adoptHostStyle, @selector(backgroundColor));
    r9 = DYMsg(adoptHostStyle, @selector(traitCollection));
    r10 = DYMsg(r8, @selector(resolvedColorWithTraitCollection:), r9);
    r11 = DYMsg(r10, @selector(getRed:green:blue:alpha:), &local_0x18, &local_0x10, &local_0x8, &local_0x0);
    if (!r11) goto label_0x27f2b4;
    if (d0 <= d8) goto label_0x27f2dc;
    r12 = DYMsg(adoptHostStyle, @selector(superview));
    if (!r12) goto label_0x27f328;
    goto label_0x27f248;

label_0x27f2dc: ;
    r13 = DYMsg(self, @selector(setOverrideUserInterfaceStyle:), ((d0 <= 0.45) ? 2 : (0 + 1)));
    r14 = DYMsg(self, @selector(setBackgroundColor:), r12);
    r15 = DYMsg(self, @selector(originalMode));
    if (!r15) goto label_0x27f350;
    r16 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r17 = DYMsg(self, @selector(setBackgroundColor:), r16);
    return;

label_0x27f2b4: ;
label_0x27f328: ;
label_0x27f350: ;
    return;
}

// [0x27f35c..0x27f428]
- (void)updateRoomGifts:(id)updateRoomGifts room:(id)room {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(self, @selector(giftList));
    if (r1) goto label_0x27f3c4;
    r2 = DYMsg(objc_getClass("DY778LARoomGiftList"), @selector(new));
    r3 = DYMsg(self, @selector(setGiftList:), r2);
    r4 = DYMsg(self, @selector(giftList));
    r5 = DYMsg(self, @selector(addSubview:), r4);
    r6 = DYMsg(self, @selector(setNeedsLayout));

label_0x27f3c4: ;
    r7 = DYMsg(self, @selector(caption));
    r8 = DYMsg(r7, @selector(setText:), @"本地礼物榜");
    r9 = DYMsg(self, @selector(giftList));
    r10 = hook_or_fn_0x279f40(updateRoomGifts, room, @"本地礼物榜");
    r11 = DYMsg(r9, @selector(showLedger:), r10);
    return;
}

// [0x27f428..0x27f474]
- (void)switchPressed {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(switchRank));
    if (!r1) goto label_0x27f46c;
    r2 = DYMsg(self, @selector(switchRank));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x27f46c: ;
    return;
}

// [0x27f474..0x27f760]
- (void)setOriginalMode:(BOOL)originalMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    self->_originalMode = originalMode;
    r1 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", originalMode);
    if (!r1) goto label_0x27f4b0;
    r2 = hook_or_fn_0x190cc4(@"liveAnalysis.localGiftRank", originalMode);
    goto label_0x27f4b4;

label_0x27f4b0: ;

label_0x27f4b4: ;
    r3 = DYMsg(self, @selector(alternate));
    r4 = DYMsg(r3, @selector(setHidden:), 1);
    r5 = DYMsg(self, @selector(alternate));
    r6 = DYMsg(self, @selector(localMode));
    r7 = DYMsg(r5, @selector(setTitle:forState:), ((r6 != 0) ? DYVal(@"前 9" ) : DYVal(@"本地榜")), 0);
    r8 = DYMsg(self, @selector(localMode));
    if ((r8 & 1)) goto label_0x27f544;
    r9 = DYMsg(self, @selector(giftList));
    if (!r9) goto label_0x27f544;
    r10 = DYMsg(self, @selector(giftList));
    r11 = DYMsg(r10, @selector(removeFromSuperview));
    r12 = DYMsg(self, @selector(setGiftList:), 0);

label_0x27f544: ;
    if (!(originalMode & 1)) goto label_0x27f550;
    goto label_0x27f558;
    r13 = DYMsg(self, @selector(localMode));

label_0x27f558: ;
    r14 = DYMsg(self, @selector(table));
    r15 = DYMsg(r14, @selector(setHidden:), r13);
    r16 = DYMsg(self, @selector(caption));
    r17 = DYMsg(r16, @selector(setHidden:), originalMode);
    r18 = DYMsg(self, @selector(retry));
    r19 = DYMsg(r18, @selector(setHidden:), originalMode);
    r20 = DYMsg(self, @selector(original));
    r21 = DYMsg(r20, @selector(setTitle:forState:), ((originalMode != 0) ? ((r1 != 0) ? DYVal(@"前9送礼值" ) : DYVal(@"本地榜")) : @"原榜"), 0);
    if (!originalMode) goto label_0x27f604;
    r22 = DYMsg(objc_getClass("UIColor"), @selector(secondarySystemBackgroundColor));
    goto label_0x27f630;
    r23 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r24 = DYMsg(r23, @selector(colorWithAlphaComponent:), ((originalMode != 0) ? ((r1 != 0) ? DYVal(@"前9送礼值" ) : DYVal(@"本地榜")) : @"原榜"));

label_0x27f630: ;
    r25 = DYMsg(self, @selector(original));
    r26 = DYMsg(r25, @selector(setBackgroundColor:), r24);
    if ((originalMode & 1)) goto label_0x27f654;
    r27 = DYMsg(self, @selector(original));
    r28 = DYMsg(r27, @selector(setAccessibilityLabel:), ((originalMode != 0) ? ((r1 != 0) ? DYVal(@"切换并刷新在线观众前9送礼值" ) : DYVal(@"切换到本地礼物榜")) : @"查看原始观众榜"));
    r29 = DYMsg(self, @selector(original));
    r30 = DYMsg(r29, @selector(backgroundColor));
    r31 = DYMsg(self, @selector(alternate));
    r32 = DYMsg(r31, @selector(setBackgroundColor:), r30);
    r33 = DYMsg(self, @selector(localMode));
    r34 = DYMsg(self, @selector(retry));
    r35 = DYMsg(r34, @selector(setAccessibilityLabel:), ((r33 != 0) ? DYVal(@"刷新本地礼物榜" ) : DYVal(@"刷新在线观众贡献")));
    if ((originalMode & 1)) goto label_0x27f718;
    r36 = DYMsg(self, @selector(localMode));
    if (!r36) goto label_0x27f748;

label_0x27f718: ;
    r37 = DYMsg(self, @selector(table));
    r38 = DYMsg(r37, @selector(refreshControl));
    r39 = DYMsg(r38, @selector(endRefreshing));

label_0x27f748: ;
    DYMsg(self, @selector(setNeedsLayout));
    return;

label_0x27f550: ;
label_0x27f604: ;
label_0x27f654: ;
    return;
}

// [0x27f760..0x27f824]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    r1 = DYMsg(self, @selector(originalMode));
    if (!r1) goto label_0x27f7ac;
    r2 = DYMsg(self, @selector(original));
    r3 = DYMsg(r2, @selector(frame));
    r4 = DYCallSDK(CGRectContainsPoint, r3, v30, pointInside, withEvent);
    if (!(r4 & 1)) goto label_0x27f7d0;
    goto label_0x27f810;
    r5 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAudienceFallback")), @selector(pointInside:withEvent:), pointInside, withEvent);
    goto label_0x27f814;

label_0x27f7d0: ;
    r6 = DYMsg(r5, @selector(alternate));
    r7 = DYMsg(r6, @selector(isHidden));
    if (!(r7 & 1)) goto label_0x27f7f0;
    goto label_0x27f80c;

label_0x27f7f0: ;
    r8 = DYMsg(0, @selector(alternate));
    r9 = DYMsg(r8, @selector(frame));
    r10 = DYCallSDK(CGRectContainsPoint, r9);
    return r10;

label_0x27f7ac: ;
label_0x27f80c: ;
label_0x27f810: ;
label_0x27f814: ;
    return (BOOL)DYVal();
}

// [0x27f824..0x27fa10]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAudienceFallback")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(alternate));
    r4 = DYMsg(r3, @selector(isHidden));
    r5 = DYMsg(self, @selector(caption));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(12, 0.0, d2, d3));
    r7 = DYMsg(self, @selector(bounds));
    r8 = DYMsg(self, @selector(giftList));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r10 = DYMsg(self, @selector(originalMode));
    if (!r10) goto label_0x27f914;
    r11 = DYMsg(self, @selector(bounds));

label_0x27f914: ;
    r12 = DYMsg(self, @selector(alternate));
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(d0, d1, 56, d3));
    r14 = DYMsg(self, @selector(retry));
    r15 = DYMsg(r14, @selector(setFrame:), CGRectMake(-126, 8, 54, d3));
    r16 = DYMsg(self, @selector(originalMode));
    if (!r16) goto label_0x27f9a4;
    r17 = DYMsg(self, @selector(bounds));
    goto label_0x27f9b8;

label_0x27f9a4: ;

label_0x27f9b8: ;
    r18 = DYMsg(self, @selector(original));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(d0, d1, d2, 32));
    r20 = DYMsg(self, @selector(bounds));
    r21 = DYMsg(self, @selector(table));
    r22 = DYMsg(r21, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 32));
    return;
}

// [0x27fa10..0x27fa5c]
- (void)originalPressed {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(showOriginal));
    if (!r1) goto label_0x27fa54;
    r2 = DYMsg(self, @selector(showOriginal));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x27fa54: ;
    return;
}

// [0x27fa5c..0x27fad0]
- (void)refreshPressed {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(localMode));
    if (!r1) goto label_0x27fa90;
    r2 = DYMsg(self, @selector(giftList));
    r3 = DYMsg(r2, @selector(refreshNow));
    goto label_0x27fabc;

label_0x27fa90: ;
    r4 = DYMsg(r2, @selector(refresh));
    if (!r4) goto label_0x27fac8;
    r5 = DYMsg(r2, @selector(refresh));
    (r5[0x10])(r5);
    return;

label_0x27fabc: ;
    return;

label_0x27fac8: ;
    return;
}

// [0x27fad0..0x27fb88]
- (void)scrollViewDidScroll:(id)scrollViewDidScroll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d1 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(displayOnlyUpdate));
    if ((r1 & 1)) goto label_0x27fb7c;
    r2 = DYMsg(self, @selector(rows));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x27fb78;
    r4 = DYMsg(self, @selector(hasMore));
    if (!r4) goto label_0x27fb78;
    r5 = DYMsg(self, @selector(loadingMore));
    if ((r5 & 1)) goto label_0x27fb78;
    r6 = DYMsg(scrollViewDidScroll, @selector(contentOffset));
    r7 = DYMsg(scrollViewDidScroll, @selector(bounds));
    r8 = DYMsg(scrollViewDidScroll, @selector(contentSize));
    if ((d8 + d3) < (d1 + -180)) goto label_0x27fb78;
    r9 = DYMsg(self, @selector(loadMore));
    if (!r9) goto label_0x27fb7c;
    r10 = DYMsg(self, @selector(loadMore));
    (r10[0x10])(r10, _cmd, scrollViewDidScroll);
    return;

label_0x27fb7c: ;
    return;

label_0x27fb78: ;
    return;
}

// [0x27fb88..0x27fbb4]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(rows));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x27fbb4..0x27fd10]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v30;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"audience", cellForRowAtIndexPath);
    r2 = DYMsg(self, @selector(rows));
    r3 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r4 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r3);
    r5 = DYMsg(r1, @selector(setAudienceRow:), r4);
    r6 = DYMsg(r1, @selector(accessibilityTraits));
    r7 = DYMsg(r1, @selector(setAccessibilityTraits:), r4);
    r8 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"profileUnavailable");
    r9 = DYMsg(r8, @selector(boolValue));
    r10 = DYMsg(r1, @selector(setAccessibilityHint:), ((r9 != 0) ? DYVal(@"暂无可打开的主页资料" ) : DYVal(@"点按查看该用户主页")));
    r11 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r12 = hook_or_fn_0x2a1970(r11, v30, @"avatarURLs", cellForRowAtIndexPath);
    r13 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"rank");
    r14 = hook_or_fn_0x2a18cc(r13, v30, @"rank", cellForRowAtIndexPath);
    r15 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"source");
    r16 = DYMsg(r15, @selector(isEqual:), @"pk_contribution");
    r17 = DYMsg(r1, @selector(bind:avatarURLs:rank:pk:), r4, r12, r14, r16);
    return r1;
}

// [0x27fd10..0x27fe44]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(originalMode));
    if ((r2 & 1)) goto label_0x27fd60;
    r3 = DYMsg(self, @selector(table));
    if (tableView != r3) goto label_0x27fd5c;
    r4 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (!r4) goto label_0x27fd70;
    return;
    r5 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (((r5 >> 63) & 1)) goto label_0x27fd5c;
    r6 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r7 = DYMsg(self, @selector(rows));
    r8 = DYMsg(r7, @selector(count));
    if (r6 >= r8) goto label_0x27fd60;
    r9 = DYMsg(tableView, @selector(cellForRowAtIndexPath:), didSelectRowAtIndexPath);
    r10 = DYMsg(objc_getClass("DY778LAAudienceCell"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, didSelectRowAtIndexPath, 1);
    if (!(r11 & 1)) goto label_0x27fdd8;
    r12 = DYMsg(r9, @selector(audienceRow));
    goto label_0x27fddc;

label_0x27fdd8: ;

label_0x27fddc: ;
    r13 = DYMsg(self, @selector(profileTap));
    r14 = DYMsg(r13, @selector(state));
    if (r14 == 3) goto label_0x27fe3c;
    if (!0) goto label_0x27fe3c;
    r15 = DYMsg(self, @selector(openProfile));
    if (!r15) goto label_0x27fe3c;
    r16 = DYMsg(self, @selector(openProfile));
    r17 = (r16[0x10])(r16, 0);
    goto label_0x27fd5c;

label_0x27fd5c: ;
label_0x27fd60: ;
label_0x27fd70: ;
label_0x27fe3c: ;
    return;
}

// [0x27fe44..0x27fef8]
- (void)updateContextWaiting:(BOOL)updateContextWaiting {
    DYVal r1, r2, r3, r4, r5;
    DYVal v4;
    r1 = DYMsg(self, @selector(updateRows:loading:failed:authMissing:), NSArray0__struct, updateContextWaiting, v4, 0);
    r2 = DYMsg(self, @selector(caption));
    r3 = DYMsg(r2, @selector(setText:), ((updateContextWaiting != 0) ? DYVal(@"正在确认本房间…" ) : DYVal(@"暂未确认本房间")));
    r4 = DYMsg(self, @selector(state));
    r5 = DYMsg(r4, @selector(setTitle:detail:loading:), ((updateContextWaiting != 0) ? DYVal(@"正在连接本房间贡献数据" ) : DYVal(@"本房间信息暂未就绪")), ((updateContextWaiting != 0) ? DYVal(@"确认后将按用户显示贡献值" ) : DYVal(@"可刷新重试，或返回原榜查看")), updateContextWaiting);
    return;
}

// [0x27fef8..0x280520]
- (void)updateDisplayedRows:(id)updateDisplayedRows {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82;
    DYVal local_0x38, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v5, v6, v8;
    double d1 = 0.0;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, updateDisplayedRows, r1, updateDisplayedRows);
    if (!(r2 & 1)) goto label_0x27ff34;
    r3 = DYMsg(updateDisplayedRows, @selector(copy));
    goto label_0x27ff38;

label_0x27ff38: ;
    r4 = DYMsg(self, @selector(rows));
    r5 = DYMsg(r4, @selector(isEqual:), NSArray0__struct);
    if ((r5 & 1)) goto label_0x2801e8;
    r6 = DYMsg(self, @selector(rows));
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x27ff78;
    goto label_0x27ff84;
    r8 = NSArray0__struct.count;
    r9 = DYMsg(self, @selector(rows));
    r10 = DYMsg(r9, @selector(valueForKey:), @"uid");
    r11 = DYMsg(NSArray0__struct, @selector(valueForKey:), @"uid");
    r12 = DYMsg(r10, @selector(isEqual:), r11);
    if (!(r12 & 1)) goto label_0x280264;
    r13 = DYMsg(self, @selector(setRows:), NSArray0__struct);
    r14 = DYMsg(self, @selector(table));
    r15 = DYMsg(r14, @selector(indexPathsForVisibleRows));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r16) goto label_0x280170;

label_0x28002c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x28003c;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x28003c: ;
    r18 = DYMsg(v8[0], @selector(row));
    if (((r18 >> 63) & 1)) goto label_0x280158;
    r19 = DYMsg(v8[0], @selector(row));
    r20 = NSArray0__struct.count;
    if (r19 >= r20) goto label_0x280158;
    r21 = DYMsg(self, @selector(table));
    r22 = DYMsg(r21, @selector(cellForRowAtIndexPath:), v8[0]);
    r23 = DYMsg(v8[0], @selector(row));
    r24 = DYMsg(NSArray0__struct, @selector(objectAtIndexedSubscript:), r23);
    r25 = DYMsg(r22, @selector(setAudienceRow:), r24);
    r26 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r27 = hook_or_fn_0x2a1970(r26, @"avatarURLs");
    r28 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"rank");
    r29 = hook_or_fn_0x2a18cc(r28, @"rank");
    r30 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"source");
    r31 = DYMsg(r30, @selector(isEqual:), @"pk_contribution");
    r32 = DYMsg(r22, @selector(bind:avatarURLs:rank:pk:), r24, r27, r29, r31);
    if ((0 + 1) < r16) goto label_0x280030;
    r33 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r33) goto label_0x28002c;

label_0x280178: ;
    if (!(r8 != 0)) goto label_0x2801e0;
    r34 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled);
    if ((r34 & 1)) goto label_0x2801e0;
    r35 = DYMsg(self, @selector(table));
    r36 = DYMsg(r35, @selector(setAlpha:), 0.0);
    r37 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x38, 0, v5, v6);

label_0x2801e8: ;
    r38 = DYMsg(self, @selector(rows));
    r39 = DYMsg(r38, @selector(count));
    if (!r39) goto label_0x28020c;
    goto label_0x280220;

label_0x28020c: ;
    r40 = DYMsg(self, @selector(state));

label_0x280220: ;
    r41 = DYMsg(self, @selector(table));
    r42 = DYMsg(r41, @selector(setBackgroundView:), r40);
    if (r39) goto label_0x280244;

label_0x280244: ;

label_0x280248: ;
    if (stack_chk_guard != v8) goto label_0x28051c;
    return;

label_0x280264: ;
    r43 = DYMsg(self, @selector(table));
    r44 = DYMsg(r43, @selector(isDragging));
    if (!r44) goto label_0x280288;
    goto label_0x2802a8;

label_0x280288: ;
    r45 = DYMsg(self, @selector(table));
    r46 = DYMsg(r45, @selector(isDecelerating));
    if (!(r46 & 1)) goto label_0x2802b4;
    goto label_0x280248;

label_0x2802b4: ;
    r47 = DYMsg(self, @selector(table));
    r48 = DYMsg(r47, @selector(indexPathsForVisibleRows));
    r49 = DYMsg(r48, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r50 = DYMsg(r49, @selector(firstObject));
    if (!r50) goto label_0x280384;
    r51 = DYMsg(r50, @selector(row));
    if (((r51 >> 63) & 1)) goto label_0x280390;
    r52 = DYMsg(r50, @selector(row));
    r53 = DYMsg(self, @selector(rows));
    r54 = DYMsg(r53, @selector(count));
    if (r52 >= r54) goto label_0x280398;
    r55 = DYMsg(self, @selector(rows));
    r56 = DYMsg(r50, @selector(row));
    r57 = DYMsg(r55, @selector(objectAtIndexedSubscript:), r56);
    r58 = DYMsg(r57, @selector(objectForKeyedSubscript:), @"uid");
    goto label_0x28039c;

label_0x280384: ;
    goto label_0x2803e0;

label_0x280390: ;
    goto label_0x2803a0;

label_0x280398: ;

label_0x2803a0: ;
    r59 = DYMsg(self, @selector(table));
    r60 = DYMsg(r59, @selector(contentOffset));
    r61 = DYMsg(self, @selector(table));
    r62 = DYMsg(r61, @selector(rectForRowAtIndexPath:), r50);
    r63 = DYCallSDK(CGRectGetMinY, r62, r50);
    r64 = DYMsg(self, @selector(setRows:), NSArray0__struct);
    r65 = DYMsg(self, @selector(table));
    r66 = DYMsg(r65, @selector(reloadData));
    r67 = DYMsg(self, @selector(table));
    r68 = DYMsg(r67, @selector(layoutIfNeeded));
    r69 = DYMsg(self, @selector(table));
    r70 = DYMsg(r69, @selector(contentOffset));
    if (d1 <= 0.0) goto label_0x280448;
    r71 = DYMsg(r50, @selector(row));
    goto label_0x28044c;

label_0x280448: ;
    if (!0) goto label_0x280510;
    if ((1 & 1)) goto label_0x280510;
    r72 = DYMsg(r11, @selector(indexOfObject:), 0);
    if (r72 == 9223372036854775807) goto label_0x280510;
    r73 = DYMsg(self, @selector(table));
    r74 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), r72, 0);
    r75 = DYMsg(r73, @selector(rectForRowAtIndexPath:), r74);
    r76 = DYCallSDK(CGRectGetMinY, r75, r74, 0);
    r77 = DYMsg(self, @selector(table));
    r78 = DYMsg(r77, @selector(contentSize));
    r79 = DYMsg(self, @selector(table));
    r80 = DYMsg(r79, @selector(bounds));
    r81 = DYMsg(self, @selector(table));
    r82 = DYMsg(r81, @selector(setContentOffset:), r74);
    goto label_0x280178;

label_0x28051c: ;

label_0x27ff34: ;
label_0x27ff78: ;
label_0x27ff84: ;
label_0x280030: ;
label_0x280158: ;
label_0x280170: ;
label_0x2801e0: ;
label_0x2802a8: ;
label_0x28039c: ;
label_0x2803e0: ;
label_0x28044c: ;
label_0x280510: ;
    return;
}

// [0x280520..0x2807b8]
- (void)updateRows:(id)updateRows loading:(BOOL)loading failed:(BOOL)failed authMissing:(BOOL)authMissing {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r28, tmp26, tmp27;
    double d0 = 0.0, d8 = 0.0;
    if (!(loading & 1)) goto label_0x280550;
    goto label_0x28055c;

label_0x280550: ;
    r1 = DYMsg(self, @selector(loadingMore));

label_0x28055c: ;
    r2 = DYMsg(self, @selector(retry));
    r3 = DYMsg(r2, @selector(setEnabled:), 0);
    r4 = DYMsg(self, @selector(profileMessage));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x2805e0;
    r6 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r7 = DYMsg(r6, @selector(systemUptime));
    r8 = DYMsg(self, @selector(profileMessageUntil));
    if (d8 <= d0) goto label_0x2805e0;
    r9 = DYMsg(self, @selector(profileMessage));
    goto label_0x28063c;

label_0x2805e0: ;
    if (!loading) goto label_0x280618;
    r10 = DYMsg(self, @selector(rows));
    r11 = DYMsg(r10, @selector(count));
    goto label_0x28063c;

label_0x28063c: ;
    r12 = DYMsg(self, @selector(caption));
    r13 = DYMsg(r12, @selector(setText:), ((failed != 0) ? DYVal(@"刷新未完成，可重试" ) : DYVal(@"在线观众 · 前9送礼值")));
    if (0) goto label_0x2806c0;
    if (0) goto label_0x2806c8;

label_0x280660: ;
    if (!r5) goto label_0x280668;
    if ((loading & 1)) goto label_0x2806a0;
    r14 = DYMsg(self, @selector(table));
    r15 = DYMsg(r14, @selector(refreshControl));
    r16 = DYMsg(r15, @selector(endRefreshing));
    r17 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, updateRows, r17);
    if (!(r18 & 1)) goto label_0x2806d4;
    r19 = DYMsg(updateRows, @selector(copy));
    goto label_0x2806d8;
    if (!0) goto label_0x280660;
    if (r19) goto label_0x280664;
    goto label_0x280668;
    r20 = DYMsg(self, @selector(setOfficialRows:), NSArray0__struct);
    if (!(r18 & 1)) goto label_0x2806e8;

label_0x2806e8: ;
    r21 = DYMsg(self, @selector(officialRows));
    r22 = DYMsg(self, @selector(updateDisplayedRows:), r21);
    r23 = DYMsg(self, @selector(rows));
    r24 = DYMsg(r23, @selector(count));
    if (r24) goto label_0x2807ac;
    r25 = DYMsg(self, @selector(state));
    tmp26 = ((authMissing != 0) ? @"可刷新重试，或返回原榜查看" : ((failed != 0) ? DYVal(@"点击刷新重试，或返回原榜查看" ) : DYVal(@"下拉刷新，查看最新观众")));
    tmp27 = ((loading != 0) ? @"正在读取在线观众" : ((authMissing != 0) ? @"登录状态暂不可用" : ((failed != 0) ? DYVal(@"观众列表读取失败" ) : DYVal(@"暂无在线观众数据"))));
    r28 = DYMsg(r25, @selector(setTitle:detail:loading:), tmp27, ((loading != 0) ? DYVal(@"正在连接本房间贡献数据" ) : DYVal(tmp26)), loading);

label_0x2807ac: ;
    return;

label_0x280618: ;
label_0x280664: ;
label_0x280668: ;
label_0x2806a0: ;
label_0x2806c0: ;
label_0x2806c8: ;
label_0x2806d4: ;
label_0x2806d8: ;
    return;
}

// [0x2807b8..0x2807c4]
- (id)table {
    return self->_table;
}

// [0x2807c4..0x2807f0]
- (void)setTable:(id)table {
    self->_table = table;
    return;
}

// [0x2807f0..0x2807fc]
- (id)profileTap {
    return self->_profileTap;
}

// [0x2807fc..0x280828]
- (void)setProfileTap:(id)profileTap {
    self->_profileTap = profileTap;
    return;
}

// [0x280828..0x280844]
- (id)touchedCell {
    return self->_touchedCell;
}

// [0x280844..0x280854]
- (void)setTouchedCell:(id)touchedCell {
    self->_touchedCell = touchedCell;
    return;
}

// [0x280854..0x280860]
- (id)touchedRow {
    return self->_touchedRow;
}

// [0x280860..0x28086c]
- (void)setTouchedRow:(id)touchedRow {
    self->_touchedRow = touchedRow;
    return;
}

// [0x28086c..0x280878]
- (id)profileMessage {
    return self->_profileMessage;
}

// [0x280878..0x280884]
- (void)setProfileMessage:(id)profileMessage {
    self->_profileMessage = profileMessage;
    return;
}

// [0x280884..0x280890]
- (double)profileMessageUntil {
    return self->_profileMessageUntil;
}

// [0x280890..0x28089c]
- (void)setProfileMessageUntil:(double)profileMessageUntil {
    self->_profileMessageUntil = profileMessageUntil;
    return;
}

// [0x28089c..0x2808a8]
- (id)state {
    return self->_state;
}

// [0x2808a8..0x2808d4]
- (void)setState:(id)state {
    self->_state = state;
    return;
}

// [0x2808d4..0x2808e0]
- (id)caption {
    return self->_caption;
}

// [0x2808e0..0x28090c]
- (void)setCaption:(id)caption {
    self->_caption = caption;
    return;
}

// [0x28090c..0x280918]
- (id)displayPreferences {
    return self->_displayPreferences;
}

// [0x280918..0x280924]
- (void)setDisplayPreferences:(id)displayPreferences {
    self->_displayPreferences = displayPreferences;
    return;
}

// [0x280924..0x280930]
- (BOOL)displayOnlyUpdate {
    return self->_displayOnlyUpdate;
}

// [0x280930..0x28093c]
- (void)setDisplayOnlyUpdate:(BOOL)displayOnlyUpdate {
    self->_displayOnlyUpdate = displayOnlyUpdate;
    return;
}

// [0x28093c..0x280948]
- (id)original {
    return self->_original;
}

// [0x280948..0x280974]
- (void)setOriginal:(id)original {
    self->_original = original;
    return;
}

// [0x280974..0x280980]
- (id)retry {
    return self->_retry;
}

// [0x280980..0x2809ac]
- (void)setRetry:(id)retry {
    self->_retry = retry;
    return;
}

// [0x2809ac..0x2809b8]
- (id)alternate {
    return self->_alternate;
}

// [0x2809b8..0x2809e4]
- (void)setAlternate:(id)alternate {
    self->_alternate = alternate;
    return;
}

// [0x2809e4..0x2809f0]
- (id)giftList {
    return self->_giftList;
}

// [0x2809f0..0x280a1c]
- (void)setGiftList:(id)giftList {
    self->_giftList = giftList;
    return;
}

// [0x280a1c..0x280a28]
- (BOOL)localMode {
    return self->_localMode;
}

// [0x280a28..0x280a34]
- (void)setLocalMode:(BOOL)localMode {
    self->_localMode = localMode;
    return;
}

// [0x280a34..0x280a40]
- (id /* block */)switchRank {
    return self->_switchRank;
}

// [0x280a40..0x280a4c]
- (void)setSwitchRank:(id /* block */)switchRank {
    self->_switchRank = switchRank;
    return;
}

// [0x280a4c..0x280a58]
- (id)officialRows {
    return self->_officialRows;
}

// [0x280a58..0x280a64]
- (void)setOfficialRows:(id)officialRows {
    self->_officialRows = officialRows;
    return;
}

// [0x280a64..0x280a70]
- (id)rows {
    return self->_rows;
}

// [0x280a70..0x280a7c]
- (void)setRows:(id)rows {
    self->_rows = rows;
    return;
}

// [0x280a7c..0x280a88]
- (id /* block */)refresh {
    return self->_refresh;
}

// [0x280a88..0x280a94]
- (void)setRefresh:(id /* block */)refresh {
    self->_refresh = refresh;
    return;
}

// [0x280a94..0x280aa0]
- (id /* block */)showOriginal {
    return self->_showOriginal;
}

// [0x280aa0..0x280aac]
- (void)setShowOriginal:(id /* block */)showOriginal {
    self->_showOriginal = showOriginal;
    return;
}

// [0x280aac..0x280ab8]
- (id /* block */)loadMore {
    return self->_loadMore;
}

// [0x280ab8..0x280ac4]
- (void)setLoadMore:(id /* block */)loadMore {
    self->_loadMore = loadMore;
    return;
}

// [0x280ac4..0x280ad0]
- (id /* block */)openProfile {
    return self->_openProfile;
}

// [0x280ad0..0x280adc]
- (void)setOpenProfile:(id /* block */)openProfile {
    self->_openProfile = openProfile;
    return;
}

// [0x280adc..0x280ae8]
- (BOOL)hasMore {
    return self->_hasMore;
}

// [0x280ae8..0x280af4]
- (void)setHasMore:(BOOL)hasMore {
    self->_hasMore = hasMore;
    return;
}

// [0x280af4..0x280b00]
- (BOOL)loadingMore {
    return self->_loadingMore;
}

// [0x280b00..0x280b0c]
- (void)setLoadingMore:(BOOL)loadingMore {
    self->_loadingMore = loadingMore;
    return;
}

// [0x280b0c..0x280b18]
- (BOOL)originalMode {
    return self->_originalMode;
}


@end
