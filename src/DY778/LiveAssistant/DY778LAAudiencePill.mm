// ============================================================================
//  DY778LAAudiencePill.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAAudiencePill : UIView
//  Layout    : Binary Class @ 0x884af8 | Instance Size: 56 bytes
//  Members   : 6 ivars, 6 properties, 19 methods, 0 helper/hook funcs
//  Class Refs: NSString, UIActivityIndicatorView, UIColor, UIFont, UILabel, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DY778LAAudiencePill

@implementation DY778LAAudiencePill

// [0x27ca98..0x27cbd4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x0;
    DYVal v3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x27cbb8;
    r2 = [(id)r1 setUserInteractionEnabled:0];
    r3 = [(id)r1 setIsAccessibilityElement:1];
    r4 = [UILabel new];
    r1->_label = r4;
    r5 = [r1->_label setTextAlignment:1];
    r6 = [r1->_label setNumberOfLines:2];
    r7 = [r1->_label setLineBreakMode:1];
    r8 = [UIFont monospacedDigitSystemFontOfSize:1 weight:v3];
    r9 = [r1->_label setFont:r8];
    r10 = [r1->_label setAdjustsFontSizeToFitWidth:1];
    r11 = [r1->_label setMinimumScaleFactor:1];
    r12 = [UILabel new];
    r1->_sourceLabel = r12;
    r13 = [r1->_sourceLabel setTextAlignment:1];
    r14 = [UIFont systemFontOfSize:1 weight:v3];
    r15 = [r1->_sourceLabel setFont:r14];
    r16 = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:100];
    r1->_spinner = r16;
    r17 = [r1->_spinner setHidesWhenStopped:1];
    r18 = DY_SDK_CALL(CGAffineTransformMakeScale, r17, @selector(initWithFrame:), 1);
    r19 = [r1->_spinner setTransform:&local_0x0];
    r20 = [(id)r1 addSubview:r1->_label];
    r21 = [(id)r1 addSubview:r1->_sourceLabel];
    r22 = [(id)r1 addSubview:r1->_spinner];

label_0x27cbb8: ;
    return r1;
}

// [0x27cbd4..0x27cd20]
- (void)refreshColors {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v0, v2;
    r1 = [self source];
    r2 = [(id)r1 isEqual:@"pk_contribution"];
    if (!(r2 & 1)) goto label_0x27cc20;
    r3 = [UIColor systemIndigoColor];
    goto label_0x27cc2c;

label_0x27cc20: ;
    r4 = [(id)v0 systemTealColor];
    r5 = [(id)r4 colorWithAlphaComponent:v2];
    r6 = [self setBackgroundColor:r5];
    r7 = [self label];
    r8 = [(id)r7 text];
    r9 = [(id)r8 hasPrefix:@"-"];
    if (!r9) goto label_0x27cc9c;
    r10 = [UIColor systemRedColor];
    goto label_0x27cca8;

label_0x27cc9c: ;
    r11 = [(id)v0 labelColor];
    r12 = [self label];
    r13 = [(id)r12 setTextColor:r11];
    r14 = [UIColor secondaryLabelColor];
    r15 = [self sourceLabel];
    r16 = [(id)r15 setTextColor:r14];
    r17 = [self spinner];
    r18 = [(id)r17 setColor:r4];
    return;

label_0x27cc2c: ;
label_0x27cca8: ;
    return;
}

// [0x27cd20..0x27cfb8]
- (void)updateScore:(id)updateScore source:(id)source waiting:(BOOL)waiting {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal local_0x10;
    DYVal v30, v6;
    r1 = [self setSource:source];
    r2 = [self setWaiting:waiting];
    r3 = updateScore.length;
    if (!r3) goto label_0x27cd88;
    r4 = hook_or_fn_0x2b3818(updateScore, v30, waiting, source);
    r5 = [(id)r4 stringByAppendingString:@" 分"];
    goto label_0x27cd98;

label_0x27cd98: ;
    r6 = [source isEqual:@"pk_contribution"];
    r7 = [self sourceLabel];
    r8 = [(id)r7 setText:((r6 != 0) ? @"本场PK" : @"房间贡献")];
    r9 = [self label];
    r10 = [(id)r9 text];
    r11 = [(id)r10 isEqual:((waiting != 0) ? @"获取中" : @"未公开")];
    if ((r11 & 1)) goto label_0x27ceec;
    r12 = [self window];
    if (!r12) goto label_0x27ced0;
    r13 = [self label];
    r14 = [(id)r13 text];
    r15 = [(id)r14 length];
    if (!r15) goto label_0x27cec4;
    r16 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled, r15, ((waiting != 0) ? @"获取中" : @"未公开"));
    if ((r16 & 1)) goto label_0x27ced0;
    r17 = [self label];
    r18 = [UIView transitionWithView:r17 duration:0x500006 options:&local_0x10 animations:0 completion:v6];
    goto label_0x27cee8;

label_0x27ced0: ;
    r19 = [self label];
    r20 = [(id)r19 setText:((waiting != 0) ? @"获取中" : @"未公开")];

label_0x27cee8: ;

label_0x27ceec: ;
    if (!waiting) goto label_0x27cf20;
    r21 = [self window];
    if (!r21) goto label_0x27cf20;
    r22 = [self spinner];
    r23 = [(id)r22 startAnimating];
    goto label_0x27cf38;

label_0x27cf20: ;
    r24 = [self spinner];
    r25 = [(id)r24 stopAnimating];
    r26 = [self sourceLabel];
    r27 = [(id)r26 text];
    r28 = [NSString stringWithFormat:@"%@，%@"];
    r29 = [self setAccessibilityLabel:r28];
    r30 = [self refreshColors];
    r31 = [self setNeedsLayout];
    return;

label_0x27cd88: ;
label_0x27cec4: ;
label_0x27cf38: ;
    return;
}

// [0x27cfb8..0x27d038]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [super didMoveToWindow];
    r2 = [self waiting];
    if (!r2) goto label_0x27d014;
    r3 = [self window];
    if (!r3) goto label_0x27d014;
    r4 = [self spinner];
    r5 = [(id)r4 startAnimating];
    goto label_0x27d02c;

label_0x27d014: ;
    r6 = [(id)r4 spinner];
    r7 = [(id)r6 stopAnimating];
    return;

label_0x27d02c: ;
    return;
}

// [0x27d038..0x27d068]
- (void)traitCollectionDidChange:(id)traitCollectionDidChange {
    DYVal r1, r2;
    r1 = [super traitCollectionDidChange:traitCollectionDidChange];
    r2 = [self refreshColors];
    return;
}

// [0x27d068..0x27d170]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal v2;
    double d0 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self layer];
    r4 = [(id)r3 setCornerRadius:d0];
    r5 = [self waiting];
    r6 = [self bounds];
    r7 = [self spinner];
    r8 = [(id)r7 setCenter:v2];
    r9 = [self bounds];
    r10 = [self bounds];
    r11 = [self label];
    r12 = [(id)r11 setFrame:CGRectMake(-17, 3, d2, d3)];
    r13 = [self bounds];
    r14 = [self bounds];
    r15 = [self sourceLabel];
    r16 = [(id)r15 setFrame:CGRectMake(5, 3, d2, 11)];
    return;
}

// [0x27d170..0x27d17c]
- (id)label {
    return self->_label;
}

// [0x27d17c..0x27d1a8]
- (void)setLabel:(id)label {
    self->_label = label;
    return;
}

// [0x27d1a8..0x27d1b4]
- (id)sourceLabel {
    return self->_sourceLabel;
}

// [0x27d1b4..0x27d1e0]
- (void)setSourceLabel:(id)sourceLabel {
    self->_sourceLabel = sourceLabel;
    return;
}

// [0x27d1e0..0x27d1ec]
- (id)spinner {
    return self->_spinner;
}

// [0x27d1ec..0x27d218]
- (void)setSpinner:(id)spinner {
    self->_spinner = spinner;
    return;
}

// [0x27d218..0x27d224]
- (id)uid {
    return self->_uid;
}

// [0x27d224..0x27d230]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}

// [0x27d230..0x27d23c]
- (id)source {
    return self->_source;
}

// [0x27d23c..0x27d248]
- (void)setSource:(id)source {
    self->_source = source;
    return;
}

// [0x27d248..0x27d254]
- (BOOL)waiting {
    return self->_waiting;
}

// [0x27d254..0x27d260]
- (void)setWaiting:(BOOL)waiting {
    self->_waiting = waiting;
    return;
}

// [0x27d260..0x27d294]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
