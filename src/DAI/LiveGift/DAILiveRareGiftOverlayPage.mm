// ============================================================================
//  DAILiveRareGiftOverlayPage.mm
//  Subsystem : DAI / LiveGift
//  Hierarchy : DAILiveRareGiftOverlayPage : DY778LAPage
//  Layout    : Binary Class @ 0x883450 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 13 methods, 1 helper/hook funcs
//  Pref Keys : dai_v103_live_rare_gifts
//  Class Refs: DAILiveLocalGift, DAILiveRareGiftOverlayCell, DY778LAStateCell, NSString, NSUserDefaults
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1bca80..0x1bcac0]
DYVal hook_or_fn_0x1bca80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88ba58 == *(arg0 + 0x20)) goto label_0x1bcab0;
    return *(arg0 + 0x20);

label_0x1bcab0: ;
    g_data_0x88ba58 = 0;
    return g_data_0x88ba58;
}

#pragma mark - @implementation DAILiveRareGiftOverlayPage

@implementation DAILiveRareGiftOverlayPage

// [0x1bcac0..0x1bcbd8]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DAILiveRareGiftOverlayPage")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(heading));
    r3 = DYMsg(r2, @selector(setText:), @"稀有礼物库");
    r4 = DYMsg(self, @selector(actions));
    r5 = hook_or_fn_0x2c24e4(@"清空", 0, @"清空已捕获的稀有礼物", self);
    r6 = DYMsg(r4, @selector(addArrangedSubview:), r5);
    r7 = DYMsg(self, @selector(addCloseAction));
    r8 = DYMsg(self, @selector(table));
    r9 = DYMsg(objc_getClass("DAILiveRareGiftOverlayCell"), @selector(class));
    r10 = DYMsg(r8, @selector(registerClass:forCellReuseIdentifier:), r9, @"rare_gift_cell");
    r11 = DYMsg(self, @selector(table));
    r12 = DYMsg(objc_getClass("DY778LAStateCell"), @selector(class));
    r13 = DYMsg(r11, @selector(registerClass:forCellReuseIdentifier:), r12, @"rare_gift_empty");
    r14 = DYMsg(self, @selector(reloadSnapshot));
    return;
}

// [0x1bcbd8..0x1bcbdc]
- (NSInteger)analysisTableStyle {
    return 0;
}

// [0x1bcbdc..0x1bcc34] // Keys: dai_v103_live_rare_gifts
- (void)clearTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4);
    r2 = DYMsg(g_data_0x88d668, @selector(removeAllObjects));
    r3 = DYMsg(g_data_0x88d670, @selector(removeAllObjects));
    r4 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r5 = DYMsg(r4, @selector(removeObjectForKey:), @"dai_v103_live_rare_gifts");
    r6 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, @"dai_v103_live_rare_gifts");
    r7 = DYMsg(self, @selector(reloadSnapshot));
    hook_or_fn_0x1b9b54(@"已清空稀有礼物库", @"dai_v103_live_rare_gifts");
    return;
}

// [0x1bcc34..0x1bcd50]
- (void)reloadSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = hook_or_fn_0x1ba9fc(self);
    r2 = DYCallSDK(os_unfair_lock_lock, 0x88bfa4);
    r3 = DYMsg(g_data_0x88d668, @selector(copy));
    r4 = DYMsg(self, @selector(setItems:), ((r3 == 0) ? DYVal(NSArray0__struct ) : DYVal(r3)));
    r5 = DYCallSDK(os_unfair_lock_unlock, 0x88bfa4, ((r3 == 0) ? DYVal(NSArray0__struct ) : DYVal(r3)));
    r6 = DYMsg(self, @selector(items));
    r7 = DYMsg(r6, @selector(count));
    if (!r7) goto label_0x1bccec;
    r8 = DYMsg(self, @selector(items));
    r9 = DYMsg(r8, @selector(count));
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已捕获 %lu 款 · 点按重放特效");
    r11 = DYMsg(self, @selector(subtitle));
    r12 = DYMsg(r11, @selector(setText:), r10);
    goto label_0x1bcd0c;

label_0x1bccec: ;
    r13 = DYMsg(self, @selector(subtitle));
    r14 = DYMsg(r13, @selector(setText:), @"开启本地刷礼后自动捕获直播间稀有礼物");
    r15 = DYMsg(self, @selector(subtitle));
    r16 = hook_or_fn_0x2c9430(r15, 1, @"开启本地刷礼后自动捕获直播间稀有礼物");
    r17 = DYMsg(self, @selector(table));
    r18 = DYMsg(r17, @selector(reloadData));
    return;

label_0x1bcd0c: ;
    return;
}

// [0x1bcd50..0x1bcd7c]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(items));
    r2 = DYMsg(r1, @selector(count));
    return ((r2 > 1) ? r2 : (0 + 1));
}

// [0x1bcd7c..0x1bcdc0]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(items));
    r2 = DYMsg(r1, @selector(count));
    return DYVal(UITableViewAutomaticDimension);
}

// [0x1bcdc0..0x1bce9c]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsg(self, @selector(items));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x1bce50;
    r3 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"rare_gift_cell", cellForRowAtIndexPath);
    r4 = DYMsg(self, @selector(items));
    r5 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(r3, @selector(bindItem:), r6);
    goto label_0x1bce8c;

label_0x1bce50: ;
    r8 = DYMsg(r4, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"rare_gift_empty", cellForRowAtIndexPath);
    r9 = DYMsg(r8, @selector(setGrouped:last:), 0, 1);
    r10 = DYMsg(r8, @selector(setTitle:detail:loading:), @"暂未捕获到稀有礼物", @"开启本地刷礼后进入直播间，他人送出稀有特效礼物会自动收藏", 0);
    return r8;

label_0x1bce8c: ;
    return (id)DYVal();
}

// [0x1bce9c..0x1bcf90]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x8;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r3 = DYMsg(self, @selector(items));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x1bcf84;
    r5 = DYMsg(self, @selector(items));
    r6 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"giftId");
    r9 = DYMsg(r8, @selector(longLongValue));
    r10 = DYMsg(objc_getClass("DAILiveLocalGift"), @selector(isCurrentlyActive));
    if (!(r10 & 1)) goto label_0x1bcf70;
    r11 = DYMsg(self, @selector(hostOverlay));
    if (!r11) goto label_0x1bcf78;
    r12 = DYMsg(r11, @selector(closeAnimated:), 1);
    r13 = DYCallSDK(dispatch_time, 0, 0xd1cef00, 1, 1);
    r14 = DYCallSDK(dispatch_after, r13, dispatch_main_q, &local_0x8, 1);
    goto label_0x1bcf7c;
    r15 = hook_or_fn_0x1b9b54(@"请先开启「开启本地刷礼物」开关", dispatch_main_q, &local_0x8, 1);
    goto label_0x1bcf80;
    r16 = hook_or_fn_0x1b9be8(r15, r9, 1, 0);
    return;

label_0x1bcf70: ;
label_0x1bcf78: ;
label_0x1bcf7c: ;
label_0x1bcf80: ;
label_0x1bcf84: ;
    return;
}

// [0x1bcf90..0x1bcf9c]
- (id)items {
    return self->_items;
}

// [0x1bcf9c..0x1bcfa8]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}

// [0x1bcfa8..0x1bcfc4]
- (id)hostOverlay {
    return self->_hostOverlay;
}

// [0x1bcfc4..0x1bcfd4]
- (void)setHostOverlay:(id)hostOverlay {
    self->_hostOverlay = hostOverlay;
    return;
}


@end
