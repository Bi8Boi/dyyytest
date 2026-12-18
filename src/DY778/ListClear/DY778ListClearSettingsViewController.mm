// ============================================================================
//  DY778ListClearSettingsViewController.mm
//  Subsystem : DY778 / ListClear
//  Hierarchy : DY778ListClearSettingsViewController : DY778RadarTableController
//  Layout    : Binary Class @ 0x884800 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 9 methods, 10 helper/hook funcs
//  Pref Keys : DY778.ListClear, DY778.ListClear.Receipt
//  Class Refs: AWENetworkService, AWEProfileBaseHeaderSegmentCell, AWERLSegmentItemView, AWERLSegmentView, DAITheme, DY778FollowJob, DY778ListClearJob, DY778ListClearReceipt (+13 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x26bfe0..0x26c01c] // Refs: DY778ListClearJob
DYVal hook_or_fn_0x26bfe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [DY778ListClearJob shared];
    r2 = [(id)r1 collectionState];
    return r2;
}

// [0x26c01c..0x26c38c] // Refs: AWENetworkService, AWEProfileBaseHeaderSegmentCell, AWERLSegmentItemView, AWERLSegmentView
DYVal hook_or_fn_0x26c01c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x26c378;
    r2 = [DY778ListClearJob shared];
    if (g_data_0x88e5e0) goto label_0x26c0a4;
    r3 = hook_or_fn_0x2718f0(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:modelClass:completion:", "@", "@@#@");
    if (!r3) goto label_0x26c0a4;
    r4 = DY_SDK_CALL(object_getClass, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:modelClass:completion:", "@", "@@#@");
    r5 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:modelClass:completion:", @"getWithURLString:params:modelClass:completion:", "@", "@@#@");
    r6 = hook_or_fn_0x190c48(r4, r5, &hook_or_fn_0x271e98, 0x88e5e0);

label_0x26c0a4: ;
    if (g_data_0x88e5e8) goto label_0x26c0f4;
    r7 = hook_or_fn_0x2718f0(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), @"postWithURLString:params:modelClass:completion:", "@", "@@#@");
    if (!r7) goto label_0x26c0f4;
    r8 = DY_SDK_CALL(object_getClass, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), @"postWithURLString:params:modelClass:completion:", "@", "@@#@");
    r9 = DY_SDK_CALL(NSSelectorFromString, @"postWithURLString:params:modelClass:completion:", @"postWithURLString:params:modelClass:completion:", "@", "@@#@");
    r10 = hook_or_fn_0x190c48(r8, r9, &hook_or_fn_0x271eb0, 0x88e5e8);

label_0x26c0f4: ;
    if ((g_data_0x88be60 & 1)) goto label_0x26c13c;
    r11 = DY_SDK_CALL(NSSelectorFromString, @"getWithURLString:params:modelClass:completion:");
    r12 = hook_or_fn_0x26c3a4(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r11, &hook_or_fn_0x26c38c, 0x88e5b8);
    g_data_0x88be60 = r12;

label_0x26c13c: ;
    if ((g_data_0x88be5f & 1)) goto label_0x26c174;
    r13 = DY_SDK_CALL(NSSelectorFromString, @"postWithURLString:params:modelClass:completion:");
    r14 = hook_or_fn_0x26c3a4(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r13, &hook_or_fn_0x26c478, 0x88e5c0);
    g_data_0x88be5f = r14;

label_0x26c174: ;
    if ((g_data_0x88be61 & 1)) goto label_0x26c204;
    r15 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithConfig:");
    r16 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), r15);
    if (!r16) goto label_0x26c204;
    r17 = DY_SDK_CALL(method_getTypeEncoding, r16, r15);
    r18 = [NSMethodSignature signatureWithObjCTypes:r17];
    r19 = [(id)r18 numberOfArguments];
    if (r19 != 3) goto label_0x26c200;
    r20 = [(id)r18 methodReturnType];
    if ((*r20) != 0x76) goto label_0x26c200;
    r21 = [(id)r18 getArgumentTypeAtIndex:2];
    if ((*r21) != 64) goto label_0x26c200;
    r22 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), r15, &hook_or_fn_0x26c490, 0x88e5c8);
    g_data_0x88be61 = r22;

label_0x26c204: ;
    if ((g_data_0x88be62 & 1)) goto label_0x26c2a0;
    r23 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"AWERLSegmentItemView"), @selector(setTitle:forState:));
    if (!r23) goto label_0x26c2a0;
    r24 = DY_SDK_CALL(method_getTypeEncoding, r23, @selector(setTitle:forState:));
    r25 = [NSMethodSignature signatureWithObjCTypes:r24];
    r26 = [(id)r25 numberOfArguments];
    if (r26 != 4) goto label_0x26c29c;
    r27 = [(id)r25 methodReturnType];
    if ((*r27) != 0x76) goto label_0x26c29c;
    r28 = [(id)r25 getArgumentTypeAtIndex:2];
    if ((*r28) != 64) goto label_0x26c29c;
    r29 = [(id)r25 getArgumentTypeAtIndex:3];
    if ((*r29) != 0x51) goto label_0x26c29c;
    r30 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"AWERLSegmentItemView"), @selector(setTitle:forState:), &hook_or_fn_0x26c4c8, 0x88e5d0);
    g_data_0x88be62 = r30;

label_0x26c2a0: ;
    if ((g_data_0x88be63 & 1)) goto label_0x26c31c;
    r31 = DY_SDK_CALL(NSSelectorFromString, @"__reloadData");
    r32 = DY_SDK_CALL(class_getInstanceMethod, DY_SDK_CALL(NSClassFromString, @"AWERLSegmentView"), r31);
    if (!r32) goto label_0x26c31c;
    r33 = DY_SDK_CALL(method_getTypeEncoding, r32, r31);
    r34 = [NSMethodSignature signatureWithObjCTypes:r33];
    r35 = [(id)r34 numberOfArguments];
    if (r35 != 2) goto label_0x26c318;
    r36 = [(id)r34 methodReturnType];
    if ((*r36) != 0x76) goto label_0x26c318;
    r37 = hook_or_fn_0x190c48(DY_SDK_CALL(NSClassFromString, @"AWERLSegmentView"), r31, &hook_or_fn_0x26c508, 0x88e5d8);
    g_data_0x88be63 = r37;

label_0x26c31c: ;
    r38 = hook_or_fn_0x19213c(@"列表清理 · 主页长按", g_data_0x88be61);
    r39 = hook_or_fn_0x19213c(@"列表清理 · 另一主页布局", g_data_0x88be62);
    r40 = hook_or_fn_0x19213c(@"列表清理 · 主标签刷新", g_data_0x88be63);
    r41 = hook_or_fn_0x19213c(@"列表清理 · 喜欢与收藏回执", g_data_0x88be60);
    return hook_or_fn_0x19213c(@"列表清理 · 推荐回执", g_data_0x88be5f);
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, __global_block_0x26cf88);

label_0x26c200: ;
label_0x26c29c: ;
label_0x26c318: ;
label_0x26c378: ;
    return (DYVal)DYVal();
}

// [0x26c38c..0x26c3a4]
DYVal hook_or_fn_0x26c38c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x26c6bc(g_data_0x88e5b8, arg0, arg1, arg2);
}

// [0x26c3a4..0x26c478] // Refs: NSMethodSignature
DYVal hook_or_fn_0x26c3a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DY_SDK_CALL(class_getClassMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x26c468;
    r2 = DY_SDK_CALL(method_getTypeEncoding, r1, arg1, arg2, arg3);
    r3 = [NSMethodSignature signatureWithObjCTypes:r2];
    r4 = [(id)r3 numberOfArguments];
    if (r4 != 6) goto label_0x26c45c;
    r5 = [(id)r3 methodReturnType];
    if ((*r5) != 64) goto label_0x26c45c;
    r6 = [(id)r3 getArgumentTypeAtIndex:2];
    if ((*r6) != 64) goto label_0x26c45c;
    r7 = [(id)r3 getArgumentTypeAtIndex:3];
    if ((*r7) != 64) goto label_0x26c45c;
    r8 = [(id)r3 getArgumentTypeAtIndex:4];
    if ((*r8) != 35) goto label_0x26c45c;
    r9 = [(id)r3 getArgumentTypeAtIndex:5];
    if ((*r9) != 64) goto label_0x26c45c;
    r10 = DY_SDK_CALL(object_getClass, arg0, arg1, 5, arg3);
    r11 = hook_or_fn_0x190c48(r10, arg1, arg2, arg3);
    goto label_0x26c460;

label_0x26c45c: ;
    goto label_0x26c46c;

label_0x26c468: ;

label_0x26c46c: ;
    return 0;

label_0x26c460: ;
    return (DYVal)DYVal();
}

// [0x26c478..0x26c490]
DYVal hook_or_fn_0x26c478(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x26c6bc(g_data_0x88e5c0, arg0, arg1, arg2);
}

// [0x26c490..0x26c4c8]
DYVal hook_or_fn_0x26c490(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x88e5c8)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x26c5d4(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x26c4c8..0x26c508]
DYVal hook_or_fn_0x26c4c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    return (g_data_0x88e5d0)(arg0, arg1, arg2, arg3);
    r1 = hook_or_fn_0x26c5d4(arg0, arg1, arg2, arg3);
    return arg0;
}

// [0x26c508..0x26c5d4] // Refs: NSArray
DYVal hook_or_fn_0x26c508(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    return (g_data_0x88e5d8)(arg0, arg1, v30, arg3);
    r1 = hook_or_fn_0x190d78(arg0, @"itemViews", v30, arg3);
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x26c5b8;
    r4 = [(id)r1 count];
    if (r4 hi 64) goto label_0x26c5b8;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x26c5b4;

label_0x26c578: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x26c588;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r7 = hook_or_fn_0x269500((*v8)[0], @"AWERLSegmentItemView");
    if (!r7) goto label_0x26c5a0;
    r8 = hook_or_fn_0x26c5d4((*v8)[0], @"AWERLSegmentItemView");
    if ((0 + 1) < r5) goto label_0x26c57c;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r9) goto label_0x26c578;
    if ((*stack_chk_guard) != (*v8)) goto label_0x26c5d0;
    return arg0;

label_0x26c5d0: ;

label_0x26c57c: ;
label_0x26c588: ;
label_0x26c5a0: ;
label_0x26c5b4: ;
label_0x26c5b8: ;
    return (DYVal)DYVal();
}

// [0x26c5d4..0x26c6bc] // Refs: DY778ListClearJob, UILongPressGestureRecognizer, UIView
DYVal hook_or_fn_0x26c5d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = [UIView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x26c6b0;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x5cbc78, arg2, arg3);
    if (r3) goto label_0x26c6b0;
    r4 = [DY778ListClearJob shared];
    r5 = [[UILongPressGestureRecognizer alloc] initWithTarget:r4 action:@selector(longPress:)];
    r6 = [(id)r5 setMinimumPressDuration:r4];
    r7 = [(id)r5 setAllowableMovement:r4];
    r8 = [(id)r5 setCancelsTouchesInView:0];
    r9 = [DY778ListClearJob shared];
    r10 = [(id)r5 setDelegate:r9];
    r11 = [(id)r5 setDelaysTouchesBegan:0];
    r12 = [(id)r5 setDelaysTouchesEnded:0];
    r13 = [(id)arg0 addGestureRecognizer:r5];
    r14 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x5cbc78, r5, 1);

label_0x26c6b0: ;
    return arg0;
}

// [0x26c6bc..0x26cb14] // Keys: DY778.ListClear, DY778.ListClear.Receipt | Refs: DY778ListClearReceipt, NSDictionary, NSError, NSString
DYVal hook_or_fn_0x26c6bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33;
    DYVal r34, r35, r36, r37, r38, r39, r40, r41, tmp18;
    DYVal local_0x40;
    DYVal v2, v4, v6;
    r1 = [NSThread currentThread];
    r2 = [(id)r1 threadDictionary];
    r3 = [(id)r2 objectForKeyedSubscript:@"DY778.ListClear.Receipt"];
    r4 = [DY778ListClearReceipt class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"DY778.ListClear.Receipt", arg3);
    if (!(r5 & 1)) goto label_0x26c7a4;
    r6 = [(id)r3 intercepted];
    if ((r6 & 1)) goto label_0x26c7d8;
    r7 = [(id)r3 setIntercepted:1];
    if (!v6) goto label_0x26c7c8;
    r8 = [NSString class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, arg3, r8, 1, arg3);
    if ((r9 & 1)) goto label_0x26c7e4;
    r10 = [NSURL class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, arg3, r10, 1, arg3);
    if (!(r11 & 1)) goto label_0x26c7e0;
    r12 = [(id)arg3 absoluteString];
    goto label_0x26c7e8;
    r13 = (arg0)(arg1, arg2, arg3, v4);
    goto label_0x26caf4;

label_0x26c7c8: ;
    r14 = [(id)r3 setFailureReason:@"取消回调不可用，尚未提交"];

label_0x26c7d8: ;
    goto label_0x26caf4;

label_0x26c7e0: ;

label_0x26c7e8: ;
    if (!0) goto label_0x26c820;
    r15 = [NSURLComponents componentsWithString:0];
    r16 = [(id)r15 percentEncodedPath];
    goto label_0x26c824;

label_0x26c820: ;
    r17 = [(id)r3 kind];
    tmp18 = ((r17 == 0) ? @"postWithURLString:params:modelClass:completion:" : @"getWithURLString:params:modelClass:completion:");
    r19 = DY_SDK_CALL(NSSelectorFromString, tmp18);
    r20 = [0 UTF8String];
    r21 = [(id)r3 kind];
    if (r21 hi 2) goto label_0x26c8c8;
    if (!r20) goto label_0x26c8c8;
    r22 = DY_SDK_CALL(strlen, r20);
    r23 = DY_SDK_CALL(strlen, 0x744f50[@"getWithURLString:params:modelClass:completion:"]);
    if (r22 != (r23 + 1)) goto label_0x26c8ac;

label_0x26c8ac: ;
    if ((r22 - ((r20 + r22) == 47)) != v2) goto label_0x26c8d0;
    r24 = DY_SDK_CALL(memcmp, r20, 0x744f50[@"getWithURLString:params:modelClass:completion:"]);
    goto label_0x26c8d4;

label_0x26c8c8: ;
    goto label_0x26c8d8;

label_0x26c8d0: ;

label_0x26c8d4: ;

label_0x26c8d8: ;
    if (!0) goto label_0x26c910;
    r25 = [(id)r3 kind];
    r26 = [@[@"AWEFamiliarRecommendBatchDeleteResponseModel", @"AWEFavoriteCancelMultiFavoriteResponseModel", @"AWEUserLikesCancelMultiLikeResponseModel"] objectAtIndexedSubscript:r25];
    goto label_0x26c914;

label_0x26c910: ;
    r27 = [(id)r3 kind];
    r28 = [NSDictionary class];
    r29 = DY_SDK_CALL(objc_opt_isKindOfClass, v4, r28);
    if (!(r29 & 1)) goto label_0x26c978;
    r30 = [(id)v4 objectForKeyedSubscript:((r27 == 0) ? @"item_id_list" : @"aweme_ids")];
    r31 = hook_or_fn_0x26cb14(r30, 1, ((r27 == 0) ? @"item_id_list" : @"aweme_ids"));
    goto label_0x26c97c;

label_0x26c978: ;

label_0x26c97c: ;
    if ((arg2 == r19) != 1) goto label_0x26c9bc;
    if (!0) goto label_0x26c9bc;
    r32 = [(id)r3 expectedIDs];
    r33 = [0 isEqualToSet:r32];
    r34 = [(id)v6 copy];
    if (!r33) goto label_0x26ca8c;
    r35 = [(id)r3 current];
    if (!r35) goto label_0x26ca8c;
    r36 = [(id)r3 current];
    return (r36[0x10])(r36, r32);
    if (!(r36 & 1)) goto label_0x26ca8c;
    r37 = [(id)r3 setSubmitted:1];
    r38 = (r36)(arg1, arg3, v4);
    r39 = [(id)r3 setTask:r38];
    goto label_0x26cad4;

label_0x26ca8c: ;
    r40 = [(id)r3 setFailureReason:@"请求核对未通过，尚未提交本批"];
    r41 = [NSError errorWithDomain:@"DY778.ListClear" code:1 userInfo:0];
    return (&local_0x40[0x10])(&local_0x40, 0, r41, 1);
    return 0;

label_0x26c7a4: ;
label_0x26c7e4: ;
label_0x26c824: ;
label_0x26c914: ;
label_0x26c9bc: ;
label_0x26cad4: ;
label_0x26caf4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778ListClearSettingsViewController

@implementation DY778ListClearSettingsViewController

// [0x26bb24..0x26bb68]
- (void)viewDidLoad {
    DYVal r1, r2, r3;
    r1 = [self setTitle:@"列表批量清理"];
    r2 = [super viewDidLoad];
    r3 = [self refresh];
    return;
}

// [0x26bb68..0x26bb94]
- (void)refresh {
    DYVal r1;
    r1 = [super refresh];
    return;
}

// [0x26bb94..0x26bb98]
- (NSInteger)numberOfSectionsInTableView:(id)numberOfSectionsInTableView {
    return 3;
}

// [0x26bb98..0x26bbb4]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    return ((numberOfRowsInSection == 0) ? 2 : ((numberOfRowsInSection == 1) ? 3 : (0 + 1)));
}

// [0x26bbb4..0x26bbf4]
- (id)tableView:(id)tableView titleForHeaderInSection:(NSInteger)titleForHeaderInSection {
    DYVal tmp1;
    tmp1 = ((titleForHeaderInSection == 0) ? @"清理设置" : ((titleForHeaderInSection == 1) ? @"作品清理" : @"关注管理"));
    return tmp1;
}

// [0x26bbf4..0x26bbf8]
- (id)tableView:(id)tableView titleForFooterInSection:(NSInteger)titleForFooterInSection {
    return 0;
}

// [0x26bbf8..0x26bdbc]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    r1 = [cellForRowAtIndexPath section];
    if (r1) goto label_0x26bc88;
    r2 = [cellForRowAtIndexPath row];
    if (r2 != 1) goto label_0x26bc88;
    r3 = [DY778ListClearJob shared];
    r4 = [(id)r3 active];
    if ((r4 & 1)) goto label_0x26bc54;
    r5 = hook_or_fn_0x25c320(r4, tableView, cellForRowAtIndexPath);
    r6 = hook_or_fn_0x316ab8(@"当前清理任务", ((r5 != 0) ? @"运行中" : @"空闲"), @"list.bullet.rectangle", 1);
    goto label_0x26bda4;
    r7 = [cellForRowAtIndexPath section];
    if (!r7) goto label_0x26bca8;
    r8 = [cellForRowAtIndexPath section];
    if (r8 != 2) goto label_0x26bd30;
    goto label_0x26bd50;

label_0x26bca8: ;
    r9 = hook_or_fn_0x316648(@"启用列表批量清理", 0, @"hand.tap", 0);
    r10 = [(id)r9 setSelectionStyle:0];
    r11 = hook_or_fn_0x190cc4(@"listClear.enabled", 0, 0, 0);
    r12 = [DAITheme amberSwitchOn:r11 target:@"清理关注用户" action:@selector(toggle:)];
    r13 = hook_or_fn_0x316cd0(r12, @"清理关注用户", @"列表批量清理", @"支持在此页或长按本人主页“推荐/收藏/喜欢”发起清理。取消操作不可一键撤销；关注清理默认保护特别关注与互关好友，切号或退后台自动停止。");
    r14 = [(id)r9 setAccessoryView:r13];
    goto label_0x26bda8;
    r15 = [cellForRowAtIndexPath row];
    r16 = [@[@"清理推荐", @"清理收藏作品", @"清理喜欢"] objectAtIndexedSubscript:r15];
    r17 = [cellForRowAtIndexPath section];
    if (r17 != 2) goto label_0x26bd68;
    goto label_0x26bd88;
    r18 = [cellForRowAtIndexPath row];
    r19 = [@[@"arrowshape.turn.up.right", @"bookmark", @"heart"] objectAtIndexedSubscript:r18];
    r20 = hook_or_fn_0x316648(r16, 0, r19, 1);

label_0x26bda4: ;

label_0x26bda8: ;
    return r20;

label_0x26bc54: ;
label_0x26bc88: ;
label_0x26bd30: ;
label_0x26bd50: ;
label_0x26bd68: ;
label_0x26bd88: ;
    return (id)DYVal();
}

// [0x26bdbc..0x26bf64]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v0;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [didSelectRowAtIndexPath section];
    if (r2 != 2) goto label_0x26be08;

label_0x26bde4: ;
    r3 = hook_or_fn_0x25c304();
    r4 = hook_or_fn_0x1912a8(self, r3);

label_0x26bdfc: ;
    return;
    r5 = [didSelectRowAtIndexPath section];
    if (r5 != 1) goto label_0x26be6c;
    r6 = [DY778ListClearJob shared];
    r7 = [(id)r6 active];
    if (!r7) goto label_0x26beac;
    r8 = [didSelectRowAtIndexPath row];
    if (r8 != 1) goto label_0x26bee8;
    r9 = [DY778ListClearJob shared];
    r10 = [(id)r9 kind];
    if (r10 == 1) goto label_0x26beb0;
    goto label_0x26beec;
    r11 = [didSelectRowAtIndexPath section];
    if (r11) goto label_0x26bdfc;
    r12 = [didSelectRowAtIndexPath row];
    if (r12 != 1) goto label_0x26bdfc;
    r13 = [DY778ListClearJob shared];
    r14 = [(id)r13 active];
    if (!r14) goto label_0x26bf4c;
    goto label_0x26bef0;

label_0x26beb0: ;
    r15 = hook_or_fn_0x271a28();
    if (!r15) goto label_0x26bf08;
    r16 = [didSelectRowAtIndexPath row];
    if (r16 != 1) goto label_0x26bf18;
    r17 = [DY778ListFolderViewController new];
    r18 = hook_or_fn_0x1912a8(self, r17);
    goto label_0x26bf44;

label_0x26beec: ;

label_0x26bef0: ;
    r19 = [(id)v0 shared];
    r20 = [(id)r19 showTaskFrom:self];
    goto label_0x26bdf8;

label_0x26bf08: ;
    r21 = hook_or_fn_0x192488(@"当前账号资料未就绪，请先回到主页刷新");
    goto label_0x26bdf8;

label_0x26bf18: ;
    r22 = [DY778ListClearJob shared];
    r23 = [didSelectRowAtIndexPath row];
    r24 = [(id)r22 chooseKind:r23 user:r19 owner:self merged:0 settings:1 folder:0];
    goto label_0x26bdf8;

label_0x26bf4c: ;
    r25 = hook_or_fn_0x25c320();
    if (r25) goto label_0x26bde4;
    r26 = hook_or_fn_0x192488(@"当前没有进行中的清理任务");
    goto label_0x26bdfc;

label_0x26bdf8: ;
label_0x26be08: ;
label_0x26be6c: ;
label_0x26beac: ;
label_0x26bee8: ;
label_0x26bf44: ;
    return;
}

// [0x26bf64..0x26bfe0]
- (void)toggle:(id)toggle {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [toggle isOn];
    r2 = [NSNumber numberWithBool:r1];
    r3 = hook_or_fn_0x191c70(@"listClear.enabled", r2, r1);
    r4 = [toggle isOn];
    if (!(r4 & 1)) goto label_0x26bfbc;
    return;

label_0x26bfbc: ;
    r5 = [DY778FollowJob shared];
    r6 = [(id)r5 stop];
    return;
}

@end
