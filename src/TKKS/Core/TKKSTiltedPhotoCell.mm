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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x160e08;
    r2 = [(id)r1 setClipsToBounds:0];
    r3 = [(id)r1 contentView];
    r4 = [(id)r3 setClipsToBounds:0];
    r5 = [[UIView alloc] init];
    r1->_shadowHolder = r5;
    r6 = [UIColor whiteColor];
    r7 = [r1->_shadowHolder setBackgroundColor:r6];
    r8 = [r1->_shadowHolder layer];
    r9 = [(id)r8 setCornerRadius:15];
    r10 = [r1->_shadowHolder layer];
    r11 = [(id)r10 setCornerCurve:(*kCACornerCurveContinuous)];
    r12 = [UIColor colorWithRed:(*kCACornerCurveContinuous) green:v3 blue:v4 alpha:v5];
    r13 = [(id)r12 CGColor];
    r14 = [r1->_shadowHolder layer];
    r15 = [(id)r14 setShadowColor:r13];
    r16 = [r1->_shadowHolder layer];
    r17 = [(id)r16 setShadowOpacity:r13];
    r18 = [r1->_shadowHolder layer];
    r19 = [(id)r18 setShadowRadius:r13];
    r20 = [r1->_shadowHolder layer];
    r21 = [(id)r20 setShadowOffset:r13];
    r22 = [(id)r1 contentView];
    r23 = [(id)r22 addSubview:r1->_shadowHolder];
    r24 = [[UIImageView alloc] init];
    r1->_photoView = r24;
    r25 = [r1->_photoView setContentMode:2];
    r26 = [r1->_photoView setClipsToBounds:1];
    r27 = [r1->_photoView layer];
    r28 = [(id)r27 setCornerRadius:12.5];
    r29 = [r1->_photoView layer];
    r30 = [(id)r29 setCornerCurve:(*kCACornerCurveContinuous)];
    r31 = [r1->_shadowHolder addSubview:r1->_photoView];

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
    r1 = [super layoutSubviews];
    if (!self->_shadowHolder) goto label_0x160e64;
    r2 = [self->_shadowHolder transform];
    goto label_0x160e68;
    r3 = [self->_shadowHolder setTransform:&local_0x0];
    r4 = [self contentView];
    r5 = [(id)r4 bounds];
    r6 = [self contentView];
    r7 = [(id)r6 bounds];
    r8 = [self->_shadowHolder setFrame:CGRectMake(0.0, 9, d2, (d9 + -18))];
    r9 = [self->_shadowHolder bounds];
    r10 = DY_SDK_CALL(CGRectInset, r9, @selector(layoutSubviews), &local_0x0);
    r11 = [self->_photoView setFrame:CGRectMake(0.0, 9, d2, (d9 + -18))];
    r12 = [self->_shadowHolder bounds];
    r13 = [UIBezierPath bezierPathWithRoundedRect:&local_0x0 cornerRadius:v3];
    r14 = [(id)r13 CGPath];
    r15 = [self->_shadowHolder layer];
    r16 = [(id)r15 setShadowPath:r14];
    r17 = [self->_shadowHolder setTransform:&local_0x0];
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
    r1 = [self->_photoView setImage:image];
    r2 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r1, v30, image, index);
    r3 = DY_SDK_CALL(CGAffineTransformRotate, &local_0x0, v30, image, index);
    r4 = [self->_shadowHolder setTransform:&local_0x30];
    r5 = [self layer];
    r6 = [(id)r5 setZPosition:&local_0x30];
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

// [0x161070..0x161098]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
