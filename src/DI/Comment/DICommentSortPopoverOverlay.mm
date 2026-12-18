// ============================================================================
//  DICommentSortPopoverOverlay.mm
//  Subsystem : DI / Comment
//  Hierarchy : DICommentSortPopoverOverlay : UIView
//  Layout    : Binary Class @ 0x882078 | Instance Size: 24 bytes
//  Members   : 2 ivars, 2 properties, 10 methods, 2 helper/hook funcs
//  Class Refs: UIColor, UIControl, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x14de84..0x14dec4]
DYVal hook_or_fn_0x14de84(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] shadowContainer];
    r4 = [(id)r3 setTransform:&local_0x0];
    return r3;
}

// [0x14dec4..0x14dec8]
DYVal hook_or_fn_0x14dec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return [arg0[0x20] removeFromSuperview];
}

#pragma mark - @implementation DICommentSortPopoverOverlay

@implementation DICommentSortPopoverOverlay

// [0x14dd10..0x14dda8]
- (void)dismissAnimated:(BOOL)dismissAnimated {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    DYVal v5, v6;
    if (*0x88b9c8 == self) goto label_0x14dd80;
    if (!(dismissAnimated & 1)) goto label_0x14dd90;
    r1 = [UIView animateWithDuration:0x10000 delay:&local_0x28 options:&local_0x0 animations:v5 completion:v6];
    return;

label_0x14dd80: ;
    *0x88b9c8 = /* weak */ 0;
    if ((dismissAnimated & 1)) goto label_0x14dd3c;

label_0x14dd90: ;
    [self removeFromSuperview];
    return;

label_0x14dd3c: ;
    return;
}

// [0x14dda8..0x14ddb0]
- (void)handleBackdropTap {
    [self dismissAnimated:1];
    return;
}

// [0x14ddb0..0x14ddec]
- (void)handleRowTap:(id)handleRowTap {
    DYVal r1, r2;
    r1 = [handleRowTap onTap];
    r2 = [self dismissAnimated:1];
    if (!r1) goto label_0x14dde0;
    (r1[0x10])(r1, _cmd, 1);
    return;

label_0x14dde0: ;
    return;
}

// [0x14ddec..0x14ddf8]
- (id)shadowContainer {
    return self->_shadowContainer;
}

// [0x14ddf8..0x14de24]
- (void)setShadowContainer:(id)shadowContainer {
    self->_shadowContainer = shadowContainer;
    return;
}

// [0x14de24..0x14de30]
- (id)cardView {
    return self->_cardView;
}

// [0x14de30..0x14de5c]
- (void)setCardView:(id)cardView {
    self->_cardView = cardView;
    return;
}

// [0x14de5c..0x14de84]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

// [0x14dec8..0x14def4]
+ (void)dismissActive {
    DYVal r1;
    if (!*0x88b9c8) goto label_0x14dee8;
    r1 = [*0x88b9c8 dismissAnimated:1];

label_0x14dee8: ;
    return;
}

// [0x14def4..0x14e8b4]
+ (void)presentFromButton:(id)presentFromButton dark:(BOOL)dark currentMode:(NSInteger)currentMode currentRegion:(id)currentRegion onSelectMode:(id /* block */)onSelectMode onPickRegion:(id /* block */)onPickRegion onResetAll:(id /* block */)onResetAll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r43, r44, r45, r46, r47, r48, r49;
    DYVal r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65;
    DYVal r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81;
    DYVal r82, r83, r84;
    DYVal local_0x138, local_0x228, local_0x268, local_0xa0, local_0xd0;
    double ftmp42 = 0.0;
    DYVal v0, v2, v29, v3, v4, v5, v6, v7;
    double d14 = 0.0;
    r1 = [self dismissActive];
    r2 = presentFromButton.window;
    if (!r2) goto label_0x14e850;
    r3 = [(id)r2 bounds];
    r4 = [[DICommentSortPopoverOverlay alloc] initWithFrame:CGRectMake(presentFromButton, dark, currentMode, currentRegion)];
    r5 = [(id)r4 setAutoresizingMask:18];
    r6 = [UIColor clearColor];
    r7 = [(id)r4 setBackgroundColor:r6];
    r8 = [(id)r4 setAlpha:0.0];
    *0x88b9c8 = /* weak */ r4;
    r9 = [(id)r4 bounds];
    r10 = [[UIControl alloc] initWithFrame:CGRectMake(0.0, dark, currentMode, currentRegion)];
    r11 = [(id)r10 setAutoresizingMask:18];
    r12 = [(id)r10 addTarget:r4 action:@selector(handleBackdropTap) forControlEvents:64];
    r13 = [(id)r4 addSubview:r10];
    r14 = hook_or_fn_0x14d7d8(r13, r4, r10, @selector(handleBackdropTap));
    if (!(((r14 != 2) ? dark : (0 + 1)) & 1)) goto label_0x14e0bc;
    r15 = [UIColor colorWithWhite:r10 alpha:@selector(handleBackdropTap)];
    r16 = [UIColor colorWithWhite:r10 alpha:@selector(handleBackdropTap)];
    r17 = [UIColor colorWithWhite:r10 alpha:@selector(handleBackdropTap)];
    r18 = [UIColor colorWithWhite:r10 alpha:@selector(handleBackdropTap)];
    r19 = [UIColor colorWithWhite:r10 alpha:@selector(handleBackdropTap)];
    goto label_0x14e17c;

label_0x14e0bc: ;
    r20 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r21 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r22 = [UIColor colorWithWhite:v2 alpha:v3];
    r23 = [UIColor colorWithWhite:v2 alpha:v3];
    r24 = [UIColor colorWithWhite:v2 alpha:v3];

label_0x14e17c: ;
    r25 = [(id)v0 colorWithWhite:v2 alpha:v3];
    r26 = [UIView new];
    *(v29 - 0xc0) = /* weak */ r4;
    (&local_0x268[0x10])(&local_0x268, @"点赞最多", @"hand.thumbsup", (currentMode == 1));
    return;
    (&local_0x268[0x10])(&local_0x268, @"回复最多", @"bubble.left.and.bubble.right", (currentMode == 2));
    return;
    (&local_0x268[0x10])(&local_0x268, @"时间最近", @"clock", (currentMode == 3));
    return;
    (&local_0x268[0x10])(&local_0x268, @"图片实况", @"photo.on.rectangle", (currentMode == 4));
    return;
    r27 = (&local_0x228[0x10])(&local_0x228, @"图片实况", @"photo.on.rectangle", (currentMode == 4));
    r28 = currentRegion.length;
    r29 = (&local_0x268[0x10])(&local_0x268, @"按地区筛选", @"mappin.and.ellipse", (r28 != 0));
    r30 = (&local_0x228[0x10])(&local_0x228, @"按地区筛选", @"mappin.and.ellipse", (r28 != 0));
    if (!currentMode) goto label_0x14e44c;
    goto label_0x14e458;
    r31 = currentRegion.length;
    r32 = (&local_0x268[0x10])(&local_0x268, @"恢复默认", @"arrow.uturn.backward", (r31 == 0));
    *(&local_0x268[0x10] + 0x18) = (&local_0x268[0x10][0x18] + 6);
    r33 = presentFromButton.superview;
    r34 = presentFromButton.frame;
    r35 = [(id)r33 convertRect:r2 toView:(r31 == 0)];
    r36 = [(id)r2 bounds];
    r37 = DY_SDK_CALL(CGRectGetWidth, r36, @"恢复默认", r2, (r31 == 0));
    r38 = [(id)r2 bounds];
    r39 = DY_SDK_CALL(CGRectGetHeight, r38, @"恢复默认", r2, (r31 == 0));
    r40 = DY_SDK_CALL(CGRectGetMaxX, r39, @"恢复默认", r2, (r31 == 0));
    r41 = DY_SDK_CALL(CGRectGetMaxY, r40, @"恢复默认", r2, (r31 == 0));
    ftmp42 = ((&local_0x268[0x10][0x18] + 6) + (((&local_0x268[0x10][0x18] + -192) + 24) + 8));
    if (ftmp42 <= (d14 + -24)) goto label_0x14e57c;
    r43 = [(id)r2 safeAreaInsets];
    r44 = DY_SDK_CALL(CGRectGetMinY, r43, @"恢复默认", r2, (r31 == 0));
    r45 = [[UIView alloc] initWithFrame:CGRectMake(((ftmp42 - (&local_0x268[0x10][0x18] + 6)) + -8), ((((&local_0x268[0x10][0x18] + -192) + 24) + 8) + 8), 192, -12)];
    r46 = [UIColor blackColor];
    r47 = [(id)r46 CGColor];
    r48 = [(id)r45 layer];
    r49 = [(id)r48 setShadowColor:r47];
    r50 = [(id)r45 layer];
    r51 = [(id)r50 setShadowOpacity:r47];
    r52 = [(id)r45 layer];
    r53 = [(id)r52 setShadowRadius:r47];
    r54 = [(id)r45 layer];
    r55 = [(id)r54 setShadowOffset:r47];
    r56 = [(id)r4 addSubview:r45];
    r57 = [(id)r4 setShadowContainer:r45];
    r58 = hook_or_fn_0x14d800(r14, dark, r45, (r31 == 0));
    r59 = [(id)r45 bounds];
    r60 = [(id)r58 setFrame:CGRectMake(0.0, 8, 192, -12)];
    r61 = [(id)r58 setClipsToBounds:1];
    r62 = [(id)r58 layer];
    r63 = [(id)r62 setCornerRadius:16];
    r64 = [(id)r58 layer];
    r65 = [(id)r64 setCornerCurve:(*kCACornerCurveContinuous)];
    r66 = [(id)r58 layer];
    r67 = [(id)r66 setBorderWidth:0.5];
    r68 = [UIColor colorWithWhite:(*kCACornerCurveContinuous) alpha:(r31 == 0)];
    r69 = [(id)r68 CGColor];
    r70 = [(id)r58 layer];
    r71 = [(id)r70 setBorderColor:r69];
    r72 = [(id)r58 bounds];
    r73 = [(id)r26 setFrame:CGRectMake(0.0, 0.16, 192, -12)];
    r74 = [(id)r58 contentView];
    r75 = [(id)r74 addSubview:r26];
    r76 = [(id)r45 addSubview:r58];
    r77 = [(id)r4 setCardView:r58];
    r78 = [(id)r2 addSubview:r4];
    r79 = DY_SDK_CALL(CGAffineTransformMakeScale, r78, dark, r4, (r31 == 0));
    r80 = [(id)r45 setTransform:&local_0xd0];
    r81 = [UIView animateWithDuration:0x20000 delay:&local_0xa0 usingSpringWithDamping:0 initialSpringVelocity:&local_0x138 options:v6 animations:v7 completion:0x5c0000];
    r82 = __Block_object_dispose((v29 - 0xb8), 8, 0x20000, &local_0xa0);
    return;
    goto label_0x14e89c;
    goto label_0x14e89c;
    goto label_0x14e89c;
    goto label_0x14e89c;
    goto label_0x14e89c;
    goto label_0x14e89c;
    goto label_0x14e89c;
    goto label_0x14e89c;
    goto label_0x14e89c;
    goto label_0x14e89c;

label_0x14e89c: ;
    r83 = __Block_object_dispose((v29 - 0xb8), 8);
    r84 = __Unwind_Resume(v0, 8);

label_0x14e44c: ;
label_0x14e458: ;
label_0x14e57c: ;
label_0x14e850: ;
    return;
}

@end
