// ============================================================================
//  TKKSTiltedPhotoCell.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSTiltedPhotoCell : UICollectionViewCell
//  Layout    : Binary Class @ 0x882410 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 8 methods, 0 helper/hook funcs
//  Class Refs: UIBezierPath, UIColor, UIImageView, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSTiltedPhotoCell

@implementation TKKSTiltedPhotoCell

// [0x160c38..0x160e14]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31;
    DYVal v3, v4, v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSTiltedPhotoCell")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x160e08;
    r2 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r3 = DYMsg(r1, @selector(contentView));
    r4 = DYMsg(r3, @selector(setClipsToBounds:), 0);
    r5 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    ((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_shadowHolder = r5;
    r6 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r7 = DYMsg(((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_shadowHolder, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_shadowHolder, @selector(layer));
    r9 = DYMsg(r8, @selector(setCornerRadius:), 15);
    r10 = DYMsg(((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_shadowHolder, @selector(layer));
    r11 = DYMsg(r10, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r12 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), DYVal(kCACornerCurveContinuous), v3, v4, v5);
    r13 = DYMsg(r12, @selector(CGColor));
    r14 = DYMsg(((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_shadowHolder, @selector(layer));
    r15 = DYMsg(r14, @selector(setShadowColor:), r13);
    r16 = DYMsg(((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_shadowHolder, @selector(layer));
    r17 = DYMsg(r16, @selector(setShadowOpacity:), r13);
    r18 = DYMsg(((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_shadowHolder, @selector(layer));
    r19 = DYMsg(r18, @selector(setShadowRadius:), r13);
    r20 = DYMsg(((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_shadowHolder, @selector(layer));
    r21 = DYMsg(r20, @selector(setShadowOffset:), r13);
    r22 = DYMsg(r1, @selector(contentView));
    r23 = DYMsg(r22, @selector(addSubview:), ((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_shadowHolder);
    r24 = DYMsg(DYMsg(objc_getClass("UIImageView"), @selector(alloc)), @selector(init));
    ((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_photoView = r24;
    r25 = DYMsg(((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_photoView, @selector(setContentMode:), 2);
    r26 = DYMsg(((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_photoView, @selector(setClipsToBounds:), 1);
    r27 = DYMsg(((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_photoView, @selector(layer));
    r28 = DYMsg(r27, @selector(setCornerRadius:), 12.5);
    r29 = DYMsg(((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_photoView, @selector(layer));
    r30 = DYMsg(r29, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r31 = DYMsg(((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_shadowHolder, @selector(addSubview:), ((TKKSTiltedPhotoCell *)(id)DYVal(r1))->_photoView);

label_0x160e08: ;
    return r1;
}

// [0x160e14..0x160f24]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0;
    DYVal v3;
    double d2 = 0.0, d9 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSTiltedPhotoCell")), @selector(layoutSubviews));
    if (!self->_shadowHolder) goto label_0x160e64;
    r2 = DYMsg(self->_shadowHolder, @selector(transform));
    goto label_0x160e68;
    r3 = DYMsg(self->_shadowHolder, @selector(setTransform:), &local_0x0);
    r4 = DYMsg(self, @selector(contentView));
    r5 = DYMsg(r4, @selector(bounds));
    r6 = DYMsg(self, @selector(contentView));
    r7 = DYMsg(r6, @selector(bounds));
    r8 = DYMsg(self->_shadowHolder, @selector(setFrame:), CGRectMake(0.0, 9, d2, (d9 + -18)));
    r9 = DYMsg(self->_shadowHolder, @selector(bounds));
    r10 = DYCallSDK(CGRectInset, r9, @selector(layoutSubviews), &local_0x0);
    r11 = DYMsg(self->_photoView, @selector(setFrame:), CGRectMake(0.0, 9, d2, (d9 + -18)));
    r12 = DYMsg(self->_shadowHolder, @selector(bounds));
    r13 = DYMsg(objc_getClass("UIBezierPath"), @selector(bezierPathWithRoundedRect:cornerRadius:), &local_0x0, v3);
    r14 = DYMsg(r13, @selector(CGPath));
    r15 = DYMsg(self->_shadowHolder, @selector(layer));
    r16 = DYMsg(r15, @selector(setShadowPath:), r14);
    r17 = DYMsg(self->_shadowHolder, @selector(setTransform:), &local_0x0);
    return;

label_0x160e64: ;
label_0x160e68: ;
    return;
}

// [0x160f24..0x161000]
- (void)configureWithImage:(id)image index:(NSInteger)index {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x0, local_0x30;
    DYVal v30;
    r1 = DYMsg(self->_photoView, @selector(setImage:), image);
    r2 = DYCallSDK(CGAffineTransformMakeTranslation, r1, v30, image, index);
    r3 = DYCallSDK(CGAffineTransformRotate, &local_0x0, v30, image, index);
    r4 = DYMsg(self->_shadowHolder, @selector(setTransform:), &local_0x30);
    r5 = DYMsg(self, @selector(layer));
    r6 = DYMsg(r5, @selector(setZPosition:), &local_0x30);
    return;
}

// [0x161000..0x16100c]
- (id)shadowHolder {
    return self->_shadowHolder;
}

// [0x16100c..0x161038]
- (void)setShadowHolder:(id)shadowHolder {
    self->_shadowHolder = shadowHolder;
    return;
}

// [0x161038..0x161044]
- (id)photoView {
    return self->_photoView;
}

// [0x161044..0x161070]
- (void)setPhotoView:(id)photoView {
    self->_photoView = photoView;
    return;
}


@end
