// ============================================================================
//  DY778LAPKContributions.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAPKContributions : NSObject
//  Layout    : Binary Class @ 0x885020 | Instance Size: 104 bytes
//  Members   : 12 ivars, 12 properties, 34 methods, 6 helper/hook funcs
//  Class Refs: DY778LAClient, DY778LAPush, NSArray, NSDecimalNumber, NSDictionary, NSMutableArray, NSMutableDictionary, NSMutableOrderedSet (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x29a4d0..0x29a5d4]
DYVal hook_or_fn_0x29a4d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [(id)arg0 objectForKeyedSubscript:@"uid"];
    r2 = hook_or_fn_0x2a1c1c(r1, arg1, @"uid", arg3);
    if (!r2) goto label_0x29a544;
    r3 = [(id)r2 isEqual:@"111111"];
    if ((r3 & 1)) goto label_0x29a544;
    r4 = [(id)arg0 objectForKeyedSubscript:@"hidden"];
    r5 = [(id)r4 boolValue];
    if (!(r5 & 1)) goto label_0x29a5b4;

label_0x29a544: ;
    r6 = [(id)arg0 objectForKeyedSubscript:@"ledgerKey"];
    r7 = hook_or_fn_0x2a18cc(r6, @"ledgerKey");
    r8 = [(id)r7 length];
    if (!r8) goto label_0x29a598;
    r9 = [@"gift:" stringByAppendingString:r7];
    goto label_0x29a59c;

label_0x29a598: ;
    return 0;

label_0x29a5b4: ;
    r10 = [@"uid:" stringByAppendingString:r2];
    goto label_0x29a5a0;

label_0x29a59c: ;
label_0x29a5a0: ;
    return (DYVal)DYVal();
}

// [0x29a5d4..0x29ace8] // Refs: NSArray, NSMutableArray, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x29a5d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d8, local_0x258, local_0x2d8, local_0x358, local_0x370, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v0, v10, v2, v29, v8, v9;
    r1 = [NSMutableDictionary new];
    r2 = [NSMutableArray new];
    r3 = [(id)arg1 countByEnumeratingWithState:&local_0x190 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x29a764;

label_0x29a64c: ;

label_0x29a650: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x29a660;
    r4 = DY_SDK_CALL(objc_enumerationMutation, arg1);

label_0x29a660: ;
    r5 = [(id)arg1 objectForKeyedSubscript:v8[0]];
    r6 = hook_or_fn_0x2a1934(r5, v8[0]);
    r7 = [(id)r6 objectForKeyedSubscript:@"uid"];
    r8 = hook_or_fn_0x2a1c1c(r7, @"uid");
    r9 = [(id)r8 isEqual:v8[0]];
    if (!r9) goto label_0x29a73c;
    r10 = [(id)r6 objectForKeyedSubscript:@"source"];
    r11 = [(id)r10 isEqual:@"room_contribution"];
    if (!r11) goto label_0x29a744;
    r12 = [(id)r6 mutableCopy];
    r13 = [(id)r12 objectForKeyedSubscript:@"score"];
    r14 = hook_or_fn_0x2a19ac(r13, @"score");
    r15 = [(id)r12 setObject:r14 forKeyedSubscript:@"contribution"];
    r16 = [(id)r2 addObject:r12];
    goto label_0x29a740;
    if ((0 + 1) < r3) goto label_0x29a650;
    r17 = [(id)arg1 countByEnumeratingWithState:&local_0x190 objects:(v29 - 0xe0) count:16];
    if (r17) goto label_0x29a64c;
    r18 = hook_or_fn_0x2a1970(arg2, &local_0x190, (v29 - 0xe0));
    r19 = hook_or_fn_0x2a1970(arg0, &local_0x190, (v29 - 0xe0));
    r20 = [NSArray arrayWithObjects:&local_0x358 count:3];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x150 objects:&local_0x370 count:16];
    if (!r21) goto label_0x29abbc;

label_0x29a7f0: ;

label_0x29a7f4: ;
    if ((*v8) == (*r2)) goto label_0x29a80c;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x29a80c: ;
    r23 = [v8[v10] countByEnumeratingWithState:&local_0x110 objects:&local_0x2d8 count:16];
    if (!r23) goto label_0x29ab90;

label_0x29a83c: ;

label_0x29a840: ;
    if ((*v8) == v9) goto label_0x29a850;
    r24 = DY_SDK_CALL(objc_enumerationMutation, v8[v10]);

label_0x29a850: ;
    r25 = hook_or_fn_0x29a4d0(v8[0]);
    if (!r25) goto label_0x29ab68;
    r26 = [(id)r1 objectForKeyedSubscript:r25];
    if (!r26) goto label_0x29a89c;
    goto label_0x29a8a4;
    r27 = [NSMutableDictionary new];
    r28 = [@[@"uid", @"name", @"sec", @"ledgerKey", @"ledgerKeys", @"recipientUID", @"avatarURLs", @"gifts", @"hidden"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x258 count:16];
    if (!r28) goto label_0x29a950;

label_0x29a8c4: ;
    if (@selector(instances) == @selector(iconOnlyMode)) goto label_0x29a8dc;
    r29 = DY_SDK_CALL(objc_enumerationMutation, @[@"uid", @"name", @"sec", @"ledgerKey", @"ledgerKeys", @"recipientUID", @"avatarURLs", @"gifts", @"hidden"]);

label_0x29a8dc: ;
    r30 = [v8[0] objectForKeyedSubscript:v8[0]];
    r31 = [NSArray class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r30, r31, v8[0]);
    if (!(r32 & 1)) goto label_0x29a910;
    r33 = [(id)r30 count];
    if (!r33) goto label_0x29a930;

label_0x29a910: ;
    if (!r30) goto label_0x29a930;
    r34 = DY_SDK_CALL(objc_opt_respondsToSelector, r30, @selector(length));
    if (!(r34 & 1)) goto label_0x29a928;
    r35 = [(id)r30 length];
    if (!r35) goto label_0x29a930;
    r36 = [(id)r27 setObject:r30 forKeyedSubscript:v8[0]];
    if ((0 + 1) < r28) goto label_0x29a8d0;
    r37 = [@[@"uid", @"name", @"sec", @"ledgerKey", @"ledgerKeys", @"recipientUID", @"avatarURLs", @"gifts", @"hidden"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x258 count:16];
    if (r37) goto label_0x29a8c4;

label_0x29a950: ;
    if (@selector(length) == @selector(iconOnlyMode)) goto label_0x29a97c;
    r38 = hook_or_fn_0x29af28(v8[0]);
    goto label_0x29a9a8;

label_0x29a97c: ;
    r39 = [(id)v0 objectForKeyedSubscript:@"contribution"];
    r40 = hook_or_fn_0x2a1ab4(r39, @"contribution");

label_0x29a9a8: ;
    r41 = [(id)r40 length];
    if (!r41) goto label_0x29aa68;
    r42 = [(id)r27 setObject:r40 forKeyedSubscript:@"contribution"];
    if (@selector(length) == @selector(iconOnlyMode)) goto label_0x29a9fc;
    r43 = [v8[0] objectForKeyedSubscript:@"source"];
    r44 = hook_or_fn_0x2a18cc(r43, @"source", @"contribution");
    goto label_0x29aa04;

label_0x29a9fc: ;

label_0x29aa04: ;
    r45 = [(id)r27 setObject:v2 forKeyedSubscript:@"source"];
    if (@selector(length) == @selector(iconOnlyMode)) goto label_0x29aa48;
    r46 = [v8[0] objectForKeyedSubscript:@"sourceLabel"];
    r47 = hook_or_fn_0x2a18cc(r46, @"sourceLabel", @"source");
    goto label_0x29aa50;

label_0x29aa48: ;

label_0x29aa50: ;
    r48 = [(id)r27 setObject:v2 forKeyedSubscript:@"sourceLabel"];
    if (@selector(length) == @selector(iconOnlyMode)) goto label_0x29aa68;

label_0x29aa68: ;
    r49 = [(id)r27 objectForKeyedSubscript:@"uid"];
    r50 = hook_or_fn_0x2a18cc(r49, @"uid");
    r51 = [(id)r27 setObject:r50 forKeyedSubscript:@"uid"];
    r52 = [(id)r27 objectForKeyedSubscript:@"name"];
    r53 = hook_or_fn_0x2a18cc(r52, @"name", @"uid");
    r54 = [(id)r27 setObject:r53 forKeyedSubscript:@"name"];
    r55 = [(id)r27 objectForKeyedSubscript:@"avatarURLs"];
    r56 = hook_or_fn_0x2a1970(r55, @"avatarURLs", @"name");
    r57 = [(id)r27 setObject:r56 forKeyedSubscript:@"avatarURLs"];
    r58 = [(id)r27 objectForKeyedSubscript:@"contribution"];
    r59 = hook_or_fn_0x2a18cc(r58, @"contribution", @"avatarURLs");
    r60 = [(id)r27 setObject:r59 forKeyedSubscript:@"contribution"];
    r61 = [(id)r1 setObject:r27 forKeyedSubscript:r25];
    if ((0 + 1) < r23) goto label_0x29a840;
    r62 = [@selector(length) countByEnumeratingWithState:&local_0x110 objects:&local_0x2d8 count:16];
    if (r62) goto label_0x29a83c;
    if ((v10 + 1) < r21) goto label_0x29a7f4;
    r63 = [(id)r20 countByEnumeratingWithState:&local_0x150 objects:&local_0x370 count:16];
    if (r63) goto label_0x29a7f0;
    r64 = [(id)r1 allValues];
    r65 = [(id)r64 sortedArrayUsingComparator:__global_block_0x29afbc];
    r66 = [NSMutableArray new];
    r67 = [(id)r65 countByEnumeratingWithState:&local_0x90 objects:&local_0x1d8 count:16];
    if (!r67) goto label_0x29acb0;

label_0x29ac20: ;

label_0x29ac24: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x29ac34;
    r68 = DY_SDK_CALL(objc_enumerationMutation, r65);

label_0x29ac34: ;
    r69 = [v8[0] mutableCopy];
    r70 = [(id)r66 count];
    r71 = [NSNumber numberWithUnsignedInteger:(r70 + 1)];
    r72 = [(id)r71 stringValue];
    r73 = [(id)r69 setObject:r72 forKeyedSubscript:@"rank"];
    r74 = [(id)r66 addObject:r69];
    r75 = [(id)r66 count];
    if (r75 == 0xc8) goto label_0x29acb0;
    if ((0 + 1) < r67) goto label_0x29ac24;
    r76 = [(id)r65 countByEnumeratingWithState:&local_0x90 objects:&local_0x1d8 count:16];
    if (r76) goto label_0x29ac20;
    if ((*stack_chk_guard) != v8) goto label_0x29ace4;
    return r66;

label_0x29ace4: ;

label_0x29a73c: ;
label_0x29a740: ;
label_0x29a744: ;
label_0x29a764: ;
label_0x29a89c: ;
label_0x29a8a4: ;
label_0x29a8d0: ;
label_0x29a928: ;
label_0x29a930: ;
label_0x29ab68: ;
label_0x29ab90: ;
label_0x29abbc: ;
label_0x29acb0: ;
    return (DYVal)DYVal();
}

// [0x29ace8..0x29af28] // Refs: NSMutableArray, NSMutableSet, NSNumber
DYVal hook_or_fn_0x29ace8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 mutableCopy];
    r2 = [(id)r1 setObject:arg1 forKeyedSubscript:@"members"];
    r3 = [NSMutableSet new];
    r4 = [NSMutableArray new];
    r5 = [(id)arg1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r5) goto label_0x29adf0;

label_0x29ad54: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x29ad68;
    r6 = DY_SDK_CALL(objc_enumerationMutation, arg1);

label_0x29ad68: ;
    r7 = hook_or_fn_0x29af28(v8[0]);
    r8 = [(id)r7 length];
    if (!r8) goto label_0x29add4;
    r9 = [v8[0] objectForKeyedSubscript:@"source"];
    r10 = hook_or_fn_0x2a18cc(r9, @"source");
    r11 = [(id)r3 addObject:r10];
    r12 = [v8[0] objectForKeyedSubscript:@"contribution"];
    r13 = [(id)r4 addObject:r12];
    if ((0 + 1) < r5) goto label_0x29ad5c;
    r14 = [(id)arg1 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r14) goto label_0x29ad54;
    r15 = [(id)r3 count];
    r16 = [NSNumber numberWithInt:(r15 hi 1)];
    r17 = [(id)r1 setObject:r16 forKeyedSubscript:@"mixedSources"];
    r18 = [(id)r3 count];
    if (r18 != 1) goto label_0x29ae84;
    r19 = [(id)arg1 firstObject];
    r20 = [(id)r19 objectForKey:@"sourceLabel"];
    r21 = hook_or_fn_0x2a18cc(r20, @"sourceLabel", @"mixedSources");
    goto label_0x29ae8c;

label_0x29ae84: ;

label_0x29ae8c: ;
    r22 = [(id)r1 setObject:@"" forKeyedSubscript:@"sourceLabel"];
    if (r18 != 1) goto label_0x29aeb0;
    r23 = [(id)r3 count];
    if (r23 != 1) goto label_0x29aee4;
    r24 = [(id)r4 count];
    if (!r24) goto label_0x29aee4;
    r25 = hook_or_fn_0x2a6864(r4, @"", @"sourceLabel");
    goto label_0x29aef0;

label_0x29aee4: ;

label_0x29aef0: ;
    r26 = [(id)r1 setObject:@"" forKeyedSubscript:@"visibleSum"];
    if (!0) goto label_0x29af04;
    if ((*stack_chk_guard) != v8) goto label_0x29af24;
    return r1;

label_0x29af24: ;

label_0x29ad5c: ;
label_0x29add4: ;
label_0x29adf0: ;
label_0x29aeb0: ;
label_0x29af04: ;
    return (DYVal)DYVal();
}

// [0x29af28..0x29afbc]
DYVal hook_or_fn_0x29af28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 objectForKeyedSubscript:@"source"];
    r2 = [(id)r1 isEqual:@"pk_contribution"];
    r3 = [(id)arg0 objectForKeyedSubscript:@"contribution"];
    if (!(r2 & 1)) goto label_0x29af9c;
    r4 = hook_or_fn_0x2a1ab4(r3, arg1, @"contribution", arg3);
    goto label_0x29afa8;

label_0x29af9c: ;
    r5 = hook_or_fn_0x2a19ac();
    return r5;

label_0x29afa8: ;
    return (DYVal)DYVal();
}

// [0x29afbc..0x29b0c8] // GlobalBlock struct @ 0x745630 | Refs: NSDecimalNumber
DYVal __global_block_invoke_0x29afbc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14;
    r1 = hook_or_fn_0x29af28(arg1, arg1, arg2, arg3);
    r2 = hook_or_fn_0x29af28(arg2, arg1, arg2, arg3);
    r3 = [(id)r1 length];
    if (!r3) goto label_0x29b008;
    r4 = [(id)r2 length];
    if (!r4) goto label_0x29b0a0;
    r5 = [(id)r2 length];
    if (!r5) goto label_0x29b018;
    r6 = [(id)r1 length];
    if (!r6) goto label_0x29b0a8;
    r7 = [(id)r1 length];
    if (!r7) goto label_0x29b06c;
    r8 = [(id)r2 length];
    if (!r8) goto label_0x29b06c;
    r9 = [NSDecimalNumber decimalNumberWithString:r2];
    r10 = [NSDecimalNumber decimalNumberWithString:r1];
    r11 = [(id)r9 compare:r10];
    if (r11) goto label_0x29b0ac;

label_0x29b06c: ;
    r12 = hook_or_fn_0x29a4d0(arg1);
    r13 = hook_or_fn_0x29a4d0(arg2);
    r14 = [(id)r12 compare:r13];
    goto label_0x29b0ac;

label_0x29b0a0: ;
    goto label_0x29b0ac;

label_0x29b0a8: ;
    return 1;

label_0x29b008: ;
label_0x29b018: ;
label_0x29b0ac: ;
    return (DYVal)DYVal();
}

// [0x29b0c8..0x29b3a8] // Refs: NSNumber, NSProcessInfo
DYVal hook_or_fn_0x29b0c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28;
    double d0 = 0.0;
    if (!*(arg0 + 0x30)) goto label_0x29b148;
    r1 = [(id)*(arg0 + 0x30) generation];
    if (r1 != arg0[0x38]) goto label_0x29b140;
    r2 = [(id)*(arg0 + 0x30) requests];
    r3 = [(id)r2 objectForKeyedSubscript:arg0[0x20]];
    if (r3 == arg0[0x28]) goto label_0x29b154;

label_0x29b148: ;
    return arg1;
    r4 = [(id)*(arg0 + 0x30) wanted];
    r5 = [(id)r4 containsObject:arg0[0x20]];
    if (!r5) goto label_0x29b148;
    r6 = [(id)*(arg0 + 0x30) requests];
    r7 = [(id)r6 removeObjectForKey:arg0[0x20]];
    if (!arg2) goto label_0x29b1d0;
    goto label_0x29b1e4;

label_0x29b1d0: ;
    r8 = hook_or_fn_0x2a388c(arg1);

label_0x29b1e4: ;
    r9 = [(id)r8 objectForKeyedSubscript:@"room"];
    r10 = hook_or_fn_0x2a1c1c(r9, @"room");
    if (!r10) goto label_0x29b274;
    r11 = [(id)r8 objectForKeyedSubscript:@"uid"];
    r12 = [(id)r11 isEqual:arg0[0x20]];
    if (!(r12 & 1)) goto label_0x29b270;
    r13 = [(id)r8 objectForKeyedSubscript:@"live"];
    r14 = [(id)r13 boolValue];
    if (!r14) goto label_0x29b274;
    r15 = [(id)*(arg0 + 0x30) subscribeAnchor:arg0[0x20] room:r10];
    goto label_0x29b364;
    r16 = [(id)*(arg0 + 0x30) failures];
    r17 = [(id)r16 objectForKeyedSubscript:arg0[0x20]];
    r18 = [(id)r17 unsignedIntegerValue];
    r19 = [NSNumber numberWithUnsignedInteger:(r18 + 1)];
    r20 = [(id)*(arg0 + 0x30) failures];
    r21 = [(id)r20 setObject:r19 forKeyedSubscript:arg0[0x20]];
    r22 = [NSProcessInfo processInfo];
    r23 = [(id)r22 systemUptime];
    r24 = [NSNumber numberWithDouble:(8 + d0)];
    r25 = [(id)*(arg0 + 0x30) retryAt];
    r26 = [(id)r25 setObject:r24 forKeyedSubscript:arg0[0x20]];
    r27 = [(id)*(arg0 + 0x30) changed];
    if (!r27) goto label_0x29b140;
    r28 = [(id)*(arg0 + 0x30) changed];
    return (r28[0x10])(r28, r24, arg0[0x20]);
    goto label_0x29b138;

label_0x29b138: ;
label_0x29b140: ;
label_0x29b154: ;
label_0x29b270: ;
label_0x29b274: ;
label_0x29b364: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAPKContributions

@implementation DY778LAPKContributions

// [0x2987e4..0x29886c]
- (id)initWithPrimary:(id)primary {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [super init];
    if (!r1) goto label_0x29885c;
    *(r1 + 0x18) = primary;
    r2 = [NSMutableDictionary new];
    *(r1 + 0x20) = r2;
    r3 = [NSMutableDictionary new];
    *(r1 + 0x28) = r3;
    r4 = [NSMutableDictionary new];
    *(r1 + 0x30) = r4;
    r5 = [NSMutableDictionary new];
    *(r1 + 0x38) = r5;
    r6 = [NSMutableDictionary new];
    *(r1 + 0x40) = r6;
    return r1;

label_0x29885c: ;
    return (id)DYVal();
}

// [0x29886c..0x2989a0]
- (void)closeRemoteRooms {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = [self generation];
    r2 = [self setGeneration:(r1 + 1)];
    r3 = [self rooms];
    r4 = [(id)r3 allValues];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (!r5) goto label_0x2988f8;

label_0x2988c4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2988d4;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x2988d4: ;
    r7 = [v8[0] setChanged:0];
    r8 = [v8[0] close];
    if ((0 + 1) < r5) goto label_0x2988c8;
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (r9) goto label_0x2988c4;
    r10 = [self requests];
    r11 = [(id)r10 allValues];
    r12 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r12) goto label_0x298958;

label_0x29892c: ;
    if ((*v8) == (*v8)) goto label_0x29893c;
    r13 = DY_SDK_CALL(objc_enumerationMutation, r11);
    r14 = [(*v8)[0] cancel];
    if ((0 + 1) < r12) goto label_0x298930;
    r15 = [(id)r11 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r15) goto label_0x29892c;
    r16 = [self rooms];
    r17 = [(id)r16 removeAllObjects];
    r18 = [self requests];
    r19 = [(id)r18 removeAllObjects];
    if ((*stack_chk_guard) != (*v8)) goto label_0x29899c;
    return;

label_0x29899c: ;

label_0x2988c8: ;
label_0x2988f8: ;
label_0x298930: ;
label_0x29893c: ;
label_0x298958: ;
    return;
}

// [0x2989a0..0x298a24]
- (void)stop {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [self closeRemoteRooms];
    r2 = [self retryAt];
    r3 = [(id)r2 removeAllObjects];
    r4 = [self failures];
    r5 = [(id)r4 removeAllObjects];
    r6 = [self metadata];
    r7 = [(id)r6 removeAllObjects];
    r8 = [self setWanted:0];
    r9 = [self setBattle:0];
    r10 = [self setLastTeams:0];
    [self setFrozen:0];
    return;
}

// [0x298a24..0x298b48]
- (void)retry {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [self retryAt];
    r2 = [(id)r1 removeAllObjects];
    r3 = [self failures];
    r4 = [(id)r3 removeAllObjects];
    r5 = [self rooms];
    r6 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r6) goto label_0x298b30;

label_0x298a90: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x298aa0;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r5);
    r8 = [self metadata];
    r9 = [(id)r8 objectForKeyedSubscript:(*v8)[0]];
    r10 = [(id)r9 objectForKeyedSubscript:@"room"];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x298b18;
    r12 = [self rooms];
    r13 = [(id)r12 objectForKeyedSubscript:(*v8)[0]];
    r14 = [(id)r13 connectAudienceRoom:r10 anchor:(*v8)[0]];
    if ((0 + 1) < r6) goto label_0x298a94;
    r15 = [(id)r5 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r15) goto label_0x298a90;
    if ((*stack_chk_guard) != (*v8)) goto label_0x298b44;
    return;

label_0x298b44: ;

label_0x298a94: ;
label_0x298aa0: ;
label_0x298b18: ;
label_0x298b30: ;
    return;
}

// [0x298b48..0x298cf8]
- (void)subscribeAnchor:(id)subscribeAnchor room:(id)room {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x40, local_0x48, local_0x8;
    if (!subscribeAnchor) goto label_0x298cd0;
    if (!room) goto label_0x298cd0;
    r1 = [self wanted];
    r2 = [(id)r1 containsObject:subscribeAnchor];
    if (!(r2 & 1)) goto label_0x298ccc;
    r3 = [self rooms];
    r4 = [(id)r3 objectForKeyedSubscript:subscribeAnchor];
    if (!r4) goto label_0x298bb0;
    goto label_0x298cc8;

label_0x298bb0: ;
    r5 = [self frozen];
    if ((r5 & 1)) goto label_0x298cd0;
    r6 = [DY778LAPush new];
    r7 = [self rooms];
    r8 = [(id)r7 setObject:r6 forKeyedSubscript:subscribeAnchor];
    r9 = [self metadata];
    r10 = [(id)r9 objectForKeyedSubscript:subscribeAnchor];
    r11 = [(id)r10 mutableCopy];
    if (!r11) goto label_0x298c24;
    goto label_0x298c2c;
    r12 = [NSMutableDictionary new];
    r13 = [(id)r12 setObject:room forKeyedSubscript:@"room"];
    r14 = [self metadata];
    r15 = [(id)r14 setObject:r12 forKeyedSubscript:subscribeAnchor];
    *&local_0x48 = /* weak */ self;
    *&local_0x40 = /* weak */ r6;
    r16 = [(id)r6 setChanged:&local_0x8];
    r17 = [(id)r6 connectAudienceRoom:room anchor:subscribeAnchor];
    return;
    goto label_0x298ce4;
    r18 = __Unwind_Resume(subscribeAnchor, &local_0x40, room, subscribeAnchor);

label_0x298c24: ;
label_0x298c2c: ;
label_0x298cc8: ;
label_0x298ccc: ;
label_0x298cd0: ;
label_0x298ce4: ;
    return;
}

// [0x298cf8..0x298ffc]
- (void)resolveAnchor:(id)resolveAnchor profile:(id)profile {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x10, local_0x50, local_0x58, local_0x60;
    DYVal stack_chk_guard;
    double d8 = 0.0, d9 = 0.0;
    r1 = [self rooms];
    r2 = [(id)r1 objectForKeyedSubscript:resolveAnchor];
    if (r2) goto label_0x298dc0;
    r3 = [self requests];
    r4 = [(id)r3 objectForKeyedSubscript:resolveAnchor];
    if (r4) goto label_0x298db8;
    r5 = [self requests];
    r6 = [(id)r5 count];
    if (r6 hi 2) goto label_0x298db4;
    r7 = [self failures];
    r8 = [(id)r7 objectForKeyedSubscript:resolveAnchor];
    r9 = [(id)r8 unsignedIntegerValue];
    if (r9 ls 2) goto label_0x298de4;

label_0x298db4: ;

label_0x298db8: ;

label_0x298dc0: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x298fd8;
    return;

label_0x298de4: ;
    r10 = [self retryAt];
    r11 = [(id)r10 objectForKeyedSubscript:resolveAnchor];
    r12 = [(id)r11 doubleValue];
    r13 = [NSProcessInfo processInfo];
    r14 = [(id)r13 systemUptime];
    if (d8 > d9) goto label_0x298dc8;
    r15 = [profile objectForKeyedSubscript:@"room"];
    r16 = hook_or_fn_0x2a1c1c(r15, @"room");
    if (!r16) goto label_0x298ef8;
    r17 = [profile objectForKeyedSubscript:@"uid"];
    r18 = hook_or_fn_0x2a1c1c(r17, @"uid");
    r19 = [(id)r18 isEqual:resolveAnchor];
    if (!r19) goto label_0x298ef0;
    r20 = [profile objectForKeyedSubscript:@"roomVerified"];
    r21 = [(id)r20 boolValue];
    if (!r21) goto label_0x298ef8;
    r22 = [self subscribeAnchor:resolveAnchor room:r16];
    goto label_0x298fd0;

label_0x298ef8: ;
    r23 = [DY778LAClient new];
    r24 = [self requests];
    r25 = [(id)r24 setObject:r23 forKeyedSubscript:resolveAnchor];
    r26 = [self generation];
    *&local_0x50 = /* weak */ self;
    r27 = [NSDictionary dictionaryWithObjects:&local_0x60 forKeys:&local_0x58 count:1];
    r28 = [(id)r23 get:@"room" params:r27 completion:&local_0x10];
    goto label_0x298dc8;

label_0x298fd8: ;
    goto label_0x298fec;
    goto label_0x298ff8;
    r29 = __Unwind_Resume(&local_0x50);

label_0x298dc8: ;
label_0x298ef0: ;
label_0x298fd0: ;
label_0x298fec: ;
label_0x298ff8: ;
    return;
}

// [0x298ffc..0x299ef0]
- (id)teamsForAnchor:(id)teamsForAnchor profiles:(id)profiles {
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
    DYVal r161, r162, r163, r164, r165, r166, r167, r168, r169, r170, r171, r172, r173, r174, r175, r176;
    DYVal r177, r178, r179, r180;
    DYVal local_0x100, local_0x140, local_0x180, local_0x1c0, local_0x200, local_0x240, local_0x280, local_0x2c0, local_0x300, local_0x340, local_0x3c0, local_0x3c8;
    DYVal local_0x3d0, local_0x450, local_0x4d0, local_0x550, local_0x5d0, local_0x650, local_0x6d0, local_0x750, local_0x7d0, local_0x7e0, local_0x7f0, local_0x80;
    DYVal local_0xc0;
    DYVal stack_chk_guard, v2, v29, v8;
    r1 = [self primary];
    r2 = [(id)r1 battle];
    r3 = [self frozen];
    if (!r3) goto label_0x299080;
    r4 = [self primary];
    r5 = [(id)r4 battleFinished];
    if (!(r5 & 1)) goto label_0x2990e8;

label_0x299080: ;
    r6 = [self battle];
    r7 = [(id)r6 length];
    if (!r7) goto label_0x2990c8;
    r8 = [(id)r2 length];
    if (!r8) goto label_0x2990c8;
    r9 = [self battle];
    r10 = [(id)r9 isEqual:r2];
    goto label_0x2990cc;

label_0x2990c8: ;
    if (!r3) goto label_0x2990e0;
    if ((0 & 1)) goto label_0x2990ec;
    goto label_0x2990f4;

label_0x2990e0: ;
    if (0) goto label_0x2990ec;
    goto label_0x2990f4;

label_0x2990ec: ;
    r11 = [self stop];

label_0x2990f4: ;
    r12 = [(id)r2 length];
    if (!r12) goto label_0x299108;
    r13 = [self setBattle:r2];

label_0x299108: ;
    r14 = [self primary];
    r15 = [(id)r14 battleFinished];
    if (!(r15 & 1)) goto label_0x299440;
    r16 = [self lastTeams];
    r17 = [(id)r16 count];
    if (!r17) goto label_0x299444;
    r18 = [self frozen];
    if ((r18 & 1)) goto label_0x299160;
    r19 = [self setFrozen:1];
    r20 = [self closeRemoteRooms];

label_0x299160: ;
    r21 = [self primary];
    r22 = [(id)r21 battleSettled];
    if (!(r22 & 1)) goto label_0x299424;
    r23 = [self primary];
    r24 = [(id)r23 teams];
    r25 = [(id)r24 count];
    if (!r25) goto label_0x299428;
    r26 = [NSMutableArray new];
    r27 = [self lastTeams];
    r28 = [(id)r27 countByEnumeratingWithState:&local_0x280 objects:&local_0x750 count:16];
    if (!r28) goto label_0x29940c;

label_0x299214: ;

label_0x299218: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x299228;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r27);

label_0x299228: ;
    r30 = [v8[0] objectForKeyedSubscript:@"members"];
    r31 = [(id)r30 mutableCopy];
    r32 = [self primary];
    r33 = [(id)r32 teams];
    r34 = [(id)r33 countByEnumeratingWithState:&local_0x240 objects:&local_0x6d0 count:16];
    if (!r34) goto label_0x2993ac;

label_0x299298: ;

label_0x29929c: ;
    if ((*v8) == (*v8)) goto label_0x2992ac;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r33);

label_0x2992ac: ;
    r36 = [v8[0] objectForKeyedSubscript:@"id"];
    r37 = [v8[0] objectForKeyedSubscript:@"id"];
    r38 = [(id)r36 isEqual:r37];
    if (!r38) goto label_0x29938c;
    r39 = [v8[0] objectForKeyedSubscript:@"members"];
    r40 = [(id)r39 countByEnumeratingWithState:&local_0x200 objects:&local_0x650 count:16];
    if (!r40) goto label_0x299380;

label_0x29932c: ;

label_0x299330: ;
    if ((*v8) == (*v8)) goto label_0x299340;
    r41 = DY_SDK_CALL(objc_enumerationMutation, r39);

label_0x299340: ;
    r42 = [v8[0] mutableCopy];
    r43 = [(id)r42 setObject:@"pk_contribution" forKeyedSubscript:@"source"];
    r44 = [(id)r42 setObject:@"本场 PK" forKeyedSubscript:@"sourceLabel"];
    r45 = [(id)r31 addObject:r42];
    if ((0 + 1) < r40) goto label_0x299330;
    r46 = [(id)r39 countByEnumeratingWithState:&local_0x200 objects:&local_0x650 count:16];
    if (r46) goto label_0x29932c;

label_0x29938c: ;
    if ((r46 + 1) < v8) goto label_0x29929c;
    r47 = [(id)r33 countByEnumeratingWithState:&local_0x240 objects:&local_0x6d0 count:16];
    if (r47) goto label_0x299298;
    r48 = hook_or_fn_0x29a5d4(0, 0, r31, &local_0x6d0);
    r49 = hook_or_fn_0x29ace8(v8[0], r48, r31, &local_0x6d0);
    r50 = [(id)r26 addObject:r49];
    if ((r48 + 1) < v8) goto label_0x299218;
    r51 = [(id)r27 countByEnumeratingWithState:&local_0x280 objects:&local_0x750 count:16];
    if (r51) goto label_0x299214;
    r52 = [self setLastTeams:r26];

label_0x299428: ;
    r53 = [self lastTeams];
    goto label_0x299ec8;
    r54 = [self setFrozen:0];
    r55 = [self primary];
    r56 = [(id)r55 teams];
    r57 = [self primary];
    r58 = [(id)r57 seats];
    r59 = hook_or_fn_0x2a1970(r56, 0);
    r60 = [(id)r59 mutableCopy];
    r61 = [NSMutableSet new];
    r62 = [(id)r60 countByEnumeratingWithState:&local_0x300 objects:(v29 - 0xe0) count:16];
    if (!r62) goto label_0x299540;

label_0x2994dc: ;

label_0x2994e0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2994f0;
    r63 = DY_SDK_CALL(objc_enumerationMutation, r60);

label_0x2994f0: ;
    r64 = [v8[0] objectForKeyedSubscript:@"id"];
    r65 = hook_or_fn_0x2a1c1c(r64, @"id");
    if (!r65) goto label_0x299524;
    r66 = [(id)r61 addObject:r65];
    if ((0 + 1) < r62) goto label_0x2994e0;
    r67 = [(id)r60 countByEnumeratingWithState:&local_0x300 objects:(v29 - 0xe0) count:16];
    if (r67) goto label_0x2994dc;
    r68 = hook_or_fn_0x2b3f54(r58, 0, &local_0x300, (v29 - 0xe0));
    r69 = [(id)r68 countByEnumeratingWithState:&local_0x2c0 objects:&local_0x7f0 count:16];
    if (!r69) goto label_0x299638;

label_0x299590: ;

label_0x299594: ;
    if ((*v8) == (*v8)) goto label_0x2995a4;
    r70 = DY_SDK_CALL(objc_enumerationMutation, r68);

label_0x2995a4: ;
    r71 = [v8[0] objectForKeyedSubscript:@"uid"];
    r72 = [(id)r61 containsObject:r71];
    if ((r72 & 1)) goto label_0x299618;
    r73 = [(id)r61 addObject:r71];
    r74 = [NSDictionary dictionaryWithObjects:&local_0x7e0 forKeys:&local_0x7d0 count:2];
    r75 = [(id)r60 addObject:r74];
    if ((0 + 1) < r69) goto label_0x299594;
    r76 = [(id)r68 countByEnumeratingWithState:&local_0x2c0 objects:&local_0x7f0 count:16];
    if (r76) goto label_0x299590;
    r77 = [teamsForAnchor objectForKeyedSubscript:@"uid"];
    r78 = hook_or_fn_0x2a1c1c(r77, @"uid", &local_0x7f0);
    r79 = [NSMutableOrderedSet new];
    if (!r78) goto label_0x29969c;
    r80 = [(id)r79 addObject:r78];

label_0x29969c: ;
    r81 = [(id)r60 countByEnumeratingWithState:&local_0x1c0 objects:&local_0x5d0 count:16];
    if (!r81) goto label_0x299748;

label_0x2996d0: ;

label_0x2996d4: ;
    if ((*v8) == (*v8)) goto label_0x2996e4;
    r82 = DY_SDK_CALL(objc_enumerationMutation, r60);

label_0x2996e4: ;
    r83 = [v8[0] objectForKeyedSubscript:@"id"];
    r84 = hook_or_fn_0x2a1c1c(r83, @"id");
    if (!r84) goto label_0x29971c;
    r85 = [(id)r79 addObject:r84];
    r86 = [(id)r79 count];
    if (r86 == 8) goto label_0x299748;
    if ((0 + 1) < r81) goto label_0x2996d4;
    r87 = [(id)r60 countByEnumeratingWithState:&local_0x1c0 objects:&local_0x5d0 count:16];
    if (r87) goto label_0x2996d0;
    r88 = [(id)r79 array];
    r89 = [NSSet setWithArray:r88];
    r90 = [self setWanted:r89];
    r91 = [self rooms];
    r92 = [(id)r91 allKeys];
    r93 = [(id)r92 countByEnumeratingWithState:&local_0x180 objects:&local_0x550 count:16];
    if (!r93) goto label_0x2998b0;

label_0x2997c8: ;

label_0x2997cc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2997dc;
    r94 = DY_SDK_CALL(objc_enumerationMutation, r92);

label_0x2997dc: ;
    r95 = [self wanted];
    r96 = [(id)r95 containsObject:v8[0]];
    if ((r96 & 1)) goto label_0x299894;
    r97 = [self rooms];
    r98 = [(id)r97 objectForKeyedSubscript:v8[0]];
    r99 = [(id)r98 setChanged:0];
    r100 = [self rooms];
    r101 = [(id)r100 objectForKeyedSubscript:v8[0]];
    r102 = [(id)r101 close];
    r103 = [self rooms];
    r104 = [(id)r103 removeObjectForKey:v8[0]];
    r105 = [self metadata];
    r106 = [(id)r105 removeObjectForKey:v8[0]];
    if ((0 + 1) < r93) goto label_0x2997cc;
    r107 = [(id)r92 countByEnumeratingWithState:&local_0x180 objects:&local_0x550 count:16];
    if (r107) goto label_0x2997c8;
    r108 = [self requests];
    r109 = [(id)r108 allKeys];
    r110 = [(id)r109 countByEnumeratingWithState:&local_0x140 objects:&local_0x4d0 count:16];
    if (!r110) goto label_0x299990;

label_0x2998f4: ;

label_0x2998f8: ;
    if ((*v8) == (*v8)) goto label_0x299908;
    r111 = DY_SDK_CALL(objc_enumerationMutation, r109);

label_0x299908: ;
    r112 = [self wanted];
    r113 = [(id)r112 containsObject:v8[0]];
    if ((r113 & 1)) goto label_0x299974;
    r114 = [self requests];
    r115 = [(id)r114 objectForKeyedSubscript:v8[0]];
    r116 = [(id)r115 cancel];
    r117 = [self requests];
    r118 = [(id)r117 removeObjectForKey:v8[0]];
    if ((0 + 1) < r110) goto label_0x2998f8;
    r119 = [(id)r109 countByEnumeratingWithState:&local_0x140 objects:&local_0x4d0 count:16];
    if (r119) goto label_0x2998f4;
    r120 = [NSMutableArray new];
    r121 = [(id)r79 countByEnumeratingWithState:&local_0x100 objects:&local_0x450 count:16];
    if (!r121) goto label_0x299eac;

label_0x2999c0: ;

label_0x2999c4: ;
    if ((*v8) == r26) goto label_0x2999d4;
    r122 = DY_SDK_CALL(objc_enumerationMutation, r79);

label_0x2999d4: ;
    r123 = [v8[0] isEqual:r78];
    r124 = [self primary];
    if ((r123 & 1)) goto label_0x299a64;
    r125 = [(id)r124 battleFinished];
    if ((r125 & 1)) goto label_0x299a40;
    r126 = [profiles objectForKeyedSubscript:v8[0]];
    r127 = [self resolveAnchor:v8[0] profile:r126];

label_0x299a40: ;
    r128 = [self rooms];
    r129 = [(id)r128 objectForKeyedSubscript:v8[0]];
    r130 = [(id)r60 countByEnumeratingWithState:&local_0xc0 objects:&local_0x3d0 count:16];
    if (!r130) goto label_0x299afc;

label_0x299a88: ;

label_0x299a8c: ;
    if ((*v8) == (*v8)) goto label_0x299a9c;
    r131 = DY_SDK_CALL(objc_enumerationMutation, r60);

label_0x299a9c: ;
    r132 = [v8[0] objectForKeyedSubscript:@"id"];
    r133 = [(id)r132 isEqual:v8[0]];
    if (r133) goto label_0x299af0;
    if ((0 + 1) < r130) goto label_0x299a8c;
    r134 = [(id)r60 countByEnumeratingWithState:&local_0xc0 objects:&local_0x3d0 count:16];
    if (r134) goto label_0x299a88;
    goto label_0x299af4;

label_0x299af4: ;
    goto label_0x299b00;

label_0x299afc: ;
    r135 = [0 mutableCopy];
    if (!r135) goto label_0x299b1c;
    goto label_0x299b54;

label_0x299b1c: ;
    r136 = [NSDictionary dictionaryWithObjects:&local_0x3c8 forKeys:&local_0x3c0 count:1];
    r137 = [(id)r136 mutableCopy];
    r138 = [(id)r129 giftLedger];
    r139 = [(id)r138 rowsForAnchor:v8[0]];
    r140 = [NSMutableArray new];
    if ((r123 & 1)) goto label_0x299c98;
    r141 = [(id)r2 length];
    if (!r141) goto label_0x299c98;
    r142 = [(id)r129 battle];
    r143 = [(id)r142 isEqual:r2];
    if (!r143) goto label_0x299c94;
    r144 = [(id)r129 battleFinished];
    if ((r144 & 1)) goto label_0x299c98;
    r145 = [(id)r129 teams];
    r146 = [(id)r145 countByEnumeratingWithState:&local_0x80 objects:&local_0x340 count:16];
    if (!r146) goto label_0x299c8c;

label_0x299bfc: ;
    if ((*v8) == (*r123)) goto label_0x299c0c;
    r147 = DY_SDK_CALL(objc_enumerationMutation, r145);

label_0x299c0c: ;
    r148 = [v8[0] objectForKeyedSubscript:@"id"];
    r149 = [(id)r148 isEqual:v8[0]];
    if (!r149) goto label_0x299c6c;
    r150 = [v8[0] objectForKeyedSubscript:@"members"];
    r151 = hook_or_fn_0x2a1970(r150, @"members");
    r152 = [(id)r140 addObjectsFromArray:r151];
    if ((0 + 1) < r146) goto label_0x299c00;
    r153 = [(id)r145 countByEnumeratingWithState:&local_0x80 objects:&local_0x340 count:16];
    if (r153) goto label_0x299bfc;

label_0x299c8c: ;

label_0x299c98: ;
    r154 = [0 objectForKeyedSubscript:@"members"];
    r155 = hook_or_fn_0x2a1970(r154, @"members");
    r156 = [(id)r140 addObjectsFromArray:r155];
    r157 = [(id)r129 audienceScores];
    r158 = hook_or_fn_0x29a5d4(r140, r157, r139);
    r159 = hook_or_fn_0x29ace8(r137, r158, r139);
    r160 = [(id)r159 mutableCopy];
    r161 = [self metadata];
    r162 = [(id)r161 objectForKeyedSubscript:v8[0]];
    r163 = [(id)r162 mutableCopy];
    if (!r163) goto label_0x299d5c;
    goto label_0x299d64;
    r164 = [NSMutableDictionary new];
    r165 = [(id)r129 giftLedger];
    r166 = [(id)r165 startedAt];
    if (!r166) goto label_0x299dd4;
    r167 = [(id)r129 giftLedger];
    r168 = [(id)r167 startedAt];
    r169 = [(id)r164 setObject:r168 forKeyedSubscript:@"startedAt"];

label_0x299dd4: ;
    r170 = [(id)r129 giftLedger];
    r171 = [(id)r170 incomplete];
    r172 = [NSNumber numberWithBool:r171];
    r173 = [(id)r164 setObject:r172 forKeyedSubscript:@"incomplete"];
    r174 = [NSNumber numberWithBool:r123];
    r175 = [(id)r164 setObject:r174 forKeyedSubscript:@"primary"];
    r176 = [self metadata];
    r177 = [(id)r176 setObject:r164 forKeyedSubscript:v8[0]];
    r178 = [(id)r120 addObject:r160];
    if ((r176 + 1) < v8) goto label_0x2999c4;
    r179 = [(id)r79 countByEnumeratingWithState:&local_0x100 objects:&local_0x450 count:16];
    if (r179) goto label_0x2999c0;

label_0x299eac: ;
    r180 = [(id)r79 setLastTeams:v2];
    if ((*stack_chk_guard) != v8) goto label_0x299eec;
    return r120;

label_0x299eec: ;

label_0x2990cc: ;
label_0x2990e8: ;
label_0x299380: ;
label_0x2993ac: ;
label_0x29940c: ;
label_0x299424: ;
label_0x299440: ;
label_0x299444: ;
label_0x299524: ;
label_0x299540: ;
label_0x299618: ;
label_0x299638: ;
label_0x29971c: ;
label_0x299748: ;
label_0x299894: ;
label_0x2998b0: ;
label_0x299974: ;
label_0x299990: ;
label_0x299a64: ;
label_0x299af0: ;
label_0x299b00: ;
label_0x299b54: ;
label_0x299c00: ;
label_0x299c6c: ;
label_0x299c94: ;
label_0x299d5c: ;
label_0x299d64: ;
label_0x299ec8: ;
    return (id)DYVal();
}

// [0x299ef0..0x29a288]
- (id)giftDetailsForAnchor:(id)giftDetailsForAnchor user:(id)user {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x29a4d0(user, v30, giftDetailsForAnchor, user);
    r2 = [self lastTeams];
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r3) goto label_0x29a060;

label_0x299f64: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x299f78;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x299f78: ;
    r5 = [v8[0] objectForKeyedSubscript:@"id"];
    r6 = [(id)r5 isEqual:giftDetailsForAnchor];
    if (!r6) goto label_0x29a044;
    r7 = [v8[0] objectForKeyedSubscript:@"members"];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r8) goto label_0x29a040;

label_0x299fcc: ;
    if ((*v8) == (*v8)) goto label_0x299fdc;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);

label_0x299fdc: ;
    if (!r1) goto label_0x29a00c;
    r10 = hook_or_fn_0x29a4d0(v8[0]);
    r11 = [(id)r10 isEqual:r1];
    if (r11) goto label_0x29a028;
    if ((0 + 1) < r8) goto label_0x299fd0;
    r12 = [(id)r7 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r12) goto label_0x299fcc;
    goto label_0x29a034;

label_0x29a034: ;
    if ((0 + 1) < r10) goto label_0x299f6c;
    r13 = [(id)r2 countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r13) goto label_0x299f64;
    goto label_0x29a064;

label_0x29a060: ;
    r14 = [self metadata];
    r15 = [(id)r14 objectForKeyedSubscript:(0 + 1)];
    r16 = [(id)r15 mutableCopy];
    if (!r16) goto label_0x29a0a4;
    goto label_0x29a0ac;
    r17 = [NSMutableDictionary new];
    r18 = [(id)r17 setObject:((0 == 0) ? ((user == 0) ? NSDictionary0__struct : user) : 0) forKeyedSubscript:@"user"];
    r19 = [(id)r17 objectForKeyedSubscript:@"primary"];
    r20 = [(id)r19 boolValue];
    if (!(r20 & 1)) goto label_0x29a124;
    r21 = [self primary];
    r22 = [(id)r21 giftLedger];
    goto label_0x29a158;

label_0x29a124: ;
    r23 = [self rooms];
    r24 = [(id)r23 objectForKeyedSubscript:(0 + 1)];
    r25 = [(id)r24 giftLedger];
    r26 = [(id)r17 objectForKeyedSubscript:@"user"];
    r27 = [(id)r26 mutableCopy];
    r28 = [(0 + 1) length];
    if (!r28) goto label_0x29a198;
    r29 = [(id)r27 setObject:(0 + 1) forKeyedSubscript:@"recipientUID"];

label_0x29a198: ;
    r30 = [self frozen];
    if (!(((r25 != 0) ? r30 : (0 + 1)) & 1)) goto label_0x29a1e8;
    r31 = [((0 == 0) ? user : 0) objectForKeyedSubscript:@"gifts"];
    r32 = hook_or_fn_0x2a1970(r31, @"gifts");
    goto label_0x29a1fc;
    r33 = [(id)r25 giftsForUser:r27];

label_0x29a1fc: ;
    r34 = [(id)r17 setObject:r33 forKeyedSubscript:@"gifts"];
    if (!((r25 != 0) ? r30 : (0 + 1))) goto label_0x29a218;
    r35 = [self frozen];
    r36 = [NSNumber numberWithBool:r35];
    r37 = [(id)r17 setObject:r36 forKeyedSubscript:@"finished"];
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x29a284;
    return r17;

label_0x29a284: ;

label_0x299f6c: ;
label_0x299fd0: ;
label_0x29a00c: ;
label_0x29a028: ;
label_0x29a040: ;
label_0x29a044: ;
label_0x29a064: ;
label_0x29a0a4: ;
label_0x29a0ac: ;
label_0x29a158: ;
label_0x29a1e8: ;
label_0x29a218: ;
    return (id)DYVal();
}

// [0x29a288..0x29a3a4]
- (void)dealloc {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x10, local_0x50, local_0x98;
    DYVal stack_chk_guard, v29, v8;
    r1 = [self[0x20] allValues];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xc8) count:16];
    if (!r2) goto label_0x29a304;

label_0x29a2cc: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x29a2dc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x29a2dc: ;
    r4 = [v8[0] setChanged:0];
    r5 = [v8[0] close];
    if ((0 + 1) < r2) goto label_0x29a2d0;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x50 objects:(v29 - 0xc8) count:16];
    if (r6) goto label_0x29a2cc;
    r7 = [self[0x28] allValues];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x98 count:16];
    if (!r8) goto label_0x29a364;

label_0x29a330: ;
    if ((*v8) == (*v8)) goto label_0x29a340;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(*v8)[0] cancel];
    if ((0 + 1) < r8) goto label_0x29a334;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x10 objects:&local_0x98 count:16];
    if (r11) goto label_0x29a330;
    r12 = [super dealloc];
    if ((*stack_chk_guard) != 0x85e000) goto label_0x29a3a0;
    return;

label_0x29a3a0: ;

label_0x29a2d0: ;
label_0x29a304: ;
label_0x29a334: ;
label_0x29a340: ;
label_0x29a364: ;
    return;
}

// [0x29a3a4..0x29a3a8]
- (id /* block */)changed {
    return self->_changed;
}

// [0x29a3a8..0x29a3ac]
- (void)setChanged:(id /* block */)changed {
    self->_changed = changed;
    return;
}

// [0x29a3ac..0x29a3b0]
- (id)primary {
    return self->_primary;
}

// [0x29a3b0..0x29a3cc]
- (void)setPrimary:(id)primary {
    self->_primary = primary;
    return;
}

// [0x29a3cc..0x29a3d0]
- (id)rooms {
    return self->_rooms;
}

// [0x29a3d0..0x29a3ec]
- (void)setRooms:(id)rooms {
    self->_rooms = rooms;
    return;
}

// [0x29a3ec..0x29a3f0]
- (id)requests {
    return self->_requests;
}

// [0x29a3f0..0x29a40c]
- (void)setRequests:(id)requests {
    self->_requests = requests;
    return;
}

// [0x29a40c..0x29a410]
- (id)retryAt {
    return self->_retryAt;
}

// [0x29a410..0x29a42c]
- (void)setRetryAt:(id)retryAt {
    self->_retryAt = retryAt;
    return;
}

// [0x29a42c..0x29a430]
- (id)failures {
    return self->_failures;
}

// [0x29a430..0x29a44c]
- (void)setFailures:(id)failures {
    self->_failures = failures;
    return;
}

// [0x29a44c..0x29a450]
- (id)metadata {
    return self->_metadata;
}

// [0x29a450..0x29a46c]
- (void)setMetadata:(id)metadata {
    self->_metadata = metadata;
    return;
}

// [0x29a46c..0x29a470]
- (id)wanted {
    return self->_wanted;
}

// [0x29a470..0x29a474]
- (void)setWanted:(id)wanted {
    self->_wanted = wanted;
    return;
}

// [0x29a474..0x29a478]
- (id)battle {
    return self->_battle;
}

// [0x29a478..0x29a47c]
- (void)setBattle:(id)battle {
    self->_battle = battle;
    return;
}

// [0x29a47c..0x29a480]
- (id)lastTeams {
    return self->_lastTeams;
}

// [0x29a480..0x29a484]
- (void)setLastTeams:(id)lastTeams {
    self->_lastTeams = lastTeams;
    return;
}

// [0x29a484..0x29a488]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x29a488..0x29a48c]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x29a48c..0x29a490]
- (BOOL)frozen {
    return self->_frozen;
}

// [0x29a490..0x29a494]
- (void)setFrozen:(BOOL)frozen {
    self->_frozen = frozen;
    return;
}

// [0x29a494..0x29a4d0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
