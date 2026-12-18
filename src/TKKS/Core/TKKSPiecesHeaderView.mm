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
    r1 = [(id)*(arg0 + 0x20) onTapPhotos];
    if (!r1) goto label_0x162550;
    r2 = [(id)*(arg0 + 0x20) onTapPhotos];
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
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x1610d0;
    r2 = [(id)r1 setupUI];
    r3 = [(id)r1 reloadFromConfig];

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
    r1 = [UIColor clearColor];
    r2 = [self setBackgroundColor:r1];
    r3 = [self setClipsToBounds:0];
    r4 = [[UIView alloc] init];
    self->_leftTextContainer = r4;
    r5 = [UIColor clearColor];
    r6 = [self->_leftTextContainer setBackgroundColor:r5];
    r7 = [self addSubview:self->_leftTextContainer];
    r8 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleLeftTextTap)];
    r9 = [self->_leftTextContainer addGestureRecognizer:r8];
    r10 = [[UILabel alloc] init];
    self->_dateLabel = r10;
    r11 = [UIFont systemFontOfSize:r8 weight:@selector(handleLeftTextTap)];
    r12 = [self->_dateLabel setFont:r11];
    r13 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r14 = [self->_dateLabel setTextColor:r13];
    r15 = [self->_leftTextContainer addSubview:self->_dateLabel];
    r16 = [[UILabel alloc] init];
    self->_titleLabel = r16;
    r17 = [UIFont systemFontOfSize:self->_dateLabel weight:@selector(handleLeftTextTap)];
    r18 = [self->_titleLabel setFont:r17];
    r19 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r20 = [self->_titleLabel setTextColor:r19];
    r21 = [self->_leftTextContainer addSubview:self->_titleLabel];
    r22 = [[UILabel alloc] init];
    self->_subtitleLabel = r22;
    r23 = [UIFont systemFontOfSize:self->_titleLabel weight:@selector(handleLeftTextTap)];
    r24 = [self->_subtitleLabel setFont:r23];
    r25 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r26 = [self->_subtitleLabel setTextColor:r25];
    r27 = [self->_subtitleLabel setLineBreakMode:4];
    r28 = [self->_leftTextContainer addSubview:self->_subtitleLabel];
    r29 = [[UIView alloc] init];
    self->_quoteContainer = r29;
    r30 = [UIColor colorWithWhite:self->_subtitleLabel alpha:@selector(handleLeftTextTap)];
    r31 = [self->_quoteContainer setBackgroundColor:r30];
    r32 = [self->_quoteContainer layer];
    r33 = [(id)r32 setCornerRadius:12];
    r34 = [self->_quoteContainer layer];
    r35 = [(id)r34 setCornerCurve:(*kCACornerCurveContinuous)];
    r36 = [self addSubview:self->_quoteContainer];
    r37 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleQuoteTap)];
    r38 = [self->_quoteContainer addGestureRecognizer:r37];
    r39 = [[UIView alloc] init];
    self->_quoteAccentBar = r39;
    r40 = [UIColor colorWithWhite:r37 alpha:@selector(handleQuoteTap)];
    r41 = [self->_quoteAccentBar setBackgroundColor:r40];
    r42 = [self->_quoteAccentBar layer];
    r43 = [(id)r42 setCornerRadius:1.25];
    r44 = [self->_quoteContainer addSubview:self->_quoteAccentBar];
    r45 = [[UILabel alloc] init];
    self->_quoteENLabel = r45;
    r46 = [UIFont italicSystemFontOfSize:self->_quoteAccentBar];
    r47 = [self->_quoteENLabel setFont:r46];
    r48 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r49 = [self->_quoteENLabel setTextColor:r48];
    r50 = [self->_quoteENLabel setNumberOfLines:1];
    r51 = [self->_quoteENLabel setLineBreakMode:4];
    r52 = [self->_quoteContainer addSubview:self->_quoteENLabel];
    r53 = [[UILabel alloc] init];
    self->_quoteZHLabel = r53;
    r54 = [UIFont systemFontOfSize:self->_quoteENLabel weight:@selector(handleQuoteTap)];
    r55 = [self->_quoteZHLabel setFont:r54];
    r56 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r57 = [self->_quoteZHLabel setTextColor:r56];
    r58 = [self->_quoteZHLabel setNumberOfLines:1];
    r59 = [self->_quoteZHLabel setLineBreakMode:4];
    r60 = [self->_quoteContainer addSubview:self->_quoteZHLabel];
    r61 = [[UIView alloc] init];
    self->_quoteBottomLine = r61;
    r62 = [UIColor colorWithWhite:self->_quoteZHLabel alpha:@selector(handleQuoteTap)];
    r63 = [self->_quoteBottomLine setBackgroundColor:r62];
    r64 = [self->_quoteContainer addSubview:self->_quoteBottomLine];
    r65 = [[UICollectionViewFlowLayout alloc] init];
    r66 = [(id)r65 setScrollDirection:1];
    r67 = [(id)r65 setMinimumLineSpacing:1];
    r68 = [(id)r65 setMinimumInteritemSpacing:1];
    r69 = [[UICollectionView alloc] initWithFrame:r65 collectionViewLayout:@selector(handleQuoteTap)];
    self->_collectionView = r69;
    r70 = [UIColor clearColor];
    r71 = [self->_collectionView setBackgroundColor:r70];
    r72 = [self->_collectionView setShowsHorizontalScrollIndicator:0];
    r73 = [self->_collectionView setAlwaysBounceHorizontal:1];
    r74 = [self->_collectionView setClipsToBounds:0];
    r75 = [self->_collectionView setContentInset:0];
    r76 = [self->_collectionView setDataSource:self];
    r77 = [self->_collectionView setDelegate:self];
    r78 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleLongPressPhotos:)];
    r79 = [self->_collectionView addGestureRecognizer:r78];
    r80 = [TKKSTiltedPhotoCell class];
    r81 = [self->_collectionView registerClass:r80 forCellWithReuseIdentifier:@"TiltedCell"];
    r82 = [self addSubview:self->_collectionView];
    return;
}

// [0x161544..0x161590]
- (void)handleLeftTextTap {
    DYVal r1, r2;
    r1 = [self onTapEditTitleSubtitle];
    if (!r1) goto label_0x161588;
    r2 = [self onTapEditTitleSubtitle];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x161588: ;
    return;
}

// [0x161590..0x1615dc]
- (void)handleQuoteTap {
    DYVal r1, r2;
    r1 = [self onTapEditQuote];
    if (!r1) goto label_0x1615d4;
    r2 = [self onTapEditQuote];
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
    r1 = [TKKSConfig shared];
    r2 = [self cardInstanceId];
    r3 = [(id)r2 length];
    if (!r3) goto label_0x16164c;
    r4 = [self instanceConfig];
    r5 = [(id)r4 count];
    if (!r5) goto label_0x161654;
    r6 = [self instanceConfig];
    goto label_0x161658;

label_0x16164c: ;
    goto label_0x16165c;

label_0x161654: ;
    r7 = [(id)r1 piecesImages];
    r8 = [self setPhotos:r7];
    r9 = [self cardInstanceId];
    r10 = [(id)r9 length];
    if (!r10) goto label_0x161738;
    r11 = [NSMutableArray array];

label_0x1616c0: ;
    if (0 == 6) goto label_0x161724;
    r12 = [self cardInstanceId];
    r13 = [NSString stringWithFormat:@"%@_pieces_%ld"];
    r14 = [(id)r1 namedImageForKey:r13];
    if (!r14) goto label_0x161714;
    r15 = [(id)r11 addObject:r14];
    goto label_0x1616c0;
    r16 = [(id)r11 count];
    if (!r16) goto label_0x161734;
    r17 = [self setPhotos:r11];

label_0x161738: ;
    r18 = [[NSDateFormatter alloc] init];
    r19 = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    r20 = [(id)r18 setLocale:r19];
    r21 = [(id)r18 setDateFormat:@"MMM d, yyyy"];
    r22 = [NSDate date];
    r23 = [(id)r18 stringFromDate:r22];
    r24 = [self->_dateLabel setText:r23];
    r25 = [0 objectForKeyedSubscript:@"title"];
    r26 = [NSString class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r26, @"title");
    if (!(r27 & 1)) goto label_0x161820;
    r28 = [0 objectForKeyedSubscript:@"title"];
    r29 = [(id)r28 length];
    if (!r29) goto label_0x161820;
    r30 = [0 objectForKeyedSubscript:@"title"];
    goto label_0x16183c;

label_0x161820: ;
    r31 = [(id)r1 piecesTitle];

label_0x16183c: ;
    r32 = [self->_titleLabel setText:r31];
    if (1) goto label_0x161968;
    if (0) goto label_0x161970;

label_0x161854: ;
    if (!(r27 & 1)) goto label_0x16185c;
    r33 = [0 objectForKeyedSubscript:@"subtitle"];
    r34 = [NSString class];
    r35 = DY_SDK_CALL(objc_opt_isKindOfClass, r33, r34, @"subtitle");
    if (!(r35 & 1)) goto label_0x1618b0;
    r36 = [0 objectForKeyedSubscript:@"subtitle"];
    r37 = [(id)r36 length];
    if (!r37) goto label_0x1618b0;
    r38 = [0 objectForKeyedSubscript:@"subtitle"];
    goto label_0x1618d8;

label_0x1618b0: ;
    r39 = [(id)r1 piecesSubtitleFormat];
    if (!(r35 & 1)) goto label_0x1618dc;
    r40 = [self photos];
    r41 = [(id)r40 count];
    r42 = [((r39 == 0) ? @"" : r39) containsString:@"{count}"];
    if (!r42) goto label_0x16197c;
    r43 = [NSString stringWithFormat:@"%lu"];
    r44 = [((r39 == 0) ? @"" : r39) stringByReplacingOccurrencesOfString:@"{count}" withString:r43];
    r45 = [self->_subtitleLabel setText:r44];
    goto label_0x1619dc;
    if (!r39) goto label_0x161854;
    if ((r43 & 1)) goto label_0x161858;
    goto label_0x16185c;

label_0x16197c: ;
    r46 = [((r39 == 0) ? @"" : r39) containsString:@"%lu"];
    if (r46) goto label_0x1619a0;
    r47 = [((r39 == 0) ? @"" : r39) containsString:@"%d"];
    if (!r47) goto label_0x1619d0;

label_0x1619a0: ;
    r48 = [NSString stringWithFormat:((r39 == 0) ? @"" : r39)];
    r49 = [self->_subtitleLabel setText:r48];
    goto label_0x1619dc;

label_0x1619d0: ;
    r50 = [self->_subtitleLabel setText:((r39 == 0) ? @"" : r39)];

label_0x1619dc: ;
    r51 = [0 objectForKeyedSubscript:@"quoteEN"];
    r52 = [NSString class];
    r53 = DY_SDK_CALL(objc_opt_isKindOfClass, r51, r52, @"quoteEN");
    if (!(r53 & 1)) goto label_0x161a1c;
    r54 = [0 objectForKeyedSubscript:@"quoteEN"];
    goto label_0x161a2c;

label_0x161a1c: ;
    r55 = [(id)r1 piecesQuoteEN];

label_0x161a2c: ;
    r56 = [self->_quoteENLabel setText:v0];
    r57 = [0 objectForKeyedSubscript:@"quoteZH"];
    r58 = [NSString class];
    r59 = DY_SDK_CALL(objc_opt_isKindOfClass, r57, r58, @"quoteZH");
    if (!(r59 & 1)) goto label_0x161a88;
    r60 = [0 objectForKeyedSubscript:@"quoteZH"];
    goto label_0x161a98;

label_0x161a88: ;
    r61 = [(id)r1 piecesQuoteZH];

label_0x161a98: ;
    r62 = [self->_quoteZHLabel setText:v0];
    r63 = [self->_collectionView reloadData];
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
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self->_leftTextContainer setFrame:CGRectMake(16, 2, d2, 70)];
    r4 = [self->_leftTextContainer bounds];
    r5 = [self->_dateLabel setFrame:CGRectMake(0.0, 2, d2, 14)];
    r6 = [self->_leftTextContainer bounds];
    r7 = [self->_titleLabel setFrame:CGRectMake(0.0, 18, d2, 30)];
    r8 = [self->_leftTextContainer bounds];
    r9 = [self->_subtitleLabel setFrame:CGRectMake(0.0, 50, d2, 16)];
    r10 = [self->_leftTextContainer frame];
    r11 = DY_SDK_CALL(CGRectGetMaxX, r10, @selector(layoutSubviews));
    r12 = [self->_quoteContainer setFrame:CGRectMake((0.0 + 10), 12, 100, 54)];
    r13 = [self->_quoteAccentBar setFrame:CGRectMake(8, 9, 2.5, 36)];
    r14 = [self->_quoteContainer bounds];
    r15 = [self->_quoteENLabel setFrame:CGRectMake(18, 9, (2.5 + -26), 16)];
    r16 = [self->_quoteContainer bounds];
    r17 = [self->_quoteZHLabel setFrame:CGRectMake(18, 28, ((2.5 + -26) + -26), 16)];
    r18 = [self->_quoteContainer bounds];
    r19 = [self->_quoteContainer bounds];
    r20 = [self->_quoteBottomLine setFrame:CGRectMake(18, 28, (((2.5 + -26) + -26) + -26), 0.7)];
    r21 = [self->_collectionView setFrame:CGRectMake(0.0, 74, (((2.5 + -26) + -26) + -26), 122)];
    return;
}

// [0x161c50..0x161ca8]
- (NSInteger)collectionView:(id)collectionView numberOfItemsInSection:(NSInteger)numberOfItemsInSection {
    DYVal r1, r2, r3, r4;
    r1 = [self photos];
    r2 = [(id)r1 count];
    if (!r2) goto label_0x161c94;
    r3 = [self photos];
    r4 = [(id)r3 count];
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
    r1 = [collectionView dequeueReusableCellWithReuseIdentifier:@"TiltedCell" forIndexPath:cellForItemAtIndexPath];
    r2 = [cellForItemAtIndexPath item];
    r3 = [self photos];
    r4 = [(id)r3 count];
    if (r2 >= r4) goto label_0x161d30;
    r5 = [self photos];
    r6 = [cellForItemAtIndexPath item];
    r7 = [(id)r5 objectAtIndexedSubscript:r6];
    goto label_0x161d60;

label_0x161d30: ;
    r8 = [cellForItemAtIndexPath item];
    r9 = [TKKSImageLoader pastelArtworkForIndex:r8 size:v3];
    r10 = [cellForItemAtIndexPath item];
    r11 = [(id)r1 configureWithImage:r9 index:r10];
    return r1;

label_0x161d60: ;
    return (id)DYVal();
}

// [0x161d84..0x161dfc]
- (CGSize)collectionView:(id)collectionView layout:(id)layout sizeForItemAtIndexPath:(id)sizeForItemAtIndexPath {
    DYVal r1, r2, r3, r4;
    double d8 = 0.0;
    r1 = [self bounds];
    if (sizeForItemAtIndexPath > 0.0) goto label_0x161dc4;
    r2 = UIScreen.mainScreen;
    r3 = [(id)r2 bounds];
    goto label_0x161dcc;
    r4 = [(id)r2 bounds];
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
    r1 = [handleLongPressPhotos state];
    if (r1 != 1) goto label_0x162150;
    r2 = [TKKSConfig shared];
    r3 = [(id)r2 piecesImages];
    r4 = [(id)r3 count];
    if (!r4) goto label_0x161f0c;
    r5 = [handleLongPressPhotos locationInView:self->_collectionView];
    r6 = [self->_collectionView indexPathForItemAtPoint:self->_collectionView];
    if (!r6) goto label_0x161e9c;
    r7 = [(id)r6 item];
    if (((r7 >> 63) & 1)) goto label_0x161e9c;
    r8 = [(id)r6 item];
    r9 = [(id)r3 count];
    if (r8 >= r9) goto label_0x161e9c;
    r10 = [(id)r6 item];
    goto label_0x161ea0;

label_0x161e9c: ;

label_0x161ea0: ;
    r11 = [self nextResponder];
    if (!r11) goto label_0x161ee8;

label_0x161ebc: ;
    r12 = [UIViewController class];
    r13 = DY_SDK_CALL(objc_opt_isKindOfClass, r11, r12);
    if ((r13 & 1)) goto label_0x161f44;
    r14 = [(id)r11 nextResponder];
    if (r14) goto label_0x161ebc;

label_0x161ee8: ;
    r15 = [self window];
    r16 = [(id)r15 rootViewController];
    goto label_0x161f3c;

label_0x161f0c: ;
    r17 = [self onTapPhotos];
    if (!r17) goto label_0x16214c;
    r18 = [self onTapPhotos];
    (r18[0x10])(r18);
    return;
    goto label_0x162148;

label_0x161f44: ;
    r19 = [(id)r18 presentedViewController];
    if (!r19) goto label_0x161f90;
    r20 = [(id)r18 presentedViewController];
    r21 = [(id)r20 isBeingDismissed];
    if ((r21 & 1)) goto label_0x161f90;
    r22 = [(id)r18 presentedViewController];
    goto label_0x161f3c;

label_0x161f90: ;
    if (!r18) goto label_0x16210c;
    r23 = [NSMutableArray array];
    *(v29 - 0x70) = /* weak */ self;
    r24 = [DAIInsDialogAction actionWithTitle:@"上传 / 添加新照片" style:0 handler:&local_0x58];
    r25 = [(id)r23 addObject:r24];
    r26 = [DAIInsDialogAction actionWithTitle:@"清除这张照片" style:2 handler:&local_0x28];
    r27 = [(id)r23 addObject:r26];
    r28 = [(id)r3 count];
    if (r28 < 2) goto label_0x1620ac;
    r29 = [DAIInsDialogAction actionWithTitle:@"清空全部照片" style:2 handler:&local_0x0];
    r30 = [(id)r23 addObject:r29];

label_0x1620ac: ;
    r31 = [DAIInsDialogAction actionWithTitle:@"取消" style:3 handler:0];
    r32 = [(id)r23 addObject:r31];
    r33 = [DAITheme presentInsActionsDialogFromViewController:r18 symbolName:@"photo.on.rectangle" title:@"管理相册照片" message:0 actions:r23];
    goto label_0x162140;

label_0x16210c: ;
    r34 = [(id)r31 onTapPhotos];
    if (!r34) goto label_0x162144;
    r35 = [(id)r31 onTapPhotos];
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
    r1 = [self onTapPhotos];
    if (!r1) goto label_0x1621cc;
    r2 = [self onTapPhotos];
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

// [0x162494..0x1624f8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
