// ============================================================================
//  DIInsHomeFeedStore.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomeFeedStore : NSObject
//  Layout    : Binary Class @ 0x887d98 | Instance Size: 200 bytes
//  Members   : 27 ivars, 13 properties, 43 methods, 82 helper/hook funcs
//  Pref Keys : DYInsHomeFeedSource, DYInsHomeSeenHistoryIDs, DYInsSkylightRingAuthors_v2, DYInsSkylightRingNamesCache_v1
//  Class Refs: AWEConcernFeedDataController, AWEIMOnlineContactRequestAvatarListV3DataController, AWEIMSkylightBizViewModel, AWELiveSkylightDataController, AWENetworkService, AWERelationListDataController, DIInsHomeImageLoader, DIInsHomePostItem (+36 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3ea99c..0x3eac5c] // Refs: NSArray, NSNull
DYVal hook_or_fn_0x3ea99c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x130, local_0x1b0, local_0x1c0, local_0x240, local_0x30, local_0x70, local_0xb0, local_0xf0;
    DYVal stack_chk_guard, v2, v29, v8;
    r1 = [@[@"AWEUserService", @"AWEAccountManager", @"AWEUserCenter", @"AWEPassportManager"] countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (!r1) goto label_0x3eac2c;

label_0x3ea9e8: ;

label_0x3ea9ec: ;
    if ((*v8) == (*r1)) goto label_0x3eaa04;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEUserService", @"AWEAccountManager", @"AWEUserCenter", @"AWEPassportManager"]);

label_0x3eaa04: ;
    if (!DY_SDK_CALL(NSClassFromString, v8[0])) goto label_0x3eac08;
    r3 = [@[@"sharedService", @"sharedInstance", @"sharedManager", @"defaultManager"] countByEnumeratingWithState:&local_0xb0 objects:&local_0x240 count:16];
    if (!r3) goto label_0x3eac08;

label_0x3eaa34: ;
    if ((*v8) == (*v8)) goto label_0x3eaa44;
    r4 = DY_SDK_CALL(objc_enumerationMutation, @[@"sharedService", @"sharedInstance", @"sharedManager", @"defaultManager"]);
    r5 = DY_SDK_CALL(NSSelectorFromString, (*v8)[0]);
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, v8[0]), r5);
    if (!(r6 & 1)) goto label_0x3eaa6c;
    r7 = objc_msgSend(DY_SDK_CALL(NSClassFromString, v8[0]), r5, v2);
    if (r7) goto label_0x3eaaa4;
    if ((0 + 1) < r3) goto label_0x3eaa38;
    goto label_0x3eaa8c;
    if (r5 != 1) goto label_0x3eac58;
    r8 = DY_SDK_CALL(objc_begin_catch, r7, r5);
    r9 = DY_SDK_CALL(objc_end_catch, r8, r5);
    goto label_0x3eaa6c;

label_0x3eaa8c: ;
    r10 = [@[@"sharedService", @"sharedInstance", @"sharedManager", @"defaultManager"] countByEnumeratingWithState:&local_0xb0 objects:&local_0x240 count:16];
    if (r10) goto label_0x3eaa34;
    goto label_0x3eac08;
    r11 = hook_or_fn_0x3eb5f4(r7, @"serviceImp", &local_0xb0, &local_0x240);
    if (r11) goto label_0x3eaae8;
    r12 = [NSNull null];

label_0x3eaae8: ;
    r13 = [NSArray arrayWithObjects:&local_0x1b0 count:2];
    if (!(r11 == 0)) goto label_0x3eab18;
    r14 = [(id)r13 countByEnumeratingWithState:&local_0x70 objects:&local_0x1c0 count:16];
    if (!r14) goto label_0x3eac00;

label_0x3eab34: ;

label_0x3eab38: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3eab48;
    r15 = DY_SDK_CALL(objc_enumerationMutation, r13);

label_0x3eab48: ;
    r16 = [NSNull null];
    if (((v8[0] == r16) & 1)) goto label_0x3eabe8;
    r17 = [@[@"currentLoginUser", @"currentUser", @"user"] countByEnumeratingWithState:&local_0x30 objects:&local_0x130 count:16];
    if (!r17) goto label_0x3eabe8;

label_0x3eab90: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3eaba8;
    r18 = DY_SDK_CALL(objc_enumerationMutation, @[@"currentLoginUser", @"currentUser", @"user"]);

label_0x3eaba8: ;
    r19 = hook_or_fn_0x3eb5f4(v8[0], v8[0]);
    if (r19) goto label_0x3eac34;
    if ((0 + 1) < r17) goto label_0x3eab94;
    r20 = [@[@"currentLoginUser", @"currentUser", @"user"] countByEnumeratingWithState:&local_0x30 objects:&local_0x130 count:16];
    if (r20) goto label_0x3eab90;
    if ((0 + 1) < r14) goto label_0x3eab38;
    r21 = [(id)r13 countByEnumeratingWithState:&local_0x70 objects:&local_0x1c0 count:16];
    if (r21) goto label_0x3eab34;
    if ((0 + 1) < r1) goto label_0x3ea9ec;
    r22 = [@[@"AWEUserService", @"AWEAccountManager", @"AWEUserCenter", @"AWEPassportManager"] countByEnumeratingWithState:&local_0xf0 objects:(v29 - 0xe0) count:16];
    if (r22) goto label_0x3ea9e8;

label_0x3eac2c: ;
    goto label_0x3eac3c;
    if ((*stack_chk_guard) != v8) goto label_0x3eac54;
    return 0;

label_0x3eac54: ;

label_0x3eac58: ;
    r23 = __Unwind_Resume();

label_0x3eaa38: ;
label_0x3eaa44: ;
label_0x3eaa6c: ;
label_0x3eaaa4: ;
label_0x3eab18: ;
label_0x3eab94: ;
label_0x3eabe8: ;
label_0x3eac00: ;
label_0x3eac08: ;
label_0x3eac34: ;
label_0x3eac3c: ;
    return (DYVal)DYVal();
}

// [0x3eac5c..0x3eacf0] // Refs: NSCharacterSet, NSNumber, NSString
DYVal hook_or_fn_0x3eac5c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = hook_or_fn_0x3eb5f4(arg0, arg1, arg2, arg3);
    r2 = [NSString class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3eacb0;
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r1 stringByTrimmingCharactersInSet:r4];
    goto label_0x3eace0;
    r6 = [NSNumber class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r6, r4, arg3);
    if (!(r7 & 1)) goto label_0x3eacd8;
    r8 = [(id)r1 stringValue];
    goto label_0x3eace0;

label_0x3eacd8: ;
    return @"";

label_0x3eacb0: ;
label_0x3eace0: ;
    return (DYVal)DYVal();
}

// [0x3eacf0..0x3eb1b8]
DYVal hook_or_fn_0x3eacf0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77;
    DYVal v2;
    if (!arg1) goto label_0x3eb1ac;
    r1 = [(id)arg1 name];
    r2 = [(id)r1 length];
    if (!r2) goto label_0x3eb1ac;
    r3 = [arg0[0x20] length];
    if (!r3) goto label_0x3ead74;
    r4 = [(id)arg1 uid];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x3ead70;
    r6 = [(id)arg1 uid];
    r7 = [(id)r6 isEqualToString:arg0[0x20]];
    if (!(r7 & 1)) goto label_0x3ead74;
    goto label_0x3eb1ac;
    r8 = [arg0[0x28] length];
    if (!r8) goto label_0x3ead9c;
    r9 = [(id)arg1 name];
    r10 = [(id)r9 isEqualToString:arg0[0x28]];
    if ((r10 & 1)) goto label_0x3eb1ac;

label_0x3ead9c: ;
    r11 = [(id)arg1 uid];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x3eadc8;
    r13 = [(id)arg1 uid];
    goto label_0x3eadd8;

label_0x3eadc8: ;
    r14 = [(id)arg1 name];
    r15 = [arg0[0x30] objectForKeyedSubscript:r14];
    if (!r15) goto label_0x3eae04;
    goto label_0x3eae2c;

label_0x3eae04: ;
    r16 = [(id)arg1 name];
    r17 = [arg0[0x30] objectForKeyedSubscript:r16];
    r18 = [(id)arg1 hasStoryRing];
    if ((r18 & 1)) goto label_0x3eae84;
    r19 = [(id)arg1 uid];
    r20 = [(id)r19 length];
    if (!r20) goto label_0x3eae80;
    r21 = [(id)arg1 uid];
    r22 = hook_or_fn_0x44b51c(r21, r16);
    if (!r22) goto label_0x3eae84;
    r23 = [(id)arg1 setHasStoryRing:1];
    goto label_0x3eae84;
    r24 = [(id)arg1 hasStoryRing];
    if ((r24 & 1)) goto label_0x3eaeb4;
    r25 = [(id)arg1 name];
    r26 = hook_or_fn_0x3eb970(r25, 1);
    if (!r26) goto label_0x3eaeb4;
    r27 = [(id)arg1 setHasStoryRing:1];

label_0x3eaeb4: ;
    if (!r17) goto label_0x3eaecc;
    r28 = [(id)r17 isLiving];
    if (!(r28 & 1)) goto label_0x3eaf00;
    goto label_0x3eaf08;

label_0x3eaecc: ;
    r29 = [arg0[0x30] setObject:arg1 forKeyedSubscript:r14];
    r30 = [(id)arg1 name];
    r31 = [arg0[0x30] setObject:arg1 forKeyedSubscript:r30];
    r32 = [arg0[0x38] addObject:arg1];
    goto label_0x3eb1a4;
    r33 = [(id)arg1 isLiving];

label_0x3eaf08: ;
    r34 = [(id)r17 setIsLiving:v2];
    r35 = [(id)r17 hasStoryRing];
    if (!(r35 & 1)) goto label_0x3eaf24;
    goto label_0x3eaf2c;
    r36 = [(id)arg1 hasStoryRing];

label_0x3eaf2c: ;
    r37 = [(id)r17 setHasStoryRing:v2];
    r38 = [(id)r17 liveRoomID];
    r39 = [(id)r38 length];
    if (r39) goto label_0x3eaf84;
    r40 = [(id)arg1 liveRoomID];
    r41 = [(id)r40 length];
    if (!r41) goto label_0x3eaf88;
    r42 = [(id)arg1 liveRoomID];
    r43 = [(id)r17 setLiveRoomID:r42];

label_0x3eaf88: ;
    r44 = [(id)r17 rawUserObj];
    if (r44) goto label_0x3eafd0;
    r45 = [(id)arg1 rawUserObj];
    if (!r45) goto label_0x3eafd4;
    r46 = [(id)arg1 rawUserObj];
    r47 = [(id)r17 setRawUserObj:r46];

label_0x3eafd4: ;
    r48 = [(id)r17 avatarURLs];
    r49 = [(id)r48 count];
    if (r49) goto label_0x3eb024;
    r50 = [(id)arg1 avatarURLs];
    r51 = [(id)r50 count];
    if (!r51) goto label_0x3eb028;
    r52 = [(id)arg1 avatarURLs];
    r53 = [(id)r17 setAvatarURLs:r52];

label_0x3eb028: ;
    r54 = [(id)r17 directAvatarImage];
    if (r54) goto label_0x3eb070;
    r55 = [(id)arg1 directAvatarImage];
    if (!r55) goto label_0x3eb074;
    r56 = [(id)arg1 directAvatarImage];
    r57 = [(id)r17 setDirectAvatarImage:r56];

label_0x3eb074: ;
    r58 = [(id)r17 skylightCollectionView];
    if (r58) goto label_0x3eb0d8;
    r59 = [(id)arg1 skylightCollectionView];
    if (!r59) goto label_0x3eb0dc;
    r60 = [(id)arg1 skylightCollectionView];
    r61 = [(id)r17 setSkylightCollectionView:r60];
    r62 = [(id)arg1 skylightIndexPath];
    r63 = [(id)r17 setSkylightIndexPath:r62];

label_0x3eb0dc: ;
    r64 = [(id)r17 uid];
    r65 = [(id)r64 length];
    if (r65) goto label_0x3eb14c;
    r66 = [(id)arg1 uid];
    r67 = [(id)r66 length];
    if (!r67) goto label_0x3eb150;
    r68 = [(id)arg1 uid];
    r69 = [(id)r17 setUid:r68];
    r70 = [(id)arg1 uid];
    r71 = [arg0[0x30] setObject:r17 forKeyedSubscript:r70];

label_0x3eb150: ;
    r72 = [(id)r17 secUID];
    r73 = [(id)r72 length];
    if (r73) goto label_0x3eb1a0;
    r74 = [(id)arg1 secUID];
    r75 = [(id)r74 length];
    if (!r75) goto label_0x3eb1a4;
    r76 = [(id)arg1 secUID];
    r77 = [(id)r17 setSecUID:r76];

label_0x3eb1ac: ;
    return arg1;

label_0x3ead70: ;
label_0x3ead74: ;
label_0x3eadd8: ;
label_0x3eae2c: ;
label_0x3eae80: ;
label_0x3eae84: ;
label_0x3eaf00: ;
label_0x3eaf24: ;
label_0x3eaf84: ;
label_0x3eafd0: ;
label_0x3eb024: ;
label_0x3eb070: ;
label_0x3eb0d8: ;
label_0x3eb14c: ;
label_0x3eb1a0: ;
label_0x3eb1a4: ;
    return (DYVal)DYVal();
}

// [0x3eb1b8..0x3eb59c] // Keys: DYInsSkylightRingAuthors_v2 | Refs: DIInsHomeStoryAuthor, NSArray, NSDate, NSDictionary
DYVal hook_or_fn_0x3eb1b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52;
    DYVal local_0x20, local_0x60;
    DYVal stack_chk_guard, v2, v8;
    double d10 = 0.0, d8 = 0.0, d9 = 0.0;
    if ((g_data_0x88bef0 & 1)) goto label_0x3eb588;
    g_data_0x88bef0 = 1;
    if (g_data_0x88fa38) goto label_0x3eb210;
    r1 = [NSMutableDictionary dictionary];
    g_data_0x88fa38 = r1;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 arrayForKey:@"DYInsSkylightRingAuthors_v2"];
    r4 = [NSArray class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, @"DYInsSkylightRingAuthors_v2", arg3);
    if (!(r5 & 1)) goto label_0x3eb584;
    r6 = [NSDate date];
    r7 = [(id)r6 timeIntervalSince1970];
    r8 = [(id)r3 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (!r8) goto label_0x3eb580;

label_0x3eb298: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3eb2a8;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x3eb2a8: ;
    r10 = [NSDictionary class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x3eb568;
    r12 = [v8[0] objectForKeyedSubscript:@"name"];
    r13 = [v8[0] objectForKeyedSubscript:@"ts"];
    r14 = [(id)r13 doubleValue];
    r15 = [NSString class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r15, @"ts");
    if (!(r16 & 1)) goto label_0x3eb564;
    r17 = [(id)r12 length];
    if (!r17) goto label_0x3eb564;
    if (d9 <= 0.0) goto label_0x3eb314;
    if ((d8 - d9) > d10) goto label_0x3eb564;
    r18 = [DIInsHomeStoryAuthor new];
    r19 = [(id)r18 setName:r12];
    r20 = [v8[0] objectForKeyedSubscript:@"uid"];
    r21 = [NSString class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, @"uid");
    if (!(r22 & 1)) goto label_0x3eb368;
    r23 = [v8[0] objectForKeyedSubscript:@"uid"];

label_0x3eb368: ;
    r24 = [(id)r18 setUid:v2];
    if (!(r22 & 1)) goto label_0x3eb378;
    r25 = [v8[0] objectForKeyedSubscript:@"secUID"];
    r26 = [NSString class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r26, @"secUID");
    if (!(r27 & 1)) goto label_0x3eb3c8;
    r28 = [v8[0] objectForKeyedSubscript:@"secUID"];

label_0x3eb3c8: ;
    r29 = [(id)r18 setSecUID:v2];
    if (!(r27 & 1)) goto label_0x3eb3d8;
    r30 = [v8[0] objectForKeyedSubscript:@"avatarURLs"];
    r31 = [NSArray class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r30, r31, @"avatarURLs");
    if (!(r32 & 1)) goto label_0x3eb42c;
    r33 = [v8[0] objectForKeyedSubscript:@"avatarURLs"];
    r34 = [(id)r18 setAvatarURLs:r33];
    r35 = [(id)r18 setHasStoryRing:1];
    r36 = [(id)r18 avatarURLs];
    r37 = [(id)r36 count];
    if (r37) goto label_0x3eb4d0;
    r38 = hook_or_fn_0x3eb828(r36, r31, 1);
    r39 = hook_or_fn_0x3eb8cc(r12, r31, 1);
    r40 = [(id)r39 stringByAppendingString:@".jpg"];
    r41 = [(id)r38 stringByAppendingPathComponent:r40];
    r42 = [UIImage imageWithContentsOfFile:r41];
    if (!r42) goto label_0x3eb4c4;
    r43 = [(id)r18 setDirectAvatarImage:r42];

label_0x3eb4d0: ;
    r44 = [(id)r18 avatarURLs];
    r45 = [(id)r44 count];
    if (!r45) goto label_0x3eb4f8;
    goto label_0x3eb51c;

label_0x3eb4f8: ;
    r46 = [(id)r18 directAvatarImage];
    if (!r46) goto label_0x3eb55c;

label_0x3eb51c: ;
    r47 = [(id)g_data_0x88fa38 setObject:r18 forKeyedSubscript:r12];
    r48 = [(id)r18 uid];
    r49 = [(id)r48 length];
    if (!r49) goto label_0x3eb55c;
    r50 = [(id)r18 uid];
    r51 = hook_or_fn_0x44b5e4(r50, r18, r12);
    if ((0 + 1) < r8) goto label_0x3eb29c;
    r52 = [(id)r3 countByEnumeratingWithState:&local_0x20 objects:&local_0x60 count:16];
    if (r52) goto label_0x3eb298;
    if ((*stack_chk_guard) != v8) goto label_0x3eb598;
    return r3;

label_0x3eb598: ;

label_0x3eb210: ;
label_0x3eb29c: ;
label_0x3eb314: ;
label_0x3eb378: ;
label_0x3eb3d8: ;
label_0x3eb42c: ;
label_0x3eb4c4: ;
label_0x3eb55c: ;
label_0x3eb564: ;
label_0x3eb568: ;
label_0x3eb580: ;
label_0x3eb584: ;
label_0x3eb588: ;
    return (DYVal)DYVal();
}

// [0x3eb59c..0x3eb5f4] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x3eb59c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x3eb5f4(arg0, arg1, arg2, arg3);
    r2 = [NSNumber class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if ((r3 & 1)) goto label_0x3eb5d4;
    r4 = [NSString class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x3eb5e0;
    r6 = [(id)r1 longLongValue];
    goto label_0x3eb5e4;

label_0x3eb5e0: ;
    return 0;

label_0x3eb5d4: ;
label_0x3eb5e4: ;
    return (DYVal)DYVal();
}

// [0x3eb5f4..0x3eb828] // Refs: NSNumber
DYVal hook_or_fn_0x3eb5f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x8;
    DYVal stack_chk_guard, v2, w8;
    double d0 = 0.0;
    if (!arg0) goto label_0x3eb6b4;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x3eb6b4;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!r2) goto label_0x3eb6b4;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3eb6b4;
    r4 = DY_SDK_CALL(object_getClass, arg0, r2, arg2, arg3);
    r5 = DY_SDK_CALL(class_getInstanceMethod, r4, r2, arg2, arg3);
    if (!r5) goto label_0x3eb6b4;
    r6 = DY_SDK_CALL(method_getReturnType, r5, &local_0x8, 16, arg3);
    if (((*stack_chk_guard) - 0x4e) hi 36) goto label_0x3eb670;
    if (((*stack_chk_guard) - 0x4e) == 36) goto label_0x3eb670;

label_0x3eb670: ;
    if ((w8 - 0x63) hi 16) goto label_0x3eb6d4;
    return ((0x3eb698 + (0x5c239f[(w8 - 0x63)] << 2)))();
    r7 = objc_msgSend(arg0, r2, v2);
    r8 = [NSNumber numberWithLongLong:r7];
    goto label_0x3eb81c;

label_0x3eb6b4: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x3eb824;
    return 0;

label_0x3eb6d4: ;
    if ((w8 - 0x40) hi 9) goto label_0x3eb70c;
    return ((0x3eb6b8 + (0x5c2395[(w8 - 0x40)] << 2)))();
    r9 = objc_msgSend(arg0, r2, v2);
    goto label_0x3eb81c;

label_0x3eb70c: ;
    if (w8 == 0x4c) goto label_0x3eb73c;
    if (w8 == 0x51) goto label_0x3eb73c;
    if (w8 != 0x53) goto label_0x3eb6b8;
    r10 = objc_msgSend(arg0, r2, v2);
    r11 = [NSNumber numberWithUnsignedShort:r10];
    goto label_0x3eb81c;
    r12 = objc_msgSend(arg0, r2, r10);
    r13 = [NSNumber numberWithUnsignedLongLong:r12];
    goto label_0x3eb81c;
    r14 = objc_msgSend(arg0, r2, r12);
    r15 = [NSNumber numberWithShort:r14];
    goto label_0x3eb81c;
    r16 = objc_msgSend(arg0, r2, r14);
    r17 = [NSNumber numberWithFloat:d0];
    goto label_0x3eb81c;
    r18 = objc_msgSend(arg0, r2, r14);
    r19 = [NSNumber numberWithDouble:d0];
    goto label_0x3eb81c;
    r20 = objc_msgSend(arg0, r2, r14);
    r21 = [NSNumber numberWithChar:r20];
    goto label_0x3eb81c;
    r22 = objc_msgSend(arg0, r2, r20);
    r23 = [NSNumber numberWithInt:r22];
    goto label_0x3eb81c;
    r24 = objc_msgSend(arg0, r2, r22);
    r25 = [NSNumber numberWithUnsignedInt:r24];
    goto label_0x3eb81c;
    r26 = objc_msgSend(arg0, r2, r24);
    r27 = [NSNumber numberWithUnsignedChar:r26];
    goto label_0x3eb81c;
    r28 = objc_msgSend(arg0, r2, r26);
    r29 = [NSNumber numberWithBool:r28];

label_0x3eb81c: ;
    goto label_0x3eb6b8;

label_0x3eb824: ;

label_0x3eb6b8: ;
label_0x3eb73c: ;
    return (DYVal)DYVal();
}

// [0x3eb828..0x3eb8cc] // Refs: NSFileManager
DYVal hook_or_fn_0x3eb828(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 9, 1, 1, arg3);
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 stringByAppendingPathComponent:@"DYinsStoryRingAvatars"];
    r4 = [NSFileManager defaultManager];
    r5 = [(id)r4 fileExistsAtPath:r3];
    if ((r5 & 1)) goto label_0x3eb8bc;
    r6 = [NSFileManager defaultManager];
    r7 = [(id)r6 createDirectoryAtPath:r3 withIntermediateDirectories:1 attributes:0 error:0];
    return r3;

label_0x3eb8bc: ;
    return (DYVal)DYVal();
}

// [0x3eb8cc..0x3eb970]
DYVal hook_or_fn_0x3eb8cc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3eb958;
    r2 = [(id)arg0 dataUsingEncoding:4];
    r3 = [(id)r2 base64EncodedStringWithOptions:0];
    r4 = [(id)r3 stringByReplacingOccurrencesOfString:@"/" withString:@"_"];
    r5 = [(id)r4 stringByReplacingOccurrencesOfString:@"+" withString:@"-"];
    goto label_0x3eb960;

label_0x3eb958: ;
    return @"";

label_0x3eb960: ;
    return (DYVal)DYVal();
}

// [0x3eb970..0x3eba1c] // Keys: DYInsSkylightRingNamesCache_v1 | Refs: NSUserDefaults
DYVal hook_or_fn_0x3eb970(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3eba08;
    r2 = hook_or_fn_0x3eb1b8(r1, arg1, arg2, arg3);
    r3 = NSUserDefaults.standardUserDefaults;
    r4 = [(id)r3 objectForKey:@"DYInsSkylightRingNamesCache_v1"];
    if (!r4) goto label_0x3eb9ec;
    r5 = NSUserDefaults.standardUserDefaults;
    r6 = [(id)r5 removeObjectForKey:@"DYInsSkylightRingNamesCache_v1"];
    r7 = [(id)g_data_0x88fa38 objectForKeyedSubscript:arg0];
    goto label_0x3eba0c;

label_0x3eba08: ;
    return 0;

label_0x3eb9ec: ;
label_0x3eba0c: ;
    return (DYVal)DYVal();
}

// [0x3eba1c..0x3ec69c] // Refs: AWERelationListDataController, DIInsHomeStoryAuthor, NSArray, NSDictionary
DYVal hook_or_fn_0x3eba1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125;
    DYVal local_0x118, local_0x150, local_0x180, local_0x1c0, local_0x208;
    DYVal stack_chk_guard, v0, v2, v29, v30, v8, v9, w1;
    if (!*(arg0 + 0x28)) goto label_0x3ec630;
    r1 = [(id)arg1 objectForKeyedSubscript:@"followings"];
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, @"followings", v30);
    if (!(r3 & 1)) goto label_0x3ebaa4;
    r4 = [(id)arg1 objectForKeyedSubscript:@"followings"];
    goto label_0x3ebaa8;

label_0x3ebaa4: ;
    r5 = [NSMutableArray array];
    r6 = [NSMutableSet set];
    r7 = [0 countByEnumeratingWithState:&local_0x1c0 objects:(v29 - 0xe8) count:16];
    if (!r7) goto label_0x3ec3c8;

label_0x3ebb18: ;
    if ((*@selector(boolValue)) == (*r7)) goto label_0x3ebb50;
    r8 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x3ebb50: ;
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r9);
    if (!(r10 & 1)) goto label_0x3ebd48;
    r11 = [v8[0] objectForKeyedSubscript:@"uid"];
    r12 = [NSString class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12, @"uid");
    r14 = [v8[0] objectForKeyedSubscript:@"uid"];
    if (!(r13 & 1)) goto label_0x3ebbc0;
    goto label_0x3ebc10;

label_0x3ebbc0: ;
    r15 = DY_SDK_CALL(objc_opt_respondsToSelector, r14);
    if (!(r15 & 1)) goto label_0x3ebc10;
    r16 = [v8[0] objectForKeyedSubscript:@"uid"];
    r17 = [(id)r16 stringValue];
    r18 = [arg0[0x20] length];
    if (!r18) goto label_0x3ebc3c;
    r19 = [(id)r17 isEqualToString:arg0[0x20]];
    if ((r19 & 1)) goto label_0x3ebd40;

label_0x3ebc3c: ;
    r20 = [v8[0] objectForKeyedSubscript:@"nickname"];
    r21 = [NSString class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, @"nickname");
    if (!(r22 & 1)) goto label_0x3ebc9c;
    r23 = [v8[0] objectForKeyedSubscript:@"nickname"];
    r24 = [(id)r23 length];
    if (r24) goto label_0x3ebd04;
    r25 = [v8[0] objectForKeyedSubscript:@"remark_name"];
    r26 = [NSString class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r26, @"remark_name");
    if (!(r27 & 1)) goto label_0x3ebd04;
    r28 = [v8[0] objectForKeyedSubscript:@"remark_name"];

label_0x3ebd04: ;
    r29 = [(id)r28 length];
    if (!r29) goto label_0x3ebd3c;
    r30 = [(id)r17 length];
    r31 = [(id)r6 containsObject:((r30 == 0) ? v9 : v8)];
    if (!r31) goto label_0x3ebd5c;

label_0x3ebd48: ;
    if ((0 + 1) < r7) goto label_0x3ebb3c;
    goto label_0x3ec3b0;

label_0x3ebd5c: ;
    r32 = [v8[0] objectForKeyedSubscript:@"avatar_thumb"];
    r33 = [NSDictionary class];
    r34 = DY_SDK_CALL(objc_opt_isKindOfClass, r32, r33, @"avatar_thumb");
    if (!(r34 & 1)) goto label_0x3ebdb0;
    r35 = [v8[0] objectForKeyedSubscript:@"avatar_thumb"];
    goto label_0x3ebe10;

label_0x3ebdb0: ;
    r36 = [v8[0] objectForKeyedSubscript:@"avatar_medium"];
    r37 = [NSDictionary class];
    r38 = DY_SDK_CALL(objc_opt_isKindOfClass, r36, r37, @"avatar_medium");
    if (!(r38 & 1)) goto label_0x3ebe0c;
    r39 = [v8[0] objectForKeyedSubscript:@"avatar_medium"];
    goto label_0x3ebe10;

label_0x3ebe0c: ;
    r40 = [0 objectForKeyedSubscript:@"url_list"];
    r41 = [NSArray class];
    r42 = DY_SDK_CALL(objc_opt_isKindOfClass, r40, r41, @"url_list");
    if (!(r42 & 1)) goto label_0x3ebe64;
    r43 = [0 objectForKeyedSubscript:@"url_list"];
    goto label_0x3ebe68;

label_0x3ebe64: ;
    r44 = [NSMutableArray array];
    r45 = [0 countByEnumeratingWithState:&local_0x180 objects:&local_0x208 count:16];
    if (!r45) goto label_0x3ebf0c;

label_0x3ebeac: ;

label_0x3ebeb0: ;
    if ((*v8) == (*&local_0x180)) goto label_0x3ebec0;
    r46 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x3ebec0: ;
    r47 = [NSString class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r47);
    if (!(r48 & 1)) goto label_0x3ebef0;
    r49 = [v8[0] hasPrefix:@"http"];
    if (!r49) goto label_0x3ebef0;
    r50 = [(id)r44 addObject:v8[0]];
    if ((0 + 1) < r45) goto label_0x3ebeb0;
    r51 = [0 countByEnumeratingWithState:&local_0x180 objects:&local_0x208 count:16];
    if (r51) goto label_0x3ebeac;
    r52 = [(id)r44 count];
    if (!r52) goto label_0x3ec010;
    r53 = [(id)r6 addObject:((r30 == 0) ? v9 : v8)];
    r54 = [DIInsHomeStoryAuthor new];
    r55 = [(id)r54 setUid:r17];
    r56 = [v8[0] objectForKeyedSubscript:@"sec_uid"];
    r57 = [NSString class];
    r58 = DY_SDK_CALL(objc_opt_isKindOfClass, r56, r57, @"sec_uid", &local_0x208);
    if (!(r58 & 1)) goto label_0x3ebf90;
    r59 = [v8[0] objectForKeyedSubscript:@"sec_uid"];

label_0x3ebf90: ;
    r60 = [(id)r54 setSecUID:v2];
    if (!(r58 & 1)) goto label_0x3ebfa0;
    r61 = [(id)r54 setName:r28];
    r62 = [(id)r44 copy];
    r63 = [(id)r54 setAvatarURLs:r62];
    r64 = [v8[0] objectForKeyedSubscript:@"room_id"];
    r65 = DY_SDK_CALL(objc_opt_respondsToSelector, r64, @"room_id");
    if (!(r65 & 1)) goto label_0x3ec018;
    r66 = [v8[0] objectForKeyedSubscript:@"room_id"];
    r67 = [(id)r66 longLongValue];
    goto label_0x3ec01c;

label_0x3ec010: ;
    goto label_0x3ec384;

label_0x3ec018: ;
    r68 = [(id)r54 setIsLiving:(0 > 0)];
    if (!(0 > 0)) goto label_0x3ec064;
    r69 = [NSString stringWithFormat:@"%lld"];
    r70 = [(id)r54 setLiveRoomID:r69];

label_0x3ec064: ;
    r71 = [v8[0] objectForKeyedSubscript:@"story_count"];
    r72 = DY_SDK_CALL(objc_opt_respondsToSelector, r71, @"story_count");
    if (!(r72 & 1)) goto label_0x3ec0c0;
    r73 = [v8[0] objectForKeyedSubscript:@"story_count"];
    r74 = [(id)r73 longLongValue];
    if (r74 <= 0) goto label_0x3ec0c0;
    goto label_0x3ec338;

label_0x3ec0c0: ;
    r75 = [v8[0] objectForKeyedSubscript:@"unread_story_count"];
    r76 = DY_SDK_CALL(objc_opt_respondsToSelector, r75, @"unread_story_count");
    if (!(r76 & 1)) goto label_0x3ec124;
    r77 = [v8[0] objectForKeyedSubscript:@"unread_story_count"];
    r78 = [(id)r77 longLongValue];
    if (r78 <= 0) goto label_0x3ec124;
    goto label_0x3ec324;

label_0x3ec124: ;
    r79 = [v8[0] objectForKeyedSubscript:@"story_status"];
    r80 = DY_SDK_CALL(objc_opt_respondsToSelector, r79, @"story_status");
    if (!(r80 & 1)) goto label_0x3ec188;
    r81 = [v8[0] objectForKeyedSubscript:@"story_status"];
    r82 = [(id)r81 longLongValue];
    if (r82 <= 0) goto label_0x3ec188;
    goto label_0x3ec30c;

label_0x3ec188: ;
    r83 = [v8[0] objectForKeyedSubscript:@"has_unread_story"];
    r84 = DY_SDK_CALL(objc_opt_respondsToSelector, r83, @"has_unread_story");
    if (!(r84 & 1)) goto label_0x3ec1e8;
    r85 = [v8[0] objectForKeyedSubscript:@"has_unread_story"];
    r86 = [(id)r85 boolValue];
    if (!(r86 & 1)) goto label_0x3ec1e8;
    goto label_0x3ec2f4;

label_0x3ec1e8: ;
    r87 = [v8[0] objectForKeyedSubscript:@"is_story"];
    r88 = DY_SDK_CALL(objc_opt_respondsToSelector, r87, @selector(boolValue), @"is_story");
    if (!(r88 & 1)) goto label_0x3ec24c;
    r89 = [v8[0] objectForKeyedSubscript:@"is_story"];
    r90 = [(id)r89 boolValue];
    if (!(r90 & 1)) goto label_0x3ec24c;
    goto label_0x3ec2dc;

label_0x3ec24c: ;
    r91 = [v8[0] objectForKeyedSubscript:@"story_24_info"];
    if (!r91) goto label_0x3ec2b0;
    r92 = [v8[0] objectForKeyedSubscript:@"story_24_info"];
    r93 = [NSNull null];
    if (@selector(iconOnlyMode) == v9) goto label_0x3ec2b0;
    goto label_0x3ec2c8;

label_0x3ec2b0: ;
    r94 = hook_or_fn_0x3eb970(r28);
    if (((r91 == 0) & 1)) goto label_0x3ec2d4;

label_0x3ec2d4: ;
    if (!(r88 & 1)) goto label_0x3ec2e8;
    goto label_0x3ec2ec;

label_0x3ec2ec: ;
    if (!(r84 & 1)) goto label_0x3ec300;
    goto label_0x3ec304;

label_0x3ec304: ;
    if (!(r80 & 1)) goto label_0x3ec318;
    goto label_0x3ec31c;

label_0x3ec31c: ;
    if (!(r76 & 1)) goto label_0x3ec330;
    goto label_0x3ec334;

label_0x3ec334: ;
    if (!(r72 & 1)) goto label_0x3ec33c;
    r95 = [(id)r54 isLiving];
    r96 = [(id)r54 setHasStoryRing:v2];
    r97 = [(id)r5 addObject:r54];
    r98 = [(id)r5 count];
    if (!(((r98 hi 24) != 0) ? 2 : 0)) goto label_0x3ebd48;
    if ((((r98 hi 24) != 0) ? 2 : 0) != 3) goto label_0x3ec3c8;
    goto label_0x3ebd48;

label_0x3ec3b0: ;
    r99 = [0 countByEnumeratingWithState:&local_0x1c0 objects:(v29 - 0xe8) count:16];
    if (r99) goto label_0x3ebb18;
    r100 = [(id)r5 count];
    r101 = [(id)arg2 localizedDescription];
    r102 = [NSString stringWithFormat:@"fetched=%lu err=%@"];
    r103 = hook_or_fn_0x3748f8(@"story_follow_api", r102, @"fetched=%lu err=%@", (v29 - 0xe8));
    r104 = [(id)r5 count];
    if (!r104) goto label_0x3ec484;
    *(*(arg0 + 0x28) + 0x3a) = 0;
    r105 = [*(arg0 + 0x28)[0x78] setArray:r5];
    r106 = [(id)*(arg0 + 0x28) onStoriesUpdated];
    if (((r106 == 0) & 1)) goto label_0x3ec624;
    r107 = [(id)*(arg0 + 0x28) onStoriesUpdated];
    r108 = (r107[0x10])(r107, r102, r5, (v29 - 0xe8));
    goto label_0x3ec620;

label_0x3ec484: ;
    r109 = DY_SDK_CALL(NSSelectorFromString, @"initWithType:uid:isMine:disableRecommend:");
    r110 = DY_SDK_CALL(NSSelectorFromString, @"initWithType:uid:isMine:");
    if (!DY_SDK_CALL(NSClassFromString, @"AWERelationListDataController")) goto label_0x3ec558;
    r111 = [arg0[0x20] length];
    if (!r111) goto label_0x3ec558;
    r112 = DY_SDK_CALL(objc_opt_respondsToSelector, [DY_SDK_CALL(NSClassFromString, @"AWERelationListDataController") alloc], r109);
    if (!(r112 & 1)) goto label_0x3ec500;
    r113 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AWERelationListDataController") alloc], r109, 1);
    goto label_0x3ec52c;
    r114 = DY_SDK_CALL(objc_opt_respondsToSelector, [DY_SDK_CALL(NSClassFromString, @"AWERelationListDataController") alloc], r110, 1, arg0[0x20]);
    if (!(r114 & 1)) goto label_0x3ec534;
    r115 = objc_msgSend([DY_SDK_CALL(NSClassFromString, @"AWERelationListDataController") alloc], r110, 1);

label_0x3ec52c: ;
    goto label_0x3ec538;

label_0x3ec534: ;
    goto label_0x3ec55c;
    if (w1 != 1) goto label_0x3ec698;
    r116 = DY_SDK_CALL(objc_begin_catch, [DY_SDK_CALL(NSClassFromString, @"AWERelationListDataController") alloc]);
    r117 = DY_SDK_CALL(objc_end_catch, r116);

label_0x3ec558: ;
    r118 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithCompletion:");
    if (!0) goto label_0x3ec618;
    r119 = DY_SDK_CALL(objc_opt_respondsToSelector, 0, r118);
    if (!(r119 & 1)) goto label_0x3ec618;
    r120 = objc_msgSend(0, r118, &local_0x118);
    r121 = __Block_object_dispose(&local_0x150, 8, &local_0x118);
    goto label_0x3ec620;

label_0x3ec618: ;
    *(*(arg0 + 0x28) + 0x3a) = 0;
    if ((*stack_chk_guard) != *(arg0 + 0x28)) goto label_0x3ec650;
    return arg1;

label_0x3ec650: ;
    if (w1 != 1) goto label_0x3ec688;
    r122 = DY_SDK_CALL(objc_begin_catch, v0);
    *(*(arg0 + 0x28) + 0x3a) = 0;
    *(*(arg0 + 0x28) + 0x28) = 0;
    r123 = DY_SDK_CALL(objc_end_catch, r122);
    goto label_0x3ec5f8;
    r124 = __Block_object_dispose(&local_0x150, 8);
    goto label_0x3ec698;
    r125 = __Unwind_Resume(r124, 8);

label_0x3ebaa8: ;
label_0x3ebb3c: ;
label_0x3ebc10: ;
label_0x3ebc9c: ;
label_0x3ebd3c: ;
label_0x3ebd40: ;
label_0x3ebe10: ;
label_0x3ebe68: ;
label_0x3ebef0: ;
label_0x3ebf0c: ;
label_0x3ebfa0: ;
label_0x3ec01c: ;
label_0x3ec2c8: ;
label_0x3ec2dc: ;
label_0x3ec2e8: ;
label_0x3ec2f4: ;
label_0x3ec300: ;
label_0x3ec30c: ;
label_0x3ec318: ;
label_0x3ec324: ;
label_0x3ec330: ;
label_0x3ec338: ;
label_0x3ec33c: ;
label_0x3ec384: ;
label_0x3ec3c8: ;
label_0x3ec500: ;
label_0x3ec538: ;
label_0x3ec55c: ;
label_0x3ec5f8: ;
label_0x3ec620: ;
label_0x3ec624: ;
label_0x3ec630: ;
label_0x3ec688: ;
label_0x3ec698: ;
    return (DYVal)DYVal();
}

// [0x3ec69c..0x3ec884] // Refs: AWENetworkService
DYVal hook_or_fn_0x3ec69c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18;
    DYVal tmp5, tmp6;
    DYVal local_0x30, local_0x58, local_0x8;
    if (!DY_SDK_CALL(NSClassFromString, @"AWENetworkService")) goto label_0x3ec6fc;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x3ec6fc;
    r2 = [(id)arg1 hasPrefix:@"http"];
    if (!r2) goto label_0x3ec734;
    goto label_0x3ec750;

label_0x3ec6fc: ;
    if (!arg3) goto label_0x3ec86c;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x58);
    goto label_0x3ec868;

label_0x3ec734: ;
    r4 = [@"https://aweme.snssdk.com" stringByAppendingString:arg1];

label_0x3ec750: ;
    tmp5 = ((arg0 != 0) ? @"postWithURLString:params:headers:completion:" : @"getWithURLString:params:headers:completion:");
    tmp6 = ((arg0 != 0) ? @"postWithURLString:params:completion:" : @"getWithURLString:params:completion:");
    r7 = DY_SDK_CALL(NSSelectorFromString, tmp5);
    r8 = DY_SDK_CALL(NSSelectorFromString, tmp6);
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r8);
    if (!(r9 & 1)) goto label_0x3ec7f0;
    r10 = [&local_0x30 copy];
    r11 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r8, r4);
    goto label_0x3ec85c;
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r7, r4, ((arg2 == 0) ? NSDictionary0__struct : arg2));
    if (!(r12 & 1)) goto label_0x3ec838;
    r13 = [&local_0x30 copy];
    r14 = objc_msgSend(DY_SDK_CALL(NSClassFromString, @"AWENetworkService"), r7, r4);
    goto label_0x3ec85c;
    if (r7 != 1) goto label_0x3ec880;
    r15 = DY_SDK_CALL(objc_begin_catch, r14, r7, r4, ((arg2 == 0) ? NSDictionary0__struct : arg2));
    r16 = DY_SDK_CALL(objc_end_catch, r15, r7, r4, ((arg2 == 0) ? NSDictionary0__struct : arg2));

label_0x3ec838: ;
    if (!arg3) goto label_0x3ec860;
    r17 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return arg1;

label_0x3ec880: ;
    r18 = __Unwind_Resume();

label_0x3ec7f0: ;
label_0x3ec85c: ;
label_0x3ec860: ;
label_0x3ec868: ;
label_0x3ec86c: ;
    return (DYVal)DYVal();
}

// [0x3ec884..0x3ec8b4] // Refs: NSError
DYVal hook_or_fn_0x3ec884(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSError errorWithDomain:@"DYinsNet" code:-1 userInfo:0];
    return (arg0[0x20][0x10])(arg0[0x20], 0, r1, -1);
    return r1;
}

// [0x3ec8b4..0x3ec9a0] // Refs: NSData, NSDictionary, NSJSONSerialization
DYVal hook_or_fn_0x3ec8b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    DYVal cond, v30;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (((cond != 0) ? arg1 : 0)) goto label_0x3ec944;
    r3 = [NSData class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r3, arg2, v30);
    if (!(r4 & 1)) goto label_0x3ec940;
    r5 = [NSJSONSerialization JSONObjectWithData:arg1 options:0 error:0];
    r6 = [NSDictionary class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, r5, r6, arg1, 0);
    if (!(r7 & 1)) goto label_0x3ec938;
    goto label_0x3ec944;

label_0x3ec940: ;

label_0x3ec944: ;
    if (!arg0[0x20]) goto label_0x3ec98c;
    r8 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);
    return arg1;

label_0x3ec938: ;
label_0x3ec98c: ;
    return (DYVal)DYVal();
}

// [0x3ec9a0..0x3ec9d4] // Refs: NSError
DYVal hook_or_fn_0x3ec9a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSError errorWithDomain:@"DYinsNet" code:-2 userInfo:0];
    return (arg0[0x20][0x10])(arg0[0x20], 0, r1, -2);
    return r1;
}

// [0x3ec9d4..0x3ec9d8]
DYVal hook_or_fn_0x3ec9d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return (v8[0x10])(v8, arg0[0x20], arg2, v8[0x10]);
}

// [0x3ec9d8..0x3ec9dc]
DYVal hook_or_fn_0x3ec9d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    *(arg0 + 0x28) = arg1[0x28];
    *(arg1 + 0x28) = 0;
    return arg0;
}

// [0x3ec9dc..0x3ec9e0]
DYVal hook_or_fn_0x3ec9dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return arg0[0x28];
}

// [0x3ec9e0..0x3eca40]
DYVal hook_or_fn_0x3ec9e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x18;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x18, arg2, arg3);
    return (&local_0x18 + 0x30);
}

// [0x3eca40..0x3ecdc8] // Refs: DIInsHomeStoryAuthor, NSArray, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x3eca40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x30, local_0x70;
    DYVal stack_chk_guard, v2, v8;
    if (!*(arg0 + 0x30)) goto label_0x3eccf8;
    *(*(arg0 + 0x30) + 0x3a) = 0;
    r1 = hook_or_fn_0x3eb5f4(arg0[0x28][0x8][0x28], @"dataSource", arg2, arg3);
    *(arg0[0x28][0x8] + 0x28) = 0;
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3ecda8;
    r4 = [NSMutableArray array];
    r5 = [NSMutableSet set];
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (!r6) goto label_0x3ecd18;

label_0x3ecae8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3ecaf8;
    r7 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x3ecaf8: ;
    r8 = hook_or_fn_0x3eb5f4(v8[0], @"user");
    r9 = hook_or_fn_0x3eac5c(((r8 == 0) ? v8[0] : r8), @"userID");
    r10 = [arg0[0x20] length];
    if (!r10) goto label_0x3ecb4c;
    r11 = [(id)r9 isEqualToString:arg0[0x20]];
    if ((r11 & 1)) goto label_0x3eccc0;

label_0x3ecb4c: ;
    r12 = hook_or_fn_0x3eac5c(((r8 == 0) ? v8[0] : r8), @"nickname");
    r13 = [(id)r12 length];
    if (r13) goto label_0x3ecb88;
    r14 = hook_or_fn_0x3eac5c(((r8 == 0) ? v8[0] : r8), @"uniqueID");
    r15 = [(id)r14 length];
    if (!r15) goto label_0x3eccbc;
    r16 = [(id)r9 length];
    if (!r16) goto label_0x3ecba4;
    r17 = [(id)r5 containsObject:r9];
    if ((r17 & 1)) goto label_0x3eccbc;
    r18 = [(id)r9 length];
    if (!r18) goto label_0x3ecbb0;
    r19 = [(id)r5 addObject:r9];

label_0x3ecbb0: ;
    r20 = hook_or_fn_0x3eb5f4(((r8 == 0) ? v8[0] : r8), @"avatarThumb");
    r21 = hook_or_fn_0x3ecdc8(r20, @"avatarThumb");
    r22 = [(id)r21 count];
    if (r22) goto label_0x3ecc1c;
    r23 = hook_or_fn_0x3eb5f4(((r8 == 0) ? v8[0] : r8), @"avatarMedium");
    r24 = hook_or_fn_0x3ecdc8(r23, @"avatarMedium");
    r25 = [(id)r24 count];
    if (!r25) goto label_0x3eccb4;
    r26 = [DIInsHomeStoryAuthor new];
    r27 = [(id)r26 setUid:r9];
    r28 = hook_or_fn_0x3eac5c(((r8 == 0) ? v8[0] : r8), @"secUid", r9);
    r29 = [(id)r26 setSecUID:r28];
    r30 = [(id)r26 setRawUserObj:((r8 == 0) ? v8[0] : r8)];
    r31 = [(id)r26 setName:r14];
    r32 = [(id)r26 setAvatarURLs:r24];
    r33 = hook_or_fn_0x3eb59c(((r8 == 0) ? v8[0] : r8), @"storyCount", r24);
    if (r33 > 0) goto label_0x3ecc88;
    r34 = hook_or_fn_0x3eb59c(((r8 == 0) ? v8[0] : r8), @"userLiveStatus", r24);
    if (r34 <= 0) goto label_0x3eccd4;

label_0x3ecc88: ;

label_0x3ecc8c: ;
    r35 = [(id)r26 setHasStoryRing:v2];
    r36 = [(id)r4 addObject:r26];
    r37 = [(id)r4 count];
    if (r37 hi 24) goto label_0x3ecd04;
    if ((0 + 1) < r6) goto label_0x3ecaec;
    goto label_0x3ecce4;

label_0x3eccd4: ;
    r38 = hook_or_fn_0x3eb59c(((r8 == 0) ? v8[0] : r8), @"roomID");
    goto label_0x3ecc8c;
    r39 = [(id)r1 countByEnumeratingWithState:&local_0x30 objects:&local_0x70 count:16];
    if (r39) goto label_0x3ecae8;
    goto label_0x3ecd18;

label_0x3eccf8: ;
    *(arg0[0x28][0x8] + 0x28) = 0;
    goto label_0x3ecdac;
    r40 = [(id)r4 count];
    r41 = [NSString stringWithFormat:@"dc_fetched=%lu"];
    r42 = hook_or_fn_0x3748f8(@"story_follow", r41, @"dc_fetched=%lu");
    r43 = [(id)r4 count];
    if (!r43) goto label_0x3ecda0;
    r44 = [*(arg0 + 0x30)[0x78] setArray:r4];
    r45 = [(id)*(arg0 + 0x30) onStoriesUpdated];
    if (!r45) goto label_0x3ecda0;
    r46 = [(id)*(arg0 + 0x30) onStoriesUpdated];
    return (r46[0x10])(r46, r41, r4);

label_0x3ecda8: ;

label_0x3ecdac: ;
    if ((*stack_chk_guard) != v8) goto label_0x3ecdc4;
    return *(arg0 + 0x30);

label_0x3ecdc4: ;

label_0x3ecaec: ;
label_0x3ecb88: ;
label_0x3ecba4: ;
label_0x3ecc1c: ;
label_0x3eccb4: ;
label_0x3eccbc: ;
label_0x3eccc0: ;
label_0x3ecce4: ;
label_0x3ecd04: ;
label_0x3ecd18: ;
label_0x3ecda0: ;
    return (DYVal)DYVal();
}

// [0x3ecdc8..0x3ed06c] // Refs: NSArray, NSMutableArray, NSString, NSURL
DYVal hook_or_fn_0x3ecdc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x10, local_0x158, local_0x50, local_0x90, local_0xd8;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x3ece30;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3ece38;
    r3 = [(id)arg0 hasPrefix:@"http"];
    if (!r3) goto label_0x3ecf20;
    r4 = [NSArray arrayWithObjects:(v29 - 0x68) count:1];
    goto label_0x3ecf24;
    goto label_0x3ecf28;
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5, (v29 - 0x68), 1);
    r7 = [NSMutableArray array];
    if (!(r6 & 1)) goto label_0x3ecf44;
    r8 = [(id)arg0 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe8) count:16];
    if (!r8) goto label_0x3ecf24;

label_0x3ece88: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3ece98;
    r9 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x3ece98: ;
    r10 = [NSString class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r10);
    if (!(r11 & 1)) goto label_0x3ecec8;
    r12 = [v8[0] hasPrefix:@"http"];
    if (!r12) goto label_0x3ecec8;
    r13 = [(id)r7 containsObject:v8[0]];
    if ((r13 & 1)) goto label_0x3ecf04;
    r14 = [(id)r7 addObject:v8[0]];
    goto label_0x3ecf04;

label_0x3ecec8: ;
    r15 = [NSURL class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r15);
    if (!(r16 & 1)) goto label_0x3ecf04;
    r17 = [v8[0] absoluteString];
    r18 = [(id)r17 hasPrefix:@"http"];
    if (!r18) goto label_0x3ecf00;
    r19 = [(id)r7 containsObject:r17];
    if ((r19 & 1)) goto label_0x3ecf00;
    r20 = [(id)r7 addObject:r17];
    if ((0 + 1) < r8) goto label_0x3ece8c;
    r21 = [(id)arg0 countByEnumeratingWithState:&local_0x90 objects:(v29 - 0xe8) count:16];
    if (r21) goto label_0x3ece88;
    goto label_0x3ecf24;
    if ((*stack_chk_guard) != v8) goto label_0x3ed068;
    return NSArray0__struct;

label_0x3ecf44: ;
    r22 = [@[@"originURLList", @"URLList", @"urlList", @"downloadURLList"] countByEnumeratingWithState:&local_0x50 objects:&local_0x158 count:16];
    if (!r22) goto label_0x3ecf28;

label_0x3ecf74: ;
    if ((*v8) == (*v8)) goto label_0x3ecf90;
    r23 = DY_SDK_CALL(objc_enumerationMutation, @[@"originURLList", @"URLList", @"urlList", @"downloadURLList"]);

label_0x3ecf90: ;
    r24 = hook_or_fn_0x3eb5f4(arg0, v8[0]);
    r25 = [r21[0xc48] class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25);
    if (!(r26 & 1)) goto label_0x3ed040;
    r27 = [(id)r24 countByEnumeratingWithState:&local_0x10 objects:&local_0xd8 count:16];
    if (!r27) goto label_0x3ed030;

label_0x3ecfd8: ;
    if ((*v8) == (*v8)) goto label_0x3ecfe8;
    r28 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x3ecfe8: ;
    r29 = [NSString class];
    r30 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r29);
    if (!(r30 & 1)) goto label_0x3ed014;
    r31 = [v8[0] hasPrefix:@"http"];
    if (!r31) goto label_0x3ed014;
    r32 = [NSArray0__struct containsObject:v8[0]];
    if ((r32 & 1)) goto label_0x3ed014;
    r33 = [NSArray0__struct addObject:v8[0]];
    if ((0 + 1) < r27) goto label_0x3ecfdc;
    r34 = [(id)r24 countByEnumeratingWithState:&local_0x10 objects:&local_0xd8 count:16];
    if (r34) goto label_0x3ecfd8;
    if ((0 + 1) < r34) goto label_0x3ecf7c;
    r35 = [@[@"originURLList", @"URLList", @"urlList", @"downloadURLList"] countByEnumeratingWithState:&local_0x50 objects:&local_0x158 count:16];
    if (r35) goto label_0x3ecf74;
    goto label_0x3ecf28;

label_0x3ed068: ;

label_0x3ece30: ;
label_0x3ece38: ;
label_0x3ece8c: ;
label_0x3ecf00: ;
label_0x3ecf04: ;
label_0x3ecf20: ;
label_0x3ecf24: ;
label_0x3ecf28: ;
label_0x3ecf7c: ;
label_0x3ecfdc: ;
label_0x3ed014: ;
label_0x3ed030: ;
label_0x3ed040: ;
    return (DYVal)DYVal();
}

// [0x3ed06c..0x3ed0d4]
DYVal hook_or_fn_0x3ed06c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return (&local_0x8 + 0x30);
}

// [0x3ed0d4..0x3ed598] // Refs: DIInsHomeStoryAuthor, NSArray, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x3ed0d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x40, local_0x80;
    DYVal stack_chk_guard, v0, v2, v8;
    if (!*(arg0 + 0x30)) goto label_0x3ed574;
    *(*(arg0 + 0x30) + 0x3b) = 0;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x20], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3ed124;
    r3 = [arg0[0x20] count];
    if (!r3) goto label_0x3ed124;
    goto label_0x3ed13c;

label_0x3ed124: ;
    r4 = hook_or_fn_0x3eb5f4(arg0[0x28][0x8][0x28], @"dataSource");

label_0x3ed13c: ;
    *(arg0[0x28][0x8] + 0x28) = 0;
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5);
    if (!(r6 & 1)) goto label_0x3ed56c;
    r7 = [NSMutableArray array];
    r8 = [NSMutableSet set];
    r9 = [(id)r4 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r9) goto label_0x3ed4e8;

label_0x3ed1a0: ;

label_0x3ed1a4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3ed1b4;
    r10 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x3ed1b4: ;
    if (!v8[0]) goto label_0x3ed1e8;
    r11 = [v8[0] class];
    r12 = DY_SDK_CALL(NSStringFromClass, r11);
    r13 = [(id)r12 containsString:@"Aweme"];
    if (!(r13 & 1)) goto label_0x3ed1f0;
    goto label_0x3ed248;

label_0x3ed1e8: ;
    goto label_0x3ed1f4;

label_0x3ed1f0: ;

label_0x3ed1f4: ;
    r14 = hook_or_fn_0x3eb5f4(@"awemeModel");
    if (!r14) goto label_0x3ed21c;
    goto label_0x3ed240;

label_0x3ed21c: ;
    r15 = hook_or_fn_0x3eb5f4(v8[0], @"model");
    if (!v8[0]) goto label_0x3ed24c;

label_0x3ed24c: ;
    r16 = hook_or_fn_0x3eb5f4(((r15 == 0) ? v8[0] : r15), @"author");
    if (r16) goto label_0x3ed280;
    r17 = hook_or_fn_0x3eb5f4(v8[0], @"user");
    if (!r17) goto label_0x3ed308;

label_0x3ed280: ;
    r18 = hook_or_fn_0x3eac5c(@"userID");
    r19 = hook_or_fn_0x3eac5c(v0, @"nickname");
    r20 = [(id)r19 length];
    if (r20) goto label_0x3ed2d0;
    r21 = hook_or_fn_0x3eac5c(v0, @"uniqueID");
    r22 = [(id)r21 length];
    if (!r22) goto label_0x3ed2fc;
    r23 = [(id)r18 length];
    r24 = [(id)r8 containsObject:((r23 == 0) ? r21 : r18)];
    if (!(r24 & 1)) goto label_0x3ed310;
    goto label_0x3ed480;
    goto label_0x3ed4a0;

label_0x3ed310: ;
    r25 = hook_or_fn_0x3eb5f4(v0, @"avatarThumb");
    r26 = hook_or_fn_0x3ecdc8(r25, @"avatarThumb");
    r27 = [(id)r26 count];
    if (r27) goto label_0x3ed374;
    r28 = hook_or_fn_0x3eb5f4(v0, @"avatarMedium");
    r29 = hook_or_fn_0x3ecdc8(r28, @"avatarMedium");
    r30 = [(id)r29 count];
    if (!r30) goto label_0x3ed40c;
    r31 = [(id)r8 addObject:((r23 == 0) ? r21 : r18)];
    r32 = [DIInsHomeStoryAuthor new];
    r33 = [(id)r32 setUid:r18];
    r34 = hook_or_fn_0x3eac5c(v0, @"secUid", r18);
    r35 = [(id)r32 setSecUID:r34];
    r36 = [(id)r32 setRawUserObj:v0];
    r37 = [(id)r32 setName:r21];
    r38 = [(id)r32 setAvatarURLs:r29];
    r39 = hook_or_fn_0x3eb59c(v0, @"roomID", r29);
    if (r39 <= 0) goto label_0x3ed414;
    r40 = [(id)r32 setIsLiving:1];
    r41 = [NSString stringWithFormat:@"%lld"];
    r42 = [(id)r32 setLiveRoomID:r41];
    goto label_0x3ed428;

label_0x3ed40c: ;
    goto label_0x3ed478;

label_0x3ed414: ;
    r43 = hook_or_fn_0x3eb59c(v0, @"userLiveStatus");
    r44 = [(id)r32 setIsLiving:(r43 > 0)];

label_0x3ed428: ;
    r45 = [(id)r32 isLiving];
    if ((r45 & 1)) goto label_0x3ed444;
    r46 = hook_or_fn_0x3eb59c(v0, @"storyCount");
    if (r46 <= 0) goto label_0x3ed4ac;

label_0x3ed444: ;

label_0x3ed44c: ;
    r47 = [(id)r32 setHasStoryRing:v2];
    if (!0) goto label_0x3ed45c;

label_0x3ed45c: ;
    r48 = [(id)r7 addObject:r32];
    r49 = [(id)r7 count];
    if (!((r49 hi 19) ? 2 : 0)) goto label_0x3ed4a0;
    if (((r49 hi 19) ? 2 : 0) != 3) goto label_0x3ed4e8;
    if ((0 + 1) < r9) goto label_0x3ed1a4;
    goto label_0x3ed4d8;

label_0x3ed4ac: ;
    r50 = hook_or_fn_0x3eb5f4(v0, @"hasUnreadStory");
    r51 = [(id)r50 boolValue];
    goto label_0x3ed44c;
    r52 = [(id)r4 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r52) goto label_0x3ed1a0;
    r53 = [(id)r7 count];
    r54 = [NSString stringWithFormat:@"fetched=%lu"];
    r55 = hook_or_fn_0x3748f8(@"story_concern", r54, @"fetched=%lu", &local_0x80);
    r56 = [(id)r7 count];
    if (!r56) goto label_0x3ed564;
    r57 = [*(arg0 + 0x30)[0x80] setArray:r7];
    r58 = [(id)*(arg0 + 0x30) onStoriesUpdated];
    if (!r58) goto label_0x3ed564;
    r59 = [(id)*(arg0 + 0x30) onStoriesUpdated];
    return (r59[0x10])(r59, r54, r7, &local_0x80);

label_0x3ed56c: ;
    goto label_0x3ed57c;

label_0x3ed574: ;
    *(r59[0x28][0x8] + 0x28) = 0;

label_0x3ed57c: ;
    if ((*stack_chk_guard) != v8) goto label_0x3ed594;
    return *(arg0 + 0x30);

label_0x3ed594: ;

label_0x3ed240: ;
label_0x3ed248: ;
label_0x3ed2d0: ;
label_0x3ed2fc: ;
label_0x3ed308: ;
label_0x3ed374: ;
label_0x3ed478: ;
label_0x3ed480: ;
label_0x3ed4a0: ;
label_0x3ed4d8: ;
label_0x3ed4e8: ;
label_0x3ed564: ;
    return (DYVal)DYVal();
}

// [0x3ed598..0x3ed5ec] // Refs: NSMutableSet
DYVal hook_or_fn_0x3ed598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3ed5e0;
    if (g_data_0x88bc80) goto label_0x3ed5dc;
    r2 = [NSMutableSet set];
    g_data_0x88bc80 = r2;
    r3 = [(id)g_data_0x88bc80 addObject:arg0];

label_0x3ed5e0: ;
    return arg0;

label_0x3ed5dc: ;
    return (DYVal)DYVal();
}

// [0x3ed5ec..0x3ed90c] // Refs: NSArray, NSDictionary, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x3ed5ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    DYVal local_0x38, local_0x40, local_0x80;
    DYVal stack_chk_guard, v8;
    g_data_0x88beec = 0;
    if (!*(arg0 + 0x28)) goto label_0x3ed828;
    if (!arg0[0x20][0x8][0x28]) goto label_0x3ed828;
    r1 = [NSMutableArray array];
    r2 = hook_or_fn_0x3eb5f4(arg0[0x20][0x8][0x28], @"allCellViewModel", arg2, arg3);
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x3ed67c;
    r5 = [(id)r1 addObjectsFromArray:r2];

label_0x3ed67c: ;
    r6 = hook_or_fn_0x3eb5f4(arg0[0x20][0x8][0x28], @"cellVMDict");
    r7 = [(id)r1 count];
    if (r7) goto label_0x3ed6cc;
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r8);
    if (!(r9 & 1)) goto label_0x3ed6cc;
    r10 = [(id)r6 allValues];
    r11 = [(id)r1 addObjectsFromArray:r10];

label_0x3ed6cc: ;
    r12 = hook_or_fn_0x3eb5f4(arg0[0x20][0x8][0x28], @"dataSource");
    r13 = [(id)r1 count];
    if (r13) goto label_0x3ed704;
    r14 = [NSArray class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r12, r14);
    if (!(r15 & 1)) goto label_0x3ed704;
    r16 = [(id)r1 addObjectsFromArray:r12];

label_0x3ed704: ;
    *(arg0[0x20][0x8] + 0x28) = 0;
    r17 = [NSMutableArray array];
    r18 = [NSMutableSet set];
    r19 = [(id)*(arg0 + 0x28) dailyPublishBizVM];
    r20 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r20) goto label_0x3ed834;

label_0x3ed770: ;

label_0x3ed774: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3ed784;
    r21 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x3ed784: ;
    r22 = hook_or_fn_0x3ede88(v8[0], 0, -1, &local_0x38);
    if (!r22) goto label_0x3ed808;
    r23 = [(id)r22 name];
    r24 = [(id)r18 containsObject:r23];
    if ((r24 & 1)) goto label_0x3ed808;
    r25 = [(id)r22 name];
    r26 = [(id)r18 addObject:r25];
    r27 = [(id)r17 addObject:r22];
    r28 = [(id)r17 count];
    if (r28 >= 25) goto label_0x3ed830;
    if ((0 + 1) < r20) goto label_0x3ed774;
    r29 = [(id)r1 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r29) goto label_0x3ed770;
    goto label_0x3ed834;

label_0x3ed828: ;
    *(v8 + 0x28) = 0;
    goto label_0x3ed8f0;
    r30 = [(id)r1 count];
    r31 = [(id)r17 count];
    r32 = [NSString stringWithFormat:@"raw=%lu parsed=%lu"];
    r33 = hook_or_fn_0x3748f8(@"story_skyv3", r32, @"raw=%lu parsed=%lu");
    r34 = [(id)r17 count];
    r35 = [*(arg0 + 0x28)[0x70] count];
    if (r34 ls r35) goto label_0x3ed8d4;
    r36 = [*(arg0 + 0x28)[0x70] setArray:r17];
    r37 = [(id)*(arg0 + 0x28) onStoriesUpdated];
    if (!r37) goto label_0x3ed8d4;
    r38 = [(id)*(arg0 + 0x28) onStoriesUpdated];
    return (r38[0x10])(r38, r32, r17);

label_0x3ed8f0: ;
    if ((*stack_chk_guard) != v8) goto label_0x3ed908;
    return *(arg0 + 0x28);

label_0x3ed908: ;

label_0x3ed808: ;
label_0x3ed830: ;
label_0x3ed834: ;
label_0x3ed8d4: ;
    return (DYVal)DYVal();
}

// [0x3ed90c..0x3ed910]
DYVal hook_or_fn_0x3ed90c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, arg0[0x20], arg2, arg3);
}

// [0x3ed910..0x3ed914]
DYVal hook_or_fn_0x3ed910(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DY_SDK_CALL(dispatch_async, dispatch_main_q, arg0[0x20], arg2, arg3);
}

// [0x3ed914..0x3ed964]
DYVal hook_or_fn_0x3ed914(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x28);
}

// [0x3ed964..0x3ede88] // Refs: DIInsHomeStoryAuthor, NSArray, NSMutableArray, NSMutableSet
DYVal hook_or_fn_0x3ed964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59;
    DYVal local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v29, v8;
    g_data_0x88beed = 0;
    if (!*(arg0 + 0x28)) goto label_0x3ed9c8;
    if (!arg0[0x20][0x8][0x28]) goto label_0x3ed9c8;
    r1 = hook_or_fn_0x3eb5f4(arg0[0x20][0x8][0x28], @"liveList", arg2, arg3);
    if (!r1) goto label_0x3ed9d0;
    goto label_0x3ed9e8;

label_0x3ed9c8: ;
    *(v8 + 0x28) = 0;
    goto label_0x3ede68;

label_0x3ed9d0: ;
    r2 = hook_or_fn_0x3eb5f4(arg0[0x20][0x8][0x28], @"dataSource");
    *(arg0[0x20][0x8] + 0x28) = 0;
    r3 = [NSArray class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r3);
    if (!(r4 & 1)) goto label_0x3ede64;
    r5 = [NSMutableArray array];
    r6 = [NSMutableSet set];
    r7 = [(id)r2 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x3edd48;

label_0x3eda58: ;
    if ((*@selector(followStatus)) == @selector(iconOnlyMode)) goto label_0x3eda78;
    r8 = DY_SDK_CALL(objc_enumerationMutation, r2);

label_0x3eda78: ;
    r9 = hook_or_fn_0x3eb5f4(v8[0], @"owner");
    if (!r9) goto label_0x3edaa4;
    goto label_0x3edb1c;

label_0x3edaa4: ;
    r10 = hook_or_fn_0x3eb5f4(v8[0], @"user");
    if (!r10) goto label_0x3edacc;
    goto label_0x3edb18;

label_0x3edacc: ;
    r11 = hook_or_fn_0x3eb5f4(v8[0], @"room");
    r12 = hook_or_fn_0x3eb5f4(r11, @"owner");
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, ((r12 == 0) ? v8[0] : r12), @selector(followStatus));
    if (!(r13 & 1)) goto label_0x3edb44;
    r14 = hook_or_fn_0x3eb59c(((r12 == 0) ? v8[0] : r12), @"followStatus");
    if (r14 < 1) goto label_0x3edd1c;

label_0x3edb44: ;
    r15 = hook_or_fn_0x3eac5c(((r12 == 0) ? v8[0] : r12), @"nickname");
    r16 = [(id)r15 length];
    if (r16) goto label_0x3edb80;
    r17 = hook_or_fn_0x3eac5c(((r12 == 0) ? v8[0] : r12), @"name");
    r18 = [(id)r17 length];
    if (!r18) goto label_0x3edd18;
    r19 = [(id)r6 containsObject:r17];
    if ((r19 & 1)) goto label_0x3edd18;
    r20 = hook_or_fn_0x3eb5f4(((r12 == 0) ? v8[0] : r12), @"avatarThumb", r17);
    r21 = hook_or_fn_0x3ecdc8(r20, @"avatarThumb", r17);
    r22 = [(id)r21 count];
    if (r22) goto label_0x3edbfc;
    r23 = hook_or_fn_0x3eb5f4(((r12 == 0) ? v8[0] : r12), @"avatarMedium", r17);
    r24 = hook_or_fn_0x3ecdc8(r23, @"avatarMedium", r17);
    r25 = [(id)r24 count];
    if (!r25) goto label_0x3edd0c;
    r26 = [(id)r6 addObject:r17];
    r27 = [DIInsHomeStoryAuthor new];
    r28 = hook_or_fn_0x3eac5c(((r12 == 0) ? v8[0] : r12), @"userID", r17);
    r29 = [(id)r27 setUid:r28];
    r30 = hook_or_fn_0x3eac5c(((r12 == 0) ? v8[0] : r12), @"secUid", r28);
    r31 = [(id)r27 setSecUID:r30];
    r32 = [(id)r27 setRawUserObj:((r12 == 0) ? v8[0] : r12)];
    r33 = [(id)r27 setName:r17];
    r34 = [(id)r27 setAvatarURLs:r24];
    r35 = [(id)r27 setIsLiving:1];
    r36 = hook_or_fn_0x3eb5f4(v8[0], @"room", 1);
    r37 = hook_or_fn_0x3eb59c(r36, @"roomID", 1);
    if (r37) goto label_0x3edcb0;
    r38 = hook_or_fn_0x3eb59c(v8[0], @"roomID", 1);
    if (r38) goto label_0x3edcb0;
    r39 = hook_or_fn_0x3eb59c(((r12 == 0) ? v8[0] : r12), @"roomID", 1);

label_0x3edcb0: ;
    if (v0 < 1) goto label_0x3edce8;
    r40 = [NSString stringWithFormat:@"%lld"];
    r41 = [(id)r27 setLiveRoomID:r40];
    r42 = [(id)r27 setHasStoryRing:1];
    r43 = [v8[0] addObject:r27];
    r44 = [v8[0] count];
    if (r44 hi 11) goto label_0x3edd3c;
    if ((0 + 1) < @"roomID") goto label_0x3eda6c;
    r45 = [(id)r2 countByEnumeratingWithState:&local_0x80 objects:(v29 - 0xe0) count:16];
    if (r45) goto label_0x3eda58;
    goto label_0x3edd48;
    r46 = [(id)r5 count];
    r47 = [NSString stringWithFormat:@"fetched=%lu"];
    r48 = hook_or_fn_0x3748f8(@"story_live", r47, @"fetched=%lu", (v29 - 0xe0));
    r49 = [(id)r5 count];
    if (!r49) goto label_0x3ede5c;
    r50 = [NSMutableArray arrayWithArray:r5];
    r51 = [*(arg0 + 0x28)[0x70] countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (!r51) goto label_0x3ede10;

label_0x3eddc0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3eddd0;
    r52 = DY_SDK_CALL(objc_enumerationMutation, *(arg0 + 0x28)[0x70]);

label_0x3eddd0: ;
    r53 = [v8[0] name];
    r54 = [(id)r6 containsObject:r53];
    if ((r54 & 1)) goto label_0x3eddf8;
    r55 = [(id)r50 addObject:v8[0]];
    if ((0 + 1) < r51) goto label_0x3eddc4;
    r56 = [*(arg0 + 0x28)[0x70] countByEnumeratingWithState:&local_0x40 objects:&local_0xc0 count:16];
    if (r56) goto label_0x3eddc0;
    r57 = [*(arg0 + 0x28)[0x70] setArray:r50];
    r58 = [(id)*(arg0 + 0x28) onStoriesUpdated];
    if (!r58) goto label_0x3ede54;
    r59 = [(id)*(arg0 + 0x28) onStoriesUpdated];
    return (r59[0x10])(r59, r50, &local_0xc0);

label_0x3ede64: ;

label_0x3ede68: ;
    if ((*stack_chk_guard) != v8) goto label_0x3ede84;
    return *(arg0 + 0x28);

label_0x3ede84: ;

label_0x3ed9e8: ;
label_0x3eda6c: ;
label_0x3edb18: ;
label_0x3edb1c: ;
label_0x3edb80: ;
label_0x3edbfc: ;
label_0x3edce8: ;
label_0x3edd0c: ;
label_0x3edd18: ;
label_0x3edd1c: ;
label_0x3edd3c: ;
label_0x3edd48: ;
label_0x3eddc4: ;
label_0x3eddf8: ;
label_0x3ede10: ;
label_0x3ede54: ;
label_0x3ede5c: ;
    return (DYVal)DYVal();
}

// [0x3ede88..0x3ee654] // Refs: AWEIMSkylightBizViewModel, DIInsHomeStoryAuthor, NSArray, NSIndexPath
DYVal hook_or_fn_0x3ede88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88;
    DYVal local_0x100, local_0x140, local_0x1c0, local_0x240, local_0x40, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x3eded8;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightBizViewModel")) goto label_0x3edee0;
    r1 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightBizViewModel"), arg2, arg3);
    if (!(r1 & 1)) goto label_0x3edee0;
    if (!(*arg3)) goto label_0x3edf88;

label_0x3eded8: ;
    goto label_0x3ee120;
    r2 = hook_or_fn_0x3eb5f4(arg0, @"model");
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightBizViewModel")) goto label_0x3edf1c;
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, ((r2 == 0) ? arg0 : r2), DY_SDK_CALL(NSClassFromString, @"AWEIMSkylightBizViewModel"));
    if (!(r3 & 1)) goto label_0x3edf1c;
    if (!(*arg3)) goto label_0x3edf98;
    goto label_0x3ee11c;

label_0x3edf1c: ;
    r4 = hook_or_fn_0x3eb5f4(((r2 == 0) ? arg0 : r2), @"friendInfoModel");
    r5 = hook_or_fn_0x3eb5f4(r4, @"user");
    if (!r5) goto label_0x3edf60;
    goto label_0x3edff8;
    r6 = hook_or_fn_0x3eb5f4(((r2 == 0) ? arg0 : r2), @"user");
    if (!r6) goto label_0x3edfa8;
    goto label_0x3edff4;
    *arg3 = arg0;
    goto label_0x3ee120;
    *arg3 = ((r2 == 0) ? arg0 : r2);
    goto label_0x3ee11c;

label_0x3edfa8: ;
    r7 = hook_or_fn_0x3eb5f4(((r2 == 0) ? arg0 : r2), @"imUser");
    if (!r7) goto label_0x3edfd4;
    goto label_0x3edff0;

label_0x3edfd4: ;
    r8 = hook_or_fn_0x3eb5f4(((r2 == 0) ? arg0 : r2), @"friendModel");
    r9 = hook_or_fn_0x3eac5c(((r2 == 0) ? arg0 : r2), @"title");
    r10 = [(id)r9 length];
    if (!r4) goto label_0x3ee040;
    if (r10) goto label_0x3ee040;
    r11 = hook_or_fn_0x3eac5c(r4, @"preferredName");
    r12 = [(id)r11 length];
    if (!r4) goto label_0x3ee06c;
    if (r12) goto label_0x3ee06c;
    r13 = hook_or_fn_0x3eac5c(r4, @"name");
    r14 = [(id)r13 length];
    if (r14) goto label_0x3ee094;
    r15 = hook_or_fn_0x3eac5c(((r2 == 0) ? arg0 : r2), @"name");
    r16 = [(id)r15 length];
    if (r16) goto label_0x3ee0bc;
    if (!r8) goto label_0x3ee0bc;
    r17 = hook_or_fn_0x3eac5c(r8, @"nickname");
    r18 = [(id)r17 length];
    if (!r18) goto label_0x3ee0f4;
    r19 = [(id)r17 isEqualToString:@"限时日常"];
    if ((r19 & 1)) goto label_0x3ee0f4;
    r20 = [(id)r17 isEqualToString:@"我的日常"];
    if ((r20 & 1)) goto label_0x3ee0f4;
    r21 = [(id)r17 isEqualToString:@"日常"];
    if (!r21) goto label_0x3ee150;

label_0x3ee0f4: ;
    r22 = [(id)r17 isEqualToString:@"限时日常"];
    if (!r22) goto label_0x3ee10c;
    if (!(*arg3)) goto label_0x3ee140;

label_0x3ee10c: ;
    if ((*stack_chk_guard) != v8) goto label_0x3ee650;
    return 0;
    *arg3 = arg0;
    goto label_0x3ee110;

label_0x3ee150: ;
    r23 = [NSMutableArray array];
    r24 = [NSArray arrayWithObjects:(v29 - 0xf0) count:2];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xe0) count:16];
    if (!r25) goto label_0x3ee274;

label_0x3ee1a8: ;

label_0x3ee1ac: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3ee1bc;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x3ee1bc: ;
    r27 = hook_or_fn_0x3eb5f4(v8[0], @"skylightAvatarURLList");
    r28 = hook_or_fn_0x3ecdc8(r27, @"skylightAvatarURLList");
    r29 = [(id)r28 countByEnumeratingWithState:&local_0xc0 objects:&local_0x240 count:16];
    if (!r29) goto label_0x3ee24c;

label_0x3ee208: ;
    if ((*v8) == (*v8)) goto label_0x3ee218;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x3ee218: ;
    r31 = [(id)r23 containsObject:v8[0]];
    if ((r31 & 1)) goto label_0x3ee230;
    r32 = [(id)r23 addObject:v8[0]];
    if ((0 + 1) < r29) goto label_0x3ee20c;
    r33 = [(id)r28 countByEnumeratingWithState:&local_0xc0 objects:&local_0x240 count:16];
    if (r33) goto label_0x3ee208;
    r34 = [(id)r23 count];
    if (r34) goto label_0x3ee274;
    if ((0 + 1) < r25) goto label_0x3ee1ac;
    r35 = [(id)r24 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xe0) count:16];
    if (r35) goto label_0x3ee1a8;
    if (!r33) goto label_0x3ee284;
    r36 = [(id)r23 count];
    if (!r36) goto label_0x3ee2e4;
    r37 = [(id)r23 count];
    if (!r37) goto label_0x3ee2d8;
    r38 = [DIInsHomeStoryAuthor new];
    r39 = [(id)r38 setName:r17];
    r40 = [(id)r23 copy];
    r41 = [(id)r38 setAvatarURLs:r40];
    r42 = [(id)r38 setRawUserObj:r33];
    if (!(0 + 1)) goto label_0x3ee3e0;
    r43 = hook_or_fn_0x3eac5c((0 + 1), @"uid", r33, (v29 - 0xe0));
    goto label_0x3ee3e4;

label_0x3ee2d8: ;
    goto label_0x3ee638;
    r44 = [@[@"avatarThumb", @"avatarMedium", @"avatarURL", @"avatarURLList"] countByEnumeratingWithState:&local_0x80 objects:&local_0x1c0 count:16];
    if (!r44) goto label_0x3ee284;

label_0x3ee308: ;

label_0x3ee30c: ;
    if ((*v8) == (*v8)) goto label_0x3ee324;
    r45 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarThumb", @"avatarMedium", @"avatarURL", @"avatarURLList"]);

label_0x3ee324: ;
    r46 = hook_or_fn_0x3eb5f4(r33, v8[0]);
    r47 = hook_or_fn_0x3ecdc8(r46, v8[0]);
    r48 = [(id)r47 countByEnumeratingWithState:&local_0x40 objects:&local_0x140 count:16];
    if (!r48) goto label_0x3ee3a8;

label_0x3ee368: ;
    if ((*v8) == (*v8)) goto label_0x3ee378;
    r49 = DY_SDK_CALL(objc_enumerationMutation, r47);

label_0x3ee378: ;
    r50 = [(id)r23 containsObject:v8[0]];
    if ((r50 & 1)) goto label_0x3ee390;
    r51 = [(id)r23 addObject:v8[0]];
    if ((0 + 1) < r48) goto label_0x3ee36c;
    r52 = [(id)r47 countByEnumeratingWithState:&local_0x40 objects:&local_0x140 count:16];
    if (r52) goto label_0x3ee368;
    r53 = [(id)r23 count];
    if (r53) goto label_0x3ee284;
    if ((0 + 1) < r44) goto label_0x3ee30c;
    r54 = [@[@"avatarThumb", @"avatarMedium", @"avatarURL", @"avatarURLList"] countByEnumeratingWithState:&local_0x80 objects:&local_0x1c0 count:16];
    if (r54) goto label_0x3ee308;
    goto label_0x3ee284;

label_0x3ee3e4: ;
    r55 = [v8[0] setUid:@""];
    if (!(0 + 1)) goto label_0x3ee3f8;

label_0x3ee3f8: ;
    r56 = [v8[0] uid];
    r57 = [(id)r56 length];
    if (r57) goto label_0x3ee438;
    if (!r52) goto label_0x3ee438;
    r58 = hook_or_fn_0x3eac5c(r52, @"userID");
    r59 = [v8[0] setUid:r58];

label_0x3ee438: ;
    r60 = [v8[0] uid];
    r61 = [(id)r60 length];
    if (r61) goto label_0x3ee47c;
    if (!r52) goto label_0x3ee47c;
    r62 = hook_or_fn_0x3eac5c(r52, @"uid");
    r63 = [v8[0] setUid:r62];

label_0x3ee47c: ;
    if (!(0 + 1)) goto label_0x3ee49c;
    r64 = hook_or_fn_0x3eac5c((0 + 1), @"secUid");
    goto label_0x3ee4a0;
    r65 = [v8[0] setSecUID:@""];
    if (!(0 + 1)) goto label_0x3ee4b0;

label_0x3ee4b0: ;
    r66 = [v8[0] secUID];
    r67 = [(id)r66 length];
    if (r67) goto label_0x3ee4f0;
    if (!r52) goto label_0x3ee4f0;
    r68 = hook_or_fn_0x3eac5c(r52, @"secUid");
    r69 = [v8[0] setSecUID:r68];

label_0x3ee4f0: ;
    if (!(0 + 1)) goto label_0x3ee51c;
    r70 = hook_or_fn_0x3eb5f4((0 + 1), @"isLiving");
    r71 = [(id)r70 boolValue];
    if (!(r71 & 1)) goto label_0x3ee524;
    goto label_0x3ee56c;

label_0x3ee51c: ;
    goto label_0x3ee570;

label_0x3ee524: ;
    r72 = hook_or_fn_0x3eb5f4((0 + 1), @"isLiveRoomScene");
    r73 = [(id)r72 boolValue];
    if (!(r73 & 1)) goto label_0x3ee54c;
    goto label_0x3ee564;

label_0x3ee54c: ;
    r74 = hook_or_fn_0x3eb59c((0 + 1), @"liveRoomID");

label_0x3ee570: ;
    r75 = [v8[0] setIsLiving:(r74 > 0)];
    if (((r74 > 0) & 1)) goto label_0x3ee5b0;
    r76 = hook_or_fn_0x3ee654(((r2 == 0) ? arg0 : r2), (r74 > 0));
    if ((r76 & 1)) goto label_0x3ee5b0;
    r77 = hook_or_fn_0x3ee654(arg0, (r74 > 0));
    if ((r77 & 1)) goto label_0x3ee5b0;
    r78 = hook_or_fn_0x3ee654((0 + 1), (r74 > 0));
    if ((r78 & 1)) goto label_0x3ee5b0;
    r79 = hook_or_fn_0x3ee654(r72, (r74 > 0));
    if (!(r79 & 1)) goto label_0x3ee640;

label_0x3ee5b0: ;

label_0x3ee5b4: ;
    r80 = [v8[0] setHasStoryRing:1];
    if ((v8 & 1)) goto label_0x3ee5d4;
    r81 = hook_or_fn_0x3ed598(r17, 1);

label_0x3ee5d4: ;
    r82 = hook_or_fn_0x3eb5f4((((0 + 1) != 0) ? (0 + 1) : ((r2 == 0) ? arg0 : r2)), @"isOnline");
    r83 = [(id)r82 boolValue];
    r84 = [v8[0] setIsOnline:r83];
    r85 = [v8[0] setSkylightCollectionView:(*v8)];
    if (((arg2 >> 63) & 1)) goto label_0x3ee630;
    r86 = [NSIndexPath indexPathForItem:arg2 inSection:0];
    r87 = [v8[0] setSkylightIndexPath:r86];
    goto label_0x3ee110;

label_0x3ee640: ;
    r88 = hook_or_fn_0x3eb970(r17);
    goto label_0x3ee5b4;

label_0x3ee650: ;

label_0x3edee0: ;
label_0x3edf60: ;
label_0x3edf88: ;
label_0x3edf98: ;
label_0x3edff0: ;
label_0x3edff4: ;
label_0x3edff8: ;
label_0x3ee040: ;
label_0x3ee06c: ;
label_0x3ee094: ;
label_0x3ee0bc: ;
label_0x3ee110: ;
label_0x3ee11c: ;
label_0x3ee120: ;
label_0x3ee140: ;
label_0x3ee20c: ;
label_0x3ee230: ;
label_0x3ee24c: ;
label_0x3ee274: ;
label_0x3ee284: ;
label_0x3ee2e4: ;
label_0x3ee36c: ;
label_0x3ee390: ;
label_0x3ee3a8: ;
label_0x3ee3e0: ;
label_0x3ee49c: ;
label_0x3ee4a0: ;
label_0x3ee564: ;
label_0x3ee56c: ;
label_0x3ee630: ;
label_0x3ee638: ;
    return (DYVal)DYVal();
}

// [0x3ee654..0x3ee92c] // Refs: NSNull
DYVal hook_or_fn_0x3ee654(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x10, local_0x110, local_0x150, local_0x1d0, local_0x250, local_0x2d0, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    if (!arg0) goto label_0x3ee8f8;
    r1 = [@[@"momentColorRingInfo", @"colorRingInfo", @"storyRingInfo", @"momentInfo", @"story24Info"] countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xe0) count:16];
    if (!r1) goto label_0x3ee818;

label_0x3ee6b0: ;

label_0x3ee6b8: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x3ee6c8;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"momentColorRingInfo", @"colorRingInfo", @"storyRingInfo", @"momentInfo", @"story24Info"]);

label_0x3ee6c8: ;
    r3 = hook_or_fn_0x3eb5f4(arg0, v8[0]);
    if (!r3) goto label_0x3ee7fc;
    r4 = [NSNull null];
    if (r3 == r4) goto label_0x3ee7fc;
    r5 = [@[@"hasUnread", @"showColorRing", @"shouldShowColorRing", @"hasActiveStory", @"isActive"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x2d0 count:16];
    if (!r5) goto label_0x3ee77c;

label_0x3ee718: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3ee730;
    r6 = DY_SDK_CALL(objc_enumerationMutation, @[@"hasUnread", @"showColorRing", @"shouldShowColorRing", @"hasActiveStory", @"isActive"]);

label_0x3ee730: ;
    r7 = hook_or_fn_0x3eb5f4(r3, v8[0]);
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r7, @selector(boolValue));
    if (!(r8 & 1)) goto label_0x3ee75c;
    r9 = [(id)r7 boolValue];
    if ((r9 & 1)) goto label_0x3ee900;
    if ((0 + 1) < r5) goto label_0x3ee724;
    r10 = [@[@"hasUnread", @"showColorRing", @"shouldShowColorRing", @"hasActiveStory", @"isActive"] countByEnumeratingWithState:&local_0xd0 objects:&local_0x2d0 count:16];
    if (r10) goto label_0x3ee718;
    r11 = [@[@"status", @"ringStatus", @"colorRingStatus", @"unreadCount", @"storyCount"] countByEnumeratingWithState:&local_0x90 objects:&local_0x250 count:16];
    if (!r11) goto label_0x3ee7fc;

label_0x3ee7a8: ;
    if ((*v8) == (*v8)) goto label_0x3ee7c0;
    r12 = DY_SDK_CALL(objc_enumerationMutation, @[@"status", @"ringStatus", @"colorRingStatus", @"unreadCount", @"storyCount"]);

label_0x3ee7c0: ;
    r13 = hook_or_fn_0x3eb59c(r3, v8[0]);
    if (r13 > 0) goto label_0x3ee904;
    if ((0 + 1) < r11) goto label_0x3ee7ac;
    r14 = [@[@"status", @"ringStatus", @"colorRingStatus", @"unreadCount", @"storyCount"] countByEnumeratingWithState:&local_0x90 objects:&local_0x250 count:16];
    if (r14) goto label_0x3ee7a8;
    if ((0 + 1) < r1) goto label_0x3ee6b8;
    r15 = [@[@"momentColorRingInfo", @"colorRingInfo", @"storyRingInfo", @"momentInfo", @"story24Info"] countByEnumeratingWithState:&local_0x110 objects:(v29 - 0xe0) count:16];
    if (r15) goto label_0x3ee6b0;
    r16 = [@[@"hasUnreadStory", @"hasUnreadMoment", @"showColorRing", @"hasColorRing", @"hasActiveStory", @"showStoryRing"] countByEnumeratingWithState:&local_0x50 objects:&local_0x1d0 count:16];
    if (!r16) goto label_0x3ee894;

label_0x3ee83c: ;
    if ((*v8) == (*v8)) goto label_0x3ee850;
    r17 = DY_SDK_CALL(objc_enumerationMutation, @[@"hasUnreadStory", @"hasUnreadMoment", @"showColorRing", @"hasColorRing", @"hasActiveStory", @"showStoryRing"]);

label_0x3ee850: ;
    r18 = hook_or_fn_0x3eb5f4(arg0, v8[0]);
    r19 = DY_SDK_CALL(objc_opt_respondsToSelector, r18, @selector(boolValue));
    if (!(r19 & 1)) goto label_0x3ee878;
    r20 = [(id)r18 boolValue];
    if ((r20 & 1)) goto label_0x3ee904;
    if ((0 + 1) < r16) goto label_0x3ee844;
    r21 = [@[@"hasUnreadStory", @"hasUnreadMoment", @"showColorRing", @"hasColorRing", @"hasActiveStory", @"showStoryRing"] countByEnumeratingWithState:&local_0x50 objects:&local_0x1d0 count:16];
    if (r21) goto label_0x3ee83c;
    r22 = [@[@"unreadStoryCount", @"storyRingStatus"] countByEnumeratingWithState:&local_0x10 objects:&local_0x150 count:16];
    if (!r22) goto label_0x3ee8f8;

label_0x3ee8b8: ;
    if ((*v8) == (*v8)) goto label_0x3ee8c8;
    r23 = DY_SDK_CALL(objc_enumerationMutation, @[@"unreadStoryCount", @"storyRingStatus"]);

label_0x3ee8c8: ;
    r24 = hook_or_fn_0x3eb59c(arg0, v8[0]);
    if (r24 > 0) goto label_0x3ee908;
    if ((0 + 1) < r22) goto label_0x3ee8bc;
    r25 = [@[@"unreadStoryCount", @"storyRingStatus"] countByEnumeratingWithState:&local_0x10 objects:&local_0x150 count:16];
    if (r25) goto label_0x3ee8b8;

label_0x3ee8f8: ;
    goto label_0x3ee90c;

label_0x3ee908: ;
    if ((*stack_chk_guard) != v8) goto label_0x3ee928;
    return 1;

label_0x3ee928: ;

label_0x3ee724: ;
label_0x3ee75c: ;
label_0x3ee77c: ;
label_0x3ee7ac: ;
label_0x3ee7fc: ;
label_0x3ee818: ;
label_0x3ee844: ;
label_0x3ee878: ;
label_0x3ee894: ;
label_0x3ee8bc: ;
label_0x3ee900: ;
label_0x3ee904: ;
label_0x3ee90c: ;
    return (DYVal)DYVal();
}

// [0x3ee92c..0x3ee93c]
DYVal hook_or_fn_0x3ee92c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return [(id)v8 ingestSkylightSnapshot:arg2 fromViewComponent:arg0[0x30]];
}

// [0x3ee93c..0x3ee9d8] // Refs: NSFileManager, NSURL
DYVal hook_or_fn_0x3ee93c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x3eeac0(arg0, arg1, arg2, arg3);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x3ee9c4;
    r3 = [NSFileManager defaultManager];
    r4 = [(id)r3 attributesOfItemAtPath:r1 error:0];
    if (!r4) goto label_0x3ee9b8;
    r5 = [(id)r4 fileSize];
    if (r5 ls 0x8000) goto label_0x3ee9b8;
    r6 = [NSURL fileURLWithPath:r1];
    goto label_0x3ee9bc;

label_0x3ee9b8: ;
    goto label_0x3ee9c8;

label_0x3ee9c4: ;
    return 0;

label_0x3ee9bc: ;
label_0x3ee9c8: ;
    return (DYVal)DYVal();
}

// [0x3ee9d8..0x3eeac0] // Refs: NSURL
DYVal hook_or_fn_0x3ee9d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0;
    DYVal v0;
    r1 = [(id)g_data_0x88fb28 containsObject:arg0[0x20]];
    if ((r1 & 1)) goto label_0x3eeab8;
    r2 = [(id)g_data_0x88fb28 count];
    if (r2 hi 1) goto label_0x3eeab8;
    r3 = [NSURL URLWithString:arg0[0x28]];
    if (!r3) goto label_0x3eeab4;
    r4 = [(id)g_data_0x88fb28 addObject:arg0[0x20]];
    r5 = hook_or_fn_0x3eeac0(arg0[0x20], arg1, arg0[0x20], arg3);
    r6 = [(id)g_data_0x88fb30 downloadTaskWithURL:r3 completionHandler:&local_0x0];
    r7 = [(id)r6 resume];

label_0x3eeab8: ;
    return v0;

label_0x3eeab4: ;
    return (DYVal)DYVal();
}

// [0x3eeac0..0x3eeba0] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x3eeac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v30;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x3eeb80;
    r2 = [NSCharacterSet alphanumericCharacterSet];
    r3 = [(id)r2 invertedSet];
    r4 = [(id)arg0 componentsSeparatedByCharactersInSet:r3];
    r5 = [(id)r4 componentsJoinedByString:@""];
    r6 = [(id)r5 length];
    if (!r6) goto label_0x3eeb88;
    r7 = hook_or_fn_0x3eeff4(r6, v30, @"", arg3);
    r8 = [NSString stringWithFormat:@"%@.mp4"];
    r9 = [(id)r7 stringByAppendingPathComponent:r8];
    goto label_0x3eeb8c;

label_0x3eeb80: ;
    goto label_0x3eeb90;

label_0x3eeb88: ;
    return 0;

label_0x3eeb8c: ;
label_0x3eeb90: ;
    return (DYVal)DYVal();
}

// [0x3eeba0..0x3eeff4] // Refs: NSDate, NSDictionary, NSFileManager, NSHTTPURLResponse
DYVal hook_or_fn_0x3eeba0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x108, local_0x188, local_0x58, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSHTTPURLResponse class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg2, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3eec0c;
    r3 = [(id)arg2 statusCode];
    if (!arg2) goto label_0x3eec14;

label_0x3eebf4: ;
    r4 = [(id)arg2 expectedContentLength];
    goto label_0x3eec18;

label_0x3eec0c: ;
    if (arg2) goto label_0x3eebf4;

label_0x3eec14: ;

label_0x3eec18: ;
    if (!arg1) goto label_0x3eef90;
    if (!(arg3 == 0)) goto label_0x3eef90;
    if ((v8 & 1)) goto label_0x3eef90;
    r5 = [NSFileManager defaultManager];
    r6 = [(id)arg1 path];
    r7 = [(id)r5 attributesOfItemAtPath:r6 error:0];
    if (!r7) goto label_0x3eeccc;
    r8 = [(id)r7 fileSize];
    if (r8 ls 0x8000) goto label_0x3eeccc;
    r9 = [(id)r7 fileSize];
    if (r9 hi 0x2400000) goto label_0x3eeccc;
    r10 = [(id)r5 removeItemAtPath:arg0[0x20] error:0];
    r11 = [(id)arg1 path];
    r12 = [(id)r5 moveItemAtPath:r11 toPath:arg0[0x20] error:0];

label_0x3eeccc: ;
    r13 = hook_or_fn_0x3eeff4();
    r14 = [(id)r5 contentsOfDirectoryAtPath:r13 error:0];
    r15 = [(id)r14 count];
    if (r15 < 25) goto label_0x3eef84;
    r16 = [NSMutableArray array];
    r17 = [(id)r14 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe8) count:16];
    if (!r17) goto label_0x3eef74;

label_0x3eed5c: ;

label_0x3eed60: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3eed70;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r14);

label_0x3eed70: ;
    r19 = hook_or_fn_0x3eeff4();
    r20 = [(id)r19 stringByAppendingPathComponent:v8[0]];
    r21 = [(id)r5 attributesOfItemAtPath:r20 error:0];
    r22 = [(id)r21 fileSize];
    r23 = [(id)r21 objectForKeyedSubscript:(*NSFileModificationDate)];
    if (r23) goto label_0x3eee08;
    r24 = [NSDate distantPast];

label_0x3eee08: ;
    r25 = [NSNumber numberWithUnsignedLongLong:r22];
    r26 = [NSDictionary dictionaryWithObjects:(v29 - 0x100) forKeys:&local_0x188 count:3];
    r27 = [(id)r16 addObject:r26];
    if (r23) goto label_0x3eee6c;

label_0x3eee6c: ;
    if ((0 + 1) < r17) goto label_0x3eed60;
    r28 = [(id)r14 countByEnumeratingWithState:&local_0xc0 objects:(v29 - 0xe8) count:16];
    if (r28) goto label_0x3eed5c;
    if ((r22 + 0) < 0x7800001) goto label_0x3eef78;
    r29 = [(id)r16 sortUsingComparator:__global_block_0x3ef04c];
    r30 = [(id)r16 countByEnumeratingWithState:&local_0x80 objects:&local_0x108 count:16];
    if (!r30) goto label_0x3eef74;

label_0x3eeef8: ;
    if ((*v8) == (*0x7800001)) goto label_0x3eef08;
    r31 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x3eef08: ;
    r32 = [v8[0] objectForKeyedSubscript:@"p"];
    r33 = [(id)r5 removeItemAtPath:r32 error:0];
    r34 = [v8[0] objectForKeyedSubscript:@"s"];
    r35 = [(id)r34 unsignedLongLongValue];
    if (((r22 + 0) - r35) < 0x5000001) goto label_0x3eef6c;
    if ((0 + 1) < r30) goto label_0x3eeefc;
    r36 = [(id)r16 countByEnumeratingWithState:&local_0x80 objects:&local_0x108 count:16];
    if (r36) goto label_0x3eeef8;

label_0x3eef6c: ;

label_0x3eef90: ;
    r37 = DY_SDK_CALL(dispatch_async, g_data_0x88fb38, &local_0x58);
    if ((*stack_chk_guard) != &hook_or_fn_0x3ef040) goto label_0x3eeff0;
    return (0 + 1);

label_0x3eeff0: ;

label_0x3eeefc: ;
label_0x3eef74: ;
label_0x3eef78: ;
label_0x3eef84: ;
    return (DYVal)DYVal();
}

// [0x3eeff4..0x3ef040]
DYVal hook_or_fn_0x3eeff4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (g_data_0x88fb50 != -1) goto label_0x3ef028;

label_0x3ef010: ;
    return g_data_0x88fb48;

label_0x3ef028: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88fb50, __global_block_0x3ef0a8);
    goto label_0x3ef010;
    return (DYVal)DYVal();
}

// [0x3ef040..0x3ef04c]
DYVal hook_or_fn_0x3ef040(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [(id)g_data_0x88fb28 removeObject:arg0[0x20]];
}

// [0x3ef04c..0x3ef0a8] // GlobalBlock struct @ 0x74b738
DYVal __global_block_invoke_0x3ef04c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 objectForKeyedSubscript:@"t"];
    r2 = [(id)arg2 objectForKeyedSubscript:@"t"];
    r3 = [(id)r1 compare:r2];
    return r3;
}

// [0x3ef0a8..0x3ef158] // GlobalBlock struct @ 0x74b788 | Refs: NSFileManager
DYVal __global_block_invoke_0x3ef0a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DY_SDK_CALL(NSSearchPathForDirectoriesInDomains, 13, 1, 1, arg3);
    r2 = [(id)r1 firstObject];
    if (!r2) goto label_0x3ef0ec;
    goto label_0x3ef0fc;

label_0x3ef0ec: ;
    r3 = DY_SDK_CALL(NSTemporaryDirectory);
    r4 = [(id)r3 stringByAppendingPathComponent:@"dyins_home_vid_cache"];
    g_data_0x88fb48 = r4;
    r5 = [NSFileManager defaultManager];
    r6 = [(id)r5 createDirectoryAtPath:g_data_0x88fb48 withIntermediateDirectories:1 attributes:0 error:0];
    return r3;

label_0x3ef0fc: ;
    return (DYVal)DYVal();
}

// [0x3ef158..0x3ef1e8] // GlobalBlock struct @ 0x74b718 | Refs: NSMutableSet, NSURLSession, NSURLSessionConfiguration
DYVal __global_block_invoke_0x3ef158(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [NSMutableSet set];
    g_data_0x88fb28 = r1;
    r2 = DY_SDK_CALL(dispatch_queue_create, "com.dyins.home.vidprefetch", 0, arg2, arg3);
    g_data_0x88fb38 = r2;
    r3 = [NSURLSessionConfiguration defaultSessionConfiguration];
    r4 = [(id)r3 setHTTPMaximumConnectionsPerHost:2];
    r5 = [(id)r3 setTimeoutIntervalForRequest:2];
    r6 = [(id)r3 setTimeoutIntervalForResource:2];
    r7 = [NSURLSession sessionWithConfiguration:r3];
    g_data_0x88fb30 = r7;
    return r3;
}

// [0x3ef1e8..0x3ef230]
DYVal hook_or_fn_0x3ef1e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!*(arg0 + 0x28)) goto label_0x3ef214;
    *(*(arg0 + 0x28) + 0x39) = 0;
    r1 = [(id)*(arg0 + 0x28) ingestParsedItems:arg1 replace:0];

label_0x3ef214: ;
    if (!arg0[0x20]) goto label_0x3ef220;
    return (arg0[0x20][0x10])(arg0[0x20]);
    return arg1;

label_0x3ef220: ;
    return (DYVal)DYVal();
}

// [0x3ef230..0x3ef2a8]
DYVal hook_or_fn_0x3ef230(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v2;
    r1 = hook_or_fn_0x3ec69c(0, @"/aweme/v2/feed/", @{@"count": @"12", @"feed_style": @"0", @"max_cursor": @"0", @"min_cursor": @"0", @"pull_type": @"2", @"type": @"0"}, &local_0x8);
    return arg0;
}

// [0x3ef2a8..0x3ef4ec]
DYVal hook_or_fn_0x3ef2a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x38, local_0x70, local_0x8, local_0xa0;
    DYVal v29, v30, v8, w1;
    if (!arg1) goto label_0x3ef408;
    if (!(arg0[0x28] & 1)) goto label_0x3ef408;
    *(arg1 + 0x60) = (arg1[0x60] + 1);
    if (arg1[0x60]) goto label_0x3ef41c;
    r1 = [(id)arg1 activeSource];
    r2 = [(id)arg1 createDataControllerForSource:r1];
    if (!r2) goto label_0x3ef418;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithCompletion:", arg1, r1, arg3);
    r4 = DY_SDK_CALL(objc_opt_respondsToSelector, r2, r3, r1, arg3);
    if (!(r4 & 1)) goto label_0x3ef418;
    r5 = [(id)arg1 setActiveDataController:r2];
    *(arg1 + 0x39) = 1;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithCompletion:", r3, r2, arg3);
    r7 = objc_msgSend(r2, r6, &local_0xa0);
    r8 = DY_SDK_CALL(dispatch_time, 0, 0xd09dc300, &local_0xa0, arg3);
    r9 = DY_SDK_CALL(dispatch_after, r8, dispatch_main_q, &local_0x38, arg3);
    r10 = __Block_object_dispose((v29 - 0x70), 8, &local_0x38, arg3);
    goto label_0x3ef460;

label_0x3ef408: ;
    if (!arg0[0x20][0x20]) goto label_0x3ef464;
    return (arg0[0x20][0x20][0x10])(arg0[0x20][0x20]);
    goto label_0x3ef464;

label_0x3ef41c: ;
    *(arg1 + 0x39) = 1;
    r11 = hook_or_fn_0x3ef230(&local_0x8);

label_0x3ef460: ;
    return v30;
    if (w1 != 1) goto label_0x3ef4e4;
    r12 = DY_SDK_CALL(objc_begin_catch, v30);
    *(v8 + 0x18) = 1;
    *(arg1 + 0x39) = 0;
    r13 = hook_or_fn_0x3ef230(&local_0x70);
    r14 = DY_SDK_CALL(objc_end_catch, r12);
    goto label_0x3ef39c;
    r15 = DY_SDK_CALL(objc_end_catch, r14);
    r16 = __Block_object_dispose((v29 - 0x70), 8);
    r17 = __Unwind_Resume(r14, 8);

label_0x3ef39c: ;
label_0x3ef418: ;
label_0x3ef464: ;
label_0x3ef4e4: ;
    return (DYVal)DYVal();
}

// [0x3ef4ec..0x3ef578]
DYVal hook_or_fn_0x3ef4ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x48);
}

// [0x3ef578..0x3ef634] // Refs: NSString
DYVal hook_or_fn_0x3ef578(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0, v8;
    if (!(arg0[0x30][0x8][0x18] & 1)) goto label_0x3ef58c;
    return arg0;

label_0x3ef58c: ;
    *(v8 + 0x18) = 1;
    if (!*(v0 + 0x38)) goto label_0x3ef5d0;
    *(*(v0 + 0x38) + 0x39) = 0;
    r1 = [(id)*(v0 + 0x38) activeSource];
    if ((r1 - 1) hi 2) goto label_0x3ef5e0;
    goto label_0x3ef5e8;

label_0x3ef5d0: ;
    if (!v0[0x28]) goto label_0x3ef628;
    return (v0[0x28][0x10])(v0[0x28]);
    goto label_0x3ef628;

label_0x3ef5e0: ;
    r2 = [*(v0 + 0x38)[0x68] count];
    r3 = [NSString stringWithFormat:@"timeout src=%@ total=%lu -> recover"];
    r4 = hook_or_fn_0x3748f8(@"feed_more", r3, @"timeout src=%@ total=%lu -> recover");
    return (v0[0x20][0x10])(v0[0x20], *(v0 + 0x38), @"timeout src=%@ total=%lu -> recover");

label_0x3ef628: ;
    return *(v0 + 0x38);

label_0x3ef5e8: ;
    return (DYVal)DYVal();
}

// [0x3ef634..0x3ef658]
DYVal hook_or_fn_0x3ef634(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x38), (arg1 + 0x38), 8, arg3);
}

// [0x3ef658..0x3ef680]
DYVal hook_or_fn_0x3ef658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x40), (arg1 + 0x40), 8, arg3);
}

// [0x3ef680..0x3ef7a8] // Refs: NSArray, NSString
DYVal hook_or_fn_0x3ef680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0, v8;
    if (!(arg0[0x40][0x8][0x18] & 1)) goto label_0x3ef694;
    return arg0;

label_0x3ef694: ;
    *(v8 + 0x18) = 1;
    if (!*(v0 + 0x48)) goto label_0x3ef79c;
    *(*(v0 + 0x48) + 0x39) = 0;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, v0[0x20], r1);
    if (!(r2 & 1)) goto label_0x3ef6e0;
    r3 = [v0[0x20] count];
    if (!r3) goto label_0x3ef6e0;
    goto label_0x3ef6f8;

label_0x3ef6e0: ;
    r4 = hook_or_fn_0x3eb5f4(v0[0x28], @"dataSource");
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5);
    if (!(r6 & 1)) goto label_0x3ef718;
    r7 = [(id)*(v0 + 0x48) ingestModels:r4 replace:0];
    goto label_0x3ef71c;

label_0x3ef718: ;
    r8 = [(id)*(v0 + 0x48) activeSource];
    if ((r8 - 1) hi 2) goto label_0x3ef738;
    goto label_0x3ef740;

label_0x3ef738: ;
    r9 = [*(v0 + 0x48)[0x68] count];
    r10 = [NSString stringWithFormat:@"src=%@ added=%lu total=%lu"];
    r11 = hook_or_fn_0x3748f8(@"feed_more", r10, @"src=%@ added=%lu total=%lu");
    if (!0) goto label_0x3ef790;
    *(*(v0 + 0x48) + 0x60) = 0;
    if (!v0[0x38]) goto label_0x3ef798;
    return (v0[0x38][0x10])(v0[0x38], r10, @"src=%@ added=%lu total=%lu");
    goto label_0x3ef798;

label_0x3ef790: ;
    return (v0[0x30][0x10])(v0[0x30], *(v0 + 0x48));

label_0x3ef79c: ;
    return *(v0 + 0x48);

label_0x3ef6f8: ;
label_0x3ef71c: ;
label_0x3ef740: ;
label_0x3ef798: ;
    return (DYVal)DYVal();
}

// [0x3ef7a8..0x3ef7d4]
DYVal hook_or_fn_0x3ef7a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 8, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x48), (arg1 + 0x48), 8, arg3);
}

// [0x3ef7d4..0x3ef850]
DYVal hook_or_fn_0x3ef7d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, arg3);
    return arg1;
}

// [0x3ef850..0x3ef8c8]
DYVal hook_or_fn_0x3ef850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    DYVal v0;
    if ((arg0[0x30][0x8][0x18] & 1)) goto label_0x3ef8c4;
    *(arg0[0x30][0x8] + 0x18) = 1;
    *(arg0[0x20] + 0x39) = 0;
    r1 = hook_or_fn_0x3ef230(&local_0x0, arg1, arg2, arg3);

label_0x3ef8c4: ;
    return v0;
}

// [0x3ef8c8..0x3ef8f8]
DYVal hook_or_fn_0x3ef8c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] ingestParsedItems:arg1 replace:0];
    if (!arg0[0x28]) goto label_0x3ef8f0;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg1, 0);

label_0x3ef8f0: ;
    return v0;
}

// [0x3ef8f8..0x3ef938]
DYVal hook_or_fn_0x3ef8f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    *(arg0[0x20] + 0x39) = 0;
    r1 = [arg0[0x20] ingestParsedItems:arg1 replace:0];
    if (!r1) goto label_0x3ef91c;
    *(arg0[0x20] + 0x60) = 0;

label_0x3ef91c: ;
    if (!arg0[0x28]) goto label_0x3ef930;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10]);

label_0x3ef930: ;
    return v0;
}

// [0x3ef938..0x3ef968]
DYVal hook_or_fn_0x3ef938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] ingestParsedItems:arg1 replace:0];
    if (!arg0[0x28]) goto label_0x3ef960;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10], arg1, 0);

label_0x3ef960: ;
    return v0;
}

// [0x3ef968..0x3efa58] // Refs: NSArray
DYVal hook_or_fn_0x3ef968(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal v0;
    if ((arg0[0x40][0x8][0x18] & 1)) goto label_0x3efa54;
    *(arg0[0x40][0x8] + 0x18) = 1;
    *(arg0[0x20] + 0x39) = 0;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0[0x28], r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x3ef9bc;
    r3 = [arg0[0x28] count];
    if (!r3) goto label_0x3ef9bc;
    goto label_0x3ef9d4;

label_0x3ef9bc: ;
    r4 = hook_or_fn_0x3eb5f4(arg0[0x30], @"dataSource");
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5);
    if (!(r6 & 1)) goto label_0x3efa08;
    r7 = [arg0[0x20] ingestModels:r4 replace:0];
    if (!r7) goto label_0x3efa08;
    *(arg0[0x20] + 0x60) = 0;
    if (!arg0[0x38]) goto label_0x3efa40;
    return (arg0[0x38][0x10])(arg0[0x38], r5, r4, 0);
    goto label_0x3efa40;
    r8 = hook_or_fn_0x3ef230(&local_0x0, r5, r4, 0);

label_0x3efa54: ;
    return v0;

label_0x3ef9d4: ;
label_0x3efa08: ;
label_0x3efa40: ;
    return (DYVal)DYVal();
}

// [0x3efa58..0x3efa80]
DYVal hook_or_fn_0x3efa58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    return __Block_object_assign((arg0 + 0x40), arg1[0x40], 8, arg3);
}

// [0x3efa80..0x3efabc]
DYVal hook_or_fn_0x3efa80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] ingestParsedItems:arg1 replace:0];
    if (!r1) goto label_0x3efaa0;
    *(arg0[0x20] + 0x60) = 0;

label_0x3efaa0: ;
    if (!arg0[0x28]) goto label_0x3efab4;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10]);

label_0x3efab4: ;
    return v0;
}

// [0x3efabc..0x3efb38]
DYVal hook_or_fn_0x3efabc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v21, v22;
    r1 = (v21[0x10])(v21, arg1, &local_0x8, arg3);
    return v22;
}

// [0x3efb38..0x3f0ea8] // GlobalBlock struct @ 0x74b638 | Refs: DIInsHomePostItem, NSArray, NSDictionary, NSMutableArray
DYVal __global_block_invoke_0x3efb38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230;
    DYVal local_0x120, local_0x160, local_0x1a0, local_0x1e0, local_0x220, local_0x260, local_0x2a0, local_0x2e0, local_0x360, local_0x3e0, local_0x460, local_0x4e0;
    DYVal local_0x560, local_0x5e0, local_0x660, local_0xe0;
    DYVal stack_chk_guard, v0, v2, v8;
    double d13 = 0.0, d8 = 0.0;
    r1 = [(id)arg1 objectForKeyedSubscript:@"aweme_list"];
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2, @"aweme_list", arg3);
    if (!(r3 & 1)) goto label_0x3efbb0;
    r4 = [(id)arg1 objectForKeyedSubscript:@"aweme_list"];
    goto label_0x3efbb4;

label_0x3efbb0: ;
    r5 = [NSMutableArray array];
    r6 = [0 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2e0 count:16];
    if (!r6) goto label_0x3f0e68;

label_0x3efc08: ;

label_0x3efc24: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3efc34;
    r7 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x3efc34: ;
    r8 = [NSDictionary class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r8);
    if (!(r9 & 1)) goto label_0x3efc9c;
    r10 = [v8[0] objectForKeyedSubscript:@"aweme_id"];
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, r10, @selector(description), @"aweme_id");
    if (!(r11 & 1)) goto label_0x3efca4;
    r12 = [v8[0] objectForKeyedSubscript:@"aweme_id"];
    r13 = [(id)r12 description];
    goto label_0x3efcac;

label_0x3efc9c: ;
    goto label_0x3efd18;

label_0x3efca4: ;
    r14 = [0 length];
    if (!r14) goto label_0x3efd0c;
    r15 = [0 objectForKeyedSubscript:@"live_reason"];
    if (r15) goto label_0x3efcf8;
    r16 = [0 objectForKeyedSubscript:@"cell_room"];
    if (!r16) goto label_0x3efd34;

label_0x3efcf8: ;
    goto label_0x3efd14;

label_0x3efd0c: ;
    if (!0) goto label_0x3efd24;
    r17 = [(id)r5 addObject:0];
    if ((0 + 1) < r6) goto label_0x3efc24;
    goto label_0x3f0e58;

label_0x3efd34: ;
    r18 = [0 objectForKeyedSubscript:@"aweme_type"];
    r19 = [(id)r18 integerValue];
    if (r19 != 0x65) goto label_0x3efd70;
    goto label_0x3efd14;

label_0x3efd70: ;
    r20 = [0 objectForKeyedSubscript:@"author"];
    r21 = [NSDictionary class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r20, r21, @"author");
    if (!(r22 & 1)) goto label_0x3efdc0;
    r23 = [0 objectForKeyedSubscript:@"author"];
    goto label_0x3efdc8;

label_0x3efdc0: ;

label_0x3efdc8: ;
    r24 = [0 objectForKeyedSubscript:@"nickname"];
    r25 = [NSString class];
    r26 = DY_SDK_CALL(objc_opt_isKindOfClass, r24, r25, @"nickname");
    if (!(r26 & 1)) goto label_0x3efe60;
    r27 = [0 objectForKeyedSubscript:@"nickname"];
    r28 = [(id)r27 length];
    if (!r28) goto label_0x3efe50;
    r29 = [0 objectForKeyedSubscript:@"nickname"];
    goto label_0x3efe5c;

label_0x3efe50: ;
    r30 = [0 objectForKeyedSubscript:@"video"];
    r31 = [NSDictionary class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r30, r31, @"video");
    if (!(r32 & 1)) goto label_0x3efeac;
    r33 = [0 objectForKeyedSubscript:@"video"];
    goto label_0x3efeb0;

label_0x3efeac: ;
    r34 = [NSMutableArray array];
    r35 = [@[@"origin_cover", @"cover", @"dynamic_cover"] countByEnumeratingWithState:&local_0x2a0 objects:&local_0x660 count:16];
    if (!r35) goto label_0x3effcc;

label_0x3efef4: ;

label_0x3efef8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3eff10;
    r36 = DY_SDK_CALL(objc_enumerationMutation, @[@"origin_cover", @"cover", @"dynamic_cover"]);

label_0x3eff10: ;
    r37 = [0 objectForKeyedSubscript:v8[0]];
    r38 = hook_or_fn_0x3f0ea8(r37, v8[0]);
    r39 = [(id)r38 countByEnumeratingWithState:&local_0x260 objects:&local_0x5e0 count:16];
    if (!r39) goto label_0x3effa4;

label_0x3eff5c: ;

label_0x3eff60: ;
    if ((*v8) == (*v8)) goto label_0x3eff70;
    r40 = DY_SDK_CALL(objc_enumerationMutation, r38);

label_0x3eff70: ;
    r41 = [(id)r34 containsObject:v8[0]];
    if ((r41 & 1)) goto label_0x3eff88;
    r42 = [(id)r34 addObject:v8[0]];
    if ((0 + 1) < r39) goto label_0x3eff60;
    r43 = [(id)r38 countByEnumeratingWithState:&local_0x260 objects:&local_0x5e0 count:16];
    if (r43) goto label_0x3eff5c;
    if ((0 + 1) < r35) goto label_0x3efef8;
    r44 = [@[@"origin_cover", @"cover", @"dynamic_cover"] countByEnumeratingWithState:&local_0x2a0 objects:&local_0x660 count:16];
    if (r44) goto label_0x3efef4;
    r45 = [NSMutableArray array];
    r46 = [@[@"play_addr_h264", @"play_addr", @"play_addr_265", @"download_addr"] countByEnumeratingWithState:&local_0x220 objects:&local_0x560 count:16];
    if (!r46) goto label_0x3f00e0;

label_0x3f0008: ;

label_0x3f000c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3f0024;
    r47 = DY_SDK_CALL(objc_enumerationMutation, @[@"play_addr_h264", @"play_addr", @"play_addr_265", @"download_addr"]);

label_0x3f0024: ;
    r48 = [0 objectForKeyedSubscript:v8[0]];
    r49 = hook_or_fn_0x3f0ea8(r48, v8[0]);
    r50 = [(id)r49 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x4e0 count:16];
    if (!r50) goto label_0x3f00b8;

label_0x3f0070: ;

label_0x3f0074: ;
    if ((*v8) == (*v8)) goto label_0x3f0084;
    r51 = DY_SDK_CALL(objc_enumerationMutation, r49);

label_0x3f0084: ;
    r52 = [(id)r45 containsObject:v8[0]];
    if ((r52 & 1)) goto label_0x3f009c;
    r53 = [(id)r45 addObject:v8[0]];
    if ((0 + 1) < r50) goto label_0x3f0074;
    r54 = [(id)r49 countByEnumeratingWithState:&local_0x1e0 objects:&local_0x4e0 count:16];
    if (r54) goto label_0x3f0070;
    if ((0 + 1) < r46) goto label_0x3f000c;
    r55 = [@[@"play_addr_h264", @"play_addr", @"play_addr_265", @"download_addr"] countByEnumeratingWithState:&local_0x220 objects:&local_0x560 count:16];
    if (r55) goto label_0x3f0008;

label_0x3f00e0: ;
    r56 = [NSMutableArray array];
    r57 = [0 objectForKeyedSubscript:@"images"];
    r58 = [NSArray class];
    r59 = DY_SDK_CALL(objc_opt_isKindOfClass, r57, r58, @"images");
    if (!(r59 & 1)) goto label_0x3f0144;
    r60 = [0 objectForKeyedSubscript:@"images"];
    goto label_0x3f0148;

label_0x3f0144: ;

label_0x3f0148: ;
    r61 = [0 objectForKeyedSubscript:@"width"];
    r62 = [(id)r61 doubleValue];
    r63 = [0 objectForKeyedSubscript:@"height"];
    r64 = [(id)r63 doubleValue];
    r65 = [0 count];
    if (!r65) goto label_0x3f02b8;
    r66 = [0 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x460 count:16];
    if (!r66) goto label_0x3f02b4;

label_0x3f01c0: ;

label_0x3f01c4: ;
    if ((*v8) == (*v8)) goto label_0x3f01d4;
    r67 = DY_SDK_CALL(objc_enumerationMutation, 0);

label_0x3f01d4: ;
    r68 = [NSDictionary class];
    r69 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r68);
    if (!(r69 & 1)) goto label_0x3f0298;
    r70 = [v8[0] objectForKeyedSubscript:@"url_list"];
    r71 = hook_or_fn_0x3f0ea8(r70, r68, @"url_list");
    r72 = [(id)r71 count];
    if (!r72) goto label_0x3f0290;
    r73 = [(id)r56 addObject:r71];
    if (d8 hi d13) goto label_0x3f0290;
    r74 = [v8[0] objectForKeyedSubscript:@"width"];
    r75 = [(id)r74 doubleValue];
    r76 = [v8[0] objectForKeyedSubscript:@"height"];
    r77 = [(id)r76 doubleValue];

label_0x3f0290: ;
    if ((0 + 1) < r66) goto label_0x3f01c4;
    r78 = [0 countByEnumeratingWithState:&local_0x1a0 objects:&local_0x460 count:16];
    if (r78) goto label_0x3f01c0;
    r79 = [(id)r56 count];
    if (!r79) goto label_0x3f02fc;
    r80 = [0 objectForKeyedSubscript:@"aweme_type"];
    r81 = [(id)r80 integerValue];
    if (r81 != 0x44) goto label_0x3f02f0;
    goto label_0x3f030c;
    r82 = [(id)r45 count];
    if (!r82) goto label_0x3f030c;
    r83 = [(id)r45 count];
    if (!r83) goto label_0x3f06b4;
    goto label_0x3f0310;

label_0x3f030c: ;

label_0x3f0310: ;

label_0x3f0314: ;
    r84 = [(id)r34 count];
    if (r84) goto label_0x3f0344;
    r85 = [(id)r56 count];
    if (!r85) goto label_0x3f0344;
    r86 = [(id)r56 firstObject];
    r87 = [(id)r34 addObjectsFromArray:r86];
    r88 = [(id)r34 count];
    if (!r88) goto label_0x3f0664;
    r89 = [DIInsHomePostItem new];
    r90 = [(id)r89 setItemID:0];
    r91 = [0 objectForKeyedSubscript:@"uid"];
    r92 = DY_SDK_CALL(objc_opt_respondsToSelector, r91, @selector(description), @"uid");
    if (!(r92 & 1)) goto label_0x3f03ac;
    r93 = [0 objectForKeyedSubscript:@"uid"];
    r94 = [(id)r93 description];
    r95 = [(id)r89 setAuthorUID:r94];
    if (!(r92 & 1)) goto label_0x3f03c0;
    r96 = [0 objectForKeyedSubscript:@"sec_uid"];
    r97 = [NSString class];
    r98 = DY_SDK_CALL(objc_opt_isKindOfClass, r96, r97, @"sec_uid");
    if (!(r98 & 1)) goto label_0x3f0408;
    r99 = [0 objectForKeyedSubscript:@"sec_uid"];
    r100 = [(id)r89 setAuthorSecUID:r99];
    if (!(r98 & 1)) goto label_0x3f0418;
    r101 = [(id)r89 setAuthorName:@"抖音用户"];
    r102 = [NSMutableArray array];
    r103 = [@[@"avatar_thumb", @"avatar_medium", @"avatar_larger"] countByEnumeratingWithState:&local_0x160 objects:&local_0x3e0 count:16];
    if (!r103) goto label_0x3f053c;

label_0x3f046c: ;

label_0x3f0470: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3f0488;
    r104 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatar_thumb", @"avatar_medium", @"avatar_larger"]);

label_0x3f0488: ;
    r105 = [0 objectForKeyedSubscript:v8[0]];
    r106 = hook_or_fn_0x3f0ea8(r105, v8[0]);
    r107 = [(id)r106 countByEnumeratingWithState:&local_0x120 objects:&local_0x360 count:16];
    if (!r107) goto label_0x3f0514;

label_0x3f04d0: ;

label_0x3f04d4: ;
    if ((*v8) == (*v8)) goto label_0x3f04e4;
    r108 = DY_SDK_CALL(objc_enumerationMutation, r106);

label_0x3f04e4: ;
    r109 = [(id)r102 containsObject:v8[0]];
    if ((r109 & 1)) goto label_0x3f04f8;
    r110 = [(id)r102 addObject:v8[0]];
    if ((0 + 1) < r107) goto label_0x3f04d4;
    r111 = [(id)r106 countByEnumeratingWithState:&local_0x120 objects:&local_0x360 count:16];
    if (r111) goto label_0x3f04d0;
    if ((0 + 1) < r103) goto label_0x3f0470;
    r112 = [@[@"avatar_thumb", @"avatar_medium", @"avatar_larger"] countByEnumeratingWithState:&local_0x160 objects:&local_0x3e0 count:16];
    if (r112) goto label_0x3f046c;

label_0x3f053c: ;
    r113 = [(id)r89 setAuthorAvatarURLs:r102];
    r114 = [0 objectForKeyedSubscript:@"follow_status"];
    r115 = [(id)r114 integerValue];
    r116 = [(id)r89 setIsFollowed:(r115 > 0)];
    r117 = [(id)r89 setHasActiveStory:0];
    r118 = [0 objectForKeyedSubscript:@"desc"];
    r119 = [NSString class];
    r120 = DY_SDK_CALL(objc_opt_isKindOfClass, r118, r119, @"desc");
    if (!(r120 & 1)) goto label_0x3f05d8;
    r121 = [0 objectForKeyedSubscript:@"desc"];
    r122 = [(id)r89 setCaptionText:r121];
    r123 = [0 objectForKeyedSubscript:@"create_time"];
    r124 = [(id)r123 longLongValue];
    r125 = [(id)r89 setCreateTime:r124];
    r126 = [0 objectForKeyedSubscript:@"ip_attribution"];
    r127 = [NSString class];
    r128 = DY_SDK_CALL(objc_opt_isKindOfClass, r126, r127, @"ip_attribution");
    if (!(r128 & 1)) goto label_0x3f0670;
    r129 = [0 objectForKeyedSubscript:@"ip_attribution"];
    goto label_0x3f06d0;

label_0x3f0664: ;
    goto label_0x3f0e18;

label_0x3f0670: ;
    r130 = [0 objectForKeyedSubscript:r129];
    r131 = [NSString class];
    r132 = DY_SDK_CALL(objc_opt_isKindOfClass, r130, r131, r129);
    if (!(r132 & 1)) goto label_0x3f06c8;
    r133 = [0 objectForKeyedSubscript:r129];
    goto label_0x3f06cc;
    r134 = [(id)r56 count];
    if (!r134) goto label_0x3f0e4c;
    goto label_0x3f0314;

label_0x3f06cc: ;
    r135 = [0 setIpLocation:((@"" == 0) ? @"" : @"")];
    r136 = [0 objectForKeyedSubscript:@"city"];
    r137 = [NSString class];
    r138 = DY_SDK_CALL(objc_opt_isKindOfClass, r136, r137, @"city");
    if (!(r138 & 1)) goto label_0x3f0720;
    goto label_0x3f0758;

label_0x3f0720: ;
    r139 = DY_SDK_CALL(objc_opt_respondsToSelector, r136, @selector(stringValue));
    if (!(r139 & 1)) goto label_0x3f074c;
    r140 = [(id)r136 stringValue];
    goto label_0x3f0758;

label_0x3f074c: ;

label_0x3f0758: ;
    r141 = [0 setCityCode:@""];
    if (!0) goto label_0x3f076c;

label_0x3f076c: ;
    r142 = [0 objectForKeyedSubscript:@"region"];
    r143 = [NSString class];
    r144 = DY_SDK_CALL(objc_opt_isKindOfClass, r142, r143, @"region");
    if (!(r144 & 1)) goto label_0x3f07b4;
    r145 = [0 objectForKeyedSubscript:@"region"];
    r146 = [0 setRegion:r145];
    if (!(r144 & 1)) goto label_0x3f07c4;
    r147 = [0 createTime];
    r148 = hook_or_fn_0x3f0fc0(r147, r143, r145);
    r149 = [0 setFormattedTime:r148];
    r150 = [0 objectForKeyedSubscript:@"music"];
    r151 = [0[0xc18] class];
    r152 = DY_SDK_CALL(objc_opt_isKindOfClass, r150, r151, @"music");
    if (!(r152 & 1)) goto label_0x3f0834;
    r153 = [0 objectForKeyedSubscript:@"music"];
    goto label_0x3f0838;

label_0x3f0834: ;

label_0x3f0838: ;
    r154 = [0 objectForKeyedSubscript:@"title"];
    r155 = [NSString class];
    r156 = DY_SDK_CALL(objc_opt_isKindOfClass, r154, r155, @"title");
    if (!(r156 & 1)) goto label_0x3f0894;
    r157 = [0 objectForKeyedSubscript:@"title"];
    r158 = [0 objectForKeyedSubscript:@"author"];
    r159 = [NSString class];
    r160 = DY_SDK_CALL(objc_opt_isKindOfClass, r158, r159, @"author");
    if (!(r160 & 1)) goto label_0x3f08d8;
    r161 = [0 objectForKeyedSubscript:@"author"];
    r162 = [(id)r157 length];
    if (!r162) goto label_0x3f0914;
    r163 = [(id)r161 length];
    if (!r163) goto label_0x3f093c;
    goto label_0x3f0928;

label_0x3f0914: ;

label_0x3f0928: ;
    r164 = [(id)v0 stringWithFormat:v2];
    goto label_0x3f0944;

label_0x3f093c: ;
    r165 = [0 setMusicText:r157];
    if (!r162) goto label_0x3f0d1c;
    if (!0) goto label_0x3f0958;

label_0x3f0958: ;
    r166 = [0 objectForKeyedSubscript:@"play_url"];
    r167 = hook_or_fn_0x3f0ea8(r166, @"play_url");
    r168 = [0 setMusicPlayURLs:r167];
    r169 = [0 objectForKeyedSubscript:@"audition_duration"];
    r170 = [(id)r169 longLongValue];
    r171 = [0 setMusicBeginTimeMs:0];
    r172 = [0 setIsAlbum:1];
    if (!1) goto label_0x3f09d8;
    r173 = [(id)r56 copy];
    r174 = [0 setAlbumImageURLGroups:r173];
    if (!1) goto label_0x3f09f0;
    r175 = [(id)r34 copy];
    r176 = [0 setCoverURLs:r175];
    r177 = [(id)r45 copy];
    r178 = [0 setVideoPlayURLs:r177];
    r179 = [0 setMediaAspectRatio:r177];
    r180 = [0 objectForKeyedSubscript:@"statistics"];
    r181 = [NSDictionary class];
    r182 = DY_SDK_CALL(objc_opt_isKindOfClass, r180, r181, @"statistics");
    if (!(r182 & 1)) goto label_0x3f0a68;
    r183 = [0 objectForKeyedSubscript:@"statistics"];
    goto label_0x3f0a6c;

label_0x3f0a68: ;
    r184 = [0 objectForKeyedSubscript:@"digg_count"];
    r185 = [(id)r184 longLongValue];
    r186 = [0 setDiggCount:r185];
    r187 = [0 objectForKeyedSubscript:@"comment_count"];
    r188 = [(id)r187 longLongValue];
    r189 = [0 setCommentCount:r188];
    r190 = [0 objectForKeyedSubscript:@"share_count"];
    r191 = [(id)r190 longLongValue];
    r192 = [0 setShareCount:r191];
    r193 = [0 objectForKeyedSubscript:@"repost_count"];
    r194 = [(id)r193 longLongValue];
    if (r194 > 0) goto label_0x3f0b38;
    r195 = [0 diggCount];
    r196 = [0 shareCount];
    r197 = hook_or_fn_0x3f1130(0, r195, r196);
    r198 = [0 setRepostCount:r197];
    r199 = [0 objectForKeyedSubscript:@"user_digged"];
    r200 = [(id)r199 integerValue];
    r201 = [0 setIsLiked:(r200 > 0)];
    r202 = [0 setLikedPresetIdx:-1];
    r203 = [0 objectForKeyedSubscript:@"is_collects_selected"];
    r204 = [(id)r203 integerValue];
    r205 = [0 setIsCollected:(r204 > 0)];
    r206 = [(id)r121 length];
    if (r206 ls 24) goto label_0x3f0bd8;
    r207 = [(id)r121 substringToIndex:24];
    goto label_0x3f0be0;

label_0x3f0be0: ;
    r208 = [0 authorUID];
    r209 = [(id)r208 length];
    if (!r209) goto label_0x3f0c1c;
    r210 = [0 authorUID];

label_0x3f0c1c: ;
    r211 = [NSString stringWithFormat:@"%@|%@"];
    r212 = [0 setContentFingerprint:r211];
    if (!r209) goto label_0x3f0c50;
    r213 = [0 objectForKeyedSubscript:@"risk_infos"];
    r214 = [NSDictionary class];
    r215 = DY_SDK_CALL(objc_opt_isKindOfClass, r213, r214, @"risk_infos");
    if (!(r215 & 1)) goto label_0x3f0ca4;
    r216 = [0 objectForKeyedSubscript:@"risk_infos"];
    goto label_0x3f0ca8;

label_0x3f0ca4: ;

label_0x3f0ca8: ;
    r217 = [0 objectForKeyedSubscript:@"content"];
    r218 = [NSString class];
    r219 = DY_SDK_CALL(objc_opt_isKindOfClass, r217, r218, @"content");
    if (!(r219 & 1)) goto label_0x3f0d08;
    r220 = [0 objectForKeyedSubscript:@"content"];
    r221 = [(id)r220 length];
    if (!r221) goto label_0x3f0d28;
    goto label_0x3f0dc8;
    if (0) goto label_0x3f0954;
    goto label_0x3f0958;

label_0x3f0d28: ;
    r222 = [0 objectForKeyedSubscript:@"aigc_info"];
    r223 = [NSDictionary class];
    r224 = DY_SDK_CALL(objc_opt_isKindOfClass, r222, r223, @"aigc_info");
    if (!(r224 & 1)) goto label_0x3f0db4;
    r225 = [0 objectForKeyedSubscript:@"aigc_info"];
    r226 = [(id)r225 objectForKeyedSubscript:@"aigc_label_type"];
    r227 = [(id)r226 longLongValue];
    if (r227 >= 1) goto label_0x3f0dc0;
    goto label_0x3f0dc8;

label_0x3f0db4: ;

label_0x3f0dc8: ;
    r228 = [0 setRiskNoticeText:((r220 == 0) ? @"" : r220)];

label_0x3f0e18: ;
    goto label_0x3efd00;

label_0x3f0e4c: ;
    goto label_0x3f0e1c;
    r229 = [(id)r45 countByEnumeratingWithState:&local_0xe0 objects:&local_0x2e0 count:16];
    if (r229) goto label_0x3efc08;
    if (!r220) goto label_0x3f0e80;
    r230 = (r220[0x10])(r220, r220, &local_0xe0, &local_0x2e0);
    if ((*stack_chk_guard) != r220[0x10]) goto label_0x3f0ea4;
    return r220;

label_0x3f0ea4: ;

label_0x3efbb4: ;
label_0x3efcac: ;
label_0x3efd00: ;
label_0x3efd14: ;
label_0x3efd18: ;
label_0x3efd24: ;
label_0x3efe5c: ;
label_0x3efe60: ;
label_0x3efeb0: ;
label_0x3eff88: ;
label_0x3effa4: ;
label_0x3effcc: ;
label_0x3f009c: ;
label_0x3f00b8: ;
label_0x3f0298: ;
label_0x3f02b4: ;
label_0x3f02b8: ;
label_0x3f02f0: ;
label_0x3f02fc: ;
label_0x3f0344: ;
label_0x3f03ac: ;
label_0x3f03c0: ;
label_0x3f0408: ;
label_0x3f0418: ;
label_0x3f04f8: ;
label_0x3f0514: ;
label_0x3f05d8: ;
label_0x3f06b4: ;
label_0x3f06c8: ;
label_0x3f06d0: ;
label_0x3f07b4: ;
label_0x3f07c4: ;
label_0x3f0894: ;
label_0x3f08d8: ;
label_0x3f0944: ;
label_0x3f0954: ;
label_0x3f09d8: ;
label_0x3f09f0: ;
label_0x3f0a6c: ;
label_0x3f0b38: ;
label_0x3f0bd8: ;
label_0x3f0c50: ;
label_0x3f0d08: ;
label_0x3f0d1c: ;
label_0x3f0dc0: ;
label_0x3f0e1c: ;
label_0x3f0e58: ;
label_0x3f0e68: ;
label_0x3f0e80: ;
    return (DYVal)DYVal();
}

// [0x3f0ea8..0x3f0fc0] // Refs: NSArray, NSDictionary, NSMutableArray, NSString
DYVal hook_or_fn_0x3f0ea8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray array];
    r2 = [NSDictionary class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x3f0f00;
    r4 = [(id)arg0 objectForKeyedSubscript:@"url_list"];
    goto label_0x3f0f1c;
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r5, @"url_list", arg3);
    if (!(r6 & 1)) goto label_0x3f0f18;
    goto label_0x3f0f1c;

label_0x3f0f18: ;
    r7 = [NSArray class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r7);
    if (!(r8 & 1)) goto label_0x3f0fa0;
    r9 = [0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r9) goto label_0x3f0f9c;

label_0x3f0f48: ;
    if ((*v8) == (*v8)) goto label_0x3f0f58;
    r10 = DY_SDK_CALL(objc_enumerationMutation, 0);
    r11 = [NSString class];
    r12 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r11);
    if (!(r12 & 1)) goto label_0x3f0f88;
    r13 = [(*v8)[0] hasPrefix:@"http"];
    if (!r13) goto label_0x3f0f88;
    r14 = [(id)r1 containsObject:(*v8)[0]];
    if ((r14 & 1)) goto label_0x3f0f88;
    r15 = [(id)r1 addObject:(*v8)[0]];
    if ((0 + 1) < r9) goto label_0x3f0f4c;
    r16 = [0 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r16) goto label_0x3f0f48;
    if ((*stack_chk_guard) != (*v8)) goto label_0x3f0fbc;
    return r1;

label_0x3f0fbc: ;

label_0x3f0f00: ;
label_0x3f0f1c: ;
label_0x3f0f4c: ;
label_0x3f0f58: ;
label_0x3f0f88: ;
label_0x3f0f9c: ;
label_0x3f0fa0: ;
    return (DYVal)DYVal();
}

// [0x3f0fc0..0x3f1130] // Refs: NSDate, NSString
DYVal hook_or_fn_0x3f0fc0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v0, v2, v8;
    if (arg0 < 1) goto label_0x3f101c;
    r1 = [NSDate date];
    r2 = [(id)r1 timeIntervalSince1970];
    if ((1000 - ((arg0 hi 0x174876e800) ? 1000 : arg0)) >= 60) goto label_0x3f1028;

label_0x3f101c: ;
    goto label_0x3f10b4;

label_0x3f1028: ;
    if ((1000 - ((arg0 hi 0x174876e800) ? 1000 : arg0)) hi 0xe0f) goto label_0x3f1050;
    goto label_0x3f10a4;

label_0x3f1050: ;
    if (v8 hi 0x2a2) goto label_0x3f1078;
    goto label_0x3f10a4;

label_0x3f1078: ;
    if ((1000 - ((arg0 hi 0x174876e800) ? 1000 : arg0)) hi 0x278cff) goto label_0x3f10c0;

label_0x3f10a4: ;
    r3 = [(id)v0 stringWithFormat:v2];

label_0x3f10b4: ;
    return r3;

label_0x3f10c0: ;
    r4 = [NSDate dateWithTimeIntervalSince1970:v2];
    if (g_data_0x88fb60 != -1) goto label_0x3f1118;

label_0x3f10e8: ;
    r5 = [(id)g_data_0x88fb58 stringFromDate:r4];
    goto label_0x3f10b4;

label_0x3f1118: ;
    r6 = DY_SDK_CALL(dispatch_once, 0x88fb60, __global_block_0x3f12a0);
    goto label_0x3f10e8;
    return (DYVal)DYVal();
}

// [0x3f1130..0x3f1258] // Refs: NSString
DYVal hook_or_fn_0x3f1130(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v30, v8;
    if (arg1 < 29) goto label_0x3f1254;
    r1 = [(id)arg0 length];
    r2 = hook_or_fn_0x3f1258(((r1 == 0) ? @"0" : arg0), arg1, arg2, v30);
    r3 = [NSString stringWithFormat:@"rp_%@"];
    r4 = hook_or_fn_0x3f1258(r3, arg1, @"rp_%@", v30);
    if (arg2 < 1) goto label_0x3f1240;

label_0x3f1240: ;
    return ((v8 > 1) ? v8 : (0 + 1));
    return 0;

label_0x3f1254: ;
    return (DYVal)DYVal();
}

// [0x3f1258..0x3f12a0]
DYVal hook_or_fn_0x3f1258(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v9;
    r1 = [(id)arg0 UTF8String];
    if (!r1) goto label_0x3f1290;

label_0x3f127c: ;
    if (!v9) goto label_0x3f1290;
    goto label_0x3f127c;
    return 0xcbf29ce484222325;

label_0x3f1290: ;
    return (DYVal)DYVal();
}

// [0x3f12a0..0x3f12dc] // GlobalBlock struct @ 0x74b7a8 | Refs: NSDateFormatter
DYVal __global_block_invoke_0x3f12a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSDateFormatter new];
    g_data_0x88fb58 = r1;
    return [(id)g_data_0x88fb58 setDateFormat:@"M月d日"];
}

// [0x3f12dc..0x3f13a0] // Refs: NSString
DYVal hook_or_fn_0x3f12dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x10;
    DYVal v1, v2;
    r1 = [(id)arg1 count];
    if (!r1) goto label_0x3f1338;
    r2 = [(id)arg1 count];
    r3 = [NSString stringWithFormat:@"v2 count=%lu"];
    r4 = hook_or_fn_0x3748f8(@"feed_json", r3, @"v2 count=%lu", arg3);
    if (!arg0[0x28]) goto label_0x3f1394;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, @"v2 count=%lu", arg3);
    goto label_0x3f1394;
    r5 = hook_or_fn_0x3ec69c(0, @"/aweme/v1/feed/", arg0[0x20], &local_0x10);
    return arg1;

label_0x3f1338: ;
label_0x3f1394: ;
    return (DYVal)DYVal();
}

// [0x3f13a0..0x3f13f8]
DYVal hook_or_fn_0x3f13a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal local_0x8;
    DYVal v20, v21;
    return (v20[0x10])(v20, arg1, &local_0x8, arg3);
    return v21;
}

// [0x3f13f8..0x3f1454] // Refs: NSString
DYVal hook_or_fn_0x3f13f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v1;
    r1 = [(id)arg1 count];
    r2 = [NSString stringWithFormat:@"v1 count=%lu"];
    r3 = hook_or_fn_0x3748f8(@"feed_json", r2, @"v1 count=%lu", arg3);
    if (!arg0[0x20]) goto label_0x3f1448;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, @"v1 count=%lu", arg3);

label_0x3f1448: ;
    return arg1;
}

// [0x3f1454..0x3f14b4]
DYVal hook_or_fn_0x3f1454(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = hook_or_fn_0x3ef230(&local_0x0, (arg0 + 0x28), arg2, arg3);
    return (&local_0x0 + 0x28);
    r2 = __Unwind_Resume((&local_0x0 + 0x28), (arg0 + 0x28), arg2, arg3);
    return (DYVal)DYVal();
}

// [0x3f14b4..0x3f1540]
DYVal hook_or_fn_0x3f14b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, arg2, arg3);
    return (&local_0x0 + 0x48);
}

// [0x3f1540..0x3f1564]
DYVal hook_or_fn_0x3f1540(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0, v8;
    if (!(arg0[0x28][0x8][0x18] & 1)) goto label_0x3f1554;
    return arg0;

label_0x3f1554: ;
    *(v8 + 0x18) = 1;
    return (v0[0x20][0x10])(v0[0x20], v0[0x20][0x10]);
}

// [0x3f1564..0x3f165c] // Refs: NSArray, NSString
DYVal hook_or_fn_0x3f1564(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v8;
    if (!(arg0[0x40][0x8][0x18] & 1)) goto label_0x3f1578;
    return arg0;

label_0x3f1578: ;
    *(v8 + 0x18) = 1;
    if (!*(v0 + 0x48)) goto label_0x3f1650;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, v0[0x20], r1);
    if (!(r2 & 1)) goto label_0x3f15c0;
    r3 = [v0[0x20] count];
    if (!r3) goto label_0x3f15c0;
    goto label_0x3f15d8;

label_0x3f15c0: ;
    r4 = hook_or_fn_0x3eb5f4(v0[0x28], @"dataSource");
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5);
    if (!(r6 & 1)) goto label_0x3f15f4;
    r7 = [(id)*(v0 + 0x48) ingestModels:r4 replace:1];
    goto label_0x3f15f8;

label_0x3f15f4: ;
    r8 = [*(v0 + 0x48)[0x68] count];
    r9 = [NSString stringWithFormat:@"advance added=%lu total=%lu"];
    r10 = hook_or_fn_0x3748f8(@"feed_refresh", r9, @"advance added=%lu total=%lu");
    if (0 hi 2) goto label_0x3f1640;
    goto label_0x3f1648;

label_0x3f1640: ;
    if (!v0[0x38]) goto label_0x3f164c;
    return (v0[0x38][0x10])(v0[0x38]);

label_0x3f1650: ;
    return *(v0 + 0x48);

label_0x3f15d8: ;
label_0x3f15f8: ;
label_0x3f1648: ;
label_0x3f164c: ;
    return (DYVal)DYVal();
}

// [0x3f165c..0x3f16a8]
DYVal hook_or_fn_0x3f165c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    if (!*(arg0 + 0x28)) goto label_0x3f168c;
    r1 = [(id)arg1 count];
    if (!r1) goto label_0x3f168c;
    r2 = [(id)*(arg0 + 0x28) ingestParsedItems:arg1 replace:1];

label_0x3f168c: ;
    if (!arg0[0x20]) goto label_0x3f1698;
    return (arg0[0x20][0x10])(arg0[0x20]);
    return arg1;

label_0x3f1698: ;
    return (DYVal)DYVal();
}

// [0x3f16a8..0x3f16b0]
DYVal hook_or_fn_0x3f16a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] startIndependentFetchIfNeeded];
}

// [0x3f16b0..0x3f16fc]
DYVal hook_or_fn_0x3f16b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [(id)*(arg0 + 0x28) ingestParsedItems:arg1 replace:arg0[0x30]];
    if (!arg0[0x20]) goto label_0x3f16f4;
    return (arg0[0x20][0x10])(arg0[0x20], arg0[0x20][0x10], arg1, arg0[0x30]);

label_0x3f16f4: ;
    return v0;
}

// [0x3f16fc..0x3f176c]
DYVal hook_or_fn_0x3f16fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x8;
    r1 = hook_or_fn_0x3ef230(&local_0x8, (arg0 + 0x28), arg2, arg3);
    return (&local_0x8 + 0x28);
    r2 = __Unwind_Resume((&local_0x8 + 0x28), (arg0 + 0x28), arg2, arg3);
    return (DYVal)DYVal();
}

// [0x3f176c..0x3f1820]
DYVal hook_or_fn_0x3f176c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x8;
    DYVal v30;
    r1 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, arg2, v30);
    return (&local_0x8 + 0x50);
}

// [0x3f1820..0x3f18f0] // Refs: NSArray
DYVal hook_or_fn_0x3f1820(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v0;
    if (!(arg0[0x38][0x8][0x18] & 1)) goto label_0x3f1834;
    return arg0;

label_0x3f1834: ;
    if (!*(v0 + 0x40)) goto label_0x3f18e4;
    *(v0[0x38][0x8] + 0x18) = 1;
    *(*(v0 + 0x40) + 0x38) = 0;
    r1 = hook_or_fn_0x3eb5f4(v0[0x20], @"dataSource");
    r2 = [NSArray class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r2);
    if (!(r3 & 1)) goto label_0x3f1894;
    r4 = [(id)r1 count];
    if (!r4) goto label_0x3f1894;
    r5 = [(id)*(v0 + 0x40) ingestModels:r1 replace:v0[0x50]];
    r6 = [*(v0 + 0x40)[0x68] count];
    if (r6 hi 3) goto label_0x3f18d4;
    if (v0[0x51] != 1) goto label_0x3f18d4;
    if (v0[0x48] hi 1) goto label_0x3f18d4;
    r7 = [(id)*(v0 + 0x40) setActiveDataController:0];
    r8 = (v0[0x28][0x10])(v0[0x28], v0[0x50], 0, v0[0x50]);
    goto label_0x3f18e0;

label_0x3f18d4: ;
    if (!v0[0x30]) goto label_0x3f18e0;
    return (v0[0x30][0x10])(v0[0x30]);

label_0x3f18e4: ;
    return *(v0 + 0x40);

label_0x3f1894: ;
label_0x3f18e0: ;
    return (DYVal)DYVal();
}

// [0x3f18f0..0x3f1a84] // Refs: NSArray, NSString
DYVal hook_or_fn_0x3f18f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v0, v8;
    if (!(arg0[0x48][0x8][0x18] & 1)) goto label_0x3f1904;
    return arg0;

label_0x3f1904: ;
    *(v8 + 0x18) = 1;
    if (!*(v0 + 0x50)) goto label_0x3f1a78;
    *(*(v0 + 0x50) + 0x38) = 0;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, v0[0x20], r1);
    if (!(r2 & 1)) goto label_0x3f1950;
    r3 = [v0[0x20] count];
    if (!r3) goto label_0x3f1950;
    goto label_0x3f1968;

label_0x3f1950: ;
    r4 = hook_or_fn_0x3eb5f4(v0[0x28], @"dataSource");
    r5 = [NSArray class];
    r6 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r5);
    if (!(r6 & 1)) goto label_0x3f1988;
    r7 = [(id)*(v0 + 0x50) ingestModels:r4 replace:v0[0x60]];
    goto label_0x3f198c;

label_0x3f1988: ;
    if ((v0[0x58] - 1) hi 2) goto label_0x3f19a8;
    goto label_0x3f19b0;

label_0x3f19a8: ;
    r8 = [NSArray class];
    r9 = DY_SDK_CALL(objc_opt_isKindOfClass, r4, r8);
    if (!(r9 & 1)) goto label_0x3f19c8;
    r10 = [(id)r4 count];
    goto label_0x3f19cc;

label_0x3f19c8: ;
    r11 = [*(v0 + 0x50)[0x68] count];
    r12 = [v0[0x30] localizedDescription];
    r13 = [NSString stringWithFormat:@"done src=%@ raw=%lu added=%lu total=%lu err=%@"];
    r14 = hook_or_fn_0x3748f8(@"feed_fetch", r13, @"done src=%@ raw=%lu added=%lu total=%lu err=%@");
    r15 = [*(v0 + 0x50)[0x68] count];
    if (r15 hi 3) goto label_0x3f1a68;
    if (v0[0x61] != 1) goto label_0x3f1a68;
    if (v0[0x58] hi 1) goto label_0x3f1a68;
    r16 = (v0[0x38][0x10])(v0[0x38], v0[0x60], @"done src=%@ raw=%lu added=%lu total=%lu err=%@");
    goto label_0x3f1a74;

label_0x3f1a68: ;
    if (!v0[0x40]) goto label_0x3f1a74;
    return (v0[0x40][0x10])(v0[0x40]);

label_0x3f1a78: ;
    return *(v0 + 0x50);

label_0x3f1968: ;
label_0x3f198c: ;
label_0x3f19b0: ;
label_0x3f19cc: ;
label_0x3f1a74: ;
    return (DYVal)DYVal();
}

// [0x3f1a84..0x3f1ab8]
DYVal hook_or_fn_0x3f1a84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 7, arg3);
    r3 = __Block_object_assign((arg0 + 0x48), arg1[0x48], 8, arg3);
    return DY_SDK_CALL(objc_copyWeak, (arg0 + 0x50), (arg1 + 0x50), 8, arg3);
}

// [0x3f1ab8..0x3f1b28]
DYVal hook_or_fn_0x3f1ab8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!*(arg0 + 0x28)) goto label_0x3f1b0c;
    r1 = [(id)arg1 count];
    if (!r1) goto label_0x3f1b0c;
    if (arg0[0x30] != 1) goto label_0x3f1b00;
    r2 = [*(arg0 + 0x28)[0x68] count];
    goto label_0x3f1b04;

label_0x3f1b00: ;
    r3 = [(id)*(arg0 + 0x28) ingestParsedItems:arg1 replace:0];

label_0x3f1b0c: ;
    if (!arg0[0x20]) goto label_0x3f1b18;
    return (arg0[0x20][0x10])(arg0[0x20]);
    return arg1;

label_0x3f1b04: ;
label_0x3f1b18: ;
    return (DYVal)DYVal();
}

// [0x3f1b28..0x3f3760] // Refs: DIInsHomePostItem, DIInsHomeTextLink, NSArray, NSCharacterSet
DYVal hook_or_fn_0x3f1b28(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188, r189, r190, r191, r192;
    DYVal r193, r194, r195, r196, r197, r198, r199, r200, r201, r202, r203, r204, r205, r206, r207, r208;
    DYVal r209, r210, r211, r212, r213, r214, r215, r216, r217, r218, r219, r220, r221, r222, r223, r224;
    DYVal r225, r226, r227, r228, r229, r230, r231, r232, r233, r234, r235, r236, r237, r238, r239, r240;
    DYVal r241, r242, r243, r244, r245, r246, r247, r248, r249, r250, r251, r252, r253, r254, r255, r256;
    DYVal r257, r258, r259, r260, r261, r262, r263, r264, r265, r266, r267, r268, r269, r270, r271, r272;
    DYVal r273, r274, r275, r276, r277, r278, r279, r280, r281, r282, r283, r284, r285, r286, r287, r288;
    DYVal r289, r290, r291, r292, r293, r294, r295, r296, r297, r298, r299, r300, r301, r302, r303, r304;
    DYVal r305, r306, r307, r308, r309, r310, r311, r312, r313, r314, r315, r316, r317, r318, r319, r320;
    DYVal r321, r322, r323, r324, r325, r326, r327;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f0, local_0x230, local_0x270, local_0x2b0, local_0x2f0, local_0x330, local_0x370, local_0x3b0, local_0x3f0;
    DYVal local_0x430, local_0x470, local_0x4b0, local_0x4f0, local_0x538, local_0x5b8, local_0x638, local_0x6b8, local_0x738, local_0x750, local_0x7d0, local_0x850;
    DYVal local_0x8d0, local_0x950, local_0x9d0, local_0xa50, local_0xad0, local_0xb50, local_0xbd0, local_0xc50, local_0xcd0, local_0xf0;
    DYVal stack_chk_guard, v1, v2, v29, v30, v8;
    double d9 = 0.0;
    if (!arg0) goto label_0x3f1bf8;
    r1 = [(id)arg0 class];
    r2 = DY_SDK_CALL(NSStringFromClass, r1, v30, arg2, arg3);
    r3 = [(id)r2 containsString:@"Aweme"];
    if (!r3) goto label_0x3f1c00;
    r4 = hook_or_fn_0x3eac5c(arg0, @"itemID", @"Aweme", arg3);
    r5 = [(id)r4 length];
    if (r5) goto label_0x3f1ba8;
    r6 = hook_or_fn_0x3eac5c(arg0, @"awemeId", @"Aweme", arg3);
    r7 = [(id)r6 length];
    if (!r7) goto label_0x3f1c08;
    r8 = hook_or_fn_0x3eb5f4(arg0, @"isLive", @"Aweme", arg3);
    r9 = [(id)r8 boolValue];
    if (!(r9 & 1)) goto label_0x3f1c10;
    r10 = hook_or_fn_0x3eb5f4(arg0, @"video", @"Aweme", arg3);
    if (r10) goto label_0x3f1c14;
    goto label_0x3f360c;

label_0x3f1bf8: ;
    goto label_0x3f3614;

label_0x3f1c00: ;
    goto label_0x3f3610;

label_0x3f1c08: ;
    goto label_0x3f360c;

label_0x3f1c14: ;
    r11 = hook_or_fn_0x3eb5f4(arg0, @"author");
    r12 = hook_or_fn_0x3eac5c(r11, @"nickname");
    r13 = [(id)r12 length];
    if (r13) goto label_0x3f1c68;
    r14 = hook_or_fn_0x3eac5c(r11, @"uniqueID");
    r15 = [(id)r14 length];
    if (!r15) goto label_0x3f1c88;
    goto label_0x3f1c98;
    r16 = [NSMutableArray array];
    r17 = [@[@"avatarThumb", @"avatarMedium", @"avatarLarger"] countByEnumeratingWithState:&local_0x470 objects:&local_0xc50 count:16];
    if (!r17) goto label_0x3f1dcc;

label_0x3f1ce8: ;

label_0x3f1cec: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3f1cfc;
    r18 = DY_SDK_CALL(objc_enumerationMutation, @[@"avatarThumb", @"avatarMedium", @"avatarLarger"]);

label_0x3f1cfc: ;
    r19 = hook_or_fn_0x3eb5f4(r11, v8[0]);
    r20 = hook_or_fn_0x3ecdc8(r19, v8[0]);
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x430 objects:&local_0xbd0 count:16];
    if (!r21) goto label_0x3f1da0;

label_0x3f1d58: ;

label_0x3f1d5c: ;
    if ((*v8) == (*v8)) goto label_0x3f1d6c;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x3f1d6c: ;
    r23 = [(id)r16 containsObject:v8[0]];
    if ((r23 & 1)) goto label_0x3f1d84;
    r24 = [(id)r16 addObject:v8[0]];
    if ((0 + 1) < r21) goto label_0x3f1d5c;
    r25 = [(id)r20 countByEnumeratingWithState:&local_0x430 objects:&local_0xbd0 count:16];
    if (r25) goto label_0x3f1d58;
    r26 = [(id)r16 count];
    if (r26 hi 1) goto label_0x3f1dcc;
    if ((0 + 1) < r17) goto label_0x3f1cec;
    r27 = [@[@"avatarThumb", @"avatarMedium", @"avatarLarger"] countByEnumeratingWithState:&local_0x470 objects:&local_0xc50 count:16];
    if (r27) goto label_0x3f1ce8;
    r28 = [NSMutableArray array];
    r29 = hook_or_fn_0x3eb5f4(arg0, @"albumImages", &local_0x470, &local_0xc50);
    if (!r29) goto label_0x3f1e10;
    goto label_0x3f1e30;

label_0x3f1e10: ;
    r30 = hook_or_fn_0x3eb5f4(r29, @"images");
    r31 = [NSArray class];
    r32 = DY_SDK_CALL(objc_opt_isKindOfClass, r30, r31);
    if (!(r32 & 1)) goto label_0x3f1f4c;
    r33 = [(id)r30 count];
    if (!r33) goto label_0x3f1f50;
    r34 = [(id)r30 countByEnumeratingWithState:&local_0x3f0 objects:&local_0xb50 count:16];
    if (!r34) goto label_0x3f1f44;

label_0x3f1e8c: ;

label_0x3f1e90: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3f1ea0;
    r35 = DY_SDK_CALL(objc_enumerationMutation, r30);

label_0x3f1ea0: ;
    r36 = hook_or_fn_0x3ecdc8(v8[0]);
    r37 = [(id)r36 count];
    if (r37) goto label_0x3f1ef4;
    r38 = hook_or_fn_0x3eb5f4(v8[0], @"downloadURLList");
    r39 = hook_or_fn_0x3ecdc8(r38, @"downloadURLList");
    r40 = [(id)r39 count];
    if (!r40) goto label_0x3f1f04;
    r41 = [(id)r28 addObject:r39];

label_0x3f1f04: ;
    if (d9 hi 0.0) goto label_0x3f1f24;
    r42 = hook_or_fn_0x3eb59c(v8[0], @"width");
    r43 = hook_or_fn_0x3eb59c(v8[0], @"height");
    if ((0 + 1) < r34) goto label_0x3f1e90;
    r44 = [(id)r30 countByEnumeratingWithState:&local_0x3f0 objects:&local_0xb50 count:16];
    if (r44) goto label_0x3f1e8c;
    goto label_0x3f1f50;

label_0x3f1f4c: ;

label_0x3f1f50: ;
    r45 = hook_or_fn_0x3eb5f4(arg0, @"video");
    r46 = [NSMutableArray array];
    r47 = [NSMutableArray array];
    if (!r45) goto label_0x3f2604;
    r48 = [@[@"originCover", @"coverURL", @"cover", @"dynamicCover"] countByEnumeratingWithState:&local_0x3b0 objects:&local_0xad0 count:16];
    if (!r48) goto label_0x3f20b0;

label_0x3f1fc8: ;

label_0x3f1fcc: ;
    if ((*v8) == (*v8)) goto label_0x3f1fe4;
    r49 = DY_SDK_CALL(objc_enumerationMutation, @[@"originCover", @"coverURL", @"cover", @"dynamicCover"]);

label_0x3f1fe4: ;
    r50 = hook_or_fn_0x3eb5f4(r45, v8[0]);
    r51 = hook_or_fn_0x3ecdc8(r50, v8[0]);
    r52 = [(id)r51 countByEnumeratingWithState:&local_0x370 objects:&local_0xa50 count:16];
    if (!r52) goto label_0x3f207c;

label_0x3f2030: ;

label_0x3f2034: ;
    if ((*v8) == (*v8)) goto label_0x3f2044;
    r53 = DY_SDK_CALL(objc_enumerationMutation, r51);

label_0x3f2044: ;
    r54 = [(id)r46 containsObject:v8[0]];
    if ((r54 & 1)) goto label_0x3f2060;
    r55 = [(id)r46 addObject:v8[0]];
    if ((0 + 1) < r52) goto label_0x3f2034;
    r56 = [(id)r51 countByEnumeratingWithState:&local_0x370 objects:&local_0xa50 count:16];
    if (r56) goto label_0x3f2030;
    r57 = [(id)r46 count];
    if (r57 hi 1) goto label_0x3f20b0;
    if ((0 + 1) < r48) goto label_0x3f1fcc;
    r58 = [@[@"originCover", @"coverURL", @"cover", @"dynamicCover"] countByEnumeratingWithState:&local_0x3b0 objects:&local_0xad0 count:16];
    if (r58) goto label_0x3f1fc8;
    r59 = [NSMutableArray array];
    r60 = [@[@"h264URL", @"playURL", @"playAddr", @"downloadURL"] countByEnumeratingWithState:&local_0x330 objects:&local_0x9d0 count:16];
    if (!r60) goto label_0x3f21d0;

label_0x3f20f0: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3f210c;
    r61 = DY_SDK_CALL(objc_enumerationMutation, @[@"h264URL", @"playURL", @"playAddr", @"downloadURL"]);

label_0x3f210c: ;
    r62 = hook_or_fn_0x3eb5f4(r45, v8[0]);
    r63 = hook_or_fn_0x3ecdc8(r62, v8[0]);
    r64 = [(id)r63 countByEnumeratingWithState:&local_0x2f0 objects:&local_0x950 count:16];
    if (!r64) goto label_0x3f21a8;

label_0x3f2160: ;

label_0x3f2164: ;
    if ((*v8) == (*v8)) goto label_0x3f2174;
    r65 = DY_SDK_CALL(objc_enumerationMutation, r63);

label_0x3f2174: ;
    r66 = [(id)r59 containsObject:v8[0]];
    if ((r66 & 1)) goto label_0x3f218c;
    r67 = [(id)r59 addObject:v8[0]];
    if ((0 + 1) < r64) goto label_0x3f2164;
    r68 = [(id)r63 countByEnumeratingWithState:&local_0x2f0 objects:&local_0x950 count:16];
    if (r68) goto label_0x3f2160;
    if ((0 + 1) < r60) goto label_0x3f20f4;
    r69 = [@[@"h264URL", @"playURL", @"playAddr", @"downloadURL"] countByEnumeratingWithState:&local_0x330 objects:&local_0x9d0 count:16];
    if (r69) goto label_0x3f20f0;

label_0x3f21d0: ;
    r70 = hook_or_fn_0x3eb5f4(r45, @"bitRate");
    r71 = [NSArray class];
    r72 = DY_SDK_CALL(objc_opt_isKindOfClass, r70, r71);
    if (!(r72 & 1)) goto label_0x3f2350;
    r73 = [(id)r70 countByEnumeratingWithState:&local_0x2b0 objects:&local_0x8d0 count:16];
    if (!r73) goto label_0x3f234c;

label_0x3f2228: ;

label_0x3f222c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3f2244;
    r74 = DY_SDK_CALL(objc_enumerationMutation, r70);

label_0x3f2244: ;
    r75 = hook_or_fn_0x3eb5f4(v8[0], @"playAddr");
    if (!r75) goto label_0x3f2278;
    goto label_0x3f2298;

label_0x3f2278: ;
    r76 = hook_or_fn_0x3eb5f4(r75, @"playURL");
    r77 = hook_or_fn_0x3ecdc8(r76, @"playURL");
    r78 = [(id)r77 countByEnumeratingWithState:&local_0x270 objects:&local_0x850 count:16];
    if (!r78) goto label_0x3f231c;

label_0x3f22d0: ;

label_0x3f22d4: ;
    if ((*v8) == (*v8)) goto label_0x3f22e4;
    r79 = DY_SDK_CALL(objc_enumerationMutation, r77);

label_0x3f22e4: ;
    r80 = [(id)r59 containsObject:v8[0]];
    if ((r80 & 1)) goto label_0x3f2300;
    r81 = [(id)r59 addObject:v8[0]];
    if ((0 + 1) < r78) goto label_0x3f22d4;
    r82 = [(id)r77 countByEnumeratingWithState:&local_0x270 objects:&local_0x850 count:16];
    if (r82) goto label_0x3f22d0;
    r83 = [(id)r59 count];
    if (r83 hi 11) goto label_0x3f234c;
    if ((0 + 1) < r73) goto label_0x3f222c;
    r84 = [(id)r70 countByEnumeratingWithState:&local_0x2b0 objects:&local_0x8d0 count:16];
    if (r84) goto label_0x3f2228;

label_0x3f2350: ;
    r85 = [NSMutableArray array];
    r86 = [NSMutableArray array];
    r87 = [NSMutableArray array];
    r88 = [(id)r59 countByEnumeratingWithState:&local_0x230 objects:&local_0x7d0 count:16];
    if (!r88) goto label_0x3f2484;

label_0x3f23c4: ;

label_0x3f23c8: ;
    if ((*v8) == (*v8)) goto label_0x3f23d8;
    r89 = DY_SDK_CALL(objc_enumerationMutation, r59);

label_0x3f23d8: ;
    r90 = [v8[0] containsString:@"/aweme/v1/play"];
    if ((r90 & 1)) goto label_0x3f23f8;
    r91 = [v8[0] containsString:@"aweme.snssdk.com"];
    if (!r91) goto label_0x3f241c;

label_0x3f23f8: ;
    r92 = [(id)r87 containsObject:v8[0]];
    if ((r92 & 1)) goto label_0x3f2410;
    r93 = [(id)r87 addObject:v8[0]];
    if ((0 + 1) < r88) goto label_0x3f23c8;
    goto label_0x3f2470;

label_0x3f241c: ;
    r94 = [v8[0] hasPrefix:@"https://"];
    if (!r94) goto label_0x3f2438;
    goto label_0x3f2450;

label_0x3f2438: ;
    r95 = [v8[0] hasPrefix:@"http://"];
    if (!r95) goto label_0x3f2410;

label_0x3f2450: ;
    r96 = [(id)r86 containsObject:v8[0]];
    if (!(r96 & 1)) goto label_0x3f240c;
    goto label_0x3f2410;

label_0x3f2470: ;
    r97 = [(id)r59 countByEnumeratingWithState:&local_0x230 objects:&local_0x7d0 count:16];
    if (r97) goto label_0x3f23c4;
    r98 = [NSArray arrayWithObjects:&local_0x738 count:3];
    r99 = [(id)r98 countByEnumeratingWithState:&local_0x1f0 objects:&local_0x750 count:16];
    if (!r99) goto label_0x3f25b0;

label_0x3f24dc: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3f24f0;
    r100 = DY_SDK_CALL(objc_enumerationMutation, r98);

label_0x3f24f0: ;
    r101 = [v8[0] countByEnumeratingWithState:&local_0x1b0 objects:&local_0x6b8 count:16];
    if (!r101) goto label_0x3f2578;

label_0x3f2520: ;

label_0x3f2524: ;
    if ((*v8) == (*v8)) goto label_0x3f2534;
    r102 = DY_SDK_CALL(objc_enumerationMutation, v8[0]);

label_0x3f2534: ;
    r103 = [(id)r47 containsObject:v8[0]];
    if ((r103 & 1)) goto label_0x3f2550;
    r104 = [(id)r47 addObject:v8[0]];
    r105 = [(id)r47 count];
    if (r105 hi 5) goto label_0x3f2578;
    if ((0 + 1) < r101) goto label_0x3f2524;
    r106 = [v8[0] countByEnumeratingWithState:&local_0x1b0 objects:&local_0x6b8 count:16];
    if (r106) goto label_0x3f2520;
    r107 = [(id)r47 count];
    if (r107 hi 5) goto label_0x3f25b0;
    if (((*v8) + 1) < v8) goto label_0x3f24e0;
    r108 = [(id)r98 countByEnumeratingWithState:&local_0x1f0 objects:&local_0x750 count:16];
    if (r108) goto label_0x3f24dc;
    if (d9 hi 0.0) goto label_0x3f25ec;
    r109 = hook_or_fn_0x3eb59c(r45, @"width", &local_0x1f0, &local_0x750);
    r110 = hook_or_fn_0x3eb59c(r45, @"height", &local_0x1f0, &local_0x750);
    goto label_0x3f2608;

label_0x3f2604: ;
    r111 = [(id)r46 count];
    if (r111) goto label_0x3f2640;
    r112 = [(id)r28 count];
    if (!r112) goto label_0x3f2640;
    r113 = [(id)r28 firstObject];
    r114 = [(id)r46 addObjectsFromArray:r113];
    r115 = [(id)r28 count];
    if (!r115) goto label_0x3f2668;
    r116 = hook_or_fn_0x3eb59c(arg0, @"awemeType", r113);
    if (r116 == 0x44) goto label_0x3f2678;
    r117 = [(id)r47 count];
    if (!r117) goto label_0x3f2678;
    r118 = [(id)r46 count];
    if (r118) goto label_0x3f2684;
    r119 = [(id)r28 count];
    if (!r119) goto label_0x3f2684;

label_0x3f2678: ;
    goto label_0x3f2698;
    r120 = [(id)r46 count];
    if (r120) goto label_0x3f2694;
    r121 = [(id)r47 count];
    if (!r121) goto label_0x3f36c0;

label_0x3f2694: ;

label_0x3f2698: ;
    r122 = hook_or_fn_0x310b80(arg0);
    r123 = [(id)r122 anyEnabled];
    if (!r123) goto label_0x3f26d4;
    r124 = hook_or_fn_0x311fd0(arg0, r122);
    if (!(r124 & 1)) goto label_0x3f26dc;
    goto label_0x3f35e0;
    r125 = [DIInsHomePostItem new];
    r126 = [(id)r125 setItemID:r6];
    r127 = [(id)r125 setRawAwemeModel:arg0];
    r128 = [(id)r125 setRawAuthorModel:r11];
    r129 = hook_or_fn_0x3eac5c(r11, @"userID", r11);
    r130 = [(id)r125 setAuthorUID:r129];
    r131 = hook_or_fn_0x3eac5c(r11, @"secUid", r129);
    r132 = [(id)r125 setAuthorSecUID:r131];
    r133 = [(id)r125 setAuthorName:@"抖音用户"];
    r134 = [(id)r16 copy];
    r135 = [(id)r125 setAuthorAvatarURLs:r134];
    r136 = hook_or_fn_0x3eb59c(r11, @"followStatus", r134);
    r137 = [(id)r125 setIsFollowed:(r136 > 0)];
    r138 = hook_or_fn_0x3eac5c(r11, @"customVerify", (r136 > 0));
    r139 = [(id)r138 length];
    if (!r139) goto label_0x3f27a4;
    goto label_0x3f27c8;

label_0x3f27a4: ;
    r140 = hook_or_fn_0x3eac5c(r11, @"enterpriseVerifyReason");
    r141 = [(id)r140 length];

label_0x3f27c8: ;
    r142 = [(id)r125 setIsVerified:v2];
    if (r139) goto label_0x3f27d8;
    r143 = hook_or_fn_0x3eb59c(r11, @"roomID");
    if (r143 > 0) goto label_0x3f2808;
    r144 = hook_or_fn_0x3eb59c(r11, @"userLiveStatus");
    if (r144 <= 0) goto label_0x3f364c;

label_0x3f2808: ;
    r145 = [(id)r125 setIsLiving:1];
    r146 = [(id)r125 setHasActiveStory:1];
    r147 = hook_or_fn_0x3eac5c(arg0, @"descriptionString", 1);
    r148 = [(id)r147 length];
    if (r148) goto label_0x3f2868;
    r149 = hook_or_fn_0x3eac5c(arg0, @"desc", 1);
    r150 = [(id)r125 setCaptionText:((r149 == 0) ? @"" : r149)];
    r151 = [(id)r125 captionText];
    r152 = [(id)r151 length];
    if (!r152) goto label_0x3f2d10;
    r153 = [NSMutableArray array];
    r154 = [NSMutableIndexSet indexSet];
    r155 = hook_or_fn_0x3eb5f4(arg0, @"textExtra", ((r149 == 0) ? @"" : r149));
    r156 = [NSArray class];
    r157 = DY_SDK_CALL(objc_opt_isKindOfClass, r155, r156, ((r149 == 0) ? @"" : r149));
    if (!(r157 & 1)) goto label_0x3f2bb4;
    r158 = [(id)r155 countByEnumeratingWithState:&local_0x4f0 objects:(v29 - 0xf0) count:16];
    if (!r158) goto label_0x3f2bb0;

label_0x3f293c: ;

label_0x3f2940: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3f2954;
    r159 = DY_SDK_CALL(objc_enumerationMutation, r155);

label_0x3f2954: ;
    r160 = hook_or_fn_0x3eb59c(v8[0], @"start");
    r161 = hook_or_fn_0x3eb59c(v8[0], @"end");
    if (((r160 >> 63) & 1)) goto label_0x3f2b6c;
    if ((*v8) <= @selector(iconOnlyMode)) goto label_0x3f2b6c;
    r162 = [(id)r151 length];
    if (r161 > r162) goto label_0x3f2b6c;
    r163 = [(id)r151 substringWithRange:r160];
    r164 = hook_or_fn_0x3eac5c(v8[0], @"userId", r160, (r161 - r160));
    r165 = [(id)r164 length];
    if (r165) goto label_0x3f29e0;
    r166 = hook_or_fn_0x3eac5c(v8[0], @"userID", r160, (r161 - r160));

label_0x3f29e0: ;
    r167 = hook_or_fn_0x3eac5c(v8[0], @"hashtagName");
    r168 = hook_or_fn_0x3eac5c(v8[0], @"hashtagId");
    r169 = [(id)r166 length];
    if (!r169) goto label_0x3f2a24;
    goto label_0x3f2a30;

label_0x3f2a24: ;
    r170 = [(id)r163 hasPrefix:@"@"];
    r171 = [(id)r167 length];
    if (r171) goto label_0x3f2a44;
    r172 = [(id)r168 length];
    if (!r172) goto label_0x3f2b80;

label_0x3f2a44: ;
    r173 = [DIInsHomeTextLink new];
    r174 = [(id)r173 setRange:r160];
    r175 = [(id)r173 setIsMention:r170];
    if (!(1 & 1)) goto label_0x3f2a8c;
    r176 = [(id)r167 length];
    if (!r176) goto label_0x3f2ac4;
    goto label_0x3f2b00;
    r177 = [NSCharacterSet characterSetWithCharactersInString:@"@"];
    r178 = [(id)r163 stringByTrimmingCharactersInSet:r177];
    goto label_0x3f2afc;
    r179 = [NSCharacterSet characterSetWithCharactersInString:@"#"];
    r180 = [(id)r163 stringByTrimmingCharactersInSet:r179];

label_0x3f2afc: ;
    r181 = [(id)r173 setText:v2];
    if ((1 & 1)) goto label_0x3f2b10;

label_0x3f2b10: ;
    if (!(1 & 1)) goto label_0x3f2b1c;

label_0x3f2b1c: ;
    r182 = [(id)r173 setTargetID:((r170 != 0) ? r166 : r168)];
    r183 = [(id)r153 addObject:r173];
    r184 = [(id)r154 addIndexesInRange:r160];

label_0x3f2b4c: ;

label_0x3f2b6c: ;
    if ((0 + 1) < r158) goto label_0x3f2940;
    goto label_0x3f2ba0;

label_0x3f2b80: ;
    r185 = [(id)r163 hasPrefix:@"#"];
    if ((v8 & 1)) goto label_0x3f2a48;
    goto label_0x3f2b4c;

label_0x3f2ba0: ;
    r186 = [(id)r155 countByEnumeratingWithState:&local_0x4f0 objects:(v29 - 0xf0) count:16];
    if (r186) goto label_0x3f293c;

label_0x3f2bb4: ;
    if (g_data_0x88fb20 != -1) goto label_0x3f3744;

label_0x3f2bc4: ;
    r187 = [(id)r151 length];
    r188 = [(id)g_data_0x88fb18 matchesInString:r151 options:0 range:0];
    r189 = [(id)r188 countByEnumeratingWithState:&local_0x4b0 objects:&local_0xcd0 count:16];
    if (!r189) goto label_0x3f2cec;

label_0x3f2c20: ;

label_0x3f2c24: ;
    if ((*v8) == g_data_0x88f000) goto label_0x3f2c34;
    r190 = DY_SDK_CALL(objc_enumerationMutation, r188);

label_0x3f2c34: ;
    r191 = [v8[0] range];
    r192 = [(id)r154 intersectsIndexesInRange:r191];
    if ((r192 & 1)) goto label_0x3f2cd0;
    r193 = [v8[0] range];
    r194 = [(id)r151 substringWithRange:r193];
    r195 = [DIInsHomeTextLink new];
    r196 = [v8[0] range];
    r197 = [(id)r195 setRange:r196];
    r198 = [(id)r194 hasPrefix:@"@"];
    r199 = [(id)r195 setIsMention:r198];
    r200 = [(id)r194 substringFromIndex:1];
    r201 = [(id)r195 setText:r200];
    r202 = [(id)r195 setTargetID:@""];
    r203 = [(id)r153 addObject:r195];
    if ((0 + 1) < r189) goto label_0x3f2c24;
    r204 = [(id)r188 countByEnumeratingWithState:&local_0x4b0 objects:&local_0xcd0 count:16];
    if (r204) goto label_0x3f2c20;
    r205 = [(id)r153 copy];
    goto label_0x3f2d14;

label_0x3f2d14: ;
    r206 = [(id)r125 setTextLinks:NSArray0__struct];
    r207 = hook_or_fn_0x3eb5f4(arg0, @"music", NSArray0__struct);
    r208 = hook_or_fn_0x3eac5c(r207, @"title", NSArray0__struct);
    r209 = hook_or_fn_0x3eac5c(r207, @"authorName", NSArray0__struct);
    r210 = [(id)r208 length];
    if (!r210) goto label_0x3f2db4;
    r211 = [(id)r208 hasPrefix:@"@"];
    if ((r211 & 1)) goto label_0x3f2db4;
    r212 = [(id)r208 containsString:@"原声"];
    if (!(r212 & 1)) goto label_0x3f3630;

label_0x3f2db4: ;
    r213 = [NSString stringWithFormat:@"%@ · 原创音频"];
    r214 = [(id)r125 setMusicText:r213];
    r215 = [NSMutableArray array];
    if (!r207) goto label_0x3f3050;
    r216 = hook_or_fn_0x3eb5f4(r207, @"playURL", r213);
    r217 = hook_or_fn_0x3ecdc8(r216, @"playURL", r213);
    r218 = [(id)r217 countByEnumeratingWithState:&local_0x170 objects:&local_0x638 count:16];
    if (!r218) goto label_0x3f2e88;

label_0x3f2e44: ;

label_0x3f2e48: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3f2e58;
    r219 = DY_SDK_CALL(objc_enumerationMutation, r217);

label_0x3f2e58: ;
    r220 = [(id)r215 containsObject:v8[0]];
    if ((r220 & 1)) goto label_0x3f2e6c;
    r221 = [(id)r215 addObject:v8[0]];
    if ((0 + 1) < r218) goto label_0x3f2e48;
    r222 = [(id)r217 countByEnumeratingWithState:&local_0x170 objects:&local_0x638 count:16];
    if (r222) goto label_0x3f2e44;
    r223 = hook_or_fn_0x3eb5f4(r207, @"bitRate", &local_0x170, &local_0x638);
    r224 = [NSArray class];
    r225 = DY_SDK_CALL(objc_opt_isKindOfClass, r223, r224, &local_0x170, &local_0x638);
    if (!(r225 & 1)) goto label_0x3f2fe4;
    r226 = [(id)r223 countByEnumeratingWithState:&local_0x130 objects:&local_0x5b8 count:16];
    if (!r226) goto label_0x3f2fd8;

label_0x3f2ee4: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3f2efc;
    r227 = DY_SDK_CALL(objc_enumerationMutation, r223);

label_0x3f2efc: ;
    r228 = hook_or_fn_0x3eb5f4(v8[0], @"playAddr");
    if (r228) goto label_0x3f2f44;
    r229 = hook_or_fn_0x3eb5f4(v8[0], @"playURL");

label_0x3f2f44: ;
    r230 = hook_or_fn_0x3ecdc8();
    if (r228) goto label_0x3f2f5c;
    r231 = [(id)r230 countByEnumeratingWithState:&local_0xf0 objects:&local_0x538 count:16];
    if (!r231) goto label_0x3f2fb8;

label_0x3f2f78: ;
    if ((*v8) == (*v8)) goto label_0x3f2f88;
    r232 = DY_SDK_CALL(objc_enumerationMutation, r230);

label_0x3f2f88: ;
    r233 = [(id)r215 containsObject:v8[0]];
    if ((r233 & 1)) goto label_0x3f2f9c;
    r234 = [(id)r215 addObject:v8[0]];
    if ((0 + 1) < r231) goto label_0x3f2f7c;
    r235 = [(id)r230 countByEnumeratingWithState:&local_0xf0 objects:&local_0x538 count:16];
    if (r235) goto label_0x3f2f78;
    if ((0 + 1) < r226) goto label_0x3f2ee8;
    r236 = [(id)r223 countByEnumeratingWithState:&local_0x130 objects:&local_0x5b8 count:16];
    if (r236) goto label_0x3f2ee4;

label_0x3f2fe4: ;
    r237 = hook_or_fn_0x3eb5f4(r207, @"remoteURL");
    r238 = [NSURL class];
    r239 = DY_SDK_CALL(objc_opt_isKindOfClass, r237, r238);
    if (!(r239 & 1)) goto label_0x3f3048;
    r240 = [(id)r237 absoluteString];
    r241 = [(id)r240 hasPrefix:@"http"];
    if (!r241) goto label_0x3f3044;
    r242 = [(id)r215 containsObject:r240];
    if ((r242 & 1)) goto label_0x3f3044;
    r243 = [(id)r215 addObject:r240];
    r244 = [(id)r215 copy];
    r245 = [(id)r125 setMusicPlayURLs:r244];
    r246 = hook_or_fn_0x3eb5f4(arg0, @"imageAlbumMusicInfoModel", r244);
    if (!r246) goto label_0x3f3094;
    r247 = hook_or_fn_0x3eb59c(r246, @"beginTime", r244);
    goto label_0x3f3098;

label_0x3f3094: ;
    r248 = [(id)r125 setMusicBeginTimeMs:0];
    r249 = hook_or_fn_0x3eb59c(arg0, @"createTime", 0);
    r250 = [(id)r125 setCreateTime:r249];
    r251 = hook_or_fn_0x3eb5f4(arg0, @"ipAttribution", r249);
    if (!r251) goto label_0x3f30e4;
    goto label_0x3f3104;

label_0x3f30e4: ;
    r252 = hook_or_fn_0x3eb5f4(r251, @"ipLocation");
    r253 = [NSString class];
    r254 = DY_SDK_CALL(objc_opt_isKindOfClass, r252, r253);
    if (!(r254 & 1)) goto label_0x3f3124;
    r255 = [(id)r252 length];
    if (!r255) goto label_0x3f3124;
    goto label_0x3f3178;

label_0x3f3124: ;
    r256 = hook_or_fn_0x3eb5f4(r11, @"ipLocation");
    if (r256) goto label_0x3f3164;
    r257 = hook_or_fn_0x3eb5f4(r11, @"ipAttribution");
    if (r256) goto label_0x3f3174;
    r258 = [NSString class];
    r259 = DY_SDK_CALL(objc_opt_isKindOfClass, r257, r258);
    r260 = [(id)r125 setIpLocation:(((0 + 1) != r226) ? r257 : @"")];
    r261 = hook_or_fn_0x3eb5f4(arg0, @"cityCode", (((0 + 1) != r226) ? r257 : @""));
    if (!r261) goto label_0x3f31cc;
    goto label_0x3f31ec;

label_0x3f31cc: ;
    r262 = hook_or_fn_0x3eb5f4(arg0, @"city");
    r263 = [NSString class];
    r264 = DY_SDK_CALL(objc_opt_isKindOfClass, r262, r263);
    if (!(r264 & 1)) goto label_0x3f3208;
    goto label_0x3f3240;

label_0x3f3208: ;
    r265 = DY_SDK_CALL(objc_opt_respondsToSelector, r262, @selector(stringValue));
    if (!(r265 & 1)) goto label_0x3f3234;
    r266 = [(id)r262 stringValue];
    goto label_0x3f3240;

label_0x3f3234: ;

label_0x3f3240: ;
    r267 = [(id)r125 setCityCode:@""];
    if (!0) goto label_0x3f3254;

label_0x3f3254: ;
    r268 = hook_or_fn_0x3eb5f4(arg0, @"region");
    r269 = [NSString class];
    r270 = DY_SDK_CALL(objc_opt_isKindOfClass, r268, r269);
    r271 = [(id)r125 setRegion:(((0 + 1) != r226) ? r268 : @"")];
    r272 = [(id)r125 createTime];
    r273 = hook_or_fn_0x3f0fc0(r272, r269, (((0 + 1) != r226) ? r268 : @""));
    r274 = [(id)r125 setFormattedTime:r273];
    r275 = [(id)r125 setIsAlbum:0];
    if (!0) goto label_0x3f32dc;
    r276 = [(id)r28 copy];
    goto label_0x3f32e0;

label_0x3f32e0: ;
    r277 = [(id)r125 setAlbumImageURLGroups:NSArray0__struct];
    if (!0) goto label_0x3f32fc;
    r278 = [(id)r46 copy];
    r279 = [(id)r125 setCoverURLs:r278];
    r280 = [(id)r47 copy];
    r281 = [(id)r125 setVideoPlayURLs:r280];
    r282 = [(id)r125 setMediaAspectRatio:r280];
    r283 = hook_or_fn_0x3eb5f4(arg0, @"statistics", r280);
    r284 = hook_or_fn_0x3eb59c(r283, @"diggCount", r280);
    r285 = [(id)r125 setDiggCount:r284];
    r286 = hook_or_fn_0x3eb59c(r283, @"commentCount", r284);
    r287 = [(id)r125 setCommentCount:r286];
    r288 = hook_or_fn_0x3eb59c(r283, @"shareCount", r286);
    r289 = [(id)r125 setShareCount:r288];
    r290 = hook_or_fn_0x3eb59c(r283, @"repostCount", r288);
    if (r290 > 0) goto label_0x3f33d0;
    r291 = [(id)r125 diggCount];
    r292 = [(id)r125 shareCount];
    r293 = hook_or_fn_0x3f1130(r6, r291, r292);

label_0x3f33d0: ;
    r294 = [(id)r125 setRepostCount:v2];
    r295 = hook_or_fn_0x3eb5f4(arg0, @"userDigged");
    r296 = [(id)r295 boolValue];
    r297 = [(id)r125 setIsLiked:r296];
    r298 = [(id)r125 setLikedPresetIdx:-1];
    r299 = hook_or_fn_0x3eb5f4(arg0, @"userFavorited", -1);
    r300 = [(id)r299 boolValue];
    r301 = [(id)r125 setIsCollected:r300];
    r302 = [(id)r149 length];
    if (r302 ls 24) goto label_0x3f3460;
    r303 = [(id)r149 substringToIndex:24];
    goto label_0x3f3464;

label_0x3f3464: ;
    r304 = [(id)r125 authorUID];
    r305 = [NSString stringWithFormat:@"%@|%@"];
    r306 = [(id)r125 setContentFingerprint:r305];
    r307 = hook_or_fn_0x3eb5f4(arg0, @"riskInfos", r305);
    if (!r307) goto label_0x3f34e0;
    goto label_0x3f3500;

label_0x3f34e0: ;
    r308 = hook_or_fn_0x3eb5f4(arg0, @"riskInfo");

label_0x3f3500: ;
    r309 = hook_or_fn_0x3eac5c(r308, @"content");
    r310 = [(id)r309 length];
    if (r310) goto label_0x3f3584;
    r311 = hook_or_fn_0x3eb5f4(arg0, @"aigcInfo");
    r312 = hook_or_fn_0x3eb5f4(r311, @"aigcLabelType");
    r313 = [(id)r312 longLongValue];
    if (r313 < 1) goto label_0x3f3578;

label_0x3f3578: ;

label_0x3f3584: ;
    r314 = [(id)r125 setRiskNoticeText:((@"作品含 AI 生成内容" == 0) ? @"" : @"作品含 AI 生成内容")];
    if ((*stack_chk_guard) != @"") goto label_0x3f375c;
    return r125;
    r315 = [(id)r125 length];
    if (!r315) goto label_0x3f3644;
    r316 = [(id)r47 containsString:r125];
    if (!(r316 & 1)) goto label_0x3f36c8;

label_0x3f3644: ;
    goto label_0x3f36ec;

label_0x3f364c: ;
    r317 = hook_or_fn_0x3eb5f4(arg0, @"isLiving");
    r318 = [(id)r317 boolValue];
    r319 = [(id)r125 setIsLiving:r318];
    if ((r318 & 1)) goto label_0x3f36b4;
    r320 = hook_or_fn_0x3eb59c(arg0, @"storyCount", r318);
    if (r320 > 0) goto label_0x3f36b4;
    r321 = hook_or_fn_0x3eb5f4(arg0, @"hasUnreadStory", r318);
    r322 = [(id)r321 boolValue];
    if (!(r322 & 1)) goto label_0x3f36fc;

label_0x3f36b4: ;

label_0x3f36b8: ;
    goto label_0x3f2818;

label_0x3f36c0: ;
    goto label_0x3f35e0;

label_0x3f36c8: ;
    r323 = [r6[0xb88] stringWithFormat:@"%@ · %@"];
    r324 = [(id)r125 setMusicText:r323];
    if ((1 & 1)) goto label_0x3f2ddc;
    goto label_0x3f2de0;

label_0x3f36fc: ;
    r325 = hook_or_fn_0x3eb5f4(arg0, @"storyModel");
    if (!r325) goto label_0x3f3738;
    r326 = hook_or_fn_0x3eb59c(r325, @"storyCount");
    goto label_0x3f373c;

label_0x3f3738: ;
    goto label_0x3f36b8;

label_0x3f3744: ;
    r327 = DY_SDK_CALL(dispatch_once, 0x88fb20, __global_block_0x3f3760);
    goto label_0x3f2bc4;

label_0x3f375c: ;

label_0x3f1ba8: ;
label_0x3f1c10: ;
label_0x3f1c68: ;
label_0x3f1c88: ;
label_0x3f1c98: ;
label_0x3f1d84: ;
label_0x3f1da0: ;
label_0x3f1dcc: ;
label_0x3f1e30: ;
label_0x3f1ef4: ;
label_0x3f1f24: ;
label_0x3f1f44: ;
label_0x3f2060: ;
label_0x3f207c: ;
label_0x3f20b0: ;
label_0x3f20f4: ;
label_0x3f218c: ;
label_0x3f21a8: ;
label_0x3f2298: ;
label_0x3f2300: ;
label_0x3f231c: ;
label_0x3f234c: ;
label_0x3f240c: ;
label_0x3f2410: ;
label_0x3f2484: ;
label_0x3f24e0: ;
label_0x3f2550: ;
label_0x3f2578: ;
label_0x3f25b0: ;
label_0x3f25ec: ;
label_0x3f2608: ;
label_0x3f2640: ;
label_0x3f2668: ;
label_0x3f2684: ;
label_0x3f26d4: ;
label_0x3f26dc: ;
label_0x3f27d8: ;
label_0x3f2818: ;
label_0x3f2868: ;
label_0x3f2a30: ;
label_0x3f2a48: ;
label_0x3f2a8c: ;
label_0x3f2ac4: ;
label_0x3f2b00: ;
label_0x3f2bb0: ;
label_0x3f2cd0: ;
label_0x3f2cec: ;
label_0x3f2d10: ;
label_0x3f2ddc: ;
label_0x3f2de0: ;
label_0x3f2e6c: ;
label_0x3f2e88: ;
label_0x3f2ee8: ;
label_0x3f2f5c: ;
label_0x3f2f7c: ;
label_0x3f2f9c: ;
label_0x3f2fb8: ;
label_0x3f2fd8: ;
label_0x3f3044: ;
label_0x3f3048: ;
label_0x3f3050: ;
label_0x3f3098: ;
label_0x3f3104: ;
label_0x3f3164: ;
label_0x3f3174: ;
label_0x3f3178: ;
label_0x3f31ec: ;
label_0x3f32dc: ;
label_0x3f32fc: ;
label_0x3f3460: ;
label_0x3f35e0: ;
label_0x3f360c: ;
label_0x3f3610: ;
label_0x3f3614: ;
label_0x3f3630: ;
label_0x3f36ec: ;
label_0x3f373c: ;
    return (DYVal)DYVal();
}

// [0x3f3760..0x3f37a0] // GlobalBlock struct @ 0x74b5f8 | Refs: NSRegularExpression
DYVal __global_block_invoke_0x3f3760(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [NSRegularExpression regularExpressionWithPattern:@"([#@][^\\s#@]+)" options:0 error:0];
    g_data_0x88fb18 = r1;
    return g_data_0x88fb18;
}

#pragma mark - @implementation DIInsHomeFeedStore

@implementation DIInsHomeFeedStore

// [0x3e7054..0x3e705c]
- (BOOL)isLoadingMore {
    return self->_isLoadingMore;
}

// [0x3e705c..0x3e71d8] // Keys: DYInsHomeSeenHistoryIDs
- (id)init {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    r1 = [super init];
    if (!r1) goto label_0x3e71cc;
    r2 = [NSMutableArray array];
    *(r1 + 0x68) = r2;
    r3 = [NSMutableArray array];
    *(r1 + 0x70) = r3;
    r4 = [NSMutableArray array];
    *(r1 + 0x78) = r4;
    r5 = [NSMutableArray array];
    *(r1 + 0x80) = r5;
    r6 = [NSMutableSet set];
    *(r1 + 0x8) = r6;
    r7 = [NSMutableSet set];
    *(r1 + 0x10) = r7;
    r8 = NSUserDefaults.standardUserDefaults;
    r9 = [(id)r8 arrayForKey:@"DYInsHomeSeenHistoryIDs"];
    r10 = [NSArray class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, @"DYInsHomeSeenHistoryIDs");
    if (!(r11 & 1)) goto label_0x3e7168;
    r12 = [(id)r9 mutableCopy];
    goto label_0x3e7178;

label_0x3e7168: ;
    r13 = [NSMutableArray array];
    *(r1 + 0x18) = r13;
    r14 = [NSMutableSet setWithArray:r1[0x18]];
    *(r1 + 0x20) = r14;
    r15 = [NSMutableSet set];
    *(r1 + 0x28) = r15;
    r16 = [NSMutableArray array];
    *(r1 + 0x30) = r16;
    *(r1 + 0x88) = 0;

label_0x3e71cc: ;
    return r1;

label_0x3e7178: ;
    return (id)DYVal();
}

// [0x3e71d8..0x3e7210]
- (id)snapshotKnownItemIDs {
    DYVal r1, r2;
    r1 = [NSMutableSet setWithSet:self[0x8]];
    r2 = [(id)r1 unionSet:self[0x20]];
    return r1;
}

// [0x3e7210..0x3e7290]
- (void)recordHistoryID:(id)recordHistoryID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = recordHistoryID.length;
    if (!r1) goto label_0x3e7284;
    r2 = [self[0x20] containsObject:recordHistoryID];
    if ((r2 & 1)) goto label_0x3e7284;
    r3 = [self[0x20] addObject:recordHistoryID];
    r4 = [self[0x18] addObject:recordHistoryID];
    r5 = [self[0x18] count];
    if (r5 < 0x3e9) goto label_0x3e7284;
    r6 = [self[0x18] firstObject];
    r7 = [self[0x18] removeObjectAtIndex:0];
    if (!r6) goto label_0x3e7280;
    r8 = [self[0x20] removeObject:r6];

label_0x3e7284: ;
    return;

label_0x3e7280: ;
    return;
}

// [0x3e7290..0x3e72f0] // Keys: DYInsHomeSeenHistoryIDs
- (void)persistHistoryIfNeeded {
    DYVal r1, r2, r3, r4;
    r1 = [self[0x18] count];
    if (!r1) goto label_0x3e72e8;
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [self[0x18] copy];
    r4 = [(id)r2 setObject:r3 forKey:@"DYInsHomeSeenHistoryIDs"];
    return;

label_0x3e72e8: ;
    return;
}

// [0x3e72f0..0x3e778c]
- (NSUInteger)ingestParsedItems:(id)ingestParsedItems replace:(BOOL)replace {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60;
    DYVal local_0x30, local_0x70, local_0xb0;
    DYVal stack_chk_guard, v29, v8;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, ingestParsedItems, r1, ingestParsedItems, replace);
    if (!(r2 & 1)) goto label_0x3e76f0;
    r3 = ingestParsedItems.count;
    if (!r3) goto label_0x3e76f0;
    r4 = [NSMutableArray array];
    r5 = [NSMutableSet set];
    r6 = [NSMutableSet set];

label_0x3e736c: ;
    if (0 == 2) goto label_0x3e75b0;
    r7 = [ingestParsedItems countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (!r7) goto label_0x3e7590;

label_0x3e7390: ;
    if ((*v8) == (*v8)) goto label_0x3e73a0;
    r8 = DY_SDK_CALL(objc_enumerationMutation, ingestParsedItems);

label_0x3e73a0: ;
    if (!v8[0]) goto label_0x3e7568;
    r9 = [v8[0] itemID];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x3e74d8;
    r11 = [v8[0] itemID];
    r12 = [(id)r5 containsObject:r11];
    if ((r12 & 1)) goto label_0x3e7568;
    if ((replace & 1)) goto label_0x3e7418;
    r13 = [v8[0] itemID];
    r14 = [self[0x8] containsObject:r13];
    if ((r14 & 1)) goto label_0x3e7568;

label_0x3e7418: ;
    if (0) goto label_0x3e7444;
    r15 = [v8[0] itemID];
    r16 = [self[0x20] containsObject:r15];
    if ((r16 & 1)) goto label_0x3e7568;

label_0x3e7444: ;
    r17 = [v8[0] captionText];
    r18 = [(id)r17 length];
    if (r18 ls 9) goto label_0x3e74e0;
    r19 = [v8[0] contentFingerprint];
    r20 = [(id)r19 length];
    if (!r20) goto label_0x3e74e4;
    r21 = [v8[0] contentFingerprint];
    r22 = [(id)r6 containsObject:r21];
    if ((replace & 1)) goto label_0x3e7574;
    if ((r22 & 1)) goto label_0x3e7574;
    r23 = [v8[0] contentFingerprint];
    r24 = [self[0x10] containsObject:r23];
    if (!(r24 & 1)) goto label_0x3e74e4;
    goto label_0x3e7568;
    goto label_0x3e7568;

label_0x3e74e4: ;
    r25 = [v8[0] itemID];
    r26 = [(id)r5 addObject:r25];
    r27 = [v8[0] captionText];
    r28 = [(id)r27 length];
    if (r28 < 10) goto label_0x3e7550;
    r29 = [v8[0] contentFingerprint];
    r30 = [(id)r29 length];
    if (!r30) goto label_0x3e7554;
    r31 = [v8[0] contentFingerprint];
    r32 = [(id)r6 addObject:r31];

label_0x3e7554: ;
    r33 = [(id)r4 addObject:v8[0]];
    r34 = [(id)r4 count];
    if (r34 hi 39) goto label_0x3e7590;
    if ((0 + 1) < r7) goto label_0x3e7394;
    goto label_0x3e7580;
    if (!(r30 & 1)) goto label_0x3e74e4;
    goto label_0x3e7568;

label_0x3e7580: ;
    r35 = [ingestParsedItems countByEnumeratingWithState:&local_0x70 objects:(v29 - 0xe0) count:16];
    if (r35) goto label_0x3e7390;
    r36 = [(id)r4 count];
    if (r36) goto label_0x3e75b0;
    r37 = [self[0x68] count];
    if (!r37) goto label_0x3e736c;
    r38 = [(id)r4 count];
    if (!r38) goto label_0x3e7700;
    if (!replace) goto label_0x3e75dc;
    r39 = [self[0x68] removeAllObjects];
    r40 = [self[0x8] removeAllObjects];
    r41 = [self[0x10] removeAllObjects];
    r42 = [(id)r4 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (!r42) goto label_0x3e7708;

label_0x3e7600: ;

label_0x3e7604: ;
    if ((*v8) == (*replace)) goto label_0x3e7614;
    r43 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x3e7614: ;
    r44 = [v8[0] itemID];
    r45 = [self[0x8] addObject:r44];
    r46 = [v8[0] captionText];
    r47 = [(id)r46 length];
    if (r47 < 10) goto label_0x3e7694;
    r48 = [v8[0] contentFingerprint];
    r49 = [(id)r48 length];
    if (!r49) goto label_0x3e7698;
    r50 = [v8[0] contentFingerprint];
    r51 = [self[0x10] addObject:r50];

label_0x3e7698: ;
    r52 = [v8[0] itemID];
    r53 = [self recordHistoryID:r52];
    r54 = [self[0x68] addObject:v8[0]];
    r55 = [self[0x68] count];
    if (r55 hi 0x3e7) goto label_0x3e76f8;
    if ((0 + 1) < r42) goto label_0x3e7604;
    r56 = [(id)r4 countByEnumeratingWithState:&local_0x30 objects:&local_0xb0 count:16];
    if (r56) goto label_0x3e7600;
    goto label_0x3e770c;

label_0x3e76f0: ;
    goto label_0x3e776c;

label_0x3e76f8: ;
    goto label_0x3e770c;

label_0x3e7700: ;
    goto label_0x3e7760;

label_0x3e7708: ;
    r57 = [self persistHistoryIfNeeded];
    if ((replace & 1)) goto label_0x3e7724;
    if (!0) goto label_0x3e7760;

label_0x3e7724: ;
    r58 = [self onPostsUpdated];
    if (!r58) goto label_0x3e7760;
    r59 = [self onPostsUpdated];
    r60 = (r59[0x10])(r59, replace, 0);
    if ((*stack_chk_guard) != r59[0x10]) goto label_0x3e7788;
    return 0;

label_0x3e7788: ;

label_0x3e7394: ;
label_0x3e74d8: ;
label_0x3e74e0: ;
label_0x3e7550: ;
label_0x3e7568: ;
label_0x3e7574: ;
label_0x3e7590: ;
label_0x3e75b0: ;
label_0x3e75dc: ;
label_0x3e7694: ;
label_0x3e770c: ;
label_0x3e7760: ;
label_0x3e776c: ;
    return (NSUInteger)DYVal();
}

// [0x3e778c..0x3e7914]
- (NSUInteger)ingestModels:(id)ingestModels replace:(BOOL)replace {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, ingestModels, r1, ingestModels, replace);
    if (!(r2 & 1)) goto label_0x3e78f4;
    r3 = ingestModels.count;
    if (!r3) goto label_0x3e78f4;
    r4 = ingestModels.count;
    r5 = [NSMutableArray arrayWithCapacity:r4];
    r6 = [ingestModels countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r6) goto label_0x3e78d8;

label_0x3e7800: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3e7810;
    r7 = DY_SDK_CALL(objc_enumerationMutation, ingestModels);

label_0x3e7810: ;
    if (!v8[0]) goto label_0x3e7848;
    r8 = [v8[0] class];
    r9 = DY_SDK_CALL(NSStringFromClass, r8);
    r10 = [(id)r9 containsString:@"Aweme"];
    if (!(r10 & 1)) goto label_0x3e7850;
    goto label_0x3e78a0;

label_0x3e7848: ;
    goto label_0x3e78a0;

label_0x3e7850: ;
    r11 = hook_or_fn_0x3eb5f4(v8[0], @"awemeModel");
    if (r11) goto label_0x3e788c;
    r12 = hook_or_fn_0x3eb5f4(v8[0], @"model");
    if (r11) goto label_0x3e789c;

label_0x3e78a0: ;
    r13 = hook_or_fn_0x3f1b28(((r12 == 0) ? v8[0] : r12));
    if (!r13) goto label_0x3e78bc;
    r14 = [(id)r5 addObject:r13];
    if ((0 + 1) < r6) goto label_0x3e7804;
    r15 = [ingestModels countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r15) goto label_0x3e7800;
    r16 = [self ingestParsedItems:r5 replace:replace];
    goto label_0x3e78f8;

label_0x3e78f4: ;
    if ((*stack_chk_guard) != v8) goto label_0x3e7910;
    return 0;

label_0x3e7910: ;

label_0x3e7804: ;
label_0x3e788c: ;
label_0x3e789c: ;
label_0x3e78bc: ;
label_0x3e78d8: ;
label_0x3e78f8: ;
    return (NSUInteger)DYVal();
}

// [0x3e7914..0x3e7a2c]
- (id)createDataControllerForSource:(NSInteger)createDataControllerForSource {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    if ((createDataControllerForSource - 1) hi 2) goto label_0x3e7948;
    goto label_0x3e7950;

label_0x3e7948: ;
    r1 = [@[@"AWEFeedDoubleColumnListDataController", @"AWEHotListDataController"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r1) goto label_0x3e7a0c;

label_0x3e7974: ;
    if ((*v8) == (*v8)) goto label_0x3e7984;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"AWEFeedDoubleColumnListDataController", @"AWEHotListDataController"]);
    if (!DY_SDK_CALL(NSClassFromString, (*v8)[0])) goto label_0x3e79e0;
    r3 = DY_SDK_CALL(NSSelectorFromString, @"initWithType:");
    r4 = [(*v8)[0] isEqualToString:@"AWEHotListDataController"];
    if (!r4) goto label_0x3e79d4;
    r5 = [DY_SDK_CALL(NSClassFromString, (*v8)[0]) instancesRespondToSelector:r3];
    if (!r5) goto label_0x3e79d4;
    r6 = objc_msgSend([DY_SDK_CALL(NSClassFromString, (*v8)[0]) alloc], r3, 0);
    if (r6) goto label_0x3e7a10;
    goto label_0x3e79e0;
    r7 = [[(id)r6 alloc] init];
    if (r7) goto label_0x3e7a10;
    if ((0 + 1) < r1) goto label_0x3e7978;
    goto label_0x3e7a00;
    if (r3 != 1) goto label_0x3e7a28;
    r8 = DY_SDK_CALL(objc_begin_catch, r7, r3, 0);
    r9 = DY_SDK_CALL(objc_end_catch, r8, r3, 0);
    goto label_0x3e79e0;
    r10 = [@[@"AWEFeedDoubleColumnListDataController", @"AWEHotListDataController"] countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r10) goto label_0x3e7974;

label_0x3e7a0c: ;
    if ((*stack_chk_guard) != v8) goto label_0x3e7a24;
    return 0;

label_0x3e7a24: ;

label_0x3e7a28: ;
    r11 = __Unwind_Resume();

label_0x3e7950: ;
label_0x3e7978: ;
label_0x3e7984: ;
label_0x3e79d4: ;
label_0x3e79e0: ;
label_0x3e7a00: ;
label_0x3e7a10: ;
    return (id)DYVal();
}

// [0x3e7a2c..0x3e7e90]
- (void)fetchSource:(NSInteger)fetchSource isRefresh:(BOOL)isRefresh allowFallback:(BOOL)allowFallback completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x28, local_0x80, local_0xd8;
    DYVal v0, v29;
    r1 = [self activeDataController];
    if (!r1) goto label_0x3e7aa4;
    r2 = [self activeSource];
    if (r2 != fetchSource) goto label_0x3e7aa4;
    if ((isRefresh & 1)) goto label_0x3e7a90;
    r3 = [self[0x68] count];
    if (!r3) goto label_0x3e7aa4;

label_0x3e7a90: ;
    r4 = [self activeDataController];
    goto label_0x3e7ab4;
    r5 = [self createDataControllerForSource:fetchSource];
    if (!r5) goto label_0x3e7b64;
    r6 = [self setActiveDataController:r5];
    r7 = [self setActiveSource:fetchSource];
    r8 = [(id)r5 class];
    r9 = DY_SDK_CALL(NSStringFromClass, r8, fetchSource);
    r10 = [(id)r9 containsString:@"HotListDataController"];
    r11 = DY_SDK_CALL(NSSelectorFromString, ((r2 != fetchSource) ? @"refreshWithCompletion:" : @"initFetchWithCompletion:"), @"HotListDataController");
    r12 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r11, @"HotListDataController");
    if ((r12 & 1)) goto label_0x3e7b24;
    r13 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithCompletion:", r11, @"HotListDataController");

label_0x3e7b24: ;
    r14 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r13);
    if ((r14 & 1)) goto label_0x3e7b38;
    r15 = DY_SDK_CALL(NSSelectorFromString, @"initFetchWithCompletion:", r13);

label_0x3e7b38: ;
    r16 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r15);
    if (!(r16 & 1)) goto label_0x3e7b84;
    if ((fetchSource - 1) hi 2) goto label_0x3e7c2c;
    goto label_0x3e7c34;

label_0x3e7b64: ;
    *(self + 0x38) = 0;
    if ((fetchSource - 1) hi 2) goto label_0x3e7b8c;
    goto label_0x3e7b94;

label_0x3e7b84: ;
    *(self + 0x38) = 0;
    goto label_0x3e7c20;

label_0x3e7b8c: ;

label_0x3e7b94: ;
    r17 = [(id)v0 stringWithFormat:@"no_dc src=%@"];
    r18 = hook_or_fn_0x3748f8(@"feed_fetch", r17, @"no_dc src=%@");
    if (fetchSource hi 1) goto label_0x3e7c20;
    if (!allowFallback) goto label_0x3e7c20;
    *(v29 - 0xc0) = /* weak */ self;
    r19 = hook_or_fn_0x3ef230((v29 - 0xa0), (v29 - 0xc0), @"no_dc src=%@");
    goto label_0x3e7df4;

label_0x3e7c20: ;
    if (!completion) goto label_0x3e7df4;
    (completion[0x10])(completion);
    return;
    goto label_0x3e7df4;

label_0x3e7c2c: ;
    r20 = [(id)r5 class];
    r21 = DY_SDK_CALL(NSStringFromClass, r20);
    r22 = [(id)r17 stringWithFormat:@"start src=%@ cls=%@ refresh=%d"];
    r23 = hook_or_fn_0x3748f8(@"feed_fetch", r22, @"start src=%@ cls=%@ refresh=%d");
    *(v29 - 0xc8) = /* weak */ self;
    r24 = objc_msgSend(r5, r15, &local_0x80);
    r25 = DY_SDK_CALL(dispatch_time, 0, 0xd09dc300, &local_0x80);
    r26 = DY_SDK_CALL(dispatch_after, r25, dispatch_main_q, &local_0x28);
    r27 = __Block_object_dispose((v29 - 0xc0), 8, &local_0x28);
    return;
    r28 = __Unwind_Resume(completion, 8, &local_0x28);
    if (8 != 1) goto label_0x3e7e70;
    r29 = DY_SDK_CALL(objc_begin_catch, r28, 8, &local_0x28);
    *(&local_0xd8 + 0x18) = 1;
    *(r25 + 0x38) = 0;
    if (fetchSource hi 1) goto label_0x3e7e50;
    if (!allowFallback) goto label_0x3e7e50;
    r30 = (&local_0xd8[0x10])(&local_0xd8, isRefresh, &local_0x28);
    goto label_0x3e7e5c;

label_0x3e7e50: ;
    if (!completion) goto label_0x3e7e5c;
    (completion[0x10])(completion);
    return;
    r31 = DY_SDK_CALL(objc_end_catch, r29);
    goto label_0x3e7dc0;
    r32 = DY_SDK_CALL(objc_end_catch, r31);

label_0x3e7e70: ;
    r33 = __Block_object_dispose((v29 - 0xc0), 8);
    goto label_0x3e7e10;

label_0x3e7aa4: ;
label_0x3e7ab4: ;
label_0x3e7c34: ;
label_0x3e7dc0: ;
label_0x3e7df4: ;
label_0x3e7e10: ;
label_0x3e7e5c: ;
    return;
}

// [0x3e7e90..0x3e7f34]
- (void)startIndependentFetchIfNeeded {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x8;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x3e7ee4;
    if ((self[0x38] & 1)) goto label_0x3e7f00;
    r2 = [self[0x68] count];
    if (!r2) goto label_0x3e7f08;
    r3 = [self[0x68] count];
    if (r3 hi 3) goto label_0x3e7f00;
    if ((self[0x39] & 1)) goto label_0x3e7f00;
    [self triggerLoadMoreWithCompletion:0];
    return;
    r4 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8, 0);

label_0x3e7f00: ;
    return;

label_0x3e7f08: ;
    *(self + 0x38) = 1;
    r5 = [self activeSource];
    [self fetchSource:r5 isRefresh:0 allowFallback:1 completion:0];
    return;

label_0x3e7ee4: ;
    return;
}

// [0x3e7f34..0x3e7ff0] // Keys: DYInsHomeFeedSource
- (void)switchToSource:(NSInteger)switchToSource completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 setInteger:switchToSource forKey:@"DYInsHomeFeedSource"];
    r3 = [self setActiveSource:switchToSource];
    r4 = [self setActiveDataController:0];
    *(self + 0x38) = 1;
    *(self + 0x60) = 0;
    r5 = [self[0x68] removeAllObjects];
    r6 = [self[0x8] removeAllObjects];
    r7 = [self onPostsUpdated];
    if (!r7) goto label_0x3e7fd0;
    r8 = [self onPostsUpdated];
    r9 = (r8[0x10])(r8, 1, 0, @"DYInsHomeFeedSource");
    r10 = [self fetchSource:switchToSource isRefresh:0 allowFallback:0 completion:completion];
    return;

label_0x3e7fd0: ;
    return;
}

// [0x3e7ff0..0x3e8214]
- (void)triggerRefreshWithCompletion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x0, local_0x30, local_0x78;
    DYVal v29;
    *(self + 0x60) = 0;
    r1 = [self syncFriendsFromSkylightAndFollowing];
    r2 = [self activeSource];
    if (!r2) goto label_0x3e8028;
    r3 = [self activeSource];
    if (r3 != 1) goto label_0x3e81ac;

label_0x3e8028: ;
    r4 = [self activeDataController];
    if (!r4) goto label_0x3e81ac;
    r5 = [self activeDataController];
    r6 = DY_SDK_CALL(NSSelectorFromString, @"loadMoreWithCompletion:");
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r5, r6);
    if (!(r7 & 1)) goto label_0x3e81ac;
    r8 = [self activeDataController];
    *(v29 - 0x88) = /* weak */ self;
    r9 = DY_SDK_CALL(NSSelectorFromString, @"loadMoreWithCompletion:", (v29 - 0x88));
    r10 = objc_msgSend(r8, r9, &local_0x30);
    r11 = DY_SDK_CALL(dispatch_time, 0, 0xd09dc300, &local_0x30);
    r12 = DY_SDK_CALL(dispatch_after, r11, dispatch_main_q, &local_0x0);
    r13 = __Block_object_dispose((v29 - 0x80), 8, &local_0x0);
    goto label_0x3e81c4;
    r14 = [&local_0x78 activeSource];
    r15 = [&local_0x78 fetchSource:r14 isRefresh:1 allowFallback:1 completion:completion];
    return;
    if (8 != 1) goto label_0x3e8200;
    r16 = DY_SDK_CALL(objc_begin_catch, completion, 8, r14, 1);
    *((v29 - 0x80) + 0x18) = 1;
    (&local_0x78[0x10])(&local_0x78, 8, r14, 1);
    return;
    r17 = DY_SDK_CALL(objc_end_catch, r16, 8, r14, 1);
    goto label_0x3e817c;
    r18 = DY_SDK_CALL(objc_end_catch, r17, 8, r14, 1);
    r19 = __Block_object_dispose((v29 - 0x80), 8, r14, 1);
    r20 = __Unwind_Resume(r17, 8, r14, 1);

label_0x3e817c: ;
label_0x3e81ac: ;
label_0x3e81c4: ;
label_0x3e8200: ;
    return;
}

// [0x3e8214..0x3e84c8]
- (void)triggerLoadMoreWithCompletion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal local_0x48, local_0x8, local_0x90, local_0xc0;
    DYVal v29, w1;
    if ((self[0x39] & 1)) goto label_0x3e8464;
    r1 = [self activeSource];
    if (!r1) goto label_0x3e824c;
    r2 = [self activeSource];
    goto label_0x3e8250;

label_0x3e824c: ;

label_0x3e8250: ;
    r3 = [self activeDataController];
    if (r3) goto label_0x3e8288;
    r4 = [self activeSource];
    r5 = [self createDataControllerForSource:r4];
    r6 = [self setActiveDataController:r5];

label_0x3e8288: ;
    r7 = [self activeDataController];
    r8 = DY_SDK_CALL(NSSelectorFromString, @"loadMoreWithCompletion:");
    if (!r7) goto label_0x3e83f0;
    r9 = DY_SDK_CALL(objc_opt_respondsToSelector, r7, r8);
    if (!(r9 & 1)) goto label_0x3e83f0;
    *(self + 0x39) = 1;
    *&local_0xc0 = /* weak */ self;
    r10 = objc_msgSend(r7, r8, &local_0x48);
    r11 = DY_SDK_CALL(dispatch_time, 0, 0xe27f6600, &local_0x48);
    r12 = DY_SDK_CALL(dispatch_after, r11, dispatch_main_q, &local_0x8);
    r13 = __Block_object_dispose((v29 - 0xb8), 8, &local_0x8);
    goto label_0x3e8460;

label_0x3e83f0: ;
    if (!&local_0x90) goto label_0x3e8458;
    *(r11 + 0x39) = 1;
    *(v29 - 0xb8) = /* weak */ r11;
    r14 = hook_or_fn_0x3ef230((v29 - 0x98), (v29 - 0xb8));
    goto label_0x3e8460;

label_0x3e8458: ;
    if (!completion) goto label_0x3e8460;
    (completion[0x10])(completion);
    return;
    return;
    if (w1 != 1) goto label_0x3e84a8;
    r15 = DY_SDK_CALL(objc_begin_catch, completion);
    *((v29 - 0x98) + 0x39) = 0;
    *(completion[0x10] + 0x18) = 1;
    r16 = (&local_0x90[0x10])(&local_0x90, (v29 - 0x98));
    r17 = DY_SDK_CALL(objc_end_catch, r15, (v29 - 0x98));
    goto label_0x3e83c8;
    r18 = DY_SDK_CALL(objc_end_catch, r17, (v29 - 0x98));
    r19 = __Block_object_dispose((v29 - 0xb8), 8);
    goto label_0x3e84c4;
    r20 = __Unwind_Resume(r19, 8);

label_0x3e83c8: ;
label_0x3e8460: ;
label_0x3e8464: ;
label_0x3e84a8: ;
label_0x3e84c4: ;
    return;
}

// [0x3e84c8..0x3e8734]
- (void)preloadAroundIndex:(NSUInteger)preloadAroundIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x0;
    DYVal v0;
    r1 = [self[0x68] count];
    if (preloadAroundIndex >= r1) goto label_0x3e872c;
    r2 = [self[0x68] count];

label_0x3e850c: ;
    if (preloadAroundIndex >= ((r2 < (preloadAroundIndex + 4)) ? r2 : (preloadAroundIndex + 4))) goto label_0x3e8584;
    r3 = [self[0x68] objectAtIndexedSubscript:preloadAroundIndex];
    r4 = [(id)r3 coverURLs];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x3e8578;
    r6 = [DIInsHomeImageLoader shared];
    r7 = [(id)r3 coverURLs];
    r8 = [(id)r6 loadURLs:r7 index:0 completion:0];
    goto label_0x3e850c;

label_0x3e8584: ;
    r9 = [(id)v0 count];

label_0x3e85ac: ;
    if (preloadAroundIndex >= ((r9 < (preloadAroundIndex + 3)) ? r9 : (preloadAroundIndex + 3))) goto label_0x3e872c;
    r10 = [self[0x68] objectAtIndexedSubscript:preloadAroundIndex];
    r11 = [(id)r10 itemID];
    r12 = [(id)r11 length];
    if (!r12) goto label_0x3e8704;
    r13 = [(id)r10 isAlbum];
    if ((r13 & 1)) goto label_0x3e8704;
    r14 = [(id)r10 videoPlayURLs];
    r15 = [(id)r14 count];
    if (!r15) goto label_0x3e8708;
    r16 = [(id)r10 itemID];
    r17 = [self[0x28] containsObject:r16];
    if ((r17 & 1)) goto label_0x3e8708;
    r18 = [(id)r10 itemID];
    r19 = [self[0x28] addObject:r18];
    r20 = [(id)r10 itemID];
    r21 = [(id)r10 videoPlayURLs];
    r22 = [(id)r21 firstObject];
    r23 = [(id)r20 length];
    if (!r23) goto label_0x3e86f4;
    r24 = [(id)r22 length];
    if (!r24) goto label_0x3e86f4;
    r25 = hook_or_fn_0x3ee93c(r20, r18);
    if (r25) goto label_0x3e86f4;
    if (g_data_0x88fb40 != -1) goto label_0x3e8714;

label_0x3e86c0: ;
    r26 = DY_SDK_CALL(dispatch_async, g_data_0x88fb38, &local_0x0);
    goto label_0x3e85ac;

label_0x3e8714: ;
    r27 = DY_SDK_CALL(dispatch_once, 0x88fb40, __global_block_0x3ef158);
    goto label_0x3e86c0;

label_0x3e872c: ;
    return;

label_0x3e8578: ;
label_0x3e86f4: ;
label_0x3e8704: ;
label_0x3e8708: ;
    return;
}

// [0x3e8734..0x3e89fc]
- (void)ingestSkylightSnapshot:(id)ingestSkylightSnapshot fromViewComponent:(id)fromViewComponent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33;
    DYVal local_0x30, local_0x38;
    if (!ingestSkylightSnapshot) goto label_0x3e89ec;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x3e87c8;
    r2 = DY_SDK_CALL(objc_opt_respondsToSelector, ingestSkylightSnapshot, @selector(itemIdentifiers), ingestSkylightSnapshot, fromViewComponent);
    if (!(r2 & 1)) goto label_0x3e89ec;
    r3 = [ingestSkylightSnapshot itemIdentifiers];
    r4 = [NSArray class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, r4, ingestSkylightSnapshot, fromViewComponent);
    if (!(r5 & 1)) goto label_0x3e89e4;
    r6 = [(id)r3 count];
    if (!r6) goto label_0x3e89e4;
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, fromViewComponent, @selector(collectionView), ingestSkylightSnapshot, fromViewComponent);
    if (!(r7 & 1)) goto label_0x3e880c;
    r8 = [fromViewComponent collectionView];
    if (!r8) goto label_0x3e8810;
    r9 = [self setNativeSkylightCV:r8];
    goto label_0x3e8810;
    r10 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x38, r8, fromViewComponent);
    goto label_0x3e89e8;

label_0x3e880c: ;
    r11 = [NSMutableArray array];
    r12 = [NSMutableSet set];
    r13 = [self dailyPublishBizVM];
    r14 = [(id)r3 count];
    if (0 >= r14) goto label_0x3e8920;
    r15 = [(id)r3 objectAtIndexedSubscript:0];
    r16 = hook_or_fn_0x3ede88(r15, 0, 0, &local_0x30);
    if (!r16) goto label_0x3e8910;
    r17 = [(id)r16 name];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x3e890c;
    r19 = [(id)r16 name];
    r20 = [(id)r12 containsObject:r19];
    if ((r20 & 1)) goto label_0x3e8910;
    r21 = [(id)r16 name];
    r22 = [(id)r12 addObject:r21];
    r23 = [(id)r11 addObject:r16];
    goto label_0x3e8910;
    goto label_0x3e8850;

label_0x3e8920: ;
    if (!r13) goto label_0x3e8948;
    r24 = [self dailyPublishBizVM];
    if (r24) goto label_0x3e8948;
    r25 = [self setDailyPublishBizVM:r13];
    r26 = [(id)r3 count];
    r27 = [(id)r11 count];
    r28 = [NSString stringWithFormat:@"snapshot raw=%lu parsed=%lu"];
    r29 = hook_or_fn_0x3748f8(@"story_skylight", r28, @"snapshot raw=%lu parsed=%lu");
    r30 = [(id)r11 count];
    if (!r30) goto label_0x3e89d4;
    r31 = [self[0x70] setArray:r11];
    r32 = [self onStoriesUpdated];
    if (!r32) goto label_0x3e89d4;
    r33 = [self onStoriesUpdated];
    (r33[0x10])(r33, r28, r11);
    return;

label_0x3e89e4: ;

label_0x3e89e8: ;
    return;

label_0x3e87c8: ;
label_0x3e8810: ;
label_0x3e8850: ;
label_0x3e890c: ;
label_0x3e8910: ;
label_0x3e8948: ;
label_0x3e89d4: ;
label_0x3e89ec: ;
    return;
}

// [0x3e89fc..0x3e8d84]
- (void)fetchDirectSkylightAndLiveIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27;
    DYVal local_0x0, local_0x30, local_0x58;
    DYVal v0, v29, v30, v8, w1;
    double d0 = 0.0, d8 = 0.0;
    r1 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, self, v30);
    if ((g_data_0x88beec & 1)) goto label_0x3e8bd8;
    r2 = [self[0x70] count];
    if (r2 < 3) goto label_0x3e8a60;
    if ((d8 - d0) <= 90) goto label_0x3e8bd8;

label_0x3e8a60: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactRequestAvatarListV3DataController")) goto label_0x3e8bd8;
    r3 = [[DY_SDK_CALL(NSClassFromString, @"AWEIMOnlineContactRequestAvatarListV3DataController") alloc] init];
    if (!r3) goto label_0x3e8bd8;
    g_data_0x88beec = 1;
    g_data_0x88fa40 = d8;
    *(v29 - 0xa0) = /* weak */ self;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"fetchSkylightSnapshotCompletionNew:", (v29 - 0xa0));
    r5 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithCompletion:", (v29 - 0xa0));
    r6 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4);
    if (!(r6 & 1)) goto label_0x3e8b5c;
    r7 = objc_msgSend(r3, r4, &local_0x58);
    goto label_0x3e8ba0;
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, &local_0x58, &local_0x58);
    if (!(r8 & 1)) goto label_0x3e8ba8;
    r9 = objc_msgSend(r3, &local_0x58, &local_0x30);

label_0x3e8ba0: ;
    goto label_0x3e8bb8;

label_0x3e8ba8: ;
    g_data_0x88beec = 0;
    *(v8 + 0x28) = 0;

label_0x3e8bb8: ;
    r10 = __Block_object_dispose((v29 - 0x98), 8);

label_0x3e8bd8: ;
    if ((g_data_0x88beed & 1)) goto label_0x3e8cc4;
    if ((d8 - d0) <= 90) goto label_0x3e8cc4;
    if (!DY_SDK_CALL(NSClassFromString, @"AWELiveSkylightDataController")) goto label_0x3e8cc4;
    r11 = [[DY_SDK_CALL(NSClassFromString, @"AWELiveSkylightDataController") alloc] init];
    r12 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithCompletion:");
    if (!r11) goto label_0x3e8cc0;
    r13 = DY_SDK_CALL(objc_opt_respondsToSelector, r11, r12);
    if (!(r13 & 1)) goto label_0x3e8cc0;
    g_data_0x88beed = 1;
    g_data_0x88fa48 = d8;
    *(v29 - 0xa0) = /* weak */ self;
    r14 = objc_msgSend(r11, r12, &local_0x0);
    r15 = __Block_object_dispose((v29 - 0x98), 8, &local_0x0);

label_0x3e8cc4: ;
    return;
    if (w1 != 1) goto label_0x3e8d68;
    r16 = DY_SDK_CALL(objc_begin_catch, v0);
    g_data_0x88beec = 0;
    *(v8 + 0x28) = 0;
    r17 = DY_SDK_CALL(objc_end_catch, v8[0x28]);
    goto label_0x3e8b98;
    if (w1 != 1) goto label_0x3e8d0c;
    r18 = DY_SDK_CALL(objc_begin_catch, r17);
    g_data_0x88beed = 0;
    *(v8 + 0x28) = 0;
    r19 = DY_SDK_CALL(objc_end_catch, v8[0x28]);
    goto label_0x3e8ca8;

label_0x3e8d0c: ;
    goto label_0x3e8d70;
    if (w1 != 1) goto label_0x3e8d68;
    r20 = DY_SDK_CALL(objc_begin_catch, (&local_0x0 + 0x28));
    g_data_0x88beec = 0;
    *(v8 + 0x28) = 0;
    r21 = DY_SDK_CALL(objc_end_catch, v8[0x28]);
    goto label_0x3e8b50;
    goto label_0x3e8d64;
    if (w1 != 1) goto label_0x3e8d80;
    r22 = DY_SDK_CALL(objc_begin_catch, r21);
    r23 = DY_SDK_CALL(objc_end_catch, r22);
    goto label_0x3e8c14;
    if (w1 != 1) goto label_0x3e8d80;
    r24 = DY_SDK_CALL(objc_begin_catch, r23);
    r25 = DY_SDK_CALL(objc_end_catch, r24);
    goto label_0x3e8bd8;

label_0x3e8d64: ;

label_0x3e8d68: ;

label_0x3e8d70: ;
    r26 = __Block_object_dispose((v29 - 0x98), 8);
    r27 = __Unwind_Resume(v0, 8);

label_0x3e8b50: ;
label_0x3e8b5c: ;
label_0x3e8b98: ;
label_0x3e8c14: ;
label_0x3e8ca8: ;
label_0x3e8cc0: ;
label_0x3e8d80: ;
    return;
}

// [0x3e8d84..0x3e9b7c] // Keys: DYInsSkylightRingAuthors_v2
- (void)harvestSkylightFromRootView:(id)harvestSkylightFromRootView {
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
    DYVal r177, r178, r179, r180, r181, r182, r183, r184, r185, r186, r187, r188;
    DYVal local_0x110, local_0x150, local_0x190, local_0x1d0, local_0x210, local_0x290, local_0x310, local_0x390, local_0x410, local_0x490, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v30, v8;
    double d0 = 0.0, d11 = 0.0, d12 = 0.0, d13 = 0.0, d14 = 0.0, d9 = 0.0;
    if (!harvestSkylightFromRootView) goto label_0x3e9b60;
    r1 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, harvestSkylightFromRootView, v30, harvestSkylightFromRootView);
    if ((harvestSkylightFromRootView - self[0x58]) > 0.35) goto label_0x3e9b60;
    *(self + 0x58) = harvestSkylightFromRootView;
    r2 = [NSMutableArray arrayWithObject:harvestSkylightFromRootView];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x3e9b58;
    if (0 == 0x78) goto label_0x3e9b58;
    r4 = [(id)r2 firstObject];
    r5 = [(id)r2 removeObjectAtIndex:0];
    r6 = [(id)r4 class];
    r7 = DY_SDK_CALL(NSStringFromClass, r6, v30, 0);
    r8 = [(id)r7 containsString:@"AWEIMSkylightListView"];
    if ((r8 & 1)) goto label_0x3e8ebc;
    r9 = [(id)r4 subviews];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x190 objects:&local_0x410 count:16];
    if (!r10) goto label_0x3e8eac;

label_0x3e8e70: ;

label_0x3e8e74: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3e8e84;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x3e8e84: ;
    r12 = [(id)r2 addObject:v8[0]];
    if ((0 + 1) < r10) goto label_0x3e8e74;
    r13 = [(id)r9 countByEnumeratingWithState:&local_0x190 objects:&local_0x410 count:16];
    if (r13) goto label_0x3e8e70;

label_0x3e8eac: ;
    goto label_0x3e8df4;

label_0x3e8ebc: ;
    if (!@selector(iconOnlyMode)) goto label_0x3e9b58;
    r14 = [self setSkylightListView:@selector(iconOnlyMode)];
    r15 = hook_or_fn_0x3eb5f4(@selector(iconOnlyMode), @"skylightInterface", @selector(iconOnlyMode));
    r16 = hook_or_fn_0x3eb5f4(r15, @"dataSource", @selector(iconOnlyMode));
    if (!r16) goto label_0x3e8f40;
    r17 = DY_SDK_CALL(objc_opt_respondsToSelector, r16, @selector(snapshot), @selector(iconOnlyMode));
    if (!(r17 & 1)) goto label_0x3e8f40;
    r18 = [(id)r16 snapshot];
    if (!r18) goto label_0x3e8f3c;
    r19 = [self ingestSkylightSnapshot:r18 fromViewComponent:r15];
    r20 = [@selector(iconOnlyMode) subviews];
    r21 = [(id)r20 countByEnumeratingWithState:&local_0x150 objects:&local_0x390 count:16];
    if (!r21) goto label_0x3e8fb0;

label_0x3e8f6c: ;

label_0x3e8f70: ;
    if ((*v8) == @selector(showingFollowedFeedback)) goto label_0x3e8f80;
    r22 = DY_SDK_CALL(objc_enumerationMutation, r20);

label_0x3e8f80: ;
    r23 = [UICollectionView class];
    r24 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r23);
    if ((r24 & 1)) goto label_0x3e8fb8;
    if ((0 + 1) < r21) goto label_0x3e8f70;
    r25 = [(id)r20 countByEnumeratingWithState:&local_0x150 objects:&local_0x390 count:16];
    if (r25) goto label_0x3e8f6c;

label_0x3e8fb0: ;
    goto label_0x3e9b38;
    if (!v8[0]) goto label_0x3e9b44;
    r26 = [self setNativeSkylightCV:v8[0]];
    r27 = hook_or_fn_0x3eb1b8(r26, v8[0]);
    r28 = [v8[0] subviews];
    r29 = [(id)r28 countByEnumeratingWithState:&local_0x110 objects:&local_0x310 count:16];
    if (!r29) goto label_0x3e9b38;

label_0x3e902c: ;

label_0x3e9030: ;
    if ((*v8) == (*v8)) goto label_0x3e9040;
    r30 = DY_SDK_CALL(objc_enumerationMutation, r28);

label_0x3e9040: ;
    r31 = [v8[0] class];
    r32 = DY_SDK_CALL(NSStringFromClass, r31);
    r33 = [(id)r32 containsString:@"AWEIMSkylightCommonCell"];
    if (!r33) goto label_0x3e9a7c;
    r34 = [v8[0] isHidden];
    if (!(r34 & 1)) goto label_0x3e9084;
    goto label_0x3e9a84;
    r35 = [NSMutableArray arrayWithObject:v8[0]];
    r36 = [(id)r35 count];
    if (!r36) goto label_0x3e93ac;
    r37 = [(id)r35 firstObject];
    r38 = [(id)r35 removeObjectAtIndex:0];
    r39 = [(id)r37 class];
    r40 = DY_SDK_CALL(NSStringFromClass, r39, 0);
    r41 = [(id)r40 containsString:@"AFDColorRingView"];
    if (!r41) goto label_0x3e910c;
    r42 = [(id)r37 isHidden];
    if ((r42 & 1)) goto label_0x3e910c;
    r43 = [(id)r37 alpha];
    if (d0 <= d11) goto label_0x3e910c;

label_0x3e910c: ;
    r44 = [(id)r40 containsString:@"AWEIMSkylightDotView"];
    if (!r44) goto label_0x3e9138;
    r45 = [(id)r37 isHidden];
    if ((r45 & 1)) goto label_0x3e9138;
    r46 = [(id)r37 alpha];
    if (d0 <= d11) goto label_0x3e9138;
    r47 = [UILabel class];
    r48 = DY_SDK_CALL(objc_opt_isKindOfClass, r37, r47, @"AWEIMSkylightDotView");
    if (!(r48 & 1)) goto label_0x3e91e8;
    r49 = [(id)r37 isHidden];
    if ((r49 & 1)) goto label_0x3e91e8;
    r50 = [(id)r37 alpha];
    if (d0 <= d11) goto label_0x3e91e8;
    r51 = [(id)r37 text];
    r52 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r53 = [(id)r51 stringByTrimmingCharactersInSet:r52];
    r54 = [(id)r53 containsString:@"日常"];
    if (!(r54 & 1)) goto label_0x3e91b4;
    goto label_0x3e91e4;

label_0x3e91b4: ;
    r55 = [(id)r53 isEqualToString:@"直播中"];
    if ((r55 & 1)) goto label_0x3e91dc;
    r56 = [(id)r53 isEqualToString:@"LIVE"];
    if (!(r56 & 1)) goto label_0x3e9384;

label_0x3e91dc: ;
    r57 = [UIImageView class];
    r58 = DY_SDK_CALL(objc_opt_isKindOfClass, r37, r57);
    if (!(r58 & 1)) goto label_0x3e9298;
    r59 = [(id)r37 isHidden];
    if ((r59 & 1)) goto label_0x3e9298;
    if (@selector(iconOnlyMode)) goto label_0x3e9298;
    r60 = [(id)r37 superview];
    r61 = [(id)r60 class];
    r62 = DY_SDK_CALL(NSStringFromClass, r61, r57);
    r63 = [(id)r62 containsString:@"ColorRing"];
    if (!(r63 & 1)) goto label_0x3e9248;
    goto label_0x3e9294;
    r64 = [(id)r37 bounds];
    r65 = DY_SDK_CALL(CGRectGetWidth, r64, r57, @"ColorRing");
    r66 = [(id)r37 bounds];
    r67 = DY_SDK_CALL(CGRectGetHeight, r66, r57, @"ColorRing");
    r68 = [(id)r37 image];
    if (d9 ls 48) goto label_0x3e9358;

label_0x3e9288: ;

label_0x3e928c: ;
    r69 = [UIButton class];
    r70 = DY_SDK_CALL(objc_opt_isKindOfClass, r37, r69);
    if (!(r70 & 1)) goto label_0x3e92e0;
    r71 = [(id)r37 isHidden];
    if ((r71 & 1)) goto label_0x3e92e0;
    r72 = [(id)r37 bounds];
    r73 = DY_SDK_CALL(CGRectGetWidth, r72, r69);
    if (d0 < d14) goto label_0x3e92e0;
    r74 = [(id)r37 bounds];
    r75 = DY_SDK_CALL(CGRectGetWidth, r74, r69);
    if (d0 hi 36) goto label_0x3e92e0;
    r76 = [(id)r37 subviews];
    r77 = [(id)r76 countByEnumeratingWithState:&local_0xd0 objects:&local_0x290 count:16];
    if (!r77) goto label_0x3e9348;

label_0x3e9310: ;

label_0x3e9314: ;
    if ((*v8) == (*0x4042000000000000)) goto label_0x3e9324;
    r78 = DY_SDK_CALL(objc_enumerationMutation, r76);

label_0x3e9324: ;
    r79 = [(id)r35 addObject:v8[0]];
    if ((0 + 1) < r77) goto label_0x3e9314;
    r80 = [(id)r76 countByEnumeratingWithState:&local_0xd0 objects:&local_0x290 count:16];
    if (r80) goto label_0x3e9310;
    goto label_0x3e90b0;

label_0x3e9358: ;
    if (d0 <= d13) goto label_0x3e928c;
    if (!r80) goto label_0x3e928c;
    r81 = [(id)r80 size];
    if (d0 < 32) goto label_0x3e9288;
    goto label_0x3e928c;
    r82 = [(id)r76 length];
    if (!r82) goto label_0x3e91e4;
    r83 = [(id)r37 frame];
    r84 = DY_SDK_CALL(CGRectGetMinY, r83);
    if (d0 <= d12) goto label_0x3e91e4;
    goto label_0x3e91e4;

label_0x3e93ac: ;
    if ((r37 != 0) != 1) goto label_0x3e93d4;
    r85 = [self setNativeSkylightAddBtn:r37];
    goto label_0x3e9a68;
    r86 = [(id)r76 length];
    if (!r86) goto label_0x3e9a64;
    if (!((r37 != 0) & 1)) goto label_0x3e9a64;
    if (((r37 != 0) & 1)) goto label_0x3e93f8;
    r87 = hook_or_fn_0x3ed598(r76, r37);
    r88 = [(id)g_data_0x88fa38 objectForKeyedSubscript:r76];
    if (!r88) goto label_0x3e9420;
    goto label_0x3e9428;
    r89 = [DIInsHomeStoryAuthor new];
    r90 = [(id)g_data_0x88fa38 objectForKeyedSubscript:r76];
    if (!r90) goto label_0x3e945c;
    r91 = [(id)r89 hasStoryRing];
    if (!(0x88f000 & 1)) goto label_0x3e9a98;
    r92 = [(id)r89 setName:r76];
    r93 = [(id)r89 setHasStoryRing:1];
    r94 = [(id)r89 isLiving];
    r95 = [(id)r89 setIsLiving:1];
    r96 = [(id)r89 setIsOnline:1];
    if (!v8) goto label_0x3e94b0;
    r97 = [(id)r89 setDirectAvatarImage:v8];

label_0x3e94b0: ;
    r98 = [(id)r89 setSkylightCollectionView:v8[0]];
    r99 = [v8[0] indexPathForCell:v8[0]];
    if (!r99) goto label_0x3e94e0;
    r100 = [(id)r89 setSkylightIndexPath:r99];

label_0x3e94e0: ;
    r101 = [self[0x70] countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (!r101) goto label_0x3e96b8;

label_0x3e9508: ;
    if ((*v8) == (*self)) goto label_0x3e9518;
    r102 = DY_SDK_CALL(objc_enumerationMutation, self[0x70]);

label_0x3e9518: ;
    r103 = [v8[0] name];
    r104 = [(id)r103 isEqualToString:r76];
    if (!r104) goto label_0x3e96a0;
    r105 = [(id)r89 uid];
    r106 = [(id)r105 length];
    if (r106) goto label_0x3e9594;
    r107 = [v8[0] uid];
    r108 = [(id)r107 length];
    if (!r108) goto label_0x3e9598;
    r109 = [v8[0] uid];
    r110 = [(id)r89 setUid:r109];

label_0x3e9598: ;
    r111 = [(id)r89 secUID];
    r112 = [(id)r111 length];
    if (r112) goto label_0x3e95e8;
    r113 = [v8[0] secUID];
    r114 = [(id)r113 length];
    if (!r114) goto label_0x3e95ec;
    r115 = [v8[0] secUID];
    r116 = [(id)r89 setSecUID:r115];

label_0x3e95ec: ;
    r117 = [(id)r89 avatarURLs];
    r118 = [(id)r117 count];
    if (r118) goto label_0x3e963c;
    r119 = [v8[0] avatarURLs];
    r120 = [(id)r119 count];
    if (!r120) goto label_0x3e9640;
    r121 = [v8[0] avatarURLs];
    r122 = [(id)r89 setAvatarURLs:r121];

label_0x3e9640: ;
    r123 = [v8[0] hasStoryRing];
    if ((r123 & 1)) goto label_0x3e9658;
    r124 = [v8[0] setHasStoryRing:1];

label_0x3e9658: ;
    if (!(1 & 1)) goto label_0x3e9678;
    r125 = [v8[0] isLiving];
    if ((r125 & 1)) goto label_0x3e9678;
    r126 = [v8[0] setIsLiving:1];

label_0x3e9678: ;
    r127 = [v8[0] directAvatarImage];
    if (!v8) goto label_0x3e96a0;
    if (r127) goto label_0x3e96a0;
    r128 = [v8[0] setDirectAvatarImage:v8];
    if ((0 + 1) < r101) goto label_0x3e950c;
    r129 = [self[0x70] countByEnumeratingWithState:&local_0x90 objects:&local_0x210 count:16];
    if (r129) goto label_0x3e9508;
    if (!r89) goto label_0x3e9a44;
    r130 = [(id)r89 name];
    r131 = [(id)r130 length];
    if (!r131) goto label_0x3e9a44;
    r132 = hook_or_fn_0x3eb1b8(r130, &local_0x90, &local_0x210);
    r133 = [(id)r89 name];
    r134 = [(id)g_data_0x88fa38 setObject:r89 forKeyedSubscript:r133];
    r135 = [(id)r89 uid];
    r136 = [(id)r135 length];
    if (!r136) goto label_0x3e9740;
    r137 = [(id)r89 isLiving];
    if ((r137 & 1)) goto label_0x3e9744;
    r138 = [(id)r89 uid];
    r139 = hook_or_fn_0x44b5e4(r138, r89, r133);

label_0x3e9744: ;
    r140 = [(id)r89 directAvatarImage];
    if (!r140) goto label_0x3e981c;
    r141 = hook_or_fn_0x3eb828(r140);
    r142 = [(id)r89 name];
    r143 = hook_or_fn_0x3eb8cc(r142);
    r144 = [(id)r143 stringByAppendingString:@".jpg"];
    r145 = [(id)r141 stringByAppendingPathComponent:r144];
    r146 = [NSFileManager defaultManager];
    r147 = [(id)r146 fileExistsAtPath:r145];
    if ((r147 & 1)) goto label_0x3e9818;
    r148 = [(id)r89 directAvatarImage];
    r149 = DY_SDK_CALL(UIImageJPEGRepresentation, r148, r145);
    r150 = [(id)r149 length];
    if (!r150) goto label_0x3e9814;
    r151 = [(id)r149 writeToFile:r145 atomically:1];
    r152 = [NSMutableArray array];
    r153 = [NSDate date];
    r154 = [(id)r153 timeIntervalSince1970];
    r155 = [(id)g_data_0x88fa38 allValues];
    r156 = [(id)r155 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x490 count:16];
    if (!r156) goto label_0x3e9a10;

label_0x3e987c: ;

label_0x3e9880: ;
    if ((*v8) == g_data_0x88f000) goto label_0x3e9890;
    r157 = DY_SDK_CALL(objc_enumerationMutation, r155);

label_0x3e9890: ;
    r158 = [v8[0] name];
    r159 = [(id)r158 length];
    if (!r159) goto label_0x3e99f0;
    r160 = [v8[0] isLiving];
    if ((r160 & 1)) goto label_0x3e99f4;
    r161 = [NSMutableDictionary dictionary];
    r162 = [v8[0] name];
    r163 = [(id)r161 setObject:r162 forKeyedSubscript:@"name"];
    r164 = [v8[0] uid];
    r165 = [(id)r164 length];
    if (!r165) goto label_0x3e992c;
    r166 = [v8[0] uid];
    r167 = [(id)r161 setObject:r166 forKeyedSubscript:@"uid"];

label_0x3e992c: ;
    r168 = [v8[0] secUID];
    r169 = [(id)r168 length];
    if (!r169) goto label_0x3e996c;
    r170 = [v8[0] secUID];
    r171 = [(id)r161 setObject:r170 forKeyedSubscript:@"secUID"];

label_0x3e996c: ;
    r172 = [v8[0] avatarURLs];
    r173 = [(id)r172 count];
    if (!r173) goto label_0x3e99ac;
    r174 = [v8[0] avatarURLs];
    r175 = [(id)r161 setObject:r174 forKeyedSubscript:@"avatarURLs"];
    r176 = [NSNumber numberWithDouble:d0];
    r177 = [(id)r161 setObject:r176 forKeyedSubscript:@"ts"];
    r178 = [(id)r152 addObject:r161];
    r179 = [(id)r152 count];
    if (r179 hi 39) goto label_0x3e9a10;
    goto label_0x3e99f4;
    if ((0 + 1) < r156) goto label_0x3e9880;
    r180 = [(id)r155 countByEnumeratingWithState:&local_0x1d0 objects:&local_0x490 count:16];
    if (r180) goto label_0x3e987c;
    r181 = NSUserDefaults.standardUserDefaults;
    r182 = [(id)r181 setObject:r152 forKey:@"DYInsSkylightRingAuthors_v2"];

label_0x3e9a64: ;

label_0x3e9a7c: ;

label_0x3e9a84: ;
    if ((0 + 1) < r29) goto label_0x3e9030;
    goto label_0x3e9ae4;
    r183 = [(id)r37 isLiving];
    if (!(r29 & 1)) goto label_0x3e9ab8;
    goto label_0x3e9464;

label_0x3e9ab8: ;
    r184 = [(id)r37 directAvatarImage];
    goto label_0x3e9464;
    r185 = [(id)r28 countByEnumeratingWithState:&local_0x110 objects:&local_0x310 count:16];
    if (r185) goto label_0x3e902c;
    if (!(0 & 1)) goto label_0x3e9b3c;
    r186 = [self onStoriesUpdated];
    if (!r186) goto label_0x3e9b3c;
    r187 = [self onStoriesUpdated];
    r188 = (r187[0x10])(r187, &local_0x110, &local_0x310);

label_0x3e9b3c: ;
    goto label_0x3e9b48;

label_0x3e9b44: ;

label_0x3e9b48: ;
    if ((*stack_chk_guard) != v8) goto label_0x3e9b78;
    return;

label_0x3e9b78: ;

label_0x3e8df4: ;
label_0x3e8f3c: ;
label_0x3e8f40: ;
label_0x3e8fb8: ;
label_0x3e9084: ;
label_0x3e90b0: ;
label_0x3e9138: ;
label_0x3e91e4: ;
label_0x3e91e8: ;
label_0x3e9248: ;
label_0x3e9294: ;
label_0x3e9298: ;
label_0x3e92e0: ;
label_0x3e9348: ;
label_0x3e9384: ;
label_0x3e93d4: ;
label_0x3e93f8: ;
label_0x3e9420: ;
label_0x3e9428: ;
label_0x3e945c: ;
label_0x3e9464: ;
label_0x3e950c: ;
label_0x3e9594: ;
label_0x3e95e8: ;
label_0x3e963c: ;
label_0x3e96a0: ;
label_0x3e96b8: ;
label_0x3e9740: ;
label_0x3e9814: ;
label_0x3e9818: ;
label_0x3e981c: ;
label_0x3e99ac: ;
label_0x3e99f0: ;
label_0x3e99f4: ;
label_0x3e9a10: ;
label_0x3e9a44: ;
label_0x3e9a68: ;
label_0x3e9a98: ;
label_0x3e9ae4: ;
label_0x3e9b38: ;
label_0x3e9b58: ;
label_0x3e9b60: ;
    return;
}

// [0x3e9b7c..0x3e9cd4]
- (void)fetchConcernAuthorsIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x38, local_0x40, local_0x8;
    DYVal v0, v30, v8, w1;
    double d8 = 0.0;
    r1 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, self, v30);
    if ((self[0x3b] & 1)) goto label_0x3e9c80;
    r2 = [self[0x80] count];
    if (r2 < 5) goto label_0x3e9bc4;
    if ((d8 - self[0x48]) > 120) goto label_0x3e9c80;

label_0x3e9bc4: ;
    if (!DY_SDK_CALL(NSClassFromString, @"AWEConcernFeedDataController")) goto label_0x3e9c80;
    r3 = [[DY_SDK_CALL(NSClassFromString, @"AWEConcernFeedDataController") alloc] init];
    if (!r3) goto label_0x3e9c7c;
    r4 = DY_SDK_CALL(NSSelectorFromString, @"refreshWithCompletion:");
    r5 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r4);
    if ((r5 & 1)) goto label_0x3e9bf4;
    r6 = DY_SDK_CALL(NSSelectorFromString, @"initFetchWithCompletion:", r4);
    r7 = DY_SDK_CALL(objc_opt_respondsToSelector, r3, r6);
    if (!(r7 & 1)) goto label_0x3e9c7c;
    *(self + 0x3b) = 1;
    *(self + 0x48) = d8;
    *&local_0x38 = /* weak */ self;
    r8 = objc_msgSend(r3, r6, &local_0x8);
    r9 = __Block_object_dispose(&local_0x40, 8, &local_0x8);

label_0x3e9c80: ;
    return;
    if (w1 != 1) goto label_0x3e9ca8;
    r10 = DY_SDK_CALL(objc_begin_catch, v0);
    *(self + 0x3b) = 0;
    *(v8 + 0x28) = 0;
    r11 = DY_SDK_CALL(objc_end_catch, v8[0x28]);
    goto label_0x3e9c68;
    r12 = __Block_object_dispose(&local_0x40, 8);
    goto label_0x3e9cd0;
    if (8 != 1) goto label_0x3e9cd0;
    r13 = DY_SDK_CALL(objc_begin_catch, r12, 8);
    r14 = DY_SDK_CALL(objc_end_catch, r13, 8);
    goto label_0x3e9c7c;
    r15 = __Unwind_Resume(r12, 8);

label_0x3e9bf4: ;
label_0x3e9c68: ;
label_0x3e9c7c: ;
label_0x3e9ca8: ;
label_0x3e9cd0: ;
    return;
}

// [0x3e9cd4..0x3e9e60]
- (void)fetchMyFollowingFriendsIfNeeded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x38, local_0x8;
    DYVal v1, v30;
    double d8 = 0.0;
    r1 = [self fetchDirectSkylightAndLiveIfNeeded];
    r2 = [self fetchConcernAuthorsIfNeeded];
    r3 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, r2, v30);
    if ((self[0x3a] & 1)) goto label_0x3e9e34;
    r4 = [self[0x78] count];
    if (r4 < 8) goto label_0x3e9d30;
    if ((d8 - self[0x40]) > 90) goto label_0x3e9e34;

label_0x3e9d30: ;
    r5 = hook_or_fn_0x3ea99c();
    r6 = hook_or_fn_0x3eac5c(r5, @"userID");
    r7 = hook_or_fn_0x3eac5c(r5, @"secUid");
    r8 = [(id)r6 length];
    if (r8) goto label_0x3e9d78;
    r9 = [(id)r7 length];
    if (!r9) goto label_0x3e9e3c;

label_0x3e9d78: ;
    *(self + 0x3a) = 1;
    *(self + 0x40) = d8;
    r10 = [NSMutableDictionary dictionaryWithDictionary:@{@"address_book_access": 0x802500, @"count": @(9007199261256542), @"gps_access": 0x802500, @"max_time": 0x8024d0, @"offset": 0x8024d0, @"source_type": @(9007199261256542)}];
    r11 = [(id)r6 length];
    if (!r11) goto label_0x3e9db0;
    r12 = [(id)r10 setObject:r6 forKeyedSubscript:@"user_id"];
    r13 = [(id)r7 length];
    if (!r13) goto label_0x3e9dc8;
    r14 = [(id)r10 setObject:r7 forKeyedSubscript:@"sec_user_id"];
    *&local_0x38 = /* weak */ self;
    r15 = hook_or_fn_0x3ec69c(0, @"/aweme/v1/user/following/list/", r10, &local_0x8);

label_0x3e9e34: ;
    return;

label_0x3e9e3c: ;
    r16 = hook_or_fn_0x3748f8(@"story_follow", @"myUID=nil, relying on concernAuthors");
    goto label_0x3e9e28;
    r17 = __Unwind_Resume(r16, @"myUID=nil, relying on concernAuthors");

label_0x3e9db0: ;
label_0x3e9dc8: ;
label_0x3e9e28: ;
    return;
}

// [0x3e9e60..0x3ea210]
- (void)syncFriendsFromSkylightAndFollowing {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46;
    DYVal local_0x110, local_0x190, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v10, v29, v30, v8, w1, w8;
    double d8 = 0.0;
    r1 = DY_SDK_CALL(CFAbsoluteTimeGetCurrent, self, v30);
    if ((d8 - self[0x50]) <= 20) goto label_0x3e9e9c;
    goto label_0x3e9eac;

label_0x3e9e9c: ;
    r2 = [self[0x70] count];

label_0x3e9eac: ;
    r3 = UIApplication.sharedApplication;
    r4 = [(id)r3 connectedScenes];
    r5 = [(id)r4 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xf0) count:16];
    if (!r5) goto label_0x3ea140;

label_0x3e9f08: ;

label_0x3e9f0c: ;
    if ((*v8) == (*r5)) goto label_0x3e9f24;
    r6 = DY_SDK_CALL(objc_enumerationMutation, r4);

label_0x3e9f24: ;
    r7 = [UIWindowScene class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[v10], r7);
    if (!(r8 & 1)) goto label_0x3ea120;
    r9 = [v8[v10] windows];
    r10 = [(id)r9 countByEnumeratingWithState:&local_0x90 objects:&local_0x190 count:16];
    if (!r10) goto label_0x3ea11c;

label_0x3e9f7c: ;

label_0x3e9f80: ;
    if ((*v8) == (*r10)) goto label_0x3e9f90;
    r11 = DY_SDK_CALL(objc_enumerationMutation, r9);

label_0x3e9f90: ;
    r12 = [v8[0] isHidden];
    if ((r12 & 1)) goto label_0x3ea0f0;
    r13 = [v8[0] rootViewController];
    if (((r13 == 0) & 1)) goto label_0x3ea0f0;
    r14 = [v8[0] rootViewController];
    r15 = [UITabBarController class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x3ea0ec;
    r17 = [(id)r14 viewControllers];
    r18 = [(id)r17 countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (!r18) goto label_0x3ea0e8;

label_0x3ea018: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x3ea028;
    r19 = DY_SDK_CALL(objc_enumerationMutation, r17);

label_0x3ea028: ;
    r20 = [UINavigationController class];
    r21 = DY_SDK_CALL(objc_opt_isKindOfClass, v8[0], r20);
    if (!(r21 & 1)) goto label_0x3ea06c;
    r22 = [v8[0] viewControllers];
    r23 = [(id)r22 firstObject];
    goto label_0x3ea070;
    r24 = [(id)r23 class];
    r25 = DY_SDK_CALL(NSStringFromClass, r24, r20);
    r26 = [(id)r25 containsString:@"MessageTab"];
    if (!r26) goto label_0x3ea0cc;
    r27 = [(id)r23 view];
    r28 = [(id)r23 isViewLoaded];
    if (!r28) goto label_0x3ea0cc;
    r29 = [(id)r23 view];
    r30 = [self harvestSkylightFromRootView:r29];
    if ((0 + 1) < r18) goto label_0x3ea01c;
    r31 = [(id)r17 countByEnumeratingWithState:&local_0x50 objects:&local_0x110 count:16];
    if (r31) goto label_0x3ea018;

label_0x3ea0f0: ;
    if ((0 + 1) < r10) goto label_0x3e9f80;
    r32 = [(id)r9 countByEnumeratingWithState:&local_0x90 objects:&local_0x190 count:16];
    if (r32) goto label_0x3e9f7c;

label_0x3ea120: ;
    if ((v10 + 1) < v8) goto label_0x3e9f0c;
    r33 = [(id)r4 countByEnumeratingWithState:&local_0xd0 objects:(v29 - 0xf0) count:16];
    if (r33) goto label_0x3e9f08;
    if (!w8) goto label_0x3ea1d4;
    r34 = [self skylightListView];
    if (((r34 == 0) & 1)) goto label_0x3ea1d4;
    *(self + 0x50) = d8;
    r35 = [self skylightListView];
    r36 = DY_SDK_CALL(objc_opt_respondsToSelector, r35, @selector(viewWillAppear), &local_0xd0, (v29 - 0xf0));
    if (!(r36 & 1)) goto label_0x3ea198;
    r37 = [(id)r35 viewWillAppear];

label_0x3ea198: ;
    r38 = DY_SDK_CALL(NSSelectorFromString, @"updateDataSourceWithNeedRefresh:ignoreFrequency:");
    r39 = DY_SDK_CALL(objc_opt_respondsToSelector, r35, r38);
    if (!(r39 & 1)) goto label_0x3ea1bc;
    r40 = objc_msgSend(r35, r38, 1);
    goto label_0x3ea1d0;

label_0x3ea1bc: ;
    r41 = DY_SDK_CALL(objc_opt_respondsToSelector, r35, @selector(refreshWithIgnoreFrequency:));
    if (!(r41 & 1)) goto label_0x3ea1d0;
    r42 = [(id)r35 refreshWithIgnoreFrequency:1];

label_0x3ea1d4: ;
    r43 = [self fetchMyFollowingFriendsIfNeeded];
    if ((*stack_chk_guard) != v8) goto label_0x3ea1f0;
    return;

label_0x3ea1f0: ;
    goto label_0x3ea1f8;

label_0x3ea1f8: ;
    if (w1 != 1) goto label_0x3ea20c;
    r44 = DY_SDK_CALL(objc_begin_catch);
    r45 = DY_SDK_CALL(objc_end_catch, r44);
    goto label_0x3ea1d0;

label_0x3ea20c: ;
    r46 = __Unwind_Resume();

label_0x3ea01c: ;
label_0x3ea06c: ;
label_0x3ea070: ;
label_0x3ea0cc: ;
label_0x3ea0e8: ;
label_0x3ea0ec: ;
label_0x3ea11c: ;
label_0x3ea140: ;
label_0x3ea1d0: ;
    return;
}

// [0x3ea210..0x3ea88c]
- (id)storyAuthors {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70;
    DYVal local_0x130, local_0x170, local_0x1b0, local_0x1f8, local_0x238, local_0x2b8, local_0x2d0, local_0x350, local_0x3d0, local_0x450, local_0x70, local_0xb0;
    DYVal local_0xf0;
    DYVal stack_chk_guard, v2, v29, v30, v8;
    r1 = [NSMutableArray array];
    r2 = [DIInsHomeStoryAuthor new];
    r3 = [(id)r2 setIsSelf:1];
    r4 = [(id)r2 setName:@"你的快拍"];
    r5 = [(id)r1 addObject:r2];
    r6 = hook_or_fn_0x3ea99c(r5, v30, r2);
    r7 = hook_or_fn_0x3eac5c(r6, @"userID", r2);
    r8 = hook_or_fn_0x3eac5c(r6, @"nickname", r2);
    r9 = [NSMutableDictionary dictionary];
    r10 = [NSMutableArray array];
    r11 = hook_or_fn_0x3eb1b8(&local_0x1f8, @"nickname", r2);
    if (!g_data_0x88fa38) goto label_0x3ea354;
    r12 = [(id)g_data_0x88fa38 allValues];
    goto label_0x3ea358;

label_0x3ea354: ;

label_0x3ea358: ;
    r13 = [self skylightFriends];
    r14 = [self followingFriends];
    r15 = [self concernAuthors];
    r16 = [NSArray arrayWithObjects:(v29 - 0x80) count:4];
    r17 = [(id)r16 countByEnumeratingWithState:&local_0x1b0 objects:(v29 - 0x100) count:16];
    if (!r17) goto label_0x3ea498;

label_0x3ea3f4: ;

label_0x3ea3f8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3ea408;
    r18 = DY_SDK_CALL(objc_enumerationMutation, r16);

label_0x3ea408: ;
    r19 = [v8[0] countByEnumeratingWithState:&local_0x170 objects:&local_0x450 count:16];
    if (!r19) goto label_0x3ea478;

label_0x3ea438: ;

label_0x3ea43c: ;
    if ((*v8) == (*v8)) goto label_0x3ea44c;
    r20 = DY_SDK_CALL(objc_enumerationMutation, v8[0]);

label_0x3ea44c: ;
    r21 = (&local_0x1f8[0x10])(&local_0x1f8, v8[0]);
    if ((0 + 1) < r19) goto label_0x3ea43c;
    r22 = [v8[0] countByEnumeratingWithState:&local_0x170 objects:&local_0x450 count:16];
    if (r22) goto label_0x3ea438;
    if ((0 + 1) < r17) goto label_0x3ea3f8;
    r23 = [(id)r16 countByEnumeratingWithState:&local_0x1b0 objects:(v29 - 0x100) count:16];
    if (r23) goto label_0x3ea3f4;
    r24 = [self posts];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x130 objects:&local_0x3d0 count:16];
    if (!r25) goto label_0x3ea654;

label_0x3ea4cc: ;

label_0x3ea4d0: ;
    if ((*v8) == (*&local_0x1f8[0x10])) goto label_0x3ea4e0;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x3ea4e0: ;
    r27 = [v8[0] authorName];
    r28 = [(id)r27 length];
    if (!r28) goto label_0x3ea634;
    r29 = [v8[0] isFollowed];
    if (!r29) goto label_0x3ea638;
    r30 = [v8[0] isLiving];
    if ((r30 & 1)) goto label_0x3ea524;
    r31 = [v8[0] hasActiveStory];
    if (!r31) goto label_0x3ea638;
    r32 = [DIInsHomeStoryAuthor new];
    r33 = [v8[0] authorUID];
    r34 = [(id)r32 setUid:r33];
    r35 = [v8[0] authorSecUID];
    r36 = [(id)r32 setSecUID:r35];
    r37 = [v8[0] authorName];
    r38 = [(id)r32 setName:r37];
    r39 = [v8[0] authorAvatarURLs];
    r40 = [(id)r32 setAvatarURLs:r39];
    r41 = [v8[0] rawAuthorModel];
    r42 = [(id)r32 setRawUserObj:r41];
    r43 = [v8[0] isLiving];
    r44 = [(id)r32 setIsLiving:r43];
    r45 = [v8[0] rawAuthorModel];
    r46 = hook_or_fn_0x3eb59c(r45, @"roomID", r43);
    if (r46 < 1) goto label_0x3ea608;
    r47 = [NSString stringWithFormat:@"%lld"];
    r48 = [(id)r32 setLiveRoomID:r47];

label_0x3ea608: ;
    r49 = [v8[0] hasActiveStory];
    if (!(r49 & 1)) goto label_0x3ea61c;
    goto label_0x3ea624;
    r50 = [v8[0] isLiving];

label_0x3ea624: ;
    r51 = [(id)r32 setHasStoryRing:v2];
    return (&local_0x1f8[0x10])(&local_0x1f8, r32);
    if ((0 + 1) < r25) goto label_0x3ea4d0;
    r52 = [(id)r24 countByEnumeratingWithState:&local_0x130 objects:&local_0x3d0 count:16];
    if (r52) goto label_0x3ea4cc;
    r53 = [NSMutableArray array];
    r54 = [NSMutableArray array];
    r55 = [NSMutableArray array];
    r56 = [(id)r10 countByEnumeratingWithState:&local_0xf0 objects:&local_0x350 count:16];
    if (!r56) goto label_0x3ea718;

label_0x3ea6bc: ;
    if ((*v8) == (*&local_0x1f8[0x10])) goto label_0x3ea6cc;
    r57 = DY_SDK_CALL(objc_enumerationMutation, r10);

label_0x3ea6cc: ;
    r58 = [v8[0] isLiving];
    if ((r58 & 1)) goto label_0x3ea6f8;
    r59 = [v8[0] hasStoryRing];
    r60 = [((r59 != 0) ? r54 : r55) addObject:v8[0]];
    if ((0 + 1) < r56) goto label_0x3ea6c0;
    r61 = [(id)r10 countByEnumeratingWithState:&local_0xf0 objects:&local_0x350 count:16];
    if (r61) goto label_0x3ea6bc;
    r62 = [NSArray arrayWithObjects:&local_0x2b8 count:3];
    r63 = [(id)r62 countByEnumeratingWithState:&local_0xb0 objects:&local_0x2d0 count:16];
    if (!r63) goto label_0x3ea82c;

label_0x3ea764: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x3ea774;
    r64 = DY_SDK_CALL(objc_enumerationMutation, r62);

label_0x3ea774: ;
    r65 = [v8[0] countByEnumeratingWithState:&local_0x70 objects:&local_0x238 count:16];
    if (!r65) goto label_0x3ea7e8;

label_0x3ea7a0: ;
    if ((*v8) == (*v8)) goto label_0x3ea7b0;
    r66 = DY_SDK_CALL(objc_enumerationMutation, v8[0]);

label_0x3ea7b0: ;
    r67 = [(id)r1 addObject:v8[0]];
    r68 = [(id)r1 count];
    if (r68 hi 27) goto label_0x3ea820;
    if ((0 + 1) < r65) goto label_0x3ea7a4;
    r69 = [v8[0] countByEnumeratingWithState:&local_0x70 objects:&local_0x238 count:16];
    if (r69) goto label_0x3ea7a0;
    if ((r69 + 1) < v8) goto label_0x3ea768;
    r70 = [(id)r62 countByEnumeratingWithState:&local_0xb0 objects:&local_0x2d0 count:16];
    if (r70) goto label_0x3ea764;
    goto label_0x3ea82c;
    if ((*stack_chk_guard) != v8) goto label_0x3ea888;
    return r1;

label_0x3ea888: ;

label_0x3ea478: ;
label_0x3ea498: ;
label_0x3ea524: ;
label_0x3ea61c: ;
label_0x3ea634: ;
label_0x3ea638: ;
label_0x3ea654: ;
label_0x3ea6c0: ;
label_0x3ea6f8: ;
label_0x3ea718: ;
label_0x3ea768: ;
label_0x3ea7a4: ;
label_0x3ea7e8: ;
label_0x3ea820: ;
label_0x3ea82c: ;
    return (id)DYVal();
}

// [0x3ea88c..0x3ea890]
- (id)posts {
    return self->_posts;
}

// [0x3ea890..0x3ea894]
- (id)skylightFriends {
    return self->_skylightFriends;
}

// [0x3ea894..0x3ea898]
- (id)followingFriends {
    return self->_followingFriends;
}

// [0x3ea898..0x3ea89c]
- (id)concernAuthors {
    return self->_concernAuthors;
}

// [0x3ea89c..0x3ea8a0]
- (NSInteger)activeSource {
    return self->_activeSource;
}

// [0x3ea8a0..0x3ea8a4]
- (void)setActiveSource:(NSInteger)activeSource {
    self->_activeSource = activeSource;
    return;
}

// [0x3ea8a4..0x3ea8a8]
- (id)activeDataController {
    return self->_activeDataController;
}

// [0x3ea8a8..0x3ea8c4]
- (void)setActiveDataController:(id)activeDataController {
    self->_activeDataController = activeDataController;
    return;
}

// [0x3ea8c4..0x3ea8d8]
- (id)skylightListView {
    return self->_skylightListView;
}

// [0x3ea8d8..0x3ea8dc]
- (void)setSkylightListView:(id)skylightListView {
    self->_skylightListView = skylightListView;
    return;
}

// [0x3ea8dc..0x3ea8e0]
- (id)dailyPublishBizVM {
    return self->_dailyPublishBizVM;
}

// [0x3ea8e0..0x3ea8fc]
- (void)setDailyPublishBizVM:(id)dailyPublishBizVM {
    self->_dailyPublishBizVM = dailyPublishBizVM;
    return;
}

// [0x3ea8fc..0x3ea910]
- (id)nativeSkylightAddBtn {
    return self->_nativeSkylightAddBtn;
}

// [0x3ea910..0x3ea914]
- (void)setNativeSkylightAddBtn:(id)nativeSkylightAddBtn {
    self->_nativeSkylightAddBtn = nativeSkylightAddBtn;
    return;
}

// [0x3ea914..0x3ea928]
- (id)nativeSkylightCV {
    return self->_nativeSkylightCV;
}

// [0x3ea928..0x3ea92c]
- (void)setNativeSkylightCV:(id)nativeSkylightCV {
    self->_nativeSkylightCV = nativeSkylightCV;
    return;
}

// [0x3ea92c..0x3ea930]
- (id /* block */)onPostsUpdated {
    return self->_onPostsUpdated;
}

// [0x3ea930..0x3ea934]
- (void)setOnPostsUpdated:(id /* block */)onPostsUpdated {
    self->_onPostsUpdated = onPostsUpdated;
    return;
}

// [0x3ea934..0x3ea938]
- (id /* block */)onStoriesUpdated {
    return self->_onStoriesUpdated;
}

// [0x3ea938..0x3ea93c]
- (void)setOnStoriesUpdated:(id /* block */)onStoriesUpdated {
    self->_onStoriesUpdated = onStoriesUpdated;
    return;
}

// [0x3ea93c..0x3ea99c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x3f37a0..0x3f3804]
+ (id)shared {
    DYVal r1;
    DYVal local_0x8;
    if (g_data_0x88fa30 != -1) goto label_0x3f37f4;

label_0x3f37dc: ;
    return g_data_0x88fa28;

label_0x3f37f4: ;
    r1 = DY_SDK_CALL(dispatch_once, 0x88fa30, &local_0x8);
    goto label_0x3f37dc;
    return (id)DYVal();
}

@end
