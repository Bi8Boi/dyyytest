// ============================================================================
//  DIDYskinMessageGroupManagerVC.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : DIDYskinMessageGroupManagerVC : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x8816f0 | Instance Size: 48 bytes
//  Members   : 5 ivars, 9 properties, 29 methods, 8 helper/hook funcs
//  Class Refs: DAIInsDialogAction, DAITheme, DIDYskinFriendSelectVC, NSArray, NSMutableArray, NSMutableSet, NSString, TKKSConfig (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x117814..0x11785c] // Refs: TKKSConfig
DYVal hook_or_fn_0x117814(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setMessageFilterTitle:arg1 forTab:arg0[0x28]];
    r3 = [(id)*(arg0 + 0x20) notifyUpdated];
    return *(arg0 + 0x20);
}

// [0x11785c..0x117988] // Refs: DIDYskinFriendSelectVC, NSMutableSet, TKKSConfig
DYVal hook_or_fn_0x11785c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0;
    r1 = [DIDYskinFriendSelectVC new];
    r2 = [(id)r1 setPageTitle:@"选择特别关心好友"];
    r3 = [(id)r1 setMutualPriorityMode:1];
    r4 = [TKKSConfig shared];
    r5 = [(id)r4 specialCareMemberIDsForStyle:arg0[0x28]];
    r6 = [NSMutableSet setWithArray:r5];
    r7 = [(id)r1 setSelectedIDs:r6];
    r8 = [(id)r1 setOnSave:&local_0x0];
    r9 = [(id)*(arg0 + 0x20) navigationController];
    if (!r9) goto label_0x117960;
    r10 = [(id)*(arg0 + 0x20) navigationController];
    r11 = [(id)r10 pushViewController:r1 animated:1];
    goto label_0x117968;

label_0x117960: ;
    r12 = [(id)*(arg0 + 0x20) presentViewController:r1 animated:1 completion:0];
    return r1;
    goto label_0x117980;
    r13 = __Unwind_Resume(r1, r1, 1);

label_0x117968: ;
label_0x117980: ;
    return (DYVal)DYVal();
}

// [0x117988..0x1179f0] // Refs: TKKSConfig
DYVal hook_or_fn_0x117988(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 specialCareEnabled];
    r3 = [TKKSConfig shared];
    r4 = [(id)r3 setSpecialCareEnabled:arg2];
    r5 = [(id)*(arg0 + 0x20) notifyUpdated];
    return *(arg0 + 0x20);
}

// [0x1179f0..0x117a78]
DYVal hook_or_fn_0x1179f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [(id)*(arg0 + 0x28) promptRenameTitle:@"重命名特别关心" current:arg0[0x20] placeholder:@"留空默认显示 特别关心" onSave:&local_0x0];
    return (&local_0x0 + 0x20);
    r2 = __Unwind_Resume((&local_0x0 + 0x20), (arg0 + 0x28), @"重命名特别关心", arg0[0x20]);
    return (DYVal)DYVal();
}

// [0x117a78..0x117ba4] // Refs: DIDYskinFriendSelectVC, NSMutableSet, NSString
DYVal hook_or_fn_0x117a78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    r1 = [DIDYskinFriendSelectVC new];
    r2 = [NSString stringWithFormat:@"选择「%@」好友"];
    r3 = [(id)r1 setPageTitle:r2];
    r4 = [(id)r1 setMutualPriorityMode:0];
    r5 = [NSMutableSet setWithArray:arg0[0x28]];
    r6 = [(id)r1 setSelectedIDs:r5];
    r7 = [(id)r1 setOnSave:&local_0x8];
    r8 = [(id)*(arg0 + 0x38) navigationController];
    if (!r8) goto label_0x117b78;
    r9 = [(id)*(arg0 + 0x38) navigationController];
    r10 = [(id)r9 pushViewController:r1 animated:1];
    goto label_0x117b80;

label_0x117b78: ;
    r11 = [(id)*(arg0 + 0x38) presentViewController:r1 animated:1 completion:0];
    return r1;
    goto label_0x117b9c;
    r12 = __Unwind_Resume(r1, r1, 1);

label_0x117b80: ;
label_0x117b9c: ;
    return (DYVal)DYVal();
}

// [0x117ba4..0x117c34]
DYVal hook_or_fn_0x117ba4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    DYVal v21, v22;
    r1 = [(id)*(arg0 + 0x30) promptRenameTitle:@"重命名自定义分组" current:v21 placeholder:@"输入新分组名" onSave:&local_0x8];
    return v22;
    r2 = __Unwind_Resume(v22, (arg0 + 0x30), @"重命名自定义分组", v21);
    return (DYVal)DYVal();
}

// [0x117c34..0x117c78] // Refs: TKKSConfig
DYVal hook_or_fn_0x117c34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 deleteCustomMessageGroupId:arg0[0x20] style:arg0[0x30]];
    r3 = [(id)*(arg0 + 0x28) notifyUpdated];
    return *(arg0 + 0x28);
}

// [0x117c78..0x117cc0] // Refs: TKKSConfig
DYVal hook_or_fn_0x117c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 setMessageSectionTitle:arg1 forId:arg0[0x20] style:arg0[0x30]];
    r3 = [(id)*(arg0 + 0x28) notifyUpdated];
    return *(arg0 + 0x28);
}

#pragma mark - @implementation DIDYskinMessageGroupManagerVC

@implementation DIDYskinMessageGroupManagerVC

// [0x115d60..0x11617c]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69;
    DYVal v5;
    double d2 = 0.0, d3 = 0.0;
    r1 = [super viewDidLoad];
    r2 = [DAITheme canvasBg];
    r3 = [self view];
    r4 = [(id)r3 setBackgroundColor:r2];
    r5 = [self reloadStateFromConfig];
    r6 = [self view];
    r7 = [(id)r6 bounds];
    r8 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r9 = [(id)r8 setAutoresizingMask:2];
    r10 = [DAITheme canvasBg];
    r11 = [(id)r8 setBackgroundColor:r10];
    r12 = [UIButton buttonWithType:1];
    r13 = [(id)r12 setFrame:CGRectMake(12, 10, d2, d3)];
    r14 = [(id)r12 setTitle:@"返回" forState:0];
    r15 = [DAITheme primaryText];
    r16 = [(id)r12 setTitleColor:r15 forState:0];
    r17 = [UIFont systemFontOfSize:r15 weight:0];
    r18 = [(id)r12 titleLabel];
    r19 = [(id)r18 setFont:r17];
    r20 = [(id)r12 addTarget:self action:@selector(handleBack) forControlEvents:64];
    r21 = [(id)r8 addSubview:r12];
    r22 = [self view];
    r23 = [(id)r22 bounds];
    r24 = [[UILabel alloc] initWithFrame:CGRectMake(72, 10, (d2 + -168), d3)];
    r25 = [(id)r24 setAutoresizingMask:2];
    r26 = [(id)r24 setText:@"消息分组管理"];
    r27 = [(id)r24 setTextAlignment:1];
    r28 = [UIFont systemFontOfSize:1 weight:@selector(handleBack)];
    r29 = [(id)r24 setFont:r28];
    r30 = [DAITheme primaryText];
    r31 = [(id)r24 setTextColor:r30];
    r32 = [(id)r8 addSubview:r24];
    r33 = [UIButton buttonWithType:1];
    r34 = [self view];
    r35 = [(id)r34 bounds];
    r36 = [(id)r33 setFrame:CGRectMake(((d2 + -168) + -96), 10, 84, d3)];
    r37 = [(id)r33 setAutoresizingMask:1];
    r38 = [(id)r33 setTitle:@"＋ 新建分组" forState:0];
    r39 = [UIColor colorWithRed:@"＋ 新建分组" green:0 blue:64 alpha:v5];
    r40 = [(id)r33 setTitleColor:r39 forState:0];
    r41 = [UIFont systemFontOfSize:r39 weight:0];
    r42 = [(id)r33 titleLabel];
    r43 = [(id)r42 setFont:r41];
    r44 = [(id)r33 addTarget:self action:@selector(handleCreateCustomGroup) forControlEvents:64];
    r45 = [(id)r8 addSubview:r33];
    r46 = [self view];
    r47 = [(id)r46 addSubview:r8];
    r48 = [self view];
    r49 = [(id)r48 bounds];
    r50 = [self view];
    r51 = [(id)r50 bounds];
    r52 = [[UITableView alloc] initWithFrame:2 style:@selector(handleCreateCustomGroup)];
    r53 = [self setTableView:r52];
    r54 = [self tableView];
    r55 = [(id)r54 setAutoresizingMask:18];
    r56 = [DAITheme canvasBg];
    r57 = [self tableView];
    r58 = [(id)r57 setBackgroundColor:r56];
    r59 = [self tableView];
    r60 = [(id)r59 setDataSource:self];
    r61 = [self tableView];
    r62 = [(id)r61 setDelegate:self];
    r63 = [self tableView];
    r64 = [(id)r63 setEditing:1];
    r65 = [self tableView];
    r66 = [(id)r65 setAllowsSelectionDuringEditing:1];
    r67 = [self view];
    r68 = [self tableView];
    r69 = [(id)r67 addSubview:r68];
    return;
}

// [0x11617c..0x1161f0]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [super viewWillAppear:viewWillAppear];
    r2 = [self navigationController];
    r3 = [(id)r2 setNavigationBarHidden:1 animated:viewWillAppear];
    r4 = [self reloadStateFromConfig];
    r5 = [self tableView];
    r6 = [(id)r5 reloadData];
    return;
}

// [0x1161f0..0x116270]
- (void)reloadStateFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 messageFilterOrder];
    r3 = [(id)r2 mutableCopy];
    r4 = [self setFilterOrder:r3];
    r5 = [self groupStyleScope];
    r6 = [(id)r1 messageSectionOrderForStyle:r5];
    r7 = [(id)r6 mutableCopy];
    r8 = [self setSectionOrder:r7];
    return;
}

// [0x116270..0x1162dc]
- (void)notifyUpdated {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self reloadStateFromConfig];
    r2 = [self tableView];
    r3 = [(id)r2 reloadData];
    r4 = [self onDidChange];
    if (!r4) goto label_0x1162d4;
    r5 = [self onDidChange];
    (r5[0x10])(r5, _cmd);
    return;
    return;

label_0x1162d4: ;
    return;
}

// [0x1162dc..0x116374]
- (void)handleBack {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self navigationController];
    if (!r1) goto label_0x116368;
    r2 = [self navigationController];
    r3 = [(id)r2 viewControllers];
    r4 = [(id)r3 count];
    if (r4 < 2) goto label_0x116368;
    r5 = [self navigationController];
    r6 = [(id)r5 popViewControllerAnimated:1];
    return;
    [(id)r5 dismissViewControllerAnimated:1 completion:0];
    return;

label_0x116368: ;
    return;
}

// [0x116374..0x11645c]
- (void)handleCreateCustomGroup {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v29;
    r1 = [UIAlertController alertControllerWithTitle:@"新建消息分组" message:0 preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:__global_block_0x118138];
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    *(v29 - 0x28) = /* weak */ self;
    r5 = [UIAlertAction actionWithTitle:@"下一步：选择好友" style:0 handler:&local_0x8];
    r6 = [(id)r1 addAction:r5];
    r7 = [self presentViewController:r1 animated:1 completion:0];
    return;
    goto label_0x116450;
    r8 = __Unwind_Resume(r1, (v29 - 0x28), r1, 1);

label_0x116450: ;
    return;
}

// [0x11645c..0x11647c]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1;
    r1 = [self groupStyleScope];
    return ((r1 != 0) ? 1 : (1 + 1));
}

// [0x11647c..0x1164b4]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1;
    DYVal v9;
    r1 = [self groupStyleScope];
    return ((v9 == 0) ? @"顶部筛选胶囊（按住右侧手柄拖动排序 · 点按改名）" : @"消息列表分组（按住右侧手柄拖动排序 · 点按改名或管理好友）");
}

// [0x1164b4..0x116508]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4;
    DYVal v8;
    r1 = [self groupStyleScope];
    if (!v8) goto label_0x1164e4;
    r2 = [self sectionOrder];
    goto label_0x1164f4;

label_0x1164e4: ;
    r3 = [self filterOrder];
    r4 = [(id)r3 count];
    return r4;

label_0x1164f4: ;
    return (NSInteger)DYVal();
}

// [0x116508..0x1169e4]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v3, v8;
    r1 = [tableView dequeueReusableCellWithIdentifier:@"GroupMgrCell"];
    if (r1) goto label_0x116560;
    r2 = [[UITableViewCell alloc] initWithStyle:1 reuseIdentifier:@"GroupMgrCell"];

label_0x116560: ;
    r3 = [DAITheme cardBg];
    r4 = [(id)r2 setBackgroundColor:r3];
    r5 = [UIFont systemFontOfSize:r3 weight:v3];
    r6 = [(id)r2 textLabel];
    r7 = [(id)r6 setFont:r5];
    r8 = [DAITheme primaryText];
    r9 = [(id)r2 textLabel];
    r10 = [(id)r9 setTextColor:r8];
    r11 = [UIFont systemFontOfSize:r8 weight:v3];
    r12 = [(id)r2 detailTextLabel];
    r13 = [(id)r12 setFont:r11];
    r14 = [DAITheme secondaryText];
    r15 = [(id)r2 detailTextLabel];
    r16 = [(id)r15 setTextColor:r14];
    r17 = [TKKSConfig shared];
    r18 = [self groupStyleScope];
    if (r18) goto label_0x116670;
    r19 = [cellForRowAtIndexPath section];
    if (!r19) goto label_0x116860;

label_0x116670: ;
    r20 = [self sectionOrder];
    r21 = [cellForRowAtIndexPath row];
    r22 = [(id)r20 objectAtIndexedSubscript:r21];
    r23 = [(id)r17 messageSectionTitleForId:r22 style:r18];
    r24 = [(id)r2 textLabel];
    r25 = [(id)r24 setText:r23];
    r26 = [(id)r22 isEqualToString:@"special"];
    if (!r26) goto label_0x116724;
    r27 = [(id)r17 specialCareMemberIDsForStyle:r18];
    r28 = [(id)r27 count];
    if (r28 <= 0) goto label_0x11681c;
    r29 = [NSString stringWithFormat:@"已配置 · %ld人"];
    goto label_0x116838;
    r30 = [(id)r22 hasPrefix:@"custom_"];
    if (!r30) goto label_0x1167f8;
    r31 = [(id)r17 customMessageGroupsForStyle:r29];
    r32 = [(id)r31 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r32) goto label_0x1168e4;

label_0x11676c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x11677c;
    r33 = DY_SDK_CALL(objc_enumerationMutation, r31);

label_0x11677c: ;
    r34 = [v8[0] objectForKeyedSubscript:@"id"];
    r35 = [(id)r34 isEqualToString:r22];
    if (!(r35 & 1)) goto label_0x1167d4;
    r36 = [v8[0] objectForKeyedSubscript:@"members"];
    r37 = [NSArray class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r37, @"members");
    if ((r38 & 1)) goto label_0x1168bc;
    goto label_0x1167d8;
    if ((0 + 1) < r32) goto label_0x116770;
    r39 = [(id)r31 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r39) goto label_0x11676c;
    goto label_0x1168d8;

label_0x1167f8: ;
    r40 = [v8[0] detailTextLabel];
    r41 = [(id)r40 setText:@"点按改名"];
    goto label_0x1169b4;

label_0x11681c: ;
    if (r31) goto label_0x11682c;
    r42 = [(id)r36 specialCareEnabled];
    if (r42) goto label_0x1166fc;

label_0x11682c: ;

label_0x116838: ;
    r43 = [v8[0] detailTextLabel];
    r44 = [(id)r43 setText:@"未配置（点此选择）"];
    if (!0) goto label_0x1169bc;
    goto label_0x1169b8;

label_0x116860: ;
    r45 = [(id)r22 filterOrder];
    r46 = [(0 + 1) row];
    r47 = [(id)r45 objectAtIndexedSubscript:r46];
    r48 = [(id)r47 integerValue];
    if (r48 hi 3) goto label_0x11692c;
    r49 = [@[@"全部", @"未读", @"置顶", @"群聊"] objectAtIndexedSubscript:r48];
    goto label_0x116930;
    r50 = [v8[0] objectForKeyedSubscript:@"members"];
    r51 = [(id)r50 count];

label_0x1168d8: ;
    goto label_0x1168e8;

label_0x1168e4: ;
    r52 = [NSString stringWithFormat:@"自定义 · %ld人"];
    r53 = [v8[0] detailTextLabel];
    r54 = [(id)r53 setText:r52];
    goto label_0x1169bc;
    r55 = [(id)r17 messageFilterTitleForTab:r52];
    r56 = [v8[0] textLabel];
    r57 = [(id)r56 setText:r55];
    r58 = [(id)r55 isEqualToString:@""];
    if (!(r58 & 1)) goto label_0x116974;
    goto label_0x116994;
    r59 = [NSString stringWithFormat:@"原:%@"];

label_0x116994: ;
    r60 = [v8[0] detailTextLabel];
    r61 = [(id)r60 setText:r59];
    if ((r58 & 1)) goto label_0x1169bc;

label_0x1169b4: ;

label_0x1169b8: ;
    if ((*stack_chk_guard) != v8) goto label_0x1169e0;
    return v8[0];

label_0x1169e0: ;

label_0x1166fc: ;
label_0x116724: ;
label_0x116770: ;
label_0x1167d4: ;
label_0x1167d8: ;
label_0x1168bc: ;
label_0x1168e8: ;
label_0x11692c: ;
label_0x116930: ;
label_0x116974: ;
label_0x1169bc: ;
    return (id)DYVal();
}

// [0x1169e4..0x116a90]
- (NSInteger)tableView:(id)tableView editingStyleForRowAtIndexPath:(id)editingStyleForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self groupStyleScope];
    if (r1) goto label_0x116a14;
    r2 = [editingStyleForRowAtIndexPath section];
    if (r2 != 1) goto label_0x116a7c;
    r3 = [editingStyleForRowAtIndexPath row];
    r4 = [self sectionOrder];
    r5 = [(id)r4 count];
    if (r3 >= r5) goto label_0x116a7c;
    r6 = [self sectionOrder];
    r7 = [editingStyleForRowAtIndexPath row];
    r8 = [(id)r6 objectAtIndexedSubscript:r7];
    r9 = [(id)r8 hasPrefix:@"custom_"];
    if (!(r9 & 1)) goto label_0x116a7c;
    goto label_0x116a80;

label_0x116a7c: ;
    return 0;

label_0x116a14: ;
label_0x116a80: ;
    return (NSInteger)DYVal();
}

// [0x116a90..0x116a94]
- (BOOL)tableView:(id)tableView shouldIndentWhileEditingRowAtIndexPath:(id)shouldIndentWhileEditingRowAtIndexPath {
    return 0;
}

// [0x116a94..0x116a98]
- (BOOL)tableView:(id)tableView canMoveRowAtIndexPath:(id)canMoveRowAtIndexPath {
    return 1;
}

// [0x116a98..0x116ae4]
- (id)tableView:(id)tableView targetIndexPathForMoveFromRowAtIndexPath:(id)targetIndexPathForMoveFromRowAtIndexPath toProposedIndexPath:(id)toProposedIndexPath {
    DYVal r1, r2;
    r1 = [targetIndexPathForMoveFromRowAtIndexPath section];
    r2 = [toProposedIndexPath section];
    return ((r1 == r2) ? toProposedIndexPath : targetIndexPathForMoveFromRowAtIndexPath);
}

// [0x116ae4..0x116cc4]
- (void)tableView:(id)tableView moveRowAtIndexPath:(id)moveRowAtIndexPath toIndexPath:(id)toIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    r1 = [moveRowAtIndexPath section];
    r2 = [toIndexPath section];
    if (r1 != r2) goto label_0x116c18;
    r3 = [moveRowAtIndexPath row];
    r4 = [toIndexPath row];
    if (r3 == r4) goto label_0x116c18;
    r5 = [self groupStyleScope];
    if (r5) goto label_0x116b3c;
    r6 = [moveRowAtIndexPath section];
    if (!r6) goto label_0x116c28;

label_0x116b3c: ;
    r7 = [self sectionOrder];
    r8 = [moveRowAtIndexPath row];
    r9 = [(id)r7 objectAtIndexedSubscript:r8];
    r10 = [self sectionOrder];
    r11 = [moveRowAtIndexPath row];
    r12 = [(id)r10 removeObjectAtIndex:r11];
    r13 = [self sectionOrder];
    r14 = [toIndexPath row];
    r15 = [(id)r13 insertObject:r9 atIndex:r14];
    r16 = [TKKSConfig shared];
    r17 = [self sectionOrder];
    r18 = [self groupStyleScope];
    r19 = [(id)r16 setMessageSectionOrder:r17 forStyle:r18];
    r20 = [self onDidChange];
    if (!r20) goto label_0x116c18;
    r21 = [self onDidChange];
    (r21[0x10])(r21, r17, r18);
    return;
    return;

label_0x116c28: ;
    r22 = [(id)r21 filterOrder];
    r23 = [moveRowAtIndexPath row];
    r24 = [(id)r22 objectAtIndexedSubscript:r23];
    r25 = [(id)r21 filterOrder];
    r26 = [moveRowAtIndexPath row];
    r27 = [(id)r25 removeObjectAtIndex:r26];
    r28 = [(id)r21 filterOrder];
    r29 = [toIndexPath row];
    r30 = [(id)r28 insertObject:r24 atIndex:r29];
    r31 = [(id)r21 filterOrder];
    r32 = [TKKSConfig shared];
    r33 = [(id)r32 setMessageFilterOrder:r31];
    goto label_0x116bdc;

label_0x116bdc: ;
label_0x116c18: ;
    return;
}

// [0x116cc4..0x116d7c]
- (void)tableView:(id)tableView commitEditingStyle:(NSInteger)commitEditingStyle forRowAtIndexPath:(id)forRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w8;
    r1 = [self groupStyleScope];
    if (!r1) goto label_0x116cf0;
    goto label_0x116cfc;
    r2 = [forRowAtIndexPath section];

label_0x116cfc: ;
    if (commitEditingStyle != 1) goto label_0x116d70;
    if (!w8) goto label_0x116d70;
    r3 = [self sectionOrder];
    r4 = [forRowAtIndexPath row];
    r5 = [(id)r3 objectAtIndexedSubscript:r4];
    r6 = [(id)r5 hasPrefix:@"custom_"];
    if (!r6) goto label_0x116d6c;
    r7 = [TKKSConfig shared];
    r8 = [self groupStyleScope];
    r9 = [(id)r7 deleteCustomMessageGroupId:r5 style:r8];
    r10 = [self notifyUpdated];

label_0x116d70: ;
    return;

label_0x116cf0: ;
label_0x116d6c: ;
    return;
}

// [0x116d7c..0x116ee4]
- (void)promptRenameTitle:(id)promptRenameTitle current:(id)current placeholder:(id)placeholder onSave:(id /* block */)onSave {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x38, local_0x60, local_0x8;
    r1 = [UIAlertController alertControllerWithTitle:promptRenameTitle message:0 preferredStyle:1];
    r2 = [(id)r1 addTextFieldWithConfigurationHandler:&local_0x60];
    r3 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r4 = [(id)r1 addAction:r3];
    r5 = [UIAlertAction actionWithTitle:@"恢复默认" style:2 handler:&local_0x38];
    r6 = [(id)r1 addAction:r5];
    r7 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x8];
    r8 = [(id)r1 addAction:r7];
    r9 = [self presentViewController:r1 animated:1 completion:0];
    return;
}

// [0x116ee4..0x11770c]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x140, local_0x180, local_0x1b8, local_0x1e0, local_0x210, local_0x48, local_0x80, local_0xb8, local_0xf8;
    DYVal stack_chk_guard, v29, v8;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [TKKSConfig shared];
    *(v29 - 0x100) = /* weak */ self;
    r3 = [self groupStyleScope];
    if (r3) goto label_0x116f4c;
    r4 = [didSelectRowAtIndexPath section];
    if (!r4) goto label_0x1172d8;

label_0x116f4c: ;
    r5 = [self groupStyleScope];
    r6 = [self sectionOrder];
    r7 = [didSelectRowAtIndexPath row];
    r8 = [(id)r6 objectAtIndexedSubscript:r7];
    r9 = [(id)r2 messageSectionTitleForId:r8 style:r5];
    r10 = [(id)r8 isEqualToString:@"special"];
    if (!r10) goto label_0x117158;
    r11 = [NSMutableArray array];
    r12 = [DAIInsDialogAction actionWithTitle:@"选择特别关心好友" style:0 handler:&local_0x1e0];
    r13 = [(id)r11 addObject:r12];
    if (r5) goto label_0x1170ac;
    r14 = [(id)r2 specialCareEnabled];
    r15 = [DAIInsDialogAction actionWithTitle:((r14 != 0) ? @"关闭特别关心分组" : @"开启特别关心分组") style:1 handler:&local_0x1b8];
    r16 = [(id)r11 addObject:r15];
    r17 = [DAIInsDialogAction actionWithTitle:@"重命名分组" style:1 handler:&local_0x180];
    r18 = [(id)r11 addObject:r17];
    r19 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r20 = [(id)r11 addObject:r19];
    r21 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"star" title:r9 message:0 actions:r11];
    goto label_0x117618;
    r22 = [&local_0x180 hasPrefix:@"custom_"];
    if (!r22) goto label_0x117244;
    r23 = [(id)r2 customMessageGroupsForStyle:r5];
    r24 = [(id)r23 countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xf8) count:16];
    if (!r24) goto label_0x117424;

label_0x1171b4: ;

label_0x1171b8: ;
    if ((*v8) == (*&local_0x140)) goto label_0x1171c8;
    r25 = DY_SDK_CALL(objc_enumerationMutation, r23);

label_0x1171c8: ;
    r26 = [v8[0] objectForKeyedSubscript:@"id"];
    r27 = [(id)r26 isEqualToString:r8];
    if (!(r27 & 1)) goto label_0x117220;
    r28 = [v8[0] objectForKeyedSubscript:@"members"];
    r29 = [NSArray class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, r28, r29, @"members");
    if (!(r30 & 1)) goto label_0x117224;
    goto label_0x117408;
    if ((0 + 1) < r24) goto label_0x1171b8;
    r31 = [(id)r23 countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xf8) count:16];
    if (!r31) goto label_0x11742c;
    goto label_0x1171b4;
    r32 = [NSString stringWithFormat:@"重命名「%@」"];
    r33 = [self promptRenameTitle:r32 current:r9 placeholder:@"留空恢复默认名称" onSave:&local_0x48];
    goto label_0x117618;

label_0x1172d8: ;
    r34 = [(id)r32 filterOrder];
    r35 = [didSelectRowAtIndexPath row];
    r36 = [(id)r34 objectAtIndexedSubscript:r35];
    r37 = [(id)r36 integerValue];
    if (r37 hi 3) goto label_0x117338;
    r38 = [@[@"全部", @"未读", @"置顶", @"群聊"] objectAtIndexedSubscript:r37];

label_0x117338: ;
    r39 = [(id)r2 messageFilterTitleForTab:r37];
    r40 = [NSString stringWithFormat:@"自定义「%@」名称"];
    r41 = [(id)r39 isEqualToString:r38];
    r42 = [NSString stringWithFormat:@"留空默认显示 %@"];
    r43 = [self promptRenameTitle:r40 current:((r41 != 0) ? @"" : r39) placeholder:r42 onSave:&local_0x210];
    goto label_0x11761c;
    r44 = [(id)r40 objectForKeyedSubscript:@"members"];
    goto label_0x11742c;
    r45 = [NSMutableArray array];
    r46 = [DAIInsDialogAction actionWithTitle:@"管理分组好友" style:0 handler:&local_0xf8];
    r47 = [(id)r45 addObject:r46];
    r48 = [DAIInsDialogAction actionWithTitle:@"重命名分组" style:1 handler:&local_0xb8];
    r49 = [(id)r45 addObject:r48];
    r50 = [DAIInsDialogAction actionWithTitle:@"删除此分组" style:2 handler:&local_0x80];
    r51 = [(id)r45 addObject:r50];
    r52 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r53 = [(id)r45 addObject:r52];
    r54 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"folder" title:r39 message:0 actions:r45];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x117648;
    return;

label_0x117648: ;
    goto label_0x1176f8;
    goto label_0x1176fc;
    goto label_0x1176e4;
    goto label_0x1176f8;
    goto label_0x1176fc;
    goto label_0x1176f8;
    goto label_0x1176e4;
    goto label_0x1176ac;
    goto label_0x1176b4;
    goto label_0x1176fc;
    goto label_0x1176f8;
    goto label_0x1176f8;
    goto label_0x1176f8;
    goto label_0x1176f8;

label_0x1176ac: ;
    goto label_0x1176fc;
    goto label_0x1176e4;
    goto label_0x1176fc;
    goto label_0x1176f8;
    goto label_0x1176fc;
    goto label_0x1176f8;
    goto label_0x1176f8;
    goto label_0x1176f8;

label_0x1176f8: ;
    goto label_0x117708;
    r55 = __Unwind_Resume((v29 - 0x100));

label_0x1170ac: ;
label_0x117158: ;
label_0x117220: ;
label_0x117224: ;
label_0x117244: ;
label_0x117408: ;
label_0x117424: ;
label_0x11742c: ;
label_0x117618: ;
label_0x11761c: ;
label_0x1176b4: ;
label_0x1176e4: ;
label_0x1176fc: ;
label_0x117708: ;
    return;
}

// [0x11770c..0x117718]
- (NSInteger)groupStyleScope {
    return self->_groupStyleScope;
}

// [0x117718..0x117724]
- (void)setGroupStyleScope:(NSInteger)groupStyleScope {
    self->_groupStyleScope = groupStyleScope;
    return;
}

// [0x117724..0x117730]
- (id)filterOrder {
    return self->_filterOrder;
}

// [0x117730..0x11775c]
- (void)setFilterOrder:(id)filterOrder {
    self->_filterOrder = filterOrder;
    return;
}

// [0x11775c..0x117768]
- (id)sectionOrder {
    return self->_sectionOrder;
}

// [0x117768..0x117794]
- (void)setSectionOrder:(id)sectionOrder {
    self->_sectionOrder = sectionOrder;
    return;
}

// [0x117794..0x1177a0]
- (id)tableView {
    return self->_tableView;
}

// [0x1177a0..0x1177cc]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x1177cc..0x1177d8]
- (id /* block */)onDidChange {
    return self->_onDidChange;
}

// [0x1177d8..0x1177e4]
- (void)setOnDidChange:(id /* block */)onDidChange {
    self->_onDidChange = onDidChange;
    return;
}

// [0x1177e4..0x117814]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
