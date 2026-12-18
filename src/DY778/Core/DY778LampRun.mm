// ============================================================================
//  DY778LampRun.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778LampRun : NSObject
//  Layout    : Binary Class @ 0x8846e8 | Instance Size: 192 bytes
//  Members   : 28 ivars, 28 properties, 70 methods, 20 helper/hook funcs
//  Class Refs: IESLiveSendGiftAPIImpl, IESLiveWalletManager, NSArray, NSDictionary, NSError, NSMutableDictionary, NSNumber, NSString (+3 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x25da28..0x25daa0]
DYVal hook_or_fn_0x25da28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = hook_or_fn_0x25dc78(&local_0x0, (arg0 + 0x20), arg2, arg3);
    return arg1;
    r2 = __Unwind_Resume(arg1, (arg0 + 0x20), arg2, arg3);
    return (DYVal)DYVal();
}

// [0x25daa0..0x25dc78] // Refs: NSNumber
DYVal hook_or_fn_0x25daa0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v2, v9;
    r1 = DYMsg(*(arg0 + 0x30), @selector(accept:), arg0[0x38]);
    if (!r1) goto label_0x25dc50;
    if (!arg0[0x20]) goto label_0x25dad0;
    goto label_0x25daf8;

label_0x25dad0: ;
    r2 = DYMsg(*(arg0 + 0x30), @selector(account));
    r3 = hook_or_fn_0x261044(DYVal(0)[0x28], r2);

label_0x25daf8: ;
    r4 = DYMsg(*(arg0 + 0x30), @selector(before));
    r5 = DYMsg(*(arg0 + 0x30), @selector(receipt));
    r6 = DYMsg(*(arg0 + 0x30), @selector(task));
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"price");
    r8 = DYMsg(r7, @selector(longLongValue));
    r9 = DYMsg(*(arg0 + 0x30), @selector(mutation));
    if (r9 != 0x88e5a0) goto label_0x25db68;
    goto label_0x25db6c;

label_0x25db68: ;
    if ((r8 - 1) > v9) goto label_0x25dbd0;
    if (!r3) goto label_0x25dbd0;
    if (!r5) goto label_0x25dbd0;
    if (!r4) goto label_0x25dbd0;
    if (!0) goto label_0x25dbd0;
    r10 = DYMsg(r5, @selector(isEqual:), r3);
    if (!r10) goto label_0x25dbcc;
    r11 = DYMsg(r4, @selector(longLongValue));
    r12 = DYMsg(r3, @selector(longLongValue));
    if (((r11 >> 63) & 1)) goto label_0x25dbd0;
    if (((r12 >> 63) & 1)) goto label_0x25dbd0;
    if ((r8 - 1) < v9) goto label_0x25dbd0;
    if ((r11 - r12) <= ((r8 + (r8 << 2)) << 1)) goto label_0x25dc5c;

label_0x25dbcc: ;
    if (!0) goto label_0x25dc34;
    r13 = DYMsg(0, @selector(longLongValue));
    r14 = DYMsg(*(arg0 + 0x30), @selector(totalCost));
    r15 = DYMsg(*(arg0 + 0x30), @selector(setTotalCost:), (r14 + r13));
    r16 = DYMsg(*(arg0 + 0x30), @selector(setAllCostsKnown:), 1);
    r17 = DYMsg(*(arg0 + 0x30), @selector(setBefore:), 0);
    r18 = DYMsg(*(arg0 + 0x30), @selector(setReceipt:), 0);
    r19 = DYMsg(*(arg0 + 0x30), @selector(setPrepared:), 0);
    r20 = DYMsg(*(arg0 + 0x30), @selector(setTask:), 0);
    r21 = DYMsg(*(arg0 + 0x30), @selector(chooseStep));
    goto label_0x25dc48;
    r22 = DYMsg(*(arg0 + 0x30), @selector(setAllCostsKnown:), 0);
    r23 = DYMsg(*(arg0 + 0x30), @selector(finish:), @"请核对官方消费记录");

label_0x25dc50: ;
    return *(arg0 + 0x30);

label_0x25dc5c: ;
    r24 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v2);
    goto label_0x25dbd0;

label_0x25db6c: ;
label_0x25dbd0: ;
label_0x25dc34: ;
label_0x25dc48: ;
    return (DYVal)DYVal();
}

// [0x25dc78..0x25dcb4] // Refs: NSThread
DYVal hook_or_fn_0x25dc78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x25dca4;
    return (arg0[0x10])(arg0, arg1, arg2, arg3);
    goto label_0x25dca8;
    r2 = DYCallSDK(dispatch_async, dispatch_main_q, arg0, arg2, arg3);

label_0x25dca8: ;
    return arg0;

label_0x25dca4: ;
    return (DYVal)DYVal();
}

// [0x25dcb4..0x25de20]
DYVal hook_or_fn_0x25dcb4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal v2, v30;
    r1 = DYMsg(*(arg0 + 0x20), @selector(accept:), arg0[0x28]);
    if (!(r1 & 1)) goto label_0x25dd14;
    if (arg1 <= 0) goto label_0x25dd20;
    r2 = DYMsg(*(arg0 + 0x20), @selector(mutation));
    if (r2 != 0x88e5a0) goto label_0x25dd04;
    if (!0x88bfb4) goto label_0x25dd4c;
    return (arg2[0x10])(arg2, arg1, arg0[0x28], v30);
    goto label_0x25dd34;

label_0x25dd14: ;
    if (!arg2) goto label_0x25dd3c;
    return (arg2[0x10])(arg2);
    goto label_0x25dd3c;

label_0x25dd20: ;

label_0x25dd34: ;
    r3 = DYMsg(*(arg0 + 0x20), @selector(finish:), v2);
    return arg2;

label_0x25dd4c: ;
    r4 = DYMsg(*(arg0 + 0x20), @selector(waitForReply));
    r5 = DYMsg(*(arg0 + 0x20), @selector(room));
    r6 = hook_or_fn_0x2db6ac(r5, 0, &local_0x0);
    if ((g_data_0x25de38 & 1)) goto label_0x25ddf8;
    r7 = DYMsg(*(arg0 + 0x20), @selector(setSubmitted:), 0);
    return (arg2[0x10])(arg2, 0, 0);
    r8 = DYMsg(*(arg0 + 0x20), @selector(accept:), r4);
    if (!r8) goto label_0x25ddf8;
    r9 = DYMsg(*(arg0 + 0x20), @selector(finish:), @"送礼条件已变化，本次未提交");
    r10 = __Block_object_dispose(&local_0x40, 8, @"送礼条件已变化，本次未提交");
    goto label_0x25dd3c;
    goto label_0x25de14;
    goto label_0x25de18;
    r11 = __Block_object_dispose(&local_0x40, 8, @"送礼条件已变化，本次未提交");
    r12 = __Unwind_Resume(r10, 8, @"送礼条件已变化，本次未提交");

label_0x25dd04: ;
label_0x25dd3c: ;
label_0x25ddf8: ;
label_0x25de14: ;
label_0x25de18: ;
    return (DYVal)DYVal();
}

// [0x25de20..0x25e430] // Refs: NSError, NSNumber
DYVal hook_or_fn_0x25de20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal local_0x78;
    DYVal v0, v29, v30, w1;
    r1 = DYMsg(arg0[0x20], @selector(current));
    if (!r1) goto label_0x25e390;
    r2 = DYMsg(arg0[0x20], @selector(context));
    r3 = hook_or_fn_0x261f28(r2, v30, arg2, arg3);
    if (!r3) goto label_0x25e390;
    r4 = DYMsg(arg0[0x20], @selector(setSubmitted:), 1);
    r5 = DYMsg(arg0[0x20], @selector(setAllCostsKnown:), 0);
    r6 = DYMsg(arg0[0x20], @selector(context));
    r7 = DYMsg(arg0[0x20], @selector(prepared));
    if (g_data_0x88be5d != 1) goto label_0x25e36c;
    if (!(g_data_0x88be5e & 1)) goto label_0x25e36c;
    r8 = hook_or_fn_0x261f28(r6, (arg0 + 0x30), 0, arg3);
    if ((((r7 != 0) ? g_data_0x88be5e : (0 + 1)) & 1)) goto label_0x25e194;
    r9 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"api");
    r10 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"room");
    r11 = hook_or_fn_0x2615a4(r9, r10, @"room", arg3);
    if (!r11) goto label_0x25e19c;
    r12 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"api");
    r13 = hook_or_fn_0x261da8(r12, @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:", "v", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    if (!r13) goto label_0x25e194;
    r14 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"config");
    r15 = hook_or_fn_0x2f751c(r14, @"gift", @"config", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r16 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"api");
    r17 = hook_or_fn_0x2f751c(r15, @"id_p", @"api", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r18 = hook_or_fn_0x261d70(r17, @"id_p", @"api", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r19 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"gift");
    r20 = DYMsg(r18, @selector(isEqual:), r19);
    if (!r20) goto label_0x25e1a4;
    r21 = hook_or_fn_0x2f751c(r15, @"diamondCount", r19, @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r22 = hook_or_fn_0x260984(r21, @"diamondCount", r19, @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r23 = DYMsg(r22, @selector(isEqual:), @"1");
    if (!r23) goto label_0x25e1ac;
    r24 = hook_or_fn_0x2f751c(r14, @"count", @"1", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r25 = hook_or_fn_0x260984(r24, @"count", @"1", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r26 = DYMsg(r25, @selector(isEqual:), @"1");
    if (!r26) goto label_0x25e1b4;
    r27 = hook_or_fn_0x2f751c(r14, @"params", @"1", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r28 = hook_or_fn_0x2f751c(r27, @"total_price", @"1", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r29 = hook_or_fn_0x260984(r28, @"total_price", @"1", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r30 = DYMsg(r29, @selector(isEqual:), @"1");
    if (!r30) goto label_0x25e1bc;
    r31 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"room");
    r32 = hook_or_fn_0x261ae0(r16, r31, @"room", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r33 = hook_or_fn_0x2f751c(r32, @"owner", @"room", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r34 = hook_or_fn_0x261c98(r33, @"owner", @"room", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r35 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"anchor");
    r36 = DYMsg(r34, @selector(isEqual:), r35);
    goto label_0x25e1c0;

label_0x25e194: ;
    goto label_0x25e36c;

label_0x25e19c: ;
    goto label_0x25e364;

label_0x25e1a4: ;
    goto label_0x25e1dc;

label_0x25e1ac: ;
    goto label_0x25e1d4;

label_0x25e1b4: ;
    goto label_0x25e1cc;

label_0x25e1bc: ;
    if ((1 & 1)) goto label_0x25e35c;
    r37 = DYMsg(&local_0x78, @selector(copy));
    r38 = DYMsg((v29 - 0x98), @selector(copy));
    return (g_data_0x88b708)(0x88b708);
    g_data_0x88b708 = 1;
    r39 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"api");
    r40 = DYCallSDK(NSSelectorFromString, @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:", @"api");
    r41 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"gift");
    r42 = DYMsg(r41, @selector(longLongValue));
    r43 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r42);
    r44 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"config");
    r45 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"extra");
    r46 = DYMsg(r39, r40, r43);

label_0x25e33c: ;
    (*DYVal(0x88b708)) = g_data_0x88b708;

label_0x25e35c: ;

label_0x25e36c: ;
    *(arg0[0x28][0x8] + 0x18) = r44;

label_0x25e390: ;
    return v0;
    if (w1 != 2) goto label_0x25e3fc;
    r47 = DYCallSDK(objc_begin_catch, v0);
    r48 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778Lamp", 3, 0);
    r49 = (r37[0x10])(r37, 0, 0, r48);
    r50 = DYCallSDK(objc_end_catch, r47, 0, 0, r48);
    goto label_0x25e33c;
    r51 = DYCallSDK(objc_end_catch, r50, 0, 0, r48);
    r52 = DYCallSDK(objc_begin_catch, r50, 0, 0, r48);
    (*DYVal(0x88b708)) = g_data_0x88b708;
    r53 = DYCallSDK(objc_exception_rethrow, r52, 0, 0, r48);
    r54 = DYCallSDK(objc_end_catch, r53, 0, 0, r48);
    goto label_0x25e428;
    r55 = DYCallSDK(objc_terminate, r54, 0, 0, r48);
    r56 = __Unwind_Resume(r55, 0, 0, r48);

label_0x25e1c0: ;
label_0x25e1cc: ;
label_0x25e1d4: ;
label_0x25e1dc: ;
label_0x25e364: ;
label_0x25e3fc: ;
label_0x25e428: ;
    return (DYVal)DYVal();
}

// [0x25e430..0x25e450]
DYVal hook_or_fn_0x25e430(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    return DYCallSDK(objc_copyWeak, (arg0 + 0x30), (arg1 + 0x30), 8, arg3);
}

// [0x25e450..0x25e470]
DYVal hook_or_fn_0x25e450(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_dispose(arg0[0x28], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x25e470..0x25e504]
DYVal hook_or_fn_0x25e470(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = hook_or_fn_0x25dc78(&local_0x8, (arg0 + 0x20), arg2, arg3);
    return arg2;
    r2 = __Unwind_Resume(arg2, (arg0 + 0x20), arg2, arg3);
    return (DYVal)DYVal();
}

// [0x25e504..0x25e6f4] // Refs: NSNumber
DYVal hook_or_fn_0x25e504(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x8;
    DYVal v2, v26;
    r1 = DYMsg(*(arg0 + 0x30), @selector(accept:), arg0[0x38]);
    if (!r1) goto label_0x25e544;
    if (arg0[0x40] != 1) goto label_0x25e538;
    if (!arg0[0x20]) goto label_0x25e550;

label_0x25e538: ;
    r2 = DYMsg(*(arg0 + 0x30), @selector(finish:), @"未收到成功回执，请到官方灯牌页核对，本日不重复提交");
    return *(arg0 + 0x30);

label_0x25e550: ;
    r3 = DYMsg(*(arg0 + 0x30), @selector(task));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"gift");
    r5 = hook_or_fn_0x261240(arg0[0x28], @"giftId", @"gift_id", @"hasGiftId");
    r6 = DYMsg(r5, @selector(isEqual:), r4);
    if (!r6) goto label_0x25e650;
    r7 = hook_or_fn_0x261240(arg0[0x28], @"leftDeciDiamond", @"left_deci_diamond", @"hasLeftDeciDiamond");
    r8 = hook_or_fn_0x261240(arg0[0x28], @"leftDiamond", @"left_diamond", @"hasLeftDiamond");
    if (!r7) goto label_0x25e658;
    if (!r8) goto label_0x25e63c;
    r9 = DYMsg(r7, @selector(longLongValue));
    r10 = DYMsg(r8, @selector(longLongValue));
    if (v26 != r10) goto label_0x25e69c;

label_0x25e63c: ;
    r11 = DYMsg(r7, @selector(longLongValue));
    goto label_0x25e684;

label_0x25e650: ;
    goto label_0x25e6a8;

label_0x25e658: ;
    if (!r8) goto label_0x25e69c;
    r12 = DYMsg(r8, @selector(longLongValue));
    if (r12 > 0xccc000000000000) goto label_0x25e69c;
    r13 = DYMsg(r8, @selector(longLongValue));

label_0x25e684: ;
    r14 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), v2);
    goto label_0x25e6a0;

label_0x25e69c: ;
    r15 = DYMsg(*(arg0 + 0x30), @selector(setReceipt:), 0);
    r16 = DYMsg(*(arg0 + 0x30), @selector(setReads:), 0);
    r17 = DYCallSDK(dispatch_time, 0, 0x17d78400, 0);
    r18 = DYCallSDK(dispatch_after, r17, dispatch_main_q, &local_0x8);
    goto label_0x25e544;

label_0x25e544: ;
label_0x25e6a0: ;
label_0x25e6a8: ;
    return (DYVal)DYVal();
}

// [0x25e6f4..0x25e718]
DYVal hook_or_fn_0x25e6f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(*(arg0 + 0x20), @selector(readSnapshot:), 1);
    return *(arg0 + 0x20);
}

// [0x25e718..0x25e790]
DYVal hook_or_fn_0x25e718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = hook_or_fn_0x25dc78(&local_0x0, (arg0 + 0x20), arg2, arg3);
    return arg1;
    r2 = __Unwind_Resume(arg1, (arg0 + 0x20), arg2, arg3);
    return (DYVal)DYVal();
}

// [0x25e790..0x25e8c0]
DYVal hook_or_fn_0x25e790(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(*(arg0 + 0x30), @selector(accept:), arg0[0x38]);
    if (!r1) goto label_0x25e8a8;
    if (!arg0[0x20]) goto label_0x25e7c0;
    goto label_0x25e7e8;

label_0x25e7c0: ;
    r2 = DYMsg(*(arg0 + 0x30), @selector(account));
    r3 = hook_or_fn_0x261044(arg0[0x28], r2);
    r4 = DYMsg(*(arg0 + 0x30), @selector(setBefore:), r3);
    if (arg0[0x20]) goto label_0x25e7fc;

label_0x25e7fc: ;
    r5 = DYMsg(*(arg0 + 0x30), @selector(before));
    if (!r5) goto label_0x25e898;
    r6 = DYMsg(*(arg0 + 0x30), @selector(mutation));
    if (r6 != 0x88e5a0) goto label_0x25e898;
    if (r3) goto label_0x25e89c;
    r7 = DYMsg(*(arg0 + 0x30), @selector(before));
    r8 = DYMsg(r7, @selector(longLongValue));
    r9 = DYMsg(*(arg0 + 0x30), @selector(task));
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"price");
    r11 = DYMsg(r10, @selector(longLongValue));
    if (r8 >= ((r11 + (r11 << 2)) << 1)) goto label_0x25e8b4;
    goto label_0x25e8a4;

label_0x25e89c: ;
    r12 = DYMsg(*(arg0 + 0x30), @selector(finish:), @"余额尚未确认或正在变化，本次自动任务已暂停");

label_0x25e8a8: ;
    return *(arg0 + 0x30);

label_0x25e8b4: ;
    r13 = DYMsg(*(arg0 + 0x30), @selector(reserveAndSend));
    goto label_0x25e8a8;

label_0x25e7e8: ;
label_0x25e898: ;
label_0x25e8a4: ;
    return (DYVal)DYVal();
}

// [0x25e8c0..0x25e9b4]
DYVal hook_or_fn_0x25e8c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DYMsg(*(arg0 + 0x20), @selector(current));
    if (!(r1 & 1)) goto label_0x25e994;
    r2 = DYMsg(*(arg0 + 0x20), @selector(owner));
    r3 = DYMsg(*(arg0 + 0x20), @selector(room));
    r4 = hook_or_fn_0x2613c8(r2, r3, arg2, arg3);
    r5 = DYMsg(*(arg0 + 0x20), @selector(setContext:), r4);
    r6 = DYMsg(*(arg0 + 0x20), @selector(context));
    if (!r6) goto label_0x25e988;
    r7 = DYMsg(*(arg0 + 0x20), @selector(context));
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"anchor");
    r9 = DYMsg(*(arg0 + 0x20), @selector(anchor));
    r10 = DYMsg(r8, @selector(isEqual:), r9);
    if (!(r10 & 1)) goto label_0x25e99c;

label_0x25e988: ;
    r11 = DYMsg(*(arg0 + 0x20), @selector(chooseStep));
    goto label_0x25e9a8;
    r12 = DYMsg(*(arg0 + 0x20), @selector(cancel));
    goto label_0x25e9a8;

label_0x25e99c: ;
    r13 = DYMsg(*(arg0 + 0x20), @selector(finish:), @"主播信息已变化，未继续操作");

label_0x25e9a8: ;
    return *(arg0 + 0x20);

label_0x25e994: ;
    return (DYVal)DYVal();
}

// [0x25e9b4..0x25e9b8]
DYVal hook_or_fn_0x25e9b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x25e9b8..0x25e9bc]
DYVal hook_or_fn_0x25e9b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x25e9bc..0x25ea4c]
DYVal hook_or_fn_0x25e9bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = hook_or_fn_0x25dc78(&local_0x0, (arg0 + 0x28), arg2, arg3);
    return arg1;
    r2 = __Unwind_Resume(arg1, (arg0 + 0x28), arg2, arg3);
    return (DYVal)DYVal();
}

// [0x25ea4c..0x25eab0]
DYVal hook_or_fn_0x25ea4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = hook_or_fn_0x2a74c4(@"/webcast/fansclub/homepage/", arg1, arg2, &local_0x8);
    *(arg0[0x38][0x8] + 0x28) = arg0[0x38][0x8][0x28];
    *(arg0[0x30][0x8] + 0x18) = r1;
    return arg0[0x38][0x8][0x28];
}

// [0x25eab0..0x25ead4]
DYVal hook_or_fn_0x25eab0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    return __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
}

// [0x25ead4..0x25eafc]
DYVal hook_or_fn_0x25ead4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_dispose(arg0[0x38], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x30], 8, arg2, arg3);
    return arg0[0x20];
}

// [0x25eafc..0x25f858] // Refs: NSArray, NSDictionary, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x25eafc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134;
    DYVal local_0x110, local_0x150, local_0x190, local_0x210, local_0x80, local_0xa8, local_0xd0;
    DYVal stack_chk_guard, v0, v29, v8, w1, w8;
    *(arg0[0x30][0x8] + 0x18) = 1;
    r1 = DYMsg(*(arg0 + 0x38), @selector(accept:), arg0[0x40]);
    if (!r1) goto label_0x25f838;
    r2 = DYMsg(*(arg0 + 0x38), @selector(setReadTask:), 0);
    if (!arg0[0x20]) goto label_0x25eb58;
    goto label_0x25f688;

label_0x25eb58: ;
    r3 = DYMsg(*(arg0 + 0x38), @selector(anchor));
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, arg0[0x28], r4);
    if (!(r5 & 1)) goto label_0x25f618;
    r6 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"status_code");
    r7 = hook_or_fn_0x260984(r6, r4, @"status_code");
    r8 = DYMsg(r7, @selector(isEqual:), @"0");
    if (!(r8 & 1)) goto label_0x25f618;
    r9 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"data");
    r10 = hook_or_fn_0x260aec(r9, r4, @"data");
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"club_info");
    r12 = hook_or_fn_0x260aec(r11, r4, @"club_info");
    r13 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"user_info");
    r14 = hook_or_fn_0x260aec(r13, r4, @"user_info");
    if (!r10) goto label_0x25ed68;
    r15 = DYMsg(r3, @selector(length));
    if (!r15) goto label_0x25ed68;
    r16 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"anchor_id");
    r17 = hook_or_fn_0x260984(r16, r4, @"anchor_id");
    r18 = DYMsg(r17, @selector(isEqual:), r3);
    if (!(r18 & 1)) goto label_0x25ed68;
    r19 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"status");
    r20 = hook_or_fn_0x260984(r19, r4, @"status");
    if (!r20) goto label_0x25ef04;
    r21 = DYMsg(@[@"0", @"1", @"2"], @selector(containsObject:), r20);
    if (!(r21 & 1)) goto label_0x25ef04;
    r22 = DYMsg(r20, @selector(isEqual:), @"1");
    if ((r22 & 1)) goto label_0x25ed28;
    r23 = DYMsg(r20, @selector(isEqual:), @"2");
    if (!(r23 & 1)) goto label_0x25ef10;

label_0x25ed28: ;
    r24 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"level");
    r25 = hook_or_fn_0x260984(r24, @"level");
    r26 = DYMsg(r25, @selector(longLongValue));
    if (r26 <= 0) goto label_0x25ed7c;
    goto label_0x25edc0;

label_0x25ed68: ;
    goto label_0x25f61c;

label_0x25ed7c: ;
    r27 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"participate_time");
    r28 = hook_or_fn_0x260984(r27, @"participate_time");
    r29 = DYMsg(r28, @selector(longLongValue));
    if (r29 < 1) goto label_0x25ef04;

label_0x25edc0: ;
    r30 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"is_group_live");
    r31 = hook_or_fn_0x260ba4(r30, @"is_group_live");
    if (!(r31 & 1)) goto label_0x25ef00;
    r32 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"is_chatroom");
    r33 = hook_or_fn_0x260ba4(r32, @"is_chatroom");
    if (!r33) goto label_0x25ef04;
    r34 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"group_live_info");
    r35 = hook_or_fn_0x260aec(r34, @"group_live_info");
    r36 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"select_anchor_id");
    if (!r36) goto label_0x25ee88;
    r37 = DYMsg(r35, @selector(objectForKeyedSubscript:), @"select_anchor_id");
    r38 = hook_or_fn_0x260ba4(r37, @"select_anchor_id");
    if (!(r38 & 1)) goto label_0x25ef5c;

label_0x25ee88: ;
    r39 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"user_task");
    r40 = hook_or_fn_0x260aec(r39, @"user_task");
    r41 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"items");
    r42 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r43 = DYCallSDK(objc_opt_isKindOfClass, r41, r42, @"items");
    if (!(r43 & 1)) goto label_0x25eef8;
    r44 = DYMsg(r41, @selector(count));
    if (r44 <= 64) goto label_0x25ef64;

label_0x25eef8: ;
    goto label_0x25f598;

label_0x25ef04: ;
    goto label_0x25ed6c;

label_0x25ef10: ;
    r45 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xe0), &local_0x210, 4);
    goto label_0x25ef08;

label_0x25ef5c: ;
    goto label_0x25f5a0;

label_0x25ef64: ;
    r46 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r47 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x190, 16);
    if (!r47) goto label_0x25f3a4;

label_0x25ef94: ;

label_0x25ef98: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x25efa8;
    r48 = DYCallSDK(objc_enumerationMutation, r41);

label_0x25efa8: ;
    r49 = hook_or_fn_0x2608d8(v8[0], @"task_type");
    r50 = hook_or_fn_0x260984(r49, @"task_type");
    r51 = DYMsg(r50, @selector(isEqual:), @"1");
    if (!(r51 & 1)) goto label_0x25f374;
    r52 = DYMsg(r46, @selector(objectForKeyedSubscript:), r50);
    if (r52) goto label_0x25f570;
    r53 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r54 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r53, r50);
    if (!(r54 & 1)) goto label_0x25f33c;
    r55 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r56 = DYMsg(@[@[@"type", @"task_type"], @[@"status", @"status"], @[@"completed", @"completed_num"], @[@"total", @"total_num"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x150, (v29 - 0xe0), 16);
    if (!r56) goto label_0x25f14c;

label_0x25f058: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x25f070;
    r57 = DYCallSDK(objc_enumerationMutation, @[@[@"type", @"task_type"], @[@"status", @"status"], @[@"completed", @"completed_num"], @[@"total", @"total_num"]]);

label_0x25f070: ;
    r58 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r59 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), r58);
    r60 = hook_or_fn_0x260984(r59, r58);
    if (r60) goto label_0x25f110;
    r61 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r62 = DYMsg(r61, @selector(isEqual:), @"completed");
    if (!r62) goto label_0x25f344;
    r63 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"compeleted_num");
    r64 = hook_or_fn_0x260984(r63, @"compeleted_num");
    if (!r64) goto label_0x25f344;
    r65 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r66 = DYMsg(r55, @selector(setObject:forKeyedSubscript:), r64, r65);
    if ((0 + 1) < r56) goto label_0x25f058;
    r67 = DYMsg(@[@[@"type", @"task_type"], @[@"status", @"status"], @[@"completed", @"completed_num"], @[@"total", @"total_num"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x150, (v29 - 0xe0), 16);
    if (r67) goto label_0x25f054;

label_0x25f14c: ;
    r68 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"button");
    r69 = hook_or_fn_0x260aec(r68, @"button");
    if (!r69) goto label_0x25f34c;
    r70 = DYMsg(@[@[@"button", @"button_type"], @[@"remain", @"remain_amount"], @[@"gift", @"gift_id"], @[@"price", @"gift_coin_count"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x210, 16);
    if (!r70) goto label_0x25f24c;

label_0x25f1a8: ;

label_0x25f1ac: ;
    if ((*DYVal(v8)) == (*DYVal(r69))) goto label_0x25f1c4;
    r71 = DYCallSDK(objc_enumerationMutation, @[@[@"button", @"button_type"], @[@"remain", @"remain_amount"], @[@"gift", @"gift_id"], @[@"price", @"gift_coin_count"]]);

label_0x25f1c4: ;
    r72 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 1);
    r73 = DYMsg(r69, @selector(objectForKeyedSubscript:), r72);
    r74 = hook_or_fn_0x260984(r73, r72);
    if (!r74) goto label_0x25f228;
    r75 = DYMsg(v8[0], @selector(objectAtIndexedSubscript:), 0);
    r76 = DYMsg(r55, @selector(setObject:forKeyedSubscript:), r74, r75);
    if ((0 + 1) < r70) goto label_0x25f1ac;
    r77 = DYMsg(@[@[@"button", @"button_type"], @[@"remain", @"remain_amount"], @[@"gift", @"gift_id"], @[@"price", @"gift_coin_count"]], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, &local_0x210, 16);
    if (r77) goto label_0x25f1a8;

label_0x25f24c: ;
    r78 = DYMsg(r69, @selector(objectForKeyedSubscript:), @"gift_source");
    r79 = DYMsg(objc_getClass("NSString"), @selector(class));
    r80 = DYCallSDK(objc_opt_isKindOfClass, r78, r79, @"gift_source");
    if (!(r80 & 1)) goto label_0x25f2b0;
    r81 = DYMsg(r69, @selector(objectForKeyedSubscript:), @"gift_source");
    r82 = DYMsg(r55, @selector(setObject:forKeyedSubscript:), r81, @"source");

label_0x25f2b0: ;
    r83 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"extra");
    r84 = hook_or_fn_0x260aec(r83, @"extra");
    r85 = DYMsg(r84, @selector(objectForKeyedSubscript:), @"fansclub_source");
    r86 = DYMsg(objc_getClass("NSString"), @selector(class));
    r87 = DYCallSDK(objc_opt_isKindOfClass, r85, r86, @"fansclub_source");
    if (!(r87 & 1)) goto label_0x25f328;
    r88 = DYMsg(r85, @selector(length));
    if (r88 > 0x50) goto label_0x25f328;
    r89 = DYMsg(r55, @selector(setObject:forKeyedSubscript:), r85, @"fansclub_source");
    goto label_0x25f350;

label_0x25f33c: ;
    goto label_0x25f358;

label_0x25f344: ;
    goto label_0x25f354;

label_0x25f34c: ;
    if (!0) goto label_0x25f570;
    r90 = DYMsg(r46, @selector(setObject:forKeyedSubscript:), 0, r50);
    if ((0 + 1) < r47) goto label_0x25ef98;
    r91 = DYMsg(r41, @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x190, 16);
    if (r91) goto label_0x25ef94;
    r92 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 1);
    r93 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xe0), &local_0x210, 4);
    r94 = DYMsg(r93, @selector(mutableCopy));
    r95 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"buff_level");
    r96 = hook_or_fn_0x260984(r95, @"buff_level", &local_0x210);
    if (!r96) goto label_0x25f470;
    r97 = DYMsg(r94, @selector(setObject:forKeyedSubscript:), r96, @"buff");

label_0x25f470: ;
    r98 = DYMsg(r10, @selector(objectForKeyedSubscript:), @"extra");
    r99 = hook_or_fn_0x260aec(r98, @"extra");
    r100 = DYMsg(r99, @selector(objectForKeyedSubscript:), @"fansclub_send_gift");
    r101 = hook_or_fn_0x260aec(r100, @"fansclub_send_gift");
    r102 = DYMsg(objc_getClass("NSString"), @selector(class));
    r103 = DYCallSDK(objc_opt_isKindOfClass, r100, r102, @"fansclub_send_gift");
    if (!(r103 & 1)) goto label_0x25f584;
    r104 = DYMsg(r101, @selector(objectForKeyedSubscript:), @"is_chat_room");
    r105 = hook_or_fn_0x260ba4(r104, r102, @"is_chat_room");
    if (!r105) goto label_0x25f580;
    r106 = DYMsg(r101, @selector(objectForKeyedSubscript:), @"is_group_live");
    r107 = hook_or_fn_0x260ba4(r106, r102, @"is_group_live");
    if (!r107) goto label_0x25f57c;
    r108 = DYMsg(r101, @selector(objectForKeyedSubscript:), @"selected_anchor_id");
    r109 = hook_or_fn_0x260ba4(r108, r102, @"selected_anchor_id");
    if (!r109) goto label_0x25f584;
    r110 = DYMsg(r94, @selector(setObject:forKeyedSubscript:), r100, @"fansclub_send_gift");
    goto label_0x25f584;

label_0x25f570: ;
    goto label_0x25f58c;
    goto label_0x25ef08;
    goto label_0x25f600;
    goto label_0x25f600;
    goto label_0x25f600;
    goto label_0x25f600;
    goto label_0x25f600;
    goto label_0x25f600;
    goto label_0x25f600;
    goto label_0x25f608;
    goto label_0x25f600;
    goto label_0x25f600;
    goto label_0x25f600;
    goto label_0x25f600;
    goto label_0x25f600;
    goto label_0x25f600;
    goto label_0x25f608;
    goto label_0x25f600;
    goto label_0x25f608;
    goto label_0x25f600;
    goto label_0x25f608;
    goto label_0x25f600;
    goto label_0x25f600;
    goto label_0x25f600;

label_0x25f600: ;
    goto label_0x25f608;
    if (!w1) goto label_0x25f854;

label_0x25f608: ;
    if (w1 != 1) goto label_0x25f854;
    r111 = DYCallSDK(objc_begin_catch);
    r112 = DYCallSDK(objc_end_catch, r111);

label_0x25f618: ;
    if (w8 != 1) goto label_0x25f688;
    if (!0) goto label_0x25f688;
    r113 = DYMsg(0, @selector(objectForKeyedSubscript:), @"status");
    r114 = DYMsg(r113, @selector(isEqual:), @"1");
    if (!r114) goto label_0x25f67c;
    r115 = hook_or_fn_0x260c14(0, @"1");
    goto label_0x25f680;

label_0x25f67c: ;
    if ((*DYVal(arg0)) != 1) goto label_0x25f6f4;
    if ((0 & 1)) goto label_0x25f6f4;
    r116 = DYMsg(*(arg0 + 0x38), @selector(reads));
    if (r116 > 3) goto label_0x25f80c;
    r117 = DYMsg(*(arg0 + 0x38), @selector(reads));
    r118 = DYCallSDK(dispatch_time, 0);
    r119 = DYCallSDK(dispatch_after, r118, dispatch_main_q, &local_0xa8);
    goto label_0x25f834;

label_0x25f6f4: ;
    r120 = DYMsg(0, @selector(objectForKeyedSubscript:), @"status");
    r121 = DYMsg(r120, @selector(isEqual:), @"1");
    if (!r121) goto label_0x25f758;
    r122 = DYMsg(0, @selector(objectForKeyedSubscript:), @"tasks");
    r123 = DYMsg(r122, @selector(objectForKeyedSubscript:), @"1");
    goto label_0x25f75c;

label_0x25f758: ;
    if (((*DYVal(arg0)) & 1)) goto label_0x25f7d8;
    if (!((0 == 0) & 1)) goto label_0x25f7d8;
    r124 = DYMsg(*(arg0 + 0x38), @selector(reads));
    if (r124 > 2) goto label_0x25f7d8;
    r125 = DYMsg(*(arg0 + 0x38), @selector(reads));
    r126 = DYCallSDK(dispatch_time, 0);
    r127 = DYCallSDK(dispatch_after, r126, dispatch_main_q, &local_0x80);
    goto label_0x25f834;

label_0x25f7d8: ;
    if (!(1 & 1)) goto label_0x25f818;
    r128 = DYMsg(*(arg0 + 0x38), @selector(setSnapshot:), 0);
    if ((*DYVal(arg0)) != 1) goto label_0x25f830;
    r129 = DYMsg(*(arg0 + 0x38), @selector(setRenewDone:), 1);
    r130 = DYMsg(*(arg0 + 0x38), @selector(readAfter));
    goto label_0x25f834;

label_0x25f80c: ;
    goto label_0x25f828;

label_0x25f818: ;
    r131 = DYMsg(v0, @selector(retryDailyReset));
    if ((r131 & 1)) goto label_0x25f834;
    r132 = DYMsg(*(arg0 + 0x38), @selector(finish:), @"未取得可确认的灯牌任务，本次未操作");
    goto label_0x25f834;

label_0x25f830: ;
    r133 = DYMsg(v0, @selector(chooseStep));
    if (stack_chk_guard != v8) goto label_0x25f850;
    return *(arg0 + 0x38);

label_0x25f850: ;

label_0x25f854: ;
    r134 = __Unwind_Resume();

label_0x25ed6c: ;
label_0x25ef00: ;
label_0x25ef08: ;
label_0x25f054: ;
label_0x25f110: ;
label_0x25f228: ;
label_0x25f328: ;
label_0x25f350: ;
label_0x25f354: ;
label_0x25f358: ;
label_0x25f374: ;
label_0x25f3a4: ;
label_0x25f57c: ;
label_0x25f580: ;
label_0x25f584: ;
label_0x25f58c: ;
label_0x25f598: ;
label_0x25f5a0: ;
label_0x25f61c: ;
label_0x25f680: ;
label_0x25f688: ;
label_0x25f75c: ;
label_0x25f828: ;
label_0x25f834: ;
label_0x25f838: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LampRun

@implementation DY778LampRun

// [0x25c3c0..0x25c618]
- (BOOL)scopeValid {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal v30;
    r1 = DYMsg(self, @selector(owner));
    if (!r1) goto label_0x25c440;
    r2 = hook_or_fn_0x25f9f8(r1, v30);
    r3 = DYMsg(self, @selector(mask));
    if (r2 != r3) goto label_0x25c440;
    r4 = DYMsg(self, @selector(mask));
    if (!r4) goto label_0x25c440;
    r5 = DYMsg(self, @selector(account));
    r6 = DYMsg(self, @selector(generation));
    r7 = hook_or_fn_0x211eb8(r5, r6);
    if (!r7) goto label_0x25c438;
    r8 = hook_or_fn_0x2dba94(r7, r6);
    if (!(r8 & 1)) goto label_0x25c454;

label_0x25c438: ;
    goto label_0x25c610;

label_0x25c440: ;
    return 0;

label_0x25c454: ;
    r9 = DYMsg(0, @selector(room));
    r10 = hook_or_fn_0x2dba18(r9);
    if (!(r10 & 1)) goto label_0x25c478;
    goto label_0x25c60c;

label_0x25c478: ;
    r11 = DYMsg(0, @selector(room));
    r12 = hook_or_fn_0x2dad14(r11);
    if (!(r12 & 1)) goto label_0x25c498;
    goto label_0x25c608;

label_0x25c498: ;
    r13 = DYMsg(0, @selector(room));
    r14 = hook_or_fn_0x2db9dc(r13);
    if (!r14) goto label_0x25c4d4;
    r15 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r16 = DYMsg(r15, @selector(applicationState));
    if (!r16) goto label_0x25c4dc;
    goto label_0x25c600;

label_0x25c4d4: ;
    goto label_0x25c604;

label_0x25c4dc: ;
    r17 = DYMsg(0, @selector(owner));
    r18 = DYMsg(r17, @selector(viewIfLoaded));
    r19 = DYMsg(r18, @selector(window));
    if (!r19) goto label_0x25c5c4;
    r20 = DYMsg(0, @selector(owner));
    r21 = DYMsg(0, @selector(room));
    r22 = hook_or_fn_0x302d00(r20, r21);
    if (!r22) goto label_0x25c5cc;
    r23 = DYMsg(0, @selector(owner));
    r24 = hook_or_fn_0x2f7764(r23, r21);
    r25 = DYMsg(0, @selector(room));
    r26 = DYMsg(r24, @selector(isEqual:), r25);
    if (!r26) goto label_0x25c5d8;
    r27 = hook_or_fn_0x25fa1c(r26, r21, r25);
    r28 = DYMsg(0, @selector(day));
    r29 = DYMsg(r27, @selector(isEqual:), r28);
    goto label_0x25c5dc;

label_0x25c5c4: ;
    goto label_0x25c5f4;

label_0x25c5cc: ;
    goto label_0x25c5ec;

label_0x25c5d8: ;

label_0x25c5dc: ;
    goto label_0x25c444;

label_0x25c444: ;
label_0x25c5ec: ;
label_0x25c5f4: ;
label_0x25c600: ;
label_0x25c604: ;
label_0x25c608: ;
label_0x25c60c: ;
label_0x25c610: ;
    return (BOOL)DYVal();
}

// [0x25c618..0x25c658]
- (BOOL)current {
    DYVal r1;
    r1 = DYMsg(self, @selector(finished));
    if ((r1 & 1)) goto label_0x25c64c;
    if (g_data_0x88e568 != self) goto label_0x25c64c;
    return DYMsg(self, @selector(scopeValid));

label_0x25c64c: ;
    return 0;
}

// [0x25c658..0x25c6d8]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v8;
    r1 = DYMsg(self, @selector(setFinished:), 1);
    r2 = DYMsg(self, @selector(serial));
    r3 = DYMsg(self, @selector(setSerial:), (r2 + 1));
    r4 = DYMsg(self, @selector(readTask));
    r5 = hook_or_fn_0x2a77dc(r4, (r2 + 1));
    r6 = DYMsg(self, @selector(setReadTask:), 0);
    r7 = DYMsg(self, @selector(setContext:), 0);
    r8 = DYMsg(self, @selector(setPrepared:), 0);
    r9 = DYMsg(self, @selector(setSnapshot:), 0);
    r10 = DYMsg(self, @selector(setTask:), 0);
    if (g_data_0x88e568 == self) goto label_0x25c6cc;
    return;

label_0x25c6cc: ;
    *(v8 + 0x568) = 0;
    return;
}

// [0x25c6d8..0x25c924]
- (void)finish:(id)finish {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal w1;
    r1 = DYMsg(self, @selector(finished));
    if ((r1 & 1)) goto label_0x25c8f8;
    r2 = DYMsg(self, @selector(submitted));
    if (!r2) goto label_0x25c730;
    r3 = DYMsg(self, @selector(renewDone));
    if (!r3) goto label_0x25c730;
    r4 = DYMsg(self, @selector(allCostsKnown));
    if (!r4) goto label_0x25c730;
    r5 = DYMsg(self, @selector(totalCost));
    if (r5 != 10) goto label_0x25c730;
    r6 = DYMsg(self, @selector(current));
    goto label_0x25c734;

label_0x25c730: ;
    r7 = DYMsg(self, @selector(submitted));
    if (!r7) goto label_0x25c7e8;
    r8 = DYMsg(self, @selector(account));
    r9 = DYMsg(self, @selector(generation));
    r10 = hook_or_fn_0x211eb8(r8, r9);
    r11 = DYMsg(self, @selector(setDone:), 1);
    r12 = DYMsg(self, @selector(cancel));
    if (!r10) goto label_0x25c7f4;
    r13 = hook_or_fn_0x261da8(DYCallSDK(NSClassFromString, @"IESLiveWalletManager"), @"sharedManager", "@", NSArray0__struct);
    if (!(r13 & 1)) goto label_0x25c7f4;
    r14 = DYCallSDK(NSSelectorFromString, @"sharedManager", @"sharedManager", "@", NSArray0__struct);
    r15 = DYMsg(DYCallSDK(NSClassFromString, @"IESLiveWalletManager"), r14, "@");
    r16 = hook_or_fn_0x261da8(r15, @"fetchLiveWalletInfoFromSituation:withCompletion:", "v", @[@"q", @"@?"]);
    if (!r16) goto label_0x25c7dc;
    r17 = DYCallSDK(NSSelectorFromString, @"fetchLiveWalletInfoFromSituation:withCompletion:", @"fetchLiveWalletInfoFromSituation:withCompletion:", "v", @[@"q", @"@?"]);
    r18 = DYMsg(r15, r17, 11);
    if (0) goto label_0x25c7f8;
    goto label_0x25c8f8;
    r19 = DYMsg(self, @selector(setDone:), 1);
    r20 = DYMsg(self, @selector(cancel));

label_0x25c7f4: ;
    if (!0) goto label_0x25c8f8;
    r21 = DYMsg(self, @selector(account));
    r22 = DYMsg(self, @selector(anchor));
    r23 = DYMsg(self, @selector(day));
    r24 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"lamp/%@/%@/%@");
    r25 = DYMsg(self, @selector(owner));
    r26 = DYMsg(r25, @selector(viewIfLoaded));
    r27 = DYMsg(r26, @selector(window));
    r28 = hook_or_fn_0x1928c0(@"lamp", @"续灯任务已完成，已消费 1 钻", 1, r27);

label_0x25c8f8: ;
    return;
    goto label_0x25c908;
    goto label_0x25c908;

label_0x25c908: ;
    if (w1 != 1) goto label_0x25c920;
    r29 = DYCallSDK(objc_begin_catch);
    r30 = DYCallSDK(objc_end_catch, r29);
    if (r24) goto label_0x25c7f8;
    goto label_0x25c8f8;

label_0x25c920: ;
    r31 = __Unwind_Resume();

label_0x25c734: ;
label_0x25c7dc: ;
label_0x25c7e8: ;
label_0x25c7f8: ;
    return;
}

// [0x25c924..0x25c9a0]
- (NSUInteger)waitForReply {
    DYVal r1, r2, r3, r4;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYMsg(self, @selector(serial));
    r2 = DYMsg(self, @selector(setSerial:), (r1 + 1));
    *(v29 - 0x28) = /* weak */ self;
    r3 = DYCallSDK(dispatch_time, 0, 0x37e11d600, (r1 + 1));
    r4 = DYCallSDK(dispatch_after, r3, dispatch_main_q, &local_0x8);
    return (r1 + 1);
}

// [0x25c9a0..0x25ca4c]
- (BOOL)retryDailyReset {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x28;
    DYVal v0;
    r1 = DYMsg(self, @selector(crossedDay));
    if (!r1) goto label_0x25ca38;
    r2 = DYMsg(self, @selector(submitted));
    if ((r2 & 1)) goto label_0x25c9d8;
    r3 = DYMsg(self, @selector(resetRetries));
    if (r3 <= 2) goto label_0x25c9e0;

label_0x25c9d8: ;
    goto label_0x25ca38;

label_0x25c9e0: ;
    r4 = DYMsg(self, @selector(resetRetries));
    r5 = DYMsg(self, @selector(setResetRetries:), (r4 + 1));
    *&local_0x28 = /* weak */ self;
    r6 = DYCallSDK(dispatch_time, 0, self, (r4 + 1));
    r7 = DYCallSDK(dispatch_after, r6, dispatch_main_q, &local_0x0);

label_0x25ca38: ;
    return v0;
}

// [0x25ca4c..0x25ca9c]
- (BOOL)accept:(NSUInteger)accept {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0;
    r1 = DYMsg(self, @selector(finished));
    if ((r1 & 1)) goto label_0x25ca90;
    r2 = DYMsg(self, @selector(serial));
    if (r2 != accept) goto label_0x25ca90;
    r3 = DYMsg(self, @selector(serial));
    r4 = DYMsg(self, @selector(setSerial:), (r3 + 1));
    r5 = DYMsg(self, @selector(current));
    if (!(r5 & 1)) goto label_0x25ca8c;
    goto label_0x25ca94;
    r6 = DYMsg(self, @selector(cancel));

label_0x25ca90: ;

label_0x25ca94: ;
    return v0;

label_0x25ca8c: ;
    return (BOOL)DYVal();
}

// [0x25ca9c..0x25cc80]
- (void)start {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x25cbc4;
    r2 = DYMsg(self, @selector(contextTries));
    r3 = DYMsg(self, @selector(setContextTries:), (r2 + 1));
    r4 = DYMsg(self, @selector(owner));
    r5 = DYMsg(self, @selector(room));
    r6 = hook_or_fn_0x2613c8(r4, r5, (r2 + 1));
    r7 = DYMsg(self, @selector(setContext:), r6);
    r8 = DYMsg(self, @selector(context));
    if (!r8) goto label_0x25cbdc;
    r9 = DYMsg(self, @selector(context));
    r10 = hook_or_fn_0x261f28(r9, r5, r6);
    if (!(r10 & 1)) goto label_0x25cbdc;
    r11 = DYMsg(self, @selector(context));
    r12 = DYMsg(r11, @selector(objectForKeyedSubscript:), @"anchor");
    r13 = DYMsg(self, @selector(setAnchor:), r12);
    r14 = DYMsg(self, @selector(anchor));
    r15 = DYMsg(self, @selector(account));
    r16 = DYMsg(r14, @selector(isEqual:), r15);
    if (!r16) goto label_0x25cc58;
    DYMsg(self, @selector(finish:), 0);
    return;

label_0x25cbc4: ;
    DYMsg(self, @selector(cancel));
    return;

label_0x25cbdc: ;
    r17 = DYMsg(self, @selector(contextTries));
    if (r17 < 8) goto label_0x25cc24;
    r18 = DYMsg(self, @selector(context));
    r19 = DYMsg(self, @selector(finish:), ((r18 == 0) ? DYVal(@"当前主播信息尚未就绪，本次未操作" ) : DYVal(@"not_followed")));
    return;
    *&local_0x28 = /* weak */ self;
    r20 = DYCallSDK(dispatch_time, 0, 0x3b9aca00, ((r18 == 0) ? DYVal(@"当前主播信息尚未就绪，本次未操作" ) : DYVal(@"not_followed")));
    r21 = DYCallSDK(dispatch_after, r20, dispatch_main_q, &local_0x0);
    return;
    r22 = DYMsg(r20, @selector(setAllCostsKnown:), 1);
    r23 = DYMsg(r20, @selector(setReads:), 0);
    DYMsg(r20, @selector(readSnapshot:), 0);
    return;

label_0x25cc24: ;
label_0x25cc58: ;
    return;
}

// [0x25cc80..0x25cf48]
- (void)readSnapshot:(BOOL)readSnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0, local_0x40, local_0x60, local_0xa0, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x25ce98;
    r2 = DYMsg(self, @selector(waitForReply));
    r3 = DYMsg(self, @selector(reads));
    r4 = DYMsg(self, @selector(setReads:), (r3 + 1));
    *(v29 - 0xc0) = /* weak */ self;
    r5 = DYMsg(self, @selector(room));
    r6 = DYMsg(self, @selector(anchor));
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x90), (v29 - 0xb8), 5);
    r8 = DYMsg(&local_0x60, @selector(copy));
    r9 = DYMsg(self, @selector(room));
    r10 = hook_or_fn_0x2db6ac(r9, 0, &local_0x0, (v29 - 0xb8));
    if (!(&local_0xc0[0x18] & 1)) goto label_0x25ceb8;
    if ((&local_0xc0[0x18][0x18] & 1)) goto label_0x25ced0;
    r11 = DYMsg(self, @selector(finished));
    if ((r11 & 1)) goto label_0x25ced0;
    r12 = DYMsg(self, @selector(serial));
    if (r12 != r2) goto label_0x25ced0;
    r13 = DYMsg(self, @selector(setReadTask:), &local_0xc0[0x18][0x18][0x28]);
    goto label_0x25ced0;
    if (stack_chk_guard != &local_0xc0[0x18][0x18]) goto label_0x25cf14;
    DYMsg(self, @selector(cancel));
    return;
    r14 = DYMsg(self, @selector(accept:), r2);
    if (!r14) goto label_0x25ced0;
    r15 = DYMsg(self, @selector(finish:), @"灯牌任务读取暂不可用，本次未操作");

label_0x25ced0: ;
    r16 = __Block_object_dispose(&local_0x40, 8);
    r17 = __Block_object_dispose(&local_0xa0, 8);
    r18 = __Block_object_dispose(&local_0xc0, 8);
    if (stack_chk_guard != v8) goto label_0x25cf14;
    return;

label_0x25cf14: ;
    goto label_0x25cf2c;
    goto label_0x25cf38;
    r19 = __Block_object_dispose(&local_0x40, 8);
    r20 = __Block_object_dispose(&local_0xa0, 8);
    r21 = __Block_object_dispose(&local_0xc0, 8);
    goto label_0x25cf44;
    r22 = __Unwind_Resume((v29 - 0xc0), 8);

label_0x25ce98: ;
label_0x25ceb8: ;
label_0x25cf2c: ;
label_0x25cf38: ;
label_0x25cf44: ;
    return;
}

// [0x25cf48..0x25d4bc]
- (void)chooseStep {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54;
    DYVal local_0x10, local_0x38, local_0x68;
    DYVal v0, v2, v29, v30, v8;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x25d00c;
    r2 = DYMsg(self, @selector(snapshot));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"member");
    r4 = DYMsg(r3, @selector(boolValue));
    if (!(r4 & 1)) goto label_0x25d024;
    r5 = DYMsg(self, @selector(context));
    r6 = hook_or_fn_0x261f28(r5, v30, @"member");
    if (!(r6 & 1)) goto label_0x25d030;
    r7 = DYMsg(self, @selector(snapshot));
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"status");
    r9 = DYMsg(r8, @selector(isEqual:), @"1");
    if (!(r9 & 1)) goto label_0x25d03c;
    r10 = DYMsg(self, @selector(renewDone));
    if (!r10) goto label_0x25d05c;
    goto label_0x25d048;

label_0x25d00c: ;
    DYMsg(self, @selector(cancel));
    return;

label_0x25d024: ;
    goto label_0x25d044;

label_0x25d030: ;
    goto label_0x25d044;

label_0x25d03c: ;

label_0x25d044: ;

label_0x25d048: ;
    DYMsg(v0, @selector(finish:), v2);
    return;

label_0x25d05c: ;
    r11 = DYMsg(self, @selector(snapshot));
    r12 = hook_or_fn_0x260c14(r11);
    if (!r12) goto label_0x25d094;
    r13 = DYMsg(self, @selector(retryDailyReset));
    if ((r13 & 1)) goto label_0x25d4a0;
    goto label_0x25d044;

label_0x25d094: ;
    r14 = DYMsg(v0, @selector(snapshot));
    r15 = hook_or_fn_0x260da0(r14, 1);
    if (!r15) goto label_0x25d1b4;
    r16 = DYMsg(r15, @selector(objectForKeyedSubscript:), @"price");
    r17 = DYMsg(r16, @selector(isEqual:), @"1");
    if (!(r17 & 1)) goto label_0x25d1b4;
    r18 = DYMsg(self, @selector(setTaskType:), 1);
    r19 = DYMsg(self, @selector(setTask:), r15);
    r20 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!(r20 & 1)) goto label_0x25d1c4;
    if ((g_data_0x88be5d & 1)) goto label_0x25d1f0;
    r21 = DYCallSDK(NSSelectorFromString, @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:", 1, r15);
    r22 = hook_or_fn_0x261df4(DYCallSDK(NSClassFromString, @"IESLiveSendGiftAPIImpl"), @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:", "v", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    if (!r22) goto label_0x25d1f0;
    r23 = DYCallSDK(imp_implementationWithBlock, &local_0x68, @"sendGiftWithGiftId:config:count:sendType:sendScene:extra:callback:", "v", @[@"@", @"@", @"q", @"q", @"Q", @"@", @"@?"]);
    r24 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"IESLiveSendGiftAPIImpl"), r21, r23, ((v29 - 0x78) + 0x18));
    g_data_0x88be5d = r24;
    if (!(r24 & 1)) goto label_0x25d1d0;
    goto label_0x25d1d8;

label_0x25d1b4: ;
    r25 = DYMsg(self, @selector(finish:), @"task_not_eligible");
    goto label_0x25d49c;

label_0x25d1c4: ;

label_0x25d1cc: ;
    goto label_0x25d354;
    r26 = DYCallSDK(imp_removeBlock, 0);

label_0x25d1d8: ;
    r27 = hook_or_fn_0x19213c(@"Lamp.nativeGiftObservation");
    r28 = __Block_object_dispose((v29 - 0x78), 8);

label_0x25d1f0: ;
    if (!(g_data_0x88be5e & 1)) goto label_0x25d204;
    goto label_0x25d2c0;
    r29 = DYCallSDK(NSSelectorFromString, @"setCurrentDiamondNum:");
    r30 = hook_or_fn_0x261df4(DYCallSDK(NSClassFromString, @"IESLiveWalletManager"), @"setCurrentDiamondNum:", "v", @[@"d"]);
    if (!r30) goto label_0x25d2bc;
    r31 = DYCallSDK(imp_implementationWithBlock, &local_0x38, @"setCurrentDiamondNum:", "v", @[@"d"]);
    r32 = hook_or_fn_0x190c48(DYCallSDK(NSClassFromString, @"IESLiveWalletManager"), r29, r31, ((v29 - 0x78) + 0x18));
    g_data_0x88be5e = r32;
    if (!(r32 & 1)) goto label_0x25d29c;
    goto label_0x25d2a4;
    r33 = DYCallSDK(imp_removeBlock, r31, r29, r31, ((v29 - 0x78) + 0x18));

label_0x25d2a4: ;
    r34 = hook_or_fn_0x19213c(@"Lamp.nativeWalletObservation");
    r35 = __Block_object_dispose((v29 - 0x78), 8);

label_0x25d2bc: ;

label_0x25d2c0: ;
    if (g_data_0x88be5d != 1) goto label_0x25d1cc;
    if (!(v8 & 1)) goto label_0x25d354;
    r36 = DYMsg(self, @selector(context));
    r37 = DYMsg(self, @selector(snapshot));
    r38 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r39 = hook_or_fn_0x262190(r36, r37, r15, r38);
    r40 = DYMsg(r38, @selector(copy));
    g_data_0x88e598 = r40;
    r41 = DYMsg(self, @selector(setPrepared:), r39);
    if (!1) goto label_0x25d36c;

label_0x25d36c: ;
    r42 = DYMsg(self, @selector(prepared));
    if (!r42) goto label_0x25d39c;
    r43 = DYMsg(self, @selector(setPrepareTries:), 0);
    r44 = DYMsg(self, @selector(readBefore));
    goto label_0x25d49c;

label_0x25d39c: ;
    r45 = DYMsg(v0, @selector(prepareTries));
    r46 = DYMsg(self, @selector(setPrepareTries:), (r45 + 1));
    if ((r45 + 1) > 7) goto label_0x25d400;
    *&local_0x68 = /* weak */ self;
    r47 = DYCallSDK(dispatch_time, 0, 0x3b9aca00, (r45 + 1));
    r48 = DYCallSDK(dispatch_after, r47, dispatch_main_q, &local_0x10);
    goto label_0x25d49c;

label_0x25d400: ;
    if (!1) goto label_0x25d464;
    r49 = DYMsg(g_data_0x88e598, @selector(objectForKeyedSubscript:), @"reason");
    r50 = DYMsg(@{@"configuration_field": @"送礼配置字段尚未匹配", @"configuration_missing": @"送礼配置尚未就绪", @"context_mismatch": @"当前房间或主播信息未匹配", @"gift_api_binding": @"送礼服务房间绑定未完成", @"gift_api_missing": @"当前房间送礼服务未就绪", @"gift_api_signature": @"送礼服务调用方式尚未匹配", @"gift_cache_missing": @"当前任务礼物尚未载入", @"gift_id_mismatch": @"任务与缓存礼物编号不一致", @"gift_manager_missing": @"当前礼物管理器未就绪", @"gift_price_mismatch": @"任务报价与缓存礼物价格不一致", @"manager_anchor_mismatch": @"礼物管理器主播不匹配", @"manager_room_mismatch": @"礼物管理器尚未绑定当前房间", /* +5 more */}, @selector(objectForKeyedSubscript:), ((r49 == 0) ? DYVal(@"" ) : DYVal(r49)));
    goto label_0x25d46c;

label_0x25d464: ;

label_0x25d46c: ;
    r51 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@，本次未操作");
    r52 = DYMsg(r47, @selector(finish:), r51);
    if (!1) goto label_0x25d49c;

label_0x25d4a0: ;
    return;
    goto label_0x25d4ac;

label_0x25d4ac: ;
    r53 = __Block_object_dispose((v29 - 0x78), 8);
    r54 = __Unwind_Resume(v0, 8);

label_0x25d1d0: ;
label_0x25d204: ;
label_0x25d29c: ;
label_0x25d354: ;
label_0x25d49c: ;
    return;
}

// [0x25d4bc..0x25d5a4]
- (void)readBefore {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal v0, v2, v29;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x25d510;
    if (!0x88bfb4) goto label_0x25d51c;
    r2 = DYMsg(self, @selector(retryDailyReset));
    if ((r2 & 1)) goto label_0x25d58c;
    DYMsg(self, @selector(finish:), @"另有赠礼正在处理，本次自动任务已暂停");
    return;

label_0x25d510: ;
    DYMsg(self, @selector(cancel));
    return;

label_0x25d51c: ;
    r3 = DYMsg(self, @selector(setMutation:), v2);
    r4 = DYMsg(self, @selector(waitForReply));
    *(v29 - 0x28) = /* weak */ self;
    r5 = hook_or_fn_0x263fd8(&local_0x8, (v29 - 0x28));
    if ((r5 & 1)) goto label_0x25d584;
    r6 = DYMsg(self, @selector(accept:), r4);
    if (!r6) goto label_0x25d584;
    r7 = DYMsg(self, @selector(finish:), @"余额读取暂不可用，未继续操作");

label_0x25d58c: ;
    return;
    goto label_0x25d598;
    r8 = __Unwind_Resume(v0);

label_0x25d584: ;
label_0x25d598: ;
    return;
}

// [0x25d5a4..0x25d7a8]
- (void)reserveAndSend {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x38, local_0x40, local_0x8;
    DYVal v30;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x25d74c;
    r2 = DYMsg(self, @selector(context));
    r3 = hook_or_fn_0x261f28(r2, v30);
    if (!(r3 & 1)) goto label_0x25d764;
    r4 = DYMsg(self, @selector(waitForReply));
    *&local_0x38 = /* weak */ self;
    r5 = DYMsg(self, @selector(account));
    r6 = DYMsg(self, @selector(anchor));
    r7 = DYMsg(self, @selector(day));
    r8 = DYMsg(self, @selector(taskType));
    if (g_data_0x88e588 != -1) goto label_0x25d77c;
    r9 = DYMsg(&local_0x8, @selector(copy));
    r10 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r11 = DYMsg(r10, @selector(UUIDString));
    r12 = DYCallSDK(dispatch_async, g_data_0x88e580, &local_0x40);
    return;

label_0x25d74c: ;
    DYMsg(r8, @selector(cancel));
    return;
    DYMsg(r8, @selector(finish:), 0);
    return;

label_0x25d77c: ;
    r13 = DYCallSDK(dispatch_once, 0x88e588, __global_block_0x260598);
    goto label_0x25d684;
    goto label_0x25d7a0;
    r14 = __Unwind_Resume((&local_0x8 + 0x20), __global_block_0x260598);

label_0x25d684: ;
label_0x25d764: ;
label_0x25d7a0: ;
    return;
}

// [0x25d7a8..0x25d84c]
- (void)readAfter {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYMsg(self, @selector(current));
    if (!(r1 & 1)) goto label_0x25d830;
    r2 = DYMsg(self, @selector(waitForReply));
    *(v29 - 0x28) = /* weak */ self;
    r3 = hook_or_fn_0x263fd8(&local_0x8, (v29 - 0x28));
    if ((r3 & 1)) goto label_0x25d820;
    r4 = DYMsg(self, @selector(accept:), r2);
    if (!r4) goto label_0x25d820;
    r5 = DYMsg(self, @selector(setAllCostsKnown:), 0);
    r6 = DYMsg(self, @selector(finish:), @"请核对官方消费记录");
    return;

label_0x25d830: ;
    DYMsg(self, @selector(cancel));
    return;
    goto label_0x25d840;
    r7 = __Unwind_Resume(self);

label_0x25d820: ;
label_0x25d840: ;
    return;
}

// [0x25d84c..0x25d860]
- (id)owner {
    return self->_owner;
}

// [0x25d860..0x25d864]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x25d864..0x25d868]
- (id)room {
    return self->_room;
}

// [0x25d868..0x25d86c]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x25d86c..0x25d870]
- (id)account {
    return self->_account;
}

// [0x25d870..0x25d874]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x25d874..0x25d878]
- (id)anchor {
    return self->_anchor;
}

// [0x25d878..0x25d87c]
- (void)setAnchor:(id)anchor {
    self->_anchor = anchor;
    return;
}

// [0x25d87c..0x25d880]
- (id)day {
    return self->_day;
}

// [0x25d880..0x25d884]
- (void)setDay:(id)day {
    self->_day = day;
    return;
}

// [0x25d884..0x25d888]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x25d888..0x25d88c]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x25d88c..0x25d890]
- (NSUInteger)mask {
    return self->_mask;
}

// [0x25d890..0x25d894]
- (void)setMask:(NSUInteger)mask {
    self->_mask = mask;
    return;
}

// [0x25d894..0x25d898]
- (NSUInteger)serial {
    return self->_serial;
}

// [0x25d898..0x25d89c]
- (void)setSerial:(NSUInteger)serial {
    self->_serial = serial;
    return;
}

// [0x25d89c..0x25d8a0]
- (NSUInteger)reads {
    return self->_reads;
}

// [0x25d8a0..0x25d8a4]
- (void)setReads:(NSUInteger)reads {
    self->_reads = reads;
    return;
}

// [0x25d8a4..0x25d8a8]
- (NSUInteger)contextTries {
    return self->_contextTries;
}

// [0x25d8a8..0x25d8ac]
- (void)setContextTries:(NSUInteger)contextTries {
    self->_contextTries = contextTries;
    return;
}

// [0x25d8ac..0x25d8b0]
- (NSUInteger)prepareTries {
    return self->_prepareTries;
}

// [0x25d8b0..0x25d8b4]
- (void)setPrepareTries:(NSUInteger)prepareTries {
    self->_prepareTries = prepareTries;
    return;
}

// [0x25d8b4..0x25d8b8]
- (NSUInteger)resetRetries {
    return self->_resetRetries;
}

// [0x25d8b8..0x25d8bc]
- (void)setResetRetries:(NSUInteger)resetRetries {
    self->_resetRetries = resetRetries;
    return;
}

// [0x25d8bc..0x25d8c0]
- (NSUInteger)mutation {
    return self->_mutation;
}

// [0x25d8c0..0x25d8c4]
- (void)setMutation:(NSUInteger)mutation {
    self->_mutation = mutation;
    return;
}

// [0x25d8c4..0x25d8c8]
- (NSInteger)taskType {
    return self->_taskType;
}

// [0x25d8c8..0x25d8cc]
- (void)setTaskType:(NSInteger)taskType {
    self->_taskType = taskType;
    return;
}

// [0x25d8cc..0x25d8d0]
- (BOOL)finished {
    return self->_finished;
}

// [0x25d8d0..0x25d8d4]
- (void)setFinished:(BOOL)finished {
    self->_finished = finished;
    return;
}

// [0x25d8d4..0x25d8d8]
- (BOOL)done {
    return self->_done;
}

// [0x25d8d8..0x25d8dc]
- (void)setDone:(BOOL)done {
    self->_done = done;
    return;
}

// [0x25d8dc..0x25d8e0]
- (BOOL)renewDone {
    return self->_renewDone;
}

// [0x25d8e0..0x25d8e4]
- (void)setRenewDone:(BOOL)renewDone {
    self->_renewDone = renewDone;
    return;
}

// [0x25d8e4..0x25d8e8]
- (BOOL)allCostsKnown {
    return self->_allCostsKnown;
}

// [0x25d8e8..0x25d8ec]
- (void)setAllCostsKnown:(BOOL)allCostsKnown {
    self->_allCostsKnown = allCostsKnown;
    return;
}

// [0x25d8ec..0x25d8f0]
- (BOOL)submitted {
    return self->_submitted;
}

// [0x25d8f0..0x25d8f4]
- (void)setSubmitted:(BOOL)submitted {
    self->_submitted = submitted;
    return;
}

// [0x25d8f4..0x25d8f8]
- (BOOL)crossedDay {
    return self->_crossedDay;
}

// [0x25d8f8..0x25d8fc]
- (void)setCrossedDay:(BOOL)crossedDay {
    self->_crossedDay = crossedDay;
    return;
}

// [0x25d8fc..0x25d900]
- (NSInteger)totalCost {
    return self->_totalCost;
}

// [0x25d900..0x25d904]
- (void)setTotalCost:(NSInteger)totalCost {
    self->_totalCost = totalCost;
    return;
}

// [0x25d904..0x25d908]
- (id)context {
    return self->_context;
}

// [0x25d908..0x25d924]
- (void)setContext:(id)context {
    self->_context = context;
    return;
}

// [0x25d924..0x25d928]
- (id)snapshot {
    return self->_snapshot;
}

// [0x25d928..0x25d944]
- (void)setSnapshot:(id)snapshot {
    self->_snapshot = snapshot;
    return;
}

// [0x25d944..0x25d948]
- (id)task {
    return self->_task;
}

// [0x25d948..0x25d964]
- (void)setTask:(id)task {
    self->_task = task;
    return;
}

// [0x25d964..0x25d968]
- (id)prepared {
    return self->_prepared;
}

// [0x25d968..0x25d984]
- (void)setPrepared:(id)prepared {
    self->_prepared = prepared;
    return;
}

// [0x25d984..0x25d988]
- (id)before {
    return self->_before;
}

// [0x25d988..0x25d9a4]
- (void)setBefore:(id)before {
    self->_before = before;
    return;
}

// [0x25d9a4..0x25d9a8]
- (id)receipt {
    return self->_receipt;
}

// [0x25d9a8..0x25d9c4]
- (void)setReceipt:(id)receipt {
    self->_receipt = receipt;
    return;
}

// [0x25d9c4..0x25d9c8]
- (id)readTask {
    return self->_readTask;
}

// [0x25d9c8..0x25d9e4]
- (void)setReadTask:(id)readTask {
    self->_readTask = readTask;
    return;
}


@end
