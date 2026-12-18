// ============================================================================
//  DY778LARoomGiftList.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LARoomGiftList : UIView <UITableViewDelegate, UITableViewDataSource>
//  Layout    : Binary Class @ 0x884b98 | Instance Size: 96 bytes
//  Members   : 11 ivars, 15 properties, 31 methods, 0 helper/hook funcs
//  Class Refs: DAITheme, DY778LAContributorCell, NSNumber, NSProcessInfo, NSString, UIButton, UIColor, UIFont (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LARoomGiftList

@implementation DY778LARoomGiftList

// [0x27d320..0x27d564]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LARoomGiftList")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x27d558;
    r2 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778LARoomGiftList *)(id)DYVal(r1))->_info = r2;
    r3 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), frame, v3);
    r4 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_info, @selector(setFont:), r3);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r6 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_info, @selector(setTextColor:), r5);
    r7 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_info, @selector(setNumberOfLines:), 2);
    r8 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DY778LARoomGiftList *)(id)DYVal(r1))->_back = r8;
    r9 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_back, @selector(setTitle:forState:), @"‹ 返回本地榜", 0);
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r11 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_back, @selector(setTintColor:), r10);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r10, 0);
    r13 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_back, @selector(titleLabel));
    r14 = DYMsg(r13, @selector(setFont:), r12);
    r15 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_back, @selector(addTarget:action:forControlEvents:), r1, @selector(returnToList), 64);
    r16 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_back, @selector(setHidden:), 1);
    r17 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DY778LARoomGiftList *)(id)DYVal(r1))->_empty = r17;
    r18 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_empty, @selector(setNumberOfLines:), 0);
    r19 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_empty, @selector(setTextAlignment:), 1);
    r20 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14);
    r21 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_empty, @selector(setFont:), r20);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r23 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_empty, @selector(setTextColor:), r22);
    r24 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 0, @selector(returnToList));
    ((DY778LARoomGiftList *)(id)DYVal(r1))->_table = r24;
    r25 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_table, @selector(setDelegate:), r1);
    r26 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_table, @selector(setDataSource:), r1);
    r27 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r28 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_table, @selector(setBackgroundColor:), r27);
    r29 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_table, @selector(setRowHeight:), r27);
    r30 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_table, @selector(setEstimatedRowHeight:), r27);
    r31 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_table, @selector(setSeparatorStyle:), 0);
    r32 = DYMsg(objc_getClass("DY778LAContributorCell"), @selector(class));
    r33 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_table, @selector(registerClass:forCellReuseIdentifier:), r32, @"localSender");
    r34 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_table, @selector(setContentInsetAdjustmentBehavior:), 2);
    r35 = DYMsg(objc_getClass("UIRefreshControl"), @selector(new));
    r36 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_table, @selector(setRefreshControl:), r35);
    r37 = DYMsg(((DY778LARoomGiftList *)(id)DYVal(r1))->_table, @selector(refreshControl));
    r38 = DYMsg(r37, @selector(addTarget:action:forControlEvents:), r1, @selector(refreshNow), 0x1000);
    r39 = DYMsg(r1, @selector(addSubview:), ((DY778LARoomGiftList *)(id)DYVal(r1))->_info);
    r40 = DYMsg(r1, @selector(addSubview:), ((DY778LARoomGiftList *)(id)DYVal(r1))->_back);
    r41 = DYMsg(r1, @selector(addSubview:), ((DY778LARoomGiftList *)(id)DYVal(r1))->_table);

label_0x27d558: ;
    return r1;
}

// [0x27d564..0x27d65c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LARoomGiftList")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self, @selector(back));
    r4 = DYMsg(r3, @selector(isHidden));
    r5 = DYMsg(self, @selector(back));
    r6 = DYMsg(r5, @selector(setFrame:), CGRectMake(6, 0.0, 106, d3));
    r7 = DYMsg(self, @selector(info));
    r8 = DYMsg(r7, @selector(setFrame:), CGRectMake(((d8 - d9) + -10), 0.0, 106, d3));
    r9 = DYMsg(self, @selector(bounds));
    r10 = DYMsg(self, @selector(table));
    r11 = DYMsg(r10, @selector(setFrame:), CGRectMake(0.0, 0.0, 106, d3));
    return;
}

// [0x27d65c..0x27d6c4]
- (void)refreshNow {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v2;
    r1 = DYMsg(self, @selector(setNextUpdate:), v2);
    r2 = DYMsg(self, @selector(ledger));
    r3 = DYMsg(self, @selector(showLedger:), r2);
    r4 = DYMsg(self, @selector(table));
    r5 = DYMsg(r4, @selector(refreshControl));
    r6 = DYMsg(r5, @selector(endRefreshing));
    return;
}

// [0x27d6c4..0x27d76c]
- (void)returnToList {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(self, @selector(setSenderKey:), 0);
    r2 = DYMsg(self, @selector(refreshNow));
    r3 = DYMsg(self, @selector(table));
    r4 = DYMsg(r3, @selector(layoutIfNeeded));
    r5 = DYMsg(self, @selector(table));
    r6 = DYMsg(r5, @selector(contentSize));
    r7 = DYMsg(self, @selector(table));
    r8 = DYMsg(r7, @selector(bounds));
    r9 = DYMsg(self, @selector(savedOffset));
    r10 = DYMsg(self, @selector(table));
    r11 = DYMsg(r10, @selector(setContentOffset:), 0);
    return;
}

// [0x27d76c..0x27dc24]
- (void)showLedger:(id)showLedger {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x18, local_0x40, local_0x80;
    DYVal stack_chk_guard, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r2 = DYMsg(r1, @selector(systemUptime));
    r3 = DYMsg(self, @selector(ledger));
    if (r3 == showLedger) goto label_0x27d8d8;
    r4 = DYMsg(self, @selector(setSenderKey:), 0);
    r5 = DYMsg(self, @selector(setSavedOffset:), 0);
    r6 = DYMsg(self, @selector(setLedger:), showLedger);
    r7 = DYMsg(self, @selector(setNextUpdate:), showLedger);
    r8 = DYMsg(showLedger, @selector(updated));
    r9 = DYMsg(self, @selector(setStamp:), r8);
    r10 = DYMsg(showLedger, @selector(roomSenderRows));
    r11 = DYMsg(self, @selector(senderKey));
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x27d980;
    r13 = DYMsg(((r10 == 0) ? DYVal(NSArray0__struct ) : DYVal(r10)), @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (!r13) goto label_0x27d988;

label_0x27d86c: ;
    if ((*DYVal(v8)) == DYVal(NSArray0__struct)) goto label_0x27d87c;
    r14 = DYCallSDK(objc_enumerationMutation, ((r10 == 0) ? DYVal(NSArray0__struct ) : DYVal(r10)));

label_0x27d87c: ;
    r15 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"ledgerKey");
    r16 = DYMsg(self, @selector(senderKey));
    r17 = DYMsg(r15, @selector(isEqual:), r16);
    if (r17) goto label_0x27d974;
    if ((0 + 1) < r13) goto label_0x27d870;
    r18 = DYMsg(((r10 == 0) ? DYVal(NSArray0__struct ) : DYVal(r10)), @selector(countByEnumeratingWithState:objects:count:), &local_0x40, &local_0x80, 16);
    if (r18) goto label_0x27d86c;
    goto label_0x27d978;

label_0x27d8d8: ;
    if (!DYVal(NSArray0__struct)) goto label_0x27dbd4;
    r19 = DYMsg(self, @selector(nextUpdate));
    if (d0 <= 0.0) goto label_0x27d934;
    r20 = DYMsg(self, @selector(nextUpdate));
    if (d8 > d0) goto label_0x27dbc0;
    r21 = DYMsg(self, @selector(table));
    r22 = DYMsg(r21, @selector(isDragging));
    if (r22) goto label_0x27dbbc;
    r23 = DYMsg(self, @selector(table));
    r24 = DYMsg(r23, @selector(isDecelerating));
    if ((r24 & 1)) goto label_0x27dbc0;
    r25 = DYMsg(self, @selector(nextUpdate));
    if (d0 <= 0.0) goto label_0x27d7d8;
    r26 = DYMsg(self, @selector(stamp));
    r27 = DYMsg(DYVal(NSArray0__struct), @selector(updated));
    if (r26 == r27) goto label_0x27dbf8;
    goto label_0x27d7d8;

label_0x27d978: ;
    goto label_0x27d98c;

label_0x27d980: ;
    goto label_0x27d990;

label_0x27d988: ;

label_0x27d990: ;
    r28 = DYMsg(showLedger, @selector(incomplete));
    r29 = DYMsg(self, @selector(setIncomplete:), r28);
    if (0) goto label_0x27d9ac;
    r30 = DYMsg(self, @selector(setSenderKey:), 0);

label_0x27d9ac: ;
    r31 = DYMsg(self, @selector(back));
    r32 = DYMsg(r31, @selector(setHidden:), (0 == 0));
    r33 = DYMsg(0, @selector(objectForKeyedSubscript:), @"name");
    r34 = hook_or_fn_0x2a18cc(r33, @"name");
    if (!0) goto label_0x27da64;
    r35 = DYMsg(r34, @selector(length));
    r36 = DYMsg(0, @selector(objectForKeyedSubscript:), @"contribution");
    r37 = hook_or_fn_0x2b3818(r36, @"contribution");
    r38 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · 共 %@ 钻");
    goto label_0x27da84;

label_0x27da64: ;
    r39 = DYMsg(self, @selector(incomplete));

label_0x27da84: ;
    r40 = DYMsg(self, @selector(info));
    r41 = DYMsg(r40, @selector(setText:), ((r39 != 0) ? DYVal(@"仅统计本机入场后收到的礼物，部分消息缺失" ) : DYVal(@"仅统计本机入场后收到的礼物，点送礼值看明细")));
    if (!0) goto label_0x27dae4;
    r42 = DYMsg(self, @selector(empty));
    r43 = DYMsg(r42, @selector(setText:), ((showLedger == 0) ? DYVal(@"正在确认本房间…" ) : DYVal(@"入场后暂未收到可统计的礼物")));
    r44 = DYMsg(0, @selector(objectForKeyedSubscript:), @"gifts");
    goto label_0x27db04;
    r45 = DYMsg(self, @selector(empty));
    r46 = DYMsg(r45, @selector(setText:), ((showLedger == 0) ? DYVal(@"正在确认本房间…" ) : DYVal(@"入场后暂未收到可统计的礼物")));

label_0x27db04: ;
    r47 = DYMsg(self, @selector(rows));
    r48 = DYMsg(r47, @selector(isEqual:), r26);
    if ((r48 & 1)) goto label_0x27db60;
    r49 = DYMsg(self, @selector(setRows:), r26);
    r50 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x18);
    r51 = DYMsg(r26, @selector(count));
    if (!r51) goto label_0x27db74;
    goto label_0x27db88;

label_0x27db74: ;
    r52 = DYMsg(self, @selector(empty));

label_0x27db88: ;
    r53 = DYMsg(self, @selector(table));
    r54 = DYMsg(r53, @selector(setBackgroundView:), r52);
    if (r51) goto label_0x27dbac;
    r55 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != v8) goto label_0x27dc20;
    return;

label_0x27dbd4: ;
    r56 = DYMsg(self, @selector(rows));
    r57 = DYMsg(r56, @selector(count));
    if (r57) goto label_0x27d7c8;
    goto label_0x27d8e0;

label_0x27dbf8: ;
    r58 = DYMsg(self, @selector(incomplete));
    r59 = DYMsg(showLedger, @selector(incomplete));
    if (r58 != r59) goto label_0x27d7d8;
    goto label_0x27dbc0;

label_0x27dc20: ;

label_0x27d7c8: ;
label_0x27d7d8: ;
label_0x27d870: ;
label_0x27d8e0: ;
label_0x27d934: ;
label_0x27d974: ;
label_0x27d98c: ;
label_0x27dae4: ;
label_0x27db60: ;
label_0x27dbac: ;
label_0x27dbbc: ;
label_0x27dbc0: ;
    return;
}

// [0x27dc24..0x27dc50]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(rows));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x27dc50..0x27e244]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75;
    DYVal v30;
    double d2 = 0.0;
    r1 = DYMsg(self, @selector(rows));
    r2 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r3 = DYMsg(r1, @selector(objectAtIndexedSubscript:), r2);
    r4 = DYMsg(self, @selector(senderKey));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x27df50;
    r6 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:), @"gift");
    if (r6) goto label_0x27de24;
    r7 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, @"gift");
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(r7, @selector(setBackgroundColor:), r8);
    r10 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r8, @"gift");
    r11 = DYMsg(r7, @selector(textLabel));
    r12 = DYMsg(r11, @selector(setFont:), r10);
    r13 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 12);
    r14 = DYMsg(r7, @selector(detailTextLabel));
    r15 = DYMsg(r14, @selector(setFont:), r13);
    r16 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r17 = DYMsg(r7, @selector(detailTextLabel));
    r18 = DYMsg(r17, @selector(setTextColor:), r16);
    r19 = DYMsg(r7, @selector(setSelectionStyle:), 0);
    r20 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r22 = DYMsg(r20, @selector(setTextColor:), r21);
    r23 = DYMsg(r20, @selector(setTextAlignment:), 2);
    r24 = DYMsg(objc_getClass("UIFont"), @selector(monospacedDigitSystemFontOfSize:weight:), 2, @"gift");
    r25 = DYMsg(r20, @selector(setFont:), r24);
    r26 = DYMsg(r20, @selector(setAdjustsFontSizeToFitWidth:), 1);
    r27 = DYMsg(r20, @selector(setMinimumScaleFactor:), 1);
    r28 = DYMsg(r7, @selector(setAccessoryView:), r20);
    r29 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"name");
    r30 = hook_or_fn_0x2a18cc(r29, v30, @"name", @"gift");
    r31 = DYMsg(r30, @selector(length));
    r32 = DYMsg(r7, @selector(textLabel));
    r33 = DYMsg(r32, @selector(setText:), ((r31 == 0) ? DYVal(@"未命名礼物" ) : DYVal(r30)));
    r34 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"unit");
    r35 = hook_or_fn_0x2a18cc(r34, v30, @"unit", @"gift");
    r36 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"count");
    r37 = hook_or_fn_0x2b3818(r36, v30, @"count", @"gift");
    r38 = DYMsg(r35, @selector(length));
    if (!r38) goto label_0x27e05c;
    r39 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"unitSource");
    r40 = DYMsg(r39, @selector(isEqual:), @"catalog");
    r41 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%@ 钻/件");
    goto label_0x27e068;

label_0x27df50: ;
    r42 = DYMsg(r3, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"localSender", objc_getClass("NSString"));
    r43 = DYMsg(r37, @selector(mutableCopy));
    r44 = DYMsg(r37, @selector(objectForKeyedSubscript:), @"gifts");
    r45 = DYMsg(r44, @selector(count));
    r46 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu 种礼物");
    r47 = DYMsg(r43, @selector(setObject:forKeyedSubscript:), r46, @"groupLabel");
    r48 = DYMsg(r43, @selector(setObject:forKeyedSubscript:), @"查看明细 ›", @"sourceLabel");
    r49 = DYMsg(r37, @selector(objectForKeyedSubscript:), @"name");
    r50 = hook_or_fn_0x2a18cc(r49, @"name", @"sourceLabel");
    r51 = DYMsg(r50, @selector(length));
    if (r51) goto label_0x27e030;
    r52 = DYMsg(r43, @selector(setObject:forKeyedSubscript:), @"观众", @"name");
    r53 = DYMsg(r37, @selector(objectForKeyedSubscript:), @"hidden");
    r54 = DYMsg(r53, @selector(boolValue));
    if (!(r54 & 1)) goto label_0x27e16c;
    goto label_0x27e194;

label_0x27e05c: ;

label_0x27e068: ;
    r55 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ 件 · %@");
    r56 = DYMsg(r42, @selector(detailTextLabel));
    r57 = DYMsg(r56, @selector(setText:), r55);
    if (!r38) goto label_0x27e0b0;
    r58 = DYMsg(r42, @selector(accessoryView));
    r59 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"total");
    r60 = hook_or_fn_0x2b3818(r59, @"total");
    r61 = DYMsg(r60, @selector(stringByAppendingString:), @" 钻");
    r62 = DYMsg(r58, @selector(setText:), r61);
    r63 = DYMsg(r58, @selector(sizeToFit));
    r64 = DYMsg(r58, @selector(bounds));
    r65 = DYMsg(r60, @selector(bounds));
    r66 = DYMsg(r58, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 44));
    goto label_0x27e21c;
    r67 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r68 = hook_or_fn_0x2a1970(r67, @"avatarURLs");

label_0x27e194: ;
    r69 = DYMsg(r55, @selector(row));
    r70 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), (r69 + 1));
    r71 = DYMsg(r70, @selector(stringValue));
    r72 = DYMsg(r42, @selector(bind:avatarURLs:rank:pk:), r3, r68, r71, 0);
    if ((r58 & 1)) goto label_0x27e1ec;
    r73 = DYMsg(r42, @selector(accessibilityTraits));
    r74 = DYMsg(r42, @selector(setAccessibilityTraits:), r3);
    r75 = DYMsg(r42, @selector(setAccessibilityHint:), @"查看该观众送出的礼物、数量和送礼值");
    return r42;

label_0x27de24: ;
label_0x27e030: ;
label_0x27e0b0: ;
label_0x27e16c: ;
label_0x27e1ec: ;
label_0x27e21c: ;
    return (id)DYVal();
}

// [0x27e244..0x27e32c]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 0);
    r2 = DYMsg(self, @selector(senderKey));
    if (!r2) goto label_0x27e284;
    goto label_0x27e31c;
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r4 = DYMsg(self, @selector(rows));
    r5 = DYMsg(r4, @selector(count));
    if (r3 >= r5) goto label_0x27e31c;
    r6 = DYMsg(tableView, @selector(contentOffset));
    r7 = DYMsg(self, @selector(setSavedOffset:), didSelectRowAtIndexPath);
    r8 = DYMsg(self, @selector(rows));
    r9 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r10 = DYMsg(r8, @selector(objectAtIndexedSubscript:), r9);
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"ledgerKey");
    r12 = DYMsg(self, @selector(setSenderKey:), r11);
    r13 = DYMsg(self, @selector(refreshNow));
    r14 = DYMsg(tableView, @selector(setContentOffset:), r11);
    return;

label_0x27e284: ;
label_0x27e31c: ;
    return;
}

// [0x27e32c..0x27e338]
- (id)table {
    return self->_table;
}

// [0x27e338..0x27e364]
- (void)setTable:(id)table {
    self->_table = table;
    return;
}

// [0x27e364..0x27e370]
- (id)info {
    return self->_info;
}

// [0x27e370..0x27e39c]
- (void)setInfo:(id)info {
    self->_info = info;
    return;
}

// [0x27e39c..0x27e3a8]
- (id)empty {
    return self->_empty;
}

// [0x27e3a8..0x27e3d4]
- (void)setEmpty:(id)empty {
    self->_empty = empty;
    return;
}

// [0x27e3d4..0x27e3e0]
- (id)back {
    return self->_back;
}

// [0x27e3e0..0x27e40c]
- (void)setBack:(id)back {
    self->_back = back;
    return;
}

// [0x27e40c..0x27e428]
- (id)ledger {
    return self->_ledger;
}

// [0x27e428..0x27e438]
- (void)setLedger:(id)ledger {
    self->_ledger = ledger;
    return;
}

// [0x27e438..0x27e444]
- (id)rows {
    return self->_rows;
}

// [0x27e444..0x27e450]
- (void)setRows:(id)rows {
    self->_rows = rows;
    return;
}

// [0x27e450..0x27e45c]
- (id)senderKey {
    return self->_senderKey;
}

// [0x27e45c..0x27e468]
- (void)setSenderKey:(id)senderKey {
    self->_senderKey = senderKey;
    return;
}

// [0x27e468..0x27e474]
- (id)stamp {
    return self->_stamp;
}

// [0x27e474..0x27e4a0]
- (void)setStamp:(id)stamp {
    self->_stamp = stamp;
    return;
}

// [0x27e4a0..0x27e4ac]
- (double)nextUpdate {
    return self->_nextUpdate;
}

// [0x27e4ac..0x27e4b8]
- (void)setNextUpdate:(double)nextUpdate {
    self->_nextUpdate = nextUpdate;
    return;
}

// [0x27e4b8..0x27e4c4]
- (BOOL)incomplete {
    return self->_incomplete;
}

// [0x27e4c4..0x27e4d0]
- (void)setIncomplete:(BOOL)incomplete {
    self->_incomplete = incomplete;
    return;
}

// [0x27e4d0..0x27e4dc]
- (double)savedOffset {
    return self->_savedOffset;
}

// [0x27e4dc..0x27e4e8]
- (void)setSavedOffset:(double)savedOffset {
    self->_savedOffset = savedOffset;
    return;
}


@end
