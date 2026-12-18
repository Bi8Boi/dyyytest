// ============================================================================
//  TKKSScrollableTableView.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSScrollableTableView : UITableView
//  Layout    : Binary Class @ 0x882118 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 1 methods, 58 helper/hook funcs
//  Pref Keys : DYInsCommentSortEnabled, DYInsCommentSortFrostBlur, DYInsCommentSortFrostTone, DYInsCommentSortMenuStyle
//  Class Refs: AWECommentContainerViewController, DICommentSortPanel, DICommentSortPopoverOverlay, NSArray, NSCharacterSet, NSMutableArray, NSMutableSet, NSNumber (+9 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x152830..0x152900]
DYVal hook_or_fn_0x152830(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30;
    if (!arg0) goto label_0x1528dc;
    r1 = [(id)arg1 count];
    r2 = DY_SDK_CALL(method_getNumberOfArguments, arg0, arg1, v30, arg3);
    if (r2 != (r1 + 2)) goto label_0x1528d8;
    r3 = DY_SDK_CALL(method_getReturnType, arg0, &local_0x0, 32, arg3);
    if ((*stack_chk_guard) != 0x76) goto label_0x1528d8;
    r4 = [(id)arg1 count];
    if (0 >= r4) goto label_0x1528f4;
    r5 = DY_SDK_CALL(method_getArgumentType, arg0, (0 + 2), &local_0x0, 32);
    r6 = [(id)arg1 objectAtIndexedSubscript:0];
    r7 = [(id)r6 length];
    if (0 >= r7) goto label_0x1528d4;
    r8 = [(id)r6 characterAtIndex:0];
    if (0 != r7) goto label_0x1528a4;
    goto label_0x15287c;

label_0x1528d8: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x1528fc;
    return 0;

label_0x1528f4: ;
    goto label_0x1528dc;

label_0x1528fc: ;

label_0x15287c: ;
label_0x1528a4: ;
label_0x1528d4: ;
label_0x1528dc: ;
    return (DYVal)DYVal();
}

// [0x152900..0x1529e0] // Refs: UICollectionView
DYVal hook_or_fn_0x152900(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v0, v30, v8;
    double d0 = 0.0;
    if (!arg0) goto label_0x1529c4;
    if (arg1 hi 8) goto label_0x1529c4;
    r1 = [UICollectionView class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, v30, arg3);
    if (!(r2 & 1)) goto label_0x152960;
    r3 = [(id)arg0 bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, r1, v30, arg3);
    if (d0 <= 120) goto label_0x15295c;
    r5 = [(id)arg0 bounds];
    r6 = DY_SDK_CALL(CGRectGetWidth, r5, r1, v30, arg3);
    if (d0 > 120) goto label_0x1529c4;
    r7 = [(id)arg0 subviews];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r8) goto label_0x1529b4;

label_0x15297c: ;
    if ((*v8) == (*0x405e000000000000)) goto label_0x15298c;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = hook_or_fn_0x152900((*v8)[0], (arg1 + 1));
    if (r10) goto label_0x1529bc;
    if ((0 + 1) < r8) goto label_0x152980;
    r11 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r11) goto label_0x15297c;

label_0x1529b4: ;
    goto label_0x1529c0;

label_0x1529bc: ;
    if ((*stack_chk_guard) != v8) goto label_0x1529dc;
    return v0;

label_0x1529dc: ;

label_0x15295c: ;
label_0x152960: ;
label_0x152980: ;
label_0x15298c: ;
label_0x1529c0: ;
label_0x1529c4: ;
    return (DYVal)DYVal();
}

// [0x1529e0..0x152a94]
DYVal hook_or_fn_0x1529e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal v3;
    double d1 = 0.0, d8 = 0.0;
    r1 = [(id)arg0 view];
    if (!r1) goto label_0x152a1c;
    goto label_0x152a30;

label_0x152a1c: ;
    r2 = [(id)arg1 view];
    r3 = hook_or_fn_0x152900(r2, 0);
    if (!r3) goto label_0x152a80;
    r4 = [(id)r3 adjustedContentInset];
    r5 = [(id)r3 contentOffset];
    if (d1 <= (2 - d8)) goto label_0x152a80;
    r6 = [(id)r3 contentOffset];
    r7 = [(id)r3 setContentOffset:1 animated:v3];
    return arg1;

label_0x152a30: ;
label_0x152a80: ;
    return (DYVal)DYVal();
}

// [0x152a94..0x152b10]
DYVal hook_or_fn_0x152a94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x1502d8(v30, arg1, arg2, arg3);
    r2 = [(id)g_data_0x88d310 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x152af8;

label_0x152acc: ;
    if ((*v8) == g_data_0x88d000) goto label_0x152adc;
    r3 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88d310);
    r4 = [(*v8)[0] scheduleLayout];
    if ((0 + 1) < r2) goto label_0x152ad0;
    r5 = [(id)g_data_0x88d310 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r5) goto label_0x152acc;
    if ((*stack_chk_guard) != (*v8)) goto label_0x152b0c;
    return g_data_0x88d310;

label_0x152b0c: ;

label_0x152ad0: ;
label_0x152adc: ;
label_0x152af8: ;
    return (DYVal)DYVal();
}

// [0x152b10..0x152bfc]
DYVal hook_or_fn_0x152b10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = hook_or_fn_0x150614(arg0, @"modelsArray", v30, arg3);
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (!r2) goto label_0x152bcc;

label_0x152b60: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x152b70;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);
    r4 = hook_or_fn_0x150878((*v8)[0]);
    if (!r4) goto label_0x152ba4;
    r5 = hook_or_fn_0x1531ac(r4);
    if ((r5 & 1)) goto label_0x152ba4;
    if (0) goto label_0x152ba0;

label_0x152ba0: ;
    if ((0 + 1) < r2) goto label_0x152b64;
    r6 = [(id)r1 countByEnumeratingWithState:&local_0x0 objects:&local_0x48 count:16];
    if (r6) goto label_0x152b60;
    *arg1 = (0 + 1);
    goto label_0x152bd4;

label_0x152bcc: ;
    *arg1 = 0;
    if ((*stack_chk_guard) != v8) goto label_0x152bf8;
    return (((0 + 1) == 1) ? r4 : 0);

label_0x152bf8: ;

label_0x152b64: ;
label_0x152b70: ;
label_0x152ba4: ;
label_0x152bd4: ;
    return (DYVal)DYVal();
}

// [0x152bfc..0x152ca4] // Refs: NSString
DYVal hook_or_fn_0x152bfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x1509b0(arg0, @"commentID", arg2, arg3);
    r2 = [(id)r1 length];
    if (!r2) goto label_0x152c40;
    goto label_0x152c90;

label_0x152c40: ;
    r3 = hook_or_fn_0x1509b0(arg0, @"cid");
    r4 = [(id)r3 length];
    if (!r4) goto label_0x152c70;
    goto label_0x152c90;
    r5 = [NSString stringWithFormat:@"ptr_%p"];
    return r5;

label_0x152c70: ;
label_0x152c90: ;
    return (DYVal)DYVal();
}

// [0x152ca4..0x152cfc]
DYVal hook_or_fn_0x152ca4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x15323c(arg0, @"isPin", arg2, arg3);
    if ((r1 & 1)) goto label_0x152cd4;
    r2 = hook_or_fn_0x15323c(arg0, @"isAdComment", arg2, arg3);
    if (!(r2 & 1)) goto label_0x152cdc;

label_0x152cd4: ;
    goto label_0x152cec;

label_0x152cdc: ;
    r3 = hook_or_fn_0x15323c(arg0, @"isVideoTitle");
    return 0;

label_0x152cec: ;
    return (DYVal)DYVal();
}

// [0x152cfc..0x152e50]
DYVal hook_or_fn_0x152cfc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v8;
    r1 = [@[@"ipLabel", @"ipAttribution", @"ipLocation", @"region"] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (!r1) goto label_0x152d94;

label_0x152d38: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x152d48;
    r2 = DY_SDK_CALL(objc_enumerationMutation, @[@"ipLabel", @"ipAttribution", @"ipLocation", @"region"]);

label_0x152d48: ;
    r3 = hook_or_fn_0x1509b0(arg0, v8[0]);
    r4 = hook_or_fn_0x1535ec(r3, v8[0]);
    r5 = [(id)r4 length];
    if (r5) goto label_0x152e34;
    if ((0 + 1) < r1) goto label_0x152d3c;
    r6 = [@[@"ipLabel", @"ipAttribution", @"ipLocation", @"region"] countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xd8) count:16];
    if (r6) goto label_0x152d38;

label_0x152d94: ;
    r7 = hook_or_fn_0x1504e4(arg0, @"author");
    if (!r7) goto label_0x152e2c;
    r8 = [@[@"ipLocation", @"ipAttribution", @"province", @"city"] countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r8) goto label_0x152e2c;

label_0x152dd4: ;
    if ((*v8) == (*v8)) goto label_0x152de4;
    r9 = DY_SDK_CALL(objc_enumerationMutation, @[@"ipLocation", @"ipAttribution", @"province", @"city"]);
    r10 = hook_or_fn_0x1509b0(r7, (*v8)[0]);
    r11 = hook_or_fn_0x1535ec(r10, (*v8)[0]);
    r12 = [(id)r11 length];
    if (r12) goto label_0x152e30;
    if ((0 + 1) < r8) goto label_0x152dd8;
    r13 = [@[@"ipLocation", @"ipAttribution", @"province", @"city"] countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r13) goto label_0x152dd4;

label_0x152e2c: ;
    if ((*stack_chk_guard) != v8) goto label_0x152e4c;
    return 0;

label_0x152e4c: ;

label_0x152d3c: ;
label_0x152dd8: ;
label_0x152de4: ;
label_0x152e30: ;
label_0x152e34: ;
    return (DYVal)DYVal();
}

// [0x152e50..0x1531ac] // Refs: NSMutableArray, NSNumber
DYVal hook_or_fn_0x152e50(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35;
    DYVal local_0x20, local_0x68, local_0x90;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableArray array];
    r2 = [NSMutableArray array];
    r3 = [(id)arg0 count];
    if (0 >= r3) goto label_0x153018;
    r4 = [(id)arg0 objectAtIndexedSubscript:0];
    r5 = [(id)r4 movable];
    if (!r5) goto label_0x15300c;
    r6 = [(id)r4 rootComment];
    if ((arg1 - 1) hi 3) goto label_0x152f94;
    return ((0x152f08 + (0x5c2240[(arg1 - 1)] << 2)))(r6, arg1, 0, arg3);
    goto label_0x152f24;

label_0x152f24: ;
    r7 = hook_or_fn_0x1533d4();
    goto label_0x152fd8;
    if (!r6) goto label_0x152f9c;
    r8 = hook_or_fn_0x15323c(r6, @"isContainLivePhoto");
    if ((r8 & 1)) goto label_0x152f60;
    r9 = hook_or_fn_0x15323c(r6, @"isContainImage");
    if (!(r9 & 1)) goto label_0x152fa4;

label_0x152f60: ;
    goto label_0x152fd4;
    r10 = hook_or_fn_0x1533d4(r6, @"subCommentCount");
    r11 = hook_or_fn_0x1533d4(r6, @"subReplyCommentCount");
    goto label_0x152fd8;

label_0x152f94: ;
    goto label_0x152fd8;

label_0x152f9c: ;
    goto label_0x152fd4;

label_0x152fa4: ;
    r12 = hook_or_fn_0x150614(r6, @"imageList");
    r13 = [(id)r12 count];
    r14 = [(id)r4 setMetric:(r13 != 0)];
    r15 = [(id)r1 addObject:r4];
    r16 = [NSNumber numberWithUnsignedInteger:0];
    r17 = [(id)r2 addObject:r16];
    goto label_0x152eac;
    r18 = [(id)r1 count];
    *arg3 = r18;
    r19 = [(id)r1 count];
    if (r19 < 2) goto label_0x153068;
    r20 = [(id)r1 sortUsingComparator:&local_0x68];

label_0x153068: ;
    r21 = [(id)arg0 count];
    r22 = [NSMutableArray arrayWithCapacity:r21];
    r23 = [(id)arg0 countByEnumeratingWithState:&local_0x20 objects:&local_0x90 count:16];
    if (!r23) goto label_0x1530e0;

label_0x15309c: ;
    if ((*v8) == (*v8)) goto label_0x1530ac;
    r24 = DY_SDK_CALL(objc_enumerationMutation, arg0);

label_0x1530ac: ;
    r25 = [v8[0] payload];
    r26 = [(id)r22 addObject:r25];
    if ((0 + 1) < r23) goto label_0x1530a0;
    r27 = [(id)arg0 countByEnumeratingWithState:&local_0x20 objects:&local_0x90 count:16];
    if (r27) goto label_0x15309c;
    r28 = [(id)r2 count];
    if (0 >= r28) goto label_0x153168;
    r29 = [(id)r2 objectAtIndexedSubscript:0];
    r30 = [(id)r29 unsignedIntegerValue];
    r31 = [(id)r1 objectAtIndexedSubscript:0];
    r32 = [(id)r31 payload];
    r33 = [(id)r22 objectAtIndexedSubscript:r30];
    if (r33 == r32) goto label_0x15315c;
    r34 = [(id)r22 setObject:r32 atIndexedSubscript:r30];
    goto label_0x1530ec;

label_0x153168: ;
    if (!(arg2 & 1)) goto label_0x153180;
    r35 = [(id)r22 copy];
    goto label_0x153184;

label_0x153180: ;
    if ((*stack_chk_guard) != v8) goto label_0x1531a8;
    return 0;

label_0x1531a8: ;

label_0x152eac: ;
label_0x152fd4: ;
label_0x152fd8: ;
label_0x15300c: ;
label_0x153018: ;
label_0x1530a0: ;
label_0x1530e0: ;
label_0x1530ec: ;
label_0x15315c: ;
label_0x153184: ;
    return (DYVal)DYVal();
}

// [0x1531ac..0x15323c]
DYVal hook_or_fn_0x1531ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x15323c(arg0, @"isSubComment", arg2, arg3);
    if (!(r1 & 1)) goto label_0x1531d8;
    goto label_0x15322c;

label_0x1531d8: ;
    r2 = hook_or_fn_0x1509b0(arg0, @"parentCommentID");
    r3 = hook_or_fn_0x153384(r2, @"parentCommentID");
    if (!(r3 & 1)) goto label_0x153204;
    goto label_0x153228;

label_0x153204: ;
    r4 = hook_or_fn_0x1509b0(arg0, @"replyID");
    r5 = hook_or_fn_0x153384(r4, @"replyID");
    return r5;

label_0x153228: ;
label_0x15322c: ;
    return (DYVal)DYVal();
}

// [0x15323c..0x153384]
DYVal hook_or_fn_0x15323c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    DYVal stack_chk_guard, v2, v8, w1, w8, w9;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x15335c;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!r2) goto label_0x15335c;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x15335c;
    r4 = [(id)arg0 class];
    r5 = DY_SDK_CALL(class_getInstanceMethod, r4, r2, arg2, arg3);
    if (!r5) goto label_0x15335c;
    r6 = DY_SDK_CALL(method_getReturnType, r5, &local_0x8, 16, arg3);
    if (((*stack_chk_guard) - 0x42) hi 33) goto label_0x1532bc;
    if (((*stack_chk_guard) - 0x42) == 33) goto label_0x1532bc;
    r7 = objc_msgSend(arg0, r2, 16);
    goto label_0x153360;

label_0x1532bc: ;
    if (w9 != 0x49) goto label_0x1532d4;
    r8 = objc_msgSend(arg0, r2, v2);
    goto label_0x153300;

label_0x1532d4: ;
    if ((w8 - 0x40) hi 49) goto label_0x153360;
    if ((w8 - 0x40) == 49) goto label_0x153308;
    r9 = objc_msgSend(arg0, r2, v2);

label_0x153300: ;
    goto label_0x153360;

label_0x153308: ;
    if (v8) goto label_0x153360;
    r10 = objc_msgSend(arg0, r2, v2);
    r11 = DY_SDK_CALL(objc_opt_respondsToSelector, r10, @selector(boolValue));
    if (!(r11 & 1)) goto label_0x15333c;
    r12 = [(id)r10 boolValue];
    goto label_0x153340;

label_0x15333c: ;
    goto label_0x153360;
    goto label_0x15334c;

label_0x15334c: ;
    if (w1 != 1) goto label_0x153380;
    r13 = DY_SDK_CALL(objc_begin_catch);
    r14 = DY_SDK_CALL(objc_end_catch, r13);

label_0x15335c: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x15337c;
    return 0;

label_0x15337c: ;

label_0x153380: ;
    r15 = __Unwind_Resume();

label_0x153340: ;
label_0x153360: ;
    return (DYVal)DYVal();
}

// [0x153384..0x1533d4]
DYVal hook_or_fn_0x153384(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1533ac;
    r2 = [(id)arg0 isEqualToString:@"0"];
    if (!(r2 & 1)) goto label_0x1533b4;

label_0x1533ac: ;
    goto label_0x1533c4;

label_0x1533b4: ;
    r3 = [(id)arg0 isEqualToString:@"-1"];
    return 0;

label_0x1533c4: ;
    return (DYVal)DYVal();
}

// [0x1533d4..0x153544]
DYVal hook_or_fn_0x1533d4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x8;
    DYVal stack_chk_guard, v2, v9, w1;
    if (!arg0) goto label_0x153514;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x153514;
    r2 = DY_SDK_CALL(NSSelectorFromString, arg1, arg1, arg2, arg3);
    if (!r2) goto label_0x153514;
    r3 = DY_SDK_CALL(objc_opt_respondsToSelector, arg0, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x153514;
    r4 = [(id)arg0 class];
    r5 = DY_SDK_CALL(class_getInstanceMethod, r4, r2, arg2, arg3);
    if (!r5) goto label_0x153514;
    r6 = DY_SDK_CALL(method_getReturnType, r5, &local_0x8, 16, arg3);
    if (((*stack_chk_guard) - 0x64) ls 8) goto label_0x15349c;
    if ((*stack_chk_guard) == 0x73) goto label_0x1534d4;
    if ((*stack_chk_guard) == 0x49) goto label_0x1534d4;
    if ((*stack_chk_guard) == 0x4c) goto label_0x1534c4;
    if ((*stack_chk_guard) == 0x51) goto label_0x1534c4;
    if ((*stack_chk_guard) == 0x53) goto label_0x1534d4;
    if ((*stack_chk_guard) == 0x71) goto label_0x1534c4;
    if ((*stack_chk_guard) != 64) goto label_0x153518;
    r7 = objc_msgSend(arg0, r2, 16);
    r8 = DY_SDK_CALL(objc_opt_respondsToSelector, r7, @selector(longLongValue), 16, arg3);
    if (!(r8 & 1)) goto label_0x1534f4;
    r9 = [(id)r7 longLongValue];
    goto label_0x1534f8;

label_0x15349c: ;
    return ((0x1534b4 + (0x5c2244[v9] << 2)))();
    r10 = objc_msgSend(arg0, r7, v2);
    goto label_0x153518;
    r11 = objc_msgSend(arg0, r7, v2);
    goto label_0x153518;
    r12 = objc_msgSend(arg0, r7, v2);
    goto label_0x153518;
    r13 = objc_msgSend(arg0, r7, v2);
    goto label_0x153518;

label_0x1534f4: ;
    goto label_0x153518;
    goto label_0x153504;

label_0x153504: ;
    if (w1 != 1) goto label_0x153540;
    r14 = DY_SDK_CALL(objc_begin_catch);
    r15 = DY_SDK_CALL(objc_end_catch, r14);

label_0x153514: ;
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x15353c;
    return 0;

label_0x15353c: ;

label_0x153540: ;
    r16 = __Unwind_Resume();

label_0x1534c4: ;
label_0x1534d4: ;
label_0x1534f8: ;
label_0x153518: ;
    return (DYVal)DYVal();
}

// [0x153544..0x1535ec]
DYVal hook_or_fn_0x153544(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!arg0[0x20]) goto label_0x15357c;
    r1 = [(id)arg1 metric];
    r2 = [(id)arg2 metric];
    if (r1 != r2) goto label_0x1535bc;

label_0x15357c: ;
    r3 = [(id)arg1 origOrder];
    r4 = [(id)arg2 origOrder];
    if (r3 != r4) goto label_0x15359c;
    goto label_0x1535d8;

label_0x15359c: ;
    r5 = [(id)arg1 origOrder];
    r6 = [(id)arg2 origOrder];
    goto label_0x1535d8;

label_0x1535bc: ;
    r7 = [(id)arg1 metric];
    r8 = [(id)arg2 metric];
    return ((r7 > r8) ? -1 : (-1 + 1));

label_0x1535d8: ;
    return (DYVal)DYVal();
}

// [0x1535ec..0x153708] // Refs: NSCharacterSet
DYVal hook_or_fn_0x1535ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x1536e8;
    r2 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r3 = [(id)arg0 stringByTrimmingCharactersInSet:r2];
    r4 = [@[@"IP属地：", @"IP属地:", @"IP：", @"IP:", @"来自"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r4) goto label_0x1536d0;

label_0x153654: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x153664;
    r5 = DY_SDK_CALL(objc_enumerationMutation, @[@"IP属地：", @"IP属地:", @"IP：", @"IP:", @"来自"]);
    r6 = [(id)r3 hasPrefix:(*v8)[0]];
    if (!r6) goto label_0x1536bc;
    r7 = [(*v8)[0] length];
    r8 = [(id)r3 substringFromIndex:r7];
    r9 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r10 = [(id)r8 stringByTrimmingCharactersInSet:r9];
    if ((0 + 1) < r4) goto label_0x153658;
    r11 = [@[@"IP属地：", @"IP属地:", @"IP：", @"IP:", @"来自"] countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r11) goto label_0x153654;
    r12 = [(id)r10 length];
    goto label_0x1536ec;

label_0x1536e8: ;
    if ((*stack_chk_guard) != v8) goto label_0x153704;
    return 0;

label_0x153704: ;

label_0x153658: ;
label_0x153664: ;
label_0x1536bc: ;
label_0x1536d0: ;
label_0x1536ec: ;
    return (DYVal)DYVal();
}

// [0x153708..0x153794]
DYVal hook_or_fn_0x153708(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [(id)arg0 length];
    if (!r1) goto label_0x153788;
    r2 = [(id)g_data_0x88d308 removeObject:arg0];
    r3 = [(id)g_data_0x88d308 addObject:arg0];

label_0x153740: ;
    r4 = [(id)g_data_0x88d308 count];
    if (r4 < 0xc9) goto label_0x153788;
    r5 = [(id)g_data_0x88d308 firstObject];
    r6 = [(id)g_data_0x88d308 removeObjectAtIndex:0];
    if (!r5) goto label_0x153780;
    r7 = [(id)g_data_0x88d2f8 removeObjectForKey:r5];
    r8 = [(id)g_data_0x88d300 removeObjectForKey:r5];
    goto label_0x153740;

label_0x153788: ;
    return arg0;

label_0x153780: ;
    return (DYVal)DYVal();
}

// [0x153794..0x1537f8]
DYVal hook_or_fn_0x153794(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [arg0[0x20] countForObject:arg1];
    r2 = [arg0[0x20] countForObject:arg2];
    if (r1 != r2) goto label_0x1537dc;
    r3 = [(id)arg1 compare:arg2];
    goto label_0x1537e4;

label_0x1537dc: ;
    return ((r1 hi r2) ? -1 : (-1 + 1));

label_0x1537e4: ;
    return (DYVal)DYVal();
}

// [0x1537f8..0x1538c0]
DYVal hook_or_fn_0x1537f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x28)) goto label_0x1538b0;
    r1 = [(id)*(arg0 + 0x28) containerVC];
    r2 = hook_or_fn_0x14fc88(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x1538ac;
    return (arg0[0x20][0x10])(arg0[0x20], r2, arg2, arg3);
    r3 = [(id)r2 workID];
    r4 = hook_or_fn_0x151298(r3, arg1, arg2, arg3);
    r5 = [(id)r2 workID];
    r6 = hook_or_fn_0x14fea0(r5, arg1, arg2, arg3);
    r7 = [(id)*(arg0 + 0x28) containerVC];
    r8 = hook_or_fn_0x151320(r2, r6, arg1, 1);
    return arg1;

label_0x1538ac: ;
label_0x1538b0: ;
    return (DYVal)DYVal();
}

// [0x1538c0..0x153980]
DYVal hook_or_fn_0x1538c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x28)) goto label_0x153974;
    r1 = [(id)*(arg0 + 0x28) containerVC];
    r2 = hook_or_fn_0x14fc88(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x153970;
    return (arg0[0x20][0x10])(arg0[0x20], r2, arg2, arg3);
    r3 = [(id)r2 workID];
    r4 = hook_or_fn_0x151298(r3, 0, arg2, arg3);
    r5 = [(id)r2 workID];
    r6 = hook_or_fn_0x14fea0(r5, 0, arg2, arg3);
    r7 = [(id)*(arg0 + 0x28) containerVC];
    r8 = hook_or_fn_0x151320(r2, r6, 0, 1);

label_0x153974: ;
    return *(arg0 + 0x28);

label_0x153970: ;
    return (DYVal)DYVal();
}

// [0x153980..0x153a6c] // GlobalBlock struct @ 0x73e620 | Refs: NSString
DYVal __global_block_invoke_0x153980(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!arg1) goto label_0x153a60;
    r1 = [(id)arg1 workID];
    r2 = [(id)r1 length];
    if (r2) goto label_0x153a60;
    r3 = [(id)arg1 viewModel];
    r4 = hook_or_fn_0x150614(r3, @"sectionViewModelsArray", arg2, arg3);
    r5 = [(id)arg1 viewModel];
    r6 = hook_or_fn_0x15064c(r4, r5, arg2, arg3);
    if (r6) goto label_0x153a40;
    r7 = [(id)arg1 viewModel];
    r8 = [NSString stringWithFormat:@"vm_%p"];
    r9 = [(id)arg1 setWorkID:r8];
    if (r6) goto label_0x153a54;

label_0x153a60: ;
    return arg1;

label_0x153a40: ;
label_0x153a54: ;
    return (DYVal)DYVal();
}

// [0x153b4c..0x153b74]
DYVal hook_or_fn_0x153b4c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (g_data_0x88b9d8 != -1) goto label_0x153b60;
    return arg0;

label_0x153b60: ;
    return DY_SDK_CALL(dispatch_once, 0x88b9d8, __global_block_0x153b74);
}

// [0x153b74..0x1540e0] // GlobalBlock struct @ 0x73e870 | Refs: AWECommentContainerViewController
DYVal __global_block_invoke_0x153b74(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55;
    DYVal local_0x0, local_0x130, local_0x170, local_0x1f0, local_0x40, local_0x70, local_0x90, local_0xc0, local_0xf0;
    DYVal stack_chk_guard, v0, v2, v29, v3, v30, v8;
    r1 = hook_or_fn_0x1502d8(v30, arg1, arg2, arg3);
    r2 = hook_or_fn_0x1540e0(@"AWECommentPanelContainerSwiftImpl", @"CommentContainerInnerViewController", arg2, arg3);
    if (r2) goto label_0x153bbc;
    if (!DY_SDK_CALL(NSClassFromString, @"AWECommentContainerViewController")) goto label_0x153c28;

label_0x153bbc: ;
    r3 = hook_or_fn_0x154cb8(@selector(viewWillAppear:), __global_block_0x154ee4);
    r4 = hook_or_fn_0x154cb8(v0, @selector(viewDidAppear:), __global_block_0x154e54);
    r5 = hook_or_fn_0x154cb8(v0, @selector(viewWillDisappear:), __global_block_0x154e04);
    r6 = hook_or_fn_0x154cb8(v0, @selector(viewDidDisappear:), __global_block_0x154dc8);
    r7 = hook_or_fn_0x154470(v0, @selector(viewDidLayoutSubviews), __global_block_0x154d88);

label_0x153c28: ;
    r8 = hook_or_fn_0x1540e0(@"AWECommentSwiftBizUI", @"CommentInteractionBaseButton");
    if (!r8) goto label_0x153c48;
    r9 = hook_or_fn_0x154270(r8, @"CommentInteractionBaseButton");
    goto label_0x153ccc;
    r10 = [@[@"CommentPanelMagnifyButton", @"CommentPanelShrinkButton", @"CommentPanelCloseButton"] countByEnumeratingWithState:&local_0x0 objects:&local_0x170 count:16];
    if (!r10) goto label_0x153ccc;

label_0x153c80: ;
    if ((*v8) == (*v8)) goto label_0x153c90;
    r11 = DY_SDK_CALL(objc_enumerationMutation, @[@"CommentPanelMagnifyButton", @"CommentPanelShrinkButton", @"CommentPanelCloseButton"]);
    r12 = hook_or_fn_0x1540e0(@"AWECommentPanelContainerSwiftImpl", (*v8)[0]);
    if (r12) goto label_0x153cac;
    r13 = hook_or_fn_0x1540e0(@"AWECommentSwiftBizUI", (*v8)[0]);
    if (!r13) goto label_0x153cb0;

label_0x153cac: ;
    r14 = hook_or_fn_0x154270();
    if ((0 + 1) < r10) goto label_0x153c84;
    r15 = [@[@"CommentPanelMagnifyButton", @"CommentPanelShrinkButton", @"CommentPanelCloseButton"] countByEnumeratingWithState:&local_0x0 objects:&local_0x170 count:16];
    if (r15) goto label_0x153c80;

label_0x153ccc: ;
    r16 = hook_or_fn_0x1540e0(@"AWECommentPanelListSwiftImpl", @"CommentViewModel");
    if (!r16) goto label_0x153f88;
    r17 = [@[@"replaceBySectionViewModels:", @"updateBySectionViewModels:", @"setSectionViewModelsArray:"] countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xf0) count:16];
    if (!r17) goto label_0x153dd8;

label_0x153d2c: ;

label_0x153d30: ;
    if ((*v8) == (*v8)) goto label_0x153d40;
    r18 = DY_SDK_CALL(objc_enumerationMutation, @[@"replaceBySectionViewModels:", @"updateBySectionViewModels:", @"setSectionViewModelsArray:"]);

label_0x153d40: ;
    r19 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r20 = DY_SDK_CALL(class_getInstanceMethod, r16, r19);
    if (!r20) goto label_0x153dc0;
    r21 = hook_or_fn_0x152830(r20, @[@"@"]);
    if (!r21) goto label_0x153dc0;
    r22 = hook_or_fn_0x1542b0(r16, r19);
    if (!r22) goto label_0x153dc0;
    r23 = DY_SDK_CALL(imp_implementationWithBlock, &local_0xc0, r19);
    DY_SDK_CALL(method_setImplementation, r20, r23, v2, v3);
    g_data_0x745de8 = r20;
    r24 = __Block_object_dispose(&local_0x1f0, 8);
    if ((0 + 1) < r17) goto label_0x153d30;
    r25 = [@[@"replaceBySectionViewModels:", @"updateBySectionViewModels:", @"setSectionViewModelsArray:"] countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xf0) count:16];
    if (r25) goto label_0x153d2c;
    r26 = [@[@"replaceBySectionViewModels:sync:", @"bdv_replaceBySectionViewModels:sync:", @"updateBySectionViewModels:animated:"] countByEnumeratingWithState:&local_0xf0 objects:&local_0x1f0 count:16];
    if (!r26) goto label_0x153ec4;

label_0x153e20: ;

label_0x153e24: ;
    if ((*v8) == g_data_0x745dd0) goto label_0x153e34;
    r27 = DY_SDK_CALL(objc_enumerationMutation, @[@"replaceBySectionViewModels:sync:", @"bdv_replaceBySectionViewModels:sync:", @"updateBySectionViewModels:animated:"]);

label_0x153e34: ;
    r28 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r29 = DY_SDK_CALL(class_getInstanceMethod, r16, r28);
    if (!r29) goto label_0x153eac;
    r30 = hook_or_fn_0x152830(r29, @[@"@", @"Bc"]);
    if (!(r30 & 1)) goto label_0x153eac;
    r31 = hook_or_fn_0x1542b0(r16, r28);
    if (!r31) goto label_0x153eac;
    r32 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x90, r28);
    DY_SDK_CALL(method_setImplementation, r29, r32, v2, v3);
    g_data_0x7453a8 = r29;
    r33 = __Block_object_dispose(&local_0x40, 8);
    if ((0 + 1) < r26) goto label_0x153e24;
    r34 = [@[@"replaceBySectionViewModels:sync:", @"bdv_replaceBySectionViewModels:sync:", @"updateBySectionViewModels:animated:"] countByEnumeratingWithState:&local_0xf0 objects:&local_0x1f0 count:16];
    if (r34) goto label_0x153e20;

label_0x153ec4: ;
    r35 = DY_SDK_CALL(NSSelectorFromString, @"updateBySectionViewModels:animated:sync:");
    r36 = DY_SDK_CALL(class_getInstanceMethod, r16, r35);
    if (!r36) goto label_0x153f68;
    r37 = hook_or_fn_0x152830(r36, @[@"@", @"Bc", @"Bc"]);
    if (!r37) goto label_0x153f68;
    r38 = hook_or_fn_0x1542b0(r16, r35);
    if (!r38) goto label_0x153f68;
    r39 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x40, r35);
    DY_SDK_CALL(method_setImplementation, r36, r39, v2, v3);
    *(&local_0x70 + 0x18) = r36;
    r40 = __Block_object_dispose(&local_0x70, 8);

label_0x153f68: ;
    r41 = DY_SDK_CALL(NSSelectorFromString, @"fetchListData");
    r42 = hook_or_fn_0x154470(r16, r41, __global_block_0x154888);

label_0x153f88: ;
    r43 = hook_or_fn_0x1540e0(@"AWECommentPanelListSwiftImpl", @"CommentViewController");
    if (!r43) goto label_0x154098;
    r44 = [@[@"listWillPerformBatchUpdatesWithCollectionView:", @"listWillReloadDataWithCollectionView:"] countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xf0) count:16];
    if (!r44) goto label_0x15401c;

label_0x153fd8: ;

label_0x153fdc: ;
    if ((*v8) == (*v8)) goto label_0x153fec;
    r45 = DY_SDK_CALL(objc_enumerationMutation, @[@"listWillPerformBatchUpdatesWithCollectionView:", @"listWillReloadDataWithCollectionView:"]);

label_0x153fec: ;
    r46 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r47 = hook_or_fn_0x15453c(r43, r46, __global_block_0x1547f0, 0);
    if ((0 + 1) < r44) goto label_0x153fdc;
    r48 = [@[@"listWillPerformBatchUpdatesWithCollectionView:", @"listWillReloadDataWithCollectionView:"] countByEnumeratingWithState:&local_0x130 objects:(v29 - 0xf0) count:16];
    if (r48) goto label_0x153fd8;
    r49 = [@[@"listDidPerformBatchUpdatesWithCollectionView:", @"listDidReloadDataWithCollectionView:"] countByEnumeratingWithState:&local_0xf0 objects:&local_0x1f0 count:16];
    if (!r49) goto label_0x154098;

label_0x154050: ;

label_0x154054: ;
    if ((*v8) == (*v8)) goto label_0x154064;
    r50 = DY_SDK_CALL(objc_enumerationMutation, @[@"listDidPerformBatchUpdatesWithCollectionView:", @"listDidReloadDataWithCollectionView:"]);

label_0x154064: ;
    r51 = DY_SDK_CALL(NSSelectorFromString, v8[0]);
    r52 = hook_or_fn_0x15453c(r43, r51, 0, __global_block_0x154628);
    if ((0 + 1) < r49) goto label_0x154054;
    r53 = [@[@"listDidPerformBatchUpdatesWithCollectionView:", @"listDidReloadDataWithCollectionView:"] countByEnumeratingWithState:&local_0xf0 objects:&local_0x1f0 count:16];
    if (r53) goto label_0x154050;
    if ((*stack_chk_guard) != v8) goto label_0x1540ac;
    return r53;

label_0x1540ac: ;
    goto label_0x1540d0;
    goto label_0x1540d0;
    r54 = __Block_object_dispose(&local_0x1f0, 8);
    goto label_0x1540dc;
    r55 = __Unwind_Resume(r54, 8);

label_0x153c48: ;
label_0x153c84: ;
label_0x153c90: ;
label_0x153cb0: ;
label_0x153dc0: ;
label_0x153dd8: ;
label_0x153eac: ;
label_0x15401c: ;
label_0x154098: ;
label_0x1540d0: ;
label_0x1540dc: ;
    return (DYVal)DYVal();
}

// [0x1540e0..0x154270] // Refs: NSString, arg1, r3, r6
DYVal hook_or_fn_0x1540e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x2c;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x154238;
    r2 = [(id)arg0 length];
    if (!r2) goto label_0x154194;
    r3 = [NSString stringWithFormat:@"%@.%@"];
    if (!DY_SDK_CALL(NSClassFromString, r3)) goto label_0x154140;
    goto label_0x154180;

label_0x154140: ;
    r4 = [(id)arg0 length];
    r5 = [(id)arg1 length];
    r6 = [NSString stringWithFormat:@"_TtC%lu%@%lu%@"];
    if (!DY_SDK_CALL(NSClassFromString, r6)) goto label_0x15418c;

label_0x154180: ;

label_0x154184: ;
    goto label_0x15423c;
    if (!DY_SDK_CALL(NSClassFromString, arg1)) goto label_0x1541a4;
    goto label_0x15423c;
    r7 = DY_SDK_CALL(objc_copyClassList, &local_0x2c);
    if (!r7) goto label_0x154238;
    r8 = [@"." stringByAppendingString:arg1];

label_0x1541cc: ;
    if (0 >= 0) goto label_0x154250;
    r9 = DY_SDK_CALL(class_getName, r7[0]);
    if (!r9) goto label_0x154230;
    r10 = [NSString stringWithUTF8String:r9];
    r11 = [(id)r10 length];
    if (!r11) goto label_0x15422c;
    r12 = [(id)arg0 length];
    if (!r12) goto label_0x154214;
    r13 = [(id)r10 containsString:arg0];
    if (!r13) goto label_0x15422c;

label_0x154214: ;
    r14 = [(id)r10 isEqualToString:arg1];
    if ((r14 & 1)) goto label_0x154258;
    r15 = [(id)r10 hasSuffix:r8];
    if ((r15 & 1)) goto label_0x154258;

label_0x154230: ;
    goto label_0x1541cc;

label_0x154238: ;
    return 0;

label_0x154250: ;
    goto label_0x154260;

label_0x154258: ;
    r16 = DY_SDK_CALL(free, r7);
    goto label_0x154184;

label_0x15418c: ;
label_0x154194: ;
label_0x1541a4: ;
label_0x15422c: ;
label_0x15423c: ;
label_0x154260: ;
    return (DYVal)DYVal();
}

// [0x154270..0x1542b0]
DYVal hook_or_fn_0x154270(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x154470(arg0, @selector(didMoveToWindow), __global_block_0x154b20, arg3);
    return hook_or_fn_0x154470(arg0, @selector(layoutSubviews), __global_block_0x154b20, arg3);
}

// [0x1542b0..0x154364] // Refs: NSMutableSet, NSString
DYVal hook_or_fn_0x1542b0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg1) goto label_0x154354;
    if (g_data_0x88b9d0) goto label_0x1542f8;
    r1 = [NSMutableSet set];
    g_data_0x88b9d0 = r1;

label_0x1542f8: ;
    r2 = DY_SDK_CALL(class_getName, arg0);
    r3 = DY_SDK_CALL(sel_getName, arg1);
    r4 = [NSString stringWithFormat:@"%s#%s"];
    r5 = [(id)g_data_0x88b9d0 containsObject:r4];
    if ((r5 & 1)) goto label_0x154348;
    r6 = [(id)g_data_0x88b9d0 addObject:r4];

label_0x154348: ;
    goto label_0x154358;

label_0x154354: ;

label_0x154358: ;
    return 0;
}

// [0x154364..0x1543b4]
DYVal hook_or_fn_0x154364(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0xf;
    r1 = hook_or_fn_0x1548bc(arg1, arg2, &local_0xf, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x1543a0;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], r1, arg3);
    r2 = hook_or_fn_0x154a08(arg1, arg0[0x28], r1, arg3);
    return arg1;

label_0x1543a0: ;
    return (DYVal)DYVal();
}

// [0x1543b4..0x154410]
DYVal hook_or_fn_0x1543b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0xf;
    r1 = hook_or_fn_0x1548bc(arg1, arg2, &local_0xf, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x1543fc;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], r1, arg3);
    r2 = hook_or_fn_0x154a08(arg1, arg0[0x28], r1, arg3);
    return arg1;

label_0x1543fc: ;
    return (DYVal)DYVal();
}

// [0x154410..0x154470]
DYVal hook_or_fn_0x154410(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0xf;
    r1 = hook_or_fn_0x1548bc(arg1, arg2, &local_0xf, arg3);
    if (!arg0[0x20][0x8][0x18]) goto label_0x15445c;
    return (arg0[0x20][0x8][0x18])(arg1, arg0[0x28], r1, arg3);
    r2 = hook_or_fn_0x154a08(arg1, arg0[0x28], r1, arg3);
    return arg1;

label_0x15445c: ;
    return (DYVal)DYVal();
}

// [0x154470..0x15453c]
DYVal hook_or_fn_0x154470(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x40, local_0x8;
    DYVal v30;
    r1 = DY_SDK_CALL(class_getInstanceMethod, arg0, arg1, arg2, v30);
    if (!r1) goto label_0x154528;
    r2 = hook_or_fn_0x152830(r1, NSArray0__struct, arg2, v30);
    if (!r2) goto label_0x154528;
    r3 = hook_or_fn_0x1542b0(arg0, arg1, arg2, v30);
    if (!r3) goto label_0x154528;
    r4 = DY_SDK_CALL(method_getImplementation, r1, arg1, arg2, v30);
    r5 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x8, arg1, arg2, v30);
    r6 = DY_SDK_CALL(method_getTypeEncoding, r1, arg1, arg2, v30);
    DY_SDK_CALL(class_addMethod, arg0, arg1, r5, r6);
    if ((arg0 & 1)) goto label_0x154520;
    DY_SDK_CALL(method_setImplementation, r1, r5, r5, r6);
    g_data_0x154868 = r1;
    r7 = __Block_object_dispose(&local_0x40, 8, r5, r6);
    return arg2;
    r8 = __Block_object_dispose(&local_0x40, 8, r5, r6);
    r9 = __Unwind_Resume(arg2, 8, r5, r6);

label_0x154520: ;
label_0x154528: ;
    return (DYVal)DYVal();
}

// [0x15453c..0x154628]
DYVal hook_or_fn_0x15453c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x40;
    r1 = DY_SDK_CALL(class_getInstanceMethod, arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x154610;
    r2 = hook_or_fn_0x152830(r1, @[@"@"], arg2, arg3);
    if (!r2) goto label_0x154610;
    r3 = hook_or_fn_0x1542b0(arg0, arg1, arg2, arg3);
    if (!r3) goto label_0x154610;
    r4 = DY_SDK_CALL(method_getImplementation, r1, arg1, arg2, arg3);
    r5 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x0, arg1, arg2, arg3);
    r6 = DY_SDK_CALL(method_getTypeEncoding, r1, arg1, arg2, arg3);
    DY_SDK_CALL(class_addMethod, arg0, arg1, r5, r6);
    if ((arg0 & 1)) goto label_0x154604;
    DY_SDK_CALL(method_setImplementation, r1, r5, r5, r6);
    g_data_0x154794 = r1;
    r7 = __Block_object_dispose(&local_0x40, 8, r5, r6);
    return arg2;
    r8 = __Block_object_dispose(&local_0x40, 8, r5, r6);
    r9 = __Unwind_Resume(arg2, 8, r5, r6);

label_0x154604: ;
label_0x154610: ;
    return (DYVal)DYVal();
}

// [0x154628..0x1546e4] // GlobalBlock struct @ 0x73e9f0
DYVal __global_block_invoke_0x154628(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    r1 = hook_or_fn_0x1504e4(arg1, @"viewModel", arg2, arg3);
    if (!r1) goto label_0x1546d4;
    r2 = hook_or_fn_0x150594(r1, 0, arg2, arg3);
    if (!r2) goto label_0x1546d0;
    r3 = [(id)r2 setListController:arg1];
    r4 = [(id)r2 setBusy:0];
    r5 = [(id)r2 pending];
    if (!r5) goto label_0x1546d0;
    r6 = [(id)r2 applying];
    if ((r6 & 1)) goto label_0x1546d0;
    r7 = [(id)r2 setPending:0];
    *&local_0x28 = /* weak */ r2;
    r8 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 0, arg3);
    return arg1;

label_0x1546d0: ;
label_0x1546d4: ;
    return (DYVal)DYVal();
}

// [0x1546e4..0x15477c] // Keys: DYInsCommentSortEnabled
DYVal hook_or_fn_0x1546e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    if (!*(arg0 + 0x20)) goto label_0x154770;
    r1 = [(id)*(arg0 + 0x20) busy];
    if ((r1 & 1)) goto label_0x154770;
    r2 = [(id)*(arg0 + 0x20) applying];
    if ((r2 & 1)) goto label_0x154770;
    r3 = [(id)*(arg0 + 0x20) workID];
    r4 = hook_or_fn_0x14fea0(r3, arg1, arg2, arg3);
    r5 = [(id)*(arg0 + 0x20) workID];
    r6 = hook_or_fn_0x14ff18(r5, arg1, arg2, arg3);
    if (r4) goto label_0x15475c;
    r7 = [(id)r6 length];
    if (!r7) goto label_0x15476c;
    r8 = DKPrefBool(@"DYInsCommentSortEnabled", arg1, arg2, arg3);
    if (!r8) goto label_0x15476c;
    r9 = hook_or_fn_0x151320(*(arg0 + 0x20), r4, r6, 0);

label_0x154770: ;
    return *(arg0 + 0x20);

label_0x15475c: ;
label_0x15476c: ;
    return (DYVal)DYVal();
}

// [0x15477c..0x1547d0]
DYVal hook_or_fn_0x15477c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0[0x20]) goto label_0x1547a0;
    return (arg0[0x20][0x10])(arg0[0x20], arg1, arg2, arg3);

label_0x1547a0: ;
    if (!arg0[0x30][0x8][0x18]) goto label_0x1547b4;
    return (arg0[0x30][0x8][0x18])(arg1, arg0[0x38], arg2);

label_0x1547b4: ;
    if (!arg0[0x28]) goto label_0x1547c0;
    return (arg0[0x28][0x10])(arg0[0x28], arg1, arg2);
    return arg1;

label_0x1547c0: ;
    return (DYVal)DYVal();
}

// [0x1547d0..0x1547f0]
DYVal hook_or_fn_0x1547d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 7, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 7, arg3);
    return __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
}

// [0x1547f0..0x154850] // GlobalBlock struct @ 0x73e9d0
DYVal __global_block_invoke_0x1547f0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = hook_or_fn_0x1504e4(arg1, @"viewModel", arg2, arg3);
    if (!r1) goto label_0x154840;
    r2 = hook_or_fn_0x150594(r1, 1, arg2, arg3);
    r3 = [(id)r2 setListController:arg1];
    r4 = [(id)r2 setBusy:1];
    return arg1;

label_0x154840: ;
    return (DYVal)DYVal();
}

// [0x154850..0x154888]
DYVal hook_or_fn_0x154850(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0[0x28][0x8][0x18]) goto label_0x154870;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);

label_0x154870: ;
    if (!arg0[0x20]) goto label_0x15487c;
    return (arg0[0x20][0x10])(arg0[0x20], arg1);

label_0x15487c: ;
    return arg1;
}

// [0x154888..0x1548bc] // GlobalBlock struct @ 0x73e9b0
DYVal __global_block_invoke_0x154888(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x150594(arg1, 1, arg2, arg3);
    r2 = [(id)r1 setResetPending:1];
    return r1;
}

// [0x1548bc..0x154a08] // Keys: DYInsCommentSortEnabled | Refs: NSArray
DYVal hook_or_fn_0x1548bc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v30, v8;
    *arg2 = 0;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, v30);
    if (!(r2 & 1)) goto label_0x1549f4;
    r3 = hook_or_fn_0x150594(arg0, 1, arg2, v30);
    r4 = [(id)r3 applying];
    if (!r4) goto label_0x15491c;
    goto label_0x1549ec;
    r5 = hook_or_fn_0x15064c(arg1, arg0, arg2, v30);
    if (!r5) goto label_0x154940;
    goto label_0x154954;

label_0x154940: ;
    r6 = [(id)r3 workID];

label_0x154954: ;
    r7 = hook_or_fn_0x14fea0(r6);
    r8 = hook_or_fn_0x14ff18(r6);
    r9 = hook_or_fn_0x151830(r3, arg1, r7, r8);
    r10 = DKPrefBool(@"DYInsCommentSortEnabled", arg1, r7, r8);
    if (!r10) goto label_0x1549d8;
    if (r7) goto label_0x1549b8;
    r11 = [(id)r8 length];
    if (!r11) goto label_0x1549d8;

label_0x1549b8: ;
    if (r9) goto label_0x1549d8;
    if (v8 < 2) goto label_0x1549d8;
    *arg2 = 1;
    return arg1;

label_0x15491c: ;
label_0x1549d8: ;
label_0x1549ec: ;
label_0x1549f4: ;
    return (DYVal)DYVal();
}

// [0x154a08..0x154a8c]
DYVal hook_or_fn_0x154a08(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0;
    DYVal v29;
    r1 = hook_or_fn_0x150594(arg0, 0, arg2, arg3);
    if (!r1) goto label_0x154a80;
    r2 = [(id)r1 applying];
    if ((r2 & 1)) goto label_0x154a80;
    if (!arg1) goto label_0x154a7c;
    r3 = [(id)r1 busy];
    if (!r3) goto label_0x154a54;
    r4 = [(id)r1 setPending:1];
    goto label_0x154a7c;
    *(v29 - 0x18) = /* weak */ r1;
    r5 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0, 1, arg3);

label_0x154a7c: ;
    r6 = hook_or_fn_0x152a94();
    return r1;

label_0x154a54: ;
label_0x154a80: ;
    return (DYVal)DYVal();
}

// [0x154a8c..0x154b20]
DYVal hook_or_fn_0x154a8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    if (!*(arg0 + 0x20)) goto label_0x154b14;
    r1 = [(id)*(arg0 + 0x20) applying];
    if ((r1 & 1)) goto label_0x154b14;
    r2 = [(id)*(arg0 + 0x20) busy];
    if ((r2 & 1)) goto label_0x154b14;
    r3 = [(id)*(arg0 + 0x20) workID];
    r4 = hook_or_fn_0x14fea0(r3, arg1, arg2, arg3);
    r5 = [(id)*(arg0 + 0x20) workID];
    r6 = hook_or_fn_0x14ff18(r5, arg1, arg2, arg3);
    if (r4) goto label_0x154b08;
    r7 = [(id)r6 length];
    if (!r7) goto label_0x154b10;
    r8 = hook_or_fn_0x151320(*(arg0 + 0x20), 0, r6, 0);

label_0x154b14: ;
    return *(arg0 + 0x20);

label_0x154b08: ;
label_0x154b10: ;
    return (DYVal)DYVal();
}

// [0x154b20..0x154c38] // GlobalBlock struct @ 0x73e990 | Keys: DYInsCommentSortEnabled | Refs: UIView, UIViewController
DYVal __global_block_invoke_0x154b20(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    r1 = DKPrefBool(@"DYInsCommentSortEnabled", arg1, arg2, arg3);
    if (!r1) goto label_0x154c2c;
    r2 = [UIView class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x154c2c;
    r4 = hook_or_fn_0x150aac(arg1, r2, arg2, arg3);
    if ((r4 & 1)) goto label_0x154b6c;
    r5 = hook_or_fn_0x150b44(arg1, r2, arg2, arg3);
    if (!r5) goto label_0x154c28;
    r6 = [(id)arg1 nextResponder];

label_0x154b9c: ;
    if (0 hi 23) goto label_0x154bfc;
    if (!r6) goto label_0x154bfc;
    r7 = [UIViewController class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, r6, r7);
    if (!(r8 & 1)) goto label_0x154bd4;
    r9 = hook_or_fn_0x150a34(r6, @"CommentContainerInnerViewController");
    if ((r9 & 1)) goto label_0x154bf4;
    r10 = hook_or_fn_0x150a34(r6, @"AWECommentContainerViewController");
    if (r10) goto label_0x154bf4;

label_0x154bd4: ;
    r11 = [(id)r6 nextResponder];
    goto label_0x154b9c;
    if (!r11) goto label_0x154c24;
    r12 = hook_or_fn_0x154c38(r11, 1);
    r13 = [(id)r12 scheduleLayout];

label_0x154c2c: ;
    return arg1;

label_0x154b6c: ;
label_0x154bf4: ;
label_0x154bfc: ;
label_0x154c24: ;
label_0x154c28: ;
    return (DYVal)DYVal();
}

// [0x154c38..0x154cb8] // Refs: DICommentSortPanel
DYVal hook_or_fn_0x154c38(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    if (!arg0) goto label_0x154ca4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, g_data_0x88a618, arg2, arg3);
    if (!arg1) goto label_0x154ca8;
    if (r1) goto label_0x154ca8;
    r2 = hook_or_fn_0x1502d8(r1, g_data_0x88a618, arg2, arg3);
    r3 = [DICommentSortPanel new];
    r4 = [(id)r3 setContainerVC:arg0];
    r5 = DY_SDK_CALL(objc_setAssociatedObject, arg0, g_data_0x88a618, r3, 1);
    r6 = [(id)g_data_0x88d310 addObject:r3];
    goto label_0x154ca8;

label_0x154ca4: ;
    return 0;

label_0x154ca8: ;
    return (DYVal)DYVal();
}

// [0x154cb8..0x154d88]
DYVal hook_or_fn_0x154cb8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x40, local_0x8;
    DYVal v30;
    r1 = DY_SDK_CALL(class_getInstanceMethod, arg0, arg1, arg2, v30);
    if (!r1) goto label_0x154d74;
    r2 = hook_or_fn_0x152830(r1, @[@"Bc"], arg2, v30);
    if (!r2) goto label_0x154d74;
    r3 = hook_or_fn_0x1542b0(arg0, arg1, arg2, v30);
    if (!r3) goto label_0x154d74;
    r4 = DY_SDK_CALL(method_getImplementation, r1, arg1, arg2, v30);
    r5 = DY_SDK_CALL(imp_implementationWithBlock, &local_0x8, arg1, arg2, v30);
    r6 = DY_SDK_CALL(method_getTypeEncoding, r1, arg1, arg2, v30);
    DY_SDK_CALL(class_addMethod, arg0, arg1, r5, r6);
    if ((arg0 & 1)) goto label_0x154d6c;
    DY_SDK_CALL(method_setImplementation, r1, r5, r5, r6);
    g_data_0x154eb4 = r1;
    r7 = __Block_object_dispose(&local_0x40, 8, r5, r6);
    return arg2;
    r8 = __Block_object_dispose(&local_0x40, 8, r5, r6);
    r9 = __Unwind_Resume(arg2, 8, r5, r6);

label_0x154d6c: ;
label_0x154d74: ;
    return (DYVal)DYVal();
}

// [0x154d88..0x154dc8] // GlobalBlock struct @ 0x73e910 | Keys: DYInsCommentSortEnabled
DYVal __global_block_invoke_0x154d88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DKPrefBool(@"DYInsCommentSortEnabled", arg1, arg2, arg3);
    if (!r1) goto label_0x154dbc;
    r2 = hook_or_fn_0x154c38(arg1, 1, arg2, arg3);
    r3 = [(id)r2 scheduleLayout];

label_0x154dbc: ;
    return arg1;
}

// [0x154dc8..0x154e04] // GlobalBlock struct @ 0x73e8f0
DYVal __global_block_invoke_0x154dc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x154c38(arg1, 0, arg2, arg3);
    if (!r1) goto label_0x154df8;
    r2 = [(id)r1 setVisible:0];

label_0x154df8: ;
    return r1;
}

// [0x154e04..0x154e54] // GlobalBlock struct @ 0x73e8d0 | Refs: DICommentSortPopoverOverlay
DYVal __global_block_invoke_0x154e04(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [DICommentSortPopoverOverlay dismissActive];
    r2 = hook_or_fn_0x154c38(arg1, 0, arg2, arg3);
    if (!r2) goto label_0x154e48;
    r3 = [(id)r2 setVisible:0];

label_0x154e48: ;
    return r2;
}

// [0x154e54..0x154e9c] // GlobalBlock struct @ 0x73e8b0 | Keys: DYInsCommentSortEnabled
DYVal __global_block_invoke_0x154e54(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DKPrefBool(@"DYInsCommentSortEnabled", arg1, arg2, arg3);
    if (!r1) goto label_0x154e90;
    r2 = hook_or_fn_0x154c38(arg1, 1, arg2, arg3);
    r3 = [(id)r2 setVisible:1];
    r4 = [(id)r2 scheduleLayout];

label_0x154e90: ;
    return arg1;
}

// [0x154e9c..0x154ee4]
DYVal hook_or_fn_0x154e9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    if (!arg0[0x28][0x8][0x18]) goto label_0x154ec4;
    return (arg0[0x28][0x8][0x18])(arg1, arg0[0x30], arg2, arg3);

label_0x154ec4: ;
    if (!arg0[0x20]) goto label_0x154ed8;
    r1 = (arg0[0x20][0x10])(arg0[0x20], arg1, arg2);

label_0x154ed8: ;
    return arg1;
}

// [0x154ee4..0x154f2c] // GlobalBlock struct @ 0x73e890 | Keys: DYInsCommentSortEnabled
DYVal __global_block_invoke_0x154ee4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DKPrefBool(@"DYInsCommentSortEnabled", arg1, arg2, arg3);
    if (!r1) goto label_0x154f20;
    r2 = hook_or_fn_0x154c38(arg1, 1, arg2, arg3);
    r3 = [(id)r2 setVisible:1];
    r4 = [(id)r2 scheduleLayout];

label_0x154f20: ;
    return arg1;
}

// [0x154f2c..0x154f30] // GlobalBlock struct @ 0x73e7a0
DYVal __global_block_invoke_0x154f2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x152a94(arg0, arg1, arg2, arg3);
}

// [0x154f30..0x154f88] // GlobalBlock struct @ 0x73e760 | Keys: DYInsCommentSortFrostTone
DYVal __global_block_invoke_0x154f30(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsCommentSortFrostTone", @"评论排序磨砂风格", @[@"跟随系统", @"浅色磨砂", @"深色磨砂"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x154f88, @[@"跟随系统", @"浅色磨砂", @"深色磨砂"], arg3);
    return r1;
}

// [0x154f88..0x154f8c] // GlobalBlock struct @ 0x73e780 | Refs: DICommentSortPopoverOverlay
DYVal __global_block_invoke_0x154f88(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [DICommentSortPopoverOverlay dismissActive];
}

// [0x154f8c..0x154fc4] // GlobalBlock struct @ 0x73e720 | Keys: DYInsCommentSortFrostBlur
DYVal __global_block_invoke_0x154f8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x4c3d6c(@"DYInsCommentSortFrostBlur", @"评论排序磨砂模糊度", @"调节磨砂材质的模糊强度（10% ~ 100%）", 10);
}

// [0x154fc4..0x154fc8] // GlobalBlock struct @ 0x73e740 | Refs: DICommentSortPopoverOverlay
DYVal __global_block_invoke_0x154fc4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [DICommentSortPopoverOverlay dismissActive];
}

// [0x154fc8..0x155020] // GlobalBlock struct @ 0x73e6e0 | Keys: DYInsCommentSortMenuStyle
DYVal __global_block_invoke_0x154fc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x4c37e0(@"DYInsCommentSortMenuStyle", @"评论排序弹窗材质", @[@"磨砂", @"标准液态", @"清透液态"], arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x155020, @[@"磨砂", @"标准液态", @"清透液态"], arg3);
    return r1;
}

// [0x155020..0x155034] // GlobalBlock struct @ 0x73e700 | Refs: DICommentSortPopoverOverlay
DYVal __global_block_invoke_0x155020(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = [DICommentSortPopoverOverlay dismissActive];
    return hook_or_fn_0x4b5278(r1, arg1, arg2, arg3);
}

// [0x155034..0x155088] // GlobalBlock struct @ 0x73e6a0 | Keys: DYInsCommentSortEnabled
DYVal __global_block_invoke_0x155034(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DKMakeSwitchSettingItem(@"DYInsCommentSortEnabled", @"评论排序", 0, arg3);
    r2 = DKSettingsAttachOnChangeBlock(r1, __global_block_0x155088, 0, arg3);
    return r1;
}

// [0x155088..0x1551a4] // GlobalBlock struct @ 0x73e6c0 | Keys: DYInsCommentSortEnabled | Refs: DICommentSortPopoverOverlay, TKKSChatBackingState
DYVal __global_block_invoke_0x155088(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0, local_0x40, local_0x88;
    DYVal stack_chk_guard, v29, v30, v8;
    r1 = hook_or_fn_0x1502d8(v30, arg1, arg2, arg3);
    r2 = DKPrefBool(@"DYInsCommentSortEnabled", arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x1550b8;
    r3 = hook_or_fn_0x153b4c(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x152a94(r3, arg1, arg2, arg3);
    goto label_0x15518c;
    r5 = [DICommentSortPopoverOverlay dismissActive];
    r6 = [(id)g_data_0x88d2f8 removeAllObjects];
    r7 = [(id)g_data_0x88d300 removeAllObjects];
    r8 = [(id)g_data_0x88d308 removeAllObjects];
    r9 = [(id)g_data_0x88d310 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (!r9) goto label_0x15511c;

label_0x1550f0: ;
    if ((*v8) == TKKSChatBackingState) goto label_0x155100;
    r10 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88d310);
    r11 = [(*v8)[0] detach];
    if ((0 + 1) < r9) goto label_0x1550f4;
    r12 = [(id)g_data_0x88d310 countByEnumeratingWithState:&local_0x40 objects:(v29 - 0xc8) count:16];
    if (r12) goto label_0x1550f0;
    r13 = [(id)g_data_0x88d318 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (!r13) goto label_0x155188;

label_0x15513c: ;
    if ((*v8) == g_data_0x88d000) goto label_0x15514c;
    r14 = DY_SDK_CALL(objc_enumerationMutation, g_data_0x88d318);

label_0x15514c: ;
    r15 = [v8[0] viewModel];
    if (!r15) goto label_0x155174;
    r16 = hook_or_fn_0x151320(v8[0], 0, 0, 0);
    if ((0 + 1) < r13) goto label_0x155140;
    r17 = [(id)g_data_0x88d318 countByEnumeratingWithState:&local_0x0 objects:&local_0x88 count:16];
    if (r17) goto label_0x15513c;

label_0x15518c: ;
    r18 = hook_or_fn_0x4b5278();
    if ((*stack_chk_guard) != v8) goto label_0x1551a0;
    return r18;

label_0x1551a0: ;

label_0x1550b8: ;
label_0x1550f4: ;
label_0x155100: ;
label_0x15511c: ;
label_0x155140: ;
label_0x155174: ;
label_0x155188: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSScrollableTableView

@implementation TKKSScrollableTableView

// [0x1551a4..0x155200]
- (BOOL)touchesShouldCancelInContentView:(id)touchesShouldCancelInContentView {
    DYVal r1, r2, r3;
    r1 = [UIControl class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, touchesShouldCancelInContentView, r1, touchesShouldCancelInContentView);
    if (!(r2 & 1)) goto label_0x1551d4;
    goto label_0x1551f0;

label_0x1551d4: ;
    r3 = [super touchesShouldCancelInContentView:touchesShouldCancelInContentView];
    return r3;

label_0x1551f0: ;
    return (BOOL)DYVal();
}

@end
