// ============================================================================
//  DIInsHomeHeaderView.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomeHeaderView : UIView
//  Layout    : Binary Class @ 0x887f28 | Instance Size: 80 bytes
//  Members   : 9 ivars, 9 properties, 27 methods, 2 helper/hook funcs
//  Pref Keys : DYInsStyleHomeLogoChevron, DYInsStyleHomeLogoText
//  Class Refs: DIInsHomeHeaderButton, NSAttributedString, NSCharacterSet, NSData, NSDictionary, NSNumber, NSString, NSUserDefaults (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3f74dc..0x3f7558]
DYVal hook_or_fn_0x3f74dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(arg1, @selector(CGContext));
    r2 = DYMsg(arg0[0x20], @selector(CGColor));
    r3 = DYCallSDK(CGContextSetStrokeColorWithColor, r1, r2, arg2, arg3);
    r4 = DYCallSDK(CGContextSetLineWidth, r1, r2, arg2, arg3);
    r5 = DYCallSDK(CGContextSetLineCap, r1, 1, arg2, arg3);
    r6 = DYCallSDK(CGContextMoveToPoint, r1, 1, arg2, arg3);
    r7 = DYCallSDK(CGContextAddLineToPoint, r1, 1, arg2, arg3);
    r8 = DYCallSDK(CGContextMoveToPoint, r1, 1, arg2, arg3);
    r9 = DYCallSDK(CGContextAddLineToPoint, r1, 1, arg2, arg3);
    return DYCallSDK(CGContextStrokePath, r1, 1, arg2, arg3);
}

// [0x3f7558..0x3f7638] // Refs: NSData, NSNumber, UIImage
DYVal hook_or_fn_0x3f7558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithUnsignedLongLong:), arg2);
    r2 = hook_or_fn_0x3f7638(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(objectForKey:), r1);
    if (!r3) goto label_0x3f75b8;
    goto label_0x3f7624;

label_0x3f75b8: ;
    r4 = DYMsg(objc_getClass("NSData"), @selector(dataWithBytesNoCopy:length:freeWhenDone:), r3, arg1, 0);
    r5 = DYMsg(objc_getClass("UIImage"), @selector(imageWithData:scale:), r4, arg1);
    r6 = DYMsg(r5, @selector(imageWithRenderingMode:), 2);
    if (!r6) goto label_0x3f7620;
    r7 = hook_or_fn_0x3f7638(r5, 2, arg1);
    r8 = DYMsg(r7, @selector(setObject:forKey:), r6, r1);
    return r6;

label_0x3f7620: ;
label_0x3f7624: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsHomeHeaderView

@implementation DIInsHomeHeaderView

// [0x3f6980..0x3f6b14]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeHeaderView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x3f6b08;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = hook_or_fn_0x3f76a8(r2, @selector(initWithFrame:), r2);
    r5 = DYMsg(DYMsg(objc_getClass("DIInsHomeHeaderButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    ((DIInsHomeHeaderView *)(id)DYVal(r1))->_plusBtn = r5;
    r6 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_plusBtn, @selector(setAccessibilityLabel:), @"创建");
    r7 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_plusBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handlePlus), 64);
    r8 = DYMsg(r1, @selector(addSubview:), ((DIInsHomeHeaderView *)(id)DYVal(r1))->_plusBtn);
    r9 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    ((DIInsHomeHeaderView *)(id)DYVal(r1))->_logoBtn = r9;
    r10 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_logoBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleLogo), 64);
    r11 = DYMsg(r1, @selector(addSubview:), ((DIInsHomeHeaderView *)(id)DYVal(r1))->_logoBtn);
    r12 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsHomeHeaderView *)(id)DYVal(r1))->_wordmarkIV = r12;
    r13 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_wordmarkIV, @selector(setUserInteractionEnabled:), 0);
    r14 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_wordmarkIV, @selector(setContentMode:), 1);
    r15 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_logoBtn, @selector(addSubview:), ((DIInsHomeHeaderView *)(id)DYVal(r1))->_wordmarkIV);
    r16 = DYMsg(objc_getClass("UILabel"), @selector(new));
    ((DIInsHomeHeaderView *)(id)DYVal(r1))->_customLogoLbl = r16;
    r17 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_customLogoLbl, @selector(setUserInteractionEnabled:), 0);
    r18 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_customLogoLbl, @selector(setTextAlignment:), 1);
    r19 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_logoBtn, @selector(addSubview:), ((DIInsHomeHeaderView *)(id)DYVal(r1))->_customLogoLbl);
    r20 = DYMsg(objc_getClass("UIImageView"), @selector(new));
    ((DIInsHomeHeaderView *)(id)DYVal(r1))->_chevronIV = r20;
    r21 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_chevronIV, @selector(setUserInteractionEnabled:), 0);
    r22 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_chevronIV, @selector(setContentMode:), 1);
    r23 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_logoBtn, @selector(addSubview:), ((DIInsHomeHeaderView *)(id)DYVal(r1))->_chevronIV);
    r24 = DYMsg(DYMsg(objc_getClass("DIInsHomeHeaderButton"), @selector(alloc)), @selector(initWithFrame:), CGRectMake(0.0, 0.0, d2, d3));
    ((DIInsHomeHeaderView *)(id)DYVal(r1))->_heartBtn = r24;
    r25 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_heartBtn, @selector(setAccessibilityLabel:), @"互动消息");
    r26 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_heartBtn, @selector(badgeCutout));
    r27 = DYMsg(r26, @selector(setHidden:), 0);
    r28 = DYMsg(((DIInsHomeHeaderView *)(id)DYVal(r1))->_heartBtn, @selector(addTarget:action:forControlEvents:), r1, @selector(handleHeart), 64);
    r29 = DYMsg(r1, @selector(addSubview:), ((DIInsHomeHeaderView *)(id)DYVal(r1))->_heartBtn);
    r30 = DYMsg(r1, @selector(refreshAppearanceAndLogo));

label_0x3f6b08: ;
    return r1;
}

// [0x3f6b14..0x3f6b60]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeHeaderView")), @selector(hitTest:withEvent:), hitTest, withEvent);
    return ((r1 == self) ? DYVal(0 ) : DYVal(r1));
}

// [0x3f6b60..0x3f6bac]
- (void)handlePlus {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onPlusTap));
    if (!r1) goto label_0x3f6ba4;
    r2 = DYMsg(self, @selector(onPlusTap));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x3f6ba4: ;
    return;
}

// [0x3f6bac..0x3f6bf8]
- (void)handleLogo {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onLogoTap));
    if (!r1) goto label_0x3f6bf0;
    r2 = DYMsg(self, @selector(onLogoTap));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x3f6bf0: ;
    return;
}

// [0x3f6bf8..0x3f6c44]
- (void)handleHeart {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onHeartTap));
    if (!r1) goto label_0x3f6c3c;
    r2 = DYMsg(self, @selector(onHeartTap));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x3f6c3c: ;
    return;
}

// [0x3f6c44..0x3f6cec]
- (id)officialCustomLogoFontForText:(id)officialCustomLogoFontForText {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal v2, v3;
    r1 = hook_or_fn_0x3f76a8(officialCustomLogoFontForText, officialCustomLogoFontForText);
    r2 = DYMsg(officialCustomLogoFontForText, @selector(length));
    if (0 >= r2) goto label_0x3f6c9c;
    r3 = DYMsg(officialCustomLogoFontForText, @selector(characterAtIndex:), 0);
    if (r3 <= 0x7f) goto label_0x3f6c60;

label_0x3f6c80: ;
    r4 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    goto label_0x3f6cdc;

label_0x3f6c9c: ;
    r5 = DYMsg(objc_getClass("UIFont"), @selector(fontWithName:size:), @"InstagramSansHeadline-Bold", v3);
    if (r5) goto label_0x3f6cdc;
    r6 = DYMsg(objc_getClass("UIFont"), @selector(fontWithName:size:), @"CosmopolitanScript-Regular", v3);
    if (!r6) goto label_0x3f6c80;
    return r6;

label_0x3f6c60: ;
label_0x3f6cdc: ;
    return (id)DYVal();
}

// [0x3f6cec..0x3f70c0] // Keys: DYInsStyleHomeLogoChevron, DYInsStyleHomeLogoText
- (void)refreshAppearanceAndLogo {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51;
    DYVal local_0x0, local_0x28, local_0x40;
    DYVal stack_chk_guard, v3, v30, v4, v8;
    r1 = hook_or_fn_0x3f5004(self, v30);
    r2 = hook_or_fn_0x3f50fc(r1, v30);
    r3 = DYMsg(self, @selector(plusBtn));
    r4 = DYMsg(objc_getClass("UIGraphicsImageRendererFormat"), @selector(preferredFormat));
    r5 = DYMsg(r4, @selector(setOpaque:), 0);
    r6 = DYMsg(DYMsg(objc_getClass("UIGraphicsImageRenderer"), @selector(alloc)), @selector(initWithSize:format:), r4, v3);
    r7 = DYMsg(r6, @selector(imageWithActions:), &local_0x0);
    r8 = DYMsg(r7, @selector(imageWithRenderingMode:), 1);
    r9 = DYMsg(r3, @selector(applyThemeDark:icon:iconSize:), r1, r8, v4);
    r10 = DYMsg(self, @selector(heartBtn));
    r11 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_01_0x5d3f87.png */ &kAsset_0x5d3f87, 0x417, r1, r8);
    r12 = DYMsg(r10, @selector(applyThemeDark:icon:iconSize:), r1, r11, v4);
    r13 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r14 = DYMsg(r13, @selector(stringForKey:), @"DYInsStyleHomeLogoText");
    r15 = DYMsg(objc_getClass("NSString"), @selector(class));
    r16 = DYCallSDK(objc_opt_isKindOfClass, r14, r15, @"DYInsStyleHomeLogoText", r11);
    if (!(r16 & 1)) goto label_0x3f6e80;
    r17 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r18 = DYMsg(r14, @selector(stringByTrimmingCharactersInSet:), r17);
    goto label_0x3f6e84;
    r19 = DYMsg(@"", @selector(length));
    if (!r19) goto label_0x3f6ea0;
    r20 = DYMsg(@"", @selector(isEqualToString:), @"Instagram");
    if (!r20) goto label_0x3f6f24;

label_0x3f6ea0: ;
    r21 = DYMsg(self, @selector(wordmarkIV));
    r22 = DYMsg(r21, @selector(setHidden:), 0);
    r23 = DYMsg(self, @selector(customLogoLbl));
    r24 = DYMsg(r23, @selector(setHidden:), 1);
    r25 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_02_0x5d439e.png */ &kAsset_0x5d439e, 0xbf5, 1);
    r26 = DYMsg(self, @selector(wordmarkIV));
    r27 = DYMsg(r26, @selector(setImage:), r25);
    r28 = DYMsg(self, @selector(wordmarkIV));
    r29 = DYMsg(r28, @selector(setTintColor:), r2);
    goto label_0x3f6fe4;

label_0x3f6f24: ;
    r30 = DYMsg(self, @selector(wordmarkIV));
    r31 = DYMsg(r30, @selector(setHidden:), 1);
    r32 = DYMsg(self, @selector(customLogoLbl));
    r33 = DYMsg(r32, @selector(setHidden:), 0);
    r34 = DYMsg(self, @selector(officialCustomLogoFontForText:), @"");
    r35 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x40, &local_0x28, 3);
    r36 = DYMsg(DYMsg(objc_getClass("NSAttributedString"), @selector(alloc)), @selector(initWithString:attributes:), @"", r35);
    r37 = DYMsg(self, @selector(customLogoLbl));
    r38 = DYMsg(r37, @selector(setAttributedText:), r36);

label_0x3f6fe4: ;
    r39 = hook_or_fn_0x45c7b8();
    if (!r39) goto label_0x3f7088;
    r40 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r41 = DYMsg(r40, @selector(boolForKey:), @"DYInsStyleHomeLogoChevron");
    r42 = DYMsg(self, @selector(chevronIV));
    r43 = DYMsg(r42, @selector(setHidden:), r40);
    if ((r40 & 1)) goto label_0x3f70a0;
    r44 = hook_or_fn_0x41eef4(@"chevron_down", r2, r40);
    r45 = DYMsg(self, @selector(chevronIV));
    r46 = DYMsg(r45, @selector(setImage:), r44);
    r47 = DYMsg(self, @selector(chevronIV));
    r48 = DYMsg(r47, @selector(setTintColor:), r2);
    goto label_0x3f709c;

label_0x3f7088: ;
    r49 = DYMsg(self, @selector(chevronIV));
    r50 = DYMsg(r49, @selector(setHidden:), 1);
    r51 = DYMsg(self, @selector(setNeedsLayout));
    if (stack_chk_guard != v8) goto label_0x3f70bc;
    return;

label_0x3f70bc: ;

label_0x3f6e80: ;
label_0x3f6e84: ;
label_0x3f709c: ;
label_0x3f70a0: ;
    return;
}

// [0x3f70c0..0x3f72fc]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26;
    DYVal v0, v2;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsHomeHeaderView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYCallSDK(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = DYMsg(self, @selector(bounds));
    r5 = DYCallSDK(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = DYMsg(self, @selector(plusBtn));
    r7 = DYMsg(r6, @selector(setFrame:), CGRectMake(14, -50, d2, d3));
    r8 = DYMsg(self, @selector(heartBtn));
    r9 = DYMsg(r8, @selector(setFrame:), CGRectMake((d8 + -14), -44, d2, d3));
    r10 = DYMsg(self, @selector(chevronIV));
    r11 = DYMsg(r10, @selector(isHidden));
    r12 = DYMsg(self, @selector(wordmarkIV));
    r13 = DYMsg(r12, @selector(isHidden));
    if (!(r13 & 1)) goto label_0x3f725c;
    r14 = DYMsg(self, @selector(customLogoLbl));
    r15 = DYMsg(r14, @selector(sizeThatFits:), v2);
    r16 = DYMsg(self, @selector(logoBtn));
    r17 = DYMsg(r16, @selector(setFrame:), CGRectMake(11, 0.5, d2, d3));
    r18 = DYMsg(self, @selector(customLogoLbl));
    r19 = DYMsg(r18, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    if ((r11 & 1)) goto label_0x3f72f4;
    r20 = DYMsg(self, @selector(chevronIV));
    goto label_0x3f72ec;

label_0x3f725c: ;
    r21 = DYMsg(r20, @selector(logoBtn));
    r22 = DYMsg(r21, @selector(setFrame:), CGRectMake(12.67, 0.5, d2, d3));
    r23 = DYMsg(r20, @selector(wordmarkIV));
    r24 = DYMsg(r23, @selector(setFrame:), CGRectMake(0.0, 0.0, d2, d3));
    if ((r11 & 1)) goto label_0x3f72f4;
    r25 = DYMsg(r20, @selector(chevronIV));

label_0x3f72ec: ;
    r26 = DYMsg(v0, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));

label_0x3f72f4: ;
    return;
}

// [0x3f72fc..0x3f7308]
- (id)plusBtn {
    return self->_plusBtn;
}

// [0x3f7308..0x3f7334]
- (void)setPlusBtn:(id)plusBtn {
    self->_plusBtn = plusBtn;
    return;
}

// [0x3f7334..0x3f7340]
- (id)logoBtn {
    return self->_logoBtn;
}

// [0x3f7340..0x3f736c]
- (void)setLogoBtn:(id)logoBtn {
    self->_logoBtn = logoBtn;
    return;
}

// [0x3f736c..0x3f7378]
- (id)wordmarkIV {
    return self->_wordmarkIV;
}

// [0x3f7378..0x3f73a4]
- (void)setWordmarkIV:(id)wordmarkIV {
    self->_wordmarkIV = wordmarkIV;
    return;
}

// [0x3f73a4..0x3f73b0]
- (id)customLogoLbl {
    return self->_customLogoLbl;
}

// [0x3f73b0..0x3f73dc]
- (void)setCustomLogoLbl:(id)customLogoLbl {
    self->_customLogoLbl = customLogoLbl;
    return;
}

// [0x3f73dc..0x3f73e8]
- (id)chevronIV {
    return self->_chevronIV;
}

// [0x3f73e8..0x3f7414]
- (void)setChevronIV:(id)chevronIV {
    self->_chevronIV = chevronIV;
    return;
}

// [0x3f7414..0x3f7420]
- (id)heartBtn {
    return self->_heartBtn;
}

// [0x3f7420..0x3f744c]
- (void)setHeartBtn:(id)heartBtn {
    self->_heartBtn = heartBtn;
    return;
}

// [0x3f744c..0x3f7458]
- (id /* block */)onPlusTap {
    return self->_onPlusTap;
}

// [0x3f7458..0x3f7464]
- (void)setOnPlusTap:(id /* block */)onPlusTap {
    self->_onPlusTap = onPlusTap;
    return;
}

// [0x3f7464..0x3f7470]
- (id /* block */)onLogoTap {
    return self->_onLogoTap;
}

// [0x3f7470..0x3f747c]
- (void)setOnLogoTap:(id /* block */)onLogoTap {
    self->_onLogoTap = onLogoTap;
    return;
}

// [0x3f747c..0x3f7488]
- (id /* block */)onHeartTap {
    return self->_onHeartTap;
}

// [0x3f7488..0x3f7494]
- (void)setOnHeartTap:(id /* block */)onHeartTap {
    self->_onHeartTap = onHeartTap;
    return;
}


@end
