// ============================================================================
//  TKKSHomeNativePresentation.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSHomeNativePresentation : NSObject
//  Layout    : Binary Class @ 0x880c78 | Instance Size: 136 bytes
//  Members   : 8 ivars, 8 properties, 23 methods, 1 helper/hook funcs
//  Class Refs: CALayer, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x080748..0x080780]
DYVal hook_or_fn_0x080748(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    if (!arg0[0x28]) goto label_0x08076c;
    r1 = DYMsg(arg0[0x28], @selector(nativeTransform));
    goto label_0x080770;

label_0x080770: ;
    r2 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r2;

label_0x08076c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSHomeNativePresentation

@implementation TKKSHomeNativePresentation

// [0x07ff98..0x0800e8]
- (void)hideContents {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    r1 = DYMsg(self, @selector(view));
    if (!r1) goto label_0x0800dc;
    r2 = DYMsg(self, @selector(cover));
    if (r2) goto label_0x080014;
    r3 = DYMsg(r1, @selector(isUserInteractionEnabled));
    r4 = DYMsg(self, @selector(setNativeInteraction:), r3);
    r5 = DYMsg(r1, @selector(accessibilityElementsHidden));
    r6 = DYMsg(self, @selector(setNativeAccessibilityHidden:), r5);
    r7 = DYMsg(objc_getClass("CALayer"), @selector(layer));
    r8 = DYMsg(self, @selector(setCover:), r7);

label_0x080014: ;
    r9 = DYMsg(r1, @selector(layer));
    r10 = DYMsg(r9, @selector(mask));
    r11 = DYMsg(self, @selector(cover));
    if (r10 == r11) goto label_0x0800b4;
    r12 = DYMsg(r1, @selector(layer));
    r13 = DYMsg(r12, @selector(mask));
    r14 = DYMsg(self, @selector(setNativeMask:), r13);
    r15 = DYMsg(self, @selector(cover));
    r16 = DYMsg(r1, @selector(layer));
    r17 = DYMsg(r16, @selector(setMask:), r15);
    r18 = DYMsg(r1, @selector(isUserInteractionEnabled));
    if (!r18) goto label_0x0800c8;
    r19 = DYMsg(self, @selector(setNativeInteraction:), 1);
    r20 = DYMsg(r1, @selector(setUserInteractionEnabled:), 0);
    r21 = DYMsg(r1, @selector(accessibilityElementsHidden));
    if ((r21 & 1)) goto label_0x0800dc;
    r22 = DYMsg(self, @selector(setNativeAccessibilityHidden:), 0);
    r23 = DYMsg(r1, @selector(setAccessibilityElementsHidden:), 1);

label_0x0800dc: ;
    return;

label_0x0800b4: ;
label_0x0800c8: ;
    return;
}

// [0x0800e8..0x0801f8]
- (void)moveBy:(CGPoint)moveBy {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x28, local_0x80;
    DYVal v29;
    r1 = DYMsg(self, @selector(view));
    if (!r1) goto label_0x0801e4;
    if (moveBy <= 0.5) goto label_0x0801e4;
    r2 = DYMsg(r1, @selector(transform));
    r3 = DYMsg(self, @selector(moved));
    if (!r3) goto label_0x080170;
    r4 = DYMsg(self, @selector(appliedTransform));
    r5 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x80, (v29 - 0x80), moveBy);
    if ((r5 & 1)) goto label_0x080178;
    r6 = DYMsg(self, @selector(setNativeTransform:), (v29 - 0x80));

label_0x080178: ;
    r7 = DYMsg(self, @selector(setMoved:), 1);
    r8 = DYMsg(self, @selector(setAppliedTransform:), (v29 - 0x80));
    r9 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x28);
    return;

label_0x080170: ;
label_0x0801e4: ;
    return;
}

// [0x0801f8..0x0802cc]
- (void)setVerticalOffset:(double)verticalOffset {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x30, local_0x60;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(view));
    if (d8 != 0.0) goto label_0x080238;
    r2 = DYMsg(self, @selector(restorePosition));
    goto label_0x0802b8;

label_0x080238: ;
    r3 = DYMsg(r1, @selector(transform));
    r4 = DYMsg(self, @selector(moved));
    if (!r4) goto label_0x080260;
    r5 = DYMsg(self, @selector(appliedTransform));
    r6 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x30, &local_0x60);
    if ((r6 & 1)) goto label_0x080278;

label_0x080260: ;
    r7 = DYMsg(self, @selector(setNativeTransform:), &local_0x60);

label_0x080278: ;
    r8 = DYMsg(self, @selector(nativeTransform));
    r9 = DYMsg(self, @selector(setMoved:), 1);
    r10 = DYMsg(self, @selector(setAppliedTransform:), &local_0x30);
    r11 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x30, &local_0x0, &local_0x30);
    if ((r11 & 1)) goto label_0x0802b8;
    r12 = DYMsg(r1, @selector(setTransform:), &local_0x30);
    return;

label_0x0802b8: ;
    return;
}

// [0x0802cc..0x0804a8]
- (void)setRightTransformWithBaseLiftY:(double)baseLiftY userX:(double)userX userY:(double)userY userScale:(double)userScale {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x60, local_0x8, local_0x90;
    double d11 = 0.0;
    r1 = DYMsg(self, @selector(view));
    if (!r1) goto label_0x080484;
    if (0.6 > 0.01) goto label_0x08036c;
    goto label_0x080398;
    if ((d11 + -1) <= 0.003) goto label_0x080398;
    goto label_0x0803e0;
    r2 = DYMsg(r1, @selector(setClipsToBounds:), 0);
    r3 = DYMsg(r1, @selector(bounds));
    r4 = DYCallSDK(CGRectGetWidth, r3, 0, userX);
    r5 = DYMsg(r1, @selector(bounds));
    r6 = DYCallSDK(CGRectGetHeight, r5, 0, userX);
    r7 = DYCallSDK(CGAffineTransformMakeScale, r6, 0, userX);
    r8 = DYCallSDK(CGAffineTransformMakeTranslation, r7, 0, userX);
    r9 = DYCallSDK(CGAffineTransformConcat, &local_0x90, &local_0x60, 0, userX);

label_0x0803e0: ;
    r10 = DYMsg(self, @selector(setNativeTransform:), &local_0x90);
    r11 = DYMsg(self, @selector(setAppliedTransform:), &local_0x90);
    r12 = DYMsg(self, @selector(setMoved:), 1);
    r13 = DYMsg(r1, @selector(transform));
    r14 = DYCallSDK(CGAffineTransformEqualToTransform, &local_0x90, &local_0x60, 1);
    if ((r14 & 1)) goto label_0x080484;
    r15 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x8);
    return;

label_0x08036c: ;
label_0x080398: ;
label_0x080484: ;
    return;
}

// [0x0804a8..0x08055c]
- (void)restorePosition {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x0, local_0x30;
    DYVal v29;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(self, @selector(moved));
    if (!r2) goto label_0x080540;
    if (!r1) goto label_0x0804e8;
    r3 = DYMsg(r1, @selector(transform));
    goto label_0x0804f4;

label_0x0804e8: ;

label_0x0804f4: ;
    r4 = DYMsg(self, @selector(appliedTransform));
    r5 = DYCallSDK(CGAffineTransformEqualToTransform, (v29 - 0x50), &local_0x30);
    if (!r5) goto label_0x080540;
    r6 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    r7 = DYMsg(self, @selector(setMoved:), 0);
    return;

label_0x080540: ;
    return;
}

// [0x08055c..0x080660]
- (void)restore {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(self, @selector(cover));
    if (!r2) goto label_0x08064c;
    r3 = DYMsg(r1, @selector(layer));
    r4 = DYMsg(r3, @selector(mask));
    r5 = DYMsg(self, @selector(cover));
    if (r4 != r5) goto label_0x080608;
    r6 = DYMsg(self, @selector(nativeMask));
    r7 = DYMsg(r1, @selector(layer));
    r8 = DYMsg(r7, @selector(setMask:), r6);
    r9 = DYMsg(r1, @selector(isUserInteractionEnabled));
    if ((r9 & 1)) goto label_0x080620;
    r10 = DYMsg(self, @selector(nativeInteraction));
    r11 = DYMsg(r1, @selector(setUserInteractionEnabled:), r10);

label_0x080620: ;
    r12 = DYMsg(r1, @selector(accessibilityElementsHidden));
    if (!r12) goto label_0x08063c;
    r13 = DYMsg(self, @selector(nativeAccessibilityHidden));
    r14 = DYMsg(r1, @selector(setAccessibilityElementsHidden:), r13);
    r15 = DYMsg(self, @selector(setCover:), 0);
    r16 = DYMsg(self, @selector(setNativeMask:), 0);

label_0x08064c: ;
    r17 = DYMsg(self, @selector(restorePosition));
    return;

label_0x080608: ;
label_0x08063c: ;
    return;
}

// [0x080660..0x080674]
- (id)view {
    return self->_view;
}

// [0x080674..0x080678]
- (void)setView:(id)view {
    self->_view = view;
    return;
}

// [0x080678..0x08067c]
- (id)cover {
    return self->_cover;
}

// [0x08067c..0x080698]
- (void)setCover:(id)cover {
    self->_cover = cover;
    return;
}

// [0x080698..0x08069c]
- (id)nativeMask {
    return self->_nativeMask;
}

// [0x08069c..0x0806b8]
- (void)setNativeMask:(id)nativeMask {
    self->_nativeMask = nativeMask;
    return;
}

// [0x0806b8..0x0806bc]
- (BOOL)nativeInteraction {
    return self->_nativeInteraction;
}

// [0x0806bc..0x0806c0]
- (void)setNativeInteraction:(BOOL)nativeInteraction {
    self->_nativeInteraction = nativeInteraction;
    return;
}

// [0x0806c0..0x0806c4]
- (BOOL)nativeAccessibilityHidden {
    return self->_nativeAccessibilityHidden;
}

// [0x0806c4..0x0806c8]
- (void)setNativeAccessibilityHidden:(BOOL)nativeAccessibilityHidden {
    self->_nativeAccessibilityHidden = nativeAccessibilityHidden;
    return;
}

// [0x0806c8..0x0806cc]
- (BOOL)moved {
    return self->_moved;
}

// [0x0806cc..0x0806d0]
- (void)setMoved:(BOOL)moved {
    self->_moved = moved;
    return;
}

// [0x0806d0..0x0806e4]
- (CGAffineTransform)nativeTransform {
    return self->_nativeTransform;
}

// [0x0806e4..0x0806fc]
- (void)setNativeTransform:(CGAffineTransform)nativeTransform {
    self->_nativeTransform = nativeTransform;
    return;
}

// [0x0806fc..0x080710]
- (CGAffineTransform)appliedTransform {
    return self->_appliedTransform;
}

// [0x080710..0x080728]
- (void)setAppliedTransform:(CGAffineTransform)appliedTransform {
    self->_appliedTransform = appliedTransform;
    return;
}


@end
