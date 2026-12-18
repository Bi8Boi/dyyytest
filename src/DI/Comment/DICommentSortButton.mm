// ============================================================================
//  DICommentSortButton.mm
//  Subsystem : DI / Comment
//  Hierarchy : DICommentSortButton : UIButton
//  Layout    : Binary Class @ 0x881f38 | Instance Size: 32 bytes
//  Members   : 3 ivars, 3 properties, 12 methods, 1 helper/hook funcs
//  Class Refs: UIColor, UIImage, UIImageSymbolConfiguration, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x14c63c..0x14c658]
DYVal hook_or_fn_0x14c63c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = [arg0[0x20] setTransform:&local_0x0];
    return r1;
}

#pragma mark - @implementation DICommentSortButton

@implementation DICommentSortButton

// [0x14c1ac..0x14c238]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x14c22c;
    r2 = [(id)r1 setClipsToBounds:1];
    r3 = [(id)r1 setAdjustsImageWhenHighlighted:0];
    r4 = [(id)r1 imageView];
    r5 = [(id)r4 setContentMode:4];
    r6 = [(id)r1 addTarget:r1 action:@selector(di_touchDown) forControlEvents:17];
    r7 = [(id)r1 addTarget:r1 action:@selector(di_touchUp) forControlEvents:480];

label_0x14c22c: ;
    return r1;
}

// [0x14c238..0x14c264]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectInset, r1, pointInside, withEvent);
    return DY_SDK_CALL(CGRectContainsPoint, r2, pointInside, withEvent);
}

// [0x14c264..0x14c2b0]
- (void)di_touchDown {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = [UIView animateWithDuration:6 delay:&local_0x8 options:0 animations:v5 completion:v6];
    return;
}

// [0x14c2b0..0x14c30c]
- (void)di_touchUp {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = [UIView animateWithDuration:6 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:UIView];
    return;
}

// [0x14c30c..0x14c5b4]
- (void)refreshAppearanceWithDarkStyle:(BOOL)darkStyle anchorBg:(id)anchorBg cornerRadius:(double)cornerRadius {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v0, v2, v3, v30, v4, v5;
    double d9 = 0.0;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30, darkStyle, anchorBg);
    r3 = [self bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, v30, darkStyle, anchorBg);
    r5 = [self layer];
    r6 = [(id)r5 setCornerRadius:(d9 * 0.5)];
    r7 = [self activeMode];
    if (!r7) goto label_0x14c38c;
    goto label_0x14c3a8;

label_0x14c38c: ;
    r8 = [self activeRegion];
    r9 = [(id)r8 length];

label_0x14c3a8: ;
    if (!(darkStyle & 1)) goto label_0x14c3e8;
    r10 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x14c40c;

label_0x14c3e8: ;
    r11 = [(id)v0 whiteColor];

label_0x14c40c: ;
    r12 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r13 = [UIImageSymbolConfiguration configurationWithPointSize:6 weight:v3];
    r14 = [UIImage systemImageNamed:@"line.3.horizontal.decrease" withConfiguration:r13];
    r15 = [(id)r14 imageWithRenderingMode:2];
    r16 = [self setImage:r15 forState:0];
    if (!(r9 != 0)) goto label_0x14c4bc;
    r17 = [self setTintColor:r11];
    goto label_0x14c558;

label_0x14c4bc: ;
    if (!darkStyle) goto label_0x14c4f0;
    r18 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x14c514;

label_0x14c4f0: ;
    r19 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r20 = [self setTintColor:r19];
    if (!darkStyle) goto label_0x14c54c;
    if (anchorBg) goto label_0x14c554;
    r21 = [UIColor colorWithWhite:r19 alpha:v3];
    goto label_0x14c5a4;

label_0x14c54c: ;
    if (!anchorBg) goto label_0x14c578;

label_0x14c558: ;
    r22 = [(id)v0 setBackgroundColor:v2];
    return;

label_0x14c578: ;
    r23 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r24 = [self setBackgroundColor:r23];
    goto label_0x14c55c;

label_0x14c514: ;
label_0x14c554: ;
label_0x14c55c: ;
label_0x14c5a4: ;
    return;
}

// [0x14c5b4..0x14c5c0]
- (NSInteger)activeMode {
    return self->_activeMode;
}

// [0x14c5c0..0x14c5cc]
- (void)setActiveMode:(NSInteger)activeMode {
    self->_activeMode = activeMode;
    return;
}

// [0x14c5cc..0x14c5d8]
- (id)activeRegion {
    return self->_activeRegion;
}

// [0x14c5d8..0x14c5e4]
- (void)setActiveRegion:(id)activeRegion {
    self->_activeRegion = activeRegion;
    return;
}

// [0x14c5e4..0x14c600]
- (id)anchorReference {
    return self->_anchorReference;
}

// [0x14c600..0x14c610]
- (void)setAnchorReference:(id)anchorReference {
    self->_anchorReference = anchorReference;
    return;
}

// [0x14c610..0x14c63c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
