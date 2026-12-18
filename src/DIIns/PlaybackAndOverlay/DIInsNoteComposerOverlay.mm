// ============================================================================
//  DIInsNoteComposerOverlay.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsNoteComposerOverlay : UIView <UITextViewDelegate>
//  Layout    : Binary Class @ 0x888428 | Instance Size: 168 bytes
//  Members   : 20 ivars, 24 properties, 59 methods, 14 helper/hook funcs
//  Pref Keys : DYInsStyleProfileNoteAud, DYInsStyleProfileNoteLoc, DYInsStyleProfileNoteMusic, DYInsStyleProfileNoteStyle, DYInsStyleProfileNoteText
//  Class Refs: DIInsIconicNoteBubbleView, NSCharacterSet, NSDictionary, NSMutableArray, NSNotificationCenter, NSString, NSUserDefaults, UIAlertAction (+14 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x42a658..0x42a680]
DYVal hook_or_fn_0x42a658(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:0.0];
    r2 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r1, arg1, arg2, arg3);
    r3 = [arg0[0x20] setTransform:&local_0x0];
    return r3;
}

// [0x42a680..0x42a6c8]
DYVal hook_or_fn_0x42a680(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0;
    r1 = [arg0[0x20] removeFromSuperview];
    if (g_data_0x88bc98 != arg0[0x20]) goto label_0x42a6ac;
    g_data_0x88bc98 = 0;

label_0x42a6ac: ;
    if (!arg0[0x28]) goto label_0x42a6c0;
    return (arg0[0x28][0x10])(arg0[0x28], arg0[0x28][0x10]);

label_0x42a6c0: ;
    return v0;
}

// [0x42a6c8..0x42a6ec]
DYVal hook_or_fn_0x42a6c8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] setAlpha:1];
    r2 = [arg0[0x20] setTransform:&local_0x0];
    return r2;
}

// [0x42a6ec..0x42a718]
DYVal hook_or_fn_0x42a6ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] textView];
    r2 = [(id)r1 becomeFirstResponder];
    return r1;
}

// [0x42a718..0x42a730]
DYVal hook_or_fn_0x42a718(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x42a72c;
    return (arg0[0x20][0x10])(arg0[0x20], 1, arg0[0x20][0x10], arg3);

label_0x42a72c: ;
    return v0;
}

// [0x42a730..0x42a764]
DYVal hook_or_fn_0x42a730(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    if (!arg0[0x28]) goto label_0x42a74c;
    return (arg0[0x28][0x10])(arg0[0x28], 0, arg2, arg3);

label_0x42a74c: ;
    return hook_or_fn_0x42711c(arg0[0x20], @"便签已分享");
}

// [0x42a764..0x42a7a4]
DYVal hook_or_fn_0x42a764(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) setLocationText:arg1];
    r2 = [(id)*(arg0 + 0x20) applyThemeAndState];
    return *(arg0 + 0x20);
}

// [0x42a7a4..0x42a7e4]
DYVal hook_or_fn_0x42a7a4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [(id)*(arg0 + 0x20) setMusicText:arg1];
    r2 = [(id)*(arg0 + 0x20) applyThemeAndState];
    return *(arg0 + 0x20);
}

// [0x42a7e4..0x42a818]
DYVal hook_or_fn_0x42a7e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [(id)arg1 setPlaceholder:arg0[0x20]];
    r2 = [(id)arg1 setText:arg0[0x28]];
    r3 = [(id)arg1 setClearButtonMode:1];
    return arg1;
}

// [0x42a818..0x42a834]
DYVal hook_or_fn_0x42a818(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v0;
    if (!arg0[0x20]) goto label_0x42a830;
    return (arg0[0x20][0x10])(arg0[0x20], @"", arg0[0x20][0x10], arg3);

label_0x42a830: ;
    return v0;
}

// [0x42a834..0x42a8d0] // Refs: NSCharacterSet
DYVal hook_or_fn_0x42a834(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = [arg0[0x20] textFields];
    r2 = [(id)r1 firstObject];
    r3 = [(id)r2 text];
    r4 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r5 = [(id)r3 stringByTrimmingCharactersInSet:r4];
    if (!arg0[0x28]) goto label_0x42a8c4;
    return (arg0[0x28][0x10])(arg0[0x28], ((r5 == 0) ? @"" : r5), r4, arg3);

label_0x42a8c4: ;
    return r5;
}

// [0x42a8d0..0x42a900]
DYVal hook_or_fn_0x42a8d0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x0;
    r1 = [arg0[0x20] bubbleBg];
    r2 = [(id)r1 setTransform:&local_0x0];
    return r1;
}

// [0x42a900..0x42a9d8] // Refs: UIGraphicsImageRenderer, UIGraphicsImageRendererFormat, UIScreen
DYVal hook_or_fn_0x42a900(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    DYVal local_0x8;
    DYVal v30;
    r1 = [UIGraphicsImageRendererFormat preferredFormat];
    r2 = UIScreen.mainScreen;
    r3 = [(id)r2 scale];
    r4 = [(id)r1 setScale:v30];
    r5 = [(id)r1 setOpaque:0];
    r6 = [[UIGraphicsImageRenderer alloc] initWithSize:r1 format:arg3];
    r7 = [(id)r6 imageWithActions:&local_0x8];
    return r7;
}

// [0x42a9d8..0x42ad08] // Refs: UIColor
DYVal hook_or_fn_0x42a9d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0, v2, v3, v30, v4, v5;
    if (!(arg1 & 1)) goto label_0x42aa64;
    r1 = [UIColor colorWithRed:arg2 green:arg3 blue:v4 alpha:v30];
    r2 = [UIColor whiteColor];
    r3 = [UIColor colorWithWhite:arg2 alpha:arg3];
    goto label_0x42aad0;

label_0x42aa64: ;
    r4 = [(id)v0 whiteColor];
    r5 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r6 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];

label_0x42aad0: ;
    if (arg0 == 3) goto label_0x42ab34;
    if (arg0 == 2) goto label_0x42ab10;
    if (arg0 != 1) goto label_0x42acdc;
    if (!arg1) goto label_0x42ac40;
    goto label_0x42ac58;

label_0x42ab10: ;
    if (!arg1) goto label_0x42ab58;
    goto label_0x42ab6c;

label_0x42ab34: ;
    if (!arg1) goto label_0x42abcc;
    goto label_0x42abe0;

label_0x42ab58: ;

label_0x42ab6c: ;
    r7 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    if (!(arg1 & 1)) goto label_0x42aba8;
    goto label_0x42ac90;

label_0x42aba8: ;
    goto label_0x42acb8;

label_0x42abcc: ;

label_0x42abe0: ;
    r8 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    if (!(arg1 & 1)) goto label_0x42ac20;
    goto label_0x42acb8;

label_0x42ac20: ;
    goto label_0x42acb8;

label_0x42ac40: ;

label_0x42ac58: ;
    r9 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    if (!(arg1 & 1)) goto label_0x42ac98;

label_0x42ac90: ;
    goto label_0x42acb8;

label_0x42ac98: ;

label_0x42acb8: ;
    r10 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    *arg2 = r9;
    *arg3 = r10;
    *v4 = v0;
    return r9;

label_0x42acdc: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsNoteComposerOverlay

@implementation DIInsNoteComposerOverlay

// [0x427fa0..0x42880c]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112;
    DYVal r113, r114, r115, r116, r117, r118, r119, r120, r121, r122, r123, r124, r125, r126, r127, r128;
    DYVal r129, r130, r131, r132, r133, r134, r135, r136, r137, r138, r139, r140, r141, r142, r143;
    DYVal local_0x0;
    DYVal v5;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x4287f0;
    r2 = [(id)r1 setAutoresizingMask:18];
    r3 = [UIColor colorWithDynamicProvider:__global_block_0x42b190];
    r4 = [(id)r1 setBackgroundColor:r3];
    r5 = [UIButton buttonWithType:0];
    r1->_closeBtn = r5;
    r6 = [r1->_closeBtn layer];
    r7 = [(id)r6 setCornerRadius:22];
    r8 = [r1->_closeBtn layer];
    r9 = [(id)r8 setBorderWidth:0.6];
    r10 = [UIColor blackColor];
    r11 = [(id)r10 CGColor];
    r12 = [r1->_closeBtn layer];
    r13 = [(id)r12 setShadowColor:r11];
    r14 = [r1->_closeBtn layer];
    r15 = [(id)r14 setShadowOpacity:r11];
    r16 = [r1->_closeBtn layer];
    r17 = [(id)r16 setShadowRadius:r11];
    r18 = [r1->_closeBtn layer];
    r19 = [(id)r18 setShadowOffset:r11];
    r20 = [r1->_closeBtn addTarget:r1 action:@selector(handleClose) forControlEvents:64];
    r21 = [(id)r1 addSubview:r1->_closeBtn];
    r22 = [UIButton buttonWithType:1];
    r1->_deleteNoteBtn = r22;
    r23 = [r1->_deleteNoteBtn setTitle:@"删除便签" forState:0];
    r24 = [UIColor systemRedColor];
    r25 = [r1->_deleteNoteBtn setTitleColor:r24 forState:0];
    r26 = [UIFont systemFontOfSize:r24 weight:0];
    r27 = [r1->_deleteNoteBtn titleLabel];
    r28 = [(id)r27 setFont:r26];
    r29 = [r1->_deleteNoteBtn addTarget:r1 action:@selector(handleDeleteNote) forControlEvents:64];
    r30 = [(id)r1 addSubview:r1->_deleteNoteBtn];
    r31 = [UIView new];
    r1->_centerStage = r31;
    r32 = [UIColor clearColor];
    r33 = [r1->_centerStage setBackgroundColor:r32];
    r34 = [(id)r1 addSubview:r1->_centerStage];
    r35 = [UIImageView new];
    r1->_avatarView = r35;
    r36 = [r1->_avatarView setContentMode:2];
    r37 = [r1->_avatarView setClipsToBounds:1];
    r38 = [r1->_avatarView layer];
    r39 = [(id)r38 setCornerRadius:48];
    r40 = [r1->_avatarView layer];
    r41 = [(id)r40 setBorderWidth:0.5];
    r42 = [UIColor colorWithWhite:1 alpha:@selector(handleDeleteNote)];
    r43 = [(id)r42 CGColor];
    r44 = [r1->_avatarView layer];
    r45 = [(id)r44 setBorderColor:r43];
    r46 = hook_or_fn_0x445f08(r42, @selector(initWithFrame:), r43, @selector(handleDeleteNote));
    r47 = [r1->_avatarView setImage:r46];
    r48 = [r1->_centerStage addSubview:r1->_avatarView];
    r49 = [UIButton buttonWithType:0];
    r1->_styleBadgeBtn = r49;
    r50 = [r1->_styleBadgeBtn layer];
    r51 = [(id)r50 setCornerRadius:13];
    r52 = [r1->_styleBadgeBtn layer];
    r53 = [(id)r52 setBorderWidth:1];
    r54 = [UIColor clearColor];
    r55 = hook_or_fn_0x42a900(@"palette", r54, 0, @selector(handleDeleteNote));
    r56 = [r1->_styleBadgeBtn setImage:r55 forState:0];
    r57 = [r1->_styleBadgeBtn addTarget:r1 action:@selector(handleCycleStyle) forControlEvents:64];
    r58 = [r1->_centerStage addSubview:r1->_styleBadgeBtn];
    r59 = [[DIInsIconicNoteBubbleView alloc] initWithFrame:CGRectMake(18, 0.22, d2, d3)];
    r1->_bubbleBg = r59;
    r60 = [r1->_bubbleBg setCornerRadiusPt:r1->_styleBadgeBtn];
    r61 = [r1->_centerStage addSubview:r1->_bubbleBg];
    r62 = [UITextView new];
    r1->_textView = r62;
    r63 = [r1->_textView setDelegate:r1];
    r64 = [UIColor clearColor];
    r65 = [r1->_textView setBackgroundColor:r64];
    r66 = [UIFont systemFontOfSize:r64 weight:@selector(handleCycleStyle)];
    r67 = [r1->_textView setFont:r66];
    r68 = [r1->_textView setTextAlignment:1];
    r69 = [UIColor colorWithRed:1 green:@selector(handleCycleStyle) blue:64 alpha:v5];
    r70 = [r1->_textView setTintColor:r69];
    r71 = [r1->_textView setScrollEnabled:0];
    r72 = [r1->_textView setTextContainerInset:0];
    r73 = [r1->_textView textContainer];
    r74 = [(id)r73 setLineFragmentPadding:0];
    r75 = [r1->_bubbleBg addSubview:r1->_textView];
    r76 = [UILabel new];
    r1->_placeholderLabel = r76;
    r77 = [UIFont systemFontOfSize:r1->_textView weight:@selector(handleCycleStyle)];
    r78 = [r1->_placeholderLabel setFont:r77];
    r79 = [r1->_placeholderLabel setTextAlignment:1];
    r80 = [r1->_placeholderLabel setUserInteractionEnabled:0];
    r81 = [r1->_bubbleBg addSubview:r1->_placeholderLabel];
    r82 = [UILabel new];
    r1->_attachPreviewLabel = r82;
    r83 = [UIFont systemFontOfSize:r1->_placeholderLabel weight:@selector(handleCycleStyle)];
    r84 = [r1->_attachPreviewLabel setFont:r83];
    r85 = [r1->_attachPreviewLabel setTextAlignment:1];
    r86 = [r1->_attachPreviewLabel setLineBreakMode:4];
    r87 = [r1->_attachPreviewLabel setUserInteractionEnabled:0];
    r88 = [r1->_bubbleBg addSubview:r1->_attachPreviewLabel];
    r89 = [UIButton buttonWithType:0];
    r1->_musicBtn = r89;
    r90 = [r1->_musicBtn layer];
    r91 = [(id)r90 setCornerRadius:12];
    r92 = [r1->_musicBtn layer];
    r93 = [(id)r92 setCornerCurve:(*kCACornerCurveContinuous)];
    r94 = [r1->_musicBtn layer];
    r95 = [(id)r94 setBorderWidth:1];
    r96 = [UIColor colorWithRed:(*kCACornerCurveContinuous) green:@selector(handleCycleStyle) blue:64 alpha:v5];
    r97 = hook_or_fn_0x42a900(@"music", r96, (*kCACornerCurveContinuous), @selector(handleCycleStyle));
    r98 = [r1->_musicBtn setImage:r97 forState:0];
    r99 = [r1->_musicBtn addTarget:r1 action:@selector(handleMusicTap) forControlEvents:64];
    r100 = [r1->_centerStage addSubview:r1->_musicBtn];
    r101 = [UIButton buttonWithType:0];
    r1->_locationBtn = r101;
    r102 = [r1->_locationBtn layer];
    r103 = [(id)r102 setCornerRadius:12];
    r104 = [r1->_locationBtn layer];
    r105 = [(id)r104 setCornerCurve:(*kCACornerCurveContinuous)];
    r106 = [r1->_locationBtn layer];
    r107 = [(id)r106 setBorderWidth:1];
    r108 = [UIColor colorWithRed:(*kCACornerCurveContinuous) green:@selector(handleMusicTap) blue:64 alpha:v5];
    r109 = hook_or_fn_0x42a900(@"location", r108, (*kCACornerCurveContinuous), @selector(handleMusicTap));
    r110 = [r1->_locationBtn setImage:r109 forState:0];
    r111 = DY_SDK_CALL(CGAffineTransformMakeRotation, r108, r108, r109, 0);
    r112 = [r1->_locationBtn setTransform:&local_0x0];
    r113 = [r1->_locationBtn addTarget:r1 action:@selector(handleLocationTap) forControlEvents:64];
    r114 = [r1->_centerStage addSubview:r1->_locationBtn];
    r115 = [UIView new];
    r1->_bottomBar = r115;
    r116 = [UIColor clearColor];
    r117 = [r1->_bottomBar setBackgroundColor:r116];
    r118 = [(id)r1 addSubview:r1->_bottomBar];
    r119 = [UIButton buttonWithType:0];
    r1->_audienceBtn = r119;
    r120 = [UIFont systemFontOfSize:0 weight:@selector(handleLocationTap)];
    r121 = [r1->_audienceBtn titleLabel];
    r122 = [(id)r121 setFont:r120];
    r123 = [r1->_audienceBtn setContentHorizontalAlignment:1];
    r124 = [r1->_audienceBtn setImageEdgeInsets:1];
    r125 = [r1->_audienceBtn setTitleEdgeInsets:1];
    r126 = [r1->_audienceBtn addTarget:r1 action:@selector(handleAudienceTap) forControlEvents:64];
    r127 = [r1->_bottomBar addSubview:r1->_audienceBtn];
    r128 = [UIButton buttonWithType:1];
    r1->_shareBtn = r128;
    r129 = [r1->_shareBtn setTitle:@"分享" forState:0];
    r130 = [UIFont systemFontOfSize:@"分享" weight:0];
    r131 = [r1->_shareBtn titleLabel];
    r132 = [(id)r131 setFont:r130];
    r133 = [r1->_shareBtn layer];
    r134 = [(id)r133 setCornerRadius:20];
    r135 = [r1->_shareBtn layer];
    r136 = [(id)r135 setCornerCurve:(*kCACornerCurveContinuous)];
    r137 = [r1->_shareBtn addTarget:r1 action:@selector(handleShareTap) forControlEvents:64];
    r138 = [r1->_bottomBar addSubview:r1->_shareBtn];
    r139 = [[UITapGestureRecognizer alloc] initWithTarget:r1 action:@selector(handleBackgroundTap)];
    r140 = [(id)r139 setCancelsTouchesInView:0];
    r141 = [(id)r1 addGestureRecognizer:r139];
    r142 = NSNotificationCenter.defaultCenter;
    r143 = [(id)r142 addObserver:r1 selector:@selector(handleKeyboard:) name:(*UIKeyboardWillChangeFrameNotification) object:0];

label_0x4287f0: ;
    return r1;
}

// [0x42880c..0x428858]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x428858..0x428884]
- (void)handleBackgroundTap {
    DYVal r1, r2;
    r1 = [self textView];
    r2 = [(id)r1 resignFirstResponder];
    return;
}

// [0x428884..0x42896c]
- (void)handleKeyboard:(id)handleKeyboard {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x8;
    DYVal v3, v30;
    r1 = [handleKeyboard userInfo];
    r2 = [(id)r1 objectForKeyedSubscript:(*UIKeyboardFrameEndUserInfoKey)];
    r3 = [(id)r2 CGRectValue];
    r4 = [handleKeyboard userInfo];
    r5 = [(id)r4 objectForKeyedSubscript:(*UIKeyboardAnimationDurationUserInfoKey)];
    r6 = [(id)r5 doubleValue];
    r7 = [self bounds];
    r8 = DY_SDK_CALL(CGRectGetHeight, r7, v30, (*UIKeyboardAnimationDurationUserInfoKey));
    r9 = DY_SDK_CALL(CGRectGetMinY, r8, v30, (*UIKeyboardAnimationDurationUserInfoKey));
    r10 = [self setKeyboardHeight:(*UIKeyboardAnimationDurationUserInfoKey)];
    r11 = [UIView animateWithDuration:&local_0x8 animations:v3];
    return;
}

// [0x42896c..0x42920c]
- (void)applyThemeAndState {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96;
    DYVal r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111;
    DYVal local_0x30, local_0x38;
    DYVal v0, v2, v3, v4, v5;
    r1 = [self traitCollection];
    r2 = [(id)r1 userInterfaceStyle];
    if (r2 != 2) goto label_0x428a2c;
    r3 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r4 = [UIColor whiteColor];
    r5 = [UIColor colorWithWhite:v2 alpha:v3];
    r6 = [UIColor colorWithWhite:v2 alpha:v3];
    goto label_0x428aa0;

label_0x428a2c: ;
    r7 = [(id)v0 whiteColor];
    r8 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r9 = [UIColor colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r10 = [UIColor whiteColor];

label_0x428aa0: ;
    r11 = [self setBackgroundColor:r7];
    r12 = [self closeBtn];
    r13 = [(id)r12 setBackgroundColor:v0];
    r14 = [(id)r9 CGColor];
    r15 = [self closeBtn];
    r16 = [(id)r15 layer];
    r17 = [(id)r16 setBorderColor:r14];
    r18 = [self closeBtn];
    r19 = hook_or_fn_0x42a900(@"close", r8, r14);
    r20 = [(id)r18 setImage:r19 forState:0];
    r21 = [self styleBadgeBtn];
    r22 = [(id)r21 setBackgroundColor:v0];
    r23 = [(id)r9 CGColor];
    r24 = [self styleBadgeBtn];
    r25 = [(id)r24 layer];
    r26 = [(id)r25 setBorderColor:r23];
    r27 = [self musicText];
    r28 = [(id)r27 length];
    if (!r28) goto label_0x428bdc;
    r29 = [UIColor colorWithRed:r23 green:0 blue:v4 alpha:v5];
    goto label_0x428be0;

label_0x428bdc: ;

label_0x428be0: ;
    r30 = [self musicBtn];
    r31 = [(id)r30 setBackgroundColor:v0];
    if (!r28) goto label_0x428c08;
    r32 = [self musicText];
    r33 = [(id)r32 length];
    if (!r33) goto label_0x428c50;
    r34 = [UIColor colorWithRed:v0 green:v3 blue:v4 alpha:v5];
    goto label_0x428c54;

label_0x428c50: ;
    r35 = [(id)r9 CGColor];
    r36 = [self musicBtn];
    r37 = [(id)r36 layer];
    r38 = [(id)r37 setBorderColor:r35];
    if (!r33) goto label_0x428c94;
    r39 = [self locationText];
    r40 = [(id)r39 length];
    if (!r40) goto label_0x428ce4;
    r41 = [UIColor colorWithRed:r35 green:v3 blue:v4 alpha:v5];
    goto label_0x428ce8;

label_0x428ce4: ;

label_0x428ce8: ;
    r42 = [self locationBtn];
    r43 = [(id)r42 setBackgroundColor:v0];
    if (!r40) goto label_0x428d0c;
    r44 = [self locationText];
    r45 = [(id)r44 length];
    if (!r45) goto label_0x428d54;
    r46 = [UIColor colorWithRed:v0 green:v3 blue:v4 alpha:v5];
    goto label_0x428d58;

label_0x428d54: ;
    r47 = [(id)r9 CGColor];
    r48 = [self locationBtn];
    r49 = [(id)r48 layer];
    r50 = [(id)r49 setBorderColor:r47];
    if (!r45) goto label_0x428d98;

label_0x428d98: ;
    r51 = [self selectedStyle];
    r52 = hook_or_fn_0x42a9d8(r51, (r2 == 2), &local_0x38, &local_0x30);
    r53 = [self bubbleBg];
    r54 = [(id)r53 applyFillColor:0x5c0000 dark:(r2 == 2)];
    r55 = [self textView];
    r56 = [(id)r55 setTextColor:r45];
    r57 = [self placeholderLabel];
    r58 = [(id)r57 setTextColor:r44];
    r59 = [self attachPreviewLabel];
    r60 = [(id)r59 setTextColor:r44];
    r61 = [self audienceIndex];
    r62 = [@[@"与好友分享  ›", @"与挚友分享  ›", @"仅自己可见  ›"] count];
    r63 = [@[@"与好友分享  ›", @"与挚友分享  ›", @"仅自己可见  ›"] objectAtIndexedSubscript:r44];
    r64 = [self audienceBtn];
    r65 = hook_or_fn_0x42a900(@"friends_small", r8, r44, (r2 == 2));
    r66 = [(id)r64 setImage:r65 forState:0];
    r67 = [self audienceBtn];
    r68 = [(id)r67 setTitle:r63 forState:0];
    r69 = [self audienceBtn];
    r70 = [(id)r69 setTitleColor:r8 forState:0];
    r71 = [self textView];
    r72 = [(id)r71 text];
    r73 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r74 = [(id)r72 stringByTrimmingCharactersInSet:r73];
    r75 = [(id)r74 length];
    if (!r75) goto label_0x428f4c;
    goto label_0x428f8c;

label_0x428f4c: ;
    r76 = [self musicText];
    r77 = [(id)r76 length];
    if (!r77) goto label_0x428f6c;
    goto label_0x428f88;

label_0x428f6c: ;
    r78 = [self locationText];
    r79 = [(id)r78 length];

label_0x428f8c: ;
    r80 = [self textView];
    r81 = [(id)r80 text];
    r82 = [(id)r81 length];
    r83 = [self placeholderLabel];
    r84 = [(id)r83 setHidden:(r82 != 0)];
    r85 = [NSMutableArray array];
    r86 = [self musicText];
    r87 = [(id)r86 length];
    if (!r87) goto label_0x429044;
    r88 = [self musicText];
    r89 = [NSString stringWithFormat:@"🎵 %@"];
    r90 = [(id)r85 addObject:r89];

label_0x429044: ;
    r91 = [self locationText];
    r92 = [(id)r91 length];
    if (!r92) goto label_0x42909c;
    r93 = [self locationText];
    r94 = [NSString stringWithFormat:@"📍 %@"];
    r95 = [(id)r85 addObject:r94];

label_0x42909c: ;
    r96 = [(id)r85 componentsJoinedByString:@" · "];
    r97 = [self attachPreviewLabel];
    r98 = [(id)r97 setText:r96];
    r99 = [(id)r85 count];
    r100 = [self attachPreviewLabel];
    r101 = [(id)r100 setHidden:(r99 == 0)];
    r102 = [self shareBtn];
    r103 = [(id)r102 setEnabled:(r79 != 0)];
    if (!(r79 != 0)) goto label_0x429130;
    goto label_0x429144;

label_0x429130: ;

label_0x429144: ;
    r104 = [(id)v0 colorWithRed:v2 green:v3 blue:v4 alpha:v5];
    r105 = [self shareBtn];
    r106 = [(id)r105 setBackgroundColor:r104];
    r107 = [self shareBtn];
    if (!(r79 != 0)) goto label_0x4291a8;
    r108 = [UIColor whiteColor];
    goto label_0x4291c0;

label_0x4291a8: ;
    r109 = [(id)v0 colorWithWhite:v2 alpha:v3];

label_0x4291c0: ;
    r110 = [(id)r107 setTitleColor:v0 forState:0];
    r111 = [self layoutComposer];
    return;

label_0x428c08: ;
label_0x428c54: ;
label_0x428c94: ;
label_0x428d0c: ;
label_0x428d58: ;
label_0x428f88: ;
    return;
}

// [0x42920c..0x429818]
- (void)layoutComposer {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard, v2, v30;
    double d2 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self bounds];
    r2 = DY_SDK_CALL(CGRectGetWidth, r1, v30);
    r3 = [self bounds];
    r4 = DY_SDK_CALL(CGRectGetHeight, r3, v30);
    r5 = [self safeAreaInsets];
    r6 = [self safeAreaInsets];
    r7 = [self closeBtn];
    r8 = [(id)r7 setFrame:CGRectMake(16, 52, 44, d3)];
    r9 = [self deleteNoteBtn];
    r10 = [(id)r9 setFrame:CGRectMake(6, 52, 76, 36)];
    r11 = [self keyboardHeight];
    if (6 <= 0.0) goto label_0x4292c4;
    r12 = [self keyboardHeight];
    goto label_0x4292cc;

label_0x4292c4: ;

label_0x4292cc: ;
    r13 = [self bottomBar];
    r14 = [(id)r13 setFrame:CGRectMake(0.0, -52, d2, 44)];
    r15 = [self audienceBtn];
    r16 = [(id)r15 setFrame:CGRectMake(16, 2, d2, 44)];
    r17 = [self shareBtn];
    r18 = [(id)r17 setFrame:CGRectMake((d8 + -16), 2, 64, 44)];
    r19 = [self centerStage];
    r20 = [(id)r19 setFrame:CGRectMake(0.0, 2, 64, 44)];
    r21 = [self avatarView];
    r22 = [(id)r21 setFrame:CGRectMake((d8 + -96), 0.5, 96, 44)];
    r23 = [self avatarView];
    r24 = [(id)r23 frame];
    r25 = DY_SDK_CALL(CGRectGetMaxX, r24);
    r26 = [self avatarView];
    r27 = [(id)r26 frame];
    r28 = DY_SDK_CALL(CGRectGetMaxY, r27);
    r29 = [self styleBadgeBtn];
    r30 = [(id)r29 setFrame:CGRectMake((d8 + -96), 0.5, 26, 26)];
    r31 = [self textView];
    r32 = [(id)r31 text];
    r33 = [(id)r32 length];
    if (!r33) goto label_0x4294a4;
    r34 = [self textView];
    r35 = [(id)r34 text];
    goto label_0x4294d8;

label_0x4294a4: ;
    r36 = [self placeholderLabel];
    r37 = [(id)r36 text];
    r38 = [self textView];
    r39 = [(id)r38 sizeThatFits:v2];
    r40 = [self textView];
    r41 = [(id)r40 text];
    r42 = [(id)r41 length];
    if (r42) goto label_0x4295a8;
    r43 = [self placeholderLabel];
    r44 = [(id)r43 font];
    r45 = [NSDictionary dictionaryWithObjects:&local_0x10 forKeys:&local_0x8 count:1];
    r46 = [((r37 == 0) ? @"无法决定..." : r37) sizeWithAttributes:r45];

label_0x4295a8: ;
    r47 = [self attachPreviewLabel];
    r48 = [(id)r47 isHidden];
    r49 = [self attachPreviewLabel];
    r50 = [(id)r49 isHidden];
    if ((r50 & 1)) goto label_0x429634;
    r51 = [self attachPreviewLabel];
    r52 = [(id)r51 sizeThatFits:v2];

label_0x429634: ;
    r53 = [self bubbleBg];
    r54 = [(id)r53 setBodyHeight:v2];
    r55 = [self bubbleBg];
    r56 = [(id)r55 setFrame:CGRectMake(16, 1, d2, d3)];
    r57 = [self bubbleBg];
    r58 = [(id)r57 setNeedsLayout];
    r59 = [self textView];
    r60 = [(id)r59 setFrame:CGRectMake(4, 0.0, d2, d3)];
    r61 = [self placeholderLabel];
    r62 = [(id)r61 setFrame:CGRectMake(12, 0.0, d2, 22)];
    r63 = [self attachPreviewLabel];
    r64 = [(id)r63 setFrame:CGRectMake(12, 0.0, d2, 16)];
    r65 = [self avatarView];
    r66 = [(id)r65 frame];
    r67 = DY_SDK_CALL(CGRectGetMaxY, r66);
    r68 = [self musicBtn];
    r69 = [(id)r68 setFrame:CGRectMake((d8 + -88), 0.0, d2, 28)];
    r70 = [self locationBtn];
    r71 = [(id)r70 setCenter:v2];
    r72 = [self locationBtn];
    r73 = [(id)r72 setBounds:v2];
    if ((*stack_chk_guard) != (*stack_chk_guard)) goto label_0x429814;
    return;

label_0x429814: ;

label_0x4294d8: ;
    return;
}

// [0x429818..0x429848]
- (void)layoutSubviews {
    DYVal r1, r2;
    r1 = [super layoutSubviews];
    r2 = [self layoutComposer];
    return;
}

// [0x429848..0x4298c4]
- (void)textViewDidChange:(id)textViewDidChange {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [textViewDidChange text];
    r2 = [(id)r1 length];
    if (r2 < 61) goto label_0x4298b0;
    r3 = [textViewDidChange text];
    r4 = [(id)r3 substringToIndex:60];
    r5 = [textViewDidChange setText:r4];

label_0x4298b0: ;
    r6 = [self applyThemeAndState];
    return;
}

// [0x4298c4..0x429984]
- (void)handleCycleStyle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x30, local_0x8;
    DYVal v5, v6, v7;
    r1 = hook_or_fn_0x45c5d0(self);
    if (!r1) goto label_0x4298ec;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r3 = [(id)r2 impactOccurred];
    r4 = [self selectedStyle];
    r5 = [self setSelectedStyle:((r4 + 1) - (4 << 2))];
    r6 = [self applyThemeAndState];
    r7 = DY_SDK_CALL(CGAffineTransformMakeScale, r6, ((r4 + 1) - (4 << 2)));
    r8 = [self bubbleBg];
    r9 = [(id)r8 setTransform:&local_0x30];
    r10 = [UIView animateWithDuration:0 delay:&local_0x8 usingSpringWithDamping:0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];
    return;

label_0x4298ec: ;
    return;
}

// [0x429984..0x4299dc]
- (void)handleAudienceTap {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x45c5d0(self);
    if (!r1) goto label_0x4299ac;
    r2 = [UISelectionFeedbackGenerator new];
    r3 = [(id)r2 selectionChanged];
    r4 = [self audienceIndex];
    r5 = [self setAudienceIndex:((r4 + 1) - (3 + (3 << 1)))];
    [self applyThemeAndState];
    return;

label_0x4299ac: ;
    return;
}

// [0x4299dc..0x429b70]
- (void)presentPromptWithTitle:(id)title placeholder:(id)placeholder current:(id)current completion:(id /* block */)completion {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x38, local_0x60, local_0x8;
    r1 = [(id)g_data_0x88fef8 ownerVC];
    if (!r1) goto label_0x429b54;
    r2 = [self textView];
    r3 = [(id)r2 resignFirstResponder];
    r4 = [UIAlertController alertControllerWithTitle:title message:0 preferredStyle:1];
    r5 = [(id)r4 addTextFieldWithConfigurationHandler:&local_0x60];
    r6 = [UIAlertAction actionWithTitle:@"清除" style:2 handler:&local_0x38];
    r7 = [(id)r4 addAction:r6];
    r8 = [UIAlertAction actionWithTitle:@"确定" style:0 handler:&local_0x8];
    r9 = [(id)r4 addAction:r8];
    r10 = [(id)r1 presentViewController:r4 animated:1 completion:0];
    return;

label_0x429b54: ;
    return;
}

// [0x429b70..0x429bf8]
- (void)handleMusicTap {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    *&local_0x28 = /* weak */ self;
    r1 = [self musicText];
    r2 = [self presentPromptWithTitle:@"添加音乐到便签" placeholder:@"输入歌名与歌手（如 晴天 - 周杰伦）" current:r1 completion:&local_0x0];
    return;
    goto label_0x429bf0;
    r3 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x28, @"添加音乐到便签", @"输入歌名与歌手（如 晴天 - 周杰伦）");

label_0x429bf0: ;
    return;
}

// [0x429bf8..0x429c80]
- (void)handleLocationTap {
    DYVal r1, r2, r3;
    DYVal local_0x0, local_0x28;
    *&local_0x28 = /* weak */ self;
    r1 = [self locationText];
    r2 = [self presentPromptWithTitle:@"添加地点到便签" placeholder:@"输入当下地点（如 上海 · 咖啡馆）" current:r1 completion:&local_0x0];
    return;
    goto label_0x429c78;
    r3 = __Unwind_Resume((&local_0x0 + 0x20), &local_0x28, @"添加地点到便签", @"输入当下地点（如 上海 · 咖啡馆）");

label_0x429c78: ;
    return;
}

// [0x429c80..0x429e74] // Keys: DYInsStyleProfileNoteAud, DYInsStyleProfileNoteLoc, DYInsStyleProfileNoteMusic, DYInsStyleProfileNoteStyle
- (void)handleShareTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    DYVal local_0x0;
    DYVal v30;
    r1 = hook_or_fn_0x45c5d0(self, v30);
    if (!r1) goto label_0x429cac;
    r2 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r3 = [(id)r2 impactOccurred];
    r4 = NSUserDefaults.standardUserDefaults;
    r5 = [self textView];
    r6 = [(id)r5 text];
    r7 = [NSCharacterSet whitespaceAndNewlineCharacterSet];
    r8 = [(id)r6 stringByTrimmingCharactersInSet:r7];
    r9 = [(id)r8 length];
    if (!r9) goto label_0x429d28;
    r10 = [(id)r4 setObject:r8 forKey:@"DYInsStyleProfileNoteText"];
    goto label_0x429d30;
    r11 = [(id)r4 removeObjectForKey:@"DYInsStyleProfileNoteText"];

label_0x429d30: ;
    r12 = [self musicText];
    r13 = [(id)r12 length];
    if (!r13) goto label_0x429d78;
    r14 = [self musicText];
    r15 = [(id)r4 setObject:r14 forKey:@"DYInsStyleProfileNoteMusic"];
    goto label_0x429d80;
    r16 = [(id)r4 removeObjectForKey:@"DYInsStyleProfileNoteMusic"];

label_0x429d80: ;
    r17 = [self locationText];
    r18 = [(id)r17 length];
    if (!r18) goto label_0x429dc8;
    r19 = [self locationText];
    r20 = [(id)r4 setObject:r19 forKey:@"DYInsStyleProfileNoteLoc"];
    goto label_0x429dd0;
    r21 = [(id)r4 removeObjectForKey:@"DYInsStyleProfileNoteLoc"];
    r22 = [self selectedStyle];
    r23 = [(id)r4 setInteger:r22 forKey:@"DYInsStyleProfileNoteStyle"];
    r24 = [self audienceIndex];
    r25 = [(id)r4 setInteger:r24 forKey:@"DYInsStyleProfileNoteAud"];
    r26 = [self window];
    r27 = [self onSaved];
    r28 = [self setOnSaved:0];
    r29 = [self dismissWithCompletion:&local_0x0];
    return;

label_0x429cac: ;
label_0x429d28: ;
label_0x429d78: ;
label_0x429dc8: ;
label_0x429dd0: ;
    return;
}

// [0x429e74..0x429f1c] // Keys: DYInsStyleProfileNoteLoc, DYInsStyleProfileNoteMusic, DYInsStyleProfileNoteStyle, DYInsStyleProfileNoteText
- (void)handleDeleteNote {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal local_0x8;
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 removeObjectForKey:@"DYInsStyleProfileNoteText"];
    r3 = [(id)r1 removeObjectForKey:@"DYInsStyleProfileNoteMusic"];
    r4 = [(id)r1 removeObjectForKey:@"DYInsStyleProfileNoteLoc"];
    r5 = [(id)r1 setInteger:0 forKey:@"DYInsStyleProfileNoteStyle"];
    r6 = [self onSaved];
    r7 = [self setOnSaved:0];
    r8 = [self dismissWithCompletion:&local_0x8];
    return;
}

// [0x429f1c..0x429f24]
- (void)handleClose {
    [self dismissWithCompletion:0];
    return;
}

// [0x429f24..0x42a1c0] // Keys: DYInsStyleProfileNoteAud, DYInsStyleProfileNoteLoc, DYInsStyleProfileNoteMusic, DYInsStyleProfileNoteStyle
- (void)presentInWindow:(id)presentInWindow onSaved:(id /* block */)onSaved {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    DYVal local_0x0, local_0x28, local_0x50;
    DYVal v30, v5, v6, v7;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    if (!presentInWindow) goto label_0x42a1bc;
    r1 = [self setOnSaved:onSaved];
    r2 = NSUserDefaults.standardUserDefaults;
    r3 = [(id)r2 stringForKey:@"DYInsStyleProfileNoteText"];
    r4 = [(id)r2 stringForKey:@"DYInsStyleProfileNoteMusic"];
    r5 = [self setMusicText:((r4 == 0) ? @"" : r4)];
    r6 = [(id)r2 stringForKey:@"DYInsStyleProfileNoteLoc"];
    r7 = [self setLocationText:((r6 == 0) ? @"" : r6)];
    r8 = [(id)r2 integerForKey:@"DYInsStyleProfileNoteStyle"];
    r9 = [self setSelectedStyle:r8];
    r10 = [(id)r2 integerForKey:@"DYInsStyleProfileNoteAud"];
    r11 = [self setAudienceIndex:r10];
    r12 = [self textView];
    r13 = [(id)r12 setText:((r3 == 0) ? @"" : r3)];
    r14 = hook_or_fn_0x445f08(r12, v30, ((r3 == 0) ? @"" : r3), onSaved);
    r15 = [self avatarView];
    r16 = [(id)r15 setImage:r14];
    r17 = [@[@"无法决定...", @"分享想法...", @"最近在听什么...", @"此刻心情..."] count];
    r18 = DY_SDK_CALL(arc4random_uniform, r17, v30, r14, onSaved);
    r19 = [@[@"无法决定...", @"分享想法...", @"最近在听什么...", @"此刻心情..."] objectAtIndexedSubscript:r18];
    r20 = [self placeholderLabel];
    r21 = [(id)r20 setText:r19];
    r22 = [((r3 == 0) ? @"" : r3) length];
    if (!r22) goto label_0x42a090;
    goto label_0x42a0d0;

label_0x42a090: ;
    r23 = [self musicText];
    r24 = [(id)r23 length];
    if (!r24) goto label_0x42a0b0;
    goto label_0x42a0d0;

label_0x42a0b0: ;
    r25 = [self locationText];
    r26 = [(id)r25 length];

label_0x42a0d0: ;
    r27 = [self deleteNoteBtn];
    r28 = [(id)r27 setHidden:(r26 == 0)];
    if (!1) goto label_0x42a0f4;

label_0x42a0f4: ;
    if (r22) goto label_0x42a0fc;
    r29 = presentInWindow.bounds;
    r30 = [self setFrame:CGRectMake(d0, d1, d2, d3)];
    r31 = [presentInWindow addSubview:self];
    r32 = [presentInWindow bringSubviewToFront:self];
    r33 = [self applyThemeAndState];
    r34 = [self setAlpha:0.0];
    r35 = DY_SDK_CALL(CGAffineTransformMakeTranslation, r34, self);
    r36 = [self setTransform:&local_0x50];
    r37 = [UIView animateWithDuration:2 delay:&local_0x28 usingSpringWithDamping:&local_0x0 initialSpringVelocity:v5 options:v6 animations:v7 completion:0x5c0000];

label_0x42a1bc: ;
    return;

label_0x42a0fc: ;
    return;
}

// [0x42a1c0..0x42a250]
- (void)dismissWithCompletion:(id /* block */)completion {
    DYVal r1, r2, r3;
    DYVal local_0x38, local_0x8;
    DYVal v5, v6;
    r1 = [self textView];
    r2 = [(id)r1 resignFirstResponder];
    r3 = [UIView animateWithDuration:0x10000 delay:&local_0x38 options:&local_0x8 animations:v5 completion:v6];
    return;
}

// [0x42a250..0x42a25c]
- (id)closeBtn {
    return self->_closeBtn;
}

// [0x42a25c..0x42a288]
- (void)setCloseBtn:(id)closeBtn {
    self->_closeBtn = closeBtn;
    return;
}

// [0x42a288..0x42a294]
- (id)deleteNoteBtn {
    return self->_deleteNoteBtn;
}

// [0x42a294..0x42a2c0]
- (void)setDeleteNoteBtn:(id)deleteNoteBtn {
    self->_deleteNoteBtn = deleteNoteBtn;
    return;
}

// [0x42a2c0..0x42a2cc]
- (id)centerStage {
    return self->_centerStage;
}

// [0x42a2cc..0x42a2f8]
- (void)setCenterStage:(id)centerStage {
    self->_centerStage = centerStage;
    return;
}

// [0x42a2f8..0x42a304]
- (id)avatarView {
    return self->_avatarView;
}

// [0x42a304..0x42a330]
- (void)setAvatarView:(id)avatarView {
    self->_avatarView = avatarView;
    return;
}

// [0x42a330..0x42a33c]
- (id)styleBadgeBtn {
    return self->_styleBadgeBtn;
}

// [0x42a33c..0x42a368]
- (void)setStyleBadgeBtn:(id)styleBadgeBtn {
    self->_styleBadgeBtn = styleBadgeBtn;
    return;
}

// [0x42a368..0x42a374]
- (id)bubbleBg {
    return self->_bubbleBg;
}

// [0x42a374..0x42a3a0]
- (void)setBubbleBg:(id)bubbleBg {
    self->_bubbleBg = bubbleBg;
    return;
}

// [0x42a3a0..0x42a3ac]
- (id)textView {
    return self->_textView;
}

// [0x42a3ac..0x42a3d8]
- (void)setTextView:(id)textView {
    self->_textView = textView;
    return;
}

// [0x42a3d8..0x42a3e4]
- (id)placeholderLabel {
    return self->_placeholderLabel;
}

// [0x42a3e4..0x42a410]
- (void)setPlaceholderLabel:(id)placeholderLabel {
    self->_placeholderLabel = placeholderLabel;
    return;
}

// [0x42a410..0x42a41c]
- (id)attachPreviewLabel {
    return self->_attachPreviewLabel;
}

// [0x42a41c..0x42a448]
- (void)setAttachPreviewLabel:(id)attachPreviewLabel {
    self->_attachPreviewLabel = attachPreviewLabel;
    return;
}

// [0x42a448..0x42a454]
- (id)musicBtn {
    return self->_musicBtn;
}

// [0x42a454..0x42a480]
- (void)setMusicBtn:(id)musicBtn {
    self->_musicBtn = musicBtn;
    return;
}

// [0x42a480..0x42a48c]
- (id)locationBtn {
    return self->_locationBtn;
}

// [0x42a48c..0x42a4b8]
- (void)setLocationBtn:(id)locationBtn {
    self->_locationBtn = locationBtn;
    return;
}

// [0x42a4b8..0x42a4c4]
- (id)bottomBar {
    return self->_bottomBar;
}

// [0x42a4c4..0x42a4f0]
- (void)setBottomBar:(id)bottomBar {
    self->_bottomBar = bottomBar;
    return;
}

// [0x42a4f0..0x42a4fc]
- (id)audienceBtn {
    return self->_audienceBtn;
}

// [0x42a4fc..0x42a528]
- (void)setAudienceBtn:(id)audienceBtn {
    self->_audienceBtn = audienceBtn;
    return;
}

// [0x42a528..0x42a534]
- (id)shareBtn {
    return self->_shareBtn;
}

// [0x42a534..0x42a560]
- (void)setShareBtn:(id)shareBtn {
    self->_shareBtn = shareBtn;
    return;
}

// [0x42a560..0x42a56c]
- (NSInteger)selectedStyle {
    return self->_selectedStyle;
}

// [0x42a56c..0x42a578]
- (void)setSelectedStyle:(NSInteger)selectedStyle {
    self->_selectedStyle = selectedStyle;
    return;
}

// [0x42a578..0x42a584]
- (NSInteger)audienceIndex {
    return self->_audienceIndex;
}

// [0x42a584..0x42a590]
- (void)setAudienceIndex:(NSInteger)audienceIndex {
    self->_audienceIndex = audienceIndex;
    return;
}

// [0x42a590..0x42a59c]
- (id)musicText {
    return self->_musicText;
}

// [0x42a59c..0x42a5a8]
- (void)setMusicText:(id)musicText {
    self->_musicText = musicText;
    return;
}

// [0x42a5a8..0x42a5b4]
- (id)locationText {
    return self->_locationText;
}

// [0x42a5b4..0x42a5c0]
- (void)setLocationText:(id)locationText {
    self->_locationText = locationText;
    return;
}

// [0x42a5c0..0x42a5cc]
- (double)keyboardHeight {
    return self->_keyboardHeight;
}

// [0x42a5cc..0x42a5d8]
- (void)setKeyboardHeight:(double)keyboardHeight {
    self->_keyboardHeight = keyboardHeight;
    return;
}

// [0x42a5d8..0x42a5e4]
- (id /* block */)onSaved {
    return self->_onSaved;
}

// [0x42a5e4..0x42a5f0]
- (void)setOnSaved:(id /* block */)onSaved {
    self->_onSaved = onSaved;
    return;
}

// [0x42a5f0..0x42a658]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
