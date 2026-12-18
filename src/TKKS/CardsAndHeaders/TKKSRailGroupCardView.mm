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
    return [arg0[0x20] setCenter:arg2];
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
    r1 = [(id)*(arg0 + 0x28) onLongPressChatItem];
    if (!r1) goto label_0x179214;
    r2 = [(id)*(arg0 + 0x28) onLongPressChatItem];
    return (r2[0x10])(r2, arg0[0x20], arg1, arg3);

label_0x179214: ;
    return arg1;
}

// [0x179220..0x179244]
DYVal hook_or_fn_0x179220(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) selectGroupAtIndex:arg0[0x28]];
    return *(arg0 + 0x20);
}

// [0x179244..0x179268]
DYVal hook_or_fn_0x179244(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) selectGroupAtIndex:arg0[0x28]];
    return *(arg0 + 0x20);
}

// [0x179268..0x17940c] // Refs: NSDate, UIImpactFeedbackGenerator
DYVal hook_or_fn_0x179268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    double d0 = 0.0, d10 = 0.0, d8 = 0.0, d9 = 0.0;
    if (!arg1) goto label_0x1793e8;
    if (!*(arg0 + 0x20)) goto label_0x1793e8;
    r1 = [(id)*(arg0 + 0x20) bottomMode];
    if ((r1 & 1)) goto label_0x1793e8;
    r2 = [(id)*(arg0 + 0x20) visibleOnScreen];
    if (!r2) goto label_0x1793e8;
    r3 = [(id)arg1 gravity];
    if (d0 <= -0.35) goto label_0x1792c8;
    goto label_0x1792ec;

label_0x1792c8: ;
    if (d8 <= 0.35) goto label_0x1792e4;
    goto label_0x1792ec;

label_0x1792e4: ;

label_0x1792ec: ;
    r4 = [NSDate timeIntervalSinceReferenceDate];
    if (1) goto label_0x1793e0;
    r5 = [(id)*(arg0 + 0x20) railOnLeft];
    if (!(@selector(iconOnlyMode) & 1)) goto label_0x1793e0;
    r6 = [(id)*(arg0 + 0x20) tiltCandidateSide];
    if (r6 != 0) goto label_0x1793f8;
    r7 = [(id)*(arg0 + 0x20) tiltCandidateSince];
    if ((d9 - d0) < 0.6) goto label_0x1793e8;
    r8 = [(id)*(arg0 + 0x20) setTiltCandidateSide:0];
    r9 = [(id)*(arg0 + 0x20) setRailOnLeft:(d8 > d10)];
    r10 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r11 = [(id)r10 impactOccurred];
    r12 = [(id)*(arg0 + 0x20) resolvedRailHostView];
    r13 = [(id)*(arg0 + 0x20) floatingView];
    if (!r13) goto label_0x1793d0;
    if (!r12) goto label_0x1793d0;
    r14 = [(id)*(arg0 + 0x20) railOnLeft];
    r15 = [(id)*(arg0 + 0x20) floatingView];
    r16 = [(id)r15 setRailOnLeft:r14];
    r17 = [(id)*(arg0 + 0x20) floatingView];
    r18 = [(id)r17 layoutInHost:r12 animated:1];
    r19 = [(id)*(arg0 + 0x20) rebuild];
    goto label_0x1793e8;
    r20 = [(id)*(arg0 + 0x20) setTiltCandidateSide:0];
    return arg1;
    r21 = [(id)*(arg0 + 0x20) setTiltCandidateSide:r10];
    r22 = [(id)*(arg0 + 0x20) setTiltCandidateSince:r10];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x176ac8;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r1->_groups = NSArray0__struct;
    r1->_glassMode = 1;
    r1->_railOnLeft = 0;

label_0x176ac8: ;
    return r1;
}

// [0x176ad4..0x176b94]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x18;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self->_motionManager stopDeviceMotionUpdates];
    self->_floatingView = 0;
    if (!self->_floatingView) goto label_0x176b70;
    r4 = [NSThread isMainThread];
    if (!r4) goto label_0x176b44;
    r5 = [self->_floatingView removeFromSuperview];
    goto label_0x176b70;
    r6 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x18, self);
    r7 = [super dealloc];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 buildOrderedMessageGroupsFromChats:buildGroupsFromChats includeAllGroup:1 style:3];
    r3 = [(id)r2 count];
    r4 = [NSMutableArray arrayWithCapacity:r3];
    r5 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r5) goto label_0x176ce4;

label_0x176c2c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x176c3c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r7 = [[TKKSRailGroup alloc] init];
    r8 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r9 = [(id)r7 setGroupId:r8];
    r10 = [(*v8)[0] objectForKeyedSubscript:@"name"];
    r11 = [(id)r7 setName:r10];
    r12 = [(*v8)[0] objectForKeyedSubscript:@"items"];
    r13 = [(id)r7 setItems:r12];
    r14 = [(*v8)[0] objectForKeyedSubscript:@"unread"];
    r15 = [(id)r14 integerValue];
    r16 = [(id)r7 setUnread:r15];
    r17 = [(id)r4 addObject:r7];
    if ((0 + 1) < r5) goto label_0x176c30;
    r18 = [(id)r2 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r18) goto label_0x176c2c;
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x176d04;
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 railPositionMode];
    r3 = hook_or_fn_0x45a55c(r1, applyConfiguredPositionAnimated);
    if (r2 != 2) goto label_0x176d4c;
    goto label_0x176d78;

label_0x176d4c: ;
    if (!r2) goto label_0x176d6c;
    if (r2 != 1) goto label_0x176d78;
    goto label_0x176d70;

label_0x176d6c: ;

label_0x176d70: ;
    r4 = [self setRailOnLeft:v2];
    [self applyBottomMode:1 animated:applyConfiguredPositionAnimated];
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
    r1 = [TKKSConfig shared];
    r2 = [self buildGroupsFromChats:((chats == 0) ? NSArray0__struct : chats)];
    r3 = [(id)r1 railPositionMode];
    r4 = [(id)r1 railDockedInList];
    r5 = [(id)r1 railSeparateRowCards];
    r6 = [(id)r1 railListGlassStyle];
    r7 = [(id)r1 railListFrostBlur];
    r8 = [(id)r1 railListFrostTone];
    r9 = [(id)r1 railSelectedStyle];
    r10 = [NSMutableString stringWithFormat:@"P:%ld|D:%d|S:%d|M:%ld|FB:%ld|FT:%ld|H:%ld|"];
    r11 = [(id)r2 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xe0) count:16];
    if (!r11) goto label_0x17709c;

label_0x176e88: ;

label_0x176e8c: ;
    if ((*v8) == (*0x4059000000000000)) goto label_0x176e9c;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x176e9c: ;
    r13 = [v8[0] groupId];
    r14 = [(id)r1 railCustomLabelForGroupId:r13];
    r15 = [v8[0] groupId];
    r16 = [v8[0] name];
    r17 = [v8[0] items];
    r18 = [(id)r17 count];
    r19 = [v8[0] unread];
    r20 = [(id)r10 appendFormat:@"%@:%@:%@:%lu:%ld|"];
    r21 = [v8[0] items];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0xe0 objects:&local_0x1e0 count:16];
    if (!r22) goto label_0x177070;

label_0x176f88: ;
    if ((*v8) == (*v8)) goto label_0x176f9c;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x176f9c: ;
    r24 = [v8[0] identifier];
    r25 = [v8[0] hasUnreadDot];
    r26 = [v8[0] unreadCount];
    r27 = [v8[0] title];
    r28 = [v8[0] subtitle];
    r29 = [v8[0] timeText];
    r30 = [(id)r10 appendFormat:@"%@:%ld:%@:%@:%@;"];
    if ((0 + 1) < r22) goto label_0x176f8c;
    r31 = [(id)r21 countByEnumeratingWithState:&local_0xe0 objects:&local_0x1e0 count:16];
    if (r31) goto label_0x176f88;
    if ((0 + 1) < r11) goto label_0x176e8c;
    r32 = [(id)r2 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xe0) count:16];
    if (r32) goto label_0x176e88;
    r33 = hook_or_fn_0x45a55c(r2, &local_0x120, (v29 - 0xe0));
    r34 = [((r27 == 0) ? @"" : r27) lastSignature];
    r35 = [(id)r10 isEqualToString:((r34 == 0) ? @"" : r34)];
    if (!r35) goto label_0x1770f4;
    r36 = [((r27 == 0) ? @"" : r27) bottomMode];
    if (r33 != r36) goto label_0x1770fc;
    goto label_0x177234;

label_0x1770fc: ;
    r37 = [((r27 == 0) ? @"" : r27) setLastSignature:r10];
    r38 = [((r27 == 0) ? @"" : r27) setGroups:r2];
    r39 = [(id)r2 countByEnumeratingWithState:&local_0xa0 objects:&local_0x160 count:16];
    if (!r39) goto label_0x17719c;

label_0x177130: ;
    if ((*v8) == (*v8)) goto label_0x177140;
    r40 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x177140: ;
    r41 = [v8[0] groupId];
    r42 = [((r27 == 0) ? @"" : r27) selectedGroupId];
    r43 = [(id)r41 isEqualToString:((r42 == 0) ? @"" : r42)];
    if ((r43 & 1)) goto label_0x1771d4;
    if ((0 + 1) < r39) goto label_0x177134;
    r44 = [(id)r2 countByEnumeratingWithState:&local_0xa0 objects:&local_0x160 count:16];
    if (r44) goto label_0x177130;

label_0x17719c: ;
    r45 = [(id)r2 firstObject];
    r46 = [(id)r45 groupId];
    r47 = [((r27 == 0) ? @"" : r27) setSelectedGroupId:r46];
    goto label_0x1771d8;

label_0x1771d4: ;
    r48 = [((r27 == 0) ? @"" : r27) applyConfiguredPositionAnimated:1];
    r49 = [((r27 == 0) ? @"" : r27) rebuild];
    r50 = [((r27 == 0) ? @"" : r27) floatingView];
    r51 = [(id)r50 reloadRail];
    r52 = [((r27 == 0) ? @"" : r27) onPreferredHeightChanged];
    if (!r52) goto label_0x177234;
    r53 = [((r27 == 0) ? @"" : r27) onPreferredHeightChanged];
    (r53[0x10])(r53, 1);
    return;
    if ((*stack_chk_guard) != r53[0x10]) goto label_0x177258;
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
    r1 = [self groups];
    r2 = [(id)r1 count];
    r3 = [self groups];
    if (0 >= r2) goto label_0x17730c;
    r4 = [(id)r3 objectAtIndexedSubscript:0];
    r5 = [(id)r4 groupId];
    r6 = [self selectedGroupId];
    r7 = [(id)r5 isEqualToString:((r6 == 0) ? @"" : r6)];
    if ((r7 & 1)) goto label_0x17731c;
    goto label_0x177280;

label_0x17730c: ;
    r8 = [(id)v0 count];

label_0x17731c: ;
    return ((r8 != 0) ? 0 : 0);
}

// [0x177328..0x177420]
- (double)preferredHeight {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    r1 = [self groups];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x177414;
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 railListHeight];
    r5 = UIScreen.mainScreen;
    r6 = [(id)r5 bounds];
    r7 = [self previewHostView];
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    if (d2 <= 0.0) goto label_0x177468;
    r3 = [self lastBuiltWidth];
    if (d0 <= 0.5) goto label_0x177468;
    r4 = [self rebuild];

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
    [(id)v0 rebuild];
    return;
}

// [0x177490..0x1774d0]
- (void)reloadFromConfig {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self setLastSignature:0];
    r2 = [self applyConfiguredPositionAnimated:1];
    r3 = [self rebuild];
    r4 = [self floatingView];
    r5 = [(id)r4 reloadRail];
    return;
}

// [0x1774d0..0x17754c]
- (id)resolvedOverlayHostView {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self superview];
    if (!r1) goto label_0x17753c;
    r2 = [(id)r1 class];
    r3 = DY_SDK_CALL(NSStringFromClass, r2);
    r4 = [(id)r3 isEqualToString:@"TKKSMessageOverlayView"];
    if (r4) goto label_0x177538;
    r5 = [(id)r1 superview];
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
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 railDockedInList];
    if (!r2) goto label_0x17758c;
    goto label_0x1775f4;

label_0x17758c: ;
    r3 = [(id)v0 previewHostView];
    if (!r3) goto label_0x1775b8;
    r4 = [self previewHostView];
    goto label_0x1775f4;

label_0x1775b8: ;
    r5 = [(id)r4 resolvedOverlayHostView];
    if (!r5) goto label_0x1775dc;
    goto label_0x1775f0;

label_0x1775dc: ;
    r6 = [(id)r5 window];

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
    r1 = [self bottomMode];
    r2 = [self setBottomMode:applyBottomMode];
    r3 = [self floatingView];
    if (!r3) goto label_0x17773c;
    r4 = [self floatingView];
    r5 = [(id)r4 setBottomMode:applyBottomMode];
    r6 = [self railOnLeft];
    r7 = [self floatingView];
    r8 = [(id)r7 setRailOnLeft:r6];
    r9 = [self resolvedRailHostView];
    r10 = [self visibleOnScreen];
    if (!r10) goto label_0x177738;
    if (!r9) goto label_0x177738;
    r11 = [self floatingView];
    r12 = [(id)r11 superview];
    if (r12 == r9) goto label_0x1776f8;
    r13 = [self floatingView];
    r14 = [(id)r9 addSubview:r13];

label_0x1776f8: ;
    r15 = [self floatingView];
    r16 = [(id)r9 bringSubviewToFront:r15];
    r17 = [self floatingView];
    r18 = [(id)r17 layoutInHost:r9 animated:v3];
    r19 = [TKKSConfig shared];
    r20 = [(id)r19 railPositionMode];
    if ((applyBottomMode & 1)) goto label_0x17777c;
    if (r20 != 3) goto label_0x17777c;
    r21 = [self previewHostView];
    r22 = [self visibleOnScreen];
    if (!r22) goto label_0x1777a4;
    if (!(r21 == 0)) goto label_0x1777a4;
    [self startMotion];
    return;

label_0x1777a4: ;
    [self stopMotion];
    return;

label_0x177738: ;
label_0x17773c: ;
label_0x17777c: ;
    return;
}

// [0x1777bc..0x17787c]
- (id)currentRailPrefsSignature {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 railPositionMode];
    r3 = [(id)r1 railDockedInList];
    r4 = [(id)r1 railSeparateRowCards];
    r5 = [(id)r1 railListGlassStyle];
    r6 = [(id)r1 railListFrostBlur];
    r7 = [(id)r1 railListFrostTone];
    r8 = [(id)r1 railSelectedStyle];
    r9 = [(id)r1 railListHeight];
    r10 = hook_or_fn_0x45a55c(r9);
    r11 = [NSString stringWithFormat:@"%ld|%d|%d|%ld|%ld|%ld|%ld|%ld|%d"];
    return r11;
}

// [0x17787c..0x1778c0]
- (void)defaultsDidChange:(id)defaultsDidChange {
    DYVal r1;
    DYVal local_0x0;
    DYVal v29;
    *(v29 - 0x18) = /* weak */ self;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, defaultsDidChange);
    return;
}

// [0x1778c0..0x177a54]
- (void)setCardVisibleOnScreen:(BOOL)cardVisibleOnScreen {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    self->_visibleOnScreen = cardVisibleOnScreen;
    if (!cardVisibleOnScreen) goto label_0x1779a8;
    r1 = [self currentRailPrefsSignature];
    r2 = [self setLastPrefsSignature:r1];
    r3 = NSNotificationCenter.defaultCenter;
    r4 = [(id)r3 removeObserver:self name:(*NSUserDefaultsDidChangeNotification) object:0];
    r5 = NSNotificationCenter.defaultCenter;
    r6 = [(id)r5 addObserver:self selector:@selector(defaultsDidChange:) name:(*NSUserDefaultsDidChangeNotification) object:0];
    r7 = [self applyConfiguredPositionAnimated:0];
    r8 = [self attachFloatingViewIfNeeded];
    r9 = [TKKSConfig shared];
    r10 = [(id)r9 railPositionMode];
    if (r10 != 3) goto label_0x177990;
    r11 = [self bottomMode];
    if (!r11) goto label_0x177a24;

label_0x177994: ;
    [self stopMotion];
    return;

label_0x1779a8: ;
    r12 = NSNotificationCenter.defaultCenter;
    r13 = [(id)r12 removeObserver:self name:(*NSUserDefaultsDidChangeNotification) object:0];
    r14 = [self stopMotion];
    r15 = [self floatingView];
    r16 = [(id)r15 hidePreview];
    r17 = [self floatingView];
    r18 = [(id)r17 removeFromSuperview];
    [self setFloatingView:0];
    return;

label_0x177a24: ;
    r19 = [self previewHostView];
    if (r19) goto label_0x177994;
    [self startMotion];
    return;

label_0x177990: ;
    return;
}

// [0x177a54..0x177ad0]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x177aa4;
    r3 = [self visibleOnScreen];
    if (!r3) goto label_0x177ac8;
    r4 = [self attachFloatingViewIfNeeded];
    goto label_0x177ac8;

label_0x177aa4: ;
    r5 = [(id)v0 stopMotion];
    r6 = [self floatingView];
    r7 = [(id)r6 removeFromSuperview];
    r8 = [self setFloatingView:0];

label_0x177ac8: ;
    return;
}

// [0x177ad0..0x177c38]
- (void)attachFloatingViewIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [self resolvedRailHostView];
    if (!r1) goto label_0x177c2c;
    r2 = [self groups];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x177c2c;
    r4 = [self floatingView];
    if (r4) goto label_0x177b64;
    r5 = [[TKKSRailFloatingView alloc] initWithFrame:CGRectMake(d0, d1, d2, d3)];
    r6 = [self setFloatingView:r5];
    r7 = [self floatingView];
    r8 = [(id)r7 setOwner:self];
    r9 = [self bottomMode];
    r10 = [self floatingView];
    r11 = [(id)r10 setBottomMode:r9];
    r12 = [self railOnLeft];
    r13 = [self floatingView];
    r14 = [(id)r13 setRailOnLeft:r12];
    r15 = [self floatingView];
    r16 = [(id)r15 superview];
    if (r16 == r1) goto label_0x177bf0;
    r17 = [self floatingView];
    r18 = [(id)r1 addSubview:r17];

label_0x177bf0: ;
    r19 = [self floatingView];
    r20 = [(id)r1 bringSubviewToFront:r19];
    r21 = [self floatingView];
    r22 = [(id)r21 layoutInHost:r1 animated:0];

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
    r1 = [self bottomMode];
    if (!(r1 & 1)) goto label_0x177c60;

label_0x177c58: ;
    return;

label_0x177c60: ;
    r2 = [self motionManager];
    if (r2) goto label_0x177c90;
    r3 = [[CMMotionManager alloc] init];
    r4 = [self setMotionManager:r3];

label_0x177c90: ;
    r5 = [self motionManager];
    r6 = [(id)r5 isDeviceMotionAvailable];
    if (!(r6 & 1)) goto label_0x177d64;
    r7 = [self motionManager];
    r8 = [(id)r7 isDeviceMotionActive];
    if ((r8 & 1)) goto label_0x177c58;
    r9 = [self motionManager];
    r10 = [(id)r9 setDeviceMotionUpdateInterval:v2];
    *&local_0x28 = /* weak */ self;
    r11 = [self motionManager];
    r12 = [NSOperationQueue mainQueue];
    r13 = [(id)r11 startDeviceMotionUpdatesToQueue:r12 withHandler:&local_0x0];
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
    r1 = [self motionManager];
    r2 = [(id)r1 stopDeviceMotionUpdates];
    [self setTiltCandidateSide:0];
    return;
}

// [0x177db8..0x178080]
- (void)handleTitleMenuFallbackTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x18, local_0x48;
    DYVal v0;
    r1 = [self groups];
    r2 = [(id)r1 count];
    if (r2 < 2) goto label_0x178058;
    r3 = [self nextResponder];
    if (!r3) goto label_0x177e34;

label_0x177e08: ;
    r4 = [UIViewController class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    if ((r5 & 1)) goto label_0x177e5c;
    r6 = [(id)r3 nextResponder];
    if (r6) goto label_0x177e08;

label_0x177e34: ;
    r7 = [self window];
    r8 = [(id)r7 rootViewController];

label_0x177e5c: ;
    r9 = [(id)r8 presentedViewController];
    if (!r9) goto label_0x177ea4;
    r10 = [(id)r8 presentedViewController];
    r11 = [(id)r10 isBeingDismissed];
    if ((r11 & 1)) goto label_0x177ea4;
    r12 = [(id)r8 presentedViewController];
    goto label_0x177e54;

label_0x177ea4: ;
    if (!r8) goto label_0x178054;
    r13 = [NSMutableArray array];
    *&local_0x48 = /* weak */ self;
    r14 = [self selectedIndex];

label_0x177ed8: ;
    r15 = [self groups];
    r16 = [(id)r15 count];
    if (0 >= r16) goto label_0x178000;
    r17 = [self groups];
    r18 = [(id)r17 objectAtIndexedSubscript:0];
    r19 = [(id)r18 name];
    r20 = [(id)r18 items];
    r21 = [(id)r20 count];
    r22 = [NSString stringWithFormat:@"%@%@ (%lu)"];
    r23 = [DAIInsDialogAction actionWithTitle:r22 style:(r14 != 0) handler:&local_0x18];
    r24 = [(id)r13 addObject:r23];
    goto label_0x177ed8;

label_0x178000: ;
    r25 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r26 = [(id)r13 addObject:r25];
    r27 = [DAITheme presentInsActionsDialogFromViewController:r8 symbolName:@"folder" title:@"切换消息分组" message:0 actions:r13];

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
    r1 = [self listTableView];
    if (!r1) goto label_0x1780d8;
    r2 = [self listTableView];
    r3 = [(id)r2 contentOffset];
    r4 = [self setSavedListOffsetY:v2];
    r5 = [self subviews];
    r6 = [(id)r5 copy];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r7) goto label_0x17813c;

label_0x178108: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x178118;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);

label_0x178118: ;
    r9 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r7) goto label_0x17810c;
    r10 = [(id)r6 countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (r10) goto label_0x178108;
    r11 = [self bounds];
    if (d2 <= 0.0) goto label_0x178158;
    r12 = [self bounds];
    goto label_0x178160;

label_0x178158: ;
    r13 = [self setLastBuiltWidth:v2];
    r14 = [self groups];
    r15 = [(id)r14 count];
    if (((r15 == 0) & 1)) goto label_0x178848;
    r16 = [self selectedIndex];
    r17 = [self groups];
    r18 = [(id)r17 objectAtIndexedSubscript:r16];
    r19 = [UIColor colorWithDynamicProvider:__global_block_0x174888];
    r20 = [UIColor colorWithDynamicProvider:__global_block_0x174840];
    r21 = [UIButton buttonWithType:1];
    r22 = [(id)r21 setContentHorizontalAlignment:1];
    r23 = [(id)r18 name];
    r24 = [NSString stringWithFormat:@"%@ ▾"];
    r25 = [(id)r21 setTitle:r24 forState:0];
    r26 = [(id)r21 setTitleColor:r19 forState:0];
    r27 = [UIFont systemFontOfSize:r19 weight:0];
    r28 = [(id)r21 titleLabel];
    r29 = [(id)r28 setFont:r27];
    r30 = [(id)r21 titleLabel];
    r31 = [(id)r30 setLineBreakMode:4];
    r32 = [(id)r21 sizeThatFits:4];
    r33 = [(id)r21 setFrame:CGRectMake(16, 8, d2, 38)];
    r34 = [self groups];
    r35 = [(id)r34 count];
    r36 = [NSMutableArray arrayWithCapacity:r35];
    *&local_0x68 = /* weak */ self;

label_0x178338: ;
    r37 = [self groups];
    r38 = [(id)r37 count];
    if (!((0 < r38) & 1)) goto label_0x1784a0;
    r39 = [self groups];
    r40 = [(id)r39 objectAtIndexedSubscript:0];
    r41 = [(id)r40 unread];
    if (r41 < 1) goto label_0x1783d4;
    r42 = [(id)r40 items];
    r43 = [(id)r42 count];
    r44 = [(id)r40 unread];
    r45 = [NSString stringWithFormat:@"%lu 个会话 · %ld 未读"];
    goto label_0x178404;

label_0x1783d4: ;
    r46 = [(id)r40 items];
    r47 = [(id)r46 count];
    r48 = [NSString stringWithFormat:@"%lu 个会话"];

label_0x178404: ;
    r49 = [(id)r40 name];
    r50 = [UIAction actionWithTitle:r49 image:0 identifier:0 handler:&local_0x38];
    r51 = hook_or_fn_0x038560(r49, 15, 0, 0);
    if (!r51) goto label_0x178474;
    r52 = [(id)r50 setSubtitle:v0];

label_0x178474: ;
    r53 = [(id)r50 setState:(r16 == 0)];
    r54 = [(id)r36 addObject:r50];
    goto label_0x178338;

label_0x1784a0: ;
    r55 = [UIMenu menuWithTitle:@"切换分组" children:r36];
    r56 = [(id)r21 setMenu:r55];
    r57 = [(id)r21 setShowsMenuAsPrimaryAction:1];
    r58 = [self addSubview:r21];
    r59 = [(id)r18 unread];
    r60 = [(id)r18 items];
    r61 = [(id)r60 count];
    r62 = [NSString stringWithFormat:@"%ld 条未读 · %lu 个会话"];
    r63 = hook_or_fn_0x174704(r62, r20, @"%ld 条未读 · %lu 个会话", r36);
    r64 = [(id)r63 setFrame:CGRectMake(16, 48, d2, 18)];
    r65 = [self addSubview:r63];
    r66 = [self bottomMode];
    if ((r66 & 1)) goto label_0x1785a8;
    r67 = [self railOnLeft];
    r68 = [self preferredHeight];
    r69 = [TKKSConfig shared];
    r70 = [(id)r69 railSeparateRowCards];
    r71 = [(id)r69 railListGlassStyle];
    r72 = [(id)r69 railListFrostBlur];
    r73 = [(id)r69 railListFrostTone];
    r74 = [[UIView alloc] initWithFrame:CGRectMake((d12 + -80), 74, d2, 18)];
    r75 = [UIColor clearColor];
    r76 = [(id)r74 setBackgroundColor:r75];
    r77 = [(id)r74 layer];
    r78 = [(id)r77 setCornerRadius:24];
    r79 = [(id)r74 layer];
    r80 = [(id)r79 setCornerCurve:(*kCACornerCurveContinuous)];
    r81 = [(id)r74 setClipsToBounds:1];
    r82 = [self addSubview:r74];
    if ((kCACornerCurveContinuous & 1)) goto label_0x1786f4;
    r83 = [(id)r18 items];
    r84 = [(id)r83 count];
    if (((r84 == 0) & 1)) goto label_0x1786f4;
    r85 = hook_or_fn_0x174418(r71, r73, r74, r36);
    if (!r85) goto label_0x1786f0;
    r86 = [(id)r74 bounds];
    r87 = [(id)r85 setFrame:CGRectMake(24, 20, d2, 18)];
    r88 = [(id)r74 addSubview:r85];

label_0x1786f4: ;
    r89 = [(id)r74 bounds];
    r90 = [[UITableView alloc] initWithFrame:0 style:v3];
    r91 = [UIColor clearColor];
    r92 = [(id)r90 setBackgroundColor:r91];
    r93 = [(id)r90 setSeparatorStyle:0];
    r94 = [(id)r90 setShowsVerticalScrollIndicator:1];
    r95 = [(id)r90 setAlwaysBounceVertical:1];
    r96 = [self bottomMode];
    r97 = [(id)r90 setContentInset:1];
    r98 = [(id)r90 setEstimatedRowHeight:1];
    r99 = [(id)r90 setEstimatedSectionHeaderHeight:1];
    r100 = [(id)r90 setEstimatedSectionFooterHeight:1];
    r101 = [(id)r90 setDataSource:self];
    r102 = [(id)r90 setDelegate:self];
    r103 = [TKKSRailChatCell class];
    r104 = [(id)r90 registerClass:r103 forCellReuseIdentifier:@"TKKSRailChatCell"];
    r105 = [(id)r74 addSubview:r90];
    r106 = [self setListTableView:r90];
    r107 = [(id)r90 reloadData];
    r108 = [(id)r90 layoutIfNeeded];
    r109 = [(id)r90 contentSize];
    r110 = [(id)r90 bounds];
    r111 = [self savedListOffsetY];
    r112 = [(id)r90 setContentOffset:r90];
    r113 = [self visibleOnScreen];
    if (!r113) goto label_0x178828;
    r114 = [self attachFloatingViewIfNeeded];
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x178858;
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
    r1 = [self selectedIndex];
    if (((r1 >> 63) & 1)) goto label_0x17891c;
    r2 = [self groups];
    r3 = [(id)r2 count];
    if (r1 >= r3) goto label_0x17891c;
    r4 = [self groups];
    r5 = [(id)r4 objectAtIndexedSubscript:r1];
    r6 = [(id)r5 items];
    r7 = [(id)r6 count];
    goto label_0x178920;

label_0x17891c: ;

label_0x178920: ;
    return v0;
}

// [0x178928..0x178978]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 railSeparateRowCards];
    return 70;
}

// [0x178978..0x178b08]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x38, local_0x8;
    DYVal v7;
    r1 = [tableView dequeueReusableCellWithIdentifier:@"TKKSRailChatCell" forIndexPath:cellForRowAtIndexPath];
    r2 = [self selectedIndex];
    if (((r2 >> 63) & 1)) goto label_0x178ae8;
    r3 = [self groups];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x178ae8;
    r5 = [self groups];
    r6 = [(id)r5 objectAtIndexedSubscript:r2];
    r7 = [(id)r6 items];
    r8 = [cellForRowAtIndexPath row];
    if (((r8 >> 63) & 1)) goto label_0x178ae4;
    r9 = [cellForRowAtIndexPath row];
    r10 = [(id)r7 count];
    if (r9 >= r10) goto label_0x178ae4;
    r11 = [cellForRowAtIndexPath row];
    r12 = [(id)r7 objectAtIndexedSubscript:r11];
    r13 = [TKKSConfig shared];
    r14 = [cellForRowAtIndexPath row];
    r15 = [(id)r13 railSeparateRowCards];
    r16 = [(id)r13 railListGlassStyle];
    r17 = [(id)r13 railListFrostBlur];
    r18 = [(id)r13 railListFrostTone];
    r19 = [(id)r1 configureWithItem:r12 index:r14 separate:r15 listMat:r16 frostBlur:r18 frostTone:v7];
    *&local_0x38 = /* weak */ self;
    r20 = [(id)r1 setOnLongPress:&local_0x8];
    return r1;
    r21 = __Unwind_Resume(r1, &local_0x38, &local_0x8, r14);

label_0x178ae4: ;
label_0x178ae8: ;
    return (id)DYVal();
}

// [0x178b08..0x178c04]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [self selectedIndex];
    if (((r2 >> 63) & 1)) goto label_0x178bf8;
    r3 = [self groups];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x178bf8;
    r5 = [self groups];
    r6 = [(id)r5 objectAtIndexedSubscript:r2];
    r7 = [(id)r6 items];
    r8 = [didSelectRowAtIndexPath row];
    if (((r8 >> 63) & 1)) goto label_0x178bf4;
    r9 = [didSelectRowAtIndexPath row];
    r10 = [(id)r7 count];
    if (r9 >= r10) goto label_0x178bf4;
    r11 = [self onSelectChatItem];
    if (!r11) goto label_0x178bf4;
    r12 = [self onSelectChatItem];
    r13 = [didSelectRowAtIndexPath row];
    r14 = [(id)r7 objectAtIndexedSubscript:r13];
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
    r1 = [self groups];
    r2 = [(id)r1 count];
    if (selectGroupAtIndex >= r2) goto label_0x178c48;
    r3 = [self selectedIndex];
    if (selectGroupAtIndex != r3) goto label_0x178c50;

label_0x178c48: ;
    return;

label_0x178c50: ;
    r4 = [self groups];
    r5 = [(id)r4 objectAtIndexedSubscript:selectGroupAtIndex];
    r6 = [(id)r5 groupId];
    r7 = [self setSelectedGroupId:r6];
    r8 = [self setSavedListOffsetY:r6];
    r9 = [CATransition animation];
    r10 = [(id)r9 setType:(*kCATransitionFade)];
    r11 = [(id)r9 setDuration:(*kCATransitionFade)];
    r12 = [self layer];
    r13 = [(id)r12 addAnimation:r9 forKey:@"tkksRailSwitch"];
    r14 = [self rebuild];
    r15 = [self floatingView];
    r16 = [(id)r15 reloadRail];
    return;
}

// [0x178d18..0x178de8]
- (void)rowTapped:(id)rowTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [self selectedIndex];
    if (((r1 >> 63) & 1)) goto label_0x178ddc;
    r2 = [self groups];
    r3 = [(id)r2 objectAtIndexedSubscript:r1];
    r4 = [(id)r3 items];
    r5 = [rowTapped tag];
    if (((r5 >> 63) & 1)) goto label_0x178dd8;
    r6 = [rowTapped tag];
    r7 = [(id)r4 count];
    if (r6 >= r7) goto label_0x178dd8;
    r8 = [self onSelectChatItem];
    if (!r8) goto label_0x178dd8;
    r9 = [self onSelectChatItem];
    r10 = [rowTapped tag];
    r11 = [(id)r4 objectAtIndexedSubscript:r10];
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
    r1 = [rowLongPressed state];
    if (r1 != 1) goto label_0x178f08;
    r2 = [self selectedIndex];
    if (((r2 >> 63) & 1)) goto label_0x178f08;
    r3 = [self groups];
    r4 = [(id)r3 objectAtIndexedSubscript:r2];
    r5 = [(id)r4 items];
    r6 = rowLongPressed.view;
    r7 = [(id)r6 tag];
    if (((r7 >> 63) & 1)) goto label_0x178f04;
    r8 = [(id)r5 count];
    if (r7 >= r8) goto label_0x178f04;
    r9 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r10 = [(id)r9 impactOccurred];
    r11 = [self onLongPressChatItem];
    if (!r11) goto label_0x178f00;
    r12 = [self onLongPressChatItem];
    r13 = [(id)r5 objectAtIndexedSubscript:r7];
    r14 = rowLongPressed.view;
    r15 = rowLongPressed.view;
    r16 = [rowLongPressed locationInView:r15];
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

// [0x179158..0x1791ac]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
