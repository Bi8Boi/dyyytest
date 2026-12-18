// ============================================================================
//  DILiveMysteryOverlayPage.mm
//  Subsystem : DI / Live
//  Hierarchy : DILiveMysteryOverlayPage : DY778LAPage
//  Layout    : Binary Class @ 0x883b80 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 11 methods, 2 helper/hook funcs
//  Pref Keys : DYInsLiveMysteryDataChangedNotification
//  Class Refs: DILiveMysteryOverlayCell, DY778LAStateCell, NSNotificationCenter, NSString, NSThread
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2059ec..0x2059f4]
DYVal hook_or_fn_0x2059ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] reloadSnapshot];
}

// [0x2059f4..0x205a54] // GlobalBlock struct @ 0x742aa0
DYVal __global_block_invoke_0x2059f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d8 = 0.0;
    r1 = [(id)arg1 lastSeenAt];
    r2 = [(id)arg2 lastSeenAt];
    if (d8 <= d0) goto label_0x205a2c;
    goto label_0x205a40;
    r3 = [(id)arg1 lastSeenAt];
    r4 = [(id)arg2 lastSeenAt];
    return (d8 > d0);

label_0x205a2c: ;
label_0x205a40: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DILiveMysteryOverlayPage

@implementation DILiveMysteryOverlayPage

// [0x20541c..0x205560] // Keys: DYInsLiveMysteryDataChangedNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [super viewDidLoad];
    r2 = [self heading];
    r3 = [(id)r2 setText:@"本场神秘人"];
    r4 = [self actions];
    r5 = hook_or_fn_0x2c24e4(@"清空", 0, @"清空本场神秘人记录", self);
    r6 = [(id)r4 addArrangedSubview:r5];
    r7 = [self addCloseAction];
    r8 = [self table];
    r9 = [DILiveMysteryOverlayCell class];
    r10 = [(id)r8 registerClass:r9 forCellReuseIdentifier:@"mystery_cell"];
    r11 = [self table];
    r12 = [DY778LAStateCell class];
    r13 = [(id)r11 registerClass:r12 forCellReuseIdentifier:@"mystery_empty"];
    r14 = [self reloadSnapshot];
    r15 = NSNotificationCenter.defaultCenter;
    r16 = [(id)r15 addObserver:self selector:@selector(reloadSnapshot) name:@"DYInsLiveMysteryDataChangedNotification" object:0];
    return;
}

// [0x205560..0x2055ac]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x2055ac..0x2055b0]
- (NSInteger)analysisTableStyle {
    return 0;
}

// [0x2055b0..0x2055f4]
- (void)clearTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x1ff318(self);
    r2 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0);
    r3 = [(id)g_data_0x88e000 removeAllObjects];
    r4 = [(id)g_data_0x88e008 removeAllObjects];
    r5 = [(id)g_data_0x88e010 removeAllObjects];
    r6 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0);
    r7 = [self reloadSnapshot];
    hook_or_fn_0x1fefa4(@"已清空本场神秘人记录", 2);
    return;
}

// [0x2055f4..0x20581c]
- (void)reloadSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x10, local_0x50, local_0x78;
    DYVal stack_chk_guard, v30, v8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x2056cc;
    r2 = hook_or_fn_0x1ff318(r1, v30);
    r3 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfb0, v30);
    r4 = [(id)g_data_0x88e000 allValues];
    r5 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfb0, v30);
    r6 = [(id)r4 sortedArrayUsingComparator:__global_block_0x2059f4];
    r7 = [self setRecords:r6];
    r8 = [self records];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x78 count:16];
    if (!r9) goto label_0x2056f8;

label_0x20567c: ;
    if ((*v8) == g_data_0x88e000) goto label_0x20568c;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x20568c: ;
    r11 = [v8[0] realNickname];
    r12 = [(id)r11 length];
    if ((0 + 1) < r9) goto label_0x205680;
    r13 = [(id)r8 countByEnumeratingWithState:&local_0x10 objects:&local_0x78 count:16];
    if (r13) goto label_0x20567c;
    goto label_0x2056fc;
    r14 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x50, &local_0x10, &local_0x78);
    goto label_0x205808;

label_0x2056f8: ;
    r15 = hook_or_fn_0x200964(r8);
    if (!(r15 & 1)) goto label_0x205780;
    r16 = [self records];
    r17 = [(id)r16 count];
    if (!r17) goto label_0x2057a8;
    r18 = [self records];
    r19 = [(id)r18 count];
    r20 = [NSString stringWithFormat:@"本场已捕获 %lu 位 · 已还原 %lu 位"];
    r21 = [self subtitle];
    r22 = [(id)r21 setText:r20];
    goto label_0x2057c8;

label_0x205780: ;
    r23 = [self subtitle];
    r24 = [(id)r23 setText:@"未开启 · 请在直播间工具开启神秘人识别"];
    goto label_0x2057c8;

label_0x2057a8: ;
    r25 = [self subtitle];
    r26 = [(id)r25 setText:@"实时监听进场 / 公屏 / 送礼中"];
    r27 = [self subtitle];
    r28 = hook_or_fn_0x2c9430(r27, 2, @"实时监听进场 / 公屏 / 送礼中");
    r29 = [self table];
    r30 = [(id)r29 reloadData];
    if ((*stack_chk_guard) != v8) goto label_0x205818;
    return;

label_0x205818: ;

label_0x205680: ;
label_0x2056cc: ;
label_0x2056fc: ;
label_0x2057c8: ;
label_0x205808: ;
    return;
}

// [0x20581c..0x205848]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = [self records];
    r2 = [(id)r1 count];
    return ((r2 > 1) ? r2 : (0 + 1));
}

// [0x205848..0x205948]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [self records];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x2058d4;
    r3 = [tableView dequeueReusableCellWithIdentifier:@"mystery_cell" forIndexPath:cellForRowAtIndexPath];
    r4 = [self records];
    r5 = [cellForRowAtIndexPath row];
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = [(id)r3 bindRecord:r6];
    goto label_0x205934;

label_0x2058d4: ;
    r8 = [(id)r4 dequeueReusableCellWithIdentifier:@"mystery_empty" forIndexPath:cellForRowAtIndexPath];
    r9 = [(id)r8 setGrouped:0 last:1];
    r10 = hook_or_fn_0x200964(r9, 0, 1);
    r11 = hook_or_fn_0x200964(((r10 != 0) ? @"暂未捕获到神秘人" : @"功能未开启"), 0, 1);
    r12 = [(id)r8 setTitle:((r10 != 0) ? @"暂未捕获到神秘人" : @"功能未开启") detail:((r11 != 0) ? @"有人以神秘人身份进场、发弹幕或送礼时将自动出现" : @"请先在直播间工具开启「查看神秘人真实信息」") loading:0];
    return r8;

label_0x205934: ;
    return (id)DYVal();
}

// [0x205948..0x2059c8]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath row];
    r3 = [self records];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x2059bc;
    r5 = [self records];
    r6 = [didSelectRowAtIndexPath row];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = hook_or_fn_0x1fe4d4(self, r7, r6, 1);

label_0x2059bc: ;
    return;
}

// [0x2059c8..0x2059d4]
- (id)records {
    return self->_records;
}

// [0x2059d4..0x2059e0]
- (void)setRecords:(id)records {
    self->_records = records;
    return;
}

// [0x2059e0..0x2059ec]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
