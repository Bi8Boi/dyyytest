// ============================================================================
//  DY778FollowViewController.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778FollowViewController : UIViewController <UITableViewDataSource, UITableViewDelegate, UISearchResultsUpdating>
//  Layout    : Binary Class @ 0x884620 | Instance Size: 80 bytes
//  Members   : 9 ivars, 13 properties, 30 methods, 13 helper/hook funcs
//  Class Refs: DAIInsDialogAction, DAITheme, DY778FollowJob, DY778RadarStore, NSArray, NSCharacterSet, NSLayoutConstraint, NSMutableArray (+15 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x258dec..0x258df0] // GlobalBlock struct @ 0x7448a0
DYVal __global_block_invoke_0x258dec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x258df0..0x258e10]
DYVal hook_or_fn_0x258df0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);
}

// [0x258e10..0x258e70]
DYVal hook_or_fn_0x258e10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x190d78(arg0, @"specialFollowStatus", arg2, arg3);
    r2 = DYMsg(r1, @selector(longLongValue));
    if (r2 <= 0) goto label_0x258e50;
    goto label_0x258e5c;

label_0x258e50: ;
    r3 = hook_or_fn_0x258f40(arg0);
    return r3;

label_0x258e5c: ;
    return (DYVal)DYVal();
}

// [0x258e70..0x258f04]
DYVal hook_or_fn_0x258e70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x190d78(arg0, @"alias", arg2, arg3);
    r2 = hook_or_fn_0x258f04(r1, @"alias", arg2, arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x258ec4;
    goto label_0x258ef0;

label_0x258ec4: ;
    r4 = hook_or_fn_0x190d78(arg0, @"remarkName");
    r5 = hook_or_fn_0x258f04(r4, @"remarkName");
    return r5;

label_0x258ef0: ;
    return (DYVal)DYVal();
}

// [0x258f04..0x258f40] // Refs: NSString
DYVal hook_or_fn_0x258f04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? DYVal(arg0 ) : DYVal(@""));
}

// [0x258f40..0x258ff8] // Refs: DY778RadarStore
DYVal hook_or_fn_0x258f40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("DY778RadarStore"), @selector(shared));
    r2 = hook_or_fn_0x258580(arg0, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x258fd0;
    r4 = DYMsg(r1, @selector(accountID));
    r5 = hook_or_fn_0x191df0(r4, arg1, arg2, arg3);
    r6 = DYMsg(r4, @selector(isEqual:), r5);
    if (!r6) goto label_0x258fd8;
    r7 = DYMsg(r1, @selector(target:), r2);
    goto label_0x258fdc;

label_0x258fd0: ;
    goto label_0x258fe4;

label_0x258fd8: ;
    return 0;

label_0x258fdc: ;
label_0x258fe4: ;
    return (DYVal)DYVal();
}

// [0x258ff8..0x259018]
DYVal hook_or_fn_0x258ff8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(stop));
    return *(arg0 + 0x20);
}

// [0x259018..0x259038]
DYVal hook_or_fn_0x259018(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);
}

// [0x259038..0x259040]
DYVal hook_or_fn_0x259038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(settingsChanged));
}

// [0x25bde0..0x25be64]
DYVal hook_or_fn_0x25bde0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v23;
    r1 = hook_or_fn_0x191df0(arg0, arg1, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(isEqual:), r1);
    if (!r2) goto label_0x25be50;
    r3 = DYMsg(r2, @selector(job));
    r4 = DYMsg(r3, @selector(generation));
    if (v23 != r4) goto label_0x25be5c;
    r5 = DYMsg(arg0[0x28], @selector(job));
    r6 = DYMsg(r5, @selector(startRemoval));

label_0x25be50: ;
    return r5;

label_0x25be5c: ;
    return v0;
}

// [0x25be64..0x25bf50]
DYVal hook_or_fn_0x25be64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!*(arg0 + 0x20)) goto label_0x25bf38;
    r1 = DYMsg(*(arg0 + 0x20), @selector(visible));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x25bf30;

label_0x25bea4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x25beb4;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg(*(arg0 + 0x20), @selector(job));
    r5 = DYMsg(r4, @selector(protectedUser:), (*DYVal(v8))[0]);
    if ((r5 & 1)) goto label_0x25bf1c;
    r6 = DYMsg(*(arg0 + 0x20), @selector(job));
    r7 = DYMsg(r6, @selector(selected));
    r8 = hook_or_fn_0x258580((*DYVal(v8))[0], (*DYVal(v8))[0]);
    r9 = DYMsg(r7, @selector(addObject:), r8);
    if ((0 + 1) < r2) goto label_0x25bea8;
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x25bea4;
    r11 = DYMsg(*(arg0 + 0x20), @selector(render));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x25bf4c;
    return *(arg0 + 0x20);

label_0x25bf4c: ;

label_0x25bea8: ;
label_0x25beb4: ;
label_0x25bf1c: ;
label_0x25bf30: ;
label_0x25bf38: ;
    return (DYVal)DYVal();
}

// [0x25bf50..0x25bfc0] // Refs: NSNumber
DYVal hook_or_fn_0x25bf50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!*(arg0 + 0x28)) goto label_0x25bfb4;
    r1 = DYMsg(*(arg0 + 0x28), @selector(job));
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), arg2);
    r3 = DYMsg(r1, @selector(setValue:forKey:), r2, arg0[0x20]);
    r4 = DYMsg(*(arg0 + 0x28), @selector(render));

label_0x25bfb4: ;
    return *(arg0 + 0x28);
}

// [0x25bfc0..0x25c08c]
DYVal hook_or_fn_0x25bfc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!*(arg0 + 0x20)) goto label_0x25c074;
    r1 = DYMsg(*(arg0 + 0x20), @selector(visible));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x25c06c;

label_0x25c000: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x25c010;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg(*(arg0 + 0x20), @selector(job));
    r5 = DYMsg(r4, @selector(selected));
    r6 = hook_or_fn_0x258580((*DYVal(v8))[0]);
    r7 = DYMsg(r5, @selector(removeObject:), r6);
    if ((0 + 1) < r2) goto label_0x25c004;
    r8 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x25c000;
    r9 = DYMsg(*(arg0 + 0x20), @selector(render));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x25c088;
    return *(arg0 + 0x20);

label_0x25c088: ;

label_0x25c004: ;
label_0x25c010: ;
label_0x25c06c: ;
label_0x25c074: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FollowViewController

@implementation DY778FollowViewController

// [0x259040..0x25a260]
- (void)viewDidLoad {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213;
    DYVal local_0x290, local_0x2b8, local_0x2c0, local_0x318, local_0x3b0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FollowViewController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(setTitle:), @"关注用户清理");
    if (!self) goto label_0x259098;
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);

label_0x259098: ;
    r4 = DYMsg(objc_getClass("DY778FollowJob"), @selector(shared));
    r5 = DYMsg(self, @selector(setJob:), r4);
    r6 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithTitle:style:target:action:), @"筛选", 0, self, @selector(options));
    r7 = DYMsg(self, @selector(navigationItem));
    r8 = DYMsg(r7, @selector(setRightBarButtonItem:), r6);
    r9 = DYMsg(DYMsg(objc_getClass("UISearchController"), @selector(alloc)), @selector(initWithSearchResultsController:), 0);
    r10 = DYMsg(self, @selector(setSearch:), r9);
    r11 = DYMsg(self, @selector(search));
    r12 = DYMsg(r11, @selector(setSearchResultsUpdater:), self);
    r13 = DYMsg(self, @selector(search));
    r14 = DYMsg(r13, @selector(setObscuresBackgroundDuringPresentation:), 0);
    r15 = DYMsg(self, @selector(search));
    r16 = DYMsg(r15, @selector(searchBar));
    r17 = DYMsg(r16, @selector(setPlaceholder:), @"搜索已读取用户的昵称、备注或抖音号");
    r18 = DYMsg(self, @selector(search));
    r19 = DYMsg(self, @selector(navigationItem));
    r20 = DYMsg(r19, @selector(setSearchController:), r18);
    r21 = DYMsg(self, @selector(navigationItem));
    r22 = DYMsg(r21, @selector(setHidesSearchBarWhenScrolling:), 0);
    r23 = DYMsg(self, @selector(setDefinesPresentationContext:), 1);
    r24 = DYMsg(DYMsg(objc_getClass("UISegmentedControl"), @selector(alloc)), @selector(initWithItems:), @[@"全部", @"待清理", @"已排除", @"特别关注"]);
    r25 = DYMsg(self, @selector(setScope:), r24);
    r26 = DYMsg(self, @selector(scope));
    r27 = DYMsg(r26, @selector(setSelectedSegmentIndex:), 0);
    r28 = DYMsg(self, @selector(scope));
    r29 = DYMsg(r28, @selector(addTarget:action:forControlEvents:), self, @selector(render), 0x1000);
    r30 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r31 = DYMsg(self, @selector(setStatus:), r30);
    r32 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleCaption1));
    r33 = DYMsg(self, @selector(status));
    r34 = DYMsg(r33, @selector(setFont:), r32);
    r35 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r36 = DYMsg(self, @selector(status));
    r37 = DYMsg(r36, @selector(setTextColor:), r35);
    r38 = DYMsg(self, @selector(status));
    r39 = DYMsg(r38, @selector(setNumberOfLines:), 0);
    r40 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 0, @selector(render));
    r41 = DYMsg(self, @selector(setTable:), r40);
    r42 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r43 = DYMsg(self, @selector(table));
    r44 = DYMsg(r43, @selector(setBackgroundColor:), r42);
    r45 = DYMsg(self, @selector(table));
    r46 = DYMsg(r45, @selector(setDataSource:), self);
    r47 = DYMsg(self, @selector(table));
    r48 = DYMsg(r47, @selector(setDelegate:), self);
    r49 = DYMsg(self, @selector(table));
    r50 = DYMsg(r49, @selector(setRowHeight:), self);
    r51 = DYMsg(self, @selector(table));
    r52 = DYMsg(r51, @selector(setEstimatedRowHeight:), self);
    r53 = DYMsg(self, @selector(table));
    r54 = DYMsg(r53, @selector(setKeyboardDismissMode:), 1);
    r55 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r56 = DYMsg(self, @selector(setCount:), r55);
    r57 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleCaption1));
    r58 = DYMsg(self, @selector(count));
    r59 = DYMsg(r58, @selector(setFont:), r57);
    r60 = DYMsg(self, @selector(count));
    r61 = DYMsg(r60, @selector(setTextAlignment:), 1);
    r62 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r63 = DYMsg(self, @selector(count));
    r64 = DYMsg(r63, @selector(setTextColor:), r62);
    r65 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r66 = DYMsg(self, @selector(setClearButton:), r65);
    r67 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleHeadline));
    r68 = DYMsg(self, @selector(clearButton));
    r69 = DYMsg(r68, @selector(titleLabel));
    r70 = DYMsg(r69, @selector(setFont:), r67);
    r71 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r72 = DYMsg(self, @selector(clearButton));
    r73 = DYMsg(r72, @selector(setBackgroundColor:), r71);
    r74 = DYMsg(self, @selector(clearButton));
    r75 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentFg));
    r76 = DYMsg(r74, @selector(setTitleColor:forState:), r75, 0);
    r77 = DYMsg(self, @selector(clearButton));
    r78 = DYMsg(r77, @selector(layer));
    r79 = DYMsg(r78, @selector(setCornerRadius:), 14);
    r80 = DYMsg(self, @selector(clearButton));
    r81 = DYMsg(r80, @selector(addTarget:action:forControlEvents:), self, @selector(confirmClear), 64);
    r82 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 101);
    r83 = DYMsg(self, @selector(setSpinner:), r82);
    r84 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r85 = DYMsg(self, @selector(spinner));
    r86 = DYMsg(r85, @selector(setColor:), r84);
    r87 = DYMsg(self, @selector(scope));
    r88 = DYMsg(self, @selector(status));
    r89 = DYMsg(self, @selector(table));
    r90 = DYMsg(self, @selector(count));
    r91 = DYMsg(self, @selector(clearButton));
    r92 = DYMsg(self, @selector(spinner));
    r93 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x3b0, 6);
    r94 = DYMsg(r93, @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, (v29 - 0xe0), 16);
    if (!r94) goto label_0x2596e4;

label_0x259694: ;

label_0x259698: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2596a8;
    r95 = DYCallSDK(objc_enumerationMutation, r93);

label_0x2596a8: ;
    r96 = DYMsg(v8[0], @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r97 = DYMsg(self, @selector(view));
    r98 = DYMsg(r97, @selector(addSubview:), v8[0]);
    if ((0 + 1) < r94) goto label_0x259698;
    r99 = DYMsg(r93, @selector(countByEnumeratingWithState:objects:count:), &local_0x2c0, (v29 - 0xe0), 16);
    if (r99) goto label_0x259694;
    r100 = DYMsg(self, @selector(view));
    r101 = DYMsg(r100, @selector(safeAreaLayoutGuide));
    r102 = DYMsg(self, @selector(scope));
    r103 = DYMsg(r102, @selector(topAnchor));
    r104 = DYMsg(r101, @selector(topAnchor));
    r105 = DYMsg(r103, @selector(constraintEqualToAnchor:constant:), r104, (v29 - 0xe0));
    r106 = DYMsg(self, @selector(scope));
    r107 = DYMsg(r106, @selector(leadingAnchor));
    r108 = DYMsg(r101, @selector(leadingAnchor));
    r109 = DYMsg(r107, @selector(constraintEqualToAnchor:constant:), r108, (v29 - 0xe0));
    r110 = DYMsg(self, @selector(scope));
    r111 = DYMsg(r110, @selector(trailingAnchor));
    r112 = DYMsg(r101, @selector(trailingAnchor));
    r113 = DYMsg(r111, @selector(constraintEqualToAnchor:constant:), r112, (v29 - 0xe0));
    r114 = DYMsg(self, @selector(status));
    r115 = DYMsg(r114, @selector(topAnchor));
    r116 = DYMsg(self, @selector(scope));
    r117 = DYMsg(r116, @selector(bottomAnchor));
    r118 = DYMsg(r115, @selector(constraintEqualToAnchor:constant:), r117, (v29 - 0xe0));
    r119 = DYMsg(self, @selector(status));
    r120 = DYMsg(r119, @selector(leadingAnchor));
    r121 = DYMsg(self, @selector(scope));
    r122 = DYMsg(r121, @selector(leadingAnchor));
    r123 = DYMsg(r122, @selector(constraintEqualToAnchor:), r117);
    r124 = DYMsg(self, @selector(status));
    r125 = DYMsg(r124, @selector(trailingAnchor));
    r126 = DYMsg(self, @selector(scope));
    r127 = DYMsg(r126, @selector(trailingAnchor));
    r128 = DYMsg(r127, @selector(constraintEqualToAnchor:), r117);
    r129 = DYMsg(self, @selector(table));
    r130 = DYMsg(r129, @selector(topAnchor));
    r131 = DYMsg(self, @selector(status));
    r132 = DYMsg(r131, @selector(bottomAnchor));
    r133 = DYMsg(r132, @selector(constraintEqualToAnchor:constant:), r117, (v29 - 0xe0));
    r134 = DYMsg(self, @selector(table));
    r135 = DYMsg(r134, @selector(leadingAnchor));
    r136 = DYMsg(r101, @selector(leadingAnchor));
    r137 = DYMsg(r136, @selector(constraintEqualToAnchor:), r117);
    r138 = DYMsg(self, @selector(table));
    r139 = DYMsg(r138, @selector(trailingAnchor));
    r140 = DYMsg(r101, @selector(trailingAnchor));
    r141 = DYMsg(r140, @selector(constraintEqualToAnchor:), r117);
    r142 = DYMsg(self, @selector(clearButton));
    r143 = DYMsg(r142, @selector(bottomAnchor));
    r144 = DYMsg(r101, @selector(bottomAnchor));
    r145 = DYMsg(r144, @selector(constraintEqualToAnchor:constant:), r117, (v29 - 0xe0));
    r146 = DYMsg(self, @selector(clearButton));
    r147 = DYMsg(r146, @selector(leadingAnchor));
    r148 = DYMsg(self, @selector(scope));
    r149 = DYMsg(r148, @selector(leadingAnchor));
    r150 = DYMsg(r149, @selector(constraintEqualToAnchor:), r117);
    r151 = DYMsg(self, @selector(clearButton));
    r152 = DYMsg(r151, @selector(trailingAnchor));
    r153 = DYMsg(self, @selector(scope));
    r154 = DYMsg(r153, @selector(trailingAnchor));
    r155 = DYMsg(r154, @selector(constraintEqualToAnchor:), r117);
    r156 = DYMsg(self, @selector(clearButton));
    r157 = DYMsg(r156, @selector(heightAnchor));
    r158 = DYMsg(r157, @selector(constraintGreaterThanOrEqualToConstant:), r117);
    r159 = DYMsg(self, @selector(count));
    r160 = DYMsg(r159, @selector(bottomAnchor));
    r161 = DYMsg(self, @selector(clearButton));
    r162 = DYMsg(r161, @selector(topAnchor));
    r163 = DYMsg(r162, @selector(constraintEqualToAnchor:constant:), r117, (v29 - 0xe0));
    r164 = DYMsg(self, @selector(count));
    r165 = DYMsg(r164, @selector(leadingAnchor));
    r166 = DYMsg(self, @selector(scope));
    r167 = DYMsg(r166, @selector(leadingAnchor));
    r168 = DYMsg(r167, @selector(constraintEqualToAnchor:), r117);
    r169 = DYMsg(self, @selector(count));
    r170 = DYMsg(r169, @selector(trailingAnchor));
    r171 = DYMsg(self, @selector(scope));
    r172 = DYMsg(r171, @selector(trailingAnchor));
    r173 = DYMsg(r172, @selector(constraintEqualToAnchor:), r117);
    r174 = DYMsg(self, @selector(table));
    r175 = DYMsg(r174, @selector(bottomAnchor));
    r176 = DYMsg(self, @selector(count));
    r177 = DYMsg(r176, @selector(topAnchor));
    r178 = DYMsg(r177, @selector(constraintEqualToAnchor:constant:), r117, (v29 - 0xe0));
    r179 = DYMsg(self, @selector(spinner));
    r180 = DYMsg(r179, @selector(centerXAnchor));
    r181 = DYMsg(self, @selector(table));
    r182 = DYMsg(r181, @selector(centerXAnchor));
    r183 = DYMsg(r180, @selector(constraintEqualToAnchor:), r182);
    r184 = DYMsg(self, @selector(spinner));
    r185 = DYMsg(r184, @selector(centerYAnchor));
    r186 = DYMsg(self, @selector(table));
    r187 = DYMsg(r186, @selector(centerYAnchor));
    r188 = DYMsg(r185, @selector(constraintEqualToAnchor:), r187);
    r189 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x318, 19);
    r190 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r189);
    r191 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r192 = DYMsg(r191, @selector(addObserver:selector:name:object:), self, @selector(render), @"DY778Radar.StoreChanged", 0);
    *&local_0x2b8 = /* weak */ self;
    r193 = DYMsg(self, @selector(job));
    r194 = DYMsg(r193, @selector(setChanged:), &local_0x290);
    r195 = DYMsg(self, @selector(job));
    r196 = DYMsg(r195, @selector(account));
    if (!r196) goto label_0x25a194;
    r197 = DYMsg(self, @selector(job));
    r198 = DYMsg(r197, @selector(account));
    r199 = hook_or_fn_0x191df0(r198, &local_0x2b8, &local_0x290, @selector(render));
    r200 = DYMsg(r198, @selector(isEqual:), r199);
    if ((r200 & 1)) goto label_0x25a198;
    r201 = DYMsg(self, @selector(job));
    r202 = DYMsg(r201, @selector(stop));
    r203 = DYMsg(self, @selector(job));
    r204 = DYMsg(r203, @selector(releaseTransient));

label_0x25a198: ;
    r205 = DYMsg(self, @selector(job));
    r206 = DYMsg(r205, @selector(removing));
    if (!r206) goto label_0x25a1b8;
    goto label_0x25a1f4;

label_0x25a1b8: ;
    r207 = DYMsg(self, @selector(job));
    r208 = DYMsg(r207, @selector(users));
    r209 = DYMsg(r208, @selector(count));
    if ((r209 == 0)) goto label_0x25a21c;
    r210 = DYMsg(self, @selector(render));
    if (stack_chk_guard != v8) goto label_0x25a23c;
    return;

label_0x25a21c: ;
    r211 = DYMsg(self, @selector(job));
    r212 = DYMsg(r211, @selector(reset));
    goto label_0x25a1f8;

label_0x25a23c: ;
    goto label_0x25a244;

label_0x25a244: ;
    goto label_0x25a25c;
    r213 = __Unwind_Resume(&local_0x2b8);

label_0x2596e4: ;
label_0x25a194: ;
label_0x25a1f4: ;
label_0x25a1f8: ;
label_0x25a25c: ;
    return;
}

// [0x25a260..0x25a2b0]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FollowViewController")), @selector(dealloc));
    return;
}

// [0x25a2b0..0x25a380]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FollowViewController")), @selector(viewDidDisappear:), viewDidDisappear);
    r2 = DYMsg(self, @selector(isMovingFromParentViewController));
    if ((r2 & 1)) goto label_0x25a30c;
    r3 = DYMsg(self, @selector(isBeingDismissed));
    if ((r3 & 1)) goto label_0x25a30c;
    r4 = DYMsg(self, @selector(navigationController));
    r5 = DYMsg(r4, @selector(isBeingDismissed));
    if (!r5) goto label_0x25a378;

label_0x25a30c: ;
    r6 = DYMsg(self, @selector(job));
    r7 = DYMsg(r6, @selector(setChanged:), 0);
    r8 = DYMsg(self, @selector(job));
    r9 = DYMsg(r8, @selector(removing));
    if ((r9 & 1)) goto label_0x25a378;
    r10 = DYMsg(self, @selector(job));
    r11 = DYMsg(r10, @selector(stop));
    r12 = DYMsg(self, @selector(job));
    r13 = DYMsg(r12, @selector(releaseTransient));

label_0x25a378: ;
    return;
}

// [0x25a380..0x25a384]
- (void)updateSearchResultsForSearchController:(id)updateSearchResultsForSearchController {
    DYMsg(self, @selector(render));
    return;
}

// [0x25a384..0x25aaf0]
- (void)render {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95;
    DYVal local_0x80, local_0xc0;
    DYVal stack_chk_guard, v8, v9;
    r1 = DYMsg(self, @selector(isViewLoaded));
    if (!r1) goto label_0x25a9f0;
    r2 = DYMsg(self, @selector(search));
    r3 = DYMsg(r2, @selector(searchBar));
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r6 = DYMsg(r4, @selector(stringByTrimmingCharactersInSet:), r5);
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r8 = DYMsg(self, @selector(job));
    r9 = DYMsg(r8, @selector(users));
    r10 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (!r10) goto label_0x25a68c;

label_0x25a46c: ;

label_0x25a470: ;
    if ((*DYVal(v8)) == v9) goto label_0x25a480;
    r11 = DYCallSDK(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x258580((*DYVal(v8))[0]);
    r13 = DYMsg(self, @selector(job));
    r14 = DYMsg(r13, @selector(protectedUser:), (*DYVal(v8))[0]);
    r15 = DYMsg(self, @selector(job));
    r16 = DYMsg(r15, @selector(selected));
    r17 = DYMsg(r16, @selector(containsObject:), r12);
    r18 = DYMsg(self, @selector(scope));
    r19 = DYMsg(r18, @selector(selectedSegmentIndex));
    r20 = hook_or_fn_0x258e10((*DYVal(v8))[0], r12);
    if (r19 == 1) goto label_0x25a540;
    if (r19 == 3) goto label_0x25a538;
    if (r19 != 2) goto label_0x25a548;
    if ((r14 & 1)) goto label_0x25a548;
    goto label_0x25a658;

label_0x25a538: ;
    if ((r20 & 1)) goto label_0x25a548;
    goto label_0x25a658;

label_0x25a540: ;
    if (!(*DYVal(v8))) goto label_0x25a658;

label_0x25a548: ;
    r21 = hook_or_fn_0x190d78((*DYVal(v8))[0], @"nickname");
    r22 = hook_or_fn_0x258f04(r21, @"nickname");
    r23 = hook_or_fn_0x258e70((*DYVal(v8))[0], @"nickname");
    r24 = hook_or_fn_0x190d78((*DYVal(v8))[0], @"uniqueIDForShow");
    r25 = hook_or_fn_0x258f04(r24, @"uniqueIDForShow");
    r26 = hook_or_fn_0x190d78((*DYVal(v8))[0], @"shortID");
    r27 = hook_or_fn_0x258f04(r26, @"shortID");
    r28 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@ %@ %@");
    r29 = DYMsg(r6, @selector(length));
    if (!r29) goto label_0x25a63c;
    r30 = DYMsg(r28, @selector(rangeOfString:options:), r6, 129);
    if (r30 == 9223372036854775807) goto label_0x25a644;

label_0x25a63c: ;
    r31 = DYMsg(r7, @selector(addObject:), (*DYVal(v8))[0]);

label_0x25a658: ;
    if ((0 + 1) < r10) goto label_0x25a470;
    r32 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0xc0, 16);
    if (r32) goto label_0x25a46c;
    r33 = DYMsg(r23, @selector(setVisible:), r7);
    r34 = DYMsg(r23, @selector(job));
    r35 = DYMsg(r34, @selector(message));
    r36 = DYMsg(r23, @selector(status));
    r37 = DYMsg(r36, @selector(setText:), r35);
    r38 = DYMsg(r23, @selector(job));
    r39 = DYMsg(r38, @selector(removing));
    r40 = DYMsg(r23, @selector(navigationItem));
    r41 = DYMsg(r40, @selector(rightBarButtonItem));
    r42 = DYMsg(r41, @selector(setTitle:), ((r39 != 0) ? DYVal(@"停止" ) : DYVal(@"筛选")));
    r43 = DYMsg(r23, @selector(job));
    r44 = DYMsg(r43, @selector(users));
    r45 = DYMsg(r44, @selector(count));
    r46 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已读 %lu · 排除 %lu · 选中 %lu");
    r47 = DYMsg(r23, @selector(count));
    r48 = DYMsg(r47, @selector(setText:), r46);
    r49 = DYMsg(r23, @selector(clearButton));
    r50 = DYMsg(r23, @selector(job));
    r51 = DYMsg(r50, @selector(removing));
    if (!(r51 & 1)) goto label_0x25a7e0;
    goto label_0x25a800;

label_0x25a7e0: ;
    r52 = DYMsg(g_data_0x79c070, @selector(stringWithFormat:), @"取消关注 %lu 人");

label_0x25a800: ;
    r53 = DYMsg(r49, @selector(setTitle:forState:), r52, 0);
    if ((r51 & 1)) goto label_0x25a810;
    r54 = DYMsg(r23, @selector(job));
    r55 = DYMsg(r54, @selector(removing));
    if (!(r55 & 1)) goto label_0x25a83c;
    goto label_0x25a874;

label_0x25a83c: ;
    if (!(r27 + (*DYVal(v8)))) goto label_0x25a86c;
    r56 = DYMsg(r23, @selector(job));
    r57 = DYMsg(r56, @selector(reading));
    if (!(r57 & 1)) goto label_0x25aac4;
    goto label_0x25a874;

label_0x25a874: ;
    r58 = DYMsg(r23, @selector(clearButton));
    r59 = DYMsg(r58, @selector(setEnabled:), 0);
    if (!0) goto label_0x25a89c;

label_0x25a89c: ;
    if (!0) goto label_0x25a8a4;
    r60 = DYMsg(r23, @selector(clearButton));
    r61 = DYMsg(r60, @selector(isEnabled));
    r62 = DYMsg(r23, @selector(clearButton));
    r63 = DYMsg(r62, @selector(setAlpha:), 0.45);
    r64 = DYMsg(r23, @selector(job));
    r65 = DYMsg(r64, @selector(users));
    r66 = DYMsg(r65, @selector(count));
    if (!r66) goto label_0x25a920;
    goto label_0x25a95c;

label_0x25a920: ;
    r67 = DYMsg(r23, @selector(job));
    r68 = DYMsg(r67, @selector(reading));
    if (!r68) goto label_0x25a95c;
    r69 = DYMsg(r23, @selector(spinner));
    r70 = DYMsg(r69, @selector(startAnimating));
    goto label_0x25a970;

label_0x25a95c: ;
    r71 = DYMsg(r23, @selector(spinner));
    r72 = DYMsg(r71, @selector(stopAnimating));
    r73 = DYMsg(r23, @selector(visible));
    r74 = DYMsg(r73, @selector(count));
    if (!r74) goto label_0x25a994;
    goto label_0x25a9b4;

label_0x25a994: ;
    r75 = DYMsg(r23, @selector(job));
    r76 = DYMsg(r75, @selector(reading));
    if (!(r76 & 1)) goto label_0x25aa00;

label_0x25a9b4: ;
    r77 = DYMsg(r23, @selector(table));
    r78 = DYMsg(r77, @selector(setBackgroundView:), 0);
    r79 = DYMsg(r23, @selector(table));
    r80 = DYMsg(r79, @selector(reloadData));
    if (stack_chk_guard != v8) goto label_0x25aaec;
    return;

label_0x25aa00: ;
    r81 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r82 = DYMsg(r23, @selector(job));
    r83 = DYMsg(r82, @selector(users));
    r84 = DYMsg(r83, @selector(count));
    r85 = DYMsg(r81, @selector(setText:), ((r84 == 0) ? DYVal(@"暂无可显示的关注用户" ) : DYVal(@"没有符合筛选条件的用户")));
    r86 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleSubheadline));
    r87 = DYMsg(r81, @selector(setFont:), r86);
    r88 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r89 = DYMsg(r81, @selector(setTextColor:), r88);
    r90 = DYMsg(r81, @selector(setTextAlignment:), 1);
    r91 = DYMsg(r81, @selector(setNumberOfLines:), 0);
    r92 = DYMsg(r23, @selector(table));
    r93 = DYMsg(r92, @selector(setBackgroundView:), r81);
    goto label_0x25a9cc;

label_0x25aac4: ;
    r94 = DYMsg(r23, @selector(job));
    r95 = DYMsg(r94, @selector(waiting));
    goto label_0x25a874;

label_0x25aaec: ;

label_0x25a480: ;
label_0x25a644: ;
label_0x25a68c: ;
label_0x25a810: ;
label_0x25a86c: ;
label_0x25a8a4: ;
label_0x25a970: ;
label_0x25a9cc: ;
label_0x25a9f0: ;
    return;
}

// [0x25aaf0..0x25ab1c]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(visible));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x25ab1c..0x25b154]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, tmp51;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:), @"follow");
    if (!r1) goto label_0x25ab64;
    goto label_0x25ab80;

label_0x25ab64: ;
    r2 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, @"follow");
    r3 = DYMsg(self, @selector(visible));
    r4 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), r4);
    r6 = hook_or_fn_0x258580(r5, r4, @"follow");
    r7 = hook_or_fn_0x190d78(r5, @"nickname", r4, @"follow");
    r8 = hook_or_fn_0x258f04(r7, @"nickname", r4, @"follow");
    r9 = hook_or_fn_0x258e70(r5, @"nickname", r4, @"follow");
    r10 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r11 = DYMsg(r2, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleBody));
    r13 = DYMsg(r2, @selector(textLabel));
    r14 = DYMsg(r13, @selector(setFont:), r12);
    r15 = DYMsg(r2, @selector(textLabel));
    r16 = DYMsg(r15, @selector(setNumberOfLines:), 2);
    r17 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleCaption1));
    r18 = DYMsg(r2, @selector(detailTextLabel));
    r19 = DYMsg(r18, @selector(setFont:), r17);
    r20 = DYMsg(r2, @selector(detailTextLabel));
    r21 = DYMsg(r20, @selector(setNumberOfLines:), 0);
    r22 = DYMsg(r9, @selector(length));
    if (!r22) goto label_0x25acfc;
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ · %@");
    goto label_0x25ad10;
    r24 = DYMsg(r8, @selector(length));

label_0x25ad10: ;
    r25 = DYMsg(r2, @selector(textLabel));
    r26 = DYMsg(r25, @selector(setText:), ((r24 == 0) ? DYVal(@"未命名用户" ) : DYVal(r8)));
    if (!r22) goto label_0x25ad30;

label_0x25ad30: ;
    r27 = hook_or_fn_0x190d78(r5, @"uniqueIDForShow");
    r28 = hook_or_fn_0x258f04(r27, @"uniqueIDForShow");
    r29 = DYMsg(r28, @selector(length));
    if (!r29) goto label_0x25ad70;
    goto label_0x25ada4;

label_0x25ad70: ;
    r30 = hook_or_fn_0x190d78(r5, @"shortID");
    r31 = hook_or_fn_0x258f04(r30, @"shortID");

label_0x25ada4: ;
    r32 = DYMsg(self, @selector(job));
    r33 = DYMsg(r32, @selector(protectedUser:), r5);
    r34 = DYMsg(self, @selector(job));
    r35 = DYMsg(r34, @selector(selected));
    r36 = DYMsg(r35, @selector(containsObject:), r6);
    r37 = hook_or_fn_0x190d78(r5, @"followStatus", r6);
    r38 = DYMsg(r37, @selector(longLongValue));
    r39 = hook_or_fn_0x190d78(r5, @"followerStatus", r6);
    r40 = DYMsg(r39, @selector(longLongValue));
    r41 = hook_or_fn_0x258e10(r5, @"followerStatus", r6);
    if (!r41) goto label_0x25aea4;
    r42 = hook_or_fn_0x258f40(r5, @"followerStatus", r6);
    r43 = DYMsg(((r38 == 2) ? ((r40 == 1) ? DYVal(@"互关好友" ) : DYVal(@"关系待核对")) : @"已关注"), @selector(stringByAppendingString:), ((r42 != 0) ? DYVal(@" · DYins特别关注" ) : DYVal(@" · 特别关注")));

label_0x25aea4: ;
    r44 = hook_or_fn_0x190d78(r5, @"closeFriendsStatus");
    r45 = DYMsg(r44, @selector(longLongValue));
    if (r45 < 1) goto label_0x25aeec;
    r46 = DYMsg(r43, @selector(stringByAppendingString:), @" · 密友");

label_0x25aeec: ;
    r47 = DYMsg(r31, @selector(length));
    r48 = DYMsg(self, @selector(job));
    r49 = DYMsg(r48, @selector(uncertain));
    r50 = DYMsg(r49, @selector(containsObject:), r6);
    tmp51 = ((r33 != 0) ? @"shield.lefthalf.filled" : ((r36 != 0) ? DYVal(@"checkmark.circle.fill" ) : DYVal(@"circle")));
    r52 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%@ · %@ · %@");
    r53 = DYMsg(r2, @selector(detailTextLabel));
    r54 = DYMsg(r53, @selector(setText:), r52);
    r55 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r56 = DYMsg(r2, @selector(detailTextLabel));
    r57 = DYMsg(r56, @selector(setTextColor:), r55);
    r58 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r59 = DYMsg(r2, @selector(textLabel));
    r60 = DYMsg(r59, @selector(setTextColor:), r58);
    r61 = hook_or_fn_0x19226c(tmp51, r58);
    r62 = DYMsg(r2, @selector(imageView));
    r63 = DYMsg(r62, @selector(setImage:), r61);
    if (!r33) goto label_0x25b074;
    r64 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    goto label_0x25b084;
    r65 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r66 = DYMsg(r2, @selector(imageView));
    r67 = DYMsg(r66, @selector(setTintColor:), r65);
    r68 = DYMsg(r2, @selector(setAccessoryType:), 0);
    r69 = DYMsg(r2, @selector(textLabel));
    r70 = DYMsg(r69, @selector(text));
    r71 = DYMsg(r2, @selector(detailTextLabel));
    r72 = DYMsg(r71, @selector(text));
    r73 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@，%@");
    r74 = DYMsg(r2, @selector(setAccessibilityLabel:), r73);
    return r2;

label_0x25ab80: ;
label_0x25acfc: ;
label_0x25b074: ;
label_0x25b084: ;
    return (id)DYVal();
}

// [0x25b154..0x25b278]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v2, v30;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(self, @selector(job));
    r3 = DYMsg(r2, @selector(removing));
    if ((r3 & 1)) goto label_0x25b26c;
    r4 = DYMsg(self, @selector(visible));
    r5 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r6 = DYMsg(r4, @selector(objectAtIndexedSubscript:), r5);
    r7 = hook_or_fn_0x258580(r6, v30, r5, 1);
    r8 = DYMsg(self, @selector(job));
    r9 = DYMsg(r8, @selector(protectedUser:), r6);
    if (!r9) goto label_0x25b1f4;
    r10 = hook_or_fn_0x192488(@"此用户已排除，可左滑移出排除列表或在筛选中调整规则", v30, r6, 1);
    goto label_0x25b264;

label_0x25b1f4: ;
    r11 = DYMsg(self, @selector(job));
    r12 = DYMsg(r11, @selector(selected));
    r13 = DYMsg(r12, @selector(containsObject:), r7);
    r14 = DYMsg(self, @selector(job));
    r15 = DYMsg(r14, @selector(selected));
    if (!r13) goto label_0x25b254;
    r16 = DYMsg(r15, @selector(removeObject:), r7);
    goto label_0x25b258;

label_0x25b254: ;
    r17 = DYMsg(v0, @selector(addObject:), v2);
    r18 = DYMsg(self, @selector(render));

label_0x25b26c: ;
    return;

label_0x25b258: ;
label_0x25b264: ;
    return;
}

// [0x25b278..0x25b45c]
- (id)tableView:(id)tableView trailingSwipeActionsConfigurationForRowAtIndexPath:(id)trailingSwipeActionsConfigurationForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x38, local_0x40;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(job));
    r2 = DYMsg(r1, @selector(removing));
    if (!(r2 & 1)) goto label_0x25b2c0;
    goto label_0x25b41c;

label_0x25b2c0: ;
    r3 = DYMsg(0, @selector(visible));
    r4 = DYMsg(trailingSwipeActionsConfigurationForRowAtIndexPath, @selector(row));
    r5 = DYMsg(r3, @selector(objectAtIndexedSubscript:), r4);
    r6 = hook_or_fn_0x258580(r5, r4);
    r7 = DYMsg(0, @selector(job));
    r8 = DYMsg(r7, @selector(excluded));
    r9 = DYMsg(r8, @selector(containsObject:), r6);
    *&local_0x38 = /* weak */ 0;
    r10 = DYMsg(objc_getClass("UIContextualAction"), @selector(contextualActionWithStyle:title:handler:), 0, ((r9 != 0) ? DYVal(@"移出排除" ) : DYVal(@"加入排除")), &local_0x0);
    r11 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r12 = DYMsg(r10, @selector(setBackgroundColor:), r11);
    r13 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 1);
    r14 = DYMsg(objc_getClass("UISwipeActionsConfiguration"), @selector(configurationWithActions:), r13);
    r15 = DYMsg(r14, @selector(setPerformsFirstActionWithFullSwipe:), 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x25b438;
    return r14;

label_0x25b438: ;
    goto label_0x25b444;
    goto label_0x25b444;

label_0x25b444: ;
    goto label_0x25b458;
    r16 = __Unwind_Resume(&local_0x38);

label_0x25b41c: ;
label_0x25b458: ;
    return (id)DYVal();
}

// [0x25b45c..0x25b928]
- (void)options {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x20, local_0x48, local_0x70, local_0x98, local_0xc0;
    DYVal v0, v29;
    r1 = DYMsg(self, @selector(job));
    r2 = DYMsg(r1, @selector(removing));
    if (!r2) goto label_0x25b4b8;
    r3 = DYMsg(self, @selector(job));
    r4 = DYMsg(r3, @selector(stop));
    return;

label_0x25b4b8: ;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(v29 - 0x70) = /* weak */ self;
    r6 = DYMsg(@[@"excludeMutual", @"excludeSpecial", @"excludeRemark"], @selector(count));
    if (0 >= r6) goto label_0x25b614;
    r7 = DYMsg(@[@"excludeMutual", @"excludeSpecial", @"excludeRemark"], @selector(objectAtIndexedSubscript:), 0);
    r8 = DYMsg(self, @selector(job));
    r9 = DYMsg(r8, @selector(valueForKey:), r7);
    r10 = DYMsg(r9, @selector(boolValue));
    r11 = DYMsg(@[@"排除互关好友", @"排除特别关注及密友", @"排除有备注用户"], @selector(objectAtIndexedSubscript:), 0);
    r12 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");
    r13 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), r12, 1, (v29 - 0xa8));
    r14 = DYMsg(r5, @selector(addObject:), r13);
    goto label_0x25b4fc;

label_0x25b614: ;
    r15 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"选中当前结果（排除项除外）", 0, &local_0xc0);
    r16 = DYMsg(r5, @selector(addObject:), r15);
    r17 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消选择当前结果", 1, &local_0x98);
    r18 = DYMsg(r5, @selector(addObject:), r17);
    r19 = DYMsg(self, @selector(job));
    r20 = DYMsg(r19, @selector(reading));
    if (!r20) goto label_0x25b728;
    r21 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"停止读取，使用已读用户", 1, &local_0x70);
    r22 = DYMsg(r5, @selector(addObject:), r21);
    goto label_0x25b7b8;

label_0x25b728: ;
    r23 = DYMsg(self, @selector(job));
    r24 = DYMsg(r23, @selector(more));
    if (!(r24 & 1)) goto label_0x25b7b4;
    r25 = DYMsg(self, @selector(job));
    r26 = DYMsg(r25, @selector(waiting));
    if ((r26 & 1)) goto label_0x25b7b8;
    r27 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"继续读取", 1, &local_0x48);
    r28 = DYMsg(r5, @selector(addObject:), r27);
    goto label_0x25b71c;

label_0x25b7b8: ;
    r29 = DYMsg(self, @selector(job));
    r30 = DYMsg(r29, @selector(uncertain));
    r31 = DYMsg(r30, @selector(count));
    if (!r31) goto label_0x25b860;
    r32 = DYMsg(self, @selector(job));
    r33 = DYMsg(r32, @selector(reading));
    if ((r33 & 1)) goto label_0x25b868;
    r34 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"已在抖音核对后解除结果保护", 2, &local_0x20);
    r35 = DYMsg(r5, @selector(addObject:), r34);
    goto label_0x25b868;

label_0x25b868: ;
    r36 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r37 = DYMsg(r5, @selector(addObject:), r36);
    r38 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), self, @"line.3.horizontal.decrease.circle", @"筛选与选择", @"批量选择只作用于当前筛选和搜索结果。特别关注含抖音及插件名单，默认保留；手动排除按账号保存。", r5);
    return;
    goto label_0x25b8dc;
    goto label_0x25b8dc;
    goto label_0x25b8f4;
    goto label_0x25b8f0;
    goto label_0x25b8f8;

label_0x25b8f0: ;

label_0x25b8f8: ;
    goto label_0x25b910;
    goto label_0x25b91c;
    goto label_0x25b91c;

label_0x25b910: ;
    goto label_0x25b920;
    goto label_0x25b91c;

label_0x25b91c: ;
    r39 = __Unwind_Resume(v0);

label_0x25b4fc: ;
label_0x25b71c: ;
label_0x25b7b4: ;
label_0x25b860: ;
label_0x25b8dc: ;
label_0x25b8f4: ;
label_0x25b920: ;
    return;
}

// [0x25b928..0x25bba0]
- (void)confirmClear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x50, local_0x90;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(job));
    r2 = DYMsg(r1, @selector(removing));
    if (!r2) goto label_0x25b980;
    r3 = DYMsg(self, @selector(job));
    r4 = DYMsg(r3, @selector(stop));
    if (stack_chk_guard != stack_chk_guard) goto label_0x25bb9c;
    return;
    r5 = DYMsg(r3, @selector(job));
    r6 = DYMsg(r5, @selector(users));
    r7 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r7) goto label_0x25bb84;

label_0x25b9bc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x25b9cc;
    r8 = DYCallSDK(objc_enumerationMutation, r6);
    r9 = DYMsg(r3, @selector(job));
    r10 = DYMsg(r9, @selector(selected));
    r11 = hook_or_fn_0x258580((*DYVal(v8))[0]);
    r12 = DYMsg(r10, @selector(containsObject:), r11);
    if (!r12) goto label_0x25ba60;
    r13 = DYMsg(r3, @selector(job));
    r14 = DYMsg(r13, @selector(protectedUser:), (*DYVal(v8))[0]);
    goto label_0x25ba64;

label_0x25ba60: ;
    if ((0 + 1) < r7) goto label_0x25b9c0;
    r15 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r15) goto label_0x25b9bc;
    if (!(0 + 0)) goto label_0x25bb8c;
    r16 = DYMsg(r3, @selector(job));
    r17 = DYMsg(r16, @selector(reading));
    if (r17) goto label_0x25bb7c;
    r18 = DYMsg(r3, @selector(job));
    r19 = DYMsg(r18, @selector(waiting));
    if ((r19 & 1)) goto label_0x25bb8c;
    r20 = DYMsg(r3, @selector(job));
    r21 = DYMsg(r20, @selector(account));
    r22 = DYMsg(r3, @selector(job));
    r23 = DYMsg(r22, @selector(generation));
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"将取消关注 %lu 人，排除列表中的用户保留。此操作不能一键撤销。只处理本次已读取并选中的用户。\n\n可以在抖音内切换页面；退后台、切账号会停止。遇到验证请先完成官方验证，未确认的结果不会重复提交。");
    r25 = hook_or_fn_0x192fe4(r3, @"取消选中用户的关注？", r24, @"确认取消关注");

label_0x25bb7c: ;
    goto label_0x25bb88;

label_0x25bb84: ;

label_0x25bb88: ;
    if (stack_chk_guard != v8) goto label_0x25bb9c;
    return;

label_0x25bb9c: ;

label_0x25b980: ;
label_0x25b9c0: ;
label_0x25b9cc: ;
label_0x25ba64: ;
label_0x25bb8c: ;
    return;
}

// [0x25bba0..0x25bbac]
- (id)job {
    return self->_job;
}

// [0x25bbac..0x25bbd8]
- (void)setJob:(id)job {
    self->_job = job;
    return;
}

// [0x25bbd8..0x25bbe4]
- (id)table {
    return self->_table;
}

// [0x25bbe4..0x25bc10]
- (void)setTable:(id)table {
    self->_table = table;
    return;
}

// [0x25bc10..0x25bc1c]
- (id)search {
    return self->_search;
}

// [0x25bc1c..0x25bc48]
- (void)setSearch:(id)search {
    self->_search = search;
    return;
}

// [0x25bc48..0x25bc54]
- (id)scope {
    return self->_scope;
}

// [0x25bc54..0x25bc80]
- (void)setScope:(id)scope {
    self->_scope = scope;
    return;
}

// [0x25bc80..0x25bc8c]
- (id)spinner {
    return self->_spinner;
}

// [0x25bc8c..0x25bcb8]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x25bcb8..0x25bcc4]
- (id)status {
    return self->_status;
}

// [0x25bcc4..0x25bcf0]
- (void)setStatus:(id)status {
    self->_status = status;
    return;
}

// [0x25bcf0..0x25bcfc]
- (id)count {
    return self->_count;
}

// [0x25bcfc..0x25bd28]
- (void)setCount:(id)count {
    self->_count = count;
    return;
}

// [0x25bd28..0x25bd34]
- (id)clearButton {
    return self->_clearButton;
}

// [0x25bd34..0x25bd60]
- (void)setClearButton:(id)clearButton {
    self->_clearButton = clearButton;
    return;
}

// [0x25bd60..0x25bd6c]
- (id)visible {
    return self->_visible;
}

// [0x25bd6c..0x25bd98]
- (void)setVisible:(id)visible {
    self->_visible = visible;
    return;
}


@end
