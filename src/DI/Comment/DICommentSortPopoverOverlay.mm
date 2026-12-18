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
    r1 = DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
    r2 = DYCallSDK(CGAffineTransformMakeScale, r1, arg1, arg2, arg3);
    r3 = DYMsg(arg0[0x20], @selector(shadowContainer));
    r4 = DYMsg(r3, @selector(setTransform:), &local_0x0);
    return r3;
}

// [0x14dec4..0x14dec8]
DYVal hook_or_fn_0x14dec4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

#pragma mark - @implementation DICommentSortPopoverOverlay

@implementation DICommentSortPopoverOverlay

// [0x14dd10..0x14dda8]
- (void)dismissAnimated:(BOOL)dismissAnimated {
    DYVal r1;
    DYVal local_0x0, local_0x28;
    DYVal v5, v6;
    if ((*DYVal(0x88b9c8)) == self) goto label_0x14dd80;
    if (!(dismissAnimated & 1)) goto label_0x14dd90;
    r1 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 0x10000, &local_0x28, &local_0x0, v5, v6);
    return;

label_0x14dd80: ;
    (*DYVal(0x88b9c8)) = /* weak */ 0;
    if ((dismissAnimated & 1)) goto label_0x14dd3c;

label_0x14dd90: ;
    DYMsg(self, @selector(removeFromSuperview));
    return;

label_0x14dd3c: ;
    return;
}

// [0x14dda8..0x14ddb0]
- (void)handleBackdropTap {
    DYMsg(self, @selector(dismissAnimated:), 1);
    return;
}

// [0x14ddb0..0x14ddec]
- (void)handleRowTap:(id)handleRowTap {
    DYVal r1, r2;
    r1 = DYMsg(handleRowTap, @selector(onTap));
    r2 = DYMsg(self, @selector(dismissAnimated:), 1);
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


// [0x14dec8..0x14def4]
+ (void)dismissActive {
    DYVal r1;
    if (!(*DYVal(0x88b9c8))) goto label_0x14dee8;
    r1 = DYMsg((*DYVal(0x88b9c8)), @selector(dismissAnimated:), 1);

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
    r1 = DYMsg(self, @selector(dismissActive));
    r2 = DYMsg(presentFromButton, @selector(window));
    if (!r2) goto label_0x14e850;
    r3 = DYMsg(r2, @selector(bounds));
    r4 = DYMsg(DYMsg(objc_getClass("DICommentSortPopoverOverlay"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(presentFromButton, dark, currentMode, currentRegion));
    r5 = DYMsg(r4, @selector(setAutoresizingMask:), 18);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r7 = DYMsg(r4, @selector(setBackgroundColor:), r6);
    r8 = DYMsg(r4, @selector(setAlpha:), 0.0);
    (*DYVal(0x88b9c8)) = /* weak */ r4;
    r9 = DYMsg(r4, @selector(bounds));
    r10 = DYMsg(DYMsg(objc_getClass("UIControl"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, dark, currentMode, currentRegion));
    r11 = DYMsg(r10, @selector(setAutoresizingMask:), 18);
    r12 = DYMsg(r10, @selector(addTarget:action:forControlEvents:), r4, @selector(handleBackdropTap), 64);
    r13 = DYMsg(r4, @selector(addSubview:), r10);
    r14 = hook_or_fn_0x14d7d8(r13, r4, r10, @selector(handleBackdropTap));
    if (!(((r14 != 2) ? dark : (0 + 1)) & 1)) goto label_0x14e0bc;
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r10, @selector(handleBackdropTap));
    r16 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r10, @selector(handleBackdropTap));
    r17 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r10, @selector(handleBackdropTap));
    r18 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r10, @selector(handleBackdropTap));
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r10, @selector(handleBackdropTap));
    goto label_0x14e17c;

label_0x14e0bc: ;
    r20 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r21 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r22 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r23 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r24 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);

label_0x14e17c: ;
    r25 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r26 = DYMsg(objc_getClass("UIView"), @selector(new));
    *(v29 - 0xc0) = /* weak */ r4;
    (DYVal(&local_0x268[0x10]))(&local_0x268, @"点赞最多", @"hand.thumbsup", (currentMode == 1));
    return;
    (DYVal(&local_0x268[0x10]))(&local_0x268, @"回复最多", @"bubble.left.and.bubble.right", (currentMode == 2));
    return;
    (DYVal(&local_0x268[0x10]))(&local_0x268, @"时间最近", @"clock", (currentMode == 3));
    return;
    (DYVal(&local_0x268[0x10]))(&local_0x268, @"图片实况", @"photo.on.rectangle", (currentMode == 4));
    return;
    r27 = (DYVal(&local_0x228[0x10]))(&local_0x228, @"图片实况", @"photo.on.rectangle", (currentMode == 4));
    r28 = DYMsg(currentRegion, @selector(length));
    r29 = (DYVal(&local_0x268[0x10]))(&local_0x268, @"按地区筛选", @"mappin.and.ellipse", (r28 != 0));
    r30 = (DYVal(&local_0x228[0x10]))(&local_0x228, @"按地区筛选", @"mappin.and.ellipse", (r28 != 0));
    if (!currentMode) goto label_0x14e44c;
    goto label_0x14e458;
    r31 = DYMsg(currentRegion, @selector(length));
    r32 = (DYVal(&local_0x268[0x10]))(&local_0x268, @"恢复默认", @"arrow.uturn.backward", (r31 == 0));
    *(&local_0x268[0x10] + 0x18) = (&local_0x268[0x10][0x18] + 6);
    r33 = DYMsg(presentFromButton, @selector(superview));
    r34 = DYMsg(presentFromButton, @selector(frame));
    r35 = DYMsg(r33, @selector(convertRect:toView:), r2, (r31 == 0));
    r36 = DYMsg(r2, @selector(bounds));
    r37 = DYCallSDK(CGRectGetWidth, r36, @"恢复默认", r2, (r31 == 0));
    r38 = DYMsg(r2, @selector(bounds));
    r39 = DYCallSDK(CGRectGetHeight, r38, @"恢复默认", r2, (r31 == 0));
    r40 = DYCallSDK(CGRectGetMaxX, r39, @"恢复默认", r2, (r31 == 0));
    r41 = DYCallSDK(CGRectGetMaxY, r40, @"恢复默认", r2, (r31 == 0));
    ftmp42 = ((&local_0x268[0x10][0x18] + 6) + (((&local_0x268[0x10][0x18] + -192) + 24) + 8));
    if (ftmp42 <= (d14 + -24)) goto label_0x14e57c;
    r43 = DYMsg(r2, @selector(safeAreaInsets));
    r44 = DYCallSDK(CGRectGetMinY, r43, @"恢复默认", r2, (r31 == 0));
    r45 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(((ftmp42 - (&local_0x268[0x10][0x18] + 6)) + -8), ((((&local_0x268[0x10][0x18] + -192) + 24) + 8) + 8), 192, -12));
    r46 = DYMsg(objc_getClass("UIColor"), @selector(blackColor));
    r47 = DYMsg(r46, @selector(CGColor));
    r48 = DYMsg(r45, @selector(layer));
    r49 = DYMsg(r48, @selector(setShadowColor:), r47);
    r50 = DYMsg(r45, @selector(layer));
    r51 = DYMsg(r50, @selector(setShadowOpacity:), r47);
    r52 = DYMsg(r45, @selector(layer));
    r53 = DYMsg(r52, @selector(setShadowRadius:), r47);
    r54 = DYMsg(r45, @selector(layer));
    r55 = DYMsg(r54, @selector(setShadowOffset:), r47);
    r56 = DYMsg(r4, @selector(addSubview:), r45);
    r57 = DYMsg(r4, @selector(setShadowContainer:), r45);
    r58 = hook_or_fn_0x14d800(r14, dark, r45, (r31 == 0));
    r59 = DYMsg(r45, @selector(bounds));
    r60 = DYMsg(r58, @selector(setFrame:), CGRectMake(0.0, 8, 192, -12));
    r61 = DYMsg(r58, @selector(setClipsToBounds:), 1);
    r62 = DYMsg(r58, @selector(layer));
    r63 = DYMsg(r62, @selector(setCornerRadius:), 16);
    r64 = DYMsg(r58, @selector(layer));
    r65 = DYMsg(r64, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r66 = DYMsg(r58, @selector(layer));
    r67 = DYMsg(r66, @selector(setBorderWidth:), 0.5);
    r68 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), DYVal(kCACornerCurveContinuous), (r31 == 0));
    r69 = DYMsg(r68, @selector(CGColor));
    r70 = DYMsg(r58, @selector(layer));
    r71 = DYMsg(r70, @selector(setBorderColor:), r69);
    r72 = DYMsg(r58, @selector(bounds));
    r73 = DYMsg(r26, @selector(setFrame:), CGRectMake(0.0, 0.16, 192, -12));
    r74 = DYMsg(r58, @selector(contentView));
    r75 = DYMsg(r74, @selector(addSubview:), r26);
    r76 = DYMsg(r45, @selector(addSubview:), r58);
    r77 = DYMsg(r4, @selector(setCardView:), r58);
    r78 = DYMsg(r2, @selector(addSubview:), r4);
    r79 = DYCallSDK(CGAffineTransformMakeScale, r78, dark, r4, (r31 == 0));
    r80 = DYMsg(r45, @selector(setTransform:), &local_0xd0);
    r81 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 0x20000, &local_0xa0, 0, &local_0x138, v6, v7, 0x5c0000);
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
