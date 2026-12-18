//
//  DYins_DK_Classes.h
//  Subsystem [DK] — 61 Classes Recovered from DYins.dylib
//
#pragma once
#import "DYinsProtocols.h"

// Binary Class Addr: 0x87ff30 | Module: DK/Features | Size: 64 bytes
@interface DKPadTimeInsets : NSObject {
@public
    NSLayoutConstraint *_left; // +0x8 (8B)
    NSLayoutConstraint *_right; // +0x10 (8B)
    double _baseLeft; // +0x18 (8B)
    double _baseRight; // +0x20 (8B)
    double _lastLeft; // +0x28 (8B)
    double _lastRight; // +0x30 (8B)
    double _inset; // +0x38 (8B)
}
@property (nonatomic, weak) NSLayoutConstraint *left;
@property (nonatomic, weak) NSLayoutConstraint *right;
@property (nonatomic) double baseLeft;
@property (nonatomic) double baseRight;
@property (nonatomic) double lastLeft;
@property (nonatomic) double lastRight;
@property (nonatomic) double inset;
- (id)left; // IMP: 0x0078c0
- (void)setLeft:(id)arg1; // IMP: 0x0078d4
- (id)right; // IMP: 0x0078d8
- (void)setRight:(id)arg1; // IMP: 0x0078ec
- (double)baseLeft; // IMP: 0x0078f0
- (void)setBaseLeft:(double)arg1; // IMP: 0x0078f4
- (double)baseRight; // IMP: 0x0078f8
- (void)setBaseRight:(double)arg1; // IMP: 0x0078fc
- (double)lastLeft; // IMP: 0x007900
- (void)setLastLeft:(double)arg1; // IMP: 0x007904
- (double)lastRight; // IMP: 0x007908
- (void)setLastRight:(double)arg1; // IMP: 0x00790c
- (double)inset; // IMP: 0x007910
- (void)setInset:(double)arg1; // IMP: 0x007914
@end

// Binary Class Addr: 0x87ff58 | Module: DK/Features | Size: 56 bytes
@interface DKProgressTimeView : UIView {
@public
    BOOL _wakeup; // +0x8 (1B)
    BOOL _inlineFits; // +0x9 (1B)
    AWEFeedProgressSlider *_slider; // +0x10 (8B)
    NSInteger _elapsed; // +0x18 (8B)
    NSInteger _total; // +0x20 (8B)
    UILabel *_leadingLabel; // +0x28 (8B)
    UILabel *_trailingLabel; // +0x30 (8B)
}
@property (nonatomic, weak) AWEFeedProgressSlider *slider;
@property (nonatomic, readonly) NSInteger elapsed;
@property (nonatomic, readonly) NSInteger total;
@property (nonatomic) BOOL wakeup;
@property (nonatomic, readonly) BOOL inlineFits;
@property (nonatomic, assign, readonly) UILabel *leadingLabel;
@property (nonatomic, assign, readonly) UILabel *trailingLabel;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x007f4c
- (void)setElapsed:(NSInteger)arg1 total:(NSInteger)arg2; // IMP: 0x007fc8
- (void)setWakeup:(BOOL)arg1; // IMP: 0x008098
- (void)syncVisibility; // IMP: 0x008110
- (double)pixelAligned:(double)arg1; // IMP: 0x00818c
- (void)refresh; // IMP: 0x0081d4
- (void)layoutLabels; // IMP: 0x008518
- (id)slider; // IMP: 0x0087c8
- (void)setSlider:(id)arg1; // IMP: 0x0087e4
- (NSInteger)elapsed; // IMP: 0x0087f4
- (NSInteger)total; // IMP: 0x008800
- (BOOL)wakeup; // IMP: 0x00880c
- (BOOL)inlineFits; // IMP: 0x008818
- (id)leadingLabel; // IMP: 0x008824
- (id)trailingLabel; // IMP: 0x008830
@end

// Binary Class Addr: 0x87ffd0 | Module: DK/Features | Size: 40 bytes
@interface DKShareCircleImageState : NSObject {
@public
    UIImage *_nativeImage; // +0x8 (8B)
    UIImage *_installedImage; // +0x10 (8B)
    UIColor *_nativeColor; // +0x18 (8B)
    UIColor *_installedColor; // +0x20 (8B)
}
@property (nonatomic, strong) UIImage *nativeImage;
@property (nonatomic, strong) UIImage *installedImage;
@property (nonatomic, strong) UIColor *nativeColor;
@property (nonatomic, strong) UIColor *installedColor;
- (id)nativeImage; // IMP: 0x00d8cc
- (void)setNativeImage:(id)arg1; // IMP: 0x00d8d0
- (id)installedImage; // IMP: 0x00d8ec
- (void)setInstalledImage:(id)arg1; // IMP: 0x00d8f0
- (id)nativeColor; // IMP: 0x00d90c
- (void)setNativeColor:(id)arg1; // IMP: 0x00d910
- (id)installedColor; // IMP: 0x00d92c
- (void)setInstalledColor:(id)arg1; // IMP: 0x00d930
@end

// Binary Class Addr: 0x88a110 | Module: DK/SharedAndSettings | Size: 16 bytes
@interface DKGlassFlexView : UIVisualEffectView {
@public
    UIView *_flexSourceView; // +0x8 (8B)
}
@property (nonatomic, weak) UIView *flexSourceView;
- (id)_flexInteractionGestureView; // IMP: 0x02b008
- (id)flexSourceView; // IMP: 0x02b090
- (void)setFlexSourceView:(id)arg1; // IMP: 0x02b0ac
@end
// Binary Class Addr: 0x87fff8 | Module: DK/SharedAndSettings | Size: 8 bytes
@interface DKShareCircleGlassView : DKGlassFlexView {
@public
}
- (void)layoutSubviews; // IMP: 0x00d970
@end

// Binary Class Addr: 0x880070 | Module: DK/Features | Size: 56 bytes
@interface DKFeedCardBackdropView : UIImageView {
@public
    BOOL _samplePending; // +0x8 (1B)
    BOOL _resamplePending; // +0x9 (1B)
    double _contentBottom; // +0x10 (8B)
    CGRect _sourceBounds; // +0x18 (32B)
}
@property (nonatomic) BOOL samplePending;
@property (nonatomic) BOOL resamplePending;
@property (nonatomic) double contentBottom;
@property (nonatomic) CGRect sourceBounds;
- (BOOL)samplePending; // IMP: 0x01a2f0
- (void)setSamplePending:(BOOL)arg1; // IMP: 0x01a2fc
- (BOOL)resamplePending; // IMP: 0x01a308
- (void)setResamplePending:(BOOL)arg1; // IMP: 0x01a314
- (double)contentBottom; // IMP: 0x01a320
- (void)setContentBottom:(double)arg1; // IMP: 0x01a32c
- (CGRect)sourceBounds; // IMP: 0x01a338
- (void)setSourceBounds:(CGRect)arg1; // IMP: 0x01a344
@end

// Binary Class Addr: 0x8800c0 | Module: DK/Chat | Size: 24 bytes
@interface DKChatMenuCornerState : NSObject {
@public
    double _radius; // +0x8 (8B)
    NSString *_curve; // +0x10 (8B)
}
@property (nonatomic) double radius;
@property (nonatomic, copy) NSString *curve;
- (double)radius; // IMP: 0x01b094
- (void)setRadius:(double)arg1; // IMP: 0x01b09c
- (id)curve; // IMP: 0x01b0a4
- (void)setCurve:(id)arg1; // IMP: 0x01b0a8
@end

// Binary Class Addr: 0x880110 | Module: DK/Chat | Size: 40 bytes
@interface DKChatMenuIconState : NSObject {
@public
    BOOL _forceTemplate; // +0x8 (1B)
    UIColor *_tintColor; // +0x10 (8B)
    UIImage *_nativeImage; // +0x18 (8B)
    UIImage *_installedImage; // +0x20 (8B)
}
@property (nonatomic, strong) UIColor *tintColor;
@property (nonatomic) BOOL forceTemplate;
@property (nonatomic, strong) UIImage *nativeImage;
@property (nonatomic, strong) UIImage *installedImage;
- (id)tintColor; // IMP: 0x01b0b4
- (void)setTintColor:(id)arg1; // IMP: 0x01b0b8
- (BOOL)forceTemplate; // IMP: 0x01b0d4
- (void)setForceTemplate:(BOOL)arg1; // IMP: 0x01b0d8
- (id)nativeImage; // IMP: 0x01b0dc
- (void)setNativeImage:(id)arg1; // IMP: 0x01b0e0
- (id)installedImage; // IMP: 0x01b0fc
- (void)setInstalledImage:(id)arg1; // IMP: 0x01b100
@end

// Binary Class Addr: 0x880160 | Module: DK/Features | Size: 72 bytes
@interface DKRichCenterState : NSObject {
@public
    UIImageView *_imageView; // +0x8 (8B)
    NSInteger _imageMode; // +0x10 (8B)
    CGAffineTransform _applied; // +0x18 (48B)
}
@property (nonatomic) CGAffineTransform applied;
@property (nonatomic, weak) UIImageView *imageView;
@property (nonatomic) NSInteger imageMode;
- (CGAffineTransform)applied; // IMP: 0x01e5e8
- (void)setApplied:(CGAffineTransform)arg1; // IMP: 0x01e5fc
- (id)imageView; // IMP: 0x01e614
- (void)setImageView:(id)arg1; // IMP: 0x01e628
- (NSInteger)imageMode; // IMP: 0x01e62c
- (void)setImageMode:(NSInteger)arg1; // IMP: 0x01e630
@end

// Binary Class Addr: 0x8801b0 | Module: DK/Features | Size: 16 bytes
@interface DKDetailTableReference : NSObject {
@public
    UITableView *_table; // +0x8 (8B)
}
@property (nonatomic, weak) UITableView *table;
- (id)table; // IMP: 0x01f160
- (void)setTable:(id)arg1; // IMP: 0x01f174
@end

// Binary Class Addr: 0x880200 | Module: DK/Chat | Size: 9 bytes
@interface DKChatStreakTips : NSObject {
@public
    BOOL _ended; // +0x8 (1B)
}
@property (nonatomic) BOOL ended;
- (BOOL)ended; // IMP: 0x023ac0
- (void)setEnded:(BOOL)arg1; // IMP: 0x023ac4
@end

// Binary Class Addr: 0x880250 | Module: DK/Chat | Size: 64 bytes
@interface DKChatTopSlot : NSObject {
@public
    BOOL _glass; // +0x8 (1B)
    UIView *_source; // +0x10 (8B)
    double _radius; // +0x18 (8B)
    CGRect _frame; // +0x20 (32B)
}
@property (nonatomic, weak) UIView *source;
@property (nonatomic) CGRect frame;
@property (nonatomic) double radius;
@property (nonatomic) BOOL glass;
- (id)source; // IMP: 0x023ac8
- (void)setSource:(id)arg1; // IMP: 0x023adc
- (CGRect)frame; // IMP: 0x023ae0
- (void)setFrame:(CGRect)arg1; // IMP: 0x023ae4
- (double)radius; // IMP: 0x023ae8
- (void)setRadius:(double)arg1; // IMP: 0x023aec
- (BOOL)glass; // IMP: 0x023af0
- (void)setGlass:(BOOL)arg1; // IMP: 0x023af4
@end

// Binary Class Addr: 0x880278 | Module: DK/Chat | Size: 40 bytes
@interface DKChatTopLayout : NSObject {
@public
    NSArray *_slots; // +0x8 (8B)
    NSHashTable *_moved; // +0x10 (8B)
    NSMapTable *_clips; // +0x18 (8B)
    UIView *_onlineDot; // +0x20 (8B)
}
@property (nonatomic, strong) NSArray *slots;
@property (nonatomic, strong) NSHashTable *moved;
@property (nonatomic, strong) NSMapTable *clips;
@property (nonatomic, weak) UIView *onlineDot;
- (id)init; // IMP: 0x023afc
- (void)reset; // IMP: 0x023b68
- (void)allowOverflow:(id)arg1; // IMP: 0x023d04
- (void)move:(id)arg1 content:(CGRect)arg2 to:(CGPoint)arg3 scale:(double)arg4 carrier:(id)arg5; // IMP: 0x023d98
- (id)slots; // IMP: 0x023f2c
- (void)setSlots:(id)arg1; // IMP: 0x023f30
- (id)moved; // IMP: 0x023f4c
- (void)setMoved:(id)arg1; // IMP: 0x023f50
- (id)clips; // IMP: 0x023f6c
- (void)setClips:(id)arg1; // IMP: 0x023f70
- (id)onlineDot; // IMP: 0x023f8c
- (void)setOnlineDot:(id)arg1; // IMP: 0x023fa0
@end

// Binary Class Addr: 0x8802c8 | Module: DK/SharedAndSettings | Size: 40 bytes
@interface DKAdjustSpec : NSObject {
@public
    NSInteger _kind; // +0x8 (8B)
    NSInteger _defaultValue; // +0x10 (8B)
    /* anonymous struct */ void *_normal; // +0x18 (16B)
}
@property (nonatomic, readonly) NSInteger kind;
@property (nonatomic, assign, readonly) /* anonymous struct */ void *normal;
@property (nonatomic, readonly) NSInteger defaultValue;
- (id)initWithKind:(NSInteger)arg1 minimum:(NSInteger)arg2 maximum:(NSInteger)arg3 defaultValue:(NSInteger)arg4; // IMP: 0x028378
- (NSInteger)kind; // IMP: 0x0283c4
- (/* anonymous struct */ void *)normal; // IMP: 0x0283c8
- (NSInteger)defaultValue; // IMP: 0x0283d0
@end

// Binary Class Addr: 0x880368 | Module: DK/Chat | Size: 48 bytes
@interface DKChatTopBlur : NSObject {
@public
    BOOL _nativeHidden; // +0x8 (1B)
    UIVisualEffectView *_view; // +0x10 (8B)
    UIView *_mask; // +0x18 (8B)
    CAGradientLayer *_gradient; // +0x20 (8B)
    UIScrollView *_table; // +0x28 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *view;
@property (nonatomic, strong) UIView *mask;
@property (nonatomic, strong) CAGradientLayer *gradient;
@property (nonatomic, weak) UIScrollView *table;
@property (nonatomic) BOOL nativeHidden;
- (id)init; // IMP: 0x02bb50
- (void)restore; // IMP: 0x02bc9c
- (id)view; // IMP: 0x02bd24
- (void)setView:(id)arg1; // IMP: 0x02bd28
- (id)mask; // IMP: 0x02bd44
- (void)setMask:(id)arg1; // IMP: 0x02bd48
- (id)gradient; // IMP: 0x02bd64
- (void)setGradient:(id)arg1; // IMP: 0x02bd68
- (id)table; // IMP: 0x02bd84
- (void)setTable:(id)arg1; // IMP: 0x02bd98
- (BOOL)nativeHidden; // IMP: 0x02bd9c
- (void)setNativeHidden:(BOOL)arg1; // IMP: 0x02bda0
@end

// Binary Class Addr: 0x8803e0 | Module: DK/SharedAndSettings | Size: 48 bytes
@interface DKSVGDocumentCheck : NSObject <NSXMLParserDelegate> {
@public
    BOOL _root; // +0x8 (1B)
    NSUInteger _depth; // +0x10 (8B)
    NSUInteger _nodes; // +0x18 (8B)
    NSString *_failure; // +0x20 (8B)
    NSMutableString *_styleText; // +0x28 (8B)
}
@property (nonatomic) NSUInteger depth;
@property (nonatomic) NSUInteger nodes;
@property (nonatomic) BOOL root;
@property (nonatomic, copy) NSString *failure;
@property (nonatomic, strong) NSMutableString *styleText;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)parser:(id)arg1 didStartElement:(id)arg2 namespaceURI:(id)arg3 qualifiedName:(id)arg4 attributes:(id)arg5; // IMP: 0x02bef0
- (void)parser:(id)arg1 didEndElement:(id)arg2 namespaceURI:(id)arg3 qualifiedName:(id)arg4; // IMP: 0x02c170
- (void)parser:(id)arg1 foundCharacters:(id)arg2; // IMP: 0x02c20c
- (void)parser:(id)arg1 foundCDATA:(id)arg2; // IMP: 0x02c244
- (NSUInteger)depth; // IMP: 0x02c2a4
- (void)setDepth:(NSUInteger)arg1; // IMP: 0x02c2a8
- (NSUInteger)nodes; // IMP: 0x02c2ac
- (void)setNodes:(NSUInteger)arg1; // IMP: 0x02c2b0
- (BOOL)root; // IMP: 0x02c2b4
- (void)setRoot:(BOOL)arg1; // IMP: 0x02c2b8
- (id)failure; // IMP: 0x02c2bc
- (void)setFailure:(id)arg1; // IMP: 0x02c2c0
- (id)styleText; // IMP: 0x02c2c4
- (void)setStyleText:(id)arg1; // IMP: 0x02c2c8
@end

// Binary Class Addr: 0x880458 | Module: DK/SharedAndSettings | Size: 72 bytes
@interface DKPromptSession : NSObject {
@public
    id /* block */ _onDismiss; // +0x8 (8B)
    BOOL _sceneWasSpecified; // +0x10 (1B)
    BOOL _finished; // +0x11 (1B)
    BOOL _closed; // +0x12 (1B)
    BOOL _cardConsumed; // +0x13 (1B)
    NSString *_identifier; // +0x18 (8B)
    NSString *_ownerIdentifier; // +0x20 (8B)
    DKPromptContent *_content; // +0x28 (8B)
    UIWindowScene *_scene; // +0x30 (8B)
    DKPromptScenePresenter *_presenter; // +0x38 (8B)
    NSMutableSet *_consumedActions; // +0x40 (8B)
}
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *ownerIdentifier;
@property (nonatomic, strong) DKPromptContent *content;
@property (nonatomic, weak) UIWindowScene *scene;
@property (nonatomic) BOOL sceneWasSpecified;
@property (nonatomic, weak) DKPromptScenePresenter *presenter;
@property (nonatomic) BOOL finished;
@property (atomic) BOOL closed;
@property (nonatomic) BOOL cardConsumed;
@property (nonatomic, strong) NSMutableSet *consumedActions;
@property (atomic, copy) id /* block */ onDismiss;
- (void)setOnDismiss:(id /* block */)arg1; // IMP: 0x02d938
- (id /* block */)onDismiss; // IMP: 0x02d984
- (id)init; // IMP: 0x02d9b4
- (void)update:(id)arg1; // IMP: 0x02da44
- (void)finish:(id)arg1; // IMP: 0x02da94
- (void)dismiss; // IMP: 0x02dae4
- (void)nudge; // IMP: 0x02db18
- (id)identifier; // IMP: 0x02db4c
- (void)setIdentifier:(id)arg1; // IMP: 0x02db50
- (id)ownerIdentifier; // IMP: 0x02db54
- (void)setOwnerIdentifier:(id)arg1; // IMP: 0x02db58
- (id)content; // IMP: 0x02db5c
- (void)setContent:(id)arg1; // IMP: 0x02db60
- (id)scene; // IMP: 0x02db7c
- (void)setScene:(id)arg1; // IMP: 0x02db90
- (BOOL)sceneWasSpecified; // IMP: 0x02db94
- (void)setSceneWasSpecified:(BOOL)arg1; // IMP: 0x02db98
- (id)presenter; // IMP: 0x02db9c
- (void)setPresenter:(id)arg1; // IMP: 0x02dbb0
- (BOOL)finished; // IMP: 0x02dbb4
- (void)setFinished:(BOOL)arg1; // IMP: 0x02dbb8
- (BOOL)closed; // IMP: 0x02dbbc
- (void)setClosed:(BOOL)arg1; // IMP: 0x02dbc4
- (BOOL)cardConsumed; // IMP: 0x02dbc8
- (void)setCardConsumed:(BOOL)arg1; // IMP: 0x02dbcc
- (id)consumedActions; // IMP: 0x02dbd0
- (void)setConsumedActions:(id)arg1; // IMP: 0x02dbd4
@end

// Binary Class Addr: 0x8804a8 | Module: DK/SharedAndSettings | Size: 16 bytes
@interface DKPromptWindowObserver : UIView {
@public
    id /* block */ _onLayout; // +0x8 (8B)
}
@property (nonatomic, copy) id /* block */ onLayout;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x02e604
- (void)layoutSubviews; // IMP: 0x02e6a8
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x02e704
- (id /* block */)onLayout; // IMP: 0x02e76c
- (void)setOnLayout:(id /* block */)arg1; // IMP: 0x02e778
@end

// Binary Class Addr: 0x8804f8 | Module: DK/SharedAndSettings | Size: 152 bytes
@interface DKPromptScenePresenter : NSObject {
@public
    BOOL _pumping; // +0x8 (1B)
    UIWindowScene *_scene; // +0x10 (8B)
    DKPromptQueue *_queue; // +0x18 (8B)
    NSMutableDictionary *_sessions; // +0x20 (8B)
    DKPromptView *_view; // +0x28 (8B)
    DKPromptWindowObserver *_observer; // +0x30 (8B)
    NSTimer *_timer; // +0x38 (8B)
    DKPromptContent *_displayedContent; // +0x40 (8B)
    NSString *_displayedIdentifier; // +0x48 (8B)
    NSInteger _observedStyle; // +0x50 (8B)
    CGRect _observedBounds; // +0x58 (32B)
    UIEdgeInsets _observedInsets; // +0x78 (32B)
}
@property (nonatomic, weak) UIWindowScene *scene;
@property (nonatomic, strong) DKPromptQueue *queue;
@property (nonatomic, strong) NSMutableDictionary *sessions;
@property (nonatomic, strong) DKPromptView *view;
@property (nonatomic, strong) DKPromptWindowObserver *observer;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, strong) DKPromptContent *displayedContent;
@property (nonatomic, copy) NSString *displayedIdentifier;
@property (nonatomic) CGRect observedBounds;
@property (nonatomic) UIEdgeInsets observedInsets;
@property (nonatomic) NSInteger observedStyle;
@property (nonatomic) BOOL pumping;
- (id)init; // IMP: 0x02e7dc
- (void)invoke:(id)arg1; // IMP: 0x02e838
- (void)installInWindow:(id)arg1; // IMP: 0x02eb0c
- (void)refreshGeometry; // IMP: 0x02ed44
- (void)pump; // IMP: 0x02eef4
- (void)refreshGeometryAfterPump:(id)arg1; // IMP: 0x02f6c0
- (void)disconnect; // IMP: 0x02f72c
- (void)dealloc; // IMP: 0x02f87c
- (id)scene; // IMP: 0x02f8b4
- (void)setScene:(id)arg1; // IMP: 0x02f8c8
- (id)queue; // IMP: 0x02f8cc
- (void)setQueue:(id)arg1; // IMP: 0x02f8d0
- (id)sessions; // IMP: 0x02f8ec
- (void)setSessions:(id)arg1; // IMP: 0x02f8f0
- (id)view; // IMP: 0x02f90c
- (void)setView:(id)arg1; // IMP: 0x02f910
- (id)observer; // IMP: 0x02f92c
- (void)setObserver:(id)arg1; // IMP: 0x02f930
- (id)timer; // IMP: 0x02f94c
- (void)setTimer:(id)arg1; // IMP: 0x02f950
- (id)displayedContent; // IMP: 0x02f96c
- (void)setDisplayedContent:(id)arg1; // IMP: 0x02f970
- (id)displayedIdentifier; // IMP: 0x02f98c
- (void)setDisplayedIdentifier:(id)arg1; // IMP: 0x02f990
- (CGRect)observedBounds; // IMP: 0x02f994
- (void)setObservedBounds:(CGRect)arg1; // IMP: 0x02f998
- (UIEdgeInsets)observedInsets; // IMP: 0x02f99c
- (void)setObservedInsets:(UIEdgeInsets)arg1; // IMP: 0x02f9a8
- (NSInteger)observedStyle; // IMP: 0x02f9b4
- (void)setObservedStyle:(NSInteger)arg1; // IMP: 0x02f9b8
- (BOOL)pumping; // IMP: 0x02f9bc
- (void)setPumping:(BOOL)arg1; // IMP: 0x02f9c0
@end

// Binary Class Addr: 0x880598 | Module: DK/SharedAndSettings | Size: 32 bytes
@interface DKPromptQueueItem : NSObject {
@public
    NSString *_identifier; // +0x8 (8B)
    NSUInteger _sequence; // +0x10 (8B)
    double _duration; // +0x18 (8B)
}
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic) NSUInteger sequence;
@property (nonatomic) double duration;
- (id)identifier; // IMP: 0x031174
- (void)setIdentifier:(id)arg1; // IMP: 0x031178
- (NSUInteger)sequence; // IMP: 0x03117c
- (void)setSequence:(NSUInteger)arg1; // IMP: 0x031180
- (double)duration; // IMP: 0x031184
- (void)setDuration:(double)arg1; // IMP: 0x031188
@end

// Binary Class Addr: 0x8805c0 | Module: DK/SharedAndSettings | Size: 75 bytes
@interface DKPromptQueue : NSObject {
@public
    NSMutableArray *_items; // +0x8 (8B)
    NSMutableArray *_expired; // +0x10 (8B)
    DKPromptQueueItem *_current; // +0x18 (8B)
    NSUInteger _sequence; // +0x20 (8B)
    NSUInteger _mainSequence; // +0x28 (8B)
    NSUInteger _guestSequence; // +0x30 (8B)
    double _lastTime; // +0x38 (8B)
    double _elapsed; // +0x40 (8B)
    BOOL _hasTime; // +0x48 (1B)
    BOOL _active; // +0x49 (1B)
    BOOL _interacting; // +0x4a (1B)
}
@property (nonatomic, readonly, copy) NSArray *identifiers;
@property (nonatomic, readonly, copy) NSString *currentIdentifier;
@property (nonatomic, readonly) double nextDelay;
- (id)init; // IMP: 0x031190
- (id)identifiers; // IMP: 0x031200
- (id)currentIdentifier; // IMP: 0x031210
- (id)itemForIdentifier:(id)arg1; // IMP: 0x031218
- (void)accountTo:(double)arg1; // IMP: 0x0312b8
- (void)display:(id)arg1; // IMP: 0x031324
- (void)selectCurrent; // IMP: 0x03135c
- (void)enqueueIdentifier:(id)arg1 resultDuration:(double)arg2 atTime:(double)arg3; // IMP: 0x031530
- (void)finishIdentifier:(id)arg1 duration:(double)arg2 atTime:(double)arg3; // IMP: 0x0315bc
- (void)withdrawIdentifier:(id)arg1 atTime:(double)arg2; // IMP: 0x03163c
- (void)advanceTo:(double)arg1; // IMP: 0x0316ac
- (void)setActive:(BOOL)arg1 atTime:(double)arg2; // IMP: 0x0316cc
- (void)setInteracting:(BOOL)arg1 atTime:(double)arg2; // IMP: 0x0316f0
- (double)nextDelay; // IMP: 0x031714
- (id)takeExpiredIdentifiers; // IMP: 0x0317bc
@end

// Binary Class Addr: 0x880610 | Module: DK/SharedAndSettings | Size: 16 bytes
@interface DKPromptTouchRecognizer : UIGestureRecognizer {
@public
    NSMutableSet *_trackedTouches; // +0x8 (8B)
}
@property (nonatomic, strong) NSMutableSet *trackedTouches;
- (void)touchesBegan:(id)arg1 withEvent:(id)arg2; // IMP: 0x03180c
- (void)touchesMoved:(id)arg1 withEvent:(id)arg2; // IMP: 0x03189c
- (void)touchesEnded:(id)arg1 withEvent:(id)arg2; // IMP: 0x0318a4
- (void)touchesCancelled:(id)arg1 withEvent:(id)arg2; // IMP: 0x03190c
- (void)reset; // IMP: 0x031940
- (id)trackedTouches; // IMP: 0x03198c
- (void)setTrackedTouches:(id)arg1; // IMP: 0x031998
@end

// Binary Class Addr: 0x880660 | Module: DK/SharedAndSettings | Size: 280 bytes
@interface DKPromptView : UIView <UIGestureRecognizerDelegate> {
@public
    BOOL _cardActionDisabled; // +0x8 (1B)
    BOOL _presented; // +0x9 (1B)
    BOOL _hasCardAction; // +0xa (1B)
    BOOL _interacting; // +0xb (1B)
    id /* block */ _onAction; // +0x10 (8B)
    id /* block */ _onInteraction; // +0x18 (8B)
    NSSet *_disabledActions; // +0x20 (8B)
    NSString *_sessionIdentifier; // +0x28 (8B)
    UIView *_shadowView; // +0x30 (8B)
    DKGlassFlexView *_material; // +0x38 (8B)
    UIView *_contentView; // +0x40 (8B)
    UIView *_iconWell; // +0x48 (8B)
    UIImageView *_glyph; // +0x50 (8B)
    UILabel *_titleLabel; // +0x58 (8B)
    UILabel *_subtitleLabel; // +0x60 (8B)
    UILabel *_progressLabel; // +0x68 (8B)
    UIView *_track; // +0x70 (8B)
    UIView *_fill; // +0x78 (8B)
    NSArray *_buttons; // +0x80 (8B)
    NSMutableDictionary *_armedActions; // +0x88 (8B)
    DKPromptContent *_displayContent; // +0x90 (8B)
    UITapGestureRecognizer *_cardTap; // +0x98 (8B)
    DKPromptTouchRecognizer *_touchObserver; // +0xa0 (8B)
    UIView *_transitionSnapshot; // +0xa8 (8B)
    NSInteger _materialKind; // +0xb0 (8B)
    NSInteger _style; // +0xb8 (8B)
    NSUInteger _generation; // +0xc0 (8B)
    NSString *_appliedIdentifier; // +0xc8 (8B)
    double _indeterminateTrackWidth; // +0xd0 (8B)
    double _indeterminateFillWidth; // +0xd8 (8B)
    CAShapeLayer *_insRingTrack; // +0xe0 (8B)
    CAShapeLayer *_insRingProgress; // +0xe8 (8B)
    CAGradientLayer *_insRingGradient; // +0xf0 (8B)
    CAShapeLayer *_insPulseHalo; // +0xf8 (8B)
    CAShapeLayer *_insCheckLayer; // +0x100 (8B)
    CAGradientLayer *_insFillGradient; // +0x108 (8B)
    NSInteger _lastAnimatedTone; // +0x110 (8B)
}
@property (nonatomic, strong) UIView *shadowView;
@property (nonatomic, strong) DKGlassFlexView *material;
@property (nonatomic, strong) UIView *contentView;
@property (nonatomic, strong) UIView *iconWell;
@property (nonatomic, strong) UIImageView *glyph;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subtitleLabel;
@property (nonatomic, strong) UILabel *progressLabel;
@property (nonatomic, strong) UIView *track;
@property (nonatomic, strong) UIView *fill;
@property (nonatomic, strong) NSArray *buttons;
@property (nonatomic, strong) NSMutableDictionary *armedActions;
@property (nonatomic, strong) DKPromptContent *displayContent;
@property (nonatomic, strong) UITapGestureRecognizer *cardTap;
@property (nonatomic, strong) DKPromptTouchRecognizer *touchObserver;
@property (nonatomic, strong) UIView *transitionSnapshot;
@property (nonatomic) NSInteger materialKind;
@property (nonatomic) NSInteger style;
@property (nonatomic) BOOL presented;
@property (nonatomic) BOOL hasCardAction;
@property (nonatomic) BOOL interacting;
@property (nonatomic) NSUInteger generation;
@property (nonatomic, copy) NSString *appliedIdentifier;
@property (nonatomic) double indeterminateTrackWidth;
@property (nonatomic) double indeterminateFillWidth;
@property (nonatomic, strong) CAShapeLayer *insRingTrack;
@property (nonatomic, strong) CAShapeLayer *insRingProgress;
@property (nonatomic, strong) CAGradientLayer *insRingGradient;
@property (nonatomic, strong) CAShapeLayer *insPulseHalo;
@property (nonatomic, strong) CAShapeLayer *insCheckLayer;
@property (nonatomic, strong) CAGradientLayer *insFillGradient;
@property (nonatomic) NSInteger lastAnimatedTone;
@property (nonatomic, copy) id /* block */ onAction;
@property (nonatomic, copy) id /* block */ onInteraction;
@property (nonatomic, copy) NSSet *disabledActions;
@property (nonatomic) BOOL cardActionDisabled;
@property (nonatomic, copy) NSString *sessionIdentifier;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x0319d0
- (void)setDisabledActions:(id)arg1; // IMP: 0x032324
- (void)setCardActionDisabled:(BOOL)arg1; // IMP: 0x032394
- (void)dk_updateActions; // IMP: 0x0323a4
- (void)dk_buttonPressed:(id)arg1; // IMP: 0x0325e0
- (void)dk_buttonCancelled:(id)arg1; // IMP: 0x032728
- (void)dk_buttonTapped:(id)arg1; // IMP: 0x032788
- (void)dk_cardTapped:(id)arg1; // IMP: 0x032990
- (BOOL)accessibilityActivate; // IMP: 0x032a18
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x032a9c
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x032b48
- (void)dk_setInteracting:(BOOL)arg1; // IMP: 0x032bb0
- (void)dk_touchChanged:(id)arg1; // IMP: 0x032c20
- (void)dk_endInteraction; // IMP: 0x032c70
- (void)didMoveToWindow; // IMP: 0x032cf8
- (void)didMoveToSuperview; // IMP: 0x032d3c
- (void)dk_configureMaterial; // IMP: 0x032d80
- (id)dk_targetEffect; // IMP: 0x032f08
- (id)dk_defaultIconForTone:(NSInteger)arg1; // IMP: 0x032ffc
- (void)dk_applyColors; // IMP: 0x033088
- (double)dk_widthWithin:(double)arg1; // IMP: 0x033e1c
- (double)dk_layoutContentWithWidth:(double)arg1 maximumHeight:(double)arg2; // IMP: 0x0340b8
- (void)layoutSubviews; // IMP: 0x035558
- (CGAffineTransform)dk_hiddenTransform; // IMP: 0x035654
- (void)setHidden:(BOOL)arg1; // IMP: 0x0356b4
- (void)dk_updateIndeterminateAnimation; // IMP: 0x0356f8
- (void)applyContent:(id)arg1 inWindow:(id)arg2 animated:(BOOL)arg3; // IMP: 0x0359bc
- (void)dismissWithCompletion:(id /* block */)arg1; // IMP: 0x0368dc
- (void)nudge; // IMP: 0x036a1c
- (id /* block */)onAction; // IMP: 0x036a7c
- (void)setOnAction:(id /* block */)arg1; // IMP: 0x036a88
- (id /* block */)onInteraction; // IMP: 0x036a94
- (void)setOnInteraction:(id /* block */)arg1; // IMP: 0x036aa0
- (id)disabledActions; // IMP: 0x036aac
- (BOOL)cardActionDisabled; // IMP: 0x036ab8
- (id)sessionIdentifier; // IMP: 0x036ac4
- (void)setSessionIdentifier:(id)arg1; // IMP: 0x036ad0
- (id)shadowView; // IMP: 0x036adc
- (void)setShadowView:(id)arg1; // IMP: 0x036ae8
- (id)material; // IMP: 0x036b14
- (void)setMaterial:(id)arg1; // IMP: 0x036b20
- (id)contentView; // IMP: 0x036b4c
- (void)setContentView:(id)arg1; // IMP: 0x036b58
- (id)iconWell; // IMP: 0x036b84
- (void)setIconWell:(id)arg1; // IMP: 0x036b90
- (id)glyph; // IMP: 0x036bbc
- (void)setGlyph:(id)arg1; // IMP: 0x036bc8
- (id)titleLabel; // IMP: 0x036bf4
- (void)setTitleLabel:(id)arg1; // IMP: 0x036c00
- (id)subtitleLabel; // IMP: 0x036c2c
- (void)setSubtitleLabel:(id)arg1; // IMP: 0x036c38
- (id)progressLabel; // IMP: 0x036c64
- (void)setProgressLabel:(id)arg1; // IMP: 0x036c70
- (id)track; // IMP: 0x036c9c
- (void)setTrack:(id)arg1; // IMP: 0x036ca8
- (id)fill; // IMP: 0x036cd4
- (void)setFill:(id)arg1; // IMP: 0x036ce0
- (id)buttons; // IMP: 0x036d0c
- (void)setButtons:(id)arg1; // IMP: 0x036d18
- (id)armedActions; // IMP: 0x036d44
- (void)setArmedActions:(id)arg1; // IMP: 0x036d50
- (id)displayContent; // IMP: 0x036d7c
- (void)setDisplayContent:(id)arg1; // IMP: 0x036d88
- (id)cardTap; // IMP: 0x036db4
- (void)setCardTap:(id)arg1; // IMP: 0x036dc0
- (id)touchObserver; // IMP: 0x036dec
- (void)setTouchObserver:(id)arg1; // IMP: 0x036df8
- (id)transitionSnapshot; // IMP: 0x036e24
- (void)setTransitionSnapshot:(id)arg1; // IMP: 0x036e30
- (NSInteger)materialKind; // IMP: 0x036e5c
- (void)setMaterialKind:(NSInteger)arg1; // IMP: 0x036e68
- (NSInteger)style; // IMP: 0x036e74
- (void)setStyle:(NSInteger)arg1; // IMP: 0x036e80
- (BOOL)presented; // IMP: 0x036e8c
- (void)setPresented:(BOOL)arg1; // IMP: 0x036e98
- (BOOL)hasCardAction; // IMP: 0x036ea4
- (void)setHasCardAction:(BOOL)arg1; // IMP: 0x036eb0
- (BOOL)interacting; // IMP: 0x036ebc
- (void)setInteracting:(BOOL)arg1; // IMP: 0x036ec8
- (NSUInteger)generation; // IMP: 0x036ed4
- (void)setGeneration:(NSUInteger)arg1; // IMP: 0x036ee0
- (id)appliedIdentifier; // IMP: 0x036eec
- (void)setAppliedIdentifier:(id)arg1; // IMP: 0x036ef8
- (double)indeterminateTrackWidth; // IMP: 0x036f04
- (void)setIndeterminateTrackWidth:(double)arg1; // IMP: 0x036f10
- (double)indeterminateFillWidth; // IMP: 0x036f1c
- (void)setIndeterminateFillWidth:(double)arg1; // IMP: 0x036f28
- (id)insRingTrack; // IMP: 0x036f34
- (void)setInsRingTrack:(id)arg1; // IMP: 0x036f40
- (id)insRingProgress; // IMP: 0x036f6c
- (void)setInsRingProgress:(id)arg1; // IMP: 0x036f78
- (id)insRingGradient; // IMP: 0x036fa4
- (void)setInsRingGradient:(id)arg1; // IMP: 0x036fb0
- (id)insPulseHalo; // IMP: 0x036fdc
- (void)setInsPulseHalo:(id)arg1; // IMP: 0x036fe8
- (id)insCheckLayer; // IMP: 0x037014
- (void)setInsCheckLayer:(id)arg1; // IMP: 0x037020
- (id)insFillGradient; // IMP: 0x03704c
- (void)setInsFillGradient:(id)arg1; // IMP: 0x037058
- (NSInteger)lastAnimatedTone; // IMP: 0x037084
- (void)setLastAnimatedTone:(NSInteger)arg1; // IMP: 0x037090
@end

// Binary Class Addr: 0x880688 | Module: DK/SharedAndSettings | Size: 40 bytes
@interface DKPromptAction : NSObject <NSCopying> {
@public
    BOOL _destructive; // +0x8 (1B)
    BOOL _dismissOnInvoke; // +0x9 (1B)
    NSString *_identifier; // +0x10 (8B)
    NSString *_title; // +0x18 (8B)
    id /* block */ _handler; // +0x20 (8B)
}
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *title;
@property (nonatomic) BOOL destructive;
@property (nonatomic) BOOL dismissOnInvoke;
@property (nonatomic, copy) id /* block */ handler;
+ (id)actionWithIdentifier:(id)arg1 title:(id)arg2 handler:(id /* block */)arg3; // IMP: 0x02d58c
- (id)init; // IMP: 0x02d440
- (id)copyWithZone:(struct _NSZone *)arg1; // IMP: 0x02d4a0
- (id)identifier; // IMP: 0x02d544
- (void)setIdentifier:(id)arg1; // IMP: 0x02d548
- (id)title; // IMP: 0x02d54c
- (void)setTitle:(id)arg1; // IMP: 0x02d550
- (BOOL)destructive; // IMP: 0x02d554
- (void)setDestructive:(BOOL)arg1; // IMP: 0x02d558
- (BOOL)dismissOnInvoke; // IMP: 0x02d55c
- (void)setDismissOnInvoke:(BOOL)arg1; // IMP: 0x02d560
- (id /* block */)handler; // IMP: 0x02d564
- (void)setHandler:(id /* block */)arg1; // IMP: 0x02d568
@end

// Binary Class Addr: 0x883c20 | Module: DK/SharedAndSettings | Size: 24 bytes
@interface DKCommentBarGlassView : DKGlassFlexView {
@public
    CGSize _dkSweptSize; // +0x8 (16B)
}
- (void)layoutSubviews; // IMP: 0x20d84c
@end

// Binary Class Addr: 0x8840f8 | Module: DK/Features | Size: 120 bytes
@interface DKCommentHeaderState : NSObject {
@public
    BOOL _onlyCount; // +0x8 (1B)
    BOOL _hasBiz; // +0x9 (1B)
    BOOL _hasTopState; // +0xa (1B)
    BOOL _collapsed; // +0xb (1B)
    BOOL _scheduled; // +0xc (1B)
    BOOL _syncScheduled; // +0xd (1B)
    DKCommentHeaderSection *_section; // +0x10 (8B)
    UICollectionViewCell *_cell; // +0x18 (8B)
    id _model; // +0x20 (8B)
    UIView *_leaf; // +0x28 (8B)
    UIView *_countLabel; // +0x30 (8B)
    NSString *_key; // +0x38 (8B)
    NSInteger _mode; // +0x40 (8B)
    double _retainedHeight; // +0x48 (8B)
    id _tabSection; // +0x50 (8B)
    id /* block */ _nativeHeight; // +0x58 (8B)
    id /* block */ _nativeTop; // +0x60 (8B)
    double _height; // +0x68 (8B)
    NSHashTable *_regions; // +0x70 (8B)
}
@property (nonatomic, weak) DKCommentHeaderSection *section;
@property (nonatomic, weak) UICollectionViewCell *cell;
@property (nonatomic, weak) id model;
@property (nonatomic, weak) UIView *leaf;
@property (nonatomic, weak) UIView *countLabel;
@property (nonatomic, copy) NSString *key;
@property (nonatomic) NSInteger mode;
@property (nonatomic) double retainedHeight;
@property (nonatomic, weak) id tabSection;
@property (nonatomic, copy) id /* block */ nativeHeight;
@property (nonatomic, copy) id /* block */ nativeTop;
@property (nonatomic) double height;
@property (nonatomic) BOOL onlyCount;
@property (nonatomic) BOOL hasBiz;
@property (nonatomic) BOOL hasTopState;
@property (nonatomic) BOOL collapsed;
@property (nonatomic) BOOL scheduled;
@property (nonatomic) BOOL syncScheduled;
@property (nonatomic, strong) NSHashTable *regions;
- (id)section; // IMP: 0x22c31c
- (void)setSection:(id)arg1; // IMP: 0x22c330
- (id)cell; // IMP: 0x22c334
- (void)setCell:(id)arg1; // IMP: 0x22c348
- (id)model; // IMP: 0x22c34c
- (void)setModel:(id)arg1; // IMP: 0x22c360
- (id)leaf; // IMP: 0x22c364
- (void)setLeaf:(id)arg1; // IMP: 0x22c378
- (id)countLabel; // IMP: 0x22c37c
- (void)setCountLabel:(id)arg1; // IMP: 0x22c390
- (id)key; // IMP: 0x22c394
- (void)setKey:(id)arg1; // IMP: 0x22c398
- (NSInteger)mode; // IMP: 0x22c39c
- (void)setMode:(NSInteger)arg1; // IMP: 0x22c3a0
- (double)retainedHeight; // IMP: 0x22c3a4
- (void)setRetainedHeight:(double)arg1; // IMP: 0x22c3a8
- (id)tabSection; // IMP: 0x22c3ac
- (void)setTabSection:(id)arg1; // IMP: 0x22c3c0
- (id /* block */)nativeHeight; // IMP: 0x22c3c4
- (void)setNativeHeight:(id /* block */)arg1; // IMP: 0x22c3c8
- (id /* block */)nativeTop; // IMP: 0x22c3cc
- (void)setNativeTop:(id /* block */)arg1; // IMP: 0x22c3d0
- (double)height; // IMP: 0x22c3d4
- (void)setHeight:(double)arg1; // IMP: 0x22c3d8
- (BOOL)onlyCount; // IMP: 0x22c3dc
- (void)setOnlyCount:(BOOL)arg1; // IMP: 0x22c3e0
- (BOOL)hasBiz; // IMP: 0x22c3e4
- (void)setHasBiz:(BOOL)arg1; // IMP: 0x22c3e8
- (BOOL)hasTopState; // IMP: 0x22c3ec
- (void)setHasTopState:(BOOL)arg1; // IMP: 0x22c3f0
- (BOOL)collapsed; // IMP: 0x22c3f4
- (void)setCollapsed:(BOOL)arg1; // IMP: 0x22c3f8
- (BOOL)scheduled; // IMP: 0x22c3fc
- (void)setScheduled:(BOOL)arg1; // IMP: 0x22c400
- (BOOL)syncScheduled; // IMP: 0x22c404
- (void)setSyncScheduled:(BOOL)arg1; // IMP: 0x22c408
- (id)regions; // IMP: 0x22c40c
- (void)setRegions:(id)arg1; // IMP: 0x22c410
@end

// Binary Class Addr: 0x884120 | Module: DK/Features | Size: 56 bytes
@interface DKHeaderCountPin : NSObject {
@public
    UIView *_row; // +0x8 (8B)
    double _rowHeight; // +0x10 (8B)
    CGRect _hostFrame; // +0x18 (32B)
}
@property (nonatomic) CGRect hostFrame;
@property (nonatomic, weak) UIView *row;
@property (nonatomic) double rowHeight;
- (id)init; // IMP: 0x22c468
- (void)dealloc; // IMP: 0x22c4a8
- (CGRect)hostFrame; // IMP: 0x22c4e4
- (void)setHostFrame:(CGRect)arg1; // IMP: 0x22c4e8
- (id)row; // IMP: 0x22c4ec
- (void)setRow:(id)arg1; // IMP: 0x22c500
- (double)rowHeight; // IMP: 0x22c504
- (void)setRowHeight:(double)arg1; // IMP: 0x22c50c
@end

// Binary Class Addr: 0x884f08 | Module: DK/Features | Size: 16 bytes
@interface DKDanmakuIdentity : NSObject {
@public
    id _model; // +0x8 (8B)
}
@property (nonatomic, weak) id model;
- (id)model; // IMP: 0x2aa554
- (void)setModel:(id)arg1; // IMP: 0x2aa568
@end

// Binary Class Addr: 0x884f58 | Module: DK/Features | Size: 80 bytes
@interface DKDanmakuLabelState : NSObject {
@public
    BOOL _applied; // +0x8 (1B)
    NSAttributedString *_nativeAttributed; // +0x10 (8B)
    NSString *_nativeText; // +0x18 (8B)
    UIColor *_nativeColor; // +0x20 (8B)
    UIColor *_nativeStrokeColor; // +0x28 (8B)
    double _nativeStrokeWidth; // +0x30 (8B)
    NSArray *_palette; // +0x38 (8B)
    NSString *_configuration; // +0x40 (8B)
    NSString *_renderKey; // +0x48 (8B)
}
@property (nonatomic, copy) NSAttributedString *nativeAttributed;
@property (nonatomic, copy) NSString *nativeText;
@property (nonatomic, strong) UIColor *nativeColor;
@property (nonatomic, strong) UIColor *nativeStrokeColor;
@property (nonatomic) double nativeStrokeWidth;
@property (nonatomic, copy) NSArray *palette;
@property (nonatomic, copy) NSString *configuration;
@property (nonatomic, copy) NSString *renderKey;
@property (nonatomic) BOOL applied;
- (id)nativeAttributed; // IMP: 0x2aa570
- (void)setNativeAttributed:(id)arg1; // IMP: 0x2aa574
- (id)nativeText; // IMP: 0x2aa578
- (void)setNativeText:(id)arg1; // IMP: 0x2aa57c
- (id)nativeColor; // IMP: 0x2aa580
- (void)setNativeColor:(id)arg1; // IMP: 0x2aa584
- (id)nativeStrokeColor; // IMP: 0x2aa5a0
- (void)setNativeStrokeColor:(id)arg1; // IMP: 0x2aa5a4
- (double)nativeStrokeWidth; // IMP: 0x2aa5c0
- (void)setNativeStrokeWidth:(double)arg1; // IMP: 0x2aa5c4
- (id)palette; // IMP: 0x2aa5c8
- (void)setPalette:(id)arg1; // IMP: 0x2aa5cc
- (id)configuration; // IMP: 0x2aa5d0
- (void)setConfiguration:(id)arg1; // IMP: 0x2aa5d4
- (id)renderKey; // IMP: 0x2aa5d8
- (void)setRenderKey:(id)arg1; // IMP: 0x2aa5dc
- (BOOL)applied; // IMP: 0x2aa5e0
- (void)setApplied:(BOOL)arg1; // IMP: 0x2aa5e4
@end

// Binary Class Addr: 0x884fa8 | Module: DK/Features | Size: 32 bytes
@interface DKDanmakuImageState : NSObject {
@public
    UIImage *_nativeImage; // +0x8 (8B)
    UIImage *_appliedImage; // +0x10 (8B)
    NSString *_renderKey; // +0x18 (8B)
}
@property (nonatomic, strong) UIImage *nativeImage;
@property (nonatomic, strong) UIImage *appliedImage;
@property (nonatomic, copy) NSString *renderKey;
- (id)nativeImage; // IMP: 0x2aa618
- (void)setNativeImage:(id)arg1; // IMP: 0x2aa61c
- (id)appliedImage; // IMP: 0x2aa638
- (void)setAppliedImage:(id)arg1; // IMP: 0x2aa63c
- (id)renderKey; // IMP: 0x2aa658
- (void)setRenderKey:(id)arg1; // IMP: 0x2aa65c
@end

// Binary Class Addr: 0x889288 | Module: DK/SharedAndSettings | Size: 40 bytes
@interface DKPromptCoordinator : NSObject {
@public
    NSMapTable *_presenters; // +0x8 (8B)
    NSMutableArray *_unbound; // +0x10 (8B)
    UIWindowScene *_lastScene; // +0x18 (8B)
    NSMutableArray *_observers; // +0x20 (8B)
}
+ (id)shared; // IMP: 0x030f7c
- (id)init; // IMP: 0x02fe54
- (id)presenterForScene:(id)arg1; // IMP: 0x0300c8
- (void)submit:(id)arg1; // IMP: 0x030128
- (void)update:(id)arg1 content:(id)arg2 finished:(BOOL)arg3; // IMP: 0x030408
- (void)dismiss:(id)arg1 reason:(NSInteger)arg2; // IMP: 0x030510
- (void)nudge:(id)arg1; // IMP: 0x0305d0
- (void)dismissOwner:(id)arg1 scene:(id)arg2; // IMP: 0x03067c
- (void)lifecycle:(id)arg1; // IMP: 0x030800
- (void)refreshAppearance; // IMP: 0x030bb4
- (id)diagnostics; // IMP: 0x030c4c
@end

// Binary Class Addr: 0x889378 | Module: DK/SharedAndSettings | Size: 40 bytes
@interface DKColorSample : NSObject {
@public
    BOOL _alphaEditable; // +0x8 (1B)
    NSString *_text; // +0x10 (8B)
    id /* block */ _alpha; // +0x18 (8B)
    id /* block */ _alphaNote; // +0x20 (8B)
}
@property (nonatomic, copy) NSString *text;
@property (nonatomic) BOOL alphaEditable;
@property (nonatomic, copy) id /* block */ alpha;
@property (nonatomic, copy) id /* block */ alphaNote;
- (id)text; // IMP: 0x4b08b4
- (void)setText:(id)arg1; // IMP: 0x4b08b8
- (BOOL)alphaEditable; // IMP: 0x4b08bc
- (void)setAlphaEditable:(BOOL)arg1; // IMP: 0x4b08c0
- (id /* block */)alpha; // IMP: 0x4b08c4
- (void)setAlpha:(id /* block */)arg1; // IMP: 0x4b08c8
- (id /* block */)alphaNote; // IMP: 0x4b08cc
- (void)setAlphaNote:(id /* block */)arg1; // IMP: 0x4b08d0
@end

// Binary Class Addr: 0x889800 | Module: DK/Features | Size: 8 bytes
@interface DKInfoCopyHandler : NSObject <UIGestureRecognizerDelegate> {
@public
}
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (id)shared; // IMP: 0x4d1b14
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x4d157c
- (BOOL)gestureRecognizer:(id)arg1 shouldBeRequiredToFailByGestureRecognizer:(id)arg2; // IMP: 0x4d15e4
- (void)handleLongPress:(id)arg1; // IMP: 0x4d16c0
@end

// Binary Class Addr: 0x889878 | Module: DK/Features | Size: 24 bytes
@interface DKListenHitRegion : NSObject {
@public
    UIView *_glass; // +0x8 (8B)
    NSArray *_targets; // +0x10 (8B)
}
@property (nonatomic, strong) UIView *glass;
@property (nonatomic, copy) NSArray *targets;
- (id)glass; // IMP: 0x4d7150
- (void)setGlass:(id)arg1; // IMP: 0x4d7154
- (id)targets; // IMP: 0x4d7170
- (void)setTargets:(id)arg1; // IMP: 0x4d7174
@end

// Binary Class Addr: 0x8898a0 | Module: DK/Features | Size: 16 bytes
@interface DKListenHitLayer : UIView {
@public
    NSMutableArray *_regions; // +0x8 (8B)
}
+ (id)layerInHost:(id)arg1 create:(BOOL)arg2; // IMP: 0x4d74e4
+ (void)removeFromHost:(id)arg1; // IMP: 0x4d7560
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x4d7194
- (void)removeAllRegions; // IMP: 0x4d720c
- (void)addRegionForGlass:(id)arg1 targets:(id)arg2; // IMP: 0x4d721c
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x4d7280
@end

// Binary Class Addr: 0x889918 | Module: DK/Chat | Size: 40 bytes
@interface DKChatGlassBacking : NSObject {
@public
    BOOL _opaque; // +0x8 (1B)
    UIView *_view; // +0x10 (8B)
    UIColor *_color; // +0x18 (8B)
    UIVisualEffect *_effect; // +0x20 (8B)
}
@property (nonatomic, weak) UIView *view;
@property (nonatomic, strong) UIColor *color;
@property (nonatomic, strong) UIVisualEffect *effect;
@property (nonatomic) BOOL opaque;
- (id)view; // IMP: 0x4dbb98
- (void)setView:(id)arg1; // IMP: 0x4dbbac
- (id)color; // IMP: 0x4dbbb0
- (void)setColor:(id)arg1; // IMP: 0x4dbbb4
- (id)effect; // IMP: 0x4dbbd0
- (void)setEffect:(id)arg1; // IMP: 0x4dbbd4
- (BOOL)opaque; // IMP: 0x4dbbf0
- (void)setOpaque:(BOOL)arg1; // IMP: 0x4dbbf4
@end

// Binary Class Addr: 0x889968 | Module: DK/Chat | Size: 24 bytes
@interface DKChatGlassLayerBacking : NSObject {
@public
    CAShapeLayer *_layer; // +0x8 (8B)
    UIColor *_color; // +0x10 (8B)
}
@property (nonatomic, weak) CAShapeLayer *layer;
@property (nonatomic, strong) UIColor *color;
- (id)layer; // IMP: 0x4dbc18
- (void)setLayer:(id)arg1; // IMP: 0x4dbc2c
- (id)color; // IMP: 0x4dbc30
- (void)setColor:(id)arg1; // IMP: 0x4dbc34
@end

// Binary Class Addr: 0x8899b8 | Module: DK/Chat | Size: 24 bytes
@interface DKChatGlassShadowBacking : NSObject {
@public
    float _opacity; // +0x8 (4B)
    CALayer *_layer; // +0x10 (8B)
}
@property (nonatomic, weak) CALayer *layer;
@property (nonatomic) float opacity;
- (id)layer; // IMP: 0x4dbc6c
- (void)setLayer:(id)arg1; // IMP: 0x4dbc80
- (float)opacity; // IMP: 0x4dbc84
- (void)setOpacity:(float)arg1; // IMP: 0x4dbc8c
@end

// Binary Class Addr: 0x8899e0 | Module: DK/Chat | Size: 8 bytes
@interface DKChatGlassView : DKGlassFlexView {
@public
}
- (void)setEffect:(id)arg1; // IMP: 0x4dbc98
- (void)applyEffect:(id)arg1; // IMP: 0x4dbc9c
@end

// Binary Class Addr: 0x889a80 | Module: DK/Chat | Size: 80 bytes
@interface DKChatGlassSlot : NSObject {
@public
    BOOL _interactive; // +0x8 (1B)
    BOOL _clear; // +0x9 (1B)
    BOOL _configured; // +0xa (1B)
    UIView *_source; // +0x10 (8B)
    DKChatGlassView *_glass; // +0x18 (8B)
    NSInteger _shape; // +0x20 (8B)
    double _radius; // +0x28 (8B)
    UIColor *_tint; // +0x30 (8B)
    NSInteger _style; // +0x38 (8B)
    NSArray *_pins; // +0x40 (8B)
    NSObject *_retirement; // +0x48 (8B)
}
@property (nonatomic, weak) UIView *source;
@property (nonatomic, strong) DKChatGlassView *glass;
@property (nonatomic) NSInteger shape;
@property (nonatomic) double radius;
@property (nonatomic) BOOL interactive;
@property (nonatomic, strong) UIColor *tint;
@property (nonatomic) BOOL clear;
@property (nonatomic) NSInteger style;
@property (nonatomic) BOOL configured;
@property (nonatomic, copy) NSArray *pins;
@property (nonatomic, strong) NSObject *retirement;
- (id)source; // IMP: 0x4dbcc8
- (void)setSource:(id)arg1; // IMP: 0x4dbcdc
- (id)glass; // IMP: 0x4dbce0
- (void)setGlass:(id)arg1; // IMP: 0x4dbce4
- (NSInteger)shape; // IMP: 0x4dbd00
- (void)setShape:(NSInteger)arg1; // IMP: 0x4dbd04
- (double)radius; // IMP: 0x4dbd08
- (void)setRadius:(double)arg1; // IMP: 0x4dbd0c
- (BOOL)interactive; // IMP: 0x4dbd10
- (void)setInteractive:(BOOL)arg1; // IMP: 0x4dbd14
- (id)tint; // IMP: 0x4dbd18
- (void)setTint:(id)arg1; // IMP: 0x4dbd1c
- (BOOL)clear; // IMP: 0x4dbd38
- (void)setClear:(BOOL)arg1; // IMP: 0x4dbd3c
- (NSInteger)style; // IMP: 0x4dbd40
- (void)setStyle:(NSInteger)arg1; // IMP: 0x4dbd44
- (BOOL)configured; // IMP: 0x4dbd48
- (void)setConfigured:(BOOL)arg1; // IMP: 0x4dbd4c
- (id)pins; // IMP: 0x4dbd50
- (void)setPins:(id)arg1; // IMP: 0x4dbd54
- (id)retirement; // IMP: 0x4dbd58
- (void)setRetirement:(id)arg1; // IMP: 0x4dbd5c
@end

// Binary Class Addr: 0x889ad0 | Module: DK/Chat | Size: 24 bytes
@interface DKChatGlassMask : NSObject {
@public
    UIView *_view; // +0x8 (8B)
    CAShapeLayer *_layer; // +0x10 (8B)
}
@property (nonatomic, weak) UIView *view;
@property (nonatomic, strong) CAShapeLayer *layer;
- (id)view; // IMP: 0x4dbda0
- (void)setView:(id)arg1; // IMP: 0x4dbdb4
- (id)layer; // IMP: 0x4dbdb8
- (void)setLayer:(id)arg1; // IMP: 0x4dbdbc
@end

// Binary Class Addr: 0x889b48 | Module: DK/Features | Size: 48 bytes
@interface DKPreviewRowState : NSObject {
@public
    BOOL _separatorChanged; // +0x8 (1B)
    BOOL _separatorWasHidden; // +0x9 (1B)
    UIButton *_button; // +0x10 (8B)
    NSMutableArray *_disabled; // +0x18 (8B)
    NSMutableArray *_added; // +0x20 (8B)
    NSMutableArray *_separators; // +0x28 (8B)
}
@property (nonatomic, strong) UIButton *button;
@property (nonatomic, strong) NSMutableArray *disabled;
@property (nonatomic, strong) NSMutableArray *added;
@property (nonatomic, strong) NSMutableArray *separators;
@property (nonatomic) BOOL separatorChanged;
@property (nonatomic) BOOL separatorWasHidden;
- (id)button; // IMP: 0x4de274
- (void)setButton:(id)arg1; // IMP: 0x4de278
- (id)disabled; // IMP: 0x4de294
- (void)setDisabled:(id)arg1; // IMP: 0x4de298
- (id)added; // IMP: 0x4de2b4
- (void)setAdded:(id)arg1; // IMP: 0x4de2b8
- (id)separators; // IMP: 0x4de2d4
- (void)setSeparators:(id)arg1; // IMP: 0x4de2d8
- (BOOL)separatorChanged; // IMP: 0x4de2f4
- (void)setSeparatorChanged:(BOOL)arg1; // IMP: 0x4de2f8
- (BOOL)separatorWasHidden; // IMP: 0x4de2fc
- (void)setSeparatorWasHidden:(BOOL)arg1; // IMP: 0x4de300
@end

// Binary Class Addr: 0x889b98 | Module: DK/SharedAndSettings | Size: 96 bytes
@interface DKPromptContent : NSObject <NSCopying> {
@public
    BOOL _cardActionDismisses; // +0x8 (1B)
    UIImage *_icon; // +0x10 (8B)
    NSString *_title; // +0x18 (8B)
    NSString *_subtitle; // +0x20 (8B)
    NSString *_progressText; // +0x28 (8B)
    NSInteger _tone; // +0x30 (8B)
    NSInteger _progressMode; // +0x38 (8B)
    double _progress; // +0x40 (8B)
    NSArray *_actions; // +0x48 (8B)
    id /* block */ _cardAction; // +0x50 (8B)
    NSInteger _materialOverride; // +0x58 (8B)
}
@property (nonatomic, strong) UIImage *icon;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *subtitle;
@property (nonatomic, copy) NSString *progressText;
@property (nonatomic) NSInteger tone;
@property (nonatomic) NSInteger progressMode;
@property (nonatomic) double progress;
@property (nonatomic, copy) NSArray *actions;
@property (nonatomic, copy) id /* block */ cardAction;
@property (nonatomic) BOOL cardActionDismisses;
@property (nonatomic) NSInteger materialOverride;
- (id)init; // IMP: 0x02d5e4
- (id)copyWithZone:(struct _NSZone *)arg1; // IMP: 0x02d640
- (id)icon; // IMP: 0x02d89c
- (void)setIcon:(id)arg1; // IMP: 0x02d8a0
- (id)title; // IMP: 0x02d8bc
- (void)setTitle:(id)arg1; // IMP: 0x02d8c0
- (id)subtitle; // IMP: 0x02d8c4
- (void)setSubtitle:(id)arg1; // IMP: 0x02d8c8
- (id)progressText; // IMP: 0x02d8cc
- (void)setProgressText:(id)arg1; // IMP: 0x02d8d0
- (NSInteger)tone; // IMP: 0x02d8d4
- (void)setTone:(NSInteger)arg1; // IMP: 0x02d8d8
- (NSInteger)progressMode; // IMP: 0x02d8dc
- (void)setProgressMode:(NSInteger)arg1; // IMP: 0x02d8e0
- (double)progress; // IMP: 0x02d8e4
- (void)setProgress:(double)arg1; // IMP: 0x02d8e8
- (id)actions; // IMP: 0x02d8ec
- (void)setActions:(id)arg1; // IMP: 0x02d8f0
- (id /* block */)cardAction; // IMP: 0x02d8f4
- (void)setCardAction:(id /* block */)arg1; // IMP: 0x02d8f8
- (BOOL)cardActionDismisses; // IMP: 0x02d8fc
- (void)setCardActionDismisses:(BOOL)arg1; // IMP: 0x02d900
- (NSInteger)materialOverride; // IMP: 0x02d904
- (void)setMaterialOverride:(NSInteger)arg1; // IMP: 0x02d908
@end

// Binary Class Addr: 0x889c10 | Module: DK/Chat | Size: 16 bytes
@interface DKChatLayoutReference : NSObject {
@public
    id _layout; // +0x8 (8B)
}
@property (nonatomic, weak) id layout;
- (id)layout; // IMP: 0x4e495c
- (void)setLayout:(id)arg1; // IMP: 0x4e4970
@end

// Binary Class Addr: 0x889c88 | Module: DK/MediaSave | Size: 48 bytes
@interface DKMediaDownloader : NSObject {
@public
    BOOL _cancelled; // +0x8 (1B)
    NSURL *_directory; // +0x10 (8B)
    NSURLSession *_session; // +0x18 (8B)
    NSURLSessionTask *_task; // +0x20 (8B)
    NSObject<OS_dispatch_queue> *_queue; // +0x28 (8B)
}
@property (nonatomic, strong) NSURL *directory;
@property (nonatomic, strong) NSURLSession *session;
@property (atomic, strong) NSURLSessionTask *task;
@property (atomic) BOOL cancelled;
@property (nonatomic, strong) NSObject<OS_dispatch_queue> *queue;
@property (atomic, readonly) double fraction;
- (id)initWithDirectory:(id)arg1; // IMP: 0x4e0c14
- (double)fraction; // IMP: 0x4e0cd0
- (void)cancel; // IMP: 0x4e0d3c
- (void)fetch:(id)arg1 accept:(id)arg2 validate:(id /* block */)arg3 completion:(id /* block */)arg4; // IMP: 0x4e0d8c
- (void)attempt:(id)arg1 candidate:(NSUInteger)arg2 url:(NSUInteger)arg3 accept:(id)arg4 validate:(id /* block */)arg5 lastError:(id)arg6 completion:(id /* block */)arg7; // IMP: 0x4e0df8
- (id)directory; // IMP: 0x4e1174
- (void)setDirectory:(id)arg1; // IMP: 0x4e1178
- (id)session; // IMP: 0x4e1194
- (void)setSession:(id)arg1; // IMP: 0x4e1198
- (id)task; // IMP: 0x4e11b4
- (void)setTask:(id)arg1; // IMP: 0x4e11c0
- (BOOL)cancelled; // IMP: 0x4e11c8
- (void)setCancelled:(BOOL)arg1; // IMP: 0x4e11d0
- (id)queue; // IMP: 0x4e11d4
- (void)setQueue:(id)arg1; // IMP: 0x4e11d8
@end

// Binary Class Addr: 0x889cb0 | Module: DK/MediaSave | Size: 41 bytes
@interface DKMediaSaveHUD : NSObject {
@public
    NSInteger _scene; // +0x8 (8B)
    UIWindowScene *_windowScene; // +0x10 (8B)
    id /* block */ _onCancel; // +0x18 (8B)
    DKPromptSession *_session; // +0x20 (8B)
    BOOL _finished; // +0x28 (1B)
}
- (id)initWithScene:(NSInteger)arg1 windowScene:(id)arg2 onCancel:(id /* block */)arg3; // IMP: 0x4e44b0
- (id)glyphForState:(NSInteger)arg1; // IMP: 0x4e4520
- (id)contentForState:(NSInteger)arg1 title:(id)arg2 subtitle:(id)arg3; // IMP: 0x4e45b4
- (void)showProgress:(id)arg1 fraction:(double)arg2; // IMP: 0x4e4650
- (void)updateProgress:(id)arg1 fraction:(double)arg2; // IMP: 0x4e4754
- (void)showResult:(NSInteger)arg1 title:(id)arg2 subtitle:(id)arg3; // IMP: 0x4e4838
- (void)nudge; // IMP: 0x4e4928
@end

// Binary Class Addr: 0x889d00 | Module: DK/MediaSave | Size: 120 bytes
@interface DKMediaSaveTask : NSObject {
@public
    BOOL _cancelled; // +0x8 (1B)
    BOOL _audioOnly; // +0x9 (1B)
    NSArray *_items; // +0x10 (8B)
    NSString *_source; // +0x18 (8B)
    NSURL *_directory; // +0x20 (8B)
    DKMediaDownloader *_downloader; // +0x28 (8B)
    NSTimer *_timer; // +0x30 (8B)
    NSUInteger _index; // +0x38 (8B)
    NSUInteger _saved; // +0x40 (8B)
    NSUInteger _failed; // +0x48 (8B)
    NSInteger _fetchingIndex; // +0x50 (8B)
    NSString *_lastError; // +0x58 (8B)
    NSInteger _scene; // +0x60 (8B)
    UIWindowScene *_windowScene; // +0x68 (8B)
    DKMediaSaveHUD *_hud; // +0x70 (8B)
}
@property (nonatomic, copy) NSArray *items;
@property (nonatomic, copy) NSString *source;
@property (nonatomic, strong) NSURL *directory;
@property (nonatomic, strong) DKMediaDownloader *downloader;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic) NSUInteger index;
@property (nonatomic) NSUInteger saved;
@property (nonatomic) NSUInteger failed;
@property (nonatomic) NSInteger fetchingIndex;
@property (nonatomic, copy) NSString *lastError;
@property (atomic) BOOL cancelled;
@property (nonatomic) BOOL audioOnly;
@property (nonatomic) NSInteger scene;
@property (nonatomic, weak) UIWindowScene *windowScene;
@property (nonatomic, strong) DKMediaSaveHUD *hud;
- (void)start; // IMP: 0x4e5444
- (id)progressTitle; // IMP: 0x4e5934
- (double)progressFraction; // IMP: 0x4e59c8
- (id)successTitle; // IMP: 0x4e5a60
- (void)cancel; // IMP: 0x4e5acc
- (void)next; // IMP: 0x4e5b00
- (void)savePhoto:(id)arg1 done:(id /* block */)arg2; // IMP: 0x4e5b2c
- (void)downloadPhoto:(id)arg1 preferGIF:(BOOL)arg2 done:(id /* block */)arg3; // IMP: 0x4e5b6c
- (void)saveVideo:(id)arg1 done:(id /* block */)arg2; // IMP: 0x4e5c80
- (void)saveLivePhoto:(id)arg1 done:(id /* block */)arg2; // IMP: 0x4e5d1c
- (void)shareAudio:(id)arg1 done:(id /* block */)arg2; // IMP: 0x4e5dc0
- (void)finish; // IMP: 0x4e5e58
- (id)items; // IMP: 0x4e6098
- (void)setItems:(id)arg1; // IMP: 0x4e609c
- (id)source; // IMP: 0x4e60a0
- (void)setSource:(id)arg1; // IMP: 0x4e60a4
- (id)directory; // IMP: 0x4e60a8
- (void)setDirectory:(id)arg1; // IMP: 0x4e60ac
- (id)downloader; // IMP: 0x4e60c8
- (void)setDownloader:(id)arg1; // IMP: 0x4e60cc
- (id)timer; // IMP: 0x4e60e8
- (void)setTimer:(id)arg1; // IMP: 0x4e60ec
- (NSUInteger)index; // IMP: 0x4e6108
- (void)setIndex:(NSUInteger)arg1; // IMP: 0x4e610c
- (NSUInteger)saved; // IMP: 0x4e6110
- (void)setSaved:(NSUInteger)arg1; // IMP: 0x4e6114
- (NSUInteger)failed; // IMP: 0x4e6118
- (void)setFailed:(NSUInteger)arg1; // IMP: 0x4e611c
- (NSInteger)fetchingIndex; // IMP: 0x4e6120
- (void)setFetchingIndex:(NSInteger)arg1; // IMP: 0x4e6124
- (id)lastError; // IMP: 0x4e6128
- (void)setLastError:(id)arg1; // IMP: 0x4e612c
- (BOOL)cancelled; // IMP: 0x4e6130
- (void)setCancelled:(BOOL)arg1; // IMP: 0x4e6138
- (BOOL)audioOnly; // IMP: 0x4e613c
- (void)setAudioOnly:(BOOL)arg1; // IMP: 0x4e6140
- (NSInteger)scene; // IMP: 0x4e6144
- (void)setScene:(NSInteger)arg1; // IMP: 0x4e6148
- (id)windowScene; // IMP: 0x4e614c
- (void)setWindowScene:(id)arg1; // IMP: 0x4e6160
- (id)hud; // IMP: 0x4e6164
- (void)setHud:(id)arg1; // IMP: 0x4e6168
@end

// Binary Class Addr: 0x889d28 | Module: DK/MediaSave | Size: 24 bytes
@interface DKMediaCandidate : NSObject {
@public
    NSArray *_urls; // +0x8 (8B)
    NSString *_tag; // +0x10 (8B)
}
@property (nonatomic, copy) NSArray *urls;
@property (nonatomic, copy) NSString *tag;
+ (id)candidateWithURLs:(id)arg1 tag:(id)arg2; // IMP: 0x4e4fa8
- (id)urls; // IMP: 0x4e4ff8
- (void)setUrls:(id)arg1; // IMP: 0x4e4ffc
- (id)tag; // IMP: 0x4e5000
- (void)setTag:(id)arg1; // IMP: 0x4e5004
@end

// Binary Class Addr: 0x889d50 | Module: DK/MediaSave | Size: 48 bytes
@interface DKMediaSaveItem : NSObject {
@public
    NSInteger _kind; // +0x8 (8B)
    NSArray *_primary; // +0x10 (8B)
    NSArray *_paired; // +0x18 (8B)
    NSArray *_music; // +0x20 (8B)
    NSString *_suggestedName; // +0x28 (8B)
}
@property (nonatomic) NSInteger kind;
@property (nonatomic, copy) NSArray *primary;
@property (nonatomic, copy) NSArray *paired;
@property (nonatomic, copy) NSArray *music;
@property (nonatomic, copy) NSString *suggestedName;
+ (id)itemWithKind:(NSInteger)arg1 primary:(id)arg2; // IMP: 0x4e5024
- (NSInteger)kind; // IMP: 0x4e5078
- (void)setKind:(NSInteger)arg1; // IMP: 0x4e507c
- (id)primary; // IMP: 0x4e5080
- (void)setPrimary:(id)arg1; // IMP: 0x4e5084
- (id)paired; // IMP: 0x4e5088
- (void)setPaired:(id)arg1; // IMP: 0x4e508c
- (id)music; // IMP: 0x4e5090
- (void)setMusic:(id)arg1; // IMP: 0x4e5094
- (id)suggestedName; // IMP: 0x4e5098
- (void)setSuggestedName:(id)arg1; // IMP: 0x4e509c
@end

// Binary Class Addr: 0x889d78 | Module: DK/Chat | Size: 56 bytes
@interface DKComposeTouchRegion : NSObject {
@public
    CGPoint _target; // +0x8 (16B)
    CGRect _rect; // +0x18 (32B)
}
@property (nonatomic) CGRect rect;
@property (nonatomic) CGPoint target;
+ (id)regionWithRect:(CGRect)arg1 target:(CGPoint)arg2 sourceView:(id)arg3 touchView:(id)arg4; // IMP: 0x02ace0
- (CGRect)rect; // IMP: 0x02ad48
- (void)setRect:(CGRect)arg1; // IMP: 0x02ad4c
- (CGPoint)target; // IMP: 0x02ad50
- (void)setTarget:(CGPoint)arg1; // IMP: 0x02ad58
@end

// Binary Class Addr: 0x889dc8 | Module: DK/Features | Size: 24 bytes
@interface DKNoteScrollerClipping : NSObject {
@public
    BOOL _clipsToBounds; // +0x8 (1B)
    UIScrollView *_scroller; // +0x10 (8B)
}
@property (nonatomic, weak) UIScrollView *scroller;
@property (nonatomic) BOOL clipsToBounds;
- (id)scroller; // IMP: 0x4efc4c
- (void)setScroller:(id)arg1; // IMP: 0x4efc60
- (BOOL)clipsToBounds; // IMP: 0x4efc64
- (void)setClipsToBounds:(BOOL)arg1; // IMP: 0x4efc68
@end

// Binary Class Addr: 0x889e40 | Module: DK/Features | Size: 96 bytes
@interface DKNoteNativeParts : NSObject {
@public
    UIImageView *_back; // +0x8 (8B)
    UIImageView *_search; // +0x10 (8B)
    UIView *_author; // +0x18 (8B)
    UIImageView *_avatar; // +0x20 (8B)
    UILabel *_name; // +0x28 (8B)
    DKNoteRelationButton *_follow; // +0x30 (8B)
    UIView *_recommend; // +0x38 (8B)
    UILabel *_title; // +0x40 (8B)
    UIView *_segmented; // +0x48 (8B)
    UIView *_indicator; // +0x50 (8B)
    UIView *_separator; // +0x58 (8B)
}
@property (nonatomic, weak) UIImageView *back;
@property (nonatomic, weak) UIImageView *search;
@property (nonatomic, weak) UIView *author;
@property (nonatomic, weak) UIImageView *avatar;
@property (nonatomic, weak) UILabel *name;
@property (nonatomic, weak) DKNoteRelationButton *follow;
@property (nonatomic, weak) UIView *recommend;
@property (nonatomic, weak) UILabel *title;
@property (nonatomic, weak) UIView *segmented;
@property (nonatomic, weak) UIView *indicator;
@property (nonatomic, weak) UIView *separator;
- (id)visibleMiddle; // IMP: 0x4f00a8
- (id)back; // IMP: 0x4f01b8
- (void)setBack:(id)arg1; // IMP: 0x4f01cc
- (id)search; // IMP: 0x4f01d0
- (void)setSearch:(id)arg1; // IMP: 0x4f01e4
- (id)author; // IMP: 0x4f01e8
- (void)setAuthor:(id)arg1; // IMP: 0x4f01fc
- (id)avatar; // IMP: 0x4f0200
- (void)setAvatar:(id)arg1; // IMP: 0x4f0214
- (id)name; // IMP: 0x4f0218
- (void)setName:(id)arg1; // IMP: 0x4f022c
- (id)follow; // IMP: 0x4f0230
- (void)setFollow:(id)arg1; // IMP: 0x4f0244
- (id)recommend; // IMP: 0x4f0248
- (void)setRecommend:(id)arg1; // IMP: 0x4f025c
- (id)title; // IMP: 0x4f0260
- (void)setTitle:(id)arg1; // IMP: 0x4f0274
- (id)segmented; // IMP: 0x4f0278
- (void)setSegmented:(id)arg1; // IMP: 0x4f028c
- (id)indicator; // IMP: 0x4f0290
- (void)setIndicator:(id)arg1; // IMP: 0x4f02a4
- (id)separator; // IMP: 0x4f02a8
- (void)setSeparator:(id)arg1; // IMP: 0x4f02bc
@end

// Binary Class Addr: 0x889e90 | Module: DK/SharedAndSettings | Size: 48 bytes
@interface DKNoteNativeGlassItem : NSObject {
@public
    UIView *_source; // +0x8 (8B)
    CGRect _frame; // +0x10 (32B)
}
@property (nonatomic, weak) UIView *source;
@property (nonatomic) CGRect frame;
- (id)source; // IMP: 0x4f0300
- (void)setSource:(id)arg1; // IMP: 0x4f0314
- (CGRect)frame; // IMP: 0x4f0318
- (void)setFrame:(CGRect)arg1; // IMP: 0x4f031c
@end

// Binary Class Addr: 0x889eb8 | Module: DK/SharedAndSettings | Size: 64 bytes
@interface DKNoteNativeGlassState : NSObject {
@public
    BOOL _syncing; // +0x8 (1B)
    BOOL _followBorderCleared; // +0x9 (1B)
    DKNoteNativeParts *_parts; // +0x10 (8B)
    UIView *_middle; // +0x18 (8B)
    UIView *_listHeader; // +0x20 (8B)
    UIVisualEffectView *_glassContainer; // +0x28 (8B)
    NSArray *_middleItems; // +0x30 (8B)
    DKNoteNativeGlassItem *_primaryItem; // +0x38 (8B)
}
@property (nonatomic, strong) DKNoteNativeParts *parts;
@property (nonatomic, weak) UIView *middle;
@property (nonatomic, weak) UIView *listHeader;
@property (nonatomic, strong) UIVisualEffectView *glassContainer;
@property (nonatomic, copy) NSArray *middleItems;
@property (nonatomic, strong) DKNoteNativeGlassItem *primaryItem;
@property (nonatomic) BOOL syncing;
@property (nonatomic) BOOL followBorderCleared;
- (void)dealloc; // IMP: 0x4f0324
- (id)parts; // IMP: 0x4f0368
- (void)setParts:(id)arg1; // IMP: 0x4f036c
- (id)middle; // IMP: 0x4f0388
- (void)setMiddle:(id)arg1; // IMP: 0x4f039c
- (id)listHeader; // IMP: 0x4f03a0
- (void)setListHeader:(id)arg1; // IMP: 0x4f03b4
- (id)glassContainer; // IMP: 0x4f03b8
- (void)setGlassContainer:(id)arg1; // IMP: 0x4f03bc
- (id)middleItems; // IMP: 0x4f03d8
- (void)setMiddleItems:(id)arg1; // IMP: 0x4f03dc
- (id)primaryItem; // IMP: 0x4f03e0
- (void)setPrimaryItem:(id)arg1; // IMP: 0x4f03e4
- (BOOL)syncing; // IMP: 0x4f0400
- (void)setSyncing:(BOOL)arg1; // IMP: 0x4f0404
- (BOOL)followBorderCleared; // IMP: 0x4f0408
- (void)setFollowBorderCleared:(BOOL)arg1; // IMP: 0x4f040c
@end

// Binary Class Addr: 0x889f08 | Module: DK/SharedAndSettings | Size: 48 bytes
@interface DKNoteGlassHit : NSObject {
@public
    UIView *_target; // +0x8 (8B)
    CGRect _rect; // +0x10 (32B)
}
@property (nonatomic) CGRect rect;
@property (nonatomic, weak) UIView *target;
+ (id)hitWithRect:(CGRect)arg1 target:(id)arg2; // IMP: 0x4efc70
- (CGRect)rect; // IMP: 0x4efcb8
- (void)setRect:(CGRect)arg1; // IMP: 0x4efcbc
- (id)target; // IMP: 0x4efcc0
- (void)setTarget:(id)arg1; // IMP: 0x4efcd4
@end

// Binary Class Addr: 0x889f30 | Module: DK/Features | Size: 64 bytes
@interface DKNoteSegmentedOverflow : NSObject {
@public
    BOOL _clipsToBounds; // +0x8 (1B)
    DKNoteTabListHolder *_holder; // +0x10 (8B)
    UIScrollView *_pager; // +0x18 (8B)
    UIView *_header; // +0x20 (8B)
    double _originalZ; // +0x28 (8B)
    double _appliedZ; // +0x30 (8B)
    UICollectionView *_list; // +0x38 (8B)
}
@property (nonatomic, weak) DKNoteTabListHolder *holder;
@property (nonatomic, weak) UIScrollView *pager;
@property (nonatomic, weak) UIView *header;
@property (nonatomic) BOOL clipsToBounds;
@property (nonatomic) double originalZ;
@property (nonatomic) double appliedZ;
@property (nonatomic, weak) UICollectionView *list;
- (void)selectList:(id)arg1; // IMP: 0x4f355c
- (void)dealloc; // IMP: 0x4f35e0
- (id)holder; // IMP: 0x4f36d4
- (void)setHolder:(id)arg1; // IMP: 0x4f36e8
- (id)pager; // IMP: 0x4f36ec
- (void)setPager:(id)arg1; // IMP: 0x4f3700
- (id)header; // IMP: 0x4f3704
- (void)setHeader:(id)arg1; // IMP: 0x4f3718
- (BOOL)clipsToBounds; // IMP: 0x4f371c
- (void)setClipsToBounds:(BOOL)arg1; // IMP: 0x4f3720
- (double)originalZ; // IMP: 0x4f3724
- (void)setOriginalZ:(double)arg1; // IMP: 0x4f3728
- (double)appliedZ; // IMP: 0x4f372c
- (void)setAppliedZ:(double)arg1; // IMP: 0x4f3730
- (id)list; // IMP: 0x4f3734
- (void)setList:(id)arg1; // IMP: 0x4f3748
@end

// Binary Class Addr: 0x889fa8 | Module: DK/SharedAndSettings | Size: 72 bytes
@interface DKTipsGlassState : NSObject {
@public
    BOOL _hostOpaque; // +0x8 (1B)
    BOOL _plateOpaque; // +0x9 (1B)
    BOOL _clear; // +0xa (1B)
    UIView *_plate; // +0x10 (8B)
    DKGlassFlexView *_glass; // +0x18 (8B)
    UIColor *_hostColor; // +0x20 (8B)
    UIColor *_plateColor; // +0x28 (8B)
    double _borderWidth; // +0x30 (8B)
    double _radius; // +0x38 (8B)
    NSInteger _style; // +0x40 (8B)
}
@property (nonatomic, weak) UIView *plate;
@property (nonatomic, strong) DKGlassFlexView *glass;
@property (nonatomic, strong) UIColor *hostColor;
@property (nonatomic, strong) UIColor *plateColor;
@property (nonatomic) BOOL hostOpaque;
@property (nonatomic) BOOL plateOpaque;
@property (nonatomic) double borderWidth;
@property (nonatomic) double radius;
@property (nonatomic) BOOL clear;
@property (nonatomic) NSInteger style;
- (id)plate; // IMP: 0x4f655c
- (void)setPlate:(id)arg1; // IMP: 0x4f6570
- (id)glass; // IMP: 0x4f6574
- (void)setGlass:(id)arg1; // IMP: 0x4f6578
- (id)hostColor; // IMP: 0x4f6594
- (void)setHostColor:(id)arg1; // IMP: 0x4f6598
- (id)plateColor; // IMP: 0x4f65b4
- (void)setPlateColor:(id)arg1; // IMP: 0x4f65b8
- (BOOL)hostOpaque; // IMP: 0x4f65d4
- (void)setHostOpaque:(BOOL)arg1; // IMP: 0x4f65d8
- (BOOL)plateOpaque; // IMP: 0x4f65dc
- (void)setPlateOpaque:(BOOL)arg1; // IMP: 0x4f65e0
- (double)borderWidth; // IMP: 0x4f65e4
- (void)setBorderWidth:(double)arg1; // IMP: 0x4f65e8
- (double)radius; // IMP: 0x4f65ec
- (void)setRadius:(double)arg1; // IMP: 0x4f65f0
- (BOOL)clear; // IMP: 0x4f65f4
- (void)setClear:(BOOL)arg1; // IMP: 0x4f65f8
- (NSInteger)style; // IMP: 0x4f65fc
- (void)setStyle:(NSInteger)arg1; // IMP: 0x4f6600
@end

// Binary Class Addr: 0x889ff8 | Module: DK/Features | Size: 80 bytes
@interface DKPlaybackRowType : NSObject {
@public
    BOOL _recorded; // +0x8 (1B)
    id _element; // +0x10 (8B)
    id _data; // +0x18 (8B)
    NSUInteger _kind; // +0x20 (8B)
    NSString *_identifier; // +0x28 (8B)
    NSString *_legacy; // +0x30 (8B)
    NSString *_key; // +0x38 (8B)
    NSString *_rawTitle; // +0x40 (8B)
    NSUInteger _group; // +0x48 (8B)
}
@property (nonatomic, weak) id element;
@property (nonatomic, weak) id data;
@property (nonatomic) NSUInteger kind;
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *legacy;
@property (nonatomic, copy) NSString *key;
@property (nonatomic, copy) NSString *rawTitle;
@property (nonatomic) NSUInteger group;
@property (nonatomic) BOOL recorded;
- (id)element; // IMP: 0x4f8054
- (void)setElement:(id)arg1; // IMP: 0x4f8068
- (id)data; // IMP: 0x4f806c
- (void)setData:(id)arg1; // IMP: 0x4f8080
- (NSUInteger)kind; // IMP: 0x4f8084
- (void)setKind:(NSUInteger)arg1; // IMP: 0x4f8088
- (id)identifier; // IMP: 0x4f808c
- (void)setIdentifier:(id)arg1; // IMP: 0x4f8090
- (id)legacy; // IMP: 0x4f8094
- (void)setLegacy:(id)arg1; // IMP: 0x4f8098
- (id)key; // IMP: 0x4f809c
- (void)setKey:(id)arg1; // IMP: 0x4f80a0
- (id)rawTitle; // IMP: 0x4f80a4
- (void)setRawTitle:(id)arg1; // IMP: 0x4f80a8
- (NSUInteger)group; // IMP: 0x4f80ac
- (void)setGroup:(NSUInteger)arg1; // IMP: 0x4f80b0
- (BOOL)recorded; // IMP: 0x4f80b4
- (void)setRecorded:(BOOL)arg1; // IMP: 0x4f80b8
@end

// Binary Class Addr: 0x88a048 | Module: DK/Features | Size: 24 bytes
@interface DKPlaybackStackKind : NSObject {
@public
    BOOL _bottom; // +0x8 (1B)
    UIViewController *_controller; // +0x10 (8B)
}
@property (nonatomic, weak) UIViewController *controller;
@property (nonatomic) BOOL bottom;
- (id)controller; // IMP: 0x4f80e8
- (void)setController:(id)arg1; // IMP: 0x4f80fc
- (BOOL)bottom; // IMP: 0x4f8100
- (void)setBottom:(BOOL)arg1; // IMP: 0x4f8104
@end

// Binary Class Addr: 0x88a070 | Module: DK/SharedAndSettings | Size: 104 bytes
@interface DKSettingsValue : NSObject {
@public
    BOOL _square; // +0x8 (1B)
    NSInteger _kind; // +0x10 (8B)
    NSString *_key; // +0x18 (8B)
    NSInteger _minimum; // +0x20 (8B)
    NSInteger _maximum; // +0x28 (8B)
    NSString *_path; // +0x30 (8B)
    NSArray *_imageTypes; // +0x38 (8B)
    NSUInteger _maxBytes; // +0x40 (8B)
    NSUInteger _minSide; // +0x48 (8B)
    NSUInteger _maxSide; // +0x50 (8B)
    NSUInteger _minimumColorCount; // +0x58 (8B)
    NSUInteger _maxWidth; // +0x60 (8B)
}
@property (nonatomic, readonly) NSInteger kind;
@property (nonatomic, readonly, copy) NSString *key;
@property (nonatomic, readonly) NSInteger minimum;
@property (nonatomic, readonly) NSInteger maximum;
@property (nonatomic, readonly, copy) NSString *path;
@property (nonatomic, readonly, copy) NSArray *imageTypes;
@property (nonatomic, readonly) NSUInteger maxBytes;
@property (nonatomic, readonly) NSUInteger minSide;
@property (nonatomic, readonly) NSUInteger maxSide;
@property (nonatomic, readonly) BOOL square;
@property (nonatomic, readonly) NSUInteger minimumColorCount;
@property (nonatomic, readonly) NSUInteger maxWidth;
+ (id)boolWithKey:(id)arg1; // IMP: 0x02a350
+ (id)integerWithKey:(id)arg1 minimum:(NSInteger)arg2 maximum:(NSInteger)arg3; // IMP: 0x02a37c
+ (id)idSetWithPrefix:(id)arg1; // IMP: 0x02a3b8
+ (id)integerMapWithPrefix:(id)arg1 minimum:(NSInteger)arg2 maximum:(NSInteger)arg3; // IMP: 0x02a3e8
+ (id)stringWithKey:(id)arg1 maxWidth:(NSUInteger)arg2; // IMP: 0x02a424
+ (id)stringMapWithPrefix:(id)arg1 maxWidth:(NSUInteger)arg2; // IMP: 0x02a458
+ (id)colorWithKey:(id)arg1 gradient:(BOOL)arg2; // IMP: 0x02a48c
+ (id)imageWithName:(id)arg1 path:(id)arg2 types:(id)arg3 maxBytes:(NSUInteger)arg4 minSide:(NSUInteger)arg5 maxSide:(NSUInteger)arg6 square:(BOOL)arg7; // IMP: 0x02a4d0
- (id)initWithKind:(NSInteger)arg1 key:(id)arg2; // IMP: 0x028764
- (id)normalize:(id)arg1 reason:(id *)arg2; // IMP: 0x0287c0
- (id)normalizeString:(id)arg1 reason:(id *)arg2; // IMP: 0x028920
- (id)normalizeBool:(id)arg1 reason:(id *)arg2; // IMP: 0x028aa0
- (id)normalizeInteger:(id)arg1 reason:(id *)arg2; // IMP: 0x028b44
- (id)normalizeIDSet:(id)arg1 reason:(id *)arg2; // IMP: 0x028cd0
- (id)normalizeIntegerMap:(id)arg1 reason:(id *)arg2; // IMP: 0x028e14
- (id)normalizeStringMap:(id)arg1 reason:(id *)arg2; // IMP: 0x028f54
- (id)normalizeImage:(id)arg1 reason:(id *)arg2; // IMP: 0x0290b4
- (id)currentValueInStore:(id)arg1; // IMP: 0x0295f4
- (void)writeValue:(id)arg1 toStore:(id)arg2; // IMP: 0x029a9c
- (NSInteger)kind; // IMP: 0x02a030
- (id)key; // IMP: 0x02a034
- (NSInteger)minimum; // IMP: 0x02a038
- (NSInteger)maximum; // IMP: 0x02a03c
- (id)path; // IMP: 0x02a040
- (id)imageTypes; // IMP: 0x02a044
- (NSUInteger)maxBytes; // IMP: 0x02a048
- (NSUInteger)minSide; // IMP: 0x02a04c
- (NSUInteger)maxSide; // IMP: 0x02a050
- (BOOL)square; // IMP: 0x02a054
- (NSUInteger)minimumColorCount; // IMP: 0x02a058
- (NSUInteger)maxWidth; // IMP: 0x02a05c
@end

// Binary Class Addr: 0x88a0c0 | Module: DK/Chat | Size: 73 bytes
@interface DKChatGlassStore : NSObject {
@public
    NSMutableArray *_backings; // +0x8 (8B)
    NSMutableArray *_layerBackings; // +0x10 (8B)
    NSMutableArray *_shadowBackings; // +0x18 (8B)
    NSMutableArray *_slots; // +0x20 (8B)
    NSMutableArray *_masks; // +0x28 (8B)
    NSMutableSet *_wanted; // +0x30 (8B)
    BOOL _clear; // +0x38 (1B)
    BOOL _animateSlotChanges; // +0x39 (1B)
    NSInteger _style; // +0x40 (8B)
    BOOL _syncing; // +0x48 (1B)
}
@property (nonatomic, readonly) BOOL syncing;
+ (id)storeForOwner:(id)arg1 create:(BOOL)arg2; // IMP: 0x4ddc18
+ (void)removeStoreForOwner:(id)arg1; // IMP: 0x4ddc8c
- (id)init; // IMP: 0x4dbdf4
- (void)beginWithClear:(BOOL)arg1 style:(NSInteger)arg2; // IMP: 0x4dbeb0
- (void)beginWithClear:(BOOL)arg1 style:(NSInteger)arg2 animateSlotChanges:(BOOL)arg3; // IMP: 0x4dbeb8
- (void)end; // IMP: 0x4dbf10
- (void)clearFillOfShapeLayer:(id)arg1; // IMP: 0x4dc350
- (void)clearShadowOfView:(id)arg1; // IMP: 0x4dc4c4
- (id)backingOfView:(id)arg1; // IMP: 0x4dc5cc
- (BOOL)tracksBackingOfView:(id)arg1; // IMP: 0x4dc668
- (id)clearBackingOfView:(id)arg1; // IMP: 0x4dc69c
- (void)restoreBacking:(id)arg1; // IMP: 0x4dc86c
- (void)retireSlot:(id)arg1 toFrame:(CGRect)arg2; // IMP: 0x4dc970
- (void)removeSlot:(id)arg1; // IMP: 0x4dcaa0
- (id)existingSlotForSource:(id)arg1; // IMP: 0x4dcaa8
- (BOOL)moveSlotFromSource:(id)arg1 toSource:(id)arg2; // IMP: 0x4dcb4c
- (void)prepareGlassFor:(id)arg1 in:(id)arg2 fromFrame:(CGRect)arg3; // IMP: 0x4dcc50
- (void)retireGlassFor:(id)arg1 toFrame:(CGRect)arg2; // IMP: 0x4dccd4
- (id)placeGlassFor:(id)arg1 in:(id)arg2 frame:(CGRect)arg3 shape:(NSInteger)arg4 radius:(double)arg5 interactive:(BOOL)arg6 tint:(id)arg7; // IMP: 0x4dcd60
- (id)pinGlassFor:(id)arg1 in:(id)arg2 shape:(NSInteger)arg3 radius:(double)arg4 interactive:(BOOL)arg5 constraints:(id /* block */)arg6; // IMP: 0x4dce78
- (id)slotForSource:(id)arg1 in:(id)arg2 initialFrame:(CGRect)arg3; // IMP: 0x4dd048
- (void)configureSlot:(id)arg1 shape:(NSInteger)arg2 radius:(double)arg3 interactive:(BOOL)arg4 tint:(id)arg5; // IMP: 0x4dd280
- (void)maskView:(id)arg1 toGlass:(id)arg2; // IMP: 0x4dd548
- (void)followBoundsOfMaskedView:(id)arg1; // IMP: 0x4dd948
- (BOOL)syncing; // IMP: 0x4ddadc
@end

