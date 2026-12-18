// ============================================================================
//  DY778LAPanel.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPanel : DY778LAPage
//  Layout    : Binary Class @ 0x884990 | Instance Size: 136 bytes
//  Members   : 22 ivars, 22 properties, 84 methods, 13 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: DY778LAAnchorCell, DY778LAClient, DY778LAClubSession, DY778LAJumpPrompt, DY778LAPKMonitor, DY778LAPKPage, DY778LARoomTransfer, DY778LAStateCell (+17 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x272ac0..0x272ae4]
DYVal hook_or_fn_0x272ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) check];
    return *(arg0 + 0x20);
}

// [0x27610c..0x27623c] // Refs: NSIndexPath
DYVal hook_or_fn_0x27610c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v3, v30;
    r1 = [arg0[0x20] table];
    r2 = [(id)r1 reloadData];
    r3 = [arg0[0x20] table];
    r4 = [(id)r3 layoutIfNeeded];
    if (!arg0[0x28]) goto label_0x2761d8;
    r5 = [arg0[0x30] valueForKey:@"key"];
    r6 = [(id)r5 indexOfObject:arg0[0x28]];
    if (r6 == 9223372036854775807) goto label_0x2761d8;
    r7 = [arg0[0x20] table];
    r8 = [NSIndexPath indexPathForRow:r6 inSection:1];
    r9 = [(id)r7 rectForRowAtIndexPath:r8];
    r10 = DY_SDK_CALL(CGRectGetMinY, r9, v30, r8, 1);

label_0x2761d8: ;
    r11 = [arg0[0x20] table];
    r12 = [(id)r11 contentSize];
    r13 = [arg0[0x20] table];
    r14 = [(id)r13 bounds];
    r15 = [arg0[0x20] table];
    r16 = [(id)r15 setContentOffset:0 animated:v3];
    return r15;
}

// [0x27623c..0x2762a0]
DYVal hook_or_fn_0x27623c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [arg0[0x20] table];
    r2 = [(id)r1 beginUpdates];
    r3 = [arg0[0x20] table];
    r4 = [(id)r3 endUpdates];
    r5 = [arg0[0x20] table];
    r6 = [(id)r5 layoutIfNeeded];
    return r5;
}

// [0x2762a0..0x2762c4]
DYVal hook_or_fn_0x2762a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) openPK:arg0[0x20]];
    return *(arg0 + 0x28);
}

// [0x2762c4..0x2762ec]
DYVal hook_or_fn_0x2762c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) showRoom:arg0[0x20] current:arg0[0x30]];
    return *(arg0 + 0x28);
}

// [0x2762ec..0x276360]
DYVal hook_or_fn_0x2762ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x20)) goto label_0x276324;
    r1 = [(id)*(arg0 + 0x20) stopped];
    if (!(r1 & 1)) goto label_0x27632c;
    goto label_0x27634c;

label_0x276324: ;
    goto label_0x276350;
    r2 = [(id)*(0 + 0x20) entry];
    r3 = [(id)r2 contextValid];
    return r3;

label_0x27632c: ;
label_0x27634c: ;
label_0x276350: ;
    return (DYVal)DYVal();
}

// [0x276360..0x2763cc]
DYVal hook_or_fn_0x276360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x20) entry];
    r2 = [(id)r1 board];
    r3 = [(id)r2 joinRoom:arg1 reply:arg2];
    return r3;
}

// [0x2763cc..0x27642c]
DYVal hook_or_fn_0x2763cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x20) cancelPrompt];
    r2 = [(id)*(arg0 + 0x20) table];
    r3 = DY_SDK_CALL(UIAccessibilityPostNotification, (*UIAccessibilityLayoutChangedNotification), r2, arg2, arg3);
    return *(arg0 + 0x20);
}

// [0x27642c..0x276468]
DYVal hook_or_fn_0x27642c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) jumpFrom:*(arg0 + 0x30) anchor:arg0[0x20]];
    return *(arg0 + 0x28);
}

// [0x276468..0x276ad8] // Refs: DY778LiveRoomRoute, NSDictionary, TKKSChatBackingState
DYVal hook_or_fn_0x276468(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal local_0x30, local_0x70, local_0x88;
    DYVal stack_chk_guard, v0, v29;
    if (!*(arg0 + 0x30)) goto label_0x2767d8;
    r1 = [(id)*(arg0 + 0x28) prompt];
    if (r1 != *(arg0 + 0x30)) goto label_0x2767d4;
    r2 = [(id)*(arg0 + 0x28) jumpRevision];
    if (r2 != arg0[0x38]) goto label_0x2767d4;
    r3 = [(id)*(arg0 + 0x28) stopped];
    if (r3) goto label_0x2767d4;
    r4 = [(id)*(arg0 + 0x28) entry];
    r5 = [(id)r4 contextValid];
    if (!r5) goto label_0x2767d8;
    r6 = [(id)*(arg0 + 0x28) jumpRevision];
    r7 = [(id)*(arg0 + 0x28) setJumpRevision:(r6 + 1)];
    r8 = [(id)*(arg0 + 0x28) rowForAnchor:arg0[0x20]];
    r9 = [(id)*(arg0 + 0x28) entry];
    r10 = [(id)r9 room];
    if (!r8) goto label_0x2765e8;
    r11 = hook_or_fn_0x296290(arg0[0x20], r8, arg0[0x20], arg3);
    if (!r11) goto label_0x2765e8;
    r12 = [(id)r8 objectForKeyedSubscript:@"live"];
    if (!r12) goto label_0x2765a8;
    r13 = [(id)r8 objectForKeyedSubscript:@"live"];
    r14 = [(id)r13 boolValue];
    if (!r14) goto label_0x2767f4;

label_0x2765a8: ;
    r15 = [(id)arg1 objectForKeyedSubscript:@"error"];
    if (!r15) goto label_0x276800;
    r16 = [(id)arg1 objectForKeyedSubscript:@"error"];
    goto label_0x2765f0;

label_0x2765e8: ;
    if (!@"榜单已更新，请重新选择主播") goto label_0x27661c;
    r17 = [(id)*(arg0 + 0x28) jumpFailed:@"榜单已更新，请重新选择主播" prompt:*(arg0 + 0x30) retry:0];
    goto label_0x2767d0;

label_0x27661c: ;
    r18 = [(id)v0 entry];
    r19 = [(id)arg1 objectForKeyedSubscript:@"sec"];
    r20 = hook_or_fn_0x2a18cc(r19, @"sec");
    r21 = [(id)r20 length];
    if (!r21) goto label_0x276668;
    goto label_0x276698;
    r22 = [(id)r8 objectForKeyedSubscript:@"sec"];
    r23 = hook_or_fn_0x2a18cc(r22, @"sec");
    r24 = [(id)arg1 objectForKeyedSubscript:@"room"];
    r25 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r26 = hook_or_fn_0x2a1c1c(r25, @"uid");
    if (r26) goto label_0x276718;
    r27 = [(id)r8 objectForKeyedSubscript:@"uid"];
    r28 = hook_or_fn_0x2a18cc(r27, @"uid");

label_0x276718: ;
    r29 = [NSDictionary dictionaryWithObjects:&local_0x88 forKeys:&local_0x70 count:3];
    if (r26) goto label_0x276750;
    if (!g_data_0x88e5f0) goto label_0x276778;
    goto label_0x2767ac;

label_0x276778: ;
    r30 = [(id)r18 host];
    r31 = [DY778LiveRoomRoute startIssueFrom:r30];
    if (!r31) goto label_0x2768f4;
    r32 = [(id)*(arg0 + 0x28) jumpFailed:r31 prompt:*(arg0 + 0x30) retry:1];
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x276ad4;
    return arg1;

label_0x2767f4: ;
    goto label_0x2765f0;

label_0x276800: ;
    r33 = [(id)arg1 objectForKeyedSubscript:@"live"];
    r34 = [(id)r33 boolValue];
    if (!r34) goto label_0x276928;
    r35 = [(id)arg1 objectForKeyedSubscript:@"roomOwnerUID"];
    r36 = [(id)arg1 objectForKeyedSubscript:@"roomOwnerSec"];
    r37 = [NSDictionary dictionaryWithObjects:(v29 - 0x70) forKeys:(v29 - 0x80) count:2];
    r38 = hook_or_fn_0x296290(r29, r37, (v29 - 0x70), (v29 - 0x80));
    if (!r38) goto label_0x276934;
    r39 = [(id)arg1 objectForKeyedSubscript:@"room"];
    r40 = hook_or_fn_0x2a1c1c(r39, r37, @"room", (v29 - 0x80));
    if (!r40) goto label_0x2769f4;
    r41 = [(id)r18 isEqual:r40];
    if (!(r41 & 1)) goto label_0x276a00;
    goto label_0x276ac8;

label_0x2768f4: ;
    r42 = [(id)r18 overlay];
    r43 = [(id)r42 presentingViewController];
    if (!r43) goto label_0x276940;
    goto label_0x276954;

label_0x276928: ;
    goto label_0x2765f0;

label_0x276934: ;
    goto label_0x276acc;

label_0x276940: ;
    r44 = [(id)r18 host];
    r45 = [(id)*(arg0 + 0x28) jumpToastToken];
    r46 = [(id)*(arg0 + 0x28) setJumpToastToken:0];
    r47 = [(id)r18 overlay];
    r48 = [(id)r47 closeAnimated:0 completion:&local_0x30];
    goto label_0x2767c0;

label_0x2769f4: ;
    goto label_0x276ac8;
    r49 = [(id)r29 objectForKeyedSubscript:@"room"];
    r50 = hook_or_fn_0x295c5c(r49, @"room");
    if (!r50) goto label_0x276a44;
    r51 = [(id)r29 objectForKeyedSubscript:@"room"];
    r52 = [(id)r45 isEqual:r51];
    if (!r52) goto label_0x276ab8;

label_0x276a44: ;
    r53 = [(id)r8 objectForKeyedSubscript:@"room"];
    r54 = hook_or_fn_0x295c5c(r53, @"room");
    if (!r54) goto label_0x276a90;
    r55 = [(id)r8 objectForKeyedSubscript:@"room"];
    r56 = [(id)r45 isEqual:r55];
    goto label_0x276a94;

label_0x276a90: ;
    if (!r50) goto label_0x276aa4;
    if ((0 & 1)) goto label_0x276ac0;
    goto label_0x276ac8;

label_0x276ac0: ;
    goto label_0x2765f0;

label_0x276ad4: ;

label_0x2765f0: ;
label_0x276668: ;
label_0x276698: ;
label_0x276750: ;
label_0x2767ac: ;
label_0x2767c0: ;
label_0x2767d0: ;
label_0x2767d4: ;
label_0x2767d8: ;
label_0x276954: ;
label_0x276a00: ;
label_0x276a94: ;
label_0x276aa4: ;
label_0x276ab8: ;
label_0x276ac8: ;
label_0x276acc: ;
    return (DYVal)DYVal();
}

// [0x276ad8..0x276b8c]
DYVal hook_or_fn_0x276ad8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!*(arg0 + 0x28)) goto label_0x276b7c;
    r1 = [(id)*(arg0 + 0x20) prompt];
    if (r1 != *(arg0 + 0x28)) goto label_0x276b78;
    r2 = [(id)*(arg0 + 0x20) jumpRevision];
    if (r2 != arg0[0x30]) goto label_0x276b78;
    r3 = [(id)*(arg0 + 0x20) stopped];
    if ((r3 & 1)) goto label_0x276b7c;
    r4 = [(id)*(arg0 + 0x20) jumpRevision];
    r5 = [(id)*(arg0 + 0x20) setJumpRevision:(r4 + 1)];
    r6 = [(id)*(arg0 + 0x20) jumpClient];
    r7 = [(id)r6 cancel];
    r8 = [(id)*(arg0 + 0x20) setJumpClient:0];
    r9 = [(id)*(arg0 + 0x20) jumpFailed:@"确认直播间超时，请重试" prompt:*(arg0 + 0x28) retry:1];
    goto label_0x276b7c;
    return *(arg0 + 0x20);

label_0x276b78: ;
label_0x276b7c: ;
    return (DYVal)DYVal();
}

// [0x276b8c..0x276c38] // Refs: NSDictionary
DYVal hook_or_fn_0x276b8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    if (!arg2) goto label_0x276bf0;
    r1 = [(id)arg2 localizedDescription];
    r2 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    goto label_0x276c04;

label_0x276bf0: ;
    r3 = hook_or_fn_0x2a388c(arg1);
    r4 = (arg0[0x20][0x10])(arg0[0x20], r3);
    if (!arg2) goto label_0x276c18;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x276c34;
    return arg1;

label_0x276c34: ;

label_0x276c04: ;
label_0x276c18: ;
    return (DYVal)DYVal();
}

// [0x276c38..0x276f84] // Refs: DY778LARoomTransfer, DY778LiveRoomRoute, NSNotificationCenter, NSProcessInfo
DYVal hook_or_fn_0x276c38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    r1 = [arg0[0x20] contextValid];
    if (!r1) goto label_0x276f04;
    r2 = [arg0[0x28] viewIfLoaded];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x276f00;
    r4 = [arg0[0x28] presentedViewController];
    if (r4) goto label_0x276f04;
    r5 = [arg0[0x20] host];
    r6 = [arg0[0x20] room];
    if (!g_data_0x88e5f0) goto label_0x276d10;
    r7 = [(id)g_data_0x88e5f0 toastToken];
    r8 = [(id)r7 isEqual:arg0];
    if ((r8 & 1)) goto label_0x276f44;
    if (g_data_0x88e5f0) goto label_0x276f30;
    r9 = hook_or_fn_0x302d00(r5, r6, arg0, arg3);
    if (!r9) goto label_0x276f30;
    r10 = [DY778LiveRoomRoute canStartFrom:r5];
    if (!r10) goto label_0x276f30;
    r11 = [(id)r4 objectForKeyedSubscript:@"room"];
    r12 = hook_or_fn_0x2a1c1c(r11, r6, @"room", arg3);
    if (!r12) goto label_0x276f2c;
    r13 = [(id)r4 objectForKeyedSubscript:@"ownerID"];
    r14 = hook_or_fn_0x2a1c1c(r13, r6, @"ownerID", arg3);
    if (!r14) goto label_0x276f30;
    r15 = [DY778LARoomTransfer new];
    r16 = [(id)r15 setSource:r5];
    r17 = [(id)r5 viewIfLoaded];
    r18 = [(id)r17 window];
    r19 = [(id)r15 setWindow:r18];
    r20 = [(id)r15 setRoom:r6];
    r21 = [(id)r15 setTarget:r4];
    r22 = hook_or_fn_0x191df0(r21, r6, r4, arg3);
    r23 = [(id)r15 setAccount:((r22 == 0) ? @"" : r22)];
    r24 = [(id)r15 setRevision:g_data_0x88e660];
    r25 = [NSProcessInfo processInfo];
    r26 = [(id)r25 systemUptime];
    r27 = [(id)r15 setDeadline:g_data_0x88e660];
    r28 = [(id)r15 setToastToken:arg0];
    g_data_0x88e5f0 = r15;
    r29 = NSNotificationCenter.defaultCenter;
    r30 = [(id)r29 addObserver:r15 selector:@selector(cancel) name:(*UIApplicationWillResignActiveNotification) object:0];
    r31 = [(id)r15 toastToken];
    r32 = hook_or_fn_0x192958(@"liveJump", r31, @"正在切换直播间…", 0);
    r33 = [DY778LiveRoomRoute startFrom:r5 target:r4];
    r34 = [(id)r15 setRoute:r33];
    r35 = [(id)r15 route];
    if (!r35) goto label_0x276f64;
    r36 = [(id)r15 check];
    goto label_0x276f7c;

label_0x276f04: ;
    return hook_or_fn_0x192d90(@"liveJump", arg0[0x30], @"当前界面已变化，请重新选择直播间", 0);
    r37 = hook_or_fn_0x192d90(@"liveJump", arg0, @"当前无法切换直播间，请稍后再试", 0);
    return r5;

label_0x276f64: ;
    r38 = [(id)r15 finishToast:@"暂时无法启动直播间切换，请稍后重试" success:0];
    r39 = [(id)r15 cancel];
    goto label_0x276f44;

label_0x276d10: ;
label_0x276f00: ;
label_0x276f2c: ;
label_0x276f30: ;
label_0x276f44: ;
label_0x276f7c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAPanel

@implementation DY778LAPanel

// [0x272ae4..0x272da8] // Keys: DYInsSparkPreferencesChangedNotification
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x30, local_0x58, local_0x8;
    DYVal v0;
    r1 = [super viewDidLoad];
    r2 = [self heading];
    r3 = [(id)r2 setText:@"直播数据分析"];
    r4 = [DY778LAClient new];
    r5 = [self setClient:r4];
    r6 = [DY778LAClient new];
    r7 = [self setHotClient:r6];
    r8 = hook_or_fn_0x2c24e4(@"全部刷新", @"arrow.clockwise", 0, self);
    r9 = [self setRefresh:r8];
    r10 = [self actions];
    r11 = [self refresh];
    r12 = [(id)r10 addArrangedSubview:r11];
    r13 = [self addCloseAction];
    r14 = [self table];
    r15 = [DY778LAAnchorCell class];
    r16 = [(id)r14 registerClass:r15 forCellReuseIdentifier:@"anchor"];
    r17 = [self table];
    r18 = [DY778LAStateCell class];
    r19 = [(id)r17 registerClass:r18 forCellReuseIdentifier:@"empty"];
    *&local_0x58 = /* weak */ self;
    r20 = [self entry];
    r21 = [(id)r20 board];
    r22 = [(id)r21 setChanged:&local_0x30];
    r23 = [DY778LAPKMonitor new];
    r24 = [self setPkMonitor:r23];
    r25 = [self pkMonitor];
    r26 = [(id)r25 setChanged:&local_0x8];
    r27 = NSNotificationCenter.defaultCenter;
    r28 = [(id)r27 addObserver:self selector:@selector(background) name:(*UIApplicationWillResignActiveNotification) object:0];
    r29 = NSNotificationCenter.defaultCenter;
    r30 = [(id)r29 addObserver:self selector:@selector(foreground) name:(*UIApplicationDidBecomeActiveNotification) object:0];
    r31 = hook_or_fn_0x29c24c(r29, &local_0x58, self, @selector(foreground));
    r32 = [self setDisplaySnapshot:r31];
    r33 = NSNotificationCenter.defaultCenter;
    r34 = [(id)r33 addObserver:self selector:@selector(displayPreferencesChanged:) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    r35 = [self render:0];
    return;
    goto label_0x272d98;
    goto label_0x272d90;

label_0x272d90: ;
    goto label_0x272d9c;
    r36 = __Unwind_Resume(v0);

label_0x272d98: ;
label_0x272d9c: ;
    return;
}

// [0x272da8..0x272e50]
- (void)displayPreferencesChanged:(id)displayPreferencesChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal v30;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x272e18;
    r2 = hook_or_fn_0x29c24c(r1, v30, displayPreferencesChanged);
    r3 = [self displaySnapshot];
    r4 = [(id)r2 isEqual:r3];
    if ((r4 & 1)) goto label_0x272e10;
    r5 = [self setDisplaySnapshot:r2];
    r6 = [self setDisplayDirty:1];
    r7 = [self scheduleRender:1];

label_0x272e10: ;
    goto label_0x272e40;
    r8 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);

label_0x272e40: ;
    return;

label_0x272e18: ;
    return;
}

// [0x272e50..0x272ec0]
- (id)displayRows {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x29c0fc(@"top100");
    if (!r1) goto label_0x272eb0;
    r2 = [self entry];
    r3 = [(id)r2 board];
    r4 = [(id)r3 rows];
    goto label_0x272eb4;

label_0x272eb4: ;
    return NSArray0__struct;

label_0x272eb0: ;
    return (id)DYVal();
}

// [0x272ec0..0x272edc]
- (id)displayRow:(id)displayRow {
    return displayRow;
}

// [0x272edc..0x272f54]
- (void)scheduleRender:(BOOL)scheduleRender {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v29;
    r1 = [self stopped];
    if ((r1 & 1)) goto label_0x272f4c;
    r2 = [self renderReordered];
    r3 = [self setRenderReordered:scheduleRender];
    r4 = [self renderQueued];
    if ((r4 & 1)) goto label_0x272f4c;
    r5 = [self setRenderQueued:1];
    *(v29 - 0x18) = /* weak */ self;
    r6 = DY_SDK_CALL(dispatch_time, 0, 0x5f5e100, 1);
    r7 = DY_SDK_CALL(dispatch_after, r6, dispatch_main_q, &local_0x0);

label_0x272f4c: ;
    return;
}

// [0x272f54..0x273040]
- (void)beginVisibleWork {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x28;
    r1 = [self stopped];
    if ((r1 & 1)) goto label_0x273038;
    r2 = [self viewIfLoaded];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x273038;
    r4 = [self started];
    if ((r2 & 1)) goto label_0x272fc4;
    r5 = [self displayDirty];
    if (!r5) goto label_0x273018;
    r6 = [self render:1];
    goto label_0x273018;
    r7 = [self setStarted:1];
    r8 = [self view];
    r9 = [(id)r8 layoutIfNeeded];
    r10 = [self render:1];
    r11 = [self refreshAll];
    *&local_0x28 = /* weak */ self;
    r12 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 1);

label_0x273018: ;
    r13 = [self hotTimer];
    if (r13) goto label_0x273038;
    r14 = [self startHotUpdates:r2];

label_0x273038: ;
    return;

label_0x272fc4: ;
    return;
}

// [0x273040..0x273074]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self beginVisibleWork];
    return;
}

// [0x273074..0x2730a4]
- (void)viewWillDisappear:(BOOL)viewWillDisappear {
    DYVal r1, r2;
    r1 = [super viewWillDisappear:viewWillDisappear];
    r2 = [self stopHotUpdates];
    return;
}

// [0x2730a4..0x273110]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self->_hotTimer invalidate];
    r4 = [self->_hotClient cancel];
    r5 = [self->_client cancel];
    r6 = [super dealloc];
    return;
}

// [0x273110..0x273230]
- (void)background {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2;
    r1 = [self stopped];
    if (!(r1 & 1)) goto label_0x273134;
    return;

label_0x273134: ;
    r2 = [self cancelPrompt];
    r3 = [self stopHotUpdates];
    r4 = [self interrupted];
    if (!(r4 & 1)) goto label_0x27315c;
    goto label_0x273190;

label_0x27315c: ;
    r5 = [self entry];
    r6 = [(id)r5 board];
    r7 = [(id)r6 busy];
    if (!(r7 & 1)) goto label_0x273194;

label_0x273190: ;
    goto label_0x2731c4;

label_0x273194: ;
    r8 = [self entry];
    r9 = [(id)r8 board];
    r10 = [(id)r9 awaitingIdentity];

label_0x2731c4: ;
    r11 = [self setInterrupted:v2];
    if (!1) goto label_0x2731d8;

label_0x2731d8: ;
    if ((r4 & 1)) goto label_0x2731e4;

label_0x2731e4: ;
    r12 = [self client];
    r13 = [(id)r12 cancel];
    r14 = [self entry];
    r15 = [(id)r14 board];
    r16 = [(id)r15 cancel];
    return;
}

// [0x273230..0x2732fc]
- (void)foreground {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self stopped];
    if ((r1 & 1)) goto label_0x2732e4;
    r2 = [self interrupted];
    if (!r2) goto label_0x2732e4;
    r3 = [self entry];
    r4 = [(id)r3 overlay];
    r5 = [(id)r4 viewIfLoaded];
    r6 = [(id)r5 window];
    if (!r6) goto label_0x2732d8;
    r7 = [self entry];
    r8 = [(id)r7 contextValid];
    if (!r8) goto label_0x2732e4;
    r9 = [self setInterrupted:0];
    r10 = [self refreshAll];
    goto label_0x2732e4;
    [self startHotUpdates:0];
    return;

label_0x2732d8: ;
label_0x2732e4: ;
    return;
}

// [0x2732fc..0x2733e0]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [self stopped];
    if (!(r1 & 1)) goto label_0x27331c;
    return;
    r2 = [self setStopped:1];
    r3 = [self entry];
    r4 = [(id)r3 board];
    r5 = [(id)r4 setChanged:0];
    r6 = [self pkMonitor];
    r7 = [(id)r6 setChanged:0];
    r8 = [self stopHotUpdates];
    r9 = [self cancelPrompt];
    r10 = [self pk];
    r11 = [(id)r10 stop];
    r12 = [self client];
    r13 = [(id)r12 cancel];
    r14 = [self entry];
    r15 = [(id)r14 board];
    r16 = [(id)r15 cancel];
    return;

label_0x27331c: ;
    return;
}

// [0x2733e0..0x27346c]
- (void)lostContext {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self stopped];
    if (!(r1 & 1)) goto label_0x273400;
    return;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 applicationState];
    if (!r3) goto label_0x273430;
    [self background];
    return;
    r4 = [self stop];
    r5 = [self entry];
    r6 = [(id)r5 overlay];
    r7 = [(id)r6 closeAnimated:0];
    return;

label_0x273400: ;
label_0x273430: ;
    return;
}

// [0x27346c..0x27352c]
- (void)refreshTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self stopped];
    if (!(r1 & 1)) goto label_0x27348c;
    return;

label_0x27348c: ;
    r2 = [self entry];
    r3 = [(id)r2 contextValid];
    if (!(r3 & 1)) goto label_0x273518;
    r4 = [self client];
    r5 = [(id)r4 cancel];
    r6 = [self entry];
    r7 = [(id)r6 board];
    r8 = [(id)r7 cancel];
    if (g_data_0x88e668) goto label_0x273500;
    g_data_0x88be6c = 0;
    g_data_0x88e670 = 0;
    r9 = [self refreshAll];
    [self refreshClub:1];
    return;

label_0x273518: ;
    [self lostContext];
    return;

label_0x273500: ;
    return;
}

// [0x27352c..0x2736d8]
- (void)refreshAll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x28;
    r1 = [self stopped];
    if (!(r1 & 1)) goto label_0x273550;

label_0x273548: ;
    return;

label_0x273550: ;
    r2 = [self entry];
    r3 = [(id)r2 board];
    r4 = [(id)r3 busy];
    if (!(r4 & 1)) goto label_0x273588;
    return;

label_0x273588: ;
    r5 = [self entry];
    r6 = [(id)r5 contextValid];
    if (!r6) goto label_0x273548;
    r7 = [self pkMonitor];
    r8 = [(id)r7 refresh];
    r9 = [self entry];
    r10 = [(id)r9 board];
    r11 = [self entry];
    r12 = [(id)r11 host];
    r13 = [self entry];
    r14 = [(id)r13 room];
    r15 = hook_or_fn_0x2771d4(r12, r14);
    r16 = [(id)r10 updateSeed:r15];
    *&local_0x28 = /* weak */ self;
    r17 = [self entry];
    r18 = [(id)r17 board];
    r19 = [(id)r18 refresh:&local_0x0];
    goto label_0x273548;
    goto label_0x2736d0;
    r20 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x28, &local_0x0);

label_0x2736d0: ;
    return;
}

// [0x2736d8..0x2738c8]
- (void)refreshClub:(BOOL)refreshClub {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x28;
    r1 = [self stopped];
    if ((r1 & 1)) goto label_0x2738a8;
    r2 = [self viewIfLoaded];
    r3 = [(id)r2 window];
    if (!r3) goto label_0x2738b0;
    r4 = [self entry];
    r5 = [(id)r4 contextValid];
    if (!r5) goto label_0x2738a8;
    r6 = [self clubSession];
    if (r6) goto label_0x2737ec;
    r7 = [self entry];
    r8 = [(id)r7 room];
    r9 = [[DY778LAClubSession alloc] initWithRoom:r8];
    r10 = [self setClubSession:r9];
    *&local_0x28 = /* weak */ self;
    r11 = [self clubSession];
    r12 = [(id)r11 setChanged:&local_0x0];

label_0x2737ec: ;
    r13 = [self entry];
    r14 = [(id)r13 board];
    r15 = [(id)r14 current];
    r16 = [NSMutableArray arrayWithObject:r15];
    r17 = [self entry];
    r18 = [(id)r17 board];
    r19 = [(id)r18 rows];
    r20 = [(id)r16 addObjectsFromArray:r19];
    r21 = [self clubSession];
    r22 = [(id)r21 updateAnchors:r16 force:refreshClub];

label_0x2738a8: ;
    return;

label_0x2738b0: ;
    return;
    r23 = __Unwind_Resume(r16);
    return;
}

// [0x2738c8..0x2738d4]
- (void)scrollViewDidEndDragging:(id)scrollViewDidEndDragging willDecelerate:(BOOL)willDecelerate {
    DYVal v0;
    if (!(willDecelerate & 1)) goto label_0x2738d0;
    return;

label_0x2738d0: ;
    [(id)v0 updatePKRooms];
    return;
}

// [0x2738d4..0x2738d8]
- (void)scrollViewDidEndDecelerating:(id)scrollViewDidEndDecelerating {
    [self updatePKRooms];
    return;
}

// [0x2738d8..0x27398c]
- (void)stopHotUpdates {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [self clubSession];
    r2 = [(id)r1 stop];
    r3 = [self setClubSession:0];
    r4 = [self pkMonitor];
    r5 = [(id)r4 stop];
    r6 = [self hotTimer];
    r7 = [(id)r6 invalidate];
    r8 = [self setHotTimer:0];
    r9 = [self hotClient];
    r10 = [(id)r9 cancel];
    r11 = [self entry];
    r12 = [(id)r11 board];
    r13 = [(id)r12 cancelHot];
    return;
}

// [0x27398c..0x273b30]
- (void)startHotUpdates:(BOOL)startHotUpdates {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x28;
    DYVal v2, v4;
    r1 = [self stopHotUpdates];
    r2 = [self stopped];
    if (!(r2 & 1)) goto label_0x2739b8;

label_0x2739b0: ;
    return;

label_0x2739b8: ;
    r3 = [self navigationController];
    r4 = [(id)r3 topViewController];
    if (r4 == self) goto label_0x2739f0;
    return;

label_0x2739f0: ;
    r5 = [self viewIfLoaded];
    r6 = [(id)r5 window];
    if (!r6) goto label_0x273b18;
    r7 = UIApplication.sharedApplication;
    r8 = [(id)r7 applicationState];
    if (r8) goto label_0x2739b0;
    r9 = [NSProcessInfo processInfo];
    r10 = [(id)r9 systemUptime];
    r11 = [self setNextHotRefresh:v2];
    *&local_0x28 = /* weak */ self;
    r12 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    r13 = [self setHotTimer:r12];
    r14 = [NSRunLoop mainRunLoop];
    r15 = [self hotTimer];
    r16 = [(id)r14 addTimer:r15 forMode:(*NSRunLoopCommonModes)];
    r17 = [self tickHot];
    goto label_0x2739b0;
    goto label_0x2739e0;
    goto label_0x273b24;
    r18 = __Unwind_Resume(r5, &local_0x28, r15, (*NSRunLoopCommonModes));

label_0x2739e0: ;
label_0x273b18: ;
label_0x273b24: ;
    return;
}

// [0x273b30..0x273d34]
- (void)tickHot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x28;
    DYVal v2, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = [self stopped];
    if ((r1 & 1)) goto label_0x273b7c;
    r2 = [self navigationController];
    r3 = [(id)r2 topViewController];
    if (r3 == self) goto label_0x273b94;

label_0x273b7c: ;
    [self stopHotUpdates];
    return;

label_0x273b94: ;
    r4 = [self viewIfLoaded];
    r5 = [(id)r4 window];
    if (!r5) goto label_0x273d00;
    r6 = UIApplication.sharedApplication;
    r7 = [(id)r6 applicationState];
    if (r7) goto label_0x273b7c;
    r8 = [self entry];
    r9 = [(id)r8 contextValid];
    if (!(r9 & 1)) goto label_0x273d08;
    r10 = [self refreshClub:0];
    r11 = [self entry];
    r12 = [(id)r11 board];
    r13 = [(id)r12 expireHour];
    r14 = [NSProcessInfo processInfo];
    r15 = [(id)r14 systemUptime];
    r16 = [self nextPKRoomRefresh];
    if (d8 < d0) goto label_0x273c7c;
    r17 = [self setNextPKRoomRefresh:0];
    r18 = [self updatePKRooms];

label_0x273c7c: ;
    r19 = [self nextHotRefresh];
    if (d8 > d0) goto label_0x273cf8;
    r20 = [self setNextHotRefresh:v2];
    *&local_0x28 = /* weak */ self;
    r21 = [self entry];
    r22 = [(id)r21 board];
    r23 = [(id)r22 refreshHot:&local_0x0];

label_0x273cf8: ;
    return;
    goto label_0x273b74;

label_0x273d08: ;
    [(id)r21 lostContext];
    return;
    goto label_0x273d2c;
    r24 = __Unwind_Resume((&local_0x0 + 0x20), v30);

label_0x273b74: ;
label_0x273d00: ;
label_0x273d2c: ;
    return;
}

// [0x273d34..0x274408]
- (void)updatePKRooms {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73;
    DYVal local_0x130, local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v0, v29, v8;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self stopped];
    if ((r1 & 1)) goto label_0x274348;
    r2 = [self entry];
    r3 = [(id)r2 contextValid];
    if (!r3) goto label_0x274348;
    r4 = [self entry];
    r5 = [(id)r4 board];
    r6 = [self entry];
    r7 = [(id)r6 host];
    r8 = [self entry];
    r9 = [(id)r8 room];
    r10 = [(id)r5 current];
    r11 = [NSThread isMainThread];
    if (!r7) goto label_0x274090;
    if (!r11) goto label_0x274090;
    r12 = [(id)r9 length];
    if (!r12) goto label_0x273e9c;
    r13 = [(id)r10 objectForKeyedSubscript:@"room"];
    r14 = [(id)r13 isEqual:r9];
    if (!(r14 & 1)) goto label_0x273e98;
    r15 = [(id)r10 objectForKeyedSubscript:@"live"];
    if (!r15) goto label_0x273ea4;
    r16 = [(id)r10 objectForKeyedSubscript:@"live"];
    r17 = [(id)r16 boolValue];
    if ((r17 & 1)) goto label_0x273ea8;
    goto label_0x27408c;

label_0x273e9c: ;
    goto label_0x274090;

label_0x273ea8: ;
    r18 = [NSDate date];
    r19 = [(id)r18 timeIntervalSince1970];
    r20 = [(id)g_data_0x88e868 objectForKey:r7];
    r21 = [(id)r20 room];
    r22 = [(id)r21 isEqual:r9];
    if ((r22 & 1)) goto label_0x273f04;

label_0x273f04: ;
    r23 = [0 push];
    r24 = [(id)r23 pkActive];
    if (!r24) goto label_0x273fd8;
    r25 = [(id)r23 pkUpdated];
    if (!r25) goto label_0x273fd4;
    r26 = [(id)r23 pkUpdated];
    r27 = [(id)r26 timeIntervalSinceNow];
    if (d9 < -15) goto label_0x273fd8;
    r28 = [(id)r23 pkActive];
    r29 = [(id)r23 pkUpdated];
    r30 = [(id)r29 timeIntervalSince1970];
    goto label_0x274050;
    r31 = hook_or_fn_0x2e66c4(r7, r9);
    r32 = [(id)r31 objectForKeyedSubscript:@"nativePKState"];
    r33 = [(id)r32 isEqual:@"multi_pk"];
    if ((r33 & 1)) goto label_0x274024;
    r34 = [(id)r32 isEqual:@"pk"];
    if (!r34) goto label_0x27435c;

label_0x274024: ;

label_0x274044: ;

label_0x274050: ;
    r35 = [(id)v0 numberWithDouble:d0];
    r36 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:(v29 - 0x90) count:2];

label_0x27408c: ;
    if (!r36) goto label_0x2740f0;
    r37 = [self entry];
    r38 = [(id)r37 room];
    r39 = [(id)r5 applyPK:r36 room:r38];

label_0x2740f0: ;
    r40 = [(id)r5 current];
    r41 = [NSMutableArray arrayWithObject:r40];
    r42 = [self table];
    r43 = [(id)r42 indexPathsForVisibleRows];
    r44 = [(id)r43 countByEnumeratingWithState:&local_0x70 objects:&local_0x130 count:16];
    if (!r44) goto label_0x274208;

label_0x274160: ;
    if ((*v8) == (*v8)) goto label_0x274170;
    r45 = DY_SDK_CALL(objc_enumerationMutation, r43);

label_0x274170: ;
    r46 = [v8[0] section];
    if (r46 != 1) goto label_0x2741f0;
    r47 = [v8[0] row];
    if (((r47 >> 63) & 1)) goto label_0x2741f0;
    r48 = [v8[0] row];
    r49 = [(id)r5 rows];
    r50 = [(id)r49 count];
    if (r48 >= r50) goto label_0x2741f0;
    r51 = [(id)r5 rows];
    r52 = [v8[0] row];
    r53 = [(id)r51 objectAtIndexedSubscript:r52];
    r54 = [(id)r41 addObject:r53];
    if ((0 + 1) < r44) goto label_0x274164;
    r55 = [(id)r43 countByEnumeratingWithState:&local_0x70 objects:&local_0x130 count:16];
    if (r55) goto label_0x274160;
    r56 = [NSMutableArray new];
    r57 = [(id)r41 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r57) goto label_0x27430c;

label_0x27423c: ;
    if ((*v8) == (*v8)) goto label_0x27424c;
    r58 = DY_SDK_CALL(objc_enumerationMutation, r41);

label_0x27424c: ;
    r59 = [v8[0] objectForKeyedSubscript:@"live"];
    if (!r59) goto label_0x274284;
    r60 = [v8[0] objectForKeyedSubscript:@"live"];
    r61 = [(id)r60 boolValue];
    if (!r61) goto label_0x2742c4;

label_0x274284: ;
    r62 = [v8[0] objectForKeyedSubscript:@"room"];
    r63 = hook_or_fn_0x2a1c1c(r62, @"room");
    if (r59) goto label_0x2742c8;
    if (r63) goto label_0x2742d4;
    goto label_0x2742f4;

label_0x2742c4: ;
    if (!(0 & 1)) goto label_0x2742f4;

label_0x2742d4: ;
    r64 = [v8[0] objectForKeyedSubscript:@"room"];
    r65 = [(id)r56 addObject:r64];
    if ((0 + 1) < r57) goto label_0x274240;
    r66 = [(id)r41 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r66) goto label_0x27423c;

label_0x27430c: ;
    r67 = [self pkMonitor];
    r68 = [(id)r67 updateRooms:r56];
    if ((*stack_chk_guard) != v8) goto label_0x274404;
    return;

label_0x27435c: ;
    r69 = [(id)r41 isEqual:@"inactive"];
    if (!r69) goto label_0x2743dc;
    r70 = [(id)r66 objectForKeyedSubscript:@"pkActive"];
    r71 = [(id)r70 boolValue];
    if (!(r71 & 1)) goto label_0x2743e4;
    r72 = [(id)r66 objectForKeyedSubscript:@"pkChecked"];
    r73 = [(id)r72 doubleValue];
    if ((d8 - d0) <= 15) goto label_0x2743e8;

label_0x2743dc: ;
    goto label_0x27407c;

label_0x2743e8: ;
    goto label_0x274044;

label_0x274404: ;

label_0x273e98: ;
label_0x273ea4: ;
label_0x273fd4: ;
label_0x273fd8: ;
label_0x27407c: ;
label_0x274090: ;
label_0x274164: ;
label_0x2741f0: ;
label_0x274208: ;
label_0x274240: ;
label_0x2742c8: ;
label_0x2742f4: ;
label_0x274348: ;
label_0x2743e4: ;
    return;
}

// [0x274408..0x2744b8]
- (void)cancelPrompt {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [self jumpRevision];
    r2 = [self setJumpRevision:(r1 + 1)];
    r3 = [self jumpToastToken];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x274464;
    r5 = [self jumpToastToken];
    r6 = hook_or_fn_0x192e34(@"liveJump", r5, (r1 + 1));
    r7 = [self setJumpToastToken:0];
    r8 = [self jumpClient];
    r9 = [(id)r8 cancel];
    r10 = [self setJumpClient:0];
    r11 = [self prompt];
    r12 = [(id)r11 removeFromSuperview];
    [self setPrompt:0];
    return;

label_0x274464: ;
    return;
}

// [0x2744b8..0x274520]
- (void)jumpFailed:(id)jumpFailed prompt:(id)prompt retry:(BOOL)retry {
    DYVal r1, r2, r3, r4;
    r1 = [self jumpToastToken];
    r2 = hook_or_fn_0x192d90(@"liveJump", r1, jumpFailed, 0);
    r3 = [self setJumpToastToken:0];
    r4 = [prompt setMessage:jumpFailed canJump:retry];
    return;
}

// [0x274520..0x27460c]
- (id)rowForAnchor:(id)rowForAnchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [self entry];
    r2 = [(id)r1 board];
    r3 = [(id)r2 rows];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r4) goto label_0x2745e0;

label_0x274584: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x274594;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] objectForKeyedSubscript:@"key"];
    r7 = [rowForAnchor objectForKeyedSubscript:@"key"];
    r8 = [(id)r6 isEqual:r7];
    if ((r8 & 1)) goto label_0x2745e8;
    if ((0 + 1) < r4) goto label_0x274588;
    r9 = [(id)r3 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r9) goto label_0x274584;

label_0x2745e0: ;
    goto label_0x2745ec;
    if ((*stack_chk_guard) != v8) goto label_0x274608;
    return 0;

label_0x274608: ;

label_0x274588: ;
label_0x274594: ;
label_0x2745e8: ;
label_0x2745ec: ;
    return (id)DYVal();
}

// [0x27460c..0x274a50]
- (void)jumpFrom:(id)jumpFrom anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x0, local_0x28, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v29;
    r1 = [self prompt];
    if (r1 != jumpFrom) goto label_0x274668;
    r2 = [self stopped];
    if ((r2 & 1)) goto label_0x274668;
    r3 = [self jumpToastToken];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x274684;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x274a14;
    return;

label_0x274684: ;
    r5 = [self entry];
    r6 = [(id)r5 contextValid];
    if (!(r6 & 1)) goto label_0x27466c;
    if (!g_data_0x88e5f0) goto label_0x2746c8;
    r7 = [jumpFrom setMessage:@"上一次直播间切换尚未结束，请稍后重试" canJump:1];
    goto label_0x27466c;

label_0x2746c8: ;
    r8 = [self jumpRevision];
    r9 = [self setJumpRevision:(r8 + 1)];
    r10 = [NSUUID UUID];
    r11 = [(id)r10 UUIDString];
    r12 = [self setJumpToastToken:r11];
    r13 = [self jumpToastToken];
    r14 = hook_or_fn_0x192958(@"liveJump", r13, @"跳转中，正在确认直播间…", 0);
    r15 = [jumpFrom setMessage:@"正在确认直播间…" canJump:0];
    *(v29 - 0x98) = /* weak */ self;
    *&local_0xa0 = /* weak */ jumpFrom;
    r16 = [self rowForAnchor:anchor];
    if (!r16) goto label_0x2749c8;
    r17 = [NSDate date];
    r18 = [(id)r17 timeIntervalSince1970];
    r19 = [(id)r16 objectForKeyedSubscript:@"checked"];
    r20 = [(id)r19 doubleValue];
    r21 = [(id)r16 objectForKeyedSubscript:@"checked"];
    if (!r21) goto label_0x274878;
    r22 = [(id)r16 objectForKeyedSubscript:@"error"];
    if (!(r22 == 0)) goto label_0x274878;
    r23 = (&local_0x60[0x10])(&local_0x60, r16, @"error", 0);
    goto label_0x2749f0;
    r24 = [(id)r16 objectForKeyedSubscript:@"sec"];
    r25 = hook_or_fn_0x2a18cc(r24, r16, @"sec", 0);
    r26 = [(id)r25 length];
    if (!r26) goto label_0x2749dc;
    r27 = DY_SDK_CALL(dispatch_time, 0, 0x2cb417800, @"sec", 0);
    r28 = DY_SDK_CALL(dispatch_after, r27, dispatch_main_q, &local_0x28, 0);
    r29 = [self entry];
    r30 = [(id)r29 board];
    r31 = [(id)r30 joinRoom:r25 reply:&local_0x60];
    if ((r31 & 1)) goto label_0x2749bc;
    r32 = [DY778LAClient new];
    r33 = [self setJumpClient:r32];
    r34 = [self jumpClient];
    r35 = [NSDictionary dictionaryWithObjects:(v29 - 0x88) forKeys:(v29 - 0x90) count:1];
    r36 = [(id)r34 get:@"room" params:r35 completion:&local_0x0];
    goto label_0x2749ec;

label_0x2749c8: ;
    r37 = [(id)r34 jumpFailed:@"榜单已更新，请重新选择主播" prompt:jumpFrom retry:0];
    goto label_0x2749f0;

label_0x2749dc: ;
    r38 = [(id)r34 jumpFailed:@"房间归属尚未确认，请刷新榜单" prompt:jumpFrom retry:0];
    goto label_0x27466c;

label_0x274a14: ;
    goto label_0x274a30;
    goto label_0x274a30;
    goto label_0x274a34;

label_0x274a30: ;
    goto label_0x274a4c;
    r39 = __Unwind_Resume((v29 - 0x98));

label_0x274668: ;
label_0x27466c: ;
label_0x274878: ;
label_0x2749bc: ;
label_0x2749ec: ;
label_0x2749f0: ;
label_0x274a34: ;
label_0x274a4c: ;
    return;
}

// [0x274a50..0x274cec]
- (void)showRoom:(id)showRoom current:(BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x38, local_0x60;
    DYVal v0, v2, v29;
    r1 = [self prompt];
    if (r1) goto label_0x274ad8;
    r2 = [self stopped];
    if ((r2 & 1)) goto label_0x274ad8;
    r3 = [self entry];
    r4 = [(id)r3 contextValid];
    if (!r4) goto label_0x274ad8;
    r5 = [self navigationController];
    r6 = [(id)r5 topViewController];
    if (r6 == self) goto label_0x274ae8;
    return;

label_0x274ae8: ;
    r7 = [self navigationController];
    r8 = [(id)r7 transitionCoordinator];
    if (r8) goto label_0x274adc;
    r9 = [[DY778LAJumpPrompt alloc] initWithAnchor:showRoom];
    r10 = [self setPrompt:r9];
    if ((current & 1)) goto label_0x274b8c;
    r11 = [self entry];
    r12 = [(id)r11 room];
    r13 = [showRoom objectForKeyedSubscript:@"room"];
    r14 = [(id)r12 isEqual:r13];
    if (!(r14 & 1)) goto label_0x274c80;

label_0x274b8c: ;

label_0x274b94: ;
    r15 = [(id)r9 setMessage:v2 canJump:0];
    *(v29 - 0x58) = /* weak */ self;
    *&local_0x60 = /* weak */ r9;
    r16 = [(id)r9 setCancel:&local_0x38];
    r17 = [(id)r9 setConfirm:&local_0x0];
    r18 = [self entry];
    r19 = [(id)r18 overlay];
    r20 = [(id)r19 view];
    r21 = [(id)r9 showIn:r20];
    goto label_0x274ad8;
    r22 = [showRoom objectForKeyedSubscript:@"live"];
    if (!r22) goto label_0x274ba0;
    r23 = [showRoom objectForKeyedSubscript:@"live"];
    r24 = [(id)r23 boolValue];
    if ((r24 & 1)) goto label_0x274ba0;
    goto label_0x274b94;
    goto label_0x274cd0;
    goto label_0x274cdc;

label_0x274cd0: ;
    r25 = __Unwind_Resume(v0);

label_0x274ad8: ;
label_0x274adc: ;
label_0x274ba0: ;
label_0x274c80: ;
label_0x274cdc: ;
    return;
}

// [0x274cec..0x275194]
- (void)openPK:(id)openPK {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x10, local_0x38, local_0x60, local_0xa8, local_0xb0;
    DYVal stack_chk_guard, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = [openPK objectForKeyedSubscript:@"room"];
    r2 = [self entry];
    r3 = [(id)r2 room];
    r4 = [(id)r1 isEqual:r3];
    if (!(r4 & 1)) goto label_0x274d8c;
    r5 = [self entry];
    r6 = [(id)r5 board];
    r7 = [(id)r6 current];
    goto label_0x274da0;
    r8 = [(id)r7 rowForAnchor:openPK];
    r9 = [NSDate date];
    r10 = [(id)r9 timeIntervalSince1970];
    r11 = [(id)r8 objectForKeyedSubscript:@"pkChecked"];
    r12 = [(id)r11 doubleValue];
    r13 = [(id)r8 objectForKeyedSubscript:@"pkActive"];
    r14 = [(id)r13 boolValue];
    if (!r14) goto label_0x274eac;
    if ((d8 - d9) > 0.0) goto label_0x274eac;
    if ((d8 - d9) > 45) goto label_0x274eac;
    r15 = [(id)r8 objectForKeyedSubscript:@"room"];
    r16 = [openPK objectForKeyedSubscript:@"room"];
    r17 = [(id)r15 isEqual:r16];
    if (!r17) goto label_0x274ea4;
    r18 = [(id)r8 objectForKeyedSubscript:@"live"];
    if (!r18) goto label_0x274ec8;
    r19 = [(id)r8 objectForKeyedSubscript:@"live"];
    r20 = [(id)r19 boolValue];
    if (!(r20 & 1)) goto label_0x274eb0;
    goto label_0x274ed4;
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x275150;
    return;
    r21 = [self stopped];
    if ((r21 & 1)) goto label_0x274eb0;
    r22 = [self entry];
    r23 = [(id)r22 contextValid];
    if (!(r23 & 1)) goto label_0x274f34;
    r24 = [self navigationController];
    r25 = [(id)r24 topViewController];
    if (r25 == self) goto label_0x274f40;

label_0x274f38: ;
    goto label_0x274eb0;

label_0x274f40: ;
    r26 = [self navigationController];
    r27 = [(id)r26 transitionCoordinator];
    if (r27) goto label_0x274eb0;
    r28 = [DY778LAPKPage new];
    r29 = [(id)r28 setAnchor:r8];
    r30 = [self setPk:r28];
    *&local_0xa8 = /* weak */ self;
    r31 = [NSMutableDictionary new];
    r32 = [self entry];
    r33 = [(id)r32 board];
    r34 = [(id)r33 rows];
    r35 = [(id)r34 countByEnumeratingWithState:&local_0x60 objects:&local_0xb0 count:16];
    if (!r35) goto label_0x275094;

label_0x275018: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x275028;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r34);

label_0x275028: ;
    r37 = [v8[0] objectForKeyedSubscript:@"uid"];
    r38 = hook_or_fn_0x2a1c1c(r37, @"uid");
    if (!r38) goto label_0x275078;
    r39 = [v8[0] objectForKeyedSubscript:@"uid"];
    r40 = [(id)r31 setObject:v8[0] forKeyedSubscript:r39];
    if ((0 + 1) < r35) goto label_0x27501c;
    r41 = [(id)r34 countByEnumeratingWithState:&local_0x60 objects:&local_0xb0 count:16];
    if (r41) goto label_0x275018;
    r42 = [(id)r28 setKnownProfiles:r31];
    r43 = [(id)r28 setContextValid:&local_0x38];
    r44 = [(id)r28 setJoinRoom:&local_0x10];
    r45 = [self navigationController];
    r46 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r45, &local_0xa8, &local_0x10, &local_0xb0);
    r47 = [(id)r45 pushViewController:r28 animated:&local_0xb0];
    goto label_0x274f38;

label_0x275150: ;
    goto label_0x275168;
    goto label_0x275184;
    goto label_0x275180;

label_0x275168: ;
    goto label_0x275184;
    goto label_0x275180;
    goto label_0x275180;

label_0x275180: ;
    goto label_0x275190;
    r48 = __Unwind_Resume(&local_0xa8);

label_0x274d8c: ;
label_0x274da0: ;
label_0x274ea4: ;
label_0x274eac: ;
label_0x274eb0: ;
label_0x274ec8: ;
label_0x274ed4: ;
label_0x274f34: ;
label_0x27501c: ;
label_0x275078: ;
label_0x275094: ;
label_0x275184: ;
label_0x275190: ;
    return;
}

// [0x275194..0x275198]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 2;
}

// [0x275198..0x2751f8]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x29c0fc(((numberOfRowsInSection != 0) ? @"top100" : @"currentAnchor"), tableView, numberOfRowsInSection);
    if (!numberOfRowsInSection) goto label_0x2751ec;
    if (!r1) goto label_0x2751ec;
    r2 = [self displayRows];
    r3 = [(id)r2 count];
    goto label_0x2751f0;

label_0x2751ec: ;

label_0x2751f0: ;
    return v0;
}

// [0x2751f8..0x2752cc]
- (id)tableView:(id)tableView viewForHeaderInSection:(NSInteger)viewForHeaderInSection {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x29c0fc(((viewForHeaderInSection == 0) ? @"currentAnchor" : @"top100"), tableView, viewForHeaderInSection);
    if (!r1) goto label_0x275260;
    if (!viewForHeaderInSection) goto label_0x275268;
    r2 = [self displayRows];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x275290;
    r4 = [NSString stringWithFormat:@"%lu 位"];
    goto label_0x275294;

label_0x275260: ;
    goto label_0x2752c0;

label_0x275268: ;
    r5 = hook_or_fn_0x2c9620(@"当前主播", @"dot.radiowaves.left.and.right", 0);
    goto label_0x2752c0;

label_0x275290: ;

label_0x275294: ;
    r6 = hook_or_fn_0x2c9620(@"人气榜百强", @"chart.bar.fill", 0);
    if (!r3) goto label_0x2752c0;

label_0x2752c0: ;
    return r6;
}

// [0x2752cc..0x2752f4]
- (double)tableView:(id)tableView heightForHeaderInSection:(NSInteger)heightForHeaderInSection {
    DYVal r1;
    r1 = hook_or_fn_0x29c0fc(((heightForHeaderInSection == 0) ? @"currentAnchor" : @"top100"), tableView, heightForHeaderInSection);
    return (*UITableViewAutomaticDimension);
}

// [0x2752f4..0x275320]
- (double)tableView:(id)tableView estimatedHeightForHeaderInSection:(NSInteger)estimatedHeightForHeaderInSection {
    DYVal r1;
    r1 = hook_or_fn_0x29c0fc(((estimatedHeightForHeaderInSection == 0) ? @"currentAnchor" : @"top100"), tableView, estimatedHeightForHeaderInSection);
    return 0.01;
}

// [0x275320..0x27534c]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    DYVal r1;
    if (!titleForFooterInSection) goto label_0x275328;
    return 0;

label_0x275328: ;
    r1 = hook_or_fn_0x29c0fc(@"currentAnchor");
    return ((r1 != 0) ? @"点主播卡片可进入直播间。精确人气达到一万显示两位小数；“下限”表示接口只公开档位。" : 0);
}

// [0x27534c..0x275384]
- (double)tableView:(id)tableView heightForFooterInSection:(NSInteger)heightForFooterInSection {
    DYVal r1;
    double d0 = 0.0;
    if (!heightForFooterInSection) goto label_0x275368;
    goto label_0x27537c;
    r1 = hook_or_fn_0x29c0fc(@"currentAnchor", tableView, heightForFooterInSection);

label_0x27537c: ;
    return d0;

label_0x275368: ;
    return (double)DYVal();
}

// [0x275384..0x275630]
- (void)bind:(id)bind path:(id)path {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x28, local_0x60;
    DYVal v0, v29;
    r1 = [self entry];
    r2 = [(id)r1 board];
    r3 = [self displayRows];
    r4 = [path row];
    if (((r4 >> 63) & 1)) goto label_0x2755fc;
    r5 = [path section];
    if (r5 != 1) goto label_0x275400;
    r6 = [path row];
    r7 = [(id)r3 count];
    if (r6 >= r7) goto label_0x2755fc;
    r8 = [path section];
    if (!r8) goto label_0x275420;
    r9 = [path row];
    r10 = [(id)r3 objectAtIndexedSubscript:r9];
    goto label_0x275430;

label_0x275420: ;
    r11 = [(id)r2 current];
    r12 = [self displayRow:r11];
    r13 = [(id)r2 loadingSec];
    r14 = [(id)r13 length];
    if (!r14) goto label_0x275498;
    r15 = [(id)r2 loadingSec];
    r16 = [(id)r12 objectForKeyedSubscript:@"sec"];
    r17 = [(id)r15 isEqual:r16];
    if (!(r17 & 1)) goto label_0x2754a0;
    goto label_0x275520;

label_0x275498: ;
    goto label_0x275528;

label_0x2754a0: ;
    r18 = [(id)r2 loadingSec];
    r19 = [(id)r12 objectForKeyedSubscript:@"room"];
    r20 = hook_or_fn_0x2a18cc(r19, @"room");
    r21 = [@"room:" stringByAppendingString:r20];
    r22 = [(id)r18 isEqual:r21];
    r23 = [path section];
    r24 = [(id)r2 rankLoading];
    r25 = [bind bind:r12 current:(r23 == 0) rankLoading:r24 roomLoading:r22];
    *(v29 - 0x70) = /* weak */ self;
    r26 = [bind setOpenPK:&local_0x60];
    r27 = [path section];
    r28 = [bind setOpenRoom:&local_0x28];
    return;
    goto label_0x275624;
    goto label_0x275620;

label_0x275620: ;
    r29 = __Unwind_Resume(v0);

label_0x275400: ;
label_0x275430: ;
label_0x275520: ;
label_0x275528: ;
label_0x2755fc: ;
label_0x275624: ;
    return;
}

// [0x275630..0x275720]
- (void)bindEmpty:(id)bindEmpty {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self entry];
    r2 = [(id)r1 board];
    r3 = [(id)r2 rankLoading];
    if (!(r3 & 1)) goto label_0x275690;
    goto label_0x2756f8;

label_0x275690: ;
    r4 = [(id)r2 rankTime];
    r5 = [(id)r2 status];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x2756ec;
    r7 = [(id)r2 status];
    goto label_0x2756f4;

label_0x2756ec: ;
    r8 = [bindEmpty setTitle:((r4 == 0) ? @"尚未取得人气榜" : @"本次未返回上榜主播") detail:@"可点击右上角全部刷新再试" loading:r3];
    return;

label_0x2756f4: ;
label_0x2756f8: ;
    return;
}

// [0x275720..0x2757c0]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [cellForRowAtIndexPath section];
    if (r1 != 1) goto label_0x275764;
    r2 = [self displayRows];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x27579c;

label_0x275764: ;
    r4 = [tableView dequeueReusableCellWithIdentifier:@"anchor" forIndexPath:cellForRowAtIndexPath];
    r5 = [self bind:r4 path:cellForRowAtIndexPath];
    return r4;

label_0x27579c: ;
    r6 = [tableView dequeueReusableCellWithIdentifier:@"empty" forIndexPath:cellForRowAtIndexPath];
    r7 = [self bindEmpty:r6];
    goto label_0x275788;

label_0x275788: ;
    return (id)DYVal();
}

// [0x2757c0..0x275d74]
- (void)render:(BOOL)render {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69;
    DYVal local_0x28, local_0x50, local_0x98, local_0xe0;
    DYVal stack_chk_guard, v30, v6, v8;
    r1 = [self stopped];
    if ((r1 & 1)) goto label_0x275d60;
    r2 = [self setDisplayDirty:0];
    r3 = [self entry];
    r4 = [(id)r3 board];
    r5 = [(id)r4 busy];
    r6 = [self refresh];
    r7 = [(id)r6 setAccessibilityValue:((r5 != 0) ? @"正在刷新" : 0)];
    r8 = hook_or_fn_0x29c0fc(@"updatedAt", v30, ((r5 != 0) ? @"正在刷新" : 0));
    if (!r8) goto label_0x27587c;
    r9 = [(id)r4 rankTime];
    r10 = hook_or_fn_0x2c6884(r9, v30, ((r5 != 0) ? @"正在刷新" : 0));
    goto label_0x275884;

label_0x27587c: ;

label_0x275884: ;
    r11 = [(id)r4 status];
    r12 = [(id)r4 busy];
    if ((r12 & 1)) goto label_0x2758d8;
    r13 = [@"" length];
    if (!r13) goto label_0x2758d8;
    r14 = [NSString stringWithFormat:@"北京时间 %@ · %@"];
    goto label_0x2758dc;

label_0x2758d8: ;

label_0x2758dc: ;
    r15 = [self subtitle];
    r16 = [(id)r15 setText:r14];
    if (!0) goto label_0x275900;

label_0x275900: ;
    r17 = [(id)r4 status];
    r18 = [(id)r17 containsString:@"暂停"];
    if (!(r18 & 1)) goto label_0x27592c;
    goto label_0x2759b8;

label_0x27592c: ;
    r19 = [(id)r4 status];
    r20 = [(id)r19 containsString:@"失败"];
    if (!(r20 & 1)) goto label_0x275958;
    goto label_0x2759b4;

label_0x275958: ;
    r21 = [(id)r4 status];
    r22 = [(id)r21 containsString:@"未更新"];
    if (!(r22 & 1)) goto label_0x275984;
    goto label_0x2759b0;

label_0x275984: ;
    r23 = [(id)r4 status];
    r24 = [(id)r23 containsString:@"未返回"];

label_0x2759b8: ;
    r25 = [self subtitle];
    r26 = [(id)r4 busy];
    r27 = hook_or_fn_0x2c9430(r25, ((r26 != 0) ? 0 : ((r24 == 0) ? 1 : (1 + 1))));
    r28 = [self displayRows];
    r29 = [(id)r28 count];
    if (!r29) goto label_0x275a14;
    r30 = [self hasRankRows];
    goto label_0x275a18;

label_0x275a14: ;
    r31 = [(id)r28 count];
    r32 = [self setHasRankRows:(r31 != 0)];
    if (!render) goto label_0x275a98;
    r33 = [self table];
    r34 = [(id)r33 indexPathsForVisibleRows];
    r35 = [(id)r34 firstObject];
    r36 = [(id)r35 section];
    if (r36 != 1) goto label_0x275bd8;
    r37 = [self table];
    r38 = [(id)r37 cellForRowAtIndexPath:r35];
    goto label_0x275bdc;

label_0x275a98: ;
    r39 = [self table];
    r40 = [(id)r39 indexPathsForVisibleRows];
    r41 = [(id)r40 countByEnumeratingWithState:&local_0x50 objects:&local_0xe0 count:16];
    if (!r41) goto label_0x275b98;

label_0x275adc: ;
    if ((*v8) == (*v8)) goto label_0x275aec;
    r42 = DY_SDK_CALL(objc_enumerationMutation, r40);

label_0x275aec: ;
    r43 = [self table];
    r44 = [(id)r43 cellForRowAtIndexPath:v8[0]];
    r45 = [DY778LAAnchorCell class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, r44, r45, v8[0]);
    if (!(r46 & 1)) goto label_0x275b5c;
    r47 = [v8[0] section];
    if (!r47) goto label_0x275b4c;
    r48 = [v8[0] row];
    r49 = [(id)r28 count];
    if (r48 >= r49) goto label_0x275b5c;
    r50 = [self bind:r44 path:v8[0]];
    goto label_0x275b7c;

label_0x275b5c: ;
    r51 = [v8[0] section];
    if (r51 != 1) goto label_0x275b7c;
    r52 = [(id)r28 count];
    if (r52) goto label_0x275b7c;
    r53 = [self bindEmpty:r44];
    if ((0 + 1) < r41) goto label_0x275ae0;
    r54 = [(id)r40 countByEnumeratingWithState:&local_0x50 objects:&local_0xe0 count:16];
    if (r54) goto label_0x275adc;
    r55 = [UIView performWithoutAnimation:&local_0x28];
    goto label_0x275d4c;

label_0x275bd8: ;
    r56 = [DY778LAAnchorCell class];
    r57 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r56);
    if (!(r57 & 1)) goto label_0x275c00;
    r58 = [0 rowKey];
    goto label_0x275c04;

label_0x275c00: ;

label_0x275c04: ;
    r59 = [self table];
    r60 = [(id)r59 contentOffset];
    if (!r40) goto label_0x275c4c;
    r61 = [self table];
    r62 = [(id)r61 rectForRowAtIndexPath:r40];
    r63 = DY_SDK_CALL(CGRectGetMinY, r62, r40);
    goto label_0x275c50;

label_0x275c4c: ;
    if (!(*v8)) goto label_0x275d24;
    r64 = [self table];
    r65 = [(id)r64 window];
    if (!r65) goto label_0x275d1c;
    r66 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r65);
    if ((r66 & 1)) goto label_0x275d24;
    r67 = [self table];
    r68 = [UIView transitionWithView:r67 duration:0x500002 options:&local_0x98 animations:0 completion:v6];
    goto label_0x275d34;

label_0x275d24: ;
    r69 = [UIView performWithoutAnimation:&local_0x98];

label_0x275d4c: ;
    if ((*stack_chk_guard) != v8) goto label_0x275d70;
    return;

label_0x275d70: ;

label_0x2759b0: ;
label_0x2759b4: ;
label_0x275a18: ;
label_0x275ae0: ;
label_0x275b4c: ;
label_0x275b7c: ;
label_0x275b98: ;
label_0x275bdc: ;
label_0x275c50: ;
label_0x275d1c: ;
label_0x275d34: ;
label_0x275d60: ;
    return;
}

// [0x275d74..0x275d80]
- (id)entry {
    return self->_entry;
}

// [0x275d80..0x275dac]
- (void)setEntry:(id)entry {
    self->_entry = entry;
    return;
}

// [0x275dac..0x275db8]
- (id)client {
    return self->_client;
}

// [0x275db8..0x275de4]
- (void)setClient:(id)client {
    self->_client = client;
    return;
}

// [0x275de4..0x275df0]
- (id)hotClient {
    return self->_hotClient;
}

// [0x275df0..0x275e1c]
- (void)setHotClient:(id)hotClient {
    self->_hotClient = hotClient;
    return;
}

// [0x275e1c..0x275e28]
- (id)clubSession {
    return self->_clubSession;
}

// [0x275e28..0x275e54]
- (void)setClubSession:(id)clubSession {
    self->_clubSession = clubSession;
    return;
}

// [0x275e54..0x275e60]
- (id)displaySnapshot {
    return self->_displaySnapshot;
}

// [0x275e60..0x275e6c]
- (void)setDisplaySnapshot:(id)displaySnapshot {
    self->_displaySnapshot = displaySnapshot;
    return;
}

// [0x275e6c..0x275e78]
- (id)hotTimer {
    return self->_hotTimer;
}

// [0x275e78..0x275ea4]
- (void)setHotTimer:(id)hotTimer {
    self->_hotTimer = hotTimer;
    return;
}

// [0x275ea4..0x275eb0]
- (double)nextHotRefresh {
    return self->_nextHotRefresh;
}

// [0x275eb0..0x275ebc]
- (void)setNextHotRefresh:(double)nextHotRefresh {
    self->_nextHotRefresh = nextHotRefresh;
    return;
}

// [0x275ebc..0x275ec8]
- (double)nextPKRoomRefresh {
    return self->_nextPKRoomRefresh;
}

// [0x275ec8..0x275ed4]
- (void)setNextPKRoomRefresh:(double)nextPKRoomRefresh {
    self->_nextPKRoomRefresh = nextPKRoomRefresh;
    return;
}

// [0x275ed4..0x275ee0]
- (id)refresh {
    return self->_refresh;
}

// [0x275ee0..0x275f0c]
- (void)setRefresh:(id)refresh {
    self->_refresh = refresh;
    return;
}

// [0x275f0c..0x275f18]
- (id)prompt {
    return self->_prompt;
}

// [0x275f18..0x275f44]
- (void)setPrompt:(id)prompt {
    self->_prompt = prompt;
    return;
}

// [0x275f44..0x275f50]
- (id)jumpClient {
    return self->_jumpClient;
}

// [0x275f50..0x275f7c]
- (void)setJumpClient:(id)jumpClient {
    self->_jumpClient = jumpClient;
    return;
}

// [0x275f7c..0x275f88]
- (id)pkMonitor {
    return self->_pkMonitor;
}

// [0x275f88..0x275fb4]
- (void)setPkMonitor:(id)pkMonitor {
    self->_pkMonitor = pkMonitor;
    return;
}

// [0x275fb4..0x275fc0]
- (id)jumpToastToken {
    return self->_jumpToastToken;
}

// [0x275fc0..0x275fcc]
- (void)setJumpToastToken:(id)jumpToastToken {
    self->_jumpToastToken = jumpToastToken;
    return;
}

// [0x275fcc..0x275fd8]
- (NSUInteger)jumpRevision {
    return self->_jumpRevision;
}

// [0x275fd8..0x275fe4]
- (void)setJumpRevision:(NSUInteger)jumpRevision {
    self->_jumpRevision = jumpRevision;
    return;
}

// [0x275fe4..0x276000]
- (id)pk {
    return self->_pk;
}

// [0x276000..0x276010]
- (void)setPk:(id)pk {
    self->_pk = pk;
    return;
}

// [0x276010..0x27601c]
- (BOOL)started {
    return self->_started;
}

// [0x27601c..0x276028]
- (void)setStarted:(BOOL)started {
    self->_started = started;
    return;
}

// [0x276028..0x276034]
- (BOOL)stopped {
    return self->_stopped;
}

// [0x276034..0x276040]
- (void)setStopped:(BOOL)stopped {
    self->_stopped = stopped;
    return;
}

// [0x276040..0x27604c]
- (BOOL)interrupted {
    return self->_interrupted;
}

// [0x27604c..0x276058]
- (void)setInterrupted:(BOOL)interrupted {
    self->_interrupted = interrupted;
    return;
}

// [0x276058..0x276064]
- (BOOL)hasRankRows {
    return self->_hasRankRows;
}

// [0x276064..0x276070]
- (void)setHasRankRows:(BOOL)hasRankRows {
    self->_hasRankRows = hasRankRows;
    return;
}

// [0x276070..0x27607c]
- (BOOL)renderQueued {
    return self->_renderQueued;
}

// [0x27607c..0x276088]
- (void)setRenderQueued:(BOOL)renderQueued {
    self->_renderQueued = renderQueued;
    return;
}

// [0x276088..0x276094]
- (BOOL)renderReordered {
    return self->_renderReordered;
}

// [0x276094..0x2760a0]
- (void)setRenderReordered:(BOOL)renderReordered {
    self->_renderReordered = renderReordered;
    return;
}

// [0x2760a0..0x2760ac]
- (BOOL)displayDirty {
    return self->_displayDirty;
}

// [0x2760ac..0x2760b8]
- (void)setDisplayDirty:(BOOL)displayDirty {
    self->_displayDirty = displayDirty;
    return;
}

// [0x2760b8..0x27610c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
