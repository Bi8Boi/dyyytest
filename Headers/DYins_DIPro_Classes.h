//
//  DYins_DIPro_Classes.h
//  Subsystem [DIPro] — 12 Classes Recovered from DYins.dylib
//
#pragma once
#import "DYinsProtocols.h"

// Binary Class Addr: 0x8836f8 | Module: DIPro/ProTools | Size: 24 bytes
@interface DIProAudioBannerTarget : NSObject {
@public
    NSString *_urlStr; // +0x8 (8B)
    NSString *_author; // +0x10 (8B)
}
@property (nonatomic, copy) NSString *urlStr;
@property (nonatomic, copy) NSString *author;
- (void)onSaveTap; // IMP: 0x1ddf98
- (void)onCloseTap; // IMP: 0x1de13c
- (id)urlStr; // IMP: 0x1de140
- (void)setUrlStr:(id)arg1; // IMP: 0x1de144
- (id)author; // IMP: 0x1de148
- (void)setAuthor:(id)arg1; // IMP: 0x1de14c
@end

// Binary Class Addr: 0x883720 | Module: DIPro/ProTools | Size: 112 bytes
@interface DIProVoiceHubVC : UIViewController <UITableViewDataSource, UITableViewDelegate, UIDocumentPickerDelegate, AVAudioPlayerDelegate> {
@public
    BOOL _packListOnlySheet; // +0x8 (1B)
    NSInteger _initialTab; // +0x10 (8B)
    NSString *_currentFolder; // +0x18 (8B)
    NSString *_customSheetTitle; // +0x20 (8B)
    id /* block */ _onPickAudioPath; // +0x28 (8B)
    UIView *_topBarView; // +0x30 (8B)
    UISegmentedControl *_tabSeg; // +0x38 (8B)
    UITableView *_tableView; // +0x40 (8B)
    NSArray *_folderEntries; // +0x48 (8B)
    NSArray *_fileItems; // +0x50 (8B)
    NSArray *_savedFiles; // +0x58 (8B)
    NSString *_playingPath; // +0x60 (8B)
    UIButton *_rightActionBtn; // +0x68 (8B)
}
@property (nonatomic) NSInteger initialTab;
@property (nonatomic) BOOL packListOnlySheet;
@property (nonatomic, copy) NSString *currentFolder;
@property (nonatomic, copy) NSString *customSheetTitle;
@property (nonatomic, copy) id /* block */ onPickAudioPath;
@property (nonatomic, strong) UIView *topBarView;
@property (nonatomic, strong) UISegmentedControl *tabSeg;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSArray *folderEntries;
@property (nonatomic, strong) NSArray *fileItems;
@property (nonatomic, strong) NSArray *savedFiles;
@property (nonatomic, copy) NSString *playingPath;
@property (nonatomic, strong) UIButton *rightActionBtn;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (BOOL)isFolderSubpage; // IMP: 0x1de430
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x1de45c
- (void)viewDidLoad; // IMP: 0x1de510
- (void)viewDidLayoutSubviews; // IMP: 0x1df034
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x1df1bc
- (void)onClose; // IMP: 0x1df1ec
- (void)onTabChange; // IMP: 0x1df2d0
- (id)allRootFolderNames; // IMP: 0x1df328
- (id)firstAvailablePackFullPath; // IMP: 0x1df468
- (void)reloadAllData; // IMP: 0x1df73c
- (void)stopPlayback; // IMP: 0x1dfda8
- (void)playOrTogglePath:(id)arg1; // IMP: 0x1dfde0
- (void)audioPlayerDidFinishPlaying:(id)arg1 successfully:(BOOL)arg2; // IMP: 0x1dff28
- (void)onFolderImportTap; // IMP: 0x1dff5c
- (void)onRightAdd; // IMP: 0x1dff60
- (void)promptCreateFolder; // IMP: 0x1e00d0
- (void)promptRenameFolder:(id)arg1; // IMP: 0x1e01c4
- (void)confirmDeleteFolder:(id)arg1; // IMP: 0x1e02f0
- (void)openAudioOrZipPicker; // IMP: 0x1e03c8
- (void)documentPicker:(id)arg1 didPickDocumentsAtURLs:(id)arg2; // IMP: 0x1e0454
- (void)promptMoveItemAtFullPath:(id)arg1 rel:(id)arg2; // IMP: 0x1e04fc
- (void)previewVoiceChangerEffect; // IMP: 0x1e07b8
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x1e08c0
- (BOOL)isFolderSection:(NSInteger)arg1; // IMP: 0x1e09ac
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x1e0a34
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x1e0b58
- (void)onSwitchPackEnabled:(id)arg1; // IMP: 0x1e0c24
- (void)onSwitchOneShot:(id)arg1; // IMP: 0x1e0d40
- (void)onSwitchChangerEnabled:(id)arg1; // IMP: 0x1e0d98
- (void)onRowPlayTap:(id)arg1; // IMP: 0x1e0e40
- (id)buildAudioCellForItem:(id)arg1; // IMP: 0x1e0e7c
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x1e1208
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x1e19d8
- (id)tableView:(id)arg1 trailingSwipeActionsConfigurationForRowAtIndexPath:(id)arg2; // IMP: 0x1e1ec8
- (NSInteger)initialTab; // IMP: 0x1e2750
- (void)setInitialTab:(NSInteger)arg1; // IMP: 0x1e275c
- (BOOL)packListOnlySheet; // IMP: 0x1e2768
- (void)setPackListOnlySheet:(BOOL)arg1; // IMP: 0x1e2774
- (id)currentFolder; // IMP: 0x1e2780
- (void)setCurrentFolder:(id)arg1; // IMP: 0x1e278c
- (id)customSheetTitle; // IMP: 0x1e2798
- (void)setCustomSheetTitle:(id)arg1; // IMP: 0x1e27a4
- (id /* block */)onPickAudioPath; // IMP: 0x1e27b0
- (void)setOnPickAudioPath:(id /* block */)arg1; // IMP: 0x1e27bc
- (id)topBarView; // IMP: 0x1e27c8
- (void)setTopBarView:(id)arg1; // IMP: 0x1e27d4
- (id)tabSeg; // IMP: 0x1e2800
- (void)setTabSeg:(id)arg1; // IMP: 0x1e280c
- (id)tableView; // IMP: 0x1e2838
- (void)setTableView:(id)arg1; // IMP: 0x1e2844
- (id)folderEntries; // IMP: 0x1e2870
- (void)setFolderEntries:(id)arg1; // IMP: 0x1e287c
- (id)fileItems; // IMP: 0x1e28a8
- (void)setFileItems:(id)arg1; // IMP: 0x1e28b4
- (id)savedFiles; // IMP: 0x1e28e0
- (void)setSavedFiles:(id)arg1; // IMP: 0x1e28ec
- (id)playingPath; // IMP: 0x1e2918
- (void)setPlayingPath:(id)arg1; // IMP: 0x1e2924
- (id)rightActionBtn; // IMP: 0x1e2930
- (void)setRightActionBtn:(id)arg1; // IMP: 0x1e293c
@end

// Binary Class Addr: 0x883798 | Module: DIPro/ProTools | Size: 8 bytes
@interface DIProCommentWaveBtn : UIButton {
@public
}
- (void)onWaveTap; // IMP: 0x1e584c
@end

// Binary Class Addr: 0x8837c0 | Module: DIPro/ProTools | Size: 32 bytes
@interface DIProFontManagerVC : UIViewController <UITableViewDataSource, UITableViewDelegate, UIDocumentPickerDelegate> {
@public
    UIView *_topBarView; // +0x8 (8B)
    UITableView *_tableView; // +0x10 (8B)
    NSArray *_fonts; // +0x18 (8B)
}
@property (nonatomic, strong) UIView *topBarView;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, copy) NSArray *fonts;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x1e7a14
- (void)viewDidLoad; // IMP: 0x1e7a60
- (void)viewDidLayoutSubviews; // IMP: 0x1e7d7c
- (void)reloadFonts; // IMP: 0x1e7e58
- (void)onImportFont; // IMP: 0x1e7ec4
- (void)documentPicker:(id)arg1 didPickDocumentsAtURLs:(id)arg2; // IMP: 0x1e7fb4
- (void)onScaleStep:(id)arg1; // IMP: 0x1e8090
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x1e8128
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x1e812c
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x1e8190
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x1e8194
- (double)tableView:(id)arg1 heightForRowAtIndexPath:(id)arg2; // IMP: 0x1e81c8
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x1e821c
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x1e8cf4
- (BOOL)tableView:(id)arg1 canEditRowAtIndexPath:(id)arg2; // IMP: 0x1e8e44
- (void)tableView:(id)arg1 commitEditingStyle:(NSInteger)arg2 forRowAtIndexPath:(id)arg3; // IMP: 0x1e8e90
- (id)topBarView; // IMP: 0x1e8f6c
- (void)setTopBarView:(id)arg1; // IMP: 0x1e8f78
- (id)tableView; // IMP: 0x1e8fa4
- (void)setTableView:(id)arg1; // IMP: 0x1e8fb0
- (id)fonts; // IMP: 0x1e8fdc
- (void)setFonts:(id)arg1; // IMP: 0x1e8fe8
@end

// Binary Class Addr: 0x883838 | Module: DIPro/ProTools | Size: 272 bytes
@interface DIProLiveRecorder : NSObject <NSURLSessionDataDelegate> {
@public
    NSMutableData *_flvBuf; // +0x8 (8B)
    BOOL _flvValidated; // +0x10 (1B)
    BOOL _flvRejected; // +0x11 (1B)
    BOOL _flvSawPrev0; // +0x12 (1B)
    AVAssetWriter *_writer; // +0x18 (8B)
    AVAssetWriterInput *_videoIn; // +0x20 (8B)
    AVAssetWriterInput *_audioIn; // +0x28 (8B)
    BOOL _writerReady; // +0x30 (1B)
    BOOL _sessionStarted; // +0x31 (1B)
    struct opaqueCMFormatDescription *_videoFmt; // +0x38 (8B)
    struct opaqueCMFormatDescription *_audioFmt; // +0x40 (8B)
    double _audioSampleRate; // +0x48 (8B)
    /* anonymous struct */ void *_lastVideoDTS; // +0x50 (24B)
    /* anonymous struct */ void *_lastAudioPTS; // +0x68 (24B)
    NSInteger _baseTS; // +0x80 (8B)
    BOOL _hasBaseTS; // +0x88 (1B)
    NSUInteger _videoFramesBeforeWriter; // +0x90 (8B)
    BOOL _stopping; // +0x98 (1B)
    NSOperationQueue *_sessionQueue; // +0xa0 (8B)
    BOOL _recording; // +0xa8 (1B)
    UIViewController *_currentLiveVC; // +0xb0 (8B)
    NSString *_roomID; // +0xb8 (8B)
    NSString *_mp4Path; // +0xc0 (8B)
    NSString *_flvPath; // +0xc8 (8B)
    NSFileHandle *_rawHandle; // +0xd0 (8B)
    NSURLSession *_session; // +0xd8 (8B)
    NSURLSessionDataTask *_task; // +0xe0 (8B)
    NSUInteger _bytes; // +0xe8 (8B)
    double _startAt; // +0xf0 (8B)
    UIView *_statusPill; // +0xf8 (8B)
    UILabel *_statusLabel; // +0x100 (8B)
    NSTimer *_uiTimer; // +0x108 (8B)
}
@property (nonatomic) BOOL recording;
@property (nonatomic, weak) UIViewController *currentLiveVC;
@property (nonatomic, copy) NSString *roomID;
@property (nonatomic, copy) NSString *mp4Path;
@property (nonatomic, copy) NSString *flvPath;
@property (nonatomic, strong) NSFileHandle *rawHandle;
@property (nonatomic, strong) NSURLSession *session;
@property (nonatomic, strong) NSURLSessionDataTask *task;
@property (nonatomic) NSUInteger bytes;
@property (nonatomic) double startAt;
@property (nonatomic, strong) UIView *statusPill;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) NSTimer *uiTimer;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (id)shared; // IMP: 0x1ead98
- (void)resetMuxerState; // IMP: 0x1eae20
- (void)bindLiveVC:(id)arg1; // IMP: 0x1eaec4
- (void)unbindLiveVC:(id)arg1; // IMP: 0x1eb06c
- (void)showStatusPill; // IMP: 0x1eb0d0
- (void)hideStatusPill; // IMP: 0x1eb0fc
- (void)toggleFromVC:(id)arg1; // IMP: 0x1eb128
- (void)handleResolvedStreams:(id)arg1; // IMP: 0x1eb630
- (void)startWithURL:(id)arg1 label:(id)arg2; // IMP: 0x1ebab8
- (void)stopRecording; // IMP: 0x1ec058
- (void)finalizeOutput; // IMP: 0x1ec0f8
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveData:(id)arg3; // IMP: 0x1ec174
- (void)URLSession:(id)arg1 task:(id)arg2 didCompleteWithError:(id)arg3; // IMP: 0x1ec210
- (void)feedFLVBytes:(id)arg1; // IMP: 0x1ec27c
- (void)setupWriterIfPossible; // IMP: 0x1ec41c
- (struct opaqueCMSampleBuffer *)makeSampleBuffer:(id)arg1 duration:(/* anonymous struct */ void *)arg2 pts:(/* anonymous struct */ void *)arg3 dts:(/* anonymous struct */ void *)arg4 fmt:(struct opaqueCMFormatDescription *)arg5 sync:(BOOL)arg6; // IMP: 0x1ec598
- (void)configureAVCWithData:(id)arg1; // IMP: 0x1ec734
- (void)configureHEVCWithData:(id)arg1; // IMP: 0x1ec914
- (void)handleVideoPayload:(id)arg1 ts:(unsigned int)arg2; // IMP: 0x1ecafc
- (void)handleAudioPayload:(id)arg1 ts:(unsigned int)arg2; // IMP: 0x1ecea0
- (BOOL)recording; // IMP: 0x1ed23c
- (void)setRecording:(BOOL)arg1; // IMP: 0x1ed244
- (id)currentLiveVC; // IMP: 0x1ed24c
- (void)setCurrentLiveVC:(id)arg1; // IMP: 0x1ed260
- (id)roomID; // IMP: 0x1ed264
- (void)setRoomID:(id)arg1; // IMP: 0x1ed268
- (id)mp4Path; // IMP: 0x1ed26c
- (void)setMp4Path:(id)arg1; // IMP: 0x1ed270
- (id)flvPath; // IMP: 0x1ed274
- (void)setFlvPath:(id)arg1; // IMP: 0x1ed278
- (id)rawHandle; // IMP: 0x1ed27c
- (void)setRawHandle:(id)arg1; // IMP: 0x1ed280
- (id)session; // IMP: 0x1ed29c
- (void)setSession:(id)arg1; // IMP: 0x1ed2a0
- (id)task; // IMP: 0x1ed2bc
- (void)setTask:(id)arg1; // IMP: 0x1ed2c0
- (NSUInteger)bytes; // IMP: 0x1ed2dc
- (void)setBytes:(NSUInteger)arg1; // IMP: 0x1ed2e0
- (double)startAt; // IMP: 0x1ed2e4
- (void)setStartAt:(double)arg1; // IMP: 0x1ed2e8
- (id)statusPill; // IMP: 0x1ed2ec
- (void)setStatusPill:(id)arg1; // IMP: 0x1ed2f0
- (id)statusLabel; // IMP: 0x1ed30c
- (void)setStatusLabel:(id)arg1; // IMP: 0x1ed310
- (id)uiTimer; // IMP: 0x1ed32c
- (void)setUiTimer:(id)arg1; // IMP: 0x1ed330
@end

// Binary Class Addr: 0x883888 | Module: DIPro/ProTools | Size: 128 bytes
@interface DIProLiveLikeEngine : NSObject {
@public
    NSInteger _currentDiggCounter; // +0x8 (8B)
    id _activeStore; // +0x10 (8B)
    NSInteger _kind; // +0x18 (8B)
    id _currentDiggObj; // +0x20 (8B)
    NSInteger _currentDiggInt; // +0x28 (8B)
    NSInteger _sentCount; // +0x30 (8B)
    NSInteger _targetCount; // +0x38 (8B)
    double _intervalSec; // +0x40 (8B)
    double _nextFireTS; // +0x48 (8B)
    NSTimer *_timer; // +0x50 (8B)
    DKPromptSession *_promptSession; // +0x58 (8B)
    CGPoint _tapPoint; // +0x60 (16B)
    CGPoint _normPoint; // +0x70 (16B)
}
@property (nonatomic, weak) id activeStore;
@property (nonatomic) NSInteger kind;
@property (nonatomic) CGPoint tapPoint;
@property (nonatomic) CGPoint normPoint;
@property (nonatomic, strong) id currentDiggObj;
@property (nonatomic) NSInteger currentDiggInt;
@property (nonatomic) NSInteger sentCount;
@property (nonatomic) NSInteger targetCount;
@property (nonatomic) double intervalSec;
@property (nonatomic) double nextFireTS;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, strong) DKPromptSession *promptSession;
+ (id)shared; // IMP: 0x1ef044
- (id)makePromptContentProcessing; // IMP: 0x1ef0cc
- (void)updateStatusPill; // IMP: 0x1ef224
- (void)stopSilent:(BOOL)arg1 reason:(id)arg2; // IMP: 0x1ef250
- (NSInteger)resolveCallableKindForStore:(id)arg1 preferred:(NSInteger)arg2; // IMP: 0x1ef364
- (void)startWithStore:(id)arg1 info:(/* anonymous struct */ void *)arg2 diggObj:(id)arg3; // IMP: 0x1ef6a0
- (void)tick; // IMP: 0x1ef9b8
- (id)activeStore; // IMP: 0x1efe80
- (void)setActiveStore:(id)arg1; // IMP: 0x1efe94
- (NSInteger)kind; // IMP: 0x1efe98
- (void)setKind:(NSInteger)arg1; // IMP: 0x1efe9c
- (CGPoint)tapPoint; // IMP: 0x1efea0
- (void)setTapPoint:(CGPoint)arg1; // IMP: 0x1efea8
- (CGPoint)normPoint; // IMP: 0x1efeb0
- (void)setNormPoint:(CGPoint)arg1; // IMP: 0x1efeb8
- (id)currentDiggObj; // IMP: 0x1efec0
- (void)setCurrentDiggObj:(id)arg1; // IMP: 0x1efec4
- (NSInteger)currentDiggInt; // IMP: 0x1efee0
- (void)setCurrentDiggInt:(NSInteger)arg1; // IMP: 0x1efee4
- (NSInteger)sentCount; // IMP: 0x1efee8
- (void)setSentCount:(NSInteger)arg1; // IMP: 0x1efeec
- (NSInteger)targetCount; // IMP: 0x1efef0
- (void)setTargetCount:(NSInteger)arg1; // IMP: 0x1efef4
- (double)intervalSec; // IMP: 0x1efef8
- (void)setIntervalSec:(double)arg1; // IMP: 0x1efefc
- (double)nextFireTS; // IMP: 0x1eff00
- (void)setNextFireTS:(double)arg1; // IMP: 0x1eff04
- (id)timer; // IMP: 0x1eff08
- (void)setTimer:(id)arg1; // IMP: 0x1eff0c
- (id)promptSession; // IMP: 0x1eff28
- (void)setPromptSession:(id)arg1; // IMP: 0x1eff2c
@end

// Binary Class Addr: 0x8838d8 | Module: DIPro/ProTools | Size: 32 bytes
@interface DIProLuckyAssistant : NSObject {
@public
    BOOL _joinedCurrent; // +0x8 (1B)
    id _lotteryFragment; // +0x10 (8B)
    NSString *_lastLotteryID; // +0x18 (8B)
}
@property (nonatomic, weak) id lotteryFragment;
@property (nonatomic, copy) NSString *lastLotteryID;
@property (nonatomic) BOOL joinedCurrent;
+ (id)shared; // IMP: 0x1f045c
- (void)recordHistory:(id)arg1 note:(id)arg2; // IMP: 0x1f04e4
- (void)observeLottery:(id)arg1 fragment:(id)arg2; // IMP: 0x1f0668
- (void)onCountdownSeconds:(NSInteger)arg1 floatingView:(id)arg2; // IMP: 0x1f077c
- (id)lotteryFragment; // IMP: 0x1f0a1c
- (void)setLotteryFragment:(id)arg1; // IMP: 0x1f0a30
- (id)lastLotteryID; // IMP: 0x1f0a34
- (void)setLastLotteryID:(id)arg1; // IMP: 0x1f0a38
- (BOOL)joinedCurrent; // IMP: 0x1f0a3c
- (void)setJoinedCurrent:(BOOL)arg1; // IMP: 0x1f0a40
@end

// Binary Class Addr: 0x883900 | Module: DIPro/ProTools | Size: 32 bytes
@interface DIProSFManageVC : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    BOOL _isEventsMode; // +0x8 (1B)
    UITableView *_tableView; // +0x10 (8B)
    NSMutableArray *_rows; // +0x18 (8B)
}
@property (nonatomic) BOOL isEventsMode;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *rows;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x1f25b8
- (void)reloadDataList; // IMP: 0x1f299c
- (void)onClose; // IMP: 0x1f29fc
- (void)onClearEvents; // IMP: 0x1f2a00
- (void)onAddTarget; // IMP: 0x1f2a48
- (void)addUserDict:(id)arg1; // IMP: 0x1f31b8
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x1f33a8
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x1f33c4
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x1f3410
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x1f39c8
- (id)tableView:(id)arg1 trailingSwipeActionsConfigurationForRowAtIndexPath:(id)arg2; // IMP: 0x1f3a5c
- (BOOL)isEventsMode; // IMP: 0x1f3ba8
- (void)setIsEventsMode:(BOOL)arg1; // IMP: 0x1f3bb4
- (id)tableView; // IMP: 0x1f3bc0
- (void)setTableView:(id)arg1; // IMP: 0x1f3bcc
- (id)rows; // IMP: 0x1f3bf8
- (void)setRows:(id)arg1; // IMP: 0x1f3c04
@end

// Binary Class Addr: 0x888360 | Module: DIPro/ProTools | Size: 240 bytes
@interface DIProfilePageBridge : NSObject {
@public
    BOOL _isMine; // +0x8 (1B)
    UIViewController *_ownerVC; // +0x10 (8B)
    UIViewController *_headerVC; // +0x18 (8B)
    id _navMoreCtrl; // +0x20 (8B)
    id _navSearchCtrl; // +0x28 (8B)
    id _navAddFriendCtrl; // +0x30 (8B)
    id _navBackCtrl; // +0x38 (8B)
    UIView *_nativeSideBarView; // +0x40 (8B)
    UIView *_nativeSearchView; // +0x48 (8B)
    UIView *_nativeAddFriendView; // +0x50 (8B)
    UIView *_nativeBackView; // +0x58 (8B)
    UIView *_nativeAvatarCell; // +0x60 (8B)
    id _avatarSectionCtrl; // +0x68 (8B)
    id _storyRingCtrl; // +0x70 (8B)
    id _liveCtrl; // +0x78 (8B)
    UIView *_nativeEditCell; // +0x80 (8B)
    UIView *_nativeStatsCell; // +0x88 (8B)
    UIView *_nativeSegmentView; // +0x90 (8B)
    UIView *_nativeSwitchAccountBtn; // +0x98 (8B)
    UIView *_nativeAvatarPlusBtn; // +0xa0 (8B)
    UIView *_nativeFollowBtn; // +0xa8 (8B)
    UIView *_nativeMessageBtn; // +0xb0 (8B)
    UIView *_nativeSimilarBtn; // +0xb8 (8B)
    UIImage *_capturedAvatarImage; // +0xc0 (8B)
    NSString *_capturedDouyinID; // +0xc8 (8B)
    NSString *_fetchedAvatarURL; // +0xd0 (8B)
    NSString *_boundUserID; // +0xd8 (8B)
    double _desiredHeaderHeight; // +0xe0 (8B)
    double _lastReportedHeaderHeight; // +0xe8 (8B)
}
@property (nonatomic) BOOL isMine;
@property (nonatomic, weak) UIViewController *ownerVC;
@property (nonatomic, weak) UIViewController *headerVC;
@property (nonatomic, weak) id navMoreCtrl;
@property (nonatomic, weak) id navSearchCtrl;
@property (nonatomic, weak) id navAddFriendCtrl;
@property (nonatomic, weak) id navBackCtrl;
@property (nonatomic, weak) UIView *nativeSideBarView;
@property (nonatomic, weak) UIView *nativeSearchView;
@property (nonatomic, weak) UIView *nativeAddFriendView;
@property (nonatomic, weak) UIView *nativeBackView;
@property (nonatomic, weak) UIView *nativeAvatarCell;
@property (nonatomic, weak) id avatarSectionCtrl;
@property (nonatomic, weak) id storyRingCtrl;
@property (nonatomic, weak) id liveCtrl;
@property (nonatomic, weak) UIView *nativeEditCell;
@property (nonatomic, weak) UIView *nativeStatsCell;
@property (nonatomic, weak) UIView *nativeSegmentView;
@property (nonatomic, weak) UIView *nativeSwitchAccountBtn;
@property (nonatomic, weak) UIView *nativeAvatarPlusBtn;
@property (nonatomic, weak) UIView *nativeFollowBtn;
@property (nonatomic, weak) UIView *nativeMessageBtn;
@property (nonatomic, weak) UIView *nativeSimilarBtn;
@property (nonatomic, strong) UIImage *capturedAvatarImage;
@property (nonatomic, copy) NSString *capturedDouyinID;
@property (nonatomic, copy) NSString *fetchedAvatarURL;
@property (nonatomic, copy) NSString *boundUserID;
@property (nonatomic) double desiredHeaderHeight;
@property (nonatomic) double lastReportedHeaderHeight;
- (BOOL)isMine; // IMP: 0x426d30
- (void)setIsMine:(BOOL)arg1; // IMP: 0x426d34
- (id)ownerVC; // IMP: 0x426d38
- (void)setOwnerVC:(id)arg1; // IMP: 0x426d4c
- (id)headerVC; // IMP: 0x426d50
- (void)setHeaderVC:(id)arg1; // IMP: 0x426d64
- (id)navMoreCtrl; // IMP: 0x426d68
- (void)setNavMoreCtrl:(id)arg1; // IMP: 0x426d7c
- (id)navSearchCtrl; // IMP: 0x426d80
- (void)setNavSearchCtrl:(id)arg1; // IMP: 0x426d94
- (id)navAddFriendCtrl; // IMP: 0x426d98
- (void)setNavAddFriendCtrl:(id)arg1; // IMP: 0x426dac
- (id)navBackCtrl; // IMP: 0x426db0
- (void)setNavBackCtrl:(id)arg1; // IMP: 0x426dc4
- (id)nativeSideBarView; // IMP: 0x426dc8
- (void)setNativeSideBarView:(id)arg1; // IMP: 0x426ddc
- (id)nativeSearchView; // IMP: 0x426de0
- (void)setNativeSearchView:(id)arg1; // IMP: 0x426df4
- (id)nativeAddFriendView; // IMP: 0x426df8
- (void)setNativeAddFriendView:(id)arg1; // IMP: 0x426e0c
- (id)nativeBackView; // IMP: 0x426e10
- (void)setNativeBackView:(id)arg1; // IMP: 0x426e24
- (id)nativeAvatarCell; // IMP: 0x426e28
- (void)setNativeAvatarCell:(id)arg1; // IMP: 0x426e3c
- (id)avatarSectionCtrl; // IMP: 0x426e40
- (void)setAvatarSectionCtrl:(id)arg1; // IMP: 0x426e54
- (id)storyRingCtrl; // IMP: 0x426e58
- (void)setStoryRingCtrl:(id)arg1; // IMP: 0x426e6c
- (id)liveCtrl; // IMP: 0x426e70
- (void)setLiveCtrl:(id)arg1; // IMP: 0x426e84
- (id)nativeEditCell; // IMP: 0x426e88
- (void)setNativeEditCell:(id)arg1; // IMP: 0x426e9c
- (id)nativeStatsCell; // IMP: 0x426ea0
- (void)setNativeStatsCell:(id)arg1; // IMP: 0x426eb4
- (id)nativeSegmentView; // IMP: 0x426eb8
- (void)setNativeSegmentView:(id)arg1; // IMP: 0x426ecc
- (id)nativeSwitchAccountBtn; // IMP: 0x426ed0
- (void)setNativeSwitchAccountBtn:(id)arg1; // IMP: 0x426ee4
- (id)nativeAvatarPlusBtn; // IMP: 0x426ee8
- (void)setNativeAvatarPlusBtn:(id)arg1; // IMP: 0x426efc
- (id)nativeFollowBtn; // IMP: 0x426f00
- (void)setNativeFollowBtn:(id)arg1; // IMP: 0x426f14
- (id)nativeMessageBtn; // IMP: 0x426f18
- (void)setNativeMessageBtn:(id)arg1; // IMP: 0x426f2c
- (id)nativeSimilarBtn; // IMP: 0x426f30
- (void)setNativeSimilarBtn:(id)arg1; // IMP: 0x426f48
- (id)capturedAvatarImage; // IMP: 0x426f4c
- (void)setCapturedAvatarImage:(id)arg1; // IMP: 0x426f50
- (id)capturedDouyinID; // IMP: 0x426f6c
- (void)setCapturedDouyinID:(id)arg1; // IMP: 0x426f70
- (id)fetchedAvatarURL; // IMP: 0x426f74
- (void)setFetchedAvatarURL:(id)arg1; // IMP: 0x426f78
- (id)boundUserID; // IMP: 0x426f7c
- (void)setBoundUserID:(id)arg1; // IMP: 0x426f80
- (double)desiredHeaderHeight; // IMP: 0x426f84
- (void)setDesiredHeaderHeight:(double)arg1; // IMP: 0x426f8c
- (double)lastReportedHeaderHeight; // IMP: 0x426f94
- (void)setLastReportedHeaderHeight:(double)arg1; // IMP: 0x426f98
@end

// Binary Class Addr: 0x8883b0 | Module: DIPro/ProTools | Size: 16 bytes
@interface DIProfImageSaveProxy : NSObject {
@public
    UIWindow *_window; // +0x8 (8B)
}
@property (nonatomic, weak) UIWindow *window;
- (void)image:(id)arg1 didFinishSavingWithError:(id)arg2 contextInfo:(void *)arg3; // IMP: 0x427024
- (id)window; // IMP: 0x4270dc
- (void)setWindow:(id)arg1; // IMP: 0x4270f0
@end

// Binary Class Addr: 0x888540 | Module: DIPro/ProTools | Size: 16 bytes
@interface DIProfPreviewLongPressHandler : NSObject {
@public
    UIView *_previewView; // +0x8 (8B)
}
@property (nonatomic, weak) UIView *previewView;
- (void)handleLongPress:(id)arg1; // IMP: 0x432cb8
- (id)previewView; // IMP: 0x432db4
- (void)setPreviewView:(id)arg1; // IMP: 0x432dc8
@end

// Binary Class Addr: 0x888590 | Module: DIPro/ProTools | Size: 24 bytes
@interface DIProfAvatarVCLongPressHandler : NSObject <UIGestureRecognizerDelegate> {
@public
    UIViewController *_vc; // +0x8 (8B)
    double _lastTriggerTime; // +0x10 (8B)
}
@property (nonatomic, weak) UIViewController *vc;
@property (nonatomic) double lastTriggerTime;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x432dd0
- (void)handleLongPress:(id)arg1; // IMP: 0x432dd4
- (id)vc; // IMP: 0x4331b8
- (void)setVc:(id)arg1; // IMP: 0x4331cc
- (double)lastTriggerTime; // IMP: 0x4331d0
- (void)setLastTriggerTime:(double)arg1; // IMP: 0x4331d8
@end
