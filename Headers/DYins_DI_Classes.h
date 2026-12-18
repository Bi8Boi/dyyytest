//
//  DYins_DI_Classes.h
//  Subsystem [DI] — 71 Classes Recovered from DYins.dylib
//
#pragma once
#import "DYinsProtocols.h"

// Binary Class Addr: 0x881e98 | Module: DI/Comment | Size: 24 bytes
@interface DICommentSortOrder : NSObject {
@public
    NSMutableDictionary *_indexByKey; // +0x8 (8B)
    NSUInteger _nextIndex; // +0x10 (8B)
}
@property (nonatomic, strong) NSMutableDictionary *indexByKey;
@property (nonatomic) NSUInteger nextIndex;
- (id)init; // IMP: 0x14be28
- (NSUInteger)orderForKey:(id)arg1; // IMP: 0x14be80
- (void)reset; // IMP: 0x14bf3c
- (id)indexByKey; // IMP: 0x14bf70
- (void)setIndexByKey:(id)arg1; // IMP: 0x14bf74
- (NSUInteger)nextIndex; // IMP: 0x14bf90
- (void)setNextIndex:(NSUInteger)arg1; // IMP: 0x14bf94
@end

// Binary Class Addr: 0x881ee8 | Module: DI/Comment | Size: 80 bytes
@interface DICommentSortSession : NSObject {
@public
    BOOL _applying; // +0x8 (1B)
    BOOL _busy; // +0x9 (1B)
    BOOL _pending; // +0xa (1B)
    BOOL _resetPending; // +0xb (1B)
    id _viewModel; // +0x10 (8B)
    UIViewController *_listController; // +0x18 (8B)
    NSString *_workID; // +0x20 (8B)
    DICommentSortOrder *_sectionOrder; // +0x28 (8B)
    DICommentSortOrder *_rowOrder; // +0x30 (8B)
    NSMutableArray *_masterSections; // +0x38 (8B)
    NSMutableDictionary *_masterByKey; // +0x40 (8B)
    NSUInteger _lastEligibleCount; // +0x48 (8B)
}
@property (nonatomic, weak) id viewModel;
@property (nonatomic, weak) UIViewController *listController;
@property (nonatomic, copy) NSString *workID;
@property (nonatomic, strong) DICommentSortOrder *sectionOrder;
@property (nonatomic, strong) DICommentSortOrder *rowOrder;
@property (nonatomic, strong) NSMutableArray *masterSections;
@property (nonatomic, strong) NSMutableDictionary *masterByKey;
@property (nonatomic) BOOL applying;
@property (nonatomic) BOOL busy;
@property (nonatomic) BOOL pending;
@property (nonatomic) BOOL resetPending;
@property (nonatomic) NSUInteger lastEligibleCount;
- (id)init; // IMP: 0x14bf9c
- (void)resetAll; // IMP: 0x14c020
- (id)viewModel; // IMP: 0x14c09c
- (void)setViewModel:(id)arg1; // IMP: 0x14c0b0
- (id)listController; // IMP: 0x14c0b4
- (void)setListController:(id)arg1; // IMP: 0x14c0c8
- (id)workID; // IMP: 0x14c0cc
- (void)setWorkID:(id)arg1; // IMP: 0x14c0d0
- (id)sectionOrder; // IMP: 0x14c0d4
- (void)setSectionOrder:(id)arg1; // IMP: 0x14c0d8
- (id)rowOrder; // IMP: 0x14c0f4
- (void)setRowOrder:(id)arg1; // IMP: 0x14c0f8
- (id)masterSections; // IMP: 0x14c114
- (void)setMasterSections:(id)arg1; // IMP: 0x14c118
- (id)masterByKey; // IMP: 0x14c134
- (void)setMasterByKey:(id)arg1; // IMP: 0x14c138
- (BOOL)applying; // IMP: 0x14c154
- (void)setApplying:(BOOL)arg1; // IMP: 0x14c158
- (BOOL)busy; // IMP: 0x14c15c
- (void)setBusy:(BOOL)arg1; // IMP: 0x14c160
- (BOOL)pending; // IMP: 0x14c164
- (void)setPending:(BOOL)arg1; // IMP: 0x14c168
- (BOOL)resetPending; // IMP: 0x14c16c
- (void)setResetPending:(BOOL)arg1; // IMP: 0x14c170
- (NSUInteger)lastEligibleCount; // IMP: 0x14c174
- (void)setLastEligibleCount:(NSUInteger)arg1; // IMP: 0x14c178
@end

// Binary Class Addr: 0x881f38 | Module: DI/Comment | Size: 32 bytes
@interface DICommentSortButton : UIButton {
@public
    NSInteger _activeMode; // +0x8 (8B)
    NSString *_activeRegion; // +0x10 (8B)
    UIView *_anchorReference; // +0x18 (8B)
}
@property (nonatomic) NSInteger activeMode;
@property (nonatomic, copy) NSString *activeRegion;
@property (nonatomic, weak) UIView *anchorReference;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x14c1ac
- (BOOL)pointInside:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x14c238
- (void)di_touchDown; // IMP: 0x14c264
- (void)di_touchUp; // IMP: 0x14c2b0
- (void)refreshAppearanceWithDarkStyle:(BOOL)arg1 anchorBg:(id)arg2 cornerRadius:(double)arg3; // IMP: 0x14c30c
- (NSInteger)activeMode; // IMP: 0x14c5b4
- (void)setActiveMode:(NSInteger)arg1; // IMP: 0x14c5c0
- (id)activeRegion; // IMP: 0x14c5cc
- (void)setActiveRegion:(id)arg1; // IMP: 0x14c5d8
- (id)anchorReference; // IMP: 0x14c5e4
- (void)setAnchorReference:(id)arg1; // IMP: 0x14c600
@end

// Binary Class Addr: 0x881fb0 | Module: DI/Features | Size: 56 bytes
@interface DISortItem : NSObject {
@public
    BOOL _movable; // +0x8 (1B)
    id _payload; // +0x10 (8B)
    id _rootComment; // +0x18 (8B)
    NSString *_key; // +0x20 (8B)
    NSUInteger _origOrder; // +0x28 (8B)
    NSInteger _metric; // +0x30 (8B)
}
@property (nonatomic, strong) id payload;
@property (nonatomic, strong) id rootComment;
@property (nonatomic, copy) NSString *key;
@property (nonatomic) BOOL movable;
@property (nonatomic) NSUInteger origOrder;
@property (nonatomic) NSInteger metric;
- (id)payload; // IMP: 0x14c684
- (void)setPayload:(id)arg1; // IMP: 0x14c688
- (id)rootComment; // IMP: 0x14c6a4
- (void)setRootComment:(id)arg1; // IMP: 0x14c6a8
- (id)key; // IMP: 0x14c6c4
- (void)setKey:(id)arg1; // IMP: 0x14c6c8
- (BOOL)movable; // IMP: 0x14c6cc
- (void)setMovable:(BOOL)arg1; // IMP: 0x14c6d0
- (NSUInteger)origOrder; // IMP: 0x14c6d4
- (void)setOrigOrder:(NSUInteger)arg1; // IMP: 0x14c6d8
- (NSInteger)metric; // IMP: 0x14c6dc
- (void)setMetric:(NSInteger)arg1; // IMP: 0x14c6e0
@end

// Binary Class Addr: 0x881fd8 | Module: DI/Comment | Size: 56 bytes
@interface DICommentRegionDialogOverlay : UIView <UITextFieldDelegate> {
@public
    BOOL _darkStyle; // +0x8 (1B)
    UIView *_cardShadow; // +0x10 (8B)
    UIView *_cardContainer; // +0x18 (8B)
    UITextField *_inputField; // +0x20 (8B)
    id /* block */ _onSubmit; // +0x28 (8B)
    id /* block */ _onClear; // +0x30 (8B)
}
@property (nonatomic, strong) UIView *cardShadow;
@property (nonatomic, strong) UIView *cardContainer;
@property (nonatomic, strong) UITextField *inputField;
@property (nonatomic, copy) id /* block */ onSubmit;
@property (nonatomic, copy) id /* block */ onClear;
@property (nonatomic) BOOL darkStyle;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (void)showInWindow:(id)arg1 dark:(BOOL)arg2 currentRegion:(id)arg3 hotRegions:(id)arg4 onSubmit:(id /* block */)arg5 onClear:(id /* block */)arg6; // IMP: 0x14ca30
- (void)handleChipTap:(id)arg1; // IMP: 0x14c704
- (void)handleConfirm; // IMP: 0x14c764
- (void)handleClear; // IMP: 0x14c824
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x14c85c
- (void)dismiss; // IMP: 0x14c874
- (id)cardShadow; // IMP: 0x14c8c8
- (void)setCardShadow:(id)arg1; // IMP: 0x14c8d4
- (id)cardContainer; // IMP: 0x14c900
- (void)setCardContainer:(id)arg1; // IMP: 0x14c90c
- (id)inputField; // IMP: 0x14c938
- (void)setInputField:(id)arg1; // IMP: 0x14c944
- (id /* block */)onSubmit; // IMP: 0x14c970
- (void)setOnSubmit:(id /* block */)arg1; // IMP: 0x14c97c
- (id /* block */)onClear; // IMP: 0x14c988
- (void)setOnClear:(id /* block */)arg1; // IMP: 0x14c994
- (BOOL)darkStyle; // IMP: 0x14c9a0
- (void)setDarkStyle:(BOOL)arg1; // IMP: 0x14c9ac
@end

// Binary Class Addr: 0x882028 | Module: DI/Comment | Size: 64 bytes
@interface DICommentSortMenuRow : UIControl {
@public
    UIImageView *_iconView; // +0x8 (8B)
    UILabel *_titleLabel; // +0x10 (8B)
    UILabel *_badgeLabel; // +0x18 (8B)
    UIImageView *_checkView; // +0x20 (8B)
    UIColor *_normalBg; // +0x28 (8B)
    UIColor *_highlightBg; // +0x30 (8B)
    id /* block */ _onTap; // +0x38 (8B)
}
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *badgeLabel;
@property (nonatomic, strong) UIImageView *checkView;
@property (nonatomic, strong) UIColor *normalBg;
@property (nonatomic, strong) UIColor *highlightBg;
@property (nonatomic, copy) id /* block */ onTap;
- (void)setHighlighted:(BOOL)arg1; // IMP: 0x14db0c
- (id)iconView; // IMP: 0x14db6c
- (void)setIconView:(id)arg1; // IMP: 0x14db78
- (id)titleLabel; // IMP: 0x14dba4
- (void)setTitleLabel:(id)arg1; // IMP: 0x14dbb0
- (id)badgeLabel; // IMP: 0x14dbdc
- (void)setBadgeLabel:(id)arg1; // IMP: 0x14dbe8
- (id)checkView; // IMP: 0x14dc14
- (void)setCheckView:(id)arg1; // IMP: 0x14dc20
- (id)normalBg; // IMP: 0x14dc4c
- (void)setNormalBg:(id)arg1; // IMP: 0x14dc58
- (id)highlightBg; // IMP: 0x14dc84
- (void)setHighlightBg:(id)arg1; // IMP: 0x14dc90
- (id /* block */)onTap; // IMP: 0x14dcbc
- (void)setOnTap:(id /* block */)arg1; // IMP: 0x14dcc8
@end

// Binary Class Addr: 0x882078 | Module: DI/Comment | Size: 24 bytes
@interface DICommentSortPopoverOverlay : UIView {
@public
    UIView *_shadowContainer; // +0x8 (8B)
    UIView *_cardView; // +0x10 (8B)
}
@property (nonatomic, strong) UIView *shadowContainer;
@property (nonatomic, strong) UIView *cardView;
+ (void)dismissActive; // IMP: 0x14dec8
+ (void)presentFromButton:(id)arg1 dark:(BOOL)arg2 currentMode:(NSInteger)arg3 currentRegion:(id)arg4 onSelectMode:(id /* block */)arg5 onPickRegion:(id /* block */)arg6 onResetAll:(id /* block */)arg7; // IMP: 0x14def4
- (void)dismissAnimated:(BOOL)arg1; // IMP: 0x14dd10
- (void)handleBackdropTap; // IMP: 0x14dda8
- (void)handleRowTap:(id)arg1; // IMP: 0x14ddb0
- (id)shadowContainer; // IMP: 0x14ddec
- (void)setShadowContainer:(id)arg1; // IMP: 0x14ddf8
- (id)cardView; // IMP: 0x14de24
- (void)setCardView:(id)arg1; // IMP: 0x14de30
@end

// Binary Class Addr: 0x8820f0 | Module: DI/Comment | Size: 32 bytes
@interface DICommentSortPanel : NSObject {
@public
    BOOL _layoutScheduled; // +0x8 (1B)
    BOOL _visible; // +0x9 (1B)
    UIViewController *_containerVC; // +0x10 (8B)
    DICommentSortButton *_sortButton; // +0x18 (8B)
}
@property (nonatomic, weak) UIViewController *containerVC;
@property (nonatomic, strong) DICommentSortButton *sortButton;
@property (nonatomic) BOOL layoutScheduled;
@property (nonatomic) BOOL visible;
- (void)handleSortButtonTap:(id)arg1; // IMP: 0x14ef34
- (id)ensureButton; // IMP: 0x14f15c
- (void)scheduleLayout; // IMP: 0x14f1e0
- (void)layoutNow; // IMP: 0x14f234
- (void)detach; // IMP: 0x14fa7c
- (id)containerVC; // IMP: 0x14fad0
- (void)setContainerVC:(id)arg1; // IMP: 0x14fae4
- (id)sortButton; // IMP: 0x14fae8
- (void)setSortButton:(id)arg1; // IMP: 0x14faec
- (BOOL)layoutScheduled; // IMP: 0x14fb08
- (void)setLayoutScheduled:(BOOL)arg1; // IMP: 0x14fb0c
- (BOOL)visible; // IMP: 0x14fb10
- (void)setVisible:(BOOL)arg1; // IMP: 0x14fb14
@end

// Binary Class Addr: 0x8836a8 | Module: DI/Live | Size: 8 bytes
@interface DILiveBannerTarget : NSObject {
@public
}
+ (id)shared; // IMP: 0x1d56f4
- (void)handleCancelTap; // IMP: 0x1d577c
- (void)handleExtendTap; // IMP: 0x1d57bc
@end

// Binary Class Addr: 0x883950 | Module: DI/Features | Size: 24 bytes
@interface DIToastCenterVC : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    UITableView *_tableView; // +0x8 (8B)
    NSArray *_historySnapshot; // +0x10 (8B)
}
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, copy) NSArray *historySnapshot;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x1f7fcc
- (void)viewDidLayoutSubviews; // IMP: 0x1f8558
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x1f85f4
- (void)reloadHistory; // IMP: 0x1f86c4
- (void)handleMasterSwitch:(id)arg1; // IMP: 0x1f8718
- (void)handleCatSwitch:(id)arg1; // IMP: 0x1f87a4
- (void)handleResetAll; // IMP: 0x1f88a8
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x1f8a3c
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x1f8a40
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x1f8acc
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x1f8ad0
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x1f8b44
- (id)tableView; // IMP: 0x1f90b8
- (void)setTableView:(id)arg1; // IMP: 0x1f90c4
- (id)historySnapshot; // IMP: 0x1f90f0
- (void)setHistorySnapshot:(id)arg1; // IMP: 0x1f90fc
@end

// Binary Class Addr: 0x8839c8 | Module: DI/Features | Size: 32 bytes
@interface DIChatTimeCellState : NSObject {
@public
    BOOL _queued; // +0x8 (1B)
    UILabel *_timeLabel; // +0x10 (8B)
    NSUInteger _layoutDepth; // +0x18 (8B)
}
@property (nonatomic, strong) UILabel *timeLabel;
@property (nonatomic) BOOL queued;
@property (nonatomic) NSUInteger layoutDepth;
- (id)timeLabel; // IMP: 0x1f9848
- (void)setTimeLabel:(id)arg1; // IMP: 0x1f984c
- (BOOL)queued; // IMP: 0x1f9868
- (void)setQueued:(BOOL)arg1; // IMP: 0x1f986c
- (NSUInteger)layoutDepth; // IMP: 0x1f9870
- (void)setLayoutDepth:(NSUInteger)arg1; // IMP: 0x1f9874
@end

// Binary Class Addr: 0x883a18 | Module: DI/Live | Size: 72 bytes
@interface DILiveMysteryProfile : NSObject {
@public
    NSString *_secUid; // +0x8 (8B)
    NSString *_uid; // +0x10 (8B)
    NSString *_nickname; // +0x18 (8B)
    NSString *_douyinId; // +0x20 (8B)
    NSString *_ipLocation; // +0x28 (8B)
    NSString *_avatarURL; // +0x30 (8B)
    NSInteger _followerCount; // +0x38 (8B)
    double _fetchedAt; // +0x40 (8B)
}
@property (nonatomic, copy) NSString *secUid;
@property (nonatomic, copy) NSString *uid;
@property (nonatomic, copy) NSString *nickname;
@property (nonatomic, copy) NSString *douyinId;
@property (nonatomic, copy) NSString *ipLocation;
@property (nonatomic, copy) NSString *avatarURL;
@property (nonatomic) NSInteger followerCount;
@property (nonatomic) double fetchedAt;
- (id)secUid; // IMP: 0x1fde14
- (void)setSecUid:(id)arg1; // IMP: 0x1fde18
- (id)uid; // IMP: 0x1fde1c
- (void)setUid:(id)arg1; // IMP: 0x1fde20
- (id)nickname; // IMP: 0x1fde24
- (void)setNickname:(id)arg1; // IMP: 0x1fde28
- (id)douyinId; // IMP: 0x1fde2c
- (void)setDouyinId:(id)arg1; // IMP: 0x1fde30
- (id)ipLocation; // IMP: 0x1fde34
- (void)setIpLocation:(id)arg1; // IMP: 0x1fde38
- (id)avatarURL; // IMP: 0x1fde3c
- (void)setAvatarURL:(id)arg1; // IMP: 0x1fde40
- (NSInteger)followerCount; // IMP: 0x1fde44
- (void)setFollowerCount:(NSInteger)arg1; // IMP: 0x1fde48
- (double)fetchedAt; // IMP: 0x1fde4c
- (void)setFetchedAt:(double)arg1; // IMP: 0x1fde50
@end

// Binary Class Addr: 0x883a40 | Module: DI/Live | Size: 152 bytes
@interface DILiveMysteryRecord : NSObject {
@public
    BOOL _isAnonymousFlag; // +0x8 (1B)
    NSString *_recordKey; // +0x10 (8B)
    NSString *_secUid; // +0x18 (8B)
    NSString *_uid; // +0x20 (8B)
    NSString *_webcastUid; // +0x28 (8B)
    NSString *_displayAlias; // +0x30 (8B)
    NSMutableOrderedSet *_aliasHistory; // +0x38 (8B)
    NSString *_realNickname; // +0x40 (8B)
    NSString *_douyinId; // +0x48 (8B)
    NSString *_ipLocation; // +0x50 (8B)
    NSString *_avatarURL; // +0x58 (8B)
    NSInteger _followerCount; // +0x60 (8B)
    NSInteger _mysteryManLevel; // +0x68 (8B)
    NSInteger _consumeLevel; // +0x70 (8B)
    NSUInteger _eventCount; // +0x78 (8B)
    NSString *_lastAction; // +0x80 (8B)
    double _lastSeenAt; // +0x88 (8B)
    NSInteger _state; // +0x90 (8B)
}
@property (nonatomic, copy) NSString *recordKey;
@property (nonatomic, copy) NSString *secUid;
@property (nonatomic, copy) NSString *uid;
@property (nonatomic, copy) NSString *webcastUid;
@property (nonatomic, copy) NSString *displayAlias;
@property (nonatomic, strong) NSMutableOrderedSet *aliasHistory;
@property (nonatomic, copy) NSString *realNickname;
@property (nonatomic, copy) NSString *douyinId;
@property (nonatomic, copy) NSString *ipLocation;
@property (nonatomic, copy) NSString *avatarURL;
@property (nonatomic) NSInteger followerCount;
@property (nonatomic) NSInteger mysteryManLevel;
@property (nonatomic) BOOL isAnonymousFlag;
@property (nonatomic) NSInteger consumeLevel;
@property (nonatomic) NSUInteger eventCount;
@property (nonatomic, copy) NSString *lastAction;
@property (nonatomic) double lastSeenAt;
@property (nonatomic) NSInteger state;
- (id)init; // IMP: 0x1fde80
- (id)recordKey; // IMP: 0x1fded4
- (void)setRecordKey:(id)arg1; // IMP: 0x1fded8
- (id)secUid; // IMP: 0x1fdedc
- (void)setSecUid:(id)arg1; // IMP: 0x1fdee0
- (id)uid; // IMP: 0x1fdee4
- (void)setUid:(id)arg1; // IMP: 0x1fdee8
- (id)webcastUid; // IMP: 0x1fdeec
- (void)setWebcastUid:(id)arg1; // IMP: 0x1fdef0
- (id)displayAlias; // IMP: 0x1fdef4
- (void)setDisplayAlias:(id)arg1; // IMP: 0x1fdef8
- (id)aliasHistory; // IMP: 0x1fdefc
- (void)setAliasHistory:(id)arg1; // IMP: 0x1fdf00
- (id)realNickname; // IMP: 0x1fdf1c
- (void)setRealNickname:(id)arg1; // IMP: 0x1fdf20
- (id)douyinId; // IMP: 0x1fdf24
- (void)setDouyinId:(id)arg1; // IMP: 0x1fdf28
- (id)ipLocation; // IMP: 0x1fdf2c
- (void)setIpLocation:(id)arg1; // IMP: 0x1fdf30
- (id)avatarURL; // IMP: 0x1fdf34
- (void)setAvatarURL:(id)arg1; // IMP: 0x1fdf38
- (NSInteger)followerCount; // IMP: 0x1fdf3c
- (void)setFollowerCount:(NSInteger)arg1; // IMP: 0x1fdf40
- (NSInteger)mysteryManLevel; // IMP: 0x1fdf44
- (void)setMysteryManLevel:(NSInteger)arg1; // IMP: 0x1fdf48
- (BOOL)isAnonymousFlag; // IMP: 0x1fdf4c
- (void)setIsAnonymousFlag:(BOOL)arg1; // IMP: 0x1fdf50
- (NSInteger)consumeLevel; // IMP: 0x1fdf54
- (void)setConsumeLevel:(NSInteger)arg1; // IMP: 0x1fdf58
- (NSUInteger)eventCount; // IMP: 0x1fdf5c
- (void)setEventCount:(NSUInteger)arg1; // IMP: 0x1fdf60
- (id)lastAction; // IMP: 0x1fdf64
- (void)setLastAction:(id)arg1; // IMP: 0x1fdf68
- (double)lastSeenAt; // IMP: 0x1fdf6c
- (void)setLastSeenAt:(double)arg1; // IMP: 0x1fdf70
- (NSInteger)state; // IMP: 0x1fdf74
- (void)setState:(NSInteger)arg1; // IMP: 0x1fdf78
@end

// Binary Class Addr: 0x883a90 | Module: DI/Live | Size: 16 bytes
@interface DILiveMysteryRosterVC : DY778RadarTableController {
@public
    NSArray *_records; // +0x8 (8B)
}
@property (nonatomic, copy) NSArray *records;
- (void)viewDidLoad; // IMP: 0x1fdfbc
- (void)dealloc; // IMP: 0x1fe02c
- (id)dyinsRightBarButtons; // IMP: 0x1fe078
- (void)clearTapped; // IMP: 0x1fe0e8
- (void)reloadSnapshot; // IMP: 0x1fe12c
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x1fe1d8
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x1fe1dc
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x1fe208
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x1fe25c
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x1fe430
- (id)records; // IMP: 0x1fe4b0
- (void)setRecords:(id)arg1; // IMP: 0x1fe4bc
@end

// Binary Class Addr: 0x883ae0 | Module: DI/Live | Size: 8 bytes
@interface DILiveMysterySettingsVC : DY778RadarTableController {
@public
}
- (void)viewDidLoad; // IMP: 0x200a08
- (void)dealloc; // IMP: 0x200a74
- (void)refresh; // IMP: 0x200ac0
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x200b20
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x200b24
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x200b38
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x200b64
- (void)onSwitch:(id)arg1; // IMP: 0x201030
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x2010c4
@end

// Binary Class Addr: 0x883b30 | Module: DI/Live | Size: 40 bytes
@interface DILiveMysteryOverlayCell : UITableViewCell {
@public
    UIView *_cardView; // +0x8 (8B)
    UILabel *_titleLabel; // +0x10 (8B)
    UILabel *_subLabel; // +0x18 (8B)
    UILabel *_pillLabel; // +0x20 (8B)
}
@property (nonatomic, strong) UIView *cardView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subLabel;
@property (nonatomic, strong) UILabel *pillLabel;
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x2046e0
- (void)setHighlighted:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x204e8c
- (void)bindRecord:(id)arg1; // IMP: 0x204ef4
- (id)cardView; // IMP: 0x20530c
- (void)setCardView:(id)arg1; // IMP: 0x205318
- (id)titleLabel; // IMP: 0x205344
- (void)setTitleLabel:(id)arg1; // IMP: 0x205350
- (id)subLabel; // IMP: 0x20537c
- (void)setSubLabel:(id)arg1; // IMP: 0x205388
- (id)pillLabel; // IMP: 0x2053b4
- (void)setPillLabel:(id)arg1; // IMP: 0x2053c0
@end

// Binary Class Addr: 0x883b80 | Module: DI/Live | Size: 16 bytes
@interface DILiveMysteryOverlayPage : DY778LAPage {
@public
    NSArray *_records; // +0x8 (8B)
}
@property (nonatomic, copy) NSArray *records;
- (void)viewDidLoad; // IMP: 0x20541c
- (void)dealloc; // IMP: 0x205560
- (NSInteger)analysisTableStyle; // IMP: 0x2055ac
- (void)clearTapped; // IMP: 0x2055b0
- (void)reloadSnapshot; // IMP: 0x2055f4
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x20581c
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x205848
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x205948
- (id)records; // IMP: 0x2059c8
- (void)setRecords:(id)arg1; // IMP: 0x2059d4
@end

// Binary Class Addr: 0x883bd0 | Module: DI/Live | Size: 72 bytes
@interface DILiveSuitePageController : DY778RadarTableController <UIColorPickerViewControllerDelegate> {
@public
    BOOL _fansLoading; // +0x8 (1B)
    NSString *_page; // +0x10 (8B)
    NSArray *_sections; // +0x18 (8B)
    NSString *_activeColorKey; // +0x20 (8B)
    NSDictionary *_fansSnapshot; // +0x28 (8B)
    NSString *_fansAccount; // +0x30 (8B)
    NSUInteger _fansGeneration; // +0x38 (8B)
    NSString *_fansRosterMsg; // +0x40 (8B)
}
@property (nonatomic, copy) NSString *page;
@property (nonatomic, copy) NSArray *sections;
@property (nonatomic, copy) NSString *activeColorKey;
@property (nonatomic, strong) NSDictionary *fansSnapshot;
@property (nonatomic, copy) NSString *fansAccount;
@property (nonatomic) NSUInteger fansGeneration;
@property (nonatomic) BOOL fansLoading;
@property (nonatomic, copy) NSString *fansRosterMsg;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithPage:(id)arg1; // IMP: 0x205a94
- (void)viewDidLoad; // IMP: 0x205b08
- (void)refresh; // IMP: 0x205b6c
- (void)buildSections; // IMP: 0x205bf8
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x2086f4
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x208720
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x208780
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x2087dc
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x208838
- (void)onSwitchChanged:(id)arg1; // IMP: 0x208ec8
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x208fe4
- (id)tableView:(id)arg1 trailingSwipeActionsConfigurationForRowAtIndexPath:(id)arg2; // IMP: 0x209724
- (void)colorPickerViewControllerDidFinish:(id)arg1; // IMP: 0x2098e8
- (void)handleActionKey:(id)arg1; // IMP: 0x2099bc
- (id)page; // IMP: 0x20a08c
- (void)setPage:(id)arg1; // IMP: 0x20a098
- (id)sections; // IMP: 0x20a0a4
- (void)setSections:(id)arg1; // IMP: 0x20a0b0
- (id)activeColorKey; // IMP: 0x20a0bc
- (void)setActiveColorKey:(id)arg1; // IMP: 0x20a0c8
- (id)fansSnapshot; // IMP: 0x20a0d4
- (void)setFansSnapshot:(id)arg1; // IMP: 0x20a0e0
- (id)fansAccount; // IMP: 0x20a10c
- (void)setFansAccount:(id)arg1; // IMP: 0x20a118
- (NSUInteger)fansGeneration; // IMP: 0x20a124
- (void)setFansGeneration:(NSUInteger)arg1; // IMP: 0x20a130
- (BOOL)fansLoading; // IMP: 0x20a13c
- (void)setFansLoading:(BOOL)arg1; // IMP: 0x20a148
- (id)fansRosterMsg; // IMP: 0x20a154
- (void)setFansRosterMsg:(id)arg1; // IMP: 0x20a160
@end

// Binary Class Addr: 0x8864e8 | Module: DI/Features | Size: 48 bytes
@interface DIFilterSnapshot : NSObject {
@public
    BOOL _anyEnabled; // +0x8 (1B)
    BOOL _filterAd; // +0x9 (1B)
    BOOL _filterLive; // +0xa (1B)
    BOOL _filterShopping; // +0xb (1B)
    BOOL _filterPhoto; // +0xc (1B)
    BOOL _filterSpecialCard; // +0xd (1B)
    BOOL _filterPaid; // +0xe (1B)
    NSInteger _minDigg; // +0x10 (8B)
    NSInteger _maxSec; // +0x18 (8B)
    NSArray *_kwTerms; // +0x20 (8B)
    NSArray *_authorTerms; // +0x28 (8B)
}
@property (nonatomic) BOOL anyEnabled;
@property (nonatomic) BOOL filterAd;
@property (nonatomic) BOOL filterLive;
@property (nonatomic) BOOL filterShopping;
@property (nonatomic) BOOL filterPhoto;
@property (nonatomic) BOOL filterSpecialCard;
@property (nonatomic) BOOL filterPaid;
@property (nonatomic) NSInteger minDigg;
@property (nonatomic) NSInteger maxSec;
@property (nonatomic, copy) NSArray *kwTerms;
@property (nonatomic, copy) NSArray *authorTerms;
- (BOOL)anyEnabled; // IMP: 0x30f7b8
- (void)setAnyEnabled:(BOOL)arg1; // IMP: 0x30f7bc
- (BOOL)filterAd; // IMP: 0x30f7c0
- (void)setFilterAd:(BOOL)arg1; // IMP: 0x30f7c4
- (BOOL)filterLive; // IMP: 0x30f7c8
- (void)setFilterLive:(BOOL)arg1; // IMP: 0x30f7cc
- (BOOL)filterShopping; // IMP: 0x30f7d0
- (void)setFilterShopping:(BOOL)arg1; // IMP: 0x30f7d4
- (BOOL)filterPhoto; // IMP: 0x30f7d8
- (void)setFilterPhoto:(BOOL)arg1; // IMP: 0x30f7dc
- (BOOL)filterSpecialCard; // IMP: 0x30f7e0
- (void)setFilterSpecialCard:(BOOL)arg1; // IMP: 0x30f7e4
- (BOOL)filterPaid; // IMP: 0x30f7e8
- (void)setFilterPaid:(BOOL)arg1; // IMP: 0x30f7ec
- (NSInteger)minDigg; // IMP: 0x30f7f0
- (void)setMinDigg:(NSInteger)arg1; // IMP: 0x30f7f4
- (NSInteger)maxSec; // IMP: 0x30f7f8
- (void)setMaxSec:(NSInteger)arg1; // IMP: 0x30f7fc
- (id)kwTerms; // IMP: 0x30f800
- (void)setKwTerms:(id)arg1; // IMP: 0x30f804
- (id)authorTerms; // IMP: 0x30f808
- (void)setAuthorTerms:(id)arg1; // IMP: 0x30f80c
@end

// Binary Class Addr: 0x886e70 | Module: DI/Settings | Size: 80 bytes
@interface DIDonateSheetViewController : UIViewController <UITextFieldDelegate> {
@public
    UIView *_dimView; // +0x8 (8B)
    UIView *_cardView; // +0x10 (8B)
    UISegmentedControl *_segCtrl; // +0x18 (8B)
    UIView *_wxContainer; // +0x20 (8B)
    UIImageView *_qrImageView; // +0x28 (8B)
    UIView *_aliContainer; // +0x30 (8B)
    UITextField *_codeField; // +0x38 (8B)
    UITextField *_noteField; // +0x40 (8B)
    UIButton *_submitBtn; // +0x48 (8B)
}
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIView *cardView;
@property (nonatomic, strong) UISegmentedControl *segCtrl;
@property (nonatomic, strong) UIView *wxContainer;
@property (nonatomic, strong) UIImageView *qrImageView;
@property (nonatomic, strong) UIView *aliContainer;
@property (nonatomic, strong) UITextField *codeField;
@property (nonatomic, strong) UITextField *noteField;
@property (nonatomic, strong) UIButton *submitBtn;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x362f00
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x363b00
- (void)segChanged:(id)arg1; // IMP: 0x363b6c
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x363be8
- (void)handleSaveQR:(id)arg1; // IMP: 0x363c00
- (void)saveQRToAlbum; // IMP: 0x363c30
- (void)handleSubmitAlipay; // IMP: 0x363c84
- (void)submitDonationCode:(id)arg1 note:(id)arg2; // IMP: 0x363e20
- (void)dismissSheet; // IMP: 0x363fa4
- (id)dimView; // IMP: 0x364010
- (void)setDimView:(id)arg1; // IMP: 0x36401c
- (id)cardView; // IMP: 0x364048
- (void)setCardView:(id)arg1; // IMP: 0x364054
- (id)segCtrl; // IMP: 0x364080
- (void)setSegCtrl:(id)arg1; // IMP: 0x36408c
- (id)wxContainer; // IMP: 0x3640b8
- (void)setWxContainer:(id)arg1; // IMP: 0x3640c4
- (id)qrImageView; // IMP: 0x3640f0
- (void)setQrImageView:(id)arg1; // IMP: 0x3640fc
- (id)aliContainer; // IMP: 0x364128
- (void)setAliContainer:(id)arg1; // IMP: 0x364134
- (id)codeField; // IMP: 0x364160
- (void)setCodeField:(id)arg1; // IMP: 0x36416c
- (id)noteField; // IMP: 0x364198
- (void)setNoteField:(id)arg1; // IMP: 0x3641a4
- (id)submitBtn; // IMP: 0x3641d0
- (void)setSubmitBtn:(id)arg1; // IMP: 0x3641dc
@end

// Binary Class Addr: 0x886ee8 | Module: DI/Features | Size: 8 bytes
@interface DIBackupDocumentPickerDelegate : NSObject <UIDocumentPickerDelegate> {
@public
}
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)documentPicker:(id)arg1 didPickDocumentsAtURLs:(id)arg2; // IMP: 0x36518c
- (void)documentPickerWasCancelled:(id)arg1; // IMP: 0x365d80
@end

// Binary Class Addr: 0x886f10 | Module: DI/Features | Size: 24 bytes
@interface DIAudioSpectrumButton : UIControl {
@public
    BOOL _animating; // +0x8 (1B)
    NSMutableArray *_bars; // +0x10 (8B)
}
@property (nonatomic, strong) NSMutableArray *bars;
@property (nonatomic) BOOL animating;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x367b54
- (void)layoutSubviews; // IMP: 0x367c30
- (void)setBarColor:(id)arg1; // IMP: 0x367d44
- (void)setPlaying:(BOOL)arg1; // IMP: 0x367dcc
- (id)bars; // IMP: 0x367f48
- (void)setBars:(id)arg1; // IMP: 0x367f54
- (BOOL)animating; // IMP: 0x367f80
- (void)setAnimating:(BOOL)arg1; // IMP: 0x367f8c
@end

// Binary Class Addr: 0x886f60 | Module: DI/Features | Size: 144 bytes
@interface DIUpdateLogViewController : UIViewController {
@public
    BOOL _bgmPlaying; // +0x8 (1B)
    BOOL _pendingBgmAuto; // +0x9 (1B)
    BOOL _pageVisible; // +0xa (1B)
    BOOL _prevNavHidden; // +0xb (1B)
    BOOL _didAlignInitialOffset; // +0xc (1B)
    UIScrollView *_scrollView; // +0x10 (8B)
    UIRefreshControl *_pullRefresh; // +0x18 (8B)
    UIView *_contentBox; // +0x20 (8B)
    UIView *_topBar; // +0x28 (8B)
    TKKSFeatherMistView *_topBarMist; // +0x30 (8B)
    UIButton *_backBtn; // +0x38 (8B)
    UILabel *_titleLbl; // +0x40 (8B)
    DIAudioSpectrumButton *_bgmSpectrumBtn; // +0x48 (8B)
    AVAudioPlayer *_bgmAudioPlayer; // +0x50 (8B)
    AVPlayer *_bgmFallbackPlayer; // +0x58 (8B)
    NSURLSessionDataTask *_bgmDownloadTask; // +0x60 (8B)
    NSString *_currentBgmURL; // +0x68 (8B)
    NSString *_pendingBgmURL; // +0x70 (8B)
    NSString *_pendingDownloadURL; // +0x78 (8B)
    double _lastLayoutWidth; // +0x80 (8B)
    double _lastLayoutTopSafe; // +0x88 (8B)
}
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIRefreshControl *pullRefresh;
@property (nonatomic, strong) UIView *contentBox;
@property (nonatomic, strong) UIView *topBar;
@property (nonatomic, strong) TKKSFeatherMistView *topBarMist;
@property (nonatomic, strong) UIButton *backBtn;
@property (nonatomic, strong) UILabel *titleLbl;
@property (nonatomic, strong) DIAudioSpectrumButton *bgmSpectrumBtn;
@property (nonatomic, strong) AVAudioPlayer *bgmAudioPlayer;
@property (nonatomic, strong) AVPlayer *bgmFallbackPlayer;
@property (nonatomic, strong) NSURLSessionDataTask *bgmDownloadTask;
@property (nonatomic) BOOL bgmPlaying;
@property (nonatomic, copy) NSString *currentBgmURL;
@property (nonatomic, copy) NSString *pendingBgmURL;
@property (nonatomic) BOOL pendingBgmAuto;
@property (nonatomic) BOOL pageVisible;
@property (nonatomic, copy) NSString *pendingDownloadURL;
@property (nonatomic) BOOL prevNavHidden;
@property (nonatomic) double lastLayoutWidth;
@property (nonatomic) double lastLayoutTopSafe;
@property (nonatomic) BOOL didAlignInitialOffset;
- (void)viewDidLoad; // IMP: 0x367fa4
- (id)extractFirstAudioURLFromMeta:(id)arg1; // IMP: 0x3682f8
- (void)primeInstantBgmFromCache; // IMP: 0x368638
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x368714
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x368830
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x3688f0
- (void)viewDidDisappear:(BOOL)arg1; // IMP: 0x368964
- (void)viewDidLayoutSubviews; // IMP: 0x368a38
- (void)handleBack; // IMP: 0x368c9c
- (void)stopBgm; // IMP: 0x368d44
- (void)startBgmIfNeeded:(id)arg1; // IMP: 0x368de8
- (void)toggleBgm; // IMP: 0x3692e8
- (void)updateBgmButtonUI; // IMP: 0x36940c
- (void)fetchLatest; // IMP: 0x3694a4
- (void)renderFromCachedMeta; // IMP: 0x369514
- (id)makeCardWithWidth:(double)arg1 dark:(BOOL)arg2; // IMP: 0x3695cc
- (void)handleOpenDownload; // IMP: 0x3696e8
- (void)handlePlayVideoTap:(id)arg1; // IMP: 0x369770
- (void)handlePlayAudioBlockTap:(id)arg1; // IMP: 0x369848
- (void)renderWithMeta:(id)arg1; // IMP: 0x3698d0
- (id)scrollView; // IMP: 0x36b1d0
- (void)setScrollView:(id)arg1; // IMP: 0x36b1dc
- (id)pullRefresh; // IMP: 0x36b208
- (void)setPullRefresh:(id)arg1; // IMP: 0x36b214
- (id)contentBox; // IMP: 0x36b240
- (void)setContentBox:(id)arg1; // IMP: 0x36b24c
- (id)topBar; // IMP: 0x36b278
- (void)setTopBar:(id)arg1; // IMP: 0x36b284
- (id)topBarMist; // IMP: 0x36b2b0
- (void)setTopBarMist:(id)arg1; // IMP: 0x36b2bc
- (id)backBtn; // IMP: 0x36b2e8
- (void)setBackBtn:(id)arg1; // IMP: 0x36b2f4
- (id)titleLbl; // IMP: 0x36b320
- (void)setTitleLbl:(id)arg1; // IMP: 0x36b32c
- (id)bgmSpectrumBtn; // IMP: 0x36b358
- (void)setBgmSpectrumBtn:(id)arg1; // IMP: 0x36b364
- (id)bgmAudioPlayer; // IMP: 0x36b390
- (void)setBgmAudioPlayer:(id)arg1; // IMP: 0x36b39c
- (id)bgmFallbackPlayer; // IMP: 0x36b3c8
- (void)setBgmFallbackPlayer:(id)arg1; // IMP: 0x36b3d4
- (id)bgmDownloadTask; // IMP: 0x36b400
- (void)setBgmDownloadTask:(id)arg1; // IMP: 0x36b40c
- (BOOL)bgmPlaying; // IMP: 0x36b438
- (void)setBgmPlaying:(BOOL)arg1; // IMP: 0x36b444
- (id)currentBgmURL; // IMP: 0x36b450
- (void)setCurrentBgmURL:(id)arg1; // IMP: 0x36b45c
- (id)pendingBgmURL; // IMP: 0x36b468
- (void)setPendingBgmURL:(id)arg1; // IMP: 0x36b474
- (BOOL)pendingBgmAuto; // IMP: 0x36b480
- (void)setPendingBgmAuto:(BOOL)arg1; // IMP: 0x36b48c
- (BOOL)pageVisible; // IMP: 0x36b498
- (void)setPageVisible:(BOOL)arg1; // IMP: 0x36b4a4
- (id)pendingDownloadURL; // IMP: 0x36b4b0
- (void)setPendingDownloadURL:(id)arg1; // IMP: 0x36b4bc
- (BOOL)prevNavHidden; // IMP: 0x36b4c8
- (void)setPrevNavHidden:(BOOL)arg1; // IMP: 0x36b4d4
- (double)lastLayoutWidth; // IMP: 0x36b4e0
- (void)setLastLayoutWidth:(double)arg1; // IMP: 0x36b4ec
- (double)lastLayoutTopSafe; // IMP: 0x36b4f8
- (void)setLastLayoutTopSafe:(double)arg1; // IMP: 0x36b504
- (BOOL)didAlignInitialOffset; // IMP: 0x36b510
- (void)setDidAlignInitialOffset:(BOOL)arg1; // IMP: 0x36b51c
@end

// Binary Class Addr: 0x886fb0 | Module: DI/Features | Size: 56 bytes
@interface DIDisclaimerViewController : UIViewController {
@public
    BOOL _prevNavHidden; // +0x8 (1B)
    BOOL _didAlignInitialTop; // +0x9 (1B)
    UIScrollView *_scrollView; // +0x10 (8B)
    UIView *_contentBox; // +0x18 (8B)
    UIView *_topBar; // +0x20 (8B)
    UIButton *_backBtn; // +0x28 (8B)
    UILabel *_titleLbl; // +0x30 (8B)
}
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIView *contentBox;
@property (nonatomic, strong) UIView *topBar;
@property (nonatomic, strong) UIButton *backBtn;
@property (nonatomic, strong) UILabel *titleLbl;
@property (nonatomic) BOOL prevNavHidden;
@property (nonatomic) BOOL didAlignInitialTop;
- (NSInteger)preferredStatusBarStyle; // IMP: 0x36e768
- (void)viewDidLoad; // IMP: 0x36e76c
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x36e9b4
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x36ea34
- (void)viewDidLayoutSubviews; // IMP: 0x36eaa0
- (void)handleBack; // IMP: 0x36ec90
- (id)makeCard:(double)arg1 dark:(BOOL)arg2; // IMP: 0x36ed28
- (void)buildContent; // IMP: 0x36ee44
- (id)scrollView; // IMP: 0x36f984
- (void)setScrollView:(id)arg1; // IMP: 0x36f990
- (id)contentBox; // IMP: 0x36f9bc
- (void)setContentBox:(id)arg1; // IMP: 0x36f9c8
- (id)topBar; // IMP: 0x36f9f4
- (void)setTopBar:(id)arg1; // IMP: 0x36fa00
- (id)backBtn; // IMP: 0x36fa2c
- (void)setBackBtn:(id)arg1; // IMP: 0x36fa38
- (id)titleLbl; // IMP: 0x36fa64
- (void)setTitleLbl:(id)arg1; // IMP: 0x36fa70
- (BOOL)prevNavHidden; // IMP: 0x36fa9c
- (void)setPrevNavHidden:(BOOL)arg1; // IMP: 0x36faa8
- (BOOL)didAlignInitialTop; // IMP: 0x36fab4
- (void)setDidAlignInitialTop:(BOOL)arg1; // IMP: 0x36fac0
@end

// Binary Class Addr: 0x887000 | Module: DI/Features | Size: 40 bytes
@interface DIDiagFloatingPill : UIView {
@public
    UILabel *_lbl; // +0x8 (8B)
    CADisplayLink *_link; // +0x10 (8B)
    double _lastTick; // +0x18 (8B)
    NSInteger _frames; // +0x20 (8B)
}
@property (nonatomic, strong) UILabel *lbl;
@property (nonatomic, strong) CADisplayLink *link;
@property (nonatomic) double lastTick;
@property (nonatomic) NSInteger frames;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x372850
- (void)dealloc; // IMP: 0x372a88
- (void)onTick:(id)arg1; // IMP: 0x372ac8
- (void)handleTap; // IMP: 0x372c90
- (void)handlePan:(id)arg1; // IMP: 0x372cf8
- (id)lbl; // IMP: 0x372df4
- (void)setLbl:(id)arg1; // IMP: 0x372e00
- (id)link; // IMP: 0x372e2c
- (void)setLink:(id)arg1; // IMP: 0x372e38
- (double)lastTick; // IMP: 0x372e64
- (void)setLastTick:(double)arg1; // IMP: 0x372e70
- (NSInteger)frames; // IMP: 0x372e7c
- (void)setFrames:(NSInteger)arg1; // IMP: 0x372e88
@end

// Binary Class Addr: 0x887078 | Module: DI/RuntimeAndDiag | Size: 104 bytes
@interface DIWrenchCaptureContext : NSObject {
@public
    NSDictionary *_metadata; // +0x8 (8B)
    NSArray *_windowsJSON; // +0x10 (8B)
    NSArray *_viewTreeJSON; // +0x18 (8B)
    NSString *_viewTreeText; // +0x20 (8B)
    NSDictionary *_selectedViewJSON; // +0x28 (8B)
    NSString *_viewControllersText; // +0x30 (8B)
    NSArray *_layersJSON; // +0x38 (8B)
    NSData *_screenshotPNG; // +0x40 (8B)
    NSArray *_pageClassNames; // +0x48 (8B)
    NSDictionary *_dyinsDiagnosticsJSON; // +0x50 (8B)
    NSString *_dyinsProbesText; // +0x58 (8B)
    NSString *_captureTag; // +0x60 (8B)
}
@property (nonatomic, copy) NSDictionary *metadata;
@property (nonatomic, copy) NSArray *windowsJSON;
@property (nonatomic, copy) NSArray *viewTreeJSON;
@property (nonatomic, copy) NSString *viewTreeText;
@property (nonatomic, copy) NSDictionary *selectedViewJSON;
@property (nonatomic, copy) NSString *viewControllersText;
@property (nonatomic, copy) NSArray *layersJSON;
@property (nonatomic, copy) NSData *screenshotPNG;
@property (nonatomic, copy) NSArray *pageClassNames;
@property (nonatomic, copy) NSDictionary *dyinsDiagnosticsJSON;
@property (nonatomic, copy) NSString *dyinsProbesText;
@property (nonatomic, copy) NSString *captureTag;
- (id)metadata; // IMP: 0x3756d8
- (void)setMetadata:(id)arg1; // IMP: 0x3756dc
- (id)windowsJSON; // IMP: 0x3756e0
- (void)setWindowsJSON:(id)arg1; // IMP: 0x3756e4
- (id)viewTreeJSON; // IMP: 0x3756e8
- (void)setViewTreeJSON:(id)arg1; // IMP: 0x3756ec
- (id)viewTreeText; // IMP: 0x3756f0
- (void)setViewTreeText:(id)arg1; // IMP: 0x3756f4
- (id)selectedViewJSON; // IMP: 0x3756f8
- (void)setSelectedViewJSON:(id)arg1; // IMP: 0x3756fc
- (id)viewControllersText; // IMP: 0x375700
- (void)setViewControllersText:(id)arg1; // IMP: 0x375704
- (id)layersJSON; // IMP: 0x375708
- (void)setLayersJSON:(id)arg1; // IMP: 0x37570c
- (id)screenshotPNG; // IMP: 0x375710
- (void)setScreenshotPNG:(id)arg1; // IMP: 0x375714
- (id)pageClassNames; // IMP: 0x375718
- (void)setPageClassNames:(id)arg1; // IMP: 0x37571c
- (id)dyinsDiagnosticsJSON; // IMP: 0x375720
- (void)setDyinsDiagnosticsJSON:(id)arg1; // IMP: 0x375724
- (id)dyinsProbesText; // IMP: 0x375728
- (void)setDyinsProbesText:(id)arg1; // IMP: 0x37572c
- (id)captureTag; // IMP: 0x375730
- (void)setCaptureTag:(id)arg1; // IMP: 0x375734
@end

// Binary Class Addr: 0x8870a0 | Module: DI/RuntimeAndDiag | Size: 8 bytes
@interface DIAuthorWrenchOverlayView : UIView {
@public
}
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x375780
@end

// Binary Class Addr: 0x8870f0 | Module: DI/RuntimeAndDiag | Size: 56 bytes
@interface DIAuthorWrenchViewController : UIViewController {
@public
    BOOL _didPlaceBtn; // +0x8 (1B)
    BOOL _pickingElement; // +0x9 (1B)
    BOOL _exportBusy; // +0xa (1B)
    UIButton *_wrenchBtn; // +0x10 (8B)
    UILabel *_countdownLbl; // +0x18 (8B)
    UIView *_pickShieldView; // +0x20 (8B)
    UILabel *_pickBannerLbl; // +0x28 (8B)
    UIView *_pickHighlightBox; // +0x30 (8B)
}
@property (nonatomic, strong) UIButton *wrenchBtn;
@property (nonatomic, strong) UILabel *countdownLbl;
@property (nonatomic, strong) UIView *pickShieldView;
@property (nonatomic, strong) UILabel *pickBannerLbl;
@property (nonatomic, strong) UIView *pickHighlightBox;
@property (nonatomic) BOOL didPlaceBtn;
@property (nonatomic) BOOL pickingElement;
@property (nonatomic) BOOL exportBusy;
- (BOOL)capturesFullScreenTouches; // IMP: 0x3757cc
- (void)loadView; // IMP: 0x375810
- (void)viewDidLoad; // IMP: 0x3758b4
- (void)viewDidLayoutSubviews; // IMP: 0x375dec
- (void)clampWrenchButton; // IMP: 0x375f1c
- (void)handleWrenchPan:(id)arg1; // IMP: 0x376028
- (void)exitPickMode; // IMP: 0x3760f0
- (void)handlePickTap:(id)arg1; // IMP: 0x37613c
- (void)handleWrenchTap; // IMP: 0x376214
- (void)startDelayedCaptureSeconds:(NSInteger)arg1; // IMP: 0x3764c4
- (void)startExportSelectedView:(id)arg1 tapPoint:(CGPoint)arg2 tag:(id)arg3; // IMP: 0x376648
- (id)wrenchBtn; // IMP: 0x376724
- (void)setWrenchBtn:(id)arg1; // IMP: 0x376730
- (id)countdownLbl; // IMP: 0x37675c
- (void)setCountdownLbl:(id)arg1; // IMP: 0x376768
- (id)pickShieldView; // IMP: 0x376794
- (void)setPickShieldView:(id)arg1; // IMP: 0x3767a0
- (id)pickBannerLbl; // IMP: 0x3767cc
- (void)setPickBannerLbl:(id)arg1; // IMP: 0x3767d8
- (id)pickHighlightBox; // IMP: 0x376804
- (void)setPickHighlightBox:(id)arg1; // IMP: 0x376810
- (BOOL)didPlaceBtn; // IMP: 0x37683c
- (void)setDidPlaceBtn:(BOOL)arg1; // IMP: 0x376848
- (BOOL)pickingElement; // IMP: 0x376854
- (void)setPickingElement:(BOOL)arg1; // IMP: 0x376860
- (BOOL)exportBusy; // IMP: 0x37686c
- (void)setExportBusy:(BOOL)arg1; // IMP: 0x376878
@end

// Binary Class Addr: 0x887118 | Module: DI/RuntimeAndDiag | Size: 8 bytes
@interface DIAuthorWrenchWindow : UIWindow {
@public
}
- (BOOL)canBecomeKeyWindow; // IMP: 0x380534
- (BOOL)pointInside:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x380570
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x38065c
@end

// Binary Class Addr: 0x8871b8 | Module: DI/Features | Size: 56 bytes
@interface DIFeedbackAttachment : NSObject {
@public
    NSString *_kind; // +0x8 (8B)
    NSString *_filePath; // +0x10 (8B)
    NSString *_origName; // +0x18 (8B)
    NSUInteger _fileSize; // +0x20 (8B)
    UIImage *_thumb; // +0x28 (8B)
    NSDictionary *_uploadedMeta; // +0x30 (8B)
}
@property (nonatomic, copy) NSString *kind;
@property (nonatomic, copy) NSString *filePath;
@property (nonatomic, copy) NSString *origName;
@property (nonatomic) NSUInteger fileSize;
@property (nonatomic, strong) UIImage *thumb;
@property (nonatomic, copy) NSDictionary *uploadedMeta;
- (id)kind; // IMP: 0x386744
- (void)setKind:(id)arg1; // IMP: 0x386748
- (id)filePath; // IMP: 0x38674c
- (void)setFilePath:(id)arg1; // IMP: 0x386750
- (id)origName; // IMP: 0x386754
- (void)setOrigName:(id)arg1; // IMP: 0x386758
- (NSUInteger)fileSize; // IMP: 0x38675c
- (void)setFileSize:(NSUInteger)arg1; // IMP: 0x386760
- (id)thumb; // IMP: 0x386764
- (void)setThumb:(id)arg1; // IMP: 0x386768
- (id)uploadedMeta; // IMP: 0x386784
- (void)setUploadedMeta:(id)arg1; // IMP: 0x386788
@end

// Binary Class Addr: 0x8871e0 | Module: DI/Features | Size: 160 bytes
@interface DIBugFeedbackViewController : UIViewController <UITextViewDelegate, UITextFieldDelegate, PHPickerViewControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate, UIDocumentPickerDelegate> {
@public
    BOOL _suggestionMode; // +0x8 (1B)
    BOOL _submitting; // +0x9 (1B)
    UIScrollView *_scrollView; // +0x10 (8B)
    UIToolbar *_keyboardToolbar; // +0x18 (8B)
    UITextField *_ideaTitleField; // +0x20 (8B)
    UITextField *_modelField; // +0x28 (8B)
    UITextField *_iosField; // +0x30 (8B)
    UITextField *_contactField; // +0x38 (8B)
    UITextView *_descTextView; // +0x40 (8B)
    UILabel *_placeholderLabel; // +0x48 (8B)
    UILabel *_attachTitleLabel; // +0x50 (8B)
    UIButton *_addMediaBtn; // +0x58 (8B)
    UIButton *_addFileBtn; // +0x60 (8B)
    UIView *_crashLogTipCard; // +0x68 (8B)
    UIView *_attachmentsContainer; // +0x70 (8B)
    UILabel *_tipLabel; // +0x78 (8B)
    UIButton *_submitBtn; // +0x80 (8B)
    UIView *_historyContainer; // +0x88 (8B)
    double _attachListTopY; // +0x90 (8B)
    NSMutableArray *_attachments; // +0x98 (8B)
}
@property (nonatomic) BOOL suggestionMode;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIToolbar *keyboardToolbar;
@property (nonatomic, strong) UITextField *ideaTitleField;
@property (nonatomic, strong) UITextField *modelField;
@property (nonatomic, strong) UITextField *iosField;
@property (nonatomic, strong) UITextField *contactField;
@property (nonatomic, strong) UITextView *descTextView;
@property (nonatomic, strong) UILabel *placeholderLabel;
@property (nonatomic, strong) UILabel *attachTitleLabel;
@property (nonatomic, strong) UIButton *addMediaBtn;
@property (nonatomic, strong) UIButton *addFileBtn;
@property (nonatomic, strong) UIView *crashLogTipCard;
@property (nonatomic, strong) UIView *attachmentsContainer;
@property (nonatomic, strong) UILabel *tipLabel;
@property (nonatomic, strong) UIButton *submitBtn;
@property (nonatomic, strong) UIView *historyContainer;
@property (nonatomic) double attachListTopY;
@property (nonatomic) BOOL submitting;
@property (nonatomic, strong) NSMutableArray *attachments;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)dealloc; // IMP: 0x3867b4
- (void)di_cleanupAttachmentFiles; // IMP: 0x38680c
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x3868d0
- (void)viewDidLoad; // IMP: 0x386954
- (id)di_makeOutlineButtonWithTitle:(id)arg1 symbol:(id)arg2; // IMP: 0x387944
- (void)di_pickMedia; // IMP: 0x387af0
- (void)di_pickFiles; // IMP: 0x387c64
- (void)di_appendAttachment:(id)arg1; // IMP: 0x387d60
- (void)di_importImage:(id)arg1 suggestedName:(id)arg2; // IMP: 0x387e84
- (void)di_importFileURL:(id)arg1 forceKind:(id)arg2; // IMP: 0x387efc
- (void)picker:(id)arg1 didFinishPicking:(id)arg2; // IMP: 0x3882c8
- (void)imagePickerController:(id)arg1 didFinishPickingMediaWithInfo:(id)arg2; // IMP: 0x3885e4
- (void)imagePickerControllerDidCancel:(id)arg1; // IMP: 0x388674
- (void)documentPicker:(id)arg1 didPickDocumentsAtURLs:(id)arg2; // IMP: 0x38867c
- (void)di_removeAttachmentAt:(id)arg1; // IMP: 0x388718
- (void)di_reloadAttachmentsAndLayout; // IMP: 0x388808
- (id)di_historyKey; // IMP: 0x388fa0
- (void)di_reloadHistoryUI; // IMP: 0x388fd0
- (void)di_deleteHistoryAt:(id)arg1; // IMP: 0x3898fc
- (void)di_clearAllHistory; // IMP: 0x3899bc
- (id)di_addFieldWithLabel:(id)arg1 placeholder:(id)arg2 initialValue:(id)arg3 topY:(double *)arg4 width:(double)arg5 pad:(double)arg6; // IMP: 0x389aac
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x389cbc
- (void)di_keyboardWillChange:(id)arg1; // IMP: 0x389cd4
- (void)di_keyboardWillHide:(id)arg1; // IMP: 0x389dd8
- (void)textViewDidChange:(id)arg1; // IMP: 0x389e60
- (void)di_endEdit; // IMP: 0x389eb0
- (void)di_close; // IMP: 0x389f08
- (void)di_setSubmitting:(BOOL)arg1 title:(id)arg2; // IMP: 0x389f28
- (void)di_uploadAttachmentAtIndex:(NSUInteger)arg1 deviceID:(id)arg2 collected:(id)arg3 completion:(id /* block */)arg4; // IMP: 0x389fc4
- (void)di_submit; // IMP: 0x38a2e0
- (BOOL)suggestionMode; // IMP: 0x38a680
- (void)setSuggestionMode:(BOOL)arg1; // IMP: 0x38a68c
- (id)scrollView; // IMP: 0x38a698
- (void)setScrollView:(id)arg1; // IMP: 0x38a6a4
- (id)keyboardToolbar; // IMP: 0x38a6d0
- (void)setKeyboardToolbar:(id)arg1; // IMP: 0x38a6dc
- (id)ideaTitleField; // IMP: 0x38a708
- (void)setIdeaTitleField:(id)arg1; // IMP: 0x38a714
- (id)modelField; // IMP: 0x38a740
- (void)setModelField:(id)arg1; // IMP: 0x38a74c
- (id)iosField; // IMP: 0x38a778
- (void)setIosField:(id)arg1; // IMP: 0x38a784
- (id)contactField; // IMP: 0x38a7b0
- (void)setContactField:(id)arg1; // IMP: 0x38a7bc
- (id)descTextView; // IMP: 0x38a7e8
- (void)setDescTextView:(id)arg1; // IMP: 0x38a7f4
- (id)placeholderLabel; // IMP: 0x38a820
- (void)setPlaceholderLabel:(id)arg1; // IMP: 0x38a82c
- (id)attachTitleLabel; // IMP: 0x38a858
- (void)setAttachTitleLabel:(id)arg1; // IMP: 0x38a864
- (id)addMediaBtn; // IMP: 0x38a890
- (void)setAddMediaBtn:(id)arg1; // IMP: 0x38a89c
- (id)addFileBtn; // IMP: 0x38a8c8
- (void)setAddFileBtn:(id)arg1; // IMP: 0x38a8d4
- (id)crashLogTipCard; // IMP: 0x38a900
- (void)setCrashLogTipCard:(id)arg1; // IMP: 0x38a90c
- (id)attachmentsContainer; // IMP: 0x38a938
- (void)setAttachmentsContainer:(id)arg1; // IMP: 0x38a944
- (id)tipLabel; // IMP: 0x38a970
- (void)setTipLabel:(id)arg1; // IMP: 0x38a97c
- (id)submitBtn; // IMP: 0x38a9a8
- (void)setSubmitBtn:(id)arg1; // IMP: 0x38a9b4
- (id)historyContainer; // IMP: 0x38a9e0
- (void)setHistoryContainer:(id)arg1; // IMP: 0x38a9ec
- (double)attachListTopY; // IMP: 0x38aa18
- (void)setAttachListTopY:(double)arg1; // IMP: 0x38aa24
- (BOOL)submitting; // IMP: 0x38aa30
- (void)setSubmitting:(BOOL)arg1; // IMP: 0x38aa3c
- (id)attachments; // IMP: 0x38aa48
- (void)setAttachments:(id)arg1; // IMP: 0x38aa54
@end

// Binary Class Addr: 0x887258 | Module: DI/Settings | Size: 24 bytes
@interface DICustomColorPickerRelay : NSObject <UIColorPickerViewControllerDelegate> {
@public
    BOOL _onceOnly; // +0x8 (1B)
    BOOL _fired; // +0x9 (1B)
    id /* block */ _onPick; // +0x10 (8B)
}
@property (nonatomic, copy) id /* block */ onPick;
@property (nonatomic) BOOL onceOnly;
@property (nonatomic) BOOL fired;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)fire:(id)arg1; // IMP: 0x38d2d8
- (void)colorPickerViewControllerDidFinish:(id)arg1; // IMP: 0x38d350
- (void)colorPickerViewController:(id)arg1 didSelectColor:(id)arg2 continuously:(BOOL)arg3; // IMP: 0x38d380
- (id /* block */)onPick; // IMP: 0x38d390
- (void)setOnPick:(id /* block */)arg1; // IMP: 0x38d394
- (BOOL)onceOnly; // IMP: 0x38d398
- (void)setOnceOnly:(BOOL)arg1; // IMP: 0x38d39c
- (BOOL)fired; // IMP: 0x38d3a0
- (void)setFired:(BOOL)arg1; // IMP: 0x38d3a4
@end

// Binary Class Addr: 0x8872a8 | Module: DI/RuntimeAndDiag | Size: 56 bytes
@interface DIPendingHookRecord : NSObject {
@public
    BOOL _isAddMethod; // +0x8 (1B)
    Class _cls; // +0x10 (8B)
    SEL _sel; // +0x18 (8B)
    void * *_newIMP; // +0x20 (8B)
    void * **_origIMP; // +0x28 (8B)
    NSString *_types; // +0x30 (8B)
}
@property (nonatomic) BOOL isAddMethod;
@property (nonatomic) Class cls;
@property (nonatomic) SEL sel;
@property (nonatomic, assign) void * *newIMP;
@property (nonatomic, assign) void * **origIMP;
@property (nonatomic, copy) NSString *types;
- (BOOL)isAddMethod; // IMP: 0x395218
- (void)setIsAddMethod:(BOOL)arg1; // IMP: 0x39521c
- (Class)cls; // IMP: 0x395220
- (void)setCls:(Class)arg1; // IMP: 0x395224
- (SEL)sel; // IMP: 0x395228
- (void)setSel:(SEL)arg1; // IMP: 0x39522c
- (void * *)newIMP; // IMP: 0x395230
- (void)setNewIMP:(void * *)arg1; // IMP: 0x395234
- (void * **)origIMP; // IMP: 0x395238
- (void)setOrigIMP:(void * **)arg1; // IMP: 0x39523c
- (id)types; // IMP: 0x395240
- (void)setTypes:(id)arg1; // IMP: 0x395244
@end

// Binary Class Addr: 0x887578 | Module: DI/RuntimeAndDiag | Size: 9 bytes
@interface DIWorkDataWindow : UIWindow {
@public
    BOOL _allowKeyInput; // +0x8 (1B)
}
@property (nonatomic) BOOL allowKeyInput;
- (BOOL)canBecomeKeyWindow; // IMP: 0x3a8d34
- (BOOL)allowKeyInput; // IMP: 0x3a8d38
- (void)setAllowKeyInput:(BOOL)arg1; // IMP: 0x3a8d44
@end

// Binary Class Addr: 0x8875a0 | Module: DI/RuntimeAndDiag | Size: 80 bytes
@interface DIWorkDataAPIConfigVC : UIViewController <UITextFieldDelegate, UIGestureRecognizerDelegate> {
@public
    UIWindowScene *_targetScene; // +0x8 (8B)
    UIWindow *_previousKeyWindow; // +0x10 (8B)
    id /* block */ _onSaved; // +0x18 (8B)
    UIView *_dimView; // +0x20 (8B)
    UIVisualEffectView *_cardGlass; // +0x28 (8B)
    UIView *_cardHost; // +0x30 (8B)
    UITextField *_keyField; // +0x38 (8B)
    UITextField *_urlField; // +0x40 (8B)
    double _keyboardLift; // +0x48 (8B)
}
@property (nonatomic, weak) UIWindowScene *targetScene;
@property (nonatomic, weak) UIWindow *previousKeyWindow;
@property (nonatomic, copy) id /* block */ onSaved;
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIVisualEffectView *cardGlass;
@property (nonatomic, strong) UIView *cardHost;
@property (nonatomic, strong) UITextField *keyField;
@property (nonatomic, strong) UITextField *urlField;
@property (nonatomic) double keyboardLift;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x3a8d50
- (void)dealloc; // IMP: 0x3a8ff4
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x3a9044
- (void)handleDimTap:(id)arg1; // IMP: 0x3a9088
- (void)onKeyboardChange:(id)arg1; // IMP: 0x3a910c
- (void)onKeyboardHide:(id)arg1; // IMP: 0x3a91c8
- (void)buildContent; // IMP: 0x3a920c
- (void)applyThemeGlassWithSize:(CGSize)arg1; // IMP: 0x3a9f40
- (void)layoutCard; // IMP: 0x3aa140
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x3aa20c
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x3aa2ac
- (void)handleOpenTikHub; // IMP: 0x3aa310
- (void)handleSaveAndQuery; // IMP: 0x3aa368
- (void)handleClearConfig; // IMP: 0x3aa544
- (void)handleCancel; // IMP: 0x3aa650
- (void)dismissWithSaved:(BOOL)arg1; // IMP: 0x3aa684
- (id)targetScene; // IMP: 0x3aa758
- (void)setTargetScene:(id)arg1; // IMP: 0x3aa774
- (id)previousKeyWindow; // IMP: 0x3aa784
- (void)setPreviousKeyWindow:(id)arg1; // IMP: 0x3aa7a0
- (id /* block */)onSaved; // IMP: 0x3aa7b0
- (void)setOnSaved:(id /* block */)arg1; // IMP: 0x3aa7bc
- (id)dimView; // IMP: 0x3aa7c8
- (void)setDimView:(id)arg1; // IMP: 0x3aa7d4
- (id)cardGlass; // IMP: 0x3aa800
- (void)setCardGlass:(id)arg1; // IMP: 0x3aa80c
- (id)cardHost; // IMP: 0x3aa838
- (void)setCardHost:(id)arg1; // IMP: 0x3aa844
- (id)keyField; // IMP: 0x3aa870
- (void)setKeyField:(id)arg1; // IMP: 0x3aa87c
- (id)urlField; // IMP: 0x3aa8a8
- (void)setUrlField:(id)arg1; // IMP: 0x3aa8b4
- (double)keyboardLift; // IMP: 0x3aa8e0
- (void)setKeyboardLift:(double)arg1; // IMP: 0x3aa8ec
@end

// Binary Class Addr: 0x8875f0 | Module: DI/RuntimeAndDiag | Size: 320 bytes
@interface DIWorkDataPanelVC : UIViewController <UIGestureRecognizerDelegate> {
@public
    BOOL _queryingRemote; // +0x8 (1B)
    BOOL _remoteFailed; // +0x9 (1B)
    BOOL _skipInitialRemoteQuery; // +0xa (1B)
    UIWindowScene *_targetScene; // +0x10 (8B)
    id _aweme; // +0x18 (8B)
    NSString *_awemeID; // +0x20 (8B)
    NSString *_workTypeTag; // +0x28 (8B)
    NSString *_nickname; // +0x30 (8B)
    NSString *_douyinID; // +0x38 (8B)
    NSString *_uid; // +0x40 (8B)
    NSString *_secUID; // +0x48 (8B)
    NSString *_avatarURL; // +0x50 (8B)
    UIImage *_loadedAvatarImage; // +0x58 (8B)
    NSString *_fetchTime; // +0x60 (8B)
    NSString *_descText; // +0x68 (8B)
    NSString *_ipLocation; // +0x70 (8B)
    NSString *_publishTime; // +0x78 (8B)
    NSString *_workLink; // +0x80 (8B)
    NSInteger _playCount; // +0x88 (8B)
    NSInteger _diggCount; // +0x90 (8B)
    NSInteger _commentCount; // +0x98 (8B)
    NSInteger _collectCount; // +0xa0 (8B)
    NSInteger _shareCount; // +0xa8 (8B)
    NSInteger _downloadCount; // +0xb0 (8B)
    UIView *_dimView; // +0xb8 (8B)
    UIVisualEffectView *_cardGlass; // +0xc0 (8B)
    UIView *_topBar; // +0xc8 (8B)
    UIButton *_closeBtn; // +0xd0 (8B)
    UIButton *_downloadBtn; // +0xd8 (8B)
    UIButton *_infoCopyBtn; // +0xe0 (8B)
    UIScrollView *_scrollView; // +0xe8 (8B)
    UIView *_scrollContent; // +0xf0 (8B)
    UIImageView *_avatarIV; // +0xf8 (8B)
    UILabel *_playValLbl; // +0x100 (8B)
    UILabel *_playSubLbl; // +0x108 (8B)
    UILabel *_diggValLbl; // +0x110 (8B)
    UILabel *_commValLbl; // +0x118 (8B)
    UILabel *_collValLbl; // +0x120 (8B)
    UILabel *_shareValLbl; // +0x128 (8B)
    UILabel *_downValLbl; // +0x130 (8B)
    UIButton *_bottomConfigBtn; // +0x138 (8B)
}
@property (nonatomic, weak) UIWindowScene *targetScene;
@property (nonatomic, strong) id aweme;
@property (nonatomic, copy) NSString *awemeID;
@property (nonatomic, copy) NSString *workTypeTag;
@property (nonatomic, copy) NSString *nickname;
@property (nonatomic, copy) NSString *douyinID;
@property (nonatomic, copy) NSString *uid;
@property (nonatomic, copy) NSString *secUID;
@property (nonatomic, copy) NSString *avatarURL;
@property (nonatomic, strong) UIImage *loadedAvatarImage;
@property (nonatomic, copy) NSString *fetchTime;
@property (nonatomic, copy) NSString *descText;
@property (nonatomic, copy) NSString *ipLocation;
@property (nonatomic, copy) NSString *publishTime;
@property (nonatomic, copy) NSString *workLink;
@property (nonatomic) NSInteger playCount;
@property (nonatomic) NSInteger diggCount;
@property (nonatomic) NSInteger commentCount;
@property (nonatomic) NSInteger collectCount;
@property (nonatomic) NSInteger shareCount;
@property (nonatomic) NSInteger downloadCount;
@property (nonatomic) BOOL queryingRemote;
@property (nonatomic) BOOL remoteFailed;
@property (nonatomic) BOOL skipInitialRemoteQuery;
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIVisualEffectView *cardGlass;
@property (nonatomic, strong) UIView *topBar;
@property (nonatomic, strong) UIButton *closeBtn;
@property (nonatomic, strong) UIButton *downloadBtn;
@property (nonatomic, strong) UIButton *infoCopyBtn;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIView *scrollContent;
@property (nonatomic, strong) UIImageView *avatarIV;
@property (nonatomic, strong) UILabel *playValLbl;
@property (nonatomic, strong) UILabel *playSubLbl;
@property (nonatomic, strong) UILabel *diggValLbl;
@property (nonatomic, strong) UILabel *commValLbl;
@property (nonatomic, strong) UILabel *collValLbl;
@property (nonatomic, strong) UILabel *shareValLbl;
@property (nonatomic, strong) UILabel *downValLbl;
@property (nonatomic, strong) UIButton *bottomConfigBtn;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x3ab018
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x3ab4c8
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x3ab50c
- (void)loadAvatarAsync; // IMP: 0x3ab5a4
- (void)rebuildCardUI; // IMP: 0x3ab6a8
- (void)refreshBottomConfigButtonTitle; // IMP: 0x3ad6a0
- (void)refreshStatGridValues; // IMP: 0x3ad6f0
- (void)queryRemotePlayCountIfConfiguredWithTopPrompt:(BOOL)arg1; // IMP: 0x3ad978
- (void)handleOpenAPIConfig; // IMP: 0x3adcb0
- (void)handlePlayCellTap; // IMP: 0x3add28
- (void)handleStatCellTap:(id)arg1; // IMP: 0x3addac
- (void)handleCopyTaggedBtn:(id)arg1; // IMP: 0x3adf78
- (void)handleCopyWorkLink; // IMP: 0x3ae000
- (void)handleCopyAllInfo; // IMP: 0x3ae050
- (void)handleSaveAvatar; // IMP: 0x3ae2d4
- (void)handleDownloadOriginal; // IMP: 0x3ae430
- (void)handleDismiss; // IMP: 0x3ae57c
- (id)targetScene; // IMP: 0x3ae5cc
- (void)setTargetScene:(id)arg1; // IMP: 0x3ae5e8
- (id)aweme; // IMP: 0x3ae5f8
- (void)setAweme:(id)arg1; // IMP: 0x3ae604
- (id)awemeID; // IMP: 0x3ae630
- (void)setAwemeID:(id)arg1; // IMP: 0x3ae63c
- (id)workTypeTag; // IMP: 0x3ae648
- (void)setWorkTypeTag:(id)arg1; // IMP: 0x3ae654
- (id)nickname; // IMP: 0x3ae660
- (void)setNickname:(id)arg1; // IMP: 0x3ae66c
- (id)douyinID; // IMP: 0x3ae678
- (void)setDouyinID:(id)arg1; // IMP: 0x3ae684
- (id)uid; // IMP: 0x3ae690
- (void)setUid:(id)arg1; // IMP: 0x3ae69c
- (id)secUID; // IMP: 0x3ae6a8
- (void)setSecUID:(id)arg1; // IMP: 0x3ae6b4
- (id)avatarURL; // IMP: 0x3ae6c0
- (void)setAvatarURL:(id)arg1; // IMP: 0x3ae6cc
- (id)loadedAvatarImage; // IMP: 0x3ae6d8
- (void)setLoadedAvatarImage:(id)arg1; // IMP: 0x3ae6e4
- (id)fetchTime; // IMP: 0x3ae710
- (void)setFetchTime:(id)arg1; // IMP: 0x3ae71c
- (id)descText; // IMP: 0x3ae728
- (void)setDescText:(id)arg1; // IMP: 0x3ae734
- (id)ipLocation; // IMP: 0x3ae740
- (void)setIpLocation:(id)arg1; // IMP: 0x3ae74c
- (id)publishTime; // IMP: 0x3ae758
- (void)setPublishTime:(id)arg1; // IMP: 0x3ae764
- (id)workLink; // IMP: 0x3ae770
- (void)setWorkLink:(id)arg1; // IMP: 0x3ae77c
- (NSInteger)playCount; // IMP: 0x3ae788
- (void)setPlayCount:(NSInteger)arg1; // IMP: 0x3ae794
- (NSInteger)diggCount; // IMP: 0x3ae7a0
- (void)setDiggCount:(NSInteger)arg1; // IMP: 0x3ae7ac
- (NSInteger)commentCount; // IMP: 0x3ae7b8
- (void)setCommentCount:(NSInteger)arg1; // IMP: 0x3ae7c4
- (NSInteger)collectCount; // IMP: 0x3ae7d0
- (void)setCollectCount:(NSInteger)arg1; // IMP: 0x3ae7dc
- (NSInteger)shareCount; // IMP: 0x3ae7e8
- (void)setShareCount:(NSInteger)arg1; // IMP: 0x3ae7f4
- (NSInteger)downloadCount; // IMP: 0x3ae800
- (void)setDownloadCount:(NSInteger)arg1; // IMP: 0x3ae80c
- (BOOL)queryingRemote; // IMP: 0x3ae818
- (void)setQueryingRemote:(BOOL)arg1; // IMP: 0x3ae824
- (BOOL)remoteFailed; // IMP: 0x3ae830
- (void)setRemoteFailed:(BOOL)arg1; // IMP: 0x3ae83c
- (BOOL)skipInitialRemoteQuery; // IMP: 0x3ae848
- (void)setSkipInitialRemoteQuery:(BOOL)arg1; // IMP: 0x3ae854
- (id)dimView; // IMP: 0x3ae860
- (void)setDimView:(id)arg1; // IMP: 0x3ae86c
- (id)cardGlass; // IMP: 0x3ae898
- (void)setCardGlass:(id)arg1; // IMP: 0x3ae8a4
- (id)topBar; // IMP: 0x3ae8d0
- (void)setTopBar:(id)arg1; // IMP: 0x3ae8dc
- (id)closeBtn; // IMP: 0x3ae908
- (void)setCloseBtn:(id)arg1; // IMP: 0x3ae914
- (id)downloadBtn; // IMP: 0x3ae940
- (void)setDownloadBtn:(id)arg1; // IMP: 0x3ae94c
- (id)infoCopyBtn; // IMP: 0x3ae978
- (void)setInfoCopyBtn:(id)arg1; // IMP: 0x3ae984
- (id)scrollView; // IMP: 0x3ae9b0
- (void)setScrollView:(id)arg1; // IMP: 0x3ae9bc
- (id)scrollContent; // IMP: 0x3ae9e8
- (void)setScrollContent:(id)arg1; // IMP: 0x3ae9f4
- (id)avatarIV; // IMP: 0x3aea20
- (void)setAvatarIV:(id)arg1; // IMP: 0x3aea2c
- (id)playValLbl; // IMP: 0x3aea58
- (void)setPlayValLbl:(id)arg1; // IMP: 0x3aea64
- (id)playSubLbl; // IMP: 0x3aea90
- (void)setPlaySubLbl:(id)arg1; // IMP: 0x3aea9c
- (id)diggValLbl; // IMP: 0x3aeac8
- (void)setDiggValLbl:(id)arg1; // IMP: 0x3aead4
- (id)commValLbl; // IMP: 0x3aeb00
- (void)setCommValLbl:(id)arg1; // IMP: 0x3aeb0c
- (id)collValLbl; // IMP: 0x3aeb38
- (void)setCollValLbl:(id)arg1; // IMP: 0x3aeb44
- (id)shareValLbl; // IMP: 0x3aeb70
- (void)setShareValLbl:(id)arg1; // IMP: 0x3aeb7c
- (id)downValLbl; // IMP: 0x3aeba8
- (void)setDownValLbl:(id)arg1; // IMP: 0x3aebb4
- (id)bottomConfigBtn; // IMP: 0x3aebe0
- (void)setBottomConfigBtn:(id)arg1; // IMP: 0x3aebec
@end

// Binary Class Addr: 0x887668 | Module: DI/Features | Size: 48 bytes
@interface DIMoreMenuDisplayItem : NSObject {
@public
    NSString *_configID; // +0x8 (8B)
    NSString *_actionID; // +0x10 (8B)
    NSString *_title; // +0x18 (8B)
    NSString *_iconKey; // +0x20 (8B)
    NSInteger _group; // +0x28 (8B)
}
@property (nonatomic, copy) NSString *configID;
@property (nonatomic, copy) NSString *actionID;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *iconKey;
@property (nonatomic) NSInteger group;
- (id)configID; // IMP: 0x3b4bac
- (void)setConfigID:(id)arg1; // IMP: 0x3b4bb0
- (id)actionID; // IMP: 0x3b4bb4
- (void)setActionID:(id)arg1; // IMP: 0x3b4bb8
- (id)title; // IMP: 0x3b4bbc
- (void)setTitle:(id)arg1; // IMP: 0x3b4bc0
- (id)iconKey; // IMP: 0x3b4bc4
- (void)setIconKey:(id)arg1; // IMP: 0x3b4bc8
- (NSInteger)group; // IMP: 0x3b4bcc
- (void)setGroup:(NSInteger)arg1; // IMP: 0x3b4bd0
@end

// Binary Class Addr: 0x8877a8 | Module: DI/Features | Size: 72 bytes
@interface DIPetdexGridCell : UICollectionViewCell {
@public
    UIView *_cardBg; // +0x8 (8B)
    UIImageView *_previewIV; // +0x10 (8B)
    UILabel *_nameLabel; // +0x18 (8B)
    UILabel *_metaLabel; // +0x20 (8B)
    UIView *_checkBadge; // +0x28 (8B)
    UIImageView *_multiSelectIcon; // +0x30 (8B)
    UIActivityIndicatorView *_spinner; // +0x38 (8B)
    NSString *_boundSlug; // +0x40 (8B)
}
@property (nonatomic, strong) UIView *cardBg;
@property (nonatomic, strong) UIImageView *previewIV;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UILabel *metaLabel;
@property (nonatomic, strong) UIView *checkBadge;
@property (nonatomic, strong) UIImageView *multiSelectIcon;
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@property (nonatomic, copy) NSString *boundSlug;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x3c2024
- (void)layoutSubviews; // IMP: 0x3c2298
- (id)cardBg; // IMP: 0x3c2460
- (void)setCardBg:(id)arg1; // IMP: 0x3c246c
- (id)previewIV; // IMP: 0x3c2498
- (void)setPreviewIV:(id)arg1; // IMP: 0x3c24a4
- (id)nameLabel; // IMP: 0x3c24d0
- (void)setNameLabel:(id)arg1; // IMP: 0x3c24dc
- (id)metaLabel; // IMP: 0x3c2508
- (void)setMetaLabel:(id)arg1; // IMP: 0x3c2514
- (id)checkBadge; // IMP: 0x3c2540
- (void)setCheckBadge:(id)arg1; // IMP: 0x3c254c
- (id)multiSelectIcon; // IMP: 0x3c2578
- (void)setMultiSelectIcon:(id)arg1; // IMP: 0x3c2584
- (id)spinner; // IMP: 0x3c25b0
- (void)setSpinner:(id)arg1; // IMP: 0x3c25bc
- (id)boundSlug; // IMP: 0x3c25e8
- (void)setBoundSlug:(id)arg1; // IMP: 0x3c25f4
@end

// Binary Class Addr: 0x8877f8 | Module: DI/Features | Size: 184 bytes
@interface DIPetdexPickerViewController : UIViewController <UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, UITextFieldDelegate> {
@public
    BOOL _multiSelectMode; // +0x8 (1B)
    BOOL _isLoading; // +0x9 (1B)
    UIView *_topBar; // +0x10 (8B)
    UIButton *_rightActionBtn; // +0x18 (8B)
    UISegmentedControl *_tabSegment; // +0x20 (8B)
    UITextField *_searchField; // +0x28 (8B)
    UICollectionView *_collectionView; // +0x30 (8B)
    UILabel *_statusLabel; // +0x38 (8B)
    UIActivityIndicatorView *_loadingIndicator; // +0x40 (8B)
    UIView *_editBar; // +0x48 (8B)
    UIButton *_selectAllBtn; // +0x50 (8B)
    UIButton *_deleteSelectedBtn; // +0x58 (8B)
    NSMutableArray *_pets; // +0x60 (8B)
    NSMutableArray *_rankPets; // +0x68 (8B)
    NSMutableArray *_downloadedPets; // +0x70 (8B)
    NSInteger _activeTab; // +0x78 (8B)
    NSMutableSet *_selectedSlugs; // +0x80 (8B)
    NSString *_nextCursor; // +0x88 (8B)
    NSString *_rankNextCursor; // +0x90 (8B)
    NSString *_currentQuery; // +0x98 (8B)
    NSInteger _searchToken; // +0xa0 (8B)
    NSString *_downloadingSlug; // +0xa8 (8B)
    NSCache *_previewCache; // +0xb0 (8B)
}
@property (nonatomic, strong) UIView *topBar;
@property (nonatomic, strong) UIButton *rightActionBtn;
@property (nonatomic, strong) UISegmentedControl *tabSegment;
@property (nonatomic, strong) UITextField *searchField;
@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UIActivityIndicatorView *loadingIndicator;
@property (nonatomic, strong) UIView *editBar;
@property (nonatomic, strong) UIButton *selectAllBtn;
@property (nonatomic, strong) UIButton *deleteSelectedBtn;
@property (nonatomic, strong) NSMutableArray *pets;
@property (nonatomic, strong) NSMutableArray *rankPets;
@property (nonatomic, strong) NSMutableArray *downloadedPets;
@property (nonatomic) NSInteger activeTab;
@property (nonatomic) BOOL multiSelectMode;
@property (nonatomic, strong) NSMutableSet *selectedSlugs;
@property (nonatomic, copy) NSString *nextCursor;
@property (nonatomic, copy) NSString *rankNextCursor;
@property (nonatomic, copy) NSString *currentQuery;
@property (nonatomic) BOOL isLoading;
@property (nonatomic) NSInteger searchToken;
@property (nonatomic, copy) NSString *downloadingSlug;
@property (nonatomic, strong) NSCache *previewCache;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x3c2644
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x3c3d90
- (id)filteredDownloadedPets; // IMP: 0x3c3ddc
- (id)activeDisplayList; // IMP: 0x3c3fd8
- (id)onlineListForTab:(NSInteger)arg1; // IMP: 0x3c4040
- (id)cursorForTab:(NSInteger)arg1; // IMP: 0x3c4074
- (void)setCursor:(id)arg1 forTab:(NSInteger)arg2; // IMP: 0x3c40a8
- (void)refreshTabAndChrome; // IMP: 0x3c40b8
- (void)handleTabChanged; // IMP: 0x3c44a0
- (void)handleRightTopAction; // IMP: 0x3c4570
- (void)handleCellLongPress:(id)arg1; // IMP: 0x3c46d0
- (void)handleToggleSelectAll; // IMP: 0x3c487c
- (void)handleDeleteSelected; // IMP: 0x3c49ac
- (void)handleSearchChanged; // IMP: 0x3c4c84
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x3c4d9c
- (void)fetchPetsReset:(BOOL)arg1; // IMP: 0x3c4e9c
- (NSInteger)collectionView:(id)arg1 numberOfItemsInSection:(NSInteger)arg2; // IMP: 0x3c51f4
- (CGSize)collectionView:(id)arg1 layout:(id)arg2 sizeForItemAtIndexPath:(id)arg3; // IMP: 0x3c5220
- (id)collectionView:(id)arg1 cellForItemAtIndexPath:(id)arg2; // IMP: 0x3c526c
- (void)scrollViewDidScroll:(id)arg1; // IMP: 0x3c5adc
- (void)applyLocalPetWithSlug:(id)arg1 name:(id)arg2; // IMP: 0x3c5b70
- (void)downloadAndApplyPet:(id)arg1 spriteURLString:(id)arg2; // IMP: 0x3c5c68
- (void)collectionView:(id)arg1 didSelectItemAtIndexPath:(id)arg2; // IMP: 0x3c5e40
- (id)topBar; // IMP: 0x3c61d8
- (void)setTopBar:(id)arg1; // IMP: 0x3c61e4
- (id)rightActionBtn; // IMP: 0x3c6210
- (void)setRightActionBtn:(id)arg1; // IMP: 0x3c621c
- (id)tabSegment; // IMP: 0x3c6248
- (void)setTabSegment:(id)arg1; // IMP: 0x3c6254
- (id)searchField; // IMP: 0x3c6280
- (void)setSearchField:(id)arg1; // IMP: 0x3c628c
- (id)collectionView; // IMP: 0x3c62b8
- (void)setCollectionView:(id)arg1; // IMP: 0x3c62c4
- (id)statusLabel; // IMP: 0x3c62f0
- (void)setStatusLabel:(id)arg1; // IMP: 0x3c62fc
- (id)loadingIndicator; // IMP: 0x3c6328
- (void)setLoadingIndicator:(id)arg1; // IMP: 0x3c6334
- (id)editBar; // IMP: 0x3c6360
- (void)setEditBar:(id)arg1; // IMP: 0x3c636c
- (id)selectAllBtn; // IMP: 0x3c6398
- (void)setSelectAllBtn:(id)arg1; // IMP: 0x3c63a4
- (id)deleteSelectedBtn; // IMP: 0x3c63d0
- (void)setDeleteSelectedBtn:(id)arg1; // IMP: 0x3c63dc
- (id)pets; // IMP: 0x3c6408
- (void)setPets:(id)arg1; // IMP: 0x3c6414
- (id)rankPets; // IMP: 0x3c6440
- (void)setRankPets:(id)arg1; // IMP: 0x3c644c
- (id)downloadedPets; // IMP: 0x3c6478
- (void)setDownloadedPets:(id)arg1; // IMP: 0x3c6484
- (NSInteger)activeTab; // IMP: 0x3c64b0
- (void)setActiveTab:(NSInteger)arg1; // IMP: 0x3c64bc
- (BOOL)multiSelectMode; // IMP: 0x3c64c8
- (void)setMultiSelectMode:(BOOL)arg1; // IMP: 0x3c64d4
- (id)selectedSlugs; // IMP: 0x3c64e0
- (void)setSelectedSlugs:(id)arg1; // IMP: 0x3c64ec
- (id)nextCursor; // IMP: 0x3c6518
- (void)setNextCursor:(id)arg1; // IMP: 0x3c6524
- (id)rankNextCursor; // IMP: 0x3c6530
- (void)setRankNextCursor:(id)arg1; // IMP: 0x3c653c
- (id)currentQuery; // IMP: 0x3c6548
- (void)setCurrentQuery:(id)arg1; // IMP: 0x3c6554
- (BOOL)isLoading; // IMP: 0x3c6560
- (void)setIsLoading:(BOOL)arg1; // IMP: 0x3c656c
- (NSInteger)searchToken; // IMP: 0x3c6578
- (void)setSearchToken:(NSInteger)arg1; // IMP: 0x3c6584
- (id)downloadingSlug; // IMP: 0x3c6590
- (void)setDownloadingSlug:(id)arg1; // IMP: 0x3c659c
- (id)previewCache; // IMP: 0x3c65a8
- (void)setPreviewCache:(id)arg1; // IMP: 0x3c65b4
@end

// Binary Class Addr: 0x887870 | Module: DI/Features | Size: 8 bytes
@interface DIMoreIconPickerDelegate : NSObject <PHPickerViewControllerDelegate> {
@public
}
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)picker:(id)arg1 didFinishPicking:(id)arg2; // IMP: 0x3c8170
@end

// Binary Class Addr: 0x8878e8 | Module: DI/Features | Size: 96 bytes
@interface DIFeedBtnState : NSObject {
@public
    BOOL _initializedLikeState; // +0x8 (1B)
    BOOL _lastLikeActive; // +0x9 (1B)
    BOOL _deferLikeFill; // +0xa (1B)
    BOOL _inGradientTransition; // +0xb (1B)
    UIImageView *_imageView; // +0x10 (8B)
    UIImage *_nativeImage; // +0x18 (8B)
    UIImage *_replacement; // +0x20 (8B)
    UIFont *_nativeFont; // +0x28 (8B)
    UIColor *_nativeTextColor; // +0x30 (8B)
    NSUInteger _depth; // +0x38 (8B)
    NSString *_boundItemID; // +0x40 (8B)
    double _lastDropAnimTS; // +0x48 (8B)
    NSInteger _likeGradientPreset; // +0x50 (8B)
    NSUInteger _likeFadeGen; // +0x58 (8B)
}
@property (nonatomic, weak) UIImageView *imageView;
@property (nonatomic, strong) UIImage *nativeImage;
@property (nonatomic, strong) UIImage *replacement;
@property (nonatomic, strong) UIFont *nativeFont;
@property (nonatomic, strong) UIColor *nativeTextColor;
@property (nonatomic) NSUInteger depth;
@property (nonatomic, copy) NSString *boundItemID;
@property (nonatomic) BOOL initializedLikeState;
@property (nonatomic) BOOL lastLikeActive;
@property (nonatomic) BOOL deferLikeFill;
@property (nonatomic) double lastDropAnimTS;
@property (nonatomic) NSInteger likeGradientPreset;
@property (nonatomic) BOOL inGradientTransition;
@property (nonatomic) NSUInteger likeFadeGen;
- (id)init; // IMP: 0x3cc5e8
- (id)imageView; // IMP: 0x3cc620
- (void)setImageView:(id)arg1; // IMP: 0x3cc634
- (id)nativeImage; // IMP: 0x3cc638
- (void)setNativeImage:(id)arg1; // IMP: 0x3cc63c
- (id)replacement; // IMP: 0x3cc658
- (void)setReplacement:(id)arg1; // IMP: 0x3cc65c
- (id)nativeFont; // IMP: 0x3cc678
- (void)setNativeFont:(id)arg1; // IMP: 0x3cc67c
- (id)nativeTextColor; // IMP: 0x3cc698
- (void)setNativeTextColor:(id)arg1; // IMP: 0x3cc69c
- (NSUInteger)depth; // IMP: 0x3cc6b8
- (void)setDepth:(NSUInteger)arg1; // IMP: 0x3cc6bc
- (id)boundItemID; // IMP: 0x3cc6c0
- (void)setBoundItemID:(id)arg1; // IMP: 0x3cc6c4
- (BOOL)initializedLikeState; // IMP: 0x3cc6c8
- (void)setInitializedLikeState:(BOOL)arg1; // IMP: 0x3cc6cc
- (BOOL)lastLikeActive; // IMP: 0x3cc6d0
- (void)setLastLikeActive:(BOOL)arg1; // IMP: 0x3cc6d4
- (BOOL)deferLikeFill; // IMP: 0x3cc6d8
- (void)setDeferLikeFill:(BOOL)arg1; // IMP: 0x3cc6dc
- (double)lastDropAnimTS; // IMP: 0x3cc6e0
- (void)setLastDropAnimTS:(double)arg1; // IMP: 0x3cc6e4
- (NSInteger)likeGradientPreset; // IMP: 0x3cc6e8
- (void)setLikeGradientPreset:(NSInteger)arg1; // IMP: 0x3cc6ec
- (BOOL)inGradientTransition; // IMP: 0x3cc6f0
- (void)setInGradientTransition:(BOOL)arg1; // IMP: 0x3cc6f4
- (NSUInteger)likeFadeGen; // IMP: 0x3cc6f8
- (void)setLikeFadeGen:(NSUInteger)arg1; // IMP: 0x3cc6fc
@end

// Binary Class Addr: 0x887b90 | Module: DI/Features | Size: 8 bytes
@interface DIFollowPromptConfirmHelper : NSObject {
@public
}
+ (id)shared; // IMP: 0x3d84cc
- (void)handleGuardTap:(id)arg1; // IMP: 0x3d8554
@end

// Binary Class Addr: 0x887bb8 | Module: DI/Features | Size: 8 bytes
@interface DIHomeUFIButton : UIButton {
@public
}
- (void)setHighlighted:(BOOL)arg1; // IMP: 0x3e651c
@end

// Binary Class Addr: 0x887c08 | Module: DI/Features | Size: 24 bytes
@interface DIHomePlayerItemObserver : NSObject {
@public
    AVPlayerItem *_observedItem; // +0x8 (8B)
    id /* block */ _onFailed; // +0x10 (8B)
}
@property (nonatomic, weak) AVPlayerItem *observedItem;
@property (nonatomic, copy) id /* block */ onFailed;
- (void)attachToItem:(id)arg1 onFailed:(id /* block */)arg2; // IMP: 0x3e6568
- (void)detach; // IMP: 0x3e65d4
- (void)observeValueForKeyPath:(id)arg1 ofObject:(id)arg2 change:(id)arg3 context:(void *)arg4; // IMP: 0x3e6644
- (void)dealloc; // IMP: 0x3e6720
- (id)observedItem; // IMP: 0x3e674c
- (void)setObservedItem:(id)arg1; // IMP: 0x3e6760
- (id /* block */)onFailed; // IMP: 0x3e6764
- (void)setOnFailed:(id /* block */)arg1; // IMP: 0x3e6768
@end

// Binary Class Addr: 0x888720 | Module: DI/Features | Size: 9 bytes
@interface DIQPNoKeyWindow : UIWindow {
@public
    BOOL _allowKeyInput; // +0x8 (1B)
}
@property (nonatomic) BOOL allowKeyInput;
- (BOOL)canBecomeKeyWindow; // IMP: 0x43e2f4
- (BOOL)allowKeyInput; // IMP: 0x43e2f8
- (void)setAllowKeyInput:(BOOL)arg1; // IMP: 0x43e304
@end

// Binary Class Addr: 0x888748 | Module: DI/Features | Size: 104 bytes
@interface DIQuickPanelHomeVC : UIViewController <UITextFieldDelegate> {
@public
    BOOL _darkMode; // +0x8 (1B)
    id /* block */ _onRequestDismiss; // +0x10 (8B)
    NSArray *_coreSections; // +0x18 (8B)
    NSInteger _activeTab; // +0x20 (8B)
    UIImageView *_miniAvatarIV; // +0x28 (8B)
    UITextField *_searchField; // +0x30 (8B)
    NSMutableArray *_tabButtons; // +0x38 (8B)
    UIView *_tabUnderline; // +0x40 (8B)
    UIScrollView *_gridScroll; // +0x48 (8B)
    NSArray *_searchResults; // +0x50 (8B)
    CGSize _lastLayoutSize; // +0x58 (16B)
}
@property (nonatomic, copy) id /* block */ onRequestDismiss;
@property (nonatomic, copy) NSArray *coreSections;
@property (nonatomic) NSInteger activeTab;
@property (nonatomic) BOOL darkMode;
@property (nonatomic, strong) UIImageView *miniAvatarIV;
@property (nonatomic, strong) UITextField *searchField;
@property (nonatomic, strong) NSMutableArray *tabButtons;
@property (nonatomic, strong) UIView *tabUnderline;
@property (nonatomic, strong) UIScrollView *gridScroll;
@property (nonatomic, strong) NSArray *searchResults;
@property (nonatomic) CGSize lastLayoutSize;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x43e310
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x43e4ec
- (void)viewDidLayoutSubviews; // IMP: 0x43e548
- (id)primaryInk; // IMP: 0x43e5d4
- (id)secondaryInk; // IMP: 0x43e628
- (void)buildUI; // IMP: 0x43e670
- (void)layoutTopChromeAndGrid; // IMP: 0x43f32c
- (void)handleTabTap:(id)arg1; // IMP: 0x43f5a4
- (id)visiblePages; // IMP: 0x43f7e4
- (void)reloadGrid; // IMP: 0x43fb0c
- (void)jumpToSearchEntryAtIndex:(NSInteger)arg1; // IMP: 0x440b88
- (void)handleSearchSwitchChanged:(id)arg1; // IMP: 0x440d0c
- (void)handleSearchRowTap:(id)arg1; // IMP: 0x440de0
- (void)handleCardTap:(id)arg1; // IMP: 0x440e58
- (BOOL)textFieldShouldBeginEditing:(id)arg1; // IMP: 0x440f44
- (void)textFieldDidEndEditing:(id)arg1; // IMP: 0x440f7c
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x44104c
- (void)handleCloseTap; // IMP: 0x441064
- (id /* block */)onRequestDismiss; // IMP: 0x4410b0
- (void)setOnRequestDismiss:(id /* block */)arg1; // IMP: 0x4410bc
- (id)coreSections; // IMP: 0x4410c8
- (void)setCoreSections:(id)arg1; // IMP: 0x4410d4
- (NSInteger)activeTab; // IMP: 0x4410e0
- (void)setActiveTab:(NSInteger)arg1; // IMP: 0x4410ec
- (BOOL)darkMode; // IMP: 0x4410f8
- (void)setDarkMode:(BOOL)arg1; // IMP: 0x441104
- (id)miniAvatarIV; // IMP: 0x441110
- (void)setMiniAvatarIV:(id)arg1; // IMP: 0x44111c
- (id)searchField; // IMP: 0x441148
- (void)setSearchField:(id)arg1; // IMP: 0x441154
- (id)tabButtons; // IMP: 0x441180
- (void)setTabButtons:(id)arg1; // IMP: 0x44118c
- (id)tabUnderline; // IMP: 0x4411b8
- (void)setTabUnderline:(id)arg1; // IMP: 0x4411c4
- (id)gridScroll; // IMP: 0x4411f0
- (void)setGridScroll:(id)arg1; // IMP: 0x4411fc
- (id)searchResults; // IMP: 0x441228
- (void)setSearchResults:(id)arg1; // IMP: 0x441234
- (CGSize)lastLayoutSize; // IMP: 0x441260
- (void)setLastLayoutSize:(CGSize)arg1; // IMP: 0x44126c
@end

// Binary Class Addr: 0x888798 | Module: DI/Features | Size: 80 bytes
@interface DIQuickPanelSheetVC : UIViewController <UIGestureRecognizerDelegate> {
@public
    BOOL _darkMode; // +0x8 (1B)
    UIView *_dimView; // +0x10 (8B)
    UIVisualEffectView *_sheetGlass; // +0x18 (8B)
    UINavigationController *_embeddedNav; // +0x20 (8B)
    NSString *_initialPageTitle; // +0x28 (8B)
    CGRect _restingSheetFrame; // +0x30 (32B)
}
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIVisualEffectView *sheetGlass;
@property (nonatomic, strong) UINavigationController *embeddedNav;
@property (nonatomic) BOOL darkMode;
@property (nonatomic) CGRect restingSheetFrame;
@property (nonatomic, copy) NSString *initialPageTitle;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x441620
- (void)applySheetGlass; // IMP: 0x441cf0
- (void)dismissSheet; // IMP: 0x441f60
- (id)dimView; // IMP: 0x441fdc
- (void)setDimView:(id)arg1; // IMP: 0x441fe8
- (id)sheetGlass; // IMP: 0x442014
- (void)setSheetGlass:(id)arg1; // IMP: 0x442020
- (id)embeddedNav; // IMP: 0x44204c
- (void)setEmbeddedNav:(id)arg1; // IMP: 0x442058
- (BOOL)darkMode; // IMP: 0x442084
- (void)setDarkMode:(BOOL)arg1; // IMP: 0x442090
- (CGRect)restingSheetFrame; // IMP: 0x44209c
- (void)setRestingSheetFrame:(CGRect)arg1; // IMP: 0x4420a8
- (id)initialPageTitle; // IMP: 0x4420b4
- (void)setInitialPageTitle:(id)arg1; // IMP: 0x4420c0
@end

// Binary Class Addr: 0x888ab8 | Module: DI/Settings | Size: 216 bytes
@interface DIDateFormatEditorViewController : UIViewController <UITextFieldDelegate, UIColorPickerViewControllerDelegate> {
@public
    UIScrollView *_scrollView; // +0x8 (8B)
    UIView *_navBarView; // +0x10 (8B)
    UITextField *_field; // +0x18 (8B)
    UILabel *_previewLbl; // +0x20 (8B)
    UIColor *_defaultPreviewColor; // +0x28 (8B)
    NSInteger _colorMode; // +0x30 (8B)
    UIColor *_pickedColor1; // +0x38 (8B)
    UIColor *_pickedColor2; // +0x40 (8B)
    NSMutableDictionary *_partColors; // +0x48 (8B)
    NSString *_pickingPartKey; // +0x50 (8B)
    NSInteger _pickingTarget; // +0x58 (8B)
    UISegmentedControl *_colorModeSeg; // +0x60 (8B)
    UIView *_colorPickersRow; // +0x68 (8B)
    UIView *_partColorsGrid; // +0x70 (8B)
    NSMutableDictionary *_partSwatches; // +0x78 (8B)
    NSMutableDictionary *_partHexLabels; // +0x80 (8B)
    UIButton *_color1Btn; // +0x88 (8B)
    UIView *_color1Swatch; // +0x90 (8B)
    UILabel *_color1HexLbl; // +0x98 (8B)
    UIButton *_color2Btn; // +0xa0 (8B)
    UIView *_color2Swatch; // +0xa8 (8B)
    UILabel *_color2HexLbl; // +0xb0 (8B)
    CAGradientLayer *_gradPreviewLayer; // +0xb8 (8B)
    UIView *_gradPreviewBar; // +0xc0 (8B)
    UIButton *_liveAdjustBtn; // +0xc8 (8B)
    id /* block */ _onSave; // +0xd0 (8B)
}
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIView *navBarView;
@property (nonatomic, strong) UITextField *field;
@property (nonatomic, strong) UILabel *previewLbl;
@property (nonatomic, strong) UIColor *defaultPreviewColor;
@property (nonatomic) NSInteger colorMode;
@property (nonatomic, strong) UIColor *pickedColor1;
@property (nonatomic, strong) UIColor *pickedColor2;
@property (nonatomic, strong) NSMutableDictionary *partColors;
@property (nonatomic, copy) NSString *pickingPartKey;
@property (nonatomic) NSInteger pickingTarget;
@property (nonatomic, strong) UISegmentedControl *colorModeSeg;
@property (nonatomic, strong) UIView *colorPickersRow;
@property (nonatomic, strong) UIView *partColorsGrid;
@property (nonatomic, strong) NSMutableDictionary *partSwatches;
@property (nonatomic, strong) NSMutableDictionary *partHexLabels;
@property (nonatomic, strong) UIButton *color1Btn;
@property (nonatomic, strong) UIView *color1Swatch;
@property (nonatomic, strong) UILabel *color1HexLbl;
@property (nonatomic, strong) UIButton *color2Btn;
@property (nonatomic, strong) UIView *color2Swatch;
@property (nonatomic, strong) UILabel *color2HexLbl;
@property (nonatomic, strong) CAGradientLayer *gradPreviewLayer;
@property (nonatomic, strong) UIView *gradPreviewBar;
@property (nonatomic, strong) UIButton *liveAdjustBtn;
@property (nonatomic, copy) id /* block */ onSave;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)dealloc; // IMP: 0x451ab0
- (void)viewDidLoad; // IMP: 0x451afc
- (void)syncColorControlsLayout; // IMP: 0x453158
- (void)handleColorModeChanged; // IMP: 0x4535b8
- (void)presentSystemColorPickerForTarget:(NSInteger)arg1 title:(id)arg2 initial:(id)arg3; // IMP: 0x4535fc
- (void)handlePickColor1; // IMP: 0x4536d4
- (void)handlePickColor2; // IMP: 0x453708
- (void)handlePickPartColor:(id)arg1; // IMP: 0x453724
- (void)handleResetPartColors; // IMP: 0x4538a4
- (void)applyPickedSystemColor:(id)arg1; // IMP: 0x4538dc
- (void)colorPickerViewControllerDidSelectColor:(id)arg1; // IMP: 0x453994
- (void)colorPickerViewController:(id)arg1 didSelectColor:(id)arg2 continuously:(BOOL)arg3; // IMP: 0x4539c4
- (void)persistCurrentEdits; // IMP: 0x4539cc
- (void)handleOpenLiveDateAdjuster; // IMP: 0x453b04
- (void)handleDismissKeyboard; // IMP: 0x453c08
- (void)handleKeyboardWillChange:(id)arg1; // IMP: 0x453c30
- (void)updatePreview; // IMP: 0x453d34
- (void)handleTokenTap:(id)arg1; // IMP: 0x454268
- (void)handlePresetTap:(id)arg1; // IMP: 0x454410
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x45446c
- (void)handleCancel; // IMP: 0x454484
- (void)handleSave; // IMP: 0x4544b4
- (id)scrollView; // IMP: 0x454598
- (void)setScrollView:(id)arg1; // IMP: 0x4545a4
- (id)navBarView; // IMP: 0x4545d0
- (void)setNavBarView:(id)arg1; // IMP: 0x4545dc
- (id)field; // IMP: 0x454608
- (void)setField:(id)arg1; // IMP: 0x454614
- (id)previewLbl; // IMP: 0x454640
- (void)setPreviewLbl:(id)arg1; // IMP: 0x45464c
- (id)defaultPreviewColor; // IMP: 0x454678
- (void)setDefaultPreviewColor:(id)arg1; // IMP: 0x454684
- (NSInteger)colorMode; // IMP: 0x4546b0
- (void)setColorMode:(NSInteger)arg1; // IMP: 0x4546bc
- (id)pickedColor1; // IMP: 0x4546c8
- (void)setPickedColor1:(id)arg1; // IMP: 0x4546d4
- (id)pickedColor2; // IMP: 0x454700
- (void)setPickedColor2:(id)arg1; // IMP: 0x45470c
- (id)partColors; // IMP: 0x454738
- (void)setPartColors:(id)arg1; // IMP: 0x454744
- (id)pickingPartKey; // IMP: 0x454770
- (void)setPickingPartKey:(id)arg1; // IMP: 0x45477c
- (NSInteger)pickingTarget; // IMP: 0x454788
- (void)setPickingTarget:(NSInteger)arg1; // IMP: 0x454794
- (id)colorModeSeg; // IMP: 0x4547a0
- (void)setColorModeSeg:(id)arg1; // IMP: 0x4547ac
- (id)colorPickersRow; // IMP: 0x4547d8
- (void)setColorPickersRow:(id)arg1; // IMP: 0x4547e4
- (id)partColorsGrid; // IMP: 0x454810
- (void)setPartColorsGrid:(id)arg1; // IMP: 0x45481c
- (id)partSwatches; // IMP: 0x454848
- (void)setPartSwatches:(id)arg1; // IMP: 0x454854
- (id)partHexLabels; // IMP: 0x454880
- (void)setPartHexLabels:(id)arg1; // IMP: 0x45488c
- (id)color1Btn; // IMP: 0x4548b8
- (void)setColor1Btn:(id)arg1; // IMP: 0x4548c4
- (id)color1Swatch; // IMP: 0x4548f0
- (void)setColor1Swatch:(id)arg1; // IMP: 0x4548fc
- (id)color1HexLbl; // IMP: 0x454928
- (void)setColor1HexLbl:(id)arg1; // IMP: 0x454934
- (id)color2Btn; // IMP: 0x454960
- (void)setColor2Btn:(id)arg1; // IMP: 0x45496c
- (id)color2Swatch; // IMP: 0x454998
- (void)setColor2Swatch:(id)arg1; // IMP: 0x4549a4
- (id)color2HexLbl; // IMP: 0x4549d0
- (void)setColor2HexLbl:(id)arg1; // IMP: 0x4549dc
- (id)gradPreviewLayer; // IMP: 0x454a08
- (void)setGradPreviewLayer:(id)arg1; // IMP: 0x454a14
- (id)gradPreviewBar; // IMP: 0x454a40
- (void)setGradPreviewBar:(id)arg1; // IMP: 0x454a4c
- (id)liveAdjustBtn; // IMP: 0x454a78
- (void)setLiveAdjustBtn:(id)arg1; // IMP: 0x454a84
- (id /* block */)onSave; // IMP: 0x454ab0
- (void)setOnSave:(id /* block */)arg1; // IMP: 0x454abc
@end

// Binary Class Addr: 0x888c70 | Module: DI/Features | Size: 8 bytes
@interface DITopDropNoKeyWindow : UIWindow {
@public
}
- (BOOL)canBecomeKeyWindow; // IMP: 0x46a5a8
@end

// Binary Class Addr: 0x888c98 | Module: DI/Settings | Size: 72 bytes
@interface DITopDropSliderPill : UIControl {
@public
    BOOL _clearGlass; // +0x8 (1B)
    BOOL _alignRight; // +0x9 (1B)
    UIVisualEffectView *_glassBg; // +0x10 (8B)
    UIView *_fillBar; // +0x18 (8B)
    UIImageView *_iconIV; // +0x20 (8B)
    UILabel *_titleLbl; // +0x28 (8B)
    UILabel *_percentLbl; // +0x30 (8B)
    double _value; // +0x38 (8B)
    id /* block */ _onValueChanged; // +0x40 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *glassBg;
@property (nonatomic, strong) UIView *fillBar;
@property (nonatomic, strong) UIImageView *iconIV;
@property (nonatomic, strong) UILabel *titleLbl;
@property (nonatomic, strong) UILabel *percentLbl;
@property (nonatomic) double value;
@property (nonatomic) BOOL clearGlass;
@property (nonatomic) BOOL alignRight;
@property (nonatomic, copy) id /* block */ onValueChanged;
- (id)initWithFrame:(CGRect)arg1 title:(id)arg2 symbol:(id)arg3 clearGlass:(BOOL)arg4 alignRight:(BOOL)arg5 initialValue:(double)arg6; // IMP: 0x46a5ac
- (void)didMoveToWindow; // IMP: 0x46aac8
- (void)updateFillVisual; // IMP: 0x46ab4c
- (void)applyTouchPoint:(CGPoint)arg1; // IMP: 0x46ac24
- (BOOL)beginTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x46acbc
- (BOOL)continueTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x46ace0
- (id)glassBg; // IMP: 0x46ad04
- (void)setGlassBg:(id)arg1; // IMP: 0x46ad10
- (id)fillBar; // IMP: 0x46ad3c
- (void)setFillBar:(id)arg1; // IMP: 0x46ad48
- (id)iconIV; // IMP: 0x46ad74
- (void)setIconIV:(id)arg1; // IMP: 0x46ad80
- (id)titleLbl; // IMP: 0x46adac
- (void)setTitleLbl:(id)arg1; // IMP: 0x46adb8
- (id)percentLbl; // IMP: 0x46ade4
- (void)setPercentLbl:(id)arg1; // IMP: 0x46adf0
- (double)value; // IMP: 0x46ae1c
- (void)setValue:(double)arg1; // IMP: 0x46ae28
- (BOOL)clearGlass; // IMP: 0x46ae34
- (void)setClearGlass:(BOOL)arg1; // IMP: 0x46ae40
- (BOOL)alignRight; // IMP: 0x46ae4c
- (void)setAlignRight:(BOOL)arg1; // IMP: 0x46ae58
- (id /* block */)onValueChanged; // IMP: 0x46ae64
- (void)setOnValueChanged:(id /* block */)arg1; // IMP: 0x46ae70
@end

// Binary Class Addr: 0x888ce8 | Module: DI/Features | Size: 72 bytes
@interface DITopDropMenuVC : UIViewController {
@public
    BOOL _alignRight; // +0x8 (1B)
    BOOL _isDismissing; // +0x9 (1B)
    double _anchorTapY; // +0x10 (8B)
    id _boundAweme; // +0x18 (8B)
    UIView *_dimView; // +0x20 (8B)
    UIScrollView *_scrollView; // +0x28 (8B)
    NSMutableArray *_rowViews; // +0x30 (8B)
    MPVolumeView *_hiddenVolumeView; // +0x38 (8B)
    UISlider *_systemVolumeSlider; // +0x40 (8B)
}
@property (nonatomic) BOOL alignRight;
@property (nonatomic) double anchorTapY;
@property (nonatomic, strong) id boundAweme;
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) NSMutableArray *rowViews;
@property (nonatomic, strong) MPVolumeView *hiddenVolumeView;
@property (nonatomic, weak) UISlider *systemVolumeSlider;
@property (nonatomic) BOOL isDismissing;
- (void)viewDidLoad; // IMP: 0x46aeb4
- (void)handleScrollBgTap:(id)arg1; // IMP: 0x46b2a8
- (id)makeMyProfilePillAtY:(double)arg1 clearGlass:(BOOL)arg2 splitStyle:(BOOL)arg3; // IMP: 0x46b354
- (id)makeCompactActionPillWithID:(id)arg1 title:(id)arg2 symbolName:(id)arg3 active:(BOOL)arg4 yPos:(double)arg5 clearGlass:(BOOL)arg6 splitStyle:(BOOL)arg7; // IMP: 0x46c2dc
- (id)makeSliderRowAtY:(double)arg1 title:(id)arg2 symbol:(id)arg3 clearGlass:(BOOL)arg4 splitStyle:(BOOL)arg5 initialValue:(double)arg6 onValueChanged:(id /* block */)arg7; // IMP: 0x46cd74
- (void)buildRowsWithSafeTop:(double)arg1; // IMP: 0x46d18c
- (void)animateEntrance; // IMP: 0x46d98c
- (void)openMyOwnProfile; // IMP: 0x46e460
- (void)handleRowTap:(id)arg1; // IMP: 0x46e464
- (void)dismissAnimated; // IMP: 0x46e5e0
- (BOOL)alignRight; // IMP: 0x46e664
- (void)setAlignRight:(BOOL)arg1; // IMP: 0x46e670
- (double)anchorTapY; // IMP: 0x46e67c
- (void)setAnchorTapY:(double)arg1; // IMP: 0x46e688
- (id)boundAweme; // IMP: 0x46e694
- (void)setBoundAweme:(id)arg1; // IMP: 0x46e6a0
- (id)dimView; // IMP: 0x46e6cc
- (void)setDimView:(id)arg1; // IMP: 0x46e6d8
- (id)scrollView; // IMP: 0x46e704
- (void)setScrollView:(id)arg1; // IMP: 0x46e710
- (id)rowViews; // IMP: 0x46e73c
- (void)setRowViews:(id)arg1; // IMP: 0x46e748
- (id)hiddenVolumeView; // IMP: 0x46e774
- (void)setHiddenVolumeView:(id)arg1; // IMP: 0x46e780
- (id)systemVolumeSlider; // IMP: 0x46e7ac
- (void)setSystemVolumeSlider:(id)arg1; // IMP: 0x46e7c8
- (BOOL)isDismissing; // IMP: 0x46e7d8
- (void)setIsDismissing:(BOOL)arg1; // IMP: 0x46e7e4
@end

// Binary Class Addr: 0x888d38 | Module: DI/Features | Size: 48 bytes
@interface DITopDropCustomizeVC : UIViewController <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate> {
@public
    UITableView *_tableView; // +0x8 (8B)
    UITextField *_searchField; // +0x10 (8B)
    NSMutableArray *_order; // +0x18 (8B)
    NSMutableDictionary *_enabledMap; // +0x20 (8B)
    NSArray *_filteredOrder; // +0x28 (8B)
}
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UITextField *searchField;
@property (nonatomic, strong) NSMutableArray *order;
@property (nonatomic, strong) NSMutableDictionary *enabledMap;
@property (nonatomic, strong) NSArray *filteredOrder;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x470cc0
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x4718f8
- (BOOL)isFiltering; // IMP: 0x471944
- (void)handleSearchChanged; // IMP: 0x4719c0
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x471ba0
- (void)resetDefaults; // IMP: 0x471bb8
- (id)panelExtraSwitches; // IMP: 0x471d18
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x471e7c
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x471e80
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x471ecc
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x471f2c
- (void)toggleExtraSwitch:(id)arg1; // IMP: 0x472290
- (void)toggleSwitch:(id)arg1; // IMP: 0x472314
- (NSInteger)tableView:(id)arg1 editingStyleForRowAtIndexPath:(id)arg2; // IMP: 0x4723d4
- (BOOL)tableView:(id)arg1 shouldIndentWhileEditingRowAtIndexPath:(id)arg2; // IMP: 0x4723d8
- (BOOL)tableView:(id)arg1 canMoveRowAtIndexPath:(id)arg2; // IMP: 0x4723dc
- (id)tableView:(id)arg1 targetIndexPathForMoveFromRowAtIndexPath:(id)arg2 toProposedIndexPath:(id)arg3; // IMP: 0x472414
- (void)tableView:(id)arg1 moveRowAtIndexPath:(id)arg2 toIndexPath:(id)arg3; // IMP: 0x47246c
- (id)tableView; // IMP: 0x4725b0
- (void)setTableView:(id)arg1; // IMP: 0x4725bc
- (id)searchField; // IMP: 0x4725e8
- (void)setSearchField:(id)arg1; // IMP: 0x4725f4
- (id)order; // IMP: 0x472620
- (void)setOrder:(id)arg1; // IMP: 0x47262c
- (id)enabledMap; // IMP: 0x472658
- (void)setEnabledMap:(id)arg1; // IMP: 0x472664
- (id)filteredOrder; // IMP: 0x472690
- (void)setFilteredOrder:(id)arg1; // IMP: 0x47269c
@end

// Binary Class Addr: 0x888d88 | Module: DI/Live | Size: 80 bytes
@interface DILiveLiquidInfoPillView : UIView {
@public
    BOOL _clearStyle; // +0x8 (1B)
    BOOL _appliedClear; // +0x9 (1B)
    BOOL _effectApplied; // +0xa (1B)
    BOOL _draggable; // +0xb (1B)
    BOOL _isDragging; // +0xc (1B)
    UIVisualEffectView *_glassView; // +0x10 (8B)
    UIView *_dotView; // +0x18 (8B)
    UILabel *_textLabel; // +0x20 (8B)
    NSString *_posXKey; // +0x28 (8B)
    NSString *_posYKey; // +0x30 (8B)
    NSString *_lockedKey; // +0x38 (8B)
    CGPoint _panStartCenter; // +0x40 (16B)
}
@property (nonatomic, strong) UIVisualEffectView *glassView;
@property (nonatomic, strong) UIView *dotView;
@property (nonatomic, strong) UILabel *textLabel;
@property (nonatomic) BOOL clearStyle;
@property (nonatomic) BOOL appliedClear;
@property (nonatomic) BOOL effectApplied;
@property (nonatomic) BOOL draggable;
@property (nonatomic) BOOL isDragging;
@property (nonatomic) CGPoint panStartCenter;
@property (nonatomic, copy) NSString *posXKey;
@property (nonatomic, copy) NSString *posYKey;
@property (nonatomic, copy) NSString *lockedKey;
- (id)initWithDotColor:(id)arg1 draggable:(BOOL)arg2; // IMP: 0x4734bc
- (BOOL)di_isPositionLocked; // IMP: 0x473874
- (UIEdgeInsets)di_safeInsetsForRoot:(id)arg1; // IMP: 0x4738e4
- (CGRect)di_clampedFrame:(CGRect)arg1 inRoot:(id)arg2; // IMP: 0x473950
- (CGRect)frameApplyingSavedPositionToDefaultFrame:(CGRect)arg1 inRoot:(id)arg2; // IMP: 0x473a2c
- (void)di_savePositionInRoot:(id)arg1; // IMP: 0x473bc0
- (void)di_handlePan:(id)arg1; // IMP: 0x473d2c
- (void)di_handleLongPress:(id)arg1; // IMP: 0x473eac
- (void)applyGlassClear:(BOOL)arg1; // IMP: 0x473fd8
- (void)updateDisplayText:(id)arg1 clear:(BOOL)arg2; // IMP: 0x474114
- (CGSize)sizeThatFits:(CGSize)arg1; // IMP: 0x474248
- (void)layoutSubviews; // IMP: 0x47429c
- (id)glassView; // IMP: 0x47446c
- (void)setGlassView:(id)arg1; // IMP: 0x474478
- (id)dotView; // IMP: 0x4744a4
- (void)setDotView:(id)arg1; // IMP: 0x4744b0
- (id)textLabel; // IMP: 0x4744dc
- (void)setTextLabel:(id)arg1; // IMP: 0x4744e8
- (BOOL)clearStyle; // IMP: 0x474514
- (void)setClearStyle:(BOOL)arg1; // IMP: 0x474520
- (BOOL)appliedClear; // IMP: 0x47452c
- (void)setAppliedClear:(BOOL)arg1; // IMP: 0x474538
- (BOOL)effectApplied; // IMP: 0x474544
- (void)setEffectApplied:(BOOL)arg1; // IMP: 0x474550
- (BOOL)draggable; // IMP: 0x47455c
- (void)setDraggable:(BOOL)arg1; // IMP: 0x474568
- (BOOL)isDragging; // IMP: 0x474574
- (void)setIsDragging:(BOOL)arg1; // IMP: 0x474580
- (CGPoint)panStartCenter; // IMP: 0x47458c
- (void)setPanStartCenter:(CGPoint)arg1; // IMP: 0x474598
- (id)posXKey; // IMP: 0x4745a4
- (void)setPosXKey:(id)arg1; // IMP: 0x4745b0
- (id)posYKey; // IMP: 0x4745bc
- (void)setPosYKey:(id)arg1; // IMP: 0x4745c8
- (id)lockedKey; // IMP: 0x4745d4
- (void)setLockedKey:(id)arg1; // IMP: 0x4745e0
@end

// Binary Class Addr: 0x888e00 | Module: DI/Features | Size: 88 bytes
@interface DIFollowProgressOverlayView : UIView {
@public
    UIVisualEffectView *_bgBlur; // +0x8 (8B)
    UIView *_cardView; // +0x10 (8B)
    UIView *_ringHost; // +0x18 (8B)
    CAGradientLayer *_ringGrad; // +0x20 (8B)
    CAShapeLayer *_ringArc; // +0x28 (8B)
    UIView *_pulseRing; // +0x30 (8B)
    UIImageView *_avatarView; // +0x38 (8B)
    CAShapeLayer *_checkLayer; // +0x40 (8B)
    UILabel *_titleLabel; // +0x48 (8B)
    UILabel *_subLabel; // +0x50 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *bgBlur;
@property (nonatomic, strong) UIView *cardView;
@property (nonatomic, strong) UIView *ringHost;
@property (nonatomic, strong) CAGradientLayer *ringGrad;
@property (nonatomic, strong) CAShapeLayer *ringArc;
@property (nonatomic, strong) UIView *pulseRing;
@property (nonatomic, strong) UIImageView *avatarView;
@property (nonatomic, strong) CAShapeLayer *checkLayer;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subLabel;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x47a5f0
- (void)loadCurrentUserAvatar; // IMP: 0x47ade4
- (void)layoutSubviews; // IMP: 0x47b0d0
- (void)showInWindow:(id)arg1; // IMP: 0x47b3d0
- (void)setStageText:(id)arg1 sub:(id)arg2; // IMP: 0x47b664
- (void)playSuccessWithTitle:(id)arg1 sub:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x47b6ec
- (void)playFailureWithTitle:(id)arg1 sub:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x47bcbc
- (id)bgBlur; // IMP: 0x47bdd0
- (void)setBgBlur:(id)arg1; // IMP: 0x47bddc
- (id)cardView; // IMP: 0x47be08
- (void)setCardView:(id)arg1; // IMP: 0x47be14
- (id)ringHost; // IMP: 0x47be40
- (void)setRingHost:(id)arg1; // IMP: 0x47be4c
- (id)ringGrad; // IMP: 0x47be78
- (void)setRingGrad:(id)arg1; // IMP: 0x47be84
- (id)ringArc; // IMP: 0x47beb0
- (void)setRingArc:(id)arg1; // IMP: 0x47bebc
- (id)pulseRing; // IMP: 0x47bee8
- (void)setPulseRing:(id)arg1; // IMP: 0x47bef4
- (id)avatarView; // IMP: 0x47bf20
- (void)setAvatarView:(id)arg1; // IMP: 0x47bf2c
- (id)checkLayer; // IMP: 0x47bf58
- (void)setCheckLayer:(id)arg1; // IMP: 0x47bf64
- (id)titleLabel; // IMP: 0x47bf90
- (void)setTitleLabel:(id)arg1; // IMP: 0x47bf9c
- (id)subLabel; // IMP: 0x47bfc8
- (void)setSubLabel:(id)arg1; // IMP: 0x47bfd4
@end

// Binary Class Addr: 0x888ec8 | Module: DI/Features | Size: 9 bytes
@interface DIToolboxNoKeyWindow : UIWindow {
@public
    BOOL _allowKeyInput; // +0x8 (1B)
}
@property (nonatomic) BOOL allowKeyInput;
- (BOOL)canBecomeKeyWindow; // IMP: 0x4928b8
- (BOOL)allowKeyInput; // IMP: 0x4928bc
- (void)setAllowKeyInput:(BOOL)arg1; // IMP: 0x4928c8
@end

// Binary Class Addr: 0x888ef0 | Module: DI/Features | Size: 88 bytes
@interface DILiquidToolboxSheetVC : UIViewController {
@public
    BOOL _inConfigMode; // +0x8 (1B)
    UIView *_dimView; // +0x10 (8B)
    UIVisualEffectView *_sheetGlass; // +0x18 (8B)
    id _boundAweme; // +0x20 (8B)
    double _cardWidth; // +0x28 (8B)
    double _safeBot; // +0x30 (8B)
    CGRect _restingFrame; // +0x38 (32B)
}
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIVisualEffectView *sheetGlass;
@property (nonatomic) CGRect restingFrame;
@property (nonatomic, strong) id boundAweme;
@property (nonatomic) double cardWidth;
@property (nonatomic) double safeBot;
@property (nonatomic) BOOL inConfigMode;
- (NSInteger)materialMode; // IMP: 0x48e5a0
- (NSInteger)appearanceMode; // IMP: 0x48e5dc
- (NSInteger)layoutCols; // IMP: 0x48e618
- (BOOL)resolvedDarkMode; // IMP: 0x48e660
- (void)viewDidLoad; // IMP: 0x48e694
- (void)rebuildAllVisuals; // IMP: 0x48e920
- (void)toggleConfigMode; // IMP: 0x49132c
- (void)handlePickCols:(id)arg1; // IMP: 0x49136c
- (void)handlePickMat:(id)arg1; // IMP: 0x4913b8
- (void)handlePickApp:(id)arg1; // IMP: 0x491404
- (void)handlePickIconHalo:(id)arg1; // IMP: 0x491450
- (void)handleToggleCatalogChip:(id)arg1; // IMP: 0x4914a0
- (void)handleToggleFooterChip:(id)arg1; // IMP: 0x491548
- (void)handleResetSelectedItems; // IMP: 0x4915e8
- (void)presentWorkDataAPIPrompt; // IMP: 0x491654
- (void)handleActionBtn:(id)arg1; // IMP: 0x491718
- (void)handleDrag:(id)arg1; // IMP: 0x491880
- (void)dismissSheet; // IMP: 0x491990
- (id)dimView; // IMP: 0x491a28
- (void)setDimView:(id)arg1; // IMP: 0x491a34
- (id)sheetGlass; // IMP: 0x491a60
- (void)setSheetGlass:(id)arg1; // IMP: 0x491a6c
- (CGRect)restingFrame; // IMP: 0x491a98
- (void)setRestingFrame:(CGRect)arg1; // IMP: 0x491aa4
- (id)boundAweme; // IMP: 0x491ab0
- (void)setBoundAweme:(id)arg1; // IMP: 0x491abc
- (double)cardWidth; // IMP: 0x491ae8
- (void)setCardWidth:(double)arg1; // IMP: 0x491af4
- (double)safeBot; // IMP: 0x491b00
- (void)setSafeBot:(double)arg1; // IMP: 0x491b0c
- (BOOL)inConfigMode; // IMP: 0x491b18
- (void)setInConfigMode:(BOOL)arg1; // IMP: 0x491b24
@end

// Binary Class Addr: 0x888f68 | Module: DI/Features | Size: 328 bytes
@interface DIDuoSideDockView : UIView <UIGestureRecognizerDelegate> {
@public
    BOOL _isDraggingSelect; // +0x8 (1B)
    BOOL _isIdleCollapsed; // +0x9 (1B)
    BOOL _glassReady; // +0xa (1B)
    BOOL _extraGlassReady; // +0xb (1B)
    BOOL _extraSearchGlassReady; // +0xc (1B)
    UIVisualEffectView *_capsuleGlass; // +0x10 (8B)
    UIVisualEffectView *_extraCircleGlass; // +0x18 (8B)
    UIButton *_extraCircleBtn; // +0x20 (8B)
    UIVisualEffectView *_extraSearchGlass; // +0x28 (8B)
    UIButton *_extraSearchBtn; // +0x30 (8B)
    TKKSOrbitalRimGlowView *_capsuleRim; // +0x38 (8B)
    TKKSOrbitalRimGlowView *_extraCircleRim; // +0x40 (8B)
    TKKSOrbitalRimGlowView *_extraSearchRim; // +0x48 (8B)
    NSMutableArray *_slotButtons; // +0x50 (8B)
    NSMutableArray *_iconBgViews; // +0x58 (8B)
    NSMutableArray *_slotIDs; // +0x60 (8B)
    UIImageView *_meAvatarIV; // +0x68 (8B)
    UIView *_meAvatarInsRing; // +0x70 (8B)
    UIImageView *_collapsedAvatarIV; // +0x78 (8B)
    UIVisualEffectView *_dragHighlightBubble; // +0x80 (8B)
    UIPanGestureRecognizer *_slidePanGesture; // +0x88 (8B)
    UILongPressGestureRecognizer *_slideHoldGesture; // +0x90 (8B)
    UISelectionFeedbackGenerator *_slideHaptic; // +0x98 (8B)
    double _dragRubberBandY; // +0xa0 (8B)
    UILabel *_msgBadgeLbl; // +0xa8 (8B)
    UILabel *_friendBadgeLbl; // +0xb0 (8B)
    UIImage *_cachedAvatar; // +0xb8 (8B)
    NSString *_fetchedAvatarURL; // +0xc0 (8B)
    NSInteger _selectedSlot; // +0xc8 (8B)
    NSInteger _hoverSlotIndex; // +0xd0 (8B)
    NSTimer *_collapseTimer; // +0xd8 (8B)
    NSString *_lastSyncSignature; // +0xe0 (8B)
    CGRect _expandedCapsuleFrame; // +0xe8 (32B)
    CGRect _expandedExtraFrame; // +0x108 (32B)
    CGRect _expandedSearchFrame; // +0x128 (32B)
}
@property (nonatomic, strong) UIVisualEffectView *capsuleGlass;
@property (nonatomic, strong) UIVisualEffectView *extraCircleGlass;
@property (nonatomic, strong) UIButton *extraCircleBtn;
@property (nonatomic, strong) UIVisualEffectView *extraSearchGlass;
@property (nonatomic, strong) UIButton *extraSearchBtn;
@property (nonatomic, strong) TKKSOrbitalRimGlowView *capsuleRim;
@property (nonatomic, strong) TKKSOrbitalRimGlowView *extraCircleRim;
@property (nonatomic, strong) TKKSOrbitalRimGlowView *extraSearchRim;
@property (nonatomic, strong) NSMutableArray *slotButtons;
@property (nonatomic, strong) NSMutableArray *iconBgViews;
@property (nonatomic, strong) NSMutableArray *slotIDs;
@property (nonatomic, strong) UIImageView *meAvatarIV;
@property (nonatomic, strong) UIView *meAvatarInsRing;
@property (nonatomic, strong) UIImageView *collapsedAvatarIV;
@property (nonatomic, strong) UIVisualEffectView *dragHighlightBubble;
@property (nonatomic, strong) UIPanGestureRecognizer *slidePanGesture;
@property (nonatomic, strong) UILongPressGestureRecognizer *slideHoldGesture;
@property (nonatomic, strong) UISelectionFeedbackGenerator *slideHaptic;
@property (nonatomic) double dragRubberBandY;
@property (nonatomic, strong) UILabel *msgBadgeLbl;
@property (nonatomic, strong) UILabel *friendBadgeLbl;
@property (nonatomic, strong) UIImage *cachedAvatar;
@property (nonatomic, copy) NSString *fetchedAvatarURL;
@property (nonatomic) NSInteger selectedSlot;
@property (nonatomic) NSInteger hoverSlotIndex;
@property (nonatomic) BOOL isDraggingSelect;
@property (nonatomic) BOOL isIdleCollapsed;
@property (nonatomic, strong) NSTimer *collapseTimer;
@property (nonatomic) CGRect expandedCapsuleFrame;
@property (nonatomic) CGRect expandedExtraFrame;
@property (nonatomic) CGRect expandedSearchFrame;
@property (nonatomic) BOOL glassReady;
@property (nonatomic) BOOL extraGlassReady;
@property (nonatomic) BOOL extraSearchGlassReady;
@property (nonatomic, copy) NSString *lastSyncSignature;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x488c94
- (void)dealloc; // IMP: 0x4891b8
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x489214
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x48932c
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x4893e4
- (void)handleAvatarChange:(id)arg1; // IMP: 0x489430
- (void)fetchMyAvatarIfNeeded; // IMP: 0x48945c
- (void)resetAutoCollapseTimer; // IMP: 0x4897a8
- (void)setIdleCollapsed:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x4898a8
- (void)handleCollapsedExpandTap; // IMP: 0x489e4c
- (void)applyDragBubbleMaterial; // IMP: 0x489e94
- (double)clampedIndicatorCenterY:(double)arg1 outRubberBand:(double *)arg2; // IMP: 0x48a008
- (void)applyHoverSlotVisual:(NSInteger)arg1 animated:(BOOL)arg2; // IMP: 0x48a130
- (void)beginInteractiveSlideAtY:(double)arg1; // IMP: 0x48a258
- (void)updateInteractiveSlideAtY:(double)arg1 velocityY:(double)arg2; // IMP: 0x48a5b4
- (void)endInteractiveSlideAndCommit:(BOOL)arg1; // IMP: 0x48a714
- (void)handleSlidePan:(id)arg1; // IMP: 0x48a8d8
- (void)handleLongPressSlide:(id)arg1; // IMP: 0x48a970
- (NSInteger)slotIndexForPointY:(double)arg1; // IMP: 0x48aa18
- (void)rebuildAndSync; // IMP: 0x48aad8
- (void)updateSlotIconsWithStyle:(NSInteger)arg1 badgeText:(id)arg2 insHome:(BOOL)arg3 overrideIndex:(NSInteger)arg4; // IMP: 0x48ca40
- (void)syncSingleRim:(id *)arg1 forHost:(id)arg2 enabled:(BOOL)arg3 cornerRadius:(double)arg4; // IMP: 0x48d4bc
- (void)syncMarqueeRims; // IMP: 0x48d5f4
- (void)triggerSlotID:(NSInteger)arg1; // IMP: 0x48d810
- (void)handleSlotTap:(id)arg1; // IMP: 0x48d978
- (void)applyDynamicSideLeft:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x48da38
- (void)handleExtraCircleTap; // IMP: 0x48db80
- (void)handleExtraSearchTap; // IMP: 0x48dc10
- (id)capsuleGlass; // IMP: 0x48dc78
- (void)setCapsuleGlass:(id)arg1; // IMP: 0x48dc84
- (id)extraCircleGlass; // IMP: 0x48dcb0
- (void)setExtraCircleGlass:(id)arg1; // IMP: 0x48dcbc
- (id)extraCircleBtn; // IMP: 0x48dce8
- (void)setExtraCircleBtn:(id)arg1; // IMP: 0x48dcf4
- (id)extraSearchGlass; // IMP: 0x48dd20
- (void)setExtraSearchGlass:(id)arg1; // IMP: 0x48dd2c
- (id)extraSearchBtn; // IMP: 0x48dd58
- (void)setExtraSearchBtn:(id)arg1; // IMP: 0x48dd64
- (id)capsuleRim; // IMP: 0x48dd90
- (void)setCapsuleRim:(id)arg1; // IMP: 0x48dd9c
- (id)extraCircleRim; // IMP: 0x48ddc8
- (void)setExtraCircleRim:(id)arg1; // IMP: 0x48ddd4
- (id)extraSearchRim; // IMP: 0x48de00
- (void)setExtraSearchRim:(id)arg1; // IMP: 0x48de0c
- (id)slotButtons; // IMP: 0x48de38
- (void)setSlotButtons:(id)arg1; // IMP: 0x48de44
- (id)iconBgViews; // IMP: 0x48de70
- (void)setIconBgViews:(id)arg1; // IMP: 0x48de7c
- (id)slotIDs; // IMP: 0x48dea8
- (void)setSlotIDs:(id)arg1; // IMP: 0x48deb4
- (id)meAvatarIV; // IMP: 0x48dee0
- (void)setMeAvatarIV:(id)arg1; // IMP: 0x48deec
- (id)meAvatarInsRing; // IMP: 0x48df18
- (void)setMeAvatarInsRing:(id)arg1; // IMP: 0x48df24
- (id)collapsedAvatarIV; // IMP: 0x48df50
- (void)setCollapsedAvatarIV:(id)arg1; // IMP: 0x48df5c
- (id)dragHighlightBubble; // IMP: 0x48df88
- (void)setDragHighlightBubble:(id)arg1; // IMP: 0x48df94
- (id)slidePanGesture; // IMP: 0x48dfc0
- (void)setSlidePanGesture:(id)arg1; // IMP: 0x48dfcc
- (id)slideHoldGesture; // IMP: 0x48dff8
- (void)setSlideHoldGesture:(id)arg1; // IMP: 0x48e004
- (id)slideHaptic; // IMP: 0x48e030
- (void)setSlideHaptic:(id)arg1; // IMP: 0x48e03c
- (double)dragRubberBandY; // IMP: 0x48e068
- (void)setDragRubberBandY:(double)arg1; // IMP: 0x48e074
- (id)msgBadgeLbl; // IMP: 0x48e080
- (void)setMsgBadgeLbl:(id)arg1; // IMP: 0x48e08c
- (id)friendBadgeLbl; // IMP: 0x48e0b8
- (void)setFriendBadgeLbl:(id)arg1; // IMP: 0x48e0c4
- (id)cachedAvatar; // IMP: 0x48e0f0
- (void)setCachedAvatar:(id)arg1; // IMP: 0x48e0fc
- (id)fetchedAvatarURL; // IMP: 0x48e128
- (void)setFetchedAvatarURL:(id)arg1; // IMP: 0x48e134
- (NSInteger)selectedSlot; // IMP: 0x48e140
- (void)setSelectedSlot:(NSInteger)arg1; // IMP: 0x48e14c
- (NSInteger)hoverSlotIndex; // IMP: 0x48e158
- (void)setHoverSlotIndex:(NSInteger)arg1; // IMP: 0x48e164
- (BOOL)isDraggingSelect; // IMP: 0x48e170
- (void)setIsDraggingSelect:(BOOL)arg1; // IMP: 0x48e17c
- (BOOL)isIdleCollapsed; // IMP: 0x48e188
- (void)setIsIdleCollapsed:(BOOL)arg1; // IMP: 0x48e194
- (id)collapseTimer; // IMP: 0x48e1a0
- (void)setCollapseTimer:(id)arg1; // IMP: 0x48e1ac
- (CGRect)expandedCapsuleFrame; // IMP: 0x48e1d8
- (void)setExpandedCapsuleFrame:(CGRect)arg1; // IMP: 0x48e1e4
- (CGRect)expandedExtraFrame; // IMP: 0x48e1f0
- (void)setExpandedExtraFrame:(CGRect)arg1; // IMP: 0x48e1fc
- (CGRect)expandedSearchFrame; // IMP: 0x48e208
- (void)setExpandedSearchFrame:(CGRect)arg1; // IMP: 0x48e214
- (BOOL)glassReady; // IMP: 0x48e220
- (void)setGlassReady:(BOOL)arg1; // IMP: 0x48e22c
- (BOOL)extraGlassReady; // IMP: 0x48e238
- (void)setExtraGlassReady:(BOOL)arg1; // IMP: 0x48e244
- (BOOL)extraSearchGlassReady; // IMP: 0x48e250
- (void)setExtraSearchGlassReady:(BOOL)arg1; // IMP: 0x48e25c
- (id)lastSyncSignature; // IMP: 0x48e268
- (void)setLastSyncSignature:(id)arg1; // IMP: 0x48e274
@end

// Binary Class Addr: 0x889030 | Module: DI/Features | Size: 72 bytes
@interface DIDuoDockLiveAdjustVC : UIViewController <UIGestureRecognizerDelegate> {
@public
    UIVisualEffectView *_panelGlass; // +0x8 (8B)
    UISegmentedControl *_sideSeg; // +0x10 (8B)
    UISlider *_scaleSlider; // +0x18 (8B)
    UISlider *_xSlider; // +0x20 (8B)
    UISlider *_ySlider; // +0x28 (8B)
    UILabel *_scaleValLbl; // +0x30 (8B)
    UILabel *_xValLbl; // +0x38 (8B)
    UILabel *_yValLbl; // +0x40 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *panelGlass;
@property (nonatomic, strong) UISegmentedControl *sideSeg;
@property (nonatomic, strong) UISlider *scaleSlider;
@property (nonatomic, strong) UISlider *xSlider;
@property (nonatomic, strong) UISlider *ySlider;
@property (nonatomic, strong) UILabel *scaleValLbl;
@property (nonatomic, strong) UILabel *xValLbl;
@property (nonatomic, strong) UILabel *yValLbl;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x4a50e0
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x4a5650
- (void)handlePanelPan:(id)arg1; // IMP: 0x4a566c
- (id)addSliderRowTitle:(id)arg1 y:(double)arg2 min:(float)arg3 max:(float)arg4 val:(float)arg5 outValLabel:(id *)arg6 width:(double)arg7; // IMP: 0x4a56c0
- (void)syncLabels; // IMP: 0x4a58a0
- (void)handleChanged; // IMP: 0x4a59b4
- (void)handleReset; // IMP: 0x4a5aa0
- (void)handleDone; // IMP: 0x4a5b24
- (id)panelGlass; // IMP: 0x4a5b6c
- (void)setPanelGlass:(id)arg1; // IMP: 0x4a5b78
- (id)sideSeg; // IMP: 0x4a5ba4
- (void)setSideSeg:(id)arg1; // IMP: 0x4a5bb0
- (id)scaleSlider; // IMP: 0x4a5bdc
- (void)setScaleSlider:(id)arg1; // IMP: 0x4a5be8
- (id)xSlider; // IMP: 0x4a5c14
- (void)setXSlider:(id)arg1; // IMP: 0x4a5c20
- (id)ySlider; // IMP: 0x4a5c4c
- (void)setYSlider:(id)arg1; // IMP: 0x4a5c58
- (id)scaleValLbl; // IMP: 0x4a5c84
- (void)setScaleValLbl:(id)arg1; // IMP: 0x4a5c90
- (id)xValLbl; // IMP: 0x4a5cbc
- (void)setXValLbl:(id)arg1; // IMP: 0x4a5cc8
- (id)yValLbl; // IMP: 0x4a5cf4
- (void)setYValLbl:(id)arg1; // IMP: 0x4a5d00
@end

// Binary Class Addr: 0x8892d8 | Module: DI/Settings | Size: 32 bytes
@interface DIInlineChoiceMeta : NSObject {
@public
    NSString *_key; // +0x8 (8B)
    NSArray *_options; // +0x10 (8B)
    id /* block */ _selectIndex; // +0x18 (8B)
}
@property (nonatomic, copy) NSString *key;
@property (nonatomic, copy) NSArray *options;
@property (nonatomic, copy) id /* block */ selectIndex;
- (id)key; // IMP: 0x4afe74
- (void)setKey:(id)arg1; // IMP: 0x4afe78
- (id)options; // IMP: 0x4afe7c
- (void)setOptions:(id)arg1; // IMP: 0x4afe80
- (id /* block */)selectIndex; // IMP: 0x4afe84
- (void)setSelectIndex:(id /* block */)arg1; // IMP: 0x4afe88
@end

// Binary Class Addr: 0x889300 | Module: DI/Features | Size: 56 bytes
@interface DISegmentedPillControl : UIView {
@public
    BOOL _enabled; // +0x8 (1B)
    UIView *_thumbView; // +0x10 (8B)
    NSMutableArray *_buttons; // +0x18 (8B)
    NSArray *_options; // +0x20 (8B)
    NSInteger _selectedIndex; // +0x28 (8B)
    id /* block */ _onSelect; // +0x30 (8B)
}
@property (nonatomic, strong) UIView *thumbView;
@property (nonatomic, strong) NSMutableArray *buttons;
@property (nonatomic, copy) NSArray *options;
@property (nonatomic) NSInteger selectedIndex;
@property (nonatomic) BOOL enabled;
@property (nonatomic, copy) id /* block */ onSelect;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x4afeac
- (void)configureWithOptions:(id)arg1 selectedIndex:(NSInteger)arg2 enabled:(BOOL)arg3; // IMP: 0x4b0068
- (void)updateTitleStyles; // IMP: 0x4b0224
- (double)preferredWidth; // IMP: 0x4b030c
- (void)layoutSubviews; // IMP: 0x4b0494
- (void)handleSegmentTap:(id)arg1; // IMP: 0x4b0590
- (id)thumbView; // IMP: 0x4b0664
- (void)setThumbView:(id)arg1; // IMP: 0x4b0670
- (id)buttons; // IMP: 0x4b069c
- (void)setButtons:(id)arg1; // IMP: 0x4b06a8
- (id)options; // IMP: 0x4b06d4
- (void)setOptions:(id)arg1; // IMP: 0x4b06e0
- (NSInteger)selectedIndex; // IMP: 0x4b06ec
- (void)setSelectedIndex:(NSInteger)arg1; // IMP: 0x4b06f8
- (BOOL)enabled; // IMP: 0x4b0704
- (void)setEnabled:(BOOL)arg1; // IMP: 0x4b0710
- (id /* block */)onSelect; // IMP: 0x4b071c
- (void)setOnSelect:(id /* block */)arg1; // IMP: 0x4b0728
@end

// Binary Class Addr: 0x8893a0 | Module: DI/Settings | Size: 64 bytes
@interface DISettingsChoiceSheet : UIViewController {
@public
    NSString *_sheetTitle; // +0x8 (8B)
    NSArray *_options; // +0x10 (8B)
    NSInteger _selectedIndex; // +0x18 (8B)
    id /* block */ _onPick; // +0x20 (8B)
    UIView *_dimView; // +0x28 (8B)
    UIView *_panelView; // +0x30 (8B)
    double _panelHeight; // +0x38 (8B)
}
@property (nonatomic, copy) NSString *sheetTitle;
@property (nonatomic, copy) NSArray *options;
@property (nonatomic) NSInteger selectedIndex;
@property (nonatomic, copy) id /* block */ onPick;
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIView *panelView;
@property (nonatomic) double panelHeight;
- (id)initWithTitle:(id)arg1 options:(id)arg2 selectedIndex:(NSInteger)arg3 onPick:(id /* block */)arg4; // IMP: 0x4b08f4
- (void)viewDidLoad; // IMP: 0x4b098c
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x4b13bc
- (void)dismissWithCompletion:(id /* block */)arg1; // IMP: 0x4b1458
- (void)handleOptionTap:(id)arg1; // IMP: 0x4b1514
- (void)handleCancel; // IMP: 0x4b1580
- (id)sheetTitle; // IMP: 0x4b1588
- (void)setSheetTitle:(id)arg1; // IMP: 0x4b1594
- (id)options; // IMP: 0x4b15a0
- (void)setOptions:(id)arg1; // IMP: 0x4b15ac
- (NSInteger)selectedIndex; // IMP: 0x4b15b8
- (void)setSelectedIndex:(NSInteger)arg1; // IMP: 0x4b15c4
- (id /* block */)onPick; // IMP: 0x4b15d0
- (void)setOnPick:(id /* block */)arg1; // IMP: 0x4b15dc
- (id)dimView; // IMP: 0x4b15e8
- (void)setDimView:(id)arg1; // IMP: 0x4b15f4
- (id)panelView; // IMP: 0x4b1620
- (void)setPanelView:(id)arg1; // IMP: 0x4b162c
- (double)panelHeight; // IMP: 0x4b1658
- (void)setPanelHeight:(double)arg1; // IMP: 0x4b1664
@end

// Binary Class Addr: 0x889440 | Module: DI/Settings | Size: 112 bytes
@interface DISettingsSliderSheet : UIViewController {
@public
    NSString *_sheetTitle; // +0x8 (8B)
    NSString *_unit; // +0x10 (8B)
    NSInteger _minVal; // +0x18 (8B)
    NSInteger _maxVal; // +0x20 (8B)
    NSInteger _defaultVal; // +0x28 (8B)
    NSInteger _currentVal; // +0x30 (8B)
    id /* block */ _onLiveChange; // +0x38 (8B)
    id /* block */ _onDone; // +0x40 (8B)
    UIView *_dimView; // +0x48 (8B)
    UIView *_panelView; // +0x50 (8B)
    UIButton *_valuePillBtn; // +0x58 (8B)
    DIInsRulerSlider *_rulerSlider; // +0x60 (8B)
    double _panelHeight; // +0x68 (8B)
}
@property (nonatomic, copy) NSString *sheetTitle;
@property (nonatomic, copy) NSString *unit;
@property (nonatomic) NSInteger minVal;
@property (nonatomic) NSInteger maxVal;
@property (nonatomic) NSInteger defaultVal;
@property (nonatomic) NSInteger currentVal;
@property (nonatomic, copy) id /* block */ onLiveChange;
@property (nonatomic, copy) id /* block */ onDone;
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIView *panelView;
@property (nonatomic, strong) UIButton *valuePillBtn;
@property (nonatomic, strong) DIInsRulerSlider *rulerSlider;
@property (nonatomic) double panelHeight;
- (id)initWithTitle:(id)arg1 min:(NSInteger)arg2 max:(NSInteger)arg3 defaultVal:(NSInteger)arg4 current:(NSInteger)arg5 unit:(id)arg6 onLiveChange:(id /* block */)arg7 onDone:(id /* block */)arg8; // IMP: 0x4b203c
- (id)formattedValue:(NSInteger)arg1; // IMP: 0x4b2140
- (void)applyNewValue:(NSInteger)arg1 notify:(BOOL)arg2; // IMP: 0x4b2198
- (void)viewDidLoad; // IMP: 0x4b2284
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x4b2e08
- (void)handleStepMinus; // IMP: 0x4b2ea4
- (void)handleStepPlus; // IMP: 0x4b2ec8
- (void)handleTapValueInput; // IMP: 0x4b2eec
- (void)handleReset; // IMP: 0x4b306c
- (void)handleDone; // IMP: 0x4b3094
- (id)sheetTitle; // IMP: 0x4b3174
- (void)setSheetTitle:(id)arg1; // IMP: 0x4b3180
- (id)unit; // IMP: 0x4b318c
- (void)setUnit:(id)arg1; // IMP: 0x4b3198
- (NSInteger)minVal; // IMP: 0x4b31a4
- (void)setMinVal:(NSInteger)arg1; // IMP: 0x4b31b0
- (NSInteger)maxVal; // IMP: 0x4b31bc
- (void)setMaxVal:(NSInteger)arg1; // IMP: 0x4b31c8
- (NSInteger)defaultVal; // IMP: 0x4b31d4
- (void)setDefaultVal:(NSInteger)arg1; // IMP: 0x4b31e0
- (NSInteger)currentVal; // IMP: 0x4b31ec
- (void)setCurrentVal:(NSInteger)arg1; // IMP: 0x4b31f8
- (id /* block */)onLiveChange; // IMP: 0x4b3204
- (void)setOnLiveChange:(id /* block */)arg1; // IMP: 0x4b3210
- (id /* block */)onDone; // IMP: 0x4b321c
- (void)setOnDone:(id /* block */)arg1; // IMP: 0x4b3228
- (id)dimView; // IMP: 0x4b3234
- (void)setDimView:(id)arg1; // IMP: 0x4b3240
- (id)panelView; // IMP: 0x4b326c
- (void)setPanelView:(id)arg1; // IMP: 0x4b3278
- (id)valuePillBtn; // IMP: 0x4b32a4
- (void)setValuePillBtn:(id)arg1; // IMP: 0x4b32b0
- (id)rulerSlider; // IMP: 0x4b32dc
- (void)setRulerSlider:(id)arg1; // IMP: 0x4b32e8
- (double)panelHeight; // IMP: 0x4b3314
- (void)setPanelHeight:(double)arg1; // IMP: 0x4b3320
@end

// Binary Class Addr: 0x889490 | Module: DI/Settings | Size: 112 bytes
@interface DISettingsHeroCardView : UIView {
@public
    UIView *_cardView; // +0x8 (8B)
    UIView *_emblemPlate; // +0x10 (8B)
    UIImageView *_emblemIcon; // +0x18 (8B)
    UILabel *_brandLabel; // +0x20 (8B)
    UILabel *_douyinIDLabel; // +0x28 (8B)
    UILabel *_bioLabel; // +0x30 (8B)
    UIButton *_updateBannerBtn; // +0x38 (8B)
    NSString *_cachedUpdateURL; // +0x40 (8B)
    NSString *_accountNickname; // +0x48 (8B)
    NSString *_accountDouyinID; // +0x50 (8B)
    NSString *_accountBio; // +0x58 (8B)
    AWESettingItemModel *_masterItem; // +0x60 (8B)
    id /* block */ _onToggleChanged; // +0x68 (8B)
}
@property (nonatomic, strong) UIView *cardView;
@property (nonatomic, strong) UIView *emblemPlate;
@property (nonatomic, strong) UIImageView *emblemIcon;
@property (nonatomic, strong) UILabel *brandLabel;
@property (nonatomic, strong) UILabel *douyinIDLabel;
@property (nonatomic, strong) UILabel *bioLabel;
@property (nonatomic, strong) UIButton *updateBannerBtn;
@property (nonatomic, copy) NSString *cachedUpdateURL;
@property (nonatomic, copy) NSString *accountNickname;
@property (nonatomic, copy) NSString *accountDouyinID;
@property (nonatomic, copy) NSString *accountBio;
@property (nonatomic, strong) AWESettingItemModel *masterItem;
@property (nonatomic, copy) id /* block */ onToggleChanged;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x4b35f4
- (void)loadAvatarFromURLString:(id)arg1; // IMP: 0x4b39ec
- (void)applyLayerAppearance; // IMP: 0x4b3be4
- (void)refreshState; // IMP: 0x4b47ac
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x4b485c
- (void)handleEmblemLongPress:(id)arg1; // IMP: 0x4b4898
- (void)handleEmblemTap; // IMP: 0x4b48e0
- (void)handleNicknameTap; // IMP: 0x4b4944
- (void)handleDouyinIDTap; // IMP: 0x4b49ec
- (void)handleBioTap; // IMP: 0x4b4a94
- (void)handleUpdateBannerTap; // IMP: 0x4b4b3c
- (double)preferredHeightForWidth:(double)arg1; // IMP: 0x4b4c48
- (void)layoutSubviews; // IMP: 0x4b4d00
- (id)cardView; // IMP: 0x4b4fe4
- (void)setCardView:(id)arg1; // IMP: 0x4b4ff0
- (id)emblemPlate; // IMP: 0x4b501c
- (void)setEmblemPlate:(id)arg1; // IMP: 0x4b5028
- (id)emblemIcon; // IMP: 0x4b5054
- (void)setEmblemIcon:(id)arg1; // IMP: 0x4b5060
- (id)brandLabel; // IMP: 0x4b508c
- (void)setBrandLabel:(id)arg1; // IMP: 0x4b5098
- (id)douyinIDLabel; // IMP: 0x4b50c4
- (void)setDouyinIDLabel:(id)arg1; // IMP: 0x4b50d0
- (id)bioLabel; // IMP: 0x4b50fc
- (void)setBioLabel:(id)arg1; // IMP: 0x4b5108
- (id)updateBannerBtn; // IMP: 0x4b5134
- (void)setUpdateBannerBtn:(id)arg1; // IMP: 0x4b5140
- (id)cachedUpdateURL; // IMP: 0x4b516c
- (void)setCachedUpdateURL:(id)arg1; // IMP: 0x4b5178
- (id)accountNickname; // IMP: 0x4b5184
- (void)setAccountNickname:(id)arg1; // IMP: 0x4b5190
- (id)accountDouyinID; // IMP: 0x4b519c
- (void)setAccountDouyinID:(id)arg1; // IMP: 0x4b51a8
- (id)accountBio; // IMP: 0x4b51b4
- (void)setAccountBio:(id)arg1; // IMP: 0x4b51c0
- (id)masterItem; // IMP: 0x4b51cc
- (void)setMasterItem:(id)arg1; // IMP: 0x4b51d8
- (id /* block */)onToggleChanged; // IMP: 0x4b5204
- (void)setOnToggleChanged:(id /* block */)arg1; // IMP: 0x4b5210
@end

// Binary Class Addr: 0x8894e0 | Module: DI/Settings | Size: 112 bytes
@interface DISettingsRowCell : UITableViewCell {
@public
    UIView *_cardBg; // +0x8 (8B)
    UIImageView *_iconView; // +0x10 (8B)
    UILabel *_titleLbl; // +0x18 (8B)
    UIButton *_infoBtn; // +0x20 (8B)
    UILabel *_detailPill; // +0x28 (8B)
    UIImageView *_chevronView; // +0x30 (8B)
    UISwitch *_toggleSwitch; // +0x38 (8B)
    DISegmentedPillControl *_segmentPill; // +0x40 (8B)
    UIButton *_menuChoiceBtn; // +0x48 (8B)
    UIView *_sepLine; // +0x50 (8B)
    AWESettingItemModel *_boundItem; // +0x58 (8B)
    NSInteger _cardPosition; // +0x60 (8B)
    UILongPressGestureRecognizer *_rowLongPressGR; // +0x68 (8B)
}
@property (nonatomic, strong) UIView *cardBg;
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UILabel *titleLbl;
@property (nonatomic, strong) UIButton *infoBtn;
@property (nonatomic, strong) UILabel *detailPill;
@property (nonatomic, strong) UIImageView *chevronView;
@property (nonatomic, strong) UISwitch *toggleSwitch;
@property (nonatomic, strong) DISegmentedPillControl *segmentPill;
@property (nonatomic, strong) UIButton *menuChoiceBtn;
@property (nonatomic, strong) UIView *sepLine;
@property (nonatomic, strong) AWESettingItemModel *boundItem;
@property (nonatomic) NSInteger cardPosition;
@property (nonatomic, strong) UILongPressGestureRecognizer *rowLongPressGR;
+ (double)preferredHeightForItem:(id)arg1 tableWidth:(double)arg2; // IMP: 0x4bea74
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x4bbfb8
- (void)setHighlighted:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x4bc4ec
- (void)handleRowLongPress:(id)arg1; // IMP: 0x4bc6cc
- (void)configureWithItem:(id)arg1 position:(NSInteger)arg2; // IMP: 0x4bc778
- (void)refreshAppearanceInPlaceExcludingSwitch:(id)arg1; // IMP: 0x4bd750
- (void)handleInfoTap; // IMP: 0x4bdae8
- (void)handleSwitchChanged:(id)arg1; // IMP: 0x4bdd40
- (void)layoutSubviews; // IMP: 0x4bdea8
- (id)cardBg; // IMP: 0x4be490
- (void)setCardBg:(id)arg1; // IMP: 0x4be49c
- (id)iconView; // IMP: 0x4be4c8
- (void)setIconView:(id)arg1; // IMP: 0x4be4d4
- (id)titleLbl; // IMP: 0x4be500
- (void)setTitleLbl:(id)arg1; // IMP: 0x4be50c
- (id)infoBtn; // IMP: 0x4be538
- (void)setInfoBtn:(id)arg1; // IMP: 0x4be544
- (id)detailPill; // IMP: 0x4be570
- (void)setDetailPill:(id)arg1; // IMP: 0x4be57c
- (id)chevronView; // IMP: 0x4be5a8
- (void)setChevronView:(id)arg1; // IMP: 0x4be5b4
- (id)toggleSwitch; // IMP: 0x4be5e0
- (void)setToggleSwitch:(id)arg1; // IMP: 0x4be5ec
- (id)segmentPill; // IMP: 0x4be618
- (void)setSegmentPill:(id)arg1; // IMP: 0x4be624
- (id)menuChoiceBtn; // IMP: 0x4be650
- (void)setMenuChoiceBtn:(id)arg1; // IMP: 0x4be65c
- (id)sepLine; // IMP: 0x4be688
- (void)setSepLine:(id)arg1; // IMP: 0x4be694
- (id)boundItem; // IMP: 0x4be6c0
- (void)setBoundItem:(id)arg1; // IMP: 0x4be6cc
- (NSInteger)cardPosition; // IMP: 0x4be6f8
- (void)setCardPosition:(NSInteger)arg1; // IMP: 0x4be704
- (id)rowLongPressGR; // IMP: 0x4be710
- (void)setRowLongPressGR:(id)arg1; // IMP: 0x4be71c
@end

// Binary Class Addr: 0x889558 | Module: DI/Settings | Size: 40 bytes
@interface DISearchEntry : NSObject {
@public
    AWESettingItemModel *_item; // +0x8 (8B)
    NSString *_searchableText; // +0x10 (8B)
    NSString *_categoryPath; // +0x18 (8B)
    DISettingsPage *_targetPage; // +0x20 (8B)
}
@property (nonatomic, strong) AWESettingItemModel *item;
@property (nonatomic, copy) NSString *searchableText;
@property (nonatomic, copy) NSString *categoryPath;
@property (nonatomic, strong) DISettingsPage *targetPage;
- (id)item; // IMP: 0x4bfb40
- (void)setItem:(id)arg1; // IMP: 0x4bfb44
- (id)searchableText; // IMP: 0x4bfb60
- (void)setSearchableText:(id)arg1; // IMP: 0x4bfb64
- (id)categoryPath; // IMP: 0x4bfb68
- (void)setCategoryPath:(id)arg1; // IMP: 0x4bfb6c
- (id)targetPage; // IMP: 0x4bfb70
- (void)setTargetPage:(id)arg1; // IMP: 0x4bfb74
@end

// Binary Class Addr: 0x889580 | Module: DI/Settings | Size: 16 bytes
@interface DISettingsBlockLayoutView : UIView {
@public
    id /* block */ _onLayout; // +0x8 (8B)
}
@property (nonatomic, copy) id /* block */ onLayout;
- (void)layoutSubviews; // IMP: 0x4bbe5c
- (id /* block */)onLayout; // IMP: 0x4bbeb8
- (void)setOnLayout:(id /* block */)arg1; // IMP: 0x4bbec4
@end

// Binary Class Addr: 0x8895d0 | Module: DI/Settings | Size: 200 bytes
@interface DISettingsViewController : UIViewController <UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate, UITextFieldDelegate> {
@public
    BOOL _isRootPage; // +0x8 (1B)
    BOOL _isSearching; // +0x9 (1B)
    BOOL _hasSavedNavState; // +0xa (1B)
    BOOL _prevNavBarHidden; // +0xb (1B)
    BOOL _hasPositionedTopOffset; // +0xc (1B)
    NSString *_pageTitle; // +0x10 (8B)
    NSString *_pageNote; // +0x18 (8B)
    NSString *_highlightKey; // +0x20 (8B)
    NSArray *_sections; // +0x28 (8B)
    NSArray *_filteredSections; // +0x30 (8B)
    NSArray *_searchIndex; // +0x38 (8B)
    NSMutableSet *_expandedSections; // +0x40 (8B)
    UIView *_searchCardView; // +0x48 (8B)
    UITextField *_searchField; // +0x50 (8B)
    UIButton *_searchClearBtn; // +0x58 (8B)
    UILabel *_emptySearchLabel; // +0x60 (8B)
    AWESettingItemModel *_heroMasterItem; // +0x68 (8B)
    UITableView *_tableView; // +0x70 (8B)
    UIView *_topBarView; // +0x78 (8B)
    TKKSFeatherMistView *_topBarMist; // +0x80 (8B)
    UIVisualEffectView *_topBarBlur; // +0x88 (8B)
    UIView *_topBarHairline; // +0x90 (8B)
    UIButton *_backButton; // +0x98 (8B)
    UILabel *_navTitleLabel; // +0xa0 (8B)
    UILabel *_footerSigLabel; // +0xa8 (8B)
    DISettingsHeroCardView *_heroCard; // +0xb0 (8B)
    id<UIGestureRecognizerDelegate> _prevPopDelegate; // +0xb8 (8B)
    NSArray *_cachedVisibleItems; // +0xc0 (8B)
}
@property (nonatomic, copy) NSString *pageTitle;
@property (nonatomic, copy) NSString *pageNote;
@property (nonatomic, copy) NSString *highlightKey;
@property (nonatomic) BOOL isRootPage;
@property (nonatomic, strong) NSArray *sections;
@property (nonatomic, strong) NSArray *filteredSections;
@property (nonatomic, strong) NSArray *searchIndex;
@property (nonatomic) BOOL isSearching;
@property (nonatomic, strong) NSMutableSet *expandedSections;
@property (nonatomic, strong) UIView *searchCardView;
@property (nonatomic, strong) UITextField *searchField;
@property (nonatomic, strong) UIButton *searchClearBtn;
@property (nonatomic, strong) UILabel *emptySearchLabel;
@property (nonatomic, strong) AWESettingItemModel *heroMasterItem;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIView *topBarView;
@property (nonatomic, strong) TKKSFeatherMistView *topBarMist;
@property (nonatomic, strong) UIVisualEffectView *topBarBlur;
@property (nonatomic, strong) UIView *topBarHairline;
@property (nonatomic, strong) UIButton *backButton;
@property (nonatomic, strong) UILabel *navTitleLabel;
@property (nonatomic, strong) UILabel *footerSigLabel;
@property (nonatomic, strong) DISettingsHeroCardView *heroCard;
@property (nonatomic) BOOL hasSavedNavState;
@property (nonatomic) BOOL prevNavBarHidden;
@property (nonatomic) BOOL hasPositionedTopOffset;
@property (nonatomic, weak) id<UIGestureRecognizerDelegate> prevPopDelegate;
@property (nonatomic, strong) NSArray *cachedVisibleItems;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithTitle:(id)arg1 sections:(id)arg2 note:(id)arg3 isRoot:(BOOL)arg4; // IMP: 0x4b52b0
- (void)applyThemeAppearance; // IMP: 0x4b537c
- (void)handlePluginThemeDidChange; // IMP: 0x4b574c
- (void)dealloc; // IMP: 0x4b5780
- (void)viewDidLoad; // IMP: 0x4b57cc
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x4b5c18
- (id)computeVisibleItemsInSection:(id)arg1; // IMP: 0x4b5e58
- (id)computeVisibleSnapshot; // IMP: 0x4b8064
- (id)visibleItemsForSectionIndex:(NSInteger)arg1; // IMP: 0x4b8120
- (id)visibleItemsInSection:(id)arg1; // IMP: 0x4b81e0
- (void)applyAnimatedVisibilityDiff; // IMP: 0x4b8290
- (void)scrollToAndHighlightKey:(id)arg1; // IMP: 0x4b873c
- (void)handleSearchResultLongPress:(id)arg1; // IMP: 0x4b89e0
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x4b8bc8
- (id)activeSections; // IMP: 0x4b8c7c
- (void)ensureSearchIndexLoaded; // IMP: 0x4b8cd0
- (void)handleSearchTextChanged; // IMP: 0x4b8d68
- (void)handleSearchClearTap; // IMP: 0x4b910c
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x4b914c
- (void)textFieldDidBeginEditing:(id)arg1; // IMP: 0x4b9164
- (void)textFieldDidEndEditing:(id)arg1; // IMP: 0x4b919c
- (void)buildTableHeaderAndFooter; // IMP: 0x4b91d4
- (void)viewDidLayoutSubviews; // IMP: 0x4b9be0
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x4b9f1c
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x4ba074
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x4ba174
- (void)handleBackTap; // IMP: 0x4ba1c0
- (void)reloadSettingsUI; // IMP: 0x4ba278
- (void)scrollViewDidScroll:(id)arg1; // IMP: 0x4ba8d4
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x4ba980
- (BOOL)isSectionCollapsible:(id)arg1; // IMP: 0x4ba9fc
- (BOOL)isSectionExpanded:(id)arg1; // IMP: 0x4baa54
- (void)handleToggleCollapsibleSection:(id)arg1; // IMP: 0x4baacc
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x4bac24
- (double)tableView:(id)arg1 heightForRowAtIndexPath:(id)arg2; // IMP: 0x4bac54
- (double)tableView:(id)arg1 heightForHeaderInSection:(NSInteger)arg2; // IMP: 0x4bad3c
- (id)tableView:(id)arg1 viewForHeaderInSection:(NSInteger)arg2; // IMP: 0x4bae08
- (double)tableView:(id)arg1 heightForFooterInSection:(NSInteger)arg2; // IMP: 0x4bb2c0
- (id)tableView:(id)arg1 viewForFooterInSection:(NSInteger)arg2; // IMP: 0x4bb438
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x4bb648
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x4bb730
- (id)pageTitle; // IMP: 0x4bb878
- (void)setPageTitle:(id)arg1; // IMP: 0x4bb884
- (id)pageNote; // IMP: 0x4bb890
- (void)setPageNote:(id)arg1; // IMP: 0x4bb89c
- (id)highlightKey; // IMP: 0x4bb8a8
- (void)setHighlightKey:(id)arg1; // IMP: 0x4bb8b4
- (BOOL)isRootPage; // IMP: 0x4bb8c0
- (void)setIsRootPage:(BOOL)arg1; // IMP: 0x4bb8cc
- (id)sections; // IMP: 0x4bb8d8
- (void)setSections:(id)arg1; // IMP: 0x4bb8e4
- (id)filteredSections; // IMP: 0x4bb910
- (void)setFilteredSections:(id)arg1; // IMP: 0x4bb91c
- (id)searchIndex; // IMP: 0x4bb948
- (void)setSearchIndex:(id)arg1; // IMP: 0x4bb954
- (BOOL)isSearching; // IMP: 0x4bb980
- (void)setIsSearching:(BOOL)arg1; // IMP: 0x4bb98c
- (id)expandedSections; // IMP: 0x4bb998
- (void)setExpandedSections:(id)arg1; // IMP: 0x4bb9a4
- (id)searchCardView; // IMP: 0x4bb9d0
- (void)setSearchCardView:(id)arg1; // IMP: 0x4bb9dc
- (id)searchField; // IMP: 0x4bba08
- (void)setSearchField:(id)arg1; // IMP: 0x4bba14
- (id)searchClearBtn; // IMP: 0x4bba40
- (void)setSearchClearBtn:(id)arg1; // IMP: 0x4bba4c
- (id)emptySearchLabel; // IMP: 0x4bba78
- (void)setEmptySearchLabel:(id)arg1; // IMP: 0x4bba84
- (id)heroMasterItem; // IMP: 0x4bbab0
- (void)setHeroMasterItem:(id)arg1; // IMP: 0x4bbabc
- (id)tableView; // IMP: 0x4bbae8
- (void)setTableView:(id)arg1; // IMP: 0x4bbaf4
- (id)topBarView; // IMP: 0x4bbb20
- (void)setTopBarView:(id)arg1; // IMP: 0x4bbb2c
- (id)topBarMist; // IMP: 0x4bbb58
- (void)setTopBarMist:(id)arg1; // IMP: 0x4bbb64
- (id)topBarBlur; // IMP: 0x4bbb90
- (void)setTopBarBlur:(id)arg1; // IMP: 0x4bbb9c
- (id)topBarHairline; // IMP: 0x4bbbc8
- (void)setTopBarHairline:(id)arg1; // IMP: 0x4bbbd4
- (id)backButton; // IMP: 0x4bbc00
- (void)setBackButton:(id)arg1; // IMP: 0x4bbc0c
- (id)navTitleLabel; // IMP: 0x4bbc38
- (void)setNavTitleLabel:(id)arg1; // IMP: 0x4bbc44
- (id)footerSigLabel; // IMP: 0x4bbc70
- (void)setFooterSigLabel:(id)arg1; // IMP: 0x4bbc7c
- (id)heroCard; // IMP: 0x4bbca8
- (void)setHeroCard:(id)arg1; // IMP: 0x4bbcb4
- (BOOL)hasSavedNavState; // IMP: 0x4bbce0
- (void)setHasSavedNavState:(BOOL)arg1; // IMP: 0x4bbcec
- (BOOL)prevNavBarHidden; // IMP: 0x4bbcf8
- (void)setPrevNavBarHidden:(BOOL)arg1; // IMP: 0x4bbd04
- (BOOL)hasPositionedTopOffset; // IMP: 0x4bbd10
- (void)setHasPositionedTopOffset:(BOOL)arg1; // IMP: 0x4bbd1c
- (id)prevPopDelegate; // IMP: 0x4bbd28
- (void)setPrevPopDelegate:(id)arg1; // IMP: 0x4bbd44
- (id)cachedVisibleItems; // IMP: 0x4bbd54
- (void)setCachedVisibleItems:(id)arg1; // IMP: 0x4bbd60
@end

// Binary Class Addr: 0x8896e8 | Module: DI/Settings | Size: 16 bytes
@interface DIColorPickerRelay : NSObject <UIColorPickerViewControllerDelegate> {
@public
    id /* block */ _onPick; // +0x8 (8B)
}
@property (nonatomic, copy) id /* block */ onPick;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)colorPickerViewControllerDidSelectColor:(id)arg1; // IMP: 0x4c1b00
- (void)colorPickerViewControllerDidFinish:(id)arg1; // IMP: 0x4c1b6c
- (id /* block */)onPick; // IMP: 0x4c1bd8
- (void)setOnPick:(id /* block */)arg1; // IMP: 0x4c1bdc
@end

// Binary Class Addr: 0x889738 | Module: DI/Settings | Size: 24 bytes
@interface DISettingsRow : NSObject {
@public
    NSString *_key; // +0x8 (8B)
    NSString *_icon; // +0x10 (8B)
}
@property (nonatomic, copy) NSString *key;
@property (nonatomic, copy) NSString *icon;
- (id)key; // IMP: 0x4c540c
- (void)setKey:(id)arg1; // IMP: 0x4c5410
- (id)icon; // IMP: 0x4c5414
- (void)setIcon:(id)arg1; // IMP: 0x4c5418
@end

// Binary Class Addr: 0x889788 | Module: DI/Settings | Size: 40 bytes
@interface DISettingsSection : NSObject {
@public
    BOOL _collapsible; // +0x8 (1B)
    NSString *_header; // +0x10 (8B)
    NSString *_footer; // +0x18 (8B)
    NSArray *_rows; // +0x20 (8B)
}
@property (nonatomic, copy) NSString *header;
@property (nonatomic, copy) NSString *footer;
@property (nonatomic, copy) NSArray *rows;
@property (nonatomic) BOOL collapsible;
- (id)header; // IMP: 0x4c5438
- (void)setHeader:(id)arg1; // IMP: 0x4c543c
- (id)footer; // IMP: 0x4c5440
- (void)setFooter:(id)arg1; // IMP: 0x4c5444
- (id)rows; // IMP: 0x4c5448
- (void)setRows:(id)arg1; // IMP: 0x4c544c
- (BOOL)collapsible; // IMP: 0x4c5450
- (void)setCollapsible:(BOOL)arg1; // IMP: 0x4c5454
@end

// Binary Class Addr: 0x8897d8 | Module: DI/Settings | Size: 48 bytes
@interface DISettingsPage : NSObject {
@public
    BOOL _disabled; // +0x8 (1B)
    NSString *_title; // +0x10 (8B)
    NSString *_icon; // +0x18 (8B)
    NSArray *_sections; // +0x20 (8B)
    NSString *_disabledDetail; // +0x28 (8B)
}
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *icon;
@property (nonatomic, copy) NSArray *sections;
@property (nonatomic) BOOL disabled;
@property (nonatomic, copy) NSString *disabledDetail;
- (id)title; // IMP: 0x4c5478
- (void)setTitle:(id)arg1; // IMP: 0x4c547c
- (id)icon; // IMP: 0x4c5480
- (void)setIcon:(id)arg1; // IMP: 0x4c5484
- (id)sections; // IMP: 0x4c5488
- (void)setSections:(id)arg1; // IMP: 0x4c548c
- (BOOL)disabled; // IMP: 0x4c5490
- (void)setDisabled:(BOOL)arg1; // IMP: 0x4c5494
- (id)disabledDetail; // IMP: 0x4c5498
- (void)setDisabledDetail:(id)arg1; // IMP: 0x4c549c
@end
