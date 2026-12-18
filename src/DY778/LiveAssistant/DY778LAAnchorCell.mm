// ============================================================================
//  DY778LAAnchorCell.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAAnchorCell : UITableViewCell <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x885610 | Instance Size: 136 bytes
//  Members   : 18 ivars, 22 properties, 45 methods, 2 helper/hook funcs
//  Class Refs: DY778LAIdentity, DY778LAMetric, NSArray, NSDate, NSMutableArray, NSNumber, NSString, UIColor (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2c673c..0x2c6884] // Refs: UIColor
DYVal hook_or_fn_0x2c673c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v0, v2;
    r1 = DYMsg(arg1, @selector(integerValue));
    if (r1 == 1) goto label_0x2c67a4;
    if (r1 == 2) goto label_0x2c6794;
    if (r1 != 3) goto label_0x2c684c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(systemTealColor));
    goto label_0x2c67b0;

label_0x2c6794: ;
    r3 = DYMsg(v0, @selector(systemIndigoColor));
    goto label_0x2c67b0;

label_0x2c67a4: ;
    r4 = DYMsg(v0, @selector(systemOrangeColor));

label_0x2c67b0: ;

label_0x2c67b4: ;
    r5 = DYMsg(@"#", @selector(stringByAppendingString:), arg1);
    r6 = DYMsg(arg0, @selector(setText:), r5);
    if (!1) goto label_0x2c67e4;

label_0x2c67e4: ;
    if ((r1 - 4) > -4) goto label_0x2c6808;
    r7 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r8 = DYMsg(arg0, @selector(setTextColor:), r7);
    if ((r1 - 4) > -4) goto label_0x2c6818;

label_0x2c6818: ;
    r9 = DYMsg(v0, @selector(colorWithAlphaComponent:), v2);
    r10 = DYMsg(arg0, @selector(setBackgroundColor:), r9);
    return arg0;

label_0x2c684c: ;
    r11 = DYMsg(v0, @selector(secondaryLabelColor));
    if (r9 > 0) goto label_0x2c67b4;
    goto label_0x2c67d4;

label_0x2c67d4: ;
label_0x2c6808: ;
    return (DYVal)DYVal();
}

// [0x2c6884..0x2c694c] // Refs: NSDate
DYVal hook_or_fn_0x2c6884(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d0 = 0.0;
    r1 = DYMsg(objc_getClass("NSDate"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x2c68ec;
    r3 = DYMsg(arg0, @selector(doubleValue));
    if (d0 <= 0.0) goto label_0x2c68e8;
    r4 = DYMsg(arg0, @selector(doubleValue));
    r5 = DYMsg(objc_getClass("NSDate"), @selector(dateWithTimeIntervalSince1970:), arg2);
    if (r5) goto label_0x2c68f4;

label_0x2c68dc: ;
    goto label_0x2c6920;

label_0x2c68e8: ;
    if (!0) goto label_0x2c68dc;

label_0x2c68f4: ;
    if (g_data_0x88e6a8 != -1) goto label_0x2c6934;

label_0x2c6904: ;
    r6 = DYMsg(g_data_0x88e6a0, @selector(stringFromDate:), 0);
    return r6;

label_0x2c6934: ;
    r7 = DYCallSDK(dispatch_once, 0x88e6a8, __global_block_0x2c694c);
    goto label_0x2c6904;

label_0x2c68ec: ;
label_0x2c6920: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAAnchorCell

@implementation DY778LAAnchorCell

// [0x2c403c..0x2c4830]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69;
    DYVal local_0x48, local_0x70, local_0x88, local_0x98, local_0xb8, local_0xc0, local_0xd8;
    DYVal stack_chk_guard, v29;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAnchorCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x2c47cc;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r5 = DYMsg(r1, @selector(setIsAccessibilityElement:), 0);
    r6 = DYMsg(r1, @selector(contentView));
    r7 = hook_or_fn_0x2c69e4(r6, @selector(initWithStyle:reuseIdentifier:), 0, reuseIdentifier);
    r8 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), r1, @selector(tapRoom));
    r9 = DYMsg(r8, @selector(setDelegate:), r1);
    r10 = DYMsg(r7, @selector(addGestureRecognizer:), r8);
    r11 = hook_or_fn_0x2c6a7c(r10, @selector(initWithStyle:reuseIdentifier:), r8, @selector(tapRoom));
    ((DY778LAAnchorCell *)(id)DYVal(r1))->_rank = r11;
    r12 = hook_or_fn_0x2c236c(((DY778LAAnchorCell *)(id)DYVal(r1))->_rank, @selector(initWithStyle:reuseIdentifier:), r8, @selector(tapRoom));
    ((DY778LAAnchorCell *)(id)DYVal(r1))->_avatar = r12;
    r13 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r14 = hook_or_fn_0x2bf874(r13, 0, r8, @selector(tapRoom));
    ((DY778LAAnchorCell *)(id)DYVal(r1))->_name = r14;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r16 = hook_or_fn_0x2bf874(r15, 0, r8, @selector(tapRoom));
    ((DY778LAAnchorCell *)(id)DYVal(r1))->_detail = r16;
    r17 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x80), 2);
    r18 = hook_or_fn_0x2bf950(r17, 1, (v29 - 0x80), 2);
    r19 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0x98), 3);
    r20 = DYMsg(DYMsg(objc_getClass("DY778LAIdentity"), @selector(alloc)), @selector(initWithArrangedSubviews:), r19);
    ((DY778LAAnchorCell *)(id)DYVal(r1))->_identity = r20;
    r21 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_identity, @selector(setSpacing:), r19);
    r22 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_identity, @selector(setAlignment:), 3);
    r23 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_identity, @selector(setIsAccessibilityElement:), 1);
    r24 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_identity, @selector(setAccessibilityTraits:), DYVal(UIAccessibilityTraitButton));
    *&local_0x70 = /* weak */ r1;
    r25 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_identity, @selector(setActivate:), &local_0x48);
    r26 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_rank, @selector(setContentCompressionResistancePriority:forAxis:), 0, 3);
    r27 = DYMsg(r18, @selector(setContentHuggingPriority:forAxis:), 0, 3);
    r28 = hook_or_fn_0x2c24e4(@"PK", @"bolt.fill", 0, r1);
    ((DY778LAAnchorCell *)(id)DYVal(r1))->_pk = r28;
    r29 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_pk, @selector(widthAnchor));
    r30 = DYMsg(r29, @selector(constraintEqualToConstant:), 0);
    r31 = DYMsg(r30, @selector(setPriority:), 0);
    r32 = DYMsg(r30, @selector(setActive:), 1);
    r33 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xa8), 2);
    r34 = hook_or_fn_0x2bf950(r33, 0, (v29 - 0xa8), 2);
    r35 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r36 = DYMsg(objc_getClass("UIColor"), @selector(systemIndigoColor));
    r37 = DYMsg(objc_getClass("UIColor"), @selector(systemTealColor));
    r38 = DYMsg(objc_getClass("UIColor"), @selector(systemPinkColor));
    r39 = DYMsg(objc_getClass("UIColor"), @selector(systemOrangeColor));
    r40 = DYMsg(objc_getClass("UIColor"), @selector(systemBlueColor));
    r41 = DYMsg(objc_getClass("UIColor"), @selector(systemPurpleColor));
    r42 = DYMsg(objc_getClass("UIColor"), @selector(systemPinkColor));
    r43 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), (v29 - 0xe0), 7);
    r44 = DYMsg(r43, @selector(count));
    if (0 >= r44) goto label_0x2c4530;
    r45 = DYMsg(@[@"人气", @"在线", @"新增粉丝", @"助力", @"累计观看", @"点赞", @"粉丝团人数"], @selector(objectAtIndexedSubscript:), 0);
    r46 = DYMsg(r43, @selector(objectAtIndexedSubscript:), 0);
    r47 = DYMsg(DYMsg(objc_getClass("DY778LAMetric"), @selector(alloc)), @selector(initWithTitle:tint:), r45, r46);
    r48 = DYMsg(r35, @selector(addObject:), r47);
    goto label_0x2c44cc;

label_0x2c4530: ;
    ((DY778LAAnchorCell *)(id)DYVal(r1))->_metrics = r35;
    r49 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_metrics, @selector(objectAtIndexedSubscript:), 0);
    r50 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_metrics, @selector(objectAtIndexedSubscript:), 1);
    r51 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_metrics, @selector(objectAtIndexedSubscript:), 2);
    r52 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xd8, 3);
    r53 = hook_or_fn_0x2bf950(r52, 0, &local_0xd8, 3);
    ((DY778LAAnchorCell *)(id)DYVal(r1))->_metricTop = r53;
    r54 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_metrics, @selector(objectAtIndexedSubscript:), 3);
    r55 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_metrics, @selector(objectAtIndexedSubscript:), 4);
    r56 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_metrics, @selector(objectAtIndexedSubscript:), 5);
    r57 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xc0, 3);
    r58 = hook_or_fn_0x2bf950(r57, 0, &local_0xc0, 3);
    ((DY778LAAnchorCell *)(id)DYVal(r1))->_metricBottom = r58;
    r59 = DYMsg(((DY778LAAnchorCell *)(id)DYVal(r1))->_metrics, @selector(objectAtIndexedSubscript:), 6);
    r60 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xb8, 1);
    r61 = hook_or_fn_0x2bf950(r60, 0, &local_0xb8, 1);
    ((DY778LAAnchorCell *)(id)DYVal(r1))->_metricClub = r61;
    r62 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x98, 4);
    r63 = hook_or_fn_0x2bf950(r62, 1, &local_0x98, 4);
    r64 = DYMsg(r63, @selector(setCustomSpacing:afterView:), r34, 4);
    r65 = hook_or_fn_0x2c021c(r63, r7, r34, 4);
    r66 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x88, 2);
    r67 = DYMsg(r1, @selector(setAccessibilityElements:), r66);
    r68 = DYMsg(r1, @selector(adaptMetrics));
    if (stack_chk_guard != &local_0x48) goto label_0x2c47f4;
    return r1;

label_0x2c47f4: ;
    goto label_0x2c4814;
    goto label_0x2c4814;
    goto label_0x2c4814;
    goto label_0x2c4814;
    goto label_0x2c4814;
    goto label_0x2c4814;
    goto label_0x2c4814;

label_0x2c4814: ;
    goto label_0x2c482c;
    r69 = __Unwind_Resume(&local_0x70);

label_0x2c44cc: ;
label_0x2c47cc: ;
label_0x2c482c: ;
    return (id)DYVal();
}

// [0x2c4830..0x2c4968]
- (void)adaptMetrics {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x0, local_0x40, local_0x58;
    DYVal stack_chk_guard, v30, v8;
    r1 = DYMsg(self, @selector(traitCollection));
    r2 = DYMsg(r1, @selector(preferredContentSizeCategory));
    r3 = DYCallSDK(UIContentSizeCategoryIsAccessibilityCategory, r2, v30);
    r4 = DYMsg(self, @selector(metricTop));
    r5 = DYMsg(self, @selector(metricBottom));
    r6 = DYMsg(self, @selector(metricClub));
    r7 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x40, 3);
    r8 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (!r8) goto label_0x2c4928;

label_0x2c48e8: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2c48f8;
    r9 = DYCallSDK(objc_enumerationMutation, r7);
    r10 = DYMsg((*DYVal(v8))[0], @selector(setAxis:), r3);
    r11 = DYMsg((*DYVal(v8))[0], @selector(setAlignment:), 0);
    r12 = DYMsg((*DYVal(v8))[0], @selector(setDistribution:), r5);
    if ((0 + 1) < r8) goto label_0x2c48ec;
    r13 = DYMsg(r7, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x58, 16);
    if (r13) goto label_0x2c48e8;
    r14 = DYMsg(self, @selector(name));
    r15 = DYMsg(r14, @selector(setNumberOfLines:), ((r3 == 0) ? 1 : (1 + 1)));
    if (stack_chk_guard != 1) goto label_0x2c4964;
    return;

label_0x2c4964: ;

label_0x2c48ec: ;
label_0x2c48f8: ;
label_0x2c4928: ;
    return;
}

// [0x2c4968..0x2c4998]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAnchorCell")), @selector(traitCollectionDidChange:), traitCollectionDidChange);
    r2 = DYMsg(self, @selector(adaptMetrics));
    return;
}

// [0x2c4998..0x2c4a3c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(shouldReceiveTouch, @selector(view));
    if (!r1) goto label_0x2c4a18;

label_0x2c49d0: ;
    r2 = DYMsg(gestureRecognizer, @selector(view));
    if (r1 == r2) goto label_0x2c4a18;
    r3 = DYMsg(objc_getClass("UIControl"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, r1, r3);
    if ((r4 & 1)) goto label_0x2c4a20;
    r5 = DYMsg(r1, @selector(superview));
    if (r5) goto label_0x2c49d0;

label_0x2c4a18: ;
    goto label_0x2c4a24;

label_0x2c4a20: ;
    return 0;

label_0x2c4a24: ;
    return (BOOL)DYVal();
}

// [0x2c4a3c..0x2c4acc]
- (void)tapPK {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(pk));
    r2 = DYMsg(r1, @selector(isHidden));
    if ((r2 & 1)) goto label_0x2c4ab8;
    r3 = DYMsg(self, @selector(pk));
    r4 = DYMsg(r3, @selector(isEnabled));
    if (!r4) goto label_0x2c4ab4;
    r5 = DYMsg(self, @selector(openPK));
    if (!r5) goto label_0x2c4ac4;
    r6 = DYMsg(self, @selector(openPK));
    (r6[0x10])(r6, _cmd);
    return;
    goto label_0x2c4ab8;

label_0x2c4ab8: ;
    return;

label_0x2c4ac4: ;
    return;

label_0x2c4ab4: ;
    return;
}

// [0x2c4acc..0x2c4b18]
- (void)tapRoom {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(openRoom));
    if (!r1) goto label_0x2c4b10;
    r2 = DYMsg(self, @selector(openRoom));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x2c4b10: ;
    return;
}

// [0x2c4b18..0x2c4b80]
- (void)prepareForReuse {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAAnchorCell")), @selector(prepareForReuse));
    r2 = DYMsg(self, @selector(setOpenPK:), 0);
    r3 = DYMsg(self, @selector(setOpenRoom:), 0);
    r4 = DYMsg(self, @selector(setRowKey:), 0);
    r5 = DYMsg(self, @selector(setBoundRow:), 0);
    r6 = DYMsg(self, @selector(avatar));
    r7 = hook_or_fn_0x214234(r6, NSArray0__struct, @"");
    return;
}

// [0x2c4b80..0x2c63d0]
- (void)bind:(id)bind current:(BOOL)current rankLoading:(BOOL)rankLoading roomLoading:(BOOL)roomLoading {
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
    DYVal r257, r258, r259, r260, r261, r262, r263, r264;
    DYVal local_0x100, local_0x140, local_0x150, local_0x158, local_0x1d8, local_0x1f0, local_0x80, local_0xc0;
    DYVal stack_chk_guard, v0, v29, v30, v8;
    double d8 = 0.0, d9 = 0.0;
    r1 = hook_or_fn_0x29c24c(bind, v30, bind, current);
    r2 = DYMsg(self, @selector(boundRow));
    if (r2 != bind) goto label_0x2c4c10;
    r3 = DYMsg(self, @selector(boundCurrent));
    if (current != r3) goto label_0x2c4c10;
    r4 = DYMsg(self, @selector(boundRankLoading));
    if (stack_chk_guard != r4) goto label_0x2c4c10;
    r5 = DYMsg(self, @selector(boundRoomLoading));
    if (stack_chk_guard == r5) goto label_0x2c6398;
    r6 = DYMsg(self, @selector(setBoundDisplayPreferences:), r1);
    r7 = DYMsg(self, @selector(setBoundRow:), bind);
    r8 = DYMsg(self, @selector(setBoundCurrent:), current);
    r9 = DYMsg(self, @selector(setBoundRankLoading:), current);
    r10 = DYMsg(self, @selector(setBoundRoomLoading:), current);
    r11 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"key");
    r12 = hook_or_fn_0x2a18cc(r11, v30, @"key", current);
    r13 = DYMsg(self, @selector(rowKey));
    r14 = DYMsg(r12, @selector(isEqual:), r13);
    if ((r14 & 1)) goto label_0x2c4d4c;
    r15 = DYMsg(self, @selector(metrics));
    r16 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xf0), 16);
    if (!r16) goto label_0x2c4d3c;

label_0x2c4cd0: ;

label_0x2c4cd4: ;
    if ((*DYVal(v8)) == (*stack_chk_guard)) goto label_0x2c4ce4;
    r17 = DYCallSDK(objc_enumerationMutation, r15);

label_0x2c4ce4: ;
    r18 = DYMsg(v8[0], @selector(value));
    r19 = DYMsg(r18, @selector(setText:), 0);
    r20 = DYMsg(v8[0], @selector(value));
    r21 = hook_or_fn_0x2bf654(r20, 0, 0);
    if ((0 + 1) < r16) goto label_0x2c4cd4;
    r22 = DYMsg(r15, @selector(countByEnumeratingWithState:objects:count:), &local_0x100, (v29 - 0xf0), 16);
    if (r22) goto label_0x2c4cd0;
    r23 = DYMsg(self, @selector(setRowKey:), r12);
    r24 = DYMsg(self, @selector(rank));
    r25 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"rank");
    r26 = hook_or_fn_0x2c673c(r24, r25, current, (v29 - 0xf0));
    r27 = hook_or_fn_0x29c0fc(@"anchorRank", r25, current, (v29 - 0xf0));
    r28 = DYMsg(self, @selector(rank));
    r29 = DYMsg(r28, @selector(setHidden:), current);
    r30 = hook_or_fn_0x29c0fc(@"anchorAvatar", r25, current, (v29 - 0xf0));
    r31 = DYMsg(self, @selector(avatar));
    r32 = DYMsg(r31, @selector(setHidden:), current);
    r33 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"name");
    r34 = hook_or_fn_0x2c24b0(r33, r25, @"name", (v29 - 0xf0));
    r35 = DYMsg(self, @selector(name));
    r36 = DYMsg(r35, @selector(setText:), ((r34 == 0) ? ((current != 0) ? DYVal(@"当前主播" ) : DYVal(@"昵称未公开")) : r34));
    r37 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"live");
    if (!r37) goto label_0x2c4eac;
    r38 = hook_or_fn_0x29c0fc(@"anchorStatus", r25, @"live", (v29 - 0xf0));
    if (!r38) goto label_0x2c4eac;
    r39 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"live");
    r40 = DYMsg(r39, @selector(boolValue));
    goto label_0x2c4eb0;

label_0x2c4eac: ;
    r41 = DYMsg(objc_getClass("NSMutableArray"), @selector(new));
    r42 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"error");
    if (!r42) goto label_0x2c4f94;
    r43 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"checked");
    if (!r43) goto label_0x2c4f6c;
    r44 = hook_or_fn_0x29c0fc(@"updatedAt", @"checked");
    if (!r44) goto label_0x2c4f6c;
    r45 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"checked");
    r46 = hook_or_fn_0x2c6884(r45, @"checked");
    r47 = DYMsg(@"上次 ", @selector(stringByAppendingString:), r46);
    r48 = DYMsg(r41, @selector(addObject:), r47);
    r49 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"error");
    r50 = DYMsg(r41, @selector(addObject:), r49);
    goto label_0x2c5028;

label_0x2c4f94: ;
    r51 = hook_or_fn_0x29c0fc(@"anchorHandle");
    if (!r51) goto label_0x2c501c;
    r52 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"handle");
    r53 = hook_or_fn_0x2c24b0(r52, @"handle");
    if (!r53) goto label_0x2c501c;
    r54 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"handle");
    r55 = DYMsg(@"@", @selector(stringByAppendingString:), r54);
    r56 = DYMsg(r41, @selector(addObject:), r55);

label_0x2c501c: ;
    if (!0) goto label_0x2c5028;
    r57 = DYMsg(r41, @selector(addObject:), 0);

label_0x2c5028: ;
    r58 = DYMsg(r41, @selector(componentsJoinedByString:), @" · ");
    r59 = DYMsg(self, @selector(detail));
    r60 = DYMsg(r59, @selector(setText:), r58);
    r61 = DYMsg(r41, @selector(count));
    r62 = DYMsg(self, @selector(detail));
    r63 = DYMsg(r62, @selector(setHidden:), (r61 == 0));
    r64 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"error");
    if (!r64) goto label_0x2c50b0;
    r65 = DYMsg(objc_getClass("UIColor"), @selector(systemOrangeColor));
    goto label_0x2c50bc;

label_0x2c50b0: ;
    r66 = DYMsg(v0, @selector(secondaryLabelColor));
    r67 = DYMsg(self, @selector(detail));
    r68 = DYMsg(r67, @selector(setTextColor:), r66);
    r69 = DYMsg(self, @selector(avatar));
    r70 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"avatarURLs");
    r71 = hook_or_fn_0x2a1970(r70, @"avatarURLs");
    r72 = DYMsg(self, @selector(rowKey));
    r73 = hook_or_fn_0x214234(r69, r71, r72);
    r74 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"popularityReading");
    r75 = DYMsg(r74, @selector(objectForKeyedSubscript:), @"label");
    r76 = DYMsg(self, @selector(metrics));
    r77 = DYMsg(r76, @selector(objectAtIndexedSubscript:), 0);
    r78 = DYMsg(r77, @selector(caption));
    r79 = DYMsg(r78, @selector(setText:), ((r75 == 0) ? DYVal(@"人气" ) : DYVal(r75)));
    r80 = DYMsg(self, @selector(metrics));
    r81 = DYMsg(r80, @selector(objectAtIndexedSubscript:), 0);
    r82 = DYMsg(r81, @selector(value));
    r83 = DYMsg(r82, @selector(setNumberOfLines:), 0);
    r84 = DYMsg(self, @selector(metrics));
    r85 = DYMsg(r84, @selector(objectAtIndexedSubscript:), 0);
    r86 = DYMsg(r85, @selector(value));
    r87 = DYMsg(r86, @selector(setLineBreakMode:), 1);
    r88 = DYMsg(@[@"popularity", @"online", @"newFollowers", @"help", @"total", @"likes"], @selector(arrayByAddingObject:), @"fanClubTotal");
    r89 = DYMsg(r88, @selector(count));
    if (0 >= r89) goto label_0x2c52d4;
    r90 = DYMsg(r88, @selector(objectAtIndexedSubscript:), 0);
    r91 = hook_or_fn_0x29c0fc(r90, r71, 0);
    r92 = DYMsg(self, @selector(metrics));
    r93 = DYMsg(r92, @selector(objectAtIndexedSubscript:), 0);
    r94 = DYMsg(r93, @selector(setHidden:), 0);
    goto label_0x2c5270;

label_0x2c52d4: ;
    r95 = DYMsg(self, @selector(name));
    r96 = DYMsg(r95, @selector(text));
    r97 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r96);
    r98 = DYMsg(self, @selector(rank));
    r99 = DYMsg(r98, @selector(isHidden));
    if ((r99 & 1)) goto label_0x2c5364;
    r100 = DYMsg(self, @selector(rank));
    r101 = DYMsg(r100, @selector(text));
    r102 = DYMsg(r97, @selector(addObject:), r101);

label_0x2c5364: ;
    r103 = DYMsg(self, @selector(detail));
    r104 = DYMsg(r103, @selector(text));
    r105 = DYMsg(r104, @selector(length));
    if (!r105) goto label_0x2c53cc;
    r106 = DYMsg(self, @selector(detail));
    r107 = DYMsg(r106, @selector(text));
    r108 = DYMsg(r97, @selector(addObject:), r107);

label_0x2c53cc: ;
    r109 = DYMsg(@[@"popularity", @"online", @"newFollowers", @"help", @"total", @"likes"], @selector(count));
    if (0 >= r109) goto label_0x2c5b68;
    r110 = DYMsg(@[@"popularity", @"online", @"newFollowers", @"help", @"total", @"likes"], @selector(objectAtIndexedSubscript:), 0);
    r111 = DYMsg(bind, @selector(objectForKeyedSubscript:), r110);
    r112 = hook_or_fn_0x2a18cc(r111, r110);
    if (!0) goto label_0x2c5454;
    if (0 != 1) goto label_0x2c554c;
    r113 = hook_or_fn_0x2b3818(r112, r110);
    goto label_0x2c570c;
    r114 = DYMsg(r113, @selector(objectForKeyedSubscript:), @"kind");
    r115 = DYMsg(r113, @selector(objectForKeyedSubscript:), @"value");
    r116 = DYMsg(r114, @selector(isEqual:), @"range");
    if (!r116) goto label_0x2c56a0;
    r117 = DYMsg(r113, @selector(objectForKeyedSubscript:), @"lowerBound");
    r118 = hook_or_fn_0x2b3e08(r117, 0, 0);
    r119 = DYMsg(r113, @selector(objectForKeyedSubscript:), @"upperBound");
    r120 = hook_or_fn_0x2b3e08(r119, 0, 1);
    r121 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@–%@");

label_0x2c5538: ;
    goto label_0x2c56e8;

label_0x2c554c: ;
    if (0 != 3) goto label_0x2c558c;
    r122 = DYMsg(r112, @selector(hasSuffix:), @"人助力");
    if (!r122) goto label_0x2c558c;
    r123 = DYMsg(r112, @selector(length));
    r124 = DYMsg(r112, @selector(substringToIndex:), (r123 - 3));
    r125 = hook_or_fn_0x2a19ac(r124, (r123 - 3));
    r126 = DYMsg(r125, @selector(length));
    if (!r126) goto label_0x2c56f0;
    r127 = DYMsg(r124, @selector(length));
    if (r127 < 5) goto label_0x2c56f4;
    r128 = DYMsg(r124, @selector(length));
    r129 = DYMsg(r124, @selector(length));
    r130 = DYMsg(r124, @selector(substringToIndex:), (((r128 > 8) ? DYVal(-8 ) : DYVal(-4)) + r129));
    r131 = DYMsg(r124, @selector(substringWithRange:), (((r128 > 8) ? DYVal(-8 ) : DYVal(-4)) + r129));
    r132 = DYMsg(r131, @selector(isEqual:), @"0");
    if ((r132 & 1)) goto label_0x2c5648;
    r133 = DYMsg(@".", @selector(stringByAppendingString:), r131);

label_0x2c5648: ;
    r134 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@%@%@");
    if ((r132 & 1)) goto label_0x2c568c;
    goto label_0x2c56fc;
    r135 = DYMsg(objc_getClass("NSString"), @selector(length));
    if (!r135) goto label_0x2c586c;
    r136 = DYMsg(r133, @selector(isEqual:), @"floor");
    if (!r136) goto label_0x2c5774;
    r137 = hook_or_fn_0x2b3e08(objc_getClass("NSString"), 0, 0);
    r138 = DYMsg(r137, @selector(stringByAppendingString:), @"+");

label_0x2c56e4: ;

label_0x2c56e8: ;
    goto label_0x2c5870;
    if (0 == 3) goto label_0x2c58a4;

label_0x2c570c: ;
    r139 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"roomNeedsLogin");
    r140 = DYMsg(r139, @selector(boolValue));
    if (!r140) goto label_0x2c5758;
    r141 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"checked");
    if (!r141) goto label_0x2c5760;
    goto label_0x2c576c;

label_0x2c5758: ;
    goto label_0x2c58c8;
    r142 = DYMsg(r138, @selector(length));
    goto label_0x2c58c8;

label_0x2c5774: ;
    r143 = DYMsg(r133, @selector(isEqual:), @"exact");
    if (!r143) goto label_0x2c5810;
    r144 = hook_or_fn_0x2a19ac((r142 != 0), @"exact");
    r145 = DYMsg(r144, @selector(length));
    if (!r145) goto label_0x2c5868;
    r146 = hook_or_fn_0x2b3c84((r142 != 0), @"exact");
    if (v8 > 0x270) goto label_0x2c5b1c;
    r147 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), r146);
    r148 = DYMsg(r147, @selector(stringValue));
    r149 = hook_or_fn_0x2b3818(r148, r146);
    goto label_0x2c56e4;

label_0x2c5810: ;
    r150 = DYMsg(r133, @selector(isEqual:), @"rounded");
    r151 = hook_or_fn_0x2b3e08((r142 != 0), 1, 0);
    r152 = DYMsg(((r150 != 0) ? DYVal(@"≈" ) : DYVal(@"")), @selector(stringByAppendingString:), r151);
    goto label_0x2c5538;

label_0x2c5868: ;

label_0x2c586c: ;
    r153 = DYMsg(0, @selector(stringByReplacingOccurrencesOfString:withString:), @"–", @"–\n");

label_0x2c58a4: ;
    r154 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"rankNeedsLogin");
    r155 = DYMsg(r154, @selector(boolValue));

label_0x2c58c8: ;
    if (0 == 3) goto label_0x2c58d8;
    if (0) goto label_0x2c58dc;

label_0x2c58d8: ;

label_0x2c58dc: ;
    if (!r152) goto label_0x2c593c;
    if (!0) goto label_0x2c5994;
    if (0 != 2) goto label_0x2c5950;
    r156 = DYMsg(r153, @selector(length));
    if (((r156 != 0) & 1)) goto label_0x2c5950;
    r157 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"error");
    goto label_0x2c5944;

label_0x2c593c: ;

label_0x2c5950: ;
    r158 = DYMsg(self, @selector(metrics));
    r159 = DYMsg(r158, @selector(objectAtIndexedSubscript:), 0);
    r160 = DYMsg(r159, @selector(setDisplay:loading:), @"登录状态未就绪", 0);
    if (!r152) goto label_0x2c59dc;
    if (!0) goto label_0x2c59c8;
    goto label_0x2c5a04;
    r161 = DYMsg(@"登录状态未就绪", @selector(length));
    if (((r161 != 0) & 1)) goto label_0x2c5950;
    r162 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"error");
    if (!r162) goto label_0x2c5b10;
    goto label_0x2c5950;

label_0x2c59c8: ;
    r163 = DYMsg(@"登录状态未就绪", @selector(isEqual:), @"未公开");
    if (!(r163 & 1)) goto label_0x2c59e8;
    goto label_0x2c5a1c;

label_0x2c59e8: ;
    r164 = DYMsg(r74, @selector(objectForKeyedSubscript:), @"text");

label_0x2c5a04: ;
    r165 = hook_or_fn_0x2c24b0();
    if (0) goto label_0x2c5a1c;

label_0x2c5a1c: ;
    r166 = DYMsg(self, @selector(metrics));
    r167 = DYMsg(r166, @selector(objectAtIndexedSubscript:), 0);
    r168 = DYMsg(r167, @selector(isHidden));
    if ((r168 & 1)) goto label_0x2c5af0;
    r169 = DYMsg(self, @selector(metrics));
    r170 = DYMsg(r169, @selector(objectAtIndexedSubscript:), 0);
    r171 = DYMsg(r170, @selector(caption));
    r172 = DYMsg(r171, @selector(text));
    r173 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@ %@");
    r174 = DYMsg(r97, @selector(addObject:), r173);
    goto label_0x2c53d8;

label_0x2c5b10: ;
    goto label_0x2c5944;

label_0x2c5b1c: ;
    r175 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%llu.%02u万");
    goto label_0x2c5870;

label_0x2c5b68: ;
    r176 = DYMsg(self, @selector(metrics));
    r177 = DYMsg(r176, @selector(objectAtIndexedSubscript:), 0);
    r178 = DYMsg(r177, @selector(isHidden));
    if ((r178 & 1)) goto label_0x2c5c28;
    r179 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"rankNeedsLogin");
    r180 = DYMsg(r179, @selector(boolValue));
    if (!(r180 & 1)) goto label_0x2c5bb8;
    goto label_0x2c5c28;

label_0x2c5bb8: ;
    r181 = DYMsg(r74, @selector(objectForKeyedSubscript:), @"lowerBound");
    r182 = DYMsg(r181, @selector(length));
    if (!r182) goto label_0x2c5c30;
    r183 = DYMsg(r74, @selector(objectForKeyedSubscript:), @"lowerBound");
    r184 = DYMsg(@"人气至少 ", @selector(stringByAppendingString:), r183);
    r185 = DYMsg(r97, @selector(addObject:), r184);

label_0x2c5c30: ;
    r186 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"fanClubLoading");
    r187 = DYMsg(r186, @selector(boolValue));
    r188 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"fanClubTotal");
    r189 = hook_or_fn_0x2a19ac(r188, @"fanClubTotal");
    r190 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"fanClubGuest");
    r191 = DYMsg(r190, @selector(boolValue));
    r192 = DYMsg(self, @selector(metrics));
    r193 = DYMsg(r192, @selector(objectAtIndexedSubscript:), 6);
    r194 = DYMsg(r189, @selector(length));
    if (!r194) goto label_0x2c5d00;
    r195 = hook_or_fn_0x2b3818(r189, 6);
    goto label_0x2c5d10;

label_0x2c5d00: ;
    r196 = DYMsg(r193, @selector(setDisplay:loading:), ((r187 != 0) ? DYVal(@"" ) : DYVal(r195)), r187);
    if (!r194) goto label_0x2c5d24;
    r197 = DYMsg(self, @selector(metrics));
    r198 = DYMsg(r197, @selector(objectAtIndexedSubscript:), 6);
    r199 = DYMsg(r198, @selector(isHidden));
    if ((r199 & 1)) goto label_0x2c5df8;
    if (!(r187 & 1)) goto label_0x2c5d74;
    goto label_0x2c5dbc;

label_0x2c5d74: ;
    r200 = DYMsg(self, @selector(metrics));
    r201 = DYMsg(r200, @selector(objectAtIndexedSubscript:), 6);
    r202 = DYMsg(r201, @selector(value));
    r203 = DYMsg(r202, @selector(text));

label_0x2c5dbc: ;
    r204 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"粉丝团人数 %@");
    r205 = DYMsg(r97, @selector(addObject:), r204);
    if ((r187 & 1)) goto label_0x2c5df8;
    r206 = DYMsg(self, @selector(metrics));
    r207 = DYMsg(r206, @selector(objectAtIndexedSubscript:), 6);
    r208 = DYMsg(r207, @selector(isHidden));
    if (!(r208 & 1)) goto label_0x2c5e2c;
    goto label_0x2c5e80;

label_0x2c5e2c: ;
    r209 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"fanClubError");
    r210 = DYMsg(r209, @selector(length));
    if (!r210) goto label_0x2c5e84;
    r211 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"fanClubError");
    r212 = DYMsg(r97, @selector(addObject:), r211);
    r213 = DYMsg(self, @selector(metricTop));
    r214 = DYMsg(self, @selector(metricBottom));
    r215 = DYMsg(self, @selector(metricClub));
    r216 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x1d8, 3);
    r217 = DYMsg(r216, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1f0, 16);
    if (!r217) goto label_0x2c5fc0;

label_0x2c5f08: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2c5f18;
    r218 = DYCallSDK(objc_enumerationMutation, r216);

label_0x2c5f18: ;
    r219 = DYMsg(v8[0], @selector(arrangedSubviews));
    r220 = DYMsg(r219, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x158, 16);
    if (!r220) goto label_0x2c5f90;

label_0x2c5f50: ;

label_0x2c5f54: ;
    if ((*DYVal(v8)) == (*DYVal(v8))) goto label_0x2c5f64;
    r221 = DYCallSDK(objc_enumerationMutation, r219);

label_0x2c5f64: ;
    r222 = DYMsg(v8[0], @selector(isHidden));
    if (!r222) goto label_0x2c5f98;
    if ((0 + 1) < r220) goto label_0x2c5f54;
    r223 = DYMsg(r219, @selector(countByEnumeratingWithState:objects:count:), &local_0x80, &local_0x158, 16);
    if (r223) goto label_0x2c5f50;

label_0x2c5f90: ;
    goto label_0x2c5f9c;

label_0x2c5f98: ;
    r224 = DYMsg(v8[0], @selector(setHidden:), 0);
    if ((0 + 1) < r217) goto label_0x2c5f0c;
    r225 = DYMsg(r216, @selector(countByEnumeratingWithState:objects:count:), &local_0xc0, &local_0x1f0, 16);
    if (r225) goto label_0x2c5f08;
    r226 = DYMsg(r97, @selector(componentsJoinedByString:), @"，");
    r227 = DYMsg(self, @selector(identity));
    r228 = DYMsg(r227, @selector(setAccessibilityLabel:), r226);
    r229 = DYMsg(self, @selector(identity));
    r230 = DYMsg(r229, @selector(setAccessibilityHint:), @"查看进入该主播直播间的选项");
    r231 = DYMsg(self, @selector(name));
    r232 = DYMsg(r231, @selector(text));
    r233 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"查看%@的 PK 与贡献");
    r234 = DYMsg(self, @selector(pk));
    r235 = DYMsg(r234, @selector(setAccessibilityLabel:), r233);
    r236 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r237 = DYMsg(r236, @selector(timeIntervalSince1970));
    r238 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"pkChecked");
    r239 = DYMsg(r238, @selector(doubleValue));
    r240 = hook_or_fn_0x29c0fc(@"pkEntry", @"pkChecked", &local_0x1f0);
    if (!r240) goto label_0x2c6178;
    r241 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"pkActive");
    r242 = DYMsg(r241, @selector(boolValue));
    if (!r242) goto label_0x2c6184;
    if ((d8 - d9) > 0.0) goto label_0x2c6184;
    if ((d8 - d9) > 45) goto label_0x2c6184;
    r243 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"live");
    if (!r243) goto label_0x2c6388;
    r244 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"live");
    r245 = DYMsg(r244, @selector(boolValue));
    goto label_0x2c6188;

label_0x2c6180: ;
    goto label_0x2c6188;

label_0x2c6184: ;

label_0x2c6188: ;
    r246 = DYMsg(self, @selector(pk));
    r247 = DYMsg(r246, @selector(setHidden:), 1);
    if (!0) goto label_0x2c61e0;
    if (0) goto label_0x2c61e4;

label_0x2c61b0: ;
    if (!r240) goto label_0x2c61b8;

label_0x2c61b8: ;
    r248 = DYMsg(self, @selector(pk));
    r249 = DYMsg(r248, @selector(isHidden));
    if (!(r249 & 1)) goto label_0x2c61f0;
    goto label_0x2c6228;

label_0x2c61e0: ;
    if (!0) goto label_0x2c61b0;
    if (r248) goto label_0x2c61b4;
    goto label_0x2c61b8;

label_0x2c61f0: ;
    r250 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"room");
    r251 = hook_or_fn_0x2c24b0(r250, @"room");
    if (!r251) goto label_0x2c6350;

label_0x2c6228: ;
    r252 = DYMsg(self, @selector(pk));
    r253 = DYMsg(r252, @selector(setEnabled:), 1);
    if (!0) goto label_0x2c624c;

label_0x2c624c: ;
    if ((r249 & 1)) goto label_0x2c625c;
    r254 = DYMsg(self, @selector(pk));
    r255 = DYMsg(r254, @selector(isHidden));
    r256 = DYMsg(self, @selector(identity));
    if (!r255) goto label_0x2c62b8;
    r257 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x150, 1);
    goto label_0x2c62f0;

label_0x2c62b8: ;
    r258 = DYMsg(self, @selector(pk));
    r259 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x140, 2);
    r260 = DYMsg(self, @selector(setAccessibilityElements:), r259);
    if ((r255 & 1)) goto label_0x2c6304;
    if (stack_chk_guard != @selector(iconOnlyMode)) goto label_0x2c63cc;
    return;

label_0x2c6350: ;
    r261 = DYMsg(r258, @selector(objectForKeyedSubscript:), @"sec");
    r262 = hook_or_fn_0x2c24b0(r261, @"sec");
    goto label_0x2c6228;

label_0x2c6388: ;
    goto label_0x2c6180;

label_0x2c6398: ;
    r263 = DYMsg(r254, @selector(boundDisplayPreferences));
    r264 = DYMsg(r263, @selector(isEqual:), r1);
    if (!(r264 & 1)) goto label_0x2c4c14;
    goto label_0x2c6334;

label_0x2c63cc: ;

label_0x2c4c10: ;
label_0x2c4c14: ;
label_0x2c4d3c: ;
label_0x2c4d4c: ;
label_0x2c4eb0: ;
label_0x2c4f6c: ;
label_0x2c50bc: ;
label_0x2c5270: ;
label_0x2c53d8: ;
label_0x2c5454: ;
label_0x2c558c: ;
label_0x2c568c: ;
label_0x2c56a0: ;
label_0x2c56f0: ;
label_0x2c56f4: ;
label_0x2c56fc: ;
label_0x2c5760: ;
label_0x2c576c: ;
label_0x2c5870: ;
label_0x2c5944: ;
label_0x2c5994: ;
label_0x2c59dc: ;
label_0x2c5af0: ;
label_0x2c5c28: ;
label_0x2c5d10: ;
label_0x2c5d24: ;
label_0x2c5df8: ;
label_0x2c5e80: ;
label_0x2c5e84: ;
label_0x2c5f0c: ;
label_0x2c5f9c: ;
label_0x2c5fc0: ;
label_0x2c6178: ;
label_0x2c61b4: ;
label_0x2c61e4: ;
label_0x2c625c: ;
label_0x2c62f0: ;
label_0x2c6304: ;
label_0x2c6334: ;
    return;
}

// [0x2c63d0..0x2c63dc]
- (id /* block */)openPK {
    return self->_openPK;
}

// [0x2c63dc..0x2c63e8]
- (void)setOpenPK:(id /* block */)openPK {
    self->_openPK = openPK;
    return;
}

// [0x2c63e8..0x2c63f4]
- (id /* block */)openRoom {
    return self->_openRoom;
}

// [0x2c63f4..0x2c6400]
- (void)setOpenRoom:(id /* block */)openRoom {
    self->_openRoom = openRoom;
    return;
}

// [0x2c6400..0x2c640c]
- (id)rowKey {
    return self->_rowKey;
}

// [0x2c640c..0x2c6418]
- (void)setRowKey:(id)rowKey {
    self->_rowKey = rowKey;
    return;
}

// [0x2c6418..0x2c6424]
- (id)boundRow {
    return self->_boundRow;
}

// [0x2c6424..0x2c6450]
- (void)setBoundRow:(id)boundRow {
    self->_boundRow = boundRow;
    return;
}

// [0x2c6450..0x2c645c]
- (id)boundDisplayPreferences {
    return self->_boundDisplayPreferences;
}

// [0x2c645c..0x2c6468]
- (void)setBoundDisplayPreferences:(id)boundDisplayPreferences {
    self->_boundDisplayPreferences = boundDisplayPreferences;
    return;
}

// [0x2c6468..0x2c6474]
- (BOOL)boundCurrent {
    return self->_boundCurrent;
}

// [0x2c6474..0x2c6480]
- (void)setBoundCurrent:(BOOL)boundCurrent {
    self->_boundCurrent = boundCurrent;
    return;
}

// [0x2c6480..0x2c648c]
- (BOOL)boundRankLoading {
    return self->_boundRankLoading;
}

// [0x2c648c..0x2c6498]
- (void)setBoundRankLoading:(BOOL)boundRankLoading {
    self->_boundRankLoading = boundRankLoading;
    return;
}

// [0x2c6498..0x2c64a4]
- (BOOL)boundRoomLoading {
    return self->_boundRoomLoading;
}

// [0x2c64a4..0x2c64b0]
- (void)setBoundRoomLoading:(BOOL)boundRoomLoading {
    self->_boundRoomLoading = boundRoomLoading;
    return;
}

// [0x2c64b0..0x2c64bc]
- (id)rank {
    return self->_rank;
}

// [0x2c64bc..0x2c64e8]
- (void)setRank:(id)rank {
    self->_rank = rank;
    return;
}

// [0x2c64e8..0x2c64f4]
- (id)name {
    return self->_name;
}

// [0x2c64f4..0x2c6520]
- (void)setName:(id)name {
    self->_name = name;
    return;
}

// [0x2c6520..0x2c652c]
- (id)detail {
    return self->_detail;
}

// [0x2c652c..0x2c6558]
- (void)setDetail:(id)detail {
    self->_detail = detail;
    return;
}

// [0x2c6558..0x2c6564]
- (id)avatar {
    return self->_avatar;
}

// [0x2c6564..0x2c6590]
- (void)setAvatar:(id)avatar {
    self->_avatar = avatar;
    return;
}

// [0x2c6590..0x2c659c]
- (id)pk {
    return self->_pk;
}

// [0x2c659c..0x2c65c8]
- (void)setPk:(id)pk {
    self->_pk = pk;
    return;
}

// [0x2c65c8..0x2c65d4]
- (id)metrics {
    return self->_metrics;
}

// [0x2c65d4..0x2c6600]
- (void)setMetrics:(id)metrics {
    self->_metrics = metrics;
    return;
}

// [0x2c6600..0x2c660c]
- (id)metricTop {
    return self->_metricTop;
}

// [0x2c660c..0x2c6638]
- (void)setMetricTop:(id)metricTop {
    self->_metricTop = metricTop;
    return;
}

// [0x2c6638..0x2c6644]
- (id)metricBottom {
    return self->_metricBottom;
}

// [0x2c6644..0x2c6670]
- (void)setMetricBottom:(id)metricBottom {
    self->_metricBottom = metricBottom;
    return;
}

// [0x2c6670..0x2c667c]
- (id)metricClub {
    return self->_metricClub;
}

// [0x2c667c..0x2c66a8]
- (void)setMetricClub:(id)metricClub {
    self->_metricClub = metricClub;
    return;
}

// [0x2c66a8..0x2c66b4]
- (id)identity {
    return self->_identity;
}

// [0x2c66b4..0x2c66e0]
- (void)setIdentity:(id)identity {
    self->_identity = identity;
    return;
}


@end
