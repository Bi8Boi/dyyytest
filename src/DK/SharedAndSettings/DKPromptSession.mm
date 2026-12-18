// ============================================================================
//  DKPromptSession.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKPromptSession : NSObject
//  Layout    : Binary Class @ 0x880458 | Instance Size: 72 bytes
//  Members   : 11 ivars, 11 properties, 28 methods, 7 helper/hook funcs
//  Class Refs: DKPromptCoordinator, NSCharacterSet, NSDate, NSDictionary, NSMutableSet, NSNumber, NSString, NSThread (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x02dc20..0x02dc50] // Refs: DKPromptCoordinator
DYVal hook_or_fn_0x02dc20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DKPromptCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(nudge:), arg0[0x20]);
    return r1;
}

// [0x02dc50..0x02dc8c] // Refs: NSThread
DYVal hook_or_fn_0x02dc50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x02dc7c;
    return (arg0[0x10])(arg0, arg1, arg2, arg3);
    goto label_0x02dc80;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, arg0, arg2, arg3);

label_0x02dc80: ;
    return arg0;

label_0x02dc7c: ;
    return (DYVal)DYVal();
}

// [0x02dc8c..0x02dcc0] // Refs: DKPromptCoordinator
DYVal hook_or_fn_0x02dc8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DKPromptCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(dismiss:reason:), arg0[0x20], 3);
    return r1;
}

// [0x02dcc0..0x02dcf4] // Refs: DKPromptCoordinator
DYVal hook_or_fn_0x02dcc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DKPromptCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(update:content:finished:), arg2, arg3, 1);
    return r1;
}

// [0x02dcf4..0x02dd28] // Refs: DKPromptCoordinator
DYVal hook_or_fn_0x02dcf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("DKPromptCoordinator"), @selector(shared));
    r2 = DYMsg(r1, @selector(update:content:finished:), arg2, arg3, 0);
    return r1;
}

// [0x02dd28..0x02dd30]
DYVal hook_or_fn_0x02dd28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x02dd30(arg0, arg1, arg2, 0);
}

// [0x02dd30..0x02e504] // Refs: DKPromptSession, NSCharacterSet, NSDate, NSDictionary
DYVal hook_or_fn_0x02dd30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83;
    DYVal local_0x120, local_0x78, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v10, v29, v8, v9;
    r1 = DYMsg(objc_getClass("DKPromptSession"), @selector(new));
    r2 = DYMsg(r1, @selector(setOwnerIdentifier:), ((arg2 == 0) ? DYVal(@"" ) : DYVal(arg2)));
    r3 = DYMsg(arg0, @selector(copy));
    r4 = DYMsg(r1, @selector(setContent:), r3);
    if (!arg3) goto label_0x02dde8;
    r5 = DYMsg(r1, @selector(content));
    r6 = DYMsg(r5, @selector(cardAction));
    if (r6) goto label_0x02dde8;
    r7 = DYMsg(r1, @selector(content));
    r8 = DYMsg(r7, @selector(setCardActionDismisses:), 1);

label_0x02dde8: ;
    r9 = DYMsg(r1, @selector(setScene:), arg1);
    r10 = DYMsg(r1, @selector(setSceneWasSpecified:), (arg1 != 0));
    r11 = DYMsg(r1, @selector(setFinished:), arg3);
    r12 = DYMsg(r1, @selector(content));
    r13 = DYMsg(r12, @selector(title));
    r14 = DYMsg(objc_getClass("NSString"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, arg2, r14, arg3);
    if (!(r15 & 1)) goto label_0x02de94;
    r16 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r17 = DYMsg(arg2, @selector(stringByTrimmingCharactersInSet:), r16);
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x02e0e8;
    r19 = DYMsg(r17, @selector(lowercaseString));
    r20 = hook_or_fn_0x1f9238(r19, r14, r16);
    r21 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (!r21) goto label_0x02e00c;

label_0x02dee4: ;
    if ((*DYVal(v8)) == v9) goto label_0x02df00;
    r22 = DYCallSDK(objc_enumerationMutation, r20);

label_0x02df00: ;
    r23 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"keys");
    r24 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x120, 16);
    if (!r24) goto label_0x02dfe0;

label_0x02df40: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x02df50;
    r25 = DYCallSDK(objc_enumerationMutation, r23);

label_0x02df50: ;
    r26 = DYMsg(v8[0], @selector(lowercaseString));
    r27 = DYMsg(r19, @selector(isEqualToString:), r26);
    if ((r27 & 1)) goto label_0x02e14c;
    r28 = DYMsg(r26, @selector(stringByAppendingString:), @".");
    r29 = DYMsg(r19, @selector(hasPrefix:), r28);
    if (r29) goto label_0x02e148;
    r30 = DYMsg(r26, @selector(stringByAppendingString:), @"_");
    r31 = DYMsg(r19, @selector(hasPrefix:), r30);
    if ((r31 & 1)) goto label_0x02e14c;
    if ((0 + 1) < r24) goto label_0x02df44;
    r32 = DYMsg(r23, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x120, 16);
    if (r32) goto label_0x02df40;
    if ((v10 + 1) < v8) goto label_0x02dee8;
    r33 = DYMsg(r20, @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, (v29 - 0xe0), 16);
    if (r33) goto label_0x02dee4;
    r34 = DYMsg(r19, @selector(containsString:), @"redenvelope");
    if ((r34 & 1)) goto label_0x02e13c;
    r35 = DYMsg(r19, @selector(containsString:), @"red_env");
    if ((r35 & 1)) goto label_0x02e13c;
    r36 = DYMsg(r19, @selector(containsString:), @"superlucky");
    if ((r36 & 1)) goto label_0x02e120;
    r37 = DYMsg(r19, @selector(containsString:), @"lucky");
    if ((r37 & 1)) goto label_0x02e120;
    r38 = DYMsg(r19, @selector(containsString:), @"lamp");
    if ((r38 & 1)) goto label_0x02e3d8;
    r39 = DYMsg(r19, @selector(containsString:), @"checkin");
    if ((r39 & 1)) goto label_0x02e3d8;
    r40 = DYMsg(r19, @selector(containsString:), @"points");
    if ((r40 & 1)) goto label_0x02e3d8;
    r41 = DYMsg(r19, @selector(containsString:), @"live");
    if ((r41 & 1)) goto label_0x02e420;
    r42 = DYMsg(r19, @selector(containsString:), @"list");
    if ((r42 & 1)) goto label_0x02e44c;
    r43 = DYMsg(r19, @selector(containsString:), @"follow");
    if ((r43 & 1)) goto label_0x02e44c;
    r44 = DYMsg(r19, @selector(containsString:), @"clear");
    if ((r44 & 1)) goto label_0x02e44c;
    r45 = DYMsg(r19, @selector(containsString:), @"spark");
    if ((r45 & 1)) goto label_0x02e478;
    r46 = DYMsg(r19, @selector(containsString:), @"recall");
    if ((r46 & 1)) goto label_0x02e478;

label_0x02e0e8: ;
    r47 = DYMsg(objc_getClass("NSString"), @selector(class));
    r48 = DYCallSDK(objc_opt_isKindOfClass, r13, r47);
    r49 = DYMsg((((v10 + 1) != v8) ? r13 : @""), @selector(containsString:), @"福袋");
    if (!(r49 & 1)) goto label_0x02e12c;

label_0x02e120: ;
    goto label_0x02e170;

label_0x02e12c: ;
    r50 = DYMsg((((v10 + 1) != v8) ? r13 : @""), @selector(containsString:), @"红包");
    if (!(r50 & 1)) goto label_0x02e3a8;

label_0x02e13c: ;
    goto label_0x02e170;

label_0x02e14c: ;
    r51 = DYMsg(v8[v10], @selector(objectForKeyedSubscript:), @"id");
    r52 = hook_or_fn_0x1f91dc(arg2, @"id");
    if (!r52) goto label_0x02e198;
    r53 = hook_or_fn_0x1f9284(r51, @"id");
    goto label_0x02e19c;

label_0x02e198: ;
    r54 = DYMsg(r13, @selector(length));
    if (!r54) goto label_0x02e2fc;
    if (g_data_0x88df98 != -1) goto label_0x02e484;

label_0x02e1c0: ;
    r55 = hook_or_fn_0x1f9460();
    r56 = DYCallSDK(objc_sync_enter, r55);
    r57 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r58 = DYMsg(g_data_0x88df90, @selector(stringFromDate:), r57);
    r59 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r57);
    r60 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xe0), &local_0x120, 5);
    r61 = DYMsg(r55, @selector(insertObject:atIndex:), r60, 0);
    r62 = DYMsg(r55, @selector(count));
    if (r62 < 41) goto label_0x02e2f0;
    r63 = DYMsg(r55, @selector(count));
    r64 = DYMsg(r55, @selector(removeObjectsInRange:), 40);
    r65 = DYCallSDK(objc_sync_exit, r55, 40, (r63 - 0x28));
    if (!(0 & 1)) goto label_0x02e334;
    goto label_0x02e34c;

label_0x02e334: ;
    r66 = DYMsg(r1, @selector(setClosed:), 1);
    *&local_0x78 = NSConcreteStackBlock;
    *(&local_0x78 + 0x8) = 1.60807e-314;
    r67 = hook_or_fn_0x02dc50(&local_0x78, 1);
    if (stack_chk_guard != r1) goto label_0x02e4f0;
    return r1;

label_0x02e3a8: ;
    r68 = DYMsg(r58, @selector(containsString:), @"灯牌");
    if ((r68 & 1)) goto label_0x02e3d8;
    r69 = DYMsg(r58, @selector(containsString:), @"签到");
    if ((r69 & 1)) goto label_0x02e3d8;
    r70 = DYMsg(r58, @selector(containsString:), @"积分");
    if (!(r70 & 1)) goto label_0x02e3e4;

label_0x02e3d8: ;
    goto label_0x02e170;

label_0x02e3e4: ;
    r71 = DYMsg(r58, @selector(containsString:), @"弹幕");
    if ((r71 & 1)) goto label_0x02e404;
    r72 = DYMsg(r58, @selector(containsString:), @"点赞");
    if (!(r72 & 1)) goto label_0x02e410;

label_0x02e404: ;
    goto label_0x02e170;

label_0x02e410: ;
    r73 = DYMsg(r58, @selector(containsString:), @"直播");
    if (!(r73 & 1)) goto label_0x02e42c;

label_0x02e420: ;
    goto label_0x02e170;

label_0x02e42c: ;
    r74 = DYMsg(r58, @selector(containsString:), @"清理");
    if ((r74 & 1)) goto label_0x02e44c;
    r75 = DYMsg(r58, @selector(containsString:), @"缓存");
    if (!(r75 & 1)) goto label_0x02e458;

label_0x02e44c: ;
    goto label_0x02e170;

label_0x02e458: ;
    r76 = DYMsg(r58, @selector(containsString:), @"火花");
    if ((r76 & 1)) goto label_0x02e478;
    r77 = DYMsg(r58, @selector(containsString:), @"撤回");
    if (!(r77 & 1)) goto label_0x02e49c;

label_0x02e478: ;
    goto label_0x02e170;

label_0x02e484: ;
    r78 = DYCallSDK(dispatch_once, 0x88df98, __global_block_0x1f980c);
    goto label_0x02e1c0;

label_0x02e49c: ;
    r79 = DYMsg(r58, @selector(containsString:), @"保存");
    if (!(r79 & 1)) goto label_0x02e4b8;
    goto label_0x02e170;

label_0x02e4b8: ;
    r80 = DYMsg(r58, @selector(containsString:), @"下载");
    if ((r80 & 1)) goto label_0x02e170;
    r81 = DYMsg(r58, @selector(containsString:), @"解析");
    goto label_0x02e170;

label_0x02e4f0: ;
    r82 = DYCallSDK(objc_sync_exit, &local_0x78);
    goto label_0x02e500;
    r83 = __Unwind_Resume(r82);

label_0x02de94: ;
label_0x02dee8: ;
label_0x02df44: ;
label_0x02dfe0: ;
label_0x02e00c: ;
label_0x02e148: ;
label_0x02e170: ;
label_0x02e19c: ;
label_0x02e2f0: ;
label_0x02e2fc: ;
label_0x02e34c: ;
label_0x02e500: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKPromptSession

@implementation DKPromptSession

// [0x02d938..0x02d984]
- (void)setOnDismiss:(id /* block */)onDismiss {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYCallSDK(objc_sync_enter, self, onDismiss);
    r2 = DYMsg(self, @selector(closed));
    if ((((onDismiss == 0) ? DYVal(0 ) : DYVal(r2)) & 1)) goto label_0x02d968;
    r3 = DYMsg(onDismiss, @selector(copy));
    *(self + 0x8) = r3;
    r4 = DYCallSDK(objc_sync_exit, self, onDismiss);
    return;
    r5 = DYCallSDK(objc_sync_exit, self, onDismiss);
    r6 = __Unwind_Resume(onDismiss, onDismiss);

label_0x02d968: ;
    return;
}

// [0x02d984..0x02d9b4]
- (id /* block */)onDismiss {
    DYVal r1, r2;
    r1 = DYCallSDK(objc_sync_enter, self);
    r2 = DYCallSDK(objc_sync_exit, self);
    return self[0x8];
}

// [0x02d9b4..0x02da44]
- (id)init {
    DYVal r1, r2, r3, r4;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptSession")), @selector(init));
    if (!r1) goto label_0x02da38;
    r2 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r3 = DYMsg(r2, @selector(UUIDString));
    *(r1 + 0x18) = r3;
    *(r1 + 0x20) = @"";
    r4 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    *(r1 + 0x40) = r4;

label_0x02da38: ;
    return r1;
}

// [0x02da44..0x02da94]
- (void)update:(id)update {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(update, @selector(copy));
    r2 = hook_or_fn_0x02dc50(&local_0x0, update);
    return;
}

// [0x02da94..0x02dae4]
- (void)finish:(id)finish {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = DYMsg(finish, @selector(copy));
    r2 = hook_or_fn_0x02dc50(&local_0x0, finish);
    return;
}

// [0x02dae4..0x02db18]
- (void)dismiss {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x02dc50(&local_0x8);
    return;
}

// [0x02db18..0x02db4c]
- (void)nudge {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x02dc50(&local_0x8);
    return;
}

// [0x02db4c..0x02db50]
- (id)identifier {
    return self->_identifier;
}

// [0x02db50..0x02db54]
- (void)setIdentifier:(id)identifier {
    self->_identifier = identifier;
    return;
}

// [0x02db54..0x02db58]
- (id)ownerIdentifier {
    return self->_ownerIdentifier;
}

// [0x02db58..0x02db5c]
- (void)setOwnerIdentifier:(id)ownerIdentifier {
    self->_ownerIdentifier = ownerIdentifier;
    return;
}

// [0x02db5c..0x02db60]
- (id)content {
    return self->_content;
}

// [0x02db60..0x02db7c]
- (void)setContent:(id)content {
    self->_content = content;
    return;
}

// [0x02db7c..0x02db90]
- (id)scene {
    return self->_scene;
}

// [0x02db90..0x02db94]
- (void)setScene:(id)scene {
    self->_scene = scene;
    return;
}

// [0x02db94..0x02db98]
- (BOOL)sceneWasSpecified {
    return self->_sceneWasSpecified;
}

// [0x02db98..0x02db9c]
- (void)setSceneWasSpecified:(BOOL)sceneWasSpecified {
    self->_sceneWasSpecified = sceneWasSpecified;
    return;
}

// [0x02db9c..0x02dbb0]
- (id)presenter {
    return self->_presenter;
}

// [0x02dbb0..0x02dbb4]
- (void)setPresenter:(id)presenter {
    self->_presenter = presenter;
    return;
}

// [0x02dbb4..0x02dbb8]
- (BOOL)finished {
    return self->_finished;
}

// [0x02dbb8..0x02dbbc]
- (void)setFinished:(BOOL)finished {
    self->_finished = finished;
    return;
}

// [0x02dbbc..0x02dbc4]
- (BOOL)closed {
    return self->_closed;
}

// [0x02dbc4..0x02dbc8]
- (void)setClosed:(BOOL)closed {
    self->_closed = closed;
    return;
}

// [0x02dbc8..0x02dbcc]
- (BOOL)cardConsumed {
    return self->_cardConsumed;
}

// [0x02dbcc..0x02dbd0]
- (void)setCardConsumed:(BOOL)cardConsumed {
    self->_cardConsumed = cardConsumed;
    return;
}

// [0x02dbd0..0x02dbd4]
- (id)consumedActions {
    return self->_consumedActions;
}

// [0x02dbd4..0x02dbf0]
- (void)setConsumedActions:(id)consumedActions {
    self->_consumedActions = consumedActions;
    return;
}


@end
