//
//  DYins_DIIns_Classes.h
//  Subsystem [DIIns] — 64 Classes Recovered from DYins.dylib
//
#pragma once
#import "DYinsProtocols.h"

// Binary Class Addr: 0x8872d0 | Module: DIIns/PlaybackAndOverlay | Size: 56 bytes
@interface DIInsVariableBlurView : UIVisualEffectView {
@public
    BOOL _usingCAFilter; // +0x8 (1B)
    id _variableBlurFilter; // +0x10 (8B)
    UIView *_fallbackMaskHost; // +0x18 (8B)
    CAGradientLayer *_fallbackMaskLayer; // +0x20 (8B)
    double _lastAppliedH; // +0x28 (8B)
    double _featherTop; // +0x30 (8B)
}
@property (nonatomic, strong) id variableBlurFilter;
@property (nonatomic, strong) UIView *fallbackMaskHost;
@property (nonatomic, strong) CAGradientLayer *fallbackMaskLayer;
@property (nonatomic) double lastAppliedH;
@property (nonatomic) double featherTop;
@property (nonatomic) BOOL usingCAFilter;
- (id)initWithFeatherTop:(double)arg1; // IMP: 0x39872c
- (void)setupCAFilter; // IMP: 0x3987d0
- (id)findBackdropAndHideTintSubviews; // IMP: 0x3989d4
- (void)applyVariableBlurIfNeeded; // IMP: 0x398ae0
- (void)layoutSubviews; // IMP: 0x398f0c
- (void)didMoveToWindow; // IMP: 0x398f3c
- (id)variableBlurFilter; // IMP: 0x398f84
- (void)setVariableBlurFilter:(id)arg1; // IMP: 0x398f90
- (id)fallbackMaskHost; // IMP: 0x398fbc
- (void)setFallbackMaskHost:(id)arg1; // IMP: 0x398fc8
- (id)fallbackMaskLayer; // IMP: 0x398ff4
- (void)setFallbackMaskLayer:(id)arg1; // IMP: 0x399000
- (double)lastAppliedH; // IMP: 0x39902c
- (void)setLastAppliedH:(double)arg1; // IMP: 0x399038
- (double)featherTop; // IMP: 0x399044
- (void)setFeatherTop:(double)arg1; // IMP: 0x399050
- (BOOL)usingCAFilter; // IMP: 0x39905c
- (void)setUsingCAFilter:(BOOL)arg1; // IMP: 0x399068
@end

// Binary Class Addr: 0x887348 | Module: DIIns/PlaybackAndOverlay | Size: 136 bytes
@interface DIInsIGCommentItem : NSObject {
@public
    BOOL _userDigged; // +0x8 (1B)
    BOOL _isSubReply; // +0x9 (1B)
    BOOL _repliesExpanded; // +0xa (1B)
    BOOL _loadingReplies; // +0xb (1B)
    NSString *_cid; // +0x10 (8B)
    NSString *_parentCID; // +0x18 (8B)
    NSString *_uid; // +0x20 (8B)
    NSString *_secUID; // +0x28 (8B)
    NSString *_nickname; // +0x30 (8B)
    NSArray *_avatarURLs; // +0x38 (8B)
    NSString *_text; // +0x40 (8B)
    UIImage *_localAttachImage; // +0x48 (8B)
    NSString *_timeText; // +0x50 (8B)
    NSString *_labelText; // +0x58 (8B)
    NSInteger _diggCount; // +0x60 (8B)
    NSInteger _replyTotal; // +0x68 (8B)
    NSMutableArray *_loadedReplies; // +0x70 (8B)
    double _cachedRowWidth; // +0x78 (8B)
    double _cachedRowHeight; // +0x80 (8B)
}
@property (nonatomic, copy) NSString *cid;
@property (nonatomic, copy) NSString *parentCID;
@property (nonatomic, copy) NSString *uid;
@property (nonatomic, copy) NSString *secUID;
@property (nonatomic, copy) NSString *nickname;
@property (nonatomic, copy) NSArray *avatarURLs;
@property (nonatomic, copy) NSString *text;
@property (nonatomic, strong) UIImage *localAttachImage;
@property (nonatomic, copy) NSString *timeText;
@property (nonatomic, copy) NSString *labelText;
@property (nonatomic) NSInteger diggCount;
@property (nonatomic) BOOL userDigged;
@property (nonatomic) NSInteger replyTotal;
@property (nonatomic) BOOL isSubReply;
@property (nonatomic) BOOL repliesExpanded;
@property (nonatomic) BOOL loadingReplies;
@property (nonatomic, strong) NSMutableArray *loadedReplies;
@property (nonatomic) double cachedRowWidth;
@property (nonatomic) double cachedRowHeight;
- (id)cid; // IMP: 0x39a888
- (void)setCid:(id)arg1; // IMP: 0x39a88c
- (id)parentCID; // IMP: 0x39a890
- (void)setParentCID:(id)arg1; // IMP: 0x39a894
- (id)uid; // IMP: 0x39a898
- (void)setUid:(id)arg1; // IMP: 0x39a89c
- (id)secUID; // IMP: 0x39a8a0
- (void)setSecUID:(id)arg1; // IMP: 0x39a8a4
- (id)nickname; // IMP: 0x39a8a8
- (void)setNickname:(id)arg1; // IMP: 0x39a8ac
- (id)avatarURLs; // IMP: 0x39a8b0
- (void)setAvatarURLs:(id)arg1; // IMP: 0x39a8b4
- (id)text; // IMP: 0x39a8b8
- (void)setText:(id)arg1; // IMP: 0x39a8bc
- (id)localAttachImage; // IMP: 0x39a8c0
- (void)setLocalAttachImage:(id)arg1; // IMP: 0x39a8c4
- (id)timeText; // IMP: 0x39a8e0
- (void)setTimeText:(id)arg1; // IMP: 0x39a8e4
- (id)labelText; // IMP: 0x39a8e8
- (void)setLabelText:(id)arg1; // IMP: 0x39a8ec
- (NSInteger)diggCount; // IMP: 0x39a8f0
- (void)setDiggCount:(NSInteger)arg1; // IMP: 0x39a8f4
- (BOOL)userDigged; // IMP: 0x39a8f8
- (void)setUserDigged:(BOOL)arg1; // IMP: 0x39a8fc
- (NSInteger)replyTotal; // IMP: 0x39a900
- (void)setReplyTotal:(NSInteger)arg1; // IMP: 0x39a904
- (BOOL)isSubReply; // IMP: 0x39a908
- (void)setIsSubReply:(BOOL)arg1; // IMP: 0x39a90c
- (BOOL)repliesExpanded; // IMP: 0x39a910
- (void)setRepliesExpanded:(BOOL)arg1; // IMP: 0x39a914
- (BOOL)loadingReplies; // IMP: 0x39a918
- (void)setLoadingReplies:(BOOL)arg1; // IMP: 0x39a91c
- (id)loadedReplies; // IMP: 0x39a920
- (void)setLoadedReplies:(id)arg1; // IMP: 0x39a924
- (double)cachedRowWidth; // IMP: 0x39a940
- (void)setCachedRowWidth:(double)arg1; // IMP: 0x39a944
- (double)cachedRowHeight; // IMP: 0x39a948
- (void)setCachedRowHeight:(double)arg1; // IMP: 0x39a94c
@end

// Binary Class Addr: 0x887370 | Module: DIIns/PlaybackAndOverlay | Size: 128 bytes
@interface DIInsIGCommentRowCell : UITableViewCell {
@public
    DIInsIGCommentItem *_commentItem; // +0x8 (8B)
    UIImageView *_avatarIV; // +0x10 (8B)
    UILabel *_headerLbl; // +0x18 (8B)
    UILabel *_bodyLbl; // +0x20 (8B)
    UIImageView *_attachIV; // +0x28 (8B)
    UIButton *_replyBtn; // +0x30 (8B)
    UIView *_expandWrap; // +0x38 (8B)
    UIView *_expandDash; // +0x40 (8B)
    UIButton *_expandBtn; // +0x48 (8B)
    UIButton *_likeBtn; // +0x50 (8B)
    UILabel *_likeCntLbl; // +0x58 (8B)
    id /* block */ _onAuthorTap; // +0x60 (8B)
    id /* block */ _onReplyTap; // +0x68 (8B)
    id /* block */ _onExpandTap; // +0x70 (8B)
    id /* block */ _onLikeTap; // +0x78 (8B)
}
@property (nonatomic, strong) DIInsIGCommentItem *commentItem;
@property (nonatomic, strong) UIImageView *avatarIV;
@property (nonatomic, strong) UILabel *headerLbl;
@property (nonatomic, strong) UILabel *bodyLbl;
@property (nonatomic, strong) UIImageView *attachIV;
@property (nonatomic, strong) UIButton *replyBtn;
@property (nonatomic, strong) UIView *expandWrap;
@property (nonatomic, strong) UIView *expandDash;
@property (nonatomic, strong) UIButton *expandBtn;
@property (nonatomic, strong) UIButton *likeBtn;
@property (nonatomic, strong) UILabel *likeCntLbl;
@property (nonatomic, copy) id /* block */ onAuthorTap;
@property (nonatomic, copy) id /* block */ onReplyTap;
@property (nonatomic, copy) id /* block */ onExpandTap;
@property (nonatomic, copy) id /* block */ onLikeTap;
+ (id)bodyAttributedText:(id)arg1 dark:(BOOL)arg2; // IMP: 0x39c534
+ (double)heightForItem:(id)arg1 width:(double)arg2; // IMP: 0x39c66c
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x39a990
- (void)prepareForReuse; // IMP: 0x39ad70
- (void)configureWithItem:(id)arg1 dark:(BOOL)arg2; // IMP: 0x39ae04
- (void)layoutSubviews; // IMP: 0x39b920
- (void)handleAuthor; // IMP: 0x39bcc4
- (void)handleReply; // IMP: 0x39bd40
- (void)handleExpand; // IMP: 0x39bdbc
- (void)handleLike; // IMP: 0x39be38
- (id)commentItem; // IMP: 0x39becc
- (void)setCommentItem:(id)arg1; // IMP: 0x39bed8
- (id)avatarIV; // IMP: 0x39bf04
- (void)setAvatarIV:(id)arg1; // IMP: 0x39bf10
- (id)headerLbl; // IMP: 0x39bf3c
- (void)setHeaderLbl:(id)arg1; // IMP: 0x39bf48
- (id)bodyLbl; // IMP: 0x39bf74
- (void)setBodyLbl:(id)arg1; // IMP: 0x39bf80
- (id)attachIV; // IMP: 0x39bfac
- (void)setAttachIV:(id)arg1; // IMP: 0x39bfb8
- (id)replyBtn; // IMP: 0x39bfe4
- (void)setReplyBtn:(id)arg1; // IMP: 0x39bff0
- (id)expandWrap; // IMP: 0x39c01c
- (void)setExpandWrap:(id)arg1; // IMP: 0x39c028
- (id)expandDash; // IMP: 0x39c054
- (void)setExpandDash:(id)arg1; // IMP: 0x39c060
- (id)expandBtn; // IMP: 0x39c08c
- (void)setExpandBtn:(id)arg1; // IMP: 0x39c098
- (id)likeBtn; // IMP: 0x39c0c4
- (void)setLikeBtn:(id)arg1; // IMP: 0x39c0d0
- (id)likeCntLbl; // IMP: 0x39c0fc
- (void)setLikeCntLbl:(id)arg1; // IMP: 0x39c108
- (id /* block */)onAuthorTap; // IMP: 0x39c134
- (void)setOnAuthorTap:(id /* block */)arg1; // IMP: 0x39c140
- (id /* block */)onReplyTap; // IMP: 0x39c14c
- (void)setOnReplyTap:(id /* block */)arg1; // IMP: 0x39c158
- (id /* block */)onExpandTap; // IMP: 0x39c164
- (void)setOnExpandTap:(id /* block */)arg1; // IMP: 0x39c170
- (id /* block */)onLikeTap; // IMP: 0x39c17c
- (void)setOnLikeTap:(id /* block */)arg1; // IMP: 0x39c188
@end

// Binary Class Addr: 0x8873c0 | Module: DIIns/PlaybackAndOverlay | Size: 392 bytes
@interface DIInsIGCommentSheet : UIView <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate, UIGestureRecognizerDelegate, PHPickerViewControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate> {
@public
    BOOL _dismissing; // +0x8 (1B)
    BOOL _darkMode; // +0x9 (1B)
    BOOL _isRecordingVoice; // +0xa (1B)
    BOOL _emojiPanelOpen; // +0xb (1B)
    BOOL _hasMore; // +0xc (1B)
    BOOL _isLoading; // +0xd (1B)
    BOOL _expandedSheet; // +0xe (1B)
    NSString *_awemeID; // +0x10 (8B)
    NSString *_videoAuthorName; // +0x18 (8B)
    NSString *_videoAuthorUID; // +0x20 (8B)
    NSInteger _totalCount; // +0x28 (8B)
    id /* block */ _onCountChanged; // +0x30 (8B)
    UIView *_dimView; // +0x38 (8B)
    UIView *_sheetView; // +0x40 (8B)
    UIView *_grabberView; // +0x48 (8B)
    UILabel *_titleLbl; // +0x50 (8B)
    UITableView *_tableView; // +0x58 (8B)
    UIActivityIndicatorView *_spinner; // +0x60 (8B)
    UILabel *_emptyLbl; // +0x68 (8B)
    UIView *_composerView; // +0x70 (8B)
    UIView *_composerHairline; // +0x78 (8B)
    UIView *_replyBanner; // +0x80 (8B)
    UILabel *_replyBannerLbl; // +0x88 (8B)
    UIButton *_replyCancelBtn; // +0x90 (8B)
    UIView *_imagePreviewStrip; // +0x98 (8B)
    UIImageView *_imagePreviewIV; // +0xa0 (8B)
    UIButton *_imageRemoveBtn; // +0xa8 (8B)
    UIImage *_pendingAttachImage; // +0xb0 (8B)
    UIView *_voiceBar; // +0xb8 (8B)
    UIView *_voicePulseDot; // +0xc0 (8B)
    UILabel *_voiceTimerLbl; // +0xc8 (8B)
    UIButton *_voiceCancelBtn; // +0xd0 (8B)
    UIButton *_voiceSendBtn; // +0xd8 (8B)
    AVAudioRecorder *_audioRecorder; // +0xe0 (8B)
    NSTimer *_voiceTimer; // +0xe8 (8B)
    NSInteger _voiceSeconds; // +0xf0 (8B)
    UIView *_emojiRow; // +0xf8 (8B)
    NSMutableArray *_emojiButtons; // +0x100 (8B)
    UIButton *_leftAvatarBtn; // +0x108 (8B)
    UIImageView *_myAvatarIV; // +0x110 (8B)
    UIImageView *_avatarMicBadge; // +0x118 (8B)
    UIView *_inputPill; // +0x120 (8B)
    UIButton *_pillLeftMicBtn; // +0x128 (8B)
    UITextField *_inputField; // +0x130 (8B)
    UIButton *_photoBtn; // +0x138 (8B)
    UIButton *_emojiToggleBtn; // +0x140 (8B)
    UIButton *_sendBtn; // +0x148 (8B)
    UIScrollView *_emojiPanel; // +0x150 (8B)
    UILabel *_tipToastLbl; // +0x158 (8B)
    NSMutableArray *_topComments; // +0x160 (8B)
    NSMutableArray *_flatRows; // +0x168 (8B)
    DIInsIGCommentItem *_replyTarget; // +0x170 (8B)
    NSInteger _cursor; // +0x178 (8B)
    double _keyboardH; // +0x180 (8B)
}
@property (nonatomic, copy) NSString *awemeID;
@property (nonatomic, copy) NSString *videoAuthorName;
@property (nonatomic, copy) NSString *videoAuthorUID;
@property (nonatomic) NSInteger totalCount;
@property (nonatomic) BOOL darkMode;
@property (nonatomic, copy) id /* block */ onCountChanged;
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIView *sheetView;
@property (nonatomic, strong) UIView *grabberView;
@property (nonatomic, strong) UILabel *titleLbl;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@property (nonatomic, strong) UILabel *emptyLbl;
@property (nonatomic, strong) UIView *composerView;
@property (nonatomic, strong) UIView *composerHairline;
@property (nonatomic, strong) UIView *replyBanner;
@property (nonatomic, strong) UILabel *replyBannerLbl;
@property (nonatomic, strong) UIButton *replyCancelBtn;
@property (nonatomic, strong) UIView *imagePreviewStrip;
@property (nonatomic, strong) UIImageView *imagePreviewIV;
@property (nonatomic, strong) UIButton *imageRemoveBtn;
@property (nonatomic, strong) UIImage *pendingAttachImage;
@property (nonatomic, strong) UIView *voiceBar;
@property (nonatomic, strong) UIView *voicePulseDot;
@property (nonatomic, strong) UILabel *voiceTimerLbl;
@property (nonatomic, strong) UIButton *voiceCancelBtn;
@property (nonatomic, strong) UIButton *voiceSendBtn;
@property (nonatomic, strong) AVAudioRecorder *audioRecorder;
@property (nonatomic, strong) NSTimer *voiceTimer;
@property (nonatomic) NSInteger voiceSeconds;
@property (nonatomic) BOOL isRecordingVoice;
@property (nonatomic, strong) UIView *emojiRow;
@property (nonatomic, strong) NSMutableArray *emojiButtons;
@property (nonatomic, strong) UIButton *leftAvatarBtn;
@property (nonatomic, strong) UIImageView *myAvatarIV;
@property (nonatomic, strong) UIImageView *avatarMicBadge;
@property (nonatomic, strong) UIView *inputPill;
@property (nonatomic, strong) UIButton *pillLeftMicBtn;
@property (nonatomic, strong) UITextField *inputField;
@property (nonatomic, strong) UIButton *photoBtn;
@property (nonatomic, strong) UIButton *emojiToggleBtn;
@property (nonatomic, strong) UIButton *sendBtn;
@property (nonatomic, strong) UIScrollView *emojiPanel;
@property (nonatomic) BOOL emojiPanelOpen;
@property (nonatomic, strong) UILabel *tipToastLbl;
@property (nonatomic, strong) NSMutableArray *topComments;
@property (nonatomic, strong) NSMutableArray *flatRows;
@property (nonatomic, strong) DIInsIGCommentItem *replyTarget;
@property (nonatomic) NSInteger cursor;
@property (nonatomic) BOOL hasMore;
@property (nonatomic) BOOL isLoading;
@property (nonatomic) BOOL expandedSheet;
@property (nonatomic) double keyboardH;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1 dark:(BOOL)arg2 authorName:(id)arg3; // IMP: 0x39c7f4
- (void)dealloc; // IMP: 0x39def4
- (void)showTipToast:(id)arg1; // IMP: 0x39df5c
- (double)sheetHeightForBoundsH:(double)arg1; // IMP: 0x39e0d8
- (void)layoutSubviews; // IMP: 0x39e110
- (void)animateIn; // IMP: 0x39eb70
- (void)dismissSelf; // IMP: 0x39ec30
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x39ece4
- (void)handleSheetPan:(id)arg1; // IMP: 0x39edc0
- (void)handleKeyboard:(id)arg1; // IMP: 0x39f008
- (void)handleTextChanged; // IMP: 0x39f0bc
- (void)handleEmojiTap:(id)arg1; // IMP: 0x39f0d8
- (void)toggleEmojiPanel; // IMP: 0x39f18c
- (void)openPhotoPicker; // IMP: 0x39f220
- (void)picker:(id)arg1 didFinishPicking:(id)arg2; // IMP: 0x39f324
- (void)imagePickerController:(id)arg1 didFinishPickingMediaWithInfo:(id)arg2; // IMP: 0x39f49c
- (void)imagePickerControllerDidCancel:(id)arg1; // IMP: 0x39f510
- (void)clearPendingImage; // IMP: 0x39f518
- (void)handleLeftAvatarTap; // IMP: 0x39f554
- (void)handleVoiceTrigger; // IMP: 0x39f558
- (void)startVoiceRecording; // IMP: 0x39f600
- (void)cancelVoiceRecording; // IMP: 0x39f8cc
- (void)finishAndSendVoice; // IMP: 0x39f96c
- (void)setReplyTargetItem:(id)arg1; // IMP: 0x39f9e4
- (void)cancelReplyTarget; // IMP: 0x39faa8
- (void)rebuildFlatRows; // IMP: 0x39fab0
- (void)loadCommentsReset:(BOOL)arg1; // IMP: 0x39fbac
- (void)applyLoadedCommentDicts:(id)arg1 json:(id)arg2 reset:(BOOL)arg3; // IMP: 0x39fdd8
- (void)toggleExpandRepliesForItem:(id)arg1; // IMP: 0x3a00ec
- (void)toggleLikeForItem:(id)arg1 button:(id)arg2; // IMP: 0x3a0304
- (void)handleSend; // IMP: 0x3a04f0
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x3a0a98
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x3a0ab0
- (double)tableView:(id)arg1 heightForRowAtIndexPath:(id)arg2; // IMP: 0x3a0adc
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x3a0b80
- (id)awemeID; // IMP: 0x3a0d8c
- (void)setAwemeID:(id)arg1; // IMP: 0x3a0d98
- (id)videoAuthorName; // IMP: 0x3a0da4
- (void)setVideoAuthorName:(id)arg1; // IMP: 0x3a0db0
- (id)videoAuthorUID; // IMP: 0x3a0dbc
- (void)setVideoAuthorUID:(id)arg1; // IMP: 0x3a0dc8
- (NSInteger)totalCount; // IMP: 0x3a0dd4
- (void)setTotalCount:(NSInteger)arg1; // IMP: 0x3a0de0
- (BOOL)darkMode; // IMP: 0x3a0dec
- (void)setDarkMode:(BOOL)arg1; // IMP: 0x3a0df8
- (id /* block */)onCountChanged; // IMP: 0x3a0e04
- (void)setOnCountChanged:(id /* block */)arg1; // IMP: 0x3a0e10
- (id)dimView; // IMP: 0x3a0e1c
- (void)setDimView:(id)arg1; // IMP: 0x3a0e28
- (id)sheetView; // IMP: 0x3a0e54
- (void)setSheetView:(id)arg1; // IMP: 0x3a0e60
- (id)grabberView; // IMP: 0x3a0e8c
- (void)setGrabberView:(id)arg1; // IMP: 0x3a0e98
- (id)titleLbl; // IMP: 0x3a0ec4
- (void)setTitleLbl:(id)arg1; // IMP: 0x3a0ed0
- (id)tableView; // IMP: 0x3a0efc
- (void)setTableView:(id)arg1; // IMP: 0x3a0f08
- (id)spinner; // IMP: 0x3a0f34
- (void)setSpinner:(id)arg1; // IMP: 0x3a0f40
- (id)emptyLbl; // IMP: 0x3a0f6c
- (void)setEmptyLbl:(id)arg1; // IMP: 0x3a0f78
- (id)composerView; // IMP: 0x3a0fa4
- (void)setComposerView:(id)arg1; // IMP: 0x3a0fb0
- (id)composerHairline; // IMP: 0x3a0fdc
- (void)setComposerHairline:(id)arg1; // IMP: 0x3a0fe8
- (id)replyBanner; // IMP: 0x3a1014
- (void)setReplyBanner:(id)arg1; // IMP: 0x3a1020
- (id)replyBannerLbl; // IMP: 0x3a104c
- (void)setReplyBannerLbl:(id)arg1; // IMP: 0x3a1058
- (id)replyCancelBtn; // IMP: 0x3a1084
- (void)setReplyCancelBtn:(id)arg1; // IMP: 0x3a1090
- (id)imagePreviewStrip; // IMP: 0x3a10bc
- (void)setImagePreviewStrip:(id)arg1; // IMP: 0x3a10c8
- (id)imagePreviewIV; // IMP: 0x3a10f4
- (void)setImagePreviewIV:(id)arg1; // IMP: 0x3a1100
- (id)imageRemoveBtn; // IMP: 0x3a112c
- (void)setImageRemoveBtn:(id)arg1; // IMP: 0x3a1138
- (id)pendingAttachImage; // IMP: 0x3a1164
- (void)setPendingAttachImage:(id)arg1; // IMP: 0x3a1170
- (id)voiceBar; // IMP: 0x3a119c
- (void)setVoiceBar:(id)arg1; // IMP: 0x3a11a8
- (id)voicePulseDot; // IMP: 0x3a11d4
- (void)setVoicePulseDot:(id)arg1; // IMP: 0x3a11e0
- (id)voiceTimerLbl; // IMP: 0x3a120c
- (void)setVoiceTimerLbl:(id)arg1; // IMP: 0x3a1218
- (id)voiceCancelBtn; // IMP: 0x3a1244
- (void)setVoiceCancelBtn:(id)arg1; // IMP: 0x3a1250
- (id)voiceSendBtn; // IMP: 0x3a127c
- (void)setVoiceSendBtn:(id)arg1; // IMP: 0x3a1288
- (id)audioRecorder; // IMP: 0x3a12b4
- (void)setAudioRecorder:(id)arg1; // IMP: 0x3a12c0
- (id)voiceTimer; // IMP: 0x3a12ec
- (void)setVoiceTimer:(id)arg1; // IMP: 0x3a12f8
- (NSInteger)voiceSeconds; // IMP: 0x3a1324
- (void)setVoiceSeconds:(NSInteger)arg1; // IMP: 0x3a1330
- (BOOL)isRecordingVoice; // IMP: 0x3a133c
- (void)setIsRecordingVoice:(BOOL)arg1; // IMP: 0x3a1348
- (id)emojiRow; // IMP: 0x3a1354
- (void)setEmojiRow:(id)arg1; // IMP: 0x3a1360
- (id)emojiButtons; // IMP: 0x3a138c
- (void)setEmojiButtons:(id)arg1; // IMP: 0x3a1398
- (id)leftAvatarBtn; // IMP: 0x3a13c4
- (void)setLeftAvatarBtn:(id)arg1; // IMP: 0x3a13d0
- (id)myAvatarIV; // IMP: 0x3a13fc
- (void)setMyAvatarIV:(id)arg1; // IMP: 0x3a1408
- (id)avatarMicBadge; // IMP: 0x3a1434
- (void)setAvatarMicBadge:(id)arg1; // IMP: 0x3a1440
- (id)inputPill; // IMP: 0x3a146c
- (void)setInputPill:(id)arg1; // IMP: 0x3a1478
- (id)pillLeftMicBtn; // IMP: 0x3a14a4
- (void)setPillLeftMicBtn:(id)arg1; // IMP: 0x3a14b0
- (id)inputField; // IMP: 0x3a14dc
- (void)setInputField:(id)arg1; // IMP: 0x3a14e8
- (id)photoBtn; // IMP: 0x3a1514
- (void)setPhotoBtn:(id)arg1; // IMP: 0x3a1520
- (id)emojiToggleBtn; // IMP: 0x3a154c
- (void)setEmojiToggleBtn:(id)arg1; // IMP: 0x3a1558
- (id)sendBtn; // IMP: 0x3a1584
- (void)setSendBtn:(id)arg1; // IMP: 0x3a1590
- (id)emojiPanel; // IMP: 0x3a15bc
- (void)setEmojiPanel:(id)arg1; // IMP: 0x3a15c8
- (BOOL)emojiPanelOpen; // IMP: 0x3a15f4
- (void)setEmojiPanelOpen:(BOOL)arg1; // IMP: 0x3a1600
- (id)tipToastLbl; // IMP: 0x3a160c
- (void)setTipToastLbl:(id)arg1; // IMP: 0x3a1618
- (id)topComments; // IMP: 0x3a1644
- (void)setTopComments:(id)arg1; // IMP: 0x3a1650
- (id)flatRows; // IMP: 0x3a167c
- (void)setFlatRows:(id)arg1; // IMP: 0x3a1688
- (id)replyTarget; // IMP: 0x3a16b4
- (void)setReplyTarget:(id)arg1; // IMP: 0x3a16c0
- (NSInteger)cursor; // IMP: 0x3a16ec
- (void)setCursor:(NSInteger)arg1; // IMP: 0x3a16f8
- (BOOL)hasMore; // IMP: 0x3a1704
- (void)setHasMore:(BOOL)arg1; // IMP: 0x3a1710
- (BOOL)isLoading; // IMP: 0x3a171c
- (void)setIsLoading:(BOOL)arg1; // IMP: 0x3a1728
- (BOOL)expandedSheet; // IMP: 0x3a1734
- (void)setExpandedSheet:(BOOL)arg1; // IMP: 0x3a1740
- (double)keyboardH; // IMP: 0x3a174c
- (void)setKeyboardH:(double)arg1; // IMP: 0x3a1758
@end

// Binary Class Addr: 0x887438 | Module: DIIns/PlaybackAndOverlay | Size: 16 bytes
@interface DIInsNativeCommentLeftActionProxy : NSObject {
@public
    UIView *_inputContainer; // +0x8 (8B)
}
@property (nonatomic, weak) UIView *inputContainer;
- (void)handleLeftActionTap:(id)arg1; // IMP: 0x3a3588
- (id)inputContainer; // IMP: 0x3a35a4
- (void)setInputContainer:(id)arg1; // IMP: 0x3a35b8
@end

// Binary Class Addr: 0x887488 | Module: DIIns/PlaybackAndOverlay | Size: 48 bytes
@interface DIInsParsedStream : NSObject {
@public
    BOOL _copyOnly; // +0x8 (1B)
    NSString *_label; // +0x10 (8B)
    NSString *_detail; // +0x18 (8B)
    NSString *_urlString; // +0x20 (8B)
    NSInteger _kind; // +0x28 (8B)
}
@property (nonatomic, copy) NSString *label;
@property (nonatomic, copy) NSString *detail;
@property (nonatomic, copy) NSString *urlString;
@property (nonatomic) NSInteger kind;
@property (nonatomic) BOOL copyOnly;
- (id)label; // IMP: 0x3a6c0c
- (void)setLabel:(id)arg1; // IMP: 0x3a6c10
- (id)detail; // IMP: 0x3a6c14
- (void)setDetail:(id)arg1; // IMP: 0x3a6c18
- (id)urlString; // IMP: 0x3a6c1c
- (void)setUrlString:(id)arg1; // IMP: 0x3a6c20
- (NSInteger)kind; // IMP: 0x3a6c24
- (void)setKind:(NSInteger)arg1; // IMP: 0x3a6c28
- (BOOL)copyOnly; // IMP: 0x3a6c2c
- (void)setCopyOnly:(BOOL)arg1; // IMP: 0x3a6c30
@end

// Binary Class Addr: 0x8874d8 | Module: DIIns/PlaybackAndOverlay | Size: 56 bytes
@interface DIInsParsedResult : NSObject {
@public
    NSString *_author; // +0x8 (8B)
    NSString *_title; // +0x10 (8B)
    NSString *_createTime; // +0x18 (8B)
    NSString *_workType; // +0x20 (8B)
    NSArray *_stats; // +0x28 (8B)
    NSArray *_streams; // +0x30 (8B)
}
@property (nonatomic, copy) NSString *author;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *createTime;
@property (nonatomic, copy) NSString *workType;
@property (nonatomic, copy) NSArray *stats;
@property (nonatomic, copy) NSArray *streams;
- (id)author; // IMP: 0x3a6c54
- (void)setAuthor:(id)arg1; // IMP: 0x3a6c58
- (id)title; // IMP: 0x3a6c5c
- (void)setTitle:(id)arg1; // IMP: 0x3a6c60
- (id)createTime; // IMP: 0x3a6c64
- (void)setCreateTime:(id)arg1; // IMP: 0x3a6c68
- (id)workType; // IMP: 0x3a6c6c
- (void)setWorkType:(id)arg1; // IMP: 0x3a6c70
- (id)stats; // IMP: 0x3a6c74
- (void)setStats:(id)arg1; // IMP: 0x3a6c78
- (id)streams; // IMP: 0x3a6c7c
- (void)setStreams:(id)arg1; // IMP: 0x3a6c80
@end

// Binary Class Addr: 0x887500 | Module: DIIns/PlaybackAndOverlay | Size: 88 bytes
@interface DIInsCustomParseCardOverlay : UIView <UIGestureRecognizerDelegate> {
@public
    BOOL _lightTheme; // +0x8 (1B)
    BOOL _solidTheme; // +0x9 (1B)
    UIWindowScene *_targetScene; // +0x10 (8B)
    UIVisualEffectView *_cardGlass; // +0x18 (8B)
    UIView *_contentHost; // +0x20 (8B)
    UIActivityIndicatorView *_spinner; // +0x28 (8B)
    UILabel *_statusLabel; // +0x30 (8B)
    UIScrollView *_scrollView; // +0x38 (8B)
    UIStackView *_stackView; // +0x40 (8B)
    NSArray *_streams; // +0x48 (8B)
    NSString *_parsedTitle; // +0x50 (8B)
}
@property (nonatomic, weak) UIWindowScene *targetScene;
@property (nonatomic, strong) UIVisualEffectView *cardGlass;
@property (nonatomic, strong) UIView *contentHost;
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIStackView *stackView;
@property (nonatomic, strong) NSArray *streams;
@property (nonatomic, copy) NSString *parsedTitle;
@property (nonatomic) BOOL lightTheme;
@property (nonatomic) BOOL solidTheme;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3a6cb0
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x3a7208
- (void)handleBgTap:(id)arg1; // IMP: 0x3a723c
- (void)layoutCardWithHeight:(double)arg1; // IMP: 0x3a727c
- (void)showLoadingInWindow:(id)arg1; // IMP: 0x3a7434
- (void)dismissAnimated; // IMP: 0x3a74cc
- (void)handleRowTap:(id)arg1; // IMP: 0x3a7524
- (void)handleRowLongPress:(id)arg1; // IMP: 0x3a7880
- (void)updateWithResult:(id)arg1 error:(id)arg2; // IMP: 0x3a7a60
- (id)targetScene; // IMP: 0x3a899c
- (void)setTargetScene:(id)arg1; // IMP: 0x3a89b8
- (id)cardGlass; // IMP: 0x3a89c8
- (void)setCardGlass:(id)arg1; // IMP: 0x3a89d4
- (id)contentHost; // IMP: 0x3a8a00
- (void)setContentHost:(id)arg1; // IMP: 0x3a8a0c
- (id)spinner; // IMP: 0x3a8a38
- (void)setSpinner:(id)arg1; // IMP: 0x3a8a44
- (id)statusLabel; // IMP: 0x3a8a70
- (void)setStatusLabel:(id)arg1; // IMP: 0x3a8a7c
- (id)scrollView; // IMP: 0x3a8aa8
- (void)setScrollView:(id)arg1; // IMP: 0x3a8ab4
- (id)stackView; // IMP: 0x3a8ae0
- (void)setStackView:(id)arg1; // IMP: 0x3a8aec
- (id)streams; // IMP: 0x3a8b18
- (void)setStreams:(id)arg1; // IMP: 0x3a8b24
- (id)parsedTitle; // IMP: 0x3a8b50
- (void)setParsedTitle:(id)arg1; // IMP: 0x3a8b5c
- (BOOL)lightTheme; // IMP: 0x3a8b68
- (void)setLightTheme:(BOOL)arg1; // IMP: 0x3a8b74
- (BOOL)solidTheme; // IMP: 0x3a8b80
- (void)setSolidTheme:(BOOL)arg1; // IMP: 0x3a8b8c
@end

// Binary Class Addr: 0x887690 | Module: DIIns/EnhancedMore | Size: 152 bytes
@interface DIInsEnhancedMoreMenuOverlay : UIView {
@public
    BOOL _liveMode; // +0x8 (1B)
    UIViewController *_interactionVC; // +0x10 (8B)
    id _explicitAweme; // +0x18 (8B)
    UIView *_dimView; // +0x20 (8B)
    UIView *_shadowHost; // +0x28 (8B)
    UIView *_cardHost; // +0x30 (8B)
    UIScrollView *_scrollView; // +0x38 (8B)
    NSMutableArray *_displayItems; // +0x40 (8B)
    NSMutableArray *_rowViews; // +0x48 (8B)
    NSMutableArray *_dividerViews; // +0x50 (8B)
    NSInteger _subPanelMode; // +0x58 (8B)
    UIView *_draggingRow; // +0x60 (8B)
    NSInteger _draggingIndex; // +0x68 (8B)
    double _dragTouchOffsetY; // +0x70 (8B)
    CGRect _anchorRectInWin; // +0x78 (32B)
}
@property (nonatomic, weak) UIViewController *interactionVC;
@property (nonatomic, strong) id explicitAweme;
@property (nonatomic) BOOL liveMode;
@property (nonatomic) CGRect anchorRectInWin;
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIView *shadowHost;
@property (nonatomic, strong) UIView *cardHost;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) NSMutableArray *displayItems;
@property (nonatomic, strong) NSMutableArray *rowViews;
@property (nonatomic, strong) NSMutableArray *dividerViews;
@property (nonatomic) NSInteger subPanelMode;
@property (nonatomic, strong) UIView *draggingRow;
@property (nonatomic) NSInteger draggingIndex;
@property (nonatomic) double dragTouchOffsetY;
- (id)initWithFrame:(CGRect)arg1 anchorRect:(CGRect)arg2 interactionVC:(id)arg3 explicitAweme:(id)arg4 liveMode:(BOOL)arg5; // IMP: 0x3b4bf8
- (void)layoutSubviews; // IMP: 0x3b51c0
- (void)buildDisplayItems; // IMP: 0x3b51fc
- (id)buildRowForItem:(id)arg1 y:(double)arg2 index:(NSInteger)arg3; // IMP: 0x3b5de4
- (void)clearRowsAndDividers; // IMP: 0x3b604c
- (void)rebuildMenuRows; // IMP: 0x3b6158
- (id)buildSubPanelBackRowWithTitle:(id)arg1 y:(double)arg2; // IMP: 0x3b6300
- (void)showSpeedSelector; // IMP: 0x3b649c
- (id)liveCleanOptionsCatalog; // IMP: 0x3b67dc
- (void)showLiveCleanOptionsPanel; // IMP: 0x3b6988
- (void)handleLiveCleanOptTap:(id)arg1; // IMP: 0x3b6cc0
- (void)showLiveQualitySelector; // IMP: 0x3b6da8
- (void)handleLiveQualityOptionTap:(id)arg1; // IMP: 0x3b7090
- (void)showLiveLocalGiftPanel; // IMP: 0x3b7188
- (void)handleLiveLocalGiftOptTap:(id)arg1; // IMP: 0x3b789c
- (void)showLiveDurationOptionPanel; // IMP: 0x3b7b58
- (void)handleLiveDurationOptionTap:(id)arg1; // IMP: 0x3b7e44
- (void)showLiveSleepTimerPanel; // IMP: 0x3b7f04
- (void)handleLiveSleepTimerTap:(id)arg1; // IMP: 0x3b8204
- (void)handleSubPanelBackTap; // IMP: 0x3b831c
- (void)handleSpeedOptionTap:(id)arg1; // IMP: 0x3b8374
- (void)layoutMenuCard; // IMP: 0x3b8558
- (void)handleRowTap:(id)arg1; // IMP: 0x3b87ec
- (void)handleRowLongPress:(id)arg1; // IMP: 0x3b8ea4
- (void)presentInWindow:(id)arg1; // IMP: 0x3b9530
- (void)dismissAnimated; // IMP: 0x3b95dc
- (id)interactionVC; // IMP: 0x3b9634
- (void)setInteractionVC:(id)arg1; // IMP: 0x3b9650
- (id)explicitAweme; // IMP: 0x3b9660
- (void)setExplicitAweme:(id)arg1; // IMP: 0x3b966c
- (BOOL)liveMode; // IMP: 0x3b9698
- (void)setLiveMode:(BOOL)arg1; // IMP: 0x3b96a4
- (CGRect)anchorRectInWin; // IMP: 0x3b96b0
- (void)setAnchorRectInWin:(CGRect)arg1; // IMP: 0x3b96bc
- (id)dimView; // IMP: 0x3b96c8
- (void)setDimView:(id)arg1; // IMP: 0x3b96d4
- (id)shadowHost; // IMP: 0x3b9700
- (void)setShadowHost:(id)arg1; // IMP: 0x3b970c
- (id)cardHost; // IMP: 0x3b9738
- (void)setCardHost:(id)arg1; // IMP: 0x3b9744
- (id)scrollView; // IMP: 0x3b9770
- (void)setScrollView:(id)arg1; // IMP: 0x3b977c
- (id)displayItems; // IMP: 0x3b97a8
- (void)setDisplayItems:(id)arg1; // IMP: 0x3b97b4
- (id)rowViews; // IMP: 0x3b97e0
- (void)setRowViews:(id)arg1; // IMP: 0x3b97ec
- (id)dividerViews; // IMP: 0x3b9818
- (void)setDividerViews:(id)arg1; // IMP: 0x3b9824
- (NSInteger)subPanelMode; // IMP: 0x3b9850
- (void)setSubPanelMode:(NSInteger)arg1; // IMP: 0x3b985c
- (id)draggingRow; // IMP: 0x3b9868
- (void)setDraggingRow:(id)arg1; // IMP: 0x3b9874
- (NSInteger)draggingIndex; // IMP: 0x3b98a0
- (void)setDraggingIndex:(NSInteger)arg1; // IMP: 0x3b98ac
- (double)dragTouchOffsetY; // IMP: 0x3b98b8
- (void)setDragTouchOffsetY:(double)arg1; // IMP: 0x3b98c4
@end

// Binary Class Addr: 0x887708 | Module: DIIns/EnhancedMore | Size: 64 bytes
@interface DIInsEnhancedMoreRowView : UIView {
@public
    UIButton *_dotBtn; // +0x8 (8B)
    UIImageView *_iconIV; // +0x10 (8B)
    UIViewController *_interactionVC; // +0x18 (8B)
    CGPoint _dragStartWinPt; // +0x20 (16B)
    CGPoint _dragOrigOffset; // +0x30 (16B)
}
@property (nonatomic, strong) UIButton *dotBtn;
@property (nonatomic, strong) UIImageView *iconIV;
@property (nonatomic, weak) UIViewController *interactionVC;
@property (nonatomic) CGPoint dragStartWinPt;
@property (nonatomic) CGPoint dragOrigOffset;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3c1154
- (void)refreshIcon; // IMP: 0x3c1300
- (CGSize)intrinsicContentSize; // IMP: 0x3c1380
- (id)di_screenCoordHost; // IMP: 0x3c139c
- (void)refreshOffsetLayout; // IMP: 0x3c14d0
- (void)layoutSubviews; // IMP: 0x3c178c
- (BOOL)pointInside:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x3c17c0
- (BOOL)isVisiblyActiveInWindow:(id)arg1; // IMP: 0x3c1828
- (BOOL)isWindowPointInHotzone:(CGPoint)arg1; // IMP: 0x3c19bc
- (void)handleTap; // IMP: 0x3c1a58
- (void)handleDragMove:(id)arg1; // IMP: 0x3c1ad0
- (id)dotBtn; // IMP: 0x3c1df4
- (void)setDotBtn:(id)arg1; // IMP: 0x3c1e00
- (id)iconIV; // IMP: 0x3c1e2c
- (void)setIconIV:(id)arg1; // IMP: 0x3c1e38
- (id)interactionVC; // IMP: 0x3c1e64
- (void)setInteractionVC:(id)arg1; // IMP: 0x3c1e80
- (CGPoint)dragStartWinPt; // IMP: 0x3c1e90
- (void)setDragStartWinPt:(CGPoint)arg1; // IMP: 0x3c1e9c
- (CGPoint)dragOrigOffset; // IMP: 0x3c1ea8
- (void)setDragOrigOffset:(CGPoint)arg1; // IMP: 0x3c1eb4
@end

// Binary Class Addr: 0x887780 | Module: DIIns/EnhancedMore | Size: 24 bytes
@interface DIInsEnhancedMoreFloatButton : UIButton {
@public
    UIVisualEffectView *_blurBg; // +0x8 (8B)
    UIImageView *_iconIV; // +0x10 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *blurBg;
@property (nonatomic, strong) UIImageView *iconIV;
- (void)refreshVisualStyle; // IMP: 0x3be2a4
- (void)handleFloatPan:(id)arg1; // IMP: 0x3be568
- (id)blurBg; // IMP: 0x3be670
- (void)setBlurBg:(id)arg1; // IMP: 0x3be67c
- (id)iconIV; // IMP: 0x3be6a8
- (void)setIconIV:(id)arg1; // IMP: 0x3be6b4
@end

// Binary Class Addr: 0x887898 | Module: DIIns/EnhancedMore | Size: 48 bytes
@interface DIInsEnhancedMoreCustomizeVC : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    UITableView *_tableView; // +0x8 (8B)
    NSMutableArray *_order; // +0x10 (8B)
    NSMutableDictionary *_enabledMap; // +0x18 (8B)
    NSMutableArray *_liveOrder; // +0x20 (8B)
    NSMutableDictionary *_liveEnabledMap; // +0x28 (8B)
}
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *order;
@property (nonatomic, strong) NSMutableDictionary *enabledMap;
@property (nonatomic, strong) NSMutableArray *liveOrder;
@property (nonatomic, strong) NSMutableDictionary *liveEnabledMap;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)loadEditableLiveOrder; // IMP: 0x3c83a4
- (void)saveEditableLiveOrder; // IMP: 0x3c83d4
- (void)viewDidLoad; // IMP: 0x3c8510
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x3c8ac0
- (void)resetDefaults; // IMP: 0x3c8b0c
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x3c8c48
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x3c8c4c
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x3c8c7c
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x3c8ca8
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x3c8ce8
- (void)toggleItemSwitch:(id)arg1; // IMP: 0x3c9108
- (void)toggleLiveItemSwitch:(id)arg1; // IMP: 0x3c9208
- (NSInteger)tableView:(id)arg1 editingStyleForRowAtIndexPath:(id)arg2; // IMP: 0x3c9324
- (BOOL)tableView:(id)arg1 shouldIndentWhileEditingRowAtIndexPath:(id)arg2; // IMP: 0x3c9328
- (BOOL)tableView:(id)arg1 canMoveRowAtIndexPath:(id)arg2; // IMP: 0x3c932c
- (id)tableView:(id)arg1 targetIndexPathForMoveFromRowAtIndexPath:(id)arg2 toProposedIndexPath:(id)arg3; // IMP: 0x3c9330
- (void)tableView:(id)arg1 moveRowAtIndexPath:(id)arg2 toIndexPath:(id)arg3; // IMP: 0x3c93f4
- (id)tableView; // IMP: 0x3c9550
- (void)setTableView:(id)arg1; // IMP: 0x3c955c
- (id)order; // IMP: 0x3c9588
- (void)setOrder:(id)arg1; // IMP: 0x3c9594
- (id)enabledMap; // IMP: 0x3c95c0
- (void)setEnabledMap:(id)arg1; // IMP: 0x3c95cc
- (id)liveOrder; // IMP: 0x3c95f8
- (void)setLiveOrder:(id)arg1; // IMP: 0x3c9604
- (id)liveEnabledMap; // IMP: 0x3c9630
- (void)setLiveEnabledMap:(id)arg1; // IMP: 0x3c963c
@end

// Binary Class Addr: 0x887960 | Module: DIIns/PlaybackAndOverlay | Size: 16 bytes
@interface DIInsFakeLongPressGesture : UILongPressGestureRecognizer {
@public
    UIView *_di_hostView; // +0x8 (8B)
}
@property (nonatomic, weak) UIView *di_hostView;
- (NSInteger)state; // IMP: 0x3cc72c
- (id)view; // IMP: 0x3cc730
- (CGPoint)locationInView:(id)arg1; // IMP: 0x3cc734
- (id)di_hostView; // IMP: 0x3cc7a8
- (void)setDi_hostView:(id)arg1; // IMP: 0x3cc7c4
@end

// Binary Class Addr: 0x887988 | Module: DIIns/PlaybackAndOverlay | Size: 64 bytes
@interface DIInsRepostRowView : UIView {
@public
    BOOL _reposted; // +0x8 (1B)
    UIButton *_repostBtn; // +0x10 (8B)
    UILabel *_countLabel; // +0x18 (8B)
    AWEFeedVideoButton *_nativeShareButton; // +0x20 (8B)
    UIViewController *_interactionVC; // +0x28 (8B)
    NSInteger _baseEstimatedCount; // +0x30 (8B)
    NSString *_boundItemID; // +0x38 (8B)
}
@property (nonatomic, strong) UIButton *repostBtn;
@property (nonatomic, strong) UILabel *countLabel;
@property (nonatomic, weak) AWEFeedVideoButton *nativeShareButton;
@property (nonatomic, weak) UIViewController *interactionVC;
@property (nonatomic) BOOL reposted;
@property (nonatomic) NSInteger baseEstimatedCount;
@property (nonatomic, copy) NSString *boundItemID;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3cc7e0
- (void)refreshIcon; // IMP: 0x3cc9e4
- (void)refreshCountDisplay; // IMP: 0x3cca3c
- (void)applyRepostedState:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x3ccbb8
- (void)markRepostedWithAnimation; // IMP: 0x3cccc8
- (void)syncForItemID:(id)arg1 interactionVC:(id)arg2; // IMP: 0x3cccd8
- (CGSize)intrinsicContentSize; // IMP: 0x3cce7c
- (void)layoutSubviews; // IMP: 0x3cce94
- (void)handleRepostTap; // IMP: 0x3ccf48
- (id)repostBtn; // IMP: 0x3cd038
- (void)setRepostBtn:(id)arg1; // IMP: 0x3cd044
- (id)countLabel; // IMP: 0x3cd070
- (void)setCountLabel:(id)arg1; // IMP: 0x3cd07c
- (id)nativeShareButton; // IMP: 0x3cd0a8
- (void)setNativeShareButton:(id)arg1; // IMP: 0x3cd0c4
- (id)interactionVC; // IMP: 0x3cd0d4
- (void)setInteractionVC:(id)arg1; // IMP: 0x3cd0f0
- (BOOL)reposted; // IMP: 0x3cd100
- (void)setReposted:(BOOL)arg1; // IMP: 0x3cd10c
- (NSInteger)baseEstimatedCount; // IMP: 0x3cd118
- (void)setBaseEstimatedCount:(NSInteger)arg1; // IMP: 0x3cd124
- (id)boundItemID; // IMP: 0x3cd130
- (void)setBoundItemID:(id)arg1; // IMP: 0x3cd13c
@end

// Binary Class Addr: 0x8879d8 | Module: DIIns/EnhancedMore | Size: 48 bytes
@interface DIInsMoreHitView : UIView {
@public
    BOOL _trackingTouch; // +0x8 (1B)
    UIImageView *_iconView; // +0x10 (8B)
    id /* block */ _onTap; // +0x18 (8B)
    CGPoint _touchDownPoint; // +0x20 (16B)
}
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic) CGPoint touchDownPoint;
@property (nonatomic) BOOL trackingTouch;
@property (nonatomic, copy) id /* block */ onTap;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3cdf70
- (void)layoutSubviews; // IMP: 0x3ce028
- (BOOL)pointInside:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x3ce094
- (void)touchesBegan:(id)arg1 withEvent:(id)arg2; // IMP: 0x3ce0b8
- (void)touchesMoved:(id)arg1 withEvent:(id)arg2; // IMP: 0x3ce130
- (void)touchesEnded:(id)arg1 withEvent:(id)arg2; // IMP: 0x3ce1e4
- (void)touchesCancelled:(id)arg1 withEvent:(id)arg2; // IMP: 0x3ce274
- (id)iconView; // IMP: 0x3ce2bc
- (void)setIconView:(id)arg1; // IMP: 0x3ce2c8
- (CGPoint)touchDownPoint; // IMP: 0x3ce2f4
- (void)setTouchDownPoint:(CGPoint)arg1; // IMP: 0x3ce300
- (BOOL)trackingTouch; // IMP: 0x3ce30c
- (void)setTrackingTouch:(BOOL)arg1; // IMP: 0x3ce318
- (id /* block */)onTap; // IMP: 0x3ce324
- (void)setOnTap:(id /* block */)arg1; // IMP: 0x3ce330
@end

// Binary Class Addr: 0x887a28 | Module: DIIns/EnhancedMore | Size: 72 bytes
@interface DIInsMoreRowView : UIView {
@public
    BOOL _altShowingMusic; // +0x8 (1B)
    DIInsMoreHitView *_hitView; // +0x10 (8B)
    UIImageView *_musicCoverIV; // +0x18 (8B)
    NSString *_loadedMusicCoverURL; // +0x20 (8B)
    NSString *_currentMusicID; // +0x28 (8B)
    NSInteger _appliedMusicMode; // +0x30 (8B)
    NSTimer *_altTimer; // +0x38 (8B)
    UIViewController *_interactionVC; // +0x40 (8B)
}
@property (nonatomic, strong) DIInsMoreHitView *hitView;
@property (nonatomic, strong) UIImageView *musicCoverIV;
@property (nonatomic, copy) NSString *loadedMusicCoverURL;
@property (nonatomic, copy) NSString *currentMusicID;
@property (nonatomic) NSInteger appliedMusicMode;
@property (nonatomic) BOOL altShowingMusic;
@property (nonatomic, strong) NSTimer *altTimer;
@property (nonatomic, weak) UIViewController *interactionVC;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3ce434
- (void)dealloc; // IMP: 0x3ce60c
- (void)stopAltTimer; // IMP: 0x3ce650
- (void)startAltTimerIfNeeded; // IMP: 0x3ce6a4
- (void)applyAltVisibilityAnimated:(BOOL)arg1; // IMP: 0x3ce7b0
- (void)didMoveToWindow; // IMP: 0x3ce91c
- (void)syncMusicModeForVC:(id)arg1; // IMP: 0x3ce96c
- (CGSize)intrinsicContentSize; // IMP: 0x3cf094
- (void)layoutSubviews; // IMP: 0x3cf0b0
- (BOOL)pointInside:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x3cf18c
- (BOOL)isVisiblyActiveInWindow:(id)arg1; // IMP: 0x3cf1f4
- (BOOL)isWindowPointInHotzone:(CGPoint)arg1; // IMP: 0x3cf388
- (void)handleMoreTap; // IMP: 0x3cf41c
- (id)hitView; // IMP: 0x3cf6b4
- (void)setHitView:(id)arg1; // IMP: 0x3cf6c0
- (id)musicCoverIV; // IMP: 0x3cf6ec
- (void)setMusicCoverIV:(id)arg1; // IMP: 0x3cf6f8
- (id)loadedMusicCoverURL; // IMP: 0x3cf724
- (void)setLoadedMusicCoverURL:(id)arg1; // IMP: 0x3cf730
- (id)currentMusicID; // IMP: 0x3cf73c
- (void)setCurrentMusicID:(id)arg1; // IMP: 0x3cf748
- (NSInteger)appliedMusicMode; // IMP: 0x3cf754
- (void)setAppliedMusicMode:(NSInteger)arg1; // IMP: 0x3cf760
- (BOOL)altShowingMusic; // IMP: 0x3cf76c
- (void)setAltShowingMusic:(BOOL)arg1; // IMP: 0x3cf778
- (id)altTimer; // IMP: 0x3cf784
- (void)setAltTimer:(id)arg1; // IMP: 0x3cf790
- (id)interactionVC; // IMP: 0x3cf7bc
- (void)setInteractionVC:(id)arg1; // IMP: 0x3cf7d8
@end

// Binary Class Addr: 0x887a78 | Module: DIIns/PlaybackAndOverlay | Size: 232 bytes
@interface DIInsAuthorBarView : UIView {
@public
    BOOL _boundHasStory; // +0x8 (1B)
    BOOL _boundIsLive; // +0x9 (1B)
    BOOL _showingFollowedFeedback; // +0xa (1B)
    UIButton *_avatarBtn; // +0x10 (8B)
    UIImageView *_avatarView; // +0x18 (8B)
    CAGradientLayer *_ringGradientLayer; // +0x20 (8B)
    CAShapeLayer *_ringMaskLayer; // +0x28 (8B)
    UIView *_livePulseRing; // +0x30 (8B)
    UIView *_liveBadgeView; // +0x38 (8B)
    CAGradientLayer *_liveBadgeGrad; // +0x40 (8B)
    UILabel *_liveBadgeLabel; // +0x48 (8B)
    NSInteger _ringMode; // +0x50 (8B)
    UIView *_nativeRingTarget; // +0x58 (8B)
    UIButton *_nameBtn; // +0x60 (8B)
    UIButton *_followPill; // +0x68 (8B)
    UILabel *_dateLabel; // +0x70 (8B)
    UILabel *_noticeLabel; // +0x78 (8B)
    NSString *_publishDateText; // +0x80 (8B)
    NSString *_riskNoticeText; // +0x88 (8B)
    UIView *_nativeAvatarTarget; // +0x90 (8B)
    UIView *_nativeFollowTarget; // +0x98 (8B)
    id _nativeAvatarElement; // +0xa0 (8B)
    id _nativeAuthorElement; // +0xa8 (8B)
    UIView *_nativeAuthorButton; // +0xb0 (8B)
    NSString *_boundAuthorID; // +0xb8 (8B)
    NSString *_boundAuthorSecUID; // +0xc0 (8B)
    id _boundAuthorModel; // +0xc8 (8B)
    NSString *_requestedAvatarURL; // +0xd0 (8B)
    NSUInteger _followFeedbackGen; // +0xd8 (8B)
    double _lastMaxWidth; // +0xe0 (8B)
}
@property (nonatomic, strong) UIButton *avatarBtn;
@property (nonatomic, strong) UIImageView *avatarView;
@property (nonatomic, strong) CAGradientLayer *ringGradientLayer;
@property (nonatomic, strong) CAShapeLayer *ringMaskLayer;
@property (nonatomic, strong) UIView *livePulseRing;
@property (nonatomic, strong) UIView *liveBadgeView;
@property (nonatomic, strong) CAGradientLayer *liveBadgeGrad;
@property (nonatomic, strong) UILabel *liveBadgeLabel;
@property (nonatomic) NSInteger ringMode;
@property (nonatomic, weak) UIView *nativeRingTarget;
@property (nonatomic, strong) UIButton *nameBtn;
@property (nonatomic, strong) UIButton *followPill;
@property (nonatomic, strong) UILabel *dateLabel;
@property (nonatomic, strong) UILabel *noticeLabel;
@property (nonatomic, copy) NSString *publishDateText;
@property (nonatomic, copy) NSString *riskNoticeText;
@property (nonatomic, weak) UIView *nativeAvatarTarget;
@property (nonatomic, weak) UIView *nativeFollowTarget;
@property (nonatomic, weak) id nativeAvatarElement;
@property (nonatomic, weak) id nativeAuthorElement;
@property (nonatomic, weak) UIView *nativeAuthorButton;
@property (nonatomic, copy) NSString *boundAuthorID;
@property (nonatomic, copy) NSString *boundAuthorSecUID;
@property (nonatomic, weak) id boundAuthorModel;
@property (nonatomic, copy) NSString *requestedAvatarURL;
@property (nonatomic) BOOL boundHasStory;
@property (nonatomic) BOOL boundIsLive;
@property (nonatomic) BOOL showingFollowedFeedback;
@property (nonatomic) NSUInteger followFeedbackGen;
@property (nonatomic) double lastMaxWidth;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3d0640
- (void)applyRingMode:(NSInteger)arg1; // IMP: 0x3d0d64
- (void)tapAvatar; // IMP: 0x3d13e8
- (void)tapName; // IMP: 0x3d1c14
- (void)tapFollow; // IMP: 0x3d1ef8
- (void)performFollowAction; // IMP: 0x3d1f78
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x3d2538
- (BOOL)pointInside:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x3d2748
- (void)relayoutNameAndFollowWithShowFollow:(BOOL)arg1 followWidth:(double)arg2 maxWidth:(double)arg3; // IMP: 0x3d2944
- (void)layoutWithName:(id)arg1 authorID:(id)arg2 showFollow:(BOOL)arg3 maxWidth:(double)arg4; // IMP: 0x3d3494
- (id)avatarBtn; // IMP: 0x3d3888
- (void)setAvatarBtn:(id)arg1; // IMP: 0x3d3894
- (id)avatarView; // IMP: 0x3d38c0
- (void)setAvatarView:(id)arg1; // IMP: 0x3d38cc
- (id)ringGradientLayer; // IMP: 0x3d38f8
- (void)setRingGradientLayer:(id)arg1; // IMP: 0x3d3904
- (id)ringMaskLayer; // IMP: 0x3d3930
- (void)setRingMaskLayer:(id)arg1; // IMP: 0x3d393c
- (id)livePulseRing; // IMP: 0x3d3968
- (void)setLivePulseRing:(id)arg1; // IMP: 0x3d3974
- (id)liveBadgeView; // IMP: 0x3d39a0
- (void)setLiveBadgeView:(id)arg1; // IMP: 0x3d39ac
- (id)liveBadgeGrad; // IMP: 0x3d39d8
- (void)setLiveBadgeGrad:(id)arg1; // IMP: 0x3d39e4
- (id)liveBadgeLabel; // IMP: 0x3d3a10
- (void)setLiveBadgeLabel:(id)arg1; // IMP: 0x3d3a1c
- (NSInteger)ringMode; // IMP: 0x3d3a48
- (void)setRingMode:(NSInteger)arg1; // IMP: 0x3d3a54
- (id)nativeRingTarget; // IMP: 0x3d3a60
- (void)setNativeRingTarget:(id)arg1; // IMP: 0x3d3a7c
- (id)nameBtn; // IMP: 0x3d3a8c
- (void)setNameBtn:(id)arg1; // IMP: 0x3d3a98
- (id)followPill; // IMP: 0x3d3ac4
- (void)setFollowPill:(id)arg1; // IMP: 0x3d3ad0
- (id)dateLabel; // IMP: 0x3d3afc
- (void)setDateLabel:(id)arg1; // IMP: 0x3d3b08
- (id)noticeLabel; // IMP: 0x3d3b34
- (void)setNoticeLabel:(id)arg1; // IMP: 0x3d3b40
- (id)publishDateText; // IMP: 0x3d3b6c
- (void)setPublishDateText:(id)arg1; // IMP: 0x3d3b78
- (id)riskNoticeText; // IMP: 0x3d3b84
- (void)setRiskNoticeText:(id)arg1; // IMP: 0x3d3b90
- (id)nativeAvatarTarget; // IMP: 0x3d3b9c
- (void)setNativeAvatarTarget:(id)arg1; // IMP: 0x3d3bb8
- (id)nativeFollowTarget; // IMP: 0x3d3bc8
- (void)setNativeFollowTarget:(id)arg1; // IMP: 0x3d3be4
- (id)nativeAvatarElement; // IMP: 0x3d3bf4
- (void)setNativeAvatarElement:(id)arg1; // IMP: 0x3d3c10
- (id)nativeAuthorElement; // IMP: 0x3d3c20
- (void)setNativeAuthorElement:(id)arg1; // IMP: 0x3d3c3c
- (id)nativeAuthorButton; // IMP: 0x3d3c4c
- (void)setNativeAuthorButton:(id)arg1; // IMP: 0x3d3c68
- (id)boundAuthorID; // IMP: 0x3d3c78
- (void)setBoundAuthorID:(id)arg1; // IMP: 0x3d3c84
- (id)boundAuthorSecUID; // IMP: 0x3d3c90
- (void)setBoundAuthorSecUID:(id)arg1; // IMP: 0x3d3c9c
- (id)boundAuthorModel; // IMP: 0x3d3ca8
- (void)setBoundAuthorModel:(id)arg1; // IMP: 0x3d3cc4
- (id)requestedAvatarURL; // IMP: 0x3d3cd4
- (void)setRequestedAvatarURL:(id)arg1; // IMP: 0x3d3ce0
- (BOOL)boundHasStory; // IMP: 0x3d3cec
- (void)setBoundHasStory:(BOOL)arg1; // IMP: 0x3d3cf8
- (BOOL)boundIsLive; // IMP: 0x3d3d04
- (void)setBoundIsLive:(BOOL)arg1; // IMP: 0x3d3d10
- (BOOL)showingFollowedFeedback; // IMP: 0x3d3d1c
- (void)setShowingFollowedFeedback:(BOOL)arg1; // IMP: 0x3d3d28
- (NSUInteger)followFeedbackGen; // IMP: 0x3d3d34
- (void)setFollowFeedbackGen:(NSUInteger)arg1; // IMP: 0x3d3d40
- (double)lastMaxWidth; // IMP: 0x3d3d4c
- (void)setLastMaxWidth:(double)arg1; // IMP: 0x3d3d58
@end

// Binary Class Addr: 0x887ac8 | Module: DIIns/PlaybackAndOverlay | Size: 64 bytes
@interface DIInsCaptionOverlayView : UIView <UIGestureRecognizerDelegate> {
@public
    BOOL _expanded; // +0x8 (1B)
    BOOL _needsMore; // +0x9 (1B)
    UILabel *_singleLineLabel; // +0x10 (8B)
    UIScrollView *_expandedScroll; // +0x18 (8B)
    UILabel *_expandedLabel; // +0x20 (8B)
    NSString *_rawText; // +0x28 (8B)
    double _desiredHeight; // +0x30 (8B)
    id /* block */ _onToggleExpand; // +0x38 (8B)
}
@property (nonatomic, strong) UILabel *singleLineLabel;
@property (nonatomic, strong) UIScrollView *expandedScroll;
@property (nonatomic, strong) UILabel *expandedLabel;
@property (nonatomic, copy) NSString *rawText;
@property (nonatomic) BOOL expanded;
@property (nonatomic) BOOL needsMore;
@property (nonatomic) double desiredHeight;
@property (nonatomic, copy) id /* block */ onToggleExpand;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3d4408
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x3d46ec
- (BOOL)gestureRecognizer:(id)arg1 shouldBeRequiredToFailByGestureRecognizer:(id)arg2; // IMP: 0x3d4734
- (void)handleLongPressCopy:(id)arg1; // IMP: 0x3d47dc
- (void)handleTap:(id)arg1; // IMP: 0x3d4934
- (id)truncatedCaptionForLine:(id)arg1 maxWidth:(double)arg2 font:(id)arg3; // IMP: 0x3d5a60
- (void)updateWithText:(id)arg1 maxWidth:(double)arg2; // IMP: 0x3d5d18
- (id)singleLineLabel; // IMP: 0x3d62d4
- (void)setSingleLineLabel:(id)arg1; // IMP: 0x3d62e0
- (id)expandedScroll; // IMP: 0x3d630c
- (void)setExpandedScroll:(id)arg1; // IMP: 0x3d6318
- (id)expandedLabel; // IMP: 0x3d6344
- (void)setExpandedLabel:(id)arg1; // IMP: 0x3d6350
- (id)rawText; // IMP: 0x3d637c
- (void)setRawText:(id)arg1; // IMP: 0x3d6388
- (BOOL)expanded; // IMP: 0x3d6394
- (void)setExpanded:(BOOL)arg1; // IMP: 0x3d63a0
- (BOOL)needsMore; // IMP: 0x3d63ac
- (void)setNeedsMore:(BOOL)arg1; // IMP: 0x3d63b8
- (double)desiredHeight; // IMP: 0x3d63c4
- (void)setDesiredHeight:(double)arg1; // IMP: 0x3d63d0
- (id /* block */)onToggleExpand; // IMP: 0x3d63dc
- (void)setOnToggleExpand:(id /* block */)arg1; // IMP: 0x3d63e8
@end

// Binary Class Addr: 0x887b18 | Module: DIIns/NavigationAndBars | Size: 64 bytes
@interface DIInsTopBarOverlay : UIView {
@public
    BOOL _titlesHidden; // +0x8 (1B)
    BOOL _toastCovering; // +0x9 (1B)
    UIView *_hostContainer; // +0x10 (8B)
    UIButton *_plusBtn; // +0x18 (8B)
    UIVisualEffectView *_channelGlassView; // +0x20 (8B)
    UIView *_titleGroupView; // +0x28 (8B)
    UIButton *_reelsBtn; // +0x30 (8B)
    UIButton *_friendsBtn; // +0x38 (8B)
}
@property (nonatomic, weak) UIView *hostContainer;
@property (nonatomic, strong) UIButton *plusBtn;
@property (nonatomic, strong) UIVisualEffectView *channelGlassView;
@property (nonatomic, strong) UIView *titleGroupView;
@property (nonatomic, strong) UIButton *reelsBtn;
@property (nonatomic, strong) UIButton *friendsBtn;
@property (nonatomic) BOOL titlesHidden;
@property (nonatomic) BOOL toastCovering;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3d6ee0
- (void)dealloc; // IMP: 0x3d71b4
- (void)handleRepostToastVisibility:(id)arg1; // IMP: 0x3d7204
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x3d724c
- (id)makeTitleButton:(id)arg1 action:(SEL)arg2; // IMP: 0x3d72cc
- (void)setTitlesHidden:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x3d7460
- (id)findTopItemMatching:(id)arg1; // IMP: 0x3d752c
- (void)handlePlusTap; // IMP: 0x3d7710
- (void)handlePlusLongPress:(id)arg1; // IMP: 0x3d7714
- (void)handleReelsTap; // IMP: 0x3d775c
- (void)handleFriendsTap; // IMP: 0x3d77d4
- (void)updateSelectionHighlight; // IMP: 0x3d784c
- (void)syncWithContainer:(id)arg1; // IMP: 0x3d7978
- (id)hostContainer; // IMP: 0x3d7ecc
- (void)setHostContainer:(id)arg1; // IMP: 0x3d7ee8
- (id)plusBtn; // IMP: 0x3d7ef8
- (void)setPlusBtn:(id)arg1; // IMP: 0x3d7f04
- (id)channelGlassView; // IMP: 0x3d7f30
- (void)setChannelGlassView:(id)arg1; // IMP: 0x3d7f3c
- (id)titleGroupView; // IMP: 0x3d7f68
- (void)setTitleGroupView:(id)arg1; // IMP: 0x3d7f74
- (id)reelsBtn; // IMP: 0x3d7fa0
- (void)setReelsBtn:(id)arg1; // IMP: 0x3d7fac
- (id)friendsBtn; // IMP: 0x3d7fd8
- (void)setFriendsBtn:(id)arg1; // IMP: 0x3d7fe4
- (BOOL)titlesHidden; // IMP: 0x3d8010
- (void)setTitlesHidden:(BOOL)arg1; // IMP: 0x3d801c
- (BOOL)toastCovering; // IMP: 0x3d8028
- (void)setToastCovering:(BOOL)arg1; // IMP: 0x3d8034
@end

// Binary Class Addr: 0x887c58 | Module: DIIns/HomeAndReels | Size: 24 bytes
@interface DIInsHomeImageLoader : NSObject {
@public
    NSCache *_cache; // +0x8 (8B)
    NSURLSession *_session; // +0x10 (8B)
}
+ (id)shared; // IMP: 0x3e6c34
- (id)init; // IMP: 0x3e679c
- (id)cachedImageForURL:(id)arg1; // IMP: 0x3e6844
- (void)loadURLs:(id)arg1 index:(NSUInteger)arg2 completion:(id /* block */)arg3; // IMP: 0x3e688c
@end

// Binary Class Addr: 0x887cd0 | Module: DIIns/HomeAndReels | Size: 48 bytes
@interface DIInsHomeTextLink : NSObject {
@public
    BOOL _isMention; // +0x8 (1B)
    NSString *_text; // +0x10 (8B)
    NSString *_targetID; // +0x18 (8B)
    NSRange _range; // +0x20 (16B)
}
@property (nonatomic) NSRange range;
@property (nonatomic) BOOL isMention;
@property (nonatomic, copy) NSString *text;
@property (nonatomic, copy) NSString *targetID;
- (NSRange)range; // IMP: 0x3e6cbc
- (void)setRange:(NSRange)arg1; // IMP: 0x3e6cc4
- (BOOL)isMention; // IMP: 0x3e6ccc
- (void)setIsMention:(BOOL)arg1; // IMP: 0x3e6cd0
- (id)text; // IMP: 0x3e6cd4
- (void)setText:(id)arg1; // IMP: 0x3e6cd8
- (id)targetID; // IMP: 0x3e6cdc
- (void)setTargetID:(id)arg1; // IMP: 0x3e6ce0
@end

// Binary Class Addr: 0x887d20 | Module: DIIns/HomeAndReels | Size: 312 bytes
@interface DIInsHomePostItem : NSObject {
@public
    BOOL _isFollowed; // +0x8 (1B)
    BOOL _isVerified; // +0x9 (1B)
    BOOL _hasActiveStory; // +0xa (1B)
    BOOL _isLiving; // +0xb (1B)
    BOOL _isAlbum; // +0xc (1B)
    BOOL _isLiked; // +0xd (1B)
    BOOL _isCollected; // +0xe (1B)
    BOOL _unmutedByUser; // +0xf (1B)
    BOOL _captionExpanded; // +0x10 (1B)
    BOOL _captionTruncated; // +0x11 (1B)
    BOOL _cachedCapDark; // +0x12 (1B)
    BOOL _cachedCapExpanded; // +0x13 (1B)
    BOOL _needsEntranceAnim; // +0x14 (1B)
    NSString *_itemID; // +0x18 (8B)
    id _rawAwemeModel; // +0x20 (8B)
    id _rawAuthorModel; // +0x28 (8B)
    NSString *_authorUID; // +0x30 (8B)
    NSString *_authorSecUID; // +0x38 (8B)
    NSString *_authorName; // +0x40 (8B)
    NSArray *_authorAvatarURLs; // +0x48 (8B)
    NSString *_captionText; // +0x50 (8B)
    NSArray *_textLinks; // +0x58 (8B)
    NSString *_musicText; // +0x60 (8B)
    NSInteger _createTime; // +0x68 (8B)
    NSString *_ipLocation; // +0x70 (8B)
    NSString *_cityCode; // +0x78 (8B)
    NSString *_region; // +0x80 (8B)
    NSString *_formattedTime; // +0x88 (8B)
    NSArray *_albumImageURLGroups; // +0x90 (8B)
    NSArray *_coverURLs; // +0x98 (8B)
    NSArray *_videoPlayURLs; // +0xa0 (8B)
    NSArray *_musicPlayURLs; // +0xa8 (8B)
    NSInteger _musicBeginTimeMs; // +0xb0 (8B)
    double _mediaAspectRatio; // +0xb8 (8B)
    NSInteger _diggCount; // +0xc0 (8B)
    NSInteger _commentCount; // +0xc8 (8B)
    NSInteger _repostCount; // +0xd0 (8B)
    NSInteger _shareCount; // +0xd8 (8B)
    NSInteger _likedPresetIdx; // +0xe0 (8B)
    NSInteger _userMuteOverride; // +0xe8 (8B)
    NSUInteger _collapsedVisibleLen; // +0xf0 (8B)
    NSAttributedString *_cachedCapAtt; // +0xf8 (8B)
    double _cachedCapWidth; // +0x100 (8B)
    NSInteger _entranceStaggerIdx; // +0x108 (8B)
    NSString *_contentFingerprint; // +0x110 (8B)
    NSString *_riskNoticeText; // +0x118 (8B)
    double _cachedWidth; // +0x120 (8B)
    double _cachedCollapsedH; // +0x128 (8B)
    double _cachedExpandedH; // +0x130 (8B)
}
@property (nonatomic, copy) NSString *itemID;
@property (nonatomic, strong) id rawAwemeModel;
@property (nonatomic, strong) id rawAuthorModel;
@property (nonatomic, copy) NSString *authorUID;
@property (nonatomic, copy) NSString *authorSecUID;
@property (nonatomic, copy) NSString *authorName;
@property (nonatomic, copy) NSArray *authorAvatarURLs;
@property (nonatomic) BOOL isFollowed;
@property (nonatomic) BOOL isVerified;
@property (nonatomic) BOOL hasActiveStory;
@property (nonatomic) BOOL isLiving;
@property (nonatomic, copy) NSString *captionText;
@property (nonatomic, copy) NSArray *textLinks;
@property (nonatomic, copy) NSString *musicText;
@property (nonatomic) NSInteger createTime;
@property (nonatomic, copy) NSString *ipLocation;
@property (nonatomic, copy) NSString *cityCode;
@property (nonatomic, copy) NSString *region;
@property (nonatomic, copy) NSString *formattedTime;
@property (nonatomic) BOOL isAlbum;
@property (nonatomic, copy) NSArray *albumImageURLGroups;
@property (nonatomic, copy) NSArray *coverURLs;
@property (nonatomic, copy) NSArray *videoPlayURLs;
@property (nonatomic, copy) NSArray *musicPlayURLs;
@property (nonatomic) NSInteger musicBeginTimeMs;
@property (nonatomic) double mediaAspectRatio;
@property (nonatomic) NSInteger diggCount;
@property (nonatomic) NSInteger commentCount;
@property (nonatomic) NSInteger repostCount;
@property (nonatomic) NSInteger shareCount;
@property (nonatomic) BOOL isLiked;
@property (nonatomic) NSInteger likedPresetIdx;
@property (nonatomic) BOOL isCollected;
@property (nonatomic) BOOL unmutedByUser;
@property (nonatomic) NSInteger userMuteOverride;
@property (nonatomic) BOOL captionExpanded;
@property (nonatomic) BOOL captionTruncated;
@property (nonatomic) NSUInteger collapsedVisibleLen;
@property (nonatomic, strong) NSAttributedString *cachedCapAtt;
@property (nonatomic) BOOL cachedCapDark;
@property (nonatomic) BOOL cachedCapExpanded;
@property (nonatomic) double cachedCapWidth;
@property (nonatomic) BOOL needsEntranceAnim;
@property (nonatomic) NSInteger entranceStaggerIdx;
@property (nonatomic, copy) NSString *contentFingerprint;
@property (nonatomic, copy) NSString *riskNoticeText;
@property (nonatomic) double cachedWidth;
@property (nonatomic) double cachedCollapsedH;
@property (nonatomic) double cachedExpandedH;
- (id)itemID; // IMP: 0x3e6d00
- (void)setItemID:(id)arg1; // IMP: 0x3e6d04
- (id)rawAwemeModel; // IMP: 0x3e6d08
- (void)setRawAwemeModel:(id)arg1; // IMP: 0x3e6d0c
- (id)rawAuthorModel; // IMP: 0x3e6d28
- (void)setRawAuthorModel:(id)arg1; // IMP: 0x3e6d2c
- (id)authorUID; // IMP: 0x3e6d48
- (void)setAuthorUID:(id)arg1; // IMP: 0x3e6d4c
- (id)authorSecUID; // IMP: 0x3e6d50
- (void)setAuthorSecUID:(id)arg1; // IMP: 0x3e6d54
- (id)authorName; // IMP: 0x3e6d58
- (void)setAuthorName:(id)arg1; // IMP: 0x3e6d5c
- (id)authorAvatarURLs; // IMP: 0x3e6d60
- (void)setAuthorAvatarURLs:(id)arg1; // IMP: 0x3e6d64
- (BOOL)isFollowed; // IMP: 0x3e6d68
- (void)setIsFollowed:(BOOL)arg1; // IMP: 0x3e6d6c
- (BOOL)isVerified; // IMP: 0x3e6d70
- (void)setIsVerified:(BOOL)arg1; // IMP: 0x3e6d74
- (BOOL)hasActiveStory; // IMP: 0x3e6d78
- (void)setHasActiveStory:(BOOL)arg1; // IMP: 0x3e6d7c
- (BOOL)isLiving; // IMP: 0x3e6d80
- (void)setIsLiving:(BOOL)arg1; // IMP: 0x3e6d84
- (id)captionText; // IMP: 0x3e6d88
- (void)setCaptionText:(id)arg1; // IMP: 0x3e6d8c
- (id)textLinks; // IMP: 0x3e6d90
- (void)setTextLinks:(id)arg1; // IMP: 0x3e6d94
- (id)musicText; // IMP: 0x3e6d98
- (void)setMusicText:(id)arg1; // IMP: 0x3e6d9c
- (NSInteger)createTime; // IMP: 0x3e6da0
- (void)setCreateTime:(NSInteger)arg1; // IMP: 0x3e6da4
- (id)ipLocation; // IMP: 0x3e6da8
- (void)setIpLocation:(id)arg1; // IMP: 0x3e6dac
- (id)cityCode; // IMP: 0x3e6db0
- (void)setCityCode:(id)arg1; // IMP: 0x3e6db4
- (id)region; // IMP: 0x3e6db8
- (void)setRegion:(id)arg1; // IMP: 0x3e6dbc
- (id)formattedTime; // IMP: 0x3e6dc0
- (void)setFormattedTime:(id)arg1; // IMP: 0x3e6dc4
- (BOOL)isAlbum; // IMP: 0x3e6dc8
- (void)setIsAlbum:(BOOL)arg1; // IMP: 0x3e6dcc
- (id)albumImageURLGroups; // IMP: 0x3e6dd0
- (void)setAlbumImageURLGroups:(id)arg1; // IMP: 0x3e6dd4
- (id)coverURLs; // IMP: 0x3e6dd8
- (void)setCoverURLs:(id)arg1; // IMP: 0x3e6ddc
- (id)videoPlayURLs; // IMP: 0x3e6de0
- (void)setVideoPlayURLs:(id)arg1; // IMP: 0x3e6de4
- (id)musicPlayURLs; // IMP: 0x3e6de8
- (void)setMusicPlayURLs:(id)arg1; // IMP: 0x3e6dec
- (NSInteger)musicBeginTimeMs; // IMP: 0x3e6df0
- (void)setMusicBeginTimeMs:(NSInteger)arg1; // IMP: 0x3e6df4
- (double)mediaAspectRatio; // IMP: 0x3e6df8
- (void)setMediaAspectRatio:(double)arg1; // IMP: 0x3e6dfc
- (NSInteger)diggCount; // IMP: 0x3e6e00
- (void)setDiggCount:(NSInteger)arg1; // IMP: 0x3e6e04
- (NSInteger)commentCount; // IMP: 0x3e6e08
- (void)setCommentCount:(NSInteger)arg1; // IMP: 0x3e6e0c
- (NSInteger)repostCount; // IMP: 0x3e6e14
- (void)setRepostCount:(NSInteger)arg1; // IMP: 0x3e6e18
- (NSInteger)shareCount; // IMP: 0x3e6e20
- (void)setShareCount:(NSInteger)arg1; // IMP: 0x3e6e24
- (BOOL)isLiked; // IMP: 0x3e6e28
- (void)setIsLiked:(BOOL)arg1; // IMP: 0x3e6e2c
- (NSInteger)likedPresetIdx; // IMP: 0x3e6e30
- (void)setLikedPresetIdx:(NSInteger)arg1; // IMP: 0x3e6e34
- (BOOL)isCollected; // IMP: 0x3e6e38
- (void)setIsCollected:(BOOL)arg1; // IMP: 0x3e6e3c
- (BOOL)unmutedByUser; // IMP: 0x3e6e40
- (void)setUnmutedByUser:(BOOL)arg1; // IMP: 0x3e6e44
- (NSInteger)userMuteOverride; // IMP: 0x3e6e48
- (void)setUserMuteOverride:(NSInteger)arg1; // IMP: 0x3e6e4c
- (BOOL)captionExpanded; // IMP: 0x3e6e50
- (void)setCaptionExpanded:(BOOL)arg1; // IMP: 0x3e6e54
- (BOOL)captionTruncated; // IMP: 0x3e6e58
- (void)setCaptionTruncated:(BOOL)arg1; // IMP: 0x3e6e5c
- (NSUInteger)collapsedVisibleLen; // IMP: 0x3e6e60
- (void)setCollapsedVisibleLen:(NSUInteger)arg1; // IMP: 0x3e6e64
- (id)cachedCapAtt; // IMP: 0x3e6e68
- (void)setCachedCapAtt:(id)arg1; // IMP: 0x3e6e6c
- (BOOL)cachedCapDark; // IMP: 0x3e6e88
- (void)setCachedCapDark:(BOOL)arg1; // IMP: 0x3e6e8c
- (BOOL)cachedCapExpanded; // IMP: 0x3e6e90
- (void)setCachedCapExpanded:(BOOL)arg1; // IMP: 0x3e6e94
- (double)cachedCapWidth; // IMP: 0x3e6e98
- (void)setCachedCapWidth:(double)arg1; // IMP: 0x3e6e9c
- (BOOL)needsEntranceAnim; // IMP: 0x3e6ea0
- (void)setNeedsEntranceAnim:(BOOL)arg1; // IMP: 0x3e6ea4
- (NSInteger)entranceStaggerIdx; // IMP: 0x3e6ea8
- (void)setEntranceStaggerIdx:(NSInteger)arg1; // IMP: 0x3e6eac
- (id)contentFingerprint; // IMP: 0x3e6eb0
- (void)setContentFingerprint:(id)arg1; // IMP: 0x3e6eb4
- (id)riskNoticeText; // IMP: 0x3e6eb8
- (void)setRiskNoticeText:(id)arg1; // IMP: 0x3e6ebc
- (double)cachedWidth; // IMP: 0x3e6ec4
- (void)setCachedWidth:(double)arg1; // IMP: 0x3e6ecc
- (double)cachedCollapsedH; // IMP: 0x3e6ed4
- (void)setCachedCollapsedH:(double)arg1; // IMP: 0x3e6edc
- (double)cachedExpandedH; // IMP: 0x3e6ee4
- (void)setCachedExpandedH:(double)arg1; // IMP: 0x3e6ee8
@end

// Binary Class Addr: 0x887d70 | Module: DIIns/HomeAndReels | Size: 88 bytes
@interface DIInsHomeStoryAuthor : NSObject {
@public
    BOOL _isSelf; // +0x8 (1B)
    BOOL _hasStoryRing; // +0x9 (1B)
    BOOL _isLiving; // +0xa (1B)
    BOOL _isOnline; // +0xb (1B)
    NSString *_uid; // +0x10 (8B)
    NSString *_secUID; // +0x18 (8B)
    id _rawUserObj; // +0x20 (8B)
    NSString *_name; // +0x28 (8B)
    NSArray *_avatarURLs; // +0x30 (8B)
    UIImage *_directAvatarImage; // +0x38 (8B)
    NSString *_liveRoomID; // +0x40 (8B)
    UICollectionView *_skylightCollectionView; // +0x48 (8B)
    NSIndexPath *_skylightIndexPath; // +0x50 (8B)
}
@property (nonatomic, copy) NSString *uid;
@property (nonatomic, copy) NSString *secUID;
@property (nonatomic, strong) id rawUserObj;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSArray *avatarURLs;
@property (nonatomic, strong) UIImage *directAvatarImage;
@property (nonatomic) BOOL isSelf;
@property (nonatomic) BOOL hasStoryRing;
@property (nonatomic) BOOL isLiving;
@property (nonatomic, copy) NSString *liveRoomID;
@property (nonatomic) BOOL isOnline;
@property (nonatomic, weak) UICollectionView *skylightCollectionView;
@property (nonatomic, strong) NSIndexPath *skylightIndexPath;
- (id)uid; // IMP: 0x3e6f5c
- (void)setUid:(id)arg1; // IMP: 0x3e6f60
- (id)secUID; // IMP: 0x3e6f64
- (void)setSecUID:(id)arg1; // IMP: 0x3e6f68
- (id)rawUserObj; // IMP: 0x3e6f6c
- (void)setRawUserObj:(id)arg1; // IMP: 0x3e6f70
- (id)name; // IMP: 0x3e6f8c
- (void)setName:(id)arg1; // IMP: 0x3e6f90
- (id)avatarURLs; // IMP: 0x3e6f94
- (void)setAvatarURLs:(id)arg1; // IMP: 0x3e6f98
- (id)directAvatarImage; // IMP: 0x3e6f9c
- (void)setDirectAvatarImage:(id)arg1; // IMP: 0x3e6fa0
- (BOOL)isSelf; // IMP: 0x3e6fbc
- (void)setIsSelf:(BOOL)arg1; // IMP: 0x3e6fc0
- (BOOL)hasStoryRing; // IMP: 0x3e6fc4
- (void)setHasStoryRing:(BOOL)arg1; // IMP: 0x3e6fc8
- (BOOL)isLiving; // IMP: 0x3e6fcc
- (void)setIsLiving:(BOOL)arg1; // IMP: 0x3e6fd0
- (id)liveRoomID; // IMP: 0x3e6fd4
- (void)setLiveRoomID:(id)arg1; // IMP: 0x3e6fd8
- (BOOL)isOnline; // IMP: 0x3e6fdc
- (void)setIsOnline:(BOOL)arg1; // IMP: 0x3e6fe0
- (id)skylightCollectionView; // IMP: 0x3e6fe4
- (void)setSkylightCollectionView:(id)arg1; // IMP: 0x3e6ff8
- (id)skylightIndexPath; // IMP: 0x3e6ffc
- (void)setSkylightIndexPath:(id)arg1; // IMP: 0x3e7000
@end

// Binary Class Addr: 0x887d98 | Module: DIIns/HomeAndReels | Size: 200 bytes
@interface DIInsHomeFeedStore : NSObject {
@public
    NSMutableSet *_seenIDs; // +0x8 (8B)
    NSMutableSet *_seenFingerprints; // +0x10 (8B)
    NSMutableArray *_recentHistoryOrder; // +0x18 (8B)
    NSMutableSet *_recentHistorySet; // +0x20 (8B)
    NSMutableSet *_preloadedIDs; // +0x28 (8B)
    NSMutableArray *_warmAssets; // +0x30 (8B)
    BOOL _fetchingInitial; // +0x38 (1B)
    BOOL _loadingMore; // +0x39 (1B)
    BOOL _fetchingFollowing; // +0x3a (1B)
    BOOL _fetchingConcern; // +0x3b (1B)
    double _lastFollowingFetchTS; // +0x40 (8B)
    double _lastConcernFetchTS; // +0x48 (8B)
    double _lastSkylightWakeTS; // +0x50 (8B)
    double _lastSkylightHarvestTS; // +0x58 (8B)
    NSInteger _emptyMoreStreak; // +0x60 (8B)
    NSMutableArray *_posts; // +0x68 (8B)
    NSMutableArray *_skylightFriends; // +0x70 (8B)
    NSMutableArray *_followingFriends; // +0x78 (8B)
    NSMutableArray *_concernAuthors; // +0x80 (8B)
    NSInteger _activeSource; // +0x88 (8B)
    id _activeDataController; // +0x90 (8B)
    UIView *_skylightListView; // +0x98 (8B)
    id _dailyPublishBizVM; // +0xa0 (8B)
    UIButton *_nativeSkylightAddBtn; // +0xa8 (8B)
    UICollectionView *_nativeSkylightCV; // +0xb0 (8B)
    id /* block */ _onPostsUpdated; // +0xb8 (8B)
    id /* block */ _onStoriesUpdated; // +0xc0 (8B)
}
@property (nonatomic, assign, readonly) NSMutableArray *posts;
@property (nonatomic, assign, readonly) NSMutableArray *skylightFriends;
@property (nonatomic, assign, readonly) NSMutableArray *followingFriends;
@property (nonatomic, assign, readonly) NSMutableArray *concernAuthors;
@property (nonatomic) NSInteger activeSource;
@property (nonatomic, strong) id activeDataController;
@property (nonatomic, readonly) BOOL isLoadingMore;
@property (nonatomic, weak) UIView *skylightListView;
@property (nonatomic, strong) id dailyPublishBizVM;
@property (nonatomic, weak) UIButton *nativeSkylightAddBtn;
@property (nonatomic, weak) UICollectionView *nativeSkylightCV;
@property (nonatomic, copy) id /* block */ onPostsUpdated;
@property (nonatomic, copy) id /* block */ onStoriesUpdated;
+ (id)shared; // IMP: 0x3f37a0
- (BOOL)isLoadingMore; // IMP: 0x3e7054
- (id)init; // IMP: 0x3e705c
- (id)snapshotKnownItemIDs; // IMP: 0x3e71d8
- (void)recordHistoryID:(id)arg1; // IMP: 0x3e7210
- (void)persistHistoryIfNeeded; // IMP: 0x3e7290
- (NSUInteger)ingestParsedItems:(id)arg1 replace:(BOOL)arg2; // IMP: 0x3e72f0
- (NSUInteger)ingestModels:(id)arg1 replace:(BOOL)arg2; // IMP: 0x3e778c
- (id)createDataControllerForSource:(NSInteger)arg1; // IMP: 0x3e7914
- (void)fetchSource:(NSInteger)arg1 isRefresh:(BOOL)arg2 allowFallback:(BOOL)arg3 completion:(id /* block */)arg4; // IMP: 0x3e7a2c
- (void)startIndependentFetchIfNeeded; // IMP: 0x3e7e90
- (void)switchToSource:(NSInteger)arg1 completion:(id /* block */)arg2; // IMP: 0x3e7f34
- (void)triggerRefreshWithCompletion:(id /* block */)arg1; // IMP: 0x3e7ff0
- (void)triggerLoadMoreWithCompletion:(id /* block */)arg1; // IMP: 0x3e8214
- (void)preloadAroundIndex:(NSUInteger)arg1; // IMP: 0x3e84c8
- (void)ingestSkylightSnapshot:(id)arg1 fromViewComponent:(id)arg2; // IMP: 0x3e8734
- (void)fetchDirectSkylightAndLiveIfNeeded; // IMP: 0x3e89fc
- (void)harvestSkylightFromRootView:(id)arg1; // IMP: 0x3e8d84
- (void)fetchConcernAuthorsIfNeeded; // IMP: 0x3e9b7c
- (void)fetchMyFollowingFriendsIfNeeded; // IMP: 0x3e9cd4
- (void)syncFriendsFromSkylightAndFollowing; // IMP: 0x3e9e60
- (id)storyAuthors; // IMP: 0x3ea210
- (id)posts; // IMP: 0x3ea88c
- (id)skylightFriends; // IMP: 0x3ea890
- (id)followingFriends; // IMP: 0x3ea894
- (id)concernAuthors; // IMP: 0x3ea898
- (NSInteger)activeSource; // IMP: 0x3ea89c
- (void)setActiveSource:(NSInteger)arg1; // IMP: 0x3ea8a0
- (id)activeDataController; // IMP: 0x3ea8a4
- (void)setActiveDataController:(id)arg1; // IMP: 0x3ea8a8
- (id)skylightListView; // IMP: 0x3ea8c4
- (void)setSkylightListView:(id)arg1; // IMP: 0x3ea8d8
- (id)dailyPublishBizVM; // IMP: 0x3ea8dc
- (void)setDailyPublishBizVM:(id)arg1; // IMP: 0x3ea8e0
- (id)nativeSkylightAddBtn; // IMP: 0x3ea8fc
- (void)setNativeSkylightAddBtn:(id)arg1; // IMP: 0x3ea910
- (id)nativeSkylightCV; // IMP: 0x3ea914
- (void)setNativeSkylightCV:(id)arg1; // IMP: 0x3ea928
- (id /* block */)onPostsUpdated; // IMP: 0x3ea92c
- (void)setOnPostsUpdated:(id /* block */)arg1; // IMP: 0x3ea930
- (id /* block */)onStoriesUpdated; // IMP: 0x3ea934
- (void)setOnStoriesUpdated:(id /* block */)arg1; // IMP: 0x3ea938
@end

// Binary Class Addr: 0x887de8 | Module: DIIns/PlaybackAndOverlay | Size: 112 bytes
@interface DIInsFallbackCommentSheet : UIView <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate> {
@public
    BOOL _isDismissing; // +0x8 (1B)
    DIInsHomePostItem *_item; // +0x10 (8B)
    UIView *_dimView; // +0x18 (8B)
    UIView *_sheetView; // +0x20 (8B)
    UILabel *_titleLbl; // +0x28 (8B)
    UITableView *_tableView; // +0x30 (8B)
    UILabel *_emptyLbl; // +0x38 (8B)
    UIView *_inputBar; // +0x40 (8B)
    UITextField *_inputField; // +0x48 (8B)
    UIButton *_sendBtn; // +0x50 (8B)
    NSMutableArray *_comments; // +0x58 (8B)
    id _commentDC; // +0x60 (8B)
    double _keyboardH; // +0x68 (8B)
}
@property (nonatomic, strong) DIInsHomePostItem *item;
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIView *sheetView;
@property (nonatomic, strong) UILabel *titleLbl;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UILabel *emptyLbl;
@property (nonatomic, strong) UIView *inputBar;
@property (nonatomic, strong) UITextField *inputField;
@property (nonatomic, strong) UIButton *sendBtn;
@property (nonatomic, strong) NSMutableArray *comments;
@property (nonatomic, strong) id commentDC;
@property (nonatomic) double keyboardH;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (void)presentForItem:(id)arg1 inWindow:(id)arg2; // IMP: 0x3f57d0
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3f3828
- (void)dealloc; // IMP: 0x3f3e3c
- (void)layoutSubviews; // IMP: 0x3f3e7c
- (void)animateIn; // IMP: 0x3f413c
- (void)dismissSelf; // IMP: 0x3f41dc
- (void)handleSheetPan:(id)arg1; // IMP: 0x3f428c
- (void)handleKeyboard:(id)arg1; // IMP: 0x3f43a0
- (void)loadComments; // IMP: 0x3f4430
- (void)handleSend; // IMP: 0x3f47d0
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x3f4aa0
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x3f4ab8
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x3f4ae4
- (id)item; // IMP: 0x3f4d34
- (void)setItem:(id)arg1; // IMP: 0x3f4d40
- (id)dimView; // IMP: 0x3f4d6c
- (void)setDimView:(id)arg1; // IMP: 0x3f4d78
- (id)sheetView; // IMP: 0x3f4da4
- (void)setSheetView:(id)arg1; // IMP: 0x3f4db0
- (id)titleLbl; // IMP: 0x3f4ddc
- (void)setTitleLbl:(id)arg1; // IMP: 0x3f4de8
- (id)tableView; // IMP: 0x3f4e14
- (void)setTableView:(id)arg1; // IMP: 0x3f4e20
- (id)emptyLbl; // IMP: 0x3f4e4c
- (void)setEmptyLbl:(id)arg1; // IMP: 0x3f4e58
- (id)inputBar; // IMP: 0x3f4e84
- (void)setInputBar:(id)arg1; // IMP: 0x3f4e90
- (id)inputField; // IMP: 0x3f4ebc
- (void)setInputField:(id)arg1; // IMP: 0x3f4ec8
- (id)sendBtn; // IMP: 0x3f4ef4
- (void)setSendBtn:(id)arg1; // IMP: 0x3f4f00
- (id)comments; // IMP: 0x3f4f2c
- (void)setComments:(id)arg1; // IMP: 0x3f4f38
- (id)commentDC; // IMP: 0x3f4f64
- (void)setCommentDC:(id)arg1; // IMP: 0x3f4f70
- (double)keyboardH; // IMP: 0x3f4f9c
- (void)setKeyboardH:(double)arg1; // IMP: 0x3f4fa8
@end

// Binary Class Addr: 0x887e38 | Module: DIIns/HomeAndReels | Size: 24 bytes
@interface DIInsHomeSkeletonView : UIView {
@public
    CAShapeLayer *_shapeLayer; // +0x8 (8B)
    double _topInset; // +0x10 (8B)
}
@property (nonatomic, strong) CAShapeLayer *shapeLayer;
@property (nonatomic) double topInset;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3f5848
- (void)refreshTheme; // IMP: 0x3f58c4
- (void)startPulse; // IMP: 0x3f5934
- (void)layoutSubviews; // IMP: 0x3f5a08
- (id)shapeLayer; // IMP: 0x3f5bd4
- (void)setShapeLayer:(id)arg1; // IMP: 0x3f5be0
- (double)topInset; // IMP: 0x3f5c0c
- (void)setTopInset:(double)arg1; // IMP: 0x3f5c18
@end

// Binary Class Addr: 0x887e88 | Module: DIIns/PlaybackAndOverlay | Size: 48 bytes
@interface DIInsIGVariableBlurView : UIView {
@public
    BOOL _varBlurInstalled; // +0x8 (1B)
    UIVisualEffectView *_blurView; // +0x10 (8B)
    UIView *_fallbackMaskBox; // +0x18 (8B)
    CAGradientLayer *_fallbackMaskGrad; // +0x20 (8B)
    CAGradientLayer *_tintGrad; // +0x28 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *blurView;
@property (nonatomic, strong) UIView *fallbackMaskBox;
@property (nonatomic, strong) CAGradientLayer *fallbackMaskGrad;
@property (nonatomic, strong) CAGradientLayer *tintGrad;
@property (nonatomic) BOOL varBlurInstalled;
+ (struct CGImage *)sharedVariableBlurMask; // IMP: 0x3f649c
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3f5c80
- (void)installVariableBlurIfNeeded; // IMP: 0x3f5e88
- (void)refreshTheme; // IMP: 0x3f6128
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x3f626c
- (void)layoutSubviews; // IMP: 0x3f62b4
- (id)blurView; // IMP: 0x3f6374
- (void)setBlurView:(id)arg1; // IMP: 0x3f6380
- (id)fallbackMaskBox; // IMP: 0x3f63ac
- (void)setFallbackMaskBox:(id)arg1; // IMP: 0x3f63b8
- (id)fallbackMaskGrad; // IMP: 0x3f63e4
- (void)setFallbackMaskGrad:(id)arg1; // IMP: 0x3f63f0
- (id)tintGrad; // IMP: 0x3f641c
- (void)setTintGrad:(id)arg1; // IMP: 0x3f6428
- (BOOL)varBlurInstalled; // IMP: 0x3f6454
- (void)setVarBlurInstalled:(BOOL)arg1; // IMP: 0x3f6460
@end

// Binary Class Addr: 0x887ed8 | Module: DIIns/HomeAndReels | Size: 32 bytes
@interface DIInsHomeHeaderButton : UIButton {
@public
    UIImageView *_iconIV; // +0x8 (8B)
    UIView *_badgeCutout; // +0x10 (8B)
    UIView *_badgeRedDot; // +0x18 (8B)
}
@property (nonatomic, strong) UIImageView *iconIV;
@property (nonatomic, strong) UIView *badgeCutout;
@property (nonatomic, strong) UIView *badgeRedDot;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3f65cc
- (void)applyThemeDark:(BOOL)arg1 icon:(id)arg2 iconSize:(double)arg3; // IMP: 0x3f66d8
- (void)layoutSubviews; // IMP: 0x3f67a0
- (id)iconIV; // IMP: 0x3f68ac
- (void)setIconIV:(id)arg1; // IMP: 0x3f68b8
- (id)badgeCutout; // IMP: 0x3f68e4
- (void)setBadgeCutout:(id)arg1; // IMP: 0x3f68f0
- (id)badgeRedDot; // IMP: 0x3f691c
- (void)setBadgeRedDot:(id)arg1; // IMP: 0x3f6928
@end

// Binary Class Addr: 0x887f28 | Module: DIIns/HomeAndReels | Size: 80 bytes
@interface DIInsHomeHeaderView : UIView {
@public
    DIInsHomeHeaderButton *_plusBtn; // +0x8 (8B)
    UIButton *_logoBtn; // +0x10 (8B)
    UIImageView *_wordmarkIV; // +0x18 (8B)
    UILabel *_customLogoLbl; // +0x20 (8B)
    UIImageView *_chevronIV; // +0x28 (8B)
    DIInsHomeHeaderButton *_heartBtn; // +0x30 (8B)
    id /* block */ _onPlusTap; // +0x38 (8B)
    id /* block */ _onLogoTap; // +0x40 (8B)
    id /* block */ _onHeartTap; // +0x48 (8B)
}
@property (nonatomic, strong) DIInsHomeHeaderButton *plusBtn;
@property (nonatomic, strong) UIButton *logoBtn;
@property (nonatomic, strong) UIImageView *wordmarkIV;
@property (nonatomic, strong) UILabel *customLogoLbl;
@property (nonatomic, strong) UIImageView *chevronIV;
@property (nonatomic, strong) DIInsHomeHeaderButton *heartBtn;
@property (nonatomic, copy) id /* block */ onPlusTap;
@property (nonatomic, copy) id /* block */ onLogoTap;
@property (nonatomic, copy) id /* block */ onHeartTap;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3f6980
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x3f6b14
- (void)handlePlus; // IMP: 0x3f6b60
- (void)handleLogo; // IMP: 0x3f6bac
- (void)handleHeart; // IMP: 0x3f6bf8
- (id)officialCustomLogoFontForText:(id)arg1; // IMP: 0x3f6c44
- (void)refreshAppearanceAndLogo; // IMP: 0x3f6cec
- (void)layoutSubviews; // IMP: 0x3f70c0
- (id)plusBtn; // IMP: 0x3f72fc
- (void)setPlusBtn:(id)arg1; // IMP: 0x3f7308
- (id)logoBtn; // IMP: 0x3f7334
- (void)setLogoBtn:(id)arg1; // IMP: 0x3f7340
- (id)wordmarkIV; // IMP: 0x3f736c
- (void)setWordmarkIV:(id)arg1; // IMP: 0x3f7378
- (id)customLogoLbl; // IMP: 0x3f73a4
- (void)setCustomLogoLbl:(id)arg1; // IMP: 0x3f73b0
- (id)chevronIV; // IMP: 0x3f73dc
- (void)setChevronIV:(id)arg1; // IMP: 0x3f73e8
- (id)heartBtn; // IMP: 0x3f7414
- (void)setHeartBtn:(id)arg1; // IMP: 0x3f7420
- (id /* block */)onPlusTap; // IMP: 0x3f744c
- (void)setOnPlusTap:(id /* block */)arg1; // IMP: 0x3f7458
- (id /* block */)onLogoTap; // IMP: 0x3f7464
- (void)setOnLogoTap:(id /* block */)arg1; // IMP: 0x3f7470
- (id /* block */)onHeartTap; // IMP: 0x3f747c
- (void)setOnHeartTap:(id /* block */)arg1; // IMP: 0x3f7488
@end

// Binary Class Addr: 0x887f78 | Module: DIIns/HomeAndReels | Size: 112 bytes
@interface DIInsHomeStoryCell : UICollectionViewCell {
@public
    CAGradientLayer *_ringGrad; // +0x8 (8B)
    CAShapeLayer *_ringMask; // +0x10 (8B)
    UIView *_whiteLinerView; // +0x18 (8B)
    UIImageView *_avatarIV; // +0x20 (8B)
    UIButton *_addBadgeBtn; // +0x28 (8B)
    UIView *_addBadgeOuter; // +0x30 (8B)
    UIImageView *_addBadgeIV; // +0x38 (8B)
    UIView *_onlineDotOuter; // +0x40 (8B)
    UIView *_onlineDotInner; // +0x48 (8B)
    UILabel *_liveBadgeLbl; // +0x50 (8B)
    UILabel *_nameLbl; // +0x58 (8B)
    id /* block */ _onSelfAddDailyTap; // +0x60 (8B)
    id /* block */ _onCellTap; // +0x68 (8B)
}
@property (nonatomic, strong) CAGradientLayer *ringGrad;
@property (nonatomic, strong) CAShapeLayer *ringMask;
@property (nonatomic, strong) UIView *whiteLinerView;
@property (nonatomic, strong) UIImageView *avatarIV;
@property (nonatomic, strong) UIButton *addBadgeBtn;
@property (nonatomic, strong) UIView *addBadgeOuter;
@property (nonatomic, strong) UIImageView *addBadgeIV;
@property (nonatomic, strong) UIView *onlineDotOuter;
@property (nonatomic, strong) UIView *onlineDotInner;
@property (nonatomic, strong) UILabel *liveBadgeLbl;
@property (nonatomic, strong) UILabel *nameLbl;
@property (nonatomic, copy) id /* block */ onSelfAddDailyTap;
@property (nonatomic, copy) id /* block */ onCellTap;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3f7770
- (void)handleCellTap:(id)arg1; // IMP: 0x3f7ce8
- (void)handleAddBadgeTap; // IMP: 0x3f7dac
- (void)layoutSubviews; // IMP: 0x3f7e0c
- (void)prepareForReuse; // IMP: 0x3f8234
- (void)configureWithAuthor:(id)arg1 dark:(BOOL)arg2; // IMP: 0x3f8354
- (id)ringGrad; // IMP: 0x3f8c68
- (void)setRingGrad:(id)arg1; // IMP: 0x3f8c74
- (id)ringMask; // IMP: 0x3f8ca0
- (void)setRingMask:(id)arg1; // IMP: 0x3f8cac
- (id)whiteLinerView; // IMP: 0x3f8cd8
- (void)setWhiteLinerView:(id)arg1; // IMP: 0x3f8ce4
- (id)avatarIV; // IMP: 0x3f8d10
- (void)setAvatarIV:(id)arg1; // IMP: 0x3f8d1c
- (id)addBadgeBtn; // IMP: 0x3f8d48
- (void)setAddBadgeBtn:(id)arg1; // IMP: 0x3f8d54
- (id)addBadgeOuter; // IMP: 0x3f8d80
- (void)setAddBadgeOuter:(id)arg1; // IMP: 0x3f8d8c
- (id)addBadgeIV; // IMP: 0x3f8db8
- (void)setAddBadgeIV:(id)arg1; // IMP: 0x3f8dc4
- (id)onlineDotOuter; // IMP: 0x3f8df0
- (void)setOnlineDotOuter:(id)arg1; // IMP: 0x3f8dfc
- (id)onlineDotInner; // IMP: 0x3f8e28
- (void)setOnlineDotInner:(id)arg1; // IMP: 0x3f8e34
- (id)liveBadgeLbl; // IMP: 0x3f8e60
- (void)setLiveBadgeLbl:(id)arg1; // IMP: 0x3f8e6c
- (id)nameLbl; // IMP: 0x3f8e98
- (void)setNameLbl:(id)arg1; // IMP: 0x3f8ea4
- (id /* block */)onSelfAddDailyTap; // IMP: 0x3f8ed0
- (void)setOnSelfAddDailyTap:(id /* block */)arg1; // IMP: 0x3f8edc
- (id /* block */)onCellTap; // IMP: 0x3f8ee8
- (void)setOnCellTap:(id /* block */)arg1; // IMP: 0x3f8ef4
@end

// Binary Class Addr: 0x887fc8 | Module: DIIns/HomeAndReels | Size: 24 bytes
@interface DIInsHomeStoryTrayView : UIView <UICollectionViewDataSource, UICollectionViewDelegate> {
@public
    UICollectionView *_cv; // +0x8 (8B)
    NSArray *_authors; // +0x10 (8B)
}
@property (nonatomic, strong) UICollectionView *cv;
@property (nonatomic, copy) NSArray *authors;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3f98f0
- (void)reloadWithAuthors:(id)arg1; // IMP: 0x3f99e8
- (void)layoutSubviews; // IMP: 0x3f9a3c
- (NSInteger)collectionView:(id)arg1 numberOfItemsInSection:(NSInteger)arg2; // IMP: 0x3f9a88
- (id)collectionView:(id)arg1 cellForItemAtIndexPath:(id)arg2; // IMP: 0x3f9ab4
- (void)openStoryAuthor:(id)arg1 fromCell:(id)arg2; // IMP: 0x3f9bfc
- (void)collectionView:(id)arg1 didSelectItemAtIndexPath:(id)arg2; // IMP: 0x3fa790
- (id)cv; // IMP: 0x3fa838
- (void)setCv:(id)arg1; // IMP: 0x3fa844
- (id)authors; // IMP: 0x3fa870
- (void)setAuthors:(id)arg1; // IMP: 0x3fa87c
@end

// Binary Class Addr: 0x888018 | Module: DIIns/PlaybackAndOverlay | Size: 64 bytes
@interface DIInsCyclingSubtitleView : UIView {
@public
    NSObject<OS_dispatch_source> *_timer; // +0x8 (8B)
    BOOL _canCycle; // +0x10 (1B)
    UILabel *_recommendLbl; // +0x18 (8B)
    UIView *_audioRow; // +0x20 (8B)
    UIImageView *_audioIconIV; // +0x28 (8B)
    UILabel *_audioLbl; // +0x30 (8B)
    NSInteger _activeIndex; // +0x38 (8B)
}
@property (nonatomic, strong) UILabel *recommendLbl;
@property (nonatomic, strong) UIView *audioRow;
@property (nonatomic, strong) UIImageView *audioIconIV;
@property (nonatomic, strong) UILabel *audioLbl;
@property (nonatomic) NSInteger activeIndex;
@property (nonatomic) BOOL canCycle;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3fae7c
- (void)dealloc; // IMP: 0x3faf94
- (void)didMoveToWindow; // IMP: 0x3fafbc
- (void)configureWithMusicText:(id)arg1 color:(id)arg2; // IMP: 0x3fb024
- (void)layoutSubviews; // IMP: 0x3fb1a8
- (void)startCyclingIfNeeded; // IMP: 0x3fb270
- (void)stopCycling; // IMP: 0x3fb330
- (void)performCycleStep; // IMP: 0x3fb3bc
- (id)recommendLbl; // IMP: 0x3fb570
- (void)setRecommendLbl:(id)arg1; // IMP: 0x3fb57c
- (id)audioRow; // IMP: 0x3fb5a8
- (void)setAudioRow:(id)arg1; // IMP: 0x3fb5b4
- (id)audioIconIV; // IMP: 0x3fb5e0
- (void)setAudioIconIV:(id)arg1; // IMP: 0x3fb5ec
- (id)audioLbl; // IMP: 0x3fb618
- (void)setAudioLbl:(id)arg1; // IMP: 0x3fb624
- (NSInteger)activeIndex; // IMP: 0x3fb650
- (void)setActiveIndex:(NSInteger)arg1; // IMP: 0x3fb65c
- (BOOL)canCycle; // IMP: 0x3fb668
- (void)setCanCycle:(BOOL)arg1; // IMP: 0x3fb674
@end

// Binary Class Addr: 0x888068 | Module: DIIns/HomeAndReels | Size: 312 bytes
@interface DIInsHomePostCell : UITableViewCell <UIScrollViewDelegate> {
@public
    DIInsHomePostItem *_item; // +0x8 (8B)
    UIView *_headerBox; // +0x10 (8B)
    UIView *_headerBottomLine; // +0x18 (8B)
    CAGradientLayer *_avatarRingGrad; // +0x20 (8B)
    CAShapeLayer *_avatarRingMask; // +0x28 (8B)
    UIView *_avatarLiner; // +0x30 (8B)
    UIImageView *_avatarIV; // +0x38 (8B)
    UILabel *_nameLbl; // +0x40 (8B)
    UIImageView *_verifiedIV; // +0x48 (8B)
    DIInsCyclingSubtitleView *_subtitleCycleView; // +0x50 (8B)
    UIButton *_followBtn; // +0x58 (8B)
    UIButton *_headerMoreBtn; // +0x60 (8B)
    UIView *_mediaHost; // +0x68 (8B)
    UIImageView *_coverIV; // +0x70 (8B)
    UIScrollView *_carouselSV; // +0x78 (8B)
    CAGradientLayer *_videoTopGrad; // +0x80 (8B)
    UIVisualEffectView *_pagePillBlur; // +0x88 (8B)
    UILabel *_pagePillLbl; // +0x90 (8B)
    UIButton *_mutePillBtn; // +0x98 (8B)
    UIPageControl *_pageDots; // +0xa0 (8B)
    UIView *_ufiBox; // +0xa8 (8B)
    UIButton *_likeBtn; // +0xb0 (8B)
    UILabel *_likeCntLbl; // +0xb8 (8B)
    UIButton *_commentBtn; // +0xc0 (8B)
    UILabel *_commentCntLbl; // +0xc8 (8B)
    UIButton *_repostBtn; // +0xd0 (8B)
    UILabel *_repostCntLbl; // +0xd8 (8B)
    UIButton *_shareBtn; // +0xe0 (8B)
    UILabel *_shareCntLbl; // +0xe8 (8B)
    UIButton *_saveBtn; // +0xf0 (8B)
    UILabel *_captionLbl; // +0xf8 (8B)
    UILabel *_timeLbl; // +0x100 (8B)
    id /* block */ _onMuteToggle; // +0x108 (8B)
    id /* block */ _onLongPressHold; // +0x110 (8B)
    id /* block */ _onOpenVideo; // +0x118 (8B)
    id /* block */ _onCommentTap; // +0x120 (8B)
    id /* block */ _onShareTap; // +0x128 (8B)
    id /* block */ _onMoreMenu; // +0x130 (8B)
}
@property (nonatomic, strong) DIInsHomePostItem *item;
@property (nonatomic, strong) UIView *headerBox;
@property (nonatomic, strong) UIView *headerBottomLine;
@property (nonatomic, strong) CAGradientLayer *avatarRingGrad;
@property (nonatomic, strong) CAShapeLayer *avatarRingMask;
@property (nonatomic, strong) UIView *avatarLiner;
@property (nonatomic, strong) UIImageView *avatarIV;
@property (nonatomic, strong) UILabel *nameLbl;
@property (nonatomic, strong) UIImageView *verifiedIV;
@property (nonatomic, strong) DIInsCyclingSubtitleView *subtitleCycleView;
@property (nonatomic, strong) UIButton *followBtn;
@property (nonatomic, strong) UIButton *headerMoreBtn;
@property (nonatomic, strong) UIView *mediaHost;
@property (nonatomic, strong) UIImageView *coverIV;
@property (nonatomic, strong) UIScrollView *carouselSV;
@property (nonatomic, strong) CAGradientLayer *videoTopGrad;
@property (nonatomic, strong) UIVisualEffectView *pagePillBlur;
@property (nonatomic, strong) UILabel *pagePillLbl;
@property (nonatomic, strong) UIButton *mutePillBtn;
@property (nonatomic, strong) UIPageControl *pageDots;
@property (nonatomic, strong) UIView *ufiBox;
@property (nonatomic, strong) UIButton *likeBtn;
@property (nonatomic, strong) UILabel *likeCntLbl;
@property (nonatomic, strong) UIButton *commentBtn;
@property (nonatomic, strong) UILabel *commentCntLbl;
@property (nonatomic, strong) UIButton *repostBtn;
@property (nonatomic, strong) UILabel *repostCntLbl;
@property (nonatomic, strong) UIButton *shareBtn;
@property (nonatomic, strong) UILabel *shareCntLbl;
@property (nonatomic, strong) UIButton *saveBtn;
@property (nonatomic, strong) UILabel *captionLbl;
@property (nonatomic, strong) UILabel *timeLbl;
@property (nonatomic, copy) id /* block */ onMuteToggle;
@property (nonatomic, copy) id /* block */ onLongPressHold;
@property (nonatomic, copy) id /* block */ onOpenVideo;
@property (nonatomic, copy) id /* block */ onCommentTap;
@property (nonatomic, copy) id /* block */ onShareTap;
@property (nonatomic, copy) id /* block */ onMoreMenu;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (double)mediaHeightForItem:(id)arg1 width:(double)arg2; // IMP: 0x402750
+ (id)attributedCaptionForItem:(id)arg1 dark:(BOOL)arg2 maxWidth:(double)arg3; // IMP: 0x4027ec
+ (double)heightForItem:(id)arg1 width:(double)arg2; // IMP: 0x403080
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x3fb794
- (id)makeUFIButton:(SEL)arg1; // IMP: 0x3fc454
- (void)prepareForReuse; // IMP: 0x3fc4bc
- (id)makeUFICountLabel; // IMP: 0x3fc6b0
- (void)configureWithItem:(id)arg1 muted:(BOOL)arg2; // IMP: 0x3fc728
- (void)refreshFollowButtonDark:(BOOL)arg1; // IMP: 0x3fd850
- (void)refreshUFIDark:(BOOL)arg1; // IMP: 0x3fdacc
- (void)syncRepostStateAndBubble; // IMP: 0x3fe3bc
- (void)updateMuteIcon:(BOOL)arg1; // IMP: 0x3fe448
- (void)layoutSubviews; // IMP: 0x3fe52c
- (void)scrollViewDidScroll:(id)arg1; // IMP: 0x3ff010
- (void)handleAuthorTap; // IMP: 0x3ff188
- (void)handleFollowTap; // IMP: 0x3ff218
- (void)handleMoreTap; // IMP: 0x3ff2c8
- (void)handleMuteTap; // IMP: 0x3ff374
- (void)handleLongPressMedia:(id)arg1; // IMP: 0x3ff408
- (void)handleSingleTapMedia; // IMP: 0x3ff5ac
- (void)handleDoubleTapMedia:(id)arg1; // IMP: 0x3ff630
- (void)handleLikeTap; // IMP: 0x3ff7a4
- (void)handleCommentTap; // IMP: 0x3ff854
- (void)handleShareTap; // IMP: 0x3ff8e8
- (void)handleRepostTap; // IMP: 0x3ff97c
- (void)handleSaveTap; // IMP: 0x3ffaa8
- (void)handleCaptionTap:(id)arg1; // IMP: 0x3ffb54
- (id)item; // IMP: 0x3ffe44
- (void)setItem:(id)arg1; // IMP: 0x3ffe50
- (id)headerBox; // IMP: 0x3ffe7c
- (void)setHeaderBox:(id)arg1; // IMP: 0x3ffe88
- (id)headerBottomLine; // IMP: 0x3ffeb4
- (void)setHeaderBottomLine:(id)arg1; // IMP: 0x3ffec0
- (id)avatarRingGrad; // IMP: 0x3ffeec
- (void)setAvatarRingGrad:(id)arg1; // IMP: 0x3ffef8
- (id)avatarRingMask; // IMP: 0x3fff24
- (void)setAvatarRingMask:(id)arg1; // IMP: 0x3fff30
- (id)avatarLiner; // IMP: 0x3fff5c
- (void)setAvatarLiner:(id)arg1; // IMP: 0x3fff68
- (id)avatarIV; // IMP: 0x3fff94
- (void)setAvatarIV:(id)arg1; // IMP: 0x3fffa0
- (id)nameLbl; // IMP: 0x3fffcc
- (void)setNameLbl:(id)arg1; // IMP: 0x3fffd8
- (id)verifiedIV; // IMP: 0x400004
- (void)setVerifiedIV:(id)arg1; // IMP: 0x400010
- (id)subtitleCycleView; // IMP: 0x40003c
- (void)setSubtitleCycleView:(id)arg1; // IMP: 0x400048
- (id)followBtn; // IMP: 0x400074
- (void)setFollowBtn:(id)arg1; // IMP: 0x400080
- (id)headerMoreBtn; // IMP: 0x4000ac
- (void)setHeaderMoreBtn:(id)arg1; // IMP: 0x4000b8
- (id)mediaHost; // IMP: 0x4000e4
- (void)setMediaHost:(id)arg1; // IMP: 0x4000f0
- (id)coverIV; // IMP: 0x40011c
- (void)setCoverIV:(id)arg1; // IMP: 0x400128
- (id)carouselSV; // IMP: 0x400154
- (void)setCarouselSV:(id)arg1; // IMP: 0x400160
- (id)videoTopGrad; // IMP: 0x40018c
- (void)setVideoTopGrad:(id)arg1; // IMP: 0x400198
- (id)pagePillBlur; // IMP: 0x4001c4
- (void)setPagePillBlur:(id)arg1; // IMP: 0x4001d0
- (id)pagePillLbl; // IMP: 0x4001fc
- (void)setPagePillLbl:(id)arg1; // IMP: 0x400208
- (id)mutePillBtn; // IMP: 0x400234
- (void)setMutePillBtn:(id)arg1; // IMP: 0x400240
- (id)pageDots; // IMP: 0x40026c
- (void)setPageDots:(id)arg1; // IMP: 0x400278
- (id)ufiBox; // IMP: 0x4002a4
- (void)setUfiBox:(id)arg1; // IMP: 0x4002b0
- (id)likeBtn; // IMP: 0x4002dc
- (void)setLikeBtn:(id)arg1; // IMP: 0x4002e8
- (id)likeCntLbl; // IMP: 0x400314
- (void)setLikeCntLbl:(id)arg1; // IMP: 0x400320
- (id)commentBtn; // IMP: 0x40034c
- (void)setCommentBtn:(id)arg1; // IMP: 0x400358
- (id)commentCntLbl; // IMP: 0x400384
- (void)setCommentCntLbl:(id)arg1; // IMP: 0x400390
- (id)repostBtn; // IMP: 0x4003bc
- (void)setRepostBtn:(id)arg1; // IMP: 0x4003c8
- (id)repostCntLbl; // IMP: 0x4003f4
- (void)setRepostCntLbl:(id)arg1; // IMP: 0x400400
- (id)shareBtn; // IMP: 0x40042c
- (void)setShareBtn:(id)arg1; // IMP: 0x400438
- (id)shareCntLbl; // IMP: 0x400464
- (void)setShareCntLbl:(id)arg1; // IMP: 0x400470
- (id)saveBtn; // IMP: 0x40049c
- (void)setSaveBtn:(id)arg1; // IMP: 0x4004a8
- (id)captionLbl; // IMP: 0x4004d4
- (void)setCaptionLbl:(id)arg1; // IMP: 0x4004e0
- (id)timeLbl; // IMP: 0x40050c
- (void)setTimeLbl:(id)arg1; // IMP: 0x400518
- (id /* block */)onMuteToggle; // IMP: 0x400544
- (void)setOnMuteToggle:(id /* block */)arg1; // IMP: 0x400550
- (id /* block */)onLongPressHold; // IMP: 0x40055c
- (void)setOnLongPressHold:(id /* block */)arg1; // IMP: 0x400568
- (id /* block */)onOpenVideo; // IMP: 0x400574
- (void)setOnOpenVideo:(id /* block */)arg1; // IMP: 0x400580
- (id /* block */)onCommentTap; // IMP: 0x40058c
- (void)setOnCommentTap:(id /* block */)arg1; // IMP: 0x400598
- (id /* block */)onShareTap; // IMP: 0x4005a4
- (void)setOnShareTap:(id /* block */)arg1; // IMP: 0x4005b0
- (id /* block */)onMoreMenu; // IMP: 0x4005bc
- (void)setOnMoreMenu:(id /* block */)arg1; // IMP: 0x4005c8
@end

// Binary Class Addr: 0x8880b8 | Module: DIIns/HomeAndReels | Size: 64 bytes
@interface DIInsHeroGlassPauseView : UIView {
@public
    BOOL _mutedState; // +0x8 (1B)
    UIVisualEffectView *_audioGlass; // +0x10 (8B)
    UIButton *_audioBtn; // +0x18 (8B)
    UIVisualEffectView *_playGlass; // +0x20 (8B)
    UIButton *_playBtn; // +0x28 (8B)
    id /* block */ _onToggleMute; // +0x30 (8B)
    id /* block */ _onResumePlay; // +0x38 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *audioGlass;
@property (nonatomic, strong) UIButton *audioBtn;
@property (nonatomic, strong) UIVisualEffectView *playGlass;
@property (nonatomic, strong) UIButton *playBtn;
@property (nonatomic) BOOL mutedState;
@property (nonatomic, copy) id /* block */ onToggleMute;
@property (nonatomic, copy) id /* block */ onResumePlay;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x403268
- (void)setMutedState:(BOOL)arg1; // IMP: 0x4034a4
- (void)handleAudioTap; // IMP: 0x403510
- (void)handlePlayTap; // IMP: 0x403570
- (id)audioGlass; // IMP: 0x4035d0
- (void)setAudioGlass:(id)arg1; // IMP: 0x4035dc
- (id)audioBtn; // IMP: 0x403608
- (void)setAudioBtn:(id)arg1; // IMP: 0x403614
- (id)playGlass; // IMP: 0x403640
- (void)setPlayGlass:(id)arg1; // IMP: 0x40364c
- (id)playBtn; // IMP: 0x403678
- (void)setPlayBtn:(id)arg1; // IMP: 0x403684
- (BOOL)mutedState; // IMP: 0x4036b0
- (id /* block */)onToggleMute; // IMP: 0x4036bc
- (void)setOnToggleMute:(id /* block */)arg1; // IMP: 0x4036c8
- (id /* block */)onResumePlay; // IMP: 0x4036d4
- (void)setOnResumePlay:(id /* block */)arg1; // IMP: 0x4036e0
@end

// Binary Class Addr: 0x888108 | Module: DIIns/HomeAndReels | Size: 512 bytes
@interface DIInsHomeReelsPageCell : UICollectionViewCell <UIScrollViewDelegate> {
@public
    BOOL _followGlassReady; // +0x8 (1B)
    BOOL _speedLockArmed; // +0x9 (1B)
    BOOL _speedLocked; // +0xa (1B)
    BOOL _speedHolding; // +0xb (1B)
    BOOL _cleanScreenActive; // +0xc (1B)
    DIInsHomePostItem *_item; // +0x10 (8B)
    UIView *_mediaContainer; // +0x18 (8B)
    UIImageView *_coverIV; // +0x20 (8B)
    UIScrollView *_albumSV; // +0x28 (8B)
    UIVisualEffectView *_albumPagePill; // +0x30 (8B)
    UILabel *_albumPageLbl; // +0x38 (8B)
    UIView *_albumBarContainer; // +0x40 (8B)
    NSMutableArray *_albumBarSegs; // +0x48 (8B)
    CAGradientLayer *_bottomGrad; // +0x50 (8B)
    UIImageView *_avatarIV; // +0x58 (8B)
    UILabel *_authorLbl; // +0x60 (8B)
    UIButton *_followBtn; // +0x68 (8B)
    UILabel *_dateLbl; // +0x70 (8B)
    UILabel *_noticeLbl; // +0x78 (8B)
    UILabel *_captionLbl; // +0x80 (8B)
    UILabel *_musicLbl; // +0x88 (8B)
    UIButton *_likeBtn; // +0x90 (8B)
    UILabel *_likeLbl; // +0x98 (8B)
    UIButton *_commentBtn; // +0xa0 (8B)
    UILabel *_commentLbl; // +0xa8 (8B)
    UIButton *_repostBtn; // +0xb0 (8B)
    UILabel *_repostLbl; // +0xb8 (8B)
    UIButton *_shareBtn; // +0xc0 (8B)
    UILabel *_shareLbl; // +0xc8 (8B)
    UIButton *_saveBtn; // +0xd0 (8B)
    UILabel *_saveLbl; // +0xd8 (8B)
    UIImageView *_verifiedBadgeIV; // +0xe0 (8B)
    UIVisualEffectView *_followGlass; // +0xe8 (8B)
    NSDictionary *_xPillGlasses; // +0xf0 (8B)
    NSInteger _lastXGlassMode; // +0xf8 (8B)
    UIVisualEffectView *_musicDiscGlass; // +0x100 (8B)
    UIButton *_musicDiscBtn; // +0x108 (8B)
    UIImageView *_musicCoverIV; // +0x110 (8B)
    NSInteger _lastMusicGlassMode; // +0x118 (8B)
    NSString *_loadedMusicURL; // +0x120 (8B)
    NSString *_boundMusicID; // +0x128 (8B)
    UIView *_xProgTrack; // +0x130 (8B)
    UIView *_xProgFill; // +0x138 (8B)
    UILabel *_xProgLeftTimeLbl; // +0x140 (8B)
    UILabel *_xProgRightTimeLbl; // +0x148 (8B)
    NSTimer *_xProgTimer; // +0x150 (8B)
    UIButton *_moreBtn; // +0x158 (8B)
    UIButton *_enhancedMoreBtn; // +0x160 (8B)
    UIImageView *_enhancedMoreIconIV; // +0x168 (8B)
    DIInsHeroGlassPauseView *_pauseGlassView; // +0x170 (8B)
    UIView *_speedProgressWrap; // +0x178 (8B)
    UILabel *_speedCurLbl; // +0x180 (8B)
    UILabel *_speedDurLbl; // +0x188 (8B)
    UIView *_speedTrackBg; // +0x190 (8B)
    UIView *_speedTrackFill; // +0x198 (8B)
    UIVisualEffectView *_speedPill; // +0x1a0 (8B)
    UILabel *_speedLbl; // +0x1a8 (8B)
    NSTimer *_speedProgTimer; // +0x1b0 (8B)
    double _speedPressStartY; // +0x1b8 (8B)
    id /* block */ _onTogglePlay; // +0x1c0 (8B)
    id /* block */ _onToggleHeroMute; // +0x1c8 (8B)
    id /* block */ _onLongPressClear; // +0x1d0 (8B)
    id /* block */ _onQueryProgress; // +0x1d8 (8B)
    id /* block */ _onComment; // +0x1e0 (8B)
    id /* block */ _onShare; // +0x1e8 (8B)
    id /* block */ _onMore; // +0x1f0 (8B)
    id /* block */ _onStateChanged; // +0x1f8 (8B)
}
@property (nonatomic, strong) DIInsHomePostItem *item;
@property (nonatomic, strong) UIView *mediaContainer;
@property (nonatomic, strong) UIImageView *coverIV;
@property (nonatomic, strong) UIScrollView *albumSV;
@property (nonatomic, strong) UIVisualEffectView *albumPagePill;
@property (nonatomic, strong) UILabel *albumPageLbl;
@property (nonatomic, strong) UIView *albumBarContainer;
@property (nonatomic, strong) NSMutableArray *albumBarSegs;
@property (nonatomic, strong) CAGradientLayer *bottomGrad;
@property (nonatomic, strong) UIImageView *avatarIV;
@property (nonatomic, strong) UILabel *authorLbl;
@property (nonatomic, strong) UIButton *followBtn;
@property (nonatomic, strong) UILabel *dateLbl;
@property (nonatomic, strong) UILabel *noticeLbl;
@property (nonatomic, strong) UILabel *captionLbl;
@property (nonatomic, strong) UILabel *musicLbl;
@property (nonatomic, strong) UIButton *likeBtn;
@property (nonatomic, strong) UILabel *likeLbl;
@property (nonatomic, strong) UIButton *commentBtn;
@property (nonatomic, strong) UILabel *commentLbl;
@property (nonatomic, strong) UIButton *repostBtn;
@property (nonatomic, strong) UILabel *repostLbl;
@property (nonatomic, strong) UIButton *shareBtn;
@property (nonatomic, strong) UILabel *shareLbl;
@property (nonatomic, strong) UIButton *saveBtn;
@property (nonatomic, strong) UILabel *saveLbl;
@property (nonatomic, strong) UIImageView *verifiedBadgeIV;
@property (nonatomic, strong) UIVisualEffectView *followGlass;
@property (nonatomic, strong) NSDictionary *xPillGlasses;
@property (nonatomic) NSInteger lastXGlassMode;
@property (nonatomic) BOOL followGlassReady;
@property (nonatomic, strong) UIVisualEffectView *musicDiscGlass;
@property (nonatomic, strong) UIButton *musicDiscBtn;
@property (nonatomic, strong) UIImageView *musicCoverIV;
@property (nonatomic) NSInteger lastMusicGlassMode;
@property (nonatomic, copy) NSString *loadedMusicURL;
@property (nonatomic, copy) NSString *boundMusicID;
@property (nonatomic, strong) UIView *xProgTrack;
@property (nonatomic, strong) UIView *xProgFill;
@property (nonatomic, strong) UILabel *xProgLeftTimeLbl;
@property (nonatomic, strong) UILabel *xProgRightTimeLbl;
@property (nonatomic, strong) NSTimer *xProgTimer;
@property (nonatomic, strong) UIButton *moreBtn;
@property (nonatomic, strong) UIButton *enhancedMoreBtn;
@property (nonatomic, strong) UIImageView *enhancedMoreIconIV;
@property (nonatomic, strong) DIInsHeroGlassPauseView *pauseGlassView;
@property (nonatomic, strong) UIView *speedProgressWrap;
@property (nonatomic, strong) UILabel *speedCurLbl;
@property (nonatomic, strong) UILabel *speedDurLbl;
@property (nonatomic, strong) UIView *speedTrackBg;
@property (nonatomic, strong) UIView *speedTrackFill;
@property (nonatomic, strong) UIVisualEffectView *speedPill;
@property (nonatomic, strong) UILabel *speedLbl;
@property (nonatomic, strong) NSTimer *speedProgTimer;
@property (nonatomic) double speedPressStartY;
@property (nonatomic) BOOL speedLockArmed;
@property (nonatomic) BOOL speedLocked;
@property (nonatomic) BOOL speedHolding;
@property (nonatomic) BOOL cleanScreenActive;
@property (nonatomic, copy) id /* block */ onTogglePlay;
@property (nonatomic, copy) id /* block */ onToggleHeroMute;
@property (nonatomic, copy) id /* block */ onLongPressClear;
@property (nonatomic, copy) id /* block */ onQueryProgress;
@property (nonatomic, copy) id /* block */ onComment;
@property (nonatomic, copy) id /* block */ onShare;
@property (nonatomic, copy) id /* block */ onMore;
@property (nonatomic, copy) id /* block */ onStateChanged;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x403724
- (void)handleRightStackLiveChanged; // IMP: 0x404e88
- (void)dealloc; // IMP: 0x404ec4
- (void)prepareForReuse; // IMP: 0x404f18
- (void)setChromeAlpha:(double)arg1; // IMP: 0x4050e4
- (void)ensureMusicDiscSpinning; // IMP: 0x4054f4
- (void)handleMusicDiscTap; // IMP: 0x405618
- (id)makeRightBtn:(SEL)arg1; // IMP: 0x4056e4
- (id)makeRightLbl; // IMP: 0x4057ec
- (void)updateAlbumProgressForPage:(NSInteger)arg1 total:(NSInteger)arg2; // IMP: 0x405900
- (void)configureWithItem:(id)arg1; // IMP: 0x405a08
- (void)refreshControls; // IMP: 0x405ea0
- (void)layoutProgressTimeLabelsForTrackFrame:(CGRect)arg1 style:(NSInteger)arg2 show:(BOOL)arg3; // IMP: 0x407a08
- (void)refreshXProgressUI; // IMP: 0x407d60
- (void)updatePausedMuteIcon:(BOOL)arg1; // IMP: 0x407fac
- (void)showPausedIndicator:(BOOL)arg1 muted:(BOOL)arg2; // IMP: 0x407fdc
- (void)scrollViewDidScroll:(id)arg1; // IMP: 0x408124
- (void)layoutSubviews; // IMP: 0x40821c
- (void)handleSingleTap; // IMP: 0x40bda8
- (void)handleAuthorTap; // IMP: 0x40bdf4
- (void)handleFollowTap; // IMP: 0x40be84
- (void)handleDoubleTap:(id)arg1; // IMP: 0x40bf34
- (void)handleLikeTap; // IMP: 0x40c110
- (void)handleCommentTap; // IMP: 0x40c1c0
- (void)handleShareTap; // IMP: 0x40c254
- (void)handleSaveTap; // IMP: 0x40c2e8
- (void)handleMoreTap; // IMP: 0x40c394
- (void)handleEnhancedMoreTap; // IMP: 0x40c410
- (void)refreshSpeedProgressUI; // IMP: 0x40c4a4
- (void)applyCleanScreen:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x40c5e4
- (void)setChromeHiddenForSpeed:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x40c644
- (void)handleUnlockSpeedTap; // IMP: 0x40c6a4
- (void)handleLongPress:(id)arg1; // IMP: 0x40c784
- (void)handleRepostTap; // IMP: 0x40cd88
- (void)handleCaptionTap:(id)arg1; // IMP: 0x40ceb4
- (id)item; // IMP: 0x40d07c
- (void)setItem:(id)arg1; // IMP: 0x40d088
- (id)mediaContainer; // IMP: 0x40d0b4
- (void)setMediaContainer:(id)arg1; // IMP: 0x40d0c0
- (id)coverIV; // IMP: 0x40d0ec
- (void)setCoverIV:(id)arg1; // IMP: 0x40d0f8
- (id)albumSV; // IMP: 0x40d124
- (void)setAlbumSV:(id)arg1; // IMP: 0x40d130
- (id)albumPagePill; // IMP: 0x40d15c
- (void)setAlbumPagePill:(id)arg1; // IMP: 0x40d168
- (id)albumPageLbl; // IMP: 0x40d194
- (void)setAlbumPageLbl:(id)arg1; // IMP: 0x40d1a0
- (id)albumBarContainer; // IMP: 0x40d1cc
- (void)setAlbumBarContainer:(id)arg1; // IMP: 0x40d1d8
- (id)albumBarSegs; // IMP: 0x40d204
- (void)setAlbumBarSegs:(id)arg1; // IMP: 0x40d210
- (id)bottomGrad; // IMP: 0x40d23c
- (void)setBottomGrad:(id)arg1; // IMP: 0x40d248
- (id)avatarIV; // IMP: 0x40d274
- (void)setAvatarIV:(id)arg1; // IMP: 0x40d280
- (id)authorLbl; // IMP: 0x40d2ac
- (void)setAuthorLbl:(id)arg1; // IMP: 0x40d2b8
- (id)followBtn; // IMP: 0x40d2e4
- (void)setFollowBtn:(id)arg1; // IMP: 0x40d2f0
- (id)dateLbl; // IMP: 0x40d31c
- (void)setDateLbl:(id)arg1; // IMP: 0x40d328
- (id)noticeLbl; // IMP: 0x40d354
- (void)setNoticeLbl:(id)arg1; // IMP: 0x40d360
- (id)captionLbl; // IMP: 0x40d38c
- (void)setCaptionLbl:(id)arg1; // IMP: 0x40d398
- (id)musicLbl; // IMP: 0x40d3c4
- (void)setMusicLbl:(id)arg1; // IMP: 0x40d3d0
- (id)likeBtn; // IMP: 0x40d3fc
- (void)setLikeBtn:(id)arg1; // IMP: 0x40d408
- (id)likeLbl; // IMP: 0x40d434
- (void)setLikeLbl:(id)arg1; // IMP: 0x40d440
- (id)commentBtn; // IMP: 0x40d46c
- (void)setCommentBtn:(id)arg1; // IMP: 0x40d478
- (id)commentLbl; // IMP: 0x40d4a4
- (void)setCommentLbl:(id)arg1; // IMP: 0x40d4b0
- (id)repostBtn; // IMP: 0x40d4dc
- (void)setRepostBtn:(id)arg1; // IMP: 0x40d4e8
- (id)repostLbl; // IMP: 0x40d514
- (void)setRepostLbl:(id)arg1; // IMP: 0x40d520
- (id)shareBtn; // IMP: 0x40d54c
- (void)setShareBtn:(id)arg1; // IMP: 0x40d558
- (id)shareLbl; // IMP: 0x40d584
- (void)setShareLbl:(id)arg1; // IMP: 0x40d590
- (id)saveBtn; // IMP: 0x40d5bc
- (void)setSaveBtn:(id)arg1; // IMP: 0x40d5c8
- (id)saveLbl; // IMP: 0x40d5f4
- (void)setSaveLbl:(id)arg1; // IMP: 0x40d600
- (id)verifiedBadgeIV; // IMP: 0x40d62c
- (void)setVerifiedBadgeIV:(id)arg1; // IMP: 0x40d638
- (id)followGlass; // IMP: 0x40d664
- (void)setFollowGlass:(id)arg1; // IMP: 0x40d670
- (id)xPillGlasses; // IMP: 0x40d69c
- (void)setXPillGlasses:(id)arg1; // IMP: 0x40d6a8
- (NSInteger)lastXGlassMode; // IMP: 0x40d6d4
- (void)setLastXGlassMode:(NSInteger)arg1; // IMP: 0x40d6e0
- (BOOL)followGlassReady; // IMP: 0x40d6ec
- (void)setFollowGlassReady:(BOOL)arg1; // IMP: 0x40d6f8
- (id)musicDiscGlass; // IMP: 0x40d704
- (void)setMusicDiscGlass:(id)arg1; // IMP: 0x40d710
- (id)musicDiscBtn; // IMP: 0x40d73c
- (void)setMusicDiscBtn:(id)arg1; // IMP: 0x40d748
- (id)musicCoverIV; // IMP: 0x40d774
- (void)setMusicCoverIV:(id)arg1; // IMP: 0x40d780
- (NSInteger)lastMusicGlassMode; // IMP: 0x40d7ac
- (void)setLastMusicGlassMode:(NSInteger)arg1; // IMP: 0x40d7b8
- (id)loadedMusicURL; // IMP: 0x40d7c4
- (void)setLoadedMusicURL:(id)arg1; // IMP: 0x40d7d0
- (id)boundMusicID; // IMP: 0x40d7dc
- (void)setBoundMusicID:(id)arg1; // IMP: 0x40d7e8
- (id)xProgTrack; // IMP: 0x40d7f4
- (void)setXProgTrack:(id)arg1; // IMP: 0x40d800
- (id)xProgFill; // IMP: 0x40d82c
- (void)setXProgFill:(id)arg1; // IMP: 0x40d838
- (id)xProgLeftTimeLbl; // IMP: 0x40d864
- (void)setXProgLeftTimeLbl:(id)arg1; // IMP: 0x40d870
- (id)xProgRightTimeLbl; // IMP: 0x40d89c
- (void)setXProgRightTimeLbl:(id)arg1; // IMP: 0x40d8a8
- (id)xProgTimer; // IMP: 0x40d8d4
- (void)setXProgTimer:(id)arg1; // IMP: 0x40d8e0
- (id)moreBtn; // IMP: 0x40d90c
- (void)setMoreBtn:(id)arg1; // IMP: 0x40d918
- (id)enhancedMoreBtn; // IMP: 0x40d944
- (void)setEnhancedMoreBtn:(id)arg1; // IMP: 0x40d950
- (id)enhancedMoreIconIV; // IMP: 0x40d97c
- (void)setEnhancedMoreIconIV:(id)arg1; // IMP: 0x40d988
- (id)pauseGlassView; // IMP: 0x40d9b4
- (void)setPauseGlassView:(id)arg1; // IMP: 0x40d9c0
- (id)speedProgressWrap; // IMP: 0x40d9ec
- (void)setSpeedProgressWrap:(id)arg1; // IMP: 0x40d9f8
- (id)speedCurLbl; // IMP: 0x40da24
- (void)setSpeedCurLbl:(id)arg1; // IMP: 0x40da30
- (id)speedDurLbl; // IMP: 0x40da5c
- (void)setSpeedDurLbl:(id)arg1; // IMP: 0x40da68
- (id)speedTrackBg; // IMP: 0x40da94
- (void)setSpeedTrackBg:(id)arg1; // IMP: 0x40daa0
- (id)speedTrackFill; // IMP: 0x40dacc
- (void)setSpeedTrackFill:(id)arg1; // IMP: 0x40dad8
- (id)speedPill; // IMP: 0x40db04
- (void)setSpeedPill:(id)arg1; // IMP: 0x40db10
- (id)speedLbl; // IMP: 0x40db3c
- (void)setSpeedLbl:(id)arg1; // IMP: 0x40db48
- (id)speedProgTimer; // IMP: 0x40db74
- (void)setSpeedProgTimer:(id)arg1; // IMP: 0x40db80
- (double)speedPressStartY; // IMP: 0x40dbac
- (void)setSpeedPressStartY:(double)arg1; // IMP: 0x40dbb8
- (BOOL)speedLockArmed; // IMP: 0x40dbc4
- (void)setSpeedLockArmed:(BOOL)arg1; // IMP: 0x40dbd0
- (BOOL)speedLocked; // IMP: 0x40dbdc
- (void)setSpeedLocked:(BOOL)arg1; // IMP: 0x40dbe8
- (BOOL)speedHolding; // IMP: 0x40dbf4
- (void)setSpeedHolding:(BOOL)arg1; // IMP: 0x40dc00
- (BOOL)cleanScreenActive; // IMP: 0x40dc0c
- (void)setCleanScreenActive:(BOOL)arg1; // IMP: 0x40dc18
- (id /* block */)onTogglePlay; // IMP: 0x40dc24
- (void)setOnTogglePlay:(id /* block */)arg1; // IMP: 0x40dc30
- (id /* block */)onToggleHeroMute; // IMP: 0x40dc3c
- (void)setOnToggleHeroMute:(id /* block */)arg1; // IMP: 0x40dc48
- (id /* block */)onLongPressClear; // IMP: 0x40dc54
- (void)setOnLongPressClear:(id /* block */)arg1; // IMP: 0x40dc60
- (id /* block */)onQueryProgress; // IMP: 0x40dc6c
- (void)setOnQueryProgress:(id /* block */)arg1; // IMP: 0x40dc78
- (id /* block */)onComment; // IMP: 0x40dc84
- (void)setOnComment:(id /* block */)arg1; // IMP: 0x40dc90
- (id /* block */)onShare; // IMP: 0x40dc9c
- (void)setOnShare:(id /* block */)arg1; // IMP: 0x40dca8
- (id /* block */)onMore; // IMP: 0x40dcb4
- (void)setOnMore:(id /* block */)arg1; // IMP: 0x40dcc0
- (id /* block */)onStateChanged; // IMP: 0x40dccc
- (void)setOnStateChanged:(id /* block */)arg1; // IMP: 0x40dcd8
@end

// Binary Class Addr: 0x888158 | Module: DIIns/PlaybackAndOverlay | Size: 24 bytes
@interface DIInsBouncingDotsFooterView : UIView {
@public
    BOOL _animating; // +0x8 (1B)
    NSArray *_dots; // +0x10 (8B)
}
@property (nonatomic, strong) NSArray *dots;
@property (nonatomic) BOOL animating;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x40ef20
- (void)refreshTheme; // IMP: 0x40efdc
- (void)layoutSubviews; // IMP: 0x40f0a8
- (void)startAnimating; // IMP: 0x40f16c
- (void)stopAnimating; // IMP: 0x40f408
- (id)dots; // IMP: 0x40f4a0
- (void)setDots:(id)arg1; // IMP: 0x40f4ac
- (BOOL)animating; // IMP: 0x40f4d8
- (void)setAnimating:(BOOL)arg1; // IMP: 0x40f4e4
@end

// Binary Class Addr: 0x8881a8 | Module: DIIns/HomeAndReels | Size: 232 bytes
@interface DIInsHomeHeroOverlayView : UIView <UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, UIGestureRecognizerDelegate> {
@public
    UIPanGestureRecognizer *_dismissPan; // +0x8 (8B)
    NSUInteger _heroPlayToken; // +0x10 (8B)
    BOOL _isDismissing; // +0x18 (1B)
    BOOL _heroLoadingMore; // +0x19 (1B)
    BOOL _userPaused; // +0x1a (1B)
    BOOL _heroMuted; // +0x1b (1B)
    DIInsHomeFeedContainerView *_homeFeedView; // +0x20 (8B)
    DIInsHomePostItem *_clickedItem; // +0x28 (8B)
    NSMutableArray *_heroPosts; // +0x30 (8B)
    NSMutableSet *_heroSeenIDs; // +0x38 (8B)
    id _heroDataController; // +0x40 (8B)
    NSInteger _currentIndex; // +0x48 (8B)
    UIView *_backdropView; // +0x50 (8B)
    UIView *_stageView; // +0x58 (8B)
    UICollectionView *_collectionView; // +0x60 (8B)
    CAGradientLayer *_topNavGrad; // +0x68 (8B)
    UIView *_topBarView; // +0x70 (8B)
    UIButton *_backBtn; // +0x78 (8B)
    UIButton *_reelsTabBtn; // +0x80 (8B)
    UIButton *_friendsTabBtn; // +0x88 (8B)
    UIButton *_cameraBtn; // +0x90 (8B)
    AVPlayer *_sharedPlayer; // +0x98 (8B)
    AVPlayerLayer *_sharedPlayerLayer; // +0xa0 (8B)
    DIHomePlayerItemObserver *_itemObserver; // +0xa8 (8B)
    NSString *_playingItemID; // +0xb0 (8B)
    NSUInteger _playingURLIdx; // +0xb8 (8B)
    id /* block */ _onDismissCompleted; // +0xc0 (8B)
    CGRect _initialSourceRect; // +0xc8 (32B)
}
@property (nonatomic, weak) DIInsHomeFeedContainerView *homeFeedView;
@property (nonatomic, strong) DIInsHomePostItem *clickedItem;
@property (nonatomic, strong) NSMutableArray *heroPosts;
@property (nonatomic, strong) NSMutableSet *heroSeenIDs;
@property (nonatomic, strong) id heroDataController;
@property (nonatomic) BOOL heroLoadingMore;
@property (nonatomic) NSInteger currentIndex;
@property (nonatomic) CGRect initialSourceRect;
@property (nonatomic, strong) UIView *backdropView;
@property (nonatomic, strong) UIView *stageView;
@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) CAGradientLayer *topNavGrad;
@property (nonatomic, strong) UIView *topBarView;
@property (nonatomic, strong) UIButton *backBtn;
@property (nonatomic, strong) UIButton *reelsTabBtn;
@property (nonatomic, strong) UIButton *friendsTabBtn;
@property (nonatomic, strong) UIButton *cameraBtn;
@property (nonatomic, strong) AVPlayer *sharedPlayer;
@property (nonatomic, strong) AVPlayerLayer *sharedPlayerLayer;
@property (nonatomic, strong) DIHomePlayerItemObserver *itemObserver;
@property (nonatomic, copy) NSString *playingItemID;
@property (nonatomic) NSUInteger playingURLIdx;
@property (nonatomic) BOOL userPaused;
@property (nonatomic) BOOL heroMuted;
@property (nonatomic, copy) id /* block */ onDismissCompleted;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x40f4fc
- (void)handleCleanScreenChanged:(id)arg1; // IMP: 0x40f9b8
- (id)makeTopTitleBtn:(id)arg1 alpha:(double)arg2 action:(SEL)arg3; // IMP: 0x40fac4
- (void)dealloc; // IMP: 0x40fc5c
- (void)appendHeroItems:(id)arg1 excludeHome:(BOOL)arg2; // IMP: 0x40fcb0
- (void)loadIndependentHeroStreamMore:(BOOL)arg1; // IMP: 0x40ff68
- (void)layoutTopBarForSize:(CGSize)arg1; // IMP: 0x4101d4
- (void)refreshStyleForVisibleCells; // IMP: 0x410408
- (void)layoutSubviews; // IMP: 0x4104cc
- (void)presentInWindow:(id)arg1 clickedItem:(id)arg2 fromRect:(CGRect)arg3 handoffPlayer:(id)arg4 layer:(id)arg5 playingItemID:(id)arg6; // IMP: 0x410504
- (void)performSmoothDismiss; // IMP: 0x410b28
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x410e24
- (void)handleDismissPan:(id)arg1; // IMP: 0x410e74
- (void)handleBackTap; // IMP: 0x4110b0
- (void)handleCameraTap; // IMP: 0x4110b4
- (void)handleReelsTabTap; // IMP: 0x4110d8
- (void)handleFriendsTabTap; // IMP: 0x411158
- (void)handleLoop:(id)arg1; // IMP: 0x41117c
- (void)playItemAtIndex:(NSInteger)arg1 urlIndex:(NSUInteger)arg2; // IMP: 0x4112cc
- (NSInteger)collectionView:(id)arg1 numberOfItemsInSection:(NSInteger)arg2; // IMP: 0x41166c
- (CGSize)collectionView:(id)arg1 layout:(id)arg2 sizeForItemAtIndexPath:(id)arg3; // IMP: 0x411698
- (id)collectionView:(id)arg1 cellForItemAtIndexPath:(id)arg2; // IMP: 0x4116b0
- (void)scrollViewDidEndDecelerating:(id)arg1; // IMP: 0x41199c
- (void)scrollViewDidEndDragging:(id)arg1 willDecelerate:(BOOL)arg2; // IMP: 0x411a3c
- (id)homeFeedView; // IMP: 0x411a48
- (void)setHomeFeedView:(id)arg1; // IMP: 0x411a64
- (id)clickedItem; // IMP: 0x411a74
- (void)setClickedItem:(id)arg1; // IMP: 0x411a80
- (id)heroPosts; // IMP: 0x411aac
- (void)setHeroPosts:(id)arg1; // IMP: 0x411ab8
- (id)heroSeenIDs; // IMP: 0x411ae4
- (void)setHeroSeenIDs:(id)arg1; // IMP: 0x411af0
- (id)heroDataController; // IMP: 0x411b1c
- (void)setHeroDataController:(id)arg1; // IMP: 0x411b28
- (BOOL)heroLoadingMore; // IMP: 0x411b54
- (void)setHeroLoadingMore:(BOOL)arg1; // IMP: 0x411b60
- (NSInteger)currentIndex; // IMP: 0x411b6c
- (void)setCurrentIndex:(NSInteger)arg1; // IMP: 0x411b78
- (CGRect)initialSourceRect; // IMP: 0x411b84
- (void)setInitialSourceRect:(CGRect)arg1; // IMP: 0x411b90
- (id)backdropView; // IMP: 0x411b9c
- (void)setBackdropView:(id)arg1; // IMP: 0x411ba8
- (id)stageView; // IMP: 0x411bd4
- (void)setStageView:(id)arg1; // IMP: 0x411be0
- (id)collectionView; // IMP: 0x411c0c
- (void)setCollectionView:(id)arg1; // IMP: 0x411c18
- (id)topNavGrad; // IMP: 0x411c44
- (void)setTopNavGrad:(id)arg1; // IMP: 0x411c50
- (id)topBarView; // IMP: 0x411c7c
- (void)setTopBarView:(id)arg1; // IMP: 0x411c88
- (id)backBtn; // IMP: 0x411cb4
- (void)setBackBtn:(id)arg1; // IMP: 0x411cc0
- (id)reelsTabBtn; // IMP: 0x411cec
- (void)setReelsTabBtn:(id)arg1; // IMP: 0x411cf8
- (id)friendsTabBtn; // IMP: 0x411d24
- (void)setFriendsTabBtn:(id)arg1; // IMP: 0x411d30
- (id)cameraBtn; // IMP: 0x411d5c
- (void)setCameraBtn:(id)arg1; // IMP: 0x411d68
- (id)sharedPlayer; // IMP: 0x411d94
- (void)setSharedPlayer:(id)arg1; // IMP: 0x411da0
- (id)sharedPlayerLayer; // IMP: 0x411dcc
- (void)setSharedPlayerLayer:(id)arg1; // IMP: 0x411dd8
- (id)itemObserver; // IMP: 0x411e04
- (void)setItemObserver:(id)arg1; // IMP: 0x411e10
- (id)playingItemID; // IMP: 0x411e3c
- (void)setPlayingItemID:(id)arg1; // IMP: 0x411e48
- (NSUInteger)playingURLIdx; // IMP: 0x411e54
- (void)setPlayingURLIdx:(NSUInteger)arg1; // IMP: 0x411e60
- (BOOL)userPaused; // IMP: 0x411e6c
- (void)setUserPaused:(BOOL)arg1; // IMP: 0x411e78
- (BOOL)heroMuted; // IMP: 0x411e84
- (void)setHeroMuted:(BOOL)arg1; // IMP: 0x411e90
- (id /* block */)onDismissCompleted; // IMP: 0x411e9c
- (void)setOnDismissCompleted:(id /* block */)arg1; // IMP: 0x411ea8
@end

// Binary Class Addr: 0x8881f8 | Module: DIIns/HomeAndReels | Size: 160 bytes
@interface DIInsHomeFeedContainerView : UIView <UITableViewDataSource, UITableViewDelegate> {
@public
    BOOL _muted; // +0x8 (1B)
    BOOL _holdingPause; // +0x9 (1B)
    BOOL _pendingReloadAfterScroll; // +0xa (1B)
    UITableView *_tableView; // +0x10 (8B)
    UIRefreshControl *_refreshCtrl; // +0x18 (8B)
    DIInsBouncingDotsFooterView *_footerDots; // +0x20 (8B)
    DIInsHomeSkeletonView *_skeletonView; // +0x28 (8B)
    DIInsIGVariableBlurView *_navBlurView; // +0x30 (8B)
    DIInsHomeHeaderView *_headerView; // +0x38 (8B)
    DIInsHomeStoryTrayView *_storyTray; // +0x40 (8B)
    AVPlayer *_player; // +0x48 (8B)
    AVPlayerLayer *_playerLayer; // +0x50 (8B)
    DIHomePlayerItemObserver *_itemObserver; // +0x58 (8B)
    NSString *_playingItemID; // +0x60 (8B)
    NSUInteger _playingURLIdx; // +0x68 (8B)
    NSUInteger _playRequestToken; // +0x70 (8B)
    double _lastOffsetY; // +0x78 (8B)
    double _headerShiftY; // +0x80 (8B)
    double _downwardPullAccum; // +0x88 (8B)
    double _lastAutoPlayScanTS; // +0x90 (8B)
    DIInsHomeHeroOverlayView *_activeHeroOverlay; // +0x98 (8B)
}
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIRefreshControl *refreshCtrl;
@property (nonatomic, strong) DIInsBouncingDotsFooterView *footerDots;
@property (nonatomic, strong) DIInsHomeSkeletonView *skeletonView;
@property (nonatomic, strong) DIInsIGVariableBlurView *navBlurView;
@property (nonatomic, strong) DIInsHomeHeaderView *headerView;
@property (nonatomic, strong) DIInsHomeStoryTrayView *storyTray;
@property (nonatomic, strong) AVPlayer *player;
@property (nonatomic, strong) AVPlayerLayer *playerLayer;
@property (nonatomic, strong) DIHomePlayerItemObserver *itemObserver;
@property (nonatomic, copy) NSString *playingItemID;
@property (nonatomic) NSUInteger playingURLIdx;
@property (nonatomic) NSUInteger playRequestToken;
@property (nonatomic) BOOL muted;
@property (nonatomic) double lastOffsetY;
@property (nonatomic) double headerShiftY;
@property (nonatomic) double downwardPullAccum;
@property (nonatomic) double lastAutoPlayScanTS;
@property (nonatomic) BOOL holdingPause;
@property (nonatomic) BOOL pendingReloadAfterScroll;
@property (nonatomic, weak) DIInsHomeHeroOverlayView *activeHeroOverlay;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x414520
- (void)dealloc; // IMP: 0x4149cc
- (void)applyThemeColors; // IMP: 0x414a0c
- (void)didMoveToWindow; // IMP: 0x414c24
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x414d7c
- (void)layoutSubviews; // IMP: 0x414e14
- (void)handleStorePostsUpdatedReplaced:(BOOL)arg1 appendedCount:(NSUInteger)arg2; // IMP: 0x4150e4
- (void)handleRepostChanged:(id)arg1; // IMP: 0x415430
- (void)handleVideoLoop:(id)arg1; // IMP: 0x4154d0
- (void)handleAppResignActive; // IMP: 0x415590
- (void)pauseAndDetachPlayer; // IMP: 0x415594
- (void)reloadAllData; // IMP: 0x415660
- (void)handlePullRefresh; // IMP: 0x415788
- (void)scrollToTopAndRefresh; // IMP: 0x4157f8
- (void)presentSourceSwitcherMenu; // IMP: 0x415870
- (void)presentPostMoreFallback:(id)arg1; // IMP: 0x415b10
- (void)toggleMuteForItem:(id)arg1 cell:(id)arg2; // IMP: 0x415c84
- (void)handleLongPressHold:(BOOL)arg1 forItem:(id)arg2; // IMP: 0x415dc8
- (id)prepareVisibleCellForItemID:(id)arg1 scrollIfNeeded:(BOOL)arg2; // IMP: 0x415eb8
- (void)openVideoPlayerWithZoomForItem:(id)arg1 sourceCell:(id)arg2; // IMP: 0x4160d4
- (void)playVideoInCell:(id)arg1 urlIndex:(NSUInteger)arg2; // IMP: 0x416364
- (void)updateCenterVideoPlayback; // IMP: 0x416614
- (void)triggerLoadMoreIfNeeded; // IMP: 0x416be8
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x416c98
- (double)tableView:(id)arg1 heightForRowAtIndexPath:(id)arg2; // IMP: 0x416ce0
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x416d7c
- (void)tableView:(id)arg1 willDisplayCell:(id)arg2 forRowAtIndexPath:(id)arg3; // IMP: 0x417008
- (void)scrollViewDidScroll:(id)arg1; // IMP: 0x417160
- (void)applyHeaderShiftLayout; // IMP: 0x4174a4
- (void)scrollViewWillBeginDragging:(id)arg1; // IMP: 0x417568
- (void)finishScrollSettled; // IMP: 0x4175a4
- (void)scrollViewDidEndDecelerating:(id)arg1; // IMP: 0x417610
- (void)scrollViewDidEndDragging:(id)arg1 willDecelerate:(BOOL)arg2; // IMP: 0x417614
- (id)tableView; // IMP: 0x417620
- (void)setTableView:(id)arg1; // IMP: 0x41762c
- (id)refreshCtrl; // IMP: 0x417658
- (void)setRefreshCtrl:(id)arg1; // IMP: 0x417664
- (id)footerDots; // IMP: 0x417690
- (void)setFooterDots:(id)arg1; // IMP: 0x41769c
- (id)skeletonView; // IMP: 0x4176c8
- (void)setSkeletonView:(id)arg1; // IMP: 0x4176d4
- (id)navBlurView; // IMP: 0x417700
- (void)setNavBlurView:(id)arg1; // IMP: 0x41770c
- (id)headerView; // IMP: 0x417738
- (void)setHeaderView:(id)arg1; // IMP: 0x417744
- (id)storyTray; // IMP: 0x417770
- (void)setStoryTray:(id)arg1; // IMP: 0x41777c
- (id)player; // IMP: 0x4177a8
- (void)setPlayer:(id)arg1; // IMP: 0x4177b4
- (id)playerLayer; // IMP: 0x4177e0
- (void)setPlayerLayer:(id)arg1; // IMP: 0x4177ec
- (id)itemObserver; // IMP: 0x417818
- (void)setItemObserver:(id)arg1; // IMP: 0x417824
- (id)playingItemID; // IMP: 0x417850
- (void)setPlayingItemID:(id)arg1; // IMP: 0x41785c
- (NSUInteger)playingURLIdx; // IMP: 0x417868
- (void)setPlayingURLIdx:(NSUInteger)arg1; // IMP: 0x417874
- (NSUInteger)playRequestToken; // IMP: 0x417880
- (void)setPlayRequestToken:(NSUInteger)arg1; // IMP: 0x41788c
- (BOOL)muted; // IMP: 0x417898
- (void)setMuted:(BOOL)arg1; // IMP: 0x4178a4
- (double)lastOffsetY; // IMP: 0x4178b0
- (void)setLastOffsetY:(double)arg1; // IMP: 0x4178bc
- (double)headerShiftY; // IMP: 0x4178c8
- (void)setHeaderShiftY:(double)arg1; // IMP: 0x4178d4
- (double)downwardPullAccum; // IMP: 0x4178e0
- (void)setDownwardPullAccum:(double)arg1; // IMP: 0x4178ec
- (double)lastAutoPlayScanTS; // IMP: 0x4178f8
- (void)setLastAutoPlayScanTS:(double)arg1; // IMP: 0x417904
- (BOOL)holdingPause; // IMP: 0x417910
- (void)setHoldingPause:(BOOL)arg1; // IMP: 0x41791c
- (BOOL)pendingReloadAfterScroll; // IMP: 0x417928
- (void)setPendingReloadAfterScroll:(BOOL)arg1; // IMP: 0x417934
- (id)activeHeroOverlay; // IMP: 0x417940
- (void)setActiveHeroOverlay:(id)arg1; // IMP: 0x41795c
@end

// Binary Class Addr: 0x888248 | Module: DIIns/PlaybackAndOverlay | Size: 32 bytes
@interface DIInsMotionHeartView : UIView {
@public
    CAGradientLayer *_gradientLayer; // +0x8 (8B)
    CALayer *_maskLayer; // +0x10 (8B)
    NSInteger _presetIndex; // +0x18 (8B)
}
@property (nonatomic, strong) CAGradientLayer *gradientLayer;
@property (nonatomic, strong) CALayer *maskLayer;
@property (nonatomic) NSInteger presetIndex;
- (id)initWithFrame:(CGRect)arg1 presetIndex:(NSInteger)arg2; // IMP: 0x41f424
- (void)layoutSubviews; // IMP: 0x41f7d0
- (id)gradientLayer; // IMP: 0x41f860
- (void)setGradientLayer:(id)arg1; // IMP: 0x41f86c
- (id)maskLayer; // IMP: 0x41f898
- (void)setMaskLayer:(id)arg1; // IMP: 0x41f8a4
- (NSInteger)presetIndex; // IMP: 0x41f8d0
- (void)setPresetIndex:(NSInteger)arg1; // IMP: 0x41f8dc
@end

// Binary Class Addr: 0x888298 | Module: DIIns/PlaybackAndOverlay | Size: 64 bytes
@interface DIInsGlassCircleButton : UIView <UIGestureRecognizerDelegate> {
@public
    UIVisualEffectView *_glassView; // +0x8 (8B)
    UIImageView *_iconView; // +0x10 (8B)
    UITapGestureRecognizer *_tapGR; // +0x18 (8B)
    double _iconSide; // +0x20 (8B)
    double _iconOffsetX; // +0x28 (8B)
    double _hitExpand; // +0x30 (8B)
    id /* block */ _onTap; // +0x38 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *glassView;
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UITapGestureRecognizer *tapGR;
@property (nonatomic) double iconSide;
@property (nonatomic) double iconOffsetX;
@property (nonatomic) double hitExpand;
@property (nonatomic, copy) id /* block */ onTap;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithDiameter:(double)arg1 iconSide:(double)arg2 isPrimary:(BOOL)arg3; // IMP: 0x423650
- (void)layoutSubviews; // IMP: 0x423a84
- (BOOL)pointInside:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x423b78
- (void)touchesBegan:(id)arg1 withEvent:(id)arg2; // IMP: 0x423bd8
- (void)touchesEnded:(id)arg1 withEvent:(id)arg2; // IMP: 0x423c50
- (void)touchesCancelled:(id)arg1 withEvent:(id)arg2; // IMP: 0x423cc4
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x423d38
- (BOOL)gestureRecognizer:(id)arg1 shouldBeRequiredToFailByGestureRecognizer:(id)arg2; // IMP: 0x423d3c
- (void)handleTapGR:(id)arg1; // IMP: 0x423d70
- (id)glassView; // IMP: 0x423dc8
- (void)setGlassView:(id)arg1; // IMP: 0x423dd4
- (id)iconView; // IMP: 0x423e00
- (void)setIconView:(id)arg1; // IMP: 0x423e0c
- (id)tapGR; // IMP: 0x423e38
- (void)setTapGR:(id)arg1; // IMP: 0x423e44
- (double)iconSide; // IMP: 0x423e70
- (void)setIconSide:(double)arg1; // IMP: 0x423e7c
- (double)iconOffsetX; // IMP: 0x423e88
- (void)setIconOffsetX:(double)arg1; // IMP: 0x423e94
- (double)hitExpand; // IMP: 0x423ea0
- (void)setHitExpand:(double)arg1; // IMP: 0x423eac
- (id /* block */)onTap; // IMP: 0x423eb8
- (void)setOnTap:(id /* block */)arg1; // IMP: 0x423ec4
@end

// Binary Class Addr: 0x8882e8 | Module: DIIns/PlaybackAndOverlay | Size: 48 bytes
@interface DIInsPlaybackToggleView : UIView {
@public
    BOOL _shown; // +0x8 (1B)
    DIInsGlassCircleButton *_audioButton; // +0x10 (8B)
    DIInsGlassCircleButton *_playButton; // +0x18 (8B)
    UIImageView *_boundPauseIcon; // +0x20 (8B)
    UIViewController *_boundPlayerVC; // +0x28 (8B)
}
@property (nonatomic, strong) DIInsGlassCircleButton *audioButton;
@property (nonatomic, strong) DIInsGlassCircleButton *playButton;
@property (nonatomic, weak) UIImageView *boundPauseIcon;
@property (nonatomic, weak) UIViewController *boundPlayerVC;
@property (nonatomic) BOOL shown;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x423fa0
- (void)refreshAudioIcon; // IMP: 0x4241a0
- (BOOL)isVisiblyActiveInWindow:(id)arg1; // IMP: 0x424264
- (BOOL)isPointInAudioHotzoneInWindow:(CGPoint)arg1; // IMP: 0x424338
- (id)hitButtonForWindowPoint:(CGPoint)arg1; // IMP: 0x4243cc
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x4244d8
- (void)handleAudioToggle; // IMP: 0x4245cc
- (void)handlePlayTap; // IMP: 0x4247ac
- (void)setShown:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x424a18
- (id)audioButton; // IMP: 0x424cd0
- (void)setAudioButton:(id)arg1; // IMP: 0x424cdc
- (id)playButton; // IMP: 0x424d08
- (void)setPlayButton:(id)arg1; // IMP: 0x424d14
- (id)boundPauseIcon; // IMP: 0x424d40
- (void)setBoundPauseIcon:(id)arg1; // IMP: 0x424d5c
- (id)boundPlayerVC; // IMP: 0x424d6c
- (void)setBoundPlayerVC:(id)arg1; // IMP: 0x424d88
- (BOOL)shown; // IMP: 0x424d98
- (void)setShown:(BOOL)arg1; // IMP: 0x424da4
@end

// Binary Class Addr: 0x8883d8 | Module: DIIns/HomeAndReels | Size: 48 bytes
@interface DIInsIconicNoteBubbleView : UIView {
@public
    CAShapeLayer *_bodyAndNubLayer; // +0x8 (8B)
    CAShapeLayer *_smallDotLayer; // +0x10 (8B)
    UIView *_pulseHaloView; // +0x18 (8B)
    double _bodyHeight; // +0x20 (8B)
    double _cornerRadiusPt; // +0x28 (8B)
}
@property (nonatomic, strong) CAShapeLayer *bodyAndNubLayer;
@property (nonatomic, strong) CAShapeLayer *smallDotLayer;
@property (nonatomic, strong) UIView *pulseHaloView;
@property (nonatomic) double bodyHeight;
@property (nonatomic) double cornerRadiusPt;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x4275b4
- (void)applyFillColor:(id)arg1 dark:(BOOL)arg2; // IMP: 0x4277b8
- (void)rebuildPaths; // IMP: 0x42790c
- (void)layoutSubviews; // IMP: 0x427c64
- (void)playShareSuccessBounceAnimation; // IMP: 0x427c94
- (id)bodyAndNubLayer; // IMP: 0x427e08
- (void)setBodyAndNubLayer:(id)arg1; // IMP: 0x427e14
- (id)smallDotLayer; // IMP: 0x427e40
- (void)setSmallDotLayer:(id)arg1; // IMP: 0x427e4c
- (id)pulseHaloView; // IMP: 0x427e78
- (void)setPulseHaloView:(id)arg1; // IMP: 0x427e84
- (double)bodyHeight; // IMP: 0x427eb0
- (void)setBodyHeight:(double)arg1; // IMP: 0x427ebc
- (double)cornerRadiusPt; // IMP: 0x427ec8
- (void)setCornerRadiusPt:(double)arg1; // IMP: 0x427ed4
@end

// Binary Class Addr: 0x888428 | Module: DIIns/PlaybackAndOverlay | Size: 168 bytes
@interface DIInsNoteComposerOverlay : UIView <UITextViewDelegate> {
@public
    UIButton *_closeBtn; // +0x8 (8B)
    UIButton *_deleteNoteBtn; // +0x10 (8B)
    UIView *_centerStage; // +0x18 (8B)
    UIImageView *_avatarView; // +0x20 (8B)
    UIButton *_styleBadgeBtn; // +0x28 (8B)
    DIInsIconicNoteBubbleView *_bubbleBg; // +0x30 (8B)
    UITextView *_textView; // +0x38 (8B)
    UILabel *_placeholderLabel; // +0x40 (8B)
    UILabel *_attachPreviewLabel; // +0x48 (8B)
    UIButton *_musicBtn; // +0x50 (8B)
    UIButton *_locationBtn; // +0x58 (8B)
    UIView *_bottomBar; // +0x60 (8B)
    UIButton *_audienceBtn; // +0x68 (8B)
    UIButton *_shareBtn; // +0x70 (8B)
    NSInteger _selectedStyle; // +0x78 (8B)
    NSInteger _audienceIndex; // +0x80 (8B)
    NSString *_musicText; // +0x88 (8B)
    NSString *_locationText; // +0x90 (8B)
    double _keyboardHeight; // +0x98 (8B)
    id /* block */ _onSaved; // +0xa0 (8B)
}
@property (nonatomic, strong) UIButton *closeBtn;
@property (nonatomic, strong) UIButton *deleteNoteBtn;
@property (nonatomic, strong) UIView *centerStage;
@property (nonatomic, strong) UIImageView *avatarView;
@property (nonatomic, strong) UIButton *styleBadgeBtn;
@property (nonatomic, strong) DIInsIconicNoteBubbleView *bubbleBg;
@property (nonatomic, strong) UITextView *textView;
@property (nonatomic, strong) UILabel *placeholderLabel;
@property (nonatomic, strong) UILabel *attachPreviewLabel;
@property (nonatomic, strong) UIButton *musicBtn;
@property (nonatomic, strong) UIButton *locationBtn;
@property (nonatomic, strong) UIView *bottomBar;
@property (nonatomic, strong) UIButton *audienceBtn;
@property (nonatomic, strong) UIButton *shareBtn;
@property (nonatomic) NSInteger selectedStyle;
@property (nonatomic) NSInteger audienceIndex;
@property (nonatomic, copy) NSString *musicText;
@property (nonatomic, copy) NSString *locationText;
@property (nonatomic) double keyboardHeight;
@property (nonatomic, copy) id /* block */ onSaved;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x427fa0
- (void)dealloc; // IMP: 0x42880c
- (void)handleBackgroundTap; // IMP: 0x428858
- (void)handleKeyboard:(id)arg1; // IMP: 0x428884
- (void)applyThemeAndState; // IMP: 0x42896c
- (void)layoutComposer; // IMP: 0x42920c
- (void)layoutSubviews; // IMP: 0x429818
- (void)textViewDidChange:(id)arg1; // IMP: 0x429848
- (void)handleCycleStyle; // IMP: 0x4298c4
- (void)handleAudienceTap; // IMP: 0x429984
- (void)presentPromptWithTitle:(id)arg1 placeholder:(id)arg2 current:(id)arg3 completion:(id /* block */)arg4; // IMP: 0x4299dc
- (void)handleMusicTap; // IMP: 0x429b70
- (void)handleLocationTap; // IMP: 0x429bf8
- (void)handleShareTap; // IMP: 0x429c80
- (void)handleDeleteNote; // IMP: 0x429e74
- (void)handleClose; // IMP: 0x429f1c
- (void)presentInWindow:(id)arg1 onSaved:(id /* block */)arg2; // IMP: 0x429f24
- (void)dismissWithCompletion:(id /* block */)arg1; // IMP: 0x42a1c0
- (id)closeBtn; // IMP: 0x42a250
- (void)setCloseBtn:(id)arg1; // IMP: 0x42a25c
- (id)deleteNoteBtn; // IMP: 0x42a288
- (void)setDeleteNoteBtn:(id)arg1; // IMP: 0x42a294
- (id)centerStage; // IMP: 0x42a2c0
- (void)setCenterStage:(id)arg1; // IMP: 0x42a2cc
- (id)avatarView; // IMP: 0x42a2f8
- (void)setAvatarView:(id)arg1; // IMP: 0x42a304
- (id)styleBadgeBtn; // IMP: 0x42a330
- (void)setStyleBadgeBtn:(id)arg1; // IMP: 0x42a33c
- (id)bubbleBg; // IMP: 0x42a368
- (void)setBubbleBg:(id)arg1; // IMP: 0x42a374
- (id)textView; // IMP: 0x42a3a0
- (void)setTextView:(id)arg1; // IMP: 0x42a3ac
- (id)placeholderLabel; // IMP: 0x42a3d8
- (void)setPlaceholderLabel:(id)arg1; // IMP: 0x42a3e4
- (id)attachPreviewLabel; // IMP: 0x42a410
- (void)setAttachPreviewLabel:(id)arg1; // IMP: 0x42a41c
- (id)musicBtn; // IMP: 0x42a448
- (void)setMusicBtn:(id)arg1; // IMP: 0x42a454
- (id)locationBtn; // IMP: 0x42a480
- (void)setLocationBtn:(id)arg1; // IMP: 0x42a48c
- (id)bottomBar; // IMP: 0x42a4b8
- (void)setBottomBar:(id)arg1; // IMP: 0x42a4c4
- (id)audienceBtn; // IMP: 0x42a4f0
- (void)setAudienceBtn:(id)arg1; // IMP: 0x42a4fc
- (id)shareBtn; // IMP: 0x42a528
- (void)setShareBtn:(id)arg1; // IMP: 0x42a534
- (NSInteger)selectedStyle; // IMP: 0x42a560
- (void)setSelectedStyle:(NSInteger)arg1; // IMP: 0x42a56c
- (NSInteger)audienceIndex; // IMP: 0x42a578
- (void)setAudienceIndex:(NSInteger)arg1; // IMP: 0x42a584
- (id)musicText; // IMP: 0x42a590
- (void)setMusicText:(id)arg1; // IMP: 0x42a59c
- (id)locationText; // IMP: 0x42a5a8
- (void)setLocationText:(id)arg1; // IMP: 0x42a5b4
- (double)keyboardHeight; // IMP: 0x42a5c0
- (void)setKeyboardHeight:(double)arg1; // IMP: 0x42a5cc
- (id /* block */)onSaved; // IMP: 0x42a5d8
- (void)setOnSaved:(id /* block */)arg1; // IMP: 0x42a5e4
@end

// Binary Class Addr: 0x888478 | Module: DIIns/Profile | Size: 64 bytes
@interface DIInsProfileNavOverlay : UIView {
@public
    DIProfilePageBridge *_bridge; // +0x8 (8B)
    UIButton *_leftBtn; // +0x10 (8B)
    UIButton *_titleBtn; // +0x18 (8B)
    UIImageView *_chevronView; // +0x20 (8B)
    UIButton *_starBtn; // +0x28 (8B)
    UIButton *_searchBtn; // +0x30 (8B)
    UIButton *_rightBtn; // +0x38 (8B)
}
@property (nonatomic, weak) DIProfilePageBridge *bridge;
@property (nonatomic, strong) UIButton *leftBtn;
@property (nonatomic, strong) UIButton *titleBtn;
@property (nonatomic, strong) UIImageView *chevronView;
@property (nonatomic, strong) UIButton *starBtn;
@property (nonatomic, strong) UIButton *searchBtn;
@property (nonatomic, strong) UIButton *rightBtn;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x42b1c8
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x42b39c
- (void)refreshWithBridge:(id)arg1; // IMP: 0x42b3f8
- (void)layoutSubviews; // IMP: 0x42ba5c
- (void)handleLeftTap; // IMP: 0x42be48
- (void)handleTitleTap; // IMP: 0x42bfb0
- (void)handleStarTap; // IMP: 0x42c044
- (void)handleSearchTap; // IMP: 0x42c09c
- (void)handleRightTap; // IMP: 0x42c140
- (void)handleRightLongPress:(id)arg1; // IMP: 0x42c448
- (id)bridge; // IMP: 0x42c550
- (void)setBridge:(id)arg1; // IMP: 0x42c56c
- (id)leftBtn; // IMP: 0x42c57c
- (void)setLeftBtn:(id)arg1; // IMP: 0x42c588
- (id)titleBtn; // IMP: 0x42c5b4
- (void)setTitleBtn:(id)arg1; // IMP: 0x42c5c0
- (id)chevronView; // IMP: 0x42c5ec
- (void)setChevronView:(id)arg1; // IMP: 0x42c5f8
- (id)starBtn; // IMP: 0x42c624
- (void)setStarBtn:(id)arg1; // IMP: 0x42c630
- (id)searchBtn; // IMP: 0x42c65c
- (void)setSearchBtn:(id)arg1; // IMP: 0x42c668
- (id)rightBtn; // IMP: 0x42c694
- (void)setRightBtn:(id)arg1; // IMP: 0x42c6a0
@end

// Binary Class Addr: 0x8884c8 | Module: DIIns/Profile | Size: 200 bytes
@interface DIInsProfileHeaderCardView : UIView {
@public
    BOOL _boundProfileHasStory; // +0x8 (1B)
    BOOL _boundProfileIsLive; // +0x9 (1B)
    BOOL _localOtherFollowed; // +0xa (1B)
    DIProfilePageBridge *_bridge; // +0x10 (8B)
    UIView *_avatarOuterRing; // +0x18 (8B)
    CAGradientLayer *_avatarRingGradLayer; // +0x20 (8B)
    CAShapeLayer *_avatarRingMaskLayer; // +0x28 (8B)
    UIButton *_avatarButton; // +0x30 (8B)
    UIImageView *_avatarImageView; // +0x38 (8B)
    UIButton *_avatarPlusBadge; // +0x40 (8B)
    DIInsIconicNoteBubbleView *_noteBubbleView; // +0x48 (8B)
    UILabel *_noteMainLabel; // +0x50 (8B)
    UILabel *_noteSubLabel; // +0x58 (8B)
    UILabel *_nicknameLabel; // +0x60 (8B)
    NSArray *_statButtons; // +0x68 (8B)
    NSArray *_statNumLabels; // +0x70 (8B)
    NSArray *_statSubLabels; // +0x78 (8B)
    NSInteger _activeStatSlotCount; // +0x80 (8B)
    UILabel *_bioLabel; // +0x88 (8B)
    UIButton *_idPillBtn; // +0x90 (8B)
    UIImageView *_idPillIcon; // +0x98 (8B)
    UILabel *_idPillLabel; // +0xa0 (8B)
    UIButton *_primaryBtn; // +0xa8 (8B)
    UIButton *_secondaryBtn; // +0xb0 (8B)
    UIButton *_discoverBtn; // +0xb8 (8B)
    NSString *_resolvedDouyinID; // +0xc0 (8B)
}
@property (nonatomic, weak) DIProfilePageBridge *bridge;
@property (nonatomic, strong) UIView *avatarOuterRing;
@property (nonatomic, strong) CAGradientLayer *avatarRingGradLayer;
@property (nonatomic, strong) CAShapeLayer *avatarRingMaskLayer;
@property (nonatomic) BOOL boundProfileHasStory;
@property (nonatomic) BOOL boundProfileIsLive;
@property (nonatomic, strong) UIButton *avatarButton;
@property (nonatomic, strong) UIImageView *avatarImageView;
@property (nonatomic, strong) UIButton *avatarPlusBadge;
@property (nonatomic, strong) DIInsIconicNoteBubbleView *noteBubbleView;
@property (nonatomic, strong) UILabel *noteMainLabel;
@property (nonatomic, strong) UILabel *noteSubLabel;
@property (nonatomic, strong) UILabel *nicknameLabel;
@property (nonatomic, strong) NSArray *statButtons;
@property (nonatomic, strong) NSArray *statNumLabels;
@property (nonatomic, strong) NSArray *statSubLabels;
@property (nonatomic) NSInteger activeStatSlotCount;
@property (nonatomic, strong) UILabel *bioLabel;
@property (nonatomic, strong) UIButton *idPillBtn;
@property (nonatomic, strong) UIImageView *idPillIcon;
@property (nonatomic, strong) UILabel *idPillLabel;
@property (nonatomic, strong) UIButton *primaryBtn;
@property (nonatomic, strong) UIButton *secondaryBtn;
@property (nonatomic, strong) UIButton *discoverBtn;
@property (nonatomic, copy) NSString *resolvedDouyinID;
@property (nonatomic) BOOL localOtherFollowed;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x42d02c
- (void)dealloc; // IMP: 0x42d6b8
- (id)makeStatColumnWithNum:(id *)arg1 sub:(id *)arg2 subText:(id)arg3; // IMP: 0x42d700
- (id)makeActionPillButton:(SEL)arg1; // IMP: 0x42d810
- (void)handleMyAvatarUpdated:(id)arg1; // IMP: 0x42d8b8
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x42d950
- (void)startGentleNoteFloatIfNeeded; // IMP: 0x42d9a8
- (void)playNotePublishedAnimation; // IMP: 0x42db00
- (void)refreshWithBridge:(id)arg1; // IMP: 0x42db6c
- (void)layoutSubviews; // IMP: 0x42fac4
- (void)openAvatarPreview; // IMP: 0x4304dc
- (void)handleAvatarTap; // IMP: 0x430678
- (void)handleAvatarLongPress:(id)arg1; // IMP: 0x430e1c
- (void)handleAvatarPlusTap; // IMP: 0x430efc
- (void)handleStatTap:(id)arg1; // IMP: 0x430f90
- (void)handlePrimaryTap; // IMP: 0x43135c
- (void)handleSecondaryTap; // IMP: 0x431594
- (void)handleDiscoverTap; // IMP: 0x43188c
- (void)handleCopyIDTap; // IMP: 0x431964
- (void)handleNoteTap; // IMP: 0x431a10
- (id)bridge; // IMP: 0x431b04
- (void)setBridge:(id)arg1; // IMP: 0x431b20
- (id)avatarOuterRing; // IMP: 0x431b30
- (void)setAvatarOuterRing:(id)arg1; // IMP: 0x431b3c
- (id)avatarRingGradLayer; // IMP: 0x431b68
- (void)setAvatarRingGradLayer:(id)arg1; // IMP: 0x431b74
- (id)avatarRingMaskLayer; // IMP: 0x431ba0
- (void)setAvatarRingMaskLayer:(id)arg1; // IMP: 0x431bac
- (BOOL)boundProfileHasStory; // IMP: 0x431bd8
- (void)setBoundProfileHasStory:(BOOL)arg1; // IMP: 0x431be4
- (BOOL)boundProfileIsLive; // IMP: 0x431bf0
- (void)setBoundProfileIsLive:(BOOL)arg1; // IMP: 0x431bfc
- (id)avatarButton; // IMP: 0x431c08
- (void)setAvatarButton:(id)arg1; // IMP: 0x431c14
- (id)avatarImageView; // IMP: 0x431c40
- (void)setAvatarImageView:(id)arg1; // IMP: 0x431c4c
- (id)avatarPlusBadge; // IMP: 0x431c78
- (void)setAvatarPlusBadge:(id)arg1; // IMP: 0x431c84
- (id)noteBubbleView; // IMP: 0x431cb0
- (void)setNoteBubbleView:(id)arg1; // IMP: 0x431cbc
- (id)noteMainLabel; // IMP: 0x431ce8
- (void)setNoteMainLabel:(id)arg1; // IMP: 0x431cf4
- (id)noteSubLabel; // IMP: 0x431d20
- (void)setNoteSubLabel:(id)arg1; // IMP: 0x431d2c
- (id)nicknameLabel; // IMP: 0x431d58
- (void)setNicknameLabel:(id)arg1; // IMP: 0x431d64
- (id)statButtons; // IMP: 0x431d90
- (void)setStatButtons:(id)arg1; // IMP: 0x431d9c
- (id)statNumLabels; // IMP: 0x431dc8
- (void)setStatNumLabels:(id)arg1; // IMP: 0x431dd4
- (id)statSubLabels; // IMP: 0x431e00
- (void)setStatSubLabels:(id)arg1; // IMP: 0x431e0c
- (NSInteger)activeStatSlotCount; // IMP: 0x431e38
- (void)setActiveStatSlotCount:(NSInteger)arg1; // IMP: 0x431e44
- (id)bioLabel; // IMP: 0x431e50
- (void)setBioLabel:(id)arg1; // IMP: 0x431e5c
- (id)idPillBtn; // IMP: 0x431e88
- (void)setIdPillBtn:(id)arg1; // IMP: 0x431e94
- (id)idPillIcon; // IMP: 0x431ec0
- (void)setIdPillIcon:(id)arg1; // IMP: 0x431ecc
- (id)idPillLabel; // IMP: 0x431ef8
- (void)setIdPillLabel:(id)arg1; // IMP: 0x431f04
- (id)primaryBtn; // IMP: 0x431f30
- (void)setPrimaryBtn:(id)arg1; // IMP: 0x431f3c
- (id)secondaryBtn; // IMP: 0x431f68
- (void)setSecondaryBtn:(id)arg1; // IMP: 0x431f74
- (id)discoverBtn; // IMP: 0x431fa0
- (void)setDiscoverBtn:(id)arg1; // IMP: 0x431fac
- (id)resolvedDouyinID; // IMP: 0x431fd8
- (void)setResolvedDouyinID:(id)arg1; // IMP: 0x431fe4
- (BOOL)localOtherFollowed; // IMP: 0x431ff0
- (void)setLocalOtherFollowed:(BOOL)arg1; // IMP: 0x431ffc
@end

// Binary Class Addr: 0x8885e0 | Module: DIIns/EnhancedMore | Size: 88 bytes
@interface DIInsMoreMenuEntry : NSObject {
@public
    BOOL _destructive; // +0x8 (1B)
    BOOL _isSwitch; // +0x9 (1B)
    BOOL _switchOn; // +0xa (1B)
    NSString *_title; // +0x10 (8B)
    NSString *_iconKind; // +0x18 (8B)
    NSInteger _sortBucket; // +0x20 (8B)
    id _containerCell; // +0x28 (8B)
    UICollectionView *_innerCV; // +0x30 (8B)
    NSIndexPath *_indexPath; // +0x38 (8B)
    id _nativeCell; // +0x40 (8B)
    id _rawModel; // +0x48 (8B)
    id /* block */ _customAction; // +0x50 (8B)
}
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *iconKind;
@property (nonatomic) BOOL destructive;
@property (nonatomic) BOOL isSwitch;
@property (nonatomic) BOOL switchOn;
@property (nonatomic) NSInteger sortBucket;
@property (nonatomic, weak) id containerCell;
@property (nonatomic, weak) UICollectionView *innerCV;
@property (nonatomic, strong) NSIndexPath *indexPath;
@property (nonatomic, weak) id nativeCell;
@property (nonatomic, weak) id rawModel;
@property (nonatomic, copy) id /* block */ customAction;
- (id)title; // IMP: 0x4332e8
- (void)setTitle:(id)arg1; // IMP: 0x4332ec
- (id)iconKind; // IMP: 0x4332f0
- (void)setIconKind:(id)arg1; // IMP: 0x4332f4
- (BOOL)destructive; // IMP: 0x4332f8
- (void)setDestructive:(BOOL)arg1; // IMP: 0x4332fc
- (BOOL)isSwitch; // IMP: 0x433300
- (void)setIsSwitch:(BOOL)arg1; // IMP: 0x433304
- (BOOL)switchOn; // IMP: 0x433308
- (void)setSwitchOn:(BOOL)arg1; // IMP: 0x43330c
- (NSInteger)sortBucket; // IMP: 0x433310
- (void)setSortBucket:(NSInteger)arg1; // IMP: 0x433314
- (id)containerCell; // IMP: 0x433318
- (void)setContainerCell:(id)arg1; // IMP: 0x43332c
- (id)innerCV; // IMP: 0x433330
- (void)setInnerCV:(id)arg1; // IMP: 0x433344
- (id)indexPath; // IMP: 0x433348
- (void)setIndexPath:(id)arg1; // IMP: 0x43334c
- (id)nativeCell; // IMP: 0x433368
- (void)setNativeCell:(id)arg1; // IMP: 0x43337c
- (id)rawModel; // IMP: 0x433380
- (void)setRawModel:(id)arg1; // IMP: 0x433394
- (id /* block */)customAction; // IMP: 0x433398
- (void)setCustomAction:(id /* block */)arg1; // IMP: 0x43339c
@end

// Binary Class Addr: 0x888608 | Module: DIIns/EnhancedMore | Size: 56 bytes
@interface DIInsMoreMenuRowButton : UIControl {
@public
    DIInsMoreMenuEntry *_entry; // +0x8 (8B)
    UIView *_highlightBg; // +0x10 (8B)
    UIImageView *_iconView; // +0x18 (8B)
    UILabel *_titleLabel; // +0x20 (8B)
    UISwitch *_toggleSwitch; // +0x28 (8B)
    id /* block */ _onPick; // +0x30 (8B)
}
@property (nonatomic, strong) DIInsMoreMenuEntry *entry;
@property (nonatomic, strong) UIView *highlightBg;
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UISwitch *toggleSwitch;
@property (nonatomic, copy) id /* block */ onPick;
- (id)initWithEntry:(id)arg1 dark:(BOOL)arg2; // IMP: 0x4333d4
- (void)setHighlighted:(BOOL)arg1; // IMP: 0x433804
- (void)layoutSubviews; // IMP: 0x43386c
- (void)handleTap; // IMP: 0x4339d4
- (void)handleSwitchChanged; // IMP: 0x433a98
- (id)entry; // IMP: 0x433b34
- (void)setEntry:(id)arg1; // IMP: 0x433b40
- (id)highlightBg; // IMP: 0x433b6c
- (void)setHighlightBg:(id)arg1; // IMP: 0x433b78
- (id)iconView; // IMP: 0x433ba4
- (void)setIconView:(id)arg1; // IMP: 0x433bb0
- (id)titleLabel; // IMP: 0x433bdc
- (void)setTitleLabel:(id)arg1; // IMP: 0x433be8
- (id)toggleSwitch; // IMP: 0x433c14
- (void)setToggleSwitch:(id)arg1; // IMP: 0x433c20
- (id /* block */)onPick; // IMP: 0x433c4c
- (void)setOnPick:(id /* block */)arg1; // IMP: 0x433c58
@end

// Binary Class Addr: 0x888658 | Module: DIIns/EnhancedMore | Size: 80 bytes
@interface DIInsProfileMoreMenuOverlay : UIView {
@public
    BOOL _didAnimateIn; // +0x8 (1B)
    UIViewController *_hostMenuVC; // +0x10 (8B)
    UIControl *_dismissBg; // +0x18 (8B)
    UIView *_shadowContainer; // +0x20 (8B)
    UIVisualEffectView *_glassView; // +0x28 (8B)
    UIView *_glassTintView; // +0x30 (8B)
    UIScrollView *_scrollView; // +0x38 (8B)
    NSArray *_rowButtons; // +0x40 (8B)
    NSString *_entriesSignature; // +0x48 (8B)
}
@property (nonatomic, weak) UIViewController *hostMenuVC;
@property (nonatomic, strong) UIControl *dismissBg;
@property (nonatomic, strong) UIView *shadowContainer;
@property (nonatomic, strong) UIVisualEffectView *glassView;
@property (nonatomic, strong) UIView *glassTintView;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) NSArray *rowButtons;
@property (nonatomic, copy) NSString *entriesSignature;
@property (nonatomic) BOOL didAnimateIn;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x434344
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x434754
- (void)dismissNativeMenuVC; // IMP: 0x4347b8
- (void)handleDismissTap; // IMP: 0x43484c
- (id)collectEntriesFromMenuVC:(id)arg1; // IMP: 0x4348a8
- (void)executeEntry:(id)arg1; // IMP: 0x435270
- (void)syncWithMenuVC:(id)arg1; // IMP: 0x43547c
- (void)layoutMenuAnimated:(BOOL)arg1; // IMP: 0x4359fc
- (void)layoutSubviews; // IMP: 0x435e6c
- (id)hostMenuVC; // IMP: 0x435ebc
- (void)setHostMenuVC:(id)arg1; // IMP: 0x435ed8
- (id)dismissBg; // IMP: 0x435ee8
- (void)setDismissBg:(id)arg1; // IMP: 0x435ef4
- (id)shadowContainer; // IMP: 0x435f20
- (void)setShadowContainer:(id)arg1; // IMP: 0x435f2c
- (id)glassView; // IMP: 0x435f58
- (void)setGlassView:(id)arg1; // IMP: 0x435f64
- (id)glassTintView; // IMP: 0x435f90
- (void)setGlassTintView:(id)arg1; // IMP: 0x435f9c
- (id)scrollView; // IMP: 0x435fc8
- (void)setScrollView:(id)arg1; // IMP: 0x435fd4
- (id)rowButtons; // IMP: 0x436000
- (void)setRowButtons:(id)arg1; // IMP: 0x43600c
- (id)entriesSignature; // IMP: 0x436038
- (void)setEntriesSignature:(id)arg1; // IMP: 0x436044
- (BOOL)didAnimateIn; // IMP: 0x436050
- (void)setDidAnimateIn:(BOOL)arg1; // IMP: 0x43605c
@end

// Binary Class Addr: 0x8886a8 | Module: DIIns/PlaybackAndOverlay | Size: 96 bytes
@interface DIInsCustomProgressOverlayView : UIView {
@public
    CAShapeLayer *_bgLayer; // +0x8 (8B)
    CAShapeLayer *_playedLayer; // +0x10 (8B)
    CAGradientLayer *_gradLayer; // +0x18 (8B)
    CAShapeLayer *_gradMaskLayer; // +0x20 (8B)
    CALayer *_thumbGlowLayer; // +0x28 (8B)
    CALayer *_thumbDotLayer; // +0x30 (8B)
    CADisplayLink *_displayLink; // +0x38 (8B)
    double _phase; // +0x40 (8B)
    BOOL _dragging; // +0x48 (1B)
    NSInteger _styleMode; // +0x50 (8B)
    double _progress; // +0x58 (8B)
}
@property (nonatomic) NSInteger styleMode;
@property (nonatomic) double progress;
@property (nonatomic) BOOL dragging;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x43bb34
- (void)dealloc; // IMP: 0x43bf2c
- (void)didMoveToWindow; // IMP: 0x43bf70
- (void)setHidden:(BOOL)arg1; // IMP: 0x43bfc0
- (void)setStyleMode:(NSInteger)arg1; // IMP: 0x43bff0
- (void)setProgress:(double)arg1; // IMP: 0x43c02c
- (void)syncDisplayLinkState; // IMP: 0x43c070
- (void)onTick:(id)arg1; // IMP: 0x43c1a8
- (void)layoutSubviews; // IMP: 0x43c254
- (void)redrawAll; // IMP: 0x43c284
- (NSInteger)styleMode; // IMP: 0x43d090
- (double)progress; // IMP: 0x43d09c
- (BOOL)dragging; // IMP: 0x43d0a8
- (void)setDragging:(BOOL)arg1; // IMP: 0x43d0b4
@end

// Binary Class Addr: 0x8887e8 | Module: DIIns/PlaybackAndOverlay | Size: 72 bytes
@interface DIInsRepostToastView : UIView {
@public
    UIVisualEffectView *_blurView; // +0x8 (8B)
    UIView *_tintOverlay; // +0x10 (8B)
    UIImageView *_iconView; // +0x18 (8B)
    UILabel *_titleLabel; // +0x20 (8B)
    UIButton *_undoButton; // +0x28 (8B)
    NSString *_targetItemID; // +0x30 (8B)
    id /* block */ _onUndoBlock; // +0x38 (8B)
    NSUInteger _dismissGen; // +0x40 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *blurView;
@property (nonatomic, strong) UIView *tintOverlay;
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIButton *undoButton;
@property (nonatomic, copy) NSString *targetItemID;
@property (nonatomic, copy) id /* block */ onUndoBlock;
@property (nonatomic) NSUInteger dismissGen;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x443f8c
- (void)layoutSubviews; // IMP: 0x4444c4
- (void)handleUndoTap; // IMP: 0x4445f4
- (void)showInWindow:(id)arg1 itemID:(id)arg2 onUndo:(id /* block */)arg3; // IMP: 0x444670
- (void)dismissAnimated; // IMP: 0x444844
- (id)blurView; // IMP: 0x444918
- (void)setBlurView:(id)arg1; // IMP: 0x444924
- (id)tintOverlay; // IMP: 0x444950
- (void)setTintOverlay:(id)arg1; // IMP: 0x44495c
- (id)iconView; // IMP: 0x444988
- (void)setIconView:(id)arg1; // IMP: 0x444994
- (id)titleLabel; // IMP: 0x4449c0
- (void)setTitleLabel:(id)arg1; // IMP: 0x4449cc
- (id)undoButton; // IMP: 0x4449f8
- (void)setUndoButton:(id)arg1; // IMP: 0x444a04
- (id)targetItemID; // IMP: 0x444a30
- (void)setTargetItemID:(id)arg1; // IMP: 0x444a3c
- (id /* block */)onUndoBlock; // IMP: 0x444a48
- (void)setOnUndoBlock:(id /* block */)arg1; // IMP: 0x444a54
- (NSUInteger)dismissGen; // IMP: 0x444a60
- (void)setDismissGen:(NSUInteger)arg1; // IMP: 0x444a6c
@end

// Binary Class Addr: 0x888838 | Module: DIIns/PlaybackAndOverlay | Size: 48 bytes
@interface DIInsThoughtBubbleView : UIView {
@public
    BOOL _largeMode; // +0x8 (1B)
    UIView *_pillView; // +0x10 (8B)
    UIView *_tailBigDot; // +0x18 (8B)
    UIView *_tailSmallDot; // +0x20 (8B)
    UILabel *_textLabel; // +0x28 (8B)
}
@property (nonatomic, strong) UIView *pillView;
@property (nonatomic, strong) UIView *tailBigDot;
@property (nonatomic, strong) UIView *tailSmallDot;
@property (nonatomic, strong) UILabel *textLabel;
@property (nonatomic) BOOL largeMode;
- (id)initWithLargeMode:(BOOL)arg1; // IMP: 0x448870
- (void)layoutSubviews; // IMP: 0x448c80
- (id)pillView; // IMP: 0x448e24
- (void)setPillView:(id)arg1; // IMP: 0x448e30
- (id)tailBigDot; // IMP: 0x448e5c
- (void)setTailBigDot:(id)arg1; // IMP: 0x448e68
- (id)tailSmallDot; // IMP: 0x448e94
- (void)setTailSmallDot:(id)arg1; // IMP: 0x448ea0
- (id)textLabel; // IMP: 0x448ecc
- (void)setTextLabel:(id)arg1; // IMP: 0x448ed8
- (BOOL)largeMode; // IMP: 0x448f04
- (void)setLargeMode:(BOOL)arg1; // IMP: 0x448f10
@end

// Binary Class Addr: 0x888888 | Module: DIIns/PlaybackAndOverlay | Size: 72 bytes
@interface DIInsFloatingRepostBubbleView : UIView {
@public
    BOOL _floatingAnimRunning; // +0x8 (1B)
    UIView *_floatContainer; // +0x10 (8B)
    UIImageView *_avatarView; // +0x18 (8B)
    UIView *_badgeCircle; // +0x20 (8B)
    UIImageView *_badgeIcon; // +0x28 (8B)
    DIInsThoughtBubbleView *_bubbleView; // +0x30 (8B)
    NSString *_itemID; // +0x38 (8B)
    UIViewController *_interactionVC; // +0x40 (8B)
}
@property (nonatomic, strong) UIView *floatContainer;
@property (nonatomic, strong) UIImageView *avatarView;
@property (nonatomic, strong) UIView *badgeCircle;
@property (nonatomic, strong) UIImageView *badgeIcon;
@property (nonatomic, strong) DIInsThoughtBubbleView *bubbleView;
@property (nonatomic, copy) NSString *itemID;
@property (nonatomic, weak) UIViewController *interactionVC;
@property (nonatomic) BOOL floatingAnimRunning;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x444eb4
- (void)dealloc; // IMP: 0x4451b4
- (void)handleAvatarUpdated:(id)arg1; // IMP: 0x445200
- (void)handleTap; // IMP: 0x445274
- (void)configureForItemID:(id)arg1 interactionVC:(id)arg2; // IMP: 0x4453f4
- (void)refreshContentAnimated:(BOOL)arg1; // IMP: 0x44545c
- (void)startFloatingAnimation; // IMP: 0x44589c
- (void)stopFloatingAnimation; // IMP: 0x4459d0
- (void)didMoveToWindow; // IMP: 0x445a24
- (id)floatContainer; // IMP: 0x445a90
- (void)setFloatContainer:(id)arg1; // IMP: 0x445a9c
- (id)avatarView; // IMP: 0x445ac8
- (void)setAvatarView:(id)arg1; // IMP: 0x445ad4
- (id)badgeCircle; // IMP: 0x445b00
- (void)setBadgeCircle:(id)arg1; // IMP: 0x445b0c
- (id)badgeIcon; // IMP: 0x445b38
- (void)setBadgeIcon:(id)arg1; // IMP: 0x445b44
- (id)bubbleView; // IMP: 0x445b70
- (void)setBubbleView:(id)arg1; // IMP: 0x445b7c
- (id)itemID; // IMP: 0x445ba8
- (void)setItemID:(id)arg1; // IMP: 0x445bb4
- (id)interactionVC; // IMP: 0x445bc0
- (void)setInteractionVC:(id)arg1; // IMP: 0x445bdc
- (BOOL)floatingAnimRunning; // IMP: 0x445bec
- (void)setFloatingAnimRunning:(BOOL)arg1; // IMP: 0x445bf8
@end

// Binary Class Addr: 0x8888d8 | Module: DIIns/PlaybackAndOverlay | Size: 120 bytes
@interface DIInsRepostComposerOverlay : UIView <UITextFieldDelegate> {
@public
    NSString *_itemID; // +0x8 (8B)
    UIView *_backdropView; // +0x10 (8B)
    UIView *_contentContainer; // +0x18 (8B)
    UIImageView *_avatarView; // +0x20 (8B)
    UIView *_badgeCircle; // +0x28 (8B)
    UIImageView *_badgeIcon; // +0x30 (8B)
    DIInsThoughtBubbleView *_bubbleView; // +0x38 (8B)
    UITextField *_textField; // +0x40 (8B)
    UIView *_disclaimerRow; // +0x48 (8B)
    UILabel *_disclaimerLabel; // +0x50 (8B)
    UIButton *_deleteButton; // +0x58 (8B)
    UIScrollView *_emojiScrollView; // +0x60 (8B)
    UIButton *_saveButton; // +0x68 (8B)
    double _keyboardHeight; // +0x70 (8B)
}
@property (nonatomic, copy) NSString *itemID;
@property (nonatomic, strong) UIView *backdropView;
@property (nonatomic, strong) UIView *contentContainer;
@property (nonatomic, strong) UIImageView *avatarView;
@property (nonatomic, strong) UIView *badgeCircle;
@property (nonatomic, strong) UIImageView *badgeIcon;
@property (nonatomic, strong) DIInsThoughtBubbleView *bubbleView;
@property (nonatomic, strong) UITextField *textField;
@property (nonatomic, strong) UIView *disclaimerRow;
@property (nonatomic, strong) UILabel *disclaimerLabel;
@property (nonatomic, strong) UIButton *deleteButton;
@property (nonatomic, strong) UIScrollView *emojiScrollView;
@property (nonatomic, strong) UIButton *saveButton;
@property (nonatomic) double keyboardHeight;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x446bfc
- (void)dealloc; // IMP: 0x447238
- (void)buildEmojiButtons; // IMP: 0x447284
- (void)handleAvatarUpdated:(id)arg1; // IMP: 0x44739c
- (void)handleKeyboardFrame:(id)arg1; // IMP: 0x447410
- (void)handleTextChanged; // IMP: 0x4474f8
- (void)handleEmojiTap:(id)arg1; // IMP: 0x4475b0
- (void)handleSaveTap; // IMP: 0x44771c
- (void)handleDeleteRepost; // IMP: 0x4478d4
- (void)handleBackdropTap; // IMP: 0x447928
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x44798c
- (void)layoutBubbleSizeAnimated:(BOOL)arg1; // IMP: 0x4479a4
- (void)layoutComposerWidgets; // IMP: 0x447ca8
- (void)layoutSubviews; // IMP: 0x44807c
- (void)presentInWindow:(id)arg1 itemID:(id)arg2; // IMP: 0x4480b8
- (void)dismissAnimated; // IMP: 0x448328
- (id)itemID; // IMP: 0x448394
- (void)setItemID:(id)arg1; // IMP: 0x4483a0
- (id)backdropView; // IMP: 0x4483ac
- (void)setBackdropView:(id)arg1; // IMP: 0x4483b8
- (id)contentContainer; // IMP: 0x4483e4
- (void)setContentContainer:(id)arg1; // IMP: 0x4483f0
- (id)avatarView; // IMP: 0x44841c
- (void)setAvatarView:(id)arg1; // IMP: 0x448428
- (id)badgeCircle; // IMP: 0x448454
- (void)setBadgeCircle:(id)arg1; // IMP: 0x448460
- (id)badgeIcon; // IMP: 0x44848c
- (void)setBadgeIcon:(id)arg1; // IMP: 0x448498
- (id)bubbleView; // IMP: 0x4484c4
- (void)setBubbleView:(id)arg1; // IMP: 0x4484d0
- (id)textField; // IMP: 0x4484fc
- (void)setTextField:(id)arg1; // IMP: 0x448508
- (id)disclaimerRow; // IMP: 0x448534
- (void)setDisclaimerRow:(id)arg1; // IMP: 0x448540
- (id)disclaimerLabel; // IMP: 0x44856c
- (void)setDisclaimerLabel:(id)arg1; // IMP: 0x448578
- (id)deleteButton; // IMP: 0x4485a4
- (void)setDeleteButton:(id)arg1; // IMP: 0x4485b0
- (id)emojiScrollView; // IMP: 0x4485dc
- (void)setEmojiScrollView:(id)arg1; // IMP: 0x4485e8
- (id)saveButton; // IMP: 0x448614
- (void)setSaveButton:(id)arg1; // IMP: 0x448620
- (double)keyboardHeight; // IMP: 0x44864c
- (void)setKeyboardHeight:(double)arg1; // IMP: 0x448658
@end

// Binary Class Addr: 0x888928 | Module: DIIns/PlaybackAndOverlay | Size: 72 bytes
@interface DIInsLiveRightStackHUD : UIView <UIGestureRecognizerDelegate> {
@public
    UISlider *_slY; // +0x8 (8B)
    UISlider *_slX; // +0x10 (8B)
    UISlider *_slS; // +0x18 (8B)
    UISlider *_slA; // +0x20 (8B)
    UILabel *_lblY; // +0x28 (8B)
    UILabel *_lblX; // +0x30 (8B)
    UILabel *_lblS; // +0x38 (8B)
    UILabel *_lblA; // +0x40 (8B)
}
@property (nonatomic, strong) UISlider *slY;
@property (nonatomic, strong) UISlider *slX;
@property (nonatomic, strong) UISlider *slS;
@property (nonatomic, strong) UISlider *slA;
@property (nonatomic, strong) UILabel *lblY;
@property (nonatomic, strong) UILabel *lblX;
@property (nonatomic, strong) UILabel *lblS;
@property (nonatomic, strong) UILabel *lblA;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x44bf54
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x44c3f8
- (id)makeRow:(id)arg1 y:(double)arg2 slider:(id *)arg3 min:(float)arg4 max:(float)arg5 val:(float)arg6; // IMP: 0x44c410
- (void)refreshLabels; // IMP: 0x44c5b4
- (void)handleSliderChanged; // IMP: 0x44c6fc
- (void)handleSliderCommit; // IMP: 0x44c7e8
- (void)handleReset; // IMP: 0x44c7ec
- (void)handleDone; // IMP: 0x44c87c
- (void)handlePan:(id)arg1; // IMP: 0x44c8d4
- (id)slY; // IMP: 0x44c9d4
- (void)setSlY:(id)arg1; // IMP: 0x44c9e0
- (id)slX; // IMP: 0x44ca0c
- (void)setSlX:(id)arg1; // IMP: 0x44ca18
- (id)slS; // IMP: 0x44ca44
- (void)setSlS:(id)arg1; // IMP: 0x44ca50
- (id)slA; // IMP: 0x44ca7c
- (void)setSlA:(id)arg1; // IMP: 0x44ca88
- (id)lblY; // IMP: 0x44cab4
- (void)setLblY:(id)arg1; // IMP: 0x44cac0
- (id)lblX; // IMP: 0x44caec
- (void)setLblX:(id)arg1; // IMP: 0x44caf8
- (id)lblS; // IMP: 0x44cb24
- (void)setLblS:(id)arg1; // IMP: 0x44cb30
- (id)lblA; // IMP: 0x44cb5c
- (void)setLblA:(id)arg1; // IMP: 0x44cb68
@end

// Binary Class Addr: 0x888978 | Module: DIIns/PlaybackAndOverlay | Size: 56 bytes
@interface DIInsLiveRightSpacingHUD : UIView <UIGestureRecognizerDelegate> {
@public
    UISlider *_slSpacing; // +0x8 (8B)
    UISlider *_slX; // +0x10 (8B)
    UISlider *_slY; // +0x18 (8B)
    UILabel *_lblSpacing; // +0x20 (8B)
    UILabel *_lblX; // +0x28 (8B)
    UILabel *_lblY; // +0x30 (8B)
}
@property (nonatomic, strong) UISlider *slSpacing;
@property (nonatomic, strong) UISlider *slX;
@property (nonatomic, strong) UISlider *slY;
@property (nonatomic, strong) UILabel *lblSpacing;
@property (nonatomic, strong) UILabel *lblX;
@property (nonatomic, strong) UILabel *lblY;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x44d104
- (id)makeRow:(id)arg1 y:(double)arg2 slider:(id *)arg3 min:(float)arg4 max:(float)arg5 val:(float)arg6; // IMP: 0x44d560
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x44d704
- (void)refreshLabels; // IMP: 0x44d71c
- (void)handleChanged; // IMP: 0x44d824
- (void)handleCommit; // IMP: 0x44d8c0
- (void)handleReset; // IMP: 0x44d8c4
- (void)handleDone; // IMP: 0x44d934
- (void)handlePan:(id)arg1; // IMP: 0x44d98c
- (id)slSpacing; // IMP: 0x44da8c
- (void)setSlSpacing:(id)arg1; // IMP: 0x44da98
- (id)slX; // IMP: 0x44dac4
- (void)setSlX:(id)arg1; // IMP: 0x44dad0
- (id)slY; // IMP: 0x44dafc
- (void)setSlY:(id)arg1; // IMP: 0x44db08
- (id)lblSpacing; // IMP: 0x44db34
- (void)setLblSpacing:(id)arg1; // IMP: 0x44db40
- (id)lblX; // IMP: 0x44db6c
- (void)setLblX:(id)arg1; // IMP: 0x44db78
- (id)lblY; // IMP: 0x44dba4
- (void)setLblY:(id)arg1; // IMP: 0x44dbb0
@end

// Binary Class Addr: 0x8889c8 | Module: DIIns/PlaybackAndOverlay | Size: 248 bytes
@interface DIInsLiveInfoHUD : UIView <UIGestureRecognizerDelegate> {
@public
    NSInteger _activeTabIndex; // +0x8 (8B)
    UIScrollView *_tabScroll; // +0x10 (8B)
    NSArray *_tabButtons; // +0x18 (8B)
    UIView *_rowsContainer; // +0x20 (8B)
    UISlider *_slNickS; // +0x28 (8B)
    UISlider *_slNickA; // +0x30 (8B)
    UISlider *_slDescS; // +0x38 (8B)
    UISlider *_slDescA; // +0x40 (8B)
    UISlider *_slOffY; // +0x48 (8B)
    UILabel *_lblNickS; // +0x50 (8B)
    UILabel *_lblNickA; // +0x58 (8B)
    UILabel *_lblDescS; // +0x60 (8B)
    UILabel *_lblDescA; // +0x68 (8B)
    UILabel *_lblOffY; // +0x70 (8B)
    UISlider *_slProgOff; // +0x78 (8B)
    UISlider *_slStoryOff; // +0x80 (8B)
    UISlider *_slRelOff; // +0x88 (8B)
    UISlider *_slTopAlpha; // +0x90 (8B)
    UILabel *_lblProgOff; // +0x98 (8B)
    UILabel *_lblStoryOff; // +0xa0 (8B)
    UILabel *_lblRelOff; // +0xa8 (8B)
    UILabel *_lblTopAlpha; // +0xb0 (8B)
    UISlider *_slElemX; // +0xb8 (8B)
    UISlider *_slElemY; // +0xc0 (8B)
    UISlider *_slElemS; // +0xc8 (8B)
    UISlider *_slElemA; // +0xd0 (8B)
    UILabel *_lblElemX; // +0xd8 (8B)
    UILabel *_lblElemY; // +0xe0 (8B)
    UILabel *_lblElemS; // +0xe8 (8B)
    UILabel *_lblElemA; // +0xf0 (8B)
}
@property (nonatomic) NSInteger activeTabIndex;
@property (nonatomic, strong) UIScrollView *tabScroll;
@property (nonatomic, strong) NSArray *tabButtons;
@property (nonatomic, strong) UIView *rowsContainer;
@property (nonatomic, strong) UISlider *slNickS;
@property (nonatomic, strong) UISlider *slNickA;
@property (nonatomic, strong) UISlider *slDescS;
@property (nonatomic, strong) UISlider *slDescA;
@property (nonatomic, strong) UISlider *slOffY;
@property (nonatomic, strong) UILabel *lblNickS;
@property (nonatomic, strong) UILabel *lblNickA;
@property (nonatomic, strong) UILabel *lblDescS;
@property (nonatomic, strong) UILabel *lblDescA;
@property (nonatomic, strong) UILabel *lblOffY;
@property (nonatomic, strong) UISlider *slProgOff;
@property (nonatomic, strong) UISlider *slStoryOff;
@property (nonatomic, strong) UISlider *slRelOff;
@property (nonatomic, strong) UISlider *slTopAlpha;
@property (nonatomic, strong) UILabel *lblProgOff;
@property (nonatomic, strong) UILabel *lblStoryOff;
@property (nonatomic, strong) UILabel *lblRelOff;
@property (nonatomic, strong) UILabel *lblTopAlpha;
@property (nonatomic, strong) UISlider *slElemX;
@property (nonatomic, strong) UISlider *slElemY;
@property (nonatomic, strong) UISlider *slElemS;
@property (nonatomic, strong) UISlider *slElemA;
@property (nonatomic, strong) UILabel *lblElemX;
@property (nonatomic, strong) UILabel *lblElemY;
@property (nonatomic, strong) UILabel *lblElemS;
@property (nonatomic, strong) UILabel *lblElemA;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x44dc90
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x44e34c
- (void)updateTabStyles; // IMP: 0x44e364
- (void)handleTabTapped:(id)arg1; // IMP: 0x44e480
- (id)makeRowIn:(id)arg1 name:(id)arg2 y:(double)arg3 slider:(id *)arg4 min:(float)arg5 max:(float)arg6 val:(float)arg7 action:(SEL)arg8; // IMP: 0x44e4e4
- (void)rebuildSlidersForActiveTab; // IMP: 0x44e69c
- (void)refreshGlobalLabels; // IMP: 0x44efa4
- (void)refreshBarsLabels; // IMP: 0x44f130
- (void)refreshElemLabels; // IMP: 0x44f278
- (void)handleGlobalSliderChanged; // IMP: 0x44f3c0
- (void)handleBarsSliderChanged; // IMP: 0x44f4cc
- (void)handleElemSliderChanged; // IMP: 0x44f5b8
- (void)handleRightStackSliderChanged; // IMP: 0x44f7e8
- (void)handleRightStackSliderCommit; // IMP: 0x44f8d4
- (void)handleReset; // IMP: 0x44f8d8
- (void)handleDone; // IMP: 0x44fc24
- (void)handlePan:(id)arg1; // IMP: 0x44fc7c
- (void)selectTabByID:(id)arg1; // IMP: 0x44fd7c
- (NSInteger)activeTabIndex; // IMP: 0x44ff00
- (void)setActiveTabIndex:(NSInteger)arg1; // IMP: 0x44ff0c
- (id)tabScroll; // IMP: 0x44ff18
- (void)setTabScroll:(id)arg1; // IMP: 0x44ff24
- (id)tabButtons; // IMP: 0x44ff50
- (void)setTabButtons:(id)arg1; // IMP: 0x44ff5c
- (id)rowsContainer; // IMP: 0x44ff88
- (void)setRowsContainer:(id)arg1; // IMP: 0x44ff94
- (id)slNickS; // IMP: 0x44ffc0
- (void)setSlNickS:(id)arg1; // IMP: 0x44ffcc
- (id)slNickA; // IMP: 0x44fff8
- (void)setSlNickA:(id)arg1; // IMP: 0x450004
- (id)slDescS; // IMP: 0x450030
- (void)setSlDescS:(id)arg1; // IMP: 0x45003c
- (id)slDescA; // IMP: 0x450068
- (void)setSlDescA:(id)arg1; // IMP: 0x450074
- (id)slOffY; // IMP: 0x4500a0
- (void)setSlOffY:(id)arg1; // IMP: 0x4500ac
- (id)lblNickS; // IMP: 0x4500d8
- (void)setLblNickS:(id)arg1; // IMP: 0x4500e4
- (id)lblNickA; // IMP: 0x450110
- (void)setLblNickA:(id)arg1; // IMP: 0x45011c
- (id)lblDescS; // IMP: 0x450148
- (void)setLblDescS:(id)arg1; // IMP: 0x450154
- (id)lblDescA; // IMP: 0x450180
- (void)setLblDescA:(id)arg1; // IMP: 0x45018c
- (id)lblOffY; // IMP: 0x4501b8
- (void)setLblOffY:(id)arg1; // IMP: 0x4501c4
- (id)slProgOff; // IMP: 0x4501f0
- (void)setSlProgOff:(id)arg1; // IMP: 0x4501fc
- (id)slStoryOff; // IMP: 0x450228
- (void)setSlStoryOff:(id)arg1; // IMP: 0x450234
- (id)slRelOff; // IMP: 0x450260
- (void)setSlRelOff:(id)arg1; // IMP: 0x45026c
- (id)slTopAlpha; // IMP: 0x450298
- (void)setSlTopAlpha:(id)arg1; // IMP: 0x4502a4
- (id)lblProgOff; // IMP: 0x4502d0
- (void)setLblProgOff:(id)arg1; // IMP: 0x4502dc
- (id)lblStoryOff; // IMP: 0x450308
- (void)setLblStoryOff:(id)arg1; // IMP: 0x450314
- (id)lblRelOff; // IMP: 0x450340
- (void)setLblRelOff:(id)arg1; // IMP: 0x45034c
- (id)lblTopAlpha; // IMP: 0x450378
- (void)setLblTopAlpha:(id)arg1; // IMP: 0x450384
- (id)slElemX; // IMP: 0x4503b0
- (void)setSlElemX:(id)arg1; // IMP: 0x4503bc
- (id)slElemY; // IMP: 0x4503e8
- (void)setSlElemY:(id)arg1; // IMP: 0x4503f4
- (id)slElemS; // IMP: 0x450420
- (void)setSlElemS:(id)arg1; // IMP: 0x45042c
- (id)slElemA; // IMP: 0x450458
- (void)setSlElemA:(id)arg1; // IMP: 0x450464
- (id)lblElemX; // IMP: 0x450490
- (void)setLblElemX:(id)arg1; // IMP: 0x45049c
- (id)lblElemY; // IMP: 0x4504c8
- (void)setLblElemY:(id)arg1; // IMP: 0x4504d4
- (id)lblElemS; // IMP: 0x450500
- (void)setLblElemS:(id)arg1; // IMP: 0x45050c
- (id)lblElemA; // IMP: 0x450538
- (void)setLblElemA:(id)arg1; // IMP: 0x450544
@end

// Binary Class Addr: 0x888a18 | Module: DIIns/PlaybackAndOverlay | Size: 8 bytes
@interface DIInsTouchForwardingGlassView : UIVisualEffectView {
@public
}
- (void)touchesBegan:(id)arg1 withEvent:(id)arg2; // IMP: 0x450a44
- (void)touchesMoved:(id)arg1 withEvent:(id)arg2; // IMP: 0x450aa0
- (void)touchesEnded:(id)arg1 withEvent:(id)arg2; // IMP: 0x450afc
- (void)touchesCancelled:(id)arg1 withEvent:(id)arg2; // IMP: 0x450b58
@end

// Binary Class Addr: 0x888a68 | Module: DIIns/PlaybackAndOverlay | Size: 64 bytes
@interface DIInsFauxLiquidGlassView : UIView {
@public
    BOOL _darkMode; // +0x8 (1B)
    BOOL _clearMode; // +0x9 (1B)
    BOOL _highlightMode; // +0xa (1B)
    CAGradientLayer *_bodyWashLayer; // +0x10 (8B)
    CAGradientLayer *_specularLayer; // +0x18 (8B)
    CAGradientLayer *_rimGradLayer; // +0x20 (8B)
    CAShapeLayer *_rimMaskLayer; // +0x28 (8B)
    CALayer *_pressFlashLayer; // +0x30 (8B)
    double _glassRadius; // +0x38 (8B)
}
@property (nonatomic, strong) CAGradientLayer *bodyWashLayer;
@property (nonatomic, strong) CAGradientLayer *specularLayer;
@property (nonatomic, strong) CAGradientLayer *rimGradLayer;
@property (nonatomic, strong) CAShapeLayer *rimMaskLayer;
@property (nonatomic, strong) CALayer *pressFlashLayer;
@property (nonatomic) BOOL darkMode;
@property (nonatomic) BOOL clearMode;
@property (nonatomic) BOOL highlightMode;
@property (nonatomic) double glassRadius;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x450bb4
- (void)configureDark:(BOOL)arg1 clearStyle:(BOOL)arg2 cornerRadius:(double)arg3 highlight:(BOOL)arg4; // IMP: 0x450e10
- (void)syncLayerFrames; // IMP: 0x4516d0
- (void)setPressed:(BOOL)arg1; // IMP: 0x45181c
- (void)layoutSubviews; // IMP: 0x4518c8
- (id)bodyWashLayer; // IMP: 0x451904
- (void)setBodyWashLayer:(id)arg1; // IMP: 0x451910
- (id)specularLayer; // IMP: 0x45193c
- (void)setSpecularLayer:(id)arg1; // IMP: 0x451948
- (id)rimGradLayer; // IMP: 0x451974
- (void)setRimGradLayer:(id)arg1; // IMP: 0x451980
- (id)rimMaskLayer; // IMP: 0x4519ac
- (void)setRimMaskLayer:(id)arg1; // IMP: 0x4519b8
- (id)pressFlashLayer; // IMP: 0x4519e4
- (void)setPressFlashLayer:(id)arg1; // IMP: 0x4519f0
- (BOOL)darkMode; // IMP: 0x451a1c
- (void)setDarkMode:(BOOL)arg1; // IMP: 0x451a28
- (BOOL)clearMode; // IMP: 0x451a34
- (void)setClearMode:(BOOL)arg1; // IMP: 0x451a40
- (BOOL)highlightMode; // IMP: 0x451a4c
- (void)setHighlightMode:(BOOL)arg1; // IMP: 0x451a58
- (double)glassRadius; // IMP: 0x451a64
- (void)setGlassRadius:(double)arg1; // IMP: 0x451a70
@end

// Binary Class Addr: 0x888b30 | Module: DIIns/NavigationAndBars | Size: 40 bytes
@interface DIInsTabSlot : NSObject {
@public
    NSInteger _kind; // +0x8 (8B)
    NSString *_iconTabID; // +0x10 (8B)
    NSString *_a11yLabel; // +0x18 (8B)
    UIView *_douyinButton; // +0x20 (8B)
}
@property (nonatomic) NSInteger kind;
@property (nonatomic, copy) NSString *iconTabID;
@property (nonatomic, copy) NSString *a11yLabel;
@property (nonatomic, weak) UIView *douyinButton;
- (NSInteger)kind; // IMP: 0x45f73c
- (void)setKind:(NSInteger)arg1; // IMP: 0x45f740
- (id)iconTabID; // IMP: 0x45f744
- (void)setIconTabID:(id)arg1; // IMP: 0x45f748
- (id)a11yLabel; // IMP: 0x45f74c
- (void)setA11yLabel:(id)arg1; // IMP: 0x45f750
- (id)douyinButton; // IMP: 0x45f754
- (void)setDouyinButton:(id)arg1; // IMP: 0x45f768
@end

// Binary Class Addr: 0x888b58 | Module: DIIns/PlaybackAndOverlay | Size: 24 bytes
@interface DIInsLiquidGlassIndicatorView : UIView {
@public
    BOOL _darkAppearance; // +0x8 (1B)
    BOOL _dragging; // +0x9 (1B)
    UIVisualEffectView *_pillView; // +0x10 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *pillView;
@property (nonatomic) BOOL darkAppearance;
@property (nonatomic) BOOL dragging;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x45f78c
- (void)applyAppearanceDark:(BOOL)arg1; // IMP: 0x45f89c
- (void)setDragging:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x45fab0
- (void)layoutSubviews; // IMP: 0x45fc50
- (id)pillView; // IMP: 0x45fd4c
- (void)setPillView:(id)arg1; // IMP: 0x45fd58
- (BOOL)darkAppearance; // IMP: 0x45fd84
- (void)setDarkAppearance:(BOOL)arg1; // IMP: 0x45fd90
- (BOOL)dragging; // IMP: 0x45fd9c
- (void)setDragging:(BOOL)arg1; // IMP: 0x45fda8
@end

// Binary Class Addr: 0x888ba8 | Module: DIIns/NavigationAndBars | Size: 24 bytes
@interface DIInsIGTabButton : UIButton {
@public
    UILabel *_badgeLabel; // +0x8 (8B)
    UIView *_redDotView; // +0x10 (8B)
}
@property (nonatomic, strong) UILabel *badgeLabel;
@property (nonatomic, strong) UIView *redDotView;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x45febc
- (void)updateBadge:(id)arg1; // IMP: 0x460024
- (void)layoutSubviews; // IMP: 0x4600dc
- (id)badgeLabel; // IMP: 0x4602a8
- (void)setBadgeLabel:(id)arg1; // IMP: 0x4602b4
- (id)redDotView; // IMP: 0x4602e0
- (void)setRedDotView:(id)arg1; // IMP: 0x4602ec
@end

// Binary Class Addr: 0x888bf8 | Module: DIIns/NavigationAndBars | Size: 208 bytes
@interface DIInsLiquidGlassTabBarView : UIView <UIGestureRecognizerDelegate> {
@public
    BOOL _appliedUsesFauxStyle; // +0x8 (1B)
    BOOL _appliedFauxHighlight; // +0x9 (1B)
    BOOL _appliedNativeClear; // +0xa (1B)
    BOOL _idleCollapsed; // +0xb (1B)
    BOOL _isMirrorBar; // +0xc (1B)
    BOOL _isDragging; // +0xd (1B)
    BOOL _darkAppearance; // +0xe (1B)
    BOOL _immersiveAppearance; // +0xf (1B)
    BOOL _compact; // +0x10 (1B)
    UIView *_buttonContainerView; // +0x18 (8B)
    UIView *_shadowView; // +0x20 (8B)
    UIVisualEffectView *_glassView; // +0x28 (8B)
    TKKSOrbitalRimGlowView *_marqueeRim; // +0x30 (8B)
    DIInsLiquidGlassIndicatorView *_indicatorView; // +0x38 (8B)
    NSMutableArray *_tabButtons; // +0x40 (8B)
    UIPanGestureRecognizer *_panGesture; // +0x48 (8B)
    UILongPressGestureRecognizer *_holdGesture; // +0x50 (8B)
    UISelectionFeedbackGenerator *_haptic; // +0x58 (8B)
    UIButton *_collapsedPillBtn; // +0x60 (8B)
    UIImageView *_collapsedAvatarView; // +0x68 (8B)
    UIImage *_cachedMyAvatarImage; // +0x70 (8B)
    NSString *_fetchedMyAvatarURL; // +0x78 (8B)
    NSTimer *_idleShrinkTimer; // +0x80 (8B)
    double _appliedLowSysBlurFraction; // +0x88 (8B)
    NSInteger _appliedShrinkSec; // +0x90 (8B)
    NSInteger _appliedShrinkPos; // +0x98 (8B)
    NSInteger _appliedShrinkMode; // +0xa0 (8B)
    double _appliedShrinkSize; // +0xa8 (8B)
    NSInteger _selectedIndex; // +0xb0 (8B)
    NSInteger _hoverIndex; // +0xb8 (8B)
    double _rubberBandOffset; // +0xc0 (8B)
    id /* block */ _onSelectSlotIndex; // +0xc8 (8B)
}
@property (nonatomic, strong) UIView *buttonContainerView;
@property (nonatomic, strong) UIView *shadowView;
@property (nonatomic, strong) UIVisualEffectView *glassView;
@property (nonatomic, strong) TKKSOrbitalRimGlowView *marqueeRim;
@property (nonatomic, strong) DIInsLiquidGlassIndicatorView *indicatorView;
@property (nonatomic, strong) NSMutableArray *tabButtons;
@property (nonatomic, strong) UIPanGestureRecognizer *panGesture;
@property (nonatomic, strong) UILongPressGestureRecognizer *holdGesture;
@property (nonatomic, strong) UISelectionFeedbackGenerator *haptic;
@property (nonatomic, strong) UIButton *collapsedPillBtn;
@property (nonatomic, strong) UIImageView *collapsedAvatarView;
@property (nonatomic, strong) UIImage *cachedMyAvatarImage;
@property (nonatomic, copy) NSString *fetchedMyAvatarURL;
@property (nonatomic, strong) NSTimer *idleShrinkTimer;
@property (nonatomic) double appliedLowSysBlurFraction;
@property (nonatomic) BOOL appliedUsesFauxStyle;
@property (nonatomic) BOOL appliedFauxHighlight;
@property (nonatomic) BOOL appliedNativeClear;
@property (nonatomic) NSInteger appliedShrinkSec;
@property (nonatomic) NSInteger appliedShrinkPos;
@property (nonatomic) NSInteger appliedShrinkMode;
@property (nonatomic) double appliedShrinkSize;
@property (nonatomic) BOOL idleCollapsed;
@property (nonatomic) BOOL isMirrorBar;
@property (nonatomic) NSInteger selectedIndex;
@property (nonatomic) NSInteger hoverIndex;
@property (nonatomic) BOOL isDragging;
@property (nonatomic) BOOL darkAppearance;
@property (nonatomic) BOOL immersiveAppearance;
@property (nonatomic) BOOL compact;
@property (nonatomic) double rubberBandOffset;
@property (nonatomic, copy) id /* block */ onSelectSlotIndex;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x460344
- (void)handleJokerProfileDidChange:(id)arg1; // IMP: 0x4607f4
- (void)dealloc; // IMP: 0x460820
- (void)didMoveToWindow; // IMP: 0x4608a8
- (void)applyLowSysBlurIntensityDark:(BOOL)arg1; // IMP: 0x460930
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x4609cc
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x460a74
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x460b14
- (void)rebuildButtonsForSlots:(id)arg1; // IMP: 0x460bcc
- (void)applyStyleDark:(BOOL)arg1 immersive:(BOOL)arg2; // IMP: 0x460d78
- (void)syncMarqueeRim; // IMP: 0x460ee8
- (void)fetchMyAvatarIfNeeded; // IMP: 0x461224
- (void)refreshCollapsedPillContent; // IMP: 0x4616a0
- (void)updateCollapsedPillBadge; // IMP: 0x461958
- (void)resetIdleShrinkTimer; // IMP: 0x461c68
- (void)syncIdleShrinkPreferences; // IMP: 0x461d34
- (void)handleCollapsedPillTap:(id)arg1; // IMP: 0x461edc
- (void)setIdleCollapsed:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x461f4c
- (void)updateButtonIconsForIndex:(NSInteger)arg1; // IMP: 0x462140
- (void)refreshBadges:(id)arg1; // IMP: 0x462474
- (double)slotCenterXForIndex:(NSInteger)arg1; // IMP: 0x4625a4
- (NSInteger)slotIndexAtX:(double)arg1; // IMP: 0x462650
- (CGSize)indicatorRestingSize; // IMP: 0x4626e0
- (double)clampedIndicatorCenterX:(double)arg1 outRubberBand:(double *)arg2; // IMP: 0x462774
- (void)applyContainerTransformAnimated:(BOOL)arg1; // IMP: 0x46286c
- (void)setCompact:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x4629bc
- (void)setSelectedIndex:(NSInteger)arg1 animated:(BOOL)arg2; // IMP: 0x4629e0
- (void)handleButtonTap:(id)arg1; // IMP: 0x462bdc
- (void)beginInteractiveDragAtX:(double)arg1; // IMP: 0x462cd4
- (void)updateInteractiveDragAtX:(double)arg1 velocityX:(double)arg2; // IMP: 0x462dfc
- (void)endInteractiveDragAndCommit:(BOOL)arg1; // IMP: 0x462f64
- (void)handleBarPan:(id)arg1; // IMP: 0x463038
- (void)handleBarHold:(id)arg1; // IMP: 0x4630d0
- (void)layoutTabBarGeometry; // IMP: 0x463178
- (void)layoutSubviews; // IMP: 0x463644
- (id)buttonContainerView; // IMP: 0x463678
- (void)setButtonContainerView:(id)arg1; // IMP: 0x463684
- (id)shadowView; // IMP: 0x4636b0
- (void)setShadowView:(id)arg1; // IMP: 0x4636bc
- (id)glassView; // IMP: 0x4636e8
- (void)setGlassView:(id)arg1; // IMP: 0x4636f4
- (id)marqueeRim; // IMP: 0x463720
- (void)setMarqueeRim:(id)arg1; // IMP: 0x46372c
- (id)indicatorView; // IMP: 0x463758
- (void)setIndicatorView:(id)arg1; // IMP: 0x463764
- (id)tabButtons; // IMP: 0x463790
- (void)setTabButtons:(id)arg1; // IMP: 0x46379c
- (id)panGesture; // IMP: 0x4637c8
- (void)setPanGesture:(id)arg1; // IMP: 0x4637d4
- (id)holdGesture; // IMP: 0x463800
- (void)setHoldGesture:(id)arg1; // IMP: 0x46380c
- (id)haptic; // IMP: 0x463838
- (void)setHaptic:(id)arg1; // IMP: 0x463844
- (id)collapsedPillBtn; // IMP: 0x463870
- (void)setCollapsedPillBtn:(id)arg1; // IMP: 0x46387c
- (id)collapsedAvatarView; // IMP: 0x4638a8
- (void)setCollapsedAvatarView:(id)arg1; // IMP: 0x4638b4
- (id)cachedMyAvatarImage; // IMP: 0x4638e0
- (void)setCachedMyAvatarImage:(id)arg1; // IMP: 0x4638ec
- (id)fetchedMyAvatarURL; // IMP: 0x463918
- (void)setFetchedMyAvatarURL:(id)arg1; // IMP: 0x463924
- (id)idleShrinkTimer; // IMP: 0x463930
- (void)setIdleShrinkTimer:(id)arg1; // IMP: 0x46393c
- (double)appliedLowSysBlurFraction; // IMP: 0x463968
- (void)setAppliedLowSysBlurFraction:(double)arg1; // IMP: 0x463974
- (BOOL)appliedUsesFauxStyle; // IMP: 0x463980
- (void)setAppliedUsesFauxStyle:(BOOL)arg1; // IMP: 0x46398c
- (BOOL)appliedFauxHighlight; // IMP: 0x463998
- (void)setAppliedFauxHighlight:(BOOL)arg1; // IMP: 0x4639a4
- (BOOL)appliedNativeClear; // IMP: 0x4639b0
- (void)setAppliedNativeClear:(BOOL)arg1; // IMP: 0x4639bc
- (NSInteger)appliedShrinkSec; // IMP: 0x4639c8
- (void)setAppliedShrinkSec:(NSInteger)arg1; // IMP: 0x4639d4
- (NSInteger)appliedShrinkPos; // IMP: 0x4639e0
- (void)setAppliedShrinkPos:(NSInteger)arg1; // IMP: 0x4639ec
- (NSInteger)appliedShrinkMode; // IMP: 0x4639f8
- (void)setAppliedShrinkMode:(NSInteger)arg1; // IMP: 0x463a04
- (double)appliedShrinkSize; // IMP: 0x463a10
- (void)setAppliedShrinkSize:(double)arg1; // IMP: 0x463a1c
- (BOOL)idleCollapsed; // IMP: 0x463a28
- (void)setIdleCollapsed:(BOOL)arg1; // IMP: 0x463a34
- (BOOL)isMirrorBar; // IMP: 0x463a40
- (void)setIsMirrorBar:(BOOL)arg1; // IMP: 0x463a4c
- (NSInteger)selectedIndex; // IMP: 0x463a58
- (void)setSelectedIndex:(NSInteger)arg1; // IMP: 0x463a64
- (NSInteger)hoverIndex; // IMP: 0x463a70
- (void)setHoverIndex:(NSInteger)arg1; // IMP: 0x463a7c
- (BOOL)isDragging; // IMP: 0x463a88
- (void)setIsDragging:(BOOL)arg1; // IMP: 0x463a94
- (BOOL)darkAppearance; // IMP: 0x463aa0
- (void)setDarkAppearance:(BOOL)arg1; // IMP: 0x463aac
- (BOOL)immersiveAppearance; // IMP: 0x463ab8
- (void)setImmersiveAppearance:(BOOL)arg1; // IMP: 0x463ac4
- (BOOL)compact; // IMP: 0x463ad0
- (void)setCompact:(BOOL)arg1; // IMP: 0x463adc
- (double)rubberBandOffset; // IMP: 0x463ae8
- (void)setRubberBandOffset:(double)arg1; // IMP: 0x463af4
- (id /* block */)onSelectSlotIndex; // IMP: 0x463b00
- (void)setOnSelectSlotIndex:(id /* block */)arg1; // IMP: 0x463b0c
@end

// Binary Class Addr: 0x8893f0 | Module: DIIns/PlaybackAndOverlay | Size: 88 bytes
@interface DIInsRulerSlider : UIControl {
@public
    UIView *_trackBg; // +0x8 (8B)
    UIView *_trackFill; // +0x10 (8B)
    UIView *_knob; // +0x18 (8B)
    UIView *_ticksContainer; // +0x20 (8B)
    NSArray *_tickViews; // +0x28 (8B)
    UISelectionFeedbackGenerator *_tickHaptic; // +0x30 (8B)
    NSInteger _minVal; // +0x38 (8B)
    NSInteger _maxVal; // +0x40 (8B)
    NSInteger _value; // +0x48 (8B)
    id /* block */ _onValueChanged; // +0x50 (8B)
}
@property (nonatomic) NSInteger minVal;
@property (nonatomic) NSInteger maxVal;
@property (nonatomic) NSInteger value;
@property (nonatomic, copy) id /* block */ onValueChanged;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x4b17e0
- (double)ratioForValue:(NSInteger)arg1; // IMP: 0x4b19ec
- (void)layoutSubviews; // IMP: 0x4b1a50
- (void)updateFromTouchPoint:(CGPoint)arg1; // IMP: 0x4b1cfc
- (BOOL)beginTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x4b1de8
- (BOOL)continueTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x4b1e74
- (void)endTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x4b1e98
- (void)cancelTrackingWithEvent:(id)arg1; // IMP: 0x4b1ed0
- (NSInteger)minVal; // IMP: 0x4b1f08
- (void)setMinVal:(NSInteger)arg1; // IMP: 0x4b1f14
- (NSInteger)maxVal; // IMP: 0x4b1f20
- (void)setMaxVal:(NSInteger)arg1; // IMP: 0x4b1f2c
- (NSInteger)value; // IMP: 0x4b1f38
- (void)setValue:(NSInteger)arg1; // IMP: 0x4b1f44
- (id /* block */)onValueChanged; // IMP: 0x4b1f50
- (void)setOnValueChanged:(id /* block */)arg1; // IMP: 0x4b1f5c
@end

// Binary Class Addr: 0x889648 | Module: DIIns/PlaybackAndOverlay | Size: 80 bytes
@interface DIInsTextInputModalVC : UIViewController <UITextFieldDelegate> {
@public
    NSString *_dialogTitle; // +0x8 (8B)
    NSString *_dialogMessage; // +0x10 (8B)
    NSString *_initialText; // +0x18 (8B)
    NSString *_placeholderText; // +0x20 (8B)
    NSString *_resetTitle; // +0x28 (8B)
    id /* block */ _onSave; // +0x30 (8B)
    id /* block */ _onReset; // +0x38 (8B)
    UIView *_card; // +0x40 (8B)
    UITextField *_field; // +0x48 (8B)
}
@property (nonatomic, copy) NSString *dialogTitle;
@property (nonatomic, copy) NSString *dialogMessage;
@property (nonatomic, copy) NSString *initialText;
@property (nonatomic, copy) NSString *placeholderText;
@property (nonatomic, copy) NSString *resetTitle;
@property (nonatomic, copy) id /* block */ onSave;
@property (nonatomic, copy) id /* block */ onReset;
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) UITextField *field;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x4c0b60
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x4c1438
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x4c1484
- (void)handleSave; // IMP: 0x4c149c
- (void)handleReset; // IMP: 0x4c1580
- (void)handleCancel; // IMP: 0x4c15ec
- (id)dialogTitle; // IMP: 0x4c161c
- (void)setDialogTitle:(id)arg1; // IMP: 0x4c1628
- (id)dialogMessage; // IMP: 0x4c1634
- (void)setDialogMessage:(id)arg1; // IMP: 0x4c1640
- (id)initialText; // IMP: 0x4c164c
- (void)setInitialText:(id)arg1; // IMP: 0x4c1658
- (id)placeholderText; // IMP: 0x4c1664
- (void)setPlaceholderText:(id)arg1; // IMP: 0x4c1670
- (id)resetTitle; // IMP: 0x4c167c
- (void)setResetTitle:(id)arg1; // IMP: 0x4c1688
- (id /* block */)onSave; // IMP: 0x4c1694
- (void)setOnSave:(id /* block */)arg1; // IMP: 0x4c16a0
- (id /* block */)onReset; // IMP: 0x4c16ac
- (void)setOnReset:(id /* block */)arg1; // IMP: 0x4c16b8
- (id)card; // IMP: 0x4c16c4
- (void)setCard:(id)arg1; // IMP: 0x4c16d0
- (id)field; // IMP: 0x4c16fc
- (void)setField:(id)arg1; // IMP: 0x4c1708
@end
