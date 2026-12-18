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
    r2 = [arg0[0x20] isEqual:((r1 == 0) ? @"" : r1)];
    if (!r2) goto label_0x362db8;
    r3 = hook_or_fn_0x362dcc(r1, arg1, ((r1 == 0) ? @"" : r1), arg3);
    r4 = [(id)r3 clearAccount:arg0[0x20]];
    r5 = [(id)*(arg0 + 0x28) reload];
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
    r1 = DY_SDK_CALL(dispatch_once, 0x88ee78, __global_block_0x362e18);
    goto label_0x362de8;
    return (DYVal)DYVal();
}

// [0x362e18..0x362e68] // GlobalBlock struct @ 0x748110 | Refs: DY778SLRecords, NSUserDefaults
DYVal __global_block_invoke_0x362e18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [[DY778SLRecords alloc] initWithDefaults:r1];
    g_data_0x88ee70 = r2;
    return r1;
}

#pragma mark - @implementation DY778SLHistoryController

@implementation DY778SLHistoryController

// [0x362324..0x362348]
- (id)init {
    DYVal r1;
    r1 = [super initWithStyle:2];
    return r1;
}

// [0x362348..0x362404]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [super viewDidLoad];
    r2 = [self setTitle:@"超级福袋记录"];
    if (!self) goto label_0x362384;
    r3 = [DAITheme applyAmberStyleToViewController:self];
    r4 = [self tableView];
    r5 = [(id)r4 setRowHeight:self];
    r6 = [self tableView];
    r7 = [(id)r6 setEstimatedRowHeight:self];
    r8 = [[UIBarButtonItem alloc] initWithTitle:@"清空" style:0 target:self action:@selector(clear)];
    r9 = [self navigationItem];
    r10 = [(id)r9 setRightBarButtonItem:r8];
    r11 = [self reload];
    return;

label_0x362384: ;
    return;
}

// [0x362404..0x3624b8]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    DYVal v4;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self reload];
    *&local_0x28 = /* weak */ self;
    r3 = [self->_accountTimer invalidate];
    r4 = [NSTimer scheduledTimerWithTimeInterval:1 repeats:&local_0x0 block:v4];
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
    r1 = [super viewDidDisappear:viewDidDisappear];
    r2 = [self presentedViewController];
    if (!r2) goto label_0x362500;
    r3 = [self isBeingDismissed];
    if (!r3) goto label_0x362520;

label_0x362504: ;
    r4 = [self->_accountTimer invalidate];
    self->_accountTimer = 0;

label_0x362518: ;
    return;

label_0x362520: ;
    r5 = [self navigationController];
    r6 = [(id)r5 isBeingDismissed];
    if (r6) goto label_0x362504;
    goto label_0x362518;

label_0x362500: ;
    return;
}

// [0x362544..0x362584]
- (void)dealloc {
    DYVal r1, r2;
    r1 = [self->_accountTimer invalidate];
    r2 = [super dealloc];
    return;
}

// [0x362584..0x3626c0]
- (void)reload {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = hook_or_fn_0x191df0(self);
    self->_account = ((r1 == 0) ? @"" : r1);
    r2 = hook_or_fn_0x362dcc(r1);
    r3 = [(id)r2 recordsForAccount:self->_account];
    self->_items = r3;
    r4 = [self tableView];
    r5 = [(id)r4 reloadData];
    r6 = [self->_items count];
    r7 = [self navigationItem];
    r8 = [(id)r7 rightBarButtonItem];
    r9 = [(id)r8 setEnabled:(r6 != 0)];
    r10 = [UIColor secondaryLabelColor];
    r11 = hook_or_fn_0x361f20((*UIFontTextStyleBody), r10, (r6 != 0));
    r12 = [(id)r11 setTextAlignment:1];
    r13 = [(id)r11 setText:@"暂无超级福袋记录\n参与或跳过活动后会显示在这里"];
    r14 = [self->_items count];
    r15 = [self tableView];
    r16 = [(id)r15 setBackgroundView:((r14 == 0) ? r11 : 0)];
    return;
}

// [0x3626c0..0x362754]
- (id)dateText:(id)dateText {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSNumber class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, dateText, r1, dateText);
    if (!(r2 & 1)) goto label_0x36273c;
    r3 = [NSDateFormatter new];
    r4 = [(id)r3 setDateFormat:@"MM-dd HH:mm:ss"];
    r5 = dateText.doubleValue;
    r6 = [NSDate dateWithTimeIntervalSince1970:@"MM-dd HH:mm:ss"];
    r7 = [(id)r3 stringFromDate:r6];
    goto label_0x362744;

label_0x36273c: ;
    return @"";

label_0x362744: ;
    return (id)DYVal();
}

// [0x362754..0x362764]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return [self->_items count];
}

// [0x362764..0x3629d4]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    r1 = [cellForRowAtIndexPath row];
    r2 = [self->_items objectAtIndexedSubscript:r1];
    r3 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:0];
    r4 = [(id)r2 objectForKeyedSubscript:@"title"];
    r5 = [(id)r3 textLabel];
    r6 = [(id)r5 setText:r4];
    r7 = [(id)r3 textLabel];
    r8 = [(id)r7 setNumberOfLines:0];
    r9 = [(id)r3 detailTextLabel];
    r10 = [(id)r9 setNumberOfLines:0];
    r11 = [(id)r2 objectForKeyedSubscript:@"updated"];
    r12 = [self dateText:r11];
    r13 = [(id)r2 objectForKeyedSubscript:@"roomTitle"];
    r14 = [(id)r2 objectForKeyedSubscript:@"message"];
    r15 = [NSString stringWithFormat:@"%@ · %@\n%@"];
    r16 = [(id)r3 detailTextLabel];
    r17 = [(id)r16 setText:r15];
    r18 = [(id)r2 objectForKeyedSubscript:@"confirmed"];
    r19 = [(id)r18 boolValue];
    r20 = [UIImage systemImageNamed:((r19 != 0) ? @"checkmark.seal.fill" : @"gift.circle")];
    r21 = [(id)r3 imageView];
    r22 = [(id)r21 setImage:r20];
    r23 = [(id)r2 objectForKeyedSubscript:@"confirmed"];
    r24 = [(id)r23 boolValue];
    if (!r24) goto label_0x36298c;
    r25 = [UIColor systemGreenColor];
    goto label_0x36299c;
    r26 = [DAITheme monoAccentBg];
    r27 = [(id)r3 imageView];
    r28 = [(id)r27 setTintColor:r26];
    r29 = [(id)r3 setAccessoryType:1];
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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = hook_or_fn_0x191df0(r1, v30, didSelectRowAtIndexPath, 1);
    r3 = [self->_account isEqual:((r2 == 0) ? @"" : r2)];
    if (!(r3 & 1)) goto label_0x362c20;
    r4 = [didSelectRowAtIndexPath row];
    r5 = [self->_items objectAtIndexedSubscript:r4];
    r6 = [(id)r5 objectForKeyedSubscript:@"roomTitle"];
    r7 = [(id)r5 objectForKeyedSubscript:@"conditions"];
    r8 = [(id)r7 componentsJoinedByString:@"\n"];
    r9 = [NSMutableString stringWithFormat:@"%@\n\n参与条件\n%@\n\n处理记录\n"];
    r10 = [(id)r5 objectForKeyedSubscript:@"events"];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r11) goto label_0x362bc4;

label_0x362b34: ;
    if ((*v8) == (*((r8 == 0) ? @"未记录" : r8))) goto label_0x362b44;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x362b44: ;
    r13 = [v8[0] objectForKeyedSubscript:@"time"];
    r14 = [self dateText:r13];
    r15 = [v8[0] objectForKeyedSubscript:@"message"];
    r16 = [(id)r9 appendFormat:@"%@  %@\n"];
    if ((0 + 1) < r11) goto label_0x362b38;
    r17 = [(id)r10 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r17) goto label_0x362b34;
    r18 = [(id)r9 appendString:@"\n这是历史记录，不会再次发送评论或报名。报名确认不代表中奖，开奖与领取请查看官方界面。"];
    r19 = [(id)r5 objectForKeyedSubscript:@"title"];
    r20 = hook_or_fn_0x192f04(self, ((r19 == 0) ? @"活动详情" : r19), r9, &local_0x70);
    goto label_0x362c28;

label_0x362c20: ;
    r21 = [(id)r5 reload];
    if ((*stack_chk_guard) != v8) goto label_0x362c3c;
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
    r1 = [self->_account copy];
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

// [0x362d34..0x362d64]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
