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
    r1 = [super viewDidLoad];
    r2 = [self heading];
    r3 = [(id)r2 setText:@"稀有礼物库"];
    r4 = [self actions];
    r5 = hook_or_fn_0x2c24e4(@"清空", 0, @"清空已捕获的稀有礼物", self);
    r6 = [(id)r4 addArrangedSubview:r5];
    r7 = [self addCloseAction];
    r8 = [self table];
    r9 = [DAILiveRareGiftOverlayCell class];
    r10 = [(id)r8 registerClass:r9 forCellReuseIdentifier:@"rare_gift_cell"];
    r11 = [self table];
    r12 = [DY778LAStateCell class];
    r13 = [(id)r11 registerClass:r12 forCellReuseIdentifier:@"rare_gift_empty"];
    r14 = [self reloadSnapshot];
    return;
}

// [0x1bcbd8..0x1bcbdc]
- (NSInteger)analysisTableStyle {
    return 0;
}

// [0x1bcbdc..0x1bcc34] // Keys: dai_v103_live_rare_gifts
- (void)clearTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfa4);
    r2 = [(id)g_data_0x88d668 removeAllObjects];
    r3 = [(id)g_data_0x88d670 removeAllObjects];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [(id)r4 removeObjectForKey:@"dai_v103_live_rare_gifts"];
    r6 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfa4, @"dai_v103_live_rare_gifts");
    r7 = [self reloadSnapshot];
    hook_or_fn_0x1b9b54(@"已清空稀有礼物库", @"dai_v103_live_rare_gifts");
    return;
}

// [0x1bcc34..0x1bcd50]
- (void)reloadSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = hook_or_fn_0x1ba9fc(self);
    r2 = DY_SDK_CALL(os_unfair_lock_lock, 0x88bfa4);
    r3 = [(id)g_data_0x88d668 copy];
    r4 = [self setItems:((r3 == 0) ? NSArray0__struct : r3)];
    r5 = DY_SDK_CALL(os_unfair_lock_unlock, 0x88bfa4, ((r3 == 0) ? NSArray0__struct : r3));
    r6 = [self items];
    r7 = [(id)r6 count];
    if (!r7) goto label_0x1bccec;
    r8 = [self items];
    r9 = [(id)r8 count];
    r10 = [NSString stringWithFormat:@"已捕获 %lu 款 · 点按重放特效"];
    r11 = [self subtitle];
    r12 = [(id)r11 setText:r10];
    goto label_0x1bcd0c;

label_0x1bccec: ;
    r13 = [self subtitle];
    r14 = [(id)r13 setText:@"开启本地刷礼后自动捕获直播间稀有礼物"];
    r15 = [self subtitle];
    r16 = hook_or_fn_0x2c9430(r15, 1, @"开启本地刷礼后自动捕获直播间稀有礼物");
    r17 = [self table];
    r18 = [(id)r17 reloadData];
    return;

label_0x1bcd0c: ;
    return;
}

// [0x1bcd50..0x1bcd7c]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = [self items];
    r2 = [(id)r1 count];
    return ((r2 > 1) ? r2 : (0 + 1));
}

// [0x1bcd7c..0x1bcdc0]
- (double)tableView:(id)tableView heightForRowAtIndexPath:(id)heightForRowAtIndexPath {
    DYVal r1, r2;
    r1 = [self items];
    r2 = [(id)r1 count];
    return (*UITableViewAutomaticDimension);
}

// [0x1bcdc0..0x1bce9c]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self items];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x1bce50;
    r3 = [tableView dequeueReusableCellWithIdentifier:@"rare_gift_cell" forIndexPath:cellForRowAtIndexPath];
    r4 = [self items];
    r5 = [cellForRowAtIndexPath row];
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = [(id)r3 bindItem:r6];
    goto label_0x1bce8c;

label_0x1bce50: ;
    r8 = [(id)r4 dequeueReusableCellWithIdentifier:@"rare_gift_empty" forIndexPath:cellForRowAtIndexPath];
    r9 = [(id)r8 setGrouped:0 last:1];
    r10 = [(id)r8 setTitle:@"暂未捕获到稀有礼物" detail:@"开启本地刷礼后进入直播间，他人送出稀有特效礼物会自动收藏" loading:0];
    return r8;

label_0x1bce8c: ;
    return (id)DYVal();
}

// [0x1bce9c..0x1bcf90]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x8;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath row];
    r3 = [self items];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x1bcf84;
    r5 = [self items];
    r6 = [didSelectRowAtIndexPath row];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = [(id)r7 objectForKeyedSubscript:@"giftId"];
    r9 = [(id)r8 longLongValue];
    r10 = [DAILiveLocalGift isCurrentlyActive];
    if (!(r10 & 1)) goto label_0x1bcf70;
    r11 = [self hostOverlay];
    if (!r11) goto label_0x1bcf78;
    r12 = [(id)r11 closeAnimated:1];
    r13 = DY_SDK_CALL(dispatch_time, 0, 0xd1cef00, 1, 1);
    r14 = DY_SDK_CALL(dispatch_after, r13, dispatch_main_q, &local_0x8, 1);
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

// [0x1bcfd4..0x1bd000]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
