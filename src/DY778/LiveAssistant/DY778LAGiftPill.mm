// ============================================================================
//  DY778LAGiftPill.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAGiftPill : UIView
//  Layout    : Binary Class @ 0x884df0 | Instance Size: 16 bytes
//  Members   : 1 ivars, 1 properties, 5 methods, 3 helper/hook funcs
//  Class Refs: NSArray, NSLayoutConstraint, NSMutableDictionary, NSNumber, UIFont, UIFontMetrics, UILabel
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x29c24c..0x29c330] // Refs: NSMutableDictionary, NSNumber
DYVal hook_or_fn_0x29c24c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x0, local_0x40;
    DYVal stack_chk_guard, v8;
    r1 = [NSMutableDictionary new];
    r2 = hook_or_fn_0x29c0a4(r1, arg1, arg2, arg3);
    r3 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (!r3) goto label_0x29c30c;

label_0x29c294: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x29c2a4;
    r4 = DY_SDK_CALL(objc_enumerationMutation, r2);
    r5 = [(*v8)[0] objectForKeyedSubscript:@"key"];
    r6 = hook_or_fn_0x29c0fc(r5, @"key");
    r7 = [NSNumber numberWithBool:r6];
    r8 = [(*v8)[0] objectForKeyedSubscript:@"key"];
    r9 = [(id)r1 setObject:r7 forKeyedSubscript:r8];
    if ((0 + 1) < r3) goto label_0x29c298;
    r10 = [(id)r2 countByEnumeratingWithState:&local_0x0 objects:&local_0x40 count:16];
    if (r10) goto label_0x29c294;
    r11 = [(id)r1 copy];
    if ((*stack_chk_guard) != (*v8)) goto label_0x29c32c;
    return r11;

label_0x29c32c: ;

label_0x29c298: ;
label_0x29c2a4: ;
label_0x29c30c: ;
    return (DYVal)DYVal();
}

// [0x29c4a0..0x29c574] // Refs: UIFont, UIFontMetrics, UILabel
DYVal hook_or_fn_0x29c4a0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal v0, v2, v3, v30;
    r1 = [UILabel new];
    if (!(arg1 & 1)) goto label_0x29c504;
    r2 = [UIFont monospacedDigitSystemFontOfSize:v30 weight:arg3];
    goto label_0x29c510;

label_0x29c504: ;
    r3 = [(id)v0 systemFontOfSize:v2 weight:v3];

label_0x29c510: ;
    r4 = [UIFontMetrics metricsForTextStyle:(*UIFontTextStyleBody)];
    r5 = [(id)r4 scaledFontForFont:v0];
    r6 = [(id)r1 setFont:r5];
    r7 = [(id)r1 setAdjustsFontForContentSizeCategory:1];
    r8 = [(id)r1 setTextColor:arg0];
    r9 = [(id)r1 setNumberOfLines:0];
    return r1;
}

// [0x29c574..0x29c724] // Refs: NSArray, NSLayoutConstraint
DYVal hook_or_fn_0x29c574(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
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
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x29c720;
    return r3;

label_0x29c720: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LAGiftPill

@implementation DY778LAGiftPill

// [0x29c330..0x29c3fc]
- (id)initWithColor:(id)color {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(color, d1, d2, d3)];
    if (!r1) goto label_0x29c3ec;
    r2 = [color colorWithAlphaComponent:color];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 layer];
    r5 = [(id)r4 setCornerCurve:(*kCACornerCurveContinuous)];
    r6 = hook_or_fn_0x29c4a0(color, 1, (*kCACornerCurveContinuous));
    r1->_label = r6;
    r7 = [r1->_label setTextAlignment:1];
    r8 = [r1->_label setLineBreakMode:1];
    r9 = hook_or_fn_0x29c574(r1->_label, r1, 1);
    return r1;

label_0x29c3ec: ;
    return (id)DYVal();
}

// [0x29c3fc..0x29c45c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5;
    double d0 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, @selector(layoutSubviews));
    r4 = [self layer];
    r5 = [(id)r4 setCornerRadius:(d0 * 0.5)];
    return;
}

// [0x29c45c..0x29c468]
- (id)label {
    return self->_label;
}

// [0x29c468..0x29c494]
- (void)setLabel:(id)label {
    self->_label = label;
    return;
}

// [0x29c494..0x29c4a0]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
