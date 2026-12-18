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
    r1 = DYMsg(arg0, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r2 = DYMsg(arg1, @selector(addSubview:), arg0);
    r3 = DYMsg(arg0, @selector(leadingAnchor));
    r4 = DYMsg(arg1, @selector(leadingAnchor));
    r5 = DYMsg(r3, @selector(constraintEqualToAnchor:constant:), r4, arg3);
    r6 = DYMsg(arg0, @selector(trailingAnchor));
    r7 = DYMsg(arg1, @selector(trailingAnchor));
    r8 = DYMsg(r6, @selector(constraintEqualToAnchor:constant:), r7, arg3);
    r9 = DYMsg(arg0, @selector(topAnchor));
    r10 = DYMsg(arg1, @selector(topAnchor));
    r11 = DYMsg(r9, @selector(constraintEqualToAnchor:constant:), r10, arg3);
    r12 = DYMsg(arg0, @selector(bottomAnchor));
    r13 = DYMsg(arg1, @selector(bottomAnchor));
    r14 = DYMsg(r12, @selector(constraintEqualToAnchor:constant:), r13, arg3);
    r15 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x28, 4);
    r16 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r15);
    if (stack_chk_guard != stack_chk_guard) goto label_0x2c03cc;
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
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAStateCell")), @selector(initWithStyle:reuseIdentifier:), style, reuseIdentifier);
    if (!r1) goto label_0x2c0094;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r5 = DYMsg(r1, @selector(contentView));
    r6 = DYMsg(r5, @selector(setBackgroundColor:), r4);
    r7 = DYMsg(r1, @selector(setSelectionStyle:), 0);
    r8 = DYMsg(objc_getClass("UIBackgroundConfiguration"), @selector(clearConfiguration));
    r9 = DYMsg(r1, @selector(setBackgroundConfiguration:), r8);
    r10 = DYMsg(objc_getClass("UIView"), @selector(new));
    r11 = DYMsg(r1, @selector(setBackgroundView:), r10);
    r12 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r13 = DYMsg(r1, @selector(backgroundView));
    r14 = DYMsg(r13, @selector(setBackgroundColor:), r12);
    r15 = DYMsg(r1, @selector(contentView));
    r16 = DYMsg(DYMsg(objc_getClass("DY778LAGroupSurface"), @selector(alloc)), @selector(initIn:), r15);
    ((DY778LAStateCell *)(id)DYVal(r1))->_card = r16;
    r17 = DYMsg(DYMsg(objc_getClass("DY778LAStateView"), @selector(alloc)), @selector(initCompact:), 1);
    ((DY778LAStateCell *)(id)DYVal(r1))->_state = r17;
    r18 = hook_or_fn_0x2c021c(((DY778LAStateCell *)(id)DYVal(r1))->_state, ((DY778LAStateCell *)(id)DYVal(r1))->_card, 1, reuseIdentifier);
    r19 = DYMsg(((DY778LAStateCell *)(id)DYVal(r1))->_state, @selector(heightAnchor));
    r20 = DYMsg(r19, @selector(constraintGreaterThanOrEqualToConstant:), 1);
    r21 = DYMsg(r20, @selector(setPriority:), 1);
    r22 = DYMsg(r20, @selector(setActive:), 1);

label_0x2c0094: ;
    return r1;
}

// [0x2c00a0..0x2c00dc]
- (void)setGrouped:(BOOL)grouped last:(BOOL)last {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(card));
    r2 = DYMsg(r1, @selector(setGrouped:last:), grouped, last);
    return;
}

// [0x2c00dc..0x2c012c]
- (void)setTitle:(id)title detail:(id)detail loading:(BOOL)loading {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(state));
    r2 = DYMsg(r1, @selector(setTitle:detail:loading:), title, detail, loading);
    return;
}

// [0x2c012c..0x2c0180]
- (void)prepareForReuse {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DY778LAStateCell")), @selector(prepareForReuse));
    r2 = DYMsg(self, @selector(state));
    r3 = DYMsg(r2, @selector(setTitle:detail:loading:), 0, 0, 0);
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


@end
