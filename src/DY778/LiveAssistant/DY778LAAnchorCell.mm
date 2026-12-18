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
    r1 = [(id)arg1 integerValue];
    if (r1 == 1) goto label_0x2c67a4;
    if (r1 == 2) goto label_0x2c6794;
    if (r1 != 3) goto label_0x2c684c;
    r2 = [UIColor systemTealColor];
    goto label_0x2c67b0;

label_0x2c6794: ;
    r3 = [(id)v0 systemIndigoColor];
    goto label_0x2c67b0;

label_0x2c67a4: ;
    r4 = [(id)v0 systemOrangeColor];

label_0x2c67b0: ;

label_0x2c67b4: ;
    r5 = [@"#" stringByAppendingString:arg1];
    r6 = [(id)arg0 setText:r5];
    if (!1) goto label_0x2c67e4;

label_0x2c67e4: ;
    if ((r1 - 4) hi -4) goto label_0x2c6808;
    r7 = [UIColor labelColor];
    r8 = [(id)arg0 setTextColor:r7];
    if ((r1 - 4) hi -4) goto label_0x2c6818;

label_0x2c6818: ;
    r9 = [(id)v0 colorWithAlphaComponent:v2];
    r10 = [(id)arg0 setBackgroundColor:r9];
    return arg0;

label_0x2c684c: ;
    r11 = [(id)v0 secondaryLabelColor];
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
    r1 = [NSDate class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x2c68ec;
    r3 = [(id)arg0 doubleValue];
    if (d0 <= 0.0) goto label_0x2c68e8;
    r4 = [(id)arg0 doubleValue];
    r5 = [NSDate dateWithTimeIntervalSince1970:arg2];
    if (r5) goto label_0x2c68f4;

label_0x2c68dc: ;
    goto label_0x2c6920;

label_0x2c68e8: ;
    if (!0) goto label_0x2c68dc;

label_0x2c68f4: ;
    if (g_data_0x88e6a8 != -1) goto label_0x2c6934;

label_0x2c6904: ;
    r6 = [(id)g_data_0x88e6a0 stringFromDate:0];
    return r6;

label_0x2c6934: ;
    r7 = DY_SDK_CALL(dispatch_once, 0x88e6a8, __global_block_0x2c694c);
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
    r1 = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (!r1) goto label_0x2c47cc;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setSelectionStyle:0];
    r5 = [(id)r1 setIsAccessibilityElement:0];
    r6 = [(id)r1 contentView];
    r7 = hook_or_fn_0x2c69e4(r6, @selector(initWithStyle:reuseIdentifier:), 0, reuseIdentifier);
    r8 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(tapRoom)];
    r9 = [(id)r8 setDelegate:r1];
    r10 = [(id)r7 addGestureRecognizer:r8];
    r11 = hook_or_fn_0x2c6a7c(r10, @selector(initWithStyle:reuseIdentifier:), r8, @selector(tapRoom));
    r1->_rank = r11;
    r12 = hook_or_fn_0x2c236c(r1->_rank, @selector(initWithStyle:reuseIdentifier:), r8, @selector(tapRoom));
    r1->_avatar = r12;
    r13 = [UIColor labelColor];
    r14 = hook_or_fn_0x2bf874(r13, 0, r8, @selector(tapRoom));
    r1->_name = r14;
    r15 = [UIColor secondaryLabelColor];
    r16 = hook_or_fn_0x2bf874(r15, 0, r8, @selector(tapRoom));
    r1->_detail = r16;
    r17 = [NSArray arrayWithObjects:(v29 - 0x80) count:2];
    r18 = hook_or_fn_0x2bf950(r17, 1, (v29 - 0x80), 2);
    r19 = [NSArray arrayWithObjects:(v29 - 0x98) count:3];
    r20 = [[DY778LAIdentity alloc] initWithArrangedSubviews:r19];
    r1->_identity = r20;
    r21 = [r1->_identity setSpacing:r19];
    r22 = [r1->_identity setAlignment:3];
    r23 = [r1->_identity setIsAccessibilityElement:1];
    r24 = [r1->_identity setAccessibilityTraits:(*UIAccessibilityTraitButton)];
    *&local_0x70 = /* weak */ r1;
    r25 = [r1->_identity setActivate:&local_0x48];
    r26 = [r1->_rank setContentCompressionResistancePriority:0 forAxis:3];
    r27 = [(id)r18 setContentHuggingPriority:0 forAxis:3];
    r28 = hook_or_fn_0x2c24e4(@"PK", @"bolt.fill", 0, r1);
    r1->_pk = r28;
    r29 = [r1->_pk widthAnchor];
    r30 = [(id)r29 constraintEqualToConstant:0];
    r31 = [(id)r30 setPriority:0];
    r32 = [(id)r30 setActive:1];
    r33 = [NSArray arrayWithObjects:(v29 - 0xa8) count:2];
    r34 = hook_or_fn_0x2bf950(r33, 0, (v29 - 0xa8), 2);
    r35 = [NSMutableArray new];
    r36 = [UIColor systemIndigoColor];
    r37 = [UIColor systemTealColor];
    r38 = [UIColor systemPinkColor];
    r39 = [UIColor systemOrangeColor];
    r40 = [UIColor systemBlueColor];
    r41 = [UIColor systemPurpleColor];
    r42 = [UIColor systemPinkColor];
    r43 = [NSArray arrayWithObjects:(v29 - 0xe0) count:7];
    r44 = [(id)r43 count];
    if (0 >= r44) goto label_0x2c4530;
    r45 = [@[@"人气", @"在线", @"新增粉丝", @"助力", @"累计观看", @"点赞", @"粉丝团人数"] objectAtIndexedSubscript:0];
    r46 = [(id)r43 objectAtIndexedSubscript:0];
    r47 = [[DY778LAMetric alloc] initWithTitle:r45 tint:r46];
    r48 = [(id)r35 addObject:r47];
    goto label_0x2c44cc;

label_0x2c4530: ;
    r1->_metrics = r35;
    r49 = [r1->_metrics objectAtIndexedSubscript:0];
    r50 = [r1->_metrics objectAtIndexedSubscript:1];
    r51 = [r1->_metrics objectAtIndexedSubscript:2];
    r52 = [NSArray arrayWithObjects:&local_0xd8 count:3];
    r53 = hook_or_fn_0x2bf950(r52, 0, &local_0xd8, 3);
    r1->_metricTop = r53;
    r54 = [r1->_metrics objectAtIndexedSubscript:3];
    r55 = [r1->_metrics objectAtIndexedSubscript:4];
    r56 = [r1->_metrics objectAtIndexedSubscript:5];
    r57 = [NSArray arrayWithObjects:&local_0xc0 count:3];
    r58 = hook_or_fn_0x2bf950(r57, 0, &local_0xc0, 3);
    r1->_metricBottom = r58;
    r59 = [r1->_metrics objectAtIndexedSubscript:6];
    r60 = [NSArray arrayWithObjects:&local_0xb8 count:1];
    r61 = hook_or_fn_0x2bf950(r60, 0, &local_0xb8, 1);
    r1->_metricClub = r61;
    r62 = [NSArray arrayWithObjects:&local_0x98 count:4];
    r63 = hook_or_fn_0x2bf950(r62, 1, &local_0x98, 4);
    r64 = [(id)r63 setCustomSpacing:r34 afterView:4];
    r65 = hook_or_fn_0x2c021c(r63, r7, r34, 4);
    r66 = [NSArray arrayWithObjects:&local_0x88 count:2];
    r67 = [(id)r1 setAccessibilityElements:r66];
    r68 = [(id)r1 adaptMetrics];
    if ((*stack_chk_guard) != &local_0x48) goto label_0x2c47f4;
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
    r1 = [self traitCollection];
    r2 = [(id)r1 preferredContentSizeCategory];
    r3 = DY_SDK_CALL(UIContentSizeCategoryIsAccessibilityCategory, r2, v30);
    r4 = [self metricTop];
    r5 = [self metricBottom];
    r6 = [self metricClub];
    r7 = [NSArray arrayWithObjects:&local_0x40 count:3];
    r8 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (!r8) goto label_0x2c4928;

label_0x2c48e8: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2c48f8;
    r9 = DY_SDK_CALL(objc_enumerationMutation, r7);
    r10 = [(*v8)[0] setAxis:r3];
    r11 = [(*v8)[0] setAlignment:0];
    r12 = [(*v8)[0] setDistribution:r5];
    if ((0 + 1) < r8) goto label_0x2c48ec;
    r13 = [(id)r7 countByEnumeratingWithState:&local_0x0 objects:&local_0x58 count:16];
    if (r13) goto label_0x2c48e8;
    r14 = [self name];
    r15 = [(id)r14 setNumberOfLines:((r3 == 0) ? 1 : (1 + 1))];
    if ((*stack_chk_guard) != 1) goto label_0x2c4964;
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
    r1 = [super traitCollectionDidChange:traitCollectionDidChange];
    r2 = [self adaptMetrics];
    return;
}

// [0x2c4998..0x2c4a3c]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5;
    r1 = shouldReceiveTouch.view;
    if (!r1) goto label_0x2c4a18;

label_0x2c49d0: ;
    r2 = gestureRecognizer.view;
    if (r1 == r2) goto label_0x2c4a18;
    r3 = [UIControl class];
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r1, r3);
    if ((r4 & 1)) goto label_0x2c4a20;
    r5 = [(id)r1 superview];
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
    r1 = [self pk];
    r2 = [(id)r1 isHidden];
    if ((r2 & 1)) goto label_0x2c4ab8;
    r3 = [self pk];
    r4 = [(id)r3 isEnabled];
    if (!r4) goto label_0x2c4ab4;
    r5 = [self openPK];
    if (!r5) goto label_0x2c4ac4;
    r6 = [self openPK];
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
    r1 = [self openRoom];
    if (!r1) goto label_0x2c4b10;
    r2 = [self openRoom];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x2c4b10: ;
    return;
}

// [0x2c4b18..0x2c4b80]
- (void)prepareForReuse {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [super prepareForReuse];
    r2 = [self setOpenPK:0];
    r3 = [self setOpenRoom:0];
    r4 = [self setRowKey:0];
    r5 = [self setBoundRow:0];
    r6 = [self avatar];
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
    r2 = [self boundRow];
    if (r2 != bind) goto label_0x2c4c10;
    r3 = [self boundCurrent];
    if (current != r3) goto label_0x2c4c10;
    r4 = [self boundRankLoading];
    if ((*stack_chk_guard) != r4) goto label_0x2c4c10;
    r5 = [self boundRoomLoading];
    if ((*stack_chk_guard) == r5) goto label_0x2c6398;
    r6 = [self setBoundDisplayPreferences:r1];
    r7 = [self setBoundRow:bind];
    r8 = [self setBoundCurrent:current];
    r9 = [self setBoundRankLoading:current];
    r10 = [self setBoundRoomLoading:current];
    r11 = [bind objectForKeyedSubscript:@"key"];
    r12 = hook_or_fn_0x2a18cc(r11, v30, @"key", current);
    r13 = [self rowKey];
    r14 = [(id)r12 isEqual:r13];
    if ((r14 & 1)) goto label_0x2c4d4c;
    r15 = [self metrics];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xf0) count:16];
    if (!r16) goto label_0x2c4d3c;

label_0x2c4cd0: ;

label_0x2c4cd4: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x2c4ce4;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x2c4ce4: ;
    r18 = [v8[0] value];
    r19 = [(id)r18 setText:0];
    r20 = [v8[0] value];
    r21 = hook_or_fn_0x2bf654(r20, 0, 0);
    if ((0 + 1) < r16) goto label_0x2c4cd4;
    r22 = [(id)r15 countByEnumeratingWithState:&local_0x100 objects:(v29 - 0xf0) count:16];
    if (r22) goto label_0x2c4cd0;
    r23 = [self setRowKey:r12];
    r24 = [self rank];
    r25 = [bind objectForKeyedSubscript:@"rank"];
    r26 = hook_or_fn_0x2c673c(r24, r25, current, (v29 - 0xf0));
    r27 = hook_or_fn_0x29c0fc(@"anchorRank", r25, current, (v29 - 0xf0));
    r28 = [self rank];
    r29 = [(id)r28 setHidden:current];
    r30 = hook_or_fn_0x29c0fc(@"anchorAvatar", r25, current, (v29 - 0xf0));
    r31 = [self avatar];
    r32 = [(id)r31 setHidden:current];
    r33 = [bind objectForKeyedSubscript:@"name"];
    r34 = hook_or_fn_0x2c24b0(r33, r25, @"name", (v29 - 0xf0));
    r35 = [self name];
    r36 = [(id)r35 setText:((r34 == 0) ? ((current != 0) ? @"当前主播" : @"昵称未公开") : r34)];
    r37 = [bind objectForKeyedSubscript:@"live"];
    if (!r37) goto label_0x2c4eac;
    r38 = hook_or_fn_0x29c0fc(@"anchorStatus", r25, @"live", (v29 - 0xf0));
    if (!r38) goto label_0x2c4eac;
    r39 = [bind objectForKeyedSubscript:@"live"];
    r40 = [(id)r39 boolValue];
    goto label_0x2c4eb0;

label_0x2c4eac: ;
    r41 = [NSMutableArray new];
    r42 = [bind objectForKeyedSubscript:@"error"];
    if (!r42) goto label_0x2c4f94;
    r43 = [bind objectForKeyedSubscript:@"checked"];
    if (!r43) goto label_0x2c4f6c;
    r44 = hook_or_fn_0x29c0fc(@"updatedAt", @"checked");
    if (!r44) goto label_0x2c4f6c;
    r45 = [bind objectForKeyedSubscript:@"checked"];
    r46 = hook_or_fn_0x2c6884(r45, @"checked");
    r47 = [@"上次 " stringByAppendingString:r46];
    r48 = [(id)r41 addObject:r47];
    r49 = [bind objectForKeyedSubscript:@"error"];
    r50 = [(id)r41 addObject:r49];
    goto label_0x2c5028;

label_0x2c4f94: ;
    r51 = hook_or_fn_0x29c0fc(@"anchorHandle");
    if (!r51) goto label_0x2c501c;
    r52 = [bind objectForKeyedSubscript:@"handle"];
    r53 = hook_or_fn_0x2c24b0(r52, @"handle");
    if (!r53) goto label_0x2c501c;
    r54 = [bind objectForKeyedSubscript:@"handle"];
    r55 = [@"@" stringByAppendingString:r54];
    r56 = [(id)r41 addObject:r55];

label_0x2c501c: ;
    if (!0) goto label_0x2c5028;
    r57 = [(id)r41 addObject:0];

label_0x2c5028: ;
    r58 = [(id)r41 componentsJoinedByString:@" · "];
    r59 = [self detail];
    r60 = [(id)r59 setText:r58];
    r61 = [(id)r41 count];
    r62 = [self detail];
    r63 = [(id)r62 setHidden:(r61 == 0)];
    r64 = [bind objectForKeyedSubscript:@"error"];
    if (!r64) goto label_0x2c50b0;
    r65 = [UIColor systemOrangeColor];
    goto label_0x2c50bc;

label_0x2c50b0: ;
    r66 = [(id)v0 secondaryLabelColor];
    r67 = [self detail];
    r68 = [(id)r67 setTextColor:r66];
    r69 = [self avatar];
    r70 = [bind objectForKeyedSubscript:@"avatarURLs"];
    r71 = hook_or_fn_0x2a1970(r70, @"avatarURLs");
    r72 = [self rowKey];
    r73 = hook_or_fn_0x214234(r69, r71, r72);
    r74 = [bind objectForKeyedSubscript:@"popularityReading"];
    r75 = [(id)r74 objectForKeyedSubscript:@"label"];
    r76 = [self metrics];
    r77 = [(id)r76 objectAtIndexedSubscript:0];
    r78 = [(id)r77 caption];
    r79 = [(id)r78 setText:((r75 == 0) ? @"人气" : r75)];
    r80 = [self metrics];
    r81 = [(id)r80 objectAtIndexedSubscript:0];
    r82 = [(id)r81 value];
    r83 = [(id)r82 setNumberOfLines:0];
    r84 = [self metrics];
    r85 = [(id)r84 objectAtIndexedSubscript:0];
    r86 = [(id)r85 value];
    r87 = [(id)r86 setLineBreakMode:1];
    r88 = [@[@"popularity", @"online", @"newFollowers", @"help", @"total", @"likes"] arrayByAddingObject:@"fanClubTotal"];
    r89 = [(id)r88 count];
    if (0 >= r89) goto label_0x2c52d4;
    r90 = [(id)r88 objectAtIndexedSubscript:0];
    r91 = hook_or_fn_0x29c0fc(r90, r71, 0);
    r92 = [self metrics];
    r93 = [(id)r92 objectAtIndexedSubscript:0];
    r94 = [(id)r93 setHidden:0];
    goto label_0x2c5270;

label_0x2c52d4: ;
    r95 = [self name];
    r96 = [(id)r95 text];
    r97 = [NSMutableArray arrayWithObject:r96];
    r98 = [self rank];
    r99 = [(id)r98 isHidden];
    if ((r99 & 1)) goto label_0x2c5364;
    r100 = [self rank];
    r101 = [(id)r100 text];
    r102 = [(id)r97 addObject:r101];

label_0x2c5364: ;
    r103 = [self detail];
    r104 = [(id)r103 text];
    r105 = [(id)r104 length];
    if (!r105) goto label_0x2c53cc;
    r106 = [self detail];
    r107 = [(id)r106 text];
    r108 = [(id)r97 addObject:r107];

label_0x2c53cc: ;
    r109 = [@[@"popularity", @"online", @"newFollowers", @"help", @"total", @"likes"] count];
    if (0 >= r109) goto label_0x2c5b68;
    r110 = [@[@"popularity", @"online", @"newFollowers", @"help", @"total", @"likes"] objectAtIndexedSubscript:0];
    r111 = [bind objectForKeyedSubscript:r110];
    r112 = hook_or_fn_0x2a18cc(r111, r110);
    if (!0) goto label_0x2c5454;
    if (0 != 1) goto label_0x2c554c;
    r113 = hook_or_fn_0x2b3818(r112, r110);
    goto label_0x2c570c;
    r114 = [(id)r113 objectForKeyedSubscript:@"kind"];
    r115 = [(id)r113 objectForKeyedSubscript:@"value"];
    r116 = [(id)r114 isEqual:@"range"];
    if (!r116) goto label_0x2c56a0;
    r117 = [(id)r113 objectForKeyedSubscript:@"lowerBound"];
    r118 = hook_or_fn_0x2b3e08(r117, 0, 0);
    r119 = [(id)r113 objectForKeyedSubscript:@"upperBound"];
    r120 = hook_or_fn_0x2b3e08(r119, 0, 1);
    r121 = [NSString stringWithFormat:@"%@–%@"];

label_0x2c5538: ;
    goto label_0x2c56e8;

label_0x2c554c: ;
    if (0 != 3) goto label_0x2c558c;
    r122 = [(id)r112 hasSuffix:@"人助力"];
    if (!r122) goto label_0x2c558c;
    r123 = [(id)r112 length];
    r124 = [(id)r112 substringToIndex:(r123 - 3)];
    r125 = hook_or_fn_0x2a19ac(r124, (r123 - 3));
    r126 = [(id)r125 length];
    if (!r126) goto label_0x2c56f0;
    r127 = [(id)r124 length];
    if (r127 < 5) goto label_0x2c56f4;
    r128 = [(id)r124 length];
    r129 = [(id)r124 length];
    r130 = [(id)r124 substringToIndex:(((r128 hi 8) ? -8 : -4) + r129)];
    r131 = [(id)r124 substringWithRange:(((r128 hi 8) ? -8 : -4) + r129)];
    r132 = [(id)r131 isEqual:@"0"];
    if ((r132 & 1)) goto label_0x2c5648;
    r133 = [@"." stringByAppendingString:r131];

label_0x2c5648: ;
    r134 = [NSString stringWithFormat:@"%@%@%@"];
    if ((r132 & 1)) goto label_0x2c568c;
    goto label_0x2c56fc;
    r135 = NSString.length;
    if (!r135) goto label_0x2c586c;
    r136 = [(id)r133 isEqual:@"floor"];
    if (!r136) goto label_0x2c5774;
    r137 = hook_or_fn_0x2b3e08(NSString, 0, 0);
    r138 = [(id)r137 stringByAppendingString:@"+"];

label_0x2c56e4: ;

label_0x2c56e8: ;
    goto label_0x2c5870;
    if (0 == 3) goto label_0x2c58a4;

label_0x2c570c: ;
    r139 = [bind objectForKeyedSubscript:@"roomNeedsLogin"];
    r140 = [(id)r139 boolValue];
    if (!r140) goto label_0x2c5758;
    r141 = [bind objectForKeyedSubscript:@"checked"];
    if (!r141) goto label_0x2c5760;
    goto label_0x2c576c;

label_0x2c5758: ;
    goto label_0x2c58c8;
    r142 = [(id)r138 length];
    goto label_0x2c58c8;

label_0x2c5774: ;
    r143 = [(id)r133 isEqual:@"exact"];
    if (!r143) goto label_0x2c5810;
    r144 = hook_or_fn_0x2a19ac((r142 != 0), @"exact");
    r145 = [(id)r144 length];
    if (!r145) goto label_0x2c5868;
    r146 = hook_or_fn_0x2b3c84((r142 != 0), @"exact");
    if (v8 hi 0x270) goto label_0x2c5b1c;
    r147 = [NSNumber numberWithUnsignedLongLong:r146];
    r148 = [(id)r147 stringValue];
    r149 = hook_or_fn_0x2b3818(r148, r146);
    goto label_0x2c56e4;

label_0x2c5810: ;
    r150 = [(id)r133 isEqual:@"rounded"];
    r151 = hook_or_fn_0x2b3e08((r142 != 0), 1, 0);
    r152 = [((r150 != 0) ? @"≈" : @"") stringByAppendingString:r151];
    goto label_0x2c5538;

label_0x2c5868: ;

label_0x2c586c: ;
    r153 = [0 stringByReplacingOccurrencesOfString:@"–" withString:@"–\n"];

label_0x2c58a4: ;
    r154 = [bind objectForKeyedSubscript:@"rankNeedsLogin"];
    r155 = [(id)r154 boolValue];

label_0x2c58c8: ;
    if (0 == 3) goto label_0x2c58d8;
    if (0) goto label_0x2c58dc;

label_0x2c58d8: ;

label_0x2c58dc: ;
    if (!r152) goto label_0x2c593c;
    if (!0) goto label_0x2c5994;
    if (0 != 2) goto label_0x2c5950;
    r156 = [(id)r153 length];
    if (((r156 != 0) & 1)) goto label_0x2c5950;
    r157 = [bind objectForKeyedSubscript:@"error"];
    goto label_0x2c5944;

label_0x2c593c: ;

label_0x2c5950: ;
    r158 = [self metrics];
    r159 = [(id)r158 objectAtIndexedSubscript:0];
    r160 = [(id)r159 setDisplay:@"登录状态未就绪" loading:0];
    if (!r152) goto label_0x2c59dc;
    if (!0) goto label_0x2c59c8;
    goto label_0x2c5a04;
    r161 = [@"登录状态未就绪" length];
    if (((r161 != 0) & 1)) goto label_0x2c5950;
    r162 = [bind objectForKeyedSubscript:@"error"];
    if (!r162) goto label_0x2c5b10;
    goto label_0x2c5950;

label_0x2c59c8: ;
    r163 = [@"登录状态未就绪" isEqual:@"未公开"];
    if (!(r163 & 1)) goto label_0x2c59e8;
    goto label_0x2c5a1c;

label_0x2c59e8: ;
    r164 = [(id)r74 objectForKeyedSubscript:@"text"];

label_0x2c5a04: ;
    r165 = hook_or_fn_0x2c24b0();
    if (0) goto label_0x2c5a1c;

label_0x2c5a1c: ;
    r166 = [self metrics];
    r167 = [(id)r166 objectAtIndexedSubscript:0];
    r168 = [(id)r167 isHidden];
    if ((r168 & 1)) goto label_0x2c5af0;
    r169 = [self metrics];
    r170 = [(id)r169 objectAtIndexedSubscript:0];
    r171 = [(id)r170 caption];
    r172 = [(id)r171 text];
    r173 = [NSString stringWithFormat:@"%@ %@"];
    r174 = [(id)r97 addObject:r173];
    goto label_0x2c53d8;

label_0x2c5b10: ;
    goto label_0x2c5944;

label_0x2c5b1c: ;
    r175 = [NSString stringWithFormat:@"%llu.%02u万"];
    goto label_0x2c5870;

label_0x2c5b68: ;
    r176 = [self metrics];
    r177 = [(id)r176 objectAtIndexedSubscript:0];
    r178 = [(id)r177 isHidden];
    if ((r178 & 1)) goto label_0x2c5c28;
    r179 = [bind objectForKeyedSubscript:@"rankNeedsLogin"];
    r180 = [(id)r179 boolValue];
    if (!(r180 & 1)) goto label_0x2c5bb8;
    goto label_0x2c5c28;

label_0x2c5bb8: ;
    r181 = [(id)r74 objectForKeyedSubscript:@"lowerBound"];
    r182 = [(id)r181 length];
    if (!r182) goto label_0x2c5c30;
    r183 = [(id)r74 objectForKeyedSubscript:@"lowerBound"];
    r184 = [@"人气至少 " stringByAppendingString:r183];
    r185 = [(id)r97 addObject:r184];

label_0x2c5c30: ;
    r186 = [bind objectForKeyedSubscript:@"fanClubLoading"];
    r187 = [(id)r186 boolValue];
    r188 = [bind objectForKeyedSubscript:@"fanClubTotal"];
    r189 = hook_or_fn_0x2a19ac(r188, @"fanClubTotal");
    r190 = [bind objectForKeyedSubscript:@"fanClubGuest"];
    r191 = [(id)r190 boolValue];
    r192 = [self metrics];
    r193 = [(id)r192 objectAtIndexedSubscript:6];
    r194 = [(id)r189 length];
    if (!r194) goto label_0x2c5d00;
    r195 = hook_or_fn_0x2b3818(r189, 6);
    goto label_0x2c5d10;

label_0x2c5d00: ;
    r196 = [(id)r193 setDisplay:((r187 != 0) ? @"" : r195) loading:r187];
    if (!r194) goto label_0x2c5d24;
    r197 = [self metrics];
    r198 = [(id)r197 objectAtIndexedSubscript:6];
    r199 = [(id)r198 isHidden];
    if ((r199 & 1)) goto label_0x2c5df8;
    if (!(r187 & 1)) goto label_0x2c5d74;
    goto label_0x2c5dbc;

label_0x2c5d74: ;
    r200 = [self metrics];
    r201 = [(id)r200 objectAtIndexedSubscript:6];
    r202 = [(id)r201 value];
    r203 = [(id)r202 text];

label_0x2c5dbc: ;
    r204 = [NSString stringWithFormat:@"粉丝团人数 %@"];
    r205 = [(id)r97 addObject:r204];
    if ((r187 & 1)) goto label_0x2c5df8;
    r206 = [self metrics];
    r207 = [(id)r206 objectAtIndexedSubscript:6];
    r208 = [(id)r207 isHidden];
    if (!(r208 & 1)) goto label_0x2c5e2c;
    goto label_0x2c5e80;

label_0x2c5e2c: ;
    r209 = [bind objectForKeyedSubscript:@"fanClubError"];
    r210 = [(id)r209 length];
    if (!r210) goto label_0x2c5e84;
    r211 = [bind objectForKeyedSubscript:@"fanClubError"];
    r212 = [(id)r97 addObject:r211];
    r213 = [self metricTop];
    r214 = [self metricBottom];
    r215 = [self metricClub];
    r216 = [NSArray arrayWithObjects:&local_0x1d8 count:3];
    r217 = [(id)r216 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1f0 count:16];
    if (!r217) goto label_0x2c5fc0;

label_0x2c5f08: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x2c5f18;
    r218 = DY_SDK_CALL(objc_enumerationMutation, r216);

label_0x2c5f18: ;
    r219 = [v8[0] arrangedSubviews];
    r220 = [(id)r219 countByEnumeratingWithState:&local_0x80 objects:&local_0x158 count:16];
    if (!r220) goto label_0x2c5f90;

label_0x2c5f50: ;

label_0x2c5f54: ;
    if ((*v8) == (*v8)) goto label_0x2c5f64;
    r221 = DY_SDK_CALL(objc_enumerationMutation, r219);

label_0x2c5f64: ;
    r222 = [v8[0] isHidden];
    if (!r222) goto label_0x2c5f98;
    if ((0 + 1) < r220) goto label_0x2c5f54;
    r223 = [(id)r219 countByEnumeratingWithState:&local_0x80 objects:&local_0x158 count:16];
    if (r223) goto label_0x2c5f50;

label_0x2c5f90: ;
    goto label_0x2c5f9c;

label_0x2c5f98: ;
    r224 = [v8[0] setHidden:0];
    if ((0 + 1) < r217) goto label_0x2c5f0c;
    r225 = [(id)r216 countByEnumeratingWithState:&local_0xc0 objects:&local_0x1f0 count:16];
    if (r225) goto label_0x2c5f08;
    r226 = [(id)r97 componentsJoinedByString:@"，"];
    r227 = [self identity];
    r228 = [(id)r227 setAccessibilityLabel:r226];
    r229 = [self identity];
    r230 = [(id)r229 setAccessibilityHint:@"查看进入该主播直播间的选项"];
    r231 = [self name];
    r232 = [(id)r231 text];
    r233 = [NSString stringWithFormat:@"查看%@的 PK 与贡献"];
    r234 = [self pk];
    r235 = [(id)r234 setAccessibilityLabel:r233];
    r236 = [NSDate date];
    r237 = [(id)r236 timeIntervalSince1970];
    r238 = [bind objectForKeyedSubscript:@"pkChecked"];
    r239 = [(id)r238 doubleValue];
    r240 = hook_or_fn_0x29c0fc(@"pkEntry", @"pkChecked", &local_0x1f0);
    if (!r240) goto label_0x2c6178;
    r241 = [bind objectForKeyedSubscript:@"pkActive"];
    r242 = [(id)r241 boolValue];
    if (!r242) goto label_0x2c6184;
    if ((d8 - d9) > 0.0) goto label_0x2c6184;
    if ((d8 - d9) > 45) goto label_0x2c6184;
    r243 = [bind objectForKeyedSubscript:@"live"];
    if (!r243) goto label_0x2c6388;
    r244 = [bind objectForKeyedSubscript:@"live"];
    r245 = [(id)r244 boolValue];
    goto label_0x2c6188;

label_0x2c6180: ;
    goto label_0x2c6188;

label_0x2c6184: ;

label_0x2c6188: ;
    r246 = [self pk];
    r247 = [(id)r246 setHidden:1];
    if (!0) goto label_0x2c61e0;
    if (0) goto label_0x2c61e4;

label_0x2c61b0: ;
    if (!r240) goto label_0x2c61b8;

label_0x2c61b8: ;
    r248 = [self pk];
    r249 = [(id)r248 isHidden];
    if (!(r249 & 1)) goto label_0x2c61f0;
    goto label_0x2c6228;

label_0x2c61e0: ;
    if (!0) goto label_0x2c61b0;
    if (r248) goto label_0x2c61b4;
    goto label_0x2c61b8;

label_0x2c61f0: ;
    r250 = [bind objectForKeyedSubscript:@"room"];
    r251 = hook_or_fn_0x2c24b0(r250, @"room");
    if (!r251) goto label_0x2c6350;

label_0x2c6228: ;
    r252 = [self pk];
    r253 = [(id)r252 setEnabled:1];
    if (!0) goto label_0x2c624c;

label_0x2c624c: ;
    if ((r249 & 1)) goto label_0x2c625c;
    r254 = [self pk];
    r255 = [(id)r254 isHidden];
    r256 = [self identity];
    if (!r255) goto label_0x2c62b8;
    r257 = [NSArray arrayWithObjects:&local_0x150 count:1];
    goto label_0x2c62f0;

label_0x2c62b8: ;
    r258 = [self pk];
    r259 = [NSArray arrayWithObjects:&local_0x140 count:2];
    r260 = [self setAccessibilityElements:r259];
    if ((r255 & 1)) goto label_0x2c6304;
    if ((*stack_chk_guard) != @selector(iconOnlyMode)) goto label_0x2c63cc;
    return;

label_0x2c6350: ;
    r261 = [(id)r258 objectForKeyedSubscript:@"sec"];
    r262 = hook_or_fn_0x2c24b0(r261, @"sec");
    goto label_0x2c6228;

label_0x2c6388: ;
    goto label_0x2c6180;

label_0x2c6398: ;
    r263 = [(id)r254 boundDisplayPreferences];
    r264 = [(id)r263 isEqual:r1];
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

// [0x2c66e0..0x2c673c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
