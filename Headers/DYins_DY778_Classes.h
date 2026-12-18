//
//  DYins_DY778_Classes.h
//  Subsystem [DY778] — 156 Classes Recovered from DYins.dylib
//
#pragma once
#import "DYinsProtocols.h"

// Binary Class Addr: 0x8830b8 | Module: DY778/Core | Size: 80 bytes
@interface DY778SparkPanelBinding : NSObject {
@public
    NSString *_account; // +0x8 (8B)
    NSString *_conversation; // +0x10 (8B)
    id _nativeConversation; // +0x18 (8B)
    id _model; // +0x20 (8B)
    id _viewModel; // +0x28 (8B)
    id _context; // +0x30 (8B)
    NSString *_schema; // +0x38 (8B)
    NSString *_channel; // +0x40 (8B)
    NSString *_bundle; // +0x48 (8B)
}
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *conversation;
@property (nonatomic, weak) id nativeConversation;
@property (nonatomic, weak) id model;
@property (nonatomic, weak) id viewModel;
@property (nonatomic, weak) id context;
@property (nonatomic, copy) NSString *schema;
@property (nonatomic, copy) NSString *channel;
@property (nonatomic, copy) NSString *bundle;
- (id)account; // IMP: 0x19312c
- (void)setAccount:(id)arg1; // IMP: 0x193130
- (id)conversation; // IMP: 0x193134
- (void)setConversation:(id)arg1; // IMP: 0x193138
- (id)nativeConversation; // IMP: 0x19313c
- (void)setNativeConversation:(id)arg1; // IMP: 0x193150
- (id)model; // IMP: 0x193154
- (void)setModel:(id)arg1; // IMP: 0x193168
- (id)viewModel; // IMP: 0x19316c
- (void)setViewModel:(id)arg1; // IMP: 0x193180
- (id)context; // IMP: 0x193184
- (void)setContext:(id)arg1; // IMP: 0x193198
- (id)schema; // IMP: 0x19319c
- (void)setSchema:(id)arg1; // IMP: 0x1931a0
- (id)channel; // IMP: 0x1931a4
- (void)setChannel:(id)arg1; // IMP: 0x1931a8
- (id)bundle; // IMP: 0x1931ac
- (void)setBundle:(id)arg1; // IMP: 0x1931b0
@end

// Binary Class Addr: 0x8830e0 | Module: DY778/Core | Size: 32 bytes
@interface DY778SparkController : UITableViewController {
@public
    NSString *_account; // +0x8 (8B)
    NSString *_conversation; // +0x10 (8B)
    NSString *_personName; // +0x18 (8B)
}
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *conversation;
@property (nonatomic, copy) NSString *personName;
- (id)init; // IMP: 0x1931ec
- (void)viewDidLoad; // IMP: 0x193214
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x193660
- (void)dealloc; // IMP: 0x193694
- (void)refresh; // IMP: 0x1936e0
- (BOOL)validAccount; // IMP: 0x193718
- (id)options; // IMP: 0x193798
- (id)editableOptions; // IMP: 0x1937ec
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x193b0c
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x193b10
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x193b54
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x193b84
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x193c00
- (void)toggle:(id)arg1; // IMP: 0x193e64
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x193fbc
- (id)account; // IMP: 0x19431c
- (void)setAccount:(id)arg1; // IMP: 0x194328
- (id)conversation; // IMP: 0x194334
- (void)setConversation:(id)arg1; // IMP: 0x194340
- (id)personName; // IMP: 0x19434c
- (void)setPersonName:(id)arg1; // IMP: 0x194358
@end

// Binary Class Addr: 0x883c98 | Module: DY778/Core | Size: 32 bytes
@interface DY778AvatarRequest : NSObject {
@public
    NSMutableData *_data; // +0x8 (8B)
    NSString *_url; // +0x10 (8B)
    NSMutableArray *_callbacks; // +0x18 (8B)
}
@property (nonatomic, strong) NSMutableData *data;
@property (nonatomic, copy) NSString *url;
@property (nonatomic, strong) NSMutableArray *callbacks;
- (id)data; // IMP: 0x212554
- (void)setData:(id)arg1; // IMP: 0x212558
- (id)url; // IMP: 0x212574
- (void)setUrl:(id)arg1; // IMP: 0x212578
- (id)callbacks; // IMP: 0x21257c
- (void)setCallbacks:(id)arg1; // IMP: 0x212580
@end

// Binary Class Addr: 0x883cc0 | Module: DY778/Core | Size: 64 bytes
@interface DY778AvatarCache : NSObject <NSURLSessionDataDelegate> {
@public
    NSCache *_images; // +0x8 (8B)
    NSMutableDictionary *_requests; // +0x10 (8B)
    NSMutableDictionary *_tasks; // +0x18 (8B)
    NSMutableDictionary *_failed; // +0x20 (8B)
    NSURLSession *_session; // +0x28 (8B)
    NSObject<OS_dispatch_queue> *_io; // +0x30 (8B)
    NSURL *_root; // +0x38 (8B)
}
@property (nonatomic, strong) NSCache *images;
@property (nonatomic, strong) NSMutableDictionary *requests;
@property (nonatomic, strong) NSMutableDictionary *tasks;
@property (nonatomic, strong) NSMutableDictionary *failed;
@property (nonatomic, strong) NSURLSession *session;
@property (nonatomic, strong) NSObject<OS_dispatch_queue> *io;
@property (nonatomic, strong) NSURL *root;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (id)shared; // IMP: 0x213398
- (id)init; // IMP: 0x2125bc
- (void)complete:(id)arg1 image:(id)arg2; // IMP: 0x212784
- (void)load:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x212910
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveResponse:(id)arg3 completionHandler:(id /* block */)arg4; // IMP: 0x212b4c
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveData:(id)arg3; // IMP: 0x212bb8
- (void)URLSession:(id)arg1 task:(id)arg2 didCompleteWithError:(id)arg3; // IMP: 0x212c84
- (id)images; // IMP: 0x212dbc
- (void)setImages:(id)arg1; // IMP: 0x212dc0
- (id)requests; // IMP: 0x212ddc
- (void)setRequests:(id)arg1; // IMP: 0x212de0
- (id)tasks; // IMP: 0x212dfc
- (void)setTasks:(id)arg1; // IMP: 0x212e00
- (id)failed; // IMP: 0x212e1c
- (void)setFailed:(id)arg1; // IMP: 0x212e20
- (id)session; // IMP: 0x212e3c
- (void)setSession:(id)arg1; // IMP: 0x212e40
- (id)io; // IMP: 0x212e5c
- (void)setIo:(id)arg1; // IMP: 0x212e60
- (id)root; // IMP: 0x212e7c
- (void)setRoot:(id)arg1; // IMP: 0x212e80
@end

// Binary Class Addr: 0x883d38 | Module: DY778/Core | Size: 40 bytes
@interface DY778AvatarBindingState : NSObject {
@public
    BOOL _loaded; // +0x8 (1B)
    BOOL _loading; // +0x9 (1B)
    NSString *_binding; // +0x10 (8B)
    double _nextAttempt; // +0x18 (8B)
    NSUInteger _attempts; // +0x20 (8B)
}
@property (nonatomic, copy) NSString *binding;
@property (nonatomic) BOOL loaded;
@property (nonatomic) BOOL loading;
@property (nonatomic) double nextAttempt;
@property (nonatomic) NSUInteger attempts;
- (id)binding; // IMP: 0x213420
- (void)setBinding:(id)arg1; // IMP: 0x213424
- (BOOL)loaded; // IMP: 0x213428
- (void)setLoaded:(BOOL)arg1; // IMP: 0x21342c
- (BOOL)loading; // IMP: 0x213430
- (void)setLoading:(BOOL)arg1; // IMP: 0x213434
- (double)nextAttempt; // IMP: 0x213438
- (void)setNextAttempt:(double)arg1; // IMP: 0x21343c
- (NSUInteger)attempts; // IMP: 0x213440
- (void)setAttempts:(NSUInteger)arg1; // IMP: 0x213444
@end

// Binary Class Addr: 0x883d60 | Module: DY778/Core | Size: 48 bytes
@interface DY778CredentialCard : UIView {
@public
    CAShapeLayer *_check; // +0x8 (8B)
    UIScrollView *_card; // +0x10 (8B)
    UILabel *_title; // +0x18 (8B)
    UIButton *_saveButton; // +0x20 (8B)
    id /* block */ _confirm; // +0x28 (8B)
}
@property (nonatomic, strong) UIButton *saveButton;
@property (nonatomic, copy) id /* block */ confirm;
- (id)initWithTitle:(id)arg1 detail:(id)arg2; // IMP: 0x214848
- (void)showIn:(id)arg1; // IMP: 0x2152cc
- (void)save; // IMP: 0x21554c
- (id)saveButton; // IMP: 0x2155b8
- (void)setSaveButton:(id)arg1; // IMP: 0x2155c4
- (id /* block */)confirm; // IMP: 0x2155f0
- (void)setConfirm:(id /* block */)arg1; // IMP: 0x2155fc
@end

// Binary Class Addr: 0x883dd8 | Module: DY778/Core | Size: 48 bytes
@interface DY778StatsCommentLabelState : NSObject {
@public
    NSString *_owner; // +0x8 (8B)
    NSString *_videoID; // +0x10 (8B)
    NSString *_rawText; // +0x18 (8B)
    NSAttributedString *_rawAttributed; // +0x20 (8B)
    NSString *_appliedText; // +0x28 (8B)
}
@property (nonatomic, copy) NSString *owner;
@property (nonatomic, copy) NSString *videoID;
@property (nonatomic, copy) NSString *rawText;
@property (nonatomic, copy) NSAttributedString *rawAttributed;
@property (nonatomic, copy) NSString *appliedText;
- (id)owner; // IMP: 0x216c10
- (void)setOwner:(id)arg1; // IMP: 0x216c14
- (id)videoID; // IMP: 0x216c18
- (void)setVideoID:(id)arg1; // IMP: 0x216c1c
- (id)rawText; // IMP: 0x216c20
- (void)setRawText:(id)arg1; // IMP: 0x216c24
- (id)rawAttributed; // IMP: 0x216c28
- (void)setRawAttributed:(id)arg1; // IMP: 0x216c2c
- (id)appliedText; // IMP: 0x216c30
- (void)setAppliedText:(id)arg1; // IMP: 0x216c34
@end

// Binary Class Addr: 0x883e28 | Module: DY778/Core | Size: 64 bytes
@interface DY778StatsEditGestureTarget : NSObject <UIGestureRecognizerDelegate> {
@public
    BOOL _legacy; // +0x8 (1B)
    id _source; // +0x10 (8B)
    UIView *_view; // +0x18 (8B)
    UIView *_numberView; // +0x20 (8B)
    UIView *_titleView; // +0x28 (8B)
    NSString *_field; // +0x30 (8B)
    NSNumber *_itemID; // +0x38 (8B)
}
@property (nonatomic, weak) id source;
@property (nonatomic, weak) UIView *view;
@property (nonatomic, weak) UIView *numberView;
@property (nonatomic, weak) UIView *titleView;
@property (nonatomic, copy) NSString *field;
@property (nonatomic, strong) NSNumber *itemID;
@property (nonatomic) BOOL legacy;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)owner; // IMP: 0x216c60
- (BOOL)isEligible; // IMP: 0x216cf0
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x216db8
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x216f48
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x216f4c
- (void)longPress:(id)arg1; // IMP: 0x216f50
- (id)source; // IMP: 0x2170f0
- (void)setSource:(id)arg1; // IMP: 0x217104
- (id)view; // IMP: 0x217108
- (void)setView:(id)arg1; // IMP: 0x21711c
- (id)numberView; // IMP: 0x217120
- (void)setNumberView:(id)arg1; // IMP: 0x217134
- (id)titleView; // IMP: 0x217138
- (void)setTitleView:(id)arg1; // IMP: 0x21714c
- (id)field; // IMP: 0x217150
- (void)setField:(id)arg1; // IMP: 0x217154
- (id)itemID; // IMP: 0x217158
- (void)setItemID:(id)arg1; // IMP: 0x21715c
- (BOOL)legacy; // IMP: 0x217178
- (void)setLegacy:(BOOL)arg1; // IMP: 0x21717c
@end

// Binary Class Addr: 0x886600 | Module: DY778/Radar | Size: 40 bytes
@interface DY778RadarTableController : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    UITableView *_tableView; // +0x8 (8B)
    UIView *_dyinsTopBar; // +0x10 (8B)
    NSInteger _requestedTableStyle; // +0x18 (8B)
    UILabel *_dyinsTitleLabel; // +0x20 (8B)
}
@property (nonatomic) NSInteger requestedTableStyle;
@property (nonatomic, strong) UIView *dyinsTopBar;
@property (nonatomic, strong) UILabel *dyinsTitleLabel;
@property (nonatomic, strong) UITableView *tableView;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)init; // IMP: 0x315af4
- (id)initWithStyle:(NSInteger)arg1; // IMP: 0x315afc
- (id)dyinsRightBarButtons; // IMP: 0x315b38
- (id)tableView; // IMP: 0x315b3c
- (void)setTitle:(id)arg1; // IMP: 0x315bec
- (void)dyinsUpdateTopBarTitle:(id)arg1; // IMP: 0x315c34
- (void)viewDidLoad; // IMP: 0x315d50
- (void)viewDidLayoutSubviews; // IMP: 0x316294
- (void)dealloc; // IMP: 0x316328
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x316378
- (void)updateTheme; // IMP: 0x316448
- (void)refresh; // IMP: 0x3164c4
- (BOOL)checkAccount:(id)arg1; // IMP: 0x3164ec
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x316548
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x31654c
- (void)setTableView:(id)arg1; // IMP: 0x316568
- (id)dyinsTopBar; // IMP: 0x316594
- (void)setDyinsTopBar:(id)arg1; // IMP: 0x3165a0
- (NSInteger)requestedTableStyle; // IMP: 0x3165cc
- (void)setRequestedTableStyle:(NSInteger)arg1; // IMP: 0x3165d8
- (id)dyinsTitleLabel; // IMP: 0x3165e4
- (void)setDyinsTitleLabel:(id)arg1; // IMP: 0x3165f0
@end

// Binary Class Addr: 0x883e50 | Module: DY778/Core | Size: 40 bytes
@interface DY778StatsVideoController : DY778RadarTableController {
@public
    BOOL _sessionInvalidated; // +0x8 (1B)
    NSString *_accountID; // +0x10 (8B)
    NSString *_videoID; // +0x18 (8B)
    id /* block */ _sourceGuard; // +0x20 (8B)
}
@property (nonatomic, copy) NSString *accountID;
@property (nonatomic, copy) NSString *videoID;
@property (nonatomic, copy) id /* block */ sourceGuard;
@property (nonatomic) BOOL sessionInvalidated;
- (void)viewDidLoad; // IMP: 0x217dec
- (BOOL)accountIsCurrent; // IMP: 0x217e20
- (void)refresh; // IMP: 0x217eb0
- (void)updateTheme; // IMP: 0x217f8c
- (BOOL)validate; // IMP: 0x217fcc
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x218048
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x218064
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x2180a0
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x218110
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x21815c
- (void)originalChanged:(id)arg1; // IMP: 0x218408
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x21853c
- (id)accountID; // IMP: 0x218724
- (void)setAccountID:(id)arg1; // IMP: 0x218730
- (id)videoID; // IMP: 0x21873c
- (void)setVideoID:(id)arg1; // IMP: 0x218748
- (id /* block */)sourceGuard; // IMP: 0x218754
- (void)setSourceGuard:(id /* block */)arg1; // IMP: 0x218760
- (BOOL)sessionInvalidated; // IMP: 0x21876c
- (void)setSessionInvalidated:(BOOL)arg1; // IMP: 0x218778
@end

// Binary Class Addr: 0x883ea0 | Module: DY778/Core | Size: 24 bytes
@interface DY778StatsVideoListController : DY778RadarTableController {
@public
    NSString *_accountID; // +0x8 (8B)
    NSArray *_videoIDs; // +0x10 (8B)
}
@property (nonatomic, copy) NSString *accountID;
@property (nonatomic, copy) NSArray *videoIDs;
- (void)viewDidLoad; // IMP: 0x21bb80
- (BOOL)accountIsCurrent; // IMP: 0x21bbbc
- (void)updateTheme; // IMP: 0x21bc18
- (void)refresh; // IMP: 0x21bc60
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x21be9c
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x21bedc
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x21bee8
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x21c0cc
- (id)accountID; // IMP: 0x21c17c
- (void)setAccountID:(id)arg1; // IMP: 0x21c188
- (id)videoIDs; // IMP: 0x21c194
- (void)setVideoIDs:(id)arg1; // IMP: 0x21c1a0
@end

// Binary Class Addr: 0x883ef0 | Module: DY778/Core | Size: 16 bytes
@interface DY778DisplayStatsSettingsController : DY778RadarTableController {
@public
    NSString *_accountID; // +0x8 (8B)
}
@property (nonatomic, copy) NSString *accountID;
- (void)viewDidLoad; // IMP: 0x21c304
- (void)refresh; // IMP: 0x21c35c
- (BOOL)validateAccount:(id)arg1; // IMP: 0x21c3a4
- (void)saveConfig:(id)arg1 account:(id)arg2; // IMP: 0x21c410
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x21c450
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x21c454
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x21c470
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x21c4a8
- (id)fieldsForSection:(NSInteger)arg1; // IMP: 0x21c4ac
- (id)titlesForSection:(NSInteger)arg1; // IMP: 0x21c4dc
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x21c50c
- (void)toggleChanged:(id)arg1; // IMP: 0x21c7c8
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x21c840
- (id)accountID; // IMP: 0x21c9f8
- (void)setAccountID:(id)arg1; // IMP: 0x21ca04
@end

// Binary Class Addr: 0x883f40 | Module: DY778/Core | Size: 32 bytes
@interface DY778DrawCard : UIViewController {
@public
    NSDictionary *_record; // +0x8 (8B)
    UILabel *_countdown; // +0x10 (8B)
    id /* block */ _choice; // +0x18 (8B)
}
@property (nonatomic, strong) NSDictionary *record;
@property (nonatomic, strong) UILabel *countdown;
@property (nonatomic, copy) id /* block */ choice;
- (void)viewDidLoad; // IMP: 0x21fe84
- (id)label:(id)arg1 style:(id)arg2; // IMP: 0x220f50
- (void)updateRemaining:(double)arg1; // IMP: 0x220fe4
- (void)jump; // IMP: 0x221044
- (void)ignore; // IMP: 0x221094
- (id)record; // IMP: 0x2210e4
- (void)setRecord:(id)arg1; // IMP: 0x2210f0
- (id)countdown; // IMP: 0x22111c
- (void)setCountdown:(id)arg1; // IMP: 0x221128
- (id /* block */)choice; // IMP: 0x221154
- (void)setChoice:(id /* block */)arg1; // IMP: 0x221160
@end

// Binary Class Addr: 0x883f90 | Module: DY778/Core | Size: 48 bytes
@interface DY778DrawCenter : NSObject {
@public
    BOOL _keyboardVisible; // +0x8 (1B)
    BOOL _dismissing; // +0x9 (1B)
    NSMutableDictionary *_records; // +0x10 (8B)
    NSMutableDictionary *_monotonic; // +0x18 (8B)
    NSTimer *_timer; // +0x20 (8B)
    DY778DrawCard *_card; // +0x28 (8B)
}
@property (nonatomic, strong) NSMutableDictionary *records;
@property (nonatomic, strong) NSMutableDictionary *monotonic;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, strong) DY778DrawCard *card;
@property (nonatomic) BOOL keyboardVisible;
@property (nonatomic) BOOL dismissing;
+ (id)shared; // IMP: 0x222d1c
- (id)init; // IMP: 0x221200
- (void)armTimer; // IMP: 0x2214a0
- (void)save; // IMP: 0x221590
- (BOOL)enabled:(id)arg1; // IMP: 0x2215fc
- (double)remaining:(id)arg1; // IMP: 0x221654
- (void)keyboard:(id)arg1; // IMP: 0x2216b0
- (void)changed:(id)arg1; // IMP: 0x2216ec
- (void)remember:(id)arg1; // IMP: 0x221718
- (BOOL)canPresent:(id)arg1; // IMP: 0x2219b0
- (void)close:(BOOL)arg1; // IMP: 0x221b58
- (void)tick; // IMP: 0x221c90
- (id)records; // IMP: 0x2226ac
- (void)setRecords:(id)arg1; // IMP: 0x2226b0
- (id)monotonic; // IMP: 0x2226cc
- (void)setMonotonic:(id)arg1; // IMP: 0x2226d0
- (id)timer; // IMP: 0x2226ec
- (void)setTimer:(id)arg1; // IMP: 0x2226f0
- (id)card; // IMP: 0x22270c
- (void)setCard:(id)arg1; // IMP: 0x222710
- (BOOL)keyboardVisible; // IMP: 0x22272c
- (void)setKeyboardVisible:(BOOL)arg1; // IMP: 0x222730
- (BOOL)dismissing; // IMP: 0x222734
- (void)setDismissing:(BOOL)arg1; // IMP: 0x222738
@end

// Binary Class Addr: 0x884008 | Module: DY778/Fans | Size: 80 bytes
@interface DY778FansCheckinBatch : NSObject {
@public
    BOOL _loadingRoster; // +0x8 (1B)
    BOOL _rosterReady; // +0x9 (1B)
    NSString *_account; // +0x10 (8B)
    NSString *_day; // +0x18 (8B)
    NSUInteger _generation; // +0x20 (8B)
    NSMutableArray *_remaining; // +0x28 (8B)
    NSUInteger _signedCount; // +0x30 (8B)
    NSUInteger _alreadyCount; // +0x38 (8B)
    NSUInteger _skippedCount; // +0x40 (8B)
    NSUInteger _unconfirmedCount; // +0x48 (8B)
}
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *day;
@property (nonatomic) NSUInteger generation;
@property (nonatomic, strong) NSMutableArray *remaining;
@property (nonatomic) BOOL loadingRoster;
@property (nonatomic) BOOL rosterReady;
@property (nonatomic) NSUInteger signedCount;
@property (nonatomic) NSUInteger alreadyCount;
@property (nonatomic) NSUInteger skippedCount;
@property (nonatomic) NSUInteger unconfirmedCount;
- (BOOL)current; // IMP: 0x2236c8
- (id)account; // IMP: 0x223784
- (void)setAccount:(id)arg1; // IMP: 0x223788
- (id)day; // IMP: 0x22378c
- (void)setDay:(id)arg1; // IMP: 0x223790
- (NSUInteger)generation; // IMP: 0x223794
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x223798
- (id)remaining; // IMP: 0x22379c
- (void)setRemaining:(id)arg1; // IMP: 0x2237a0
- (BOOL)loadingRoster; // IMP: 0x2237bc
- (void)setLoadingRoster:(BOOL)arg1; // IMP: 0x2237c0
- (BOOL)rosterReady; // IMP: 0x2237c4
- (void)setRosterReady:(BOOL)arg1; // IMP: 0x2237c8
- (NSUInteger)signedCount; // IMP: 0x2237cc
- (void)setSignedCount:(NSUInteger)arg1; // IMP: 0x2237d0
- (NSUInteger)alreadyCount; // IMP: 0x2237d4
- (void)setAlreadyCount:(NSUInteger)arg1; // IMP: 0x2237d8
- (NSUInteger)skippedCount; // IMP: 0x2237dc
- (void)setSkippedCount:(NSUInteger)arg1; // IMP: 0x2237e0
- (NSUInteger)unconfirmedCount; // IMP: 0x2237e4
- (void)setUnconfirmedCount:(NSUInteger)arg1; // IMP: 0x2237e8
@end

// Binary Class Addr: 0x884058 | Module: DY778/Fans | Size: 96 bytes
@interface DY778FansCheckinRunner : NSObject {
@public
    NSTimer *_timer; // +0x8 (8B)
    NSString *_owner; // +0x10 (8B)
    NSUInteger _epoch; // +0x18 (8B)
    NSString *_jobAccount; // +0x20 (8B)
    NSString *_jobAnchor; // +0x28 (8B)
    NSString *_jobDay; // +0x30 (8B)
    NSString *_phase; // +0x38 (8B)
    NSUInteger _jobGeneration; // +0x40 (8B)
    DY778FansCheckinBatch *_batch; // +0x48 (8B)
    DY778FansCheckinBatch *_jobBatch; // +0x50 (8B)
    NSArray *_configuration; // +0x58 (8B)
}
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, copy) NSString *owner;
@property (nonatomic) NSUInteger epoch;
@property (nonatomic, copy) NSString *jobAccount;
@property (nonatomic, copy) NSString *jobAnchor;
@property (nonatomic, copy) NSString *jobDay;
@property (nonatomic, copy) NSString *phase;
@property (nonatomic) NSUInteger jobGeneration;
@property (nonatomic, strong) DY778FansCheckinBatch *batch;
@property (nonatomic, strong) DY778FansCheckinBatch *jobBatch;
@property (nonatomic, copy) NSArray *configuration;
- (id)currentConfiguration; // IMP: 0x22380c
- (void)preferencesChanged; // IMP: 0x223900
- (void)cancel; // IMP: 0x223954
- (void)finishBatch:(id)arg1; // IMP: 0x223c60
- (void)inactive; // IMP: 0x223d9c
- (void)scheduleTimer; // IMP: 0x223de0
- (void)refresh; // IMP: 0x223ec8
- (void)loadBatchRoster:(id)arg1; // IMP: 0x223fb8
- (void)tick; // IMP: 0x224070
- (void)checkAnchor:(id)arg1 account:(id)arg2 generation:(NSUInteger)arg3 date:(id)arg4 batch:(id)arg5; // IMP: 0x224910
- (id)timer; // IMP: 0x225024
- (void)setTimer:(id)arg1; // IMP: 0x225028
- (id)owner; // IMP: 0x225044
- (void)setOwner:(id)arg1; // IMP: 0x225048
- (NSUInteger)epoch; // IMP: 0x22504c
- (void)setEpoch:(NSUInteger)arg1; // IMP: 0x225050
- (id)jobAccount; // IMP: 0x225054
- (void)setJobAccount:(id)arg1; // IMP: 0x225058
- (id)jobAnchor; // IMP: 0x22505c
- (void)setJobAnchor:(id)arg1; // IMP: 0x225060
- (id)jobDay; // IMP: 0x225064
- (void)setJobDay:(id)arg1; // IMP: 0x225068
- (id)phase; // IMP: 0x22506c
- (void)setPhase:(id)arg1; // IMP: 0x225070
- (NSUInteger)jobGeneration; // IMP: 0x225074
- (void)setJobGeneration:(NSUInteger)arg1; // IMP: 0x225078
- (id)batch; // IMP: 0x22507c
- (void)setBatch:(id)arg1; // IMP: 0x225080
- (id)jobBatch; // IMP: 0x22509c
- (void)setJobBatch:(id)arg1; // IMP: 0x2250a0
- (id)configuration; // IMP: 0x2250bc
- (void)setConfiguration:(id)arg1; // IMP: 0x2250c0
@end

// Binary Class Addr: 0x8840a8 | Module: DY778/Fans | Size: 96 bytes
@interface DY778FansCheckinRosterRefresh : NSObject {
@public
    BOOL _unresolved; // +0x8 (1B)
    BOOL _stopped; // +0x9 (1B)
    NSString *_account; // +0x10 (8B)
    NSString *_owner; // +0x18 (8B)
    NSUInteger _generation; // +0x20 (8B)
    NSUInteger _offset; // +0x28 (8B)
    NSUInteger _pages; // +0x30 (8B)
    NSMutableSet *_seenMembers; // +0x38 (8B)
    NSMutableSet *_seenPages; // +0x40 (8B)
    NSMutableSet *_revoked; // +0x48 (8B)
    NSMutableDictionary *_confirmed; // +0x50 (8B)
    NSMutableArray *_completions; // +0x58 (8B)
}
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *owner;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger offset;
@property (nonatomic) NSUInteger pages;
@property (nonatomic, strong) NSMutableSet *seenMembers;
@property (nonatomic, strong) NSMutableSet *seenPages;
@property (nonatomic, strong) NSMutableSet *revoked;
@property (nonatomic, strong) NSMutableDictionary *confirmed;
@property (nonatomic) BOOL unresolved;
@property (nonatomic, strong) NSMutableArray *completions;
@property (nonatomic) BOOL stopped;
- (BOOL)current; // IMP: 0x228248
- (void)finish:(BOOL)arg1 message:(id)arg2; // IMP: 0x2282cc
- (void)cancel; // IMP: 0x228580
- (void)next; // IMP: 0x228590
- (id)account; // IMP: 0x228770
- (void)setAccount:(id)arg1; // IMP: 0x228774
- (id)owner; // IMP: 0x228778
- (void)setOwner:(id)arg1; // IMP: 0x22877c
- (NSUInteger)generation; // IMP: 0x228780
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x228784
- (NSUInteger)offset; // IMP: 0x228788
- (void)setOffset:(NSUInteger)arg1; // IMP: 0x22878c
- (NSUInteger)pages; // IMP: 0x228790
- (void)setPages:(NSUInteger)arg1; // IMP: 0x228794
- (id)seenMembers; // IMP: 0x228798
- (void)setSeenMembers:(id)arg1; // IMP: 0x22879c
- (id)seenPages; // IMP: 0x2287b8
- (void)setSeenPages:(id)arg1; // IMP: 0x2287bc
- (id)revoked; // IMP: 0x2287d8
- (void)setRevoked:(id)arg1; // IMP: 0x2287dc
- (id)confirmed; // IMP: 0x2287f8
- (void)setConfirmed:(id)arg1; // IMP: 0x2287fc
- (BOOL)unresolved; // IMP: 0x228818
- (void)setUnresolved:(BOOL)arg1; // IMP: 0x22881c
- (id)completions; // IMP: 0x228820
- (void)setCompletions:(id)arg1; // IMP: 0x228824
- (BOOL)stopped; // IMP: 0x228840
- (void)setStopped:(BOOL)arg1; // IMP: 0x228844
@end

// Binary Class Addr: 0x884170 | Module: DY778/Fans | Size: 16 bytes
@interface DY778FansProfileButton : UIButton {
@public
    id _owner; // +0x8 (8B)
}
@property (nonatomic, weak) id owner;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x2303fc
- (BOOL)pointInside:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x230550
- (void)open; // IMP: 0x230578
- (id)owner; // IMP: 0x2305d4
- (void)setOwner:(id)arg1; // IMP: 0x2305f0
@end

// Binary Class Addr: 0x8841c0 | Module: DY778/Fans | Size: 88 bytes
@interface DY778FansLevelBinding : NSObject {
@public
    BOOL _queryScheduled; // +0x8 (1B)
    BOOL _loading; // +0x9 (1B)
    BOOL _unavailable; // +0xa (1B)
    BOOL _placing; // +0xb (1B)
    UIView *_host; // +0x10 (8B)
    UILabel *_titleLabel; // +0x18 (8B)
    DY778FansLevelLabel *_badge; // +0x20 (8B)
    NSDictionary *_person; // +0x28 (8B)
    NSString *_account; // +0x30 (8B)
    NSNumber *_level; // +0x38 (8B)
    DY778FansService *_service; // +0x40 (8B)
    NSDictionary *_displayedStyle; // +0x48 (8B)
    NSNumber *_displayedLevel; // +0x50 (8B)
}
@property (nonatomic, weak) UIView *host;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, strong) DY778FansLevelLabel *badge;
@property (nonatomic, copy) NSDictionary *person;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, strong) NSNumber *level;
@property (nonatomic, strong) DY778FansService *service;
@property (nonatomic) BOOL queryScheduled;
@property (nonatomic) BOOL loading;
@property (nonatomic) BOOL unavailable;
@property (nonatomic, copy) NSDictionary *displayedStyle;
@property (nonatomic, strong) NSNumber *displayedLevel;
@property (nonatomic) BOOL placing;
- (void)dealloc; // IMP: 0x23226c
- (id)host; // IMP: 0x2322ac
- (void)setHost:(id)arg1; // IMP: 0x2322c0
- (id)titleLabel; // IMP: 0x2322c4
- (void)setTitleLabel:(id)arg1; // IMP: 0x2322d8
- (id)badge; // IMP: 0x2322dc
- (void)setBadge:(id)arg1; // IMP: 0x2322e0
- (id)person; // IMP: 0x2322fc
- (void)setPerson:(id)arg1; // IMP: 0x232300
- (id)account; // IMP: 0x232304
- (void)setAccount:(id)arg1; // IMP: 0x232308
- (id)level; // IMP: 0x23230c
- (void)setLevel:(id)arg1; // IMP: 0x232310
- (id)service; // IMP: 0x23232c
- (void)setService:(id)arg1; // IMP: 0x232330
- (BOOL)queryScheduled; // IMP: 0x23234c
- (void)setQueryScheduled:(BOOL)arg1; // IMP: 0x232350
- (BOOL)loading; // IMP: 0x232354
- (void)setLoading:(BOOL)arg1; // IMP: 0x232358
- (BOOL)unavailable; // IMP: 0x23235c
- (void)setUnavailable:(BOOL)arg1; // IMP: 0x232360
- (id)displayedStyle; // IMP: 0x232364
- (void)setDisplayedStyle:(id)arg1; // IMP: 0x232368
- (id)displayedLevel; // IMP: 0x23236c
- (void)setDisplayedLevel:(id)arg1; // IMP: 0x232370
- (BOOL)placing; // IMP: 0x23238c
- (void)setPlacing:(BOOL)arg1; // IMP: 0x232390
@end

// Binary Class Addr: 0x884238 | Module: DY778/Fans | Size: 40 bytes
@interface DY778FansProfileLevelTarget : NSObject {
@public
    UIView *_host; // +0x8 (8B)
    UILabel *_titleLabel; // +0x10 (8B)
    NSString *_identity; // +0x18 (8B)
    double _lastScan; // +0x20 (8B)
}
@property (nonatomic, weak) UIView *host;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, copy) NSString *identity;
@property (nonatomic) double lastScan;
- (id)host; // IMP: 0x2323cc
- (void)setHost:(id)arg1; // IMP: 0x2323e0
- (id)titleLabel; // IMP: 0x2323e4
- (void)setTitleLabel:(id)arg1; // IMP: 0x2323f8
- (id)identity; // IMP: 0x2323fc
- (void)setIdentity:(id)arg1; // IMP: 0x232400
- (double)lastScan; // IMP: 0x232404
- (void)setLastScan:(double)arg1; // IMP: 0x232408
@end

// Binary Class Addr: 0x884260 | Module: DY778/Fans | Size: 24 bytes
@interface DY778FansLevelLabel : UILabel {
@public
    double _capsuleScale; // +0x8 (8B)
    UIActivityIndicatorView *_loadingIndicator; // +0x10 (8B)
}
@property (nonatomic) double capsuleScale;
@property (nonatomic, strong) UIActivityIndicatorView *loadingIndicator;
- (void)configureLevel:(id)arg1 style:(id)arg2; // IMP: 0x2351bc
- (void)configureLoadingWithStyle:(id)arg1; // IMP: 0x2353dc
- (CGSize)intrinsicContentSize; // IMP: 0x235660
- (void)layoutSubviews; // IMP: 0x2356f4
- (double)capsuleScale; // IMP: 0x23576c
- (void)setCapsuleScale:(double)arg1; // IMP: 0x235778
- (id)loadingIndicator; // IMP: 0x235784
- (void)setLoadingIndicator:(id)arg1; // IMP: 0x235790
@end

// Binary Class Addr: 0x8842b0 | Module: DY778/Fans | Size: 32 bytes
@interface DY778FansLevelEditor : DY778RadarTableController <UIColorPickerViewControllerDelegate> {
@public
    NSMutableDictionary *_draft; // +0x8 (8B)
    DY778FansLevelLabel *_badge; // +0x10 (8B)
    NSString *_colorKey; // +0x18 (8B)
}
@property (nonatomic, strong) NSMutableDictionary *draft;
@property (nonatomic, strong) DY778FansLevelLabel *badge;
@property (nonatomic, copy) NSString *colorKey;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x2357c8
- (id)dyinsRightBarButtons; // IMP: 0x235870
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x2358e4
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x2358e8
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x2358f8
- (double)tableView:(id)arg1 heightForRowAtIndexPath:(id)arg2; // IMP: 0x235908
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x235934
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x235fa4
- (void)colorPickerViewControllerDidSelectColor:(id)arg1; // IMP: 0x236280
- (void)save; // IMP: 0x23643c
- (id)draft; // IMP: 0x236504
- (void)setDraft:(id)arg1; // IMP: 0x236510
- (id)badge; // IMP: 0x23653c
- (void)setBadge:(id)arg1; // IMP: 0x236548
- (id)colorKey; // IMP: 0x236574
- (void)setColorKey:(id)arg1; // IMP: 0x236580
@end

// Binary Class Addr: 0x884300 | Module: DY778/Fans | Size: 40 bytes
@interface DY778FansBatchEditor : UIViewController {
@public
    UITextView *_input; // +0x8 (8B)
    UISegmentedControl *_inputMode; // +0x10 (8B)
    UIView *_topBar; // +0x18 (8B)
    id /* block */ _submit; // +0x20 (8B)
}
@property (nonatomic, strong) UITextView *input;
@property (nonatomic, strong) UISegmentedControl *inputMode;
@property (nonatomic, strong) UIView *topBar;
@property (nonatomic, copy) id /* block */ submit;
- (void)viewDidLoad; // IMP: 0x238834
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x239394
- (void)dealloc; // IMP: 0x2393e0
- (void)keyboard:(id)arg1; // IMP: 0x239430
- (void)add; // IMP: 0x239530
- (id)input; // IMP: 0x2399f0
- (void)setInput:(id)arg1; // IMP: 0x2399fc
- (id)inputMode; // IMP: 0x239a28
- (void)setInputMode:(id)arg1; // IMP: 0x239a34
- (id)topBar; // IMP: 0x239a60
- (void)setTopBar:(id)arg1; // IMP: 0x239a6c
- (id /* block */)submit; // IMP: 0x239a98
- (void)setSubmit:(id /* block */)arg1; // IMP: 0x239aa4
@end

// Binary Class Addr: 0x884350 | Module: DY778/Fans | Size: 176 bytes
@interface DY778FansLibraryEditor : DY778RadarTableController <UITextFieldDelegate> {
@public
    BOOL _invalidated; // +0x8 (1B)
    BOOL _appeared; // +0x9 (1B)
    BOOL _dirty; // +0xa (1B)
    NSString *_account; // +0x10 (8B)
    NSString *_networkOwner; // +0x18 (8B)
    NSString *_busyKind; // +0x20 (8B)
    NSString *_progressToken; // +0x28 (8B)
    NSString *_status; // +0x30 (8B)
    NSUInteger _accountGeneration; // +0x38 (8B)
    NSUInteger _generation; // +0x40 (8B)
    NSUInteger _index; // +0x48 (8B)
    NSUInteger _added; // +0x50 (8B)
    NSUInteger _duplicates; // +0x58 (8B)
    NSUInteger _failed; // +0x60 (8B)
    NSMutableArray *_draft; // +0x68 (8B)
    NSArray *_visible; // +0x70 (8B)
    NSArray *_queue; // +0x78 (8B)
    NSMutableSet *_seenInputs; // +0x80 (8B)
    NSMutableArray *_failures; // +0x88 (8B)
    NSMutableArray *_failedItems; // +0x90 (8B)
    DY778FansService *_service; // +0x98 (8B)
    UITextField *_searchField; // +0xa0 (8B)
    UIButton *_saveBtn; // +0xa8 (8B)
}
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *networkOwner;
@property (nonatomic, copy) NSString *busyKind;
@property (nonatomic, copy) NSString *progressToken;
@property (nonatomic, copy) NSString *status;
@property (nonatomic) NSUInteger accountGeneration;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger index;
@property (nonatomic) NSUInteger added;
@property (nonatomic) NSUInteger duplicates;
@property (nonatomic) NSUInteger failed;
@property (nonatomic) BOOL invalidated;
@property (nonatomic) BOOL appeared;
@property (nonatomic) BOOL dirty;
@property (nonatomic, strong) NSMutableArray *draft;
@property (nonatomic, copy) NSArray *visible;
@property (nonatomic, copy) NSArray *queue;
@property (nonatomic, strong) NSMutableSet *seenInputs;
@property (nonatomic, strong) NSMutableArray *failures;
@property (nonatomic, strong) NSMutableArray *failedItems;
@property (nonatomic, strong) DY778FansService *service;
@property (nonatomic, strong) UITextField *searchField;
@property (nonatomic, strong) UIButton *saveBtn;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)dyinsRightBarButtons; // IMP: 0x239ae0
- (void)viewDidLoad; // IMP: 0x239b70
- (void)dealloc; // IMP: 0x23a46c
- (BOOL)textFieldShouldReturn:(id)arg1; // IMP: 0x23a504
- (void)searchChanged; // IMP: 0x23a51c
- (BOOL)current; // IMP: 0x23a520
- (void)accountChanged; // IMP: 0x23a5b0
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x23a620
- (void)viewDidDisappear:(BOOL)arg1; // IMP: 0x23a694
- (void)stop; // IMP: 0x23a6f0
- (void)pause; // IMP: 0x23a7b0
- (void)rebuild; // IMP: 0x23a86c
- (void)updateStatus; // IMP: 0x23a908
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x23a94c
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x23a950
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x23a984
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x23a9e8
- (void)replaceEntry:(id)arg1; // IMP: 0x23ac1c
- (void)removeEntry:(id)arg1; // IMP: 0x23ae48
- (BOOL)tableView:(id)arg1 canEditRowAtIndexPath:(id)arg2; // IMP: 0x23aeec
- (void)tableView:(id)arg1 commitEditingStyle:(NSInteger)arg2 forRowAtIndexPath:(id)arg3; // IMP: 0x23af48
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x23afd0
- (void)refreshProfiles; // IMP: 0x23b400
- (void)nextProfile:(NSUInteger)arg1; // IMP: 0x23b56c
- (void)beginBatch:(id)arg1; // IMP: 0x23b768
- (void)batchProgress; // IMP: 0x23b8d0
- (void)nextBatch:(NSUInteger)arg1; // IMP: 0x23b9e8
- (void)save; // IMP: 0x23c01c
- (id)account; // IMP: 0x23c254
- (void)setAccount:(id)arg1; // IMP: 0x23c260
- (id)networkOwner; // IMP: 0x23c26c
- (void)setNetworkOwner:(id)arg1; // IMP: 0x23c278
- (id)busyKind; // IMP: 0x23c284
- (void)setBusyKind:(id)arg1; // IMP: 0x23c290
- (id)progressToken; // IMP: 0x23c29c
- (void)setProgressToken:(id)arg1; // IMP: 0x23c2a8
- (id)status; // IMP: 0x23c2b4
- (void)setStatus:(id)arg1; // IMP: 0x23c2c0
- (NSUInteger)accountGeneration; // IMP: 0x23c2cc
- (void)setAccountGeneration:(NSUInteger)arg1; // IMP: 0x23c2d8
- (NSUInteger)generation; // IMP: 0x23c2e4
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x23c2f0
- (NSUInteger)index; // IMP: 0x23c2fc
- (void)setIndex:(NSUInteger)arg1; // IMP: 0x23c308
- (NSUInteger)added; // IMP: 0x23c314
- (void)setAdded:(NSUInteger)arg1; // IMP: 0x23c320
- (NSUInteger)duplicates; // IMP: 0x23c32c
- (void)setDuplicates:(NSUInteger)arg1; // IMP: 0x23c338
- (NSUInteger)failed; // IMP: 0x23c344
- (void)setFailed:(NSUInteger)arg1; // IMP: 0x23c350
- (BOOL)invalidated; // IMP: 0x23c35c
- (void)setInvalidated:(BOOL)arg1; // IMP: 0x23c368
- (BOOL)appeared; // IMP: 0x23c374
- (void)setAppeared:(BOOL)arg1; // IMP: 0x23c380
- (BOOL)dirty; // IMP: 0x23c38c
- (void)setDirty:(BOOL)arg1; // IMP: 0x23c398
- (id)draft; // IMP: 0x23c3a4
- (void)setDraft:(id)arg1; // IMP: 0x23c3b0
- (id)visible; // IMP: 0x23c3dc
- (void)setVisible:(id)arg1; // IMP: 0x23c3e8
- (id)queue; // IMP: 0x23c3f4
- (void)setQueue:(id)arg1; // IMP: 0x23c400
- (id)seenInputs; // IMP: 0x23c40c
- (void)setSeenInputs:(id)arg1; // IMP: 0x23c418
- (id)failures; // IMP: 0x23c444
- (void)setFailures:(id)arg1; // IMP: 0x23c450
- (id)failedItems; // IMP: 0x23c47c
- (void)setFailedItems:(id)arg1; // IMP: 0x23c488
- (id)service; // IMP: 0x23c4b4
- (void)setService:(id)arg1; // IMP: 0x23c4c0
- (id)searchField; // IMP: 0x23c4ec
- (void)setSearchField:(id)arg1; // IMP: 0x23c4f8
- (id)saveBtn; // IMP: 0x23c524
- (void)setSaveBtn:(id)arg1; // IMP: 0x23c530
@end

// Binary Class Addr: 0x884440 | Module: DY778/Fans | Size: 40 bytes
@interface DY778FansRedirector : NSObject <NSURLSessionDataDelegate> {
@public
    id /* block */ _completion; // +0x8 (8B)
    NSURLSession *_session; // +0x10 (8B)
    NSURLSessionDataTask *_task; // +0x18 (8B)
    NSUInteger _redirects; // +0x20 (8B)
}
@property (nonatomic, copy) id /* block */ completion;
@property (nonatomic, strong) NSURLSession *session;
@property (nonatomic, strong) NSURLSessionDataTask *task;
@property (nonatomic) NSUInteger redirects;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)open:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x246eac
- (void)finish:(id)arg1 error:(id)arg2; // IMP: 0x246fd0
- (void)cancel; // IMP: 0x247050
- (void)URLSession:(id)arg1 task:(id)arg2 willPerformHTTPRedirection:(id)arg3 newRequest:(id)arg4 completionHandler:(id /* block */)arg5; // IMP: 0x247090
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveResponse:(id)arg3 completionHandler:(id /* block */)arg4; // IMP: 0x2471c8
- (void)URLSession:(id)arg1 task:(id)arg2 didCompleteWithError:(id)arg3; // IMP: 0x24724c
- (id /* block */)completion; // IMP: 0x2472b8
- (void)setCompletion:(id /* block */)arg1; // IMP: 0x2472bc
- (id)session; // IMP: 0x2472c0
- (void)setSession:(id)arg1; // IMP: 0x2472c4
- (id)task; // IMP: 0x2472e0
- (void)setTask:(id)arg1; // IMP: 0x2472e4
- (NSUInteger)redirects; // IMP: 0x247300
- (void)setRedirects:(NSUInteger)arg1; // IMP: 0x247304
@end

// Binary Class Addr: 0x884468 | Module: DY778/Fans | Size: 120 bytes
@interface DY778FansResult : NSObject {
@public
    BOOL _libraryComplete; // +0x8 (1B)
    NSDictionary *_person; // +0x10 (8B)
    NSDictionary *_anchor; // +0x18 (8B)
    NSNumber *_level; // +0x20 (8B)
    NSNumber *_minimum; // +0x28 (8B)
    NSNumber *_maximum; // +0x30 (8B)
    NSArray *_clubs; // +0x38 (8B)
    NSDate *_date; // +0x40 (8B)
    NSString *_notice; // +0x48 (8B)
    NSString *_source; // +0x50 (8B)
    NSArray *_libraryRows; // +0x58 (8B)
    NSUInteger _libraryTotal; // +0x60 (8B)
    NSUInteger _libraryCompleted; // +0x68 (8B)
    NSUInteger _libraryUnknown; // +0x70 (8B)
}
@property (nonatomic, copy) NSDictionary *person;
@property (nonatomic, copy) NSDictionary *anchor;
@property (nonatomic, strong) NSNumber *level;
@property (nonatomic, strong) NSNumber *minimum;
@property (nonatomic, strong) NSNumber *maximum;
@property (nonatomic, copy) NSArray *clubs;
@property (nonatomic, strong) NSDate *date;
@property (nonatomic, copy) NSString *notice;
@property (nonatomic, copy) NSString *source;
@property (nonatomic, copy) NSArray *libraryRows;
@property (nonatomic) NSUInteger libraryTotal;
@property (nonatomic) NSUInteger libraryCompleted;
@property (nonatomic) NSUInteger libraryUnknown;
@property (nonatomic) BOOL libraryComplete;
+ (id)fromUser:(id)arg1 target:(id)arg2 error:(id *)arg3; // IMP: 0x23d2ac
+ (id)fromUser:(id)arg1 target:(id)arg2 anchor:(id)arg3 error:(id *)arg4; // IMP: 0x23d2b8
+ (id)fromProfileResponse:(id)arg1 target:(id)arg2 anchor:(id)arg3 error:(id *)arg4; // IMP: 0x23dd58
- (void)mergeGradeFromResult:(id)arg1; // IMP: 0x23f178
- (id)shareText; // IMP: 0x23f3a0
- (id)person; // IMP: 0x23fba0
- (void)setPerson:(id)arg1; // IMP: 0x23fba4
- (id)anchor; // IMP: 0x23fba8
- (void)setAnchor:(id)arg1; // IMP: 0x23fbac
- (id)level; // IMP: 0x23fbb0
- (void)setLevel:(id)arg1; // IMP: 0x23fbb4
- (id)minimum; // IMP: 0x23fbd0
- (void)setMinimum:(id)arg1; // IMP: 0x23fbd4
- (id)maximum; // IMP: 0x23fbf0
- (void)setMaximum:(id)arg1; // IMP: 0x23fbf4
- (id)clubs; // IMP: 0x23fc10
- (void)setClubs:(id)arg1; // IMP: 0x23fc14
- (id)date; // IMP: 0x23fc18
- (void)setDate:(id)arg1; // IMP: 0x23fc1c
- (id)notice; // IMP: 0x23fc38
- (void)setNotice:(id)arg1; // IMP: 0x23fc3c
- (id)source; // IMP: 0x23fc40
- (void)setSource:(id)arg1; // IMP: 0x23fc44
- (id)libraryRows; // IMP: 0x23fc48
- (void)setLibraryRows:(id)arg1; // IMP: 0x23fc4c
- (NSUInteger)libraryTotal; // IMP: 0x23fc50
- (void)setLibraryTotal:(NSUInteger)arg1; // IMP: 0x23fc54
- (NSUInteger)libraryCompleted; // IMP: 0x23fc58
- (void)setLibraryCompleted:(NSUInteger)arg1; // IMP: 0x23fc5c
- (NSUInteger)libraryUnknown; // IMP: 0x23fc60
- (void)setLibraryUnknown:(NSUInteger)arg1; // IMP: 0x23fc64
- (BOOL)libraryComplete; // IMP: 0x23fc68
- (void)setLibraryComplete:(BOOL)arg1; // IMP: 0x23fc6c
@end

// Binary Class Addr: 0x885408 | Module: DY778/LiveAssistant | Size: 64 bytes
@interface DY778LAPage : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    UITableView *_table; // +0x8 (8B)
    UILabel *_heading; // +0x10 (8B)
    UILabel *_subtitle; // +0x18 (8B)
    UIStackView *_actions; // +0x20 (8B)
    UIStackView *_titleLine; // +0x28 (8B)
    UIStackView *_topBar; // +0x30 (8B)
    UIActivityIndicatorView *_subtitleSpinner; // +0x38 (8B)
}
@property (nonatomic, strong) UITableView *table;
@property (nonatomic, strong) UILabel *heading;
@property (nonatomic, strong) UILabel *subtitle;
@property (nonatomic, strong) UIStackView *actions;
@property (nonatomic, strong) UIStackView *titleLine;
@property (nonatomic, strong) UIStackView *topBar;
@property (nonatomic, strong) UIActivityIndicatorView *subtitleSpinner;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x2c295c
- (void)viewWillLayoutSubviews; // IMP: 0x2c308c
- (void)setSubtitleSpinning:(BOOL)arg1; // IMP: 0x2c31b4
- (NSInteger)analysisTableStyle; // IMP: 0x2c3398
- (void)addCloseAction; // IMP: 0x2c339c
- (void)exitCard; // IMP: 0x2c3400
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x2c3470
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x2c3474
- (id)table; // IMP: 0x2c3490
- (void)setTable:(id)arg1; // IMP: 0x2c349c
- (id)heading; // IMP: 0x2c34c8
- (void)setHeading:(id)arg1; // IMP: 0x2c34d4
- (id)subtitle; // IMP: 0x2c3500
- (void)setSubtitle:(id)arg1; // IMP: 0x2c350c
- (id)actions; // IMP: 0x2c3538
- (void)setActions:(id)arg1; // IMP: 0x2c3544
- (id)titleLine; // IMP: 0x2c3570
- (void)setTitleLine:(id)arg1; // IMP: 0x2c357c
- (id)topBar; // IMP: 0x2c35a8
- (void)setTopBar:(id)arg1; // IMP: 0x2c35b4
- (id)subtitleSpinner; // IMP: 0x2c35e0
- (void)setSubtitleSpinner:(id)arg1; // IMP: 0x2c35ec
@end

// Binary Class Addr: 0x8844b8 | Module: DY778/Fans | Size: 112 bytes
@interface DY778FansQueryController : DY778LAPage {
@public
    BOOL _busy; // +0x8 (1B)
    BOOL _renderPending; // +0x9 (1B)
    BOOL _invalidated; // +0xa (1B)
    BOOL _needsLibraryRefresh; // +0xb (1B)
    BOOL _appeared; // +0xc (1B)
    NSDictionary *_person; // +0x10 (8B)
    NSDictionary *_anchor; // +0x18 (8B)
    NSString *_account; // +0x20 (8B)
    NSString *_status; // +0x28 (8B)
    DY778FansResult *_result; // +0x30 (8B)
    DY778FansService *_service; // +0x38 (8B)
    DY778FansQuerySession *_session; // +0x40 (8B)
    NSArray *_visibleRelations; // +0x48 (8B)
    NSArray *_librarySnapshot; // +0x50 (8B)
    UIButton *_actionPill; // +0x58 (8B)
    NSUInteger _generation; // +0x60 (8B)
    NSUInteger _accountGeneration; // +0x68 (8B)
}
@property (nonatomic, copy) NSDictionary *person;
@property (nonatomic, copy) NSDictionary *anchor;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *status;
@property (nonatomic, strong) DY778FansResult *result;
@property (nonatomic, strong) DY778FansService *service;
@property (nonatomic, strong) DY778FansQuerySession *session;
@property (nonatomic, copy) NSArray *visibleRelations;
@property (nonatomic, copy) NSArray *librarySnapshot;
@property (nonatomic, strong) UIButton *actionPill;
@property (nonatomic) BOOL busy;
@property (nonatomic) BOOL renderPending;
@property (nonatomic) BOOL invalidated;
@property (nonatomic) BOOL needsLibraryRefresh;
@property (nonatomic) BOOL appeared;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger accountGeneration;
- (NSInteger)analysisTableStyle; // IMP: 0x251f5c
- (void)viewDidLoad; // IMP: 0x251f60
- (void)dealloc; // IMP: 0x25223c
- (BOOL)current; // IMP: 0x2522a0
- (void)attachSession:(id)arg1; // IMP: 0x252338
- (void)sessionChanged:(id)arg1; // IMP: 0x2523a4
- (void)pause; // IMP: 0x252504
- (void)preferencesChanged; // IMP: 0x252578
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x2526b4
- (void)queueRender; // IMP: 0x25274c
- (void)query; // IMP: 0x2527a4
- (void)refreshPressed; // IMP: 0x252848
- (void)updateQueryControls; // IMP: 0x2528ec
- (id)summaryText; // IMP: 0x252bdc
- (id)displayGrade; // IMP: 0x252dc0
- (void)render; // IMP: 0x252f9c
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x2531cc
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x2531d0
- (double)tableView:(id)arg1 heightForHeaderInSection:(NSInteger)arg2; // IMP: 0x253230
- (id)tableView:(id)arg1 viewForHeaderInSection:(NSInteger)arg2; // IMP: 0x253238
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x2533fc
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x253914
- (void)showHistory; // IMP: 0x253d60
- (id)anchorKey; // IMP: 0x253fcc
- (void)useAnchor:(id)arg1; // IMP: 0x254018
- (void)selectAnchor; // IMP: 0x25416c
- (void)enterAnchor; // IMP: 0x2544e0
- (void)chooseCandidate:(id)arg1; // IMP: 0x254594
- (id)person; // IMP: 0x25478c
- (void)setPerson:(id)arg1; // IMP: 0x254798
- (id)anchor; // IMP: 0x2547a4
- (void)setAnchor:(id)arg1; // IMP: 0x2547b0
- (id)account; // IMP: 0x2547bc
- (void)setAccount:(id)arg1; // IMP: 0x2547c8
- (id)status; // IMP: 0x2547d4
- (void)setStatus:(id)arg1; // IMP: 0x2547e0
- (id)result; // IMP: 0x2547ec
- (void)setResult:(id)arg1; // IMP: 0x2547f8
- (id)service; // IMP: 0x254824
- (void)setService:(id)arg1; // IMP: 0x254830
- (id)session; // IMP: 0x25485c
- (void)setSession:(id)arg1; // IMP: 0x254868
- (id)visibleRelations; // IMP: 0x254894
- (void)setVisibleRelations:(id)arg1; // IMP: 0x2548a0
- (id)librarySnapshot; // IMP: 0x2548ac
- (void)setLibrarySnapshot:(id)arg1; // IMP: 0x2548b8
- (id)actionPill; // IMP: 0x2548c4
- (void)setActionPill:(id)arg1; // IMP: 0x2548d0
- (BOOL)busy; // IMP: 0x2548fc
- (void)setBusy:(BOOL)arg1; // IMP: 0x254908
- (BOOL)renderPending; // IMP: 0x254914
- (void)setRenderPending:(BOOL)arg1; // IMP: 0x254920
- (BOOL)invalidated; // IMP: 0x25492c
- (void)setInvalidated:(BOOL)arg1; // IMP: 0x254938
- (BOOL)needsLibraryRefresh; // IMP: 0x254944
- (void)setNeedsLibraryRefresh:(BOOL)arg1; // IMP: 0x254950
- (BOOL)appeared; // IMP: 0x25495c
- (void)setAppeared:(BOOL)arg1; // IMP: 0x254968
- (NSUInteger)generation; // IMP: 0x254974
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x254980
- (NSUInteger)accountGeneration; // IMP: 0x25498c
- (void)setAccountGeneration:(NSUInteger)arg1; // IMP: 0x254998
@end

// Binary Class Addr: 0x8844e0 | Module: DY778/Fans | Size: 160 bytes
@interface DY778FansService : NSObject {
@public
    BOOL _backgroundWork; // +0x8 (1B)
    id /* block */ _progress; // +0x10 (8B)
    id /* block */ _partialResult; // +0x18 (8B)
    NSString *_account; // +0x20 (8B)
    id /* block */ _terminal; // +0x28 (8B)
    id _task; // +0x30 (8B)
    id _native; // +0x38 (8B)
    id _search; // +0x40 (8B)
    NSMutableDictionary *_searchCandidates; // +0x48 (8B)
    NSTimer *_deadline; // +0x50 (8B)
    DY778FansRedirector *_redirector; // +0x58 (8B)
    DY778FansWebClient *_web; // +0x60 (8B)
    NSUInteger _generation; // +0x68 (8B)
    NSUInteger _operation; // +0x70 (8B)
    NSUInteger _accountGeneration; // +0x78 (8B)
    DY778FansResult *_libraryResult; // +0x80 (8B)
    NSArray *_libraryEntries; // +0x88 (8B)
    NSMutableArray *_libraryRows; // +0x90 (8B)
    id /* block */ _enabledCheck; // +0x98 (8B)
}
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) id /* block */ terminal;
@property (nonatomic, strong) id task;
@property (nonatomic, strong) id native;
@property (nonatomic, strong) id search;
@property (nonatomic, strong) NSMutableDictionary *searchCandidates;
@property (nonatomic, strong) NSTimer *deadline;
@property (nonatomic, strong) DY778FansRedirector *redirector;
@property (nonatomic, strong) DY778FansWebClient *web;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger operation;
@property (nonatomic) NSUInteger accountGeneration;
@property (nonatomic, strong) DY778FansResult *libraryResult;
@property (nonatomic, copy) NSArray *libraryEntries;
@property (nonatomic, strong) NSMutableArray *libraryRows;
@property (nonatomic, copy) id /* block */ enabledCheck;
@property (nonatomic) BOOL backgroundWork;
@property (nonatomic, copy) id /* block */ progress;
@property (nonatomic, copy) id /* block */ partialResult;
- (id)init; // IMP: 0x247328
- (void)dealloc; // IMP: 0x2473bc
- (void)background; // IMP: 0x2474ec
- (void)accountChanged; // IMP: 0x247540
- (void)cancel; // IMP: 0x2475bc
- (void)finish:(id)arg1 error:(id)arg2; // IMP: 0x24772c
- (BOOL)prepare:(id /* block */)arg1; // IMP: 0x24777c
- (BOOL)prepare:(id /* block */)arg1 enabled:(id /* block */)arg2; // IMP: 0x247788
- (void)stage:(id)arg1 start:(id /* block */)arg2 reply:(id /* block */)arg3; // IMP: 0x2478e8
- (void)get:(id)arg1 params:(id)arg2 reply:(id /* block */)arg3; // IMP: 0x247c20
- (void)getURL:(id)arg1 params:(id)arg2 progress:(id)arg3 reply:(id /* block */)arg4; // IMP: 0x247efc
- (void)resolveParsed:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x247f78
- (BOOL)stopSearchForError:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x248240
- (BOOL)acceptSearch:(id)arg1 handle:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x248480
- (void)finishSearch:(id /* block */)arg1 error:(id)arg2; // IMP: 0x2487cc
- (void)searchHandle:(id)arg1 cursor:(id)arg2 page:(NSUInteger)arg3 completion:(id /* block */)arg4; // IMP: 0x24890c
- (void)searchWeb:(id)arg1 route:(NSUInteger)arg2 cursor:(id)arg3 page:(NSUInteger)arg4 completion:(id /* block */)arg5; // IMP: 0x2489e0
- (void)resolveInput:(id)arg1 mode:(NSInteger)arg2 completion:(id /* block */)arg3; // IMP: 0x248c64
- (void)resolveProfileInput:(id)arg1 enabled:(id /* block */)arg2 completion:(id /* block */)arg3; // IMP: 0x248cf8
- (void)queryInput:(id)arg1 mode:(NSInteger)arg2 target:(id)arg3 anchor:(id)arg4 completion:(id /* block */)arg5; // IMP: 0x248d8c
- (void)refreshPerson:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x248f8c
- (void)loadAnchor:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x248fe8
- (void)loadAnchor:(id)arg1 force:(BOOL)arg2 completion:(id /* block */)arg3; // IMP: 0x248ff4
- (id)emptyResult:(id)arg1 anchor:(id)arg2; // IMP: 0x249318
- (BOOL)hasBadge:(id)arg1 anchor:(id)arg2; // IMP: 0x24938c
- (BOOL)hasStrongBadge:(id)arg1 anchor:(id)arg2; // IMP: 0x2494d0
- (void)merge:(id)arg1 into:(id)arg2; // IMP: 0x249604
- (void)web:(id)arg1 params:(id)arg2 reply:(id /* block */)arg3; // IMP: 0x249970
- (id)cardParams:(id)arg1 anchor:(id)arg2; // IMP: 0x249a10
- (void)fetchLive:(id)arg1 anchor:(id)arg2; // IMP: 0x249b94
- (void)readNativeUser:(id)arg1 anchor:(id)arg2 reply:(id /* block */)arg3; // IMP: 0x249c5c
- (void)queryProfileLevel:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x249cd8
- (void)nativeUser:(id)arg1 anchor:(id)arg2 result:(id)arg3 triedWeb:(BOOL)arg4; // IMP: 0x249d90
- (void)nativeCard:(id)arg1 anchor:(id)arg2 result:(id)arg3; // IMP: 0x249e20
- (void)members:(id)arg1 anchor:(id)arg2 offset:(NSUInteger)arg3 page:(NSUInteger)arg4 previous:(id)arg5; // IMP: 0x24a088
- (void)completeBadge:(id)arg1 anchor:(id)arg2; // IMP: 0x24a284
- (void)finishLiveResult:(id)arg1 anchor:(id)arg2; // IMP: 0x24a5d8
- (void)loadLibraryProfile:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x24a6cc
- (void)loadLibraryProfile:(id)arg1 handle:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x24a6d8
- (void)searchLibraryRaw:(id)arg1 cursor:(id)arg2 searchID:(id)arg3 page:(NSUInteger)arg4 completion:(id /* block */)arg5; // IMP: 0x24a840
- (void)searchLibraryHandle:(id)arg1 cursor:(id)arg2 page:(NSUInteger)arg3 completion:(id /* block */)arg4; // IMP: 0x24a910
- (void)resolveLibrary:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x24a9e4
- (void)resolveLibraryEntry:(id)arg1 enabled:(id /* block */)arg2 completion:(id /* block */)arg3; // IMP: 0x24ada8
- (void)readLibraryCard:(id)arg1 entry:(id)arg2 reply:(id /* block */)arg3; // IMP: 0x24ae00
- (id)librarySnapshot:(BOOL)arg1; // IMP: 0x24aeb8
- (void)emitLibrary; // IMP: 0x24b148
- (BOOL)stopLibraryForFailure:(id)arg1; // IMP: 0x24b1c8
- (void)completeLibraryEntry:(id)arg1 index:(NSUInteger)arg2; // IMP: 0x24b3f0
- (void)queryLibraryIndex:(NSUInteger)arg1; // IMP: 0x24b510
- (void)queryLibraryForTarget:(id)arg1 entries:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x24b7b4
- (void)resumeLibraryForTarget:(id)arg1 entries:(id)arg2 result:(id)arg3 completion:(id /* block */)arg4; // IMP: 0x24b7c0
- (BOOL)backgroundWork; // IMP: 0x24bf20
- (void)setBackgroundWork:(BOOL)arg1; // IMP: 0x24bf24
- (id /* block */)progress; // IMP: 0x24bf28
- (void)setProgress:(id /* block */)arg1; // IMP: 0x24bf2c
- (id /* block */)partialResult; // IMP: 0x24bf30
- (void)setPartialResult:(id /* block */)arg1; // IMP: 0x24bf34
- (id)account; // IMP: 0x24bf38
- (void)setAccount:(id)arg1; // IMP: 0x24bf3c
- (id /* block */)terminal; // IMP: 0x24bf40
- (void)setTerminal:(id /* block */)arg1; // IMP: 0x24bf44
- (id)task; // IMP: 0x24bf48
- (void)setTask:(id)arg1; // IMP: 0x24bf4c
- (id)native; // IMP: 0x24bf68
- (void)setNative:(id)arg1; // IMP: 0x24bf6c
- (id)search; // IMP: 0x24bf88
- (void)setSearch:(id)arg1; // IMP: 0x24bf8c
- (id)searchCandidates; // IMP: 0x24bfa8
- (void)setSearchCandidates:(id)arg1; // IMP: 0x24bfac
- (id)deadline; // IMP: 0x24bfc8
- (void)setDeadline:(id)arg1; // IMP: 0x24bfcc
- (id)redirector; // IMP: 0x24bfe8
- (void)setRedirector:(id)arg1; // IMP: 0x24bfec
- (id)web; // IMP: 0x24c008
- (void)setWeb:(id)arg1; // IMP: 0x24c00c
- (NSUInteger)generation; // IMP: 0x24c028
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x24c02c
- (NSUInteger)operation; // IMP: 0x24c030
- (void)setOperation:(NSUInteger)arg1; // IMP: 0x24c034
- (NSUInteger)accountGeneration; // IMP: 0x24c038
- (void)setAccountGeneration:(NSUInteger)arg1; // IMP: 0x24c03c
- (id)libraryResult; // IMP: 0x24c040
- (void)setLibraryResult:(id)arg1; // IMP: 0x24c044
- (id)libraryEntries; // IMP: 0x24c060
- (void)setLibraryEntries:(id)arg1; // IMP: 0x24c064
- (id)libraryRows; // IMP: 0x24c068
- (void)setLibraryRows:(id)arg1; // IMP: 0x24c06c
- (id /* block */)enabledCheck; // IMP: 0x24c088
- (void)setEnabledCheck:(id /* block */)arg1; // IMP: 0x24c08c
@end

// Binary Class Addr: 0x884508 | Module: DY778/Fans | Size: 56 bytes
@interface DY778FansRowCell : UITableViewCell {
@public
    NSString *_representedID; // +0x8 (8B)
    UIImageView *_portrait; // +0x10 (8B)
    UILabel *_nameLabel; // +0x18 (8B)
    UILabel *_handleLabel; // +0x20 (8B)
    UILabel *_detailLabel; // +0x28 (8B)
    UILabel *_memberLabel; // +0x30 (8B)
}
@property (nonatomic, strong) UIImageView *portrait;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UILabel *handleLabel;
@property (nonatomic, strong) UILabel *detailLabel;
@property (nonatomic, strong) UILabel *memberLabel;
@property (nonatomic, copy) NSString *representedID;
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x245624
- (void)configureEntry:(id)arg1 detail:(id)arg2; // IMP: 0x245cdc
- (void)configureCheckinRow:(id)arg1 account:(id)arg2 selected:(BOOL)arg3; // IMP: 0x245fc8
- (void)configureRelation:(id)arg1; // IMP: 0x2461d4
- (id)representedID; // IMP: 0x246430
- (void)setRepresentedID:(id)arg1; // IMP: 0x24643c
- (id)portrait; // IMP: 0x246448
- (void)setPortrait:(id)arg1; // IMP: 0x246454
- (id)nameLabel; // IMP: 0x246480
- (void)setNameLabel:(id)arg1; // IMP: 0x24648c
- (id)handleLabel; // IMP: 0x2464b8
- (void)setHandleLabel:(id)arg1; // IMP: 0x2464c4
- (id)detailLabel; // IMP: 0x2464f0
- (void)setDetailLabel:(id)arg1; // IMP: 0x2464fc
- (id)memberLabel; // IMP: 0x246528
- (void)setMemberLabel:(id)arg1; // IMP: 0x246534
@end

// Binary Class Addr: 0x884530 | Module: DY778/Fans | Size: 112 bytes
@interface DY778FansQuerySession : NSObject {
@public
    BOOL _busy; // +0x8 (1B)
    BOOL _complete; // +0x9 (1B)
    BOOL _resumeWhenActive; // +0xa (1B)
    NSString *_identifier; // +0x10 (8B)
    NSString *_account; // +0x18 (8B)
    NSString *_status; // +0x20 (8B)
    NSDictionary *_person; // +0x28 (8B)
    NSDictionary *_anchor; // +0x30 (8B)
    NSArray *_entries; // +0x38 (8B)
    DY778FansResult *_result; // +0x40 (8B)
    NSDate *_startedAt; // +0x48 (8B)
    NSDate *_updatedAt; // +0x50 (8B)
    DY778FansService *_service; // +0x58 (8B)
    NSUInteger _generation; // +0x60 (8B)
    NSUInteger _accountGeneration; // +0x68 (8B)
}
@property (nonatomic, strong) DY778FansService *service;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger accountGeneration;
@property (nonatomic) BOOL resumeWhenActive;
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *status;
@property (nonatomic, copy) NSDictionary *person;
@property (nonatomic, copy) NSDictionary *anchor;
@property (nonatomic, copy) NSArray *entries;
@property (nonatomic, strong) DY778FansResult *result;
@property (nonatomic, strong) NSDate *startedAt;
@property (nonatomic, strong) NSDate *updatedAt;
@property (nonatomic) BOOL busy;
@property (nonatomic) BOOL complete;
+ (void)initialize; // IMP: 0x2448a8
+ (id)newSessionForPerson:(id)arg1 anchor:(id)arg2; // IMP: 0x2448fc
+ (id)historyForPerson:(id)arg1; // IMP: 0x244b80
+ (id)sessionWithRecord:(id)arg1; // IMP: 0x244f04
+ (id)sessionForPerson:(id)arg1 anchor:(id)arg2; // IMP: 0x24536c
- (id)init; // IMP: 0x2439e0
- (void)dealloc; // IMP: 0x243aac
- (id)record; // IMP: 0x243b14
- (void)publish:(BOOL)arg1; // IMP: 0x243e04
- (void)pause; // IMP: 0x243f64
- (void)scopeChanged; // IMP: 0x243fc8
- (void)background; // IMP: 0x244084
- (void)active; // IMP: 0x2440c0
- (void)resume; // IMP: 0x244128
- (id)identifier; // IMP: 0x244418
- (void)setIdentifier:(id)arg1; // IMP: 0x24441c
- (id)account; // IMP: 0x244420
- (void)setAccount:(id)arg1; // IMP: 0x244424
- (id)status; // IMP: 0x244428
- (void)setStatus:(id)arg1; // IMP: 0x24442c
- (id)person; // IMP: 0x244430
- (void)setPerson:(id)arg1; // IMP: 0x244434
- (id)anchor; // IMP: 0x244438
- (void)setAnchor:(id)arg1; // IMP: 0x24443c
- (id)entries; // IMP: 0x244440
- (void)setEntries:(id)arg1; // IMP: 0x244444
- (id)result; // IMP: 0x244448
- (void)setResult:(id)arg1; // IMP: 0x24444c
- (id)startedAt; // IMP: 0x244468
- (void)setStartedAt:(id)arg1; // IMP: 0x24446c
- (id)updatedAt; // IMP: 0x244488
- (void)setUpdatedAt:(id)arg1; // IMP: 0x24448c
- (BOOL)busy; // IMP: 0x2444a8
- (void)setBusy:(BOOL)arg1; // IMP: 0x2444ac
- (BOOL)complete; // IMP: 0x2444b0
- (void)setComplete:(BOOL)arg1; // IMP: 0x2444b4
- (id)service; // IMP: 0x2444b8
- (void)setService:(id)arg1; // IMP: 0x2444bc
- (NSUInteger)generation; // IMP: 0x2444d8
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x2444dc
- (NSUInteger)accountGeneration; // IMP: 0x2444e0
- (void)setAccountGeneration:(NSUInteger)arg1; // IMP: 0x2444e4
- (BOOL)resumeWhenActive; // IMP: 0x2444e8
- (void)setResumeWhenActive:(BOOL)arg1; // IMP: 0x2444ec
@end

// Binary Class Addr: 0x8845a8 | Module: DY778/Fans | Size: 48 bytes
@interface DY778FansWebClient : NSObject <NSURLSessionDataDelegate> {
@public
    NSURLSession *_session; // +0x8 (8B)
    NSURLSessionDataTask *_task; // +0x10 (8B)
    NSMutableData *_data; // +0x18 (8B)
    id /* block */ _completion; // +0x20 (8B)
    NSUInteger _generation; // +0x28 (8B)
}
@property (nonatomic, strong) NSURLSession *session;
@property (nonatomic, strong) NSURLSessionDataTask *task;
@property (nonatomic, strong) NSMutableData *data;
@property (nonatomic, copy) id /* block */ completion;
@property (nonatomic) NSUInteger generation;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)cancel; // IMP: 0x255058
- (void)finish:(id)arg1 error:(id)arg2; // IMP: 0x2550a4
- (void)requestURL:(id)arg1 origin:(id)arg2 cookie:(id)arg3 quick:(BOOL)arg4; // IMP: 0x2550f4
- (void)get:(id)arg1 params:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x2552ec
- (void)URLSession:(id)arg1 task:(id)arg2 willPerformHTTPRedirection:(id)arg3 newRequest:(id)arg4 completionHandler:(id /* block */)arg5; // IMP: 0x2558a8
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveResponse:(id)arg3 completionHandler:(id /* block */)arg4; // IMP: 0x255920
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveData:(id)arg3; // IMP: 0x255a10
- (void)URLSession:(id)arg1 task:(id)arg2 didCompleteWithError:(id)arg3; // IMP: 0x255acc
- (id)session; // IMP: 0x255cfc
- (void)setSession:(id)arg1; // IMP: 0x255d00
- (id)task; // IMP: 0x255d1c
- (void)setTask:(id)arg1; // IMP: 0x255d20
- (id)data; // IMP: 0x255d3c
- (void)setData:(id)arg1; // IMP: 0x255d40
- (id /* block */)completion; // IMP: 0x255d5c
- (void)setCompletion:(id /* block */)arg1; // IMP: 0x255d60
- (NSUInteger)generation; // IMP: 0x255d64
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x255d68
@end

// Binary Class Addr: 0x8845f8 | Module: DY778/Core | Size: 184 bytes
@interface DY778FollowJob : NSObject {
@public
    BOOL _reading; // +0x8 (1B)
    BOOL _removing; // +0x9 (1B)
    BOOL _waiting; // +0xa (1B)
    BOOL _failed; // +0xb (1B)
    BOOL _more; // +0xc (1B)
    BOOL _excludeMutual; // +0xd (1B)
    BOOL _excludeSpecial; // +0xe (1B)
    BOOL _excludeRemark; // +0xf (1B)
    NSString *_account; // +0x10 (8B)
    NSString *_message; // +0x18 (8B)
    NSString *_toastToken; // +0x20 (8B)
    NSMutableArray *_users; // +0x28 (8B)
    NSMutableSet *_seen; // +0x30 (8B)
    NSMutableSet *_cursors; // +0x38 (8B)
    NSMutableSet *_selected; // +0x40 (8B)
    NSMutableSet *_excluded; // +0x48 (8B)
    NSMutableSet *_uncertain; // +0x50 (8B)
    NSArray *_queue; // +0x58 (8B)
    id _manager; // +0x60 (8B)
    DY778ListNativeRequest *_request; // +0x68 (8B)
    NSDictionary *_checkpoint; // +0x70 (8B)
    NSTimer *_timer; // +0x78 (8B)
    id /* block */ _changed; // +0x80 (8B)
    NSUInteger _generation; // +0x88 (8B)
    NSUInteger _pages; // +0x90 (8B)
    NSUInteger _completed; // +0x98 (8B)
    double _nextAt; // +0xa0 (8B)
    double _waitingAt; // +0xa8 (8B)
    double _removeStartedAt; // +0xb0 (8B)
}
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *message;
@property (nonatomic, copy) NSString *toastToken;
@property (nonatomic, strong) NSMutableArray *users;
@property (nonatomic, strong) NSMutableSet *seen;
@property (nonatomic, strong) NSMutableSet *cursors;
@property (nonatomic, strong) NSMutableSet *selected;
@property (nonatomic, strong) NSMutableSet *excluded;
@property (nonatomic, strong) NSMutableSet *uncertain;
@property (nonatomic, strong) NSArray *queue;
@property (nonatomic, strong) id manager;
@property (nonatomic, strong) DY778ListNativeRequest *request;
@property (nonatomic, strong) NSDictionary *checkpoint;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, copy) id /* block */ changed;
@property (nonatomic) BOOL reading;
@property (nonatomic) BOOL removing;
@property (nonatomic) BOOL waiting;
@property (nonatomic) BOOL failed;
@property (nonatomic) BOOL more;
@property (nonatomic) BOOL excludeMutual;
@property (nonatomic) BOOL excludeSpecial;
@property (nonatomic) BOOL excludeRemark;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger pages;
@property (nonatomic) NSUInteger completed;
@property (nonatomic) double nextAt;
@property (nonatomic) double waitingAt;
@property (nonatomic) double removeStartedAt;
+ (id)shared; // IMP: 0x2568d4
- (id)exclusionKey; // IMP: 0x2569c0
- (id)uncertainKey; // IMP: 0x256a08
- (void)saveExcluded; // IMP: 0x256a50
- (void)saveUncertain; // IMP: 0x256b10
- (void)background; // IMP: 0x256bb4
- (void)settingsChanged; // IMP: 0x256bf0
- (void)releaseTransient; // IMP: 0x256c5c
- (void)reset; // IMP: 0x256cd4
- (void)render; // IMP: 0x25711c
- (BOOL)protectedUser:(id)arg1; // IMP: 0x257260
- (void)stop; // IMP: 0x257408
- (void)tick; // IMP: 0x257620
- (void)resume; // IMP: 0x2577fc
- (void)readPage; // IMP: 0x257a78
- (void)startRemoval; // IMP: 0x257cb8
- (void)removeNext; // IMP: 0x257fcc
- (id)account; // IMP: 0x258330
- (void)setAccount:(id)arg1; // IMP: 0x258334
- (id)message; // IMP: 0x258338
- (void)setMessage:(id)arg1; // IMP: 0x25833c
- (id)toastToken; // IMP: 0x258340
- (void)setToastToken:(id)arg1; // IMP: 0x258344
- (id)users; // IMP: 0x258348
- (void)setUsers:(id)arg1; // IMP: 0x25834c
- (id)seen; // IMP: 0x258368
- (void)setSeen:(id)arg1; // IMP: 0x25836c
- (id)cursors; // IMP: 0x258388
- (void)setCursors:(id)arg1; // IMP: 0x25838c
- (id)selected; // IMP: 0x2583a8
- (void)setSelected:(id)arg1; // IMP: 0x2583ac
- (id)excluded; // IMP: 0x2583c8
- (void)setExcluded:(id)arg1; // IMP: 0x2583cc
- (id)uncertain; // IMP: 0x2583e8
- (void)setUncertain:(id)arg1; // IMP: 0x2583ec
- (id)queue; // IMP: 0x258408
- (void)setQueue:(id)arg1; // IMP: 0x25840c
- (id)manager; // IMP: 0x258428
- (void)setManager:(id)arg1; // IMP: 0x25842c
- (id)request; // IMP: 0x258448
- (void)setRequest:(id)arg1; // IMP: 0x25844c
- (id)checkpoint; // IMP: 0x258468
- (void)setCheckpoint:(id)arg1; // IMP: 0x25846c
- (id)timer; // IMP: 0x258488
- (void)setTimer:(id)arg1; // IMP: 0x25848c
- (id /* block */)changed; // IMP: 0x2584a8
- (void)setChanged:(id /* block */)arg1; // IMP: 0x2584ac
- (BOOL)reading; // IMP: 0x2584b0
- (void)setReading:(BOOL)arg1; // IMP: 0x2584b4
- (BOOL)removing; // IMP: 0x2584b8
- (void)setRemoving:(BOOL)arg1; // IMP: 0x2584bc
- (BOOL)waiting; // IMP: 0x2584c0
- (void)setWaiting:(BOOL)arg1; // IMP: 0x2584c4
- (BOOL)failed; // IMP: 0x2584c8
- (void)setFailed:(BOOL)arg1; // IMP: 0x2584cc
- (BOOL)more; // IMP: 0x2584d0
- (void)setMore:(BOOL)arg1; // IMP: 0x2584d4
- (BOOL)excludeMutual; // IMP: 0x2584d8
- (void)setExcludeMutual:(BOOL)arg1; // IMP: 0x2584dc
- (BOOL)excludeSpecial; // IMP: 0x2584e0
- (void)setExcludeSpecial:(BOOL)arg1; // IMP: 0x2584e4
- (BOOL)excludeRemark; // IMP: 0x2584e8
- (void)setExcludeRemark:(BOOL)arg1; // IMP: 0x2584ec
- (NSUInteger)generation; // IMP: 0x2584f0
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x2584f4
- (NSUInteger)pages; // IMP: 0x2584f8
- (void)setPages:(NSUInteger)arg1; // IMP: 0x2584fc
- (NSUInteger)completed; // IMP: 0x258500
- (void)setCompleted:(NSUInteger)arg1; // IMP: 0x258504
- (double)nextAt; // IMP: 0x258508
- (void)setNextAt:(double)arg1; // IMP: 0x25850c
- (double)waitingAt; // IMP: 0x258510
- (void)setWaitingAt:(double)arg1; // IMP: 0x258518
- (double)removeStartedAt; // IMP: 0x258520
- (void)setRemoveStartedAt:(double)arg1; // IMP: 0x258528
@end

// Binary Class Addr: 0x884620 | Module: DY778/Core | Size: 80 bytes
@interface DY778FollowViewController : UIViewController <UITableViewDataSource, UITableViewDelegate, UISearchResultsUpdating> {
@public
    DY778FollowJob *_job; // +0x8 (8B)
    UITableView *_table; // +0x10 (8B)
    UISearchController *_search; // +0x18 (8B)
    UISegmentedControl *_scope; // +0x20 (8B)
    UIActivityIndicatorView *_spinner; // +0x28 (8B)
    UILabel *_status; // +0x30 (8B)
    UILabel *_count; // +0x38 (8B)
    UIButton *_clearButton; // +0x40 (8B)
    NSArray *_visible; // +0x48 (8B)
}
@property (nonatomic, strong) DY778FollowJob *job;
@property (nonatomic, strong) UITableView *table;
@property (nonatomic, strong) UISearchController *search;
@property (nonatomic, strong) UISegmentedControl *scope;
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@property (nonatomic, strong) UILabel *status;
@property (nonatomic, strong) UILabel *count;
@property (nonatomic, strong) UIButton *clearButton;
@property (nonatomic, strong) NSArray *visible;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x259040
- (void)dealloc; // IMP: 0x25a260
- (void)viewDidDisappear:(BOOL)arg1; // IMP: 0x25a2b0
- (void)updateSearchResultsForSearchController:(id)arg1; // IMP: 0x25a380
- (void)render; // IMP: 0x25a384
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x25aaf0
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x25ab1c
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x25b154
- (id)tableView:(id)arg1 trailingSwipeActionsConfigurationForRowAtIndexPath:(id)arg2; // IMP: 0x25b278
- (void)options; // IMP: 0x25b45c
- (void)confirmClear; // IMP: 0x25b928
- (id)job; // IMP: 0x25bba0
- (void)setJob:(id)arg1; // IMP: 0x25bbac
- (id)table; // IMP: 0x25bbd8
- (void)setTable:(id)arg1; // IMP: 0x25bbe4
- (id)search; // IMP: 0x25bc10
- (void)setSearch:(id)arg1; // IMP: 0x25bc1c
- (id)scope; // IMP: 0x25bc48
- (void)setScope:(id)arg1; // IMP: 0x25bc54
- (id)spinner; // IMP: 0x25bc80
- (void)setSpinner:(id)arg1; // IMP: 0x25bc8c
- (id)status; // IMP: 0x25bcb8
- (void)setStatus:(id)arg1; // IMP: 0x25bcc4
- (id)count; // IMP: 0x25bcf0
- (void)setCount:(id)arg1; // IMP: 0x25bcfc
- (id)clearButton; // IMP: 0x25bd28
- (void)setClearButton:(id)arg1; // IMP: 0x25bd34
- (id)visible; // IMP: 0x25bd60
- (void)setVisible:(id)arg1; // IMP: 0x25bd6c
@end

// Binary Class Addr: 0x884698 | Module: DY778/Core | Size: 56 bytes
@interface DY778LampVisit : NSObject {
@public
    NSString *_room; // +0x8 (8B)
    NSString *_account; // +0x10 (8B)
    NSString *_day; // +0x18 (8B)
    NSUInteger _generation; // +0x20 (8B)
    NSUInteger _mask; // +0x28 (8B)
    DY778LampRun *_run; // +0x30 (8B)
}
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *day;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger mask;
@property (nonatomic, strong) DY778LampRun *run;
- (id)room; // IMP: 0x25c354
- (void)setRoom:(id)arg1; // IMP: 0x25c358
- (id)account; // IMP: 0x25c35c
- (void)setAccount:(id)arg1; // IMP: 0x25c360
- (id)day; // IMP: 0x25c364
- (void)setDay:(id)arg1; // IMP: 0x25c368
- (NSUInteger)generation; // IMP: 0x25c36c
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x25c370
- (NSUInteger)mask; // IMP: 0x25c374
- (void)setMask:(NSUInteger)arg1; // IMP: 0x25c378
- (id)run; // IMP: 0x25c37c
- (void)setRun:(id)arg1; // IMP: 0x25c380
@end

// Binary Class Addr: 0x8846e8 | Module: DY778/Core | Size: 192 bytes
@interface DY778LampRun : NSObject {
@public
    BOOL _finished; // +0x8 (1B)
    BOOL _done; // +0x9 (1B)
    BOOL _renewDone; // +0xa (1B)
    BOOL _allCostsKnown; // +0xb (1B)
    BOOL _submitted; // +0xc (1B)
    BOOL _crossedDay; // +0xd (1B)
    UIViewController *_owner; // +0x10 (8B)
    NSString *_room; // +0x18 (8B)
    NSString *_account; // +0x20 (8B)
    NSString *_anchor; // +0x28 (8B)
    NSString *_day; // +0x30 (8B)
    NSUInteger _generation; // +0x38 (8B)
    NSUInteger _mask; // +0x40 (8B)
    NSUInteger _serial; // +0x48 (8B)
    NSUInteger _reads; // +0x50 (8B)
    NSUInteger _contextTries; // +0x58 (8B)
    NSUInteger _prepareTries; // +0x60 (8B)
    NSUInteger _resetRetries; // +0x68 (8B)
    NSUInteger _mutation; // +0x70 (8B)
    NSInteger _taskType; // +0x78 (8B)
    NSInteger _totalCost; // +0x80 (8B)
    NSDictionary *_context; // +0x88 (8B)
    NSDictionary *_snapshot; // +0x90 (8B)
    NSDictionary *_task; // +0x98 (8B)
    NSDictionary *_prepared; // +0xa0 (8B)
    NSNumber *_before; // +0xa8 (8B)
    NSNumber *_receipt; // +0xb0 (8B)
    id _readTask; // +0xb8 (8B)
}
@property (nonatomic, weak) UIViewController *owner;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *anchor;
@property (nonatomic, copy) NSString *day;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger mask;
@property (nonatomic) NSUInteger serial;
@property (nonatomic) NSUInteger reads;
@property (nonatomic) NSUInteger contextTries;
@property (nonatomic) NSUInteger prepareTries;
@property (nonatomic) NSUInteger resetRetries;
@property (nonatomic) NSUInteger mutation;
@property (nonatomic) NSInteger taskType;
@property (nonatomic) BOOL finished;
@property (nonatomic) BOOL done;
@property (nonatomic) BOOL renewDone;
@property (nonatomic) BOOL allCostsKnown;
@property (nonatomic) BOOL submitted;
@property (nonatomic) BOOL crossedDay;
@property (nonatomic) NSInteger totalCost;
@property (nonatomic, strong) NSDictionary *context;
@property (nonatomic, strong) NSDictionary *snapshot;
@property (nonatomic, strong) NSDictionary *task;
@property (nonatomic, strong) NSDictionary *prepared;
@property (nonatomic, strong) NSNumber *before;
@property (nonatomic, strong) NSNumber *receipt;
@property (nonatomic, strong) id readTask;
- (BOOL)scopeValid; // IMP: 0x25c3c0
- (BOOL)current; // IMP: 0x25c618
- (void)cancel; // IMP: 0x25c658
- (void)finish:(id)arg1; // IMP: 0x25c6d8
- (NSUInteger)waitForReply; // IMP: 0x25c924
- (BOOL)retryDailyReset; // IMP: 0x25c9a0
- (BOOL)accept:(NSUInteger)arg1; // IMP: 0x25ca4c
- (void)start; // IMP: 0x25ca9c
- (void)readSnapshot:(BOOL)arg1; // IMP: 0x25cc80
- (void)chooseStep; // IMP: 0x25cf48
- (void)readBefore; // IMP: 0x25d4bc
- (void)reserveAndSend; // IMP: 0x25d5a4
- (void)readAfter; // IMP: 0x25d7a8
- (id)owner; // IMP: 0x25d84c
- (void)setOwner:(id)arg1; // IMP: 0x25d860
- (id)room; // IMP: 0x25d864
- (void)setRoom:(id)arg1; // IMP: 0x25d868
- (id)account; // IMP: 0x25d86c
- (void)setAccount:(id)arg1; // IMP: 0x25d870
- (id)anchor; // IMP: 0x25d874
- (void)setAnchor:(id)arg1; // IMP: 0x25d878
- (id)day; // IMP: 0x25d87c
- (void)setDay:(id)arg1; // IMP: 0x25d880
- (NSUInteger)generation; // IMP: 0x25d884
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x25d888
- (NSUInteger)mask; // IMP: 0x25d88c
- (void)setMask:(NSUInteger)arg1; // IMP: 0x25d890
- (NSUInteger)serial; // IMP: 0x25d894
- (void)setSerial:(NSUInteger)arg1; // IMP: 0x25d898
- (NSUInteger)reads; // IMP: 0x25d89c
- (void)setReads:(NSUInteger)arg1; // IMP: 0x25d8a0
- (NSUInteger)contextTries; // IMP: 0x25d8a4
- (void)setContextTries:(NSUInteger)arg1; // IMP: 0x25d8a8
- (NSUInteger)prepareTries; // IMP: 0x25d8ac
- (void)setPrepareTries:(NSUInteger)arg1; // IMP: 0x25d8b0
- (NSUInteger)resetRetries; // IMP: 0x25d8b4
- (void)setResetRetries:(NSUInteger)arg1; // IMP: 0x25d8b8
- (NSUInteger)mutation; // IMP: 0x25d8bc
- (void)setMutation:(NSUInteger)arg1; // IMP: 0x25d8c0
- (NSInteger)taskType; // IMP: 0x25d8c4
- (void)setTaskType:(NSInteger)arg1; // IMP: 0x25d8c8
- (BOOL)finished; // IMP: 0x25d8cc
- (void)setFinished:(BOOL)arg1; // IMP: 0x25d8d0
- (BOOL)done; // IMP: 0x25d8d4
- (void)setDone:(BOOL)arg1; // IMP: 0x25d8d8
- (BOOL)renewDone; // IMP: 0x25d8dc
- (void)setRenewDone:(BOOL)arg1; // IMP: 0x25d8e0
- (BOOL)allCostsKnown; // IMP: 0x25d8e4
- (void)setAllCostsKnown:(BOOL)arg1; // IMP: 0x25d8e8
- (BOOL)submitted; // IMP: 0x25d8ec
- (void)setSubmitted:(BOOL)arg1; // IMP: 0x25d8f0
- (BOOL)crossedDay; // IMP: 0x25d8f4
- (void)setCrossedDay:(BOOL)arg1; // IMP: 0x25d8f8
- (NSInteger)totalCost; // IMP: 0x25d8fc
- (void)setTotalCost:(NSInteger)arg1; // IMP: 0x25d900
- (id)context; // IMP: 0x25d904
- (void)setContext:(id)arg1; // IMP: 0x25d908
- (id)snapshot; // IMP: 0x25d924
- (void)setSnapshot:(id)arg1; // IMP: 0x25d928
- (id)task; // IMP: 0x25d944
- (void)setTask:(id)arg1; // IMP: 0x25d948
- (id)prepared; // IMP: 0x25d964
- (void)setPrepared:(id)arg1; // IMP: 0x25d968
- (id)before; // IMP: 0x25d984
- (void)setBefore:(id)arg1; // IMP: 0x25d988
- (id)receipt; // IMP: 0x25d9a4
- (void)setReceipt:(id)arg1; // IMP: 0x25d9a8
- (id)readTask; // IMP: 0x25d9c4
- (void)setReadTask:(id)arg1; // IMP: 0x25d9c8
@end

// Binary Class Addr: 0x884738 | Module: DY778/Core | Size: 16 bytes
@interface DY778LampWeakHost : NSObject {
@public
    UIViewController *_owner; // +0x8 (8B)
}
@property (nonatomic, weak) UIViewController *owner;
- (id)owner; // IMP: 0x2613ac
- (void)setOwner:(id)arg1; // IMP: 0x2613c0
@end

// Binary Class Addr: 0x884788 | Module: DY778/ListClear | Size: 64 bytes
@interface DY778ListClearReceipt : NSObject {
@public
    BOOL _intercepted; // +0x8 (1B)
    BOOL _submitted; // +0x9 (1B)
    BOOL _received; // +0xa (1B)
    BOOL _verified; // +0xb (1B)
    NSUInteger _kind; // +0x10 (8B)
    NSSet *_expectedIDs; // +0x18 (8B)
    NSSet *_failedIDs; // +0x20 (8B)
    id /* block */ _current; // +0x28 (8B)
    id _task; // +0x30 (8B)
    NSString *_failureReason; // +0x38 (8B)
}
@property (nonatomic) NSUInteger kind;
@property (nonatomic, copy) NSSet *expectedIDs;
@property (nonatomic, copy) NSSet *failedIDs;
@property (nonatomic, copy) id /* block */ current;
@property (nonatomic, strong) id task;
@property (nonatomic) BOOL intercepted;
@property (nonatomic) BOOL submitted;
@property (nonatomic) BOOL received;
@property (nonatomic) BOOL verified;
@property (nonatomic, copy) NSString *failureReason;
- (NSUInteger)kind; // IMP: 0x264460
- (void)setKind:(NSUInteger)arg1; // IMP: 0x264464
- (id)expectedIDs; // IMP: 0x264468
- (void)setExpectedIDs:(id)arg1; // IMP: 0x26446c
- (id)failedIDs; // IMP: 0x264470
- (void)setFailedIDs:(id)arg1; // IMP: 0x264474
- (id /* block */)current; // IMP: 0x264478
- (void)setCurrent:(id /* block */)arg1; // IMP: 0x26447c
- (id)task; // IMP: 0x264480
- (void)setTask:(id)arg1; // IMP: 0x264484
- (BOOL)intercepted; // IMP: 0x2644a0
- (void)setIntercepted:(BOOL)arg1; // IMP: 0x2644a4
- (BOOL)submitted; // IMP: 0x2644a8
- (void)setSubmitted:(BOOL)arg1; // IMP: 0x2644ac
- (BOOL)received; // IMP: 0x2644b0
- (void)setReceived:(BOOL)arg1; // IMP: 0x2644b4
- (BOOL)verified; // IMP: 0x2644b8
- (void)setVerified:(BOOL)arg1; // IMP: 0x2644bc
- (id)failureReason; // IMP: 0x2644c0
- (void)setFailureReason:(id)arg1; // IMP: 0x2644c4
@end

// Binary Class Addr: 0x8847b0 | Module: DY778/ListClear | Size: 312 bytes
@interface DY778ListClearJob : NSObject <UIGestureRecognizerDelegate> {
@public
    /* anonymous struct */ void *_state; // +0x8 (56B)
    BOOL _hasUnavailableItems; // +0x40 (1B)
    BOOL _reverseOrder; // +0x41 (1B)
    BOOL _nextFirst; // +0x42 (1B)
    BOOL _slowed; // +0x43 (1B)
    BOOL _verificationVisible; // +0x44 (1B)
    BOOL _fromSettings; // +0x45 (1B)
    BOOL _collectionSelection; // +0x46 (1B)
    BOOL _classificationReady; // +0x47 (1B)
    NSUInteger _kind; // +0x48 (8B)
    NSString *_account; // +0x50 (8B)
    id _user; // +0x58 (8B)
    id _dataController; // +0x60 (8B)
    NSMutableArray *_snapshot; // +0x68 (8B)
    NSMutableSet *_seenIDs; // +0x70 (8B)
    NSMutableSet *_seenCursors; // +0x78 (8B)
    DY778ListClearReceipt *_receipt; // +0x80 (8B)
    UIViewController *_owner; // +0x88 (8B)
    UIViewController *_mergedContainer; // +0x90 (8B)
    NSString *_toastToken; // +0x98 (8B)
    NSTimer *_monitor; // +0xa0 (8B)
    NSUInteger _readLimit; // +0xa8 (8B)
    double _nextStepAt; // +0xb0 (8B)
    double _requestStartedAt; // +0xb8 (8B)
    double _timeoutAt; // +0xc0 (8B)
    NSString *_pauseReason; // +0xc8 (8B)
    NSDictionary *_readCheckpoint; // +0xd0 (8B)
    id _folder; // +0xd8 (8B)
    id _folderReader; // +0xe0 (8B)
    DY778ListNativeRequest *_folderRequest; // +0xe8 (8B)
    NSUInteger _collectionScope; // +0xf0 (8B)
    NSMutableSet *_classifiedIDs; // +0xf8 (8B)
    NSArray *_folders; // +0x100 (8B)
    NSArray *_selectedFolderIDs; // +0x108 (8B)
    NSArray *_readModelsCheckpoint; // +0x110 (8B)
    NSUInteger _folderIndex; // +0x118 (8B)
    NSUInteger _readRetryCount; // +0x120 (8B)
    NSString *_taskID; // +0x128 (8B)
    NSString *_progressMessage; // +0x130 (8B)
}
@property (nonatomic, readonly) BOOL active;
@property (nonatomic) NSUInteger kind;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, strong) id user;
@property (nonatomic, strong) id dataController;
@property (nonatomic, strong) NSMutableArray *snapshot;
@property (nonatomic, strong) NSMutableSet *seenIDs;
@property (nonatomic, strong) NSMutableSet *seenCursors;
@property (nonatomic, strong) DY778ListClearReceipt *receipt;
@property (nonatomic, weak) UIViewController *owner;
@property (nonatomic, weak) UIViewController *mergedContainer;
@property (nonatomic, copy) NSString *toastToken;
@property (nonatomic, strong) NSTimer *monitor;
@property (nonatomic) BOOL hasUnavailableItems;
@property (nonatomic) NSUInteger readLimit;
@property (nonatomic) BOOL reverseOrder;
@property (nonatomic) BOOL nextFirst;
@property (nonatomic) BOOL slowed;
@property (nonatomic) BOOL verificationVisible;
@property (nonatomic) double nextStepAt;
@property (nonatomic) double requestStartedAt;
@property (nonatomic) double timeoutAt;
@property (nonatomic, copy) NSString *pauseReason;
@property (nonatomic, copy) NSDictionary *readCheckpoint;
@property (nonatomic, strong) id folder;
@property (nonatomic, strong) id folderReader;
@property (nonatomic, strong) DY778ListNativeRequest *folderRequest;
@property (nonatomic) BOOL fromSettings;
@property (nonatomic) BOOL collectionSelection;
@property (nonatomic) BOOL classificationReady;
@property (nonatomic) NSUInteger collectionScope;
@property (nonatomic, strong) NSMutableSet *classifiedIDs;
@property (nonatomic, copy) NSArray *folders;
@property (nonatomic, copy) NSArray *selectedFolderIDs;
@property (nonatomic, copy) NSArray *readModelsCheckpoint;
@property (nonatomic) NSUInteger folderIndex;
@property (nonatomic) NSUInteger readRetryCount;
@property (nonatomic, copy) NSString *taskID;
@property (nonatomic, copy) NSString *progressMessage;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (id)shared; // IMP: 0x26ba4c
- (BOOL)active; // IMP: 0x2644f0
- (void)background; // IMP: 0x2644f8
- (void)settingsChanged; // IMP: 0x264504
- (BOOL)current; // IMP: 0x264568
- (void)updateProgress; // IMP: 0x26468c
- (void)updateProgressBeginning:(BOOL)arg1; // IMP: 0x264694
- (void)finish:(id)arg1 success:(BOOL)arg2 uncertain:(BOOL)arg3; // IMP: 0x264ac0
- (void)stop:(id)arg1; // IMP: 0x264e70
- (void)tick; // IMP: 0x264f58
- (void)resumeReading; // IMP: 0x265100
- (void)showTaskFrom:(id)arg1; // IMP: 0x265514
- (id)cursor; // IMP: 0x2658b4
- (void)readPage:(BOOL)arg1; // IMP: 0x265960
- (void)readClassificationItems:(id)arg1 disabled:(id)arg2 more:(id)arg3 cursor:(id)arg4; // IMP: 0x265f0c
- (BOOL)prepareFolderReader; // IMP: 0x2662e0
- (void)completeReadScope; // IMP: 0x266428
- (void)beginRemoval; // IMP: 0x266604
- (void)removeNextBatch; // IMP: 0x266730
- (void)startKind:(NSUInteger)arg1 user:(id)arg2 owner:(id)arg3 mergedContainer:(id)arg4; // IMP: 0x266bf8
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x2671e0
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x267234
- (void)confirmKind:(NSUInteger)arg1 user:(id)arg2 owner:(id)arg3 merged:(id)arg4 limit:(NSUInteger)arg5; // IMP: 0x267238
- (void)longPress:(id)arg1; // IMP: 0x2676d0
- (void)chooseKind:(NSUInteger)arg1 user:(id)arg2 owner:(id)arg3 merged:(id)arg4 settings:(BOOL)arg5 folder:(id)arg6; // IMP: 0x267780
- (id)collectionState; // IMP: 0x267b08
- (NSUInteger)kind; // IMP: 0x267e58
- (void)setKind:(NSUInteger)arg1; // IMP: 0x267e5c
- (id)account; // IMP: 0x267e60
- (void)setAccount:(id)arg1; // IMP: 0x267e64
- (id)user; // IMP: 0x267e68
- (void)setUser:(id)arg1; // IMP: 0x267e6c
- (id)dataController; // IMP: 0x267e88
- (void)setDataController:(id)arg1; // IMP: 0x267e8c
- (id)snapshot; // IMP: 0x267ea8
- (void)setSnapshot:(id)arg1; // IMP: 0x267eac
- (id)seenIDs; // IMP: 0x267ec8
- (void)setSeenIDs:(id)arg1; // IMP: 0x267ecc
- (id)seenCursors; // IMP: 0x267ee8
- (void)setSeenCursors:(id)arg1; // IMP: 0x267eec
- (id)receipt; // IMP: 0x267f08
- (void)setReceipt:(id)arg1; // IMP: 0x267f0c
- (id)owner; // IMP: 0x267f28
- (void)setOwner:(id)arg1; // IMP: 0x267f3c
- (id)mergedContainer; // IMP: 0x267f40
- (void)setMergedContainer:(id)arg1; // IMP: 0x267f54
- (id)toastToken; // IMP: 0x267f58
- (void)setToastToken:(id)arg1; // IMP: 0x267f5c
- (id)monitor; // IMP: 0x267f60
- (void)setMonitor:(id)arg1; // IMP: 0x267f64
- (BOOL)hasUnavailableItems; // IMP: 0x267f80
- (void)setHasUnavailableItems:(BOOL)arg1; // IMP: 0x267f88
- (NSUInteger)readLimit; // IMP: 0x267f90
- (void)setReadLimit:(NSUInteger)arg1; // IMP: 0x267f94
- (BOOL)reverseOrder; // IMP: 0x267f98
- (void)setReverseOrder:(BOOL)arg1; // IMP: 0x267fa0
- (BOOL)nextFirst; // IMP: 0x267fa8
- (void)setNextFirst:(BOOL)arg1; // IMP: 0x267fb0
- (BOOL)slowed; // IMP: 0x267fb8
- (void)setSlowed:(BOOL)arg1; // IMP: 0x267fc0
- (BOOL)verificationVisible; // IMP: 0x267fc8
- (void)setVerificationVisible:(BOOL)arg1; // IMP: 0x267fd0
- (double)nextStepAt; // IMP: 0x267fd8
- (void)setNextStepAt:(double)arg1; // IMP: 0x267fe0
- (double)requestStartedAt; // IMP: 0x267fe8
- (void)setRequestStartedAt:(double)arg1; // IMP: 0x267fec
- (double)timeoutAt; // IMP: 0x267ff0
- (void)setTimeoutAt:(double)arg1; // IMP: 0x267ff8
- (id)pauseReason; // IMP: 0x268000
- (void)setPauseReason:(id)arg1; // IMP: 0x268004
- (id)readCheckpoint; // IMP: 0x268008
- (void)setReadCheckpoint:(id)arg1; // IMP: 0x26800c
- (id)folder; // IMP: 0x268010
- (void)setFolder:(id)arg1; // IMP: 0x268014
- (id)folderReader; // IMP: 0x268030
- (void)setFolderReader:(id)arg1; // IMP: 0x268034
- (id)folderRequest; // IMP: 0x268050
- (void)setFolderRequest:(id)arg1; // IMP: 0x268054
- (BOOL)fromSettings; // IMP: 0x268070
- (void)setFromSettings:(BOOL)arg1; // IMP: 0x268078
- (BOOL)collectionSelection; // IMP: 0x268080
- (void)setCollectionSelection:(BOOL)arg1; // IMP: 0x268088
- (BOOL)classificationReady; // IMP: 0x268090
- (void)setClassificationReady:(BOOL)arg1; // IMP: 0x268098
- (NSUInteger)collectionScope; // IMP: 0x2680a0
- (void)setCollectionScope:(NSUInteger)arg1; // IMP: 0x2680a4
- (id)classifiedIDs; // IMP: 0x2680a8
- (void)setClassifiedIDs:(id)arg1; // IMP: 0x2680ac
- (id)folders; // IMP: 0x2680c8
- (void)setFolders:(id)arg1; // IMP: 0x2680cc
- (id)selectedFolderIDs; // IMP: 0x2680d4
- (void)setSelectedFolderIDs:(id)arg1; // IMP: 0x2680d8
- (id)readModelsCheckpoint; // IMP: 0x2680e0
- (void)setReadModelsCheckpoint:(id)arg1; // IMP: 0x2680e4
- (NSUInteger)folderIndex; // IMP: 0x2680e8
- (void)setFolderIndex:(NSUInteger)arg1; // IMP: 0x2680ec
- (NSUInteger)readRetryCount; // IMP: 0x2680f4
- (void)setReadRetryCount:(NSUInteger)arg1; // IMP: 0x2680f8
- (id)taskID; // IMP: 0x268100
- (void)setTaskID:(id)arg1; // IMP: 0x268104
- (id)progressMessage; // IMP: 0x26810c
- (void)setProgressMessage:(id)arg1; // IMP: 0x268110
@end

// Binary Class Addr: 0x884800 | Module: DY778/ListClear | Size: 8 bytes
@interface DY778ListClearSettingsViewController : DY778RadarTableController {
@public
}
- (void)viewDidLoad; // IMP: 0x26bb24
- (void)refresh; // IMP: 0x26bb68
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x26bb94
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x26bb98
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x26bbb4
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x26bbf4
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x26bbf8
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x26bdbc
- (void)toggle:(id)arg1; // IMP: 0x26bf64
@end

// Binary Class Addr: 0x884850 | Module: DY778/ListClear | Size: 8 bytes
@interface DY778ListFolderPrivacyBadge : UILabel {
@public
}
- (CGSize)intrinsicContentSize; // IMP: 0x26cf8c
- (CGSize)sizeThatFits:(CGSize)arg1; // IMP: 0x26cfb8
- (void)drawTextInRect:(CGRect)arg1; // IMP: 0x26cfe4
- (void)layoutSubviews; // IMP: 0x26d02c
@end

// Binary Class Addr: 0x8848a0 | Module: DY778/ListClear | Size: 200 bytes
@interface DY778ListFolderViewController : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    BOOL _waiting; // +0x8 (1B)
    BOOL _more; // +0x9 (1B)
    BOOL _failed; // +0xa (1B)
    BOOL _first; // +0xb (1B)
    BOOL _allWorks; // +0xc (1B)
    BOOL _unclassified; // +0xd (1B)
    BOOL _allFolders; // +0xe (1B)
    BOOL _wasRunning; // +0xf (1B)
    NSString *_account; // +0x10 (8B)
    NSString *_message; // +0x18 (8B)
    NSString *_resultMessage; // +0x20 (8B)
    NSString *_taskID; // +0x28 (8B)
    id _reader; // +0x30 (8B)
    DY778ListNativeRequest *_request; // +0x38 (8B)
    NSMutableArray *_folders; // +0x40 (8B)
    NSMutableSet *_seen; // +0x48 (8B)
    NSMutableSet *_cursors; // +0x50 (8B)
    NSMutableSet *_selectedIDs; // +0x58 (8B)
    NSDictionary *_checkpoint; // +0x60 (8B)
    UITableView *_table; // +0x68 (8B)
    UIActivityIndicatorView *_spinner; // +0x70 (8B)
    UILabel *_status; // +0x78 (8B)
    UILabel *_count; // +0x80 (8B)
    UIButton *_clearButton; // +0x88 (8B)
    UIButton *_taskButton; // +0x90 (8B)
    UIProgressView *_progress; // +0x98 (8B)
    NSTimer *_timer; // +0xa0 (8B)
    NSUInteger _generation; // +0xa8 (8B)
    NSUInteger _pages; // +0xb0 (8B)
    double _nextAt; // +0xb8 (8B)
    double _waitingAt; // +0xc0 (8B)
}
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *message;
@property (nonatomic, copy) NSString *resultMessage;
@property (nonatomic, copy) NSString *taskID;
@property (nonatomic, strong) id reader;
@property (nonatomic, strong) DY778ListNativeRequest *request;
@property (nonatomic, strong) NSMutableArray *folders;
@property (nonatomic, strong) NSMutableSet *seen;
@property (nonatomic, strong) NSMutableSet *cursors;
@property (nonatomic, strong) NSMutableSet *selectedIDs;
@property (nonatomic, strong) NSDictionary *checkpoint;
@property (nonatomic, strong) UITableView *table;
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@property (nonatomic, strong) UILabel *status;
@property (nonatomic, strong) UILabel *count;
@property (nonatomic, strong) UIButton *clearButton;
@property (nonatomic, strong) UIButton *taskButton;
@property (nonatomic, strong) UIProgressView *progress;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic) BOOL waiting;
@property (nonatomic) BOOL more;
@property (nonatomic) BOOL failed;
@property (nonatomic) BOOL first;
@property (nonatomic) BOOL allWorks;
@property (nonatomic) BOOL unclassified;
@property (nonatomic) BOOL allFolders;
@property (nonatomic) BOOL wasRunning;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger pages;
@property (nonatomic) double nextAt;
@property (nonatomic) double waitingAt;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x26d07c
- (void)dealloc; // IMP: 0x26e140
- (void)viewDidDisappear:(BOOL)arg1; // IMP: 0x26e1c0
- (void)reloadFolders; // IMP: 0x26e280
- (void)background; // IMP: 0x26e4dc
- (void)taskChanged; // IMP: 0x26e538
- (void)render; // IMP: 0x26e708
- (void)tick; // IMP: 0x26ef24
- (void)resume; // IMP: 0x26f0b4
- (void)loadPage; // IMP: 0x26f25c
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x26f4ec
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x26f4f0
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x26f524
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x26f554
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x26f584
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x26fc78
- (void)selectAll; // IMP: 0x26fe48
- (void)taskTapped; // IMP: 0x270090
- (void)clearTapped; // IMP: 0x270180
- (id)account; // IMP: 0x2704f4
- (void)setAccount:(id)arg1; // IMP: 0x270500
- (id)message; // IMP: 0x27050c
- (void)setMessage:(id)arg1; // IMP: 0x270518
- (id)resultMessage; // IMP: 0x270524
- (void)setResultMessage:(id)arg1; // IMP: 0x270530
- (id)taskID; // IMP: 0x27053c
- (void)setTaskID:(id)arg1; // IMP: 0x270548
- (id)reader; // IMP: 0x270554
- (void)setReader:(id)arg1; // IMP: 0x270560
- (id)request; // IMP: 0x27058c
- (void)setRequest:(id)arg1; // IMP: 0x270598
- (id)folders; // IMP: 0x2705c4
- (void)setFolders:(id)arg1; // IMP: 0x2705d0
- (id)seen; // IMP: 0x2705fc
- (void)setSeen:(id)arg1; // IMP: 0x270608
- (id)cursors; // IMP: 0x270634
- (void)setCursors:(id)arg1; // IMP: 0x270640
- (id)selectedIDs; // IMP: 0x27066c
- (void)setSelectedIDs:(id)arg1; // IMP: 0x270678
- (id)checkpoint; // IMP: 0x2706a4
- (void)setCheckpoint:(id)arg1; // IMP: 0x2706b0
- (id)table; // IMP: 0x2706dc
- (void)setTable:(id)arg1; // IMP: 0x2706e8
- (id)spinner; // IMP: 0x270714
- (void)setSpinner:(id)arg1; // IMP: 0x270720
- (id)status; // IMP: 0x27074c
- (void)setStatus:(id)arg1; // IMP: 0x270758
- (id)count; // IMP: 0x270784
- (void)setCount:(id)arg1; // IMP: 0x270790
- (id)clearButton; // IMP: 0x2707bc
- (void)setClearButton:(id)arg1; // IMP: 0x2707c8
- (id)taskButton; // IMP: 0x2707f4
- (void)setTaskButton:(id)arg1; // IMP: 0x270800
- (id)progress; // IMP: 0x27082c
- (void)setProgress:(id)arg1; // IMP: 0x270838
- (id)timer; // IMP: 0x270864
- (void)setTimer:(id)arg1; // IMP: 0x270870
- (BOOL)waiting; // IMP: 0x27089c
- (void)setWaiting:(BOOL)arg1; // IMP: 0x2708a8
- (BOOL)more; // IMP: 0x2708b4
- (void)setMore:(BOOL)arg1; // IMP: 0x2708c0
- (BOOL)failed; // IMP: 0x2708cc
- (void)setFailed:(BOOL)arg1; // IMP: 0x2708d8
- (BOOL)first; // IMP: 0x2708e4
- (void)setFirst:(BOOL)arg1; // IMP: 0x2708f0
- (BOOL)allWorks; // IMP: 0x2708fc
- (void)setAllWorks:(BOOL)arg1; // IMP: 0x270908
- (BOOL)unclassified; // IMP: 0x270914
- (void)setUnclassified:(BOOL)arg1; // IMP: 0x270920
- (BOOL)allFolders; // IMP: 0x27092c
- (void)setAllFolders:(BOOL)arg1; // IMP: 0x270938
- (BOOL)wasRunning; // IMP: 0x270944
- (void)setWasRunning:(BOOL)arg1; // IMP: 0x270950
- (NSUInteger)generation; // IMP: 0x27095c
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x270968
- (NSUInteger)pages; // IMP: 0x270974
- (void)setPages:(NSUInteger)arg1; // IMP: 0x270980
- (double)nextAt; // IMP: 0x27098c
- (void)setNextAt:(double)arg1; // IMP: 0x270998
- (double)waitingAt; // IMP: 0x2709a4
- (void)setWaitingAt:(double)arg1; // IMP: 0x2709b0
@end

// Binary Class Addr: 0x884918 | Module: DY778/ListClear | Size: 56 bytes
@interface DY778ListNativeRequest : NSObject {
@public
    BOOL _submitted; // +0x8 (1B)
    BOOL _captured; // +0x9 (1B)
    BOOL _finished; // +0xa (1B)
    BOOL _cancelled; // +0xb (1B)
    BOOL _received; // +0xc (1B)
    NSString *_account; // +0x10 (8B)
    NSString *_target; // +0x18 (8B)
    id /* block */ _completion; // +0x20 (8B)
    id _task; // +0x28 (8B)
    Class _responseClass; // +0x30 (8B)
}
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *target;
@property (nonatomic, copy) id /* block */ completion;
@property (nonatomic, strong) id task;
@property (nonatomic, strong) Class responseClass;
@property (nonatomic) BOOL submitted;
@property (nonatomic) BOOL captured;
@property (nonatomic) BOOL finished;
@property (nonatomic) BOOL cancelled;
@property (nonatomic) BOOL received;
+ (id)account:(id)arg1 target:(id)arg2 model:(Class)arg3 invoke:(id /* block */)arg4 completion:(id /* block */)arg5; // IMP: 0x271464
- (void)cancel; // IMP: 0x2717b4
- (BOOL)submitted; // IMP: 0x271848
- (void)setSubmitted:(BOOL)arg1; // IMP: 0x27184c
- (id)account; // IMP: 0x271850
- (void)setAccount:(id)arg1; // IMP: 0x271854
- (id)target; // IMP: 0x271858
- (void)setTarget:(id)arg1; // IMP: 0x27185c
- (id /* block */)completion; // IMP: 0x271860
- (void)setCompletion:(id /* block */)arg1; // IMP: 0x271864
- (id)task; // IMP: 0x271868
- (void)setTask:(id)arg1; // IMP: 0x27186c
- (Class)responseClass; // IMP: 0x271888
- (void)setResponseClass:(Class)arg1; // IMP: 0x27188c
- (BOOL)captured; // IMP: 0x2718a8
- (void)setCaptured:(BOOL)arg1; // IMP: 0x2718ac
- (BOOL)finished; // IMP: 0x2718b0
- (void)setFinished:(BOOL)arg1; // IMP: 0x2718b4
- (BOOL)cancelled; // IMP: 0x2718b8
- (void)setCancelled:(BOOL)arg1; // IMP: 0x2718bc
- (BOOL)received; // IMP: 0x2718c0
- (void)setReceived:(BOOL)arg1; // IMP: 0x2718c4
@end

// Binary Class Addr: 0x884940 | Module: DY778/LiveAssistant | Size: 80 bytes
@interface DY778LARoomTransfer : NSObject {
@public
    UIViewController *_source; // +0x8 (8B)
    UIWindow *_window; // +0x10 (8B)
    NSString *_room; // +0x18 (8B)
    NSString *_account; // +0x20 (8B)
    NSDictionary *_target; // +0x28 (8B)
    DY778LiveRoomRoute *_route; // +0x30 (8B)
    NSString *_toastToken; // +0x38 (8B)
    double _deadline; // +0x40 (8B)
    NSUInteger _revision; // +0x48 (8B)
}
@property (nonatomic, weak) UIViewController *source;
@property (nonatomic, weak) UIWindow *window;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSDictionary *target;
@property (nonatomic, strong) DY778LiveRoomRoute *route;
@property (nonatomic, copy) NSString *toastToken;
@property (nonatomic) double deadline;
@property (nonatomic) NSUInteger revision;
- (void)finishToast:(id)arg1 success:(BOOL)arg2; // IMP: 0x2726b8
- (void)cancel; // IMP: 0x27272c
- (void)dealloc; // IMP: 0x2727c4
- (void)check; // IMP: 0x272810
- (id)source; // IMP: 0x272a10
- (void)setSource:(id)arg1; // IMP: 0x272a24
- (id)window; // IMP: 0x272a28
- (void)setWindow:(id)arg1; // IMP: 0x272a3c
- (id)room; // IMP: 0x272a40
- (void)setRoom:(id)arg1; // IMP: 0x272a44
- (id)account; // IMP: 0x272a48
- (void)setAccount:(id)arg1; // IMP: 0x272a4c
- (id)target; // IMP: 0x272a50
- (void)setTarget:(id)arg1; // IMP: 0x272a54
- (id)route; // IMP: 0x272a58
- (void)setRoute:(id)arg1; // IMP: 0x272a5c
- (id)toastToken; // IMP: 0x272a78
- (void)setToastToken:(id)arg1; // IMP: 0x272a7c
- (double)deadline; // IMP: 0x272a80
- (void)setDeadline:(double)arg1; // IMP: 0x272a84
- (NSUInteger)revision; // IMP: 0x272a88
- (void)setRevision:(NSUInteger)arg1; // IMP: 0x272a8c
@end

// Binary Class Addr: 0x884990 | Module: DY778/LiveAssistant | Size: 136 bytes
@interface DY778LAPanel : DY778LAPage {
@public
    BOOL _started; // +0x8 (1B)
    BOOL _stopped; // +0x9 (1B)
    BOOL _interrupted; // +0xa (1B)
    BOOL _hasRankRows; // +0xb (1B)
    BOOL _renderQueued; // +0xc (1B)
    BOOL _renderReordered; // +0xd (1B)
    BOOL _displayDirty; // +0xe (1B)
    DY778LAEntry *_entry; // +0x10 (8B)
    DY778LAClient *_client; // +0x18 (8B)
    DY778LAClient *_hotClient; // +0x20 (8B)
    DY778LAClubSession *_clubSession; // +0x28 (8B)
    NSDictionary *_displaySnapshot; // +0x30 (8B)
    NSTimer *_hotTimer; // +0x38 (8B)
    double _nextHotRefresh; // +0x40 (8B)
    double _nextPKRoomRefresh; // +0x48 (8B)
    UIButton *_refresh; // +0x50 (8B)
    DY778LAJumpPrompt *_prompt; // +0x58 (8B)
    DY778LAClient *_jumpClient; // +0x60 (8B)
    DY778LAPKMonitor *_pkMonitor; // +0x68 (8B)
    NSString *_jumpToastToken; // +0x70 (8B)
    NSUInteger _jumpRevision; // +0x78 (8B)
    DY778LAPKPage *_pk; // +0x80 (8B)
}
@property (nonatomic, strong) DY778LAEntry *entry;
@property (nonatomic, strong) DY778LAClient *client;
@property (nonatomic, strong) DY778LAClient *hotClient;
@property (nonatomic, strong) DY778LAClubSession *clubSession;
@property (nonatomic, copy) NSDictionary *displaySnapshot;
@property (nonatomic, strong) NSTimer *hotTimer;
@property (nonatomic) double nextHotRefresh;
@property (nonatomic) double nextPKRoomRefresh;
@property (nonatomic, strong) UIButton *refresh;
@property (nonatomic, strong) DY778LAJumpPrompt *prompt;
@property (nonatomic, strong) DY778LAClient *jumpClient;
@property (nonatomic, strong) DY778LAPKMonitor *pkMonitor;
@property (nonatomic, copy) NSString *jumpToastToken;
@property (nonatomic) NSUInteger jumpRevision;
@property (nonatomic, weak) DY778LAPKPage *pk;
@property (nonatomic) BOOL started;
@property (nonatomic) BOOL stopped;
@property (nonatomic) BOOL interrupted;
@property (nonatomic) BOOL hasRankRows;
@property (nonatomic) BOOL renderQueued;
@property (nonatomic) BOOL renderReordered;
@property (nonatomic) BOOL displayDirty;
- (void)viewDidLoad; // IMP: 0x272ae4
- (void)displayPreferencesChanged:(id)arg1; // IMP: 0x272da8
- (id)displayRows; // IMP: 0x272e50
- (id)displayRow:(id)arg1; // IMP: 0x272ec0
- (void)scheduleRender:(BOOL)arg1; // IMP: 0x272edc
- (void)beginVisibleWork; // IMP: 0x272f54
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x273040
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x273074
- (void)dealloc; // IMP: 0x2730a4
- (void)background; // IMP: 0x273110
- (void)foreground; // IMP: 0x273230
- (void)stop; // IMP: 0x2732fc
- (void)lostContext; // IMP: 0x2733e0
- (void)refreshTapped; // IMP: 0x27346c
- (void)refreshAll; // IMP: 0x27352c
- (void)refreshClub:(BOOL)arg1; // IMP: 0x2736d8
- (void)scrollViewDidEndDragging:(id)arg1 willDecelerate:(BOOL)arg2; // IMP: 0x2738c8
- (void)scrollViewDidEndDecelerating:(id)arg1; // IMP: 0x2738d4
- (void)stopHotUpdates; // IMP: 0x2738d8
- (void)startHotUpdates:(BOOL)arg1; // IMP: 0x27398c
- (void)tickHot; // IMP: 0x273b30
- (void)updatePKRooms; // IMP: 0x273d34
- (void)cancelPrompt; // IMP: 0x274408
- (void)jumpFailed:(id)arg1 prompt:(id)arg2 retry:(BOOL)arg3; // IMP: 0x2744b8
- (id)rowForAnchor:(id)arg1; // IMP: 0x274520
- (void)jumpFrom:(id)arg1 anchor:(id)arg2; // IMP: 0x27460c
- (void)showRoom:(id)arg1 current:(BOOL)arg2; // IMP: 0x274a50
- (void)openPK:(id)arg1; // IMP: 0x274cec
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x275194
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x275198
- (id)tableView:(id)arg1 viewForHeaderInSection:(NSInteger)arg2; // IMP: 0x2751f8
- (double)tableView:(id)arg1 heightForHeaderInSection:(NSInteger)arg2; // IMP: 0x2752cc
- (double)tableView:(id)arg1 estimatedHeightForHeaderInSection:(NSInteger)arg2; // IMP: 0x2752f4
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x275320
- (double)tableView:(id)arg1 heightForFooterInSection:(NSInteger)arg2; // IMP: 0x27534c
- (void)bind:(id)arg1 path:(id)arg2; // IMP: 0x275384
- (void)bindEmpty:(id)arg1; // IMP: 0x275630
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x275720
- (void)render:(BOOL)arg1; // IMP: 0x2757c0
- (id)entry; // IMP: 0x275d74
- (void)setEntry:(id)arg1; // IMP: 0x275d80
- (id)client; // IMP: 0x275dac
- (void)setClient:(id)arg1; // IMP: 0x275db8
- (id)hotClient; // IMP: 0x275de4
- (void)setHotClient:(id)arg1; // IMP: 0x275df0
- (id)clubSession; // IMP: 0x275e1c
- (void)setClubSession:(id)arg1; // IMP: 0x275e28
- (id)displaySnapshot; // IMP: 0x275e54
- (void)setDisplaySnapshot:(id)arg1; // IMP: 0x275e60
- (id)hotTimer; // IMP: 0x275e6c
- (void)setHotTimer:(id)arg1; // IMP: 0x275e78
- (double)nextHotRefresh; // IMP: 0x275ea4
- (void)setNextHotRefresh:(double)arg1; // IMP: 0x275eb0
- (double)nextPKRoomRefresh; // IMP: 0x275ebc
- (void)setNextPKRoomRefresh:(double)arg1; // IMP: 0x275ec8
- (id)refresh; // IMP: 0x275ed4
- (void)setRefresh:(id)arg1; // IMP: 0x275ee0
- (id)prompt; // IMP: 0x275f0c
- (void)setPrompt:(id)arg1; // IMP: 0x275f18
- (id)jumpClient; // IMP: 0x275f44
- (void)setJumpClient:(id)arg1; // IMP: 0x275f50
- (id)pkMonitor; // IMP: 0x275f7c
- (void)setPkMonitor:(id)arg1; // IMP: 0x275f88
- (id)jumpToastToken; // IMP: 0x275fb4
- (void)setJumpToastToken:(id)arg1; // IMP: 0x275fc0
- (NSUInteger)jumpRevision; // IMP: 0x275fcc
- (void)setJumpRevision:(NSUInteger)arg1; // IMP: 0x275fd8
- (id)pk; // IMP: 0x275fe4
- (void)setPk:(id)arg1; // IMP: 0x276000
- (BOOL)started; // IMP: 0x276010
- (void)setStarted:(BOOL)arg1; // IMP: 0x27601c
- (BOOL)stopped; // IMP: 0x276028
- (void)setStopped:(BOOL)arg1; // IMP: 0x276034
- (BOOL)interrupted; // IMP: 0x276040
- (void)setInterrupted:(BOOL)arg1; // IMP: 0x27604c
- (BOOL)hasRankRows; // IMP: 0x276058
- (void)setHasRankRows:(BOOL)arg1; // IMP: 0x276064
- (BOOL)renderQueued; // IMP: 0x276070
- (void)setRenderQueued:(BOOL)arg1; // IMP: 0x27607c
- (BOOL)renderReordered; // IMP: 0x276088
- (void)setRenderReordered:(BOOL)arg1; // IMP: 0x276094
- (BOOL)displayDirty; // IMP: 0x2760a0
- (void)setDisplayDirty:(BOOL)arg1; // IMP: 0x2760ac
@end

// Binary Class Addr: 0x8849e0 | Module: DY778/LiveAssistant | Size: 128 bytes
@interface DY778LAEntry : NSObject {
@public
    BOOL _observingNative; // +0x8 (1B)
    UIViewController *_host; // +0x10 (8B)
    DY778LiveFloatingButton *_button; // +0x18 (8B)
    NSString *_owner; // +0x20 (8B)
    NSString *_room; // +0x28 (8B)
    NSString *_kind; // +0x30 (8B)
    NSString *_audienceUID; // +0x38 (8B)
    DY778LivePKBar *_pkBar; // +0x40 (8B)
    DY778LAGiftLedger *_roomGifts; // +0x48 (8B)
    NSMutableDictionary *_roomRankScores; // +0x50 (8B)
    NSUInteger _roomRankClock; // +0x58 (8B)
    NSUInteger _revision; // +0x60 (8B)
    DY778LABoard *_board; // +0x68 (8B)
    DY778LAOverlay *_overlay; // +0x70 (8B)
    DY778LAPanel *_panel; // +0x78 (8B)
}
@property (nonatomic, weak) UIViewController *host;
@property (nonatomic, strong) DY778LiveFloatingButton *button;
@property (nonatomic, copy) NSString *owner;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *kind;
@property (nonatomic, copy) NSString *audienceUID;
@property (nonatomic, strong) DY778LivePKBar *pkBar;
@property (nonatomic, strong) DY778LAGiftLedger *roomGifts;
@property (nonatomic, strong) NSMutableDictionary *roomRankScores;
@property (nonatomic) NSUInteger roomRankClock;
@property (nonatomic) BOOL observingNative;
@property (nonatomic) NSUInteger revision;
@property (nonatomic, strong) DY778LABoard *board;
@property (nonatomic, weak) DY778LAOverlay *overlay;
@property (nonatomic, weak) DY778LAPanel *panel;
- (id)init; // IMP: 0x277bd4
- (void)dealloc; // IMP: 0x277c3c
- (void)recordGifts:(BOOL)arg1; // IMP: 0x277c94
- (void)recordGiftMessage:(id)arg1; // IMP: 0x277d9c
- (BOOL)contextValid; // IMP: 0x2781e8
- (void)visibilityChanged:(id)arg1; // IMP: 0x2782bc
- (void)show; // IMP: 0x278350
- (id)host; // IMP: 0x2786b4
- (void)setHost:(id)arg1; // IMP: 0x2786c8
- (id)button; // IMP: 0x2786cc
- (void)setButton:(id)arg1; // IMP: 0x2786d0
- (id)owner; // IMP: 0x2786ec
- (void)setOwner:(id)arg1; // IMP: 0x2786f0
- (id)room; // IMP: 0x2786f4
- (void)setRoom:(id)arg1; // IMP: 0x2786f8
- (id)kind; // IMP: 0x2786fc
- (void)setKind:(id)arg1; // IMP: 0x278700
- (id)audienceUID; // IMP: 0x278704
- (void)setAudienceUID:(id)arg1; // IMP: 0x278708
- (id)pkBar; // IMP: 0x27870c
- (void)setPkBar:(id)arg1; // IMP: 0x278710
- (id)roomGifts; // IMP: 0x27872c
- (void)setRoomGifts:(id)arg1; // IMP: 0x278730
- (id)roomRankScores; // IMP: 0x27874c
- (void)setRoomRankScores:(id)arg1; // IMP: 0x278750
- (NSUInteger)roomRankClock; // IMP: 0x27876c
- (void)setRoomRankClock:(NSUInteger)arg1; // IMP: 0x278770
- (BOOL)observingNative; // IMP: 0x278774
- (void)setObservingNative:(BOOL)arg1; // IMP: 0x278778
- (NSUInteger)revision; // IMP: 0x27877c
- (void)setRevision:(NSUInteger)arg1; // IMP: 0x278780
- (id)board; // IMP: 0x278784
- (void)setBoard:(id)arg1; // IMP: 0x278788
- (id)overlay; // IMP: 0x2787a4
- (void)setOverlay:(id)arg1; // IMP: 0x2787b8
- (id)panel; // IMP: 0x2787bc
- (void)setPanel:(id)arg1; // IMP: 0x2787d0
@end

// Binary Class Addr: 0x884a58 | Module: DY778/LiveAssistant | Size: 8 bytes
@interface DY778LAAppearanceSample : DY778LAPage {
@public
}
- (void)viewDidLoad; // IMP: 0x27b054
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x27b11c
- (id)tableView:(id)arg1 viewForHeaderInSection:(NSInteger)arg2; // IMP: 0x27b120
- (double)tableView:(id)arg1 heightForHeaderInSection:(NSInteger)arg2; // IMP: 0x27b138
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x27b148
@end

// Binary Class Addr: 0x884aa8 | Module: DY778/LiveAssistant | Size: 120 bytes
@interface DY778LAAppearanceEditor : UITableViewController {
@public
    BOOL _saved; // +0x8 (1B)
    BOOL _resetPositions; // +0x9 (1B)
    DY778LAAppearanceSample *_sample; // +0x10 (8B)
    DY778LAPanelCanvas *_preview; // +0x18 (8B)
    UIView *_previewHost; // +0x20 (8B)
    UIView *_previewShade; // +0x28 (8B)
    NSArray *_sliders; // +0x30 (8B)
    NSArray *_labels; // +0x38 (8B)
    UISwitch *_dragSwitch; // +0x40 (8B)
    /* anonymous struct */ void *_draft; // +0x48 (48B)
}
@property (nonatomic, assign) /* anonymous struct */ void *draft;
@property (nonatomic, strong) DY778LAAppearanceSample *sample;
@property (nonatomic, strong) DY778LAPanelCanvas *preview;
@property (nonatomic, strong) UIView *previewHost;
@property (nonatomic, strong) UIView *previewShade;
@property (nonatomic, strong) NSArray *sliders;
@property (nonatomic, strong) NSArray *labels;
@property (nonatomic, strong) UISwitch *dragSwitch;
@property (nonatomic) BOOL saved;
@property (nonatomic) BOOL resetPositions;
- (id)init; // IMP: 0x27b2cc
- (void)viewDidLoad; // IMP: 0x27b378
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x27b874
- (void)viewDidLayoutSubviews; // IMP: 0x27b8ac
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x27ba7c
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x27ba80
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x27ba9c
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x27baac
- (double)tableView:(id)arg1 heightForRowAtIndexPath:(id)arg2; // IMP: 0x27bac8
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x27baf0
- (void)refreshPreview; // IMP: 0x27c038
- (void)change:(id)arg1; // IMP: 0x27c260
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x27c380
- (void)save; // IMP: 0x27c44c
- (/* anonymous struct */ void *)draft; // IMP: 0x27c6d8
- (void)setDraft:(/* anonymous struct */ void *)arg1; // IMP: 0x27c6f4
- (id)sample; // IMP: 0x27c710
- (void)setSample:(id)arg1; // IMP: 0x27c71c
- (id)preview; // IMP: 0x27c748
- (void)setPreview:(id)arg1; // IMP: 0x27c754
- (id)previewHost; // IMP: 0x27c780
- (void)setPreviewHost:(id)arg1; // IMP: 0x27c78c
- (id)previewShade; // IMP: 0x27c7b8
- (void)setPreviewShade:(id)arg1; // IMP: 0x27c7c4
- (id)sliders; // IMP: 0x27c7f0
- (void)setSliders:(id)arg1; // IMP: 0x27c7fc
- (id)labels; // IMP: 0x27c828
- (void)setLabels:(id)arg1; // IMP: 0x27c834
- (id)dragSwitch; // IMP: 0x27c860
- (void)setDragSwitch:(id)arg1; // IMP: 0x27c86c
- (BOOL)saved; // IMP: 0x27c898
- (void)setSaved:(BOOL)arg1; // IMP: 0x27c8a4
- (BOOL)resetPositions; // IMP: 0x27c8b0
- (void)setResetPositions:(BOOL)arg1; // IMP: 0x27c8bc
@end

// Binary Class Addr: 0x884af8 | Module: DY778/LiveAssistant | Size: 56 bytes
@interface DY778LAAudiencePill : UIView {
@public
    BOOL _waiting; // +0x8 (1B)
    UILabel *_label; // +0x10 (8B)
    UILabel *_sourceLabel; // +0x18 (8B)
    UIActivityIndicatorView *_spinner; // +0x20 (8B)
    NSString *_uid; // +0x28 (8B)
    NSString *_source; // +0x30 (8B)
}
@property (nonatomic, strong) UILabel *label;
@property (nonatomic, strong) UILabel *sourceLabel;
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@property (nonatomic, copy) NSString *uid;
@property (nonatomic, copy) NSString *source;
@property (nonatomic) BOOL waiting;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x27ca98
- (void)refreshColors; // IMP: 0x27cbd4
- (void)updateScore:(id)arg1 source:(id)arg2 waiting:(BOOL)arg3; // IMP: 0x27cd20
- (void)didMoveToWindow; // IMP: 0x27cfb8
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x27d038
- (void)layoutSubviews; // IMP: 0x27d068
- (id)label; // IMP: 0x27d170
- (void)setLabel:(id)arg1; // IMP: 0x27d17c
- (id)sourceLabel; // IMP: 0x27d1a8
- (void)setSourceLabel:(id)arg1; // IMP: 0x27d1b4
- (id)spinner; // IMP: 0x27d1e0
- (void)setSpinner:(id)arg1; // IMP: 0x27d1ec
- (id)uid; // IMP: 0x27d218
- (void)setUid:(id)arg1; // IMP: 0x27d224
- (id)source; // IMP: 0x27d230
- (void)setSource:(id)arg1; // IMP: 0x27d23c
- (BOOL)waiting; // IMP: 0x27d248
- (void)setWaiting:(BOOL)arg1; // IMP: 0x27d254
@end

// Binary Class Addr: 0x8856b0 | Module: DY778/LiveAssistant | Size: 96 bytes
@interface DY778LAContributorCell : UITableViewCell {
@public
    BOOL _pending; // +0x8 (1B)
    DY778LATag *_rank; // +0x10 (8B)
    UILabel *_score; // +0x18 (8B)
    UILabel *_sourceLabel; // +0x20 (8B)
    UILabel *_groupLabel; // +0x28 (8B)
    DY778LAGroupSurface *_card; // +0x30 (8B)
    UIActivityIndicatorView *_spinner; // +0x38 (8B)
    DY778LAValuePill *_scorePill; // +0x40 (8B)
    NSString *_boundUID; // +0x48 (8B)
    UIImageView *_avatar; // +0x50 (8B)
    UILabel *_name; // +0x58 (8B)
}
@property (nonatomic, strong) DY778LATag *rank;
@property (nonatomic, strong) UILabel *score;
@property (nonatomic, strong) UILabel *sourceLabel;
@property (nonatomic, strong) UILabel *groupLabel;
@property (nonatomic, strong) DY778LAGroupSurface *card;
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@property (nonatomic, strong) DY778LAValuePill *scorePill;
@property (nonatomic, copy) NSString *boundUID;
@property (nonatomic) BOOL pending;
@property (nonatomic, strong) UIImageView *avatar;
@property (nonatomic, strong) UILabel *name;
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x2c6bb8
- (void)setGrouped:(BOOL)arg1 last:(BOOL)arg2; // IMP: 0x2c703c
- (void)bind:(id)arg1 avatarURLs:(id)arg2 rank:(id)arg3 pk:(BOOL)arg4; // IMP: 0x2c7078
- (void)prepareForReuse; // IMP: 0x2c7890
- (void)didMoveToWindow; // IMP: 0x2c79a0
- (id)rank; // IMP: 0x2c7a44
- (void)setRank:(id)arg1; // IMP: 0x2c7a50
- (id)score; // IMP: 0x2c7a7c
- (void)setScore:(id)arg1; // IMP: 0x2c7a88
- (id)sourceLabel; // IMP: 0x2c7ab4
- (void)setSourceLabel:(id)arg1; // IMP: 0x2c7ac0
- (id)groupLabel; // IMP: 0x2c7aec
- (void)setGroupLabel:(id)arg1; // IMP: 0x2c7af8
- (id)card; // IMP: 0x2c7b24
- (void)setCard:(id)arg1; // IMP: 0x2c7b30
- (id)spinner; // IMP: 0x2c7b5c
- (void)setSpinner:(id)arg1; // IMP: 0x2c7b68
- (id)scorePill; // IMP: 0x2c7b94
- (void)setScorePill:(id)arg1; // IMP: 0x2c7ba0
- (id)boundUID; // IMP: 0x2c7bcc
- (void)setBoundUID:(id)arg1; // IMP: 0x2c7bd8
- (BOOL)pending; // IMP: 0x2c7be4
- (void)setPending:(BOOL)arg1; // IMP: 0x2c7bf0
- (id)avatar; // IMP: 0x2c7bfc
- (void)setAvatar:(id)arg1; // IMP: 0x2c7c08
- (id)name; // IMP: 0x2c7c34
- (void)setName:(id)arg1; // IMP: 0x2c7c40
@end

// Binary Class Addr: 0x884b48 | Module: DY778/LiveAssistant | Size: 16 bytes
@interface DY778LAAudienceCell : DY778LAContributorCell {
@public
    NSDictionary *_audienceRow; // +0x8 (8B)
}
@property (nonatomic, copy) NSDictionary *audienceRow;
- (void)prepareForReuse; // IMP: 0x27d2c0
- (id)audienceRow; // IMP: 0x27d2fc
- (void)setAudienceRow:(id)arg1; // IMP: 0x27d308
@end

// Binary Class Addr: 0x884b98 | Module: DY778/LiveAssistant | Size: 96 bytes
@interface DY778LARoomGiftList : UIView <UITableViewDelegate, UITableViewDataSource> {
@public
    BOOL _incomplete; // +0x8 (1B)
    UITableView *_table; // +0x10 (8B)
    UILabel *_info; // +0x18 (8B)
    UILabel *_empty; // +0x20 (8B)
    UIButton *_back; // +0x28 (8B)
    DY778LAGiftLedger *_ledger; // +0x30 (8B)
    NSArray *_rows; // +0x38 (8B)
    NSString *_senderKey; // +0x40 (8B)
    NSDate *_stamp; // +0x48 (8B)
    double _nextUpdate; // +0x50 (8B)
    double _savedOffset; // +0x58 (8B)
}
@property (nonatomic, strong) UITableView *table;
@property (nonatomic, strong) UILabel *info;
@property (nonatomic, strong) UILabel *empty;
@property (nonatomic, strong) UIButton *back;
@property (nonatomic, weak) DY778LAGiftLedger *ledger;
@property (nonatomic, copy) NSArray *rows;
@property (nonatomic, copy) NSString *senderKey;
@property (nonatomic, strong) NSDate *stamp;
@property (nonatomic) double nextUpdate;
@property (nonatomic) BOOL incomplete;
@property (nonatomic) double savedOffset;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x27d320
- (void)layoutSubviews; // IMP: 0x27d564
- (void)refreshNow; // IMP: 0x27d65c
- (void)returnToList; // IMP: 0x27d6c4
- (void)showLedger:(id)arg1; // IMP: 0x27d76c
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x27dc24
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x27dc50
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x27e244
- (id)table; // IMP: 0x27e32c
- (void)setTable:(id)arg1; // IMP: 0x27e338
- (id)info; // IMP: 0x27e364
- (void)setInfo:(id)arg1; // IMP: 0x27e370
- (id)empty; // IMP: 0x27e39c
- (void)setEmpty:(id)arg1; // IMP: 0x27e3a8
- (id)back; // IMP: 0x27e3d4
- (void)setBack:(id)arg1; // IMP: 0x27e3e0
- (id)ledger; // IMP: 0x27e40c
- (void)setLedger:(id)arg1; // IMP: 0x27e428
- (id)rows; // IMP: 0x27e438
- (void)setRows:(id)arg1; // IMP: 0x27e444
- (id)senderKey; // IMP: 0x27e450
- (void)setSenderKey:(id)arg1; // IMP: 0x27e45c
- (id)stamp; // IMP: 0x27e468
- (void)setStamp:(id)arg1; // IMP: 0x27e474
- (double)nextUpdate; // IMP: 0x27e4a0
- (void)setNextUpdate:(double)arg1; // IMP: 0x27e4ac
- (BOOL)incomplete; // IMP: 0x27e4b8
- (void)setIncomplete:(BOOL)arg1; // IMP: 0x27e4c4
- (double)savedOffset; // IMP: 0x27e4d0
- (void)setSavedOffset:(double)arg1; // IMP: 0x27e4dc
@end

// Binary Class Addr: 0x884be8 | Module: DY778/LiveAssistant | Size: 176 bytes
@interface DY778LAAudienceFallback : UIView <UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate> {
@public
    BOOL _displayOnlyUpdate; // +0x8 (1B)
    BOOL _localMode; // +0x9 (1B)
    BOOL _hasMore; // +0xa (1B)
    BOOL _loadingMore; // +0xb (1B)
    BOOL _originalMode; // +0xc (1B)
    UITableView *_table; // +0x10 (8B)
    UITapGestureRecognizer *_profileTap; // +0x18 (8B)
    DY778LAAudienceCell *_touchedCell; // +0x20 (8B)
    NSDictionary *_touchedRow; // +0x28 (8B)
    NSString *_profileMessage; // +0x30 (8B)
    double _profileMessageUntil; // +0x38 (8B)
    DY778LAStateView *_state; // +0x40 (8B)
    UILabel *_caption; // +0x48 (8B)
    NSDictionary *_displayPreferences; // +0x50 (8B)
    UIButton *_original; // +0x58 (8B)
    UIButton *_retry; // +0x60 (8B)
    UIButton *_alternate; // +0x68 (8B)
    DY778LARoomGiftList *_giftList; // +0x70 (8B)
    id /* block */ _switchRank; // +0x78 (8B)
    NSArray *_officialRows; // +0x80 (8B)
    NSArray *_rows; // +0x88 (8B)
    id /* block */ _refresh; // +0x90 (8B)
    id /* block */ _showOriginal; // +0x98 (8B)
    id /* block */ _loadMore; // +0xa0 (8B)
    id /* block */ _openProfile; // +0xa8 (8B)
}
@property (nonatomic, strong) UITableView *table;
@property (nonatomic, strong) UITapGestureRecognizer *profileTap;
@property (nonatomic, weak) DY778LAAudienceCell *touchedCell;
@property (nonatomic, copy) NSDictionary *touchedRow;
@property (nonatomic, copy) NSString *profileMessage;
@property (nonatomic) double profileMessageUntil;
@property (nonatomic, strong) DY778LAStateView *state;
@property (nonatomic, strong) UILabel *caption;
@property (nonatomic, copy) NSDictionary *displayPreferences;
@property (nonatomic) BOOL displayOnlyUpdate;
@property (nonatomic, strong) UIButton *original;
@property (nonatomic, strong) UIButton *retry;
@property (nonatomic, strong) UIButton *alternate;
@property (nonatomic, strong) DY778LARoomGiftList *giftList;
@property (nonatomic) BOOL localMode;
@property (nonatomic, copy) id /* block */ switchRank;
@property (nonatomic, copy) NSArray *officialRows;
@property (nonatomic, copy) NSArray *rows;
@property (nonatomic, copy) id /* block */ refresh;
@property (nonatomic, copy) id /* block */ showOriginal;
@property (nonatomic, copy) id /* block */ loadMore;
@property (nonatomic, copy) id /* block */ openProfile;
@property (nonatomic) BOOL hasMore;
@property (nonatomic) BOOL loadingMore;
@property (nonatomic) BOOL originalMode;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x27e55c
- (void)dealloc; // IMP: 0x27ea14
- (void)displayChanged:(id)arg1; // IMP: 0x27ea5c
- (void)showProfileMessage:(id)arg1; // IMP: 0x27eb30
- (void)installProfileTap; // IMP: 0x27eb94
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x27ec5c
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x27ee50
- (void)profileTapped:(id)arg1; // IMP: 0x27eeb4
- (void)adoptHostStyle:(id)arg1; // IMP: 0x27f1d8
- (void)updateRoomGifts:(id)arg1 room:(id)arg2; // IMP: 0x27f35c
- (void)switchPressed; // IMP: 0x27f428
- (void)setOriginalMode:(BOOL)arg1; // IMP: 0x27f474
- (BOOL)pointInside:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x27f760
- (void)layoutSubviews; // IMP: 0x27f824
- (void)originalPressed; // IMP: 0x27fa10
- (void)refreshPressed; // IMP: 0x27fa5c
- (void)scrollViewDidScroll:(id)arg1; // IMP: 0x27fad0
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x27fb88
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x27fbb4
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x27fd10
- (void)updateContextWaiting:(BOOL)arg1; // IMP: 0x27fe44
- (void)updateDisplayedRows:(id)arg1; // IMP: 0x27fef8
- (void)updateRows:(id)arg1 loading:(BOOL)arg2 failed:(BOOL)arg3 authMissing:(BOOL)arg4; // IMP: 0x280520
- (id)table; // IMP: 0x2807b8
- (void)setTable:(id)arg1; // IMP: 0x2807c4
- (id)profileTap; // IMP: 0x2807f0
- (void)setProfileTap:(id)arg1; // IMP: 0x2807fc
- (id)touchedCell; // IMP: 0x280828
- (void)setTouchedCell:(id)arg1; // IMP: 0x280844
- (id)touchedRow; // IMP: 0x280854
- (void)setTouchedRow:(id)arg1; // IMP: 0x280860
- (id)profileMessage; // IMP: 0x28086c
- (void)setProfileMessage:(id)arg1; // IMP: 0x280878
- (double)profileMessageUntil; // IMP: 0x280884
- (void)setProfileMessageUntil:(double)arg1; // IMP: 0x280890
- (id)state; // IMP: 0x28089c
- (void)setState:(id)arg1; // IMP: 0x2808a8
- (id)caption; // IMP: 0x2808d4
- (void)setCaption:(id)arg1; // IMP: 0x2808e0
- (id)displayPreferences; // IMP: 0x28090c
- (void)setDisplayPreferences:(id)arg1; // IMP: 0x280918
- (BOOL)displayOnlyUpdate; // IMP: 0x280924
- (void)setDisplayOnlyUpdate:(BOOL)arg1; // IMP: 0x280930
- (id)original; // IMP: 0x28093c
- (void)setOriginal:(id)arg1; // IMP: 0x280948
- (id)retry; // IMP: 0x280974
- (void)setRetry:(id)arg1; // IMP: 0x280980
- (id)alternate; // IMP: 0x2809ac
- (void)setAlternate:(id)arg1; // IMP: 0x2809b8
- (id)giftList; // IMP: 0x2809e4
- (void)setGiftList:(id)arg1; // IMP: 0x2809f0
- (BOOL)localMode; // IMP: 0x280a1c
- (void)setLocalMode:(BOOL)arg1; // IMP: 0x280a28
- (id /* block */)switchRank; // IMP: 0x280a34
- (void)setSwitchRank:(id /* block */)arg1; // IMP: 0x280a40
- (id)officialRows; // IMP: 0x280a4c
- (void)setOfficialRows:(id)arg1; // IMP: 0x280a58
- (id)rows; // IMP: 0x280a64
- (void)setRows:(id)arg1; // IMP: 0x280a70
- (id /* block */)refresh; // IMP: 0x280a7c
- (void)setRefresh:(id /* block */)arg1; // IMP: 0x280a88
- (id /* block */)showOriginal; // IMP: 0x280a94
- (void)setShowOriginal:(id /* block */)arg1; // IMP: 0x280aa0
- (id /* block */)loadMore; // IMP: 0x280aac
- (void)setLoadMore:(id /* block */)arg1; // IMP: 0x280ab8
- (id /* block */)openProfile; // IMP: 0x280ac4
- (void)setOpenProfile:(id /* block */)arg1; // IMP: 0x280ad0
- (BOOL)hasMore; // IMP: 0x280adc
- (void)setHasMore:(BOOL)arg1; // IMP: 0x280ae8
- (BOOL)loadingMore; // IMP: 0x280af4
- (void)setLoadingMore:(BOOL)arg1; // IMP: 0x280b00
- (BOOL)originalMode; // IMP: 0x280b0c
@end

// Binary Class Addr: 0x884c38 | Module: DY778/LiveAssistant | Size: 272 bytes
@interface DY778LAAudienceSheet : NSObject {
@public
    BOOL _hasMore; // +0x8 (1B)
    BOOL _loadingMore; // +0x9 (1B)
    BOOL _inFlight; // +0xa (1B)
    BOOL _slotInteraction; // +0xb (1B)
    BOOL _slotAccessibility; // +0xc (1B)
    BOOL _prefersOriginal; // +0xd (1B)
    BOOL _prefersLocal; // +0xe (1B)
    BOOL _openingProfile; // +0xf (1B)
    BOOL _opened; // +0x10 (1B)
    BOOL _requested; // +0x11 (1B)
    BOOL _loading; // +0x12 (1B)
    BOOL _authMissing; // +0x13 (1B)
    BOOL _readFailed; // +0x14 (1B)
    BOOL _stopped; // +0x15 (1B)
    BOOL _contextMissing; // +0x16 (1B)
    BOOL _ticking; // +0x17 (1B)
    UIView *_sheet; // +0x18 (8B)
    UIView *_page; // +0x20 (8B)
    id _container; // +0x28 (8B)
    id _fragment; // +0x30 (8B)
    NSString *_room; // +0x38 (8B)
    NSString *_owner; // +0x40 (8B)
    NSString *_anchor; // +0x48 (8B)
    NSString *_anchorSec; // +0x50 (8B)
    NSString *_pushAnchor; // +0x58 (8B)
    NSUInteger _revision; // +0x60 (8B)
    NSUInteger _ticket; // +0x68 (8B)
    NSHashTable *_decorated; // +0x70 (8B)
    NSTimer *_timer; // +0x78 (8B)
    DY778LAClient *_client; // +0x80 (8B)
    DY778LAPush *_push; // +0x88 (8B)
    NSDictionary *_scores; // +0x90 (8B)
    NSArray *_snapshot; // +0x98 (8B)
    NSArray *_pendingRows; // +0xa0 (8B)
    NSUInteger _nextOffset; // +0xa8 (8B)
    NSUInteger _pageOffset; // +0xb0 (8B)
    NSUInteger _refreshTarget; // +0xb8 (8B)
    NSUInteger _pageFailures; // +0xc0 (8B)
    double _retryAt; // +0xc8 (8B)
    double _requestDeadline; // +0xd0 (8B)
    DY778LAAudienceFallback *_fallback; // +0xd8 (8B)
    UIView *_fallbackSlot; // +0xe0 (8B)
    double _created; // +0xe8 (8B)
    double _lastVisible; // +0xf0 (8B)
    double _lastRequest; // +0xf8 (8B)
    double _loadingDeadline; // +0x100 (8B)
    double _contextDeadline; // +0x108 (8B)
}
@property (nonatomic, weak) UIView *sheet;
@property (nonatomic, weak) UIView *page;
@property (nonatomic, weak) id container;
@property (nonatomic, weak) id fragment;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *owner;
@property (nonatomic, copy) NSString *anchor;
@property (nonatomic, copy) NSString *anchorSec;
@property (nonatomic, copy) NSString *pushAnchor;
@property (nonatomic) NSUInteger revision;
@property (nonatomic) NSUInteger ticket;
@property (nonatomic, strong) NSHashTable *decorated;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, strong) DY778LAClient *client;
@property (nonatomic, strong) DY778LAPush *push;
@property (nonatomic, copy) NSDictionary *scores;
@property (nonatomic, copy) NSArray *snapshot;
@property (nonatomic, copy) NSArray *pendingRows;
@property (nonatomic) NSUInteger nextOffset;
@property (nonatomic) NSUInteger pageOffset;
@property (nonatomic) NSUInteger refreshTarget;
@property (nonatomic) NSUInteger pageFailures;
@property (nonatomic) BOOL hasMore;
@property (nonatomic) BOOL loadingMore;
@property (nonatomic) BOOL inFlight;
@property (nonatomic) double retryAt;
@property (nonatomic) double requestDeadline;
@property (nonatomic, strong) DY778LAAudienceFallback *fallback;
@property (nonatomic, weak) UIView *fallbackSlot;
@property (nonatomic) BOOL slotInteraction;
@property (nonatomic) BOOL slotAccessibility;
@property (nonatomic) BOOL prefersOriginal;
@property (nonatomic) BOOL prefersLocal;
@property (nonatomic) BOOL openingProfile;
@property (nonatomic) BOOL opened;
@property (nonatomic) BOOL requested;
@property (nonatomic) BOOL loading;
@property (nonatomic) BOOL authMissing;
@property (nonatomic) BOOL readFailed;
@property (nonatomic) BOOL stopped;
@property (nonatomic) BOOL contextMissing;
@property (nonatomic) BOOL ticking;
@property (nonatomic) double created;
@property (nonatomic) double lastVisible;
@property (nonatomic) double lastRequest;
@property (nonatomic) double loadingDeadline;
@property (nonatomic) double contextDeadline;
- (void)clearRows; // IMP: 0x280c00
- (void)leaveTab; // IMP: 0x280ca4
- (void)stop; // IMP: 0x280db0
- (void)dealloc; // IMP: 0x280dfc
- (void)start; // IMP: 0x280ecc
- (void)connectPush; // IMP: 0x2810d8
- (void)loadScores:(id)arg1; // IMP: 0x2812c4
- (void)requestAudiencePage; // IMP: 0x28138c
- (void)audiencePageFailed:(id)arg1; // IMP: 0x281600
- (void)loadMoreScores; // IMP: 0x28174c
- (BOOL)waitingForScore; // IMP: 0x281838
- (id)mergedPushedScores; // IMP: 0x2818e4
- (void)bindRow:(id)arg1 component:(id)arg2 seen:(id)arg3; // IMP: 0x281f40
- (void)removeFallback; // IMP: 0x282d38
- (void)refreshScores; // IMP: 0x282ddc
- (void)openProfileRow:(id)arg1 from:(id)arg2; // IMP: 0x282f98
- (void)showFallbackIn:(id)arg1 page:(id)arg2; // IMP: 0x283624
- (void)tick; // IMP: 0x283e90
- (void)updateVisiblePage; // IMP: 0x283f08
- (id)sheet; // IMP: 0x284e58
- (void)setSheet:(id)arg1; // IMP: 0x284e6c
- (id)page; // IMP: 0x284e70
- (void)setPage:(id)arg1; // IMP: 0x284e84
- (id)container; // IMP: 0x284e88
- (void)setContainer:(id)arg1; // IMP: 0x284e9c
- (id)fragment; // IMP: 0x284ea0
- (void)setFragment:(id)arg1; // IMP: 0x284eb4
- (id)room; // IMP: 0x284eb8
- (void)setRoom:(id)arg1; // IMP: 0x284ebc
- (id)owner; // IMP: 0x284ec0
- (void)setOwner:(id)arg1; // IMP: 0x284ec4
- (id)anchor; // IMP: 0x284ec8
- (void)setAnchor:(id)arg1; // IMP: 0x284ecc
- (id)anchorSec; // IMP: 0x284ed0
- (void)setAnchorSec:(id)arg1; // IMP: 0x284ed4
- (id)pushAnchor; // IMP: 0x284ed8
- (void)setPushAnchor:(id)arg1; // IMP: 0x284edc
- (NSUInteger)revision; // IMP: 0x284ee0
- (void)setRevision:(NSUInteger)arg1; // IMP: 0x284ee4
- (NSUInteger)ticket; // IMP: 0x284ee8
- (void)setTicket:(NSUInteger)arg1; // IMP: 0x284eec
- (id)decorated; // IMP: 0x284ef0
- (void)setDecorated:(id)arg1; // IMP: 0x284ef4
- (id)timer; // IMP: 0x284f10
- (void)setTimer:(id)arg1; // IMP: 0x284f14
- (id)client; // IMP: 0x284f30
- (void)setClient:(id)arg1; // IMP: 0x284f34
- (id)push; // IMP: 0x284f50
- (void)setPush:(id)arg1; // IMP: 0x284f54
- (id)scores; // IMP: 0x284f70
- (void)setScores:(id)arg1; // IMP: 0x284f74
- (id)snapshot; // IMP: 0x284f78
- (void)setSnapshot:(id)arg1; // IMP: 0x284f7c
- (id)pendingRows; // IMP: 0x284f80
- (void)setPendingRows:(id)arg1; // IMP: 0x284f84
- (NSUInteger)nextOffset; // IMP: 0x284f88
- (void)setNextOffset:(NSUInteger)arg1; // IMP: 0x284f8c
- (NSUInteger)pageOffset; // IMP: 0x284f90
- (void)setPageOffset:(NSUInteger)arg1; // IMP: 0x284f94
- (NSUInteger)refreshTarget; // IMP: 0x284f98
- (void)setRefreshTarget:(NSUInteger)arg1; // IMP: 0x284f9c
- (NSUInteger)pageFailures; // IMP: 0x284fa4
- (void)setPageFailures:(NSUInteger)arg1; // IMP: 0x284fa8
- (BOOL)hasMore; // IMP: 0x284fac
- (void)setHasMore:(BOOL)arg1; // IMP: 0x284fb0
- (BOOL)loadingMore; // IMP: 0x284fb4
- (void)setLoadingMore:(BOOL)arg1; // IMP: 0x284fb8
- (BOOL)inFlight; // IMP: 0x284fbc
- (void)setInFlight:(BOOL)arg1; // IMP: 0x284fc0
- (double)retryAt; // IMP: 0x284fc4
- (void)setRetryAt:(double)arg1; // IMP: 0x284fcc
- (double)requestDeadline; // IMP: 0x284fd4
- (void)setRequestDeadline:(double)arg1; // IMP: 0x284fd8
- (id)fallback; // IMP: 0x284fdc
- (void)setFallback:(id)arg1; // IMP: 0x284fe0
- (id)fallbackSlot; // IMP: 0x284ffc
- (void)setFallbackSlot:(id)arg1; // IMP: 0x285010
- (BOOL)slotInteraction; // IMP: 0x285014
- (void)setSlotInteraction:(BOOL)arg1; // IMP: 0x285018
- (BOOL)slotAccessibility; // IMP: 0x28501c
- (void)setSlotAccessibility:(BOOL)arg1; // IMP: 0x285020
- (BOOL)prefersOriginal; // IMP: 0x285024
- (void)setPrefersOriginal:(BOOL)arg1; // IMP: 0x285028
- (BOOL)prefersLocal; // IMP: 0x28502c
- (void)setPrefersLocal:(BOOL)arg1; // IMP: 0x285030
- (BOOL)openingProfile; // IMP: 0x285034
- (void)setOpeningProfile:(BOOL)arg1; // IMP: 0x285038
- (BOOL)opened; // IMP: 0x28503c
- (void)setOpened:(BOOL)arg1; // IMP: 0x285040
- (BOOL)requested; // IMP: 0x285044
- (void)setRequested:(BOOL)arg1; // IMP: 0x285048
- (BOOL)loading; // IMP: 0x28504c
- (void)setLoading:(BOOL)arg1; // IMP: 0x285050
- (BOOL)authMissing; // IMP: 0x285054
- (void)setAuthMissing:(BOOL)arg1; // IMP: 0x285058
- (BOOL)readFailed; // IMP: 0x28505c
- (void)setReadFailed:(BOOL)arg1; // IMP: 0x285060
- (BOOL)stopped; // IMP: 0x285064
- (void)setStopped:(BOOL)arg1; // IMP: 0x285068
- (BOOL)contextMissing; // IMP: 0x28506c
- (void)setContextMissing:(BOOL)arg1; // IMP: 0x285070
- (BOOL)ticking; // IMP: 0x285074
- (void)setTicking:(BOOL)arg1; // IMP: 0x285078
- (double)created; // IMP: 0x28507c
- (void)setCreated:(double)arg1; // IMP: 0x285080
- (double)lastVisible; // IMP: 0x285084
- (void)setLastVisible:(double)arg1; // IMP: 0x285088
- (double)lastRequest; // IMP: 0x28508c
- (void)setLastRequest:(double)arg1; // IMP: 0x285090
- (double)loadingDeadline; // IMP: 0x285094
- (void)setLoadingDeadline:(double)arg1; // IMP: 0x285098
- (double)contextDeadline; // IMP: 0x28509c
- (void)setContextDeadline:(double)arg1; // IMP: 0x2850a4
@end

// Binary Class Addr: 0x884cb0 | Module: DY778/LiveAssistant | Size: 176 bytes
@interface DY778LABoard : NSObject {
@public
    BOOL _busy; // +0x8 (1B)
    BOOL _rankLoading; // +0x9 (1B)
    BOOL _awaitingIdentity; // +0xa (1B)
    BOOL _hotAccepted; // +0xb (1B)
    BOOL _hotPending; // +0xc (1B)
    NSString *_room; // +0x10 (8B)
    NSString *_status; // +0x18 (8B)
    NSString *_loadingSec; // +0x20 (8B)
    NSDictionary *_current; // +0x28 (8B)
    NSDate *_rankTime; // +0x30 (8B)
    id /* block */ _changed; // +0x38 (8B)
    NSString *_rankError; // +0x40 (8B)
    NSUInteger _hotTimestamp; // +0x48 (8B)
    NSUInteger _displayHour; // +0x50 (8B)
    NSUInteger _refreshHour; // +0x58 (8B)
    NSMutableArray *_rankRows; // +0x60 (8B)
    id /* block */ _reader; // +0x68 (8B)
    NSArray *_queue; // +0x70 (8B)
    NSString *_joinedSec; // +0x78 (8B)
    id /* block */ _joinedReply; // +0x80 (8B)
    NSUInteger _generation; // +0x88 (8B)
    NSUInteger _hotGeneration; // +0x90 (8B)
    NSUInteger _index; // +0x98 (8B)
    NSUInteger _failures; // +0xa0 (8B)
    NSUInteger _streak; // +0xa8 (8B)
}
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *status;
@property (nonatomic, copy) NSString *loadingSec;
@property (nonatomic, copy) NSString *rankError;
@property (nonatomic) BOOL busy;
@property (nonatomic) BOOL rankLoading;
@property (nonatomic) BOOL awaitingIdentity;
@property (nonatomic) BOOL hotAccepted;
@property (nonatomic) BOOL hotPending;
@property (nonatomic) NSUInteger hotTimestamp;
@property (nonatomic) NSUInteger displayHour;
@property (nonatomic) NSUInteger refreshHour;
@property (nonatomic, copy) NSDictionary *current;
@property (nonatomic, strong) NSMutableArray *rankRows;
@property (nonatomic, strong) NSDate *rankTime;
@property (nonatomic, copy) id /* block */ reader;
@property (nonatomic, copy) NSArray *queue;
@property (nonatomic, copy) NSString *joinedSec;
@property (nonatomic, copy) id /* block */ joinedReply;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger hotGeneration;
@property (nonatomic) NSUInteger index;
@property (nonatomic) NSUInteger failures;
@property (nonatomic) NSUInteger streak;
@property (nonatomic, readonly) BOOL hotLoading;
@property (nonatomic, assign, readonly) NSArray *rows;
@property (nonatomic, copy) id /* block */ changed;
- (id)initWithRoom:(id)arg1 seed:(id)arg2; // IMP: 0x29292c
- (id)rows; // IMP: 0x292a0c
- (BOOL)hotLoading; // IMP: 0x292a10
- (void)publish:(BOOL)arg1; // IMP: 0x292a14
- (void)updateSeed:(id)arg1; // IMP: 0x292a6c
- (void)applyPK:(id)arg1 room:(id)arg2; // IMP: 0x292c1c
- (void)applyClub:(id)arg1; // IMP: 0x292d58
- (void)finish:(id)arg1; // IMP: 0x292f18
- (void)completeJoin:(id)arg1; // IMP: 0x292fc8
- (BOOL)joinRoom:(id)arg1 reply:(id /* block */)arg2; // IMP: 0x293018
- (void)cancel; // IMP: 0x293198
- (void)cancelHot; // IMP: 0x2931e4
- (BOOL)accept:(NSUInteger)arg1; // IMP: 0x29322c
- (void)applyRoom:(id)arg1 error:(id)arg2 sec:(id)arg3; // IMP: 0x293258
- (BOOL)applyRanks:(id)arg1; // IMP: 0x29346c
- (void)expireHour; // IMP: 0x293da4
- (BOOL)applyHot:(id)arg1; // IMP: 0x293f00
- (BOOL)applyRanksPreservingHot:(id)arg1; // IMP: 0x2946d4
- (void)finishHot:(NSUInteger)arg1 message:(id)arg2; // IMP: 0x294a38
- (void)refreshHot:(id /* block */)arg1; // IMP: 0x294a94
- (void)refresh:(id /* block */)arg1; // IMP: 0x294b98
- (void)loadFallback:(NSUInteger)arg1; // IMP: 0x294cbc
- (void)loadRank:(NSUInteger)arg1 skip:(id)arg2; // IMP: 0x294e98
- (void)loadRooms:(NSUInteger)arg1 skip:(id)arg2; // IMP: 0x295054
- (void)next:(NSUInteger)arg1; // IMP: 0x29516c
- (id)rowForSec:(id)arg1; // IMP: 0x295510
- (id)room; // IMP: 0x2955e0
- (void)setRoom:(id)arg1; // IMP: 0x2955e4
- (id)status; // IMP: 0x2955e8
- (void)setStatus:(id)arg1; // IMP: 0x2955ec
- (id)loadingSec; // IMP: 0x2955f0
- (void)setLoadingSec:(id)arg1; // IMP: 0x2955f4
- (BOOL)busy; // IMP: 0x2955f8
- (void)setBusy:(BOOL)arg1; // IMP: 0x2955fc
- (BOOL)rankLoading; // IMP: 0x295600
- (void)setRankLoading:(BOOL)arg1; // IMP: 0x295604
- (BOOL)awaitingIdentity; // IMP: 0x295608
- (void)setAwaitingIdentity:(BOOL)arg1; // IMP: 0x29560c
- (id)current; // IMP: 0x295610
- (void)setCurrent:(id)arg1; // IMP: 0x295614
- (id)rankTime; // IMP: 0x295618
- (void)setRankTime:(id)arg1; // IMP: 0x29561c
- (id /* block */)changed; // IMP: 0x295638
- (void)setChanged:(id /* block */)arg1; // IMP: 0x29563c
- (id)rankError; // IMP: 0x295640
- (void)setRankError:(id)arg1; // IMP: 0x295644
- (BOOL)hotAccepted; // IMP: 0x295648
- (void)setHotAccepted:(BOOL)arg1; // IMP: 0x29564c
- (BOOL)hotPending; // IMP: 0x295650
- (void)setHotPending:(BOOL)arg1; // IMP: 0x295654
- (NSUInteger)hotTimestamp; // IMP: 0x295658
- (void)setHotTimestamp:(NSUInteger)arg1; // IMP: 0x29565c
- (NSUInteger)displayHour; // IMP: 0x295660
- (void)setDisplayHour:(NSUInteger)arg1; // IMP: 0x295664
- (NSUInteger)refreshHour; // IMP: 0x295668
- (void)setRefreshHour:(NSUInteger)arg1; // IMP: 0x29566c
- (id)rankRows; // IMP: 0x295670
- (void)setRankRows:(id)arg1; // IMP: 0x295674
- (id /* block */)reader; // IMP: 0x295690
- (void)setReader:(id /* block */)arg1; // IMP: 0x295694
- (id)queue; // IMP: 0x295698
- (void)setQueue:(id)arg1; // IMP: 0x29569c
- (id)joinedSec; // IMP: 0x2956a0
- (void)setJoinedSec:(id)arg1; // IMP: 0x2956a4
- (id /* block */)joinedReply; // IMP: 0x2956a8
- (void)setJoinedReply:(id /* block */)arg1; // IMP: 0x2956ac
- (NSUInteger)generation; // IMP: 0x2956b0
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x2956b4
- (NSUInteger)hotGeneration; // IMP: 0x2956b8
- (void)setHotGeneration:(NSUInteger)arg1; // IMP: 0x2956bc
- (NSUInteger)index; // IMP: 0x2956c0
- (void)setIndex:(NSUInteger)arg1; // IMP: 0x2956c4
- (NSUInteger)failures; // IMP: 0x2956c8
- (void)setFailures:(NSUInteger)arg1; // IMP: 0x2956cc
- (NSUInteger)streak; // IMP: 0x2956d0
- (void)setStreak:(NSUInteger)arg1; // IMP: 0x2956d4
@end

// Binary Class Addr: 0x884d00 | Module: DY778/LiveAssistant | Size: 104 bytes
@interface DY778LAClubSession : NSObject {
@public
    BOOL _stopped; // +0x8 (1B)
    BOOL _pumping; // +0x9 (1B)
    BOOL _guest; // +0xa (1B)
    id /* block */ _changed; // +0x10 (8B)
    NSString *_room; // +0x18 (8B)
    NSString *_account; // +0x20 (8B)
    NSMutableDictionary *_targets; // +0x28 (8B)
    NSMutableDictionary *_cache; // +0x30 (8B)
    NSMutableDictionary *_active; // +0x38 (8B)
    NSMutableArray *_queue; // +0x40 (8B)
    NSUInteger _revision; // +0x48 (8B)
    NSUInteger _generation; // +0x50 (8B)
    NSUInteger _failures; // +0x58 (8B)
    double _retryAfter; // +0x60 (8B)
}
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, strong) NSMutableDictionary *targets;
@property (nonatomic, strong) NSMutableDictionary *cache;
@property (nonatomic, strong) NSMutableDictionary *active;
@property (nonatomic, strong) NSMutableArray *queue;
@property (nonatomic) NSUInteger revision;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger failures;
@property (nonatomic) BOOL stopped;
@property (nonatomic) BOOL pumping;
@property (nonatomic) BOOL guest;
@property (nonatomic) double retryAfter;
@property (nonatomic, copy) id /* block */ changed;
- (id)initWithRoom:(id)arg1; // IMP: 0x296c14
- (BOOL)current; // IMP: 0x296ccc
- (id)scope:(id)arg1; // IMP: 0x296d84
- (BOOL)fresh:(id)arg1 key:(id)arg2; // IMP: 0x296e0c
- (id)state:(id)arg1 loading:(BOOL)arg2 error:(id)arg3; // IMP: 0x296f48
- (void)publish:(id)arg1 key:(id)arg2; // IMP: 0x2970f8
- (void)cancelRequests; // IMP: 0x297248
- (void)pauseRequests; // IMP: 0x297310
- (void)pump; // IMP: 0x297454
- (void)updateAnchors:(id)arg1 force:(BOOL)arg2; // IMP: 0x2977f4
- (void)stop; // IMP: 0x297ec0
- (void)dealloc; // IMP: 0x297f1c
- (id /* block */)changed; // IMP: 0x297fb4
- (void)setChanged:(id /* block */)arg1; // IMP: 0x297fb8
- (id)room; // IMP: 0x297fbc
- (void)setRoom:(id)arg1; // IMP: 0x297fc0
- (id)account; // IMP: 0x297fc4
- (void)setAccount:(id)arg1; // IMP: 0x297fc8
- (id)targets; // IMP: 0x297fcc
- (void)setTargets:(id)arg1; // IMP: 0x297fd0
- (id)cache; // IMP: 0x297fec
- (void)setCache:(id)arg1; // IMP: 0x297ff0
- (id)active; // IMP: 0x29800c
- (void)setActive:(id)arg1; // IMP: 0x298010
- (id)queue; // IMP: 0x29802c
- (void)setQueue:(id)arg1; // IMP: 0x298030
- (NSUInteger)revision; // IMP: 0x29804c
- (void)setRevision:(NSUInteger)arg1; // IMP: 0x298050
- (NSUInteger)generation; // IMP: 0x298054
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x298058
- (NSUInteger)failures; // IMP: 0x29805c
- (void)setFailures:(NSUInteger)arg1; // IMP: 0x298060
- (BOOL)stopped; // IMP: 0x298064
- (void)setStopped:(BOOL)arg1; // IMP: 0x298068
- (BOOL)pumping; // IMP: 0x29806c
- (void)setPumping:(BOOL)arg1; // IMP: 0x298070
- (BOOL)guest; // IMP: 0x298074
- (void)setGuest:(BOOL)arg1; // IMP: 0x298078
- (double)retryAfter; // IMP: 0x29807c
- (void)setRetryAfter:(double)arg1; // IMP: 0x298080
@end

// Binary Class Addr: 0x884dc8 | Module: DY778/LiveAssistant | Size: 8 bytes
@interface DY778LADisplayCatalogStorage : NSObject {
@public
}
@end

// Binary Class Addr: 0x884df0 | Module: DY778/LiveAssistant | Size: 16 bytes
@interface DY778LAGiftPill : UIView {
@public
    UILabel *_label; // +0x8 (8B)
}
@property (nonatomic, strong) UILabel *label;
- (id)initWithColor:(id)arg1; // IMP: 0x29c330
- (void)layoutSubviews; // IMP: 0x29c3fc
- (id)label; // IMP: 0x29c45c
- (void)setLabel:(id)arg1; // IMP: 0x29c468
@end

// Binary Class Addr: 0x884e40 | Module: DY778/LiveAssistant | Size: 72 bytes
@interface DY778LAGiftCell : UITableViewCell {
@public
    UILabel *_nameLabel; // +0x8 (8B)
    UILabel *_unitLabel; // +0x10 (8B)
    UILabel *_totalLabel; // +0x18 (8B)
    UIImageView *_giftImage; // +0x20 (8B)
    DY778LAGiftPill *_ordinal; // +0x28 (8B)
    DY778LAGiftPill *_quantity; // +0x30 (8B)
    UIStackView *_values; // +0x38 (8B)
    NSString *_imageBinding; // +0x40 (8B)
}
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UILabel *unitLabel;
@property (nonatomic, strong) UILabel *totalLabel;
@property (nonatomic, strong) UIImageView *giftImage;
@property (nonatomic, strong) DY778LAGiftPill *ordinal;
@property (nonatomic, strong) DY778LAGiftPill *quantity;
@property (nonatomic, strong) UIStackView *values;
@property (nonatomic, copy) NSString *imageBinding;
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x29c724
- (void)layoutSubviews; // IMP: 0x29cc9c
- (void)bind:(id)arg1 rank:(NSUInteger)arg2; // IMP: 0x29cd64
- (void)prepareForReuse; // IMP: 0x29d5f4
- (id)nameLabel; // IMP: 0x29d688
- (void)setNameLabel:(id)arg1; // IMP: 0x29d694
- (id)unitLabel; // IMP: 0x29d6c0
- (void)setUnitLabel:(id)arg1; // IMP: 0x29d6cc
- (id)totalLabel; // IMP: 0x29d6f8
- (void)setTotalLabel:(id)arg1; // IMP: 0x29d704
- (id)giftImage; // IMP: 0x29d730
- (void)setGiftImage:(id)arg1; // IMP: 0x29d73c
- (id)ordinal; // IMP: 0x29d768
- (void)setOrdinal:(id)arg1; // IMP: 0x29d774
- (id)quantity; // IMP: 0x29d7a0
- (void)setQuantity:(id)arg1; // IMP: 0x29d7ac
- (id)values; // IMP: 0x29d7d8
- (void)setValues:(id)arg1; // IMP: 0x29d7e4
- (id)imageBinding; // IMP: 0x29d810
- (void)setImageBinding:(id)arg1; // IMP: 0x29d81c
@end

// Binary Class Addr: 0x884fd0 | Module: DY778/LiveAssistant | Size: 304 bytes
@interface DY778LAPKPage : DY778LAPage {
@public
    BOOL _renderQueued; // +0x8 (1B)
    BOOL _showAudience; // +0x9 (1B)
    BOOL _showingRows; // +0xa (1B)
    BOOL _displayFinished; // +0xb (1B)
    BOOL _active; // +0xc (1B)
    BOOL _resolving; // +0xd (1B)
    BOOL _resolved; // +0xe (1B)
    BOOL _audienceRequested; // +0xf (1B)
    BOOL _audienceLoading; // +0x10 (1B)
    NSDictionary *_anchor; // +0x18 (8B)
    id /* block */ _contextValid; // +0x20 (8B)
    NSDictionary *_knownProfiles; // +0x28 (8B)
    id /* block */ _joinRoom; // +0x30 (8B)
    DY778LAPush *_push; // +0x38 (8B)
    DY778LAPKDisclosure *_disclosure; // +0x40 (8B)
    NSDictionary *_displayPreferences; // +0x48 (8B)
    DY778LAPKContributions *_contributions; // +0x50 (8B)
    DY778LAGiftDetailView *_giftDetail; // +0x58 (8B)
    NSDictionary *_giftUser; // +0x60 (8B)
    NSString *_giftAnchor; // +0x68 (8B)
    NSTimer *_contributionTimer; // +0x70 (8B)
    DY778LAClient *_client; // +0x78 (8B)
    DY778LAClient *_audienceClient; // +0x80 (8B)
    DY778LAStateView *_stateView; // +0x88 (8B)
    DY778LAPKScoreView *_scoreCard; // +0x90 (8B)
    double _initialDeadline; // +0x98 (8B)
    NSUInteger _resolveTicket; // +0xa0 (8B)
    NSArray *_layoutSignature; // +0xa8 (8B)
    NSArray *_displayTeams; // +0xb0 (8B)
    NSArray *_displaySeats; // +0xb8 (8B)
    NSArray *_audienceRows; // +0xc0 (8B)
    NSString *_displayBattle; // +0xc8 (8B)
    NSString *_roomStatus; // +0xd0 (8B)
    NSString *_audienceStatus; // +0xd8 (8B)
    NSDate *_audienceUpdated; // +0xe0 (8B)
    UIButton *_reconnect; // +0xe8 (8B)
    NSMutableDictionary *_localProfiles; // +0xf0 (8B)
    NSMutableSet *_lookedUp; // +0xf8 (8B)
    NSMutableDictionary *_profileRequests; // +0x100 (8B)
    NSMutableDictionary *_scoreDeadlines; // +0x108 (8B)
    NSTimer *_waitTimer; // +0x110 (8B)
    double _rosterDeadline; // +0x118 (8B)
    NSUInteger _generation; // +0x120 (8B)
    NSUInteger _audienceGeneration; // +0x128 (8B)
}
@property (nonatomic, strong) DY778LAPush *push;
@property (nonatomic, strong) DY778LAPKDisclosure *disclosure;
@property (nonatomic, copy) NSDictionary *displayPreferences;
@property (nonatomic, strong) DY778LAPKContributions *contributions;
@property (nonatomic, strong) DY778LAGiftDetailView *giftDetail;
@property (nonatomic, copy) NSDictionary *giftUser;
@property (nonatomic, copy) NSString *giftAnchor;
@property (nonatomic, strong) NSTimer *contributionTimer;
@property (nonatomic, strong) DY778LAClient *client;
@property (nonatomic, strong) DY778LAClient *audienceClient;
@property (nonatomic, strong) DY778LAStateView *stateView;
@property (nonatomic, strong) DY778LAPKScoreView *scoreCard;
@property (nonatomic) BOOL renderQueued;
@property (nonatomic) BOOL showAudience;
@property (nonatomic) BOOL showingRows;
@property (nonatomic) BOOL displayFinished;
@property (nonatomic) double initialDeadline;
@property (nonatomic) NSUInteger resolveTicket;
@property (nonatomic, copy) NSArray *layoutSignature;
@property (nonatomic, copy) NSArray *displayTeams;
@property (nonatomic, copy) NSArray *displaySeats;
@property (nonatomic, copy) NSArray *audienceRows;
@property (nonatomic, copy) NSString *displayBattle;
@property (nonatomic, copy) NSString *roomStatus;
@property (nonatomic, copy) NSString *audienceStatus;
@property (nonatomic, strong) NSDate *audienceUpdated;
@property (nonatomic, strong) UIButton *reconnect;
@property (nonatomic, strong) NSMutableDictionary *localProfiles;
@property (nonatomic, strong) NSMutableSet *lookedUp;
@property (nonatomic, strong) NSMutableDictionary *profileRequests;
@property (nonatomic, strong) NSMutableDictionary *scoreDeadlines;
@property (nonatomic, strong) NSTimer *waitTimer;
@property (nonatomic) double rosterDeadline;
@property (nonatomic) BOOL active;
@property (nonatomic) BOOL resolving;
@property (nonatomic) BOOL resolved;
@property (nonatomic) BOOL audienceRequested;
@property (nonatomic) BOOL audienceLoading;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger audienceGeneration;
@property (nonatomic, copy) NSDictionary *anchor;
@property (nonatomic, copy) id /* block */ contextValid;
@property (nonatomic, copy) NSDictionary *knownProfiles;
@property (nonatomic, copy) id /* block */ joinRoom;
- (NSInteger)analysisTableStyle; // IMP: 0x2ac528
- (void)viewDidLoad; // IMP: 0x2ac52c
- (void)displayChanged:(id)arg1; // IMP: 0x2ac928
- (void)toggleTeam:(id)arg1; // IMP: 0x2ac9fc
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x2acad0
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x2acb04
- (void)dealloc; // IMP: 0x2acb34
- (BOOL)valid; // IMP: 0x2acbbc
- (void)resume; // IMP: 0x2acc28
- (void)closeGiftDetails; // IMP: 0x2acd18
- (void)stop; // IMP: 0x2acd78
- (void)scheduleRender; // IMP: 0x2acf28
- (void)viewDidLayoutSubviews; // IMP: 0x2acfa4
- (void)layoutScoreSummary; // IMP: 0x2acfd8
- (void)back; // IMP: 0x2ad1c4
- (void)acceptRoom:(id)arg1 error:(id)arg2; // IMP: 0x2ad1fc
- (void)resolveRoom; // IMP: 0x2ad4a8
- (BOOL)waitingForConnection; // IMP: 0x2ad890
- (void)connect; // IMP: 0x2ad8fc
- (void)loadAudience; // IMP: 0x2adb20
- (void)readLocalProfile:(id)arg1; // IMP: 0x2addd4
- (void)updateDeadlines; // IMP: 0x2adfb8
- (void)render; // IMP: 0x2ae3e0
- (void)resizeVisibleRowsIfNeeded; // IMP: 0x2b0ad0
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x2b0db0
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x2b0e04
- (id)badgeForSection:(NSInteger)arg1; // IMP: 0x2b0e68
- (id)tableView:(id)arg1 viewForHeaderInSection:(NSInteger)arg2; // IMP: 0x2b10bc
- (double)tableView:(id)arg1 heightForHeaderInSection:(NSInteger)arg2; // IMP: 0x2b13c8
- (double)tableView:(id)arg1 estimatedHeightForHeaderInSection:(NSInteger)arg2; // IMP: 0x2b13d8
- (double)tableView:(id)arg1 heightForFooterInSection:(NSInteger)arg2; // IMP: 0x2b13e8
- (id)tableView:(id)arg1 viewForFooterInSection:(NSInteger)arg2; // IMP: 0x2b13f0
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x2b1430
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x2b14e0
- (void)bindCell:(id)arg1 path:(id)arg2; // IMP: 0x2b17b4
- (id)anchor; // IMP: 0x2b1e28
- (void)setAnchor:(id)arg1; // IMP: 0x2b1e34
- (id /* block */)contextValid; // IMP: 0x2b1e40
- (void)setContextValid:(id /* block */)arg1; // IMP: 0x2b1e4c
- (id)knownProfiles; // IMP: 0x2b1e58
- (void)setKnownProfiles:(id)arg1; // IMP: 0x2b1e64
- (id /* block */)joinRoom; // IMP: 0x2b1e70
- (void)setJoinRoom:(id /* block */)arg1; // IMP: 0x2b1e7c
- (id)push; // IMP: 0x2b1e88
- (void)setPush:(id)arg1; // IMP: 0x2b1e94
- (id)disclosure; // IMP: 0x2b1ec0
- (void)setDisclosure:(id)arg1; // IMP: 0x2b1ecc
- (id)displayPreferences; // IMP: 0x2b1ef8
- (void)setDisplayPreferences:(id)arg1; // IMP: 0x2b1f04
- (id)contributions; // IMP: 0x2b1f10
- (void)setContributions:(id)arg1; // IMP: 0x2b1f1c
- (id)giftDetail; // IMP: 0x2b1f48
- (void)setGiftDetail:(id)arg1; // IMP: 0x2b1f54
- (id)giftUser; // IMP: 0x2b1f80
- (void)setGiftUser:(id)arg1; // IMP: 0x2b1f8c
- (id)giftAnchor; // IMP: 0x2b1f98
- (void)setGiftAnchor:(id)arg1; // IMP: 0x2b1fa4
- (id)contributionTimer; // IMP: 0x2b1fb0
- (void)setContributionTimer:(id)arg1; // IMP: 0x2b1fbc
- (id)client; // IMP: 0x2b1fe8
- (void)setClient:(id)arg1; // IMP: 0x2b1ff4
- (id)audienceClient; // IMP: 0x2b2020
- (void)setAudienceClient:(id)arg1; // IMP: 0x2b202c
- (id)stateView; // IMP: 0x2b2058
- (void)setStateView:(id)arg1; // IMP: 0x2b2064
- (id)scoreCard; // IMP: 0x2b2090
- (void)setScoreCard:(id)arg1; // IMP: 0x2b209c
- (BOOL)renderQueued; // IMP: 0x2b20c8
- (void)setRenderQueued:(BOOL)arg1; // IMP: 0x2b20d4
- (BOOL)showAudience; // IMP: 0x2b20e0
- (void)setShowAudience:(BOOL)arg1; // IMP: 0x2b20ec
- (BOOL)showingRows; // IMP: 0x2b20f8
- (void)setShowingRows:(BOOL)arg1; // IMP: 0x2b2104
- (BOOL)displayFinished; // IMP: 0x2b2110
- (void)setDisplayFinished:(BOOL)arg1; // IMP: 0x2b211c
- (double)initialDeadline; // IMP: 0x2b2128
- (void)setInitialDeadline:(double)arg1; // IMP: 0x2b2134
- (NSUInteger)resolveTicket; // IMP: 0x2b2140
- (void)setResolveTicket:(NSUInteger)arg1; // IMP: 0x2b214c
- (id)layoutSignature; // IMP: 0x2b2158
- (void)setLayoutSignature:(id)arg1; // IMP: 0x2b2164
- (id)displayTeams; // IMP: 0x2b2170
- (void)setDisplayTeams:(id)arg1; // IMP: 0x2b217c
- (id)displaySeats; // IMP: 0x2b2188
- (void)setDisplaySeats:(id)arg1; // IMP: 0x2b2194
- (id)audienceRows; // IMP: 0x2b21a0
- (void)setAudienceRows:(id)arg1; // IMP: 0x2b21ac
- (id)displayBattle; // IMP: 0x2b21b8
- (void)setDisplayBattle:(id)arg1; // IMP: 0x2b21c4
- (id)roomStatus; // IMP: 0x2b21d0
- (void)setRoomStatus:(id)arg1; // IMP: 0x2b21dc
- (id)audienceStatus; // IMP: 0x2b21e8
- (void)setAudienceStatus:(id)arg1; // IMP: 0x2b21f4
- (id)audienceUpdated; // IMP: 0x2b2200
- (void)setAudienceUpdated:(id)arg1; // IMP: 0x2b220c
- (id)reconnect; // IMP: 0x2b2238
- (void)setReconnect:(id)arg1; // IMP: 0x2b2244
- (id)localProfiles; // IMP: 0x2b2270
- (void)setLocalProfiles:(id)arg1; // IMP: 0x2b227c
- (id)lookedUp; // IMP: 0x2b22a8
- (void)setLookedUp:(id)arg1; // IMP: 0x2b22b4
- (id)profileRequests; // IMP: 0x2b22e0
- (void)setProfileRequests:(id)arg1; // IMP: 0x2b22ec
- (id)scoreDeadlines; // IMP: 0x2b2318
- (void)setScoreDeadlines:(id)arg1; // IMP: 0x2b2324
- (id)waitTimer; // IMP: 0x2b2350
- (void)setWaitTimer:(id)arg1; // IMP: 0x2b235c
- (double)rosterDeadline; // IMP: 0x2b2388
- (void)setRosterDeadline:(double)arg1; // IMP: 0x2b2394
- (BOOL)active; // IMP: 0x2b23a0
- (void)setActive:(BOOL)arg1; // IMP: 0x2b23ac
- (BOOL)resolving; // IMP: 0x2b23b8
- (void)setResolving:(BOOL)arg1; // IMP: 0x2b23c4
- (BOOL)resolved; // IMP: 0x2b23d0
- (void)setResolved:(BOOL)arg1; // IMP: 0x2b23dc
- (BOOL)audienceRequested; // IMP: 0x2b23e8
- (void)setAudienceRequested:(BOOL)arg1; // IMP: 0x2b23f4
- (BOOL)audienceLoading; // IMP: 0x2b2400
- (void)setAudienceLoading:(BOOL)arg1; // IMP: 0x2b240c
- (NSUInteger)generation; // IMP: 0x2b2418
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x2b2424
- (NSUInteger)audienceGeneration; // IMP: 0x2b2430
- (void)setAudienceGeneration:(NSUInteger)arg1; // IMP: 0x2b243c
@end

// Binary Class Addr: 0x884ff8 | Module: DY778/LiveAssistant | Size: 32 bytes
@interface DY778LAPKDisclosure : NSObject {
@public
    NSString *_scope; // +0x8 (8B)
    NSSet *_keys; // +0x10 (8B)
    NSMutableSet *_expanded; // +0x18 (8B)
}
@property (nonatomic, copy) NSString *scope;
@property (nonatomic, copy) NSSet *keys;
@property (nonatomic, strong) NSMutableSet *expanded;
- (id)init; // IMP: 0x29bd00
- (void)updateScope:(id)arg1 teams:(id)arg2; // IMP: 0x29bd4c
- (BOOL)isExpanded:(id)arg1; // IMP: 0x29beb4
- (BOOL)toggle:(id)arg1; // IMP: 0x29bf28
- (NSUInteger)rowCount:(id)arg1; // IMP: 0x29bfb8
- (id)scope; // IMP: 0x29c054
- (void)setScope:(id)arg1; // IMP: 0x29c058
- (id)keys; // IMP: 0x29c05c
- (void)setKeys:(id)arg1; // IMP: 0x29c060
- (id)expanded; // IMP: 0x29c064
- (void)setExpanded:(id)arg1; // IMP: 0x29c068
@end

// Binary Class Addr: 0x885020 | Module: DY778/LiveAssistant | Size: 104 bytes
@interface DY778LAPKContributions : NSObject {
@public
    BOOL _frozen; // +0x8 (1B)
    id /* block */ _changed; // +0x10 (8B)
    DY778LAPush *_primary; // +0x18 (8B)
    NSMutableDictionary *_rooms; // +0x20 (8B)
    NSMutableDictionary *_requests; // +0x28 (8B)
    NSMutableDictionary *_retryAt; // +0x30 (8B)
    NSMutableDictionary *_failures; // +0x38 (8B)
    NSMutableDictionary *_metadata; // +0x40 (8B)
    NSSet *_wanted; // +0x48 (8B)
    NSString *_battle; // +0x50 (8B)
    NSArray *_lastTeams; // +0x58 (8B)
    NSUInteger _generation; // +0x60 (8B)
}
@property (nonatomic, strong) DY778LAPush *primary;
@property (nonatomic, strong) NSMutableDictionary *rooms;
@property (nonatomic, strong) NSMutableDictionary *requests;
@property (nonatomic, strong) NSMutableDictionary *retryAt;
@property (nonatomic, strong) NSMutableDictionary *failures;
@property (nonatomic, strong) NSMutableDictionary *metadata;
@property (nonatomic, copy) NSSet *wanted;
@property (nonatomic, copy) NSString *battle;
@property (nonatomic, copy) NSArray *lastTeams;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) BOOL frozen;
@property (nonatomic, copy) id /* block */ changed;
- (id)initWithPrimary:(id)arg1; // IMP: 0x2987e4
- (void)closeRemoteRooms; // IMP: 0x29886c
- (void)stop; // IMP: 0x2989a0
- (void)retry; // IMP: 0x298a24
- (void)subscribeAnchor:(id)arg1 room:(id)arg2; // IMP: 0x298b48
- (void)resolveAnchor:(id)arg1 profile:(id)arg2; // IMP: 0x298cf8
- (id)teamsForAnchor:(id)arg1 profiles:(id)arg2; // IMP: 0x298ffc
- (id)giftDetailsForAnchor:(id)arg1 user:(id)arg2; // IMP: 0x299ef0
- (void)dealloc; // IMP: 0x29a288
- (id /* block */)changed; // IMP: 0x29a3a4
- (void)setChanged:(id /* block */)arg1; // IMP: 0x29a3a8
- (id)primary; // IMP: 0x29a3ac
- (void)setPrimary:(id)arg1; // IMP: 0x29a3b0
- (id)rooms; // IMP: 0x29a3cc
- (void)setRooms:(id)arg1; // IMP: 0x29a3d0
- (id)requests; // IMP: 0x29a3ec
- (void)setRequests:(id)arg1; // IMP: 0x29a3f0
- (id)retryAt; // IMP: 0x29a40c
- (void)setRetryAt:(id)arg1; // IMP: 0x29a410
- (id)failures; // IMP: 0x29a42c
- (void)setFailures:(id)arg1; // IMP: 0x29a430
- (id)metadata; // IMP: 0x29a44c
- (void)setMetadata:(id)arg1; // IMP: 0x29a450
- (id)wanted; // IMP: 0x29a46c
- (void)setWanted:(id)arg1; // IMP: 0x29a470
- (id)battle; // IMP: 0x29a474
- (void)setBattle:(id)arg1; // IMP: 0x29a478
- (id)lastTeams; // IMP: 0x29a47c
- (void)setLastTeams:(id)arg1; // IMP: 0x29a480
- (NSUInteger)generation; // IMP: 0x29a484
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x29a488
- (BOOL)frozen; // IMP: 0x29a48c
- (void)setFrozen:(BOOL)arg1; // IMP: 0x29a490
@end

// Binary Class Addr: 0x885048 | Module: DY778/LiveAssistant | Size: 80 bytes
@interface DY778LAGiftDetailView : UIView <UITableViewDataSource, UITableViewDelegate> {
@public
    id /* block */ _close; // +0x8 (8B)
    UILabel *_userLabel; // +0x10 (8B)
    UILabel *_periodLabel; // +0x18 (8B)
    UILabel *_coverageLabel; // +0x20 (8B)
    UITableView *_table; // +0x28 (8B)
    DY778LAStateView *_empty; // +0x30 (8B)
    NSArray *_rows; // +0x38 (8B)
    NSArray *_pendingRows; // +0x40 (8B)
    NSDictionary *_displayPreferences; // +0x48 (8B)
}
@property (nonatomic, strong) UILabel *userLabel;
@property (nonatomic, strong) UILabel *periodLabel;
@property (nonatomic, strong) UILabel *coverageLabel;
@property (nonatomic, strong) UITableView *table;
@property (nonatomic, strong) DY778LAStateView *empty;
@property (nonatomic, copy) NSArray *rows;
@property (nonatomic, copy) NSArray *pendingRows;
@property (nonatomic, copy) NSDictionary *displayPreferences;
@property (nonatomic, copy) id /* block */ close;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x29d8d8
- (void)dealloc; // IMP: 0x29debc
- (void)displayChanged:(id)arg1; // IMP: 0x29df0c
- (void)closePressed; // IMP: 0x29dfc8
- (BOOL)accessibilityPerformEscape; // IMP: 0x29e014
- (void)updateDetails:(id)arg1; // IMP: 0x29e02c
- (void)applyPendingRows; // IMP: 0x29e310
- (void)scrollViewDidEndDragging:(id)arg1 willDecelerate:(BOOL)arg2; // IMP: 0x29e5d8
- (void)scrollViewDidEndDecelerating:(id)arg1; // IMP: 0x29e5e4
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x29e5e8
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x29e614
- (id /* block */)close; // IMP: 0x29e6b8
- (void)setClose:(id /* block */)arg1; // IMP: 0x29e6c4
- (id)userLabel; // IMP: 0x29e6d0
- (void)setUserLabel:(id)arg1; // IMP: 0x29e6dc
- (id)periodLabel; // IMP: 0x29e708
- (void)setPeriodLabel:(id)arg1; // IMP: 0x29e714
- (id)coverageLabel; // IMP: 0x29e740
- (void)setCoverageLabel:(id)arg1; // IMP: 0x29e74c
- (id)table; // IMP: 0x29e778
- (void)setTable:(id)arg1; // IMP: 0x29e784
- (id)empty; // IMP: 0x29e7b0
- (void)setEmpty:(id)arg1; // IMP: 0x29e7bc
- (id)rows; // IMP: 0x29e7e8
- (void)setRows:(id)arg1; // IMP: 0x29e7f4
- (id)pendingRows; // IMP: 0x29e800
- (void)setPendingRows:(id)arg1; // IMP: 0x29e80c
- (id)displayPreferences; // IMP: 0x29e818
- (void)setDisplayPreferences:(id)arg1; // IMP: 0x29e824
@end

// Binary Class Addr: 0x8850c0 | Module: DY778/LiveAssistant | Size: 48 bytes
@interface DY778LAVisitorBootstrap : NSObject <NSURLSessionDataDelegate> {
@public
    BOOL _responseAccepted; // +0x8 (1B)
    BOOL _registration; // +0x9 (1B)
    NSURLSession *_session; // +0x10 (8B)
    NSMutableArray *_waiters; // +0x18 (8B)
    NSUInteger _revision; // +0x20 (8B)
    NSUInteger _bodyBytes; // +0x28 (8B)
}
@property (nonatomic, strong) NSURLSession *session;
@property (nonatomic, strong) NSMutableArray *waiters;
@property (nonatomic) NSUInteger revision;
@property (nonatomic) BOOL responseAccepted;
@property (nonatomic) BOOL registration;
@property (nonatomic) NSUInteger bodyBytes;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)start:(BOOL)arg1; // IMP: 0x2b50d8
- (void)URLSession:(id)arg1 task:(id)arg2 willPerformHTTPRedirection:(id)arg3 newRequest:(id)arg4 completionHandler:(id /* block */)arg5; // IMP: 0x2b5284
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveResponse:(id)arg3 completionHandler:(id /* block */)arg4; // IMP: 0x2b5294
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveData:(id)arg3; // IMP: 0x2b53e0
- (void)URLSession:(id)arg1 task:(id)arg2 didCompleteWithError:(id)arg3; // IMP: 0x2b5460
- (id)session; // IMP: 0x2b5a30
- (void)setSession:(id)arg1; // IMP: 0x2b5a34
- (id)waiters; // IMP: 0x2b5a50
- (void)setWaiters:(id)arg1; // IMP: 0x2b5a54
- (NSUInteger)revision; // IMP: 0x2b5a70
- (void)setRevision:(NSUInteger)arg1; // IMP: 0x2b5a74
- (BOOL)responseAccepted; // IMP: 0x2b5a78
- (void)setResponseAccepted:(BOOL)arg1; // IMP: 0x2b5a7c
- (BOOL)registration; // IMP: 0x2b5a80
- (void)setRegistration:(BOOL)arg1; // IMP: 0x2b5a84
- (NSUInteger)bodyBytes; // IMP: 0x2b5a88
- (void)setBodyBytes:(NSUInteger)arg1; // IMP: 0x2b5a8c
@end

// Binary Class Addr: 0x8850e8 | Module: DY778/LiveAssistant | Size: 112 bytes
@interface DY778LAClient : NSObject <NSURLSessionDataDelegate> {
@public
    BOOL _authenticated; // +0x8 (1B)
    BOOL _webStarted; // +0x9 (1B)
    BOOL _publicAudienceOnly; // +0xa (1B)
    NSURLSession *_session; // +0x10 (8B)
    NSMutableData *_data; // +0x18 (8B)
    id /* block */ _reply; // +0x20 (8B)
    NSString *_owner; // +0x28 (8B)
    NSString *_route; // +0x30 (8B)
    NSString *_webPath; // +0x38 (8B)
    NSDictionary *_params; // +0x40 (8B)
    NSUInteger _generation; // +0x48 (8B)
    NSUInteger _credentialRevision; // +0x50 (8B)
    NSUInteger _attempt; // +0x58 (8B)
    id _nativeTask; // +0x60 (8B)
    id _credentialObserver; // +0x68 (8B)
}
@property (nonatomic, strong) NSURLSession *session;
@property (nonatomic, strong) NSMutableData *data;
@property (nonatomic, copy) id /* block */ reply;
@property (nonatomic, copy) NSString *owner;
@property (nonatomic, copy) NSString *route;
@property (nonatomic, copy) NSString *webPath;
@property (nonatomic, copy) NSDictionary *params;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger credentialRevision;
@property (nonatomic) NSUInteger attempt;
@property (nonatomic) BOOL authenticated;
@property (nonatomic) BOOL webStarted;
@property (nonatomic) BOOL publicAudienceOnly;
@property (nonatomic, strong) id nativeTask;
@property (nonatomic, strong) id credentialObserver;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)init; // IMP: 0x2b6534
- (id)initForPublicAudience; // IMP: 0x2b6610
- (void)dealloc; // IMP: 0x2b6630
- (void)cancel; // IMP: 0x2b6690
- (BOOL)current; // IMP: 0x2b6704
- (void)finish:(id)arg1 error:(id)arg2; // IMP: 0x2b67e0
- (void)get:(id)arg1 params:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x2b6868
- (void)startNative:(NSUInteger)arg1; // IMP: 0x2b6bb4
- (void)startWeb; // IMP: 0x2b6f10
- (void)readWeb:(NSUInteger)arg1; // IMP: 0x2b6fd4
- (void)URLSession:(id)arg1 task:(id)arg2 willPerformHTTPRedirection:(id)arg3 newRequest:(id)arg4 completionHandler:(id /* block */)arg5; // IMP: 0x2b7840
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveResponse:(id)arg3 completionHandler:(id /* block */)arg4; // IMP: 0x2b78b8
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveData:(id)arg3; // IMP: 0x2b79e8
- (void)URLSession:(id)arg1 task:(id)arg2 didCompleteWithError:(id)arg3; // IMP: 0x2b7a9c
- (id)session; // IMP: 0x2b818c
- (void)setSession:(id)arg1; // IMP: 0x2b8190
- (id)data; // IMP: 0x2b81ac
- (void)setData:(id)arg1; // IMP: 0x2b81b0
- (id /* block */)reply; // IMP: 0x2b81cc
- (void)setReply:(id /* block */)arg1; // IMP: 0x2b81d0
- (id)owner; // IMP: 0x2b81d4
- (void)setOwner:(id)arg1; // IMP: 0x2b81d8
- (id)route; // IMP: 0x2b81dc
- (void)setRoute:(id)arg1; // IMP: 0x2b81e0
- (id)webPath; // IMP: 0x2b81e4
- (void)setWebPath:(id)arg1; // IMP: 0x2b81e8
- (id)params; // IMP: 0x2b81ec
- (void)setParams:(id)arg1; // IMP: 0x2b81f0
- (NSUInteger)generation; // IMP: 0x2b81f4
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x2b81f8
- (NSUInteger)credentialRevision; // IMP: 0x2b81fc
- (void)setCredentialRevision:(NSUInteger)arg1; // IMP: 0x2b8200
- (NSUInteger)attempt; // IMP: 0x2b8204
- (void)setAttempt:(NSUInteger)arg1; // IMP: 0x2b8208
- (BOOL)authenticated; // IMP: 0x2b820c
- (void)setAuthenticated:(BOOL)arg1; // IMP: 0x2b8210
- (BOOL)webStarted; // IMP: 0x2b8214
- (void)setWebStarted:(BOOL)arg1; // IMP: 0x2b8218
- (BOOL)publicAudienceOnly; // IMP: 0x2b821c
- (void)setPublicAudienceOnly:(BOOL)arg1; // IMP: 0x2b8220
- (id)nativeTask; // IMP: 0x2b8224
- (void)setNativeTask:(id)arg1; // IMP: 0x2b8228
- (id)credentialObserver; // IMP: 0x2b8244
- (void)setCredentialObserver:(id)arg1; // IMP: 0x2b8248
@end

// Binary Class Addr: 0x885138 | Module: DY778/LiveAssistant | Size: 368 bytes
@interface DY778LAStream : NSObject <NSURLSessionWebSocketDelegate, NSURLSessionDataDelegate> {
@public
    BOOL _audienceMode; // +0x8 (1B)
    BOOL _preparing; // +0x9 (1B)
    BOOL _socketOpen; // +0xa (1B)
    BOOL _fallbackUsed; // +0xb (1B)
    BOOL _polling; // +0xc (1B)
    BOOL _warming; // +0xd (1B)
    BOOL _notificationPending; // +0xe (1B)
    id /* block */ _changed; // +0x10 (8B)
    NSHashTable *_listeners; // +0x18 (8B)
    NSURLSession *_session; // +0x20 (8B)
    NSURLSession *_fetchSession; // +0x28 (8B)
    NSURLSessionWebSocketTask *_socket; // +0x30 (8B)
    NSURLSessionDataTask *_fetchTask; // +0x38 (8B)
    NSMutableData *_fetchData; // +0x40 (8B)
    NSTimer *_heartbeat; // +0x48 (8B)
    NSString *_room; // +0x50 (8B)
    NSString *_owner; // +0x58 (8B)
    NSString *_status; // +0x60 (8B)
    NSString *_webID; // +0x68 (8B)
    NSString *_cursor; // +0x70 (8B)
    NSString *_internalExt; // +0x78 (8B)
    NSString *_visitorID; // +0x80 (8B)
    NSString *_audienceAnchor; // +0x88 (8B)
    NSURL *_socketEndpoint; // +0x90 (8B)
    DY778LABattle *_snapshot; // +0x98 (8B)
    DY778LAGiftLedger *_giftLedger; // +0xa0 (8B)
    NSDictionary *_audienceScores; // +0xa8 (8B)
    NSDictionary *_roomScores; // +0xb0 (8B)
    NSUInteger _audienceClock; // +0xb8 (8B)
    NSUInteger _pkClock; // +0xc0 (8B)
    NSMutableOrderedSet *_roomScoreOrder; // +0xc8 (8B)
    NSMutableDictionary *_roomScoreTimes; // +0xd0 (8B)
    NSNumber *_pkActive; // +0xd8 (8B)
    NSDate *_pkUpdated; // +0xe0 (8B)
    NSUInteger _generation; // +0xe8 (8B)
    NSUInteger _revision; // +0xf0 (8B)
    NSUInteger _socketAttempt; // +0xf8 (8B)
    NSUInteger _pollTicket; // +0x100 (8B)
    NSUInteger _fetchFailures; // +0x108 (8B)
    NSUInteger _cursorRevision; // +0x110 (8B)
    NSUInteger _fetchCursorRevision; // +0x118 (8B)
    NSUInteger _preparationTicket; // +0x120 (8B)
    NSMutableOrderedSet *_messageKeys; // +0x128 (8B)
    double _heartbeatInterval; // +0x130 (8B)
    double _pollInterval; // +0x138 (8B)
    double _lastManualRetry; // +0x140 (8B)
    NSDate *_nativeUpdated; // +0x148 (8B)
    NSDate *_httpUpdated; // +0x150 (8B)
    id _credentialObserver; // +0x158 (8B)
    id _nativeObserver; // +0x160 (8B)
    id _backgroundObserver; // +0x168 (8B)
}
@property (nonatomic, copy) id /* block */ changed;
@property (nonatomic, readonly, copy) NSString *battle;
@property (nonatomic, readonly, copy) NSArray *teams;
@property (nonatomic, readonly, copy) NSArray *seats;
@property (nonatomic, readonly, copy) NSArray *teamScores;
@property (nonatomic, readonly, copy) NSDictionary *profiles;
@property (nonatomic, assign, readonly) NSDate *updated;
@property (nonatomic, readonly) BOOL receiving;
@property (nonatomic, readonly) BOOL connecting;
@property (nonatomic, readonly) BOOL battleSettled;
@property (nonatomic, readonly) BOOL battleFinished;
@property (nonatomic, strong) NSHashTable *listeners;
@property (nonatomic, strong) NSURLSession *session;
@property (nonatomic, strong) NSURLSession *fetchSession;
@property (nonatomic, strong) NSURLSessionWebSocketTask *socket;
@property (nonatomic, strong) NSURLSessionDataTask *fetchTask;
@property (nonatomic, strong) NSMutableData *fetchData;
@property (nonatomic, strong) NSTimer *heartbeat;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *owner;
@property (nonatomic, copy) NSString *status;
@property (nonatomic, copy) NSString *webID;
@property (nonatomic, copy) NSString *cursor;
@property (nonatomic, copy) NSString *internalExt;
@property (nonatomic, copy) NSString *visitorID;
@property (nonatomic, copy) NSString *audienceAnchor;
@property (nonatomic, strong) NSURL *socketEndpoint;
@property (nonatomic, strong) DY778LABattle *snapshot;
@property (nonatomic, strong) DY778LAGiftLedger *giftLedger;
@property (nonatomic, copy) NSDictionary *audienceScores;
@property (nonatomic, copy) NSDictionary *roomScores;
@property (nonatomic) BOOL audienceMode;
@property (nonatomic) BOOL preparing;
@property (nonatomic) BOOL socketOpen;
@property (nonatomic) BOOL fallbackUsed;
@property (nonatomic) BOOL polling;
@property (nonatomic) BOOL warming;
@property (nonatomic) NSUInteger audienceClock;
@property (nonatomic) NSUInteger pkClock;
@property (nonatomic, strong) NSMutableOrderedSet *roomScoreOrder;
@property (nonatomic, strong) NSMutableDictionary *roomScoreTimes;
@property (nonatomic, copy) NSNumber *pkActive;
@property (nonatomic, strong) NSDate *pkUpdated;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger revision;
@property (nonatomic) NSUInteger socketAttempt;
@property (nonatomic) NSUInteger pollTicket;
@property (nonatomic) NSUInteger fetchFailures;
@property (nonatomic) NSUInteger cursorRevision;
@property (nonatomic) NSUInteger fetchCursorRevision;
@property (nonatomic) NSUInteger preparationTicket;
@property (nonatomic, strong) NSMutableOrderedSet *messageKeys;
@property (nonatomic) BOOL notificationPending;
@property (nonatomic) double heartbeatInterval;
@property (nonatomic) double pollInterval;
@property (nonatomic) double lastManualRetry;
@property (nonatomic, strong) NSDate *nativeUpdated;
@property (nonatomic, strong) NSDate *httpUpdated;
@property (nonatomic, strong) id credentialObserver;
@property (nonatomic, strong) id nativeObserver;
@property (nonatomic, strong) id backgroundObserver;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)init; // IMP: 0x2b8ea4
- (id)battle; // IMP: 0x2b9028
- (id)teams; // IMP: 0x2b9060
- (id)seats; // IMP: 0x2b9098
- (id)teamScores; // IMP: 0x2b90d0
- (BOOL)battleSettled; // IMP: 0x2b9108
- (BOOL)battleFinished; // IMP: 0x2b9138
- (id)profiles; // IMP: 0x2b9164
- (id)updated; // IMP: 0x2b919c
- (BOOL)current; // IMP: 0x2b91d4
- (BOOL)receiving; // IMP: 0x2b9290
- (BOOL)connecting; // IMP: 0x2b936c
- (void)emit; // IMP: 0x2b940c
- (void)endSocket; // IMP: 0x2b9480
- (void)endFetch; // IMP: 0x2b9518
- (void)close; // IMP: 0x2b9578
- (void)stop:(id)arg1; // IMP: 0x2b96c8
- (void)connectRoom:(id)arg1; // IMP: 0x2b96f8
- (void)connectAudienceRoom:(id)arg1; // IMP: 0x2b9700
- (void)connectAudienceRoom:(id)arg1 anchor:(id)arg2; // IMP: 0x2b9708
- (void)openRoom:(id)arg1 audience:(BOOL)arg2; // IMP: 0x2b975c
- (id)baseQuery; // IMP: 0x2b9ba4
- (void)startFetch; // IMP: 0x2b9e68
- (id)fetchQuery; // IMP: 0x2ba0f0
- (void)fetchFinished:(id)arg1; // IMP: 0x2ba12c
- (void)startSocket:(id)arg1; // IMP: 0x2ba3b4
- (void)socketFailed:(id)arg1 retry:(BOOL)arg2; // IMP: 0x2bab24
- (void)URLSession:(id)arg1 task:(id)arg2 willPerformHTTPRedirection:(id)arg3 newRequest:(id)arg4 completionHandler:(id /* block */)arg5; // IMP: 0x2baca0
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveResponse:(id)arg3 completionHandler:(id /* block */)arg4; // IMP: 0x2bad1c
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveData:(id)arg3; // IMP: 0x2bade4
- (void)URLSession:(id)arg1 task:(id)arg2 didCompleteWithError:(id)arg3; // IMP: 0x2bae80
- (void)startHeartbeat; // IMP: 0x2bafa0
- (void)URLSession:(id)arg1 webSocketTask:(id)arg2 didOpenWithProtocol:(id)arg3; // IMP: 0x2bb080
- (void)URLSession:(id)arg1 webSocketTask:(id)arg2 didCloseWithCode:(NSInteger)arg3 reason:(id)arg4; // IMP: 0x2bb260
- (void)send:(id)arg1; // IMP: 0x2bb2dc
- (void)receive:(NSUInteger)arg1 socket:(id)arg2; // IMP: 0x2bb3b8
- (void)consume:(id)arg1; // IMP: 0x2bb438
- (void)consumeEnvelope:(id)arg1 acknowledge:(BOOL)arg2; // IMP: 0x2bb474
- (void)consumeMethod:(id)arg1 payload:(id)arg2 native:(BOOL)arg3; // IMP: 0x2bb794
- (void)consumeMethod:(id)arg1 payload:(id)arg2 native:(BOOL)arg3 appSchema:(BOOL)arg4; // IMP: 0x2bb79c
- (id)roomRankStatus; // IMP: 0x2bc54c
- (id)scoresForAudienceAnchor:(id)arg1; // IMP: 0x2bc638
- (void)mergeAudienceScores; // IMP: 0x2bc82c
- (void)dealloc; // IMP: 0x2bc874
- (id /* block */)changed; // IMP: 0x2bca18
- (void)setChanged:(id /* block */)arg1; // IMP: 0x2bca1c
- (id)listeners; // IMP: 0x2bca20
- (void)setListeners:(id)arg1; // IMP: 0x2bca24
- (id)session; // IMP: 0x2bca40
- (void)setSession:(id)arg1; // IMP: 0x2bca44
- (id)fetchSession; // IMP: 0x2bca60
- (void)setFetchSession:(id)arg1; // IMP: 0x2bca64
- (id)socket; // IMP: 0x2bca80
- (void)setSocket:(id)arg1; // IMP: 0x2bca84
- (id)fetchTask; // IMP: 0x2bcaa0
- (void)setFetchTask:(id)arg1; // IMP: 0x2bcaa4
- (id)fetchData; // IMP: 0x2bcac0
- (void)setFetchData:(id)arg1; // IMP: 0x2bcac4
- (id)heartbeat; // IMP: 0x2bcae0
- (void)setHeartbeat:(id)arg1; // IMP: 0x2bcae4
- (id)room; // IMP: 0x2bcb00
- (void)setRoom:(id)arg1; // IMP: 0x2bcb04
- (id)owner; // IMP: 0x2bcb08
- (void)setOwner:(id)arg1; // IMP: 0x2bcb0c
- (id)status; // IMP: 0x2bcb10
- (void)setStatus:(id)arg1; // IMP: 0x2bcb14
- (id)webID; // IMP: 0x2bcb18
- (void)setWebID:(id)arg1; // IMP: 0x2bcb1c
- (id)cursor; // IMP: 0x2bcb20
- (void)setCursor:(id)arg1; // IMP: 0x2bcb24
- (id)internalExt; // IMP: 0x2bcb28
- (void)setInternalExt:(id)arg1; // IMP: 0x2bcb2c
- (id)visitorID; // IMP: 0x2bcb30
- (void)setVisitorID:(id)arg1; // IMP: 0x2bcb34
- (id)audienceAnchor; // IMP: 0x2bcb38
- (void)setAudienceAnchor:(id)arg1; // IMP: 0x2bcb3c
- (id)socketEndpoint; // IMP: 0x2bcb40
- (void)setSocketEndpoint:(id)arg1; // IMP: 0x2bcb44
- (id)snapshot; // IMP: 0x2bcb60
- (void)setSnapshot:(id)arg1; // IMP: 0x2bcb64
- (id)giftLedger; // IMP: 0x2bcb80
- (void)setGiftLedger:(id)arg1; // IMP: 0x2bcb84
- (id)audienceScores; // IMP: 0x2bcba0
- (void)setAudienceScores:(id)arg1; // IMP: 0x2bcba4
- (id)roomScores; // IMP: 0x2bcba8
- (void)setRoomScores:(id)arg1; // IMP: 0x2bcbac
- (BOOL)audienceMode; // IMP: 0x2bcbb4
- (void)setAudienceMode:(BOOL)arg1; // IMP: 0x2bcbb8
- (BOOL)preparing; // IMP: 0x2bcbbc
- (void)setPreparing:(BOOL)arg1; // IMP: 0x2bcbc0
- (BOOL)socketOpen; // IMP: 0x2bcbc4
- (void)setSocketOpen:(BOOL)arg1; // IMP: 0x2bcbc8
- (BOOL)fallbackUsed; // IMP: 0x2bcbcc
- (void)setFallbackUsed:(BOOL)arg1; // IMP: 0x2bcbd0
- (BOOL)polling; // IMP: 0x2bcbd4
- (void)setPolling:(BOOL)arg1; // IMP: 0x2bcbd8
- (BOOL)warming; // IMP: 0x2bcbdc
- (void)setWarming:(BOOL)arg1; // IMP: 0x2bcbe0
- (NSUInteger)audienceClock; // IMP: 0x2bcbe4
- (void)setAudienceClock:(NSUInteger)arg1; // IMP: 0x2bcbe8
- (NSUInteger)pkClock; // IMP: 0x2bcbf0
- (void)setPkClock:(NSUInteger)arg1; // IMP: 0x2bcbf4
- (id)roomScoreOrder; // IMP: 0x2bcbf8
- (void)setRoomScoreOrder:(id)arg1; // IMP: 0x2bcbfc
- (id)roomScoreTimes; // IMP: 0x2bcc18
- (void)setRoomScoreTimes:(id)arg1; // IMP: 0x2bcc1c
- (id)pkActive; // IMP: 0x2bcc38
- (void)setPkActive:(id)arg1; // IMP: 0x2bcc3c
- (id)pkUpdated; // IMP: 0x2bcc40
- (void)setPkUpdated:(id)arg1; // IMP: 0x2bcc44
- (NSUInteger)generation; // IMP: 0x2bcc60
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x2bcc64
- (NSUInteger)revision; // IMP: 0x2bcc68
- (void)setRevision:(NSUInteger)arg1; // IMP: 0x2bcc6c
- (NSUInteger)socketAttempt; // IMP: 0x2bcc70
- (void)setSocketAttempt:(NSUInteger)arg1; // IMP: 0x2bcc74
- (NSUInteger)pollTicket; // IMP: 0x2bcc7c
- (void)setPollTicket:(NSUInteger)arg1; // IMP: 0x2bcc80
- (NSUInteger)fetchFailures; // IMP: 0x2bcc88
- (void)setFetchFailures:(NSUInteger)arg1; // IMP: 0x2bcc8c
- (NSUInteger)cursorRevision; // IMP: 0x2bcc90
- (void)setCursorRevision:(NSUInteger)arg1; // IMP: 0x2bcc94
- (NSUInteger)fetchCursorRevision; // IMP: 0x2bcc9c
- (void)setFetchCursorRevision:(NSUInteger)arg1; // IMP: 0x2bcca0
- (NSUInteger)preparationTicket; // IMP: 0x2bcca8
- (void)setPreparationTicket:(NSUInteger)arg1; // IMP: 0x2bccac
- (id)messageKeys; // IMP: 0x2bccb4
- (void)setMessageKeys:(id)arg1; // IMP: 0x2bccb8
- (BOOL)notificationPending; // IMP: 0x2bccd8
- (void)setNotificationPending:(BOOL)arg1; // IMP: 0x2bccdc
- (double)heartbeatInterval; // IMP: 0x2bcce0
- (void)setHeartbeatInterval:(double)arg1; // IMP: 0x2bcce4
- (double)pollInterval; // IMP: 0x2bcce8
- (void)setPollInterval:(double)arg1; // IMP: 0x2bccf0
- (double)lastManualRetry; // IMP: 0x2bccf8
- (void)setLastManualRetry:(double)arg1; // IMP: 0x2bccfc
- (id)nativeUpdated; // IMP: 0x2bcd00
- (void)setNativeUpdated:(id)arg1; // IMP: 0x2bcd04
- (id)httpUpdated; // IMP: 0x2bcd24
- (void)setHttpUpdated:(id)arg1; // IMP: 0x2bcd28
- (id)credentialObserver; // IMP: 0x2bcd48
- (void)setCredentialObserver:(id)arg1; // IMP: 0x2bcd4c
- (id)nativeObserver; // IMP: 0x2bcd6c
- (void)setNativeObserver:(id)arg1; // IMP: 0x2bcd70
- (id)backgroundObserver; // IMP: 0x2bcd90
- (void)setBackgroundObserver:(id)arg1; // IMP: 0x2bcd94
@end

// Binary Class Addr: 0x885160 | Module: DY778/LiveAssistant | Size: 192 bytes
@interface DY778LABattle : NSObject {
@public
    BOOL _settled; // +0x8 (1B)
    BOOL _active; // +0x9 (1B)
    BOOL _strictBoundary; // +0xa (1B)
    BOOL _provisional; // +0xb (1B)
    NSString *_battle; // +0x10 (8B)
    NSString *_status; // +0x18 (8B)
    NSArray *_teams; // +0x20 (8B)
    NSArray *_seats; // +0x28 (8B)
    NSArray *_teamScores; // +0x30 (8B)
    NSDate *_updated; // +0x38 (8B)
    NSDictionary *_profiles; // +0x40 (8B)
    NSString *_boundBattle; // +0x48 (8B)
    NSUInteger _battleStartTime; // +0x50 (8B)
    NSArray *_pendingFinalTeams; // +0x58 (8B)
    NSArray *_pendingFinalSeats; // +0x60 (8B)
    NSDictionary *_pendingFinalProfiles; // +0x68 (8B)
    NSMutableSet *_battleRooms; // +0x70 (8B)
    NSUInteger _seatTime; // +0x78 (8B)
    NSDictionary *_nextProfiles; // +0x80 (8B)
    NSString *_nextBattle; // +0x88 (8B)
    NSUInteger _stateTime; // +0x90 (8B)
    NSUInteger _armyTime; // +0x98 (8B)
    NSUInteger _openedTime; // +0xa0 (8B)
    NSArray *_unboundTeams; // +0xa8 (8B)
    NSUInteger _unboundTime; // +0xb0 (8B)
    NSMutableOrderedSet *_retired; // +0xb8 (8B)
}
@property (nonatomic, copy) NSString *battle;
@property (nonatomic, copy) NSString *status;
@property (nonatomic, copy) NSString *boundBattle;
@property (nonatomic) NSUInteger battleStartTime;
@property (nonatomic, copy) NSArray *teams;
@property (nonatomic, copy) NSArray *seats;
@property (nonatomic, copy) NSArray *teamScores;
@property (nonatomic, copy) NSArray *pendingFinalTeams;
@property (nonatomic, copy) NSArray *pendingFinalSeats;
@property (nonatomic, copy) NSDictionary *pendingFinalProfiles;
@property (nonatomic) BOOL settled;
@property (nonatomic, strong) NSMutableSet *battleRooms;
@property (nonatomic) NSUInteger seatTime;
@property (nonatomic, copy) NSDictionary *profiles;
@property (nonatomic, copy) NSDictionary *nextProfiles;
@property (nonatomic, copy) NSString *nextBattle;
@property (nonatomic, strong) NSDate *updated;
@property (nonatomic) NSUInteger stateTime;
@property (nonatomic) NSUInteger armyTime;
@property (nonatomic) NSUInteger openedTime;
@property (nonatomic) BOOL active;
@property (nonatomic) BOOL strictBoundary;
@property (nonatomic) BOOL provisional;
@property (nonatomic, copy) NSArray *unboundTeams;
@property (nonatomic) NSUInteger unboundTime;
@property (nonatomic, strong) NSMutableOrderedSet *retired;
@property (nonatomic, readonly) BOOL finished;
- (BOOL)finished; // IMP: 0x28ac18
- (void)retireBattle:(id)arg1; // IMP: 0x28ac5c
- (void)cacheFinalSnapshot; // IMP: 0x28adec
- (void)clearFinalSnapshot; // IMP: 0x28ae54
- (BOOL)endBattle:(id)arg1 clock:(NSUInteger)arg2; // IMP: 0x28ae80
- (id)contributionIndexForAnchor:(id)arg1; // IMP: 0x28b00c
- (BOOL)hasBattleReference:(id)arg1; // IMP: 0x28b2f8
- (void)recordBattleReferences:(id)arg1; // IMP: 0x28b370
- (BOOL)canAssociateBattle:(id)arg1 channel:(id)arg2 start:(NSUInteger)arg3 owners:(id)arg4; // IMP: 0x28b42c
- (void)recordBoundBattle:(id)arg1 channel:(id)arg2 start:(NSUInteger)arg3; // IMP: 0x28b6fc
- (BOOL)consumeWebSeats:(id)arg1 clock:(NSUInteger)arg2; // IMP: 0x28b7c4
- (BOOL)consumeWebFinish:(id)arg1 clock:(NSUInteger)arg2; // IMP: 0x28bc04
- (BOOL)consumeTeamfight:(id)arg1 fields:(id)arg2 clock:(NSUInteger)arg3; // IMP: 0x28c708
- (BOOL)consume:(id)arg1 payload:(id)arg2 room:(id)arg3; // IMP: 0x28dc34
- (id)battle; // IMP: 0x2912d8
- (void)setBattle:(id)arg1; // IMP: 0x2912dc
- (id)status; // IMP: 0x2912e0
- (void)setStatus:(id)arg1; // IMP: 0x2912e4
- (id)teams; // IMP: 0x2912e8
- (void)setTeams:(id)arg1; // IMP: 0x2912ec
- (BOOL)settled; // IMP: 0x2912f0
- (void)setSettled:(BOOL)arg1; // IMP: 0x2912f4
- (id)seats; // IMP: 0x2912f8
- (void)setSeats:(id)arg1; // IMP: 0x2912fc
- (id)teamScores; // IMP: 0x291300
- (void)setTeamScores:(id)arg1; // IMP: 0x291304
- (id)updated; // IMP: 0x291308
- (void)setUpdated:(id)arg1; // IMP: 0x29130c
- (id)profiles; // IMP: 0x291328
- (void)setProfiles:(id)arg1; // IMP: 0x29132c
- (id)boundBattle; // IMP: 0x291330
- (void)setBoundBattle:(id)arg1; // IMP: 0x291334
- (NSUInteger)battleStartTime; // IMP: 0x291338
- (void)setBattleStartTime:(NSUInteger)arg1; // IMP: 0x29133c
- (id)pendingFinalTeams; // IMP: 0x291340
- (void)setPendingFinalTeams:(id)arg1; // IMP: 0x291344
- (id)pendingFinalSeats; // IMP: 0x291348
- (void)setPendingFinalSeats:(id)arg1; // IMP: 0x29134c
- (id)pendingFinalProfiles; // IMP: 0x291350
- (void)setPendingFinalProfiles:(id)arg1; // IMP: 0x291354
- (id)battleRooms; // IMP: 0x291358
- (void)setBattleRooms:(id)arg1; // IMP: 0x29135c
- (NSUInteger)seatTime; // IMP: 0x291378
- (void)setSeatTime:(NSUInteger)arg1; // IMP: 0x29137c
- (id)nextProfiles; // IMP: 0x291380
- (void)setNextProfiles:(id)arg1; // IMP: 0x291384
- (id)nextBattle; // IMP: 0x291388
- (void)setNextBattle:(id)arg1; // IMP: 0x29138c
- (NSUInteger)stateTime; // IMP: 0x291390
- (void)setStateTime:(NSUInteger)arg1; // IMP: 0x291394
- (NSUInteger)armyTime; // IMP: 0x291398
- (void)setArmyTime:(NSUInteger)arg1; // IMP: 0x29139c
- (NSUInteger)openedTime; // IMP: 0x2913a0
- (void)setOpenedTime:(NSUInteger)arg1; // IMP: 0x2913a4
- (BOOL)active; // IMP: 0x2913a8
- (void)setActive:(BOOL)arg1; // IMP: 0x2913ac
- (BOOL)strictBoundary; // IMP: 0x2913b0
- (void)setStrictBoundary:(BOOL)arg1; // IMP: 0x2913b4
- (BOOL)provisional; // IMP: 0x2913b8
- (void)setProvisional:(BOOL)arg1; // IMP: 0x2913bc
- (id)unboundTeams; // IMP: 0x2913c0
- (void)setUnboundTeams:(id)arg1; // IMP: 0x2913c4
- (NSUInteger)unboundTime; // IMP: 0x2913c8
- (void)setUnboundTime:(NSUInteger)arg1; // IMP: 0x2913cc
- (id)retired; // IMP: 0x2913d0
- (void)setRetired:(id)arg1; // IMP: 0x2913d4
@end

// Binary Class Addr: 0x885188 | Module: DY778/LiveAssistant | Size: 72 bytes
@interface DY778LAGiftLedger : NSObject {
@public
    BOOL _incomplete; // +0x8 (1B)
    NSDate *_startedAt; // +0x10 (8B)
    NSDate *_updated; // +0x18 (8B)
    NSString *_room; // +0x20 (8B)
    NSMutableDictionary *_users; // +0x28 (8B)
    NSMutableDictionary *_groups; // +0x30 (8B)
    NSArray *_cachedRows; // +0x38 (8B)
    NSArray *_cachedSenders; // +0x40 (8B)
}
@property (nonatomic, copy) NSString *room;
@property (nonatomic, strong) NSDate *startedAt;
@property (nonatomic, strong) NSDate *updated;
@property (nonatomic) BOOL incomplete;
@property (nonatomic, strong) NSMutableDictionary *users;
@property (nonatomic, strong) NSMutableDictionary *groups;
@property (nonatomic, copy) NSArray *cachedRows;
@property (nonatomic, copy) NSArray *cachedSenders;
@property (nonatomic, readonly, copy) NSArray *rows;
- (id)initWithRoom:(id)arg1; // IMP: 0x29eab4
- (void)markGap; // IMP: 0x29eb44
- (BOOL)consumePayload:(id)arg1; // IMP: 0x29eb4c
- (id)rows; // IMP: 0x2a0428
- (id)mergedGiftsForKeys:(id)arg1; // IMP: 0x2a0574
- (id)senderRowsForRecipient:(id)arg1; // IMP: 0x2a09ac
- (id)rowsForAnchor:(id)arg1; // IMP: 0x2a0f08
- (id)roomSenderRows; // IMP: 0x2a0f58
- (id)giftsForUser:(id)arg1; // IMP: 0x2a0fa8
- (id)startedAt; // IMP: 0x2a13f0
- (void)setStartedAt:(id)arg1; // IMP: 0x2a13f4
- (id)updated; // IMP: 0x2a1410
- (void)setUpdated:(id)arg1; // IMP: 0x2a1414
- (BOOL)incomplete; // IMP: 0x2a1430
- (void)setIncomplete:(BOOL)arg1; // IMP: 0x2a1434
- (id)room; // IMP: 0x2a1438
- (void)setRoom:(id)arg1; // IMP: 0x2a143c
- (id)users; // IMP: 0x2a1440
- (void)setUsers:(id)arg1; // IMP: 0x2a1444
- (id)groups; // IMP: 0x2a1460
- (void)setGroups:(id)arg1; // IMP: 0x2a1464
- (id)cachedRows; // IMP: 0x2a1480
- (void)setCachedRows:(id)arg1; // IMP: 0x2a1484
- (id)cachedSenders; // IMP: 0x2a1488
- (void)setCachedSenders:(id)arg1; // IMP: 0x2a148c
@end

// Binary Class Addr: 0x885200 | Module: DY778/LiveAssistant | Size: 48 bytes
@interface DY778LAPKMonitor : NSObject {
@public
    id /* block */ _changed; // +0x8 (8B)
    NSMutableDictionary *_connections; // +0x10 (8B)
    NSMutableDictionary *_startedAt; // +0x18 (8B)
    NSMutableDictionary *_receivingAt; // +0x20 (8B)
    NSMutableDictionary *_checkedAt; // +0x28 (8B)
}
@property (nonatomic, strong) NSMutableDictionary *connections;
@property (nonatomic, strong) NSMutableDictionary *startedAt;
@property (nonatomic, strong) NSMutableDictionary *receivingAt;
@property (nonatomic, strong) NSMutableDictionary *checkedAt;
@property (nonatomic, copy) id /* block */ changed;
- (id)init; // IMP: 0x2bdf10
- (void)finishRoom:(id)arg1 active:(id)arg2; // IMP: 0x2bdf70
- (void)inspectRoom:(id)arg1; // IMP: 0x2be130
- (void)updateRooms:(id)arg1; // IMP: 0x2be330
- (void)refresh; // IMP: 0x2be824
- (void)stop; // IMP: 0x2be84c
- (void)dealloc; // IMP: 0x2be940
- (id /* block */)changed; // IMP: 0x2be9d4
- (void)setChanged:(id /* block */)arg1; // IMP: 0x2be9d8
- (id)connections; // IMP: 0x2be9dc
- (void)setConnections:(id)arg1; // IMP: 0x2be9e0
- (id)startedAt; // IMP: 0x2be9fc
- (void)setStartedAt:(id)arg1; // IMP: 0x2bea00
- (id)receivingAt; // IMP: 0x2bea1c
- (void)setReceivingAt:(id)arg1; // IMP: 0x2bea20
- (id)checkedAt; // IMP: 0x2bea3c
- (void)setCheckedAt:(id)arg1; // IMP: 0x2bea40
@end

// Binary Class Addr: 0x885250 | Module: DY778/LiveAssistant | Size: 56 bytes
@interface DY778LAStateView : UIView {
@public
    BOOL _loading; // +0x8 (1B)
    UILabel *_titleLabel; // +0x10 (8B)
    UILabel *_detailLabel; // +0x18 (8B)
    UIActivityIndicatorView *_spinner; // +0x20 (8B)
    UIImageView *_icon; // +0x28 (8B)
    UIView *_halo; // +0x30 (8B)
}
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *detailLabel;
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@property (nonatomic, strong) UIImageView *icon;
@property (nonatomic, strong) UIView *halo;
@property (nonatomic) BOOL loading;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x2beafc
- (id)initCompact:(BOOL)arg1; // IMP: 0x2beb38
- (void)setTitle:(id)arg1 detail:(id)arg2 loading:(BOOL)arg3; // IMP: 0x2bf300
- (void)didMoveToWindow; // IMP: 0x2bf43c
- (id)titleLabel; // IMP: 0x2bf4ec
- (void)setTitleLabel:(id)arg1; // IMP: 0x2bf4f8
- (id)detailLabel; // IMP: 0x2bf524
- (void)setDetailLabel:(id)arg1; // IMP: 0x2bf530
- (id)spinner; // IMP: 0x2bf55c
- (void)setSpinner:(id)arg1; // IMP: 0x2bf568
- (id)icon; // IMP: 0x2bf594
- (void)setIcon:(id)arg1; // IMP: 0x2bf5a0
- (id)halo; // IMP: 0x2bf5cc
- (void)setHalo:(id)arg1; // IMP: 0x2bf5d8
- (BOOL)loading; // IMP: 0x2bf604
- (void)setLoading:(BOOL)arg1; // IMP: 0x2bf610
@end

// Binary Class Addr: 0x8852a0 | Module: DY778/LiveAssistant | Size: 32 bytes
@interface DY778LAGroupSurface : UIView {
@public
    NSLayoutConstraint *_topInset; // +0x8 (8B)
    NSLayoutConstraint *_bottomInset; // +0x10 (8B)
    UIView *_divider; // +0x18 (8B)
}
@property (nonatomic, strong) NSLayoutConstraint *topInset;
@property (nonatomic, strong) NSLayoutConstraint *bottomInset;
@property (nonatomic, strong) UIView *divider;
- (id)initIn:(id)arg1; // IMP: 0x2bf9c0
- (void)setGrouped:(BOOL)arg1 last:(BOOL)arg2; // IMP: 0x2bfd5c
- (id)topInset; // IMP: 0x2bfe3c
- (void)setTopInset:(id)arg1; // IMP: 0x2bfe48
- (id)bottomInset; // IMP: 0x2bfe74
- (void)setBottomInset:(id)arg1; // IMP: 0x2bfe80
- (id)divider; // IMP: 0x2bfeac
- (void)setDivider:(id)arg1; // IMP: 0x2bfeb8
@end

// Binary Class Addr: 0x8852f0 | Module: DY778/LiveAssistant | Size: 24 bytes
@interface DY778LAStateCell : UITableViewCell {
@public
    DY778LAStateView *_state; // +0x8 (8B)
    DY778LAGroupSurface *_card; // +0x10 (8B)
}
@property (nonatomic, strong) DY778LAStateView *state;
@property (nonatomic, strong) DY778LAGroupSurface *card;
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x2bff10
- (void)setGrouped:(BOOL)arg1 last:(BOOL)arg2; // IMP: 0x2c00a0
- (void)setTitle:(id)arg1 detail:(id)arg2 loading:(BOOL)arg3; // IMP: 0x2c00dc
- (void)prepareForReuse; // IMP: 0x2c012c
- (id)state; // IMP: 0x2c0180
- (void)setState:(id)arg1; // IMP: 0x2c018c
- (id)card; // IMP: 0x2c01b8
- (void)setCard:(id)arg1; // IMP: 0x2c01c4
@end

// Binary Class Addr: 0x885340 | Module: DY778/LiveAssistant | Size: 40 bytes
@interface DY778LAStatusLabel : UILabel {
@public
    UIEdgeInsets _textInsets; // +0x8 (32B)
}
@property (nonatomic) UIEdgeInsets textInsets;
- (CGSize)intrinsicContentSize; // IMP: 0x2c03d0
- (void)drawTextInRect:(CGRect)arg1; // IMP: 0x2c042c
- (UIEdgeInsets)textInsets; // IMP: 0x2c0480
- (void)setTextInsets:(UIEdgeInsets)arg1; // IMP: 0x2c048c
@end

// Binary Class Addr: 0x885390 | Module: DY778/LiveAssistant | Size: 40 bytes
@interface DY778LAPillButton : UIButton {
@public
    BOOL _roundIcon; // +0x8 (1B)
    UIView *_fill; // +0x10 (8B)
    NSLayoutConstraint *_hitWidth; // +0x18 (8B)
    NSLayoutConstraint *_hitHeight; // +0x20 (8B)
}
@property (nonatomic, strong) UIView *fill;
@property (nonatomic) BOOL roundIcon;
@property (nonatomic, strong) NSLayoutConstraint *hitWidth;
@property (nonatomic, strong) NSLayoutConstraint *hitHeight;
- (void)layoutSubviews; // IMP: 0x2c0498
- (void)setHighlighted:(BOOL)arg1; // IMP: 0x2c0654
- (id)fill; // IMP: 0x2c06b8
- (void)setFill:(id)arg1; // IMP: 0x2c06c4
- (BOOL)roundIcon; // IMP: 0x2c06f0
- (void)setRoundIcon:(BOOL)arg1; // IMP: 0x2c06fc
- (id)hitWidth; // IMP: 0x2c0708
- (void)setHitWidth:(id)arg1; // IMP: 0x2c0714
- (id)hitHeight; // IMP: 0x2c0740
- (void)setHitHeight:(id)arg1; // IMP: 0x2c074c
@end

// Binary Class Addr: 0x8853e0 | Module: DY778/LiveAssistant | Size: 72 bytes
@interface DY778LAOverlay : UIViewController <UINavigationControllerDelegate> {
@public
    BOOL _closing; // +0x8 (1B)
    BOOL _notified; // +0x9 (1B)
    BOOL _dismissalRequested; // +0xa (1B)
    id /* block */ _willClose; // +0x10 (8B)
    id /* block */ _didClose; // +0x18 (8B)
    UINavigationController *_pages; // +0x20 (8B)
    UIWindow *_assistantWindow; // +0x28 (8B)
    DY778LAPanelCanvas *_canvas; // +0x30 (8B)
    NSString *_panelPositionKey; // +0x38 (8B)
    id /* block */ _closeCompletion; // +0x40 (8B)
}
@property (nonatomic, strong) UINavigationController *pages;
@property (nonatomic, strong) UIWindow *assistantWindow;
@property (nonatomic, strong) DY778LAPanelCanvas *canvas;
@property (nonatomic, copy) NSString *panelPositionKey;
@property (nonatomic) BOOL closing;
@property (nonatomic) BOOL notified;
@property (nonatomic) BOOL dismissalRequested;
@property (nonatomic, copy) id /* block */ closeCompletion;
@property (nonatomic, copy) id /* block */ willClose;
@property (nonatomic, copy) id /* block */ didClose;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithPage:(id)arg1; // IMP: 0x2c07a4
- (void)navigationController:(id)arg1 willShowViewController:(id)arg2 animated:(BOOL)arg3; // IMP: 0x2c083c
- (BOOL)showFromController:(id)arg1; // IMP: 0x2c08b4
- (void)viewDidLoad; // IMP: 0x2c0a1c
- (void)dealloc; // IMP: 0x2c0c44
- (void)panelPreferencesChanged:(id)arg1; // IMP: 0x2c0c94
- (void)viewDidLayoutSubviews; // IMP: 0x2c0df0
- (void)exitCard; // IMP: 0x2c0f90
- (BOOL)accessibilityPerformEscape; // IMP: 0x2c0fb0
- (void)endWork; // IMP: 0x2c10d0
- (void)closeAnimated:(BOOL)arg1; // IMP: 0x2c112c
- (void)finishClose; // IMP: 0x2c1134
- (void)performClose; // IMP: 0x2c11b0
- (void)closeAnimated:(BOOL)arg1 completion:(id /* block */)arg2; // IMP: 0x2c12e0
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x2c1368
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x2c13a4
- (void)viewDidDisappear:(BOOL)arg1; // IMP: 0x2c13dc
- (id /* block */)willClose; // IMP: 0x2c142c
- (void)setWillClose:(id /* block */)arg1; // IMP: 0x2c1438
- (id /* block */)didClose; // IMP: 0x2c1444
- (void)setDidClose:(id /* block */)arg1; // IMP: 0x2c1450
- (id)pages; // IMP: 0x2c145c
- (void)setPages:(id)arg1; // IMP: 0x2c1468
- (id)assistantWindow; // IMP: 0x2c1494
- (void)setAssistantWindow:(id)arg1; // IMP: 0x2c14a0
- (id)canvas; // IMP: 0x2c14cc
- (void)setCanvas:(id)arg1; // IMP: 0x2c14d8
- (id)panelPositionKey; // IMP: 0x2c1504
- (void)setPanelPositionKey:(id)arg1; // IMP: 0x2c1510
- (BOOL)closing; // IMP: 0x2c151c
- (void)setClosing:(BOOL)arg1; // IMP: 0x2c1528
- (BOOL)notified; // IMP: 0x2c1534
- (void)setNotified:(BOOL)arg1; // IMP: 0x2c1540
- (BOOL)dismissalRequested; // IMP: 0x2c154c
- (void)setDismissalRequested:(BOOL)arg1; // IMP: 0x2c1558
- (id /* block */)closeCompletion; // IMP: 0x2c1564
- (void)setCloseCompletion:(id /* block */)arg1; // IMP: 0x2c1570
@end

// Binary Class Addr: 0x885430 | Module: DY778/LiveAssistant | Size: 200 bytes
@interface DY778LAPanelCanvas : UIView <UIGestureRecognizerDelegate> {
@public
    id /* block */ _outsideAction; // +0x8 (8B)
    id /* block */ _positionChanged; // +0x10 (8B)
    UIView *_card; // +0x18 (8B)
    UIView *_content; // +0x20 (8B)
    UIView *_handle; // +0x28 (8B)
    UIButton *_outside; // +0x30 (8B)
    UIPanGestureRecognizer *_drag; // +0x38 (8B)
    double _lastScale; // +0x40 (8B)
    CGPoint _normalizedPosition; // +0x48 (16B)
    CGPoint _dragOrigin; // +0x58 (16B)
    CGPoint _dragPosition; // +0x68 (16B)
    CGRect _dragSafe; // +0x78 (32B)
    /* anonymous struct */ void *_style; // +0x98 (48B)
}
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) UIView *content;
@property (nonatomic, strong) UIView *handle;
@property (nonatomic, strong) UIButton *outside;
@property (nonatomic, strong) UIPanGestureRecognizer *drag;
@property (nonatomic) CGPoint dragOrigin;
@property (nonatomic) CGPoint dragPosition;
@property (nonatomic) CGRect dragSafe;
@property (nonatomic) double lastScale;
@property (nonatomic, assign) /* anonymous struct */ void *style;
@property (nonatomic) CGPoint normalizedPosition;
@property (nonatomic, copy) id /* block */ outsideAction;
@property (nonatomic, copy) id /* block */ positionChanged;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithContent:(id)arg1; // IMP: 0x27a134
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x27a368
- (void)setStyle:(/* anonymous struct */ void *)arg1; // IMP: 0x27a3d0
- (void)setNormalizedPosition:(CGPoint)arg1; // IMP: 0x27a44c
- (CGRect)safeBounds; // IMP: 0x27a490
- (void)layoutSubviews; // IMP: 0x27a4d4
- (void)outsideTapped; // IMP: 0x27aa04
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x27aa50
- (void)dragPanel:(id)arg1; // IMP: 0x27ab84
- (/* anonymous struct */ void *)style; // IMP: 0x27ad3c
- (CGPoint)normalizedPosition; // IMP: 0x27ad58
- (id /* block */)outsideAction; // IMP: 0x27ad64
- (void)setOutsideAction:(id /* block */)arg1; // IMP: 0x27ad70
- (id /* block */)positionChanged; // IMP: 0x27ad7c
- (void)setPositionChanged:(id /* block */)arg1; // IMP: 0x27ad88
- (id)card; // IMP: 0x27ad94
- (void)setCard:(id)arg1; // IMP: 0x27ada0
- (id)content; // IMP: 0x27adcc
- (void)setContent:(id)arg1; // IMP: 0x27add8
- (id)handle; // IMP: 0x27ae04
- (void)setHandle:(id)arg1; // IMP: 0x27ae10
- (id)outside; // IMP: 0x27ae3c
- (void)setOutside:(id)arg1; // IMP: 0x27ae48
- (id)drag; // IMP: 0x27ae74
- (void)setDrag:(id)arg1; // IMP: 0x27ae80
- (CGPoint)dragOrigin; // IMP: 0x27aeac
- (void)setDragOrigin:(CGPoint)arg1; // IMP: 0x27aeb8
- (CGPoint)dragPosition; // IMP: 0x27aec4
- (void)setDragPosition:(CGPoint)arg1; // IMP: 0x27aed0
- (CGRect)dragSafe; // IMP: 0x27aedc
- (void)setDragSafe:(CGRect)arg1; // IMP: 0x27aee8
- (double)lastScale; // IMP: 0x27aef4
- (void)setLastScale:(double)arg1; // IMP: 0x27af00
@end

// Binary Class Addr: 0x885458 | Module: DY778/LiveAssistant | Size: 56 bytes
@interface DY778LAJumpPrompt : UIView {
@public
    id /* block */ _confirm; // +0x8 (8B)
    id /* block */ _cancel; // +0x10 (8B)
    UILabel *_message; // +0x18 (8B)
    UIButton *_jump; // +0x20 (8B)
    UIView *_card; // +0x28 (8B)
    UIActivityIndicatorView *_spinner; // +0x30 (8B)
}
@property (nonatomic, strong) UILabel *message;
@property (nonatomic, strong) UIButton *jump;
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@property (nonatomic, copy) id /* block */ confirm;
@property (nonatomic, copy) id /* block */ cancel;
- (id)initWithAnchor:(id)arg1; // IMP: 0x2c15dc
- (void)showIn:(id)arg1; // IMP: 0x2c1f3c
- (void)setMessage:(id)arg1 canJump:(BOOL)arg2; // IMP: 0x2c2014
- (void)tapCancel; // IMP: 0x2c211c
- (void)tapJump; // IMP: 0x2c2168
- (BOOL)accessibilityPerformEscape; // IMP: 0x2c21d4
- (id /* block */)confirm; // IMP: 0x2c21ec
- (void)setConfirm:(id /* block */)arg1; // IMP: 0x2c21f8
- (id /* block */)cancel; // IMP: 0x2c2204
- (void)setCancel:(id /* block */)arg1; // IMP: 0x2c2210
- (id)message; // IMP: 0x2c221c
- (void)setMessage:(id)arg1; // IMP: 0x2c2228
- (id)jump; // IMP: 0x2c2254
- (void)setJump:(id)arg1; // IMP: 0x2c2260
- (id)card; // IMP: 0x2c228c
- (void)setCard:(id)arg1; // IMP: 0x2c2298
- (id)spinner; // IMP: 0x2c22c4
- (void)setSpinner:(id)arg1; // IMP: 0x2c22d0
@end

// Binary Class Addr: 0x8854f8 | Module: DY778/LiveAssistant | Size: 32 bytes
@interface DY778LABand : UITableViewHeaderFooterView {
@public
    UILabel *_title; // +0x8 (8B)
    UILabel *_badge; // +0x10 (8B)
    id /* block */ _toggle; // +0x18 (8B)
}
@property (nonatomic, strong) UILabel *title;
@property (nonatomic, strong) UILabel *badge;
@property (nonatomic, copy) id /* block */ toggle;
- (void)togglePressed; // IMP: 0x2c3654
- (BOOL)accessibilityActivate; // IMP: 0x2c36a0
- (id)title; // IMP: 0x2c36ec
- (void)setTitle:(id)arg1; // IMP: 0x2c36f8
- (id)badge; // IMP: 0x2c3724
- (void)setBadge:(id)arg1; // IMP: 0x2c3730
- (id /* block */)toggle; // IMP: 0x2c375c
- (void)setToggle:(id /* block */)arg1; // IMP: 0x2c3768
@end

// Binary Class Addr: 0x885520 | Module: DY778/LiveAssistant | Size: 8 bytes
@interface DY778LATag : UILabel {
@public
}
- (CGSize)intrinsicContentSize; // IMP: 0x2c37a0
- (void)drawTextInRect:(CGRect)arg1; // IMP: 0x2c37d0
- (void)layoutSubviews; // IMP: 0x2c3808
@end

// Binary Class Addr: 0x885570 | Module: DY778/LiveAssistant | Size: 40 bytes
@interface DY778LAMetric : UIStackView {
@public
    BOOL _loading; // +0x8 (1B)
    UILabel *_caption; // +0x10 (8B)
    UILabel *_value; // +0x18 (8B)
    UIActivityIndicatorView *_spinner; // +0x20 (8B)
}
@property (nonatomic, strong) UILabel *caption;
@property (nonatomic, strong) UILabel *value;
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@property (nonatomic) BOOL loading;
- (id)initWithTitle:(id)arg1 tint:(id)arg2; // IMP: 0x2c3858
- (void)layoutSubviews; // IMP: 0x2c3bf4
- (void)setDisplay:(id)arg1 loading:(BOOL)arg2; // IMP: 0x2c3c40
- (void)didMoveToWindow; // IMP: 0x2c3d84
- (id)caption; // IMP: 0x2c3e78
- (void)setCaption:(id)arg1; // IMP: 0x2c3e84
- (id)value; // IMP: 0x2c3eb0
- (void)setValue:(id)arg1; // IMP: 0x2c3ebc
- (id)spinner; // IMP: 0x2c3ee8
- (void)setSpinner:(id)arg1; // IMP: 0x2c3ef4
- (BOOL)loading; // IMP: 0x2c3f20
- (void)setLoading:(BOOL)arg1; // IMP: 0x2c3f2c
@end

// Binary Class Addr: 0x8855e8 | Module: DY778/LiveAssistant | Size: 16 bytes
@interface DY778LAIdentity : UIStackView {
@public
    id /* block */ _activate; // +0x8 (8B)
}
@property (nonatomic, copy) id /* block */ activate;
- (BOOL)accessibilityActivate; // IMP: 0x2c3fcc
- (id /* block */)activate; // IMP: 0x2c4018
- (void)setActivate:(id /* block */)arg1; // IMP: 0x2c4024
@end

// Binary Class Addr: 0x885610 | Module: DY778/LiveAssistant | Size: 136 bytes
@interface DY778LAAnchorCell : UITableViewCell <UIGestureRecognizerDelegate> {
@public
    BOOL _boundCurrent; // +0x8 (1B)
    BOOL _boundRankLoading; // +0x9 (1B)
    BOOL _boundRoomLoading; // +0xa (1B)
    id /* block */ _openPK; // +0x10 (8B)
    id /* block */ _openRoom; // +0x18 (8B)
    NSString *_rowKey; // +0x20 (8B)
    NSDictionary *_boundRow; // +0x28 (8B)
    NSDictionary *_boundDisplayPreferences; // +0x30 (8B)
    UILabel *_rank; // +0x38 (8B)
    UILabel *_name; // +0x40 (8B)
    UILabel *_detail; // +0x48 (8B)
    UIImageView *_avatar; // +0x50 (8B)
    UIButton *_pk; // +0x58 (8B)
    NSArray *_metrics; // +0x60 (8B)
    UIStackView *_metricTop; // +0x68 (8B)
    UIStackView *_metricBottom; // +0x70 (8B)
    UIStackView *_metricClub; // +0x78 (8B)
    DY778LAIdentity *_identity; // +0x80 (8B)
}
@property (nonatomic, copy) NSString *rowKey;
@property (nonatomic, strong) NSDictionary *boundRow;
@property (nonatomic, copy) NSDictionary *boundDisplayPreferences;
@property (nonatomic) BOOL boundCurrent;
@property (nonatomic) BOOL boundRankLoading;
@property (nonatomic) BOOL boundRoomLoading;
@property (nonatomic, strong) UILabel *rank;
@property (nonatomic, strong) UILabel *name;
@property (nonatomic, strong) UILabel *detail;
@property (nonatomic, strong) UIImageView *avatar;
@property (nonatomic, strong) UIButton *pk;
@property (nonatomic, strong) NSArray *metrics;
@property (nonatomic, strong) UIStackView *metricTop;
@property (nonatomic, strong) UIStackView *metricBottom;
@property (nonatomic, strong) UIStackView *metricClub;
@property (nonatomic, strong) DY778LAIdentity *identity;
@property (nonatomic, copy) id /* block */ openPK;
@property (nonatomic, copy) id /* block */ openRoom;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x2c403c
- (void)adaptMetrics; // IMP: 0x2c4830
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x2c4968
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x2c4998
- (void)tapPK; // IMP: 0x2c4a3c
- (void)tapRoom; // IMP: 0x2c4acc
- (void)prepareForReuse; // IMP: 0x2c4b18
- (void)bind:(id)arg1 current:(BOOL)arg2 rankLoading:(BOOL)arg3 roomLoading:(BOOL)arg4; // IMP: 0x2c4b80
- (id /* block */)openPK; // IMP: 0x2c63d0
- (void)setOpenPK:(id /* block */)arg1; // IMP: 0x2c63dc
- (id /* block */)openRoom; // IMP: 0x2c63e8
- (void)setOpenRoom:(id /* block */)arg1; // IMP: 0x2c63f4
- (id)rowKey; // IMP: 0x2c6400
- (void)setRowKey:(id)arg1; // IMP: 0x2c640c
- (id)boundRow; // IMP: 0x2c6418
- (void)setBoundRow:(id)arg1; // IMP: 0x2c6424
- (id)boundDisplayPreferences; // IMP: 0x2c6450
- (void)setBoundDisplayPreferences:(id)arg1; // IMP: 0x2c645c
- (BOOL)boundCurrent; // IMP: 0x2c6468
- (void)setBoundCurrent:(BOOL)arg1; // IMP: 0x2c6474
- (BOOL)boundRankLoading; // IMP: 0x2c6480
- (void)setBoundRankLoading:(BOOL)arg1; // IMP: 0x2c648c
- (BOOL)boundRoomLoading; // IMP: 0x2c6498
- (void)setBoundRoomLoading:(BOOL)arg1; // IMP: 0x2c64a4
- (id)rank; // IMP: 0x2c64b0
- (void)setRank:(id)arg1; // IMP: 0x2c64bc
- (id)name; // IMP: 0x2c64e8
- (void)setName:(id)arg1; // IMP: 0x2c64f4
- (id)detail; // IMP: 0x2c6520
- (void)setDetail:(id)arg1; // IMP: 0x2c652c
- (id)avatar; // IMP: 0x2c6558
- (void)setAvatar:(id)arg1; // IMP: 0x2c6564
- (id)pk; // IMP: 0x2c6590
- (void)setPk:(id)arg1; // IMP: 0x2c659c
- (id)metrics; // IMP: 0x2c65c8
- (void)setMetrics:(id)arg1; // IMP: 0x2c65d4
- (id)metricTop; // IMP: 0x2c6600
- (void)setMetricTop:(id)arg1; // IMP: 0x2c660c
- (id)metricBottom; // IMP: 0x2c6638
- (void)setMetricBottom:(id)arg1; // IMP: 0x2c6644
- (id)metricClub; // IMP: 0x2c6670
- (void)setMetricClub:(id)arg1; // IMP: 0x2c667c
- (id)identity; // IMP: 0x2c66a8
- (void)setIdentity:(id)arg1; // IMP: 0x2c66b4
@end

// Binary Class Addr: 0x885660 | Module: DY778/LiveAssistant | Size: 8 bytes
@interface DY778LAValuePill : UIView {
@public
}
- (void)layoutSubviews; // IMP: 0x2c6b68
@end

// Binary Class Addr: 0x885700 | Module: DY778/LiveAssistant | Size: 56 bytes
@interface DY778LAPKScoreRow : UIView {
@public
    UILabel *_rank; // +0x8 (8B)
    UILabel *_name; // +0x10 (8B)
    UILabel *_value; // +0x18 (8B)
    UIImageView *_avatar; // +0x20 (8B)
    UIView *_valuePill; // +0x28 (8B)
    NSString *_uid; // +0x30 (8B)
}
@property (nonatomic, strong) UILabel *rank;
@property (nonatomic, strong) UILabel *name;
@property (nonatomic, strong) UILabel *value;
@property (nonatomic, strong) UIImageView *avatar;
@property (nonatomic, strong) UIView *valuePill;
@property (nonatomic, copy) NSString *uid;
- (id)initWithTeam:(BOOL)arg1; // IMP: 0x2c7cb4
- (void)layoutSubviews; // IMP: 0x2c7fe0
- (id)rank; // IMP: 0x2c8064
- (void)setRank:(id)arg1; // IMP: 0x2c8070
- (id)name; // IMP: 0x2c809c
- (void)setName:(id)arg1; // IMP: 0x2c80a8
- (id)value; // IMP: 0x2c80d4
- (void)setValue:(id)arg1; // IMP: 0x2c80e0
- (id)avatar; // IMP: 0x2c810c
- (void)setAvatar:(id)arg1; // IMP: 0x2c8118
- (id)valuePill; // IMP: 0x2c8144
- (void)setValuePill:(id)arg1; // IMP: 0x2c8150
- (id)uid; // IMP: 0x2c817c
- (void)setUid:(id)arg1; // IMP: 0x2c8188
@end

// Binary Class Addr: 0x885750 | Module: DY778/LiveAssistant | Size: 72 bytes
@interface DY778LAPKScoreView : UIView {
@public
    UIStackView *_stack; // +0x8 (8B)
    UILabel *_titleLabel; // +0x10 (8B)
    UILabel *_gapLabel; // +0x18 (8B)
    DY778LAValuePill *_gapPill; // +0x20 (8B)
    UIStackView *_titleLine; // +0x28 (8B)
    NSMutableDictionary *_rowViews; // +0x30 (8B)
    NSArray *_shape; // +0x38 (8B)
    NSArray *_seatOrder; // +0x40 (8B)
}
@property (nonatomic, strong) UIStackView *stack;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *gapLabel;
@property (nonatomic, strong) DY778LAValuePill *gapPill;
@property (nonatomic, strong) UIStackView *titleLine;
@property (nonatomic, strong) NSMutableDictionary *rowViews;
@property (nonatomic, copy) NSArray *shape;
@property (nonatomic, copy) NSArray *seatOrder;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x2c81cc
- (void)bindSeats:(id)arg1 teamScores:(id)arg2 anchor:(id)arg3 profiles:(id)arg4 finished:(BOOL)arg5 settled:(BOOL)arg6; // IMP: 0x2c8460
- (id)stack; // IMP: 0x2c9208
- (void)setStack:(id)arg1; // IMP: 0x2c9214
- (id)titleLabel; // IMP: 0x2c9240
- (void)setTitleLabel:(id)arg1; // IMP: 0x2c924c
- (id)gapLabel; // IMP: 0x2c9278
- (void)setGapLabel:(id)arg1; // IMP: 0x2c9284
- (id)gapPill; // IMP: 0x2c92b0
- (void)setGapPill:(id)arg1; // IMP: 0x2c92bc
- (id)titleLine; // IMP: 0x2c92e8
- (void)setTitleLine:(id)arg1; // IMP: 0x2c92f4
- (id)rowViews; // IMP: 0x2c9320
- (void)setRowViews:(id)arg1; // IMP: 0x2c932c
- (id)shape; // IMP: 0x2c9358
- (void)setShape:(id)arg1; // IMP: 0x2c9364
- (id)seatOrder; // IMP: 0x2c9370
- (void)setSeatOrder:(id)arg1; // IMP: 0x2c937c
@end

// Binary Class Addr: 0x8857c8 | Module: DY778/LiveUI | Size: 56 bytes
@interface DY778LiveAppearancePreview : UIView {
@public
    UIView *_group; // +0x8 (8B)
    DY778LiveCapsule *_viewers; // +0x10 (8B)
    DY778LiveCapsule *_duration; // +0x18 (8B)
    /* anonymous struct */ void *_appearance; // +0x20 (24B)
}
@property (nonatomic, assign) /* anonymous struct */ void *appearance;
@property (nonatomic, strong) UIView *group;
@property (nonatomic, strong) DY778LiveCapsule *viewers;
@property (nonatomic, strong) DY778LiveCapsule *duration;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x2c9b04
- (void)setAppearance:(/* anonymous struct */ void *)arg1; // IMP: 0x2c9c54
- (void)layoutSubviews; // IMP: 0x2c9cb0
- (/* anonymous struct */ void *)appearance; // IMP: 0x2c9e1c
- (id)group; // IMP: 0x2c9e38
- (void)setGroup:(id)arg1; // IMP: 0x2c9e44
- (id)viewers; // IMP: 0x2c9e70
- (void)setViewers:(id)arg1; // IMP: 0x2c9e7c
- (id)duration; // IMP: 0x2c9ea8
- (void)setDuration:(id)arg1; // IMP: 0x2c9eb4
@end

// Binary Class Addr: 0x885818 | Module: DY778/LiveUI | Size: 56 bytes
@interface DY778LiveAppearanceEditor : UITableViewController {
@public
    DY778LiveAppearanceDraft *_draft; // +0x8 (8B)
    DY778LiveAppearancePreview *_preview; // +0x10 (8B)
    UISegmentedControl *_alignmentControl; // +0x18 (8B)
    UISegmentedControl *_orderControl; // +0x20 (8B)
    UISlider *_scaleControl; // +0x28 (8B)
    UILabel *_scaleLabel; // +0x30 (8B)
}
@property (nonatomic, strong) DY778LiveAppearanceDraft *draft;
@property (nonatomic, strong) DY778LiveAppearancePreview *preview;
@property (nonatomic, strong) UISegmentedControl *alignmentControl;
@property (nonatomic, strong) UISegmentedControl *orderControl;
@property (nonatomic, strong) UISlider *scaleControl;
@property (nonatomic, strong) UILabel *scaleLabel;
- (id)init; // IMP: 0x2ca38c
- (void)viewDidLoad; // IMP: 0x2ca424
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x2ca830
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x2ca864
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x2ca868
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x2ca878
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x2ca888
- (double)tableView:(id)arg1 heightForRowAtIndexPath:(id)arg2; // IMP: 0x2ca8ac
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x2ca8d4
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x2cb000
- (void)refreshPreview; // IMP: 0x2cb074
- (void)changeAppearance:(id)arg1; // IMP: 0x2cb1fc
- (void)saveEditing; // IMP: 0x2cb2fc
- (void)viewDidDisappear:(BOOL)arg1; // IMP: 0x2cb3f4
- (id)draft; // IMP: 0x2cb468
- (void)setDraft:(id)arg1; // IMP: 0x2cb474
- (id)preview; // IMP: 0x2cb4a0
- (void)setPreview:(id)arg1; // IMP: 0x2cb4ac
- (id)alignmentControl; // IMP: 0x2cb4d8
- (void)setAlignmentControl:(id)arg1; // IMP: 0x2cb4e4
- (id)orderControl; // IMP: 0x2cb510
- (void)setOrderControl:(id)arg1; // IMP: 0x2cb51c
- (id)scaleControl; // IMP: 0x2cb548
- (void)setScaleControl:(id)arg1; // IMP: 0x2cb554
- (id)scaleLabel; // IMP: 0x2cb580
- (void)setScaleLabel:(id)arg1; // IMP: 0x2cb58c
@end

// Binary Class Addr: 0x885868 | Module: DY778/LiveUI | Size: 33 bytes
@interface DY778LiveAppearanceDraft : NSObject {
@public
    /* anonymous struct */ void *_appearance; // +0x8 (24B)
    BOOL _finished; // +0x20 (1B)
}
@property (nonatomic, assign) /* anonymous struct */ void *appearance;
@property (nonatomic, readonly, getter=isFinished) BOOL finished;
- (id)init; // IMP: 0x2cb5f0
- (id)initWithStoredValue:(id)arg1; // IMP: 0x2cb5f8
- (/* anonymous struct */ void *)appearance; // IMP: 0x2cb660
- (void)setAppearance:(/* anonymous struct */ void *)arg1; // IMP: 0x2cb670
- (BOOL)isFinished; // IMP: 0x2cb6c4
- (id)commit; // IMP: 0x2cb6cc
- (void)cancel; // IMP: 0x2cb7e0
@end

// Binary Class Addr: 0x8858e0 | Module: DY778/LiveUI | Size: 56 bytes
@interface DY778LiveEntryRecord : NSObject {
@public
    BOOL _requestedHidden; // +0x8 (1B)
    BOOL _synthetic; // +0x9 (1B)
    UIControl *_control; // +0x10 (8B)
    NSString *_identifier; // +0x18 (8B)
    NSString *_title; // +0x20 (8B)
    NSString *_detail; // +0x28 (8B)
    UIImage *_icon; // +0x30 (8B)
}
@property (nonatomic, weak) UIControl *control;
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *detail;
@property (nonatomic, strong) UIImage *icon;
@property (nonatomic) BOOL requestedHidden;
@property (nonatomic) BOOL synthetic;
- (id)control; // IMP: 0x2cc6bc
- (void)setControl:(id)arg1; // IMP: 0x2cc6d0
- (id)identifier; // IMP: 0x2cc6d4
- (void)setIdentifier:(id)arg1; // IMP: 0x2cc6d8
- (id)title; // IMP: 0x2cc6dc
- (void)setTitle:(id)arg1; // IMP: 0x2cc6e0
- (id)detail; // IMP: 0x2cc6e4
- (void)setDetail:(id)arg1; // IMP: 0x2cc6e8
- (id)icon; // IMP: 0x2cc6ec
- (void)setIcon:(id)arg1; // IMP: 0x2cc6f0
- (BOOL)requestedHidden; // IMP: 0x2cc70c
- (void)setRequestedHidden:(BOOL)arg1; // IMP: 0x2cc710
- (BOOL)synthetic; // IMP: 0x2cc714
- (void)setSynthetic:(BOOL)arg1; // IMP: 0x2cc718
@end

// Binary Class Addr: 0x885908 | Module: DY778/LiveUI | Size: 40 bytes
@interface DY778LiveEntryTile : UIControl {
@public
    DY778LiveEntryRecord *_record; // +0x8 (8B)
    UIImageView *_symbol; // +0x10 (8B)
    UILabel *_nameLabel; // +0x18 (8B)
    UILabel *_statusLabel; // +0x20 (8B)
}
@property (nonatomic, strong) DY778LiveEntryRecord *record;
@property (nonatomic, strong) UIImageView *symbol;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UILabel *statusLabel;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x2cc744
- (void)refresh; // IMP: 0x2cc9a8
- (void)layoutSubviews; // IMP: 0x2ccbe8
- (id)record; // IMP: 0x2ccdfc
- (void)setRecord:(id)arg1; // IMP: 0x2cce08
- (id)symbol; // IMP: 0x2cce34
- (void)setSymbol:(id)arg1; // IMP: 0x2cce40
- (id)nameLabel; // IMP: 0x2cce6c
- (void)setNameLabel:(id)arg1; // IMP: 0x2cce78
- (id)statusLabel; // IMP: 0x2ccea4
- (void)setStatusLabel:(id)arg1; // IMP: 0x2cceb0
@end

// Binary Class Addr: 0x885958 | Module: DY778/LiveUI | Size: 136 bytes
@interface DY778LiveEntryCollection : NSObject {
@public
    BOOL _queued; // +0x8 (1B)
    UIViewController *_host; // +0x10 (8B)
    UIView *_root; // +0x18 (8B)
    NSString *_roomID; // +0x20 (8B)
    DY778LiveFloatingButton *_button; // +0x28 (8B)
    UIView *_menu; // +0x30 (8B)
    UIView *_panel; // +0x38 (8B)
    UIScrollView *_scroll; // +0x40 (8B)
    NSArray *_tiles; // +0x48 (8B)
    NSArray *_visibleEntries; // +0x50 (8B)
    DY778LiveEntryRecord *_cardIdentityRecord; // +0x58 (8B)
    DY778LiveEntryRecord *_clockRecord; // +0x60 (8B)
    CGRect _menuBounds; // +0x68 (32B)
}
@property (nonatomic, weak) UIViewController *host;
@property (nonatomic, weak) UIView *root;
@property (nonatomic, copy) NSString *roomID;
@property (nonatomic, strong) DY778LiveFloatingButton *button;
@property (nonatomic, strong) UIView *menu;
@property (nonatomic, strong) UIView *panel;
@property (nonatomic, strong) UIScrollView *scroll;
@property (nonatomic, strong) NSArray *tiles;
@property (nonatomic, strong) NSArray *visibleEntries;
@property (nonatomic, strong) DY778LiveEntryRecord *cardIdentityRecord;
@property (nonatomic, strong) DY778LiveEntryRecord *clockRecord;
@property (nonatomic) BOOL queued;
@property (nonatomic) CGRect menuBounds;
- (void)dealloc; // IMP: 0x2cdc84
- (void)queueRefresh; // IMP: 0x2cdce4
- (id)availableEntries; // IMP: 0x2cdd38
- (BOOL)active; // IMP: 0x2ce148
- (void)refresh; // IMP: 0x2ce248
- (double)tileHeight; // IMP: 0x2ce9cc
- (void)layoutTiles; // IMP: 0x2cea8c
- (void)close; // IMP: 0x2cebb0
- (void)toggle; // IMP: 0x2cec54
- (void)selectEntry:(id)arg1; // IMP: 0x2cf37c
- (id)host; // IMP: 0x2cf5d4
- (void)setHost:(id)arg1; // IMP: 0x2cf5e8
- (id)root; // IMP: 0x2cf5ec
- (void)setRoot:(id)arg1; // IMP: 0x2cf600
- (id)roomID; // IMP: 0x2cf604
- (void)setRoomID:(id)arg1; // IMP: 0x2cf608
- (id)button; // IMP: 0x2cf60c
- (void)setButton:(id)arg1; // IMP: 0x2cf610
- (id)menu; // IMP: 0x2cf62c
- (void)setMenu:(id)arg1; // IMP: 0x2cf630
- (id)panel; // IMP: 0x2cf64c
- (void)setPanel:(id)arg1; // IMP: 0x2cf650
- (id)scroll; // IMP: 0x2cf66c
- (void)setScroll:(id)arg1; // IMP: 0x2cf670
- (id)tiles; // IMP: 0x2cf68c
- (void)setTiles:(id)arg1; // IMP: 0x2cf690
- (id)visibleEntries; // IMP: 0x2cf6ac
- (void)setVisibleEntries:(id)arg1; // IMP: 0x2cf6b0
- (id)cardIdentityRecord; // IMP: 0x2cf6cc
- (void)setCardIdentityRecord:(id)arg1; // IMP: 0x2cf6d0
- (id)clockRecord; // IMP: 0x2cf6ec
- (void)setClockRecord:(id)arg1; // IMP: 0x2cf6f0
- (BOOL)queued; // IMP: 0x2cf70c
- (void)setQueued:(BOOL)arg1; // IMP: 0x2cf710
- (CGRect)menuBounds; // IMP: 0x2cf714
- (void)setMenuBounds:(CGRect)arg1; // IMP: 0x2cf720
@end

// Binary Class Addr: 0x8859d0 | Module: DY778/Core | Size: 16 bytes
@interface DY778EntryIconPicker : NSObject <PHPickerViewControllerDelegate, UIDocumentPickerDelegate> {
@public
    id /* block */ _completion; // +0x8 (8B)
}
@property (nonatomic, copy) id /* block */ completion;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)picker:(id)arg1 didFinishPicking:(id)arg2; // IMP: 0x2cfb78
- (void)documentPickerWasCancelled:(id)arg1; // IMP: 0x2cfc24
- (void)documentPicker:(id)arg1 didPickDocumentsAtURLs:(id)arg2; // IMP: 0x2cfc60
- (id /* block */)completion; // IMP: 0x2cfd00
- (void)setCompletion:(id /* block */)arg1; // IMP: 0x2cfd04
@end

// Binary Class Addr: 0x8859f8 | Module: DY778/LiveUI | Size: 8 bytes
@interface DY778LiveEntryImageView : UIImageView {
@public
}
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x2d0d0c
- (void)pauseAnimation:(id)arg1; // IMP: 0x2d0dcc
- (void)resumeAnimation:(id)arg1; // IMP: 0x2d0df8
- (void)didMoveToWindow; // IMP: 0x2d0dfc
- (void)setHidden:(BOOL)arg1; // IMP: 0x2d0e30
- (void)setImage:(id)arg1; // IMP: 0x2d0e64
- (void)refreshPlayback; // IMP: 0x2d0ee0
@end

// Binary Class Addr: 0x885a70 | Module: DY778/LiveUI | Size: 24 bytes
@interface DY778LiveEntryDockMemory : NSObject {
@public
    BOOL _idle; // +0x8 (1B)
    NSUInteger _activity; // +0x10 (8B)
}
@property (nonatomic) BOOL idle;
@property (nonatomic) NSUInteger activity;
- (BOOL)idle; // IMP: 0x2d1fa8
- (void)setIdle:(BOOL)arg1; // IMP: 0x2d1fac
- (NSUInteger)activity; // IMP: 0x2d1fb0
- (void)setActivity:(NSUInteger)arg1; // IMP: 0x2d1fb4
@end

// Binary Class Addr: 0x885ac0 | Module: DY778/LiveUI | Size: 120 bytes
@interface DY778LiveEntryDock : NSObject {
@public
    BOOL _placed; // +0x8 (1B)
    BOOL _pending; // +0x9 (1B)
    BOOL _touching; // +0xa (1B)
    BOOL _interacting; // +0xb (1B)
    UIControl *_entry; // +0x10 (8B)
    UIView *_parent; // +0x18 (8B)
    DY778LiveEntryDockMemory *_memory; // +0x20 (8B)
    NSString *_identifier; // +0x28 (8B)
    NSUInteger _generation; // +0x30 (8B)
    CGRect _parentBounds; // +0x38 (32B)
    CGRect _restingFrame; // +0x58 (32B)
}
@property (nonatomic, weak) UIControl *entry;
@property (nonatomic, weak) UIView *parent;
@property (nonatomic) CGRect parentBounds;
@property (nonatomic) CGRect restingFrame;
@property (nonatomic) BOOL placed;
@property (nonatomic, strong) DY778LiveEntryDockMemory *memory;
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic) BOOL pending;
@property (nonatomic) BOOL touching;
@property (nonatomic) BOOL interacting;
@property (nonatomic) NSUInteger generation;
- (BOOL)visible; // IMP: 0x2d1fb8
- (void)cancel; // IMP: 0x2d20bc
- (CGRect)displayFrame; // IMP: 0x2d20e0
- (void)applyAnimated:(BOOL)arg1; // IMP: 0x2d223c
- (void)schedule; // IMP: 0x2d2460
- (void)refresh; // IMP: 0x2d2544
- (void)touchDown; // IMP: 0x2d25a4
- (void)touchEnded; // IMP: 0x2d261c
- (void)touchCancelled; // IMP: 0x2d2698
- (id)entry; // IMP: 0x2d26d8
- (void)setEntry:(id)arg1; // IMP: 0x2d26ec
- (id)parent; // IMP: 0x2d26f0
- (void)setParent:(id)arg1; // IMP: 0x2d2704
- (CGRect)parentBounds; // IMP: 0x2d2708
- (void)setParentBounds:(CGRect)arg1; // IMP: 0x2d270c
- (CGRect)restingFrame; // IMP: 0x2d2710
- (void)setRestingFrame:(CGRect)arg1; // IMP: 0x2d2714
- (BOOL)placed; // IMP: 0x2d2718
- (void)setPlaced:(BOOL)arg1; // IMP: 0x2d271c
- (id)memory; // IMP: 0x2d2720
- (void)setMemory:(id)arg1; // IMP: 0x2d2724
- (id)identifier; // IMP: 0x2d2740
- (void)setIdentifier:(id)arg1; // IMP: 0x2d2744
- (BOOL)pending; // IMP: 0x2d2748
- (void)setPending:(BOOL)arg1; // IMP: 0x2d274c
- (BOOL)touching; // IMP: 0x2d2750
- (void)setTouching:(BOOL)arg1; // IMP: 0x2d2754
- (BOOL)interacting; // IMP: 0x2d2758
- (void)setInteracting:(BOOL)arg1; // IMP: 0x2d275c
- (NSUInteger)generation; // IMP: 0x2d2760
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x2d2764
@end

// Binary Class Addr: 0x885b38 | Module: DY778/Core | Size: 104 bytes
@interface DY778CredentialPage : UIViewController <WKNavigationDelegate, WKHTTPCookieStoreObserver> {
@public
    BOOL _visible; // +0x8 (1B)
    BOOL _closed; // +0x9 (1B)
    BOOL _reading; // +0xa (1B)
    BOOL _dirty; // +0xb (1B)
    BOOL _saving; // +0xc (1B)
    BOOL _started; // +0xd (1B)
    WKWebView *_web; // +0x10 (8B)
    NSURL *_startURL; // +0x18 (8B)
    NSString *_instructions; // +0x20 (8B)
    NSString *_resultTitle; // +0x28 (8B)
    NSString *_resultDetail; // +0x30 (8B)
    NSString *_savedMessage; // +0x38 (8B)
    NSString *_browserUserAgent; // +0x40 (8B)
    UILabel *_status; // +0x48 (8B)
    DY778CredentialCard *_card; // +0x50 (8B)
    id _candidateID; // +0x58 (8B)
    NSUInteger _epoch; // +0x60 (8B)
}
@property (nonatomic, strong) WKWebView *web;
@property (nonatomic, strong) UILabel *status;
@property (nonatomic, strong) DY778CredentialCard *card;
@property (nonatomic, copy) id candidateID;
@property (nonatomic) BOOL visible;
@property (nonatomic) BOOL closed;
@property (nonatomic) BOOL reading;
@property (nonatomic) BOOL dirty;
@property (nonatomic) BOOL saving;
@property (nonatomic) BOOL started;
@property (nonatomic) NSUInteger epoch;
@property (nonatomic, copy) NSURL *startURL;
@property (nonatomic, copy) NSString *instructions;
@property (nonatomic, copy) NSString *resultTitle;
@property (nonatomic, copy) NSString *resultDetail;
@property (nonatomic, copy) NSString *savedMessage;
@property (nonatomic, copy) NSString *browserUserAgent;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x21566c
- (BOOL)isCurrent; // IMP: 0x215d60
- (void)dropCard; // IMP: 0x215e6c
- (void)pause; // IMP: 0x215ec4
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x215f08
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x215f48
- (void)dealloc; // IMP: 0x215f84
- (void)readCandidate:(id /* block */)arg1; // IMP: 0x216028
- (BOOL)storeCandidate:(id)arg1; // IMP: 0x216040
- (void)startWebsite; // IMP: 0x216044
- (void)refreshWebsite; // IMP: 0x2160b4
- (void)inspect; // IMP: 0x216130
- (void)save; // IMP: 0x2161ec
- (void)close; // IMP: 0x2162d0
- (void)cookiesDidChange:(id)arg1; // IMP: 0x216410
- (void)webView:(id)arg1 didFinishNavigation:(id)arg2; // IMP: 0x216414
- (void)webView:(id)arg1 didFailProvisionalNavigation:(id)arg2 withError:(id)arg3; // IMP: 0x216418
- (void)webView:(id)arg1 decidePolicyForNavigationAction:(id)arg2 decisionHandler:(id /* block */)arg3; // IMP: 0x216474
- (id)web; // IMP: 0x216678
- (void)setWeb:(id)arg1; // IMP: 0x216684
- (id)startURL; // IMP: 0x2166b0
- (void)setStartURL:(id)arg1; // IMP: 0x2166bc
- (id)instructions; // IMP: 0x2166c8
- (void)setInstructions:(id)arg1; // IMP: 0x2166d4
- (id)resultTitle; // IMP: 0x2166e0
- (void)setResultTitle:(id)arg1; // IMP: 0x2166ec
- (id)resultDetail; // IMP: 0x2166f8
- (void)setResultDetail:(id)arg1; // IMP: 0x216704
- (id)savedMessage; // IMP: 0x216710
- (void)setSavedMessage:(id)arg1; // IMP: 0x21671c
- (id)browserUserAgent; // IMP: 0x216728
- (void)setBrowserUserAgent:(id)arg1; // IMP: 0x216734
- (id)status; // IMP: 0x216740
- (void)setStatus:(id)arg1; // IMP: 0x21674c
- (id)card; // IMP: 0x216778
- (void)setCard:(id)arg1; // IMP: 0x216784
- (id)candidateID; // IMP: 0x2167b0
- (void)setCandidateID:(id)arg1; // IMP: 0x2167bc
- (BOOL)visible; // IMP: 0x2167c8
- (void)setVisible:(BOOL)arg1; // IMP: 0x2167d4
- (BOOL)closed; // IMP: 0x2167e0
- (void)setClosed:(BOOL)arg1; // IMP: 0x2167ec
- (BOOL)reading; // IMP: 0x2167f8
- (void)setReading:(BOOL)arg1; // IMP: 0x216804
- (BOOL)dirty; // IMP: 0x216810
- (void)setDirty:(BOOL)arg1; // IMP: 0x21681c
- (BOOL)saving; // IMP: 0x216828
- (void)setSaving:(BOOL)arg1; // IMP: 0x216834
- (BOOL)started; // IMP: 0x216840
- (void)setStarted:(BOOL)arg1; // IMP: 0x21684c
- (NSUInteger)epoch; // IMP: 0x216858
- (void)setEpoch:(NSUInteger)arg1; // IMP: 0x216864
@end

// Binary Class Addr: 0x885b60 | Module: DY778/Core | Size: 8 bytes
@interface DY778GuestBrowserController : DY778CredentialPage {
@public
}
- (void)readCandidate:(id /* block */)arg1; // IMP: 0x2d73b8
- (BOOL)storeCandidate:(id)arg1; // IMP: 0x2d7480
@end

// Binary Class Addr: 0x885b88 | Module: DY778/Core | Size: 152 bytes
@interface DY778IdentityState : NSObject {
@public
    /* anonymous struct */ void *_transaction; // +0x8 (24B)
    BOOL _usesMessageClient; // +0x20 (1B)
    BOOL _targetGuest; // +0x21 (1B)
    BOOL _entryCaptured; // +0x22 (1B)
    BOOL _riskNotified; // +0x23 (1B)
    BOOL _failureHandled; // +0x24 (1B)
    UIViewController *_owner; // +0x28 (8B)
    NSString *_roomID; // +0x30 (8B)
    NSObject *_identityToken; // +0x38 (8B)
    DY778LiveFloatingButton *_button; // +0x40 (8B)
    NSTimer *_deadlineTimer; // +0x48 (8B)
    id _creator; // +0x50 (8B)
    id _service; // +0x58 (8B)
    id _decoder; // +0x60 (8B)
    id _config; // +0x68 (8B)
    id _receiver; // +0x70 (8B)
    id _previousClient; // +0x78 (8B)
    id _diContext; // +0x80 (8B)
    NSString *_accountID; // +0x88 (8B)
    NSUInteger _accountGeneration; // +0x90 (8B)
}
@property (nonatomic, weak) UIViewController *owner;
@property (nonatomic, copy) NSString *roomID;
@property (nonatomic, strong) NSObject *identityToken;
@property (nonatomic, strong) DY778LiveFloatingButton *button;
@property (nonatomic, strong) NSTimer *deadlineTimer;
@property (nonatomic, strong) id creator;
@property (nonatomic, strong) id service;
@property (nonatomic, strong) id decoder;
@property (nonatomic, strong) id config;
@property (nonatomic, strong) id receiver;
@property (nonatomic, strong) id previousClient;
@property (nonatomic, strong) id diContext;
@property (nonatomic) BOOL usesMessageClient;
@property (nonatomic, copy) NSString *accountID;
@property (nonatomic) NSUInteger accountGeneration;
@property (nonatomic) BOOL targetGuest;
@property (nonatomic) BOOL entryCaptured;
@property (nonatomic) BOOL riskNotified;
@property (nonatomic) BOOL failureHandled;
- (id)init; // IMP: 0x2d8980
- (void)dealloc; // IMP: 0x2d89ec
- (void)overlaysChanged:(id)arg1; // IMP: 0x2d8a9c
- (BOOL)isCurrent; // IMP: 0x2d8b04
- (void)refresh; // IMP: 0x2d8b50
- (void)setConnectionsSuspended:(BOOL)arg1; // IMP: 0x2d9124
- (void)stopConnections; // IMP: 0x2d93f4
- (void)fail:(id)arg1; // IMP: 0x2d94e0
- (void)switchIdentity; // IMP: 0x2d961c
- (void)receivedEntry:(id)arg1 error:(id)arg2 ticket:(NSUInteger)arg3; // IMP: 0x2d9fc0
- (void)invalidate; // IMP: 0x2da514
- (id)owner; // IMP: 0x2da638
- (void)setOwner:(id)arg1; // IMP: 0x2da64c
- (id)roomID; // IMP: 0x2da650
- (void)setRoomID:(id)arg1; // IMP: 0x2da654
- (id)identityToken; // IMP: 0x2da658
- (void)setIdentityToken:(id)arg1; // IMP: 0x2da65c
- (id)button; // IMP: 0x2da678
- (void)setButton:(id)arg1; // IMP: 0x2da67c
- (id)deadlineTimer; // IMP: 0x2da698
- (void)setDeadlineTimer:(id)arg1; // IMP: 0x2da69c
- (id)creator; // IMP: 0x2da6b8
- (void)setCreator:(id)arg1; // IMP: 0x2da6bc
- (id)service; // IMP: 0x2da6d8
- (void)setService:(id)arg1; // IMP: 0x2da6dc
- (id)decoder; // IMP: 0x2da6f8
- (void)setDecoder:(id)arg1; // IMP: 0x2da6fc
- (id)config; // IMP: 0x2da718
- (void)setConfig:(id)arg1; // IMP: 0x2da71c
- (id)receiver; // IMP: 0x2da738
- (void)setReceiver:(id)arg1; // IMP: 0x2da73c
- (id)previousClient; // IMP: 0x2da758
- (void)setPreviousClient:(id)arg1; // IMP: 0x2da75c
- (id)diContext; // IMP: 0x2da778
- (void)setDiContext:(id)arg1; // IMP: 0x2da77c
- (BOOL)usesMessageClient; // IMP: 0x2da798
- (void)setUsesMessageClient:(BOOL)arg1; // IMP: 0x2da7a0
- (id)accountID; // IMP: 0x2da7a8
- (void)setAccountID:(id)arg1; // IMP: 0x2da7ac
- (NSUInteger)accountGeneration; // IMP: 0x2da7b0
- (void)setAccountGeneration:(NSUInteger)arg1; // IMP: 0x2da7b4
- (BOOL)targetGuest; // IMP: 0x2da7b8
- (void)setTargetGuest:(BOOL)arg1; // IMP: 0x2da7c0
- (BOOL)entryCaptured; // IMP: 0x2da7c8
- (void)setEntryCaptured:(BOOL)arg1; // IMP: 0x2da7d0
- (BOOL)riskNotified; // IMP: 0x2da7d8
- (void)setRiskNotified:(BOOL)arg1; // IMP: 0x2da7e0
- (BOOL)failureHandled; // IMP: 0x2da7e8
- (void)setFailureHandled:(BOOL)arg1; // IMP: 0x2da7f0
@end

// Binary Class Addr: 0x885c00 | Module: DY778/Core | Size: 88 bytes
@interface DY778IdentityEntryContext : NSObject {
@public
    BOOL _guest; // +0x8 (1B)
    BOOL _hadState; // +0x9 (1B)
    id _service; // +0x10 (8B)
    DY778IdentityState *_state; // +0x18 (8B)
    id _session; // +0x20 (8B)
    id _requestToken; // +0x28 (8B)
    NSString *_roomID; // +0x30 (8B)
    NSString *_accountID; // +0x38 (8B)
    NSUInteger _accountGeneration; // +0x40 (8B)
    NSUInteger _ticket; // +0x48 (8B)
    NSUInteger _stateGeneration; // +0x50 (8B)
}
@property (nonatomic, weak) id service;
@property (nonatomic, weak) DY778IdentityState *state;
@property (nonatomic, strong) id session;
@property (nonatomic, strong) id requestToken;
@property (nonatomic, copy) NSString *roomID;
@property (nonatomic, copy) NSString *accountID;
@property (nonatomic) NSUInteger accountGeneration;
@property (nonatomic) NSUInteger ticket;
@property (nonatomic) NSUInteger stateGeneration;
@property (nonatomic) BOOL guest;
@property (nonatomic) BOOL hadState;
- (id)service; // IMP: 0x2db5d8
- (void)setService:(id)arg1; // IMP: 0x2db5ec
- (id)state; // IMP: 0x2db5f0
- (void)setState:(id)arg1; // IMP: 0x2db604
- (id)session; // IMP: 0x2db608
- (void)setSession:(id)arg1; // IMP: 0x2db60c
- (id)requestToken; // IMP: 0x2db628
- (void)setRequestToken:(id)arg1; // IMP: 0x2db62c
- (id)roomID; // IMP: 0x2db648
- (void)setRoomID:(id)arg1; // IMP: 0x2db64c
- (id)accountID; // IMP: 0x2db650
- (void)setAccountID:(id)arg1; // IMP: 0x2db654
- (NSUInteger)accountGeneration; // IMP: 0x2db658
- (void)setAccountGeneration:(NSUInteger)arg1; // IMP: 0x2db65c
- (NSUInteger)ticket; // IMP: 0x2db660
- (void)setTicket:(NSUInteger)arg1; // IMP: 0x2db664
- (NSUInteger)stateGeneration; // IMP: 0x2db668
- (void)setStateGeneration:(NSUInteger)arg1; // IMP: 0x2db66c
- (BOOL)guest; // IMP: 0x2db670
- (void)setGuest:(BOOL)arg1; // IMP: 0x2db674
- (BOOL)hadState; // IMP: 0x2db678
- (void)setHadState:(BOOL)arg1; // IMP: 0x2db67c
@end

// Binary Class Addr: 0x885c50 | Module: DY778/Core | Size: 112 bytes
@interface DY778IdentityPresentationEpoch : NSObject {
@public
    BOOL _guest; // +0x8 (1B)
    BOOL _bound; // +0x9 (1B)
    BOOL _retired; // +0xa (1B)
    BOOL _needsRefresh; // +0xb (1B)
    BOOL _profileReloaded; // +0xc (1B)
    BOOL _fansRequested; // +0xd (1B)
    BOOL _vipRequested; // +0xe (1B)
    BOOL _ownerRequested; // +0xf (1B)
    BOOL _ownerLoaded; // +0x10 (1B)
    NSString *_roomID; // +0x18 (8B)
    NSString *_accountID; // +0x20 (8B)
    NSUInteger _accountGeneration; // +0x28 (8B)
    id _owner; // +0x30 (8B)
    id _service; // +0x38 (8B)
    id _roomDI; // +0x40 (8B)
    id _session; // +0x48 (8B)
    id _ownerAPI; // +0x50 (8B)
    NSUInteger _refreshAttempts; // +0x58 (8B)
    double _refreshDeadline; // +0x60 (8B)
    double _nextRefreshAttempt; // +0x68 (8B)
}
@property (nonatomic, copy) NSString *roomID;
@property (nonatomic, copy) NSString *accountID;
@property (nonatomic) NSUInteger accountGeneration;
@property (nonatomic, weak) id owner;
@property (nonatomic, weak) id service;
@property (nonatomic, weak) id roomDI;
@property (nonatomic, strong) id session;
@property (nonatomic) BOOL guest;
@property (nonatomic) BOOL bound;
@property (nonatomic) BOOL retired;
@property (nonatomic) BOOL needsRefresh;
@property (nonatomic) BOOL profileReloaded;
@property (nonatomic) BOOL fansRequested;
@property (nonatomic) BOOL vipRequested;
@property (nonatomic) BOOL ownerRequested;
@property (nonatomic) BOOL ownerLoaded;
@property (nonatomic, strong) id ownerAPI;
@property (nonatomic) NSUInteger refreshAttempts;
@property (nonatomic) double refreshDeadline;
@property (nonatomic) double nextRefreshAttempt;
- (id)roomID; // IMP: 0x2dd4b4
- (void)setRoomID:(id)arg1; // IMP: 0x2dd4b8
- (id)accountID; // IMP: 0x2dd4bc
- (void)setAccountID:(id)arg1; // IMP: 0x2dd4c0
- (NSUInteger)accountGeneration; // IMP: 0x2dd4c4
- (void)setAccountGeneration:(NSUInteger)arg1; // IMP: 0x2dd4c8
- (id)owner; // IMP: 0x2dd4cc
- (void)setOwner:(id)arg1; // IMP: 0x2dd4e0
- (id)service; // IMP: 0x2dd4e4
- (void)setService:(id)arg1; // IMP: 0x2dd4f8
- (id)roomDI; // IMP: 0x2dd4fc
- (void)setRoomDI:(id)arg1; // IMP: 0x2dd510
- (id)session; // IMP: 0x2dd514
- (void)setSession:(id)arg1; // IMP: 0x2dd518
- (BOOL)guest; // IMP: 0x2dd534
- (void)setGuest:(BOOL)arg1; // IMP: 0x2dd538
- (BOOL)bound; // IMP: 0x2dd53c
- (void)setBound:(BOOL)arg1; // IMP: 0x2dd540
- (BOOL)retired; // IMP: 0x2dd544
- (void)setRetired:(BOOL)arg1; // IMP: 0x2dd548
- (BOOL)needsRefresh; // IMP: 0x2dd54c
- (void)setNeedsRefresh:(BOOL)arg1; // IMP: 0x2dd550
- (BOOL)profileReloaded; // IMP: 0x2dd554
- (void)setProfileReloaded:(BOOL)arg1; // IMP: 0x2dd558
- (BOOL)fansRequested; // IMP: 0x2dd55c
- (void)setFansRequested:(BOOL)arg1; // IMP: 0x2dd560
- (BOOL)vipRequested; // IMP: 0x2dd564
- (void)setVipRequested:(BOOL)arg1; // IMP: 0x2dd568
- (BOOL)ownerRequested; // IMP: 0x2dd56c
- (void)setOwnerRequested:(BOOL)arg1; // IMP: 0x2dd570
- (BOOL)ownerLoaded; // IMP: 0x2dd574
- (void)setOwnerLoaded:(BOOL)arg1; // IMP: 0x2dd578
- (id)ownerAPI; // IMP: 0x2dd57c
- (void)setOwnerAPI:(id)arg1; // IMP: 0x2dd580
- (NSUInteger)refreshAttempts; // IMP: 0x2dd59c
- (void)setRefreshAttempts:(NSUInteger)arg1; // IMP: 0x2dd5a0
- (double)refreshDeadline; // IMP: 0x2dd5a4
- (void)setRefreshDeadline:(double)arg1; // IMP: 0x2dd5a8
- (double)nextRefreshAttempt; // IMP: 0x2dd5ac
- (void)setNextRefreshAttempt:(double)arg1; // IMP: 0x2dd5b0
@end

// Binary Class Addr: 0x885ca0 | Module: DY778/LiveUI | Size: 72 bytes
@interface DY778LiveIdentityScope : NSObject {
@public
    NSDictionary *_playbackOverride; // +0x8 (8B)
    NSString *_roomID; // +0x10 (8B)
    id _token; // +0x18 (8B)
    NSNumber *_guestOverride; // +0x20 (8B)
    NSMutableDictionary *_pendingOverrides; // +0x28 (8B)
    NSMutableDictionary *_sessionOverrides; // +0x30 (8B)
    NSMutableDictionary *_sessionTokens; // +0x38 (8B)
    NSMutableDictionary *_provisionalTickets; // +0x40 (8B)
}
- (id)retainPlaybackRoomID:(id)arg1 guest:(BOOL)arg2; // IMP: 0x2dfc5c
- (void)releasePlaybackToken:(id)arg1; // IMP: 0x2dfd4c
- (id)pendingOverrides; // IMP: 0x2dfdb0
- (id)sessionOverrides; // IMP: 0x2dfdf0
- (id)pushRequestGuest:(BOOL)arg1 roomID:(id)arg2; // IMP: 0x2dfe30
- (void)restoreRequestContext:(id)arg1; // IMP: 0x2dff28
- (id)currentRoomID; // IMP: 0x2dff98
- (BOOL)prepareRoomID:(id)arg1 defaultGuest:(BOOL)arg2; // IMP: 0x2e0048
- (void)bindRoomID:(id)arg1 token:(id)arg2 defaultGuest:(BOOL)arg3; // IMP: 0x2e03a8
- (BOOL)storeNextRoomGuest:(BOOL)arg1 roomID:(id)arg2 ticket:(id)arg3; // IMP: 0x2e05a4
- (BOOL)setNextRoomGuest:(BOOL)arg1 roomID:(id)arg2; // IMP: 0x2e081c
- (id)prepareNextRoomGuest:(BOOL)arg1 roomID:(id)arg2; // IMP: 0x2e0824
- (void)cancelNextRoomID:(id)arg1 token:(id)arg2; // IMP: 0x2e087c
- (void)abandonNextRoomID:(id)arg1 token:(id)arg2; // IMP: 0x2e0930
- (BOOL)hasRoom:(id)arg1; // IMP: 0x2e09fc
- (BOOL)setGuest:(BOOL)arg1 token:(id)arg2; // IMP: 0x2e0b50
- (void)clearRoomGuest:(id)arg1 token:(id)arg2; // IMP: 0x2e0c78
- (void)forgetRoomID:(id)arg1; // IMP: 0x2e0d40
- (void)clearToken:(id)arg1; // IMP: 0x2e0de0
- (BOOL)guestForRoomID:(id)arg1 defaultGuest:(BOOL)arg2; // IMP: 0x2e0e24
@end

// Binary Class Addr: 0x885cf0 | Module: DY778/Core | Size: 56 bytes
@interface DY778OverlayDoubleTap : UIGestureRecognizer {
@public
    /* anonymous struct */ void *_touchState; // +0x8 (32B)
    NSUInteger _timeoutGeneration; // +0x28 (8B)
    NSMapTable *_origins; // +0x30 (8B)
}
@property (nonatomic, strong) NSMapTable *origins;
- (id)initWithTarget:(id)arg1 action:(SEL)arg2; // IMP: 0x2e1f84
- (void)reset; // IMP: 0x2e1ff8
- (BOOL)canPreventGestureRecognizer:(id)arg1; // IMP: 0x2e2070
- (BOOL)canBePreventedByGestureRecognizer:(id)arg1; // IMP: 0x2e2074
- (void)step:(int)arg1 travel:(double)arg2; // IMP: 0x2e2078
- (void)armTimeout:(double)arg1; // IMP: 0x2e224c
- (double)travel:(id)arg1; // IMP: 0x2e22d8
- (void)touchesBegan:(id)arg1 withEvent:(id)arg2; // IMP: 0x2e23c4
- (void)touchesMoved:(id)arg1 withEvent:(id)arg2; // IMP: 0x2e24e0
- (void)touchesEnded:(id)arg1 withEvent:(id)arg2; // IMP: 0x2e2504
- (void)touchesCancelled:(id)arg1 withEvent:(id)arg2; // IMP: 0x2e25f0
- (id)origins; // IMP: 0x2e25fc
- (void)setOrigins:(id)arg1; // IMP: 0x2e2608
@end

// Binary Class Addr: 0x885d68 | Module: DY778/Core | Size: 112 bytes
@interface DY778OverlaySession : NSObject <UIGestureRecognizerDelegate> {
@public
    BOOL _hidden; // +0x8 (1B)
    UIViewController *_host; // +0x10 (8B)
    UIView *_root; // +0x18 (8B)
    NSString *_roomID; // +0x20 (8B)
    DY778OverlayDoubleTap *_gesture; // +0x28 (8B)
    CGRect _bounds; // +0x30 (32B)
    UIEdgeInsets _insets; // +0x50 (32B)
}
@property (nonatomic, weak) UIViewController *host;
@property (nonatomic, weak) UIView *root;
@property (nonatomic, copy) NSString *roomID;
@property (nonatomic, strong) DY778OverlayDoubleTap *gesture;
@property (nonatomic) BOOL hidden;
@property (nonatomic) CGRect bounds;
@property (nonatomic) UIEdgeInsets insets;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)toggle:(id)arg1; // IMP: 0x2e2688
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x2e275c
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x2e27d0
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x2e2868
- (id)host; // IMP: 0x2e286c
- (void)setHost:(id)arg1; // IMP: 0x2e2880
- (id)root; // IMP: 0x2e2884
- (void)setRoot:(id)arg1; // IMP: 0x2e2898
- (id)roomID; // IMP: 0x2e289c
- (void)setRoomID:(id)arg1; // IMP: 0x2e28a0
- (id)gesture; // IMP: 0x2e28a4
- (void)setGesture:(id)arg1; // IMP: 0x2e28a8
- (BOOL)hidden; // IMP: 0x2e28c4
- (void)setHidden:(BOOL)arg1; // IMP: 0x2e28c8
- (CGRect)bounds; // IMP: 0x2e28cc
- (void)setBounds:(CGRect)arg1; // IMP: 0x2e28d8
- (UIEdgeInsets)insets; // IMP: 0x2e28e4
- (void)setInsets:(UIEdgeInsets)arg1; // IMP: 0x2e28e8
@end

// Binary Class Addr: 0x885db8 | Module: DY778/Core | Size: 48 bytes
@interface DY778PKNodes : NSObject {
@public
    UIView *_bar; // +0x8 (8B)
    UIView *_mine; // +0x10 (8B)
    UIView *_other; // +0x18 (8B)
    UIView *_left; // +0x20 (8B)
    UIView *_right; // +0x28 (8B)
}
@property (nonatomic, weak) UIView *bar;
@property (nonatomic, weak) UIView *mine;
@property (nonatomic, weak) UIView *other;
@property (nonatomic, weak) UIView *left;
@property (nonatomic, weak) UIView *right;
- (id)bar; // IMP: 0x2e38cc
- (void)setBar:(id)arg1; // IMP: 0x2e38e0
- (id)mine; // IMP: 0x2e38e4
- (void)setMine:(id)arg1; // IMP: 0x2e38f8
- (id)other; // IMP: 0x2e38fc
- (void)setOther:(id)arg1; // IMP: 0x2e3910
- (id)left; // IMP: 0x2e3914
- (void)setLeft:(id)arg1; // IMP: 0x2e3928
- (id)right; // IMP: 0x2e392c
- (void)setRight:(id)arg1; // IMP: 0x2e3940
@end

// Binary Class Addr: 0x885de0 | Module: DY778/Core | Size: 24 bytes
@interface DY778PKNumber : UILabel {
@public
    UIView *_replaced; // +0x8 (8B)
    double _measured; // +0x10 (8B)
}
@property (nonatomic, weak) UIView *replaced;
@property (nonatomic) double measured;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x2e396c
- (void)restore; // IMP: 0x2e39cc
- (void)display:(id)arg1; // IMP: 0x2e3a00
- (double)place:(id)arg1 bar:(id)arg2 right:(BOOL)arg3; // IMP: 0x2e3a74
- (id)replaced; // IMP: 0x2e3e2c
- (void)setReplaced:(id)arg1; // IMP: 0x2e3e48
- (double)measured; // IMP: 0x2e3e58
- (void)setMeasured:(double)arg1; // IMP: 0x2e3e64
@end

// Binary Class Addr: 0x885e30 | Module: DY778/Core | Size: 64 bytes
@interface DY778PKOverlay : UIView {
@public
    DY778PKNodes *_nodes; // +0x8 (8B)
    DY778PKNumber *_mine; // +0x10 (8B)
    DY778PKNumber *_other; // +0x18 (8B)
    DY778PKNumber *_gap; // +0x20 (8B)
    double _leading; // +0x28 (8B)
    double _trailing; // +0x30 (8B)
    double _scale; // +0x38 (8B)
}
@property (nonatomic, strong) DY778PKNodes *nodes;
@property (nonatomic, strong) DY778PKNumber *mine;
@property (nonatomic, strong) DY778PKNumber *other;
@property (nonatomic, strong) DY778PKNumber *gap;
@property (nonatomic) double leading;
@property (nonatomic) double trailing;
@property (nonatomic) double scale;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x2e3e7c
- (void)style; // IMP: 0x2e3f60
- (void)tick:(id)arg1; // IMP: 0x2e41e0
- (void)update:(id)arg1; // IMP: 0x2e4494
- (void)detach; // IMP: 0x2e4524
- (id)nodes; // IMP: 0x2e456c
- (void)setNodes:(id)arg1; // IMP: 0x2e4578
- (id)mine; // IMP: 0x2e45a4
- (void)setMine:(id)arg1; // IMP: 0x2e45b0
- (id)other; // IMP: 0x2e45dc
- (void)setOther:(id)arg1; // IMP: 0x2e45e8
- (id)gap; // IMP: 0x2e4614
- (void)setGap:(id)arg1; // IMP: 0x2e4620
- (double)leading; // IMP: 0x2e464c
- (void)setLeading:(double)arg1; // IMP: 0x2e4658
- (double)trailing; // IMP: 0x2e4664
- (void)setTrailing:(double)arg1; // IMP: 0x2e4670
- (double)scale; // IMP: 0x2e467c
- (void)setScale:(double)arg1; // IMP: 0x2e4688
@end

// Binary Class Addr: 0x885e80 | Module: DY778/LiveUI | Size: 136 bytes
@interface DY778LivePKBar : NSObject {
@public
    UIViewController *_host; // +0x8 (8B)
    NSString *_room; // +0x10 (8B)
    NSString *_anchor; // +0x18 (8B)
    DY778LAPush *_push; // +0x20 (8B)
    DY778PKNodes *_nodes; // +0x28 (8B)
    DY778PKOverlay *_overlay; // +0x30 (8B)
    CADisplayLink *_link; // +0x38 (8B)
    NSDictionary *_scores; // +0x40 (8B)
    NSDictionary *_search; // +0x48 (8B)
    NSDictionary *_nativeSignals; // +0x50 (8B)
    NSString *_phase; // +0x58 (8B)
    NSArray *_lastSeats; // +0x60 (8B)
    NSArray *_lastTeams; // +0x68 (8B)
    double _nextSearch; // +0x70 (8B)
    double _nextConnect; // +0x78 (8B)
    double _nextNativeScan; // +0x80 (8B)
}
@property (nonatomic, weak) UIViewController *host;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *anchor;
@property (nonatomic, strong) DY778LAPush *push;
@property (nonatomic, strong) DY778PKNodes *nodes;
@property (nonatomic, strong) DY778PKOverlay *overlay;
@property (nonatomic, strong) CADisplayLink *link;
@property (nonatomic, copy) NSDictionary *scores;
@property (nonatomic, copy) NSDictionary *search;
@property (nonatomic, copy) NSDictionary *nativeSignals;
@property (nonatomic, copy) NSString *phase;
@property (nonatomic, strong) NSArray *lastSeats;
@property (nonatomic, strong) NSArray *lastTeams;
@property (nonatomic) double nextSearch;
@property (nonatomic) double nextConnect;
@property (nonatomic) double nextNativeScan;
- (id)initWithHost:(id)arg1 room:(id)arg2 anchor:(id)arg3; // IMP: 0x2e4d94
- (void)inactive:(id)arg1; // IMP: 0x2e4e4c
- (void)updateAnchor:(id)arg1; // IMP: 0x2e4e50
- (void)preferences:(id)arg1; // IMP: 0x2e4ec0
- (void)clearDisplay; // IMP: 0x2e4f98
- (id)diagnosticSnapshot; // IMP: 0x2e5004
- (void)stop; // IMP: 0x2e57c8
- (void)dealloc; // IMP: 0x2e58a4
- (BOOL)bound; // IMP: 0x2e590c
- (void)render; // IMP: 0x2e5ab0
- (void)refresh; // IMP: 0x2e6084
- (id)host; // IMP: 0x2e6554
- (void)setHost:(id)arg1; // IMP: 0x2e6568
- (id)room; // IMP: 0x2e656c
- (void)setRoom:(id)arg1; // IMP: 0x2e6570
- (id)anchor; // IMP: 0x2e6574
- (void)setAnchor:(id)arg1; // IMP: 0x2e6578
- (id)push; // IMP: 0x2e657c
- (void)setPush:(id)arg1; // IMP: 0x2e6580
- (id)nodes; // IMP: 0x2e659c
- (void)setNodes:(id)arg1; // IMP: 0x2e65a0
- (id)overlay; // IMP: 0x2e65bc
- (void)setOverlay:(id)arg1; // IMP: 0x2e65c0
- (id)link; // IMP: 0x2e65dc
- (void)setLink:(id)arg1; // IMP: 0x2e65e0
- (id)scores; // IMP: 0x2e65fc
- (void)setScores:(id)arg1; // IMP: 0x2e6600
- (id)search; // IMP: 0x2e6604
- (void)setSearch:(id)arg1; // IMP: 0x2e6608
- (id)nativeSignals; // IMP: 0x2e660c
- (void)setNativeSignals:(id)arg1; // IMP: 0x2e6610
- (id)phase; // IMP: 0x2e6614
- (void)setPhase:(id)arg1; // IMP: 0x2e6618
- (id)lastSeats; // IMP: 0x2e661c
- (void)setLastSeats:(id)arg1; // IMP: 0x2e6620
- (id)lastTeams; // IMP: 0x2e663c
- (void)setLastTeams:(id)arg1; // IMP: 0x2e6640
- (double)nextSearch; // IMP: 0x2e665c
- (void)setNextSearch:(double)arg1; // IMP: 0x2e6660
- (double)nextConnect; // IMP: 0x2e6664
- (void)setNextConnect:(double)arg1; // IMP: 0x2e6668
- (double)nextNativeScan; // IMP: 0x2e666c
- (void)setNextNativeScan:(double)arg1; // IMP: 0x2e6670
@end

// Binary Class Addr: 0x885ea8 | Module: DY778/LiveAssistant | Size: 40 bytes
@interface DY778LAPush : NSObject {
@public
    BOOL _audienceMode; // +0x8 (1B)
    id /* block */ _changed; // +0x10 (8B)
    DY778LAStream *_stream; // +0x18 (8B)
    NSString *_audienceAnchor; // +0x20 (8B)
}
@property (nonatomic, strong) DY778LAStream *stream;
@property (nonatomic, copy) NSString *audienceAnchor;
@property (nonatomic) BOOL audienceMode;
@property (nonatomic, copy) id /* block */ changed;
@property (nonatomic, readonly, copy) NSString *status;
@property (nonatomic, readonly, copy) NSString *battle;
@property (nonatomic, readonly, copy) NSArray *teams;
@property (nonatomic, readonly, copy) NSArray *seats;
@property (nonatomic, readonly, copy) NSArray *teamScores;
@property (nonatomic, readonly) BOOL battleSettled;
@property (nonatomic, readonly, copy) NSDictionary *profiles;
@property (nonatomic, readonly) BOOL receiving;
@property (nonatomic, readonly) BOOL battleFinished;
@property (nonatomic, readonly, copy) NSNumber *pkActive;
@property (nonatomic, assign, readonly) NSDate *pkUpdated;
@property (nonatomic, readonly, copy) NSDictionary *audienceScores;
@property (nonatomic, assign, readonly) DY778LAGiftLedger *giftLedger;
@property (nonatomic, assign, readonly) NSDate *updated;
@property (nonatomic, readonly) BOOL connecting;
- (id)status; // IMP: 0x2bd60c
- (id)battle; // IMP: 0x2bd6ec
- (id)teams; // IMP: 0x2bd724
- (id)seats; // IMP: 0x2bd75c
- (id)teamScores; // IMP: 0x2bd794
- (BOOL)battleSettled; // IMP: 0x2bd7cc
- (BOOL)battleFinished; // IMP: 0x2bd7f8
- (id)pkActive; // IMP: 0x2bd824
- (id)pkUpdated; // IMP: 0x2bd85c
- (id)profiles; // IMP: 0x2bd894
- (id)giftLedger; // IMP: 0x2bd8cc
- (id)updated; // IMP: 0x2bd904
- (BOOL)receiving; // IMP: 0x2bd93c
- (BOOL)connecting; // IMP: 0x2bd968
- (id)audienceScores; // IMP: 0x2bd994
- (void)connectRoom:(id)arg1; // IMP: 0x2bd9e8
- (void)connectAudienceRoom:(id)arg1; // IMP: 0x2bda1c
- (void)connectAudienceRoom:(id)arg1 anchor:(id)arg2; // IMP: 0x2bda24
- (void)subscribeRoom:(id)arg1; // IMP: 0x2bda78
- (void)close; // IMP: 0x2bdd0c
- (void)dealloc; // IMP: 0x2bdd8c
- (id /* block */)changed; // IMP: 0x2bddf8
- (void)setChanged:(id /* block */)arg1; // IMP: 0x2bddfc
- (id)stream; // IMP: 0x2bde00
- (void)setStream:(id)arg1; // IMP: 0x2bde04
- (id)audienceAnchor; // IMP: 0x2bde20
- (void)setAudienceAnchor:(id)arg1; // IMP: 0x2bde24
- (BOOL)audienceMode; // IMP: 0x2bde28
- (void)setAudienceMode:(BOOL)arg1; // IMP: 0x2bde2c
@end

// Binary Class Addr: 0x885f20 | Module: DY778/LiveUI | Size: 40 bytes
@interface DY778LivePointsRecord : NSObject {
@public
    NSString *_failureReason; // +0x8 (8B)
    NSDate *_failedAt; // +0x10 (8B)
    NSDate *_retryAfter; // +0x18 (8B)
    NSUInteger _failures; // +0x20 (8B)
}
@property (nonatomic, copy) NSString *failureReason;
@property (nonatomic, strong) NSDate *failedAt;
@property (nonatomic, strong) NSDate *retryAfter;
@property (nonatomic) NSUInteger failures;
- (id)failureReason; // IMP: 0x2e7e70
- (void)setFailureReason:(id)arg1; // IMP: 0x2e7e74
- (id)failedAt; // IMP: 0x2e7e78
- (void)setFailedAt:(id)arg1; // IMP: 0x2e7e7c
- (id)retryAfter; // IMP: 0x2e7e98
- (void)setRetryAfter:(id)arg1; // IMP: 0x2e7e9c
- (NSUInteger)failures; // IMP: 0x2e7eb8
- (void)setFailures:(NSUInteger)arg1; // IMP: 0x2e7ebc
@end

// Binary Class Addr: 0x885f70 | Module: DY778/LiveUI | Size: 224 bytes
@interface DY778LivePointsRunner : NSObject {
@public
    BOOL _busy; // +0x8 (1B)
    BOOL _enabledSnapshot; // +0x9 (1B)
    BOOL _waitingVisibility; // +0xa (1B)
    BOOL _waitingConfirmation; // +0xb (1B)
    BOOL _pausedForPanel; // +0xc (1B)
    BOOL _awaitingClaim; // +0xd (1B)
    BOOL _unverifiedClaim; // +0xe (1B)
    UIViewController *_host; // +0x10 (8B)
    NSString *_room; // +0x18 (8B)
    NSString *_account; // +0x20 (8B)
    NSString *_day; // +0x28 (8B)
    NSString *_scope; // +0x30 (8B)
    NSString *_status; // +0x38 (8B)
    NSString *_ledgerDay; // +0x40 (8B)
    NSUInteger _epoch; // +0x48 (8B)
    NSUInteger _requestID; // +0x50 (8B)
    NSUInteger _accountGeneration; // +0x58 (8B)
    NSHashTable *_panels; // +0x60 (8B)
    NSUInteger _intervalMinutes; // +0x68 (8B)
    double _enteredAt; // +0x70 (8B)
    NSDate *_roundEndedAt; // +0x78 (8B)
    NSDate *_requestDeadline; // +0x80 (8B)
    NSNumber *_lastTotal; // +0x88 (8B)
    NSInteger _gained; // +0x90 (8B)
    NSMutableDictionary *_records; // +0x98 (8B)
    DY778LivePointsRecord *_record; // +0xa0 (8B)
    NSTimer *_timer; // +0xa8 (8B)
    NSMutableSet *_deferredBoxes; // +0xb0 (8B)
    NSString *_initializedScope; // +0xb8 (8B)
    NSString *_lastResult; // +0xc0 (8B)
    NSDate *_lastResultAt; // +0xc8 (8B)
    /* anonymous struct */ void *_timing; // +0xd0 (16B)
}
@property (nonatomic, weak) UIViewController *host;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *day;
@property (nonatomic, copy) NSString *scope;
@property (nonatomic, copy) NSString *status;
@property (nonatomic, copy) NSString *ledgerDay;
@property (nonatomic) NSUInteger epoch;
@property (nonatomic) NSUInteger requestID;
@property (nonatomic) NSUInteger accountGeneration;
@property (nonatomic) BOOL busy;
@property (nonatomic) BOOL enabledSnapshot;
@property (nonatomic) BOOL waitingVisibility;
@property (nonatomic) BOOL waitingConfirmation;
@property (nonatomic, strong) NSHashTable *panels;
@property (nonatomic) BOOL pausedForPanel;
@property (nonatomic) NSUInteger intervalMinutes;
@property (nonatomic, assign) /* anonymous struct */ void *timing;
@property (nonatomic) double enteredAt;
@property (nonatomic, strong) NSDate *roundEndedAt;
@property (nonatomic, strong) NSDate *requestDeadline;
@property (nonatomic, copy) NSNumber *lastTotal;
@property (nonatomic) BOOL awaitingClaim;
@property (nonatomic) BOOL unverifiedClaim;
@property (nonatomic) NSInteger gained;
@property (nonatomic, strong) NSMutableDictionary *records;
@property (nonatomic, strong) DY778LivePointsRecord *record;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, strong) NSMutableSet *deferredBoxes;
@property (nonatomic, copy) NSString *initializedScope;
@property (nonatomic, copy) NSString *lastResult;
@property (nonatomic, strong) NSDate *lastResultAt;
- (void)setStatus:(id)arg1; // IMP: 0x2e7ee0
- (BOOL)canWaitForVisibility; // IMP: 0x2e7f4c
- (BOOL)current; // IMP: 0x2e8028
- (BOOL)pauseIfCovered; // IMP: 0x2e80dc
- (void)notify; // IMP: 0x2e815c
- (void)finishBatch; // IMP: 0x2e8198
- (void)stop; // IMP: 0x2e821c
- (void)schedule:(double)arg1; // IMP: 0x2e82a8
- (double)startWait; // IMP: 0x2e83b0
- (BOOL)waitingForStart; // IMP: 0x2e84a4
- (void)waitAfterRound; // IMP: 0x2e8570
- (void)preferencesChanged; // IMP: 0x2e8670
- (void)refresh; // IMP: 0x2e87e0
- (double)remainingRetryForRecord:(id)arg1; // IMP: 0x2e8920
- (void)failed:(id)arg1; // IMP: 0x2e89ec
- (id)completionLedger; // IMP: 0x2e8b6c
- (id)editableLedger; // IMP: 0x2e8bb0
- (id)submittedBoxes; // IMP: 0x2e8c78
- (BOOL)hasUnconfirmedSubmission; // IMP: 0x2e8d70
- (id)confirmedBoxes; // IMP: 0x2e8e14
- (BOOL)reserveBox:(id)arg1; // IMP: 0x2e8f10
- (void)reconcileSubmitted:(id)arg1 allowRetry:(BOOL)arg2; // IMP: 0x2e9020
- (BOOL)completedForDay:(id)arg1; // IMP: 0x2e93e0
- (void)finishDayWithUnverifiedCredit:(BOOL)arg1; // IMP: 0x2e9490
- (void)consume:(id)arg1; // IMP: 0x2e9778
- (void)request:(id)arg1 box:(id)arg2; // IMP: 0x2e99bc
- (void)tick; // IMP: 0x2e9d78
- (id)host; // IMP: 0x2ea524
- (void)setHost:(id)arg1; // IMP: 0x2ea538
- (id)room; // IMP: 0x2ea53c
- (void)setRoom:(id)arg1; // IMP: 0x2ea540
- (id)account; // IMP: 0x2ea544
- (void)setAccount:(id)arg1; // IMP: 0x2ea548
- (id)day; // IMP: 0x2ea54c
- (void)setDay:(id)arg1; // IMP: 0x2ea550
- (id)scope; // IMP: 0x2ea554
- (void)setScope:(id)arg1; // IMP: 0x2ea558
- (id)status; // IMP: 0x2ea55c
- (id)ledgerDay; // IMP: 0x2ea560
- (void)setLedgerDay:(id)arg1; // IMP: 0x2ea564
- (NSUInteger)epoch; // IMP: 0x2ea568
- (void)setEpoch:(NSUInteger)arg1; // IMP: 0x2ea56c
- (NSUInteger)requestID; // IMP: 0x2ea570
- (void)setRequestID:(NSUInteger)arg1; // IMP: 0x2ea574
- (NSUInteger)accountGeneration; // IMP: 0x2ea578
- (void)setAccountGeneration:(NSUInteger)arg1; // IMP: 0x2ea57c
- (BOOL)busy; // IMP: 0x2ea580
- (void)setBusy:(BOOL)arg1; // IMP: 0x2ea584
- (BOOL)enabledSnapshot; // IMP: 0x2ea588
- (void)setEnabledSnapshot:(BOOL)arg1; // IMP: 0x2ea58c
- (BOOL)waitingVisibility; // IMP: 0x2ea590
- (void)setWaitingVisibility:(BOOL)arg1; // IMP: 0x2ea594
- (BOOL)waitingConfirmation; // IMP: 0x2ea598
- (void)setWaitingConfirmation:(BOOL)arg1; // IMP: 0x2ea59c
- (id)panels; // IMP: 0x2ea5a0
- (void)setPanels:(id)arg1; // IMP: 0x2ea5a4
- (BOOL)pausedForPanel; // IMP: 0x2ea5c0
- (void)setPausedForPanel:(BOOL)arg1; // IMP: 0x2ea5c4
- (NSUInteger)intervalMinutes; // IMP: 0x2ea5c8
- (void)setIntervalMinutes:(NSUInteger)arg1; // IMP: 0x2ea5cc
- (/* anonymous struct */ void *)timing; // IMP: 0x2ea5d0
- (void)setTiming:(/* anonymous struct */ void *)arg1; // IMP: 0x2ea5d8
- (double)enteredAt; // IMP: 0x2ea5e0
- (void)setEnteredAt:(double)arg1; // IMP: 0x2ea5e4
- (id)roundEndedAt; // IMP: 0x2ea5e8
- (void)setRoundEndedAt:(id)arg1; // IMP: 0x2ea5ec
- (id)requestDeadline; // IMP: 0x2ea608
- (void)setRequestDeadline:(id)arg1; // IMP: 0x2ea60c
- (id)lastTotal; // IMP: 0x2ea628
- (void)setLastTotal:(id)arg1; // IMP: 0x2ea62c
- (BOOL)awaitingClaim; // IMP: 0x2ea630
- (void)setAwaitingClaim:(BOOL)arg1; // IMP: 0x2ea634
- (BOOL)unverifiedClaim; // IMP: 0x2ea638
- (void)setUnverifiedClaim:(BOOL)arg1; // IMP: 0x2ea63c
- (NSInteger)gained; // IMP: 0x2ea640
- (void)setGained:(NSInteger)arg1; // IMP: 0x2ea644
- (id)records; // IMP: 0x2ea648
- (void)setRecords:(id)arg1; // IMP: 0x2ea64c
- (id)record; // IMP: 0x2ea668
- (void)setRecord:(id)arg1; // IMP: 0x2ea66c
- (id)timer; // IMP: 0x2ea688
- (void)setTimer:(id)arg1; // IMP: 0x2ea68c
- (id)deferredBoxes; // IMP: 0x2ea6a8
- (void)setDeferredBoxes:(id)arg1; // IMP: 0x2ea6ac
- (id)initializedScope; // IMP: 0x2ea6c8
- (void)setInitializedScope:(id)arg1; // IMP: 0x2ea6cc
- (id)lastResult; // IMP: 0x2ea6d0
- (void)setLastResult:(id)arg1; // IMP: 0x2ea6d4
- (id)lastResultAt; // IMP: 0x2ea6d8
- (void)setLastResultAt:(id)arg1; // IMP: 0x2ea6dc
@end

// Binary Class Addr: 0x885fc0 | Module: DY778/Core | Size: 8 bytes
@interface DY778PreviewFormatter : NSObject {
@public
}
+ (id)formatViewerCount:(NSInteger)arg1; // IMP: 0x2eb944
+ (id)preciseViewerCount:(NSInteger)arg1; // IMP: 0x2eb998
@end

// Binary Class Addr: 0x885fe8 | Module: DY778/Core | Size: 9 bytes
@interface DY778PreviewPassThroughContainer : UIView {
@public
    BOOL _passesBackgroundTouches; // +0x8 (1B)
}
@property (nonatomic) BOOL passesBackgroundTouches;
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x2ebaa0
- (BOOL)passesBackgroundTouches; // IMP: 0x2ebb10
- (void)setPassesBackgroundTouches:(BOOL)arg1; // IMP: 0x2ebb1c
@end

// Binary Class Addr: 0x886038 | Module: DY778/Core | Size: 424 bytes
@interface DY778PreviewPreviewState : NSObject <DY778PreviewMount, UIGestureRecognizerDelegate> {
@public
    BOOL _retired; // +0x8 (1B)
    BOOL _disappearancePending; // +0x9 (1B)
    BOOL _transitionInProgress; // +0xa (1B)
    BOOL _overlaysCollapsed; // +0xb (1B)
    BOOL _identityDragging; // +0xc (1B)
    BOOL _badgeDragging; // +0xd (1B)
    BOOL _active; // +0xe (1B)
    BOOL _refreshScheduled; // +0xf (1B)
    id _controller; // +0x10 (8B)
    UIView *_hostView; // +0x18 (8B)
    NSHashTable *_sourceOwners; // +0x20 (8B)
    DY778PreviewRoomSession *_session; // +0x28 (8B)
    UIView *_statusLabel; // +0x30 (8B)
    DY778LiveCapsule *_badge; // +0x38 (8B)
    DY778LiveCapsule *_durationBadge; // +0x40 (8B)
    double _stableAt; // +0x48 (8B)
    NSTimer *_timer; // +0x50 (8B)
    NSTimer *_visibilityTimer; // +0x58 (8B)
    NSTimer *_layoutRetryTimer; // +0x60 (8B)
    UIScrollView *_disappearingScrollView; // +0x68 (8B)
    NSUInteger _disappearanceGeneration; // +0x70 (8B)
    NSUInteger _settledVisibilityPasses; // +0x78 (8B)
    NSUInteger _layoutRetriesRemaining; // +0x80 (8B)
    UIView *_badgeContainer; // +0x88 (8B)
    UIView *_identityChoiceControl; // +0x90 (8B)
    UITapGestureRecognizer *_overlayToggle; // +0x98 (8B)
    NSNumber *_cardGuestChoice; // +0xa0 (8B)
    NSString *_cardGuestChoiceRoomID; // +0xa8 (8B)
    UIButton *_guestIdentityButton; // +0xb0 (8B)
    UIButton *_accountIdentityButton; // +0xb8 (8B)
    UIPanGestureRecognizer *_badgePan; // +0xc0 (8B)
    UILongPressGestureRecognizer *_badgeHold; // +0xc8 (8B)
    UIPanGestureRecognizer *_identityPan; // +0xd0 (8B)
    UILongPressGestureRecognizer *_identityHold; // +0xd8 (8B)
    id _defaultsObserver; // +0xe0 (8B)
    id _backgroundObserver; // +0xe8 (8B)
    id _foregroundObserver; // +0xf0 (8B)
    id _roomAPI; // +0xf8 (8B)
    NSTimer *_requestTimeoutTimer; // +0x100 (8B)
    CGPoint _identityDragOrigin; // +0x108 (16B)
    CGSize _identityDragBounds; // +0x118 (16B)
    CGPoint _badgeDragOrigin; // +0x128 (16B)
    CGSize _badgeDragBounds; // +0x138 (16B)
    UIEdgeInsets _stableInsets; // +0x148 (32B)
    CGRect _stableRect; // +0x168 (32B)
    CGRect _lastVisibilityRect; // +0x188 (32B)
}
@property (nonatomic, weak) id controller;
@property (nonatomic, weak) UIView *hostView;
@property (nonatomic, strong) NSHashTable *sourceOwners;
@property (nonatomic, strong) DY778PreviewRoomSession *session;
@property (nonatomic) BOOL retired;
@property (nonatomic, weak) UIView *statusLabel;
@property (nonatomic, strong) DY778LiveCapsule *badge;
@property (nonatomic, strong) DY778LiveCapsule *durationBadge;
@property (nonatomic) double stableAt;
@property (nonatomic) UIEdgeInsets stableInsets;
@property (nonatomic) CGRect stableRect;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, strong) NSTimer *visibilityTimer;
@property (nonatomic, strong) NSTimer *layoutRetryTimer;
@property (nonatomic, weak) UIScrollView *disappearingScrollView;
@property (nonatomic) BOOL disappearancePending;
@property (nonatomic) BOOL transitionInProgress;
@property (nonatomic) NSUInteger disappearanceGeneration;
@property (nonatomic) NSUInteger settledVisibilityPasses;
@property (nonatomic) NSUInteger layoutRetriesRemaining;
@property (nonatomic) CGRect lastVisibilityRect;
@property (nonatomic, strong) UIView *badgeContainer;
@property (nonatomic, strong) UIView *identityChoiceControl;
@property (nonatomic, strong) UITapGestureRecognizer *overlayToggle;
@property (nonatomic) BOOL overlaysCollapsed;
@property (nonatomic, strong) NSNumber *cardGuestChoice;
@property (nonatomic, copy) NSString *cardGuestChoiceRoomID;
@property (nonatomic, strong) UIButton *guestIdentityButton;
@property (nonatomic, strong) UIButton *accountIdentityButton;
@property (nonatomic, strong) UIPanGestureRecognizer *badgePan;
@property (nonatomic, strong) UILongPressGestureRecognizer *badgeHold;
@property (nonatomic, strong) UIPanGestureRecognizer *identityPan;
@property (nonatomic, strong) UILongPressGestureRecognizer *identityHold;
@property (nonatomic) CGPoint identityDragOrigin;
@property (nonatomic) CGSize identityDragBounds;
@property (nonatomic) BOOL identityDragging;
@property (nonatomic) CGPoint badgeDragOrigin;
@property (nonatomic) CGSize badgeDragBounds;
@property (nonatomic) BOOL badgeDragging;
@property (nonatomic, strong) id defaultsObserver;
@property (nonatomic, strong) id backgroundObserver;
@property (nonatomic, strong) id foregroundObserver;
@property (nonatomic, strong) id roomAPI;
@property (nonatomic, strong) NSTimer *requestTimeoutTimer;
@property (nonatomic) BOOL active;
@property (nonatomic) BOOL refreshScheduled;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithController:(id)arg1 host:(id)arg2; // IMP: 0x2ebb28
- (void)dealloc; // IMP: 0x2ebd6c
- (void)stopLayoutRetry; // IMP: 0x2ebec0
- (id)previewHost; // IMP: 0x2ebef4
- (void)retirePreviewMount; // IMP: 0x2ebef8
- (void)hideBadges; // IMP: 0x2ebf1c
- (void)removeBadge; // IMP: 0x2ebf90
- (void)stopTimer; // IMP: 0x2ec164
- (void)cancelDisappearance; // IMP: 0x2ec198
- (void)activate; // IMP: 0x2ec1f8
- (void)checkVisibilityAfterTransition; // IMP: 0x2ec234
- (void)beginDisappearance; // IMP: 0x2ec3ac
- (void)deactivate; // IMP: 0x2ec604
- (void)resetViewerCount; // IMP: 0x2ec634
- (void)clearContent; // IMP: 0x2ec6a8
- (void)scheduleRefresh; // IMP: 0x2ec700
- (void)startTimer; // IMP: 0x2ec764
- (void)pauseForApplicationState; // IMP: 0x2ec898
- (void)resumeForApplicationState; // IMP: 0x2ec93c
- (void)requestViewerCountForRoomID:(id)arg1; // IMP: 0x2ec980
- (void)retryInitialLayout; // IMP: 0x2ecbe8
- (id)ensureBadgeContainerInView:(id)arg1; // IMP: 0x2eccc4
- (void)prioritizeDrag:(id)arg1 inRoot:(id)arg2; // IMP: 0x2ecfc0
- (id)gestureArenaForRoot:(id)arg1; // IMP: 0x2ed0a0
- (void)ensureIdentityGestures; // IMP: 0x2ed1d4
- (id)badgePositionPrefix; // IMP: 0x2ed4bc
- (CGRect)badgeAvailableRectForRoot:(id)arg1; // IMP: 0x2ed5c0
- (BOOL)badgePinned; // IMP: 0x2ed628
- (id)identityPositionPrefix; // IMP: 0x2ed694
- (BOOL)identityPinned; // IMP: 0x2ed6dc
- (void)updateBadgeInteraction; // IMP: 0x2ed748
- (void)updateIdentityChoiceSelection:(BOOL)arg1; // IMP: 0x2ed8b4
- (void)identityChoiceChanged:(id)arg1; // IMP: 0x2edbd8
- (BOOL)savePositionForContainer:(id)arg1 prefix:(id)arg2; // IMP: 0x2edcf8
- (BOOL)saveBadgePosition; // IMP: 0x2ede8c
- (BOOL)identityGesture:(id)arg1; // IMP: 0x2ededc
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x2edf3c
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x2ee1ec
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x2ee3b0
- (BOOL)gestureRecognizer:(id)arg1 shouldBeRequiredToFailByGestureRecognizer:(id)arg2; // IMP: 0x2ee48c
- (void)togglePreviewPin:(id)arg1 identity:(BOOL)arg2; // IMP: 0x2ee594
- (void)toggleBadgePin:(id)arg1; // IMP: 0x2ee7cc
- (void)toggleIdentityPin:(id)arg1; // IMP: 0x2ee7d4
- (void)dragPreview:(id)arg1 identity:(BOOL)arg2; // IMP: 0x2ee7dc
- (void)dragBadges:(id)arg1; // IMP: 0x2eebb8
- (void)dragIdentity:(id)arg1; // IMP: 0x2eebc0
- (CGRect)frameForSize:(CGSize)arg1 prefix:(id)arg2 available:(CGRect)arg3 defaultY:(double)arg4; // IMP: 0x2eebc8
- (void)layoutBadgeInView:(id)arg1; // IMP: 0x2eed54
- (void)toggleCardOverlays:(id)arg1; // IMP: 0x2ef8b0
- (id)currentSources; // IMP: 0x2ef950
- (void)refresh; // IMP: 0x2efbfc
- (id)controller; // IMP: 0x2f09d8
- (void)setController:(id)arg1; // IMP: 0x2f09ec
- (id)hostView; // IMP: 0x2f09f0
- (void)setHostView:(id)arg1; // IMP: 0x2f0a04
- (id)sourceOwners; // IMP: 0x2f0a08
- (void)setSourceOwners:(id)arg1; // IMP: 0x2f0a0c
- (id)session; // IMP: 0x2f0a28
- (void)setSession:(id)arg1; // IMP: 0x2f0a2c
- (BOOL)retired; // IMP: 0x2f0a48
- (void)setRetired:(BOOL)arg1; // IMP: 0x2f0a4c
- (id)statusLabel; // IMP: 0x2f0a50
- (void)setStatusLabel:(id)arg1; // IMP: 0x2f0a64
- (id)badge; // IMP: 0x2f0a68
- (void)setBadge:(id)arg1; // IMP: 0x2f0a6c
- (id)durationBadge; // IMP: 0x2f0a88
- (void)setDurationBadge:(id)arg1; // IMP: 0x2f0a8c
- (double)stableAt; // IMP: 0x2f0aa8
- (void)setStableAt:(double)arg1; // IMP: 0x2f0aac
- (UIEdgeInsets)stableInsets; // IMP: 0x2f0ab0
- (void)setStableInsets:(UIEdgeInsets)arg1; // IMP: 0x2f0abc
- (CGRect)stableRect; // IMP: 0x2f0ac8
- (void)setStableRect:(CGRect)arg1; // IMP: 0x2f0ad4
- (id)timer; // IMP: 0x2f0ae0
- (void)setTimer:(id)arg1; // IMP: 0x2f0ae4
- (id)visibilityTimer; // IMP: 0x2f0b00
- (void)setVisibilityTimer:(id)arg1; // IMP: 0x2f0b04
- (id)layoutRetryTimer; // IMP: 0x2f0b20
- (void)setLayoutRetryTimer:(id)arg1; // IMP: 0x2f0b24
- (id)disappearingScrollView; // IMP: 0x2f0b40
- (void)setDisappearingScrollView:(id)arg1; // IMP: 0x2f0b54
- (BOOL)disappearancePending; // IMP: 0x2f0b58
- (void)setDisappearancePending:(BOOL)arg1; // IMP: 0x2f0b5c
- (BOOL)transitionInProgress; // IMP: 0x2f0b60
- (void)setTransitionInProgress:(BOOL)arg1; // IMP: 0x2f0b64
- (NSUInteger)disappearanceGeneration; // IMP: 0x2f0b68
- (void)setDisappearanceGeneration:(NSUInteger)arg1; // IMP: 0x2f0b6c
- (NSUInteger)settledVisibilityPasses; // IMP: 0x2f0b70
- (void)setSettledVisibilityPasses:(NSUInteger)arg1; // IMP: 0x2f0b74
- (NSUInteger)layoutRetriesRemaining; // IMP: 0x2f0b78
- (void)setLayoutRetriesRemaining:(NSUInteger)arg1; // IMP: 0x2f0b7c
- (CGRect)lastVisibilityRect; // IMP: 0x2f0b80
- (void)setLastVisibilityRect:(CGRect)arg1; // IMP: 0x2f0b8c
- (id)badgeContainer; // IMP: 0x2f0b98
- (void)setBadgeContainer:(id)arg1; // IMP: 0x2f0b9c
- (id)identityChoiceControl; // IMP: 0x2f0bb8
- (void)setIdentityChoiceControl:(id)arg1; // IMP: 0x2f0bbc
- (id)overlayToggle; // IMP: 0x2f0bd8
- (void)setOverlayToggle:(id)arg1; // IMP: 0x2f0bdc
- (BOOL)overlaysCollapsed; // IMP: 0x2f0bf8
- (void)setOverlaysCollapsed:(BOOL)arg1; // IMP: 0x2f0bfc
- (id)cardGuestChoice; // IMP: 0x2f0c00
- (void)setCardGuestChoice:(id)arg1; // IMP: 0x2f0c04
- (id)cardGuestChoiceRoomID; // IMP: 0x2f0c20
- (void)setCardGuestChoiceRoomID:(id)arg1; // IMP: 0x2f0c24
- (id)guestIdentityButton; // IMP: 0x2f0c28
- (void)setGuestIdentityButton:(id)arg1; // IMP: 0x2f0c2c
- (id)accountIdentityButton; // IMP: 0x2f0c48
- (void)setAccountIdentityButton:(id)arg1; // IMP: 0x2f0c4c
- (id)badgePan; // IMP: 0x2f0c68
- (void)setBadgePan:(id)arg1; // IMP: 0x2f0c6c
- (id)badgeHold; // IMP: 0x2f0c88
- (void)setBadgeHold:(id)arg1; // IMP: 0x2f0c8c
- (id)identityPan; // IMP: 0x2f0ca8
- (void)setIdentityPan:(id)arg1; // IMP: 0x2f0cac
- (id)identityHold; // IMP: 0x2f0cc8
- (void)setIdentityHold:(id)arg1; // IMP: 0x2f0ccc
- (CGPoint)identityDragOrigin; // IMP: 0x2f0ce8
- (void)setIdentityDragOrigin:(CGPoint)arg1; // IMP: 0x2f0cf0
- (CGSize)identityDragBounds; // IMP: 0x2f0cf8
- (void)setIdentityDragBounds:(CGSize)arg1; // IMP: 0x2f0d00
- (BOOL)identityDragging; // IMP: 0x2f0d08
- (void)setIdentityDragging:(BOOL)arg1; // IMP: 0x2f0d0c
- (CGPoint)badgeDragOrigin; // IMP: 0x2f0d10
- (void)setBadgeDragOrigin:(CGPoint)arg1; // IMP: 0x2f0d18
- (CGSize)badgeDragBounds; // IMP: 0x2f0d20
- (void)setBadgeDragBounds:(CGSize)arg1; // IMP: 0x2f0d28
- (BOOL)badgeDragging; // IMP: 0x2f0d30
- (void)setBadgeDragging:(BOOL)arg1; // IMP: 0x2f0d34
- (id)defaultsObserver; // IMP: 0x2f0d38
- (void)setDefaultsObserver:(id)arg1; // IMP: 0x2f0d3c
- (id)backgroundObserver; // IMP: 0x2f0d58
- (void)setBackgroundObserver:(id)arg1; // IMP: 0x2f0d5c
- (id)foregroundObserver; // IMP: 0x2f0d78
- (void)setForegroundObserver:(id)arg1; // IMP: 0x2f0d7c
- (id)roomAPI; // IMP: 0x2f0d98
- (void)setRoomAPI:(id)arg1; // IMP: 0x2f0d9c
- (id)requestTimeoutTimer; // IMP: 0x2f0db8
- (void)setRequestTimeoutTimer:(id)arg1; // IMP: 0x2f0dbc
- (BOOL)active; // IMP: 0x2f0dd8
- (void)setActive:(BOOL)arg1; // IMP: 0x2f0ddc
- (BOOL)refreshScheduled; // IMP: 0x2f0de0
- (void)setRefreshScheduled:(BOOL)arg1; // IMP: 0x2f0de4
@end

// Binary Class Addr: 0x886060 | Module: DY778/LiveUI | Size: 40 bytes
@interface DY778LiveCapsule : UIView {
@public
    BOOL _clock; // +0x8 (1B)
    BOOL _compact; // +0x9 (1B)
    UILabel *_label; // +0x10 (8B)
    UIImageView *_symbol; // +0x18 (8B)
    double _appearanceScale; // +0x20 (8B)
}
@property (nonatomic, strong) UILabel *label;
@property (nonatomic, strong) UIImageView *symbol;
@property (nonatomic) BOOL clock;
@property (nonatomic) BOOL compact;
@property (nonatomic) double appearanceScale;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x2e10f8
- (void)setAppearanceScale:(double)arg1; // IMP: 0x2e12c4
- (void)setCompact:(BOOL)arg1; // IMP: 0x2e1460
- (void)setViewerCountString:(id)arg1; // IMP: 0x2e1588
- (void)setElapsedString:(id)arg1; // IMP: 0x2e1628
- (CGSize)intrinsicContentSize; // IMP: 0x2e1750
- (void)layoutSubviews; // IMP: 0x2e1840
- (id)label; // IMP: 0x2e1954
- (void)setLabel:(id)arg1; // IMP: 0x2e1960
- (id)symbol; // IMP: 0x2e198c
- (void)setSymbol:(id)arg1; // IMP: 0x2e1998
- (BOOL)clock; // IMP: 0x2e19c4
- (void)setClock:(BOOL)arg1; // IMP: 0x2e19d0
- (BOOL)compact; // IMP: 0x2e19dc
- (double)appearanceScale; // IMP: 0x2e19e8
@end

// Binary Class Addr: 0x8860b0 | Module: DY778/Core | Size: 16 bytes
@interface DY778PreviewMountRegistry : NSObject {
@public
    NSHashTable *_mounts; // +0x8 (8B)
}
- (id)init; // IMP: 0x2f4d50
- (id)mountForNode:(id)arg1; // IMP: 0x2f4da4
- (void)attachMount:(id)arg1; // IMP: 0x2f4ec4
- (id)allMounts; // IMP: 0x2f4f6c
- (BOOL)ownsMount:(id)arg1; // IMP: 0x2f4f74
@end

// Binary Class Addr: 0x886100 | Module: DY778/Core | Size: 66 bytes
@interface DY778PreviewRoomSession : NSObject {
@public
    NSString *_roomID; // +0x8 (8B)
    NSNumber *_viewerCount; // +0x10 (8B)
    NSNumber *_lastModelCount; // +0x18 (8B)
    double _roomStart; // +0x20 (8B)
    double _nextRequestAt; // +0x28 (8B)
    NSUInteger _generation; // +0x30 (8B)
    NSUInteger _failures; // +0x38 (8B)
    BOOL _requestInFlight; // +0x40 (1B)
    BOOL _requestsSuspended; // +0x41 (1B)
}
@property (nonatomic, copy) NSString *roomID;
@property (nonatomic, strong) NSNumber *viewerCount;
@property (nonatomic, strong) NSNumber *lastModelCount;
@property (nonatomic, readonly) double roomStart;
@property (nonatomic, readonly) NSUInteger generation;
@property (nonatomic, readonly) BOOL requestInFlight;
@property (nonatomic, readonly) BOOL requestsSuspended;
- (BOOL)bindRoomID:(id)arg1; // IMP: 0x2f509c
- (void)invalidateRequest; // IMP: 0x2f510c
- (void)observeModelCount:(id)arg1 start:(double)arg2; // IMP: 0x2f5120
- (NSUInteger)beginRequestAt:(double)arg1 interval:(double)arg2; // IMP: 0x2f51b0
- (void)suspendRequestsForVerificationAt:(double)arg1; // IMP: 0x2f5280
- (BOOL)finishRequest:(NSUInteger)arg1 roomID:(id)arg2 count:(id)arg3 start:(double)arg4 at:(double)arg5; // IMP: 0x2f52fc
- (id)roomID; // IMP: 0x2f5418
- (void)setRoomID:(id)arg1; // IMP: 0x2f541c
- (id)viewerCount; // IMP: 0x2f5420
- (void)setViewerCount:(id)arg1; // IMP: 0x2f5424
- (id)lastModelCount; // IMP: 0x2f5440
- (void)setLastModelCount:(id)arg1; // IMP: 0x2f5444
- (double)roomStart; // IMP: 0x2f5460
- (NSUInteger)generation; // IMP: 0x2f5464
- (BOOL)requestInFlight; // IMP: 0x2f5468
- (BOOL)requestsSuspended; // IMP: 0x2f5470
@end

// Binary Class Addr: 0x8861a0 | Module: DY778/Core | Size: 32 bytes
@interface DY778RoomRetirement : NSObject {
@public
    BOOL _requested; // +0x8 (1B)
    id _process; // +0x10 (8B)
    DY778LiveRoomPlayerProbe *_player; // +0x18 (8B)
}
@property (nonatomic, weak) id process;
@property (nonatomic, strong) DY778LiveRoomPlayerProbe *player;
@property (nonatomic) BOOL requested;
@property (nonatomic, readonly) BOOL complete;
- (BOOL)complete; // IMP: 0x2fb030
- (id)process; // IMP: 0x2fb0d8
- (void)setProcess:(id)arg1; // IMP: 0x2fb0ec
- (id)player; // IMP: 0x2fb0f0
- (void)setPlayer:(id)arg1; // IMP: 0x2fb0f4
- (BOOL)requested; // IMP: 0x2fb110
- (void)setRequested:(BOOL)arg1; // IMP: 0x2fb114
@end

// Binary Class Addr: 0x886240 | Module: DY778/LiveUI | Size: 88 bytes
@interface DY778LiveRoomHistoryView : UIViewController {
@public
    BOOL _loading; // +0x8 (1B)
    BOOL _canRetry; // +0x9 (1B)
    BOOL _returnTransitionPrepared; // +0xa (1B)
    id /* block */ _retryAction; // +0x10 (8B)
    id /* block */ _backAction; // +0x18 (8B)
    UIActivityIndicatorView *_spinner; // +0x20 (8B)
    UILabel *_message; // +0x28 (8B)
    UIButton *_retry; // +0x30 (8B)
    UIButton *_back; // +0x38 (8B)
    NSString *_status; // +0x40 (8B)
    UIView *_transitionCover; // +0x48 (8B)
    UIWindow *_transitionWindow; // +0x50 (8B)
}
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@property (nonatomic, strong) UILabel *message;
@property (nonatomic, strong) UIButton *retry;
@property (nonatomic, strong) UIButton *back;
@property (nonatomic, copy) NSString *status;
@property (nonatomic) BOOL loading;
@property (nonatomic) BOOL canRetry;
@property (nonatomic, strong) UIView *transitionCover;
@property (nonatomic, weak) UIWindow *transitionWindow;
@property (nonatomic) BOOL returnTransitionPrepared;
@property (nonatomic, copy) id /* block */ retryAction;
@property (nonatomic, copy) id /* block */ backAction;
- (void)captureTransitionFromView:(id)arg1; // IMP: 0x2f92b4
- (void)prepareReturnTransitionFromView:(id)arg1; // IMP: 0x2f92bc
- (void)captureTransitionFromView:(id)arg1 forReturn:(BOOL)arg2; // IMP: 0x2f92c4
- (void)showPreparedReturnTransition; // IMP: 0x2f9418
- (void)finishTransitionAnimated:(BOOL)arg1; // IMP: 0x2f94c4
- (void)dealloc; // IMP: 0x2f9580
- (void)loadView; // IMP: 0x2f95c4
- (void)showStatus:(id)arg1 loading:(BOOL)arg2 canRetry:(BOOL)arg3; // IMP: 0x2f9c84
- (void)retryTapped; // IMP: 0x2f9d24
- (void)backTapped; // IMP: 0x2f9d70
- (BOOL)prefersStatusBarHidden; // IMP: 0x2f9dbc
- (id /* block */)retryAction; // IMP: 0x2f9dc0
- (void)setRetryAction:(id /* block */)arg1; // IMP: 0x2f9dcc
- (id /* block */)backAction; // IMP: 0x2f9dd8
- (void)setBackAction:(id /* block */)arg1; // IMP: 0x2f9de4
- (id)spinner; // IMP: 0x2f9df0
- (void)setSpinner:(id)arg1; // IMP: 0x2f9dfc
- (id)message; // IMP: 0x2f9e28
- (void)setMessage:(id)arg1; // IMP: 0x2f9e34
- (id)retry; // IMP: 0x2f9e60
- (void)setRetry:(id)arg1; // IMP: 0x2f9e6c
- (id)back; // IMP: 0x2f9e98
- (void)setBack:(id)arg1; // IMP: 0x2f9ea4
- (id)status; // IMP: 0x2f9ed0
- (void)setStatus:(id)arg1; // IMP: 0x2f9edc
- (BOOL)loading; // IMP: 0x2f9ee8
- (void)setLoading:(BOOL)arg1; // IMP: 0x2f9ef4
- (BOOL)canRetry; // IMP: 0x2f9f00
- (void)setCanRetry:(BOOL)arg1; // IMP: 0x2f9f0c
- (id)transitionCover; // IMP: 0x2f9f18
- (void)setTransitionCover:(id)arg1; // IMP: 0x2f9f24
- (id)transitionWindow; // IMP: 0x2f9f50
- (void)setTransitionWindow:(id)arg1; // IMP: 0x2f9f6c
- (BOOL)returnTransitionPrepared; // IMP: 0x2f9f7c
- (void)setReturnTransitionPrepared:(BOOL)arg1; // IMP: 0x2f9f88
@end

// Binary Class Addr: 0x8861c8 | Module: DY778/Core | Size: 104 bytes
@interface DY778RoomHistory : DY778LiveRoomHistoryView {
@public
    BOOL _changing; // +0x8 (1B)
    BOOL _invalidated; // +0x9 (1B)
    UINavigationController *_navigation; // +0x10 (8B)
    UIWindow *_window; // +0x18 (8B)
    UIViewController *_currentOwner; // +0x20 (8B)
    UIViewController *_currentMember; // +0x28 (8B)
    NSString *_account; // +0x30 (8B)
    NSUInteger _credentialRevision; // +0x38 (8B)
    NSMutableArray *_rooms; // +0x40 (8B)
    NSArray *_retired; // +0x48 (8B)
    NSDictionary *_currentTarget; // +0x50 (8B)
    NSDictionary *_retryTarget; // +0x58 (8B)
    DY778LiveRoomRoute *_pending; // +0x60 (8B)
}
@property (nonatomic, weak) UINavigationController *navigation;
@property (nonatomic, weak) UIWindow *window;
@property (nonatomic, weak) UIViewController *currentOwner;
@property (nonatomic, weak) UIViewController *currentMember;
@property (nonatomic, copy) NSString *account;
@property (nonatomic) NSUInteger credentialRevision;
@property (nonatomic, strong) NSMutableArray *rooms;
@property (nonatomic, strong) NSArray *retired;
@property (nonatomic, copy) NSDictionary *currentTarget;
@property (nonatomic, copy) NSDictionary *retryTarget;
@property (nonatomic, strong) DY778LiveRoomRoute *pending;
@property (nonatomic) BOOL changing;
@property (nonatomic) BOOL invalidated;
@property (nonatomic, readonly) BOOL valid;
- (id)init; // IMP: 0x2fb134
- (void)dealloc; // IMP: 0x2fb2d8
- (BOOL)valid; // IMP: 0x2fb328
- (void)interrupt; // IMP: 0x2fb424
- (void)invalidate; // IMP: 0x2fb458
- (void)removeLiveMember; // IMP: 0x2fb4b4
- (id)prepareTarget:(id)arg1; // IMP: 0x2fb54c
- (BOOL)closeOwner:(id)arg1; // IMP: 0x2fb840
- (void)returnPrevious; // IMP: 0x2fb9c8
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x2fbbd4
- (id)navigation; // IMP: 0x2fbd30
- (void)setNavigation:(id)arg1; // IMP: 0x2fbd4c
- (id)window; // IMP: 0x2fbd5c
- (void)setWindow:(id)arg1; // IMP: 0x2fbd78
- (id)currentOwner; // IMP: 0x2fbd88
- (void)setCurrentOwner:(id)arg1; // IMP: 0x2fbda4
- (id)currentMember; // IMP: 0x2fbdb4
- (void)setCurrentMember:(id)arg1; // IMP: 0x2fbdd0
- (id)account; // IMP: 0x2fbde0
- (void)setAccount:(id)arg1; // IMP: 0x2fbdec
- (NSUInteger)credentialRevision; // IMP: 0x2fbdf8
- (void)setCredentialRevision:(NSUInteger)arg1; // IMP: 0x2fbe04
- (id)rooms; // IMP: 0x2fbe10
- (void)setRooms:(id)arg1; // IMP: 0x2fbe1c
- (id)retired; // IMP: 0x2fbe48
- (void)setRetired:(id)arg1; // IMP: 0x2fbe54
- (id)currentTarget; // IMP: 0x2fbe80
- (void)setCurrentTarget:(id)arg1; // IMP: 0x2fbe8c
- (id)retryTarget; // IMP: 0x2fbe98
- (void)setRetryTarget:(id)arg1; // IMP: 0x2fbea4
- (id)pending; // IMP: 0x2fbeb0
- (void)setPending:(id)arg1; // IMP: 0x2fbebc
- (BOOL)changing; // IMP: 0x2fbee8
- (void)setChanging:(BOOL)arg1; // IMP: 0x2fbef4
- (BOOL)invalidated; // IMP: 0x2fbf00
- (void)setInvalidated:(BOOL)arg1; // IMP: 0x2fbf0c
@end

// Binary Class Addr: 0x886268 | Module: DY778/LiveUI | Size: 56 bytes
@interface DY778LiveRoomPlayerProbe : NSObject {
@public
    BOOL _emptyPreload; // +0x8 (1B)
    NSString *_roomID; // +0x10 (8B)
    NSString *_streamData; // +0x18 (8B)
    id _guard; // +0x20 (8B)
    id _stream; // +0x28 (8B)
    id _player; // +0x30 (8B)
}
@property (nonatomic, weak) id guard;
@property (nonatomic, weak) id stream;
@property (nonatomic, weak) id player;
@property (nonatomic, copy) NSString *roomID;
@property (nonatomic, copy) NSString *streamData;
@property (nonatomic) BOOL emptyPreload;
@property (nonatomic, readonly) BOOL stopped;
@property (nonatomic, assign, readonly) NSNumber *rendered;
+ (id)captureFromOwner:(id)arg1 room:(id)arg2; // IMP: 0x2fa178
+ (id)captureForRetirementFromOwner:(id)arg1 room:(id)arg2; // IMP: 0x2fa2e8
- (BOOL)matchesOwner:(id)arg1 room:(id)arg2; // IMP: 0x2fa9cc
- (BOOL)emptyPreloadStillStopped; // IMP: 0x2fabf8
- (BOOL)stopped; // IMP: 0x2fad40
- (id)rendered; // IMP: 0x2faf00
- (id)roomID; // IMP: 0x2fafa8
- (void)setRoomID:(id)arg1; // IMP: 0x2fafac
- (id)streamData; // IMP: 0x2fafb0
- (void)setStreamData:(id)arg1; // IMP: 0x2fafb4
- (id)guard; // IMP: 0x2fafb8
- (void)setGuard:(id)arg1; // IMP: 0x2fafcc
- (id)stream; // IMP: 0x2fafd0
- (void)setStream:(id)arg1; // IMP: 0x2fafe4
- (id)player; // IMP: 0x2fafe8
- (void)setPlayer:(id)arg1; // IMP: 0x2faffc
- (BOOL)emptyPreload; // IMP: 0x2fb000
- (void)setEmptyPreload:(BOOL)arg1; // IMP: 0x2fb004
@end

// Binary Class Addr: 0x8862b8 | Module: DY778/LiveUI | Size: 16 bytes
@interface DY778LiveToolsLongPress : UILongPressGestureRecognizer {
@public
    NSMutableSet *_contacts; // +0x8 (8B)
}
@property (nonatomic, strong) NSMutableSet *contacts;
- (void)reset; // IMP: 0x2fec70
- (void)touchesBegan:(id)arg1 withEvent:(id)arg2; // IMP: 0x2fecb8
- (void)touchesEnded:(id)arg1 withEvent:(id)arg2; // IMP: 0x2fed8c
- (BOOL)canPreventGestureRecognizer:(id)arg1; // IMP: 0x2fedf0
- (id)contacts; // IMP: 0x2fee40
- (void)setContacts:(id)arg1; // IMP: 0x2fee4c
@end

// Binary Class Addr: 0x886308 | Module: DY778/LiveUI | Size: 176 bytes
@interface DY778LiveToolsState : NSObject <UIGestureRecognizerDelegate> {
@public
    BOOL _guestNoticePending; // +0x8 (1B)
    BOOL _refreshingRoom; // +0x9 (1B)
    BOOL _active; // +0xa (1B)
    BOOL _scheduleActive; // +0xb (1B)
    BOOL _gestureArmed; // +0xc (1B)
    BOOL _editorPending; // +0xd (1B)
    BOOL _preserveIdentityOnDeactivate; // +0xe (1B)
    NSString *_guestNoticeRoomID; // +0x10 (8B)
    UIViewController *_owner; // +0x18 (8B)
    UILongPressGestureRecognizer *_gesture; // +0x20 (8B)
    DY778LiveFloatingButton *_entryButton; // +0x28 (8B)
    DY778LiveToolsEditorController *_editor; // +0x30 (8B)
    NSTimer *_timer; // +0x38 (8B)
    NSTimer *_roomRefreshTimer; // +0x40 (8B)
    double _lastRoomRefresh; // +0x48 (8B)
    NSString *_roomID; // +0x50 (8B)
    NSString *_preservedIdentityRoomID; // +0x58 (8B)
    NSString *_accountID; // +0x60 (8B)
    NSString *_scheduleText; // +0x68 (8B)
    NSArray *_schedulePresets; // +0x70 (8B)
    NSUInteger _sendMode; // +0x78 (8B)
    NSUInteger _scheduleIndex; // +0x80 (8B)
    double _scheduleInterval; // +0x88 (8B)
    NSUInteger _generation; // +0x90 (8B)
    NSUInteger _sentCount; // +0x98 (8B)
    CGSize _lastRoomSize; // +0xa0 (16B)
}
@property (nonatomic, copy) NSString *guestNoticeRoomID;
@property (nonatomic, weak) UIViewController *owner;
@property (nonatomic, strong) UILongPressGestureRecognizer *gesture;
@property (nonatomic, strong) DY778LiveFloatingButton *entryButton;
@property (nonatomic, weak) DY778LiveToolsEditorController *editor;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, strong) NSTimer *roomRefreshTimer;
@property (nonatomic) BOOL guestNoticePending;
@property (nonatomic) BOOL refreshingRoom;
@property (nonatomic) double lastRoomRefresh;
@property (nonatomic) CGSize lastRoomSize;
@property (nonatomic, copy) NSString *roomID;
@property (nonatomic, copy) NSString *preservedIdentityRoomID;
@property (nonatomic, copy) NSString *accountID;
@property (nonatomic, copy) NSString *scheduleText;
@property (nonatomic, copy) NSArray *schedulePresets;
@property (nonatomic) NSUInteger sendMode;
@property (nonatomic) NSUInteger scheduleIndex;
@property (nonatomic) double scheduleInterval;
@property (nonatomic) NSUInteger generation;
@property (nonatomic) NSUInteger sentCount;
@property (nonatomic) BOOL active;
@property (nonatomic) BOOL scheduleActive;
@property (nonatomic) BOOL gestureArmed;
@property (nonatomic) BOOL editorPending;
@property (nonatomic) BOOL preserveIdentityOnDeactivate;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithOwner:(id)arg1; // IMP: 0x2fef00
- (void)dealloc; // IMP: 0x2fefa0
- (void)activate; // IMP: 0x2ff04c
- (void)enterRoom:(id)arg1; // IMP: 0x2ff284
- (void)deactivate; // IMP: 0x2ff3fc
- (void)leaveRoom; // IMP: 0x2ff6b0
- (void)closeRoomKeepingIdentity; // IMP: 0x2ff710
- (void)temporarilyDisappear; // IMP: 0x2ff750
- (void)refreshAfterLayout; // IMP: 0x2ff8a4
- (void)refresh; // IMP: 0x2ff93c
- (void)refreshRoom; // IMP: 0x2ff9f4
- (void)openEditor; // IMP: 0x3014d0
- (void)startScheduleWithText:(id)arg1 interval:(double)arg2; // IMP: 0x3018fc
- (id)intervalText:(double)arg1; // IMP: 0x301e40
- (void)sendScheduledText; // IMP: 0x301e6c
- (void)stopSchedule; // IMP: 0x30235c
- (void)handleGesture:(id)arg1; // IMP: 0x3023c0
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x30246c
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x302568
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x3025d0
- (BOOL)gestureRecognizer:(id)arg1 shouldBeRequiredToFailByGestureRecognizer:(id)arg2; // IMP: 0x3025d8
- (id)guestNoticeRoomID; // IMP: 0x302620
- (void)setGuestNoticeRoomID:(id)arg1; // IMP: 0x302624
- (id)owner; // IMP: 0x302628
- (void)setOwner:(id)arg1; // IMP: 0x30263c
- (id)gesture; // IMP: 0x302640
- (void)setGesture:(id)arg1; // IMP: 0x302644
- (id)entryButton; // IMP: 0x302660
- (void)setEntryButton:(id)arg1; // IMP: 0x302664
- (id)editor; // IMP: 0x302680
- (void)setEditor:(id)arg1; // IMP: 0x302694
- (id)timer; // IMP: 0x302698
- (void)setTimer:(id)arg1; // IMP: 0x30269c
- (id)roomRefreshTimer; // IMP: 0x3026b8
- (void)setRoomRefreshTimer:(id)arg1; // IMP: 0x3026bc
- (BOOL)guestNoticePending; // IMP: 0x3026d8
- (void)setGuestNoticePending:(BOOL)arg1; // IMP: 0x3026dc
- (BOOL)refreshingRoom; // IMP: 0x3026e0
- (void)setRefreshingRoom:(BOOL)arg1; // IMP: 0x3026e4
- (double)lastRoomRefresh; // IMP: 0x3026e8
- (void)setLastRoomRefresh:(double)arg1; // IMP: 0x3026ec
- (CGSize)lastRoomSize; // IMP: 0x3026f0
- (void)setLastRoomSize:(CGSize)arg1; // IMP: 0x3026f8
- (id)roomID; // IMP: 0x302700
- (void)setRoomID:(id)arg1; // IMP: 0x302704
- (id)preservedIdentityRoomID; // IMP: 0x302708
- (void)setPreservedIdentityRoomID:(id)arg1; // IMP: 0x30270c
- (id)accountID; // IMP: 0x302710
- (void)setAccountID:(id)arg1; // IMP: 0x302714
- (id)scheduleText; // IMP: 0x302718
- (void)setScheduleText:(id)arg1; // IMP: 0x30271c
- (id)schedulePresets; // IMP: 0x302720
- (void)setSchedulePresets:(id)arg1; // IMP: 0x302724
- (NSUInteger)sendMode; // IMP: 0x302728
- (void)setSendMode:(NSUInteger)arg1; // IMP: 0x30272c
- (NSUInteger)scheduleIndex; // IMP: 0x302730
- (void)setScheduleIndex:(NSUInteger)arg1; // IMP: 0x302734
- (double)scheduleInterval; // IMP: 0x302738
- (void)setScheduleInterval:(double)arg1; // IMP: 0x30273c
- (NSUInteger)generation; // IMP: 0x302740
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x302744
- (NSUInteger)sentCount; // IMP: 0x302748
- (void)setSentCount:(NSUInteger)arg1; // IMP: 0x30274c
- (BOOL)active; // IMP: 0x302750
- (void)setActive:(BOOL)arg1; // IMP: 0x302754
- (BOOL)scheduleActive; // IMP: 0x302758
- (void)setScheduleActive:(BOOL)arg1; // IMP: 0x30275c
- (BOOL)gestureArmed; // IMP: 0x302760
- (void)setGestureArmed:(BOOL)arg1; // IMP: 0x302764
- (BOOL)editorPending; // IMP: 0x302768
- (void)setEditorPending:(BOOL)arg1; // IMP: 0x30276c
- (BOOL)preserveIdentityOnDeactivate; // IMP: 0x302770
- (void)setPreserveIdentityOnDeactivate:(BOOL)arg1; // IMP: 0x302774
@end

// Binary Class Addr: 0x886358 | Module: DY778/LiveUI | Size: 72 bytes
@interface DY778LiveRoomRoute : NSObject {
@public
    BOOL _sourceExited; // +0x8 (1B)
    BOOL _stopped; // +0x9 (1B)
    BOOL _didArrive; // +0xa (1B)
    BOOL _userClosed; // +0xb (1B)
    BOOL _started; // +0xc (1B)
    id _aisle; // +0x10 (8B)
    id _result; // +0x18 (8B)
    DY778RoomHistory *_history; // +0x20 (8B)
    NSDictionary *_target; // +0x28 (8B)
    NSError *_failure; // +0x30 (8B)
    double _deadline; // +0x38 (8B)
    double _visibleSince; // +0x40 (8B)
}
@property (nonatomic, strong) id aisle;
@property (nonatomic, strong) id result;
@property (nonatomic, weak) DY778RoomHistory *history;
@property (nonatomic, copy) NSDictionary *target;
@property (nonatomic, strong) NSError *failure;
@property (nonatomic) BOOL stopped;
@property (nonatomic) BOOL didArrive;
@property (nonatomic) BOOL userClosed;
@property (nonatomic) BOOL sourceExited;
@property (nonatomic) BOOL started;
@property (nonatomic) double deadline;
@property (nonatomic) double visibleSince;
@property (nonatomic, readonly) BOOL arrived;
@property (nonatomic, readonly) BOOL finished;
@property (nonatomic, readonly) BOOL sourceAvailable;
@property (nonatomic, assign, readonly) NSError *error;
+ (id)startIssueFrom:(id)arg1; // IMP: 0x2fdd3c
+ (BOOL)canStartFrom:(id)arg1; // IMP: 0x2fe0d0
+ (id)startFrom:(id)arg1 target:(id)arg2; // IMP: 0x2fe0fc
- (BOOL)sourceAvailable; // IMP: 0x2fcb1c
- (BOOL)finished; // IMP: 0x2fcb48
- (BOOL)arrived; // IMP: 0x2fcb7c
- (id)error; // IMP: 0x2fd180
- (void)check; // IMP: 0x2fd258
- (void)fail:(id)arg1; // IMP: 0x2fd5d4
- (void)cancel; // IMP: 0x2fd610
- (BOOL)sourceExited; // IMP: 0x2fd91c
- (void)setSourceExited:(BOOL)arg1; // IMP: 0x2fd920
- (id)aisle; // IMP: 0x2fd924
- (void)setAisle:(id)arg1; // IMP: 0x2fd928
- (id)result; // IMP: 0x2fd944
- (void)setResult:(id)arg1; // IMP: 0x2fd948
- (id)history; // IMP: 0x2fd964
- (void)setHistory:(id)arg1; // IMP: 0x2fd978
- (id)target; // IMP: 0x2fd97c
- (void)setTarget:(id)arg1; // IMP: 0x2fd980
- (id)failure; // IMP: 0x2fd984
- (void)setFailure:(id)arg1; // IMP: 0x2fd988
- (BOOL)stopped; // IMP: 0x2fd9a4
- (void)setStopped:(BOOL)arg1; // IMP: 0x2fd9a8
- (BOOL)didArrive; // IMP: 0x2fd9ac
- (void)setDidArrive:(BOOL)arg1; // IMP: 0x2fd9b0
- (BOOL)userClosed; // IMP: 0x2fd9b4
- (void)setUserClosed:(BOOL)arg1; // IMP: 0x2fd9b8
- (BOOL)started; // IMP: 0x2fd9bc
- (void)setStarted:(BOOL)arg1; // IMP: 0x2fd9c0
- (double)deadline; // IMP: 0x2fd9c4
- (void)setDeadline:(double)arg1; // IMP: 0x2fd9c8
- (double)visibleSince; // IMP: 0x2fd9cc
- (void)setVisibleSince:(double)arg1; // IMP: 0x2fd9d0
@end

// Binary Class Addr: 0x886380 | Module: DY778/LiveUI | Size: 272 bytes
@interface DY778LiveToolsEditorController : UIViewController <UITableViewDataSource, UITableViewDelegate, UITextViewDelegate> {
@public
    BOOL _scheduleActive; // +0x8 (1B)
    BOOL _composing; // +0x9 (1B)
    BOOL _closing; // +0xa (1B)
    NSString *_initialText; // +0x10 (8B)
    double _initialInterval; // +0x18 (8B)
    id /* block */ _startAction; // +0x20 (8B)
    id /* block */ _stopAction; // +0x28 (8B)
    NSMutableArray *_presets; // +0x30 (8B)
    NSString *_selectedText; // +0x38 (8B)
    UISegmentedControl *_sendMode; // +0x40 (8B)
    UILabel *_modeHint; // +0x48 (8B)
    NSString *_editingText; // +0x50 (8B)
    UIView *_card; // +0x58 (8B)
    UIScrollView *_scrollView; // +0x60 (8B)
    NSLayoutConstraint *_scrollBottom; // +0x68 (8B)
    UIStackView *_body; // +0x70 (8B)
    UIStackView *_browser; // +0x78 (8B)
    UIStackView *_composer; // +0x80 (8B)
    UILabel *_titleLabel; // +0x88 (8B)
    UIButton *_addButton; // +0x90 (8B)
    UITableView *_tableView; // +0x98 (8B)
    NSLayoutConstraint *_tableHeight; // +0xa0 (8B)
    UILabel *_listLabel; // +0xa8 (8B)
    UIButton *_editButton; // +0xb0 (8B)
    UIButton *_deleteButton; // +0xb8 (8B)
    UITextView *_textView; // +0xc0 (8B)
    UILabel *_placeholder; // +0xc8 (8B)
    UILabel *_textCount; // +0xd0 (8B)
    UIButton *_saveButton; // +0xd8 (8B)
    UITextField *_intervalField; // +0xe0 (8B)
    UISegmentedControl *_quickIntervals; // +0xe8 (8B)
    UILabel *_intervalHint; // +0xf0 (8B)
    UILabel *_statusLabel; // +0xf8 (8B)
    UIButton *_startButton; // +0x100 (8B)
    UIButton *_stopButton; // +0x108 (8B)
}
@property (nonatomic, strong) NSMutableArray *presets;
@property (nonatomic, copy) NSString *selectedText;
@property (nonatomic, strong) UISegmentedControl *sendMode;
@property (nonatomic, strong) UILabel *modeHint;
@property (nonatomic, copy) NSString *editingText;
@property (nonatomic) BOOL composing;
@property (nonatomic) BOOL closing;
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) NSLayoutConstraint *scrollBottom;
@property (nonatomic, strong) UIStackView *body;
@property (nonatomic, strong) UIStackView *browser;
@property (nonatomic, strong) UIStackView *composer;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIButton *addButton;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSLayoutConstraint *tableHeight;
@property (nonatomic, strong) UILabel *listLabel;
@property (nonatomic, strong) UIButton *editButton;
@property (nonatomic, strong) UIButton *deleteButton;
@property (nonatomic, strong) UITextView *textView;
@property (nonatomic, strong) UILabel *placeholder;
@property (nonatomic, strong) UILabel *textCount;
@property (nonatomic, strong) UIButton *saveButton;
@property (nonatomic, strong) UITextField *intervalField;
@property (nonatomic, strong) UISegmentedControl *quickIntervals;
@property (nonatomic, strong) UILabel *intervalHint;
@property (nonatomic, strong) UILabel *statusLabel;
@property (nonatomic, strong) UIButton *startButton;
@property (nonatomic, strong) UIButton *stopButton;
@property (nonatomic, copy) NSString *initialText;
@property (nonatomic) double initialInterval;
@property (nonatomic) BOOL scheduleActive;
@property (nonatomic, copy) id /* block */ startAction;
@property (nonatomic, copy) id /* block */ stopAction;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)label:(id)arg1 style:(id)arg2 color:(id)arg3; // IMP: 0x304e70
- (id)stack:(id)arg1 vertical:(BOOL)arg2; // IMP: 0x304ef0
- (id)button:(id)arg1 primary:(BOOL)arg2 action:(SEL)arg3; // IMP: 0x304f50
- (void)viewDidLoad; // IMP: 0x3050e8
- (id)makeBrowser; // IMP: 0x3060cc
- (id)makeComposer; // IMP: 0x306ea4
- (void)persistPresets; // IMP: 0x3074d0
- (void)reloadPresets; // IMP: 0x307550
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x3077bc
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x3077e8
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x307a5c
- (void)addPreset; // IMP: 0x307b20
- (void)editSelected; // IMP: 0x307b88
- (void)beginCompose:(id)arg1; // IMP: 0x307be0
- (void)cancelCompose; // IMP: 0x307d70
- (void)savePreset; // IMP: 0x307e70
- (void)deleteSelected; // IMP: 0x30807c
- (void)textViewDidChange:(id)arg1; // IMP: 0x308124
- (BOOL)readInterval:(double *)arg1; // IMP: 0x30834c
- (void)intervalChanged; // IMP: 0x30842c
- (void)quickIntervalChanged; // IMP: 0x3085fc
- (void)setScheduleActive:(BOOL)arg1; // IMP: 0x3086b8
- (void)updateModeHint; // IMP: 0x3086f4
- (void)updateStatus; // IMP: 0x308768
- (void)endInput; // IMP: 0x308808
- (void)keyboardChanged:(id)arg1; // IMP: 0x308830
- (void)start; // IMP: 0x308a58
- (void)stop; // IMP: 0x308bd4
- (void)close; // IMP: 0x308c58
- (void)dealloc; // IMP: 0x308cb8
- (id)initialText; // IMP: 0x308d08
- (void)setInitialText:(id)arg1; // IMP: 0x308d14
- (double)initialInterval; // IMP: 0x308d20
- (void)setInitialInterval:(double)arg1; // IMP: 0x308d2c
- (BOOL)scheduleActive; // IMP: 0x308d38
- (id /* block */)startAction; // IMP: 0x308d44
- (void)setStartAction:(id /* block */)arg1; // IMP: 0x308d50
- (id /* block */)stopAction; // IMP: 0x308d5c
- (void)setStopAction:(id /* block */)arg1; // IMP: 0x308d68
- (id)presets; // IMP: 0x308d74
- (void)setPresets:(id)arg1; // IMP: 0x308d80
- (id)selectedText; // IMP: 0x308dac
- (void)setSelectedText:(id)arg1; // IMP: 0x308db8
- (id)sendMode; // IMP: 0x308dc4
- (void)setSendMode:(id)arg1; // IMP: 0x308dd0
- (id)modeHint; // IMP: 0x308dfc
- (void)setModeHint:(id)arg1; // IMP: 0x308e08
- (id)editingText; // IMP: 0x308e34
- (void)setEditingText:(id)arg1; // IMP: 0x308e40
- (BOOL)composing; // IMP: 0x308e4c
- (void)setComposing:(BOOL)arg1; // IMP: 0x308e58
- (BOOL)closing; // IMP: 0x308e64
- (void)setClosing:(BOOL)arg1; // IMP: 0x308e70
- (id)card; // IMP: 0x308e7c
- (void)setCard:(id)arg1; // IMP: 0x308e88
- (id)scrollView; // IMP: 0x308eb4
- (void)setScrollView:(id)arg1; // IMP: 0x308ec0
- (id)scrollBottom; // IMP: 0x308eec
- (void)setScrollBottom:(id)arg1; // IMP: 0x308ef8
- (id)body; // IMP: 0x308f24
- (void)setBody:(id)arg1; // IMP: 0x308f30
- (id)browser; // IMP: 0x308f5c
- (void)setBrowser:(id)arg1; // IMP: 0x308f68
- (id)composer; // IMP: 0x308f94
- (void)setComposer:(id)arg1; // IMP: 0x308fa0
- (id)titleLabel; // IMP: 0x308fcc
- (void)setTitleLabel:(id)arg1; // IMP: 0x308fd8
- (id)addButton; // IMP: 0x309004
- (void)setAddButton:(id)arg1; // IMP: 0x309010
- (id)tableView; // IMP: 0x30903c
- (void)setTableView:(id)arg1; // IMP: 0x309048
- (id)tableHeight; // IMP: 0x309074
- (void)setTableHeight:(id)arg1; // IMP: 0x309080
- (id)listLabel; // IMP: 0x3090ac
- (void)setListLabel:(id)arg1; // IMP: 0x3090b8
- (id)editButton; // IMP: 0x3090e4
- (void)setEditButton:(id)arg1; // IMP: 0x3090f0
- (id)deleteButton; // IMP: 0x30911c
- (void)setDeleteButton:(id)arg1; // IMP: 0x309128
- (id)textView; // IMP: 0x309154
- (void)setTextView:(id)arg1; // IMP: 0x309160
- (id)placeholder; // IMP: 0x30918c
- (void)setPlaceholder:(id)arg1; // IMP: 0x309198
- (id)textCount; // IMP: 0x3091c4
- (void)setTextCount:(id)arg1; // IMP: 0x3091d0
- (id)saveButton; // IMP: 0x3091fc
- (void)setSaveButton:(id)arg1; // IMP: 0x309208
- (id)intervalField; // IMP: 0x309234
- (void)setIntervalField:(id)arg1; // IMP: 0x309240
- (id)quickIntervals; // IMP: 0x30926c
- (void)setQuickIntervals:(id)arg1; // IMP: 0x309278
- (id)intervalHint; // IMP: 0x3092a4
- (void)setIntervalHint:(id)arg1; // IMP: 0x3092b0
- (id)statusLabel; // IMP: 0x3092dc
- (void)setStatusLabel:(id)arg1; // IMP: 0x3092e8
- (id)startButton; // IMP: 0x309314
- (void)setStartButton:(id)arg1; // IMP: 0x309320
- (id)stopButton; // IMP: 0x30934c
- (void)setStopButton:(id)arg1; // IMP: 0x309358
@end

// Binary Class Addr: 0x8863f8 | Module: DY778/Radar | Size: 48 bytes
@interface DY778RadarLinkResolver : NSObject <NSURLSessionDataDelegate> {
@public
    id /* block */ _completion; // +0x8 (8B)
    id /* block */ _current; // +0x10 (8B)
    NSURLSession *_session; // +0x18 (8B)
    NSURLSessionDataTask *_task; // +0x20 (8B)
    NSUInteger _redirects; // +0x28 (8B)
}
@property (nonatomic, copy) id /* block */ completion;
@property (nonatomic, copy) id /* block */ current;
@property (nonatomic, strong) NSURLSession *session;
@property (nonatomic, strong) NSURLSessionDataTask *task;
@property (nonatomic) NSUInteger redirects;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)open:(id)arg1 current:(id /* block */)arg2 completion:(id /* block */)arg3; // IMP: 0x309ff8
- (void)finish:(id)arg1 error:(id)arg2; // IMP: 0x30a178
- (void)cancel; // IMP: 0x30a224
- (void)URLSession:(id)arg1 task:(id)arg2 willPerformHTTPRedirection:(id)arg3 newRequest:(id)arg4 completionHandler:(id /* block */)arg5; // IMP: 0x30a26c
- (void)URLSession:(id)arg1 dataTask:(id)arg2 didReceiveResponse:(id)arg3 completionHandler:(id /* block */)arg4; // IMP: 0x30a444
- (void)URLSession:(id)arg1 task:(id)arg2 didCompleteWithError:(id)arg3; // IMP: 0x30a53c
- (id /* block */)completion; // IMP: 0x30a5a8
- (void)setCompletion:(id /* block */)arg1; // IMP: 0x30a5ac
- (id /* block */)current; // IMP: 0x30a5b0
- (void)setCurrent:(id /* block */)arg1; // IMP: 0x30a5b4
- (id)session; // IMP: 0x30a5b8
- (void)setSession:(id)arg1; // IMP: 0x30a5bc
- (id)task; // IMP: 0x30a5d8
- (void)setTask:(id)arg1; // IMP: 0x30a5dc
- (NSUInteger)redirects; // IMP: 0x30a5f8
- (void)setRedirects:(NSUInteger)arg1; // IMP: 0x30a5fc
@end

// Binary Class Addr: 0x886448 | Module: DY778/Radar | Size: 80 bytes
@interface DY778RadarLookupRequest : NSObject {
@public
    BOOL _finished; // +0x8 (1B)
    NSString *_account; // +0x10 (8B)
    NSUInteger _accountGeneration; // +0x18 (8B)
    NSString *_owner; // +0x20 (8B)
    NSString *_handle; // +0x28 (8B)
    NSString *_searchID; // +0x30 (8B)
    id /* block */ _completion; // +0x38 (8B)
    id _manager; // +0x40 (8B)
    NSUInteger _recognized; // +0x48 (8B)
}
@property (nonatomic, copy) NSString *account;
@property (nonatomic) NSUInteger accountGeneration;
@property (nonatomic, copy) NSString *owner;
@property (nonatomic, copy) NSString *handle;
@property (nonatomic, copy) NSString *searchID;
@property (nonatomic, copy) id /* block */ completion;
@property (nonatomic, strong) id manager;
@property (nonatomic) NSUInteger recognized;
@property (nonatomic) BOOL finished;
- (BOOL)current; // IMP: 0x30a624
- (void)finish:(id)arg1 error:(id)arg2; // IMP: 0x30a69c
- (void)profile:(id)arg1; // IMP: 0x30a740
- (void)link:(id)arg1; // IMP: 0x30a7c4
- (void)nativePage:(NSUInteger)arg1; // IMP: 0x30a888
- (void)rawPage:(NSUInteger)arg1 cursor:(id)arg2; // IMP: 0x30aa30
- (id)account; // IMP: 0x30ab34
- (void)setAccount:(id)arg1; // IMP: 0x30ab38
- (NSUInteger)accountGeneration; // IMP: 0x30ab3c
- (void)setAccountGeneration:(NSUInteger)arg1; // IMP: 0x30ab40
- (id)owner; // IMP: 0x30ab44
- (void)setOwner:(id)arg1; // IMP: 0x30ab48
- (id)handle; // IMP: 0x30ab4c
- (void)setHandle:(id)arg1; // IMP: 0x30ab50
- (id)searchID; // IMP: 0x30ab54
- (void)setSearchID:(id)arg1; // IMP: 0x30ab58
- (id /* block */)completion; // IMP: 0x30ab5c
- (void)setCompletion:(id /* block */)arg1; // IMP: 0x30ab60
- (id)manager; // IMP: 0x30ab64
- (void)setManager:(id)arg1; // IMP: 0x30ab68
- (NSUInteger)recognized; // IMP: 0x30ab84
- (void)setRecognized:(NSUInteger)arg1; // IMP: 0x30ab88
- (BOOL)finished; // IMP: 0x30ab8c
- (void)setFinished:(BOOL)arg1; // IMP: 0x30ab90
@end

// Binary Class Addr: 0x886498 | Module: DY778/Radar | Size: 8 bytes
@interface DY778RadarApi : NSObject {
@public
}
+ (void)profile:(id)arg1 owner:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x30bb08
+ (void)resolveHandle:(id)arg1 owner:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x30bb1c
+ (void)resolveInput:(id)arg1 mode:(NSInteger)arg2 owner:(id)arg3 completion:(id /* block */)arg4; // IMP: 0x30bb2c
+ (void)friendsForOwner:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x30c00c
+ (void)likes:(id)arg1 cursor:(id)arg2 owner:(id)arg3 completion:(id /* block */)arg4; // IMP: 0x30c09c
@end

// Binary Class Addr: 0x886538 | Module: DY778/Radar | Size: 96 bytes
@interface DY778RadarRequest : NSObject {
@public
    BOOL _finished; // +0x8 (1B)
    NSString *_url; // +0x10 (8B)
    NSDictionary *_params; // +0x18 (8B)
    NSString *_owner; // +0x20 (8B)
    NSString *_account; // +0x28 (8B)
    NSUInteger _accountGeneration; // +0x30 (8B)
    id /* block */ _completion; // +0x38 (8B)
    id _task; // +0x40 (8B)
    id /* block */ _start; // +0x48 (8B)
    id /* block */ _cancellation; // +0x50 (8B)
    NSTimer *_deadline; // +0x58 (8B)
}
@property (nonatomic, copy) NSString *url;
@property (nonatomic, copy) NSDictionary *params;
@property (nonatomic, copy) NSString *owner;
@property (nonatomic, copy) NSString *account;
@property (nonatomic) NSUInteger accountGeneration;
@property (nonatomic, copy) id /* block */ completion;
@property (nonatomic, strong) id task;
@property (nonatomic, copy) id /* block */ start;
@property (nonatomic, copy) id /* block */ cancellation;
@property (nonatomic, strong) NSTimer *deadline;
@property (nonatomic) BOOL finished;
- (id)url; // IMP: 0x313d38
- (void)setUrl:(id)arg1; // IMP: 0x313d3c
- (id)params; // IMP: 0x313d40
- (void)setParams:(id)arg1; // IMP: 0x313d44
- (id)owner; // IMP: 0x313d48
- (void)setOwner:(id)arg1; // IMP: 0x313d4c
- (id)account; // IMP: 0x313d50
- (void)setAccount:(id)arg1; // IMP: 0x313d54
- (NSUInteger)accountGeneration; // IMP: 0x313d58
- (void)setAccountGeneration:(NSUInteger)arg1; // IMP: 0x313d5c
- (id /* block */)completion; // IMP: 0x313d60
- (void)setCompletion:(id /* block */)arg1; // IMP: 0x313d64
- (id)task; // IMP: 0x313d68
- (void)setTask:(id)arg1; // IMP: 0x313d6c
- (id /* block */)start; // IMP: 0x313d88
- (void)setStart:(id /* block */)arg1; // IMP: 0x313d8c
- (id /* block */)cancellation; // IMP: 0x313d90
- (void)setCancellation:(id /* block */)arg1; // IMP: 0x313d94
- (id)deadline; // IMP: 0x313d98
- (void)setDeadline:(id)arg1; // IMP: 0x313d9c
- (BOOL)finished; // IMP: 0x313db8
- (void)setFinished:(BOOL)arg1; // IMP: 0x313dbc
@end

// Binary Class Addr: 0x886560 | Module: DY778/Radar | Size: 40 bytes
@interface DY778RadarNetwork : NSObject {
@public
    NSMutableArray *_queue; // +0x8 (8B)
    DY778RadarRequest *_active; // +0x10 (8B)
    NSTimer *_pumpTimer; // +0x18 (8B)
    double _lastStarted; // +0x20 (8B)
}
@property (nonatomic, strong) NSMutableArray *queue;
@property (nonatomic, strong) DY778RadarRequest *active;
@property (nonatomic, strong) NSTimer *pumpTimer;
@property (nonatomic) double lastStarted;
+ (id)shared; // IMP: 0x315848
- (id)init; // IMP: 0x313df8
- (void)get:(id)arg1 parameters:(id)arg2 owner:(id)arg3 completion:(id /* block */)arg4; // IMP: 0x313ea4
- (void)perform:(id)arg1 owner:(id)arg2 start:(id /* block */)arg3 completion:(id /* block */)arg4; // IMP: 0x313f24
- (void)cancelRequest:(id)arg1; // IMP: 0x313fa4
- (void)enqueue:(id)arg1; // IMP: 0x314018
- (void)pump; // IMP: 0x314144
- (void)beginNext; // IMP: 0x3142f0
- (void)finish:(id)arg1 value:(id)arg2 error:(id)arg3; // IMP: 0x314940
- (void)cancelOwner:(id)arg1; // IMP: 0x314cd4
- (void)cancelAll; // IMP: 0x314ed8
- (void)accountChanged; // IMP: 0x315008
- (id)queue; // IMP: 0x315208
- (void)setQueue:(id)arg1; // IMP: 0x31520c
- (id)active; // IMP: 0x315228
- (void)setActive:(id)arg1; // IMP: 0x31522c
- (id)pumpTimer; // IMP: 0x315248
- (void)setPumpTimer:(id)arg1; // IMP: 0x31524c
- (double)lastStarted; // IMP: 0x315268
- (void)setLastStarted:(double)arg1; // IMP: 0x31526c
@end

// Binary Class Addr: 0x8865b0 | Module: DY778/Radar | Size: 8 bytes
@interface DY778RadarStore : NSObject {
@public
}
@property (nonatomic, readonly, copy) NSString *accountID;
@property (nonatomic, readonly, copy) NSArray *targets;
@property (nonatomic, readonly, copy) NSArray *records;
@property (nonatomic, readonly, copy) NSDictionary *options;
@property (nonatomic, readonly, copy) NSString *storageError;
+ (id)shared; // IMP: 0x315a7c
- (id)accountID; // IMP: 0x3158d0
- (id)targets; // IMP: 0x315908
- (id)records; // IMP: 0x31596c
- (id)options; // IMP: 0x315970
- (id)storageError; // IMP: 0x31597c
- (void)activateAccount:(id)arg1; // IMP: 0x315988
- (id)target:(id)arg1; // IMP: 0x31598c
@end

// Binary Class Addr: 0x886678 | Module: DY778/Core | Size: 56 bytes
@interface DY778RecordDurationState : NSObject {
@public
    BOOL _owned; // +0x8 (1B)
    BOOL _busy; // +0x9 (1B)
    BOOL _assetLimited; // +0xa (1B)
    BOOL _restoring; // +0xb (1B)
    BOOL _suspended; // +0xc (1B)
    id _service; // +0x10 (8B)
    id _repository; // +0x18 (8B)
    id _context; // +0x20 (8B)
    double _original; // +0x28 (8B)
    NSString *_denial; // +0x30 (8B)
}
@property (nonatomic, weak) id service;
@property (nonatomic, weak) id repository;
@property (nonatomic, weak) id context;
@property (nonatomic) double original;
@property (nonatomic, copy) NSString *denial;
@property (nonatomic) BOOL owned;
@property (nonatomic) BOOL busy;
@property (nonatomic) BOOL assetLimited;
@property (nonatomic) BOOL restoring;
@property (nonatomic) BOOL suspended;
- (id)service; // IMP: 0x316f44
- (void)setService:(id)arg1; // IMP: 0x316f58
- (id)repository; // IMP: 0x316f5c
- (void)setRepository:(id)arg1; // IMP: 0x316f70
- (id)context; // IMP: 0x316f74
- (void)setContext:(id)arg1; // IMP: 0x316f88
- (double)original; // IMP: 0x316f8c
- (void)setOriginal:(double)arg1; // IMP: 0x316f90
- (id)denial; // IMP: 0x316f94
- (void)setDenial:(id)arg1; // IMP: 0x316f98
- (BOOL)owned; // IMP: 0x316f9c
- (void)setOwned:(BOOL)arg1; // IMP: 0x316fa0
- (BOOL)busy; // IMP: 0x316fa4
- (void)setBusy:(BOOL)arg1; // IMP: 0x316fa8
- (BOOL)assetLimited; // IMP: 0x316fac
- (void)setAssetLimited:(BOOL)arg1; // IMP: 0x316fb0
- (BOOL)restoring; // IMP: 0x316fb4
- (void)setRestoring:(BOOL)arg1; // IMP: 0x316fb8
- (BOOL)suspended; // IMP: 0x316fbc
- (void)setSuspended:(BOOL)arg1; // IMP: 0x316fc0
@end

// Binary Class Addr: 0x8866c8 | Module: DY778/RedEnvelope | Size: 80 bytes
@interface DY778RETarget : NSObject {
@public
    UIControl *_control; // +0x8 (8B)
    id _lynxUI; // +0x10 (8B)
    id _eventTarget; // +0x18 (8B)
    NSArray *_cardNodes; // +0x20 (8B)
    UIView *_view; // +0x28 (8B)
    NSString *_eventName; // +0x30 (8B)
    NSUInteger _event; // +0x38 (8B)
    CGPoint _pointInView; // +0x40 (16B)
}
@property (nonatomic, strong) UIControl *control;
@property (nonatomic, strong) id lynxUI;
@property (nonatomic, strong) id eventTarget;
@property (nonatomic) CGPoint pointInView;
@property (nonatomic, copy) NSArray *cardNodes;
@property (nonatomic, strong) UIView *view;
@property (nonatomic, copy) NSString *eventName;
@property (nonatomic) NSUInteger event;
- (id)control; // IMP: 0x3194a4
- (void)setControl:(id)arg1; // IMP: 0x3194a8
- (id)lynxUI; // IMP: 0x3194c4
- (void)setLynxUI:(id)arg1; // IMP: 0x3194c8
- (id)eventTarget; // IMP: 0x3194e4
- (void)setEventTarget:(id)arg1; // IMP: 0x3194e8
- (CGPoint)pointInView; // IMP: 0x319504
- (void)setPointInView:(CGPoint)arg1; // IMP: 0x31950c
- (id)cardNodes; // IMP: 0x319514
- (void)setCardNodes:(id)arg1; // IMP: 0x319518
- (id)view; // IMP: 0x31951c
- (void)setView:(id)arg1; // IMP: 0x319520
- (id)eventName; // IMP: 0x31953c
- (void)setEventName:(id)arg1; // IMP: 0x319540
- (NSUInteger)event; // IMP: 0x319544
- (void)setEvent:(NSUInteger)arg1; // IMP: 0x319548
@end

// Binary Class Addr: 0x886718 | Module: DY778/RedEnvelope | Size: 72 bytes
@interface DY778REScan : NSObject {
@public
    BOOL _complete; // +0x8 (1B)
    BOOL _failed; // +0x9 (1B)
    BOOL _visiblePrice; // +0xa (1B)
    BOOL _rushLabel; // +0xb (1B)
    BOOL _incompatibleLabel; // +0xc (1B)
    BOOL _ticketSatisfied; // +0xd (1B)
    BOOL _explicitlyFree; // +0xe (1B)
    NSUInteger _labelCount; // +0x10 (8B)
    NSUInteger _rawTargets; // +0x18 (8B)
    NSUInteger _hitMisses; // +0x20 (8B)
    NSMutableArray *_targets; // +0x28 (8B)
    NSString *_conditionText; // +0x30 (8B)
    /* anonymous struct */ void *_proof; // +0x38 (16B)
}
@property (nonatomic, assign) /* anonymous struct */ void *proof;
@property (nonatomic) BOOL complete;
@property (nonatomic) BOOL failed;
@property (nonatomic) BOOL visiblePrice;
@property (nonatomic) BOOL rushLabel;
@property (nonatomic) BOOL incompatibleLabel;
@property (nonatomic) BOOL ticketSatisfied;
@property (nonatomic) BOOL explicitlyFree;
@property (nonatomic) NSUInteger labelCount;
@property (nonatomic) NSUInteger rawTargets;
@property (nonatomic) NSUInteger hitMisses;
@property (nonatomic, strong) NSMutableArray *targets;
@property (nonatomic, copy) NSString *conditionText;
- (/* anonymous struct */ void *)proof; // IMP: 0x319578
- (void)setProof:(/* anonymous struct */ void *)arg1; // IMP: 0x319580
- (BOOL)complete; // IMP: 0x319588
- (void)setComplete:(BOOL)arg1; // IMP: 0x31958c
- (BOOL)failed; // IMP: 0x319590
- (void)setFailed:(BOOL)arg1; // IMP: 0x319594
- (BOOL)visiblePrice; // IMP: 0x319598
- (void)setVisiblePrice:(BOOL)arg1; // IMP: 0x31959c
- (BOOL)rushLabel; // IMP: 0x3195a0
- (void)setRushLabel:(BOOL)arg1; // IMP: 0x3195a4
- (BOOL)incompatibleLabel; // IMP: 0x3195a8
- (void)setIncompatibleLabel:(BOOL)arg1; // IMP: 0x3195ac
- (BOOL)ticketSatisfied; // IMP: 0x3195b0
- (void)setTicketSatisfied:(BOOL)arg1; // IMP: 0x3195b4
- (BOOL)explicitlyFree; // IMP: 0x3195b8
- (void)setExplicitlyFree:(BOOL)arg1; // IMP: 0x3195bc
- (NSUInteger)labelCount; // IMP: 0x3195c0
- (void)setLabelCount:(NSUInteger)arg1; // IMP: 0x3195c4
- (NSUInteger)rawTargets; // IMP: 0x3195c8
- (void)setRawTargets:(NSUInteger)arg1; // IMP: 0x3195cc
- (NSUInteger)hitMisses; // IMP: 0x3195d0
- (void)setHitMisses:(NSUInteger)arg1; // IMP: 0x3195d4
- (id)targets; // IMP: 0x3195d8
- (void)setTargets:(id)arg1; // IMP: 0x3195dc
- (id)conditionText; // IMP: 0x3195f8
- (void)setConditionText:(id)arg1; // IMP: 0x3195fc
@end

// Binary Class Addr: 0x886768 | Module: DY778/RedEnvelope | Size: 112 bytes
@interface DY778REModernPage : NSObject {
@public
    BOOL _identified; // +0x8 (1B)
    BOOL _visible; // +0x9 (1B)
    BOOL _waitsForClaim; // +0xa (1B)
    DY778REScan *_scan; // +0x10 (8B)
    id _card; // +0x18 (8B)
    id _swiper; // +0x20 (8B)
    DY778REWebPage *_webPage; // +0x28 (8B)
    NSInteger _index; // +0x30 (8B)
    NSString *_issue; // +0x38 (8B)
    NSUInteger _nodeCount; // +0x40 (8B)
    NSUInteger _cardCount; // +0x48 (8B)
    NSUInteger _invalidCards; // +0x50 (8B)
    NSUInteger _unmatchedCards; // +0x58 (8B)
    NSInteger _state; // +0x60 (8B)
    double _countdown; // +0x68 (8B)
}
@property (nonatomic, strong) DY778REScan *scan;
@property (nonatomic, strong) id card;
@property (nonatomic, strong) id swiper;
@property (nonatomic, strong) DY778REWebPage *webPage;
@property (nonatomic) NSInteger index;
@property (nonatomic, copy) NSString *issue;
@property (nonatomic) NSUInteger nodeCount;
@property (nonatomic) NSUInteger cardCount;
@property (nonatomic) NSUInteger invalidCards;
@property (nonatomic) NSUInteger unmatchedCards;
@property (nonatomic) NSInteger state;
@property (nonatomic) BOOL identified;
@property (nonatomic) BOOL visible;
@property (nonatomic) BOOL waitsForClaim;
@property (nonatomic) double countdown;
- (id)scan; // IMP: 0x319620
- (void)setScan:(id)arg1; // IMP: 0x319624
- (id)card; // IMP: 0x319640
- (void)setCard:(id)arg1; // IMP: 0x319644
- (id)swiper; // IMP: 0x319660
- (void)setSwiper:(id)arg1; // IMP: 0x319664
- (id)webPage; // IMP: 0x319680
- (void)setWebPage:(id)arg1; // IMP: 0x319684
- (NSInteger)index; // IMP: 0x3196a0
- (void)setIndex:(NSInteger)arg1; // IMP: 0x3196a4
- (id)issue; // IMP: 0x3196a8
- (void)setIssue:(id)arg1; // IMP: 0x3196ac
- (NSUInteger)nodeCount; // IMP: 0x3196b0
- (void)setNodeCount:(NSUInteger)arg1; // IMP: 0x3196b4
- (NSUInteger)cardCount; // IMP: 0x3196b8
- (void)setCardCount:(NSUInteger)arg1; // IMP: 0x3196bc
- (NSUInteger)invalidCards; // IMP: 0x3196c0
- (void)setInvalidCards:(NSUInteger)arg1; // IMP: 0x3196c4
- (NSUInteger)unmatchedCards; // IMP: 0x3196c8
- (void)setUnmatchedCards:(NSUInteger)arg1; // IMP: 0x3196cc
- (NSInteger)state; // IMP: 0x3196d0
- (void)setState:(NSInteger)arg1; // IMP: 0x3196d4
- (BOOL)identified; // IMP: 0x3196d8
- (void)setIdentified:(BOOL)arg1; // IMP: 0x3196dc
- (BOOL)visible; // IMP: 0x3196e0
- (void)setVisible:(BOOL)arg1; // IMP: 0x3196e4
- (BOOL)waitsForClaim; // IMP: 0x3196e8
- (void)setWaitsForClaim:(BOOL)arg1; // IMP: 0x3196ec
- (double)countdown; // IMP: 0x3196f0
- (void)setCountdown:(double)arg1; // IMP: 0x3196f4
@end

// Binary Class Addr: 0x886c40 | Module: DY778/LiveUI | Size: 80 bytes
@interface DY778LiveFloatingButton : UIControl {
@public
    BOOL _busy; // +0x8 (1B)
    BOOL _dragging; // +0x9 (1B)
    NSString *_positionKey; // +0x10 (8B)
    NSInteger _overlayRole; // +0x18 (8B)
    UIImageView *_symbol; // +0x20 (8B)
    UILabel *_detail; // +0x28 (8B)
    UIActivityIndicatorView *_spinner; // +0x30 (8B)
    UIPanGestureRecognizer *_dragGesture; // +0x38 (8B)
    CGPoint _defaultPosition; // +0x40 (16B)
}
@property (nonatomic, strong) UIImageView *symbol;
@property (nonatomic, strong) UILabel *detail;
@property (nonatomic, strong) UIActivityIndicatorView *spinner;
@property (nonatomic) BOOL dragging;
@property (nonatomic, strong) UIPanGestureRecognizer *dragGesture;
@property (nonatomic, copy) NSString *positionKey;
@property (nonatomic) CGPoint defaultPosition;
@property (nonatomic) NSInteger overlayRole;
@property (nonatomic) BOOL busy;
- (void)setHidden:(BOOL)arg1; // IMP: 0x2d2e9c
- (void)didMoveToSuperview; // IMP: 0x2d3270
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x2d32a8
- (void)didMoveToWindow; // IMP: 0x2d3610
- (id)orientationKey; // IMP: 0x2d3714
- (CGRect)availableRect; // IMP: 0x2d37c4
- (void)fitInParent; // IMP: 0x2d3820
- (void)layoutSubviews; // IMP: 0x2d3df8
- (void)setBusy:(BOOL)arg1; // IMP: 0x2d4070
- (void)pan:(id)arg1; // IMP: 0x2d40c0
- (id)positionKey; // IMP: 0x2d4368
- (void)setPositionKey:(id)arg1; // IMP: 0x2d4374
- (CGPoint)defaultPosition; // IMP: 0x2d4380
- (void)setDefaultPosition:(CGPoint)arg1; // IMP: 0x2d438c
- (NSInteger)overlayRole; // IMP: 0x2d4398
- (void)setOverlayRole:(NSInteger)arg1; // IMP: 0x2d43a4
- (id)symbol; // IMP: 0x2d43b0
- (void)setSymbol:(id)arg1; // IMP: 0x2d43bc
- (id)detail; // IMP: 0x2d43e8
- (void)setDetail:(id)arg1; // IMP: 0x2d43f4
- (BOOL)busy; // IMP: 0x2d4420
- (id)spinner; // IMP: 0x2d442c
- (void)setSpinner:(id)arg1; // IMP: 0x2d4438
- (BOOL)dragging; // IMP: 0x2d4464
- (void)setDragging:(BOOL)arg1; // IMP: 0x2d4470
- (id)dragGesture; // IMP: 0x2d447c
- (void)setDragGesture:(id)arg1; // IMP: 0x2d4488
@end

// Binary Class Addr: 0x8867e0 | Module: DY778/RedEnvelope | Size: 8 bytes
@interface DY778RECard : DY778LiveFloatingButton {
@public
}
@end

// Binary Class Addr: 0x886808 | Module: DY778/RedEnvelope | Size: 112 bytes
@interface DY778REPanel : UIViewController {
@public
    UILabel *_titleLabel; // +0x8 (8B)
    UILabel *_amountLabel; // +0x10 (8B)
    UILabel *_rewardLabel; // +0x18 (8B)
    UILabel *_clockLabel; // +0x20 (8B)
    UILabel *_stateLabel; // +0x28 (8B)
    UILabel *_pageLabel; // +0x30 (8B)
    UILabel *_progressLabel; // +0x38 (8B)
    UIButton *_previous; // +0x40 (8B)
    UIButton *_next; // +0x48 (8B)
    UISwitch *_automatic; // +0x50 (8B)
    id /* block */ _step; // +0x58 (8B)
    id /* block */ _changed; // +0x60 (8B)
    id /* block */ _closed; // +0x68 (8B)
}
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *amountLabel;
@property (nonatomic, strong) UILabel *rewardLabel;
@property (nonatomic, strong) UILabel *clockLabel;
@property (nonatomic, strong) UILabel *stateLabel;
@property (nonatomic, strong) UILabel *pageLabel;
@property (nonatomic, strong) UILabel *progressLabel;
@property (nonatomic, strong) UIButton *previous;
@property (nonatomic, strong) UIButton *next;
@property (nonatomic, strong) UISwitch *automatic;
@property (nonatomic, copy) id /* block */ step;
@property (nonatomic, copy) id /* block */ changed;
@property (nonatomic, copy) id /* block */ closed;
- (id)label:(id)arg1 color:(id)arg2; // IMP: 0x319720
- (void)viewDidLoad; // IMP: 0x319794
- (BOOL)accessibilityPerformEscape; // IMP: 0x31a93c
- (void)previousPage; // IMP: 0x31a954
- (void)nextPage; // IMP: 0x31a9a8
- (void)swipe:(id)arg1; // IMP: 0x31a9f8
- (void)autoChanged; // IMP: 0x31aa60
- (void)close; // IMP: 0x31aaac
- (void)viewDidDisappear:(BOOL)arg1; // IMP: 0x31aab0
- (id)titleLabel; // IMP: 0x31ab14
- (void)setTitleLabel:(id)arg1; // IMP: 0x31ab20
- (id)amountLabel; // IMP: 0x31ab4c
- (void)setAmountLabel:(id)arg1; // IMP: 0x31ab58
- (id)rewardLabel; // IMP: 0x31ab84
- (void)setRewardLabel:(id)arg1; // IMP: 0x31ab90
- (id)clockLabel; // IMP: 0x31abbc
- (void)setClockLabel:(id)arg1; // IMP: 0x31abc8
- (id)stateLabel; // IMP: 0x31abf4
- (void)setStateLabel:(id)arg1; // IMP: 0x31ac00
- (id)pageLabel; // IMP: 0x31ac2c
- (void)setPageLabel:(id)arg1; // IMP: 0x31ac38
- (id)progressLabel; // IMP: 0x31ac64
- (void)setProgressLabel:(id)arg1; // IMP: 0x31ac70
- (id)previous; // IMP: 0x31ac9c
- (void)setPrevious:(id)arg1; // IMP: 0x31aca8
- (id)next; // IMP: 0x31acd4
- (void)setNext:(id)arg1; // IMP: 0x31ace0
- (id)automatic; // IMP: 0x31ad0c
- (void)setAutomatic:(id)arg1; // IMP: 0x31ad18
- (id /* block */)step; // IMP: 0x31ad44
- (void)setStep:(id /* block */)arg1; // IMP: 0x31ad50
- (id /* block */)changed; // IMP: 0x31ad5c
- (void)setChanged:(id /* block */)arg1; // IMP: 0x31ad68
- (id /* block */)closed; // IMP: 0x31ad74
- (void)setClosed:(id /* block */)arg1; // IMP: 0x31ad80
@end

// Binary Class Addr: 0x886880 | Module: DY778/RedEnvelope | Size: 16 bytes
@interface DY778REPanelTouchObserver : UIGestureRecognizer {
@public
    id /* block */ _touched; // +0x8 (8B)
}
@property (nonatomic, copy) id /* block */ touched;
- (BOOL)canPreventGestureRecognizer:(id)arg1; // IMP: 0x31ade4
- (BOOL)canBePreventedByGestureRecognizer:(id)arg1; // IMP: 0x31ade8
- (void)touchesBegan:(id)arg1 withEvent:(id)arg2; // IMP: 0x31adec
- (id /* block */)touched; // IMP: 0x31ae38
- (void)setTouched:(id /* block */)arg1; // IMP: 0x31ae44
@end

// Binary Class Addr: 0x8868d0 | Module: DY778/RedEnvelope | Size: 200 bytes
@interface DY778RELease : NSObject {
@public
    BOOL _confirmedTicket; // +0x8 (1B)
    BOOL _checkingTicket; // +0x9 (1B)
    BOOL _modern; // +0xa (1B)
    BOOL _switchedPage; // +0xb (1B)
    BOOL _resultOnly; // +0xc (1B)
    BOOL _webReadPending; // +0xd (1B)
    BOOL _cancelled; // +0xe (1B)
    BOOL _delivered; // +0xf (1B)
    int _exitReason; // +0x10 (4B)
    id _paidCard; // +0x18 (8B)
    DY778REWebPage *_paidWeb; // +0x20 (8B)
    NSString *_account; // +0x28 (8B)
    NSString *_room; // +0x30 (8B)
    NSString *_box; // +0x38 (8B)
    id _fragment; // +0x40 (8B)
    id _manager; // +0x48 (8B)
    id _container; // +0x50 (8B)
    id _managerSession; // +0x58 (8B)
    DY778REQuietSession *_quiet; // +0x60 (8B)
    NSHashTable *_beforeControllers; // +0x68 (8B)
    DY778REWebPage *_webPage; // +0x70 (8B)
    double _webReadAt; // +0x78 (8B)
    double _webPageAt; // +0x80 (8B)
    double _submittedAt; // +0x88 (8B)
    double _candidateAt; // +0x90 (8B)
    NSString *_candidateFingerprint; // +0x98 (8B)
    NSString *_failureDetail; // +0xa0 (8B)
    DY778REPanelTouchObserver *_touchObserver; // +0xa8 (8B)
    /* anonymous struct */ void *_token; // +0xb0 (24B)
}
@property (nonatomic, weak) id paidCard;
@property (nonatomic, strong) DY778REWebPage *paidWeb;
@property (nonatomic) BOOL confirmedTicket;
@property (nonatomic) BOOL checkingTicket;
@property (nonatomic, assign) /* anonymous struct */ void *token;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *box;
@property (nonatomic, weak) id fragment;
@property (nonatomic, weak) id manager;
@property (nonatomic, weak) id container;
@property (nonatomic, strong) id managerSession;
@property (nonatomic, strong) DY778REQuietSession *quiet;
@property (nonatomic, strong) NSHashTable *beforeControllers;
@property (nonatomic) BOOL modern;
@property (nonatomic) BOOL switchedPage;
@property (nonatomic) BOOL resultOnly;
@property (nonatomic) BOOL webReadPending;
@property (nonatomic, strong) DY778REWebPage *webPage;
@property (nonatomic) double webReadAt;
@property (nonatomic) double webPageAt;
@property (nonatomic) double submittedAt;
@property (nonatomic) double candidateAt;
@property (nonatomic, copy) NSString *candidateFingerprint;
@property (nonatomic, copy) NSString *failureDetail;
@property (nonatomic, strong) DY778REPanelTouchObserver *touchObserver;
@property (nonatomic) BOOL cancelled;
@property (nonatomic) BOOL delivered;
@property (nonatomic) int exitReason;
- (id)paidCard; // IMP: 0x31ae5c
- (void)setPaidCard:(id)arg1; // IMP: 0x31ae70
- (id)paidWeb; // IMP: 0x31ae74
- (void)setPaidWeb:(id)arg1; // IMP: 0x31ae78
- (BOOL)confirmedTicket; // IMP: 0x31ae94
- (void)setConfirmedTicket:(BOOL)arg1; // IMP: 0x31ae98
- (BOOL)checkingTicket; // IMP: 0x31ae9c
- (void)setCheckingTicket:(BOOL)arg1; // IMP: 0x31aea0
- (/* anonymous struct */ void *)token; // IMP: 0x31aea4
- (void)setToken:(/* anonymous struct */ void *)arg1; // IMP: 0x31aeb4
- (id)account; // IMP: 0x31aec8
- (void)setAccount:(id)arg1; // IMP: 0x31aecc
- (id)room; // IMP: 0x31aed0
- (void)setRoom:(id)arg1; // IMP: 0x31aed4
- (id)box; // IMP: 0x31aed8
- (void)setBox:(id)arg1; // IMP: 0x31aedc
- (id)fragment; // IMP: 0x31aee0
- (void)setFragment:(id)arg1; // IMP: 0x31aef4
- (id)manager; // IMP: 0x31aef8
- (void)setManager:(id)arg1; // IMP: 0x31af0c
- (id)container; // IMP: 0x31af10
- (void)setContainer:(id)arg1; // IMP: 0x31af24
- (id)managerSession; // IMP: 0x31af28
- (void)setManagerSession:(id)arg1; // IMP: 0x31af2c
- (id)quiet; // IMP: 0x31af48
- (void)setQuiet:(id)arg1; // IMP: 0x31af4c
- (id)beforeControllers; // IMP: 0x31af68
- (void)setBeforeControllers:(id)arg1; // IMP: 0x31af6c
- (BOOL)modern; // IMP: 0x31af88
- (void)setModern:(BOOL)arg1; // IMP: 0x31af8c
- (BOOL)switchedPage; // IMP: 0x31af90
- (void)setSwitchedPage:(BOOL)arg1; // IMP: 0x31af94
- (BOOL)resultOnly; // IMP: 0x31af98
- (void)setResultOnly:(BOOL)arg1; // IMP: 0x31af9c
- (BOOL)webReadPending; // IMP: 0x31afa0
- (void)setWebReadPending:(BOOL)arg1; // IMP: 0x31afa4
- (id)webPage; // IMP: 0x31afa8
- (void)setWebPage:(id)arg1; // IMP: 0x31afac
- (double)webReadAt; // IMP: 0x31afc8
- (void)setWebReadAt:(double)arg1; // IMP: 0x31afcc
- (double)webPageAt; // IMP: 0x31afd0
- (void)setWebPageAt:(double)arg1; // IMP: 0x31afd4
- (double)submittedAt; // IMP: 0x31afd8
- (void)setSubmittedAt:(double)arg1; // IMP: 0x31afdc
- (double)candidateAt; // IMP: 0x31afe0
- (void)setCandidateAt:(double)arg1; // IMP: 0x31afe4
- (id)candidateFingerprint; // IMP: 0x31afe8
- (void)setCandidateFingerprint:(id)arg1; // IMP: 0x31afec
- (id)failureDetail; // IMP: 0x31aff0
- (void)setFailureDetail:(id)arg1; // IMP: 0x31aff4
- (id)touchObserver; // IMP: 0x31aff8
- (void)setTouchObserver:(id)arg1; // IMP: 0x31affc
- (BOOL)cancelled; // IMP: 0x31b018
- (void)setCancelled:(BOOL)arg1; // IMP: 0x31b01c
- (BOOL)delivered; // IMP: 0x31b020
- (void)setDelivered:(BOOL)arg1; // IMP: 0x31b024
- (int)exitReason; // IMP: 0x31b028
- (void)setExitReason:(int)arg1; // IMP: 0x31b030
@end

// Binary Class Addr: 0x8868f8 | Module: DY778/RedEnvelope | Size: 96968 bytes
@interface DY778RECoordinator : NSObject {
@public
    /* anonymous struct */ void *_ledger; // +0x8 (96512B)
    BOOL _listLoaded; // +0x17908 (1B)
    BOOL _discoveryDirty; // +0x17909 (1B)
    BOOL _refreshQueued; // +0x1790a (1B)
    BOOL _visitEnded; // +0x1790b (1B)
    BOOL _dispatchingClaim; // +0x1790c (1B)
    BOOL _hostActive; // +0x1790d (1B)
    BOOL _appActive; // +0x1790e (1B)
    BOOL _ticking; // +0x1790f (1B)
    BOOL _callingOpen; // +0x17910 (1B)
    BOOL _retiringPanel; // +0x17911 (1B)
    BOOL _manualOpening; // +0x17912 (1B)
    UIViewController *_host; // +0x17918 (8B)
    id _fragment; // +0x17920 (8B)
    NSHashTable *_fragments; // +0x17928 (8B)
    NSHashTable *_stores; // +0x17930 (8B)
    NSHashTable *_managers; // +0x17938 (8B)
    id _manager; // +0x17940 (8B)
    id _discoverySession; // +0x17948 (8B)
    id _listToken; // +0x17950 (8B)
    id _listDisposable; // +0x17958 (8B)
    id _listAPI; // +0x17960 (8B)
    NSDictionary *_discoverySnapshot; // +0x17968 (8B)
    NSMutableDictionary *_clockSamples; // +0x17970 (8B)
    NSSet *_discoveredIDs; // +0x17978 (8B)
    double _nextListFetch; // +0x17980 (8B)
    double _listRequestedAt; // +0x17988 (8B)
    NSUInteger _listFailures; // +0x17990 (8B)
    NSString *_listIssue; // +0x17998 (8B)
    id _store; // +0x179a0 (8B)
    NSMutableDictionary *_history; // +0x179a8 (8B)
    NSMutableDictionary *_results; // +0x179b0 (8B)
    NSMutableDictionary *_pageStates; // +0x179b8 (8B)
    NSMutableDictionary *_conditionTexts; // +0x179c0 (8B)
    NSMutableDictionary *_failureDetails; // +0x179c8 (8B)
    NSMutableArray *_records; // +0x179d0 (8B)
    NSMutableDictionary *_recordObservations; // +0x179d8 (8B)
    NSString *_historyContext; // +0x179e0 (8B)
    NSSet *_liveIDs; // +0x179e8 (8B)
    double _boundAt; // +0x179f0 (8B)
    NSDictionary *_models; // +0x179f8 (8B)
    NSArray *_order; // +0x17a00 (8B)
    NSString *_selectedID; // +0x17a08 (8B)
    NSString *_room; // +0x17a10 (8B)
    NSString *_account; // +0x17a18 (8B)
    NSString *_status; // +0x17a20 (8B)
    NSString *_snapshotIssue; // +0x17a28 (8B)
    NSMutableSet *_visitIDs; // +0x17a30 (8B)
    NSUInteger _visitGeneration; // +0x17a38 (8B)
    NSTimer *_timer; // +0x17a40 (8B)
    NSMutableSet *_notifiedSkips; // +0x17a48 (8B)
    NSString *_lastProgressNotice; // +0x17a50 (8B)
    DY778REPanelTouchObserver *_entranceTouchObserver; // +0x17a58 (8B)
    DY778RECard *_card; // +0x17a60 (8B)
    DY778REPanel *_panel; // +0x17a68 (8B)
    DY778RELease *_lease; // +0x17a70 (8B)
    DY778REQuietSession *_roomQuiet; // +0x17a78 (8B)
    UIViewController *_officialController; // +0x17a80 (8B)
    NSString *_officialRoom; // +0x17a88 (8B)
    NSString *_officialAccount; // +0x17a90 (8B)
    NSString *_officialCandidate; // +0x17a98 (8B)
    double _officialCandidateAt; // +0x17aa0 (8B)
    double _officialTouchAt; // +0x17aa8 (8B)
    double _quietIdleAt; // +0x17ab0 (8B)
    double _manualOpenUntil; // +0x17ab8 (8B)
    id _ownedPanel; // +0x17ac0 (8B)
}
@property (nonatomic, weak) UIViewController *host;
@property (nonatomic, weak) id fragment;
@property (nonatomic, strong) NSHashTable *fragments;
@property (nonatomic, strong) NSHashTable *stores;
@property (nonatomic, strong) NSHashTable *managers;
@property (nonatomic, weak) id manager;
@property (nonatomic, strong) id discoverySession;
@property (nonatomic, strong) id listToken;
@property (nonatomic, strong) id listDisposable;
@property (nonatomic, strong) id listAPI;
@property (nonatomic, strong) NSDictionary *discoverySnapshot;
@property (nonatomic, strong) NSMutableDictionary *clockSamples;
@property (nonatomic, strong) NSSet *discoveredIDs;
@property (nonatomic) double nextListFetch;
@property (nonatomic) double listRequestedAt;
@property (nonatomic) NSUInteger listFailures;
@property (nonatomic) BOOL listLoaded;
@property (nonatomic) BOOL discoveryDirty;
@property (nonatomic, copy) NSString *listIssue;
@property (nonatomic, weak) id store;
@property (nonatomic, strong) NSMutableDictionary *history;
@property (nonatomic, strong) NSMutableDictionary *results;
@property (nonatomic, strong) NSMutableDictionary *pageStates;
@property (nonatomic, strong) NSMutableDictionary *conditionTexts;
@property (nonatomic, strong) NSMutableDictionary *failureDetails;
@property (nonatomic, strong) NSMutableArray *records;
@property (nonatomic, strong) NSMutableDictionary *recordObservations;
@property (nonatomic, copy) NSString *historyContext;
@property (nonatomic, strong) NSSet *liveIDs;
@property (nonatomic) BOOL refreshQueued;
@property (nonatomic) double boundAt;
@property (nonatomic, strong) NSDictionary *models;
@property (nonatomic, copy) NSArray *order;
@property (nonatomic, copy) NSString *selectedID;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) NSString *status;
@property (nonatomic, copy) NSString *snapshotIssue;
@property (nonatomic, strong) NSMutableSet *visitIDs;
@property (nonatomic) BOOL visitEnded;
@property (nonatomic) NSUInteger visitGeneration;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, strong) NSMutableSet *notifiedSkips;
@property (nonatomic, copy) NSString *lastProgressNotice;
@property (nonatomic, strong) DY778REPanelTouchObserver *entranceTouchObserver;
@property (nonatomic, strong) DY778RECard *card;
@property (nonatomic, strong) DY778REPanel *panel;
@property (nonatomic, strong) DY778RELease *lease;
@property (nonatomic, strong) DY778REQuietSession *roomQuiet;
@property (nonatomic, weak) UIViewController *officialController;
@property (nonatomic, copy) NSString *officialRoom;
@property (nonatomic, copy) NSString *officialAccount;
@property (nonatomic, copy) NSString *officialCandidate;
@property (nonatomic) double officialCandidateAt;
@property (nonatomic) double officialTouchAt;
@property (nonatomic) double quietIdleAt;
@property (nonatomic) double manualOpenUntil;
@property (nonatomic) BOOL dispatchingClaim;
@property (nonatomic, strong) id ownedPanel;
@property (nonatomic) BOOL hostActive;
@property (nonatomic) BOOL appActive;
@property (nonatomic) BOOL ticking;
@property (nonatomic) BOOL callingOpen;
@property (nonatomic) BOOL retiringPanel;
@property (nonatomic) BOOL manualOpening;
+ (id)shared; // IMP: 0x3338b8
- (BOOL)commitToken:(/* anonymous struct */ void *)arg1 proof:(/* anonymous struct */ void *)arg2; // IMP: 0x31b090
- (id)init; // IMP: 0x31b37c
- (void)overlaysChanged:(id)arg1; // IMP: 0x31b630
- (void)preferences:(id)arg1; // IMP: 0x31b690
- (void)background:(id)arg1; // IMP: 0x31b6c0
- (void)foreground:(id)arg1; // IMP: 0x31b6f0
- (void)queueRefresh; // IMP: 0x31b720
- (void)registerStore:(id)arg1; // IMP: 0x31b7d4
- (void)receiveList:(id)arg1 store:(id)arg2 room:(id)arg3 account:(id)arg4 session:(id)arg5; // IMP: 0x31b9c0
- (void)clearDiscovery; // IMP: 0x31bac8
- (void)registerManager:(id)arg1 reset:(BOOL)arg2; // IMP: 0x31bb54
- (void)receiveBackend:(id)arg1 manager:(id)arg2 room:(id)arg3 account:(id)arg4 session:(id)arg5 now:(NSInteger)arg6; // IMP: 0x31bd00
- (void)acceptDiscovery:(id)arg1 now:(id)arg2 sampledAt:(double)arg3; // IMP: 0x31be04
- (BOOL)canDiscover; // IMP: 0x31c320
- (BOOL)acceptsListToken:(id)arg1 session:(id)arg2 room:(id)arg3 account:(id)arg4; // IMP: 0x31c414
- (void)finishList:(id)arg1 failed:(BOOL)arg2; // IMP: 0x31c4a4
- (void)refreshDiscovery; // IMP: 0x31c590
- (double)remainingForModel:(id)arg1; // IMP: 0x31ce64
- (id)quietSeedModelsForBox:(id)arg1 remaining:(id *)arg2; // IMP: 0x31cf38
- (void)discoverHost; // IMP: 0x31d1d0
- (void)enter:(id)arg1; // IMP: 0x31d31c
- (void)leave:(id)arg1; // IMP: 0x31d4a0
- (void)suspend:(id)arg1; // IMP: 0x31d658
- (void)registerFragment:(id)arg1; // IMP: 0x31d6a4
- (void)unregisterFragment:(id)arg1; // IMP: 0x31d940
- (void)selectFragment; // IMP: 0x31da54
- (BOOL)freshDiscovery; // IMP: 0x31de68
- (BOOL)modernSource; // IMP: 0x31df28
- (BOOL)nativeEntranceAttached; // IMP: 0x31e018
- (BOOL)nativeEntranceAvailable; // IMP: 0x31e264
- (void)updateEntranceTouchObserver; // IMP: 0x31e470
- (BOOL)currentBox:(id)arg1; // IMP: 0x31e5c0
- (BOOL)boxAvailable:(id)arg1; // IMP: 0x31e8e0
- (BOOL)leaseBoxAvailable:(id)arg1; // IMP: 0x31e910
- (void)entranceRemoved:(id)arg1; // IMP: 0x31e9f4
- (void)nativeBoxChanged:(id)arg1; // IMP: 0x31eae0
- (BOOL)authorizedBox:(id)arg1; // IMP: 0x31ec44
- (int)nextActionIndex:(double)arg1; // IMP: 0x31eddc
- (id)modernPanelFor:(id)arg1; // IMP: 0x31ef30
- (void)modernOpenedManually:(id)arg1; // IMP: 0x31f09c
- (void)notifyResultForBox:(id)arg1 status:(id)arg2; // IMP: 0x31f154
- (void)notifyPaidParticipationForBox:(id)arg1; // IMP: 0x31f364
- (void)rememberRecord:(id)arg1 status:(id)arg2 result:(id)arg3; // IMP: 0x31f648
- (/* anonymous struct */ void **)entryForBox:(id)arg1; // IMP: 0x31fc08
- (void)observePage:(id)arg1 box:(id)arg2; // IMP: 0x31fc8c
- (void)recordPage:(id)arg1 lease:(id)arg2; // IMP: 0x3201e8
- (void)navigateResultPage:(id)arg1 lease:(id)arg2; // IMP: 0x320238
- (id)readPageForLease:(id)arg1 view:(id)arg2 knownIDs:(id)arg3; // IMP: 0x3203a0
- (void)notifySubmitted:(id)arg1; // IMP: 0x320920
- (void)claimWebPage:(id)arg1 lease:(id)arg2; // IMP: 0x3209b0
- (BOOL)roomQuietReady; // IMP: 0x320dcc
- (void)closeRoomQuiet; // IMP: 0x320e40
- (BOOL)officialVisible; // IMP: 0x320e74
- (void)officialContainer:(id)arg1; // IMP: 0x320ffc
- (void)officialTouch:(id)arg1; // IMP: 0x321228
- (BOOL)driveOfficial; // IMP: 0x321844
- (void)observeQuietResult; // IMP: 0x321f1c
- (BOOL)checkTicketForLease:(id)arg1 view:(id)arg2 page:(id)arg3; // IMP: 0x3220f0
- (void)driveModern; // IMP: 0x322ecc
- (int)baseGate; // IMP: 0x32473c
- (int)actionGate; // IMP: 0x324930
- (BOOL)matches:(id)arg1; // IMP: 0x32496c
- (id)panelFor:(id)arg1; // IMP: 0x324ae0
- (void)closeOwnedPanel; // IMP: 0x325000
- (void)cancel:(int)arg1; // IMP: 0x3253ec
- (void)refresh; // IMP: 0x32546c
- (void)timerFired:(id)arg1; // IMP: 0x325598
- (id)progressCounts; // IMP: 0x32559c
- (id)progressText; // IMP: 0x32583c
- (void)notifyProgress; // IMP: 0x325950
- (void)readSnapshot:(BOOL)arg1; // IMP: 0x325bb4
- (BOOL)nativeReady:(id)arg1; // IMP: 0x3276b8
- (BOOL)noOtherPanel; // IMP: 0x3278fc
- (void)finish:(int)arg1 retry:(BOOL)arg2; // IMP: 0x327cf8
- (void)drive; // IMP: 0x328284
- (void)manualOpen:(id)arg1; // IMP: 0x328c90
- (BOOL)allowLynx:(id)arg1; // IMP: 0x328d98
- (void)tick; // IMP: 0x328ecc
- (/* anonymous struct */ void **)selectedEntry; // IMP: 0x329350
- (id)entryStatus:(/* anonymous struct */ void **)arg1; // IMP: 0x3293f4
- (void)step:(int)arg1; // IMP: 0x329994
- (void)presentDetails; // IMP: 0x329a40
- (id)visibleEnvelopeIDs; // IMP: 0x329d0c
- (void)render; // IMP: 0x329d98
- (id)host; // IMP: 0x32ad80
- (void)setHost:(id)arg1; // IMP: 0x32ad98
- (id)fragment; // IMP: 0x32ada8
- (void)setFragment:(id)arg1; // IMP: 0x32adc0
- (id)fragments; // IMP: 0x32add0
- (void)setFragments:(id)arg1; // IMP: 0x32addc
- (id)stores; // IMP: 0x32adfc
- (void)setStores:(id)arg1; // IMP: 0x32ae08
- (id)managers; // IMP: 0x32ae28
- (void)setManagers:(id)arg1; // IMP: 0x32ae34
- (id)manager; // IMP: 0x32ae54
- (void)setManager:(id)arg1; // IMP: 0x32ae70
- (id)discoverySession; // IMP: 0x32ae80
- (void)setDiscoverySession:(id)arg1; // IMP: 0x32ae8c
- (id)listToken; // IMP: 0x32aeac
- (void)setListToken:(id)arg1; // IMP: 0x32aeb8
- (id)listDisposable; // IMP: 0x32aed8
- (void)setListDisposable:(id)arg1; // IMP: 0x32aee4
- (id)listAPI; // IMP: 0x32af04
- (void)setListAPI:(id)arg1; // IMP: 0x32af10
- (id)discoverySnapshot; // IMP: 0x32af30
- (void)setDiscoverySnapshot:(id)arg1; // IMP: 0x32af3c
- (id)clockSamples; // IMP: 0x32af5c
- (void)setClockSamples:(id)arg1; // IMP: 0x32af68
- (id)discoveredIDs; // IMP: 0x32af88
- (void)setDiscoveredIDs:(id)arg1; // IMP: 0x32af94
- (double)nextListFetch; // IMP: 0x32afb4
- (void)setNextListFetch:(double)arg1; // IMP: 0x32afc0
- (double)listRequestedAt; // IMP: 0x32afc8
- (void)setListRequestedAt:(double)arg1; // IMP: 0x32afd4
- (NSUInteger)listFailures; // IMP: 0x32afdc
- (void)setListFailures:(NSUInteger)arg1; // IMP: 0x32afe8
- (BOOL)listLoaded; // IMP: 0x32aff4
- (void)setListLoaded:(BOOL)arg1; // IMP: 0x32b000
- (BOOL)discoveryDirty; // IMP: 0x32b008
- (void)setDiscoveryDirty:(BOOL)arg1; // IMP: 0x32b014
- (id)listIssue; // IMP: 0x32b01c
- (void)setListIssue:(id)arg1; // IMP: 0x32b028
- (id)store; // IMP: 0x32b030
- (void)setStore:(id)arg1; // IMP: 0x32b048
- (id)history; // IMP: 0x32b058
- (void)setHistory:(id)arg1; // IMP: 0x32b064
- (id)results; // IMP: 0x32b084
- (void)setResults:(id)arg1; // IMP: 0x32b090
- (id)pageStates; // IMP: 0x32b0b0
- (void)setPageStates:(id)arg1; // IMP: 0x32b0bc
- (id)conditionTexts; // IMP: 0x32b0dc
- (void)setConditionTexts:(id)arg1; // IMP: 0x32b0e8
- (id)failureDetails; // IMP: 0x32b108
- (void)setFailureDetails:(id)arg1; // IMP: 0x32b114
- (id)records; // IMP: 0x32b134
- (void)setRecords:(id)arg1; // IMP: 0x32b140
- (id)recordObservations; // IMP: 0x32b160
- (void)setRecordObservations:(id)arg1; // IMP: 0x32b16c
- (id)historyContext; // IMP: 0x32b18c
- (void)setHistoryContext:(id)arg1; // IMP: 0x32b198
- (id)liveIDs; // IMP: 0x32b1a0
- (void)setLiveIDs:(id)arg1; // IMP: 0x32b1ac
- (BOOL)refreshQueued; // IMP: 0x32b1cc
- (void)setRefreshQueued:(BOOL)arg1; // IMP: 0x32b1d8
- (double)boundAt; // IMP: 0x32b1e0
- (void)setBoundAt:(double)arg1; // IMP: 0x32b1ec
- (id)models; // IMP: 0x32b1f4
- (void)setModels:(id)arg1; // IMP: 0x32b200
- (id)order; // IMP: 0x32b220
- (void)setOrder:(id)arg1; // IMP: 0x32b22c
- (id)selectedID; // IMP: 0x32b234
- (void)setSelectedID:(id)arg1; // IMP: 0x32b240
- (id)room; // IMP: 0x32b248
- (void)setRoom:(id)arg1; // IMP: 0x32b254
- (id)account; // IMP: 0x32b25c
- (void)setAccount:(id)arg1; // IMP: 0x32b268
- (id)status; // IMP: 0x32b270
- (void)setStatus:(id)arg1; // IMP: 0x32b27c
- (id)snapshotIssue; // IMP: 0x32b284
- (void)setSnapshotIssue:(id)arg1; // IMP: 0x32b290
- (id)visitIDs; // IMP: 0x32b298
- (void)setVisitIDs:(id)arg1; // IMP: 0x32b2a4
- (BOOL)visitEnded; // IMP: 0x32b2c4
- (void)setVisitEnded:(BOOL)arg1; // IMP: 0x32b2d0
- (NSUInteger)visitGeneration; // IMP: 0x32b2d8
- (void)setVisitGeneration:(NSUInteger)arg1; // IMP: 0x32b2e4
- (id)timer; // IMP: 0x32b2f0
- (void)setTimer:(id)arg1; // IMP: 0x32b2fc
- (id)notifiedSkips; // IMP: 0x32b31c
- (void)setNotifiedSkips:(id)arg1; // IMP: 0x32b328
- (id)lastProgressNotice; // IMP: 0x32b348
- (void)setLastProgressNotice:(id)arg1; // IMP: 0x32b354
- (id)entranceTouchObserver; // IMP: 0x32b35c
- (void)setEntranceTouchObserver:(id)arg1; // IMP: 0x32b368
- (id)card; // IMP: 0x32b388
- (void)setCard:(id)arg1; // IMP: 0x32b394
- (id)panel; // IMP: 0x32b3b4
- (void)setPanel:(id)arg1; // IMP: 0x32b3c0
- (id)lease; // IMP: 0x32b3e0
- (void)setLease:(id)arg1; // IMP: 0x32b3ec
- (id)roomQuiet; // IMP: 0x32b40c
- (void)setRoomQuiet:(id)arg1; // IMP: 0x32b418
- (id)officialController; // IMP: 0x32b438
- (void)setOfficialController:(id)arg1; // IMP: 0x32b454
- (id)officialRoom; // IMP: 0x32b464
- (void)setOfficialRoom:(id)arg1; // IMP: 0x32b470
- (id)officialAccount; // IMP: 0x32b478
- (void)setOfficialAccount:(id)arg1; // IMP: 0x32b484
- (id)officialCandidate; // IMP: 0x32b48c
- (void)setOfficialCandidate:(id)arg1; // IMP: 0x32b498
- (double)officialCandidateAt; // IMP: 0x32b4a0
- (void)setOfficialCandidateAt:(double)arg1; // IMP: 0x32b4ac
- (double)officialTouchAt; // IMP: 0x32b4b4
- (void)setOfficialTouchAt:(double)arg1; // IMP: 0x32b4c0
- (double)quietIdleAt; // IMP: 0x32b4c8
- (void)setQuietIdleAt:(double)arg1; // IMP: 0x32b4d4
- (double)manualOpenUntil; // IMP: 0x32b4dc
- (void)setManualOpenUntil:(double)arg1; // IMP: 0x32b4e8
- (BOOL)dispatchingClaim; // IMP: 0x32b4f0
- (void)setDispatchingClaim:(BOOL)arg1; // IMP: 0x32b4fc
- (id)ownedPanel; // IMP: 0x32b504
- (void)setOwnedPanel:(id)arg1; // IMP: 0x32b510
- (BOOL)hostActive; // IMP: 0x32b530
- (void)setHostActive:(BOOL)arg1; // IMP: 0x32b53c
- (BOOL)appActive; // IMP: 0x32b544
- (void)setAppActive:(BOOL)arg1; // IMP: 0x32b550
- (BOOL)ticking; // IMP: 0x32b558
- (void)setTicking:(BOOL)arg1; // IMP: 0x32b564
- (BOOL)callingOpen; // IMP: 0x32b56c
- (void)setCallingOpen:(BOOL)arg1; // IMP: 0x32b578
- (BOOL)retiringPanel; // IMP: 0x32b580
- (void)setRetiringPanel:(BOOL)arg1; // IMP: 0x32b58c
- (BOOL)manualOpening; // IMP: 0x32b594
- (void)setManualOpening:(BOOL)arg1; // IMP: 0x32b5a0
@end

// Binary Class Addr: 0x886948 | Module: DY778/RedEnvelope | Size: 16 bytes
@interface DY778RedEnvelopeHistoryController : UITableViewController {
@public
    NSArray *_items; // +0x8 (8B)
}
@property (nonatomic, copy) NSArray *items;
- (id)init; // IMP: 0x333940
- (void)viewDidLoad; // IMP: 0x333964
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x333ab4
- (void)reload; // IMP: 0x333aec
- (id)dateText:(id)arg1; // IMP: 0x333d20
- (id)statusText:(id)arg1; // IMP: 0x333d9c
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x333eec
- (id)tableView:(id)arg1 titleForFooterInSection:(NSInteger)arg2; // IMP: 0x333f18
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x333f24
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x3342b0
- (void)clear; // IMP: 0x3348d8
- (id)items; // IMP: 0x334970
- (void)setItems:(id)arg1; // IMP: 0x33497c
@end

// Binary Class Addr: 0x886998 | Module: DY778/RedEnvelope | Size: 8 bytes
@interface DY778REQuietHost : UIViewController {
@public
}
- (BOOL)shouldAutomaticallyForwardAppearanceMethods; // IMP: 0x339218
- (void)loadView; // IMP: 0x33921c
- (void)viewDidLayoutSubviews; // IMP: 0x3392d4
@end

// Binary Class Addr: 0x886a10 | Module: DY778/RedEnvelope | Size: 48 bytes
@interface DY778REQuietTicket : NSObject {
@public
    BOOL _retired; // +0x8 (1B)
    BOOL _manual; // +0x9 (1B)
    BOOL _nativeStarted; // +0xa (1B)
    DY778REQuietSession *_session; // +0x10 (8B)
    NSString *_room; // +0x18 (8B)
    id /* block */ _manualValidation; // +0x20 (8B)
    DY778REQBusinessOpen *_businessOpen; // +0x28 (8B)
}
@property (nonatomic, weak) DY778REQuietSession *session;
@property (nonatomic, copy) NSString *room;
@property (nonatomic) BOOL retired;
@property (nonatomic) BOOL manual;
@property (nonatomic) BOOL nativeStarted;
@property (nonatomic, copy) id /* block */ manualValidation;
@property (nonatomic, weak) DY778REQBusinessOpen *businessOpen;
- (id)session; // IMP: 0x339384
- (void)setSession:(id)arg1; // IMP: 0x339398
- (id)room; // IMP: 0x33939c
- (void)setRoom:(id)arg1; // IMP: 0x3393a0
- (BOOL)retired; // IMP: 0x3393a4
- (void)setRetired:(BOOL)arg1; // IMP: 0x3393a8
- (BOOL)manual; // IMP: 0x3393ac
- (void)setManual:(BOOL)arg1; // IMP: 0x3393b0
- (BOOL)nativeStarted; // IMP: 0x3393b4
- (void)setNativeStarted:(BOOL)arg1; // IMP: 0x3393b8
- (id /* block */)manualValidation; // IMP: 0x3393bc
- (void)setManualValidation:(id /* block */)arg1; // IMP: 0x3393c0
- (id)businessOpen; // IMP: 0x3393c4
- (void)setBusinessOpen:(id)arg1; // IMP: 0x3393d8
@end

// Binary Class Addr: 0x886a60 | Module: DY778/RedEnvelope | Size: 96 bytes
@interface DY778REQBusinessOpen : NSObject {
@public
    BOOL _waiting; // +0x8 (1B)
    BOOL _scheduled; // +0x9 (1B)
    BOOL _failed; // +0xa (1B)
    BOOL _closed; // +0xb (1B)
    BOOL _mounted; // +0xc (1B)
    BOOL _closing; // +0xd (1B)
    id _manager; // +0x10 (8B)
    id _router; // +0x18 (8B)
    DY778REQuietTicket *_ticket; // +0x20 (8B)
    DY778REQuietTicket *_manual; // +0x28 (8B)
    NSString *_account; // +0x30 (8B)
    id /* block */ _validation; // +0x38 (8B)
    NSString *_expectedSchema; // +0x40 (8B)
    id _nativeResult; // +0x48 (8B)
    UIViewController *_manualController; // +0x50 (8B)
    NSUInteger _invocations; // +0x58 (8B)
}
@property (nonatomic, weak) id manager;
@property (nonatomic, weak) id router;
@property (nonatomic, strong) DY778REQuietTicket *ticket;
@property (nonatomic, strong) DY778REQuietTicket *manual;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) id /* block */ validation;
@property (nonatomic, copy) NSString *expectedSchema;
@property (nonatomic, strong) id nativeResult;
@property (nonatomic, weak) UIViewController *manualController;
@property (nonatomic) BOOL waiting;
@property (nonatomic) BOOL scheduled;
@property (nonatomic) BOOL failed;
@property (nonatomic) BOOL closed;
@property (nonatomic) BOOL mounted;
@property (nonatomic) BOOL closing;
@property (nonatomic) NSUInteger invocations;
- (id)manager; // IMP: 0x339400
- (void)setManager:(id)arg1; // IMP: 0x339414
- (id)router; // IMP: 0x339418
- (void)setRouter:(id)arg1; // IMP: 0x33942c
- (id)ticket; // IMP: 0x339430
- (void)setTicket:(id)arg1; // IMP: 0x339434
- (id)manual; // IMP: 0x339450
- (void)setManual:(id)arg1; // IMP: 0x339454
- (id)account; // IMP: 0x339470
- (void)setAccount:(id)arg1; // IMP: 0x339474
- (id /* block */)validation; // IMP: 0x339478
- (void)setValidation:(id /* block */)arg1; // IMP: 0x33947c
- (id)expectedSchema; // IMP: 0x339480
- (void)setExpectedSchema:(id)arg1; // IMP: 0x339484
- (id)nativeResult; // IMP: 0x339488
- (void)setNativeResult:(id)arg1; // IMP: 0x33948c
- (id)manualController; // IMP: 0x3394a8
- (void)setManualController:(id)arg1; // IMP: 0x3394bc
- (BOOL)waiting; // IMP: 0x3394c0
- (void)setWaiting:(BOOL)arg1; // IMP: 0x3394c4
- (BOOL)scheduled; // IMP: 0x3394c8
- (void)setScheduled:(BOOL)arg1; // IMP: 0x3394cc
- (BOOL)failed; // IMP: 0x3394d0
- (void)setFailed:(BOOL)arg1; // IMP: 0x3394d4
- (BOOL)closed; // IMP: 0x3394d8
- (void)setClosed:(BOOL)arg1; // IMP: 0x3394dc
- (BOOL)mounted; // IMP: 0x3394e0
- (void)setMounted:(BOOL)arg1; // IMP: 0x3394e4
- (BOOL)closing; // IMP: 0x3394e8
- (void)setClosing:(BOOL)arg1; // IMP: 0x3394ec
- (NSUInteger)invocations; // IMP: 0x3394f0
- (void)setInvocations:(NSUInteger)arg1; // IMP: 0x3394f4
@end

// Binary Class Addr: 0x886ab0 | Module: DY778/RedEnvelope | Size: 72 bytes
@interface DY778REQuietSession : NSObject {
@public
    BOOL _stopped; // +0x8 (1B)
    BOOL _mounting; // +0x9 (1B)
    BOOL _appeared; // +0xa (1B)
    UIViewController *_controller; // +0x10 (8B)
    NSSet *_seedBoxIDs; // +0x18 (8B)
    id /* block */ _manualValidation; // +0x20 (8B)
    DY778REQuietHost *_parent; // +0x28 (8B)
    UIViewController *_host; // +0x30 (8B)
    id /* block */ _validation; // +0x38 (8B)
    DY778REQuietTicket *_ticket; // +0x40 (8B)
}
@property (nonatomic, strong) UIViewController *controller;
@property (nonatomic, strong) DY778REQuietHost *parent;
@property (nonatomic, weak) UIViewController *host;
@property (nonatomic, copy) id /* block */ validation;
@property (nonatomic, strong) DY778REQuietTicket *ticket;
@property (nonatomic) BOOL stopped;
@property (nonatomic, copy) NSSet *seedBoxIDs;
@property (nonatomic) BOOL mounting;
@property (nonatomic) BOOL appeared;
@property (nonatomic, assign, readonly) UIView *rootView;
@property (nonatomic, copy) id /* block */ manualValidation;
+ (id)beginWithHost:(id)arg1 room:(id)arg2 valid:(id /* block */)arg3; // IMP: 0x339530
- (BOOL)valid; // IMP: 0x339638
- (id)rootView; // IMP: 0x3396fc
- (void)perform:(id /* block */)arg1; // IMP: 0x339704
- (BOOL)openModernWithManager:(id)arg1; // IMP: 0x3397b4
- (BOOL)openModernWithManager:(id)arg1 models:(id)arg2 remaining:(id)arg3; // IMP: 0x339e5c
- (BOOL)ownsView:(id)arg1; // IMP: 0x33a6c0
- (BOOL)attach:(id)arg1 router:(id)arg2 schema:(id)arg3 context:(id)arg4 completion:(id)arg5; // IMP: 0x33a7b0
- (void)cancel; // IMP: 0x33ac7c
- (id)controller; // IMP: 0x33af5c
- (void)setController:(id)arg1; // IMP: 0x33af60
- (BOOL)stopped; // IMP: 0x33af7c
- (void)setStopped:(BOOL)arg1; // IMP: 0x33af80
- (id)seedBoxIDs; // IMP: 0x33af84
- (void)setSeedBoxIDs:(id)arg1; // IMP: 0x33af88
- (id /* block */)manualValidation; // IMP: 0x33af8c
- (void)setManualValidation:(id /* block */)arg1; // IMP: 0x33af90
- (id)parent; // IMP: 0x33af94
- (void)setParent:(id)arg1; // IMP: 0x33af98
- (id)host; // IMP: 0x33afb4
- (void)setHost:(id)arg1; // IMP: 0x33afc8
- (id /* block */)validation; // IMP: 0x33afcc
- (void)setValidation:(id /* block */)arg1; // IMP: 0x33afd0
- (id)ticket; // IMP: 0x33afd4
- (void)setTicket:(id)arg1; // IMP: 0x33afd8
- (BOOL)mounting; // IMP: 0x33aff4
- (void)setMounting:(BOOL)arg1; // IMP: 0x33aff8
- (BOOL)appeared; // IMP: 0x33affc
- (void)setAppeared:(BOOL)arg1; // IMP: 0x33b000
@end

// Binary Class Addr: 0x886ad8 | Module: DY778/RedEnvelope | Size: 128 bytes
@interface DY778REWebPage : NSObject {
@public
    BOOL _identified; // +0x8 (1B)
    BOOL _complete; // +0x9 (1B)
    BOOL _blocked; // +0xa (1B)
    BOOL _claimAttempted; // +0xb (1B)
    BOOL _cancelled; // +0xc (1B)
    WKWebView *_webView; // +0x10 (8B)
    NSString *_box; // +0x18 (8B)
    NSString *_room; // +0x20 (8B)
    NSString *_text; // +0x28 (8B)
    NSString *_conditionText; // +0x30 (8B)
    NSString *_fingerprint; // +0x38 (8B)
    NSString *_documentToken; // +0x40 (8B)
    NSString *_reason; // +0x48 (8B)
    NSString *_errorText; // +0x50 (8B)
    NSArray *_texts; // +0x58 (8B)
    NSUInteger _targets; // +0x60 (8B)
    NSDictionary *_binding; // +0x68 (8B)
    NSString *_documentURL; // +0x70 (8B)
    double _observedAt; // +0x78 (8B)
}
@property (nonatomic, weak) WKWebView *webView;
@property (nonatomic, copy) NSString *box;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *text;
@property (nonatomic, copy) NSString *conditionText;
@property (nonatomic, copy) NSString *fingerprint;
@property (nonatomic, copy) NSString *documentToken;
@property (nonatomic, copy) NSString *reason;
@property (nonatomic, copy) NSString *errorText;
@property (nonatomic, copy) NSArray *texts;
@property (nonatomic) BOOL identified;
@property (nonatomic) BOOL complete;
@property (nonatomic) BOOL blocked;
@property (nonatomic) NSUInteger targets;
@property (nonatomic, copy) NSDictionary *binding;
@property (nonatomic, copy) NSString *documentURL;
@property (nonatomic) double observedAt;
@property (nonatomic) BOOL claimAttempted;
@property (nonatomic) BOOL cancelled;
- (id)init; // IMP: 0x3416b4
- (id)webView; // IMP: 0x34174c
- (void)setWebView:(id)arg1; // IMP: 0x341760
- (id)box; // IMP: 0x341764
- (void)setBox:(id)arg1; // IMP: 0x341768
- (id)room; // IMP: 0x34176c
- (void)setRoom:(id)arg1; // IMP: 0x341770
- (id)text; // IMP: 0x341774
- (void)setText:(id)arg1; // IMP: 0x341778
- (id)conditionText; // IMP: 0x34177c
- (void)setConditionText:(id)arg1; // IMP: 0x341780
- (id)fingerprint; // IMP: 0x341784
- (void)setFingerprint:(id)arg1; // IMP: 0x341788
- (id)documentToken; // IMP: 0x34178c
- (void)setDocumentToken:(id)arg1; // IMP: 0x341790
- (id)reason; // IMP: 0x341794
- (void)setReason:(id)arg1; // IMP: 0x341798
- (id)errorText; // IMP: 0x34179c
- (void)setErrorText:(id)arg1; // IMP: 0x3417a0
- (id)texts; // IMP: 0x3417a4
- (void)setTexts:(id)arg1; // IMP: 0x3417a8
- (BOOL)identified; // IMP: 0x3417ac
- (void)setIdentified:(BOOL)arg1; // IMP: 0x3417b0
- (BOOL)complete; // IMP: 0x3417b4
- (void)setComplete:(BOOL)arg1; // IMP: 0x3417b8
- (BOOL)blocked; // IMP: 0x3417bc
- (void)setBlocked:(BOOL)arg1; // IMP: 0x3417c0
- (NSUInteger)targets; // IMP: 0x3417c4
- (void)setTargets:(NSUInteger)arg1; // IMP: 0x3417c8
- (id)binding; // IMP: 0x3417cc
- (void)setBinding:(id)arg1; // IMP: 0x3417d0
- (id)documentURL; // IMP: 0x3417d4
- (void)setDocumentURL:(id)arg1; // IMP: 0x3417d8
- (double)observedAt; // IMP: 0x3417dc
- (void)setObservedAt:(double)arg1; // IMP: 0x3417e0
- (BOOL)claimAttempted; // IMP: 0x3417e4
- (void)setClaimAttempted:(BOOL)arg1; // IMP: 0x3417e8
- (BOOL)cancelled; // IMP: 0x3417ec
- (void)setCancelled:(BOOL)arg1; // IMP: 0x3417f0
@end

// Binary Class Addr: 0x886b50 | Module: DY778/Core | Size: 88 bytes
@interface DY778SeatAudienceBinding : NSObject {
@public
    UIView *_seat; // +0x8 (8B)
    UIView *_gift; // +0x10 (8B)
    NSArray *_avoid; // +0x18 (8B)
    NSString *_uid; // +0x20 (8B)
    NSString *_roomID; // +0x28 (8B)
    id _room; // +0x30 (8B)
    CGRect _bounds; // +0x38 (32B)
}
@property (nonatomic, weak) UIView *seat;
@property (nonatomic, weak) UIView *gift;
@property (nonatomic, copy) NSArray *avoid;
@property (nonatomic) CGRect bounds;
@property (nonatomic, copy) NSString *uid;
@property (nonatomic, copy) NSString *roomID;
@property (nonatomic, strong) id room;
- (id)seat; // IMP: 0x342984
- (void)setSeat:(id)arg1; // IMP: 0x342998
- (id)gift; // IMP: 0x34299c
- (void)setGift:(id)arg1; // IMP: 0x3429b0
- (id)avoid; // IMP: 0x3429b4
- (void)setAvoid:(id)arg1; // IMP: 0x3429b8
- (CGRect)bounds; // IMP: 0x3429bc
- (void)setBounds:(CGRect)arg1; // IMP: 0x3429c0
- (id)uid; // IMP: 0x3429c4
- (void)setUid:(id)arg1; // IMP: 0x3429c8
- (id)roomID; // IMP: 0x3429cc
- (void)setRoomID:(id)arg1; // IMP: 0x3429d0
- (id)room; // IMP: 0x3429d4
- (void)setRoom:(id)arg1; // IMP: 0x3429d8
@end

// Binary Class Addr: 0x886b78 | Module: DY778/Core | Size: 96 bytes
@interface DY778SeatAudienceState : NSObject {
@public
    BOOL _refreshing; // +0x8 (1B)
    BOOL _updatePending; // +0x9 (1B)
    UIViewController *_owner; // +0x10 (8B)
    id _provider; // +0x18 (8B)
    NSString *_roomID; // +0x20 (8B)
    NSString *_accountID; // +0x28 (8B)
    NSMutableDictionary *_readings; // +0x30 (8B)
    NSMutableDictionary *_badges; // +0x38 (8B)
    double _layoutAt; // +0x40 (8B)
    double _nextTrackSearch; // +0x48 (8B)
    UIView *_pkTrack; // +0x50 (8B)
    NSHashTable *_tickets; // +0x58 (8B)
}
@property (nonatomic, weak) UIViewController *owner;
@property (nonatomic, weak) id provider;
@property (nonatomic, copy) NSString *roomID;
@property (nonatomic, copy) NSString *accountID;
@property (nonatomic, strong) NSMutableDictionary *readings;
@property (nonatomic, strong) NSMutableDictionary *badges;
@property (nonatomic) double layoutAt;
@property (nonatomic) double nextTrackSearch;
@property (nonatomic, weak) UIView *pkTrack;
@property (nonatomic, strong) NSHashTable *tickets;
@property (nonatomic) BOOL refreshing;
@property (nonatomic) BOOL updatePending;
- (void)dealloc; // IMP: 0x342a20
- (void)clear; // IMP: 0x342ac4
- (BOOL)isCurrent; // IMP: 0x342ba0
- (void)request:(id)arg1 at:(double)arg2; // IMP: 0x342c58
- (void)refresh; // IMP: 0x342db4
- (void)updateSeats; // IMP: 0x342e24
- (id)owner; // IMP: 0x345a30
- (void)setOwner:(id)arg1; // IMP: 0x345a44
- (id)provider; // IMP: 0x345a48
- (void)setProvider:(id)arg1; // IMP: 0x345a5c
- (id)roomID; // IMP: 0x345a60
- (void)setRoomID:(id)arg1; // IMP: 0x345a64
- (id)accountID; // IMP: 0x345a68
- (void)setAccountID:(id)arg1; // IMP: 0x345a6c
- (id)readings; // IMP: 0x345a70
- (void)setReadings:(id)arg1; // IMP: 0x345a74
- (id)badges; // IMP: 0x345a90
- (void)setBadges:(id)arg1; // IMP: 0x345a94
- (double)layoutAt; // IMP: 0x345ab0
- (void)setLayoutAt:(double)arg1; // IMP: 0x345ab4
- (double)nextTrackSearch; // IMP: 0x345ab8
- (void)setNextTrackSearch:(double)arg1; // IMP: 0x345abc
- (id)pkTrack; // IMP: 0x345ac0
- (void)setPkTrack:(id)arg1; // IMP: 0x345ad4
- (id)tickets; // IMP: 0x345ad8
- (void)setTickets:(id)arg1; // IMP: 0x345adc
- (BOOL)refreshing; // IMP: 0x345af8
- (void)setRefreshing:(BOOL)arg1; // IMP: 0x345afc
- (BOOL)updatePending; // IMP: 0x345b00
- (void)setUpdatePending:(BOOL)arg1; // IMP: 0x345b04
@end

// Binary Class Addr: 0x886bc8 | Module: DY778/Core | Size: 112 bytes
@interface DY778SeatAudienceReading : NSObject {
@public
    id _observedModel; // +0x8 (8B)
    NSString *_observedText; // +0x10 (8B)
    NSString *_countText; // +0x18 (8B)
    double _validUntil; // +0x20 (8B)
    double _nextRead; // +0x28 (8B)
    double _deadline; // +0x30 (8B)
    double _lastSuccess; // +0x38 (8B)
    NSUInteger _misses; // +0x40 (8B)
    BOOL _rejected; // +0x48 (1B)
    BOOL _ended; // +0x49 (1B)
    BOOL _verifiedLive; // +0x4a (1B)
    NSString *_uid; // +0x50 (8B)
    NSString *_roomID; // +0x58 (8B)
    id _request; // +0x60 (8B)
    double _refreshInterval; // +0x68 (8B)
}
@property (nonatomic, readonly, copy) NSString *uid;
@property (nonatomic, readonly, copy) NSString *roomID;
@property (nonatomic, assign, readonly) id request;
@property (nonatomic, readonly) BOOL verifiedLive;
@property (nonatomic) double refreshInterval;
- (id)initWithUser:(id)arg1 room:(id)arg2; // IMP: 0x346f74
- (void)observeRoom:(id)arg1 visibleOwner:(BOOL)arg2 at:(double)arg3; // IMP: 0x346fec
- (id)textAt:(double)arg1; // IMP: 0x34715c
- (void)setRefreshInterval:(double)arg1; // IMP: 0x34719c
- (BOOL)readyAt:(double)arg1; // IMP: 0x347204
- (void)begin:(id)arg1 at:(double)arg2; // IMP: 0x347268
- (BOOL)finish:(id)arg1 room:(id)arg2 error:(id)arg3 at:(double)arg4; // IMP: 0x34729c
- (id)uid; // IMP: 0x34746c
- (id)roomID; // IMP: 0x347470
- (id)request; // IMP: 0x347474
- (BOOL)verifiedLive; // IMP: 0x347478
- (double)refreshInterval; // IMP: 0x347480
@end

// Binary Class Addr: 0x886c18 | Module: DY778/SmartLive | Size: 152 bytes
@interface DY778SLCoordinator : NSObject {
@public
    BOOL _roomActive; // +0x8 (1B)
    UIViewController *_host; // +0x10 (8B)
    NSString *_room; // +0x18 (8B)
    NSString *_account; // +0x20 (8B)
    NSTimer *_timer; // +0x28 (8B)
    NSTimer *_actionTimer; // +0x30 (8B)
    DY778LiveFloatingButton *_button; // +0x38 (8B)
    DY778SLPanel *_panel; // +0x40 (8B)
    UIView *_entry; // +0x48 (8B)
    UIView *_officialPage; // +0x50 (8B)
    DY778SLAuto *_automatic; // +0x58 (8B)
    NSDictionary *_groupState; // +0x60 (8B)
    NSMutableSet *_automaticVisited; // +0x68 (8B)
    NSArray *_lastTexts; // +0x70 (8B)
    NSMutableOrderedSet *_notices; // +0x78 (8B)
    NSString *_roomTitle; // +0x80 (8B)
    NSUInteger _visit; // +0x88 (8B)
    double _nextDiscoveryScan; // +0x90 (8B)
}
@property (nonatomic, weak) UIViewController *host;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *account;
@property (nonatomic) BOOL roomActive;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, strong) NSTimer *actionTimer;
@property (nonatomic, strong) DY778LiveFloatingButton *button;
@property (nonatomic, weak) DY778SLPanel *panel;
@property (nonatomic, weak) UIView *entry;
@property (nonatomic, weak) UIView *officialPage;
@property (nonatomic, strong) DY778SLAuto *automatic;
@property (nonatomic, copy) NSDictionary *groupState;
@property (nonatomic, strong) NSMutableSet *automaticVisited;
@property (nonatomic, copy) NSArray *lastTexts;
@property (nonatomic, strong) NSMutableOrderedSet *notices;
@property (nonatomic, copy) NSString *roomTitle;
@property (nonatomic) NSUInteger visit;
@property (nonatomic) double nextDiscoveryScan;
+ (id)shared; // IMP: 0x350240
- (id)init; // IMP: 0x34a708
- (id)displayState; // IMP: 0x34a77c
- (void)clearState; // IMP: 0x34a7b8
- (void)activate:(id)arg1; // IMP: 0x34a848
- (void)resign:(id)arg1; // IMP: 0x34a9d8
- (void)leave:(id)arg1; // IMP: 0x34aa3c
- (BOOL)canRun; // IMP: 0x34aab4
- (BOOL)isViewing; // IMP: 0x34aae4
- (void)open; // IMP: 0x34ac7c
- (void)pauseAutomatic; // IMP: 0x34ae9c
- (void)scheduleAutomatic; // IMP: 0x34af20
- (void)runAutomatic; // IMP: 0x34b044
- (void)publishStatus; // IMP: 0x34bcfc
- (void)tick; // IMP: 0x34c880
- (void)discoverEntry; // IMP: 0x34cf24
- (id)host; // IMP: 0x34d74c
- (void)setHost:(id)arg1; // IMP: 0x34d760
- (id)room; // IMP: 0x34d764
- (void)setRoom:(id)arg1; // IMP: 0x34d768
- (id)account; // IMP: 0x34d76c
- (void)setAccount:(id)arg1; // IMP: 0x34d770
- (BOOL)roomActive; // IMP: 0x34d774
- (void)setRoomActive:(BOOL)arg1; // IMP: 0x34d778
- (id)timer; // IMP: 0x34d77c
- (void)setTimer:(id)arg1; // IMP: 0x34d780
- (id)actionTimer; // IMP: 0x34d79c
- (void)setActionTimer:(id)arg1; // IMP: 0x34d7a0
- (id)button; // IMP: 0x34d7bc
- (void)setButton:(id)arg1; // IMP: 0x34d7c0
- (id)panel; // IMP: 0x34d7dc
- (void)setPanel:(id)arg1; // IMP: 0x34d7f0
- (id)entry; // IMP: 0x34d7f4
- (void)setEntry:(id)arg1; // IMP: 0x34d808
- (id)officialPage; // IMP: 0x34d80c
- (void)setOfficialPage:(id)arg1; // IMP: 0x34d820
- (id)automatic; // IMP: 0x34d824
- (void)setAutomatic:(id)arg1; // IMP: 0x34d828
- (id)groupState; // IMP: 0x34d844
- (void)setGroupState:(id)arg1; // IMP: 0x34d848
- (id)automaticVisited; // IMP: 0x34d84c
- (void)setAutomaticVisited:(id)arg1; // IMP: 0x34d850
- (id)lastTexts; // IMP: 0x34d86c
- (void)setLastTexts:(id)arg1; // IMP: 0x34d870
- (id)notices; // IMP: 0x34d874
- (void)setNotices:(id)arg1; // IMP: 0x34d878
- (id)roomTitle; // IMP: 0x34d894
- (void)setRoomTitle:(id)arg1; // IMP: 0x34d898
- (NSUInteger)visit; // IMP: 0x34d89c
- (void)setVisit:(NSUInteger)arg1; // IMP: 0x34d8a0
- (double)nextDiscoveryScan; // IMP: 0x34d8a4
- (void)setNextDiscoveryScan:(double)arg1; // IMP: 0x34d8a8
@end

// Binary Class Addr: 0x886c90 | Module: DY778/SmartLive | Size: 168 bytes
@interface DY778SLAuto : NSObject {
@public
    NSMutableDictionary *_records; // +0x8 (8B)
    NSMutableArray *_order; // +0x10 (8B)
    NSString *_account; // +0x18 (8B)
    NSString *_room; // +0x20 (8B)
    NSString *_key; // +0x28 (8B)
    NSString *_watchAccount; // +0x30 (8B)
    NSString *_watchRoom; // +0x38 (8B)
    double _watchSeconds; // +0x40 (8B)
    double _watchAt; // +0x48 (8B)
    BOOL _watchRunning; // +0x50 (1B)
    /* anonymous struct */ void *_timing; // +0x58 (16B)
    NSDictionary *_seed; // +0x68 (8B)
    NSDictionary *_pending; // +0x70 (8B)
    NSSet *_candidateKeys; // +0x78 (8B)
    BOOL _active; // +0x80 (1B)
    NSUInteger _serial; // +0x88 (8B)
    double _now; // +0x90 (8B)
    double _operationDelay; // +0x98 (8B)
    double _nextWakeTime; // +0xa0 (8B)
}
@property (nonatomic, readonly, copy) NSDictionary *snapshot;
@property (nonatomic) double operationDelay;
@property (nonatomic, assign) /* anonymous struct */ void *timing;
@property (nonatomic, readonly) double nextWakeTime;
- (id)init; // IMP: 0x3509e4
- (id)record; // IMP: 0x350a34
- (void)status:(id)arg1 text:(id)arg2; // IMP: 0x350a60
- (void)abandonPendingAtTime:(double)arg1; // IMP: 0x350ac8
- (void)observeViewingAccount:(id)arg1 room:(id)arg2 watching:(BOOL)arg3 now:(double)arg4; // IMP: 0x350b8c
- (double)watchedAtTime:(double)arg1; // IMP: 0x350c9c
- (void)synchronizeAccount:(id)arg1 room:(id)arg2 seed:(id)arg3 active:(BOOL)arg4 now:(double)arg5; // IMP: 0x350d14
- (id)planAtTime:(double)arg1; // IMP: 0x351308
- (id)command:(id)arg1 taskID:(id)arg2 body:(id)arg3 now:(double)arg4; // IMP: 0x3517d4
- (id)readAtTime:(double)arg1; // IMP: 0x351c5c
- (id)nextCurrentCommandAtTime:(double)arg1; // IMP: 0x351cf0
- (BOOL)acceptResponse:(id)arg1 error:(id)arg2 command:(id)arg3 now:(double)arg4; // IMP: 0x3526d4
- (id)seedFromCandidates:(id)arg1 account:(id)arg2 room:(id)arg3 now:(double)arg4; // IMP: 0x353288
- (id)nextCommandAtTime:(double)arg1; // IMP: 0x35373c
- (id)snapshot; // IMP: 0x353950
- (/* anonymous struct */ void *)timing; // IMP: 0x353cc8
- (void)setTiming:(/* anonymous struct */ void *)arg1; // IMP: 0x353cd0
- (double)operationDelay; // IMP: 0x353cd8
- (void)setOperationDelay:(double)arg1; // IMP: 0x353ce0
- (double)nextWakeTime; // IMP: 0x353ce8
@end

// Binary Class Addr: 0x886d08 | Module: DY778/SmartLive | Size: 56 bytes
@interface DY778SLNativeCall : NSObject {
@public
    BOOL _finished; // +0x8 (1B)
    BOOL _started; // +0x9 (1B)
    UIViewController *_host; // +0x10 (8B)
    NSString *_room; // +0x18 (8B)
    NSString *_account; // +0x20 (8B)
    id /* block */ _response; // +0x28 (8B)
    id _keeper; // +0x30 (8B)
}
@property (nonatomic, weak) UIViewController *host;
@property (nonatomic, copy) NSString *room;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, copy) id /* block */ response;
@property (nonatomic, strong) id keeper;
@property (nonatomic) BOOL finished;
@property (nonatomic) BOOL started;
- (void)finish:(id)arg1 error:(id)arg2; // IMP: 0x356b74
- (id)host; // IMP: 0x356cb4
- (void)setHost:(id)arg1; // IMP: 0x356cc8
- (id)room; // IMP: 0x356ccc
- (void)setRoom:(id)arg1; // IMP: 0x356cd0
- (id)account; // IMP: 0x356cd4
- (void)setAccount:(id)arg1; // IMP: 0x356cd8
- (id /* block */)response; // IMP: 0x356cdc
- (void)setResponse:(id /* block */)arg1; // IMP: 0x356ce0
- (id)keeper; // IMP: 0x356ce4
- (void)setKeeper:(id)arg1; // IMP: 0x356ce8
- (BOOL)finished; // IMP: 0x356d04
- (void)setFinished:(BOOL)arg1; // IMP: 0x356d08
- (BOOL)started; // IMP: 0x356d0c
- (void)setStarted:(BOOL)arg1; // IMP: 0x356d10
@end

// Binary Class Addr: 0x886d58 | Module: DY778/SmartLive | Size: 88 bytes
@interface DY778SLOTarget : NSObject {
@public
    UIControl *_control; // +0x8 (8B)
    id _listener; // +0x10 (8B)
    id _leaf; // +0x18 (8B)
    id _marker; // +0x20 (8B)
    UIView *_view; // +0x28 (8B)
    NSArray *_nodes; // +0x30 (8B)
    NSString *_event; // +0x38 (8B)
    NSUInteger _controlEvent; // +0x40 (8B)
    CGPoint _point; // +0x48 (16B)
}
@property (nonatomic, strong) UIControl *control;
@property (nonatomic, strong) id listener;
@property (nonatomic, strong) id leaf;
@property (nonatomic, strong) id marker;
@property (nonatomic, strong) UIView *view;
@property (nonatomic, copy) NSArray *nodes;
@property (nonatomic, copy) NSString *event;
@property (nonatomic) CGPoint point;
@property (nonatomic) NSUInteger controlEvent;
- (id)control; // IMP: 0x35a47c
- (void)setControl:(id)arg1; // IMP: 0x35a480
- (id)listener; // IMP: 0x35a49c
- (void)setListener:(id)arg1; // IMP: 0x35a4a0
- (id)leaf; // IMP: 0x35a4bc
- (void)setLeaf:(id)arg1; // IMP: 0x35a4c0
- (id)marker; // IMP: 0x35a4dc
- (void)setMarker:(id)arg1; // IMP: 0x35a4e0
- (id)view; // IMP: 0x35a4fc
- (void)setView:(id)arg1; // IMP: 0x35a500
- (id)nodes; // IMP: 0x35a51c
- (void)setNodes:(id)arg1; // IMP: 0x35a520
- (id)event; // IMP: 0x35a524
- (void)setEvent:(id)arg1; // IMP: 0x35a528
- (CGPoint)point; // IMP: 0x35a52c
- (void)setPoint:(CGPoint)arg1; // IMP: 0x35a534
- (NSUInteger)controlEvent; // IMP: 0x35a53c
- (void)setControlEvent:(NSUInteger)arg1; // IMP: 0x35a540
@end

// Binary Class Addr: 0x886da8 | Module: DY778/SmartLive | Size: 32 bytes
@interface DY778SLRecords : NSObject {
@public
    NSUserDefaults *_defaults; // +0x8 (8B)
    NSMutableArray *_records; // +0x10 (8B)
    NSMutableDictionary *_lastSnapshots; // +0x18 (8B)
}
- (id)initWithDefaults:(id)arg1; // IMP: 0x35f358
- (BOOL)observe:(id)arg1 roomTitle:(id)arg2 time:(double)arg3; // IMP: 0x35fa24
- (id)recordsForAccount:(id)arg1; // IMP: 0x360190
- (void)clearAccount:(id)arg1; // IMP: 0x360240
@end

// Binary Class Addr: 0x886dd0 | Module: DY778/SmartLive | Size: 80 bytes
@interface DY778SLPanel : UIViewController {
@public
    id /* block */ _snapshotProvider; // +0x8 (8B)
    id /* block */ _dismissed; // +0x10 (8B)
    UILabel *_roomLabel; // +0x18 (8B)
    UILabel *_prizeLabel; // +0x20 (8B)
    UILabel *_infoLabel; // +0x28 (8B)
    UILabel *_clockLabel; // +0x30 (8B)
    UILabel *_conditionsLabel; // +0x38 (8B)
    UILabel *_stateLabel; // +0x40 (8B)
    UIImageView *_stateIcon; // +0x48 (8B)
}
@property (nonatomic, strong) UILabel *roomLabel;
@property (nonatomic, strong) UILabel *prizeLabel;
@property (nonatomic, strong) UILabel *infoLabel;
@property (nonatomic, strong) UILabel *clockLabel;
@property (nonatomic, strong) UILabel *conditionsLabel;
@property (nonatomic, strong) UILabel *stateLabel;
@property (nonatomic, strong) UIImageView *stateIcon;
@property (nonatomic, copy) id /* block */ snapshotProvider;
@property (nonatomic, copy) id /* block */ dismissed;
- (void)viewDidLoad; // IMP: 0x360b24
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x3618e8
- (void)viewDidDisappear:(BOOL)arg1; // IMP: 0x36192c
- (void)close; // IMP: 0x36199c
- (void)refresh; // IMP: 0x3619a0
- (id /* block */)snapshotProvider; // IMP: 0x361d20
- (void)setSnapshotProvider:(id /* block */)arg1; // IMP: 0x361d2c
- (id /* block */)dismissed; // IMP: 0x361d38
- (void)setDismissed:(id /* block */)arg1; // IMP: 0x361d44
- (id)roomLabel; // IMP: 0x361d50
- (void)setRoomLabel:(id)arg1; // IMP: 0x361d5c
- (id)prizeLabel; // IMP: 0x361d88
- (void)setPrizeLabel:(id)arg1; // IMP: 0x361d94
- (id)infoLabel; // IMP: 0x361dc0
- (void)setInfoLabel:(id)arg1; // IMP: 0x361dcc
- (id)clockLabel; // IMP: 0x361df8
- (void)setClockLabel:(id)arg1; // IMP: 0x361e04
- (id)conditionsLabel; // IMP: 0x361e30
- (void)setConditionsLabel:(id)arg1; // IMP: 0x361e3c
- (id)stateLabel; // IMP: 0x361e68
- (void)setStateLabel:(id)arg1; // IMP: 0x361e74
- (id)stateIcon; // IMP: 0x361ea0
- (void)setStateIcon:(id)arg1; // IMP: 0x361eac
@end

// Binary Class Addr: 0x886e20 | Module: DY778/SmartLive | Size: 32 bytes
@interface DY778SLHistoryController : UITableViewController {
@public
    NSArray *_items; // +0x8 (8B)
    NSString *_account; // +0x10 (8B)
    NSTimer *_accountTimer; // +0x18 (8B)
}
@property (nonatomic, copy) NSArray *items;
@property (nonatomic, copy) NSString *account;
@property (nonatomic, strong) NSTimer *accountTimer;
- (id)init; // IMP: 0x362324
- (void)viewDidLoad; // IMP: 0x362348
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x362404
- (void)viewDidDisappear:(BOOL)arg1; // IMP: 0x3624b8
- (void)dealloc; // IMP: 0x362544
- (void)reload; // IMP: 0x362584
- (id)dateText:(id)arg1; // IMP: 0x3626c0
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x362754
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x362764
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x3629d4
- (void)clear; // IMP: 0x362c40
- (id)items; // IMP: 0x362ccc
- (void)setItems:(id)arg1; // IMP: 0x362cd8
- (id)account; // IMP: 0x362ce4
- (void)setAccount:(id)arg1; // IMP: 0x362cf0
- (id)accountTimer; // IMP: 0x362cfc
- (void)setAccountTimer:(id)arg1; // IMP: 0x362d08
@end
