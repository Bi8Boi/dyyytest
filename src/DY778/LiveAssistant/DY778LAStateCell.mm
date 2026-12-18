// ============================================================================
//  DY778LAStateCell.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAStateCell : UITableViewCell
//  Layout    : Binary Class @ 0x8852f0 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 9 methods, 1 helper/hook funcs
//  Class Refs: DY778LAGroupSurface, DY778LAStateView, NSArray, NSLayoutConstraint, UIBackgroundConfiguration, UIColor, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2c021c..0x2c03d0] // Refs: NSArray, NSLayoutConstraint
DYVal hook_or_fn_0x2c021c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x28;
    DYVal stack_chk_guard;
    r1 = [(id)arg0 setTranslatesAutoresizingMaskIntoConstraints:0];
    r2 = [(id)arg1 addSubview:arg0];
    r3 = [(id)arg0 leadingAnchor];
    r4 = [(id)arg1 leadingAnchor];
    r5 = [(id)r3 constraintEqualToAnchor:r4 constant:arg3];
    r6 = [(id)arg0 trailingAnchor];
    r7 = [(id)arg1 trailingAnchor];
    r8 = [(id)r6 constraintEqualToAnchor:r7 constant:arg3];
    r9 = [(id)arg0 topAnchor];
    r10 = [(id)arg1 topAnchor];
    r11 = [(id)r9 constraintEqualToAnchor:r10 constant:arg3];
    r12 = [(id)arg0 bottomAnchor];
    r13 = [(id)arg1 bottomAnchor];
    r14 = [(id)r12 constraintEqualToAnchor:r13 constant:arg3];
    r15 = [NSArray arrayWithObjects:&local_0x28 count:4];
    r16 = [NSLayoutConstraint activateConstraints:r15];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x2c03cc;
    return r3;

label_0x2c03cc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAStateCell

@implementation DY778LAStateCell

// [0x2bff10..0x2c00a0]
- (id)initWithStyle:(NSInteger)style reuseIdentifier:(id)reuseIdentifier {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (!r1) goto label_0x2c0094;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [UIColor clearColor];
    r5 = [(id)r1 contentView];
    r6 = [(id)r5 setBackgroundColor:r4];
    r7 = [(id)r1 setSelectionStyle:0];
    r8 = [UIBackgroundConfiguration clearConfiguration];
    r9 = [(id)r1 setBackgroundConfiguration:r8];
    r10 = [UIView new];
    r11 = [(id)r1 setBackgroundView:r10];
    r12 = [UIColor clearColor];
    r13 = [(id)r1 backgroundView];
    r14 = [(id)r13 setBackgroundColor:r12];
    r15 = [(id)r1 contentView];
    r16 = [[DY778LAGroupSurface alloc] initIn:r15];
    r1->_card = r16;
    r17 = [[DY778LAStateView alloc] initCompact:1];
    r1->_state = r17;
    r18 = hook_or_fn_0x2c021c(r1->_state, r1->_card, 1, reuseIdentifier);
    r19 = [r1->_state heightAnchor];
    r20 = [(id)r19 constraintGreaterThanOrEqualToConstant:1];
    r21 = [(id)r20 setPriority:1];
    r22 = [(id)r20 setActive:1];

label_0x2c0094: ;
    return r1;
}

// [0x2c00a0..0x2c00dc]
- (void)setGrouped:(BOOL)grouped last:(BOOL)last {
    DYVal r1, r2;
    r1 = [self card];
    r2 = [(id)r1 setGrouped:grouped last:last];
    return;
}

// [0x2c00dc..0x2c012c]
- (void)setTitle:(id)title detail:(id)detail loading:(BOOL)loading {
    DYVal r1, r2;
    r1 = [self state];
    r2 = [(id)r1 setTitle:title detail:detail loading:loading];
    return;
}

// [0x2c012c..0x2c0180]
- (void)prepareForReuse {
    DYVal r1, r2, r3;
    r1 = [super prepareForReuse];
    r2 = [self state];
    r3 = [(id)r2 setTitle:0 detail:0 loading:0];
    return;
}

// [0x2c0180..0x2c018c]
- (id)state {
    return self->_state;
}

// [0x2c018c..0x2c01b8]
- (void)setState:(id)state {
    self->_state = state;
    return;
}

// [0x2c01b8..0x2c01c4]
- (id)card {
    return self->_card;
}

// [0x2c01c4..0x2c01f0]
- (void)setCard:(id)card {
    self->_card = card;
    return;
}

// [0x2c01f0..0x2c021c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
