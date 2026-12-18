//
//  DYins_DIX_Classes.h
//  Subsystem [DIX] — 8 Classes Recovered from DYins.dylib
//
#pragma once
#import "DYinsProtocols.h"

// Binary Class Addr: 0x888e78 | Module: DIX/XStyle | Size: 24 bytes
@interface DIXCustomIconPickerHost : NSObject <PHPickerViewControllerDelegate, UIDocumentPickerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate> {
@public
    NSString *_pendingSlot; // +0x8 (8B)
    id /* block */ _onFinish; // +0x10 (8B)
}
@property (nonatomic, copy) NSString *pendingSlot;
@property (nonatomic, copy) id /* block */ onFinish;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (id)shared; // IMP: 0x486bf8
- (void)pickFromPhotosForSlot:(id)arg1 presenter:(id)arg2 done:(id /* block */)arg3; // IMP: 0x486c80
- (void)pickFromFilesForSlot:(id)arg1 presenter:(id)arg2 done:(id /* block */)arg3; // IMP: 0x486d90
- (void)picker:(id)arg1 didFinishPicking:(id)arg2; // IMP: 0x486e68
- (void)documentPicker:(id)arg1 didPickDocumentsAtURLs:(id)arg2; // IMP: 0x486fa8
- (void)imagePickerController:(id)arg1 didFinishPickingMediaWithInfo:(id)arg2; // IMP: 0x487074
- (id)pendingSlot; // IMP: 0x487214
- (void)setPendingSlot:(id)arg1; // IMP: 0x487218
- (id /* block */)onFinish; // IMP: 0x48721c
- (void)setOnFinish:(id /* block */)arg1; // IMP: 0x487220
@end

// Binary Class Addr: 0x889008 | Module: DIX/XStyle | Size: 16 bytes
@interface DIXPassthroughWindow : UIWindow {
@public
    UIView *_interactiveCardView; // +0x8 (8B)
}
@property (nonatomic, weak) UIView *interactiveCardView;
- (BOOL)canBecomeKeyWindow; // IMP: 0x4a5008
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x4a500c
- (id)interactiveCardView; // IMP: 0x4a50a8
- (void)setInteractiveCardView:(id)arg1; // IMP: 0x4a50c4
@end

// Binary Class Addr: 0x889080 | Module: DIX/XStyle | Size: 136 bytes
@interface DIXStyleLiveAdjustVC : UIViewController <UIGestureRecognizerDelegate> {
@public
    UIVisualEffectView *_panelGlass; // +0x8 (8B)
    UIScrollView *_tabScroll; // +0x10 (8B)
    NSArray *_tabBtns; // +0x18 (8B)
    NSInteger _activeTab; // +0x20 (8B)
    UILabel *_scaleTitleLbl; // +0x28 (8B)
    UILabel *_extraTitleLbl; // +0x30 (8B)
    UISlider *_xSlider; // +0x38 (8B)
    UISlider *_ySlider; // +0x40 (8B)
    UISlider *_scaleSlider; // +0x48 (8B)
    UISlider *_alphaSlider; // +0x50 (8B)
    UISlider *_extraSlider; // +0x58 (8B)
    UILabel *_xValLbl; // +0x60 (8B)
    UILabel *_yValLbl; // +0x68 (8B)
    UILabel *_scaleValLbl; // +0x70 (8B)
    UILabel *_alphaValLbl; // +0x78 (8B)
    UILabel *_extraValLbl; // +0x80 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *panelGlass;
@property (nonatomic, strong) UIScrollView *tabScroll;
@property (nonatomic, strong) NSArray *tabBtns;
@property (nonatomic) NSInteger activeTab;
@property (nonatomic, strong) UILabel *scaleTitleLbl;
@property (nonatomic, strong) UILabel *extraTitleLbl;
@property (nonatomic, strong) UISlider *xSlider;
@property (nonatomic, strong) UISlider *ySlider;
@property (nonatomic, strong) UISlider *scaleSlider;
@property (nonatomic, strong) UISlider *alphaSlider;
@property (nonatomic, strong) UISlider *extraSlider;
@property (nonatomic, strong) UILabel *xValLbl;
@property (nonatomic, strong) UILabel *yValLbl;
@property (nonatomic, strong) UILabel *scaleValLbl;
@property (nonatomic, strong) UILabel *alphaValLbl;
@property (nonatomic, strong) UILabel *extraValLbl;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x4a5f74
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x4a67d8
- (void)handlePanelPan:(id)arg1; // IMP: 0x4a67f4
- (id)addSliderRowTitle:(id)arg1 y:(double)arg2 min:(float)arg3 max:(float)arg4 val:(float)arg5 outTitleLabel:(id *)arg6 outValLabel:(id *)arg7 width:(double)arg8; // IMP: 0x4a6848
- (id)currentPartKey; // IMP: 0x4a6a38
- (void)reloadTabState; // IMP: 0x4a6a9c
- (void)syncLabels; // IMP: 0x4a714c
- (void)handleTabTap:(id)arg1; // IMP: 0x4a7320
- (void)handleSliderChanged; // IMP: 0x4a7348
- (void)handleResetCurrent; // IMP: 0x4a76d8
- (void)handleResetAll; // IMP: 0x4a78a8
- (void)handleDone; // IMP: 0x4a7a28
- (id)panelGlass; // IMP: 0x4a7a68
- (void)setPanelGlass:(id)arg1; // IMP: 0x4a7a74
- (id)tabScroll; // IMP: 0x4a7aa0
- (void)setTabScroll:(id)arg1; // IMP: 0x4a7aac
- (id)tabBtns; // IMP: 0x4a7ad8
- (void)setTabBtns:(id)arg1; // IMP: 0x4a7ae4
- (NSInteger)activeTab; // IMP: 0x4a7b10
- (void)setActiveTab:(NSInteger)arg1; // IMP: 0x4a7b1c
- (id)scaleTitleLbl; // IMP: 0x4a7b28
- (void)setScaleTitleLbl:(id)arg1; // IMP: 0x4a7b34
- (id)extraTitleLbl; // IMP: 0x4a7b60
- (void)setExtraTitleLbl:(id)arg1; // IMP: 0x4a7b6c
- (id)xSlider; // IMP: 0x4a7b98
- (void)setXSlider:(id)arg1; // IMP: 0x4a7ba4
- (id)ySlider; // IMP: 0x4a7bd0
- (void)setYSlider:(id)arg1; // IMP: 0x4a7bdc
- (id)scaleSlider; // IMP: 0x4a7c08
- (void)setScaleSlider:(id)arg1; // IMP: 0x4a7c14
- (id)alphaSlider; // IMP: 0x4a7c40
- (void)setAlphaSlider:(id)arg1; // IMP: 0x4a7c4c
- (id)extraSlider; // IMP: 0x4a7c78
- (void)setExtraSlider:(id)arg1; // IMP: 0x4a7c84
- (id)xValLbl; // IMP: 0x4a7cb0
- (void)setXValLbl:(id)arg1; // IMP: 0x4a7cbc
- (id)yValLbl; // IMP: 0x4a7ce8
- (void)setYValLbl:(id)arg1; // IMP: 0x4a7cf4
- (id)scaleValLbl; // IMP: 0x4a7d20
- (void)setScaleValLbl:(id)arg1; // IMP: 0x4a7d2c
- (id)alphaValLbl; // IMP: 0x4a7d58
- (void)setAlphaValLbl:(id)arg1; // IMP: 0x4a7d64
- (id)extraValLbl; // IMP: 0x4a7d90
- (void)setExtraValLbl:(id)arg1; // IMP: 0x4a7d9c
@end

// Binary Class Addr: 0x8890d0 | Module: DIX/XStyle | Size: 64 bytes
@interface DIXActionPillButton : UIControl {
@public
    BOOL _iconOnlyMode; // +0x8 (1B)
    BOOL _glassInitialized; // +0x9 (1B)
    UIVisualEffectView *_glassBg; // +0x10 (8B)
    UIImageView *_iconIV; // +0x18 (8B)
    UILabel *_countLabel; // +0x20 (8B)
    NSInteger _glassStyleMode; // +0x28 (8B)
    NSInteger _lastAppliedGlassMode; // +0x30 (8B)
    id /* block */ _onTap; // +0x38 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *glassBg;
@property (nonatomic, strong) UIImageView *iconIV;
@property (nonatomic, strong) UILabel *countLabel;
@property (nonatomic) BOOL iconOnlyMode;
@property (nonatomic) NSInteger glassStyleMode;
@property (nonatomic) NSInteger lastAppliedGlassMode;
@property (nonatomic) BOOL glassInitialized;
@property (nonatomic, copy) id /* block */ onTap;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x4a3d24
- (void)handlePressDown; // IMP: 0x4a3f6c
- (void)handlePressUp; // IMP: 0x4a3fb0
- (void)handleTap; // IMP: 0x4a4004
- (void)configureIcon:(id)arg1 tint:(id)arg2 countText:(id)arg3 iconOnly:(BOOL)arg4 glassMode:(NSInteger)arg5; // IMP: 0x4a4050
- (void)didMoveToWindow; // IMP: 0x4a4194
- (void)layoutSubviews; // IMP: 0x4a4248
- (id)glassBg; // IMP: 0x4a4590
- (void)setGlassBg:(id)arg1; // IMP: 0x4a459c
- (id)iconIV; // IMP: 0x4a45c8
- (void)setIconIV:(id)arg1; // IMP: 0x4a45d4
- (id)countLabel; // IMP: 0x4a4600
- (void)setCountLabel:(id)arg1; // IMP: 0x4a460c
- (BOOL)iconOnlyMode; // IMP: 0x4a4638
- (void)setIconOnlyMode:(BOOL)arg1; // IMP: 0x4a4644
- (NSInteger)glassStyleMode; // IMP: 0x4a4650
- (void)setGlassStyleMode:(NSInteger)arg1; // IMP: 0x4a465c
- (NSInteger)lastAppliedGlassMode; // IMP: 0x4a4668
- (void)setLastAppliedGlassMode:(NSInteger)arg1; // IMP: 0x4a4674
- (BOOL)glassInitialized; // IMP: 0x4a4680
- (void)setGlassInitialized:(BOOL)arg1; // IMP: 0x4a468c
- (id /* block */)onTap; // IMP: 0x4a4698
- (void)setOnTap:(id /* block */)arg1; // IMP: 0x4a46a4
@end

// Binary Class Addr: 0x889148 | Module: DIX/XStyle | Size: 56 bytes
@interface DIXCaptionLink : NSObject {
@public
    BOOL _isMention; // +0x8 (1B)
    NSString *_text; // +0x10 (8B)
    NSString *_uid; // +0x18 (8B)
    NSString *_secUID; // +0x20 (8B)
    NSRange _range; // +0x28 (16B)
}
@property (nonatomic) NSRange range;
@property (nonatomic) BOOL isMention;
@property (nonatomic, copy) NSString *text;
@property (nonatomic, copy) NSString *uid;
@property (nonatomic, copy) NSString *secUID;
- (NSRange)range; // IMP: 0x4a1bcc
- (void)setRange:(NSRange)arg1; // IMP: 0x4a1bd4
- (BOOL)isMention; // IMP: 0x4a1bdc
- (void)setIsMention:(BOOL)arg1; // IMP: 0x4a1be0
- (id)text; // IMP: 0x4a1be4
- (void)setText:(id)arg1; // IMP: 0x4a1be8
- (id)uid; // IMP: 0x4a1bec
- (void)setUid:(id)arg1; // IMP: 0x4a1bf0
- (id)secUID; // IMP: 0x4a1bf4
- (void)setSecUID:(id)arg1; // IMP: 0x4a1bf8
@end

// Binary Class Addr: 0x889170 | Module: DIX/XStyle | Size: 544 bytes
@interface DIXFeedBottomOverlay : UIView <UIGestureRecognizerDelegate> {
@public
    BOOL _followGlassReady; // +0x8 (1B)
    BOOL _captionExpanded; // +0x9 (1B)
    BOOL _boundIsLive; // +0xa (1B)
    BOOL _boundHasStory; // +0xb (1B)
    BOOL _isDigged; // +0xc (1B)
    BOOL _isCollected; // +0xd (1B)
    BOOL _isFollowed; // +0xe (1B)
    BOOL _isReposted; // +0xf (1B)
    UIViewController *_interactionVC; // +0x10 (8B)
    UIView *_nativeLikeBtn; // +0x18 (8B)
    UIView *_nativeCommentBtn; // +0x20 (8B)
    UIView *_nativeFavBtn; // +0x28 (8B)
    UIView *_nativeShareBtn; // +0x30 (8B)
    UIView *_nativeMusicBtn; // +0x38 (8B)
    UIView *_nativeAvatarBtn; // +0x40 (8B)
    UIView *_nativeFollowBtn; // +0x48 (8B)
    id _nativeAvatarElement; // +0x50 (8B)
    id _nativeAuthorElement; // +0x58 (8B)
    UIView *_nativeAuthorBtn; // +0x60 (8B)
    UIView *_nativeLeftStack; // +0x68 (8B)
    UIView *_nativeBottomStack; // +0x70 (8B)
    UIView *_nativePoiAnchorView; // +0x78 (8B)
    NSString *_boundPoiID; // +0x80 (8B)
    UIButton *_poiAnchorBtn; // +0x88 (8B)
    UIView *_nativeDanmakuView; // +0x90 (8B)
    UIVisualEffectView *_danmakuGlass; // +0x98 (8B)
    NSInteger _lastDanmakuGlassMode; // +0xa0 (8B)
    UIButton *_danmakuBtn; // +0xa8 (8B)
    UIVisualEffectView *_musicDiscGlass; // +0xb0 (8B)
    UIButton *_musicDiscBtn; // +0xb8 (8B)
    UIImageView *_musicCoverIV; // +0xc0 (8B)
    NSInteger _lastMusicGlassMode; // +0xc8 (8B)
    NSString *_loadedMusicURL; // +0xd0 (8B)
    NSString *_boundMusicID; // +0xd8 (8B)
    UIView *_nativeDescRow; // +0xe0 (8B)
    UIView *_nativeRiskRow; // +0xe8 (8B)
    NSString *_nativeRiskText; // +0xf0 (8B)
    UIView *_authorContainer; // +0xf8 (8B)
    UIButton *_avatarBtn; // +0x100 (8B)
    UIView *_avatarRingView; // +0x108 (8B)
    CAGradientLayer *_avatarRingGrad; // +0x110 (8B)
    UILabel *_avatarLiveBadge; // +0x118 (8B)
    UIImageView *_avatarIV; // +0x120 (8B)
    UIButton *_nicknameBtn; // +0x128 (8B)
    UIImageView *_verifiedBadgeIV; // +0x130 (8B)
    UILabel *_riskPillLabel; // +0x138 (8B)
    UILabel *_riskNoticeLabel; // +0x140 (8B)
    UILabel *_handleLabel; // +0x148 (8B)
    UILabel *_dateInlineLabel; // +0x150 (8B)
    UIVisualEffectView *_followGlass; // +0x158 (8B)
    UIButton *_followPillBtn; // +0x160 (8B)
    UILabel *_captionLabel; // +0x168 (8B)
    UITapGestureRecognizer *_captionTap; // +0x170 (8B)
    UILongPressGestureRecognizer *_captionLongPress; // +0x178 (8B)
    UILongPressGestureRecognizer *_nicknameLongPress; // +0x180 (8B)
    UILabel *_dateBottomLabel; // +0x188 (8B)
    UILabel *_dateFollowLabel; // +0x190 (8B)
    NSString *_rawCaptionText; // +0x198 (8B)
    NSArray *_captionLinks; // +0x1a0 (8B)
    NSUInteger _captionVisibleLen; // +0x1a8 (8B)
    UIView *_actionBar; // +0x1b0 (8B)
    DIXActionPillButton *_commentPill; // +0x1b8 (8B)
    DIXActionPillButton *_repostPill; // +0x1c0 (8B)
    DIXActionPillButton *_likePill; // +0x1c8 (8B)
    DIXActionPillButton *_favPill; // +0x1d0 (8B)
    DIXActionPillButton *_sharePill; // +0x1d8 (8B)
    NSString *_loadedAvatarURL; // +0x1e0 (8B)
    NSString *_boundAwemeID; // +0x1e8 (8B)
    NSString *_boundAuthorID; // +0x1f0 (8B)
    NSString *_boundAuthorSecUID; // +0x1f8 (8B)
    id _boundAuthorModel; // +0x200 (8B)
    NSString *_boundLiveRoomID; // +0x208 (8B)
    NSInteger _likedPresetIdx; // +0x210 (8B)
    NSString *_lastLayoutSig; // +0x218 (8B)
}
@property (nonatomic, weak) UIViewController *interactionVC;
@property (nonatomic, weak) UIView *nativeLikeBtn;
@property (nonatomic, weak) UIView *nativeCommentBtn;
@property (nonatomic, weak) UIView *nativeFavBtn;
@property (nonatomic, weak) UIView *nativeShareBtn;
@property (nonatomic, weak) UIView *nativeMusicBtn;
@property (nonatomic, weak) UIView *nativeAvatarBtn;
@property (nonatomic, weak) UIView *nativeFollowBtn;
@property (nonatomic, weak) id nativeAvatarElement;
@property (nonatomic, weak) id nativeAuthorElement;
@property (nonatomic, weak) UIView *nativeAuthorBtn;
@property (nonatomic, weak) UIView *nativeLeftStack;
@property (nonatomic, weak) UIView *nativeBottomStack;
@property (nonatomic, weak) UIView *nativePoiAnchorView;
@property (nonatomic, copy) NSString *boundPoiID;
@property (nonatomic, strong) UIButton *poiAnchorBtn;
@property (nonatomic, weak) UIView *nativeDanmakuView;
@property (nonatomic, strong) UIVisualEffectView *danmakuGlass;
@property (nonatomic) NSInteger lastDanmakuGlassMode;
@property (nonatomic, strong) UIButton *danmakuBtn;
@property (nonatomic, strong) UIVisualEffectView *musicDiscGlass;
@property (nonatomic, strong) UIButton *musicDiscBtn;
@property (nonatomic, strong) UIImageView *musicCoverIV;
@property (nonatomic) NSInteger lastMusicGlassMode;
@property (nonatomic, copy) NSString *loadedMusicURL;
@property (nonatomic, copy) NSString *boundMusicID;
@property (nonatomic, weak) UIView *nativeDescRow;
@property (nonatomic, weak) UIView *nativeRiskRow;
@property (nonatomic, copy) NSString *nativeRiskText;
@property (nonatomic, strong) UIView *authorContainer;
@property (nonatomic, strong) UIButton *avatarBtn;
@property (nonatomic, strong) UIView *avatarRingView;
@property (nonatomic, strong) CAGradientLayer *avatarRingGrad;
@property (nonatomic, strong) UILabel *avatarLiveBadge;
@property (nonatomic, strong) UIImageView *avatarIV;
@property (nonatomic, strong) UIButton *nicknameBtn;
@property (nonatomic, strong) UIImageView *verifiedBadgeIV;
@property (nonatomic, strong) UILabel *riskPillLabel;
@property (nonatomic, strong) UILabel *riskNoticeLabel;
@property (nonatomic, strong) UILabel *handleLabel;
@property (nonatomic, strong) UILabel *dateInlineLabel;
@property (nonatomic, strong) UIVisualEffectView *followGlass;
@property (nonatomic, strong) UIButton *followPillBtn;
@property (nonatomic) BOOL followGlassReady;
@property (nonatomic, strong) UILabel *captionLabel;
@property (nonatomic, strong) UITapGestureRecognizer *captionTap;
@property (nonatomic, strong) UILongPressGestureRecognizer *captionLongPress;
@property (nonatomic, strong) UILongPressGestureRecognizer *nicknameLongPress;
@property (nonatomic, strong) UILabel *dateBottomLabel;
@property (nonatomic, strong) UILabel *dateFollowLabel;
@property (nonatomic) BOOL captionExpanded;
@property (nonatomic, copy) NSString *rawCaptionText;
@property (nonatomic, copy) NSArray *captionLinks;
@property (nonatomic) NSUInteger captionVisibleLen;
@property (nonatomic, strong) UIView *actionBar;
@property (nonatomic, strong) DIXActionPillButton *commentPill;
@property (nonatomic, strong) DIXActionPillButton *repostPill;
@property (nonatomic, strong) DIXActionPillButton *likePill;
@property (nonatomic, strong) DIXActionPillButton *favPill;
@property (nonatomic, strong) DIXActionPillButton *sharePill;
@property (nonatomic, copy) NSString *loadedAvatarURL;
@property (nonatomic, copy) NSString *boundAwemeID;
@property (nonatomic, copy) NSString *boundAuthorID;
@property (nonatomic, copy) NSString *boundAuthorSecUID;
@property (nonatomic, strong) id boundAuthorModel;
@property (nonatomic, copy) NSString *boundLiveRoomID;
@property (nonatomic) BOOL boundIsLive;
@property (nonatomic) BOOL boundHasStory;
@property (nonatomic) BOOL isDigged;
@property (nonatomic) BOOL isCollected;
@property (nonatomic) BOOL isFollowed;
@property (nonatomic) BOOL isReposted;
@property (nonatomic) NSInteger likedPresetIdx;
@property (nonatomic, copy) NSString *lastLayoutSig;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x494bd4
- (void)ensureMusicDiscSpinning; // IMP: 0x49650c
- (void)handleCaptionTap:(id)arg1; // IMP: 0x496618
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x49739c
- (BOOL)gestureRecognizer:(id)arg1 shouldBeRequiredToFailByGestureRecognizer:(id)arg2; // IMP: 0x497468
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x4975d4
- (void)handleCaptionLongPress:(id)arg1; // IMP: 0x49762c
- (void)handleNicknameLongPress:(id)arg1; // IMP: 0x49775c
- (void)didMoveToWindow; // IMP: 0x4978c4
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x497c2c
- (id)currentAwemeModel; // IMP: 0x4981cc
- (void)applyXAvatarRingState; // IMP: 0x498290
- (void)handleAvatarTap; // IMP: 0x498758
- (void)handleAuthorTap; // IMP: 0x498bd0
- (void)handleFollowTap; // IMP: 0x498e10
- (void)executeNativeFollowToggle:(BOOL)arg1; // IMP: 0x498eb0
- (void)updateFollowPillAppearanceAnimated:(BOOL)arg1; // IMP: 0x499014
- (id)freshNativeButtonForSlot:(NSInteger)arg1 fallback:(id)arg2 targetVC:(id *)arg3; // IMP: 0x499070
- (void)handleCommentTap; // IMP: 0x4992e8
- (void)handleRepostTap; // IMP: 0x499408
- (void)handleLikeTap; // IMP: 0x499674
- (void)commitLikeHeartPreset:(NSInteger)arg1; // IMP: 0x49970c
- (void)handleFavTap; // IMP: 0x499778
- (void)handleShareTap; // IMP: 0x49980c
- (void)handleDanmakuTap; // IMP: 0x4999c8
- (void)handlePoiAnchorTap; // IMP: 0x499b00
- (void)handleMusicDiscTap; // IMP: 0x499c84
- (void)updateLikePillVisualWithPreset:(NSInteger)arg1; // IMP: 0x499e20
- (void)updateRepostPillVisual; // IMP: 0x49a2b4
- (void)updateFavPillVisual; // IMP: 0x49a408
- (id)countTextFromNativeButton:(id)arg1 fallbackCount:(NSInteger)arg2; // IMP: 0x49a798
- (void)syncWithInteractionVC:(id)arg1 force:(BOOL)arg2; // IMP: 0x49a8c0
- (id)interactionVC; // IMP: 0x4a0634
- (void)setInteractionVC:(id)arg1; // IMP: 0x4a0650
- (id)nativeLikeBtn; // IMP: 0x4a0660
- (void)setNativeLikeBtn:(id)arg1; // IMP: 0x4a067c
- (id)nativeCommentBtn; // IMP: 0x4a068c
- (void)setNativeCommentBtn:(id)arg1; // IMP: 0x4a06a8
- (id)nativeFavBtn; // IMP: 0x4a06b8
- (void)setNativeFavBtn:(id)arg1; // IMP: 0x4a06d4
- (id)nativeShareBtn; // IMP: 0x4a06e4
- (void)setNativeShareBtn:(id)arg1; // IMP: 0x4a0700
- (id)nativeMusicBtn; // IMP: 0x4a0710
- (void)setNativeMusicBtn:(id)arg1; // IMP: 0x4a072c
- (id)nativeAvatarBtn; // IMP: 0x4a073c
- (void)setNativeAvatarBtn:(id)arg1; // IMP: 0x4a0758
- (id)nativeFollowBtn; // IMP: 0x4a0768
- (void)setNativeFollowBtn:(id)arg1; // IMP: 0x4a0784
- (id)nativeAvatarElement; // IMP: 0x4a0794
- (void)setNativeAvatarElement:(id)arg1; // IMP: 0x4a07b0
- (id)nativeAuthorElement; // IMP: 0x4a07c0
- (void)setNativeAuthorElement:(id)arg1; // IMP: 0x4a07dc
- (id)nativeAuthorBtn; // IMP: 0x4a07ec
- (void)setNativeAuthorBtn:(id)arg1; // IMP: 0x4a0808
- (id)nativeLeftStack; // IMP: 0x4a0818
- (void)setNativeLeftStack:(id)arg1; // IMP: 0x4a0834
- (id)nativeBottomStack; // IMP: 0x4a0844
- (void)setNativeBottomStack:(id)arg1; // IMP: 0x4a0860
- (id)nativePoiAnchorView; // IMP: 0x4a0870
- (void)setNativePoiAnchorView:(id)arg1; // IMP: 0x4a088c
- (id)boundPoiID; // IMP: 0x4a089c
- (void)setBoundPoiID:(id)arg1; // IMP: 0x4a08a8
- (id)poiAnchorBtn; // IMP: 0x4a08b4
- (void)setPoiAnchorBtn:(id)arg1; // IMP: 0x4a08c0
- (id)nativeDanmakuView; // IMP: 0x4a08ec
- (void)setNativeDanmakuView:(id)arg1; // IMP: 0x4a0908
- (id)danmakuGlass; // IMP: 0x4a0918
- (void)setDanmakuGlass:(id)arg1; // IMP: 0x4a0924
- (NSInteger)lastDanmakuGlassMode; // IMP: 0x4a0950
- (void)setLastDanmakuGlassMode:(NSInteger)arg1; // IMP: 0x4a095c
- (id)danmakuBtn; // IMP: 0x4a0968
- (void)setDanmakuBtn:(id)arg1; // IMP: 0x4a0974
- (id)musicDiscGlass; // IMP: 0x4a09a0
- (void)setMusicDiscGlass:(id)arg1; // IMP: 0x4a09ac
- (id)musicDiscBtn; // IMP: 0x4a09d8
- (void)setMusicDiscBtn:(id)arg1; // IMP: 0x4a09e4
- (id)musicCoverIV; // IMP: 0x4a0a10
- (void)setMusicCoverIV:(id)arg1; // IMP: 0x4a0a1c
- (NSInteger)lastMusicGlassMode; // IMP: 0x4a0a48
- (void)setLastMusicGlassMode:(NSInteger)arg1; // IMP: 0x4a0a54
- (id)loadedMusicURL; // IMP: 0x4a0a60
- (void)setLoadedMusicURL:(id)arg1; // IMP: 0x4a0a6c
- (id)boundMusicID; // IMP: 0x4a0a78
- (void)setBoundMusicID:(id)arg1; // IMP: 0x4a0a84
- (id)nativeDescRow; // IMP: 0x4a0a90
- (void)setNativeDescRow:(id)arg1; // IMP: 0x4a0aac
- (id)nativeRiskRow; // IMP: 0x4a0abc
- (void)setNativeRiskRow:(id)arg1; // IMP: 0x4a0ad8
- (id)nativeRiskText; // IMP: 0x4a0ae8
- (void)setNativeRiskText:(id)arg1; // IMP: 0x4a0af4
- (id)authorContainer; // IMP: 0x4a0b00
- (void)setAuthorContainer:(id)arg1; // IMP: 0x4a0b0c
- (id)avatarBtn; // IMP: 0x4a0b38
- (void)setAvatarBtn:(id)arg1; // IMP: 0x4a0b44
- (id)avatarRingView; // IMP: 0x4a0b70
- (void)setAvatarRingView:(id)arg1; // IMP: 0x4a0b7c
- (id)avatarRingGrad; // IMP: 0x4a0ba8
- (void)setAvatarRingGrad:(id)arg1; // IMP: 0x4a0bb4
- (id)avatarLiveBadge; // IMP: 0x4a0be0
- (void)setAvatarLiveBadge:(id)arg1; // IMP: 0x4a0bec
- (id)avatarIV; // IMP: 0x4a0c18
- (void)setAvatarIV:(id)arg1; // IMP: 0x4a0c24
- (id)nicknameBtn; // IMP: 0x4a0c50
- (void)setNicknameBtn:(id)arg1; // IMP: 0x4a0c5c
- (id)verifiedBadgeIV; // IMP: 0x4a0c88
- (void)setVerifiedBadgeIV:(id)arg1; // IMP: 0x4a0c94
- (id)riskPillLabel; // IMP: 0x4a0cc0
- (void)setRiskPillLabel:(id)arg1; // IMP: 0x4a0ccc
- (id)riskNoticeLabel; // IMP: 0x4a0cf8
- (void)setRiskNoticeLabel:(id)arg1; // IMP: 0x4a0d04
- (id)handleLabel; // IMP: 0x4a0d30
- (void)setHandleLabel:(id)arg1; // IMP: 0x4a0d3c
- (id)dateInlineLabel; // IMP: 0x4a0d68
- (void)setDateInlineLabel:(id)arg1; // IMP: 0x4a0d74
- (id)followGlass; // IMP: 0x4a0da0
- (void)setFollowGlass:(id)arg1; // IMP: 0x4a0dac
- (id)followPillBtn; // IMP: 0x4a0dd8
- (void)setFollowPillBtn:(id)arg1; // IMP: 0x4a0de4
- (BOOL)followGlassReady; // IMP: 0x4a0e10
- (void)setFollowGlassReady:(BOOL)arg1; // IMP: 0x4a0e1c
- (id)captionLabel; // IMP: 0x4a0e28
- (void)setCaptionLabel:(id)arg1; // IMP: 0x4a0e34
- (id)captionTap; // IMP: 0x4a0e60
- (void)setCaptionTap:(id)arg1; // IMP: 0x4a0e6c
- (id)captionLongPress; // IMP: 0x4a0e98
- (void)setCaptionLongPress:(id)arg1; // IMP: 0x4a0ea4
- (id)nicknameLongPress; // IMP: 0x4a0ed0
- (void)setNicknameLongPress:(id)arg1; // IMP: 0x4a0edc
- (id)dateBottomLabel; // IMP: 0x4a0f08
- (void)setDateBottomLabel:(id)arg1; // IMP: 0x4a0f14
- (id)dateFollowLabel; // IMP: 0x4a0f40
- (void)setDateFollowLabel:(id)arg1; // IMP: 0x4a0f4c
- (BOOL)captionExpanded; // IMP: 0x4a0f78
- (void)setCaptionExpanded:(BOOL)arg1; // IMP: 0x4a0f84
- (id)rawCaptionText; // IMP: 0x4a0f90
- (void)setRawCaptionText:(id)arg1; // IMP: 0x4a0f9c
- (id)captionLinks; // IMP: 0x4a0fa8
- (void)setCaptionLinks:(id)arg1; // IMP: 0x4a0fb4
- (NSUInteger)captionVisibleLen; // IMP: 0x4a0fc0
- (void)setCaptionVisibleLen:(NSUInteger)arg1; // IMP: 0x4a0fcc
- (id)actionBar; // IMP: 0x4a0fd8
- (void)setActionBar:(id)arg1; // IMP: 0x4a0fe4
- (id)commentPill; // IMP: 0x4a1010
- (void)setCommentPill:(id)arg1; // IMP: 0x4a101c
- (id)repostPill; // IMP: 0x4a1048
- (void)setRepostPill:(id)arg1; // IMP: 0x4a1054
- (id)likePill; // IMP: 0x4a1080
- (void)setLikePill:(id)arg1; // IMP: 0x4a108c
- (id)favPill; // IMP: 0x4a10b8
- (void)setFavPill:(id)arg1; // IMP: 0x4a10c4
- (id)sharePill; // IMP: 0x4a10f0
- (void)setSharePill:(id)arg1; // IMP: 0x4a10fc
- (id)loadedAvatarURL; // IMP: 0x4a1128
- (void)setLoadedAvatarURL:(id)arg1; // IMP: 0x4a1134
- (id)boundAwemeID; // IMP: 0x4a1140
- (void)setBoundAwemeID:(id)arg1; // IMP: 0x4a114c
- (id)boundAuthorID; // IMP: 0x4a1158
- (void)setBoundAuthorID:(id)arg1; // IMP: 0x4a1164
- (id)boundAuthorSecUID; // IMP: 0x4a1170
- (void)setBoundAuthorSecUID:(id)arg1; // IMP: 0x4a117c
- (id)boundAuthorModel; // IMP: 0x4a1188
- (void)setBoundAuthorModel:(id)arg1; // IMP: 0x4a1194
- (id)boundLiveRoomID; // IMP: 0x4a11c0
- (void)setBoundLiveRoomID:(id)arg1; // IMP: 0x4a11cc
- (BOOL)boundIsLive; // IMP: 0x4a11d8
- (void)setBoundIsLive:(BOOL)arg1; // IMP: 0x4a11e4
- (BOOL)boundHasStory; // IMP: 0x4a11f0
- (void)setBoundHasStory:(BOOL)arg1; // IMP: 0x4a11fc
- (BOOL)isDigged; // IMP: 0x4a1208
- (void)setIsDigged:(BOOL)arg1; // IMP: 0x4a1214
- (BOOL)isCollected; // IMP: 0x4a1220
- (void)setIsCollected:(BOOL)arg1; // IMP: 0x4a122c
- (BOOL)isFollowed; // IMP: 0x4a1238
- (void)setIsFollowed:(BOOL)arg1; // IMP: 0x4a1244
- (BOOL)isReposted; // IMP: 0x4a1250
- (void)setIsReposted:(BOOL)arg1; // IMP: 0x4a125c
- (NSInteger)likedPresetIdx; // IMP: 0x4a1268
- (void)setLikedPresetIdx:(NSInteger)arg1; // IMP: 0x4a1274
- (id)lastLayoutSig; // IMP: 0x4a1280
- (void)setLastLayoutSig:(id)arg1; // IMP: 0x4a128c
@end

// Binary Class Addr: 0x8891c0 | Module: DIX/XStyle | Size: 56 bytes
@interface DIXHalfSwitchSheet : UIViewController {
@public
    NSString *_sheetTitle; // +0x8 (8B)
    NSArray *_items; // +0x10 (8B)
    id /* block */ _onChanged; // +0x18 (8B)
    UIView *_dimView; // +0x20 (8B)
    UIView *_panelView; // +0x28 (8B)
    double _panelHeight; // +0x30 (8B)
}
@property (nonatomic, copy) NSString *sheetTitle;
@property (nonatomic, copy) NSArray *items;
@property (nonatomic, copy) id /* block */ onChanged;
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIView *panelView;
@property (nonatomic) double panelHeight;
- (id)initWithTitle:(id)arg1 items:(id)arg2 onChanged:(id /* block */)arg3; // IMP: 0x4a7e60
- (void)viewDidLoad; // IMP: 0x4a7ef0
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x4a862c
- (void)handleSwitch:(id)arg1; // IMP: 0x4a86c8
- (void)dismissSheet; // IMP: 0x4a87e4
- (id)sheetTitle; // IMP: 0x4a887c
- (void)setSheetTitle:(id)arg1; // IMP: 0x4a8888
- (id)items; // IMP: 0x4a8894
- (void)setItems:(id)arg1; // IMP: 0x4a88a0
- (id /* block */)onChanged; // IMP: 0x4a88ac
- (void)setOnChanged:(id /* block */)arg1; // IMP: 0x4a88b8
- (id)dimView; // IMP: 0x4a88c4
- (void)setDimView:(id)arg1; // IMP: 0x4a88d0
- (id)panelView; // IMP: 0x4a88fc
- (void)setPanelView:(id)arg1; // IMP: 0x4a8908
- (double)panelHeight; // IMP: 0x4a8934
- (void)setPanelHeight:(double)arg1; // IMP: 0x4a8940
@end

// Binary Class Addr: 0x889210 | Module: DIX/XStyle | Size: 152 bytes
@interface DIXActionOrderHalfSheet : UIViewController {
@public
    NSString *_sheetTitle; // +0x8 (8B)
    NSString *_prefKey; // +0x10 (8B)
    NSArray *_defaultOrder; // +0x18 (8B)
    NSDictionary *_titlesMap; // +0x20 (8B)
    NSDictionary *_iconsMap; // +0x28 (8B)
    id /* block */ _onChanged; // +0x30 (8B)
    UIView *_dimView; // +0x38 (8B)
    UIView *_panelView; // +0x40 (8B)
    double _panelHeight; // +0x48 (8B)
    NSMutableArray *_order; // +0x50 (8B)
    NSMutableArray *_rowCards; // +0x58 (8B)
    double _rowsTopY; // +0x60 (8B)
    double _rowStep; // +0x68 (8B)
    NSInteger _dragIdx; // +0x70 (8B)
    CGPoint _dragStartCenter; // +0x78 (16B)
    CGPoint _dragStartTouch; // +0x88 (16B)
}
@property (nonatomic, copy) NSString *sheetTitle;
@property (nonatomic, copy) NSString *prefKey;
@property (nonatomic, copy) NSArray *defaultOrder;
@property (nonatomic, copy) NSDictionary *titlesMap;
@property (nonatomic, copy) NSDictionary *iconsMap;
@property (nonatomic, copy) id /* block */ onChanged;
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIView *panelView;
@property (nonatomic) double panelHeight;
@property (nonatomic, strong) NSMutableArray *order;
@property (nonatomic, strong) NSMutableArray *rowCards;
@property (nonatomic) double rowsTopY;
@property (nonatomic) double rowStep;
@property (nonatomic) NSInteger dragIdx;
@property (nonatomic) CGPoint dragStartCenter;
@property (nonatomic) CGPoint dragStartTouch;
- (id)init; // IMP: 0x4a8be0
- (void)viewDidLoad; // IMP: 0x4a8c38
- (void)rebuildRowCardsWidth:(double)arg1 pad:(double)arg2 rowH:(double)arg3; // IMP: 0x4a93ec
- (void)handleLongPressDrag:(id)arg1; // IMP: 0x4a98a0
- (void)resetOrder; // IMP: 0x4a9d78
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x4a9e90
- (void)dismissSheet; // IMP: 0x4a9f2c
- (id)sheetTitle; // IMP: 0x4a9fc4
- (void)setSheetTitle:(id)arg1; // IMP: 0x4a9fd0
- (id)prefKey; // IMP: 0x4a9fdc
- (void)setPrefKey:(id)arg1; // IMP: 0x4a9fe8
- (id)defaultOrder; // IMP: 0x4a9ff4
- (void)setDefaultOrder:(id)arg1; // IMP: 0x4aa000
- (id)titlesMap; // IMP: 0x4aa00c
- (void)setTitlesMap:(id)arg1; // IMP: 0x4aa018
- (id)iconsMap; // IMP: 0x4aa024
- (void)setIconsMap:(id)arg1; // IMP: 0x4aa030
- (id /* block */)onChanged; // IMP: 0x4aa03c
- (void)setOnChanged:(id /* block */)arg1; // IMP: 0x4aa048
- (id)dimView; // IMP: 0x4aa054
- (void)setDimView:(id)arg1; // IMP: 0x4aa060
- (id)panelView; // IMP: 0x4aa08c
- (void)setPanelView:(id)arg1; // IMP: 0x4aa098
- (double)panelHeight; // IMP: 0x4aa0c4
- (void)setPanelHeight:(double)arg1; // IMP: 0x4aa0d0
- (id)order; // IMP: 0x4aa0dc
- (void)setOrder:(id)arg1; // IMP: 0x4aa0e8
- (id)rowCards; // IMP: 0x4aa114
- (void)setRowCards:(id)arg1; // IMP: 0x4aa120
- (double)rowsTopY; // IMP: 0x4aa14c
- (void)setRowsTopY:(double)arg1; // IMP: 0x4aa158
- (double)rowStep; // IMP: 0x4aa164
- (void)setRowStep:(double)arg1; // IMP: 0x4aa170
- (NSInteger)dragIdx; // IMP: 0x4aa17c
- (void)setDragIdx:(NSInteger)arg1; // IMP: 0x4aa188
- (CGPoint)dragStartCenter; // IMP: 0x4aa194
- (void)setDragStartCenter:(CGPoint)arg1; // IMP: 0x4aa1a0
- (CGPoint)dragStartTouch; // IMP: 0x4aa1ac
- (void)setDragStartTouch:(CGPoint)arg1; // IMP: 0x4aa1b8
@end
