// ============================================================================
//  DY778ListNativeRequest.mm
//  Subsystem : DY778 / ListClear
//  Hierarchy : DY778ListNativeRequest : NSObject
//  Layout    : Binary Class @ 0x884918 | Instance Size: 56 bytes
//  Members   : 10 ivars, 10 properties, 23 methods, 18 helper/hook funcs
//  Pref Keys : DY778.List, DY778.List.NativeScope
//  Class Refs: AFDFavoriteFolderListModel, AWEProfileFavoriteCollectsListResponseModel, AWEUserFollowResponseModel, AWEUserService, BDTuringVerifyView, NSArray, NSCharacterSet, NSDictionary (+6 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x270f94..0x270fc8]
DYVal hook_or_fn_0x270f94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v19;
    r1 = DYCallSDK(NSSelectorFromString, arg0, arg1, arg2, arg3);
    return DYMsg(v19, r1, 0, 0);
}

// [0x270fc8..0x27141c] // Refs: NSArray, NSString
DYVal hook_or_fn_0x270fc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v2, v30, v8;
    if (!*(arg0 + 0x20)) goto label_0x271400;
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (arg0[0x28] != r1) goto label_0x271400;
    r2 = DYMsg(*(arg0 + 0x20), @selector(setWaiting:), 0);
    r3 = DYMsg(*(arg0 + 0x20), @selector(setRequest:), 0);
    if (!arg2) goto label_0x271048;
    r4 = DYMsg(*(arg0 + 0x20), @selector(setFailed:), 1);
    r5 = hook_or_fn_0x271ca8(r4, arg1, 1, v30);
    r6 = DYMsg(*(arg0 + 0x20), @selector(setMessage:), ((r5 != 0) ? DYVal(@"检测到抖音验证，分类目录读取已暂停；完成验证后可继续" ) : DYVal(@"分类目录读取请求未成功，已读内容保留；请检查网络后重试")));
    r7 = DYMsg(*(arg0 + 0x20), @selector(render));
    goto label_0x271400;

label_0x271048: ;
    r8 = hook_or_fn_0x190d78(arg1, @"collectsInfoData");
    if (!r8) goto label_0x271074;
    goto label_0x271090;

label_0x271074: ;
    r9 = hook_or_fn_0x190d78(arg1, @"favoriteFolderList");
    r10 = hook_or_fn_0x271b04(arg1, @"favoriteFolderList");
    r11 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r9, r11);
    if (!(r12 & 1)) goto label_0x27124c;
    if (!r10) goto label_0x27124c;
    r13 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r13) goto label_0x271268;

label_0x2710f0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x271100;
    r14 = DYCallSDK(objc_enumerationMutation, r9);

label_0x271100: ;
    r15 = hook_or_fn_0x190d78(v8[0], @"favoriteFolderID");
    r16 = hook_or_fn_0x271998(r15, @"favoriteFolderID");
    r17 = hook_or_fn_0x190d78(v8[0], @"authorID");
    r18 = hook_or_fn_0x271998(r17, @"authorID");
    if (!r18) goto label_0x271178;
    r19 = DYMsg(*(arg0 + 0x20), @selector(account));
    r20 = DYMsg(r18, @selector(isEqual:), r19);
    if (!r20) goto label_0x2711c0;

label_0x271178: ;
    if (!r16) goto label_0x2711bc;
    r21 = DYMsg(*(arg0 + 0x20), @selector(seen));
    r22 = DYMsg(r21, @selector(containsObject:), r16);
    if ((r22 & 1)) goto label_0x2711c0;
    r23 = DYMsg(*(arg0 + 0x20), @selector(folders));
    r24 = DYMsg(r23, @selector(count));
    if (r24 <= 0x7cf) goto label_0x2711d4;
    if ((0 + 1) < r13) goto label_0x2710f4;
    goto label_0x271238;

label_0x2711d4: ;
    r25 = DYMsg(*(arg0 + 0x20), @selector(seen));
    r26 = DYMsg(r25, @selector(addObject:), r16);
    r27 = DYMsg(*(arg0 + 0x20), @selector(folders));
    r28 = DYMsg(r27, @selector(addObject:), v8[0]);
    r29 = DYMsg(*(arg0 + 0x20), @selector(allFolders));
    if (!r29) goto label_0x2711c0;
    r30 = DYMsg(*(arg0 + 0x20), @selector(selectedIDs));
    r31 = DYMsg(r30, @selector(addObject:), r16);
    goto label_0x2711c0;
    r32 = DYMsg(r9, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r32) goto label_0x2710f0;
    goto label_0x27126c;
    r33 = DYMsg(*(arg0 + 0x20), @selector(setFailed:), 1);
    r34 = DYMsg(*(arg0 + 0x20), @selector(setMessage:), @"分类数据暂不可用，已保留已读分类");
    r35 = DYMsg(*(arg0 + 0x20), @selector(render));
    goto label_0x2713f8;

label_0x271268: ;

label_0x27126c: ;
    r36 = hook_or_fn_0x190d78(arg1, @"cursor");
    r37 = hook_or_fn_0x191d50(r36, @"cursor");
    r38 = DYMsg(r10, @selector(boolValue));
    r39 = DYMsg(*(arg0 + 0x20), @selector(setMore:), v2);
    r40 = DYMsg(*(arg0 + 0x20), @selector(pages));
    r41 = DYMsg(*(arg0 + 0x20), @selector(setPages:), (r40 + 1));
    if (!(0 & 1)) goto label_0x2712e8;
    r42 = DYMsg(*(arg0 + 0x20), @selector(setFailed:), 1);
    r43 = DYMsg(*(arg0 + 0x20), @selector(setMessage:), @"已读分类可使用，后续分页暂未完成");
    goto label_0x2713e0;
    r44 = DYMsg(*(arg0 + 0x20), @selector(more));
    if (!r44) goto label_0x271350;
    r45 = DYMsg(r37, @selector(length));
    if (!r45) goto label_0x2712d0;
    r46 = DYMsg(*(arg0 + 0x20), @selector(cursors));
    r47 = DYMsg(r46, @selector(containsObject:), r37);
    if ((r47 & 1)) goto label_0x271320;
    r48 = DYMsg(*(arg0 + 0x20), @selector(pages));
    if (r48 < 0x64) goto label_0x271328;
    goto label_0x2712d0;

label_0x271328: ;
    r49 = DYMsg(*(arg0 + 0x20), @selector(folders));
    r50 = DYMsg(r49, @selector(count));
    if (r50 >= 0x7d0) goto label_0x2712d0;

label_0x271350: ;
    if (!r37) goto label_0x271374;
    r51 = DYMsg(*(arg0 + 0x20), @selector(cursors));
    r52 = DYMsg(r51, @selector(addObject:), r37);
    r53 = DYMsg(*(arg0 + 0x20), @selector(setFirst:), 0);
    r54 = DYMsg(*(arg0 + 0x20), @selector(more));
    r55 = DYMsg(*(arg0 + 0x20), @selector(folders));
    r56 = DYMsg(r55, @selector(count));
    if (!r54) goto label_0x2713b4;
    goto label_0x2713c0;

label_0x2713b4: ;

label_0x2713c0: ;
    r57 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), v2);
    r58 = DYMsg(*(arg0 + 0x20), @selector(setMessage:), r57);

label_0x2713e0: ;
    r59 = DYCallSDK(CACurrentMediaTime);
    r60 = DYMsg(*(arg0 + 0x20), @selector(setNextAt:), v2);
    r61 = DYMsg(*(arg0 + 0x20), @selector(render));
    if (stack_chk_guard != v8) goto label_0x271418;
    return arg1;

label_0x271418: ;

label_0x271090: ;
label_0x2710f4: ;
label_0x2711bc: ;
label_0x2711c0: ;
label_0x271238: ;
label_0x27124c: ;
label_0x2712d0: ;
label_0x2712e8: ;
label_0x271320: ;
label_0x271374: ;
label_0x2713f8: ;
label_0x271400: ;
    return (DYVal)DYVal();
}

// [0x27141c..0x271420] // GlobalBlock struct @ 0x744f68
DYVal __global_block_invoke_0x27141c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x271420..0x271444]
DYVal hook_or_fn_0x271420(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(reloadFolders));
    return *(arg0 + 0x20);
}

// [0x271444..0x271464]
DYVal hook_or_fn_0x271444(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(tick));
    return *(arg0 + 0x20);
}

// [0x271680..0x2716c8]
DYVal hook_or_fn_0x271680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(cancelled));
    if (!(r1 & 1)) goto label_0x2716a0;
    return r1;

label_0x2716a0: ;
    r2 = hook_or_fn_0x271720(@"账号、接口或前台状态已变化");
    return (arg0[0x28][0x10])(arg0[0x28], 0, r2);
    return r2;
}

// [0x2716c8..0x271720]
DYVal hook_or_fn_0x2716c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(arg0[0x20], @selector(finished));
    if (!(r1 & 1)) goto label_0x2716e8;
    return r1;
    r2 = DYMsg(arg0[0x20], @selector(setFinished:), 1);
    r3 = DYMsg(arg0[0x20], @selector(setCompletion:), 0);
    r4 = hook_or_fn_0x271720(@"当前版本未返回可核对的请求，请刷新后重试", arg1, 0, arg3);
    return (arg0[0x28][0x10])(arg0[0x28], 0, r4, arg3);
    return r4;

label_0x2716e8: ;
    return (DYVal)DYVal();
}

// [0x271720..0x2717b4] // Keys: DY778.List | Refs: NSDictionary, NSError
DYVal hook_or_fn_0x271720(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r2 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778.List", 1, r1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2717b0;
    return r2;

label_0x2717b0: ;
    return (DYVal)DYVal();
}

// [0x2718f0..0x271998]
DYVal hook_or_fn_0x2718f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0) goto label_0x27197c;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    if (!r2) goto label_0x271970;
    r3 = DYMsg(r2, @selector(methodReturnType));
    r4 = DYCallSDK(strchr, arg2, (*DYVal(r3)), r1, arg3);
    if (!r4) goto label_0x271970;
    r5 = DYMsg(r2, @selector(numberOfArguments));
    r6 = DYCallSDK(strlen, arg3, (*DYVal(r3)), r1, arg3);
    if (r5 != (r6 + 2)) goto label_0x271970;
    r7 = DYCallSDK(strlen, arg3, (*DYVal(r3)), r1, arg3);
    if (0 >= r7) goto label_0x271990;
    r8 = DYMsg(r2, @selector(getArgumentTypeAtIndex:), (0 + 2));
    if ((*DYVal(r8)) == arg3[0]) goto label_0x271954;

label_0x271970: ;
    goto label_0x271980;

label_0x27197c: ;
    return 0;

label_0x271990: ;
    goto label_0x271974;

label_0x271954: ;
label_0x271974: ;
label_0x271980: ;
    return (DYVal)DYVal();
}

// [0x271998..0x271a28] // Refs: NSCharacterSet
DYVal hook_or_fn_0x271998(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x191d50(arg0, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x271a14;
    r3 = DYMsg(r1, @selector(isEqual:), @"0");
    if ((r3 & 1)) goto label_0x271a14;
    r4 = DYMsg(objc_getClass("NSCharacterSet"), @selector(decimalDigitCharacterSet));
    r5 = DYMsg(r4, @selector(invertedSet));
    r6 = DYMsg(r1, @selector(rangeOfCharacterFromSet:), r5);
    if (r6 != 9223372036854775807) goto label_0x271a14;
    goto label_0x271a18;

label_0x271a14: ;
    return 0;

label_0x271a18: ;
    return (DYVal)DYVal();
}

// [0x271a28..0x271b04] // Refs: AWEUserService
DYVal hook_or_fn_0x271a28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x2718f0(DYCallSDK(NSClassFromString, @"AWEUserService"), @"sharedService", "@", "");
    if (!r1) goto label_0x271af4;
    r2 = DYCallSDK(NSSelectorFromString, @"sharedService", @"sharedService", "@", "");
    r3 = DYMsg(DYCallSDK(NSClassFromString, @"AWEUserService"), r2, "@");
    r4 = hook_or_fn_0x190d78(r3, @"currentLoginUser", "@", "");
    r5 = hook_or_fn_0x190d78(r4, @"userID", "@", "");
    r6 = hook_or_fn_0x271998(r5, @"userID", "@", "");
    r7 = hook_or_fn_0x191df0(r6, @"userID", "@", "");
    r8 = DYMsg(r6, @selector(isEqual:), r7);
    goto label_0x271af8;

label_0x271af4: ;

label_0x271af8: ;
    return 0;
}

// [0x271b04..0x271bf0] // Refs: NSNumber
DYVal hook_or_fn_0x271b04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v2, v8, w1;
    r1 = DYMsg(@[@"hasMore", @"loadmoreHasMore"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x271b88;

label_0x271b50: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x271b60;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"hasMore", @"loadmoreHasMore"]);
    r3 = hook_or_fn_0x2718f0(arg0, (*DYVal(v8))[0], "Bc", "");
    if (r3) goto label_0x271b90;
    if ((0 + 1) < r1) goto label_0x271b54;
    r4 = DYMsg(@[@"hasMore", @"loadmoreHasMore"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x271b50;

label_0x271b88: ;
    goto label_0x271bbc;

label_0x271b90: ;
    r5 = DYCallSDK(NSSelectorFromString, (*DYVal(v8))[0]);
    r6 = DYMsg(arg0, r5, v2);
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r6);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x271bd4;
    return r7;

label_0x271bd4: ;
    if (w1 != 1) goto label_0x271bec;
    r8 = DYCallSDK(objc_begin_catch);
    r9 = DYCallSDK(objc_end_catch, r8);
    goto label_0x271b88;

label_0x271bec: ;
    r10 = __Unwind_Resume();

label_0x271b54: ;
label_0x271b60: ;
label_0x271bbc: ;
    return (DYVal)DYVal();
}

// [0x271bf0..0x271c64] // Refs: NSThread
DYVal hook_or_fn_0x271bf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!arg0) goto label_0x271c54;
    if (!r1) goto label_0x271c54;
    if (!(*DYVal(0x88bb48))) goto label_0x271c44;
    if ((*DYVal(0x88bb48)) == arg0) goto label_0x271c44;
    goto label_0x271c54;

label_0x271c44: ;
    (*DYVal(0x88bb48)) = /* weak */ arg0;
    return 1;

label_0x271c54: ;
    return (DYVal)DYVal();
}

// [0x271c64..0x271ca8]
DYVal hook_or_fn_0x271c64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if ((*DYVal(0x88bb48)) == arg0) goto label_0x271c90;
    return (*DYVal(0x88bb48));

label_0x271c90: ;
    return DYCallSDK(objc_storeWeak, 0x88bb48, 0);
}

// [0x271ca8..0x271e98] // Refs: BDTuringVerifyView, NSArray, NSMutableArray
DYVal hook_or_fn_0x271ca8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v29, v8;
    double d0 = 0.0;
    if (!DYCallSDK(NSClassFromString, @"BDTuringVerifyView")) goto label_0x271e70;
    r1 = hook_or_fn_0x1916ec(DYCallSDK(NSClassFromString, @"BDTuringVerifyView"), arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(windowScene));
    r3 = DYMsg(r2, @selector(windows));
    if (!r3) goto label_0x271d1c;
    goto label_0x271d50;

label_0x271d1c: ;
    if (!r1) goto label_0x271d48;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x78), 1);
    goto label_0x271d50;

label_0x271d48: ;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithArray:), NSArray0__struct);
    if (!0) goto label_0x271d6c;
    r6 = DYMsg(r5, @selector(count));
    if (!r6) goto label_0x271e64;
    if (!0x5dc) goto label_0x271e64;
    r7 = DYMsg(r5, @selector(lastObject));
    r8 = DYMsg(r5, @selector(removeLastObject));
    r9 = DYMsg(r7, @selector(isHidden));
    if ((r9 & 1)) goto label_0x271e58;
    r10 = DYMsg(r7, @selector(alpha));
    if (d0 > 0.01) goto label_0x271e58;
    r11 = DYCallSDK(objc_opt_isKindOfClass, r7, DYCallSDK(NSClassFromString, @"BDTuringVerifyView"), NSArray0__struct);
    if (!(r11 & 1)) goto label_0x271dec;
    r12 = hook_or_fn_0x190d78(r7, @"isShow", NSArray0__struct);
    if (!r12) goto label_0x271e84;
    r13 = DYMsg(r12, @selector(boolValue));
    if ((r13 & 1)) goto label_0x271e84;
    r14 = DYMsg(r7, @selector(subviews));
    r15 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r15) goto label_0x271e54;

label_0x271e14: ;
    if ((*DYVal(v8)) == g_data_0x5c0000) goto label_0x271e24;
    r16 = DYCallSDK(objc_enumerationMutation, r14);

label_0x271e24: ;
    r17 = DYMsg(r5, @selector(count));
    if (r17 > 0x5db) goto label_0x271e54;
    r18 = DYMsg(r5, @selector(addObject:), v8[0]);
    if ((0 + 1) < r15) goto label_0x271e18;
    r19 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r19) goto label_0x271e14;

label_0x271e58: ;
    goto label_0x271d80;

label_0x271e64: ;
    if (stack_chk_guard != v8) goto label_0x271e94;
    return 0;
    goto label_0x271e68;

label_0x271e94: ;

label_0x271d50: ;
label_0x271d6c: ;
label_0x271d80: ;
label_0x271dec: ;
label_0x271e18: ;
label_0x271e54: ;
label_0x271e68: ;
label_0x271e70: ;
label_0x271e84: ;
    return (DYVal)DYVal();
}

// [0x271e98..0x271eb0]
DYVal hook_or_fn_0x271e98(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x271ec8(g_data_0x88e5e0, arg0, arg1, arg2);
}

// [0x271eb0..0x271ec8]
DYVal hook_or_fn_0x271eb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x271ec8(g_data_0x88e5e8, arg0, arg1, arg2);
}

// [0x271ec8..0x2722f0] // Keys: DY778.List.NativeScope | Refs: AFDFavoriteFolderListModel, AWEProfileFavoriteCollectsListResponseModel, AWEUserFollowResponseModel, DY778ListNativeRequest
DYVal hook_or_fn_0x271ec8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x20;
    DYVal v4, v6;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r2 = DYMsg(r1, @selector(threadDictionary));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"DY778.List.NativeScope");
    r4 = DYMsg(objc_getClass("DY778ListNativeRequest"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"DY778.List.NativeScope", arg3);
    if (!(r5 & 1)) goto label_0x271f70;
    r6 = DYMsg(r3, @selector(captured));
    if (!(r6 & 1)) goto label_0x271f94;
    goto label_0x2722d0;
    r7 = (arg0)(arg1, arg2, arg3, v4);
    goto label_0x2722d0;

label_0x271f94: ;
    r8 = DYMsg(r3, @selector(setCaptured:), 1);
    r9 = DYMsg(r3, @selector(account));
    r10 = hook_or_fn_0x191df0(r9, 1);
    r11 = DYMsg(r9, @selector(isEqual:), r10);
    if (!r11) goto label_0x271ffc;
    r12 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r13 = DYMsg(r12, @selector(applicationState));
    goto label_0x272000;

label_0x271ffc: ;
    r14 = DYMsg(r3, @selector(responseClass));
    if (r7 == r14) goto label_0x272040;
    r15 = DYMsg(r3, @selector(responseClass));
    if (r15 == DYCallSDK(NSClassFromString, @"AWEProfileFavoriteCollectsListResponseModel")) goto label_0x272048;
    goto label_0x27205c;

label_0x272040: ;
    goto label_0x27205c;

label_0x272048: ;

label_0x27205c: ;
    r16 = DYMsg(r3, @selector(target));
    r17 = DYMsg(r16, @selector(length));
    if (!r17) goto label_0x272104;
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r19 = DYCallSDK(objc_opt_isKindOfClass, v4, r18);
    if (!(r19 & 1)) goto label_0x272118;
    r20 = DYMsg(v4, @selector(objectForKeyedSubscript:), @"user_id");
    if (r20) goto label_0x2720e0;
    r21 = DYMsg(v4, @selector(objectForKeyedSubscript:), @"to_user_id");

label_0x2720e0: ;
    r22 = hook_or_fn_0x271998(r21);
    if (r20) goto label_0x2720fc;
    goto label_0x27211c;

label_0x272104: ;
    if (!0) goto label_0x2721f0;
    r23 = DYCallSDK(NSSelectorFromString, @"getWithURLString:params:modelClass:completion:");
    goto label_0x2721f0;

label_0x272118: ;

label_0x27211c: ;
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, v4, r24);
    if (!(r25 & 1)) goto label_0x272158;
    r26 = DYMsg(v4, @selector(objectForKeyedSubscript:), @"type");
    if (!r26) goto label_0x272160;
    goto label_0x27217c;

label_0x272158: ;
    goto label_0x272180;

label_0x272160: ;
    r27 = DYMsg(v4, @selector(objectForKeyedSubscript:), @"follow_type");

label_0x272180: ;
    r28 = hook_or_fn_0x191d50(r27);
    if (!(@selector(iconOnlyMode) == r23)) goto label_0x2721e4;
    r29 = DYMsg(r3, @selector(target));
    r30 = DYMsg(0, @selector(isEqual:), r29);
    if (!r30) goto label_0x2721dc;
    r31 = DYMsg(r28, @selector(isEqual:), @"0");
    if (!r31) goto label_0x2721dc;
    goto label_0x2721e0;

label_0x2721dc: ;
    r32 = DYMsg(v6, @selector(copy));
    if (!(0 & 1)) goto label_0x272294;
    r33 = DYMsg(r3, @selector(setSubmitted:), 1);
    r34 = (arg0)(arg1, arg2, arg3, v4);
    r35 = DYMsg(r3, @selector(setTask:), r34);
    r36 = DYMsg(r3, @selector(task));
    goto label_0x2722c0;

label_0x272294: ;
    r37 = hook_or_fn_0x271720(@"请求范围无法核对，未执行操作");
    return (DYVal(&local_0x20[0x10]))(&local_0x20, 0, r37);
    return 0;

label_0x271f70: ;
label_0x272000: ;
label_0x2720fc: ;
label_0x27217c: ;
label_0x2721e0: ;
label_0x2721e4: ;
label_0x2721f0: ;
label_0x2722c0: ;
label_0x2722d0: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778ListNativeRequest

@implementation DY778ListNativeRequest

// [0x271464..0x271680] // Keys: DY778.List.NativeScope
+ (id)account:(id)account target:(id)target model:(Class)model invoke:(id /* block */)invoke completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x0, local_0x30;
    DYVal v30;
    r1 = DYMsg(self, @selector(new));
    r2 = DYMsg(r1, @selector(setAccount:), account);
    r3 = DYMsg(r1, @selector(setTarget:), target);
    r4 = DYMsg(r1, @selector(setResponseClass:), model);
    r5 = DYMsg(r1, @selector(setCompletion:), completion);
    if (!model) goto label_0x271568;
    r6 = DYMsg(account, @selector(length));
    if (!r6) goto label_0x271568;
    r7 = hook_or_fn_0x191df0(r6, v30, completion, target);
    r8 = DYMsg(account, @selector(isEqual:), r7);
    if (!(r8 & 1)) goto label_0x271564;
    r9 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r10 = DYMsg(r9, @selector(applicationState));
    if (r10) goto label_0x271568;
    r11 = DYMsg(objc_getClass("NSThread"), @selector(currentThread));
    r12 = DYMsg(r11, @selector(threadDictionary));
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"DY778.List.NativeScope");
    r14 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), r1, @"DY778.List.NativeScope");
    return (invoke[0x10])(invoke, v30, r1, @"DY778.List.NativeScope");

label_0x27154c: ;
    if (!r13) goto label_0x2715fc;

label_0x271554: ;
    r15 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), r13, @"DY778.List.NativeScope");
    goto label_0x271608;
    r16 = DYMsg(r1, @selector(setFinished:), 1);
    r17 = DYMsg(r1, @selector(setCompletion:), 0);
    r18 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x30, 0, @"DY778.List.NativeScope");
    return r1;
    r19 = DYCallSDK(objc_begin_catch, r1, &local_0x30, 0, @"DY778.List.NativeScope");
    if (&local_0x30 != 2) goto label_0x2715f4;
    r20 = DYCallSDK(objc_end_catch, r19, &local_0x30, 0, @"DY778.List.NativeScope");
    goto label_0x27154c;

label_0x2715f4: ;
    if (r13) goto label_0x271554;

label_0x2715fc: ;
    r21 = DYMsg(r1, @selector(removeObjectForKey:), @"DY778.List.NativeScope");

label_0x271608: ;
    if (1) goto label_0x27165c;
    r22 = DYMsg(r1, @selector(captured));
    if ((r22 & 1)) goto label_0x271650;
    r23 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0);
    goto label_0x2715b8;

label_0x27165c: ;
    r24 = DYCallSDK(objc_exception_rethrow);
    goto label_0x271674;
    if (!(1 & 1)) goto label_0x271678;

label_0x271674: ;
    r25 = DYCallSDK(objc_end_catch);
    r26 = __Unwind_Resume(r24);
    r27 = DYCallSDK(objc_terminate, r26);

label_0x271564: ;
label_0x271568: ;
label_0x2715b8: ;
label_0x271650: ;
label_0x271678: ;
    return (id)DYVal();
}

// [0x2717b4..0x271848]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(setCancelled:), 1);
    r2 = DYMsg(self, @selector(setFinished:), 1);
    r3 = DYMsg(self, @selector(setCompletion:), 0);
    r4 = DYMsg(self, @selector(task));
    r5 = hook_or_fn_0x2718f0(r4, @"cancel", "v", "");
    if (!r5) goto label_0x271834;
    r6 = DYMsg(self, @selector(task));
    r7 = DYCallSDK(NSSelectorFromString, @"cancel", @"cancel", "v", "");
    r8 = DYMsg(r6, r7, "v");
    DYMsg(self, @selector(setTask:), 0);
    return;

label_0x271834: ;
    return;
}

// [0x271848..0x27184c]
- (BOOL)submitted {
    return self->_submitted;
}

// [0x27184c..0x271850]
- (void)setSubmitted:(BOOL)submitted {
    self->_submitted = submitted;
    return;
}

// [0x271850..0x271854]
- (id)account {
    return self->_account;
}

// [0x271854..0x271858]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x271858..0x27185c]
- (id)target {
    return self->_target;
}

// [0x27185c..0x271860]
- (void)setTarget:(id)target {
    self->_target = target;
    return;
}

// [0x271860..0x271864]
- (id /* block */)completion {
    return self->_completion;
}

// [0x271864..0x271868]
- (void)setCompletion:(id /* block */)completion {
    self->_completion = completion;
    return;
}

// [0x271868..0x27186c]
- (id)task {
    return self->_task;
}

// [0x27186c..0x271888]
- (void)setTask:(id)task {
    self->_task = task;
    return;
}

// [0x271888..0x27188c]
- (Class)responseClass {
    return self->_responseClass;
}

// [0x27188c..0x2718a8]
- (void)setResponseClass:(Class)responseClass {
    self->_responseClass = responseClass;
    return;
}

// [0x2718a8..0x2718ac]
- (BOOL)captured {
    return self->_captured;
}

// [0x2718ac..0x2718b0]
- (void)setCaptured:(BOOL)captured {
    self->_captured = captured;
    return;
}

// [0x2718b0..0x2718b4]
- (BOOL)finished {
    return self->_finished;
}

// [0x2718b4..0x2718b8]
- (void)setFinished:(BOOL)finished {
    self->_finished = finished;
    return;
}

// [0x2718b8..0x2718bc]
- (BOOL)cancelled {
    return self->_cancelled;
}

// [0x2718bc..0x2718c0]
- (void)setCancelled:(BOOL)cancelled {
    self->_cancelled = cancelled;
    return;
}

// [0x2718c0..0x2718c4]
- (BOOL)received {
    return self->_received;
}

// [0x2718c4..0x2718c8]
- (void)setReceived:(BOOL)received {
    self->_received = received;
    return;
}


@end
