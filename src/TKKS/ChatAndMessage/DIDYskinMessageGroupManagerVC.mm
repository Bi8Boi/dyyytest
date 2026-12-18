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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setMessageFilterTitle:forTab:), arg1, arg0[0x28]);
    r3 = DYMsg(*(arg0 + 0x20), @selector(notifyUpdated));
    return *(arg0 + 0x20);
}

// [0x11785c..0x117988] // Refs: DIDYskinFriendSelectVC, NSMutableSet, TKKSConfig
DYVal hook_or_fn_0x11785c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0;
    r1 = DYMsg(objc_getClass("DIDYskinFriendSelectVC"), @selector(new));
    r2 = DYMsg(r1, @selector(setPageTitle:), @"选择特别关心好友");
    r3 = DYMsg(r1, @selector(setMutualPriorityMode:), 1);
    r4 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r5 = DYMsg(r4, @selector(specialCareMemberIDsForStyle:), arg0[0x28]);
    r6 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), r5);
    r7 = DYMsg(r1, @selector(setSelectedIDs:), r6);
    r8 = DYMsg(r1, @selector(setOnSave:), &local_0x0);
    r9 = DYMsg(*(arg0 + 0x20), @selector(navigationController));
    if (!r9) goto label_0x117960;
    r10 = DYMsg(*(arg0 + 0x20), @selector(navigationController));
    r11 = DYMsg(r10, @selector(pushViewController:animated:), r1, 1);
    goto label_0x117968;

label_0x117960: ;
    r12 = DYMsg(*(arg0 + 0x20), @selector(presentViewController:animated:completion:), r1, 1, 0);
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
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(specialCareEnabled));
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(setSpecialCareEnabled:), arg2);
    r5 = DYMsg(*(arg0 + 0x20), @selector(notifyUpdated));
    return *(arg0 + 0x20);
}

// [0x1179f0..0x117a78]
DYVal hook_or_fn_0x1179f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(*(arg0 + 0x28), @selector(promptRenameTitle:current:placeholder:onSave:), @"重命名特别关心", arg0[0x20], @"留空默认显示 特别关心", &local_0x0);
    return (&local_0x0 + 0x20);
    r2 = __Unwind_Resume((&local_0x0 + 0x20), (arg0 + 0x28), @"重命名特别关心", arg0[0x20]);
    return (DYVal)DYVal();
}

// [0x117a78..0x117ba4] // Refs: DIDYskinFriendSelectVC, NSMutableSet, NSString
DYVal hook_or_fn_0x117a78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("DIDYskinFriendSelectVC"), @selector(new));
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"选择「%@」好友");
    r3 = DYMsg(r1, @selector(setPageTitle:), r2);
    r4 = DYMsg(r1, @selector(setMutualPriorityMode:), 0);
    r5 = DYMsg(objc_getClass("NSMutableSet"), @selector(setWithArray:), arg0[0x28]);
    r6 = DYMsg(r1, @selector(setSelectedIDs:), r5);
    r7 = DYMsg(r1, @selector(setOnSave:), &local_0x8);
    r8 = DYMsg(*(arg0 + 0x38), @selector(navigationController));
    if (!r8) goto label_0x117b78;
    r9 = DYMsg(*(arg0 + 0x38), @selector(navigationController));
    r10 = DYMsg(r9, @selector(pushViewController:animated:), r1, 1);
    goto label_0x117b80;

label_0x117b78: ;
    r11 = DYMsg(*(arg0 + 0x38), @selector(presentViewController:animated:completion:), r1, 1, 0);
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
    r1 = DYMsg(*(arg0 + 0x30), @selector(promptRenameTitle:current:placeholder:onSave:), @"重命名自定义分组", v21, @"输入新分组名", &local_0x8);
    return v22;
    r2 = __Unwind_Resume(v22, (arg0 + 0x30), @"重命名自定义分组", v21);
    return (DYVal)DYVal();
}

// [0x117c34..0x117c78] // Refs: TKKSConfig
DYVal hook_or_fn_0x117c34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(deleteCustomMessageGroupId:style:), arg0[0x20], arg0[0x30]);
    r3 = DYMsg(*(arg0 + 0x28), @selector(notifyUpdated));
    return *(arg0 + 0x28);
}

// [0x117c78..0x117cc0] // Refs: TKKSConfig
DYVal hook_or_fn_0x117c78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(setMessageSectionTitle:forId:style:), arg1, arg0[0x20], arg0[0x30]);
    r3 = DYMsg(*(arg0 + 0x28), @selector(notifyUpdated));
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDYskinMessageGroupManagerVC")), @selector(viewDidLoad));
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(setBackgroundColor:), r2);
    r5 = DYMsg(self, @selector(reloadStateFromConfig));
    r6 = DYMsg(self, @selector(view));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    r9 = DYMsg(r8, @selector(setAutoresizingMask:), 2);
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r11 = DYMsg(r8, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r13 = DYMsg(r12, @selector(setFrame:), CGRectMake(12, 10, d2, d3));
    r14 = DYMsg(r12, @selector(setTitle:forState:), @"返回", 0);
    r15 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r16 = DYMsg(r12, @selector(setTitleColor:forState:), r15, 0);
    r17 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r15, 0);
    r18 = DYMsg(r12, @selector(titleLabel));
    r19 = DYMsg(r18, @selector(setFont:), r17);
    r20 = DYMsg(r12, @selector(addTarget:action:forControlEvents:), self, @selector(handleBack), 64);
    r21 = DYMsg(r8, @selector(addSubview:), r12);
    r22 = DYMsg(self, @selector(view));
    r23 = DYMsg(r22, @selector(bounds));
    r24 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(72, 10, (d2 + -168), d3));
    r25 = DYMsg(r24, @selector(setAutoresizingMask:), 2);
    r26 = DYMsg(r24, @selector(setText:), @"消息分组管理");
    r27 = DYMsg(r24, @selector(setTextAlignment:), 1);
    r28 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), 1, @selector(handleBack));
    r29 = DYMsg(r24, @selector(setFont:), r28);
    r30 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r31 = DYMsg(r24, @selector(setTextColor:), r30);
    r32 = DYMsg(r8, @selector(addSubview:), r24);
    r33 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r34 = DYMsg(self, @selector(view));
    r35 = DYMsg(r34, @selector(bounds));
    r36 = DYMsg(r33, @selector(setFrame:), CGRectMake(((d2 + -168) + -96), 10, 84, d3));
    r37 = DYMsg(r33, @selector(setAutoresizingMask:), 1);
    r38 = DYMsg(r33, @selector(setTitle:forState:), @"＋ 新建分组", 0);
    r39 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), @"＋ 新建分组", 0, 64, v5);
    r40 = DYMsg(r33, @selector(setTitleColor:forState:), r39, 0);
    r41 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r39, 0);
    r42 = DYMsg(r33, @selector(titleLabel));
    r43 = DYMsg(r42, @selector(setFont:), r41);
    r44 = DYMsg(r33, @selector(addTarget:action:forControlEvents:), self, @selector(handleCreateCustomGroup), 64);
    r45 = DYMsg(r8, @selector(addSubview:), r33);
    r46 = DYMsg(self, @selector(view));
    r47 = DYMsg(r46, @selector(addSubview:), r8);
    r48 = DYMsg(self, @selector(view));
    r49 = DYMsg(r48, @selector(bounds));
    r50 = DYMsg(self, @selector(view));
    r51 = DYMsg(r50, @selector(bounds));
    r52 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, @selector(handleCreateCustomGroup));
    r53 = DYMsg(self, @selector(setTableView:), r52);
    r54 = DYMsg(self, @selector(tableView));
    r55 = DYMsg(r54, @selector(setAutoresizingMask:), 18);
    r56 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r57 = DYMsg(self, @selector(tableView));
    r58 = DYMsg(r57, @selector(setBackgroundColor:), r56);
    r59 = DYMsg(self, @selector(tableView));
    r60 = DYMsg(r59, @selector(setDataSource:), self);
    r61 = DYMsg(self, @selector(tableView));
    r62 = DYMsg(r61, @selector(setDelegate:), self);
    r63 = DYMsg(self, @selector(tableView));
    r64 = DYMsg(r63, @selector(setEditing:), 1);
    r65 = DYMsg(self, @selector(tableView));
    r66 = DYMsg(r65, @selector(setAllowsSelectionDuringEditing:), 1);
    r67 = DYMsg(self, @selector(view));
    r68 = DYMsg(self, @selector(tableView));
    r69 = DYMsg(r67, @selector(addSubview:), r68);
    return;
}

// [0x11617c..0x1161f0]
- (void)viewWillAppear:(BOOL)viewWillAppear {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIDYskinMessageGroupManagerVC")), @selector(viewWillAppear:), viewWillAppear);
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(setNavigationBarHidden:animated:), 1, viewWillAppear);
    r4 = DYMsg(self, @selector(reloadStateFromConfig));
    r5 = DYMsg(self, @selector(tableView));
    r6 = DYMsg(r5, @selector(reloadData));
    return;
}

// [0x1161f0..0x116270]
- (void)reloadStateFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(r1, @selector(messageFilterOrder));
    r3 = DYMsg(r2, @selector(mutableCopy));
    r4 = DYMsg(self, @selector(setFilterOrder:), r3);
    r5 = DYMsg(self, @selector(groupStyleScope));
    r6 = DYMsg(r1, @selector(messageSectionOrderForStyle:), r5);
    r7 = DYMsg(r6, @selector(mutableCopy));
    r8 = DYMsg(self, @selector(setSectionOrder:), r7);
    return;
}

// [0x116270..0x1162dc]
- (void)notifyUpdated {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(reloadStateFromConfig));
    r2 = DYMsg(self, @selector(tableView));
    r3 = DYMsg(r2, @selector(reloadData));
    r4 = DYMsg(self, @selector(onDidChange));
    if (!r4) goto label_0x1162d4;
    r5 = DYMsg(self, @selector(onDidChange));
    (r5[0x10])(r5, _cmd);
    return;
    return;

label_0x1162d4: ;
    return;
}

// [0x1162dc..0x116374]
- (void)handleBack {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(navigationController));
    if (!r1) goto label_0x116368;
    r2 = DYMsg(self, @selector(navigationController));
    r3 = DYMsg(r2, @selector(viewControllers));
    r4 = DYMsg(r3, @selector(count));
    if (r4 < 2) goto label_0x116368;
    r5 = DYMsg(self, @selector(navigationController));
    r6 = DYMsg(r5, @selector(popViewControllerAnimated:), 1);
    return;
    DYMsg(r5, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;

label_0x116368: ;
    return;
}

// [0x116374..0x11645c]
- (void)handleCreateCustomGroup {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), @"新建消息分组", 0, 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), __global_block_0x118138);
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    *(v29 - 0x28) = /* weak */ self;
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"下一步：选择好友", 0, &local_0x8);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(self, @selector(presentViewController:animated:completion:), r1, 1, 0);
    return;
    goto label_0x116450;
    r8 = __Unwind_Resume(r1, (v29 - 0x28), r1, 1);

label_0x116450: ;
    return;
}

// [0x11645c..0x11647c]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    DYVal r1;
    r1 = DYMsg(self, @selector(groupStyleScope));
    return ((r1 != 0) ? 1 : (1 + 1));
}

// [0x11647c..0x1164b4]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1;
    DYVal v9;
    r1 = DYMsg(self, @selector(groupStyleScope));
    return ((v9 == 0) ? DYVal(@"顶部筛选胶囊（按住右侧手柄拖动排序 · 点按改名）" ) : DYVal(@"消息列表分组（按住右侧手柄拖动排序 · 点按改名或管理好友）"));
}

// [0x1164b4..0x116508]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2, r3, r4;
    DYVal v8;
    r1 = DYMsg(self, @selector(groupStyleScope));
    if (!v8) goto label_0x1164e4;
    r2 = DYMsg(self, @selector(sectionOrder));
    goto label_0x1164f4;

label_0x1164e4: ;
    r3 = DYMsg(self, @selector(filterOrder));
    r4 = DYMsg(r3, @selector(count));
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
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:), @"GroupMgrCell");
    if (r1) goto label_0x116560;
    r2 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 1, @"GroupMgrCell");

label_0x116560: ;
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r4 = DYMsg(r2, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r3, v3);
    r6 = DYMsg(r2, @selector(textLabel));
    r7 = DYMsg(r6, @selector(setFont:), r5);
    r8 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r9 = DYMsg(r2, @selector(textLabel));
    r10 = DYMsg(r9, @selector(setTextColor:), r8);
    r11 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r8, v3);
    r12 = DYMsg(r2, @selector(detailTextLabel));
    r13 = DYMsg(r12, @selector(setFont:), r11);
    r14 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r15 = DYMsg(r2, @selector(detailTextLabel));
    r16 = DYMsg(r15, @selector(setTextColor:), r14);
    r17 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r18 = DYMsg(self, @selector(groupStyleScope));
    if (r18) goto label_0x116670;
    r19 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r19) goto label_0x116860;

label_0x116670: ;
    r20 = DYMsg(self, @selector(sectionOrder));
    r21 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r22 = DYMsg(r20, @selector(objectAtIndexedSubscript:), r21);
    r23 = DYMsg(r17, @selector(messageSectionTitleForId:style:), r22, r18);
    r24 = DYMsg(r2, @selector(textLabel));
    r25 = DYMsg(r24, @selector(setText:), r23);
    r26 = DYMsg(r22, @selector(isEqualToString:), @"special");
    if (!r26) goto label_0x116724;
    r27 = DYMsg(r17, @selector(specialCareMemberIDsForStyle:), r18);
    r28 = DYMsg(r27, @selector(count));
    if (r28 <= 0) goto label_0x11681c;
    r29 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已配置 · %ld人");
    goto label_0x116838;
    r30 = DYMsg(r22, @selector(hasPrefix:), @"custom_");
    if (!r30) goto label_0x1167f8;
    r31 = DYMsg(r17, @selector(customMessageGroupsForStyle:), r29);
    r32 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r32) goto label_0x1168e4;

label_0x11676c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x11677c;
    r33 = DYCallSDK(objc_enumerationMutation, r31);

label_0x11677c: ;
    r34 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r35 = DYMsg(r34, @selector(isEqualToString:), r22);
    if (!(r35 & 1)) goto label_0x1167d4;
    r36 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r37 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r38 = DYCallSDK(objc_opt_isKindOfClass, r36, r37, @"members");
    if ((r38 & 1)) goto label_0x1168bc;
    goto label_0x1167d8;
    if ((0 + 1) < r32) goto label_0x116770;
    r39 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r39) goto label_0x11676c;
    goto label_0x1168d8;

label_0x1167f8: ;
    r40 = DYMsg(v8[0], @selector(detailTextLabel));
    r41 = DYMsg(r40, @selector(setText:), @"点按改名");
    goto label_0x1169b4;

label_0x11681c: ;
    if (r31) goto label_0x11682c;
    r42 = DYMsg(r36, @selector(specialCareEnabled));
    if (r42) goto label_0x1166fc;

label_0x11682c: ;

label_0x116838: ;
    r43 = DYMsg(v8[0], @selector(detailTextLabel));
    r44 = DYMsg(r43, @selector(setText:), @"未配置（点此选择）");
    if (!0) goto label_0x1169bc;
    goto label_0x1169b8;

label_0x116860: ;
    r45 = DYMsg(r22, @selector(filterOrder));
    r46 = DYMsg((0 + 1), @selector(row));
    r47 = DYMsg(r45, @selector(objectAtIndexedSubscript:), r46);
    r48 = DYMsg(r47, @selector(integerValue));
    if (r48 > 3) goto label_0x11692c;
    r49 = DYMsg(@[@"全部", @"未读", @"置顶", @"群聊"], @selector(objectAtIndexedSubscript:), r48);
    goto label_0x116930;
    r50 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r51 = DYMsg(r50, @selector(count));

label_0x1168d8: ;
    goto label_0x1168e8;

label_0x1168e4: ;
    r52 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"自定义 · %ld人");
    r53 = DYMsg(v8[0], @selector(detailTextLabel));
    r54 = DYMsg(r53, @selector(setText:), r52);
    goto label_0x1169bc;
    r55 = DYMsg(r17, @selector(messageFilterTitleForTab:), r52);
    r56 = DYMsg(v8[0], @selector(textLabel));
    r57 = DYMsg(r56, @selector(setText:), r55);
    r58 = DYMsg(r55, @selector(isEqualToString:), @"");
    if (!(r58 & 1)) goto label_0x116974;
    goto label_0x116994;
    r59 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"原:%@");

label_0x116994: ;
    r60 = DYMsg(v8[0], @selector(detailTextLabel));
    r61 = DYMsg(r60, @selector(setText:), r59);
    if ((r58 & 1)) goto label_0x1169bc;

label_0x1169b4: ;

label_0x1169b8: ;
    if (stack_chk_guard != v8) goto label_0x1169e0;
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
    r1 = DYMsg(self, @selector(groupStyleScope));
    if (r1) goto label_0x116a14;
    r2 = DYMsg(editingStyleForRowAtIndexPath, @selector(section));
    if (r2 != 1) goto label_0x116a7c;
    r3 = DYMsg(editingStyleForRowAtIndexPath, @selector(row));
    r4 = DYMsg(self, @selector(sectionOrder));
    r5 = DYMsg(r4, @selector(count));
    if (r3 >= r5) goto label_0x116a7c;
    r6 = DYMsg(self, @selector(sectionOrder));
    r7 = DYMsg(editingStyleForRowAtIndexPath, @selector(row));
    r8 = DYMsg(r6, @selector(objectAtIndexedSubscript:), r7);
    r9 = DYMsg(r8, @selector(hasPrefix:), @"custom_");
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
    r1 = DYMsg(targetIndexPathForMoveFromRowAtIndexPath, @selector(section));
    r2 = DYMsg(toProposedIndexPath, @selector(section));
    return ((r1 == r2) ? DYVal(toProposedIndexPath ) : DYVal(targetIndexPathForMoveFromRowAtIndexPath));
}

// [0x116ae4..0x116cc4]
- (void)tableView:(id)tableView moveRowAtIndexPath:(id)moveRowAtIndexPath toIndexPath:(id)toIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    r1 = DYMsg(moveRowAtIndexPath, @selector(section));
    r2 = DYMsg(toIndexPath, @selector(section));
    if (r1 != r2) goto label_0x116c18;
    r3 = DYMsg(moveRowAtIndexPath, @selector(row));
    r4 = DYMsg(toIndexPath, @selector(row));
    if (r3 == r4) goto label_0x116c18;
    r5 = DYMsg(self, @selector(groupStyleScope));
    if (r5) goto label_0x116b3c;
    r6 = DYMsg(moveRowAtIndexPath, @selector(section));
    if (!r6) goto label_0x116c28;

label_0x116b3c: ;
    r7 = DYMsg(self, @selector(sectionOrder));
    r8 = DYMsg(moveRowAtIndexPath, @selector(row));
    r9 = DYMsg(r7, @selector(objectAtIndexedSubscript:), r8);
    r10 = DYMsg(self, @selector(sectionOrder));
    r11 = DYMsg(moveRowAtIndexPath, @selector(row));
    r12 = DYMsg(r10, @selector(removeObjectAtIndex:), r11);
    r13 = DYMsg(self, @selector(sectionOrder));
    r14 = DYMsg(toIndexPath, @selector(row));
    r15 = DYMsg(r13, @selector(insertObject:atIndex:), r9, r14);
    r16 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r17 = DYMsg(self, @selector(sectionOrder));
    r18 = DYMsg(self, @selector(groupStyleScope));
    r19 = DYMsg(r16, @selector(setMessageSectionOrder:forStyle:), r17, r18);
    r20 = DYMsg(self, @selector(onDidChange));
    if (!r20) goto label_0x116c18;
    r21 = DYMsg(self, @selector(onDidChange));
    (r21[0x10])(r21, r17, r18);
    return;
    return;

label_0x116c28: ;
    r22 = DYMsg(r21, @selector(filterOrder));
    r23 = DYMsg(moveRowAtIndexPath, @selector(row));
    r24 = DYMsg(r22, @selector(objectAtIndexedSubscript:), r23);
    r25 = DYMsg(r21, @selector(filterOrder));
    r26 = DYMsg(moveRowAtIndexPath, @selector(row));
    r27 = DYMsg(r25, @selector(removeObjectAtIndex:), r26);
    r28 = DYMsg(r21, @selector(filterOrder));
    r29 = DYMsg(toIndexPath, @selector(row));
    r30 = DYMsg(r28, @selector(insertObject:atIndex:), r24, r29);
    r31 = DYMsg(r21, @selector(filterOrder));
    r32 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r33 = DYMsg(r32, @selector(setMessageFilterOrder:), r31);
    goto label_0x116bdc;

label_0x116bdc: ;
label_0x116c18: ;
    return;
}

// [0x116cc4..0x116d7c]
- (void)tableView:(id)tableView commitEditingStyle:(NSInteger)commitEditingStyle forRowAtIndexPath:(id)forRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal w8;
    r1 = DYMsg(self, @selector(groupStyleScope));
    if (!r1) goto label_0x116cf0;
    goto label_0x116cfc;
    r2 = DYMsg(forRowAtIndexPath, @selector(section));

label_0x116cfc: ;
    if (commitEditingStyle != 1) goto label_0x116d70;
    if (!w8) goto label_0x116d70;
    r3 = DYMsg(self, @selector(sectionOrder));
    r4 = DYMsg(forRowAtIndexPath, @selector(row));
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), r4);
    r6 = DYMsg(r5, @selector(hasPrefix:), @"custom_");
    if (!r6) goto label_0x116d6c;
    r7 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r8 = DYMsg(self, @selector(groupStyleScope));
    r9 = DYMsg(r7, @selector(deleteCustomMessageGroupId:style:), r5, r8);
    r10 = DYMsg(self, @selector(notifyUpdated));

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
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), promptRenameTitle, 0, 1);
    r2 = DYMsg(r1, @selector(addTextFieldWithConfigurationHandler:), &local_0x60);
    r3 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r4 = DYMsg(r1, @selector(addAction:), r3);
    r5 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"恢复默认", 2, &local_0x38);
    r6 = DYMsg(r1, @selector(addAction:), r5);
    r7 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x8);
    r8 = DYMsg(r1, @selector(addAction:), r7);
    r9 = DYMsg(self, @selector(presentViewController:animated:completion:), r1, 1, 0);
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
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    *(v29 - 0x100) = /* weak */ self;
    r3 = DYMsg(self, @selector(groupStyleScope));
    if (r3) goto label_0x116f4c;
    r4 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (!r4) goto label_0x1172d8;

label_0x116f4c: ;
    r5 = DYMsg(self, @selector(groupStyleScope));
    r6 = DYMsg(self, @selector(sectionOrder));
    r7 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r8 = DYMsg(r6, @selector(objectAtIndexedSubscript:), r7);
    r9 = DYMsg(r2, @selector(messageSectionTitleForId:style:), r8, r5);
    r10 = DYMsg(r8, @selector(isEqualToString:), @"special");
    if (!r10) goto label_0x117158;
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r12 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"选择特别关心好友", 0, &local_0x1e0);
    r13 = DYMsg(r11, @selector(addObject:), r12);
    if (r5) goto label_0x1170ac;
    r14 = DYMsg(r2, @selector(specialCareEnabled));
    r15 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), ((r14 != 0) ? DYVal(@"关闭特别关心分组" ) : DYVal(@"开启特别关心分组")), 1, &local_0x1b8);
    r16 = DYMsg(r11, @selector(addObject:), r15);
    r17 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"重命名分组", 1, &local_0x180);
    r18 = DYMsg(r11, @selector(addObject:), r17);
    r19 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r20 = DYMsg(r11, @selector(addObject:), r19);
    r21 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"star", r9, 0, r11);
    goto label_0x117618;
    r22 = DYMsg(&local_0x180, @selector(hasPrefix:), @"custom_");
    if (!r22) goto label_0x117244;
    r23 = DYMsg(r2, @selector(customMessageGroupsForStyle:), r5);
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xf8), 16);
    if (!r24) goto label_0x117424;

label_0x1171b4: ;

label_0x1171b8: ;
    if ((*DYVal(v8)) == (*&local_0x140)) goto label_0x1171c8;
    r25 = DYCallSDK(objc_enumerationMutation, r23);

label_0x1171c8: ;
    r26 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"id");
    r27 = DYMsg(r26, @selector(isEqualToString:), r8);
    if (!(r27 & 1)) goto label_0x117220;
    r28 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"members");
    r29 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r28, r29, @"members");
    if (!(r30 & 1)) goto label_0x117224;
    goto label_0x117408;
    if ((0 + 1) < r24) goto label_0x1171b8;
    r31 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xf8), 16);
    if (!r31) goto label_0x11742c;
    goto label_0x1171b4;
    r32 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"重命名「%@」");
    r33 = DYMsg(self, @selector(promptRenameTitle:current:placeholder:onSave:), r32, r9, @"留空恢复默认名称", &local_0x48);
    goto label_0x117618;

label_0x1172d8: ;
    r34 = DYMsg(r32, @selector(filterOrder));
    r35 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r36 = DYMsg(r34, @selector(objectAtIndexedSubscript:), r35);
    r37 = DYMsg(r36, @selector(integerValue));
    if (r37 > 3) goto label_0x117338;
    r38 = DYMsg(@[@"全部", @"未读", @"置顶", @"群聊"], @selector(objectAtIndexedSubscript:), r37);

label_0x117338: ;
    r39 = DYMsg(r2, @selector(messageFilterTitleForTab:), r37);
    r40 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"自定义「%@」名称");
    r41 = DYMsg(r39, @selector(isEqualToString:), r38);
    r42 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"留空默认显示 %@");
    r43 = DYMsg(self, @selector(promptRenameTitle:current:placeholder:onSave:), r40, ((r41 != 0) ? DYVal(@"" ) : DYVal(r39)), r42, &local_0x210);
    goto label_0x11761c;
    r44 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"members");
    goto label_0x11742c;
    r45 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r46 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"管理分组好友", 0, &local_0xf8);
    r47 = DYMsg(r45, @selector(addObject:), r46);
    r48 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"重命名分组", 1, &local_0xb8);
    r49 = DYMsg(r45, @selector(addObject:), r48);
    r50 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"删除此分组", 2, &local_0x80);
    r51 = DYMsg(r45, @selector(addObject:), r50);
    r52 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r53 = DYMsg(r45, @selector(addObject:), r52);
    r54 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"folder", r39, 0, r45);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x117648;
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


@end
