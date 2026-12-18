// ============================================================================
//  DY778FansLibraryEditor.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansLibraryEditor : DY778RadarTableController <UITextFieldDelegate>
//  Layout    : Binary Class @ 0x884350 | Instance Size: 176 bytes
//  Members   : 23 ivars, 27 properties, 75 methods, 4 helper/hook funcs
//  Pref Keys : DY778.AccountScopeChanged, DY778.fans.library.v1
//  Class Refs: DAIInsDialogAction, DAITheme, DY778FansBatchEditor, DY778FansRowCell, DY778FansService, DY778RadarApi, DY778RadarNetwork, NSArray (+17 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x23c5c0..0x23c5e4]
DYVal hook_or_fn_0x23c5c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x28) beginBatch:arg0[0x20]];
    return *(arg0 + 0x28);
}

// [0x23c5e4..0x23c73c] // Refs: NSMutableArray, UIPasteboard
DYVal hook_or_fn_0x23c5e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray new];
    r2 = [arg0[0x20] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r2) goto label_0x23c6d8;

label_0x23c624: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x23c634;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x20]);
    r4 = [(*v8)[0] objectForKeyedSubscript:@"mode"];
    r5 = [(id)r4 integerValue];
    r6 = [(*v8)[0] objectForKeyedSubscript:@"input"];
    if (r5 != 1) goto label_0x23c69c;
    r7 = [@"UID:" stringByAppendingString:r6];
    goto label_0x23c6a0;

label_0x23c69c: ;

label_0x23c6a0: ;
    r8 = [(id)r1 addObject:r7];
    if (r5 != 1) goto label_0x23c6bc;

label_0x23c6bc: ;
    if ((0 + 1) < r2) goto label_0x23c628;
    r9 = [arg0[0x20] countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r9) goto label_0x23c624;
    r10 = [(id)r1 componentsJoinedByString:@"\n"];
    r11 = [UIPasteboard generalPasteboard];
    r12 = [(id)r11 setString:r10];
    r13 = hook_or_fn_0x192874(@"未添加项已复制", r10, &local_0x50);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x23c738;
    return r1;

label_0x23c738: ;

label_0x23c628: ;
label_0x23c634: ;
label_0x23c6d8: ;
    return (DYVal)DYVal();
}

// [0x23c73c..0x23c748]
DYVal hook_or_fn_0x23c73c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 nextBatch:arg2];
}

// [0x23c748..0x23cc10] // Refs: NSArray, NSDictionary, NSString
DYVal hook_or_fn_0x23c748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67;
    DYVal local_0x18, local_0x48, local_0x50;
    DYVal stack_chk_guard, v0, v2, v30;
    if (!*(arg0 + 0x28)) goto label_0x23cbec;
    r1 = [(id)*(arg0 + 0x28) generation];
    if (arg0[0x30] != r1) goto label_0x23cbec;
    r2 = [(id)*(arg0 + 0x28) index];
    if (r2 != arg0[0x38]) goto label_0x23cbec;
    r3 = [(id)*(arg0 + 0x28) current];
    if (!r3) goto label_0x23cbec;
    r4 = [(id)*(arg0 + 0x28) busyKind];
    r5 = [(id)r4 isEqual:@"batch"];
    if (!r5) goto label_0x23cbec;
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r6, @"batch", v30);
    if (arg2) goto label_0x23c994;
    if (!(r7 & 1)) goto label_0x23c994;
    r8 = [(id)arg1 mutableCopy];
    r9 = [(id)r8 objectForKeyedSubscript:@"uid"];
    r10 = [@"uid:" stringByAppendingString:((r9 == 0) ? @"" : r9)];
    r11 = [(id)r8 setObject:r10 forKeyedSubscript:@"id"];
    r12 = [(id)r8 objectForKeyedSubscript:@"avatar"];
    if (r12) goto label_0x23c874;
    r13 = [(id)r8 objectForKeyedSubscript:@"avatarURL"];

label_0x23c874: ;
    r14 = [(id)r8 setObject:v2 forKeyedSubscript:@"avatarURL"];
    if (r12) goto label_0x23c888;
    r15 = [(id)r8 objectForKeyedSubscript:@"roomID"];
    r16 = [(id)r8 setObject:((r15 == 0) ? @"0" : r15) forKeyedSubscript:@"roomID"];
    r17 = [(id)r8 setObject:kCFBooleanTrue forKeyedSubscript:@"enabled"];
    r18 = [NSArray arrayWithObjects:&local_0x50 count:1];
    r19 = hook_or_fn_0x236a18(r18, &local_0x48, &local_0x50, 1);
    r20 = [(id)r19 count];
    if (r20) goto label_0x23c934;
    if (0) goto label_0x23c934;
    r21 = hook_or_fn_0x246dd8(404, @"主播资料不完整", &local_0x50, 1);
    r22 = [(id)r19 count];
    if (!r22) goto label_0x23c9b8;
    if (r21) goto label_0x23c9b8;
    r23 = [(id)r19 firstObject];
    r24 = [(id)r23 mutableCopy];
    r25 = [(id)*(arg0 + 0x28) draft];
    r26 = hook_or_fn_0x2436cc(r25, r24, &local_0x50, 1);
    if (!r26) goto label_0x23c9c0;
    r27 = [(id)*(arg0 + 0x28) duplicates];
    r28 = [(id)*(arg0 + 0x28) setDuplicates:(r27 + 1)];
    goto label_0x23ca14;

label_0x23c994: ;
    if (r21) goto label_0x23ca20;
    r29 = hook_or_fn_0x246dd8(404, @"未找到有效资料");
    goto label_0x23ca1c;

label_0x23c9b8: ;
    goto label_0x23ca14;

label_0x23c9c0: ;
    r30 = [(id)v0 draft];
    r31 = [(id)r30 addObject:r25];
    r32 = [(id)*(arg0 + 0x28) added];
    r33 = [(id)*(arg0 + 0x28) setAdded:(r32 + 1)];
    r34 = [(id)*(arg0 + 0x28) setDirty:1];
    r35 = [(id)*(arg0 + 0x28) account];
    r36 = hook_or_fn_0x2381d4(r25, r35, r25, 0);

label_0x23ca1c: ;
    if (!r29) goto label_0x23cab4;
    r37 = [(id)*(arg0 + 0x28) failed];
    r38 = [(id)*(arg0 + 0x28) setFailed:(r37 + 1)];
    r39 = [(id)*(arg0 + 0x28) failedItems];
    r40 = [(id)r39 addObject:arg0[0x20]];
    r41 = [(id)*(arg0 + 0x28) failures];
    r42 = [(id)*(arg0 + 0x28) index];
    r43 = [(id)r29 localizedDescription];
    r44 = [NSString stringWithFormat:@"第 %lu 行：%@"];
    r45 = [(id)r41 addObject:r44];
    r46 = [(id)*(arg0 + 0x28) index];
    r47 = [(id)*(arg0 + 0x28) setIndex:(r46 + 1)];
    r48 = hook_or_fn_0x30da50(r29, (r46 + 1));
    if (!r48) goto label_0x23cba0;
    r49 = [(id)*(arg0 + 0x28) index];
    r50 = [(id)*(arg0 + 0x28) queue];
    r51 = [(id)r50 count];
    if (r49 >= r51) goto label_0x23cba0;
    r52 = [(id)*(arg0 + 0x28) failed];
    r53 = [(id)*(arg0 + 0x28) setFailed:(r52 + 1)];
    r54 = [(id)*(arg0 + 0x28) failedItems];
    r55 = [(id)*(arg0 + 0x28) queue];
    r56 = [(id)*(arg0 + 0x28) index];
    r57 = [(id)r55 objectAtIndexedSubscript:r56];
    r58 = [(id)r54 addObject:r57];
    r59 = [(id)*(arg0 + 0x28) failures];
    r60 = [(id)*(arg0 + 0x28) index];
    r61 = [NSString stringWithFormat:@"第 %lu 行：查询已暂停"];
    r62 = [(id)r59 addObject:r61];
    r63 = [(id)*(arg0 + 0x28) index];
    r64 = [(id)*(arg0 + 0x28) setIndex:(r63 + 1)];
    goto label_0x23cad4;

label_0x23cba0: ;
    r65 = [(id)*(arg0 + 0x28) batchProgress];
    r66 = DY_SDK_CALL(dispatch_time, 0, 0x35a4e900);
    r67 = DY_SDK_CALL(dispatch_after, r66, dispatch_main_q, &local_0x18);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x23cc0c;
    return arg1;

label_0x23cc0c: ;

label_0x23c888: ;
label_0x23c934: ;
label_0x23ca14: ;
label_0x23ca20: ;
label_0x23cab4: ;
label_0x23cad4: ;
label_0x23cbec: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansLibraryEditor

@implementation DY778FansLibraryEditor

// [0x239ae0..0x239b70]
- (id)dyinsRightBarButtons {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    DYVal stack_chk_guard;
    r1 = [DAITheme makeTopBarPillButtonWithTitle:@"保存" target:self action:@selector(save)];
    r2 = [self setSaveBtn:r1];
    r3 = [self saveBtn];
    r4 = [NSArray arrayWithObjects:&local_0x0 count:1];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x239b6c;
    return r4;

label_0x239b6c: ;
    return (id)DYVal();
}

// [0x239b70..0x23a46c] // Keys: DY778.AccountScopeChanged
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123;
    DYVal stack_chk_guard, v29, v30;
    r1 = [self setTitle:@"主播库"];
    r2 = hook_or_fn_0x191df0(r1, v30, @"主播库");
    r3 = [self setAccount:((r2 == 0) ? @"" : r2)];
    r4 = hook_or_fn_0x211e74(r2, v30, ((r2 == 0) ? @"" : r2));
    r5 = [self setAccountGeneration:r4];
    r6 = [NSUUID UUID];
    r7 = [(id)r6 UUIDString];
    r8 = [@"fans-library-" stringByAppendingString:r7];
    r9 = [self setNetworkOwner:r8];
    r10 = [DY778FansService new];
    r11 = [self setService:r10];
    r12 = [self account];
    r13 = hook_or_fn_0x237c00(r12, v30, r10);
    r14 = [(id)r13 mutableCopy];
    r15 = [self setDraft:r14];
    r16 = [super viewDidLoad];
    r17 = [self tableView];
    r18 = [(id)r17 setRowHeight:r14];
    r19 = [self tableView];
    r20 = [(id)r19 setEstimatedRowHeight:r14];
    r21 = [self tableView];
    r22 = [(id)r21 setKeyboardDismissMode:1];
    r23 = [self tableView];
    r24 = [(id)r23 setSeparatorInset:1];
    r25 = [self tableView];
    r26 = [DY778FansRowCell class];
    r27 = [(id)r25 registerClass:r26 forCellReuseIdentifier:@"anchor"];
    r28 = [self view];
    r29 = [(id)r28 bounds];
    r30 = DY_SDK_CALL(CGRectGetWidth, r29, @selector(viewDidLoad), r26, @"anchor");
    r31 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 0.0, 52)];
    r32 = [[UIView alloc] init];
    r33 = [(id)r32 setTranslatesAutoresizingMaskIntoConstraints:0];
    r34 = [DAITheme cardBg];
    r35 = [(id)r32 setBackgroundColor:r34];
    r36 = [(id)r32 layer];
    r37 = [(id)r36 setCornerRadius:18];
    r38 = [(id)r32 layer];
    r39 = [(id)r38 setCornerCurve:(*kCACornerCurveContinuous)];
    r40 = [(id)r32 layer];
    r41 = [(id)r40 setBorderWidth:0.5];
    r42 = [DAITheme separatorColor];
    r43 = [(id)r42 CGColor];
    r44 = [(id)r32 layer];
    r45 = [(id)r44 setBorderColor:r43];
    r46 = [(id)r31 addSubview:r32];
    r47 = [[UIImageView alloc] init];
    r48 = [(id)r47 setTranslatesAutoresizingMaskIntoConstraints:0];
    r49 = [UIImageSymbolConfiguration configurationWithPointSize:5 weight:@"anchor"];
    r50 = [UIImage systemImageNamed:@"magnifyingglass" withConfiguration:r49];
    r51 = [(id)r47 setImage:r50];
    r52 = [DAITheme secondaryText];
    r53 = [(id)r47 setTintColor:r52];
    r54 = [(id)r32 addSubview:r47];
    r55 = [[UITextField alloc] init];
    r56 = [self setSearchField:r55];
    r57 = [self searchField];
    r58 = [(id)r57 setTranslatesAutoresizingMaskIntoConstraints:0];
    r59 = [self searchField];
    r60 = [(id)r59 setPlaceholder:@"搜索昵称、抖音号或 UID"];
    r61 = [UIFont systemFontOfSize:@"搜索昵称、抖音号或 UID" weight:r49];
    r62 = [self searchField];
    r63 = [(id)r62 setFont:r61];
    r64 = [DAITheme primaryText];
    r65 = [self searchField];
    r66 = [(id)r65 setTextColor:r64];
    r67 = [self searchField];
    r68 = [(id)r67 setClearButtonMode:1];
    r69 = [self searchField];
    r70 = [(id)r69 setReturnKeyType:6];
    r71 = [self searchField];
    r72 = [(id)r71 setDelegate:self];
    r73 = [self searchField];
    r74 = [(id)r73 addTarget:self action:@selector(searchChanged) forControlEvents:0x20000];
    r75 = [self searchField];
    r76 = [(id)r32 addSubview:r75];
    r77 = [(id)r32 leadingAnchor];
    r78 = [(id)r31 leadingAnchor];
    r79 = [(id)r77 constraintEqualToAnchor:r78 constant:@selector(searchChanged)];
    r80 = [(id)r32 trailingAnchor];
    r81 = [(id)r31 trailingAnchor];
    r82 = [(id)r80 constraintEqualToAnchor:r81 constant:@selector(searchChanged)];
    r83 = [(id)r32 topAnchor];
    r84 = [(id)r31 topAnchor];
    r85 = [(id)r83 constraintEqualToAnchor:r84 constant:@selector(searchChanged)];
    r86 = [(id)r32 heightAnchor];
    r87 = [(id)r86 constraintEqualToConstant:r84];
    r88 = [(id)r47 leadingAnchor];
    r89 = [(id)r32 leadingAnchor];
    r90 = [(id)r88 constraintEqualToAnchor:r89 constant:@selector(searchChanged)];
    r91 = [(id)r47 centerYAnchor];
    r92 = [(id)r32 centerYAnchor];
    r93 = [(id)r91 constraintEqualToAnchor:r92];
    r94 = [(id)r47 widthAnchor];
    r95 = [(id)r94 constraintEqualToConstant:r92];
    r96 = [(id)r47 heightAnchor];
    r97 = [(id)r96 constraintEqualToConstant:r92];
    r98 = [self searchField];
    r99 = [(id)r98 leadingAnchor];
    r100 = [(id)r47 trailingAnchor];
    r101 = [(id)r99 constraintEqualToAnchor:r100 constant:@selector(searchChanged)];
    r102 = [self searchField];
    r103 = [(id)r102 trailingAnchor];
    r104 = [(id)r32 trailingAnchor];
    r105 = [(id)r103 constraintEqualToAnchor:r104 constant:@selector(searchChanged)];
    r106 = [self searchField];
    r107 = [(id)r106 topAnchor];
    r108 = [(id)r32 topAnchor];
    r109 = [(id)r107 constraintEqualToAnchor:r108];
    r110 = [self searchField];
    r111 = [(id)r110 bottomAnchor];
    r112 = [(id)r32 bottomAnchor];
    r113 = [(id)r111 constraintEqualToAnchor:r112];
    r114 = [NSArray arrayWithObjects:(v29 - 0xd0) count:12];
    r115 = [NSLayoutConstraint activateConstraints:r114];
    r116 = [self tableView];
    r117 = [(id)r116 setTableHeaderView:r114];
    r118 = [self setStatus:0];
    r119 = NSNotificationCenter.defaultCenter;
    r120 = [(id)r119 addObserver:self selector:@selector(accountChanged) name:@"DY778.AccountScopeChanged" object:0];
    r121 = NSNotificationCenter.defaultCenter;
    r122 = [(id)r121 addObserver:self selector:@selector(pause) name:(*UIApplicationWillResignActiveNotification) object:0];
    r123 = [self rebuild];
    if ((*stack_chk_guard) != UIApplicationWillResignActiveNotification) goto label_0x23a468;
    return;

label_0x23a468: ;
    return;
}

// [0x23a46c..0x23a504]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self service];
    r2 = [(id)r1 cancel];
    r3 = [DY778RadarNetwork shared];
    r4 = [self networkOwner];
    r5 = [(id)r3 cancelOwner:r4];
    r6 = NSNotificationCenter.defaultCenter;
    r7 = [(id)r6 removeObserver:self];
    r8 = [super dealloc];
    return;
}

// [0x23a504..0x23a51c]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = [textFieldShouldReturn resignFirstResponder];
    return 1;
}

// [0x23a51c..0x23a520]
- (void)searchChanged {
    [self rebuild];
    return;
}

// [0x23a520..0x23a5b0]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self invalidated];
    if (!(r1 & 1)) goto label_0x23a544;
    goto label_0x23a5a4;

label_0x23a544: ;
    r2 = [0 account];
    r3 = hook_or_fn_0x191df0(r2);
    r4 = [(id)r2 isEqual:((r3 == 0) ? @"" : r3)];
    if (!r4) goto label_0x23a598;
    r5 = [0 accountGeneration];
    r6 = hook_or_fn_0x211e74(r5, ((r3 == 0) ? @"" : r3));
    goto label_0x23a59c;

label_0x23a598: ;

label_0x23a5a4: ;
    return 0;

label_0x23a59c: ;
    return (BOOL)DYVal();
}

// [0x23a5b0..0x23a620]
- (void)accountChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self current];
    if (!(r1 & 1)) goto label_0x23a5cc;
    return;
    r2 = [self setInvalidated:1];
    r3 = [self stop];
    r4 = [NSMutableArray new];
    r5 = [self setDraft:r4];
    r6 = [self setStatus:@"账号已变化，请返回重开"];
    r7 = [self saveBtn];
    r8 = [(id)r7 setEnabled:0];
    [self rebuild];
    return;

label_0x23a5cc: ;
    return;
}

// [0x23a620..0x23a694]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [super viewDidAppear:viewDidAppear];
    r2 = [self appeared];
    if ((r2 & 1)) goto label_0x23a68c;
    r3 = [self setAppeared:1];
    r4 = [self current];
    if (!r4) goto label_0x23a68c;
    r5 = [self account];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x23a68c;
    r7 = [self refreshProfiles];

label_0x23a68c: ;
    return;
}

// [0x23a694..0x23a6f0]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4, r5;
    r1 = [super viewDidDisappear:viewDidDisappear];
    r2 = [self isMovingFromParentViewController];
    if ((r2 & 1)) goto label_0x23a6e4;
    r3 = [self navigationController];
    r4 = [(id)r3 isBeingDismissed];
    if (!r4) goto label_0x23a6e8;
    r5 = [self stop];

label_0x23a6e8: ;
    return;

label_0x23a6e4: ;
    return;
}

// [0x23a6f0..0x23a7b0]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [self generation];
    r2 = [self setGeneration:(r1 + 1)];
    r3 = [self service];
    r4 = [(id)r3 cancel];
    r5 = [DY778RadarNetwork shared];
    r6 = [self networkOwner];
    r7 = [(id)r5 cancelOwner:r6];
    r8 = [self progressToken];
    if (!r8) goto label_0x23a78c;
    r9 = [self progressToken];
    r10 = hook_or_fn_0x192e34(@"fans-library", r9, r6);
    r11 = [self setProgressToken:0];
    r12 = [self setBusyKind:0];
    [self setQueue:0];
    return;

label_0x23a78c: ;
    return;
}

// [0x23a7b0..0x23a86c]
- (void)pause {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [self busyKind];
    if (!r1) goto label_0x23a834;
    r2 = [self busyKind];
    r3 = [(id)r2 isEqual:@"batch"];
    r4 = [self stop];
    if (!r3) goto label_0x23a83c;
    r5 = [self added];
    r6 = [NSString stringWithFormat:@"已暂停 · 新增 %lu 位"];
    goto label_0x23a844;

label_0x23a834: ;
    return;

label_0x23a83c: ;
    r7 = [self setStatus:@"已暂停更新"];
    if (!r3) goto label_0x23a854;

label_0x23a854: ;
    [self rebuild];
    return;

label_0x23a844: ;
    return;
}

// [0x23a86c..0x23a908]
- (void)rebuild {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    r1 = [self draft];
    r2 = [self searchField];
    r3 = [(id)r2 text];
    r4 = hook_or_fn_0x24326c(r1, r3);
    r5 = [self setVisible:r4];
    r6 = [UIView performWithoutAnimation:&local_0x8];
    return;
}

// [0x23a908..0x23a94c]
- (void)updateStatus {
    DYVal r1;
    DYVal local_0x8;
    r1 = [UIView performWithoutAnimation:&local_0x8];
    return;
}

// [0x23a94c..0x23a950]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 2;
}

// [0x23a950..0x23a984]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    if (!numberOfRowsInSection) goto label_0x23a980;
    r1 = [self visible];
    r2 = [(id)r1 count];
    return ((r2 hi 1) ? r2 : (0 + 1));
    return 2;

label_0x23a980: ;
    return (NSInteger)DYVal();
}

// [0x23a984..0x23a9e8]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3;
    if (!titleForHeaderInSection) goto label_0x23a9d4;
    r1 = [self draft];
    r2 = [(id)r1 count];
    r3 = [NSString stringWithFormat:@"主播列表 · %lu 位"];
    goto label_0x23a9dc;

label_0x23a9d4: ;

label_0x23a9dc: ;
    return @"操作";
}

// [0x23a9e8..0x23ac1c]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = [cellForRowAtIndexPath section];
    if (!r1) goto label_0x23aaa8;
    r2 = [self visible];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x23ab20;
    r4 = [tableView dequeueReusableCellWithIdentifier:@"anchor" forIndexPath:cellForRowAtIndexPath];
    r5 = [self visible];
    r6 = [cellForRowAtIndexPath row];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    r8 = [(id)r7 objectForKeyedSubscript:@"enabled"];
    r9 = [(id)r8 boolValue];
    r10 = [(id)r4 configureEntry:r7 detail:((r9 != 0) ? @"参与查询" : @"已暂停")];
    goto label_0x23abfc;
    r11 = [cellForRowAtIndexPath row];
    if (!r11) goto label_0x23ab68;
    r12 = [(id)r8 busyKind];
    r13 = [(id)r8 busyKind];
    if (!r13) goto label_0x23ab90;
    r14 = [(id)r8 status];
    goto label_0x23ab94;

label_0x23ab20: ;
    r15 = [(id)r8 draft];
    r16 = [(id)r15 count];
    r17 = hook_or_fn_0x316648(((r16 == 0) ? @"主播库为空" : @"没有匹配的主播"), 0, @"person.3", 0);
    goto label_0x23ac04;

label_0x23ab68: ;
    r18 = hook_or_fn_0x316648(@"批量添加主播", 0, @"person.badge.plus", 1);
    goto label_0x23ac08;

label_0x23ab90: ;
    r19 = [0 length];
    if (!r19) goto label_0x23abc4;
    r20 = hook_or_fn_0x316ab8(((r12 == 0) ? @"更新主播资料" : @"停止当前任务"), 0, @"stop.circle", 0);
    goto label_0x23abf8;

label_0x23abc4: ;
    r21 = [(id)r15 status];
    r22 = hook_or_fn_0x316648(((r12 == 0) ? @"更新主播资料" : @"停止当前任务"), r21, @"arrow.clockwise", 0);

label_0x23abf8: ;

label_0x23abfc: ;

label_0x23ac04: ;
    return r22;

label_0x23aaa8: ;
label_0x23ab94: ;
label_0x23ac08: ;
    return (id)DYVal();
}

// [0x23ac1c..0x23ae48]
- (void)replaceEntry:(id)replaceEntry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x28;
    r1 = [self draft];
    r2 = [(id)r1 indexOfObjectPassingTest:&local_0x28];
    if (r2 == 9223372036854775807) goto label_0x23ae38;
    r3 = [self draft];
    r4 = [(id)r3 setObject:replaceEntry atIndexedSubscript:r2];
    r5 = [self draft];
    r6 = [self searchField];
    r7 = [(id)r6 text];
    r8 = hook_or_fn_0x24326c(r5, r7, replaceEntry, r2);
    r9 = [(id)r8 valueForKey:@"id"];
    r10 = [self visible];
    r11 = [(id)r10 valueForKey:@"id"];
    r12 = [(id)r9 isEqual:r11];
    if (!(r12 & 1)) goto label_0x23ae2c;
    r13 = [self setVisible:r8];
    r14 = [self visible];
    r15 = [(id)r14 indexOfObjectPassingTest:&local_0x0];
    if (r15 == 9223372036854775807) goto label_0x23ae24;
    r16 = [self tableView];
    r17 = [NSIndexPath indexPathForRow:r15 inSection:1];
    r18 = [(id)r16 cellForRowAtIndexPath:r17];
    r19 = [DY778FansRowCell class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19, r17, 1);
    if (!(r20 & 1)) goto label_0x23ae20;
    r21 = [replaceEntry objectForKeyedSubscript:@"enabled"];
    r22 = [(id)r21 boolValue];
    r23 = [(id)r18 configureEntry:replaceEntry detail:((r22 != 0) ? @"参与查询" : @"已暂停")];
    goto label_0x23ae34;

label_0x23ae2c: ;
    r24 = [(id)r18 rebuild];
    return;

label_0x23ae20: ;
label_0x23ae24: ;
label_0x23ae34: ;
label_0x23ae38: ;
    return;
}

// [0x23ae48..0x23aeec]
- (void)removeEntry:(id)removeEntry {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    r1 = [self current];
    if (!r1) goto label_0x23aee0;
    r2 = [self draft];
    r3 = [(id)r2 indexesOfObjectsPassingTest:&local_0x8];
    r4 = [self draft];
    r5 = [(id)r4 removeObjectsAtIndexes:r3];
    r6 = [self setDirty:1];
    r7 = [self rebuild];

label_0x23aee0: ;
    return;
}

// [0x23aeec..0x23af48]
- (BOOL)tableView:(id)tableView canEditRowAtIndexPath:(id)canEditRowAtIndexPath {
    DYVal r1, r2, r3, r4;
    r1 = [canEditRowAtIndexPath section];
    if (r1 != 1) goto label_0x23af2c;
    r2 = [self visible];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x23af34;
    r4 = [self current];
    goto label_0x23af38;

label_0x23af2c: ;
    goto label_0x23af3c;

label_0x23af34: ;

label_0x23af3c: ;
    return 0;

label_0x23af38: ;
    return (BOOL)DYVal();
}

// [0x23af48..0x23afd0]
- (void)tableView:(id)tableView commitEditingStyle:(NSInteger)commitEditingStyle forRowAtIndexPath:(id)forRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    if (commitEditingStyle != 1) goto label_0x23afc4;
    r1 = [forRowAtIndexPath row];
    r2 = [self visible];
    r3 = [(id)r2 count];
    if (r1 >= r3) goto label_0x23afc4;
    r4 = [self visible];
    r5 = [forRowAtIndexPath row];
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = [self removeEntry:r6];

label_0x23afc4: ;
    return;
}

// [0x23afd0..0x23b400]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x10, local_0x40, local_0x78;
    DYVal stack_chk_guard, v0, v29;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [self current];
    if (!(r2 & 1)) goto label_0x23b0a8;
    r3 = [didSelectRowAtIndexPath section];
    if (r3) goto label_0x23b014;
    r4 = [didSelectRowAtIndexPath row];
    if (!r4) goto label_0x23b0dc;
    r5 = [didSelectRowAtIndexPath section];
    if (!r5) goto label_0x23b0b8;
    r6 = [didSelectRowAtIndexPath row];
    r7 = [self visible];
    r8 = [(id)r7 count];
    if (r6 >= r8) goto label_0x23b39c;
    r9 = [self visible];
    r10 = [didSelectRowAtIndexPath row];
    r11 = [(id)r9 objectAtIndexedSubscript:r10];
    r12 = [(id)r11 objectForKeyedSubscript:@"name"];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x23b1a4;
    r14 = [(id)r11 objectForKeyedSubscript:@"name"];
    goto label_0x23b1b0;

label_0x23b0a8: ;

label_0x23b0b0: ;
    r15 = hook_or_fn_0x192488();
    goto label_0x23b39c;

label_0x23b0b8: ;
    r16 = [self busyKind];
    if (!r16) goto label_0x23b19c;
    r17 = [self pause];
    goto label_0x23b39c;

label_0x23b0dc: ;
    r18 = [self account];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x23b3b4;
    r20 = [self busyKind];
    if (!r20) goto label_0x23b118;
    r21 = [self pause];

label_0x23b118: ;
    r22 = [DY778FansBatchEditor new];
    *(v29 - 0x90) = /* weak */ self;
    r23 = [(id)r22 setSubmit:&local_0x78];
    r24 = [self searchField];
    r25 = [(id)r24 resignFirstResponder];
    r26 = hook_or_fn_0x1912a8(self, r22, &local_0x78);
    goto label_0x23b39c;

label_0x23b19c: ;
    r27 = [(id)v0 refreshProfiles];
    goto label_0x23b39c;

label_0x23b1a4: ;
    r28 = [(id)r22 objectForKeyedSubscript:@"handle"];
    r29 = [(id)r28 length];
    if (!r29) goto label_0x23b218;
    r30 = [(id)r22 objectForKeyedSubscript:@"handle"];
    r31 = [NSString stringWithFormat:@"抖音号：%@"];
    goto label_0x23b21c;

label_0x23b218: ;
    r32 = [(id)r22 objectForKeyedSubscript:@"enabled"];
    r33 = [(id)r32 boolValue];
    *(v29 - 0x90) = /* weak */ self;
    r34 = [DAIInsDialogAction actionWithTitle:((r33 != 0) ? @"暂停查询" : @"恢复查询") style:0 handler:&local_0x40];
    r35 = [DAIInsDialogAction actionWithTitle:@"从主播库移除" style:2 handler:&local_0x10];
    r36 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r37 = [NSArray arrayWithObjects:(v29 - 0x88) count:3];
    r38 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"person.crop.circle" title:@"主播" message:0 actions:r37];
    if ((*stack_chk_guard) != &local_0x40) goto label_0x23b3c0;
    return;

label_0x23b3b4: ;
    goto label_0x23b0b0;

label_0x23b3c0: ;
    goto label_0x23b3c8;

label_0x23b3c8: ;
    goto label_0x23b3fc;
    goto label_0x23b3ec;
    goto label_0x23b3fc;
    r39 = __Unwind_Resume((v29 - 0x90));

label_0x23b014: ;
label_0x23b1b0: ;
label_0x23b21c: ;
label_0x23b39c: ;
label_0x23b3ec: ;
label_0x23b3fc: ;
    return;
}

// [0x23b400..0x23b56c]
- (void)refreshProfiles {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50, local_0x8;
    DYVal stack_chk_guard, v8;
    r1 = [self current];
    if (!r1) goto label_0x23b558;
    r2 = [self busyKind];
    if (!r2) goto label_0x23b450;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x23b568;
    return;

label_0x23b450: ;
    r3 = [self account];
    r4 = [(id)r3 length];
    if (!r4) goto label_0x23b558;
    r5 = [NSMutableArray new];
    r6 = [self draft];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r7) goto label_0x23b510;

label_0x23b494: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x23b4a4;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [self account];
    r10 = hook_or_fn_0x237f9c((*v8)[0], r9, &local_0x8);
    if (r3) goto label_0x23b4f8;
    r11 = [(id)r5 addObject:(*v8)[0]];
    if ((0 + 1) < r7) goto label_0x23b498;
    r12 = [(id)r6 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r12) goto label_0x23b494;
    r13 = [self setBusyKind:@"profiles"];
    r14 = [self setQueue:r5];
    r15 = [self setIndex:0];
    r16 = [self generation];
    r17 = [self setGeneration:(r16 + 1)];
    r18 = [self nextProfile:(r16 + 1)];
    if ((*stack_chk_guard) != (*v8)) goto label_0x23b568;
    return;

label_0x23b568: ;

label_0x23b498: ;
label_0x23b4a4: ;
label_0x23b4f8: ;
label_0x23b510: ;
label_0x23b558: ;
    return;
}

// [0x23b56c..0x23b768]
- (void)nextProfile:(NSUInteger)nextProfile {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x18, local_0x58;
    DYVal v0, v29;
    r1 = [self generation];
    if (nextProfile != r1) goto label_0x23b710;
    r2 = [self current];
    if (!r2) goto label_0x23b710;
    r3 = [self busyKind];
    r4 = [(id)r3 isEqual:@"profiles"];
    if (!r4) goto label_0x23b710;
    r5 = [self index];
    r6 = [self queue];
    r7 = [(id)r6 count];
    if (r5 >= r7) goto label_0x23b718;
    r8 = [self queue];
    r9 = [self index];
    r10 = [(id)r8 objectAtIndexedSubscript:r9];
    r11 = [self index];
    r12 = [self queue];
    r13 = [(id)r12 count];
    r14 = [NSString stringWithFormat:@"%lu/%lu"];
    r15 = [self setStatus:r14];
    r16 = [self updateStatus];
    *(v29 - 0x48) = /* weak */ self;
    r17 = [self index];
    r18 = [self service];
    r19 = [(id)r18 resolveLibraryEntry:r10 enabled:&local_0x58 completion:&local_0x18];

label_0x23b710: ;
    return;

label_0x23b718: ;
    r20 = [(id)v0 setBusyKind:0];
    r21 = [(id)r18 setQueue:0];
    r22 = [(id)r18 setStatus:0];
    [(id)r18 updateStatus];
    return;
    goto label_0x23b760;
    r23 = __Unwind_Resume((&local_0x58 + 0x20), 0);

label_0x23b760: ;
    return;
}

// [0x23b768..0x23b8d0]
- (void)beginBatch:(id)beginBatch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0;
    DYVal v29;
    r1 = [self current];
    if (!r1) goto label_0x23b8c4;
    r2 = [self account];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x23b8c0;
    r4 = beginBatch.count;
    if (!r4) goto label_0x23b8c4;
    r5 = [self stop];
    r6 = [self setBusyKind:@"batch"];
    r7 = [self setQueue:beginBatch];
    r8 = [self setIndex:0];
    r9 = [self setAdded:0];
    r10 = [self setDuplicates:0];
    r11 = [self setFailed:0];
    r12 = [NSMutableSet new];
    r13 = [self setSeenInputs:r12];
    r14 = [NSMutableArray new];
    r15 = [self setFailures:r14];
    r16 = [NSMutableArray new];
    r17 = [self setFailedItems:r16];
    r18 = [NSUUID UUID];
    r19 = [(id)r18 UUIDString];
    r20 = [self setProgressToken:r19];
    r21 = [self generation];
    r22 = [self setGeneration:(r21 + 1)];
    *(v29 - 0x28) = /* weak */ self;
    r23 = DY_SDK_CALL(dispatch_time, 0, 0x14dc9380, (r21 + 1));
    r24 = DY_SDK_CALL(dispatch_after, r23, dispatch_main_q, &local_0x0);
    goto label_0x23b8c4;
    return;

label_0x23b8c0: ;
label_0x23b8c4: ;
    return;
}

// [0x23b8d0..0x23b9e8]
- (void)batchProgress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x38;
    r1 = [self index];
    r2 = [self queue];
    r3 = [(id)r2 count];
    r4 = [NSString stringWithFormat:@"%lu/%lu"];
    r5 = [self setStatus:r4];
    *&local_0x38 = /* weak */ self;
    r6 = [self progressToken];
    r7 = [self status];
    r8 = [NSString stringWithFormat:@"添加中 %@"];
    r9 = hook_or_fn_0x192958(@"fans-library", r6, r8, &local_0x10);
    r10 = [self updateStatus];
    return;
    goto label_0x23b9e0;
    r11 = __Unwind_Resume((&local_0x10 + 0x20), r6, r8, &local_0x10);

label_0x23b9e0: ;
    return;
}

// [0x23b9e8..0x23c01c]
- (void)nextBatch:(NSUInteger)nextBatch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73;
    DYVal local_0x18, local_0x58, local_0x88, local_0xb0;
    DYVal stack_chk_guard, v29;
    r1 = [self generation];
    if (nextBatch != r1) goto label_0x23bfd8;
    r2 = [self current];
    if (!r2) goto label_0x23bfd8;
    r3 = [self busyKind];
    r4 = [(id)r3 isEqual:@"batch"];
    if (!r4) goto label_0x23bfd8;
    r5 = [self batchProgress];
    r6 = [self index];
    r7 = [self queue];
    r8 = [(id)r7 count];
    if (r6 >= r8) goto label_0x23bb2c;
    r9 = [self queue];
    r10 = [self index];
    r11 = [(id)r9 objectAtIndexedSubscript:r10];
    r12 = [(id)r11 objectForKeyedSubscript:@"input"];
    r13 = [self seenInputs];
    r14 = [(id)r11 objectForKeyedSubscript:@"key"];
    r15 = [(id)r13 containsObject:r14];
    r16 = [self seenInputs];
    r17 = [(id)r11 objectForKeyedSubscript:@"key"];
    r18 = [(id)r16 addObject:r17];
    if (!(r15 & 1)) goto label_0x23bba8;

label_0x23bb18: ;
    r19 = [self duplicates];
    r20 = [self setDuplicates:(r19 + 1)];
    goto label_0x23bee8;

label_0x23bb2c: ;
    r21 = [self added];
    r22 = [self duplicates];
    r23 = [self failed];
    r24 = [NSString stringWithFormat:@"新增 %lu · 重复 %lu · 失败 %lu"];
    r25 = [self setStatus:r24];
    r26 = [self setBusyKind:0];
    r27 = [self setQueue:0];
    r28 = [self progressToken];
    r29 = [self added];
    if (!r29) goto label_0x23bbf4;
    goto label_0x23bc00;

label_0x23bba8: ;
    r30 = [(id)r24 objectForKeyedSubscript:@"mode"];
    r31 = [(id)r30 integerValue];
    if (r31) goto label_0x23be50;
    r32 = [(id)r28 hasPrefix:@"@"];
    if (!(r32 & 1)) goto label_0x23bdf0;
    r33 = [(id)r28 substringFromIndex:1];
    goto label_0x23bdf8;
    r34 = [self failed];
    r35 = hook_or_fn_0x192d90(@"fans-library", r28, r24, (r34 == 0));
    r36 = [self setProgressToken:0];
    r37 = [self rebuild];
    r38 = [self failures];
    r39 = [(id)r38 count];
    if (!r39) goto label_0x23bfd4;
    r40 = [self failures];
    r41 = [self failures];
    r42 = [(id)r41 count];
    r43 = [(id)r40 subarrayWithRange:0];
    r44 = [(id)r43 componentsJoinedByString:@"\n"];
    r45 = [self failedItems];
    r46 = [(id)r45 copy];
    *(v29 - 0xa0) = /* weak */ self;
    r47 = [DAIInsDialogAction actionWithTitle:@"重试未添加项" style:0 handler:&local_0xb0];
    r48 = [DAIInsDialogAction actionWithTitle:@"复制未添加项" style:1 handler:&local_0x88];
    r49 = [DAIInsDialogAction actionWithTitle:@"继续编辑" style:3 handler:0];
    r50 = [NSArray arrayWithObjects:(v29 - 0x88) count:3];
    r51 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"exclamationmark.circle" title:@"部分主播未添加" message:r44 actions:r50];
    goto label_0x23bfd0;

label_0x23bdf8: ;
    r52 = [self draft];
    r53 = [NSDictionary dictionaryWithObjects:(v29 - 0x90) forKeys:(v29 - 0x98) count:1];
    r54 = hook_or_fn_0x2436cc(r52, r53, (v29 - 0x90), (v29 - 0x98));
    if ((r54 & 1)) goto label_0x23bb18;

label_0x23be50: ;
    r55 = [self draft];
    r56 = [(id)r55 count];
    if (!((r56 hi 0x12b) & 1)) goto label_0x23bf20;
    r57 = [self failed];
    r58 = [self setFailed:(r57 + 1)];
    r59 = [self failedItems];
    r60 = [(id)r59 addObject:r24];
    r61 = [self failures];
    r62 = [self index];
    r63 = [NSString stringWithFormat:@"第 %lu 行：主播库已达 300 位"];
    r64 = [(id)r61 addObject:r63];
    r65 = [self index];
    r66 = [self setIndex:(r65 + 1)];
    r67 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x58, (r65 + 1));
    goto label_0x23bfd0;

label_0x23bf20: ;
    *(v29 - 0xa0) = /* weak */ self;
    r68 = [self index];
    r69 = [(id)r24 objectForKeyedSubscript:@"mode"];
    r70 = [(id)r69 integerValue];
    r71 = [self networkOwner];
    r72 = [DY778RadarApi resolveInput:r44 mode:r70 owner:r71 completion:&local_0x18];
    if ((*stack_chk_guard) != &hook_or_fn_0x23c748) goto label_0x23bfe8;
    return;

label_0x23bfe8: ;
    goto label_0x23bffc;
    goto label_0x23c018;
    goto label_0x23c018;
    r73 = __Unwind_Resume((v29 - 0xa0));

label_0x23bbf4: ;
label_0x23bc00: ;
label_0x23bdf0: ;
label_0x23bee8: ;
label_0x23bfd0: ;
label_0x23bfd4: ;
label_0x23bfd8: ;
label_0x23bffc: ;
label_0x23c018: ;
    return;
}

// [0x23c01c..0x23c254] // Keys: DY778.fans.library.v1
- (void)save {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x8;
    DYVal v0, v1, v30;
    r1 = [self current];
    if (!(r1 & 1)) goto label_0x23c0e8;
    r2 = [self stop];
    r3 = [self rebuild];
    r4 = [self draft];
    r5 = [self account];
    r6 = hook_or_fn_0x236a18(r4, &local_0x8);
    if (!r6) goto label_0x23c170;
    r7 = hook_or_fn_0x237a40(r6, &local_0x8);
    r8 = DY_SDK_CALL(objc_sync_enter, r7, &local_0x8);
    r9 = NSUserDefaults.standardUserDefaults;
    r10 = [(id)r9 dictionaryForKey:@"DY778.fans.library.v1"];
    r11 = [NSDictionary class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, @"DY778.fans.library.v1");
    if (!(r12 & 1)) goto label_0x23c104;
    r13 = [(id)r10 mutableCopy];
    goto label_0x23c118;

label_0x23c0e8: ;
    hook_or_fn_0x192488(@"账号已变化，请返回重开", v30);
    return;

label_0x23c104: ;
    r14 = [NSMutableDictionary dictionary];

label_0x23c118: ;
    r15 = hook_or_fn_0x237a8c(r5);
    r16 = [(id)v0 setObject:r6 forKeyedSubscript:r15];
    r17 = NSUserDefaults.standardUserDefaults;
    r18 = [(id)r17 setObject:v0 forKey:@"DY778.fans.library.v1"];
    r19 = DY_SDK_CALL(objc_sync_exit, r7, v0, @"DY778.fans.library.v1");
    if (!r6) goto label_0x23c1ec;
    r20 = hook_or_fn_0x192874(@"主播库已保存", v0, @"DY778.fans.library.v1");
    r21 = [self navigationController];
    r22 = [(id)r21 viewControllers];
    r23 = [(id)r22 count];
    if (r23 < 2) goto label_0x23c234;
    r24 = [self navigationController];
    r25 = [(id)r24 popViewControllerAnimated:1];
    goto label_0x23c22c;

label_0x23c1ec: ;
    r26 = [0 localizedDescription];
    r27 = [(id)r24 setStatus:((r26 == 0) ? @"保存失败" : r26)];
    r28 = [(id)r24 updateStatus];
    r29 = [(id)r24 status];
    r30 = hook_or_fn_0x192488(r29, ((r26 == 0) ? @"保存失败" : r26));
    goto label_0x23c238;
    r31 = [(id)r29 dismissViewControllerAnimated:1 completion:0];
    return;
    goto label_0x23c248;
    r32 = DY_SDK_CALL(objc_sync_exit, 0, 1, 0);
    r33 = __Unwind_Resume(0, 1, 0);

label_0x23c170: ;
label_0x23c22c: ;
label_0x23c234: ;
label_0x23c238: ;
label_0x23c248: ;
    return;
}

// [0x23c254..0x23c260]
- (id)account {
    return self->_account;
}

// [0x23c260..0x23c26c]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x23c26c..0x23c278]
- (id)networkOwner {
    return self->_networkOwner;
}

// [0x23c278..0x23c284]
- (void)setNetworkOwner:(id)networkOwner {
    self->_networkOwner = networkOwner;
    return;
}

// [0x23c284..0x23c290]
- (id)busyKind {
    return self->_busyKind;
}

// [0x23c290..0x23c29c]
- (void)setBusyKind:(id)busyKind {
    self->_busyKind = busyKind;
    return;
}

// [0x23c29c..0x23c2a8]
- (id)progressToken {
    return self->_progressToken;
}

// [0x23c2a8..0x23c2b4]
- (void)setProgressToken:(id)progressToken {
    self->_progressToken = progressToken;
    return;
}

// [0x23c2b4..0x23c2c0]
- (id)status {
    return self->_status;
}

// [0x23c2c0..0x23c2cc]
- (void)setStatus:(id)status {
    self->_status = status;
    return;
}

// [0x23c2cc..0x23c2d8]
- (NSUInteger)accountGeneration {
    return self->_accountGeneration;
}

// [0x23c2d8..0x23c2e4]
- (void)setAccountGeneration:(NSUInteger)accountGeneration {
    self->_accountGeneration = accountGeneration;
    return;
}

// [0x23c2e4..0x23c2f0]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x23c2f0..0x23c2fc]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x23c2fc..0x23c308]
- (NSUInteger)index {
    return self->_index;
}

// [0x23c308..0x23c314]
- (void)setIndex:(NSUInteger)index {
    self->_index = index;
    return;
}

// [0x23c314..0x23c320]
- (NSUInteger)added {
    return self->_added;
}

// [0x23c320..0x23c32c]
- (void)setAdded:(NSUInteger)added {
    self->_added = added;
    return;
}

// [0x23c32c..0x23c338]
- (NSUInteger)duplicates {
    return self->_duplicates;
}

// [0x23c338..0x23c344]
- (void)setDuplicates:(NSUInteger)duplicates {
    self->_duplicates = duplicates;
    return;
}

// [0x23c344..0x23c350]
- (NSUInteger)failed {
    return self->_failed;
}

// [0x23c350..0x23c35c]
- (void)setFailed:(NSUInteger)failed {
    self->_failed = failed;
    return;
}

// [0x23c35c..0x23c368]
- (BOOL)invalidated {
    return self->_invalidated;
}

// [0x23c368..0x23c374]
- (void)setInvalidated:(BOOL)invalidated {
    self->_invalidated = invalidated;
    return;
}

// [0x23c374..0x23c380]
- (BOOL)appeared {
    return self->_appeared;
}

// [0x23c380..0x23c38c]
- (void)setAppeared:(BOOL)appeared {
    self->_appeared = appeared;
    return;
}

// [0x23c38c..0x23c398]
- (BOOL)dirty {
    return self->_dirty;
}

// [0x23c398..0x23c3a4]
- (void)setDirty:(BOOL)dirty {
    self->_dirty = dirty;
    return;
}

// [0x23c3a4..0x23c3b0]
- (id)draft {
    return self->_draft;
}

// [0x23c3b0..0x23c3dc]
- (void)setDraft:(id)draft {
    self->_draft = draft;
    return;
}

// [0x23c3dc..0x23c3e8]
- (id)visible {
    return self->_visible;
}

// [0x23c3e8..0x23c3f4]
- (void)setVisible:(id)visible {
    self->_visible = visible;
    return;
}

// [0x23c3f4..0x23c400]
- (id)queue {
    return self->_queue;
}

// [0x23c400..0x23c40c]
- (void)setQueue:(id)queue {
    self->_queue = queue;
    return;
}

// [0x23c40c..0x23c418]
- (id)seenInputs {
    return self->_seenInputs;
}

// [0x23c418..0x23c444]
- (void)setSeenInputs:(id)seenInputs {
    self->_seenInputs = seenInputs;
    return;
}

// [0x23c444..0x23c450]
- (id)failures {
    return self->_failures;
}

// [0x23c450..0x23c47c]
- (void)setFailures:(id)failures {
    self->_failures = failures;
    return;
}

// [0x23c47c..0x23c488]
- (id)failedItems {
    return self->_failedItems;
}

// [0x23c488..0x23c4b4]
- (void)setFailedItems:(id)failedItems {
    self->_failedItems = failedItems;
    return;
}

// [0x23c4b4..0x23c4c0]
- (id)service {
    return self->_service;
}

// [0x23c4c0..0x23c4ec]
- (void)setService:(id)service {
    self->_service = service;
    return;
}

// [0x23c4ec..0x23c4f8]
- (id)searchField {
    return self->_searchField;
}

// [0x23c4f8..0x23c524]
- (void)setSearchField:(id)searchField {
    self->_searchField = searchField;
    return;
}

// [0x23c524..0x23c530]
- (id)saveBtn {
    return self->_saveBtn;
}

// [0x23c530..0x23c55c]
- (void)setSaveBtn:(id)saveBtn {
    self->_saveBtn = saveBtn;
    return;
}

// [0x23c55c..0x23c5c0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
