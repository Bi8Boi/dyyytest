// ============================================================================
//  DITopDropSliderPill.mm
//  Subsystem : DI / Settings
//  Hierarchy : DITopDropSliderPill : UIControl
//  Layout    : Binary Class @ 0x888c98 | Instance Size: 72 bytes
//  Members   : 9 ivars, 9 properties, 25 methods, 0 helper/hook funcs
//  Class Refs: NSString, UIColor, UIFont, UIImage, UIImageSymbolConfiguration, UIImageView, UILabel, UIView (+1 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DITopDropSliderPill

@implementation DITopDropSliderPill

// [0x46a5ac..0x46aac8]
- (id)initWithFrame:(CGRect)frame title:(id)title symbol:(id)symbol clearGlass:(BOOL)clearGlass alignRight:(BOOL)alignRight initialValue:(double)initialValue {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69;
    DYVal v3;
    double d3 = 0.0, d9 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, title, symbol, clearGlass)];
    if (!r1) goto label_0x46aaa8;
    r1->_clearGlass = symbol;
    r1->_alignRight = clearGlass;
    r1->_value = 1;
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, @selector(initWithFrame:), frame, title);
    r3 = DY_SDK_CALL(CGRectGetHeight, r2, @selector(initWithFrame:), frame, title);
    r4 = [[UIVisualEffectView alloc] initWithEffect:0];
    r1->_glassBg = r4;
    r5 = [(id)r1 bounds];
    r6 = [r1->_glassBg setFrame:CGRectMake(1, 0.0, symbol, clearGlass)];
    r7 = [r1->_glassBg setUserInteractionEnabled:0];
    r8 = [r1->_glassBg setClipsToBounds:1];
    r9 = [(id)r1 addSubview:r1->_glassBg];
    r10 = [[UIView alloc] initWithFrame:CGRectMake(1, 0.0, symbol, clearGlass)];
    r1->_fillBar = r10;
    r11 = [UIColor colorWithWhite:r1->_glassBg alpha:title];
    r12 = [r1->_fillBar setBackgroundColor:r11];
    r13 = [r1->_fillBar layer];
    r14 = [(id)r13 setCornerRadius:1];
    r15 = [r1->_fillBar setUserInteractionEnabled:0];
    r16 = [r1->_glassBg contentView];
    r17 = [(id)r16 addSubview:r1->_fillBar];
    r18 = title.length;
    r19 = [[UIImageView alloc] initWithFrame:CGRectMake(11, 0.26, 15, 15)];
    r1->_iconIV = r19;
    r20 = [r1->_iconIV setContentMode:1];
    if (!r18) goto label_0x46a7c4;
    r21 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:title];
    r22 = [UIImage systemImageNamed:title withConfiguration:r21];
    r23 = [(id)r22 imageWithRenderingMode:2];
    r24 = [r1->_iconIV setImage:r23];
    goto label_0x46a7c8;

label_0x46a7c4: ;

label_0x46a7c8: ;
    r25 = [r1->_iconIV setHidden:(r18 == 0)];
    r26 = [UIColor colorWithWhite:(r18 == 0) alpha:v3];
    r27 = [r1->_iconIV setTintColor:r26];
    r28 = [r1->_iconIV setUserInteractionEnabled:0];
    r29 = [r1->_glassBg contentView];
    r30 = [(id)r29 addSubview:r1->_iconIV];
    r31 = [[UILabel alloc] initWithFrame:CGRectMake(1, 0.0, 56, d3)];
    r1->_titleLbl = r31;
    r32 = [r1->_titleLbl setText:frame];
    r33 = [UIFont systemFontOfSize:frame weight:v3];
    r34 = [r1->_titleLbl setFont:r33];
    r35 = [UIColor colorWithWhite:r33 alpha:v3];
    r36 = [r1->_titleLbl setTextColor:r35];
    r37 = [UIColor blackColor];
    r38 = [(id)r37 CGColor];
    r39 = [r1->_titleLbl layer];
    r40 = [(id)r39 setShadowColor:r38];
    r41 = [r1->_titleLbl layer];
    r42 = [(id)r41 setShadowOpacity:r38];
    r43 = [r1->_titleLbl layer];
    r44 = [(id)r43 setShadowRadius:r38];
    r45 = [r1->_titleLbl layer];
    r46 = [(id)r45 setShadowOffset:r38];
    r47 = [r1->_titleLbl setUserInteractionEnabled:0];
    r48 = [r1->_glassBg contentView];
    r49 = [(id)r48 addSubview:r1->_titleLbl];
    r50 = [[UILabel alloc] initWithFrame:CGRectMake((d9 + -50), 0.0, 38, d3)];
    r1->_percentLbl = r50;
    r51 = [r1->_percentLbl setTextAlignment:2];
    r52 = [UIFont monospacedDigitSystemFontOfSize:2 weight:v3];
    r53 = [r1->_percentLbl setFont:r52];
    r54 = [UIColor colorWithWhite:r52 alpha:v3];
    r55 = [r1->_percentLbl setTextColor:r54];
    r56 = [UIColor blackColor];
    r57 = [(id)r56 CGColor];
    r58 = [r1->_percentLbl layer];
    r59 = [(id)r58 setShadowColor:r57];
    r60 = [r1->_percentLbl layer];
    r61 = [(id)r60 setShadowOpacity:r57];
    r62 = [r1->_percentLbl layer];
    r63 = [(id)r62 setShadowRadius:r57];
    r64 = [r1->_percentLbl layer];
    r65 = [(id)r64 setShadowOffset:r57];
    r66 = [r1->_percentLbl setUserInteractionEnabled:0];
    r67 = [r1->_glassBg contentView];
    r68 = [(id)r67 addSubview:r1->_percentLbl];
    r69 = [(id)r1 updateFillVisual];
    return r1;

label_0x46aaa8: ;
    return (id)DYVal();
}

// [0x46aac8..0x46ab4c]
- (void)didMoveToWindow {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = [super didMoveToWindow];
    r2 = [self window];
    if (!r2) goto label_0x46ab44;
    r3 = [self glassBg];
    r4 = [self clearGlass];
    r5 = [self bounds];
    r6 = DY_SDK_CALL(CGRectGetHeight, r5, @selector(didMoveToWindow));
    r7 = hook_or_fn_0x492394(r3, r4, 1);

label_0x46ab44: ;
    return;
}

// [0x46ab4c..0x46ac24]
- (void)updateFillVisual {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal v30;
    double d2 = 0.0, d3 = 0.0;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30);
    r3 = [self bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, v30);
    r5 = [self value];
    r6 = [self value];
    r7 = [self fillBar];
    r8 = [(id)r7 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r9 = [self value];
    r10 = [NSString stringWithFormat:@"%ld%%"];
    r11 = [self percentLbl];
    r12 = [(id)r11 setText:r10];
    return;
}

// [0x46ac24..0x46acbc]
- (void)applyTouchPoint:(CGPoint)applyTouchPoint {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d8 = 0.0;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, applyTouchPoint);
    r3 = [self value];
    if ((d8 / applyTouchPoint) <= 0.004) goto label_0x46acb4;
    r4 = [self setValue:applyTouchPoint];
    r5 = [self updateFillVisual];
    r6 = [self onValueChanged];
    if (!r6) goto label_0x46acb4;
    r7 = [self onValueChanged];
    (r7[0x10])(r7, _cmd, applyTouchPoint);
    return;
    return;

label_0x46acb4: ;
    return;
}

// [0x46acbc..0x46ace0]
- (BOOL)beginTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = [touch locationInView:self];
    r2 = [self applyTouchPoint:self];
    return 1;
}

// [0x46ace0..0x46ad04]
- (BOOL)continueTrackingWithTouch:(id)touch withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = [touch locationInView:self];
    r2 = [self applyTouchPoint:self];
    return 1;
}

// [0x46ad04..0x46ad10]
- (id)glassBg {
    return self->_glassBg;
}

// [0x46ad10..0x46ad3c]
- (void)setGlassBg:(id)glassBg {
    self->_glassBg = glassBg;
    return;
}

// [0x46ad3c..0x46ad48]
- (id)fillBar {
    return self->_fillBar;
}

// [0x46ad48..0x46ad74]
- (void)setFillBar:(id)fillBar {
    self->_fillBar = fillBar;
    return;
}

// [0x46ad74..0x46ad80]
- (id)iconIV {
    return self->_iconIV;
}

// [0x46ad80..0x46adac]
- (void)setIconIV:(id)iconIV {
    self->_iconIV = iconIV;
    return;
}

// [0x46adac..0x46adb8]
- (id)titleLbl {
    return self->_titleLbl;
}

// [0x46adb8..0x46ade4]
- (void)setTitleLbl:(id)titleLbl {
    self->_titleLbl = titleLbl;
    return;
}

// [0x46ade4..0x46adf0]
- (id)percentLbl {
    return self->_percentLbl;
}

// [0x46adf0..0x46ae1c]
- (void)setPercentLbl:(id)percentLbl {
    self->_percentLbl = percentLbl;
    return;
}

// [0x46ae1c..0x46ae28]
- (double)value {
    return self->_value;
}

// [0x46ae28..0x46ae34]
- (void)setValue:(double)value {
    self->_value = value;
    return;
}

// [0x46ae34..0x46ae40]
- (BOOL)clearGlass {
    return self->_clearGlass;
}

// [0x46ae40..0x46ae4c]
- (void)setClearGlass:(BOOL)clearGlass {
    self->_clearGlass = clearGlass;
    return;
}

// [0x46ae4c..0x46ae58]
- (BOOL)alignRight {
    return self->_alignRight;
}

// [0x46ae58..0x46ae64]
- (void)setAlignRight:(BOOL)alignRight {
    self->_alignRight = alignRight;
    return;
}

// [0x46ae64..0x46ae70]
- (id /* block */)onValueChanged {
    return self->_onValueChanged;
}

// [0x46ae70..0x46ae7c]
- (void)setOnValueChanged:(id /* block */)onValueChanged {
    self->_onValueChanged = onValueChanged;
    return;
}

// [0x46ae7c..0x46aeb4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
