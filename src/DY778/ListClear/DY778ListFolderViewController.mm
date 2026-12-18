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
    r2 = [arg0[0x20] isEqual:r1];
    if (!(r2 & 1)) goto label_0x270ee4;
    r3 = hook_or_fn_0x26bfe0(r2, v30, r1, arg3);
    r4 = [(id)r3 objectForKeyedSubscript:@"active"];
    r5 = [(id)r4 boolValue];
    if ((r5 & 1)) goto label_0x270f10;
    r6 = [(id)*(arg0 + 0x30) generation];
    r7 = [(id)*(arg0 + 0x30) setGeneration:(r6 + 1)];
    r8 = [(id)*(arg0 + 0x30) request];
    r9 = [(id)r8 cancel];
    r10 = [(id)*(arg0 + 0x30) setRequest:0];
    r11 = [(id)*(arg0 + 0x30) setWaiting:0];
    r12 = [(id)*(arg0 + 0x30) setResultMessage:0];
    r13 = [DY778ListClearJob shared];
    r14 = hook_or_fn_0x191df0(r13, v30, 0, arg3);
    r15 = hook_or_fn_0x271a28(r14, v30, 0, arg3);
    r16 = [(id)r14 length];
    if (!r16) goto label_0x270eec;
    if (!r15) goto label_0x270eec;
    r17 = [NSArray class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x28], r17, 0, arg3);
    if (!(r18 & 1)) goto label_0x270ef8;
    r19 = [arg0[0x28] count];
    if (arg0[0x38] hi 2) goto label_0x270ef8;
    if (r19 hi 0x7d0) goto label_0x270ef8;
    if (arg0[0x38] != 2) goto label_0x270b54;
    r20 = [arg0[0x28] count];
    if (!r20) goto label_0x270ef8;

label_0x270b54: ;
    r21 = [NSMutableArray new];
    r22 = [NSMutableArray new];
    if (!arg0[0x38]) goto label_0x270e30;
    r23 = [arg0[0x28] countByEnumeratingWithState:&local_0x50 objects:&local_0xb0 count:16];
    if (!r23) goto label_0x270e28;

label_0x270ba0: ;

label_0x270ba8: ;
    if ((*v8) == (*v8)) goto label_0x270bb8;
    r24 = DY_SDK_CALL(objc_enumerationMutation, arg0[0x28]);

label_0x270bb8: ;
    r25 = hook_or_fn_0x190d78(v8[0], @"totalItemsNumber");
    r26 = [NSNumber class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r26);
    if (!(r27 & 1)) goto label_0x270bf8;
    r28 = [(id)r25 longLongValue];
    goto label_0x270c50;
    r29 = [NSString class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r29);
    if (!(r30 & 1)) goto label_0x270c48;
    r31 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r32 = [(id)r25 stringByTrimmingCharactersInSet:r31];
    r33 = [(id)r32 isEqual:@"0"];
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
    r38 = [(id)r37 isEqual:r14];
    if (!r38) goto label_0x270f48;

label_0x270cd0: ;
    r39 = [(id)r22 containsObject:r35];
    if ((r39 & 1)) goto label_0x270e00;
    r40 = hook_or_fn_0x190d78(v8[0], @"favoriteFolderName", r35);
    r41 = [(id)r22 addObject:r35];
    r42 = [NSDecimalNumber decimalNumberWithString:r35];
    r43 = [NSString class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, r40, r43, r35);
    r45 = [NSDictionary dictionaryWithObjects:&local_0xa0 forKeys:&local_0x90 count:2];
    r46 = [(id)r45 mutableCopy];
    r47 = hook_or_fn_0x190d78(v8[0], @"isSecret", &local_0xa0, &local_0x90);
    r48 = hook_or_fn_0x190d78(v8[0], @"totalItemsNumber", &local_0xa0, &local_0x90);
    r49 = [NSNumber class];
    r50 = DY_SDK_CALL(objc_opt_isKindOfClass, r47, r49, &local_0xa0, &local_0x90);
    if (!(r50 & 1)) goto label_0x270db8;
    r51 = [(id)r46 setObject:r47 forKeyedSubscript:@"isSecret"];
    r52 = [NSNumber class];
    r53 = DY_SDK_CALL(objc_opt_isKindOfClass, r48, r52, r47, @"isSecret");
    if ((r53 & 1)) goto label_0x270dd0;
    r54 = [NSString class];
    r55 = DY_SDK_CALL(objc_opt_isKindOfClass, r48, r54, r47, @"isSecret");
    if (!(r55 & 1)) goto label_0x270de0;
    r56 = [(id)r46 setObject:r48 forKeyedSubscript:@"totalItemsNumber"];

label_0x270de0: ;
    r57 = [(id)r21 addObject:r46];
    if ((0 + 1) < r23) goto label_0x270ba8;
    r58 = [(id)r45 countByEnumeratingWithState:&local_0x50 objects:&local_0xb0 count:16];
    if (r58) goto label_0x270ba0;
    r59 = [(id)r47 active];
    if ((r59 & 1)) goto label_0x270f3c;
    r60 = hook_or_fn_0x271bf0(r47, &local_0x50, &local_0xb0);
    if (!(r60 & 1)) goto label_0x270f3c;
    r61 = hook_or_fn_0x191c70(@"listClear.enabled", kCFBooleanTrue, &local_0x50, &local_0xb0);
    r62 = [(id)r47 setFromSettings:1];
    r63 = [(id)r47 setCollectionSelection:1];
    r64 = [(id)r47 setCollectionScope:arg0[0x38]];
    r65 = [(id)r47 setFolders:r21];
    r66 = [(id)r47 setSelectedFolderIDs:((arg0[0x38] == 2) ? r22 : NSArray0__struct)];
    r67 = [(id)r47 setFolderIndex:0];
    r68 = [(id)r21 firstObject];
    r69 = [(id)r47 setFolder:r68];
    r70 = [(id)r47 setReadLimit:0x7530];
    r71 = [(id)r47 setReverseOrder:0];
    r72 = [(id)r47 startKind:1 user:r58 owner:*(arg0 + 0x30) mergedContainer:0];
    r73 = [(id)r47 active];
    goto label_0x270f6c;
    goto label_0x270f10;

label_0x270eec: ;
    r74 = hook_or_fn_0x192488(@"账号资料已变化，请重新进入");
    r75 = [(id)*(arg0 + 0x30) render];
    if ((*stack_chk_guard) != v8) goto label_0x270f90;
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
    r1 = [super viewDidLoad];
    r2 = [self setTitle:@"收藏清理"];
    if (!self) goto label_0x26d0d4;
    r3 = [DAITheme applyAmberStyleToViewController:self];

label_0x26d0d4: ;
    r4 = hook_or_fn_0x191df0();
    r5 = [self setAccount:r4];
    r6 = [NSMutableArray new];
    r7 = [self setFolders:r6];
    r8 = [NSMutableSet new];
    r9 = [self setSeen:r8];
    r10 = [NSMutableSet new];
    r11 = [self setCursors:r10];
    r12 = [NSMutableSet new];
    r13 = [self setSelectedIDs:r12];
    r14 = [UILabel new];
    r15 = [self setStatus:r14];
    r16 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleSubheadline)];
    r17 = [self status];
    r18 = [(id)r17 setFont:r16];
    r19 = [UIColor secondaryLabelColor];
    r20 = [self status];
    r21 = [(id)r20 setTextColor:r19];
    r22 = [self status];
    r23 = [(id)r22 setNumberOfLines:0];
    r24 = [self status];
    r25 = [(id)r24 setAdjustsFontForContentSizeCategory:1];
    r26 = [[UITableView alloc] initWithFrame:2 style:v3];
    r27 = [self setTable:r26];
    r28 = [DAITheme canvasBg];
    r29 = [self table];
    r30 = [(id)r29 setBackgroundColor:r28];
    r31 = [self table];
    r32 = [(id)r31 setDataSource:self];
    r33 = [self table];
    r34 = [(id)r33 setDelegate:self];
    r35 = [self table];
    r36 = [(id)r35 setRowHeight:self];
    r37 = [self table];
    r38 = [(id)r37 setEstimatedRowHeight:self];
    r39 = [UILabel new];
    r40 = [self setCount:r39];
    r41 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleCaption1)];
    r42 = [self count];
    r43 = [(id)r42 setFont:r41];
    r44 = [UIColor secondaryLabelColor];
    r45 = [self count];
    r46 = [(id)r45 setTextColor:r44];
    r47 = [self count];
    r48 = [(id)r47 setTextAlignment:1];
    r49 = [self count];
    r50 = [(id)r49 setNumberOfLines:0];
    r51 = [self count];
    r52 = [(id)r51 setAdjustsFontForContentSizeCategory:1];
    r53 = [UIButton buttonWithType:1];
    r54 = [self setClearButton:r53];
    r55 = [UIColor systemRedColor];
    r56 = [self clearButton];
    r57 = [(id)r56 setBackgroundColor:r55];
    r58 = [self clearButton];
    r59 = [UIColor whiteColor];
    r60 = [(id)r58 setTitleColor:r59 forState:0];
    r61 = [self clearButton];
    r62 = [(id)r61 layer];
    r63 = [(id)r62 setCornerRadius:14];
    r64 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleHeadline)];
    r65 = [self clearButton];
    r66 = [(id)r65 titleLabel];
    r67 = [(id)r66 setFont:r64];
    r68 = [self clearButton];
    r69 = [(id)r68 titleLabel];
    r70 = [(id)r69 setAdjustsFontForContentSizeCategory:1];
    r71 = [self clearButton];
    r72 = [(id)r71 titleLabel];
    r73 = [(id)r72 setNumberOfLines:0];
    r74 = [self clearButton];
    r75 = [(id)r74 titleLabel];
    r76 = [(id)r75 setTextAlignment:1];
    r77 = [self clearButton];
    r78 = [(id)r77 setContentEdgeInsets:1];
    r79 = [self clearButton];
    r80 = [(id)r79 addTarget:self action:@selector(clearTapped) forControlEvents:64];
    r81 = [UIButton buttonWithType:1];
    r82 = [self setTaskButton:r81];
    r83 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleSubheadline)];
    r84 = [self taskButton];
    r85 = [(id)r84 titleLabel];
    r86 = [(id)r85 setFont:r83];
    r87 = [self taskButton];
    r88 = [(id)r87 titleLabel];
    r89 = [(id)r88 setAdjustsFontForContentSizeCategory:1];
    r90 = [self taskButton];
    r91 = [(id)r90 addTarget:self action:@selector(taskTapped) forControlEvents:64];
    r92 = [[UIProgressView alloc] initWithProgressViewStyle:0];
    r93 = [self setProgress:r92];
    r94 = [UIColor systemRedColor];
    r95 = [self progress];
    r96 = [(id)r95 setProgressTintColor:r94];
    r97 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:101];
    r98 = [self setSpinner:r97];
    r99 = [DAITheme monoAccentBg];
    r100 = [self spinner];
    r101 = [(id)r100 setColor:r99];
    r102 = [self progress];
    r103 = [self count];
    r104 = [self taskButton];
    r105 = [self clearButton];
    r106 = [NSArray arrayWithObjects:(v29 - 0x80) count:4];
    r107 = [[UIStackView alloc] initWithArrangedSubviews:r106];
    r108 = [(id)r107 setAxis:1];
    r109 = [(id)r107 setSpacing:1];
    r110 = [self status];
    r111 = [self table];
    r112 = [self spinner];
    r113 = [NSArray arrayWithObjects:&local_0x2a0 count:4];
    r114 = [(id)r113 countByEnumeratingWithState:&local_0x1e0 objects:(v29 - 0x100) count:16];
    if (!r114) goto label_0x26d838;

label_0x26d7e8: ;

label_0x26d7ec: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x26d7fc;
    r115 = DY_SDK_CALL(objc_enumerationMutation, r113);

label_0x26d7fc: ;
    r116 = [v8[0] setTranslatesAutoresizingMaskIntoConstraints:0];
    r117 = [self view];
    r118 = [(id)r117 addSubview:v8[0]];
    if ((0 + 1) < r114) goto label_0x26d7ec;
    r119 = [(id)r113 countByEnumeratingWithState:&local_0x1e0 objects:(v29 - 0x100) count:16];
    if (r119) goto label_0x26d7e8;
    r120 = [self view];
    r121 = [(id)r120 safeAreaLayoutGuide];
    r122 = [self status];
    r123 = [(id)r122 topAnchor];
    r124 = [(id)r121 topAnchor];
    r125 = [(id)r124 constraintEqualToAnchor:&local_0x1e0 constant:(v29 - 0x100)];
    r126 = [self status];
    r127 = [(id)r126 leadingAnchor];
    r128 = [(id)r121 leadingAnchor];
    r129 = [(id)r128 constraintEqualToAnchor:&local_0x1e0 constant:(v29 - 0x100)];
    r130 = [self status];
    r131 = [(id)r130 trailingAnchor];
    r132 = [(id)r121 trailingAnchor];
    r133 = [(id)r132 constraintEqualToAnchor:&local_0x1e0 constant:(v29 - 0x100)];
    r134 = [self table];
    r135 = [(id)r134 topAnchor];
    r136 = [self status];
    r137 = [(id)r136 bottomAnchor];
    r138 = [(id)r137 constraintEqualToAnchor:&local_0x1e0 constant:(v29 - 0x100)];
    r139 = [self table];
    r140 = [(id)r139 leadingAnchor];
    r141 = [self view];
    r142 = [(id)r141 leadingAnchor];
    r143 = [(id)r142 constraintEqualToAnchor:&local_0x1e0];
    r144 = [self table];
    r145 = [(id)r144 trailingAnchor];
    r146 = [self view];
    r147 = [(id)r146 trailingAnchor];
    r148 = [(id)r147 constraintEqualToAnchor:&local_0x1e0];
    r149 = [(id)r107 topAnchor];
    r150 = [self table];
    r151 = [(id)r150 bottomAnchor];
    r152 = [(id)r151 constraintEqualToAnchor:&local_0x1e0 constant:(v29 - 0x100)];
    r153 = [(id)r107 leadingAnchor];
    r154 = [self status];
    r155 = [(id)r154 leadingAnchor];
    r156 = [(id)r155 constraintEqualToAnchor:&local_0x1e0];
    r157 = [(id)r107 trailingAnchor];
    r158 = [self status];
    r159 = [(id)r158 trailingAnchor];
    r160 = [(id)r159 constraintEqualToAnchor:&local_0x1e0];
    r161 = [(id)r107 bottomAnchor];
    r162 = [(id)r121 bottomAnchor];
    r163 = [(id)r162 constraintEqualToAnchor:&local_0x1e0 constant:(v29 - 0x100)];
    r164 = [self clearButton];
    r165 = [(id)r164 heightAnchor];
    r166 = [(id)r165 constraintGreaterThanOrEqualToConstant:&local_0x1e0];
    r167 = [self taskButton];
    r168 = [(id)r167 heightAnchor];
    r169 = [(id)r168 constraintGreaterThanOrEqualToConstant:&local_0x1e0];
    r170 = [self spinner];
    r171 = [(id)r170 centerXAnchor];
    r172 = [self table];
    r173 = [(id)r172 centerXAnchor];
    r174 = [(id)r171 constraintEqualToAnchor:r173];
    r175 = [self spinner];
    r176 = [(id)r175 centerYAnchor];
    r177 = [self table];
    r178 = [(id)r177 centerYAnchor];
    r179 = [(id)r176 constraintEqualToAnchor:r178];
    r180 = [NSArray arrayWithObjects:&local_0x230 count:14];
    r181 = [NSLayoutConstraint activateConstraints:r180];
    r182 = NSNotificationCenter.defaultCenter;
    r183 = [(id)r182 addObserver:self selector:@selector(background) name:(*UIApplicationDidEnterBackgroundNotification) object:0];
    r184 = NSNotificationCenter.defaultCenter;
    r185 = [(id)r184 addObserver:self selector:@selector(taskChanged) name:@"DY778ListClearChanged" object:0];
    r186 = NSNotificationCenter.defaultCenter;
    r187 = [(id)r186 addObserver:self selector:@selector(render) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    r188 = hook_or_fn_0x26bfe0(r186, self, @selector(render));
    r189 = [(id)r188 objectForKeyedSubscript:@"active"];
    r190 = [(id)r189 boolValue];
    if (!r190) goto label_0x26e048;
    r191 = [(id)r188 objectForKeyedSubscript:@"taskID"];
    r192 = [self setTaskID:r191];
    r193 = [self setWasRunning:1];
    r194 = [(id)r188 objectForKeyedSubscript:@"allWorks"];
    r195 = [(id)r194 boolValue];
    r196 = [self setAllWorks:r195];
    r197 = [(id)r188 objectForKeyedSubscript:@"unclassified"];
    r198 = [(id)r197 boolValue];
    r199 = [self setUnclassified:r198];
    r200 = [self selectedIDs];
    r201 = [(id)r188 objectForKeyedSubscript:@"folderIDs"];
    r202 = [(id)r200 addObjectsFromArray:r201];
    r203 = [self folders];
    r204 = [(id)r188 objectForKeyedSubscript:@"folders"];
    r205 = [(id)r203 addObjectsFromArray:r204];
    goto label_0x26e050;

label_0x26e048: ;
    r206 = [self reloadFolders];

label_0x26e050: ;
    *&local_0x1d8 = /* weak */ self;
    r207 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x1b0 block:v4];
    r208 = [self setTimer:r207];
    r209 = [NSRunLoop mainRunLoop];
    r210 = [self timer];
    r211 = [(id)r209 addTimer:r210 forMode:(*NSRunLoopCommonModes)];
    r212 = [self render];
    if ((*stack_chk_guard) != NSRunLoopCommonModes) goto label_0x26e120;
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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self timer];
    r4 = [(id)r3 invalidate];
    r5 = [self request];
    r6 = [(id)r5 cancel];
    r7 = [super dealloc];
    return;
}

// [0x26e1c0..0x26e280]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    r1 = [super viewDidDisappear:viewDidDisappear];
    r2 = [self isMovingFromParentViewController];
    if ((r2 & 1)) goto label_0x26e21c;
    r3 = [self isBeingDismissed];
    if ((r3 & 1)) goto label_0x26e21c;
    r4 = [self navigationController];
    r5 = [(id)r4 isBeingDismissed];
    if (!r5) goto label_0x26e278;
    r6 = [self generation];
    r7 = [self setGeneration:(r6 + 1)];
    r8 = [self request];
    r9 = [(id)r8 cancel];
    r10 = [self setRequest:0];
    r11 = [self timer];
    r12 = [(id)r11 invalidate];
    r13 = [self setTimer:0];
    r14 = NSNotificationCenter.defaultCenter;
    r15 = [(id)r14 removeObserver:self];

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
    r1 = [self waiting];
    if (!(r1 & 1)) goto label_0x26e2a8;

label_0x26e2a0: ;
    return;

label_0x26e2a8: ;
    r2 = hook_or_fn_0x26bfe0();
    r3 = [(id)r2 objectForKeyedSubscript:@"active"];
    r4 = [(id)r3 boolValue];
    if (!(r4 & 1)) goto label_0x26e2d4;
    goto label_0x26e4d0;

label_0x26e2d4: ;
    r5 = [self account];
    r6 = hook_or_fn_0x191df0(r5);
    r7 = [(id)r5 isEqual:r6];
    if (!r7) goto label_0x26e2a0;
    r8 = [self generation];
    r9 = [self setGeneration:(r8 + 1)];
    r10 = [self request];
    r11 = [(id)r10 cancel];
    r12 = [self setRequest:0];
    r13 = [self setFirst:1];
    r14 = [self setMore:1];
    r15 = [self setFailed:0];
    r16 = [self setPages:0];
    r17 = [self setCheckpoint:0];
    r18 = [self folders];
    r19 = [(id)r18 removeAllObjects];
    r20 = [self seen];
    r21 = [(id)r20 removeAllObjects];
    r22 = [self cursors];
    r23 = [(id)r22 removeAllObjects];
    r24 = [self selectedIDs];
    r25 = [(id)r24 removeAllObjects];
    r26 = [self setAllFolders:0];
    r27 = [self setAllWorks:0];
    r28 = [self setUnclassified:0];
    r29 = hook_or_fn_0x271a28(r28, 0);
    r30 = [DY_SDK_CALL(NSClassFromString, @"AWEFavoriteFileDataController") new];
    r31 = [self setReader:r30];
    if (!r29) goto label_0x26e4b0;
    r32 = [self reader];
    if (!r32) goto label_0x26e4b0;
    r33 = [self reader];
    r34 = [self account];
    r35 = hook_or_fn_0x190f6c(r33, @"toUserID", r34);
    if (!r35) goto label_0x26e4a4;
    r36 = [self reader];
    r37 = hook_or_fn_0x190d78(r29, @"secUserID", r34);
    r38 = hook_or_fn_0x190f6c(r36, @"toUserSecID", r37);
    if (!(r38 & 1)) goto label_0x26e4b0;
    r39 = [self setMessage:@"正在读取收藏文件夹…"];
    goto label_0x26e4c0;

label_0x26e4b0: ;
    r40 = [self setMessage:@"账号资料或收藏分类接口不可用，请回到主页刷新后重试"];
    r41 = [self setFailed:1];

label_0x26e4c0: ;
    r42 = DY_SDK_CALL(CACurrentMediaTime);
    r43 = [self setNextAt:v2];
    r44 = [self render];
    r45 = [self tick];

label_0x26e4d0: ;
    return;

label_0x26e4a4: ;
    return;
}

// [0x26e4dc..0x26e538]
- (void)background {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self generation];
    r2 = [self setGeneration:(r1 + 1)];
    r3 = [self request];
    r4 = [(id)r3 cancel];
    r5 = [self setRequest:0];
    r6 = [self setWaiting:0];
    r7 = [self more];
    if (!r7) goto label_0x26e528;
    r8 = [self setFailed:1];
    r9 = [self setMessage:@"分类读取已暂停，可回到前台后继续"];

label_0x26e528: ;
    [self render];
    return;
}

// [0x26e538..0x26e708]
- (void)taskChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = hook_or_fn_0x26bfe0(self, v30);
    r2 = [(id)r1 objectForKeyedSubscript:@"active"];
    r3 = [(id)r2 boolValue];
    if (!r3) goto label_0x26e5b0;
    r4 = [(id)r1 objectForKeyedSubscript:@"taskID"];
    r5 = [self setTaskID:r4];
    r6 = [self setWasRunning:1];
    goto label_0x26e6f8;

label_0x26e5b0: ;
    r7 = [self wasRunning];
    if (!r7) goto label_0x26e6f8;
    r8 = [self setWasRunning:0];
    r9 = [self taskID];
    r10 = [(id)r1 objectForKeyedSubscript:@"taskID"];
    r11 = [(id)r9 isEqual:r10];
    if (!r11) goto label_0x26e61c;
    r12 = [(id)r1 objectForKeyedSubscript:@"message"];
    goto label_0x26e624;

label_0x26e61c: ;
    r13 = [self setResultMessage:@"账号或任务已变化，请重新进入"];
    if (!r11) goto label_0x26e634;
    r14 = [self selectedIDs];
    r15 = [(id)r14 removeAllObjects];
    r16 = [self setAllWorks:0];
    r17 = [self setUnclassified:0];
    r18 = [self setAllFolders:0];
    r19 = [self view];
    r20 = [(id)r19 window];
    if (!r20) goto label_0x26e6f4;
    r21 = [self account];
    r22 = hook_or_fn_0x191df0(r21, 0);
    r23 = [(id)r21 isEqual:r22];
    if (!r23) goto label_0x26e6f8;
    *&local_0x28 = /* weak */ self;
    r24 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, r22);
    goto label_0x26e6f8;
    r25 = [self render];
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
    r1 = [self isViewLoaded];
    if (!r1) goto label_0x26eea8;
    if (!self) goto label_0x26e73c;
    r2 = [DAITheme applyAmberStyleToViewController:self];

label_0x26e73c: ;
    r3 = [DAITheme canvasBg];
    r4 = [self table];
    r5 = [(id)r4 setBackgroundColor:r3];
    r6 = hook_or_fn_0x26bfe0(r3, r3);
    r7 = [(id)r6 objectForKeyedSubscript:@"active"];
    r8 = [(id)r7 boolValue];
    r9 = [self account];
    r10 = hook_or_fn_0x191df0(r9, @"active");
    r11 = [(id)r9 isEqual:r10];
    if (!r11) goto label_0x26e7dc;
    if (!r8) goto label_0x26e7ec;
    r12 = [(id)r6 objectForKeyedSubscript:@"message"];
    goto label_0x26e7fc;
    goto label_0x26e808;

label_0x26e7ec: ;
    r13 = [self message];

label_0x26e7fc: ;

label_0x26e808: ;
    r14 = [self status];
    r15 = [(id)r14 setText:v0];
    if (!0) goto label_0x26e828;

label_0x26e828: ;
    if (!r8) goto label_0x26e830;

label_0x26e830: ;
    if (!(r8 & 1)) goto label_0x26e85c;
    r16 = [(id)r6 objectForKeyedSubscript:@"removing"];
    r17 = [(id)r16 boolValue];
    goto label_0x26e908;

label_0x26e85c: ;
    r18 = [self resultMessage];
    r19 = [(id)r18 length];
    if (!r19) goto label_0x26e904;
    r20 = [self resultMessage];
    r21 = [self status];
    r22 = [(id)r21 text];
    r23 = [NSString stringWithFormat:@"%@\n%@"];
    r24 = [self status];
    r25 = [(id)r24 setText:r23];

label_0x26e904: ;

label_0x26e908: ;
    r26 = [self progress];
    r27 = [(id)r26 setHidden:1];
    if (!r8) goto label_0x26e928;
    r28 = [(id)r6 objectForKeyedSubscript:@"total"];
    r29 = [(id)r28 unsignedIntegerValue];
    if (!r29) goto label_0x26e988;
    r30 = [(id)r6 objectForKeyedSubscript:@"confirmed"];
    r31 = [(id)r30 floatValue];
    r32 = [(id)r6 objectForKeyedSubscript:@"total"];
    r33 = [(id)r32 floatValue];
    goto label_0x26e98c;

label_0x26e988: ;

label_0x26e98c: ;
    r34 = [self progress];
    r35 = [(id)r34 setProgress:v2];
    if (!r29) goto label_0x26e9b8;
    if (!r8) goto label_0x26ea18;
    r36 = [(id)r6 objectForKeyedSubscript:@"total"];
    r37 = [(id)r6 objectForKeyedSubscript:@"confirmed"];
    r38 = [NSString stringWithFormat:@"已读取 %@ 项 · 已确认取消 %@ 项"];
    goto label_0x26ea2c;
    r39 = [self allWorks];
    if (!(r39 & 1)) goto label_0x26eac0;

label_0x26ea2c: ;
    r40 = [self count];
    r41 = [(id)r40 setText:@"已选择全部作品收藏，包含未分类作品"];
    if (!0) goto label_0x26ea54;

label_0x26ea54: ;
    if (!r8) goto label_0x26ea70;
    goto label_0x26ea78;

label_0x26ea70: ;

label_0x26ea78: ;
    r42 = [self clearButton];
    r43 = [(id)r42 setTitle:@"清理选中收藏" forState:0];
    if (!(r40 & 1)) goto label_0x26eaac;
    goto label_0x26eaf4;
    r44 = [self waiting];
    if (!(r44 & 1)) goto label_0x26eae4;
    goto label_0x26eaf4;

label_0x26eac0: ;
    r45 = [self unclassified];
    if (!r45) goto label_0x26ecb0;
    r46 = [self more];
    if (!(r46 & 1)) goto label_0x26eed4;
    goto label_0x26ea2c;
    r47 = [self allWorks];
    if (!(r47 & 1)) goto label_0x26ecf0;

label_0x26eaec: ;

label_0x26eaf4: ;
    r48 = [self clearButton];
    r49 = [(id)r48 setEnabled:1];
    if (!0) goto label_0x26eb18;

label_0x26eb18: ;
    r50 = [self clearButton];
    r51 = [(id)r50 isEnabled];
    r52 = [self clearButton];
    r53 = [(id)r52 setAlpha:0.45];
    r54 = [self waiting];
    if (!r54) goto label_0x26eb90;
    r55 = DY_SDK_CALL(CACurrentMediaTime, r54);
    r56 = [self waitingAt];
    if ((r8 & 1)) goto label_0x26eb98;
    r57 = [self failed];
    goto label_0x26eb9c;

label_0x26eb90: ;
    if (!(r8 & 1)) goto label_0x26eb80;

label_0x26eb98: ;

label_0x26eb9c: ;
    r58 = [self taskButton];
    r59 = [(id)r58 setHidden:v2];
    r60 = [self taskButton];
    r61 = [(id)r60 setTitle:((r8 != 0) ? @"查看清理进度 / 处理暂停" : ((0 != 0) ? @"停止分类读取，保留已读" : @"继续读取分类")) forState:0];
    if (!r11) goto label_0x26ec14;
    if (!(((0 != 0) ? @"停止分类读取，保留已读" : @"继续读取分类") & 1)) goto label_0x26ec0c;
    goto label_0x26ec14;
    r62 = [self waiting];

label_0x26ec14: ;
    r63 = [self taskButton];
    r64 = [(id)r63 setEnabled:1];
    r65 = [self allFolders];
    if ((r65 & 1)) goto label_0x26ed40;
    r66 = [self allWorks];
    if (!(r66 & 1)) goto label_0x26ec54;
    goto label_0x26ed40;

label_0x26ec54: ;
    r67 = [self folders];
    r68 = [(id)r67 count];
    if (!r68) goto label_0x26ed38;
    r69 = [self selectedIDs];
    r70 = [(id)r69 count];
    r71 = [self folders];
    r72 = [(id)r71 count];
    goto label_0x26ed3c;

label_0x26ecb0: ;
    r73 = [self selectedIDs];
    r74 = [(id)r73 count];
    r75 = [(id)g_data_0x79fa50 stringWithFormat:@"已选 %lu 个文件夹 · 重复作品只处理一次"];
    goto label_0x26ea2c;

label_0x26ecf0: ;
    r76 = [self unclassified];
    if (!r76) goto label_0x26ed0c;
    r77 = [self more];
    if ((r77 & 1)) goto label_0x26ed0c;
    r78 = [self failed];
    if (!r78) goto label_0x26eaec;

label_0x26ed0c: ;
    r79 = [self selectedIDs];
    r80 = [(id)r79 count];
    if (!r80) goto label_0x26ef08;
    r81 = [self allFolders];
    if (!r81) goto label_0x26ef14;
    r82 = [self more];
    goto label_0x26ef0c;

label_0x26ed38: ;

label_0x26ed40: ;
    r83 = [[UIBarButtonItem alloc] initWithTitle:1 style:0 target:self action:@selector(selectAll)];
    if (!(r40 & 1)) goto label_0x26ed6c;
    goto label_0x26ed88;

label_0x26ed6c: ;
    r84 = [self folders];
    r85 = [(id)r84 count];
    r86 = [(id)r83 setEnabled:(r85 != 0)];
    if ((r40 & 1)) goto label_0x26ed94;

label_0x26ed94: ;
    r87 = [UIImage systemImageNamed:@"arrow.clockwise"];
    r88 = [[UIBarButtonItem alloc] initWithImage:r87 style:0 target:self action:@selector(reloadFolders)];
    r89 = [(id)r88 setAccessibilityLabel:@"重新读取收藏分类"];
    if ((r40 & 1)) goto label_0x26edf4;
    r90 = [self waiting];
    if (!(r90 & 1)) goto label_0x26eeb8;

label_0x26edf4: ;

label_0x26edf8: ;
    r91 = [(id)r88 setEnabled:v2];
    r92 = [NSArray arrayWithObjects:&local_0x18 count:2];
    r93 = [self navigationItem];
    r94 = [(id)r93 setRightBarButtonItems:r92];
    if ((r8 & 1)) goto label_0x26ee68;
    r95 = [self failed];
    if ((r95 & 1)) goto label_0x26ee68;
    r96 = [self more];
    if (!r96) goto label_0x26ee68;
    r97 = [self folders];
    r98 = [(id)r97 count];
    if (!r98) goto label_0x26eef0;

label_0x26ee68: ;
    r99 = [self spinner];
    r100 = [(id)r99 stopAnimating];
    r101 = [self table];
    r102 = [(id)r101 reloadData];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x26ef20;
    return;
    r103 = [(id)r101 more];
    if (!r103) goto label_0x26eecc;
    r104 = [(id)r101 failed];
    goto label_0x26edf8;

label_0x26eecc: ;
    goto label_0x26edf8;
    r105 = [(id)r101 failed];
    goto label_0x26ea2c;

label_0x26eef0: ;
    r106 = [(id)r101 spinner];
    r107 = [(id)r106 startAnimating];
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
    r1 = [self account];
    r2 = hook_or_fn_0x191df0(r1);
    r3 = [(id)r1 isEqual:r2];
    if (!(r3 & 1)) goto label_0x26efbc;
    r4 = hook_or_fn_0x26bfe0(r1, r2);
    r5 = [(id)r4 objectForKeyedSubscript:@"active"];
    r6 = [(id)r5 boolValue];
    if ((r6 & 1)) goto label_0x26efb4;
    r7 = UIApplication.sharedApplication;
    r8 = [(id)r7 applicationState];
    if (!r8) goto label_0x26f01c;

label_0x26efb4: ;
    return;
    r9 = [self generation];
    r10 = [self setGeneration:(r9 + 1)];
    r11 = [self request];
    r12 = [(id)r11 cancel];
    r13 = [self setRequest:0];
    r14 = [self setWaiting:0];
    r15 = [self setFailed:1];
    r16 = [self setMessage:@"账号已变化，请重新进入"];
    r17 = [self timer];
    r18 = [(id)r17 invalidate];
    r19 = [self setTimer:0];

label_0x26f010: ;
    [self render];
    return;
    r20 = [self waiting];
    if (!r20) goto label_0x26f038;
    r21 = DY_SDK_CALL(CACurrentMediaTime, r20);
    r22 = [self waitingAt];
    if ((d8 - d0) >= 30) goto label_0x26f0a4;

label_0x26f038: ;
    r23 = hook_or_fn_0x271ca8();
    if (!r23) goto label_0x26f060;
    r24 = [self setMessage:@"请完成抖音验证，已读分类保留"];
    r25 = DY_SDK_CALL(CACurrentMediaTime, r24, @"请完成抖音验证，已读分类保留");
    r26 = [self setNextAt:@"请完成抖音验证，已读分类保留"];
    goto label_0x26f010;
    r27 = [self waiting];
    if ((r27 & 1)) goto label_0x26efb4;
    r28 = [self failed];
    if ((r28 & 1)) goto label_0x26efb4;
    r29 = [self more];
    if (!r29) goto label_0x26efb4;
    r30 = DY_SDK_CALL(CACurrentMediaTime, r29, @"请完成抖音验证，已读分类保留");
    r31 = [self nextAt];
    if (d8 > (d0 + 3)) goto label_0x26efb4;
    [self loadPage];
    return;

label_0x26f0a4: ;
    r32 = [self setMessage:@"仍在等待分类回执，已读文件夹保留"];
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
    r1 = [self waiting];
    if ((r1 & 1)) goto label_0x26f248;
    r2 = [self failed];
    if (!r2) goto label_0x26f248;
    r3 = [self account];
    r4 = hook_or_fn_0x191df0(r3, v30);
    r5 = [(id)r3 isEqual:r4];
    if (!r5) goto label_0x26f248;
    r6 = hook_or_fn_0x271a28(r3, v30, r4);
    r7 = [DY_SDK_CALL(NSClassFromString, @"AWEFavoriteFileDataController") new];
    if (!r6) goto label_0x26f240;
    if (!r7) goto label_0x26f240;
    r8 = [self account];
    r9 = hook_or_fn_0x190f6c(r7, @"toUserID", r8);
    if (!(r9 & 1)) goto label_0x26f23c;
    r10 = hook_or_fn_0x190d78(r6, @"secUserID", r8);
    r11 = hook_or_fn_0x190f6c(r7, @"toUserSecID", r10);
    if (!r11) goto label_0x26f240;
    r12 = [self checkpoint];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r13) goto label_0x26f20c;

label_0x26f1ac: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x26f1bc;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);
    r15 = [self checkpoint];
    r16 = [(id)r15 objectForKeyedSubscript:(*v8)[0]];
    r17 = hook_or_fn_0x190f6c(r7, (*v8)[0], r16);
    if (!r17) goto label_0x26f23c;
    if ((0 + 1) < r13) goto label_0x26f1b0;
    r18 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r18) goto label_0x26f1ac;
    r19 = [self setReader:r7];
    r20 = [self setFailed:0];
    r21 = DY_SDK_CALL(CACurrentMediaTime, r20, (*v8)[0], 0, &local_0x40);
    r22 = [self setNextAt:0];
    r23 = [self setMessage:@"即将继续读取分类"];
    r24 = [self render];
    goto label_0x26f240;
    if ((*stack_chk_guard) != (*v8)) goto label_0x26f258;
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
    r1 = [self first];
    tmp2 = ((r1 != 0) ? @"refreshWithPlayTime:videoTIme:itemID:block:" : @"loadMoreWithPlayTime:videoTIme:itemID:block:");
    r3 = [self reader];
    r4 = hook_or_fn_0x2718f0(r3, tmp2, "v", "@@@@");
    if (!(r4 & 1)) goto label_0x26f498;
    r5 = [NSMutableDictionary new];
    r6 = [@[@"cursor", @"hasMore"] countByEnumeratingWithState:&local_0x70 objects:&local_0xb8 count:16];
    if (!r6) goto label_0x26f364;

label_0x26f300: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x26f310;
    r7 = DY_SDK_CALL(objc_enumerationMutation, @[@"cursor", @"hasMore"]);
    r8 = [self reader];
    r9 = hook_or_fn_0x190d78(r8, (*v8)[0]);
    if (!r9) goto label_0x26f344;
    r10 = [(id)r5 setObject:r9 forKeyedSubscript:(*v8)[0]];
    if ((0 + 1) < r6) goto label_0x26f304;
    r11 = [@[@"cursor", @"hasMore"] countByEnumeratingWithState:&local_0x70 objects:&local_0xb8 count:16];
    if (r11) goto label_0x26f300;
    r12 = [self setCheckpoint:r5];
    r13 = [self setWaiting:1];
    r14 = DY_SDK_CALL(CACurrentMediaTime, r13, (*v8)[0], 1, &local_0xb8);
    r15 = [self setWaitingAt:1];
    r16 = [self setMessage:@"正在读取收藏分类…"];
    r17 = [self render];
    r18 = [self generation];
    r19 = [self setGeneration:(r18 + 1)];
    *&local_0x68 = /* weak */ self;
    r20 = [self reader];
    r21 = [self account];
    r22 = [DY778ListNativeRequest account:r21 target:0 model:NSClassFromString(@"AWEProfileFavoriteCollectsListResponseModel") invoke:&local_0x38 completion:&local_0x8];
    r23 = [self setRequest:r22];
    goto label_0x26f4b4;
    r24 = [self setFailed:1];
    r25 = [self setMessage:@"当前版本的分类读取接口不可用"];
    r26 = [self render];
    if ((*stack_chk_guard) != &hook_or_fn_0x270fc8) goto label_0x26f4c8;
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
    r1 = [self folders];
    r2 = [(id)r1 count];
    return r2;
    return 2;

label_0x26f520: ;
    return (NSInteger)DYVal();
}

// [0x26f524..0x26f554]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    return ((titleForHeaderInSection == 0) ? @"清理范围" : @"按收藏文件夹选择");
}

// [0x26f554..0x26f584]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    DYVal tmp1;
    tmp1 = ((titleForFooterInSection == 0) ? @"全部包含所有作品收藏；未分类仅包含未放入任何文件夹的作品。全选文件夹不包含未分类作品。" : @"可多选。清理会取消作品收藏，同时从其他收藏位置移除；文件夹保留。读取所选范围并去重后再批量处理。");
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
    r1 = [tableView dequeueReusableCellWithIdentifier:@"folder"];
    if (!r1) goto label_0x26f5d0;
    goto label_0x26f5ec;

label_0x26f5d0: ;
    r2 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:@"folder"];
    r3 = [DAITheme cardBg];
    r4 = [(id)r2 setBackgroundColor:r3];
    r5 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleBody)];
    r6 = [(id)r2 textLabel];
    r7 = [(id)r6 setFont:r5];
    r8 = [(id)r2 textLabel];
    r9 = [(id)r8 setNumberOfLines:2];
    r10 = [(id)r2 textLabel];
    r11 = [(id)r10 setAdjustsFontForContentSizeCategory:1];
    r12 = [UIColor labelColor];
    r13 = [(id)r2 textLabel];
    r14 = [(id)r13 setTextColor:r12];
    r15 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleCaption1)];
    r16 = [(id)r2 detailTextLabel];
    r17 = [(id)r16 setFont:r15];
    r18 = [(id)r2 detailTextLabel];
    r19 = [(id)r18 setNumberOfLines:0];
    r20 = [(id)r2 detailTextLabel];
    r21 = [(id)r20 setAdjustsFontForContentSizeCategory:1];
    r22 = [UIColor secondaryLabelColor];
    r23 = [(id)r2 detailTextLabel];
    r24 = [(id)r23 setTextColor:r22];
    r25 = [(id)r2 setAccessoryView:0];
    r26 = [cellForRowAtIndexPath row];
    if (!r26) goto label_0x26f768;
    r27 = [self unclassified];
    goto label_0x26f770;

label_0x26f768: ;
    r28 = [self allWorks];

label_0x26f770: ;
    r29 = [cellForRowAtIndexPath section];
    if (!r29) goto label_0x26f934;
    r30 = [self folders];
    r31 = [cellForRowAtIndexPath row];
    r32 = [(id)r30 objectAtIndexedSubscript:r31];
    r33 = hook_or_fn_0x190d78(r32, @"favoriteFolderID", r31);
    r34 = hook_or_fn_0x271998(r33, @"favoriteFolderID", r31);
    r35 = [self selectedIDs];
    r36 = [(id)r35 containsObject:r34];
    r37 = hook_or_fn_0x190d78(r32, @"favoriteFolderName", r34);
    r38 = [NSString class];
    r39 = DY_SDK_CALL(objc_opt_isKindOfClass, r37, r38, r34);
    r40 = [(id)r2 textLabel];
    r41 = [(id)r40 setText:((cond != 0) ? r37 : @"未命名收藏夹")];
    r42 = hook_or_fn_0x190d78(r32, @"isSecret", ((cond != 0) ? r37 : @"未命名收藏夹"));
    r43 = [NSNumber class];
    r44 = DY_SDK_CALL(objc_opt_isKindOfClass, r42, r43, ((cond != 0) ? r37 : @"未命名收藏夹"));
    if (!(r44 & 1)) goto label_0x26f9ac;
    r45 = [(id)r42 boolValue];
    r46 = [DY778ListFolderPrivacyBadge new];
    r47 = [(id)r46 setText:((r45 != 0) ? @"私密" : @"公开")];
    r48 = [UIFontMetrics metricsForTextStyle:(*UIFontTextStyleCaption1)];
    r49 = [UIFont systemFontOfSize:(*UIFontTextStyleCaption1) weight:v3];
    r50 = [(id)r48 scaledFontForFont:r49];
    r51 = [(id)r46 setFont:r50];
    r52 = [(id)r46 setAdjustsFontForContentSizeCategory:1];
    r53 = [(id)r46 setTextAlignment:1];
    if (!r45) goto label_0x26f9b8;
    r54 = [UIColor systemOrangeColor];
    goto label_0x26f9c4;
    r55 = [(id)r32 row];
    r56 = [(id)r2 textLabel];
    r57 = [(id)r56 setText:((r55 == 0) ? @"全部" : @"未分类")];
    r58 = [(id)r32 row];
    r59 = [(id)r2 detailTextLabel];
    r60 = [(id)r59 setText:((r58 == 0) ? @"所有作品收藏，含文件夹内及未分类作品" : @"仅清理未加入任何收藏文件夹的作品")];
    goto label_0x26fac4;

label_0x26f9ac: ;
    goto label_0x26fa24;

label_0x26f9b8: ;
    r61 = [(id)v0 systemBlueColor];
    r62 = [(id)r46 setTextColor:r61];
    r63 = [(id)r46 textColor];
    r64 = [(id)r63 colorWithAlphaComponent:r61];
    r65 = [(id)r46 setBackgroundColor:r64];
    r66 = [(id)r46 setClipsToBounds:1];
    r67 = [(id)r46 sizeToFit];
    r68 = [(id)r2 setAccessoryView:r46];

label_0x26fa24: ;
    r69 = hook_or_fn_0x190d78(r59, @"totalItemsNumber");
    r70 = hook_or_fn_0x191d50(r69, @"totalItemsNumber");
    r71 = [(id)r70 length];
    if (!r71) goto label_0x26fa84;
    r72 = [NSString stringWithFormat:@"%@ 项"];
    goto label_0x26fa8c;

label_0x26fa84: ;

label_0x26fa8c: ;
    r73 = [(id)r2 detailTextLabel];
    r74 = [(id)r73 setText:@"作品数量待核对"];
    if (!r71) goto label_0x26fab0;
    r75 = hook_or_fn_0x19226c(((r36 != 0) ? @"checkmark.circle.fill" : @"circle"), @"作品数量待核对");
    r76 = [(id)r2 imageView];
    r77 = [(id)r76 setImage:r75];
    if (!r36) goto label_0x26fb24;
    r78 = [UIColor systemRedColor];
    goto label_0x26fb30;

label_0x26fb24: ;
    r79 = [(id)v0 tertiaryLabelColor];
    r80 = [(id)r2 imageView];
    r81 = [(id)r80 setTintColor:r79];
    r82 = [(id)r2 setAccessoryType:0];
    r83 = [(id)r2 setAccessibilityTraits:0];
    r84 = [(id)r2 textLabel];
    r85 = [(id)r84 text];
    r86 = [@"" length];
    if (!r86) goto label_0x26fbe4;
    r87 = [(id)r2 detailTextLabel];
    r88 = [(id)r87 text];
    r89 = [NSString stringWithFormat:@"%@，%@"];
    goto label_0x26fc08;

label_0x26fbe4: ;
    r90 = [(id)r2 detailTextLabel];
    r91 = [(id)r90 text];

label_0x26fc08: ;
    r92 = [NSString stringWithFormat:@"%@，%@，%@"];
    r93 = [(id)r2 setAccessibilityLabel:r92];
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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = hook_or_fn_0x26bfe0(r1, v30, didSelectRowAtIndexPath, 1);
    r3 = [(id)r2 objectForKeyedSubscript:@"active"];
    r4 = [(id)r3 boolValue];
    if (!(r4 & 1)) goto label_0x26fccc;
    goto label_0x26fe3c;

label_0x26fccc: ;
    r5 = [self account];
    r6 = hook_or_fn_0x191df0(r5);
    r7 = [(id)r5 isEqual:r6];
    if (!r7) goto label_0x26fe3c;
    r8 = [self setResultMessage:0];
    r9 = [self setAllFolders:0];
    r10 = [didSelectRowAtIndexPath section];
    if (!r10) goto label_0x26fdc0;
    r11 = [self setAllWorks:0];
    r12 = [self setUnclassified:0];
    r13 = [self folders];
    r14 = [didSelectRowAtIndexPath row];
    r15 = [(id)r13 objectAtIndexedSubscript:r14];
    r16 = hook_or_fn_0x190d78(r15, @"favoriteFolderID", r14);
    r17 = hook_or_fn_0x271998(r16, @"favoriteFolderID", r14);
    r18 = [self selectedIDs];
    r19 = [(id)r18 containsObject:r17];
    if (!r19) goto label_0x26fde4;
    r20 = [self selectedIDs];
    r21 = [(id)r20 removeObject:r17];
    goto label_0x26fe00;
    r22 = [didSelectRowAtIndexPath row];
    if (!r22) goto label_0x26fe08;
    r23 = [self unclassified];
    r24 = [self setUnclassified:r17];
    r25 = [self setAllWorks:0];
    goto label_0x26fe20;

label_0x26fde4: ;
    if (!r17) goto label_0x26fe34;
    r26 = [self selectedIDs];
    r27 = [(id)r26 addObject:r17];
    goto label_0x26fe34;

label_0x26fe08: ;
    r28 = [self allWorks];
    r29 = [self setAllWorks:v2];
    r30 = [self setUnclassified:0];

label_0x26fe20: ;
    r31 = [self selectedIDs];
    r32 = [(id)r31 removeAllObjects];
    r33 = [self render];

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
    r2 = [(id)r1 objectForKeyedSubscript:@"active"];
    r3 = [(id)r2 boolValue];
    if (!(r3 & 1)) goto label_0x26fea8;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x27008c;
    return;

label_0x26fea8: ;
    r4 = [self account];
    r5 = hook_or_fn_0x191df0(r4);
    r6 = [(id)r4 isEqual:r5];
    if (!r6) goto label_0x27007c;
    r7 = [self allFolders];
    if (!(r7 & 1)) goto label_0x26ff20;
    r8 = [self setAllWorks:0];
    r9 = [self setUnclassified:0];
    r10 = [self setAllFolders:0];
    r11 = [self setResultMessage:0];
    r12 = [self selectedIDs];
    r13 = [(id)r12 removeAllObjects];
    goto label_0x270074;
    r14 = [self allWorks];
    if (!(r14 & 1)) goto label_0x26ff64;
    r15 = [self setAllWorks:0];
    r16 = [self setUnclassified:0];
    r17 = [self setAllFolders:1];
    r18 = [self setResultMessage:0];
    r19 = [self selectedIDs];
    r20 = [(id)r19 removeAllObjects];
    goto label_0x26ffe4;

label_0x26ff64: ;
    r21 = [self selectedIDs];
    r22 = [(id)r21 count];
    r23 = [self folders];
    r24 = [(id)r23 count];
    r25 = [self setAllWorks:0];
    r26 = [self setUnclassified:0];
    r27 = [self setAllFolders:(r22 != r24)];
    r28 = [self setResultMessage:0];
    r29 = [self selectedIDs];
    r30 = [(id)r29 removeAllObjects];
    if (r22 == r24) goto label_0x270078;
    r31 = [self folders];
    r32 = [(id)r31 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r32) goto label_0x270074;

label_0x270008: ;
    if ((*v8) == (*v8)) goto label_0x270018;
    r33 = DY_SDK_CALL(objc_enumerationMutation, r31);
    r34 = hook_or_fn_0x190d78((*v8)[0], @"favoriteFolderID");
    r35 = hook_or_fn_0x271998(r34, @"favoriteFolderID");
    if (!r35) goto label_0x27005c;
    r36 = [self selectedIDs];
    r37 = [(id)r36 addObject:r35];
    if ((0 + 1) < r32) goto label_0x27000c;
    r38 = [(id)r31 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r38) goto label_0x270008;
    r39 = [self render];
    if ((*stack_chk_guard) != (*v8)) goto label_0x27008c;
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
    r2 = [(id)r1 objectForKeyedSubscript:@"active"];
    r3 = [(id)r2 boolValue];
    if (!r3) goto label_0x270108;
    r4 = [DY778ListClearJob shared];
    r5 = [(id)r4 showTaskFrom:self];
    return;
    r6 = [self waiting];
    if (!r6) goto label_0x270124;
    r7 = DY_SDK_CALL(CACurrentMediaTime, r6, self);
    r8 = [self waitingAt];
    if ((d8 - d0) >= 30) goto label_0x27013c;

label_0x270124: ;
    [self resume];
    return;
    r9 = [self generation];
    r10 = [self setGeneration:(r9 + 1)];
    r11 = [self request];
    r12 = [(id)r11 cancel];
    r13 = [self setRequest:0];
    r14 = [self setWaiting:0];
    r15 = [self setFailed:1];
    r16 = [self setMessage:@"分类读取已暂停，可选择已读文件夹或继续读取"];
    [self render];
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
    r2 = [(id)r1 objectForKeyedSubscript:@"active"];
    r3 = [(id)r2 boolValue];
    if (!r3) goto label_0x270204;
    r4 = [DY778ListClearJob shared];
    r5 = [(id)r4 active];
    if (!r5) goto label_0x2701f4;
    r6 = [(id)r4 kind];
    if (r6 != 1) goto label_0x2701f4;
    r7 = [(id)r4 stop:@"已停止后续收藏清理"];
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x2704ec;
    goto label_0x270334;

label_0x270204: ;
    r8 = [(id)r4 clearButton];
    r9 = [(id)r8 isEnabled];
    if (!(r9 & 1)) goto label_0x270328;
    r10 = [(id)r4 account];
    r11 = hook_or_fn_0x191df0(r10);
    r12 = [(id)r10 isEqual:r11];
    if (!r12) goto label_0x2704dc;
    r13 = [NSMutableArray new];
    r14 = [(id)r4 folders];
    r15 = [(id)r14 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r15) goto label_0x270310;

label_0x270290: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2702a0;
    r16 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x2702a0: ;
    r17 = [(id)v0 selectedIDs];
    r18 = hook_or_fn_0x190d78(v8[0], @"favoriteFolderID");
    r19 = hook_or_fn_0x271998(r18, @"favoriteFolderID");
    r20 = [(id)r17 containsObject:r19];
    if (!r20) goto label_0x2702f8;
    r21 = [(id)r17 addObject:v8[0]];
    if ((0 + 1) < r15) goto label_0x270294;
    r22 = [(id)r14 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r22) goto label_0x270290;
    r23 = [(id)r14 allWorks];
    if (!(r23 & 1)) goto label_0x270348;
    goto label_0x270358;
    if ((*stack_chk_guard) != v8) goto label_0x2704ec;

label_0x270334: ;
    return;
    r24 = [(id)v0 unclassified];

label_0x270358: ;
    r25 = [(id)v0 unclassified];
    if (!r25) goto label_0x2703a0;
    r26 = [(id)r25 more];
    if ((r26 & 1)) goto label_0x2704d8;
    r27 = [(id)r26 failed];
    if ((r27 & 1)) goto label_0x2704d8;
    r28 = [(id)r27 folders];
    r29 = [(id)r28 mutableCopy];

label_0x2703a0: ;
    r30 = [(id)v0 account];
    r31 = [(id)r30 allWorks];
    if (!(r31 & 1)) goto label_0x2703cc;
    goto label_0x270408;
    r32 = [(id)r31 unclassified];
    if (!(r32 & 1)) goto label_0x2703e0;
    goto label_0x270408;

label_0x2703e0: ;
    r33 = [(id)r29 count];
    r34 = [NSString stringWithFormat:@"选中的 %lu 个收藏文件夹"];

label_0x270408: ;
    r35 = [NSString stringWithFormat:@"将读取%@，去重后批量取消作品收藏。不会删除文件夹，作品也会从其他收藏位置移除，此操作不能一键撤销。\n\n单次最多读取30000项，超出或读取中断会暂停，由你决定继续还是仅清理已读范围。\n\n进度保留在当前页面，也可以返回抖音浏览；退后台、切账号或关闭功能会停止。"];
    r36 = [(id)r35 unclassified];
    if (!r36) goto label_0x270450;
    r37 = [@"先核对全部收藏文件夹，再筛选未分类作品。核对不完整时会暂停，期间请勿调整收藏分类。\n\n" stringByAppendingString:r35];

label_0x270450: ;
    *&local_0x58 = /* weak */ v1;
    r38 = hook_or_fn_0x192fe4(r29, @"清理选中收藏？", r37, @"确认清理");
    if ((*stack_chk_guard) != &hook_or_fn_0x270a2c) goto label_0x2704ec;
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

// [0x2709bc..0x270a2c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
