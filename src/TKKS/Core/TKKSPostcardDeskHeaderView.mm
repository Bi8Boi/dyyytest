// ============================================================================
//  TKKSPostcardDeskHeaderView.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSPostcardDeskHeaderView : UIView
//  Layout    : Binary Class @ 0x882a50 | Instance Size: 112 bytes
//  Members   : 13 ivars, 13 properties, 34 methods, 1 helper/hook funcs
//  Class Refs: NSDate, NSDateFormatter, NSLocale, NSString, TKKSConfig, TKKSGlassCardView, TKKSImageLoader, UIAction (+8 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x14a4d8..0x14a540]
DYVal hook_or_fn_0x14a4d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = hook_or_fn_0x1458d4(arg0, arg1, arg2, arg3);
    r2 = [(id)*(arg0 + 0x28) onSelectChatItem];
    if (!r2) goto label_0x14a538;
    r3 = [(id)*(arg0 + 0x28) onSelectChatItem];
    return (r3[0x10])(r3, arg0[0x20], arg2, arg3);
    return *(arg0 + 0x28);

label_0x14a538: ;
    return v0;
}

#pragma mark - @implementation TKKSPostcardDeskHeaderView

@implementation TKKSPostcardDeskHeaderView

// [0x14906c..0x1490a4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x149098;
    r2 = [(id)r1 setupUI];
    r3 = [(id)r1 reloadFromConfig];

label_0x149098: ;
    return r1;
}

// [0x1490a4..0x149520]
- (void)setupUI {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72;
    DYVal v3, v4, v5;
    r1 = [UIColor clearColor];
    r2 = [self setBackgroundColor:r1];
    r3 = [[TKKSGlassCardView alloc] initWithCornerRadius:r1 tintAlpha:v3];
    self->_postcardView = r3;
    r4 = [self->_postcardView setCardMaterialKey:@"card_postcard_l"];
    r5 = [self->_postcardView setInteractiveGlass:1];
    r6 = [self addSubview:self->_postcardView];
    r7 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleCyclePostcard)];
    r8 = [self->_postcardView contentView];
    r9 = [(id)r8 addGestureRecognizer:r7];
    r10 = [[UIImageView alloc] init];
    self->_postcardImageView = r10;
    r11 = [self->_postcardImageView setUserInteractionEnabled:1];
    r12 = [self->_postcardImageView setContentMode:2];
    r13 = [self->_postcardImageView setClipsToBounds:1];
    r14 = [self->_postcardImageView layer];
    r15 = [(id)r14 setCornerRadius:13];
    r16 = [self->_postcardImageView layer];
    r17 = [(id)r16 setCornerCurve:(*kCACornerCurveContinuous)];
    r18 = [self->_postcardView contentView];
    r19 = [(id)r18 addSubview:self->_postcardImageView];
    r20 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleLongPressPostcard:)];
    r21 = [self->_postcardImageView addGestureRecognizer:r20];
    r22 = [[UILabel alloc] init];
    self->_stampLabel = r22;
    r23 = [UIFont monospacedSystemFontOfSize:r20 weight:@selector(handleLongPressPostcard:)];
    r24 = [self->_stampLabel setFont:r23];
    r25 = [UIColor colorWithRed:r23 green:@selector(handleLongPressPostcard:) blue:v4 alpha:v5];
    r26 = [self->_stampLabel setTextColor:r25];
    r27 = [UIColor colorWithWhite:r25 alpha:@selector(handleLongPressPostcard:)];
    r28 = [self->_stampLabel setBackgroundColor:r27];
    r29 = [self->_stampLabel setTextAlignment:1];
    r30 = [self->_stampLabel layer];
    r31 = [(id)r30 setCornerRadius:5];
    r32 = [self->_stampLabel layer];
    r33 = [(id)r32 setBorderWidth:0.8];
    r34 = [UIColor colorWithRed:1 green:@selector(handleLongPressPostcard:) blue:v4 alpha:v5];
    r35 = [(id)r34 CGColor];
    r36 = [self->_stampLabel layer];
    r37 = [(id)r36 setBorderColor:r35];
    r38 = [self->_stampLabel setClipsToBounds:1];
    r39 = [self->_postcardImageView addSubview:self->_stampLabel];
    r40 = [[UILabel alloc] init];
    self->_postcardCaptionLabel = r40;
    r41 = [UIFont italicSystemFontOfSize:self->_stampLabel];
    r42 = [self->_postcardCaptionLabel setFont:r41];
    r43 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r44 = [self->_postcardCaptionLabel setTextColor:r43];
    r45 = [self->_postcardView contentView];
    r46 = [(id)r45 addSubview:self->_postcardCaptionLabel];
    r47 = [[UILabel alloc] init];
    self->_postcardHintLabel = r47;
    r48 = [self->_postcardHintLabel setText:@"轻点切图 · 长按传图"];
    r49 = [UIFont systemFontOfSize:@"轻点切图 · 长按传图" weight:@selector(handleLongPressPostcard:)];
    r50 = [self->_postcardHintLabel setFont:r49];
    r51 = [UIColor colorWithDynamicProvider:__global_block_0x13e67c];
    r52 = [self->_postcardHintLabel setTextColor:r51];
    r53 = [self->_postcardHintLabel setTextAlignment:2];
    r54 = [self->_postcardView contentView];
    r55 = [(id)r54 addSubview:self->_postcardHintLabel];
    r56 = [[TKKSGlassCardView alloc] initWithCornerRadius:self->_postcardHintLabel tintAlpha:@selector(handleLongPressPostcard:)];
    self->_noteCardView = r56;
    r57 = [self->_noteCardView setCardMaterialKey:@"card_postcard_r"];
    r58 = [self->_noteCardView setInteractiveGlass:0];
    r59 = [self addSubview:self->_noteCardView];
    r60 = [[UILabel alloc] init];
    self->_noteTitleLabel = r60;
    r61 = [self->_noteTitleLabel setText:@"✦ 在线与未读"];
    r62 = [UIFont systemFontOfSize:@"✦ 在线与未读" weight:@selector(handleLongPressPostcard:)];
    r63 = [self->_noteTitleLabel setFont:r62];
    r64 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r65 = [self->_noteTitleLabel setTextColor:r64];
    r66 = [self->_noteCardView contentView];
    r67 = [(id)r66 addSubview:self->_noteTitleLabel];
    r68 = [[UIView alloc] init];
    self->_noteRowsHost = r68;
    r69 = [UIColor clearColor];
    r70 = [self->_noteRowsHost setBackgroundColor:r69];
    r71 = [self->_noteCardView contentView];
    r72 = [(id)r71 addSubview:self->_noteRowsHost];
    return;
}

// [0x149520..0x14962c]
- (void)handleCyclePostcard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x8;
    DYVal v6;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 piecesImagesForScope:@"postcard"];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x1495e8;

label_0x14956c: ;
    r4 = [self->_photoDeck count];
    if (!r4) goto label_0x1495e0;
    r5 = hook_or_fn_0x1458d4(r4);
    r6 = [self->_photoDeck count];
    self->_photoIdx = self->_photoIdx;
    r7 = [UIView transitionWithView:self->_postcardImageView duration:0x500000 options:&local_0x8 animations:0 completion:v6];

label_0x1495e0: ;
    return;

label_0x1495e8: ;
    r8 = [self onTapPickPhoto];
    if (!r8) goto label_0x14956c;
    r9 = hook_or_fn_0x1458d4(0);
    r10 = [self onTapPickPhoto];
    (r10[0x10])(r10);
    return;
    return;
}

// [0x14962c..0x1496f8]
- (void)handleLongPressPostcard:(id)handleLongPressPostcard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x0, local_0x28;
    DYVal v30;
    r1 = [handleLongPressPostcard state];
    if (r1 != 1) goto label_0x1496d8;
    r2 = hook_or_fn_0x1458d4(r1, v30, handleLongPressPostcard);
    *&local_0x28 = /* weak */ self;
    r3 = [self postcardImageView];
    r4 = [self postcardView];
    r5 = [self photoIdx];
    r6 = [self onTapPickPhoto];
    r7 = hook_or_fn_0x1459d4(((r3 == 0) ? self : r3), r4, @"postcard", r5);
    return;
    goto label_0x1496f0;
    r8 = __Unwind_Resume((&local_0x0 + 0x20), r4, @"postcard", r5);

label_0x1496d8: ;
label_0x1496f0: ;
    return;
}

// [0x1496f8..0x149868]
- (void)reloadFromConfig {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal v2, v30;
    r1 = [TKKSConfig shared];
    r2 = hook_or_fn_0x1458fc(@"postcard", v30);
    self->_photoDeck = r2;
    r3 = [self->_photoDeck count];
    self->_photoIdx = v2;
    r4 = [self->_photoDeck objectAtIndexedSubscript:v2];
    r5 = [self->_postcardImageView setImage:r4];
    r6 = [[NSDateFormatter alloc] init];
    r7 = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    r8 = [(id)r6 setLocale:r7];
    r9 = [(id)r6 setDateFormat:@"MMM dd"];
    r10 = [NSDate date];
    r11 = [(id)r6 stringFromDate:r10];
    r12 = [(id)r11 uppercaseString];
    r13 = [self->_stampLabel setText:r12];
    r14 = [(id)r1 piecesTitle];
    r15 = [(id)r14 length];
    if (!r15) goto label_0x149834;
    r16 = [(id)r1 piecesTitle];
    goto label_0x14983c;

label_0x149834: ;

label_0x14983c: ;
    r17 = [self->_postcardCaptionLabel setText:@"Pieces"];
    if (!r15) goto label_0x149850;
    r18 = [self setNeedsLayout];
    return;

label_0x149850: ;
    return;
}

// [0x149868..0x149e38]
- (void)updateWithChats:(id)chats {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87;
    DYVal local_0x28, local_0x58, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v0, v1, v3, v4, v5, v8, v9;
    r1 = hook_or_fn_0x145598(chats, 3, chats);
    r2 = [self->_noteRowsHost subviews];
    r3 = [(id)r2 copy];
    r4 = [(id)r3 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r4) goto label_0x149910;

label_0x1498dc: ;
    if ((*v8) == (*0)) goto label_0x1498ec;
    r5 = DY_SDK_CALL(objc_enumerationMutation, r3);

label_0x1498ec: ;
    r6 = [v8[0] removeFromSuperview];
    if ((0 + 1) < r4) goto label_0x1498e0;
    r7 = [(id)r3 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r7) goto label_0x1498dc;
    *&local_0x58 = /* weak */ v1;
    r8 = [(id)r1 count];
    if (0 >= r8) goto label_0x149dc8;
    r9 = [(id)r1 objectAtIndexedSubscript:0];
    r10 = [[UIControl alloc] init];
    r11 = [UIAction actionWithHandler:&local_0x28];
    r12 = [(id)r10 addAction:r11 forControlEvents:64];
    r13 = [[UIImageView alloc] init];
    r14 = [(id)r13 setTag:501];
    r15 = [(id)r13 setContentMode:2];
    r16 = [(id)r13 setClipsToBounds:1];
    r17 = [(id)r13 layer];
    r18 = [(id)r17 setCornerRadius:13];
    r19 = [(id)r13 layer];
    r20 = [(id)r19 setBorderWidth:1];
    r21 = [UIColor colorWithWhite:1 alpha:64];
    r22 = [(id)r21 CGColor];
    r23 = [(id)r13 layer];
    r24 = [(id)r23 setBorderColor:r22];
    r25 = [(id)r13 setUserInteractionEnabled:0];
    r26 = [TKKSImageLoader shared];
    r27 = [(id)r9 avatarURL];
    r28 = [(id)r9 placeholderAvatar];
    r29 = [(id)r9 title];
    r30 = [(id)r26 loadURL:r27 placeholder:r28 title:r29 intoImageView:r13];
    r31 = [(id)r10 addSubview:r13];
    r32 = [[UILabel alloc] init];
    r33 = [(id)r32 setTag:502];
    r34 = [(id)r9 title];
    r35 = [(id)r32 setText:r34];
    r36 = [UIFont systemFontOfSize:r34 weight:r28];
    r37 = [(id)r32 setFont:r36];
    r38 = [UIColor colorWithDynamicProvider:__global_block_0x13e4fc];
    r39 = [(id)r32 setTextColor:r38];
    r40 = [(id)r32 setUserInteractionEnabled:0];
    r41 = [(id)r10 addSubview:r32];
    r42 = [(id)r9 unreadCount];
    if (r42 < 1) goto label_0x149b6c;
    r43 = [(id)r9 isMuted];
    if (!(r43 & 1)) goto label_0x149c38;

label_0x149b6c: ;
    r44 = [[UILabel alloc] init];
    r45 = [(id)r44 setTag:504];
    r46 = [(id)r9 isPinned];
    r47 = [(id)r44 setText:((r46 != 0) ? @"置顶" : @"活跃")];
    r48 = [UIFont systemFontOfSize:((r46 != 0) ? @"置顶" : @"活跃") weight:v3];
    r49 = [(id)r44 setFont:r48];
    r50 = [UIColor colorWithDynamicProvider:__global_block_0x13e5bc];
    r51 = [(id)r44 setTextColor:r50];
    r52 = [UIColor colorWithDynamicProvider:__global_block_0x146344];
    r53 = [(id)r44 setBackgroundColor:r52];
    r54 = [(id)r44 setTextAlignment:1];
    r55 = [(id)r44 layer];
    r56 = [(id)r55 setCornerRadius:8];
    r57 = [(id)r44 setClipsToBounds:1];
    r58 = [(id)r44 setUserInteractionEnabled:0];
    r59 = [(id)r10 addSubview:r44];
    goto label_0x149d3c;

label_0x149c38: ;
    r60 = [[UILabel alloc] init];
    r61 = [(id)r60 setTag:503];
    r62 = [(id)r9 unreadCount];
    if (r62 > 0x63) goto label_0x149c98;
    r63 = [(id)r9 unreadCount];
    r64 = [NSString stringWithFormat:@"%ld"];
    r65 = [(id)r60 setText:r64];
    if (r62 > 0x63) goto label_0x149ca8;
    r66 = [UIFont monospacedDigitSystemFontOfSize:r64 weight:v3];
    r67 = [(id)r60 setFont:r66];
    r68 = [UIColor whiteColor];
    r69 = [(id)r60 setTextColor:r68];
    r70 = [UIColor colorWithRed:r68 green:v3 blue:v4 alpha:v5];
    r71 = [(id)r60 setBackgroundColor:r70];
    r72 = [(id)r60 setTextAlignment:1];
    r73 = [(id)r60 layer];
    r74 = [(id)r73 setCornerRadius:8.5];
    r75 = [(id)r60 setClipsToBounds:1];
    r76 = [(id)r60 setUserInteractionEnabled:0];
    r77 = [(id)r10 addSubview:r60];
    r78 = [(id)r1 count];
    if (0 >= (r78 - 1)) goto label_0x149d98;
    r79 = [[UIView alloc] init];
    r80 = [(id)r79 setTag:505];
    r81 = [UIColor colorWithDynamicProvider:__global_block_0x146344];
    r82 = [(id)r79 setBackgroundColor:r81];
    r83 = [(id)r79 setUserInteractionEnabled:0];
    r84 = [(id)r10 addSubview:r79];

label_0x149d98: ;
    r85 = [v8[v9] addSubview:r10];
    goto label_0x149954;

label_0x149dc8: ;
    r86 = [(id)v0 setNeedsLayout];
    if ((*stack_chk_guard) != v8) goto label_0x149dec;
    return;

label_0x149dec: ;
    goto label_0x149dfc;
    goto label_0x149dfc;
    goto label_0x149dfc;

label_0x149dfc: ;
    goto label_0x149e28;
    goto label_0x149e28;
    goto label_0x149e20;
    goto label_0x149e20;
    goto label_0x149e20;
    goto label_0x149e20;

label_0x149e20: ;
    goto label_0x149e34;
    r87 = __Unwind_Resume(&local_0x58);

label_0x1498e0: ;
label_0x149910: ;
label_0x149954: ;
label_0x149c98: ;
label_0x149ca8: ;
label_0x149d3c: ;
label_0x149e28: ;
label_0x149e34: ;
    return;
}

// [0x149e38..0x14a22c]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x80;
    double d0 = 0.0, d1 = 0.0, d10 = 0.0, d12 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self bounds];
    if ((d2 + -32) > 60) goto label_0x14a210;
    r4 = [self->_postcardView setTransform:&local_0x80];
    r5 = [self->_postcardView setFrame:CGRectMake(16, 10, d2, d3)];
    r6 = [self->_postcardImageView setFrame:CGRectMake(8, 8, (d10 + -16), ((d3 + -20) + -40))];
    r7 = [self->_postcardImageView bounds];
    r8 = [self->_stampLabel setFrame:CGRectMake(((d10 + -16) + -54), 7, 47, 18)];
    r9 = [self->_postcardCaptionLabel setFrame:CGRectMake(10, ((d3 + -20) + -27), (d10 + -64), 18)];
    r10 = [self->_postcardHintLabel setFrame:CGRectMake((d10 + -54), ((d3 + -20) + -26), 44, 16)];
    r11 = DY_SDK_CALL(CGAffineTransformMakeRotation, r10, @selector(layoutSubviews), &local_0x80);
    r12 = [self->_postcardView setTransform:&local_0x80];
    r13 = [self->_noteCardView setTransform:&local_0x80];
    r14 = [self->_noteCardView setFrame:CGRectMake(((d10 + 16) + 12), 12, 44, ((d3 + -20) + -4))];
    r15 = [self->_noteTitleLabel setFrame:CGRectMake(12, 12, ((((d2 + -32) + -12) - d10) + -24), 16)];
    r16 = [self->_noteRowsHost setFrame:CGRectMake(10, 32, ((((d2 + -32) + -12) - d10) + -20), ((d3 + -20) + -44))];
    r17 = [self->_noteRowsHost subviews];
    r18 = [(id)r17 count];
    if (!r18) goto label_0x14a02c;
    r19 = [self->_noteRowsHost bounds];
    r20 = [(id)r17 count];
    goto label_0x14a030;
    r21 = [self->_noteRowsHost bounds];
    r22 = [(id)r17 count];
    if (0 >= r22) goto label_0x14a1e8;
    r23 = [(id)r17 objectAtIndexedSubscript:0];
    r24 = [(id)r23 setFrame:CGRectMake(0.0, (36 * -36), ((((d2 + -32) + -12) - d10) + -20), ((d3 + -20) + -44))];
    r25 = [(id)r23 viewWithTag:501];
    r26 = [(id)r25 setFrame:CGRectMake(2, (36 * -36), 26, 26)];
    r27 = [(id)r23 viewWithTag:503];
    r28 = [(id)r23 viewWithTag:504];
    if (!r27) goto label_0x14a150;
    r29 = [(id)r27 sizeThatFits:504];
    r30 = [(id)r27 setFrame:CGRectMake((((((d2 + -32) + -12) - d10) - -16) + -2), -2, 26, 17)];
    goto label_0x14a178;

label_0x14a150: ;
    if (!r28) goto label_0x14a170;
    r31 = [(id)r28 setFrame:CGRectMake(d0, d1, d2, 16)];
    goto label_0x14a174;

label_0x14a170: ;

label_0x14a174: ;

label_0x14a178: ;
    r32 = [(id)r23 viewWithTag:502];
    r33 = [(id)r32 setFrame:CGRectMake((d12 - d0), 0.0, d2, d3)];
    r34 = [(id)r23 viewWithTag:505];
    r35 = [(id)r34 setFrame:CGRectMake((d12 - d0), 0.0, d2, 0.5)];
    goto label_0x14a088;

label_0x14a1e8: ;
    r36 = DY_SDK_CALL(CGAffineTransformMakeRotation);
    r37 = [self->_noteCardView setTransform:&local_0x80];

label_0x14a210: ;
    return;

label_0x14a02c: ;
label_0x14a030: ;
label_0x14a088: ;
    return;
}

// [0x14a22c..0x14a238]
- (id /* block */)onSelectChatItem {
    return self->_onSelectChatItem;
}

// [0x14a238..0x14a244]
- (void)setOnSelectChatItem:(id /* block */)onSelectChatItem {
    self->_onSelectChatItem = onSelectChatItem;
    return;
}

// [0x14a244..0x14a250]
- (id /* block */)onTapPickPhoto {
    return self->_onTapPickPhoto;
}

// [0x14a250..0x14a25c]
- (void)setOnTapPickPhoto:(id /* block */)onTapPickPhoto {
    self->_onTapPickPhoto = onTapPickPhoto;
    return;
}

// [0x14a25c..0x14a268]
- (id /* block */)onTapOpenSettings {
    return self->_onTapOpenSettings;
}

// [0x14a268..0x14a274]
- (void)setOnTapOpenSettings:(id /* block */)onTapOpenSettings {
    self->_onTapOpenSettings = onTapOpenSettings;
    return;
}

// [0x14a274..0x14a280]
- (id)postcardView {
    return self->_postcardView;
}

// [0x14a280..0x14a2ac]
- (void)setPostcardView:(id)postcardView {
    self->_postcardView = postcardView;
    return;
}

// [0x14a2ac..0x14a2b8]
- (id)postcardImageView {
    return self->_postcardImageView;
}

// [0x14a2b8..0x14a2e4]
- (void)setPostcardImageView:(id)postcardImageView {
    self->_postcardImageView = postcardImageView;
    return;
}

// [0x14a2e4..0x14a2f0]
- (id)stampLabel {
    return self->_stampLabel;
}

// [0x14a2f0..0x14a31c]
- (void)setStampLabel:(id)stampLabel {
    self->_stampLabel = stampLabel;
    return;
}

// [0x14a31c..0x14a328]
- (id)postcardCaptionLabel {
    return self->_postcardCaptionLabel;
}

// [0x14a328..0x14a354]
- (void)setPostcardCaptionLabel:(id)postcardCaptionLabel {
    self->_postcardCaptionLabel = postcardCaptionLabel;
    return;
}

// [0x14a354..0x14a360]
- (id)postcardHintLabel {
    return self->_postcardHintLabel;
}

// [0x14a360..0x14a38c]
- (void)setPostcardHintLabel:(id)postcardHintLabel {
    self->_postcardHintLabel = postcardHintLabel;
    return;
}

// [0x14a38c..0x14a398]
- (id)photoDeck {
    return self->_photoDeck;
}

// [0x14a398..0x14a3c4]
- (void)setPhotoDeck:(id)photoDeck {
    self->_photoDeck = photoDeck;
    return;
}

// [0x14a3c4..0x14a3d0]
- (NSUInteger)photoIdx {
    return self->_photoIdx;
}

// [0x14a3d0..0x14a3dc]
- (void)setPhotoIdx:(NSUInteger)photoIdx {
    self->_photoIdx = photoIdx;
    return;
}

// [0x14a3dc..0x14a3e8]
- (id)noteCardView {
    return self->_noteCardView;
}

// [0x14a3e8..0x14a414]
- (void)setNoteCardView:(id)noteCardView {
    self->_noteCardView = noteCardView;
    return;
}

// [0x14a414..0x14a420]
- (id)noteTitleLabel {
    return self->_noteTitleLabel;
}

// [0x14a420..0x14a44c]
- (void)setNoteTitleLabel:(id)noteTitleLabel {
    self->_noteTitleLabel = noteTitleLabel;
    return;
}

// [0x14a44c..0x14a458]
- (id)noteRowsHost {
    return self->_noteRowsHost;
}

// [0x14a458..0x14a484]
- (void)setNoteRowsHost:(id)noteRowsHost {
    self->_noteRowsHost = noteRowsHost;
    return;
}

// [0x14a484..0x14a4d8]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
