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
    r1 = DYMsg(arg0[0x20], @selector(table));
    r2 = DYMsg(r1, @selector(reloadData));
    r3 = DYMsg(arg0[0x20], @selector(table));
    r4 = DYMsg(r3, @selector(layoutIfNeeded));
    r5 = DYMsg(arg0[0x28], @selector(length));
    if (!r5) goto label_0x29e964;
    r6 = DYMsg(arg0[0x20], @selector(rows));
    r7 = DYMsg(r6, @selector(indexOfObjectPassingTest:), &local_0x8);
    if (r7 == 9223372036854775807) goto label_0x29e960;
    r8 = DYMsg(arg0[0x20], @selector(table));
    r9 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), r7, 0);
    r10 = DYMsg(r8, @selector(rectForRowAtIndexPath:), r9);
    r11 = DYCallSDK(CGRectGetMinY, r10, v30, r9, 0);
    *(arg0[0x30][0x8] + 0x28) = (1.60807e-314 + arg0[0x38]);

label_0x29e964: ;
    r12 = DYMsg(arg0[0x20], @selector(table));
    r13 = DYMsg(r12, @selector(adjustedContentInset));
    r14 = DYMsg(arg0[0x20], @selector(table));
    r15 = DYMsg(r14, @selector(contentSize));
    r16 = DYMsg(arg0[0x20], @selector(table));
    r17 = DYMsg(r16, @selector(bounds));
    r18 = DYMsg(arg0[0x20], @selector(table));
    r19 = DYMsg(r18, @selector(adjustedContentInset));
    r20 = DYMsg(arg0[0x20], @selector(table));
    r21 = DYMsg(r20, @selector(setContentOffset:animated:), 0, v3);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAGiftDetailView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x29de98;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setAccessibilityViewIsModal:), 1);
    r5 = DYMsg(r1, @selector(setAccessibilityIdentifier:), @"DY778.LiveGiftDetails");
    r6 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r7 = hook_or_fn_0x29c4a0(r6, 0, @"DY778.LiveGiftDetails");
    r8 = DYMsg(r7, @selector(setText:), @"已送礼物");
    r9 = DYMsg(r7, @selector(accessibilityTraits));
    r10 = DYMsg(r7, @selector(setAccessibilityTraits:), @"已送礼物");
    r11 = hook_or_fn_0x2c24e4(0, @"xmark", @"关闭礼物明细", r1);
    r12 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 2);
    r13 = hook_or_fn_0x29d86c(r12, 0, (v29 - 0x80), 2);
    r14 = DYMsg(r7, @selector(setContentHuggingPriority:forAxis:), 0, 2);
    r15 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r16 = hook_or_fn_0x29c4a0(r15, 0, 0, 2);
    ((DY778LAGiftDetailView *)(id)DYVal(r1))->_userLabel = r16;
    r17 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_userLabel, @selector(setLineBreakMode:), 1);
    r18 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r19 = hook_or_fn_0x29c4a0(r18, 0, 1, 2);
    ((DY778LAGiftDetailView *)(id)DYVal(r1))->_periodLabel = r19;
    r20 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r21 = hook_or_fn_0x29c4a0(r20, 0, 1, 2);
    ((DY778LAGiftDetailView *)(id)DYVal(r1))->_coverageLabel = r21;
    r22 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa0), 4);
    r23 = hook_or_fn_0x29d86c(r22, 1, (v29 - 0xa0), 4);
    r24 = DYMsg(r23, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r25 = DYMsg(r1, @selector(addSubview:), r23);
    r26 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 0, 4);
    ((DY778LAGiftDetailView *)(id)DYVal(r1))->_table = r26;
    r27 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r28 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r29 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(setBackgroundColor:), r28);
    r30 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(setDataSource:), r1);
    r31 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(setDelegate:), r1);
    r32 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(setSeparatorStyle:), 0);
    r33 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(setRowHeight:), 0);
    r34 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(setEstimatedRowHeight:), 0);
    r35 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(setContentInsetAdjustmentBehavior:), 2);
    r36 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(setContentInset:), 2);
    r37 = DYMsg(objc_getClass("DY778LAGiftCell"), @selector(class));
    r38 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(registerClass:forCellReuseIdentifier:), r37, @"gift");
    r39 = DYMsg(r1, @selector(addSubview:), ((DY778LAGiftDetailView *)(id)DYVal(r1))->_table);
    r40 = DYMsg(r23, @selector(leadingAnchor));
    r41 = DYMsg(r1, @selector(leadingAnchor));
    r42 = DYMsg(r40, @selector(constraintEqualToAnchor:constant:), r41, @"gift");
    r43 = DYMsg(r23, @selector(trailingAnchor));
    r44 = DYMsg(r1, @selector(trailingAnchor));
    r45 = DYMsg(r43, @selector(constraintEqualToAnchor:constant:), r44, @"gift");
    r46 = DYMsg(r23, @selector(topAnchor));
    r47 = DYMsg(r1, @selector(topAnchor));
    r48 = DYMsg(r46, @selector(constraintEqualToAnchor:constant:), r47, @"gift");
    r49 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(topAnchor));
    r50 = DYMsg(r23, @selector(bottomAnchor));
    r51 = DYMsg(r49, @selector(constraintEqualToAnchor:constant:), r50, @"gift");
    r52 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(leadingAnchor));
    r53 = DYMsg(r1, @selector(leadingAnchor));
    r54 = DYMsg(r52, @selector(constraintEqualToAnchor:), r53);
    r55 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(trailingAnchor));
    r56 = DYMsg(r1, @selector(trailingAnchor));
    r57 = DYMsg(r55, @selector(constraintEqualToAnchor:), r56);
    r58 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(bottomAnchor));
    r59 = DYMsg(r1, @selector(bottomAnchor));
    r60 = DYMsg(r58, @selector(constraintEqualToAnchor:), r59);
    r61 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xa8, 7);
    r62 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r61);
    r63 = DYMsg(objc_getClass("DY778LAStateView"), @selector(new));
    ((DY778LAGiftDetailView *)(id)DYVal(r1))->_empty = r63;
    r64 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_empty, @selector(setTitle:detail:loading:), @"尚未收到该用户的礼物", @"这里显示接收到的礼物明细，开始记录前的礼物无法从总分还原。", 0);
    r65 = DYMsg(((DY778LAGiftDetailView *)(id)DYVal(r1))->_table, @selector(setBackgroundView:), ((DY778LAGiftDetailView *)(id)DYVal(r1))->_empty);
    ((DY778LAGiftDetailView *)(id)DYVal(r1))->_rows = NSArray0__struct;
    r66 = hook_or_fn_0x29c24c(((DY778LAGiftDetailView *)(id)DYVal(r1))->_rows, 1, ((DY778LAGiftDetailView *)(id)DYVal(r1))->_empty, @"这里显示接收到的礼物明细，开始记录前的礼物无法从总分还原。");
    ((DY778LAGiftDetailView *)(id)DYVal(r1))->_displayPreferences = r66;
    r67 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r68 = DYMsg(r67, @selector(addObserver:selector:name:object:), r1, @selector(displayChanged:), @"DYInsSparkPreferencesChangedNotification", 0);
    if (stack_chk_guard != @selector(creationRequestForAsset)) goto label_0x29deb8;
    return r1;

label_0x29deb8: ;

label_0x29de98: ;
    return (id)DYVal();
}

// [0x29debc..0x29df0c]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAGiftDetailView")), @selector(dealloc));
    return;
}

// [0x29df0c..0x29dfc8]
- (void)displayChanged:(id)displayChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x30, local_0x8;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x29df94;
    r2 = hook_or_fn_0x29c24c(r1, v30, displayChanged);
    r3 = DYMsg(self, @selector(displayPreferences));
    r4 = DYMsg(r2, @selector(isEqual:), r3);
    if ((r4 & 1)) goto label_0x29df8c;
    r5 = DYMsg(self, @selector(setDisplayPreferences:), r2);
    r6 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);

label_0x29df8c: ;
    goto label_0x29dfb8;
    r7 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30);

label_0x29dfb8: ;
    return;

label_0x29df94: ;
    return;
}

// [0x29dfc8..0x29e014]
- (void)closePressed {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(close));
    if (!r1) goto label_0x29e00c;
    r2 = DYMsg(self, @selector(close));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x29e00c: ;
    return;
}

// [0x29e014..0x29e02c]
- (BOOL)accessibilityPerformEscape {
    DYVal r1;
    r1 = DYMsg(self, @selector(closePressed));
    return 1;
}

// [0x29e02c..0x29e310]
- (void)updateDetails:(id)updateDetails {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal v0, v30;
    r1 = DYMsg(updateDetails, @selector(objectForKeyedSubscript:), @"user");
    r2 = hook_or_fn_0x2a1934(r1, v30, @"user");
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"name");
    r4 = hook_or_fn_0x2a18cc(r3, v30, @"name");
    r5 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"hidden");
    r6 = DYMsg(r5, @selector(boolValue));
    if (!(r6 & 1)) goto label_0x29e0c8;
    goto label_0x29e0dc;
    r7 = DYMsg(r4, @selector(length));

label_0x29e0dc: ;
    r8 = DYMsg(self, @selector(userLabel));
    r9 = DYMsg(r8, @selector(setText:), ((r7 == 0) ? DYVal(@"用户" ) : DYVal(r4)));
    r10 = DYMsg(updateDetails, @selector(objectForKeyedSubscript:), @"startedAt");
    r11 = hook_or_fn_0x2c6884(r10, @"startedAt");
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x29e158;
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"自 %@ 记录 · 按音浪排序");
    goto label_0x29e160;

label_0x29e158: ;

label_0x29e160: ;
    r14 = DYMsg(self, @selector(periodLabel));
    r15 = DYMsg(r14, @selector(setText:), @"已收到的礼物 · 按音浪排序");
    if (!r12) goto label_0x29e180;

label_0x29e180: ;
    r16 = DYMsg(updateDetails, @selector(objectForKeyedSubscript:), @"finished");
    r17 = DYMsg(r16, @selector(boolValue));
    r18 = DYMsg(self, @selector(coverageLabel));
    r19 = DYMsg(r18, @selector(setText:), ((r17 != 0) ? DYVal(@"本次记录已结束" ) : DYVal(@"礼物明细随收到的消息更新")));
    r20 = DYMsg(updateDetails, @selector(objectForKeyedSubscript:), @"incomplete");
    r21 = DYMsg(r20, @selector(boolValue));
    if (!r21) goto label_0x29e24c;
    r22 = DYMsg(self, @selector(coverageLabel));
    r23 = DYMsg(r22, @selector(text));
    r24 = DYMsg(r23, @selector(stringByAppendingString:), @"，记录可能不完整");
    r25 = DYMsg(self, @selector(coverageLabel));
    r26 = DYMsg(r25, @selector(setText:), r24);

label_0x29e24c: ;
    r27 = DYMsg(updateDetails, @selector(objectForKeyedSubscript:), @"incomplete");
    r28 = DYMsg(r27, @selector(boolValue));
    if (!r28) goto label_0x29e288;
    r29 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    goto label_0x29e294;

label_0x29e288: ;
    r30 = DYMsg(v0, @selector(secondaryLabelColor));
    r31 = DYMsg(self, @selector(coverageLabel));
    r32 = DYMsg(r31, @selector(setTextColor:), r30);
    r33 = DYMsg(updateDetails, @selector(objectForKeyedSubscript:), @"gifts");
    r34 = hook_or_fn_0x2a1970(r33, @"gifts");
    r35 = DYMsg(self, @selector(setPendingRows:), r34);
    r36 = DYMsg(self, @selector(applyPendingRows));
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
    r1 = DYMsg(self, @selector(pendingRows));
    if (!r1) goto label_0x29e5c8;
    r2 = DYMsg(self, @selector(table));
    r3 = DYMsg(r2, @selector(isTracking));
    if ((r3 & 1)) goto label_0x29e370;
    r4 = DYMsg(self, @selector(table));
    r5 = DYMsg(r4, @selector(isDragging));
    if (!(r5 & 1)) goto label_0x29e38c;
    return;

label_0x29e38c: ;
    r6 = DYMsg(self, @selector(table));
    r7 = DYMsg(r6, @selector(isDecelerating));
    if ((r7 & 1)) goto label_0x29e5c8;
    r8 = DYMsg(self, @selector(pendingRows));
    r9 = DYMsg(self, @selector(setPendingRows:), 0);
    r10 = DYMsg(self, @selector(rows));
    r11 = DYMsg(r8, @selector(isEqualToArray:), r10);
    if ((r11 & 1)) goto label_0x29e5c4;
    r12 = DYMsg(self, @selector(table));
    r13 = DYMsg(r12, @selector(indexPathsForVisibleRows));
    r14 = DYMsg(r13, @selector(firstObject));
    if (!r14) goto label_0x29e4a8;
    r15 = DYMsg(r14, @selector(row));
    r16 = DYMsg(self, @selector(rows));
    r17 = DYMsg(r16, @selector(count));
    if (r15 >= r17) goto label_0x29e4b4;
    r18 = DYMsg(self, @selector(rows));
    r19 = DYMsg(r14, @selector(row));
    r20 = DYMsg(r18, @selector(objectAtIndexedSubscript:), r19);
    r21 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"giftID");
    r22 = hook_or_fn_0x2a18cc(r21, @"giftID");
    goto label_0x29e4b8;

label_0x29e4a8: ;
    goto label_0x29e4fc;

label_0x29e4b4: ;
    r23 = DYMsg(self, @selector(table));
    r24 = DYMsg(r23, @selector(contentOffset));
    r25 = DYMsg(self, @selector(table));
    r26 = DYMsg(r25, @selector(rectForRowAtIndexPath:), r14);
    r27 = DYCallSDK(CGRectGetMinY, r26, r14);
    r28 = DYMsg(self, @selector(table));
    r29 = DYMsg(r28, @selector(contentOffset));
    r30 = DYMsg(self, @selector(setRows:), r8);
    r31 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    r32 = DYMsg(self, @selector(rows));
    r33 = DYMsg(r32, @selector(count));
    r34 = DYMsg(self, @selector(empty));
    r35 = DYMsg(r34, @selector(setHidden:), (r33 != 0));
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
    DYMsg(v0, @selector(applyPendingRows));
    return;
}

// [0x29e5e4..0x29e5e8]
- (void)scrollViewDidEndDecelerating:(id)scrollViewDidEndDecelerating {
    DYMsg(self, @selector(applyPendingRows));
    return;
}

// [0x29e5e8..0x29e614]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(rows));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x29e614..0x29e6b8]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"gift", cellForRowAtIndexPath);
    r2 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r3 = DYMsg(self, @selector(rows));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x29e6a8;
    r5 = DYMsg(self, @selector(rows));
    r6 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r9 = DYMsg(r1, @selector(bind:rank:), r7, (r8 + 1));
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


@end
