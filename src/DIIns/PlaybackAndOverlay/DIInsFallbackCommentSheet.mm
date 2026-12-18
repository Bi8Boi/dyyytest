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
    r1 = DYMsg(arg0[0x20], @selector(new));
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
    r1 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
    goto label_0x3f5098;

label_0x3f508c: ;
    r2 = DYMsg(v0, @selector(whiteColor));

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
    r1 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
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
    r1 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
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
    r1 = DYMsg(v8, @selector(stringWithFormat:), v2);
    return r1;

label_0x3f519c: ;
label_0x3f51d0: ;
    return (DYVal)DYVal();
}

// [0x3f5210..0x3f5268]
DYVal hook_or_fn_0x3f5210(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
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
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3f52a8;
    goto label_0x3f5314;

label_0x3f52a8: ;
    r3 = DYMsg(*(arg0 + 0x28), @selector(commentDC));
    r4 = hook_or_fn_0x3eb5f4(r3, @"dataSource");
    if (!r4) goto label_0x3f52e0;
    goto label_0x3f530c;

label_0x3f52e0: ;
    r5 = DYMsg(*(arg0 + 0x28), @selector(commentDC));
    r6 = hook_or_fn_0x3eb5f4(r5, @"dataList");

label_0x3f5314: ;
    r7 = DYMsg(*(arg0 + 0x28), @selector(comments));
    r8 = DYMsg(r7, @selector(removeAllObjects));
    r9 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r6, r9);
    if (!(r10 & 1)) goto label_0x3f5580;
    r11 = DYMsg(r6, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xc0, 16);
    if (!r11) goto label_0x3f557c;

label_0x3f5358: ;

label_0x3f535c: ;
    if ((*DYVal(v8)) == v9) goto label_0x3f536c;
    r12 = DYCallSDK(objc_enumerationMutation);

label_0x3f536c: ;
    r13 = hook_or_fn_0x3eac5c(v8[0], @"content");
    r14 = DYMsg(r13, @selector(length));
    if (r14) goto label_0x3f53b4;
    r15 = hook_or_fn_0x3eac5c(v8[0], @"text");

label_0x3f53b4: ;
    r16 = hook_or_fn_0x3eb5f4(v8[0], @"author");
    if (!r16) goto label_0x3f53e0;
    goto label_0x3f53f8;

label_0x3f53e0: ;
    r17 = hook_or_fn_0x3eb5f4(v8[0], @"user");
    r18 = hook_or_fn_0x3eac5c(r17, @"nickname");
    r19 = DYMsg(r18, @selector(length));
    if (r19) goto label_0x3f5424;
    r20 = DYMsg(r15, @selector(length));
    if (!r20) goto label_0x3f554c;
    r21 = DYMsg(*(arg0 + 0x28), @selector(comments));
    r22 = hook_or_fn_0x3eb59c(v8[0], @"diggCount");
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r22);
    r24 = hook_or_fn_0x3eb59c(v8[0], @"createTime", r22);
    r25 = hook_or_fn_0x3f0fc0(r24, @"createTime", r22);
    r26 = hook_or_fn_0x3eb5f4(r17, @"avatarThumb", r22);
    r27 = hook_or_fn_0x3ecdc8(r26, @"avatarThumb", r22);
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x98, &local_0x70, 5);
    r29 = DYMsg(r21, @selector(addObject:), r28);
    if ((0 + 1) < r11) goto label_0x3f535c;
    r30 = DYMsg((0 + 1), @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xc0, 16);
    if (r30) goto label_0x3f5358;

label_0x3f5580: ;
    r31 = DYMsg(*(arg0 + 0x28), @selector(comments));
    r32 = DYMsg(r31, @selector(count));
    r33 = DYMsg(*(arg0 + 0x28), @selector(emptyLbl));
    r34 = DYMsg(r33, @selector(setHidden:), (r32 != 0));
    r35 = DYMsg(*(arg0 + 0x28), @selector(comments));
    r36 = DYMsg(r35, @selector(count));
    if (r36) goto label_0x3f55f4;
    r37 = DYMsg(*(arg0 + 0x28), @selector(emptyLbl));
    r38 = DYMsg(r37, @selector(setText:), @"还没有评论，快来抢沙发");

label_0x3f55f4: ;
    r39 = DYMsg(*(arg0 + 0x28), @selector(tableView));
    r40 = DYMsg(r39, @selector(reloadData));
    if (stack_chk_guard != v8) goto label_0x3f5624;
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
    r1 = DYMsg(arg0[0x20], @selector(setNeedsLayout));
    return DYMsg(arg0[0x20], @selector(layoutIfNeeded));
}

// [0x3f5644..0x3f5674]
DYVal hook_or_fn_0x3f5644(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(sheetView));
    r2 = DYMsg(r1, @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x3f5674..0x3f56c8]
DYVal hook_or_fn_0x3f5674(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 0.0);
    r3 = DYCallSDK(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r4 = DYMsg(arg0[0x20], @selector(sheetView));
    r5 = DYMsg(r4, @selector(setTransform:), &local_0x0);
    return r4;
}

// [0x3f56c8..0x3f56cc]
DYVal hook_or_fn_0x3f56c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x3f56cc..0x3f5718]
DYVal hook_or_fn_0x3f56cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(dimView));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    r3 = DYMsg(arg0[0x20], @selector(sheetView));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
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
    r1 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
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
    r1 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsFallbackCommentSheet")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3f3e04;
    r2 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_comments = r2;
    r3 = hook_or_fn_0x3f5004(r1, @selector(initWithFrame:), frame);
    r4 = hook_or_fn_0x3f5050(r3, @selector(initWithFrame:), frame);
    r5 = hook_or_fn_0x3f50fc(r3, @selector(initWithFrame:), frame);
    r6 = hook_or_fn_0x3f50a0(r3, @selector(initWithFrame:), frame);
    r7 = hook_or_fn_0x3f5718(r3, @selector(initWithFrame:), frame);
    r8 = DYMsg(r1, @selector(bounds));
    r9 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_dimView = r9;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), frame, v3);
    r11 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_dimView, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_dimView, @selector(setAlpha:), 0.0);
    r13 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(dismissSelf));
    r14 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_dimView, @selector(addGestureRecognizer:), r13);
    r15 = DYMsg(r1, @selector(addSubview:), ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_dimView);
    r16 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView = r16;
    r17 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(setBackgroundColor:), r4);
    r18 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(layer));
    r19 = DYMsg(r18, @selector(setCornerRadius:), 28);
    r20 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(layer));
    r21 = DYMsg(r20, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r22 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(layer));
    r23 = DYMsg(r22, @selector(setMaskedCorners:), 3);
    r24 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(setClipsToBounds:), 1);
    r25 = DYMsg(r1, @selector(addSubview:), ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView);
    r26 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 10, 36, 4));
    r27 = DYMsg(r26, @selector(setTag:), 901);
    r28 = DYMsg(r26, @selector(layer));
    r29 = DYMsg(r28, @selector(setCornerRadius:), 2);
    if (!r3) goto label_0x3f3a2c;
    goto label_0x3f3a44;

label_0x3f3a2c: ;

label_0x3f3a44: ;
    r30 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r31 = DYMsg(r26, @selector(setBackgroundColor:), r30);
    r32 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), r26);
    r33 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_titleLbl = r33;
    r34 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r26, v3);
    r35 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_titleLbl, @selector(setFont:), r34);
    r36 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_titleLbl, @selector(setTextColor:), r5);
    r37 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_titleLbl, @selector(setTextAlignment:), 1);
    r38 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_titleLbl, @selector(setText:), @"评论");
    r39 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_titleLbl);
    r40 = DYMsg(objc_getClass("UIView"), @selector(new));
    r41 = DYMsg(r40, @selector(setTag:), 902);
    r42 = DYMsg(r40, @selector(setBackgroundColor:), r7);
    r43 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), r40);
    r44 = DYMsg(DYMsg(objc_getClass("UITableView"), @selector(alloc)), @selector(initWithFrame:style:), 0, v3);
    ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_tableView = r44;
    r45 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_tableView, @selector(setBackgroundColor:), r4);
    r46 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_tableView, @selector(setSeparatorStyle:), 0);
    r47 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_tableView, @selector(setDataSource:), r1);
    r48 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_tableView, @selector(setDelegate:), r1);
    r49 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_tableView, @selector(setKeyboardDismissMode:), 1);
    r50 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_tableView);
    r51 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_emptyLbl = r51;
    r52 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_tableView, v3);
    r53 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_emptyLbl, @selector(setFont:), r52);
    r54 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_emptyLbl, @selector(setTextColor:), r6);
    r55 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_emptyLbl, @selector(setTextAlignment:), 1);
    r56 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_emptyLbl, @selector(setText:), @"正在加载评论…");
    r57 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_emptyLbl);
    r58 = DYMsg(objc_getClass("UIView"), @selector(new));
    ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputBar = r58;
    r59 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputBar, @selector(setBackgroundColor:), r4);
    r60 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addSubview:), ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputBar);
    r61 = DYMsg(objc_getClass("UIView"), @selector(new));
    r62 = DYMsg(r61, @selector(setTag:), 903);
    r63 = DYMsg(r61, @selector(setBackgroundColor:), r7);
    r64 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputBar, @selector(addSubview:), r61);
    r65 = DYMsg(objc_getClass("UITextField"), @selector(new));
    ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputField = r65;
    r66 = hook_or_fn_0x3f5774(r3, r61);
    r67 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setBackgroundColor:), r66);
    r68 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setTextColor:), r5);
    r69 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:), 14);
    r70 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setFont:), r69);
    r71 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputField, @selector(layer));
    r72 = DYMsg(r71, @selector(setCornerRadius:), 18);
    r73 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, 14, 1));
    r74 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setLeftView:), r73);
    r75 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setLeftViewMode:), 3);
    r76 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x50, &local_0x48, 1);
    r77 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"添加评论…", r76);
    r78 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setAttributedPlaceholder:), r77);
    r79 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setReturnKeyType:), 7);
    r80 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputField, @selector(setDelegate:), r1);
    r81 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputBar, @selector(addSubview:), ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputField);
    r82 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 1);
    ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sendBtn = r82;
    r83 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sendBtn, @selector(setTitle:forState:), @"发送", 0);
    r84 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), @"发送", 0);
    r85 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sendBtn, @selector(titleLabel));
    r86 = DYMsg(r85, @selector(setFont:), r84);
    r87 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r84, 0, 1, v5);
    r88 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sendBtn, @selector(setTitleColor:forState:), r87, 0);
    r89 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sendBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleSend), 64);
    r90 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_inputBar, @selector(addSubview:), ((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sendBtn);
    r91 = DYMsg(DYMsg(objc_getClass("UIPanGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(handleSheetPan:));
    r92 = DYMsg(((DIInsFallbackCommentSheet *)(id)DYVal(r1))->_sheetView, @selector(addGestureRecognizer:), r91);
    r93 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r94 = DYMsg(r93, @selector(addObserver:selector:name:object:), r1, @selector(handleKeyboard:), DYVal(UIKeyboardWillChangeFrameNotification), 0);

label_0x3f3e04: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x3f3e38;
    return r1;

label_0x3f3e38: ;
    return (id)DYVal();
}

// [0x3f3e3c..0x3f3e7c]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsFallbackCommentSheet")), @selector(dealloc));
    return;
}

// [0x3f3e7c..0x3f413c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal v2;
    double d1 = 0.0, d14 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsFallbackCommentSheet")), @selector(layoutSubviews));
    if ((self->_isDismissing & 1)) goto label_0x3f4134;
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(safeAreaInsets));
    r7 = DYMsg(self, @selector(bounds));
    r8 = DYMsg(self, @selector(dimView));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake(18, d1, d2, d3));
    r10 = DYMsg(self, @selector(sheetView));
    r11 = DYMsg(r10, @selector(setBounds:), v2);
    r12 = DYMsg(self, @selector(sheetView));
    r13 = DYMsg(r12, @selector(setCenter:), v2);
    r14 = DYMsg(self, @selector(sheetView));
    r15 = DYMsg(r14, @selector(viewWithTag:), 901);
    r16 = DYMsg(r15, @selector(setFrame:), CGRectMake((d8 + -36), 10, d2, 4));
    r17 = DYMsg(self, @selector(titleLbl));
    r18 = DYMsg(r17, @selector(setFrame:), CGRectMake(16, 20, d2, 24));
    r19 = DYMsg(self, @selector(sheetView));
    r20 = DYMsg(r19, @selector(viewWithTag:), 902);
    r21 = DYMsg(r20, @selector(setFrame:), CGRectMake(0.0, 50, d2, 0.5));
    r22 = DYMsg(self, @selector(keyboardH));
    r23 = DYMsg(self, @selector(keyboardH));
    r24 = DYMsg(self, @selector(inputBar));
    r25 = DYMsg(r24, @selector(setFrame:), CGRectMake(0.0, (d14 + 54), d2, 0.5));
    r26 = DYMsg(self, @selector(inputBar));
    r27 = DYMsg(r26, @selector(viewWithTag:), 903);
    r28 = DYMsg(r27, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, 0.5));
    r29 = DYMsg(self, @selector(inputField));
    r30 = DYMsg(r29, @selector(setFrame:), CGRectMake(14, 9, d2, 0.5));
    r31 = DYMsg(self, @selector(sendBtn));
    r32 = DYMsg(r31, @selector(setFrame:), CGRectMake(-64, 9, 52, 0.5));
    r33 = DYMsg(self, @selector(tableView));
    r34 = DYMsg(r33, @selector(setFrame:), CGRectMake(0.0, 50.5, 52, 0.5));
    r35 = DYMsg(self, @selector(emptyLbl));
    r36 = DYMsg(r35, @selector(setFrame:), CGRectMake(24, 98.5, 52, 24));

label_0x3f4134: ;
    return;
}

// [0x3f413c..0x3f41dc]
- (void)animateIn {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(self, @selector(layoutIfNeeded));
    r2 = DYMsg(self, @selector(sheetView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3);
    r5 = DYCallSDK(CGAffineTransformMakeTranslation, r2);
    r6 = DYMsg(self, @selector(sheetView));
    r7 = DYMsg(r6, @selector(setTransform:), &local_0x30);
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    return;
}

// [0x3f41dc..0x3f428c]
- (void)dismissSelf {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6;
    if ((self->_isDismissing & 1)) goto label_0x3f4288;
    self->_isDismissing = 1;
    r1 = DYMsg(self, @selector(endEditing:), 1);
    r2 = DYMsg(self, @selector(sheetView));
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, 1);
    r5 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10004, &local_0x30, &local_0x8, v5, v6);

label_0x3f4288: ;
    return;
}

// [0x3f428c..0x3f43a0]
- (void)handleSheetPan:(id)handleSheetPan {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x30, local_0x8;
    DYVal v30, v5, v6, v7;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(sheetView));
    r2 = DYMsg(handleSheetPan, @selector(translationInView:), r1);
    r3 = DYMsg(self, @selector(sheetView));
    r4 = DYMsg(handleSheetPan, @selector(velocityInView:), r3);
    r5 = DYMsg(handleSheetPan, @selector(state));
    if (r5 != 2) goto label_0x3f4318;
    r6 = DYCallSDK(CGAffineTransformMakeTranslation, r5, v30, r3);
    r7 = DYMsg(self, @selector(sheetView));
    r8 = DYMsg(r7, @selector(setTransform:), &local_0x30);
    goto label_0x3f4394;
    r9 = DYMsg(handleSheetPan, @selector(state));
    if (r9 == 3) goto label_0x3f4330;
    r10 = DYMsg(handleSheetPan, @selector(state));
    if (r10 != 4) goto label_0x3f4394;

label_0x3f4330: ;
    if (d8 > 110) goto label_0x3f438c;
    if (d9 > 650) goto label_0x3f438c;
    r11 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    goto label_0x3f4394;

label_0x3f438c: ;
    r12 = DYMsg(r7, @selector(dismissSelf));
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
    r1 = DYMsg(handleKeyboard, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), DYVal(UIKeyboardFrameEndUserInfoKey));
    r3 = DYMsg(r2, @selector(CGRectValue));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, v30, DYVal(UIKeyboardFrameEndUserInfoKey));
    r6 = DYCallSDK(CGRectGetMinY, r5, v30, DYVal(UIKeyboardFrameEndUserInfoKey));
    r7 = DYMsg(self, @selector(setKeyboardH:), DYVal(UIKeyboardFrameEndUserInfoKey));
    r8 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:animations:), &local_0x8, v3);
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
    r1 = DYMsg(self, @selector(item));
    r2 = DYMsg(r1, @selector(commentCount));
    r3 = hook_or_fn_0x3f5154(r2, v30);
    r4 = DYMsg(r3, @selector(length));
    if (!r4) goto label_0x3f449c;
    r5 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ 条评论");
    goto label_0x3f44a4;

label_0x3f449c: ;

label_0x3f44a4: ;
    r6 = DYMsg(self, @selector(titleLbl));
    r7 = DYMsg(r6, @selector(setText:), @"评论");
    if (!r4) goto label_0x3f44c4;

label_0x3f44c4: ;
    r8 = DYMsg(self, @selector(item));
    r9 = DYMsg(r8, @selector(itemID));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x3f45a0;
    if (!DYCallSDK(NSClassFromString, @"AWECommentModuleService")) goto label_0x3f45a0;
    r11 = DYMsg(DYMsg(DYCallSDK(NSClassFromString, @"AWECommentModuleService"), @selector(alloc)), @selector(init));
    r12 = DYCallSDK(NSSelectorFromString, @"commentManagerClass");
    if (!r11) goto label_0x3f459c;
    r13 = DYCallSDK(objc_opt_respondsToSelector, r11, r12);
    if (!(r13 & 1)) goto label_0x3f459c;
    r14 = DYMsg(r11, r12, v2);
    if (!r14) goto label_0x3f459c;
    r15 = DYCallSDK(NSSelectorFromString, @"initWithAwemeID:", r12);
    r16 = DYCallSDK(NSSelectorFromString, @"initWithAwemeModel:", r12);
    r17 = DYCallSDK(objc_opt_respondsToSelector, DYMsg(r14, @selector(alloc)), r15);
    if (!(r17 & 1)) goto label_0x3f45c8;
    r18 = DYMsg(self, @selector(item));
    r19 = DYMsg(r18, @selector(itemID));
    r20 = DYMsg(DYMsg(r14, @selector(alloc)), r15, r19);
    goto label_0x3f4638;

label_0x3f45a0: ;
    r21 = DYMsg(self, @selector(emptyLbl));
    r22 = DYMsg(r21, @selector(setText:), @"暂无评论");

label_0x3f45b8: ;
    return;

label_0x3f45c8: ;
    r23 = DYMsg(r21, @selector(item));
    r24 = DYMsg(r23, @selector(rawAwemeModel));
    if (!r24) goto label_0x3f4644;
    r25 = DYCallSDK(objc_opt_respondsToSelector, DYMsg(r14, @selector(alloc)), r16);
    if (!(r25 & 1)) goto label_0x3f4648;
    r26 = DYMsg(r21, @selector(item));
    r27 = DYMsg(r26, @selector(rawAwemeModel));
    r28 = DYMsg(DYMsg(r14, @selector(alloc)), r16, r27);
    goto label_0x3f4658;
    r29 = DYMsg(DYMsg(r14, @selector(alloc)), @selector(init));
    if (!r29) goto label_0x3f45a0;
    r30 = DYMsg(r21, @selector(setCommentDC:), r29);
    r31 = DYCallSDK(NSSelectorFromString, @"setAwemeID:", r16, r29);
    r32 = DYCallSDK(objc_opt_respondsToSelector, r29, r31, r29);
    if (!(r32 & 1)) goto label_0x3f46b0;
    r33 = DYCallSDK(NSSelectorFromString, @"setAwemeID:", r31, r29);
    r34 = DYMsg(r21, @selector(item));
    r35 = DYMsg(r34, @selector(itemID));
    r36 = DYMsg(r29, r33, r35);
    r37 = DYCallSDK(NSSelectorFromString, @"refreshWithCompletion:", r33, r35);
    r38 = DYCallSDK(objc_opt_respondsToSelector, r29, r37, r35);
    if ((r38 & 1)) goto label_0x3f46cc;
    r39 = DYCallSDK(NSSelectorFromString, @"fetchCommentListWithCompletion:", r37, r35);
    r40 = DYCallSDK(objc_opt_respondsToSelector, r29, r39, r35);
    if (!(r40 & 1)) goto label_0x3f472c;
    *&local_0x38 = /* weak */ r21;
    r41 = DYMsg(r29, r39, &local_0x10);
    goto label_0x3f4744;

label_0x3f472c: ;
    r42 = DYMsg(r21, @selector(emptyLbl));
    r43 = DYMsg(r42, @selector(setText:), @"暂无评论");

label_0x3f4744: ;
    goto label_0x3f45b8;
    if (w1 != 1) goto label_0x3f4784;
    r44 = DYCallSDK(objc_begin_catch, r29);
    r45 = DYMsg(r42, @selector(emptyLbl));
    r46 = DYMsg(r45, @selector(setText:), @"暂无评论");
    r47 = DYCallSDK(objc_end_catch, r44, @"暂无评论");
    goto label_0x3f471c;
    r48 = DYCallSDK(objc_end_catch, r47, @"暂无评论");
    goto label_0x3f47cc;
    goto label_0x3f47b8;
    goto label_0x3f47b8;
    if (w1 != 1) goto label_0x3f47cc;
    r49 = DYCallSDK(objc_begin_catch, &local_0x38, @"暂无评论");
    r50 = DYCallSDK(objc_end_catch, r49, @"暂无评论");
    goto label_0x3f46b0;
    goto label_0x3f47b8;
    goto label_0x3f47b8;
    goto label_0x3f47b8;
    if (w1 != 1) goto label_0x3f47cc;
    r51 = DYCallSDK(objc_begin_catch, r50, @"暂无评论");
    r52 = DYCallSDK(objc_end_catch, r51, @"暂无评论");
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
    r1 = DYMsg(self, @selector(inputField));
    r2 = DYMsg(r1, @selector(text));
    r3 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r4 = DYMsg(r2, @selector(stringByTrimmingCharactersInSet:), r3);
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x3f4a6c;
    r6 = DYMsg(self, @selector(inputField));
    r7 = DYMsg(r6, @selector(setText:), @"");
    r8 = DYMsg(self, @selector(endEditing:), 1);
    r9 = DYMsg(self, @selector(commentDC));
    if (!r9) goto label_0x3f4948;
    r10 = DYCallSDK(NSSelectorFromString, @"commentWithContent:replyId:replySubCommentID:replySubCommentAuthorName:extraInfo:sticker:imageList:isFromPaste:lastCopyCommentID:completion:", 1);
    r11 = DYCallSDK(NSSelectorFromString, @"publishCommentWithContent:completion:", 1);
    r12 = DYMsg(self, @selector(commentDC));
    r13 = DYCallSDK(objc_opt_respondsToSelector, r12, r11, 1);
    if (!(r13 & 1)) goto label_0x3f48e8;
    r14 = DYMsg(self, @selector(commentDC));
    r15 = DYMsg(r14, r11, r4);
    goto label_0x3f4944;

label_0x3f48e8: ;
    r16 = DYMsg(self, @selector(commentDC));
    r17 = DYCallSDK(objc_opt_respondsToSelector, r16, r14);
    if (!(r17 & 1)) goto label_0x3f4948;
    r18 = DYMsg(self, @selector(commentDC));
    r19 = DYMsg(r18, r14, r4);

label_0x3f4944: ;

label_0x3f4948: ;
    r20 = hook_or_fn_0x3ea99c();
    r21 = hook_or_fn_0x3eac5c(r20, @"nickname");
    r22 = DYMsg(r21, @selector(length));
    if (r22) goto label_0x3f497c;

label_0x3f497c: ;
    r23 = DYMsg(self, @selector(comments));
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x50, &local_0x28, 5);
    r25 = DYMsg(r23, @selector(insertObject:atIndex:), r24, 0);
    r26 = DYMsg(self, @selector(item));
    r27 = DYMsg(r26, @selector(commentCount));
    r28 = DYMsg(r26, @selector(setCommentCount:), (r27 + 1));
    r29 = DYMsg(self, @selector(emptyLbl));
    r30 = DYMsg(r29, @selector(setHidden:), 1);
    r31 = DYMsg(self, @selector(tableView));
    r32 = DYMsg(r31, @selector(reloadData));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x3f4a80;
    return;

label_0x3f4a80: ;
    goto label_0x3f4a88;

label_0x3f4a88: ;
    if (w1 != 1) goto label_0x3f4a9c;
    r33 = DYCallSDK(objc_begin_catch);
    r34 = DYCallSDK(objc_end_catch, r33);
    goto label_0x3f4948;

label_0x3f4a9c: ;
    r35 = __Unwind_Resume();

label_0x3f4a6c: ;
    return;
}

// [0x3f4aa0..0x3f4ab8]
- (BOOL)textFieldShouldReturn:(id)textFieldShouldReturn {
    DYVal r1;
    r1 = DYMsg(self, @selector(handleSend));
    return 1;
}

// [0x3f4ab8..0x3f4ae4]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(comments));
    r2 = DYMsg(r1, @selector(count));
    return r2;
}

// [0x3f4ae4..0x3f4d34]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v3, v30;
    r1 = DYMsg(tableView, @selector(dequeueReusableCellWithIdentifier:), @"cm");
    r2 = hook_or_fn_0x3f5004(self, v30, @"cm", cellForRowAtIndexPath);
    if (r1) goto label_0x3f4b48;
    r3 = DYMsg(DYMsg(objc_getClass("UITableViewCell"), @selector(alloc)), @selector(initWithStyle:reuseIdentifier:), 3, @"cm");
    r4 = DYMsg(r3, @selector(setSelectionStyle:), 0);

label_0x3f4b48: ;
    r5 = hook_or_fn_0x3f5050(r2);
    r6 = DYMsg(r3, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(self, @selector(comments));
    r8 = DYMsg(cellForRowAtIndexPath, @selector(row));
    r9 = DYMsg(r7, @selector(objectAtIndexedSubscript:), r8);
    r10 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r8, v3);
    r11 = DYMsg(r3, @selector(textLabel));
    r12 = DYMsg(r11, @selector(setFont:), r10);
    r13 = hook_or_fn_0x3f50a0(r2, r10);
    r14 = DYMsg(r3, @selector(textLabel));
    r15 = DYMsg(r14, @selector(setTextColor:), r13);
    r16 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"nick");
    r17 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"time");
    r18 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@  ·  %@");
    r19 = DYMsg(r3, @selector(textLabel));
    r20 = DYMsg(r19, @selector(setText:), r18);
    r21 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r18, v3);
    r22 = DYMsg(r3, @selector(detailTextLabel));
    r23 = DYMsg(r22, @selector(setFont:), r21);
    r24 = hook_or_fn_0x3f50fc(r2, r21);
    r25 = DYMsg(r3, @selector(detailTextLabel));
    r26 = DYMsg(r25, @selector(setTextColor:), r24);
    r27 = DYMsg(r3, @selector(detailTextLabel));
    r28 = DYMsg(r27, @selector(setNumberOfLines:), 0);
    r29 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"text");
    r30 = DYMsg(r3, @selector(detailTextLabel));
    r31 = DYMsg(r30, @selector(setText:), r29);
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


// [0x3f57d0..0x3f5848]
+ (void)presentForItem:(id)presentForItem inWindow:(id)inWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d2 = 0.0, d3 = 0.0;
    if (!presentForItem) goto label_0x3f5840;
    if (!inWindow) goto label_0x3f5840;
    r1 = DYMsg(inWindow, @selector(bounds));
    r2 = DYMsg(DYMsg(objc_getClass("DIInsFallbackCommentSheet"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(presentForItem, inWindow, d2, d3));
    r3 = DYMsg(r2, @selector(setItem:), presentForItem);
    r4 = DYMsg(inWindow, @selector(addSubview:), r2);
    r5 = DYMsg(inWindow, @selector(bringSubviewToFront:), r2);
    r6 = DYMsg(r2, @selector(loadComments));
    r7 = DYMsg(r2, @selector(animateIn));
    return;

label_0x3f5840: ;
    return;
}

@end
