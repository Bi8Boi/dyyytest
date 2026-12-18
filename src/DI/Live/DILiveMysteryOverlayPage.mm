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
    return DYMsg(arg0[0x20], @selector(reloadSnapshot));
}

// [0x2059f4..0x205a54] // GlobalBlock struct @ 0x742aa0
DYVal __global_block_invoke_0x2059f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg1, @selector(lastSeenAt));
    r2 = DYMsg(arg2, @selector(lastSeenAt));
    if (d8 <= d0) goto label_0x205a2c;
    goto label_0x205a40;
    r3 = DYMsg(arg1, @selector(lastSeenAt));
    r4 = DYMsg(arg2, @selector(lastSeenAt));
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiveMysteryOverlayPage")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(heading));
    r3 = DYMsg(r2, @selector(setText:), @"本场神秘人");
    r4 = DYMsg(self, @selector(actions));
    r5 = hook_or_fn_0x2c24e4(@"清空", 0, @"清空本场神秘人记录", self);
    r6 = DYMsg(r4, @selector(addArrangedSubview:), r5);
    r7 = DYMsg(self, @selector(addCloseAction));
    r8 = DYMsg(self, @selector(table));
    r9 = DYMsg(objc_getClass("DILiveMysteryOverlayCell"), @selector(class));
    r10 = DYMsg(r8, @selector(registerClass:forCellReuseIdentifier:), r9, @"mystery_cell");
    r11 = DYMsg(self, @selector(table));
    r12 = DYMsg(objc_getClass("DY778LAStateCell"), @selector(class));
    r13 = DYMsg(r11, @selector(registerClass:forCellReuseIdentifier:), r12, @"mystery_empty");
    r14 = DYMsg(self, @selector(reloadSnapshot));
    r15 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r16 = DYMsg(r15, @selector(addObserver:selector:name:object:), self, @selector(reloadSnapshot), @"DYInsLiveMysteryDataChangedNotification", 0);
    return;
}

// [0x205560..0x2055ac]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DILiveMysteryOverlayPage")), @selector(dealloc));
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
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0);
    r3 = DYMsg(g_data_0x88e000, @selector(removeAllObjects));
    r4 = DYMsg(g_data_0x88e008, @selector(removeAllObjects));
    r5 = DYMsg(g_data_0x88e010, @selector(removeAllObjects));
    r6 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0);
    r7 = DYMsg(self, @selector(reloadSnapshot));
    hook_or_fn_0x1fefa4(@"已清空本场神秘人记录", 2);
    return;
}

// [0x2055f4..0x20581c]
- (void)reloadSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x10, local_0x50, local_0x78;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x2056cc;
    r2 = hook_or_fn_0x1ff318(r1, v30);
    r3 = DYCallSDK(os_unfair_lock_lock, 0x88bfb0, v30);
    r4 = DYMsg(g_data_0x88e000, @selector(allValues));
    r5 = DYCallSDK(os_unfair_lock_unlock, 0x88bfb0, v30);
    r6 = DYMsg(r4, @selector(sortedArrayUsingComparator:), __global_block_0x2059f4);
    r7 = DYMsg(self, @selector(setRecords:), r6);
    r8 = DYMsg(self, @selector(records));
    r9 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x78, 16);
    if (!r9) goto label_0x2056f8;

label_0x20567c: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x20568c;
    r10 = DYCallSDK(objc_enumerationMutation, r8);

label_0x20568c: ;
    r11 = DYMsg(v8[0], @selector(realNickname));
    r12 = DYMsg(r11, @selector(length));
    if ((0 + 1) < r9) goto label_0x205680;
    r13 = DYMsg(r8, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x78, 16);
    if (r13) goto label_0x20567c;
    goto label_0x2056fc;
    r14 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x50, &local_0x10, &local_0x78);
    goto label_0x205808;

label_0x2056f8: ;
    r15 = hook_or_fn_0x200964(r8);
    if (!(r15 & 1)) goto label_0x205780;
    r16 = DYMsg(self, @selector(records));
    r17 = DYMsg(r16, @selector(count));
    if (!r17) goto label_0x2057a8;
    r18 = DYMsg(self, @selector(records));
    r19 = DYMsg(r18, @selector(count));
    r20 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"本场已捕获 %lu 位 · 已还原 %lu 位");
    r21 = DYMsg(self, @selector(subtitle));
    r22 = DYMsg(r21, @selector(setText:), r20);
    goto label_0x2057c8;

label_0x205780: ;
    r23 = DYMsg(self, @selector(subtitle));
    r24 = DYMsg(r23, @selector(setText:), @"未开启 · 请在直播间工具开启神秘人识别");
    goto label_0x2057c8;

label_0x2057a8: ;
    r25 = DYMsg(self, @selector(subtitle));
    r26 = DYMsg(r25, @selector(setText:), @"实时监听进场 / 公屏 / 送礼中");
    r27 = DYMsg(self, @selector(subtitle));
    r28 = hook_or_fn_0x2c9430(r27, 2, @"实时监听进场 / 公屏 / 送礼中");
    r29 = DYMsg(self, @selector(table));
    r30 = DYMsg(r29, @selector(reloadData));
    if (stack_chk_guard != v8) goto label_0x205818;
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
    r1 = DYMsg(self, @selector(records));
    r2 = DYMsg(r1, @selector(count));
    return ((r2 > 1) ? r2 : (0 + 1));
}

// [0x205848..0x205948]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(records));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x2058d4;
    r3 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"mystery_cell", cellForRowAtIndexPath);
    r4 = DYMsg(self, @selector(records));
    r5 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(r3, @selector(bindRecord:), r6);
    goto label_0x205934;

label_0x2058d4: ;
    r8 = DYMsg(r4, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"mystery_empty", cellForRowAtIndexPath);
    r9 = DYMsg(r8, @selector(setGrouped:last:), 0, 1);
    r10 = hook_or_fn_0x200964(r9, 0, 1);
    r11 = hook_or_fn_0x200964(((r10 != 0) ? DYVal(@"暂未捕获到神秘人" ) : DYVal(@"功能未开启")), 0, 1);
    r12 = DYMsg(r8, @selector(setTitle:detail:loading:), ((r10 != 0) ? DYVal(@"暂未捕获到神秘人" ) : DYVal(@"功能未开启")), ((r11 != 0) ? DYVal(@"有人以神秘人身份进场、发弹幕或送礼时将自动出现" ) : DYVal(@"请先在直播间工具开启「查看神秘人真实信息」")), 0);
    return r8;

label_0x205934: ;
    return (id)DYVal();
}

// [0x205948..0x2059c8]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r3 = DYMsg(self, @selector(records));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x2059bc;
    r5 = DYMsg(self, @selector(records));
    r6 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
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


@end
