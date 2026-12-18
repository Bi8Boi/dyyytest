// ============================================================================
//  DY778LAGiftDetailView.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAGiftDetailView : UIView <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x885048 | Instance Size: 80 bytes
//  Members   : 9 ivars, 13 properties, 30 methods, 1 helper/hook funcs
//  Pref Keys : DY778.LiveGiftDetails, DYInsSparkPreferencesChangedNotification
//  Class Refs: DAITheme, DY778LAGiftCell, DY778LAStateView, NSArray, NSIndexPath, NSLayoutConstraint, NSNotificationCenter, NSString (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x29e878..0x29ea2c] // Refs: NSIndexPath
DYVal hook_or_fn_0x29e878(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x8;
    DYVal v3, v30;
    r1 = [arg0[0x20] table];
    r2 = [(id)r1 reloadData];
    r3 = [arg0[0x20] table];
    r4 = [(id)r3 layoutIfNeeded];
    r5 = [arg0[0x28] length];
    if (!r5) goto label_0x29e964;
    r6 = [arg0[0x20] rows];
    r7 = [(id)r6 indexOfObjectPassingTest:&local_0x8];
    if (r7 == 9223372036854775807) goto label_0x29e960;
    r8 = [arg0[0x20] table];
    r9 = [NSIndexPath indexPathForRow:r7 inSection:0];
    r10 = [(id)r8 rectForRowAtIndexPath:r9];
    r11 = DY_SDK_CALL(CGRectGetMinY, r10, v30, r9, 0);
    *(arg0[0x30][0x8] + 0x28) = (1.60807e-314 + arg0[0x38]);

label_0x29e964: ;
    r12 = [arg0[0x20] table];
    r13 = [(id)r12 adjustedContentInset];
    r14 = [arg0[0x20] table];
    r15 = [(id)r14 contentSize];
    r16 = [arg0[0x20] table];
    r17 = [(id)r16 bounds];
    r18 = [arg0[0x20] table];
    r19 = [(id)r18 adjustedContentInset];
    r20 = [arg0[0x20] table];
    r21 = [(id)r20 setContentOffset:0 animated:v3];
    return r20;

label_0x29e960: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAGiftDetailView

@implementation DY778LAGiftDetailView

// [0x29d8d8..0x29debc] // Keys: DY778.LiveGiftDetails, DYInsSparkPreferencesChangedNotification
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68;
    DYVal local_0xa8;
    DYVal stack_chk_guard, v29;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x29de98;
    r2 = [DAITheme canvasBg];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setAccessibilityViewIsModal:1];
    r5 = [(id)r1 setAccessibilityIdentifier:@"DY778.LiveGiftDetails"];
    r6 = [UIColor labelColor];
    r7 = hook_or_fn_0x29c4a0(r6, 0, @"DY778.LiveGiftDetails");
    r8 = [(id)r7 setText:@"已送礼物"];
    r9 = [(id)r7 accessibilityTraits];
    r10 = [(id)r7 setAccessibilityTraits:@"已送礼物"];
    r11 = hook_or_fn_0x2c24e4(0, @"xmark", @"关闭礼物明细", r1);
    r12 = [NSArray arrayWithObjects:(v29 - 0x80) count:2];
    r13 = hook_or_fn_0x29d86c(r12, 0, (v29 - 0x80), 2);
    r14 = [(id)r7 setContentHuggingPriority:0 forAxis:2];
    r15 = [DAITheme monoAccentBg];
    r16 = hook_or_fn_0x29c4a0(r15, 0, 0, 2);
    r1->_userLabel = r16;
    r17 = [r1->_userLabel setLineBreakMode:1];
    r18 = [UIColor secondaryLabelColor];
    r19 = hook_or_fn_0x29c4a0(r18, 0, 1, 2);
    r1->_periodLabel = r19;
    r20 = [UIColor secondaryLabelColor];
    r21 = hook_or_fn_0x29c4a0(r20, 0, 1, 2);
    r1->_coverageLabel = r21;
    r22 = [NSArray arrayWithObjects:(v29 - 0xa0) count:4];
    r23 = hook_or_fn_0x29d86c(r22, 1, (v29 - 0xa0), 4);
    r24 = [(id)r23 setTranslatesAutoresizingMaskIntoConstraints:0];
    r25 = [(id)r1 addSubview:r23];
    r26 = [[UITableView alloc] initWithFrame:0 style:4];
    r1->_table = r26;
    r27 = [r1->_table setTranslatesAutoresizingMaskIntoConstraints:0];
    r28 = [UIColor clearColor];
    r29 = [r1->_table setBackgroundColor:r28];
    r30 = [r1->_table setDataSource:r1];
    r31 = [r1->_table setDelegate:r1];
    r32 = [r1->_table setSeparatorStyle:0];
    r33 = [r1->_table setRowHeight:0];
    r34 = [r1->_table setEstimatedRowHeight:0];
    r35 = [r1->_table setContentInsetAdjustmentBehavior:2];
    r36 = [r1->_table setContentInset:2];
    r37 = [DY778LAGiftCell class];
    r38 = [r1->_table registerClass:r37 forCellReuseIdentifier:@"gift"];
    r39 = [(id)r1 addSubview:r1->_table];
    r40 = [(id)r23 leadingAnchor];
    r41 = [(id)r1 leadingAnchor];
    r42 = [(id)r40 constraintEqualToAnchor:r41 constant:@"gift"];
    r43 = [(id)r23 trailingAnchor];
    r44 = [(id)r1 trailingAnchor];
    r45 = [(id)r43 constraintEqualToAnchor:r44 constant:@"gift"];
    r46 = [(id)r23 topAnchor];
    r47 = [(id)r1 topAnchor];
    r48 = [(id)r46 constraintEqualToAnchor:r47 constant:@"gift"];
    r49 = [r1->_table topAnchor];
    r50 = [(id)r23 bottomAnchor];
    r51 = [(id)r49 constraintEqualToAnchor:r50 constant:@"gift"];
    r52 = [r1->_table leadingAnchor];
    r53 = [(id)r1 leadingAnchor];
    r54 = [(id)r52 constraintEqualToAnchor:r53];
    r55 = [r1->_table trailingAnchor];
    r56 = [(id)r1 trailingAnchor];
    r57 = [(id)r55 constraintEqualToAnchor:r56];
    r58 = [r1->_table bottomAnchor];
    r59 = [(id)r1 bottomAnchor];
    r60 = [(id)r58 constraintEqualToAnchor:r59];
    r61 = [NSArray arrayWithObjects:&local_0xa8 count:7];
    r62 = [NSLayoutConstraint activateConstraints:r61];
    r63 = [DY778LAStateView new];
    r1->_empty = r63;
    r64 = [r1->_empty setTitle:@"尚未收到该用户的礼物" detail:@"这里显示接收到的礼物明细，开始记录前的礼物无法从总分还原。" loading:0];
    r65 = [r1->_table setBackgroundView:r1->_empty];
    r1->_rows = NSArray0__struct;
    r66 = hook_or_fn_0x29c24c(r1->_rows, 1, r1->_empty, @"这里显示接收到的礼物明细，开始记录前的礼物无法从总分还原。");
    r1->_displayPreferences = r66;
    r67 = NSNotificationCenter.defaultCenter;
    r68 = [(id)r67 addObserver:r1 selector:@selector(displayChanged:) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    if ((*stack_chk_guard) != @selector(creationRequestForAsset)) goto label_0x29deb8;
    return r1;

label_0x29deb8: ;

label_0x29de98: ;
    return (id)DYVal();
}

// [0x29debc..0x29df0c]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x29df0c..0x29dfc8]
- (void)displayChanged:(id)displayChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x30, local_0x8;
    DYVal v30;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x29df94;
    r2 = hook_or_fn_0x29c24c(r1, v30, displayChanged);
    r3 = [self displayPreferences];
    r4 = [(id)r2 isEqual:r3];
    if ((r4 & 1)) goto label_0x29df8c;
    r5 = [self setDisplayPreferences:r2];
    r6 = [UIView performWithoutAnimation:&local_0x8];

label_0x29df8c: ;
    goto label_0x29dfb8;
    r7 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30);

label_0x29dfb8: ;
    return;

label_0x29df94: ;
    return;
}

// [0x29dfc8..0x29e014]
- (void)closePressed {
    DYVal r1, r2;
    r1 = [self close];
    if (!r1) goto label_0x29e00c;
    r2 = [self close];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x29e00c: ;
    return;
}

// [0x29e014..0x29e02c]
- (BOOL)accessibilityPerformEscape {
    DYVal r1;
    r1 = [self closePressed];
    return 1;
}

// [0x29e02c..0x29e310]
- (void)updateDetails:(id)updateDetails {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal v0, v30;
    r1 = [updateDetails objectForKeyedSubscript:@"user"];
    r2 = hook_or_fn_0x2a1934(r1, v30, @"user");
    r3 = [(id)r2 objectForKeyedSubscript:@"name"];
    r4 = hook_or_fn_0x2a18cc(r3, v30, @"name");
    r5 = [(id)r2 objectForKeyedSubscript:@"hidden"];
    r6 = [(id)r5 boolValue];
    if (!(r6 & 1)) goto label_0x29e0c8;
    goto label_0x29e0dc;
    r7 = [(id)r4 length];

label_0x29e0dc: ;
    r8 = [self userLabel];
    r9 = [(id)r8 setText:((r7 == 0) ? @"用户" : r4)];
    r10 = [updateDetails objectForKeyedSubscript:@"startedAt"];
    r11 = hook_or_fn_0x2c6884(r10, @"startedAt");
    r12 = [(id)r11 length];
    if (!r12) goto label_0x29e158;
    r13 = [NSString stringWithFormat:@"自 %@ 记录 · 按音浪排序"];
    goto label_0x29e160;

label_0x29e158: ;

label_0x29e160: ;
    r14 = [self periodLabel];
    r15 = [(id)r14 setText:@"已收到的礼物 · 按音浪排序"];
    if (!r12) goto label_0x29e180;

label_0x29e180: ;
    r16 = [updateDetails objectForKeyedSubscript:@"finished"];
    r17 = [(id)r16 boolValue];
    r18 = [self coverageLabel];
    r19 = [(id)r18 setText:((r17 != 0) ? @"本次记录已结束" : @"礼物明细随收到的消息更新")];
    r20 = [updateDetails objectForKeyedSubscript:@"incomplete"];
    r21 = [(id)r20 boolValue];
    if (!r21) goto label_0x29e24c;
    r22 = [self coverageLabel];
    r23 = [(id)r22 text];
    r24 = [(id)r23 stringByAppendingString:@"，记录可能不完整"];
    r25 = [self coverageLabel];
    r26 = [(id)r25 setText:r24];

label_0x29e24c: ;
    r27 = [updateDetails objectForKeyedSubscript:@"incomplete"];
    r28 = [(id)r27 boolValue];
    if (!r28) goto label_0x29e288;
    r29 = [UIColor systemRedColor];
    goto label_0x29e294;

label_0x29e288: ;
    r30 = [(id)v0 secondaryLabelColor];
    r31 = [self coverageLabel];
    r32 = [(id)r31 setTextColor:r30];
    r33 = [updateDetails objectForKeyedSubscript:@"gifts"];
    r34 = hook_or_fn_0x2a1970(r33, @"gifts");
    r35 = [self setPendingRows:r34];
    r36 = [self applyPendingRows];
    return;

label_0x29e0c8: ;
label_0x29e294: ;
    return;
}

// [0x29e310..0x29e5d8]
- (void)applyPendingRows {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x0, local_0x40;
    DYVal v0;
    r1 = [self pendingRows];
    if (!r1) goto label_0x29e5c8;
    r2 = [self table];
    r3 = [(id)r2 isTracking];
    if ((r3 & 1)) goto label_0x29e370;
    r4 = [self table];
    r5 = [(id)r4 isDragging];
    if (!(r5 & 1)) goto label_0x29e38c;
    return;

label_0x29e38c: ;
    r6 = [self table];
    r7 = [(id)r6 isDecelerating];
    if ((r7 & 1)) goto label_0x29e5c8;
    r8 = [self pendingRows];
    r9 = [self setPendingRows:0];
    r10 = [self rows];
    r11 = [(id)r8 isEqualToArray:r10];
    if ((r11 & 1)) goto label_0x29e5c4;
    r12 = [self table];
    r13 = [(id)r12 indexPathsForVisibleRows];
    r14 = [(id)r13 firstObject];
    if (!r14) goto label_0x29e4a8;
    r15 = [(id)r14 row];
    r16 = [self rows];
    r17 = [(id)r16 count];
    if (r15 >= r17) goto label_0x29e4b4;
    r18 = [self rows];
    r19 = [(id)r14 row];
    r20 = [(id)r18 objectAtIndexedSubscript:r19];
    r21 = [(id)r20 objectForKeyedSubscript:@"giftID"];
    r22 = hook_or_fn_0x2a18cc(r21, @"giftID");
    goto label_0x29e4b8;

label_0x29e4a8: ;
    goto label_0x29e4fc;

label_0x29e4b4: ;
    r23 = [self table];
    r24 = [(id)r23 contentOffset];
    r25 = [self table];
    r26 = [(id)r25 rectForRowAtIndexPath:r14];
    r27 = DY_SDK_CALL(CGRectGetMinY, r26, r14);
    r28 = [self table];
    r29 = [(id)r28 contentOffset];
    r30 = [self setRows:r8];
    r31 = [UIView performWithoutAnimation:&local_0x0];
    r32 = [self rows];
    r33 = [(id)r32 count];
    r34 = [self empty];
    r35 = [(id)r34 setHidden:(r33 != 0)];
    r36 = __Block_object_dispose(&local_0x40, 8, (r33 != 0));

label_0x29e5c8: ;
    return;
    r37 = __Block_object_dispose(&local_0x40, 8);
    r38 = __Unwind_Resume(v0, 8);

label_0x29e370: ;
label_0x29e4b8: ;
label_0x29e4fc: ;
label_0x29e5c4: ;
    return;
}

// [0x29e5d8..0x29e5e4]
- (void)scrollViewDidEndDragging:(id)scrollViewDidEndDragging willDecelerate:(BOOL)willDecelerate {
    DYVal v0;
    if (!(willDecelerate & 1)) goto label_0x29e5e0;
    return;

label_0x29e5e0: ;
    [(id)v0 applyPendingRows];
    return;
}

// [0x29e5e4..0x29e5e8]
- (void)scrollViewDidEndDecelerating:(id)scrollViewDidEndDecelerating {
    [self applyPendingRows];
    return;
}

// [0x29e5e8..0x29e614]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = [self rows];
    r2 = [(id)r1 count];
    return r2;
}

// [0x29e614..0x29e6b8]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [tableView dequeueReusableCellWithIdentifier:@"gift" forIndexPath:cellForRowAtIndexPath];
    r2 = [cellForRowAtIndexPath row];
    r3 = [self rows];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x29e6a8;
    r5 = [self rows];
    r6 = [cellForRowAtIndexPath row];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = [cellForRowAtIndexPath row];
    r9 = [(id)r1 bind:r7 rank:(r8 + 1)];
    return r1;

label_0x29e6a8: ;
    return (id)DYVal();
}

// [0x29e6b8..0x29e6c4]
- (id /* block */)close {
    return self->_close;
}

// [0x29e6c4..0x29e6d0]
- (void)setClose:(id /* block */)close {
    self->_close = close;
    return;
}

// [0x29e6d0..0x29e6dc]
- (id)userLabel {
    return self->_userLabel;
}

// [0x29e6dc..0x29e708]
- (void)setUserLabel:(id)userLabel {
    self->_userLabel = userLabel;
    return;
}

// [0x29e708..0x29e714]
- (id)periodLabel {
    return self->_periodLabel;
}

// [0x29e714..0x29e740]
- (void)setPeriodLabel:(id)periodLabel {
    self->_periodLabel = periodLabel;
    return;
}

// [0x29e740..0x29e74c]
- (id)coverageLabel {
    return self->_coverageLabel;
}

// [0x29e74c..0x29e778]
- (void)setCoverageLabel:(id)coverageLabel {
    self->_coverageLabel = coverageLabel;
    return;
}

// [0x29e778..0x29e784]
- (id)table {
    return self->_table;
}

// [0x29e784..0x29e7b0]
- (void)setTable:(id)table {
    self->_table = table;
    return;
}

// [0x29e7b0..0x29e7bc]
- (id)empty {
    return self->_empty;
}

// [0x29e7bc..0x29e7e8]
- (void)setEmpty:(id)empty {
    self->_empty = empty;
    return;
}

// [0x29e7e8..0x29e7f4]
- (id)rows {
    return self->_rows;
}

// [0x29e7f4..0x29e800]
- (void)setRows:(id)rows {
    self->_rows = rows;
    return;
}

// [0x29e800..0x29e80c]
- (id)pendingRows {
    return self->_pendingRows;
}

// [0x29e80c..0x29e818]
- (void)setPendingRows:(id)pendingRows {
    self->_pendingRows = pendingRows;
    return;
}

// [0x29e818..0x29e824]
- (id)displayPreferences {
    return self->_displayPreferences;
}

// [0x29e824..0x29e830]
- (void)setDisplayPreferences:(id)displayPreferences {
    self->_displayPreferences = displayPreferences;
    return;
}

// [0x29e830..0x29e878]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
