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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x27d558;
    r2 = [UILabel new];
    r1->_info = r2;
    r3 = [UIFont systemFontOfSize:frame weight:v3];
    r4 = [r1->_info setFont:r3];
    r5 = [UIColor secondaryLabelColor];
    r6 = [r1->_info setTextColor:r5];
    r7 = [r1->_info setNumberOfLines:2];
    r8 = [UIButton buttonWithType:1];
    r1->_back = r8;
    r9 = [r1->_back setTitle:@"‹ 返回本地榜" forState:0];
    r10 = [DAITheme monoAccentBg];
    r11 = [r1->_back setTintColor:r10];
    r12 = [UIFont systemFontOfSize:r10 weight:0];
    r13 = [r1->_back titleLabel];
    r14 = [(id)r13 setFont:r12];
    r15 = [r1->_back addTarget:r1 action:@selector(returnToList) forControlEvents:64];
    r16 = [r1->_back setHidden:1];
    r17 = [UILabel new];
    r1->_empty = r17;
    r18 = [r1->_empty setNumberOfLines:0];
    r19 = [r1->_empty setTextAlignment:1];
    r20 = [UIFont systemFontOfSize:14];
    r21 = [r1->_empty setFont:r20];
    r22 = [UIColor secondaryLabelColor];
    r23 = [r1->_empty setTextColor:r22];
    r24 = [[UITableView alloc] initWithFrame:0 style:@selector(returnToList)];
    r1->_table = r24;
    r25 = [r1->_table setDelegate:r1];
    r26 = [r1->_table setDataSource:r1];
    r27 = [UIColor clearColor];
    r28 = [r1->_table setBackgroundColor:r27];
    r29 = [r1->_table setRowHeight:r27];
    r30 = [r1->_table setEstimatedRowHeight:r27];
    r31 = [r1->_table setSeparatorStyle:0];
    r32 = [DY778LAContributorCell class];
    r33 = [r1->_table registerClass:r32 forCellReuseIdentifier:@"localSender"];
    r34 = [r1->_table setContentInsetAdjustmentBehavior:2];
    r35 = [UIRefreshControl new];
    r36 = [r1->_table setRefreshControl:r35];
    r37 = [r1->_table refreshControl];
    r38 = [(id)r37 addTarget:r1 action:@selector(refreshNow) forControlEvents:0x1000];
    r39 = [(id)r1 addSubview:r1->_info];
    r40 = [(id)r1 addSubview:r1->_back];
    r41 = [(id)r1 addSubview:r1->_table];

label_0x27d558: ;
    return r1;
}

// [0x27d564..0x27d65c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d3 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self back];
    r4 = [(id)r3 isHidden];
    r5 = [self back];
    r6 = [(id)r5 setFrame:CGRectMake(6, 0.0, 106, d3)];
    r7 = [self info];
    r8 = [(id)r7 setFrame:CGRectMake(((d8 - d9) + -10), 0.0, 106, d3)];
    r9 = [self bounds];
    r10 = [self table];
    r11 = [(id)r10 setFrame:CGRectMake(0.0, 0.0, 106, d3)];
    return;
}

// [0x27d65c..0x27d6c4]
- (void)refreshNow {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v2;
    r1 = [self setNextUpdate:v2];
    r2 = [self ledger];
    r3 = [self showLedger:r2];
    r4 = [self table];
    r5 = [(id)r4 refreshControl];
    r6 = [(id)r5 endRefreshing];
    return;
}

// [0x27d6c4..0x27d76c]
- (void)returnToList {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [self setSenderKey:0];
    r2 = [self refreshNow];
    r3 = [self table];
    r4 = [(id)r3 layoutIfNeeded];
    r5 = [self table];
    r6 = [(id)r5 contentSize];
    r7 = [self table];
    r8 = [(id)r7 bounds];
    r9 = [self savedOffset];
    r10 = [self table];
    r11 = [(id)r10 setContentOffset:0];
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
    r1 = [NSProcessInfo processInfo];
    r2 = [(id)r1 systemUptime];
    r3 = [self ledger];
    if (r3 == showLedger) goto label_0x27d8d8;
    r4 = [self setSenderKey:0];
    r5 = [self setSavedOffset:0];
    r6 = [self setLedger:showLedger];
    r7 = [self setNextUpdate:showLedger];
    r8 = [showLedger updated];
    r9 = [self setStamp:r8];
    r10 = [showLedger roomSenderRows];
    r11 = [self senderKey];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x27d980;
    r13 = [((r10 == 0) ? NSArray0__struct : r10) countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r13) goto label_0x27d988;

label_0x27d86c: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x27d87c;
    r14 = DY_SDK_CALL(objc_enumerationMutation, ((r10 == 0) ? NSArray0__struct : r10));

label_0x27d87c: ;
    r15 = [v8[0] objectForKeyedSubscript:@"ledgerKey"];
    r16 = [self senderKey];
    r17 = [(id)r15 isEqual:r16];
    if (r17) goto label_0x27d974;
    if ((0 + 1) < r13) goto label_0x27d870;
    r18 = [((r10 == 0) ? NSArray0__struct : r10) countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r18) goto label_0x27d86c;
    goto label_0x27d978;

label_0x27d8d8: ;
    if (!(*NSArray0__struct)) goto label_0x27dbd4;
    r19 = [self nextUpdate];
    if (d0 <= 0.0) goto label_0x27d934;
    r20 = [self nextUpdate];
    if (d8 > d0) goto label_0x27dbc0;
    r21 = [self table];
    r22 = [(id)r21 isDragging];
    if (r22) goto label_0x27dbbc;
    r23 = [self table];
    r24 = [(id)r23 isDecelerating];
    if ((r24 & 1)) goto label_0x27dbc0;
    r25 = [self nextUpdate];
    if (d0 <= 0.0) goto label_0x27d7d8;
    r26 = [self stamp];
    r27 = [(*NSArray0__struct) updated];
    if (r26 == r27) goto label_0x27dbf8;
    goto label_0x27d7d8;

label_0x27d978: ;
    goto label_0x27d98c;

label_0x27d980: ;
    goto label_0x27d990;

label_0x27d988: ;

label_0x27d990: ;
    r28 = [showLedger incomplete];
    r29 = [self setIncomplete:r28];
    if (0) goto label_0x27d9ac;
    r30 = [self setSenderKey:0];

label_0x27d9ac: ;
    r31 = [self back];
    r32 = [(id)r31 setHidden:(0 == 0)];
    r33 = [0 objectForKeyedSubscript:@"name"];
    r34 = hook_or_fn_0x2a18cc(r33, @"name");
    if (!0) goto label_0x27da64;
    r35 = [(id)r34 length];
    r36 = [0 objectForKeyedSubscript:@"contribution"];
    r37 = hook_or_fn_0x2b3818(r36, @"contribution");
    r38 = [NSString stringWithFormat:@"%@ · 共 %@ 钻"];
    goto label_0x27da84;

label_0x27da64: ;
    r39 = [self incomplete];

label_0x27da84: ;
    r40 = [self info];
    r41 = [(id)r40 setText:((r39 != 0) ? @"仅统计本机入场后收到的礼物，部分消息缺失" : @"仅统计本机入场后收到的礼物，点送礼值看明细")];
    if (!0) goto label_0x27dae4;
    r42 = [self empty];
    r43 = [(id)r42 setText:((showLedger == 0) ? @"正在确认本房间…" : @"入场后暂未收到可统计的礼物")];
    r44 = [0 objectForKeyedSubscript:@"gifts"];
    goto label_0x27db04;
    r45 = [self empty];
    r46 = [(id)r45 setText:((showLedger == 0) ? @"正在确认本房间…" : @"入场后暂未收到可统计的礼物")];

label_0x27db04: ;
    r47 = [self rows];
    r48 = [(id)r47 isEqual:r26];
    if ((r48 & 1)) goto label_0x27db60;
    r49 = [self setRows:r26];
    r50 = [UIView performWithoutAnimation:&local_0x18];
    r51 = [(id)r26 count];
    if (!r51) goto label_0x27db74;
    goto label_0x27db88;

label_0x27db74: ;
    r52 = [self empty];

label_0x27db88: ;
    r53 = [self table];
    r54 = [(id)r53 setBackgroundView:r52];
    if (r51) goto label_0x27dbac;
    r55 = [self setNeedsLayout];
    if ((*stack_chk_guard) != v8) goto label_0x27dc20;
    return;

label_0x27dbd4: ;
    r56 = [self rows];
    r57 = [(id)r56 count];
    if (r57) goto label_0x27d7c8;
    goto label_0x27d8e0;

label_0x27dbf8: ;
    r58 = [self incomplete];
    r59 = [showLedger incomplete];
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
    r1 = [self rows];
    r2 = [(id)r1 count];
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
    r1 = [self rows];
    r2 = [cellForRowAtIndexPath row];
    r3 = [(id)r1 objectAtIndexedSubscript:r2];
    r4 = [self senderKey];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x27df50;
    r6 = [tableView dequeueReusableCellWithIdentifier:@"gift"];
    if (r6) goto label_0x27de24;
    r7 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:@"gift"];
    r8 = [UIColor clearColor];
    r9 = [(id)r7 setBackgroundColor:r8];
    r10 = [UIFont systemFontOfSize:r8 weight:@"gift"];
    r11 = [(id)r7 textLabel];
    r12 = [(id)r11 setFont:r10];
    r13 = [UIFont systemFontOfSize:12];
    r14 = [(id)r7 detailTextLabel];
    r15 = [(id)r14 setFont:r13];
    r16 = [UIColor secondaryLabelColor];
    r17 = [(id)r7 detailTextLabel];
    r18 = [(id)r17 setTextColor:r16];
    r19 = [(id)r7 setSelectionStyle:0];
    r20 = [UILabel new];
    r21 = [DAITheme monoAccentBg];
    r22 = [(id)r20 setTextColor:r21];
    r23 = [(id)r20 setTextAlignment:2];
    r24 = [UIFont monospacedDigitSystemFontOfSize:2 weight:@"gift"];
    r25 = [(id)r20 setFont:r24];
    r26 = [(id)r20 setAdjustsFontSizeToFitWidth:1];
    r27 = [(id)r20 setMinimumScaleFactor:1];
    r28 = [(id)r7 setAccessoryView:r20];
    r29 = [(id)r3 objectForKeyedSubscript:@"name"];
    r30 = hook_or_fn_0x2a18cc(r29, v30, @"name", @"gift");
    r31 = [(id)r30 length];
    r32 = [(id)r7 textLabel];
    r33 = [(id)r32 setText:((r31 == 0) ? @"未命名礼物" : r30)];
    r34 = [(id)r3 objectForKeyedSubscript:@"unit"];
    r35 = hook_or_fn_0x2a18cc(r34, v30, @"unit", @"gift");
    r36 = [(id)r3 objectForKeyedSubscript:@"count"];
    r37 = hook_or_fn_0x2b3818(r36, v30, @"count", @"gift");
    r38 = [(id)r35 length];
    if (!r38) goto label_0x27e05c;
    r39 = [(id)r3 objectForKeyedSubscript:@"unitSource"];
    r40 = [(id)r39 isEqual:@"catalog"];
    r41 = [NSString stringWithFormat:@"%@%@ 钻/件"];
    goto label_0x27e068;

label_0x27df50: ;
    r42 = [(id)r3 dequeueReusableCellWithIdentifier:@"localSender" forIndexPath:NSString];
    r43 = [(id)r37 mutableCopy];
    r44 = [(id)r37 objectForKeyedSubscript:@"gifts"];
    r45 = [(id)r44 count];
    r46 = [NSString stringWithFormat:@"%lu 种礼物"];
    r47 = [(id)r43 setObject:r46 forKeyedSubscript:@"groupLabel"];
    r48 = [(id)r43 setObject:@"查看明细 ›" forKeyedSubscript:@"sourceLabel"];
    r49 = [(id)r37 objectForKeyedSubscript:@"name"];
    r50 = hook_or_fn_0x2a18cc(r49, @"name", @"sourceLabel");
    r51 = [(id)r50 length];
    if (r51) goto label_0x27e030;
    r52 = [(id)r43 setObject:@"观众" forKeyedSubscript:@"name"];
    r53 = [(id)r37 objectForKeyedSubscript:@"hidden"];
    r54 = [(id)r53 boolValue];
    if (!(r54 & 1)) goto label_0x27e16c;
    goto label_0x27e194;

label_0x27e05c: ;

label_0x27e068: ;
    r55 = [NSString stringWithFormat:@"%@ 件 · %@"];
    r56 = [(id)r42 detailTextLabel];
    r57 = [(id)r56 setText:r55];
    if (!r38) goto label_0x27e0b0;
    r58 = [(id)r42 accessoryView];
    r59 = [(id)r3 objectForKeyedSubscript:@"total"];
    r60 = hook_or_fn_0x2b3818(r59, @"total");
    r61 = [(id)r60 stringByAppendingString:@" 钻"];
    r62 = [(id)r58 setText:r61];
    r63 = [(id)r58 sizeToFit];
    r64 = [(id)r58 bounds];
    r65 = [(id)r60 bounds];
    r66 = [(id)r58 setFrame:CGRectMake(0.0, 0.0, d2, 44)];
    goto label_0x27e21c;
    r67 = [(id)r3 objectForKeyedSubscript:@"avatarURLs"];
    r68 = hook_or_fn_0x2a1970(r67, @"avatarURLs");

label_0x27e194: ;
    r69 = [(id)r55 row];
    r70 = [NSNumber numberWithInteger:(r69 + 1)];
    r71 = [(id)r70 stringValue];
    r72 = [(id)r42 bind:r3 avatarURLs:r68 rank:r71 pk:0];
    if ((r58 & 1)) goto label_0x27e1ec;
    r73 = [(id)r42 accessibilityTraits];
    r74 = [(id)r42 setAccessibilityTraits:r3];
    r75 = [(id)r42 setAccessibilityHint:@"查看该观众送出的礼物、数量和送礼值"];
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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:0];
    r2 = [self senderKey];
    if (!r2) goto label_0x27e284;
    goto label_0x27e31c;
    r3 = [didSelectRowAtIndexPath row];
    r4 = [self rows];
    r5 = [(id)r4 count];
    if (r3 >= r5) goto label_0x27e31c;
    r6 = [tableView contentOffset];
    r7 = [self setSavedOffset:didSelectRowAtIndexPath];
    r8 = [self rows];
    r9 = [didSelectRowAtIndexPath row];
    r10 = [(id)r8 objectAtIndexedSubscript:r9];
    r11 = [(id)r10 objectForKeyedSubscript:@"ledgerKey"];
    r12 = [self setSenderKey:r11];
    r13 = [self refreshNow];
    r14 = [tableView setContentOffset:r11];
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

// [0x27e4e8..0x27e530]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
