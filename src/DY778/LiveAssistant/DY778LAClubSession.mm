// ============================================================================
//  DY778LAClubSession.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAClubSession : NSObject
//  Layout    : Binary Class @ 0x884d00 | Instance Size: 104 bytes
//  Members   : 14 ivars, 14 properties, 41 methods, 13 helper/hook funcs
//  Pref Keys : DYInsRemoveCommentSurvey
//  Class Refs: AWECommentPanelListSwiftImpl.CommentSurveySectionController, DY778LAClient, NSArray, NSDate, NSDictionary, NSMutableArray, NSMutableDictionary, NSNumber (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2961d8..0x296290] // Refs: NSDate
DYVal hook_or_fn_0x2961d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v25;
    r1 = DYMsg(*(arg0 + 0x20), @selector(hotPending));
    if (!r1) goto label_0x29627c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(hotGeneration));
    if (r2 != arg0[0x28]) goto label_0x29627c;
    if (arg2) goto label_0x29624c;
    r3 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r4 = DYMsg(r3, @selector(timeIntervalSince1970));
    if (arg0[0x30] != v25) goto label_0x29624c;
    r5 = DYMsg(*(arg0 + 0x20), @selector(applyRanksPreservingHot:), arg1);

label_0x29624c: ;
    r6 = DYMsg(arg2, @selector(localizedDescription));
    r7 = DYMsg(*(arg0 + 0x20), @selector(finishHot:message:), arg0[0x28], ((r6 == 0) ? DYVal(@"精确 TOP100 未覆盖当前房间，已读取房间人气" ) : DYVal(r6)));
    return arg1;

label_0x29627c: ;
    return (DYVal)DYVal();
}

// [0x296290..0x2963a0]
DYVal hook_or_fn_0x296290(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    r2 = hook_or_fn_0x295c5c(r1, arg1, @"uid", arg3);
    if (!(r2 & 1)) goto label_0x296328;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r4 = hook_or_fn_0x295c5c(r3, arg1, @"uid", arg3);
    if (!r4) goto label_0x29632c;
    r5 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    r6 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r7 = DYMsg(r5, @selector(isEqual:), r6);
    goto label_0x29637c;
    r8 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"sec");
    r9 = hook_or_fn_0x295c5c(r8, arg1, @"sec", arg3);
    if (!r9) goto label_0x296384;
    r10 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"sec");
    r11 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"sec");
    r12 = DYMsg(r10, @selector(isEqual:), r11);
    goto label_0x296388;

label_0x296384: ;
    return 0;

label_0x296328: ;
label_0x29632c: ;
label_0x29637c: ;
label_0x296388: ;
    return (DYVal)DYVal();
}

// [0x2963a0..0x296454]
DYVal hook_or_fn_0x2963a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x296434;

label_0x2963d4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2963e4;
    r2 = DYCallSDK(objc_enumerationMutation, arg2);
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r4 = hook_or_fn_0x295c5c(r3, (*DYVal(v8))[0]);
    if (!r4) goto label_0x296420;
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r6 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r5, (*DYVal(v8))[0]);
    if ((0 + 1) < r1) goto label_0x2963d8;
    r7 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r7) goto label_0x2963d4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x296450;
    return arg0;

label_0x296450: ;

label_0x2963d8: ;
label_0x2963e4: ;
label_0x296420: ;
label_0x296434: ;
    return (DYVal)DYVal();
}

// [0x296454..0x296508]
DYVal hook_or_fn_0x296454(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"fanClubTotal", @"clubChecked", @"clubScope", @"fanClubError", @"fanClubLoading", @"fanClubGuest"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x2964ec;

label_0x296490: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2964a0;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"fanClubTotal", @"clubChecked", @"clubScope", @"fanClubError", @"fanClubLoading", @"fanClubGuest"]);
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    if (!r3) goto label_0x2964d8;
    r4 = DYMsg(arg1, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r5 = DYMsg(arg0, @selector(setObject:forKeyedSubscript:), r4, (*DYVal(v8))[0]);
    if ((0 + 1) < r1) goto label_0x296494;
    r6 = DYMsg(@[@"fanClubTotal", @"clubChecked", @"clubScope", @"fanClubError", @"fanClubLoading", @"fanClubGuest"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r6) goto label_0x296490;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x296504;
    return arg0;

label_0x296504: ;

label_0x296494: ;
label_0x2964a0: ;
label_0x2964d8: ;
label_0x2964ec: ;
    return (DYVal)DYVal();
}

// [0x296508..0x2968a4]
DYVal hook_or_fn_0x296508(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v2, v8, w8;
    r1 = DYMsg(arg1, @selector(mutableCopy));
    if (!arg0[0x20]) goto label_0x296570;
    r2 = DYMsg(arg0[0x20], @selector(localizedDescription));
    r3 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r2, @"error");
    r4 = hook_or_fn_0x295c00(arg0[0x20], arg1, r2, @"error");
    if (!r4) goto label_0x296888;
    goto label_0x296884;
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r6 = hook_or_fn_0x295c5c(r5, arg1, @"uid", @"roomNeedsLogin");
    if (!r6) goto label_0x2965c8;
    r7 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"uid");
    r8 = hook_or_fn_0x295c5c(r7, arg1, @"uid", @"roomNeedsLogin");
    if (!r8) goto label_0x2965c0;
    r9 = hook_or_fn_0x296290(arg1, arg0[0x28], @"uid", @"roomNeedsLogin");
    if (!r9) goto label_0x29686c;

label_0x2965c0: ;
    if ((r2 & 1)) goto label_0x2965cc;
    goto label_0x29664c;

label_0x2965c8: ;
    if (!r2) goto label_0x296650;

label_0x2965cc: ;
    r10 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"room");
    r11 = hook_or_fn_0x295c5c(r10, @"room");
    if (!r11) goto label_0x296644;
    r12 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"room");
    r13 = DYMsg(arg0[0x30], @selector(room));
    r14 = DYMsg(r12, @selector(isEqual:), r13);
    if (!(r6 & 1)) goto label_0x296634;
    if ((r14 & 1)) goto label_0x296654;
    goto label_0x296874;
    if (!(r6 & 1)) goto label_0x296650;

label_0x296654: ;
    r15 = hook_or_fn_0x2963a0(r1, arg0[0x28], @[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"]);
    r16 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"room");
    r17 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"room");
    r18 = DYMsg(r16, @selector(isEqual:), r17);
    if ((r18 & 1)) goto label_0x2966b4;
    r19 = DYMsg(r1, @selector(removeObjectsForKeys:), @[@"fanClubTotal", @"clubChecked", @"clubScope", @"fanClubError", @"fanClubLoading", @"fanClubGuest"]);

label_0x2966b4: ;
    r20 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"newFollowers");
    r21 = hook_or_fn_0x295c5c(r20, @"newFollowers");
    if (!r21) goto label_0x29670c;
    r22 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"newFollowers");
    r23 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r22, @"newFollowers");
    goto label_0x29671c;

label_0x29670c: ;
    if ((r18 & 1)) goto label_0x29671c;
    r24 = DYMsg(r1, @selector(removeObjectForKey:), @"newFollowers");

label_0x29671c: ;
    r25 = DYMsg(@[@"online", @"total", @"likes", @"live", @"checked", @"error", @"roomNeedsLogin", @"roomOwnerUID", @"roomOwnerSec", @"pkActive", @"pkChecked"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r25) goto label_0x296804;

label_0x296744: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x29675c;
    r26 = DYCallSDK(objc_enumerationMutation, @[@"online", @"total", @"likes", @"live", @"checked", @"error", @"roomNeedsLogin", @"roomOwnerUID", @"roomOwnerSec", @"pkActive", @"pkChecked"]);

label_0x29675c: ;
    r27 = DYMsg(v8[0], @selector(hasPrefix:), @"pk");
    if (w8 != 1) goto label_0x296798;
    r28 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"pkChecked");
    if (!r28) goto label_0x2967e4;

label_0x296798: ;
    r29 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), v8[0]);
    r30 = hook_or_fn_0x295c5c(r29, v8[0]);
    if (!r30) goto label_0x2967dc;
    r31 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), v8[0]);
    r32 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r31, v8[0]);
    goto label_0x2967e4;
    r33 = DYMsg(r1, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r25) goto label_0x296748;
    r34 = DYMsg(@[@"online", @"total", @"likes", @"live", @"checked", @"error", @"roomNeedsLogin", @"roomOwnerUID", @"roomOwnerSec", @"pkActive", @"pkChecked"], @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r34) goto label_0x296744;

label_0x296804: ;
    if (!r2) goto label_0x296828;
    r35 = DYMsg(arg0[0x30], @selector(room));
    goto label_0x296850;

label_0x296828: ;
    r36 = DYMsg(r35[0x28], @selector(objectForKeyedSubscript:), @"room");

label_0x296850: ;
    r37 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), v2, @"room");
    goto label_0x296888;

label_0x296874: ;
    r38 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), @"主播或直播间已变化", @"error");
    if (stack_chk_guard != v8) goto label_0x2968a0;
    return r1;

label_0x2968a0: ;

label_0x296570: ;
label_0x296634: ;
label_0x296644: ;
label_0x29664c: ;
label_0x296650: ;
label_0x296748: ;
label_0x2967dc: ;
label_0x2967e4: ;
label_0x29686c: ;
label_0x296884: ;
label_0x296888: ;
    return (DYVal)DYVal();
}

// [0x2968a4..0x2969dc]
DYVal hook_or_fn_0x2968a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"room");
    r2 = DYMsg(r1, @selector(isEqual:), arg0[0x20]);
    if (!(r2 & 1)) goto label_0x2969a4;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r4 = DYMsg(r3, @selector(isEqual:), arg0[0x28]);
    if (!(r4 & 1)) goto label_0x2969a8;
    r5 = DYMsg(arg1, @selector(mutableCopy));
    r6 = DYMsg(@[@"fanClubTotal", @"clubChecked", @"clubScope", @"fanClubError", @"fanClubLoading", @"fanClubGuest"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r6) goto label_0x296990;

label_0x29692c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x29693c;
    r7 = DYCallSDK(objc_enumerationMutation, @[@"fanClubTotal", @"clubChecked", @"clubScope", @"fanClubError", @"fanClubLoading", @"fanClubGuest"]);
    r8 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    if (!r8) goto label_0x29697c;
    r9 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r10 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), r9, (*DYVal(v8))[0]);
    if ((0 + 1) < r6) goto label_0x296930;
    r11 = DYMsg(@[@"fanClubTotal", @"clubChecked", @"clubScope", @"fanClubError", @"fanClubLoading", @"fanClubGuest"], @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r11) goto label_0x29692c;
    r12 = DYMsg(r5, @selector(isEqual:), arg1);
    if (!r12) goto label_0x2969b4;
    goto label_0x2969bc;
    goto label_0x2969c0;
    r13 = DYMsg(r5, @selector(copy));
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2969d8;
    return r13;

label_0x2969d8: ;

label_0x296930: ;
label_0x29693c: ;
label_0x29697c: ;
label_0x296990: ;
label_0x2969a4: ;
label_0x2969a8: ;
label_0x2969b4: ;
label_0x2969bc: ;
label_0x2969c0: ;
    return (DYVal)DYVal();
}

// [0x2969dc..0x296a94]
DYVal hook_or_fn_0x2969dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"room");
    r2 = DYMsg(r1, @selector(isEqual:), arg0[0x20]);
    if (!(r2 & 1)) goto label_0x296a78;
    r3 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"pkChecked");
    r4 = DYMsg(r3, @selector(doubleValue));
    r5 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"pkChecked");
    r6 = DYMsg(r5, @selector(doubleValue));
    if (d8 > d9) goto label_0x296a7c;
    r7 = DYMsg(arg1, @selector(mutableCopy));
    r8 = hook_or_fn_0x2963a0(r7, arg0[0x28], @[@"pkActive", @"pkChecked"], arg3);
    goto label_0x296a84;
    return arg1;

label_0x296a78: ;
label_0x296a7c: ;
label_0x296a84: ;
    return (DYVal)DYVal();
}

// [0x296ad8..0x296b00]
DYVal hook_or_fn_0x296ad8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88bb70 != -1) goto label_0x296aec;
    return arg0;

label_0x296aec: ;
    return DYCallSDK(dispatch_once, 0x88bb70, __global_block_0x296b00);
}

// [0x296b00..0x296b64] // GlobalBlock struct @ 0x7455e0 | Refs: AWECommentPanelListSwiftImpl.CommentSurveySectionController
DYVal __global_block_invoke_0x296b00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    if (!DYCallSDK(NSClassFromString, @"AWECommentPanelListSwiftImpl.CommentSurveySectionController")) goto label_0x296b5c;
    r1 = DYCallSDK(class_getInstanceMethod, DYCallSDK(NSClassFromString, @"AWECommentPanelListSwiftImpl.CommentSurveySectionController"), @selector(numberOfItems), arg2, arg3);
    if (!r1) goto label_0x296b5c;
    r2 = DYCallSDK(class_getSuperclass, DYCallSDK(NSClassFromString, @"AWECommentPanelListSwiftImpl.CommentSurveySectionController"), @selector(numberOfItems), arg2, arg3);
    return DYins_GatedHookMethod("DKCommentSurvey", DYCallSDK(NSClassFromString, @"AWECommentPanelListSwiftImpl.CommentSurveySectionController"), @selector(numberOfItems), &hook_or_fn_0x296b64);

label_0x296b5c: ;
    return v0;
}

// [0x296b64..0x296b9c] // Keys: DYInsRemoveCommentSurvey
DYVal hook_or_fn_0x296b64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DKPrefBool(@"DYInsRemoveCommentSurvey", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x296b88;
    return 0;

label_0x296b88: ;
    return (g_data_0x88e628)(arg0, arg1, g_data_0x88e628);
}

// [0x296b9c..0x296bf4] // GlobalBlock struct @ 0x7455a0 | Keys: DYInsRemoveCommentSurvey
DYVal __global_block_invoke_0x296b9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsRemoveCommentSurvey", @"移除评论区氛围评价", @"移除评论列表中「你对该视频下的评论氛围是否满意？」评价卡片，下方评论随之上移", arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x296bf4, @"移除评论列表中「你对该视频下的评论氛围是否满意？」评价卡片，下方评论随之上移", arg3);
    return r1;
}

// [0x296bf4..0x296c14] // GlobalBlock struct @ 0x7455c0 | Keys: DYInsRemoveCommentSurvey
DYVal __global_block_invoke_0x296bf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = DKPrefBool(@"DYInsRemoveCommentSurvey", arg1, arg2, arg3);
    if (!r1) goto label_0x296c0c;
    return hook_or_fn_0x296ad8(r1, arg1, arg2, arg3);

label_0x296c0c: ;
    return v0;
}

// [0x2980b4..0x2987e4] // Refs: NSArray, NSDate, NSDictionary, NSNumber
DYVal hook_or_fn_0x2980b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72;
    DYVal local_0x120, local_0x140, local_0x160, local_0x1e0, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v0, v29, v30, v8;
    double d0 = 0.0;
    if (!*(arg0 + 0x38)) goto label_0x2987b0;
    r1 = DYMsg(*(arg0 + 0x38), @selector(generation));
    if (arg0[0x48] != r1) goto label_0x2987b0;
    if (!*(arg0 + 0x40)) goto label_0x2987b0;
    r2 = DYMsg(*(arg0 + 0x38), @selector(active));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), arg0[0x20]);
    if (r3 != *(arg0 + 0x40)) goto label_0x2987b0;
    r4 = DYMsg(*(arg0 + 0x38), @selector(current));
    if (!(r4 & 1)) goto label_0x298170;
    r5 = DYMsg(*(arg0 + 0x38), @selector(room));
    r6 = hook_or_fn_0x2dad14(r5, arg1, arg0[0x20], v30);
    if (!r6) goto label_0x29817c;
    r7 = DYMsg(*(arg0 + 0x38), @selector(cancelRequests));
    goto label_0x2987b0;

label_0x298170: ;
    r8 = DYMsg(*(arg0 + 0x38), @selector(stop));
    goto label_0x2987b0;

label_0x29817c: ;
    r9 = DYMsg(v0, @selector(active));
    r10 = DYMsg(r9, @selector(removeObjectForKey:), arg0[0x20]);
    r11 = DYMsg(*(arg0 + 0x38), @selector(targets));
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), arg0[0x20]);
    if (!r12) goto label_0x2987b0;
    if (!arg2) goto label_0x298200;

label_0x2981d0: ;
    r13 = DYMsg(arg2, @selector(localizedDescription));
    goto label_0x298650;

label_0x298200: ;
    r14 = hook_or_fn_0x2a1934(arg1);
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"data");
    r16 = hook_or_fn_0x2a1934(r15, @"data");
    r17 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"club_info");
    r18 = hook_or_fn_0x2a1934(r17, @"club_info");
    r19 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"status_code");
    r20 = hook_or_fn_0x2a19ac(r19, @"status_code");
    r21 = DYMsg(r20, @selector(isEqual:), @"0");
    if (!r21) goto label_0x2985e4;
    r22 = hook_or_fn_0x2a1c1c(arg0[0x20], @"0");
    if (!r22) goto label_0x2985f8;
    r23 = hook_or_fn_0x2a1c1c(r3, @"0");
    if (!r23) goto label_0x2985f4;
    r24 = DYMsg(r18, @selector(count));
    if (!r24) goto label_0x298618;
    r25 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 2);
    r26 = DYMsg(r25, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (!r26) goto label_0x298518;

label_0x298340: ;

label_0x298348: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x298358;
    r27 = DYCallSDK(objc_enumerationMutation, r25);

label_0x298358: ;
    r28 = DYMsg(@[@"room_id_str", @"room_id"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e0, 16);
    if (!r28) goto label_0x298424;

label_0x298388: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2983a4;
    r29 = DYCallSDK(objc_enumerationMutation, @[@"room_id_str", @"room_id"]);

label_0x2983a4: ;
    r30 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    if (!r30) goto label_0x2983fc;
    r31 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r32 = hook_or_fn_0x2a1c1c(r31, v8[0]);
    r33 = DYMsg(r32, @selector(isEqual:), arg0[0x20]);
    if (!r33) goto label_0x298608;

label_0x2983fc: ;
    if ((0 + 1) < r28) goto label_0x29838c;
    r34 = DYMsg(@[@"room_id_str", @"room_id"], @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x1e0, 16);
    if (r34) goto label_0x298388;
    r35 = DYMsg(@[@"anchor_id_str", @"anchor_id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (!r35) goto label_0x2984f0;

label_0x298448: ;
    if ((*DYVal(v8)) == (*DYVal(r28))) goto label_0x298464;
    r36 = DYCallSDK(objc_enumerationMutation, @[@"anchor_id_str", @"anchor_id"]);

label_0x298464: ;
    r37 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    if (!r37) goto label_0x2984c4;
    r38 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r39 = hook_or_fn_0x2a1c1c(r38, v8[0]);
    r40 = DYMsg(r39, @selector(isEqual:), r3);
    if (!r40) goto label_0x298608;

label_0x2984c4: ;
    if ((0 + 1) < r35) goto label_0x29844c;
    r41 = DYMsg(@[@"anchor_id_str", @"anchor_id"], @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x160, 16);
    if (r41) goto label_0x298448;

label_0x2984f0: ;
    if (((0 + 1) + 1) < v0) goto label_0x298348;
    r42 = DYMsg(r39, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (r42) goto label_0x298340;
    r43 = DYMsg(r18, @selector(objectForKeyedSubscript:), @"total_fans_count");
    r44 = hook_or_fn_0x2a19ac(r43, @"total_fans_count", (v29 - 0xe0));
    r45 = DYMsg(r44, @selector(length));
    if (!r45) goto label_0x2987d0;
    r46 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r47 = DYMsg(r46, @selector(timeIntervalSince1970));
    r48 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r49 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x140, &local_0x120, 4);
    goto label_0x2987d4;
    goto label_0x298624;
    goto label_0x298620;
    goto label_0x29861c;

label_0x298618: ;

label_0x29861c: ;

label_0x298620: ;

label_0x298624: ;
    if (!0) goto label_0x2981d0;
    r50 = DYMsg(*(arg0 + 0x38), @selector(state:loading:error:), arg0[0x20], 0, @"");
    if (!0) goto label_0x298674;
    goto label_0x29867c;
    r51 = DYMsg(r50, @selector(addEntriesFromDictionary:), 0);

label_0x29867c: ;
    r52 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r53 = DYMsg(r52, @selector(timeIntervalSince1970));
    r54 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), d0);
    r55 = DYMsg(r50, @selector(setObject:forKeyedSubscript:), r54, @"clubChecked");
    r56 = DYMsg(r50, @selector(copy));
    r57 = DYMsg(*(arg0 + 0x38), @selector(cache));
    r58 = DYMsg(r57, @selector(setObject:forKeyedSubscript:), r56, arg0[0x20]);
    if (!0) goto label_0x298790;
    r59 = DYMsg(*(arg0 + 0x38), @selector(failures));
    r60 = DYMsg(*(arg0 + 0x38), @selector(setFailures:), (r59 + 1));
    r61 = DYMsg(*(arg0 + 0x38), @selector(publish:key:), r50, arg0[0x20]);
    r62 = DYMsg(*(arg0 + 0x38), @selector(failures));
    if (r62 > 2) goto label_0x298784;
    r63 = DYMsg(arg2, @selector(code));
    if (r63 == 0x191) goto label_0x298784;
    r64 = DYMsg(arg2, @selector(code));
    if (r64 == 0x193) goto label_0x298784;
    r65 = DYMsg(arg2, @selector(code));
    if (r65 == 0x1ad) goto label_0x298784;
    r66 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"status_code");
    r67 = hook_or_fn_0x2a19ac(r66, @"status_code", arg0[0x20]);
    r68 = DYMsg(r67, @selector(isEqual:), @"20003");
    if (!r68) goto label_0x2987a4;

label_0x298784: ;
    r69 = DYMsg(*(arg0 + 0x38), @selector(pauseRequests));
    goto label_0x2987a4;

label_0x298790: ;
    r70 = DYMsg(v0, @selector(setFailures:), 0);
    r71 = DYMsg(*(arg0 + 0x38), @selector(publish:key:), r50, r66[0x20]);
    r72 = DYMsg(*(arg0 + 0x38), @selector(pump));
    if (stack_chk_guard != v8) goto label_0x2987e0;
    return arg1;

label_0x2987d0: ;
    goto label_0x298628;

label_0x2987e0: ;

label_0x29838c: ;
label_0x298424: ;
label_0x29844c: ;
label_0x298518: ;
label_0x2985e4: ;
label_0x2985f4: ;
label_0x2985f8: ;
label_0x298608: ;
label_0x298628: ;
label_0x298650: ;
label_0x298674: ;
label_0x2987a4: ;
label_0x2987b0: ;
label_0x2987d4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAClubSession

@implementation DY778LAClubSession

// [0x296c14..0x296ccc]
- (id)initWithRoom:(id)room {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAClubSession")), @selector(init));
    if (!r1) goto label_0x296cbc;
    r2 = hook_or_fn_0x2a1c1c(room, @selector(init), room);
    *(r1 + 0x18) = r2;
    r3 = hook_or_fn_0x191df0(r1[0x18], @selector(init), room);
    *(r1 + 0x20) = ((r3 == 0) ? DYVal(@"" ) : DYVal(r3));
    *(r1 + 0x48) = g_data_0x88e660;
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x28) = r4;
    r5 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x30) = r5;
    r6 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    *(r1 + 0x38) = r6;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    *(r1 + 0x40) = r7;
    return r1;

label_0x296cbc: ;
    return (id)DYVal();
}

// [0x296ccc..0x296d84]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(stopped));
    if (!(r1 & 1)) goto label_0x296cf0;
    goto label_0x296d78;

label_0x296cf0: ;
    r2 = DYMsg(0, @selector(room));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x296d70;
    r4 = DYMsg(0, @selector(account));
    r5 = hook_or_fn_0x191df0(r4);
    r6 = DYMsg(r4, @selector(isEqual:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if (!r6) goto label_0x296d60;
    r7 = DYMsg(0, @selector(revision));
    if (r7 != g_data_0x88e660) goto label_0x296d60;
    r8 = hook_or_fn_0x190cc4(@"liveAnalysis.enabled", ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    goto label_0x296d64;

label_0x296d60: ;
    goto label_0x296d74;

label_0x296d70: ;

label_0x296d78: ;
    return 0;

label_0x296d64: ;
label_0x296d74: ;
    return (BOOL)DYVal();
}

// [0x296d84..0x296e0c]
- (id)scope:(id)scope {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(account));
    r2 = DYMsg(self, @selector(revision));
    r3 = DYMsg(self, @selector(room));
    r4 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@:%lu:%@:%@");
    return r4;
}

// [0x296e0c..0x296f48]
- (BOOL)fresh:(id)fresh key:(id)key {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(r1, @selector(timeIntervalSince1970));
    r3 = DYMsg(fresh, @selector(objectForKeyedSubscript:), @"clubChecked");
    r4 = hook_or_fn_0x2a18cc(r3, v30, @"clubChecked", key);
    r5 = DYMsg(r4, @selector(doubleValue));
    r6 = DYMsg(fresh, @selector(objectForKeyedSubscript:), @"clubScope");
    r7 = DYMsg(self, @selector(scope:), key);
    r8 = DYMsg(r6, @selector(isEqual:), r7);
    if (!r8) goto label_0x296ee4;
    r9 = DYMsg(fresh, @selector(objectForKeyedSubscript:), @"fanClubGuest");
    r10 = DYMsg(r9, @selector(boolValue));
    if (!(r10 & 1)) goto label_0x296eec;
    goto label_0x296f2c;

label_0x296ee4: ;
    goto label_0x296f30;

label_0x296eec: ;
    r11 = DYMsg(fresh, @selector(objectForKeyedSubscript:), @"fanClubLoading");
    r12 = DYMsg(r11, @selector(boolValue));
    return 0;

label_0x296f2c: ;
label_0x296f30: ;
    return (BOOL)DYVal();
}

// [0x296f48..0x2970f8]
- (id)state:(id)state loading:(BOOL)loading error:(id)error {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x48, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(targets));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), state);
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"room");
    r4 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"uid");
    r5 = DYMsg(self, @selector(scope:), state);
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), loading);
    r7 = DYMsg(self, @selector(guest));
    r8 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r7);
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x48, &local_0x8, 8);
    r10 = DYMsg(r9, @selector(mutableCopy));
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2970f4;
    return r10;

label_0x2970f4: ;
    return (id)DYVal();
}

// [0x2970f8..0x297248]
- (void)publish:(id)publish key:(id)key {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(targets));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), key);
    if (!r2) goto label_0x297228;
    r3 = DYMsg(self, @selector(current));
    if (!r3) goto label_0x297228;
    r4 = DYMsg(publish, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r4) goto label_0x297224;

label_0x297160: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x297170;
    r5 = DYCallSDK(objc_enumerationMutation, publish);
    r6 = DYMsg(publish, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r7 = DYMsg(r2, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    r8 = DYMsg(r6, @selector(isEqual:), r7);
    if (!r8) goto label_0x2971c4;
    if ((0 + 1) < r4) goto label_0x297164;
    r9 = DYMsg(publish, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r9) goto label_0x297160;
    goto label_0x297224;
    r10 = DYMsg(r2, @selector(mutableCopy));
    r11 = DYMsg(r10, @selector(addEntriesFromDictionary:), publish);
    r12 = DYMsg(self, @selector(targets));
    r13 = DYMsg(r12, @selector(setObject:forKeyedSubscript:), r10, key);
    r14 = DYMsg(self, @selector(changed));
    if (!r14) goto label_0x297224;
    r15 = DYMsg(self, @selector(changed));
    (r15[0x10])(r15, publish, r10, key);
    return;
    if (stack_chk_guard != r15[0x10]) goto label_0x297244;
    return;

label_0x297244: ;

label_0x297164: ;
label_0x297170: ;
label_0x2971c4: ;
label_0x297224: ;
label_0x297228: ;
    return;
}

// [0x297248..0x297310]
- (void)cancelRequests {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(active));
    r2 = DYMsg(r1, @selector(allValues));
    r3 = DYMsg(self, @selector(active));
    r4 = DYMsg(r3, @selector(removeAllObjects));
    r5 = DYMsg(self, @selector(queue));
    r6 = DYMsg(r5, @selector(removeAllObjects));
    r7 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r7) goto label_0x2972f4;

label_0x2972c8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2972d8;
    r8 = DYCallSDK(objc_enumerationMutation, r2);
    r9 = DYMsg((*DYVal(v8))[0], @selector(cancel));
    if ((0 + 1) < r7) goto label_0x2972cc;
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x2972c8;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x29730c;
    return;

label_0x29730c: ;

label_0x2972cc: ;
label_0x2972d8: ;
label_0x2972f4: ;
    return;
}

// [0x297310..0x297454]
- (void)pauseRequests {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(queue));
    r2 = DYMsg(r1, @selector(mutableCopy));
    r3 = DYMsg(self, @selector(active));
    r4 = DYMsg(r3, @selector(allKeys));
    r5 = DYMsg(r2, @selector(addObjectsFromArray:), r4);
    r6 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r7 = DYMsg(r6, @selector(systemUptime));
    r8 = DYMsg(self, @selector(setRetryAfter:), r4);
    r9 = DYMsg(self, @selector(cancelRequests));
    r10 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r10) goto label_0x297438;

label_0x2973bc: ;
    if ((*DYVal(v8)) == ((*DYVal(0x404e000000000000)))) goto label_0x2973cc;
    r11 = DYCallSDK(objc_enumerationMutation, r2);
    r12 = DYMsg(self, @selector(targets));
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), (*DYVal(v8))[0]);
    if (!r13) goto label_0x297424;
    r14 = DYMsg(self, @selector(state:loading:error:), (*DYVal(v8))[0], 0, @"粉丝团人数读取暂缓，稍后重试");
    r15 = DYMsg(self, @selector(publish:key:), r14, (*DYVal(v8))[0]);
    if ((0 + 1) < r10) goto label_0x2973c0;
    r16 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r16) goto label_0x2973bc;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x297450;
    return;

label_0x297450: ;

label_0x2973c0: ;
label_0x2973cc: ;
label_0x297424: ;
label_0x297438: ;
    return;
}

// [0x297454..0x2977f4]
- (void)pump {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x0, local_0x50, local_0x58, local_0x60, local_0x88;
    DYVal stack_chk_guard, v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(pumping));
    if ((r1 & 1)) goto label_0x2977b0;
    r2 = DYMsg(self, @selector(guest));
    if ((r2 & 1)) goto label_0x2977b0;
    r3 = DYMsg(self, @selector(current));
    if (!r3) goto label_0x2977b0;
    r4 = DYMsg(self, @selector(room));
    r5 = hook_or_fn_0x2dad14(r4, v30);
    if ((r5 & 1)) goto label_0x2977b0;
    r6 = DYMsg(self, @selector(setPumping:), 1);

label_0x2974b0: ;
    r7 = DYMsg(self, @selector(active));
    r8 = DYMsg(r7, @selector(count));
    if (r8 > 1) goto label_0x2977a4;
    r9 = DYMsg(self, @selector(queue));
    r10 = DYMsg(r9, @selector(count));
    if (!r10) goto label_0x2977a0;
    r11 = DYMsg(self, @selector(current));
    if (!r11) goto label_0x2977a0;
    r12 = DYMsg(self, @selector(guest));
    if ((r12 & 1)) goto label_0x2977a0;
    r13 = DYMsg(self, @selector(room));
    r14 = hook_or_fn_0x2dad14(r13);
    if ((r14 & 1)) goto label_0x29779c;
    r15 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r16 = DYMsg(r15, @selector(systemUptime));
    r17 = DYMsg(self, @selector(retryAfter));
    if (((d8 < d0) & 1)) goto label_0x2977a8;
    r18 = DYMsg(self, @selector(queue));
    r19 = DYMsg(r18, @selector(firstObject));
    r20 = DYMsg(self, @selector(queue));
    r21 = DYMsg(r20, @selector(removeObjectAtIndex:), 0);
    r22 = DYMsg(self, @selector(targets));
    r23 = DYMsg(r22, @selector(objectForKeyedSubscript:), r19);
    if (!r23) goto label_0x297790;
    r24 = DYMsg(self, @selector(active));
    r25 = DYMsg(r24, @selector(objectForKeyedSubscript:), r19);
    if (!(r25 == 0)) goto label_0x297790;
    r26 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"room");
    r27 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"uid");
    r28 = DYMsg(objc_getClass("DY778LAClient"), @selector(new));
    r29 = DYMsg(self, @selector(active));
    r30 = DYMsg(r29, @selector(setObject:forKeyedSubscript:), r28, r19);
    r31 = DYMsg(self, @selector(generation));
    *&local_0x58 = /* weak */ self;
    *&local_0x50 = /* weak */ r28;
    r32 = DYMsg(r23, @selector(objectForKeyedSubscript:), @"sec");
    r33 = hook_or_fn_0x2a18cc(r32, r28, @"sec", r19);
    r34 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x88, &local_0x60, 5);
    r35 = DYMsg(r28, @selector(get:params:completion:), @"club", r34, &local_0x0);
    goto label_0x2974b0;
    r36 = DYMsg(self, @selector(setPumping:), 0);
    if (stack_chk_guard != &local_0x0) goto label_0x2977c0;
    return;

label_0x2977c0: ;
    goto label_0x2977e0;
    goto label_0x2977f0;
    r37 = __Unwind_Resume(&local_0x58);

label_0x297790: ;
label_0x29779c: ;
label_0x2977a0: ;
label_0x2977a4: ;
label_0x2977a8: ;
label_0x2977b0: ;
label_0x2977e0: ;
label_0x2977f0: ;
    return;
}

// [0x2977f4..0x297ec0]
- (void)updateAnchors:(id)updateAnchors force:(BOOL)force {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86;
    DYVal local_0x130, local_0x1b0, local_0x230, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x29798c;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r3 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r4 = DYMsg(updateAnchors, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf0), 16);
    if (!r4) goto label_0x2979a8;

label_0x297870: ;

label_0x297874: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x297884;
    r5 = DYCallSDK(objc_enumerationMutation, updateAnchors);

label_0x297884: ;
    r6 = hook_or_fn_0x2a1934(v8[0]);
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"room");
    r8 = hook_or_fn_0x2a1c1c(r7, @"room");
    r9 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"uid");
    r10 = hook_or_fn_0x2a1c1c(r9, @"uid");
    if (!r8) goto label_0x29795c;
    if (!r10) goto label_0x29795c;
    r11 = DYMsg(r8, @selector(stringByAppendingFormat:), @":%@");
    r12 = DYMsg(r2, @selector(objectForKeyedSubscript:), r11);
    if (r12) goto label_0x297948;
    r13 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), r6, r11);
    r14 = DYMsg(r3, @selector(addObject:), r11);
    r15 = DYMsg(r3, @selector(count));
    if (r15 == 0x65) goto label_0x297994;
    if ((0 + 1) < r4) goto label_0x297874;
    r16 = DYMsg(updateAnchors, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xf0), 16);
    if (r16) goto label_0x297870;
    goto label_0x2979a8;
    r17 = DYMsg(self, @selector(stop));
    goto label_0x297ea4;
    r18 = DYMsg(self, @selector(setTargets:), r2);
    r19 = DYMsg(self, @selector(account));
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x2979ec;
    r21 = DYMsg(self, @selector(room));
    r22 = hook_or_fn_0x2dad14(r21, r2, (v29 - 0xf0));
    goto label_0x2979f0;

label_0x2979f0: ;
    if ((force & 1)) goto label_0x297a10;
    r23 = DYMsg(self, @selector(guest));
    if (1 == r23) goto label_0x297a4c;
    r24 = DYMsg(self, @selector(generation));
    r25 = DYMsg(self, @selector(setGeneration:), (r24 + 1));
    r26 = DYMsg(self, @selector(cancelRequests));
    r27 = DYMsg(self, @selector(cache));
    r28 = DYMsg(r27, @selector(removeAllObjects));
    r29 = DYMsg(self, @selector(setRetryAfter:), (r24 + 1));
    r30 = DYMsg(self, @selector(setFailures:), 0);

label_0x297a4c: ;
    r31 = DYMsg(self, @selector(setGuest:), 1);
    r32 = DYMsg(self, @selector(active));
    r33 = DYMsg(r32, @selector(allKeys));
    r34 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (!r34) goto label_0x297b28;

label_0x297a94: ;

label_0x297a98: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x297aa8;
    r35 = DYCallSDK(objc_enumerationMutation, r33);

label_0x297aa8: ;
    r36 = DYMsg(r2, @selector(objectForKeyedSubscript:), v8[0]);
    if (r36) goto label_0x297b10;
    r37 = DYMsg(self, @selector(active));
    r38 = DYMsg(r37, @selector(objectForKeyedSubscript:), v8[0]);
    r39 = DYMsg(self, @selector(active));
    r40 = DYMsg(r39, @selector(removeObjectForKey:), v8[0]);
    r41 = DYMsg(r38, @selector(cancel));
    if ((0 + 1) < r34) goto label_0x297a98;
    r42 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x230, 16);
    if (r42) goto label_0x297a94;
    r43 = DYMsg(self, @selector(cache));
    r44 = DYMsg(r43, @selector(allKeys));
    r45 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (!r45) goto label_0x297bcc;

label_0x297b6c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x297b7c;
    r46 = DYCallSDK(objc_enumerationMutation, r44);

label_0x297b7c: ;
    r47 = DYMsg(r2, @selector(objectForKeyedSubscript:), v8[0]);
    if (r47) goto label_0x297bb4;
    r48 = DYMsg(self, @selector(cache));
    r49 = DYMsg(r48, @selector(removeObjectForKey:), v8[0]);
    if ((0 + 1) < r45) goto label_0x297b70;
    r50 = DYMsg(r44, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x1b0, 16);
    if (r50) goto label_0x297b6c;
    r51 = DYMsg(self, @selector(queue));
    r52 = DYMsg(r51, @selector(removeAllObjects));
    r53 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (!r53) goto label_0x297e80;

label_0x297c08: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x297c18;
    r54 = DYCallSDK(objc_enumerationMutation, r3);

label_0x297c18: ;
    r55 = DYMsg(self, @selector(current));
    if (!(r55 & 1)) goto label_0x297e90;
    if (!1) goto label_0x297c58;
    r56 = DYMsg(self, @selector(state:loading:error:), v8[0], 0, @"游客身份暂未读取粉丝团人数");
    r57 = DYMsg(self, @selector(publish:key:), r56, v8[0]);
    goto label_0x297e64;

label_0x297c58: ;
    r58 = DYMsg(self, @selector(active));
    r59 = DYMsg(r58, @selector(objectForKeyedSubscript:), v8[0]);
    if (r59) goto label_0x297e68;
    r60 = DYMsg(self, @selector(cache));
    r61 = DYMsg(r60, @selector(objectForKeyedSubscript:), v8[0]);
    r62 = DYMsg(r2, @selector(objectForKeyedSubscript:), v8[0]);
    if ((force & 1)) goto label_0x297db4;
    if (r61) goto label_0x297db4;
    r63 = DYMsg(self, @selector(fresh:key:), r62, v8[0]);
    if (!r63) goto label_0x297dd4;
    r64 = DYMsg(r62, @selector(objectForKeyedSubscript:), @"fanClubError");
    r65 = hook_or_fn_0x2a18cc(r64, @"fanClubError", v8[0]);
    r66 = DYMsg(self, @selector(state:loading:error:), v8[0], 0, r65);
    r67 = DYMsg(r62, @selector(objectForKeyedSubscript:), @"fanClubTotal");
    r68 = hook_or_fn_0x2a19ac(r67, @"fanClubTotal", 0);
    r69 = DYMsg(r66, @selector(setObject:forKeyedSubscript:), r68, @"fanClubTotal");
    r70 = DYMsg(r62, @selector(objectForKeyedSubscript:), @"clubChecked");
    r71 = DYMsg(r66, @selector(setObject:forKeyedSubscript:), r70, @"clubChecked");
    r72 = DYMsg(r66, @selector(copy));
    r73 = DYMsg(self, @selector(cache));
    r74 = DYMsg(r73, @selector(setObject:forKeyedSubscript:), r72, v8[0]);

label_0x297db4: ;
    if ((force & 1)) goto label_0x297ddc;
    r75 = DYMsg(self, @selector(fresh:key:), r72, v8[0]);
    if (!r75) goto label_0x297ddc;
    r76 = DYMsg(self, @selector(publish:key:), r72, v8[0]);
    goto label_0x297e5c;

label_0x297dd4: ;
    if (!(force & 1)) goto label_0x297db8;

label_0x297ddc: ;
    r77 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r78 = DYMsg(r77, @selector(systemUptime));
    r79 = DYMsg(self, @selector(retryAfter));
    r80 = DYMsg(self, @selector(state:loading:error:), v8[0], (d8 <= d9), ((d8 <= d9) ? DYVal(@"" ) : DYVal(@"粉丝团人数读取暂缓，稍后重试")));
    r81 = DYMsg(self, @selector(publish:key:), r80, v8[0]);
    if (d8 > d9) goto label_0x297e5c;
    r82 = DYMsg(self, @selector(queue));
    r83 = DYMsg(r82, @selector(addObject:), v8[0]);
    if ((0 + 1) < r53) goto label_0x297c0c;
    r84 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x130, 16);
    if (r84) goto label_0x297c08;
    r85 = DYMsg(self, @selector(pump));
    goto label_0x297e98;
    r86 = DYMsg(self, @selector(stop));
    if (stack_chk_guard != @"粉丝团人数读取暂缓，稍后重试") goto label_0x297ebc;
    return;

label_0x297ebc: ;

label_0x297948: ;
label_0x29795c: ;
label_0x29798c: ;
label_0x297994: ;
label_0x2979a8: ;
label_0x2979ec: ;
label_0x297a10: ;
label_0x297b10: ;
label_0x297b28: ;
label_0x297b70: ;
label_0x297bb4: ;
label_0x297bcc: ;
label_0x297c0c: ;
label_0x297db8: ;
label_0x297e5c: ;
label_0x297e64: ;
label_0x297e68: ;
label_0x297e80: ;
label_0x297e90: ;
label_0x297e98: ;
label_0x297ea4: ;
    return;
}

// [0x297ec0..0x297f1c]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(self, @selector(setStopped:), 1);
    r2 = DYMsg(self, @selector(generation));
    r3 = DYMsg(self, @selector(setGeneration:), (r2 + 1));
    r4 = DYMsg(self, @selector(cancelRequests));
    r5 = DYMsg(self, @selector(targets));
    r6 = DYMsg(r5, @selector(removeAllObjects));
    r7 = DYMsg(self, @selector(cache));
    r8 = DYMsg(r7, @selector(removeAllObjects));
    return;
}

// [0x297f1c..0x297fb4]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self[0x38], @selector(allValues));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (!r2) goto label_0x297f84;

label_0x297f58: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x297f68;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(cancel));
    if ((0 + 1) < r2) goto label_0x297f5c;
    r5 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x58, 16);
    if (r5) goto label_0x297f58;
    r6 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAClubSession")), @selector(dealloc));
    if (stack_chk_guard != 0x85e000) goto label_0x297fb0;
    return;

label_0x297fb0: ;

label_0x297f5c: ;
label_0x297f68: ;
label_0x297f84: ;
    return;
}

// [0x297fb4..0x297fb8]
- (id /* block */)changed {
    return self->_changed;
}

// [0x297fb8..0x297fbc]
- (void)setChanged:(id /* block */)changed {
    self->_changed = changed;
    return;
}

// [0x297fbc..0x297fc0]
- (id)room {
    return self->_room;
}

// [0x297fc0..0x297fc4]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x297fc4..0x297fc8]
- (id)account {
    return self->_account;
}

// [0x297fc8..0x297fcc]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x297fcc..0x297fd0]
- (id)targets {
    return self->_targets;
}

// [0x297fd0..0x297fec]
- (void)setTargets:(id)targets {
    self->_targets = targets;
    return;
}

// [0x297fec..0x297ff0]
- (id)cache {
    return self->_cache;
}

// [0x297ff0..0x29800c]
- (void)setCache:(id)cache {
    self->_cache = cache;
    return;
}

// [0x29800c..0x298010]
- (id)active {
    return self->_active;
}

// [0x298010..0x29802c]
- (void)setActive:(id)active {
    self->_active = active;
    return;
}

// [0x29802c..0x298030]
- (id)queue {
    return self->_queue;
}

// [0x298030..0x29804c]
- (void)setQueue:(id)queue {
    self->_queue = queue;
    return;
}

// [0x29804c..0x298050]
- (NSUInteger)revision {
    return self->_revision;
}

// [0x298050..0x298054]
- (void)setRevision:(NSUInteger)revision {
    self->_revision = revision;
    return;
}

// [0x298054..0x298058]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x298058..0x29805c]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x29805c..0x298060]
- (NSUInteger)failures {
    return self->_failures;
}

// [0x298060..0x298064]
- (void)setFailures:(NSUInteger)failures {
    self->_failures = failures;
    return;
}

// [0x298064..0x298068]
- (BOOL)stopped {
    return self->_stopped;
}

// [0x298068..0x29806c]
- (void)setStopped:(BOOL)stopped {
    self->_stopped = stopped;
    return;
}

// [0x29806c..0x298070]
- (BOOL)pumping {
    return self->_pumping;
}

// [0x298070..0x298074]
- (void)setPumping:(BOOL)pumping {
    self->_pumping = pumping;
    return;
}

// [0x298074..0x298078]
- (BOOL)guest {
    return self->_guest;
}

// [0x298078..0x29807c]
- (void)setGuest:(BOOL)guest {
    self->_guest = guest;
    return;
}

// [0x29807c..0x298080]
- (double)retryAfter {
    return self->_retryAfter;
}

// [0x298080..0x298084]
- (void)setRetryAfter:(double)retryAfter {
    self->_retryAfter = retryAfter;
    return;
}


@end
