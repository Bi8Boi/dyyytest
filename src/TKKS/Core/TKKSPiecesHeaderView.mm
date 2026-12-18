// ============================================================================
//  TKKSPiecesHeaderView.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSPiecesHeaderView : UIView <UICollectionViewDataSource, UICollectionViewDelegateFlowLayout>
//  Layout    : Binary Class @ 0x882938 | Instance Size: 136 bytes
//  Members   : 16 ivars, 20 properties, 44 methods, 1 helper/hook funcs
//  Class Refs: DAIInsDialogAction, DAITheme, NSDate, NSDateFormatter, NSLocale, NSMutableArray, NSString, TKKSConfig (+12 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x1624f8..0x162558]
DYVal hook_or_fn_0x1624f8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(*(arg0 + 0x20), @selector(onTapPhotos));
    if (!r1) goto label_0x162550;
    r2 = DYMsg(*(arg0 + 0x20), @selector(onTapPhotos));
    return (r2[0x10])(r2, arg1, arg2, arg3);
    return *(arg0 + 0x20);

label_0x162550: ;
    return v0;
}

#pragma mark - @implementation TKKSPiecesHeaderView

@implementation TKKSPiecesHeaderView

// [0x161098..0x1610dc]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSPiecesHeaderView")), @selector(initWithFrame:), CGRectMake(frame, d1, d2, d3));
    if (!r1) goto label_0x1610d0;
    r2 = DYMsg(r1, @selector(setupUI));
    r3 = DYMsg(r1, @selector(reloadFromConfig));

label_0x1610d0: ;
    return r1;
}

// [0x1610dc..0x161544]
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82;
    r1 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r2 = DYMsg(self, @selector(setBackgroundColor:), r1);
    r3 = DYMsg(self, @selector(setClipsToBounds:), 0);
    r4 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_leftTextContainer = r4;
    r5 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r6 = DYMsg(self->_leftTextContainer, @selector(setBackgroundColor:), r5);
    r7 = DYMsg(self, @selector(addSubview:), self->_leftTextContainer);
    r8 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleLeftTextTap));
    r9 = DYMsg(self->_leftTextContainer, @selector(addGestureRecognizer:), r8);
    r10 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_dateLabel = r10;
    r11 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), r8, @selector(handleLeftTextTap));
    r12 = DYMsg(self->_dateLabel, @selector(setFont:), r11);
    r13 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e67c);
    r14 = DYMsg(self->_dateLabel, @selector(setTextColor:), r13);
    r15 = DYMsg(self->_leftTextContainer, @selector(addSubview:), self->_dateLabel);
    r16 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_titleLabel = r16;
    r17 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_dateLabel, @selector(handleLeftTextTap));
    r18 = DYMsg(self->_titleLabel, @selector(setFont:), r17);
    r19 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r20 = DYMsg(self->_titleLabel, @selector(setTextColor:), r19);
    r21 = DYMsg(self->_leftTextContainer, @selector(addSubview:), self->_titleLabel);
    r22 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_subtitleLabel = r22;
    r23 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_titleLabel, @selector(handleLeftTextTap));
    r24 = DYMsg(self->_subtitleLabel, @selector(setFont:), r23);
    r25 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r26 = DYMsg(self->_subtitleLabel, @selector(setTextColor:), r25);
    r27 = DYMsg(self->_subtitleLabel, @selector(setLineBreakMode:), 4);
    r28 = DYMsg(self->_leftTextContainer, @selector(addSubview:), self->_subtitleLabel);
    r29 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_quoteContainer = r29;
    r30 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_subtitleLabel, @selector(handleLeftTextTap));
    r31 = DYMsg(self->_quoteContainer, @selector(setBackgroundColor:), r30);
    r32 = DYMsg(self->_quoteContainer, @selector(layer));
    r33 = DYMsg(r32, @selector(setCornerRadius:), 12);
    r34 = DYMsg(self->_quoteContainer, @selector(layer));
    r35 = DYMsg(r34, @selector(setCornerCurve:), DYVal(kCACornerCurveContinuous));
    r36 = DYMsg(self, @selector(addSubview:), self->_quoteContainer);
    r37 = DYMsg(DYMsg(objc_getClass("UITapGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleQuoteTap));
    r38 = DYMsg(self->_quoteContainer, @selector(addGestureRecognizer:), r37);
    r39 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_quoteAccentBar = r39;
    r40 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), r37, @selector(handleQuoteTap));
    r41 = DYMsg(self->_quoteAccentBar, @selector(setBackgroundColor:), r40);
    r42 = DYMsg(self->_quoteAccentBar, @selector(layer));
    r43 = DYMsg(r42, @selector(setCornerRadius:), 1.25);
    r44 = DYMsg(self->_quoteContainer, @selector(addSubview:), self->_quoteAccentBar);
    r45 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_quoteENLabel = r45;
    r46 = DYMsg(objc_getClass("UIFont"), @selector(italicSystemFontOfSize:), self->_quoteAccentBar);
    r47 = DYMsg(self->_quoteENLabel, @selector(setFont:), r46);
    r48 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e4fc);
    r49 = DYMsg(self->_quoteENLabel, @selector(setTextColor:), r48);
    r50 = DYMsg(self->_quoteENLabel, @selector(setNumberOfLines:), 1);
    r51 = DYMsg(self->_quoteENLabel, @selector(setLineBreakMode:), 4);
    r52 = DYMsg(self->_quoteContainer, @selector(addSubview:), self->_quoteENLabel);
    r53 = DYMsg(DYMsg(objc_getClass("UILabel"), @selector(alloc)), @selector(init));
    self->_quoteZHLabel = r53;
    r54 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), self->_quoteENLabel, @selector(handleQuoteTap));
    r55 = DYMsg(self->_quoteZHLabel, @selector(setFont:), r54);
    r56 = DYMsg(objc_getClass("UIColor"), @selector(colorWithDynamicProvider:), __global_block_0x13e5bc);
    r57 = DYMsg(self->_quoteZHLabel, @selector(setTextColor:), r56);
    r58 = DYMsg(self->_quoteZHLabel, @selector(setNumberOfLines:), 1);
    r59 = DYMsg(self->_quoteZHLabel, @selector(setLineBreakMode:), 4);
    r60 = DYMsg(self->_quoteContainer, @selector(addSubview:), self->_quoteZHLabel);
    r61 = DYMsg(DYMsg(objc_getClass("UIView"), @selector(alloc)), @selector(init));
    self->_quoteBottomLine = r61;
    r62 = DYMsg(objc_getClass("UIColor"), @selector(colorWithWhite:alpha:), self->_quoteZHLabel, @selector(handleQuoteTap));
    r63 = DYMsg(self->_quoteBottomLine, @selector(setBackgroundColor:), r62);
    r64 = DYMsg(self->_quoteContainer, @selector(addSubview:), self->_quoteBottomLine);
    r65 = DYMsg(DYMsg(objc_getClass("UICollectionViewFlowLayout"), @selector(alloc)), @selector(init));
    r66 = DYMsg(r65, @selector(setScrollDirection:), 1);
    r67 = DYMsg(r65, @selector(setMinimumLineSpacing:), 1);
    r68 = DYMsg(r65, @selector(setMinimumInteritemSpacing:), 1);
    r69 = DYMsg(DYMsg(objc_getClass("UICollectionView"), @selector(alloc)), @selector(initWithFrame:collectionViewLayout:), r65, @selector(handleQuoteTap));
    self->_collectionView = r69;
    r70 = DYMsg(objc_getClass("UIColor"), @selector(clearColor));
    r71 = DYMsg(self->_collectionView, @selector(setBackgroundColor:), r70);
    r72 = DYMsg(self->_collectionView, @selector(setShowsHorizontalScrollIndicator:), 0);
    r73 = DYMsg(self->_collectionView, @selector(setAlwaysBounceHorizontal:), 1);
    r74 = DYMsg(self->_collectionView, @selector(setClipsToBounds:), 0);
    r75 = DYMsg(self->_collectionView, @selector(setContentInset:), 0);
    r76 = DYMsg(self->_collectionView, @selector(setDataSource:), self);
    r77 = DYMsg(self->_collectionView, @selector(setDelegate:), self);
    r78 = DYMsg(DYMsg(objc_getClass("UILongPressGestureRecognizer"), @selector(alloc)), @selector(initWithTarget:action:), self, @selector(handleLongPressPhotos:));
    r79 = DYMsg(self->_collectionView, @selector(addGestureRecognizer:), r78);
    r80 = DYMsg(objc_getClass("TKKSTiltedPhotoCell"), @selector(class));
    r81 = DYMsg(self->_collectionView, @selector(registerClass:forCellWithReuseIdentifier:), r80, @"TiltedCell");
    r82 = DYMsg(self, @selector(addSubview:), self->_collectionView);
    return;
}

// [0x161544..0x161590]
- (void)handleLeftTextTap {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTapEditTitleSubtitle));
    if (!r1) goto label_0x161588;
    r2 = DYMsg(self, @selector(onTapEditTitleSubtitle));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x161588: ;
    return;
}

// [0x161590..0x1615dc]
- (void)handleQuoteTap {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTapEditQuote));
    if (!r1) goto label_0x1615d4;
    r2 = DYMsg(self, @selector(onTapEditQuote));
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x1615d4: ;
    return;
}

// [0x1615dc..0x161ad8]
- (void)reloadFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63;
    DYVal v0;
    r1 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r2 = DYMsg(self, @selector(cardInstanceId));
    r3 = DYMsg(r2, @selector(length));
    if (!r3) goto label_0x16164c;
    r4 = DYMsg(self, @selector(instanceConfig));
    r5 = DYMsg(r4, @selector(count));
    if (!r5) goto label_0x161654;
    r6 = DYMsg(self, @selector(instanceConfig));
    goto label_0x161658;

label_0x16164c: ;
    goto label_0x16165c;

label_0x161654: ;
    r7 = DYMsg(r1, @selector(piecesImages));
    r8 = DYMsg(self, @selector(setPhotos:), r7);
    r9 = DYMsg(self, @selector(cardInstanceId));
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x161738;
    r11 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));

label_0x1616c0: ;
    if (0 == 6) goto label_0x161724;
    r12 = DYMsg(self, @selector(cardInstanceId));
    r13 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%@_pieces_%ld");
    r14 = DYMsg(r1, @selector(namedImageForKey:), r13);
    if (!r14) goto label_0x161714;
    r15 = DYMsg(r11, @selector(addObject:), r14);
    goto label_0x1616c0;
    r16 = DYMsg(r11, @selector(count));
    if (!r16) goto label_0x161734;
    r17 = DYMsg(self, @selector(setPhotos:), r11);

label_0x161738: ;
    r18 = DYMsg(DYMsg(objc_getClass("NSDateFormatter"), @selector(alloc)), @selector(init));
    r19 = DYMsg(objc_getClass("NSLocale"), @selector(localeWithLocaleIdentifier:), @"en_US_POSIX");
    r20 = DYMsg(r18, @selector(setLocale:), r19);
    r21 = DYMsg(r18, @selector(setDateFormat:), @"MMM d, yyyy");
    r22 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r23 = DYMsg(r18, @selector(stringFromDate:), r22);
    r24 = DYMsg(self->_dateLabel, @selector(setText:), r23);
    r25 = DYMsg(0, @selector(objectForKeyedSubscript:), @"title");
    r26 = DYMsg(objc_getClass("NSString"), @selector(class));
    r27 = DYCallSDK(objc_opt_isKindOfClass, r25, r26, @"title");
    if (!(r27 & 1)) goto label_0x161820;
    r28 = DYMsg(0, @selector(objectForKeyedSubscript:), @"title");
    r29 = DYMsg(r28, @selector(length));
    if (!r29) goto label_0x161820;
    r30 = DYMsg(0, @selector(objectForKeyedSubscript:), @"title");
    goto label_0x16183c;

label_0x161820: ;
    r31 = DYMsg(r1, @selector(piecesTitle));

label_0x16183c: ;
    r32 = DYMsg(self->_titleLabel, @selector(setText:), r31);
    if (1) goto label_0x161968;
    if (0) goto label_0x161970;

label_0x161854: ;
    if (!(r27 & 1)) goto label_0x16185c;
    r33 = DYMsg(0, @selector(objectForKeyedSubscript:), @"subtitle");
    r34 = DYMsg(objc_getClass("NSString"), @selector(class));
    r35 = DYCallSDK(objc_opt_isKindOfClass, r33, r34, @"subtitle");
    if (!(r35 & 1)) goto label_0x1618b0;
    r36 = DYMsg(0, @selector(objectForKeyedSubscript:), @"subtitle");
    r37 = DYMsg(r36, @selector(length));
    if (!r37) goto label_0x1618b0;
    r38 = DYMsg(0, @selector(objectForKeyedSubscript:), @"subtitle");
    goto label_0x1618d8;

label_0x1618b0: ;
    r39 = DYMsg(r1, @selector(piecesSubtitleFormat));
    if (!(r35 & 1)) goto label_0x1618dc;
    r40 = DYMsg(self, @selector(photos));
    r41 = DYMsg(r40, @selector(count));
    r42 = DYMsg(((r39 == 0) ? DYVal(@"" ) : DYVal(r39)), @selector(containsString:), @"{count}");
    if (!r42) goto label_0x16197c;
    r43 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%lu");
    r44 = DYMsg(((r39 == 0) ? DYVal(@"" ) : DYVal(r39)), @selector(stringByReplacingOccurrencesOfString:withString:), @"{count}", r43);
    r45 = DYMsg(self->_subtitleLabel, @selector(setText:), r44);
    goto label_0x1619dc;
    if (!r39) goto label_0x161854;
    if ((r43 & 1)) goto label_0x161858;
    goto label_0x16185c;

label_0x16197c: ;
    r46 = DYMsg(((r39 == 0) ? DYVal(@"" ) : DYVal(r39)), @selector(containsString:), @"%lu");
    if (r46) goto label_0x1619a0;
    r47 = DYMsg(((r39 == 0) ? DYVal(@"" ) : DYVal(r39)), @selector(containsString:), @"%d");
    if (!r47) goto label_0x1619d0;

label_0x1619a0: ;
    r48 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), ((r39 == 0) ? DYVal(@"" ) : DYVal(r39)));
    r49 = DYMsg(self->_subtitleLabel, @selector(setText:), r48);
    goto label_0x1619dc;

label_0x1619d0: ;
    r50 = DYMsg(self->_subtitleLabel, @selector(setText:), ((r39 == 0) ? DYVal(@"" ) : DYVal(r39)));

label_0x1619dc: ;
    r51 = DYMsg(0, @selector(objectForKeyedSubscript:), @"quoteEN");
    r52 = DYMsg(objc_getClass("NSString"), @selector(class));
    r53 = DYCallSDK(objc_opt_isKindOfClass, r51, r52, @"quoteEN");
    if (!(r53 & 1)) goto label_0x161a1c;
    r54 = DYMsg(0, @selector(objectForKeyedSubscript:), @"quoteEN");
    goto label_0x161a2c;

label_0x161a1c: ;
    r55 = DYMsg(r1, @selector(piecesQuoteEN));

label_0x161a2c: ;
    r56 = DYMsg(self->_quoteENLabel, @selector(setText:), v0);
    r57 = DYMsg(0, @selector(objectForKeyedSubscript:), @"quoteZH");
    r58 = DYMsg(objc_getClass("NSString"), @selector(class));
    r59 = DYCallSDK(objc_opt_isKindOfClass, r57, r58, @"quoteZH");
    if (!(r59 & 1)) goto label_0x161a88;
    r60 = DYMsg(0, @selector(objectForKeyedSubscript:), @"quoteZH");
    goto label_0x161a98;

label_0x161a88: ;
    r61 = DYMsg(r1, @selector(piecesQuoteZH));

label_0x161a98: ;
    r62 = DYMsg(self->_quoteZHLabel, @selector(setText:), v0);
    r63 = DYMsg(self->_collectionView, @selector(reloadData));
    return;

label_0x161658: ;
label_0x16165c: ;
label_0x161714: ;
label_0x161724: ;
label_0x161734: ;
label_0x161858: ;
label_0x16185c: ;
label_0x1618d8: ;
label_0x1618dc: ;
label_0x161968: ;
label_0x161970: ;
    return;
}

// [0x161ad8..0x161c50]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    double d2 = 0.0;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSPiecesHeaderView")), @selector(layoutSubviews));
    r2 = DYMsg(self, @selector(bounds));
    r3 = DYMsg(self->_leftTextContainer, @selector(setFrame:), CGRectMake(16, 2, d2, 70));
    r4 = DYMsg(self->_leftTextContainer, @selector(bounds));
    r5 = DYMsg(self->_dateLabel, @selector(setFrame:), CGRectMake(0.0, 2, d2, 14));
    r6 = DYMsg(self->_leftTextContainer, @selector(bounds));
    r7 = DYMsg(self->_titleLabel, @selector(setFrame:), CGRectMake(0.0, 18, d2, 30));
    r8 = DYMsg(self->_leftTextContainer, @selector(bounds));
    r9 = DYMsg(self->_subtitleLabel, @selector(setFrame:), CGRectMake(0.0, 50, d2, 16));
    r10 = DYMsg(self->_leftTextContainer, @selector(frame));
    r11 = DYCallSDK(CGRectGetMaxX, r10, @selector(layoutSubviews));
    r12 = DYMsg(self->_quoteContainer, @selector(setFrame:), CGRectMake((0.0 + 10), 12, 100, 54));
    r13 = DYMsg(self->_quoteAccentBar, @selector(setFrame:), CGRectMake(8, 9, 2.5, 36));
    r14 = DYMsg(self->_quoteContainer, @selector(bounds));
    r15 = DYMsg(self->_quoteENLabel, @selector(setFrame:), CGRectMake(18, 9, (2.5 + -26), 16));
    r16 = DYMsg(self->_quoteContainer, @selector(bounds));
    r17 = DYMsg(self->_quoteZHLabel, @selector(setFrame:), CGRectMake(18, 28, ((2.5 + -26) + -26), 16));
    r18 = DYMsg(self->_quoteContainer, @selector(bounds));
    r19 = DYMsg(self->_quoteContainer, @selector(bounds));
    r20 = DYMsg(self->_quoteBottomLine, @selector(setFrame:), CGRectMake(18, 28, (((2.5 + -26) + -26) + -26), 0.7));
    r21 = DYMsg(self->_collectionView, @selector(setFrame:), CGRectMake(0.0, 74, (((2.5 + -26) + -26) + -26), 122));
    return;
}

// [0x161c50..0x161ca8]
- (NSInteger)collectionView:(id)collectionView numberOfItemsInSection:(NSInteger)numberOfItemsInSection {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(photos));
    r2 = DYMsg(r1, @selector(count));
    if (!r2) goto label_0x161c94;
    r3 = DYMsg(self, @selector(photos));
    r4 = DYMsg(r3, @selector(count));
    goto label_0x161c98;

label_0x161c94: ;
    return 5;

label_0x161c98: ;
    return (NSInteger)DYVal();
}

// [0x161ca8..0x161d84]
- (id)collectionView:(id)collectionView cellForItemAtIndexPath:(id)cellForItemAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal v3;
    r1 = DYMsg(collectionView, @selector(dequeueReusableCellWithReuseIdentifier:forIndexPath:), @"TiltedCell", cellForItemAtIndexPath);
    r2 = DYMsg(cellForItemAtIndexPath, @selector(item));
    r3 = DYMsg(self, @selector(photos));
    r4 = DYMsg(r3, @selector(count));
    if (r2 >= r4) goto label_0x161d30;
    r5 = DYMsg(self, @selector(photos));
    r6 = DYMsg(cellForItemAtIndexPath, @selector(item));
    r7 = DYMsg(r5, @selector(objectAtIndexedSubscript:), r6);
    goto label_0x161d60;

label_0x161d30: ;
    r8 = DYMsg(cellForItemAtIndexPath, @selector(item));
    r9 = DYMsg(objc_getClass("TKKSImageLoader"), @selector(pastelArtworkForIndex:size:), r8, v3);
    r10 = DYMsg(cellForItemAtIndexPath, @selector(item));
    r11 = DYMsg(r1, @selector(configureWithImage:index:), r9, r10);
    return r1;

label_0x161d60: ;
    return (id)DYVal();
}

// [0x161d84..0x161dfc]
- (CGSize)collectionView:(id)collectionView layout:(id)layout sizeForItemAtIndexPath:(id)sizeForItemAtIndexPath {
    DYVal r1, r2, r3, r4;
    double d8 = 0.0;
    r1 = DYMsg(self, @selector(bounds));
    if (sizeForItemAtIndexPath > 0.0) goto label_0x161dc4;
    r2 = DYMsg(objc_getClass("UIScreen"), @selector(mainScreen));
    r3 = DYMsg(r2, @selector(bounds));
    goto label_0x161dcc;
    r4 = DYMsg(r2, @selector(bounds));
    return CGSizeMake(((d8 + -24) / 3.95), 120);

label_0x161dc4: ;
label_0x161dcc: ;
    return (CGSize)DYVal();
}

// [0x161dfc..0x162188]
- (void)handleLongPressPhotos:(id)handleLongPressPhotos {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36;
    DYVal local_0x0, local_0x28, local_0x58;
    DYVal v0, v29;
    r1 = DYMsg(handleLongPressPhotos, @selector(state));
    if (r1 != 1) goto label_0x162150;
    r2 = DYMsg(objc_getClass("TKKSConfig"), @selector(shared));
    r3 = DYMsg(r2, @selector(piecesImages));
    r4 = DYMsg(r3, @selector(count));
    if (!r4) goto label_0x161f0c;
    r5 = DYMsg(handleLongPressPhotos, @selector(locationInView:), self->_collectionView);
    r6 = DYMsg(self->_collectionView, @selector(indexPathForItemAtPoint:), self->_collectionView);
    if (!r6) goto label_0x161e9c;
    r7 = DYMsg(r6, @selector(item));
    if (((r7 >> 63) & 1)) goto label_0x161e9c;
    r8 = DYMsg(r6, @selector(item));
    r9 = DYMsg(r3, @selector(count));
    if (r8 >= r9) goto label_0x161e9c;
    r10 = DYMsg(r6, @selector(item));
    goto label_0x161ea0;

label_0x161e9c: ;

label_0x161ea0: ;
    r11 = DYMsg(self, @selector(nextResponder));
    if (!r11) goto label_0x161ee8;

label_0x161ebc: ;
    r12 = DYMsg(objc_getClass("UIViewController"), @selector(class));
    r13 = DYCallSDK(objc_opt_isKindOfClass, r11, r12);
    if ((r13 & 1)) goto label_0x161f44;
    r14 = DYMsg(r11, @selector(nextResponder));
    if (r14) goto label_0x161ebc;

label_0x161ee8: ;
    r15 = DYMsg(self, @selector(window));
    r16 = DYMsg(r15, @selector(rootViewController));
    goto label_0x161f3c;

label_0x161f0c: ;
    r17 = DYMsg(self, @selector(onTapPhotos));
    if (!r17) goto label_0x16214c;
    r18 = DYMsg(self, @selector(onTapPhotos));
    (r18[0x10])(r18);
    return;
    goto label_0x162148;

label_0x161f44: ;
    r19 = DYMsg(r18, @selector(presentedViewController));
    if (!r19) goto label_0x161f90;
    r20 = DYMsg(r18, @selector(presentedViewController));
    r21 = DYMsg(r20, @selector(isBeingDismissed));
    if ((r21 & 1)) goto label_0x161f90;
    r22 = DYMsg(r18, @selector(presentedViewController));
    goto label_0x161f3c;

label_0x161f90: ;
    if (!r18) goto label_0x16210c;
    r23 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    *(v29 - 0x70) = /* weak */ self;
    r24 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"上传 / 添加新照片", 0, &local_0x58);
    r25 = DYMsg(r23, @selector(addObject:), r24);
    r26 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"清除这张照片", 2, &local_0x28);
    r27 = DYMsg(r23, @selector(addObject:), r26);
    r28 = DYMsg(r3, @selector(count));
    if (r28 < 2) goto label_0x1620ac;
    r29 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"清空全部照片", 2, &local_0x0);
    r30 = DYMsg(r23, @selector(addObject:), r29);

label_0x1620ac: ;
    r31 = DYMsg(objc_getClass("DAIInsDialogAction"), @selector(actionWithTitle:style:handler:), @"取消", 3, 0);
    r32 = DYMsg(r23, @selector(addObject:), r31);
    r33 = DYMsg(objc_getClass("DAITheme"), @selector(presentInsActionsDialogFromViewController:symbolName:title:message:actions:), r18, @"photo.on.rectangle", @"管理相册照片", 0, r23);
    goto label_0x162140;

label_0x16210c: ;
    r34 = DYMsg(r31, @selector(onTapPhotos));
    if (!r34) goto label_0x162144;
    r35 = DYMsg(r31, @selector(onTapPhotos));
    (r35[0x10])(r35);
    return;

label_0x162140: ;
    return;
    goto label_0x162174;
    goto label_0x162170;
    goto label_0x162178;

label_0x162170: ;

label_0x162178: ;
    r36 = __Unwind_Resume(v0);

label_0x161f3c: ;
label_0x162144: ;
label_0x162148: ;
label_0x16214c: ;
label_0x162150: ;
label_0x162174: ;
    return;
}

// [0x162188..0x1621d4]
- (void)collectionView:(id)collectionView didSelectItemAtIndexPath:(id)didSelectItemAtIndexPath {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(onTapPhotos));
    if (!r1) goto label_0x1621cc;
    r2 = DYMsg(self, @selector(onTapPhotos));
    (r2[0x10])(r2, _cmd, collectionView, didSelectItemAtIndexPath);
    return;
    return;

label_0x1621cc: ;
    return;
}

// [0x1621d4..0x1621e0]
- (id)cardInstanceId {
    return self->_cardInstanceId;
}

// [0x1621e0..0x1621ec]
- (void)setCardInstanceId:(id)cardInstanceId {
    self->_cardInstanceId = cardInstanceId;
    return;
}

// [0x1621ec..0x1621f8]
- (id)instanceConfig {
    return self->_instanceConfig;
}

// [0x1621f8..0x162204]
- (void)setInstanceConfig:(id)instanceConfig {
    self->_instanceConfig = instanceConfig;
    return;
}

// [0x162204..0x162210]
- (id /* block */)onTapEditTitleSubtitle {
    return self->_onTapEditTitleSubtitle;
}

// [0x162210..0x16221c]
- (void)setOnTapEditTitleSubtitle:(id /* block */)onTapEditTitleSubtitle {
    self->_onTapEditTitleSubtitle = onTapEditTitleSubtitle;
    return;
}

// [0x16221c..0x162228]
- (id /* block */)onTapEditQuote {
    return self->_onTapEditQuote;
}

// [0x162228..0x162234]
- (void)setOnTapEditQuote:(id /* block */)onTapEditQuote {
    self->_onTapEditQuote = onTapEditQuote;
    return;
}

// [0x162234..0x162240]
- (id /* block */)onTapPhotos {
    return self->_onTapPhotos;
}

// [0x162240..0x16224c]
- (void)setOnTapPhotos:(id /* block */)onTapPhotos {
    self->_onTapPhotos = onTapPhotos;
    return;
}

// [0x16224c..0x162258]
- (id)leftTextContainer {
    return self->_leftTextContainer;
}

// [0x162258..0x162284]
- (void)setLeftTextContainer:(id)leftTextContainer {
    self->_leftTextContainer = leftTextContainer;
    return;
}

// [0x162284..0x162290]
- (id)dateLabel {
    return self->_dateLabel;
}

// [0x162290..0x1622bc]
- (void)setDateLabel:(id)dateLabel {
    self->_dateLabel = dateLabel;
    return;
}

// [0x1622bc..0x1622c8]
- (id)titleLabel {
    return self->_titleLabel;
}

// [0x1622c8..0x1622f4]
- (void)setTitleLabel:(id)titleLabel {
    self->_titleLabel = titleLabel;
    return;
}

// [0x1622f4..0x162300]
- (id)subtitleLabel {
    return self->_subtitleLabel;
}

// [0x162300..0x16232c]
- (void)setSubtitleLabel:(id)subtitleLabel {
    self->_subtitleLabel = subtitleLabel;
    return;
}

// [0x16232c..0x162338]
- (id)quoteContainer {
    return self->_quoteContainer;
}

// [0x162338..0x162364]
- (void)setQuoteContainer:(id)quoteContainer {
    self->_quoteContainer = quoteContainer;
    return;
}

// [0x162364..0x162370]
- (id)quoteAccentBar {
    return self->_quoteAccentBar;
}

// [0x162370..0x16239c]
- (void)setQuoteAccentBar:(id)quoteAccentBar {
    self->_quoteAccentBar = quoteAccentBar;
    return;
}

// [0x16239c..0x1623a8]
- (id)quoteENLabel {
    return self->_quoteENLabel;
}

// [0x1623a8..0x1623d4]
- (void)setQuoteENLabel:(id)quoteENLabel {
    self->_quoteENLabel = quoteENLabel;
    return;
}

// [0x1623d4..0x1623e0]
- (id)quoteZHLabel {
    return self->_quoteZHLabel;
}

// [0x1623e0..0x16240c]
- (void)setQuoteZHLabel:(id)quoteZHLabel {
    self->_quoteZHLabel = quoteZHLabel;
    return;
}

// [0x16240c..0x162418]
- (id)quoteBottomLine {
    return self->_quoteBottomLine;
}

// [0x162418..0x162444]
- (void)setQuoteBottomLine:(id)quoteBottomLine {
    self->_quoteBottomLine = quoteBottomLine;
    return;
}

// [0x162444..0x162450]
- (id)collectionView {
    return self->_collectionView;
}

// [0x162450..0x16247c]
- (void)setCollectionView:(id)collectionView {
    self->_collectionView = collectionView;
    return;
}

// [0x16247c..0x162488]
- (id)photos {
    return self->_photos;
}

// [0x162488..0x162494]
- (void)setPhotos:(id)photos {
    self->_photos = photos;
    return;
}


@end
