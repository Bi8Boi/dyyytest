// ============================================================================
//  DY778RadarRequest.mm
//  Subsystem : DY778 / Radar
//  Hierarchy : DY778RadarRequest : NSObject
//  Layout    : Binary Class @ 0x886538 | Instance Size: 96 bytes
//  Members   : 11 ivars, 11 properties, 23 methods, 29 helper/hook funcs
//  Pref Keys : DYInsFilterAd, DYInsFilterAuthors, DYInsFilterKeywords, DYInsFilterLive, DYInsFilterLongVideo, DYInsFilterLowDigg, DYInsFilterPaid, DYInsFilterPhoto (+2 more)
//  Class Refs: AWEAwemeModel, NSArray, NSCharacterSet, NSDictionary, NSError, NSInvocation, NSMutableArray, NSMutableDictionary (+4 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x311b60..0x311c14] // Refs: NSNumber
DYVal hook_or_fn_0x311b60(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v2;
    r1 = hook_or_fn_0x311474(arg0, arg1, arg2, arg3);
    if ((r1 - 1) > 5) goto label_0x311c00;
    return ((0x311ba0 + (DYVal(0x5c2331)[(r1 - 1)] << 2)))(r1, arg1, arg2, arg3);
    r2 = DYMsg(arg0, arg1, arg2);
    goto label_0x311bb8;
    r3 = DYMsg(arg0, arg1, arg2);

label_0x311bb8: ;
    return (r3 != 0);
    r4 = DYMsg(arg0, (r3 != 0), v2);
    r5 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5);
    if (!(r6 & 1)) goto label_0x311c08;
    r7 = DYMsg(r4, @selector(boolValue));
    goto label_0x311c0c;
    r8 = DYMsg(arg0, r7, v2);
    goto label_0x311bbc;

label_0x311c00: ;
    goto label_0x311bbc;

label_0x311c08: ;
    goto label_0x311bbc;

label_0x311bbc: ;
label_0x311c0c: ;
    return (DYVal)DYVal();
}

// [0x311c14..0x311d80] // Refs: NSArray, NSMutableArray
DYVal hook_or_fn_0x311c14(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal v30;
    if (!arg0) goto label_0x311d74;
    if ((g_data_0x88be8c & 1)) goto label_0x311d74;
    r1 = hook_or_fn_0x310b80(arg0, v30, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x311d70;
    r3 = hook_or_fn_0x311684(arg0, v30, arg2, arg3);
    if (!r3) goto label_0x311d70;
    g_data_0x88be8c = 1;
    r4 = hook_or_fn_0x310f80(arg0, @selector(dataSource), arg2, arg3);
    r5 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, r4, r5, arg2, arg3);
    if (!(r6 & 1)) goto label_0x311ce8;
    r7 = hook_or_fn_0x311d80(r4, r1, arg2, arg3);
    if (!r7) goto label_0x311ce4;
    r8 = DYMsg(objc_getClass("NSMutableArray"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, r4, r8, arg2, arg3);
    if (!(r9 & 1)) goto label_0x311ccc;
    r10 = DYMsg(r4, @selector(setArray:), r7);
    goto label_0x311ce4;

label_0x311ccc: ;
    r11 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setDataSource:));
    if (!(r11 & 1)) goto label_0x311ce4;
    r12 = DYMsg(arg0, @selector(setDataSource:), r7);

label_0x311ce8: ;
    r13 = hook_or_fn_0x310f80(arg0, @selector(filteredDataSource));
    r14 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r15 = DYCallSDK(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x311d64;
    r16 = hook_or_fn_0x311d80(r13, r1);
    if (!r16) goto label_0x311d60;
    r17 = DYMsg(objc_getClass("NSMutableArray"), @selector(class));
    r18 = DYCallSDK(objc_opt_isKindOfClass, r13, r17);
    if (!(r18 & 1)) goto label_0x311d48;
    r19 = DYMsg(r13, @selector(setArray:), r16);
    goto label_0x311d60;

label_0x311d48: ;
    r20 = DYCallSDK(objc_opt_respondsToSelector, arg0, @selector(setFilteredDataSource:));
    if (!(r20 & 1)) goto label_0x311d60;
    r21 = DYMsg(arg0, @selector(setFilteredDataSource:), r16);

label_0x311d64: ;
    g_data_0x88be8c = 0;

label_0x311d74: ;
    return arg0;

label_0x311ce4: ;
label_0x311d60: ;
label_0x311d70: ;
    return (DYVal)DYVal();
}

// [0x311d80..0x311d88]
DYVal hook_or_fn_0x311d80(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x311d88(arg0, arg1, 0, arg3);
}

// [0x311d88..0x311fd0] // Refs: NSArray, NSMutableArray
DYVal hook_or_fn_0x311d88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal local_0x0, local_0x40, local_0x80;
    DYVal stack_chk_guard, v29, v30, v8;
    double d0 = 0.0;
    if (!arg1) goto label_0x311e10;
    r1 = DYMsg(arg1, @selector(anyEnabled));
    if (!r1) goto label_0x311e10;
    r2 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, v30);
    if (!(r3 & 1)) goto label_0x311e10;
    r4 = DYMsg(arg0, @selector(count));
    if (!r4) goto label_0x311e10;
    if (!arg2) goto label_0x311e04;
    if (0 > 0.0) goto label_0x311de8;
    r5 = DYCallSDK(CACurrentMediaTime, r4, r2, arg2, v30);
    g_data_0x88bbd8 = 0;

label_0x311de8: ;
    r6 = DYCallSDK(CACurrentMediaTime);
    if ((d0 - 0) > 5) goto label_0x311e04;
    goto label_0x311e34;
    r7 = DYMsg(arg0, @selector(count));
    if (r7 >= 2) goto label_0x311e30;

label_0x311e10: ;
    if (stack_chk_guard != v8) goto label_0x311fcc;
    return 0;

label_0x311e30: ;

label_0x311e34: ;
    r8 = DYMsg(arg0, @selector(count));
    r9 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r8);
    r10 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (!r10) goto label_0x311f6c;

label_0x311e74: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x311e84;
    r11 = DYCallSDK(objc_enumerationMutation, arg0);

label_0x311e84: ;
    r12 = hook_or_fn_0x311fd0(v8[0], arg1);
    if (!(r12 & 1)) goto label_0x311ea0;
    goto label_0x311ea4;
    r13 = DYMsg(r9, @selector(addObject:), v8[0]);
    if ((0 + 1) < r10) goto label_0x311e78;
    r14 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x40, (v29 - 0xe0), 16);
    if (r14) goto label_0x311e74;
    if (!(1 & 1)) goto label_0x311f74;
    if ((0 & 1)) goto label_0x311fbc;
    r15 = DYMsg(r9, @selector(count));
    if (r15) goto label_0x311fbc;
    r16 = DYMsg(arg0, @selector(firstObject));
    if (!r16) goto label_0x311fbc;
    r17 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (!r17) goto label_0x311f64;

label_0x311f04: ;
    if (@selector(searchChanged) == (*DYVal(v8))) goto label_0x311f20;
    r18 = DYCallSDK(objc_enumerationMutation, arg0);
    r19 = hook_or_fn_0x311b60(@selector(searchChanged)[0], @selector(isAds));
    if ((r19 & 1)) goto label_0x311f4c;
    r20 = hook_or_fn_0x311b60(@selector(searchChanged)[0], @selector(isAd));
    if ((r20 & 1)) goto label_0x311f4c;
    r21 = hook_or_fn_0x311820(@selector(searchChanged)[0], 0, 0);
    if (!r21) goto label_0x311f7c;
    if ((0 + 1) < r17) goto label_0x311f14;
    r22 = DYMsg(arg0, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x80, 16);
    if (r22) goto label_0x311f04;
    goto label_0x311f94;
    goto label_0x311fc4;

label_0x311f74: ;
    goto label_0x311fc4;
    if (!@selector(searchChanged)[0]) goto label_0x311f94;
    goto label_0x311fac;

label_0x311f94: ;
    r23 = DYMsg(arg0, @selector(firstObject));
    r24 = DYMsg(r9, @selector(addObject:), r23);
    if (!1) goto label_0x311fb8;
    goto label_0x311e14;

label_0x311fcc: ;

label_0x311e04: ;
label_0x311e14: ;
label_0x311e78: ;
label_0x311ea0: ;
label_0x311ea4: ;
label_0x311f14: ;
label_0x311f20: ;
label_0x311f4c: ;
label_0x311f64: ;
label_0x311f6c: ;
label_0x311f7c: ;
label_0x311fac: ;
label_0x311fb8: ;
label_0x311fbc: ;
label_0x311fc4: ;
    return (DYVal)DYVal();
}

// [0x311fd0..0x312938] // Refs: AWEAwemeModel, NSArray, NSString
DYVal hook_or_fn_0x311fd0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104;
    DYVal local_0x60, local_0xa0, local_0xe0, local_0xe8, local_0xf0;
    DYVal stack_chk_guard, v29, v30, v8, w0;
    if (!arg0) goto label_0x3124c4;
    if (!arg1) goto label_0x3124c4;
    r1 = DYMsg(arg1, @selector(anyEnabled));
    if (!r1) goto label_0x312128;
    if (g_data_0x88bbd0) goto label_0x312030;
    g_data_0x88bbd0 = DYCallSDK(NSClassFromString, @"AWEAwemeModel");
    if (!DYCallSDK(NSClassFromString, @"AWEAwemeModel")) goto label_0x3120a0;
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, DYCallSDK(NSClassFromString, @"AWEAwemeModel"), v30, arg3);
    if ((r2 & 1)) goto label_0x3120a0;
    r3 = hook_or_fn_0x310f80(arg0, @selector(aweme), v30, arg3);
    if (!r3) goto label_0x312060;
    goto label_0x312084;

label_0x312060: ;
    r4 = hook_or_fn_0x310f80(arg0, @selector(awemeModel));
    if (!r4) goto label_0x312124;

label_0x312084: ;
    r5 = DYCallSDK(objc_opt_isKindOfClass, r4, g_data_0x88bbd0);
    if (!(r5 & 1)) goto label_0x312124;

label_0x3120a0: ;
    r6 = DYMsg(arg1, @selector(filterLive));
    if ((r6 & 1)) goto label_0x3120bc;
    r7 = DYMsg(arg1, @selector(filterPhoto));
    if ((r7 & 1)) goto label_0x3120bc;
    r8 = DYMsg(arg1, @selector(filterSpecialCard));
    if (!r8) goto label_0x312130;

label_0x3120bc: ;
    r9 = hook_or_fn_0x311184(r4, @selector(awemeType), &local_0xe8);

label_0x3120d4: ;
    r10 = DYMsg(arg1, @selector(filterAd));
    if (!r10) goto label_0x312158;
    r11 = hook_or_fn_0x311b60(r4, @selector(isAds));
    if ((r11 & 1)) goto label_0x3124c0;
    r12 = hook_or_fn_0x311b60(r4, @selector(isAd));
    if ((r12 & 1)) goto label_0x3124c0;
    r13 = hook_or_fn_0x310f80(r4, @selector(rawAdData));
    if (!r13) goto label_0x312138;

label_0x31211c: ;
    goto label_0x3124c0;

label_0x312128: ;
    goto label_0x3124c4;

label_0x312130: ;
    goto label_0x3120d4;

label_0x312138: ;
    r14 = hook_or_fn_0x310f80(r4, @selector(adInfo));
    if (r14) goto label_0x3124c0;
    r15 = DYMsg(arg1, @selector(filterLive));
    if (!r15) goto label_0x312170;
    r16 = hook_or_fn_0x311820(r4, 0, 0);
    if ((r16 & 1)) goto label_0x3124c0;

label_0x312170: ;
    r17 = DYMsg(arg1, @selector(filterShopping));
    if (!r17) goto label_0x312230;
    r18 = hook_or_fn_0x311b60(r4, @selector(hasGoodsStrictly));
    if ((r18 & 1)) goto label_0x3124c0;
    r19 = hook_or_fn_0x311b60(r4, @selector(isEcomCart));
    if ((r19 & 1)) goto label_0x3124c0;
    r20 = hook_or_fn_0x311b60(r4, @selector(shouldShowShoppingCartAnchor));
    if ((r20 & 1)) goto label_0x3124c0;
    r21 = hook_or_fn_0x310f80(r4, @selector(simplePromotion));
    if (r21) goto label_0x3124c0;
    r22 = hook_or_fn_0x311184(r4, @selector(goodsCount), &local_0xe0);
    if (!r22) goto label_0x3121f4;
    if (0 >= 1) goto label_0x3124c0;

label_0x3121f4: ;
    r23 = hook_or_fn_0x310f80(r4, @selector(goodsList));
    r24 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r25 = DYCallSDK(objc_opt_isKindOfClass, r23, r24);
    if (!(r25 & 1)) goto label_0x31222c;
    r26 = DYMsg(r23, @selector(count));
    if (!r26) goto label_0x31222c;
    goto label_0x31211c;
    r27 = DYMsg(arg1, @selector(filterPhoto));
    if (!r27) goto label_0x312278;
    if ((((0 != 0x44) ? DYVal(0 ) : DYVal(0)) & 1)) goto label_0x3124c0;
    r28 = hook_or_fn_0x311b60(r4, @selector(isNewTextMode));
    if ((r28 & 1)) goto label_0x3124c0;
    r29 = hook_or_fn_0x311b60(r4, @selector(isImageAlbum));
    if ((r29 & 1)) goto label_0x3124c0;
    r30 = hook_or_fn_0x311b60(r4, @selector(isPhoto));
    if ((r30 & 1)) goto label_0x3124c0;
    r31 = DYMsg(arg1, @selector(filterSpecialCard));
    if (!r31) goto label_0x312324;
    r32 = hook_or_fn_0x311b60(r4, @selector(isSpecialCard));
    if ((r32 & 1)) goto label_0x3124c0;
    r33 = hook_or_fn_0x311b60(r4, @selector(isDeepQACard));
    if ((r33 & 1)) goto label_0x3124c0;
    r34 = hook_or_fn_0x311b60(r4, @selector(isFollowRecommendCardModelForAlreadyLogin));
    if ((r34 & 1)) goto label_0x3124c0;
    r35 = hook_or_fn_0x311b60(r4, @selector(isInsertCard));
    if ((r35 & 1)) goto label_0x3124c0;
    r36 = hook_or_fn_0x310f80(r4, @selector(feedCardTemplate));
    if (r36) goto label_0x31211c;
    r37 = hook_or_fn_0x310f80(r4, @selector(hotSpotLynxCardModel));
    if (r37) goto label_0x31211c;
    r38 = hook_or_fn_0x310f80(r4, @selector(friendRecommendCard));
    if (r38) goto label_0x31211c;
    if ((((0 != 0xa2) ? DYVal(0 ) : DYVal(0)) & 1)) goto label_0x3124c0;

label_0x312324: ;
    r39 = DYMsg(arg1, @selector(filterPaid));
    if (!r39) goto label_0x31239c;
    r40 = hook_or_fn_0x311b60(r4, @selector(isPaymentVideo));
    if ((r40 & 1)) goto label_0x3124c0;
    r41 = hook_or_fn_0x311b60(r4, @selector(isPaidLive));
    if ((r41 & 1)) goto label_0x3124c0;
    r42 = hook_or_fn_0x311b60(r4, @selector(isSeriesAweme));
    if ((r42 & 1)) goto label_0x3124c0;
    r43 = hook_or_fn_0x310f80(r4, @selector(seriesInfo));
    if (r43) goto label_0x31211c;
    r44 = hook_or_fn_0x310f80(r4, @selector(paymentChargeInfo));
    if (r44) goto label_0x3124c0;
    r45 = DYMsg(arg1, @selector(minDigg));
    if (r45 < 1) goto label_0x312420;
    r46 = hook_or_fn_0x310f80(r4, @selector(statistics));
    if (!r46) goto label_0x3123ec;
    r47 = hook_or_fn_0x311184(r46, @selector(diggCount), &local_0xe0);
    if (!(r47 & 1)) goto label_0x3123ec;
    goto label_0x3123f8;

label_0x3123ec: ;
    r48 = hook_or_fn_0x311184(r4, @selector(diggCount), &local_0xe0);

label_0x3123f8: ;
    if (!w0) goto label_0x31241c;
    if (0 < 1) goto label_0x31241c;
    r49 = DYMsg(arg1, @selector(minDigg));
    if (0 >= r49) goto label_0x31241c;
    goto label_0x31211c;
    r50 = DYMsg(arg1, @selector(maxSec));
    if (r50 < 1) goto label_0x3124e4;
    r51 = hook_or_fn_0x311184(r4, @selector(duration), &local_0xe0);
    if (!r51) goto label_0x312460;
    if (0 <= 0) goto label_0x312460;
    goto label_0x312498;

label_0x312460: ;
    r52 = hook_or_fn_0x310f80(r4, @selector(video));
    if (!r52) goto label_0x312494;
    r53 = hook_or_fn_0x311184(r52, @selector(duration), &local_0xe0);

label_0x312498: ;
    if (!r53) goto label_0x3124e4;
    if (0 <= 0) goto label_0x3124e4;
    r54 = DYMsg(arg1, @selector(maxSec));
    if (((0 > 0x3e8) ? DYVal(1000 ) : DYVal(0)) <= r54) goto label_0x3124e4;

label_0x3124c0: ;
    if (stack_chk_guard != v8) goto label_0x312934;
    return 1;

label_0x3124e4: ;
    r55 = DYMsg(arg1, @selector(kwTerms));
    r56 = DYMsg(r55, @selector(count));
    if (!r56) goto label_0x3125ec;
    r57 = hook_or_fn_0x310f80(r4, @selector(descriptionString));
    if (!r57) goto label_0x312530;
    goto label_0x312550;

label_0x312530: ;
    r58 = hook_or_fn_0x310f80(r4, @selector(desc));
    r59 = DYMsg(objc_getClass("NSString"), @selector(class));
    r60 = DYCallSDK(objc_opt_isKindOfClass, r58, r59);
    if (!(r60 & 1)) goto label_0x3125e8;
    r61 = DYMsg(r58, @selector(length));
    if (!r61) goto label_0x3125e8;
    r62 = DYMsg(r58, @selector(lowercaseString));
    r63 = DYMsg(arg1, @selector(kwTerms));
    r64 = DYMsg(r63, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (!r64) goto label_0x3125e0;

label_0x3125a4: ;

label_0x3125a8: ;
    if ((*DYVal(v8)) == @selector(searchChanged)) goto label_0x3125b8;
    r65 = DYCallSDK(objc_enumerationMutation, r63);

label_0x3125b8: ;
    r66 = DYMsg(r62, @selector(containsString:), v8[0]);
    if ((r66 & 1)) goto label_0x3128bc;
    if ((0 + 1) < r64) goto label_0x3125a8;
    r67 = DYMsg(r63, @selector(countByEnumeratingWithState:objects:count:), &local_0xa0, (v29 - 0xe0), 16);
    if (r67) goto label_0x3125a4;

label_0x3125e0: ;
    goto label_0x3128c4;

label_0x3125ec: ;

label_0x3125f0: ;
    r68 = DYMsg(arg1, @selector(authorTerms));
    r69 = DYMsg(r68, @selector(count));
    if (!r69) goto label_0x312128;
    r70 = hook_or_fn_0x310f80(r4, @selector(author));
    if (!r70) goto label_0x312128;
    r71 = hook_or_fn_0x310f80(r70, @selector(nickname));
    r72 = hook_or_fn_0x310f80(r70, @selector(customID));
    r73 = hook_or_fn_0x310f80(r70, @selector(uniqueIDForShow));
    r74 = hook_or_fn_0x310f80(r70, @selector(uniqueID));
    r75 = hook_or_fn_0x310f80(r70, @selector(shortID));
    r76 = DYMsg(objc_getClass("NSString"), @selector(class));
    r77 = DYCallSDK(objc_opt_isKindOfClass, r71, r76);
    if (!(r77 & 1)) goto label_0x3126e0;
    r78 = DYMsg(r71, @selector(lowercaseString));
    goto label_0x3126e8;

label_0x3126e0: ;
    r79 = DYMsg(objc_getClass("NSString"), @selector(class));
    r80 = DYCallSDK(objc_opt_isKindOfClass, r72, r79);
    if (!(r80 & 1)) goto label_0x312720;
    r81 = DYMsg(r72, @selector(lowercaseString));
    goto label_0x312728;

label_0x312728: ;
    r82 = DYMsg(objc_getClass("NSString"), @selector(class));
    r83 = DYCallSDK(objc_opt_isKindOfClass, r73, r82);
    if (!(r83 & 1)) goto label_0x312754;
    r84 = DYMsg(r73, @selector(lowercaseString));
    goto label_0x31275c;

label_0x312754: ;

label_0x31275c: ;
    r85 = DYMsg(objc_getClass("NSString"), @selector(class));
    r86 = DYCallSDK(objc_opt_isKindOfClass, r74, r85);
    if (!(r86 & 1)) goto label_0x312790;
    r87 = DYMsg(r74, @selector(lowercaseString));
    goto label_0x312798;
    r88 = DYMsg(objc_getClass("NSString"), @selector(class));
    r89 = DYCallSDK(objc_opt_isKindOfClass, r75, r88);
    if (!(r89 & 1)) goto label_0x3127d0;
    r90 = DYMsg(r75, @selector(lowercaseString));
    goto label_0x3127d8;

label_0x3127d0: ;
    r91 = DYMsg(arg1, @selector(authorTerms));
    r92 = DYMsg(r91, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xf0, 16);
    if (!r92) goto label_0x3128a4;

label_0x312804: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x312814;
    r93 = DYCallSDK(objc_enumerationMutation, r91);

label_0x312814: ;
    r94 = DYMsg(@"", @selector(length));
    if (!r94) goto label_0x312834;
    r95 = DYMsg(@"", @selector(containsString:), v8[0]);
    if ((r95 & 1)) goto label_0x3128d8;

label_0x312834: ;
    r96 = DYMsg(@"", @selector(length));
    if (!r96) goto label_0x31284c;
    r97 = DYMsg(@"", @selector(containsString:), v8[0]);
    if ((r97 & 1)) goto label_0x3128ac;

label_0x31284c: ;
    r98 = DYMsg(@"", @selector(length));
    if (!r98) goto label_0x312860;
    r99 = DYMsg(@"", @selector(containsString:), v8[0]);
    if ((r99 & 1)) goto label_0x312924;

label_0x312860: ;
    r100 = DYMsg(@"", @selector(length));
    if (!r100) goto label_0x312874;
    r101 = DYMsg(@"", @selector(containsString:), v8[0]);
    if ((r101 & 1)) goto label_0x3128ac;
    r102 = DYMsg(@"", @selector(length));
    if (!r102) goto label_0x312884;
    r103 = DYMsg(@"", @selector(containsString:), v8[0]);
    if ((r103 & 1)) goto label_0x3128ac;
    if ((0 + 1) < r92) goto label_0x312808;
    r104 = DYMsg(r91, @selector(countByEnumeratingWithState:objects:count:), &local_0x60, &local_0xf0, 16);
    if (r104) goto label_0x312804;
    goto label_0x3128b0;

label_0x3128a4: ;
    goto label_0x3128ec;

label_0x3128b0: ;
    goto label_0x3128e8;

label_0x3128bc: ;
    if (!0) goto label_0x3124c4;
    goto label_0x3125f0;

label_0x3128e8: ;
    if (0) goto label_0x312128;
    goto label_0x3124c4;
    goto label_0x3128ec;

label_0x312934: ;

label_0x312030: ;
label_0x312124: ;
label_0x312158: ;
label_0x31222c: ;
label_0x312230: ;
label_0x312278: ;
label_0x31239c: ;
label_0x31241c: ;
label_0x312420: ;
label_0x312494: ;
label_0x3124c4: ;
label_0x312550: ;
label_0x3125e8: ;
label_0x3126e8: ;
label_0x312720: ;
label_0x312790: ;
label_0x312798: ;
label_0x3127d8: ;
label_0x312808: ;
label_0x312874: ;
label_0x312884: ;
label_0x3128ac: ;
label_0x3128c4: ;
label_0x3128d8: ;
label_0x3128ec: ;
label_0x312924: ;
    return (DYVal)DYVal();
}

// [0x312938..0x3129e4] // Refs: NSArray
DYVal hook_or_fn_0x312938(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x310b80(arg2, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x3129b0;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg1, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x3129b0;
    r5 = hook_or_fn_0x311d88(arg1, r1, 1, arg3);
    if (!r5) goto label_0x3129ac;
    r6 = DYMsg(r5, @selector(copy));
    r7 = hook_or_fn_0x311c14(*(arg0 + 0x28), r1, 1, arg3);
    if (!arg0[0x20]) goto label_0x3129cc;
    return (arg0[0x20][0x10])(arg0[0x20], r6, arg2, arg3);
    return arg1;

label_0x3129ac: ;
label_0x3129b0: ;
label_0x3129cc: ;
    return (DYVal)DYVal();
}

// [0x3129e4..0x312a90] // Refs: NSArray
DYVal hook_or_fn_0x3129e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = hook_or_fn_0x310b80(arg2, arg1, arg2, arg3);
    r2 = DYMsg(r1, @selector(anyEnabled));
    if (!r2) goto label_0x312a5c;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg1, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x312a5c;
    r5 = hook_or_fn_0x311d88(arg1, r1, 1, arg3);
    if (!r5) goto label_0x312a58;
    r6 = DYMsg(r5, @selector(copy));
    r7 = hook_or_fn_0x311c14(*(arg0 + 0x28), r1, 1, arg3);
    if (!arg0[0x20]) goto label_0x312a78;
    return (arg0[0x20][0x10])(arg0[0x20], r6, arg2, arg3);
    return arg1;

label_0x312a58: ;
label_0x312a5c: ;
label_0x312a78: ;
    return (DYVal)DYVal();
}

// [0x312a90..0x312aac] // GlobalBlock struct @ 0x747308 | Keys: DYInsFilterAuthors
DYVal __global_block_invoke_0x312a90(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2fec(@"DYInsFilterAuthors", @"屏蔽指定作者", @"输入作者昵称或抖音号，逗号/空格分隔", arg3);
}

// [0x312aac..0x312ac8] // GlobalBlock struct @ 0x7472e8 | Keys: DYInsFilterKeywords
DYVal __global_block_invoke_0x312aac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c2fec(@"DYInsFilterKeywords", @"文案关键词屏蔽", @"多个关键词用逗号或空格分隔", arg3);
}

// [0x312ac8..0x312ae4] // GlobalBlock struct @ 0x7472c8 | Keys: DYInsFilterLongVideo
DYVal __global_block_invoke_0x312ac8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsFilterLongVideo", @"超长视频过滤", @[@"关闭", @"超过 1 分钟", @"超过 3 分钟", @"超过 5 分钟"], arg3);
}

// [0x312ae4..0x312b00] // GlobalBlock struct @ 0x7472a8 | Keys: DYInsFilterLowDigg
DYVal __global_block_invoke_0x312ae4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c37e0(@"DYInsFilterLowDigg", @"低赞视频过滤", @[@"关闭", @"低于 100 赞", @"低于 500 赞", @"低于 1千赞", @"低于 5千赞", @"低于 1万赞"], arg3);
}

// [0x312b00..0x312b1c] // GlobalBlock struct @ 0x747288 | Keys: DYInsFilterPaid
DYVal __global_block_invoke_0x312b00(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsFilterPaid", @"过滤付费与短剧", @"自动跳过付费视频、付费直播及连载短剧", arg3);
}

// [0x312b1c..0x312b38] // GlobalBlock struct @ 0x747268 | Keys: DYInsFilterSpecialCard
DYVal __global_block_invoke_0x312b1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsFilterSpecialCard", @"过滤调研与推荐卡片", @"自动跳过问卷调研、好友推荐及活动插入卡片", arg3);
}

// [0x312b38..0x312b54] // GlobalBlock struct @ 0x747248 | Keys: DYInsFilterPhoto
DYVal __global_block_invoke_0x312b38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsFilterPhoto", @"过滤图文作品", @"自动跳过图文轮播内容，仅保留视频", arg3);
}

// [0x312b54..0x312b70] // GlobalBlock struct @ 0x747228 | Keys: DYInsFilterShopping
DYVal __global_block_invoke_0x312b54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsFilterShopping", @"过滤电商带货", @"自动跳过挂有商品橱窗或小黄车的带货视频", arg3);
}

// [0x312b70..0x312b8c] // GlobalBlock struct @ 0x747208 | Keys: DYInsFilterLive
DYVal __global_block_invoke_0x312b70(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsFilterLive", @"过滤直播间", @"自动跳过推荐流中插入的直播间卡片", arg3);
}

// [0x312b8c..0x312ba8] // GlobalBlock struct @ 0x7471e8 | Keys: DYInsFilterAd
DYVal __global_block_invoke_0x312b8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsFilterAd", @"过滤广告推广", @"自动跳过推荐流中的商业广告与推广视频", arg3);
}

// [0x312ba8..0x312bd4] // GlobalBlock struct @ 0x7471c8
DYVal __global_block_invoke_0x312ba8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYCallSDK(os_unfair_lock_lock, 0x88bfc4, arg1, arg2, arg3);
    g_data_0x88be8b = 0;
    return DYCallSDK(os_unfair_lock_unlock, 0x88bfc4, arg1, arg2, arg3);
}

// [0x312bd4..0x312ca0] // Refs: NSDictionary, NSNull
DYVal hook_or_fn_0x312bd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!arg0) goto label_0x312c88;
    r1 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (arg0 == r1) goto label_0x312c88;
    r2 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x312c5c;
    r4 = DYMsg(arg0, @selector(objectForKeyedSubscript:), arg1);
    r5 = DYMsg(objc_getClass("NSNull"), @selector(null));
    goto label_0x312c8c;
    r6 = DYCallSDK(NSSelectorFromString, arg1, r2, arg1, arg3);
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, r6, arg1, arg3);
    if (!(r7 & 1)) goto label_0x312c88;
    r8 = DYMsg(arg0, @selector(valueForKey:), arg1);
    goto label_0x312c8c;
    r9 = DYCallSDK(objc_begin_catch, r8, r6, arg1, arg3);
    r10 = DYCallSDK(objc_end_catch, r9, r6, arg1, arg3);

label_0x312c88: ;
    return 0;

label_0x312c5c: ;
label_0x312c8c: ;
    return (DYVal)DYVal();
}

// [0x312ca0..0x312d38]
DYVal hook_or_fn_0x312ca0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v8;
    r1 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x312d08;

label_0x312ccc: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x312cdc;
    r2 = DYCallSDK(objc_enumerationMutation, arg1);

label_0x312cdc: ;
    r3 = hook_or_fn_0x312bd4(arg0, v8[0]);
    if (r3) goto label_0x312d10;
    if ((0 + 1) < r1) goto label_0x312cd0;
    r4 = DYMsg(arg1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x312ccc;

label_0x312d08: ;
    goto label_0x312d14;

label_0x312d10: ;
    if (stack_chk_guard != v8) goto label_0x312d34;
    return v0;

label_0x312d34: ;

label_0x312cd0: ;
label_0x312d14: ;
    return (DYVal)DYVal();
}

// [0x312d38..0x312dd4] // Refs: NSNumber, NSString
DYVal hook_or_fn_0x312d38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x312d8c;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x312d84;
    r5 = DYMsg(arg0, @selector(stringValue));
    goto label_0x312d90;

label_0x312d84: ;
    r6 = DYMsg(@"", @selector(length));
    if (r6 <= 0x2000) goto label_0x312db8;
    r7 = DYMsg(@"", @selector(substringToIndex:), 0x2000);
    goto label_0x312dc0;
    return @"";

label_0x312d8c: ;
label_0x312d90: ;
label_0x312db8: ;
label_0x312dc0: ;
    return (DYVal)DYVal();
}

// [0x312dd4..0x312eb0] // Refs: NSCharacterSet, NSNumber, NSString
DYVal hook_or_fn_0x312dd4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x312e0c;
    r3 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, arg0, r3, arg2, arg3);
    if (!(r4 & 1)) goto label_0x312e9c;

label_0x312e0c: ;
    r5 = hook_or_fn_0x312d38(arg0);
    r6 = DYMsg(r5, @selector(length));
    if (!r6) goto label_0x312e90;
    r7 = DYMsg(r5, @selector(length));
    if (r7 > 16) goto label_0x312e90;
    r8 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789");
    r9 = DYMsg(r8, @selector(invertedSet));
    r10 = DYMsg(r5, @selector(rangeOfCharacterFromSet:), r9);
    if (r10 != 9223372036854775807) goto label_0x312e90;
    r11 = DYMsg(r5, @selector(longLongValue));
    if (9223372036854775807) goto label_0x312e90;
    r12 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), r11);
    goto label_0x312e94;

label_0x312e90: ;
    goto label_0x312ea0;

label_0x312e9c: ;
    return 0;

label_0x312e94: ;
label_0x312ea0: ;
    return (DYVal)DYVal();
}

// [0x312eb0..0x312f34] // Refs: NSCharacterSet, NSString
DYVal hook_or_fn_0x312eb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x312ee4;
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x312ee4;
    r4 = DYMsg(arg0, @selector(length));
    if (r4 <= 0x50) goto label_0x312ef8;

label_0x312ee4: ;
    return 0;
    r5 = DYMsg(objc_getClass("NSCharacterSet"), @selector(characterSetWithCharactersInString:), @"0123456789");
    r6 = DYMsg(r5, @selector(invertedSet));
    r7 = DYMsg(arg0, @selector(rangeOfCharacterFromSet:), r6);
    goto label_0x312ee8;

label_0x312ee8: ;
label_0x312ef8: ;
    return (DYVal)DYVal();
}

// [0x312f34..0x312f84]
DYVal hook_or_fn_0x312f34(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    if (!arg0) goto label_0x312f68;
    r1 = DYMsg(arg0, @selector(setValue:forKey:), arg2, arg1);
    goto label_0x312f6c;
    r2 = DYCallSDK(objc_begin_catch, r1, arg1, arg2, arg1);
    r3 = DYCallSDK(objc_end_catch, r2, arg1, arg2, arg1);

label_0x312f68: ;
    return 0;

label_0x312f6c: ;
    return (DYVal)DYVal();
}

// [0x312f84..0x31301c]
DYVal hook_or_fn_0x312f84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, arg3);
    r2 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    if (!r2) goto label_0x312ffc;
    r3 = DYMsg(r2, @selector(numberOfArguments));
    r4 = DYCallSDK(strlen, arg3, arg1, r1, arg3);
    if (r3 != (r4 + 2)) goto label_0x312ffc;
    r5 = DYMsg(r2, @selector(methodReturnType));
    r6 = DYCallSDK(strchr, arg2, (*DYVal(r5)), r1, arg3);
    if (!r6) goto label_0x312ffc;

label_0x312fe4: ;
    if (!arg3[0]) goto label_0x313014;
    r7 = DYMsg(r2, @selector(getArgumentTypeAtIndex:), (0 + 2));
    if ((*DYVal(r7)) == arg3[0]) goto label_0x312fe4;

label_0x312ffc: ;
    return 0;

label_0x313014: ;
    goto label_0x313000;

label_0x313000: ;
    return (DYVal)DYVal();
}

// [0x31301c..0x313370] // Refs: NSInvocation, NSNull, NSNumber
DYVal hook_or_fn_0x31301c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43;
    DYVal local_0x8;
    DYVal v30, w1;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, v30);
    if (!arg0) goto label_0x3131d8;
    r2 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x3131d8;
    r3 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    if (!r3) goto label_0x31334c;
    r4 = DYMsg(r3, @selector(numberOfArguments));
    r5 = DYMsg(arg2, @selector(count));
    if (r4 != (r5 + 2)) goto label_0x31334c;
    r6 = DYMsg(objc_getClass("NSInvocation"), @selector(invocationWithMethodSignature:), r3);
    r7 = DYMsg(r6, @selector(setTarget:), arg0);
    r8 = DYMsg(r6, @selector(setSelector:), r1);
    r9 = DYMsg(arg2, @selector(count));
    if (0 >= r9) goto label_0x3131e0;
    r10 = DYMsg(arg2, @selector(objectAtIndexedSubscript:), 0);
    r11 = DYMsg(objc_getClass("NSNull"), @selector(null));
    if (r10 == r11) goto label_0x3130f8;
    r12 = DYMsg(arg2, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x3130fc;

label_0x3130f8: ;
    r13 = DYMsg(r3, @selector(getArgumentTypeAtIndex:), (0 + 2));
    if ((*DYVal(r13)) == 35) goto label_0x313174;
    if ((*DYVal(r13)) == 64) goto label_0x313174;
    if ((*DYVal(r13)) == 0x42) goto label_0x313164;
    if ((*DYVal(r13)) == 0x49) goto label_0x3131bc;
    if ((*DYVal(r13)) == 0x51) goto label_0x313188;
    if ((*DYVal(r13)) == 0x63) goto label_0x313164;
    if ((*DYVal(r13)) == 0x64) goto label_0x313198;
    if ((*DYVal(r13)) == 0x69) goto label_0x3131a8;
    if ((*DYVal(r13)) != 0x71) goto label_0x3132ec;
    r14 = DYMsg(0, @selector(longLongValue));
    r15 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x3131cc;
    r16 = DYMsg(0, @selector(boolValue));
    r17 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x3131cc;
    r18 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x3131cc;
    r19 = DYMsg(0, @selector(unsignedLongLongValue));
    r20 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x3131cc;
    r21 = DYMsg(0, @selector(doubleValue));
    r22 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x3131cc;

label_0x3131a8: ;
    r23 = DYMsg(0, @selector(intValue));
    r24 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x3131cc;

label_0x3131bc: ;
    r25 = DYMsg(0, @selector(unsignedIntValue));
    r26 = DYMsg(r6, @selector(setArgument:atIndex:), &local_0x8, (0 + 2));
    goto label_0x3130a8;

label_0x3131d8: ;
    goto label_0x313354;

label_0x3131e0: ;
    r27 = DYMsg(r6, @selector(retainArguments));
    r28 = DYMsg(r6, @selector(invoke));
    r29 = DYMsg(r3, @selector(methodReturnType));
    if ((*DYVal(r29)) == 35) goto label_0x313234;
    if ((*DYVal(r29)) == 0x71) goto label_0x3132a8;
    if ((*DYVal(r29)) == 0x42) goto label_0x313248;
    if ((*DYVal(r29)) == 0x49) goto label_0x3132c8;
    if ((*DYVal(r29)) == 0x51) goto label_0x313268;
    if ((*DYVal(r29)) == 0x63) goto label_0x313248;
    if ((*DYVal(r29)) == 0x69) goto label_0x313288;
    if ((*DYVal(r29)) != 64) goto label_0x3132f0;

label_0x313234: ;
    r30 = DYMsg(r6, @selector(getReturnValue:), &local_0x8);
    goto label_0x3132f4;

label_0x313248: ;
    r31 = DYMsg(r6, @selector(getReturnValue:), &local_0x8);
    r32 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), 0);
    goto label_0x3132e4;

label_0x313268: ;
    r33 = DYMsg(r6, @selector(getReturnValue:), &local_0x8);
    r34 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), 0);
    goto label_0x3132e4;

label_0x313288: ;
    r35 = DYMsg(r6, @selector(getReturnValue:), &local_0x8);
    r36 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithInt:), 0);
    goto label_0x3132e4;

label_0x3132a8: ;
    r37 = DYMsg(r6, @selector(getReturnValue:), &local_0x8);
    r38 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithLongLong:), 0);
    goto label_0x3132e4;

label_0x3132c8: ;
    r39 = DYMsg(r6, @selector(getReturnValue:), &local_0x8);
    r40 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedInt:), 0);

label_0x3132e4: ;
    goto label_0x3132f4;

label_0x3132f0: ;
    goto label_0x313350;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;
    goto label_0x31333c;

label_0x31333c: ;
    if (w1 != 1) goto label_0x31336c;
    r41 = DYCallSDK(objc_begin_catch);
    r42 = DYCallSDK(objc_end_catch, r41);

label_0x31334c: ;
    return 0;

label_0x31336c: ;
    r43 = __Unwind_Resume();

label_0x3130a8: ;
label_0x3130fc: ;
label_0x313164: ;
label_0x313174: ;
label_0x313188: ;
label_0x313198: ;
label_0x3131cc: ;
label_0x3132ec: ;
label_0x3132f4: ;
label_0x313350: ;
label_0x313354: ;
    return (DYVal)DYVal();
}

// [0x313370..0x313b08] // Refs: NSDictionary, NSMutableArray, NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x313370(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84;
    DYVal local_0x110, local_0x150, local_0x1d0, local_0x250, local_0x2d0, local_0x2f8, local_0x50, local_0x90, local_0xd0;
    DYVal stack_chk_guard, v29, v8;
    r1 = hook_or_fn_0x312ca0(arg0, @[@"user", @"user_info", @"userInfo"], arg2, arg3);
    if (!r1) goto label_0x3133b8;

label_0x3133b8: ;
    r2 = hook_or_fn_0x312ca0(r1, @[@"uid", @"userID"]);
    r3 = hook_or_fn_0x312d38(r2, @[@"uid", @"userID"]);
    r4 = hook_or_fn_0x312eb0(r3, @[@"uid", @"userID"]);
    if (!r4) goto label_0x313400;
    r5 = DYMsg(r3, @selector(isEqualToString:), @"0");
    if (!(r5 & 1)) goto label_0x313408;

label_0x313400: ;
    goto label_0x313ae0;

label_0x313408: ;
    r6 = DYMsg(@[@"unique_id", @"uniqueIDForShow", @"uniqueID", @"userUniqueId", @"customID", @"short_id", @"shortID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xe0), 16);
    if (!r6) goto label_0x3134b8;

label_0x313444: ;

label_0x313448: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x313458;
    r7 = DYCallSDK(objc_enumerationMutation, @[@"unique_id", @"uniqueIDForShow", @"uniqueID", @"userUniqueId", @"customID", @"short_id", @"shortID"]);

label_0x313458: ;
    r8 = hook_or_fn_0x312bd4(r1, v8[0]);
    r9 = hook_or_fn_0x312d38(r8, v8[0]);
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x313494;
    r11 = DYMsg(r9, @selector(isEqualToString:), @"0");
    if (!r11) goto label_0x3134c0;
    if ((0 + 1) < r6) goto label_0x313448;
    r12 = DYMsg(@[@"unique_id", @"uniqueIDForShow", @"uniqueID", @"userUniqueId", @"customID", @"short_id", @"shortID"], @selector(countByEnumeratingWithState:objects:count:), &local_0x110, (v29 - 0xe0), 16);
    if (r12) goto label_0x313444;
    goto label_0x3134c0;

label_0x3134b8: ;
    r13 = DYMsg(@"", @selector(length));
    if (r13 < 0x41) goto label_0x3134e8;
    r14 = DYMsg(@"", @selector(substringToIndex:), 64);

label_0x3134e8: ;
    r15 = hook_or_fn_0x312ca0(r1, @[@"nickname", @"name"]);
    r16 = hook_or_fn_0x312d38(r15, @[@"nickname", @"name"]);
    r17 = DYMsg(r16, @selector(length));
    if (r17 < 0x79) goto label_0x31353c;
    r18 = DYMsg(r16, @selector(substringToIndex:), 120);

label_0x31353c: ;
    r19 = hook_or_fn_0x312ca0(r1, @[@"sec_uid", @"secUserID"]);
    r20 = hook_or_fn_0x312d38(r19, @[@"sec_uid", @"secUserID"]);
    r21 = DYMsg(r18, @selector(length));
    if (r21) goto label_0x3135b8;
    r22 = DYMsg(r14, @selector(length));

label_0x3135b8: ;
    r23 = hook_or_fn_0x312ca0(r1, @[@"avatar_thumb", @"avatarThumb", @"avatarSmallStrUrl", @"avatarURLSmall"]);
    r24 = hook_or_fn_0x313b08(r23, @[@"avatar_thumb", @"avatarThumb", @"avatarSmallStrUrl", @"avatarURLSmall"]);
    r25 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x2f8, &local_0x2d0, 5);
    r26 = DYMsg(r25, @selector(mutableCopy));
    r27 = hook_or_fn_0x312ca0(r1, @[@"alias", @"remark_name", @"remark"], &local_0x2f8, &local_0x2d0);
    r28 = DYMsg(objc_getClass("NSString"), @selector(class));
    r29 = DYCallSDK(objc_opt_isKindOfClass, r27, r28, &local_0x2f8, &local_0x2d0);
    if (!(r29 & 1)) goto label_0x3136a4;
    r30 = DYMsg(r27, @selector(length));
    if (r30 < 0x79) goto label_0x31368c;
    r31 = DYMsg(r27, @selector(substringToIndex:), 120);

label_0x31368c: ;
    r32 = DYMsg(r26, @selector(setObject:forKeyedSubscript:), r31, @"remark");
    if (r30 < 0x79) goto label_0x3136a4;

label_0x3136a4: ;
    r33 = hook_or_fn_0x312bd4(r1, @"signature");
    r34 = DYMsg(objc_getClass("NSString"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, r33, r34);
    if (!(r35 & 1)) goto label_0x3136fc;
    r36 = DYMsg(r33, @selector(length));
    if (r36 > 0x800) goto label_0x3136fc;
    r37 = DYMsg(r33, @selector(copy));
    r38 = DYMsg(r26, @selector(setObject:forKeyedSubscript:), r37, @"signature");

label_0x3136fc: ;
    r39 = DYMsg(@[@"avatar_medium", @"avatarMedium", @"avatar_thumb", @"avatarThumb", @"avatarURLSmall", @"avatarSmallStrUrl", @"avatarStrUrls", @"avatarURLList", @"avatarURL", @"avatarLarger", @"avatar"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x250, 16);
    if (!r39) goto label_0x3137cc;

label_0x31372c: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x31373c;
    r40 = DYCallSDK(objc_enumerationMutation, @[@"avatar_medium", @"avatarMedium", @"avatar_thumb", @"avatarThumb", @"avatarURLSmall", @"avatarSmallStrUrl", @"avatarStrUrls", @"avatarURLList", @"avatarURL", @"avatarLarger", @"avatar"]);

label_0x31373c: ;
    r41 = hook_or_fn_0x312bd4(r1, v8[0]);
    r42 = hook_or_fn_0x313b08(r41, v8[0]);
    r43 = DYMsg(r42, @selector(length));
    if (r43) goto label_0x313790;
    if ((0 + 1) < r39) goto label_0x313730;
    r44 = DYMsg(@[@"avatar_medium", @"avatarMedium", @"avatar_thumb", @"avatarThumb", @"avatarURLSmall", @"avatarSmallStrUrl", @"avatarStrUrls", @"avatarURLList", @"avatarURL", @"avatarLarger", @"avatar"], @selector(countByEnumeratingWithState:objects:count:), &local_0xd0, &local_0x250, 16);
    if (r44) goto label_0x31372c;
    goto label_0x3137cc;
    r45 = hook_or_fn_0x312bd4(r1, v8[0], &local_0xd0, &local_0x250);
    r46 = hook_or_fn_0x313b08(r45, v8[0], &local_0xd0, &local_0x250);
    r47 = DYMsg(r26, @selector(setObject:forKeyedSubscript:), r46, @"avatar");

label_0x3137cc: ;
    r48 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(dictionary));
    r49 = DYMsg(@{@"followers": @[@"follower_count", @"followerCount"], @"following": @[@"following_count", @"followingCount"], @"likes": @[@"favoriting_count", @"favoritingCount"], @"received": @[@"total_favorited", @"favoritedCount"]}, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1d0, 16);
    if (!r49) goto label_0x3138dc;

label_0x313808: ;

label_0x31380c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x313820;
    r50 = DYCallSDK(objc_enumerationMutation, @{@"followers": @[@"follower_count", @"followerCount"], @"following": @[@"following_count", @"followingCount"], @"likes": @[@"favoriting_count", @"favoritingCount"], @"received": @[@"total_favorited", @"favoritedCount"]});

label_0x313820: ;
    r51 = DYMsg(@{@"followers": @[@"follower_count", @"followerCount"], @"following": @[@"following_count", @"followingCount"], @"likes": @[@"favoriting_count", @"favoritingCount"], @"received": @[@"total_favorited", @"favoritedCount"]}, @selector(objectForKeyedSubscript:), v8[0]);
    r52 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (!r52) goto label_0x3138bc;

label_0x313854: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x313864;
    r53 = DYCallSDK(objc_enumerationMutation, r51);

label_0x313864: ;
    r54 = hook_or_fn_0x312bd4(r1, v8[0]);
    r55 = hook_or_fn_0x312dd4(r54, v8[0]);
    if (r55) goto label_0x3138ac;
    if ((0 + 1) < r52) goto label_0x313858;
    r56 = DYMsg(r51, @selector(countByEnumeratingWithState:objects:count:), &local_0x50, &local_0x150, 16);
    if (r56) goto label_0x313854;
    goto label_0x3138bc;

label_0x3138ac: ;
    r57 = DYMsg(r48, @selector(setObject:forKeyedSubscript:), r55, v8[0]);
    if ((0 + 1) < r49) goto label_0x31380c;
    r58 = DYMsg(@{@"followers": @[@"follower_count", @"followerCount"], @"following": @[@"following_count", @"followingCount"], @"likes": @[@"favoriting_count", @"favoritingCount"], @"received": @[@"total_favorited", @"favoritedCount"]}, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0x1d0, 16);
    if (r58) goto label_0x313808;

label_0x3138dc: ;
    r59 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r60 = hook_or_fn_0x312ca0(r1, @[@"hide_total_favorited", @"hideTotalFavorited"]);
    r61 = hook_or_fn_0x312dd4(r60, @[@"hide_total_favorited", @"hideTotalFavorited"]);
    r62 = DYMsg(r61, @selector(boolValue));
    if (!r62) goto label_0x313948;
    r63 = DYMsg(r48, @selector(removeObjectForKey:), @"received");
    r64 = DYMsg(r59, @selector(addObject:), @"received");

label_0x313948: ;
    r65 = DYMsg(r26, @selector(setObject:forKeyedSubscript:), r48, @"counts");
    r66 = hook_or_fn_0x312ca0(r1, @[@"show_favorite_list", @"showFavoriteList"], r48, @"counts");
    r67 = DYMsg(objc_getClass("NSNumber"), @selector(class));
    r68 = DYCallSDK(objc_opt_isKindOfClass, r66, r67, r48, @"counts");
    if (!(r68 & 1)) goto label_0x3139bc;
    r69 = DYMsg(r66, @selector(boolValue));
    r70 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r69);
    r71 = DYMsg(r26, @selector(setObject:forKeyedSubscript:), r70, @"likesVisible");

label_0x3139bc: ;
    r72 = hook_or_fn_0x312ca0(r1, @[@"tab_settings", @"tabSetting"]);
    r73 = hook_or_fn_0x312ca0(r72, @[@"hide_like_tab", @"hideLikeTab"]);
    r74 = hook_or_fn_0x312dd4(r73, @[@"hide_like_tab", @"hideLikeTab"]);
    r75 = DYMsg(r74, @selector(boolValue));
    if (!r75) goto label_0x313a1c;
    r76 = DYMsg(r26, @selector(setObject:forKeyedSubscript:), kCFBooleanFalse, @"likesVisible");

label_0x313a1c: ;
    r77 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"likesVisible");
    if (!r77) goto label_0x313aac;
    r78 = DYMsg(r26, @selector(objectForKeyedSubscript:), @"likesVisible");
    r79 = DYMsg(r78, @selector(boolValue));
    if (!(r79 & 1)) goto label_0x313a68;
    goto label_0x313aac;

label_0x313a68: ;
    r80 = DYMsg(r48, @selector(objectForKeyedSubscript:), @"likes");
    r81 = DYMsg(r80, @selector(longLongValue));
    if (r81) goto label_0x313aac;
    r82 = DYMsg(r48, @selector(removeObjectForKey:), @"likes");
    r83 = DYMsg(r59, @selector(addObject:), @"likes");

label_0x313aac: ;
    r84 = DYMsg(r26, @selector(setObject:forKeyedSubscript:), r59, @"hiddenMetrics");
    if (stack_chk_guard != v8) goto label_0x313b04;
    return r26;

label_0x313b04: ;

label_0x313494: ;
label_0x3134c0: ;
label_0x313730: ;
label_0x313790: ;
label_0x313858: ;
label_0x3138bc: ;
label_0x313ae0: ;
    return (DYVal)DYVal();
}

// [0x313b08..0x313cb0] // Refs: NSArray, NSString, NSURL
DYVal hook_or_fn_0x313b08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSURL"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x313b4c;
    r3 = DYMsg(arg0, @selector(absoluteString));
    r4 = DYMsg(objc_getClass("NSString"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r3, r4, arg2, arg3);
    if (!(r5 & 1)) goto label_0x313bc4;
    r6 = DYMsg(objc_getClass("NSURL"), @selector(URLWithString:), r3);
    r7 = DYMsg(r6, @selector(scheme));
    r8 = DYMsg(r7, @selector(isEqual:), @"https");
    if (!r8) goto label_0x313be4;
    r9 = DYMsg(r6, @selector(host));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x313bb8;
    r11 = DYMsg(r3, @selector(length));
    goto label_0x313be8;

label_0x313bc4: ;
    r12 = DYMsg(objc_getClass("NSArray"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r3, r12);
    if (!(r13 & 1)) goto label_0x313bf0;
    goto label_0x313c0c;

label_0x313be8: ;
    goto label_0x313c8c;

label_0x313bf0: ;
    r14 = hook_or_fn_0x312ca0(r3, @[@"url_list", @"URLList"]);

label_0x313c0c: ;
    r15 = DYMsg(g_data_0x753b30, @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15);
    if (!(r16 & 1)) goto label_0x313c7c;
    r17 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r17) goto label_0x313c84;

label_0x313c34: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x313c44;
    r18 = DYCallSDK(objc_enumerationMutation, r14);
    r19 = hook_or_fn_0x313b08((*DYVal(v8))[0]);
    r20 = DYMsg(r19, @selector(length));
    if (r20) goto label_0x313c88;
    if ((0 + 1) < r17) goto label_0x313c38;
    r21 = DYMsg(r14, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r21) goto label_0x313c34;
    goto label_0x313c88;
    goto label_0x313c90;

label_0x313c88: ;

label_0x313c8c: ;
    if (stack_chk_guard != v8) goto label_0x313cac;
    return @"";

label_0x313cac: ;

label_0x313b4c: ;
label_0x313bb8: ;
label_0x313be4: ;
label_0x313c38: ;
label_0x313c44: ;
label_0x313c7c: ;
label_0x313c84: ;
label_0x313c90: ;
    return (DYVal)DYVal();
}

// [0x313cb0..0x313d38] // Refs: NSDictionary, NSError
DYVal hook_or_fn_0x313cb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r2 = DYMsg(objc_getClass("NSError"), @selector(errorWithDomain:code:userInfo:), @"DY778Radar", arg0, r1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x313d34;
    return r2;

label_0x313d34: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778RadarRequest

@implementation DY778RadarRequest

// [0x313d38..0x313d3c]
- (id)url {
    return self->_url;
}

// [0x313d3c..0x313d40]
- (void)setUrl:(id)url {
    self->_url = url;
    return;
}

// [0x313d40..0x313d44]
- (id)params {
    return self->_params;
}

// [0x313d44..0x313d48]
- (void)setParams:(id)params {
    self->_params = params;
    return;
}

// [0x313d48..0x313d4c]
- (id)owner {
    return self->_owner;
}

// [0x313d4c..0x313d50]
- (void)setOwner:(id)owner {
    self->_owner = owner;
    return;
}

// [0x313d50..0x313d54]
- (id)account {
    return self->_account;
}

// [0x313d54..0x313d58]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x313d58..0x313d5c]
- (NSUInteger)accountGeneration {
    return self->_accountGeneration;
}

// [0x313d5c..0x313d60]
- (void)setAccountGeneration:(NSUInteger)accountGeneration {
    self->_accountGeneration = accountGeneration;
    return;
}

// [0x313d60..0x313d64]
- (id /* block */)completion {
    return self->_completion;
}

// [0x313d64..0x313d68]
- (void)setCompletion:(id /* block */)completion {
    self->_completion = completion;
    return;
}

// [0x313d68..0x313d6c]
- (id)task {
    return self->_task;
}

// [0x313d6c..0x313d88]
- (void)setTask:(id)task {
    self->_task = task;
    return;
}

// [0x313d88..0x313d8c]
- (id /* block */)start {
    return self->_start;
}

// [0x313d8c..0x313d90]
- (void)setStart:(id /* block */)start {
    self->_start = start;
    return;
}

// [0x313d90..0x313d94]
- (id /* block */)cancellation {
    return self->_cancellation;
}

// [0x313d94..0x313d98]
- (void)setCancellation:(id /* block */)cancellation {
    self->_cancellation = cancellation;
    return;
}

// [0x313d98..0x313d9c]
- (id)deadline {
    return self->_deadline;
}

// [0x313d9c..0x313db8]
- (void)setDeadline:(id)deadline {
    self->_deadline = deadline;
    return;
}

// [0x313db8..0x313dbc]
- (BOOL)finished {
    return self->_finished;
}

// [0x313dbc..0x313dc0]
- (void)setFinished:(BOOL)finished {
    self->_finished = finished;
    return;
}


@end
