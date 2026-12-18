// ============================================================================
//  TKKSCardTemplate.mm
//  Subsystem : TKKS / CardsAndHeaders
//  Hierarchy : TKKSCardTemplate : NSObject
//  Layout    : Binary Class @ 0x882b90 | Instance Size: 72 bytes
//  Members   : 8 ivars, 8 properties, 17 methods, 21 helper/hook funcs
//  Class Refs: NSDictionary, NSString, TKKSCardWebSlotView, TKKSUnifiedCardStore, UIApplication, UIWindowScene
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x17cba8..0x17cc18]
DYVal hook_or_fn_0x17cba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v30;
    r1 = [(id)*(arg0 + 0x20) onLongPressChatItem];
    if (!r1) goto label_0x17cc08;
    r2 = [(id)*(arg0 + 0x20) onLongPressChatItem];
    return (r2[0x10])(r2, arg1, arg2, v30);
    return arg1;

label_0x17cc08: ;
    return (DYVal)DYVal();
}

// [0x17cc18..0x17cc84]
DYVal hook_or_fn_0x17cc18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) setNeedsLayout];
    r2 = [(id)*(arg0 + 0x20) onPreferredHeightChanged];
    if (!r2) goto label_0x17cc7c;
    r3 = [(id)*(arg0 + 0x20) onPreferredHeightChanged];
    return (r3[0x10])(r3, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17cc7c: ;
    return v0;
}

// [0x17cc84..0x17ccf0]
DYVal hook_or_fn_0x17cc84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) setNeedsLayout];
    r2 = [(id)*(arg0 + 0x20) onPreferredHeightChanged];
    if (!r2) goto label_0x17cce8;
    r3 = [(id)*(arg0 + 0x20) onPreferredHeightChanged];
    return (r3[0x10])(r3, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17cce8: ;
    return v0;
}

// [0x17ccf0..0x17cd50]
DYVal hook_or_fn_0x17ccf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) onSelectChatItem];
    if (!r1) goto label_0x17cd44;
    r2 = [(id)*(arg0 + 0x20) onSelectChatItem];
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17cd44: ;
    return arg1;
}

// [0x17cd50..0x17cdb0]
DYVal hook_or_fn_0x17cd50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) onSelectDailySkylightItem];
    if (!r1) goto label_0x17cda4;
    r2 = [(id)*(arg0 + 0x20) onSelectDailySkylightItem];
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17cda4: ;
    return arg1;
}

// [0x17cdb0..0x17ce10]
DYVal hook_or_fn_0x17cdb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x20) onRequestRefresh];
    if (!r1) goto label_0x17ce08;
    r2 = [(id)*(arg0 + 0x20) onRequestRefresh];
    return (r2[0x10])(r2, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17ce08: ;
    return v0;
}

// [0x17ce10..0x17d004] // Refs: UIApplication, UIWindowScene
DYVal hook_or_fn_0x17ce10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = UIApplication.sharedApplication;
    r2 = [(id)r1 connectedScenes];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (!r3) goto label_0x17cfe8;

label_0x17ce6c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x17ce7c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x17ce7c: ;
    r5 = [UIWindowScene class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x17cea4;
    r7 = [v8[0] activationState];
    if (!r7) goto label_0x17cec0;
    if ((0 + 1) < r3) goto label_0x17ce70;
    r8 = [(id)r2 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (r8) goto label_0x17ce6c;
    goto label_0x17cfe8;

label_0x17cec0: ;
    r9 = [v8[0] windows];
    r10 = [(id)r9 firstObject];
    r11 = [(id)r10 rootViewController];
    r12 = [v8[0] windows];
    r13 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r13) goto label_0x17cf80;

label_0x17cf18: ;
    if ((*v8) == (*v8)) goto label_0x17cf28;
    r14 = DY_SDK_CALL(objc_enumerationMutation, r12);
    r15 = [(*v8)[0] isKeyWindow];
    if (!r15) goto label_0x17cf4c;
    r16 = [(*v8)[0] rootViewController];
    if (r16) goto label_0x17cf68;
    if ((0 + 1) < r13) goto label_0x17cf1c;
    r17 = [(id)r12 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r17) goto label_0x17cf18;
    goto label_0x17cf80;

label_0x17cf68: ;
    r18 = [(*v8)[0] rootViewController];

label_0x17cf88: ;
    r19 = [(id)r18 presentedViewController];
    if (!r19) goto label_0x17cfe4;
    r20 = [(id)r18 presentedViewController];
    r21 = [(id)r20 isBeingDismissed];
    if ((r21 & 1)) goto label_0x17cfe4;
    if (0 hi 9) goto label_0x17cfe4;
    r22 = [(id)r18 presentedViewController];
    goto label_0x17cf88;
    if ((*stack_chk_guard) != v8) goto label_0x17d000;
    return r22;

label_0x17d000: ;

label_0x17ce70: ;
label_0x17cea4: ;
label_0x17cf1c: ;
label_0x17cf28: ;
label_0x17cf4c: ;
label_0x17cf80: ;
label_0x17cfe4: ;
label_0x17cfe8: ;
    return (DYVal)DYVal();
}

// [0x17d004..0x17d090] // Refs: NSString
DYVal hook_or_fn_0x17d004(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 setPlaceholder:@"主标题"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"title"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"title", arg3);
    if (!(r4 & 1)) goto label_0x17d06c;
    r5 = [arg0[0x20] objectForKeyedSubscript:@"title"];
    goto label_0x17d074;

label_0x17d06c: ;
    r6 = [(id)arg1 setText:@"Pieces"];
    if (!(r4 & 1)) goto label_0x17d080;
    return arg1;

label_0x17d074: ;
label_0x17d080: ;
    return (DYVal)DYVal();
}

// [0x17d090..0x17d11c] // Refs: NSString
DYVal hook_or_fn_0x17d090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 setPlaceholder:@"副标题"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"subtitle"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"subtitle", arg3);
    if (!(r4 & 1)) goto label_0x17d0f8;
    r5 = [arg0[0x20] objectForKeyedSubscript:@"subtitle"];
    goto label_0x17d100;

label_0x17d0f8: ;
    r6 = [(id)arg1 setText:@"moment | 拾光碎片"];
    if (!(r4 & 1)) goto label_0x17d10c;
    return arg1;

label_0x17d100: ;
label_0x17d10c: ;
    return (DYVal)DYVal();
}

// [0x17d11c..0x17d1a8] // Refs: NSString
DYVal hook_or_fn_0x17d11c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 setPlaceholder:@"右侧第一行文案"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"quoteEN"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"quoteEN", arg3);
    if (!(r4 & 1)) goto label_0x17d184;
    r5 = [arg0[0x20] objectForKeyedSubscript:@"quoteEN"];
    goto label_0x17d18c;

label_0x17d184: ;
    r6 = [(id)arg1 setText:@"Keep the glow."];
    if (!(r4 & 1)) goto label_0x17d198;
    return arg1;

label_0x17d18c: ;
label_0x17d198: ;
    return (DYVal)DYVal();
}

// [0x17d1a8..0x17d234] // Refs: NSString
DYVal hook_or_fn_0x17d1a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 setPlaceholder:@"右侧第二行文案"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"quoteZH"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"quoteZH", arg3);
    if (!(r4 & 1)) goto label_0x17d210;
    r5 = [arg0[0x20] objectForKeyedSubscript:@"quoteZH"];
    goto label_0x17d218;

label_0x17d210: ;
    r6 = [(id)arg1 setText:@"留住此刻温柔"];
    if (!(r4 & 1)) goto label_0x17d224;
    return arg1;

label_0x17d218: ;
label_0x17d224: ;
    return (DYVal)DYVal();
}

// [0x17d234..0x17d40c] // Refs: NSDictionary, TKKSUnifiedCardStore
DYVal hook_or_fn_0x17d234(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x28, local_0x48;
    DYVal stack_chk_guard;
    r1 = [TKKSUnifiedCardStore shared];
    r2 = [arg0[0x20] textFields];
    r3 = [(id)r2 objectAtIndexedSubscript:0];
    r4 = [(id)r3 text];
    r5 = [arg0[0x20] textFields];
    r6 = [(id)r5 objectAtIndexedSubscript:1];
    r7 = [(id)r6 text];
    r8 = [arg0[0x20] textFields];
    r9 = [(id)r8 objectAtIndexedSubscript:2];
    r10 = [(id)r9 text];
    r11 = [arg0[0x20] textFields];
    r12 = [(id)r11 objectAtIndexedSubscript:3];
    r13 = [(id)r12 text];
    r14 = [NSDictionary dictionaryWithObjects:&local_0x48 forKeys:&local_0x28 count:4];
    r15 = [(id)r1 updateNativeConfig:r14 forInstanceId:arg0[0x28]];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x17d408;
    return r1;

label_0x17d408: ;
    return (DYVal)DYVal();
}

// [0x17d40c..0x17d498] // Refs: NSString
DYVal hook_or_fn_0x17d40c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 setPlaceholder:@"羁绊标签"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"bondLabel"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"bondLabel", arg3);
    if (!(r4 & 1)) goto label_0x17d474;
    r5 = [arg0[0x20] objectForKeyedSubscript:@"bondLabel"];
    goto label_0x17d47c;

label_0x17d474: ;
    r6 = [(id)arg1 setText:@"♥ 相伴纪念"];
    if (!(r4 & 1)) goto label_0x17d488;
    return arg1;

label_0x17d47c: ;
label_0x17d488: ;
    return (DYVal)DYVal();
}

// [0x17d498..0x17d524] // Refs: NSString
DYVal hook_or_fn_0x17d498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 setPlaceholder:@"左昵称"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"leftName"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"leftName", arg3);
    if (!(r4 & 1)) goto label_0x17d500;
    r5 = [arg0[0x20] objectForKeyedSubscript:@"leftName"];
    goto label_0x17d508;

label_0x17d500: ;
    r6 = [(id)arg1 setText:@"我"];
    if (!(r4 & 1)) goto label_0x17d514;
    return arg1;

label_0x17d508: ;
label_0x17d514: ;
    return (DYVal)DYVal();
}

// [0x17d524..0x17d5b0] // Refs: NSString
DYVal hook_or_fn_0x17d524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 setPlaceholder:@"右昵称"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"rightName"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"rightName", arg3);
    if (!(r4 & 1)) goto label_0x17d58c;
    r5 = [arg0[0x20] objectForKeyedSubscript:@"rightName"];
    goto label_0x17d594;

label_0x17d58c: ;
    r6 = [(id)arg1 setText:@"好友"];
    if (!(r4 & 1)) goto label_0x17d5a0;
    return arg1;

label_0x17d594: ;
label_0x17d5a0: ;
    return (DYVal)DYVal();
}

// [0x17d5b0..0x17d63c] // Refs: NSString
DYVal hook_or_fn_0x17d5b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 setPlaceholder:@"起始日期 yyyy-MM-dd"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"startDate"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"startDate", arg3);
    if (!(r4 & 1)) goto label_0x17d618;
    r5 = [arg0[0x20] objectForKeyedSubscript:@"startDate"];
    goto label_0x17d620;

label_0x17d618: ;
    r6 = [(id)arg1 setText:@"2025-05-20"];
    if (!(r4 & 1)) goto label_0x17d62c;
    return arg1;

label_0x17d620: ;
label_0x17d62c: ;
    return (DYVal)DYVal();
}

// [0x17d63c..0x17d820] // Refs: NSDictionary, TKKSUnifiedCardStore
DYVal hook_or_fn_0x17d63c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x28, local_0x48;
    DYVal stack_chk_guard;
    r1 = [TKKSUnifiedCardStore shared];
    r2 = [arg0[0x20] textFields];
    r3 = [(id)r2 objectAtIndexedSubscript:0];
    r4 = [(id)r3 text];
    r5 = [arg0[0x20] textFields];
    r6 = [(id)r5 objectAtIndexedSubscript:1];
    r7 = [(id)r6 text];
    r8 = [arg0[0x20] textFields];
    r9 = [(id)r8 objectAtIndexedSubscript:2];
    r10 = [(id)r9 text];
    r11 = [arg0[0x20] textFields];
    r12 = [(id)r11 objectAtIndexedSubscript:3];
    r13 = [(id)r12 text];
    r14 = [NSDictionary dictionaryWithObjects:&local_0x48 forKeys:&local_0x28 count:4];
    r15 = [(id)r1 updateNativeConfig:r14 forInstanceId:arg0[0x28]];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x17d81c;
    return r1;

label_0x17d81c: ;
    return (DYVal)DYVal();
}

// [0x17d820..0x17d8ac] // Refs: NSString
DYVal hook_or_fn_0x17d820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 setPlaceholder:@"事件名称（如 生日 / 旅行）"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"label"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"label", arg3);
    if (!(r4 & 1)) goto label_0x17d888;
    r5 = [arg0[0x20] objectForKeyedSubscript:@"label"];
    goto label_0x17d890;

label_0x17d888: ;
    r6 = [(id)arg1 setText:@"特别日子"];
    if (!(r4 & 1)) goto label_0x17d89c;
    return arg1;

label_0x17d890: ;
label_0x17d89c: ;
    return (DYVal)DYVal();
}

// [0x17d8ac..0x17d938] // Refs: NSString
DYVal hook_or_fn_0x17d8ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg1 setPlaceholder:@"目标日期 yyyy-MM-dd"];
    r2 = [arg0[0x20] objectForKeyedSubscript:@"targetDate"];
    r3 = [NSString class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, @"targetDate", arg3);
    if (!(r4 & 1)) goto label_0x17d914;
    r5 = [arg0[0x20] objectForKeyedSubscript:@"targetDate"];
    goto label_0x17d91c;

label_0x17d914: ;
    r6 = [(id)arg1 setText:@"2026-12-31"];
    if (!(r4 & 1)) goto label_0x17d928;
    return arg1;

label_0x17d91c: ;
label_0x17d928: ;
    return (DYVal)DYVal();
}

// [0x17d938..0x17da64] // Refs: NSDictionary, TKKSUnifiedCardStore
DYVal hook_or_fn_0x17d938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    r1 = [TKKSUnifiedCardStore shared];
    r2 = [arg0[0x20] textFields];
    r3 = [(id)r2 objectAtIndexedSubscript:0];
    r4 = [(id)r3 text];
    r5 = [arg0[0x20] textFields];
    r6 = [(id)r5 objectAtIndexedSubscript:1];
    r7 = [(id)r6 text];
    r8 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r9 = [(id)r1 updateNativeConfig:r8 forInstanceId:arg0[0x28]];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x17da60;
    return r1;

label_0x17da60: ;
    return (DYVal)DYVal();
}

// [0x17da64..0x17dc28] // Refs: TKKSCardWebSlotView
DYVal hook_or_fn_0x17da64(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg1 userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:@"naiwaUpdated"];
    r3 = [(id)*(arg0 + 0x20) orderedInstances];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r4) goto label_0x17dbbc;

label_0x17dadc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x17daec;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);
    r6 = [(*v8)[0] cardId];
    r7 = [(id)r2 containsObject:r6];
    if (!r7) goto label_0x17dba8;
    r8 = [(id)*(arg0 + 0x20) slotsByInstanceId];
    r9 = [(*v8)[0] instanceId];
    r10 = [(id)r8 objectForKeyedSubscript:r9];
    r11 = [TKKSCardWebSlotView class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, r10, r11, r9);
    if (!(r12 & 1)) goto label_0x17dba4;
    r13 = [(id)r10 teardown];
    r14 = [(id)r10 removeFromSuperview];
    r15 = [(id)*(arg0 + 0x20) slotsByInstanceId];
    r16 = [(*v8)[0] instanceId];
    r17 = [(id)r15 removeObjectForKey:r16];
    if ((0 + 1) < r4) goto label_0x17dae0;
    r18 = [(id)r3 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r18) goto label_0x17dadc;
    r19 = [(id)*(arg0 + 0x20) rebuildInstances];
    r20 = [(id)*(arg0 + 0x20) onPreferredHeightChanged];
    if (!r20) goto label_0x17dc10;
    r21 = [(id)*(arg0 + 0x20) onPreferredHeightChanged];
    return (r21[0x10])(r21, r11, &local_0x10, &local_0x50);
    if ((*stack_chk_guard) != r21[0x10]) goto label_0x17dc24;
    return r2;

label_0x17dc24: ;

label_0x17dae0: ;
label_0x17daec: ;
label_0x17dba4: ;
label_0x17dba8: ;
label_0x17dbbc: ;
label_0x17dc10: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSCardTemplate

@implementation TKKSCardTemplate

// [0x17dc28..0x17dc2c]
- (id)cardId {
    return self->_cardId;
}

// [0x17dc2c..0x17dc30]
- (void)setCardId:(id)cardId {
    self->_cardId = cardId;
    return;
}

// [0x17dc30..0x17dc34]
- (id)name {
    return self->_name;
}

// [0x17dc34..0x17dc38]
- (void)setName:(id)name {
    self->_name = name;
    return;
}

// [0x17dc38..0x17dc3c]
- (id)summary {
    return self->_summary;
}

// [0x17dc3c..0x17dc40]
- (void)setSummary:(id)summary {
    self->_summary = summary;
    return;
}

// [0x17dc40..0x17dc44]
- (id)engine {
    return self->_engine;
}

// [0x17dc44..0x17dc48]
- (void)setEngine:(id)engine {
    self->_engine = engine;
    return;
}

// [0x17dc48..0x17dc4c]
- (id)category {
    return self->_category;
}

// [0x17dc4c..0x17dc50]
- (void)setCategory:(id)category {
    self->_category = category;
    return;
}

// [0x17dc50..0x17dc54]
- (NSUInteger)maxInstances {
    return self->_maxInstances;
}

// [0x17dc54..0x17dc58]
- (void)setMaxInstances:(NSUInteger)maxInstances {
    self->_maxInstances = maxInstances;
    return;
}

// [0x17dc58..0x17dc5c]
- (double)defaultHeight {
    return self->_defaultHeight;
}

// [0x17dc5c..0x17dc60]
- (void)setDefaultHeight:(double)defaultHeight {
    self->_defaultHeight = defaultHeight;
    return;
}

// [0x17dc60..0x17dc64]
- (BOOL)glassMode {
    return self->_glassMode;
}

// [0x17dc64..0x17dc68]
- (void)setGlassMode:(BOOL)glassMode {
    self->_glassMode = glassMode;
    return;
}

// [0x17dc68..0x17dc90]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
