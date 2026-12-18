// ============================================================================
//  TKKSRailGroupCardView.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSRailGroupCardView : UIView <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x882af0 | Instance Size: 136 bytes
//  Members   : 19 ivars, 23 properties, 68 methods, 7 helper/hook funcs
//  Class Refs: CATransition, CMMotionManager, DAIInsDialogAction, DAITheme, NSDate, NSMutableArray, NSMutableString, NSNotificationCenter (+18 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x176a18..0x176a24]
DYVal hook_or_fn_0x176a18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(setCenter:), arg2);
}

// [0x176a24..0x176a44]
DYVal hook_or_fn_0x176a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    return __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
}

// [0x176a44..0x176a68]
DYVal hook_or_fn_0x176a44(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_dispose(arg0[0x30], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x28], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x1791ac..0x179220]
DYVal hook_or_fn_0x1791ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x28), @selector(onLongPressChatItem));
    if (!r1) goto label_0x179214;
    r2 = DYMsg(*(arg0 + 0x28), @selector(onLongPressChatItem));
    return (r2[0x10])(r2, arg0[0x20], arg1, arg3);

label_0x179214: ;
    return arg1;
}

// [0x179220..0x179244]
DYVal hook_or_fn_0x179220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(selectGroupAtIndex:), arg0[0x28]);
    return *(arg0 + 0x20);
}

// [0x179244..0x179268]
DYVal hook_or_fn_0x179244(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(selectGroupAtIndex:), arg0[0x28]);
    return *(arg0 + 0x20);
}

// [0x179268..0x17940c] // Refs: NSDate, UIImpactFeedbackGenerator
DYVal hook_or_fn_0x179268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg1) goto label_0x1793e8;
    if (!*(arg0 + 0x20)) goto label_0x1793e8;
    r1 = DYMsg(*(arg0 + 0x20), @selector(bottomMode));
    if ((r1 & 1)) goto label_0x1793e8;
    r2 = DYMsg(*(arg0 + 0x20), @selector(visibleOnScreen));
    if (!r2) goto label_0x1793e8;
    r3 = DYMsg(arg1, @selector(gravity));
    if (d0 <= -0.35) goto label_0x1792c8;
    goto label_0x1792ec;

label_0x1792c8: ;
    if (d8 <= 0.35) goto label_0x1792e4;
    goto label_0x1792ec;

label_0x1792e4: ;

label_0x1792ec: ;
    r4 = DYMsg(objc_getClass("NSDate"), @selector(timeIntervalSinceReferenceDate));
    if (1) goto label_0x1793e0;
    r5 = DYMsg(*(arg0 + 0x20), @selector(railOnLeft));
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x1793e0;
    r6 = DYMsg(*(arg0 + 0x20), @selector(tiltCandidateSide));
    if (r6 != 0) goto label_0x1793f8;
    r7 = DYMsg(*(arg0 + 0x20), @selector(tiltCandidateSince));
    if ((d9 - d0) < 0.6) goto label_0x1793e8;
    r8 = DYMsg(*(arg0 + 0x20), @selector(setTiltCandidateSide:), 0);
    r9 = DYMsg(*(arg0 + 0x20), @selector(setRailOnLeft:), (d8 > d10));
    r10 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 0);
    r11 = DYMsg(r10, @selector(impactOccurred));
    r12 = DYMsg(*(arg0 + 0x20), @selector(resolvedRailHostView));
    r13 = DYMsg(*(arg0 + 0x20), @selector(floatingView));
    if (!r13) goto label_0x1793d0;
    if (!r12) goto label_0x1793d0;
    r14 = DYMsg(*(arg0 + 0x20), @selector(railOnLeft));
    r15 = DYMsg(*(arg0 + 0x20), @selector(floatingView));
    r16 = DYMsg(r15, @selector(setRailOnLeft:), r14);
    r17 = DYMsg(*(arg0 + 0x20), @selector(floatingView));
    r18 = DYMsg(r17, @selector(layoutInHost:animated:), r12, 1);
    r19 = DYMsg(*(arg0 + 0x20), @selector(rebuild));
    goto label_0x1793e8;
    r20 = DYMsg(*(arg0 + 0x20), @selector(setTiltCandidateSide:), 0);
    return arg1;
    r21 = DYMsg(*(arg0 + 0x20), @selector(setTiltCandidateSide:), r10);
    r22 = DYMsg(*(arg0 + 0x20), @selector(setTiltCandidateSince:), r10);
    goto label_0x1793e8;

label_0x1793d0: ;
label_0x1793e0: ;
label_0x1793e8: ;
label_0x1793f8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSRailGroupCardView

@implementation TKKSRailGroupCardView

// [0x176a68..0x176ad4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSRailGroupCardView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x176ac8;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    ((TKKSRailGroupCardView *)(id)DYVal(r1))->_groups = NSArray0__struct;
    ((TKKSRailGroupCardView *)(id)DYVal(r1))->_glassMode = 1;
    ((TKKSRailGroupCardView *)(id)DYVal(r1))->_railOnLeft = 0;

label_0x176ac8: ;
    return r1;
}

// [0x176ad4..0x176b94]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x18;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self->_motionManager, @selector(stopDeviceMotionUpdates));
    self->_floatingView = 0;
    if (!self->_floatingView) goto label_0x176b70;
    r4 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r4) goto label_0x176b44;
    r5 = DYMsg(self->_floatingView, @selector(removeFromSuperview));
    goto label_0x176b70;
    r6 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x18, self);
    r7 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSRailGroupCardView")), @selector(dealloc));
    return;

label_0x176b44: ;
label_0x176b70: ;
    return;
}

// [0x176b94..0x176d08]
- (id)buildGroupsFromChats:(id)buildGroupsFromChats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(buildOrderedMessageGroupsFromChats:includeAllGroup:style:), buildGroupsFromChats, 1, 3);
    r3 = DYMsg(r2, @selector(count));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r3);
    r5 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r5) goto label_0x176ce4;

label_0x176c2c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x176c3c;
    r6 = DYCallSDK(objc_enumerationMutation, r2);
    r7 = DYMsg(DYMsg(objc_getClass("TKKSRailGroup"), @selector(alloc)), @selector(init));
    r8 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r9 = DYMsg(r7, @selector(setGroupId:), r8);
    r10 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"name");
    r11 = DYMsg(r7, @selector(setName:), r10);
    r12 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"items");
    r13 = DYMsg(r7, @selector(setItems:), r12);
    r14 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"unread");
    r15 = DYMsg(r14, @selector(integerValue));
    r16 = DYMsg(r7, @selector(setUnread:), r15);
    r17 = DYMsg(r4, @selector(addObject:), r7);
    if ((0 + 1) < r5) goto label_0x176c30;
    r18 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r18) goto label_0x176c2c;
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x176d04;
    return r4;

label_0x176d04: ;

label_0x176c30: ;
label_0x176c3c: ;
label_0x176ce4: ;
    return (id)DYVal();
}

// [0x176d08..0x176d90]
- (void)applyConfiguredPositionAnimated:(BOOL)applyConfiguredPositionAnimated {
    DYVal r1, r2, r3, r4;
    DYVal v2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(railPositionMode));
    r3 = hook_or_fn_0x45a55c(r1, applyConfiguredPositionAnimated);
    if (r2 != 2) goto label_0x176d4c;
    goto label_0x176d78;

label_0x176d4c: ;
    if (!r2) goto label_0x176d6c;
    if (r2 != 1) goto label_0x176d78;
    goto label_0x176d70;

label_0x176d6c: ;

label_0x176d70: ;
    r4 = DYMsg(self, @selector(setRailOnLeft:), v2);
    DYMsg(self, @selector(applyBottomMode:animated:), 1, applyConfiguredPositionAnimated);
    return;

label_0x176d78: ;
    return;
}

// [0x176d90..0x17725c]
- (void)updateWithChats:(id)chats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x120, local_0x160, local_0x1e0, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(buildGroupsFromChats:), ((chats == 0) ? DYVal(NSArray0__struct ) : DYVal(chats)));
    r3 = DYMsg(r1, @selector(railPositionMode));
    r4 = DYMsg(r1, @selector(railDockedInList));
    r5 = DYMsg(r1, @selector(railSeparateRowCards));
    r6 = DYMsg(r1, @selector(railListGlassStyle));
    r7 = DYMsg(r1, @selector(railListFrostBlur));
    r8 = DYMsg(r1, @selector(railListFrostTone));
    r9 = DYMsg(r1, @selector(railSelectedStyle));
    r10 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithFormat:), @"P:%ld|D:%d|S:%d|M:%ld|FB:%ld|FT:%ld|H:%ld|");
    r11 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xe0), 16);
    if (!r11) goto label_0x17709c;

label_0x176e88: ;

label_0x176e8c: ;
    if ((*DYVal(v8)) == ((*DYVal(0x4059000000000000)))) goto label_0x176e9c;
    r12 = DYCallSDK(objc_enumerationMutation, r2);

label_0x176e9c: ;
    r13 = DYMsg(v8[0], @selector(groupId));
    r14 = DYMsg(r1, @selector(railCustomLabelForGroupId:), r13);
    r15 = DYMsg(v8[0], @selector(groupId));
    r16 = DYMsg(v8[0], @selector(name));
    r17 = DYMsg(v8[0], @selector(items));
    r18 = DYMsg(r17, @selector(count));
    r19 = DYMsg(v8[0], @selector(unread));
    r20 = DYMsg(r10, @selector(appendFormat:), @"%@:%@:%@:%lu:%ld|");
    r21 = DYMsg(v8[0], @selector(items));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1e0, 16);
    if (!r22) goto label_0x177070;

label_0x176f88: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x176f9c;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x176f9c: ;
    r24 = DYMsg(v8[0], @selector(identifier));
    r25 = DYMsg(v8[0], @selector(hasUnreadDot));
    r26 = DYMsg(v8[0], @selector(unreadCount));
    r27 = DYMsg(v8[0], @selector(title));
    r28 = DYMsg(v8[0], @selector(subtitle));
    r29 = DYMsg(v8[0], @selector(timeText));
    r30 = DYMsg(r10, @selector(appendFormat:), @"%@:%ld:%@:%@:%@;");
    if ((0 + 1) < r22) goto label_0x176f8c;
    r31 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x1e0, 16);
    if (r31) goto label_0x176f88;
    if ((0 + 1) < r11) goto label_0x176e8c;
    r32 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xe0), 16);
    if (r32) goto label_0x176e88;
    r33 = hook_or_fn_0x45a55c(r2, &local_0x120, (v29 - 0xe0));
    r34 = DYMsg(((r27 == 0) ? DYVal(@"" ) : DYVal(r27)), @selector(lastSignature));
    r35 = DYMsg(r10, @selector(isEqualToString:), ((r34 == 0) ? DYVal(@"" ) : DYVal(r34)));
    if (!r35) goto label_0x1770f4;
    r36 = DYMsg(((r27 == 0) ? DYVal(@"" ) : DYVal(r27)), @selector(bottomMode));
    if (r33 != r36) goto label_0x1770fc;
    goto label_0x177234;

label_0x1770fc: ;
    r37 = DYMsg(((r27 == 0) ? DYVal(@"" ) : DYVal(r27)), @selector(setLastSignature:), r10);
    r38 = DYMsg(((r27 == 0) ? DYVal(@"" ) : DYVal(r27)), @selector(setGroups:), r2);
    r39 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x160, 16);
    if (!r39) goto label_0x17719c;

label_0x177130: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x177140;
    r40 = DYCallSDK(objc_enumerationMutation, r2);

label_0x177140: ;
    r41 = DYMsg(v8[0], @selector(groupId));
    r42 = DYMsg(((r27 == 0) ? DYVal(@"" ) : DYVal(r27)), @selector(selectedGroupId));
    r43 = DYMsg(r41, @selector(isEqualToString:), ((r42 == 0) ? DYVal(@"" ) : DYVal(r42)));
    if ((r43 & 1)) goto label_0x1771d4;
    if ((0 + 1) < r39) goto label_0x177134;
    r44 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x160, 16);
    if (r44) goto label_0x177130;

label_0x17719c: ;
    r45 = DYMsg(r2, @selector(firstObject));
    r46 = DYMsg(r45, @selector(groupId));
    r47 = DYMsg(((r27 == 0) ? DYVal(@"" ) : DYVal(r27)), @selector(setSelectedGroupId:), r46);
    goto label_0x1771d8;

label_0x1771d4: ;
    r48 = DYMsg(((r27 == 0) ? DYVal(@"" ) : DYVal(r27)), @selector(applyConfiguredPositionAnimated:), 1);
    r49 = DYMsg(((r27 == 0) ? DYVal(@"" ) : DYVal(r27)), @selector(rebuild));
    r50 = DYMsg(((r27 == 0) ? DYVal(@"" ) : DYVal(r27)), @selector(floatingView));
    r51 = DYMsg(r50, @selector(reloadRail));
    r52 = DYMsg(((r27 == 0) ? DYVal(@"" ) : DYVal(r27)), @selector(onPreferredHeightChanged));
    if (!r52) goto label_0x177234;
    r53 = DYMsg(((r27 == 0) ? DYVal(@"" ) : DYVal(r27)), @selector(onPreferredHeightChanged));
    (r53[0x10])(r53, 1);
    return;
    if (stack_chk_guard != r53[0x10]) goto label_0x177258;
    return;

label_0x177258: ;

label_0x176f8c: ;
label_0x177070: ;
label_0x17709c: ;
label_0x1770f4: ;
label_0x177134: ;
label_0x1771d8: ;
label_0x177234: ;
    return;
}

// [0x17725c..0x177328]
- (NSInteger)selectedIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;

label_0x177280: ;
    r1 = DYMsg(self, @selector(groups));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(self, @selector(groups));
    if (0 >= r2) goto label_0x17730c;
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), 0);
    r5 = DYMsg(r4, @selector(groupId));
    r6 = DYMsg(self, @selector(selectedGroupId));
    r7 = DYMsg(r5, @selector(isEqualToString:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    if ((r7 & 1)) goto label_0x17731c;
    goto label_0x177280;

label_0x17730c: ;
    r8 = DYMsg(v0, @selector(count));

label_0x17731c: ;
    return ((r8 != 0) ? DYVal(0 ) : DYVal(0));
}

// [0x177328..0x177420]
- (double)preferredHeight {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(groups));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x177414;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(railListHeight));
    r5 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(self, @selector(previewHostView));
    if (!r7) goto label_0x177418;
    if (r4 < 0xf0) goto label_0x177418;
    goto label_0x177418;

label_0x177414: ;

label_0x177418: ;
    return d0;
}

// [0x177420..0x177470]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d2 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSRailGroupCardView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    if (d2 <= 0.0) goto label_0x177468;
    r3 = DYMsg(self, @selector(lastBuiltWidth));
    if (d0 <= 0.5) goto label_0x177468;
    r4 = DYMsg(self, @selector(rebuild));

label_0x177468: ;
    return;
}

// [0x177470..0x177490]
- (void)setGlassMode:(BOOL)glassMode {
    DYVal v0, v8, w2;
    if (self->_glassMode != glassMode) goto label_0x177488;
    return;

label_0x177488: ;
    v0[v8] = w2;
    DYMsg(v0, @selector(rebuild));
    return;
}

// [0x177490..0x1774d0]
- (void)reloadFromConfig {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(setLastSignature:), 0);
    r2 = DYMsg(self, @selector(applyConfiguredPositionAnimated:), 1);
    r3 = DYMsg(self, @selector(rebuild));
    r4 = DYMsg(self, @selector(floatingView));
    r5 = DYMsg(r4, @selector(reloadRail));
    return;
}

// [0x1774d0..0x17754c]
- (id)resolvedOverlayHostView {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(superview));
    if (!r1) goto label_0x17753c;
    r2 = DYMsg(r1, @selector(class));
    r3 = DYCallSDK(NSStringFromClass, r2);
    r4 = DYMsg(r3, @selector(isEqualToString:), @"TKKSMessageOverlayView");
    if (r4) goto label_0x177538;
    r5 = DYMsg(r1, @selector(superview));
    if (!r5) goto label_0x17753c;
    goto label_0x1774fc;

label_0x177538: ;
    return r5;

label_0x1774fc: ;
label_0x17753c: ;
    return (id)DYVal();
}

// [0x17754c..0x177600]
- (id)resolvedRailHostView {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(railDockedInList));
    if (!r2) goto label_0x17758c;
    goto label_0x1775f4;

label_0x17758c: ;
    r3 = DYMsg(v0, @selector(previewHostView));
    if (!r3) goto label_0x1775b8;
    r4 = DYMsg(self, @selector(previewHostView));
    goto label_0x1775f4;

label_0x1775b8: ;
    r5 = DYMsg(r4, @selector(resolvedOverlayHostView));
    if (!r5) goto label_0x1775dc;
    goto label_0x1775f0;

label_0x1775dc: ;
    r6 = DYMsg(r5, @selector(window));

label_0x1775f4: ;
    return r6;

label_0x1775f0: ;
    return (id)DYVal();
}

// [0x177600..0x1777bc]
- (void)applyBottomMode:(BOOL)applyBottomMode animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v3;
    r1 = DYMsg(self, @selector(bottomMode));
    r2 = DYMsg(self, @selector(setBottomMode:), applyBottomMode);
    r3 = DYMsg(self, @selector(floatingView));
    if (!r3) goto label_0x17773c;
    r4 = DYMsg(self, @selector(floatingView));
    r5 = DYMsg(r4, @selector(setBottomMode:), applyBottomMode);
    r6 = DYMsg(self, @selector(railOnLeft));
    r7 = DYMsg(self, @selector(floatingView));
    r8 = DYMsg(r7, @selector(setRailOnLeft:), r6);
    r9 = DYMsg(self, @selector(resolvedRailHostView));
    r10 = DYMsg(self, @selector(visibleOnScreen));
    if (!r10) goto label_0x177738;
    if (!r9) goto label_0x177738;
    r11 = DYMsg(self, @selector(floatingView));
    r12 = DYMsg(r11, @selector(superview));
    if (r12 == r9) goto label_0x1776f8;
    r13 = DYMsg(self, @selector(floatingView));
    r14 = DYMsg(r9, @selector(addSubview:), r13);

label_0x1776f8: ;
    r15 = DYMsg(self, @selector(floatingView));
    r16 = DYMsg(r9, @selector(bringSubviewToFront:), r15);
    r17 = DYMsg(self, @selector(floatingView));
    r18 = DYMsg(r17, @selector(layoutInHost:animated:), r9, v3);
    r19 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r20 = DYMsg(r19, @selector(railPositionMode));
    if ((applyBottomMode & 1)) goto label_0x17777c;
    if (r20 != 3) goto label_0x17777c;
    r21 = DYMsg(self, @selector(previewHostView));
    r22 = DYMsg(self, @selector(visibleOnScreen));
    if (!r22) goto label_0x1777a4;
    if (!(r21 == 0)) goto label_0x1777a4;
    DYMsg(self, @selector(startMotion));
    return;

label_0x1777a4: ;
    DYMsg(self, @selector(stopMotion));
    return;

label_0x177738: ;
label_0x17773c: ;
label_0x17777c: ;
    return;
}

// [0x1777bc..0x17787c]
- (id)currentRailPrefsSignature {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(railPositionMode));
    r3 = DYMsg(r1, @selector(railDockedInList));
    r4 = DYMsg(r1, @selector(railSeparateRowCards));
    r5 = DYMsg(r1, @selector(railListGlassStyle));
    r6 = DYMsg(r1, @selector(railListFrostBlur));
    r7 = DYMsg(r1, @selector(railListFrostTone));
    r8 = DYMsg(r1, @selector(railSelectedStyle));
    r9 = DYMsg(r1, @selector(railListHeight));
    r10 = hook_or_fn_0x45a55c(r9);
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld|%d|%d|%ld|%ld|%ld|%ld|%ld|%d");
    return r11;
}

// [0x17787c..0x1778c0]
- (void)defaultsDidChange:(id)defaultsDidChange {
    DYVal r1;
    DYVal local_0x0;
    DYVal v29;
    *(v29 - 0x18) = /* weak */ self;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, defaultsDidChange);
    return;
}

// [0x1778c0..0x177a54]
- (void)setCardVisibleOnScreen:(BOOL)cardVisibleOnScreen {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    self->_visibleOnScreen = cardVisibleOnScreen;
    if (!cardVisibleOnScreen) goto label_0x1779a8;
    r1 = DYMsg(self, @selector(currentRailPrefsSignature));
    r2 = DYMsg(self, @selector(setLastPrefsSignature:), r1);
    r3 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r4 = DYMsg(r3, @selector(removeObserver:name:object:), self, DYVal(NSUserDefaultsDidChangeNotification), 0);
    r5 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r6 = DYMsg(r5, @selector(addObserver:selector:name:object:), self, @selector(defaultsDidChange:), DYVal(NSUserDefaultsDidChangeNotification), 0);
    r7 = DYMsg(self, @selector(applyConfiguredPositionAnimated:), 0);
    r8 = DYMsg(self, @selector(attachFloatingViewIfNeeded));
    r9 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r10 = DYMsg(r9, @selector(railPositionMode));
    if (r10 != 3) goto label_0x177990;
    r11 = DYMsg(self, @selector(bottomMode));
    if (!r11) goto label_0x177a24;

label_0x177994: ;
    DYMsg(self, @selector(stopMotion));
    return;

label_0x1779a8: ;
    r12 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r13 = DYMsg(r12, @selector(removeObserver:name:object:), self, DYVal(NSUserDefaultsDidChangeNotification), 0);
    r14 = DYMsg(self, @selector(stopMotion));
    r15 = DYMsg(self, @selector(floatingView));
    r16 = DYMsg(r15, @selector(hidePreview));
    r17 = DYMsg(self, @selector(floatingView));
    r18 = DYMsg(r17, @selector(removeFromSuperview));
    DYMsg(self, @selector(setFloatingView:), 0);
    return;

label_0x177a24: ;
    r19 = DYMsg(self, @selector(previewHostView));
    if (r19) goto label_0x177994;
    DYMsg(self, @selector(startMotion));
    return;

label_0x177990: ;
    return;
}

// [0x177a54..0x177ad0]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSRailGroupCardView")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x177aa4;
    r3 = DYMsg(self, @selector(visibleOnScreen));
    if (!r3) goto label_0x177ac8;
    r4 = DYMsg(self, @selector(attachFloatingViewIfNeeded));
    goto label_0x177ac8;

label_0x177aa4: ;
    r5 = DYMsg(v0, @selector(stopMotion));
    r6 = DYMsg(self, @selector(floatingView));
    r7 = DYMsg(r6, @selector(removeFromSuperview));
    r8 = DYMsg(self, @selector(setFloatingView:), 0);

label_0x177ac8: ;
    return;
}

// [0x177ad0..0x177c38]
- (void)attachFloatingViewIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(resolvedRailHostView));
    if (!r1) goto label_0x177c2c;
    r2 = DYMsg(self, @selector(groups));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x177c2c;
    r4 = DYMsg(self, @selector(floatingView));
    if (r4) goto label_0x177b64;
    r5 = DYMsg(DYMsg(objc_getClass("TKKSRailFloatingView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(d0, d1, d2, d3));
    r6 = DYMsg(self, @selector(setFloatingView:), r5);
    r7 = DYMsg(self, @selector(floatingView));
    r8 = DYMsg(r7, @selector(setOwner:), self);
    r9 = DYMsg(self, @selector(bottomMode));
    r10 = DYMsg(self, @selector(floatingView));
    r11 = DYMsg(r10, @selector(setBottomMode:), r9);
    r12 = DYMsg(self, @selector(railOnLeft));
    r13 = DYMsg(self, @selector(floatingView));
    r14 = DYMsg(r13, @selector(setRailOnLeft:), r12);
    r15 = DYMsg(self, @selector(floatingView));
    r16 = DYMsg(r15, @selector(superview));
    if (r16 == r1) goto label_0x177bf0;
    r17 = DYMsg(self, @selector(floatingView));
    r18 = DYMsg(r1, @selector(addSubview:), r17);

label_0x177bf0: ;
    r19 = DYMsg(self, @selector(floatingView));
    r20 = DYMsg(r1, @selector(bringSubviewToFront:), r19);
    r21 = DYMsg(self, @selector(floatingView));
    r22 = DYMsg(r21, @selector(layoutInHost:animated:), r1, 0);

label_0x177c2c: ;
    return;

label_0x177b64: ;
    return;
}

// [0x177c38..0x177d84]
- (void)startMotion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x28;
    DYVal v2;
    r1 = DYMsg(self, @selector(bottomMode));
    if (!(r1 & 1)) goto label_0x177c60;

label_0x177c58: ;
    return;

label_0x177c60: ;
    r2 = DYMsg(self, @selector(motionManager));
    if (r2) goto label_0x177c90;
    r3 = DYMsg(DYMsg(objc_getClass("CMMotionManager"), @selector(alloc)), @selector(init));
    r4 = DYMsg(self, @selector(setMotionManager:), r3);

label_0x177c90: ;
    r5 = DYMsg(self, @selector(motionManager));
    r6 = DYMsg(r5, @selector(isDeviceMotionAvailable));
    if (!(r6 & 1)) goto label_0x177d64;
    r7 = DYMsg(self, @selector(motionManager));
    r8 = DYMsg(r7, @selector(isDeviceMotionActive));
    if ((r8 & 1)) goto label_0x177c58;
    r9 = DYMsg(self, @selector(motionManager));
    r10 = DYMsg(r9, @selector(setDeviceMotionUpdateInterval:), v2);
    *&local_0x28 = /* weak */ self;
    r11 = DYMsg(self, @selector(motionManager));
    r12 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r13 = DYMsg(r11, @selector(startDeviceMotionUpdatesToQueue:withHandler:), r12, &local_0x0);
    goto label_0x177c58;

label_0x177d64: ;
    return;
    goto label_0x177d7c;
    r14 = __Unwind_Resume((&local_0x0 + 0x20));

label_0x177d7c: ;
    return;
}

// [0x177d84..0x177db8]
- (void)stopMotion {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(motionManager));
    r2 = DYMsg(r1, @selector(stopDeviceMotionUpdates));
    DYMsg(self, @selector(setTiltCandidateSide:), 0);
    return;
}

// [0x177db8..0x178080]
- (void)handleTitleMenuFallbackTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x18, local_0x48;
    DYVal v0;
    r1 = DYMsg(self, @selector(groups));
    r2 = DYMsg(r1, @selector(count));
    if (r2 < 2) goto label_0x178058;
    r3 = DYMsg(self, @selector(nextResponder));
    if (!r3) goto label_0x177e34;

label_0x177e08: ;
    r4 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x177e5c;
    r6 = DYMsg(r3, @selector(nextResponder));
    if (r6) goto label_0x177e08;

label_0x177e34: ;
    r7 = DYMsg(self, @selector(window));
    r8 = DYMsg(r7, @selector(rootViewController));

label_0x177e5c: ;
    r9 = DYMsg(r8, @selector(presentedViewController));
    if (!r9) goto label_0x177ea4;
    r10 = DYMsg(r8, @selector(presentedViewController));
    r11 = DYMsg(r10, @selector(isBeingDismissed));
    if ((r11 & 1)) goto label_0x177ea4;
    r12 = DYMsg(r8, @selector(presentedViewController));
    goto label_0x177e54;

label_0x177ea4: ;
    if (!r8) goto label_0x178054;
    r13 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *&local_0x48 = /* weak */ self;
    r14 = DYMsg(self, @selector(selectedIndex));

label_0x177ed8: ;
    r15 = DYMsg(self, @selector(groups));
    r16 = DYMsg(r15, @selector(count));
    if (0 >= r16) goto label_0x178000;
    r17 = DYMsg(self, @selector(groups));
    r18 = DYMsg(r17, @selector(objectAtIndexedSubscript:), 0);
    r19 = DYMsg(r18, @selector(name));
    r20 = DYMsg(r18, @selector(items));
    r21 = DYMsg(r20, @selector(count));
    r22 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%@ (%lu)");
    r23 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r22, (r14 != 0), &local_0x18);
    r24 = DYMsg(r13, @selector(addObject:), r23);
    goto label_0x177ed8;

label_0x178000: ;
    r25 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r26 = DYMsg(r13, @selector(addObject:), r25);
    r27 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r8, @"folder", @"切换消息分组", 0, r13);

label_0x178058: ;
    return;
    goto label_0x178074;
    goto label_0x178078;
    goto label_0x178074;
    goto label_0x178074;

label_0x178074: ;
    r28 = __Unwind_Resume(v0);

label_0x177e54: ;
label_0x178054: ;
label_0x178078: ;
    return;
}

// [0x178080..0x178898]
- (void)rebuild {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115;
    DYVal local_0x38, local_0x68, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v0, v2, v3, v8;
    double d12 = 0.0, d2 = 0.0;
    r1 = DYMsg(self, @selector(listTableView));
    if (!r1) goto label_0x1780d8;
    r2 = DYMsg(self, @selector(listTableView));
    r3 = DYMsg(r2, @selector(contentOffset));
    r4 = DYMsg(self, @selector(setSavedListOffsetY:), v2);
    r5 = DYMsg(self, @selector(subviews));
    r6 = DYMsg(r5, @selector(copy));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (!r7) goto label_0x17813c;

label_0x178108: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x178118;
    r8 = DYCallSDK(objc_enumerationMutation, r6);

label_0x178118: ;
    r9 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r7) goto label_0x17810c;
    r10 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb0, 16);
    if (r10) goto label_0x178108;
    r11 = DYMsg(self, @selector(bounds));
    if (d2 <= 0.0) goto label_0x178158;
    r12 = DYMsg(self, @selector(bounds));
    goto label_0x178160;

label_0x178158: ;
    r13 = DYMsg(self, @selector(setLastBuiltWidth:), v2);
    r14 = DYMsg(self, @selector(groups));
    r15 = DYMsg(r14, @selector(count));
    if (((r15 == 0) & 1)) goto label_0x178848;
    r16 = DYMsg(self, @selector(selectedIndex));
    r17 = DYMsg(self, @selector(groups));
    r18 = DYMsg(r17, @selector(objectAtIndexedSubscript:), r16);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x174888);
    r20 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x174840);
    r21 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r22 = DYMsg(r21, @selector(setContentHorizontalAlignment:), 1);
    r23 = DYMsg(r18, @selector(name));
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ ▾");
    r25 = DYMsg(r21, @selector(setTitle:forState:), r24, 0);
    r26 = DYMsg(r21, @selector(setTitleColor:forState:), r19, 0);
    r27 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r19, 0);
    r28 = DYMsg(r21, @selector(titleLabel));
    r29 = DYMsg(r28, @selector(setFont:), r27);
    r30 = DYMsg(r21, @selector(titleLabel));
    r31 = DYMsg(r30, @selector(setLineBreakMode:), 4);
    r32 = DYMsg(r21, @selector(sizeThatFits:), 4);
    r33 = DYMsg(r21, @selector(setFrame:), CGRectMake(16, 8, d2, 38));
    r34 = DYMsg(self, @selector(groups));
    r35 = DYMsg(r34, @selector(count));
    r36 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r35);
    *&local_0x68 = /* weak */ self;

label_0x178338: ;
    r37 = DYMsg(self, @selector(groups));
    r38 = DYMsg(r37, @selector(count));
    if (!((0 < r38) & 1)) goto label_0x1784a0;
    r39 = DYMsg(self, @selector(groups));
    r40 = DYMsg(r39, @selector(objectAtIndexedSubscript:), 0);
    r41 = DYMsg(r40, @selector(unread));
    if (r41 < 1) goto label_0x1783d4;
    r42 = DYMsg(r40, @selector(items));
    r43 = DYMsg(r42, @selector(count));
    r44 = DYMsg(r40, @selector(unread));
    r45 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 个会话 · %ld 未读");
    goto label_0x178404;

label_0x1783d4: ;
    r46 = DYMsg(r40, @selector(items));
    r47 = DYMsg(r46, @selector(count));
    r48 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 个会话");

label_0x178404: ;
    r49 = DYMsg(r40, @selector(name));
    r50 = DYMsg(objc_getClass("UIAction"), @selector(actionWithTitle:image:identifier:handler:), r49, 0, 0, &local_0x38);
    r51 = hook_or_fn_0x038560(r49, 15, 0, 0);
    if (!r51) goto label_0x178474;
    r52 = DYMsg(r50, @selector(setSubtitle:), v0);

label_0x178474: ;
    r53 = DYMsg(r50, @selector(setState:), (r16 == 0));
    r54 = DYMsg(r36, @selector(addObject:), r50);
    goto label_0x178338;

label_0x1784a0: ;
    r55 = DYMsg(objc_getClass("UIMenu"), @selector(menuWithTitle:children:), @"切换分组", r36);
    r56 = DYMsg(r21, @selector(setMenu:), r55);
    r57 = DYMsg(r21, @selector(setShowsMenuAsPrimaryAction:), 1);
    r58 = DYMsg(self, @selector(addSubview:), r21);
    r59 = DYMsg(r18, @selector(unread));
    r60 = DYMsg(r18, @selector(items));
    r61 = DYMsg(r60, @selector(count));
    r62 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld 条未读 · %lu 个会话");
    r63 = hook_or_fn_0x174704(r62, r20, @"%ld 条未读 · %lu 个会话", r36);
    r64 = DYMsg(r63, @selector(setFrame:), CGRectMake(16, 48, d2, 18));
    r65 = DYMsg(self, @selector(addSubview:), r63);
    r66 = DYMsg(self, @selector(bottomMode));
    if ((r66 & 1)) goto label_0x1785a8;
    r67 = DYMsg(self, @selector(railOnLeft));
    r68 = DYMsg(self, @selector(preferredHeight));
    r69 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r70 = DYMsg(r69, @selector(railSeparateRowCards));
    r71 = DYMsg(r69, @selector(railListGlassStyle));
    r72 = DYMsg(r69, @selector(railListFrostBlur));
    r73 = DYMsg(r69, @selector(railListFrostTone));
    r74 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake((d12 + -80), 74, d2, 18));
    r75 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r76 = DYMsg(r74, @selector(setBackgroundColor:), r75);
    r77 = DYMsg(r74, @selector(layer));
    r78 = DYMsg(r77, @selector(setCornerRadius:), 24);
    r79 = DYMsg(r74, @selector(layer));
    r80 = DYMsg(r79, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r81 = DYMsg(r74, @selector(setClipsToBounds:), 1);
    r82 = DYMsg(self, @selector(addSubview:), r74);
    if ((kCACornerCurveContinuous & 1)) goto label_0x1786f4;
    r83 = DYMsg(r18, @selector(items));
    r84 = DYMsg(r83, @selector(count));
    if (((r84 == 0) & 1)) goto label_0x1786f4;
    r85 = hook_or_fn_0x174418(r71, r73, r74, r36);
    if (!r85) goto label_0x1786f0;
    r86 = DYMsg(r74, @selector(bounds));
    r87 = DYMsg(r85, @selector(setFrame:), CGRectMake(24, 20, d2, 18));
    r88 = DYMsg(r74, @selector(addSubview:), r85);

label_0x1786f4: ;
    r89 = DYMsg(r74, @selector(bounds));
    r90 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 0, v3);
    r91 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r92 = DYMsg(r90, @selector(setBackgroundColor:), r91);
    r93 = DYMsg(r90, @selector(setSeparatorStyle:), 0);
    r94 = DYMsg(r90, @selector(setShowsVerticalScrollIndicator:), 1);
    r95 = DYMsg(r90, @selector(setAlwaysBounceVertical:), 1);
    r96 = DYMsg(self, @selector(bottomMode));
    r97 = DYMsg(r90, @selector(setContentInset:), 1);
    r98 = DYMsg(r90, @selector(setEstimatedRowHeight:), 1);
    r99 = DYMsg(r90, @selector(setEstimatedSectionHeaderHeight:), 1);
    r100 = DYMsg(r90, @selector(setEstimatedSectionFooterHeight:), 1);
    r101 = DYMsg(r90, @selector(setDataSource:), self);
    r102 = DYMsg(r90, @selector(setDelegate:), self);
    r103 = DYMsg(objc_getClass("TKKSRailChatCell"), @selector(class));
    r104 = DYMsg(r90, @selector(registerClass:forCellReuseIdentifier:), r103, @"TKKSRailChatCell");
    r105 = DYMsg(r74, @selector(addSubview:), r90);
    r106 = DYMsg(self, @selector(setListTableView:), r90);
    r107 = DYMsg(r90, @selector(reloadData));
    r108 = DYMsg(r90, @selector(layoutIfNeeded));
    r109 = DYMsg(r90, @selector(contentSize));
    r110 = DYMsg(r90, @selector(bounds));
    r111 = DYMsg(self, @selector(savedListOffsetY));
    r112 = DYMsg(r90, @selector(setContentOffset:), r90);
    r113 = DYMsg(self, @selector(visibleOnScreen));
    if (!r113) goto label_0x178828;
    r114 = DYMsg(self, @selector(attachFloatingViewIfNeeded));
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x178858;
    return;

label_0x178858: ;
    goto label_0x178884;
    goto label_0x178888;
    goto label_0x178884;
    goto label_0x178884;
    goto label_0x178884;
    goto label_0x178888;

label_0x178884: ;
    goto label_0x178894;
    r115 = __Unwind_Resume(&local_0x68);

label_0x1780d8: ;
label_0x17810c: ;
label_0x17813c: ;
label_0x178160: ;
label_0x1785a8: ;
label_0x1786f0: ;
label_0x178828: ;
label_0x178848: ;
label_0x178888: ;
label_0x178894: ;
    return;
}

// [0x178898..0x178928]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v0;
    r1 = DYMsg(self, @selector(selectedIndex));
    if (((r1 >> 63) & 1)) goto label_0x17891c;
    r2 = DYMsg(self, @selector(groups));
    r3 = DYMsg(r2, @selector(count));
    if (r1 >= r3) goto label_0x17891c;
    r4 = DYMsg(self, @selector(groups));
    r5 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r1);
    r6 = DYMsg(r5, @selector(items));
    r7 = DYMsg(r6, @selector(count));
    goto label_0x178920;

label_0x17891c: ;

label_0x178920: ;
    return v0;
}

// [0x178928..0x178978]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(railSeparateRowCards));
    return 70;
}

// [0x178978..0x178b08]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x38, local_0x8;
    DYVal v7;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"TKKSRailChatCell", cellForRowAtIndexPath);
    r2 = DYMsg(self, @selector(selectedIndex));
    if (((r2 >> 63) & 1)) goto label_0x178ae8;
    r3 = DYMsg(self, @selector(groups));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x178ae8;
    r5 = DYMsg(self, @selector(groups));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r2);
    r7 = DYMsg(r6, @selector(items));
    r8 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (((r8 >> 63) & 1)) goto label_0x178ae4;
    r9 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r10 = DYMsg(r7, @selector(count));
    if (r9 >= r10) goto label_0x178ae4;
    r11 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r12 = DYMsg(r7, @selector(objectAtIndexedSubscript:), r11);
    r13 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r14 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r15 = DYMsg(r13, @selector(railSeparateRowCards));
    r16 = DYMsg(r13, @selector(railListGlassStyle));
    r17 = DYMsg(r13, @selector(railListFrostBlur));
    r18 = DYMsg(r13, @selector(railListFrostTone));
    r19 = DYMsg(r1, @selector(configureWithItem:index:separate:listMat:frostBlur:frostTone:), r12, r14, r15, r16, r18, v7);
    *&local_0x38 = /* weak */ self;
    r20 = DYMsg(r1, @selector(setOnLongPress:), &local_0x8);
    return r1;
    r21 = __Unwind_Resume(r1, &local_0x38, &local_0x8, r14);

label_0x178ae4: ;
label_0x178ae8: ;
    return (id)DYVal();
}

// [0x178b08..0x178c04]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(selectedIndex));
    if (((r2 >> 63) & 1)) goto label_0x178bf8;
    r3 = DYMsg(self, @selector(groups));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x178bf8;
    r5 = DYMsg(self, @selector(groups));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r2);
    r7 = DYMsg(r6, @selector(items));
    r8 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (((r8 >> 63) & 1)) goto label_0x178bf4;
    r9 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r10 = DYMsg(r7, @selector(count));
    if (r9 >= r10) goto label_0x178bf4;
    r11 = DYMsg(self, @selector(onSelectChatItem));
    if (!r11) goto label_0x178bf4;
    r12 = DYMsg(self, @selector(onSelectChatItem));
    r13 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r14 = DYMsg(r7, @selector(objectAtIndexedSubscript:), r13);
    r15 = (r12[0x10])(r12, r14, r13, 1);

label_0x178bf8: ;
    return;

label_0x178bf4: ;
    return;
}

// [0x178c04..0x178c08]
- (void)previewGroupAtIndex:(NSInteger)previewGroupAtIndex {
    return;
}

// [0x178c08..0x178d18]
- (void)selectGroupAtIndex:(NSInteger)selectGroupAtIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    if (((selectGroupAtIndex >> 63) & 1)) goto label_0x178c48;
    r1 = DYMsg(self, @selector(groups));
    r2 = DYMsg(r1, @selector(count));
    if (selectGroupAtIndex >= r2) goto label_0x178c48;
    r3 = DYMsg(self, @selector(selectedIndex));
    if (selectGroupAtIndex != r3) goto label_0x178c50;

label_0x178c48: ;
    return;

label_0x178c50: ;
    r4 = DYMsg(self, @selector(groups));
    r5 = DYMsg(r4, @selector(objectAtIndexedSubscript:), selectGroupAtIndex);
    r6 = DYMsg(r5, @selector(groupId));
    r7 = DYMsg(self, @selector(setSelectedGroupId:), r6);
    r8 = DYMsg(self, @selector(setSavedListOffsetY:), r6);
    r9 = DYMsg(objc_getClass("CATransition"), @selector(animation));
    r10 = DYMsg(r9, @selector(setType:), DYVal(kCATransitionFade));
    r11 = DYMsg(r9, @selector(setDuration:), DYVal(kCATransitionFade));
    r12 = DYMsg(self, @selector(layer));
    r13 = DYMsg(r12, @selector(addAnimation:forKey:), r9, @"tkksRailSwitch");
    r14 = DYMsg(self, @selector(rebuild));
    r15 = DYMsg(self, @selector(floatingView));
    r16 = DYMsg(r15, @selector(reloadRail));
    return;
}

// [0x178d18..0x178de8]
- (void)rowTapped:(id)rowTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(selectedIndex));
    if (((r1 >> 63) & 1)) goto label_0x178ddc;
    r2 = DYMsg(self, @selector(groups));
    r3 = DYMsg(r2, @selector(objectAtIndexedSubscript:), r1);
    r4 = DYMsg(r3, @selector(items));
    r5 = DYMsg(rowTapped, @selector(tag));
    if (((r5 >> 63) & 1)) goto label_0x178dd8;
    r6 = DYMsg(rowTapped, @selector(tag));
    r7 = DYMsg(r4, @selector(count));
    if (r6 >= r7) goto label_0x178dd8;
    r8 = DYMsg(self, @selector(onSelectChatItem));
    if (!r8) goto label_0x178dd8;
    r9 = DYMsg(self, @selector(onSelectChatItem));
    r10 = DYMsg(rowTapped, @selector(tag));
    r11 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r10);
    r12 = (r9[0x10])(r9, r11, r10);

label_0x178ddc: ;
    return;

label_0x178dd8: ;
    return;
}

// [0x178de8..0x178f14]
- (void)rowLongPressed:(id)rowLongPressed {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(rowLongPressed, @selector(state));
    if (r1 != 1) goto label_0x178f08;
    r2 = DYMsg(self, @selector(selectedIndex));
    if (((r2 >> 63) & 1)) goto label_0x178f08;
    r3 = DYMsg(self, @selector(groups));
    r4 = DYMsg(r3, @selector(objectAtIndexedSubscript:), r2);
    r5 = DYMsg(r4, @selector(items));
    r6 = DYMsg(rowLongPressed, @selector(view));
    r7 = DYMsg(r6, @selector(tag));
    if (((r7 >> 63) & 1)) goto label_0x178f04;
    r8 = DYMsg(r5, @selector(count));
    if (r7 >= r8) goto label_0x178f04;
    r9 = DYMsg(DYMsg(objc_getClass("UIImpactFeedbackGenerator"), @selector(alloc)), @selector(initWithStyle:), 1);
    r10 = DYMsg(r9, @selector(impactOccurred));
    r11 = DYMsg(self, @selector(onLongPressChatItem));
    if (!r11) goto label_0x178f00;
    r12 = DYMsg(self, @selector(onLongPressChatItem));
    r13 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r7);
    r14 = DYMsg(rowLongPressed, @selector(view));
    r15 = DYMsg(rowLongPressed, @selector(view));
    r16 = DYMsg(rowLongPressed, @selector(locationInView:), r15);
    r17 = (r12[0x10])(r12, r13, r14);

label_0x178f08: ;
    return;

label_0x178f00: ;
label_0x178f04: ;
    return;
}

// [0x178f14..0x178f20]
- (id /* block */)onSelectChatItem {
    return self->_onSelectChatItem;
}

// [0x178f20..0x178f2c]
- (void)setOnSelectChatItem:(id /* block */)onSelectChatItem {
    self->_onSelectChatItem = onSelectChatItem;
    return;
}

// [0x178f2c..0x178f38]
- (id /* block */)onLongPressChatItem {
    return self->_onLongPressChatItem;
}

// [0x178f38..0x178f44]
- (void)setOnLongPressChatItem:(id /* block */)onLongPressChatItem {
    self->_onLongPressChatItem = onLongPressChatItem;
    return;
}

// [0x178f44..0x178f50]
- (id /* block */)onPreferredHeightChanged {
    return self->_onPreferredHeightChanged;
}

// [0x178f50..0x178f5c]
- (void)setOnPreferredHeightChanged:(id /* block */)onPreferredHeightChanged {
    self->_onPreferredHeightChanged = onPreferredHeightChanged;
    return;
}

// [0x178f5c..0x178f68]
- (BOOL)glassMode {
    return self->_glassMode;
}

// [0x178f68..0x178f84]
- (id)previewHostView {
    return self->_previewHostView;
}

// [0x178f84..0x178f94]
- (void)setPreviewHostView:(id)previewHostView {
    self->_previewHostView = previewHostView;
    return;
}

// [0x178f94..0x178fa0]
- (id)groups {
    return self->_groups;
}

// [0x178fa0..0x178fcc]
- (void)setGroups:(id)groups {
    self->_groups = groups;
    return;
}

// [0x178fcc..0x178fd8]
- (id)selectedGroupId {
    return self->_selectedGroupId;
}

// [0x178fd8..0x178fe4]
- (void)setSelectedGroupId:(id)selectedGroupId {
    self->_selectedGroupId = selectedGroupId;
    return;
}

// [0x178fe4..0x178ff0]
- (id)lastSignature {
    return self->_lastSignature;
}

// [0x178ff0..0x178ffc]
- (void)setLastSignature:(id)lastSignature {
    self->_lastSignature = lastSignature;
    return;
}

// [0x178ffc..0x179008]
- (id)lastPrefsSignature {
    return self->_lastPrefsSignature;
}

// [0x179008..0x179014]
- (void)setLastPrefsSignature:(id)lastPrefsSignature {
    self->_lastPrefsSignature = lastPrefsSignature;
    return;
}

// [0x179014..0x179020]
- (double)lastBuiltWidth {
    return self->_lastBuiltWidth;
}

// [0x179020..0x17902c]
- (void)setLastBuiltWidth:(double)lastBuiltWidth {
    self->_lastBuiltWidth = lastBuiltWidth;
    return;
}

// [0x17902c..0x179048]
- (id)listTableView {
    return self->_listTableView;
}

// [0x179048..0x179058]
- (void)setListTableView:(id)listTableView {
    self->_listTableView = listTableView;
    return;
}

// [0x179058..0x179064]
- (double)savedListOffsetY {
    return self->_savedListOffsetY;
}

// [0x179064..0x179070]
- (void)setSavedListOffsetY:(double)savedListOffsetY {
    self->_savedListOffsetY = savedListOffsetY;
    return;
}

// [0x179070..0x17907c]
- (id)floatingView {
    return self->_floatingView;
}

// [0x17907c..0x1790a8]
- (void)setFloatingView:(id)floatingView {
    self->_floatingView = floatingView;
    return;
}

// [0x1790a8..0x1790b4]
- (BOOL)visibleOnScreen {
    return self->_visibleOnScreen;
}

// [0x1790b4..0x1790c0]
- (void)setVisibleOnScreen:(BOOL)visibleOnScreen {
    self->_visibleOnScreen = visibleOnScreen;
    return;
}

// [0x1790c0..0x1790cc]
- (BOOL)bottomMode {
    return self->_bottomMode;
}

// [0x1790cc..0x1790d8]
- (void)setBottomMode:(BOOL)bottomMode {
    self->_bottomMode = bottomMode;
    return;
}

// [0x1790d8..0x1790e4]
- (BOOL)railOnLeft {
    return self->_railOnLeft;
}

// [0x1790e4..0x1790f0]
- (void)setRailOnLeft:(BOOL)railOnLeft {
    self->_railOnLeft = railOnLeft;
    return;
}

// [0x1790f0..0x1790fc]
- (id)motionManager {
    return self->_motionManager;
}

// [0x1790fc..0x179128]
- (void)setMotionManager:(id)motionManager {
    self->_motionManager = motionManager;
    return;
}

// [0x179128..0x179134]
- (double)tiltCandidateSince {
    return self->_tiltCandidateSince;
}

// [0x179134..0x179140]
- (void)setTiltCandidateSince:(double)tiltCandidateSince {
    self->_tiltCandidateSince = tiltCandidateSince;
    return;
}

// [0x179140..0x17914c]
- (NSInteger)tiltCandidateSide {
    return self->_tiltCandidateSide;
}

// [0x17914c..0x179158]
- (void)setTiltCandidateSide:(NSInteger)tiltCandidateSide {
    self->_tiltCandidateSide = tiltCandidateSide;
    return;
}


@end
