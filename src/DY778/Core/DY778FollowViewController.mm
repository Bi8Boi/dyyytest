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
    r1 = [(id)*(arg0 + 0x20) tick];
    return *(arg0 + 0x20);
}

// [0x258e10..0x258e70]
DYVal hook_or_fn_0x258e10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x190d78(arg0, @"specialFollowStatus", arg2, arg3);
    r2 = [(id)r1 longLongValue];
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
    r3 = [(id)r2 length];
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
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    return ((cond != 0) ? arg0 : @"");
}

// [0x258f40..0x258ff8] // Refs: DY778RadarStore
DYVal hook_or_fn_0x258f40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [DY778RadarStore shared];
    r2 = hook_or_fn_0x258580(arg0, arg1, arg2, arg3);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x258fd0;
    r4 = [(id)r1 accountID];
    r5 = hook_or_fn_0x191df0(r4, arg1, arg2, arg3);
    r6 = [(id)r4 isEqual:r5];
    if (!r6) goto label_0x258fd8;
    r7 = [(id)r1 target:r2];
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
    r1 = [(id)*(arg0 + 0x20) stop];
    return *(arg0 + 0x20);
}

// [0x259018..0x259038]
DYVal hook_or_fn_0x259018(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) tick];
    return *(arg0 + 0x20);
}

// [0x259038..0x259040]
DYVal hook_or_fn_0x259038(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] settingsChanged];
}

// [0x25bde0..0x25be64]
DYVal hook_or_fn_0x25bde0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v23;
    r1 = hook_or_fn_0x191df0(arg0, arg1, arg2, arg3);
    r2 = [arg0[0x20] isEqual:r1];
    if (!r2) goto label_0x25be50;
    r3 = [(id)r2 job];
    r4 = [(id)r3 generation];
    if (v23 != r4) goto label_0x25be5c;
    r5 = [arg0[0x28] job];
    r6 = [(id)r5 startRemoval];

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
    r1 = [(id)*(arg0 + 0x20) visible];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x25bf30;

label_0x25bea4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x25beb4;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(id)*(arg0 + 0x20) job];
    r5 = [(id)r4 protectedUser:(*v8)[0]];
    if ((r5 & 1)) goto label_0x25bf1c;
    r6 = [(id)*(arg0 + 0x20) job];
    r7 = [(id)r6 selected];
    r8 = hook_or_fn_0x258580((*v8)[0], (*v8)[0]);
    r9 = [(id)r7 addObject:r8];
    if ((0 + 1) < r2) goto label_0x25bea8;
    r10 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x25bea4;
    r11 = [(id)*(arg0 + 0x20) render];
    if ((*stack_chk_guard) != (*v8)) goto label_0x25bf4c;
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
    r1 = [(id)*(arg0 + 0x28) job];
    r2 = [NSNumber numberWithInt:arg2];
    r3 = [(id)r1 setValue:r2 forKey:arg0[0x20]];
    r4 = [(id)*(arg0 + 0x28) render];

label_0x25bfb4: ;
    return *(arg0 + 0x28);
}

// [0x25bfc0..0x25c08c]
DYVal hook_or_fn_0x25bfc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if (!*(arg0 + 0x20)) goto label_0x25c074;
    r1 = [(id)*(arg0 + 0x20) visible];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x25c06c;

label_0x25c000: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x25c010;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(id)*(arg0 + 0x20) job];
    r5 = [(id)r4 selected];
    r6 = hook_or_fn_0x258580((*v8)[0]);
    r7 = [(id)r5 removeObject:r6];
    if ((0 + 1) < r2) goto label_0x25c004;
    r8 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x25c000;
    r9 = [(id)*(arg0 + 0x20) render];
    if ((*stack_chk_guard) != (*v8)) goto label_0x25c088;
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
    r1 = [super viewDidLoad];
    r2 = [self setTitle:@"关注用户清理"];
    if (!self) goto label_0x259098;
    r3 = [DAITheme applyAmberStyleToViewController:self];

label_0x259098: ;
    r4 = [DY778FollowJob shared];
    r5 = [self setJob:r4];
    r6 = [[UIBarButtonItem alloc] initWithTitle:@"筛选" style:0 target:self action:@selector(options)];
    r7 = [self navigationItem];
    r8 = [(id)r7 setRightBarButtonItem:r6];
    r9 = [[UISearchController alloc] initWithSearchResultsController:0];
    r10 = [self setSearch:r9];
    r11 = [self search];
    r12 = [(id)r11 setSearchResultsUpdater:self];
    r13 = [self search];
    r14 = [(id)r13 setObscuresBackgroundDuringPresentation:0];
    r15 = [self search];
    r16 = [(id)r15 searchBar];
    r17 = [(id)r16 setPlaceholder:@"搜索已读取用户的昵称、备注或抖音号"];
    r18 = [self search];
    r19 = [self navigationItem];
    r20 = [(id)r19 setSearchController:r18];
    r21 = [self navigationItem];
    r22 = [(id)r21 setHidesSearchBarWhenScrolling:0];
    r23 = [self setDefinesPresentationContext:1];
    r24 = [[UISegmentedControl alloc] initWithItems:@[@"全部", @"待清理", @"已排除", @"特别关注"]];
    r25 = [self setScope:r24];
    r26 = [self scope];
    r27 = [(id)r26 setSelectedSegmentIndex:0];
    r28 = [self scope];
    r29 = [(id)r28 addTarget:self action:@selector(render) forControlEvents:0x1000];
    r30 = [UILabel new];
    r31 = [self setStatus:r30];
    r32 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleCaption1)];
    r33 = [self status];
    r34 = [(id)r33 setFont:r32];
    r35 = [UIColor secondaryLabelColor];
    r36 = [self status];
    r37 = [(id)r36 setTextColor:r35];
    r38 = [self status];
    r39 = [(id)r38 setNumberOfLines:0];
    r40 = [[UITableView alloc] initWithFrame:0 style:@selector(render)];
    r41 = [self setTable:r40];
    r42 = [DAITheme canvasBg];
    r43 = [self table];
    r44 = [(id)r43 setBackgroundColor:r42];
    r45 = [self table];
    r46 = [(id)r45 setDataSource:self];
    r47 = [self table];
    r48 = [(id)r47 setDelegate:self];
    r49 = [self table];
    r50 = [(id)r49 setRowHeight:self];
    r51 = [self table];
    r52 = [(id)r51 setEstimatedRowHeight:self];
    r53 = [self table];
    r54 = [(id)r53 setKeyboardDismissMode:1];
    r55 = [UILabel new];
    r56 = [self setCount:r55];
    r57 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleCaption1)];
    r58 = [self count];
    r59 = [(id)r58 setFont:r57];
    r60 = [self count];
    r61 = [(id)r60 setTextAlignment:1];
    r62 = [UIColor secondaryLabelColor];
    r63 = [self count];
    r64 = [(id)r63 setTextColor:r62];
    r65 = [UIButton buttonWithType:1];
    r66 = [self setClearButton:r65];
    r67 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleHeadline)];
    r68 = [self clearButton];
    r69 = [(id)r68 titleLabel];
    r70 = [(id)r69 setFont:r67];
    r71 = [DAITheme monoAccentBg];
    r72 = [self clearButton];
    r73 = [(id)r72 setBackgroundColor:r71];
    r74 = [self clearButton];
    r75 = [DAITheme monoAccentFg];
    r76 = [(id)r74 setTitleColor:r75 forState:0];
    r77 = [self clearButton];
    r78 = [(id)r77 layer];
    r79 = [(id)r78 setCornerRadius:14];
    r80 = [self clearButton];
    r81 = [(id)r80 addTarget:self action:@selector(confirmClear) forControlEvents:64];
    r82 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:101];
    r83 = [self setSpinner:r82];
    r84 = [DAITheme monoAccentBg];
    r85 = [self spinner];
    r86 = [(id)r85 setColor:r84];
    r87 = [self scope];
    r88 = [self status];
    r89 = [self table];
    r90 = [self count];
    r91 = [self clearButton];
    r92 = [self spinner];
    r93 = [NSArray arrayWithObjects:&local_0x3b0 count:6];
    r94 = [(id)r93 countByEnumeratingWithState:&local_0x2c0 objects:(v29 - 0xe0) count:16];
    if (!r94) goto label_0x2596e4;

label_0x259694: ;

label_0x259698: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2596a8;
    r95 = DY_SDK_CALL(objc_enumerationMutation, r93);

label_0x2596a8: ;
    r96 = [v8[0] setTranslatesAutoresizingMaskIntoConstraints:0];
    r97 = [self view];
    r98 = [(id)r97 addSubview:v8[0]];
    if ((0 + 1) < r94) goto label_0x259698;
    r99 = [(id)r93 countByEnumeratingWithState:&local_0x2c0 objects:(v29 - 0xe0) count:16];
    if (r99) goto label_0x259694;
    r100 = [self view];
    r101 = [(id)r100 safeAreaLayoutGuide];
    r102 = [self scope];
    r103 = [(id)r102 topAnchor];
    r104 = [(id)r101 topAnchor];
    r105 = [(id)r103 constraintEqualToAnchor:r104 constant:(v29 - 0xe0)];
    r106 = [self scope];
    r107 = [(id)r106 leadingAnchor];
    r108 = [(id)r101 leadingAnchor];
    r109 = [(id)r107 constraintEqualToAnchor:r108 constant:(v29 - 0xe0)];
    r110 = [self scope];
    r111 = [(id)r110 trailingAnchor];
    r112 = [(id)r101 trailingAnchor];
    r113 = [(id)r111 constraintEqualToAnchor:r112 constant:(v29 - 0xe0)];
    r114 = [self status];
    r115 = [(id)r114 topAnchor];
    r116 = [self scope];
    r117 = [(id)r116 bottomAnchor];
    r118 = [(id)r115 constraintEqualToAnchor:r117 constant:(v29 - 0xe0)];
    r119 = [self status];
    r120 = [(id)r119 leadingAnchor];
    r121 = [self scope];
    r122 = [(id)r121 leadingAnchor];
    r123 = [(id)r122 constraintEqualToAnchor:r117];
    r124 = [self status];
    r125 = [(id)r124 trailingAnchor];
    r126 = [self scope];
    r127 = [(id)r126 trailingAnchor];
    r128 = [(id)r127 constraintEqualToAnchor:r117];
    r129 = [self table];
    r130 = [(id)r129 topAnchor];
    r131 = [self status];
    r132 = [(id)r131 bottomAnchor];
    r133 = [(id)r132 constraintEqualToAnchor:r117 constant:(v29 - 0xe0)];
    r134 = [self table];
    r135 = [(id)r134 leadingAnchor];
    r136 = [(id)r101 leadingAnchor];
    r137 = [(id)r136 constraintEqualToAnchor:r117];
    r138 = [self table];
    r139 = [(id)r138 trailingAnchor];
    r140 = [(id)r101 trailingAnchor];
    r141 = [(id)r140 constraintEqualToAnchor:r117];
    r142 = [self clearButton];
    r143 = [(id)r142 bottomAnchor];
    r144 = [(id)r101 bottomAnchor];
    r145 = [(id)r144 constraintEqualToAnchor:r117 constant:(v29 - 0xe0)];
    r146 = [self clearButton];
    r147 = [(id)r146 leadingAnchor];
    r148 = [self scope];
    r149 = [(id)r148 leadingAnchor];
    r150 = [(id)r149 constraintEqualToAnchor:r117];
    r151 = [self clearButton];
    r152 = [(id)r151 trailingAnchor];
    r153 = [self scope];
    r154 = [(id)r153 trailingAnchor];
    r155 = [(id)r154 constraintEqualToAnchor:r117];
    r156 = [self clearButton];
    r157 = [(id)r156 heightAnchor];
    r158 = [(id)r157 constraintGreaterThanOrEqualToConstant:r117];
    r159 = [self count];
    r160 = [(id)r159 bottomAnchor];
    r161 = [self clearButton];
    r162 = [(id)r161 topAnchor];
    r163 = [(id)r162 constraintEqualToAnchor:r117 constant:(v29 - 0xe0)];
    r164 = [self count];
    r165 = [(id)r164 leadingAnchor];
    r166 = [self scope];
    r167 = [(id)r166 leadingAnchor];
    r168 = [(id)r167 constraintEqualToAnchor:r117];
    r169 = [self count];
    r170 = [(id)r169 trailingAnchor];
    r171 = [self scope];
    r172 = [(id)r171 trailingAnchor];
    r173 = [(id)r172 constraintEqualToAnchor:r117];
    r174 = [self table];
    r175 = [(id)r174 bottomAnchor];
    r176 = [self count];
    r177 = [(id)r176 topAnchor];
    r178 = [(id)r177 constraintEqualToAnchor:r117 constant:(v29 - 0xe0)];
    r179 = [self spinner];
    r180 = [(id)r179 centerXAnchor];
    r181 = [self table];
    r182 = [(id)r181 centerXAnchor];
    r183 = [(id)r180 constraintEqualToAnchor:r182];
    r184 = [self spinner];
    r185 = [(id)r184 centerYAnchor];
    r186 = [self table];
    r187 = [(id)r186 centerYAnchor];
    r188 = [(id)r185 constraintEqualToAnchor:r187];
    r189 = [NSArray arrayWithObjects:&local_0x318 count:19];
    r190 = [NSLayoutConstraint activateConstraints:r189];
    r191 = NSNotificationCenter.defaultCenter;
    r192 = [(id)r191 addObserver:self selector:@selector(render) name:@"DY778Radar.StoreChanged" object:0];
    *&local_0x2b8 = /* weak */ self;
    r193 = [self job];
    r194 = [(id)r193 setChanged:&local_0x290];
    r195 = [self job];
    r196 = [(id)r195 account];
    if (!r196) goto label_0x25a194;
    r197 = [self job];
    r198 = [(id)r197 account];
    r199 = hook_or_fn_0x191df0(r198, &local_0x2b8, &local_0x290, @selector(render));
    r200 = [(id)r198 isEqual:r199];
    if ((r200 & 1)) goto label_0x25a198;
    r201 = [self job];
    r202 = [(id)r201 stop];
    r203 = [self job];
    r204 = [(id)r203 releaseTransient];

label_0x25a198: ;
    r205 = [self job];
    r206 = [(id)r205 removing];
    if (!r206) goto label_0x25a1b8;
    goto label_0x25a1f4;

label_0x25a1b8: ;
    r207 = [self job];
    r208 = [(id)r207 users];
    r209 = [(id)r208 count];
    if ((r209 == 0)) goto label_0x25a21c;
    r210 = [self render];
    if ((*stack_chk_guard) != v8) goto label_0x25a23c;
    return;

label_0x25a21c: ;
    r211 = [self job];
    r212 = [(id)r211 reset];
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
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x25a2b0..0x25a380]
- (void)viewDidDisappear:(BOOL)viewDidDisappear {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = [super viewDidDisappear:viewDidDisappear];
    r2 = [self isMovingFromParentViewController];
    if ((r2 & 1)) goto label_0x25a30c;
    r3 = [self isBeingDismissed];
    if ((r3 & 1)) goto label_0x25a30c;
    r4 = [self navigationController];
    r5 = [(id)r4 isBeingDismissed];
    if (!r5) goto label_0x25a378;

label_0x25a30c: ;
    r6 = [self job];
    r7 = [(id)r6 setChanged:0];
    r8 = [self job];
    r9 = [(id)r8 removing];
    if ((r9 & 1)) goto label_0x25a378;
    r10 = [self job];
    r11 = [(id)r10 stop];
    r12 = [self job];
    r13 = [(id)r12 releaseTransient];

label_0x25a378: ;
    return;
}

// [0x25a380..0x25a384]
- (void)updateSearchResultsForSearchController:(id)updateSearchResultsForSearchController {
    [self render];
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
    r1 = [self isViewLoaded];
    if (!r1) goto label_0x25a9f0;
    r2 = [self search];
    r3 = [(id)r2 searchBar];
    r4 = [(id)r3 text];
    r5 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r6 = [(id)r4 stringByTrimmingCharactersInSet:r5];
    r7 = [NSMutableArray new];
    r8 = [self job];
    r9 = [(id)r8 users];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (!r10) goto label_0x25a68c;

label_0x25a46c: ;

label_0x25a470: ;
    if ((*v8) == v9) goto label_0x25a480;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);
    r12 = hook_or_fn_0x258580((*v8)[0]);
    r13 = [self job];
    r14 = [(id)r13 protectedUser:(*v8)[0]];
    r15 = [self job];
    r16 = [(id)r15 selected];
    r17 = [(id)r16 containsObject:r12];
    r18 = [self scope];
    r19 = [(id)r18 selectedSegmentIndex];
    r20 = hook_or_fn_0x258e10((*v8)[0], r12);
    if (r19 == 1) goto label_0x25a540;
    if (r19 == 3) goto label_0x25a538;
    if (r19 != 2) goto label_0x25a548;
    if ((r14 & 1)) goto label_0x25a548;
    goto label_0x25a658;

label_0x25a538: ;
    if ((r20 & 1)) goto label_0x25a548;
    goto label_0x25a658;

label_0x25a540: ;
    if (!(*v8)) goto label_0x25a658;

label_0x25a548: ;
    r21 = hook_or_fn_0x190d78((*v8)[0], @"nickname");
    r22 = hook_or_fn_0x258f04(r21, @"nickname");
    r23 = hook_or_fn_0x258e70((*v8)[0], @"nickname");
    r24 = hook_or_fn_0x190d78((*v8)[0], @"uniqueIDForShow");
    r25 = hook_or_fn_0x258f04(r24, @"uniqueIDForShow");
    r26 = hook_or_fn_0x190d78((*v8)[0], @"shortID");
    r27 = hook_or_fn_0x258f04(r26, @"shortID");
    r28 = [NSString stringWithFormat:@"%@ %@ %@ %@"];
    r29 = [(id)r6 length];
    if (!r29) goto label_0x25a63c;
    r30 = [(id)r28 rangeOfString:r6 options:129];
    if (r30 == 9223372036854775807) goto label_0x25a644;

label_0x25a63c: ;
    r31 = [(id)r7 addObject:(*v8)[0]];

label_0x25a658: ;
    if ((0 + 1) < r10) goto label_0x25a470;
    r32 = [(id)r9 countByEnumeratingWithState:&local_0x80 objects:&local_0xc0 count:16];
    if (r32) goto label_0x25a46c;
    r33 = [(id)r23 setVisible:r7];
    r34 = [(id)r23 job];
    r35 = [(id)r34 message];
    r36 = [(id)r23 status];
    r37 = [(id)r36 setText:r35];
    r38 = [(id)r23 job];
    r39 = [(id)r38 removing];
    r40 = [(id)r23 navigationItem];
    r41 = [(id)r40 rightBarButtonItem];
    r42 = [(id)r41 setTitle:((r39 != 0) ? @"停止" : @"筛选")];
    r43 = [(id)r23 job];
    r44 = [(id)r43 users];
    r45 = [(id)r44 count];
    r46 = [NSString stringWithFormat:@"已读 %lu · 排除 %lu · 选中 %lu"];
    r47 = [(id)r23 count];
    r48 = [(id)r47 setText:r46];
    r49 = [(id)r23 clearButton];
    r50 = [(id)r23 job];
    r51 = [(id)r50 removing];
    if (!(r51 & 1)) goto label_0x25a7e0;
    goto label_0x25a800;

label_0x25a7e0: ;
    r52 = [(id)g_data_0x79c070 stringWithFormat:@"取消关注 %lu 人"];

label_0x25a800: ;
    r53 = [(id)r49 setTitle:r52 forState:0];
    if ((r51 & 1)) goto label_0x25a810;
    r54 = [(id)r23 job];
    r55 = [(id)r54 removing];
    if (!(r55 & 1)) goto label_0x25a83c;
    goto label_0x25a874;

label_0x25a83c: ;
    if (!(r27 + (*v8))) goto label_0x25a86c;
    r56 = [(id)r23 job];
    r57 = [(id)r56 reading];
    if (!(r57 & 1)) goto label_0x25aac4;
    goto label_0x25a874;

label_0x25a874: ;
    r58 = [(id)r23 clearButton];
    r59 = [(id)r58 setEnabled:0];
    if (!0) goto label_0x25a89c;

label_0x25a89c: ;
    if (!0) goto label_0x25a8a4;
    r60 = [(id)r23 clearButton];
    r61 = [(id)r60 isEnabled];
    r62 = [(id)r23 clearButton];
    r63 = [(id)r62 setAlpha:0.45];
    r64 = [(id)r23 job];
    r65 = [(id)r64 users];
    r66 = [(id)r65 count];
    if (!r66) goto label_0x25a920;
    goto label_0x25a95c;

label_0x25a920: ;
    r67 = [(id)r23 job];
    r68 = [(id)r67 reading];
    if (!r68) goto label_0x25a95c;
    r69 = [(id)r23 spinner];
    r70 = [(id)r69 startAnimating];
    goto label_0x25a970;

label_0x25a95c: ;
    r71 = [(id)r23 spinner];
    r72 = [(id)r71 stopAnimating];
    r73 = [(id)r23 visible];
    r74 = [(id)r73 count];
    if (!r74) goto label_0x25a994;
    goto label_0x25a9b4;

label_0x25a994: ;
    r75 = [(id)r23 job];
    r76 = [(id)r75 reading];
    if (!(r76 & 1)) goto label_0x25aa00;

label_0x25a9b4: ;
    r77 = [(id)r23 table];
    r78 = [(id)r77 setBackgroundView:0];
    r79 = [(id)r23 table];
    r80 = [(id)r79 reloadData];
    if ((*stack_chk_guard) != v8) goto label_0x25aaec;
    return;

label_0x25aa00: ;
    r81 = [UILabel new];
    r82 = [(id)r23 job];
    r83 = [(id)r82 users];
    r84 = [(id)r83 count];
    r85 = [(id)r81 setText:((r84 == 0) ? @"暂无可显示的关注用户" : @"没有符合筛选条件的用户")];
    r86 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleSubheadline)];
    r87 = [(id)r81 setFont:r86];
    r88 = [UIColor secondaryLabelColor];
    r89 = [(id)r81 setTextColor:r88];
    r90 = [(id)r81 setTextAlignment:1];
    r91 = [(id)r81 setNumberOfLines:0];
    r92 = [(id)r23 table];
    r93 = [(id)r92 setBackgroundView:r81];
    goto label_0x25a9cc;

label_0x25aac4: ;
    r94 = [(id)r23 job];
    r95 = [(id)r94 waiting];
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
    r1 = [self visible];
    r2 = [(id)r1 count];
    return r2;
}

// [0x25ab1c..0x25b154]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, tmp51;
    r1 = [tableView dequeueReusableCellWithIdentifier:@"follow"];
    if (!r1) goto label_0x25ab64;
    goto label_0x25ab80;

label_0x25ab64: ;
    r2 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:@"follow"];
    r3 = [self visible];
    r4 = [cellForRowAtIndexPath row];
    r5 = [(id)r3 objectAtIndexedSubscript:r4];
    r6 = hook_or_fn_0x258580(r5, r4, @"follow");
    r7 = hook_or_fn_0x190d78(r5, @"nickname", r4, @"follow");
    r8 = hook_or_fn_0x258f04(r7, @"nickname", r4, @"follow");
    r9 = hook_or_fn_0x258e70(r5, @"nickname", r4, @"follow");
    r10 = [DAITheme cardBg];
    r11 = [(id)r2 setBackgroundColor:r10];
    r12 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleBody)];
    r13 = [(id)r2 textLabel];
    r14 = [(id)r13 setFont:r12];
    r15 = [(id)r2 textLabel];
    r16 = [(id)r15 setNumberOfLines:2];
    r17 = [UIFont preferredFontForTextStyle:(*UIFontTextStyleCaption1)];
    r18 = [(id)r2 detailTextLabel];
    r19 = [(id)r18 setFont:r17];
    r20 = [(id)r2 detailTextLabel];
    r21 = [(id)r20 setNumberOfLines:0];
    r22 = [(id)r9 length];
    if (!r22) goto label_0x25acfc;
    r23 = [NSString stringWithFormat:@"%@ · %@"];
    goto label_0x25ad10;
    r24 = [(id)r8 length];

label_0x25ad10: ;
    r25 = [(id)r2 textLabel];
    r26 = [(id)r25 setText:((r24 == 0) ? @"未命名用户" : r8)];
    if (!r22) goto label_0x25ad30;

label_0x25ad30: ;
    r27 = hook_or_fn_0x190d78(r5, @"uniqueIDForShow");
    r28 = hook_or_fn_0x258f04(r27, @"uniqueIDForShow");
    r29 = [(id)r28 length];
    if (!r29) goto label_0x25ad70;
    goto label_0x25ada4;

label_0x25ad70: ;
    r30 = hook_or_fn_0x190d78(r5, @"shortID");
    r31 = hook_or_fn_0x258f04(r30, @"shortID");

label_0x25ada4: ;
    r32 = [self job];
    r33 = [(id)r32 protectedUser:r5];
    r34 = [self job];
    r35 = [(id)r34 selected];
    r36 = [(id)r35 containsObject:r6];
    r37 = hook_or_fn_0x190d78(r5, @"followStatus", r6);
    r38 = [(id)r37 longLongValue];
    r39 = hook_or_fn_0x190d78(r5, @"followerStatus", r6);
    r40 = [(id)r39 longLongValue];
    r41 = hook_or_fn_0x258e10(r5, @"followerStatus", r6);
    if (!r41) goto label_0x25aea4;
    r42 = hook_or_fn_0x258f40(r5, @"followerStatus", r6);
    r43 = [((r38 == 2) ? ((r40 == 1) ? @"互关好友" : @"关系待核对") : @"已关注") stringByAppendingString:((r42 != 0) ? @" · DYins特别关注" : @" · 特别关注")];

label_0x25aea4: ;
    r44 = hook_or_fn_0x190d78(r5, @"closeFriendsStatus");
    r45 = [(id)r44 longLongValue];
    if (r45 < 1) goto label_0x25aeec;
    r46 = [(id)r43 stringByAppendingString:@" · 密友"];

label_0x25aeec: ;
    r47 = [(id)r31 length];
    r48 = [self job];
    r49 = [(id)r48 uncertain];
    r50 = [(id)r49 containsObject:r6];
    tmp51 = ((r33 != 0) ? @"shield.lefthalf.filled" : ((r36 != 0) ? @"checkmark.circle.fill" : @"circle"));
    r52 = [NSString stringWithFormat:@"%@%@ · %@ · %@"];
    r53 = [(id)r2 detailTextLabel];
    r54 = [(id)r53 setText:r52];
    r55 = [UIColor secondaryLabelColor];
    r56 = [(id)r2 detailTextLabel];
    r57 = [(id)r56 setTextColor:r55];
    r58 = [UIColor labelColor];
    r59 = [(id)r2 textLabel];
    r60 = [(id)r59 setTextColor:r58];
    r61 = hook_or_fn_0x19226c(tmp51, r58);
    r62 = [(id)r2 imageView];
    r63 = [(id)r62 setImage:r61];
    if (!r33) goto label_0x25b074;
    r64 = [UIColor secondaryLabelColor];
    goto label_0x25b084;
    r65 = [DAITheme monoAccentBg];
    r66 = [(id)r2 imageView];
    r67 = [(id)r66 setTintColor:r65];
    r68 = [(id)r2 setAccessoryType:0];
    r69 = [(id)r2 textLabel];
    r70 = [(id)r69 text];
    r71 = [(id)r2 detailTextLabel];
    r72 = [(id)r71 text];
    r73 = [NSString stringWithFormat:@"%@，%@"];
    r74 = [(id)r2 setAccessibilityLabel:r73];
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
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [self job];
    r3 = [(id)r2 removing];
    if ((r3 & 1)) goto label_0x25b26c;
    r4 = [self visible];
    r5 = [didSelectRowAtIndexPath row];
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = hook_or_fn_0x258580(r6, v30, r5, 1);
    r8 = [self job];
    r9 = [(id)r8 protectedUser:r6];
    if (!r9) goto label_0x25b1f4;
    r10 = hook_or_fn_0x192488(@"此用户已排除，可左滑移出排除列表或在筛选中调整规则", v30, r6, 1);
    goto label_0x25b264;

label_0x25b1f4: ;
    r11 = [self job];
    r12 = [(id)r11 selected];
    r13 = [(id)r12 containsObject:r7];
    r14 = [self job];
    r15 = [(id)r14 selected];
    if (!r13) goto label_0x25b254;
    r16 = [(id)r15 removeObject:r7];
    goto label_0x25b258;

label_0x25b254: ;
    r17 = [(id)v0 addObject:v2];
    r18 = [self render];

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
    r1 = [self job];
    r2 = [(id)r1 removing];
    if (!(r2 & 1)) goto label_0x25b2c0;
    goto label_0x25b41c;

label_0x25b2c0: ;
    r3 = [0 visible];
    r4 = [trailingSwipeActionsConfigurationForRowAtIndexPath row];
    r5 = [(id)r3 objectAtIndexedSubscript:r4];
    r6 = hook_or_fn_0x258580(r5, r4);
    r7 = [0 job];
    r8 = [(id)r7 excluded];
    r9 = [(id)r8 containsObject:r6];
    *&local_0x38 = /* weak */ 0;
    r10 = [UIContextualAction contextualActionWithStyle:0 title:((r9 != 0) ? @"移出排除" : @"加入排除") handler:&local_0x0];
    r11 = [DAITheme monoAccentBg];
    r12 = [(id)r10 setBackgroundColor:r11];
    r13 = [NSArray arrayWithObjects:&local_0x40 count:1];
    r14 = [UISwipeActionsConfiguration configurationWithActions:r13];
    r15 = [(id)r14 setPerformsFirstActionWithFullSwipe:0];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x25b438;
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
    r1 = [self job];
    r2 = [(id)r1 removing];
    if (!r2) goto label_0x25b4b8;
    r3 = [self job];
    r4 = [(id)r3 stop];
    return;

label_0x25b4b8: ;
    r5 = [NSMutableArray array];
    *(v29 - 0x70) = /* weak */ self;
    r6 = [@[@"excludeMutual", @"excludeSpecial", @"excludeRemark"] count];
    if (0 >= r6) goto label_0x25b614;
    r7 = [@[@"excludeMutual", @"excludeSpecial", @"excludeRemark"] objectAtIndexedSubscript:0];
    r8 = [self job];
    r9 = [(id)r8 valueForKey:r7];
    r10 = [(id)r9 boolValue];
    r11 = [@[@"排除互关好友", @"排除特别关注及密友", @"排除有备注用户"] objectAtIndexedSubscript:0];
    r12 = [NSString stringWithFormat:@"%@ %@"];
    r13 = [DAIInsDialogAction actionWithTitle:r12 style:1 handler:(v29 - 0xa8)];
    r14 = [(id)r5 addObject:r13];
    goto label_0x25b4fc;

label_0x25b614: ;
    r15 = [DAIInsDialogAction actionWithTitle:@"选中当前结果（排除项除外）" style:0 handler:&local_0xc0];
    r16 = [(id)r5 addObject:r15];
    r17 = [DAIInsDialogAction actionWithTitle:@"取消选择当前结果" style:1 handler:&local_0x98];
    r18 = [(id)r5 addObject:r17];
    r19 = [self job];
    r20 = [(id)r19 reading];
    if (!r20) goto label_0x25b728;
    r21 = [DAIInsDialogAction actionWithTitle:@"停止读取，使用已读用户" style:1 handler:&local_0x70];
    r22 = [(id)r5 addObject:r21];
    goto label_0x25b7b8;

label_0x25b728: ;
    r23 = [self job];
    r24 = [(id)r23 more];
    if (!(r24 & 1)) goto label_0x25b7b4;
    r25 = [self job];
    r26 = [(id)r25 waiting];
    if ((r26 & 1)) goto label_0x25b7b8;
    r27 = [DAIInsDialogAction actionWithTitle:@"继续读取" style:1 handler:&local_0x48];
    r28 = [(id)r5 addObject:r27];
    goto label_0x25b71c;

label_0x25b7b8: ;
    r29 = [self job];
    r30 = [(id)r29 uncertain];
    r31 = [(id)r30 count];
    if (!r31) goto label_0x25b860;
    r32 = [self job];
    r33 = [(id)r32 reading];
    if ((r33 & 1)) goto label_0x25b868;
    r34 = [DAIInsDialogAction actionWithTitle:@"已在抖音核对后解除结果保护" style:2 handler:&local_0x20];
    r35 = [(id)r5 addObject:r34];
    goto label_0x25b868;

label_0x25b868: ;
    r36 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r37 = [(id)r5 addObject:r36];
    r38 = [DAITheme presentInsActionsDialogFromViewController:self symbolName:@"line.3.horizontal.decrease.circle" title:@"筛选与选择" message:@"批量选择只作用于当前筛选和搜索结果。特别关注含抖音及插件名单，默认保留；手动排除按账号保存。" actions:r5];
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
    r1 = [self job];
    r2 = [(id)r1 removing];
    if (!r2) goto label_0x25b980;
    r3 = [self job];
    r4 = [(id)r3 stop];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x25bb9c;
    return;
    r5 = [(id)r3 job];
    r6 = [(id)r5 users];
    r7 = [(id)r6 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r7) goto label_0x25bb84;

label_0x25b9bc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x25b9cc;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r6);
    r9 = [(id)r3 job];
    r10 = [(id)r9 selected];
    r11 = hook_or_fn_0x258580((*v8)[0]);
    r12 = [(id)r10 containsObject:r11];
    if (!r12) goto label_0x25ba60;
    r13 = [(id)r3 job];
    r14 = [(id)r13 protectedUser:(*v8)[0]];
    goto label_0x25ba64;

label_0x25ba60: ;
    if ((0 + 1) < r7) goto label_0x25b9c0;
    r15 = [(id)r6 countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r15) goto label_0x25b9bc;
    if (!(0 + 0)) goto label_0x25bb8c;
    r16 = [(id)r3 job];
    r17 = [(id)r16 reading];
    if (r17) goto label_0x25bb7c;
    r18 = [(id)r3 job];
    r19 = [(id)r18 waiting];
    if ((r19 & 1)) goto label_0x25bb8c;
    r20 = [(id)r3 job];
    r21 = [(id)r20 account];
    r22 = [(id)r3 job];
    r23 = [(id)r22 generation];
    r24 = [NSString stringWithFormat:@"将取消关注 %lu 人，排除列表中的用户保留。此操作不能一键撤销。只处理本次已读取并选中的用户。\n\n可以在抖音内切换页面；退后台、切账号会停止。遇到验证请先完成官方验证，未确认的结果不会重复提交。"];
    r25 = hook_or_fn_0x192fe4(r3, @"取消选中用户的关注？", r24, @"确认取消关注");

label_0x25bb7c: ;
    goto label_0x25bb88;

label_0x25bb84: ;

label_0x25bb88: ;
    if ((*stack_chk_guard) != v8) goto label_0x25bb9c;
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

// [0x25bd98..0x25bde0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
