// ============================================================================
//  DY778LAContributorCell.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAContributorCell : UITableViewCell
//  Layout    : Binary Class @ 0x8856b0 | Instance Size: 96 bytes
//  Members   : 11 ivars, 11 properties, 28 methods, 0 helper/hook funcs
//  Class Refs: DAITheme, DY778LAGroupSurface, DY778LAValuePill, NSArray, NSMutableArray, NSString, UIActivityIndicatorView, UIBackgroundConfiguration (+2 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LAContributorCell

@implementation DY778LAContributorCell

// [0x2c6bb8..0x2c703c]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56;
    DYVal local_0x28, local_0x48, local_0x58, local_0x68;
    DYVal stack_chk_guard;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAContributorCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x2c7018;
    r2 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r3 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r4 = DYMsg(r1, @selector(setBackgroundColor:), r3);
    r5 = DYMsg(r1, @selector(setIsAccessibilityElement:), 1);
    r6 = DYMsg(objc_getClass("UIView"), @selector(new));
    r7 = DYMsg(r1, @selector(setBackgroundView:), r6);
    r8 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r9 = DYMsg(r1, @selector(backgroundView));
    r10 = DYMsg(r9, @selector(setBackgroundColor:), r8);
    r11 = DYMsg(objc_getClass("UIBackgroundConfiguration"), @selector(clearConfiguration));
    r12 = DYMsg(r1, @selector(setBackgroundConfiguration:), r11);
    r13 = DYMsg(r1, @selector(contentView));
    r14 = DYMsg(DYMsg(objc_getClass("DY778LAGroupSurface"), @selector(alloc)), @selector(initIn:), r13);
    ((DY778LAContributorCell *)(id)DYVal(r1))->_card = r14;
    r15 = hook_or_fn_0x2c6a7c(((DY778LAContributorCell *)(id)DYVal(r1))->_card, @selector(initWithStyle:reuseIdentifier:), r13, reuseIdentifier);
    ((DY778LAContributorCell *)(id)DYVal(r1))->_rank = r15;
    r16 = hook_or_fn_0x2c236c(((DY778LAContributorCell *)(id)DYVal(r1))->_rank, @selector(initWithStyle:reuseIdentifier:), r13, reuseIdentifier);
    ((DY778LAContributorCell *)(id)DYVal(r1))->_avatar = r16;
    r17 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r18 = hook_or_fn_0x2bf874(r17, 0, r13, reuseIdentifier);
    ((DY778LAContributorCell *)(id)DYVal(r1))->_name = r18;
    r19 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_name, @selector(setNumberOfLines:), 2);
    r20 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_name, @selector(setContentCompressionResistancePriority:forAxis:), 0, reuseIdentifier);
    r21 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_name, @selector(setContentHuggingPriority:forAxis:), 0, reuseIdentifier);
    r22 = DYMsg(objc_getClass("DY778LAValuePill"), @selector(new));
    ((DY778LAContributorCell *)(id)DYVal(r1))->_scorePill = r22;
    r23 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    r24 = hook_or_fn_0x2bf874(r23, 1, 0, reuseIdentifier);
    ((DY778LAContributorCell *)(id)DYVal(r1))->_score = r24;
    r25 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_score, @selector(setNumberOfLines:), 0);
    r26 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_score, @selector(setLineBreakMode:), 1);
    r27 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_score, @selector(setTextAlignment:), 1);
    r28 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_score, @selector(setContentHuggingPriority:forAxis:), 0, reuseIdentifier);
    r29 = DYMsg(DYMsg(objc_getClass("UIActivityIndicatorView"), @selector(alloc)), @selector(initWithActivityIndicatorStyle:), 100);
    ((DY778LAContributorCell *)(id)DYVal(r1))->_spinner = r29;
    r30 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_spinner, @selector(setHidesWhenStopped:), 1);
    r31 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r32 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_spinner, @selector(setColor:), r31);
    r33 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_spinner, @selector(setHidden:), 1);
    r34 = DYMsg(objc_getClass("UIColor"), @selector(secondaryLabelColor));
    r35 = hook_or_fn_0x2bf874(r34, 0, 1, reuseIdentifier);
    ((DY778LAContributorCell *)(id)DYVal(r1))->_sourceLabel = r35;
    r36 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_sourceLabel, @selector(setTextAlignment:), 1);
    r37 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_sourceLabel, @selector(setHidden:), 1);
    r38 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x58, 2);
    r39 = hook_or_fn_0x2bf950(r38, 0, &local_0x58, 2);
    r40 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x68, 2);
    r41 = hook_or_fn_0x2bf950(r40, 1, &local_0x68, 2);
    r42 = hook_or_fn_0x2c021c(r41, ((DY778LAContributorCell *)(id)DYVal(r1))->_scorePill, &local_0x68, 2);
    r43 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_rank, @selector(setContentCompressionResistancePriority:forAxis:), 0, 2);
    r44 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r45 = hook_or_fn_0x2bf874(r44, 0, 0, 2);
    ((DY778LAContributorCell *)(id)DYVal(r1))->_groupLabel = r45;
    r46 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_groupLabel, @selector(setHidden:), 1);
    r47 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x48, 2);
    r48 = hook_or_fn_0x2bf950(r47, 1, &local_0x48, 2);
    r49 = DYMsg(r48, @selector(setContentHuggingPriority:forAxis:), 0, 2);
    r50 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 4);
    r51 = hook_or_fn_0x2bf950(r50, 0, &local_0x28, 4);
    r52 = hook_or_fn_0x2c021c(r51, ((DY778LAContributorCell *)(id)DYVal(r1))->_card, &local_0x28, 4);
    r53 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_scorePill, @selector(widthAnchor));
    r54 = DYMsg(((DY778LAContributorCell *)(id)DYVal(r1))->_card, @selector(widthAnchor));
    r55 = DYMsg(r53, @selector(constraintLessThanOrEqualToAnchor:multiplier:), r54, 4);
    r56 = DYMsg(r55, @selector(setActive:), 1);
    if (stack_chk_guard != 0x5c0000) goto label_0x2c7038;
    return r1;

label_0x2c7038: ;

label_0x2c7018: ;
    return (id)DYVal();
}

// [0x2c703c..0x2c7078]
- (void)setGrouped:(BOOL)grouped last:(BOOL)last {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(card));
    r2 = DYMsg(r1, @selector(setGrouped:last:), grouped, last);
    return;
}

// [0x2c7078..0x2c7890]
- (void)bind:(id)bind avatarURLs:(id)avatarURLs rank:(id)rank pk:(BOOL)pk {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109;
    DYVal v0, v2, v30;
    r1 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"uid");
    r2 = hook_or_fn_0x2a18cc(r1, v30, @"uid", avatarURLs);
    r3 = DYMsg(self, @selector(boundUID));
    r4 = DYMsg(r3, @selector(isEqual:), r2);
    if ((r4 & 1)) goto label_0x2c7124;
    r5 = DYMsg(self, @selector(score));
    r6 = DYMsg(r5, @selector(setText:), 0);
    r7 = DYMsg(self, @selector(score));
    r8 = hook_or_fn_0x2bf654(r7, 0, 0, avatarURLs);

label_0x2c7124: ;
    r9 = DYMsg(self, @selector(setBoundUID:), r2);
    r10 = DYMsg(self, @selector(rank));
    r11 = hook_or_fn_0x2c673c(r10, rank, 0);
    r12 = hook_or_fn_0x29c0fc(@"contributorRank", rank, 0);
    r13 = DYMsg(self, @selector(rank));
    r14 = DYMsg(r13, @selector(setHidden:), 0);
    r15 = hook_or_fn_0x29c0fc(@"contributorAvatar", rank, 0);
    r16 = DYMsg(self, @selector(avatar));
    r17 = DYMsg(r16, @selector(setHidden:), 0);
    r18 = hook_or_fn_0x29c0fc(@"contributorScore", rank, 0);
    r19 = DYMsg(self, @selector(scorePill));
    r20 = DYMsg(r19, @selector(setHidden:), 0);
    r21 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"name");
    r22 = hook_or_fn_0x2c24b0(r21, rank, @"name");
    r23 = DYMsg(self, @selector(name));
    r24 = DYMsg(r23, @selector(setText:), ((r22 == 0) ? DYVal(@"昵称未公开" ) : DYVal(r22)));
    r25 = DYMsg(self, @selector(avatar));
    r26 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"uid");
    r27 = hook_or_fn_0x2a18cc(r26, rank, @"uid");
    r28 = hook_or_fn_0x214234(r25, avatarURLs, r27);
    r29 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"contribution");
    if (!(pk & 1)) goto label_0x2c72a8;
    r30 = hook_or_fn_0x2a1ab4(r29, avatarURLs, @"contribution");
    goto label_0x2c72b4;

label_0x2c72a8: ;
    r31 = hook_or_fn_0x2a19ac();
    r32 = DYMsg(r31, @selector(length));
    if (!r32) goto label_0x2c72c8;
    goto label_0x2c72e8;

label_0x2c72c8: ;
    r33 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"pending");
    r34 = DYMsg(r33, @selector(boolValue));

label_0x2c72e8: ;
    r35 = DYMsg(self, @selector(setPending:), r34);
    r36 = DYMsg(self, @selector(spinner));
    r37 = DYMsg(r36, @selector(setHidden:), r33);
    if ((r33 & 1)) goto label_0x2c734c;
    r38 = DYMsg(self, @selector(window));
    if (!r38) goto label_0x2c734c;
    r39 = DYMsg(self, @selector(spinner));
    r40 = DYMsg(r39, @selector(startAnimating));
    goto label_0x2c7364;

label_0x2c734c: ;
    r41 = DYMsg(self, @selector(spinner));
    r42 = DYMsg(r41, @selector(stopAnimating));
    r43 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"source");
    r44 = DYMsg(r43, @selector(isEqual:), @"gift_observed");
    r45 = DYMsg(self, @selector(score));
    r46 = DYMsg(r31, @selector(length));
    if (!r46) goto label_0x2c73f0;
    r47 = hook_or_fn_0x2b3818(r31, @"gift_observed");
    r48 = DYMsg(r47, @selector(stringByAppendingString:), ((r44 != 0) ? DYVal(@" 钻" ) : DYVal(@" 分")));
    goto label_0x2c7408;

label_0x2c73f0: ;
    r49 = hook_or_fn_0x2bf78c(r45, ((r34 != 0) ? DYVal(@"获取中" ) : DYVal(@"暂无分值")));
    if (!r46) goto label_0x2c741c;
    r50 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"sourceLabel");
    r51 = hook_or_fn_0x2a18cc(r50, ((r34 != 0) ? DYVal(@"获取中" ) : DYVal(@"暂无分值")), @"sourceLabel");
    r52 = DYMsg(self, @selector(sourceLabel));
    r53 = DYMsg(r52, @selector(setText:), r51);
    r54 = DYMsg(self, @selector(sourceLabel));
    r55 = DYMsg(r54, @selector(text));
    r56 = DYMsg(r55, @selector(length));
    if (!r56) goto label_0x2c74a8;
    r57 = hook_or_fn_0x29c0fc(@"contributorSource", ((r34 != 0) ? DYVal(@"获取中" ) : DYVal(@"暂无分值")), r51);
    goto label_0x2c74ac;

label_0x2c74a8: ;

label_0x2c74ac: ;
    r58 = DYMsg(self, @selector(sourceLabel));
    r59 = DYMsg(r58, @selector(setHidden:), 1);
    r60 = DYMsg(bind, @selector(objectForKeyedSubscript:), @"groupLabel");
    r61 = hook_or_fn_0x2a18cc(r60, @"groupLabel");
    r62 = DYMsg(self, @selector(groupLabel));
    r63 = DYMsg(r62, @selector(setText:), r61);
    r64 = DYMsg(self, @selector(groupLabel));
    r65 = DYMsg(r64, @selector(text));
    r66 = DYMsg(r65, @selector(length));
    if (!r66) goto label_0x2c7558;
    r67 = hook_or_fn_0x29c0fc(@"contributorGroup", r61);
    goto label_0x2c755c;

label_0x2c7558: ;

label_0x2c755c: ;
    r68 = DYMsg(self, @selector(groupLabel));
    r69 = DYMsg(r68, @selector(setHidden:), 1);
    r70 = DYMsg(self, @selector(score));
    r71 = hook_or_fn_0x2bf654(r70, r34, 1);
    r72 = DYMsg(r31, @selector(length));
    if (!r72) goto label_0x2c75cc;
    if (!(pk & 1)) goto label_0x2c75dc;
    r73 = DYMsg(objc_getClass("UIColor"), @selector(systemIndigoColor));
    goto label_0x2c75e8;

label_0x2c75cc: ;
    r74 = DYMsg(v0, @selector(secondaryLabelColor));
    goto label_0x2c75e8;

label_0x2c75dc: ;
    r75 = DYMsg(v0, @selector(systemTealColor));

label_0x2c75e8: ;
    r76 = DYMsg(r31, @selector(hasPrefix:), @"-");
    if (!r76) goto label_0x2c7628;
    r77 = DYMsg(objc_getClass("UIColor"), @selector(systemRedColor));
    goto label_0x2c766c;
    r78 = DYMsg(r31, @selector(length));
    if (!r78) goto label_0x2c7654;
    r79 = DYMsg(objc_getClass("UIColor"), @selector(labelColor));
    goto label_0x2c766c;

label_0x2c7654: ;
    r80 = DYMsg(v0, @selector(secondaryLabelColor));

label_0x2c766c: ;
    r81 = DYMsg(self, @selector(score));
    r82 = DYMsg(r81, @selector(setTextColor:), r80);
    if (!1) goto label_0x2c7690;

label_0x2c7690: ;
    if (!0) goto label_0x2c7698;

label_0x2c7698: ;
    if (!r76) goto label_0x2c76a4;

label_0x2c76a4: ;
    r83 = DYMsg(v0, @selector(colorWithAlphaComponent:), v2);
    r84 = DYMsg(self, @selector(scorePill));
    r85 = DYMsg(r84, @selector(setBackgroundColor:), r83);
    r86 = DYMsg(self, @selector(name));
    r87 = DYMsg(r86, @selector(text));
    r88 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r87);
    r89 = DYMsg(self, @selector(rank));
    r90 = DYMsg(r89, @selector(isHidden));
    if ((r90 & 1)) goto label_0x2c7764;
    r91 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"第 %@ 名");
    r92 = DYMsg(r88, @selector(insertObject:atIndex:), r91, 0);

label_0x2c7764: ;
    r93 = DYMsg(self, @selector(sourceLabel));
    r94 = DYMsg(r93, @selector(isHidden));
    if ((r94 & 1)) goto label_0x2c77b0;
    r95 = DYMsg(self, @selector(sourceLabel));
    r96 = DYMsg(r95, @selector(text));
    r97 = DYMsg(r88, @selector(addObject:), r96);

label_0x2c77b0: ;
    r98 = DYMsg(self, @selector(scorePill));
    r99 = DYMsg(r98, @selector(isHidden));
    if ((r99 & 1)) goto label_0x2c77fc;
    r100 = DYMsg(self, @selector(score));
    r101 = DYMsg(r100, @selector(text));
    r102 = DYMsg(r88, @selector(addObject:), r101);

label_0x2c77fc: ;
    r103 = DYMsg(self, @selector(groupLabel));
    r104 = DYMsg(r103, @selector(isHidden));
    if ((r104 & 1)) goto label_0x2c7848;
    r105 = DYMsg(self, @selector(groupLabel));
    r106 = DYMsg(r105, @selector(text));
    r107 = DYMsg(r88, @selector(insertObject:atIndex:), r106, 0);

label_0x2c7848: ;
    r108 = DYMsg(r88, @selector(componentsJoinedByString:), @"，");
    r109 = DYMsg(self, @selector(setAccessibilityLabel:), r108);
    return;

label_0x2c72b4: ;
label_0x2c7364: ;
label_0x2c7408: ;
label_0x2c741c: ;
label_0x2c7628: ;
    return;
}

// [0x2c7890..0x2c79a0]
- (void)prepareForReuse {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAContributorCell")), @selector(prepareForReuse));
    r2 = DYMsg(self, @selector(setPending:), 0);
    r3 = DYMsg(self, @selector(spinner));
    r4 = DYMsg(r3, @selector(stopAnimating));
    r5 = DYMsg(self, @selector(score));
    r6 = DYMsg(r5, @selector(setText:), 0);
    r7 = DYMsg(self, @selector(setBoundUID:), 0);
    r8 = DYMsg(self, @selector(groupLabel));
    r9 = DYMsg(r8, @selector(setText:), 0);
    r10 = DYMsg(self, @selector(groupLabel));
    r11 = DYMsg(r10, @selector(setHidden:), 1);
    r12 = DYMsg(self, @selector(sourceLabel));
    r13 = DYMsg(r12, @selector(setText:), 0);
    r14 = DYMsg(self, @selector(sourceLabel));
    r15 = DYMsg(r14, @selector(setHidden:), 1);
    r16 = DYMsg(self, @selector(score));
    r17 = hook_or_fn_0x2bf654(r16, 0, 1);
    r18 = DYMsg(self, @selector(avatar));
    r19 = hook_or_fn_0x214234(r18, NSArray0__struct, @"");
    return;
}

// [0x2c79a0..0x2c7a44]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAContributorCell")), @selector(didMoveToWindow));
    r2 = DYMsg(self, @selector(window));
    if (!r2) goto label_0x2c7a00;
    r3 = DYMsg(self, @selector(pending));
    if (!r3) goto label_0x2c7a00;
    r4 = DYMsg(self, @selector(spinner));
    r5 = DYMsg(r4, @selector(startAnimating));
    goto label_0x2c7a14;

label_0x2c7a00: ;
    r6 = DYMsg(self, @selector(spinner));
    r7 = DYMsg(r6, @selector(stopAnimating));
    r8 = DYMsg(self, @selector(score));
    r9 = DYMsg(self, @selector(pending));
    r10 = hook_or_fn_0x2bf654(r8, r9);
    return;

label_0x2c7a14: ;
    return;
}

// [0x2c7a44..0x2c7a50]
- (id)rank {
    return self->_rank;
}

// [0x2c7a50..0x2c7a7c]
- (void)setRank:(id)rank {
    self->_rank = rank;
    return;
}

// [0x2c7a7c..0x2c7a88]
- (id)score {
    return self->_score;
}

// [0x2c7a88..0x2c7ab4]
- (void)setScore:(id)score {
    self->_score = score;
    return;
}

// [0x2c7ab4..0x2c7ac0]
- (id)sourceLabel {
    return self->_sourceLabel;
}

// [0x2c7ac0..0x2c7aec]
- (void)setSourceLabel:(id)sourceLabel {
    self->_sourceLabel = sourceLabel;
    return;
}

// [0x2c7aec..0x2c7af8]
- (id)groupLabel {
    return self->_groupLabel;
}

// [0x2c7af8..0x2c7b24]
- (void)setGroupLabel:(id)groupLabel {
    self->_groupLabel = groupLabel;
    return;
}

// [0x2c7b24..0x2c7b30]
- (id)card {
    return self->_card;
}

// [0x2c7b30..0x2c7b5c]
- (void)setCard:(id)card {
    self->_card = card;
    return;
}

// [0x2c7b5c..0x2c7b68]
- (id)spinner {
    return self->_spinner;
}

// [0x2c7b68..0x2c7b94]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x2c7b94..0x2c7ba0]
- (id)scorePill {
    return self->_scorePill;
}

// [0x2c7ba0..0x2c7bcc]
- (void)setScorePill:(id)scorePill {
    self->_scorePill = scorePill;
    return;
}

// [0x2c7bcc..0x2c7bd8]
- (id)boundUID {
    return self->_boundUID;
}

// [0x2c7bd8..0x2c7be4]
- (void)setBoundUID:(id)boundUID {
    self->_boundUID = boundUID;
    return;
}

// [0x2c7be4..0x2c7bf0]
- (BOOL)pending {
    return self->_pending;
}

// [0x2c7bf0..0x2c7bfc]
- (void)setPending:(BOOL)pending {
    self->_pending = pending;
    return;
}

// [0x2c7bfc..0x2c7c08]
- (id)avatar {
    return self->_avatar;
}

// [0x2c7c08..0x2c7c34]
- (void)setAvatar:(id)avatar {
    self->_avatar = avatar;
    return;
}

// [0x2c7c34..0x2c7c40]
- (id)name {
    return self->_name;
}

// [0x2c7c40..0x2c7c6c]
- (void)setName:(id)name {
    self->_name = name;
    return;
}


@end
