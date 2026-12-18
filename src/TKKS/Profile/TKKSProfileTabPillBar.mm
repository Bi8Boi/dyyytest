// ============================================================================
//  TKKSProfileTabPillBar.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSProfileTabPillBar : UIView
//  Layout    : Binary Class @ 0x8825c8 | Instance Size: 80 bytes
//  Members   : 10 ivars, 10 properties, 29 methods, 4 helper/hook funcs
//  Class Refs: NSArray, NSCharacterSet, NSDictionary, NSLayoutConstraint, NSMutableArray, NSString, TKKSConfig, TKKSGlassCardView (+5 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x16f160..0x16f1e0] // Refs: TKKSConfig
DYVal hook_or_fn_0x16f160(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(*(arg0 + 0x28), @selector(avatarImageView));
    r2 = DYMsg(r1, @selector(image));
    if (!r2) goto label_0x16f1d4;
    if (r2 == arg0[0x20]) goto label_0x16f1d4;
    r3 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r4 = DYMsg(r3, @selector(saveNamedImage:forKey:), r2, @"profile_self_avatar");

label_0x16f1d4: ;
    return r2;
}

// [0x16f1e0..0x16f280] // Refs: NSDictionary
DYVal hook_or_fn_0x16f1e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal local_0x20, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(arg1, @selector(rangeValue));
    r2 = DYMsg(arg0[0x20], @selector(length));
    if ((r1 + arg1) > r2) goto label_0x16f268;
    r3 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x8, 3);
    r4 = DYMsg((r1 + arg1), @selector(addAttributes:range:), r3, r1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x16f27c;
    return arg2;

label_0x16f27c: ;

label_0x16f268: ;
    return (DYVal)DYVal();
}

// [0x16f280..0x16f2d0]
DYVal hook_or_fn_0x16f280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(*(arg0 + 0x20), @selector(delegate));
    r2 = DYMsg(r1, @selector(profileHeaderDidTapMentionURL:releasedAt:), arg1, arg3);
    return *(arg0 + 0x20);
}

// [0x17089c..0x170960]
DYVal hook_or_fn_0x17089c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal v0;
    if (arg0[0x38] != 1) goto label_0x1708c8;
    goto label_0x170928;

label_0x1708c8: ;
    if (((arg0[0x28] >> 63) & 1)) goto label_0x170928;
    r1 = DYMsg(arg0[0x20]->_pillCards, @selector(count));
    if (arg0[0x28] >= r1) goto label_0x170928;
    if (arg0[0x28] == arg0[0x20]) goto label_0x170900;
    r2 = DYMsg(arg0[0x20], @selector(stylePillAtIndex:active:), arg0[0x28], 0);

label_0x170900: ;
    if (((arg0[0x30] >> 63) & 1)) goto label_0x170958;
    r3 = DYMsg(arg0[0x20]->_pillCards, @selector(count));
    if (arg0[0x30] >= r3) goto label_0x170958;
    return DYMsg(arg0[0x20], @selector(stylePillAtIndex:active:), arg0[0x30], 1);

label_0x170928: ;
    r4 = DYMsg(arg0[0x20]->_pillCards, @selector(count));
    if (0 >= r4) goto label_0x170958;
    r5 = DYMsg(arg0[0x20], @selector(stylePillAtIndex:active:), 0, (0 == arg0[0x30]));
    goto label_0x17092c;

label_0x170958: ;
    return v0;

label_0x17092c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSProfileTabPillBar

@implementation TKKSProfileTabPillBar

// [0x16f2d0..0x16f3a8]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileTabPillBar")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x16f39c;
    r2 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r3 = DYMsg(r1, @selector(setBackgroundColor:), r2);
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSProfileTabPillBar *)(id)DYVal(r1))->_pillCards = r4;
    r5 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    ((TKKSProfileTabPillBar *)(id)DYVal(r1))->_pillButtons = r5;
    ((TKKSProfileTabPillBar *)(id)DYVal(r1))->_styledSelectedIndex = -1;
    r6 = DYMsg(DYMsg(objc_getClass("UIScrollView"), @selector(alloc)), @selector(init));
    ((TKKSProfileTabPillBar *)(id)DYVal(r1))->_scrollView = r6;
    r7 = DYMsg(((TKKSProfileTabPillBar *)(id)DYVal(r1))->_scrollView, @selector(setShowsHorizontalScrollIndicator:), 0);
    r8 = DYMsg(((TKKSProfileTabPillBar *)(id)DYVal(r1))->_scrollView, @selector(setShowsVerticalScrollIndicator:), 0);
    r9 = DYMsg(((TKKSProfileTabPillBar *)(id)DYVal(r1))->_scrollView, @selector(setAlwaysBounceHorizontal:), 1);
    r10 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r11 = DYMsg(((TKKSProfileTabPillBar *)(id)DYVal(r1))->_scrollView, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(r1, @selector(addSubview:), ((TKKSProfileTabPillBar *)(id)DYVal(r1))->_scrollView);

label_0x16f39c: ;
    return r1;
}

// [0x16f3a8..0x16f8f0]
- (void)updateWithTitles:(id)titles selectedIndex:(NSInteger)selectedIndex {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61;
    DYVal local_0x90, local_0xd0, local_0xf0;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(titles, @selector(count));
    if (!r1) goto label_0x16f8d4;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(configurableProfileTabTitles));
    r3 = DYMsg(titles, @selector(count));
    r4 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithCapacity:), r3);
    r5 = DYMsg(titles, @selector(count));
    if (0 >= r5) goto label_0x16f4f8;
    r6 = DYMsg(titles, @selector(objectAtIndexedSubscript:), 0);
    r7 = DYMsg(objc_getClass("NSString"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, r6, r7, 0, selectedIndex);
    if (!(r8 & 1)) goto label_0x16f480;
    r9 = DYMsg(objc_getClass("NSCharacterSet"), @selector(whitespaceAndNewlineCharacterSet));
    r10 = DYMsg(r6, @selector(stringByTrimmingCharactersInSet:), r9);
    r11 = DYMsg(r10, @selector(length));
    if (r11) goto label_0x16f4e4;
    r12 = DYMsg(r2, @selector(count));
    if (0 >= r12) goto label_0x16f4b0;
    r13 = DYMsg(r2, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x16f4d0;

label_0x16f4b0: ;
    r14 = DYMsg(r13, @selector(lastObject));
    r15 = DYMsg(r4, @selector(addObject:), ((r14 == 0) ? DYVal(@"作品" ) : DYVal(r14)));
    goto label_0x16f424;
    r16 = DYMsg(self->_titles, @selector(isEqualToArray:), r4);
    if (!(r16 & 1)) goto label_0x16f54c;
    r17 = DYMsg(self->_pillCards, @selector(count));
    r18 = DYMsg(r4, @selector(count));
    if (r17 != r18) goto label_0x16f54c;
    r19 = DYMsg(self, @selector(setSelectedIndex:animated:), selectedIndex, 0);
    goto label_0x16f8c4;
    r20 = DYMsg(r4, @selector(copy));
    self->_titles = r20;
    r21 = DYMsg(r4, @selector(count));
    self->_selectedIndex = ((selectedIndex < (r21 - 1)) ? selectedIndex : (r21 - 1));
    r22 = DYMsg(self->_pillCards, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xf0, 16);
    if (!r22) goto label_0x16f5e4;

label_0x16f5b0: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x16f5c0;
    r23 = DYCallSDK(objc_enumerationMutation, self->_pillCards);

label_0x16f5c0: ;
    r24 = DYMsg(v8[0], @selector(removeFromSuperview));
    if ((0 + 1) < r22) goto label_0x16f5b4;
    r25 = DYMsg(self->_pillCards, @selector(countByEnumeratingWithState:objects:count:), &local_0x90, &local_0xf0, 16);
    if (r25) goto label_0x16f5b0;
    r26 = DYMsg(self->_pillCards, @selector(removeAllObjects));
    r27 = DYMsg(self->_pillButtons, @selector(removeAllObjects));
    r28 = DYMsg(r4, @selector(count));
    if (0 >= r28) goto label_0x16f8a4;
    r29 = DYMsg(DYMsg(objc_getClass("TKKSGlassCardView"), @selector(alloc)), @selector(initWithCornerRadius:tintAlpha:), &local_0x90, &local_0xf0);
    r30 = DYMsg(r29, @selector(setInteractiveGlass:), 1);
    r31 = DYMsg(self->_scrollView, @selector(addSubview:), r29);
    r32 = DYMsg(self->_pillCards, @selector(addObject:), r29);
    r33 = DYMsg(objc_getClass("UIButton"), @selector(buttonWithType:), 0);
    r34 = DYMsg(r33, @selector(setTranslatesAutoresizingMaskIntoConstraints:), 0);
    r35 = DYMsg(r33, @selector(setTag:), 0);
    r36 = DYMsg(r4, @selector(objectAtIndexedSubscript:), 0);
    r37 = DYMsg(r33, @selector(setTitle:forState:), r36, 0);
    r38 = DYMsg(r33, @selector(addTarget:action:forControlEvents:), self, @selector(onTapPill:), 64);
    r39 = DYMsg(r29, @selector(contentView));
    r40 = DYMsg(r39, @selector(addSubview:), r33);
    r41 = DYMsg(r33, @selector(topAnchor));
    r42 = DYMsg(r29, @selector(contentView));
    r43 = DYMsg(r42, @selector(topAnchor));
    r44 = DYMsg(r41, @selector(constraintEqualToAnchor:), r43);
    r45 = DYMsg(r33, @selector(bottomAnchor));
    r46 = DYMsg(r29, @selector(contentView));
    r47 = DYMsg(r46, @selector(bottomAnchor));
    r48 = DYMsg(r45, @selector(constraintEqualToAnchor:), r47);
    r49 = DYMsg(r33, @selector(leadingAnchor));
    r50 = DYMsg(r29, @selector(contentView));
    r51 = DYMsg(r50, @selector(leadingAnchor));
    r52 = DYMsg(r49, @selector(constraintEqualToAnchor:), r51);
    r53 = DYMsg(r33, @selector(trailingAnchor));
    r54 = DYMsg(r29, @selector(contentView));
    r55 = DYMsg(r54, @selector(trailingAnchor));
    r56 = DYMsg(r53, @selector(constraintEqualToAnchor:), r55);
    r57 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0xd0, 4);
    r58 = DYMsg(objc_getClass("NSLayoutConstraint"), @selector(activateConstraints:), r57);
    r59 = DYMsg(self->_pillButtons, @selector(addObject:), r33);
    goto label_0x16f624;

label_0x16f8a4: ;
    self->_styledSelectedIndex = -1;
    r60 = DYMsg(self, @selector(applySelectionStylingForceAll:animated:), 1, 0);
    r61 = DYMsg(self, @selector(setNeedsLayout));

label_0x16f8c4: ;
    goto label_0x16f8d8;

label_0x16f8d4: ;
    if (stack_chk_guard != v8) goto label_0x16f8ec;
    return;

label_0x16f8ec: ;

label_0x16f424: ;
label_0x16f480: ;
label_0x16f4d0: ;
label_0x16f4e4: ;
label_0x16f4f8: ;
label_0x16f54c: ;
label_0x16f5b4: ;
label_0x16f5e4: ;
label_0x16f624: ;
label_0x16f8d8: ;
    return;
}

// [0x16f8f0..0x16f9e4]
- (void)setSelectedIndex:(NSInteger)selectedIndex animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal v8;
    r1 = DYMsg(self->_pillCards, @selector(count));
    if (!r1) goto label_0x16f9d0;
    r2 = DYMsg(self->_pillCards, @selector(count));
    if (selectedIndex != self->_selectedIndex) goto label_0x16f95c;
    if (self->_styledSelectedIndex == selectedIndex) goto label_0x16f9dc;

label_0x16f95c: ;
    self[v8] = selectedIndex;
    r3 = DYMsg(self, @selector(applySelectionStylingForceAll:animated:), 0, animated);
    r4 = DYMsg(self->_pillCards, @selector(count));
    if (selectedIndex >= r4) goto label_0x16f9dc;
    r5 = DYMsg(self->_pillCards, @selector(objectAtIndexedSubscript:), selectedIndex);
    r6 = DYMsg(r5, @selector(frame));
    r7 = DYCallSDK(CGRectInset, r6, selectedIndex, animated);
    r8 = DYCallSDK(CGRectIsEmpty, r5, selectedIndex, animated);
    if ((r8 & 1)) goto label_0x16f9dc;
    DYMsg(self->_scrollView, @selector(scrollRectToVisible:animated:), animated, animated);
    return;

label_0x16f9d0: ;
    self->_selectedIndex = r5;

label_0x16f9dc: ;
    return;
}

// [0x16f9e4..0x170290]
- (void)stylePillAtIndex:(NSUInteger)stylePillAtIndex active:(BOOL)active {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99;
    DYVal v0, v2, v3, v30, v4, v5;
    r1 = DYMsg(self->_pillCards, @selector(count));
    if (stylePillAtIndex >= r1) goto label_0x16fae8;
    r2 = DYMsg(self->_pillCards, @selector(objectAtIndexedSubscript:), stylePillAtIndex);
    r3 = DYMsg(self->_pillButtons, @selector(objectAtIndexedSubscript:), stylePillAtIndex);
    r4 = hook_or_fn_0x13ebe0(((self->_usesVisitorPalette != 0) ? DYVal(6 ) : DYVal(4)), v30, stylePillAtIndex, active);
    r5 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r6 = DYMsg(r5, @selector(textColorForZone:), ((self->_usesVisitorPalette != 0) ? DYVal(6 ) : DYVal(4)));
    if (!r6) goto label_0x16fafc;
    r7 = hook_or_fn_0x13f7c0(r6, 0, ((self->_usesVisitorPalette != 0) ? DYVal(6 ) : DYVal(4)), active);
    goto label_0x16fb00;

label_0x16fae8: ;
    return;

label_0x16fafc: ;

label_0x16fb00: ;
    if (self->_lightBackdrop != 1) goto label_0x16fc40;
    r8 = DYMsg(r2, @selector(setReadabilityFillColor:), 0);
    r9 = DYMsg(r2, @selector(setReadabilityBorderColor:), 0);
    if (!active) goto label_0x16fd94;
    if (!0) goto label_0x16ff68;
    r10 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), 0, v3, v4, v5);
    r11 = DYMsg(r2, @selector(setGlassTintColor:), r10);
    r12 = DYMsg(r2, @selector(setTintAlpha:), r10);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r10, v3, v4, v5);
    r14 = DYMsg(r2, @selector(setReadabilityFillColor:), r13);
    r15 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r13, v3);
    r16 = DYMsg(r2, @selector(setReadabilityBorderColor:), r15);
    r17 = DYMsg(r2, @selector(layer));
    r18 = DYMsg(r17, @selector(setShadowOpacity:), r15);
    r19 = DYMsg(r6, @selector(colorWithAlphaComponent:), r15);
    r20 = DYMsg(r3, @selector(setTitleColor:forState:), r19, 0);
    r21 = DYMsg(r3, @selector(titleLabel));
    r22 = DYMsg(r21, @selector(setFont:), r4);
    r23 = DYMsg(r3, @selector(titleLabel));
    r24 = hook_or_fn_0x16f074(r23, r4, 0);
    goto label_0x170140;

label_0x16fc40: ;
    r25 = DYMsg(r2, @selector(layer));
    r26 = DYMsg(r25, @selector(setShadowOpacity:), v2);
    if (!active) goto label_0x16fe90;
    r27 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    r28 = DYMsg(r2, @selector(setGlassTintColor:), r27);
    r29 = DYMsg(r2, @selector(setTintAlpha:), r27);
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r27, v3);
    r31 = DYMsg(r2, @selector(setReadabilityFillColor:), r30);
    r32 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r30, v3);
    r33 = DYMsg(r2, @selector(setReadabilityBorderColor:), r32);
    r34 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r35 = hook_or_fn_0x13eb58(r34, ((self->_usesVisitorPalette != 0) ? DYVal(6 ) : DYVal(4)), r32);
    r36 = DYMsg(r3, @selector(setTitleColor:forState:), r35, 0);
    r37 = DYMsg(r3, @selector(titleLabel));
    r38 = DYMsg(r37, @selector(setFont:), r4);
    r39 = DYMsg(r3, @selector(titleLabel));
    r40 = hook_or_fn_0x16f074(r39, ((self->_usesVisitorPalette != 0) ? DYVal(6 ) : DYVal(4)), r4, 0);
    goto label_0x16ff60;

label_0x16fd94: ;
    r41 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r42 = DYMsg(r2, @selector(setGlassTintColor:), r41);
    r43 = DYMsg(r2, @selector(setTintAlpha:), r41);
    r44 = DYMsg(r2, @selector(layer));
    r45 = DYMsg(r44, @selector(setShadowOpacity:), r41);
    r46 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), r41, v3, v4, v5);
    r47 = hook_or_fn_0x13eb58(r46, ((self->_usesVisitorPalette != 0) ? DYVal(6 ) : DYVal(4)), r41);
    r48 = DYMsg(r3, @selector(setTitleColor:forState:), r47, 0);
    r49 = DYMsg(r3, @selector(titleLabel));
    r50 = DYMsg(r49, @selector(setFont:), r4);
    r51 = DYMsg(r3, @selector(titleLabel));
    r52 = DYMsg(r51, @selector(layer));
    r53 = DYMsg(r52, @selector(setShadowOpacity:), r4);
    goto label_0x170138;
    r54 = DYMsg(r2, @selector(setGlassTintColor:), 0);
    r55 = DYMsg(r2, @selector(setTintAlpha:), 0);
    r56 = DYMsg(r2, @selector(setReadabilityFillColor:), 0);
    r57 = DYMsg(r2, @selector(setReadabilityBorderColor:), 0);
    r58 = DYMsg(((self->_backdropLuminance >= 0.35) ? DYVal(8 ) : DYVal(0))[0xbb0], @selector(colorWithWhite:alpha:), 0, 0);
    r59 = hook_or_fn_0x13eb58(r58, ((self->_usesVisitorPalette != 0) ? DYVal(6 ) : DYVal(4)), 0, 0);
    r60 = DYMsg(r3, @selector(setTitleColor:forState:), r59, 0);
    r61 = DYMsg(r3, @selector(titleLabel));
    r62 = DYMsg(r61, @selector(setFont:), r4);
    r63 = DYMsg(r3, @selector(titleLabel));
    r64 = hook_or_fn_0x16f074(r63, ((self->_usesVisitorPalette != 0) ? DYVal(6 ) : DYVal(4)), r4, 0);

label_0x16ff60: ;
    goto label_0x170140;

label_0x16ff68: ;
    r65 = DYMsg(v0, @selector(colorWithWhite:alpha:), v2, v3);
    r66 = DYMsg(r2, @selector(setGlassTintColor:), r65);
    r67 = DYMsg(r2, @selector(setTintAlpha:), r65);
    r68 = DYMsg(((self->_backdropLuminance >= 0.35) ? DYVal(8 ) : DYVal(0))[0xbb0], @selector(colorWithWhite:alpha:), r65, v3);
    r69 = DYMsg(r2, @selector(setReadabilityFillColor:), r68);
    r70 = DYMsg(((self->_backdropLuminance >= 0.35) ? DYVal(8 ) : DYVal(0))[0xbb0], @selector(colorWithWhite:alpha:), r68, v3);
    r71 = DYMsg(r2, @selector(setReadabilityBorderColor:), r70);
    r72 = DYMsg(((self->_backdropLuminance >= 0.35) ? DYVal(8 ) : DYVal(0))[0xbb0], @selector(colorWithRed:green:blue:alpha:), r70, v3, v4, v5);
    r73 = DYMsg(r72, @selector(CGColor));
    r74 = DYMsg(r2, @selector(layer));
    r75 = DYMsg(r74, @selector(setShadowColor:), r73);
    r76 = DYMsg(r2, @selector(layer));
    r77 = DYMsg(r76, @selector(setShadowOpacity:), r73);
    r78 = DYMsg(r2, @selector(layer));
    r79 = DYMsg(r78, @selector(setShadowRadius:), r73);
    r80 = DYMsg(r2, @selector(layer));
    r81 = DYMsg(r80, @selector(setShadowOffset:), r73);
    r82 = DYMsg(((self->_backdropLuminance >= 0.35) ? DYVal(8 ) : DYVal(0))[0xbb0], @selector(colorWithRed:green:blue:alpha:), r73, v3, v4, v5);
    r83 = hook_or_fn_0x13eb58(r82, ((self->_usesVisitorPalette != 0) ? DYVal(6 ) : DYVal(4)), r73);
    r84 = DYMsg(r3, @selector(setTitleColor:forState:), r83, 0);
    r85 = DYMsg(r3, @selector(titleLabel));
    r86 = DYMsg(r85, @selector(setFont:), r4);
    r87 = DYMsg(r3, @selector(titleLabel));
    r88 = DYMsg(r87, @selector(layer));
    r89 = DYMsg(r88, @selector(setShadowOpacity:), r4);

label_0x170138: ;
    if (self->_usesVisitorPalette != 1) goto label_0x170268;
    if (self->_lightBackdrop != 1) goto label_0x170184;
    if (!active) goto label_0x1701c4;
    r90 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), v2, v3);
    goto label_0x1701ec;

label_0x170184: ;
    if (!active) goto label_0x1701f8;
    r91 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    goto label_0x170228;

label_0x1701c4: ;
    r92 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r93 = DYMsg(r2, @selector(setReadabilityFillColor:), r92);
    goto label_0x170264;

label_0x1701f8: ;
    r94 = DYMsg(v0, @selector(colorWithRed:green:blue:alpha:), v2, v3, v4, v5);
    r95 = DYMsg(r2, @selector(setReadabilityFillColor:), r94);
    r96 = DYMsg(objc_getClass("UIColor"), @selector(whiteColor));
    r97 = hook_or_fn_0x13eb58(r96, ((self->_usesVisitorPalette != 0) ? DYVal(6 ) : DYVal(4)), r94);
    r98 = DYMsg(r3, @selector(setTitleColor:forState:), r97, 0);
    r99 = DYMsg(r2, @selector(refreshGlassAppearance));
    return;

label_0x16fe90: ;
label_0x170140: ;
label_0x1701ec: ;
label_0x170228: ;
label_0x170264: ;
label_0x170268: ;
    return;
}

// [0x170290..0x1702e4]
- (void)setBackdropLuminance:(double)backdropLuminance {
    DYVal v0;
    self->_backdropLuminance = backdropLuminance;
    if (((backdropLuminance < 0.35) & 1)) goto label_0x1702d0;
    if (!(self->_lightBackdrop & 1)) goto label_0x1702d4;

label_0x1702d0: ;
    return;

label_0x1702d4: ;
    DYMsg(v0, @selector(applySelectionStylingForceAll:animated:), 1, 0);
    return;
}

// [0x1702e4..0x170330]
- (void)setLightBackdrop:(BOOL)lightBackdrop {
    DYVal v0;
    self->_lightBackdrop = lightBackdrop;
    if (self->_lightBackdrop != lightBackdrop) goto label_0x170320;
    if (self->_styledSelectedIndex != self->_selectedIndex) goto label_0x170320;
    return;

label_0x170320: ;
    DYMsg(v0, @selector(applySelectionStylingForceAll:animated:), 1, 0);
    return;
}

// [0x170330..0x170474]
- (void)applySelectionStylingForceAll:(BOOL)applySelectionStylingForceAll animated:(BOOL)animated {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x30, local_0x8, local_0x90;
    DYVal v30, v5, v6, v7;
    self->_styledSelectedIndex = self->_selectedIndex;
    if ((applySelectionStylingForceAll & 1)) goto label_0x170464;
    if (!animated) goto label_0x170464;
    if (self->_styledSelectedIndex == self->_selectedIndex) goto label_0x170464;
    if (((self->_selectedIndex >> 63) & 1)) goto label_0x170464;
    r1 = DYMsg(self->_pillCards, @selector(count));
    if (self->_selectedIndex >= r1) goto label_0x170464;
    r2 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), applySelectionStylingForceAll, &local_0x90, 0, v5, v6);
    r3 = DYMsg(self->_pillCards, @selector(objectAtIndexedSubscript:), self->_selectedIndex);
    r4 = DYCallSDK(CGAffineTransformMakeScale, r3, v30, self->_selectedIndex, &local_0x90);
    r5 = DYMsg(r3, @selector(setTransform:), &local_0x30);
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:), 2, &local_0x8, 0, v5, v6, v7, 0x5c0000);
    goto label_0x170468;
    (DYVal(&local_0x90[0x10]))(&local_0x90, v30, 2, &local_0x8);
    return;
    return;

label_0x170464: ;
label_0x170468: ;
    return;
}

// [0x170474..0x1704fc]
- (void)refreshAppearance {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self->_pillCards, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r1) goto label_0x1704d8;

label_0x1704ac: ;
    if ((*DYVal(v8)) == (*0)) goto label_0x1704bc;
    r2 = DYCallSDK(objc_enumerationMutation, self->_pillCards);
    r3 = DYMsg((*DYVal(v8))[0], @selector(refreshGlassAppearance));
    if ((0 + 1) < r1) goto label_0x1704b0;
    r4 = DYMsg(self->_pillCards, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r4) goto label_0x1704ac;
    r5 = DYMsg(self, @selector(applySelectionStylingForceAll:animated:), 1, 0);
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x1704f8;
    return;

label_0x1704f8: ;

label_0x1704b0: ;
label_0x1704bc: ;
label_0x1704d8: ;
    return;
}

// [0x1704fc..0x1706cc]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x18, local_0x20;
    DYVal stack_chk_guard, v2, v3;
    double d0 = 0.0, d1 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSProfileTabPillBar")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self->_scrollView, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r4 = DYMsg(self, @selector(bounds));

label_0x170588: ;
    r5 = DYMsg(self->_pillCards, @selector(count));
    if (0 >= r5) goto label_0x170690;
    r6 = DYMsg(self->_titles, @selector(count));
    if (0 >= r6) goto label_0x1705c4;
    r7 = DYMsg(self->_titles, @selector(objectAtIndexedSubscript:), 0);
    goto label_0x1705c8;

label_0x1705c4: ;

label_0x1705c8: ;
    r8 = DYMsg(objc_getClass("NSString"), @selector(class));
    r9 = DYCallSDK(objc_opt_isKindOfClass, 0, r8);
    r10 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), v2, v3);
    r11 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x20, &local_0x18, 1);
    r12 = DYMsg(((0 != r6) ? DYVal(0 ) : DYVal(@"")), @selector(sizeWithAttributes:), r11);
    r13 = DYMsg(self->_pillCards, @selector(objectAtIndexedSubscript:), 0);
    r14 = DYMsg(r13, @selector(setFrame:), CGRectMake((13.5 + d12), 56, d2, 34));
    goto label_0x170588;
    r15 = DYMsg(self, @selector(bounds));
    r16 = DYMsg(self, @selector(bounds));
    r17 = DYMsg(self->_scrollView, @selector(setContentSize:), 0);
    if (stack_chk_guard != stack_chk_guard) goto label_0x1706c8;
    return;

label_0x1706c8: ;

label_0x170690: ;
    return;
}

// [0x1706cc..0x170718]
- (void)onTapPill:(id)onTapPill {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(onTapPill, @selector(tag));
    r2 = DYMsg(self, @selector(setSelectedIndex:animated:), r1, 1);
    r3 = DYMsg(self, @selector(delegate));
    r4 = DYMsg(onTapPill, @selector(tag));
    r5 = DYMsg(r3, @selector(profileTabPillBarDidSelectIndex:), r4);
    return;
}

// [0x170718..0x170734]
- (id)delegate {
    return self->_delegate;
}

// [0x170734..0x170744]
- (void)setDelegate:(id)delegate {
    self->_delegate = delegate;
    return;
}

// [0x170744..0x170750]
- (NSInteger)selectedIndex {
    return self->_selectedIndex;
}

// [0x170750..0x17075c]
- (void)setSelectedIndex:(NSInteger)selectedIndex {
    self->_selectedIndex = selectedIndex;
    return;
}

// [0x17075c..0x170768]
- (BOOL)usesVisitorPalette {
    return self->_usesVisitorPalette;
}

// [0x170768..0x170774]
- (void)setUsesVisitorPalette:(BOOL)usesVisitorPalette {
    self->_usesVisitorPalette = usesVisitorPalette;
    return;
}

// [0x170774..0x170780]
- (double)backdropLuminance {
    return self->_backdropLuminance;
}

// [0x170780..0x17078c]
- (id)scrollView {
    return self->_scrollView;
}

// [0x17078c..0x1707b8]
- (void)setScrollView:(id)scrollView {
    self->_scrollView = scrollView;
    return;
}

// [0x1707b8..0x1707c4]
- (id)pillCards {
    return self->_pillCards;
}

// [0x1707c4..0x1707f0]
- (void)setPillCards:(id)pillCards {
    self->_pillCards = pillCards;
    return;
}

// [0x1707f0..0x1707fc]
- (id)pillButtons {
    return self->_pillButtons;
}

// [0x1707fc..0x170828]
- (void)setPillButtons:(id)pillButtons {
    self->_pillButtons = pillButtons;
    return;
}

// [0x170828..0x170834]
- (id)titles {
    return self->_titles;
}

// [0x170834..0x170840]
- (void)setTitles:(id)titles {
    self->_titles = titles;
    return;
}

// [0x170840..0x17084c]
- (NSInteger)styledSelectedIndex {
    return self->_styledSelectedIndex;
}

// [0x17084c..0x170858]
- (void)setStyledSelectedIndex:(NSInteger)styledSelectedIndex {
    self->_styledSelectedIndex = styledSelectedIndex;
    return;
}

// [0x170858..0x170864]
- (BOOL)lightBackdrop {
    return self->_lightBackdrop;
}


@end
