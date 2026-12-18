// ============================================================================
//  DY778FansService.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansService : NSObject
//  Layout    : Binary Class @ 0x8844e0 | Instance Size: 160 bytes
//  Members   : 19 ivars, 19 properties, 90 methods, 19 helper/hook funcs
//  Pref Keys : DY778.AccountScopeChanged
//  Class Refs: AWESearchUserManager, DY778FansResult, HTSLiveApi, HTSLiveApiRequest, HTSLiveUserAPI, IESLiveProfileParamsModel, NSArray, NSDate (+17 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x24c0e8..0x24c0f8]
DYVal hook_or_fn_0x24c0e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x24c0f4;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg0[0x20][0x10]);

label_0x24c0f4: ;
    return v0;
}

// [0x24c0f8..0x24c250] // Refs: NSDate
DYVal hook_or_fn_0x24c0f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    r1 = hook_or_fn_0x24cc58(arg0, v30, arg2, arg3);
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"uid");
    r3 = hook_or_fn_0x246b88(r2, v30, @"uid", arg3);
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), r3);
    if (!r4) goto label_0x24c164;
    goto label_0x24c1b0;

label_0x24c164: ;
    r5 = hook_or_fn_0x24cc58();
    r6 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"secUID");
    r7 = hook_or_fn_0x246b88(r6, @"secUID");
    r8 = DYMsg(r5, @selector(objectForKeyedSubscript:), r7);
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"expires");
    r10 = DYMsg(r9, @selector(doubleValue));
    r11 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r12 = DYMsg(r11, @selector(timeIntervalSince1970));
    if (d8 <= d0) goto label_0x24c230;
    r13 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"person");
    r14 = hook_or_fn_0x23ea8c(arg0, r13, @"person");
    goto label_0x24c234;

label_0x24c230: ;
    return 0;

label_0x24c1b0: ;
label_0x24c234: ;
    return (DYVal)DYVal();
}

// [0x24c250..0x24c5bc]
DYVal hook_or_fn_0x24c250(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    DYVal local_0x8;
    DYVal v30;
    if (!arg2) goto label_0x24c27c;
    goto label_0x24c450;
    r1 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r2 = hook_or_fn_0x246c80(r1, arg1, @"uid", v30);
    if (!(r2 & 1)) goto label_0x24c434;
    r3 = DYMsg(arg2[0x20], @selector(libraryResult));
    r4 = DYMsg(r3, @selector(setPerson:), arg1);
    r5 = hook_or_fn_0x24c0f8(arg1, arg1, arg1, v30);
    r6 = DYMsg(arg2[0x20], @selector(libraryResult));
    r7 = DYMsg(r6, @selector(level));
    if (r7) goto label_0x24c394;
    r8 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"level");
    r9 = DYMsg(arg2[0x20], @selector(libraryResult));
    r10 = DYMsg(r9, @selector(setLevel:), r8);
    r11 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"minimum");
    r12 = DYMsg(arg2[0x20], @selector(libraryResult));
    r13 = DYMsg(r12, @selector(setMinimum:), r11);
    r14 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"maximum");
    r15 = DYMsg(arg2[0x20], @selector(libraryResult));
    r16 = DYMsg(r15, @selector(setMaximum:), r14);

label_0x24c394: ;
    r17 = DYMsg(arg2[0x20], @selector(emitLibrary));
    r18 = DYMsg(arg2[0x20], @selector(terminal));
    if (!r18) goto label_0x24c5a4;
    r19 = DYMsg(arg2[0x20], @selector(generation));
    if (r19 != arg2[0x28]) goto label_0x24c5a4;
    r20 = DYMsg(arg2[0x20], @selector(libraryResult));
    r21 = DYMsg(r20, @selector(level));
    r22 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"level");
    r23 = DYMsg(r21, @selector(isEqual:), r22);
    if (!r23) goto label_0x24c460;
    r24 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"rangeRead");
    r25 = DYMsg(r24, @selector(boolValue));
    goto label_0x24c464;

label_0x24c434: ;
    r26 = hook_or_fn_0x246dd8(400, @"请先确认查询用户。");
    r27 = DYMsg(r5, @selector(finish:error:), 0, r26);
    if (arg2) goto label_0x24c5ac;
    goto label_0x24c5a8;

label_0x24c460: ;
    r28 = DYMsg(r26[0x20], @selector(libraryResult));
    r29 = DYMsg(r28, @selector(level));
    if (!r29) goto label_0x24c504;
    if ((0 & 1)) goto label_0x24c504;
    r30 = DYMsg(r26[0x20], @selector(libraryResult));
    r31 = DYMsg(r30, @selector(minimum));
    if (!r31) goto label_0x24c4f8;
    r32 = DYMsg(r26[0x20], @selector(libraryResult));
    r33 = DYMsg(r32, @selector(maximum));
    goto label_0x24c4fc;

label_0x24c4f8: ;
    if (!0) goto label_0x24c540;
    r34 = DYMsg(r26[0x20], @selector(libraryEntries));
    r35 = DYMsg(r34, @selector(count));
    if (!r35) goto label_0x24c584;
    r36 = DYMsg(r26[0x20], @selector(queryLibraryIndex:), 0);
    goto label_0x24c5a4;
    r37 = DYMsg(r34, @selector(readNativeUser:anchor:reply:), arg1, 0, &local_0x8);
    goto label_0x24c5a0;
    r38 = DYMsg(r26[0x20], @selector(librarySnapshot:), 1);
    r39 = DYMsg(r26[0x20], @selector(finish:error:), r38, 0);

label_0x24c5a0: ;

label_0x24c5a4: ;

label_0x24c5a8: ;
    return arg1;

label_0x24c27c: ;
label_0x24c450: ;
label_0x24c464: ;
label_0x24c4fc: ;
label_0x24c504: ;
label_0x24c540: ;
label_0x24c584: ;
label_0x24c5ac: ;
    return (DYVal)DYVal();
}

// [0x24c5bc..0x24c718] // Refs: DY778FansResult
DYVal hook_or_fn_0x24c5bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(arg0[0x20], @selector(stopLibraryForFailure:), arg2);
    if ((r1 & 1)) goto label_0x24c70c;
    if (!arg2) goto label_0x24c5f0;
    goto label_0x24c634;

label_0x24c5f0: ;
    r2 = DYMsg(objc_getClass("DY778FansResult"), @selector(fromUser:target:error:), arg1, arg0[0x28], 0);
    if (r2) goto label_0x24c634;
    r3 = DYMsg(objc_getClass("DY778FansResult"), @selector(fromProfileResponse:target:anchor:error:), arg1, arg0[0x28], 0, 0);

label_0x24c634: ;
    r4 = DYMsg(r3, @selector(level));
    if (!r4) goto label_0x24c690;
    r5 = DYMsg(arg0[0x20], @selector(libraryResult));
    r6 = DYMsg(arg0[0x20], @selector(merge:into:), r3, r5);
    r7 = DYMsg(arg0[0x20], @selector(libraryResult));
    r8 = hook_or_fn_0x24c718(r7, r3, r5);
    r9 = DYMsg(arg0[0x20], @selector(emitLibrary));

label_0x24c690: ;
    r10 = DYMsg(arg0[0x20], @selector(terminal));
    if (!r10) goto label_0x24c708;
    r11 = DYMsg(arg0[0x20], @selector(generation));
    if (r11 != arg0[0x30]) goto label_0x24c708;
    r12 = DYMsg(arg0[0x20], @selector(libraryEntries));
    r13 = DYMsg(r12, @selector(count));
    if (!r13) goto label_0x24c6ec;
    r14 = DYMsg(arg0[0x20], @selector(queryLibraryIndex:), 0);
    goto label_0x24c708;
    r15 = DYMsg(arg0[0x20], @selector(librarySnapshot:), 1);
    r16 = DYMsg(arg0[0x20], @selector(finish:error:), r15, 0);

label_0x24c70c: ;
    return arg1;

label_0x24c6ec: ;
label_0x24c708: ;
    return (DYVal)DYVal();
}

// [0x24c718..0x24c79c]
DYVal hook_or_fn_0x24c718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(arg0, @selector(person));
    r2 = DYMsg(arg0, @selector(level));
    r3 = DYMsg(arg0, @selector(minimum));
    r4 = DYMsg(arg0, @selector(maximum));
    r5 = hook_or_fn_0x24c79c(r1, r2, r3, r4);
    return r1;
}

// [0x24c79c..0x24cc58] // Refs: NSDate, NSDictionary, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x24c79c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x130, local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v4, v8;
    double d0 = 0.0;
    r1 = hook_or_fn_0x246c08(arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x246c08(arg2, arg1, arg2, arg3);
    r3 = hook_or_fn_0x246c08(arg3, arg1, arg2, arg3);
    if (!arg0) goto label_0x24cc30;
    if (!r1) goto label_0x24cc30;
    r4 = DYMsg(r1, @selector(integerValue));
    if (r4 > 0x3e8) goto label_0x24cc30;
    r5 = hook_or_fn_0x246e74(r4, arg1, arg2, arg3);
    r6 = hook_or_fn_0x246c80(r5, arg1, arg2, arg3);
    if (!r6) goto label_0x24cc30;
    if (!r2) goto label_0x24c858;
    if (!r3) goto label_0x24c858;
    r7 = DYMsg(r3, @selector(longLongValue));
    r8 = DYMsg(r2, @selector(longLongValue));
    if (r7 > r8) goto label_0x24c858;

label_0x24c858: ;
    r9 = hook_or_fn_0x24c0f8(arg0);
    r10 = hook_or_fn_0x24cc58(r9);
    r11 = DYMsg(r10, @selector(count));
    if (r11 < 0xc1) goto label_0x24c894;
    r12 = DYMsg(r10, @selector(removeAllObjects));

label_0x24c894: ;
    r13 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"person");
    r14 = DYMsg(r13, @selector(mutableCopy));
    if (!r14) goto label_0x24c8c4;
    goto label_0x24c8d0;
    r15 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));

label_0x24c8d0: ;
    r16 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r16) goto label_0x24c974;

label_0x24c8f8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x24c908;
    r17 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x24c908: ;
    r18 = DYMsg(arg0, @selector(objectForKeyedSubscript:), v8[0]);
    r19 = hook_or_fn_0x246b88(r18, v8[0]);
    r20 = DYMsg(r19, @selector(length));
    if (!r20) goto label_0x24c95c;
    r21 = DYMsg(arg0, @selector(objectForKeyedSubscript:), v8[0]);
    r22 = DYMsg(r15, @selector(setObject:forKeyedSubscript:), r21, v8[0]);
    if ((0 + 1) < r16) goto label_0x24c8fc;
    r23 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r23) goto label_0x24c8f8;
    r24 = DYMsg(r15, @selector(copy));
    r25 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r26 = DYMsg(r25, @selector(timeIntervalSince1970));
    r27 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithDouble:), (d0 + 120));
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0xf8), &local_0x130, 3);
    r29 = DYMsg(r28, @selector(mutableCopy));
    r30 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"level");
    r31 = DYMsg(r1, @selector(isEqual:), r30);
    if (!r31) goto label_0x24cab8;
    r32 = DYMsg(@[@"minimum", @"maximum", @"rangeRead"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r32) goto label_0x24cab8;

label_0x24ca54: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x24ca64;
    r33 = DYCallSDK(objc_enumerationMutation, @[@"minimum", @"maximum", @"rangeRead"]);

label_0x24ca64: ;
    r34 = DYMsg(r9, @selector(objectForKeyedSubscript:), v8[0]);
    if (!r34) goto label_0x24caa0;
    r35 = DYMsg(r9, @selector(objectForKeyedSubscript:), v8[0]);
    r36 = DYMsg(r29, @selector(setObject:forKeyedSubscript:), r35, v8[0]);
    if ((0 + 1) < r32) goto label_0x24ca58;
    r37 = DYMsg(@[@"minimum", @"maximum", @"rangeRead"], @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r37) goto label_0x24ca54;

label_0x24cab8: ;
    if (!v4) goto label_0x24cad4;
    r38 = DYMsg(r29, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"rangeRead");

label_0x24cad4: ;
    if (!v8) goto label_0x24cb90;
    if (!@[@"minimum", @"maximum", @"rangeRead"]) goto label_0x24cb00;
    if (!@selector(iconOnlyMode)) goto label_0x24cb1c;
    if (@[@"minimum", @"maximum", @"rangeRead"]) goto label_0x24cb38;
    goto label_0x24cb60;
    r39 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"minimum");
    if (@selector(iconOnlyMode)) goto label_0x24caf0;
    r40 = DYMsg(r29, @selector(objectForKeyedSubscript:), @"maximum");
    if (!r39) goto label_0x24cb60;

label_0x24cb38: ;
    if (!r40) goto label_0x24cb60;
    r41 = DYMsg(r40, @selector(longLongValue));
    r42 = DYMsg(r39, @selector(longLongValue));
    if (r41 > r42) goto label_0x24cb60;
    r43 = DYMsg(r29, @selector(removeObjectForKey:), @"minimum");
    r44 = DYMsg(r29, @selector(removeObjectForKey:), @"maximum");

label_0x24cb60: ;
    if (!@[@"minimum", @"maximum", @"rangeRead"]) goto label_0x24cb74;
    r45 = DYMsg(r29, @selector(setObject:forKeyedSubscript:), @[@"minimum", @"maximum", @"rangeRead"], @"minimum");

label_0x24cb74: ;
    if (!@selector(iconOnlyMode)) goto label_0x24cb88;
    r46 = DYMsg(r29, @selector(setObject:forKeyedSubscript:), @selector(iconOnlyMode), @"maximum");
    r47 = DYMsg(r29, @selector(copy));
    r48 = DYMsg(r15, @selector(objectForKeyedSubscript:), @"uid");
    r49 = hook_or_fn_0x246c80(r48, @"uid", @"maximum");
    if (!r49) goto label_0x24cbd8;
    r50 = DYMsg(r15, @selector(objectForKeyedSubscript:), @"uid");
    r51 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), r47, r50);
    r52 = DYMsg(r15, @selector(objectForKeyedSubscript:), @"secUID");
    r53 = hook_or_fn_0x246ce8(r52, @"secUID", r50);
    if (!r53) goto label_0x24cc1c;
    r54 = DYMsg(r15, @selector(objectForKeyedSubscript:), @"secUID");
    r55 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), r47, r54);
    if (stack_chk_guard != v8) goto label_0x24cc54;
    return arg0;

label_0x24cc54: ;

label_0x24c8c4: ;
label_0x24c8fc: ;
label_0x24c95c: ;
label_0x24c974: ;
label_0x24ca58: ;
label_0x24caa0: ;
label_0x24caf0: ;
label_0x24cb00: ;
label_0x24cb1c: ;
label_0x24cb88: ;
label_0x24cb90: ;
label_0x24cbd8: ;
label_0x24cc1c: ;
label_0x24cc30: ;
    return (DYVal)DYVal();
}

// [0x24cc58..0x24ccf0] // Refs: NSMutableDictionary
DYVal hook_or_fn_0x24cc58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x246e74(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x211e74(r1, arg1, arg2, arg3);
    if (!g_data_0x88e518) goto label_0x24ccb0;
    r3 = DYMsg(r1, @selector(isEqual:), g_data_0x88e520);
    if (r3 == 0) goto label_0x24ccd8;
    r4 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    g_data_0x88e518 = r4;
    g_data_0x88e520 = r1;
    g_data_0x88e528 = r2;

label_0x24ccd8: ;
    return g_data_0x88e518;

label_0x24ccb0: ;
    return (DYVal)DYVal();
}

// [0x24ccf0..0x24ce90] // Refs: NSDate
DYVal hook_or_fn_0x24ccf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x38;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(terminal));
    if (!r1) goto label_0x24ce80;
    r2 = DYMsg(arg0[0x20], @selector(stopLibraryForFailure:), arg2);
    if ((r2 & 1)) goto label_0x24ce80;
    if (!arg1) goto label_0x24ce10;
    if (arg2) goto label_0x24ce10;
    r3 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r4 = DYMsg(r3, @selector(timeIntervalSince1970));
    r5 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"cachedAt");
    r6 = DYMsg(r5, @selector(doubleValue));
    if ((d8 - d0) <= 120) goto label_0x24ce68;
    r7 = DYMsg(r3, @selector(loadLibraryProfile:completion:), arg1, &local_0x0);
    goto label_0x24ce74;

label_0x24ce10: ;
    r8 = DYMsg(arg2, @selector(localizedDescription));
    r9 = hook_or_fn_0x240e5c(r3, @"unknown", ((r8 == 0) ? DYVal(@"未取得主播资料。" ) : DYVal(r8)));
    r10 = DYMsg(&local_0x38, @selector(completeLibraryEntry:index:), r9, arg0[0x30]);
    goto label_0x24ce7c;
    return (DYVal(&local_0x38[0x10]))(&local_0x38, arg1, 0, arg0[0x30]);

label_0x24ce7c: ;
    return arg1;

label_0x24ce68: ;
label_0x24ce74: ;
label_0x24ce80: ;
    return (DYVal)DYVal();
}

// [0x24ce90..0x24cf48]
DYVal hook_or_fn_0x24ce90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    if (arg1) goto label_0x24cecc;
    r1 = DYMsg(arg0[0x20], @selector(mutableCopy));
    r2 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), @"0", @"roomID");

label_0x24cecc: ;
    r3 = DYMsg(arg0[0x28], @selector(libraryResult));
    r4 = DYMsg(r3, @selector(person));
    r5 = DYMsg(arg0[0x28], @selector(readLibraryCard:entry:reply:), r4, r1, &local_0x8);
    return r1;
}

// [0x24cf48..0x24cff4]
DYVal hook_or_fn_0x24cf48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v22;
    r1 = DYMsg(arg0[0x20], @selector(stopLibraryForFailure:), arg2);
    if ((r1 & 1)) goto label_0x24cfe4;
    if (!arg1) goto label_0x24cfc4;
    r2 = DYMsg(r1, @selector(account));
    r3 = hook_or_fn_0x2381d4(v22, r2, arg1, 0);
    r4 = DYMsg(arg0[0x20], @selector(account));
    r5 = hook_or_fn_0x237390(r2, r4, arg1, 0);
    goto label_0x24cfcc;

label_0x24cfc4: ;

label_0x24cfcc: ;
    return (r4[0x30][0x10])(r4[0x30], 0, arg2);
    if (!arg1) goto label_0x24cfe4;
    return arg1;

label_0x24cfe4: ;
    return (DYVal)DYVal();
}

// [0x24cff4..0x24e028] // Refs: DY778FansResult, NSArray, NSDictionary, NSMutableArray
DYVal hook_or_fn_0x24cff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143, r144;
    DYVal r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160;
    DYVal r161, r162, r163, r164;
    DYVal local_0x120, local_0x160, local_0x1a8, local_0x228, local_0x230, local_0x240, local_0x250, local_0x2d0, local_0x2e0, local_0xb0, local_0xf8;
    DYVal stack_chk_guard, v0, v2, v29, v30, v8, w8;
    double d0 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(stopLibraryForFailure:), arg2);
    if ((r1 & 1)) goto label_0x24e008;
    if (!arg2) goto label_0x24d06c;
    r2 = DYMsg(arg2, @selector(localizedDescription));
    r3 = hook_or_fn_0x240e5c(arg0[0x28], @"unknown", r2, v30);
    goto label_0x24dff0;

label_0x24d06c: ;
    r4 = DYMsg(arg0[0x20], @selector(libraryResult));
    r5 = DYMsg(r4, @selector(person));
    r6 = hook_or_fn_0x240e5c(arg0[0x28], @"unknown", @"");
    r7 = DYMsg(r6, @selector(mutableCopy));
    r8 = hook_or_fn_0x2466bc(arg1, @[@"status_code", @"statusCode"], @"");
    r9 = hook_or_fn_0x246c08(r8, @[@"status_code", @"statusCode"], @"");
    r10 = DYMsg(r9, @selector(longLongValue));
    if (!r10) goto label_0x24d128;
    r11 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), @"直播服务未返回有效资料。", @"reason");
    goto label_0x24de7c;

label_0x24d128: ;
    r12 = hook_or_fn_0x23e174(arg1);
    r13 = hook_or_fn_0x2466bc(r12, @[@"is_cache", @"isCache"]);
    r14 = DYMsg(r13, @selector(boolValue));
    if (!r14) goto label_0x24d178;
    r15 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), @"返回的是旧缓存，暂不确认当前关系。", @"reason");
    goto label_0x24de78;

label_0x24d178: ;
    r16 = hook_or_fn_0x23e224(r12, @[@"user_data", @"userData", @"user"], @"hasUserData");
    if (r16) goto label_0x24d1d0;
    r17 = hook_or_fn_0x23e2a8(r12, @[@"user_data", @"userData", @"user"], @"hasUserData");
    r18 = hook_or_fn_0x23ea8c(r5, r17, @"hasUserData");
    if (!r18) goto label_0x24d1cc;
    goto label_0x24d1d0;

label_0x24d1cc: ;

label_0x24d1d0: ;
    r19 = hook_or_fn_0x23e224(r12, @[@"user_profile", @"userProfile"], @"hasUserProfile");
    r20 = hook_or_fn_0x23e224(r19, @[@"base_info", @"baseInfo"], @"hasBaseInfo");
    if (!0) goto label_0x24d240;
    r21 = hook_or_fn_0x23e2a8(0, @[@"base_info", @"baseInfo"], @"hasBaseInfo");
    r22 = hook_or_fn_0x23ea8c(r5, r21, @"hasBaseInfo");
    goto label_0x24d248;

label_0x24d240: ;

label_0x24d248: ;
    if (!v0) goto label_0x24d278;
    r23 = hook_or_fn_0x23e2a8();
    r24 = hook_or_fn_0x23ea8c(r5, r23);
    goto label_0x24d280;

label_0x24d278: ;

label_0x24d280: ;
    if (w8 != 1) goto label_0x24d9c0;
    if (!(v8 & 1)) goto label_0x24d9c0;
    r25 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"uid");
    r26 = hook_or_fn_0x246b88(r25, @"uid");
    r27 = hook_or_fn_0x246c80(r26, r26, @"uid");
    if (!(r27 & 1)) goto label_0x24d9d4;
    r28 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"roomID");
    r29 = hook_or_fn_0x246c80(r28, r26, @"roomID");
    r30 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    if ((0 & 1)) goto label_0x24d33c;
    r31 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x24d33c: ;
    if ((0 & 1)) goto label_0x24d360;
    r32 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x24d360: ;
    r33 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x100), 2);
    if ((0 & 1)) goto label_0x24d384;

label_0x24d384: ;
    if ((0 & 1)) goto label_0x24d394;

label_0x24d394: ;
    r34 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, (v29 - 0xf0), 16);
    if (!r34) goto label_0x24d698;

label_0x24d3c8: ;

label_0x24d3d0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x24d3e0;
    r35 = DYCallSDK(objc_enumerationMutation, r33);

label_0x24d3e0: ;
    r36 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (v8[0] == r36) goto label_0x24d67c;
    r37 = hook_or_fn_0x23e224(v8[0], @[@"fans_club", @"fansClub"], @"hasFansClub");
    r38 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r39 = DYCallSDK(objc_opt_isKindOfClass, r37, r38, @"hasFansClub");
    if (!(r39 & 1)) goto label_0x24d45c;
    r40 = hook_or_fn_0x2465d8(r37, @"data", @"hasFansClub");
    goto label_0x24d47c;

label_0x24d45c: ;
    r41 = hook_or_fn_0x23e224(r37, @[@"data_p"], @"hasData_p");
    if (!r41) goto label_0x24d4d8;
    r42 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2e0, &local_0x2d0, 2);
    r43 = DYMsg(r30, @selector(addObject:), r42);

label_0x24d4d8: ;
    r44 = hook_or_fn_0x2466bc(r37, @[@"prefer_data", @"preferData"]);
    r45 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r46 = DYCallSDK(objc_opt_isKindOfClass, r44, r45);
    if (!(r46 & 1)) goto label_0x24d5d4;
    r47 = DYMsg(r44, @selector(allValues));
    r48 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x250, 16);
    if (!r48) goto label_0x24d660;

label_0x24d540: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x24d550;
    r49 = DYCallSDK(objc_enumerationMutation, r47);

label_0x24d550: ;
    r50 = DYMsg(r30, @selector(count));
    if (r50 > 0x12b) goto label_0x24d5c8;
    r51 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x240, &local_0x230, 2);
    r52 = DYMsg(r30, @selector(addObject:), r51);
    if ((0 + 1) < r48) goto label_0x24d544;
    r53 = DYMsg(r47, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, &local_0x250, 16);
    if (r53) goto label_0x24d540;

label_0x24d5c8: ;
    goto label_0x24d660;

label_0x24d5d4: ;
    r54 = hook_or_fn_0x2467a4(r44, @"enumerateKeysAndObjectsUsingBlock:", "v", "@");
    if (!r54) goto label_0x24d66c;
    r55 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x228, 1);
    r56 = hook_or_fn_0x24683c(r44, @"enumerateKeysAndObjectsUsingBlock:", r55, 1);
    if ((0 + 1) < &local_0xf8) goto label_0x24d3d0;
    r57 = DYMsg(r33, @selector(countByEnumeratingWithState:objects:count:), &local_0x160, (v29 - 0xf0), 16);
    if (r57) goto label_0x24d3c8;
    r58 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1a8, 16);
    if (!r58) goto label_0x24d9e8;

label_0x24d6d4: ;

label_0x24d6d8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x24d6e8;
    r59 = DYCallSDK(objc_enumerationMutation, r30);

label_0x24d6e8: ;
    r60 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"raw");
    r61 = hook_or_fn_0x2466bc(r60, @[@"anchor_id", @"anchorId", @"anchorID"], @"raw");
    r62 = hook_or_fn_0x246b88(r61, @[@"anchor_id", @"anchorId", @"anchorID"], @"raw");
    r63 = hook_or_fn_0x246c80(r62, @[@"anchor_id", @"anchorId", @"anchorID"], @"raw");
    r64 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"current");
    r65 = DYMsg(r64, @selector(boolValue));
    if (!r63) goto label_0x24d76c;
    r66 = DYMsg(r62, @selector(isEqual:), r26);
    if ((r66 & 1)) goto label_0x24d77c;
    goto label_0x24d974;

label_0x24d76c: ;
    if (r29 != 1) goto label_0x24d974;

label_0x24d77c: ;
    r67 = hook_or_fn_0x2465d8(r60, @"level");
    r68 = hook_or_fn_0x246c08(r67, @"level");
    r69 = hook_or_fn_0x2466bc(r60, @[@"user_fans_club_status", @"userFansClubStatus"]);
    r70 = hook_or_fn_0x246c08(r69, @[@"user_fans_club_status", @"userFansClubStatus"]);
    if (!r68) goto label_0x24d7e0;
    r71 = DYMsg(r68, @selector(integerValue));
    if (r71 > 0x3e8) goto label_0x24d96c;

label_0x24d7e0: ;
    if (!r70) goto label_0x24d81c;
    r72 = DYMsg(r70, @selector(integerValue));
    if (r72 > 2) goto label_0x24d96c;
    r73 = DYMsg(r70, @selector(integerValue));
    if (r73) goto label_0x24d810;
    r74 = DYMsg(r68, @selector(integerValue));
    if (r74 <= 0) goto label_0x24d810;
    goto label_0x24d96c;
    r75 = DYMsg(r70, @selector(integerValue));
    if (r75 == 1) goto label_0x24d844;
    r76 = DYMsg(r68, @selector(integerValue));
    if (!r70) goto label_0x24d83c;
    if (r76 < 1) goto label_0x24d83c;
    r77 = DYMsg(r70, @selector(integerValue));
    if (r77 == 2) goto label_0x24d844;
    goto label_0x24d95c;

label_0x24d83c: ;
    if (v0 < 1) goto label_0x24d958;

label_0x24d844: ;
    r78 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"clubState");
    r79 = DYMsg(r78, @selector(isEqual:), @"joined");
    if (!(r79 & 1)) goto label_0x24d8c0;
    r80 = DYMsg(r68, @selector(integerValue));
    r81 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"clubLevel");
    r82 = DYMsg(r81, @selector(integerValue));
    if (r80 > r82) goto label_0x24d8c4;
    if (!r70) goto label_0x24d96c;
    if (!0) goto label_0x24d96c;
    r83 = DYMsg(r70, @selector(isEqual:), 0);
    if ((r83 & 1)) goto label_0x24d96c;
    goto label_0x24d96c;

label_0x24d8c4: ;
    r84 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), @"joined", @"clubState");
    r85 = DYMsg(r68, @selector(integerValue));
    if (r85 < 1) goto label_0x24d8fc;
    r86 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r68, @"clubLevel");

label_0x24d8fc: ;
    r87 = hook_or_fn_0x2466bc(r60, @[@"club_name", @"clubName"]);
    r88 = hook_or_fn_0x246b88(r87, @[@"club_name", @"clubName"]);
    r89 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r88, @"clubName");
    goto label_0x24d96c;

label_0x24d958: ;
    if (!r70) goto label_0x24d96c;
    r90 = DYMsg(r70, @selector(integerValue));
    if (!r68) goto label_0x24d96c;
    if (r90) goto label_0x24d96c;
    r91 = DYMsg(r68, @selector(integerValue));
    if ((0 + 1) < r58) goto label_0x24d6d8;
    r92 = DYMsg(r30, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x1a8, 16);
    if (r92) goto label_0x24d6d4;
    goto label_0x24d9ec;

label_0x24d9c0: ;
    r93 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), @"未取得对应目标用户的资料。", @"reason");
    goto label_0x24de64;

label_0x24d9d4: ;
    r94 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), @"未确认主播标识。", @"reason");
    goto label_0x24de60;

label_0x24d9e8: ;
    r95 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"clubState");
    r96 = DYMsg(r95, @selector(isEqual:), @"joined");
    if (!r96) goto label_0x24da3c;
    if (!0) goto label_0x24da3c;
    r97 = DYMsg(0, @selector(integerValue));
    r98 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), ((r97 == 1) ? DYVal(@"lit" ) : DYVal(@"unlit")), @"light");

label_0x24da3c: ;
    if (!0) goto label_0x24da74;
    r99 = hook_or_fn_0x23e224(0, @[@"subscribe"], @"hasSubscribe");
    goto label_0x24da78;

label_0x24da74: ;

label_0x24da78: ;
    r100 = hook_or_fn_0x2466bc(0, @[@"anchor_id", @"anchorId", @"anchorID"]);
    r101 = hook_or_fn_0x246b88(r100, @[@"anchor_id", @"anchorId", @"anchorID"]);
    r102 = hook_or_fn_0x246c80(r101, @[@"anchor_id", @"anchorId", @"anchorID"]);
    if (!r102) goto label_0x24dabc;
    r103 = DYMsg(r101, @selector(isEqual:), r26);

label_0x24dabc: ;
    r104 = hook_or_fn_0x2466bc(0, @[@"is_member", @"isMember"]);
    r105 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r106 = DYCallSDK(objc_opt_isKindOfClass, r104, r105);
    if (!(r106 & 1)) goto label_0x24db28;
    r107 = DYMsg(r104, @selector(doubleValue));
    if (d0 == 0.0) goto label_0x24db08;
    r108 = DYMsg(r104, @selector(doubleValue));
    if (d0 != 1) goto label_0x24db28;

label_0x24db08: ;
    r109 = DYMsg(r104, @selector(boolValue));
    r110 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r109);
    goto label_0x24db90;
    r111 = DYMsg(objc_getClass("NSString"), @selector(class));
    r112 = DYCallSDK(objc_opt_isKindOfClass, r104, r111, r109);
    if (!(r112 & 1)) goto label_0x24db8c;
    r113 = DYMsg(r104, @selector(isEqual:), @"true");
    if ((r113 & 1)) goto label_0x24db54;
    r114 = DYMsg(r104, @selector(isEqual:), @"1");
    if (!(r114 & 1)) goto label_0x24db60;

label_0x24db54: ;
    goto label_0x24db90;

label_0x24db60: ;
    r115 = DYMsg(r104, @selector(isEqual:), @"false");
    if ((r115 & 1)) goto label_0x24db80;
    r116 = DYMsg(r104, @selector(isEqual:), @"0");
    if (!r116) goto label_0x24db8c;

label_0x24db80: ;
    goto label_0x24db90;

label_0x24db8c: ;
    if (((0 == 0) ? DYVal(0 ) : DYVal(r103)) != 1) goto label_0x24dc34;
    r117 = DYMsg(0, @selector(boolValue));
    if (!r117) goto label_0x24dc34;
    r118 = DYMsg(0, @selector(boolValue));
    r119 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), ((r118 != 0) ? DYVal(@"member" ) : DYVal(@"not_member")), @"memberState");
    r120 = hook_or_fn_0x2465d8(0, @"level", ((r118 != 0) ? DYVal(@"member" ) : DYVal(@"not_member")), @"memberState");
    r121 = hook_or_fn_0x246c08(r120, @"level", ((r118 != 0) ? DYVal(@"member" ) : DYVal(@"not_member")), @"memberState");
    r122 = DYMsg(0, @selector(boolValue));
    if (!r122) goto label_0x24dc30;
    if (!r121) goto label_0x24dc30;
    r123 = DYMsg(r121, @selector(integerValue));
    if (r123 > 0x3e8) goto label_0x24dc30;
    r124 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r121, @"memberLevel");
    r125 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"clubState");
    r126 = DYMsg(r125, @selector(isEqual:), @"joined");
    if (!(r126 & 1)) goto label_0x24dc58;
    goto label_0x24dc74;
    r127 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"memberState");
    r128 = DYMsg(r127, @selector(isEqual:), @"member");
    r129 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"clubState");
    r130 = DYMsg(r129, @selector(isEqual:), @"not_joined");
    if (!r130) goto label_0x24dcd8;
    r131 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"memberState");
    r132 = DYMsg(r131, @selector(isEqual:), @"not_member");
    r133 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), ((r128 != 0) ? @"confirmed" : ((r132 != 0) ? DYVal(@"absent" ) : DYVal(@"unknown"))), @"state");
    r134 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r135 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"clubState");
    r136 = DYMsg(r135, @selector(isEqual:), @"unknown");
    if (!r136) goto label_0x24dd44;

label_0x24dd3c: ;
    r137 = DYMsg(v0, @selector(addObject:), v2);
    goto label_0x24dda0;
    r138 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"clubState");
    r139 = DYMsg(r138, @selector(isEqual:), @"joined");
    if (!(r139 & 1)) goto label_0x24dd9c;
    r140 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"light");
    r141 = DYMsg(r140, @selector(isEqual:), @"unknown");
    if (!r141) goto label_0x24dda0;
    goto label_0x24dd3c;
    r142 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"memberState");
    r143 = DYMsg(r142, @selector(isEqual:), @"unknown");
    if (!r143) goto label_0x24ddfc;
    if (!r103) goto label_0x24ddf8;
    r144 = DYMsg(0, @selector(boolValue));
    r145 = DYMsg(r134, @selector(addObject:), ((r144 != 0) ? DYVal(@"专属会员关系未返回" ) : DYVal(@"登录状态未确认，空值不代表未加入")));

label_0x24ddfc: ;
    r146 = DYMsg(r134, @selector(componentsJoinedByString:), @"；");
    r147 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), r146, @"reason");
    r148 = DYMsg(r7, @selector(setObject:forKeyedSubscript:), @"抖音原生直播资料", @"source");
    r149 = DYMsg(r7, @selector(copy));

label_0x24de64: ;
    r150 = DYMsg(arg0[0x20], @selector(libraryResult));
    r151 = DYMsg(r150, @selector(person));
    r152 = DYMsg(objc_getClass("DY778FansResult"), @selector(fromProfileResponse:target:anchor:error:), arg1, r151, arg0[0x28], 0);
    r153 = DYMsg(r152, @selector(level));
    if (!r153) goto label_0x24df90;
    r154 = DYMsg(arg0[0x20], @selector(libraryResult));
    r155 = DYMsg(r154, @selector(level));
    if (!r155) goto label_0x24df9c;
    r156 = DYMsg(arg0[0x20], @selector(libraryResult));
    r157 = DYMsg(r156, @selector(level));
    r158 = DYMsg(r152, @selector(level));
    r159 = DYMsg(r157, @selector(isEqual:), r158);
    if ((r159 & 1)) goto label_0x24dfa4;
    goto label_0x24dff0;

label_0x24df90: ;
    goto label_0x24dff0;

label_0x24dfa4: ;
    r160 = DYMsg(arg0[0x20], @selector(libraryResult));
    r161 = DYMsg(arg0[0x20], @selector(merge:into:), r152, r160);
    r162 = DYMsg(arg0[0x20], @selector(libraryResult));
    r163 = hook_or_fn_0x24c718(r162, r152, r160);
    r164 = DYMsg(arg0[0x20], @selector(completeLibraryEntry:index:), r149, arg0[0x30]);
    if (stack_chk_guard != v8) goto label_0x24e024;
    return arg1;

label_0x24e024: ;

label_0x24d47c: ;
label_0x24d544: ;
label_0x24d660: ;
label_0x24d66c: ;
label_0x24d67c: ;
label_0x24d698: ;
label_0x24d810: ;
label_0x24d81c: ;
label_0x24d8c0: ;
label_0x24d95c: ;
label_0x24d96c: ;
label_0x24d974: ;
label_0x24d9ec: ;
label_0x24db28: ;
label_0x24db90: ;
label_0x24dc30: ;
label_0x24dc34: ;
label_0x24dc58: ;
label_0x24dc74: ;
label_0x24dcd8: ;
label_0x24dd44: ;
label_0x24dd9c: ;
label_0x24dda0: ;
label_0x24ddf8: ;
label_0x24de60: ;
label_0x24de78: ;
label_0x24de7c: ;
label_0x24df9c: ;
label_0x24dff0: ;
label_0x24e008: ;
    return (DYVal)DYVal();
}

// [0x24e028..0x24e088]
DYVal hook_or_fn_0x24e028(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(arg0[0x20], @selector(terminal));
    if (!r1) goto label_0x24e080;
    r2 = DYMsg(arg0[0x20], @selector(generation));
    if (r2 != arg0[0x28]) goto label_0x24e080;
    return DYMsg(arg0[0x20], @selector(queryLibraryIndex:), (arg0[0x30] + 1));

label_0x24e080: ;
    return v0;
}

// [0x24e088..0x24e358] // Refs: HTSLiveUserAPI, IESLiveProfileParamsModel, NSArray, NSNumber
DYVal hook_or_fn_0x24e088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x28, local_0x38;
    DYVal stack_chk_guard;
    r1 = DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveUserAPI"), @selector(new));
    r2 = DYMsg(arg0[0x20], @selector(setNative:), r1);
    r3 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"uid");
    r4 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), @"uid");
    r5 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x38, 2);
    r6 = hook_or_fn_0x24683c(DYMsg(DYCallSDK(NSClassFromString, @"IESLiveProfileParamsModel"), @selector(alloc)), @"initWithTargetUid:anchorID:", r5, 2);
    if (!r6) goto label_0x24e2fc;
    r7 = DYMsg(arg0[0x20], @selector(native));
    r8 = hook_or_fn_0x2467a4(r7, @"fetchUserProfileWithParamsModel:completion:", "v", "@@");
    if (!(r8 & 1)) goto label_0x24e2fc;
    r9 = DYMsg(arg0[0x28], @selector(objectForKeyedSubscript:), @"secUID");
    r10 = hook_or_fn_0x246754(r6, @"secTargetUid", ((r9 == 0) ? DYVal(@"" ) : DYVal(r9)), "@@");
    if (!r10) goto label_0x24e314;
    r11 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), @"roomID");
    r12 = DYMsg(r11, @selector(longLongValue));
    r13 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r12);
    r14 = hook_or_fn_0x246754(r6, @"roomID", r13, "@@");
    if (!r14) goto label_0x24e30c;
    r15 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), @"secUID");
    r16 = hook_or_fn_0x246754(r6, @"secAnchorID", ((r15 == 0) ? DYVal(@"" ) : DYVal(r15)), "@@");
    if (!r16) goto label_0x24e308;
    r17 = hook_or_fn_0x246754(r6, @"requestFromStr", @"", "@@");
    if (!r17) goto label_0x24e308;
    r18 = hook_or_fn_0x246754(r6, @"isPreload", kCFBooleanFalse, "@@");
    if (!(r18 & 1)) goto label_0x24e318;
    r19 = DYMsg(arg0[0x20], @selector(native));
    r20 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 2);
    r21 = hook_or_fn_0x24683c(r19, @"fetchUserProfileWithParamsModel:completion:", r20, 2);
    goto label_0x24e338;

label_0x24e2fc: ;
    goto label_0x24e320;

label_0x24e318: ;

label_0x24e320: ;
    r22 = hook_or_fn_0x246dd8(503);
    return (arg1[0x10])(arg1, 0, r22);
    if (stack_chk_guard != stack_chk_guard) goto label_0x24e354;
    return arg1;

label_0x24e354: ;

label_0x24e308: ;
label_0x24e30c: ;
label_0x24e314: ;
label_0x24e338: ;
    return (DYVal)DYVal();
}

// [0x24e358..0x24e35c]
DYVal hook_or_fn_0x24e358(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg0[0x20][0x10]);
}

// [0x24e35c..0x24e360]
DYVal hook_or_fn_0x24e35c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(finish:error:), arg1, arg2);
}

// [0x24e360..0x24e59c]
DYVal hook_or_fn_0x24e360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v0;
    r1 = hook_or_fn_0x211eb8(arg0[0x20], arg0[0x40], arg2, arg3);
    if (!(r1 & 1)) goto label_0x24e448;
    if (arg2) goto label_0x24e508;
    r2 = DYMsg(arg1, @selector(objectForKeyedSubscript:), @"uid");
    r3 = hook_or_fn_0x246c80(r2, arg0[0x40], @"uid", arg3);
    if ((r3 & 1)) goto label_0x24e3cc;
    r4 = hook_or_fn_0x246dd8(404, @"未取得主播数字标识。", @"uid", arg3);
    if (r4) goto label_0x24e504;

label_0x24e3cc: ;
    r5 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), @"uid");
    r6 = hook_or_fn_0x246c80(r5, @"uid");
    if ((r6 & 1)) goto label_0x24e40c;
    r7 = DYMsg(arg0[0x30], @selector(objectForKeyedSubscript:), @"secUID");
    r8 = hook_or_fn_0x246ce8(r7, @"secUID");
    if (!r8) goto label_0x24e470;

label_0x24e40c: ;
    r9 = hook_or_fn_0x23ea8c(arg0[0x30], arg1);
    if ((r6 & 1)) goto label_0x24e420;
    if ((r9 & 1)) goto label_0x24e478;
    r10 = hook_or_fn_0x246dd8(409, @"主播标识与缓存不一致。");
    if (!r10) goto label_0x24e478;
    goto label_0x24e504;

label_0x24e448: ;
    r11 = hook_or_fn_0x246dd8(-999, @"账号已变化，请重新查询。");
    r12 = DYMsg(arg0[0x28], @selector(finish:error:), 0, r11);
    goto label_0x24e588;

label_0x24e478: ;
    r13 = DYMsg(r11[0x30], @selector(objectForKeyedSubscript:), @"uid");
    r14 = hook_or_fn_0x246c80(r13, @"uid");
    if ((r14 & 1)) goto label_0x24e4b4;
    r15 = DYMsg(r11[0x30], @selector(objectForKeyedSubscript:), @"secUID");
    r16 = hook_or_fn_0x246ce8(r15, @"secUID");
    if (!(r16 & 1)) goto label_0x24e4c0;

label_0x24e4b8: ;
    goto label_0x24e508;

label_0x24e4c0: ;
    r17 = DYMsg(r11[0x30], @selector(objectForKeyedSubscript:), @"handle");
    r18 = hook_or_fn_0x240a58(arg1, r17, @"handle");
    if ((r18 & 1)) goto label_0x24e4b8;
    r19 = hook_or_fn_0x246dd8(409, @"抖音号与返回资料不一致。", @"handle");

label_0x24e504: ;

label_0x24e508: ;
    r20 = DYMsg(v0, @selector(userInfo));
    r21 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"DY778FansSearchBackoff");
    r22 = DYMsg(r21, @selector(boolValue));
    if ((r22 & 1)) goto label_0x24e554;
    r23 = hook_or_fn_0x2381d4(r11[0x30], r11[0x20], ((v0 == 0) ? DYVal(arg1 ) : DYVal(0)), v0);

label_0x24e554: ;
    if (!v0) goto label_0x24e564;
    goto label_0x24e578;
    r24 = hook_or_fn_0x237390(DYVal(0)[0x30], DYVal(0)[0x20]);
    r25 = (r11[0x38][0x10])(r11[0x38], r24, v0);
    if (v0) goto label_0x24e58c;
    return arg1;

label_0x24e420: ;
label_0x24e470: ;
label_0x24e4b4: ;
label_0x24e564: ;
label_0x24e578: ;
label_0x24e588: ;
label_0x24e58c: ;
    return (DYVal)DYVal();
}

// [0x24e59c..0x24e660] // Refs: NSArray, NSNumber
DYVal hook_or_fn_0x24e59c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x28;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg0[0x20], @selector(search));
    r2 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), (arg0[0x38] == 0));
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 4);
    r4 = hook_or_fn_0x24683c(r1, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:", r3, 4);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x24e65c;
    return arg1;

label_0x24e65c: ;
    return (DYVal)DYVal();
}

// [0x24e660..0x24ea1c] // Refs: NSDictionary
DYVal hook_or_fn_0x24e660(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x18, local_0x68, local_0x70;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30, v8;
    r1 = hook_or_fn_0x24ea1c(arg1, arg2, arg2, v30);
    r2 = DYMsg(arg0[0x20], @selector(stopSearchForError:completion:), r1, arg0[0x38]);
    if ((r2 & 1)) goto label_0x24ea00;
    if (!r1) goto label_0x24e6d0;
    r3 = hook_or_fn_0x30dd20(r1, arg2, r1, arg0[0x38]);
    if (!r3) goto label_0x24e780;
    r4 = DYMsg(r3, @selector(searchLibraryRaw:cursor:searchID:page:completion:), r1, @(9007199261256542), 0, 0, arg0[0x38]);
    goto label_0x24ea00;

label_0x24e6d0: ;
    r5 = DYMsg(arg0[0x20], @selector(search));
    r6 = hook_or_fn_0x2465d8(r5, @"userArray");
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x70), &local_0x70, 2);
    r8 = hook_or_fn_0x30eb58(r7, arg0[0x28], &local_0x68, &local_0x70);
    if (!0) goto label_0x24e790;
    return (arg0[0x38][0x10])(arg0[0x38], 0, 0, &local_0x70);
    goto label_0x24e9fc;

label_0x24e780: ;
    return (arg0[0x38][0x10])(arg0[0x38], 0, 0);
    goto label_0x24ea00;

label_0x24e790: ;
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"profile");
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"uid");
    r11 = hook_or_fn_0x246c80(r10, @"uid");
    if (!r11) goto label_0x24e7dc;
    r12 = DYMsg(r10, @selector(loadLibraryProfile:handle:completion:), r9, v3, arg0[0x38]);
    goto label_0x24e9f8;
    r13 = hook_or_fn_0x2465d8(arg1, @"data", r9);
    r14 = hook_or_fn_0x2465d8(arg1, @"cursor", r9);
    if (!r14) goto label_0x24e81c;
    goto label_0x24e874;
    r15 = hook_or_fn_0x2465d8(0, @"cursor", r9);
    if (!r15) goto label_0x24e848;
    goto label_0x24e874;

label_0x24e848: ;
    r16 = DYMsg(arg0[0x20], @selector(search));
    r17 = hook_or_fn_0x2465d8(r16, @"cursor");

label_0x24e874: ;
    r18 = hook_or_fn_0x246c08(r17);
    if (!1) goto label_0x24e894;

label_0x24e894: ;
    if (r14) goto label_0x24e89c;
    r19 = hook_or_fn_0x2465d8(arg1, @"has_more");
    if (!r19) goto label_0x24e8cc;
    goto label_0x24e924;
    r20 = hook_or_fn_0x2465d8(0, @"has_more");
    if (!r20) goto label_0x24e8f4;
    goto label_0x24e920;

label_0x24e8f4: ;
    r21 = DYMsg(arg0[0x20], @selector(search));
    r22 = hook_or_fn_0x2465d8(r21, @"hasMore");
    if (arg0[0x40] > 1) goto label_0x24e9d4;
    r23 = DYMsg(r22, @selector(boolValue));
    if (!r23) goto label_0x24e9d4;
    r24 = DYMsg(r18, @selector(longLongValue));
    r25 = DYMsg(arg0[0x30], @selector(longLongValue));
    if (r24 <= r25) goto label_0x24e9d4;
    r26 = DYMsg(arg0[0x20], @selector(generation));
    r27 = DYCallSDK(dispatch_time, 0, 0x77359400);
    r28 = DYCallSDK(dispatch_after, r27, dispatch_main_q, &local_0x18);
    goto label_0x24e9ec;

label_0x24e9d4: ;
    r29 = DYMsg(v0, @selector(searchLibraryRaw:cursor:searchID:page:completion:), v2, @(9007199261256542), 0, 0, arg0[0x38]);
    if (stack_chk_guard != v8) goto label_0x24ea18;
    return arg1;

label_0x24ea18: ;

label_0x24e7dc: ;
label_0x24e81c: ;
label_0x24e89c: ;
label_0x24e8cc: ;
label_0x24e920: ;
label_0x24e924: ;
label_0x24e9ec: ;
label_0x24e9f8: ;
label_0x24e9fc: ;
label_0x24ea00: ;
    return (DYVal)DYVal();
}

// [0x24ea1c..0x24f038] // Refs: NSArray, NSDictionary, NSError, NSNull
DYVal hook_or_fn_0x24ea1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r44, r45, r46, r47, r48, tmp42, tmp43;
    DYVal local_0x120, local_0x160, local_0x168, local_0x170, local_0x1a0, local_0x220, local_0x240, local_0x2c0, local_0x60, local_0xa0, local_0xe0;
    DYVal stack_chk_guard, v11, v29, v30, v8;
    r1 = hook_or_fn_0x2465d8(arg0, @"data", v30, arg3);
    if (arg0) goto label_0x24ea88;
    r2 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x24ea88: ;
    if (r1) goto label_0x24eaa8;
    r3 = DYMsg(objc_getClass("NSNull"), @selector(null));

label_0x24eaa8: ;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xf0), 2);
    if (!r1) goto label_0x24ec50;
    if (!arg0) goto label_0x24ec58;

label_0x24eacc: ;
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xe0), 16);
    if (!r5) goto label_0x24ec60;

label_0x24eb04: ;

label_0x24eb08: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x24eb18;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x24eb18: ;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x24ec2c;
    r9 = hook_or_fn_0x2466bc(v8[0], @[@"status_code", @"statusCode", @"httpStatus"]);
    r10 = hook_or_fn_0x24f088(r9, @[@"status_code", @"statusCode", @"httpStatus"]);
    if (!r10) goto label_0x24ec28;
    if (arg1) goto label_0x24eb78;
    r11 = hook_or_fn_0x246dd8(r10, @"搜索暂未完成，请稍后重试。");

label_0x24eb78: ;
    r12 = DYMsg(@[@"status_msg", @"statusMsg", @"message", @"error_msg", @"description"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2c0, 16);
    if (!r12) goto label_0x24ec28;

label_0x24ebc8: ;

label_0x24ebcc: ;
    if ((*DYVal(v8)) == (*-999)) goto label_0x24ebdc;
    r13 = DYCallSDK(objc_enumerationMutation, @[@"status_msg", @"statusMsg", @"message", @"error_msg", @"description"]);

label_0x24ebdc: ;
    r14 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), v8[0]);
    r15 = hook_or_fn_0x24f128(r14, v8[0]);
    if ((0 + 1) < r12) goto label_0x24ebcc;
    r16 = DYMsg(@[@"status_msg", @"statusMsg", @"message", @"error_msg", @"description"], @selector(countByEnumeratingWithState:objects:count:), &local_0xe0, &local_0x2c0, 16);
    if (r16) goto label_0x24ebc8;

label_0x24ec28: ;

label_0x24ec2c: ;
    if ((0 + 1) < r5) goto label_0x24eb08;
    r17 = DYMsg((*-999), @selector(countByEnumeratingWithState:objects:count:), &local_0x120, (v29 - 0xe0), 16);
    if (r17) goto label_0x24eb04;
    goto label_0x24ec64;
    if (0) goto label_0x24eacc;
    goto label_0x24eacc;

label_0x24ec60: ;

label_0x24ec64: ;

label_0x24eca0: ;
    if (!arg1) goto label_0x24ef48;
    if (v11 >= 4) goto label_0x24ef48;
    r18 = DYMsg(arg1, @selector(code));
    r19 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInteger:), r18);
    r20 = DYMsg(arg1, @selector(userInfo));
    r21 = DYMsg(r20, @selector(objectForKeyedSubscript:), @"status_code");
    r22 = DYMsg(arg1, @selector(userInfo));
    r23 = DYMsg(r22, @selector(objectForKeyedSubscript:), @"statusCode");
    r24 = DYMsg(arg1, @selector(userInfo));
    r25 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"httpStatus");
    r26 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x220, 4);
    r27 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x240, 16);
    if (!r27) goto label_0x24ee2c;

label_0x24edd4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x24ede4;
    r28 = DYCallSDK(objc_enumerationMutation, r26);

label_0x24ede4: ;
    r29 = hook_or_fn_0x24f088(v8[0]);
    if ((0 + 1) < r27) goto label_0x24edd8;
    r30 = DYMsg(r26, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, &local_0x240, 16);
    if (r30) goto label_0x24edd4;
    r31 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x170, 6);
    r32 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a0, 16);
    if (!r32) goto label_0x24eef8;

label_0x24ee94: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x24eea4;
    r33 = DYCallSDK(objc_enumerationMutation, r31);

label_0x24eea4: ;
    r34 = DYMsg(arg1, @selector(userInfo));
    r35 = DYMsg(r34, @selector(objectForKeyedSubscript:), v8[0]);
    r36 = hook_or_fn_0x24f128(r35, v8[0]);
    if ((0 + 1) < r32) goto label_0x24ee98;
    r37 = DYMsg(r31, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0x1a0, 16);
    if (r37) goto label_0x24ee94;
    r38 = DYMsg(arg1, @selector(userInfo));
    r39 = DYMsg(r38, @selector(objectForKeyedSubscript:), DYVal(NSUnderlyingErrorKey));
    r40 = DYMsg(objc_getClass("NSError"), @selector(class));
    r41 = DYCallSDK(objc_opt_isKindOfClass, r39, r40, DYVal(NSUnderlyingErrorKey), &local_0x1a0);
    goto label_0x24eca0;

label_0x24ef48: ;
    if (!(((((r29 == 0x1ad) == 0x191) ? r29 : (((r10 == 0x1ad) == 0x191) ? r10 : 0)) != 0) & 1)) goto label_0x24eff8;
    tmp42 = (((((r29 == 0x1ad) == 0x191) ? r29 : (((r10 == 0x1ad) == 0x191) ? r10 : 0)) != 0) ? 429 : (((r29 == 0x1ad) == 0x191) ? r29 : (((r10 == 0x1ad) == 0x191) ? r10 : 0)));
    tmp43 = (((((r29 == 0x1ad) == 0x191) ? r29 : (((r10 == 0x1ad) == 0x191) ? r10 : 0)) != 0) ? @"搜索频率受限，请等待 30 秒后重试，或使用 UID / 主页链接。" : @"搜索未获通过，请确认登录状态后重试。");
    r44 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x168, &local_0x160, 1);
    r45 = DYMsg(r44, @selector(mutableCopy));
    if (!(0 & 1)) goto label_0x24efbc;
    r46 = DYMsg(r45, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"DY778FansSearchBackoff");

label_0x24efbc: ;
    if (!0) goto label_0x24efd0;
    r47 = DYMsg(r45, @selector(setObject:forKeyedSubscript:), 0, DYVal(NSUnderlyingErrorKey));

label_0x24efd0: ;
    r48 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778Fans", tmp42, r45);
    goto label_0x24f008;
    if (stack_chk_guard != objc_getClass("TKKSChatBackingState")) goto label_0x24f034;
    return arg1;

label_0x24f034: ;

label_0x24ec50: ;
label_0x24ec58: ;
label_0x24edd8: ;
label_0x24ee2c: ;
label_0x24ee98: ;
label_0x24eef8: ;
label_0x24eff8: ;
label_0x24f008: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansService

@implementation DY778FansService

// [0x247328..0x2473bc] // Keys: DY778.AccountScopeChanged
- (id)init {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansService")), @selector(init));
    if (!r1) goto label_0x2473b0;
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(addObserver:selector:name:object:), r1, @selector(background), DYVal(UIApplicationDidEnterBackgroundNotification), 0);
    r4 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r5 = DYMsg(r4, @selector(addObserver:selector:name:object:), r1, @selector(accountChanged), @"DY778.AccountScopeChanged", 0);

label_0x2473b0: ;
    return r1;
}

// [0x2473bc..0x2474ec]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r2 = DYMsg(r1, @selector(removeObserver:), self);
    r3 = DYMsg(self, @selector(web));
    r4 = DYMsg(r3, @selector(cancel));
    r5 = DYMsg(self, @selector(deadline));
    r6 = DYMsg(r5, @selector(invalidate));
    r7 = DYMsg(self, @selector(redirector));
    r8 = DYMsg(r7, @selector(cancel));
    r9 = DYMsg(self, @selector(task));
    r10 = hook_or_fn_0x24683c(r9, @"cancel", NSArray0__struct);
    r11 = DYMsg(self, @selector(native));
    r12 = hook_or_fn_0x251cf0(r11, @"cancel", NSArray0__struct);
    r13 = DYMsg(self, @selector(search));
    r14 = hook_or_fn_0x2465d8(r13, @"task", NSArray0__struct);
    r15 = hook_or_fn_0x24683c(r14, @"cancel", NSArray0__struct);
    r16 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778FansService")), @selector(dealloc));
    return;
}

// [0x2474ec..0x247540]
- (void)background {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(terminal));
    if (!r1) goto label_0x247538;
    r2 = hook_or_fn_0x246dd8(-999, @"查询已暂停，返回后可重新查询。");
    r3 = DYMsg(self, @selector(finish:error:), 0, r2);
    return;

label_0x247538: ;
    return;
}

// [0x247540..0x2475bc]
- (void)accountChanged {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(terminal));
    if (!r1) goto label_0x24758c;
    r2 = DYMsg(self, @selector(account));
    r3 = DYMsg(self, @selector(accountGeneration));
    r4 = hook_or_fn_0x211eb8(r2, r3);
    if (!(r4 & 1)) goto label_0x247594;

label_0x24758c: ;
    return;

label_0x247594: ;
    r5 = hook_or_fn_0x246dd8(-999, @"账号已变化，请重新查询。");
    r6 = DYMsg(self, @selector(finish:error:), 0, r5);
    return;
}

// [0x2475bc..0x24772c]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    r1 = DYMsg(self, @selector(generation));
    r2 = DYMsg(self, @selector(setGeneration:), (r1 + 1));
    r3 = DYMsg(self, @selector(operation));
    r4 = DYMsg(self, @selector(setOperation:), (r3 + 1));
    r5 = DYMsg(self, @selector(web));
    r6 = DYMsg(r5, @selector(cancel));
    r7 = DYMsg(self, @selector(setWeb:), 0);
    r8 = DYMsg(self, @selector(deadline));
    r9 = DYMsg(r8, @selector(invalidate));
    r10 = DYMsg(self, @selector(setDeadline:), 0);
    r11 = DYMsg(self, @selector(redirector));
    r12 = DYMsg(r11, @selector(cancel));
    r13 = DYMsg(self, @selector(setRedirector:), 0);
    r14 = DYMsg(self, @selector(task));
    r15 = hook_or_fn_0x24683c(r14, @"cancel", NSArray0__struct);
    r16 = DYMsg(self, @selector(setTask:), 0);
    r17 = DYMsg(self, @selector(search));
    r18 = hook_or_fn_0x2465d8(r17, @"task", 0);
    r19 = hook_or_fn_0x24683c(r18, @"cancel", NSArray0__struct);
    r20 = DYMsg(self, @selector(setSearch:), 0);
    r21 = DYMsg(self, @selector(setSearchCandidates:), 0);
    r22 = DYMsg(self, @selector(native));
    r23 = hook_or_fn_0x251cf0(r22, @"cancel", 0);
    r24 = DYMsg(self, @selector(setNative:), 0);
    r25 = DYMsg(self, @selector(setTerminal:), 0);
    r26 = DYMsg(self, @selector(setEnabledCheck:), 0);
    r27 = DYMsg(self, @selector(setLibraryResult:), 0);
    r28 = DYMsg(self, @selector(setLibraryEntries:), 0);
    DYMsg(self, @selector(setLibraryRows:), 0);
    return;
}

// [0x24772c..0x24777c]
- (void)finish:(id)finish error:(id)error {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(terminal));
    r2 = DYMsg(self, @selector(cancel));
    if (!r1) goto label_0x247768;
    (r1[0x10])(r1, finish, error, error);
    return;
    return;

label_0x247768: ;
    return;
}

// [0x24777c..0x247788]
- (BOOL)prepare:(id /* block */)prepare {
    return DYMsg(self, @selector(prepare:enabled:), prepare, __global_block_0x251f44);
}

// [0x247788..0x2478e8]
- (BOOL)prepare:(id /* block */)prepare enabled:(id /* block */)enabled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYMsg(self, @selector(backgroundWork));
    if ((r1 & 1)) goto label_0x2477d4;
    r2 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r3 = DYMsg(r2, @selector(postNotificationName:object:), @"DY778FansInteractiveWork", self);
    r4 = DYMsg(self, @selector(cancel));
    r5 = DYMsg(self, @selector(setTerminal:), prepare);
    r6 = hook_or_fn_0x246e74(prepare, prepare, self);
    r7 = DYMsg(self, @selector(setAccount:), r6);
    r8 = DYMsg(self, @selector(setEnabledCheck:), enabled);
    r9 = hook_or_fn_0x211e74(r8, enabled, self);
    r10 = DYMsg(self, @selector(setAccountGeneration:), r9);
    if (!enabled) goto label_0x24788c;
    r11 = (enabled[0x10])(enabled, _cmd, r9, self);
    if (!(r11 & 1)) goto label_0x24788c;
    r12 = DYMsg(self, @selector(account));
    r13 = hook_or_fn_0x246c80(r12, r9, self);
    if (!(r13 & 1)) goto label_0x24789c;
    r14 = DYMsg(self, @selector(account));
    r15 = DYMsg(self, @selector(accountGeneration));
    r16 = hook_or_fn_0x211eb8(r14, r15, r9, self);
    if (!(r16 & 1)) goto label_0x2478a8;
    r17 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r18 = DYMsg(r17, @selector(applicationState));
    if (!r18) goto label_0x2478e0;
    r19 = DYMsg(self, @selector(background));
    goto label_0x2478cc;

label_0x24788c: ;
    goto label_0x2478b4;

label_0x24789c: ;
    goto label_0x2478b0;

label_0x2478a8: ;

label_0x2478b0: ;

label_0x2478b4: ;
    r20 = hook_or_fn_0x246dd8();
    r21 = DYMsg(self, @selector(finish:error:), 0, r20);

label_0x2478cc: ;
    return 0;

label_0x2478e0: ;
    goto label_0x2478d0;

label_0x2477d4: ;
label_0x2478d0: ;
    return (BOOL)DYVal();
}

// [0x2478e8..0x247c20]
- (void)stage:(id)stage start:(id /* block */)start reply:(id /* block */)reply {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x0, local_0x40;
    DYVal v0, v29, v4;
    r1 = DYMsg(self, @selector(terminal));
    if (!r1) goto label_0x247ba0;
    r2 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r3 = DYMsg(r2, @selector(applicationState));
    if (!r3) goto label_0x247950;
    r4 = DYMsg(self, @selector(background));
    goto label_0x247ba0;

label_0x247950: ;
    r5 = DYMsg(self, @selector(account));
    r6 = DYMsg(self, @selector(accountGeneration));
    r7 = hook_or_fn_0x211eb8(r5, r6);
    if (!r7) goto label_0x247b80;
    r8 = DYMsg(self, @selector(enabledCheck));
    if (!r8) goto label_0x247b80;
    r9 = DYMsg(self, @selector(enabledCheck));
    (r9[0x10])(r9, r6);
    return;
    if (!(r9 & 1)) goto label_0x247b84;
    r10 = DYMsg(self, @selector(generation));
    r11 = DYMsg(self, @selector(operation));
    r12 = DYMsg(self, @selector(setOperation:), (r11 + 1));
    r13 = DYMsg(self, @selector(deadline));
    r14 = DYMsg(r13, @selector(invalidate));
    r15 = DYMsg(self, @selector(setDeadline:), 0);
    r16 = DYMsg(self, @selector(progress));
    if (!r16) goto label_0x247a1c;
    r17 = DYMsg(self, @selector(progress));
    (r17[0x10])(r17, stage, 0);
    return;
    r18 = DYMsg(self, @selector(generation));
    r19 = DYMsg(self, @selector(operation));
    r20 = DYMsg(self, @selector(terminal));
    if ((r11 + 1) != r19) goto label_0x247ba0;
    if (!r20) goto label_0x247ba0;
    *(v29 - 0x70) = /* weak */ self;
    r21 = DYMsg(self, @selector(libraryResult));
    r22 = DYMsg(objc_getClass("NSTimer"), @selector(timerWithTimeInterval:repeats:block:), 0, &local_0x0, v4);
    r23 = DYMsg(self, @selector(setDeadline:), r22);
    r24 = DYMsg(objc_getClass("NSRunLoop"), @selector(mainRunLoop));
    r25 = DYMsg(self, @selector(deadline));
    r26 = DYMsg(r24, @selector(addTimer:forMode:), r25, DYVal(NSRunLoopCommonModes));
    r27 = (start[0x10])(start, &local_0x40, r25, DYVal(NSRunLoopCommonModes));
    goto label_0x247ba0;
    r28 = hook_or_fn_0x246dd8(-999, @"账号或设置已变化，请重新查询。", r25, DYVal(NSRunLoopCommonModes));
    r29 = DYMsg(r25, @selector(finish:error:), 0, r28);
    return;
    if (@"账号或设置已变化，请重新查询。" != 1) goto label_0x247c10;
    r30 = DYCallSDK(objc_begin_catch, stage, @"账号或设置已变化，请重新查询。", 0, r28);
    r31 = hook_or_fn_0x246dd8(503, @"当前版本的数据服务暂不可用。", 0, r28);
    (r28[0x10])(r28, 0, r31, r28);
    return;
    r32 = DYCallSDK(objc_end_catch, r30, 0, r31, r28);
    goto label_0x247b64;
    r33 = DYCallSDK(objc_end_catch, r32, 0, r31, r28);
    goto label_0x247c10;
    goto label_0x247c14;
    goto label_0x247c0c;

label_0x247c0c: ;
    r34 = __Unwind_Resume(v0);

label_0x247a1c: ;
label_0x247b64: ;
label_0x247b80: ;
label_0x247b84: ;
label_0x247ba0: ;
label_0x247c10: ;
label_0x247c14: ;
    return;
}

// [0x247c20..0x247efc]
- (void)get:(id)get params:(id)params reply:(id /* block */)reply {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x50, local_0x90;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(@[@"apiDomain", @"apiHost"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (!r1) goto label_0x247e7c;

label_0x247c8c: ;

label_0x247c94: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x247cac;
    r2 = DYCallSDK(objc_enumerationMutation, @[@"apiDomain", @"apiHost"]);

label_0x247cac: ;
    r3 = hook_or_fn_0x24683c(DYCallSDK(NSClassFromString, @"NetworkProviderDomain"), v8[0], NSArray0__struct);
    r4 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, NSArray0__struct);
    if (!(r5 & 1)) goto label_0x247cec;
    r6 = DYMsg(r3, @selector(absoluteString));
    goto label_0x247cfc;

label_0x247cec: ;
    r7 = hook_or_fn_0x246b88(r3);
    r8 = DYMsg(r7, @selector(length));
    if (!r8) goto label_0x247dc0;
    r9 = DYMsg(r7, @selector(containsString:), @"://");
    if ((r9 & 1)) goto label_0x247d38;
    r10 = DYMsg(@"https://", @selector(stringByAppendingString:), r7);

label_0x247d38: ;
    r11 = DYMsg(objc_getClass("NSURLComponents"), @selector(componentsWithString:), r10);
    r12 = DYMsg(r11, @selector(scheme));
    r13 = DYMsg(r12, @selector(lowercaseString));
    r14 = DYMsg(r13, @selector(isEqual:), @"https");
    if (!r14) goto label_0x247dc8;
    r15 = DYMsg(r11, @selector(host));
    r16 = DYMsg(r15, @selector(length));
    if (!r16) goto label_0x247dd0;
    r17 = DYMsg(r11, @selector(user));
    r18 = DYMsg(r17, @selector(length));
    if (!r18) goto label_0x247dd8;
    goto label_0x247df8;

label_0x247dc0: ;
    goto label_0x247e50;

label_0x247dc8: ;
    goto label_0x247e0c;

label_0x247dd0: ;
    goto label_0x247e00;

label_0x247dd8: ;
    r19 = DYMsg(r11, @selector(password));
    r20 = DYMsg(r19, @selector(length));
    if (((r20 != 0) & 1)) goto label_0x247e4c;
    r21 = DYMsg(r11, @selector(setPath:), @"");
    r22 = DYMsg(r11, @selector(setQuery:), 0);
    r23 = DYMsg(r11, @selector(setFragment:), 0);
    r24 = DYMsg(r11, @selector(string));
    if (!(r20 != 0)) goto label_0x247e94;
    if ((0 + 1) < r1) goto label_0x247c94;
    r25 = DYMsg(@[@"apiDomain", @"apiHost"], @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x90, 16);
    if (r25) goto label_0x247c8c;

label_0x247e7c: ;
    r26 = hook_or_fn_0x24f500(2);
    goto label_0x247e98;

label_0x247e94: ;

label_0x247e98: ;
    r27 = DYMsg(r24, @selector(stringByAppendingString:), get);
    r28 = DYMsg(r27, @selector(getURL:params:progress:reply:), r27, params, @"正在读取用户资料…", @selector(iconOnlyMode));
    if (stack_chk_guard != v8) goto label_0x247ef8;
    return;

label_0x247ef8: ;

label_0x247cfc: ;
label_0x247df8: ;
label_0x247e00: ;
label_0x247e0c: ;
label_0x247e4c: ;
label_0x247e50: ;
    return;
}

// [0x247efc..0x247f78]
- (void)getURL:(id)getURL params:(id)params progress:(id)progress reply:(id /* block */)reply {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(stage:start:reply:), progress, &local_0x8, reply);
    return;
}

// [0x247f78..0x248240]
- (void)resolveParsed:(id)resolveParsed completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x30, local_0x68, local_0x8, local_0x98;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(resolveParsed, @selector(objectForKeyedSubscript:), @"kind");
    r2 = DYMsg(resolveParsed, @selector(objectForKeyedSubscript:), @"value");
    r3 = DYMsg(r1, @selector(isEqual:), @"url");
    if (!r3) goto label_0x2480a4;
    r4 = DYMsg(self, @selector(stage:start:reply:), @"正在展开分享链接…", &local_0x98, &local_0x68);

label_0x248070: ;
    if (stack_chk_guard != v8) goto label_0x24823c;
    return;
    r5 = DYMsg(r1, @selector(isEqual:), @"handle");
    if (!r5) goto label_0x24815c;
    r6 = DYMsg(self, @selector(stopSearchForError:completion:), 0, completion);
    if ((r6 & 1)) goto label_0x248074;
    r7 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r8 = DYMsg(self, @selector(setSearchCandidates:), r7);
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x60), (v29 - 0x68), 1);
    r10 = DYMsg(self, @selector(web:params:reply:), @"lookup", r9, &local_0x30);
    goto label_0x248070;

label_0x24815c: ;
    r11 = DYMsg(r1, @selector(isEqual:), @"video");
    if (!r11) goto label_0x2481e8;
    r12 = hook_or_fn_0x24f500(12, @"video");
    r13 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x70), (v29 - 0x78), 1);
    r14 = DYMsg(self, @selector(get:params:reply:), r12, r13, &local_0x8);
    goto label_0x248070;

label_0x2481e8: ;
    r15 = DYMsg(r1, @selector(isEqual:), @"uid");
    r16 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x80), (v29 - 0x88), 1);
    r17 = DYMsg(self, @selector(loadAnchor:completion:), r16, completion);
    goto label_0x248070;

label_0x24823c: ;

label_0x248074: ;
label_0x2480a4: ;
    return;
}

// [0x248240..0x248480]
- (BOOL)stopSearchForError:(id)stopSearchForError completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(backgroundWork));
    if (!r1) goto label_0x24829c;
    r2 = hook_or_fn_0x246dd8(409, @"自动任务不会搜索抖音号，请在星牌查询中手动确认账号。", stopSearchForError, completion);
    return (completion[0x10])(completion, 0, r2, completion);
    goto label_0x2483b8;

label_0x24829c: ;
    r3 = DYMsg(self, @selector(account));
    r4 = DYMsg(self, @selector(accountGeneration));
    r5 = DYMsg(objc_getClass("DY778FansService"), @selector(class));
    r6 = DYCallSDK(objc_sync_enter, r5);
    r7 = DYMsg(r3, @selector(isEqual:), g_data_0x88e500);
    if ((((r4 != g_data_0x88e530) ? DYVal(0 ) : DYVal(r7)) & 1)) goto label_0x248314;
    r8 = DYMsg(r3, @selector(copy));
    g_data_0x88e500 = r8;

label_0x248314: ;
    r9 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    r10 = DYMsg(r9, @selector(systemUptime));
    r11 = DYMsg(stopSearchForError, @selector(code));
    if (r11 != 0x1ad) goto label_0x24834c;
    g_data_0x88e538 = (d8 + 30);
    r12 = DYMsg(stopSearchForError, @selector(code));
    if (r12 == -0x3e7) goto label_0x248380;
    r13 = DYMsg(stopSearchForError, @selector(code));
    if (r13 == 0x191) goto label_0x248380;
    r14 = DYMsg(stopSearchForError, @selector(code));
    if (r14 == 0x193) goto label_0x248380;
    r15 = DYMsg(stopSearchForError, @selector(code));
    if (r15 != 0x4e23) goto label_0x2483e0;
    r16 = DYCallSDK(objc_sync_exit, r5);
    if (!stopSearchForError) goto label_0x2483b4;
    return (completion[0x10])(completion, 0, stopSearchForError);
    if (stack_chk_guard != stack_chk_guard) goto label_0x248464;
    return (stopSearchForError != 0);

label_0x2483e0: ;
    if (stopSearchForError[0x538] <= d8) goto label_0x24845c;
    r17 = DYMsg(stopSearchForError, @selector(code));
    if (r17 == 0x1ad) goto label_0x248380;
    r18 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r19 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778Fans", 429, r18);
    goto label_0x248388;

label_0x24845c: ;
    goto label_0x248388;

label_0x248464: ;
    goto label_0x24846c;
    r20 = DYCallSDK(objc_sync_exit, r5);
    goto label_0x24847c;
    r21 = __Unwind_Resume(r20);

label_0x24834c: ;
label_0x248380: ;
label_0x248388: ;
label_0x2483b4: ;
label_0x2483b8: ;
label_0x24846c: ;
label_0x24847c: ;
    return (BOOL)DYVal();
}

// [0x248480..0x2487cc]
- (BOOL)acceptSearch:(id)acceptSearch handle:(id)handle completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x30, local_0x78, local_0x80, local_0x90, local_0xa0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r3 = hook_or_fn_0x240c44(acceptSearch, r2, 0, &local_0x78);
    r4 = DYMsg(r2, @selector(allValues));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xa0, 16);
    if (!r5) goto label_0x2486a0;

label_0x24853c: ;

label_0x248540: ;
    if ((*DYVal(v8)) == (*800)) goto label_0x248550;
    r6 = DYCallSDK(objc_enumerationMutation, r4);

label_0x248550: ;
    r7 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"person");
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"uid");
    r9 = DYMsg(r8, @selector(length));
    r10 = DYMsg(r7, @selector(objectForKeyedSubscript:), ((r9 == 0) ? DYVal(@"secUID" ) : DYVal(@"uid")));
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x248678;
    r12 = DYMsg(self, @selector(searchCandidates));
    r13 = DYMsg(r12, @selector(count));
    if (r13 <= 59) goto label_0x248624;
    r14 = DYMsg(self, @selector(searchCandidates));
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), r10);
    if (r15) goto label_0x248628;
    goto label_0x248644;

label_0x248628: ;
    r16 = DYMsg(self, @selector(searchCandidates));
    r17 = DYMsg(r16, @selector(setObject:forKeyedSubscript:), r7, r10);

label_0x248644: ;
    r18 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"raw");
    r19 = hook_or_fn_0x240a58(r18, handle, @"raw");
    if (!r19) goto label_0x248678;
    r20 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r7, r10);
    if ((0 + 1) < r5) goto label_0x248540;
    r21 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xa0, 16);
    if (r21) goto label_0x24853c;
    r22 = DYMsg(r1, @selector(count));
    if (r22 != 1) goto label_0x2486e4;
    r23 = DYMsg(r1, @selector(allValues));
    r24 = DYMsg(r23, @selector(firstObject));
    r25 = DYMsg(self, @selector(loadAnchor:completion:), r24, completion);
    goto label_0x24877c;
    r26 = DYMsg(r1, @selector(count));
    if (r26 < 2) goto label_0x248790;
    r27 = DYMsg(r1, @selector(allValues));
    r28 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x90, &local_0x80, 2);
    r29 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778Fans", 300, r28);
    return (completion[0x10])(completion, 0, r29, 300);

label_0x24877c: ;
    goto label_0x248798;

label_0x248790: ;
    if (stack_chk_guard != v8) goto label_0x2487c8;
    return 0;

label_0x2487c8: ;

label_0x248624: ;
label_0x248678: ;
label_0x2486a0: ;
label_0x2486e4: ;
label_0x248798: ;
    return (BOOL)DYVal();
}

// [0x2487cc..0x24890c]
- (void)finishSearch:(id /* block */)finishSearch error:(id)error {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x18, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(searchCandidates));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x2488c4;
    r3 = DYMsg(self, @selector(searchCandidates));
    r4 = DYMsg(r3, @selector(allValues));
    r5 = DYMsg(r4, @selector(sortedArrayUsingComparator:), __global_block_0x251540);
    r6 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x18, &local_0x8, 2);
    r7 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778Fans", 300, r6);
    (finishSearch[0x10])(finishSearch, 0, r7, 300);
    return;
    goto label_0x2488f0;

label_0x2488c4: ;
    if (error) goto label_0x2488e8;
    r8 = hook_or_fn_0x246dd8(404, @"未匹配到该抖音号，请核对后重试；数字 UID 请使用 UID 模式。");
    (finishSearch[0x10])(finishSearch, 0, r8);
    return;
    if (!error) goto label_0x2488bc;
    if (stack_chk_guard != stack_chk_guard) goto label_0x248908;
    return;

label_0x248908: ;

label_0x2488bc: ;
label_0x2488e8: ;
label_0x2488f0: ;
    return;
}

// [0x24890c..0x2489e0]
- (void)searchHandle:(id)searchHandle cursor:(id)cursor page:(NSUInteger)page completion:(id /* block */)completion {
    DYVal r1, r2;
    DYVal local_0x50, local_0x8;
    r1 = DYMsg(self, @selector(stopSearchForError:completion:), 0, completion);
    if ((r1 & 1)) goto label_0x2489cc;
    r2 = DYMsg(self, @selector(stage:start:reply:), @"正在匹配抖音号…", &local_0x50, &local_0x8);
    return;

label_0x2489cc: ;
    return;
}

// [0x2489e0..0x248c64]
- (void)searchWeb:(id)searchWeb route:(NSUInteger)route cursor:(id)cursor page:(NSUInteger)page completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x10, local_0x60, local_0xd8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(stopSearchForError:completion:), 0, completion);
    if ((r1 & 1)) goto label_0x248c44;
    if (route < 2) goto label_0x248a38;
    r2 = DYMsg(self, @selector(finishSearch:error:), completion, 0);
    goto label_0x248c44;

label_0x248a38: ;
    r3 = DYMsg(objc_getClass("NSUUID"), @selector(UUID));
    r4 = DYMsg(r3, @selector(UUIDString));
    r5 = DYMsg(r4, @selector(stringByReplacingOccurrencesOfString:withString:), @"-", @"");
    r6 = DYMsg(cursor, @selector(stringValue));
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xd8, &local_0x60, 15);
    r8 = DYMsg(self, @selector(web:params:reply:), ((route == 0) ? DYVal(@"search" ) : DYVal(@"discover")), r7, &local_0x10);
    if (stack_chk_guard != &hook_or_fn_0x250f94) goto label_0x248c60;
    return;

label_0x248c60: ;

label_0x248c44: ;
    return;
}

// [0x248c64..0x248cf8]
- (void)resolveInput:(id)resolveInput mode:(NSInteger)mode completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(prepare:), completion);
    if (!r1) goto label_0x248cec;
    r2 = hook_or_fn_0x240114(resolveInput, mode, &local_0x28, mode);
    if (!r2) goto label_0x248ce0;
    r3 = DYMsg(self, @selector(resolveParsed:completion:), r2, &local_0x0);
    goto label_0x248ce4;
    r4 = DYMsg(self, @selector(finish:error:), 0, 0);
    return;

label_0x248ce0: ;
label_0x248ce4: ;
label_0x248cec: ;
    return;
}

// [0x248cf8..0x248d8c]
- (void)resolveProfileInput:(id)resolveProfileInput enabled:(id /* block */)enabled completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x28;
    r1 = DYMsg(self, @selector(prepare:enabled:), completion, enabled);
    if (!r1) goto label_0x248d80;
    r2 = hook_or_fn_0x240114(resolveProfileInput, 0, &local_0x28, enabled);
    if (!r2) goto label_0x248d74;
    r3 = DYMsg(self, @selector(resolveParsed:completion:), r2, &local_0x0);
    goto label_0x248d78;
    r4 = DYMsg(self, @selector(finish:error:), 0, 0);
    return;

label_0x248d74: ;
label_0x248d78: ;
label_0x248d80: ;
    return;
}

// [0x248d8c..0x248f8c]
- (void)queryInput:(id)queryInput mode:(NSInteger)mode target:(id)target anchor:(id)anchor completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x30, local_0x38, local_0x68, local_0x90;
    DYVal stack_chk_guard, v29, v30;
    r1 = DYMsg(self, @selector(prepare:), &local_0x68);
    if (!r1) goto label_0x248f68;
    if (!target) goto label_0x248e6c;
    r2 = DYMsg(target, @selector(objectForKeyedSubscript:), @"uid");
    r3 = hook_or_fn_0x246c80(r2, v30, @"uid", mode);
    if (!r3) goto label_0x248e70;
    r4 = DYMsg(self, @selector(loadAnchor:completion:), target, &local_0x38);
    goto label_0x248f60;

label_0x248e6c: ;
    goto label_0x248ee8;

label_0x248e70: ;
    r5 = DYMsg(target, @selector(objectForKeyedSubscript:), @"secUID");
    r6 = hook_or_fn_0x246ce8(r5, @"secUID");
    if (!r6) goto label_0x248ee8;
    r7 = DYMsg(target, @selector(objectForKeyedSubscript:), @"secUID");
    r8 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x80), &local_0x90, 2);
    goto label_0x248f10;

label_0x248ee8: ;
    r9 = hook_or_fn_0x240114(queryInput, r8, &local_0x30);
    if (!target) goto label_0x248f14;

label_0x248f14: ;
    if (!r9) goto label_0x248f4c;
    r10 = DYMsg(self, @selector(resolveParsed:completion:), r9, &local_0x0);
    goto label_0x248f58;
    r11 = DYMsg(self, @selector(finish:error:), 0, 0);
    if (stack_chk_guard != &hook_or_fn_0x250ed4) goto label_0x248f88;
    return;

label_0x248f88: ;

label_0x248f10: ;
label_0x248f4c: ;
label_0x248f58: ;
label_0x248f60: ;
label_0x248f68: ;
    return;
}

// [0x248f8c..0x248fe8]
- (void)refreshPerson:(id)refreshPerson completion:(id /* block */)completion {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(prepare:), completion);
    if (!r1) goto label_0x248fdc;
    r2 = DYMsg(self, @selector(loadAnchor:force:completion:), refreshPerson, 1, &local_0x8);
    return;

label_0x248fdc: ;
    return;
}

// [0x248fe8..0x248ff4]
- (void)loadAnchor:(id)loadAnchor completion:(id /* block */)completion {
    DYMsg(self, @selector(loadAnchor:force:completion:), loadAnchor, 0, completion);
    return;
}

// [0x248ff4..0x249318]
- (void)loadAnchor:(id)loadAnchor force:(BOOL)force completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x10;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    if ((force & 1)) goto label_0x249190;
    r1 = hook_or_fn_0x250a08(loadAnchor, v30, loadAnchor, force);
    r2 = DYMsg(loadAnchor, @selector(objectForKeyedSubscript:), @"uid");
    r3 = hook_or_fn_0x246b88(r2, v30, @"uid", force);
    r4 = DYMsg(r1, @selector(objectForKeyedSubscript:), r3);
    if (!r4) goto label_0x24907c;
    goto label_0x2490cc;

label_0x24907c: ;
    r5 = hook_or_fn_0x250a08();
    r6 = DYMsg(loadAnchor, @selector(objectForKeyedSubscript:), @"secUID");
    r7 = hook_or_fn_0x246b88(r6, @"secUID");
    r8 = DYMsg(r5, @selector(objectForKeyedSubscript:), r7);
    if (!r8) goto label_0x249154;
    r9 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r10 = DYMsg(r9, @selector(timeIntervalSince1970));
    r11 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"time");
    r12 = DYMsg(r11, @selector(doubleValue));
    if ((d8 - d0) <= 120) goto label_0x24915c;
    r13 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"person");
    r14 = hook_or_fn_0x23ea8c(loadAnchor, r13, @"person");
    if (!r14) goto label_0x249164;
    r15 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"person");
    goto label_0x249168;

label_0x249154: ;
    goto label_0x249174;

label_0x24915c: ;
    goto label_0x24916c;

label_0x249164: ;
    if (!0) goto label_0x249190;
    (completion[0x10])(completion, 0, 0);
    return;
    goto label_0x249304;
    r16 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r17 = DYMsg(loadAnchor, @selector(objectForKeyedSubscript:), @"uid");
    r18 = hook_or_fn_0x246c80(r17, 0, @"uid");
    if (!r18) goto label_0x2491e4;
    r19 = DYMsg(loadAnchor, @selector(objectForKeyedSubscript:), @"uid");
    r20 = DYMsg(r16, @selector(setObject:forKeyedSubscript:), r19, @"user_id");
    r21 = DYMsg(loadAnchor, @selector(objectForKeyedSubscript:), @"secUID");
    r22 = hook_or_fn_0x246ce8(r21, 0, @"secUID", @"user_id");
    if (!r22) goto label_0x249224;
    r23 = DYMsg(loadAnchor, @selector(objectForKeyedSubscript:), @"secUID");
    r24 = DYMsg(r16, @selector(setObject:forKeyedSubscript:), r23, @"sec_user_id");
    r25 = DYMsg(r16, @selector(count));
    if (!r25) goto label_0x2492dc;
    r26 = hook_or_fn_0x24f500(11, 0, r23, @"sec_user_id");
    r27 = DYMsg(self, @selector(get:params:reply:), r26, r16, &local_0x10);
    goto label_0x249300;

label_0x2492dc: ;
    r28 = hook_or_fn_0x246dd8(400, @"账号标识无效，请重新复制主页链接。");
    (completion[0x10])(completion, 0, r28);
    return;

label_0x249300: ;
    return;

label_0x2490cc: ;
label_0x249168: ;
label_0x24916c: ;
label_0x249174: ;
label_0x249190: ;
label_0x2491e4: ;
label_0x249224: ;
label_0x249304: ;
    return;
}

// [0x249318..0x24938c]
- (id)emptyResult:(id)emptyResult anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("DY778FansResult"), @selector(new));
    r2 = DYMsg(r1, @selector(setPerson:), emptyResult);
    r3 = DYMsg(r1, @selector(setAnchor:), anchor);
    r4 = DYMsg(r1, @selector(setClubs:), NSArray0__struct);
    r5 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r6 = DYMsg(r1, @selector(setDate:), r5);
    return r1;
}

// [0x24938c..0x2494d0]
- (BOOL)hasBadge:(id)hasBadge anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    if (!anchor) goto label_0x249484;
    r1 = DYMsg(hasBadge, @selector(clubs));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x249478;

label_0x2493e0: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2493f0;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"anchorUID");
    r5 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"uid");
    r6 = DYMsg(r4, @selector(isEqual:), r5);
    if (!r6) goto label_0x24945c;
    r7 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"level");
    r8 = DYMsg(r7, @selector(integerValue));
    if (r8 > 0) goto label_0x2494a4;
    goto label_0x249464;
    if ((0 + 1) < r2) goto label_0x2493e4;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r9) goto label_0x2493e0;
    goto label_0x2494ac;

label_0x249484: ;
    r10 = DYMsg(@"anchorUID", @selector(clubs));
    r11 = DYMsg(r10, @selector(count));
    goto label_0x2494b0;

label_0x2494ac: ;
    if (stack_chk_guard != v8) goto label_0x2494cc;
    return 1;

label_0x2494cc: ;

label_0x2493e4: ;
label_0x2493f0: ;
label_0x24945c: ;
label_0x249464: ;
label_0x249478: ;
label_0x2494a4: ;
label_0x2494b0: ;
    return (BOOL)DYVal();
}

// [0x2494d0..0x249604]
- (BOOL)hasStrongBadge:(id)hasStrongBadge anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    if (!anchor) goto label_0x2495c8;
    r1 = DYMsg(hasStrongBadge, @selector(clubs));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r2) goto label_0x2495bc;

label_0x249524: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x249534;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"anchorUID");
    r5 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"uid");
    r6 = DYMsg(r4, @selector(isEqual:), r5);
    if (!r6) goto label_0x2495a0;
    r7 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"level");
    r8 = DYMsg(r7, @selector(integerValue));
    if (r8 > 1) goto label_0x2495d8;
    goto label_0x2495a8;
    if ((0 + 1) < r2) goto label_0x249528;
    r9 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r9) goto label_0x249524;
    goto label_0x2495e0;
    r10 = DYMsg(0, @selector(hasBadge:anchor:), @"anchorUID", 0);
    goto label_0x2495e4;

label_0x2495e0: ;
    if (stack_chk_guard != v8) goto label_0x249600;
    return 1;

label_0x249600: ;

label_0x249528: ;
label_0x249534: ;
label_0x2495a0: ;
label_0x2495a8: ;
label_0x2495bc: ;
label_0x2495c8: ;
label_0x2495d8: ;
label_0x2495e4: ;
    return (BOOL)DYVal();
}

// [0x249604..0x249970]
- (void)merge:(id)merge into:(id)into {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    if (!merge) goto label_0x249950;
    r1 = DYMsg(into, @selector(person));
    r2 = DYMsg(merge, @selector(person));
    r3 = hook_or_fn_0x23ea8c(r1, r2, merge, into);
    if (!r3) goto label_0x249950;
    r4 = DYMsg(into, @selector(mergeGradeFromResult:), merge);
    r5 = DYMsg(into, @selector(person));
    r6 = DYMsg(r5, @selector(mutableCopy));
    r7 = DYMsg(merge, @selector(person));
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (!r8) goto label_0x249760;

label_0x2496b8: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2496c8;
    r9 = DYCallSDK(objc_enumerationMutation, r7);

label_0x2496c8: ;
    r10 = DYMsg(merge, @selector(person));
    r11 = DYMsg(r10, @selector(objectForKeyedSubscript:), v8[0]);
    r12 = hook_or_fn_0x246b88(r11, v8[0]);
    r13 = DYMsg(r12, @selector(length));
    if (!r13) goto label_0x249748;
    r14 = DYMsg(merge, @selector(person));
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), v8[0]);
    r16 = DYMsg(r6, @selector(setObject:forKeyedSubscript:), r15, v8[0]);
    if ((0 + 1) < r8) goto label_0x2496bc;
    r17 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x70, (v29 - 0xe0), 16);
    if (r17) goto label_0x2496b8;
    r18 = DYMsg(into, @selector(setPerson:), r6);
    r19 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r20 = DYMsg(into, @selector(clubs));
    r21 = DYMsg(merge, @selector(clubs));
    r22 = DYMsg(r20, @selector(arrayByAddingObjectsFromArray:), ((r21 == 0) ? DYVal(NSArray0__struct ) : DYVal(r21)));
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (!r23) goto label_0x249920;

label_0x2497ec: ;

label_0x2497f0: ;
    if ((*DYVal(v8)) == DYVal(NSArray0__struct)) goto label_0x249800;
    r24 = DYCallSDK(objc_enumerationMutation, r22);

label_0x249800: ;
    r25 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"anchorUID");
    r26 = DYMsg(r25, @selector(length));
    if (!r26) goto label_0x249838;
    r27 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"anchorUID");
    goto label_0x249870;

label_0x249838: ;
    r28 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"clubName");
    r29 = DYMsg(@"name:", @selector(stringByAppendingString:), r28);
    r30 = DYMsg(r19, @selector(objectForKeyedSubscript:), r29);
    if (!r30) goto label_0x2498f0;
    r31 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"level");
    r32 = DYMsg(r31, @selector(integerValue));
    r33 = DYMsg(r30, @selector(objectForKeyedSubscript:), @"level");
    r34 = DYMsg(r33, @selector(integerValue));
    if (r32 < r34) goto label_0x2498f8;
    r35 = DYMsg(r19, @selector(setObject:forKeyedSubscript:), v8[0], r29);
    if ((0 + 1) < r23) goto label_0x2497f0;
    r36 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0xb0, 16);
    if (r36) goto label_0x2497ec;
    r37 = DYMsg(r19, @selector(allValues));
    r38 = DYMsg(into, @selector(setClubs:), r37);
    if (stack_chk_guard != r23) goto label_0x24996c;
    return;

label_0x24996c: ;

label_0x2496bc: ;
label_0x249748: ;
label_0x249760: ;
label_0x249870: ;
label_0x2498f0: ;
label_0x2498f8: ;
label_0x249920: ;
label_0x249950: ;
    return;
}

// [0x249970..0x249a10]
- (void)web:(id)web params:(id)params reply:(id /* block */)reply {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(@[@"lookup", @"profile", @"search", @"discover"], @selector(containsObject:), web);
    r2 = DYMsg(self, @selector(stage:start:reply:), ((r1 != 0) ? DYVal(@"正在查找账号资料…" ) : DYVal(@"正在查询灯牌资料…")), &local_0x8, reply);
    return;
}

// [0x249a10..0x249b94]
- (id)cardParams:(id)cardParams anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x30, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"roomID");
    r2 = hook_or_fn_0x246b88(r1, @"roomID", anchor);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x249a70;
    r4 = hook_or_fn_0x246c80(r2, @"roomID", anchor);
    if ((r4 & 1)) goto label_0x249a7c;

label_0x249a7c: ;
    r5 = DYMsg(cardParams, @selector(objectForKeyedSubscript:), @"uid");
    r6 = DYMsg(cardParams, @selector(objectForKeyedSubscript:), @"secUID");
    r7 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"uid");
    r8 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"secUID");
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x30, &local_0x8, 5);
    if (stack_chk_guard != stack_chk_guard) goto label_0x249b90;
    return r9;

label_0x249b90: ;

label_0x249a70: ;
    return (id)DYVal();
}

// [0x249b94..0x249c5c]
- (void)fetchLive:(id)fetchLive anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0;
    DYVal v30;
    r1 = DYMsg(self, @selector(emptyResult:anchor:), fetchLive, anchor);
    if (!anchor) goto label_0x249c3c;
    r2 = hook_or_fn_0x2568a8(r1, v30, fetchLive, anchor);
    if (!r2) goto label_0x249c3c;
    r3 = DYMsg(self, @selector(cardParams:anchor:), fetchLive, anchor);
    r4 = DYMsg(self, @selector(web:params:reply:), @"card", r3, &local_0x0);
    goto label_0x249c48;
    r5 = DYMsg(self, @selector(nativeUser:anchor:result:triedWeb:), fetchLive, anchor, r1, 0);
    return;

label_0x249c3c: ;
label_0x249c48: ;
    return;
}

// [0x249c5c..0x249cd8]
- (void)readNativeUser:(id)readNativeUser anchor:(id)anchor reply:(id /* block */)reply {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(stage:start:reply:), @"正在读取消费等级…", &local_0x8, reply);
    return;
}

// [0x249cd8..0x249d90]
- (void)queryProfileLevel:(id)queryProfileLevel completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = DYMsg(self, @selector(prepare:), &local_0x28);
    if (!r1) goto label_0x249d80;
    r2 = DYMsg(queryProfileLevel, @selector(objectForKeyedSubscript:), @"uid");
    r3 = hook_or_fn_0x246c80(r2, v30, @"uid", completion);
    if (!r3) goto label_0x249d58;
    r4 = DYMsg(self, @selector(fetchLive:anchor:), queryProfileLevel, 0);
    goto label_0x249d80;

label_0x249d58: ;
    r5 = DYMsg(self, @selector(loadAnchor:completion:), queryProfileLevel, &local_0x0);
    return;

label_0x249d80: ;
    return;
}

// [0x249d90..0x249e20]
- (void)nativeUser:(id)nativeUser anchor:(id)anchor result:(id)result triedWeb:(BOOL)triedWeb {
    DYVal r1;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(readNativeUser:anchor:reply:), nativeUser, anchor, &local_0x8);
    return;
}

// [0x249e20..0x24a088]
- (void)nativeCard:(id)nativeCard anchor:(id)anchor result:(id)result {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard;
    r1 = DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveApiRequest"), @selector(new));
    r2 = DYMsg(DYCallSDK(NSClassFromString, @"HTSLiveApi"), @selector(new));
    r3 = hook_or_fn_0x246754(r1, @"path", @"/user/profile/", anchor);
    if (!r1) goto label_0x249eb0;
    r4 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x50, 1);
    goto label_0x249eb4;

label_0x249eb4: ;
    r5 = hook_or_fn_0x24683c(r2, @"urlWithRequest:", NSArray0__struct);
    r6 = hook_or_fn_0x246b88(r5, @"urlWithRequest:", NSArray0__struct);
    if (!r1) goto label_0x249ee8;
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x249f88;
    r8 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r6);
    r9 = DYMsg(r8, @selector(path));
    r10 = hook_or_fn_0x24f500(4, @"urlWithRequest:", r6);
    r11 = DYMsg(r9, @selector(isEqual:), r10);
    if ((r11 & 1)) goto label_0x249fcc;

label_0x249f88: ;
    r12 = hook_or_fn_0x24f500(3);
    r13 = hook_or_fn_0x24f500(4);
    r14 = DYMsg(r12, @selector(stringByAppendingString:), r13);

label_0x249fcc: ;
    r15 = DYMsg(self, @selector(cardParams:anchor:), nativeCard, anchor);
    r16 = DYMsg(r15, @selector(mutableCopy));
    r17 = DYMsg(r16, @selector(addEntriesFromDictionary:), @{@"packed_level": @(9007199261256542), @"request_from": @"", @"scene": @(9007199261256542)});
    r18 = DYMsg(self, @selector(getURL:params:progress:reply:), r14, r16, @"正在查询主播灯牌…", &local_0x10);
    if (stack_chk_guard != stack_chk_guard) goto label_0x24a084;
    return;

label_0x24a084: ;

label_0x249eb0: ;
label_0x249ee8: ;
    return;
}

// [0x24a088..0x24a284]
- (void)members:(id)members anchor:(id)anchor offset:(NSUInteger)offset page:(NSUInteger)page previous:(id)previous {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x50, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"uid");
    r2 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"secUID");
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInteger:), offset);
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x80, &local_0x50, 6);
    r5 = hook_or_fn_0x2568a8(&local_0x0, v30, &local_0x80, &local_0x50);
    if (!r5) goto label_0x24a1f4;
    r6 = DYMsg(self, @selector(web:params:reply:), @"members", r4, &local_0x0);
    goto label_0x24a250;

label_0x24a1f4: ;
    r7 = hook_or_fn_0x24f500(3);
    r8 = hook_or_fn_0x24f500(5);
    r9 = DYMsg(r7, @selector(stringByAppendingString:), r8);
    r10 = DYMsg(self, @selector(getURL:params:progress:reply:), r9, r4, @"正在核对主播灯牌…", &local_0x0);
    if (stack_chk_guard != v8) goto label_0x24a280;
    return;

label_0x24a280: ;

label_0x24a250: ;
    return;
}

// [0x24a284..0x24a5d8]
- (void)completeBadge:(id)completeBadge anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x28, local_0x60, local_0xa0, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    if (!anchor) goto label_0x24a5b0;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(completeBadge, @selector(clubs));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (!r3) goto label_0x24a40c;

label_0x24a2f8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x24a308;
    r4 = DYCallSDK(objc_enumerationMutation, r2);

label_0x24a308: ;
    r5 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"anchorUID");
    r6 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"uid");
    r7 = DYMsg(r5, @selector(isEqual:), r6);
    if (!r7) goto label_0x24a3ec;
    r8 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"level");
    r9 = DYMsg(r8, @selector(integerValue));
    if (r9 < 1) goto label_0x24a3f4;
    r10 = DYMsg(v8[0], @selector(mutableCopy));
    r11 = hook_or_fn_0x23efbc(anchor, @"level");
    r12 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), r11, @"anchorName");
    r13 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"avatarURL");
    r14 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), ((r13 == 0) ? DYVal(@"" ) : DYVal(r13)), @"avatarURL");
    r15 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), anchor, @"profile");
    r16 = DYMsg(r15, @selector(addObject:), r10);
    goto label_0x24a3f0;
    if ((0 + 1) < r3) goto label_0x24a2fc;
    r17 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, (v29 - 0xe0), 16);
    if (r17) goto label_0x24a2f8;
    r18 = DYMsg(@selector(iconOnlyMode), @selector(setClubs:), (0 + 1));
    r19 = DYMsg(@selector(iconOnlyMode), @selector(setAnchor:), anchor);
    r20 = DYMsg((0 + 1), @selector(count));
    if (!r20) goto label_0x24a5a8;
    r21 = DYMsg((0 + 1), @selector(firstObject));
    r22 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"clubName");
    r23 = DYMsg(r22, @selector(length));
    if (!r23) goto label_0x24a468;
    goto label_0x24a5a8;

label_0x24a468: ;
    r24 = hook_or_fn_0x2568a8();
    if (!r24) goto label_0x24a5a8;
    r25 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"uid");
    r26 = DYMsg(anchor, @selector(objectForKeyedSubscript:), @"secUID");
    r27 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xd0, &local_0xa0, 6);
    r28 = DYMsg(self, @selector(web:params:reply:), @"members", r27, &local_0x28);
    goto label_0x24a5bc;
    r29 = DYMsg(self, @selector(finishLiveResult:anchor:), @selector(iconOnlyMode), anchor);
    if (stack_chk_guard != &hook_or_fn_0x24fa1c) goto label_0x24a5d4;
    return;

label_0x24a5d4: ;

label_0x24a2fc: ;
label_0x24a3ec: ;
label_0x24a3f0: ;
label_0x24a3f4: ;
label_0x24a40c: ;
label_0x24a5a8: ;
label_0x24a5b0: ;
label_0x24a5bc: ;
    return;
}

// [0x24a5d8..0x24a6cc]
- (void)finishLiveResult:(id)finishLiveResult anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v2;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(finishLiveResult, @selector(setDate:), r1);
    if (!anchor) goto label_0x24a640;
    r3 = DYMsg(finishLiveResult, @selector(clubs));
    r4 = DYMsg(r3, @selector(count));
    goto label_0x24a648;

label_0x24a640: ;

label_0x24a648: ;
    r5 = DYMsg(finishLiveResult, @selector(setNotice:), v2);
    if (!anchor) goto label_0x24a658;

label_0x24a658: ;
    r6 = DYMsg(finishLiveResult, @selector(level));
    if (!r6) goto label_0x24a684;
    r7 = DYMsg(self, @selector(finish:error:), finishLiveResult, 0);

label_0x24a678: ;
    return;

label_0x24a684: ;
    r8 = DYMsg(finishLiveResult, @selector(clubs));
    r9 = DYMsg(r8, @selector(count));
    if (anchor) goto label_0x24a670;
    if (r9) goto label_0x24a670;
    r10 = hook_or_fn_0x246dd8(424, @"暂未取得可确认的资料，请稍后重试。");
    r11 = DYMsg(self, @selector(finish:error:), 0, r10);
    goto label_0x24a678;

label_0x24a670: ;
    return;
}

// [0x24a6cc..0x24a6d8]
- (void)loadLibraryProfile:(id)loadLibraryProfile completion:(id /* block */)completion {
    DYMsg(self, @selector(loadLibraryProfile:handle:completion:), loadLibraryProfile, 0, completion);
    return;
}

// [0x24a6d8..0x24a840]
- (void)loadLibraryProfile:(id)loadLibraryProfile handle:(id)handle completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r2 = DYMsg(loadLibraryProfile, @selector(objectForKeyedSubscript:), @"uid");
    r3 = hook_or_fn_0x246c80(r2, v30, @"uid", handle);
    if (!r3) goto label_0x24a750;
    r4 = DYMsg(loadLibraryProfile, @selector(objectForKeyedSubscript:), @"uid");
    r5 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r4, @"user_id");
    r6 = DYMsg(loadLibraryProfile, @selector(objectForKeyedSubscript:), @"secUID");
    r7 = hook_or_fn_0x246ce8(r6, v30, @"secUID", @"user_id");
    if (!r7) goto label_0x24a794;
    r8 = DYMsg(loadLibraryProfile, @selector(objectForKeyedSubscript:), @"secUID");
    r9 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r8, @"sec_user_id");
    r10 = DYMsg(r1, @selector(count));
    if (!r10) goto label_0x24a7fc;
    r11 = hook_or_fn_0x24f500(11, v30, r8, @"sec_user_id");
    r12 = DYMsg(self, @selector(get:params:reply:), r11, r1, &local_0x8);
    goto label_0x24a824;

label_0x24a7fc: ;
    r13 = hook_or_fn_0x246dd8(400, @"缺少可核对的主播标识。");
    (completion[0x10])(completion, 0, r13);
    return;

label_0x24a824: ;
    return;

label_0x24a750: ;
label_0x24a794: ;
    return;
}

// [0x24a840..0x24a910]
- (void)searchLibraryRaw:(id)searchLibraryRaw cursor:(id)cursor searchID:(id)searchID page:(NSUInteger)page completion:(id /* block */)completion {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v2;
    r1 = DYMsg(self, @selector(stopSearchForError:completion:), 0, completion);
    if ((r1 & 1)) goto label_0x24a8f8;
    r2 = hook_or_fn_0x30ddac(searchLibraryRaw, cursor, searchID, completion);
    r3 = DYMsg(self, @selector(get:params:reply:), @"/aweme/v2/search/discover/", r2, &local_0x8);
    return;

label_0x24a8f8: ;
    return;
}

// [0x24a910..0x24a9e4]
- (void)searchLibraryHandle:(id)searchLibraryHandle cursor:(id)cursor page:(NSUInteger)page completion:(id /* block */)completion {
    DYVal r1, r2;
    DYVal local_0x50, local_0x8;
    r1 = DYMsg(self, @selector(stopSearchForError:completion:), 0, completion);
    if ((r1 & 1)) goto label_0x24a9d0;
    r2 = DYMsg(self, @selector(stage:start:reply:), @"正在核对主播抖音号…", &local_0x50, &local_0x8);
    return;

label_0x24a9d0: ;
    return;
}

// [0x24a9e4..0x24ada8]
- (void)resolveLibrary:(id)resolveLibrary completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34;
    DYVal local_0x18, local_0x60, local_0x68;
    DYVal stack_chk_guard, v29;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x60), 1);
    r2 = hook_or_fn_0x236a18(r1, &local_0x68, (v29 - 0x60), 1);
    r3 = DYMsg(r2, @selector(count));
    if (!r3) goto label_0x24aac4;
    r4 = DYMsg(r2, @selector(firstObject));
    r5 = DYMsg(self, @selector(account));
    r6 = hook_or_fn_0x237f9c(r4, r5, &local_0x60, 1);
    if (!@selector(iconOnlyMode)) goto label_0x24aad0;
    (completion[0x10])(completion, r6, 0, 1);
    return;
    goto label_0x24aba8;
    (completion[0x10])(completion, 0, 0, 1);
    return;
    goto label_0x24abb0;

label_0x24aad0: ;
    r7 = DYMsg(self, @selector(account));
    r8 = DYMsg(self, @selector(accountGeneration));
    r9 = DYMsg(0, @selector(objectForKeyedSubscript:), @"uid");
    r10 = hook_or_fn_0x246c80(r9, @"uid");
    if (!r10) goto label_0x24ab54;
    goto label_0x24ab84;
    r11 = DYMsg(0, @selector(objectForKeyedSubscript:), @"secUID");
    r12 = hook_or_fn_0x246ce8(r11, @"secUID");
    if (!r12) goto label_0x24abd0;
    r13 = DYMsg(self, @selector(loadLibraryProfile:completion:), 0, &local_0x18);
    if (stack_chk_guard != &hook_or_fn_0x24e360) goto label_0x24ada4;
    return;

label_0x24abd0: ;
    r14 = DYMsg(self, @selector(backgroundWork));
    if (!r14) goto label_0x24ac0c;
    r15 = hook_or_fn_0x246dd8(409, @"未缓存的抖音号需要手动查询，自动任务不会调用搜索。");
    (completion[0x10])(completion, 0, r15);
    return;
    goto label_0x24ab94;
    r16 = DYMsg(r15, @selector(stopSearchForError:completion:), 0, completion);
    if ((r16 & 1)) goto label_0x24ab94;
    r17 = DYMsg(DYCallSDK(NSClassFromString, @"AWESearchUserManager"), @selector(new));
    r18 = DYMsg(r15, @selector(setSearch:), r17);
    r19 = DYMsg(r15, @selector(search));
    r20 = hook_or_fn_0x2467a4(r19, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:", "v", "@@B@");
    if (!r20) goto label_0x24ac60;
    goto label_0x24ac94;

label_0x24ac60: ;
    r21 = DYMsg(r15, @selector(search));
    r22 = hook_or_fn_0x2467a4(r21, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:", "v", "@@c@");
    if (!(r22 & 1)) goto label_0x24ad64;

label_0x24ac94: ;
    r23 = DYMsg(r15, @selector(search));
    r24 = hook_or_fn_0x246754(r23, @"count", 0x8016f0);
    r25 = DYMsg(r15, @selector(search));
    r26 = hook_or_fn_0x246754(r25, @"cursor", @(9007199261256542));
    r27 = DYMsg(r15, @selector(search));
    r28 = hook_or_fn_0x246754(r27, @"searchSource", @"normal_search");
    r29 = DYMsg(r15, @selector(search));
    r30 = hook_or_fn_0x246754(r29, @"initialSearchSource", @"normal_search");
    r31 = DYMsg(0, @selector(objectForKeyedSubscript:), @"handle");
    r32 = DYMsg(r15, @selector(searchLibraryHandle:cursor:page:completion:), r31, @(9007199261256542), 0, &local_0x18);
    goto label_0x24ad98;
    r33 = DYMsg(0, @selector(objectForKeyedSubscript:), @"handle");
    r34 = DYMsg(r15, @selector(searchLibraryRaw:cursor:searchID:page:completion:), r33, @(9007199261256542), 0, 0, &local_0x18);
    goto label_0x24ab94;

label_0x24ada4: ;

label_0x24aac4: ;
label_0x24ab54: ;
label_0x24ab84: ;
label_0x24ab94: ;
label_0x24aba8: ;
label_0x24abb0: ;
label_0x24ac0c: ;
label_0x24ad64: ;
label_0x24ad98: ;
    return;
}

// [0x24ada8..0x24ae00]
- (void)resolveLibraryEntry:(id)resolveLibraryEntry enabled:(id /* block */)enabled completion:(id /* block */)completion {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(prepare:enabled:), completion, enabled);
    if (!r1) goto label_0x24adf4;
    r2 = DYMsg(self, @selector(resolveLibrary:completion:), resolveLibraryEntry, &local_0x8);
    return;

label_0x24adf4: ;
    return;
}

// [0x24ae00..0x24aeb8]
- (void)readLibraryCard:(id)readLibraryCard entry:(id)entry reply:(id /* block */)reply {
    DYVal r1, r2, r3;
    DYVal local_0x8;
    DYVal v30;
    r1 = hook_or_fn_0x23efbc(entry, v30, readLibraryCard, entry);
    r2 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"正在查询 %@ 的灯牌与专属会员…");
    r3 = DYMsg(self, @selector(stage:start:reply:), r2, &local_0x8, reply);
    return;
}

// [0x24aeb8..0x24b148]
- (id)librarySnapshot:(BOOL)librarySnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(libraryResult));
    r2 = DYMsg(objc_getClass("DY778FansResult"), @selector(new));
    r3 = DYMsg(r1, @selector(person));
    r4 = DYMsg(r2, @selector(setPerson:), r3);
    r5 = DYMsg(r1, @selector(level));
    r6 = DYMsg(r2, @selector(setLevel:), r5);
    r7 = DYMsg(r1, @selector(minimum));
    r8 = DYMsg(r2, @selector(setMinimum:), r7);
    r9 = DYMsg(r1, @selector(maximum));
    r10 = DYMsg(r2, @selector(setMaximum:), r9);
    r11 = DYMsg(r2, @selector(setClubs:), NSArray0__struct);
    r12 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r13 = DYMsg(r2, @selector(setDate:), r12);
    r14 = DYMsg(r2, @selector(setSource:), @"抖音原生直播资料");
    r15 = DYMsg(self, @selector(libraryRows));
    r16 = DYMsg(r15, @selector(copy));
    r17 = DYMsg(r2, @selector(setLibraryRows:), r16);
    r18 = DYMsg(self, @selector(libraryRows));
    r19 = DYMsg(r18, @selector(count));
    r20 = DYMsg(r2, @selector(setLibraryTotal:), r19);
    r21 = DYMsg(r2, @selector(setLibraryComplete:), librarySnapshot);
    r22 = DYMsg(r2, @selector(libraryRows));
    r23 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r23) goto label_0x24b0d8;

label_0x24b010: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x24b020;
    r24 = DYCallSDK(objc_enumerationMutation, r22);

label_0x24b020: ;
    r25 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"state");
    r26 = DYMsg(r25, @selector(isEqual:), @"pending");
    if ((r26 & 1)) goto label_0x24b060;
    r27 = DYMsg(r2, @selector(libraryCompleted));
    r28 = DYMsg(r2, @selector(setLibraryCompleted:), (r27 + 1));
    r29 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"state");
    r30 = DYMsg(r29, @selector(isEqual:), @"unknown");
    if (!r30) goto label_0x24b09c;
    r31 = DYMsg(r2, @selector(libraryUnknown));
    r32 = DYMsg(r2, @selector(setLibraryUnknown:), (r31 + 1));
    r33 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"state");
    r34 = DYMsg(r33, @selector(isEqual:), @"confirmed");
    if ((0 + 1) < r23) goto label_0x24b014;
    r35 = DYMsg(r22, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r35) goto label_0x24b010;
    goto label_0x24b0dc;

label_0x24b0d8: ;
    r36 = DYMsg(r2, @selector(libraryCompleted));
    r37 = DYMsg(r2, @selector(libraryTotal));
    r38 = DYMsg(r2, @selector(libraryUnknown));
    r39 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"已查询 %lu/%lu 位主播，确认 %lu 位，暂未确认 %lu 位。未确认不代表未加入。");
    r40 = DYMsg(r2, @selector(setNotice:), r39);
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x24b144;
    return r2;

label_0x24b144: ;

label_0x24b014: ;
label_0x24b060: ;
label_0x24b09c: ;
label_0x24b0dc: ;
    return (id)DYVal();
}

// [0x24b148..0x24b1c8]
- (void)emitLibrary {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(partialResult));
    if (!r1) goto label_0x24b1c0;
    r2 = DYMsg(self, @selector(terminal));
    if (!r2) goto label_0x24b1c0;
    r3 = DYMsg(self, @selector(partialResult));
    r4 = DYMsg(self, @selector(librarySnapshot:), 0);
    (r3[0x10])(r3, r4, 0);
    return;
    return;

label_0x24b1c0: ;
    return;
}

// [0x24b1c8..0x24b3f0]
- (BOOL)stopLibraryForFailure:(id)stopLibraryForFailure {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v0, v30;
    r1 = hook_or_fn_0x30da50(stopLibraryForFailure, v30, stopLibraryForFailure);
    if (!r1) goto label_0x24b280;
    r2 = DYMsg(stopLibraryForFailure, @selector(userInfo));
    r3 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"DY778FansCachedFailure");
    r4 = DYMsg(r3, @selector(boolValue));
    if ((r4 & 1)) goto label_0x24b280;
    r5 = DYMsg(self, @selector(libraryResult));
    if (!r5) goto label_0x24b280;
    r6 = DYMsg(self, @selector(terminal));
    if (!r6) goto label_0x24b280;
    if (r1 != -0x3e7) goto label_0x24b294;
    r7 = hook_or_fn_0x246dd8(-999, @"查询已取消，可稍后重新查询。", @"DY778FansCachedFailure");
    r8 = DYMsg(self, @selector(finish:error:), 0, r7);
    goto label_0x24b3e4;

label_0x24b280: ;
    return 0;

label_0x24b294: ;

label_0x24b2c0: ;
    r9 = DYMsg(0, @selector(libraryRows));
    r10 = DYMsg(r9, @selector(count));
    if (0 >= r10) goto label_0x24b394;
    r11 = DYMsg(0, @selector(libraryRows));
    r12 = DYMsg(r11, @selector(objectAtIndexedSubscript:), 0);
    r13 = DYMsg(r12, @selector(objectForKeyedSubscript:), @"state");
    r14 = DYMsg(r13, @selector(isEqual:), @"pending");
    if (!r14) goto label_0x24b38c;
    r15 = DYMsg(0, @selector(libraryEntries));
    r16 = DYMsg(r15, @selector(objectAtIndexedSubscript:), 0);
    r17 = hook_or_fn_0x240e5c(r16, @"unknown", ((r7 == 0x1ad) ? DYVal(@"查询频率受限，本次剩余主播暂未查询。" ) : DYVal(@"登录状态失效，本次剩余主播暂未查询。")));
    r18 = DYMsg(0, @selector(libraryRows));
    r19 = DYMsg(r18, @selector(setObject:atIndexedSubscript:), r17, 0);

label_0x24b38c: ;
    goto label_0x24b2c0;

label_0x24b394: ;
    r20 = DYMsg(v0, @selector(generation));
    r21 = DYMsg(0, @selector(emitLibrary));
    r22 = DYMsg(0, @selector(terminal));
    if (!r22) goto label_0x24b3e4;
    r23 = DYMsg(0, @selector(generation));
    if (r23 != r20) goto label_0x24b3e4;
    r24 = DYMsg(0, @selector(librarySnapshot:), 1);
    r25 = DYMsg(0, @selector(finish:error:), r24, 0);
    goto label_0x24b284;

label_0x24b284: ;
label_0x24b3e4: ;
    return (BOOL)DYVal();
}

// [0x24b3f0..0x24b510]
- (void)completeLibraryEntry:(id)completeLibraryEntry index:(NSUInteger)index {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    r1 = DYMsg(self, @selector(terminal));
    if (!r1) goto label_0x24b504;
    r2 = DYMsg(self, @selector(libraryRows));
    r3 = DYMsg(r2, @selector(count));
    if (index >= r3) goto label_0x24b504;
    r4 = DYMsg(self, @selector(generation));
    r5 = DYMsg(self, @selector(libraryRows));
    r6 = DYMsg(r5, @selector(setObject:atIndexedSubscript:), completeLibraryEntry, index);
    r7 = DYMsg(self, @selector(emitLibrary));
    r8 = DYMsg(self, @selector(terminal));
    if (!r8) goto label_0x24b504;
    r9 = DYMsg(self, @selector(generation));
    if (r9 != r4) goto label_0x24b504;
    r10 = DYMsg(self, @selector(libraryEntries));
    r11 = DYMsg(r10, @selector(count));
    if ((index + 1) >= r11) goto label_0x24b4e8;
    r12 = DYCallSDK(dispatch_time, 0, 0x77359400, completeLibraryEntry, index);
    r13 = DYCallSDK(dispatch_after, r12, dispatch_main_q, &local_0x8, index);
    goto label_0x24b504;
    r14 = DYMsg(self, @selector(librarySnapshot:), 1);
    r15 = DYMsg(self, @selector(finish:error:), r14, 0);
    return;

label_0x24b4e8: ;
label_0x24b504: ;
    return;
}

// [0x24b510..0x24b7b4]
- (void)queryLibraryIndex:(NSUInteger)queryLibraryIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    DYVal local_0x18;
    DYVal v0, v2, v3;
    r1 = DYMsg(self, @selector(terminal));
    if (!r1) goto label_0x24b768;

label_0x24b54c: ;
    r2 = DYMsg(self, @selector(libraryRows));
    r3 = DYMsg(r2, @selector(count));
    if (queryLibraryIndex >= r3) goto label_0x24b5bc;
    r4 = DYMsg(self, @selector(libraryRows));
    r5 = DYMsg(r4, @selector(objectAtIndexedSubscript:), queryLibraryIndex);
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"state");
    r7 = DYMsg(r6, @selector(isEqual:), @"pending");
    if ((r7 & 1)) goto label_0x24b5c0;
    goto label_0x24b54c;

label_0x24b5c0: ;
    r8 = DYMsg(self, @selector(libraryEntries));
    r9 = DYMsg(r8, @selector(count));
    if ((queryLibraryIndex + 1) >= r9) goto label_0x24b770;
    r10 = DYMsg(self, @selector(account));
    r11 = DYMsg(self, @selector(accountGeneration));
    r12 = hook_or_fn_0x211eb8(r10, r11);
    if (!r12) goto label_0x24b78c;
    r13 = DYMsg(self, @selector(enabledCheck));
    if (!r13) goto label_0x24b78c;
    r14 = DYMsg(self, @selector(enabledCheck));
    (r14[0x10])(r14, r11);
    return;
    if (!(r14 & 1)) goto label_0x24b790;
    r15 = DYMsg(self, @selector(libraryEntries));
    r16 = DYMsg(r15, @selector(objectAtIndexedSubscript:), (queryLibraryIndex + 1));
    r17 = DYMsg(self, @selector(generation));
    r18 = DYMsg(self, @selector(progress));
    if (!r18) goto label_0x24b700;
    r19 = DYMsg(self, @selector(progress));
    r20 = DYMsg(self, @selector(libraryEntries));
    r21 = DYMsg(r20, @selector(count));
    r22 = hook_or_fn_0x23efbc(r16, r11, (queryLibraryIndex + 1));
    r23 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"正在查询 %lu/%lu · %@");
    r24 = (r19[0x10])(r19, r23, @"正在查询 %lu/%lu · %@");

label_0x24b700: ;
    r25 = DYMsg(self, @selector(terminal));
    if (!r25) goto label_0x24b764;
    r26 = DYMsg(self, @selector(generation));
    if (r26 != r17) goto label_0x24b764;
    r27 = DYMsg(self, @selector(resolveLibrary:completion:), r16, &local_0x18);

label_0x24b768: ;
    return;

label_0x24b770: ;
    r28 = DYMsg(v0, @selector(librarySnapshot:), 1);
    goto label_0x24b7a4;
    r29 = hook_or_fn_0x246dd8(-999, @"账号或设置已变化，请重新查询。", r28, 0);

label_0x24b7a4: ;
    r30 = DYMsg(v0, @selector(finish:error:), v2, v3);
    return;

label_0x24b5bc: ;
label_0x24b764: ;
label_0x24b78c: ;
label_0x24b790: ;
    return;
}

// [0x24b7b4..0x24b7c0]
- (void)queryLibraryForTarget:(id)queryLibraryForTarget entries:(id)entries completion:(id /* block */)completion {
    DYMsg(self, @selector(resumeLibraryForTarget:entries:result:completion:), queryLibraryForTarget, entries, 0, completion);
    return;
}

// [0x24b7c0..0x24bf20]
- (void)resumeLibraryForTarget:(id)resumeLibraryForTarget entries:(id)entries result:(id)result completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79;
    DYVal local_0x100, local_0x140, local_0x148, local_0x170, local_0x1f0, local_0x50, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = DYMsg(self, @selector(prepare:), &local_0x148);
    if (!r1) goto label_0x24bef8;
    if (entries) goto label_0x24b86c;
    r2 = DYMsg(self, @selector(account));
    r3 = hook_or_fn_0x237c00(r2, v30, &local_0x148, entries);

label_0x24b86c: ;
    r4 = hook_or_fn_0x236a18(r3, &local_0x140);
    if (!entries) goto label_0x24bd1c;
    if (!r4) goto label_0x24bd28;

label_0x24b898: ;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r6 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xf0), 16);
    if (!r6) goto label_0x24b940;

label_0x24b8e8: ;

label_0x24b8ec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x24b8fc;
    r7 = DYCallSDK(objc_enumerationMutation, r4);

label_0x24b8fc: ;
    r8 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"enabled");
    r9 = DYMsg(r8, @selector(boolValue));
    if (!r9) goto label_0x24b924;
    r10 = DYMsg(r5, @selector(addObject:), v8[0]);
    if ((0 + 1) < r6) goto label_0x24b8ec;
    r11 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xf0), 16);
    if (r11) goto label_0x24b8e8;
    r12 = DYMsg(r5, @selector(copy));
    r13 = DYMsg(self, @selector(setLibraryEntries:), r12);
    r14 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r15 = DYMsg(self, @selector(setLibraryRows:), r14);
    r16 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    if (!result) goto label_0x24bab8;
    r17 = DYMsg(result, @selector(person));
    r18 = hook_or_fn_0x23ea8c(r17, r17, r14, (v29 - 0xf0));
    if (!r18) goto label_0x24bab8;
    r19 = DYMsg(result, @selector(libraryRows));
    r20 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1f0, 16);
    if (!r20) goto label_0x24bab4;

label_0x24b9dc: ;

label_0x24b9e0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x24b9f0;
    r21 = DYCallSDK(objc_enumerationMutation, r19);

label_0x24b9f0: ;
    r22 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"state");
    r23 = DYMsg(r22, @selector(isEqual:), @"pending");
    if ((r23 & 1)) goto label_0x24ba98;
    r24 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"entry");
    r25 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"id");
    r26 = DYMsg(r25, @selector(length));
    if (!r26) goto label_0x24ba9c;
    r27 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"entry");
    r28 = DYMsg(r27, @selector(objectForKeyedSubscript:), @"id");
    r29 = DYMsg(r16, @selector(setObject:forKeyedSubscript:), v8[0], r28);
    if ((0 + 1) < r20) goto label_0x24b9e0;
    r30 = DYMsg(r19, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1f0, 16);
    if (r30) goto label_0x24b9dc;
    r31 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x170, 16);
    if (!r31) goto label_0x24bb88;

label_0x24bae0: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x24baf0;
    r32 = DYCallSDK(objc_enumerationMutation, r5);
    r33 = DYMsg(self, @selector(libraryRows));
    r34 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"id");
    r35 = DYMsg(r16, @selector(objectForKeyedSubscript:), r34);
    if (r35) goto label_0x24bb54;
    r36 = hook_or_fn_0x240e5c((*DYVal(v8))[0], @"pending", @"");
    r37 = DYMsg(r33, @selector(addObject:), r36);
    if (r35) goto label_0x24bb60;
    if ((0 + 1) < r31) goto label_0x24bae4;
    r38 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x170, 16);
    if (r38) goto label_0x24bae0;
    r39 = DYMsg(objc_getClass("DY778FansResult"), @selector(new));
    r40 = DYMsg(self, @selector(setLibraryResult:), r39);
    r41 = DYMsg(self, @selector(libraryResult));
    r42 = DYMsg(r41, @selector(setPerson:), r33);
    r43 = DYMsg(self, @selector(libraryResult));
    r44 = DYMsg(r43, @selector(setClubs:), NSArray0__struct);
    r45 = hook_or_fn_0x24c0f8(r33, @"pending", NSArray0__struct, &local_0x170);
    r46 = DYMsg(result, @selector(person));
    r47 = hook_or_fn_0x23ea8c(r33, r46, NSArray0__struct, &local_0x170);
    r48 = DYMsg(r45, @selector(objectForKeyedSubscript:), @"level");
    if (r38 != 1) goto label_0x24bc5c;
    r49 = DYMsg(result, @selector(level));

label_0x24bc5c: ;
    r50 = DYMsg(self, @selector(libraryResult));
    r51 = DYMsg(r50, @selector(setLevel:), r49);
    if (!r38) goto label_0x24bc80;
    r52 = DYMsg(r45, @selector(objectForKeyedSubscript:), @"minimum");
    r53 = DYMsg(self, @selector(libraryResult));
    r54 = DYMsg(r53, @selector(setMinimum:), r52);
    r55 = DYMsg(r45, @selector(objectForKeyedSubscript:), @"maximum");
    r56 = DYMsg(self, @selector(libraryResult));
    r57 = DYMsg(r56, @selector(setMaximum:), r55);
    r58 = DYMsg(self, @selector(libraryResult));
    r59 = DYMsg(r58, @selector(minimum));
    if (!r59) goto label_0x24bd34;
    goto label_0x24be14;
    if (r38) goto label_0x24b898;
    r60 = DYMsg(r16, @selector(finish:error:), 0, r47);
    goto label_0x24bef0;

label_0x24bd34: ;
    r61 = DYMsg(self, @selector(libraryResult));
    r62 = DYMsg(r61, @selector(maximum));
    if ((r62 == 0) != 1) goto label_0x24be10;
    r63 = DYMsg(self, @selector(libraryResult));
    r64 = DYMsg(r63, @selector(level));
    r65 = DYMsg(result, @selector(level));
    r66 = DYMsg(r64, @selector(isEqual:), r65);
    if (!r66) goto label_0x24be1c;
    r67 = DYMsg(result, @selector(minimum));
    r68 = DYMsg(self, @selector(libraryResult));
    r69 = DYMsg(r68, @selector(setMinimum:), r67);
    r70 = DYMsg(result, @selector(maximum));
    r71 = DYMsg(self, @selector(libraryResult));
    r72 = DYMsg(r71, @selector(setMaximum:), r70);
    goto label_0x24be14;

label_0x24be10: ;

label_0x24be1c: ;
    r73 = DYMsg(self, @selector(generation));
    r74 = hook_or_fn_0x23e2a8(r33);
    if (!r74) goto label_0x24be94;
    r75 = DYMsg(r74, @selector(objectForKeyedSubscript:), @"uid");
    r76 = hook_or_fn_0x246c80(r75, @"uid");
    if (!r76) goto label_0x24bec4;
    r77 = (DYVal(&local_0x50[0x10]))(&local_0x50, r74, 0);
    goto label_0x24bed0;

label_0x24be94: ;
    r78 = hook_or_fn_0x246dd8(400, @"请先确认查询用户。");
    (DYVal(&local_0x50[0x10]))(&local_0x50, 0, r78);
    return;
    goto label_0x24bed4;

label_0x24bec4: ;
    r79 = DYMsg(self, @selector(loadLibraryProfile:completion:), r74, &local_0x50);

label_0x24bed0: ;
    if (stack_chk_guard != v8) goto label_0x24bf1c;
    return;

label_0x24bf1c: ;

label_0x24b924: ;
label_0x24b940: ;
label_0x24ba98: ;
label_0x24ba9c: ;
label_0x24bab4: ;
label_0x24bab8: ;
label_0x24bae4: ;
label_0x24baf0: ;
label_0x24bb54: ;
label_0x24bb60: ;
label_0x24bb88: ;
label_0x24bc80: ;
label_0x24bd1c: ;
label_0x24bd28: ;
label_0x24be14: ;
label_0x24bed4: ;
label_0x24bef0: ;
label_0x24bef8: ;
    return;
}

// [0x24bf20..0x24bf24]
- (BOOL)backgroundWork {
    return self->_backgroundWork;
}

// [0x24bf24..0x24bf28]
- (void)setBackgroundWork:(BOOL)backgroundWork {
    self->_backgroundWork = backgroundWork;
    return;
}

// [0x24bf28..0x24bf2c]
- (id /* block */)progress {
    return self->_progress;
}

// [0x24bf2c..0x24bf30]
- (void)setProgress:(id /* block */)progress {
    self->_progress = progress;
    return;
}

// [0x24bf30..0x24bf34]
- (id /* block */)partialResult {
    return self->_partialResult;
}

// [0x24bf34..0x24bf38]
- (void)setPartialResult:(id /* block */)partialResult {
    self->_partialResult = partialResult;
    return;
}

// [0x24bf38..0x24bf3c]
- (id)account {
    return self->_account;
}

// [0x24bf3c..0x24bf40]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x24bf40..0x24bf44]
- (id /* block */)terminal {
    return self->_terminal;
}

// [0x24bf44..0x24bf48]
- (void)setTerminal:(id /* block */)terminal {
    self->_terminal = terminal;
    return;
}

// [0x24bf48..0x24bf4c]
- (id)task {
    return self->_task;
}

// [0x24bf4c..0x24bf68]
- (void)setTask:(id)task {
    self->_task = task;
    return;
}

// [0x24bf68..0x24bf6c]
- (id)native {
    return self->_native;
}

// [0x24bf6c..0x24bf88]
- (void)setNative:(id)native {
    self->_native = native;
    return;
}

// [0x24bf88..0x24bf8c]
- (id)search {
    return self->_search;
}

// [0x24bf8c..0x24bfa8]
- (void)setSearch:(id)search {
    self->_search = search;
    return;
}

// [0x24bfa8..0x24bfac]
- (id)searchCandidates {
    return self->_searchCandidates;
}

// [0x24bfac..0x24bfc8]
- (void)setSearchCandidates:(id)searchCandidates {
    self->_searchCandidates = searchCandidates;
    return;
}

// [0x24bfc8..0x24bfcc]
- (id)deadline {
    return self->_deadline;
}

// [0x24bfcc..0x24bfe8]
- (void)setDeadline:(id)deadline {
    self->_deadline = deadline;
    return;
}

// [0x24bfe8..0x24bfec]
- (id)redirector {
    return self->_redirector;
}

// [0x24bfec..0x24c008]
- (void)setRedirector:(id)redirector {
    self->_redirector = redirector;
    return;
}

// [0x24c008..0x24c00c]
- (id)web {
    return self->_web;
}

// [0x24c00c..0x24c028]
- (void)setWeb:(id)web {
    self->_web = web;
    return;
}

// [0x24c028..0x24c02c]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x24c02c..0x24c030]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x24c030..0x24c034]
- (NSUInteger)operation {
    return self->_operation;
}

// [0x24c034..0x24c038]
- (void)setOperation:(NSUInteger)operation {
    self->_operation = operation;
    return;
}

// [0x24c038..0x24c03c]
- (NSUInteger)accountGeneration {
    return self->_accountGeneration;
}

// [0x24c03c..0x24c040]
- (void)setAccountGeneration:(NSUInteger)accountGeneration {
    self->_accountGeneration = accountGeneration;
    return;
}

// [0x24c040..0x24c044]
- (id)libraryResult {
    return self->_libraryResult;
}

// [0x24c044..0x24c060]
- (void)setLibraryResult:(id)libraryResult {
    self->_libraryResult = libraryResult;
    return;
}

// [0x24c060..0x24c064]
- (id)libraryEntries {
    return self->_libraryEntries;
}

// [0x24c064..0x24c068]
- (void)setLibraryEntries:(id)libraryEntries {
    self->_libraryEntries = libraryEntries;
    return;
}

// [0x24c068..0x24c06c]
- (id)libraryRows {
    return self->_libraryRows;
}

// [0x24c06c..0x24c088]
- (void)setLibraryRows:(id)libraryRows {
    self->_libraryRows = libraryRows;
    return;
}

// [0x24c088..0x24c08c]
- (id /* block */)enabledCheck {
    return self->_enabledCheck;
}

// [0x24c08c..0x24c090]
- (void)setEnabledCheck:(id /* block */)enabledCheck {
    self->_enabledCheck = enabledCheck;
    return;
}


@end
