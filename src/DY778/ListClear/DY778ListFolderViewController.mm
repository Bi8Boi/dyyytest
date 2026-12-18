// ============================================================================
//  DY778ListFolderViewController.mm
//  Subsystem : DY778 / ListClear
//  Hierarchy : DY778ListFolderViewController : UIViewController <UITableViewDataSource, UITableViewDelegate>
//  Layout    : Binary Class @ 0x8848a0 | Instance Size: 200 bytes
//  Members   : 31 ivars, 35 properties, 82 methods, 1 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: AWEFavoriteFileDataController, AWEProfileFavoriteCollectsListResponseModel, DAITheme, DY778ListClearJob, DY778ListFolderPrivacyBadge, DY778ListNativeRequest, NSArray, NSCharacterSet (+25 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x270a2c..0x270f94] // Refs: DY778ListClearJob, NSArray, NSCharacterSet, NSDecimalNumber
DYVal hook_or_fn_0x270a2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal local_0x50, local_0x90, local_0xa0, local_0xb0;
    DYVal stack_chk_guard, v30, v8, v9;
    if (!*(arg0 + 0x30)) goto label_0x270f10;
    r1 = hook_or_fn_0x191df0(*(arg0 + 0x30), v30, arg2, arg3);
    r2 = DYMsg(arg0[0x20], @selector(isEqual:), r1);
    if (!(r2 & 1)) goto label_0x270ee4;
    r3 = hook_or_fn_0x26bfe0(r2, v30, r1, arg3);
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"active");
    r5 = DYMsg(r4, @selector(boolValue));
    if ((r5 & 1)) goto label_0x270f10;
    r6 = DYMsg(*(arg0 + 0x30), @selector(generation));
    r7 = DYMsg(*(arg0 + 0x30), @selector(setGeneration:), (r6 + 1));
    r8 = DYMsg(*(arg0 + 0x30), @selector(request));
    r9 = DYMsg(r8, @selector(cancel));
    r10 = DYMsg(*(arg0 + 0x30), @selector(setRequest:), 0);
    r11 = DYMsg(*(arg0 + 0x30), @selector(setWaiting:), 0);
    r12 = DYMsg(*(arg0 + 0x30), @selector(setResultMessage:), 0);
    r13 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(shared));
    r14 = hook_or_fn_0x191df0(r13, v30, 0, arg3);
    r15 = hook_or_fn_0x271a28(r14, v30, 0, arg3);
    r16 = DYMsg(r14, @selector(length));
    if (!r16) goto label_0x270eec;
    if (!r15) goto label_0x270eec;
    r17 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x28], r17, 0, arg3);
    if (!(r18 & 1)) goto label_0x270ef8;
    r19 = DYMsg(arg0[0x28], @selector(count));
    if (arg0[0x38] > 2) goto label_0x270ef8;
    if (r19 > 0x7d0) goto label_0x270ef8;
    if (arg0[0x38] != 2) goto label_0x270b54;
    r20 = DYMsg(arg0[0x28], @selector(count));
    if (!r20) goto label_0x270ef8;

label_0x270b54: ;
    r21 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r22 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    if (!arg0[0x38]) goto label_0x270e30;
    r23 = DYMsg(arg0[0x28], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xb0, 16);
    if (!r23) goto label_0x270e28;

label_0x270ba0: ;

label_0x270ba8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x270bb8;
    r24 = DYCallSDK(objc_enumerationMutation, arg0[0x28]);

label_0x270bb8: ;
    r25 = hook_or_fn_0x190d78(v8[0], @"totalItemsNumber");
    r26 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r25, r26);
    if (!(r27 & 1)) goto label_0x270bf8;
    r28 = DYMsg(r25, @selector(longLongValue));
    goto label_0x270c50;
    r29 = DYMsg(objc_getClass("NSString"), @selector(class));
    r30 = DYCallSDK(objc_opt_isKindOfClass, r25, r29);
    if (!(r30 & 1)) goto label_0x270c48;
    r31 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r32 = DYMsg(r25, @selector(stringByTrimmingCharactersInSet:), r31);
    r33 = DYMsg(r32, @selector(isEqual:), @"0");
    goto label_0x270c4c;

label_0x270c48: ;

label_0x270c4c: ;

label_0x270c50: ;
    if (arg0[0x38] != 1) goto label_0x270c64;
    if (!(v9 & 1)) goto label_0x270c64;
    if ((v8 & 1)) goto label_0x270e0c;

label_0x270c64: ;
    r34 = hook_or_fn_0x190d78(v8[0], @"favoriteFolderID");
    r35 = hook_or_fn_0x271998(r34, @"favoriteFolderID");
    r36 = hook_or_fn_0x190d78(v8[0], @"authorID");
    r37 = hook_or_fn_0x271998(r36, @"authorID");
    if (!r35) goto label_0x270f48;
    if (!r37) goto label_0x270cd0;
    r38 = DYMsg(r37, @selector(isEqual:), r14);
    if (!r38) goto label_0x270f48;

label_0x270cd0: ;
    r39 = DYMsg(r22, @selector(containsObject:), r35);
    if ((r39 & 1)) goto label_0x270e00;
    r40 = hook_or_fn_0x190d78(v8[0], @"favoriteFolderName", r35);
    r41 = DYMsg(r22, @selector(addObject:), r35);
    r42 = DYMsg(objc_getClass("NSDecimalNumber"), @selector(decimalNumberWithString:), r35);
    r43 = DYMsg(objc_getClass("NSString"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, r40, r43, r35);
    r45 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa0, &local_0x90, 2);
    r46 = DYMsg(r45, @selector(mutableCopy));
    r47 = hook_or_fn_0x190d78(v8[0], @"isSecret", &local_0xa0, &local_0x90);
    r48 = hook_or_fn_0x190d78(v8[0], @"totalItemsNumber", &local_0xa0, &local_0x90);
    r49 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r50 = DYCallSDK(objc_opt_isKindOfClass, r47, r49, &local_0xa0, &local_0x90);
    if (!(r50 & 1)) goto label_0x270db8;
    r51 = DYMsg(r46, @selector(setObject:forKeyedSubscript:), r47, @"isSecret");
    r52 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r53 = DYCallSDK(objc_opt_isKindOfClass, r48, r52, r47, @"isSecret");
    if ((r53 & 1)) goto label_0x270dd0;
    r54 = DYMsg(objc_getClass("NSString"), @selector(class));
    r55 = DYCallSDK(objc_opt_isKindOfClass, r48, r54, r47, @"isSecret");
    if (!(r55 & 1)) goto label_0x270de0;
    r56 = DYMsg(r46, @selector(setObject:forKeyedSubscript:), r48, @"totalItemsNumber");

label_0x270de0: ;
    r57 = DYMsg(r21, @selector(addObject:), r46);
    if ((0 + 1) < r23) goto label_0x270ba8;
    r58 = DYMsg(r45, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0xb0, 16);
    if (r58) goto label_0x270ba0;
    r59 = DYMsg(r47, @selector(active));
    if ((r59 & 1)) goto label_0x270f3c;
    r60 = hook_or_fn_0x271bf0(r47, &local_0x50, &local_0xb0);
    if (!(r60 & 1)) goto label_0x270f3c;
    r61 = hook_or_fn_0x191c70(@"listClear.enabled", kCFBooleanTrue, &local_0x50, &local_0xb0);
    r62 = DYMsg(r47, @selector(setFromSettings:), 1);
    r63 = DYMsg(r47, @selector(setCollectionSelection:), 1);
    r64 = DYMsg(r47, @selector(setCollectionScope:), arg0[0x38]);
    r65 = DYMsg(r47, @selector(setFolders:), r21);
    r66 = DYMsg(r47, @selector(setSelectedFolderIDs:), ((arg0[0x38] == 2) ? DYVal(r22 ) : DYVal(NSArray0__struct)));
    r67 = DYMsg(r47, @selector(setFolderIndex:), 0);
    r68 = DYMsg(r21, @selector(firstObject));
    r69 = DYMsg(r47, @selector(setFolder:), r68);
    r70 = DYMsg(r47, @selector(setReadLimit:), 0x7530);
    r71 = DYMsg(r47, @selector(setReverseOrder:), 0);
    r72 = DYMsg(r47, @selector(startKind:user:owner:mergedContainer:), 1, r58, *(arg0 + 0x30), 0);
    r73 = DYMsg(r47, @selector(active));
    goto label_0x270f6c;
    goto label_0x270f10;

label_0x270eec: ;
    r74 = hook_or_fn_0x192488(@"账号资料已变化，请重新进入");
    r75 = DYMsg(*(arg0 + 0x30), @selector(render));
    if (stack_chk_guard != v8) goto label_0x270f90;
    return *(arg0 + 0x30);
    r76 = hook_or_fn_0x192488(@"已有清理任务正在进行，请先完成或停止");
    goto label_0x270f6c;

label_0x270f48: ;
    r77 = hook_or_fn_0x192488(@"收藏夹信息已变化，请重新读取");
    if (!(0 & 1)) goto label_0x270f0c;
    goto label_0x270f10;

label_0x270f90: ;

label_0x270bf8: ;
label_0x270db8: ;
label_0x270dd0: ;
label_0x270e00: ;
label_0x270e0c: ;
label_0x270e28: ;
label_0x270e30: ;
label_0x270ee4: ;
label_0x270ef8: ;
label_0x270f0c: ;
label_0x270f10: ;
label_0x270f3c: ;
label_0x270f6c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778ListFolderViewController

@implementation DY778ListFolderViewController

// [0x26d07c..0x26e140] // Keys: DYInsSparkPreferencesChangedNotification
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
    DYVal local_0x1b0, local_0x1d8, local_0x1e0, local_0x230, local_0x2a0;
    DYVal stack_chk_guard, v29, v3, v4, v8;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778ListFolderViewController")), @selector(viewDidLoad));
    r2 = DYMsg(self, @selector(setTitle:), @"收藏清理");
    if (!self) goto label_0x26d0d4;
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);

label_0x26d0d4: ;
    r4 = hook_or_fn_0x191df0();
    r5 = DYMsg(self, @selector(setAccount:), r4);
    r6 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r7 = DYMsg(self, @selector(setFolders:), r6);
    r8 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r9 = DYMsg(self, @selector(setSeen:), r8);
    r10 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r11 = DYMsg(self, @selector(setCursors:), r10);
    r12 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r13 = DYMsg(self, @selector(setSelectedIDs:), r12);
    r14 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r15 = DYMsg(self, @selector(setStatus:), r14);
    r16 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleSubheadline));
    r17 = DYMsg(self, @selector(status));
    r18 = DYMsg(r17, @selector(setFont:), r16);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r20 = DYMsg(self, @selector(status));
    r21 = DYMsg(r20, @selector(setTextColor:), r19);
    r22 = DYMsg(self, @selector(status));
    r23 = DYMsg(r22, @selector(setNumberOfLines:), 0);
    r24 = DYMsg(self, @selector(status));
    r25 = DYMsg(r24, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r26 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 2, v3);
    r27 = DYMsg(self, @selector(setTable:), r26);
    r28 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r29 = DYMsg(self, @selector(table));
    r30 = DYMsg(r29, @selector(setBackgroundColor:), r28);
    r31 = DYMsg(self, @selector(table));
    r32 = DYMsg(r31, @selector(setDataSource:), self);
    r33 = DYMsg(self, @selector(table));
    r34 = DYMsg(r33, @selector(setDelegate:), self);
    r35 = DYMsg(self, @selector(table));
    r36 = DYMsg(r35, @selector(setRowHeight:), self);
    r37 = DYMsg(self, @selector(table));
    r38 = DYMsg(r37, @selector(setEstimatedRowHeight:), self);
    r39 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r40 = DYMsg(self, @selector(setCount:), r39);
    r41 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleCaption1));
    r42 = DYMsg(self, @selector(count));
    r43 = DYMsg(r42, @selector(setFont:), r41);
    r44 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r45 = DYMsg(self, @selector(count));
    r46 = DYMsg(r45, @selector(setTextColor:), r44);
    r47 = DYMsg(self, @selector(count));
    r48 = DYMsg(r47, @selector(setTextAlignment:), 1);
    r49 = DYMsg(self, @selector(count));
    r50 = DYMsg(r49, @selector(setNumberOfLines:), 0);
    r51 = DYMsg(self, @selector(count));
    r52 = DYMsg(r51, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r53 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r54 = DYMsg(self, @selector(setClearButton:), r53);
    r55 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r56 = DYMsg(self, @selector(clearButton));
    r57 = DYMsg(r56, @selector(setBackgroundColor:), r55);
    r58 = DYMsg(self, @selector(clearButton));
    r59 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r60 = DYMsg(r58, @selector(setTitleColor:forState:), r59, 0);
    r61 = DYMsg(self, @selector(clearButton));
    r62 = DYMsg(r61, @selector(layer));
    r63 = DYMsg(r62, @selector(setCornerRadius:), 14);
    r64 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleHeadline));
    r65 = DYMsg(self, @selector(clearButton));
    r66 = DYMsg(r65, @selector(titleLabel));
    r67 = DYMsg(r66, @selector(setFont:), r64);
    r68 = DYMsg(self, @selector(clearButton));
    r69 = DYMsg(r68, @selector(titleLabel));
    r70 = DYMsg(r69, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r71 = DYMsg(self, @selector(clearButton));
    r72 = DYMsg(r71, @selector(titleLabel));
    r73 = DYMsg(r72, @selector(setNumberOfLines:), 0);
    r74 = DYMsg(self, @selector(clearButton));
    r75 = DYMsg(r74, @selector(titleLabel));
    r76 = DYMsg(r75, @selector(setTextAlignment:), 1);
    r77 = DYMsg(self, @selector(clearButton));
    r78 = DYMsg(r77, @selector(setContentEdgeInsets:), 1);
    r79 = DYMsg(self, @selector(clearButton));
    r80 = DYMsg(r79, @selector(addTarget:action:forControlEvents:), self, @selector(clearTapped), 64);
    r81 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    r82 = DYMsg(self, @selector(setTaskButton:), r81);
    r83 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleSubheadline));
    r84 = DYMsg(self, @selector(taskButton));
    r85 = DYMsg(r84, @selector(titleLabel));
    r86 = DYMsg(r85, @selector(setFont:), r83);
    r87 = DYMsg(self, @selector(taskButton));
    r88 = DYMsg(r87, @selector(titleLabel));
    r89 = DYMsg(r88, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r90 = DYMsg(self, @selector(taskButton));
    r91 = DYMsg(r90, @selector(addTarget:action:forControlEvents:), self, @selector(taskTapped), 64);
    r92 = DYMsg(DYMsg(objc_getClass("UIProgressView"), @selector(alloc)), @selector(initWithProgressViewStyle:), 0);
    r93 = DYMsg(self, @selector(setProgress:), r92);
    r94 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    r95 = DYMsg(self, @selector(progress));
    r96 = DYMsg(r95, @selector(setProgressTintColor:), r94);
    r97 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 101);
    r98 = DYMsg(self, @selector(setSpinner:), r97);
    r99 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r100 = DYMsg(self, @selector(spinner));
    r101 = DYMsg(r100, @selector(setColor:), r99);
    r102 = DYMsg(self, @selector(progress));
    r103 = DYMsg(self, @selector(count));
    r104 = DYMsg(self, @selector(taskButton));
    r105 = DYMsg(self, @selector(clearButton));
    r106 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 4);
    r107 = DYMsg(DYMsg(objc_getClass("UIStackView"), @selector(alloc)), @selector(initWithArrangedSubviews:), r106);
    r108 = DYMsg(r107, @selector(setAxis:), 1);
    r109 = DYMsg(r107, @selector(setSpacing:), 1);
    r110 = DYMsg(self, @selector(status));
    r111 = DYMsg(self, @selector(table));
    r112 = DYMsg(self, @selector(spinner));
    r113 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x2a0, 4);
    r114 = DYMsg(r113, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, (v29 - 0x100), 16);
    if (!r114) goto label_0x26d838;

label_0x26d7e8: ;

label_0x26d7ec: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x26d7fc;
    r115 = DYCallSDK(objc_enumerationMutation, r113);

label_0x26d7fc: ;
    r116 = DYMsg(v8[0], @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r117 = DYMsg(self, @selector(view));
    r118 = DYMsg(r117, @selector(addSubview:), v8[0]);
    if ((0 + 1) < r114) goto label_0x26d7ec;
    r119 = DYMsg(r113, @selector(countByEnumeratingWithState:objects:count:), &local_0x1e0, (v29 - 0x100), 16);
    if (r119) goto label_0x26d7e8;
    r120 = DYMsg(self, @selector(view));
    r121 = DYMsg(r120, @selector(safeAreaLayoutGuide));
    r122 = DYMsg(self, @selector(status));
    r123 = DYMsg(r122, @selector(topAnchor));
    r124 = DYMsg(r121, @selector(topAnchor));
    r125 = DYMsg(r124, @selector(constraintEqualToAnchor:constant:), &local_0x1e0, (v29 - 0x100));
    r126 = DYMsg(self, @selector(status));
    r127 = DYMsg(r126, @selector(leadingAnchor));
    r128 = DYMsg(r121, @selector(leadingAnchor));
    r129 = DYMsg(r128, @selector(constraintEqualToAnchor:constant:), &local_0x1e0, (v29 - 0x100));
    r130 = DYMsg(self, @selector(status));
    r131 = DYMsg(r130, @selector(trailingAnchor));
    r132 = DYMsg(r121, @selector(trailingAnchor));
    r133 = DYMsg(r132, @selector(constraintEqualToAnchor:constant:), &local_0x1e0, (v29 - 0x100));
    r134 = DYMsg(self, @selector(table));
    r135 = DYMsg(r134, @selector(topAnchor));
    r136 = DYMsg(self, @selector(status));
    r137 = DYMsg(r136, @selector(bottomAnchor));
    r138 = DYMsg(r137, @selector(constraintEqualToAnchor:constant:), &local_0x1e0, (v29 - 0x100));
    r139 = DYMsg(self, @selector(table));
    r140 = DYMsg(r139, @selector(leadingAnchor));
    r141 = DYMsg(self, @selector(view));
    r142 = DYMsg(r141, @selector(leadingAnchor));
    r143 = DYMsg(r142, @selector(constraintEqualToAnchor:), &local_0x1e0);
    r144 = DYMsg(self, @selector(table));
    r145 = DYMsg(r144, @selector(trailingAnchor));
    r146 = DYMsg(self, @selector(view));
    r147 = DYMsg(r146, @selector(trailingAnchor));
    r148 = DYMsg(r147, @selector(constraintEqualToAnchor:), &local_0x1e0);
    r149 = DYMsg(r107, @selector(topAnchor));
    r150 = DYMsg(self, @selector(table));
    r151 = DYMsg(r150, @selector(bottomAnchor));
    r152 = DYMsg(r151, @selector(constraintEqualToAnchor:constant:), &local_0x1e0, (v29 - 0x100));
    r153 = DYMsg(r107, @selector(leadingAnchor));
    r154 = DYMsg(self, @selector(status));
    r155 = DYMsg(r154, @selector(leadingAnchor));
    r156 = DYMsg(r155, @selector(constraintEqualToAnchor:), &local_0x1e0);
    r157 = DYMsg(r107, @selector(trailingAnchor));
    r158 = DYMsg(self, @selector(status));
    r159 = DYMsg(r158, @selector(trailingAnchor));
    r160 = DYMsg(r159, @selector(constraintEqualToAnchor:), &local_0x1e0);
    r161 = DYMsg(r107, @selector(bottomAnchor));
    r162 = DYMsg(r121, @selector(bottomAnchor));
    r163 = DYMsg(r162, @selector(constraintEqualToAnchor:constant:), &local_0x1e0, (v29 - 0x100));
    r164 = DYMsg(self, @selector(clearButton));
    r165 = DYMsg(r164, @selector(heightAnchor));
    r166 = DYMsg(r165, @selector(constraintGreaterThanOrEqualToConstant:), &local_0x1e0);
    r167 = DYMsg(self, @selector(taskButton));
    r168 = DYMsg(r167, @selector(heightAnchor));
    r169 = DYMsg(r168, @selector(constraintGreaterThanOrEqualToConstant:), &local_0x1e0);
    r170 = DYMsg(self, @selector(spinner));
    r171 = DYMsg(r170, @selector(centerXAnchor));
    r172 = DYMsg(self, @selector(table));
    r173 = DYMsg(r172, @selector(centerXAnchor));
    r174 = DYMsg(r171, @selector(constraintEqualToAnchor:), r173);
    r175 = DYMsg(self, @selector(spinner));
    r176 = DYMsg(r175, @selector(centerYAnchor));
    r177 = DYMsg(self, @selector(table));
    r178 = DYMsg(r177, @selector(centerYAnchor));
    r179 = DYMsg(r176, @selector(constraintEqualToAnchor:), r178);
    r180 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x230, 14);
    r181 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r180);
    r182 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r183 = DYMsg(r182, @selector(addObserver:selector:name:object:), self, @selector(background), DYVal(UIApplicationDidEnterBackgroundNotification), 0);
    r184 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r185 = DYMsg(r184, @selector(addObserver:selector:name:object:), self, @selector(taskChanged), @"DY778ListClearChanged", 0);
    r186 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r187 = DYMsg(r186, @selector(addObserver:selector:name:object:), self, @selector(render), @"DYInsSparkPreferencesChangedNotification", 0);
    r188 = hook_or_fn_0x26bfe0(r186, self, @selector(render));
    r189 = DYMsg(r188, @selector(objectForKeyedSubscript:), @"active");
    r190 = DYMsg(r189, @selector(boolValue));
    if (!r190) goto label_0x26e048;
    r191 = DYMsg(r188, @selector(objectForKeyedSubscript:), @"taskID");
    r192 = DYMsg(self, @selector(setTaskID:), r191);
    r193 = DYMsg(self, @selector(setWasRunning:), 1);
    r194 = DYMsg(r188, @selector(objectForKeyedSubscript:), @"allWorks");
    r195 = DYMsg(r194, @selector(boolValue));
    r196 = DYMsg(self, @selector(setAllWorks:), r195);
    r197 = DYMsg(r188, @selector(objectForKeyedSubscript:), @"unclassified");
    r198 = DYMsg(r197, @selector(boolValue));
    r199 = DYMsg(self, @selector(setUnclassified:), r198);
    r200 = DYMsg(self, @selector(selectedIDs));
    r201 = DYMsg(r188, @selector(objectForKeyedSubscript:), @"folderIDs");
    r202 = DYMsg(r200, @selector(addObjectsFromArray:), r201);
    r203 = DYMsg(self, @selector(folders));
    r204 = DYMsg(r188, @selector(objectForKeyedSubscript:), @"folders");
    r205 = DYMsg(r203, @selector(addObjectsFromArray:), r204);
    goto label_0x26e050;

label_0x26e048: ;
    r206 = DYMsg(self, @selector(reloadFolders));

label_0x26e050: ;
    *&local_0x1d8 = /* weak */ self;
    r207 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 1, &local_0x1b0, v4);
    r208 = DYMsg(self, @selector(setTimer:), r207);
    r209 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r210 = DYMsg(self, @selector(timer));
    r211 = DYMsg(r209, @selector(addTimer:forMode:), r210, DYVal(NSRunLoopCommonModes));
    r212 = DYMsg(self, @selector(render));
    if (stack_chk_guard != NSRunLoopCommonModes) goto label_0x26e120;
    return;

label_0x26e120: ;
    goto label_0x26e128;

label_0x26e128: ;
    goto label_0x26e13c;
    r213 = __Unwind_Resume(&local_0x1d8);

label_0x26d838: ;
label_0x26e13c: ;
    return;
}

// [0x26e140..0x26e1c0]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self, @selector(timer));
    r4 = DYMsg(r3, @selector(invalidate));
    r5 = DYMsg(self, @selector(request));
    r6 = DYMsg(r5, @selector(cancel));
    r7 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778ListFolderViewController")), @selector(dealloc));
    return;
}

// [0x26e1c0..0x26e280]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778ListFolderViewController")), @selector(viewDidDisappear:), viewDidDisappear);
    r2 = DYMsg(self, @selector(isMovingFromParentViewController));
    if ((r2 & 1)) goto label_0x26e21c;
    r3 = DYMsg(self, @selector(isBeingDismissed));
    if ((r3 & 1)) goto label_0x26e21c;
    r4 = DYMsg(self, @selector(navigationController));
    r5 = DYMsg(r4, @selector(isBeingDismissed));
    if (!r5) goto label_0x26e278;
    r6 = DYMsg(self, @selector(generation));
    r7 = DYMsg(self, @selector(setGeneration:), (r6 + 1));
    r8 = DYMsg(self, @selector(request));
    r9 = DYMsg(r8, @selector(cancel));
    r10 = DYMsg(self, @selector(setRequest:), 0);
    r11 = DYMsg(self, @selector(timer));
    r12 = DYMsg(r11, @selector(invalidate));
    r13 = DYMsg(self, @selector(setTimer:), 0);
    r14 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r15 = DYMsg(r14, @selector(removeObserver:), self);

label_0x26e278: ;
    return;

label_0x26e21c: ;
    return;
}

// [0x26e280..0x26e4dc]
- (void)reloadFolders {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal v2;
    r1 = DYMsg(self, @selector(waiting));
    if (!(r1 & 1)) goto label_0x26e2a8;

label_0x26e2a0: ;
    return;

label_0x26e2a8: ;
    r2 = hook_or_fn_0x26bfe0();
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"active");
    r4 = DYMsg(r3, @selector(boolValue));
    if (!(r4 & 1)) goto label_0x26e2d4;
    goto label_0x26e4d0;

label_0x26e2d4: ;
    r5 = DYMsg(self, @selector(account));
    r6 = hook_or_fn_0x191df0(r5);
    r7 = DYMsg(r5, @selector(isEqual:), r6);
    if (!r7) goto label_0x26e2a0;
    r8 = DYMsg(self, @selector(generation));
    r9 = DYMsg(self, @selector(setGeneration:), (r8 + 1));
    r10 = DYMsg(self, @selector(request));
    r11 = DYMsg(r10, @selector(cancel));
    r12 = DYMsg(self, @selector(setRequest:), 0);
    r13 = DYMsg(self, @selector(setFirst:), 1);
    r14 = DYMsg(self, @selector(setMore:), 1);
    r15 = DYMsg(self, @selector(setFailed:), 0);
    r16 = DYMsg(self, @selector(setPages:), 0);
    r17 = DYMsg(self, @selector(setCheckpoint:), 0);
    r18 = DYMsg(self, @selector(folders));
    r19 = DYMsg(r18, @selector(removeAllObjects));
    r20 = DYMsg(self, @selector(seen));
    r21 = DYMsg(r20, @selector(removeAllObjects));
    r22 = DYMsg(self, @selector(cursors));
    r23 = DYMsg(r22, @selector(removeAllObjects));
    r24 = DYMsg(self, @selector(selectedIDs));
    r25 = DYMsg(r24, @selector(removeAllObjects));
    r26 = DYMsg(self, @selector(setAllFolders:), 0);
    r27 = DYMsg(self, @selector(setAllWorks:), 0);
    r28 = DYMsg(self, @selector(setUnclassified:), 0);
    r29 = hook_or_fn_0x271a28(r28, 0);
    r30 = DYMsg(DYCallSDK(NSClassFromString, @"AWEFavoriteFileDataController"), @selector(new));
    r31 = DYMsg(self, @selector(setReader:), r30);
    if (!r29) goto label_0x26e4b0;
    r32 = DYMsg(self, @selector(reader));
    if (!r32) goto label_0x26e4b0;
    r33 = DYMsg(self, @selector(reader));
    r34 = DYMsg(self, @selector(account));
    r35 = hook_or_fn_0x190f6c(r33, @"toUserID", r34);
    if (!r35) goto label_0x26e4a4;
    r36 = DYMsg(self, @selector(reader));
    r37 = hook_or_fn_0x190d78(r29, @"secUserID", r34);
    r38 = hook_or_fn_0x190f6c(r36, @"toUserSecID", r37);
    if (!(r38 & 1)) goto label_0x26e4b0;
    r39 = DYMsg(self, @selector(setMessage:), @"正在读取收藏文件夹…");
    goto label_0x26e4c0;

label_0x26e4b0: ;
    r40 = DYMsg(self, @selector(setMessage:), @"账号资料或收藏分类接口不可用，请回到主页刷新后重试");
    r41 = DYMsg(self, @selector(setFailed:), 1);

label_0x26e4c0: ;
    r42 = DYCallSDK(CACurrentMediaTime);
    r43 = DYMsg(self, @selector(setNextAt:), v2);
    r44 = DYMsg(self, @selector(render));
    r45 = DYMsg(self, @selector(tick));

label_0x26e4d0: ;
    return;

label_0x26e4a4: ;
    return;
}

// [0x26e4dc..0x26e538]
- (void)background {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(generation));
    r2 = DYMsg(self, @selector(setGeneration:), (r1 + 1));
    r3 = DYMsg(self, @selector(request));
    r4 = DYMsg(r3, @selector(cancel));
    r5 = DYMsg(self, @selector(setRequest:), 0);
    r6 = DYMsg(self, @selector(setWaiting:), 0);
    r7 = DYMsg(self, @selector(more));
    if (!r7) goto label_0x26e528;
    r8 = DYMsg(self, @selector(setFailed:), 1);
    r9 = DYMsg(self, @selector(setMessage:), @"分类读取已暂停，可回到前台后继续");

label_0x26e528: ;
    DYMsg(self, @selector(render));
    return;
}

// [0x26e538..0x26e708]
- (void)taskChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = hook_or_fn_0x26bfe0(self, v30);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"active");
    r3 = DYMsg(r2, @selector(boolValue));
    if (!r3) goto label_0x26e5b0;
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"taskID");
    r5 = DYMsg(self, @selector(setTaskID:), r4);
    r6 = DYMsg(self, @selector(setWasRunning:), 1);
    goto label_0x26e6f8;

label_0x26e5b0: ;
    r7 = DYMsg(self, @selector(wasRunning));
    if (!r7) goto label_0x26e6f8;
    r8 = DYMsg(self, @selector(setWasRunning:), 0);
    r9 = DYMsg(self, @selector(taskID));
    r10 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"taskID");
    r11 = DYMsg(r9, @selector(isEqual:), r10);
    if (!r11) goto label_0x26e61c;
    r12 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"message");
    goto label_0x26e624;

label_0x26e61c: ;
    r13 = DYMsg(self, @selector(setResultMessage:), @"账号或任务已变化，请重新进入");
    if (!r11) goto label_0x26e634;
    r14 = DYMsg(self, @selector(selectedIDs));
    r15 = DYMsg(r14, @selector(removeAllObjects));
    r16 = DYMsg(self, @selector(setAllWorks:), 0);
    r17 = DYMsg(self, @selector(setUnclassified:), 0);
    r18 = DYMsg(self, @selector(setAllFolders:), 0);
    r19 = DYMsg(self, @selector(view));
    r20 = DYMsg(r19, @selector(window));
    if (!r20) goto label_0x26e6f4;
    r21 = DYMsg(self, @selector(account));
    r22 = hook_or_fn_0x191df0(r21, 0);
    r23 = DYMsg(r21, @selector(isEqual:), r22);
    if (!r23) goto label_0x26e6f8;
    *&local_0x28 = /* weak */ self;
    r24 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, r22);
    goto label_0x26e6f8;
    r25 = DYMsg(self, @selector(render));
    return;

label_0x26e624: ;
label_0x26e634: ;
label_0x26e6f4: ;
label_0x26e6f8: ;
    return;
}

// [0x26e708..0x26ef24]
- (void)render {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107;
    DYVal local_0x18;
    DYVal stack_chk_guard, v0, v2;
    r1 = DYMsg(self, @selector(isViewLoaded));
    if (!r1) goto label_0x26eea8;
    if (!self) goto label_0x26e73c;
    r2 = DYMsg(objc_getClass("DAITheme"), @selector(applyAmberStyleToViewController:), self);

label_0x26e73c: ;
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(canvasBg));
    r4 = DYMsg(self, @selector(table));
    r5 = DYMsg(r4, @selector(setBackgroundColor:), r3);
    r6 = hook_or_fn_0x26bfe0(r3, r3);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"active");
    r8 = DYMsg(r7, @selector(boolValue));
    r9 = DYMsg(self, @selector(account));
    r10 = hook_or_fn_0x191df0(r9, @"active");
    r11 = DYMsg(r9, @selector(isEqual:), r10);
    if (!r11) goto label_0x26e7dc;
    if (!r8) goto label_0x26e7ec;
    r12 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"message");
    goto label_0x26e7fc;
    goto label_0x26e808;

label_0x26e7ec: ;
    r13 = DYMsg(self, @selector(message));

label_0x26e7fc: ;

label_0x26e808: ;
    r14 = DYMsg(self, @selector(status));
    r15 = DYMsg(r14, @selector(setText:), v0);
    if (!0) goto label_0x26e828;

label_0x26e828: ;
    if (!r8) goto label_0x26e830;

label_0x26e830: ;
    if (!(r8 & 1)) goto label_0x26e85c;
    r16 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"removing");
    r17 = DYMsg(r16, @selector(boolValue));
    goto label_0x26e908;

label_0x26e85c: ;
    r18 = DYMsg(self, @selector(resultMessage));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x26e904;
    r20 = DYMsg(self, @selector(resultMessage));
    r21 = DYMsg(self, @selector(status));
    r22 = DYMsg(r21, @selector(text));
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@\n%@");
    r24 = DYMsg(self, @selector(status));
    r25 = DYMsg(r24, @selector(setText:), r23);

label_0x26e904: ;

label_0x26e908: ;
    r26 = DYMsg(self, @selector(progress));
    r27 = DYMsg(r26, @selector(setHidden:), 1);
    if (!r8) goto label_0x26e928;
    r28 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"total");
    r29 = DYMsg(r28, @selector(unsignedIntegerValue));
    if (!r29) goto label_0x26e988;
    r30 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"confirmed");
    r31 = DYMsg(r30, @selector(floatValue));
    r32 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"total");
    r33 = DYMsg(r32, @selector(floatValue));
    goto label_0x26e98c;

label_0x26e988: ;

label_0x26e98c: ;
    r34 = DYMsg(self, @selector(progress));
    r35 = DYMsg(r34, @selector(setProgress:), v2);
    if (!r29) goto label_0x26e9b8;
    if (!r8) goto label_0x26ea18;
    r36 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"total");
    r37 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"confirmed");
    r38 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已读取 %@ 项 · 已确认取消 %@ 项");
    goto label_0x26ea2c;
    r39 = DYMsg(self, @selector(allWorks));
    if (!(r39 & 1)) goto label_0x26eac0;

label_0x26ea2c: ;
    r40 = DYMsg(self, @selector(count));
    r41 = DYMsg(r40, @selector(setText:), @"已选择全部作品收藏，包含未分类作品");
    if (!0) goto label_0x26ea54;

label_0x26ea54: ;
    if (!r8) goto label_0x26ea70;
    goto label_0x26ea78;

label_0x26ea70: ;

label_0x26ea78: ;
    r42 = DYMsg(self, @selector(clearButton));
    r43 = DYMsg(r42, @selector(setTitle:forState:), @"清理选中收藏", 0);
    if (!(r40 & 1)) goto label_0x26eaac;
    goto label_0x26eaf4;
    r44 = DYMsg(self, @selector(waiting));
    if (!(r44 & 1)) goto label_0x26eae4;
    goto label_0x26eaf4;

label_0x26eac0: ;
    r45 = DYMsg(self, @selector(unclassified));
    if (!r45) goto label_0x26ecb0;
    r46 = DYMsg(self, @selector(more));
    if (!(r46 & 1)) goto label_0x26eed4;
    goto label_0x26ea2c;
    r47 = DYMsg(self, @selector(allWorks));
    if (!(r47 & 1)) goto label_0x26ecf0;

label_0x26eaec: ;

label_0x26eaf4: ;
    r48 = DYMsg(self, @selector(clearButton));
    r49 = DYMsg(r48, @selector(setEnabled:), 1);
    if (!0) goto label_0x26eb18;

label_0x26eb18: ;
    r50 = DYMsg(self, @selector(clearButton));
    r51 = DYMsg(r50, @selector(isEnabled));
    r52 = DYMsg(self, @selector(clearButton));
    r53 = DYMsg(r52, @selector(setAlpha:), 0.45);
    r54 = DYMsg(self, @selector(waiting));
    if (!r54) goto label_0x26eb90;
    r55 = DYCallSDK(CACurrentMediaTime, r54);
    r56 = DYMsg(self, @selector(waitingAt));
    if ((r8 & 1)) goto label_0x26eb98;
    r57 = DYMsg(self, @selector(failed));
    goto label_0x26eb9c;

label_0x26eb90: ;
    if (!(r8 & 1)) goto label_0x26eb80;

label_0x26eb98: ;

label_0x26eb9c: ;
    r58 = DYMsg(self, @selector(taskButton));
    r59 = DYMsg(r58, @selector(setHidden:), v2);
    r60 = DYMsg(self, @selector(taskButton));
    r61 = DYMsg(r60, @selector(setTitle:forState:), ((r8 != 0) ? @"查看清理进度 / 处理暂停" : ((0 != 0) ? DYVal(@"停止分类读取，保留已读" ) : DYVal(@"继续读取分类"))), 0);
    if (!r11) goto label_0x26ec14;
    if (!(((0 != 0) ? DYVal(@"停止分类读取，保留已读" ) : DYVal(@"继续读取分类")) & 1)) goto label_0x26ec0c;
    goto label_0x26ec14;
    r62 = DYMsg(self, @selector(waiting));

label_0x26ec14: ;
    r63 = DYMsg(self, @selector(taskButton));
    r64 = DYMsg(r63, @selector(setEnabled:), 1);
    r65 = DYMsg(self, @selector(allFolders));
    if ((r65 & 1)) goto label_0x26ed40;
    r66 = DYMsg(self, @selector(allWorks));
    if (!(r66 & 1)) goto label_0x26ec54;
    goto label_0x26ed40;

label_0x26ec54: ;
    r67 = DYMsg(self, @selector(folders));
    r68 = DYMsg(r67, @selector(count));
    if (!r68) goto label_0x26ed38;
    r69 = DYMsg(self, @selector(selectedIDs));
    r70 = DYMsg(r69, @selector(count));
    r71 = DYMsg(self, @selector(folders));
    r72 = DYMsg(r71, @selector(count));
    goto label_0x26ed3c;

label_0x26ecb0: ;
    r73 = DYMsg(self, @selector(selectedIDs));
    r74 = DYMsg(r73, @selector(count));
    r75 = DYMsg(g_data_0x79fa50, @selector(stringWithFormat:), @"已选 %lu 个文件夹 · 重复作品只处理一次");
    goto label_0x26ea2c;

label_0x26ecf0: ;
    r76 = DYMsg(self, @selector(unclassified));
    if (!r76) goto label_0x26ed0c;
    r77 = DYMsg(self, @selector(more));
    if ((r77 & 1)) goto label_0x26ed0c;
    r78 = DYMsg(self, @selector(failed));
    if (!r78) goto label_0x26eaec;

label_0x26ed0c: ;
    r79 = DYMsg(self, @selector(selectedIDs));
    r80 = DYMsg(r79, @selector(count));
    if (!r80) goto label_0x26ef08;
    r81 = DYMsg(self, @selector(allFolders));
    if (!r81) goto label_0x26ef14;
    r82 = DYMsg(self, @selector(more));
    goto label_0x26ef0c;

label_0x26ed38: ;

label_0x26ed40: ;
    r83 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithTitle:style:target:action:), 1, 0, self, @selector(selectAll));
    if (!(r40 & 1)) goto label_0x26ed6c;
    goto label_0x26ed88;

label_0x26ed6c: ;
    r84 = DYMsg(self, @selector(folders));
    r85 = DYMsg(r84, @selector(count));
    r86 = DYMsg(r83, @selector(setEnabled:), (r85 != 0));
    if ((r40 & 1)) goto label_0x26ed94;

label_0x26ed94: ;
    r87 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:), @"arrow.clockwise");
    r88 = DYMsg(DYMsg(objc_getClass("UIBarButtonItem"), @selector(alloc)), @selector(initWithImage:style:target:action:), r87, 0, self, @selector(reloadFolders));
    r89 = DYMsg(r88, @selector(setAccessibilityLabel:), @"重新读取收藏分类");
    if ((r40 & 1)) goto label_0x26edf4;
    r90 = DYMsg(self, @selector(waiting));
    if (!(r90 & 1)) goto label_0x26eeb8;

label_0x26edf4: ;

label_0x26edf8: ;
    r91 = DYMsg(r88, @selector(setEnabled:), v2);
    r92 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x18, 2);
    r93 = DYMsg(self, @selector(navigationItem));
    r94 = DYMsg(r93, @selector(setRightBarButtonItems:), r92);
    if ((r8 & 1)) goto label_0x26ee68;
    r95 = DYMsg(self, @selector(failed));
    if ((r95 & 1)) goto label_0x26ee68;
    r96 = DYMsg(self, @selector(more));
    if (!r96) goto label_0x26ee68;
    r97 = DYMsg(self, @selector(folders));
    r98 = DYMsg(r97, @selector(count));
    if (!r98) goto label_0x26eef0;

label_0x26ee68: ;
    r99 = DYMsg(self, @selector(spinner));
    r100 = DYMsg(r99, @selector(stopAnimating));
    r101 = DYMsg(self, @selector(table));
    r102 = DYMsg(r101, @selector(reloadData));
    if (stack_chk_guard != stack_chk_guard) goto label_0x26ef20;
    return;
    r103 = DYMsg(r101, @selector(more));
    if (!r103) goto label_0x26eecc;
    r104 = DYMsg(r101, @selector(failed));
    goto label_0x26edf8;

label_0x26eecc: ;
    goto label_0x26edf8;
    r105 = DYMsg(r101, @selector(failed));
    goto label_0x26ea2c;

label_0x26eef0: ;
    r106 = DYMsg(r101, @selector(spinner));
    r107 = DYMsg(r106, @selector(startAnimating));
    goto label_0x26ee80;

label_0x26ef08: ;

label_0x26ef0c: ;
    goto label_0x26eaf4;

label_0x26ef14: ;
    goto label_0x26eaf4;

label_0x26ef20: ;

label_0x26e7dc: ;
label_0x26e928: ;
label_0x26e9b8: ;
label_0x26ea18: ;
label_0x26eaac: ;
label_0x26eae4: ;
label_0x26eb80: ;
label_0x26ec0c: ;
label_0x26ed3c: ;
label_0x26ed88: ;
label_0x26ee80: ;
label_0x26eea8: ;
label_0x26eeb8: ;
label_0x26eed4: ;
    return;
}

// [0x26ef24..0x26f0b4]
- (void)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(account));
    r2 = hook_or_fn_0x191df0(r1);
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    if (!(r3 & 1)) goto label_0x26efbc;
    r4 = hook_or_fn_0x26bfe0(r1, r2);
    r5 = DYMsg(r4, @selector(objectForKeyedSubscript:), @"active");
    r6 = DYMsg(r5, @selector(boolValue));
    if ((r6 & 1)) goto label_0x26efb4;
    r7 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r8 = DYMsg(r7, @selector(applicationState));
    if (!r8) goto label_0x26f01c;

label_0x26efb4: ;
    return;
    r9 = DYMsg(self, @selector(generation));
    r10 = DYMsg(self, @selector(setGeneration:), (r9 + 1));
    r11 = DYMsg(self, @selector(request));
    r12 = DYMsg(r11, @selector(cancel));
    r13 = DYMsg(self, @selector(setRequest:), 0);
    r14 = DYMsg(self, @selector(setWaiting:), 0);
    r15 = DYMsg(self, @selector(setFailed:), 1);
    r16 = DYMsg(self, @selector(setMessage:), @"账号已变化，请重新进入");
    r17 = DYMsg(self, @selector(timer));
    r18 = DYMsg(r17, @selector(invalidate));
    r19 = DYMsg(self, @selector(setTimer:), 0);

label_0x26f010: ;
    DYMsg(self, @selector(render));
    return;
    r20 = DYMsg(self, @selector(waiting));
    if (!r20) goto label_0x26f038;
    r21 = DYCallSDK(CACurrentMediaTime, r20);
    r22 = DYMsg(self, @selector(waitingAt));
    if ((d8 - d0) >= 30) goto label_0x26f0a4;

label_0x26f038: ;
    r23 = hook_or_fn_0x271ca8();
    if (!r23) goto label_0x26f060;
    r24 = DYMsg(self, @selector(setMessage:), @"请完成抖音验证，已读分类保留");
    r25 = DYCallSDK(CACurrentMediaTime, r24, @"请完成抖音验证，已读分类保留");
    r26 = DYMsg(self, @selector(setNextAt:), @"请完成抖音验证，已读分类保留");
    goto label_0x26f010;
    r27 = DYMsg(self, @selector(waiting));
    if ((r27 & 1)) goto label_0x26efb4;
    r28 = DYMsg(self, @selector(failed));
    if ((r28 & 1)) goto label_0x26efb4;
    r29 = DYMsg(self, @selector(more));
    if (!r29) goto label_0x26efb4;
    r30 = DYCallSDK(CACurrentMediaTime, r29, @"请完成抖音验证，已读分类保留");
    r31 = DYMsg(self, @selector(nextAt));
    if (d8 > (d0 + 3)) goto label_0x26efb4;
    DYMsg(self, @selector(loadPage));
    return;

label_0x26f0a4: ;
    r32 = DYMsg(self, @selector(setMessage:), @"仍在等待分类回执，已读文件夹保留");
    goto label_0x26f010;

label_0x26efbc: ;
label_0x26f01c: ;
label_0x26f060: ;
    return;
}

// [0x26f0b4..0x26f25c]
- (void)resume {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(self, @selector(waiting));
    if ((r1 & 1)) goto label_0x26f248;
    r2 = DYMsg(self, @selector(failed));
    if (!r2) goto label_0x26f248;
    r3 = DYMsg(self, @selector(account));
    r4 = hook_or_fn_0x191df0(r3, v30);
    r5 = DYMsg(r3, @selector(isEqual:), r4);
    if (!r5) goto label_0x26f248;
    r6 = hook_or_fn_0x271a28(r3, v30, r4);
    r7 = DYMsg(DYCallSDK(NSClassFromString, @"AWEFavoriteFileDataController"), @selector(new));
    if (!r6) goto label_0x26f240;
    if (!r7) goto label_0x26f240;
    r8 = DYMsg(self, @selector(account));
    r9 = hook_or_fn_0x190f6c(r7, @"toUserID", r8);
    if (!(r9 & 1)) goto label_0x26f23c;
    r10 = hook_or_fn_0x190d78(r6, @"secUserID", r8);
    r11 = hook_or_fn_0x190f6c(r7, @"toUserSecID", r10);
    if (!r11) goto label_0x26f240;
    r12 = DYMsg(self, @selector(checkpoint));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r13) goto label_0x26f20c;

label_0x26f1ac: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x26f1bc;
    r14 = DYCallSDK(objc_enumerationMutation, r12);
    r15 = DYMsg(self, @selector(checkpoint));
    r16 = DYMsg(r15, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r17 = hook_or_fn_0x190f6c(r7, (*DYVal(v8))[0], r16);
    if (!r17) goto label_0x26f23c;
    if ((0 + 1) < r13) goto label_0x26f1b0;
    r18 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r18) goto label_0x26f1ac;
    r19 = DYMsg(self, @selector(setReader:), r7);
    r20 = DYMsg(self, @selector(setFailed:), 0);
    r21 = DYCallSDK(CACurrentMediaTime, r20, (*DYVal(v8))[0], 0, &local_0x40);
    r22 = DYMsg(self, @selector(setNextAt:), 0);
    r23 = DYMsg(self, @selector(setMessage:), @"即将继续读取分类");
    r24 = DYMsg(self, @selector(render));
    goto label_0x26f240;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x26f258;
    return;

label_0x26f258: ;

label_0x26f1b0: ;
label_0x26f1bc: ;
label_0x26f20c: ;
label_0x26f23c: ;
label_0x26f240: ;
label_0x26f248: ;
    return;
}

// [0x26f25c..0x26f4ec]
- (void)loadPage {
    DYVal r1, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, tmp2;
    DYVal local_0x38, local_0x68, local_0x70, local_0x8, local_0xb8;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(first));
    tmp2 = ((r1 != 0) ? DYVal(@"refreshWithPlayTime) : DYVal(videoTIme:itemID:block:" : @"loadMoreWithPlayTime:videoTIme:itemID:block:"));
    r3 = DYMsg(self, @selector(reader));
    r4 = hook_or_fn_0x2718f0(r3, tmp2, "v", "@@@@");
    if (!(r4 & 1)) goto label_0x26f498;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r6 = DYMsg(@[@"cursor", @"hasMore"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb8, 16);
    if (!r6) goto label_0x26f364;

label_0x26f300: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x26f310;
    r7 = DYCallSDK(objc_enumerationMutation, @[@"cursor", @"hasMore"]);
    r8 = DYMsg(self, @selector(reader));
    r9 = hook_or_fn_0x190d78(r8, (*DYVal(v8))[0]);
    if (!r9) goto label_0x26f344;
    r10 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r9, (*DYVal(v8))[0]);
    if ((0 + 1) < r6) goto label_0x26f304;
    r11 = DYMsg(@[@"cursor", @"hasMore"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0xb8, 16);
    if (r11) goto label_0x26f300;
    r12 = DYMsg(self, @selector(setCheckpoint:), r5);
    r13 = DYMsg(self, @selector(setWaiting:), 1);
    r14 = DYCallSDK(CACurrentMediaTime, r13, (*DYVal(v8))[0], 1, &local_0xb8);
    r15 = DYMsg(self, @selector(setWaitingAt:), 1);
    r16 = DYMsg(self, @selector(setMessage:), @"正在读取收藏分类…");
    r17 = DYMsg(self, @selector(render));
    r18 = DYMsg(self, @selector(generation));
    r19 = DYMsg(self, @selector(setGeneration:), (r18 + 1));
    *&local_0x68 = /* weak */ self;
    r20 = DYMsg(self, @selector(reader));
    r21 = DYMsg(self, @selector(account));
    r22 = DYMsg(objc_getClass("DY778ListNativeRequest"), @selector(account:target:model:invoke:completion:), r21, 0, NSClassFromString(@"AWEProfileFavoriteCollectsListResponseModel"), &local_0x38, &local_0x8);
    r23 = DYMsg(self, @selector(setRequest:), r22);
    goto label_0x26f4b4;
    r24 = DYMsg(self, @selector(setFailed:), 1);
    r25 = DYMsg(self, @selector(setMessage:), @"当前版本的分类读取接口不可用");
    r26 = DYMsg(self, @selector(render));
    if (stack_chk_guard != &hook_or_fn_0x270fc8) goto label_0x26f4c8;
    return;

label_0x26f4c8: ;
    goto label_0x26f4dc;
    goto label_0x26f4e8;
    r27 = __Unwind_Resume(&local_0x68);

label_0x26f304: ;
label_0x26f310: ;
label_0x26f344: ;
label_0x26f364: ;
label_0x26f498: ;
label_0x26f4b4: ;
label_0x26f4dc: ;
label_0x26f4e8: ;
    return;
}

// [0x26f4ec..0x26f4f0]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 2;
}

// [0x26f4f0..0x26f524]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    if (!numberOfRowsInSection) goto label_0x26f520;
    r1 = DYMsg(self, @selector(folders));
    r2 = DYMsg(r1, @selector(count));
    return r2;
    return 2;

label_0x26f520: ;
    return (NSInteger)DYVal();
}

// [0x26f524..0x26f554]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    return ((titleForHeaderInSection == 0) ? DYVal(@"清理范围" ) : DYVal(@"按收藏文件夹选择"));
}

// [0x26f554..0x26f584]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    DYVal tmp1;
    tmp1 = ((titleForFooterInSection == 0) ? DYVal(@"全部包含所有作品收藏；未分类仅包含未放入任何文件夹的作品。全选文件夹不包含未分类作品。" ) : DYVal(@"可多选。清理会取消作品收藏，同时从其他收藏位置移除；文件夹保留。读取所选范围并去重后再批量处理。"));
    return tmp1;
}

// [0x26f584..0x26fc78]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93;
    DYVal cond, v0, v3;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:), @"folder");
    if (!r1) goto label_0x26f5d0;
    goto label_0x26f5ec;

label_0x26f5d0: ;
    r2 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, @"folder");
    r3 = DYMsg(objc_getClass("DAITheme"), @selector(cardBg));
    r4 = DYMsg(r2, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleBody));
    r6 = DYMsg(r2, @selector(textLabel));
    r7 = DYMsg(r6, @selector(setFont:), r5);
    r8 = DYMsg(r2, @selector(textLabel));
    r9 = DYMsg(r8, @selector(setNumberOfLines:), 2);
    r10 = DYMsg(r2, @selector(textLabel));
    r11 = DYMsg(r10, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r13 = DYMsg(r2, @selector(textLabel));
    r14 = DYMsg(r13, @selector(setTextColor:), r12);
    r15 = DYMsg(objc_getClass("UIFont"), @selector(preferredFontForTextStyle:), DYVal(UIFontTextStyleCaption1));
    r16 = DYMsg(r2, @selector(detailTextLabel));
    r17 = DYMsg(r16, @selector(setFont:), r15);
    r18 = DYMsg(r2, @selector(detailTextLabel));
    r19 = DYMsg(r18, @selector(setNumberOfLines:), 0);
    r20 = DYMsg(r2, @selector(detailTextLabel));
    r21 = DYMsg(r20, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r23 = DYMsg(r2, @selector(detailTextLabel));
    r24 = DYMsg(r23, @selector(setTextColor:), r22);
    r25 = DYMsg(r2, @selector(setAccessoryView:), 0);
    r26 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (!r26) goto label_0x26f768;
    r27 = DYMsg(self, @selector(unclassified));
    goto label_0x26f770;

label_0x26f768: ;
    r28 = DYMsg(self, @selector(allWorks));

label_0x26f770: ;
    r29 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r29) goto label_0x26f934;
    r30 = DYMsg(self, @selector(folders));
    r31 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r32 = DYMsg(r30, @selector(objectAtIndexedSubscript:), r31);
    r33 = hook_or_fn_0x190d78(r32, @"favoriteFolderID", r31);
    r34 = hook_or_fn_0x271998(r33, @"favoriteFolderID", r31);
    r35 = DYMsg(self, @selector(selectedIDs));
    r36 = DYMsg(r35, @selector(containsObject:), r34);
    r37 = hook_or_fn_0x190d78(r32, @"favoriteFolderName", r34);
    r38 = DYMsg(objc_getClass("NSString"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, r37, r38, r34);
    r40 = DYMsg(r2, @selector(textLabel));
    r41 = DYMsg(r40, @selector(setText:), ((cond != 0) ? DYVal(r37 ) : DYVal(@"未命名收藏夹")));
    r42 = hook_or_fn_0x190d78(r32, @"isSecret", ((cond != 0) ? DYVal(r37 ) : DYVal(@"未命名收藏夹")));
    r43 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r44 = DYCallSDK(objc_opt_isKindOfClass, r42, r43, ((cond != 0) ? DYVal(r37 ) : DYVal(@"未命名收藏夹")));
    if (!(r44 & 1)) goto label_0x26f9ac;
    r45 = DYMsg(r42, @selector(boolValue));
    r46 = DYMsg(objc_getClass("DY778ListFolderPrivacyBadge"), @selector(new));
    r47 = DYMsg(r46, @selector(setText:), ((r45 != 0) ? DYVal(@"私密" ) : DYVal(@"公开")));
    r48 = DYMsg(objc_getClass("UIFontMetrics"), @selector(metricsForTextStyle:), DYVal(UIFontTextStyleCaption1));
    r49 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), DYVal(UIFontTextStyleCaption1), v3);
    r50 = DYMsg(r48, @selector(scaledFontForFont:), r49);
    r51 = DYMsg(r46, @selector(setFont:), r50);
    r52 = DYMsg(r46, @selector(setAdjustsFontForContentSizeCategory:), 1);
    r53 = DYMsg(r46, @selector(setTextAlignment:), 1);
    if (!r45) goto label_0x26f9b8;
    r54 = DYMsg(objc_getClass("UIColor"), @selector(systemOrangeColor));
    goto label_0x26f9c4;
    r55 = DYMsg(r32, @selector(row));
    r56 = DYMsg(r2, @selector(textLabel));
    r57 = DYMsg(r56, @selector(setText:), ((r55 == 0) ? DYVal(@"全部" ) : DYVal(@"未分类")));
    r58 = DYMsg(r32, @selector(row));
    r59 = DYMsg(r2, @selector(detailTextLabel));
    r60 = DYMsg(r59, @selector(setText:), ((r58 == 0) ? DYVal(@"所有作品收藏，含文件夹内及未分类作品" ) : DYVal(@"仅清理未加入任何收藏文件夹的作品")));
    goto label_0x26fac4;

label_0x26f9ac: ;
    goto label_0x26fa24;

label_0x26f9b8: ;
    r61 = DYMsg(v0, @selector(systemBlueColor));
    r62 = DYMsg(r46, @selector(setTextColor:), r61);
    r63 = DYMsg(r46, @selector(textColor));
    r64 = DYMsg(r63, @selector(colorWithAlphaComponent:), r61);
    r65 = DYMsg(r46, @selector(setBackgroundColor:), r64);
    r66 = DYMsg(r46, @selector(setClipsToBounds:), 1);
    r67 = DYMsg(r46, @selector(sizeToFit));
    r68 = DYMsg(r2, @selector(setAccessoryView:), r46);

label_0x26fa24: ;
    r69 = hook_or_fn_0x190d78(r59, @"totalItemsNumber");
    r70 = hook_or_fn_0x191d50(r69, @"totalItemsNumber");
    r71 = DYMsg(r70, @selector(length));
    if (!r71) goto label_0x26fa84;
    r72 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ 项");
    goto label_0x26fa8c;

label_0x26fa84: ;

label_0x26fa8c: ;
    r73 = DYMsg(r2, @selector(detailTextLabel));
    r74 = DYMsg(r73, @selector(setText:), @"作品数量待核对");
    if (!r71) goto label_0x26fab0;
    r75 = hook_or_fn_0x19226c(((r36 != 0) ? DYVal(@"checkmark.circle.fill" ) : DYVal(@"circle")), @"作品数量待核对");
    r76 = DYMsg(r2, @selector(imageView));
    r77 = DYMsg(r76, @selector(setImage:), r75);
    if (!r36) goto label_0x26fb24;
    r78 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    goto label_0x26fb30;

label_0x26fb24: ;
    r79 = DYMsg(v0, @selector(tertiaryLabelColor));
    r80 = DYMsg(r2, @selector(imageView));
    r81 = DYMsg(r80, @selector(setTintColor:), r79);
    r82 = DYMsg(r2, @selector(setAccessoryType:), 0);
    r83 = DYMsg(r2, @selector(setAccessibilityTraits:), 0);
    r84 = DYMsg(r2, @selector(textLabel));
    r85 = DYMsg(r84, @selector(text));
    r86 = DYMsg(@"", @selector(length));
    if (!r86) goto label_0x26fbe4;
    r87 = DYMsg(r2, @selector(detailTextLabel));
    r88 = DYMsg(r87, @selector(text));
    r89 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@，%@");
    goto label_0x26fc08;

label_0x26fbe4: ;
    r90 = DYMsg(r2, @selector(detailTextLabel));
    r91 = DYMsg(r90, @selector(text));

label_0x26fc08: ;
    r92 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@，%@，%@");
    r93 = DYMsg(r2, @selector(setAccessibilityLabel:), r92);
    if (!r86) goto label_0x26fc54;
    return r2;

label_0x26f5ec: ;
label_0x26f934: ;
label_0x26f9c4: ;
label_0x26fab0: ;
label_0x26fac4: ;
label_0x26fb30: ;
label_0x26fc54: ;
    return (id)DYVal();
}

// [0x26fc78..0x26fe48]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal v2, v30;
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = hook_or_fn_0x26bfe0(r1, v30, didSelectRowAtIndexPath, 1);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"active");
    r4 = DYMsg(r3, @selector(boolValue));
    if (!(r4 & 1)) goto label_0x26fccc;
    goto label_0x26fe3c;

label_0x26fccc: ;
    r5 = DYMsg(self, @selector(account));
    r6 = hook_or_fn_0x191df0(r5);
    r7 = DYMsg(r5, @selector(isEqual:), r6);
    if (!r7) goto label_0x26fe3c;
    r8 = DYMsg(self, @selector(setResultMessage:), 0);
    r9 = DYMsg(self, @selector(setAllFolders:), 0);
    r10 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (!r10) goto label_0x26fdc0;
    r11 = DYMsg(self, @selector(setAllWorks:), 0);
    r12 = DYMsg(self, @selector(setUnclassified:), 0);
    r13 = DYMsg(self, @selector(folders));
    r14 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r15 = DYMsg(r13, @selector(objectAtIndexedSubscript:), r14);
    r16 = hook_or_fn_0x190d78(r15, @"favoriteFolderID", r14);
    r17 = hook_or_fn_0x271998(r16, @"favoriteFolderID", r14);
    r18 = DYMsg(self, @selector(selectedIDs));
    r19 = DYMsg(r18, @selector(containsObject:), r17);
    if (!r19) goto label_0x26fde4;
    r20 = DYMsg(self, @selector(selectedIDs));
    r21 = DYMsg(r20, @selector(removeObject:), r17);
    goto label_0x26fe00;
    r22 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (!r22) goto label_0x26fe08;
    r23 = DYMsg(self, @selector(unclassified));
    r24 = DYMsg(self, @selector(setUnclassified:), r17);
    r25 = DYMsg(self, @selector(setAllWorks:), 0);
    goto label_0x26fe20;

label_0x26fde4: ;
    if (!r17) goto label_0x26fe34;
    r26 = DYMsg(self, @selector(selectedIDs));
    r27 = DYMsg(r26, @selector(addObject:), r17);
    goto label_0x26fe34;

label_0x26fe08: ;
    r28 = DYMsg(self, @selector(allWorks));
    r29 = DYMsg(self, @selector(setAllWorks:), v2);
    r30 = DYMsg(self, @selector(setUnclassified:), 0);

label_0x26fe20: ;
    r31 = DYMsg(self, @selector(selectedIDs));
    r32 = DYMsg(r31, @selector(removeAllObjects));
    r33 = DYMsg(self, @selector(render));

label_0x26fe3c: ;
    return;

label_0x26fdc0: ;
label_0x26fe00: ;
label_0x26fe34: ;
    return;
}

// [0x26fe48..0x270090]
- (void)selectAll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x26bfe0(self, v30);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"active");
    r3 = DYMsg(r2, @selector(boolValue));
    if (!(r3 & 1)) goto label_0x26fea8;
    if (stack_chk_guard != stack_chk_guard) goto label_0x27008c;
    return;

label_0x26fea8: ;
    r4 = DYMsg(self, @selector(account));
    r5 = hook_or_fn_0x191df0(r4);
    r6 = DYMsg(r4, @selector(isEqual:), r5);
    if (!r6) goto label_0x27007c;
    r7 = DYMsg(self, @selector(allFolders));
    if (!(r7 & 1)) goto label_0x26ff20;
    r8 = DYMsg(self, @selector(setAllWorks:), 0);
    r9 = DYMsg(self, @selector(setUnclassified:), 0);
    r10 = DYMsg(self, @selector(setAllFolders:), 0);
    r11 = DYMsg(self, @selector(setResultMessage:), 0);
    r12 = DYMsg(self, @selector(selectedIDs));
    r13 = DYMsg(r12, @selector(removeAllObjects));
    goto label_0x270074;
    r14 = DYMsg(self, @selector(allWorks));
    if (!(r14 & 1)) goto label_0x26ff64;
    r15 = DYMsg(self, @selector(setAllWorks:), 0);
    r16 = DYMsg(self, @selector(setUnclassified:), 0);
    r17 = DYMsg(self, @selector(setAllFolders:), 1);
    r18 = DYMsg(self, @selector(setResultMessage:), 0);
    r19 = DYMsg(self, @selector(selectedIDs));
    r20 = DYMsg(r19, @selector(removeAllObjects));
    goto label_0x26ffe4;

label_0x26ff64: ;
    r21 = DYMsg(self, @selector(selectedIDs));
    r22 = DYMsg(r21, @selector(count));
    r23 = DYMsg(self, @selector(folders));
    r24 = DYMsg(r23, @selector(count));
    r25 = DYMsg(self, @selector(setAllWorks:), 0);
    r26 = DYMsg(self, @selector(setUnclassified:), 0);
    r27 = DYMsg(self, @selector(setAllFolders:), (r22 != r24));
    r28 = DYMsg(self, @selector(setResultMessage:), 0);
    r29 = DYMsg(self, @selector(selectedIDs));
    r30 = DYMsg(r29, @selector(removeAllObjects));
    if (r22 == r24) goto label_0x270078;
    r31 = DYMsg(self, @selector(folders));
    r32 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r32) goto label_0x270074;

label_0x270008: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x270018;
    r33 = DYCallSDK(objc_enumerationMutation, r31);
    r34 = hook_or_fn_0x190d78((*DYVal(v8))[0], @"favoriteFolderID");
    r35 = hook_or_fn_0x271998(r34, @"favoriteFolderID");
    if (!r35) goto label_0x27005c;
    r36 = DYMsg(self, @selector(selectedIDs));
    r37 = DYMsg(r36, @selector(addObject:), r35);
    if ((0 + 1) < r32) goto label_0x27000c;
    r38 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r38) goto label_0x270008;
    r39 = DYMsg(self, @selector(render));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x27008c;
    return;

label_0x27008c: ;

label_0x26ff20: ;
label_0x26ffe4: ;
label_0x27000c: ;
label_0x270018: ;
label_0x27005c: ;
label_0x270074: ;
label_0x270078: ;
label_0x27007c: ;
    return;
}

// [0x270090..0x270180]
- (void)taskTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x26bfe0(self);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"active");
    r3 = DYMsg(r2, @selector(boolValue));
    if (!r3) goto label_0x270108;
    r4 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(shared));
    r5 = DYMsg(r4, @selector(showTaskFrom:), self);
    return;
    r6 = DYMsg(self, @selector(waiting));
    if (!r6) goto label_0x270124;
    r7 = DYCallSDK(CACurrentMediaTime, r6, self);
    r8 = DYMsg(self, @selector(waitingAt));
    if ((d8 - d0) >= 30) goto label_0x27013c;

label_0x270124: ;
    DYMsg(self, @selector(resume));
    return;
    r9 = DYMsg(self, @selector(generation));
    r10 = DYMsg(self, @selector(setGeneration:), (r9 + 1));
    r11 = DYMsg(self, @selector(request));
    r12 = DYMsg(r11, @selector(cancel));
    r13 = DYMsg(self, @selector(setRequest:), 0);
    r14 = DYMsg(self, @selector(setWaiting:), 0);
    r15 = DYMsg(self, @selector(setFailed:), 1);
    r16 = DYMsg(self, @selector(setMessage:), @"分类读取已暂停，可选择已读文件夹或继续读取");
    DYMsg(self, @selector(render));
    return;

label_0x270108: ;
label_0x27013c: ;
    return;
}

// [0x270180..0x2704f4]
- (void)clearTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x58, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v0, v1, v30, v8;
    r1 = hook_or_fn_0x26bfe0(self, v30);
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"active");
    r3 = DYMsg(r2, @selector(boolValue));
    if (!r3) goto label_0x270204;
    r4 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(shared));
    r5 = DYMsg(r4, @selector(active));
    if (!r5) goto label_0x2701f4;
    r6 = DYMsg(r4, @selector(kind));
    if (r6 != 1) goto label_0x2701f4;
    r7 = DYMsg(r4, @selector(stop:), @"已停止后续收藏清理");
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x2704ec;
    goto label_0x270334;

label_0x270204: ;
    r8 = DYMsg(r4, @selector(clearButton));
    r9 = DYMsg(r8, @selector(isEnabled));
    if (!(r9 & 1)) goto label_0x270328;
    r10 = DYMsg(r4, @selector(account));
    r11 = hook_or_fn_0x191df0(r10);
    r12 = DYMsg(r10, @selector(isEqual:), r11);
    if (!r12) goto label_0x2704dc;
    r13 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r14 = DYMsg(r4, @selector(folders));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (!r15) goto label_0x270310;

label_0x270290: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2702a0;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x2702a0: ;
    r17 = DYMsg(v0, @selector(selectedIDs));
    r18 = hook_or_fn_0x190d78(v8[0], @"favoriteFolderID");
    r19 = hook_or_fn_0x271998(r18, @"favoriteFolderID");
    r20 = DYMsg(r17, @selector(containsObject:), r19);
    if (!r20) goto label_0x2702f8;
    r21 = DYMsg(r17, @selector(addObject:), v8[0]);
    if ((0 + 1) < r15) goto label_0x270294;
    r22 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xa0, 16);
    if (r22) goto label_0x270290;
    r23 = DYMsg(r14, @selector(allWorks));
    if (!(r23 & 1)) goto label_0x270348;
    goto label_0x270358;
    if (stack_chk_guard != v8) goto label_0x2704ec;

label_0x270334: ;
    return;
    r24 = DYMsg(v0, @selector(unclassified));

label_0x270358: ;
    r25 = DYMsg(v0, @selector(unclassified));
    if (!r25) goto label_0x2703a0;
    r26 = DYMsg(r25, @selector(more));
    if ((r26 & 1)) goto label_0x2704d8;
    r27 = DYMsg(r26, @selector(failed));
    if ((r27 & 1)) goto label_0x2704d8;
    r28 = DYMsg(r27, @selector(folders));
    r29 = DYMsg(r28, @selector(mutableCopy));

label_0x2703a0: ;
    r30 = DYMsg(v0, @selector(account));
    r31 = DYMsg(r30, @selector(allWorks));
    if (!(r31 & 1)) goto label_0x2703cc;
    goto label_0x270408;
    r32 = DYMsg(r31, @selector(unclassified));
    if (!(r32 & 1)) goto label_0x2703e0;
    goto label_0x270408;

label_0x2703e0: ;
    r33 = DYMsg(r29, @selector(count));
    r34 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"选中的 %lu 个收藏文件夹");

label_0x270408: ;
    r35 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"将读取%@，去重后批量取消作品收藏。不会删除文件夹，作品也会从其他收藏位置移除，此操作不能一键撤销。\n\n单次最多读取30000项，超出或读取中断会暂停，由你决定继续还是仅清理已读范围。\n\n进度保留在当前页面，也可以返回抖音浏览；退后台、切账号或关闭功能会停止。");
    r36 = DYMsg(r35, @selector(unclassified));
    if (!r36) goto label_0x270450;
    r37 = DYMsg(@"先核对全部收藏文件夹，再筛选未分类作品。核对不完整时会暂停，期间请勿调整收藏分类。\n\n", @selector(stringByAppendingString:), r35);

label_0x270450: ;
    *&local_0x58 = /* weak */ v1;
    r38 = hook_or_fn_0x192fe4(r29, @"清理选中收藏？", r37, @"确认清理");
    if (stack_chk_guard != &hook_or_fn_0x270a2c) goto label_0x2704ec;
    return;

label_0x2704ec: ;
    r39 = __Unwind_Resume();

label_0x2701f4: ;
label_0x270294: ;
label_0x2702f8: ;
label_0x270310: ;
label_0x270328: ;
label_0x270348: ;
label_0x2703cc: ;
label_0x2704d8: ;
label_0x2704dc: ;
    return;
}

// [0x2704f4..0x270500]
- (id)account {
    return self->_account;
}

// [0x270500..0x27050c]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x27050c..0x270518]
- (id)message {
    return self->_message;
}

// [0x270518..0x270524]
- (void)setMessage:(id)message {
    self->_message = message;
    return;
}

// [0x270524..0x270530]
- (id)resultMessage {
    return self->_resultMessage;
}

// [0x270530..0x27053c]
- (void)setResultMessage:(id)resultMessage {
    self->_resultMessage = resultMessage;
    return;
}

// [0x27053c..0x270548]
- (id)taskID {
    return self->_taskID;
}

// [0x270548..0x270554]
- (void)setTaskID:(id)taskID {
    self->_taskID = taskID;
    return;
}

// [0x270554..0x270560]
- (id)reader {
    return self->_reader;
}

// [0x270560..0x27058c]
- (void)setReader:(id)reader {
    self->_reader = reader;
    return;
}

// [0x27058c..0x270598]
- (id)request {
    return self->_request;
}

// [0x270598..0x2705c4]
- (void)setRequest:(id)request {
    self->_request = request;
    return;
}

// [0x2705c4..0x2705d0]
- (id)folders {
    return self->_folders;
}

// [0x2705d0..0x2705fc]
- (void)setFolders:(id)folders {
    self->_folders = folders;
    return;
}

// [0x2705fc..0x270608]
- (id)seen {
    return self->_seen;
}

// [0x270608..0x270634]
- (void)setSeen:(id)seen {
    self->_seen = seen;
    return;
}

// [0x270634..0x270640]
- (id)cursors {
    return self->_cursors;
}

// [0x270640..0x27066c]
- (void)setCursors:(id)cursors {
    self->_cursors = cursors;
    return;
}

// [0x27066c..0x270678]
- (id)selectedIDs {
    return self->_selectedIDs;
}

// [0x270678..0x2706a4]
- (void)setSelectedIDs:(id)selectedIDs {
    self->_selectedIDs = selectedIDs;
    return;
}

// [0x2706a4..0x2706b0]
- (id)checkpoint {
    return self->_checkpoint;
}

// [0x2706b0..0x2706dc]
- (void)setCheckpoint:(id)checkpoint {
    self->_checkpoint = checkpoint;
    return;
}

// [0x2706dc..0x2706e8]
- (id)table {
    return self->_table;
}

// [0x2706e8..0x270714]
- (void)setTable:(id)table {
    self->_table = table;
    return;
}

// [0x270714..0x270720]
- (id)spinner {
    return self->_spinner;
}

// [0x270720..0x27074c]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x27074c..0x270758]
- (id)status {
    return self->_status;
}

// [0x270758..0x270784]
- (void)setStatus:(id)status {
    self->_status = status;
    return;
}

// [0x270784..0x270790]
- (id)count {
    return self->_count;
}

// [0x270790..0x2707bc]
- (void)setCount:(id)count {
    self->_count = count;
    return;
}

// [0x2707bc..0x2707c8]
- (id)clearButton {
    return self->_clearButton;
}

// [0x2707c8..0x2707f4]
- (void)setClearButton:(id)clearButton {
    self->_clearButton = clearButton;
    return;
}

// [0x2707f4..0x270800]
- (id)taskButton {
    return self->_taskButton;
}

// [0x270800..0x27082c]
- (void)setTaskButton:(id)taskButton {
    self->_taskButton = taskButton;
    return;
}

// [0x27082c..0x270838]
- (id)progress {
    return self->_progress;
}

// [0x270838..0x270864]
- (void)setProgress:(id)progress {
    self->_progress = progress;
    return;
}

// [0x270864..0x270870]
- (id)timer {
    return self->_timer;
}

// [0x270870..0x27089c]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x27089c..0x2708a8]
- (BOOL)waiting {
    return self->_waiting;
}

// [0x2708a8..0x2708b4]
- (void)setWaiting:(BOOL)waiting {
    self->_waiting = waiting;
    return;
}

// [0x2708b4..0x2708c0]
- (BOOL)more {
    return self->_more;
}

// [0x2708c0..0x2708cc]
- (void)setMore:(BOOL)more {
    self->_more = more;
    return;
}

// [0x2708cc..0x2708d8]
- (BOOL)failed {
    return self->_failed;
}

// [0x2708d8..0x2708e4]
- (void)setFailed:(BOOL)failed {
    self->_failed = failed;
    return;
}

// [0x2708e4..0x2708f0]
- (BOOL)first {
    return self->_first;
}

// [0x2708f0..0x2708fc]
- (void)setFirst:(BOOL)first {
    self->_first = first;
    return;
}

// [0x2708fc..0x270908]
- (BOOL)allWorks {
    return self->_allWorks;
}

// [0x270908..0x270914]
- (void)setAllWorks:(BOOL)allWorks {
    self->_allWorks = allWorks;
    return;
}

// [0x270914..0x270920]
- (BOOL)unclassified {
    return self->_unclassified;
}

// [0x270920..0x27092c]
- (void)setUnclassified:(BOOL)unclassified {
    self->_unclassified = unclassified;
    return;
}

// [0x27092c..0x270938]
- (BOOL)allFolders {
    return self->_allFolders;
}

// [0x270938..0x270944]
- (void)setAllFolders:(BOOL)allFolders {
    self->_allFolders = allFolders;
    return;
}

// [0x270944..0x270950]
- (BOOL)wasRunning {
    return self->_wasRunning;
}

// [0x270950..0x27095c]
- (void)setWasRunning:(BOOL)wasRunning {
    self->_wasRunning = wasRunning;
    return;
}

// [0x27095c..0x270968]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x270968..0x270974]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x270974..0x270980]
- (NSUInteger)pages {
    return self->_pages;
}

// [0x270980..0x27098c]
- (void)setPages:(NSUInteger)pages {
    self->_pages = pages;
    return;
}

// [0x27098c..0x270998]
- (double)nextAt {
    return self->_nextAt;
}

// [0x270998..0x2709a4]
- (void)setNextAt:(double)nextAt {
    self->_nextAt = nextAt;
    return;
}

// [0x2709a4..0x2709b0]
- (double)waitingAt {
    return self->_waitingAt;
}

// [0x2709b0..0x2709bc]
- (void)setWaitingAt:(double)waitingAt {
    self->_waitingAt = waitingAt;
    return;
}


@end
