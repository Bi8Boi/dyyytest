// ============================================================================
//  DY778LAAudienceFallback.mm
//  Subsystem : DY778 / LiveAssistant
//  Hierarchy : DY778LAAudienceFallback : UIView <UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x884be8 | Instance Size: 176 bytes
//  Members   : 25 ivars, 29 properties, 73 methods, 2 helper/hook funcs
//  Pref Keys : DYInsSparkPreferencesChangedNotification
//  Class Refs: DAITheme, DY778LAAudienceCell, DY778LARoomGiftList, DY778LAStateView, NSArray, NSIndexPath, NSNotificationCenter, NSProcessInfo (+10 more)
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x27e530..0x27e55c]
DYVal hook_or_fn_0x27e530(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] table];
    r2 = [(id)r1 reloadData];
    return r1;
}

// [0x280b8c..0x280bb8]
DYVal hook_or_fn_0x280b8c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = [arg0[0x20] table];
    r2 = [(id)r1 setAlpha:1];
    return r1;
}

#pragma mark - @implementation DY778LAAudienceFallback

@implementation DY778LAAudienceFallback

// [0x27e55c..0x27ea14] // Keys: DYInsSparkPreferencesChangedNotification
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65;
    DYVal local_0x30, local_0x88, local_0xa0;
    DYVal stack_chk_guard, v2, v3, v8;
    double d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super initWithFrame:CGRectMake(frame, d1, d2, d3)];
    if (!r1) goto label_0x27e9f0;
    r2 = DY_SDK_CALL(objc_setAssociatedObject, r1, "dy778.audience.overlay", kCFBooleanTrue, 1);
    r3 = [(id)r1 setClipsToBounds:1];
    r4 = [UIColor systemBackgroundColor];
    r5 = [(id)r1 setBackgroundColor:r4];
    r6 = [UILabel new];
    r1->_caption = r6;
    r7 = [UIFont systemFontOfSize:r4 weight:1];
    r8 = [r1->_caption setFont:r7];
    r9 = [UIColor secondaryLabelColor];
    r10 = [r1->_caption setTextColor:r9];
    r11 = [UIButton buttonWithType:1];
    r1->_original = r11;
    r12 = [r1->_original setTitle:@"原榜" forState:0];
    r13 = [r1->_original setAccessibilityLabel:@"返回原始观众榜"];
    r14 = [r1->_original addTarget:r1 action:@selector(originalPressed) forControlEvents:64];
    r15 = [UIButton buttonWithType:1];
    r1->_retry = r15;
    r16 = [r1->_retry setTitle:@"刷新" forState:0];
    r17 = [r1->_retry setAccessibilityLabel:@"刷新在线观众贡献"];
    r18 = [r1->_retry addTarget:r1 action:@selector(refreshPressed) forControlEvents:64];
    r19 = [UIButton buttonWithType:1];
    r1->_alternate = r19;
    r20 = [r1->_alternate addTarget:r1 action:@selector(switchPressed) forControlEvents:64];
    r21 = [r1->_alternate setHidden:1];
    r22 = [(id)r1 addSubview:r1->_alternate];
    r23 = [r1->_caption setNumberOfLines:2];
    r24 = [NSArray arrayWithObjects:&local_0x88 count:3];
    r25 = [(id)r24 countByEnumeratingWithState:&local_0x30 objects:&local_0xa0 count:16];
    if (!r25) goto label_0x27e874;

label_0x27e78c: ;

label_0x27e790: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x27e7a0;
    r26 = DY_SDK_CALL(objc_enumerationMutation, r24);

label_0x27e7a0: ;
    r27 = [UIFont systemFontOfSize:v2 weight:v3];
    r28 = [v8[0] titleLabel];
    r29 = [(id)r28 setFont:r27];
    r30 = [DAITheme monoAccentBg];
    r31 = [v8[0] setTintColor:r30];
    r32 = [DAITheme monoAccentBg];
    r33 = [(id)r32 colorWithAlphaComponent:r30];
    r34 = [v8[0] setBackgroundColor:r33];
    r35 = [v8[0] layer];
    r36 = [(id)r35 setCornerRadius:16];
    r37 = [v8[0] layer];
    r38 = [(id)r37 setCornerCurve:(*kCACornerCurveContinuous)];
    if ((0 + 1) < r25) goto label_0x27e790;
    r39 = [(id)r24 countByEnumeratingWithState:&local_0x30 objects:&local_0xa0 count:16];
    if (r39) goto label_0x27e78c;
    r40 = [[UITableView alloc] initWithFrame:0 style:&local_0xa0];
    r1->_table = r40;
    r41 = [r1->_table setDataSource:r1];
    r42 = [r1->_table setDelegate:r1];
    r43 = [UIColor clearColor];
    r44 = [r1->_table setBackgroundColor:r43];
    r45 = [r1->_table setSeparatorStyle:0];
    r46 = [r1->_table setRowHeight:0];
    r47 = [r1->_table setEstimatedRowHeight:0];
    r48 = [r1->_table setContentInsetAdjustmentBehavior:2];
    r49 = [(id)r1 installProfileTap];
    r50 = hook_or_fn_0x038560(r49, 15, 0, 0);
    if (!r50) goto label_0x27e914;
    r51 = [r1->_table setSectionHeaderTopPadding:0];

label_0x27e914: ;
    r52 = [DY778LAAudienceCell class];
    r53 = [r1->_table registerClass:r52 forCellReuseIdentifier:@"audience"];
    r54 = [UIRefreshControl new];
    r55 = [r1->_table setRefreshControl:r54];
    r56 = [r1->_table refreshControl];
    r57 = [(id)r56 addTarget:r1 action:@selector(refreshPressed) forControlEvents:0x1000];
    r58 = [DY778LAStateView new];
    r1->_state = r58;
    r59 = [(id)r1 addSubview:r1->_caption];
    r60 = [(id)r1 addSubview:r1->_caption];
    r61 = [(id)r1 addSubview:r1->_caption];
    r62 = [(id)r1 addSubview:r1->_table];
    r63 = hook_or_fn_0x29c24c(r62, r1->_table, @selector(refreshPressed));
    r1->_displayPreferences = r63;
    r64 = NSNotificationCenter.defaultCenter;
    r65 = [(id)r64 addObserver:r1 selector:@selector(displayChanged:) name:@"DYInsSparkPreferencesChangedNotification" object:0];
    if ((*stack_chk_guard) != @selector(creationRequestForAsset)) goto label_0x27ea10;
    return r1;

label_0x27ea10: ;

label_0x27e874: ;
label_0x27e9f0: ;
    return (id)DYVal();
}

// [0x27ea14..0x27ea5c]
- (void)dealloc {
    DYVal r1, r2, r3;
    r1 = NSNotificationCenter.defaultCenter;
    r2 = [(id)r1 removeObserver:self];
    r3 = [super dealloc];
    return;
}

// [0x27ea5c..0x27eb30]
- (void)displayChanged:(id)displayChanged {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x30, local_0x8;
    DYVal v30;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x27eafc;
    r2 = hook_or_fn_0x29c24c(r1, v30, displayChanged);
    r3 = [self displayPreferences];
    r4 = [(id)r2 isEqual:r3];
    if ((r4 & 1)) goto label_0x27eaf4;
    r5 = [self setDisplayPreferences:r2];
    r6 = [self setTouchedCell:0];
    r7 = [self setTouchedRow:0];
    r8 = [self setDisplayOnlyUpdate:1];
    r9 = [UIView performWithoutAnimation:&local_0x8];
    r10 = [self setDisplayOnlyUpdate:0];

label_0x27eaf4: ;
    goto label_0x27eb20;
    r11 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30);

label_0x27eb20: ;
    return;

label_0x27eafc: ;
    return;
}

// [0x27eb30..0x27eb94]
- (void)showProfileMessage:(id)showProfileMessage {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self setProfileMessage:showProfileMessage];
    r2 = [NSProcessInfo processInfo];
    r3 = [(id)r2 systemUptime];
    r4 = [self setProfileMessageUntil:showProfileMessage];
    r5 = [self caption];
    r6 = [(id)r5 setText:showProfileMessage];
    return;
}

// [0x27eb94..0x27ec5c]
- (void)installProfileTap {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    r1 = [self profileTap];
    if (!r1) goto label_0x27ebc4;
    return;

label_0x27ebc4: ;
    r2 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(profileTapped:)];
    r3 = [(id)r2 setCancelsTouchesInView:1];
    r4 = [(id)r2 setDelaysTouchesBegan:0];
    r5 = [(id)r2 setDelaysTouchesEnded:1];
    r6 = [(id)r2 setDelegate:self];
    r7 = [self table];
    r8 = [(id)r7 panGestureRecognizer];
    r9 = [(id)r2 requireGestureRecognizerToFail:r8];
    r10 = [self table];
    r11 = [(id)r10 addGestureRecognizer:r2];
    r12 = [self setProfileTap:r2];
    return;
}

// [0x27ec5c..0x27ee50]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29;
    r1 = [self profileTap];
    if (gestureRecognizer != r1) goto label_0x27ed9c;
    r2 = [self setTouchedCell:0];
    r3 = [self setTouchedRow:0];
    r4 = [self originalMode];
    if ((r4 & 1)) goto label_0x27ed9c;
    r5 = [self window];
    if (!r5) goto label_0x27ed9c;
    r6 = [self table];
    r7 = [(id)r6 isDragging];
    if (!(r7 & 1)) goto label_0x27ecf0;

label_0x27ece0: ;
    goto label_0x27eda0;

label_0x27ecf0: ;
    r8 = [0 table];
    r9 = [(id)r8 isDecelerating];
    if ((r9 & 1)) goto label_0x27ed9c;
    r10 = shouldReceiveTouch.view;
    r11 = [0 table];
    r12 = [(id)r10 isDescendantOfView:r11];
    if (!r12) goto label_0x27ed9c;
    r13 = [0 table];
    r14 = [0 table];
    r15 = [shouldReceiveTouch locationInView:r14];
    r16 = [(id)r13 indexPathForRowAtPoint:r14];
    if (!r16) goto label_0x27ed94;
    r17 = [(id)r16 section];
    if (!r17) goto label_0x27edb0;

label_0x27ed94: ;
    goto label_0x27ece8;

label_0x27ed9c: ;
    return 0;
    r18 = [(id)r16 row];
    if (((r18 >> 63) & 1)) goto label_0x27ed94;
    r19 = [(id)r16 row];
    r20 = [0 rows];
    r21 = [(id)r20 count];
    if (r19 >= r21) goto label_0x27ed94;
    r22 = [0 table];
    r23 = [(id)r22 cellForRowAtIndexPath:r16];
    r24 = [DY778LAAudienceCell class];
    r25 = DY_SDK_CALL(objc_opt_isKindOfClass, r23, r24, r16);
    if (!(r25 & 1)) goto label_0x27ece0;
    r26 = [(id)r23 audienceRow];
    if (!r26) goto label_0x27ece0;
    r27 = [0 setTouchedCell:r23];
    r28 = [(id)r23 audienceRow];
    r29 = [0 setTouchedRow:r28];
    goto label_0x27ece4;

label_0x27ece4: ;
label_0x27ece8: ;
label_0x27eda0: ;
label_0x27edb0: ;
    return (BOOL)DYVal();
}

// [0x27ee50..0x27eeb4]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    DYVal r1, r2, r3;
    r1 = [self profileTap];
    if (gestureRecognizer == r1) goto label_0x27ee8c;
    goto label_0x27eea0;

label_0x27ee8c: ;
    r2 = [UITapGestureRecognizer class];
    r3 = DY_SDK_CALL(objc_opt_isKindOfClass, shouldRecognizeSimultaneouslyWithGestureRecognizer, r2);
    return shouldRecognizeSimultaneouslyWithGestureRecognizer;

label_0x27eea0: ;
    return (BOOL)DYVal();
}

// [0x27eeb4..0x27f1d8]
- (void)profileTapped:(id)profileTapped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38;
    r1 = [self profileTap];
    if (profileTapped != r1) goto label_0x27f1c8;
    r2 = [profileTapped state];
    if (r2 != 3) goto label_0x27f1cc;
    r3 = [self touchedCell];
    r4 = [self touchedRow];
    r5 = [self setTouchedCell:0];
    r6 = [self setTouchedRow:0];
    r7 = [self originalMode];
    if ((r7 & 1)) goto label_0x27f1c4;
    r8 = [self window];
    if (!r8) goto label_0x27f1c4;
    r9 = [self table];
    r10 = [(id)r9 isDragging];
    if (!(r10 & 1)) goto label_0x27ef70;

label_0x27ef68: ;
    goto label_0x27f1c0;

label_0x27ef70: ;
    r11 = [self table];
    r12 = [(id)r11 isDecelerating];
    if ((r12 & 1)) goto label_0x27f1c4;
    if (!r4) goto label_0x27f1c4;
    r13 = [self table];
    r14 = [self table];
    r15 = [profileTapped locationInView:r14];
    r16 = [(id)r13 indexPathForRowAtPoint:r14];
    if (!r16) goto label_0x27f1b0;
    r17 = [(id)r16 section];
    if (r17) goto label_0x27f1b0;
    r18 = [(id)r16 row];
    if (((r18 >> 63) & 1)) goto label_0x27f1b0;
    r19 = [(id)r16 row];
    r20 = [self rows];
    r21 = [(id)r20 count];
    if (r19 >= r21) goto label_0x27f1ac;
    r22 = [self table];
    r23 = [(id)r22 cellForRowAtIndexPath:r16];
    if (r23 != r3) goto label_0x27f1a4;
    r24 = [(id)r3 audienceRow];
    r25 = [(id)r24 objectForKeyedSubscript:@"uid"];
    r26 = hook_or_fn_0x2a18cc(r25, @"uid");
    r27 = [(id)r4 objectForKeyedSubscript:@"uid"];
    r28 = hook_or_fn_0x2a18cc(r27, @"uid");
    r29 = [(id)r26 isEqual:r28];
    if (!r29) goto label_0x27f190;
    r30 = [(id)r3 audienceRow];
    r31 = [(id)r30 objectForKeyedSubscript:@"sec"];
    r32 = hook_or_fn_0x2a18cc(r31, @"sec");
    r33 = [(id)r4 objectForKeyedSubscript:@"sec"];
    r34 = hook_or_fn_0x2a18cc(r33, @"sec");
    r35 = [(id)r32 isEqual:r34];
    if (!(r35 & 1)) goto label_0x27f1b0;
    r36 = [self openProfile];
    if (!r36) goto label_0x27f1c0;
    r37 = [self openProfile];
    (r37[0x10])(r37, r4, r34);
    return;
    goto label_0x27ef68;

label_0x27f1b0: ;
    r38 = [(id)r37 showProfileMessage:@"榜单刚刚更新，请再点一次"];

label_0x27f1cc: ;
    return;

label_0x27f190: ;
label_0x27f1a4: ;
label_0x27f1ac: ;
label_0x27f1c0: ;
label_0x27f1c4: ;
label_0x27f1c8: ;
    return;
}

// [0x27f1d8..0x27f35c]
- (void)adoptHostStyle:(id)adoptHostStyle {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x10, local_0x18, local_0x8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [adoptHostStyle traitCollection];
    r2 = [(id)r1 userInterfaceStyle];
    r3 = [self setOverrideUserInterfaceStyle:r2];
    r4 = [UIColor systemBackgroundColor];
    r5 = [self setBackgroundColor:r4];
    if (!adoptHostStyle) goto label_0x27f328;

label_0x27f248: ;
    r6 = [UIWindow class];
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, adoptHostStyle, r6);
    if ((r7 & 1)) goto label_0x27f328;
    if (!8) goto label_0x27f328;
    r8 = [adoptHostStyle backgroundColor];
    r9 = [adoptHostStyle traitCollection];
    r10 = [(id)r8 resolvedColorWithTraitCollection:r9];
    r11 = [(id)r10 getRed:&local_0x18 green:&local_0x10 blue:&local_0x8 alpha:&local_0x0];
    if (!r11) goto label_0x27f2b4;
    if (d0 <= d8) goto label_0x27f2dc;
    r12 = adoptHostStyle.superview;
    if (!r12) goto label_0x27f328;
    goto label_0x27f248;

label_0x27f2dc: ;
    r13 = [self setOverrideUserInterfaceStyle:((d0 <= 0.45) ? 2 : (0 + 1))];
    r14 = [self setBackgroundColor:r12];
    r15 = [self originalMode];
    if (!r15) goto label_0x27f350;
    r16 = [UIColor clearColor];
    r17 = [self setBackgroundColor:r16];
    return;

label_0x27f2b4: ;
label_0x27f328: ;
label_0x27f350: ;
    return;
}

// [0x27f35c..0x27f428]
- (void)updateRoomGifts:(id)updateRoomGifts room:(id)room {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = [self giftList];
    if (r1) goto label_0x27f3c4;
    r2 = [DY778LARoomGiftList new];
    r3 = [self setGiftList:r2];
    r4 = [self giftList];
    r5 = [self addSubview:r4];
    r6 = [self setNeedsLayout];

label_0x27f3c4: ;
    r7 = [self caption];
    r8 = [(id)r7 setText:@"本地礼物榜"];
    r9 = [self giftList];
    r10 = hook_or_fn_0x279f40(updateRoomGifts, room, @"本地礼物榜");
    r11 = [(id)r9 showLedger:r10];
    return;
}

// [0x27f428..0x27f474]
- (void)switchPressed {
    DYVal r1, r2;
    r1 = [self switchRank];
    if (!r1) goto label_0x27f46c;
    r2 = [self switchRank];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x27f46c: ;
    return;
}

// [0x27f474..0x27f760]
- (void)setOriginalMode:(BOOL)originalMode {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39;
    self->_originalMode = originalMode;
    r1 = hook_or_fn_0x190cc4(@"liveAnalysis.audienceValues", originalMode);
    if (!r1) goto label_0x27f4b0;
    r2 = hook_or_fn_0x190cc4(@"liveAnalysis.localGiftRank", originalMode);
    goto label_0x27f4b4;

label_0x27f4b0: ;

label_0x27f4b4: ;
    r3 = [self alternate];
    r4 = [(id)r3 setHidden:1];
    r5 = [self alternate];
    r6 = [self localMode];
    r7 = [(id)r5 setTitle:((r6 != 0) ? @"前 9" : @"本地榜") forState:0];
    r8 = [self localMode];
    if ((r8 & 1)) goto label_0x27f544;
    r9 = [self giftList];
    if (!r9) goto label_0x27f544;
    r10 = [self giftList];
    r11 = [(id)r10 removeFromSuperview];
    r12 = [self setGiftList:0];

label_0x27f544: ;
    if (!(originalMode & 1)) goto label_0x27f550;
    goto label_0x27f558;
    r13 = [self localMode];

label_0x27f558: ;
    r14 = [self table];
    r15 = [(id)r14 setHidden:r13];
    r16 = [self caption];
    r17 = [(id)r16 setHidden:originalMode];
    r18 = [self retry];
    r19 = [(id)r18 setHidden:originalMode];
    r20 = [self original];
    r21 = [(id)r20 setTitle:((originalMode != 0) ? ((r1 != 0) ? @"前9送礼值" : @"本地榜") : @"原榜") forState:0];
    if (!originalMode) goto label_0x27f604;
    r22 = [UIColor secondarySystemBackgroundColor];
    goto label_0x27f630;
    r23 = [DAITheme monoAccentBg];
    r24 = [(id)r23 colorWithAlphaComponent:((originalMode != 0) ? ((r1 != 0) ? @"前9送礼值" : @"本地榜") : @"原榜")];

label_0x27f630: ;
    r25 = [self original];
    r26 = [(id)r25 setBackgroundColor:r24];
    if ((originalMode & 1)) goto label_0x27f654;
    r27 = [self original];
    r28 = [(id)r27 setAccessibilityLabel:((originalMode != 0) ? ((r1 != 0) ? @"切换并刷新在线观众前9送礼值" : @"切换到本地礼物榜") : @"查看原始观众榜")];
    r29 = [self original];
    r30 = [(id)r29 backgroundColor];
    r31 = [self alternate];
    r32 = [(id)r31 setBackgroundColor:r30];
    r33 = [self localMode];
    r34 = [self retry];
    r35 = [(id)r34 setAccessibilityLabel:((r33 != 0) ? @"刷新本地礼物榜" : @"刷新在线观众贡献")];
    if ((originalMode & 1)) goto label_0x27f718;
    r36 = [self localMode];
    if (!r36) goto label_0x27f748;

label_0x27f718: ;
    r37 = [self table];
    r38 = [(id)r37 refreshControl];
    r39 = [(id)r38 endRefreshing];

label_0x27f748: ;
    [self setNeedsLayout];
    return;

label_0x27f550: ;
label_0x27f604: ;
label_0x27f654: ;
    return;
}

// [0x27f760..0x27f824]
- (BOOL)pointInside:(CGPoint)pointInside withEvent:(id)withEvent {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v30;
    r1 = [self originalMode];
    if (!r1) goto label_0x27f7ac;
    r2 = [self original];
    r3 = [(id)r2 frame];
    r4 = DY_SDK_CALL(CGRectContainsPoint, r3, v30, pointInside, withEvent);
    if (!(r4 & 1)) goto label_0x27f7d0;
    goto label_0x27f810;
    r5 = [super pointInside:pointInside withEvent:withEvent];
    goto label_0x27f814;

label_0x27f7d0: ;
    r6 = [(id)r5 alternate];
    r7 = [(id)r6 isHidden];
    if (!(r7 & 1)) goto label_0x27f7f0;
    goto label_0x27f80c;

label_0x27f7f0: ;
    r8 = [0 alternate];
    r9 = [(id)r8 frame];
    r10 = DY_SDK_CALL(CGRectContainsPoint, r9);
    return r10;

label_0x27f7ac: ;
label_0x27f80c: ;
label_0x27f810: ;
label_0x27f814: ;
    return (BOOL)DYVal();
}

// [0x27f824..0x27fa10]
- (void)layoutSubviews {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = [super layoutSubviews];
    r2 = [self bounds];
    r3 = [self alternate];
    r4 = [(id)r3 isHidden];
    r5 = [self caption];
    r6 = [(id)r5 setFrame:CGRectMake(12, 0.0, d2, d3)];
    r7 = [self bounds];
    r8 = [self giftList];
    r9 = [(id)r8 setFrame:CGRectMake(0.0, 0.0, d2, d3)];
    r10 = [self originalMode];
    if (!r10) goto label_0x27f914;
    r11 = [self bounds];

label_0x27f914: ;
    r12 = [self alternate];
    r13 = [(id)r12 setFrame:CGRectMake(d0, d1, 56, d3)];
    r14 = [self retry];
    r15 = [(id)r14 setFrame:CGRectMake(-126, 8, 54, d3)];
    r16 = [self originalMode];
    if (!r16) goto label_0x27f9a4;
    r17 = [self bounds];
    goto label_0x27f9b8;

label_0x27f9a4: ;

label_0x27f9b8: ;
    r18 = [self original];
    r19 = [(id)r18 setFrame:CGRectMake(d0, d1, d2, 32)];
    r20 = [self bounds];
    r21 = [self table];
    r22 = [(id)r21 setFrame:CGRectMake(0.0, 0.0, d2, 32)];
    return;
}

// [0x27fa10..0x27fa5c]
- (void)originalPressed {
    DYVal r1, r2;
    r1 = [self showOriginal];
    if (!r1) goto label_0x27fa54;
    r2 = [self showOriginal];
    (r2[0x10])(r2, _cmd);
    return;
    return;

label_0x27fa54: ;
    return;
}

// [0x27fa5c..0x27fad0]
- (void)refreshPressed {
    DYVal r1, r2, r3, r4, r5;
    r1 = [self localMode];
    if (!r1) goto label_0x27fa90;
    r2 = [self giftList];
    r3 = [(id)r2 refreshNow];
    goto label_0x27fabc;

label_0x27fa90: ;
    r4 = [(id)r2 refresh];
    if (!r4) goto label_0x27fac8;
    r5 = [(id)r2 refresh];
    (r5[0x10])(r5);
    return;

label_0x27fabc: ;
    return;

label_0x27fac8: ;
    return;
}

// [0x27fad0..0x27fb88]
- (void)scrollViewDidScroll:(id)scrollViewDidScroll {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    double d1 = 0.0, d3 = 0.0, d8 = 0.0;
    r1 = [self displayOnlyUpdate];
    if ((r1 & 1)) goto label_0x27fb7c;
    r2 = [self rows];
    r3 = [(id)r2 count];
    if (!r3) goto label_0x27fb78;
    r4 = [self hasMore];
    if (!r4) goto label_0x27fb78;
    r5 = [self loadingMore];
    if ((r5 & 1)) goto label_0x27fb78;
    r6 = [scrollViewDidScroll contentOffset];
    r7 = scrollViewDidScroll.bounds;
    r8 = [scrollViewDidScroll contentSize];
    if ((d8 + d3) < (d1 + -180)) goto label_0x27fb78;
    r9 = [self loadMore];
    if (!r9) goto label_0x27fb7c;
    r10 = [self loadMore];
    (r10[0x10])(r10, _cmd, scrollViewDidScroll);
    return;

label_0x27fb7c: ;
    return;

label_0x27fb78: ;
    return;
}

// [0x27fb88..0x27fbb4]
- (NSInteger)tableView:(id)tableView numberOfRowsInSection:(NSInteger)numberOfRowsInSection {
    DYVal r1, r2;
    r1 = [self rows];
    r2 = [(id)r1 count];
    return r2;
}

// [0x27fbb4..0x27fd10]
- (id)tableView:(id)tableView cellForRowAtIndexPath:(id)cellForRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal v30;
    r1 = [tableView dequeueReusableCellWithIdentifier:@"audience" forIndexPath:cellForRowAtIndexPath];
    r2 = [self rows];
    r3 = [cellForRowAtIndexPath row];
    r4 = [(id)r2 objectAtIndexedSubscript:r3];
    r5 = [(id)r1 setAudienceRow:r4];
    r6 = [(id)r1 accessibilityTraits];
    r7 = [(id)r1 setAccessibilityTraits:r4];
    r8 = [(id)r4 objectForKeyedSubscript:@"profileUnavailable"];
    r9 = [(id)r8 boolValue];
    r10 = [(id)r1 setAccessibilityHint:((r9 != 0) ? @"暂无可打开的主页资料" : @"点按查看该用户主页")];
    r11 = [(id)r4 objectForKeyedSubscript:@"avatarURLs"];
    r12 = hook_or_fn_0x2a1970(r11, v30, @"avatarURLs", cellForRowAtIndexPath);
    r13 = [(id)r4 objectForKeyedSubscript:@"rank"];
    r14 = hook_or_fn_0x2a18cc(r13, v30, @"rank", cellForRowAtIndexPath);
    r15 = [(id)r4 objectForKeyedSubscript:@"source"];
    r16 = [(id)r15 isEqual:@"pk_contribution"];
    r17 = [(id)r1 bind:r4 avatarURLs:r12 rank:r14 pk:r16];
    return r1;
}

// [0x27fd10..0x27fe44]
- (void)tableView:(id)tableView didSelectRowAtIndexPath:(id)didSelectRowAtIndexPath {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = [tableView deselectRowAtIndexPath:didSelectRowAtIndexPath animated:1];
    r2 = [self originalMode];
    if ((r2 & 1)) goto label_0x27fd60;
    r3 = [self table];
    if (tableView != r3) goto label_0x27fd5c;
    r4 = [didSelectRowAtIndexPath section];
    if (!r4) goto label_0x27fd70;
    return;
    r5 = [didSelectRowAtIndexPath row];
    if (((r5 >> 63) & 1)) goto label_0x27fd5c;
    r6 = [didSelectRowAtIndexPath row];
    r7 = [self rows];
    r8 = [(id)r7 count];
    if (r6 >= r8) goto label_0x27fd60;
    r9 = [tableView cellForRowAtIndexPath:didSelectRowAtIndexPath];
    r10 = [DY778LAAudienceCell class];
    r11 = DY_SDK_CALL(objc_opt_isKindOfClass, r9, r10, didSelectRowAtIndexPath, 1);
    if (!(r11 & 1)) goto label_0x27fdd8;
    r12 = [(id)r9 audienceRow];
    goto label_0x27fddc;

label_0x27fdd8: ;

label_0x27fddc: ;
    r13 = [self profileTap];
    r14 = [(id)r13 state];
    if (r14 == 3) goto label_0x27fe3c;
    if (!0) goto label_0x27fe3c;
    r15 = [self openProfile];
    if (!r15) goto label_0x27fe3c;
    r16 = [self openProfile];
    r17 = (r16[0x10])(r16, 0);
    goto label_0x27fd5c;

label_0x27fd5c: ;
label_0x27fd60: ;
label_0x27fd70: ;
label_0x27fe3c: ;
    return;
}

// [0x27fe44..0x27fef8]
- (void)updateContextWaiting:(BOOL)updateContextWaiting {
    DYVal r1, r2, r3, r4, r5;
    DYVal v4;
    r1 = [self updateRows:NSArray0__struct loading:updateContextWaiting failed:v4 authMissing:0];
    r2 = [self caption];
    r3 = [(id)r2 setText:((updateContextWaiting != 0) ? @"正在确认本房间…" : @"暂未确认本房间")];
    r4 = [self state];
    r5 = [(id)r4 setTitle:((updateContextWaiting != 0) ? @"正在连接本房间贡献数据" : @"本房间信息暂未就绪") detail:((updateContextWaiting != 0) ? @"确认后将按用户显示贡献值" : @"可刷新重试，或返回原榜查看") loading:updateContextWaiting];
    return;
}

// [0x27fef8..0x280520]
- (void)updateDisplayedRows:(id)updateDisplayedRows {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48;
    DYVal r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64;
    DYVal r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80;
    DYVal r81, r82;
    DYVal local_0x38, local_0x60, local_0xa0;
    DYVal stack_chk_guard, v5, v6, v8;
    double d1 = 0.0;
    r1 = [NSArray class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, updateDisplayedRows, r1, updateDisplayedRows);
    if (!(r2 & 1)) goto label_0x27ff34;
    r3 = updateDisplayedRows.copy;
    goto label_0x27ff38;

label_0x27ff38: ;
    r4 = [self rows];
    r5 = [(id)r4 isEqual:NSArray0__struct];
    if ((r5 & 1)) goto label_0x2801e8;
    r6 = [self rows];
    r7 = [(id)r6 count];
    if (!r7) goto label_0x27ff78;
    goto label_0x27ff84;
    r8 = NSArray0__struct.count;
    r9 = [self rows];
    r10 = [(id)r9 valueForKey:@"uid"];
    r11 = [NSArray0__struct valueForKey:@"uid"];
    r12 = [(id)r10 isEqual:r11];
    if (!(r12 & 1)) goto label_0x280264;
    r13 = [self setRows:NSArray0__struct];
    r14 = [self table];
    r15 = [(id)r14 indexPathsForVisibleRows];
    r16 = [(id)r15 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (!r16) goto label_0x280170;

label_0x28002c: ;
    if ((*v8) == (*v8)) goto label_0x28003c;
    r17 = DY_SDK_CALL(objc_enumerationMutation, r15);

label_0x28003c: ;
    r18 = [v8[0] row];
    if (((r18 >> 63) & 1)) goto label_0x280158;
    r19 = [v8[0] row];
    r20 = NSArray0__struct.count;
    if (r19 >= r20) goto label_0x280158;
    r21 = [self table];
    r22 = [(id)r21 cellForRowAtIndexPath:v8[0]];
    r23 = [v8[0] row];
    r24 = [NSArray0__struct objectAtIndexedSubscript:r23];
    r25 = [(id)r22 setAudienceRow:r24];
    r26 = [(id)r24 objectForKeyedSubscript:@"avatarURLs"];
    r27 = hook_or_fn_0x2a1970(r26, @"avatarURLs");
    r28 = [(id)r24 objectForKeyedSubscript:@"rank"];
    r29 = hook_or_fn_0x2a18cc(r28, @"rank");
    r30 = [(id)r24 objectForKeyedSubscript:@"source"];
    r31 = [(id)r30 isEqual:@"pk_contribution"];
    r32 = [(id)r22 bind:r24 avatarURLs:r27 rank:r29 pk:r31];
    if ((0 + 1) < r16) goto label_0x280030;
    r33 = [(id)r15 countByEnumeratingWithState:&local_0x60 objects:&local_0xa0 count:16];
    if (r33) goto label_0x28002c;

label_0x280178: ;
    if (!(r8 != 0)) goto label_0x2801e0;
    r34 = DY_SDK_CALL(UIAccessibilityIsReduceMotionEnabled);
    if ((r34 & 1)) goto label_0x2801e0;
    r35 = [self table];
    r36 = [(id)r35 setAlpha:0.0];
    r37 = [UIView animateWithDuration:6 delay:&local_0x38 options:0 animations:v5 completion:v6];

label_0x2801e8: ;
    r38 = [self rows];
    r39 = [(id)r38 count];
    if (!r39) goto label_0x28020c;
    goto label_0x280220;

label_0x28020c: ;
    r40 = [self state];

label_0x280220: ;
    r41 = [self table];
    r42 = [(id)r41 setBackgroundView:r40];
    if (r39) goto label_0x280244;

label_0x280244: ;

label_0x280248: ;
    if ((*stack_chk_guard) != v8) goto label_0x28051c;
    return;

label_0x280264: ;
    r43 = [self table];
    r44 = [(id)r43 isDragging];
    if (!r44) goto label_0x280288;
    goto label_0x2802a8;

label_0x280288: ;
    r45 = [self table];
    r46 = [(id)r45 isDecelerating];
    if (!(r46 & 1)) goto label_0x2802b4;
    goto label_0x280248;

label_0x2802b4: ;
    r47 = [self table];
    r48 = [(id)r47 indexPathsForVisibleRows];
    r49 = [(id)r48 sortedArrayUsingSelector:@selector(compare:)];
    r50 = [(id)r49 firstObject];
    if (!r50) goto label_0x280384;
    r51 = [(id)r50 row];
    if (((r51 >> 63) & 1)) goto label_0x280390;
    r52 = [(id)r50 row];
    r53 = [self rows];
    r54 = [(id)r53 count];
    if (r52 >= r54) goto label_0x280398;
    r55 = [self rows];
    r56 = [(id)r50 row];
    r57 = [(id)r55 objectAtIndexedSubscript:r56];
    r58 = [(id)r57 objectForKeyedSubscript:@"uid"];
    goto label_0x28039c;

label_0x280384: ;
    goto label_0x2803e0;

label_0x280390: ;
    goto label_0x2803a0;

label_0x280398: ;

label_0x2803a0: ;
    r59 = [self table];
    r60 = [(id)r59 contentOffset];
    r61 = [self table];
    r62 = [(id)r61 rectForRowAtIndexPath:r50];
    r63 = DY_SDK_CALL(CGRectGetMinY, r62, r50);
    r64 = [self setRows:NSArray0__struct];
    r65 = [self table];
    r66 = [(id)r65 reloadData];
    r67 = [self table];
    r68 = [(id)r67 layoutIfNeeded];
    r69 = [self table];
    r70 = [(id)r69 contentOffset];
    if (d1 ls 0.0) goto label_0x280448;
    r71 = [(id)r50 row];
    goto label_0x28044c;

label_0x280448: ;
    if (!0) goto label_0x280510;
    if ((1 & 1)) goto label_0x280510;
    r72 = [(id)r11 indexOfObject:0];
    if (r72 == 9223372036854775807) goto label_0x280510;
    r73 = [self table];
    r74 = [NSIndexPath indexPathForRow:r72 inSection:0];
    r75 = [(id)r73 rectForRowAtIndexPath:r74];
    r76 = DY_SDK_CALL(CGRectGetMinY, r75, r74, 0);
    r77 = [self table];
    r78 = [(id)r77 contentSize];
    r79 = [self table];
    r80 = [(id)r79 bounds];
    r81 = [self table];
    r82 = [(id)r81 setContentOffset:r74];
    goto label_0x280178;

label_0x28051c: ;

label_0x27ff34: ;
label_0x27ff78: ;
label_0x27ff84: ;
label_0x280030: ;
label_0x280158: ;
label_0x280170: ;
label_0x2801e0: ;
label_0x2802a8: ;
label_0x28039c: ;
label_0x2803e0: ;
label_0x28044c: ;
label_0x280510: ;
    return;
}

// [0x280520..0x2807b8]
- (void)updateRows:(id)updateRows loading:(BOOL)loading failed:(BOOL)failed authMissing:(BOOL)authMissing {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r28, tmp26, tmp27;
    double d0 = 0.0, d8 = 0.0;
    if (!(loading & 1)) goto label_0x280550;
    goto label_0x28055c;

label_0x280550: ;
    r1 = [self loadingMore];

label_0x28055c: ;
    r2 = [self retry];
    r3 = [(id)r2 setEnabled:0];
    r4 = [self profileMessage];
    r5 = [(id)r4 length];
    if (!r5) goto label_0x2805e0;
    r6 = [NSProcessInfo processInfo];
    r7 = [(id)r6 systemUptime];
    r8 = [self profileMessageUntil];
    if (d8 <= d0) goto label_0x2805e0;
    r9 = [self profileMessage];
    goto label_0x28063c;

label_0x2805e0: ;
    if (!loading) goto label_0x280618;
    r10 = [self rows];
    r11 = [(id)r10 count];
    goto label_0x28063c;

label_0x28063c: ;
    r12 = [self caption];
    r13 = [(id)r12 setText:((failed != 0) ? @"刷新未完成，可重试" : @"在线观众 · 前9送礼值")];
    if (0) goto label_0x2806c0;
    if (0) goto label_0x2806c8;

label_0x280660: ;
    if (!r5) goto label_0x280668;
    if ((loading & 1)) goto label_0x2806a0;
    r14 = [self table];
    r15 = [(id)r14 refreshControl];
    r16 = [(id)r15 endRefreshing];
    r17 = [NSArray class];
    r18 = DY_SDK_CALL(objc_opt_isKindOfClass, updateRows, r17);
    if (!(r18 & 1)) goto label_0x2806d4;
    r19 = updateRows.copy;
    goto label_0x2806d8;
    if (!0) goto label_0x280660;
    if (r19) goto label_0x280664;
    goto label_0x280668;
    r20 = [self setOfficialRows:NSArray0__struct];
    if (!(r18 & 1)) goto label_0x2806e8;

label_0x2806e8: ;
    r21 = [self officialRows];
    r22 = [self updateDisplayedRows:r21];
    r23 = [self rows];
    r24 = [(id)r23 count];
    if (r24) goto label_0x2807ac;
    r25 = [self state];
    tmp26 = ((authMissing != 0) ? @"可刷新重试，或返回原榜查看" : ((failed != 0) ? @"点击刷新重试，或返回原榜查看" : @"下拉刷新，查看最新观众"));
    tmp27 = ((loading != 0) ? @"正在读取在线观众" : ((authMissing != 0) ? @"登录状态暂不可用" : ((failed != 0) ? @"观众列表读取失败" : @"暂无在线观众数据")));
    r28 = [(id)r25 setTitle:tmp27 detail:((loading != 0) ? @"正在连接本房间贡献数据" : tmp26) loading:loading];

label_0x2807ac: ;
    return;

label_0x280618: ;
label_0x280664: ;
label_0x280668: ;
label_0x2806a0: ;
label_0x2806c0: ;
label_0x2806c8: ;
label_0x2806d4: ;
label_0x2806d8: ;
    return;
}

// [0x2807b8..0x2807c4]
- (id)table {
    return self->_table;
}

// [0x2807c4..0x2807f0]
- (void)setTable:(id)table {
    self->_table = table;
    return;
}

// [0x2807f0..0x2807fc]
- (id)profileTap {
    return self->_profileTap;
}

// [0x2807fc..0x280828]
- (void)setProfileTap:(id)profileTap {
    self->_profileTap = profileTap;
    return;
}

// [0x280828..0x280844]
- (id)touchedCell {
    return self->_touchedCell;
}

// [0x280844..0x280854]
- (void)setTouchedCell:(id)touchedCell {
    self->_touchedCell = touchedCell;
    return;
}

// [0x280854..0x280860]
- (id)touchedRow {
    return self->_touchedRow;
}

// [0x280860..0x28086c]
- (void)setTouchedRow:(id)touchedRow {
    self->_touchedRow = touchedRow;
    return;
}

// [0x28086c..0x280878]
- (id)profileMessage {
    return self->_profileMessage;
}

// [0x280878..0x280884]
- (void)setProfileMessage:(id)profileMessage {
    self->_profileMessage = profileMessage;
    return;
}

// [0x280884..0x280890]
- (double)profileMessageUntil {
    return self->_profileMessageUntil;
}

// [0x280890..0x28089c]
- (void)setProfileMessageUntil:(double)profileMessageUntil {
    self->_profileMessageUntil = profileMessageUntil;
    return;
}

// [0x28089c..0x2808a8]
- (id)state {
    return self->_state;
}

// [0x2808a8..0x2808d4]
- (void)setState:(id)state {
    self->_state = state;
    return;
}

// [0x2808d4..0x2808e0]
- (id)caption {
    return self->_caption;
}

// [0x2808e0..0x28090c]
- (void)setCaption:(id)caption {
    self->_caption = caption;
    return;
}

// [0x28090c..0x280918]
- (id)displayPreferences {
    return self->_displayPreferences;
}

// [0x280918..0x280924]
- (void)setDisplayPreferences:(id)displayPreferences {
    self->_displayPreferences = displayPreferences;
    return;
}

// [0x280924..0x280930]
- (BOOL)displayOnlyUpdate {
    return self->_displayOnlyUpdate;
}

// [0x280930..0x28093c]
- (void)setDisplayOnlyUpdate:(BOOL)displayOnlyUpdate {
    self->_displayOnlyUpdate = displayOnlyUpdate;
    return;
}

// [0x28093c..0x280948]
- (id)original {
    return self->_original;
}

// [0x280948..0x280974]
- (void)setOriginal:(id)original {
    self->_original = original;
    return;
}

// [0x280974..0x280980]
- (id)retry {
    return self->_retry;
}

// [0x280980..0x2809ac]
- (void)setRetry:(id)retry {
    self->_retry = retry;
    return;
}

// [0x2809ac..0x2809b8]
- (id)alternate {
    return self->_alternate;
}

// [0x2809b8..0x2809e4]
- (void)setAlternate:(id)alternate {
    self->_alternate = alternate;
    return;
}

// [0x2809e4..0x2809f0]
- (id)giftList {
    return self->_giftList;
}

// [0x2809f0..0x280a1c]
- (void)setGiftList:(id)giftList {
    self->_giftList = giftList;
    return;
}

// [0x280a1c..0x280a28]
- (BOOL)localMode {
    return self->_localMode;
}

// [0x280a28..0x280a34]
- (void)setLocalMode:(BOOL)localMode {
    self->_localMode = localMode;
    return;
}

// [0x280a34..0x280a40]
- (id /* block */)switchRank {
    return self->_switchRank;
}

// [0x280a40..0x280a4c]
- (void)setSwitchRank:(id /* block */)switchRank {
    self->_switchRank = switchRank;
    return;
}

// [0x280a4c..0x280a58]
- (id)officialRows {
    return self->_officialRows;
}

// [0x280a58..0x280a64]
- (void)setOfficialRows:(id)officialRows {
    self->_officialRows = officialRows;
    return;
}

// [0x280a64..0x280a70]
- (id)rows {
    return self->_rows;
}

// [0x280a70..0x280a7c]
- (void)setRows:(id)rows {
    self->_rows = rows;
    return;
}

// [0x280a7c..0x280a88]
- (id /* block */)refresh {
    return self->_refresh;
}

// [0x280a88..0x280a94]
- (void)setRefresh:(id /* block */)refresh {
    self->_refresh = refresh;
    return;
}

// [0x280a94..0x280aa0]
- (id /* block */)showOriginal {
    return self->_showOriginal;
}

// [0x280aa0..0x280aac]
- (void)setShowOriginal:(id /* block */)showOriginal {
    self->_showOriginal = showOriginal;
    return;
}

// [0x280aac..0x280ab8]
- (id /* block */)loadMore {
    return self->_loadMore;
}

// [0x280ab8..0x280ac4]
- (void)setLoadMore:(id /* block */)loadMore {
    self->_loadMore = loadMore;
    return;
}

// [0x280ac4..0x280ad0]
- (id /* block */)openProfile {
    return self->_openProfile;
}

// [0x280ad0..0x280adc]
- (void)setOpenProfile:(id /* block */)openProfile {
    self->_openProfile = openProfile;
    return;
}

// [0x280adc..0x280ae8]
- (BOOL)hasMore {
    return self->_hasMore;
}

// [0x280ae8..0x280af4]
- (void)setHasMore:(BOOL)hasMore {
    self->_hasMore = hasMore;
    return;
}

// [0x280af4..0x280b00]
- (BOOL)loadingMore {
    return self->_loadingMore;
}

// [0x280b00..0x280b0c]
- (void)setLoadingMore:(BOOL)loadingMore {
    self->_loadingMore = loadingMore;
    return;
}

// [0x280b0c..0x280b18]
- (BOOL)originalMode {
    return self->_originalMode;
}

// [0x280b18..0x280b8c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
