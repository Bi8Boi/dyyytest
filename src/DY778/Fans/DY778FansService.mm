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
    r2 = [(id)arg0 objectForKeyedSubscript:@"uid"];
    r3 = hook_or_fn_0x246b88(r2, v30, @"uid", arg3);
    r4 = [(id)r1 objectForKeyedSubscript:r3];
    if (!r4) goto label_0x24c164;
    goto label_0x24c1b0;

label_0x24c164: ;
    r5 = hook_or_fn_0x24cc58();
    r6 = [(id)arg0 objectForKeyedSubscript:@"secUID"];
    r7 = hook_or_fn_0x246b88(r6, @"secUID");
    r8 = [(id)r5 objectForKeyedSubscript:r7];
    r9 = [(id)r8 objectForKeyedSubscript:@"expires"];
    r10 = [(id)r9 doubleValue];
    r11 = [NSDate date];
    r12 = [(id)r11 timeIntervalSince1970];
    if (d8 <= d0) goto label_0x24c230;
    r13 = [(id)r8 objectForKeyedSubscript:@"person"];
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
    r1 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r2 = hook_or_fn_0x246c80(r1, arg1, @"uid", v30);
    if (!(r2 & 1)) goto label_0x24c434;
    r3 = [arg2[0x20] libraryResult];
    r4 = [(id)r3 setPerson:arg1];
    r5 = hook_or_fn_0x24c0f8(arg1, arg1, arg1, v30);
    r6 = [arg2[0x20] libraryResult];
    r7 = [(id)r6 level];
    if (r7) goto label_0x24c394;
    r8 = [(id)r5 objectForKeyedSubscript:@"level"];
    r9 = [arg2[0x20] libraryResult];
    r10 = [(id)r9 setLevel:r8];
    r11 = [(id)r5 objectForKeyedSubscript:@"minimum"];
    r12 = [arg2[0x20] libraryResult];
    r13 = [(id)r12 setMinimum:r11];
    r14 = [(id)r5 objectForKeyedSubscript:@"maximum"];
    r15 = [arg2[0x20] libraryResult];
    r16 = [(id)r15 setMaximum:r14];

label_0x24c394: ;
    r17 = [arg2[0x20] emitLibrary];
    r18 = [arg2[0x20] terminal];
    if (!r18) goto label_0x24c5a4;
    r19 = [arg2[0x20] generation];
    if (r19 != arg2[0x28]) goto label_0x24c5a4;
    r20 = [arg2[0x20] libraryResult];
    r21 = [(id)r20 level];
    r22 = [(id)r5 objectForKeyedSubscript:@"level"];
    r23 = [(id)r21 isEqual:r22];
    if (!r23) goto label_0x24c460;
    r24 = [(id)r5 objectForKeyedSubscript:@"rangeRead"];
    r25 = [(id)r24 boolValue];
    goto label_0x24c464;

label_0x24c434: ;
    r26 = hook_or_fn_0x246dd8(400, @"请先确认查询用户。");
    r27 = [(id)r5 finish:0 error:r26];
    if (arg2) goto label_0x24c5ac;
    goto label_0x24c5a8;

label_0x24c460: ;
    r28 = [r26[0x20] libraryResult];
    r29 = [(id)r28 level];
    if (!r29) goto label_0x24c504;
    if ((0 & 1)) goto label_0x24c504;
    r30 = [r26[0x20] libraryResult];
    r31 = [(id)r30 minimum];
    if (!r31) goto label_0x24c4f8;
    r32 = [r26[0x20] libraryResult];
    r33 = [(id)r32 maximum];
    goto label_0x24c4fc;

label_0x24c4f8: ;
    if (!0) goto label_0x24c540;
    r34 = [r26[0x20] libraryEntries];
    r35 = [(id)r34 count];
    if (!r35) goto label_0x24c584;
    r36 = [r26[0x20] queryLibraryIndex:0];
    goto label_0x24c5a4;
    r37 = [(id)r34 readNativeUser:arg1 anchor:0 reply:&local_0x8];
    goto label_0x24c5a0;
    r38 = [r26[0x20] librarySnapshot:1];
    r39 = [r26[0x20] finish:r38 error:0];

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
    r1 = [arg0[0x20] stopLibraryForFailure:arg2];
    if ((r1 & 1)) goto label_0x24c70c;
    if (!arg2) goto label_0x24c5f0;
    goto label_0x24c634;

label_0x24c5f0: ;
    r2 = [DY778FansResult fromUser:arg1 target:arg0[0x28] error:0];
    if (r2) goto label_0x24c634;
    r3 = [DY778FansResult fromProfileResponse:arg1 target:arg0[0x28] anchor:0 error:0];

label_0x24c634: ;
    r4 = [(id)r3 level];
    if (!r4) goto label_0x24c690;
    r5 = [arg0[0x20] libraryResult];
    r6 = [arg0[0x20] merge:r3 into:r5];
    r7 = [arg0[0x20] libraryResult];
    r8 = hook_or_fn_0x24c718(r7, r3, r5);
    r9 = [arg0[0x20] emitLibrary];

label_0x24c690: ;
    r10 = [arg0[0x20] terminal];
    if (!r10) goto label_0x24c708;
    r11 = [arg0[0x20] generation];
    if (r11 != arg0[0x30]) goto label_0x24c708;
    r12 = [arg0[0x20] libraryEntries];
    r13 = [(id)r12 count];
    if (!r13) goto label_0x24c6ec;
    r14 = [arg0[0x20] queryLibraryIndex:0];
    goto label_0x24c708;
    r15 = [arg0[0x20] librarySnapshot:1];
    r16 = [arg0[0x20] finish:r15 error:0];

label_0x24c70c: ;
    return arg1;

label_0x24c6ec: ;
label_0x24c708: ;
    return (DYVal)DYVal();
}

// [0x24c718..0x24c79c]
DYVal hook_or_fn_0x24c718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 person];
    r2 = [(id)arg0 level];
    r3 = [(id)arg0 minimum];
    r4 = [(id)arg0 maximum];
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
    r4 = [(id)r1 integerValue];
    if (r4 > 0x3e8) goto label_0x24cc30;
    r5 = hook_or_fn_0x246e74(r4, arg1, arg2, arg3);
    r6 = hook_or_fn_0x246c80(r5, arg1, arg2, arg3);
    if (!r6) goto label_0x24cc30;
    if (!r2) goto label_0x24c858;
    if (!r3) goto label_0x24c858;
    r7 = [(id)r3 longLongValue];
    r8 = [(id)r2 longLongValue];
    if (r7 > r8) goto label_0x24c858;

label_0x24c858: ;
    r9 = hook_or_fn_0x24c0f8(arg0);
    r10 = hook_or_fn_0x24cc58(r9);
    r11 = [(id)r10 count];
    if (r11 < 0xc1) goto label_0x24c894;
    r12 = [(id)r10 removeAllObjects];

label_0x24c894: ;
    r13 = [(id)r9 objectForKeyedSubscript:@"person"];
    r14 = [(id)r13 mutableCopy];
    if (!r14) goto label_0x24c8c4;
    goto label_0x24c8d0;
    r15 = [NSMutableDictionary new];

label_0x24c8d0: ;
    r16 = [(id)arg0 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r16) goto label_0x24c974;

label_0x24c8f8: ;
    if ((*v8) == (*v8)) goto label_0x24c908;
    r17 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x24c908: ;
    r18 = [(id)arg0 objectForKeyedSubscript:v8[0]];
    r19 = hook_or_fn_0x246b88(r18, v8[0]);
    r20 = [(id)r19 length];
    if (!r20) goto label_0x24c95c;
    r21 = [(id)arg0 objectForKeyedSubscript:v8[0]];
    r22 = [(id)r15 setObject:r21 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r16) goto label_0x24c8fc;
    r23 = [(id)arg0 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r23) goto label_0x24c8f8;
    r24 = [(id)r15 copy];
    r25 = [NSDate date];
    r26 = [(id)r25 timeIntervalSince1970];
    r27 = [NSNumber numberWithDouble:(d0 + 120)];
    r28 = [NSDictionary dictionaryWithObjects:(v29 - 0xf8) forKeys:&local_0x130 count:3];
    r29 = [(id)r28 mutableCopy];
    r30 = [(id)r9 objectForKeyedSubscript:@"level"];
    r31 = [(id)r1 isEqual:r30];
    if (!r31) goto label_0x24cab8;
    r32 = [@[@"minimum", @"maximum", @"rangeRead"] countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r32) goto label_0x24cab8;

label_0x24ca54: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x24ca64;
    r33 = DY_SDK_CALL(objc_enumerationMutation, @[@"minimum", @"maximum", @"rangeRead"]);

label_0x24ca64: ;
    r34 = [(id)r9 objectForKeyedSubscript:v8[0]];
    if (!r34) goto label_0x24caa0;
    r35 = [(id)r9 objectForKeyedSubscript:v8[0]];
    r36 = [(id)r29 setObject:r35 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r32) goto label_0x24ca58;
    r37 = [@[@"minimum", @"maximum", @"rangeRead"] countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r37) goto label_0x24ca54;

label_0x24cab8: ;
    if (!v4) goto label_0x24cad4;
    r38 = [(id)r29 setObject:kCFBooleanTrue forKeyedSubscript:@"rangeRead"];

label_0x24cad4: ;
    if (!v8) goto label_0x24cb90;
    if (!@[@"minimum", @"maximum", @"rangeRead"]) goto label_0x24cb00;
    if (!@selector(iconOnlyMode)) goto label_0x24cb1c;
    if (@[@"minimum", @"maximum", @"rangeRead"]) goto label_0x24cb38;
    goto label_0x24cb60;
    r39 = [(id)r29 objectForKeyedSubscript:@"minimum"];
    if (@selector(iconOnlyMode)) goto label_0x24caf0;
    r40 = [(id)r29 objectForKeyedSubscript:@"maximum"];
    if (!r39) goto label_0x24cb60;

label_0x24cb38: ;
    if (!r40) goto label_0x24cb60;
    r41 = [(id)r40 longLongValue];
    r42 = [(id)r39 longLongValue];
    if (r41 > r42) goto label_0x24cb60;
    r43 = [(id)r29 removeObjectForKey:@"minimum"];
    r44 = [(id)r29 removeObjectForKey:@"maximum"];

label_0x24cb60: ;
    if (!@[@"minimum", @"maximum", @"rangeRead"]) goto label_0x24cb74;
    r45 = [(id)r29 setObject:@[@"minimum", @"maximum", @"rangeRead"] forKeyedSubscript:@"minimum"];

label_0x24cb74: ;
    if (!@selector(iconOnlyMode)) goto label_0x24cb88;
    r46 = [(id)r29 setObject:@selector(iconOnlyMode) forKeyedSubscript:@"maximum"];
    r47 = [(id)r29 copy];
    r48 = [(id)r15 objectForKeyedSubscript:@"uid"];
    r49 = hook_or_fn_0x246c80(r48, @"uid", @"maximum");
    if (!r49) goto label_0x24cbd8;
    r50 = [(id)r15 objectForKeyedSubscript:@"uid"];
    r51 = [(id)r10 setObject:r47 forKeyedSubscript:r50];
    r52 = [(id)r15 objectForKeyedSubscript:@"secUID"];
    r53 = hook_or_fn_0x246ce8(r52, @"secUID", r50);
    if (!r53) goto label_0x24cc1c;
    r54 = [(id)r15 objectForKeyedSubscript:@"secUID"];
    r55 = [(id)r10 setObject:r47 forKeyedSubscript:r54];
    if ((*stack_chk_guard) != v8) goto label_0x24cc54;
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
    r3 = [(id)r1 isEqual:g_data_0x88e520];
    if (r3 == 0) goto label_0x24ccd8;
    r4 = [NSMutableDictionary new];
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
    r1 = [arg0[0x20] terminal];
    if (!r1) goto label_0x24ce80;
    r2 = [arg0[0x20] stopLibraryForFailure:arg2];
    if ((r2 & 1)) goto label_0x24ce80;
    if (!arg1) goto label_0x24ce10;
    if (arg2) goto label_0x24ce10;
    r3 = [NSDate date];
    r4 = [(id)r3 timeIntervalSince1970];
    r5 = [(id)arg1 objectForKeyedSubscript:@"cachedAt"];
    r6 = [(id)r5 doubleValue];
    if ((d8 - d0) <= 120) goto label_0x24ce68;
    r7 = [(id)r3 loadLibraryProfile:arg1 completion:&local_0x0];
    goto label_0x24ce74;

label_0x24ce10: ;
    r8 = [(id)arg2 localizedDescription];
    r9 = hook_or_fn_0x240e5c(r3, @"unknown", ((r8 == 0) ? @"未取得主播资料。" : r8));
    r10 = [&local_0x38 completeLibraryEntry:r9 index:arg0[0x30]];
    goto label_0x24ce7c;
    return (&local_0x38[0x10])(&local_0x38, arg1, 0, arg0[0x30]);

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
    r1 = [arg0[0x20] mutableCopy];
    r2 = [(id)r1 setObject:@"0" forKeyedSubscript:@"roomID"];

label_0x24cecc: ;
    r3 = [arg0[0x28] libraryResult];
    r4 = [(id)r3 person];
    r5 = [arg0[0x28] readLibraryCard:r4 entry:r1 reply:&local_0x8];
    return r1;
}

// [0x24cf48..0x24cff4]
DYVal hook_or_fn_0x24cf48(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v22;
    r1 = [arg0[0x20] stopLibraryForFailure:arg2];
    if ((r1 & 1)) goto label_0x24cfe4;
    if (!arg1) goto label_0x24cfc4;
    r2 = [(id)r1 account];
    r3 = hook_or_fn_0x2381d4(v22, r2, arg1, 0);
    r4 = [arg0[0x20] account];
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
    r1 = [arg0[0x20] stopLibraryForFailure:arg2];
    if ((r1 & 1)) goto label_0x24e008;
    if (!arg2) goto label_0x24d06c;
    r2 = [(id)arg2 localizedDescription];
    r3 = hook_or_fn_0x240e5c(arg0[0x28], @"unknown", r2, v30);
    goto label_0x24dff0;

label_0x24d06c: ;
    r4 = [arg0[0x20] libraryResult];
    r5 = [(id)r4 person];
    r6 = hook_or_fn_0x240e5c(arg0[0x28], @"unknown", @"");
    r7 = [(id)r6 mutableCopy];
    r8 = hook_or_fn_0x2466bc(arg1, @[@"status_code", @"statusCode"], @"");
    r9 = hook_or_fn_0x246c08(r8, @[@"status_code", @"statusCode"], @"");
    r10 = [(id)r9 longLongValue];
    if (!r10) goto label_0x24d128;
    r11 = [(id)r7 setObject:@"直播服务未返回有效资料。" forKeyedSubscript:@"reason"];
    goto label_0x24de7c;

label_0x24d128: ;
    r12 = hook_or_fn_0x23e174(arg1);
    r13 = hook_or_fn_0x2466bc(r12, @[@"is_cache", @"isCache"]);
    r14 = [(id)r13 boolValue];
    if (!r14) goto label_0x24d178;
    r15 = [(id)r7 setObject:@"返回的是旧缓存，暂不确认当前关系。" forKeyedSubscript:@"reason"];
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
    r25 = [arg0[0x28] objectForKeyedSubscript:@"uid"];
    r26 = hook_or_fn_0x246b88(r25, @"uid");
    r27 = hook_or_fn_0x246c80(r26, r26, @"uid");
    if (!(r27 & 1)) goto label_0x24d9d4;
    r28 = [arg0[0x28] objectForKeyedSubscript:@"roomID"];
    r29 = hook_or_fn_0x246c80(r28, r26, @"roomID");
    r30 = [NSMutableArray array];
    if ((0 & 1)) goto label_0x24d33c;
    r31 = [NSNull null];

label_0x24d33c: ;
    if ((0 & 1)) goto label_0x24d360;
    r32 = [NSNull null];

label_0x24d360: ;
    r33 = [NSArray arrayWithObjects:(v29 - 0x100) count:2];
    if ((0 & 1)) goto label_0x24d384;

label_0x24d384: ;
    if ((0 & 1)) goto label_0x24d394;

label_0x24d394: ;
    r34 = [(id)r33 countByEnumeratingWithState:&local_0x160 objects:(v29 - 0xf0) count:16];
    if (!r34) goto label_0x24d698;

label_0x24d3c8: ;

label_0x24d3d0: ;
    if ((*v8) == (*v8)) goto label_0x24d3e0;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r33);

label_0x24d3e0: ;
    r36 = [NSNull null];
    if (v8[0] == r36) goto label_0x24d67c;
    r37 = hook_or_fn_0x23e224(v8[0], @[@"fans_club", @"fansClub"], @"hasFansClub");
    r38 = [NSDictionary class];
    r39 = DY_SDK_CALL(objc_opt_isKindOfClass, r37, r38, @"hasFansClub");
    if (!(r39 & 1)) goto label_0x24d45c;
    r40 = hook_or_fn_0x2465d8(r37, @"data", @"hasFansClub");
    goto label_0x24d47c;

label_0x24d45c: ;
    r41 = hook_or_fn_0x23e224(r37, @[@"data_p"], @"hasData_p");
    if (!r41) goto label_0x24d4d8;
    r42 = [NSDictionary dictionaryWithObjects:&local_0x2e0 forKeys:&local_0x2d0 count:2];
    r43 = [(id)r30 addObject:r42];

label_0x24d4d8: ;
    r44 = hook_or_fn_0x2466bc(r37, @[@"prefer_data", @"preferData"]);
    r45 = [NSDictionary class];
    r46 = DY_SDK_CALL(objc_opt_isKindOfClass, r44, r45);
    if (!(r46 & 1)) goto label_0x24d5d4;
    r47 = [(id)r44 allValues];
    r48 = [(id)r47 countByEnumeratingWithState:&local_0x120 objects:&local_0x250 count:16];
    if (!r48) goto label_0x24d660;

label_0x24d540: ;
    if ((*v8) == (*v8)) goto label_0x24d550;
    r49 = DY_SDK_CALL(objc_enumerationMutation, r47);

label_0x24d550: ;
    r50 = [(id)r30 count];
    if (r50 hi 0x12b) goto label_0x24d5c8;
    r51 = [NSDictionary dictionaryWithObjects:&local_0x240 forKeys:&local_0x230 count:2];
    r52 = [(id)r30 addObject:r51];
    if ((0 + 1) < r48) goto label_0x24d544;
    r53 = [(id)r47 countByEnumeratingWithState:&local_0x120 objects:&local_0x250 count:16];
    if (r53) goto label_0x24d540;

label_0x24d5c8: ;
    goto label_0x24d660;

label_0x24d5d4: ;
    r54 = hook_or_fn_0x2467a4(r44, @"enumerateKeysAndObjectsUsingBlock:", "v", "@");
    if (!r54) goto label_0x24d66c;
    r55 = [NSArray arrayWithObjects:&local_0x228 count:1];
    r56 = hook_or_fn_0x24683c(r44, @"enumerateKeysAndObjectsUsingBlock:", r55, 1);
    if ((0 + 1) < &local_0xf8) goto label_0x24d3d0;
    r57 = [(id)r33 countByEnumeratingWithState:&local_0x160 objects:(v29 - 0xf0) count:16];
    if (r57) goto label_0x24d3c8;
    r58 = [(id)r30 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1a8 count:16];
    if (!r58) goto label_0x24d9e8;

label_0x24d6d4: ;

label_0x24d6d8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x24d6e8;
    r59 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x24d6e8: ;
    r60 = [v8[0] objectForKeyedSubscript:@"raw"];
    r61 = hook_or_fn_0x2466bc(r60, @[@"anchor_id", @"anchorId", @"anchorID"], @"raw");
    r62 = hook_or_fn_0x246b88(r61, @[@"anchor_id", @"anchorId", @"anchorID"], @"raw");
    r63 = hook_or_fn_0x246c80(r62, @[@"anchor_id", @"anchorId", @"anchorID"], @"raw");
    r64 = [v8[0] objectForKeyedSubscript:@"current"];
    r65 = [(id)r64 boolValue];
    if (!r63) goto label_0x24d76c;
    r66 = [(id)r62 isEqual:r26];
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
    r71 = [(id)r68 integerValue];
    if (r71 > 0x3e8) goto label_0x24d96c;

label_0x24d7e0: ;
    if (!r70) goto label_0x24d81c;
    r72 = [(id)r70 integerValue];
    if (r72 > 2) goto label_0x24d96c;
    r73 = [(id)r70 integerValue];
    if (r73) goto label_0x24d810;
    r74 = [(id)r68 integerValue];
    if (r74 <= 0) goto label_0x24d810;
    goto label_0x24d96c;
    r75 = [(id)r70 integerValue];
    if (r75 == 1) goto label_0x24d844;
    r76 = [(id)r68 integerValue];
    if (!r70) goto label_0x24d83c;
    if (r76 < 1) goto label_0x24d83c;
    r77 = [(id)r70 integerValue];
    if (r77 == 2) goto label_0x24d844;
    goto label_0x24d95c;

label_0x24d83c: ;
    if (v0 < 1) goto label_0x24d958;

label_0x24d844: ;
    r78 = [(id)r7 objectForKeyedSubscript:@"clubState"];
    r79 = [(id)r78 isEqual:@"joined"];
    if (!(r79 & 1)) goto label_0x24d8c0;
    r80 = [(id)r68 integerValue];
    r81 = [(id)r7 objectForKeyedSubscript:@"clubLevel"];
    r82 = [(id)r81 integerValue];
    if (r80 > r82) goto label_0x24d8c4;
    if (!r70) goto label_0x24d96c;
    if (!0) goto label_0x24d96c;
    r83 = [(id)r70 isEqual:0];
    if ((r83 & 1)) goto label_0x24d96c;
    goto label_0x24d96c;

label_0x24d8c4: ;
    r84 = [(id)r7 setObject:@"joined" forKeyedSubscript:@"clubState"];
    r85 = [(id)r68 integerValue];
    if (r85 < 1) goto label_0x24d8fc;
    r86 = [(id)r7 setObject:r68 forKeyedSubscript:@"clubLevel"];

label_0x24d8fc: ;
    r87 = hook_or_fn_0x2466bc(r60, @[@"club_name", @"clubName"]);
    r88 = hook_or_fn_0x246b88(r87, @[@"club_name", @"clubName"]);
    r89 = [(id)r7 setObject:r88 forKeyedSubscript:@"clubName"];
    goto label_0x24d96c;

label_0x24d958: ;
    if (!r70) goto label_0x24d96c;
    r90 = [(id)r70 integerValue];
    if (!r68) goto label_0x24d96c;
    if (r90) goto label_0x24d96c;
    r91 = [(id)r68 integerValue];
    if ((0 + 1) < r58) goto label_0x24d6d8;
    r92 = [(id)r30 countByEnumeratingWithState:&local_0xb0 objects:&local_0x1a8 count:16];
    if (r92) goto label_0x24d6d4;
    goto label_0x24d9ec;

label_0x24d9c0: ;
    r93 = [(id)r7 setObject:@"未取得对应目标用户的资料。" forKeyedSubscript:@"reason"];
    goto label_0x24de64;

label_0x24d9d4: ;
    r94 = [(id)r7 setObject:@"未确认主播标识。" forKeyedSubscript:@"reason"];
    goto label_0x24de60;

label_0x24d9e8: ;
    r95 = [(id)r7 objectForKeyedSubscript:@"clubState"];
    r96 = [(id)r95 isEqual:@"joined"];
    if (!r96) goto label_0x24da3c;
    if (!0) goto label_0x24da3c;
    r97 = [0 integerValue];
    r98 = [(id)r7 setObject:((r97 == 1) ? @"lit" : @"unlit") forKeyedSubscript:@"light"];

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
    r103 = [(id)r101 isEqual:r26];

label_0x24dabc: ;
    r104 = hook_or_fn_0x2466bc(0, @[@"is_member", @"isMember"]);
    r105 = [NSNumber class];
    r106 = DY_SDK_CALL(objc_opt_isKindOfClass, r104, r105);
    if (!(r106 & 1)) goto label_0x24db28;
    r107 = [(id)r104 doubleValue];
    if (d0 == 0.0) goto label_0x24db08;
    r108 = [(id)r104 doubleValue];
    if (d0 != 1) goto label_0x24db28;

label_0x24db08: ;
    r109 = [(id)r104 boolValue];
    r110 = [NSNumber numberWithBool:r109];
    goto label_0x24db90;
    r111 = [NSString class];
    r112 = DY_SDK_CALL(objc_opt_isKindOfClass, r104, r111, r109);
    if (!(r112 & 1)) goto label_0x24db8c;
    r113 = [(id)r104 isEqual:@"true"];
    if ((r113 & 1)) goto label_0x24db54;
    r114 = [(id)r104 isEqual:@"1"];
    if (!(r114 & 1)) goto label_0x24db60;

label_0x24db54: ;
    goto label_0x24db90;

label_0x24db60: ;
    r115 = [(id)r104 isEqual:@"false"];
    if ((r115 & 1)) goto label_0x24db80;
    r116 = [(id)r104 isEqual:@"0"];
    if (!r116) goto label_0x24db8c;

label_0x24db80: ;
    goto label_0x24db90;

label_0x24db8c: ;
    if (((0 == 0) ? 0 : r103) != 1) goto label_0x24dc34;
    r117 = [0 boolValue];
    if (!r117) goto label_0x24dc34;
    r118 = [0 boolValue];
    r119 = [(id)r7 setObject:((r118 != 0) ? @"member" : @"not_member") forKeyedSubscript:@"memberState"];
    r120 = hook_or_fn_0x2465d8(0, @"level", ((r118 != 0) ? @"member" : @"not_member"), @"memberState");
    r121 = hook_or_fn_0x246c08(r120, @"level", ((r118 != 0) ? @"member" : @"not_member"), @"memberState");
    r122 = [0 boolValue];
    if (!r122) goto label_0x24dc30;
    if (!r121) goto label_0x24dc30;
    r123 = [(id)r121 integerValue];
    if (r123 > 0x3e8) goto label_0x24dc30;
    r124 = [(id)r7 setObject:r121 forKeyedSubscript:@"memberLevel"];
    r125 = [(id)r7 objectForKeyedSubscript:@"clubState"];
    r126 = [(id)r125 isEqual:@"joined"];
    if (!(r126 & 1)) goto label_0x24dc58;
    goto label_0x24dc74;
    r127 = [(id)r7 objectForKeyedSubscript:@"memberState"];
    r128 = [(id)r127 isEqual:@"member"];
    r129 = [(id)r7 objectForKeyedSubscript:@"clubState"];
    r130 = [(id)r129 isEqual:@"not_joined"];
    if (!r130) goto label_0x24dcd8;
    r131 = [(id)r7 objectForKeyedSubscript:@"memberState"];
    r132 = [(id)r131 isEqual:@"not_member"];
    r133 = [(id)r7 setObject:((r128 != 0) ? @"confirmed" : ((r132 != 0) ? @"absent" : @"unknown")) forKeyedSubscript:@"state"];
    r134 = [NSMutableArray array];
    r135 = [(id)r7 objectForKeyedSubscript:@"clubState"];
    r136 = [(id)r135 isEqual:@"unknown"];
    if (!r136) goto label_0x24dd44;

label_0x24dd3c: ;
    r137 = [(id)v0 addObject:v2];
    goto label_0x24dda0;
    r138 = [(id)r7 objectForKeyedSubscript:@"clubState"];
    r139 = [(id)r138 isEqual:@"joined"];
    if (!(r139 & 1)) goto label_0x24dd9c;
    r140 = [(id)r7 objectForKeyedSubscript:@"light"];
    r141 = [(id)r140 isEqual:@"unknown"];
    if (!r141) goto label_0x24dda0;
    goto label_0x24dd3c;
    r142 = [(id)r7 objectForKeyedSubscript:@"memberState"];
    r143 = [(id)r142 isEqual:@"unknown"];
    if (!r143) goto label_0x24ddfc;
    if (!r103) goto label_0x24ddf8;
    r144 = [0 boolValue];
    r145 = [(id)r134 addObject:((r144 != 0) ? @"专属会员关系未返回" : @"登录状态未确认，空值不代表未加入")];

label_0x24ddfc: ;
    r146 = [(id)r134 componentsJoinedByString:@"；"];
    r147 = [(id)r7 setObject:r146 forKeyedSubscript:@"reason"];
    r148 = [(id)r7 setObject:@"抖音原生直播资料" forKeyedSubscript:@"source"];
    r149 = [(id)r7 copy];

label_0x24de64: ;
    r150 = [arg0[0x20] libraryResult];
    r151 = [(id)r150 person];
    r152 = [DY778FansResult fromProfileResponse:arg1 target:r151 anchor:arg0[0x28] error:0];
    r153 = [(id)r152 level];
    if (!r153) goto label_0x24df90;
    r154 = [arg0[0x20] libraryResult];
    r155 = [(id)r154 level];
    if (!r155) goto label_0x24df9c;
    r156 = [arg0[0x20] libraryResult];
    r157 = [(id)r156 level];
    r158 = [(id)r152 level];
    r159 = [(id)r157 isEqual:r158];
    if ((r159 & 1)) goto label_0x24dfa4;
    goto label_0x24dff0;

label_0x24df90: ;
    goto label_0x24dff0;

label_0x24dfa4: ;
    r160 = [arg0[0x20] libraryResult];
    r161 = [arg0[0x20] merge:r152 into:r160];
    r162 = [arg0[0x20] libraryResult];
    r163 = hook_or_fn_0x24c718(r162, r152, r160);
    r164 = [arg0[0x20] completeLibraryEntry:r149 index:arg0[0x30]];
    if ((*stack_chk_guard) != v8) goto label_0x24e024;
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
    r1 = [arg0[0x20] terminal];
    if (!r1) goto label_0x24e080;
    r2 = [arg0[0x20] generation];
    if (r2 != arg0[0x28]) goto label_0x24e080;
    return [arg0[0x20] queryLibraryIndex:(arg0[0x30] + 1)];

label_0x24e080: ;
    return v0;
}

// [0x24e088..0x24e358] // Refs: HTSLiveUserAPI, IESLiveProfileParamsModel, NSArray, NSNumber
DYVal hook_or_fn_0x24e088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x28, local_0x38;
    DYVal stack_chk_guard;
    r1 = [DY_SDK_CALL(NSClassFromString, @"HTSLiveUserAPI") new];
    r2 = [arg0[0x20] setNative:r1];
    r3 = [arg0[0x28] objectForKeyedSubscript:@"uid"];
    r4 = [arg0[0x30] objectForKeyedSubscript:@"uid"];
    r5 = [NSArray arrayWithObjects:&local_0x38 count:2];
    r6 = hook_or_fn_0x24683c([DY_SDK_CALL(NSClassFromString, @"IESLiveProfileParamsModel") alloc], @"initWithTargetUid:anchorID:", r5, 2);
    if (!r6) goto label_0x24e2fc;
    r7 = [arg0[0x20] native];
    r8 = hook_or_fn_0x2467a4(r7, @"fetchUserProfileWithParamsModel:completion:", "v", "@@");
    if (!(r8 & 1)) goto label_0x24e2fc;
    r9 = [arg0[0x28] objectForKeyedSubscript:@"secUID"];
    r10 = hook_or_fn_0x246754(r6, @"secTargetUid", ((r9 == 0) ? @"" : r9), "@@");
    if (!r10) goto label_0x24e314;
    r11 = [arg0[0x30] objectForKeyedSubscript:@"roomID"];
    r12 = [(id)r11 longLongValue];
    r13 = [NSNumber numberWithLongLong:r12];
    r14 = hook_or_fn_0x246754(r6, @"roomID", r13, "@@");
    if (!r14) goto label_0x24e30c;
    r15 = [arg0[0x30] objectForKeyedSubscript:@"secUID"];
    r16 = hook_or_fn_0x246754(r6, @"secAnchorID", ((r15 == 0) ? @"" : r15), "@@");
    if (!r16) goto label_0x24e308;
    r17 = hook_or_fn_0x246754(r6, @"requestFromStr", @"", "@@");
    if (!r17) goto label_0x24e308;
    r18 = hook_or_fn_0x246754(r6, @"isPreload", kCFBooleanFalse, "@@");
    if (!(r18 & 1)) goto label_0x24e318;
    r19 = [arg0[0x20] native];
    r20 = [NSArray arrayWithObjects:&local_0x28 count:2];
    r21 = hook_or_fn_0x24683c(r19, @"fetchUserProfileWithParamsModel:completion:", r20, 2);
    goto label_0x24e338;

label_0x24e2fc: ;
    goto label_0x24e320;

label_0x24e318: ;

label_0x24e320: ;
    r22 = hook_or_fn_0x246dd8(503);
    return (arg1[0x10])(arg1, 0, r22);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x24e354;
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
    return [arg0[0x20] finish:arg1 error:arg2];
}

// [0x24e360..0x24e59c]
DYVal hook_or_fn_0x24e360(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal v0;
    r1 = hook_or_fn_0x211eb8(arg0[0x20], arg0[0x40], arg2, arg3);
    if (!(r1 & 1)) goto label_0x24e448;
    if (arg2) goto label_0x24e508;
    r2 = [(id)arg1 objectForKeyedSubscript:@"uid"];
    r3 = hook_or_fn_0x246c80(r2, arg0[0x40], @"uid", arg3);
    if ((r3 & 1)) goto label_0x24e3cc;
    r4 = hook_or_fn_0x246dd8(404, @"未取得主播数字标识。", @"uid", arg3);
    if (r4) goto label_0x24e504;

label_0x24e3cc: ;
    r5 = [arg0[0x30] objectForKeyedSubscript:@"uid"];
    r6 = hook_or_fn_0x246c80(r5, @"uid");
    if ((r6 & 1)) goto label_0x24e40c;
    r7 = [arg0[0x30] objectForKeyedSubscript:@"secUID"];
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
    r12 = [arg0[0x28] finish:0 error:r11];
    goto label_0x24e588;

label_0x24e478: ;
    r13 = [r11[0x30] objectForKeyedSubscript:@"uid"];
    r14 = hook_or_fn_0x246c80(r13, @"uid");
    if ((r14 & 1)) goto label_0x24e4b4;
    r15 = [r11[0x30] objectForKeyedSubscript:@"secUID"];
    r16 = hook_or_fn_0x246ce8(r15, @"secUID");
    if (!(r16 & 1)) goto label_0x24e4c0;

label_0x24e4b8: ;
    goto label_0x24e508;

label_0x24e4c0: ;
    r17 = [r11[0x30] objectForKeyedSubscript:@"handle"];
    r18 = hook_or_fn_0x240a58(arg1, r17, @"handle");
    if ((r18 & 1)) goto label_0x24e4b8;
    r19 = hook_or_fn_0x246dd8(409, @"抖音号与返回资料不一致。", @"handle");

label_0x24e504: ;

label_0x24e508: ;
    r20 = [(id)v0 userInfo];
    r21 = [(id)r20 objectForKeyedSubscript:@"DY778FansSearchBackoff"];
    r22 = [(id)r21 boolValue];
    if ((r22 & 1)) goto label_0x24e554;
    r23 = hook_or_fn_0x2381d4(r11[0x30], r11[0x20], ((v0 == 0) ? arg1 : 0), v0);

label_0x24e554: ;
    if (!v0) goto label_0x24e564;
    goto label_0x24e578;
    r24 = hook_or_fn_0x237390(0[0x30], 0[0x20]);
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
    r1 = [arg0[0x20] search];
    r2 = [NSNumber numberWithInt:(arg0[0x38] == 0)];
    r3 = [NSArray arrayWithObjects:&local_0x28 count:4];
    r4 = hook_or_fn_0x24683c(r1, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:", r3, 4);
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x24e65c;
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
    r2 = [arg0[0x20] stopSearchForError:r1 completion:arg0[0x38]];
    if ((r2 & 1)) goto label_0x24ea00;
    if (!r1) goto label_0x24e6d0;
    r3 = hook_or_fn_0x30dd20(r1, arg2, r1, arg0[0x38]);
    if (!r3) goto label_0x24e780;
    r4 = [(id)r3 searchLibraryRaw:r1 cursor:@(9007199261256542) searchID:0 page:0 completion:arg0[0x38]];
    goto label_0x24ea00;

label_0x24e6d0: ;
    r5 = [arg0[0x20] search];
    r6 = hook_or_fn_0x2465d8(r5, @"userArray");
    r7 = [NSDictionary dictionaryWithObjects:(v29 - 0x70) forKeys:&local_0x70 count:2];
    r8 = hook_or_fn_0x30eb58(r7, arg0[0x28], &local_0x68, &local_0x70);
    if (!0) goto label_0x24e790;
    return (arg0[0x38][0x10])(arg0[0x38], 0, 0, &local_0x70);
    goto label_0x24e9fc;

label_0x24e780: ;
    return (arg0[0x38][0x10])(arg0[0x38], 0, 0);
    goto label_0x24ea00;

label_0x24e790: ;
    r9 = [(id)r8 objectForKeyedSubscript:@"profile"];
    r10 = [(id)r9 objectForKeyedSubscript:@"uid"];
    r11 = hook_or_fn_0x246c80(r10, @"uid");
    if (!r11) goto label_0x24e7dc;
    r12 = [(id)r10 loadLibraryProfile:r9 handle:v3 completion:arg0[0x38]];
    goto label_0x24e9f8;
    r13 = hook_or_fn_0x2465d8(arg1, @"data", r9);
    r14 = hook_or_fn_0x2465d8(arg1, @"cursor", r9);
    if (!r14) goto label_0x24e81c;
    goto label_0x24e874;
    r15 = hook_or_fn_0x2465d8(0, @"cursor", r9);
    if (!r15) goto label_0x24e848;
    goto label_0x24e874;

label_0x24e848: ;
    r16 = [arg0[0x20] search];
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
    r21 = [arg0[0x20] search];
    r22 = hook_or_fn_0x2465d8(r21, @"hasMore");
    if (arg0[0x40] hi 1) goto label_0x24e9d4;
    r23 = [(id)r22 boolValue];
    if (!r23) goto label_0x24e9d4;
    r24 = [(id)r18 longLongValue];
    r25 = [arg0[0x30] longLongValue];
    if (r24 <= r25) goto label_0x24e9d4;
    r26 = [arg0[0x20] generation];
    r27 = DY_SDK_CALL(dispatch_time, 0, 0x77359400);
    r28 = DY_SDK_CALL(dispatch_after, r27, dispatch_main_q, &local_0x18);
    goto label_0x24e9ec;

label_0x24e9d4: ;
    r29 = [(id)v0 searchLibraryRaw:v2 cursor:@(9007199261256542) searchID:0 page:0 completion:arg0[0x38]];
    if ((*stack_chk_guard) != v8) goto label_0x24ea18;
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
    r2 = [NSNull null];

label_0x24ea88: ;
    if (r1) goto label_0x24eaa8;
    r3 = [NSNull null];

label_0x24eaa8: ;
    r4 = [NSArray arrayWithObjects:(v29 - 0xf0) count:2];
    if (!r1) goto label_0x24ec50;
    if (!arg0) goto label_0x24ec58;

label_0x24eacc: ;
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xe0) count:16];
    if (!r5) goto label_0x24ec60;

label_0x24eb04: ;

label_0x24eb08: ;
    if ((*v8) == (*v8)) goto label_0x24eb18;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x24eb18: ;
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r7);
    if (!(r8 & 1)) goto label_0x24ec2c;
    r9 = hook_or_fn_0x2466bc(v8[0], @[@"status_code", @"statusCode", @"httpStatus"]);
    r10 = hook_or_fn_0x24f088(r9, @[@"status_code", @"statusCode", @"httpStatus"]);
    if (!r10) goto label_0x24ec28;
    if (arg1) goto label_0x24eb78;
    r11 = hook_or_fn_0x246dd8(r10, @"搜索暂未完成，请稍后重试。");

label_0x24eb78: ;
    r12 = [@[@"status_msg", @"statusMsg", @"message", @"error_msg", @"description"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x2c0 count:16];
    if (!r12) goto label_0x24ec28;

label_0x24ebc8: ;

label_0x24ebcc: ;
    if ((*v8) == (*-999)) goto label_0x24ebdc;
    r13 = DY_SDK_CALL(objc_enumerationMutation, @[@"status_msg", @"statusMsg", @"message", @"error_msg", @"description"]);

label_0x24ebdc: ;
    r14 = [v8[0] objectForKeyedSubscript:v8[0]];
    r15 = hook_or_fn_0x24f128(r14, v8[0]);
    if ((0 + 1) < r12) goto label_0x24ebcc;
    r16 = [@[@"status_msg", @"statusMsg", @"message", @"error_msg", @"description"] countByEnumeratingWithState:&local_0xe0 objects:&local_0x2c0 count:16];
    if (r16) goto label_0x24ebc8;

label_0x24ec28: ;

label_0x24ec2c: ;
    if ((0 + 1) < r5) goto label_0x24eb08;
    r17 = [(*-999) countByEnumeratingWithState:&local_0x120 objects:(v29 - 0xe0) count:16];
    if (r17) goto label_0x24eb04;
    goto label_0x24ec64;
    if (0) goto label_0x24eacc;
    goto label_0x24eacc;

label_0x24ec60: ;

label_0x24ec64: ;

label_0x24eca0: ;
    if (!arg1) goto label_0x24ef48;
    if (v11 >= 4) goto label_0x24ef48;
    r18 = [(id)arg1 code];
    r19 = [NSNumber numberWithInteger:r18];
    r20 = [(id)arg1 userInfo];
    r21 = [(id)r20 objectForKeyedSubscript:@"status_code"];
    r22 = [(id)arg1 userInfo];
    r23 = [(id)r22 objectForKeyedSubscript:@"statusCode"];
    r24 = [(id)arg1 userInfo];
    r25 = [(id)r24 objectForKeyedSubscript:@"httpStatus"];
    r26 = [NSArray arrayWithObjects:&local_0x220 count:4];
    r27 = [(id)r26 countByEnumeratingWithState:&local_0xa0 objects:&local_0x240 count:16];
    if (!r27) goto label_0x24ee2c;

label_0x24edd4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x24ede4;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r26);

label_0x24ede4: ;
    r29 = hook_or_fn_0x24f088(v8[0]);
    if ((0 + 1) < r27) goto label_0x24edd8;
    r30 = [(id)r26 countByEnumeratingWithState:&local_0xa0 objects:&local_0x240 count:16];
    if (r30) goto label_0x24edd4;
    r31 = [NSArray arrayWithObjects:&local_0x170 count:6];
    r32 = [(id)r31 countByEnumeratingWithState:&local_0x60 objects:&local_0x1a0 count:16];
    if (!r32) goto label_0x24eef8;

label_0x24ee94: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x24eea4;
    r33 = DY_SDK_CALL(objc_enumerationMutation, r31);

label_0x24eea4: ;
    r34 = [(id)arg1 userInfo];
    r35 = [(id)r34 objectForKeyedSubscript:v8[0]];
    r36 = hook_or_fn_0x24f128(r35, v8[0]);
    if ((0 + 1) < r32) goto label_0x24ee98;
    r37 = [(id)r31 countByEnumeratingWithState:&local_0x60 objects:&local_0x1a0 count:16];
    if (r37) goto label_0x24ee94;
    r38 = [(id)arg1 userInfo];
    r39 = [(id)r38 objectForKeyedSubscript:(*NSUnderlyingErrorKey)];
    r40 = [NSError class];
    r41 = DY_SDK_CALL(objc_opt_isKindOfClass, r39, r40, (*NSUnderlyingErrorKey), &local_0x1a0);
    goto label_0x24eca0;

label_0x24ef48: ;
    if (!(((((r29 == 0x1ad) == 0x191) ? r29 : (((r10 == 0x1ad) == 0x191) ? r10 : 0)) != 0) & 1)) goto label_0x24eff8;
    tmp42 = (((((r29 == 0x1ad) == 0x191) ? r29 : (((r10 == 0x1ad) == 0x191) ? r10 : 0)) != 0) ? 429 : (((r29 == 0x1ad) == 0x191) ? r29 : (((r10 == 0x1ad) == 0x191) ? r10 : 0)));
    tmp43 = (((((r29 == 0x1ad) == 0x191) ? r29 : (((r10 == 0x1ad) == 0x191) ? r10 : 0)) != 0) ? @"搜索频率受限，请等待 30 秒后重试，或使用 UID / 主页链接。" : @"搜索未获通过，请确认登录状态后重试。");
    r44 = [NSDictionary dictionaryWithObjects:&local_0x168 forKeys:&local_0x160 count:1];
    r45 = [(id)r44 mutableCopy];
    if (!(0 & 1)) goto label_0x24efbc;
    r46 = [(id)r45 setObject:kCFBooleanTrue forKeyedSubscript:@"DY778FansSearchBackoff"];

label_0x24efbc: ;
    if (!0) goto label_0x24efd0;
    r47 = [(id)r45 setObject:0 forKeyedSubscript:(*NSUnderlyingErrorKey)];

label_0x24efd0: ;
    r48 = [NSError errorWithDomain:@"DY778Fans" code:tmp42 userInfo:r45];
    goto label_0x24f008;
    if ((*stack_chk_guard) != TKKSChatBackingState) goto label_0x24f034;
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
    r1 = [super init];
    if (!r1) goto label_0x2473b0;
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [(id)r2 addObserver:r1 selector:@selector(background) name:(*UIApplicationDidEnterBackgroundNotification) object:0];
    r4 = NSNotificationCenter.defaultCenter;
    r5 = [(id)r4 addObserver:r1 selector:@selector(accountChanged) name:@"DY778.AccountScopeChanged" object:0];

label_0x2473b0: ;
    return r1;
}

// [0x2473bc..0x2474ec]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [self web];
    r4 = [(id)r3 cancel];
    r5 = [self deadline];
    r6 = [(id)r5 invalidate];
    r7 = [self redirector];
    r8 = [(id)r7 cancel];
    r9 = [self task];
    r10 = hook_or_fn_0x24683c(r9, @"cancel", NSArray0__struct);
    r11 = [self native];
    r12 = hook_or_fn_0x251cf0(r11, @"cancel", NSArray0__struct);
    r13 = [self search];
    r14 = hook_or_fn_0x2465d8(r13, @"task", NSArray0__struct);
    r15 = hook_or_fn_0x24683c(r14, @"cancel", NSArray0__struct);
    r16 = [super dealloc];
    return;
}

// [0x2474ec..0x247540]
- (void)background {
    DYVal r1, r2, r3;
    r1 = [self terminal];
    if (!r1) goto label_0x247538;
    r2 = hook_or_fn_0x246dd8(-999, @"查询已暂停，返回后可重新查询。");
    r3 = [self finish:0 error:r2];
    return;

label_0x247538: ;
    return;
}

// [0x247540..0x2475bc]
- (void)accountChanged {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self terminal];
    if (!r1) goto label_0x24758c;
    r2 = [self account];
    r3 = [self accountGeneration];
    r4 = hook_or_fn_0x211eb8(r2, r3);
    if (!(r4 & 1)) goto label_0x247594;

label_0x24758c: ;
    return;

label_0x247594: ;
    r5 = hook_or_fn_0x246dd8(-999, @"账号已变化，请重新查询。");
    r6 = [self finish:0 error:r5];
    return;
}

// [0x2475bc..0x24772c]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    r1 = [self generation];
    r2 = [self setGeneration:(r1 + 1)];
    r3 = [self operation];
    r4 = [self setOperation:(r3 + 1)];
    r5 = [self web];
    r6 = [(id)r5 cancel];
    r7 = [self setWeb:0];
    r8 = [self deadline];
    r9 = [(id)r8 invalidate];
    r10 = [self setDeadline:0];
    r11 = [self redirector];
    r12 = [(id)r11 cancel];
    r13 = [self setRedirector:0];
    r14 = [self task];
    r15 = hook_or_fn_0x24683c(r14, @"cancel", NSArray0__struct);
    r16 = [self setTask:0];
    r17 = [self search];
    r18 = hook_or_fn_0x2465d8(r17, @"task", 0);
    r19 = hook_or_fn_0x24683c(r18, @"cancel", NSArray0__struct);
    r20 = [self setSearch:0];
    r21 = [self setSearchCandidates:0];
    r22 = [self native];
    r23 = hook_or_fn_0x251cf0(r22, @"cancel", 0);
    r24 = [self setNative:0];
    r25 = [self setTerminal:0];
    r26 = [self setEnabledCheck:0];
    r27 = [self setLibraryResult:0];
    r28 = [self setLibraryEntries:0];
    [self setLibraryRows:0];
    return;
}

// [0x24772c..0x24777c]
- (void)finish:(id)finish error:(id)error {
    DYVal r1, r2;
    r1 = [self terminal];
    r2 = [self cancel];
    if (!r1) goto label_0x247768;
    (r1[0x10])(r1, finish, error, error);
    return;
    return;

label_0x247768: ;
    return;
}

// [0x24777c..0x247788]
- (BOOL)prepare:(id /* block */)prepare {
    return [self prepare:prepare enabled:__global_block_0x251f44];
}

// [0x247788..0x2478e8]
- (BOOL)prepare:(id /* block */)prepare enabled:(id /* block */)enabled {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = [self backgroundWork];
    if ((r1 & 1)) goto label_0x2477d4;
    r2 = NSNotificationCenter.defaultCenter;
    r3 = [(id)r2 postNotificationName:@"DY778FansInteractiveWork" object:self];
    r4 = [self cancel];
    r5 = [self setTerminal:prepare];
    r6 = hook_or_fn_0x246e74(prepare, prepare, self);
    r7 = [self setAccount:r6];
    r8 = [self setEnabledCheck:enabled];
    r9 = hook_or_fn_0x211e74(r8, enabled, self);
    r10 = [self setAccountGeneration:r9];
    if (!enabled) goto label_0x24788c;
    r11 = (enabled[0x10])(enabled, _cmd, r9, self);
    if (!(r11 & 1)) goto label_0x24788c;
    r12 = [self account];
    r13 = hook_or_fn_0x246c80(r12, r9, self);
    if (!(r13 & 1)) goto label_0x24789c;
    r14 = [self account];
    r15 = [self accountGeneration];
    r16 = hook_or_fn_0x211eb8(r14, r15, r9, self);
    if (!(r16 & 1)) goto label_0x2478a8;
    r17 = UIApplication.sharedApplication;
    r18 = [(id)r17 applicationState];
    if (!r18) goto label_0x2478e0;
    r19 = [self background];
    goto label_0x2478cc;

label_0x24788c: ;
    goto label_0x2478b4;

label_0x24789c: ;
    goto label_0x2478b0;

label_0x2478a8: ;

label_0x2478b0: ;

label_0x2478b4: ;
    r20 = hook_or_fn_0x246dd8();
    r21 = [self finish:0 error:r20];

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
    r1 = [self terminal];
    if (!r1) goto label_0x247ba0;
    r2 = UIApplication.sharedApplication;
    r3 = [(id)r2 applicationState];
    if (!r3) goto label_0x247950;
    r4 = [self background];
    goto label_0x247ba0;

label_0x247950: ;
    r5 = [self account];
    r6 = [self accountGeneration];
    r7 = hook_or_fn_0x211eb8(r5, r6);
    if (!r7) goto label_0x247b80;
    r8 = [self enabledCheck];
    if (!r8) goto label_0x247b80;
    r9 = [self enabledCheck];
    (r9[0x10])(r9, r6);
    return;
    if (!(r9 & 1)) goto label_0x247b84;
    r10 = [self generation];
    r11 = [self operation];
    r12 = [self setOperation:(r11 + 1)];
    r13 = [self deadline];
    r14 = [(id)r13 invalidate];
    r15 = [self setDeadline:0];
    r16 = [self progress];
    if (!r16) goto label_0x247a1c;
    r17 = [self progress];
    (r17[0x10])(r17, stage, 0);
    return;
    r18 = [self generation];
    r19 = [self operation];
    r20 = [self terminal];
    if ((r11 + 1) != r19) goto label_0x247ba0;
    if (!r20) goto label_0x247ba0;
    *(v29 - 0x70) = /* weak */ self;
    r21 = [self libraryResult];
    r22 = [NSTimer timerWithTimeInterval:0 repeats:&local_0x0 block:v4];
    r23 = [self setDeadline:r22];
    r24 = [NSRunLoop mainRunLoop];
    r25 = [self deadline];
    r26 = [(id)r24 addTimer:r25 forMode:(*NSRunLoopCommonModes)];
    r27 = (start[0x10])(start, &local_0x40, r25, (*NSRunLoopCommonModes));
    goto label_0x247ba0;
    r28 = hook_or_fn_0x246dd8(-999, @"账号或设置已变化，请重新查询。", r25, (*NSRunLoopCommonModes));
    r29 = [(id)r25 finish:0 error:r28];
    return;
    if (@"账号或设置已变化，请重新查询。" != 1) goto label_0x247c10;
    r30 = DY_SDK_CALL(objc_begin_catch, stage, @"账号或设置已变化，请重新查询。", 0, r28);
    r31 = hook_or_fn_0x246dd8(503, @"当前版本的数据服务暂不可用。", 0, r28);
    (r28[0x10])(r28, 0, r31, r28);
    return;
    r32 = DY_SDK_CALL(objc_end_catch, r30, 0, r31, r28);
    goto label_0x247b64;
    r33 = DY_SDK_CALL(objc_end_catch, r32, 0, r31, r28);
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
    r1 = [@[@"apiDomain", @"apiHost"] countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (!r1) goto label_0x247e7c;

label_0x247c8c: ;

label_0x247c94: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x247cac;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"apiDomain", @"apiHost"]);

label_0x247cac: ;
    r3 = hook_or_fn_0x24683c(DY_SDK_CALL(NSClassFromString, @"NetworkProviderDomain"), v8[0], NSArray0__struct);
    r4 = [NSURL class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, NSArray0__struct);
    if (!(r5 & 1)) goto label_0x247cec;
    r6 = [(id)r3 absoluteString];
    goto label_0x247cfc;

label_0x247cec: ;
    r7 = hook_or_fn_0x246b88(r3);
    r8 = [(id)r7 length];
    if (!r8) goto label_0x247dc0;
    r9 = [(id)r7 containsString:@"://"];
    if ((r9 & 1)) goto label_0x247d38;
    r10 = [@"https://" stringByAppendingString:r7];

label_0x247d38: ;
    r11 = [NSURLComponents componentsWithString:r10];
    r12 = [(id)r11 scheme];
    r13 = [(id)r12 lowercaseString];
    r14 = [(id)r13 isEqual:@"https"];
    if (!r14) goto label_0x247dc8;
    r15 = [(id)r11 host];
    r16 = [(id)r15 length];
    if (!r16) goto label_0x247dd0;
    r17 = [(id)r11 user];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x247dd8;
    goto label_0x247df8;

label_0x247dc0: ;
    goto label_0x247e50;

label_0x247dc8: ;
    goto label_0x247e0c;

label_0x247dd0: ;
    goto label_0x247e00;

label_0x247dd8: ;
    r19 = [(id)r11 password];
    r20 = [(id)r19 length];
    if (((r20 != 0) & 1)) goto label_0x247e4c;
    r21 = [(id)r11 setPath:@""];
    r22 = [(id)r11 setQuery:0];
    r23 = [(id)r11 setFragment:0];
    r24 = [(id)r11 string];
    if (!(r20 != 0)) goto label_0x247e94;
    if ((0 + 1) < r1) goto label_0x247c94;
    r25 = [@[@"apiDomain", @"apiHost"] countByEnumeratingWithState:&local_0x50 objects:&local_0x90 count:16];
    if (r25) goto label_0x247c8c;

label_0x247e7c: ;
    r26 = hook_or_fn_0x24f500(2);
    goto label_0x247e98;

label_0x247e94: ;

label_0x247e98: ;
    r27 = [(id)r24 stringByAppendingString:get];
    r28 = [(id)r27 getURL:r27 params:params progress:@"正在读取用户资料…" reply:@selector(iconOnlyMode)];
    if ((*stack_chk_guard) != v8) goto label_0x247ef8;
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
    r1 = [self stage:progress start:&local_0x8 reply:reply];
    return;
}

// [0x247f78..0x248240]
- (void)resolveParsed:(id)resolveParsed completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x30, local_0x68, local_0x8, local_0x98;
    DYVal stack_chk_guard, v29, v8;
    r1 = [resolveParsed objectForKeyedSubscript:@"kind"];
    r2 = [resolveParsed objectForKeyedSubscript:@"value"];
    r3 = [(id)r1 isEqual:@"url"];
    if (!r3) goto label_0x2480a4;
    r4 = [self stage:@"正在展开分享链接…" start:&local_0x98 reply:&local_0x68];

label_0x248070: ;
    if ((*stack_chk_guard) != v8) goto label_0x24823c;
    return;
    r5 = [(id)r1 isEqual:@"handle"];
    if (!r5) goto label_0x24815c;
    r6 = [self stopSearchForError:0 completion:completion];
    if ((r6 & 1)) goto label_0x248074;
    r7 = [NSMutableDictionary dictionary];
    r8 = [self setSearchCandidates:r7];
    r9 = [NSDictionary dictionaryWithObjects:(v29 - 0x60) forKeys:(v29 - 0x68) count:1];
    r10 = [self web:@"lookup" params:r9 reply:&local_0x30];
    goto label_0x248070;

label_0x24815c: ;
    r11 = [(id)r1 isEqual:@"video"];
    if (!r11) goto label_0x2481e8;
    r12 = hook_or_fn_0x24f500(12, @"video");
    r13 = [NSDictionary dictionaryWithObjects:(v29 - 0x70) forKeys:(v29 - 0x78) count:1];
    r14 = [self get:r12 params:r13 reply:&local_0x8];
    goto label_0x248070;

label_0x2481e8: ;
    r15 = [(id)r1 isEqual:@"uid"];
    r16 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:(v29 - 0x88) count:1];
    r17 = [self loadAnchor:r16 completion:completion];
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
    r1 = [self backgroundWork];
    if (!r1) goto label_0x24829c;
    r2 = hook_or_fn_0x246dd8(409, @"自动任务不会搜索抖音号，请在星牌查询中手动确认账号。", stopSearchForError, completion);
    return (completion[0x10])(completion, 0, r2, completion);
    goto label_0x2483b8;

label_0x24829c: ;
    r3 = [self account];
    r4 = [self accountGeneration];
    r5 = [DY778FansService class];
    r6 = DY_SDK_CALL(objc_sync_enter, r5);
    r7 = [(id)r3 isEqual:g_data_0x88e500];
    if ((((r4 != g_data_0x88e530) ? 0 : r7) & 1)) goto label_0x248314;
    r8 = [(id)r3 copy];
    g_data_0x88e500 = r8;

label_0x248314: ;
    r9 = [NSProcessInfo processInfo];
    r10 = [(id)r9 systemUptime];
    r11 = [stopSearchForError code];
    if (r11 != 0x1ad) goto label_0x24834c;
    g_data_0x88e538 = (d8 + 30);
    r12 = [stopSearchForError code];
    if (r12 == -0x3e7) goto label_0x248380;
    r13 = [stopSearchForError code];
    if (r13 == 0x191) goto label_0x248380;
    r14 = [stopSearchForError code];
    if (r14 == 0x193) goto label_0x248380;
    r15 = [stopSearchForError code];
    if (r15 != 0x4e23) goto label_0x2483e0;
    r16 = DY_SDK_CALL(objc_sync_exit, r5);
    if (!stopSearchForError) goto label_0x2483b4;
    return (completion[0x10])(completion, 0, stopSearchForError);
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x248464;
    return (stopSearchForError != 0);

label_0x2483e0: ;
    if (stopSearchForError[0x538] <= d8) goto label_0x24845c;
    r17 = [stopSearchForError code];
    if (r17 == 0x1ad) goto label_0x248380;
    r18 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r19 = [NSError errorWithDomain:@"DY778Fans" code:429 userInfo:r18];
    goto label_0x248388;

label_0x24845c: ;
    goto label_0x248388;

label_0x248464: ;
    goto label_0x24846c;
    r20 = DY_SDK_CALL(objc_sync_exit, r5);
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
    r1 = [NSMutableDictionary dictionary];
    r2 = [NSMutableDictionary dictionary];
    r3 = hook_or_fn_0x240c44(acceptSearch, r2, 0, &local_0x78);
    r4 = [(id)r2 allValues];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x30 objects:&local_0xa0 count:16];
    if (!r5) goto label_0x2486a0;

label_0x24853c: ;

label_0x248540: ;
    if ((*v8) == (*800)) goto label_0x248550;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x248550: ;
    r7 = [v8[0] objectForKeyedSubscript:@"person"];
    r8 = [(id)r7 objectForKeyedSubscript:@"uid"];
    r9 = [(id)r8 length];
    r10 = [(id)r7 objectForKeyedSubscript:((r9 == 0) ? @"secUID" : @"uid")];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x248678;
    r12 = [self searchCandidates];
    r13 = [(id)r12 count];
    if (r13 ls 59) goto label_0x248624;
    r14 = [self searchCandidates];
    r15 = [(id)r14 objectForKeyedSubscript:r10];
    if (r15) goto label_0x248628;
    goto label_0x248644;

label_0x248628: ;
    r16 = [self searchCandidates];
    r17 = [(id)r16 setObject:r7 forKeyedSubscript:r10];

label_0x248644: ;
    r18 = [v8[0] objectForKeyedSubscript:@"raw"];
    r19 = hook_or_fn_0x240a58(r18, handle, @"raw");
    if (!r19) goto label_0x248678;
    r20 = [(id)r1 setObject:r7 forKeyedSubscript:r10];
    if ((0 + 1) < r5) goto label_0x248540;
    r21 = [(id)r4 countByEnumeratingWithState:&local_0x30 objects:&local_0xa0 count:16];
    if (r21) goto label_0x24853c;
    r22 = [(id)r1 count];
    if (r22 != 1) goto label_0x2486e4;
    r23 = [(id)r1 allValues];
    r24 = [(id)r23 firstObject];
    r25 = [self loadAnchor:r24 completion:completion];
    goto label_0x24877c;
    r26 = [(id)r1 count];
    if (r26 < 2) goto label_0x248790;
    r27 = [(id)r1 allValues];
    r28 = [NSDictionary dictionaryWithObjects:&local_0x90 forKeys:&local_0x80 count:2];
    r29 = [NSError errorWithDomain:@"DY778Fans" code:300 userInfo:r28];
    return (completion[0x10])(completion, 0, r29, 300);

label_0x24877c: ;
    goto label_0x248798;

label_0x248790: ;
    if ((*stack_chk_guard) != v8) goto label_0x2487c8;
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
    r1 = [self searchCandidates];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x2488c4;
    r3 = [self searchCandidates];
    r4 = [(id)r3 allValues];
    r5 = [(id)r4 sortedArrayUsingComparator:__global_block_0x251540];
    r6 = [NSDictionary dictionaryWithObjects:&local_0x18 forKeys:&local_0x8 count:2];
    r7 = [NSError errorWithDomain:@"DY778Fans" code:300 userInfo:r6];
    (finishSearch[0x10])(finishSearch, 0, r7, 300);
    return;
    goto label_0x2488f0;

label_0x2488c4: ;
    if (error) goto label_0x2488e8;
    r8 = hook_or_fn_0x246dd8(404, @"未匹配到该抖音号，请核对后重试；数字 UID 请使用 UID 模式。");
    (finishSearch[0x10])(finishSearch, 0, r8);
    return;
    if (!error) goto label_0x2488bc;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x248908;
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
    r1 = [self stopSearchForError:0 completion:completion];
    if ((r1 & 1)) goto label_0x2489cc;
    r2 = [self stage:@"正在匹配抖音号…" start:&local_0x50 reply:&local_0x8];
    return;

label_0x2489cc: ;
    return;
}

// [0x2489e0..0x248c64]
- (void)searchWeb:(id)searchWeb route:(NSUInteger)route cursor:(id)cursor page:(NSUInteger)page completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x10, local_0x60, local_0xd8;
    DYVal stack_chk_guard;
    r1 = [self stopSearchForError:0 completion:completion];
    if ((r1 & 1)) goto label_0x248c44;
    if (route < 2) goto label_0x248a38;
    r2 = [self finishSearch:completion error:0];
    goto label_0x248c44;

label_0x248a38: ;
    r3 = [NSUUID UUID];
    r4 = [(id)r3 UUIDString];
    r5 = [(id)r4 stringByReplacingOccurrencesOfString:@"-" withString:@""];
    r6 = [cursor stringValue];
    r7 = [NSDictionary dictionaryWithObjects:&local_0xd8 forKeys:&local_0x60 count:15];
    r8 = [self web:((route == 0) ? @"search" : @"discover") params:r7 reply:&local_0x10];
    if ((*stack_chk_guard) != &hook_or_fn_0x250f94) goto label_0x248c60;
    return;

label_0x248c60: ;

label_0x248c44: ;
    return;
}

// [0x248c64..0x248cf8]
- (void)resolveInput:(id)resolveInput mode:(NSInteger)mode completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x28;
    r1 = [self prepare:completion];
    if (!r1) goto label_0x248cec;
    r2 = hook_or_fn_0x240114(resolveInput, mode, &local_0x28, mode);
    if (!r2) goto label_0x248ce0;
    r3 = [self resolveParsed:r2 completion:&local_0x0];
    goto label_0x248ce4;
    r4 = [self finish:0 error:0];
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
    r1 = [self prepare:completion enabled:enabled];
    if (!r1) goto label_0x248d80;
    r2 = hook_or_fn_0x240114(resolveProfileInput, 0, &local_0x28, enabled);
    if (!r2) goto label_0x248d74;
    r3 = [self resolveParsed:r2 completion:&local_0x0];
    goto label_0x248d78;
    r4 = [self finish:0 error:0];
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
    r1 = [self prepare:&local_0x68];
    if (!r1) goto label_0x248f68;
    if (!target) goto label_0x248e6c;
    r2 = [target objectForKeyedSubscript:@"uid"];
    r3 = hook_or_fn_0x246c80(r2, v30, @"uid", mode);
    if (!r3) goto label_0x248e70;
    r4 = [self loadAnchor:target completion:&local_0x38];
    goto label_0x248f60;

label_0x248e6c: ;
    goto label_0x248ee8;

label_0x248e70: ;
    r5 = [target objectForKeyedSubscript:@"secUID"];
    r6 = hook_or_fn_0x246ce8(r5, @"secUID");
    if (!r6) goto label_0x248ee8;
    r7 = [target objectForKeyedSubscript:@"secUID"];
    r8 = [NSDictionary dictionaryWithObjects:(v29 - 0x80) forKeys:&local_0x90 count:2];
    goto label_0x248f10;

label_0x248ee8: ;
    r9 = hook_or_fn_0x240114(queryInput, r8, &local_0x30);
    if (!target) goto label_0x248f14;

label_0x248f14: ;
    if (!r9) goto label_0x248f4c;
    r10 = [self resolveParsed:r9 completion:&local_0x0];
    goto label_0x248f58;
    r11 = [self finish:0 error:0];
    if ((*stack_chk_guard) != &hook_or_fn_0x250ed4) goto label_0x248f88;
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
    r1 = [self prepare:completion];
    if (!r1) goto label_0x248fdc;
    r2 = [self loadAnchor:refreshPerson force:1 completion:&local_0x8];
    return;

label_0x248fdc: ;
    return;
}

// [0x248fe8..0x248ff4]
- (void)loadAnchor:(id)loadAnchor completion:(id /* block */)completion {
    [self loadAnchor:loadAnchor force:0 completion:completion];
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
    r2 = [loadAnchor objectForKeyedSubscript:@"uid"];
    r3 = hook_or_fn_0x246b88(r2, v30, @"uid", force);
    r4 = [(id)r1 objectForKeyedSubscript:r3];
    if (!r4) goto label_0x24907c;
    goto label_0x2490cc;

label_0x24907c: ;
    r5 = hook_or_fn_0x250a08();
    r6 = [loadAnchor objectForKeyedSubscript:@"secUID"];
    r7 = hook_or_fn_0x246b88(r6, @"secUID");
    r8 = [(id)r5 objectForKeyedSubscript:r7];
    if (!r8) goto label_0x249154;
    r9 = [NSDate date];
    r10 = [(id)r9 timeIntervalSince1970];
    r11 = [(id)r8 objectForKeyedSubscript:@"time"];
    r12 = [(id)r11 doubleValue];
    if ((d8 - d0) <= 120) goto label_0x24915c;
    r13 = [(id)r8 objectForKeyedSubscript:@"person"];
    r14 = hook_or_fn_0x23ea8c(loadAnchor, r13, @"person");
    if (!r14) goto label_0x249164;
    r15 = [(id)r8 objectForKeyedSubscript:@"person"];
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
    r16 = [NSMutableDictionary dictionary];
    r17 = [loadAnchor objectForKeyedSubscript:@"uid"];
    r18 = hook_or_fn_0x246c80(r17, 0, @"uid");
    if (!r18) goto label_0x2491e4;
    r19 = [loadAnchor objectForKeyedSubscript:@"uid"];
    r20 = [(id)r16 setObject:r19 forKeyedSubscript:@"user_id"];
    r21 = [loadAnchor objectForKeyedSubscript:@"secUID"];
    r22 = hook_or_fn_0x246ce8(r21, 0, @"secUID", @"user_id");
    if (!r22) goto label_0x249224;
    r23 = [loadAnchor objectForKeyedSubscript:@"secUID"];
    r24 = [(id)r16 setObject:r23 forKeyedSubscript:@"sec_user_id"];
    r25 = [(id)r16 count];
    if (!r25) goto label_0x2492dc;
    r26 = hook_or_fn_0x24f500(11, 0, r23, @"sec_user_id");
    r27 = [self get:r26 params:r16 reply:&local_0x10];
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
    r1 = [DY778FansResult new];
    r2 = [(id)r1 setPerson:emptyResult];
    r3 = [(id)r1 setAnchor:anchor];
    r4 = [(id)r1 setClubs:NSArray0__struct];
    r5 = [NSDate date];
    r6 = [(id)r1 setDate:r5];
    return r1;
}

// [0x24938c..0x2494d0]
- (BOOL)hasBadge:(id)hasBadge anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    if (!anchor) goto label_0x249484;
    r1 = [hasBadge clubs];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r2) goto label_0x249478;

label_0x2493e0: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2493f0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] objectForKeyedSubscript:@"anchorUID"];
    r5 = [anchor objectForKeyedSubscript:@"uid"];
    r6 = [(id)r4 isEqual:r5];
    if (!r6) goto label_0x24945c;
    r7 = [(*v8)[0] objectForKeyedSubscript:@"level"];
    r8 = [(id)r7 integerValue];
    if (r8 > 0) goto label_0x2494a4;
    goto label_0x249464;
    if ((0 + 1) < r2) goto label_0x2493e4;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r9) goto label_0x2493e0;
    goto label_0x2494ac;

label_0x249484: ;
    r10 = [@"anchorUID" clubs];
    r11 = [(id)r10 count];
    goto label_0x2494b0;

label_0x2494ac: ;
    if ((*stack_chk_guard) != v8) goto label_0x2494cc;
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
    r1 = [hasStrongBadge clubs];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r2) goto label_0x2495bc;

label_0x249524: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x249534;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = [(*v8)[0] objectForKeyedSubscript:@"anchorUID"];
    r5 = [anchor objectForKeyedSubscript:@"uid"];
    r6 = [(id)r4 isEqual:r5];
    if (!r6) goto label_0x2495a0;
    r7 = [(*v8)[0] objectForKeyedSubscript:@"level"];
    r8 = [(id)r7 integerValue];
    if (r8 > 1) goto label_0x2495d8;
    goto label_0x2495a8;
    if ((0 + 1) < r2) goto label_0x249528;
    r9 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r9) goto label_0x249524;
    goto label_0x2495e0;
    r10 = [0 hasBadge:@"anchorUID" anchor:0];
    goto label_0x2495e4;

label_0x2495e0: ;
    if ((*stack_chk_guard) != v8) goto label_0x249600;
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
    r1 = [into person];
    r2 = [merge person];
    r3 = hook_or_fn_0x23ea8c(r1, r2, merge, into);
    if (!r3) goto label_0x249950;
    r4 = [into mergeGradeFromResult:merge];
    r5 = [into person];
    r6 = [(id)r5 mutableCopy];
    r7 = [merge person];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r8) goto label_0x249760;

label_0x2496b8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2496c8;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x2496c8: ;
    r10 = [merge person];
    r11 = [(id)r10 objectForKeyedSubscript:v8[0]];
    r12 = hook_or_fn_0x246b88(r11, v8[0]);
    r13 = [(id)r12 length];
    if (!r13) goto label_0x249748;
    r14 = [merge person];
    r15 = [(id)r14 objectForKeyedSubscript:v8[0]];
    r16 = [(id)r6 setObject:r15 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r8) goto label_0x2496bc;
    r17 = [(id)r7 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r17) goto label_0x2496b8;
    r18 = [into setPerson:r6];
    r19 = [NSMutableDictionary dictionary];
    r20 = [into clubs];
    r21 = [merge clubs];
    r22 = [(id)r20 arrayByAddingObjectsFromArray:((r21 == 0) ? NSArray0__struct : r21)];
    r23 = [(id)r22 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r23) goto label_0x249920;

label_0x2497ec: ;

label_0x2497f0: ;
    if ((*v8) == (*NSArray0__struct)) goto label_0x249800;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r22);

label_0x249800: ;
    r25 = [v8[0] objectForKeyedSubscript:@"anchorUID"];
    r26 = [(id)r25 length];
    if (!r26) goto label_0x249838;
    r27 = [v8[0] objectForKeyedSubscript:@"anchorUID"];
    goto label_0x249870;

label_0x249838: ;
    r28 = [v8[0] objectForKeyedSubscript:@"clubName"];
    r29 = [@"name:" stringByAppendingString:r28];
    r30 = [(id)r19 objectForKeyedSubscript:r29];
    if (!r30) goto label_0x2498f0;
    r31 = [v8[0] objectForKeyedSubscript:@"level"];
    r32 = [(id)r31 integerValue];
    r33 = [(id)r30 objectForKeyedSubscript:@"level"];
    r34 = [(id)r33 integerValue];
    if (r32 < r34) goto label_0x2498f8;
    r35 = [(id)r19 setObject:v8[0] forKeyedSubscript:r29];
    if ((0 + 1) < r23) goto label_0x2497f0;
    r36 = [(id)r22 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r36) goto label_0x2497ec;
    r37 = [(id)r19 allValues];
    r38 = [into setClubs:r37];
    if ((*stack_chk_guard) != r23) goto label_0x24996c;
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
    r1 = [@[@"lookup", @"profile", @"search", @"discover"] containsObject:web];
    r2 = [self stage:((r1 != 0) ? @"正在查找账号资料…" : @"正在查询灯牌资料…") start:&local_0x8 reply:reply];
    return;
}

// [0x249a10..0x249b94]
- (id)cardParams:(id)cardParams anchor:(id)anchor {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x30, local_0x8;
    DYVal stack_chk_guard;
    r1 = [anchor objectForKeyedSubscript:@"roomID"];
    r2 = hook_or_fn_0x246b88(r1, @"roomID", anchor);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x249a70;
    r4 = hook_or_fn_0x246c80(r2, @"roomID", anchor);
    if ((r4 & 1)) goto label_0x249a7c;

label_0x249a7c: ;
    r5 = [cardParams objectForKeyedSubscript:@"uid"];
    r6 = [cardParams objectForKeyedSubscript:@"secUID"];
    r7 = [anchor objectForKeyedSubscript:@"uid"];
    r8 = [anchor objectForKeyedSubscript:@"secUID"];
    r9 = [NSDictionary dictionaryWithObjects:&local_0x30 forKeys:&local_0x8 count:5];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x249b90;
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
    r1 = [self emptyResult:fetchLive anchor:anchor];
    if (!anchor) goto label_0x249c3c;
    r2 = hook_or_fn_0x2568a8(r1, v30, fetchLive, anchor);
    if (!r2) goto label_0x249c3c;
    r3 = [self cardParams:fetchLive anchor:anchor];
    r4 = [self web:@"card" params:r3 reply:&local_0x0];
    goto label_0x249c48;
    r5 = [self nativeUser:fetchLive anchor:anchor result:r1 triedWeb:0];
    return;

label_0x249c3c: ;
label_0x249c48: ;
    return;
}

// [0x249c5c..0x249cd8]
- (void)readNativeUser:(id)readNativeUser anchor:(id)anchor reply:(id /* block */)reply {
    DYVal r1;
    DYVal local_0x8;
    r1 = [self stage:@"正在读取消费等级…" start:&local_0x8 reply:reply];
    return;
}

// [0x249cd8..0x249d90]
- (void)queryProfileLevel:(id)queryProfileLevel completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = [self prepare:&local_0x28];
    if (!r1) goto label_0x249d80;
    r2 = [queryProfileLevel objectForKeyedSubscript:@"uid"];
    r3 = hook_or_fn_0x246c80(r2, v30, @"uid", completion);
    if (!r3) goto label_0x249d58;
    r4 = [self fetchLive:queryProfileLevel anchor:0];
    goto label_0x249d80;

label_0x249d58: ;
    r5 = [self loadAnchor:queryProfileLevel completion:&local_0x0];
    return;

label_0x249d80: ;
    return;
}

// [0x249d90..0x249e20]
- (void)nativeUser:(id)nativeUser anchor:(id)anchor result:(id)result triedWeb:(BOOL)triedWeb {
    DYVal r1;
    DYVal local_0x8;
    r1 = [self readNativeUser:nativeUser anchor:anchor reply:&local_0x8];
    return;
}

// [0x249e20..0x24a088]
- (void)nativeCard:(id)nativeCard anchor:(id)anchor result:(id)result {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard;
    r1 = [DY_SDK_CALL(NSClassFromString, @"HTSLiveApiRequest") new];
    r2 = [DY_SDK_CALL(NSClassFromString, @"HTSLiveApi") new];
    r3 = hook_or_fn_0x246754(r1, @"path", @"/user/profile/", anchor);
    if (!r1) goto label_0x249eb0;
    r4 = [NSArray arrayWithObjects:&local_0x50 count:1];
    goto label_0x249eb4;

label_0x249eb4: ;
    r5 = hook_or_fn_0x24683c(r2, @"urlWithRequest:", NSArray0__struct);
    r6 = hook_or_fn_0x246b88(r5, @"urlWithRequest:", NSArray0__struct);
    if (!r1) goto label_0x249ee8;
    r7 = [(id)r6 length];
    if (!r7) goto label_0x249f88;
    r8 = [NSURL URLWithString:r6];
    r9 = [(id)r8 path];
    r10 = hook_or_fn_0x24f500(4, @"urlWithRequest:", r6);
    r11 = [(id)r9 isEqual:r10];
    if ((r11 & 1)) goto label_0x249fcc;

label_0x249f88: ;
    r12 = hook_or_fn_0x24f500(3);
    r13 = hook_or_fn_0x24f500(4);
    r14 = [(id)r12 stringByAppendingString:r13];

label_0x249fcc: ;
    r15 = [self cardParams:nativeCard anchor:anchor];
    r16 = [(id)r15 mutableCopy];
    r17 = [(id)r16 addEntriesFromDictionary:@{@"packed_level": @(9007199261256542), @"request_from": @"", @"scene": @(9007199261256542)}];
    r18 = [self getURL:r14 params:r16 progress:@"正在查询主播灯牌…" reply:&local_0x10];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x24a084;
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
    r1 = [anchor objectForKeyedSubscript:@"uid"];
    r2 = [anchor objectForKeyedSubscript:@"secUID"];
    r3 = [NSNumber numberWithUnsignedInteger:offset];
    r4 = [NSDictionary dictionaryWithObjects:&local_0x80 forKeys:&local_0x50 count:6];
    r5 = hook_or_fn_0x2568a8(&local_0x0, v30, &local_0x80, &local_0x50);
    if (!r5) goto label_0x24a1f4;
    r6 = [self web:@"members" params:r4 reply:&local_0x0];
    goto label_0x24a250;

label_0x24a1f4: ;
    r7 = hook_or_fn_0x24f500(3);
    r8 = hook_or_fn_0x24f500(5);
    r9 = [(id)r7 stringByAppendingString:r8];
    r10 = [self getURL:r9 params:r4 progress:@"正在核对主播灯牌…" reply:&local_0x0];
    if ((*stack_chk_guard) != v8) goto label_0x24a280;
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
    r1 = [NSMutableArray array];
    r2 = [completeBadge clubs];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x24a40c;

label_0x24a2f8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x24a308;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x24a308: ;
    r5 = [v8[0] objectForKeyedSubscript:@"anchorUID"];
    r6 = [anchor objectForKeyedSubscript:@"uid"];
    r7 = [(id)r5 isEqual:r6];
    if (!r7) goto label_0x24a3ec;
    r8 = [v8[0] objectForKeyedSubscript:@"level"];
    r9 = [(id)r8 integerValue];
    if (r9 < 1) goto label_0x24a3f4;
    r10 = [v8[0] mutableCopy];
    r11 = hook_or_fn_0x23efbc(anchor, @"level");
    r12 = [(id)r10 setObject:r11 forKeyedSubscript:@"anchorName"];
    r13 = [anchor objectForKeyedSubscript:@"avatarURL"];
    r14 = [(id)r10 setObject:((r13 == 0) ? @"" : r13) forKeyedSubscript:@"avatarURL"];
    r15 = [(id)r10 setObject:anchor forKeyedSubscript:@"profile"];
    r16 = [(id)r15 addObject:r10];
    goto label_0x24a3f0;
    if ((0 + 1) < r3) goto label_0x24a2fc;
    r17 = [(id)r2 countByEnumeratingWithState:&local_0x60 objects:(v29 - 0xe0) count:16];
    if (r17) goto label_0x24a2f8;
    r18 = [@selector(iconOnlyMode) setClubs:(0 + 1)];
    r19 = [@selector(iconOnlyMode) setAnchor:anchor];
    r20 = [(0 + 1) count];
    if (!r20) goto label_0x24a5a8;
    r21 = [(0 + 1) firstObject];
    r22 = [(id)r21 objectForKeyedSubscript:@"clubName"];
    r23 = [(id)r22 length];
    if (!r23) goto label_0x24a468;
    goto label_0x24a5a8;

label_0x24a468: ;
    r24 = hook_or_fn_0x2568a8();
    if (!r24) goto label_0x24a5a8;
    r25 = [anchor objectForKeyedSubscript:@"uid"];
    r26 = [anchor objectForKeyedSubscript:@"secUID"];
    r27 = [NSDictionary dictionaryWithObjects:&local_0xd0 forKeys:&local_0xa0 count:6];
    r28 = [self web:@"members" params:r27 reply:&local_0x28];
    goto label_0x24a5bc;
    r29 = [self finishLiveResult:@selector(iconOnlyMode) anchor:anchor];
    if ((*stack_chk_guard) != &hook_or_fn_0x24fa1c) goto label_0x24a5d4;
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
    r1 = [NSDate date];
    r2 = [finishLiveResult setDate:r1];
    if (!anchor) goto label_0x24a640;
    r3 = [finishLiveResult clubs];
    r4 = [(id)r3 count];
    goto label_0x24a648;

label_0x24a640: ;

label_0x24a648: ;
    r5 = [finishLiveResult setNotice:v2];
    if (!anchor) goto label_0x24a658;

label_0x24a658: ;
    r6 = [finishLiveResult level];
    if (!r6) goto label_0x24a684;
    r7 = [self finish:finishLiveResult error:0];

label_0x24a678: ;
    return;

label_0x24a684: ;
    r8 = [finishLiveResult clubs];
    r9 = [(id)r8 count];
    if (anchor) goto label_0x24a670;
    if (r9) goto label_0x24a670;
    r10 = hook_or_fn_0x246dd8(424, @"暂未取得可确认的资料，请稍后重试。");
    r11 = [self finish:0 error:r10];
    goto label_0x24a678;

label_0x24a670: ;
    return;
}

// [0x24a6cc..0x24a6d8]
- (void)loadLibraryProfile:(id)loadLibraryProfile completion:(id /* block */)completion {
    [self loadLibraryProfile:loadLibraryProfile handle:0 completion:completion];
    return;
}

// [0x24a6d8..0x24a840]
- (void)loadLibraryProfile:(id)loadLibraryProfile handle:(id)handle completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x8;
    DYVal v30;
    r1 = [NSMutableDictionary dictionary];
    r2 = [loadLibraryProfile objectForKeyedSubscript:@"uid"];
    r3 = hook_or_fn_0x246c80(r2, v30, @"uid", handle);
    if (!r3) goto label_0x24a750;
    r4 = [loadLibraryProfile objectForKeyedSubscript:@"uid"];
    r5 = [(id)r1 setObject:r4 forKeyedSubscript:@"user_id"];
    r6 = [loadLibraryProfile objectForKeyedSubscript:@"secUID"];
    r7 = hook_or_fn_0x246ce8(r6, v30, @"secUID", @"user_id");
    if (!r7) goto label_0x24a794;
    r8 = [loadLibraryProfile objectForKeyedSubscript:@"secUID"];
    r9 = [(id)r1 setObject:r8 forKeyedSubscript:@"sec_user_id"];
    r10 = [(id)r1 count];
    if (!r10) goto label_0x24a7fc;
    r11 = hook_or_fn_0x24f500(11, v30, r8, @"sec_user_id");
    r12 = [self get:r11 params:r1 reply:&local_0x8];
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
    r1 = [self stopSearchForError:0 completion:completion];
    if ((r1 & 1)) goto label_0x24a8f8;
    r2 = hook_or_fn_0x30ddac(searchLibraryRaw, cursor, searchID, completion);
    r3 = [self get:@"/aweme/v2/search/discover/" params:r2 reply:&local_0x8];
    return;

label_0x24a8f8: ;
    return;
}

// [0x24a910..0x24a9e4]
- (void)searchLibraryHandle:(id)searchLibraryHandle cursor:(id)cursor page:(NSUInteger)page completion:(id /* block */)completion {
    DYVal r1, r2;
    DYVal local_0x50, local_0x8;
    r1 = [self stopSearchForError:0 completion:completion];
    if ((r1 & 1)) goto label_0x24a9d0;
    r2 = [self stage:@"正在核对主播抖音号…" start:&local_0x50 reply:&local_0x8];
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
    r1 = [NSArray arrayWithObjects:(v29 - 0x60) count:1];
    r2 = hook_or_fn_0x236a18(r1, &local_0x68, (v29 - 0x60), 1);
    r3 = [(id)r2 count];
    if (!r3) goto label_0x24aac4;
    r4 = [(id)r2 firstObject];
    r5 = [self account];
    r6 = hook_or_fn_0x237f9c(r4, r5, &local_0x60, 1);
    if (!@selector(iconOnlyMode)) goto label_0x24aad0;
    (completion[0x10])(completion, r6, 0, 1);
    return;
    goto label_0x24aba8;
    (completion[0x10])(completion, 0, 0, 1);
    return;
    goto label_0x24abb0;

label_0x24aad0: ;
    r7 = [self account];
    r8 = [self accountGeneration];
    r9 = [0 objectForKeyedSubscript:@"uid"];
    r10 = hook_or_fn_0x246c80(r9, @"uid");
    if (!r10) goto label_0x24ab54;
    goto label_0x24ab84;
    r11 = [0 objectForKeyedSubscript:@"secUID"];
    r12 = hook_or_fn_0x246ce8(r11, @"secUID");
    if (!r12) goto label_0x24abd0;
    r13 = [self loadLibraryProfile:0 completion:&local_0x18];
    if ((*stack_chk_guard) != &hook_or_fn_0x24e360) goto label_0x24ada4;
    return;

label_0x24abd0: ;
    r14 = [self backgroundWork];
    if (!r14) goto label_0x24ac0c;
    r15 = hook_or_fn_0x246dd8(409, @"未缓存的抖音号需要手动查询，自动任务不会调用搜索。");
    (completion[0x10])(completion, 0, r15);
    return;
    goto label_0x24ab94;
    r16 = [(id)r15 stopSearchForError:0 completion:completion];
    if ((r16 & 1)) goto label_0x24ab94;
    r17 = [DY_SDK_CALL(NSClassFromString, @"AWESearchUserManager") new];
    r18 = [(id)r15 setSearch:r17];
    r19 = [(id)r15 search];
    r20 = hook_or_fn_0x2467a4(r19, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:", "v", "@@B@");
    if (!r20) goto label_0x24ac60;
    goto label_0x24ac94;

label_0x24ac60: ;
    r21 = [(id)r15 search];
    r22 = hook_or_fn_0x2467a4(r21, @"fetchUsersWithKeyword:cursor:isPullToRefresh:completion:", "v", "@@c@");
    if (!(r22 & 1)) goto label_0x24ad64;

label_0x24ac94: ;
    r23 = [(id)r15 search];
    r24 = hook_or_fn_0x246754(r23, @"count", 0x8016f0);
    r25 = [(id)r15 search];
    r26 = hook_or_fn_0x246754(r25, @"cursor", @(9007199261256542));
    r27 = [(id)r15 search];
    r28 = hook_or_fn_0x246754(r27, @"searchSource", @"normal_search");
    r29 = [(id)r15 search];
    r30 = hook_or_fn_0x246754(r29, @"initialSearchSource", @"normal_search");
    r31 = [0 objectForKeyedSubscript:@"handle"];
    r32 = [(id)r15 searchLibraryHandle:r31 cursor:@(9007199261256542) page:0 completion:&local_0x18];
    goto label_0x24ad98;
    r33 = [0 objectForKeyedSubscript:@"handle"];
    r34 = [(id)r15 searchLibraryRaw:r33 cursor:@(9007199261256542) searchID:0 page:0 completion:&local_0x18];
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
    r1 = [self prepare:completion enabled:enabled];
    if (!r1) goto label_0x24adf4;
    r2 = [self resolveLibrary:resolveLibraryEntry completion:&local_0x8];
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
    r2 = [NSString stringWithFormat:@"正在查询 %@ 的灯牌与专属会员…"];
    r3 = [self stage:r2 start:&local_0x8 reply:reply];
    return;
}

// [0x24aeb8..0x24b148]
- (id)librarySnapshot:(BOOL)librarySnapshot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v8;
    r1 = [self libraryResult];
    r2 = [DY778FansResult new];
    r3 = [(id)r1 person];
    r4 = [(id)r2 setPerson:r3];
    r5 = [(id)r1 level];
    r6 = [(id)r2 setLevel:r5];
    r7 = [(id)r1 minimum];
    r8 = [(id)r2 setMinimum:r7];
    r9 = [(id)r1 maximum];
    r10 = [(id)r2 setMaximum:r9];
    r11 = [(id)r2 setClubs:NSArray0__struct];
    r12 = [NSDate date];
    r13 = [(id)r2 setDate:r12];
    r14 = [(id)r2 setSource:@"抖音原生直播资料"];
    r15 = [self libraryRows];
    r16 = [(id)r15 copy];
    r17 = [(id)r2 setLibraryRows:r16];
    r18 = [self libraryRows];
    r19 = [(id)r18 count];
    r20 = [(id)r2 setLibraryTotal:r19];
    r21 = [(id)r2 setLibraryComplete:librarySnapshot];
    r22 = [(id)r2 libraryRows];
    r23 = [(id)r22 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r23) goto label_0x24b0d8;

label_0x24b010: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x24b020;
    r24 = DY_SDK_CALL(objc_enumerationMutation, r22);

label_0x24b020: ;
    r25 = [v8[0] objectForKeyedSubscript:@"state"];
    r26 = [(id)r25 isEqual:@"pending"];
    if ((r26 & 1)) goto label_0x24b060;
    r27 = [(id)r2 libraryCompleted];
    r28 = [(id)r2 setLibraryCompleted:(r27 + 1)];
    r29 = [v8[0] objectForKeyedSubscript:@"state"];
    r30 = [(id)r29 isEqual:@"unknown"];
    if (!r30) goto label_0x24b09c;
    r31 = [(id)r2 libraryUnknown];
    r32 = [(id)r2 setLibraryUnknown:(r31 + 1)];
    r33 = [v8[0] objectForKeyedSubscript:@"state"];
    r34 = [(id)r33 isEqual:@"confirmed"];
    if ((0 + 1) < r23) goto label_0x24b014;
    r35 = [(id)r22 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r35) goto label_0x24b010;
    goto label_0x24b0dc;

label_0x24b0d8: ;
    r36 = [(id)r2 libraryCompleted];
    r37 = [(id)r2 libraryTotal];
    r38 = [(id)r2 libraryUnknown];
    r39 = [NSString stringWithFormat:@"已查询 %lu/%lu 位主播，确认 %lu 位，暂未确认 %lu 位。未确认不代表未加入。"];
    r40 = [(id)r2 setNotice:r39];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x24b144;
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
    r1 = [self partialResult];
    if (!r1) goto label_0x24b1c0;
    r2 = [self terminal];
    if (!r2) goto label_0x24b1c0;
    r3 = [self partialResult];
    r4 = [self librarySnapshot:0];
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
    r2 = [stopLibraryForFailure userInfo];
    r3 = [(id)r2 objectForKeyedSubscript:@"DY778FansCachedFailure"];
    r4 = [(id)r3 boolValue];
    if ((r4 & 1)) goto label_0x24b280;
    r5 = [self libraryResult];
    if (!r5) goto label_0x24b280;
    r6 = [self terminal];
    if (!r6) goto label_0x24b280;
    if (r1 != -0x3e7) goto label_0x24b294;
    r7 = hook_or_fn_0x246dd8(-999, @"查询已取消，可稍后重新查询。", @"DY778FansCachedFailure");
    r8 = [self finish:0 error:r7];
    goto label_0x24b3e4;

label_0x24b280: ;
    return 0;

label_0x24b294: ;

label_0x24b2c0: ;
    r9 = [0 libraryRows];
    r10 = [(id)r9 count];
    if (0 >= r10) goto label_0x24b394;
    r11 = [0 libraryRows];
    r12 = [(id)r11 objectAtIndexedSubscript:0];
    r13 = [(id)r12 objectForKeyedSubscript:@"state"];
    r14 = [(id)r13 isEqual:@"pending"];
    if (!r14) goto label_0x24b38c;
    r15 = [0 libraryEntries];
    r16 = [(id)r15 objectAtIndexedSubscript:0];
    r17 = hook_or_fn_0x240e5c(r16, @"unknown", ((r7 == 0x1ad) ? @"查询频率受限，本次剩余主播暂未查询。" : @"登录状态失效，本次剩余主播暂未查询。"));
    r18 = [0 libraryRows];
    r19 = [(id)r18 setObject:r17 atIndexedSubscript:0];

label_0x24b38c: ;
    goto label_0x24b2c0;

label_0x24b394: ;
    r20 = [(id)v0 generation];
    r21 = [0 emitLibrary];
    r22 = [0 terminal];
    if (!r22) goto label_0x24b3e4;
    r23 = [0 generation];
    if (r23 != r20) goto label_0x24b3e4;
    r24 = [0 librarySnapshot:1];
    r25 = [0 finish:r24 error:0];
    goto label_0x24b284;

label_0x24b284: ;
label_0x24b3e4: ;
    return (BOOL)DYVal();
}

// [0x24b3f0..0x24b510]
- (void)completeLibraryEntry:(id)completeLibraryEntry index:(NSUInteger)index {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    r1 = [self terminal];
    if (!r1) goto label_0x24b504;
    r2 = [self libraryRows];
    r3 = [(id)r2 count];
    if (index >= r3) goto label_0x24b504;
    r4 = [self generation];
    r5 = [self libraryRows];
    r6 = [(id)r5 setObject:completeLibraryEntry atIndexedSubscript:index];
    r7 = [self emitLibrary];
    r8 = [self terminal];
    if (!r8) goto label_0x24b504;
    r9 = [self generation];
    if (r9 != r4) goto label_0x24b504;
    r10 = [self libraryEntries];
    r11 = [(id)r10 count];
    if ((index + 1) >= r11) goto label_0x24b4e8;
    r12 = DY_SDK_CALL(dispatch_time, 0, 0x77359400, completeLibraryEntry, index);
    r13 = DY_SDK_CALL(dispatch_after, r12, dispatch_main_q, &local_0x8, index);
    goto label_0x24b504;
    r14 = [self librarySnapshot:1];
    r15 = [self finish:r14 error:0];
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
    r1 = [self terminal];
    if (!r1) goto label_0x24b768;

label_0x24b54c: ;
    r2 = [self libraryRows];
    r3 = [(id)r2 count];
    if (queryLibraryIndex >= r3) goto label_0x24b5bc;
    r4 = [self libraryRows];
    r5 = [(id)r4 objectAtIndexedSubscript:queryLibraryIndex];
    r6 = [(id)r5 objectForKeyedSubscript:@"state"];
    r7 = [(id)r6 isEqual:@"pending"];
    if ((r7 & 1)) goto label_0x24b5c0;
    goto label_0x24b54c;

label_0x24b5c0: ;
    r8 = [self libraryEntries];
    r9 = [(id)r8 count];
    if ((queryLibraryIndex + 1) >= r9) goto label_0x24b770;
    r10 = [self account];
    r11 = [self accountGeneration];
    r12 = hook_or_fn_0x211eb8(r10, r11);
    if (!r12) goto label_0x24b78c;
    r13 = [self enabledCheck];
    if (!r13) goto label_0x24b78c;
    r14 = [self enabledCheck];
    (r14[0x10])(r14, r11);
    return;
    if (!(r14 & 1)) goto label_0x24b790;
    r15 = [self libraryEntries];
    r16 = [(id)r15 objectAtIndexedSubscript:(queryLibraryIndex + 1)];
    r17 = [self generation];
    r18 = [self progress];
    if (!r18) goto label_0x24b700;
    r19 = [self progress];
    r20 = [self libraryEntries];
    r21 = [(id)r20 count];
    r22 = hook_or_fn_0x23efbc(r16, r11, (queryLibraryIndex + 1));
    r23 = [NSString stringWithFormat:@"正在查询 %lu/%lu · %@"];
    r24 = (r19[0x10])(r19, r23, @"正在查询 %lu/%lu · %@");

label_0x24b700: ;
    r25 = [self terminal];
    if (!r25) goto label_0x24b764;
    r26 = [self generation];
    if (r26 != r17) goto label_0x24b764;
    r27 = [self resolveLibrary:r16 completion:&local_0x18];

label_0x24b768: ;
    return;

label_0x24b770: ;
    r28 = [(id)v0 librarySnapshot:1];
    goto label_0x24b7a4;
    r29 = hook_or_fn_0x246dd8(-999, @"账号或设置已变化，请重新查询。", r28, 0);

label_0x24b7a4: ;
    r30 = [(id)v0 finish:v2 error:v3];
    return;

label_0x24b5bc: ;
label_0x24b764: ;
label_0x24b78c: ;
label_0x24b790: ;
    return;
}

// [0x24b7b4..0x24b7c0]
- (void)queryLibraryForTarget:(id)queryLibraryForTarget entries:(id)entries completion:(id /* block */)completion {
    [self resumeLibraryForTarget:queryLibraryForTarget entries:entries result:0 completion:completion];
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
    r1 = [self prepare:&local_0x148];
    if (!r1) goto label_0x24bef8;
    if (entries) goto label_0x24b86c;
    r2 = [self account];
    r3 = hook_or_fn_0x237c00(r2, v30, &local_0x148, entries);

label_0x24b86c: ;
    r4 = hook_or_fn_0x236a18(r3, &local_0x140);
    if (!entries) goto label_0x24bd1c;
    if (!r4) goto label_0x24bd28;

label_0x24b898: ;
    r5 = [NSMutableArray array];
    r6 = [(id)r4 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xf0) count:16];
    if (!r6) goto label_0x24b940;

label_0x24b8e8: ;

label_0x24b8ec: ;
    if ((*v8) == (*v8)) goto label_0x24b8fc;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x24b8fc: ;
    r8 = [v8[0] objectForKeyedSubscript:@"enabled"];
    r9 = [(id)r8 boolValue];
    if (!r9) goto label_0x24b924;
    r10 = [(id)r5 addObject:v8[0]];
    if ((0 + 1) < r6) goto label_0x24b8ec;
    r11 = [(id)r4 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xf0) count:16];
    if (r11) goto label_0x24b8e8;
    r12 = [(id)r5 copy];
    r13 = [self setLibraryEntries:r12];
    r14 = [NSMutableArray array];
    r15 = [self setLibraryRows:r14];
    r16 = [NSMutableDictionary new];
    if (!result) goto label_0x24bab8;
    r17 = [result person];
    r18 = hook_or_fn_0x23ea8c(r17, r17, r14, (v29 - 0xf0));
    if (!r18) goto label_0x24bab8;
    r19 = [result libraryRows];
    r20 = [(id)r19 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1f0 count:16];
    if (!r20) goto label_0x24bab4;

label_0x24b9dc: ;

label_0x24b9e0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x24b9f0;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r19);

label_0x24b9f0: ;
    r22 = [v8[0] objectForKeyedSubscript:@"state"];
    r23 = [(id)r22 isEqual:@"pending"];
    if ((r23 & 1)) goto label_0x24ba98;
    r24 = [v8[0] objectForKeyedSubscript:@"entry"];
    r25 = [(id)r24 objectForKeyedSubscript:@"id"];
    r26 = [(id)r25 length];
    if (!r26) goto label_0x24ba9c;
    r27 = [v8[0] objectForKeyedSubscript:@"entry"];
    r28 = [(id)r27 objectForKeyedSubscript:@"id"];
    r29 = [(id)r16 setObject:v8[0] forKeyedSubscript:r28];
    if ((0 + 1) < r20) goto label_0x24b9e0;
    r30 = [(id)r19 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1f0 count:16];
    if (r30) goto label_0x24b9dc;
    r31 = [(id)r5 countByEnumeratingWithState:&local_0x80 objects:&local_0x170 count:16];
    if (!r31) goto label_0x24bb88;

label_0x24bae0: ;
    if ((*v8) == (*v8)) goto label_0x24baf0;
    r32 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r33 = [self libraryRows];
    r34 = [(*v8)[0] objectForKeyedSubscript:@"id"];
    r35 = [(id)r16 objectForKeyedSubscript:r34];
    if (r35) goto label_0x24bb54;
    r36 = hook_or_fn_0x240e5c((*v8)[0], @"pending", @"");
    r37 = [(id)r33 addObject:r36];
    if (r35) goto label_0x24bb60;
    if ((0 + 1) < r31) goto label_0x24bae4;
    r38 = [(id)r5 countByEnumeratingWithState:&local_0x80 objects:&local_0x170 count:16];
    if (r38) goto label_0x24bae0;
    r39 = [DY778FansResult new];
    r40 = [self setLibraryResult:r39];
    r41 = [self libraryResult];
    r42 = [(id)r41 setPerson:r33];
    r43 = [self libraryResult];
    r44 = [(id)r43 setClubs:NSArray0__struct];
    r45 = hook_or_fn_0x24c0f8(r33, @"pending", NSArray0__struct, &local_0x170);
    r46 = [result person];
    r47 = hook_or_fn_0x23ea8c(r33, r46, NSArray0__struct, &local_0x170);
    r48 = [(id)r45 objectForKeyedSubscript:@"level"];
    if (r38 != 1) goto label_0x24bc5c;
    r49 = [result level];

label_0x24bc5c: ;
    r50 = [self libraryResult];
    r51 = [(id)r50 setLevel:r49];
    if (!r38) goto label_0x24bc80;
    r52 = [(id)r45 objectForKeyedSubscript:@"minimum"];
    r53 = [self libraryResult];
    r54 = [(id)r53 setMinimum:r52];
    r55 = [(id)r45 objectForKeyedSubscript:@"maximum"];
    r56 = [self libraryResult];
    r57 = [(id)r56 setMaximum:r55];
    r58 = [self libraryResult];
    r59 = [(id)r58 minimum];
    if (!r59) goto label_0x24bd34;
    goto label_0x24be14;
    if (r38) goto label_0x24b898;
    r60 = [(id)r16 finish:0 error:r47];
    goto label_0x24bef0;

label_0x24bd34: ;
    r61 = [self libraryResult];
    r62 = [(id)r61 maximum];
    if ((r62 == 0) != 1) goto label_0x24be10;
    r63 = [self libraryResult];
    r64 = [(id)r63 level];
    r65 = [result level];
    r66 = [(id)r64 isEqual:r65];
    if (!r66) goto label_0x24be1c;
    r67 = [result minimum];
    r68 = [self libraryResult];
    r69 = [(id)r68 setMinimum:r67];
    r70 = [result maximum];
    r71 = [self libraryResult];
    r72 = [(id)r71 setMaximum:r70];
    goto label_0x24be14;

label_0x24be10: ;

label_0x24be1c: ;
    r73 = [self generation];
    r74 = hook_or_fn_0x23e2a8(r33);
    if (!r74) goto label_0x24be94;
    r75 = [(id)r74 objectForKeyedSubscript:@"uid"];
    r76 = hook_or_fn_0x246c80(r75, @"uid");
    if (!r76) goto label_0x24bec4;
    r77 = (&local_0x50[0x10])(&local_0x50, r74, 0);
    goto label_0x24bed0;

label_0x24be94: ;
    r78 = hook_or_fn_0x246dd8(400, @"请先确认查询用户。");
    (&local_0x50[0x10])(&local_0x50, 0, r78);
    return;
    goto label_0x24bed4;

label_0x24bec4: ;
    r79 = [self loadLibraryProfile:r74 completion:&local_0x50];

label_0x24bed0: ;
    if ((*stack_chk_guard) != v8) goto label_0x24bf1c;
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

// [0x24c090..0x24c0e8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
