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
    r1 = DYMsg(*(arg0 + 0x28), @selector(beginBatch:), arg0[0x20]);
    return *(arg0 + 0x28);
}

// [0x23c5e4..0x23c73c] // Refs: NSMutableArray, UIPasteboard
DYVal hook_or_fn_0x23c5e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r2 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x23c6d8;

label_0x23c624: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x23c634;
    r3 = DYCallSDK(objc_enumerationMutation, arg0[0x20]);
    r4 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"mode");
    r5 = DYMsg(r4, @selector(integerValue));
    r6 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"input");
    if (r5 != 1) goto label_0x23c69c;
    r7 = DYMsg(@"UID:", @selector(stringByAppendingString:), r6);
    goto label_0x23c6a0;

label_0x23c69c: ;

label_0x23c6a0: ;
    r8 = DYMsg(r1, @selector(addObject:), r7);
    if (r5 != 1) goto label_0x23c6bc;

label_0x23c6bc: ;
    if ((0 + 1) < r2) goto label_0x23c628;
    r9 = DYMsg(arg0[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r9) goto label_0x23c624;
    r10 = DYMsg(r1, @selector(componentsJoinedByString:), @"\n");
    r11 = DYMsg(objc_getClass("UIPasteboard"), @selector(generalPasteboard));
    r12 = DYMsg(r11, @selector(setString:), r10);
    r13 = hook_or_fn_0x192874(@"未添加项已复制", r10, &local_0x50);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x23c738;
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
    return DYMsg(v8, @selector(nextBatch:), arg2);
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
    r1 = DYMsg(*(arg0 + 0x28), @selector(generation));
    if (arg0[0x30] != r1) goto label_0x23cbec;
    r2 = DYMsg(*(arg0 + 0x28), @selector(index));
    if (r2 != arg0[0x38]) goto label_0x23cbec;
    r3 = DYMsg(*(arg0 + 0x28), @selector(current));
    if (!r3) goto label_0x23cbec;
    r4 = DYMsg(*(arg0 + 0x28), @selector(busyKind));
    r5 = DYMsg(r4, @selector(isEqual:), @"batch");
    if (!r5) goto label_0x23cbec;
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, arg1, r6, @"batch", v30);
    if (arg2) goto label_0x23c994;
    if (!(r7 & 1)) goto label_0x23c994;
    r8 = DYMsg(arg1, @selector(mutableCopy));
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"uid");
    r10 = DYMsg(@"uid:", @selector(stringByAppendingString:), ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)));
    r11 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), r10, @"id");
    r12 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"avatar");
    if (r12) goto label_0x23c874;
    r13 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"avatarURL");

label_0x23c874: ;
    r14 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), v2, @"avatarURL");
    if (r12) goto label_0x23c888;
    r15 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"roomID");
    r16 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), ((r15 == 0) ? DYVal(@"0" ) : DYVal(r15)), @"roomID");
    r17 = DYMsg(r8, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"enabled");
    r18 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 1);
    r19 = hook_or_fn_0x236a18(r18, &local_0x48, &local_0x50, 1);
    r20 = DYMsg(r19, @selector(count));
    if (r20) goto label_0x23c934;
    if (0) goto label_0x23c934;
    r21 = hook_or_fn_0x246dd8(404, @"主播资料不完整", &local_0x50, 1);
    r22 = DYMsg(r19, @selector(count));
    if (!r22) goto label_0x23c9b8;
    if (r21) goto label_0x23c9b8;
    r23 = DYMsg(r19, @selector(firstObject));
    r24 = DYMsg(r23, @selector(mutableCopy));
    r25 = DYMsg(*(arg0 + 0x28), @selector(draft));
    r26 = hook_or_fn_0x2436cc(r25, r24, &local_0x50, 1);
    if (!r26) goto label_0x23c9c0;
    r27 = DYMsg(*(arg0 + 0x28), @selector(duplicates));
    r28 = DYMsg(*(arg0 + 0x28), @selector(setDuplicates:), (r27 + 1));
    goto label_0x23ca14;

label_0x23c994: ;
    if (r21) goto label_0x23ca20;
    r29 = hook_or_fn_0x246dd8(404, @"未找到有效资料");
    goto label_0x23ca1c;

label_0x23c9b8: ;
    goto label_0x23ca14;

label_0x23c9c0: ;
    r30 = DYMsg(v0, @selector(draft));
    r31 = DYMsg(r30, @selector(addObject:), r25);
    r32 = DYMsg(*(arg0 + 0x28), @selector(added));
    r33 = DYMsg(*(arg0 + 0x28), @selector(setAdded:), (r32 + 1));
    r34 = DYMsg(*(arg0 + 0x28), @selector(setDirty:), 1);
    r35 = DYMsg(*(arg0 + 0x28), @selector(account));
    r36 = hook_or_fn_0x2381d4(r25, r35, r25, 0);

label_0x23ca1c: ;
    if (!r29) goto label_0x23cab4;
    r37 = DYMsg(*(arg0 + 0x28), @selector(failed));
    r38 = DYMsg(*(arg0 + 0x28), @selector(setFailed:), (r37 + 1));
    r39 = DYMsg(*(arg0 + 0x28), @selector(failedItems));
    r40 = DYMsg(r39, @selector(addObject:), arg0[0x20]);
    r41 = DYMsg(*(arg0 + 0x28), @selector(failures));
    r42 = DYMsg(*(arg0 + 0x28), @selector(index));
    r43 = DYMsg(r29, @selector(localizedDescription));
    r44 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"第 %lu 行：%@");
    r45 = DYMsg(r41, @selector(addObject:), r44);
    r46 = DYMsg(*(arg0 + 0x28), @selector(index));
    r47 = DYMsg(*(arg0 + 0x28), @selector(setIndex:), (r46 + 1));
    r48 = hook_or_fn_0x30da50(r29, (r46 + 1));
    if (!r48) goto label_0x23cba0;
    r49 = DYMsg(*(arg0 + 0x28), @selector(index));
    r50 = DYMsg(*(arg0 + 0x28), @selector(queue));
    r51 = DYMsg(r50, @selector(count));
    if (r49 >= r51) goto label_0x23cba0;
    r52 = DYMsg(*(arg0 + 0x28), @selector(failed));
    r53 = DYMsg(*(arg0 + 0x28), @selector(setFailed:), (r52 + 1));
    r54 = DYMsg(*(arg0 + 0x28), @selector(failedItems));
    r55 = DYMsg(*(arg0 + 0x28), @selector(queue));
    r56 = DYMsg(*(arg0 + 0x28), @selector(index));
    r57 = DYMsg(r55, @selector(objectAtIndexedSubscript:), r56);
    r58 = DYMsg(r54, @selector(addObject:), r57);
    r59 = DYMsg(*(arg0 + 0x28), @selector(failures));
    r60 = DYMsg(*(arg0 + 0x28), @selector(index));
    r61 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"第 %lu 行：查询已暂停");
    r62 = DYMsg(r59, @selector(addObject:), r61);
    r63 = DYMsg(*(arg0 + 0x28), @selector(index));
    r64 = DYMsg(*(arg0 + 0x28), @selector(setIndex:), (r63 + 1));
    goto label_0x23cad4;

label_0x23cba0: ;
    r65 = DYMsg(*(arg0 + 0x28), @selector(batchProgress));
    r66 = DYCallSDK(dispatch_time, 0, 0x35a4e900);
    r67 = DYCallSDK(dispatch_after, r66, dispatch_main_q, &local_0x18);
    if (stack_chk_guard != stack_chk_guard) goto label_0x23cc0c;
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
    r1 = DYMsg(objc_getClass("DAITheme"), @selector(makeTopBarPillButtonWithTitle:target:action:), @"保存", self, @selector(save));
    r2 = DYMsg(self, @selector(setSaveBtn:), r1);
    r3 = DYMsg(self, @selector(saveBtn));
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x0, 1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x239b6c;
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
    r1 = DYMsg(self, @selector(setTitle:), @"主播库");
    r2 = hook_or_fn_0x191df0(r1, v30, @"主播库");
    r3 = DYMsg(self, @selector(setAccount:), ((r2 == 0) ? DYVal(@"" ) : DYVal(r2)));
    r4 = hook_or_fn_0x211e74(r2, v30, ((r2 == 0) ? DYVal(@"" ) : DYVal(r2)));
    r5 = DYMsg(self, @selector(setAccountGeneration:), r4);
    r6 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r7 = DYMsg(r6, @selector(UUIDString));
    r8 = DYMsg(@"fans-library-", @selector(stringByAppendingString:), r7);
    r9 = DYMsg(self, @selector(setNetworkOwner:), r8);
    r10 = DYMsg(objc_getClass("DY778FansService"), @selector(new));
    r11 = DYMsg(self, @selector(setService:), r10);
    r12 = DYMsg(self, @selector(account));
    r13 = hook_or_fn_0x237c00(r12, v30, r10);
    r14 = DYMsg(r13, @selector(mutableCopy));
    r15 = DYMsg(self, @selector(setDraft:), r14);
    r16 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansLibraryEditor")), @selector(viewDidLoad));
    r17 = DYMsg(self, @selector(tableView));
    r18 = DYMsg(r17, @selector(setRowHeight:), r14);
    r19 = DYMsg(self, @selector(tableView));
    r20 = DYMsg(r19, @selector(setEstimatedRowHeight:), r14);
    r21 = DYMsg(self, @selector(tableView));
    r22 = DYMsg(r21, @selector(setKeyboardDismissMode:), 1);
    r23 = DYMsg(self, @selector(tableView));
    r24 = DYMsg(r23, @selector(setSeparatorInset:), 1);
    r25 = DYMsg(self, @selector(tableView));
    r26 = DYMsg(objc_getClass("DY778FansRowCell"), @selector(class));
    r27 = DYMsg(r25, @selector(registerClass:forCellReuseIdentifier:), r26, @"anchor");
    r28 = DYMsg(self, @selector(view));
    r29 = DYMsg(r28, @selector(bounds));
    r30 = DYCallSDK(CGRectGetWidth, r29, @selector(viewDidLoad), r26, @"anchor");
    r31 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 0.0, 52));
    r32 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    r33 = DYMsg(r32, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r34 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r35 = DYMsg(r32, @selector(setBackgroundColor:), r34);
    r36 = DYMsg(r32, @selector(layer));
    r37 = DYMsg(r36, @selector(setCornerRadius:), 18);
    r38 = DYMsg(r32, @selector(layer));
    r39 = DYMsg(r38, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r40 = DYMsg(r32, @selector(layer));
    r41 = DYMsg(r40, @selector(setBorderWidth:), 0.5);
    r42 = DYMsg(objc_getClass("DAITheme"), @selector(separatorColor));
    r43 = DYMsg(r42, @selector(CGColor));
    r44 = DYMsg(r32, @selector(layer));
    r45 = DYMsg(r44, @selector(setBorderColor:), r43);
    r46 = DYMsg(r31, @selector(addSubview:), r32);
    r47 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    r48 = DYMsg(r47, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r49 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 5, @"anchor");
    r50 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"magnifyingglass", r49);
    r51 = DYMsg(r47, @selector(setImage:), r50);
    r52 = DYMsg(objc_getClass("DAITheme"), @selector(secondaryText));
    r53 = DYMsg(r47, @selector(setTintColor:), r52);
    r54 = DYMsg(r32, @selector(addSubview:), r47);
    r55 = DYMsg(DYMsg(objc_getClass("UITextField"), @selector(alloc)), @selector(init));
    r56 = DYMsg(self, @selector(setSearchField:), r55);
    r57 = DYMsg(self, @selector(searchField));
    r58 = DYMsg(r57, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r59 = DYMsg(self, @selector(searchField));
    r60 = DYMsg(r59, @selector(setPlaceholder:), @"搜索昵称、抖音号或 UID");
    r61 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"搜索昵称、抖音号或 UID", r49);
    r62 = DYMsg(self, @selector(searchField));
    r63 = DYMsg(r62, @selector(setFont:), r61);
    r64 = DYMsg(objc_getClass("DAITheme"), @selector(primaryText));
    r65 = DYMsg(self, @selector(searchField));
    r66 = DYMsg(r65, @selector(setTextColor:), r64);
    r67 = DYMsg(self, @selector(searchField));
    r68 = DYMsg(r67, @selector(setClearButtonMode:), 1);
    r69 = DYMsg(self, @selector(searchField));
    r70 = DYMsg(r69, @selector(setReturnKeyType:), 6);
    r71 = DYMsg(self, @selector(searchField));
    r72 = DYMsg(r71, @selector(setDelegate:), self);
    r73 = DYMsg(self, @selector(searchField));
    r74 = DYMsg(r73, @selector(addTarget:action:forControlEvents:), self, @selector(searchChanged), 0x20000);
    r75 = DYMsg(self, @selector(searchField));
    r76 = DYMsg(r32, @selector(addSubview:), r75);
    r77 = DYMsg(r32, @selector(leadingAnchor));
    r78 = DYMsg(r31, @selector(leadingAnchor));
    r79 = DYMsg(r77, @selector(constraintEqualToAnchor:constant:), r78, @selector(searchChanged));
    r80 = DYMsg(r32, @selector(trailingAnchor));
    r81 = DYMsg(r31, @selector(trailingAnchor));
    r82 = DYMsg(r80, @selector(constraintEqualToAnchor:constant:), r81, @selector(searchChanged));
    r83 = DYMsg(r32, @selector(topAnchor));
    r84 = DYMsg(r31, @selector(topAnchor));
    r85 = DYMsg(r83, @selector(constraintEqualToAnchor:constant:), r84, @selector(searchChanged));
    r86 = DYMsg(r32, @selector(heightAnchor));
    r87 = DYMsg(r86, @selector(constraintEqualToConstant:), r84);
    r88 = DYMsg(r47, @selector(leadingAnchor));
    r89 = DYMsg(r32, @selector(leadingAnchor));
    r90 = DYMsg(r88, @selector(constraintEqualToAnchor:constant:), r89, @selector(searchChanged));
    r91 = DYMsg(r47, @selector(centerYAnchor));
    r92 = DYMsg(r32, @selector(centerYAnchor));
    r93 = DYMsg(r91, @selector(constraintEqualToAnchor:), r92);
    r94 = DYMsg(r47, @selector(widthAnchor));
    r95 = DYMsg(r94, @selector(constraintEqualToConstant:), r92);
    r96 = DYMsg(r47, @selector(heightAnchor));
    r97 = DYMsg(r96, @selector(constraintEqualToConstant:), r92);
    r98 = DYMsg(self, @selector(searchField));
    r99 = DYMsg(r98, @selector(leadingAnchor));
    r100 = DYMsg(r47, @selector(trailingAnchor));
    r101 = DYMsg(r99, @selector(constraintEqualToAnchor:constant:), r100, @selector(searchChanged));
    r102 = DYMsg(self, @selector(searchField));
    r103 = DYMsg(r102, @selector(trailingAnchor));
    r104 = DYMsg(r32, @selector(trailingAnchor));
    r105 = DYMsg(r103, @selector(constraintEqualToAnchor:constant:), r104, @selector(searchChanged));
    r106 = DYMsg(self, @selector(searchField));
    r107 = DYMsg(r106, @selector(topAnchor));
    r108 = DYMsg(r32, @selector(topAnchor));
    r109 = DYMsg(r107, @selector(constraintEqualToAnchor:), r108);
    r110 = DYMsg(self, @selector(searchField));
    r111 = DYMsg(r110, @selector(bottomAnchor));
    r112 = DYMsg(r32, @selector(bottomAnchor));
    r113 = DYMsg(r111, @selector(constraintEqualToAnchor:), r112);
    r114 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xd0), 12);
    r115 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r114);
    r116 = DYMsg(self, @selector(tableView));
    r117 = DYMsg(r116, @selector(setTableHeaderView:), r114);
    r118 = DYMsg(self, @selector(setStatus:), 0);
    r119 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r120 = DYMsg(r119, @selector(addObserver:selector:name:object:), self, @selector(accountChanged), @"DY778.AccountScopeChanged", 0);
    r121 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r122 = DYMsg(r121, @selector(addObserver:selector:name:object:), self, @selector(pause), DYVal(UIApplicationWillResignActiveNotification), 0);
    r123 = DYMsg(self, @selector(rebuild));
    if (stack_chk_guard != UIApplicationWillResignActiveNotification) goto label_0x23a468;
    return;

label_0x23a468: ;
    return;
}

// [0x23a46c..0x23a504]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(service));
    r2 = DYMsg(r1, @selector(cancel));
    r3 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r4 = DYMsg(self, @selector(networkOwner));
    r5 = DYMsg(r3, @selector(cancelOwner:), r4);
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(r6, @selector(removeObserver:), self);
    r8 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansLibraryEditor")), @selector(dealloc));
    return;
}

// [0x23a504..0x23a51c]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = DYMsg(textFieldShouldReturn, @selector(resignFirstResponder));
    return 1;
}

// [0x23a51c..0x23a520]
- (void)searchChanged {
    DYMsg(self, @selector(rebuild));
    return;
}

// [0x23a520..0x23a5b0]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(invalidated));
    if (!(r1 & 1)) goto label_0x23a544;
    goto label_0x23a5a4;

label_0x23a544: ;
    r2 = DYMsg(0, @selector(account));
    r3 = hook_or_fn_0x191df0(r2);
    r4 = DYMsg(r2, @selector(isEqual:), ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
    if (!r4) goto label_0x23a598;
    r5 = DYMsg(0, @selector(accountGeneration));
    r6 = hook_or_fn_0x211e74(r5, ((r3 == 0) ? DYVal(@"" ) : DYVal(r3)));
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
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x23a5cc;
    return;
    r2 = DYMsg(self, @selector(setInvalidated:), 1);
    r3 = DYMsg(self, @selector(stop));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r5 = DYMsg(self, @selector(setDraft:), r4);
    r6 = DYMsg(self, @selector(setStatus:), @"账号已变化，请返回重开");
    r7 = DYMsg(self, @selector(saveBtn));
    r8 = DYMsg(r7, @selector(setEnabled:), 0);
    DYMsg(self, @selector(rebuild));
    return;

label_0x23a5cc: ;
    return;
}

// [0x23a620..0x23a694]
- (void)viewDidAppear:(BOOL)viewDidAppear {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansLibraryEditor")), @selector(viewDidAppear:), viewDidAppear);
    r2 = DYMsg(self, @selector(appeared));
    if ((r2 & 1)) goto label_0x23a68c;
    r3 = DYMsg(self, @selector(setAppeared:), 1);
    r4 = DYMsg(self, @selector(current));
    if (!r4) goto label_0x23a68c;
    r5 = DYMsg(self, @selector(account));
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x23a68c;
    r7 = DYMsg(self, @selector(refreshProfiles));

label_0x23a68c: ;
    return;
}

// [0x23a694..0x23a6f0]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansLibraryEditor")), @selector(viewDidDisappear:), viewDidDisappear);
    r2 = DYMsg(self, @selector(isMovingFromParentViewController));
    if ((r2 & 1)) goto label_0x23a6e4;
    r3 = DYMsg(self, @selector(navigationController));
    r4 = DYMsg(r3, @selector(isBeingDismissed));
    if (!r4) goto label_0x23a6e8;
    r5 = DYMsg(self, @selector(stop));

label_0x23a6e8: ;
    return;

label_0x23a6e4: ;
    return;
}

// [0x23a6f0..0x23a7b0]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(self, @selector(generation));
    r2 = DYMsg(self, @selector(setGeneration:), (r1 + 1));
    r3 = DYMsg(self, @selector(service));
    r4 = DYMsg(r3, @selector(cancel));
    r5 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r6 = DYMsg(self, @selector(networkOwner));
    r7 = DYMsg(r5, @selector(cancelOwner:), r6);
    r8 = DYMsg(self, @selector(progressToken));
    if (!r8) goto label_0x23a78c;
    r9 = DYMsg(self, @selector(progressToken));
    r10 = hook_or_fn_0x192e34(@"fans-library", r9, r6);
    r11 = DYMsg(self, @selector(setProgressToken:), 0);
    r12 = DYMsg(self, @selector(setBusyKind:), 0);
    DYMsg(self, @selector(setQueue:), 0);
    return;

label_0x23a78c: ;
    return;
}

// [0x23a7b0..0x23a86c]
- (void)pause {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(self, @selector(busyKind));
    if (!r1) goto label_0x23a834;
    r2 = DYMsg(self, @selector(busyKind));
    r3 = DYMsg(r2, @selector(isEqual:), @"batch");
    r4 = DYMsg(self, @selector(stop));
    if (!r3) goto label_0x23a83c;
    r5 = DYMsg(self, @selector(added));
    r6 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已暂停 · 新增 %lu 位");
    goto label_0x23a844;

label_0x23a834: ;
    return;

label_0x23a83c: ;
    r7 = DYMsg(self, @selector(setStatus:), @"已暂停更新");
    if (!r3) goto label_0x23a854;

label_0x23a854: ;
    DYMsg(self, @selector(rebuild));
    return;

label_0x23a844: ;
    return;
}

// [0x23a86c..0x23a908]
- (void)rebuild {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(draft));
    r2 = DYMsg(self, @selector(searchField));
    r3 = DYMsg(r2, @selector(text));
    r4 = hook_or_fn_0x24326c(r1, r3);
    r5 = DYMsg(self, @selector(setVisible:), r4);
    r6 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    return;
}

// [0x23a908..0x23a94c]
- (void)updateStatus {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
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
    r1 = DYMsg(self, @selector(visible));
    r2 = DYMsg(r1, @selector(count));
    return ((r2 > 1) ? r2 : (0 + 1));
    return 2;

label_0x23a980: ;
    return (NSInteger)DYVal();
}

// [0x23a984..0x23a9e8]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal r1, r2, r3;
    if (!titleForHeaderInSection) goto label_0x23a9d4;
    r1 = DYMsg(self, @selector(draft));
    r2 = DYMsg(r1, @selector(count));
    r3 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"主播列表 · %lu 位");
    goto label_0x23a9dc;

label_0x23a9d4: ;

label_0x23a9dc: ;
    return @"操作";
}

// [0x23a9e8..0x23ac1c]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r1) goto label_0x23aaa8;
    r2 = DYMsg(self, @selector(visible));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x23ab20;
    r4 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:forIndexPath:), @"anchor", cellForRowAtIndexPath);
    r5 = DYMsg(self, @selector(visible));
    r6 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"enabled");
    r9 = DYMsg(r8, @selector(boolValue));
    r10 = DYMsg(r4, @selector(configureEntry:detail:), r7, ((r9 != 0) ? DYVal(@"参与查询" ) : DYVal(@"已暂停")));
    goto label_0x23abfc;
    r11 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r11) goto label_0x23ab68;
    r12 = DYMsg(r8, @selector(busyKind));
    r13 = DYMsg(r8, @selector(busyKind));
    if (!r13) goto label_0x23ab90;
    r14 = DYMsg(r8, @selector(status));
    goto label_0x23ab94;

label_0x23ab20: ;
    r15 = DYMsg(r8, @selector(draft));
    r16 = DYMsg(r15, @selector(count));
    r17 = hook_or_fn_0x316648(((r16 == 0) ? DYVal(@"主播库为空" ) : DYVal(@"没有匹配的主播")), 0, @"person.3", 0);
    goto label_0x23ac04;

label_0x23ab68: ;
    r18 = hook_or_fn_0x316648(@"批量添加主播", 0, @"person.badge.plus", 1);
    goto label_0x23ac08;

label_0x23ab90: ;
    r19 = DYMsg(0, @selector(length));
    if (!r19) goto label_0x23abc4;
    r20 = hook_or_fn_0x316ab8(((r12 == 0) ? DYVal(@"更新主播资料" ) : DYVal(@"停止当前任务")), 0, @"stop.circle", 0);
    goto label_0x23abf8;

label_0x23abc4: ;
    r21 = DYMsg(r15, @selector(status));
    r22 = hook_or_fn_0x316648(((r12 == 0) ? DYVal(@"更新主播资料" ) : DYVal(@"停止当前任务")), r21, @"arrow.clockwise", 0);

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
    r1 = DYMsg(self, @selector(draft));
    r2 = DYMsg(r1, @selector(indexOfObjectPassingTest:), &local_0x28);
    if (r2 == 9223372036854775807) goto label_0x23ae38;
    r3 = DYMsg(self, @selector(draft));
    r4 = DYMsg(r3, @selector(setObject:atIndexedSubscript:), replaceEntry, r2);
    r5 = DYMsg(self, @selector(draft));
    r6 = DYMsg(self, @selector(searchField));
    r7 = DYMsg(r6, @selector(text));
    r8 = hook_or_fn_0x24326c(r5, r7, replaceEntry, r2);
    r9 = DYMsg(r8, @selector(valueForKey:), @"id");
    r10 = DYMsg(self, @selector(visible));
    r11 = DYMsg(r10, @selector(valueForKey:), @"id");
    r12 = DYMsg(r9, @selector(isEqual:), r11);
    if (!(r12 & 1)) goto label_0x23ae2c;
    r13 = DYMsg(self, @selector(setVisible:), r8);
    r14 = DYMsg(self, @selector(visible));
    r15 = DYMsg(r14, @selector(indexOfObjectPassingTest:), &local_0x0);
    if (r15 == 9223372036854775807) goto label_0x23ae24;
    r16 = DYMsg(self, @selector(tableView));
    r17 = DYMsg(objc_getClass("NSIndexPath"), @selector(indexPathForRow:inSection:), r15, 1);
    r18 = DYMsg(r16, @selector(cellForRowAtIndexPath:), r17);
    r19 = DYMsg(objc_getClass("DY778FansRowCell"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, r17, 1);
    if (!(r20 & 1)) goto label_0x23ae20;
    r21 = DYMsg(replaceEntry, @selector(objectForKeyedSubscript:), @"enabled");
    r22 = DYMsg(r21, @selector(boolValue));
    r23 = DYMsg(r18, @selector(configureEntry:detail:), replaceEntry, ((r22 != 0) ? DYVal(@"参与查询" ) : DYVal(@"已暂停")));
    goto label_0x23ae34;

label_0x23ae2c: ;
    r24 = DYMsg(r18, @selector(rebuild));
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
    r1 = DYMsg(self, @selector(current));
    if (!r1) goto label_0x23aee0;
    r2 = DYMsg(self, @selector(draft));
    r3 = DYMsg(r2, @selector(indexesOfObjectsPassingTest:), &local_0x8);
    r4 = DYMsg(self, @selector(draft));
    r5 = DYMsg(r4, @selector(removeObjectsAtIndexes:), r3);
    r6 = DYMsg(self, @selector(setDirty:), 1);
    r7 = DYMsg(self, @selector(rebuild));

label_0x23aee0: ;
    return;
}

// [0x23aeec..0x23af48]
- (BOOL)tableView:(id)tableView canEditRowAtIndexPath:(id)canEditRowAtIndexPath {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(canEditRowAtIndexPath, @selector(section));
    if (r1 != 1) goto label_0x23af2c;
    r2 = DYMsg(self, @selector(visible));
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x23af34;
    r4 = DYMsg(self, @selector(current));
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
    r1 = DYMsg(forRowAtIndexPath, @selector(row));
    r2 = DYMsg(self, @selector(visible));
    r3 = DYMsg(r2, @selector(count));
    if (r1 >= r3) goto label_0x23afc4;
    r4 = DYMsg(self, @selector(visible));
    r5 = DYMsg(forRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = DYMsg(self, @selector(removeEntry:), r6);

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
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(current));
    if (!(r2 & 1)) goto label_0x23b0a8;
    r3 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r3) goto label_0x23b014;
    r4 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (!r4) goto label_0x23b0dc;
    r5 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (!r5) goto label_0x23b0b8;
    r6 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r7 = DYMsg(self, @selector(visible));
    r8 = DYMsg(r7, @selector(count));
    if (r6 >= r8) goto label_0x23b39c;
    r9 = DYMsg(self, @selector(visible));
    r10 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r11 = DYMsg(r9, @selector(objectAtIndexedSubscript:), r10);
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"name");
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x23b1a4;
    r14 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"name");
    goto label_0x23b1b0;

label_0x23b0a8: ;

label_0x23b0b0: ;
    r15 = hook_or_fn_0x192488();
    goto label_0x23b39c;

label_0x23b0b8: ;
    r16 = DYMsg(self, @selector(busyKind));
    if (!r16) goto label_0x23b19c;
    r17 = DYMsg(self, @selector(pause));
    goto label_0x23b39c;

label_0x23b0dc: ;
    r18 = DYMsg(self, @selector(account));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x23b3b4;
    r20 = DYMsg(self, @selector(busyKind));
    if (!r20) goto label_0x23b118;
    r21 = DYMsg(self, @selector(pause));

label_0x23b118: ;
    r22 = DYMsg(objc_getClass("DY778FansBatchEditor"), @selector(new));
    *(v29 - 0x90) = /* weak */ self;
    r23 = DYMsg(r22, @selector(setSubmit:), &local_0x78);
    r24 = DYMsg(self, @selector(searchField));
    r25 = DYMsg(r24, @selector(resignFirstResponder));
    r26 = hook_or_fn_0x1912a8(self, r22, &local_0x78);
    goto label_0x23b39c;

label_0x23b19c: ;
    r27 = DYMsg(v0, @selector(refreshProfiles));
    goto label_0x23b39c;

label_0x23b1a4: ;
    r28 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"handle");
    r29 = DYMsg(r28, @selector(length));
    if (!r29) goto label_0x23b218;
    r30 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"handle");
    r31 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"抖音号：%@");
    goto label_0x23b21c;

label_0x23b218: ;
    r32 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"enabled");
    r33 = DYMsg(r32, @selector(boolValue));
    *(v29 - 0x90) = /* weak */ self;
    r34 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), ((r33 != 0) ? DYVal(@"暂停查询" ) : DYVal(@"恢复查询")), 0, &local_0x40);
    r35 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"从主播库移除", 2, &local_0x10);
    r36 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r37 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x88), 3);
    r38 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"person.crop.circle", @"主播", 0, r37);
    if (stack_chk_guard != &local_0x40) goto label_0x23b3c0;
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
    r1 = DYMsg(self, @selector(current));
    if (!r1) goto label_0x23b558;
    r2 = DYMsg(self, @selector(busyKind));
    if (!r2) goto label_0x23b450;
    if (stack_chk_guard != stack_chk_guard) goto label_0x23b568;
    return;

label_0x23b450: ;
    r3 = DYMsg(self, @selector(account));
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x23b558;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r6 = DYMsg(self, @selector(draft));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r7) goto label_0x23b510;

label_0x23b494: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x23b4a4;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg(self, @selector(account));
    r10 = hook_or_fn_0x237f9c((*DYVal(v8))[0], r9, &local_0x8);
    if (r3) goto label_0x23b4f8;
    r11 = DYMsg(r5, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r7) goto label_0x23b498;
    r12 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r12) goto label_0x23b494;
    r13 = DYMsg(self, @selector(setBusyKind:), @"profiles");
    r14 = DYMsg(self, @selector(setQueue:), r5);
    r15 = DYMsg(self, @selector(setIndex:), 0);
    r16 = DYMsg(self, @selector(generation));
    r17 = DYMsg(self, @selector(setGeneration:), (r16 + 1));
    r18 = DYMsg(self, @selector(nextProfile:), (r16 + 1));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x23b568;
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
    r1 = DYMsg(self, @selector(generation));
    if (nextProfile != r1) goto label_0x23b710;
    r2 = DYMsg(self, @selector(current));
    if (!r2) goto label_0x23b710;
    r3 = DYMsg(self, @selector(busyKind));
    r4 = DYMsg(r3, @selector(isEqual:), @"profiles");
    if (!r4) goto label_0x23b710;
    r5 = DYMsg(self, @selector(index));
    r6 = DYMsg(self, @selector(queue));
    r7 = DYMsg(r6, @selector(count));
    if (r5 >= r7) goto label_0x23b718;
    r8 = DYMsg(self, @selector(queue));
    r9 = DYMsg(self, @selector(index));
    r10 = DYMsg(r8, @selector(objectAtIndexedSubscript:), r9);
    r11 = DYMsg(self, @selector(index));
    r12 = DYMsg(self, @selector(queue));
    r13 = DYMsg(r12, @selector(count));
    r14 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu/%lu");
    r15 = DYMsg(self, @selector(setStatus:), r14);
    r16 = DYMsg(self, @selector(updateStatus));
    *(v29 - 0x48) = /* weak */ self;
    r17 = DYMsg(self, @selector(index));
    r18 = DYMsg(self, @selector(service));
    r19 = DYMsg(r18, @selector(resolveLibraryEntry:enabled:completion:), r10, &local_0x58, &local_0x18);

label_0x23b710: ;
    return;

label_0x23b718: ;
    r20 = DYMsg(v0, @selector(setBusyKind:), 0);
    r21 = DYMsg(r18, @selector(setQueue:), 0);
    r22 = DYMsg(r18, @selector(setStatus:), 0);
    DYMsg(r18, @selector(updateStatus));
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
    r1 = DYMsg(self, @selector(current));
    if (!r1) goto label_0x23b8c4;
    r2 = DYMsg(self, @selector(account));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x23b8c0;
    r4 = DYMsg(beginBatch, @selector(count));
    if (!r4) goto label_0x23b8c4;
    r5 = DYMsg(self, @selector(stop));
    r6 = DYMsg(self, @selector(setBusyKind:), @"batch");
    r7 = DYMsg(self, @selector(setQueue:), beginBatch);
    r8 = DYMsg(self, @selector(setIndex:), 0);
    r9 = DYMsg(self, @selector(setAdded:), 0);
    r10 = DYMsg(self, @selector(setDuplicates:), 0);
    r11 = DYMsg(self, @selector(setFailed:), 0);
    r12 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r13 = DYMsg(self, @selector(setSeenInputs:), r12);
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r15 = DYMsg(self, @selector(setFailures:), r14);
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r17 = DYMsg(self, @selector(setFailedItems:), r16);
    r18 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r19 = DYMsg(r18, @selector(UUIDString));
    r20 = DYMsg(self, @selector(setProgressToken:), r19);
    r21 = DYMsg(self, @selector(generation));
    r22 = DYMsg(self, @selector(setGeneration:), (r21 + 1));
    *(v29 - 0x28) = /* weak */ self;
    r23 = DYCallSDK(dispatch_time, 0, 0x14dc9380, (r21 + 1));
    r24 = DYCallSDK(dispatch_after, r23, dispatch_main_q, &local_0x0);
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
    r1 = DYMsg(self, @selector(index));
    r2 = DYMsg(self, @selector(queue));
    r3 = DYMsg(r2, @selector(count));
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu/%lu");
    r5 = DYMsg(self, @selector(setStatus:), r4);
    *&local_0x38 = /* weak */ self;
    r6 = DYMsg(self, @selector(progressToken));
    r7 = DYMsg(self, @selector(status));
    r8 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"添加中 %@");
    r9 = hook_or_fn_0x192958(@"fans-library", r6, r8, &local_0x10);
    r10 = DYMsg(self, @selector(updateStatus));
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
    r1 = DYMsg(self, @selector(generation));
    if (nextBatch != r1) goto label_0x23bfd8;
    r2 = DYMsg(self, @selector(current));
    if (!r2) goto label_0x23bfd8;
    r3 = DYMsg(self, @selector(busyKind));
    r4 = DYMsg(r3, @selector(isEqual:), @"batch");
    if (!r4) goto label_0x23bfd8;
    r5 = DYMsg(self, @selector(batchProgress));
    r6 = DYMsg(self, @selector(index));
    r7 = DYMsg(self, @selector(queue));
    r8 = DYMsg(r7, @selector(count));
    if (r6 >= r8) goto label_0x23bb2c;
    r9 = DYMsg(self, @selector(queue));
    r10 = DYMsg(self, @selector(index));
    r11 = DYMsg(r9, @selector(objectAtIndexedSubscript:), r10);
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"input");
    r13 = DYMsg(self, @selector(seenInputs));
    r14 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"key");
    r15 = DYMsg(r13, @selector(containsObject:), r14);
    r16 = DYMsg(self, @selector(seenInputs));
    r17 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"key");
    r18 = DYMsg(r16, @selector(addObject:), r17);
    if (!(r15 & 1)) goto label_0x23bba8;

label_0x23bb18: ;
    r19 = DYMsg(self, @selector(duplicates));
    r20 = DYMsg(self, @selector(setDuplicates:), (r19 + 1));
    goto label_0x23bee8;

label_0x23bb2c: ;
    r21 = DYMsg(self, @selector(added));
    r22 = DYMsg(self, @selector(duplicates));
    r23 = DYMsg(self, @selector(failed));
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"新增 %lu · 重复 %lu · 失败 %lu");
    r25 = DYMsg(self, @selector(setStatus:), r24);
    r26 = DYMsg(self, @selector(setBusyKind:), 0);
    r27 = DYMsg(self, @selector(setQueue:), 0);
    r28 = DYMsg(self, @selector(progressToken));
    r29 = DYMsg(self, @selector(added));
    if (!r29) goto label_0x23bbf4;
    goto label_0x23bc00;

label_0x23bba8: ;
    r30 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"mode");
    r31 = DYMsg(r30, @selector(integerValue));
    if (r31) goto label_0x23be50;
    r32 = DYMsg(r28, @selector(hasPrefix:), @"@");
    if (!(r32 & 1)) goto label_0x23bdf0;
    r33 = DYMsg(r28, @selector(substringFromIndex:), 1);
    goto label_0x23bdf8;
    r34 = DYMsg(self, @selector(failed));
    r35 = hook_or_fn_0x192d90(@"fans-library", r28, r24, (r34 == 0));
    r36 = DYMsg(self, @selector(setProgressToken:), 0);
    r37 = DYMsg(self, @selector(rebuild));
    r38 = DYMsg(self, @selector(failures));
    r39 = DYMsg(r38, @selector(count));
    if (!r39) goto label_0x23bfd4;
    r40 = DYMsg(self, @selector(failures));
    r41 = DYMsg(self, @selector(failures));
    r42 = DYMsg(r41, @selector(count));
    r43 = DYMsg(r40, @selector(subarrayWithRange:), 0);
    r44 = DYMsg(r43, @selector(componentsJoinedByString:), @"\n");
    r45 = DYMsg(self, @selector(failedItems));
    r46 = DYMsg(r45, @selector(copy));
    *(v29 - 0xa0) = /* weak */ self;
    r47 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"重试未添加项", 0, &local_0xb0);
    r48 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"复制未添加项", 1, &local_0x88);
    r49 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"继续编辑", 3, 0);
    r50 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x88), 3);
    r51 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"exclamationmark.circle", @"部分主播未添加", r44, r50);
    goto label_0x23bfd0;

label_0x23bdf8: ;
    r52 = DYMsg(self, @selector(draft));
    r53 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x90), (v29 - 0x98), 1);
    r54 = hook_or_fn_0x2436cc(r52, r53, (v29 - 0x90), (v29 - 0x98));
    if ((r54 & 1)) goto label_0x23bb18;

label_0x23be50: ;
    r55 = DYMsg(self, @selector(draft));
    r56 = DYMsg(r55, @selector(count));
    if (!((r56 > 0x12b) & 1)) goto label_0x23bf20;
    r57 = DYMsg(self, @selector(failed));
    r58 = DYMsg(self, @selector(setFailed:), (r57 + 1));
    r59 = DYMsg(self, @selector(failedItems));
    r60 = DYMsg(r59, @selector(addObject:), r24);
    r61 = DYMsg(self, @selector(failures));
    r62 = DYMsg(self, @selector(index));
    r63 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"第 %lu 行：主播库已达 300 位");
    r64 = DYMsg(r61, @selector(addObject:), r63);
    r65 = DYMsg(self, @selector(index));
    r66 = DYMsg(self, @selector(setIndex:), (r65 + 1));
    r67 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x58, (r65 + 1));
    goto label_0x23bfd0;

label_0x23bf20: ;
    *(v29 - 0xa0) = /* weak */ self;
    r68 = DYMsg(self, @selector(index));
    r69 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"mode");
    r70 = DYMsg(r69, @selector(integerValue));
    r71 = DYMsg(self, @selector(networkOwner));
    r72 = DYMsg(objc_getClass("DY778RadarApi"), @selector(resolveInput:mode:owner:completion:), r44, r70, r71, &local_0x18);
    if (stack_chk_guard != &hook_or_fn_0x23c748) goto label_0x23bfe8;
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
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x23c0e8;
    r2 = DYMsg(self, @selector(stop));
    r3 = DYMsg(self, @selector(rebuild));
    r4 = DYMsg(self, @selector(draft));
    r5 = DYMsg(self, @selector(account));
    r6 = hook_or_fn_0x236a18(r4, &local_0x8);
    if (!r6) goto label_0x23c170;
    r7 = hook_or_fn_0x237a40(r6, &local_0x8);
    r8 = DYCallSDK(objc_sync_enter, r7, &local_0x8);
    r9 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r10 = DYMsg(r9, @selector(dictionaryForKey:), @"DY778.fans.library.v1");
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, @"DY778.fans.library.v1");
    if (!(r12 & 1)) goto label_0x23c104;
    r13 = DYMsg(r10, @selector(mutableCopy));
    goto label_0x23c118;

label_0x23c0e8: ;
    hook_or_fn_0x192488(@"账号已变化，请返回重开", v30);
    return;

label_0x23c104: ;
    r14 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));

label_0x23c118: ;
    r15 = hook_or_fn_0x237a8c(r5);
    r16 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), r6, r15);
    r17 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r18 = DYMsg(r17, @selector(setObject:forKey:), v0, @"DY778.fans.library.v1");
    r19 = DYCallSDK(objc_sync_exit, r7, v0, @"DY778.fans.library.v1");
    if (!r6) goto label_0x23c1ec;
    r20 = hook_or_fn_0x192874(@"主播库已保存", v0, @"DY778.fans.library.v1");
    r21 = DYMsg(self, @selector(navigationController));
    r22 = DYMsg(r21, @selector(viewControllers));
    r23 = DYMsg(r22, @selector(count));
    if (r23 < 2) goto label_0x23c234;
    r24 = DYMsg(self, @selector(navigationController));
    r25 = DYMsg(r24, @selector(popViewControllerAnimated:), 1);
    goto label_0x23c22c;

label_0x23c1ec: ;
    r26 = DYMsg(0, @selector(localizedDescription));
    r27 = DYMsg(r24, @selector(setStatus:), ((r26 == 0) ? DYVal(@"保存失败" ) : DYVal(r26)));
    r28 = DYMsg(r24, @selector(updateStatus));
    r29 = DYMsg(r24, @selector(status));
    r30 = hook_or_fn_0x192488(r29, ((r26 == 0) ? DYVal(@"保存失败" ) : DYVal(r26)));
    goto label_0x23c238;
    r31 = DYMsg(r29, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
    goto label_0x23c248;
    r32 = DYCallSDK(objc_sync_exit, 0, 1, 0);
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


@end
