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
    r1 = DYMsg(*(arg0 + 0x20), @selector(onLongPressChatItem));
    if (!r1) goto label_0x17cc08;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onLongPressChatItem));
    return (r2[0x10])(r2, arg1, arg2, v30);
    return arg1;

label_0x17cc08: ;
    return (DYVal)DYVal();
}

// [0x17cc18..0x17cc84]
DYVal hook_or_fn_0x17cc18(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setNeedsLayout));
    r2 = DYMsg(*(arg0 + 0x20), @selector(onPreferredHeightChanged));
    if (!r2) goto label_0x17cc7c;
    r3 = DYMsg(*(arg0 + 0x20), @selector(onPreferredHeightChanged));
    return (r3[0x10])(r3, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17cc7c: ;
    return v0;
}

// [0x17cc84..0x17ccf0]
DYVal hook_or_fn_0x17cc84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(setNeedsLayout));
    r2 = DYMsg(*(arg0 + 0x20), @selector(onPreferredHeightChanged));
    if (!r2) goto label_0x17cce8;
    r3 = DYMsg(*(arg0 + 0x20), @selector(onPreferredHeightChanged));
    return (r3[0x10])(r3, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x17cce8: ;
    return v0;
}

// [0x17ccf0..0x17cd50]
DYVal hook_or_fn_0x17ccf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    if (!r1) goto label_0x17cd44;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onSelectChatItem));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17cd44: ;
    return arg1;
}

// [0x17cd50..0x17cdb0]
DYVal hook_or_fn_0x17cd50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onSelectDailySkylightItem));
    if (!r1) goto label_0x17cda4;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onSelectDailySkylightItem));
    return (r2[0x10])(r2, arg1, arg2, arg3);

label_0x17cda4: ;
    return arg1;
}

// [0x17cdb0..0x17ce10]
DYVal hook_or_fn_0x17cdb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onRequestRefresh));
    if (!r1) goto label_0x17ce08;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onRequestRefresh));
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
    r1 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r2 = DYMsg(r1, @selector(connectedScenes));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (!r3) goto label_0x17cfe8;

label_0x17ce6c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x17ce7c;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x17ce7c: ;
    r5 = DYMsg(objc_getClass("UIWindowScene"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r5);
    if (!(r6 & 1)) goto label_0x17cea4;
    r7 = DYMsg(v8[0], @selector(activationState));
    if (!r7) goto label_0x17cec0;
    if ((0 + 1) < r3) goto label_0x17ce70;
    r8 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xd8), 16);
    if (r8) goto label_0x17ce6c;
    goto label_0x17cfe8;

label_0x17cec0: ;
    r9 = DYMsg(v8[0], @selector(windows));
    r10 = DYMsg(r9, @selector(firstObject));
    r11 = DYMsg(r10, @selector(rootViewController));
    r12 = DYMsg(v8[0], @selector(windows));
    r13 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (!r13) goto label_0x17cf80;

label_0x17cf18: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x17cf28;
    r14 = DYCallSDK(objc_enumerationMutation, r12);
    r15 = DYMsg((*DYVal(v8))[0], @selector(isKeyWindow));
    if (!r15) goto label_0x17cf4c;
    r16 = DYMsg((*DYVal(v8))[0], @selector(rootViewController));
    if (r16) goto label_0x17cf68;
    if ((0 + 1) < r13) goto label_0x17cf1c;
    r17 = DYMsg(r12, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x88, 16);
    if (r17) goto label_0x17cf18;
    goto label_0x17cf80;

label_0x17cf68: ;
    r18 = DYMsg((*DYVal(v8))[0], @selector(rootViewController));

label_0x17cf88: ;
    r19 = DYMsg(r18, @selector(presentedViewController));
    if (!r19) goto label_0x17cfe4;
    r20 = DYMsg(r18, @selector(presentedViewController));
    r21 = DYMsg(r20, @selector(isBeingDismissed));
    if ((r21 & 1)) goto label_0x17cfe4;
    if (0 > 9) goto label_0x17cfe4;
    r22 = DYMsg(r18, @selector(presentedViewController));
    goto label_0x17cf88;
    if (stack_chk_guard != v8) goto label_0x17d000;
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
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"主标题");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"title");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"title", arg3);
    if (!(r4 & 1)) goto label_0x17d06c;
    r5 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"title");
    goto label_0x17d074;

label_0x17d06c: ;
    r6 = DYMsg(arg1, @selector(setText:), @"Pieces");
    if (!(r4 & 1)) goto label_0x17d080;
    return arg1;

label_0x17d074: ;
label_0x17d080: ;
    return (DYVal)DYVal();
}

// [0x17d090..0x17d11c] // Refs: NSString
DYVal hook_or_fn_0x17d090(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"副标题");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"subtitle");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"subtitle", arg3);
    if (!(r4 & 1)) goto label_0x17d0f8;
    r5 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"subtitle");
    goto label_0x17d100;

label_0x17d0f8: ;
    r6 = DYMsg(arg1, @selector(setText:), @"moment | 拾光碎片");
    if (!(r4 & 1)) goto label_0x17d10c;
    return arg1;

label_0x17d100: ;
label_0x17d10c: ;
    return (DYVal)DYVal();
}

// [0x17d11c..0x17d1a8] // Refs: NSString
DYVal hook_or_fn_0x17d11c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"右侧第一行文案");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"quoteEN");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"quoteEN", arg3);
    if (!(r4 & 1)) goto label_0x17d184;
    r5 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"quoteEN");
    goto label_0x17d18c;

label_0x17d184: ;
    r6 = DYMsg(arg1, @selector(setText:), @"Keep the glow.");
    if (!(r4 & 1)) goto label_0x17d198;
    return arg1;

label_0x17d18c: ;
label_0x17d198: ;
    return (DYVal)DYVal();
}

// [0x17d1a8..0x17d234] // Refs: NSString
DYVal hook_or_fn_0x17d1a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"右侧第二行文案");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"quoteZH");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"quoteZH", arg3);
    if (!(r4 & 1)) goto label_0x17d210;
    r5 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"quoteZH");
    goto label_0x17d218;

label_0x17d210: ;
    r6 = DYMsg(arg1, @selector(setText:), @"留住此刻温柔");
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
    r1 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r2 = DYMsg(arg0[0x20], @selector(textFields));
    r3 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(arg0[0x20], @selector(textFields));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), 1);
    r7 = DYMsg(r6, @selector(text));
    r8 = DYMsg(arg0[0x20], @selector(textFields));
    r9 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 2);
    r10 = DYMsg(r9, @selector(text));
    r11 = DYMsg(arg0[0x20], @selector(textFields));
    r12 = DYMsg(r11, @selector(objectAtIndexedSubscript:), 3);
    r13 = DYMsg(r12, @selector(text));
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x48, &local_0x28, 4);
    r15 = DYMsg(r1, @selector(updateNativeConfig:forInstanceId:), r14, arg0[0x28]);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x17d408;
    return r1;

label_0x17d408: ;
    return (DYVal)DYVal();
}

// [0x17d40c..0x17d498] // Refs: NSString
DYVal hook_or_fn_0x17d40c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"羁绊标签");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"bondLabel");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"bondLabel", arg3);
    if (!(r4 & 1)) goto label_0x17d474;
    r5 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"bondLabel");
    goto label_0x17d47c;

label_0x17d474: ;
    r6 = DYMsg(arg1, @selector(setText:), @"♥ 相伴纪念");
    if (!(r4 & 1)) goto label_0x17d488;
    return arg1;

label_0x17d47c: ;
label_0x17d488: ;
    return (DYVal)DYVal();
}

// [0x17d498..0x17d524] // Refs: NSString
DYVal hook_or_fn_0x17d498(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"左昵称");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"leftName");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"leftName", arg3);
    if (!(r4 & 1)) goto label_0x17d500;
    r5 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"leftName");
    goto label_0x17d508;

label_0x17d500: ;
    r6 = DYMsg(arg1, @selector(setText:), @"我");
    if (!(r4 & 1)) goto label_0x17d514;
    return arg1;

label_0x17d508: ;
label_0x17d514: ;
    return (DYVal)DYVal();
}

// [0x17d524..0x17d5b0] // Refs: NSString
DYVal hook_or_fn_0x17d524(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"右昵称");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"rightName");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"rightName", arg3);
    if (!(r4 & 1)) goto label_0x17d58c;
    r5 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"rightName");
    goto label_0x17d594;

label_0x17d58c: ;
    r6 = DYMsg(arg1, @selector(setText:), @"好友");
    if (!(r4 & 1)) goto label_0x17d5a0;
    return arg1;

label_0x17d594: ;
label_0x17d5a0: ;
    return (DYVal)DYVal();
}

// [0x17d5b0..0x17d63c] // Refs: NSString
DYVal hook_or_fn_0x17d5b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"起始日期 yyyy-MM-dd");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"startDate");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"startDate", arg3);
    if (!(r4 & 1)) goto label_0x17d618;
    r5 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"startDate");
    goto label_0x17d620;

label_0x17d618: ;
    r6 = DYMsg(arg1, @selector(setText:), @"2025-05-20");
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
    r1 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r2 = DYMsg(arg0[0x20], @selector(textFields));
    r3 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(arg0[0x20], @selector(textFields));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), 1);
    r7 = DYMsg(r6, @selector(text));
    r8 = DYMsg(arg0[0x20], @selector(textFields));
    r9 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 2);
    r10 = DYMsg(r9, @selector(text));
    r11 = DYMsg(arg0[0x20], @selector(textFields));
    r12 = DYMsg(r11, @selector(objectAtIndexedSubscript:), 3);
    r13 = DYMsg(r12, @selector(text));
    r14 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x48, &local_0x28, 4);
    r15 = DYMsg(r1, @selector(updateNativeConfig:forInstanceId:), r14, arg0[0x28]);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x17d81c;
    return r1;

label_0x17d81c: ;
    return (DYVal)DYVal();
}

// [0x17d820..0x17d8ac] // Refs: NSString
DYVal hook_or_fn_0x17d820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"事件名称（如 生日 / 旅行）");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"label");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"label", arg3);
    if (!(r4 & 1)) goto label_0x17d888;
    r5 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"label");
    goto label_0x17d890;

label_0x17d888: ;
    r6 = DYMsg(arg1, @selector(setText:), @"特别日子");
    if (!(r4 & 1)) goto label_0x17d89c;
    return arg1;

label_0x17d890: ;
label_0x17d89c: ;
    return (DYVal)DYVal();
}

// [0x17d8ac..0x17d938] // Refs: NSString
DYVal hook_or_fn_0x17d8ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(setPlaceholder:), @"目标日期 yyyy-MM-dd");
    r2 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"targetDate");
    r3 = DYMsg(objc_getClass("NSString"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r2, r3, @"targetDate", arg3);
    if (!(r4 & 1)) goto label_0x17d914;
    r5 = DYMsg(arg0[0x20], @selector(objectForKeyedSubscript:), @"targetDate");
    goto label_0x17d91c;

label_0x17d914: ;
    r6 = DYMsg(arg1, @selector(setText:), @"2026-12-31");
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
    r1 = DYMsg(objc_getClass("TKKSUnifiedCardStore"), @selector(shared));
    r2 = DYMsg(arg0[0x20], @selector(textFields));
    r3 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    r4 = DYMsg(r3, @selector(text));
    r5 = DYMsg(arg0[0x20], @selector(textFields));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), 1);
    r7 = DYMsg(r6, @selector(text));
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r9 = DYMsg(r1, @selector(updateNativeConfig:forInstanceId:), r8, arg0[0x28]);
    if (stack_chk_guard != stack_chk_guard) goto label_0x17da60;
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
    r1 = DYMsg(arg1, @selector(userInfo));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"naiwaUpdated");
    r3 = DYMsg(*(arg0 + 0x20), @selector(orderedInstances));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r4) goto label_0x17dbbc;

label_0x17dadc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x17daec;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg((*DYVal(v8))[0], @selector(cardId));
    r7 = DYMsg(r2, @selector(containsObject:), r6);
    if (!r7) goto label_0x17dba8;
    r8 = DYMsg(*(arg0 + 0x20), @selector(slotsByInstanceId));
    r9 = DYMsg((*DYVal(v8))[0], @selector(instanceId));
    r10 = DYMsg(r8, @selector(objectForKeyedSubscript:), r9);
    r11 = DYMsg(objc_getClass("TKKSCardWebSlotView"), @selector(class));
    r12 = DYCallSDK(objc_opt_isKindOfClass, r10, r11, r9);
    if (!(r12 & 1)) goto label_0x17dba4;
    r13 = DYMsg(r10, @selector(teardown));
    r14 = DYMsg(r10, @selector(removeFromSuperview));
    r15 = DYMsg(*(arg0 + 0x20), @selector(slotsByInstanceId));
    r16 = DYMsg((*DYVal(v8))[0], @selector(instanceId));
    r17 = DYMsg(r15, @selector(removeObjectForKey:), r16);
    if ((0 + 1) < r4) goto label_0x17dae0;
    r18 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r18) goto label_0x17dadc;
    r19 = DYMsg(*(arg0 + 0x20), @selector(rebuildInstances));
    r20 = DYMsg(*(arg0 + 0x20), @selector(onPreferredHeightChanged));
    if (!r20) goto label_0x17dc10;
    r21 = DYMsg(*(arg0 + 0x20), @selector(onPreferredHeightChanged));
    return (r21[0x10])(r21, r11, &local_0x10, &local_0x50);
    if (stack_chk_guard != r21[0x10]) goto label_0x17dc24;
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


@end
