// ============================================================================
//  DY778RadarApi.mm
//  Subsystem : DY778 / Radar
//  Hierarchy : DY778RadarApi : NSObject
//  Layout    : Binary Class @ 0x886498 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 5 methods, 24 helper/hook funcs
//  Class Refs: AWEIMUserDBManager, AWESearchUserManager, DY778RadarLinkResolver, DY778RadarLookupRequest, DY778RadarNetwork, HTSServiceCenter, NSArray, NSCharacterSet (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x30b350..0x30b4bc]
DYVal hook_or_fn_0x30b350(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal v30;
    r1 = DYMsg(arg0[0x20], @selector(current));
    if (!(r1 & 1)) goto label_0x30b394;
    if (!arg2) goto label_0x30b3a0;
    r2 = hook_or_fn_0x30dd20(arg2, arg1, arg2, v30);
    if (!r2) goto label_0x30b398;
    r3 = DYMsg(arg0[0x20], @selector(rawPage:cursor:), 0, @(9007199261256542));
    goto label_0x30b4ac;

label_0x30b394: ;
    r4 = DYMsg(arg0[0x20], @selector(finish:error:), 0, arg2);
    goto label_0x30b4ac;

label_0x30b3a0: ;
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"count");
    r6 = DYMsg(r5, @selector(unsignedIntegerValue));
    r7 = DYMsg(arg0[0x20], @selector(recognized));
    r8 = DYMsg(arg0[0x20], @selector(setRecognized:), (r7 + r6));
    r9 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"profile");
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"uid");
    r11 = hook_or_fn_0x312eb0(r10, @"uid");
    if (!r11) goto label_0x30b424;
    r12 = DYMsg(arg0[0x20], @selector(profile:), r9);
    goto label_0x30b4a8;

label_0x30b424: ;
    if (arg0[0x30] > 1) goto label_0x30b4a0;
    r13 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"more");
    r14 = DYMsg(r13, @selector(boolValue));
    if (!(r14 & 1)) goto label_0x30b49c;
    r15 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"cursor");
    r16 = DYMsg(r15, @selector(longLongValue));
    r17 = DYMsg(arg0[0x28], @selector(longLongValue));
    if (r16 <= r17) goto label_0x30b4a0;
    r18 = DYMsg(arg0[0x20], @selector(nativePage:), (arg0[0x30] + 1));
    goto label_0x30b4a8;

label_0x30b4a0: ;
    r19 = DYMsg(arg0[0x20], @selector(rawPage:cursor:), 0, @(9007199261256542));
    return arg1;

label_0x30b398: ;
label_0x30b49c: ;
label_0x30b4a8: ;
label_0x30b4ac: ;
    return (DYVal)DYVal();
}

// [0x30b4bc..0x30b558]
DYVal hook_or_fn_0x30b4bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return arg2;
}

// [0x30b558..0x30b5a4]
DYVal hook_or_fn_0x30b558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x312bd4(arg0[0x20], @"task", arg2, arg3);
    r2 = hook_or_fn_0x31301c(r1, @"cancel", NSArray0__struct, arg3);
    return r1;
}

// [0x30b5a4..0x30b7e0] // Refs: NSDictionary, NSError, NSNumber
DYVal hook_or_fn_0x30b5a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x18, local_0x8;
    DYVal stack_chk_guard, v30;
    return (arg0[0x38][0x10])(arg0[0x38], v30, arg2, arg3);
    if (!arg0[0x38]) goto label_0x30b6d0;
    r1 = DYMsg(arg0[0x20], @selector(current));
    if (!(r1 & 1)) goto label_0x30b6d0;
    r2 = DYMsg(objc_getClass("NSError"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x28], r2, arg2, arg3);
    if ((r3 & 1)) goto label_0x30b704;
    if (!arg0[0x28]) goto label_0x30b704;
    r4 = hook_or_fn_0x313cb0(502, @"抖音搜索回调格式不可识别。", arg2, arg3);
    if (r4) goto label_0x30b70c;
    r5 = hook_or_fn_0x312bd4(*(arg0 + 0x48), @"userArray", arg2, arg3);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r7 = DYMsg(arg0[0x20], @selector(handle));
    r8 = hook_or_fn_0x30eb58(r6, r7, &local_0x0, &local_0x8);
    if (!0) goto label_0x30b71c;
    return (arg0[0x40][0x10])(arg0[0x40], 0, 0, &local_0x8);
    goto label_0x30b7c0;

label_0x30b6d0: ;
    r9 = hook_or_fn_0x313cb0(-999, @"用户搜索已暂停。");
    return (arg0[0x40][0x10])(arg0[0x40], 0, r9);
    if (stack_chk_guard != stack_chk_guard) goto label_0x30b7dc;
    return r9;
    if (!0) goto label_0x30b618;

label_0x30b70c: ;
    return (r9[0x40][0x10])(r9[0x40], 0, 0);
    goto label_0x30b7c8;
    r10 = DYMsg(r8, @selector(mutableCopy));
    r11 = hook_or_fn_0x312bd4(arg0[0x40], @"hasMore", 0);
    r12 = DYMsg(r11, @selector(boolValue));
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r12);
    r14 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), r13, @"more");
    r15 = hook_or_fn_0x312bd4(arg0[0x40], @"cursor", r13, @"more");
    r16 = hook_or_fn_0x312dd4(r15, @"cursor", r13, @"more");
    r17 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), ((r16 == 0) ? @(9007199261256542) : r16), @"cursor");
    return (r9[0x40][0x10])(r9[0x40], r10, 0, @"cursor");
    if (stack_chk_guard != stack_chk_guard) goto label_0x30b7dc;
    return 0;

label_0x30b7dc: ;

label_0x30b618: ;
label_0x30b704: ;
label_0x30b71c: ;
label_0x30b7c0: ;
label_0x30b7c8: ;
    return (DYVal)DYVal();
}

// [0x30b7e0..0x30b80c]
DYVal hook_or_fn_0x30b7e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x48), (arg1 + 0x48), 7, arg3);
}

// [0x30b80c..0x30b888] // Refs: DY778RadarLinkResolver
DYVal hook_or_fn_0x30b80c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("DY778RadarLinkResolver"), @selector(new));
    r2 = DYMsg(r1, @selector(open:current:completion:), arg0[0x20], arg2, arg1);
    return &local_0x8;
}

// [0x30b888..0x30b8d4]
DYVal hook_or_fn_0x30b888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (arg2) goto label_0x30b8bc;
    r1 = DYMsg(arg0[0x20], @selector(current));
    if (!(r1 & 1)) goto label_0x30b8bc;
    r2 = DYMsg(arg0[0x20], @selector(profile:), arg1);
    goto label_0x30b8c4;

label_0x30b8bc: ;
    r3 = DYMsg(arg0[0x20], @selector(finish:error:), 0, arg2);
    return arg1;

label_0x30b8c4: ;
    return (DYVal)DYVal();
}

// [0x30b8d4..0x30b8dc]
DYVal hook_or_fn_0x30b8d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(cancel));
}

// [0x30b8dc..0x30b8e0]
DYVal hook_or_fn_0x30b8dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(finish:error:), arg1, arg2);
}

// [0x30b8e0..0x30baa4] // Refs: DY778RadarNetwork
DYVal hook_or_fn_0x30b8e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x8;
    DYVal v1;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    r2 = hook_or_fn_0x312d38(r1, arg1, @"uid", arg3);
    r3 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"secUID");
    r4 = hook_or_fn_0x312d38(r3, arg1, @"secUID", arg3);
    r5 = DYMsg(r2, @selector(length));
    if (r5) goto label_0x30b95c;
    r6 = DYMsg(r4, @selector(length));
    if (!r6) goto label_0x30ba5c;
    r7 = DYMsg(r2, @selector(length));
    if (!r7) goto label_0x30b980;
    r8 = hook_or_fn_0x312eb0(r2, arg1, @"secUID", arg3);
    if (!r8) goto label_0x30ba5c;
    r9 = DYMsg(r2, @selector(isEqual:), @"0");
    if ((r9 & 1)) goto label_0x30ba5c;
    r10 = DYMsg(r4, @selector(length));
    if (!r10) goto label_0x30b994;
    r11 = hook_or_fn_0x30e360(r4, arg1, @"0", arg3);
    if (!(r11 & 1)) goto label_0x30ba5c;

label_0x30b994: ;
    r12 = DYMsg(@{@"source": @"other_profile"}, @selector(mutableCopy));
    r13 = DYMsg(r2, @selector(length));
    if (!r13) goto label_0x30b9bc;
    r14 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), r2, @"user_id");
    r15 = DYMsg(r4, @selector(length));
    if (!r15) goto label_0x30b9d4;
    r16 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), r4, @"sec_user_id");
    r17 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r18 = hook_or_fn_0x30abc0(@"/aweme/v1/user/profile/other/", r4, @"sec_user_id");
    r19 = DYMsg(r17, @selector(get:parameters:owner:completion:), r18, r12, arg2, &local_0x8);
    goto label_0x30ba80;

label_0x30ba5c: ;
    r20 = hook_or_fn_0x313cb0(400, @"用户标识无效，请重新输入。");
    return (arg3[0x10])(arg3, 0, r20);
    return arg0;

label_0x30b95c: ;
label_0x30b980: ;
label_0x30b9bc: ;
label_0x30b9d4: ;
label_0x30ba80: ;
    return (DYVal)DYVal();
}

// [0x30baa4..0x30bb08]
DYVal hook_or_fn_0x30baa4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    if (!arg2) goto label_0x30bacc;
    goto label_0x30baec;

label_0x30bacc: ;
    r1 = hook_or_fn_0x30f548(0, &local_0x8);

label_0x30baec: ;
    return (arg0[0x30][0x10])(arg0[0x30], r1, 0);
    return 0;
}

// [0x30c460..0x30cbf8] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x30c460(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x100, local_0x118, local_0x130, local_0x1b0, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x30c4ec;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"data");
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, @"data", v30);
    if (!(r5 & 1)) goto label_0x30c4f4;
    r6 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"data");
    goto label_0x30c4fc;

label_0x30c4ec: ;
    goto label_0x30c500;
    r7 = hook_or_fn_0x312ca0(arg1, @[@"aweme_list", @"awemes"]);
    if (!arg2) goto label_0x30c530;
    goto label_0x30cae4;
    r8 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r7, r8);
    if (!(r9 & 1)) goto label_0x30cac4;
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r11 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r12 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x130, 16);
    if (!r12) goto label_0x30ca18;

label_0x30c5b4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x30c5cc;
    r13 = DYCallSDK(objc_enumerationMutation, r7);

label_0x30c5cc: ;
    r14 = hook_or_fn_0x312ca0(v8[0], @[@"aweme_id", @"itemID"]);
    r15 = hook_or_fn_0x312d38(r14, @[@"aweme_id", @"itemID"]);
    r16 = hook_or_fn_0x312eb0(r15, @[@"aweme_id", @"itemID"]);
    if (!r16) goto label_0x30c994;
    r17 = hook_or_fn_0x312bd4(v8[0], @"author");
    r18 = hook_or_fn_0x313370(r17, @"author");
    r19 = hook_or_fn_0x312bd4(v8[0], @"video");
    r20 = hook_or_fn_0x312ca0(v8[0], @[@"desc", @"descriptionString"]);
    r21 = hook_or_fn_0x312d38(r20, @[@"desc", @"descriptionString"]);
    r22 = DYMsg(r21, @selector(length));
    if (r22 < 0x9c5) goto label_0x30c6d0;
    r23 = DYMsg(r21, @selector(substringToIndex:), 0x9c4);
    r24 = DYMsg(r23, @selector(stringByAppendingString:), @"…");

label_0x30c6d0: ;
    r25 = DYMsg(((r18 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r18)), @selector(objectForKeyedSubscript:), @"name");
    r26 = hook_or_fn_0x312d38(r25, @"name");
    r27 = DYMsg(((r18 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r18)), @selector(objectForKeyedSubscript:), @"avatar");
    r28 = hook_or_fn_0x312d38(r27, @"avatar");
    r29 = DYMsg(((r18 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r18)), @selector(objectForKeyedSubscript:), @"handle");
    r30 = hook_or_fn_0x312d38(r29, @"handle");
    r31 = DYMsg(((r18 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r18)), @selector(objectForKeyedSubscript:), @"uid");
    r32 = hook_or_fn_0x312d38(r31, @"uid");
    r33 = DYMsg(((r18 == 0) ? DYVal(NSDictionary0__struct ) : DYVal(r18)), @selector(objectForKeyedSubscript:), @"secUID");
    r34 = hook_or_fn_0x312d38(r33, @"secUID");
    r35 = hook_or_fn_0x312ca0(v8[0], @[@"create_time", @"createTime"], @"secUID");
    r36 = hook_or_fn_0x312dd4(r35, @[@"create_time", @"createTime"], @"secUID");
    r37 = DYMsg(@"https://www.douyin.com/video/", @selector(stringByAppendingString:), r15);
    r38 = hook_or_fn_0x312ca0(r19, @[@"cover", @"origin_cover"], r15);
    r39 = hook_or_fn_0x313b08(r38, @[@"cover", @"origin_cover"], r15);
    r40 = hook_or_fn_0x312ca0(v8[0], @[@"aweme_type", @"awemeType"], r15);
    r41 = hook_or_fn_0x312dd4(r40, @[@"aweme_type", @"awemeType"], r15);
    r42 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xb8), &local_0x1b0, 11);
    goto label_0x30c998;

label_0x30c994: ;
    if (!0) goto label_0x30caf4;
    r43 = DYMsg(0, @selector(objectForKeyedSubscript:), @"id");
    r44 = DYMsg(r36, @selector(containsObject:), r43);
    if ((r44 & 1)) goto label_0x30c9f8;
    r45 = DYMsg(0, @selector(objectForKeyedSubscript:), @"id");
    r46 = DYMsg(r36, @selector(addObject:), r45);
    r47 = DYMsg(r10, @selector(addObject:), 0);
    if ((0 + 1) < r12) goto label_0x30c5bc;
    r48 = DYMsg(r38, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x130, 16);
    if (r48) goto label_0x30c5b4;
    r49 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"max_cursor");
    r50 = hook_or_fn_0x312dd4(r49, @"max_cursor", &local_0x130);
    r51 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"has_more");
    r52 = hook_or_fn_0x312dd4(r51, @"has_more", &local_0x130);
    if (!r52) goto label_0x30ca98;
    r53 = DYMsg(r52, @selector(boolValue));
    if (!r53) goto label_0x30cb28;
    if (!r50) goto label_0x30ca98;
    r54 = DYMsg(r50, @selector(isEqual:), g_data_0x76b708);
    if (!r54) goto label_0x30cb28;

label_0x30ca98: ;
    r55 = hook_or_fn_0x313cb0(502, @"喜欢列表分页暂不可用，保留上次基线。");
    return (g_data_0x76b710[0x10])(g_data_0x76b710, 0, r55);
    goto label_0x30cbb4;

label_0x30cac4: ;
    r56 = hook_or_fn_0x313cb0(502, @"喜欢列表暂不可读，保留上次记录。");
    return (r55[0x28][0x10])(r55[0x28], 0, r56);
    if (r48) goto label_0x30cbd0;
    goto label_0x30cbcc;

label_0x30caf4: ;
    r57 = hook_or_fn_0x313cb0(502, @"喜欢作品资料不完整，保留上次基线。");
    return (v8[0x28][0x10])(v8[0x28], 0, r57);
    goto label_0x30cbbc;

label_0x30cb28: ;
    if (r38) goto label_0x30cb54;

label_0x30cb54: ;
    r58 = DYMsg(r57, @selector(boolValue));
    r59 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r58);
    r60 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x118, &local_0x100, 3);
    return (r55[0x28][0x10])(r55[0x28], r60, 0, &local_0x100);

label_0x30cbb4: ;

label_0x30cbcc: ;
    if (stack_chk_guard != v8) goto label_0x30cbf4;
    return r55[0x28];

label_0x30cbf4: ;

label_0x30c4f4: ;
label_0x30c4fc: ;
label_0x30c500: ;
label_0x30c530: ;
label_0x30c5bc: ;
label_0x30c998: ;
label_0x30c9f8: ;
label_0x30ca18: ;
label_0x30cae4: ;
label_0x30cbbc: ;
label_0x30cbd0: ;
    return (DYVal)DYVal();
}

// [0x30cbf8..0x30cc60]
DYVal hook_or_fn_0x30cbf8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!arg2) goto label_0x30cc20;
    goto label_0x30cc3c;

label_0x30cc20: ;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"users");

label_0x30cc3c: ;
    r2 = (arg0[0x20][0x10])(arg0[0x20], r1, arg2);
    if (arg2) goto label_0x30cc50;
    return arg1;

label_0x30cc50: ;
    return (DYVal)DYVal();
}

// [0x30cc60..0x30cf94] // GlobalBlock struct @ 0x747088 | Refs: AWEIMUserDBManager, HTSServiceCenter, NSArray
DYVal __global_block_invoke_0x30cc60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x88, local_0xc0;
    DYVal stack_chk_guard, v29, v8, w1;
    r1 = DYMsg(@[@"sharedInstance", @"defaultManager", @"manager"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe8), 16);
    if (!r1) goto label_0x30cd14;

label_0x30ccc8: ;

label_0x30cccc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x30ccdc;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"sharedInstance", @"defaultManager", @"manager"]);

label_0x30ccdc: ;
    r3 = hook_or_fn_0x31301c(DYCallSDK(NSClassFromString, @"AWEIMUserDBManager"), v8[0], NSArray0__struct);
    if (r3) goto label_0x30cd90;
    if ((0 + 1) < r1) goto label_0x30cccc;
    r4 = DYMsg(@[@"sharedInstance", @"defaultManager", @"manager"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, (v29 - 0xe8), 16);
    if (r4) goto label_0x30ccc8;

label_0x30cd14: ;
    r5 = hook_or_fn_0x31301c(DYCallSDK(NSClassFromString, @"HTSServiceCenter"), @"defaultCenter", NSArray0__struct);
    if (!DYCallSDK(NSClassFromString, @"AWEIMUserDBManager")) goto label_0x30cd80;
    r6 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 1);
    r7 = hook_or_fn_0x31301c(r5, @"getService:", r6, 1);
    if (r7) goto label_0x30cd88;
    r8 = DYMsg(DYCallSDK(NSClassFromString, @"AWEIMUserDBManager"), @selector(new));
    if (!r8) goto label_0x30cf48;

label_0x30cd90: ;
    r9 = hook_or_fn_0x21179c();
    r10 = hook_or_fn_0x211e74(r9);
    r11 = (DYVal(&local_0x88[0x10]))(&local_0x88);
    if (!(r11 & 1)) goto label_0x30cee0;
    r12 = DYCallSDK(dispatch_get_global_queue, 25, 0);
    r13 = DYCallSDK(dispatch_async, r12, &local_0x0);
    goto label_0x30cf08;

label_0x30cee0: ;
    r14 = hook_or_fn_0x313cb0(-999, @"联系人仍在切换账号，请稍后刷新。");
    return (v8)(arg1, 0, r14);
    if (stack_chk_guard != v8) goto label_0x30cf74;
    return 0;

label_0x30cf48: ;
    r15 = hook_or_fn_0x313cb0(503, @"当前抖音版本的联系人服务不可用。");
    return (v8)(arg1, 0, r15);
    goto label_0x30cf24;

label_0x30cf74: ;
    if (w1 != 1) goto label_0x30cf90;
    r16 = DYCallSDK(objc_begin_catch);
    r17 = DYCallSDK(objc_end_catch, r16);
    goto label_0x30cd88;

label_0x30cf90: ;
    r18 = __Unwind_Resume();

label_0x30cd80: ;
label_0x30cd88: ;
label_0x30cf08: ;
label_0x30cf24: ;
    return (DYVal)DYVal();
}

// [0x30cf94..0x30d008]
DYVal hook_or_fn_0x30cf94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x312bd4(arg0[0x20], @"currentDataBaseUid", arg2, arg3);
    r2 = hook_or_fn_0x312d38(r1, @"currentDataBaseUid", arg2, arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x30cff4;
    r4 = DYMsg(r2, @selector(isEqual:), arg0[0x28]);
    if (!r4) goto label_0x30cff4;
    r5 = hook_or_fn_0x211eb8(r4, @"currentDataBaseUid", arg0[0x28], arg3);
    goto label_0x30cff8;

label_0x30cff4: ;
    return 0;

label_0x30cff8: ;
    return (DYVal)DYVal();
}

// [0x30d008..0x30d0d0] // Refs: NSArray
DYVal hook_or_fn_0x30d008(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg1, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x30d03c;
    r3 = DYMsg(arg1, @selector(copy));
    goto label_0x30d040;

label_0x30d03c: ;
    r4 = DYCallSDK(dispatch_get_global_queue, 25, 0);
    r5 = DYCallSDK(dispatch_async, r4, &local_0x8);
    return arg1;

label_0x30d040: ;
    return (DYVal)DYVal();
}

// [0x30d0d0..0x30d2b4] // Refs: NSArray, NSNumber
DYVal hook_or_fn_0x30d0d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x50, local_0x8;
    DYVal cond, stack_chk_guard, v30;
    return (arg0[0x28][0x10])(arg0[0x28], v30, arg2, arg3);
    if (!arg0[0x28]) goto label_0x30d14c;
    r1 = hook_or_fn_0x31301c(arg0[0x20], @"localContactList", NSArray0__struct, arg3);
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, NSArray0__struct, arg3);
    r4 = DYMsg(((cond != 0) ? DYVal(r1 ) : DYVal(0)), @selector(count));
    if (!r4) goto label_0x30d154;
    r5 = DYMsg(((cond != 0) ? DYVal(r1 ) : DYVal(0)), @selector(copy));
    goto label_0x30d214;

label_0x30d14c: ;
    goto label_0x30d220;

label_0x30d154: ;
    r6 = hook_or_fn_0x312f84(arg0[0x20], @"localContactListWithReadScene:", "@", "q");
    if (!r6) goto label_0x30d20c;

label_0x30d17c: ;
    if (0 == 7) goto label_0x30d20c;
    r7 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), 0);
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 1);
    r9 = hook_or_fn_0x31301c(arg0[0x20], @"localContactListWithReadScene:", r8, 1);
    r10 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, r8, 1);
    if (!(r11 & 1)) goto label_0x30d200;
    r12 = DYMsg(r9, @selector(count));
    if (r12) goto label_0x30d29c;

label_0x30d200: ;
    goto label_0x30d17c;
    r13 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8);
    if (stack_chk_guard != stack_chk_guard) goto label_0x30d2b0;
    return r9;
    r14 = DYMsg(r9, @selector(copy));
    goto label_0x30d214;

label_0x30d2b0: ;

label_0x30d20c: ;
label_0x30d214: ;
label_0x30d220: ;
label_0x30d29c: ;
    return (DYVal)DYVal();
}

// [0x30d2b4..0x30d2dc]
DYVal hook_or_fn_0x30d2b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    return __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
}

// [0x30d2dc..0x30d454] // Refs: NSArray
DYVal hook_or_fn_0x30d2dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal stack_chk_guard, v20, v21, v29, v8;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    if (!(arg0[0x30] & 1)) goto label_0x30d3ec;
    r1 = DYMsg(arg0[0x20], @selector(count));
    if (r1) goto label_0x30d424;
    r2 = hook_or_fn_0x312f84(arg0[0x28], @"localContactListWithReadScene:completion:", "v", "q@");
    if (!r2) goto label_0x30d424;
    r3 = DYMsg(&local_0x8, @selector(copy));
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x38), 2);
    r5 = hook_or_fn_0x31301c(v20, @"localContactListWithReadScene:completion:", r4, 2);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x30d450;
    return v21;

label_0x30d3ec: ;
    r6 = hook_or_fn_0x313cb0(-999, @"联系人读取已暂停。");
    return (r3[0x38][0x10])(r3[0x38], 0, r6);
    if (stack_chk_guard != r3[0x38][0x10]) goto label_0x30d450;
    return r6;

label_0x30d424: ;
    if (stack_chk_guard != v8) goto label_0x30d450;
    return (r6[0x40][0x10])(r6[0x40], r6[0x20], r6[0x40][0x10]);

label_0x30d450: ;
    return (DYVal)DYVal();
}

// [0x30d454..0x30d4d0]
DYVal hook_or_fn_0x30d454(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYCallSDK(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;
}

// [0x30d4d0..0x30d4f4]
DYVal hook_or_fn_0x30d4d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    return __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
}

// [0x30d4f4..0x30d54c]
DYVal hook_or_fn_0x30d4f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    if (!(arg0[0x30] & 1)) goto label_0x30d528;
    if (arg0[0x20]) goto label_0x30d51c;

label_0x30d51c: ;
    return (v0[0x10])(v0[0x10]);

label_0x30d528: ;
    r1 = hook_or_fn_0x313cb0(-999, @"联系人读取已暂停。");
    return (arg0[0x38][0x10])(arg0[0x38], 0, r1);
    return r1;
}

// [0x30d54c..0x30da50] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x30d54c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x100, local_0x30, local_0x40, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    return (arg0[0x38][0x10])(arg0[0x38], v30, arg2, arg3);
    if (!(arg0[0x38] & 1)) goto label_0x30d584;
    r1 = DYMsg(arg0[0x20], @selector(count));
    if (!r1) goto label_0x30d5b0;
    goto label_0x30d76c;

label_0x30d584: ;
    r2 = hook_or_fn_0x313cb0(-999, @"联系人读取已暂停。");
    return (arg0[0x40][0x10])(arg0[0x40], 0, r2);
    if (stack_chk_guard != arg0[0x40][0x10]) goto label_0x30da4c;
    return r2;
    r3 = hook_or_fn_0x312f84(r2[0x28], @"fetchFriendAndFollowedUsersWithLimits:readScene:", "@", "qq");
    if (!r3) goto label_0x30d73c;
    r4 = DYMsg(@[@(0x801e10), @(9007199261256542), @(0x801e40)], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xe0), 16);
    if (!r4) goto label_0x30d730;

label_0x30d60c: ;

label_0x30d610: ;
    if ((*DYVal(v8)) == (*arg0[0x40][0x10])) goto label_0x30d628;
    r5 = DYCallSDK(objc_enumerationMutation, @[@(0x801e10), @(9007199261256542), @(0x801e40)]);

label_0x30d628: ;
    r6 = DYMsg(@[@(9007199261256542), @(9007199261256542)], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x40, 16);
    if (!r6) goto label_0x30d700;

label_0x30d658: ;

label_0x30d65c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x30d674;
    r7 = DYCallSDK(objc_enumerationMutation, @[@(9007199261256542), @(9007199261256542)]);

label_0x30d674: ;
    r8 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x30, 2);
    r9 = hook_or_fn_0x31301c(r2[0x28], @"fetchFriendAndFollowedUsersWithLimits:readScene:", r8, 2);
    r10 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, r8, 2);
    if (!(r11 & 1)) goto label_0x30d6d8;
    r12 = DYMsg(r9, @selector(count));
    if (r12) goto label_0x30d744;
    if ((0 + 1) < r6) goto label_0x30d65c;
    r13 = DYMsg(@[@(9007199261256542), @(9007199261256542)], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x40, 16);
    if (r13) goto label_0x30d658;

label_0x30d700: ;
    if ((v8[0] + 1) < v8) goto label_0x30d610;
    r14 = DYMsg(@[@(0x801e10), @(9007199261256542), @(0x801e40)], @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xe0), 16);
    if (r14) goto label_0x30d60c;
    goto label_0x30d74c;

label_0x30d73c: ;
    goto label_0x30d754;
    r15 = DYMsg(r9, @selector(copy));
    if (r15) goto label_0x30d764;

label_0x30d76c: ;
    if (!r2[0x20]) goto label_0x30d9f4;
    return (r2[0x38][0x10])(r2[0x38]);
    if (!r2[0x38]) goto label_0x30d9f4;
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r17 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r18 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r19 = DYMsg(r2[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r19) goto label_0x30d984;

label_0x30d7f8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x30d808;
    r20 = DYCallSDK(objc_enumerationMutation, r2[0x20]);

label_0x30d808: ;
    r21 = hook_or_fn_0x313370(v8[0]);
    if (!r21) goto label_0x30d8ac;
    r22 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"uid");
    r23 = DYMsg(r22, @selector(isEqual:), r2[0x30]);
    if (!r23) goto label_0x30d850;

label_0x30d848: ;
    goto label_0x30d8ac;
    r24 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"uid");
    r25 = DYMsg(r18, @selector(containsObject:), r24);
    if ((r25 & 1)) goto label_0x30d8ac;
    r26 = hook_or_fn_0x312bd4(v8[0], @"blockStatus", r24);
    r27 = hook_or_fn_0x312dd4(r26, @"blockStatus", r24);
    r28 = DYMsg(r27, @selector(boolValue));
    if (!(r28 & 1)) goto label_0x30d8bc;
    if ((0 + 1) < r19) goto label_0x30d7fc;
    goto label_0x30d974;
    r29 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"uid");
    r30 = DYMsg(r18, @selector(addObject:), r29);
    r31 = DYMsg(r16, @selector(addObject:), r21);
    r32 = hook_or_fn_0x312bd4(v8[0], @"followStatus", r21);
    r33 = hook_or_fn_0x312dd4(r32, @"followStatus", r21);
    r34 = DYMsg(r33, @selector(integerValue));
    if (r34 != 2) goto label_0x30d968;
    r35 = hook_or_fn_0x312bd4(v8[0], @"followerStatus", r21);
    r36 = hook_or_fn_0x312dd4(r35, @"followerStatus", r21);
    r37 = DYMsg(r36, @selector(integerValue));
    if (r37 != 1) goto label_0x30d8ac;
    r38 = DYMsg(r17, @selector(addObject:), r21);
    goto label_0x30d8ac;
    goto label_0x30d848;

label_0x30d974: ;
    r39 = DYMsg(r2[0x20], @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r39) goto label_0x30d7f8;
    r40 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x100, &local_0xc0, 2);
    if (!r40) goto label_0x30d9f8;
    goto label_0x30da1c;

label_0x30d9f4: ;

label_0x30d9f8: ;
    r41 = hook_or_fn_0x313cb0(502, @"联系人尚未就绪，可先打开抖音消息页，再返回刷新。");

label_0x30da1c: ;
    return (r40[0x40][0x10])(r40[0x40], 0, r41);
    if (!1) goto label_0x30da30;
    if (stack_chk_guard != r40[0x40][0x10]) goto label_0x30da4c;
    return r2[0x20];

label_0x30da4c: ;

label_0x30d5b0: ;
label_0x30d6d8: ;
label_0x30d730: ;
label_0x30d744: ;
label_0x30d74c: ;
label_0x30d754: ;
label_0x30d764: ;
label_0x30d7fc: ;
label_0x30d850: ;
label_0x30d8ac: ;
label_0x30d8bc: ;
label_0x30d968: ;
label_0x30d984: ;
label_0x30da30: ;
    return (DYVal)DYVal();
}

// [0x30da50..0x30dd20] // Refs: NSArray, NSError
DYVal hook_or_fn_0x30da50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x20, local_0x60, local_0x80;
    DYVal stack_chk_guard, v0, v10, v8, v9;
    r1 = DYMsg(objc_getClass("NSError"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x30dce0;

label_0x30da98: ;
    if (!arg0) goto label_0x30dcf0;
    if (v9 > 3) goto label_0x30dcf0;
    r3 = DYMsg(arg0, @selector(code));
    r4 = DYMsg(v10[0xba0], @selector(numberWithInteger:), r3);
    r5 = DYMsg(arg0, @selector(userInfo));
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"status_code");
    r7 = DYMsg(arg0, @selector(userInfo));
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"statusCode");
    r9 = DYMsg(arg0, @selector(userInfo));
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"httpStatus");
    r11 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x60, 4);
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (!r12) goto label_0x30dc80;

label_0x30dbb8: ;
    if (@selector(instances) == @selector(iconOnlyMode)) goto label_0x30dbd4;
    r13 = DYCallSDK(objc_enumerationMutation, r11);
    r14 = DYCallSDK(objc_opt_respondsToSelector, @selector(instances)[0], @selector(integerValue));
    if (!(r14 & 1)) goto label_0x30dc20;
    r15 = DYMsg(@selector(instances)[0], @selector(integerValue));
    if ((r15 - 0x191) != 28) goto label_0x30dc2c;
    if (r15 != -0x3e7) goto label_0x30dc24;
    goto label_0x30dc30;

label_0x30dc20: ;

label_0x30dc24: ;
    goto label_0x30dc30;

label_0x30dc2c: ;

label_0x30dc30: ;
    if ((v0 - 0x191) > 28) goto label_0x30dc50;
    if ((v0 - 0x191) != 28) goto label_0x30dce8;

label_0x30dc50: ;
    if (v0 == -0x3e7) goto label_0x30dce8;
    if ((0 + 1) < r12) goto label_0x30dbc8;
    r16 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x20, &local_0x80, 16);
    if (r16) goto label_0x30dbb8;
    r17 = DYMsg(arg0, @selector(userInfo));
    r18 = DYMsg(r17, @selector(objectForKeyedSubscript:), &local_0x20);
    r19 = DYMsg(objc_getClass("NSError"), @selector(class));
    r20 = DYCallSDK(objc_opt_isKindOfClass, r18, r19, &local_0x20, &local_0x80);
    goto label_0x30da98;

label_0x30dce0: ;
    goto label_0x30dcf8;
    if (stack_chk_guard != v8) goto label_0x30dd1c;
    return v0;

label_0x30dd1c: ;

label_0x30dbc8: ;
label_0x30dbd4: ;
label_0x30dc80: ;
label_0x30dce8: ;
label_0x30dcf0: ;
label_0x30dcf8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778RadarApi

@implementation DY778RadarApi

// [0x30bb08..0x30bb1c]
+ (void)profile:(id)profile owner:(id)owner completion:(id /* block */)completion {
    hook_or_fn_0x30b8e0(profile, 0, owner, completion);
    return;
}

// [0x30bb1c..0x30bb2c]
+ (void)resolveHandle:(id)resolveHandle owner:(id)owner completion:(id /* block */)completion {
    DYMsg(self, @selector(resolveInput:mode:owner:completion:), resolveHandle, 0, owner, completion);
    return;
}

// [0x30bb2c..0x30c00c]
+ (void)resolveInput:(id)resolveInput mode:(NSInteger)mode owner:(id)owner completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x20, local_0x28, local_0x30;
    DYVal stack_chk_guard, v0, w1;
    r1 = DYMsg(objc_getClass("DY778RadarLookupRequest"), @selector(new));
    r2 = hook_or_fn_0x21179c(r1, resolveInput, mode);
    r3 = DYMsg(r1, @selector(setAccount:), r2);
    r4 = hook_or_fn_0x211e74(r2, r2, mode);
    r5 = DYMsg(r1, @selector(setAccountGeneration:), r4);
    r6 = DYMsg(r1, @selector(setOwner:), owner);
    r7 = DYMsg(r1, @selector(setCompletion:), completion);
    r8 = hook_or_fn_0x312d38(resolveInput, completion, mode);
    r9 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r10 = DYMsg(r8, @selector(stringByTrimmingCharactersInSet:), r9);
    if (mode == 2) goto label_0x30bca8;
    if (mode == 1) goto label_0x30bc74;
    if (mode) goto label_0x30bcbc;
    r11 = DYMsg(r10, @selector(hasPrefix:), @"@");
    if (!r11) goto label_0x30bc28;
    r12 = DYMsg(r10, @selector(substringFromIndex:), 1);
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x30bcdc;
    r14 = DYMsg(r12, @selector(length));
    if (r14 > 64) goto label_0x30bcdc;
    r15 = hook_or_fn_0x30e2f8(r12, @"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789._-", 1, mode);
    if (!r15) goto label_0x30bcdc;
    r16 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x30, &local_0x28, 1);
    goto label_0x30bca0;

label_0x30bc74: ;
    r17 = hook_or_fn_0x30e288(r12);
    if (!r17) goto label_0x30bcfc;
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x30, &local_0x28, 1);

label_0x30bca0: ;
    goto label_0x30bd20;
    r19 = DYMsg(r12, @selector(length));
    if (!r19) goto label_0x30bcbc;
    r20 = DYMsg(r12, @selector(length));
    if (r20 <= 0x2000) goto label_0x30bde0;

label_0x30bcbc: ;
    r21 = hook_or_fn_0x313cb0(400, @"请选择查找方式并输入对应内容。");
    goto label_0x30bd18;

label_0x30bcdc: ;
    r22 = hook_or_fn_0x313cb0(400, @"请输入主页显示的完整抖音号，不是昵称。");
    goto label_0x30bd18;

label_0x30bcfc: ;
    r23 = hook_or_fn_0x313cb0(400, @"请输入 4 至 24 位数字的用户 UID。");

label_0x30bd18: ;
    if (!0) goto label_0x30bd64;
    r24 = DYMsg(r1, @selector(current));
    if (!(r24 & 1)) goto label_0x30bd64;
    if (!mode) goto label_0x30bd94;
    r25 = DYMsg(0, @selector(objectForKeyedSubscript:), @"uid");
    if (!r25) goto label_0x30bec8;
    goto label_0x30bef0;
    r26 = DYMsg(r1, @selector(finish:error:), 0, v0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x30bff0;
    return;

label_0x30bd94: ;
    r27 = DYMsg(0, @selector(objectForKeyedSubscript:), @"handle");
    r28 = DYMsg(r1, @selector(setHandle:), r27);
    r29 = DYMsg(DYCallSDK(NSClassFromString, @"AWESearchUserManager"), @selector(new));
    r30 = DYMsg(r1, @selector(setManager:), r29);
    r31 = DYMsg(r1, @selector(nativePage:), 0);
    goto label_0x30bd6c;

label_0x30bde0: ;
    r32 = DYMsg(objc_getClass("NSRegularExpression"), @selector(regularExpressionWithPattern:options:error:), @"https?://[^\\s<>\"']+", 1, 0);
    r33 = DYMsg(v0, @selector(length));
    r34 = DYMsg(r32, @selector(matchesInString:options:range:), v0, 0, 0);
    r35 = DYMsg(r34, @selector(count));
    if (r35 != 1) goto label_0x30befc;
    r36 = DYMsg(r34, @selector(firstObject));
    r37 = DYMsg(r36, @selector(range));
    r38 = DYMsg(v0, @selector(substringWithRange:), r37);
    r39 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"。，、；！!？?）)】]}>；;”’");
    r40 = DYMsg(r38, @selector(length));
    if (!r40) goto label_0x30bf24;
    r41 = DYMsg(r38, @selector(length));
    r42 = DYMsg(r38, @selector(characterAtIndex:), (r41 - 1));
    r43 = DYMsg(r39, @selector(characterIsMember:), r42);
    if (!r43) goto label_0x30bf24;
    r44 = DYMsg(r38, @selector(length));
    r45 = DYMsg(r38, @selector(substringToIndex:), (r44 - 1));
    goto label_0x30be80;

label_0x30bec8: ;
    r46 = DYMsg(r45, @selector(objectForKeyedSubscript:), @"secUID");
    if (((r46 == 0) & 1)) goto label_0x30bf8c;
    r47 = DYMsg(r1, @selector(profile:), r45);
    goto label_0x30bd6c;

label_0x30befc: ;
    r48 = hook_or_fn_0x313cb0(400, @"请粘贴一条主页分享链接，或包含该链接的分享文案。");
    goto label_0x30bfe4;

label_0x30bf24: ;
    r49 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r45);
    r50 = hook_or_fn_0x30e62c(r49, &local_0x20, r45);
    if (!r50) goto label_0x30bfd0;
    r51 = DYMsg(r50, @selector(mutableCopy));
    r52 = DYMsg(r49, @selector(absoluteString));
    r53 = DYMsg(r51, @selector(setObject:forKeyedSubscript:), r52, @"url");
    goto label_0x30bfd4;

label_0x30bf8c: ;
    r54 = DYMsg(r51, @selector(objectForKeyedSubscript:), @"url");
    r55 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r54);
    r56 = DYMsg(r1, @selector(link:), r55);
    goto label_0x30bd6c;

label_0x30bfd0: ;
    goto label_0x30bd20;

label_0x30bff0: ;
    if (w1 != 1) goto label_0x30c008;
    r57 = DYCallSDK(objc_begin_catch);
    r58 = DYCallSDK(objc_end_catch, r57);
    goto label_0x30bdd4;

label_0x30c008: ;
    r59 = __Unwind_Resume();

label_0x30bc28: ;
label_0x30bca8: ;
label_0x30bd20: ;
label_0x30bd64: ;
label_0x30bd6c: ;
label_0x30bdd4: ;
label_0x30be80: ;
label_0x30bef0: ;
label_0x30bfd4: ;
label_0x30bfe4: ;
    return;
}

// [0x30c00c..0x30c09c]
+ (void)friendsForOwner:(id)friendsForOwner completion:(id /* block */)completion {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r2 = DYMsg(r1, @selector(perform:owner:start:completion:), @"AWEIMUserDBManager.localContactList", friendsForOwner, __global_block_0x30cc60, &local_0x8);
    return;
}

// [0x30c09c..0x30c460]
+ (void)likes:(id)likes cursor:(id)cursor owner:(id)owner completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x10, local_0x40;
    DYVal stack_chk_guard, v0, v1;
    r1 = DYMsg(likes, @selector(objectForKeyedSubscript:), @"uid");
    r2 = hook_or_fn_0x312eb0(r1, @"uid", cursor);
    if (!(r2 & 1)) goto label_0x30c1ac;
    r3 = DYMsg(likes, @selector(objectForKeyedSubscript:), @"uid");
    r4 = hook_or_fn_0x30b0c8(r3, @"uid", cursor);
    r5 = hook_or_fn_0x312f34(r4, @"pageSize", @(9007199261256542), cursor);
    r6 = hook_or_fn_0x312f34(r4, @"count", @(9007199261256542), cursor);
    r7 = hook_or_fn_0x312f34(r4, @"maxCursor", cursor, cursor);
    r8 = hook_or_fn_0x312f34(r4, @"minCursor", @(9007199261256542), cursor);
    r9 = hook_or_fn_0x31301c(r4, @"likeRequestURL", NSArray0__struct, cursor);
    r10 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r11 = DYCallSDK(objc_opt_isKindOfClass, r9, r10, NSArray0__struct, cursor);
    if (!(r11 & 1)) goto label_0x30c1d4;
    r12 = DYMsg(r9, @selector(absoluteString));
    goto label_0x30c1e4;

label_0x30c1ac: ;
    r13 = hook_or_fn_0x313cb0(400, @"账号标识无效，请重新添加。");
    (completion[0x10])(completion, 0, r13);
    return;
    goto label_0x30c438;

label_0x30c1d4: ;
    r14 = hook_or_fn_0x312d38(r9);

label_0x30c1e4: ;
    r15 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), v0);
    r16 = DYMsg(r15, @selector(scheme));
    r17 = DYMsg(r16, @selector(isEqualToString:), @"https");
    if (!(r17 & 1)) goto label_0x30c244;
    r18 = DYMsg(r15, @selector(host));
    r19 = DYMsg(r18, @selector(length));
    if (!r19) goto label_0x30c248;
    goto label_0x30c274;

label_0x30c248: ;
    r20 = DYMsg(v0, @selector(hasPrefix:), @"/aweme/");
    r21 = hook_or_fn_0x30abc0(((r20 != 0) ? DYVal(v0 ) : DYVal(@"/aweme/v1/aweme/favorite/")), @"/aweme/");
    r22 = DYMsg(cursor, @selector(longLongValue));
    r23 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (r22 == 0));
    r24 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 1);
    r25 = hook_or_fn_0x31301c(r13, @"paramsIsRefresh:", r24, 1);
    r26 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r25, r26, r24, 1);
    if (!(r27 & 1)) goto label_0x30c2f4;
    r28 = DYMsg(r25, @selector(mutableCopy));
    goto label_0x30c308;

label_0x30c2f4: ;
    r29 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));

label_0x30c308: ;
    r30 = DYMsg(likes, @selector(objectForKeyedSubscript:), @"uid");
    r31 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), r30, @"user_id");
    r32 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), @(9007199261256542), @"count");
    r33 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), cursor, @"max_cursor");
    r34 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), @(9007199261256542), @"min_cursor");
    r35 = DYMsg(likes, @selector(objectForKeyedSubscript:), @"secUID");
    r36 = hook_or_fn_0x312d38(r35, @"secUID", @"min_cursor");
    r37 = DYMsg(r36, @selector(length));
    if (!r37) goto label_0x30c3c4;
    r38 = DYMsg(likes, @selector(objectForKeyedSubscript:), @"secUID");
    r39 = DYMsg(v0, @selector(setObject:forKeyedSubscript:), r38, @"sec_user_id");
    r40 = DYMsg(objc_getClass("DY778RadarNetwork"), @selector(shared));
    r41 = DYMsg(r40, @selector(get:parameters:owner:completion:), r21, v0, owner, &local_0x10);
    if (stack_chk_guard != stack_chk_guard) goto label_0x30c45c;
    return;

label_0x30c45c: ;

label_0x30c244: ;
label_0x30c274: ;
label_0x30c3c4: ;
label_0x30c438: ;
    return;
}

@end
