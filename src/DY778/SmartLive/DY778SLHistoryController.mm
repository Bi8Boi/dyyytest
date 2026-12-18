// ============================================================================
//  DY778SLHistoryController.mm
//  Subsystem : DY778 / SmartLive
//  Hierarchy : DY778SLHistoryController : UITableViewController
//  Layout    : Binary Class @ 0x886e20 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 18 methods, 3 helper/hook funcs
//  Class Refs: DAITheme, DY778SLRecords, NSDate, NSDateFormatter, NSMutableString, NSNumber, NSString, NSTimer (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x362d64..0x362dcc]
DYVal hook_or_fn_0x362d64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x191df0(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(isEqual:), ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)));
    if (!r2) goto label_0x362db8;
    r3 = hook_or_fn_0x362dcc(r1, arg1, ((r1 == 0) ? DYVal(@"" ) : DYVal(r1)), arg3);
    r4 = DYMsg(r3, @selector(clearAccount:), arg0[0x20]);
    r5 = DYMsg(*(arg0 + 0x28), @selector(reload));
    return *(arg0 + 0x28);

label_0x362db8: ;
    return (DYVal)DYVal();
}

// [0x362dcc..0x362e18]
DYVal hook_or_fn_0x362dcc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88ee78 != -1) goto label_0x362e00;

label_0x362de8: ;
    return g_data_0x88ee70;

label_0x362e00: ;
    r1 = DYCallSDK(dispatch_once, 0x88ee78, __global_block_0x362e18);
    goto label_0x362de8;
    return (DYVal)DYVal();
}

// [0x362e18..0x362e68] // GlobalBlock struct @ 0x748110 | Refs: DY778SLRecords, NSUserDefaults
DYVal __global_block_invoke_0x362e18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(DYMsg(objc_getClass("DY778SLRecords"), @selector(alloc)), @selector(initWithDefaults:), r1);
    g_data_0x88ee70 = r2;
    return r1;
}

#pragma mark - @implementation DY778SLHistoryController

@implementation DY778SLHistoryController

// [0x362324..0x362348]
- (id)init {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SLHistoryController")), @selector(initWithStyle:), 2);
    return r1;
}

// [0x362348..0x362404]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SLHistoryController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(setTitle:), @"超级福袋记录");
    if (!self) goto label_0x362384;
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);
    r4 = DYMsg(self, @selector(tableView));
    r5 = DYMsg(r4, @selector(setRowHeight:), self);
    r6 = DYMsg(self, @selector(tableView));
    r7 = DYMsg(r6, @selector(setEstimatedRowHeight:), self);
    r8 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithTitle:style:target:action:), @"清空", 0, self, @selector(clear));
    r9 = DYMsg(self, @selector(navigationItem));
    r10 = DYMsg(r9, @selector(setRightBarButtonItem:), r8);
    r11 = DYMsg(self, @selector(reload));
    return;

label_0x362384: ;
    return;
}

// [0x362404..0x3624b8]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SLHistoryController")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(reload));
    *&local_0x28 = /* weak */ self;
    r3 = DYMsg(self->_accountTimer, @selector(invalidate));
    r4 = DYMsg(objc_getClass("NSTimer"), @selector(scheduledTimerWithTimeInterval:repeats:block:), 1, &local_0x0, v4);
    self->_accountTimer = r4;
    return;
    goto label_0x3624b0;
    r5 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x28, 1, &local_0x0);

label_0x3624b0: ;
    return;
}

// [0x3624b8..0x362544]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SLHistoryController")), @selector(viewDidDisappear:), viewDidDisappear);
    r2 = DYMsg(self, @selector(presentedViewController));
    if (!r2) goto label_0x362500;
    r3 = DYMsg(self, @selector(isBeingDismissed));
    if (!r3) goto label_0x362520;

label_0x362504: ;
    r4 = DYMsg(self->_accountTimer, @selector(invalidate));
    self->_accountTimer = 0;

label_0x362518: ;
    return;

label_0x362520: ;
    r5 = DYMsg(self, @selector(navigationController));
    r6 = DYMsg(r5, @selector(isBeingDismissed));
    if (r6) goto label_0x362504;
    goto label_0x362518;

label_0x362500: ;
    return;
}

// [0x362544..0x362584]
- (void)dealloc {
    DYVal r1, r2;
    r1 = DYMsg(self->_accountTimer, @selector(invalidate));
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778SLHistoryController")), @selector(dealloc));
    return;
}

// [0x362584..0x3626c0]
- (void)reload {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = hook_or_fn_0x191df0(self);
    self->_account = ((r1 == 0) ? DYVal(@"" ) : DYVal(r1));
    r2 = hook_or_fn_0x362dcc(r1);
    r3 = DYMsg(r2, @selector(recordsForAccount:), self->_account);
    self->_items = r3;
    r4 = DYMsg(self, @selector(tableView));
    r5 = DYMsg(r4, @selector(reloadData));
    r6 = DYMsg(self->_items, @selector(count));
    r7 = DYMsg(self, @selector(navigationItem));
    r8 = DYMsg(r7, @selector(rightBarButtonItem));
    r9 = DYMsg(r8, @selector(setEnabled:), (r6 != 0));
    r10 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r11 = hook_or_fn_0x361f20(DYVal(UIFontTextStyleBody), r10, (r6 != 0));
    r12 = DYMsg(r11, @selector(setTextAlignment:), 1);
    r13 = DYMsg(r11, @selector(setText:), @"暂无超级福袋记录\n参与或跳过活动后会显示在这里");
    r14 = DYMsg(self->_items, @selector(count));
    r15 = DYMsg(self, @selector(tableView));
    r16 = DYMsg(r15, @selector(setBackgroundView:), ((r14 == 0) ? DYVal(r11 ) : DYVal(0)));
    return;
}

// [0x3626c0..0x362754]
- (id)dateText:(id)dateText {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, dateText, r1, dateText);
    if (!(r2 & 1)) goto label_0x36273c;
    r3 = DYMsg(objc_getClass("NSDateFormatter"), @selector(new));
    r4 = DYMsg(r3, @selector(setDateFormat:), @"MM-dd HH:mm:ss");
    r5 = DYMsg(dateText, @selector(doubleValue));
    r6 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), @"MM-dd HH:mm:ss");
    r7 = DYMsg(r3, @selector(stringFromDate:), r6);
    goto label_0x362744;

label_0x36273c: ;
    return @"";

label_0x362744: ;
    return (id)DYVal();
}

// [0x362754..0x362764]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return DYMsg(self->_items, @selector(count));
}

// [0x362764..0x3629d4]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    r1 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r2 = DYMsg(self->_items, @selector(objectAtIndexedSubscript:), r1);
    r3 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, 0);
    r4 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"title");
    r5 = DYMsg(r3, @selector(textLabel));
    r6 = DYMsg(r5, @selector(setText:), r4);
    r7 = DYMsg(r3, @selector(textLabel));
    r8 = DYMsg(r7, @selector(setNumberOfLines:), 0);
    r9 = DYMsg(r3, @selector(detailTextLabel));
    r10 = DYMsg(r9, @selector(setNumberOfLines:), 0);
    r11 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"updated");
    r12 = DYMsg(self, @selector(dateText:), r11);
    r13 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"roomTitle");
    r14 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"message");
    r15 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@\n%@");
    r16 = DYMsg(r3, @selector(detailTextLabel));
    r17 = DYMsg(r16, @selector(setText:), r15);
    r18 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"confirmed");
    r19 = DYMsg(r18, @selector(boolValue));
    r20 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), ((r19 != 0) ? DYVal(@"checkmark.seal.fill" ) : DYVal(@"gift.circle")));
    r21 = DYMsg(r3, @selector(imageView));
    r22 = DYMsg(r21, @selector(setImage:), r20);
    r23 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"confirmed");
    r24 = DYMsg(r23, @selector(boolValue));
    if (!r24) goto label_0x36298c;
    r25 = DYMsg(objc_getClass("UIColor"), @selector(systemGreenColor));
    goto label_0x36299c;
    r26 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r27 = DYMsg(r3, @selector(imageView));
    r28 = DYMsg(r27, @selector(setTintColor:), r26);
    r29 = DYMsg(r3, @selector(setAccessoryType:), 1);
    return r3;

label_0x36298c: ;
label_0x36299c: ;
    return (id)DYVal();
}

// [0x3629d4..0x362c40]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = hook_or_fn_0x191df0(r1, v30, didSelectRowAtIndexPath, 1);
    r3 = DYMsg(self->_account, @selector(isEqual:), ((r2 == 0) ? DYVal(@"" ) : DYVal(r2)));
    if (!(r3 & 1)) goto label_0x362c20;
    r4 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r5 = DYMsg(self->_items, @selector(objectAtIndexedSubscript:), r4);
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"roomTitle");
    r7 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"conditions");
    r8 = DYMsg(r7, @selector(componentsJoinedByString:), @"\n");
    r9 = DYMsg(objc_getClass("NSMutableString"), @selector(stringWithFormat:), @"%@\n\n参与条件\n%@\n\n处理记录\n");
    r10 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"events");
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r11) goto label_0x362bc4;

label_0x362b34: ;
    if ((*DYVal(v8)) == (*((r8 == 0) ? DYVal(@"未记录" ) : DYVal(r8)))) goto label_0x362b44;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x362b44: ;
    r13 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"time");
    r14 = DYMsg(self, @selector(dateText:), r13);
    r15 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"message");
    r16 = DYMsg(r9, @selector(appendFormat:), @"%@  %@\n");
    if ((0 + 1) < r11) goto label_0x362b38;
    r17 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r17) goto label_0x362b34;
    r18 = DYMsg(r9, @selector(appendString:), @"\n这是历史记录，不会再次发送评论或报名。报名确认不代表中奖，开奖与领取请查看官方界面。");
    r19 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"title");
    r20 = hook_or_fn_0x192f04(self, ((r19 == 0) ? DYVal(@"活动详情" ) : DYVal(r19)), r9, &local_0x70);
    goto label_0x362c28;

label_0x362c20: ;
    r21 = DYMsg(r5, @selector(reload));
    if (stack_chk_guard != v8) goto label_0x362c3c;
    return;

label_0x362c3c: ;

label_0x362b38: ;
label_0x362bc4: ;
label_0x362c28: ;
    return;
}

// [0x362c40..0x362ccc]
- (void)clear {
    DYVal r1, r2;
    DYVal v29;
    r1 = DYMsg(self->_account, @selector(copy));
    *(v29 - 0x28) = /* weak */ self;
    r2 = hook_or_fn_0x192fe4(self, @"清空超级福袋记录", @"仅清空当前账号的历史记录，不影响本轮参与和操作去重。", @"清空");
    return;
}

// [0x362ccc..0x362cd8]
- (id)items {
    return self->_items;
}

// [0x362cd8..0x362ce4]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}

// [0x362ce4..0x362cf0]
- (id)account {
    return self->_account;
}

// [0x362cf0..0x362cfc]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x362cfc..0x362d08]
- (id)accountTimer {
    return self->_accountTimer;
}

// [0x362d08..0x362d34]
- (void)setAccountTimer:(id)accountTimer {
    self->_accountTimer = accountTimer;
    return;
}


@end
