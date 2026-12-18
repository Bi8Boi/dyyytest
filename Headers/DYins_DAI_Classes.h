//
//  DYins_DAI_Classes.h
//  Subsystem [DAI] — 20 Classes Recovered from DYins.dylib
//
#pragma once
#import "DYinsProtocols.h"

// Binary Class Addr: 0x883130 | Module: DAI/AutoSpark | Size: 64 bytes
@interface DAISparkFriend : NSObject {
@public
    BOOL _selected; // +0x8 (1B)
    NSString *_uid; // +0x10 (8B)
    NSString *_secUid; // +0x18 (8B)
    NSString *_nickname; // +0x20 (8B)
    NSString *_remarkName; // +0x28 (8B)
    NSString *_uniqueId; // +0x30 (8B)
    NSString *_avatarURL; // +0x38 (8B)
}
@property (nonatomic, copy) NSString *uid;
@property (nonatomic, copy) NSString *secUid;
@property (nonatomic, copy) NSString *nickname;
@property (nonatomic, copy) NSString *remarkName;
@property (nonatomic, copy) NSString *uniqueId;
@property (nonatomic, copy) NSString *avatarURL;
@property (nonatomic) BOOL selected;
+ (id)fromDictionary:(id)arg1; // IMP: 0x19b848
- (id)displayTitle; // IMP: 0x19b510
- (id)toDictionary; // IMP: 0x19b67c
- (id)uid; // IMP: 0x19b7e4
- (void)setUid:(id)arg1; // IMP: 0x19b7e8
- (id)secUid; // IMP: 0x19b7ec
- (void)setSecUid:(id)arg1; // IMP: 0x19b7f0
- (id)nickname; // IMP: 0x19b7f4
- (void)setNickname:(id)arg1; // IMP: 0x19b7f8
- (id)remarkName; // IMP: 0x19b7fc
- (void)setRemarkName:(id)arg1; // IMP: 0x19b800
- (id)uniqueId; // IMP: 0x19b804
- (void)setUniqueId:(id)arg1; // IMP: 0x19b808
- (id)avatarURL; // IMP: 0x19b80c
- (void)setAvatarURL:(id)arg1; // IMP: 0x19b810
- (BOOL)selected; // IMP: 0x19b814
- (void)setSelected:(BOOL)arg1; // IMP: 0x19b818
@end

// Binary Class Addr: 0x883180 | Module: DAI/AutoSpark | Size: 80 bytes
@interface DAISparkFriendRowCell : UITableViewCell {
@public
    UIView *_cardView; // +0x8 (8B)
    UIImageView *_avatarView; // +0x10 (8B)
    UILabel *_avatarInitialLabel; // +0x18 (8B)
    UILabel *_nameLabel; // +0x20 (8B)
    UILabel *_subLabel; // +0x28 (8B)
    UILabel *_statusBadge; // +0x30 (8B)
    UIView *_checkOuter; // +0x38 (8B)
    UIImageView *_checkMarkIV; // +0x40 (8B)
    UIView *_sepLine; // +0x48 (8B)
}
@property (nonatomic, strong) UIView *cardView;
@property (nonatomic, strong) UIImageView *avatarView;
@property (nonatomic, strong) UILabel *avatarInitialLabel;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UILabel *subLabel;
@property (nonatomic, strong) UILabel *statusBadge;
@property (nonatomic, strong) UIView *checkOuter;
@property (nonatomic, strong) UIImageView *checkMarkIV;
@property (nonatomic, strong) UIView *sepLine;
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x19baf4
- (void)setHighlighted:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x19bec8
- (void)configureFriend:(id)arg1 sentTime:(id)arg2 avatar:(id)arg3 isSingle:(BOOL)arg4 isFirst:(BOOL)arg5 isLast:(BOOL)arg6; // IMP: 0x19bfc0
- (void)setAvatarImageSmooth:(id)arg1; // IMP: 0x19c634
- (void)layoutSubviews; // IMP: 0x19c690
- (id)cardView; // IMP: 0x19ca1c
- (void)setCardView:(id)arg1; // IMP: 0x19ca28
- (id)avatarView; // IMP: 0x19ca54
- (void)setAvatarView:(id)arg1; // IMP: 0x19ca60
- (id)avatarInitialLabel; // IMP: 0x19ca8c
- (void)setAvatarInitialLabel:(id)arg1; // IMP: 0x19ca98
- (id)nameLabel; // IMP: 0x19cac4
- (void)setNameLabel:(id)arg1; // IMP: 0x19cad0
- (id)subLabel; // IMP: 0x19cafc
- (void)setSubLabel:(id)arg1; // IMP: 0x19cb08
- (id)statusBadge; // IMP: 0x19cb34
- (void)setStatusBadge:(id)arg1; // IMP: 0x19cb40
- (id)checkOuter; // IMP: 0x19cb6c
- (void)setCheckOuter:(id)arg1; // IMP: 0x19cb78
- (id)checkMarkIV; // IMP: 0x19cba4
- (void)setCheckMarkIV:(id)arg1; // IMP: 0x19cbb0
- (id)sepLine; // IMP: 0x19cbdc
- (void)setSepLine:(id)arg1; // IMP: 0x19cbe8
@end

// Binary Class Addr: 0x8831d0 | Module: DAI/AutoSpark | Size: 152 bytes
@interface DAIAutoSparkTargetsVC : UIViewController <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate> {
@public
    BOOL _isScanning; // +0x8 (1B)
    BOOL _cancelRequested; // +0x9 (1B)
    UIView *_searchCardView; // +0x10 (8B)
    UITextField *_searchField; // +0x18 (8B)
    UIButton *_searchClearBtn; // +0x20 (8B)
    UITableView *_tableView; // +0x28 (8B)
    UIView *_statusDot; // +0x30 (8B)
    UILabel *_statusLabel; // +0x38 (8B)
    UIButton *_selectAllButton; // +0x40 (8B)
    UILabel *_selectedCountLabel; // +0x48 (8B)
    UIButton *_testSendButton; // +0x50 (8B)
    NSMutableArray *_friends; // +0x58 (8B)
    NSArray *_filteredFriends; // +0x60 (8B)
    NSMutableDictionary *_friendByUID; // +0x68 (8B)
    NSMutableSet *_selectedUIDs; // +0x70 (8B)
    NSCache *_avatarCache; // +0x78 (8B)
    id _followingManager; // +0x80 (8B)
    NSInteger _scannedFollowingTotal; // +0x88 (8B)
    NSInteger _scanGeneration; // +0x90 (8B)
}
@property (nonatomic, strong) UIView *searchCardView;
@property (nonatomic, strong) UITextField *searchField;
@property (nonatomic, strong) UIButton *searchClearBtn;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIView *statusDot;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UIButton *selectAllButton;
@property (nonatomic, strong) UILabel *selectedCountLabel;
@property (nonatomic, strong) UIButton *testSendButton;
@property (nonatomic, strong) NSMutableArray *friends;
@property (nonatomic, strong) NSArray *filteredFriends;
@property (nonatomic, strong) NSMutableDictionary *friendByUID;
@property (nonatomic, strong) NSMutableSet *selectedUIDs;
@property (nonatomic, strong) NSCache *avatarCache;
@property (nonatomic, strong) id followingManager;
@property (nonatomic) BOOL isScanning;
@property (nonatomic) BOOL cancelRequested;
@property (nonatomic) NSInteger scannedFollowingTotal;
@property (nonatomic) NSInteger scanGeneration;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x19ccb4
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x19ceb0
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x19cefc
- (id)makeTopBarCircleIconButton:(id)arg1 action:(SEL)arg2 accessibility:(id)arg3; // IMP: 0x19cf40
- (void)buildUI; // IMP: 0x19d140
- (void)rebuildFilteredList; // IMP: 0x19f338
- (void)handleSearchTextChanged; // IMP: 0x19f5b8
- (void)handleSearchClearTap; // IMP: 0x19f638
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x19f6a4
- (void)textFieldDidBeginEditing:(id)arg1; // IMP: 0x19f6bc
- (void)textFieldDidEndEditing:(id)arg1; // IMP: 0x19f700
- (void)persistSelection; // IMP: 0x19f744
- (void)refreshBottomBar; // IMP: 0x19f964
- (void)toggleSelectAll; // IMP: 0x19fce8
- (void)promptAddFriendManually; // IMP: 0x19fe4c
- (void)lookupAndAddManualFriend:(id)arg1; // IMP: 0x19ff20
- (void)searchAndAddManualFriendByKeyword:(id)arg1 applyBlock:(id /* block */)arg2; // IMP: 0x1a0128
- (void)testSendTapped; // IMP: 0x1a02ac
- (void)startScanMutualFriends; // IMP: 0x1a048c
- (void)finishMutualScanWithNote:(id)arg1; // IMP: 0x1a057c
- (BOOL)ingestUserObj:(id)arg1 forceMutual:(BOOL)arg2; // IMP: 0x1a0608
- (BOOL)ingestUserDict:(id)arg1 forceMutual:(BOOL)arg2; // IMP: 0x1a0a30
- (void)fetchIMSpotlightRelationMaxTime:(NSInteger)arg1 pageIdx:(NSInteger)arg2 gen:(NSInteger)arg3 myUID:(id)arg4 mySecUID:(id)arg5; // IMP: 0x1a0f04
- (void)fetchFriendListCursor:(NSInteger)arg1 pageIdx:(NSInteger)arg2 emptyStreak:(NSInteger)arg3 gen:(NSInteger)arg4 myUID:(id)arg5 mySecUID:(id)arg6; // IMP: 0x1a10f8
- (void)fetchNetworkFollowingMaxTime:(NSInteger)arg1 offset:(NSInteger)arg2 pageIdx:(NSInteger)arg3 stalePages:(NSInteger)arg4 gen:(NSInteger)arg5 myUID:(id)arg6 mySecUID:(id)arg7; // IMP: 0x1a1308
- (void)startNativeFollowingFallbackGen:(NSInteger)arg1 myUID:(id)arg2 mySecUID:(id)arg3; // IMP: 0x1a15c4
- (void)fetchNextNativePage:(NSInteger)arg1 gen:(NSInteger)arg2 myUID:(id)arg3 mySecUID:(id)arg4; // IMP: 0x1a16d8
- (double)tableView:(id)arg1 heightForHeaderInSection:(NSInteger)arg2; // IMP: 0x1a1968
- (id)tableView:(id)arg1 viewForHeaderInSection:(NSInteger)arg2; // IMP: 0x1a1974
- (double)tableView:(id)arg1 heightForRowAtIndexPath:(id)arg2; // IMP: 0x1a199c
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x1a19e4
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x1a1a10
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x1a1f04
- (id)searchCardView; // IMP: 0x1a2038
- (void)setSearchCardView:(id)arg1; // IMP: 0x1a2044
- (id)searchField; // IMP: 0x1a2070
- (void)setSearchField:(id)arg1; // IMP: 0x1a207c
- (id)searchClearBtn; // IMP: 0x1a20a8
- (void)setSearchClearBtn:(id)arg1; // IMP: 0x1a20b4
- (id)tableView; // IMP: 0x1a20e0
- (void)setTableView:(id)arg1; // IMP: 0x1a20ec
- (id)statusDot; // IMP: 0x1a2118
- (void)setStatusDot:(id)arg1; // IMP: 0x1a2124
- (id)statusLabel; // IMP: 0x1a2150
- (void)setStatusLabel:(id)arg1; // IMP: 0x1a215c
- (id)selectAllButton; // IMP: 0x1a2188
- (void)setSelectAllButton:(id)arg1; // IMP: 0x1a2194
- (id)selectedCountLabel; // IMP: 0x1a21c0
- (void)setSelectedCountLabel:(id)arg1; // IMP: 0x1a21cc
- (id)testSendButton; // IMP: 0x1a21f8
- (void)setTestSendButton:(id)arg1; // IMP: 0x1a2204
- (id)friends; // IMP: 0x1a2230
- (void)setFriends:(id)arg1; // IMP: 0x1a223c
- (id)filteredFriends; // IMP: 0x1a2268
- (void)setFilteredFriends:(id)arg1; // IMP: 0x1a2274
- (id)friendByUID; // IMP: 0x1a22a0
- (void)setFriendByUID:(id)arg1; // IMP: 0x1a22ac
- (id)selectedUIDs; // IMP: 0x1a22d8
- (void)setSelectedUIDs:(id)arg1; // IMP: 0x1a22e4
- (id)avatarCache; // IMP: 0x1a2310
- (void)setAvatarCache:(id)arg1; // IMP: 0x1a231c
- (id)followingManager; // IMP: 0x1a2348
- (void)setFollowingManager:(id)arg1; // IMP: 0x1a2354
- (BOOL)isScanning; // IMP: 0x1a2380
- (void)setIsScanning:(BOOL)arg1; // IMP: 0x1a238c
- (BOOL)cancelRequested; // IMP: 0x1a2398
- (void)setCancelRequested:(BOOL)arg1; // IMP: 0x1a23a4
- (NSInteger)scannedFollowingTotal; // IMP: 0x1a23b0
- (void)setScannedFollowingTotal:(NSInteger)arg1; // IMP: 0x1a23bc
- (NSInteger)scanGeneration; // IMP: 0x1a23c8
- (void)setScanGeneration:(NSInteger)arg1; // IMP: 0x1a23d4
@end

// Binary Class Addr: 0x883220 | Module: DAI/AutoSpark | Size: 16 bytes
@interface DAIAutoSparkStatusVC : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    UITableView *_tableView; // +0x8 (8B)
}
@property (nonatomic, strong) UITableView *tableView;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x1a8af0
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x1a8ffc
- (void)resetToday; // IMP: 0x1a9068
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x1a91a4
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x1a91a8
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x1a9208
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x1a925c
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x1a9500
- (id)tableView; // IMP: 0x1a956c
- (void)setTableView:(id)arg1; // IMP: 0x1a9578
@end

// Binary Class Addr: 0x8832e8 | Module: DAI/Joker | Size: 192 bytes
@interface DAIJokerTarget : NSObject {
@public
    BOOL _displayBuiltWithRealMe; // +0x8 (1B)
    NSString *_uid; // +0x10 (8B)
    NSString *_secUid; // +0x18 (8B)
    NSString *_nickname; // +0x20 (8B)
    NSString *_uniqueId; // +0x28 (8B)
    NSString *_signatureText; // +0x30 (8B)
    NSString *_avatarURL; // +0x38 (8B)
    NSString *_coverURL; // +0x40 (8B)
    NSString *_ipLocation; // +0x48 (8B)
    NSString *_city; // +0x50 (8B)
    NSString *_province; // +0x58 (8B)
    NSString *_customVerify; // +0x60 (8B)
    NSString *_enterpriseVerifyReason; // +0x68 (8B)
    NSInteger _verificationType; // +0x70 (8B)
    NSInteger _gender; // +0x78 (8B)
    NSString *_birthday; // +0x80 (8B)
    NSString *_schoolName; // +0x88 (8B)
    NSInteger _totalFavorited; // +0x90 (8B)
    NSInteger _followingCount; // +0x98 (8B)
    NSInteger _followerCount; // +0xa0 (8B)
    NSInteger _awemeCount; // +0xa8 (8B)
    id _rawTargetUserModel; // +0xb0 (8B)
    id _displayUserModel; // +0xb8 (8B)
}
@property (nonatomic, copy) NSString *uid;
@property (nonatomic, copy) NSString *secUid;
@property (nonatomic, copy) NSString *nickname;
@property (nonatomic, copy) NSString *uniqueId;
@property (nonatomic, copy) NSString *signatureText;
@property (nonatomic, copy) NSString *avatarURL;
@property (nonatomic, copy) NSString *coverURL;
@property (nonatomic, copy) NSString *ipLocation;
@property (nonatomic, copy) NSString *city;
@property (nonatomic, copy) NSString *province;
@property (nonatomic, copy) NSString *customVerify;
@property (nonatomic, copy) NSString *enterpriseVerifyReason;
@property (nonatomic) NSInteger verificationType;
@property (nonatomic) NSInteger gender;
@property (nonatomic, copy) NSString *birthday;
@property (nonatomic, copy) NSString *schoolName;
@property (nonatomic) NSInteger totalFavorited;
@property (nonatomic) NSInteger followingCount;
@property (nonatomic) NSInteger followerCount;
@property (nonatomic) NSInteger awemeCount;
@property (nonatomic) BOOL displayBuiltWithRealMe;
@property (nonatomic, strong) id rawTargetUserModel;
@property (nonatomic, strong) id displayUserModel;
+ (id)fromDictionary:(id)arg1; // IMP: 0x1ad61c
- (id)toDictionary; // IMP: 0x1ad0dc
- (id)uid; // IMP: 0x1ad4e0
- (void)setUid:(id)arg1; // IMP: 0x1ad4e4
- (id)secUid; // IMP: 0x1ad4e8
- (void)setSecUid:(id)arg1; // IMP: 0x1ad4ec
- (id)nickname; // IMP: 0x1ad4f0
- (void)setNickname:(id)arg1; // IMP: 0x1ad4f4
- (id)uniqueId; // IMP: 0x1ad4f8
- (void)setUniqueId:(id)arg1; // IMP: 0x1ad4fc
- (id)signatureText; // IMP: 0x1ad500
- (void)setSignatureText:(id)arg1; // IMP: 0x1ad504
- (id)avatarURL; // IMP: 0x1ad508
- (void)setAvatarURL:(id)arg1; // IMP: 0x1ad50c
- (id)coverURL; // IMP: 0x1ad510
- (void)setCoverURL:(id)arg1; // IMP: 0x1ad514
- (id)ipLocation; // IMP: 0x1ad518
- (void)setIpLocation:(id)arg1; // IMP: 0x1ad51c
- (id)city; // IMP: 0x1ad520
- (void)setCity:(id)arg1; // IMP: 0x1ad524
- (id)province; // IMP: 0x1ad528
- (void)setProvince:(id)arg1; // IMP: 0x1ad52c
- (id)customVerify; // IMP: 0x1ad530
- (void)setCustomVerify:(id)arg1; // IMP: 0x1ad534
- (id)enterpriseVerifyReason; // IMP: 0x1ad538
- (void)setEnterpriseVerifyReason:(id)arg1; // IMP: 0x1ad53c
- (NSInteger)verificationType; // IMP: 0x1ad540
- (void)setVerificationType:(NSInteger)arg1; // IMP: 0x1ad544
- (NSInteger)gender; // IMP: 0x1ad548
- (void)setGender:(NSInteger)arg1; // IMP: 0x1ad54c
- (id)birthday; // IMP: 0x1ad550
- (void)setBirthday:(id)arg1; // IMP: 0x1ad554
- (id)schoolName; // IMP: 0x1ad558
- (void)setSchoolName:(id)arg1; // IMP: 0x1ad55c
- (NSInteger)totalFavorited; // IMP: 0x1ad560
- (void)setTotalFavorited:(NSInteger)arg1; // IMP: 0x1ad564
- (NSInteger)followingCount; // IMP: 0x1ad568
- (void)setFollowingCount:(NSInteger)arg1; // IMP: 0x1ad56c
- (NSInteger)followerCount; // IMP: 0x1ad570
- (void)setFollowerCount:(NSInteger)arg1; // IMP: 0x1ad574
- (NSInteger)awemeCount; // IMP: 0x1ad578
- (void)setAwemeCount:(NSInteger)arg1; // IMP: 0x1ad57c
- (BOOL)displayBuiltWithRealMe; // IMP: 0x1ad580
- (void)setDisplayBuiltWithRealMe:(BOOL)arg1; // IMP: 0x1ad584
- (id)rawTargetUserModel; // IMP: 0x1ad588
- (void)setRawTargetUserModel:(id)arg1; // IMP: 0x1ad58c
- (id)displayUserModel; // IMP: 0x1ad5a8
- (void)setDisplayUserModel:(id)arg1; // IMP: 0x1ad5ac
@end

// Binary Class Addr: 0x883338 | Module: DAI/Joker | Size: 8 bytes
@interface DAIJokerQuickButtonTarget : NSObject {
@public
}
+ (id)shared; // IMP: 0x1b8bb4
- (void)quickJokerTapped; // IMP: 0x1adc3c
@end

// Binary Class Addr: 0x8833b0 | Module: DAI/LiveGift | Size: 24 bytes
@interface DAILiveRareGiftVaultVC : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    UITableView *_tableView; // +0x8 (8B)
    NSMutableArray *_items; // +0x10 (8B)
}
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *items;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x1b908c
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x1b9598
- (void)reloadVault; // IMP: 0x1b95e4
- (void)clearAll; // IMP: 0x1b965c
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x1b96ac
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x1b96d8
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x1b96dc
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x1b9994
- (id)tableView; // IMP: 0x1b9abc
- (void)setTableView:(id)arg1; // IMP: 0x1b9ac8
- (id)items; // IMP: 0x1b9af4
- (void)setItems:(id)arg1; // IMP: 0x1b9b00
@end

// Binary Class Addr: 0x883400 | Module: DAI/LiveGift | Size: 32 bytes
@interface DAILiveRareGiftOverlayCell : UITableViewCell {
@public
    UILabel *_titleLabel; // +0x8 (8B)
    UILabel *_subLabel; // +0x10 (8B)
    UILabel *_pillLabel; // +0x18 (8B)
}
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subLabel;
@property (nonatomic, strong) UILabel *pillLabel;
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x1bd004
- (void)layoutSubviews; // IMP: 0x1bd280
- (void)bindItem:(id)arg1; // IMP: 0x1bd3b8
- (id)titleLabel; // IMP: 0x1bd51c
- (void)setTitleLabel:(id)arg1; // IMP: 0x1bd528
- (id)subLabel; // IMP: 0x1bd554
- (void)setSubLabel:(id)arg1; // IMP: 0x1bd560
- (id)pillLabel; // IMP: 0x1bd58c
- (void)setPillLabel:(id)arg1; // IMP: 0x1bd598
@end

// Binary Class Addr: 0x883450 | Module: DAI/LiveGift | Size: 24 bytes
@interface DAILiveRareGiftOverlayPage : DY778LAPage {
@public
    NSArray *_items; // +0x8 (8B)
    DY778LAOverlay *_hostOverlay; // +0x10 (8B)
}
@property (nonatomic, copy) NSArray *items;
@property (nonatomic, weak) DY778LAOverlay *hostOverlay;
- (void)viewDidLoad; // IMP: 0x1bcac0
- (NSInteger)analysisTableStyle; // IMP: 0x1bcbd8
- (void)clearTapped; // IMP: 0x1bcbdc
- (void)reloadSnapshot; // IMP: 0x1bcc34
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x1bcd50
- (double)tableView:(id)arg1 heightForRowAtIndexPath:(id)arg2; // IMP: 0x1bcd7c
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x1bcdc0
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x1bce9c
- (id)items; // IMP: 0x1bcf90
- (void)setItems:(id)arg1; // IMP: 0x1bcf9c
- (id)hostOverlay; // IMP: 0x1bcfa8
- (void)setHostOverlay:(id)arg1; // IMP: 0x1bcfc4
@end

// Binary Class Addr: 0x8834f0 | Module: DAI/Core | Size: 24 bytes
@interface DAIRecallArchiveViewController : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    UITableView *_tableView; // +0x8 (8B)
    NSMutableArray *_items; // +0x10 (8B)
}
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *items;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x1c5468
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x1c59ac
- (void)reloadRecords; // IMP: 0x1c59f8
- (void)clearAll; // IMP: 0x1c5a88
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x1c5b84
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x1c5b88
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x1c5c08
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x1c5c0c
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x1c5c38
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x1c5eb0
- (BOOL)tableView:(id)arg1 canEditRowAtIndexPath:(id)arg2; // IMP: 0x1c5f9c
- (void)tableView:(id)arg1 commitEditingStyle:(NSInteger)arg2 forRowAtIndexPath:(id)arg3; // IMP: 0x1c5fc8
- (id)tableView; // IMP: 0x1c608c
- (void)setTableView:(id)arg1; // IMP: 0x1c6098
- (id)items; // IMP: 0x1c60c4
- (void)setItems:(id)arg1; // IMP: 0x1c60d0
@end

// Binary Class Addr: 0x8835e0 | Module: DAI/AutoSpark | Size: 8 bytes
@interface DAIAutoSpark : NSObject {
@public
}
+ (void)installIMContextCapture; // IMP: 0x1a95dc
+ (void)runColdLaunchCheckAttempt; // IMP: 0x1a9894
+ (void)checkOnAppActive; // IMP: 0x1a998c
+ (void)checkAndSendNowForce:(BOOL)arg1; // IMP: 0x1a9a40
+ (id)summaryTextForCurrentConfig; // IMP: 0x1a9e6c
+ (id)currentMyUID; // IMP: 0x1a9ff8
+ (id)targetsBrief; // IMP: 0x1a9ffc
+ (id)todayProgressBrief; // IMP: 0x1aa078
+ (id)windowDisplayText; // IMP: 0x1aa194
+ (id)createTargetsViewController; // IMP: 0x1aa198
+ (void)presentTodayStatusFromViewController:(id)arg1; // IMP: 0x1aa1b4
+ (void)presentTimeWindowPickerFromViewController:(id)arg1 onChanged:(id /* block */)arg2; // IMP: 0x1aa220
+ (void)presentMessagePickerFromViewController:(id)arg1 onChanged:(id /* block */)arg2; // IMP: 0x1aa48c
@end

// Binary Class Addr: 0x883608 | Module: DAI/Core | Size: 8 bytes
@interface DAIRecallGuard : NSObject {
@public
}
+ (void)installIfEnabled; // IMP: 0x1c6b50
+ (NSUInteger)archivedRecallCount; // IMP: 0x1c7158
+ (void)presentRecallArchiveFromViewController:(id)arg1; // IMP: 0x1c71b8
+ (id)summaryTextForCurrentConfig; // IMP: 0x1c7238
@end

// Binary Class Addr: 0x883630 | Module: DAI/Core | Size: 8 bytes
@interface DAIConfirmGuard : NSObject {
@public
}
+ (void)installIfNeeded; // IMP: 0x1abf38
+ (BOOL)hasAnyConfirmEnabled; // IMP: 0x1ac350
+ (id)summaryTextForCurrentConfig; // IMP: 0x1ac354
+ (void)observeLiveDispatchedMessage:(id)arg1 fromDispatcher:(id)arg2; // IMP: 0x1ac398
@end

// Binary Class Addr: 0x883658 | Module: DAI/Core | Size: 8 bytes
@interface DAIMiniAppAdSkip : NSObject {
@public
}
+ (void)installIfEnabled; // IMP: 0x1c2ca4
+ (void)handleViewControllerDidAppear:(id)arg1; // IMP: 0x1c2cd0
@end

// Binary Class Addr: 0x8876b8 | Module: DAI/Core | Size: 8 bytes
@interface DAIConfig : NSObject {
@public
}
@property (nonatomic) BOOL jokerEnabled;
@property (nonatomic) BOOL jokerAutoRestoreOnRestart;
@property (nonatomic) BOOL jokerPullRefreshRestore;
@property (nonatomic) BOOL hasAcceptedJokerDisclaimer;
@property (nonatomic) BOOL liveLocalGiftEnabled;
@property (nonatomic) NSInteger liveLocalDiamondConfigured;
@property (nonatomic) NSInteger liveLocalDiamondCurrent;
@property (nonatomic) BOOL liveLocalWealthLevelEnabled;
@property (nonatomic) NSInteger liveLocalWealthLevel;
@property (nonatomic) BOOL liveLocalSyncRankEnabled;
@property (nonatomic) BOOL liveLocalEnterBannerEnabled;
@property (nonatomic) BOOL hasAcceptedLiveGiftDisclaimer;
@property (nonatomic) BOOL confirmFollowEnabled;
@property (nonatomic) BOOL confirmLikeEnabled;
@property (nonatomic) BOOL confirmCollectEnabled;
@property (nonatomic) BOOL liveRealtimeViewerCountEnabled;
@property (nonatomic) BOOL autoSparkEnabled;
@property (nonatomic, copy) NSString *autoSparkMessageText;
@property (nonatomic) BOOL autoSparkTimeWindowEnabled;
@property (nonatomic) NSInteger autoSparkStartMinute;
@property (nonatomic) NSInteger autoSparkEndMinute;
@property (nonatomic) BOOL autoSparkShowToast;
@property (nonatomic) BOOL autoSparkShowAllDoneToast;
@property (nonatomic) BOOL autoSparkAutoCheckOnLaunch;
@property (nonatomic) BOOL autoSparkHideAllToast;
@property (nonatomic) BOOL recallGuardEnabled;
@property (nonatomic) BOOL recallShowToast;
@property (nonatomic) BOOL miniAppAdSkipEnabled;
@property (nonatomic) NSInteger miniAppAdSkipMode;
@property (nonatomic) BOOL miniAppAdSkipShowToast;
+ (id)shared; // IMP: 0x1abe40
+ (id)pluginDisplayName; // IMP: 0x1abe8c
+ (id)pluginVersion; // IMP: 0x1abf00
- (id)defaults; // IMP: 0x1aaed8
- (BOOL)jokerEnabled; // IMP: 0x1aaee4
- (void)setJokerEnabled:(BOOL)arg1; // IMP: 0x1aaf28
- (BOOL)jokerAutoRestoreOnRestart; // IMP: 0x1aaf7c
- (void)setJokerAutoRestoreOnRestart:(BOOL)arg1; // IMP: 0x1aaff8
- (BOOL)jokerPullRefreshRestore; // IMP: 0x1ab04c
- (void)setJokerPullRefreshRestore:(BOOL)arg1; // IMP: 0x1ab084
- (BOOL)hasAcceptedJokerDisclaimer; // IMP: 0x1ab0d8
- (void)setHasAcceptedJokerDisclaimer:(BOOL)arg1; // IMP: 0x1ab110
- (BOOL)liveLocalGiftEnabled; // IMP: 0x1ab164
- (void)setLiveLocalGiftEnabled:(BOOL)arg1; // IMP: 0x1ab1a8
- (NSInteger)liveLocalDiamondConfigured; // IMP: 0x1ab1e0
- (void)setLiveLocalDiamondConfigured:(NSInteger)arg1; // IMP: 0x1ab260
- (NSInteger)liveLocalDiamondCurrent; // IMP: 0x1ab298
- (void)setLiveLocalDiamondCurrent:(NSInteger)arg1; // IMP: 0x1ab31c
- (BOOL)liveLocalWealthLevelEnabled; // IMP: 0x1ab354
- (void)setLiveLocalWealthLevelEnabled:(BOOL)arg1; // IMP: 0x1ab38c
- (NSInteger)liveLocalWealthLevel; // IMP: 0x1ab3c4
- (void)setLiveLocalWealthLevel:(NSInteger)arg1; // IMP: 0x1ab450
- (BOOL)liveLocalSyncRankEnabled; // IMP: 0x1ab498
- (void)setLiveLocalSyncRankEnabled:(BOOL)arg1; // IMP: 0x1ab4d0
- (BOOL)liveLocalEnterBannerEnabled; // IMP: 0x1ab508
- (void)setLiveLocalEnterBannerEnabled:(BOOL)arg1; // IMP: 0x1ab540
- (BOOL)hasAcceptedLiveGiftDisclaimer; // IMP: 0x1ab578
- (void)setHasAcceptedLiveGiftDisclaimer:(BOOL)arg1; // IMP: 0x1ab5b0
- (BOOL)confirmFollowEnabled; // IMP: 0x1ab604
- (void)setConfirmFollowEnabled:(BOOL)arg1; // IMP: 0x1ab608
- (BOOL)confirmLikeEnabled; // IMP: 0x1ab60c
- (void)setConfirmLikeEnabled:(BOOL)arg1; // IMP: 0x1ab610
- (BOOL)confirmCollectEnabled; // IMP: 0x1ab614
- (void)setConfirmCollectEnabled:(BOOL)arg1; // IMP: 0x1ab618
- (BOOL)liveRealtimeViewerCountEnabled; // IMP: 0x1ab61c
- (void)setLiveRealtimeViewerCountEnabled:(BOOL)arg1; // IMP: 0x1ab660
- (BOOL)autoSparkEnabled; // IMP: 0x1ab698
- (void)setAutoSparkEnabled:(BOOL)arg1; // IMP: 0x1ab6dc
- (id)autoSparkMessageText; // IMP: 0x1ab714
- (void)setAutoSparkMessageText:(id)arg1; // IMP: 0x1ab768
- (BOOL)autoSparkTimeWindowEnabled; // IMP: 0x1ab7c8
- (void)setAutoSparkTimeWindowEnabled:(BOOL)arg1; // IMP: 0x1ab800
- (NSInteger)autoSparkStartMinute; // IMP: 0x1ab838
- (void)setAutoSparkStartMinute:(NSInteger)arg1; // IMP: 0x1ab8bc
- (NSInteger)autoSparkEndMinute; // IMP: 0x1ab900
- (void)setAutoSparkEndMinute:(NSInteger)arg1; // IMP: 0x1ab984
- (BOOL)autoSparkShowToast; // IMP: 0x1ab9c8
- (void)setAutoSparkShowToast:(BOOL)arg1; // IMP: 0x1aba00
- (BOOL)autoSparkShowAllDoneToast; // IMP: 0x1aba38
- (void)setAutoSparkShowAllDoneToast:(BOOL)arg1; // IMP: 0x1aba70
- (BOOL)autoSparkAutoCheckOnLaunch; // IMP: 0x1abaa8
- (void)setAutoSparkAutoCheckOnLaunch:(BOOL)arg1; // IMP: 0x1abae0
- (BOOL)autoSparkHideAllToast; // IMP: 0x1abb18
- (void)setAutoSparkHideAllToast:(BOOL)arg1; // IMP: 0x1abb50
- (BOOL)recallGuardEnabled; // IMP: 0x1abb88
- (void)setRecallGuardEnabled:(BOOL)arg1; // IMP: 0x1abbcc
- (BOOL)recallShowToast; // IMP: 0x1abc04
- (void)setRecallShowToast:(BOOL)arg1; // IMP: 0x1abc3c
- (BOOL)miniAppAdSkipEnabled; // IMP: 0x1abc74
- (void)setMiniAppAdSkipEnabled:(BOOL)arg1; // IMP: 0x1abcb8
- (NSInteger)miniAppAdSkipMode; // IMP: 0x1abcf0
- (void)setMiniAppAdSkipMode:(NSInteger)arg1; // IMP: 0x1abd28
- (BOOL)miniAppAdSkipShowToast; // IMP: 0x1abd64
- (void)setMiniAppAdSkipShowToast:(BOOL)arg1; // IMP: 0x1abd9c
@end

// Binary Class Addr: 0x888dd8 | Module: DAI/LiveGift | Size: 8 bytes
@interface DAILiveLocalGift : NSObject {
@public
}
+ (void)installIfEnabled; // IMP: 0x1bc38c
+ (void)ensureLiveDispatcherObserverInstalled; // IMP: 0x1bc42c
+ (BOOL)isCurrentlyActive; // IMP: 0x1bc54c
+ (BOOL)isWealthLevelActive; // IMP: 0x1bc5ac
+ (id)summaryTextForCurrentConfig; // IMP: 0x1bc5e8
+ (NSUInteger)capturedRareGiftCount; // IMP: 0x1bc6d8
+ (NSInteger)currentSessionContribution; // IMP: 0x1bc708
+ (void)resetSessionContributionAndBalance; // IMP: 0x1bc734
+ (id)diamondBalanceText; // IMP: 0x1bc7a8
+ (void)refreshGiftStoreDiamondUI; // IMP: 0x1bc818
+ (void)presentComplianceGateFromViewController:(id)arg1 onAccepted:(id /* block */)arg2; // IMP: 0x1bc864
+ (void)presentRareGiftVaultFromViewController:(id)arg1; // IMP: 0x1bc944
@end

// Binary Class Addr: 0x888f18 | Module: DAI/Core | Size: 8 bytes
@interface DAIVideoExtractor : NSObject {
@public
}
+ (id)activeKeyWindow; // IMP: 0x1d34ac
+ (id)topMostViewController; // IMP: 0x1d3708
+ (id)currentVisibleAwemeModel; // IMP: 0x1d37f8
@end

// Binary Class Addr: 0x889260 | Module: DAI/Joker | Size: 8 bytes
@interface DAIJokerProfile : NSObject {
@public
}
+ (void)install; // IMP: 0x1adc48
+ (void)syncWithConfig; // IMP: 0x1ae5d0
+ (BOOL)isCurrentlyActive; // IMP: 0x1ae890
+ (id)activeTargetSummary; // IMP: 0x1ae900
+ (id)activeTargetAvatarURLString; // IMP: 0x1ae9b8
+ (void)restoreOriginalProfileWithToast:(BOOL)arg1; // IMP: 0x1aea1c
+ (void)triggerFromCurrentScreenAuthor; // IMP: 0x1aeadc
+ (void)promptTargetInputFromViewController:(id)arg1 onActivated:(id /* block */)arg2; // IMP: 0x1aed34
+ (void)resolveTargetInput:(id)arg1 presenter:(id)arg2 onActivated:(id /* block */)arg3; // IMP: 0x1aeeb4
+ (void)searchUserViaNetworkKeyword:(id)arg1 presenter:(id)arg2 onActivated:(id /* block */)arg3; // IMP: 0x1af1b0
+ (void)fetchProfileBySecUid:(id)arg1 uid:(id)arg2 presenter:(id)arg3 onActivated:(id /* block */)arg4; // IMP: 0x1af2f0
+ (id)extractSecUidFromURLString:(id)arg1; // IMP: 0x1af3d8
+ (void)presentDisclaimerGateFromViewController:(id)arg1 onAccepted:(id /* block */)arg2; // IMP: 0x1af52c
@end

// Binary Class Addr: 0x889698 | Module: DAI/Core | Size: 32 bytes
@interface DAIInsDialogAction : NSObject {
@public
    NSString *_title; // +0x8 (8B)
    NSInteger _style; // +0x10 (8B)
    id /* block */ _handler; // +0x18 (8B)
}
@property (nonatomic, copy) NSString *title;
@property (nonatomic) NSInteger style;
@property (nonatomic, copy) id /* block */ handler;
+ (id)actionWithTitle:(id)arg1 style:(NSInteger)arg2 handler:(id /* block */)arg3; // IMP: 0x1d2cf0
- (id)title; // IMP: 0x1d2cbc
- (void)setTitle:(id)arg1; // IMP: 0x1d2cc0
- (NSInteger)style; // IMP: 0x1d2cc4
- (void)setStyle:(NSInteger)arg1; // IMP: 0x1d2cc8
- (id /* block */)handler; // IMP: 0x1d2ccc
- (void)setHandler:(id /* block */)arg1; // IMP: 0x1d2cd0
@end

// Binary Class Addr: 0x88a098 | Module: DAI/Core | Size: 8 bytes
@interface DAITheme : NSObject {
@public
}
+ (id)canvasBg; // IMP: 0x1cbd80
+ (id)cardBg; // IMP: 0x1cbd9c
+ (id)cardHighlightBg; // IMP: 0x1cbdb8
+ (id)cardBorder; // IMP: 0x1cbdd8
+ (id)separatorColor; // IMP: 0x1cbdec
+ (id)amberAccent; // IMP: 0x1cbe00
+ (id)amberSoftBg; // IMP: 0x1cbe04
+ (id)amberLightText; // IMP: 0x1cbe18
+ (id)primaryText; // IMP: 0x1cbe1c
+ (id)secondaryText; // IMP: 0x1cbe20
+ (id)emeraldAccent; // IMP: 0x1cbe40
+ (id)coralDanger; // IMP: 0x1cbe60
+ (id)monoAccentBg; // IMP: 0x1cbe80
+ (id)monoAccentFg; // IMP: 0x1cbe84
+ (id)monoSoftBg; // IMP: 0x1cbea0
+ (id)toastBg; // IMP: 0x1cbeb4
+ (void)applyAmberStyleToViewController:(id)arg1; // IMP: 0x1cbed0
+ (void)applyAmberStyleToTableView:(id)arg1; // IMP: 0x1cc088
+ (void)styleCell:(id)arg1; // IMP: 0x1cc100
+ (id)amberSwitchOn:(BOOL)arg1 target:(id)arg2 action:(SEL)arg3; // IMP: 0x1cc1dc
+ (id)amberSymbol:(id)arg1 tint:(id)arg2; // IMP: 0x1cc254
+ (id)makeTopBarPillButtonWithTitle:(id)arg1 target:(id)arg2 action:(SEL)arg3; // IMP: 0x1cc314
+ (id)buildDYinsTopBarForViewController:(id)arg1 title:(id)arg2 rightButtons:(id)arg3; // IMP: 0x1cc478
+ (id)makeCheckBadgeSelected:(BOOL)arg1; // IMP: 0x1ccc40
+ (id)buildComplianceNoticeBannerWithWidth:(double)arg1 title:(id)arg2 message:(id)arg3; // IMP: 0x1ccdd8
+ (void)presentSheetFromViewController:(id)arg1 title:(id)arg2 subtitle:(id)arg3 clauses:(id)arg4 checkboxText:(id)arg5 countdownSeconds:(NSInteger)arg6 confirmButtonTitle:(id)arg7 cancelButtonTitle:(id)arg8 welcomeStyle:(BOOL)arg9 onAccepted:(id /* block */)arg10 onCancelled:(id /* block */)arg11; // IMP: 0x1cd194
+ (void)presentComplianceGateFromViewController:(id)arg1 title:(id)arg2 subtitle:(id)arg3 clauses:(id)arg4 checkboxText:(id)arg5 countdownSeconds:(NSInteger)arg6 confirmButtonTitle:(id)arg7 cancelButtonTitle:(id)arg8 onAccepted:(id /* block */)arg9; // IMP: 0x1cf020
+ (void)presentWelcomeSheetFromViewController:(id)arg1 title:(id)arg2 subtitle:(id)arg3 clauses:(id)arg4 checkboxText:(id)arg5 countdownSeconds:(NSInteger)arg6 confirmButtonTitle:(id)arg7 cancelButtonTitle:(id)arg8 onAccepted:(id /* block */)arg9 onCancelled:(id /* block */)arg10; // IMP: 0x1cf04c
+ (void)presentInsDialogFromViewController:(id)arg1 symbolName:(id)arg2 title:(id)arg3 message:(id)arg4 primaryButtonTitle:(id)arg5 secondaryButtonTitle:(id)arg6 onPrimary:(id /* block */)arg7 onSecondary:(id /* block */)arg8; // IMP: 0x1cf07c
+ (void)presentInsActionsDialogFromViewController:(id)arg1 symbolName:(id)arg2 title:(id)arg3 message:(id)arg4 actions:(id)arg5; // IMP: 0x1cf17c
+ (void)presentInsInputDialogFromViewController:(id)arg1 symbolName:(id)arg2 title:(id)arg3 message:(id)arg4 initialText:(id)arg5 placeholder:(id)arg6 confirmTitle:(id)arg7 cancelTitle:(id)arg8 onConfirm:(id /* block */)arg9 onCancel:(id /* block */)arg10; // IMP: 0x1d0c3c
@end
