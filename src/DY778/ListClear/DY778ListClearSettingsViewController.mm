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
    r1 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(shared));
    r2 = DYMsg(r1, @selector(collectionState));
    return r2;
}

// [0x26c01c..0x26c38c] // Refs: AWENetworkService, AWEProfileBaseHeaderSegmentCell, AWERLSegmentItemView, AWERLSegmentView
DYVal hook_or_fn_0x26c01c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r1 & 1)) goto label_0x26c378;
    r2 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(shared));
    if (g_data_0x88e5e0) goto label_0x26c0a4;
    r3 = hook_or_fn_0x2718f0(DYCallSDK(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:modelClass:completion:", "@", "@@#@");
    if (!r3) goto label_0x26c0a4;
    r4 = DYCallSDK(object_getClass, DYCallSDK(NSClassFromString, @"AWENetworkService"), @"getWithURLString:params:modelClass:completion:", "@", "@@#@");
    r5 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:modelClass:completion:", @"getWithURLString:params:modelClass:completion:", "@", "@@#@");
    r6 = hook_or_fn_0x190c48(r4, r5, &hook_or_fn_0x271e98, 0x88e5e0);

label_0x26c0a4: ;
    if (g_data_0x88e5e8) goto label_0x26c0f4;
    r7 = hook_or_fn_0x2718f0(DYCallSDK(NSClassFromString, @"AWENetworkService"), @"postWithURLString:params:modelClass:completion:", "@", "@@#@");
    if (!r7) goto label_0x26c0f4;
    r8 = DYCallSDK(object_getClass, DYCallSDK(NSClassFromString, @"AWENetworkService"), @"postWithURLString:params:modelClass:completion:", "@", "@@#@");
    r9 = DYCallSDK(NSSelectorFromString, @"postWithURLString:params:modelClass:completion:", @"postWithURLString:params:modelClass:completion:", "@", "@@#@");
    r10 = hook_or_fn_0x190c48(r8, r9, &hook_or_fn_0x271eb0, 0x88e5e8);

label_0x26c0f4: ;
    if ((g_data_0x88be60 & 1)) goto label_0x26c13c;
    r11 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:modelClass:completion:");
    r12 = hook_or_fn_0x26c3a4(DYCallSDK(NSClassFromString, @"AWENetworkService"), r11, &hook_or_fn_0x26c38c, 0x88e5b8);
    g_data_0x88be60 = r12;

label_0x26c13c: ;
    if ((g_data_0x88be5f & 1)) goto label_0x26c174;
    r13 = DYCallSDK(NSSelectorFromString, @"postWithURLString:params:modelClass:completion:");
    r14 = hook_or_fn_0x26c3a4(DYCallSDK(NSClassFromString, @"AWENetworkService"), r13, &hook_or_fn_0x26c478, 0x88e5c0);
    g_data_0x88be5f = r14;

label_0x26c174: ;
    if ((g_data_0x88be61 & 1)) goto label_0x26c204;
    r15 = DYCallSDK(NSSelectorFromString, @"refreshWithConfig:");
    r16 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), r15);
    if (!r16) goto label_0x26c204;
    r17 = DYCallSDK(method_getTypeEncoding, r16, r15);
    r18 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r17);
    r19 = DYMsg(r18, @selector(numberOfArguments));
    if (r19 != 3) goto label_0x26c200;
    r20 = DYMsg(r18, @selector(methodReturnType));
    if ((*DYVal(r20)) != 0x76) goto label_0x26c200;
    r21 = DYMsg(r18, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r21)) != 64) goto label_0x26c200;
    r22 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"AWEProfileBaseHeaderSegmentCell"), r15, &hook_or_fn_0x26c490, 0x88e5c8);
    g_data_0x88be61 = r22;

label_0x26c204: ;
    if ((g_data_0x88be62 & 1)) goto label_0x26c2a0;
    r23 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWERLSegmentItemView"), @selector(setTitle:forState:));
    if (!r23) goto label_0x26c2a0;
    r24 = DYCallSDK(method_getTypeEncoding, r23, @selector(setTitle:forState:));
    r25 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r24);
    r26 = DYMsg(r25, @selector(numberOfArguments));
    if (r26 != 4) goto label_0x26c29c;
    r27 = DYMsg(r25, @selector(methodReturnType));
    if ((*DYVal(r27)) != 0x76) goto label_0x26c29c;
    r28 = DYMsg(r25, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r28)) != 64) goto label_0x26c29c;
    r29 = DYMsg(r25, @selector(getArgumentTypeAtIndex:), 3);
    if ((*DYVal(r29)) != 0x51) goto label_0x26c29c;
    r30 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"AWERLSegmentItemView"), @selector(setTitle:forState:), &hook_or_fn_0x26c4c8, 0x88e5d0);
    g_data_0x88be62 = r30;

label_0x26c2a0: ;
    if ((g_data_0x88be63 & 1)) goto label_0x26c31c;
    r31 = DYCallSDK(NSSelectorFromString, @"__reloadData");
    r32 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWERLSegmentView"), r31);
    if (!r32) goto label_0x26c31c;
    r33 = DYCallSDK(method_getTypeEncoding, r32, r31);
    r34 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r33);
    r35 = DYMsg(r34, @selector(numberOfArguments));
    if (r35 != 2) goto label_0x26c318;
    r36 = DYMsg(r34, @selector(methodReturnType));
    if ((*DYVal(r36)) != 0x76) goto label_0x26c318;
    r37 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"AWERLSegmentView"), r31, &hook_or_fn_0x26c508, 0x88e5d8);
    g_data_0x88be63 = r37;

label_0x26c31c: ;
    r38 = hook_or_fn_0x19213c(@"列表清理 · 主页长按", g_data_0x88be61);
    r39 = hook_or_fn_0x19213c(@"列表清理 · 另一主页布局", g_data_0x88be62);
    r40 = hook_or_fn_0x19213c(@"列表清理 · 主标签刷新", g_data_0x88be63);
    r41 = hook_or_fn_0x19213c(@"列表清理 · 喜欢与收藏回执", g_data_0x88be60);
    return hook_or_fn_0x19213c(@"列表清理 · 推荐回执", g_data_0x88be5f);
    return DYCallSDK(dispatch_async, dispatch_main_q, __global_block_0x26cf88);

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
    r1 = DYCallSDK(class_getClassMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x26c468;
    r2 = DYCallSDK(method_getTypeEncoding, r1, arg1, arg2, arg3);
    r3 = DYMsg(objc_getClass("NSMethodSignature"), @selector(signatureWithObjCTypes:), r2);
    r4 = DYMsg(r3, @selector(numberOfArguments));
    if (r4 != 6) goto label_0x26c45c;
    r5 = DYMsg(r3, @selector(methodReturnType));
    if ((*DYVal(r5)) != 64) goto label_0x26c45c;
    r6 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), 2);
    if ((*DYVal(r6)) != 64) goto label_0x26c45c;
    r7 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), 3);
    if ((*DYVal(r7)) != 64) goto label_0x26c45c;
    r8 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), 4);
    if ((*DYVal(r8)) != 35) goto label_0x26c45c;
    r9 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), 5);
    if ((*DYVal(r9)) != 64) goto label_0x26c45c;
    r10 = DYCallSDK(object_getClass, arg0, arg1, 5, arg3);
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
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, v30, arg3);
    if (!(r3 & 1)) goto label_0x26c5b8;
    r4 = DYMsg(r1, @selector(count));
    if (r4 > 64) goto label_0x26c5b8;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x26c5b4;

label_0x26c578: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x26c588;
    r6 = DYCallSDK(objc_enumerationMutation, r1);
    r7 = hook_or_fn_0x269500((*DYVal(v8))[0], @"AWERLSegmentItemView");
    if (!r7) goto label_0x26c5a0;
    r8 = hook_or_fn_0x26c5d4((*DYVal(v8))[0], @"AWERLSegmentItemView");
    if ((0 + 1) < r5) goto label_0x26c57c;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x26c578;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x26c5d0;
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
    r1 = DYMsg(objc_getClass("UIView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x26c6b0;
    r3 = DYCallSDK(objc_getAssociatedObject, arg0, 0x5cbc78, arg2, arg3);
    if (r3) goto label_0x26c6b0;
    r4 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(shared));
    r5 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r4, @selector(longPress:));
    r6 = DYMsg(r5, @selector(setMinimumPressDuration:), r4);
    r7 = DYMsg(r5, @selector(setAllowableMovement:), r4);
    r8 = DYMsg(r5, @selector(setCancelsTouchesInView:), 0);
    r9 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(shared));
    r10 = DYMsg(r5, @selector(setDelegate:), r9);
    r11 = DYMsg(r5, @selector(setDelaysTouchesBegan:), 0);
    r12 = DYMsg(r5, @selector(setDelaysTouchesEnded:), 0);
    r13 = DYMsg(arg0, @selector(addGestureRecognizer:), r5);
    r14 = DYCallSDK(objc_setAssociatedObject, arg0, 0x5cbc78, r5, 1);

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
    r1 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r2 = DYMsg(r1, @selector(threadDictionary));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"DY778.ListClear.Receipt");
    r4 = DYMsg(objc_getClass("DY778ListClearReceipt"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"DY778.ListClear.Receipt", arg3);
    if (!(r5 & 1)) goto label_0x26c7a4;
    r6 = DYMsg(r3, @selector(intercepted));
    if ((r6 & 1)) goto label_0x26c7d8;
    r7 = DYMsg(r3, @selector(setIntercepted:), 1);
    if (!v6) goto label_0x26c7c8;
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, arg3, r8, 1, arg3);
    if ((r9 & 1)) goto label_0x26c7e4;
    r10 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, arg3, r10, 1, arg3);
    if (!(r11 & 1)) goto label_0x26c7e0;
    r12 = DYMsg(arg3, @selector(absoluteString));
    goto label_0x26c7e8;
    r13 = (arg0)(arg1, arg2, arg3, v4);
    goto label_0x26caf4;

label_0x26c7c8: ;
    r14 = DYMsg(r3, @selector(setFailureReason:), @"取消回调不可用，尚未提交");

label_0x26c7d8: ;
    goto label_0x26caf4;

label_0x26c7e0: ;

label_0x26c7e8: ;
    if (!0) goto label_0x26c820;
    r15 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), 0);
    r16 = DYMsg(r15, @selector(percentEncodedPath));
    goto label_0x26c824;

label_0x26c820: ;
    r17 = DYMsg(r3, @selector(kind));
    tmp18 = ((r17 == 0) ? DYVal(@"postWithURLString) : DYVal(params:modelClass:completion:" : @"getWithURLString:params:modelClass:completion:"));
    r19 = DYCallSDK(NSSelectorFromString, tmp18);
    r20 = DYMsg(0, @selector(UTF8String));
    r21 = DYMsg(r3, @selector(kind));
    if (r21 > 2) goto label_0x26c8c8;
    if (!r20) goto label_0x26c8c8;
    r22 = DYCallSDK(strlen, r20);
    r23 = DYCallSDK(strlen, DYVal(0x744f50)[@"getWithURLString:params:modelClass:completion:"]);
    if (r22 != (r23 + 1)) goto label_0x26c8ac;

label_0x26c8ac: ;
    if ((r22 - ((r20 + r22) == 47)) != v2) goto label_0x26c8d0;
    r24 = DYCallSDK(memcmp, r20, DYVal(0x744f50)[@"getWithURLString:params:modelClass:completion:"]);
    goto label_0x26c8d4;

label_0x26c8c8: ;
    goto label_0x26c8d8;

label_0x26c8d0: ;

label_0x26c8d4: ;

label_0x26c8d8: ;
    if (!0) goto label_0x26c910;
    r25 = DYMsg(r3, @selector(kind));
    r26 = DYMsg(@[@"AWEFamiliarRecommendBatchDeleteResponseModel", @"AWEFavoriteCancelMultiFavoriteResponseModel", @"AWEUserLikesCancelMultiLikeResponseModel"], @selector(objectAtIndexedSubscript:), r25);
    goto label_0x26c914;

label_0x26c910: ;
    r27 = DYMsg(r3, @selector(kind));
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, v4, r28);
    if (!(r29 & 1)) goto label_0x26c978;
    r30 = DYMsg(v4, @selector(objectForKeyedSubscript:), ((r27 == 0) ? DYVal(@"item_id_list" ) : DYVal(@"aweme_ids")));
    r31 = hook_or_fn_0x26cb14(r30, 1, ((r27 == 0) ? DYVal(@"item_id_list" ) : DYVal(@"aweme_ids")));
    goto label_0x26c97c;

label_0x26c978: ;

label_0x26c97c: ;
    if ((arg2 == r19) != 1) goto label_0x26c9bc;
    if (!0) goto label_0x26c9bc;
    r32 = DYMsg(r3, @selector(expectedIDs));
    r33 = DYMsg(0, @selector(isEqualToSet:), r32);
    r34 = DYMsg(v6, @selector(copy));
    if (!r33) goto label_0x26ca8c;
    r35 = DYMsg(r3, @selector(current));
    if (!r35) goto label_0x26ca8c;
    r36 = DYMsg(r3, @selector(current));
    return (r36[0x10])(r36, r32);
    if (!(r36 & 1)) goto label_0x26ca8c;
    r37 = DYMsg(r3, @selector(setSubmitted:), 1);
    r38 = (r36)(arg1, arg3, v4);
    r39 = DYMsg(r3, @selector(setTask:), r38);
    goto label_0x26cad4;

label_0x26ca8c: ;
    r40 = DYMsg(r3, @selector(setFailureReason:), @"请求核对未通过，尚未提交本批");
    r41 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778.ListClear", 1, 0);
    return (DYVal(&local_0x40[0x10]))(&local_0x40, 0, r41, 1);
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
    r1 = DYMsg(self, @selector(setTitle:), @"列表批量清理");
    r2 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778ListClearSettingsViewController")), @selector(viewDidLoad));
    r3 = DYMsg(self, @selector(refresh));
    return;
}

// [0x26bb68..0x26bb94]
- (void)refresh {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778ListClearSettingsViewController")), @selector(refresh));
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
    tmp1 = ((titleForHeaderInSection == 0) ? @"清理设置" : ((titleForHeaderInSection == 1) ? DYVal(@"作品清理" ) : DYVal(@"关注管理")));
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
    r1 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r1) goto label_0x26bc88;
    r2 = DYMsg(cellForRowAtIndexPath, @selector(row));
    if (r2 != 1) goto label_0x26bc88;
    r3 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(shared));
    r4 = DYMsg(r3, @selector(active));
    if ((r4 & 1)) goto label_0x26bc54;
    r5 = hook_or_fn_0x25c320(r4, tableView, cellForRowAtIndexPath);
    r6 = hook_or_fn_0x316ab8(@"当前清理任务", ((r5 != 0) ? DYVal(@"运行中" ) : DYVal(@"空闲")), @"list.bullet.rectangle", 1);
    goto label_0x26bda4;
    r7 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (!r7) goto label_0x26bca8;
    r8 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r8 != 2) goto label_0x26bd30;
    goto label_0x26bd50;

label_0x26bca8: ;
    r9 = hook_or_fn_0x316648(@"启用列表批量清理", 0, @"hand.tap", 0);
    r10 = DYMsg(r9, @selector(setSelectionStyle:), 0);
    r11 = hook_or_fn_0x190cc4(@"listClear.enabled", 0, 0, 0);
    r12 = DYMsg(objc_getClass("DAITheme"), @selector(amberSwitchOn:target:action:), r11, @"清理关注用户", @selector(toggle:));
    r13 = hook_or_fn_0x316cd0(r12, @"清理关注用户", @"列表批量清理", @"支持在此页或长按本人主页“推荐/收藏/喜欢”发起清理。取消操作不可一键撤销；关注清理默认保护特别关注与互关好友，切号或退后台自动停止。");
    r14 = DYMsg(r9, @selector(setAccessoryView:), r13);
    goto label_0x26bda8;
    r15 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r16 = DYMsg(@[@"清理推荐", @"清理收藏作品", @"清理喜欢"], @selector(objectAtIndexedSubscript:), r15);
    r17 = DYMsg(cellForRowAtIndexPath, @selector(section));
    if (r17 != 2) goto label_0x26bd68;
    goto label_0x26bd88;
    r18 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r19 = DYMsg(@[@"arrowshape.turn.up.right", @"bookmark", @"heart"], @selector(objectAtIndexedSubscript:), r18);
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
    r1 = DYMsg(tableView, @selector(deselectRowAtIndexPath:animated:), didSelectRowAtIndexPath, 1);
    r2 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r2 != 2) goto label_0x26be08;

label_0x26bde4: ;
    r3 = hook_or_fn_0x25c304();
    r4 = hook_or_fn_0x1912a8(self, r3);

label_0x26bdfc: ;
    return;
    r5 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r5 != 1) goto label_0x26be6c;
    r6 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(shared));
    r7 = DYMsg(r6, @selector(active));
    if (!r7) goto label_0x26beac;
    r8 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r8 != 1) goto label_0x26bee8;
    r9 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(shared));
    r10 = DYMsg(r9, @selector(kind));
    if (r10 == 1) goto label_0x26beb0;
    goto label_0x26beec;
    r11 = DYMsg(didSelectRowAtIndexPath, @selector(section));
    if (r11) goto label_0x26bdfc;
    r12 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r12 != 1) goto label_0x26bdfc;
    r13 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(shared));
    r14 = DYMsg(r13, @selector(active));
    if (!r14) goto label_0x26bf4c;
    goto label_0x26bef0;

label_0x26beb0: ;
    r15 = hook_or_fn_0x271a28();
    if (!r15) goto label_0x26bf08;
    r16 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    if (r16 != 1) goto label_0x26bf18;
    r17 = DYMsg(objc_getClass("DY778ListFolderViewController"), @selector(new));
    r18 = hook_or_fn_0x1912a8(self, r17);
    goto label_0x26bf44;

label_0x26beec: ;

label_0x26bef0: ;
    r19 = DYMsg(v0, @selector(shared));
    r20 = DYMsg(r19, @selector(showTaskFrom:), self);
    goto label_0x26bdf8;

label_0x26bf08: ;
    r21 = hook_or_fn_0x192488(@"当前账号资料未就绪，请先回到主页刷新");
    goto label_0x26bdf8;

label_0x26bf18: ;
    r22 = DYMsg(objc_getClass("DY778ListClearJob"), @selector(shared));
    r23 = DYMsg(didSelectRowAtIndexPath, @selector(row));
    r24 = DYMsg(r22, @selector(chooseKind:user:owner:merged:settings:folder:), r23, r19, self, 0, 1, 0);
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
    r1 = DYMsg(toggle, @selector(isOn));
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r1);
    r3 = hook_or_fn_0x191c70(@"listClear.enabled", r2, r1);
    r4 = DYMsg(toggle, @selector(isOn));
    if (!(r4 & 1)) goto label_0x26bfbc;
    return;

label_0x26bfbc: ;
    r5 = DYMsg(objc_getClass("DY778FollowJob"), @selector(shared));
    r6 = DYMsg(r5, @selector(stop));
    return;
}

@end
