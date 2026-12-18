// ============================================================================
//  DY778LABoard.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LABoard : NSObject
//  Layout    : Binary Class @ 0x884cb0 | Instance Size: 176 bytes
//  Members   : 25 ivars, 27 properties, 77 methods, 13 helper/hook funcs
//  Pref Keys : DY778.LiveAnalysis
//  Class Refs: NSArray, NSDate, NSDictionary, NSMutableArray, NSMutableDictionary, NSMutableOrderedSet, NSMutableSet, NSNumber (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x291f00..0x29216c] // Refs: NSDictionary, NSMutableArray, NSMutableDictionary, NSMutableSet
DYVal hook_or_fn_0x291f00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x50, local_0x90, local_0xa8, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r2 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r3 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (!r3) goto label_0x292054;

label_0x291f5c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x291f6c;
    r4 = DYCallSDK(objc_enumerationMutation, arg0);
    r5 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"side");
    r6 = hook_or_fn_0x2a1c1c(r5, @"side");
    r7 = DYMsg((*DYVal(v8))[0], @selector(objectForKeyedSubscript:), @"teamScore");
    r8 = hook_or_fn_0x2a1ab4(r7, @"teamScore");
    if (!r6) goto label_0x29202c;
    r9 = DYMsg(r8, @selector(length));
    if (!r9) goto label_0x29202c;
    r10 = DYMsg(r1, @selector(objectForKeyedSubscript:), r6);
    if (!r10) goto label_0x29200c;
    r11 = DYMsg(r1, @selector(objectForKeyedSubscript:), r6);
    r12 = DYMsg(r11, @selector(isEqual:), r8);
    if (!(r12 & 1)) goto label_0x292018;
    r13 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), r8, r6);
    goto label_0x29201c;
    r14 = DYMsg(r2, @selector(addObject:), r6);

label_0x29201c: ;
    if ((0 + 1) < v8) goto label_0x291f60;
    r15 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, (v29 - 0xe0), 16);
    if (r15) goto label_0x291f5c;
    r16 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r17 = DYMsg(r1, @selector(allKeys));
    r18 = DYMsg(r17, @selector(sortedArrayUsingSelector:), @selector(compare:));
    r19 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xc0, 16);
    if (!r19) goto label_0x292140;

label_0x2920a4: ;
    if ((*DYVal(v8)) == @selector(cardActionDisabled)) goto label_0x2920b4;
    r20 = DYCallSDK(objc_enumerationMutation, r18);

label_0x2920b4: ;
    r21 = DYMsg(r2, @selector(containsObject:), v8[0]);
    if ((r21 & 1)) goto label_0x292128;
    r22 = DYMsg(r1, @selector(objectForKeyedSubscript:), v8[0]);
    r23 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0xa8, &local_0x90, 3);
    r24 = DYMsg(r16, @selector(addObject:), r23);
    if ((0 + 1) < r19) goto label_0x2920a8;
    r25 = DYMsg(r18, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0xc0, 16);
    if (r25) goto label_0x2920a4;
    if (stack_chk_guard != @"pk_team_score") goto label_0x292168;
    return r16;

label_0x292168: ;

label_0x291f60: ;
label_0x291f6c: ;
label_0x29200c: ;
label_0x292018: ;
label_0x29202c: ;
label_0x292054: ;
label_0x2920a8: ;
label_0x292128: ;
label_0x292140: ;
    return (DYVal)DYVal();
}

// [0x29216c..0x292890] // Refs: NSDictionary, NSMutableArray, NSMutableDictionary, NSMutableSet
DYVal hook_or_fn_0x29216c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x130, local_0x170, local_0x1c8, local_0x220, local_0x2a0, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v8, v9;
    r1 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r2 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, (v29 - 0xe0), 16);
    if (!r2) goto label_0x292220;

label_0x2921cc: ;

label_0x2921d0: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2921e0;
    r3 = DYCallSDK(objc_enumerationMutation, arg2);

label_0x2921e0: ;
    r4 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"uid");
    r5 = DYMsg(r1, @selector(setObject:forKeyedSubscript:), v8[0], r4);
    if ((0 + 1) < r2) goto label_0x2921d0;
    r6 = DYMsg(arg2, @selector(countByEnumeratingWithState:objects:count:), &local_0x130, (v29 - 0xe0), 16);
    if (r6) goto label_0x2921cc;
    r7 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r8 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r9 = DYMsg(arg0, @selector(objectForKeyedSubscript:), ((arg1 != 0) ? 0x801960 : @(9007199261256542)));
    r10 = hook_or_fn_0x2a1970(r9, ((arg1 != 0) ? 0x801960 : @(9007199261256542)), (v29 - 0xe0));
    r11 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2a0, 16);
    if (!r11) goto label_0x292854;

label_0x2922e0: ;

label_0x2922e4: ;
    if ((*DYVal(v8)) == v9) goto label_0x2922f4;
    r12 = DYCallSDK(objc_enumerationMutation, r10);

label_0x2922f4: ;
    r13 = hook_or_fn_0x2a4d9c(v8[0]);
    r14 = hook_or_fn_0x292890(r13, 2);
    if (!r14) goto label_0x292808;
    r15 = DYMsg(r8, @selector(containsObject:), r14);
    if (r15) goto label_0x292838;
    r16 = DYMsg(r8, @selector(addObject:), r14);
    r17 = DYMsg(r13, @selector(objectForKeyedSubscript:), 0x801990);
    if (!r17) goto label_0x292370;
    r18 = hook_or_fn_0x2a517c(r13, 1, 0x801990);
    goto label_0x292378;

label_0x292370: ;
    if (!(arg1 & 1)) goto label_0x2923e0;
    r19 = DYMsg(r1, @selector(objectForKeyedSubscript:), r14);
    r20 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"side");
    r21 = hook_or_fn_0x2a18cc(r20, @"side");
    goto label_0x2925fc;

label_0x2923e0: ;
    r22 = DYMsg(r13, @selector(objectForKeyedSubscript:), @(9007199261256542));
    if (!r22) goto label_0x292440;
    r23 = hook_or_fn_0x2a50d0(r13, 5, @(9007199261256542));
    r24 = DYMsg(r23, @selector(isEqual:), @"1");
    if (!(r24 & 1)) goto label_0x292434;
    goto label_0x292440;

label_0x292440: ;
    r25 = hook_or_fn_0x2a50d0(r13, 12);
    r26 = hook_or_fn_0x2a1c1c(r25, 12);
    r27 = hook_or_fn_0x2a5074(r13, 10);
    r28 = DYMsg(r13, @selector(objectForKeyedSubscript:), 0x8019c0);
    r29 = hook_or_fn_0x2a1970(r28, 10, 0x8019c0);
    r30 = DYMsg(r29, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x220, 16);
    if (!r30) goto label_0x2925e8;

label_0x2924e4: ;

label_0x2924ec: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2924fc;
    r31 = DYCallSDK(objc_enumerationMutation, r29);
    r32 = hook_or_fn_0x2a4d9c((*DYVal(v8))[0]);
    r33 = hook_or_fn_0x2a50d0(r32, 1);
    r34 = hook_or_fn_0x2a5074(r32, 2);
    r35 = DYMsg(r33, @selector(isEqual:), @"3");
    if (!r35) goto label_0x292594;
    r36 = hook_or_fn_0x2a19ac(r34, 2, @"3");
    r37 = DYMsg(r36, @selector(length));
    if (!r37) goto label_0x292580;
    goto label_0x292588;

label_0x292580: ;

label_0x292588: ;

label_0x292594: ;
    r38 = DYMsg(r33, @selector(isEqual:), @"1");
    if (!r38) goto label_0x2925ac;
    if ((0 + 1) < (*DYVal(v8))) goto label_0x2924ec;
    r39 = DYMsg(@"3", @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x220, 16);
    if (r39) goto label_0x2924e4;
    goto label_0x2925fc;
    r40 = DYMsg(r27, @selector(length));
    if (r40) goto label_0x292644;
    r41 = DYMsg(@"", @selector(length));
    if (!r41) goto label_0x292640;
    r42 = DYMsg(@"", @selector(stringByAppendingString:), @"");
    goto label_0x292644;

label_0x292640: ;

label_0x292644: ;
    r43 = hook_or_fn_0x2a517c(@"");
    r44 = hook_or_fn_0x2a50d0(@"");
    if (!(arg1 & 1)) goto label_0x292740;
    r45 = hook_or_fn_0x2a50d0(@"", 16);
    r46 = hook_or_fn_0x2a50d0(@"", 20);
    goto label_0x292754;

label_0x292740: ;

label_0x292754: ;
    r47 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), arg1);
    r48 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x1c8, &local_0x170, 11);
    r49 = DYMsg(r7, @selector(addObject:), r48);
    if (!arg1) goto label_0x2927d0;
    r50 = DYMsg(r7, @selector(count));
    if (r50 > 15) goto label_0x29284c;
    if ((0 + 1) < r11) goto label_0x2922e4;
    r51 = DYMsg(r10, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, &local_0x2a0, 16);
    if (r51) goto label_0x2922e0;
    goto label_0x292854;
    goto label_0x292860;
    if (stack_chk_guard != r11) goto label_0x29288c;
    return r7;

label_0x29288c: ;

label_0x292220: ;
label_0x292378: ;
label_0x292434: ;
label_0x2924fc: ;
label_0x2925ac: ;
label_0x2925e8: ;
label_0x2925fc: ;
label_0x2927d0: ;
label_0x292808: ;
label_0x292838: ;
label_0x29284c: ;
label_0x292854: ;
label_0x292860: ;
    return (DYVal)DYVal();
}

// [0x292890..0x29292c]
DYVal hook_or_fn_0x292890(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x2a50d0(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2a1c1c(r1, arg1, arg2, arg3);
    r3 = hook_or_fn_0x2a50d0(arg0, arg2, arg2, arg3);
    r4 = hook_or_fn_0x2a1c1c(r3, arg2, arg2, arg3);
    if (!r2) goto label_0x292904;
    if (!r4) goto label_0x292904;
    r5 = DYMsg(r2, @selector(isEqual:), r4);
    if (!r5) goto label_0x292910;

label_0x292904: ;
    goto label_0x292914;

label_0x292910: ;
    return 0;

label_0x292914: ;
    return (DYVal)DYVal();
}

// [0x29571c..0x2957c0]
DYVal hook_or_fn_0x29571c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(arg1, @selector(hasPrefix:), @"room:");
    if (!r1) goto label_0x29577c;
    r2 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room");
    r3 = DYMsg(arg1, @selector(substringFromIndex:), 5);
    r4 = DYMsg(r2, @selector(isEqual:), r3);
    goto label_0x2957a0;
    r5 = DYMsg(arg1, @selector(length));
    if (!r5) goto label_0x2957b8;
    r6 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"sec");
    r7 = DYMsg(r6, @selector(isEqual:), arg1);
    return r7;

label_0x2957b8: ;
    goto label_0x2957a4;

label_0x29577c: ;
label_0x2957a0: ;
label_0x2957a4: ;
    return (DYVal)DYVal();
}

// [0x2957c0..0x2958e4]
DYVal hook_or_fn_0x2957c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    r1 = DYMsg(*(arg0 + 0x28), @selector(accept:), arg0[0x30]);
    if (!r1) goto label_0x2958d0;
    if (!arg2) goto label_0x2957f4;
    goto label_0x295808;

label_0x2957f4: ;
    r2 = hook_or_fn_0x2a388c(arg1);

label_0x295808: ;
    r3 = DYMsg(*(arg0 + 0x28), @selector(applyRoom:error:sec:), r2, arg2, arg0[0x20]);
    if (!arg2) goto label_0x2958ac;
    r4 = DYMsg(*(arg0 + 0x28), @selector(index));
    r5 = DYMsg(*(arg0 + 0x28), @selector(setIndex:), (r4 + 1));
    r6 = DYMsg(*(arg0 + 0x28), @selector(failures));
    r7 = DYMsg(*(arg0 + 0x28), @selector(setFailures:), (r6 + 1));
    r8 = DYMsg(*(arg0 + 0x28), @selector(streak));
    r9 = DYMsg(*(arg0 + 0x28), @selector(setStreak:), (r8 + 1));
    r10 = hook_or_fn_0x2958e4(arg2, (r8 + 1), arg2);
    if ((r10 & 1)) goto label_0x295864;
    r11 = DYMsg(*(arg0 + 0x28), @selector(streak));
    if (r11 < 3) goto label_0x2958c4;

label_0x295864: ;
    r12 = DYMsg(arg2, @selector(localizedDescription));
    r13 = DYMsg(@"更新暂停 · ", @selector(stringByAppendingString:), ((r12 == 0) ? DYVal(@"请求未完成" ) : DYVal(r12)));
    r14 = DYMsg(*(arg0 + 0x28), @selector(finish:), r13);
    goto label_0x2958d0;
    r15 = DYMsg(*(arg0 + 0x28), @selector(index));
    r16 = DYMsg(*(arg0 + 0x28), @selector(setIndex:), (r15 + 1));
    r17 = DYMsg(*(arg0 + 0x28), @selector(setStreak:), 0);

label_0x2958c4: ;
    r18 = DYMsg(*(arg0 + 0x28), @selector(next:), r12[0x30]);
    return arg1;

label_0x2958ac: ;
label_0x2958d0: ;
    return (DYVal)DYVal();
}

// [0x2958e4..0x295948]
DYVal hook_or_fn_0x2958e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x295924;
    r1 = DYMsg(arg0, @selector(code));
    if (r1 == 0x191) goto label_0x29591c;
    r2 = DYMsg(arg0, @selector(code));
    if (r2 == 0x193) goto label_0x29591c;
    r3 = DYMsg(arg0, @selector(code));
    if (r3 != 0x199) goto label_0x295938;

label_0x29591c: ;
    goto label_0x295928;

label_0x295924: ;
    return 0;
    r4 = DYMsg(arg0, @selector(code));
    goto label_0x295928;

label_0x295928: ;
label_0x295938: ;
    return (DYVal)DYVal();
}

// [0x295948..0x2959fc]
DYVal hook_or_fn_0x295948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"sec");
    r2 = hook_or_fn_0x2a18cc(r1, arg1, @"sec", arg3);
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x295998;
    goto label_0x2959e8;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), @"room");
    r5 = hook_or_fn_0x2a1c1c(r4, arg1, @"room", arg3);
    if (!r5) goto label_0x2959e0;
    r6 = DYMsg(@"room:", @selector(stringByAppendingString:), r5);
    goto label_0x2959e4;

label_0x2959e0: ;
    return 0;

label_0x295998: ;
label_0x2959e4: ;
label_0x2959e8: ;
    return (DYVal)DYVal();
}

// [0x2959fc..0x295c00] // Refs: NSDate
DYVal hook_or_fn_0x2959fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v2, v25, v30;
    r1 = DYMsg(*(arg0 + 0x28), @selector(accept:), arg0[0x30]);
    if (!r1) goto label_0x295bec;
    r2 = DYMsg(*(arg0 + 0x28), @selector(setRankLoading:), 0);
    r3 = hook_or_fn_0x295c00(arg2, arg1, 0, v30);
    if (!(r3 & 1)) goto label_0x295a44;
    goto label_0x295a58;

label_0x295a44: ;
    r4 = DYMsg(arg2, @selector(localizedDescription));
    r5 = DYMsg(*(arg0 + 0x28), @selector(setRankError:), r4);
    if ((r3 & 1)) goto label_0x295a68;

label_0x295a68: ;
    r6 = DYMsg(*(arg0 + 0x28), @selector(refreshHour));
    r7 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r8 = DYMsg(r7, @selector(timeIntervalSince1970));
    if (r6 != v25) goto label_0x295af0;
    r9 = hook_or_fn_0x295c00(arg2);
    if (!r9) goto label_0x295ab0;
    r10 = DYMsg(*(arg0 + 0x28), @selector(hotAccepted));
    if (!(r10 & 1)) goto label_0x295b04;

label_0x295ab0: ;
    r11 = hook_or_fn_0x2958e4(arg2);
    if (!r11) goto label_0x295bc8;
    r12 = DYMsg(*(arg0 + 0x28), @selector(hotAccepted));
    if (!r12) goto label_0x295ad0;
    r13 = DYMsg(arg2, @selector(code));
    if (r13 != 0x199) goto label_0x295bc8;

label_0x295ad0: ;
    r14 = DYMsg(arg2, @selector(localizedDescription));
    r15 = DYMsg(*(arg0 + 0x28), @selector(finish:), r14);
    goto label_0x295bec;

label_0x295af0: ;
    r16 = DYMsg(*(arg0 + 0x28), @selector(finish:), @"新一小时已开始，等待本小时人气");
    goto label_0x295bec;

label_0x295b04: ;
    r17 = DYMsg(*(arg0 + 0x28), @selector(current));
    r18 = DYMsg(r17, @selector(mutableCopy));
    r19 = DYMsg(r18, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"rankNeedsLogin");
    r20 = DYMsg(*(arg0 + 0x28), @selector(setCurrent:), r18);

label_0x295b44: ;
    r21 = DYMsg(*(arg0 + 0x28), @selector(rankRows));
    r22 = DYMsg(r21, @selector(count));
    if (0 >= r22) goto label_0x295bc4;
    r23 = DYMsg(*(arg0 + 0x28), @selector(rankRows));
    r24 = DYMsg(r23, @selector(objectAtIndexedSubscript:), 0);
    r25 = DYMsg(r24, @selector(mutableCopy));
    r26 = DYMsg(r25, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"rankNeedsLogin");
    r27 = DYMsg(*(arg0 + 0x28), @selector(rankRows));
    r28 = DYMsg(r27, @selector(setObject:atIndexedSubscript:), r25, 0);
    goto label_0x295b44;

label_0x295bc8: ;
    if (!arg2) goto label_0x295bd4;
    goto label_0x295be0;
    r29 = DYMsg(*(arg0 + 0x28), @selector(applyRanksPreservingHot:), arg1);

label_0x295be0: ;
    r30 = DYMsg(*(arg0 + 0x28), @selector(publish:), v2);
    r31 = DYMsg(*(arg0 + 0x28), @selector(loadRooms:skip:), r14[0x30], r14[0x20]);
    return arg1;

label_0x295a58: ;
label_0x295bc4: ;
label_0x295bd4: ;
label_0x295bec: ;
    return (DYVal)DYVal();
}

// [0x295c00..0x295c5c] // Keys: DY778.LiveAnalysis
DYVal hook_or_fn_0x295c00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(arg0, @selector(code));
    if (r1 != 0x191) goto label_0x295c48;
    r2 = DYMsg(arg0, @selector(domain));
    r3 = DYMsg(r2, @selector(isEqual:), @"DY778.LiveAnalysis");
    goto label_0x295c4c;

label_0x295c48: ;
    return 0;

label_0x295c4c: ;
    return (DYVal)DYVal();
}

// [0x295c5c..0x295cc8] // Refs: NSArray, NSDictionary
DYVal hook_or_fn_0x295c5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x295c8c;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x295c98;
    r5 = DYMsg(arg0, @selector(count));
    goto label_0x295cb0;

label_0x295c98: ;
    r6 = hook_or_fn_0x2a18cc(arg0);
    r7 = DYMsg(r6, @selector(length));

label_0x295cb0: ;
    return (r7 != 0);

label_0x295c8c: ;
    return (DYVal)DYVal();
}

// [0x295cc8..0x295e04]
DYVal hook_or_fn_0x295cc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2, v3;
    r1 = DYMsg(*(arg0 + 0x28), @selector(accept:), arg0[0x30]);
    if (!r1) goto label_0x295df0;
    if (!arg2) goto label_0x295cfc;
    goto label_0x295d10;

label_0x295cfc: ;
    r2 = hook_or_fn_0x2a388c(arg1);

label_0x295d10: ;
    r3 = DYMsg(*(arg0 + 0x28), @selector(applyRoom:error:sec:), r2, arg2, arg0[0x20]);
    if (arg2) goto label_0x295d28;
    r4 = DYMsg(*(arg0 + 0x28), @selector(setLoadingSec:), 0);
    r5 = DYMsg(*(arg0 + 0x28), @selector(current));
    r6 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"uid");
    r7 = hook_or_fn_0x295c5c(r6, @"uid", arg2);
    if (!r7) goto label_0x295d74;
    if (!arg2) goto label_0x295de4;
    goto label_0x295de8;
    r8 = DYMsg(*(arg0 + 0x28), @selector(hotAccepted));
    if (!r8) goto label_0x295da8;
    r9 = DYMsg(*(arg0 + 0x28), @selector(rows));
    r10 = DYMsg(r9, @selector(count));
    if (!r10) goto label_0x295da8;
    r11 = DYMsg(*(arg0 + 0x28), @selector(setRankLoading:), 0);
    r12 = DYMsg(*(arg0 + 0x28), @selector(loadRooms:skip:), arg0[0x30], arg0[0x20]);
    goto label_0x295df0;

label_0x295da8: ;
    r13 = DYMsg(*(arg0 + 0x28), @selector(setAwaitingIdentity:), (arg2 == 0));
    r14 = DYMsg(arg2, @selector(localizedDescription));
    r15 = DYMsg(*(arg0 + 0x28), @selector(finish:), ((r14 == 0) ? DYVal(@"未取得当前主播标识" ) : DYVal(r14)));
    goto label_0x295df0;

label_0x295de4: ;

label_0x295de8: ;
    r16 = DYMsg(*(arg0 + 0x28), @selector(loadRank:skip:), v2, v3);
    return arg1;

label_0x295d28: ;
label_0x295d74: ;
label_0x295df0: ;
    return (DYVal)DYVal();
}

// [0x295e04..0x295ed4] // Refs: NSDate
DYVal hook_or_fn_0x295e04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v25;
    r1 = DYMsg(*(arg0 + 0x20), @selector(accept:), arg0[0x28]);
    if (!r1) goto label_0x295ec0;
    r2 = DYMsg(arg2, @selector(code));
    if (r2 != 0x199) goto label_0x295e60;
    r3 = DYMsg(arg2, @selector(localizedDescription));
    r4 = DYMsg(*(arg0 + 0x20), @selector(finish:), r3);
    goto label_0x295ec0;

label_0x295e60: ;
    if (arg2) goto label_0x295e6c;
    r5 = DYMsg(*(arg0 + 0x20), @selector(applyHot:), arg1);

label_0x295e6c: ;
    r6 = DYMsg(*(arg0 + 0x20), @selector(hotTimestamp));
    if (!r6) goto label_0x295eb4;
    r7 = DYMsg(*(arg0 + 0x20), @selector(displayHour));
    r8 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r9 = DYMsg(r8, @selector(timeIntervalSince1970));
    if (r7 != v25) goto label_0x295eb4;
    r10 = DYMsg(*(arg0 + 0x20), @selector(setHotAccepted:), 1);

label_0x295eb4: ;
    r11 = DYMsg(*(arg0 + 0x20), @selector(loadFallback:), r3[0x28]);
    return arg1;

label_0x295ec0: ;
    return (DYVal)DYVal();
}

// [0x295ed4..0x2961d8] // Refs: NSDate, NSDictionary
DYVal hook_or_fn_0x295ed4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    DYVal local_0x10, local_0x48, local_0x68;
    DYVal stack_chk_guard, v3, v30;
    r1 = DYMsg(*(arg0 + 0x28), @selector(hotPending));
    if (!r1) goto label_0x295fd4;
    r2 = DYMsg(*(arg0 + 0x28), @selector(hotGeneration));
    if (r2 != arg0[0x30]) goto label_0x295fd4;
    r3 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r4 = DYMsg(r3, @selector(timeIntervalSince1970));
    if (arg0[0x38] != @selector(iconOnlyMode)) goto label_0x295fa0;
    r5 = DYMsg(arg2, @selector(code));
    if (r5 == 0x199) goto label_0x295fa4;
    if (arg2) goto label_0x295ff0;
    r6 = DYMsg(*(arg0 + 0x28), @selector(applyHot:), arg1);
    if (!r6) goto label_0x295ff0;
    r7 = DYMsg(*(arg0 + 0x28), @selector(current));
    r8 = DYMsg(r7, @selector(objectForKeyedSubscript:), @"updated_at");
    r9 = hook_or_fn_0x295c5c(r8, arg1, @"updated_at", v30);
    if (!(r9 & 1)) goto label_0x29601c;
    goto label_0x296004;

label_0x295fa4: ;
    r10 = DYMsg(arg2, @selector(localizedDescription));
    r11 = DYMsg(*(arg0 + 0x28), @selector(finishHot:message:), arg0[0x30], ((r10 == 0) ? DYVal(@"新一小时已开始，等待本小时人气" ) : DYVal(r10)));
    if (stack_chk_guard != @"新一小时已开始，等待本小时人气") goto label_0x2961bc;
    return arg1;

label_0x295ff0: ;
    r12 = DYMsg(*(arg0 + 0x28), @selector(hotTimestamp));
    if (!r12) goto label_0x296014;

label_0x296004: ;
    r13 = DYMsg(*(arg0 + 0x28), @selector(finishHot:message:), arg0[0x30][0x30], v3);
    goto label_0x295fd4;

label_0x296014: ;
    goto label_0x296020;

label_0x29601c: ;
    r14 = DYMsg(*(arg0 + 0x28), @selector(busy));
    if ((r14 & 1)) goto label_0x296174;
    r15 = DYMsg(*(arg0 + 0x28), @selector(current));
    r16 = DYMsg(r15, @selector(objectForKeyedSubscript:), @"uid");
    r17 = hook_or_fn_0x295c5c(r16, @"uid");
    if (!(r17 & 1)) goto label_0x296174;
    r18 = DYMsg(*(arg0 + 0x28), @selector(room));
    r19 = DYMsg(*(arg0 + 0x28), @selector(current));
    r20 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"uid");
    r21 = DYMsg(*(arg0 + 0x28), @selector(current));
    r22 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"sec");
    r23 = hook_or_fn_0x2a18cc(r22, @"sec");
    r24 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x48, 4);
    r25 = (DYVal(&local_0x10))(arg0[0x30][0x20], @"rank", r24, &local_0x10);
    goto label_0x295fd4;

label_0x296174: ;
    if (!(r21 & 1)) goto label_0x296188;
    goto label_0x2961ac;

label_0x296188: ;
    r26 = DYMsg(arg2, @selector(localizedDescription));
    r27 = DYMsg(*(arg0 + 0x28), @selector(finishHot:message:), arg0[0x30][0x30], ((r26 == 0) ? DYVal(@"精确人气暂未返回" ) : DYVal(r26)));
    if (!(r21 & 1)) goto label_0x295fd0;
    goto label_0x295fd4;

label_0x2961bc: ;
    goto label_0x2961d4;
    r28 = __Unwind_Resume((&local_0x10 + 0x20));

label_0x295fa0: ;
label_0x295fd0: ;
label_0x295fd4: ;
label_0x296020: ;
label_0x2961ac: ;
label_0x2961d4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LABoard

@implementation DY778LABoard

// [0x29292c..0x292a0c]
- (id)initWithRoom:(id)room seed:(id)seed {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x18, local_0x28;
    DYVal stack_chk_guard;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LABoard")), @selector(init));
    if (!r1) goto label_0x2929e8;
    r2 = DYMsg(room, @selector(copy));
    *(r1 + 0x10) = r2;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x28, &local_0x18, 2);
    *(r1 + 0x28) = r3;
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    *(r1 + 0x60) = r4;
    *(r1 + 0x18) = @"";
    r5 = DYMsg(r1, @selector(updateSeed:), seed);
    if (stack_chk_guard != @"") goto label_0x292a08;
    return r1;

label_0x292a08: ;

label_0x2929e8: ;
    return (id)DYVal();
}

// [0x292a0c..0x292a10]
- (id)rows {
    return ((DIProSFManageVC *)(id)DYVal(self))->_rows;
}

// [0x292a10..0x292a14]
- (BOOL)hotLoading {
    return self->_hotLoading;
}

// [0x292a14..0x292a6c]
- (void)publish:(BOOL)publish {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(changed));
    if (!r1) goto label_0x292a64;
    r2 = DYMsg(self, @selector(changed));
    r3 = (r2[0x10])(r2, publish, publish);
    return;

label_0x292a64: ;
    return;
}

// [0x292a6c..0x292c1c]
- (void)updateSeed:(id)updateSeed {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal v0, v30;
    r1 = DYMsg(self, @selector(room));
    r2 = DYMsg(updateSeed, @selector(objectForKeyedSubscript:), @"room");
    r3 = DYMsg(r1, @selector(isEqual:), r2);
    if (!r3) goto label_0x292c10;
    r4 = DYMsg(self, @selector(current));
    r5 = DYMsg(r4, @selector(mutableCopy));
    r6 = DYMsg(updateSeed, @selector(objectForKeyedSubscript:), @"uid");
    r7 = hook_or_fn_0x295c5c(r6, v30, @"uid");
    if (!(r7 & 1)) goto label_0x292b64;
    r8 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"uid");
    r9 = hook_or_fn_0x295c5c(r8, v30, @"uid");
    if (!r9) goto label_0x292b60;
    r10 = DYMsg(updateSeed, @selector(objectForKeyedSubscript:), @"uid");
    r11 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"uid");
    r12 = DYMsg(r10, @selector(isEqual:), r11);
    if ((r12 & 1)) goto label_0x292b68;
    r13 = DYMsg(r5, @selector(removeObjectsForKeys:), @[@"fanClubTotal", @"clubChecked", @"clubScope", @"fanClubError", @"fanClubLoading", @"fanClubGuest"]);
    goto label_0x292b68;

label_0x292b68: ;
    r14 = hook_or_fn_0x2963a0(r5, updateSeed, @[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"]);
    r15 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"checked");
    if (r15) goto label_0x292ba8;
    r16 = hook_or_fn_0x2963a0(r5, updateSeed, @[@"online", @"likes", @"total", @"newFollowers"]);
    r17 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"uid");
    r18 = hook_or_fn_0x295c5c(r17, updateSeed, @"uid");
    if (!r18) goto label_0x292bdc;
    r19 = DYMsg(r5, @selector(objectForKeyedSubscript:), @"uid");
    goto label_0x292bec;

label_0x292bdc: ;
    r20 = DYMsg(self, @selector(room));

label_0x292bec: ;
    r21 = DYMsg(r5, @selector(setObject:forKeyedSubscript:), v0, @"key");
    r22 = DYMsg(self, @selector(setCurrent:), r5);

label_0x292c10: ;
    return;

label_0x292b60: ;
label_0x292b64: ;
label_0x292ba8: ;
    return;
}

// [0x292c1c..0x292d58]
- (void)applyPK:(id)applyPK room:(id)room {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0;
    r1 = DYMsg(room, @selector(length));
    if (!r1) goto label_0x292d48;
    r2 = DYMsg(self, @selector(current));
    r3 = (DYVal(&local_0x0[0x10]))(&local_0x0, r2, applyPK, room);
    r4 = DYMsg(self, @selector(setCurrent:), r3);

label_0x292cac: ;
    r5 = DYMsg(self, @selector(rankRows));
    r6 = DYMsg(r5, @selector(count));
    if (0 >= r6) goto label_0x292d34;
    r7 = DYMsg(self, @selector(rankRows));
    r8 = DYMsg(r7, @selector(objectAtIndexedSubscript:), 0);
    r9 = (DYVal(&local_0x0[0x10]))(&local_0x0, r8, 0);
    r10 = DYMsg(self, @selector(rankRows));
    r11 = DYMsg(r10, @selector(setObject:atIndexedSubscript:), r9, 0);
    goto label_0x292cac;
    r12 = DYMsg(self, @selector(publish:), 0);
    return;

label_0x292d34: ;
label_0x292d48: ;
    return;
}

// [0x292d58..0x292f18]
- (void)applyClub:(id)applyClub {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(applyClub, @selector(objectForKeyedSubscript:), @"room");
    r2 = hook_or_fn_0x2a1c1c(r1, v30, @"room");
    r3 = DYMsg(applyClub, @selector(objectForKeyedSubscript:), @"uid");
    r4 = hook_or_fn_0x2a1c1c(r3, v30, @"uid");
    if (!r2) goto label_0x292f04;
    if (!r4) goto label_0x292f04;
    r5 = DYMsg(self, @selector(current));
    r6 = (DYVal(&local_0x8[0x10]))(&local_0x8, r5, @"uid");
    r7 = DYMsg(self, @selector(setCurrent:), r6);
    r8 = DYMsg(self, @selector(current));

label_0x292e50: ;
    r9 = DYMsg(self, @selector(rankRows));
    r10 = DYMsg(r9, @selector(count));
    if (0 >= r10) goto label_0x292ee4;
    r11 = DYMsg(self, @selector(rankRows));
    r12 = DYMsg(r11, @selector(objectAtIndexedSubscript:), 0);
    r13 = (DYVal(&local_0x8[0x10]))(&local_0x8, r12, 0);
    r14 = DYMsg(self, @selector(rankRows));
    r15 = DYMsg(r14, @selector(setObject:atIndexedSubscript:), r13, 0);
    goto label_0x292e50;

label_0x292ee4: ;
    if (!((r5 != r8) & 1)) goto label_0x292ef0;
    r16 = DYMsg(self, @selector(publish:), 0);
    return;

label_0x292ef0: ;
label_0x292f04: ;
    return;
}

// [0x292f18..0x292fc8]
- (void)finish:(id)finish {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(setRankLoading:), 0);
    r2 = DYMsg(self, @selector(setLoadingSec:), 0);
    r3 = DYMsg(self, @selector(setBusy:), 0);
    r4 = DYMsg(self, @selector(setQueue:), 0);
    r5 = DYMsg(self, @selector(setReader:), 0);
    r6 = DYMsg(self, @selector(setStatus:), finish);
    r7 = DYMsg(self, @selector(publish:), 0);
    r8 = DYMsg(self, @selector(joinedReply));
    if (!r8) goto label_0x292fb0;
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r10 = DYMsg(self, @selector(completeJoin:), r9);
    if (stack_chk_guard != stack_chk_guard) goto label_0x292fc4;
    return;

label_0x292fc4: ;

label_0x292fb0: ;
    return;
}

// [0x292fc8..0x293018]
- (void)completeJoin:(id)completeJoin {
    DYVal r1, r2, r3;
    r1 = DYMsg(self, @selector(joinedReply));
    r2 = DYMsg(self, @selector(setJoinedReply:), 0);
    r3 = DYMsg(self, @selector(setJoinedSec:), 0);
    if (!r1) goto label_0x293008;
    (r1[0x10])(r1, completeJoin, 0);
    return;
    return;

label_0x293008: ;
    return;
}

// [0x293018..0x293198]
- (BOOL)joinRoom:(id)joinRoom reply:(id /* block */)reply {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYMsg(self, @selector(busy));
    if (!r1) goto label_0x29311c;
    r2 = DYMsg(joinRoom, @selector(length));
    if (!reply) goto label_0x293184;
    if (!r2) goto label_0x293184;
    r3 = DYMsg(self, @selector(queue));
    if (!r3) goto label_0x293084;
    r4 = DYMsg(self, @selector(queue));
    r5 = DYMsg(r4, @selector(indexOfObject:), joinRoom);
    goto label_0x293088;

label_0x293084: ;
    r6 = DYMsg(self, @selector(loadingSec));
    r7 = DYMsg(joinRoom, @selector(isEqual:), r6);
    if (!r7) goto label_0x2930b8;
    if (9223372036854775807 != 9223372036854775807) goto label_0x293124;
    goto label_0x293170;

label_0x2930b8: ;
    r8 = DYMsg(self, @selector(rankLoading));
    if (!(r8 & 1)) goto label_0x293104;
    r9 = DYMsg(self, @selector(current));
    r10 = DYMsg(r9, @selector(objectForKeyedSubscript:), @"sec");
    r11 = DYMsg(joinRoom, @selector(isEqual:), r10);
    if ((r11 & 1)) goto label_0x2930ac;
    goto label_0x293108;
    if (9223372036854775807 == 9223372036854775807) goto label_0x29311c;
    r12 = DYMsg(self, @selector(index));
    if (9223372036854775807 >= r12) goto label_0x293124;

label_0x29311c: ;
    goto label_0x293184;
    r13 = DYMsg(self, @selector(index));
    if (0 ls (r13 + 1)) goto label_0x293170;
    r14 = DYMsg(self, @selector(queue));
    r15 = DYMsg(r14, @selector(mutableCopy));
    r16 = DYMsg(r15, @selector(removeObjectAtIndex:), 0);
    r17 = DYMsg(self, @selector(index));
    r18 = DYMsg(r15, @selector(insertObject:atIndex:), joinRoom, (r17 + 1));
    r19 = DYMsg(self, @selector(setQueue:), r15);
    r20 = DYMsg(self, @selector(setJoinedSec:), joinRoom);
    r21 = DYMsg(self, @selector(setJoinedReply:), reply);
    return 1;

label_0x293088: ;
label_0x2930ac: ;
label_0x293104: ;
label_0x293108: ;
label_0x293124: ;
label_0x293170: ;
label_0x293184: ;
    return (BOOL)DYVal();
}

// [0x293198..0x2931e4]
- (void)cancel {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(cancelHot));
    r2 = DYMsg(self, @selector(generation));
    r3 = DYMsg(self, @selector(setGeneration:), (r2 + 1));
    r4 = DYMsg(self, @selector(setAwaitingIdentity:), 0);
    r5 = DYMsg(self, @selector(busy));
    if (!r5) goto label_0x2931dc;
    DYMsg(self, @selector(finish:), @"更新已暂停，已取得的数据仍保留");
    return;

label_0x2931dc: ;
    return;
}

// [0x2931e4..0x29322c]
- (void)cancelHot {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(hotGeneration));
    r2 = DYMsg(self, @selector(setHotGeneration:), (r1 + 1));
    r3 = DYMsg(self, @selector(hotPending));
    if (!r3) goto label_0x293224;
    r4 = DYMsg(self, @selector(setHotPending:), 0);
    DYMsg(self, @selector(publish:), 0);
    return;

label_0x293224: ;
    return;
}

// [0x29322c..0x293258]
- (BOOL)accept:(NSUInteger)accept {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(self, @selector(busy));
    if (!r1) goto label_0x293250;
    r2 = DYMsg(self, @selector(generation));

label_0x293250: ;
    return v0;
}

// [0x293258..0x29346c]
- (void)applyRoom:(id)applyRoom error:(id)error sec:(id)sec {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x38, local_0x40;
    DYVal stack_chk_guard, v0;
    r1 = DYMsg(self, @selector(current));
    r2 = hook_or_fn_0x29571c(r1, sec, applyRoom, error);
    if (!r2) goto label_0x29330c;
    r3 = DYMsg(self, @selector(current));
    r4 = (DYVal(&local_0x0[0x10]))(&local_0x0, r3, 1, error);
    r5 = DYMsg(self, @selector(setCurrent:), r4);

label_0x29330c: ;

label_0x293310: ;
    r6 = DYMsg(self, @selector(rankRows));
    r7 = DYMsg(r6, @selector(count));
    if (0 >= r7) goto label_0x2933d0;
    r8 = DYMsg(self, @selector(rankRows));
    r9 = DYMsg(r8, @selector(objectAtIndexedSubscript:), 0);
    r10 = hook_or_fn_0x29571c(r9, sec, 0);
    if (!r10) goto label_0x2933c8;
    r11 = DYMsg(self, @selector(rankRows));
    r12 = DYMsg(r11, @selector(objectAtIndexedSubscript:), 0);
    r13 = (DYVal(&local_0x0[0x10]))(&local_0x0, r12, 0);
    r14 = DYMsg(self, @selector(rankRows));
    r15 = DYMsg(r14, @selector(setObject:atIndexedSubscript:), r13, 0);

label_0x2933c8: ;
    goto label_0x293310;

label_0x2933d0: ;
    r16 = DYMsg(v0, @selector(joinedSec));
    r17 = DYMsg(r16, @selector(isEqual:), sec);
    if (!(r17 & 1)) goto label_0x293440;
    if (!error) goto label_0x293428;
    r18 = DYMsg(error, @selector(localizedDescription));
    r19 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x40, &local_0x38, 1);
    goto label_0x29342c;

label_0x293428: ;
    r20 = DYMsg(self, @selector(completeJoin:), applyRoom);
    if (!error) goto label_0x293440;
    if (stack_chk_guard != stack_chk_guard) goto label_0x293468;
    return;

label_0x293468: ;

label_0x29342c: ;
label_0x293440: ;
    return;
}

// [0x29346c..0x293da4]
- (BOOL)applyRanks:(id)applyRanks {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108;
    DYVal local_0x138, local_0x140, local_0x148, local_0x150, local_0x170, local_0x190, local_0x210, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x2a2298(applyRanks, v30, applyRanks);
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r3 = DYMsg(self, @selector(rankRows));
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (!r4) goto label_0x293530;

label_0x2934e0: ;

label_0x2934e4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2934f4;
    r5 = DYCallSDK(objc_enumerationMutation, r3);

label_0x2934f4: ;
    r6 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"key");
    r7 = DYMsg(r2, @selector(setObject:forKeyedSubscript:), v8[0], r6);
    if ((0 + 1) < r4) goto label_0x2934e4;
    r8 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0xf0, (v29 - 0xe0), 16);
    if (r8) goto label_0x2934e0;
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r10 = DYMsg(self, @selector(current));
    r11 = DYMsg(r10, @selector(mutableCopy));
    r12 = DYMsg(r11, @selector(removeObjectsForKeys:), @[@"rank", @"popularity", @"popularityReading", @"help", @"rankNeedsLogin"]);
    r13 = DYMsg(applyRanks, @selector(objectForKeyedSubscript:), @"data");
    r14 = hook_or_fn_0x2a1934(r13, @"data", (v29 - 0xe0));
    r15 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"owner_rank");
    r16 = hook_or_fn_0x2a1934(r15, @"owner_rank", (v29 - 0xe0));
    r17 = DYMsg(r16, @selector(count));
    if (r17) goto label_0x2935fc;
    r18 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"anchor_info");
    r19 = hook_or_fn_0x2a1934(r18, @"anchor_info", (v29 - 0xe0));

label_0x2935fc: ;
    r20 = DYMsg(r19, @selector(objectForKeyedSubscript:), @"user");
    r21 = hook_or_fn_0x2a1c74(r20, @"user");
    if (r17) goto label_0x293634;
    r22 = hook_or_fn_0x296290(r11, r21, @"user");
    if (!r22) goto label_0x2936a0;
    r23 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"room");
    r24 = hook_or_fn_0x295c5c(r23, r21, @"room");
    if (!(r24 & 1)) goto label_0x2936a8;
    r25 = DYMsg(r21, @selector(objectForKeyedSubscript:), @"room");
    r26 = DYMsg(self, @selector(room));
    r27 = DYMsg(r25, @selector(isEqual:), r26);
    if (r27) goto label_0x2936ac;

label_0x2936a0: ;
    goto label_0x2936c0;

label_0x2936ac: ;
    r28 = hook_or_fn_0x2963a0(r11, r21, @[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"]);
    r29 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x210, 16);
    if (!r29) goto label_0x293b04;

label_0x2936f0: ;

label_0x2936f4: ;
    if ((*DYVal(v8)) == (*1)) goto label_0x293704;
    r30 = DYCallSDK(objc_enumerationMutation, r1);

label_0x293704: ;
    r31 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"key");
    r32 = DYMsg(r2, @selector(objectForKeyedSubscript:), r31);
    r33 = DYMsg(v8[0], @selector(mutableCopy));
    r34 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"room");
    r35 = hook_or_fn_0x295c5c(r34, @"room");
    if (!r35) goto label_0x2937a8;
    r36 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"room");
    r37 = DYMsg(r32, @selector(objectForKeyedSubscript:), @"room");
    r38 = DYMsg(r36, @selector(isEqual:), r37);
    goto label_0x2937ac;

label_0x2937a8: ;
    if (!r32) goto label_0x29393c;
    r39 = hook_or_fn_0x296290(v8[0], r32);
    if (!r39) goto label_0x29393c;
    r40 = DYMsg(@[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x190, 16);
    if (!r40) goto label_0x29385c;

label_0x2937d8: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2937e8;
    r41 = DYCallSDK(objc_enumerationMutation, @[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"]);

label_0x2937e8: ;
    r42 = DYMsg(r33, @selector(objectForKeyedSubscript:), v8[0]);
    r43 = hook_or_fn_0x295c5c(r42, v8[0]);
    if ((r43 & 1)) goto label_0x293840;
    r44 = DYMsg(r32, @selector(objectForKeyedSubscript:), v8[0]);
    r45 = hook_or_fn_0x295c5c(r44, v8[0]);
    if (!r45) goto label_0x293844;
    r46 = DYMsg(r32, @selector(objectForKeyedSubscript:), v8[0]);
    r47 = DYMsg(r33, @selector(setObject:forKeyedSubscript:), r46, v8[0]);
    if ((0 + 1) < r40) goto label_0x2937dc;
    r48 = DYMsg(@[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"], @selector(countByEnumeratingWithState:objects:count:), &local_0x70, &local_0x190, 16);
    if (r48) goto label_0x2937d8;

label_0x29385c: ;
    if ((0 & 1)) goto label_0x29393c;
    r49 = hook_or_fn_0x2963a0(r33, r32, @[@"online", @"total", @"likes", @"live", @"checked", @"error", @"roomNeedsLogin", @"roomOwnerUID", @"roomOwnerSec", @"pkActive", @"pkChecked"]);
    r50 = DYMsg(r33, @selector(objectForKeyedSubscript:), @"newFollowers");
    r51 = hook_or_fn_0x295c5c(r50, r32, @"newFollowers");
    if ((r51 & 1)) goto label_0x2938a4;
    r52 = hook_or_fn_0x2963a0(r33, r32, @[@"newFollowers"]);

label_0x2938a4: ;
    r53 = DYMsg(r33, @selector(objectForKeyedSubscript:), @"room");
    r54 = hook_or_fn_0x295c5c(r53, @"room");
    if (!r54) goto label_0x2938cc;
    goto label_0x293900;

label_0x2938cc: ;
    r55 = DYMsg(r32, @selector(objectForKeyedSubscript:), @"checked");
    if (!r55) goto label_0x293900;
    r56 = hook_or_fn_0x2963a0(r33, r32, @[@"room"]);
    r57 = DYMsg(r33, @selector(objectForKeyedSubscript:), @"room");
    r58 = DYMsg(r32, @selector(objectForKeyedSubscript:), @"room");
    r59 = DYMsg(r57, @selector(isEqual:), r58);
    if (!r59) goto label_0x29393c;
    r60 = hook_or_fn_0x296454(r33, r32, r58);

label_0x29393c: ;
    r61 = hook_or_fn_0x296290(r11, r33);
    if (!r61) goto label_0x293ad4;
    r62 = DYMsg(r33, @selector(objectForKeyedSubscript:), @"room");
    r63 = hook_or_fn_0x295c5c(r62, r33, @"room");
    if (!(r63 & 1)) goto label_0x2939ac;
    r64 = DYMsg(r33, @selector(objectForKeyedSubscript:), @"room");
    r65 = DYMsg((*DYVal(v8)), @selector(room));
    r66 = DYMsg(r64, @selector(isEqual:), r65);
    if (r66) goto label_0x2939b0;
    goto label_0x293ad4;
    r67 = hook_or_fn_0x2963a0(r11, r33, @[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"]);
    r68 = hook_or_fn_0x2963a0(r11, r33, @[@"rank", @"popularity", @"help"]);
    r69 = DYMsg(r33, @selector(objectForKeyedSubscript:), @"popularityReading");
    r70 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), r69, @"popularityReading");
    r71 = DYMsg(r33, @selector(objectForKeyedSubscript:), @"room");
    r72 = hook_or_fn_0x295c5c(r71, r33, @"room", @"popularityReading");
    if (!(r72 & 1)) goto label_0x293a80;
    r73 = DYMsg(r33, @selector(objectForKeyedSubscript:), @"room");
    r74 = DYMsg((*DYVal(v8)), @selector(room));
    r75 = DYMsg(r73, @selector(isEqual:), r74);
    if (!r75) goto label_0x293a88;
    r76 = DYMsg(r33, @selector(objectForKeyedSubscript:), @"checked");
    if (r76) goto label_0x293a9c;
    r77 = hook_or_fn_0x2963a0(r33, r11, @[@"online", @"total", @"likes", @"live", @"checked", @"error", @"roomNeedsLogin", @"roomOwnerUID", @"roomOwnerSec", @"pkActive", @"pkChecked"], @"popularityReading");
    goto label_0x293a9c;
    goto label_0x293a9c;
    r78 = DYMsg(r33, @selector(objectForKeyedSubscript:), @"room");
    r79 = DYMsg((*DYVal(v8)), @selector(room));
    r80 = DYMsg(r78, @selector(isEqual:), r79);
    if (!r80) goto label_0x293ad4;
    r81 = hook_or_fn_0x296454(r33, r11, r79, @"popularityReading");
    r82 = DYMsg((0 + 1), @selector(addObject:), r33);
    if ((0 + 1) < r29) goto label_0x2936f4;
    r83 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0xb0, &local_0x210, 16);
    if (r83) goto label_0x2936f0;
    r84 = DYMsg(r16, @selector(count));
    if ((((r84 != 0) ? 1 : (0 + 1)) & 1)) goto label_0x293cc4;
    r85 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x138, 1);
    r86 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x148, &local_0x140, 1);
    r87 = DYMsg((0 + 1), @selector(objectForKeyedSubscript:), @"dy778_authenticated");
    r88 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x170, &local_0x150, 4);
    r89 = hook_or_fn_0x2a2298(r88, r11, &local_0x170, &local_0x150);
    r90 = DYMsg(r89, @selector(firstObject));
    r91 = hook_or_fn_0x2963a0(r11, r90, @[@"rank", @"popularity", @"popularityReading", @"help"], &local_0x150);
    r92 = DYMsg(r14, @selector(objectForKeyedSubscript:), @"owner_rank_extra");
    r93 = hook_or_fn_0x2a1934(r92, r90, @"owner_rank_extra", &local_0x150);
    r94 = DYMsg(r93, @selector(objectForKeyedSubscript:), @"nickname_right_script");
    r95 = hook_or_fn_0x2a18cc(r94, r90, @"nickname_right_script", &local_0x150);
    r96 = DYMsg(r95, @selector(length));
    if (!r96) goto label_0x293cb0;
    r97 = DYMsg(r11, @selector(setObject:forKeyedSubscript:), r95, @"help");

label_0x293cc4: ;
    r98 = DYMsg(r9, @selector(valueForKey:), @"key");
    r99 = DYMsg(self, @selector(rankRows));
    r100 = DYMsg(r99, @selector(valueForKey:), @"key");
    r101 = DYMsg(r98, @selector(isEqual:), r100);
    r102 = DYMsg(self, @selector(setCurrent:), r11);
    r103 = DYMsg(self, @selector(setRankRows:), r9);
    r104 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r105 = DYMsg(self, @selector(setRankTime:), r104);
    r106 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r107 = DYMsg(r106, @selector(timeIntervalSince1970));
    r108 = DYMsg(self, @selector(setDisplayHour:), r104);
    if (stack_chk_guard != v8) goto label_0x293da0;
    return (0 + 1);

label_0x293da0: ;

label_0x293530: ;
label_0x293634: ;
label_0x2936a8: ;
label_0x2936c0: ;
label_0x2937ac: ;
label_0x2937dc: ;
label_0x293840: ;
label_0x293844: ;
label_0x293900: ;
label_0x2939ac: ;
label_0x2939b0: ;
label_0x293a80: ;
label_0x293a88: ;
label_0x293a9c: ;
label_0x293ad4: ;
label_0x293b04: ;
label_0x293cb0: ;
    return (BOOL)DYVal();
}

// [0x293da4..0x293f00]
- (void)expireHour {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r2 = DYMsg(r1, @selector(timeIntervalSince1970));
    r3 = DYMsg(self, @selector(displayHour));
    if (!r3) goto label_0x293dfc;
    r4 = DYMsg(self, @selector(displayHour));
    if (r4 != r1) goto label_0x293e04;

label_0x293dfc: ;
    return;
    r5 = DYMsg(self, @selector(setDisplayHour:), r1);
    r6 = DYMsg(self, @selector(setHotTimestamp:), 0);
    r7 = DYMsg(self, @selector(setHotAccepted:), 0);
    r8 = DYMsg(self, @selector(setRankTime:), 0);
    r9 = DYMsg(self, @selector(current));
    r10 = DYMsg(r9, @selector(mutableCopy));
    r11 = DYMsg(r10, @selector(removeObjectsForKeys:), @[@"rank", @"popularity", @"popularityReading", @"help", @"updated_at", @"rankNeedsLogin", @"hotUnavailable"]);
    r12 = DYMsg(self, @selector(setCurrent:), r10);

label_0x293e60: ;
    r13 = DYMsg(self, @selector(rankRows));
    r14 = DYMsg(r13, @selector(count));
    if (0 >= r14) goto label_0x293ee0;
    r15 = DYMsg(self, @selector(rankRows));
    r16 = DYMsg(r15, @selector(objectAtIndexedSubscript:), 0);
    r17 = DYMsg(r16, @selector(mutableCopy));
    r18 = DYMsg(r17, @selector(removeObjectsForKeys:), @[@"rank", @"popularity", @"popularityReading", @"help", @"updated_at", @"rankNeedsLogin", @"hotUnavailable"]);
    r19 = DYMsg(self, @selector(rankRows));
    r20 = DYMsg(r19, @selector(setObject:atIndexedSubscript:), r17, 0);
    goto label_0x293e60;

label_0x293ee0: ;
    r21 = DYMsg(self, @selector(setStatus:), @"新一小时已开始，正在更新人气");
    r22 = DYMsg(self, @selector(publish:), 0);
    return;

label_0x293e04: ;
    return;
}

// [0x293f00..0x2946d4]
- (BOOL)applyHot:(id)applyHot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98;
    DYVal local_0x100, local_0x140, local_0x180, local_0x200, local_0x280, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v30, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = DYMsg(applyHot, @selector(objectForKeyedSubscript:), @"data");
    r2 = hook_or_fn_0x2a1934(r1, v30, @"data");
    r3 = DYMsg(applyHot, @selector(objectForKeyedSubscript:), @"dy778_source");
    r4 = DYMsg(r3, @selector(isEqual:), @"hot");
    if (!(r4 & 1)) goto label_0x294178;
    r5 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"ranks");
    r6 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r7 = DYCallSDK(objc_opt_isKindOfClass, r5, r6, @"ranks");
    if (!(r7 & 1)) goto label_0x29417c;
    r8 = DYMsg(r2, @selector(objectForKeyedSubscript:), @"updated_at");
    r9 = hook_or_fn_0x2a19ac(r8, r6, @"updated_at");
    r10 = DYMsg(r9, @selector(UTF8String));
    r11 = DYCallSDK(strtoull, r10, 0, 10);
    r12 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r13 = DYMsg(r12, @selector(timeIntervalSince1970));
    if (!r11) goto label_0x294180;
    if (0xe10 > r9) goto label_0x294180;
    r14 = DYMsg(self, @selector(hotTimestamp));
    if (r11 < r14) goto label_0x29417c;
    r15 = hook_or_fn_0x2a2298(applyHot, 0, 10);
    r16 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r17 = DYMsg(self, @selector(rankRows));
    r18 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xf0), 16);
    if (!r18) goto label_0x2940e8;

label_0x294094: ;

label_0x294098: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2940a8;
    r19 = DYCallSDK(objc_enumerationMutation, r17);

label_0x2940a8: ;
    r20 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"key");
    r21 = DYMsg(r16, @selector(setObject:forKeyedSubscript:), v8[0], r20);
    if ((0 + 1) < r18) goto label_0x294098;
    r22 = DYMsg(r17, @selector(countByEnumeratingWithState:objects:count:), &local_0x140, (v29 - 0xf0), 16);
    if (r22) goto label_0x294094;
    r23 = DYMsg(self, @selector(current));
    r24 = DYMsg(r23, @selector(mutableCopy));
    r25 = DYMsg(self, @selector(displayHour));
    if (r25 != r9) goto label_0x2941a4;
    r26 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"hotUnavailable");
    r27 = DYMsg(r26, @selector(boolValue));
    if (!(r27 & 1)) goto label_0x2941a0;
    r28 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"updated_at");
    r29 = hook_or_fn_0x295c5c(r28, @"updated_at", (v29 - 0xf0));
    if (!(r29 & 1)) goto label_0x2941b4;
    goto label_0x2941bc;

label_0x29417c: ;
    if (stack_chk_guard != v8) goto label_0x2946d0;
    return 0;

label_0x2941a4: ;
    goto label_0x2941c0;
    r30 = DYMsg(r24, @selector(copy));

label_0x2941bc: ;

label_0x2941c0: ;
    r31 = DYMsg(r24, @selector(removeObjectsForKeys:), @[@"rank", @"popularity", @"popularityReading", @"rankNeedsLogin", @"updated_at", @"hotUnavailable"]);
    r32 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r33 = DYMsg(objc_getClass("NSMutableSet"), @selector(new));
    r34 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x280, 16);
    if (!r34) goto label_0x2945b8;

label_0x29422c: ;

label_0x294234: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x294244;
    r35 = DYCallSDK(objc_enumerationMutation, r15);

label_0x294244: ;
    r36 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"room");
    r37 = DYMsg(r36, @selector(length));
    if (!r37) goto label_0x294598;
    r38 = DYMsg(r33, @selector(containsObject:), r36);
    if ((r38 & 1)) goto label_0x294598;
    r39 = DYMsg(r33, @selector(addObject:), r36);
    r40 = DYMsg(v8[0], @selector(mutableCopy));
    r41 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"key");
    r42 = DYMsg(r16, @selector(objectForKeyedSubscript:), r41);
    r43 = hook_or_fn_0x296290(r40, r42, r41);
    if (!r43) goto label_0x29449c;
    r44 = DYMsg(r42, @selector(objectForKeyedSubscript:), @"room");
    r45 = DYMsg(r36, @selector(isEqual:), r44);
    if (!r45) goto label_0x29449c;
    r46 = hook_or_fn_0x296454(r40, r42, r44);
    r47 = DYMsg(@[@"total", @"likes", @"newFollowers", @"checked", @"help", @"pkActive", @"pkChecked"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x200, 16);
    if (!r47) goto label_0x2943a0;

label_0x294308: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x294320;
    r48 = DYCallSDK(objc_enumerationMutation, @[@"total", @"likes", @"newFollowers", @"checked", @"help", @"pkActive", @"pkChecked"]);

label_0x294320: ;
    r49 = DYMsg(r40, @selector(objectForKeyedSubscript:), v8[0]);
    r50 = hook_or_fn_0x295c5c(r49, v8[0]);
    if ((r50 & 1)) goto label_0x29437c;
    r51 = DYMsg(r42, @selector(objectForKeyedSubscript:), v8[0]);
    r52 = hook_or_fn_0x295c5c(r51, v8[0]);
    if (!r52) goto label_0x294380;
    r53 = DYMsg(r42, @selector(objectForKeyedSubscript:), v8[0]);
    r54 = DYMsg(r40, @selector(setObject:forKeyedSubscript:), r53, v8[0]);
    if ((0 + 1) < r47) goto label_0x29430c;
    r55 = DYMsg(@[@"total", @"likes", @"newFollowers", @"checked", @"help", @"pkActive", @"pkChecked"], @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x200, 16);
    if (r55) goto label_0x294308;
    r56 = DYMsg(@[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (!r56) goto label_0x294438;

label_0x2943b4: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2943c4;
    r57 = DYCallSDK(objc_enumerationMutation, @[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"]);

label_0x2943c4: ;
    r58 = DYMsg(r40, @selector(objectForKeyedSubscript:), v8[0]);
    r59 = hook_or_fn_0x295c5c(r58, v8[0]);
    if ((r59 & 1)) goto label_0x294420;
    r60 = DYMsg(r42, @selector(objectForKeyedSubscript:), v8[0]);
    r61 = hook_or_fn_0x295c5c(r60, v8[0]);
    if (!r61) goto label_0x294424;
    r62 = DYMsg(r42, @selector(objectForKeyedSubscript:), v8[0]);
    r63 = DYMsg(r40, @selector(setObject:forKeyedSubscript:), r62, v8[0]);
    if ((0 + 1) < r56) goto label_0x2943b8;
    r64 = DYMsg(@[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"], @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x180, 16);
    if (r64) goto label_0x2943b4;

label_0x294438: ;
    r65 = DYMsg(r42, @selector(objectForKeyedSubscript:), @"pkChecked");
    r66 = DYMsg(r65, @selector(doubleValue));
    r67 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"pkChecked");
    r68 = DYMsg(r67, @selector(doubleValue));
    if (d8 <= d9) goto label_0x29449c;
    r69 = hook_or_fn_0x2963a0(r40, r42, @[@"pkActive", @"pkChecked"]);

label_0x29449c: ;
    r70 = DYMsg(self, @selector(room));
    r71 = DYMsg(r36, @selector(isEqual:), r70);
    if (!r71) goto label_0x2944f4;
    r72 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"uid");
    r73 = hook_or_fn_0x295c5c(r72, @"uid");
    if (!r73) goto label_0x2944fc;
    r74 = hook_or_fn_0x296290(r24, r40, @"uid");
    if ((r74 & 1)) goto label_0x294508;
    goto label_0x294578;

label_0x2944f4: ;
    goto label_0x294574;
    r75 = hook_or_fn_0x296454(r40, r24);
    r76 = hook_or_fn_0x2963a0(r24, r40, @[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"]);
    r77 = hook_or_fn_0x2963a0(r24, r40, @[@"online", @"total", @"likes", @"newFollowers", @"help", @"rank", @"popularity", @"popularityReading", @"roomOwnerUID", @"roomOwnerSec", @"live", @"updated_at", /* +2 more */]);
    r78 = DYMsg(r40, @selector(objectForKeyedSubscript:), @"key");
    r79 = DYMsg(r24, @selector(setObject:forKeyedSubscript:), r78, @"key");
    r80 = DYMsg(self, @selector(room));
    r81 = DYMsg(r24, @selector(setObject:forKeyedSubscript:), r80, @"room");
    r82 = DYMsg(@"pkChecked", @selector(addObject:), r40);
    if ((0 + 1) < r34) goto label_0x294234;
    r83 = DYMsg(r67, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, &local_0x280, 16);
    if (r83) goto label_0x29422c;
    if (!r30) goto label_0x2945f4;
    r84 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"updated_at");
    r85 = hook_or_fn_0x295c5c(r84, r40, @"updated_at", &local_0x280);
    if ((r85 & 1)) goto label_0x2945f4;
    r86 = hook_or_fn_0x2963a0(r24, r30, @[@"rank", @"popularity", @"popularityReading", @"hotUnavailable"], &local_0x280);

label_0x2945f4: ;
    r87 = DYMsg(r32, @selector(valueForKey:), @"key");
    r88 = DYMsg(self, @selector(rankRows));
    r89 = DYMsg(r88, @selector(valueForKey:), @"key");
    r90 = DYMsg(r87, @selector(isEqual:), r89);
    r91 = DYMsg(self, @selector(setCurrent:), r24);
    r92 = DYMsg(self, @selector(setRankRows:), r32);
    r93 = DYMsg(self, @selector(setHotTimestamp:), r11);
    r94 = DYMsg(self, @selector(setDisplayHour:), r9);
    r95 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), r9);
    r96 = DYMsg(self, @selector(setRankTime:), r95);
    r97 = DYMsg(self, @selector(setHotAccepted:), 1);
    r98 = DYMsg(self, @selector(publish:), 1);
    goto label_0x294180;

label_0x2946d0: ;

label_0x2940e8: ;
label_0x294178: ;
label_0x294180: ;
label_0x2941a0: ;
label_0x2941b4: ;
label_0x29430c: ;
label_0x29437c: ;
label_0x294380: ;
label_0x2943a0: ;
label_0x2943b8: ;
label_0x294420: ;
label_0x294424: ;
label_0x2944fc: ;
label_0x294508: ;
label_0x294574: ;
label_0x294578: ;
label_0x294598: ;
label_0x2945b8: ;
    return (BOOL)DYVal();
}

// [0x2946d4..0x294a38]
- (BOOL)applyRanksPreservingHot:(id)applyRanksPreservingHot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v0, v19, v8;
    r1 = DYMsg(self, @selector(hotTimestamp));
    if (!r1) goto label_0x294974;
    r2 = DYMsg(self, @selector(displayHour));
    r3 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r4 = DYMsg(r3, @selector(timeIntervalSince1970));
    if (r2 != v19) goto label_0x294974;
    r5 = DYMsg(self, @selector(rankRows));
    r6 = DYMsg(r5, @selector(copy));
    r7 = DYMsg(self, @selector(rankTime));
    r8 = DYMsg(self, @selector(current));
    r9 = DYMsg(self, @selector(applyRanks:), applyRanksPreservingHot);
    r10 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r11 = DYMsg(self, @selector(rankRows));
    r12 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (!r12) goto label_0x294800;

label_0x2947b4: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2947c4;
    r13 = DYCallSDK(objc_enumerationMutation, r11);

label_0x2947c4: ;
    r14 = DYMsg(v8[0], @selector(objectForKeyedSubscript:), @"key");
    r15 = DYMsg(r10, @selector(setObject:forKeyedSubscript:), v8[0], r14);
    if ((0 + 1) < r12) goto label_0x2947b8;
    r16 = DYMsg(r11, @selector(countByEnumeratingWithState:objects:count:), &local_0x30, &local_0x70, 16);
    if (r16) goto label_0x2947b4;
    r17 = DYMsg(r6, @selector(mutableCopy));
    r18 = DYMsg(self, @selector(setRankRows:), r17);
    r19 = DYMsg(self, @selector(setRankTime:), r7);

label_0x294838: ;
    r20 = DYMsg(self, @selector(rankRows));
    r21 = DYMsg(r20, @selector(count));
    if (0 >= r21) goto label_0x294984;
    r22 = DYMsg(self, @selector(rankRows));
    r23 = DYMsg(r22, @selector(objectAtIndexedSubscript:), 0);
    r24 = DYMsg(r23, @selector(mutableCopy));
    r25 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"key");
    r26 = DYMsg(r10, @selector(objectForKeyedSubscript:), r25);
    r27 = hook_or_fn_0x296290(r24, r26, r25);
    if (!r27) goto label_0x294948;
    r28 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"room");
    r29 = hook_or_fn_0x295c5c(r28, r26, @"room");
    if (!(r29 & 1)) goto label_0x294934;
    r30 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"room");
    r31 = DYMsg(r24, @selector(objectForKeyedSubscript:), @"room");
    r32 = DYMsg(r30, @selector(isEqual:), r31);
    if (r32) goto label_0x294938;
    goto label_0x294948;
    r33 = hook_or_fn_0x2963a0(r24, r26, @[@"help"]);

label_0x294948: ;
    r34 = DYMsg(self, @selector(rankRows));
    r35 = DYMsg(r34, @selector(setObject:atIndexedSubscript:), r24, 0);
    goto label_0x294838;
    r36 = DYMsg(self, @selector(applyRanks:), r28);
    goto label_0x294a10;

label_0x294984: ;
    r37 = DYMsg(v0, @selector(current));
    r38 = DYMsg(r37, @selector(mutableCopy));
    r39 = DYMsg(r34, @selector(objectForKeyedSubscript:), @"updated_at");
    r40 = hook_or_fn_0x295c5c(r39, @"updated_at");
    if (!(r40 & 1)) goto label_0x2949dc;
    r41 = hook_or_fn_0x2963a0(r38, r34, @[@"rank", @"popularity", @"popularityReading", @"updated_at"]);
    r42 = DYMsg(r38, @selector(removeObjectForKey:), @"hotUnavailable");
    goto label_0x2949ec;
    r43 = DYMsg(r38, @selector(setObject:forKeyedSubscript:), kCFBooleanTrue, @"hotUnavailable");

label_0x2949ec: ;
    r44 = DYMsg(r36, @selector(setCurrent:), r38);
    if (stack_chk_guard != v8) goto label_0x294a34;
    return 0;

label_0x294a34: ;

label_0x2947b8: ;
label_0x294800: ;
label_0x294934: ;
label_0x294938: ;
label_0x294974: ;
label_0x2949dc: ;
label_0x294a10: ;
    return (BOOL)DYVal();
}

// [0x294a38..0x294a94]
- (void)finishHot:(NSUInteger)finishHot message:(id)message {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(hotPending));
    if (!r1) goto label_0x294a88;
    r2 = DYMsg(self, @selector(hotGeneration));
    if (r2 != finishHot) goto label_0x294a88;
    r3 = DYMsg(self, @selector(setHotPending:), 0);
    r4 = DYMsg(self, @selector(busy));
    if ((r4 & 1)) goto label_0x294a80;
    r5 = DYMsg(self, @selector(setStatus:), message);
    r6 = DYMsg(self, @selector(publish:), 0);

label_0x294a88: ;
    return;

label_0x294a80: ;
    return;
}

// [0x294a94..0x294b98]
- (void)refreshHot:(id /* block */)refreshHot {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYMsg(self, @selector(expireHour));
    r2 = DYMsg(self, @selector(hotPending));
    if (!refreshHot) goto label_0x294b80;
    if ((r2 & 1)) goto label_0x294b80;
    r3 = DYMsg(self, @selector(setHotPending:), 1);
    r4 = DYMsg(self, @selector(hotGeneration));
    r5 = DYMsg(self, @selector(setHotGeneration:), (r4 + 1));
    r6 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r7 = DYMsg(r6, @selector(timeIntervalSince1970));
    r8 = DYMsg(self, @selector(busy));
    if ((r8 & 1)) goto label_0x294b14;
    r9 = DYMsg(self, @selector(setStatus:), @"正在刷新精确人气…");
    r10 = DYMsg(self, @selector(publish:), 0);
    *(v29 - 0x38) = /* weak */ self;
    r11 = (refreshHot[0x10])(refreshHot, @"hot", NSDictionary0__struct, &local_0x8);
    return;
    r12 = __Unwind_Resume(refreshHot, @"hot", NSDictionary0__struct, &local_0x8);

label_0x294b14: ;
label_0x294b80: ;
    return;
}

// [0x294b98..0x294cbc]
- (void)refresh:(id /* block */)refresh {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x8;
    DYVal v29;
    r1 = DYMsg(self, @selector(expireHour));
    r2 = DYMsg(self, @selector(busy));
    if (!refresh) goto label_0x294ca4;
    if ((r2 & 1)) goto label_0x294ca4;
    r3 = DYMsg(self, @selector(setBusy:), 1);
    r4 = DYMsg(self, @selector(setReader:), refresh);
    r5 = DYMsg(self, @selector(setAwaitingIdentity:), 0);
    r6 = DYMsg(self, @selector(setRankError:), 0);
    r7 = DYMsg(self, @selector(setHotAccepted:), 0);
    r8 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r9 = DYMsg(r8, @selector(timeIntervalSince1970));
    r10 = DYMsg(self, @selector(setRefreshHour:), 0);
    r11 = DYMsg(self, @selector(setFailures:), 0);
    r12 = DYMsg(self, @selector(setStreak:), 0);
    r13 = DYMsg(self, @selector(setIndex:), 0);
    r14 = DYMsg(self, @selector(generation));
    r15 = DYMsg(self, @selector(setGeneration:), (r14 + 1));
    r16 = DYMsg(self, @selector(setRankLoading:), 1);
    r17 = DYMsg(self, @selector(setStatus:), @"正在读取精确人气榜");
    r18 = DYMsg(self, @selector(publish:), 0);
    *(v29 - 0x28) = /* weak */ self;
    r19 = (refresh[0x10])(refresh, @"hot", NSDictionary0__struct, &local_0x8);
    return;
    r20 = __Unwind_Resume(refresh, @"hot", NSDictionary0__struct, &local_0x8);

label_0x294ca4: ;
    return;
}

// [0x294cbc..0x294e98]
- (void)loadFallback:(NSUInteger)loadFallback {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x40, local_0x48, local_0x8;
    DYVal stack_chk_guard, v29, v30;
    r1 = DYMsg(self, @selector(current));
    r2 = DYMsg(r1, @selector(objectForKeyedSubscript:), @"sec");
    r3 = DYMsg(self, @selector(current));
    r4 = DYMsg(r3, @selector(objectForKeyedSubscript:), @"uid");
    r5 = hook_or_fn_0x295c5c(r4, v30, @"uid");
    if (!r5) goto label_0x294d40;
    r6 = DYMsg(self, @selector(loadRank:skip:), loadFallback, 0);
    goto label_0x294e60;
    r7 = DYMsg(r2, @selector(length));
    if (!r7) goto label_0x294e10;
    r8 = DYMsg(self, @selector(setLoadingSec:), r2);
    r9 = DYMsg(self, @selector(setStatus:), @"正在读取当前主播");
    r10 = DYMsg(self, @selector(publish:), 0);
    *&local_0x40 = /* weak */ self;
    r11 = DYMsg(self, @selector(reader));
    r12 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), (v29 - 0x40), &local_0x48, 1);
    r13 = (&hook_or_fn_0x295cc8)(r11, @"room", r12, &local_0x8);
    goto label_0x294e60;
    r14 = DYMsg(r11, @selector(hotAccepted));
    if (!r14) goto label_0x294e48;
    r15 = DYMsg(r11, @selector(rows));
    r16 = DYMsg(r15, @selector(count));
    if (!r16) goto label_0x294e48;
    r17 = DYMsg(r11, @selector(setRankLoading:), 0);
    r18 = DYMsg(r11, @selector(loadRooms:skip:), loadFallback, 0);
    goto label_0x294e60;
    r19 = DYMsg(r11, @selector(setAwaitingIdentity:), 1);
    r20 = DYMsg(r11, @selector(finish:), @"等待房间提供主播信息");
    if (stack_chk_guard != &hook_or_fn_0x295cc8) goto label_0x294e74;
    return;

label_0x294e74: ;
    goto label_0x294e88;
    goto label_0x294e94;
    r21 = __Unwind_Resume(&local_0x40);

label_0x294d40: ;
label_0x294e10: ;
label_0x294e48: ;
label_0x294e60: ;
label_0x294e88: ;
label_0x294e94: ;
    return;
}

// [0x294e98..0x295054]
- (void)loadRank:(NSUInteger)loadRank skip:(id)skip {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x40, local_0x48, local_0x68, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(self, @selector(setRankLoading:), 1);
    r2 = DYMsg(self, @selector(setStatus:), @"正在更新人气榜");
    r3 = DYMsg(self, @selector(publish:), 0);
    *&local_0x40 = /* weak */ self;
    r4 = DYMsg(self, @selector(reader));
    r5 = DYMsg(self, @selector(room));
    r6 = DYMsg(self, @selector(current));
    r7 = DYMsg(r6, @selector(objectForKeyedSubscript:), @"uid");
    r8 = DYMsg(self, @selector(current));
    r9 = DYMsg(r8, @selector(objectForKeyedSubscript:), @"sec");
    r10 = hook_or_fn_0x2a18cc(r9, self, @"sec", skip);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x68, &local_0x48, 4);
    r12 = (r4[0x10])(r4, @"rank", r11, &local_0x8);
    if (stack_chk_guard != &local_0x8) goto label_0x29502c;
    return;

label_0x29502c: ;
    goto label_0x295044;
    goto label_0x295050;
    r13 = __Unwind_Resume(&local_0x40);

label_0x295044: ;
label_0x295050: ;
    return;
}

// [0x295054..0x29516c]
- (void)loadRooms:(NSUInteger)loadRooms skip:(id)skip {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(objc_getClass("NSMutableOrderedSet"), @selector(orderedSet));
    r2 = DYMsg(self, @selector(current));
    r3 = hook_or_fn_0x295948(r2, v30, loadRooms, skip);
    if (!r3) goto label_0x2950b4;
    r4 = DYMsg(r1, @selector(addObject:), r3);
    r5 = DYMsg(self, @selector(rows));
    r6 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (!r6) goto label_0x295118;

label_0x2950d4: ;
    if ((*DYVal(v8)) == objc_getClass("TKKSChatBackingState")) goto label_0x2950e4;
    r7 = DYCallSDK(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x295948((*DYVal(v8))[0]);
    if (!r8) goto label_0x295100;
    r9 = DYMsg(r1, @selector(addObject:), r8);
    if ((0 + 1) < r6) goto label_0x2950d8;
    r10 = DYMsg(r5, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x40, 16);
    if (r10) goto label_0x2950d4;
    if (!skip) goto label_0x295128;
    r11 = DYMsg(r1, @selector(removeObject:), skip);

label_0x295128: ;
    r12 = DYMsg(r1, @selector(array));
    r13 = DYMsg(self, @selector(setQueue:), r12);
    r14 = DYMsg(self, @selector(next:), loadRooms);
    if (stack_chk_guard != v8) goto label_0x295168;
    return;

label_0x295168: ;

label_0x2950b4: ;
label_0x2950d8: ;
label_0x2950e4: ;
label_0x295100: ;
label_0x295118: ;
    return;
}

// [0x29516c..0x295510]
- (void)next:(NSUInteger)next {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47;
    DYVal local_0x10, local_0x48;
    DYVal v0;
    r1 = DYMsg(self, @selector(accept:), next);
    if (!r1) goto label_0x295468;
    r2 = DYMsg(self, @selector(index));
    r3 = DYMsg(self, @selector(queue));
    r4 = DYMsg(r3, @selector(count));
    if (r2 != r4) goto label_0x2951d8;
    r5 = DYMsg(self, @selector(rankError));
    if (!r5) goto label_0x295388;
    goto label_0x2954d0;

label_0x2951d8: ;
    r6 = DYMsg(v0, @selector(queue));
    r7 = DYMsg(self, @selector(index));
    r8 = DYMsg(r6, @selector(objectAtIndexedSubscript:), r7);
    r9 = DYMsg(self, @selector(setLoadingSec:), r8);
    r10 = DYMsg(self, @selector(index));
    r11 = DYMsg(self, @selector(queue));
    r12 = DYMsg(r11, @selector(count));
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"更新房间数据  %lu / %lu");
    r14 = DYMsg(self, @selector(setStatus:), r13);
    r15 = DYMsg(self, @selector(publish:), 0);
    *&local_0x48 = /* weak */ self;
    r16 = DYMsg(self, @selector(rowForSec:), r8);
    if (!r16) goto label_0x2953c4;
    r17 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"room");
    r18 = hook_or_fn_0x2a1c1c(r17, self, @"room");
    r19 = DYMsg(r18, @selector(length));
    r20 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    r21 = DYMsg(r18, @selector(length));
    if (!r21) goto label_0x2953dc;
    r22 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r18, @"room_id");
    r23 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r18, @"web_rid");
    r24 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"uid");
    r25 = hook_or_fn_0x2a1c1c(r24, self, @"uid", @"web_rid");
    r26 = DYMsg(r25, @selector(length));
    if (!r26) goto label_0x295334;
    r27 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r25, @"anchor_id");
    r28 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"sec");
    r29 = DYMsg(r28, @selector(length));
    if (!r29) goto label_0x295380;
    r30 = DYMsg(r16, @selector(objectForKeyedSubscript:), @"sec");
    r31 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r30, @"sec_anchor_id");
    goto label_0x2953ec;

label_0x295388: ;
    r32 = DYMsg(self, @selector(failures));
    if (!r32) goto label_0x295470;
    r33 = DYMsg(self, @selector(failures));
    r34 = DYMsg(((r19 == 0) ? DYVal(@"room" ) : DYVal(@"room-detail"))[0xb88], @selector(stringWithFormat:), @"%lu 位未更新，保留上次结果");
    goto label_0x2954d0;
    r35 = DYMsg(self, @selector(index));
    r36 = DYMsg(self, @selector(setIndex:), (r35 + 1));
    r37 = DYMsg(self, @selector(next:), ((r19 == 0) ? DYVal(@"room" ) : DYVal(@"room-detail"))[0xb88]);
    goto label_0x29545c;

label_0x2953dc: ;
    r38 = DYMsg(r20, @selector(setObject:forKeyedSubscript:), r8, @"sec_user_id");

label_0x2953ec: ;
    r39 = DYMsg(self, @selector(reader));
    r40 = (r39[0x10])(r39, ((r19 == 0) ? DYVal(@"room" ) : DYVal(@"room-detail")), r20, &local_0x10);

label_0x295468: ;
    return;

label_0x295470: ;
    r41 = DYMsg(r39, @selector(rows));
    r42 = DYMsg(r41, @selector(count));
    if (!r42) goto label_0x2954c4;
    r43 = DYMsg(r39, @selector(rows));
    r44 = DYMsg(r43, @selector(count));
    r45 = DYMsg(((r19 == 0) ? DYVal(@"room" ) : DYVal(@"room-detail"))[0xb88], @selector(stringWithFormat:), @"榜上 %lu 位 · 本轮更新完成");
    goto label_0x2954cc;

label_0x2954c4: ;
    r46 = DYMsg(r39, @selector(finish:), @"本次未返回上榜主播");
    return;
    goto label_0x295508;
    goto label_0x295504;
    goto label_0x295504;
    goto label_0x295504;
    goto label_0x295504;

label_0x295504: ;
    r47 = __Unwind_Resume(v0);

label_0x295334: ;
label_0x295380: ;
label_0x2953c4: ;
label_0x29545c: ;
label_0x2954cc: ;
label_0x2954d0: ;
label_0x295508: ;
    return;
}

// [0x295510..0x2955e0]
- (id)rowForSec:(id)rowForSec {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(current));
    r2 = hook_or_fn_0x29571c(r1, rowForSec, rowForSec);
    if (!r2) goto label_0x295560;
    r3 = DYMsg(self, @selector(current));
    goto label_0x2955c4;
    r4 = DYMsg(self, @selector(rankRows));
    r5 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r5) goto label_0x2955b0;

label_0x29557c: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x29558c;
    r6 = DYCallSDK(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x29571c((*DYVal(v8))[0], rowForSec);
    if ((r7 & 1)) goto label_0x2955bc;
    if ((0 + 1) < r5) goto label_0x295580;
    r8 = DYMsg(r4, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r8) goto label_0x29557c;
    goto label_0x2955c4;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2955dc;
    return 0;

label_0x2955dc: ;

label_0x295560: ;
label_0x295580: ;
label_0x29558c: ;
label_0x2955b0: ;
label_0x2955bc: ;
label_0x2955c4: ;
    return (id)DYVal();
}

// [0x2955e0..0x2955e4]
- (id)room {
    return self->_room;
}

// [0x2955e4..0x2955e8]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x2955e8..0x2955ec]
- (id)status {
    return self->_status;
}

// [0x2955ec..0x2955f0]
- (void)setStatus:(id)status {
    self->_status = status;
    return;
}

// [0x2955f0..0x2955f4]
- (id)loadingSec {
    return self->_loadingSec;
}

// [0x2955f4..0x2955f8]
- (void)setLoadingSec:(id)loadingSec {
    self->_loadingSec = loadingSec;
    return;
}

// [0x2955f8..0x2955fc]
- (BOOL)busy {
    return self->_busy;
}

// [0x2955fc..0x295600]
- (void)setBusy:(BOOL)busy {
    self->_busy = busy;
    return;
}

// [0x295600..0x295604]
- (BOOL)rankLoading {
    return self->_rankLoading;
}

// [0x295604..0x295608]
- (void)setRankLoading:(BOOL)rankLoading {
    self->_rankLoading = rankLoading;
    return;
}

// [0x295608..0x29560c]
- (BOOL)awaitingIdentity {
    return self->_awaitingIdentity;
}

// [0x29560c..0x295610]
- (void)setAwaitingIdentity:(BOOL)awaitingIdentity {
    self->_awaitingIdentity = awaitingIdentity;
    return;
}

// [0x295610..0x295614]
- (id)current {
    return self->_current;
}

// [0x295614..0x295618]
- (void)setCurrent:(id)current {
    self->_current = current;
    return;
}

// [0x295618..0x29561c]
- (id)rankTime {
    return self->_rankTime;
}

// [0x29561c..0x295638]
- (void)setRankTime:(id)rankTime {
    self->_rankTime = rankTime;
    return;
}

// [0x295638..0x29563c]
- (id /* block */)changed {
    return self->_changed;
}

// [0x29563c..0x295640]
- (void)setChanged:(id /* block */)changed {
    self->_changed = changed;
    return;
}

// [0x295640..0x295644]
- (id)rankError {
    return self->_rankError;
}

// [0x295644..0x295648]
- (void)setRankError:(id)rankError {
    self->_rankError = rankError;
    return;
}

// [0x295648..0x29564c]
- (BOOL)hotAccepted {
    return self->_hotAccepted;
}

// [0x29564c..0x295650]
- (void)setHotAccepted:(BOOL)hotAccepted {
    self->_hotAccepted = hotAccepted;
    return;
}

// [0x295650..0x295654]
- (BOOL)hotPending {
    return self->_hotPending;
}

// [0x295654..0x295658]
- (void)setHotPending:(BOOL)hotPending {
    self->_hotPending = hotPending;
    return;
}

// [0x295658..0x29565c]
- (NSUInteger)hotTimestamp {
    return self->_hotTimestamp;
}

// [0x29565c..0x295660]
- (void)setHotTimestamp:(NSUInteger)hotTimestamp {
    self->_hotTimestamp = hotTimestamp;
    return;
}

// [0x295660..0x295664]
- (NSUInteger)displayHour {
    return self->_displayHour;
}

// [0x295664..0x295668]
- (void)setDisplayHour:(NSUInteger)displayHour {
    self->_displayHour = displayHour;
    return;
}

// [0x295668..0x29566c]
- (NSUInteger)refreshHour {
    return self->_refreshHour;
}

// [0x29566c..0x295670]
- (void)setRefreshHour:(NSUInteger)refreshHour {
    self->_refreshHour = refreshHour;
    return;
}

// [0x295670..0x295674]
- (id)rankRows {
    return self->_rankRows;
}

// [0x295674..0x295690]
- (void)setRankRows:(id)rankRows {
    self->_rankRows = rankRows;
    return;
}

// [0x295690..0x295694]
- (id /* block */)reader {
    return self->_reader;
}

// [0x295694..0x295698]
- (void)setReader:(id /* block */)reader {
    self->_reader = reader;
    return;
}

// [0x295698..0x29569c]
- (id)queue {
    return self->_queue;
}

// [0x29569c..0x2956a0]
- (void)setQueue:(id)queue {
    self->_queue = queue;
    return;
}

// [0x2956a0..0x2956a4]
- (id)joinedSec {
    return self->_joinedSec;
}

// [0x2956a4..0x2956a8]
- (void)setJoinedSec:(id)joinedSec {
    self->_joinedSec = joinedSec;
    return;
}

// [0x2956a8..0x2956ac]
- (id /* block */)joinedReply {
    return self->_joinedReply;
}

// [0x2956ac..0x2956b0]
- (void)setJoinedReply:(id /* block */)joinedReply {
    self->_joinedReply = joinedReply;
    return;
}

// [0x2956b0..0x2956b4]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x2956b4..0x2956b8]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x2956b8..0x2956bc]
- (NSUInteger)hotGeneration {
    return self->_hotGeneration;
}

// [0x2956bc..0x2956c0]
- (void)setHotGeneration:(NSUInteger)hotGeneration {
    self->_hotGeneration = hotGeneration;
    return;
}

// [0x2956c0..0x2956c4]
- (NSUInteger)index {
    return self->_index;
}

// [0x2956c4..0x2956c8]
- (void)setIndex:(NSUInteger)index {
    self->_index = index;
    return;
}

// [0x2956c8..0x2956cc]
- (NSUInteger)failures {
    return self->_failures;
}

// [0x2956cc..0x2956d0]
- (void)setFailures:(NSUInteger)failures {
    self->_failures = failures;
    return;
}

// [0x2956d0..0x2956d4]
- (NSUInteger)streak {
    return self->_streak;
}

// [0x2956d4..0x2956d8]
- (void)setStreak:(NSUInteger)streak {
    self->_streak = streak;
    return;
}


@end
