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
    r1 = [NSMutableDictionary new];
    r2 = [NSMutableSet new];
    r3 = [(id)arg0 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x292054;

label_0x291f5c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x291f6c;
    r4 = DY_SDK_CALL(objc_enumerationMutation, arg0);
    r5 = [(*v8)[0] objectForKeyedSubscript:@"side"];
    r6 = hook_or_fn_0x2a1c1c(r5, @"side");
    r7 = [(*v8)[0] objectForKeyedSubscript:@"teamScore"];
    r8 = hook_or_fn_0x2a1ab4(r7, @"teamScore");
    if (!r6) goto label_0x29202c;
    r9 = [(id)r8 length];
    if (!r9) goto label_0x29202c;
    r10 = [(id)r1 objectForKeyedSubscript:r6];
    if (!r10) goto label_0x29200c;
    r11 = [(id)r1 objectForKeyedSubscript:r6];
    r12 = [(id)r11 isEqual:r8];
    if (!(r12 & 1)) goto label_0x292018;
    r13 = [(id)r1 setObject:r8 forKeyedSubscript:r6];
    goto label_0x29201c;
    r14 = [(id)r2 addObject:r6];

label_0x29201c: ;
    if ((0 + 1) < v8) goto label_0x291f60;
    r15 = [(id)r11 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xe0) count:16];
    if (r15) goto label_0x291f5c;
    r16 = [NSMutableArray new];
    r17 = [(id)r1 allKeys];
    r18 = [(id)r17 sortedArrayUsingSelector:@selector(compare:)];
    r19 = [(id)r18 countByEnumeratingWithState:&local_0x10 objects:&local_0xc0 count:16];
    if (!r19) goto label_0x292140;

label_0x2920a4: ;
    if ((*v8) == @selector(cardActionDisabled)) goto label_0x2920b4;
    r20 = DY_SDK_CALL(objc_enumerationMutation, r18);

label_0x2920b4: ;
    r21 = [(id)r2 containsObject:v8[0]];
    if ((r21 & 1)) goto label_0x292128;
    r22 = [(id)r1 objectForKeyedSubscript:v8[0]];
    r23 = [NSDictionary dictionaryWithObjects:&local_0xa8 forKeys:&local_0x90 count:3];
    r24 = [(id)r16 addObject:r23];
    if ((0 + 1) < r19) goto label_0x2920a8;
    r25 = [(id)r18 countByEnumeratingWithState:&local_0x10 objects:&local_0xc0 count:16];
    if (r25) goto label_0x2920a4;
    if ((*stack_chk_guard) != @"pk_team_score") goto label_0x292168;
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
    r1 = [NSMutableDictionary new];
    r2 = [(id)arg2 countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xe0) count:16];
    if (!r2) goto label_0x292220;

label_0x2921cc: ;

label_0x2921d0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2921e0;
    r3 = DY_SDK_CALL(objc_enumerationMutation, arg2);

label_0x2921e0: ;
    r4 = [v8[0] objectForKeyedSubscript:@"uid"];
    r5 = [(id)r1 setObject:v8[0] forKeyedSubscript:r4];
    if ((0 + 1) < r2) goto label_0x2921d0;
    r6 = [(id)arg2 countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xe0) count:16];
    if (r6) goto label_0x2921cc;
    r7 = [NSMutableArray new];
    r8 = [NSMutableSet new];
    r9 = [(id)arg0 objectForKeyedSubscript:((arg1 != 0) ? 0x801960 : @(9007199261256542))];
    r10 = hook_or_fn_0x2a1970(r9, ((arg1 != 0) ? 0x801960 : @(9007199261256542)), (v29 - 0xe0));
    r11 = [(id)r10 countByEnumeratingWithState:&local_0xf0 objects:&local_0x2a0 count:16];
    if (!r11) goto label_0x292854;

label_0x2922e0: ;

label_0x2922e4: ;
    if ((*v8) == v9) goto label_0x2922f4;
    r12 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x2922f4: ;
    r13 = hook_or_fn_0x2a4d9c(v8[0]);
    r14 = hook_or_fn_0x292890(r13, 2);
    if (!r14) goto label_0x292808;
    r15 = [(id)r8 containsObject:r14];
    if (r15) goto label_0x292838;
    r16 = [(id)r8 addObject:r14];
    r17 = [(id)r13 objectForKeyedSubscript:0x801990];
    if (!r17) goto label_0x292370;
    r18 = hook_or_fn_0x2a517c(r13, 1, 0x801990);
    goto label_0x292378;

label_0x292370: ;
    if (!(arg1 & 1)) goto label_0x2923e0;
    r19 = [(id)r1 objectForKeyedSubscript:r14];
    r20 = [(id)r19 objectForKeyedSubscript:@"side"];
    r21 = hook_or_fn_0x2a18cc(r20, @"side");
    goto label_0x2925fc;

label_0x2923e0: ;
    r22 = [(id)r13 objectForKeyedSubscript:@(9007199261256542)];
    if (!r22) goto label_0x292440;
    r23 = hook_or_fn_0x2a50d0(r13, 5, @(9007199261256542));
    r24 = [(id)r23 isEqual:@"1"];
    if (!(r24 & 1)) goto label_0x292434;
    goto label_0x292440;

label_0x292440: ;
    r25 = hook_or_fn_0x2a50d0(r13, 12);
    r26 = hook_or_fn_0x2a1c1c(r25, 12);
    r27 = hook_or_fn_0x2a5074(r13, 10);
    r28 = [(id)r13 objectForKeyedSubscript:0x8019c0];
    r29 = hook_or_fn_0x2a1970(r28, 10, 0x8019c0);
    r30 = [(id)r29 countByEnumeratingWithState:&local_0xb0 objects:&local_0x220 count:16];
    if (!r30) goto label_0x2925e8;

label_0x2924e4: ;

label_0x2924ec: ;
    if ((*v8) == (*v8)) goto label_0x2924fc;
    r31 = DY_SDK_CALL(objc_enumerationMutation, r29);
    r32 = hook_or_fn_0x2a4d9c((*v8)[0]);
    r33 = hook_or_fn_0x2a50d0(r32, 1);
    r34 = hook_or_fn_0x2a5074(r32, 2);
    r35 = [(id)r33 isEqual:@"3"];
    if (!r35) goto label_0x292594;
    r36 = hook_or_fn_0x2a19ac(r34, 2, @"3");
    r37 = [(id)r36 length];
    if (!r37) goto label_0x292580;
    goto label_0x292588;

label_0x292580: ;

label_0x292588: ;

label_0x292594: ;
    r38 = [(id)r33 isEqual:@"1"];
    if (!r38) goto label_0x2925ac;
    if ((0 + 1) < (*v8)) goto label_0x2924ec;
    r39 = [@"3" countByEnumeratingWithState:&local_0xb0 objects:&local_0x220 count:16];
    if (r39) goto label_0x2924e4;
    goto label_0x2925fc;
    r40 = [(id)r27 length];
    if (r40) goto label_0x292644;
    r41 = [@"" length];
    if (!r41) goto label_0x292640;
    r42 = [@"" stringByAppendingString:@""];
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
    r47 = [NSNumber numberWithBool:arg1];
    r48 = [NSDictionary dictionaryWithObjects:&local_0x1c8 forKeys:&local_0x170 count:11];
    r49 = [(id)r7 addObject:r48];
    if (!arg1) goto label_0x2927d0;
    r50 = [(id)r7 count];
    if (r50 hi 15) goto label_0x29284c;
    if ((0 + 1) < r11) goto label_0x2922e4;
    r51 = [(id)r10 countByEnumeratingWithState:&local_0xf0 objects:&local_0x2a0 count:16];
    if (r51) goto label_0x2922e0;
    goto label_0x292854;
    goto label_0x292860;
    if ((*stack_chk_guard) != r11) goto label_0x29288c;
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
    r5 = [(id)r2 isEqual:r4];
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
    r1 = [(id)arg1 hasPrefix:@"room:"];
    if (!r1) goto label_0x29577c;
    r2 = [(id)arg0 objectForKeyedSubscript:@"room"];
    r3 = [(id)arg1 substringFromIndex:5];
    r4 = [(id)r2 isEqual:r3];
    goto label_0x2957a0;
    r5 = [(id)arg1 length];
    if (!r5) goto label_0x2957b8;
    r6 = [(id)arg0 objectForKeyedSubscript:@"sec"];
    r7 = [(id)r6 isEqual:arg1];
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
    r1 = [(id)*(arg0 + 0x28) accept:arg0[0x30]];
    if (!r1) goto label_0x2958d0;
    if (!arg2) goto label_0x2957f4;
    goto label_0x295808;

label_0x2957f4: ;
    r2 = hook_or_fn_0x2a388c(arg1);

label_0x295808: ;
    r3 = [(id)*(arg0 + 0x28) applyRoom:r2 error:arg2 sec:arg0[0x20]];
    if (!arg2) goto label_0x2958ac;
    r4 = [(id)*(arg0 + 0x28) index];
    r5 = [(id)*(arg0 + 0x28) setIndex:(r4 + 1)];
    r6 = [(id)*(arg0 + 0x28) failures];
    r7 = [(id)*(arg0 + 0x28) setFailures:(r6 + 1)];
    r8 = [(id)*(arg0 + 0x28) streak];
    r9 = [(id)*(arg0 + 0x28) setStreak:(r8 + 1)];
    r10 = hook_or_fn_0x2958e4(arg2, (r8 + 1), arg2);
    if ((r10 & 1)) goto label_0x295864;
    r11 = [(id)*(arg0 + 0x28) streak];
    if (r11 < 3) goto label_0x2958c4;

label_0x295864: ;
    r12 = [(id)arg2 localizedDescription];
    r13 = [@"更新暂停 · " stringByAppendingString:((r12 == 0) ? @"请求未完成" : r12)];
    r14 = [(id)*(arg0 + 0x28) finish:r13];
    goto label_0x2958d0;
    r15 = [(id)*(arg0 + 0x28) index];
    r16 = [(id)*(arg0 + 0x28) setIndex:(r15 + 1)];
    r17 = [(id)*(arg0 + 0x28) setStreak:0];

label_0x2958c4: ;
    r18 = [(id)*(arg0 + 0x28) next:r12[0x30]];
    return arg1;

label_0x2958ac: ;
label_0x2958d0: ;
    return (DYVal)DYVal();
}

// [0x2958e4..0x295948]
DYVal hook_or_fn_0x2958e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    if (!arg0) goto label_0x295924;
    r1 = [(id)arg0 code];
    if (r1 == 0x191) goto label_0x29591c;
    r2 = [(id)arg0 code];
    if (r2 == 0x193) goto label_0x29591c;
    r3 = [(id)arg0 code];
    if (r3 != 0x199) goto label_0x295938;

label_0x29591c: ;
    goto label_0x295928;

label_0x295924: ;
    return 0;
    r4 = [(id)arg0 code];
    goto label_0x295928;

label_0x295928: ;
label_0x295938: ;
    return (DYVal)DYVal();
}

// [0x295948..0x2959fc]
DYVal hook_or_fn_0x295948(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [(id)arg0 objectForKeyedSubscript:@"sec"];
    r2 = hook_or_fn_0x2a18cc(r1, arg1, @"sec", arg3);
    r3 = [(id)r2 length];
    if (!r3) goto label_0x295998;
    goto label_0x2959e8;
    r4 = [(id)arg0 objectForKeyedSubscript:@"room"];
    r5 = hook_or_fn_0x2a1c1c(r4, arg1, @"room", arg3);
    if (!r5) goto label_0x2959e0;
    r6 = [@"room:" stringByAppendingString:r5];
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
    r1 = [(id)*(arg0 + 0x28) accept:arg0[0x30]];
    if (!r1) goto label_0x295bec;
    r2 = [(id)*(arg0 + 0x28) setRankLoading:0];
    r3 = hook_or_fn_0x295c00(arg2, arg1, 0, v30);
    if (!(r3 & 1)) goto label_0x295a44;
    goto label_0x295a58;

label_0x295a44: ;
    r4 = [(id)arg2 localizedDescription];
    r5 = [(id)*(arg0 + 0x28) setRankError:r4];
    if ((r3 & 1)) goto label_0x295a68;

label_0x295a68: ;
    r6 = [(id)*(arg0 + 0x28) refreshHour];
    r7 = [NSDate date];
    r8 = [(id)r7 timeIntervalSince1970];
    if (r6 != v25) goto label_0x295af0;
    r9 = hook_or_fn_0x295c00(arg2);
    if (!r9) goto label_0x295ab0;
    r10 = [(id)*(arg0 + 0x28) hotAccepted];
    if (!(r10 & 1)) goto label_0x295b04;

label_0x295ab0: ;
    r11 = hook_or_fn_0x2958e4(arg2);
    if (!r11) goto label_0x295bc8;
    r12 = [(id)*(arg0 + 0x28) hotAccepted];
    if (!r12) goto label_0x295ad0;
    r13 = [(id)arg2 code];
    if (r13 != 0x199) goto label_0x295bc8;

label_0x295ad0: ;
    r14 = [(id)arg2 localizedDescription];
    r15 = [(id)*(arg0 + 0x28) finish:r14];
    goto label_0x295bec;

label_0x295af0: ;
    r16 = [(id)*(arg0 + 0x28) finish:@"新一小时已开始，等待本小时人气"];
    goto label_0x295bec;

label_0x295b04: ;
    r17 = [(id)*(arg0 + 0x28) current];
    r18 = [(id)r17 mutableCopy];
    r19 = [(id)r18 setObject:kCFBooleanTrue forKeyedSubscript:@"rankNeedsLogin"];
    r20 = [(id)*(arg0 + 0x28) setCurrent:r18];

label_0x295b44: ;
    r21 = [(id)*(arg0 + 0x28) rankRows];
    r22 = [(id)r21 count];
    if (0 >= r22) goto label_0x295bc4;
    r23 = [(id)*(arg0 + 0x28) rankRows];
    r24 = [(id)r23 objectAtIndexedSubscript:0];
    r25 = [(id)r24 mutableCopy];
    r26 = [(id)r25 setObject:kCFBooleanTrue forKeyedSubscript:@"rankNeedsLogin"];
    r27 = [(id)*(arg0 + 0x28) rankRows];
    r28 = [(id)r27 setObject:r25 atIndexedSubscript:0];
    goto label_0x295b44;

label_0x295bc8: ;
    if (!arg2) goto label_0x295bd4;
    goto label_0x295be0;
    r29 = [(id)*(arg0 + 0x28) applyRanksPreservingHot:arg1];

label_0x295be0: ;
    r30 = [(id)*(arg0 + 0x28) publish:v2];
    r31 = [(id)*(arg0 + 0x28) loadRooms:r14[0x30] skip:r14[0x20]];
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
    r1 = [(id)arg0 code];
    if (r1 != 0x191) goto label_0x295c48;
    r2 = [(id)arg0 domain];
    r3 = [(id)r2 isEqual:@"DY778.LiveAnalysis"];
    goto label_0x295c4c;

label_0x295c48: ;
    return 0;

label_0x295c4c: ;
    return (DYVal)DYVal();
}

// [0x295c5c..0x295cc8] // Refs: NSArray, NSDictionary
DYVal hook_or_fn_0x295c5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x295c8c;
    r3 = [NSDictionary class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x295c98;
    r5 = [(id)arg0 count];
    goto label_0x295cb0;

label_0x295c98: ;
    r6 = hook_or_fn_0x2a18cc(arg0);
    r7 = [(id)r6 length];

label_0x295cb0: ;
    return (r7 != 0);

label_0x295c8c: ;
    return (DYVal)DYVal();
}

// [0x295cc8..0x295e04]
DYVal hook_or_fn_0x295cc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2, v3;
    r1 = [(id)*(arg0 + 0x28) accept:arg0[0x30]];
    if (!r1) goto label_0x295df0;
    if (!arg2) goto label_0x295cfc;
    goto label_0x295d10;

label_0x295cfc: ;
    r2 = hook_or_fn_0x2a388c(arg1);

label_0x295d10: ;
    r3 = [(id)*(arg0 + 0x28) applyRoom:r2 error:arg2 sec:arg0[0x20]];
    if (arg2) goto label_0x295d28;
    r4 = [(id)*(arg0 + 0x28) setLoadingSec:0];
    r5 = [(id)*(arg0 + 0x28) current];
    r6 = [(id)r5 objectForKeyedSubscript:@"uid"];
    r7 = hook_or_fn_0x295c5c(r6, @"uid", arg2);
    if (!r7) goto label_0x295d74;
    if (!arg2) goto label_0x295de4;
    goto label_0x295de8;
    r8 = [(id)*(arg0 + 0x28) hotAccepted];
    if (!r8) goto label_0x295da8;
    r9 = [(id)*(arg0 + 0x28) rows];
    r10 = [(id)r9 count];
    if (!r10) goto label_0x295da8;
    r11 = [(id)*(arg0 + 0x28) setRankLoading:0];
    r12 = [(id)*(arg0 + 0x28) loadRooms:arg0[0x30] skip:arg0[0x20]];
    goto label_0x295df0;

label_0x295da8: ;
    r13 = [(id)*(arg0 + 0x28) setAwaitingIdentity:(arg2 == 0)];
    r14 = [(id)arg2 localizedDescription];
    r15 = [(id)*(arg0 + 0x28) finish:((r14 == 0) ? @"未取得当前主播标识" : r14)];
    goto label_0x295df0;

label_0x295de4: ;

label_0x295de8: ;
    r16 = [(id)*(arg0 + 0x28) loadRank:v2 skip:v3];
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
    r1 = [(id)*(arg0 + 0x20) accept:arg0[0x28]];
    if (!r1) goto label_0x295ec0;
    r2 = [(id)arg2 code];
    if (r2 != 0x199) goto label_0x295e60;
    r3 = [(id)arg2 localizedDescription];
    r4 = [(id)*(arg0 + 0x20) finish:r3];
    goto label_0x295ec0;

label_0x295e60: ;
    if (arg2) goto label_0x295e6c;
    r5 = [(id)*(arg0 + 0x20) applyHot:arg1];

label_0x295e6c: ;
    r6 = [(id)*(arg0 + 0x20) hotTimestamp];
    if (!r6) goto label_0x295eb4;
    r7 = [(id)*(arg0 + 0x20) displayHour];
    r8 = [NSDate date];
    r9 = [(id)r8 timeIntervalSince1970];
    if (r7 != v25) goto label_0x295eb4;
    r10 = [(id)*(arg0 + 0x20) setHotAccepted:1];

label_0x295eb4: ;
    r11 = [(id)*(arg0 + 0x20) loadFallback:r3[0x28]];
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
    r1 = [(id)*(arg0 + 0x28) hotPending];
    if (!r1) goto label_0x295fd4;
    r2 = [(id)*(arg0 + 0x28) hotGeneration];
    if (r2 != arg0[0x30]) goto label_0x295fd4;
    r3 = [NSDate date];
    r4 = [(id)r3 timeIntervalSince1970];
    if (arg0[0x38] != @selector(iconOnlyMode)) goto label_0x295fa0;
    r5 = [(id)arg2 code];
    if (r5 == 0x199) goto label_0x295fa4;
    if (arg2) goto label_0x295ff0;
    r6 = [(id)*(arg0 + 0x28) applyHot:arg1];
    if (!r6) goto label_0x295ff0;
    r7 = [(id)*(arg0 + 0x28) current];
    r8 = [(id)r7 objectForKeyedSubscript:@"updated_at"];
    r9 = hook_or_fn_0x295c5c(r8, arg1, @"updated_at", v30);
    if (!(r9 & 1)) goto label_0x29601c;
    goto label_0x296004;

label_0x295fa4: ;
    r10 = [(id)arg2 localizedDescription];
    r11 = [(id)*(arg0 + 0x28) finishHot:arg0[0x30] message:((r10 == 0) ? @"新一小时已开始，等待本小时人气" : r10)];
    if ((*stack_chk_guard) != @"新一小时已开始，等待本小时人气") goto label_0x2961bc;
    return arg1;

label_0x295ff0: ;
    r12 = [(id)*(arg0 + 0x28) hotTimestamp];
    if (!r12) goto label_0x296014;

label_0x296004: ;
    r13 = [(id)*(arg0 + 0x28) finishHot:arg0[0x30][0x30] message:v3];
    goto label_0x295fd4;

label_0x296014: ;
    goto label_0x296020;

label_0x29601c: ;
    r14 = [(id)*(arg0 + 0x28) busy];
    if ((r14 & 1)) goto label_0x296174;
    r15 = [(id)*(arg0 + 0x28) current];
    r16 = [(id)r15 objectForKeyedSubscript:@"uid"];
    r17 = hook_or_fn_0x295c5c(r16, @"uid");
    if (!(r17 & 1)) goto label_0x296174;
    r18 = [(id)*(arg0 + 0x28) room];
    r19 = [(id)*(arg0 + 0x28) current];
    r20 = [(id)r19 objectForKeyedSubscript:@"uid"];
    r21 = [(id)*(arg0 + 0x28) current];
    r22 = [(id)r21 objectForKeyedSubscript:@"sec"];
    r23 = hook_or_fn_0x2a18cc(r22, @"sec");
    r24 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x48 count:4];
    r25 = (&local_0x10)(arg0[0x30][0x20], @"rank", r24, &local_0x10);
    goto label_0x295fd4;

label_0x296174: ;
    if (!(r21 & 1)) goto label_0x296188;
    goto label_0x2961ac;

label_0x296188: ;
    r26 = [(id)arg2 localizedDescription];
    r27 = [(id)*(arg0 + 0x28) finishHot:arg0[0x30][0x30] message:((r26 == 0) ? @"精确人气暂未返回" : r26)];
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
    r1 = [super init];
    if (!r1) goto label_0x2929e8;
    r2 = room.copy;
    *(r1 + 0x10) = r2;
    r3 = [NSDictionary dictionaryWithObjects:&local_0x28 forKeys:&local_0x18 count:2];
    *(r1 + 0x28) = r3;
    r4 = [NSMutableArray new];
    *(r1 + 0x60) = r4;
    *(r1 + 0x18) = @"";
    r5 = [(id)r1 updateSeed:seed];
    if ((*stack_chk_guard) != @"") goto label_0x292a08;
    return r1;

label_0x292a08: ;

label_0x2929e8: ;
    return (id)DYVal();
}

// [0x292a0c..0x292a10]
- (id)rows {
    return self->_rows;
}

// [0x292a10..0x292a14]
- (BOOL)hotLoading {
    return self->_hotLoading;
}

// [0x292a14..0x292a6c]
- (void)publish:(BOOL)publish {
    DYVal r1, r2, r3;
    r1 = [self changed];
    if (!r1) goto label_0x292a64;
    r2 = [self changed];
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
    r1 = [self room];
    r2 = [updateSeed objectForKeyedSubscript:@"room"];
    r3 = [(id)r1 isEqual:r2];
    if (!r3) goto label_0x292c10;
    r4 = [self current];
    r5 = [(id)r4 mutableCopy];
    r6 = [updateSeed objectForKeyedSubscript:@"uid"];
    r7 = hook_or_fn_0x295c5c(r6, v30, @"uid");
    if (!(r7 & 1)) goto label_0x292b64;
    r8 = [(id)r5 objectForKeyedSubscript:@"uid"];
    r9 = hook_or_fn_0x295c5c(r8, v30, @"uid");
    if (!r9) goto label_0x292b60;
    r10 = [updateSeed objectForKeyedSubscript:@"uid"];
    r11 = [(id)r5 objectForKeyedSubscript:@"uid"];
    r12 = [(id)r10 isEqual:r11];
    if ((r12 & 1)) goto label_0x292b68;
    r13 = [(id)r5 removeObjectsForKeys:@[@"fanClubTotal", @"clubChecked", @"clubScope", @"fanClubError", @"fanClubLoading", @"fanClubGuest"]];
    goto label_0x292b68;

label_0x292b68: ;
    r14 = hook_or_fn_0x2963a0(r5, updateSeed, @[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"]);
    r15 = [(id)r5 objectForKeyedSubscript:@"checked"];
    if (r15) goto label_0x292ba8;
    r16 = hook_or_fn_0x2963a0(r5, updateSeed, @[@"online", @"likes", @"total", @"newFollowers"]);
    r17 = [(id)r5 objectForKeyedSubscript:@"uid"];
    r18 = hook_or_fn_0x295c5c(r17, updateSeed, @"uid");
    if (!r18) goto label_0x292bdc;
    r19 = [(id)r5 objectForKeyedSubscript:@"uid"];
    goto label_0x292bec;

label_0x292bdc: ;
    r20 = [self room];

label_0x292bec: ;
    r21 = [(id)r5 setObject:v0 forKeyedSubscript:@"key"];
    r22 = [self setCurrent:r5];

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
    r1 = room.length;
    if (!r1) goto label_0x292d48;
    r2 = [self current];
    r3 = (&local_0x0[0x10])(&local_0x0, r2, applyPK, room);
    r4 = [self setCurrent:r3];

label_0x292cac: ;
    r5 = [self rankRows];
    r6 = [(id)r5 count];
    if (0 >= r6) goto label_0x292d34;
    r7 = [self rankRows];
    r8 = [(id)r7 objectAtIndexedSubscript:0];
    r9 = (&local_0x0[0x10])(&local_0x0, r8, 0);
    r10 = [self rankRows];
    r11 = [(id)r10 setObject:r9 atIndexedSubscript:0];
    goto label_0x292cac;
    r12 = [self publish:0];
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
    r1 = [applyClub objectForKeyedSubscript:@"room"];
    r2 = hook_or_fn_0x2a1c1c(r1, v30, @"room");
    r3 = [applyClub objectForKeyedSubscript:@"uid"];
    r4 = hook_or_fn_0x2a1c1c(r3, v30, @"uid");
    if (!r2) goto label_0x292f04;
    if (!r4) goto label_0x292f04;
    r5 = [self current];
    r6 = (&local_0x8[0x10])(&local_0x8, r5, @"uid");
    r7 = [self setCurrent:r6];
    r8 = [self current];

label_0x292e50: ;
    r9 = [self rankRows];
    r10 = [(id)r9 count];
    if (0 >= r10) goto label_0x292ee4;
    r11 = [self rankRows];
    r12 = [(id)r11 objectAtIndexedSubscript:0];
    r13 = (&local_0x8[0x10])(&local_0x8, r12, 0);
    r14 = [self rankRows];
    r15 = [(id)r14 setObject:r13 atIndexedSubscript:0];
    goto label_0x292e50;

label_0x292ee4: ;
    if (!((r5 != r8) & 1)) goto label_0x292ef0;
    r16 = [self publish:0];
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
    r1 = [self setRankLoading:0];
    r2 = [self setLoadingSec:0];
    r3 = [self setBusy:0];
    r4 = [self setQueue:0];
    r5 = [self setReader:0];
    r6 = [self setStatus:finish];
    r7 = [self publish:0];
    r8 = [self joinedReply];
    if (!r8) goto label_0x292fb0;
    r9 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r10 = [self completeJoin:r9];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x292fc4;
    return;

label_0x292fc4: ;

label_0x292fb0: ;
    return;
}

// [0x292fc8..0x293018]
- (void)completeJoin:(id)completeJoin {
    DYVal r1, r2, r3;
    r1 = [self joinedReply];
    r2 = [self setJoinedReply:0];
    r3 = [self setJoinedSec:0];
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
    r1 = [self busy];
    if (!r1) goto label_0x29311c;
    r2 = joinRoom.length;
    if (!reply) goto label_0x293184;
    if (!r2) goto label_0x293184;
    r3 = [self queue];
    if (!r3) goto label_0x293084;
    r4 = [self queue];
    r5 = [(id)r4 indexOfObject:joinRoom];
    goto label_0x293088;

label_0x293084: ;
    r6 = [self loadingSec];
    r7 = [joinRoom isEqual:r6];
    if (!r7) goto label_0x2930b8;
    if (9223372036854775807 != 9223372036854775807) goto label_0x293124;
    goto label_0x293170;

label_0x2930b8: ;
    r8 = [self rankLoading];
    if (!(r8 & 1)) goto label_0x293104;
    r9 = [self current];
    r10 = [(id)r9 objectForKeyedSubscript:@"sec"];
    r11 = [joinRoom isEqual:r10];
    if ((r11 & 1)) goto label_0x2930ac;
    goto label_0x293108;
    if (9223372036854775807 == 9223372036854775807) goto label_0x29311c;
    r12 = [self index];
    if (9223372036854775807 >= r12) goto label_0x293124;

label_0x29311c: ;
    goto label_0x293184;
    r13 = [self index];
    if (0 ls (r13 + 1)) goto label_0x293170;
    r14 = [self queue];
    r15 = [(id)r14 mutableCopy];
    r16 = [(id)r15 removeObjectAtIndex:0];
    r17 = [self index];
    r18 = [(id)r15 insertObject:joinRoom atIndex:(r17 + 1)];
    r19 = [self setQueue:r15];
    r20 = [self setJoinedSec:joinRoom];
    r21 = [self setJoinedReply:reply];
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
    r1 = [self cancelHot];
    r2 = [self generation];
    r3 = [self setGeneration:(r2 + 1)];
    r4 = [self setAwaitingIdentity:0];
    r5 = [self busy];
    if (!r5) goto label_0x2931dc;
    [self finish:@"更新已暂停，已取得的数据仍保留"];
    return;

label_0x2931dc: ;
    return;
}

// [0x2931e4..0x29322c]
- (void)cancelHot {
    DYVal r1, r2, r3, r4;
    r1 = [self hotGeneration];
    r2 = [self setHotGeneration:(r1 + 1)];
    r3 = [self hotPending];
    if (!r3) goto label_0x293224;
    r4 = [self setHotPending:0];
    [self publish:0];
    return;

label_0x293224: ;
    return;
}

// [0x29322c..0x293258]
- (BOOL)accept:(NSUInteger)accept {
    DYVal r1, r2;
    DYVal v0;
    r1 = [self busy];
    if (!r1) goto label_0x293250;
    r2 = [self generation];

label_0x293250: ;
    return v0;
}

// [0x293258..0x29346c]
- (void)applyRoom:(id)applyRoom error:(id)error sec:(id)sec {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x38, local_0x40;
    DYVal stack_chk_guard, v0;
    r1 = [self current];
    r2 = hook_or_fn_0x29571c(r1, sec, applyRoom, error);
    if (!r2) goto label_0x29330c;
    r3 = [self current];
    r4 = (&local_0x0[0x10])(&local_0x0, r3, 1, error);
    r5 = [self setCurrent:r4];

label_0x29330c: ;

label_0x293310: ;
    r6 = [self rankRows];
    r7 = [(id)r6 count];
    if (0 >= r7) goto label_0x2933d0;
    r8 = [self rankRows];
    r9 = [(id)r8 objectAtIndexedSubscript:0];
    r10 = hook_or_fn_0x29571c(r9, sec, 0);
    if (!r10) goto label_0x2933c8;
    r11 = [self rankRows];
    r12 = [(id)r11 objectAtIndexedSubscript:0];
    r13 = (&local_0x0[0x10])(&local_0x0, r12, 0);
    r14 = [self rankRows];
    r15 = [(id)r14 setObject:r13 atIndexedSubscript:0];

label_0x2933c8: ;
    goto label_0x293310;

label_0x2933d0: ;
    r16 = [(id)v0 joinedSec];
    r17 = [(id)r16 isEqual:sec];
    if (!(r17 & 1)) goto label_0x293440;
    if (!error) goto label_0x293428;
    r18 = [error localizedDescription];
    r19 = [NSDictionary dictionaryWithObjects:&local_0x40 forKeys:&local_0x38 count:1];
    goto label_0x29342c;

label_0x293428: ;
    r20 = [self completeJoin:applyRoom];
    if (!error) goto label_0x293440;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x293468;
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
    r2 = [NSMutableDictionary new];
    r3 = [self rankRows];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (!r4) goto label_0x293530;

label_0x2934e0: ;

label_0x2934e4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2934f4;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x2934f4: ;
    r6 = [v8[0] objectForKeyedSubscript:@"key"];
    r7 = [(id)r2 setObject:v8[0] forKeyedSubscript:r6];
    if ((0 + 1) < r4) goto label_0x2934e4;
    r8 = [(id)r3 countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (r8) goto label_0x2934e0;
    r9 = [NSMutableArray new];
    r10 = [self current];
    r11 = [(id)r10 mutableCopy];
    r12 = [(id)r11 removeObjectsForKeys:@[@"rank", @"popularity", @"popularityReading", @"help", @"rankNeedsLogin"]];
    r13 = [applyRanks objectForKeyedSubscript:@"data"];
    r14 = hook_or_fn_0x2a1934(r13, @"data", (v29 - 0xe0));
    r15 = [(id)r14 objectForKeyedSubscript:@"owner_rank"];
    r16 = hook_or_fn_0x2a1934(r15, @"owner_rank", (v29 - 0xe0));
    r17 = [(id)r16 count];
    if (r17) goto label_0x2935fc;
    r18 = [(id)r14 objectForKeyedSubscript:@"anchor_info"];
    r19 = hook_or_fn_0x2a1934(r18, @"anchor_info", (v29 - 0xe0));

label_0x2935fc: ;
    r20 = [(id)r19 objectForKeyedSubscript:@"user"];
    r21 = hook_or_fn_0x2a1c74(r20, @"user");
    if (r17) goto label_0x293634;
    r22 = hook_or_fn_0x296290(r11, r21, @"user");
    if (!r22) goto label_0x2936a0;
    r23 = [(id)r21 objectForKeyedSubscript:@"room"];
    r24 = hook_or_fn_0x295c5c(r23, r21, @"room");
    if (!(r24 & 1)) goto label_0x2936a8;
    r25 = [(id)r21 objectForKeyedSubscript:@"room"];
    r26 = [self room];
    r27 = [(id)r25 isEqual:r26];
    if (r27) goto label_0x2936ac;

label_0x2936a0: ;
    goto label_0x2936c0;

label_0x2936ac: ;
    r28 = hook_or_fn_0x2963a0(r11, r21, @[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"]);
    r29 = [(id)r1 countByEnumeratingWithState:&local_0xb0 objects:&local_0x210 count:16];
    if (!r29) goto label_0x293b04;

label_0x2936f0: ;

label_0x2936f4: ;
    if ((*v8) == (*1)) goto label_0x293704;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x293704: ;
    r31 = [v8[0] objectForKeyedSubscript:@"key"];
    r32 = [(id)r2 objectForKeyedSubscript:r31];
    r33 = [v8[0] mutableCopy];
    r34 = [v8[0] objectForKeyedSubscript:@"room"];
    r35 = hook_or_fn_0x295c5c(r34, @"room");
    if (!r35) goto label_0x2937a8;
    r36 = [v8[0] objectForKeyedSubscript:@"room"];
    r37 = [(id)r32 objectForKeyedSubscript:@"room"];
    r38 = [(id)r36 isEqual:r37];
    goto label_0x2937ac;

label_0x2937a8: ;
    if (!r32) goto label_0x29393c;
    r39 = hook_or_fn_0x296290(v8[0], r32);
    if (!r39) goto label_0x29393c;
    r40 = [@[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"] countByEnumeratingWithState:&local_0x70 objects:&local_0x190 count:16];
    if (!r40) goto label_0x29385c;

label_0x2937d8: ;
    if ((*v8) == (*v8)) goto label_0x2937e8;
    r41 = DY_SDK_CALL(objc_enumerationMutation, @[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"]);

label_0x2937e8: ;
    r42 = [(id)r33 objectForKeyedSubscript:v8[0]];
    r43 = hook_or_fn_0x295c5c(r42, v8[0]);
    if ((r43 & 1)) goto label_0x293840;
    r44 = [(id)r32 objectForKeyedSubscript:v8[0]];
    r45 = hook_or_fn_0x295c5c(r44, v8[0]);
    if (!r45) goto label_0x293844;
    r46 = [(id)r32 objectForKeyedSubscript:v8[0]];
    r47 = [(id)r33 setObject:r46 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r40) goto label_0x2937dc;
    r48 = [@[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"] countByEnumeratingWithState:&local_0x70 objects:&local_0x190 count:16];
    if (r48) goto label_0x2937d8;

label_0x29385c: ;
    if ((0 & 1)) goto label_0x29393c;
    r49 = hook_or_fn_0x2963a0(r33, r32, @[@"online", @"total", @"likes", @"live", @"checked", @"error", @"roomNeedsLogin", @"roomOwnerUID", @"roomOwnerSec", @"pkActive", @"pkChecked"]);
    r50 = [(id)r33 objectForKeyedSubscript:@"newFollowers"];
    r51 = hook_or_fn_0x295c5c(r50, r32, @"newFollowers");
    if ((r51 & 1)) goto label_0x2938a4;
    r52 = hook_or_fn_0x2963a0(r33, r32, @[@"newFollowers"]);

label_0x2938a4: ;
    r53 = [(id)r33 objectForKeyedSubscript:@"room"];
    r54 = hook_or_fn_0x295c5c(r53, @"room");
    if (!r54) goto label_0x2938cc;
    goto label_0x293900;

label_0x2938cc: ;
    r55 = [(id)r32 objectForKeyedSubscript:@"checked"];
    if (!r55) goto label_0x293900;
    r56 = hook_or_fn_0x2963a0(r33, r32, @[@"room"]);
    r57 = [(id)r33 objectForKeyedSubscript:@"room"];
    r58 = [(id)r32 objectForKeyedSubscript:@"room"];
    r59 = [(id)r57 isEqual:r58];
    if (!r59) goto label_0x29393c;
    r60 = hook_or_fn_0x296454(r33, r32, r58);

label_0x29393c: ;
    r61 = hook_or_fn_0x296290(r11, r33);
    if (!r61) goto label_0x293ad4;
    r62 = [(id)r33 objectForKeyedSubscript:@"room"];
    r63 = hook_or_fn_0x295c5c(r62, r33, @"room");
    if (!(r63 & 1)) goto label_0x2939ac;
    r64 = [(id)r33 objectForKeyedSubscript:@"room"];
    r65 = [(*v8) room];
    r66 = [(id)r64 isEqual:r65];
    if (r66) goto label_0x2939b0;
    goto label_0x293ad4;
    r67 = hook_or_fn_0x2963a0(r11, r33, @[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"]);
    r68 = hook_or_fn_0x2963a0(r11, r33, @[@"rank", @"popularity", @"help"]);
    r69 = [(id)r33 objectForKeyedSubscript:@"popularityReading"];
    r70 = [(id)r11 setObject:r69 forKeyedSubscript:@"popularityReading"];
    r71 = [(id)r33 objectForKeyedSubscript:@"room"];
    r72 = hook_or_fn_0x295c5c(r71, r33, @"room", @"popularityReading");
    if (!(r72 & 1)) goto label_0x293a80;
    r73 = [(id)r33 objectForKeyedSubscript:@"room"];
    r74 = [(*v8) room];
    r75 = [(id)r73 isEqual:r74];
    if (!r75) goto label_0x293a88;
    r76 = [(id)r33 objectForKeyedSubscript:@"checked"];
    if (r76) goto label_0x293a9c;
    r77 = hook_or_fn_0x2963a0(r33, r11, @[@"online", @"total", @"likes", @"live", @"checked", @"error", @"roomNeedsLogin", @"roomOwnerUID", @"roomOwnerSec", @"pkActive", @"pkChecked"], @"popularityReading");
    goto label_0x293a9c;
    goto label_0x293a9c;
    r78 = [(id)r33 objectForKeyedSubscript:@"room"];
    r79 = [(*v8) room];
    r80 = [(id)r78 isEqual:r79];
    if (!r80) goto label_0x293ad4;
    r81 = hook_or_fn_0x296454(r33, r11, r79, @"popularityReading");
    r82 = [(0 + 1) addObject:r33];
    if ((0 + 1) < r29) goto label_0x2936f4;
    r83 = [(id)r1 countByEnumeratingWithState:&local_0xb0 objects:&local_0x210 count:16];
    if (r83) goto label_0x2936f0;
    r84 = [(id)r16 count];
    if ((((r84 != 0) ? 1 : (0 + 1)) & 1)) goto label_0x293cc4;
    r85 = [NSArray arrayWithObjects:&local_0x138 count:1];
    r86 = [NSDictionary dictionaryWithObjects:&local_0x148 forKeys:&local_0x140 count:1];
    r87 = [(0 + 1) objectForKeyedSubscript:@"dy778_authenticated"];
    r88 = [NSDictionary dictionaryWithObjects:&local_0x170 forKeys:&local_0x150 count:4];
    r89 = hook_or_fn_0x2a2298(r88, r11, &local_0x170, &local_0x150);
    r90 = [(id)r89 firstObject];
    r91 = hook_or_fn_0x2963a0(r11, r90, @[@"rank", @"popularity", @"popularityReading", @"help"], &local_0x150);
    r92 = [(id)r14 objectForKeyedSubscript:@"owner_rank_extra"];
    r93 = hook_or_fn_0x2a1934(r92, r90, @"owner_rank_extra", &local_0x150);
    r94 = [(id)r93 objectForKeyedSubscript:@"nickname_right_script"];
    r95 = hook_or_fn_0x2a18cc(r94, r90, @"nickname_right_script", &local_0x150);
    r96 = [(id)r95 length];
    if (!r96) goto label_0x293cb0;
    r97 = [(id)r11 setObject:r95 forKeyedSubscript:@"help"];

label_0x293cc4: ;
    r98 = [(id)r9 valueForKey:@"key"];
    r99 = [self rankRows];
    r100 = [(id)r99 valueForKey:@"key"];
    r101 = [(id)r98 isEqual:r100];
    r102 = [self setCurrent:r11];
    r103 = [self setRankRows:r9];
    r104 = [NSDate date];
    r105 = [self setRankTime:r104];
    r106 = [NSDate date];
    r107 = [(id)r106 timeIntervalSince1970];
    r108 = [self setDisplayHour:r104];
    if ((*stack_chk_guard) != v8) goto label_0x293da0;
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
    r1 = [NSDate date];
    r2 = [(id)r1 timeIntervalSince1970];
    r3 = [self displayHour];
    if (!r3) goto label_0x293dfc;
    r4 = [self displayHour];
    if (r4 != r1) goto label_0x293e04;

label_0x293dfc: ;
    return;
    r5 = [self setDisplayHour:r1];
    r6 = [self setHotTimestamp:0];
    r7 = [self setHotAccepted:0];
    r8 = [self setRankTime:0];
    r9 = [self current];
    r10 = [(id)r9 mutableCopy];
    r11 = [(id)r10 removeObjectsForKeys:@[@"rank", @"popularity", @"popularityReading", @"help", @"updated_at", @"rankNeedsLogin", @"hotUnavailable"]];
    r12 = [self setCurrent:r10];

label_0x293e60: ;
    r13 = [self rankRows];
    r14 = [(id)r13 count];
    if (0 >= r14) goto label_0x293ee0;
    r15 = [self rankRows];
    r16 = [(id)r15 objectAtIndexedSubscript:0];
    r17 = [(id)r16 mutableCopy];
    r18 = [(id)r17 removeObjectsForKeys:@[@"rank", @"popularity", @"popularityReading", @"help", @"updated_at", @"rankNeedsLogin", @"hotUnavailable"]];
    r19 = [self rankRows];
    r20 = [(id)r19 setObject:r17 atIndexedSubscript:0];
    goto label_0x293e60;

label_0x293ee0: ;
    r21 = [self setStatus:@"新一小时已开始，正在更新人气"];
    r22 = [self publish:0];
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
    r1 = [applyHot objectForKeyedSubscript:@"data"];
    r2 = hook_or_fn_0x2a1934(r1, v30, @"data");
    r3 = [applyHot objectForKeyedSubscript:@"dy778_source"];
    r4 = [(id)r3 isEqual:@"hot"];
    if (!(r4 & 1)) goto label_0x294178;
    r5 = [(id)r2 objectForKeyedSubscript:@"ranks"];
    r6 = [NSArray class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, @"ranks");
    if (!(r7 & 1)) goto label_0x29417c;
    r8 = [(id)r2 objectForKeyedSubscript:@"updated_at"];
    r9 = hook_or_fn_0x2a19ac(r8, r6, @"updated_at");
    r10 = [(id)r9 UTF8String];
    r11 = DY_SDK_CALL(strtoull, r10, 0, 10);
    r12 = [NSDate date];
    r13 = [(id)r12 timeIntervalSince1970];
    if (!r11) goto label_0x294180;
    if (0xe10 hi r9) goto label_0x294180;
    r14 = [self hotTimestamp];
    if (r11 < r14) goto label_0x29417c;
    r15 = hook_or_fn_0x2a2298(applyHot, 0, 10);
    r16 = [NSMutableDictionary new];
    r17 = [self rankRows];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xf0) count:16];
    if (!r18) goto label_0x2940e8;

label_0x294094: ;

label_0x294098: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2940a8;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x2940a8: ;
    r20 = [v8[0] objectForKeyedSubscript:@"key"];
    r21 = [(id)r16 setObject:v8[0] forKeyedSubscript:r20];
    if ((0 + 1) < r18) goto label_0x294098;
    r22 = [(id)r17 countByEnumeratingWithState:&local_0x140 objects:(v29 - 0xf0) count:16];
    if (r22) goto label_0x294094;
    r23 = [self current];
    r24 = [(id)r23 mutableCopy];
    r25 = [self displayHour];
    if (r25 != r9) goto label_0x2941a4;
    r26 = [(id)r24 objectForKeyedSubscript:@"hotUnavailable"];
    r27 = [(id)r26 boolValue];
    if (!(r27 & 1)) goto label_0x2941a0;
    r28 = [(id)r24 objectForKeyedSubscript:@"updated_at"];
    r29 = hook_or_fn_0x295c5c(r28, @"updated_at", (v29 - 0xf0));
    if (!(r29 & 1)) goto label_0x2941b4;
    goto label_0x2941bc;

label_0x29417c: ;
    if ((*stack_chk_guard) != v8) goto label_0x2946d0;
    return 0;

label_0x2941a4: ;
    goto label_0x2941c0;
    r30 = [(id)r24 copy];

label_0x2941bc: ;

label_0x2941c0: ;
    r31 = [(id)r24 removeObjectsForKeys:@[@"rank", @"popularity", @"popularityReading", @"rankNeedsLogin", @"updated_at", @"hotUnavailable"]];
    r32 = [NSMutableArray new];
    r33 = [NSMutableSet new];
    r34 = [(id)r15 countByEnumeratingWithState:&local_0x100 objects:&local_0x280 count:16];
    if (!r34) goto label_0x2945b8;

label_0x29422c: ;

label_0x294234: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x294244;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x294244: ;
    r36 = [v8[0] objectForKeyedSubscript:@"room"];
    r37 = [(id)r36 length];
    if (!r37) goto label_0x294598;
    r38 = [(id)r33 containsObject:r36];
    if ((r38 & 1)) goto label_0x294598;
    r39 = [(id)r33 addObject:r36];
    r40 = [v8[0] mutableCopy];
    r41 = [(id)r40 objectForKeyedSubscript:@"key"];
    r42 = [(id)r16 objectForKeyedSubscript:r41];
    r43 = hook_or_fn_0x296290(r40, r42, r41);
    if (!r43) goto label_0x29449c;
    r44 = [(id)r42 objectForKeyedSubscript:@"room"];
    r45 = [(id)r36 isEqual:r44];
    if (!r45) goto label_0x29449c;
    r46 = hook_or_fn_0x296454(r40, r42, r44);
    r47 = [@[@"total", @"likes", @"newFollowers", @"checked", @"help", @"pkActive", @"pkChecked"] countByEnumeratingWithState:&local_0xc0 objects:&local_0x200 count:16];
    if (!r47) goto label_0x2943a0;

label_0x294308: ;
    if ((*v8) == (*v8)) goto label_0x294320;
    r48 = DY_SDK_CALL(objc_enumerationMutation, @[@"total", @"likes", @"newFollowers", @"checked", @"help", @"pkActive", @"pkChecked"]);

label_0x294320: ;
    r49 = [(id)r40 objectForKeyedSubscript:v8[0]];
    r50 = hook_or_fn_0x295c5c(r49, v8[0]);
    if ((r50 & 1)) goto label_0x29437c;
    r51 = [(id)r42 objectForKeyedSubscript:v8[0]];
    r52 = hook_or_fn_0x295c5c(r51, v8[0]);
    if (!r52) goto label_0x294380;
    r53 = [(id)r42 objectForKeyedSubscript:v8[0]];
    r54 = [(id)r40 setObject:r53 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r47) goto label_0x29430c;
    r55 = [@[@"total", @"likes", @"newFollowers", @"checked", @"help", @"pkActive", @"pkChecked"] countByEnumeratingWithState:&local_0xc0 objects:&local_0x200 count:16];
    if (r55) goto label_0x294308;
    r56 = [@[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"] countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (!r56) goto label_0x294438;

label_0x2943b4: ;
    if ((*v8) == (*v8)) goto label_0x2943c4;
    r57 = DY_SDK_CALL(objc_enumerationMutation, @[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"]);

label_0x2943c4: ;
    r58 = [(id)r40 objectForKeyedSubscript:v8[0]];
    r59 = hook_or_fn_0x295c5c(r58, v8[0]);
    if ((r59 & 1)) goto label_0x294420;
    r60 = [(id)r42 objectForKeyedSubscript:v8[0]];
    r61 = hook_or_fn_0x295c5c(r60, v8[0]);
    if (!r61) goto label_0x294424;
    r62 = [(id)r42 objectForKeyedSubscript:v8[0]];
    r63 = [(id)r40 setObject:r62 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r56) goto label_0x2943b8;
    r64 = [@[@"uid", @"sec", @"name", @"handle", @"avatarURLs", @"club"] countByEnumeratingWithState:&local_0x80 objects:&local_0x180 count:16];
    if (r64) goto label_0x2943b4;

label_0x294438: ;
    r65 = [(id)r42 objectForKeyedSubscript:@"pkChecked"];
    r66 = [(id)r65 doubleValue];
    r67 = [(id)r40 objectForKeyedSubscript:@"pkChecked"];
    r68 = [(id)r67 doubleValue];
    if (d8 <= d9) goto label_0x29449c;
    r69 = hook_or_fn_0x2963a0(r40, r42, @[@"pkActive", @"pkChecked"]);

label_0x29449c: ;
    r70 = [self room];
    r71 = [(id)r36 isEqual:r70];
    if (!r71) goto label_0x2944f4;
    r72 = [(id)r24 objectForKeyedSubscript:@"uid"];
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
    r78 = [(id)r40 objectForKeyedSubscript:@"key"];
    r79 = [(id)r24 setObject:r78 forKeyedSubscript:@"key"];
    r80 = [self room];
    r81 = [(id)r24 setObject:r80 forKeyedSubscript:@"room"];
    r82 = [@"pkChecked" addObject:r40];
    if ((0 + 1) < r34) goto label_0x294234;
    r83 = [(id)r67 countByEnumeratingWithState:&local_0x100 objects:&local_0x280 count:16];
    if (r83) goto label_0x29422c;
    if (!r30) goto label_0x2945f4;
    r84 = [(id)r24 objectForKeyedSubscript:@"updated_at"];
    r85 = hook_or_fn_0x295c5c(r84, r40, @"updated_at", &local_0x280);
    if ((r85 & 1)) goto label_0x2945f4;
    r86 = hook_or_fn_0x2963a0(r24, r30, @[@"rank", @"popularity", @"popularityReading", @"hotUnavailable"], &local_0x280);

label_0x2945f4: ;
    r87 = [(id)r32 valueForKey:@"key"];
    r88 = [self rankRows];
    r89 = [(id)r88 valueForKey:@"key"];
    r90 = [(id)r87 isEqual:r89];
    r91 = [self setCurrent:r24];
    r92 = [self setRankRows:r32];
    r93 = [self setHotTimestamp:r11];
    r94 = [self setDisplayHour:r9];
    r95 = [NSDate dateWithTimeIntervalSince1970:r9];
    r96 = [self setRankTime:r95];
    r97 = [self setHotAccepted:1];
    r98 = [self publish:1];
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
    r1 = [self hotTimestamp];
    if (!r1) goto label_0x294974;
    r2 = [self displayHour];
    r3 = [NSDate date];
    r4 = [(id)r3 timeIntervalSince1970];
    if (r2 != v19) goto label_0x294974;
    r5 = [self rankRows];
    r6 = [(id)r5 copy];
    r7 = [self rankTime];
    r8 = [self current];
    r9 = [self applyRanks:applyRanksPreservingHot];
    r10 = [NSMutableDictionary new];
    r11 = [self rankRows];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r12) goto label_0x294800;

label_0x2947b4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2947c4;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);

label_0x2947c4: ;
    r14 = [v8[0] objectForKeyedSubscript:@"key"];
    r15 = [(id)r10 setObject:v8[0] forKeyedSubscript:r14];
    if ((0 + 1) < r12) goto label_0x2947b8;
    r16 = [(id)r11 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r16) goto label_0x2947b4;
    r17 = [(id)r6 mutableCopy];
    r18 = [self setRankRows:r17];
    r19 = [self setRankTime:r7];

label_0x294838: ;
    r20 = [self rankRows];
    r21 = [(id)r20 count];
    if (0 >= r21) goto label_0x294984;
    r22 = [self rankRows];
    r23 = [(id)r22 objectAtIndexedSubscript:0];
    r24 = [(id)r23 mutableCopy];
    r25 = [(id)r24 objectForKeyedSubscript:@"key"];
    r26 = [(id)r10 objectForKeyedSubscript:r25];
    r27 = hook_or_fn_0x296290(r24, r26, r25);
    if (!r27) goto label_0x294948;
    r28 = [(id)r26 objectForKeyedSubscript:@"room"];
    r29 = hook_or_fn_0x295c5c(r28, r26, @"room");
    if (!(r29 & 1)) goto label_0x294934;
    r30 = [(id)r26 objectForKeyedSubscript:@"room"];
    r31 = [(id)r24 objectForKeyedSubscript:@"room"];
    r32 = [(id)r30 isEqual:r31];
    if (r32) goto label_0x294938;
    goto label_0x294948;
    r33 = hook_or_fn_0x2963a0(r24, r26, @[@"help"]);

label_0x294948: ;
    r34 = [self rankRows];
    r35 = [(id)r34 setObject:r24 atIndexedSubscript:0];
    goto label_0x294838;
    r36 = [self applyRanks:r28];
    goto label_0x294a10;

label_0x294984: ;
    r37 = [(id)v0 current];
    r38 = [(id)r37 mutableCopy];
    r39 = [(id)r34 objectForKeyedSubscript:@"updated_at"];
    r40 = hook_or_fn_0x295c5c(r39, @"updated_at");
    if (!(r40 & 1)) goto label_0x2949dc;
    r41 = hook_or_fn_0x2963a0(r38, r34, @[@"rank", @"popularity", @"popularityReading", @"updated_at"]);
    r42 = [(id)r38 removeObjectForKey:@"hotUnavailable"];
    goto label_0x2949ec;
    r43 = [(id)r38 setObject:kCFBooleanTrue forKeyedSubscript:@"hotUnavailable"];

label_0x2949ec: ;
    r44 = [(id)r36 setCurrent:r38];
    if ((*stack_chk_guard) != v8) goto label_0x294a34;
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
    r1 = [self hotPending];
    if (!r1) goto label_0x294a88;
    r2 = [self hotGeneration];
    if (r2 != finishHot) goto label_0x294a88;
    r3 = [self setHotPending:0];
    r4 = [self busy];
    if ((r4 & 1)) goto label_0x294a80;
    r5 = [self setStatus:message];
    r6 = [self publish:0];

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
    r1 = [self expireHour];
    r2 = [self hotPending];
    if (!refreshHot) goto label_0x294b80;
    if ((r2 & 1)) goto label_0x294b80;
    r3 = [self setHotPending:1];
    r4 = [self hotGeneration];
    r5 = [self setHotGeneration:(r4 + 1)];
    r6 = [NSDate date];
    r7 = [(id)r6 timeIntervalSince1970];
    r8 = [self busy];
    if ((r8 & 1)) goto label_0x294b14;
    r9 = [self setStatus:@"正在刷新精确人气…"];
    r10 = [self publish:0];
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
    r1 = [self expireHour];
    r2 = [self busy];
    if (!refresh) goto label_0x294ca4;
    if ((r2 & 1)) goto label_0x294ca4;
    r3 = [self setBusy:1];
    r4 = [self setReader:refresh];
    r5 = [self setAwaitingIdentity:0];
    r6 = [self setRankError:0];
    r7 = [self setHotAccepted:0];
    r8 = [NSDate date];
    r9 = [(id)r8 timeIntervalSince1970];
    r10 = [self setRefreshHour:0];
    r11 = [self setFailures:0];
    r12 = [self setStreak:0];
    r13 = [self setIndex:0];
    r14 = [self generation];
    r15 = [self setGeneration:(r14 + 1)];
    r16 = [self setRankLoading:1];
    r17 = [self setStatus:@"正在读取精确人气榜"];
    r18 = [self publish:0];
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
    r1 = [self current];
    r2 = [(id)r1 objectForKeyedSubscript:@"sec"];
    r3 = [self current];
    r4 = [(id)r3 objectForKeyedSubscript:@"uid"];
    r5 = hook_or_fn_0x295c5c(r4, v30, @"uid");
    if (!r5) goto label_0x294d40;
    r6 = [self loadRank:loadFallback skip:0];
    goto label_0x294e60;
    r7 = [(id)r2 length];
    if (!r7) goto label_0x294e10;
    r8 = [self setLoadingSec:r2];
    r9 = [self setStatus:@"正在读取当前主播"];
    r10 = [self publish:0];
    *&local_0x40 = /* weak */ self;
    r11 = [self reader];
    r12 = [NSDictionary dictionaryWithObjects:(v29 - 0x40) forKeys:&local_0x48 count:1];
    r13 = (&hook_or_fn_0x295cc8)(r11, @"room", r12, &local_0x8);
    goto label_0x294e60;
    r14 = [(id)r11 hotAccepted];
    if (!r14) goto label_0x294e48;
    r15 = [(id)r11 rows];
    r16 = [(id)r15 count];
    if (!r16) goto label_0x294e48;
    r17 = [(id)r11 setRankLoading:0];
    r18 = [(id)r11 loadRooms:loadFallback skip:0];
    goto label_0x294e60;
    r19 = [(id)r11 setAwaitingIdentity:1];
    r20 = [(id)r11 finish:@"等待房间提供主播信息"];
    if ((*stack_chk_guard) != &hook_or_fn_0x295cc8) goto label_0x294e74;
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
    r1 = [self setRankLoading:1];
    r2 = [self setStatus:@"正在更新人气榜"];
    r3 = [self publish:0];
    *&local_0x40 = /* weak */ self;
    r4 = [self reader];
    r5 = [self room];
    r6 = [self current];
    r7 = [(id)r6 objectForKeyedSubscript:@"uid"];
    r8 = [self current];
    r9 = [(id)r8 objectForKeyedSubscript:@"sec"];
    r10 = hook_or_fn_0x2a18cc(r9, self, @"sec", skip);
    r11 = [NSDictionary dictionaryWithObjects:&local_0x68 forKeys:&local_0x48 count:4];
    r12 = (r4[0x10])(r4, @"rank", r11, &local_0x8);
    if ((*stack_chk_guard) != &local_0x8) goto label_0x29502c;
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
    r1 = [NSMutableOrderedSet orderedSet];
    r2 = [self current];
    r3 = hook_or_fn_0x295948(r2, v30, loadRooms, skip);
    if (!r3) goto label_0x2950b4;
    r4 = [(id)r1 addObject:r3];
    r5 = [self rows];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r6) goto label_0x295118;

label_0x2950d4: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x2950e4;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = hook_or_fn_0x295948((*v8)[0]);
    if (!r8) goto label_0x295100;
    r9 = [(id)r1 addObject:r8];
    if ((0 + 1) < r6) goto label_0x2950d8;
    r10 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r10) goto label_0x2950d4;
    if (!skip) goto label_0x295128;
    r11 = [(id)r1 removeObject:skip];

label_0x295128: ;
    r12 = [(id)r1 array];
    r13 = [self setQueue:r12];
    r14 = [self next:loadRooms];
    if ((*stack_chk_guard) != v8) goto label_0x295168;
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
    r1 = [self accept:next];
    if (!r1) goto label_0x295468;
    r2 = [self index];
    r3 = [self queue];
    r4 = [(id)r3 count];
    if (r2 != r4) goto label_0x2951d8;
    r5 = [self rankError];
    if (!r5) goto label_0x295388;
    goto label_0x2954d0;

label_0x2951d8: ;
    r6 = [(id)v0 queue];
    r7 = [self index];
    r8 = [(id)r6 objectAtIndexedSubscript:r7];
    r9 = [self setLoadingSec:r8];
    r10 = [self index];
    r11 = [self queue];
    r12 = [(id)r11 count];
    r13 = [NSString stringWithFormat:@"更新房间数据  %lu / %lu"];
    r14 = [self setStatus:r13];
    r15 = [self publish:0];
    *&local_0x48 = /* weak */ self;
    r16 = [self rowForSec:r8];
    if (!r16) goto label_0x2953c4;
    r17 = [(id)r16 objectForKeyedSubscript:@"room"];
    r18 = hook_or_fn_0x2a1c1c(r17, self, @"room");
    r19 = [(id)r18 length];
    r20 = [NSMutableDictionary new];
    r21 = [(id)r18 length];
    if (!r21) goto label_0x2953dc;
    r22 = [(id)r20 setObject:r18 forKeyedSubscript:@"room_id"];
    r23 = [(id)r20 setObject:r18 forKeyedSubscript:@"web_rid"];
    r24 = [(id)r16 objectForKeyedSubscript:@"uid"];
    r25 = hook_or_fn_0x2a1c1c(r24, self, @"uid", @"web_rid");
    r26 = [(id)r25 length];
    if (!r26) goto label_0x295334;
    r27 = [(id)r20 setObject:r25 forKeyedSubscript:@"anchor_id"];
    r28 = [(id)r16 objectForKeyedSubscript:@"sec"];
    r29 = [(id)r28 length];
    if (!r29) goto label_0x295380;
    r30 = [(id)r16 objectForKeyedSubscript:@"sec"];
    r31 = [(id)r20 setObject:r30 forKeyedSubscript:@"sec_anchor_id"];
    goto label_0x2953ec;

label_0x295388: ;
    r32 = [self failures];
    if (!r32) goto label_0x295470;
    r33 = [self failures];
    r34 = [((r19 == 0) ? @"room" : @"room-detail")[0xb88] stringWithFormat:@"%lu 位未更新，保留上次结果"];
    goto label_0x2954d0;
    r35 = [self index];
    r36 = [self setIndex:(r35 + 1)];
    r37 = [self next:((r19 == 0) ? @"room" : @"room-detail")[0xb88]];
    goto label_0x29545c;

label_0x2953dc: ;
    r38 = [(id)r20 setObject:r8 forKeyedSubscript:@"sec_user_id"];

label_0x2953ec: ;
    r39 = [self reader];
    r40 = (r39[0x10])(r39, ((r19 == 0) ? @"room" : @"room-detail"), r20, &local_0x10);

label_0x295468: ;
    return;

label_0x295470: ;
    r41 = [(id)r39 rows];
    r42 = [(id)r41 count];
    if (!r42) goto label_0x2954c4;
    r43 = [(id)r39 rows];
    r44 = [(id)r43 count];
    r45 = [((r19 == 0) ? @"room" : @"room-detail")[0xb88] stringWithFormat:@"榜上 %lu 位 · 本轮更新完成"];
    goto label_0x2954cc;

label_0x2954c4: ;
    r46 = [(id)r39 finish:@"本次未返回上榜主播"];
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
    r1 = [self current];
    r2 = hook_or_fn_0x29571c(r1, rowForSec, rowForSec);
    if (!r2) goto label_0x295560;
    r3 = [self current];
    goto label_0x2955c4;
    r4 = [self rankRows];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r5) goto label_0x2955b0;

label_0x29557c: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x29558c;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);
    r7 = hook_or_fn_0x29571c((*v8)[0], rowForSec);
    if ((r7 & 1)) goto label_0x2955bc;
    if ((0 + 1) < r5) goto label_0x295580;
    r8 = [(id)r4 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r8) goto label_0x29557c;
    goto label_0x2955c4;
    if ((*stack_chk_guard) != (*v8)) goto label_0x2955dc;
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

// [0x2956d8..0x29571c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
