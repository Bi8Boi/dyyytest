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
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

#pragma mark - @implementation DICommentSortButton

@implementation DICommentSortButton

// [0x14c1ac..0x14c238]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DICommentSortButton")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x14c22c;
    r2 = DYMsg(r1, @selector(setClipsToBounds:), 1);
    r3 = DYMsg(r1, @selector(setAdjustsImageWhenHighlighted:), 0);
    r4 = DYMsg(r1, @selector(imageView));
    r5 = DYMsg(r4, @selector(setContentMode:), 4);
    r6 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), r1, @selector(di_touchDown), 17);
    r7 = DYMsg(r1, @selector(addTarget:action:forControlEvents:), r1, @selector(di_touchUp), 480);

label_0x14c22c: ;
    return r1;
}

// [0x14c238..0x14c264]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectInset, r1, pointInside, withEvent);
    return DYCallSDK(CGRectContainsPoint, r2, pointInside, withEvent);
}

// [0x14c264..0x14c2b0]
- (void)di_touchDown {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x8, 0, v5, v6);
    return;
}

// [0x14c2b0..0x14c30c]
- (void)di_touchUp {
    DYVal r1;
    DYVal local_0x8;
    DYVal v5, v6, v7;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 6, &local_0x8, 0, v5, v6, v7, objc_getClass("UIView"));
    return;
}

// [0x14c30c..0x14c5b4]
- (void)refreshAppearanceWithDarkStyle:(BOOL)darkStyle anchorBg:(id)anchorBg cornerRadius:(double)cornerRadius {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v0, v2, v3, v30, v4, v5;
    double d9 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    r2 = DYCallSDK(CGRectGetWidth, r1, v30, darkStyle, anchorBg);
    r3 = DYMsg(self, @selector(bounds));
    r4 = DYCallSDK(CGRectGetHeight, r3, v30, darkStyle, anchorBg);
    r5 = DYMsg(self, @selector(layer));
    r6 = DYMsg(r5, @selector(setCornerRadius:), (d9 * 0.5));
    r7 = DYMsg(self, @selector(activeMode));
    if (!r7) goto label_0x14c38c;
    goto label_0x14c3a8;

label_0x14c38c: ;
    r8 = DYMsg(self, @selector(activeRegion));
    r9 = DYMsg(r8, @selector(length));

label_0x14c3a8: ;
    if (!(darkStyle & 1)) goto label_0x14c3e8;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x14c40c;

label_0x14c3e8: ;
    r11 = DYMsg(v0, @selector(whiteColor));

label_0x14c40c: ;
    r12 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r13 = DYMsg(objc_getClass("UIImageSymbolConfiguration"), @selector(configurationWithPointSize:weight:), 6, v3);
    r14 = DYMsg(objc_getClass("UIImage"), @selector(systemImageNamed:withConfiguration:), @"line.3.horizontal.decrease", r13);
    r15 = DYMsg(r14, @selector(imageWithRenderingMode:), 2);
    r16 = DYMsg(self, @selector(setImage:forState:), r15, 0);
    if (!(r9 != 0)) goto label_0x14c4bc;
    r17 = DYMsg(self, @selector(setTintColor:), r11);
    goto label_0x14c558;

label_0x14c4bc: ;
    if (!darkStyle) goto label_0x14c4f0;
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x14c514;

label_0x14c4f0: ;
    r19 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r20 = DYMsg(self, @selector(setTintColor:), r19);
    if (!darkStyle) goto label_0x14c54c;
    if (anchorBg) goto label_0x14c554;
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r19, v3);
    goto label_0x14c5a4;

label_0x14c54c: ;
    if (!anchorBg) goto label_0x14c578;

label_0x14c558: ;
    r22 = DYMsg(v0, @selector(setBackgroundColor:), v2);
    return;

label_0x14c578: ;
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r24 = DYMsg(self, @selector(setBackgroundColor:), r23);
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


@end
