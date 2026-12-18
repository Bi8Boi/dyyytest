// ============================================================================
//  DY778FansProfileButton.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansProfileButton : UIButton
//  Layout    : Binary Class @ 0x884170 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 6 methods, 32 helper/hook funcs
//  Pref Keys : DYInsCommentDramaAnchorMode, DYInsCommentRemoveAllTabs, DYInsCommentRemoveAllTopTags
//  Class Refs: DKCommentHeaderState, DKHeaderCountPin, NSArray, NSBlock, NSData, NSDictionary, NSError, NSHTTPURLResponse (+16 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x22ea6c..0x22eb6c]
DYVal hook_or_fn_0x22ea6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = [(id)arg0 regions];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (!r2) goto label_0x22eaec;

label_0x22eaac: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x22eabc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x22eabc: ;
    r4 = [(id)arg1 containsObject:v8[0]];
    if ((r4 & 1)) goto label_0x22ead4;
    r5 = hook_or_fn_0x22ebc0(v8[0], 0, v8[0]);
    if ((0 + 1) < r2) goto label_0x22eab0;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (r6) goto label_0x22eaac;
    r7 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r7) goto label_0x22eb44;

label_0x22eb08: ;
    if ((*v8) == (*v8)) goto label_0x22eb18;
    r8 = DY_SDK_CALL(objc_enumerationMutation, arg1);
    r9 = hook_or_fn_0x22ebc0((*v8)[0], 2);
    r10 = hook_or_fn_0x02d0ac((*v8)[0], 2);
    if ((0 + 1) < r7) goto label_0x22eb0c;
    r11 = [(id)arg1 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r11) goto label_0x22eb08;
    r12 = [(id)arg0 setRegions:arg1];
    if ((*stack_chk_guard) != (*v8)) goto label_0x22eb68;
    return arg0;

label_0x22eb68: ;

label_0x22eab0: ;
label_0x22ead4: ;
label_0x22eaec: ;
label_0x22eb0c: ;
label_0x22eb18: ;
label_0x22eb44: ;
    return (DYVal)DYVal();
}

// [0x22eb6c..0x22ebc0]
DYVal hook_or_fn_0x22eb6c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be3d, arg2, arg3);
    if (!r1) goto label_0x22eba8;
    r2 = [(id)r1 boolValue];
    goto label_0x22ebac;
    r3 = [(id)arg0 isHidden];
    return r3;

label_0x22eba8: ;
label_0x22ebac: ;
    return (DYVal)DYVal();
}

// [0x22ebc0..0x22ed84] // Refs: NSArray, NSNumber
DYVal hook_or_fn_0x22ebc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x8;
    DYVal stack_chk_guard, v30, w8;
    if (!arg0) goto label_0x22ed5c;
    r1 = hook_or_fn_0x02d0ac(arg0, arg1, v30, arg3);
    r2 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be3f, v30, arg3);
    r3 = hook_or_fn_0x22eb6c(arg0, 0x88be3f, v30, arg3);
    if (arg1 != 2) goto label_0x22ecd0;
    if (r2) goto label_0x22ecd0;
    r4 = [NSNumber numberWithBool:r3];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be3d, r4, 1);
    r6 = [(id)arg0 isUserInteractionEnabled];
    r7 = [NSNumber numberWithBool:r6];
    r8 = [(id)arg0 accessibilityElementsHidden];
    r9 = [NSNumber numberWithBool:r8];
    r10 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be3f, r10, 1);
    r12 = [(id)arg0 setUserInteractionEnabled:0];
    r13 = [(id)arg0 setAccessibilityElementsHidden:1];
    goto label_0x22ed28;

label_0x22ecd0: ;
    if (((r2 == 0) ? 0 : w8) != 1) goto label_0x22ed70;
    r14 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be3f, 0, 1);
    r15 = [(id)r2 objectAtIndexedSubscript:0];
    r16 = [(id)r15 boolValue];
    r17 = [(id)arg0 setUserInteractionEnabled:r16];
    r18 = [(id)r2 objectAtIndexedSubscript:1];
    r19 = [(id)r18 boolValue];
    r20 = [(id)arg0 setAccessibilityElementsHidden:r19];

label_0x22ed28: ;
    r21 = [(id)arg0 isHidden];
    if (((arg1 != 2) ? r3 : (0 + 1)) == r21) goto label_0x22ed54;
    g_data_0x88be40 = 1;
    r22 = [(id)arg0 setHidden:((arg1 != 2) ? r3 : (0 + 1))];
    g_data_0x88be40 = 0;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x22ed80;
    return arg0;

label_0x22ed70: ;
    if (((arg1 != 2) ? r3 : (0 + 1)) == 2) goto label_0x22ed28;
    if (r2) goto label_0x22ed28;
    goto label_0x22ed58;

label_0x22ed80: ;

label_0x22ed54: ;
label_0x22ed58: ;
label_0x22ed5c: ;
    return (DYVal)DYVal();
}

// [0x22ed84..0x22ee74] // Refs: DKHeaderCountPin
DYVal hook_or_fn_0x22ed84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    if (!arg0) goto label_0x22ee64;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be41, v30, arg3);
    if (d8 ls 0.0) goto label_0x22ee18;
    if (r1) goto label_0x22edf0;
    r2 = [DKHeaderCountPin new];
    r3 = [(id)arg0 frame];
    r4 = [(id)r2 setHostFrame:v30];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be41, r2, 1);
    r6 = [(id)r2 setRow:arg1];
    r7 = [(id)r2 setRowHeight:arg1];
    r8 = [(id)r2 hostFrame];
    r9 = hook_or_fn_0x22dea8(arg0, r2, arg1, 1);
    goto label_0x22ee30;

label_0x22ee18: ;
    if (!r2) goto label_0x22ee64;
    r10 = [(id)r2 hostFrame];
    r11 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be41, 0, 1);
    r12 = [(id)arg0 frame];
    r13 = DY_SDK_CALL(CGRectEqualToRect, r12, 0x88be41, 0, 1);
    if ((r13 & 1)) goto label_0x22ee5c;
    g_data_0x88be40 = 1;
    r14 = [(id)arg0 setFrame:CGRectMake(d0, d1, d2, d3)];
    g_data_0x88be40 = 0;
    return arg0;

label_0x22edf0: ;
label_0x22ee30: ;
label_0x22ee5c: ;
label_0x22ee64: ;
    return (DYVal)DYVal();
}

// [0x22ee74..0x22eecc]
DYVal hook_or_fn_0x22ee74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    r1 = [(id)arg0 scheduled];
    if ((r1 & 1)) goto label_0x22eec0;
    r2 = [(id)arg0 setScheduled:1];
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, 1, arg3);
    return arg0;

label_0x22eec0: ;
    return (DYVal)DYVal();
}

// [0x22eecc..0x22f0b8]
DYVal hook_or_fn_0x22eecc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v0;
    r1 = [arg0[0x20] setScheduled:0];
    r2 = [arg0[0x20] section];
    if (!r2) goto label_0x22ef78;
    r3 = [arg0[0x20] cell];
    if (!r3) goto label_0x22ef78;
    r4 = [arg0[0x20] hasTopState];
    if (!r4) goto label_0x22efc0;
    r5 = [arg0[0x20] nativeTop];
    if (!r5) goto label_0x22efc0;
    r6 = [arg0[0x20] nativeTop];
    r7 = [arg0[0x20] collapsed];
    if (!r7) goto label_0x22ef80;
    r8 = [arg0[0x20] countLabel];
    goto label_0x22ef88;

label_0x22ef78: ;
    return v0;

label_0x22ef80: ;
    r9 = [(id)v0 onlyCount];

label_0x22ef88: ;
    r10 = [arg0[0x20] collapsed];
    if (!(r10 & 1)) goto label_0x22ef9c;
    goto label_0x22efa8;

label_0x22ef9c: ;
    r11 = [arg0[0x20] hasBiz];
    r12 = (r6[0x10])(r6, r9, r11);
    if (!r7) goto label_0x22efbc;

label_0x22efc0: ;
    r13 = [arg0[0x20] section];
    r14 = hook_or_fn_0x22dcec(r13, @"viewController");
    r15 = DY_SDK_CALL(NSSelectorFromString, @"segmentedControlForSectionController:", @"viewController");
    r16 = [arg0[0x20] tabSection];
    if (!r16) goto label_0x22f040;
    r17 = DY_SDK_CALL(objc_opt_respondsToSelector, r14, r15);
    if (!(r17 & 1)) goto label_0x22f040;
    r18 = [arg0[0x20] tabSection];
    r19 = objc_msgSend(r14, r15, r18);

label_0x22f040: ;
    r20 = [arg0[0x20] nativeHeight];
    if (!r20) goto label_0x22f08c;
    r21 = [arg0[0x20] nativeHeight];
    r22 = [arg0[0x20] height];
    r23 = hook_or_fn_0x22f0b8(arg0[0x20]);
    r24 = (r21[0x10])(r21);

label_0x22f08c: ;
    r25 = [arg0[0x20] section];
    r26 = [(id)r25 updateLayout:0 completion:0];
    return r14;

label_0x22efa8: ;
label_0x22efbc: ;
    return (DYVal)DYVal();
}

// [0x22f0b8..0x22f0f0]
DYVal hook_or_fn_0x22f0b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)arg0 collapsed];
    if (!r1) goto label_0x22f0e0;
    r2 = [(id)arg0 retainedHeight];
    return arg0;

label_0x22f0e0: ;
    return (DYVal)DYVal();
}

// [0x22f0f0..0x22f188] // GlobalBlock struct @ 0x743d40 | Keys: DYInsCommentDramaAnchorMode | Refs: NSDictionary
DYVal __global_block_invoke_0x22f0f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = [NSDictionary dictionaryWithObjects:&local_0x20 forKeys:&local_0x8 count:3];
    g_data_0x88e410 = r1;
    if ((*stack_chk_guard) != g_data_0x88e410) goto label_0x22f184;
    return g_data_0x88e410;

label_0x22f184: ;
    return (DYVal)DYVal();
}

// [0x22f188..0x22f2ac] // GlobalBlock struct @ 0x743d20 | Refs: NSArray
DYVal __global_block_invoke_0x22f188(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x18, local_0x28, local_0x38, local_0x48, local_0x8;
    DYVal stack_chk_guard;
    r1 = [NSArray arrayWithObjects:&local_0x38 count:2];
    r2 = [NSArray arrayWithObjects:&local_0x28 count:2];
    r3 = [NSArray arrayWithObjects:&local_0x18 count:2];
    r4 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r5 = [NSArray arrayWithObjects:&local_0x48 count:4];
    g_data_0x88e400 = r5;
    if ((*stack_chk_guard) != g_data_0x88e400) goto label_0x22f2a8;
    return r1;

label_0x22f2a8: ;
    return (DYVal)DYVal();
}

// [0x22f2ac..0x22f374] // Refs: DKCommentHeaderState
DYVal hook_or_fn_0x22f2ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be3e, arg2, arg3);
    if (r1) goto label_0x22f2f0;
    r2 = [DKCommentHeaderState new];
    r3 = [(id)r2 setSection:arg0];
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be3e, r2, 1);
    r5 = hook_or_fn_0x22dcec(arg0, @"viewController", r2, 1);
    r6 = hook_or_fn_0x22de70(r5, @"AWECommentPanelContainerSwiftImpl.CommentContainerInnerViewController", r2, 1);
    if (!r6) goto label_0x22f360;
    r7 = DY_SDK_CALL(objc_getAssociatedObject, r5, 0x88be3e, r2, 1);
    if (r7 == r2) goto label_0x22f35c;
    r8 = [(id)r7 tabSection];
    r9 = [(id)r2 setTabSection:r8];
    r10 = DY_SDK_CALL(objc_setAssociatedObject, r5, 0x88be3e, r2, 1);
    return r2;

label_0x22f2f0: ;
label_0x22f35c: ;
label_0x22f360: ;
    return (DYVal)DYVal();
}

// [0x22f374..0x22f3b4]
DYVal hook_or_fn_0x22f374(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)*(arg0 + 0x28) setHeight:arg2];
    r2 = hook_or_fn_0x22f0b8(*(arg0 + 0x28), arg1, arg2, arg3);
    r3 = (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);
    return *(arg0 + 0x28);
}

// [0x22f3b4..0x22f450]
DYVal hook_or_fn_0x22f3b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [(id)*(arg0 + 0x28) setOnlyCount:arg1];
    r2 = [(id)*(arg0 + 0x28) setHasBiz:arg2];
    r3 = [(id)*(arg0 + 0x28) setHasTopState:1];
    r4 = [(id)*(arg0 + 0x28) collapsed];
    if (!r4) goto label_0x22f420;
    r5 = [(id)*(arg0 + 0x28) countLabel];
    goto label_0x22f420;
    r6 = [(id)*(arg0 + 0x28) collapsed];
    r7 = (arg0[0x20][0x10])(arg0[0x20], (r5 != 0), 1, arg3);
    if (!r4) goto label_0x22f444;

label_0x22f444: ;
    return *(arg0 + 0x28);

label_0x22f420: ;
    return (DYVal)DYVal();
}

// [0x22f450..0x22f4a4] // GlobalBlock struct @ 0x743c20 | Keys: DYInsCommentRemoveAllTabs
DYVal __global_block_invoke_0x22f450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsCommentRemoveAllTabs", @"移除全部评论区分页", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x22f4a4, 0, arg3);
    return r1;
}

// [0x22f4a4..0x22f4c0] // GlobalBlock struct @ 0x743c40
DYVal __global_block_invoke_0x22f4a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x22c654(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x22f4b8;
    r2 = hook_or_fn_0x22c70c(r1, arg1, arg2, arg3);

label_0x22f4b8: ;
    return hook_or_fn_0x4b5278();
}

// [0x22f4c0..0x22f514] // GlobalBlock struct @ 0x743be0 | Keys: DYInsCommentRemoveAllTopTags
DYVal __global_block_invoke_0x22f4c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsCommentRemoveAllTopTags", @"移除全部评论区顶部标签", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x22f514, 0, arg3);
    return r1;
}

// [0x22f514..0x22f530] // GlobalBlock struct @ 0x743c00
DYVal __global_block_invoke_0x22f514(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x22c654(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x22f528;
    r2 = hook_or_fn_0x22c70c(r1, arg1, arg2, arg3);

label_0x22f528: ;
    return hook_or_fn_0x4b5278();
}

// [0x22f530..0x22f570]
DYVal hook_or_fn_0x22f530(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return ((arg0 == 2) ? @"移除" : ((arg0 == 1) ? @"隐藏" : @"显示"));
}

// [0x22f570..0x22f6cc] // Refs: NSMutableSet, NSThread, TTNetworkManagerChromium
DYVal hook_or_fn_0x22f570(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x30, local_0x50;
    DYVal v0, v29;
    r1 = [NSThread isMainThread];
    if (!r1) goto label_0x22f6a0;
    if (g_data_0x88bb30) goto label_0x22f5bc;
    r2 = [NSMutableSet new];
    g_data_0x88bb30 = r2;

label_0x22f5bc: ;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"buildJSONHttpTask:params:method:needCommonParams:headerField:requestSerializer:responseSerializer:autoResume:verifyRequest:isCustomizedCookie:callback:callbackWithResponse:dispatch_queue:entrySelector:");
    r4 = hook_or_fn_0x22f82c(DY_SDK_CALL(NSClassFromString, @"TTNetworkManagerChromium"), @"buildJSONHttpTask:params:method:needCommonParams:headerField:requestSerializer:responseSerializer:autoResume:verifyRequest:isCustomizedCookie:callback:callbackWithResponse:dispatch_queue:entrySelector:", "@@@B@##BBB@@@:", &local_0x50);
    r5 = DY_SDK_CALL(NSSelectorFromString, @"buildJSONHttpTask:params:method:needCommonParams:commonParamLevel:headerField:requestSerializer:responseSerializer:autoResume:verifyRequest:isCustomizedCookie:callback:callbackWithResponse:dispatch_queue:entrySelector:", @"buildJSONHttpTask:params:method:needCommonParams:headerField:requestSerializer:responseSerializer:autoResume:verifyRequest:isCustomizedCookie:callback:callbackWithResponse:dispatch_queue:entrySelector:", "@@@B@##BBB@@@:", &local_0x50);
    r6 = hook_or_fn_0x22f82c(DY_SDK_CALL(NSClassFromString, @"TTNetworkManagerChromium"), @"buildJSONHttpTask:params:method:needCommonParams:commonParamLevel:headerField:requestSerializer:responseSerializer:autoResume:verifyRequest:isCustomizedCookie:callback:callbackWithResponse:dispatch_queue:entrySelector:", "@@@Bi@##BBB@@@:", &local_0x0);
    r7 = __Block_object_dispose(&local_0x30, 8, "@@@Bi@##BBB@@@:", &local_0x0);
    r8 = __Block_object_dispose((v29 - 0x50), 8, "@@@Bi@##BBB@@@:", &local_0x0);

label_0x22f6a0: ;
    return v0;
    r9 = __Block_object_dispose(&local_0x30, 8);
    goto label_0x22f6c4;
    goto label_0x22f6c0;

label_0x22f6c0: ;
    r10 = __Block_object_dispose((v29 - 0x50), 8);
    r11 = __Unwind_Resume(v0, 8);

label_0x22f6c4: ;
    return (DYVal)DYVal();
}

// [0x22f6cc..0x22f82c]
DYVal hook_or_fn_0x22f6cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v23, v29, v4;
    r1 = [(id)v4 isEqual:@"GET"];
    if (!r1) goto label_0x22f780;
    r2 = hook_or_fn_0x22fa90(v29[0x20], arg2, @"GET", arg3);
    r3 = [(id)v4 isEqual:@"GET"];
    if (!r3) goto label_0x22f7a4;
    r4 = hook_or_fn_0x22fa90(v23, arg2, @"GET", arg3);

label_0x22f7a4: ;
    r5 = (v29[0x18])(arg0, arg2);
    if (!r3) goto label_0x22f7f8;

label_0x22f7f8: ;
    if (!r1) goto label_0x22f800;
    return r5;

label_0x22f780: ;
label_0x22f800: ;
    return (DYVal)DYVal();
}

// [0x22f82c..0x22f928] // Refs: NSMethodSignature
DYVal hook_or_fn_0x22f82c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal v4;
    r1 = [(id)g_data_0x88bb30 containsObject:arg1];
    if ((r1 & 1)) goto label_0x22f918;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg1, arg3);
    r3 = DY_SDK_CALL(class_getInstanceMethod, arg0, r2, arg1, arg3);
    if (!r3) goto label_0x22f918;
    r4 = DY_SDK_CALL(method_getTypeEncoding, r3, r2, arg1, arg3);
    r5 = [NSMethodSignature signatureWithObjCTypes:r4];
    r6 = [(id)r5 methodReturnType];
    if ((*r6) != 64) goto label_0x22f914;
    r7 = [(id)r5 numberOfArguments];
    r8 = DY_SDK_CALL(strlen, arg2, r2, r4, arg3);
    if (r7 != (r8 + 2)) goto label_0x22f914;

label_0x22f8bc: ;
    if (!arg2[0]) goto label_0x22f8e8;
    r9 = [(id)r5 getArgumentTypeAtIndex:(0 + 2)];
    if ((*r9) == arg2[0]) goto label_0x22f8bc;
    goto label_0x22f914;

label_0x22f8e8: ;
    r10 = DY_SDK_CALL(imp_implementationWithBlock, arg3);
    r11 = hook_or_fn_0x190c48(arg0, r2, r10, v4);
    if (!r11) goto label_0x22f910;
    r12 = [(id)g_data_0x88bb30 addObject:arg1];
    goto label_0x22f914;
    r13 = DY_SDK_CALL(imp_removeBlock, r10, r2, arg1, v4);
    return arg1;

label_0x22f910: ;
label_0x22f914: ;
label_0x22f918: ;
    return (DYVal)DYVal();
}

// [0x22f928..0x22fa90]
DYVal hook_or_fn_0x22f928(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v23, v29, v4;
    r1 = [(id)v4 isEqual:@"GET"];
    if (!r1) goto label_0x22f9e0;
    r2 = hook_or_fn_0x22fa90(v29[0x28], arg2, @"GET", arg3);
    r3 = [(id)v4 isEqual:@"GET"];
    if (!r3) goto label_0x22fa04;
    r4 = hook_or_fn_0x22fa90(v23, arg2, @"GET", arg3);

label_0x22fa04: ;
    r5 = (v29[0x10][0x8][0x18])(arg0, arg2);
    if (!r3) goto label_0x22fa5c;

label_0x22fa5c: ;
    if (!r1) goto label_0x22fa64;
    return r5;

label_0x22f9e0: ;
label_0x22fa64: ;
    return (DYVal)DYVal();
}

// [0x22fa90..0x22fbdc]
DYVal hook_or_fn_0x22fa90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x48, local_0x8;
    DYVal v29, v30;
    if (!arg0) goto label_0x22fb44;
    r1 = hook_or_fn_0x22c258(arg1, arg1, v30, arg3);
    if (!(r1 & 1)) goto label_0x22fb44;
    r2 = hook_or_fn_0x211e1c((v29 - 0x38), arg1, v30, arg3);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x22fbbc;
    r4 = hook_or_fn_0x22fbdc(arg0, 2, v30, arg3);
    if (!r4) goto label_0x22fb50;
    r5 = [(id)arg0 copy];
    r6 = [&local_0x48 copy];
    goto label_0x22fbb0;
    goto label_0x22fbc8;
    r7 = hook_or_fn_0x22fbdc(arg0, 3, v30, arg3);
    if (!r7) goto label_0x22fbbc;
    r8 = [(id)arg0 copy];
    r9 = [&local_0x8 copy];

label_0x22fbb0: ;
    goto label_0x22fbc4;
    return arg0;

label_0x22fb44: ;
label_0x22fb50: ;
label_0x22fbbc: ;
label_0x22fbc4: ;
label_0x22fbc8: ;
    return (DYVal)DYVal();
}

// [0x22fbdc..0x22fcd0] // Refs: NSBlock, NSMethodSignature
DYVal hook_or_fn_0x22fbdc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal cond, w1;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"NSBlock"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x22fcb8;
    if (!((arg0[0x8] >> 30) & 1)) goto label_0x22fcb8;
    if (!arg0[0x18]) goto label_0x22fcb8;
    if (!arg0[0x18][((cond == 0) ? 16 : 32)]) goto label_0x22fcb8;
    r2 = [NSMethodSignature signatureWithObjCTypes:arg0[0x18][((cond == 0) ? 16 : 32)]];
    r3 = [(id)r2 numberOfArguments];
    if (r3 != (arg1 + 1)) goto label_0x22fc90;
    r4 = [(id)r2 methodReturnType];
    if ((*r4) != 0x76) goto label_0x22fc90;
    if (r4[0x1]) goto label_0x22fc90;

label_0x22fc70: ;
    if (r3 == 1) goto label_0x22fc9c;
    r5 = [(id)r2 getArgumentTypeAtIndex:1];
    if ((*r5) == 64) goto label_0x22fc70;

label_0x22fc90: ;
    goto label_0x22fcbc;

label_0x22fc9c: ;
    goto label_0x22fc94;
    goto label_0x22fca8;

label_0x22fca8: ;
    if (w1 != 1) goto label_0x22fccc;
    r6 = DY_SDK_CALL(objc_begin_catch);
    r7 = DY_SDK_CALL(objc_end_catch, r6);

label_0x22fcb8: ;
    return 0;

label_0x22fccc: ;
    r8 = __Unwind_Resume();

label_0x22fc94: ;
label_0x22fcbc: ;
    return (DYVal)DYVal();
}

// [0x22fcd0..0x22fdc8] // Refs: NSArray, NSNull
DYVal hook_or_fn_0x22fcd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal stack_chk_guard, v24, v25, w1;
    if (arg1) goto label_0x22fd1c;
    r1 = [NSNull null];

label_0x22fd1c: ;
    if (arg2) goto label_0x22fd3c;
    r2 = [NSNull null];

label_0x22fd3c: ;
    r3 = [NSArray arrayWithObjects:&local_0x8 count:2];
    r4 = hook_or_fn_0x22fefc(v25, arg0[0x38], v24, r3);
    if (!(arg2 == 0)) goto label_0x22fd7c;

label_0x22fd7c: ;
    if (arg1) goto label_0x22fd84;

label_0x22fd84: ;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x22fda8;
    return arg1;

label_0x22fda8: ;
    if (!w1) goto label_0x22fdc4;
    if (w1 != 1) goto label_0x22fdc4;
    r5 = DY_SDK_CALL(objc_begin_catch);
    r6 = DY_SDK_CALL(objc_end_catch, r5);
    goto label_0x22fd84;

label_0x22fdc4: ;
    r7 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x22fdc8..0x22fefc] // Refs: NSArray, NSNull
DYVal hook_or_fn_0x22fdc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x10;
    DYVal stack_chk_guard, v26, v27, w1;
    if (arg1) goto label_0x22fe1c;
    r1 = [NSNull null];

label_0x22fe1c: ;
    if (arg2) goto label_0x22fe3c;
    r2 = [NSNull null];

label_0x22fe3c: ;
    if (arg3) goto label_0x22fe5c;
    r3 = [NSNull null];

label_0x22fe5c: ;
    r4 = [NSArray arrayWithObjects:&local_0x10 count:3];
    r5 = hook_or_fn_0x22fefc(v27, arg0[0x38], v26, r4);
    if (!(arg3 == 0)) goto label_0x22fea0;

label_0x22fea0: ;
    if (arg2) goto label_0x22fea8;

label_0x22fea8: ;
    if (arg1) goto label_0x22feb0;

label_0x22feb0: ;
    return (arg0[0x30][0x10])(arg0[0x30], arg1, arg2, arg3);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x22fedc;
    return arg1;

label_0x22fedc: ;
    if (!w1) goto label_0x22fef8;
    if (w1 != 1) goto label_0x22fef8;
    r6 = DY_SDK_CALL(objc_begin_catch);
    r7 = DY_SDK_CALL(objc_end_catch, r6);
    goto label_0x22feb0;

label_0x22fef8: ;
    r8 = __Unwind_Resume();
    return (DYVal)DYVal();
}

// [0x22fefc..0x2303fc] // Refs: NSData, NSDictionary, NSError, NSHTTPURLResponse
DYVal hook_or_fn_0x22fefc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50;
    DYVal local_0x110, local_0x160, local_0x1e0, local_0x260, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [(id)arg3 countByEnumeratingWithState:&local_0xd0 objects:&local_0x260 count:16];
    if (!r1) goto label_0x22ff94;

label_0x22ff50: ;

label_0x22ff54: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x22ff64;
    r2 = DY_SDK_CALL(objc_enumerationMutation, arg3);

label_0x22ff64: ;
    r3 = [NSError class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r3);
    if ((r4 & 1)) goto label_0x2303d4;
    if ((0 + 1) < r1) goto label_0x22ff54;
    r5 = [(id)arg3 countByEnumeratingWithState:&local_0xd0 objects:&local_0x260 count:16];
    if (r5) goto label_0x22ff50;
    r6 = [(id)arg3 countByEnumeratingWithState:&local_0x90 objects:&local_0x1e0 count:16];
    if (!r6) goto label_0x230010;

label_0x22ffb8: ;
    if ((*v8) == (*v8)) goto label_0x22ffc8;
    r7 = DY_SDK_CALL(objc_enumerationMutation, arg3);

label_0x22ffc8: ;
    r8 = [NSHTTPURLResponse class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x22fff8;
    r10 = [v8[0] statusCode];
    if (r10 < 0xc8) goto label_0x2303d4;
    r11 = [v8[0] statusCode];
    if (r11 > 0x12b) goto label_0x2303d4;
    if ((0 + 1) < r6) goto label_0x22ffbc;
    r12 = [(id)arg3 countByEnumeratingWithState:&local_0x90 objects:&local_0x1e0 count:16];
    if (r12) goto label_0x22ffb8;
    r13 = [(id)arg3 countByEnumeratingWithState:&local_0x50 objects:&local_0x160 count:16];
    if (!r13) goto label_0x2303d4;

label_0x230054: ;
    if ((*v8) == (*v8)) goto label_0x23006c;
    r14 = DY_SDK_CALL(objc_enumerationMutation, arg3);

label_0x23006c: ;
    r15 = [NSDictionary class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r15);
    if ((r16 & 1)) goto label_0x230098;
    r17 = [NSData class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r17);
    if (!(r18 & 1)) goto label_0x2303b8;
    r19 = [(id)arg0 length];
    if (!r19) goto label_0x2303ac;
    r20 = hook_or_fn_0x22c258(arg2, r17);
    if (!r20) goto label_0x2303ac;
    r21 = hook_or_fn_0x22a318(v8[0], r17);
    r22 = [(id)r21 objectForKeyedSubscript:@"status_code"];
    r23 = [(id)r22 description];
    r24 = [(id)r23 isEqual:@"0"];
    if (!r24) goto label_0x2303a0;
    r25 = [(id)r21 objectForKeyedSubscript:@"data"];
    r26 = hook_or_fn_0x227e98(r25, r17, @"data");
    r27 = [(id)arg2 description];
    r28 = [NSURLComponents componentsWithString:r27];
    r29 = [(id)r28 path];
    r30 = [(id)r29 containsString:@"user_auto_light_up_list"];
    if (!r30) goto label_0x2301e8;
    r31 = hook_or_fn_0x22b08c(r21, r17, @"user_auto_light_up_list");
    r32 = [(id)r31 objectForKeyedSubscript:@"entries"];
    r33 = [(id)r31 objectForKeyedSubscript:@"revoked"];
    goto label_0x230320;

label_0x2301e8: ;
    r34 = [(id)r26 objectForKeyedSubscript:@"user_profile"];
    r35 = [NSMutableDictionary new];
    r36 = hook_or_fn_0x22a318(r34, @"user_profile");
    r37 = hook_or_fn_0x22a46c(r36, r35, 0, 0);
    r38 = hook_or_fn_0x22b08c(r34, r35, 0, 0);
    r39 = [(id)r38 objectForKeyedSubscript:@"entries"];
    r40 = [(id)r39 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xf0) count:16];
    if (!r40) goto label_0x2302dc;

label_0x230288: ;

label_0x23028c: ;
    if ((*v8) == (*0x1000)) goto label_0x23029c;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r39);

label_0x23029c: ;
    r42 = [v8[0] objectForKeyedSubscript:@"uid"];
    r43 = [(id)r35 setObject:v8[0] forKeyedSubscript:r42];
    if ((0 + 1) < r40) goto label_0x23028c;
    r44 = [(id)r39 countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xf0) count:16];
    if (r44) goto label_0x230288;
    r45 = [(id)r35 allValues];
    r46 = [(id)r45 sortedArrayUsingComparator:__global_block_0x22b8e8];
    r47 = [(id)r46 count];
    if (r47) goto label_0x230338;
    r48 = NSArray0__struct.count;
    if (!r48) goto label_0x23038c;
    r49 = DY_SDK_CALL(dispatch_async, dispatch_main_q, (v29 - 0xf0), __global_block_0x22b8e8, (v29 - 0xf0));
    if ((0 + 1) < r46) goto label_0x230060;
    r50 = [(id)arg3 countByEnumeratingWithState:&local_0x50 objects:&local_0x160 count:16];
    if (r50) goto label_0x230054;
    if ((*stack_chk_guard) != arg1) goto label_0x2303f8;
    return r42;

label_0x2303f8: ;

label_0x22ff94: ;
label_0x22ffbc: ;
label_0x22fff8: ;
label_0x230010: ;
label_0x230060: ;
label_0x230098: ;
label_0x2302dc: ;
label_0x230320: ;
label_0x230338: ;
label_0x23038c: ;
label_0x2303a0: ;
label_0x2303ac: ;
label_0x2303b8: ;
label_0x2303d4: ;
    return (DYVal)DYVal();
}

// [0x23060c..0x2309a8] // Refs: NSDictionary, NSString
DYVal hook_or_fn_0x23060c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x2306c0;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be43, arg2, arg3);
    r2 = hook_or_fn_0x2466bc(arg0, @[@"context", @"profileContext"], arg2, arg3);
    r3 = hook_or_fn_0x2465d8(arg0, @"headerView", arg2, arg3);
    r4 = hook_or_fn_0x2466bc(r3, @[@"context", @"profileContext"], arg2, arg3);
    r5 = hook_or_fn_0x2465d8(arg0, @"profileUser", arg2, arg3);
    if (!r5) goto label_0x2306c8;
    goto label_0x230744;

label_0x2306c0: ;
    goto label_0x23098c;

label_0x2306c8: ;
    r6 = hook_or_fn_0x2466bc(r2, @[@"userModel", @"user"]);
    if (!r6) goto label_0x2306f4;
    goto label_0x230740;

label_0x2306f4: ;
    r7 = hook_or_fn_0x2465d8(arg0, @"userModel");
    if (!r7) goto label_0x230720;
    goto label_0x23073c;

label_0x230720: ;
    r8 = hook_or_fn_0x2466bc(r4, @[@"userModel", @"user"]);
    r9 = hook_or_fn_0x23e2a8(r8, @[@"userModel", @"user"]);
    if (!r9) goto label_0x230768;
    if (r9) goto label_0x230864;
    goto label_0x230948;

label_0x230768: ;
    r10 = hook_or_fn_0x2466bc(r2, @[@"userId", @"userID"]);
    if (!r10) goto label_0x230798;
    goto label_0x2307e4;

label_0x230798: ;
    r11 = hook_or_fn_0x2466bc(r4, @[@"userId", @"userID"]);
    if (!r11) goto label_0x2307c4;
    goto label_0x2307e4;

label_0x2307c4: ;
    r12 = hook_or_fn_0x2465d8(arg0, @"userId");

label_0x2307e4: ;
    r13 = hook_or_fn_0x246b88(r12);
    if (!1) goto label_0x230800;

label_0x230800: ;
    if (r10) goto label_0x230808;
    r14 = hook_or_fn_0x246c80(r13);
    if (!r14) goto label_0x230858;
    r15 = [NSDictionary dictionaryWithObjects:(v29 - 0x68) forKeys:(v29 - 0x70) count:1];
    r16 = hook_or_fn_0x23e2a8(r15, (v29 - 0x68), (v29 - 0x70));
    goto label_0x23085c;

label_0x230858: ;
    if (!0) goto label_0x230948;

label_0x230864: ;
    if (!r1) goto label_0x230948;
    r17 = hook_or_fn_0x23ea8c(0, r1);
    if (!r17) goto label_0x230948;
    r18 = [(id)r1 mutableCopy];
    r19 = [0 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r19) goto label_0x230930;

label_0x2308a4: ;
    if ((*v8) == (*v8)) goto label_0x2308b4;
    r20 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x2308b4: ;
    r21 = [0 objectForKeyedSubscript:v8[0]];
    r22 = [NSString class];
    r23 = DY_SDK_CALL(objc_opt_isKindOfClass, r21, r22, v8[0]);
    if (!(r23 & 1)) goto label_0x230918;
    r24 = [0 objectForKeyedSubscript:v8[0]];
    r25 = [(id)r24 length];
    if (!r25) goto label_0x23091c;
    r26 = [0 objectForKeyedSubscript:v8[0]];
    r27 = [(id)r18 setObject:r26 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r19) goto label_0x2308a8;
    r28 = [0 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r28) goto label_0x2308a4;
    goto label_0x230974;

label_0x230948: ;
    r29 = DY_SDK_CALL(NSSelectorFromString, @"profileUser");
    r30 = DY_SDK_CALL(objc_opt_respondsToSelector, @selector(iconOnlyMode), r29);
    if (!(r30 & 1)) goto label_0x230968;
    goto label_0x230974;

label_0x230968: ;
    if ((*stack_chk_guard) != v8) goto label_0x2309a4;
    return ((0 != 0) ? 0 : r24);

label_0x2309a4: ;

label_0x23073c: ;
label_0x230740: ;
label_0x230744: ;
label_0x230808: ;
label_0x23085c: ;
label_0x2308a8: ;
label_0x230918: ;
label_0x23091c: ;
label_0x230930: ;
label_0x230974: ;
label_0x23098c: ;
    return (DYVal)DYVal();
}

// [0x2309a8..0x230a24]
DYVal hook_or_fn_0x2309a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [(id)g_data_0x88e420 allObjects];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x230a0c;

label_0x2309e0: ;
    if ((*v8) == g_data_0x88e000) goto label_0x2309f0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x230a24((*v8)[0]);
    if ((0 + 1) < r2) goto label_0x2309e4;
    r5 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x2309e0;
    if ((*stack_chk_guard) != (*v8)) goto label_0x230a20;
    return r1;

label_0x230a20: ;

label_0x2309e4: ;
label_0x2309f0: ;
label_0x230a0c: ;
    return (DYVal)DYVal();
}

// [0x230a24..0x2311d8] // Refs: DY778FansProfileButton, NSArray, NSHashTable, NSMutableArray
DYVal hook_or_fn_0x230a24(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88;
    DYVal local_0x110, local_0x150, local_0x190, local_0x210, local_0x290, local_0x310, local_0x320, local_0x3a0, local_0x50, local_0x90, local_0xd0;
    DYVal cond, stack_chk_guard, v2, v3, v8;
    double d0 = 0.0, d1 = 0.0, d11 = 0.0, d14 = 0.0, d15 = 0.0, d2 = 0.0, d3 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x2465d8(arg0, @"containerCoordinator", arg2, arg3);
    r2 = hook_or_fn_0x2465d8(r1, @"view", arg2, arg3);
    if (!r2) goto label_0x230a88;
    goto label_0x230aa4;

label_0x230a88: ;
    r3 = hook_or_fn_0x2465d8(arg0, @"navigationContainerView");
    r4 = [UIView class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4);
    r6 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be44);
    if (!r6) goto label_0x230b54;
    r7 = [(id)r6 superview];
    if (r7 == ((cond != 0) ? r3 : 0)) goto label_0x230b54;
    r8 = [(id)r6 superview];
    if (!r8) goto label_0x230b40;
    r9 = DY_SDK_CALL(objc_getAssociatedObject, r8, 0x88be44);
    if (r9 != r6) goto label_0x230b40;
    r10 = DY_SDK_CALL(objc_setAssociatedObject, r8, 0x88be44, 0, 1);
    r11 = [(id)r6 removeFromSuperview];
    r12 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be44, 0, 1);

label_0x230b54: ;
    if (!((cond != 0) ? r3 : 0)) goto label_0x2311b4;
    r13 = hook_or_fn_0x2465d8(arg0, @"containerCoordinator");
    if (g_data_0x88e420) goto label_0x230ba4;
    r14 = [NSHashTable weakObjectsHashTable];
    g_data_0x88e420 = r14;
    r15 = [(id)g_data_0x88e420 addObject:arg0];
    r16 = DY_SDK_CALL(objc_getAssociatedObject, r3, 0x88be44, arg0);
    r17 = hook_or_fn_0x246dcc(r16, 0x88be44, arg0);
    if (!r17) goto label_0x230c44;
    r18 = hook_or_fn_0x23060c(arg0, 0x88be44, arg0);
    if (!r18) goto label_0x230c44;
    r19 = hook_or_fn_0x2311d8(arg0, 0x88be44, arg0);
    if (r16) goto label_0x230c14;
    r20 = [DY778FansProfileButton new];
    r21 = DY_SDK_CALL(objc_setAssociatedObject, r3, 0x88be44, r20, 1);
    if (!r20) goto label_0x231018;

label_0x230c14: ;
    r22 = [(id)r20 superview];
    if (r22 == ((cond != 0) ? r3 : 0)) goto label_0x230c38;
    r23 = [(id)r3 addSubview:r20];

label_0x230c38: ;
    goto label_0x230c7c;

label_0x230c44: ;
    if (!r20) goto label_0x230c70;
    r24 = [(id)r20 removeFromSuperview];
    r25 = DY_SDK_CALL(objc_setAssociatedObject, r3, 0x88be44, 0, 1);
    goto label_0x230c78;

label_0x230c70: ;

label_0x230c78: ;
    r26 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be44, 0, 1);
    r27 = [0 setOwner:arg0];
    r28 = [0 setHidden:1];
    r29 = [NSMutableArray new];
    if ((1 & 1)) goto label_0x230cbc;
    r30 = [(id)r29 addObject:0];
    r31 = [(id)r29 count];
    if (!r31) goto label_0x2311a0;
    r32 = [(id)r3 bounds];
    r33 = [(id)r3 bounds];
    r34 = hook_or_fn_0x24683c(arg0, @"currentLeftShowViews", NSArray0__struct, 1);
    r35 = hook_or_fn_0x24683c(arg0, @"currentRightShowViews", NSArray0__struct, 1);
    if (!r13) goto label_0x230d68;
    if (r34) goto label_0x230d40;
    r36 = hook_or_fn_0x24683c(r13, @"currentLeftShowViews", NSArray0__struct, 1);

label_0x230d40: ;
    if (r35) goto label_0x230d68;
    r37 = hook_or_fn_0x24683c(r13, @"currentRightShowViews", NSArray0__struct);

label_0x230d68: ;
    r38 = [NSArray class];
    r39 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r38);
    if (!(r39 & 1)) goto label_0x230f08;
    r40 = [NSArray class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r37, r40);
    if (!(r41 & 1)) goto label_0x230f08;
    r42 = [NSArray arrayWithObjects:&local_0x310 count:2];
    r43 = [(id)r42 countByEnumeratingWithState:&local_0x110 objects:&local_0x320 count:16];
    if (!r43) goto label_0x230f68;

label_0x230df4: ;

label_0x230df8: ;
    if ((*v8) == (*r37)) goto label_0x230e08;
    r44 = DY_SDK_CALL(objc_enumerationMutation, r42);

label_0x230e08: ;
    r45 = [v8[0] countByEnumeratingWithState:&local_0xd0 objects:&local_0x290 count:16];
    if (!r45) goto label_0x230ee4;

label_0x230e2c: ;
    if ((*v8) == (*v8)) goto label_0x230e3c;
    r46 = DY_SDK_CALL(objc_enumerationMutation, v8[0]);

label_0x230e3c: ;
    r47 = [UIView class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r47);
    if (!(r48 & 1)) goto label_0x230ecc;
    r49 = [v8[0] isHidden];
    if ((r49 & 1)) goto label_0x230ecc;
    r50 = [v8[0] alpha];
    if (d0 > d15) goto label_0x230ecc;
    r51 = [v8[0] isDescendantOfView:r3];
    if (!r51) goto label_0x230ecc;
    r52 = [(id)r29 containsObject:v8[0]];
    if ((r52 & 1)) goto label_0x230ecc;
    r53 = [v8[0] bounds];
    r54 = [v8[0] convertRect:r3 toView:v3];
    if (v8[0] == r36) goto label_0x230eb0;
    r55 = DY_SDK_CALL(CGRectGetMinX, r54, r47, r3);
    goto label_0x230ecc;
    r56 = DY_SDK_CALL(CGRectGetMaxX, r55, r47, r3);
    r57 = DY_SDK_CALL(CGRectGetMidY, r56, r47, r3);
    if ((0 + 1) < r45) goto label_0x230e30;
    r58 = [v8[0] countByEnumeratingWithState:&local_0xd0 objects:&local_0x290 count:16];
    if (r58) goto label_0x230e2c;
    if ((0 + 1) < r43) goto label_0x230df8;
    r59 = [(id)r42 countByEnumeratingWithState:&local_0x110 objects:&local_0x320 count:16];
    if (r59) goto label_0x230df4;
    goto label_0x230f6c;
    r60 = [(id)r29 countByEnumeratingWithState:&local_0x150 objects:&local_0x3a0 count:16];
    if (!r60) goto label_0x23118c;

label_0x230f28: ;

label_0x230f2c: ;
    if ((*v8) == (*r43)) goto label_0x230f3c;
    r61 = DY_SDK_CALL(objc_enumerationMutation, r29);

label_0x230f3c: ;
    r62 = [v8[0] setHidden:1];
    if ((0 + 1) < r60) goto label_0x230f2c;
    r63 = [(id)r29 countByEnumeratingWithState:&local_0x150 objects:&local_0x3a0 count:16];
    if (r63) goto label_0x230f28;
    goto label_0x23118c;

label_0x230f68: ;
    if (!r13) goto label_0x231010;
    r64 = [(id)r3 bounds];
    if (d9 != (d3 * 0.5)) goto label_0x231038;
    r65 = [(id)r37 countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (!r65) goto label_0x231034;

label_0x230fb0: ;
    if ((*v8) == (*r13)) goto label_0x230fc0;
    r66 = DY_SDK_CALL(objc_enumerationMutation, r37);

label_0x230fc0: ;
    r67 = [UIView class];
    r68 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r67);
    if (!(r68 & 1)) goto label_0x230ff4;
    r69 = [v8[0] isHidden];
    if ((r69 & 1)) goto label_0x230ff4;
    r70 = [v8[0] alpha];
    if (d0 <= d9) goto label_0x230ff4;
    r71 = [v8[0] isDescendantOfView:r3];
    if (r71) goto label_0x231020;
    if ((0 + 1) < r65) goto label_0x230fb4;
    r72 = [(id)r37 countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (r72) goto label_0x230fb0;
    goto label_0x231034;

label_0x231010: ;
    goto label_0x231038;

label_0x231018: ;
    goto label_0x230c7c;
    r73 = [v8[0] bounds];
    r74 = [v8[0] convertRect:r3 toView:v3];
    r75 = DY_SDK_CALL(CGRectGetMidY, r74, r3);
    r76 = [(id)r29 count];
    r77 = [(id)r29 count];
    r78 = [(id)r29 countByEnumeratingWithState:&local_0x50 objects:&local_0x190 count:16];
    if (!r78) goto label_0x23118c;

label_0x2310d4: ;
    if ((*v8) == (*(r76 - 1))) goto label_0x2310e4;
    r79 = DY_SDK_CALL(objc_enumerationMutation, r29);

label_0x2310e4: ;
    if (d11 != 0.0) goto label_0x2310fc;
    goto label_0x231108;
    r80 = [(id)r3 bounds];

label_0x231108: ;
    r81 = [v8[0] setHidden:v2];
    r82 = [v8[0] setTitle:((d11 > 44) ? @" 星牌" : @"") forState:0];
    r83 = [(id)r3 bounds];
    r84 = [v8[0] setFrame:CGRectMake((d3 + d14), d1, d2, d3)];
    r85 = [(id)r3 subviews];
    r86 = [(id)r85 lastObject];
    if (r86 == v8[0]) goto label_0x231170;
    r87 = [(id)r3 bringSubviewToFront:v8[0]];

label_0x231170: ;
    if ((0 + 1) < r78) goto label_0x2310d8;
    r88 = [(id)r29 countByEnumeratingWithState:&local_0x50 objects:&local_0x190 count:16];
    if (r88) goto label_0x2310d4;
    if ((*stack_chk_guard) != v8) goto label_0x2311d4;
    return v8[0];

label_0x2311d4: ;

label_0x230aa4: ;
label_0x230b40: ;
label_0x230ba4: ;
label_0x230c7c: ;
label_0x230cbc: ;
label_0x230e30: ;
label_0x230eb0: ;
label_0x230ecc: ;
label_0x230ee4: ;
label_0x230f08: ;
label_0x230f6c: ;
label_0x230fb4: ;
label_0x230ff4: ;
label_0x231020: ;
label_0x231034: ;
label_0x231038: ;
label_0x2310d8: ;
label_0x2310fc: ;
label_0x23118c: ;
label_0x2311a0: ;
label_0x2311b4: ;
    return (DYVal)DYVal();
}

// [0x2311d8..0x2312bc] // Refs: NSProcessInfo
DYVal hook_or_fn_0x2311d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = hook_or_fn_0x190cc4(@"fans.enabled", v30, arg2, arg3);
    if (!r1) goto label_0x2312b0;
    r2 = hook_or_fn_0x190cc4(@"fans.profileLevel", v30, arg2, arg3);
    if (!r2) goto label_0x2312b0;
    r3 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be45, arg2, arg3);
    r4 = [(id)r3 boolValue];
    if ((r4 & 1)) goto label_0x2312b0;
    r5 = [NSProcessInfo processInfo];
    r6 = [(id)r5 systemUptime];
    r7 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88be46, arg2, arg3);
    r8 = [(id)r7 doubleValue];
    r9 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88be45, kCFBooleanTrue, 1);
    *&local_0x28 = /* weak */ arg0;
    r10 = DY_SDK_CALL(dispatch_time, 0, arg0, kCFBooleanTrue, 1);
    r11 = DY_SDK_CALL(dispatch_after, r10, dispatch_main_q, &local_0x0, 1);
    return arg0;

label_0x2312b0: ;
    return (DYVal)DYVal();
}

// [0x2312bc..0x2313a4] // Refs: NSNumber, NSProcessInfo
DYVal hook_or_fn_0x2312bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    double d0 = 0.0;
    if (!*(arg0 + 0x20)) goto label_0x231368;
    r1 = hook_or_fn_0x23060c(*(arg0 + 0x20), arg1, arg2, arg3);
    if (!r1) goto label_0x231304;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x20), 0x88be43, r1, 1);
    r3 = hook_or_fn_0x234034(*(arg0 + 0x20), r1, r1, 1);

label_0x231310: ;
    r4 = [NSProcessInfo processInfo];
    r5 = [(id)r4 systemUptime];
    r6 = [NSNumber numberWithDouble:d0];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x20), 0x88be46, r6, 1);
    r8 = DY_SDK_CALL(objc_setAssociatedObject, *(arg0 + 0x20), 0x88be45, 0, 1);
    if (0) goto label_0x231374;

label_0x231368: ;
    return *(arg0 + 0x20);

label_0x231374: ;
    r9 = DY_SDK_CALL(objc_exception_rethrow);
    goto label_0x231398;
    r10 = DY_SDK_CALL(objc_begin_catch, r9);
    goto label_0x231310;
    if (!1) goto label_0x23139c;

label_0x231398: ;
    r11 = DY_SDK_CALL(objc_end_catch);
    r12 = __Unwind_Resume(r10);
    r13 = DY_SDK_CALL(objc_terminate, r12);

label_0x231304: ;
label_0x23139c: ;
    return (DYVal)DYVal();
}

// [0x2313a4..0x23156c] // Refs: NSArray
DYVal hook_or_fn_0x2313a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x38, local_0x70, local_0x8;
    DYVal stack_chk_guard;
    if (!arg0) goto label_0x231558;
    r1 = [NSArray arrayWithObjects:&local_0x70 count:4];
    r2 = [(id)r1 count];
    if (0 >= r2) goto label_0x2314d4;
    if ((arg2[0] & 1)) goto label_0x2314cc;
    r3 = [(id)r1 objectAtIndexedSubscript:0];
    r4 = DY_SDK_CALL(NSSelectorFromString, r3, arg1, 0, 4);
    r5 = DY_SDK_CALL(class_getInstanceMethod, arg0, r4, 0, 4);
    r6 = hook_or_fn_0x231750(r5, "", 0, 4);
    if (!r6) goto label_0x2314cc;
    r7 = DY_SDK_CALL(method_getImplementation, r5, "", 0, 4);
    r8 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x38, "", 0, 4);
    r9 = DY_SDK_CALL(method_getTypeEncoding, r5, "", 0, 4);
    DY_SDK_CALL(class_replaceMethod, arg0, r4, r8, r9);
    arg2[0] = 1;

label_0x2314cc: ;
    goto label_0x231438;

label_0x2314d4: ;
    if (!(arg1 & 1)) goto label_0x231554;
    if ((arg2[0x4] & 1)) goto label_0x231554;
    r10 = DY_SDK_CALL(NSSelectorFromString, @"updateWithProfileUser:");
    r11 = DY_SDK_CALL(class_getInstanceMethod, arg0, r10);
    r12 = hook_or_fn_0x231750(r11, "@");
    if (!r12) goto label_0x231554;
    r13 = DY_SDK_CALL(method_getImplementation, r11, "@");
    r14 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x8, "@");
    r15 = DY_SDK_CALL(method_getTypeEncoding, r11, "@");
    DY_SDK_CALL(class_replaceMethod, arg0, r10, r14, r15);
    *(arg2 + 0x4) = 1;
    if ((*stack_chk_guard) != 1) goto label_0x231568;
    return r1;

label_0x231568: ;

label_0x231438: ;
label_0x231554: ;
label_0x231558: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansProfileButton

@implementation DY778FansProfileButton

// [0x2303fc..0x230550]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x230544;
    r2 = [UIImage systemImageNamed:@"star.circle"];
    r3 = [(id)r1 setImage:r2 forState:0];
    r4 = [(id)r1 setTitle:@" 星牌" forState:0];
    r5 = [UIFont systemFontOfSize:@" 星牌" weight:0];
    r6 = [(id)r1 titleLabel];
    r7 = [(id)r6 setFont:r5];
    r8 = [UIColor whiteColor];
    r9 = [(id)r1 setTitleColor:r8 forState:0];
    r10 = [UIColor whiteColor];
    r11 = [(id)r1 setTintColor:r10];
    r12 = [UIColor blackColor];
    r13 = [(id)r12 colorWithAlphaComponent:r10];
    r14 = [(id)r1 setBackgroundColor:r13];
    r15 = [(id)r1 layer];
    r16 = [(id)r15 setCornerRadius:18];
    r17 = [(id)r1 setAccessibilityLabel:@"查询此用户的消费等级与粉丝灯牌"];
    r18 = [(id)r1 addTarget:r1 action:@selector(open) forControlEvents:64];

label_0x230544: ;
    return r1;
}

// [0x230550..0x230578]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectInset, r1, pointInside, withEvent);
    return DY_SDK_CALL(CGRectContainsPoint, r2, pointInside, withEvent);
}

// [0x230578..0x2305d4]
- (void)open {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x246dcc(self);
    if (!r1) goto label_0x2305cc;
    r2 = [self owner];
    r3 = hook_or_fn_0x23060c(r2);
    if (!r3) goto label_0x2305c0;
    r4 = hook_or_fn_0x254d84(r3);

label_0x2305c0: ;
    return;

label_0x2305cc: ;
    return;
}

// [0x2305d4..0x2305f0]
- (id)owner {
    return self->_owner;
}

// [0x2305f0..0x230600]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x230600..0x23060c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
