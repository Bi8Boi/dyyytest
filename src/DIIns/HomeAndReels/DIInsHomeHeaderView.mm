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
    r1 = [(id)arg1 CGContext];
    r2 = [arg0[0x20] CGColor];
    r3 = DY_SDK_CALL(CGContextSetStrokeColorWithColor, r1, r2, arg2, arg3);
    r4 = DY_SDK_CALL(CGContextSetLineWidth, r1, r2, arg2, arg3);
    r5 = DY_SDK_CALL(CGContextSetLineCap, r1, 1, arg2, arg3);
    r6 = DY_SDK_CALL(CGContextMoveToPoint, r1, 1, arg2, arg3);
    r7 = DY_SDK_CALL(CGContextAddLineToPoint, r1, 1, arg2, arg3);
    r8 = DY_SDK_CALL(CGContextMoveToPoint, r1, 1, arg2, arg3);
    r9 = DY_SDK_CALL(CGContextAddLineToPoint, r1, 1, arg2, arg3);
    return DY_SDK_CALL(CGContextStrokePath, r1, 1, arg2, arg3);
}

// [0x3f7558..0x3f7638] // Refs: NSData, NSNumber, UIImage
DYVal hook_or_fn_0x3f7558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = [NSNumber numberWithUnsignedLongLong:arg2];
    r2 = hook_or_fn_0x3f7638(r1, arg1, arg2, arg3);
    r3 = [(id)r2 objectForKey:r1];
    if (!r3) goto label_0x3f75b8;
    goto label_0x3f7624;

label_0x3f75b8: ;
    r4 = [NSData dataWithBytesNoCopy:r3 length:arg1 freeWhenDone:0];
    r5 = [UIImage imageWithData:r4 scale:arg1];
    r6 = [(id)r5 imageWithRenderingMode:2];
    if (!r6) goto label_0x3f7620;
    r7 = hook_or_fn_0x3f7638(r5, 2, arg1);
    r8 = [(id)r7 setObject:r6 forKey:r1];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x3f6b08;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = hook_or_fn_0x3f76a8(r2, @selector(initWithFrame:), r2);
    r5 = [[DIInsHomeHeaderButton alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r1->_plusBtn = r5;
    r6 = [r1->_plusBtn setAccessibilityLabel:@"创建"];
    r7 = [r1->_plusBtn addTarget:r1 action:@selector(handlePlus) forControlEvents:64];
    r8 = [(id)r1 addSubview:r1->_plusBtn];
    r9 = [UIButton buttonWithType:0];
    r1->_logoBtn = r9;
    r10 = [r1->_logoBtn addTarget:r1 action:@selector(handleLogo) forControlEvents:64];
    r11 = [(id)r1 addSubview:r1->_logoBtn];
    r12 = [UIImageView new];
    r1->_wordmarkIV = r12;
    r13 = [r1->_wordmarkIV setUserInteractionEnabled:0];
    r14 = [r1->_wordmarkIV setContentMode:1];
    r15 = [r1->_logoBtn addSubview:r1->_wordmarkIV];
    r16 = [UILabel new];
    r1->_customLogoLbl = r16;
    r17 = [r1->_customLogoLbl setUserInteractionEnabled:0];
    r18 = [r1->_customLogoLbl setTextAlignment:1];
    r19 = [r1->_logoBtn addSubview:r1->_customLogoLbl];
    r20 = [UIImageView new];
    r1->_chevronIV = r20;
    r21 = [r1->_chevronIV setUserInteractionEnabled:0];
    r22 = [r1->_chevronIV setContentMode:1];
    r23 = [r1->_logoBtn addSubview:r1->_chevronIV];
    r24 = [[DIInsHomeHeaderButton alloc] initWithFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r1->_heartBtn = r24;
    r25 = [r1->_heartBtn setAccessibilityLabel:@"互动消息"];
    r26 = [r1->_heartBtn badgeCutout];
    r27 = [(id)r26 setHidden:0];
    r28 = [r1->_heartBtn addTarget:r1 action:@selector(handleHeart) forControlEvents:64];
    r29 = [(id)r1 addSubview:r1->_heartBtn];
    r30 = [(id)r1 refreshAppearanceAndLogo];

label_0x3f6b08: ;
    return r1;
}

// [0x3f6b14..0x3f6b60]
- (id)hitTest:(CGPoint)hitTest withEvent:(id)withEvent {
    DYVal r1;
    r1 = [super hitTest:hitTest withEvent:withEvent];
    return ((r1 == self) ? 0 : r1);
}

// [0x3f6b60..0x3f6bac]
- (void)handlePlus {
    DYVal r1, r2;
    r1 = [self onPlusTap];
    if (!r1) goto label_0x3f6ba4;
    r2 = [self onPlusTap];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x3f6ba4: ;
    return;
}

// [0x3f6bac..0x3f6bf8]
- (void)handleLogo {
    DYVal r1, r2;
    r1 = [self onLogoTap];
    if (!r1) goto label_0x3f6bf0;
    r2 = [self onLogoTap];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x3f6bf0: ;
    return;
}

// [0x3f6bf8..0x3f6c44]
- (void)handleHeart {
    DYVal r1, r2;
    r1 = [self onHeartTap];
    if (!r1) goto label_0x3f6c3c;
    r2 = [self onHeartTap];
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
    r2 = officialCustomLogoFontForText.length;
    if (0 >= r2) goto label_0x3f6c9c;
    r3 = [officialCustomLogoFontForText characterAtIndex:0];
    if (r3 ls 0x7f) goto label_0x3f6c60;

label_0x3f6c80: ;
    r4 = [UIFont systemFontOfSize:v2 weight:v3];
    goto label_0x3f6cdc;

label_0x3f6c9c: ;
    r5 = [UIFont fontWithName:@"InstagramSansHeadline-Bold" size:v3];
    if (r5) goto label_0x3f6cdc;
    r6 = [UIFont fontWithName:@"CosmopolitanScript-Regular" size:v3];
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
    r3 = [self plusBtn];
    r4 = [UIGraphicsImageRendererFormat preferredFormat];
    r5 = [(id)r4 setOpaque:0];
    r6 = [[UIGraphicsImageRenderer alloc] initWithSize:r4 format:v3];
    r7 = [(id)r6 imageWithActions:&local_0x0];
    r8 = [(id)r7 imageWithRenderingMode:1];
    r9 = [(id)r3 applyThemeDark:r1 icon:r8 iconSize:v4];
    r10 = [self heartBtn];
    r11 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_01_0x5d3f87.png */ &kAsset_0x5d3f87, 0x417, r1, r8);
    r12 = [(id)r10 applyThemeDark:r1 icon:r11 iconSize:v4];
    r13 = NSUserDefaults.standardUserDefaults;
    r14 = [(id)r13 stringForKey:@"DYInsStyleHomeLogoText"];
    r15 = [NSString class];
    r16 = DY_SDK_CALL(objc_opt_isKindOfClass, r14, r15, @"DYInsStyleHomeLogoText", r11);
    if (!(r16 & 1)) goto label_0x3f6e80;
    r17 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r18 = [(id)r14 stringByTrimmingCharactersInSet:r17];
    goto label_0x3f6e84;
    r19 = [@"" length];
    if (!r19) goto label_0x3f6ea0;
    r20 = [@"" isEqualToString:@"Instagram"];
    if (!r20) goto label_0x3f6f24;

label_0x3f6ea0: ;
    r21 = [self wordmarkIV];
    r22 = [(id)r21 setHidden:0];
    r23 = [self customLogoLbl];
    r24 = [(id)r23 setHidden:1];
    r25 = hook_or_fn_0x3f7558(/* Embedded Asset: Resources/asset_png_02_0x5d439e.png */ &kAsset_0x5d439e, 0xbf5, 1);
    r26 = [self wordmarkIV];
    r27 = [(id)r26 setImage:r25];
    r28 = [self wordmarkIV];
    r29 = [(id)r28 setTintColor:r2];
    goto label_0x3f6fe4;

label_0x3f6f24: ;
    r30 = [self wordmarkIV];
    r31 = [(id)r30 setHidden:1];
    r32 = [self customLogoLbl];
    r33 = [(id)r32 setHidden:0];
    r34 = [self officialCustomLogoFontForText:@""];
    r35 = [NSDictionary dictionaryWithObjects:&local_0x40 forKeys:&local_0x28 count:3];
    r36 = [[NSAttributedString alloc] initWithString:@"" attributes:r35];
    r37 = [self customLogoLbl];
    r38 = [(id)r37 setAttributedText:r36];

label_0x3f6fe4: ;
    r39 = hook_or_fn_0x45c7b8();
    if (!r39) goto label_0x3f7088;
    r40 = NSUserDefaults.standardUserDefaults;
    r41 = [(id)r40 boolForKey:@"DYInsStyleHomeLogoChevron"];
    r42 = [self chevronIV];
    r43 = [(id)r42 setHidden:r40];
    if ((r40 & 1)) goto label_0x3f70a0;
    r44 = hook_or_fn_0x41eef4(@"chevron_down", r2, r40);
    r45 = [self chevronIV];
    r46 = [(id)r45 setImage:r44];
    r47 = [self chevronIV];
    r48 = [(id)r47 setTintColor:r2];
    goto label_0x3f709c;

label_0x3f7088: ;
    r49 = [self chevronIV];
    r50 = [(id)r49 setHidden:1];
    r51 = [self setNeedsLayout];
    if ((*stack_chk_guard) != v8) goto label_0x3f70bc;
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = DY_SDK_CALL(CGRectGetWidth, r2, @selector(layoutSubviews));
    r4 = [self bounds];
    r5 = DY_SDK_CALL(CGRectGetHeight, r4, @selector(layoutSubviews));
    r6 = [self plusBtn];
    r7 = [(id)r6 setFrame:CGRectMake(14, -50, d2, d3)];
    r8 = [self heartBtn];
    r9 = [(id)r8 setFrame:CGRectMake((d8 + -14), -44, d2, d3)];
    r10 = [self chevronIV];
    r11 = [(id)r10 isHidden];
    r12 = [self wordmarkIV];
    r13 = [(id)r12 isHidden];
    if (!(r13 & 1)) goto label_0x3f725c;
    r14 = [self customLogoLbl];
    r15 = [(id)r14 sizeThatFits:v2];
    r16 = [self logoBtn];
    r17 = [(id)r16 setFrame:CGRectMake(11, 0.5, d2, d3)];
    r18 = [self customLogoLbl];
    r19 = [(id)r18 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    if ((r11 & 1)) goto label_0x3f72f4;
    r20 = [self chevronIV];
    goto label_0x3f72ec;

label_0x3f725c: ;
    r21 = [(id)r20 logoBtn];
    r22 = [(id)r21 setFrame:CGRectMake(12.67, 0.5, d2, d3)];
    r23 = [(id)r20 wordmarkIV];
    r24 = [(id)r23 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    if ((r11 & 1)) goto label_0x3f72f4;
    r25 = [(id)r20 chevronIV];

label_0x3f72ec: ;
    r26 = [(id)v0 setFrame:CGRectMake(d0, d1, d2, d3)];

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

// [0x3f7494..0x3f74dc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
