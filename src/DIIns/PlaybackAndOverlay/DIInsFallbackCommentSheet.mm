// ============================================================================
//  DIInsFallbackCommentSheet.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsFallbackCommentSheet : UIView <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate>
//  Layout    : Binary Class @ 0x887de8 | Instance Size: 112 bytes
//  Members   : 13 ivars, 16 properties, 38 methods, 15 helper/hook funcs
//  Class Refs: AWECommentModuleService, NSArray, NSAttributedString, NSCharacterSet, NSDictionary, NSMutableArray, NSNotificationCenter, NSNumber (+11 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3f3804..0x3f3828]
DYVal hook_or_fn_0x3f3804(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] new];
    g_data_0x88fa28 = r1;
    return g_data_0x88fa28;
}

// [0x3f5004..0x3f5050]
DYVal hook_or_fn_0x3f5004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x45c7f0(arg0, arg1, arg2, arg3);
    if (r1 == 1) goto label_0x3f5030;
    if (r1 != 2) goto label_0x3f5038;
    goto label_0x3f5040;

label_0x3f5030: ;
    goto label_0x3f5040;
    r2 = hook_or_fn_0x457224(arg0);
    return r2;

label_0x3f5038: ;
label_0x3f5040: ;
    return (DYVal)DYVal();
}

// [0x3f5050..0x3f50a0] // Refs: UIColor
DYVal hook_or_fn_0x3f5050(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0, v4, v5;
    if (!(arg0 & 1)) goto label_0x3f508c;
    r1 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v5];
    goto label_0x3f5098;

label_0x3f508c: ;
    r2 = [(id)v0 whiteColor];

label_0x3f5098: ;
    return v0;
}

// [0x3f50a0..0x3f50fc] // Refs: UIColor
DYVal hook_or_fn_0x3f50a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v2, v3, v4, v5;
    if (!(arg0 & 1)) goto label_0x3f50cc;
    goto label_0x3f50e4;

label_0x3f50cc: ;

label_0x3f50e4: ;
    r1 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    return r1;
}

// [0x3f50fc..0x3f5154] // Refs: UIColor
DYVal hook_or_fn_0x3f50fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v2, v3, v4, v5;
    if (!(arg0 & 1)) goto label_0x3f5124;
    goto label_0x3f5140;

label_0x3f5124: ;

label_0x3f5140: ;
    r1 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    return r1;
}

// [0x3f5154..0x3f5210] // Refs: NSString
DYVal hook_or_fn_0x3f5154(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v2, v8;
    if (arg0 < 1) goto label_0x3f5190;
    if (arg0 < 0x5f5e100) goto label_0x3f519c;
    goto label_0x3f51f8;

label_0x3f5190: ;
    return @"";
    if (v8 < 0x271) goto label_0x3f51d0;
    goto label_0x3f51f8;
    if (@"" < 0x3e8) goto label_0x3f51f0;
    goto label_0x3f51f8;

label_0x3f51f0: ;

label_0x3f51f8: ;
    r1 = [(id)v8 stringWithFormat:v2];
    return r1;

label_0x3f519c: ;
label_0x3f51d0: ;
    return (DYVal)DYVal();
}

// [0x3f5210..0x3f5268]
DYVal hook_or_fn_0x3f5210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x28);
}

// [0x3f5268..0x3f5628] // Refs: NSArray, NSDictionary, NSNumber
DYVal hook_or_fn_0x3f5268(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x30, local_0x70, local_0x98, local_0xc0;
    DYVal stack_chk_guard, v8, v9;
    if (!*(arg0 + 0x28)) goto label_0x3f5610;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3f52a8;
    goto label_0x3f5314;

label_0x3f52a8: ;
    r3 = [(id)*(arg0 + 0x28) commentDC];
    r4 = hook_or_fn_0x3eb5f4(r3, @"dataSource");
    if (!r4) goto label_0x3f52e0;
    goto label_0x3f530c;

label_0x3f52e0: ;
    r5 = [(id)*(arg0 + 0x28) commentDC];
    r6 = hook_or_fn_0x3eb5f4(r5, @"dataList");

label_0x3f5314: ;
    r7 = [(id)*(arg0 + 0x28) comments];
    r8 = [(id)r7 removeAllObjects];
    r9 = [NSArray class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r9);
    if (!(r10 & 1)) goto label_0x3f5580;
    r11 = [(id)r6 countByEnumeratingWithState:&local_0x30 objects:&local_0xc0 count:16];
    if (!r11) goto label_0x3f557c;

label_0x3f5358: ;

label_0x3f535c: ;
    if ((*v8) == v9) goto label_0x3f536c;
    r12 = DY_SDK_CALL(objc_enumerationMutation);

label_0x3f536c: ;
    r13 = hook_or_fn_0x3eac5c(v8[0], @"content");
    r14 = [(id)r13 length];
    if (r14) goto label_0x3f53b4;
    r15 = hook_or_fn_0x3eac5c(v8[0], @"text");

label_0x3f53b4: ;
    r16 = hook_or_fn_0x3eb5f4(v8[0], @"author");
    if (!r16) goto label_0x3f53e0;
    goto label_0x3f53f8;

label_0x3f53e0: ;
    r17 = hook_or_fn_0x3eb5f4(v8[0], @"user");
    r18 = hook_or_fn_0x3eac5c(r17, @"nickname");
    r19 = [(id)r18 length];
    if (r19) goto label_0x3f5424;
    r20 = [(id)r15 length];
    if (!r20) goto label_0x3f554c;
    r21 = [(id)*(arg0 + 0x28) comments];
    r22 = hook_or_fn_0x3eb59c(v8[0], @"diggCount");
    r23 = [NSNumber numberWithLongLong:r22];
    r24 = hook_or_fn_0x3eb59c(v8[0], @"createTime", r22);
    r25 = hook_or_fn_0x3f0fc0(r24, @"createTime", r22);
    r26 = hook_or_fn_0x3eb5f4(r17, @"avatarThumb", r22);
    r27 = hook_or_fn_0x3ecdc8(r26, @"avatarThumb", r22);
    r28 = [NSDictionary dictionaryWithObjects:&local_0x98 forKeys:&local_0x70 count:5];
    r29 = [(id)r21 addObject:r28];
    if ((0 + 1) < r11) goto label_0x3f535c;
    r30 = [(0 + 1) countByEnumeratingWithState:&local_0x30 objects:&local_0xc0 count:16];
    if (r30) goto label_0x3f5358;

label_0x3f5580: ;
    r31 = [(id)*(arg0 + 0x28) comments];
    r32 = [(id)r31 count];
    r33 = [(id)*(arg0 + 0x28) emptyLbl];
    r34 = [(id)r33 setHidden:(r32 != 0)];
    r35 = [(id)*(arg0 + 0x28) comments];
    r36 = [(id)r35 count];
    if (r36) goto label_0x3f55f4;
    r37 = [(id)*(arg0 + 0x28) emptyLbl];
    r38 = [(id)r37 setText:@"还没有评论，快来抢沙发"];

label_0x3f55f4: ;
    r39 = [(id)*(arg0 + 0x28) tableView];
    r40 = [(id)r39 reloadData];
    if ((*stack_chk_guard) != v8) goto label_0x3f5624;
    return *(arg0 + 0x28);

label_0x3f5624: ;

label_0x3f530c: ;
label_0x3f53f8: ;
label_0x3f5424: ;
label_0x3f554c: ;
label_0x3f557c: ;
label_0x3f5610: ;
    return (DYVal)DYVal();
}

// [0x3f5628..0x3f5644]
DYVal hook_or_fn_0x3f5628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [arg0[0x20] setNeedsLayout];
    return [arg0[0x20] layoutIfNeeded];
}

// [0x3f5644..0x3f5674]
DYVal hook_or_fn_0x3f5644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] sheetView];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

// [0x3f5674..0x3f56c8]
DYVal hook_or_fn_0x3f5674(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:0.0];
    r3 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r4 = [arg0[0x20] sheetView];
    r5 = [(id)r4 setTransform:&local_0x0];
    return r4;
}

// [0x3f56c8..0x3f56cc]
DYVal hook_or_fn_0x3f56c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

// [0x3f56cc..0x3f5718]
DYVal hook_or_fn_0x3f56cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] dimView];
    r2 = [(id)r1 setAlpha:1];
    r3 = [arg0[0x20] sheetView];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r3;
}

// [0x3f5718..0x3f5774] // Refs: UIColor
DYVal hook_or_fn_0x3f5718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v2, v3, v4, v5;
    if (!(arg0 & 1)) goto label_0x3f5744;
    goto label_0x3f575c;

label_0x3f5744: ;

label_0x3f575c: ;
    r1 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    return r1;
}

// [0x3f5774..0x3f57d0] // Refs: UIColor
DYVal hook_or_fn_0x3f5774(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, v2, v3, v4, v5;
    if (!(arg0 & 1)) goto label_0x3f57a0;
    goto label_0x3f57b8;

label_0x3f57a0: ;

label_0x3f57b8: ;
    r1 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    return r1;
}

#pragma mark - @implementation DIInsFallbackCommentSheet

@implementation DIInsFallbackCommentSheet

// [0x3f3828..0x3f3e3c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94;
    DYVal local_0x48, local_0x50;
    DYVal stack_chk_guard, v0, v2, v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3f3e04;
    r2 = [NSMutableArray array];
    r1->_comments = r2;
    r3 = hook_or_fn_0x3f5004(r1, @selector(initWithFrame:), frame);
    r4 = hook_or_fn_0x3f5050(r3, @selector(initWithFrame:), frame);
    r5 = hook_or_fn_0x3f50fc(r3, @selector(initWithFrame:), frame);
    r6 = hook_or_fn_0x3f50a0(r3, @selector(initWithFrame:), frame);
    r7 = hook_or_fn_0x3f5718(r3, @selector(initWithFrame:), frame);
    r8 = [(id)r1 bounds];
    r9 = [[UIView alloc] initWithFrame:CGRectMake(frame, d1, d2, d3)];
    r1->_dimView = r9;
    r10 = [UIColor colorWithWhite:frame alpha:v3];
    r11 = [r1->_dimView setBackgroundColor:r10];
    r12 = [r1->_dimView setAlpha:0.0];
    r13 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(dismissSelf)];
    r14 = [r1->_dimView addGestureRecognizer:r13];
    r15 = [(id)r1 addSubview:r1->_dimView];
    r16 = [UIView new];
    r1->_sheetView = r16;
    r17 = [r1->_sheetView setBackgroundColor:r4];
    r18 = [r1->_sheetView layer];
    r19 = [(id)r18 setCornerRadius:28];
    r20 = [r1->_sheetView layer];
    r21 = [(id)r20 setCornerCurve:(*kCACornerCurveContinuous)];
    r22 = [r1->_sheetView layer];
    r23 = [(id)r22 setMaskedCorners:3];
    r24 = [r1->_sheetView setClipsToBounds:1];
    r25 = [(id)r1 addSubview:r1->_sheetView];
    r26 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 10, 36, 4)];
    r27 = [(id)r26 setTag:901];
    r28 = [(id)r26 layer];
    r29 = [(id)r28 setCornerRadius:2];
    if (!r3) goto label_0x3f3a2c;
    goto label_0x3f3a44;

label_0x3f3a2c: ;

label_0x3f3a44: ;
    r30 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r31 = [(id)r26 setBackgroundColor:r30];
    r32 = [r1->_sheetView addSubview:r26];
    r33 = [UILabel new];
    r1->_titleLbl = r33;
    r34 = [UIFont systemFontOfSize:r26 weight:v3];
    r35 = [r1->_titleLbl setFont:r34];
    r36 = [r1->_titleLbl setTextColor:r5];
    r37 = [r1->_titleLbl setTextAlignment:1];
    r38 = [r1->_titleLbl setText:@"评论"];
    r39 = [r1->_sheetView addSubview:r1->_titleLbl];
    r40 = [UIView new];
    r41 = [(id)r40 setTag:902];
    r42 = [(id)r40 setBackgroundColor:r7];
    r43 = [r1->_sheetView addSubview:r40];
    r44 = [[UITableView alloc] initWithFrame:0 style:v3];
    r1->_tableView = r44;
    r45 = [r1->_tableView setBackgroundColor:r4];
    r46 = [r1->_tableView setSeparatorStyle:0];
    r47 = [r1->_tableView setDataSource:r1];
    r48 = [r1->_tableView setDelegate:r1];
    r49 = [r1->_tableView setKeyboardDismissMode:1];
    r50 = [r1->_sheetView addSubview:r1->_tableView];
    r51 = [UILabel new];
    r1->_emptyLbl = r51;
    r52 = [UIFont systemFontOfSize:r1->_tableView weight:v3];
    r53 = [r1->_emptyLbl setFont:r52];
    r54 = [r1->_emptyLbl setTextColor:r6];
    r55 = [r1->_emptyLbl setTextAlignment:1];
    r56 = [r1->_emptyLbl setText:@"正在加载评论…"];
    r57 = [r1->_sheetView addSubview:r1->_emptyLbl];
    r58 = [UIView new];
    r1->_inputBar = r58;
    r59 = [r1->_inputBar setBackgroundColor:r4];
    r60 = [r1->_sheetView addSubview:r1->_inputBar];
    r61 = [UIView new];
    r62 = [(id)r61 setTag:903];
    r63 = [(id)r61 setBackgroundColor:r7];
    r64 = [r1->_inputBar addSubview:r61];
    r65 = [UITextField new];
    r1->_inputField = r65;
    r66 = hook_or_fn_0x3f5774(r3, r61);
    r67 = [r1->_inputField setBackgroundColor:r66];
    r68 = [r1->_inputField setTextColor:r5];
    r69 = [UIFont systemFontOfSize:14];
    r70 = [r1->_inputField setFont:r69];
    r71 = [r1->_inputField layer];
    r72 = [(id)r71 setCornerRadius:18];
    r73 = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, 14, 1)];
    r74 = [r1->_inputField setLeftView:r73];
    r75 = [r1->_inputField setLeftViewMode:3];
    r76 = [NSDictionary dictionaryWithObjects:&local_0x50 forKeys:&local_0x48 count:1];
    r77 = [[NSAttributedString alloc] initWithString:@"添加评论…" attributes:r76];
    r78 = [r1->_inputField setAttributedPlaceholder:r77];
    r79 = [r1->_inputField setReturnKeyType:7];
    r80 = [r1->_inputField setDelegate:r1];
    r81 = [r1->_inputBar addSubview:r1->_inputField];
    r82 = [UIButton buttonWithType:1];
    r1->_sendBtn = r82;
    r83 = [r1->_sendBtn setTitle:@"发送" forState:0];
    r84 = [UIFont systemFontOfSize:@"发送" weight:0];
    r85 = [r1->_sendBtn titleLabel];
    r86 = [(id)r85 setFont:r84];
    r87 = [UIColor colorWithRed:r84 green:0 blue:1 alpha:v5];
    r88 = [r1->_sendBtn setTitleColor:r87 forState:0];
    r89 = [r1->_sendBtn addTarget:r1 action:@selector(handleSend) forControlEvents:64];
    r90 = [r1->_inputBar addSubview:r1->_sendBtn];
    r91 = [[UIPanGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleSheetPan:)];
    r92 = [r1->_sheetView addGestureRecognizer:r91];
    r93 = NSNotificationCenter.defaultCenter;
    r94 = [(id)r93 addObserver:r1 selector:@selector(handleKeyboard:) name:(*UIKeyboardWillChangeFrameNotification) object:0];

label_0x3f3e04: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3f3e38;
    return r1;

label_0x3f3e38: ;
    return (id)DYVal();
}

// [0x3f3e3c..0x3f3e7c]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x3f3e7c..0x3f413c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal v2;
    double d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [super layoutSubviews];
    if ((self->_isDismissing & 1)) goto label_0x3f4134;
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self safeAreaInsets];
    r7 = [self bounds];
    r8 = [self dimView];
    r9 = [(id)r8 setFrame:CGRectMake(18, d1, d2, d3)];
    r10 = [self sheetView];
    r11 = [(id)r10 setBounds:v2];
    r12 = [self sheetView];
    r13 = [(id)r12 setCenter:v2];
    r14 = [self sheetView];
    r15 = [(id)r14 viewWithTag:901];
    r16 = [(id)r15 setFrame:CGRectMake((d8 + -36), 10, d2, 4)];
    r17 = [self titleLbl];
    r18 = [(id)r17 setFrame:CGRectMake(16, 20, d2, 24)];
    r19 = [self sheetView];
    r20 = [(id)r19 viewWithTag:902];
    r21 = [(id)r20 setFrame:CGRectMake(0.0, 50, d2, 0.5)];
    r22 = [self keyboardH];
    r23 = [self keyboardH];
    r24 = [self inputBar];
    r25 = [(id)r24 setFrame:CGRectMake(0.0, (d14 + 54), d2, 0.5)];
    r26 = [self inputBar];
    r27 = [(id)r26 viewWithTag:903];
    r28 = [(id)r27 setFrame:CGRectMake(0.0, 0.0, d2, 0.5)];
    r29 = [self inputField];
    r30 = [(id)r29 setFrame:CGRectMake(14, 9, d2, 0.5)];
    r31 = [self sendBtn];
    r32 = [(id)r31 setFrame:CGRectMake(-64, 9, 52, 0.5)];
    r33 = [self tableView];
    r34 = [(id)r33 setFrame:CGRectMake(0.0, 50.5, 52, 0.5)];
    r35 = [self emptyLbl];
    r36 = [(id)r35 setFrame:CGRectMake(24, 98.5, 52, 24)];

label_0x3f4134: ;
    return;
}

// [0x3f413c..0x3f41dc]
- (void)animateIn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = [self layoutIfNeeded];
    r2 = [self sheetView];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3);
    r5 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r2);
    r6 = [self sheetView];
    r7 = [(id)r6 setTransform:&local_0x30];
    r8 = [UIView animateWithDuration:0x20000 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;
}

// [0x3f41dc..0x3f428c]
- (void)dismissSelf {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6;
    if ((self->_isDismissing & 1)) goto label_0x3f4288;
    self->_isDismissing = 1;
    r1 = [self endEditing:1];
    r2 = [self sheetView];
    r3 = [(id)r2 bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, 1);
    r5 = [UIView animateWithDuration:0x10004 delay:&local_0x30 options:&local_0x8 animations:v5 completion:v6];

label_0x3f4288: ;
    return;
}

// [0x3f428c..0x3f43a0]
- (void)handleSheetPan:(id)handleSheetPan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x30, local_0x8;
    DYVal v30, v5, v6, v7;
    double d8 = 0.0, d9 = 0.0;
    r1 = [self sheetView];
    r2 = [handleSheetPan translationInView:r1];
    r3 = [self sheetView];
    r4 = [handleSheetPan velocityInView:r3];
    r5 = [handleSheetPan state];
    if (r5 != 2) goto label_0x3f4318;
    r6 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r5, v30, r3);
    r7 = [self sheetView];
    r8 = [(id)r7 setTransform:&local_0x30];
    goto label_0x3f4394;
    r9 = [handleSheetPan state];
    if (r9 == 3) goto label_0x3f4330;
    r10 = [handleSheetPan state];
    if (r10 != 4) goto label_0x3f4394;

label_0x3f4330: ;
    if (d8 > 110) goto label_0x3f438c;
    if (d9 > 650) goto label_0x3f438c;
    r11 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    goto label_0x3f4394;

label_0x3f438c: ;
    r12 = [(id)r7 dismissSelf];
    return;

label_0x3f4318: ;
label_0x3f4394: ;
    return;
}

// [0x3f43a0..0x3f4430]
- (void)handleKeyboard:(id)handleKeyboard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v3, v30;
    r1 = [handleKeyboard userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:(*UIKeyboardFrameEndUserInfoKey)];
    r3 = [(id)r2 CGRectValue];
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, v30, (*UIKeyboardFrameEndUserInfoKey));
    r6 = DY_SDK_CALL(CGRectGetMinY, r5, v30, (*UIKeyboardFrameEndUserInfoKey));
    r7 = [self setKeyboardH:(*UIKeyboardFrameEndUserInfoKey)];
    r8 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x3f4430..0x3f47d0]
- (void)loadComments {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53;
    DYVal local_0x10, local_0x38;
    DYVal v2, v30, w1;
    r1 = [self item];
    r2 = [(id)r1 commentCount];
    r3 = hook_or_fn_0x3f5154(r2, v30);
    r4 = [(id)r3 length];
    if (!r4) goto label_0x3f449c;
    r5 = [NSString stringWithFormat:@"%@ 条评论"];
    goto label_0x3f44a4;

label_0x3f449c: ;

label_0x3f44a4: ;
    r6 = [self titleLbl];
    r7 = [(id)r6 setText:@"评论"];
    if (!r4) goto label_0x3f44c4;

label_0x3f44c4: ;
    r8 = [self item];
    r9 = [(id)r8 itemID];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x3f45a0;
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentModuleService")) goto label_0x3f45a0;
    r11 = [[DY_SDK_CALL(NSClassFromString, @"AWECommentModuleService") alloc] init];
    r12 = DY_SDK_CALL(NSSelectorFromString, @"commentManagerClass");
    if (!r11) goto label_0x3f459c;
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, r11, r12);
    if (!(r13 & 1)) goto label_0x3f459c;
    r14 = objc_msgSend(r11, r12, v2);
    if (!r14) goto label_0x3f459c;
    r15 = DY_SDK_CALL(NSSelectorFromString, @"initWithAwemeID:", r12);
    r16 = DY_SDK_CALL(NSSelectorFromString, @"initWithAwemeModel:", r12);
    r17 = DY_SDK_CALL(objc_opt_respondsToSelector, [(id)r14 alloc], r15);
    if (!(r17 & 1)) goto label_0x3f45c8;
    r18 = [self item];
    r19 = [(id)r18 itemID];
    r20 = objc_msgSend([(id)r14 alloc], r15, r19);
    goto label_0x3f4638;

label_0x3f45a0: ;
    r21 = [self emptyLbl];
    r22 = [(id)r21 setText:@"暂无评论"];

label_0x3f45b8: ;
    return;

label_0x3f45c8: ;
    r23 = [(id)r21 item];
    r24 = [(id)r23 rawAwemeModel];
    if (!r24) goto label_0x3f4644;
    r25 = DY_SDK_CALL(objc_opt_respondsToSelector, [(id)r14 alloc], r16);
    if (!(r25 & 1)) goto label_0x3f4648;
    r26 = [(id)r21 item];
    r27 = [(id)r26 rawAwemeModel];
    r28 = objc_msgSend([(id)r14 alloc], r16, r27);
    goto label_0x3f4658;
    r29 = [[(id)r14 alloc] init];
    if (!r29) goto label_0x3f45a0;
    r30 = [(id)r21 setCommentDC:r29];
    r31 = DY_SDK_CALL(NSSelectorFromString, @"setAwemeID:", r16, r29);
    r32 = DY_SDK_CALL(objc_opt_respondsToSelector, r29, r31, r29);
    if (!(r32 & 1)) goto label_0x3f46b0;
    r33 = DY_SDK_CALL(NSSelectorFromString, @"setAwemeID:", r31, r29);
    r34 = [(id)r21 item];
    r35 = [(id)r34 itemID];
    r36 = objc_msgSend(r29, r33, r35);
    r37 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithCompletion:", r33, r35);
    r38 = DY_SDK_CALL(objc_opt_respondsToSelector, r29, r37, r35);
    if ((r38 & 1)) goto label_0x3f46cc;
    r39 = DY_SDK_CALL(NSSelectorFromString, @"fetchCommentListWithCompletion:", r37, r35);
    r40 = DY_SDK_CALL(objc_opt_respondsToSelector, r29, r39, r35);
    if (!(r40 & 1)) goto label_0x3f472c;
    *&local_0x38 = /* weak */ r21;
    r41 = objc_msgSend(r29, r39, &local_0x10);
    goto label_0x3f4744;

label_0x3f472c: ;
    r42 = [(id)r21 emptyLbl];
    r43 = [(id)r42 setText:@"暂无评论"];

label_0x3f4744: ;
    goto label_0x3f45b8;
    if (w1 != 1) goto label_0x3f4784;
    r44 = DY_SDK_CALL(objc_begin_catch, r29);
    r45 = [(id)r42 emptyLbl];
    r46 = [(id)r45 setText:@"暂无评论"];
    r47 = DY_SDK_CALL(objc_end_catch, r44, @"暂无评论");
    goto label_0x3f471c;
    r48 = DY_SDK_CALL(objc_end_catch, r47, @"暂无评论");
    goto label_0x3f47cc;
    goto label_0x3f47b8;
    goto label_0x3f47b8;
    if (w1 != 1) goto label_0x3f47cc;
    r49 = DY_SDK_CALL(objc_begin_catch, &local_0x38, @"暂无评论");
    r50 = DY_SDK_CALL(objc_end_catch, r49, @"暂无评论");
    goto label_0x3f46b0;
    goto label_0x3f47b8;
    goto label_0x3f47b8;
    goto label_0x3f47b8;
    if (w1 != 1) goto label_0x3f47cc;
    r51 = DY_SDK_CALL(objc_begin_catch, r50, @"暂无评论");
    r52 = DY_SDK_CALL(objc_end_catch, r51, @"暂无评论");
    goto label_0x3f45a0;
    r53 = __Unwind_Resume(r50, @"暂无评论");

label_0x3f459c: ;
label_0x3f4638: ;
label_0x3f4644: ;
label_0x3f4648: ;
label_0x3f4658: ;
label_0x3f46b0: ;
label_0x3f46cc: ;
label_0x3f471c: ;
label_0x3f4784: ;
label_0x3f47b8: ;
label_0x3f47cc: ;
    return;
}

// [0x3f47d0..0x3f4aa0]
- (void)handleSend {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x28, local_0x50;
    DYVal stack_chk_guard, w1;
    r1 = [self inputField];
    r2 = [(id)r1 text];
    r3 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r4 = [(id)r2 stringByTrimmingCharactersInSet:r3];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x3f4a6c;
    r6 = [self inputField];
    r7 = [(id)r6 setText:@""];
    r8 = [self endEditing:1];
    r9 = [self commentDC];
    if (!r9) goto label_0x3f4948;
    r10 = DY_SDK_CALL(NSSelectorFromString, @"commentWithContent:replyId:replySubCommentID:replySubCommentAuthorName:extraInfo:sticker:imageList:isFromPaste:lastCopyCommentID:completion:", 1);
    r11 = DY_SDK_CALL(NSSelectorFromString, @"publishCommentWithContent:completion:", 1);
    r12 = [self commentDC];
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, r12, r11, 1);
    if (!(r13 & 1)) goto label_0x3f48e8;
    r14 = [self commentDC];
    r15 = objc_msgSend(r14, r11, r4);
    goto label_0x3f4944;

label_0x3f48e8: ;
    r16 = [self commentDC];
    r17 = DY_SDK_CALL(objc_opt_respondsToSelector, r16, r14);
    if (!(r17 & 1)) goto label_0x3f4948;
    r18 = [self commentDC];
    r19 = objc_msgSend(r18, r14, r4);

label_0x3f4944: ;

label_0x3f4948: ;
    r20 = hook_or_fn_0x3ea99c();
    r21 = hook_or_fn_0x3eac5c(r20, @"nickname");
    r22 = [(id)r21 length];
    if (r22) goto label_0x3f497c;

label_0x3f497c: ;
    r23 = [self comments];
    r24 = [NSDictionary dictionaryWithObjects:&local_0x50 forKeys:&local_0x28 count:5];
    r25 = [(id)r23 insertObject:r24 atIndex:0];
    r26 = [self item];
    r27 = [(id)r26 commentCount];
    r28 = [(id)r26 setCommentCount:(r27 + 1)];
    r29 = [self emptyLbl];
    r30 = [(id)r29 setHidden:1];
    r31 = [self tableView];
    r32 = [(id)r31 reloadData];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x3f4a80;
    return;

label_0x3f4a80: ;
    goto label_0x3f4a88;

label_0x3f4a88: ;
    if (w1 != 1) goto label_0x3f4a9c;
    r33 = DY_SDK_CALL(objc_begin_catch);
    r34 = DY_SDK_CALL(objc_end_catch, r33);
    goto label_0x3f4948;

label_0x3f4a9c: ;
    r35 = __Unwind_Resume();

label_0x3f4a6c: ;
    return;
}

// [0x3f4aa0..0x3f4ab8]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = [self handleSend];
    return 1;
}

// [0x3f4ab8..0x3f4ae4]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = [self comments];
    r2 = [(id)r1 count];
    return r2;
}

// [0x3f4ae4..0x3f4d34]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v3, v30;
    r1 = [tableView dequeueReusableCellWithIdentifier:@"cm"];
    r2 = hook_or_fn_0x3f5004(self, v30, @"cm", cellForRowAtIndexPath);
    if (r1) goto label_0x3f4b48;
    r3 = [[UITableViewCell alloc] initWithStyle:3 reuseIdentifier:@"cm"];
    r4 = [(id)r3 setSelectionStyle:0];

label_0x3f4b48: ;
    r5 = hook_or_fn_0x3f5050(r2);
    r6 = [(id)r3 setBackgroundColor:r5];
    r7 = [self comments];
    r8 = [cellForRowAtIndexPath row];
    r9 = [(id)r7 objectAtIndexedSubscript:r8];
    r10 = [UIFont systemFontOfSize:r8 weight:v3];
    r11 = [(id)r3 textLabel];
    r12 = [(id)r11 setFont:r10];
    r13 = hook_or_fn_0x3f50a0(r2, r10);
    r14 = [(id)r3 textLabel];
    r15 = [(id)r14 setTextColor:r13];
    r16 = [(id)r9 objectForKeyedSubscript:@"nick"];
    r17 = [(id)r9 objectForKeyedSubscript:@"time"];
    r18 = [NSString stringWithFormat:@"%@  ·  %@"];
    r19 = [(id)r3 textLabel];
    r20 = [(id)r19 setText:r18];
    r21 = [UIFont systemFontOfSize:r18 weight:v3];
    r22 = [(id)r3 detailTextLabel];
    r23 = [(id)r22 setFont:r21];
    r24 = hook_or_fn_0x3f50fc(r2, r21);
    r25 = [(id)r3 detailTextLabel];
    r26 = [(id)r25 setTextColor:r24];
    r27 = [(id)r3 detailTextLabel];
    r28 = [(id)r27 setNumberOfLines:0];
    r29 = [(id)r9 objectForKeyedSubscript:@"text"];
    r30 = [(id)r3 detailTextLabel];
    r31 = [(id)r30 setText:r29];
    return r3;
}

// [0x3f4d34..0x3f4d40]
- (id)item {
    return self->_item;
}

// [0x3f4d40..0x3f4d6c]
- (void)setItem:(id)item {
    self->_item = item;
    return;
}

// [0x3f4d6c..0x3f4d78]
- (id)dimView {
    return self->_dimView;
}

// [0x3f4d78..0x3f4da4]
- (void)setDimView:(id)dimView {
    self->_dimView = dimView;
    return;
}

// [0x3f4da4..0x3f4db0]
- (id)sheetView {
    return self->_sheetView;
}

// [0x3f4db0..0x3f4ddc]
- (void)setSheetView:(id)sheetView {
    self->_sheetView = sheetView;
    return;
}

// [0x3f4ddc..0x3f4de8]
- (id)titleLbl {
    return self->_titleLbl;
}

// [0x3f4de8..0x3f4e14]
- (void)setTitleLbl:(id)titleLbl {
    self->_titleLbl = titleLbl;
    return;
}

// [0x3f4e14..0x3f4e20]
- (id)tableView {
    return self->_tableView;
}

// [0x3f4e20..0x3f4e4c]
- (void)setTableView:(id)tableView {
    self->_tableView = tableView;
    return;
}

// [0x3f4e4c..0x3f4e58]
- (id)emptyLbl {
    return self->_emptyLbl;
}

// [0x3f4e58..0x3f4e84]
- (void)setEmptyLbl:(id)emptyLbl {
    self->_emptyLbl = emptyLbl;
    return;
}

// [0x3f4e84..0x3f4e90]
- (id)inputBar {
    return self->_inputBar;
}

// [0x3f4e90..0x3f4ebc]
- (void)setInputBar:(id)inputBar {
    self->_inputBar = inputBar;
    return;
}

// [0x3f4ebc..0x3f4ec8]
- (id)inputField {
    return self->_inputField;
}

// [0x3f4ec8..0x3f4ef4]
- (void)setInputField:(id)inputField {
    self->_inputField = inputField;
    return;
}

// [0x3f4ef4..0x3f4f00]
- (id)sendBtn {
    return self->_sendBtn;
}

// [0x3f4f00..0x3f4f2c]
- (void)setSendBtn:(id)sendBtn {
    self->_sendBtn = sendBtn;
    return;
}

// [0x3f4f2c..0x3f4f38]
- (id)comments {
    return self->_comments;
}

// [0x3f4f38..0x3f4f64]
- (void)setComments:(id)comments {
    self->_comments = comments;
    return;
}

// [0x3f4f64..0x3f4f70]
- (id)commentDC {
    return self->_commentDC;
}

// [0x3f4f70..0x3f4f9c]
- (void)setCommentDC:(id)commentDC {
    self->_commentDC = commentDC;
    return;
}

// [0x3f4f9c..0x3f4fa8]
- (double)keyboardH {
    return self->_keyboardH;
}

// [0x3f4fa8..0x3f4fb4]
- (void)setKeyboardH:(double)keyboardH {
    self->_keyboardH = keyboardH;
    return;
}

// [0x3f4fb4..0x3f5004]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x3f57d0..0x3f5848]
+ (void)presentForItem:(id)presentForItem inWindow:(id)inWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d2 = 0.0, d3 = 0.0;
    if (!presentForItem) goto label_0x3f5840;
    if (!inWindow) goto label_0x3f5840;
    r1 = inWindow.bounds;
    r2 = [[DIInsFallbackCommentSheet alloc] initWithFrame:CGRectMake(presentForItem, inWindow, d2, d3)];
    r3 = [(id)r2 setItem:presentForItem];
    r4 = [inWindow addSubview:r2];
    r5 = [inWindow bringSubviewToFront:r2];
    r6 = [(id)r2 loadComments];
    r7 = [(id)r2 animateIn];
    return;

label_0x3f5840: ;
    return;
}

@end
