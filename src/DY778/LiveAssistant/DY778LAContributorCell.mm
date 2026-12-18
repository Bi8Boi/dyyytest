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
    r1 = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (!r1) goto label_0x2c7018;
    r2 = [(id)r1 setSelectionStyle:0];
    r3 = [UIColor clearColor];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [(id)r1 setIsAccessibilityElement:1];
    r6 = [UIView new];
    r7 = [(id)r1 setBackgroundView:r6];
    r8 = [UIColor clearColor];
    r9 = [(id)r1 backgroundView];
    r10 = [(id)r9 setBackgroundColor:r8];
    r11 = [UIBackgroundConfiguration clearConfiguration];
    r12 = [(id)r1 setBackgroundConfiguration:r11];
    r13 = [(id)r1 contentView];
    r14 = [[DY778LAGroupSurface alloc] initIn:r13];
    r1->_card = r14;
    r15 = hook_or_fn_0x2c6a7c(r1->_card, @selector(initWithStyle:reuseIdentifier:), r13, reuseIdentifier);
    r1->_rank = r15;
    r16 = hook_or_fn_0x2c236c(r1->_rank, @selector(initWithStyle:reuseIdentifier:), r13, reuseIdentifier);
    r1->_avatar = r16;
    r17 = [UIColor labelColor];
    r18 = hook_or_fn_0x2bf874(r17, 0, r13, reuseIdentifier);
    r1->_name = r18;
    r19 = [r1->_name setNumberOfLines:2];
    r20 = [r1->_name setContentCompressionResistancePriority:0 forAxis:reuseIdentifier];
    r21 = [r1->_name setContentHuggingPriority:0 forAxis:reuseIdentifier];
    r22 = [DY778LAValuePill new];
    r1->_scorePill = r22;
    r23 = [UIColor labelColor];
    r24 = hook_or_fn_0x2bf874(r23, 1, 0, reuseIdentifier);
    r1->_score = r24;
    r25 = [r1->_score setNumberOfLines:0];
    r26 = [r1->_score setLineBreakMode:1];
    r27 = [r1->_score setTextAlignment:1];
    r28 = [r1->_score setContentHuggingPriority:0 forAxis:reuseIdentifier];
    r29 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:100];
    r1->_spinner = r29;
    r30 = [r1->_spinner setHidesWhenStopped:1];
    r31 = [DAITheme monoAccentBg];
    r32 = [r1->_spinner setColor:r31];
    r33 = [r1->_spinner setHidden:1];
    r34 = [UIColor secondaryLabelColor];
    r35 = hook_or_fn_0x2bf874(r34, 0, 1, reuseIdentifier);
    r1->_sourceLabel = r35;
    r36 = [r1->_sourceLabel setTextAlignment:1];
    r37 = [r1->_sourceLabel setHidden:1];
    r38 = [NSArray arrayWithObjects:&local_0x58 count:2];
    r39 = hook_or_fn_0x2bf950(r38, 0, &local_0x58, 2);
    r40 = [NSArray arrayWithObjects:&local_0x68 count:2];
    r41 = hook_or_fn_0x2bf950(r40, 1, &local_0x68, 2);
    r42 = hook_or_fn_0x2c021c(r41, r1->_scorePill, &local_0x68, 2);
    r43 = [r1->_rank setContentCompressionResistancePriority:0 forAxis:2];
    r44 = [DAITheme monoAccentBg];
    r45 = hook_or_fn_0x2bf874(r44, 0, 0, 2);
    r1->_groupLabel = r45;
    r46 = [r1->_groupLabel setHidden:1];
    r47 = [NSArray arrayWithObjects:&local_0x48 count:2];
    r48 = hook_or_fn_0x2bf950(r47, 1, &local_0x48, 2);
    r49 = [(id)r48 setContentHuggingPriority:0 forAxis:2];
    r50 = [NSArray arrayWithObjects:&local_0x28 count:4];
    r51 = hook_or_fn_0x2bf950(r50, 0, &local_0x28, 4);
    r52 = hook_or_fn_0x2c021c(r51, r1->_card, &local_0x28, 4);
    r53 = [r1->_scorePill widthAnchor];
    r54 = [r1->_card widthAnchor];
    r55 = [(id)r53 constraintLessThanOrEqualToAnchor:r54 multiplier:4];
    r56 = [(id)r55 setActive:1];
    if ((*stack_chk_guard) != 0x5c0000) goto label_0x2c7038;
    return r1;

label_0x2c7038: ;

label_0x2c7018: ;
    return (id)DYVal();
}

// [0x2c703c..0x2c7078]
- (void)setGrouped:(BOOL)grouped last:(BOOL)last {
    DYVal r1, r2;
    r1 = [self card];
    r2 = [(id)r1 setGrouped:grouped last:last];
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
    r1 = [bind objectForKeyedSubscript:@"uid"];
    r2 = hook_or_fn_0x2a18cc(r1, v30, @"uid", avatarURLs);
    r3 = [self boundUID];
    r4 = [(id)r3 isEqual:r2];
    if ((r4 & 1)) goto label_0x2c7124;
    r5 = [self score];
    r6 = [(id)r5 setText:0];
    r7 = [self score];
    r8 = hook_or_fn_0x2bf654(r7, 0, 0, avatarURLs);

label_0x2c7124: ;
    r9 = [self setBoundUID:r2];
    r10 = [self rank];
    r11 = hook_or_fn_0x2c673c(r10, rank, 0);
    r12 = hook_or_fn_0x29c0fc(@"contributorRank", rank, 0);
    r13 = [self rank];
    r14 = [(id)r13 setHidden:0];
    r15 = hook_or_fn_0x29c0fc(@"contributorAvatar", rank, 0);
    r16 = [self avatar];
    r17 = [(id)r16 setHidden:0];
    r18 = hook_or_fn_0x29c0fc(@"contributorScore", rank, 0);
    r19 = [self scorePill];
    r20 = [(id)r19 setHidden:0];
    r21 = [bind objectForKeyedSubscript:@"name"];
    r22 = hook_or_fn_0x2c24b0(r21, rank, @"name");
    r23 = [self name];
    r24 = [(id)r23 setText:((r22 == 0) ? @"昵称未公开" : r22)];
    r25 = [self avatar];
    r26 = [bind objectForKeyedSubscript:@"uid"];
    r27 = hook_or_fn_0x2a18cc(r26, rank, @"uid");
    r28 = hook_or_fn_0x214234(r25, avatarURLs, r27);
    r29 = [bind objectForKeyedSubscript:@"contribution"];
    if (!(pk & 1)) goto label_0x2c72a8;
    r30 = hook_or_fn_0x2a1ab4(r29, avatarURLs, @"contribution");
    goto label_0x2c72b4;

label_0x2c72a8: ;
    r31 = hook_or_fn_0x2a19ac();
    r32 = [(id)r31 length];
    if (!r32) goto label_0x2c72c8;
    goto label_0x2c72e8;

label_0x2c72c8: ;
    r33 = [bind objectForKeyedSubscript:@"pending"];
    r34 = [(id)r33 boolValue];

label_0x2c72e8: ;
    r35 = [self setPending:r34];
    r36 = [self spinner];
    r37 = [(id)r36 setHidden:r33];
    if ((r33 & 1)) goto label_0x2c734c;
    r38 = [self window];
    if (!r38) goto label_0x2c734c;
    r39 = [self spinner];
    r40 = [(id)r39 startAnimating];
    goto label_0x2c7364;

label_0x2c734c: ;
    r41 = [self spinner];
    r42 = [(id)r41 stopAnimating];
    r43 = [bind objectForKeyedSubscript:@"source"];
    r44 = [(id)r43 isEqual:@"gift_observed"];
    r45 = [self score];
    r46 = [(id)r31 length];
    if (!r46) goto label_0x2c73f0;
    r47 = hook_or_fn_0x2b3818(r31, @"gift_observed");
    r48 = [(id)r47 stringByAppendingString:((r44 != 0) ? @" 钻" : @" 分")];
    goto label_0x2c7408;

label_0x2c73f0: ;
    r49 = hook_or_fn_0x2bf78c(r45, ((r34 != 0) ? @"获取中" : @"暂无分值"));
    if (!r46) goto label_0x2c741c;
    r50 = [bind objectForKeyedSubscript:@"sourceLabel"];
    r51 = hook_or_fn_0x2a18cc(r50, ((r34 != 0) ? @"获取中" : @"暂无分值"), @"sourceLabel");
    r52 = [self sourceLabel];
    r53 = [(id)r52 setText:r51];
    r54 = [self sourceLabel];
    r55 = [(id)r54 text];
    r56 = [(id)r55 length];
    if (!r56) goto label_0x2c74a8;
    r57 = hook_or_fn_0x29c0fc(@"contributorSource", ((r34 != 0) ? @"获取中" : @"暂无分值"), r51);
    goto label_0x2c74ac;

label_0x2c74a8: ;

label_0x2c74ac: ;
    r58 = [self sourceLabel];
    r59 = [(id)r58 setHidden:1];
    r60 = [bind objectForKeyedSubscript:@"groupLabel"];
    r61 = hook_or_fn_0x2a18cc(r60, @"groupLabel");
    r62 = [self groupLabel];
    r63 = [(id)r62 setText:r61];
    r64 = [self groupLabel];
    r65 = [(id)r64 text];
    r66 = [(id)r65 length];
    if (!r66) goto label_0x2c7558;
    r67 = hook_or_fn_0x29c0fc(@"contributorGroup", r61);
    goto label_0x2c755c;

label_0x2c7558: ;

label_0x2c755c: ;
    r68 = [self groupLabel];
    r69 = [(id)r68 setHidden:1];
    r70 = [self score];
    r71 = hook_or_fn_0x2bf654(r70, r34, 1);
    r72 = [(id)r31 length];
    if (!r72) goto label_0x2c75cc;
    if (!(pk & 1)) goto label_0x2c75dc;
    r73 = [UIColor systemIndigoColor];
    goto label_0x2c75e8;

label_0x2c75cc: ;
    r74 = [(id)v0 secondaryLabelColor];
    goto label_0x2c75e8;

label_0x2c75dc: ;
    r75 = [(id)v0 systemTealColor];

label_0x2c75e8: ;
    r76 = [(id)r31 hasPrefix:@"-"];
    if (!r76) goto label_0x2c7628;
    r77 = [UIColor systemRedColor];
    goto label_0x2c766c;
    r78 = [(id)r31 length];
    if (!r78) goto label_0x2c7654;
    r79 = [UIColor labelColor];
    goto label_0x2c766c;

label_0x2c7654: ;
    r80 = [(id)v0 secondaryLabelColor];

label_0x2c766c: ;
    r81 = [self score];
    r82 = [(id)r81 setTextColor:r80];
    if (!1) goto label_0x2c7690;

label_0x2c7690: ;
    if (!0) goto label_0x2c7698;

label_0x2c7698: ;
    if (!r76) goto label_0x2c76a4;

label_0x2c76a4: ;
    r83 = [(id)v0 colorWithAlphaComponent:v2];
    r84 = [self scorePill];
    r85 = [(id)r84 setBackgroundColor:r83];
    r86 = [self name];
    r87 = [(id)r86 text];
    r88 = [NSMutableArray arrayWithObject:r87];
    r89 = [self rank];
    r90 = [(id)r89 isHidden];
    if ((r90 & 1)) goto label_0x2c7764;
    r91 = [NSString stringWithFormat:@"第 %@ 名"];
    r92 = [(id)r88 insertObject:r91 atIndex:0];

label_0x2c7764: ;
    r93 = [self sourceLabel];
    r94 = [(id)r93 isHidden];
    if ((r94 & 1)) goto label_0x2c77b0;
    r95 = [self sourceLabel];
    r96 = [(id)r95 text];
    r97 = [(id)r88 addObject:r96];

label_0x2c77b0: ;
    r98 = [self scorePill];
    r99 = [(id)r98 isHidden];
    if ((r99 & 1)) goto label_0x2c77fc;
    r100 = [self score];
    r101 = [(id)r100 text];
    r102 = [(id)r88 addObject:r101];

label_0x2c77fc: ;
    r103 = [self groupLabel];
    r104 = [(id)r103 isHidden];
    if ((r104 & 1)) goto label_0x2c7848;
    r105 = [self groupLabel];
    r106 = [(id)r105 text];
    r107 = [(id)r88 insertObject:r106 atIndex:0];

label_0x2c7848: ;
    r108 = [(id)r88 componentsJoinedByString:@"，"];
    r109 = [self setAccessibilityLabel:r108];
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
    r1 = [super prepareForReuse];
    r2 = [self setPending:0];
    r3 = [self spinner];
    r4 = [(id)r3 stopAnimating];
    r5 = [self score];
    r6 = [(id)r5 setText:0];
    r7 = [self setBoundUID:0];
    r8 = [self groupLabel];
    r9 = [(id)r8 setText:0];
    r10 = [self groupLabel];
    r11 = [(id)r10 setHidden:1];
    r12 = [self sourceLabel];
    r13 = [(id)r12 setText:0];
    r14 = [self sourceLabel];
    r15 = [(id)r14 setHidden:1];
    r16 = [self score];
    r17 = hook_or_fn_0x2bf654(r16, 0, 1);
    r18 = [self avatar];
    r19 = hook_or_fn_0x214234(r18, NSArray0__struct, @"");
    return;
}

// [0x2c79a0..0x2c7a44]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x2c7a00;
    r3 = [self pending];
    if (!r3) goto label_0x2c7a00;
    r4 = [self spinner];
    r5 = [(id)r4 startAnimating];
    goto label_0x2c7a14;

label_0x2c7a00: ;
    r6 = [self spinner];
    r7 = [(id)r6 stopAnimating];
    r8 = [self score];
    r9 = [self pending];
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

// [0x2c7c6c..0x2c7cb4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
