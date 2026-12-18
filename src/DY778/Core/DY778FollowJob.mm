// ============================================================================
//  DY778FollowJob.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778FollowJob : NSObject
//  Layout    : Binary Class @ 0x8845f8 | Instance Size: 184 bytes
//  Members   : 29 ivars, 29 properties, 76 methods, 15 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: AWEConcernRelation, AWEUserFollowResponseModel, AWEUserFollowingManager, AWEUserFollowingResponse, AWEUserModel, AWEUserRelationContext, DY778ListNativeRequest, JSContext (+16 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2564bc..0x25653c] // Refs: NSCharacterSet
DYVal hook_or_fn_0x2564bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [NSCharacterSet characterSetWithCharactersInString:@"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789*-._"];
    r2 = [(id)arg0 stringByAddingPercentEncodingWithAllowedCharacters:r1];
    r3 = [(id)r2 stringByReplacingOccurrencesOfString:@"%20" withString:@"+"];
    return r3;
}

// [0x25653c..0x2566d8] // Refs: JSContext, NSArray
DYVal hook_or_fn_0x25653c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x58;
    DYVal stack_chk_guard, v30;
    r1 = [JSContext new];
    r2 = hook_or_fn_0x2566d8(r1, v30, arg2, arg3);
    r3 = [(id)r1 evaluateScript:r2];
    r4 = hook_or_fn_0x256170(13, v30, r2, arg3);
    r5 = [(id)r1 objectForKeyedSubscript:r4];
    r6 = [NSArray arrayWithObjects:&local_0x58 count:2];
    r7 = [(id)r5 callWithArguments:r6];
    r8 = [(id)r1 exception];
    if (r8) goto label_0x256634;
    r9 = [(id)r7 isString];
    if (!r9) goto label_0x256634;
    r10 = [(id)r7 toString];
    goto label_0x256638;

label_0x256634: ;
    r11 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);
    if ((*stack_chk_guard) != arg0[0x48]) goto label_0x2566d4;
    return arg0;

label_0x2566d4: ;

label_0x256638: ;
    return (DYVal)DYVal();
}

// [0x2566d8..0x256724]
DYVal hook_or_fn_0x2566d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88e550 != -1) goto label_0x25670c;

label_0x2566f4: ;
    return g_data_0x88e548;

label_0x25670c: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88e550, __global_block_0x25681c);
    goto label_0x2566f4;
    return (DYVal)DYVal();
}

// [0x256724..0x25681c] // Refs: NSString
DYVal hook_or_fn_0x256724(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0, v30;
    r1 = [arg0[0x20] generation];
    if (r1 != arg0[0x50]) goto label_0x2567e8;
    r2 = [arg0[0x20] completion];
    if (!r2) goto label_0x2567e8;
    r3 = [arg0[0x28] length];
    if (!r3) goto label_0x2567f0;
    r4 = hook_or_fn_0x256170(14, v30, arg2, arg3);
    r5 = hook_or_fn_0x2564bc(arg0[0x28], v30, arg2, arg3);
    r6 = [NSString stringWithFormat:r4];
    r7 = [arg0[0x20] requestURL:r6 origin:arg0[0x30] cookie:arg0[0x48] quick:0];
    goto label_0x256810;

label_0x2567e8: ;
    return v0;

label_0x2567f0: ;
    r8 = hook_or_fn_0x246dd8(503, @"查询准备失败，请重试。");
    r9 = [arg0[0x20] finish:0 error:r8];

label_0x256810: ;
    return r8;
}

// [0x25681c..0x2568a8] // GlobalBlock struct @ 0x744880 | Refs: NSMutableData, NSString
DYVal __global_block_invoke_0x25681c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0, v8, v9;
    r1 = [NSMutableData dataWithLength:0x90c4];
    r2 = [(id)r1 mutableBytes];

label_0x256858: ;
    if (v8 == 0x90c4) goto label_0x256880;
    v0[v8] = v9[v8];
    goto label_0x256858;
    r3 = [[NSString alloc] initWithData:r1 encoding:4];
    g_data_0x88e548 = r3;
    return r1;

label_0x256880: ;
    return (DYVal)DYVal();
}

// [0x2568a8..0x2568d4]
DYVal hook_or_fn_0x2568a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x255d90(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 length];
    return (r2 != 0);
}

// [0x256938..0x2569c0] // Keys: DYInsSparkPreferencesChangedNotification | Refs: NSNotificationCenter
DYVal hook_or_fn_0x256938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [arg0[0x20] new];
    g_data_0x88e558 = r1;
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [(id)r2 addObserver:g_data_0x88e558 selector:@selector(background) name:(*UIApplicationDidEnterBackgroundNotification) object:0];
    r4 = NSNotificationCenter.defaultCenter;
    r5 = [(id)r4 addObserver:g_data_0x88e558 selector:@selector(settingsChanged) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    return r4;
}

// [0x258580..0x2585c0]
DYVal hook_or_fn_0x258580(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x190d78(arg0, @"userID", arg2, arg3);
    r2 = hook_or_fn_0x271998(r1, @"userID", arg2, arg3);
    return r2;
}

// [0x2585c0..0x2585fc]
DYVal hook_or_fn_0x2585c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"unfollow:completion:", arg1, arg2, arg3);
    return objc_msgSend(arg0[0x28], r1, arg0[0x20], __global_block_0x258800);
}

// [0x2585fc..0x258800] // Refs: NSNumber
DYVal hook_or_fn_0x2585fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r26, r27, r28, r29, r30, r31, r32, tmp25;
    DYVal v2, v30, v8, v9;
    if (!*(arg0 + 0x30)) goto label_0x2587f0;
    r1 = [(id)*(arg0 + 0x30) generation];
    if (r1 != arg0[0x38]) goto label_0x2587f0;
    r2 = [(id)*(arg0 + 0x30) setWaiting:0];
    r3 = [(id)*(arg0 + 0x30) setRequest:0];
    r4 = hook_or_fn_0x190d78(arg1, @"statusCode", 0, v30);
    r5 = hook_or_fn_0x190d78(arg1, @"followStatus", 0, v30);
    r6 = [NSNumber class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r6, 0, v30);
    r8 = [(id)r4 longLongValue];
    r9 = [NSNumber class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r9, 0, v30);
    r11 = [(id)r5 longLongValue];
    if (arg2) goto label_0x2587b4;
    if (!(r7 & 1)) goto label_0x2587b4;
    if (r8) goto label_0x2587b4;
    if (!(r10 & 1)) goto label_0x2587b4;
    if (r11) goto label_0x2587b4;
    r12 = [(id)*(arg0 + 0x30) selected];
    r13 = [(id)r12 removeObject:arg0[0x20]];
    r14 = [(id)*(arg0 + 0x30) users];
    r15 = [(id)r14 removeObjectIdenticalTo:arg0[0x28]];
    r16 = [(id)*(arg0 + 0x30) uncertain];
    r17 = [(id)r16 removeObject:arg0[0x20]];
    r18 = [(id)*(arg0 + 0x30) saveUncertain];
    r19 = [(id)*(arg0 + 0x30) completed];
    r20 = [(id)*(arg0 + 0x30) setCompleted:(r19 + 1)];
    r21 = DY_SDK_CALL(CACurrentMediaTime, r20, r9, (r19 + 1), v30);
    r22 = [(id)*(arg0 + 0x30) setMessage:@"已确认，按节奏继续"];
    r23 = [(id)*(arg0 + 0x30) completed];
    r24 = [(id)*(arg0 + 0x30) removeStartedAt];
    if (!r23) goto label_0x258768;
    if (!20) goto label_0x2587a4;

label_0x258768: ;
    tmp25 = ((v9 != 0x7ff0000000000000) ? ((v8 >= 0) ? 0 : ((v9 - 1) < 4503599627370495)) : (0 + 1));
    if ((((v8 >= 0) ? 0 : ((v9 + 0xfff0000000000000) < 0x3ff)) & 1)) goto label_0x2587a4;

label_0x2587a4: ;
    r26 = [(id)*(arg0 + 0x30) setNextAt:v2];
    goto label_0x2587e4;

label_0x2587b4: ;
    r27 = [(id)*(arg0 + 0x30) uncertain];
    r28 = [(id)r27 addObject:r23[0x20]];
    r29 = [(id)*(arg0 + 0x30) saveUncertain];
    r30 = [(id)*(arg0 + 0x30) stop];
    r31 = [(id)*(arg0 + 0x30) setMessage:@"本次结果未确认，已停止；请刷新关注列表核对"];
    r32 = [(id)*(arg0 + 0x30) render];
    return arg1;

label_0x2587e4: ;
label_0x2587f0: ;
    return (DYVal)DYVal();
}

// [0x258800..0x258804] // GlobalBlock struct @ 0x7448c0
DYVal __global_block_invoke_0x258800(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0;
}

// [0x258804..0x258824]
DYVal hook_or_fn_0x258804(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) stop];
    return *(arg0 + 0x20);
}

// [0x258824..0x258844]
DYVal hook_or_fn_0x258824(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [(id)*(arg0 + 0x20) tick];
    return *(arg0 + 0x20);
}

// [0x258844..0x25887c]
DYVal hook_or_fn_0x258844(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DY_SDK_CALL(NSSelectorFromString, @"fetchUserFollowingWithCompletion:", arg1, arg2, arg3);
    return objc_msgSend(arg0[0x20], r1, __global_block_0x258dec, arg3);
}

// [0x25887c..0x258dec] // Refs: AWEUserModel, NSArray, NSNumber, NSString
DYVal hook_or_fn_0x25887c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    if (!*(arg0 + 0x20)) goto label_0x258c08;
    r1 = [(id)*(arg0 + 0x20) generation];
    if (r1 != arg0[0x28]) goto label_0x258c08;
    r2 = [(id)*(arg0 + 0x20) setWaiting:0];
    r3 = [(id)*(arg0 + 0x20) setRequest:0];
    r4 = hook_or_fn_0x190d78(arg1, @"userList", 0, v30);
    r5 = hook_or_fn_0x190d78(arg1, @"hasMore", 0, v30);
    r6 = hook_or_fn_0x190d78(arg1, @"userID", 0, v30);
    r7 = hook_or_fn_0x271998(r6, @"userID", 0, v30);
    if (arg2) goto label_0x258bcc;
    r8 = [NSArray class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r8, 0, v30);
    if (!(r9 & 1)) goto label_0x258bcc;
    r10 = [NSNumber class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r10, 0, v30);
    if (!(r11 & 1)) goto label_0x258bcc;
    if (!r7) goto label_0x258974;
    r12 = [(id)*(arg0 + 0x20) account];
    r13 = [(id)r7 isEqual:r12];
    if (!(r13 & 1)) goto label_0x258bcc;

label_0x258974: ;
    r14 = [(id)r4 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xf0) count:16];
    if (!r14) goto label_0x258aa0;

label_0x258998: ;
    if ((*v8) == (*v8)) goto label_0x2589a8;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x2589a8: ;
    r16 = hook_or_fn_0x258580(v8[0]);
    if (!r16) goto label_0x258a04;
    r17 = [(id)*(arg0 + 0x20) account];
    r18 = [(id)r16 isEqual:r17];
    if ((r18 & 1)) goto label_0x258a00;
    r19 = [(id)*(arg0 + 0x20) seen];
    r20 = [(id)r19 containsObject:r16];
    if (!(r20 & 1)) goto label_0x258a14;
    if ((0 + 1) < r14) goto label_0x25899c;
    goto label_0x258a90;

label_0x258a14: ;
    r21 = [(id)*(arg0 + 0x20) users];
    r22 = [(id)r21 count];
    if (v8 hi 0x270) goto label_0x258a04;
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], DY_SDK_CALL(NSClassFromString, @"AWEUserModel"));
    if (!(r23 & 1)) goto label_0x258a04;
    r24 = [(id)*(arg0 + 0x20) seen];
    r25 = [(id)r24 addObject:r16];
    r26 = [(id)*(arg0 + 0x20) users];
    r27 = [(id)r26 addObject:v8[0]];
    goto label_0x258a00;
    r28 = [(id)r4 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xf0) count:16];
    if (r28) goto label_0x258998;
    r29 = hook_or_fn_0x190d78(arg1, @"minTime", &local_0x70, (v29 - 0xf0));
    r30 = hook_or_fn_0x191d50(r29, @"minTime", &local_0x70, (v29 - 0xf0));
    r31 = hook_or_fn_0x190d78(arg1, @"maxTime", &local_0x70, (v29 - 0xf0));
    r32 = hook_or_fn_0x191d50(r31, @"maxTime", &local_0x70, (v29 - 0xf0));
    r33 = [NSString stringWithFormat:@"%@/%@"];
    r34 = [((r30 == 0) ? @"" : r30) boolValue];
    r35 = [(id)*(arg0 + 0x20) setMore:r34];
    r36 = [(id)*(arg0 + 0x20) pages];
    r37 = [(id)*(arg0 + 0x20) setPages:(r36 + 1)];
    r38 = [(id)*(arg0 + 0x20) more];
    if (!r38) goto label_0x258c4c;
    r39 = [(id)r33 isEqual:@"/"];
    if ((r39 & 1)) goto label_0x258ba8;
    r40 = [(id)*(arg0 + 0x20) cursors];
    r41 = [(id)r40 containsObject:r33];
    if ((r41 & 1)) goto label_0x258ba4;
    r42 = [(id)*(arg0 + 0x20) pages];
    if (r42 < 0x1f4) goto label_0x258c24;
    r43 = [(id)*(arg0 + 0x20) setFailed:1];
    r44 = [(id)*(arg0 + 0x20) setReading:0];
    r45 = [(id)*(arg0 + 0x20) setMessage:@"后续分页暂未完成，可筛选已读取用户"];
    goto label_0x258da4;
    r46 = [(id)*(arg0 + 0x20) setFailed:1];
    r47 = [(id)*(arg0 + 0x20) setReading:0];
    r48 = hook_or_fn_0x271ca8(r47, @"maxTime", 0, (v29 - 0xf0));
    r49 = [(id)*(arg0 + 0x20) setMessage:((r48 != 0) ? @"检测到抖音验证，读取已暂停；完成验证后可继续，已读用户保留" : @"关注列表读取请求未成功，已读用户保留；请检查网络后重试")];
    r50 = [(id)*(arg0 + 0x20) render];
    if ((*stack_chk_guard) != @"关注列表读取请求未成功，已读用户保留；请检查网络后重试") goto label_0x258de8;
    return arg1;

label_0x258c24: ;
    r51 = [(id)*(arg0 + 0x20) users];
    r52 = [(id)r51 count];
    if (v8 >= 0x271) goto label_0x258ba8;

label_0x258c4c: ;
    r53 = [(id)*(arg0 + 0x20) cursors];
    r54 = [(id)r53 addObject:r33];
    r55 = [(id)*(arg0 + 0x20) setCheckpoint:0];
    r56 = [(id)*(arg0 + 0x20) more];
    r57 = [(id)*(arg0 + 0x20) setReading:r56];
    r58 = [(id)*(arg0 + 0x20) more];
    if ((r58 & 1)) goto label_0x258d3c;
    r59 = [(id)*(arg0 + 0x20) uncertain];
    r60 = [(id)r59 allObjects];
    r61 = [(id)r60 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r61) goto label_0x258d30;

label_0x258cc0: ;
    if ((*v8) == (*v8)) goto label_0x258cd0;
    r62 = DY_SDK_CALL(objc_enumerationMutation, r60);

label_0x258cd0: ;
    r63 = [(id)*(arg0 + 0x20) seen];
    r64 = [(id)r63 containsObject:v8[0]];
    if ((r64 & 1)) goto label_0x258d18;
    r65 = [(id)*(arg0 + 0x20) uncertain];
    r66 = [(id)r65 removeObject:v8[0]];
    if ((0 + 1) < r61) goto label_0x258cc4;
    r67 = [(id)r60 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r67) goto label_0x258cc0;
    r68 = [(id)*(arg0 + 0x20) saveUncertain];
    r69 = [(id)*(arg0 + 0x20) more];
    r70 = [(id)*(arg0 + 0x20) users];
    r71 = [(id)r70 count];
    if (!r69) goto label_0x258d70;
    goto label_0x258d7c;

label_0x258d70: ;

label_0x258d7c: ;
    r72 = [NSString stringWithFormat:v2];
    r73 = [(id)*(arg0 + 0x20) setMessage:r72];

label_0x258da4: ;
    r74 = DY_SDK_CALL(CACurrentMediaTime);
    r75 = [(id)*(arg0 + 0x20) pages];
    r76 = [(id)*(arg0 + 0x20) setNextAt:v2];
    r77 = [(id)*(arg0 + 0x20) render];
    goto label_0x258bfc;

label_0x258de8: ;

label_0x25899c: ;
label_0x258a00: ;
label_0x258a04: ;
label_0x258a90: ;
label_0x258aa0: ;
label_0x258ba4: ;
label_0x258ba8: ;
label_0x258bcc: ;
label_0x258bfc: ;
label_0x258c08: ;
label_0x258cc4: ;
label_0x258d18: ;
label_0x258d30: ;
label_0x258d3c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FollowJob

@implementation DY778FollowJob

// [0x2568d4..0x256938]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88e560 != -1) goto label_0x256928;

label_0x256910: ;
    return g_data_0x88e558;

label_0x256928: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88e560, &local_0x8);
    goto label_0x256910;
    return (id)DYVal();
}

// [0x2569c0..0x256a08]
- (id)exclusionKey {
    DYVal r1, r2;
    r1 = [self account];
    r2 = [@"listClear.followExcluded." stringByAppendingString:((r1 == 0) ? @"" : r1)];
    return r2;
}

// [0x256a08..0x256a50]
- (id)uncertainKey {
    DYVal r1, r2;
    r1 = [self account];
    r2 = [@"listClear.followUncertain." stringByAppendingString:((r1 == 0) ? @"" : r1)];
    return r2;
}

// [0x256a50..0x256b10]
- (void)saveExcluded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = [self account];
    r2 = hook_or_fn_0x191df0(r1);
    r3 = [(id)r1 isEqual:r2];
    if (!r3) goto label_0x256af8;
    r4 = [self excluded];
    r5 = [(id)r4 count];
    if (r5 hi 0x2710) goto label_0x256b08;
    r6 = [self exclusionKey];
    r7 = [self excluded];
    r8 = [(id)r7 allObjects];
    r9 = hook_or_fn_0x191c70(r6, r8, r2);
    return;

label_0x256b08: ;
    return;

label_0x256af8: ;
    return;
}

// [0x256b10..0x256bb4]
- (void)saveUncertain {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [self account];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x256ba0;
    r3 = [self uncertain];
    r4 = [(id)r3 count];
    if (r4 hi 0x2710) goto label_0x256bac;
    r5 = [self uncertainKey];
    r6 = [self uncertain];
    r7 = [(id)r6 allObjects];
    r8 = hook_or_fn_0x191c70(r5, r7);

label_0x256ba0: ;
    return;

label_0x256bac: ;
    return;
}

// [0x256bb4..0x256bf0]
- (void)background {
    DYVal r1, r2, r3;
    r1 = [self reading];
    if ((r1 & 1)) goto label_0x256bd8;
    r2 = [self removing];
    if ((r2 & 1)) goto label_0x256bd8;
    r3 = [self waiting];
    if (!r3) goto label_0x256be8;

label_0x256bd8: ;
    [self stop];
    return;

label_0x256be8: ;
    return;
}

// [0x256bf0..0x256c5c]
- (void)settingsChanged {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x256c38;
    r2 = [self removing];
    if (!r2) goto label_0x256c54;
    r3 = hook_or_fn_0x190cc4(@"listClear.enabled");
    if ((r3 & 1)) goto label_0x256c54;
    [self stop];
    return;
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);

label_0x256c54: ;
    return;

label_0x256c38: ;
    return;
}

// [0x256c5c..0x256cd4]
- (void)releaseTransient {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [self timer];
    r2 = [(id)r1 invalidate];
    r3 = [self setTimer:0];
    r4 = [self setQueue:0];
    r5 = [self setManager:0];
    r6 = [self setCheckpoint:0];
    r7 = [self setUsers:0];
    r8 = [self setSeen:0];
    r9 = [self setCursors:0];
    r10 = [self setSelected:0];
    r11 = [self setUncertain:0];
    [self setExcluded:0];
    return;
}

// [0x256cd4..0x25711c]
- (void)reset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72;
    DYVal local_0x0, local_0x28, local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v2, v29, v30, v4, v8;
    r1 = [self stop];
    r2 = [self releaseTransient];
    r3 = hook_or_fn_0x191df0(r2, v30);
    r4 = [self setAccount:r3];
    r5 = [NSMutableArray new];
    r6 = [self setUsers:r5];
    r7 = [NSMutableSet new];
    r8 = [self setSeen:r7];
    r9 = [NSMutableSet new];
    r10 = [self setCursors:r9];
    r11 = [NSMutableSet new];
    r12 = [self setSelected:r11];
    r13 = [NSMutableSet new];
    r14 = [self setUncertain:r13];
    r15 = NSUserDefaults.standardUserDefaults;
    r16 = [self exclusionKey];
    r17 = [(id)r15 objectForKey:r16];
    r18 = [NSMutableSet new];
    r19 = [self setExcluded:r18];
    r20 = NSUserDefaults.standardUserDefaults;
    r21 = [self uncertainKey];
    r22 = [(id)r20 objectForKey:r21];
    r23 = [NSArray class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, r22, r23, r21);
    if (!(r24 & 1)) goto label_0x256eac;
    r25 = [(id)r22 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r25) goto label_0x256ea4;

label_0x256e1c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x256e2c;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r22);

label_0x256e2c: ;
    r27 = hook_or_fn_0x271998(v8[0]);
    if (!r27) goto label_0x256e8c;
    r28 = [self uncertain];
    r29 = [(id)r28 count];
    if (!(v8 < 0x271)) goto label_0x256e8c;
    r30 = [self uncertain];
    r31 = [(id)r30 addObject:v8[0]];
    if ((0 + 1) < r25) goto label_0x256e20;
    r32 = [(id)r22 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r32) goto label_0x256e1c;

label_0x256eac: ;
    r33 = [NSArray class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r17, r33);
    if (!(r34 & 1)) goto label_0x256f68;
    r35 = [(id)r17 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r35) goto label_0x256f64;

label_0x256edc: ;
    if ((*v8) == (*v8)) goto label_0x256eec;
    r36 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x256eec: ;
    r37 = hook_or_fn_0x271998(v8[0]);
    if (!r37) goto label_0x256f4c;
    r38 = [self excluded];
    r39 = [(id)r38 count];
    if (!(v8 < 0x271)) goto label_0x256f4c;
    r40 = [self excluded];
    r41 = [(id)r40 addObject:v8[0]];
    if ((0 + 1) < r35) goto label_0x256ee0;
    r42 = [(id)r17 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r42) goto label_0x256edc;
    r43 = [self setExcludeMutual:1];
    r44 = [self setExcludeSpecial:1];
    r45 = [self setExcludeRemark:0];
    r46 = [self setCompleted:0];
    r47 = [self setPages:0];
    r48 = [self setFailed:0];
    r49 = [self setMore:1];
    r50 = [self setReading:1];
    r51 = [self setWaiting:0];
    r52 = [self setCheckpoint:0];
    r53 = [DY_SDK_CALL(NSClassFromString, @"AWEUserFollowingManager") new];
    r54 = [self setManager:r53];
    r55 = [self setMessage:@"正在读取当前账号的关注…"];
    r56 = [self account];
    r57 = [(id)r56 length];
    if (!r57) goto label_0x25701c;
    r58 = [self manager];
    r59 = hook_or_fn_0x2718f0(r58, @"fetchUserFollowingWithCompletion:", "v", "@");
    if (!(r59 & 1)) goto label_0x257020;
    goto label_0x257038;
    r60 = [self setReading:0];
    r61 = [self setFailed:1];
    r62 = [self setMessage:@"当前账号或关注读取接口不可用"];

label_0x257038: ;
    r63 = DY_SDK_CALL(CACurrentMediaTime);
    r64 = [self setNextAt:v2];
    *&local_0x28 = /* weak */ self;
    r65 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x0 block:v4];
    r66 = [self setTimer:r65];
    r67 = [NSRunLoop mainRunLoop];
    r68 = [self timer];
    r69 = [(id)r67 addTimer:r68 forMode:(*NSRunLoopCommonModes)];
    r70 = [self render];
    r71 = [self tick];
    if ((*stack_chk_guard) != NSRunLoopCommonModes) goto label_0x2570fc;
    return;

label_0x2570fc: ;
    goto label_0x257104;

label_0x257104: ;
    goto label_0x257118;
    r72 = __Unwind_Resume(&local_0x28);

label_0x256e20: ;
label_0x256e8c: ;
label_0x256ea4: ;
label_0x256ee0: ;
label_0x256f4c: ;
label_0x256f64: ;
label_0x256f68: ;
label_0x25701c: ;
label_0x257020: ;
label_0x257118: ;
    return;
}

// [0x25711c..0x257260]
- (void)render {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x20, local_0x48;
    DYVal v0;
    r1 = [self removing];
    if (!r1) goto label_0x25721c;
    r2 = [self toastToken];
    if (!r2) goto label_0x25721c;
    *&local_0x48 = /* weak */ self;
    r3 = [self toastToken];
    r4 = [self completed];
    r5 = [self queue];
    r6 = [(id)r5 count];
    r7 = [self message];
    r8 = [NSString stringWithFormat:@"取消关注 %lu/%lu · %@"];
    r9 = hook_or_fn_0x192958(@"listClear", r3, r8, &local_0x20);

label_0x25721c: ;
    r10 = [self changed];
    if (!r10) goto label_0x25724c;
    r11 = [self changed];
    (r11[0x10])(r11);
    return;

label_0x25724c: ;
    return;
    r12 = __Unwind_Resume(v0);
    return;
}

// [0x257260..0x257408]
- (BOOL)protectedUser:(id)protectedUser {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v30;
    r1 = hook_or_fn_0x258580(protectedUser, v30, protectedUser);
    if (!r1) goto label_0x2572b8;
    r2 = [self uncertain];
    r3 = [(id)r2 containsObject:r1];
    if (!(r3 & 1)) goto label_0x2572c0;
    goto label_0x2573f0;

label_0x2572b8: ;
    goto label_0x2573f4;

label_0x2572c0: ;
    r4 = hook_or_fn_0x190d78(protectedUser, @"followStatus");
    r5 = [(id)r4 longLongValue];
    r6 = hook_or_fn_0x190d78(protectedUser, @"followerStatus");
    r7 = [(id)r6 longLongValue];
    r8 = hook_or_fn_0x258e10(protectedUser, @"followerStatus");
    r9 = hook_or_fn_0x190d78(protectedUser, @"closeFriendsStatus");
    r10 = [(id)r9 longLongValue];
    r11 = hook_or_fn_0x258e70(protectedUser, @"closeFriendsStatus");
    r12 = [(id)r11 length];
    r13 = [1 excludeMutual];
    r14 = [1 excludeSpecial];
    r15 = [1 excludeRemark];
    r16 = [1 excluded];
    r17 = [(id)r16 containsObject:r1];
    if ((r5 - 3) < -2) goto label_0x2573dc;
    if ((r17 & 1)) goto label_0x2573dc;
    if (r5 != 2) goto label_0x2573dc;
    if (r5 != 2) goto label_0x2573b4;
    if ((((r7 != 1) ? 0 : r13) & 1)) goto label_0x2573dc;

label_0x2573b4: ;
    return 1;

label_0x2573dc: ;
label_0x2573f0: ;
label_0x2573f4: ;
    return (BOOL)DYVal();
}

// [0x257408..0x257620]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal v30;
    r1 = [self removing];
    if (!r1) goto label_0x2574d0;
    r2 = [self waiting];
    if (!r2) goto label_0x2574d0;
    r3 = [self request];
    if (!r3) goto label_0x2574d0;
    r4 = [self completed];
    r5 = [self queue];
    r6 = [(id)r5 count];
    if (r4 >= r6) goto label_0x2574d0;
    r7 = [self uncertain];
    r8 = [self queue];
    r9 = [self completed];
    r10 = [(id)r8 objectAtIndexedSubscript:r9];
    r11 = hook_or_fn_0x258580(r10, v30, r9);
    r12 = [(id)r7 addObject:r11];
    r13 = [self saveUncertain];
    r14 = [self generation];
    r15 = [self setGeneration:(r14 + 1)];
    r16 = [self request];
    r17 = [(id)r16 cancel];
    r18 = [self setRequest:0];
    r19 = [self setReading:0];
    r20 = [self setRemoving:0];
    r21 = [self setWaiting:0];
    r22 = [self timer];
    r23 = [(id)r22 invalidate];
    r24 = [self setTimer:0];
    r25 = hook_or_fn_0x271c64(self, v30, 0);
    r26 = [self toastToken];
    if (!r26) goto label_0x2575c4;
    r27 = [self toastToken];
    r28 = [self completed];
    r29 = [self uncertain];
    r30 = [(id)r29 count];
    r31 = [NSString stringWithFormat:@"已停止 · 已确认取消关注 %lu 人%@"];
    r32 = hook_or_fn_0x192d90(@"listClear", r27, r31, 0);
    r33 = [self setToastToken:0];
    r34 = [self setQueue:0];
    r35 = [self setMessage:@"已停止，已完成的操作保留"];
    r36 = [self render];
    r37 = [self changed];
    if (!r37) goto label_0x257604;
    return;

label_0x257604: ;
    [self releaseTransient];
    return;

label_0x2574d0: ;
label_0x2575c4: ;
    return;
}

// [0x257620..0x2577fc]
- (void)tick {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    double d0 = 0.0, d8 = 0.0, d9 = 0.0;
    r1 = [self account];
    r2 = hook_or_fn_0x191df0(r1);
    r3 = [(id)r1 isEqual:r2];
    if (!(r3 & 1)) goto label_0x2576a0;
    r4 = UIApplication.sharedApplication;
    r5 = [(id)r4 applicationState];
    if (r5 != 2) goto label_0x2576f0;

label_0x257688: ;
    [self stop];
    return;
    r6 = [self stop];
    r7 = [self users];
    r8 = [(id)r7 removeAllObjects];
    r9 = [self selected];
    r10 = [(id)r9 removeAllObjects];
    r11 = [self setFailed:1];
    r12 = [self setMessage:@"账号已切换，请重新进入"];

label_0x2576e4: ;
    [self render];
    return;
    r13 = [self removing];
    if (!r13) goto label_0x257708;
    r14 = hook_or_fn_0x190cc4(@"listClear.enabled");
    if (!(r14 & 1)) goto label_0x257688;
    goto label_0x25770c;

label_0x25770c: ;
    r15 = hook_or_fn_0x271ca8();
    if (!r15) goto label_0x257740;
    r16 = [self setMessage:@"请完成抖音验证，进度已保留"];
    r17 = DY_SDK_CALL(CACurrentMediaTime, r16, @"请完成抖音验证，进度已保留");
    r18 = [self setNextAt:@"请完成抖音验证，进度已保留"];
    r19 = DY_SDK_CALL(CACurrentMediaTime, r18, @"请完成抖音验证，进度已保留");
    r20 = [self setWaitingAt:@"请完成抖音验证，进度已保留"];
    goto label_0x2576e4;
    r21 = [self waiting];
    if (!r21) goto label_0x257768;
    r22 = DY_SDK_CALL(CACurrentMediaTime, r21, @"请完成抖音验证，进度已保留");
    r23 = [self waitingAt];
    if ((d8 - (d0 + 3)) < 30) goto label_0x257770;
    goto label_0x2576e0;
    r24 = [self failed];
    if (!(r24 & 1)) goto label_0x257778;

label_0x257770: ;
    return;

label_0x257778: ;
    r25 = UIApplication.sharedApplication;
    r26 = [(id)r25 applicationState];
    if (!r26) goto label_0x25779c;
    return;

label_0x25779c: ;
    r27 = DY_SDK_CALL(CACurrentMediaTime);
    r28 = [self nextAt];
    if (d8 > d9) goto label_0x257770;
    r29 = [self removing];
    if (!r29) goto label_0x2577d4;
    [self removeNext];
    return;
    r30 = [self reading];
    if (!r30) goto label_0x257770;
    r31 = [self more];
    if (!r31) goto label_0x257770;
    [self readPage];
    return;

label_0x2576a0: ;
label_0x2576e0: ;
label_0x2576f0: ;
label_0x257708: ;
label_0x257740: ;
label_0x257768: ;
label_0x2577d4: ;
    return;
}

// [0x2577fc..0x257a78]
- (void)resume {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x0, local_0x28, local_0x30, local_0x70;
    DYVal stack_chk_guard, v30, v8;
    r1 = [self waiting];
    if ((r1 & 1)) goto label_0x257a48;
    r2 = [self removing];
    if ((r2 & 1)) goto label_0x257a48;
    r3 = [self more];
    if (!r3) goto label_0x257a48;
    r4 = [self account];
    r5 = hook_or_fn_0x191df0(r4, v30);
    r6 = [(id)r4 isEqual:r5];
    if (!r6) goto label_0x257a48;
    r7 = [self checkpoint];
    if (!r7) goto label_0x257888;
    r8 = [DY_SDK_CALL(NSClassFromString, @"AWEUserFollowingManager") new];
    r9 = [self setManager:r8];
    r10 = [self checkpoint];
    r11 = [(id)r10 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r11) goto label_0x25794c;

label_0x2578b0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2578c0;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x2578c0: ;
    r13 = [self checkpoint];
    r14 = [(id)r13 objectForKeyedSubscript:v8[0]];
    r15 = [self manager];
    r16 = [NSNull null];
    r17 = hook_or_fn_0x190f6c(r15, v8[0], ((r14 == r16) ? 0 : r14));
    if (!r17) goto label_0x257a30;
    if ((0 + 1) < r11) goto label_0x2578b4;
    r18 = [(id)r10 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r18) goto label_0x2578b0;
    r19 = [self setFailed:0];
    r20 = [self setReading:1];
    r21 = DY_SDK_CALL(CACurrentMediaTime, r20, v8[0], 1, &local_0x70);
    r22 = [self setNextAt:1];
    r23 = [self timer];
    if (!(r23 == 0)) goto label_0x257a1c;
    *&local_0x28 = /* weak */ self;
    r24 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x0 block:16];
    r25 = [self setTimer:r24];
    r26 = [NSRunLoop mainRunLoop];
    r27 = [self timer];
    r28 = [(id)r26 addTimer:r27 forMode:(*NSRunLoopCommonModes)];

label_0x257a1c: ;
    r29 = [self setMessage:@"准备继续读取"];
    r30 = [self render];
    goto label_0x257a48;

label_0x257a30: ;
    r31 = [self setMessage:@"读取位置无法恢复，请重新读取"];
    r32 = [self render];
    if ((*stack_chk_guard) != v8) goto label_0x257a58;
    return;

label_0x257a58: ;
    goto label_0x257a60;

label_0x257a60: ;
    goto label_0x257a74;
    r33 = __Unwind_Resume(&local_0x28);

label_0x257888: ;
label_0x2578b4: ;
label_0x25794c: ;
label_0x257a48: ;
label_0x257a74: ;
    return;
}

// [0x257a78..0x257cb8]
- (void)readPage {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x10, local_0x40, local_0x68, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v2, v30, v8;
    r1 = [self setWaiting:1];
    r2 = DY_SDK_CALL(CACurrentMediaTime, r1, v30, 1);
    r3 = [self setWaitingAt:1];
    r4 = [self generation];
    r5 = [self setGeneration:(r4 + 1)];
    r6 = [NSMutableDictionary new];
    r7 = [@[@"minTime", @"maxTime", @"hasMore"] countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (!r7) goto label_0x257b88;

label_0x257af4: ;

label_0x257af8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x257b08;
    r8 = DY_SDK_CALL(objc_enumerationMutation, @[@"minTime", @"maxTime", @"hasMore"]);

label_0x257b08: ;
    r9 = [self manager];
    r10 = hook_or_fn_0x190d78(r9, v8[0]);
    if (r10) goto label_0x257b54;
    r11 = [NSNull null];

label_0x257b54: ;
    r12 = [(id)r6 setObject:v2 forKeyedSubscript:v8[0]];
    if (!(r10 == 0)) goto label_0x257b6c;
    if ((0 + 1) < r7) goto label_0x257af8;
    r13 = [@[@"minTime", @"maxTime", @"hasMore"] countByEnumeratingWithState:&local_0x70 objects:&local_0xb0 count:16];
    if (r13) goto label_0x257af4;
    r14 = [self setCheckpoint:r6];
    *&local_0x68 = /* weak */ self;
    r15 = [self manager];
    r16 = [self account];
    r17 = [DY778ListNativeRequest account:r16 target:0 model:NSClassFromString(@"AWEUserFollowingResponse") invoke:&local_0x40 completion:&local_0x10];
    r18 = [self setRequest:r17];
    r19 = [self render];
    if ((*stack_chk_guard) != (r4 + 1)) goto label_0x257c88;
    return;

label_0x257c88: ;
    goto label_0x257ca8;
    goto label_0x257ca8;
    goto label_0x257cb4;
    r20 = __Unwind_Resume(&local_0x68);

label_0x257b6c: ;
label_0x257b88: ;
label_0x257ca8: ;
label_0x257cb4: ;
    return;
}

// [0x257cb8..0x257fcc]
- (void)startRemoval {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41;
    DYVal local_0x30, local_0x58, local_0x60, local_0x8, local_0xa0;
    DYVal stack_chk_guard, v30, v8;
    r1 = [self waiting];
    if ((r1 & 1)) goto label_0x257f80;
    r2 = [self reading];
    if ((r2 & 1)) goto label_0x257f80;
    r3 = [self removing];
    if ((r3 & 1)) goto label_0x257f80;
    r4 = [self account];
    r5 = hook_or_fn_0x191df0(r4, v30);
    r6 = [(id)r4 isEqual:r5];
    if (!r6) goto label_0x257f80;
    r7 = [NSMutableArray new];
    r8 = [self users];
    r9 = [(id)r8 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r9) goto label_0x257dc8;

label_0x257d48: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x257d58;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r8);

label_0x257d58: ;
    r11 = [self selected];
    r12 = hook_or_fn_0x258580(v8[0]);
    r13 = [(id)r11 containsObject:r12];
    if (!r13) goto label_0x257da8;
    r14 = [self protectedUser:v8[0]];
    if ((r14 & 1)) goto label_0x257db0;
    r15 = [(id)r7 addObject:v8[0]];
    goto label_0x257db0;
    if ((0 + 1) < r9) goto label_0x257d4c;
    r16 = [(id)r8 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r16) goto label_0x257d48;
    r17 = [(id)r7 count];
    if (!r17) goto label_0x257f7c;
    r18 = hook_or_fn_0x271bf0(self, &local_0x60, &local_0xa0);
    if (!(r18 & 1)) goto label_0x257f70;
    r19 = [self setQueue:r7];
    r20 = [self setMore:0];
    r21 = [self setCheckpoint:0];
    r22 = [self setCompleted:0];
    r23 = [self setRemoving:1];
    r24 = [self setFailed:0];
    r25 = DY_SDK_CALL(CACurrentMediaTime, r24, 0, &local_0xa0);
    r26 = [self setNextAt:0];
    r27 = [NSUUID UUID];
    r28 = [(id)r27 UUIDString];
    r29 = [self setToastToken:r28];
    r30 = hook_or_fn_0x191c70(@"listClear.enabled", kCFBooleanTrue, r28, &local_0xa0);
    *&local_0x58 = /* weak */ self;
    r31 = [self toastToken];
    r32 = hook_or_fn_0x192958(@"listClear", r31, @"准备取消选中用户的关注", &local_0x30);
    r33 = [self timer];
    if (!(r33 == 0)) goto label_0x257f60;
    r34 = [NSTimer timerWithTimeInterval:1 repeats:&local_0x8 block:16];
    r35 = [self setTimer:r34];
    r36 = [NSRunLoop mainRunLoop];
    r37 = [self timer];
    r38 = [(id)r36 addTimer:r37 forMode:(*NSRunLoopCommonModes)];
    r39 = [self tick];
    goto label_0x257f7c;

label_0x257f70: ;
    r40 = hook_or_fn_0x192488(@"已有其他清理任务，请先完成或停止");
    if ((*stack_chk_guard) != v8) goto label_0x257f90;
    return;

label_0x257f90: ;
    goto label_0x257fb8;
    goto label_0x257fbc;
    goto label_0x257fb8;
    goto label_0x257fc8;
    r41 = __Unwind_Resume(&local_0x58);

label_0x257d4c: ;
label_0x257da8: ;
label_0x257db0: ;
label_0x257dc8: ;
label_0x257f60: ;
label_0x257f7c: ;
label_0x257f80: ;
label_0x257fb8: ;
label_0x257fbc: ;
label_0x257fc8: ;
    return;
}

// [0x257fcc..0x258330]
- (void)removeNext {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal local_0x48, local_0x8;
    DYVal v0, v29, v30;
    r1 = [self completed];
    r2 = [self queue];
    r3 = [(id)r2 count];
    if (r1 >= r3) goto label_0x258068;
    r4 = [self queue];
    r5 = [self completed];
    r6 = [(id)r4 objectAtIndexedSubscript:r5];
    r7 = hook_or_fn_0x258580(r6, v30, r5);
    r8 = [self protectedUser:r6];
    if (!r8) goto label_0x258158;
    r9 = [self stop];
    r10 = [self setMessage:@"选择或排除条件已变化，请重新确认"];
    r11 = [self render];
    goto label_0x258304;

label_0x258068: ;
    r12 = [(id)v0 setRemoving:0];
    r13 = hook_or_fn_0x271c64(self, 0);
    r14 = [self completed];
    r15 = [NSString stringWithFormat:@"已确认取消关注 %lu 人"];
    r16 = [self setMessage:r15];
    r17 = [self toastToken];
    r18 = [self message];
    r19 = hook_or_fn_0x192d90(@"listClear", r17, r18, 1);
    r20 = [self setToastToken:0];
    r21 = [self timer];
    r22 = [(id)r21 invalidate];
    r23 = [self setTimer:0];
    r24 = [self setQueue:0];
    r25 = [self setManager:0];
    r26 = [self setCheckpoint:0];
    r27 = [self render];
    r28 = [self changed];
    if (r28) goto label_0x25830c;
    [self releaseTransient];
    return;

label_0x258158: ;
    r29 = [DY_SDK_CALL(NSClassFromString, @"AWEUserRelationContext") new];
    r30 = hook_or_fn_0x2718f0(DY_SDK_CALL(NSClassFromString, @"AWEConcernRelation"), @"unfollow:completion:", "v", "@@");
    if (!r30) goto label_0x2582ec;
    r31 = hook_or_fn_0x190f6c(r29, @"user", r28, "@@");
    if (!(r31 & 1)) goto label_0x2582ec;
    r32 = hook_or_fn_0x190f6c(r29, @"needFakeFollow", kCFBooleanFalse, "@@");
    r33 = DY_SDK_CALL(CACurrentMediaTime, r32, @"needFakeFollow", kCFBooleanFalse, "@@");
    r34 = [self setRemoveStartedAt:kCFBooleanFalse];
    r35 = [self setWaiting:1];
    r36 = [self removeStartedAt];
    r37 = [self setWaitingAt:1];
    r38 = [self generation];
    r39 = [self setGeneration:(r38 + 1)];
    *(v29 - 0x68) = /* weak */ self;
    r40 = [self setMessage:@"等待官方确认"];
    r41 = [self account];
    r42 = [DY778ListNativeRequest account:r41 target:r18 model:NSClassFromString(@"AWEUserFollowResponseModel") invoke:&local_0x48 completion:&local_0x8];
    r43 = [self setRequest:r42];
    r44 = [self render];
    goto label_0x258300;
    r45 = [self stop];
    r46 = [self setMessage:@"当前版本取消关注接口不可用"];
    r47 = [self render];

label_0x25830c: ;
    return;
    goto label_0x258318;

label_0x258318: ;
    goto label_0x258328;
    r48 = __Unwind_Resume((&local_0x8 + 0x30));

label_0x2582ec: ;
label_0x258300: ;
label_0x258304: ;
label_0x258328: ;
    return;
}

// [0x258330..0x258334]
- (id)account {
    return self->_account;
}

// [0x258334..0x258338]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x258338..0x25833c]
- (id)message {
    return self->_message;
}

// [0x25833c..0x258340]
- (void)setMessage:(id)message {
    self->_message = message;
    return;
}

// [0x258340..0x258344]
- (id)toastToken {
    return self->_toastToken;
}

// [0x258344..0x258348]
- (void)setToastToken:(id)toastToken {
    self->_toastToken = toastToken;
    return;
}

// [0x258348..0x25834c]
- (id)users {
    return self->_users;
}

// [0x25834c..0x258368]
- (void)setUsers:(id)users {
    self->_users = users;
    return;
}

// [0x258368..0x25836c]
- (id)seen {
    return self->_seen;
}

// [0x25836c..0x258388]
- (void)setSeen:(id)seen {
    self->_seen = seen;
    return;
}

// [0x258388..0x25838c]
- (id)cursors {
    return self->_cursors;
}

// [0x25838c..0x2583a8]
- (void)setCursors:(id)cursors {
    self->_cursors = cursors;
    return;
}

// [0x2583a8..0x2583ac]
- (id)selected {
    return self->_selected;
}

// [0x2583ac..0x2583c8]
- (void)setSelected:(id)selected {
    self->_selected = selected;
    return;
}

// [0x2583c8..0x2583cc]
- (id)excluded {
    return self->_excluded;
}

// [0x2583cc..0x2583e8]
- (void)setExcluded:(id)excluded {
    self->_excluded = excluded;
    return;
}

// [0x2583e8..0x2583ec]
- (id)uncertain {
    return self->_uncertain;
}

// [0x2583ec..0x258408]
- (void)setUncertain:(id)uncertain {
    self->_uncertain = uncertain;
    return;
}

// [0x258408..0x25840c]
- (id)queue {
    return self->_queue;
}

// [0x25840c..0x258428]
- (void)setQueue:(id)queue {
    self->_queue = queue;
    return;
}

// [0x258428..0x25842c]
- (id)manager {
    return self->_manager;
}

// [0x25842c..0x258448]
- (void)setManager:(id)manager {
    self->_manager = manager;
    return;
}

// [0x258448..0x25844c]
- (id)request {
    return self->_request;
}

// [0x25844c..0x258468]
- (void)setRequest:(id)request {
    self->_request = request;
    return;
}

// [0x258468..0x25846c]
- (id)checkpoint {
    return self->_checkpoint;
}

// [0x25846c..0x258488]
- (void)setCheckpoint:(id)checkpoint {
    self->_checkpoint = checkpoint;
    return;
}

// [0x258488..0x25848c]
- (id)timer {
    return self->_timer;
}

// [0x25848c..0x2584a8]
- (void)setTimer:(id)timer {
    self->_timer = timer;
    return;
}

// [0x2584a8..0x2584ac]
- (id /* block */)changed {
    return self->_changed;
}

// [0x2584ac..0x2584b0]
- (void)setChanged:(id /* block */)changed {
    self->_changed = changed;
    return;
}

// [0x2584b0..0x2584b4]
- (BOOL)reading {
    return self->_reading;
}

// [0x2584b4..0x2584b8]
- (void)setReading:(BOOL)reading {
    self->_reading = reading;
    return;
}

// [0x2584b8..0x2584bc]
- (BOOL)removing {
    return self->_removing;
}

// [0x2584bc..0x2584c0]
- (void)setRemoving:(BOOL)removing {
    self->_removing = removing;
    return;
}

// [0x2584c0..0x2584c4]
- (BOOL)waiting {
    return self->_waiting;
}

// [0x2584c4..0x2584c8]
- (void)setWaiting:(BOOL)waiting {
    self->_waiting = waiting;
    return;
}

// [0x2584c8..0x2584cc]
- (BOOL)failed {
    return self->_failed;
}

// [0x2584cc..0x2584d0]
- (void)setFailed:(BOOL)failed {
    self->_failed = failed;
    return;
}

// [0x2584d0..0x2584d4]
- (BOOL)more {
    return self->_more;
}

// [0x2584d4..0x2584d8]
- (void)setMore:(BOOL)more {
    self->_more = more;
    return;
}

// [0x2584d8..0x2584dc]
- (BOOL)excludeMutual {
    return self->_excludeMutual;
}

// [0x2584dc..0x2584e0]
- (void)setExcludeMutual:(BOOL)excludeMutual {
    self->_excludeMutual = excludeMutual;
    return;
}

// [0x2584e0..0x2584e4]
- (BOOL)excludeSpecial {
    return self->_excludeSpecial;
}

// [0x2584e4..0x2584e8]
- (void)setExcludeSpecial:(BOOL)excludeSpecial {
    self->_excludeSpecial = excludeSpecial;
    return;
}

// [0x2584e8..0x2584ec]
- (BOOL)excludeRemark {
    return self->_excludeRemark;
}

// [0x2584ec..0x2584f0]
- (void)setExcludeRemark:(BOOL)excludeRemark {
    self->_excludeRemark = excludeRemark;
    return;
}

// [0x2584f0..0x2584f4]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x2584f4..0x2584f8]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x2584f8..0x2584fc]
- (NSUInteger)pages {
    return self->_pages;
}

// [0x2584fc..0x258500]
- (void)setPages:(NSUInteger)pages {
    self->_pages = pages;
    return;
}

// [0x258500..0x258504]
- (NSUInteger)completed {
    return self->_completed;
}

// [0x258504..0x258508]
- (void)setCompleted:(NSUInteger)completed {
    self->_completed = completed;
    return;
}

// [0x258508..0x25850c]
- (double)nextAt {
    return self->_nextAt;
}

// [0x25850c..0x258510]
- (void)setNextAt:(double)nextAt {
    self->_nextAt = nextAt;
    return;
}

// [0x258510..0x258518]
- (double)waitingAt {
    return self->_waitingAt;
}

// [0x258518..0x258520]
- (void)setWaitingAt:(double)waitingAt {
    self->_waitingAt = waitingAt;
    return;
}

// [0x258520..0x258528]
- (double)removeStartedAt {
    return self->_removeStartedAt;
}

// [0x258528..0x258530]
- (void)setRemoveStartedAt:(double)removeStartedAt {
    self->_removeStartedAt = removeStartedAt;
    return;
}

// [0x258530..0x258580]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
