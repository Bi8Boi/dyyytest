//
//  DYins_TKKS_Classes.h
//  Subsystem [TKKS] — 127 Classes Recovered from DYins.dylib
//
#pragma once
#import "DYinsProtocols.h"

// Binary Class Addr: 0x880778 | Module: TKKS/SettingsAndTheme | Size: 48 bytes
@interface TKKSConfigPreset : NSObject {
@public
    NSString *_presetId; // +0x8 (8B)
    NSString *_name; // +0x10 (8B)
    NSString *_summary; // +0x18 (8B)
    double _updatedAt; // +0x20 (8B)
    NSDictionary *_snapshot; // +0x28 (8B)
}
@property (nonatomic, copy) NSString *presetId;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *summary;
@property (nonatomic) double updatedAt;
@property (nonatomic, copy) NSDictionary *snapshot;
- (id)presetId; // IMP: 0x0489d4
- (void)setPresetId:(id)arg1; // IMP: 0x0489d8
- (id)name; // IMP: 0x0489dc
- (void)setName:(id)arg1; // IMP: 0x0489e0
- (id)summary; // IMP: 0x0489e4
- (void)setSummary:(id)arg1; // IMP: 0x0489e8
- (double)updatedAt; // IMP: 0x0489ec
- (void)setUpdatedAt:(double)arg1; // IMP: 0x0489f0
- (id)snapshot; // IMP: 0x0489f4
- (void)setSnapshot:(id)arg1; // IMP: 0x0489f8
@end

// Binary Class Addr: 0x8807a0 | Module: TKKS/SettingsAndTheme | Size: 24 bytes
@interface TKKSConfigPresetManagerViewController : UITableViewController {
@public
    NSArray *_presets; // +0x8 (8B)
    id _observer; // +0x10 (8B)
}
@property (nonatomic, copy) NSArray *presets;
@property (nonatomic, strong) id observer;
- (id)init; // IMP: 0x04a3cc
- (void)viewDidLoad; // IMP: 0x04a3f8
- (void)dealloc; // IMP: 0x04a580
- (void)closeSelf; // IMP: 0x04a5e8
- (void)addPresetTapped; // IMP: 0x04a5ec
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x04a6dc
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x04a6e0
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x04a704
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x04a754
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x04aa2c
- (id)presets; // IMP: 0x04acf0
- (void)setPresets:(id)arg1; // IMP: 0x04acfc
- (id)observer; // IMP: 0x04ad08
- (void)setObserver:(id)arg1; // IMP: 0x04ad14
@end

// Binary Class Addr: 0x880840 | Module: TKKS/Core | Size: 64 bytes
@interface TKKSSectionBucket : NSObject {
@public
    BOOL _expanded; // +0x8 (1B)
    BOOL _hasMutedUnreadDot; // +0x9 (1B)
    NSInteger _type; // +0x10 (8B)
    NSString *_sectionId; // +0x18 (8B)
    NSString *_title; // +0x20 (8B)
    NSString *_symbolName; // +0x28 (8B)
    NSInteger _totalUnreadCount; // +0x30 (8B)
    NSArray *_items; // +0x38 (8B)
}
@property (nonatomic) NSInteger type;
@property (nonatomic, copy) NSString *sectionId;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *symbolName;
@property (nonatomic) BOOL expanded;
@property (nonatomic) NSInteger totalUnreadCount;
@property (nonatomic) BOOL hasMutedUnreadDot;
@property (nonatomic, strong) NSArray *items;
- (NSInteger)type; // IMP: 0x04b258
- (void)setType:(NSInteger)arg1; // IMP: 0x04b25c
- (id)sectionId; // IMP: 0x04b260
- (void)setSectionId:(id)arg1; // IMP: 0x04b264
- (id)title; // IMP: 0x04b268
- (void)setTitle:(id)arg1; // IMP: 0x04b26c
- (id)symbolName; // IMP: 0x04b270
- (void)setSymbolName:(id)arg1; // IMP: 0x04b274
- (BOOL)expanded; // IMP: 0x04b278
- (void)setExpanded:(BOOL)arg1; // IMP: 0x04b27c
- (NSInteger)totalUnreadCount; // IMP: 0x04b280
- (void)setTotalUnreadCount:(NSInteger)arg1; // IMP: 0x04b284
- (BOOL)hasMutedUnreadDot; // IMP: 0x04b288
- (void)setHasMutedUnreadDot:(BOOL)arg1; // IMP: 0x04b28c
- (id)items; // IMP: 0x04b290
- (void)setItems:(id)arg1; // IMP: 0x04b294
@end

// Binary Class Addr: 0x8808e0 | Module: TKKS/Core | Size: 16 bytes
@interface DIDYskinImagePickerHelper : NSObject <UIImagePickerControllerDelegate, UINavigationControllerDelegate, PHPickerViewControllerDelegate> {
@public
    id /* block */ _handler; // +0x8 (8B)
}
@property (nonatomic, copy) id /* block */ handler;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)picker:(id)arg1 didFinishPicking:(id)arg2; // IMP: 0x04e2cc
- (void)imagePickerController:(id)arg1 didFinishPickingMediaWithInfo:(id)arg2; // IMP: 0x04e41c
- (void)imagePickerControllerDidCancel:(id)arg1; // IMP: 0x04e4e8
- (id /* block */)handler; // IMP: 0x04e4fc
- (void)setHandler:(id /* block */)arg1; // IMP: 0x04e500
@end

// Binary Class Addr: 0x880958 | Module: TKKS/ChatAndMessage | Size: 56 bytes
@interface TKKSChatBackingState : NSObject {
@public
    BOOL _ownsBorder; // +0x8 (1B)
    BOOL _ownsVisibility; // +0x9 (1B)
    UIColor *_nativeColor; // +0x10 (8B)
    id _nativeLayerColor; // +0x18 (8B)
    UIColor *_appliedColor; // +0x20 (8B)
    id _appliedLayerColor; // +0x28 (8B)
    double _nativeBorderWidth; // +0x30 (8B)
}
@property (nonatomic, strong) UIColor *nativeColor;
@property (nonatomic, strong) id nativeLayerColor;
@property (nonatomic, strong) UIColor *appliedColor;
@property (nonatomic, strong) id appliedLayerColor;
@property (nonatomic) double nativeBorderWidth;
@property (nonatomic) BOOL ownsBorder;
@property (nonatomic) BOOL ownsVisibility;
- (id)nativeColor; // IMP: 0x056540
- (void)setNativeColor:(id)arg1; // IMP: 0x056544
- (id)nativeLayerColor; // IMP: 0x056560
- (void)setNativeLayerColor:(id)arg1; // IMP: 0x056564
- (id)appliedColor; // IMP: 0x056580
- (void)setAppliedColor:(id)arg1; // IMP: 0x056584
- (id)appliedLayerColor; // IMP: 0x0565a0
- (void)setAppliedLayerColor:(id)arg1; // IMP: 0x0565a4
- (double)nativeBorderWidth; // IMP: 0x0565c0
- (void)setNativeBorderWidth:(double)arg1; // IMP: 0x0565c4
- (BOOL)ownsBorder; // IMP: 0x0565c8
- (void)setOwnsBorder:(BOOL)arg1; // IMP: 0x0565cc
- (BOOL)ownsVisibility; // IMP: 0x0565d0
- (void)setOwnsVisibility:(BOOL)arg1; // IMP: 0x0565d4
@end

// Binary Class Addr: 0x8809a8 | Module: TKKS/ChatAndMessage | Size: 48 bytes
@interface TKKSChatSlotVisualState : NSObject {
@public
    UIViewController *_inputController; // +0x8 (8B)
    UIView *_mask; // +0x10 (8B)
    UIView *_nativeMaskView; // +0x18 (8B)
    CALayer *_nativeLayerMask; // +0x20 (8B)
    CALayer *_appliedLayerMask; // +0x28 (8B)
}
@property (nonatomic, weak) UIViewController *inputController;
@property (nonatomic, strong) UIView *mask;
@property (nonatomic, strong) UIView *nativeMaskView;
@property (nonatomic, strong) CALayer *nativeLayerMask;
@property (nonatomic, strong) CALayer *appliedLayerMask;
- (id)inputController; // IMP: 0x0565fc
- (void)setInputController:(id)arg1; // IMP: 0x056610
- (id)mask; // IMP: 0x056614
- (void)setMask:(id)arg1; // IMP: 0x056618
- (id)nativeMaskView; // IMP: 0x056634
- (void)setNativeMaskView:(id)arg1; // IMP: 0x056638
- (id)nativeLayerMask; // IMP: 0x056654
- (void)setNativeLayerMask:(id)arg1; // IMP: 0x056658
- (id)appliedLayerMask; // IMP: 0x056674
- (void)setAppliedLayerMask:(id)arg1; // IMP: 0x056678
@end

// Binary Class Addr: 0x8809f8 | Module: TKKS/ChatAndMessage | Size: 80 bytes
@interface TKKSChatEditorInk : NSObject {
@public
    BOOL _composing; // +0x8 (1B)
    BOOL _hadText; // +0x9 (1B)
    BOOL _applying; // +0xa (1B)
    BOOL _editing; // +0xb (1B)
    BOOL _light; // +0xc (1B)
    BOOL _needsInk; // +0xd (1B)
    UIViewController *_inputController; // +0x10 (8B)
    UIColor *_ink; // +0x18 (8B)
    UIColor *_nativeText; // +0x20 (8B)
    UIColor *_nativeTint; // +0x28 (8B)
    UIColor *_nativeTyping; // +0x30 (8B)
    UIColor *_nativeBackground; // +0x38 (8B)
    NSUInteger _revision; // +0x40 (8B)
    NSInteger _style; // +0x48 (8B)
}
@property (nonatomic, weak) UIViewController *inputController;
@property (nonatomic) BOOL composing;
@property (nonatomic) BOOL hadText;
@property (nonatomic, strong) UIColor *ink;
@property (nonatomic, strong) UIColor *nativeText;
@property (nonatomic, strong) UIColor *nativeTint;
@property (nonatomic, strong) UIColor *nativeTyping;
@property (nonatomic, strong) UIColor *nativeBackground;
@property (nonatomic) BOOL applying;
@property (nonatomic) BOOL editing;
@property (nonatomic) BOOL light;
@property (nonatomic) BOOL needsInk;
@property (nonatomic) NSUInteger revision;
@property (nonatomic) NSInteger style;
- (id)inputController; // IMP: 0x0566bc
- (void)setInputController:(id)arg1; // IMP: 0x0566d0
- (BOOL)composing; // IMP: 0x0566d4
- (void)setComposing:(BOOL)arg1; // IMP: 0x0566d8
- (BOOL)hadText; // IMP: 0x0566dc
- (void)setHadText:(BOOL)arg1; // IMP: 0x0566e0
- (id)ink; // IMP: 0x0566e4
- (void)setInk:(id)arg1; // IMP: 0x0566e8
- (id)nativeText; // IMP: 0x056704
- (void)setNativeText:(id)arg1; // IMP: 0x056708
- (id)nativeTint; // IMP: 0x056724
- (void)setNativeTint:(id)arg1; // IMP: 0x056728
- (id)nativeTyping; // IMP: 0x056744
- (void)setNativeTyping:(id)arg1; // IMP: 0x056748
- (id)nativeBackground; // IMP: 0x056764
- (void)setNativeBackground:(id)arg1; // IMP: 0x056768
- (BOOL)applying; // IMP: 0x056784
- (void)setApplying:(BOOL)arg1; // IMP: 0x056788
- (BOOL)editing; // IMP: 0x05678c
- (void)setEditing:(BOOL)arg1; // IMP: 0x056790
- (BOOL)light; // IMP: 0x056794
- (void)setLight:(BOOL)arg1; // IMP: 0x056798
- (BOOL)needsInk; // IMP: 0x05679c
- (void)setNeedsInk:(BOOL)arg1; // IMP: 0x0567a0
- (NSUInteger)revision; // IMP: 0x0567a4
- (void)setRevision:(NSUInteger)arg1; // IMP: 0x0567a8
- (NSInteger)style; // IMP: 0x0567ac
- (void)setStyle:(NSInteger)arg1; // IMP: 0x0567b0
@end

// Binary Class Addr: 0x880a20 | Module: TKKS/ChatAndMessage | Size: 328 bytes
@interface TKKSChatInputDockState : NSObject {
@public
    BOOL _emojiPanelOpen; // +0x8 (1B)
    BOOL _realigningTools; // +0x9 (1B)
    BOOL _hasAppliedTailTopInset; // +0xa (1B)
    BOOL _hasAppliedBottomInset; // +0xb (1B)
    BOOL _hasFoldedTail; // +0xc (1B)
    BOOL _applyingTailLayout; // +0xd (1B)
    BOOL _didLogTailSpacing; // +0xe (1B)
    UITextView *_inkEditor; // +0x10 (8B)
    TKKSGlassCardView *_mainGlass; // +0x18 (8B)
    TKKSGlassCardView *_leftOrbGlass; // +0x20 (8B)
    TKKSGlassCardView *_rightOrbGlass; // +0x28 (8B)
    NSMapTable *_slotVisualStates; // +0x30 (8B)
    NSHashTable *_slotTouchOverrides; // +0x38 (8B)
    NSHashTable *_slotAccessibilityOverrides; // +0x40 (8B)
    UIVisualEffectView *_sendGlass; // +0x48 (8B)
    UIImageView *_sendGlyph; // +0x50 (8B)
    UIView *_sendHitButton; // +0x58 (8B)
    UIView *_observedIdlePlus; // +0x60 (8B)
    UIControl *_actionPlus; // +0x68 (8B)
    UIControl *_actionSend; // +0x70 (8B)
    id _buttonLayout; // +0x78 (8B)
    NSString *_lastComposerLog; // +0x80 (8B)
    NSUInteger _composerLogCount; // +0x88 (8B)
    NSMapTable *_nativeBackings; // +0x90 (8B)
    NSHashTable *_voiceBackings; // +0x98 (8B)
    UIView *_anchoredEmoji; // +0xa0 (8B)
    UIView *_anchoredVoice; // +0xa8 (8B)
    UIView *_anchoredTrailingTool; // +0xb0 (8B)
    double _toolSpacing; // +0xb8 (8B)
    UIView *_toolHost; // +0xc0 (8B)
    UIImageView *_avatarBadgeView; // +0xc8 (8B)
    NSHashTable *_nudgedButtons; // +0xd0 (8B)
    NSString *_loadedSelfAvatarURL; // +0xd8 (8B)
    UITableView *_spacingTable; // +0xe0 (8B)
    double _nativeTailTopInset; // +0xe8 (8B)
    double _appliedTailTopInset; // +0xf0 (8B)
    double _nativeBottomInset; // +0xf8 (8B)
    double _appliedBottomInset; // +0x100 (8B)
    double _lastTailRepairTime; // +0x108 (8B)
    NSPointerArray *_tailViewportViews; // +0x110 (8B)
    NSMapTable *_nativeTailViewportFrames; // +0x118 (8B)
    NSMapTable *_appliedTailViewportFrames; // +0x120 (8B)
    CGRect _toolCapsule; // +0x128 (32B)
}
@property (nonatomic, weak) UITextView *inkEditor;
@property (nonatomic, strong) TKKSGlassCardView *mainGlass;
@property (nonatomic, strong) TKKSGlassCardView *leftOrbGlass;
@property (nonatomic, strong) TKKSGlassCardView *rightOrbGlass;
@property (nonatomic, strong) NSMapTable *slotVisualStates;
@property (nonatomic, strong) NSHashTable *slotTouchOverrides;
@property (nonatomic, strong) NSHashTable *slotAccessibilityOverrides;
@property (nonatomic, strong) UIVisualEffectView *sendGlass;
@property (nonatomic, strong) UIImageView *sendGlyph;
@property (nonatomic, weak) UIView *sendHitButton;
@property (nonatomic, weak) UIView *observedIdlePlus;
@property (nonatomic, weak) UIControl *actionPlus;
@property (nonatomic, weak) UIControl *actionSend;
@property (nonatomic, weak) id buttonLayout;
@property (nonatomic, copy) NSString *lastComposerLog;
@property (nonatomic) NSUInteger composerLogCount;
@property (nonatomic, strong) NSMapTable *nativeBackings;
@property (nonatomic) BOOL emojiPanelOpen;
@property (nonatomic, strong) NSHashTable *voiceBackings;
@property (nonatomic, weak) UIView *anchoredEmoji;
@property (nonatomic, weak) UIView *anchoredVoice;
@property (nonatomic, weak) UIView *anchoredTrailingTool;
@property (nonatomic) double toolSpacing;
@property (nonatomic, weak) UIView *toolHost;
@property (nonatomic) CGRect toolCapsule;
@property (nonatomic) BOOL realigningTools;
@property (nonatomic, strong) UIImageView *avatarBadgeView;
@property (nonatomic, strong) NSHashTable *nudgedButtons;
@property (nonatomic, copy) NSString *loadedSelfAvatarURL;
@property (nonatomic, weak) UITableView *spacingTable;
@property (nonatomic) double nativeTailTopInset;
@property (nonatomic) double appliedTailTopInset;
@property (nonatomic) BOOL hasAppliedTailTopInset;
@property (nonatomic) double nativeBottomInset;
@property (nonatomic) double appliedBottomInset;
@property (nonatomic) BOOL hasAppliedBottomInset;
@property (nonatomic) BOOL hasFoldedTail;
@property (nonatomic) BOOL applyingTailLayout;
@property (nonatomic) double lastTailRepairTime;
@property (nonatomic, strong) NSPointerArray *tailViewportViews;
@property (nonatomic, strong) NSMapTable *nativeTailViewportFrames;
@property (nonatomic, strong) NSMapTable *appliedTailViewportFrames;
@property (nonatomic) BOOL didLogTailSpacing;
- (id)init; // IMP: 0x0567e0
- (void)applySlotVisuals:(id)arg1 inactiveControls:(id)arg2; // IMP: 0x0569cc
- (void)styleSendButton:(id)arg1 inView:(id)arg2 frame:(CGRect)arg3 light:(BOOL)arg4 color:(id)arg5; // IMP: 0x05700c
- (void)anchorEmoji:(id)arg1 voice:(id)arg2 trailing:(id)arg3 spacing:(double)arg4 inView:(id)arg5 capsule:(CGRect)arg6; // IMP: 0x05766c
- (void)realignDockTools; // IMP: 0x057a08
- (void)nudgeButton:(id)arg1 dx:(double)arg2 dy:(double)arg3; // IMP: 0x057b0c
- (void)nudgeButton:(id)arg1 dx:(double)arg2 dy:(double)arg3 maxHorizontalShift:(double)arg4; // IMP: 0x057b1c
- (void)restoreNudgedButtons; // IMP: 0x057c64
- (void)setBackingForView:(id)arg1 color:(id)arg2 hide:(BOOL)arg3 clearBorder:(BOOL)arg4; // IMP: 0x057d38
- (void)restoreNativeBackingForView:(id)arg1; // IMP: 0x057f9c
- (void)updateVoiceBackings:(id)arg1; // IMP: 0x058168
- (void)restoreNativeBackings; // IMP: 0x0582f0
- (void)pauseDockButtonOffsets; // IMP: 0x0583a4
- (void)hideAllDecorations; // IMP: 0x0583e0
- (id)inkEditor; // IMP: 0x0584a8
- (void)setInkEditor:(id)arg1; // IMP: 0x0584bc
- (id)mainGlass; // IMP: 0x0584c0
- (void)setMainGlass:(id)arg1; // IMP: 0x0584c4
- (id)leftOrbGlass; // IMP: 0x0584e0
- (void)setLeftOrbGlass:(id)arg1; // IMP: 0x0584e4
- (id)rightOrbGlass; // IMP: 0x058500
- (void)setRightOrbGlass:(id)arg1; // IMP: 0x058504
- (id)slotVisualStates; // IMP: 0x058520
- (void)setSlotVisualStates:(id)arg1; // IMP: 0x058524
- (id)slotTouchOverrides; // IMP: 0x058540
- (void)setSlotTouchOverrides:(id)arg1; // IMP: 0x058544
- (id)slotAccessibilityOverrides; // IMP: 0x058560
- (void)setSlotAccessibilityOverrides:(id)arg1; // IMP: 0x058564
- (id)sendGlass; // IMP: 0x058580
- (void)setSendGlass:(id)arg1; // IMP: 0x058584
- (id)sendGlyph; // IMP: 0x0585a0
- (void)setSendGlyph:(id)arg1; // IMP: 0x0585a4
- (id)sendHitButton; // IMP: 0x0585c0
- (void)setSendHitButton:(id)arg1; // IMP: 0x0585d4
- (id)observedIdlePlus; // IMP: 0x0585d8
- (void)setObservedIdlePlus:(id)arg1; // IMP: 0x0585ec
- (id)actionPlus; // IMP: 0x0585f0
- (void)setActionPlus:(id)arg1; // IMP: 0x058604
- (id)actionSend; // IMP: 0x058608
- (void)setActionSend:(id)arg1; // IMP: 0x05861c
- (id)buttonLayout; // IMP: 0x058620
- (void)setButtonLayout:(id)arg1; // IMP: 0x058634
- (id)lastComposerLog; // IMP: 0x058638
- (void)setLastComposerLog:(id)arg1; // IMP: 0x05863c
- (NSUInteger)composerLogCount; // IMP: 0x058640
- (void)setComposerLogCount:(NSUInteger)arg1; // IMP: 0x058644
- (id)nativeBackings; // IMP: 0x058648
- (void)setNativeBackings:(id)arg1; // IMP: 0x05864c
- (BOOL)emojiPanelOpen; // IMP: 0x058668
- (void)setEmojiPanelOpen:(BOOL)arg1; // IMP: 0x05866c
- (id)voiceBackings; // IMP: 0x058670
- (void)setVoiceBackings:(id)arg1; // IMP: 0x058674
- (id)anchoredEmoji; // IMP: 0x058690
- (void)setAnchoredEmoji:(id)arg1; // IMP: 0x0586a4
- (id)anchoredVoice; // IMP: 0x0586a8
- (void)setAnchoredVoice:(id)arg1; // IMP: 0x0586bc
- (id)anchoredTrailingTool; // IMP: 0x0586c0
- (void)setAnchoredTrailingTool:(id)arg1; // IMP: 0x0586d4
- (double)toolSpacing; // IMP: 0x0586d8
- (void)setToolSpacing:(double)arg1; // IMP: 0x0586dc
- (id)toolHost; // IMP: 0x0586e0
- (void)setToolHost:(id)arg1; // IMP: 0x0586f8
- (CGRect)toolCapsule; // IMP: 0x058704
- (void)setToolCapsule:(CGRect)arg1; // IMP: 0x058710
- (BOOL)realigningTools; // IMP: 0x05871c
- (void)setRealigningTools:(BOOL)arg1; // IMP: 0x058720
- (id)avatarBadgeView; // IMP: 0x058724
- (void)setAvatarBadgeView:(id)arg1; // IMP: 0x058728
- (id)nudgedButtons; // IMP: 0x058744
- (void)setNudgedButtons:(id)arg1; // IMP: 0x058748
- (id)loadedSelfAvatarURL; // IMP: 0x058764
- (void)setLoadedSelfAvatarURL:(id)arg1; // IMP: 0x058768
- (id)spacingTable; // IMP: 0x05876c
- (void)setSpacingTable:(id)arg1; // IMP: 0x058780
- (double)nativeTailTopInset; // IMP: 0x058784
- (void)setNativeTailTopInset:(double)arg1; // IMP: 0x058788
- (double)appliedTailTopInset; // IMP: 0x05878c
- (void)setAppliedTailTopInset:(double)arg1; // IMP: 0x058790
- (BOOL)hasAppliedTailTopInset; // IMP: 0x058794
- (void)setHasAppliedTailTopInset:(BOOL)arg1; // IMP: 0x058798
- (double)nativeBottomInset; // IMP: 0x05879c
- (void)setNativeBottomInset:(double)arg1; // IMP: 0x0587a0
- (double)appliedBottomInset; // IMP: 0x0587a4
- (void)setAppliedBottomInset:(double)arg1; // IMP: 0x0587a8
- (BOOL)hasAppliedBottomInset; // IMP: 0x0587ac
- (void)setHasAppliedBottomInset:(BOOL)arg1; // IMP: 0x0587b0
- (BOOL)hasFoldedTail; // IMP: 0x0587b4
- (void)setHasFoldedTail:(BOOL)arg1; // IMP: 0x0587b8
- (BOOL)applyingTailLayout; // IMP: 0x0587bc
- (void)setApplyingTailLayout:(BOOL)arg1; // IMP: 0x0587c0
- (double)lastTailRepairTime; // IMP: 0x0587c4
- (void)setLastTailRepairTime:(double)arg1; // IMP: 0x0587cc
- (id)tailViewportViews; // IMP: 0x0587d4
- (void)setTailViewportViews:(id)arg1; // IMP: 0x0587d8
- (id)nativeTailViewportFrames; // IMP: 0x0587f8
- (void)setNativeTailViewportFrames:(id)arg1; // IMP: 0x0587fc
- (id)appliedTailViewportFrames; // IMP: 0x058818
- (void)setAppliedTailViewportFrames:(id)arg1; // IMP: 0x05881c
- (BOOL)didLogTailSpacing; // IMP: 0x05883c
- (void)setDidLogTailSpacing:(BOOL)arg1; // IMP: 0x058840
@end

// Binary Class Addr: 0x880a70 | Module: TKKS/ChatAndMessage | Size: 800 bytes
@interface TKKSChatCoordinator : NSObject {
@public
    BOOL _movedTopTip; // +0x8 (1B)
    BOOL _hasNativeSingleChatBg; // +0x9 (1B)
    BOOL _effectiveLightBackdrop; // +0xa (1B)
    BOOL _isMultiselectMode; // +0xb (1B)
    BOOL _isGroupChat; // +0xc (1B)
    BOOL _isKeyboardVisible; // +0xd (1B)
    BOOL _keyboardTransitioning; // +0xe (1B)
    BOOL _keyboardHiding; // +0xf (1B)
    BOOL _applyingFoldedKeyboardLayout; // +0x10 (1B)
    BOOL _nativeTailAfterKeyboard; // +0x11 (1B)
    BOOL _checkedKeyboardTail; // +0x12 (1B)
    BOOL _restoreKeyboardTail; // +0x13 (1B)
    BOOL _reconcilingOutgoingTail; // +0x14 (1B)
    BOOL _didLogDockDiag; // +0x15 (1B)
    BOOL _didLogDockPair; // +0x16 (1B)
    BOOL _syncScheduled; // +0x17 (1B)
    BOOL _telegramHeightRefreshScheduled; // +0x18 (1B)
    BOOL _polishingInputBar; // +0x19 (1B)
    BOOL _didShowChat; // +0x1a (1B)
    BOOL _quickActionBarSuppressed; // +0x1b (1B)
    BOOL _hasNotifiedInputFrame; // +0x1c (1B)
    BOOL _observingUIKitPop; // +0x1d (1B)
    UIViewController *_baseVC; // +0x20 (8B)
    UIViewController *_messageListVC; // +0x28 (8B)
    UIViewController *_inputVC; // +0x30 (8B)
    id _naviBarComponent; // +0x38 (8B)
    id _backComponent; // +0x40 (8B)
    id _titleNameComponent; // +0x48 (8B)
    id _titleAvatarComponent; // +0x50 (8B)
    id _voipComponent; // +0x58 (8B)
    id _chatDetailComponent; // +0x60 (8B)
    id _consecutiveComponent; // +0x68 (8B)
    UIView *_nativeStreakFlameView; // +0x70 (8B)
    id _bgComponent; // +0x78 (8B)
    id _inputBgComponent; // +0x80 (8B)
    TKKSBackgroundView *_backgroundView; // +0x88 (8B)
    TKKSChatEditorialNavBar *_editorialNavBar; // +0x90 (8B)
    TKKSChatTelegramOverlayView *_telegramOverlay; // +0x98 (8B)
    UIView *_timelineAxisLine; // +0xa0 (8B)
    UIView *_nativeTopTip; // +0xa8 (8B)
    NSMapTable *_nativePageBackgrounds; // +0xb0 (8B)
    NSMapTable *_nativePageClipping; // +0xb8 (8B)
    NSMapTable *_nativePageFrames; // +0xc0 (8B)
    NSMapTable *_appliedPageFrames; // +0xc8 (8B)
    NSMapTable *_nativePageHidden; // +0xd0 (8B)
    NSHashTable *_maskedPageChrome; // +0xd8 (8B)
    UIView *_topFadeView; // +0xe0 (8B)
    CAGradientLayer *_topFadeGradient; // +0xe8 (8B)
    TKKSFeatherMistView *_topFeatherMist; // +0xf0 (8B)
    TKKSFeatherMistView *_bottomFeatherMist; // +0xf8 (8B)
    double _effectiveLuminance; // +0x100 (8B)
    UIView *_groupTabsBar; // +0x108 (8B)
    NSString *_cachedPeerTitle; // +0x110 (8B)
    UIImage *_cachedPeerAvatarImage; // +0x118 (8B)
    NSString *_cachedPeerAvatarURL; // +0x120 (8B)
    UITableView *_keyboardFoldedTable; // +0x128 (8B)
    double _keyboardFoldedDockTop; // +0x130 (8B)
    double _keyboardOpenListHeight; // +0x138 (8B)
    double _keyboardHideTravel; // +0x140 (8B)
    double _keyboardHideDeadline; // +0x148 (8B)
    NSUInteger _keyboardHideCurve; // +0x150 (8B)
    UITableView *_keyboardTailTable; // +0x158 (8B)
    UITableView *_outgoingTailTable; // +0x160 (8B)
    double _outgoingTailDeadline; // +0x168 (8B)
    id /* block */ _deferredOutgoingScroll; // +0x170 (8B)
    double _nativeNavTopOffset; // +0x178 (8B)
    double _nativeTableBottomGap; // +0x180 (8B)
    double _appliedExtraTableTop; // +0x188 (8B)
    double _appliedExtraTableBottom; // +0x190 (8B)
    NSMutableDictionary *_telegramRowInfo; // +0x198 (8B)
    UIView *_quickActionBar; // +0x1a0 (8B)
    NSUInteger _callMenuGeneration; // +0x1a8 (8B)
    NSObject *_callListGuardToken; // +0x1b0 (8B)
    id /* block */ _callListAnchor; // +0x1b8 (8B)
    NSObject *_popRecoveryToken; // +0x1c0 (8B)
    NSUInteger _popGeneration; // +0x1c8 (8B)
    id _customPopContext; // +0x1d0 (8B)
    UIPanGestureRecognizer *_popGesture; // +0x1d8 (8B)
    UIView *_prePopInputView; // +0x1e0 (8B)
    UIView *_prePopBarView; // +0x1e8 (8B)
    NSInteger _prePopInputType; // +0x1f0 (8B)
    id /* block */ _prePopListPosition; // +0x1f8 (8B)
    CGSize _keyboardFoldedRootSize; // +0x200 (16B)
    CGSize _guardedCallRootSize; // +0x210 (16B)
    CGRect _lastNotifiedInputFrame; // +0x220 (32B)
    CGRect _guardedCallListFrame; // +0x240 (32B)
    CGRect _prePopInputRect; // +0x260 (32B)
    CGRect _prePopBarRect; // +0x280 (32B)
    CGRect _prePopChatBounds; // +0x2a0 (32B)
    CGAffineTransform _nativeTopTipTransform; // +0x2c0 (48B)
    CGAffineTransform _appliedTopTipTransform; // +0x2f0 (48B)
}
@property (nonatomic, weak) UIViewController *baseVC;
@property (nonatomic, weak) UIViewController *messageListVC;
@property (nonatomic, weak) UIViewController *inputVC;
@property (nonatomic, weak) id naviBarComponent;
@property (nonatomic, weak) id backComponent;
@property (nonatomic, weak) id titleNameComponent;
@property (nonatomic, weak) id titleAvatarComponent;
@property (nonatomic, weak) id voipComponent;
@property (nonatomic, weak) id chatDetailComponent;
@property (nonatomic, weak) id consecutiveComponent;
@property (nonatomic, weak) UIView *nativeStreakFlameView;
@property (nonatomic, weak) id bgComponent;
@property (nonatomic, weak) id inputBgComponent;
@property (nonatomic, strong) TKKSBackgroundView *backgroundView;
@property (nonatomic, strong) TKKSChatEditorialNavBar *editorialNavBar;
@property (nonatomic, strong) TKKSChatTelegramOverlayView *telegramOverlay;
@property (nonatomic, strong) UIView *timelineAxisLine;
@property (nonatomic, weak) UIView *nativeTopTip;
@property (nonatomic) BOOL movedTopTip;
@property (nonatomic) CGAffineTransform nativeTopTipTransform;
@property (nonatomic) CGAffineTransform appliedTopTipTransform;
@property (nonatomic, strong) NSMapTable *nativePageBackgrounds;
@property (nonatomic, strong) NSMapTable *nativePageClipping;
@property (nonatomic, strong) NSMapTable *nativePageFrames;
@property (nonatomic, strong) NSMapTable *appliedPageFrames;
@property (nonatomic, strong) NSMapTable *nativePageHidden;
@property (nonatomic, strong) NSHashTable *maskedPageChrome;
@property (nonatomic, strong) UIView *topFadeView;
@property (nonatomic, strong) CAGradientLayer *topFadeGradient;
@property (nonatomic, strong) TKKSFeatherMistView *topFeatherMist;
@property (nonatomic, strong) TKKSFeatherMistView *bottomFeatherMist;
@property (nonatomic) BOOL hasNativeSingleChatBg;
@property (nonatomic) BOOL effectiveLightBackdrop;
@property (nonatomic) double effectiveLuminance;
@property (nonatomic, weak) UIView *groupTabsBar;
@property (nonatomic) BOOL isMultiselectMode;
@property (nonatomic) BOOL isGroupChat;
@property (nonatomic, copy) NSString *cachedPeerTitle;
@property (nonatomic, strong) UIImage *cachedPeerAvatarImage;
@property (nonatomic, copy) NSString *cachedPeerAvatarURL;
@property (nonatomic) BOOL isKeyboardVisible;
@property (nonatomic) BOOL keyboardTransitioning;
@property (nonatomic) BOOL keyboardHiding;
@property (nonatomic) BOOL applyingFoldedKeyboardLayout;
@property (nonatomic) BOOL nativeTailAfterKeyboard;
@property (nonatomic, weak) UITableView *keyboardFoldedTable;
@property (nonatomic) CGSize keyboardFoldedRootSize;
@property (nonatomic) double keyboardFoldedDockTop;
@property (nonatomic) double keyboardOpenListHeight;
@property (nonatomic) double keyboardHideTravel;
@property (nonatomic) double keyboardHideDeadline;
@property (nonatomic) NSUInteger keyboardHideCurve;
@property (nonatomic) BOOL checkedKeyboardTail;
@property (nonatomic) BOOL restoreKeyboardTail;
@property (nonatomic, weak) UITableView *keyboardTailTable;
@property (nonatomic, weak) UITableView *outgoingTailTable;
@property (nonatomic) double outgoingTailDeadline;
@property (nonatomic) BOOL reconcilingOutgoingTail;
@property (nonatomic, copy) id /* block */ deferredOutgoingScroll;
@property (nonatomic) BOOL didLogDockDiag;
@property (nonatomic) BOOL didLogDockPair;
@property (nonatomic) double nativeNavTopOffset;
@property (nonatomic) double nativeTableBottomGap;
@property (nonatomic) double appliedExtraTableTop;
@property (nonatomic) double appliedExtraTableBottom;
@property (nonatomic) BOOL syncScheduled;
@property (nonatomic, strong) NSMutableDictionary *telegramRowInfo;
@property (nonatomic) BOOL telegramHeightRefreshScheduled;
@property (nonatomic) BOOL polishingInputBar;
@property (nonatomic) BOOL didShowChat;
@property (nonatomic, weak) UIView *quickActionBar;
@property (nonatomic) BOOL quickActionBarSuppressed;
@property (nonatomic) NSUInteger callMenuGeneration;
@property (nonatomic) CGRect lastNotifiedInputFrame;
@property (nonatomic) BOOL hasNotifiedInputFrame;
@property (nonatomic, strong) NSObject *callListGuardToken;
@property (nonatomic, copy) id /* block */ callListAnchor;
@property (nonatomic) CGRect guardedCallListFrame;
@property (nonatomic) CGSize guardedCallRootSize;
@property (nonatomic, strong) NSObject *popRecoveryToken;
@property (nonatomic) NSUInteger popGeneration;
@property (nonatomic, weak) id customPopContext;
@property (nonatomic, weak) UIPanGestureRecognizer *popGesture;
@property (nonatomic) BOOL observingUIKitPop;
@property (nonatomic, weak) UIView *prePopInputView;
@property (nonatomic, weak) UIView *prePopBarView;
@property (nonatomic) CGRect prePopInputRect;
@property (nonatomic) CGRect prePopBarRect;
@property (nonatomic) CGRect prePopChatBounds;
@property (nonatomic) NSInteger prePopInputType;
@property (nonatomic, copy) id /* block */ prePopListPosition;
- (id)initWithBaseVC:(id)arg1; // IMP: 0x0591d4
- (void)dealloc; // IMP: 0x059388
- (BOOL)hasLocalKeyboardFocus; // IMP: 0x059420
- (BOOL)usesNativeKeyboardLayout; // IMP: 0x059528
- (void)stopKeepingKeyboardTail; // IMP: 0x059568
- (void)keyboardTailUserDidPan:(id)arg1; // IMP: 0x0595c0
- (BOOL)followsOutgoingTailInTable:(id)arg1; // IMP: 0x0595f0
- (void)cancelOutgoingTail; // IMP: 0x059750
- (void)trackOutgoingTail; // IMP: 0x05977c
- (BOOL)isDeferringOutgoingScroll; // IMP: 0x0599bc
- (void)reconcileOutgoingTail; // IMP: 0x059a18
- (void)beginKeyboardHide:(id)arg1; // IMP: 0x059ce4
- (void)applyFoldedLayoutDuringKeyboardHideForTable:(id)arg1; // IMP: 0x059ed0
- (void)handleKeyboardNotification:(id)arg1; // IMP: 0x05a12c
- (double)telegramExtraHeightForInfo:(id)arg1; // IMP: 0x05a3b4
- (double)telegramExtraHeightForIndexPath:(id)arg1; // IMP: 0x05a4ac
- (void)noteTelegramRowAtIndexPath:(id)arg1 sender:(id)arg2 timestamp:(double)arg3 groupStart:(BOOL)arg4 groupEnd:(BOOL)arg5 normal:(BOOL)arg6 table:(id)arg7; // IMP: 0x05a554
- (void)handleConfigChanged; // IMP: 0x05aaa8
- (void)scheduleRefresh; // IMP: 0x05aad4
- (id)resolvedMessageListVC; // IMP: 0x05ab1c
- (id)resolvedInputVC; // IMP: 0x05ac78
- (id)resolvedTableView; // IMP: 0x05ae24
- (id)findNativeChatBackgroundImageViewIn:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x05af34
- (id)findNativeNaviBarViewIn:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x05b058
- (void)applyNativeNaviBarMaskState; // IMP: 0x05b1cc
- (void)layoutTopTip:(id)arg1; // IMP: 0x05b674
- (void)clearNativePageBackground:(id)arg1; // IMP: 0x05bb90
- (void)restoreNativePageAppearance; // IMP: 0x05bc90
- (void)enableFullBleedForView:(id)arg1; // IMP: 0x05c0b4
- (void)setFullBleedFrame:(CGRect)arg1 forView:(id)arg2; // IMP: 0x05c134
- (void)attachAndRefresh; // IMP: 0x05c280
- (void)layoutOverlays; // IMP: 0x05d08c
- (void)syncTimelineAxis; // IMP: 0x05e768
- (void)syncBackdropAndContrast; // IMP: 0x05ee4c
- (void)syncHeaderData; // IMP: 0x05f2b4
- (BOOL)canRecoverFoldedInput:(id)arg1 inChatView:(id)arg2; // IMP: 0x0600bc
- (id)foldedBarViewForInput:(id)arg1; // IMP: 0x060214
- (double)foldedDockTopInChatView:(id)arg1; // IMP: 0x0602b8
- (double)extraListHeightForNativeBottom:(double)arg1; // IMP: 0x06060c
- (void)captureInputBeforePop; // IMP: 0x0606a8
- (void)watchPopGesture:(id)arg1; // IMP: 0x060890
- (void)popGestureDidChange:(id)arg1; // IMP: 0x06091c
- (void)movePopView:(id)arg1 inChatView:(id)arg2 down:(double)arg3; // IMP: 0x0609d4
- (BOOL)isShowingChatAfterPop; // IMP: 0x060a58
- (void)finishPopWithToken:(id)arg1 cancelled:(BOOL)arg2; // IMP: 0x060b44
- (void)triggerNativeBack; // IMP: 0x060f08
- (BOOL)isGuardingCallList; // IMP: 0x061064
- (void)restoreCallListAnchor; // IMP: 0x061124
- (void)beginCallListGuardWithAnchor:(id /* block */)arg1; // IMP: 0x061180
- (void)triggerNativeCall; // IMP: 0x061398
- (void)triggerNativeChatDetail; // IMP: 0x0614d4
- (void)hidePushGuideBannersInView:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x061654
- (void)restorePushGuideBannersInView:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x061790
- (void)clearOpaqueInputPillWrappersIn:(id)arg1 depth:(NSInteger)arg2 dock:(id)arg3 panels:(id)arg4; // IMP: 0x061844
- (void)applyTextViewExtraLeftPadding:(double)arg1 rightPadding:(double)arg2 caretCenter:(double)arg3 textZone:(CGRect)arg4 inHost:(id)arg5 toTextViewWrapper:(id)arg6; // IMP: 0x061ab8
- (void)trackKeyboardTailInCurrentViewport; // IMP: 0x062230
- (void)releaseIdleTailForKeyboard; // IMP: 0x06238c
- (void)syncTableBottomSpacingForDock:(id)arg1 idle:(BOOL)arg2; // IMP: 0x06254c
- (void)collectVisibleBarButtonsInRoots:(id)arg1 host:(id)arg2 pillY:(double)arg3 pillH:(double)arg4 rowMaxY:(double)arg5 textView:(id)arg6 skip:(id)arg7 knownLeft:(id)arg8 knownRight:(id)arg9 outLeft:(id *)arg10 outRight:(id *)arg11; // IMP: 0x063414
- (void)polishInputBar; // IMP: 0x063d84
- (void)updateInputBarAppearance; // IMP: 0x063de0
- (void)applyContrastToInputSubtree:(id)arg1 primaryColor:(id)arg2 secondaryColor:(id)arg3 skipButton:(id)arg4 panels:(id)arg5 depth:(NSInteger)arg6; // IMP: 0x069e30
- (void)clearCellBackground:(id)arg1; // IMP: 0x06a028
- (void)restoreCellToNative:(id)arg1 container:(id)arg2; // IMP: 0x06a0e8
- (void)restoreHiddenAvatarsAndBubblesIn:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x06a1a4
- (void)inspectCellSubtree:(id)arg1 inContainer:(id)arg2 cellWidth:(double)arg3 hideAvatars:(BOOL)arg4 inheritedShiftX:(double)arg5 outBodyRect:(CGRect *)arg6 outDressRect:(CGRect *)arg7 outTailViews:(id)arg8 stickerParts:(/* anonymous struct */ void **)arg9 outAvatarSideTag:(NSInteger *)arg10 depth:(NSInteger)arg11; // IMP: 0x06a608
- (void)alignStackedChildrenIn:(id)arg1 inRoot:(id)arg2 unionMinX:(double)arg3 unionMaxX:(double)arg4 cellWidth:(double)arg5 alignRight:(BOOL)arg6 depth:(NSInteger)arg7; // IMP: 0x06ae88
- (void)saveMessageLayerForView:(id)arg1; // IMP: 0x06b334
- (void)styleBubblesAndTextIn:(id)arg1 isFromMe:(BOOL)arg2 isLight:(BOOL)arg3 cellWidth:(double)arg4 isMediaCell:(BOOL)arg5 bubbleTone:(NSInteger)arg6 depth:(NSInteger)arg7; // IMP: 0x06b5d8
- (void)hideNativeSenderNicknameLabelsIn:(id)arg1 inContainer:(id)arg2 aboveBodyY:(double)arg3 hide:(BOOL)arg4 depth:(NSInteger)arg5; // IMP: 0x06c360
- (void)applyNativeTimePillHiddenIn:(id)arg1 container:(id)arg2 cellWidth:(double)arg3 hide:(BOOL)arg4 depth:(NSInteger)arg5; // IMP: 0x06c6b4
- (void)applyNativeTimeHeadersHidden; // IMP: 0x06cc18
- (void)polishMessageCell:(id)arg1; // IMP: 0x06cd4c
- (id)baseVC; // IMP: 0x06f3d0
- (void)setBaseVC:(id)arg1; // IMP: 0x06f3e4
- (id)messageListVC; // IMP: 0x06f3e8
- (void)setMessageListVC:(id)arg1; // IMP: 0x06f3fc
- (id)inputVC; // IMP: 0x06f400
- (void)setInputVC:(id)arg1; // IMP: 0x06f414
- (id)naviBarComponent; // IMP: 0x06f418
- (void)setNaviBarComponent:(id)arg1; // IMP: 0x06f42c
- (id)backComponent; // IMP: 0x06f430
- (void)setBackComponent:(id)arg1; // IMP: 0x06f444
- (id)titleNameComponent; // IMP: 0x06f448
- (void)setTitleNameComponent:(id)arg1; // IMP: 0x06f45c
- (id)titleAvatarComponent; // IMP: 0x06f460
- (void)setTitleAvatarComponent:(id)arg1; // IMP: 0x06f474
- (id)voipComponent; // IMP: 0x06f478
- (void)setVoipComponent:(id)arg1; // IMP: 0x06f48c
- (id)chatDetailComponent; // IMP: 0x06f490
- (void)setChatDetailComponent:(id)arg1; // IMP: 0x06f4a4
- (id)consecutiveComponent; // IMP: 0x06f4a8
- (void)setConsecutiveComponent:(id)arg1; // IMP: 0x06f4bc
- (id)nativeStreakFlameView; // IMP: 0x06f4c0
- (void)setNativeStreakFlameView:(id)arg1; // IMP: 0x06f4d4
- (id)bgComponent; // IMP: 0x06f4d8
- (void)setBgComponent:(id)arg1; // IMP: 0x06f4ec
- (id)inputBgComponent; // IMP: 0x06f4f0
- (void)setInputBgComponent:(id)arg1; // IMP: 0x06f504
- (id)backgroundView; // IMP: 0x06f508
- (void)setBackgroundView:(id)arg1; // IMP: 0x06f50c
- (id)editorialNavBar; // IMP: 0x06f528
- (void)setEditorialNavBar:(id)arg1; // IMP: 0x06f52c
- (id)telegramOverlay; // IMP: 0x06f548
- (void)setTelegramOverlay:(id)arg1; // IMP: 0x06f54c
- (id)timelineAxisLine; // IMP: 0x06f568
- (void)setTimelineAxisLine:(id)arg1; // IMP: 0x06f56c
- (id)nativeTopTip; // IMP: 0x06f588
- (void)setNativeTopTip:(id)arg1; // IMP: 0x06f59c
- (BOOL)movedTopTip; // IMP: 0x06f5a0
- (void)setMovedTopTip:(BOOL)arg1; // IMP: 0x06f5a4
- (CGAffineTransform)nativeTopTipTransform; // IMP: 0x06f5a8
- (void)setNativeTopTipTransform:(CGAffineTransform)arg1; // IMP: 0x06f5b8
- (CGAffineTransform)appliedTopTipTransform; // IMP: 0x06f5cc
- (void)setAppliedTopTipTransform:(CGAffineTransform)arg1; // IMP: 0x06f5dc
- (id)nativePageBackgrounds; // IMP: 0x06f5f0
- (void)setNativePageBackgrounds:(id)arg1; // IMP: 0x06f5f4
- (id)nativePageClipping; // IMP: 0x06f610
- (void)setNativePageClipping:(id)arg1; // IMP: 0x06f614
- (id)nativePageFrames; // IMP: 0x06f630
- (void)setNativePageFrames:(id)arg1; // IMP: 0x06f634
- (id)appliedPageFrames; // IMP: 0x06f650
- (void)setAppliedPageFrames:(id)arg1; // IMP: 0x06f654
- (id)nativePageHidden; // IMP: 0x06f670
- (void)setNativePageHidden:(id)arg1; // IMP: 0x06f674
- (id)maskedPageChrome; // IMP: 0x06f690
- (void)setMaskedPageChrome:(id)arg1; // IMP: 0x06f694
- (id)topFadeView; // IMP: 0x06f6b0
- (void)setTopFadeView:(id)arg1; // IMP: 0x06f6b4
- (id)topFadeGradient; // IMP: 0x06f6d0
- (void)setTopFadeGradient:(id)arg1; // IMP: 0x06f6d4
- (id)topFeatherMist; // IMP: 0x06f6f0
- (void)setTopFeatherMist:(id)arg1; // IMP: 0x06f6f4
- (id)bottomFeatherMist; // IMP: 0x06f710
- (void)setBottomFeatherMist:(id)arg1; // IMP: 0x06f714
- (BOOL)hasNativeSingleChatBg; // IMP: 0x06f730
- (void)setHasNativeSingleChatBg:(BOOL)arg1; // IMP: 0x06f734
- (BOOL)effectiveLightBackdrop; // IMP: 0x06f738
- (void)setEffectiveLightBackdrop:(BOOL)arg1; // IMP: 0x06f73c
- (double)effectiveLuminance; // IMP: 0x06f740
- (void)setEffectiveLuminance:(double)arg1; // IMP: 0x06f744
- (id)groupTabsBar; // IMP: 0x06f748
- (void)setGroupTabsBar:(id)arg1; // IMP: 0x06f75c
- (BOOL)isMultiselectMode; // IMP: 0x06f760
- (void)setIsMultiselectMode:(BOOL)arg1; // IMP: 0x06f764
- (BOOL)isGroupChat; // IMP: 0x06f768
- (void)setIsGroupChat:(BOOL)arg1; // IMP: 0x06f76c
- (id)cachedPeerTitle; // IMP: 0x06f770
- (void)setCachedPeerTitle:(id)arg1; // IMP: 0x06f774
- (id)cachedPeerAvatarImage; // IMP: 0x06f778
- (void)setCachedPeerAvatarImage:(id)arg1; // IMP: 0x06f77c
- (id)cachedPeerAvatarURL; // IMP: 0x06f798
- (void)setCachedPeerAvatarURL:(id)arg1; // IMP: 0x06f79c
- (BOOL)isKeyboardVisible; // IMP: 0x06f7a4
- (void)setIsKeyboardVisible:(BOOL)arg1; // IMP: 0x06f7a8
- (BOOL)keyboardTransitioning; // IMP: 0x06f7ac
- (void)setKeyboardTransitioning:(BOOL)arg1; // IMP: 0x06f7b0
- (BOOL)keyboardHiding; // IMP: 0x06f7b4
- (void)setKeyboardHiding:(BOOL)arg1; // IMP: 0x06f7b8
- (BOOL)applyingFoldedKeyboardLayout; // IMP: 0x06f7bc
- (void)setApplyingFoldedKeyboardLayout:(BOOL)arg1; // IMP: 0x06f7c0
- (BOOL)nativeTailAfterKeyboard; // IMP: 0x06f7c4
- (void)setNativeTailAfterKeyboard:(BOOL)arg1; // IMP: 0x06f7c8
- (id)keyboardFoldedTable; // IMP: 0x06f7cc
- (void)setKeyboardFoldedTable:(id)arg1; // IMP: 0x06f7e4
- (CGSize)keyboardFoldedRootSize; // IMP: 0x06f7f0
- (void)setKeyboardFoldedRootSize:(CGSize)arg1; // IMP: 0x06f7fc
- (double)keyboardFoldedDockTop; // IMP: 0x06f808
- (void)setKeyboardFoldedDockTop:(double)arg1; // IMP: 0x06f80c
- (double)keyboardOpenListHeight; // IMP: 0x06f810
- (void)setKeyboardOpenListHeight:(double)arg1; // IMP: 0x06f818
- (double)keyboardHideTravel; // IMP: 0x06f820
- (void)setKeyboardHideTravel:(double)arg1; // IMP: 0x06f824
- (double)keyboardHideDeadline; // IMP: 0x06f828
- (void)setKeyboardHideDeadline:(double)arg1; // IMP: 0x06f830
- (NSUInteger)keyboardHideCurve; // IMP: 0x06f838
- (void)setKeyboardHideCurve:(NSUInteger)arg1; // IMP: 0x06f83c
- (BOOL)checkedKeyboardTail; // IMP: 0x06f844
- (void)setCheckedKeyboardTail:(BOOL)arg1; // IMP: 0x06f848
- (BOOL)restoreKeyboardTail; // IMP: 0x06f84c
- (void)setRestoreKeyboardTail:(BOOL)arg1; // IMP: 0x06f850
- (id)keyboardTailTable; // IMP: 0x06f854
- (void)setKeyboardTailTable:(id)arg1; // IMP: 0x06f86c
- (id)outgoingTailTable; // IMP: 0x06f878
- (void)setOutgoingTailTable:(id)arg1; // IMP: 0x06f890
- (double)outgoingTailDeadline; // IMP: 0x06f89c
- (void)setOutgoingTailDeadline:(double)arg1; // IMP: 0x06f8a4
- (BOOL)reconcilingOutgoingTail; // IMP: 0x06f8ac
- (void)setReconcilingOutgoingTail:(BOOL)arg1; // IMP: 0x06f8b0
- (id /* block */)deferredOutgoingScroll; // IMP: 0x06f8b4
- (void)setDeferredOutgoingScroll:(id /* block */)arg1; // IMP: 0x06f8bc
- (BOOL)didLogDockDiag; // IMP: 0x06f8c4
- (void)setDidLogDockDiag:(BOOL)arg1; // IMP: 0x06f8c8
- (BOOL)didLogDockPair; // IMP: 0x06f8cc
- (void)setDidLogDockPair:(BOOL)arg1; // IMP: 0x06f8d0
- (double)nativeNavTopOffset; // IMP: 0x06f8d4
- (void)setNativeNavTopOffset:(double)arg1; // IMP: 0x06f8dc
- (double)nativeTableBottomGap; // IMP: 0x06f8e4
- (void)setNativeTableBottomGap:(double)arg1; // IMP: 0x06f8ec
- (double)appliedExtraTableTop; // IMP: 0x06f8f4
- (void)setAppliedExtraTableTop:(double)arg1; // IMP: 0x06f8fc
- (double)appliedExtraTableBottom; // IMP: 0x06f904
- (void)setAppliedExtraTableBottom:(double)arg1; // IMP: 0x06f90c
- (BOOL)syncScheduled; // IMP: 0x06f914
- (void)setSyncScheduled:(BOOL)arg1; // IMP: 0x06f918
- (id)telegramRowInfo; // IMP: 0x06f91c
- (void)setTelegramRowInfo:(id)arg1; // IMP: 0x06f920
- (BOOL)telegramHeightRefreshScheduled; // IMP: 0x06f940
- (void)setTelegramHeightRefreshScheduled:(BOOL)arg1; // IMP: 0x06f948
- (BOOL)polishingInputBar; // IMP: 0x06f950
- (void)setPolishingInputBar:(BOOL)arg1; // IMP: 0x06f958
- (BOOL)didShowChat; // IMP: 0x06f960
- (void)setDidShowChat:(BOOL)arg1; // IMP: 0x06f968
- (id)quickActionBar; // IMP: 0x06f970
- (void)setQuickActionBar:(id)arg1; // IMP: 0x06f988
- (BOOL)quickActionBarSuppressed; // IMP: 0x06f98c
- (void)setQuickActionBarSuppressed:(BOOL)arg1; // IMP: 0x06f994
- (NSUInteger)callMenuGeneration; // IMP: 0x06f99c
- (void)setCallMenuGeneration:(NSUInteger)arg1; // IMP: 0x06f9a0
- (CGRect)lastNotifiedInputFrame; // IMP: 0x06f9a8
- (void)setLastNotifiedInputFrame:(CGRect)arg1; // IMP: 0x06f9bc
- (BOOL)hasNotifiedInputFrame; // IMP: 0x06f9d0
- (void)setHasNotifiedInputFrame:(BOOL)arg1; // IMP: 0x06f9d8
- (id)callListGuardToken; // IMP: 0x06f9e0
- (void)setCallListGuardToken:(id)arg1; // IMP: 0x06f9e4
- (id /* block */)callListAnchor; // IMP: 0x06fa04
- (void)setCallListAnchor:(id /* block */)arg1; // IMP: 0x06fa08
- (CGRect)guardedCallListFrame; // IMP: 0x06fa10
- (void)setGuardedCallListFrame:(CGRect)arg1; // IMP: 0x06fa24
- (CGSize)guardedCallRootSize; // IMP: 0x06fa38
- (void)setGuardedCallRootSize:(CGSize)arg1; // IMP: 0x06fa44
- (id)popRecoveryToken; // IMP: 0x06fa50
- (void)setPopRecoveryToken:(id)arg1; // IMP: 0x06fa58
- (NSUInteger)popGeneration; // IMP: 0x06fa78
- (void)setPopGeneration:(NSUInteger)arg1; // IMP: 0x06fa80
- (id)customPopContext; // IMP: 0x06fa88
- (void)setCustomPopContext:(id)arg1; // IMP: 0x06faa0
- (id)popGesture; // IMP: 0x06faac
- (void)setPopGesture:(id)arg1; // IMP: 0x06fac4
- (BOOL)observingUIKitPop; // IMP: 0x06fad0
- (void)setObservingUIKitPop:(BOOL)arg1; // IMP: 0x06fad8
- (id)prePopInputView; // IMP: 0x06fae0
- (void)setPrePopInputView:(id)arg1; // IMP: 0x06faf8
- (id)prePopBarView; // IMP: 0x06fb04
- (void)setPrePopBarView:(id)arg1; // IMP: 0x06fb1c
- (CGRect)prePopInputRect; // IMP: 0x06fb28
- (void)setPrePopInputRect:(CGRect)arg1; // IMP: 0x06fb2c
- (CGRect)prePopBarRect; // IMP: 0x06fb30
- (void)setPrePopBarRect:(CGRect)arg1; // IMP: 0x06fb34
- (CGRect)prePopChatBounds; // IMP: 0x06fb38
- (void)setPrePopChatBounds:(CGRect)arg1; // IMP: 0x06fb4c
- (NSInteger)prePopInputType; // IMP: 0x06fb60
- (void)setPrePopInputType:(NSInteger)arg1; // IMP: 0x06fb68
- (id /* block */)prePopListPosition; // IMP: 0x06fb70
- (void)setPrePopListPosition:(id /* block */)arg1; // IMP: 0x06fb78
@end

// Binary Class Addr: 0x880ae8 | Module: TKKS/Core | Size: 64 bytes
@interface TKKSGroupTabsAppearance : NSObject {
@public
    BOOL _lightBackdrop; // +0x8 (1B)
    TKKSGlassCardView *_glass; // +0x10 (8B)
    UIView *_selectionFill; // +0x18 (8B)
    NSMapTable *_nativeBackgrounds; // +0x20 (8B)
    NSMapTable *_nativeTextColors; // +0x28 (8B)
    NSMapTable *_appliedTextColors; // +0x30 (8B)
    UICollectionViewCell *_selectedCell; // +0x38 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *glass;
@property (nonatomic, strong) UIView *selectionFill;
@property (nonatomic, strong) NSMapTable *nativeBackgrounds;
@property (nonatomic, strong) NSMapTable *nativeTextColors;
@property (nonatomic, strong) NSMapTable *appliedTextColors;
@property (nonatomic, weak) UICollectionViewCell *selectedCell;
@property (nonatomic) BOOL lightBackdrop;
- (id)glass; // IMP: 0x074ac4
- (void)setGlass:(id)arg1; // IMP: 0x074ac8
- (id)selectionFill; // IMP: 0x074ae4
- (void)setSelectionFill:(id)arg1; // IMP: 0x074ae8
- (id)nativeBackgrounds; // IMP: 0x074b04
- (void)setNativeBackgrounds:(id)arg1; // IMP: 0x074b08
- (id)nativeTextColors; // IMP: 0x074b24
- (void)setNativeTextColors:(id)arg1; // IMP: 0x074b28
- (id)appliedTextColors; // IMP: 0x074b44
- (void)setAppliedTextColors:(id)arg1; // IMP: 0x074b48
- (id)selectedCell; // IMP: 0x074b64
- (void)setSelectedCell:(id)arg1; // IMP: 0x074b78
- (BOOL)lightBackdrop; // IMP: 0x074b7c
- (void)setLightBackdrop:(BOOL)arg1; // IMP: 0x074b80
@end

// Binary Class Addr: 0x880b38 | Module: TKKS/ChatAndMessage | Size: 8 bytes
@interface TKKSChatHook : NSObject {
@public
}
+ (void)refreshAllActiveChatControllers; // IMP: 0x075b84
+ (void)installHooks; // IMP: 0x075bac
+ (void)hookGroupChatTabs; // IMP: 0x075bfc
+ (void)hookCallMenuCancellation; // IMP: 0x075d00
+ (void)hookTopMessageTips; // IMP: 0x075d9c
+ (void)hookChatBaseVC; // IMP: 0x075eac
+ (void)hookMessageListVC; // IMP: 0x076350
+ (void)hookNaviBarComponents; // IMP: 0x0769c4
+ (void)hookBackgroundComponent; // IMP: 0x077150
+ (void)hookMessageBaseCell; // IMP: 0x07725c
+ (void)hookInputBarAndPurify; // IMP: 0x077644
@end

// Binary Class Addr: 0x880b60 | Module: TKKS/Core | Size: 64 bytes
@interface TKKSCommentWallpaper : NSObject {
@public
    UIViewController *_controller; // +0x8 (8B)
    UIImageView *_imageView; // +0x10 (8B)
    NSMapTable *_nativeColors; // +0x18 (8B)
    NSUInteger _revision; // +0x20 (8B)
    NSInteger _appliedBlurPercent; // +0x28 (8B)
    UIImage *_rawImage; // +0x30 (8B)
    UIImage *_renderedImage; // +0x38 (8B)
}
@property (nonatomic, weak) UIViewController *controller;
@property (nonatomic, strong) UIImageView *imageView;
@property (nonatomic, strong) NSMapTable *nativeColors;
@property (nonatomic) NSUInteger revision;
@property (nonatomic) NSInteger appliedBlurPercent;
@property (nonatomic, strong) UIImage *rawImage;
@property (nonatomic, strong) UIImage *renderedImage;
- (id)init; // IMP: 0x07e298
- (void)dealloc; // IMP: 0x07e324
- (void)clearBackgroundOfView:(id)arg1; // IMP: 0x07e374
- (void)clearCoversInView:(id)arg1 panel:(id)arg2 depth:(NSUInteger)arg3; // IMP: 0x07e47c
- (void)clearSiblingInputBarBackdropForPanel:(id)arg1; // IMP: 0x07e74c
- (void)restoreColorsOutsidePanel:(id)arg1; // IMP: 0x07ea10
- (void)refresh; // IMP: 0x07eb74
- (id)controller; // IMP: 0x07f2d4
- (void)setController:(id)arg1; // IMP: 0x07f2e8
- (id)imageView; // IMP: 0x07f2ec
- (void)setImageView:(id)arg1; // IMP: 0x07f2f0
- (id)nativeColors; // IMP: 0x07f30c
- (void)setNativeColors:(id)arg1; // IMP: 0x07f310
- (NSUInteger)revision; // IMP: 0x07f32c
- (void)setRevision:(NSUInteger)arg1; // IMP: 0x07f330
- (NSInteger)appliedBlurPercent; // IMP: 0x07f334
- (void)setAppliedBlurPercent:(NSInteger)arg1; // IMP: 0x07f338
- (id)rawImage; // IMP: 0x07f33c
- (void)setRawImage:(id)arg1; // IMP: 0x07f340
- (id)renderedImage; // IMP: 0x07f35c
- (void)setRenderedImage:(id)arg1; // IMP: 0x07f360
@end

// Binary Class Addr: 0x880bb0 | Module: TKKS/Core | Size: 8 bytes
@interface TKKSCommentWallpaperHook : NSObject {
@public
}
+ (void)installHooks; // IMP: 0x07f54c
@end

// Binary Class Addr: 0x880c00 | Module: TKKS/Core | Size: 96 bytes
@interface TKKSFeedHeight : NSObject {
@public
    BOOL _adjusted; // +0x8 (1B)
    BOOL _player; // +0x9 (1B)
    UIView *_view; // +0x10 (8B)
    UIView *_parent; // +0x18 (8B)
    CGRect _nativeFrame; // +0x20 (32B)
    CGRect _appliedFrame; // +0x40 (32B)
}
@property (nonatomic, weak) UIView *view;
@property (nonatomic, weak) UIView *parent;
@property (nonatomic) CGRect nativeFrame;
@property (nonatomic) CGRect appliedFrame;
@property (nonatomic) BOOL adjusted;
@property (nonatomic) BOOL player;
- (id)init; // IMP: 0x07fa20
- (void)changed:(id)arg1; // IMP: 0x07fa74
- (void)update; // IMP: 0x07fa78
- (id)view; // IMP: 0x07ff14
- (void)setView:(id)arg1; // IMP: 0x07ff28
- (id)parent; // IMP: 0x07ff2c
- (void)setParent:(id)arg1; // IMP: 0x07ff40
- (CGRect)nativeFrame; // IMP: 0x07ff44
- (void)setNativeFrame:(CGRect)arg1; // IMP: 0x07ff48
- (CGRect)appliedFrame; // IMP: 0x07ff4c
- (void)setAppliedFrame:(CGRect)arg1; // IMP: 0x07ff58
- (BOOL)adjusted; // IMP: 0x07ff64
- (void)setAdjusted:(BOOL)arg1; // IMP: 0x07ff68
- (BOOL)player; // IMP: 0x07ff6c
- (void)setPlayer:(BOOL)arg1; // IMP: 0x07ff70
@end

// Binary Class Addr: 0x880c78 | Module: TKKS/Core | Size: 136 bytes
@interface TKKSHomeNativePresentation : NSObject {
@public
    BOOL _nativeInteraction; // +0x8 (1B)
    BOOL _nativeAccessibilityHidden; // +0x9 (1B)
    BOOL _moved; // +0xa (1B)
    UIView *_view; // +0x10 (8B)
    CALayer *_cover; // +0x18 (8B)
    CALayer *_nativeMask; // +0x20 (8B)
    CGAffineTransform _nativeTransform; // +0x28 (48B)
    CGAffineTransform _appliedTransform; // +0x58 (48B)
}
@property (nonatomic, weak) UIView *view;
@property (nonatomic, strong) CALayer *cover;
@property (nonatomic, strong) CALayer *nativeMask;
@property (nonatomic) BOOL nativeInteraction;
@property (nonatomic) BOOL nativeAccessibilityHidden;
@property (nonatomic) BOOL moved;
@property (nonatomic) CGAffineTransform nativeTransform;
@property (nonatomic) CGAffineTransform appliedTransform;
- (void)hideContents; // IMP: 0x07ff98
- (void)moveBy:(CGPoint)arg1; // IMP: 0x0800e8
- (void)setVerticalOffset:(double)arg1; // IMP: 0x0801f8
- (void)setRightTransformWithBaseLiftY:(double)arg1 userX:(double)arg2 userY:(double)arg3 userScale:(double)arg4; // IMP: 0x0802cc
- (void)restorePosition; // IMP: 0x0804a8
- (void)restore; // IMP: 0x08055c
- (id)view; // IMP: 0x080660
- (void)setView:(id)arg1; // IMP: 0x080674
- (id)cover; // IMP: 0x080678
- (void)setCover:(id)arg1; // IMP: 0x08067c
- (id)nativeMask; // IMP: 0x080698
- (void)setNativeMask:(id)arg1; // IMP: 0x08069c
- (BOOL)nativeInteraction; // IMP: 0x0806b8
- (void)setNativeInteraction:(BOOL)arg1; // IMP: 0x0806bc
- (BOOL)nativeAccessibilityHidden; // IMP: 0x0806c0
- (void)setNativeAccessibilityHidden:(BOOL)arg1; // IMP: 0x0806c4
- (BOOL)moved; // IMP: 0x0806c8
- (void)setMoved:(BOOL)arg1; // IMP: 0x0806cc
- (CGAffineTransform)nativeTransform; // IMP: 0x0806d0
- (void)setNativeTransform:(CGAffineTransform)arg1; // IMP: 0x0806e4
- (CGAffineTransform)appliedTransform; // IMP: 0x0806fc
- (void)setAppliedTransform:(CGAffineTransform)arg1; // IMP: 0x080710
@end

// Binary Class Addr: 0x880ca0 | Module: TKKS/Core | Size: 8 bytes
@interface TKKSHomeChannelWheel : UIScrollView {
@public
}
- (BOOL)touchesShouldCancelInContentView:(id)arg1; // IMP: 0x0807d0
@end

// Binary Class Addr: 0x880cf0 | Module: TKKS/Core | Size: 272 bytes
@interface TKKSHomeTopState : NSObject <UIGestureRecognizerDelegate, UIScrollViewDelegate> {
@public
    BOOL _lightChannelChrome; // +0x8 (1B)
    BOOL _menuClosing; // +0x9 (1B)
    BOOL _channelPullActive; // +0xa (1B)
    BOOL _channelScrollArmed; // +0xb (1B)
    BOOL _committingChannel; // +0xc (1B)
    BOOL _updatePending; // +0xd (1B)
    UIView *_bar; // +0x10 (8B)
    UIViewController *_owner; // +0x18 (8B)
    TKKSHomeNativePresentation *_channelPresentation; // +0x20 (8B)
    TKKSHomeNativePresentation *_searchPresentation; // +0x28 (8B)
    TKKSHomeNativePresentation *_searchTextPresentation; // +0x30 (8B)
    TKKSHomeNativePresentation *_searchBackgroundPresentation; // +0x38 (8B)
    TKKSHomeNativePresentation *_menuPresentation; // +0x40 (8B)
    TKKSHomeNativePresentation *_hiddenSearch; // +0x48 (8B)
    TKKSHomeNativePresentation *_hiddenMenu; // +0x50 (8B)
    TKKSGlassCardView *_channelPlate; // +0x58 (8B)
    TKKSGlassCardView *_searchPlate; // +0x60 (8B)
    TKKSGlassCardView *_menuPlate; // +0x68 (8B)
    UIButton *_channelButton; // +0x70 (8B)
    UILabel *_channelLabel; // +0x78 (8B)
    UIImageView *_channelArrow; // +0x80 (8B)
    UIPanGestureRecognizer *_channelDrag; // +0x88 (8B)
    UIView *_channelModelView; // +0x90 (8B)
    NSString *_lastChannelTitle; // +0x98 (8B)
    UIView *_searchControl; // +0xa0 (8B)
    UIView *_menuControl; // +0xa8 (8B)
    UIControl *_channelMenu; // +0xb0 (8B)
    TKKSGlassCardView *_channelMenuPlate; // +0xb8 (8B)
    UIScrollView *_channelScroll; // +0xc0 (8B)
    TKKSGlassCardView *_channelSelection; // +0xc8 (8B)
    NSArray *_channelRows; // +0xd0 (8B)
    NSInteger _highlightedMenuIndex; // +0xd8 (8B)
    UIView *_menuSource; // +0xe0 (8B)
    NSArray *_menuItems; // +0xe8 (8B)
    NSArray *_menuIdentifiers; // +0xf0 (8B)
    NSArray *_recordedChannelItems; // +0xf8 (8B)
    UIPanGestureRecognizer *_shortChannelDrag; // +0x100 (8B)
    NSUInteger _reportedParts; // +0x108 (8B)
}
@property (nonatomic, weak) UIView *bar;
@property (nonatomic, weak) UIViewController *owner;
@property (nonatomic, strong) TKKSHomeNativePresentation *channelPresentation;
@property (nonatomic, strong) TKKSHomeNativePresentation *searchPresentation;
@property (nonatomic, strong) TKKSHomeNativePresentation *searchTextPresentation;
@property (nonatomic, strong) TKKSHomeNativePresentation *searchBackgroundPresentation;
@property (nonatomic, strong) TKKSHomeNativePresentation *menuPresentation;
@property (nonatomic, strong) TKKSHomeNativePresentation *hiddenSearch;
@property (nonatomic, strong) TKKSHomeNativePresentation *hiddenMenu;
@property (nonatomic, strong) TKKSGlassCardView *channelPlate;
@property (nonatomic, strong) TKKSGlassCardView *searchPlate;
@property (nonatomic, strong) TKKSGlassCardView *menuPlate;
@property (nonatomic, strong) UIButton *channelButton;
@property (nonatomic, strong) UILabel *channelLabel;
@property (nonatomic, strong) UIImageView *channelArrow;
@property (nonatomic, strong) UIPanGestureRecognizer *channelDrag;
@property (nonatomic, weak) UIView *channelModelView;
@property (nonatomic, copy) NSString *lastChannelTitle;
@property (nonatomic, weak) UIView *searchControl;
@property (nonatomic, weak) UIView *menuControl;
@property (nonatomic, strong) UIControl *channelMenu;
@property (nonatomic, strong) TKKSGlassCardView *channelMenuPlate;
@property (nonatomic, strong) UIScrollView *channelScroll;
@property (nonatomic, strong) TKKSGlassCardView *channelSelection;
@property (nonatomic) BOOL lightChannelChrome;
@property (nonatomic, copy) NSArray *channelRows;
@property (nonatomic) NSInteger highlightedMenuIndex;
@property (nonatomic) BOOL menuClosing;
@property (nonatomic, weak) UIView *menuSource;
@property (nonatomic, copy) NSArray *menuItems;
@property (nonatomic, copy) NSArray *menuIdentifiers;
@property (nonatomic, copy) NSArray *recordedChannelItems;
@property (nonatomic, strong) UIPanGestureRecognizer *shortChannelDrag;
@property (nonatomic) BOOL channelPullActive;
@property (nonatomic) BOOL channelScrollArmed;
@property (nonatomic) BOOL committingChannel;
@property (nonatomic) BOOL updatePending;
@property (nonatomic) NSUInteger reportedParts;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)init; // IMP: 0x080824
- (void)dealloc; // IMP: 0x0808d8
- (void)restoreGlassTop; // IMP: 0x080918
- (void)syncTop; // IMP: 0x080a3c
- (void)scheduleTopUpdate; // IMP: 0x080c74
- (id)hitControlAt:(CGPoint)arg1 event:(id)arg2; // IMP: 0x080cc8
- (void)openChannels; // IMP: 0x080e4c
- (void)showChannelMenu; // IMP: 0x080e8c
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x081798
- (void)panChannels:(id)arg1; // IMP: 0x0818d8
- (void)drawChannelWheelAtPosition:(double)arg1 offset:(double)arg2; // IMP: 0x081b2c
- (void)scrollViewDidScroll:(id)arg1; // IMP: 0x081d94
- (void)scrollViewWillBeginDragging:(id)arg1; // IMP: 0x081e8c
- (void)scrollViewWillEndDragging:(id)arg1 withVelocity:(CGPoint)arg2 targetContentOffset:(CGPoint *)arg3; // IMP: 0x081f08
- (void)finishChannelScroll:(id)arg1 decelerating:(BOOL)arg2; // IMP: 0x081fdc
- (void)scrollViewDidEndDragging:(id)arg1 willDecelerate:(BOOL)arg2; // IMP: 0x082110
- (void)scrollViewDidEndDecelerating:(id)arg1; // IMP: 0x082114
- (void)setHighlightedChannel:(NSInteger)arg1 animated:(BOOL)arg2 completion:(id /* block */)arg3; // IMP: 0x082148
- (void)layoutChannelMenu; // IMP: 0x0822f8
- (void)selectChannel:(id)arg1; // IMP: 0x0828c8
- (void)dismissChannelMenu; // IMP: 0x082a9c
- (void)dismissChannelMenuWithCompletion:(id /* block */)arg1; // IMP: 0x082aa4
- (void)closeChannels; // IMP: 0x082bac
- (id)bar; // IMP: 0x082c7c
- (void)setBar:(id)arg1; // IMP: 0x082c90
- (id)owner; // IMP: 0x082c94
- (void)setOwner:(id)arg1; // IMP: 0x082ca8
- (id)channelPresentation; // IMP: 0x082cac
- (void)setChannelPresentation:(id)arg1; // IMP: 0x082cb0
- (id)searchPresentation; // IMP: 0x082ccc
- (void)setSearchPresentation:(id)arg1; // IMP: 0x082cd0
- (id)searchTextPresentation; // IMP: 0x082cec
- (void)setSearchTextPresentation:(id)arg1; // IMP: 0x082cf0
- (id)searchBackgroundPresentation; // IMP: 0x082d0c
- (void)setSearchBackgroundPresentation:(id)arg1; // IMP: 0x082d10
- (id)menuPresentation; // IMP: 0x082d2c
- (void)setMenuPresentation:(id)arg1; // IMP: 0x082d30
- (id)hiddenSearch; // IMP: 0x082d4c
- (void)setHiddenSearch:(id)arg1; // IMP: 0x082d50
- (id)hiddenMenu; // IMP: 0x082d6c
- (void)setHiddenMenu:(id)arg1; // IMP: 0x082d70
- (id)channelPlate; // IMP: 0x082d8c
- (void)setChannelPlate:(id)arg1; // IMP: 0x082d90
- (id)searchPlate; // IMP: 0x082dac
- (void)setSearchPlate:(id)arg1; // IMP: 0x082db0
- (id)menuPlate; // IMP: 0x082dcc
- (void)setMenuPlate:(id)arg1; // IMP: 0x082dd0
- (id)channelButton; // IMP: 0x082dec
- (void)setChannelButton:(id)arg1; // IMP: 0x082df0
- (id)channelLabel; // IMP: 0x082e0c
- (void)setChannelLabel:(id)arg1; // IMP: 0x082e10
- (id)channelArrow; // IMP: 0x082e2c
- (void)setChannelArrow:(id)arg1; // IMP: 0x082e30
- (id)channelDrag; // IMP: 0x082e4c
- (void)setChannelDrag:(id)arg1; // IMP: 0x082e50
- (id)channelModelView; // IMP: 0x082e6c
- (void)setChannelModelView:(id)arg1; // IMP: 0x082e80
- (id)lastChannelTitle; // IMP: 0x082e84
- (void)setLastChannelTitle:(id)arg1; // IMP: 0x082e88
- (id)searchControl; // IMP: 0x082e8c
- (void)setSearchControl:(id)arg1; // IMP: 0x082ea0
- (id)menuControl; // IMP: 0x082ea4
- (void)setMenuControl:(id)arg1; // IMP: 0x082eb8
- (id)channelMenu; // IMP: 0x082ebc
- (void)setChannelMenu:(id)arg1; // IMP: 0x082ec0
- (id)channelMenuPlate; // IMP: 0x082edc
- (void)setChannelMenuPlate:(id)arg1; // IMP: 0x082ee0
- (id)channelScroll; // IMP: 0x082efc
- (void)setChannelScroll:(id)arg1; // IMP: 0x082f00
- (id)channelSelection; // IMP: 0x082f1c
- (void)setChannelSelection:(id)arg1; // IMP: 0x082f20
- (BOOL)lightChannelChrome; // IMP: 0x082f3c
- (void)setLightChannelChrome:(BOOL)arg1; // IMP: 0x082f40
- (id)channelRows; // IMP: 0x082f44
- (void)setChannelRows:(id)arg1; // IMP: 0x082f48
- (NSInteger)highlightedMenuIndex; // IMP: 0x082f4c
- (void)setHighlightedMenuIndex:(NSInteger)arg1; // IMP: 0x082f50
- (BOOL)menuClosing; // IMP: 0x082f54
- (void)setMenuClosing:(BOOL)arg1; // IMP: 0x082f58
- (id)menuSource; // IMP: 0x082f5c
- (void)setMenuSource:(id)arg1; // IMP: 0x082f70
- (id)menuItems; // IMP: 0x082f74
- (void)setMenuItems:(id)arg1; // IMP: 0x082f78
- (id)menuIdentifiers; // IMP: 0x082f80
- (void)setMenuIdentifiers:(id)arg1; // IMP: 0x082f84
- (id)recordedChannelItems; // IMP: 0x082f8c
- (void)setRecordedChannelItems:(id)arg1; // IMP: 0x082f90
- (id)shortChannelDrag; // IMP: 0x082f98
- (void)setShortChannelDrag:(id)arg1; // IMP: 0x082f9c
- (BOOL)channelPullActive; // IMP: 0x082fb8
- (void)setChannelPullActive:(BOOL)arg1; // IMP: 0x082fbc
- (BOOL)channelScrollArmed; // IMP: 0x082fc0
- (void)setChannelScrollArmed:(BOOL)arg1; // IMP: 0x082fc4
- (BOOL)committingChannel; // IMP: 0x082fc8
- (void)setCommittingChannel:(BOOL)arg1; // IMP: 0x082fcc
- (BOOL)updatePending; // IMP: 0x082fd0
- (void)setUpdatePending:(BOOL)arg1; // IMP: 0x082fd4
- (NSUInteger)reportedParts; // IMP: 0x082fd8
- (void)setReportedParts:(NSUInteger)arg1; // IMP: 0x082fdc
@end

// Binary Class Addr: 0x880d68 | Module: TKKS/Core | Size: 8 bytes
@interface TKKSHomeRailGlyphView : UIImageView {
@public
}
@end

// Binary Class Addr: 0x880db8 | Module: TKKS/Core | Size: 40 bytes
@interface TKKSHomeRailIcon : NSObject {
@public
    UIImageView *_replacement; // +0x8 (8B)
    UIView *_maskedImage; // +0x10 (8B)
    CALayer *_sourceMask; // +0x18 (8B)
    CALayer *_cover; // +0x20 (8B)
}
@property (nonatomic, strong) UIImageView *replacement;
@property (nonatomic, weak) UIView *maskedImage;
@property (nonatomic, strong) CALayer *sourceMask;
@property (nonatomic, strong) CALayer *cover;
- (void)restoreGlyph; // IMP: 0x083938
- (void)clearIcon; // IMP: 0x083a28
- (void)replaceGlyph:(id)arg1 inRail:(id)arg2 withImage:(id)arg3 tint:(id)arg4; // IMP: 0x083a5c
- (id)replacement; // IMP: 0x083e4c
- (void)setReplacement:(id)arg1; // IMP: 0x083e50
- (id)maskedImage; // IMP: 0x083e6c
- (void)setMaskedImage:(id)arg1; // IMP: 0x083e80
- (id)sourceMask; // IMP: 0x083e84
- (void)setSourceMask:(id)arg1; // IMP: 0x083e88
- (id)cover; // IMP: 0x083ea4
- (void)setCover:(id)arg1; // IMP: 0x083ea8
@end

// Binary Class Addr: 0x880de0 | Module: TKKS/Core | Size: 288 bytes
@interface TKKSHomeRailState : NSObject <UIGestureRecognizerDelegate> {
@public
    BOOL _perItemRelayoutPending; // +0x8 (1B)
    BOOL _platesSuppressed; // +0x9 (1B)
    BOOL _bootstrapPending; // +0xa (1B)
    BOOL _railPlatesHidden; // +0xb (1B)
    BOOL _favoriteManualActive; // +0xc (1B)
    BOOL _collapsingRail; // +0xd (1B)
    BOOL _expanded; // +0xe (1B)
    BOOL _leaving; // +0xf (1B)
    UIViewController *_controller; // +0x10 (8B)
    UIViewController *_detailHost; // +0x18 (8B)
    NSInteger _surface; // +0x20 (8B)
    TKKSHomeNativePresentation *_presentation; // +0x28 (8B)
    UIButton *_handle; // +0x30 (8B)
    TKKSGlassCardView *_actionPlate; // +0x38 (8B)
    NSMutableDictionary *_elementPlates; // +0x40 (8B)
    CADisplayLink *_visibilityLink; // +0x48 (8B)
    UIView *_visibilityView; // +0x50 (8B)
    double _hiddenSince; // +0x58 (8B)
    NSMutableDictionary *_railIcons; // +0x60 (8B)
    NSMutableDictionary *_railActiveStates; // +0x68 (8B)
    NSMutableDictionary *_railInactiveStreak; // +0x70 (8B)
    NSInteger _healTickCounter; // +0x78 (8B)
    NSInteger _perItemRetryCount; // +0x80 (8B)
    NSInteger _bootstrapRetryCount; // +0x88 (8B)
    double _bootstrapDeadline; // +0x90 (8B)
    double _lastRailMeasure; // +0x98 (8B)
    double _plateHiddenSince; // +0xa0 (8B)
    NSInteger _railShowStreak; // +0xa8 (8B)
    NSInteger _styleTickCounter; // +0xb0 (8B)
    UITapGestureRecognizer *_interactionTap; // +0xb8 (8B)
    NSUInteger _collapseGeneration; // +0xc0 (8B)
    NSString *_videoID; // +0xc8 (8B)
    CGRect _lastRightFrame; // +0xd0 (32B)
    CGAffineTransform _lastRightTransform; // +0xf0 (48B)
}
@property (nonatomic, weak) UIViewController *controller;
@property (nonatomic, weak) UIViewController *detailHost;
@property (nonatomic) NSInteger surface;
@property (nonatomic, strong) TKKSHomeNativePresentation *presentation;
@property (nonatomic, strong) UIButton *handle;
@property (nonatomic, strong) TKKSGlassCardView *actionPlate;
@property (nonatomic, strong) NSMutableDictionary *elementPlates;
@property (nonatomic) BOOL perItemRelayoutPending;
@property (nonatomic, strong) CADisplayLink *visibilityLink;
@property (nonatomic, weak) UIView *visibilityView;
@property (nonatomic) BOOL platesSuppressed;
@property (nonatomic) double hiddenSince;
@property (nonatomic, strong) NSMutableDictionary *railIcons;
@property (nonatomic, strong) NSMutableDictionary *railActiveStates;
@property (nonatomic, strong) NSMutableDictionary *railInactiveStreak;
@property (nonatomic) NSInteger healTickCounter;
@property (nonatomic) NSInteger perItemRetryCount;
@property (nonatomic) NSInteger bootstrapRetryCount;
@property (nonatomic) BOOL bootstrapPending;
@property (nonatomic) double bootstrapDeadline;
@property (nonatomic) double lastRailMeasure;
@property (nonatomic) double plateHiddenSince;
@property (nonatomic) NSInteger railShowStreak;
@property (nonatomic) BOOL railPlatesHidden;
@property (nonatomic) BOOL favoriteManualActive;
@property (nonatomic) NSInteger styleTickCounter;
@property (nonatomic) BOOL collapsingRail;
@property (nonatomic, strong) UITapGestureRecognizer *interactionTap;
@property (nonatomic) BOOL expanded;
@property (nonatomic) BOOL leaving;
@property (nonatomic) CGAffineTransform lastRightTransform;
@property (nonatomic) CGRect lastRightFrame;
@property (nonatomic) NSUInteger collapseGeneration;
@property (nonatomic, copy) NSString *videoID;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)init; // IMP: 0x0842a4
- (void)handleAdjustHUDStateChanged; // IMP: 0x08445c
- (void)syncRailLive; // IMP: 0x08453c
- (void)dealloc; // IMP: 0x0846a4
- (void)cancelRailCollapse; // IMP: 0x084700
- (void)suspendRailDecorations; // IMP: 0x0847f4
- (void)resetRail; // IMP: 0x084830
- (void)railStackDidLayout; // IMP: 0x084a3c
- (void)installHandleInView:(id)arg1; // IMP: 0x084cf4
- (id)railPlates; // IMP: 0x084f50
- (void)hideRailPlates; // IMP: 0x0850dc
- (void)stopVisibilityTracking; // IMP: 0x085198
- (void)startVisibilityTracking:(id)arg1; // IMP: 0x0851d4
- (void)refreshRailIcons; // IMP: 0x0852a0
- (void)tickRailVisibility; // IMP: 0x085384
- (void)layoutPerItemPlatesBehind:(id)arg1 host:(id)arg2 container:(id)arg3; // IMP: 0x085848
- (void)layoutAvatarAndMusicPlatesBehind:(id)arg1 host:(id)arg2; // IMP: 0x086988
- (void)layoutRailPlatesBehind:(id)arg1; // IMP: 0x0870a0
- (BOOL)railIconActiveForKey:(id)arg1 model:(id)arg2 view:(id)arg3 glyph:(id)arg4; // IMP: 0x087eb4
- (void)styleRailIcons:(id)arg1 model:(id)arg2; // IMP: 0x088630
- (void)attachFavoriteTapOnView:(id)arg1; // IMP: 0x08936c
- (void)favoriteButtonTapped:(id)arg1; // IMP: 0x0893f4
- (void)scheduleBootstrapRetry; // IMP: 0x089444
- (void)syncRail; // IMP: 0x0894e0
- (void)syncRailForReveal:(BOOL)arg1; // IMP: 0x0894e8
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x089c88
- (id)animatedRailItemsInContainer:(id)arg1; // IMP: 0x089c8c
- (void)animateRailBurstExpand; // IMP: 0x089e44
- (void)expandRail; // IMP: 0x08a3a4
- (void)collapseRail; // IMP: 0x08a45c
- (void)extendExpansion; // IMP: 0x08ab3c
- (id)controller; // IMP: 0x08ab44
- (void)setController:(id)arg1; // IMP: 0x08ab58
- (id)detailHost; // IMP: 0x08ab5c
- (void)setDetailHost:(id)arg1; // IMP: 0x08ab70
- (NSInteger)surface; // IMP: 0x08ab74
- (void)setSurface:(NSInteger)arg1; // IMP: 0x08ab78
- (id)presentation; // IMP: 0x08ab7c
- (void)setPresentation:(id)arg1; // IMP: 0x08ab80
- (id)handle; // IMP: 0x08ab9c
- (void)setHandle:(id)arg1; // IMP: 0x08aba0
- (id)actionPlate; // IMP: 0x08abbc
- (void)setActionPlate:(id)arg1; // IMP: 0x08abc0
- (id)elementPlates; // IMP: 0x08abdc
- (void)setElementPlates:(id)arg1; // IMP: 0x08abe0
- (BOOL)perItemRelayoutPending; // IMP: 0x08abfc
- (void)setPerItemRelayoutPending:(BOOL)arg1; // IMP: 0x08ac00
- (id)visibilityLink; // IMP: 0x08ac04
- (void)setVisibilityLink:(id)arg1; // IMP: 0x08ac08
- (id)visibilityView; // IMP: 0x08ac24
- (void)setVisibilityView:(id)arg1; // IMP: 0x08ac38
- (BOOL)platesSuppressed; // IMP: 0x08ac3c
- (void)setPlatesSuppressed:(BOOL)arg1; // IMP: 0x08ac40
- (double)hiddenSince; // IMP: 0x08ac44
- (void)setHiddenSince:(double)arg1; // IMP: 0x08ac48
- (id)railIcons; // IMP: 0x08ac4c
- (void)setRailIcons:(id)arg1; // IMP: 0x08ac50
- (id)railActiveStates; // IMP: 0x08ac6c
- (void)setRailActiveStates:(id)arg1; // IMP: 0x08ac70
- (id)railInactiveStreak; // IMP: 0x08ac8c
- (void)setRailInactiveStreak:(id)arg1; // IMP: 0x08ac90
- (NSInteger)healTickCounter; // IMP: 0x08acac
- (void)setHealTickCounter:(NSInteger)arg1; // IMP: 0x08acb0
- (NSInteger)perItemRetryCount; // IMP: 0x08acb4
- (void)setPerItemRetryCount:(NSInteger)arg1; // IMP: 0x08acb8
- (NSInteger)bootstrapRetryCount; // IMP: 0x08acbc
- (void)setBootstrapRetryCount:(NSInteger)arg1; // IMP: 0x08acc0
- (BOOL)bootstrapPending; // IMP: 0x08acc4
- (void)setBootstrapPending:(BOOL)arg1; // IMP: 0x08acc8
- (double)bootstrapDeadline; // IMP: 0x08accc
- (void)setBootstrapDeadline:(double)arg1; // IMP: 0x08acd0
- (double)lastRailMeasure; // IMP: 0x08acd4
- (void)setLastRailMeasure:(double)arg1; // IMP: 0x08acdc
- (double)plateHiddenSince; // IMP: 0x08ace4
- (void)setPlateHiddenSince:(double)arg1; // IMP: 0x08ace8
- (NSInteger)railShowStreak; // IMP: 0x08acec
- (void)setRailShowStreak:(NSInteger)arg1; // IMP: 0x08acf0
- (BOOL)railPlatesHidden; // IMP: 0x08acf4
- (void)setRailPlatesHidden:(BOOL)arg1; // IMP: 0x08acf8
- (BOOL)favoriteManualActive; // IMP: 0x08acfc
- (void)setFavoriteManualActive:(BOOL)arg1; // IMP: 0x08ad00
- (NSInteger)styleTickCounter; // IMP: 0x08ad04
- (void)setStyleTickCounter:(NSInteger)arg1; // IMP: 0x08ad08
- (BOOL)collapsingRail; // IMP: 0x08ad0c
- (void)setCollapsingRail:(BOOL)arg1; // IMP: 0x08ad10
- (id)interactionTap; // IMP: 0x08ad14
- (void)setInteractionTap:(id)arg1; // IMP: 0x08ad18
- (BOOL)expanded; // IMP: 0x08ad34
- (void)setExpanded:(BOOL)arg1; // IMP: 0x08ad38
- (BOOL)leaving; // IMP: 0x08ad3c
- (void)setLeaving:(BOOL)arg1; // IMP: 0x08ad40
- (CGAffineTransform)lastRightTransform; // IMP: 0x08ad44
- (void)setLastRightTransform:(CGAffineTransform)arg1; // IMP: 0x08ad54
- (CGRect)lastRightFrame; // IMP: 0x08ad68
- (void)setLastRightFrame:(CGRect)arg1; // IMP: 0x08ad74
- (NSUInteger)collapseGeneration; // IMP: 0x08ad80
- (void)setCollapseGeneration:(NSUInteger)arg1; // IMP: 0x08ad84
- (id)videoID; // IMP: 0x08ad88
- (void)setVideoID:(id)arg1; // IMP: 0x08ad8c
@end

// Binary Class Addr: 0x880e30 | Module: TKKS/Core | Size: 104 bytes
@interface TKKSTrackBinding : NSObject {
@public
    BOOL _scheduled; // +0x8 (1B)
    BOOL _receivedTick; // +0x9 (1B)
    BOOL _busy; // +0xa (1B)
    UIViewController *_page; // +0x10 (8B)
    UIView *_container; // +0x18 (8B)
    UIView *_slider; // +0x20 (8B)
    id _core; // +0x28 (8B)
    TKKSHomeNativePresentation *_placement; // +0x30 (8B)
    UILabel *_left; // +0x38 (8B)
    UILabel *_right; // +0x40 (8B)
    NSInteger _elapsed; // +0x48 (8B)
    NSInteger _duration; // +0x50 (8B)
    NSString *_clockItemID; // +0x58 (8B)
    id _clockModel; // +0x60 (8B)
}
@property (nonatomic, weak) UIViewController *page;
@property (nonatomic) BOOL scheduled;
@property (nonatomic, weak) UIView *container;
@property (nonatomic, weak) UIView *slider;
@property (nonatomic, weak) id core;
@property (nonatomic, strong) TKKSHomeNativePresentation *placement;
@property (nonatomic, strong) UILabel *left;
@property (nonatomic, strong) UILabel *right;
@property (nonatomic) NSInteger elapsed;
@property (nonatomic) NSInteger duration;
@property (nonatomic, copy) NSString *clockItemID;
@property (nonatomic, weak) id clockModel;
@property (nonatomic) BOOL receivedTick;
@property (nonatomic) BOOL busy;
- (id)newReadout; // IMP: 0x08f280
- (void)receiveTime:(NSInteger)arg1 total:(double)arg2; // IMP: 0x08f38c
- (void)prepareClock; // IMP: 0x08f390
- (void)drawTime; // IMP: 0x08f394
- (void)scheduleSync; // IMP: 0x08f414
- (void)sync; // IMP: 0x08f49c
- (void)dealloc; // IMP: 0x08fb38
- (id)page; // IMP: 0x08fb6c
- (void)setPage:(id)arg1; // IMP: 0x08fb80
- (BOOL)scheduled; // IMP: 0x08fb84
- (void)setScheduled:(BOOL)arg1; // IMP: 0x08fb88
- (id)container; // IMP: 0x08fb8c
- (void)setContainer:(id)arg1; // IMP: 0x08fba0
- (id)slider; // IMP: 0x08fba4
- (void)setSlider:(id)arg1; // IMP: 0x08fbb8
- (id)core; // IMP: 0x08fbbc
- (void)setCore:(id)arg1; // IMP: 0x08fbd0
- (id)placement; // IMP: 0x08fbd4
- (void)setPlacement:(id)arg1; // IMP: 0x08fbd8
- (id)left; // IMP: 0x08fbf4
- (void)setLeft:(id)arg1; // IMP: 0x08fbf8
- (id)right; // IMP: 0x08fc14
- (void)setRight:(id)arg1; // IMP: 0x08fc18
- (NSInteger)elapsed; // IMP: 0x08fc34
- (void)setElapsed:(NSInteger)arg1; // IMP: 0x08fc38
- (NSInteger)duration; // IMP: 0x08fc3c
- (void)setDuration:(NSInteger)arg1; // IMP: 0x08fc40
- (id)clockItemID; // IMP: 0x08fc44
- (void)setClockItemID:(id)arg1; // IMP: 0x08fc48
- (id)clockModel; // IMP: 0x08fc4c
- (void)setClockModel:(id)arg1; // IMP: 0x08fc60
- (BOOL)receivedTick; // IMP: 0x08fc64
- (void)setReceivedTick:(BOOL)arg1; // IMP: 0x08fc68
- (BOOL)busy; // IMP: 0x08fc6c
- (void)setBusy:(BOOL)arg1; // IMP: 0x08fc70
@end

// Binary Class Addr: 0x880ea8 | Module: TKKS/Core | Size: 32 bytes
@interface TKKSProgressUnderlay : NSObject {
@public
    UIView *_view; // +0x8 (8B)
    CALayer *_mask; // +0x10 (8B)
    CALayer *_original; // +0x18 (8B)
}
@property (nonatomic, weak) UIView *view;
@property (nonatomic, strong) CALayer *mask;
@property (nonatomic, strong) CALayer *original;
- (void)refresh; // IMP: 0x08fde0
- (id)view; // IMP: 0x090054
- (void)setView:(id)arg1; // IMP: 0x090068
- (id)mask; // IMP: 0x09006c
- (void)setMask:(id)arg1; // IMP: 0x090070
- (id)original; // IMP: 0x09008c
- (void)setOriginal:(id)arg1; // IMP: 0x090090
@end

// Binary Class Addr: 0x880ed0 | Module: TKKS/Core | Size: 48 bytes
@interface TKKSFeedOffsets : NSObject {
@public
    BOOL _applying; // +0x8 (1B)
    UIViewController *_controller; // +0x10 (8B)
    NSMapTable *_placements; // +0x18 (8B)
    NSInteger _videoOffset; // +0x20 (8B)
    double _lastRightBaseShift; // +0x28 (8B)
}
@property (nonatomic, weak) UIViewController *controller;
@property (nonatomic, strong) NSMapTable *placements;
@property (nonatomic) NSInteger videoOffset;
@property (nonatomic) double lastRightBaseShift;
@property (nonatomic) BOOL applying;
- (id)init; // IMP: 0x08ce4c
- (void)dealloc; // IMP: 0x08cef4
- (void)applyLiveRightStack; // IMP: 0x08cf34
- (double)nativeBottom:(id)arg1 inRoot:(id)arg2; // IMP: 0x08d0f8
- (void)apply; // IMP: 0x08d208
- (void)updateRows; // IMP: 0x08d248
- (id)controller; // IMP: 0x08ed44
- (void)setController:(id)arg1; // IMP: 0x08ed58
- (id)placements; // IMP: 0x08ed5c
- (void)setPlacements:(id)arg1; // IMP: 0x08ed60
- (NSInteger)videoOffset; // IMP: 0x08ed7c
- (void)setVideoOffset:(NSInteger)arg1; // IMP: 0x08ed80
- (double)lastRightBaseShift; // IMP: 0x08ed84
- (void)setLastRightBaseShift:(double)arg1; // IMP: 0x08ed88
- (BOOL)applying; // IMP: 0x08ed8c
- (void)setApplying:(BOOL)arg1; // IMP: 0x08ed90
@end

// Binary Class Addr: 0x880f48 | Module: TKKS/Core | Size: 8 bytes
@interface TKKSHomeHook : NSObject {
@public
}
+ (BOOL)openCommentPreviewInWindow:(id)arg1; // IMP: 0x0900cc
+ (void)installHooks; // IMP: 0x09017c
@end

// Binary Class Addr: 0x880f98 | Module: TKKS/Core | Size: 72 bytes
@interface TKKSStreakSnapshot : NSObject {
@public
    BOOL _dimmed; // +0x8 (1B)
    NSInteger _days; // +0x10 (8B)
    NSString *_text; // +0x18 (8B)
    NSString *_iconURL; // +0x20 (8B)
    UIImage *_iconImage; // +0x28 (8B)
    UIColor *_textColor; // +0x30 (8B)
    NSString *_level; // +0x38 (8B)
    NSInteger _nativeState; // +0x40 (8B)
}
@property (nonatomic) NSInteger days;
@property (nonatomic, copy) NSString *text;
@property (nonatomic, copy) NSString *iconURL;
@property (nonatomic, strong) UIImage *iconImage;
@property (nonatomic, strong) UIColor *textColor;
@property (nonatomic, copy) NSString *level;
@property (nonatomic) BOOL dimmed;
@property (nonatomic) NSInteger nativeState;
- (NSInteger)days; // IMP: 0x0913c8
- (void)setDays:(NSInteger)arg1; // IMP: 0x0913cc
- (id)text; // IMP: 0x0913d0
- (void)setText:(id)arg1; // IMP: 0x0913d4
- (id)iconURL; // IMP: 0x0913d8
- (void)setIconURL:(id)arg1; // IMP: 0x0913dc
- (id)iconImage; // IMP: 0x0913e0
- (void)setIconImage:(id)arg1; // IMP: 0x0913e4
- (id)textColor; // IMP: 0x091400
- (void)setTextColor:(id)arg1; // IMP: 0x091404
- (id)level; // IMP: 0x091420
- (void)setLevel:(id)arg1; // IMP: 0x091424
- (BOOL)dimmed; // IMP: 0x091428
- (void)setDimmed:(BOOL)arg1; // IMP: 0x09142c
- (NSInteger)nativeState; // IMP: 0x091430
- (void)setNativeState:(NSInteger)arg1; // IMP: 0x091434
@end

// Binary Class Addr: 0x880fc0 | Module: TKKS/ChatAndMessage | Size: 520 bytes
@interface TKKSMessageCoordinator : NSObject <TKKSMessageOverlayDelegate> {
@public
    BOOL _syncScheduled; // +0x8 (1B)
    BOOL _skylightSyncScheduled; // +0x9 (1B)
    BOOL _hasRequestedLoadMore; // +0xa (1B)
    BOOL _deepLoadAllManualMode; // +0xb (1B)
    BOOL _autoPrefetchCompletedOnce; // +0xc (1B)
    BOOL _confirmedEmptyChatList; // +0xd (1B)
    BOOL _nativeSkylightMounted; // +0xe (1B)
    BOOL _nativeSkylightRestoring; // +0xf (1B)
    BOOL _nativeSkylightOrigTranslatesMask; // +0x10 (1B)
    BOOL _nativeSkylightWasTableHeader; // +0x11 (1B)
    BOOL _nativeSkylightHasSavedOffset; // +0x12 (1B)
    BOOL _nativeSkylightAllowRefresh; // +0x13 (1B)
    UIViewController *_messageTabVC; // +0x18 (8B)
    UIViewController *_chatListVC; // +0x20 (8B)
    id _skylightDataComponent; // +0x28 (8B)
    id _skylightViewComponent; // +0x30 (8B)
    id _skylightInteractComponent; // +0x38 (8B)
    id _skylightMomentComponent; // +0x40 (8B)
    id _interactComponent; // +0x48 (8B)
    id _plusButtonComponent; // +0x50 (8B)
    id _searchComponent; // +0x58 (8B)
    id _searchButtonComponent; // +0x60 (8B)
    id _sideBarComponent; // +0x68 (8B)
    TKKSChatItem *_cachedInteractChatItem; // +0x70 (8B)
    TKKSMessageOverlayView *_overlayView; // +0x78 (8B)
    NSDateFormatter *_todayFormatter; // +0x80 (8B)
    NSDateFormatter *_dayFormatter; // +0x88 (8B)
    NSTimer *_dailyRecoveryTimer; // +0x90 (8B)
    NSUInteger _dailyRecoveryAttempt; // +0x98 (8B)
    NSArray *_pendingDailyOwners; // +0xa0 (8B)
    double _dailyReductionTime; // +0xa8 (8B)
    NSUInteger _dailySnapshotGeneration; // +0xb0 (8B)
    NSTimer *_storyExpiryTimer; // +0xb8 (8B)
    NSString *_lastDailyTapID; // +0xc0 (8B)
    UILabel *_dailySyncNotice; // +0xc8 (8B)
    double _lastDailyTapTime; // +0xd0 (8B)
    NSInteger _autoLoadMoreSteps; // +0xd8 (8B)
    NSUInteger _lastLoadMoreChatCount; // +0xe0 (8B)
    NSInteger _lastLoadMoreNativeRows; // +0xe8 (8B)
    NSInteger _stagnantLoadMoreRounds; // +0xf0 (8B)
    double _lastAutoPrefetchStart; // +0xf8 (8B)
    double _lastPrefetchFinishedAt; // +0x100 (8B)
    NSString *_activeLoginUID; // +0x108 (8B)
    NSMutableDictionary *_accumulatedChatsById; // +0x110 (8B)
    NSMutableArray *_accumulatedChatOrder; // +0x118 (8B)
    NSMutableDictionary *_readMarkers; // +0x120 (8B)
    NSString *_readMarkersLoadedUID; // +0x128 (8B)
    NSHashTable *_changedUnreadModels; // +0x130 (8B)
    NSString *_lastChatSnapshotSignature; // +0x138 (8B)
    NSString *_lastOrbitSnapshotSignature; // +0x140 (8B)
    NSString *_lastDailySnapshotSignature; // +0x148 (8B)
    NSUInteger _pendingEmptySyncGeneration; // +0x150 (8B)
    UIImage *_cachedStatusShortcutIcon; // +0x158 (8B)
    UIImage *_cachedDailyShortcutIcon; // +0x160 (8B)
    NSMutableDictionary *_streakCacheBySessionId; // +0x168 (8B)
    UIView *_nativeSkylightView; // +0x170 (8B)
    UICollectionView *_nativeSkylightCollectionView; // +0x178 (8B)
    double _nativeSkylightNaturalHeight; // +0x180 (8B)
    NSUInteger _nativeSkylightOrigAutoresizing; // +0x188 (8B)
    UIColor *_nativeSkylightOrigBgColor; // +0x190 (8B)
    UITableView *_nativeSkylightOrigTable; // +0x198 (8B)
    UIView *_nativeSkylightOrigSuperview; // +0x1a0 (8B)
    UIView *_nativeSkylightHeaderPlaceholder; // +0x1a8 (8B)
    NSMutableArray *_nativeSkylightPausedConstraints; // +0x1b0 (8B)
    NSString *_lastSkylightStyleStamp; // +0x1b8 (8B)
    double _lastNativeSkylightRefreshReq; // +0x1c0 (8B)
    double _nativeSkylightSavedOffsetX; // +0x1c8 (8B)
    double _nativeSkylightLockUntil; // +0x1d0 (8B)
    CGPoint _savedNativeTableOffset; // +0x1d8 (16B)
    CGRect _nativeSkylightOrigFrame; // +0x1e8 (32B)
}
@property (nonatomic, weak) UIViewController *messageTabVC;
@property (nonatomic, weak) UIViewController *chatListVC;
@property (nonatomic, weak) id skylightDataComponent;
@property (nonatomic, weak) id skylightViewComponent;
@property (nonatomic, weak) id skylightInteractComponent;
@property (nonatomic, weak) id skylightMomentComponent;
@property (nonatomic, weak) id interactComponent;
@property (nonatomic, weak) id plusButtonComponent;
@property (nonatomic, weak) id searchComponent;
@property (nonatomic, weak) id searchButtonComponent;
@property (nonatomic, weak) id sideBarComponent;
@property (nonatomic, strong) TKKSChatItem *cachedInteractChatItem;
@property (nonatomic, strong) TKKSMessageOverlayView *overlayView;
@property (nonatomic, strong) NSDateFormatter *todayFormatter;
@property (nonatomic, strong) NSDateFormatter *dayFormatter;
@property (nonatomic) BOOL syncScheduled;
@property (nonatomic) BOOL skylightSyncScheduled;
@property (nonatomic, strong) NSTimer *dailyRecoveryTimer;
@property (nonatomic) NSUInteger dailyRecoveryAttempt;
@property (nonatomic, copy) NSArray *pendingDailyOwners;
@property (nonatomic) double dailyReductionTime;
@property (nonatomic) NSUInteger dailySnapshotGeneration;
@property (nonatomic, strong) NSTimer *storyExpiryTimer;
@property (nonatomic, copy) NSString *lastDailyTapID;
@property (nonatomic, weak) UILabel *dailySyncNotice;
@property (nonatomic) double lastDailyTapTime;
@property (nonatomic) BOOL hasRequestedLoadMore;
@property (nonatomic) NSInteger autoLoadMoreSteps;
@property (nonatomic) NSUInteger lastLoadMoreChatCount;
@property (nonatomic) NSInteger lastLoadMoreNativeRows;
@property (nonatomic) NSInteger stagnantLoadMoreRounds;
@property (nonatomic) BOOL deepLoadAllManualMode;
@property (nonatomic) BOOL autoPrefetchCompletedOnce;
@property (nonatomic) double lastAutoPrefetchStart;
@property (nonatomic) double lastPrefetchFinishedAt;
@property (nonatomic, copy) NSString *activeLoginUID;
@property (nonatomic) CGPoint savedNativeTableOffset;
@property (nonatomic, strong) NSMutableDictionary *accumulatedChatsById;
@property (nonatomic, strong) NSMutableArray *accumulatedChatOrder;
@property (nonatomic, strong) NSMutableDictionary *readMarkers;
@property (nonatomic, copy) NSString *readMarkersLoadedUID;
@property (nonatomic, strong) NSHashTable *changedUnreadModels;
@property (nonatomic, copy) NSString *lastChatSnapshotSignature;
@property (nonatomic, copy) NSString *lastOrbitSnapshotSignature;
@property (nonatomic, copy) NSString *lastDailySnapshotSignature;
@property (nonatomic) NSUInteger pendingEmptySyncGeneration;
@property (nonatomic) BOOL confirmedEmptyChatList;
@property (nonatomic, strong) UIImage *cachedStatusShortcutIcon;
@property (nonatomic, strong) UIImage *cachedDailyShortcutIcon;
@property (nonatomic, strong) NSMutableDictionary *streakCacheBySessionId;
@property (nonatomic, weak) UIView *nativeSkylightView;
@property (nonatomic, weak) UICollectionView *nativeSkylightCollectionView;
@property (nonatomic) BOOL nativeSkylightMounted;
@property (nonatomic) BOOL nativeSkylightRestoring;
@property (nonatomic) double nativeSkylightNaturalHeight;
@property (nonatomic) CGRect nativeSkylightOrigFrame;
@property (nonatomic) BOOL nativeSkylightOrigTranslatesMask;
@property (nonatomic) NSUInteger nativeSkylightOrigAutoresizing;
@property (nonatomic, strong) UIColor *nativeSkylightOrigBgColor;
@property (nonatomic) BOOL nativeSkylightWasTableHeader;
@property (nonatomic, weak) UITableView *nativeSkylightOrigTable;
@property (nonatomic, weak) UIView *nativeSkylightOrigSuperview;
@property (nonatomic, strong) UIView *nativeSkylightHeaderPlaceholder;
@property (nonatomic, strong) NSMutableArray *nativeSkylightPausedConstraints;
@property (nonatomic, copy) NSString *lastSkylightStyleStamp;
@property (nonatomic) double lastNativeSkylightRefreshReq;
@property (nonatomic) double nativeSkylightSavedOffsetX;
@property (nonatomic) BOOL nativeSkylightHasSavedOffset;
@property (nonatomic) BOOL nativeSkylightAllowRefresh;
@property (nonatomic) double nativeSkylightLockUntil;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (id)shared; // IMP: 0x0a7998
- (id)init; // IMP: 0x091460
- (void)saveNativeSkylightOffsetIfNeeded; // IMP: 0x09167c
- (void)restoreNativeSkylightOffsetIfNeeded; // IMP: 0x0916c8
- (BOOL)isManagedNativeSkylightCollectionView:(id)arg1; // IMP: 0x091760
- (BOOL)shouldBlockProgrammaticSkylightScroll:(id)arg1 targetOffset:(CGPoint)arg2; // IMP: 0x0917b0
- (BOOL)shouldSuppressNativeSkylightAutoRefresh:(id)arg1; // IMP: 0x091880
- (void)messageAppWillResignActive:(id)arg1; // IMP: 0x0918f0
- (void)messageAppBecameActive:(id)arg1; // IMP: 0x0918f4
- (void)refreshExternalDaily; // IMP: 0x0919e4
- (void)handleRequestLoadAllFriends; // IMP: 0x091b28
- (void)resumePrefetchOnAppearIfNeeded:(id)arg1; // IMP: 0x091b54
- (void)handleConfigChanged; // IMP: 0x091c48
- (id)loadCachedAvatarsForKey:(id)arg1; // IMP: 0x091c74
- (void)saveCachedAvatars:(id)arg1 forKey:(id)arg2; // IMP: 0x092104
- (void)attachOverlayIfPossible; // IMP: 0x092504
- (void)scheduleSyncChatListFromVC:(id)arg1; // IMP: 0x092554
- (id)collectPaginationHoldersForVC:(id)arg1 tableView:(id)arg2; // IMP: 0x0925c4
- (id)nativeTableViewForVC:(id)arg1; // IMP: 0x092930
- (NSInteger)nativeTableTotalRows:(id)arg1; // IMP: 0x092a50
- (BOOL)nativeHasMoreChatsForVC:(id)arg1; // IMP: 0x092aa4
- (BOOL)triggerSingleNativePaginationForVC:(id)arg1; // IMP: 0x092bfc
- (void)triggerNativeLoadMoreIfNeeded:(id)arg1; // IMP: 0x09339c
- (void)syncChatListFromVC:(id)arg1; // IMP: 0x0936a4
- (BOOL)isInteractNoticeChatItem:(id)arg1; // IMP: 0x094d30
- (void)refreshInteractEntryBadgeFromChats:(id)arg1; // IMP: 0x094e7c
- (void)buildOrbitAvatarsFromChats:(id)arg1; // IMP: 0x09515c
- (id)latestMessageKeyForItem:(id)arg1; // IMP: 0x095948
- (id)readMarkersDefaultsKey; // IMP: 0x095af8
- (void)ensureReadMarkersLoaded; // IMP: 0x095b84
- (void)saveReadMarkers; // IMP: 0x095da8
- (void)recordReadMarkerForItem:(id)arg1; // IMP: 0x095edc
- (void)recordDisplayedConversation:(id)arg1; // IMP: 0x096160
- (void)reconcileDisplayedChat:(id)arg1; // IMP: 0x096224
- (void)updateUnreadForItem:(id)arg1 fromModel:(id)arg2 debugLog:(id *)arg3; // IMP: 0x0963c4
- (id)convertChatModel:(id)arg1 index:(NSUInteger)arg2 debugLog:(id *)arg3; // IMP: 0x0965a0
- (void)recordStreakFromTagComponent:(id)arg1 viewConfig:(id)arg2 manager:(id)arg3; // IMP: 0x096fa4
- (id)nativeStreakIconForLevel:(id)arg1; // IMP: 0x09762c
- (id)didRenewLegacyStreakForConversation:(id)arg1 peerUser:(id)arg2; // IMP: 0x0976cc
- (id)populateStreakForModel:(id)arg1 conversation:(id)arg2 peerUser:(id)arg3 intoItem:(id)arg4 nativeState:(NSInteger *)arg5; // IMP: 0x0977cc
- (id)extractAvatarURLFromModel:(id)arg1; // IMP: 0x0983e0
- (id)urlStringFromAWEURLModel:(id)arg1; // IMP: 0x098504
- (void)scheduleSyncSkylight; // IMP: 0x098658
- (id)defaultStatusShortcutIcon; // IMP: 0x0986f8
- (BOOL)wantNativeSkylightHosted; // IMP: 0x098764
- (BOOL)isNativeSkylightScrolling; // IMP: 0x098840
- (NSInteger)nativeSkylightItemCount; // IMP: 0x0988b8
- (void)scanForNativeSkylightView; // IMP: 0x098a0c
- (void)styleHostedSkylightCell:(id)arg1 force:(BOOL)arg2; // IMP: 0x098cd8
- (void)enforceMountedSkylightCollectionViewBounds:(id)arg1; // IMP: 0x099490
- (void)styleMountedNativeSkylightView:(id)arg1; // IMP: 0x099930
- (void)mountNativeSkylightViewIfNeeded; // IMP: 0x099cd8
- (void)unmountNativeSkylightViewAndRestore; // IMP: 0x09a1e0
- (void)syncNativeSkylightMountState; // IMP: 0x09a520
- (void)handleNativeSkylightView:(id)arg1; // IMP: 0x09a578
- (void)nativeSkylightViewDidMoveToSuperview:(id)arg1; // IMP: 0x09a674
- (CGRect)adjustedFrameForNativeSkylightView:(id)arg1 proposed:(CGRect)arg2; // IMP: 0x09a788
- (BOOL)shouldKeepNativeSkylightVisible:(id)arg1; // IMP: 0x09a874
- (void)layoutMountedNativeSkylightView:(id)arg1; // IMP: 0x09a8e0
- (void)overlayDidUpdateDailyCardVisibility; // IMP: 0x09aa28
- (id)resolveSkylightCollectionView; // IMP: 0x09aa2c
- (id)resolveSkylightDataSourceForCollectionView:(id)arg1; // IMP: 0x09af18
- (id)dailyMomentController; // IMP: 0x09b078
- (void)readStoryStateForItem:(id)arg1; // IMP: 0x09b13c
- (void)scheduleDailyRecovery; // IMP: 0x09b7e8
- (void)resetDailyRecovery; // IMP: 0x09b8a8
- (BOOL)syncSkylightFromComponent:(id)arg1; // IMP: 0x09b8ec
- (BOOL)syncSkylightFromComponent:(id)arg1 currentItems:(id *)arg2; // IMP: 0x09b8f4
- (id)resolveEditableChatItem:(id)arg1 controller:(id)arg2 indexPath:(id *)arg3; // IMP: 0x09eda4
- (void)overlayDidLongPressChatItem:(id)arg1 anchor:(id)arg2 point:(CGPoint)arg3; // IMP: 0x09f068
- (id)nativeSwipeActionsForChatItem:(id)arg1 indexPath:(id *)arg2; // IMP: 0x09f178
- (BOOL)invokeNativeSwipeAction:(id)arg1 indexPath:(id)arg2; // IMP: 0x09f264
- (BOOL)performChatSwipeWithTitle:(id)arg1 item:(id)arg2; // IMP: 0x09f2f4
- (id)overlaySwipeActionsForChatItem:(id)arg1; // IMP: 0x09f77c
- (BOOL)openURLWithAWERouter:(id)arg1; // IMP: 0x09f9a4
- (void)overlayDidSelectChatItem:(id)arg1; // IMP: 0x09fa24
- (void)overlayDidSelectSkylightAvatar:(id)arg1; // IMP: 0x0a0314
- (id)nativeSkylightIndexPathForItem:(id)arg1 collectionView:(id *)arg2; // IMP: 0x0a04d4
- (id)tkks_currentOpenSignature; // IMP: 0x0a08d4
- (BOOL)dailyStoryStillMatches:(id)arg1; // IMP: 0x0a0b84
- (BOOL)tkks_selectNativeSkylightItem:(id)arg1; // IMP: 0x0a0ca4
- (BOOL)openDailyStoryForSkylightItem:(id)arg1; // IMP: 0x0a1674
- (BOOL)openPrivateChatForSkylightItem:(id)arg1; // IMP: 0x0a194c
- (void)resyncDailyAfterMiss; // IMP: 0x0a233c
- (void)overlayDidSelectDailySkylightItem:(id)arg1; // IMP: 0x0a2530
- (BOOL)openDailyCamera; // IMP: 0x0a2f54
- (BOOL)tryNativeDailyShortcut:(id)arg1; // IMP: 0x0a2f60
- (void)overlayDidTapPickNamedImage:(id)arg1; // IMP: 0x0a33a8
- (void)overlayDidTapEditCoupleName:(BOOL)arg1; // IMP: 0x0a3404
- (void)overlayDidTapEditCoupleInfo; // IMP: 0x0a3460
- (void)overlayDidTapEditCountdown; // IMP: 0x0a34b4
- (void)overlayDidRequestBoardCardEditor:(NSInteger)arg1; // IMP: 0x0a3508
- (void)overlayDidRequestRefresh; // IMP: 0x0a3564
- (void)overlayDidTapOpenSettings; // IMP: 0x0a36f8
- (void)overlayDidTapEditTitleSubtitle; // IMP: 0x0a3748
- (void)overlayDidTapEditQuote; // IMP: 0x0a379c
- (void)overlayDidTapMenuButton; // IMP: 0x0a37f0
- (void)overlayDidTapInteractButton; // IMP: 0x0a3860
- (void)overlayDidTapSearchButton; // IMP: 0x0a3a20
- (void)overlayDidTapPlusButton; // IMP: 0x0a3ba8
- (void)overlayDidUpdateStatusBarStyle; // IMP: 0x0a3c44
- (id)messageTabVC; // IMP: 0x0a3c7c
- (void)setMessageTabVC:(id)arg1; // IMP: 0x0a3c90
- (id)chatListVC; // IMP: 0x0a3c94
- (void)setChatListVC:(id)arg1; // IMP: 0x0a3ca8
- (id)skylightDataComponent; // IMP: 0x0a3cac
- (void)setSkylightDataComponent:(id)arg1; // IMP: 0x0a3cc0
- (id)skylightViewComponent; // IMP: 0x0a3cc4
- (void)setSkylightViewComponent:(id)arg1; // IMP: 0x0a3cd8
- (id)skylightInteractComponent; // IMP: 0x0a3cdc
- (void)setSkylightInteractComponent:(id)arg1; // IMP: 0x0a3cf0
- (id)skylightMomentComponent; // IMP: 0x0a3cf4
- (void)setSkylightMomentComponent:(id)arg1; // IMP: 0x0a3d08
- (id)interactComponent; // IMP: 0x0a3d0c
- (void)setInteractComponent:(id)arg1; // IMP: 0x0a3d20
- (id)plusButtonComponent; // IMP: 0x0a3d24
- (void)setPlusButtonComponent:(id)arg1; // IMP: 0x0a3d38
- (id)searchComponent; // IMP: 0x0a3d3c
- (void)setSearchComponent:(id)arg1; // IMP: 0x0a3d50
- (id)searchButtonComponent; // IMP: 0x0a3d54
- (void)setSearchButtonComponent:(id)arg1; // IMP: 0x0a3d68
- (id)sideBarComponent; // IMP: 0x0a3d6c
- (void)setSideBarComponent:(id)arg1; // IMP: 0x0a3d80
- (id)cachedInteractChatItem; // IMP: 0x0a3d84
- (void)setCachedInteractChatItem:(id)arg1; // IMP: 0x0a3d88
- (id)overlayView; // IMP: 0x0a3da4
- (void)setOverlayView:(id)arg1; // IMP: 0x0a3da8
- (id)todayFormatter; // IMP: 0x0a3dc4
- (void)setTodayFormatter:(id)arg1; // IMP: 0x0a3dc8
- (id)dayFormatter; // IMP: 0x0a3de4
- (void)setDayFormatter:(id)arg1; // IMP: 0x0a3de8
- (BOOL)syncScheduled; // IMP: 0x0a3e04
- (void)setSyncScheduled:(BOOL)arg1; // IMP: 0x0a3e08
- (BOOL)skylightSyncScheduled; // IMP: 0x0a3e0c
- (void)setSkylightSyncScheduled:(BOOL)arg1; // IMP: 0x0a3e10
- (id)dailyRecoveryTimer; // IMP: 0x0a3e14
- (void)setDailyRecoveryTimer:(id)arg1; // IMP: 0x0a3e18
- (NSUInteger)dailyRecoveryAttempt; // IMP: 0x0a3e34
- (void)setDailyRecoveryAttempt:(NSUInteger)arg1; // IMP: 0x0a3e38
- (id)pendingDailyOwners; // IMP: 0x0a3e3c
- (void)setPendingDailyOwners:(id)arg1; // IMP: 0x0a3e40
- (double)dailyReductionTime; // IMP: 0x0a3e44
- (void)setDailyReductionTime:(double)arg1; // IMP: 0x0a3e4c
- (NSUInteger)dailySnapshotGeneration; // IMP: 0x0a3e54
- (void)setDailySnapshotGeneration:(NSUInteger)arg1; // IMP: 0x0a3e58
- (id)storyExpiryTimer; // IMP: 0x0a3e5c
- (void)setStoryExpiryTimer:(id)arg1; // IMP: 0x0a3e60
- (id)lastDailyTapID; // IMP: 0x0a3e7c
- (void)setLastDailyTapID:(id)arg1; // IMP: 0x0a3e80
- (id)dailySyncNotice; // IMP: 0x0a3e84
- (void)setDailySyncNotice:(id)arg1; // IMP: 0x0a3e9c
- (double)lastDailyTapTime; // IMP: 0x0a3ea0
- (void)setLastDailyTapTime:(double)arg1; // IMP: 0x0a3ea4
- (BOOL)hasRequestedLoadMore; // IMP: 0x0a3ea8
- (void)setHasRequestedLoadMore:(BOOL)arg1; // IMP: 0x0a3eac
- (NSInteger)autoLoadMoreSteps; // IMP: 0x0a3eb0
- (void)setAutoLoadMoreSteps:(NSInteger)arg1; // IMP: 0x0a3eb4
- (NSUInteger)lastLoadMoreChatCount; // IMP: 0x0a3eb8
- (void)setLastLoadMoreChatCount:(NSUInteger)arg1; // IMP: 0x0a3ebc
- (NSInteger)lastLoadMoreNativeRows; // IMP: 0x0a3ec0
- (void)setLastLoadMoreNativeRows:(NSInteger)arg1; // IMP: 0x0a3ec4
- (NSInteger)stagnantLoadMoreRounds; // IMP: 0x0a3ec8
- (void)setStagnantLoadMoreRounds:(NSInteger)arg1; // IMP: 0x0a3ecc
- (BOOL)deepLoadAllManualMode; // IMP: 0x0a3ed0
- (void)setDeepLoadAllManualMode:(BOOL)arg1; // IMP: 0x0a3ed4
- (BOOL)autoPrefetchCompletedOnce; // IMP: 0x0a3ed8
- (void)setAutoPrefetchCompletedOnce:(BOOL)arg1; // IMP: 0x0a3edc
- (double)lastAutoPrefetchStart; // IMP: 0x0a3ee0
- (void)setLastAutoPrefetchStart:(double)arg1; // IMP: 0x0a3ee4
- (double)lastPrefetchFinishedAt; // IMP: 0x0a3ee8
- (void)setLastPrefetchFinishedAt:(double)arg1; // IMP: 0x0a3eec
- (id)activeLoginUID; // IMP: 0x0a3ef0
- (void)setActiveLoginUID:(id)arg1; // IMP: 0x0a3ef4
- (CGPoint)savedNativeTableOffset; // IMP: 0x0a3efc
- (void)setSavedNativeTableOffset:(CGPoint)arg1; // IMP: 0x0a3f04
- (id)accumulatedChatsById; // IMP: 0x0a3f0c
- (void)setAccumulatedChatsById:(id)arg1; // IMP: 0x0a3f10
- (id)accumulatedChatOrder; // IMP: 0x0a3f30
- (void)setAccumulatedChatOrder:(id)arg1; // IMP: 0x0a3f34
- (id)readMarkers; // IMP: 0x0a3f50
- (void)setReadMarkers:(id)arg1; // IMP: 0x0a3f54
- (id)readMarkersLoadedUID; // IMP: 0x0a3f74
- (void)setReadMarkersLoadedUID:(id)arg1; // IMP: 0x0a3f78
- (id)changedUnreadModels; // IMP: 0x0a3f80
- (void)setChangedUnreadModels:(id)arg1; // IMP: 0x0a3f84
- (id)lastChatSnapshotSignature; // IMP: 0x0a3fa4
- (void)setLastChatSnapshotSignature:(id)arg1; // IMP: 0x0a3fa8
- (id)lastOrbitSnapshotSignature; // IMP: 0x0a3fb0
- (void)setLastOrbitSnapshotSignature:(id)arg1; // IMP: 0x0a3fb4
- (id)lastDailySnapshotSignature; // IMP: 0x0a3fbc
- (void)setLastDailySnapshotSignature:(id)arg1; // IMP: 0x0a3fc0
- (NSUInteger)pendingEmptySyncGeneration; // IMP: 0x0a3fc8
- (void)setPendingEmptySyncGeneration:(NSUInteger)arg1; // IMP: 0x0a3fcc
- (BOOL)confirmedEmptyChatList; // IMP: 0x0a3fd4
- (void)setConfirmedEmptyChatList:(BOOL)arg1; // IMP: 0x0a3fd8
- (id)cachedStatusShortcutIcon; // IMP: 0x0a3fdc
- (void)setCachedStatusShortcutIcon:(id)arg1; // IMP: 0x0a3fe0
- (id)cachedDailyShortcutIcon; // IMP: 0x0a4000
- (void)setCachedDailyShortcutIcon:(id)arg1; // IMP: 0x0a4004
- (id)streakCacheBySessionId; // IMP: 0x0a4024
- (void)setStreakCacheBySessionId:(id)arg1; // IMP: 0x0a4028
- (id)nativeSkylightView; // IMP: 0x0a4048
- (void)setNativeSkylightView:(id)arg1; // IMP: 0x0a4060
- (id)nativeSkylightCollectionView; // IMP: 0x0a4064
- (void)setNativeSkylightCollectionView:(id)arg1; // IMP: 0x0a407c
- (BOOL)nativeSkylightMounted; // IMP: 0x0a4088
- (void)setNativeSkylightMounted:(BOOL)arg1; // IMP: 0x0a408c
- (BOOL)nativeSkylightRestoring; // IMP: 0x0a4090
- (void)setNativeSkylightRestoring:(BOOL)arg1; // IMP: 0x0a4094
- (double)nativeSkylightNaturalHeight; // IMP: 0x0a4098
- (void)setNativeSkylightNaturalHeight:(double)arg1; // IMP: 0x0a40a0
- (CGRect)nativeSkylightOrigFrame; // IMP: 0x0a40a8
- (void)setNativeSkylightOrigFrame:(CGRect)arg1; // IMP: 0x0a40b4
- (BOOL)nativeSkylightOrigTranslatesMask; // IMP: 0x0a40c0
- (void)setNativeSkylightOrigTranslatesMask:(BOOL)arg1; // IMP: 0x0a40c4
- (NSUInteger)nativeSkylightOrigAutoresizing; // IMP: 0x0a40c8
- (void)setNativeSkylightOrigAutoresizing:(NSUInteger)arg1; // IMP: 0x0a40d0
- (id)nativeSkylightOrigBgColor; // IMP: 0x0a40d8
- (void)setNativeSkylightOrigBgColor:(id)arg1; // IMP: 0x0a40dc
- (BOOL)nativeSkylightWasTableHeader; // IMP: 0x0a40fc
- (void)setNativeSkylightWasTableHeader:(BOOL)arg1; // IMP: 0x0a4100
- (id)nativeSkylightOrigTable; // IMP: 0x0a4104
- (void)setNativeSkylightOrigTable:(id)arg1; // IMP: 0x0a411c
- (id)nativeSkylightOrigSuperview; // IMP: 0x0a4128
- (void)setNativeSkylightOrigSuperview:(id)arg1; // IMP: 0x0a4140
- (id)nativeSkylightHeaderPlaceholder; // IMP: 0x0a4144
- (void)setNativeSkylightHeaderPlaceholder:(id)arg1; // IMP: 0x0a4148
- (id)nativeSkylightPausedConstraints; // IMP: 0x0a4168
- (void)setNativeSkylightPausedConstraints:(id)arg1; // IMP: 0x0a416c
- (id)lastSkylightStyleStamp; // IMP: 0x0a418c
- (void)setLastSkylightStyleStamp:(id)arg1; // IMP: 0x0a4190
- (double)lastNativeSkylightRefreshReq; // IMP: 0x0a4198
- (void)setLastNativeSkylightRefreshReq:(double)arg1; // IMP: 0x0a41a0
- (double)nativeSkylightSavedOffsetX; // IMP: 0x0a41a8
- (void)setNativeSkylightSavedOffsetX:(double)arg1; // IMP: 0x0a41b0
- (BOOL)nativeSkylightHasSavedOffset; // IMP: 0x0a41b8
- (void)setNativeSkylightHasSavedOffset:(BOOL)arg1; // IMP: 0x0a41bc
- (BOOL)nativeSkylightAllowRefresh; // IMP: 0x0a41c0
- (void)setNativeSkylightAllowRefresh:(BOOL)arg1; // IMP: 0x0a41c4
- (double)nativeSkylightLockUntil; // IMP: 0x0a41c8
- (void)setNativeSkylightLockUntil:(double)arg1; // IMP: 0x0a41d0
@end

// Binary Class Addr: 0x881038 | Module: TKKS/ChatAndMessage | Size: 8 bytes
@interface TKKSMessageHook : NSObject {
@public
}
+ (void)didDisplayConversation:(id)arg1; // IMP: 0x0a7a0c
+ (void)installHooks; // IMP: 0x0a7a64
+ (void)applyLongPressGlassToPopoverSheet:(id)arg1; // IMP: 0x0a7aa8
+ (void)hookPopoverActionSheet; // IMP: 0x0a8124
+ (void)hookStreakComponents; // IMP: 0x0a821c
+ (void)hookMessageTabVC; // IMP: 0x0a82ac
+ (void)hookChatListVC; // IMP: 0x0a84e0
+ (void)hookSkylightComponent; // IMP: 0x0a8b7c
+ (void)hookNavComponents; // IMP: 0x0a964c
@end

// Binary Class Addr: 0x881088 | Module: TKKS/Profile | Size: 432 bytes
@interface TKKSProfileCoordinator : NSObject <TKKSProfileNavBarDelegate, TKKSProfileEditorialHeaderDelegate, TKKSProfileTabPillBarDelegate, UIGestureRecognizerDelegate> {
@public
    BOOL _profileShortcutsVisible; // +0x8 (1B)
    BOOL _refreshScheduled; // +0x9 (1B)
    BOOL _profilePagerPanWasEnabled; // +0xa (1B)
    BOOL _didAutoJumpFromHiddenProfileTab; // +0xb (1B)
    BOOL _didHydrateColdStartMergedTab; // +0xc (1B)
    UIView *_mySegmentView; // +0x10 (8B)
    UIViewController *_userHomeVC; // +0x18 (8B)
    UIViewController *_primaryHomeTabVC; // +0x20 (8B)
    UIButton *_pushedBackButton; // +0x28 (8B)
    UIViewController *_headerContainerVC; // +0x30 (8B)
    UIViewController *_myProfileVC; // +0x38 (8B)
    UIView *_myBaseHeaderCell; // +0x40 (8B)
    UIView *_cachedSideBarEntranceView; // +0x48 (8B)
    id _addFriendItemController; // +0x50 (8B)
    id _visitorItemController; // +0x58 (8B)
    id _searchItemController; // +0x60 (8B)
    id _moreFuncItemController; // +0x68 (8B)
    id _profileSideBarComponent; // +0x70 (8B)
    id _sideBarEntranceAbility; // +0x78 (8B)
    id _socialStatisticSectionController; // +0x80 (8B)
    UIView *_mySocialStatisticView; // +0x88 (8B)
    id _praiseComponent; // +0x90 (8B)
    id _mutualComponent; // +0x98 (8B)
    id _followComponent; // +0xa0 (8B)
    id _fansComponent; // +0xa8 (8B)
    id _nativeStoryPublishController; // +0xb0 (8B)
    TKKSBackgroundView *_backgroundView; // +0xb8 (8B)
    TKKSFeatherMistView *_topFeatherMist; // +0xc0 (8B)
    TKKSFeatherMistView *_bottomFeatherMist; // +0xc8 (8B)
    TKKSProfileNavBar *_navBar; // +0xd0 (8B)
    NSInteger _lastAppliedHideMixBarState; // +0xd8 (8B)
    TKKSProfileEditorialHeaderView *_editorialHeaderView; // +0xe0 (8B)
    TKKSProfileTabPillBar *_tabPillBar; // +0xe8 (8B)
    TKKSProfileShortcutsView *_shortcutsView; // +0xf0 (8B)
    id _allFunctionsCard; // +0xf8 (8B)
    id _nativeShortcutsContainer; // +0x100 (8B)
    id _nativeShortcutsPageHost; // +0x108 (8B)
    NSArray *_shownShortcutModels; // +0x110 (8B)
    TKKSProfileSnapshot *_lastSnapshot; // +0x118 (8B)
    double _lastAppliedHeaderHeight; // +0x120 (8B)
    NSMutableSet *_hookedNavViewClasses; // +0x128 (8B)
    NSMutableSet *_hookedPrivateCellClasses; // +0x130 (8B)
    NSCache *_privateThumbCache; // +0x138 (8B)
    NSInteger _pendingSelectedTabIndex; // +0x140 (8B)
    double _pendingSelectedTabUntil; // +0x148 (8B)
    UIViewController *_mappedProfileTabList; // +0x150 (8B)
    NSArray *_nativeProfileTabTypes; // +0x158 (8B)
    NSArray *_visibleProfileTabTypes; // +0x160 (8B)
    NSString *_lastResolvedTabTitleSignature; // +0x168 (8B)
    UIScrollView *_filteredProfilePager; // +0x170 (8B)
    UISwipeGestureRecognizer *_profileTabSwipeLeft; // +0x178 (8B)
    UISwipeGestureRecognizer *_profileTabSwipeRight; // +0x180 (8B)
    double _coldStartMergedTabGuardUntil; // +0x188 (8B)
    NSHashTable *_maskedExternalThemeBgViews; // +0x190 (8B)
    NSString *_lastLoggedExternalProfileBgSignature; // +0x198 (8B)
    CGSize _lastLayoutBoundsSize; // +0x1a0 (16B)
}
@property (nonatomic, weak) UIViewController *userHomeVC;
@property (nonatomic, weak) UIViewController *primaryHomeTabVC;
@property (nonatomic, strong) UIButton *pushedBackButton;
@property (nonatomic, weak) UIViewController *headerContainerVC;
@property (nonatomic, weak) UIViewController *myProfileVC;
@property (nonatomic, weak) UIView *mySegmentView;
@property (nonatomic, weak) UIView *myBaseHeaderCell;
@property (nonatomic, weak) UIView *cachedSideBarEntranceView;
@property (nonatomic, weak) id addFriendItemController;
@property (nonatomic, weak) id visitorItemController;
@property (nonatomic, weak) id searchItemController;
@property (nonatomic, weak) id moreFuncItemController;
@property (nonatomic, weak) id profileSideBarComponent;
@property (nonatomic, weak) id sideBarEntranceAbility;
@property (nonatomic, weak) id socialStatisticSectionController;
@property (nonatomic, weak) UIView *mySocialStatisticView;
@property (nonatomic, weak) id praiseComponent;
@property (nonatomic, weak) id mutualComponent;
@property (nonatomic, weak) id followComponent;
@property (nonatomic, weak) id fansComponent;
@property (nonatomic, weak) id nativeStoryPublishController;
@property (nonatomic, strong) TKKSBackgroundView *backgroundView;
@property (nonatomic, strong) TKKSFeatherMistView *topFeatherMist;
@property (nonatomic, strong) TKKSFeatherMistView *bottomFeatherMist;
@property (nonatomic, strong) TKKSProfileNavBar *navBar;
@property (nonatomic) NSInteger lastAppliedHideMixBarState;
@property (nonatomic, strong) TKKSProfileEditorialHeaderView *editorialHeaderView;
@property (nonatomic, strong) TKKSProfileTabPillBar *tabPillBar;
@property (nonatomic, strong) TKKSProfileShortcutsView *shortcutsView;
@property (nonatomic) BOOL profileShortcutsVisible;
@property (nonatomic, weak) id allFunctionsCard;
@property (nonatomic, weak) id nativeShortcutsContainer;
@property (nonatomic, weak) id nativeShortcutsPageHost;
@property (nonatomic, copy) NSArray *shownShortcutModels;
@property (nonatomic, strong) TKKSProfileSnapshot *lastSnapshot;
@property (nonatomic) BOOL refreshScheduled;
@property (nonatomic) double lastAppliedHeaderHeight;
@property (nonatomic) CGSize lastLayoutBoundsSize;
@property (nonatomic, strong) NSMutableSet *hookedNavViewClasses;
@property (nonatomic, strong) NSMutableSet *hookedPrivateCellClasses;
@property (nonatomic, strong) NSCache *privateThumbCache;
@property (nonatomic) NSInteger pendingSelectedTabIndex;
@property (nonatomic) double pendingSelectedTabUntil;
@property (nonatomic, weak) UIViewController *mappedProfileTabList;
@property (nonatomic, copy) NSArray *nativeProfileTabTypes;
@property (nonatomic, copy) NSArray *visibleProfileTabTypes;
@property (nonatomic, copy) NSString *lastResolvedTabTitleSignature;
@property (nonatomic, weak) UIScrollView *filteredProfilePager;
@property (nonatomic, strong) UISwipeGestureRecognizer *profileTabSwipeLeft;
@property (nonatomic, strong) UISwipeGestureRecognizer *profileTabSwipeRight;
@property (nonatomic) BOOL profilePagerPanWasEnabled;
@property (nonatomic) BOOL didAutoJumpFromHiddenProfileTab;
@property (nonatomic) double coldStartMergedTabGuardUntil;
@property (nonatomic) BOOL didHydrateColdStartMergedTab;
@property (nonatomic, strong) NSHashTable *maskedExternalThemeBgViews;
@property (nonatomic, copy) NSString *lastLoggedExternalProfileBgSignature;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (id)shared; // IMP: 0x0c162c
- (void)setMySegmentView:(id)arg1; // IMP: 0x0ad4b4
- (id)init; // IMP: 0x0ad4fc
- (void)restoreMaskedExternalThemeBackgroundViews; // IMP: 0x0ad604
- (void)syncExternalThemeBackgroundInHomeView:(id)arg1 enabled:(BOOL)arg2; // IMP: 0x0ad6e0
- (id)loadCachedSnapshot; // IMP: 0x0ada18
- (void)saveCachedSnapshotIfReal:(id)arg1; // IMP: 0x0ae104
- (void)handleConfigChanged; // IMP: 0x0ae460
- (BOOL)isUnderUserHomeVC:(id)arg1; // IMP: 0x0ae48c
- (id)findChildVCOfClassName:(id)arg1 underVC:(id)arg2 depth:(NSInteger)arg3; // IMP: 0x0ae568
- (id)findSubviewOfClassNameContaining:(id)arg1 inView:(id)arg2 depth:(NSInteger)arg3; // IMP: 0x0ae648
- (BOOL)isMyProfileHeaderVC:(id)arg1; // IMP: 0x0ae72c
- (BOOL)isMySegmentView:(id)arg1; // IMP: 0x0ae844
- (void)scheduleRefreshUI; // IMP: 0x0ae918
- (id)profilePagerTabHelperForList:(id)arg1; // IMP: 0x0ae984
- (BOOL)hasMappedProfileTabs; // IMP: 0x0ae9fc
- (id)urlStringFromAWEURLModel:(id)arg1; // IMP: 0x0aea80
- (id)formatCountNumber:(NSInteger)arg1; // IMP: 0x0aec20
- (NSInteger)extractDigitsFromView:(id)arg1; // IMP: 0x0aecb4
- (NSInteger)firstIntegerInString:(id)arg1; // IMP: 0x0aedb4
- (id)buildSnapshot; // IMP: 0x0aee48
- (void)prepareProfileHeader; // IMP: 0x0af954
- (double)editorialHeaderHeightForVC:(id)arg1; // IMP: 0x0afa34
- (double)reportedNativeHeaderHeightForVC:(id)arg1; // IMP: 0x0afbcc
- (BOOL)isViewInMyProfileHome:(id)arg1; // IMP: 0x0afbe4
- (BOOL)isViewOnMenuPassthroughBranch:(id)arg1; // IMP: 0x0afca0
- (void)dynamicallySilenceNavViewClassIfNeeded:(id)arg1; // IMP: 0x0afd4c
- (void)enforceNativeSilenceDuringScroll; // IMP: 0x0aff1c
- (void)syncScrollLayoutWithTabListVC:(id)arg1 scrollView:(id)arg2; // IMP: 0x0b0018
- (void)refreshAllProfileUI; // IMP: 0x0b0240
- (void)configureNativeNavContainersForEnabled:(BOOL)arg1 inRootView:(id)arg2; // IMP: 0x0b23a8
- (void)hideSiblingsKeepingBranchTo:(id)arg1 inContainer:(id)arg2; // IMP: 0x0b28ec
- (void)restoreAlphaRecursivelyInView:(id)arg1; // IMP: 0x0b2a5c
- (BOOL)isInsideTKKSManagedView:(id)arg1; // IMP: 0x0b2ae4
- (BOOL)isNearWhiteOrLightGrayColor:(id)arg1; // IMP: 0x0b2be4
- (BOOL)isNearWhiteOrLightGrayColor:(id)arg1 forView:(id)arg2; // IMP: 0x0b2bec
- (BOOL)isVibrantActionButton:(id)arg1; // IMP: 0x0b2f14
- (BOOL)isProtectedProfileMediaView:(id)arg1; // IMP: 0x0b30b8
- (BOOL)viewContainsKeyword:(id)arg1 inView:(id)arg2 depth:(NSInteger)arg3; // IMP: 0x0b31d0
- (BOOL)hasAncestorClassContaining:(id)arg1 forView:(id)arg2 maxHops:(NSInteger)arg3; // IMP: 0x0b337c
- (BOOL)containsLynxCanvasInView:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0b3434
- (void)lockClearNeutralBgOnView:(id)arg1; // IMP: 0x0b352c
- (void)clearNeutralLayerFillOnView:(id)arg1; // IMP: 0x0b3b14
- (void)clearSystemBackgroundAndDecorationsOnRow:(id)arg1; // IMP: 0x0b3b18
- (void)clearContainerBackgroundsInView:(id)arg1 maxDepth:(NSInteger)arg2; // IMP: 0x0b4014
- (void)styleChildListViewController:(id)arg1; // IMP: 0x0b43f4
- (BOOL)viewContainsPurifiableMarketingText:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0b4530
- (void)dynamicallyHookPrivateCellClassIfNeeded:(id)arg1; // IMP: 0x0b4678
- (void)clearPrivateCellInnerBackgrounds:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0b477c
- (void)polishPostWorkCell:(id)arg1 forcePrivatePill:(BOOL)arg2 purify:(BOOL)arg3; // IMP: 0x0b4e54
- (void)refreshNativeSubTabSegmentsInView:(id)arg1 tone:(NSInteger)arg2 depth:(NSInteger)arg3; // IMP: 0x0b523c
- (void)applyProfileBackdropContrast; // IMP: 0x0b53bc
- (id)userForProfileShortcuts; // IMP: 0x0b5668
- (id)titlesForShownProfileShortcuts; // IMP: 0x0b5794
- (BOOL)openNativePinnedProfileCard:(id)arg1 user:(id)arg2 index:(NSUInteger)arg3 context:(id)arg4; // IMP: 0x0b59c4
- (void)openProfileShortcutAtIndex:(NSUInteger)arg1; // IMP: 0x0b5cf0
- (void)clearCardContentBackgroundsInView:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0b5f30
- (void)polishProfileTableCell:(id)arg1 isHeader:(BOOL)arg2; // IMP: 0x0b61dc
- (void)polishProfileSubtabBackground:(id)arg1; // IMP: 0x0b62ec
- (void)polishProfileTableView:(id)arg1; // IMP: 0x0b6390
- (void)polishHorizontalFilterStripCollectionView:(id)arg1; // IMP: 0x0b679c
- (void)polishHorizontalFilterStripView:(id)arg1; // IMP: 0x0b67a0
- (void)sweepProfileLynxOrDitoContainer:(id)arg1; // IMP: 0x0b6a3c
- (void)polishDynamicProfileReusableView:(id)arg1; // IMP: 0x0b6b44
- (void)polishDynamicProfileScrollView:(id)arg1; // IMP: 0x0b6ee8
- (void)inspectAndPolishCollectionViewsIn:(id)arg1 purify:(BOOL)arg2 depth:(NSInteger)arg3; // IMP: 0x0b70dc
- (BOOL)openAWERouterURL:(id)arg1; // IMP: 0x0b75bc
- (id)findButtonContainingText:(id)arg1 inView:(id)arg2; // IMP: 0x0b762c
- (id)findNativeNavContainerInHomeView; // IMP: 0x0b7778
- (BOOL)triggerNativeViewMatchingClassKeyword:(id)arg1 inRoot:(id)arg2; // IMP: 0x0b789c
- (BOOL)fireTapOnNativeView:(id)arg1; // IMP: 0x0b78e8
- (void)handlePushedSelfDetailBack; // IMP: 0x0b7b9c
- (void)profileNavBarDidTapDress; // IMP: 0x0b7c38
- (void)profileNavBarDidTapAddFriend; // IMP: 0x0b7d04
- (void)profileNavBarDidTapVisitor; // IMP: 0x0b7dbc
- (void)profileNavBarDidTapStar; // IMP: 0x0b7e68
- (void)profileNavBarDidTapSearch; // IMP: 0x0b7eac
- (void)profileNavBarDidTapMenu; // IMP: 0x0b7fac
- (id)findTappableEditViewContainingText:(id)arg1 inView:(id)arg2; // IMP: 0x0b84f8
- (void)profileHeaderDidTapEditProfile; // IMP: 0x0b87cc
- (void)profileHeaderDidTapAvatar; // IMP: 0x0b8aa4
- (void)profileHeaderDidTapAvatarPlus; // IMP: 0x0b8aa8
- (BOOL)invokeQuickSwitchOnTarget:(id)arg1 label:(id)arg2; // IMP: 0x0b8e58
- (BOOL)invokeNativeQuickSwitchService; // IMP: 0x0b930c
- (void)profileHeaderDidTapAccountSwitch; // IMP: 0x0b959c
- (void)profileHeaderDidTapMentionURL:(id)arg1 releasedAt:(double)arg2; // IMP: 0x0b9700
- (void)captureSocialStatisticComponentsFromSectionController:(id)arg1; // IMP: 0x0b97fc
- (void)profileHeaderDidTapStatAtIndex:(NSInteger)arg1; // IMP: 0x0b9960
- (void)clearPageViewControllerBackgrounds:(id)arg1; // IMP: 0x0ba158
- (id)profileTabTypesForList:(id)arg1 models:(id *)arg2 helper:(id *)arg3; // IMP: 0x0ba2e4
- (void)clearProfileTabMapping; // IMP: 0x0ba4f8
- (void)logProfileTabMapping:(id)arg1; // IMP: 0x0ba570
- (void)applyProfileTabVisibilityForList:(id)arg1; // IMP: 0x0ba5d0
- (id)findMergedTabVCIn:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0bad7c
- (void)resetHeaderBarInsetCacheInView:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0bae58
- (void)refreshActiveMergedTabIfNeededWithLanding:(BOOL)arg1 reason:(id)arg2; // IMP: 0x0baf24
- (void)configureFilteredProfilePager:(id)arg1; // IMP: 0x0bb1fc
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x0bb438
- (void)handleProfileTabSwipe:(id)arg1; // IMP: 0x0bb594
- (void)updateProfileTabSelectionForNativeIndex:(NSInteger)arg1 animated:(BOOL)arg2; // IMP: 0x0bb6d4
- (void)profileTabPillBarDidSelectIndex:(NSInteger)arg1; // IMP: 0x0bb7bc
- (void)openProfileTabType:(id)arg1 animateWhenAdjacent:(BOOL)arg2; // IMP: 0x0bb834
- (id)mySegmentView; // IMP: 0x0bba5c
- (id)userHomeVC; // IMP: 0x0bba70
- (void)setUserHomeVC:(id)arg1; // IMP: 0x0bba84
- (id)primaryHomeTabVC; // IMP: 0x0bba88
- (void)setPrimaryHomeTabVC:(id)arg1; // IMP: 0x0bba9c
- (id)pushedBackButton; // IMP: 0x0bbaa0
- (void)setPushedBackButton:(id)arg1; // IMP: 0x0bbaa4
- (id)headerContainerVC; // IMP: 0x0bbac0
- (void)setHeaderContainerVC:(id)arg1; // IMP: 0x0bbad4
- (id)myProfileVC; // IMP: 0x0bbad8
- (void)setMyProfileVC:(id)arg1; // IMP: 0x0bbaec
- (id)myBaseHeaderCell; // IMP: 0x0bbaf0
- (void)setMyBaseHeaderCell:(id)arg1; // IMP: 0x0bbb04
- (id)cachedSideBarEntranceView; // IMP: 0x0bbb08
- (void)setCachedSideBarEntranceView:(id)arg1; // IMP: 0x0bbb1c
- (id)addFriendItemController; // IMP: 0x0bbb20
- (void)setAddFriendItemController:(id)arg1; // IMP: 0x0bbb34
- (id)visitorItemController; // IMP: 0x0bbb38
- (void)setVisitorItemController:(id)arg1; // IMP: 0x0bbb4c
- (id)searchItemController; // IMP: 0x0bbb50
- (void)setSearchItemController:(id)arg1; // IMP: 0x0bbb64
- (id)moreFuncItemController; // IMP: 0x0bbb68
- (void)setMoreFuncItemController:(id)arg1; // IMP: 0x0bbb7c
- (id)profileSideBarComponent; // IMP: 0x0bbb80
- (void)setProfileSideBarComponent:(id)arg1; // IMP: 0x0bbb94
- (id)sideBarEntranceAbility; // IMP: 0x0bbb98
- (void)setSideBarEntranceAbility:(id)arg1; // IMP: 0x0bbbac
- (id)socialStatisticSectionController; // IMP: 0x0bbbb0
- (void)setSocialStatisticSectionController:(id)arg1; // IMP: 0x0bbbc4
- (id)mySocialStatisticView; // IMP: 0x0bbbc8
- (void)setMySocialStatisticView:(id)arg1; // IMP: 0x0bbbdc
- (id)praiseComponent; // IMP: 0x0bbbe0
- (void)setPraiseComponent:(id)arg1; // IMP: 0x0bbbf4
- (id)mutualComponent; // IMP: 0x0bbbf8
- (void)setMutualComponent:(id)arg1; // IMP: 0x0bbc0c
- (id)followComponent; // IMP: 0x0bbc10
- (void)setFollowComponent:(id)arg1; // IMP: 0x0bbc24
- (id)fansComponent; // IMP: 0x0bbc28
- (void)setFansComponent:(id)arg1; // IMP: 0x0bbc3c
- (id)nativeStoryPublishController; // IMP: 0x0bbc40
- (void)setNativeStoryPublishController:(id)arg1; // IMP: 0x0bbc54
- (id)backgroundView; // IMP: 0x0bbc58
- (void)setBackgroundView:(id)arg1; // IMP: 0x0bbc5c
- (id)topFeatherMist; // IMP: 0x0bbc78
- (void)setTopFeatherMist:(id)arg1; // IMP: 0x0bbc7c
- (id)bottomFeatherMist; // IMP: 0x0bbc98
- (void)setBottomFeatherMist:(id)arg1; // IMP: 0x0bbc9c
- (id)navBar; // IMP: 0x0bbcb8
- (void)setNavBar:(id)arg1; // IMP: 0x0bbcbc
- (NSInteger)lastAppliedHideMixBarState; // IMP: 0x0bbcd8
- (void)setLastAppliedHideMixBarState:(NSInteger)arg1; // IMP: 0x0bbcdc
- (id)editorialHeaderView; // IMP: 0x0bbce0
- (void)setEditorialHeaderView:(id)arg1; // IMP: 0x0bbce4
- (id)tabPillBar; // IMP: 0x0bbd00
- (void)setTabPillBar:(id)arg1; // IMP: 0x0bbd04
- (id)shortcutsView; // IMP: 0x0bbd20
- (void)setShortcutsView:(id)arg1; // IMP: 0x0bbd24
- (BOOL)profileShortcutsVisible; // IMP: 0x0bbd40
- (void)setProfileShortcutsVisible:(BOOL)arg1; // IMP: 0x0bbd44
- (id)allFunctionsCard; // IMP: 0x0bbd48
- (void)setAllFunctionsCard:(id)arg1; // IMP: 0x0bbd60
- (id)nativeShortcutsContainer; // IMP: 0x0bbd6c
- (void)setNativeShortcutsContainer:(id)arg1; // IMP: 0x0bbd84
- (id)nativeShortcutsPageHost; // IMP: 0x0bbd90
- (void)setNativeShortcutsPageHost:(id)arg1; // IMP: 0x0bbda4
- (id)shownShortcutModels; // IMP: 0x0bbda8
- (void)setShownShortcutModels:(id)arg1; // IMP: 0x0bbdac
- (id)lastSnapshot; // IMP: 0x0bbdb0
- (void)setLastSnapshot:(id)arg1; // IMP: 0x0bbdb4
- (BOOL)refreshScheduled; // IMP: 0x0bbdd0
- (void)setRefreshScheduled:(BOOL)arg1; // IMP: 0x0bbdd4
- (double)lastAppliedHeaderHeight; // IMP: 0x0bbdd8
- (void)setLastAppliedHeaderHeight:(double)arg1; // IMP: 0x0bbde0
- (CGSize)lastLayoutBoundsSize; // IMP: 0x0bbde8
- (void)setLastLayoutBoundsSize:(CGSize)arg1; // IMP: 0x0bbdf0
- (id)hookedNavViewClasses; // IMP: 0x0bbdf8
- (void)setHookedNavViewClasses:(id)arg1; // IMP: 0x0bbdfc
- (id)hookedPrivateCellClasses; // IMP: 0x0bbe1c
- (void)setHookedPrivateCellClasses:(id)arg1; // IMP: 0x0bbe20
- (id)privateThumbCache; // IMP: 0x0bbe40
- (void)setPrivateThumbCache:(id)arg1; // IMP: 0x0bbe44
- (NSInteger)pendingSelectedTabIndex; // IMP: 0x0bbe64
- (void)setPendingSelectedTabIndex:(NSInteger)arg1; // IMP: 0x0bbe68
- (double)pendingSelectedTabUntil; // IMP: 0x0bbe70
- (void)setPendingSelectedTabUntil:(double)arg1; // IMP: 0x0bbe78
- (id)mappedProfileTabList; // IMP: 0x0bbe80
- (void)setMappedProfileTabList:(id)arg1; // IMP: 0x0bbe98
- (id)nativeProfileTabTypes; // IMP: 0x0bbea4
- (void)setNativeProfileTabTypes:(id)arg1; // IMP: 0x0bbea8
- (id)visibleProfileTabTypes; // IMP: 0x0bbeb0
- (void)setVisibleProfileTabTypes:(id)arg1; // IMP: 0x0bbeb4
- (id)lastResolvedTabTitleSignature; // IMP: 0x0bbebc
- (void)setLastResolvedTabTitleSignature:(id)arg1; // IMP: 0x0bbec0
- (id)filteredProfilePager; // IMP: 0x0bbec8
- (void)setFilteredProfilePager:(id)arg1; // IMP: 0x0bbee0
- (id)profileTabSwipeLeft; // IMP: 0x0bbee4
- (void)setProfileTabSwipeLeft:(id)arg1; // IMP: 0x0bbeec
- (id)profileTabSwipeRight; // IMP: 0x0bbf0c
- (void)setProfileTabSwipeRight:(id)arg1; // IMP: 0x0bbf14
- (BOOL)profilePagerPanWasEnabled; // IMP: 0x0bbf34
- (void)setProfilePagerPanWasEnabled:(BOOL)arg1; // IMP: 0x0bbf38
- (BOOL)didAutoJumpFromHiddenProfileTab; // IMP: 0x0bbf3c
- (void)setDidAutoJumpFromHiddenProfileTab:(BOOL)arg1; // IMP: 0x0bbf40
- (double)coldStartMergedTabGuardUntil; // IMP: 0x0bbf44
- (void)setColdStartMergedTabGuardUntil:(double)arg1; // IMP: 0x0bbf4c
- (BOOL)didHydrateColdStartMergedTab; // IMP: 0x0bbf54
- (void)setDidHydrateColdStartMergedTab:(BOOL)arg1; // IMP: 0x0bbf58
- (id)maskedExternalThemeBgViews; // IMP: 0x0bbf5c
- (void)setMaskedExternalThemeBgViews:(id)arg1; // IMP: 0x0bbf60
- (id)lastLoggedExternalProfileBgSignature; // IMP: 0x0bbf80
- (void)setLastLoggedExternalProfileBgSignature:(id)arg1; // IMP: 0x0bbf84
@end

// Binary Class Addr: 0x8810b0 | Module: TKKS/SettingsAndTheme | Size: 8 bytes
@interface TKKSSettingsViewController : UIViewController {
@public
}
+ (void)presentFromViewController:(id)arg1; // IMP: 0x04e820
+ (void)presentNamedImagePickerForKey:(id)arg1 fromViewController:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x04e88c
+ (void)presentCoupleNameEditorIsLeft:(BOOL)arg1 from:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x04e910
+ (void)presentCoupleInfoEditorFrom:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x04e9e4
+ (void)presentCountdownEditorFrom:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x04ea88
+ (void)presentBoardCardEditor:(NSInteger)arg1 from:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x04eb2c
+ (void)presentTitleSubtitleEditorFrom:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x04ed38
+ (void)presentQuoteEditorFrom:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x04edd0
@end

// Binary Class Addr: 0x881100 | Module: TKKS/CardsAndHeaders | Size: 8 bytes
@interface TKKSProfileGridCardHook : NSObject {
@public
}
+ (void)didConfigureWorkCell:(id)arg1; // IMP: 0x0ab294
+ (void)refreshVisibleCells; // IMP: 0x0ab2d8
+ (void)installHooks; // IMP: 0x0ab4fc
@end

// Binary Class Addr: 0x881150 | Module: TKKS/Profile | Size: 8 bytes
@interface TKKSProfileHook : NSObject {
@public
}
+ (void)installHooks; // IMP: 0x0c16a0
+ (void)hookProfileSubtabBackgrounds; // IMP: 0x0c1704
+ (void)hookAvatarStoryPublishController; // IMP: 0x0c1814
+ (void)hookProfileShortcutCards; // IMP: 0x0c1914
+ (void)hookUserHomeVC; // IMP: 0x0c1ab0
+ (void)hookHeaderContainerVC; // IMP: 0x0c2130
+ (void)hookTabContainerVCs; // IMP: 0x0c24d4
+ (void)hookSegmentView; // IMP: 0x0c282c
+ (void)hookNavItemControllers; // IMP: 0x0c2a74
+ (void)hookSocialStatisticComponents; // IMP: 0x0c32e0
+ (void)hookPostWorkVC; // IMP: 0x0c3658
@end

// Binary Class Addr: 0x881178 | Module: TKKS/Core | Size: 120 bytes
@interface TKKSDockIconView : UIView {
@public
    UIImageView *_glyph; // +0x8 (8B)
    UILabel *_caption; // +0x10 (8B)
    NSString *_symbolName; // +0x18 (8B)
    double _glyphPointSize; // +0x20 (8B)
    NSMapTable *_nativeMasks; // +0x28 (8B)
    NSMapTable *_ownedMasks; // +0x30 (8B)
    UIView *_badgeContainer; // +0x38 (8B)
    UIView *_positionedBadge; // +0x40 (8B)
    CALayer *_badgeCover; // +0x48 (8B)
    CALayer *_nativeBadgeMask; // +0x50 (8B)
    CGPoint _nativeBadgeCenter; // +0x58 (16B)
    CGPoint _appliedBadgeCenter; // +0x68 (16B)
}
@property (nonatomic, strong) UIImageView *glyph;
@property (nonatomic, strong) UILabel *caption;
@property (nonatomic, copy) NSString *symbolName;
@property (nonatomic) double glyphPointSize;
@property (nonatomic, strong) NSMapTable *nativeMasks;
@property (nonatomic, strong) NSMapTable *ownedMasks;
@property (nonatomic, weak) UIView *badgeContainer;
@property (nonatomic, weak) UIView *positionedBadge;
@property (nonatomic, strong) CALayer *badgeCover;
@property (nonatomic, strong) CALayer *nativeBadgeMask;
@property (nonatomic) CGPoint nativeBadgeCenter;
@property (nonatomic) CGPoint appliedBadgeCenter;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x0cca84
- (void)restoreBadgePosition; // IMP: 0x0ccb68
- (void)restoreBadge; // IMP: 0x0ccbcc
- (void)layoutBadgeForButton:(id)arg1; // IMP: 0x0cccc4
- (void)restoreIcon; // IMP: 0x0cd10c
- (void)styleButton:(id)arg1 choice:(id)arg2 titles:(BOOL)arg3 selected:(BOOL)arg4 light:(BOOL)arg5; // IMP: 0x0cd2bc
- (id)glyph; // IMP: 0x0cdc88
- (void)setGlyph:(id)arg1; // IMP: 0x0cdc94
- (id)caption; // IMP: 0x0cdcc0
- (void)setCaption:(id)arg1; // IMP: 0x0cdccc
- (id)symbolName; // IMP: 0x0cdcf8
- (void)setSymbolName:(id)arg1; // IMP: 0x0cdd04
- (double)glyphPointSize; // IMP: 0x0cdd10
- (void)setGlyphPointSize:(double)arg1; // IMP: 0x0cdd1c
- (id)nativeMasks; // IMP: 0x0cdd28
- (void)setNativeMasks:(id)arg1; // IMP: 0x0cdd34
- (id)ownedMasks; // IMP: 0x0cdd60
- (void)setOwnedMasks:(id)arg1; // IMP: 0x0cdd6c
- (id)badgeContainer; // IMP: 0x0cdd98
- (void)setBadgeContainer:(id)arg1; // IMP: 0x0cddb4
- (id)positionedBadge; // IMP: 0x0cddc4
- (void)setPositionedBadge:(id)arg1; // IMP: 0x0cdde0
- (id)badgeCover; // IMP: 0x0cddf0
- (void)setBadgeCover:(id)arg1; // IMP: 0x0cddfc
- (id)nativeBadgeMask; // IMP: 0x0cde28
- (void)setNativeBadgeMask:(id)arg1; // IMP: 0x0cde34
- (CGPoint)nativeBadgeCenter; // IMP: 0x0cde60
- (void)setNativeBadgeCenter:(CGPoint)arg1; // IMP: 0x0cde6c
- (CGPoint)appliedBadgeCenter; // IMP: 0x0cde78
- (void)setAppliedBadgeCenter:(CGPoint)arg1; // IMP: 0x0cde84
@end

// Binary Class Addr: 0x8811c8 | Module: TKKS/Core | Size: 8 bytes
@interface TKKSDockPresentationView : UIView {
@public
}
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x0ce604
@end

// Binary Class Addr: 0x881218 | Module: TKKS/Core | Size: 16 bytes
@interface TKKSSystemDockBar : UITabBar {
@public
    UIView *_activePlatter; // +0x8 (8B)
}
@property (nonatomic, weak) UIView *activePlatter;
- (BOOL)pointInside:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x0ce650
- (id)activePlatter; // IMP: 0x0ce6f8
- (void)setActivePlatter:(id)arg1; // IMP: 0x0ce714
@end

// Binary Class Addr: 0x881290 | Module: TKKS/Core | Size: 8 bytes
@interface TKKSSystemDockPress : UILongPressGestureRecognizer {
@public
}
- (BOOL)canPreventGestureRecognizer:(id)arg1; // IMP: 0x0ce730
@end

// Binary Class Addr: 0x8812b8 | Module: TKKS/Core | Size: 672 bytes
@interface TKKSHomepageDockState : NSObject <UITabBarDelegate, UIGestureRecognizerDelegate> {
@public
    BOOL _systemTabShowsTitles; // +0x8 (1B)
    BOOL _systemHasAvatar; // +0x9 (1B)
    BOOL _systemTabNeedsSelection; // +0xa (1B)
    BOOL _sidebarReturnPresentation; // +0xb (1B)
    BOOL _presentationAwaitingFrame; // +0xc (1B)
    BOOL _useFallbackForPresentation; // +0xd (1B)
    BOOL _platterAcceptsGlassEffect; // +0xe (1B)
    BOOL _platterMaterialCheckQueued; // +0xf (1B)
    BOOL _idleCollapsed; // +0x10 (1B)
    BOOL _gyroRightSide; // +0x11 (1B)
    BOOL _lastDockLightMode; // +0x12 (1B)
    BOOL _avatarCollapsed; // +0x13 (1B)
    BOOL _avatarMoving; // +0x14 (1B)
    BOOL _avatarStandalone; // +0x15 (1B)
    BOOL _applied; // +0x16 (1B)
    BOOL _pending; // +0x17 (1B)
    BOOL _applying; // +0x18 (1B)
    BOOL _ownsDockClipping; // +0x19 (1B)
    UIViewController *_tabController; // +0x20 (8B)
    UIViewController *_progressOwner; // +0x28 (8B)
    UIView *_bar; // +0x30 (8B)
    UIView *_selectedNativeButton; // +0x38 (8B)
    UIView *_displayedButton; // +0x40 (8B)
    NSArray *_systemTabButtons; // +0x48 (8B)
    NSArray *_systemTabChoices; // +0x50 (8B)
    NSInteger _syncedDouyinIndex; // +0x58 (8B)
    UIView *_syncedDouyinButton; // +0x60 (8B)
    NSString *_lastSyncedChoiceID; // +0x68 (8B)
    UIView *_lastSystemTapButton; // +0x70 (8B)
    double _lastSystemTapTime; // +0x78 (8B)
    NSMutableArray *_fallbackTabButtons; // +0x80 (8B)
    NSArray *_fallbackNativeButtons; // +0x88 (8B)
    NSArray *_fallbackChoices; // +0x90 (8B)
    UIView *_lastFallbackTapButton; // +0x98 (8B)
    double _lastFallbackTapTime; // +0xa0 (8B)
    UIView *_pressedSystemTab; // +0xa8 (8B)
    TKKSSystemDockBar *_systemDock; // +0xb0 (8B)
    TKKSDockPresentationView *_dockPresentation; // +0xb8 (8B)
    CALayer *_dockRevealMask; // +0xc0 (8B)
    UIViewController *_chatCover; // +0xc8 (8B)
    UIViewController *_sidebarCover; // +0xd0 (8B)
    NSMapTable *_sidebarSnapshotMasks; // +0xd8 (8B)
    NSUInteger _presentationReadyFrames; // +0xe0 (8B)
    NSUInteger _presentationFrameAttempts; // +0xe8 (8B)
    CADisplayLink *_presentationDisplayLink; // +0xf0 (8B)
    TKKSOrbitalRimGlowView *_systemRim; // +0xf8 (8B)
    TKKSOrbitalRimGlowView *_groupRim; // +0x100 (8B)
    UIView *_styledPlatter; // +0x108 (8B)
    UIVisualEffectView *_platterBackgroundEffectView; // +0x110 (8B)
    UIVisualEffect *_requestedPlatterEffect; // +0x118 (8B)
    UIWindow *_registeredDockWindow; // +0x120 (8B)
    NSInteger _systemDockSpacing; // +0x128 (8B)
    double _systemArtworkWidthFactor; // +0x130 (8B)
    NSMapTable *_systemOriginalMasks; // +0x138 (8B)
    NSMapTable *_systemOriginalInteraction; // +0x140 (8B)
    TKKSGlassCardView *_navigation; // +0x148 (8B)
    TKKSGlassCardView *_selection; // +0x150 (8B)
    TKKSGlassCardView *_publish; // +0x158 (8B)
    UIImageView *_plusGlyph; // +0x160 (8B)
    UIImageView *_publishAvatarView; // +0x168 (8B)
    NSString *_publishAvatarURL; // +0x170 (8B)
    UIButton *_publishControl; // +0x178 (8B)
    UIView *_nativePublishButton; // +0x180 (8B)
    UIView *_nativeProfileButton; // +0x188 (8B)
    UIButton *_idleCollapseBtn; // +0x190 (8B)
    TKKSGlassCardView *_idleCollapseGlass; // +0x198 (8B)
    UIImageView *_idleCollapseIconView; // +0x1a0 (8B)
    UIImageView *_idleCollapseAvatarView; // +0x1a8 (8B)
    NSTimer *_idleShrinkTimer; // +0x1b0 (8B)
    CMMotionManager *_idleMotionManager; // +0x1b8 (8B)
    double _lastDockFloorY; // +0x1c0 (8B)
    UIButton *_avatarControl; // +0x1c8 (8B)
    TKKSGlassCardView *_avatarGlass; // +0x1d0 (8B)
    UIImageView *_avatarImage; // +0x1d8 (8B)
    NSString *_avatarURL; // +0x1e0 (8B)
    NSUInteger _avatarAnimation; // +0x1e8 (8B)
    double _columnHandoffUntil; // +0x1f0 (8B)
    UIView *_columnDockSnapshot; // +0x1f8 (8B)
    NSMapTable *_columnSnapshotMasks; // +0x200 (8B)
    UIColor *_nativeBarColor; // +0x208 (8B)
    NSMapTable *_backgroundHidden; // +0x210 (8B)
    NSMapTable *_nativeFrames; // +0x218 (8B)
    NSMapTable *_appliedFrames; // +0x220 (8B)
    NSHashTable *_maskedTabs; // +0x228 (8B)
    NSMapTable *_tabIcons; // +0x230 (8B)
    NSString *_lastReport; // +0x238 (8B)
    CGPoint _systemPressOrigin; // +0x240 (16B)
    CGSize _systemDockParentSize; // +0x250 (16B)
    CGRect _progressFrameInWindow; // +0x260 (32B)
    CGRect _systemDockTarget; // +0x280 (32B)
}
@property (nonatomic, weak) UIViewController *tabController;
@property (nonatomic, weak) UIViewController *progressOwner;
@property (nonatomic) CGRect progressFrameInWindow;
@property (nonatomic, weak) UIView *bar;
@property (nonatomic, weak) UIView *selectedNativeButton;
@property (nonatomic, weak) UIView *displayedButton;
@property (nonatomic, copy) NSArray *systemTabButtons;
@property (nonatomic, copy) NSArray *systemTabChoices;
@property (nonatomic) BOOL systemTabShowsTitles;
@property (nonatomic) BOOL systemHasAvatar;
@property (nonatomic) BOOL systemTabNeedsSelection;
@property (nonatomic) NSInteger syncedDouyinIndex;
@property (nonatomic, weak) UIView *syncedDouyinButton;
@property (nonatomic, copy) NSString *lastSyncedChoiceID;
@property (nonatomic, weak) UIView *lastSystemTapButton;
@property (nonatomic) double lastSystemTapTime;
@property (nonatomic, strong) NSMutableArray *fallbackTabButtons;
@property (nonatomic, copy) NSArray *fallbackNativeButtons;
@property (nonatomic, copy) NSArray *fallbackChoices;
@property (nonatomic, weak) UIView *lastFallbackTapButton;
@property (nonatomic) double lastFallbackTapTime;
@property (nonatomic, weak) UIView *pressedSystemTab;
@property (nonatomic) CGPoint systemPressOrigin;
@property (nonatomic, strong) TKKSSystemDockBar *systemDock;
@property (nonatomic, strong) TKKSDockPresentationView *dockPresentation;
@property (nonatomic, strong) CALayer *dockRevealMask;
@property (nonatomic, weak) UIViewController *chatCover;
@property (nonatomic, weak) UIViewController *sidebarCover;
@property (nonatomic) BOOL sidebarReturnPresentation;
@property (nonatomic, strong) NSMapTable *sidebarSnapshotMasks;
@property (nonatomic) BOOL presentationAwaitingFrame;
@property (nonatomic) BOOL useFallbackForPresentation;
@property (nonatomic) NSUInteger presentationReadyFrames;
@property (nonatomic) NSUInteger presentationFrameAttempts;
@property (nonatomic, strong) CADisplayLink *presentationDisplayLink;
@property (nonatomic, strong) TKKSOrbitalRimGlowView *systemRim;
@property (nonatomic, strong) TKKSOrbitalRimGlowView *groupRim;
@property (nonatomic, weak) UIView *styledPlatter;
@property (nonatomic) BOOL platterAcceptsGlassEffect;
@property (nonatomic) BOOL platterMaterialCheckQueued;
@property (nonatomic, weak) UIVisualEffectView *platterBackgroundEffectView;
@property (nonatomic, strong) UIVisualEffect *requestedPlatterEffect;
@property (nonatomic, weak) UIWindow *registeredDockWindow;
@property (nonatomic) CGRect systemDockTarget;
@property (nonatomic) CGSize systemDockParentSize;
@property (nonatomic) NSInteger systemDockSpacing;
@property (nonatomic) double systemArtworkWidthFactor;
@property (nonatomic, strong) NSMapTable *systemOriginalMasks;
@property (nonatomic, strong) NSMapTable *systemOriginalInteraction;
@property (nonatomic, strong) TKKSGlassCardView *navigation;
@property (nonatomic, strong) TKKSGlassCardView *selection;
@property (nonatomic, strong) TKKSGlassCardView *publish;
@property (nonatomic, strong) UIImageView *plusGlyph;
@property (nonatomic, strong) UIImageView *publishAvatarView;
@property (nonatomic, copy) NSString *publishAvatarURL;
@property (nonatomic, strong) UIButton *publishControl;
@property (nonatomic, weak) UIView *nativePublishButton;
@property (nonatomic, weak) UIView *nativeProfileButton;
@property (nonatomic, strong) UIButton *idleCollapseBtn;
@property (nonatomic, strong) TKKSGlassCardView *idleCollapseGlass;
@property (nonatomic, strong) UIImageView *idleCollapseIconView;
@property (nonatomic, strong) UIImageView *idleCollapseAvatarView;
@property (nonatomic, strong) NSTimer *idleShrinkTimer;
@property (nonatomic) BOOL idleCollapsed;
@property (nonatomic, strong) CMMotionManager *idleMotionManager;
@property (nonatomic) BOOL gyroRightSide;
@property (nonatomic) double lastDockFloorY;
@property (nonatomic) BOOL lastDockLightMode;
@property (nonatomic, strong) UIButton *avatarControl;
@property (nonatomic, strong) TKKSGlassCardView *avatarGlass;
@property (nonatomic, strong) UIImageView *avatarImage;
@property (nonatomic, copy) NSString *avatarURL;
@property (nonatomic) BOOL avatarCollapsed;
@property (nonatomic) BOOL avatarMoving;
@property (nonatomic) BOOL avatarStandalone;
@property (nonatomic) NSUInteger avatarAnimation;
@property (nonatomic) double columnHandoffUntil;
@property (nonatomic, weak) UIView *columnDockSnapshot;
@property (nonatomic, strong) NSMapTable *columnSnapshotMasks;
@property (nonatomic, strong) UIColor *nativeBarColor;
@property (nonatomic, strong) NSMapTable *backgroundHidden;
@property (nonatomic, strong) NSMapTable *nativeFrames;
@property (nonatomic, strong) NSMapTable *appliedFrames;
@property (nonatomic, strong) NSHashTable *maskedTabs;
@property (nonatomic, strong) NSMapTable *tabIcons;
@property (nonatomic) BOOL applied;
@property (nonatomic) BOOL pending;
@property (nonatomic) BOOL applying;
@property (nonatomic) BOOL ownsDockClipping;
@property (nonatomic, copy) NSString *lastReport;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)init; // IMP: 0x0ce734
- (void)dealloc; // IMP: 0x0ce8b4
- (void)homeDockSettingsChanged:(id)arg1; // IMP: 0x0ce938
- (void)restoreNativeDockFrameForButton:(id)arg1; // IMP: 0x0ce9a4
- (void)loadLoginAvatarIntoImageView:(id)arg1 urlCache:(id *)arg2; // IMP: 0x0cea84
- (void)triggerNativeTabButton:(id)arg1; // IMP: 0x0cec50
- (void)publishFromDock; // IMP: 0x0ced18
- (void)handlePublishTouchDown; // IMP: 0x0ceee8
- (void)handlePublishTouchUp; // IMP: 0x0cefdc
- (void)pressDockPublish:(id)arg1; // IMP: 0x0cf0c8
- (BOOL)resolvedIdleCollapseOnRight; // IMP: 0x0cf1ec
- (CGRect)idleCollapsePillFrameInBar:(id)arg1; // IMP: 0x0cf26c
- (void)syncIdleGyroMonitoring; // IMP: 0x0cf324
- (void)updateIdleCollapsePillAppearance:(BOOL)arg1; // IMP: 0x0cf4f0
- (void)resetIdleShrinkTimer; // IMP: 0x0cfb38
- (void)handleIdleCollapsePillTap; // IMP: 0x0cfc04
- (void)setIdleDockCollapsed:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x0cfc2c
- (id)expandedDockViews; // IMP: 0x0d0148
- (void)animateDockExpansionFrom:(CGPoint)arg1 duration:(double)arg2; // IMP: 0x0d0448
- (void)toggleDockAvatar; // IMP: 0x0d08e0
- (void)updateDockAvatarInFrame:(CGRect)arg1 light:(BOOL)arg2; // IMP: 0x0d0c08
- (void)syncGroupRimInBar:(id)arg1 frame:(CGRect)arg2 light:(BOOL)arg3; // IMP: 0x0d1184
- (void)updateDockPresentationMask; // IMP: 0x0d12b0
- (void)stopDockPresentationFrames; // IMP: 0x0d141c
- (void)coverDockForChat:(id)arg1; // IMP: 0x0d1460
- (void)resumeDockAfterChat; // IMP: 0x0d1550
- (void)coverDockForSidebar:(id)arg1; // IMP: 0x0d15a4
- (void)resumeDockAfterSidebar:(id)arg1; // IMP: 0x0d1600
- (void)maskSidebarDockSnapshot:(id)arg1 cutout:(CGRect)arg2; // IMP: 0x0d165c
- (void)excludeDockFromSidebarHomeSnapshot:(id)arg1; // IMP: 0x0d188c
- (void)presentDockOnDisplayFrame:(id)arg1; // IMP: 0x0d1bd0
- (void)queueDockPresentationFrames; // IMP: 0x0d1edc
- (void)restoreDock; // IMP: 0x0d2098
- (void)placeHomeButton:(id)arg1 frame:(CGRect)arg2; // IMP: 0x0d299c
- (void)preparePlatesInBar:(id)arg1; // IMP: 0x0d2ad0
- (void)restoreSystemTabMaskForButton:(id)arg1; // IMP: 0x0d36c0
- (void)restoreSystemTabMasks; // IMP: 0x0d3820
- (void)maskNativeDockButton:(id)arg1; // IMP: 0x0d38c0
- (void)deactivateSystemDock; // IMP: 0x0d3a70
- (void)syncSystemBadgeForButton:(id)arg1; // IMP: 0x0d3b5c
- (id)systemTabAtGesture:(id)arg1; // IMP: 0x0d3cf0
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x0d3e5c
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x0d3e98
- (void)forwardStationarySystemPress:(id)arg1; // IMP: 0x0d3f68
- (void)beginColumnDockHandoff; // IMP: 0x0d40bc
- (BOOL)keepsDockDuringColumnHandoff; // IMP: 0x0d413c
- (void)maskReplacedDockButtonIfNeeded:(id)arg1; // IMP: 0x0d41e4
- (void)hideColumnDockSnapshot:(id)arg1; // IMP: 0x0d42c8
- (void)tabBar:(id)arg1 didSelectItem:(id)arg2; // IMP: 0x0d451c
- (void)handleFallbackTabTap:(id)arg1; // IMP: 0x0d4834
- (void)handleFallbackTabLongPress:(id)arg1; // IMP: 0x0d4ab4
- (void)updateFallbackProxyTabs:(id)arg1 choices:(id)arg2 navigationFrame:(CGRect)arg3 layoutCount:(NSUInteger)arg4 slotOffset:(NSUInteger)arg5 selectedIdx:(NSUInteger)arg6 showsTitles:(BOOL)arg7 light:(BOOL)arg8 hidden:(BOOL)arg9; // IMP: 0x0d4b98
- (void)installClearEffectOnPlatter:(id)arg1; // IMP: 0x0d57c4
- (void)applyHomeCapsuleMaterial:(id)arg1 refresh:(BOOL)arg2; // IMP: 0x0d5990
- (BOOL)prepareSystemDock:(id)arg1 choices:(id)arg2 frame:(CGRect)arg3 compactFrame:(CGRect)arg4 spacing:(NSInteger)arg5 light:(BOOL)arg6 showsTitles:(BOOL)arg7 hasAvatar:(BOOL)arg8; // IMP: 0x0d5aa4
- (void)reportDock:(id)arg1; // IMP: 0x0d6d48
- (id)dockBackdropLightForButtons:(id)arg1 choices:(id)arg2; // IMP: 0x0d6da4
- (BOOL)sync; // IMP: 0x0d7110
- (void)scheduleDock; // IMP: 0x0d7f84
- (id)tabController; // IMP: 0x0d7fd8
- (void)setTabController:(id)arg1; // IMP: 0x0d7fec
- (id)progressOwner; // IMP: 0x0d7ff0
- (void)setProgressOwner:(id)arg1; // IMP: 0x0d8004
- (CGRect)progressFrameInWindow; // IMP: 0x0d8008
- (void)setProgressFrameInWindow:(CGRect)arg1; // IMP: 0x0d800c
- (id)bar; // IMP: 0x0d8010
- (void)setBar:(id)arg1; // IMP: 0x0d8024
- (id)selectedNativeButton; // IMP: 0x0d8028
- (void)setSelectedNativeButton:(id)arg1; // IMP: 0x0d803c
- (id)displayedButton; // IMP: 0x0d8040
- (void)setDisplayedButton:(id)arg1; // IMP: 0x0d8054
- (id)systemTabButtons; // IMP: 0x0d8058
- (void)setSystemTabButtons:(id)arg1; // IMP: 0x0d805c
- (id)systemTabChoices; // IMP: 0x0d8060
- (void)setSystemTabChoices:(id)arg1; // IMP: 0x0d8064
- (BOOL)systemTabShowsTitles; // IMP: 0x0d8068
- (void)setSystemTabShowsTitles:(BOOL)arg1; // IMP: 0x0d806c
- (BOOL)systemHasAvatar; // IMP: 0x0d8070
- (void)setSystemHasAvatar:(BOOL)arg1; // IMP: 0x0d8074
- (BOOL)systemTabNeedsSelection; // IMP: 0x0d8078
- (void)setSystemTabNeedsSelection:(BOOL)arg1; // IMP: 0x0d807c
- (NSInteger)syncedDouyinIndex; // IMP: 0x0d8080
- (void)setSyncedDouyinIndex:(NSInteger)arg1; // IMP: 0x0d8084
- (id)syncedDouyinButton; // IMP: 0x0d8088
- (void)setSyncedDouyinButton:(id)arg1; // IMP: 0x0d809c
- (id)lastSyncedChoiceID; // IMP: 0x0d80a0
- (void)setLastSyncedChoiceID:(id)arg1; // IMP: 0x0d80a4
- (id)lastSystemTapButton; // IMP: 0x0d80a8
- (void)setLastSystemTapButton:(id)arg1; // IMP: 0x0d80bc
- (double)lastSystemTapTime; // IMP: 0x0d80c0
- (void)setLastSystemTapTime:(double)arg1; // IMP: 0x0d80c4
- (id)fallbackTabButtons; // IMP: 0x0d80c8
- (void)setFallbackTabButtons:(id)arg1; // IMP: 0x0d80cc
- (id)fallbackNativeButtons; // IMP: 0x0d80e8
- (void)setFallbackNativeButtons:(id)arg1; // IMP: 0x0d80ec
- (id)fallbackChoices; // IMP: 0x0d80f0
- (void)setFallbackChoices:(id)arg1; // IMP: 0x0d80f4
- (id)lastFallbackTapButton; // IMP: 0x0d80f8
- (void)setLastFallbackTapButton:(id)arg1; // IMP: 0x0d810c
- (double)lastFallbackTapTime; // IMP: 0x0d8110
- (void)setLastFallbackTapTime:(double)arg1; // IMP: 0x0d8114
- (id)pressedSystemTab; // IMP: 0x0d8118
- (void)setPressedSystemTab:(id)arg1; // IMP: 0x0d812c
- (CGPoint)systemPressOrigin; // IMP: 0x0d8130
- (void)setSystemPressOrigin:(CGPoint)arg1; // IMP: 0x0d813c
- (id)systemDock; // IMP: 0x0d8148
- (void)setSystemDock:(id)arg1; // IMP: 0x0d814c
- (id)dockPresentation; // IMP: 0x0d8168
- (void)setDockPresentation:(id)arg1; // IMP: 0x0d816c
- (id)dockRevealMask; // IMP: 0x0d8188
- (void)setDockRevealMask:(id)arg1; // IMP: 0x0d818c
- (id)chatCover; // IMP: 0x0d81a8
- (void)setChatCover:(id)arg1; // IMP: 0x0d81c0
- (id)sidebarCover; // IMP: 0x0d81c4
- (void)setSidebarCover:(id)arg1; // IMP: 0x0d81dc
- (BOOL)sidebarReturnPresentation; // IMP: 0x0d81e8
- (void)setSidebarReturnPresentation:(BOOL)arg1; // IMP: 0x0d81ec
- (id)sidebarSnapshotMasks; // IMP: 0x0d81f0
- (void)setSidebarSnapshotMasks:(id)arg1; // IMP: 0x0d81f4
- (BOOL)presentationAwaitingFrame; // IMP: 0x0d8210
- (void)setPresentationAwaitingFrame:(BOOL)arg1; // IMP: 0x0d8214
- (BOOL)useFallbackForPresentation; // IMP: 0x0d8218
- (void)setUseFallbackForPresentation:(BOOL)arg1; // IMP: 0x0d821c
- (NSUInteger)presentationReadyFrames; // IMP: 0x0d8220
- (void)setPresentationReadyFrames:(NSUInteger)arg1; // IMP: 0x0d8224
- (NSUInteger)presentationFrameAttempts; // IMP: 0x0d8228
- (void)setPresentationFrameAttempts:(NSUInteger)arg1; // IMP: 0x0d822c
- (id)presentationDisplayLink; // IMP: 0x0d8230
- (void)setPresentationDisplayLink:(id)arg1; // IMP: 0x0d8234
- (id)systemRim; // IMP: 0x0d8250
- (void)setSystemRim:(id)arg1; // IMP: 0x0d8254
- (id)groupRim; // IMP: 0x0d8270
- (void)setGroupRim:(id)arg1; // IMP: 0x0d8274
- (id)styledPlatter; // IMP: 0x0d8290
- (void)setStyledPlatter:(id)arg1; // IMP: 0x0d82a4
- (BOOL)platterAcceptsGlassEffect; // IMP: 0x0d82a8
- (void)setPlatterAcceptsGlassEffect:(BOOL)arg1; // IMP: 0x0d82ac
- (BOOL)platterMaterialCheckQueued; // IMP: 0x0d82b0
- (void)setPlatterMaterialCheckQueued:(BOOL)arg1; // IMP: 0x0d82b4
- (id)platterBackgroundEffectView; // IMP: 0x0d82b8
- (void)setPlatterBackgroundEffectView:(id)arg1; // IMP: 0x0d82d0
- (id)requestedPlatterEffect; // IMP: 0x0d82dc
- (void)setRequestedPlatterEffect:(id)arg1; // IMP: 0x0d82e0
- (id)registeredDockWindow; // IMP: 0x0d82fc
- (void)setRegisteredDockWindow:(id)arg1; // IMP: 0x0d8314
- (CGRect)systemDockTarget; // IMP: 0x0d8320
- (void)setSystemDockTarget:(CGRect)arg1; // IMP: 0x0d8324
- (CGSize)systemDockParentSize; // IMP: 0x0d8328
- (void)setSystemDockParentSize:(CGSize)arg1; // IMP: 0x0d8334
- (NSInteger)systemDockSpacing; // IMP: 0x0d8340
- (void)setSystemDockSpacing:(NSInteger)arg1; // IMP: 0x0d8344
- (double)systemArtworkWidthFactor; // IMP: 0x0d834c
- (void)setSystemArtworkWidthFactor:(double)arg1; // IMP: 0x0d8350
- (id)systemOriginalMasks; // IMP: 0x0d8354
- (void)setSystemOriginalMasks:(id)arg1; // IMP: 0x0d8358
- (id)systemOriginalInteraction; // IMP: 0x0d8378
- (void)setSystemOriginalInteraction:(id)arg1; // IMP: 0x0d837c
- (id)navigation; // IMP: 0x0d839c
- (void)setNavigation:(id)arg1; // IMP: 0x0d83a0
- (id)selection; // IMP: 0x0d83c0
- (void)setSelection:(id)arg1; // IMP: 0x0d83c4
- (id)publish; // IMP: 0x0d83e4
- (void)setPublish:(id)arg1; // IMP: 0x0d83e8
- (id)plusGlyph; // IMP: 0x0d8408
- (void)setPlusGlyph:(id)arg1; // IMP: 0x0d840c
- (id)publishAvatarView; // IMP: 0x0d842c
- (void)setPublishAvatarView:(id)arg1; // IMP: 0x0d8430
- (id)publishAvatarURL; // IMP: 0x0d8450
- (void)setPublishAvatarURL:(id)arg1; // IMP: 0x0d8458
- (id)publishControl; // IMP: 0x0d8460
- (void)setPublishControl:(id)arg1; // IMP: 0x0d8468
- (id)nativePublishButton; // IMP: 0x0d8488
- (void)setNativePublishButton:(id)arg1; // IMP: 0x0d84a0
- (id)nativeProfileButton; // IMP: 0x0d84ac
- (void)setNativeProfileButton:(id)arg1; // IMP: 0x0d84c4
- (id)idleCollapseBtn; // IMP: 0x0d84d0
- (void)setIdleCollapseBtn:(id)arg1; // IMP: 0x0d84d4
- (id)idleCollapseGlass; // IMP: 0x0d84f4
- (void)setIdleCollapseGlass:(id)arg1; // IMP: 0x0d84f8
- (id)idleCollapseIconView; // IMP: 0x0d8518
- (void)setIdleCollapseIconView:(id)arg1; // IMP: 0x0d8520
- (id)idleCollapseAvatarView; // IMP: 0x0d8540
- (void)setIdleCollapseAvatarView:(id)arg1; // IMP: 0x0d8544
- (id)idleShrinkTimer; // IMP: 0x0d8564
- (void)setIdleShrinkTimer:(id)arg1; // IMP: 0x0d8568
- (BOOL)idleCollapsed; // IMP: 0x0d8588
- (void)setIdleCollapsed:(BOOL)arg1; // IMP: 0x0d858c
- (id)idleMotionManager; // IMP: 0x0d8590
- (void)setIdleMotionManager:(id)arg1; // IMP: 0x0d8594
- (BOOL)gyroRightSide; // IMP: 0x0d85b4
- (void)setGyroRightSide:(BOOL)arg1; // IMP: 0x0d85b8
- (double)lastDockFloorY; // IMP: 0x0d85bc
- (void)setLastDockFloorY:(double)arg1; // IMP: 0x0d85c4
- (BOOL)lastDockLightMode; // IMP: 0x0d85cc
- (void)setLastDockLightMode:(BOOL)arg1; // IMP: 0x0d85d0
- (id)avatarControl; // IMP: 0x0d85d4
- (void)setAvatarControl:(id)arg1; // IMP: 0x0d85dc
- (id)avatarGlass; // IMP: 0x0d85fc
- (void)setAvatarGlass:(id)arg1; // IMP: 0x0d8604
- (id)avatarImage; // IMP: 0x0d8624
- (void)setAvatarImage:(id)arg1; // IMP: 0x0d862c
- (id)avatarURL; // IMP: 0x0d864c
- (void)setAvatarURL:(id)arg1; // IMP: 0x0d8654
- (BOOL)avatarCollapsed; // IMP: 0x0d865c
- (void)setAvatarCollapsed:(BOOL)arg1; // IMP: 0x0d8660
- (BOOL)avatarMoving; // IMP: 0x0d8664
- (void)setAvatarMoving:(BOOL)arg1; // IMP: 0x0d8668
- (BOOL)avatarStandalone; // IMP: 0x0d866c
- (void)setAvatarStandalone:(BOOL)arg1; // IMP: 0x0d8670
- (NSUInteger)avatarAnimation; // IMP: 0x0d8674
- (void)setAvatarAnimation:(NSUInteger)arg1; // IMP: 0x0d867c
- (double)columnHandoffUntil; // IMP: 0x0d8684
- (void)setColumnHandoffUntil:(double)arg1; // IMP: 0x0d868c
- (id)columnDockSnapshot; // IMP: 0x0d8694
- (void)setColumnDockSnapshot:(id)arg1; // IMP: 0x0d86ac
- (id)columnSnapshotMasks; // IMP: 0x0d86b8
- (void)setColumnSnapshotMasks:(id)arg1; // IMP: 0x0d86c0
- (id)nativeBarColor; // IMP: 0x0d86e0
- (void)setNativeBarColor:(id)arg1; // IMP: 0x0d86e8
- (id)backgroundHidden; // IMP: 0x0d8708
- (void)setBackgroundHidden:(id)arg1; // IMP: 0x0d8710
- (id)nativeFrames; // IMP: 0x0d8730
- (void)setNativeFrames:(id)arg1; // IMP: 0x0d8738
- (id)appliedFrames; // IMP: 0x0d8758
- (void)setAppliedFrames:(id)arg1; // IMP: 0x0d8760
- (id)maskedTabs; // IMP: 0x0d8780
- (void)setMaskedTabs:(id)arg1; // IMP: 0x0d8788
- (id)tabIcons; // IMP: 0x0d87a8
- (void)setTabIcons:(id)arg1; // IMP: 0x0d87b0
- (BOOL)applied; // IMP: 0x0d87d0
- (void)setApplied:(BOOL)arg1; // IMP: 0x0d87d4
- (BOOL)pending; // IMP: 0x0d87d8
- (void)setPending:(BOOL)arg1; // IMP: 0x0d87dc
- (BOOL)applying; // IMP: 0x0d87e0
- (void)setApplying:(BOOL)arg1; // IMP: 0x0d87e8
- (BOOL)ownsDockClipping; // IMP: 0x0d87f0
- (void)setOwnsDockClipping:(BOOL)arg1; // IMP: 0x0d87f8
- (id)lastReport; // IMP: 0x0d8800
- (void)setLastReport:(id)arg1; // IMP: 0x0d8808
@end

// Binary Class Addr: 0x881308 | Module: TKKS/Core | Size: 48 bytes
@interface TKKSFullScreenBar : NSObject {
@public
    BOOL _active; // +0x8 (1B)
    UIView *_bar; // +0x10 (8B)
    UIViewController *_tabs; // +0x18 (8B)
    NSHashTable *_hiddenViews; // +0x20 (8B)
    UIColor *_nativeColor; // +0x28 (8B)
}
@property (nonatomic, weak) UIView *bar;
@property (nonatomic, weak) UIViewController *tabs;
@property (nonatomic, strong) NSHashTable *hiddenViews;
@property (nonatomic, strong) UIColor *nativeColor;
@property (nonatomic) BOOL active;
- (id)init; // IMP: 0x0ddbcc
- (void)changed:(id)arg1; // IMP: 0x0ddc44
- (void)update:(id)arg1; // IMP: 0x0ddc4c
- (id)bar; // IMP: 0x0de0d4
- (void)setBar:(id)arg1; // IMP: 0x0de0e8
- (id)tabs; // IMP: 0x0de0ec
- (void)setTabs:(id)arg1; // IMP: 0x0de100
- (id)hiddenViews; // IMP: 0x0de104
- (void)setHiddenViews:(id)arg1; // IMP: 0x0de108
- (id)nativeColor; // IMP: 0x0de124
- (void)setNativeColor:(id)arg1; // IMP: 0x0de128
- (BOOL)active; // IMP: 0x0de144
- (void)setActive:(BOOL)arg1; // IMP: 0x0de148
@end

// Binary Class Addr: 0x881380 | Module: TKKS/Profile | Size: 352 bytes
@interface TKKSUserDetailCoordinator : NSObject <TKKSUserDetailNavBarDelegate, TKKSUserDetailHeaderDelegate, TKKSProfileTabPillBarDelegate> {
@public
    BOOL _refreshScheduled; // +0x8 (1B)
    BOOL _didLogReady; // +0x9 (1B)
    BOOL _fullUserLoaded; // +0xa (1B)
    BOOL _didSyncSegmentAfterLoad; // +0xb (1B)
    UIViewController *_detailVC; // +0x10 (8B)
    UIViewController *_headerContainerVC; // +0x18 (8B)
    UIViewController *_tabListVC; // +0x20 (8B)
    UIView *_nativeSegmentView; // +0x28 (8B)
    id _backItemController; // +0x30 (8B)
    id _searchItemController; // +0x38 (8B)
    id _moreFuncItemController; // +0x40 (8B)
    id _followSectionController; // +0x48 (8B)
    UIView *_followAreaView; // +0x50 (8B)
    UIView *_nativeFollowButton; // +0x58 (8B)
    UIView *_nativeMessageButton; // +0x60 (8B)
    UIView *_nativeRecommendButton; // +0x68 (8B)
    UIView *_nativeUrgeButton; // +0x70 (8B)
    UIView *_nativeAvatarCell; // +0x78 (8B)
    id _nativeAvatarSectionController; // +0x80 (8B)
    id _socialStatisticSectionController; // +0x88 (8B)
    UIView *_socialStatisticView; // +0x90 (8B)
    id _praiseComponent; // +0x98 (8B)
    id _followStatComponent; // +0xa0 (8B)
    id _fansComponent; // +0xa8 (8B)
    id _nativeExtensionContainer; // +0xb0 (8B)
    id _nativeExtensionPageHost; // +0xb8 (8B)
    NSArray *_extensionCardModels; // +0xc0 (8B)
    TKKSUserDetailExtensionPopoverView *_extensionPopover; // +0xc8 (8B)
    double _lastScrollTopY; // +0xd0 (8B)
    double _popoverAnchorScrollTopY; // +0xd8 (8B)
    NSArray *_harvestedNativeTags; // +0xe0 (8B)
    NSString *_harvestedFollowTitle; // +0xe8 (8B)
    NSString *_harvestedCoverURL; // +0xf0 (8B)
    UIImage *_harvestedCoverImage; // +0xf8 (8B)
    UIImage *_harvestedAvatarImage; // +0x100 (8B)
    TKKSUserDetailBackdropView *_backdropView; // +0x108 (8B)
    TKKSFeatherMistView *_topFeatherMist; // +0x110 (8B)
    TKKSFeatherMistView *_bottomFeatherMist; // +0x118 (8B)
    TKKSUserDetailNavBar *_navBar; // +0x120 (8B)
    TKKSUserDetailHeaderView *_headerView; // +0x128 (8B)
    TKKSProfileTabPillBar *_tabPillBar; // +0x130 (8B)
    TKKSUserDetailSnapshot *_lastSnapshot; // +0x138 (8B)
    double _lastAppliedHeaderHeight; // +0x140 (8B)
    NSInteger _pendingSelectedTabIndex; // +0x148 (8B)
    double _pendingSelectedTabUntil; // +0x150 (8B)
    NSString *_lastLoadedUserID; // +0x158 (8B)
}
@property (nonatomic, weak) UIViewController *detailVC;
@property (nonatomic, weak) UIViewController *headerContainerVC;
@property (nonatomic, weak) UIViewController *tabListVC;
@property (nonatomic, weak) UIView *nativeSegmentView;
@property (nonatomic, weak) id backItemController;
@property (nonatomic, weak) id searchItemController;
@property (nonatomic, weak) id moreFuncItemController;
@property (nonatomic, weak) id followSectionController;
@property (nonatomic, weak) UIView *followAreaView;
@property (nonatomic, weak) UIView *nativeFollowButton;
@property (nonatomic, weak) UIView *nativeMessageButton;
@property (nonatomic, weak) UIView *nativeRecommendButton;
@property (nonatomic, weak) UIView *nativeUrgeButton;
@property (nonatomic, weak) UIView *nativeAvatarCell;
@property (nonatomic, weak) id nativeAvatarSectionController;
@property (nonatomic, weak) id socialStatisticSectionController;
@property (nonatomic, weak) UIView *socialStatisticView;
@property (nonatomic, weak) id praiseComponent;
@property (nonatomic, weak) id followStatComponent;
@property (nonatomic, weak) id fansComponent;
@property (nonatomic, weak) id nativeExtensionContainer;
@property (nonatomic, weak) id nativeExtensionPageHost;
@property (nonatomic, copy) NSArray *extensionCardModels;
@property (nonatomic, strong) TKKSUserDetailExtensionPopoverView *extensionPopover;
@property (nonatomic) double lastScrollTopY;
@property (nonatomic) double popoverAnchorScrollTopY;
@property (nonatomic, copy) NSArray *harvestedNativeTags;
@property (nonatomic, copy) NSString *harvestedFollowTitle;
@property (nonatomic, copy) NSString *harvestedCoverURL;
@property (nonatomic, strong) UIImage *harvestedCoverImage;
@property (nonatomic, strong) UIImage *harvestedAvatarImage;
@property (nonatomic, strong) TKKSUserDetailBackdropView *backdropView;
@property (nonatomic, strong) TKKSFeatherMistView *topFeatherMist;
@property (nonatomic, strong) TKKSFeatherMistView *bottomFeatherMist;
@property (nonatomic, strong) TKKSUserDetailNavBar *navBar;
@property (nonatomic, strong) TKKSUserDetailHeaderView *headerView;
@property (nonatomic, strong) TKKSProfileTabPillBar *tabPillBar;
@property (nonatomic, strong) TKKSUserDetailSnapshot *lastSnapshot;
@property (nonatomic) BOOL refreshScheduled;
@property (nonatomic) double lastAppliedHeaderHeight;
@property (nonatomic) NSInteger pendingSelectedTabIndex;
@property (nonatomic) double pendingSelectedTabUntil;
@property (nonatomic) BOOL didLogReady;
@property (nonatomic) BOOL fullUserLoaded;
@property (nonatomic) BOOL didSyncSegmentAfterLoad;
@property (nonatomic, copy) NSString *lastLoadedUserID;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithDetailVC:(id)arg1; // IMP: 0x0e4e90
- (BOOL)isEnabled; // IMP: 0x0e4f2c
- (void)scheduleRefreshUI; // IMP: 0x0e4f64
- (id)findChildVCOfClassName:(id)arg1 underVC:(id)arg2 depth:(NSInteger)arg3; // IMP: 0x0e4fc0
- (id)findSubviewContainingClassName:(id)arg1 inView:(id)arg2 depth:(NSInteger)arg3; // IMP: 0x0e50a4
- (void)clearBackgroundsInView:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0e518c
- (void)restoreBackgroundsInView:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0e52f4
- (void)scanNativeNavUrgeButtonInRoot:(id)arg1; // IMP: 0x0e53b8
- (id)findUrgeButtonInView:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0e54c0
- (void)captureFollowAreaView:(id)arg1; // IMP: 0x0e55e0
- (void)harvestTagsFromAgeLocationCell:(id)arg1; // IMP: 0x0e5a14
- (id)harvestExtensionItemsForUser:(id)arg1; // IMP: 0x0e5d20
- (id)buildSnapshot; // IMP: 0x0e6608
- (double)baseHeaderHeight; // IMP: 0x0e7e3c
- (double)reportedHeaderHeight; // IMP: 0x0e7ff4
- (void)harvestCoverFromBannerView:(id)arg1; // IMP: 0x0e800c
- (id)findFirstAvatarImageInView:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0e81a4
- (void)harvestAvatarFromNativeCell:(id)arg1; // IMP: 0x0e82a8
- (id)findFirstLargeImageInView:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0e8310
- (void)silenceBannersInView:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0e8414
- (void)enforceNativeSilence; // IMP: 0x0e8514
- (void)syncScrollWithTabListVC:(id)arg1 scrollView:(id)arg2; // IMP: 0x0e86b4
- (void)refreshAllDetailUI; // IMP: 0x0e8998
- (void)applyAdaptiveContrast; // IMP: 0x0e9fe8
- (void)styleChildListViewController:(id)arg1; // IMP: 0x0ea17c
- (void)clearCollectionInnerChromeInView:(id)arg1 depth:(NSInteger)arg2 skipView:(id)arg3; // IMP: 0x0ea33c
- (void)applyCollectionPillInkToView:(id)arg1 depth:(NSInteger)arg2 skipView:(id)arg3; // IMP: 0x0ea484
- (void)polishIndividualMixChipCell:(id)arg1; // IMP: 0x0ea648
- (void)polishNestedMixChipsInView:(id)arg1 depth:(NSInteger)arg2; // IMP: 0x0ea888
- (void)polishPostWorkCell:(id)arg1 isHorizontal:(BOOL)arg2; // IMP: 0x0eaac4
- (void)showToast:(id)arg1; // IMP: 0x0eae60
- (void)userDetailNavBarDidTapBack; // IMP: 0x0eaf70
- (void)userDetailNavBarDidTapUrge; // IMP: 0x0eb09c
- (void)userDetailNavBarDidTapStar; // IMP: 0x0eb0a0
- (void)userDetailNavBarDidTapSearch; // IMP: 0x0eb10c
- (void)userDetailNavBarDidTapMore; // IMP: 0x0eb280
- (void)presentFallbackAvatarPreviewWithURL:(id)arg1; // IMP: 0x0eb3f8
- (void)userDetailHeaderDidTapAvatar; // IMP: 0x0eb654
- (void)userDetailHeaderDidTapCopyDouyinID:(id)arg1; // IMP: 0x0eb868
- (void)userDetailHeaderDidTapMentionURL:(id)arg1 releasedAt:(double)arg2; // IMP: 0x0eb8f4
- (void)userDetailHeaderDidTapStatAtIndex:(NSInteger)arg1; // IMP: 0x0eba48
- (void)userDetailHeaderDidTapFollow; // IMP: 0x0ec1f4
- (void)userDetailHeaderDidTapMessage; // IMP: 0x0ec374
- (void)userDetailHeaderDidTapRecommend; // IMP: 0x0ec474
- (void)userDetailHeaderDidTapUrge; // IMP: 0x0ec500
- (void)dismissExtensionPopoverAnimated:(BOOL)arg1; // IMP: 0x0ec5a4
- (void)userDetailHeaderDidTapExtensionFromAnchorRect:(CGRect)arg1; // IMP: 0x0ec5e8
- (id)findExtensionCellMatchingTitle:(id)arg1 inView:(id)arg2 depth:(NSInteger)arg3; // IMP: 0x0ec848
- (void)openExtensionCardAtIndex:(NSUInteger)arg1; // IMP: 0x0ec960
- (void)profileTabPillBarDidSelectIndex:(NSInteger)arg1; // IMP: 0x0ed30c
- (id)detailVC; // IMP: 0x0ed534
- (void)setDetailVC:(id)arg1; // IMP: 0x0ed548
- (id)headerContainerVC; // IMP: 0x0ed54c
- (void)setHeaderContainerVC:(id)arg1; // IMP: 0x0ed560
- (id)tabListVC; // IMP: 0x0ed564
- (void)setTabListVC:(id)arg1; // IMP: 0x0ed578
- (id)nativeSegmentView; // IMP: 0x0ed57c
- (void)setNativeSegmentView:(id)arg1; // IMP: 0x0ed590
- (id)backItemController; // IMP: 0x0ed594
- (void)setBackItemController:(id)arg1; // IMP: 0x0ed5a8
- (id)searchItemController; // IMP: 0x0ed5ac
- (void)setSearchItemController:(id)arg1; // IMP: 0x0ed5c0
- (id)moreFuncItemController; // IMP: 0x0ed5c4
- (void)setMoreFuncItemController:(id)arg1; // IMP: 0x0ed5d8
- (id)followSectionController; // IMP: 0x0ed5dc
- (void)setFollowSectionController:(id)arg1; // IMP: 0x0ed5f0
- (id)followAreaView; // IMP: 0x0ed5f4
- (void)setFollowAreaView:(id)arg1; // IMP: 0x0ed608
- (id)nativeFollowButton; // IMP: 0x0ed60c
- (void)setNativeFollowButton:(id)arg1; // IMP: 0x0ed620
- (id)nativeMessageButton; // IMP: 0x0ed624
- (void)setNativeMessageButton:(id)arg1; // IMP: 0x0ed638
- (id)nativeRecommendButton; // IMP: 0x0ed63c
- (void)setNativeRecommendButton:(id)arg1; // IMP: 0x0ed650
- (id)nativeUrgeButton; // IMP: 0x0ed654
- (void)setNativeUrgeButton:(id)arg1; // IMP: 0x0ed668
- (id)nativeAvatarCell; // IMP: 0x0ed66c
- (void)setNativeAvatarCell:(id)arg1; // IMP: 0x0ed680
- (id)nativeAvatarSectionController; // IMP: 0x0ed684
- (void)setNativeAvatarSectionController:(id)arg1; // IMP: 0x0ed698
- (id)socialStatisticSectionController; // IMP: 0x0ed69c
- (void)setSocialStatisticSectionController:(id)arg1; // IMP: 0x0ed6b0
- (id)socialStatisticView; // IMP: 0x0ed6b4
- (void)setSocialStatisticView:(id)arg1; // IMP: 0x0ed6c8
- (id)praiseComponent; // IMP: 0x0ed6cc
- (void)setPraiseComponent:(id)arg1; // IMP: 0x0ed6e0
- (id)followStatComponent; // IMP: 0x0ed6e4
- (void)setFollowStatComponent:(id)arg1; // IMP: 0x0ed6f8
- (id)fansComponent; // IMP: 0x0ed6fc
- (void)setFansComponent:(id)arg1; // IMP: 0x0ed710
- (id)nativeExtensionContainer; // IMP: 0x0ed714
- (void)setNativeExtensionContainer:(id)arg1; // IMP: 0x0ed728
- (id)nativeExtensionPageHost; // IMP: 0x0ed72c
- (void)setNativeExtensionPageHost:(id)arg1; // IMP: 0x0ed744
- (id)extensionCardModels; // IMP: 0x0ed748
- (void)setExtensionCardModels:(id)arg1; // IMP: 0x0ed74c
- (id)extensionPopover; // IMP: 0x0ed750
- (void)setExtensionPopover:(id)arg1; // IMP: 0x0ed754
- (double)lastScrollTopY; // IMP: 0x0ed770
- (void)setLastScrollTopY:(double)arg1; // IMP: 0x0ed774
- (double)popoverAnchorScrollTopY; // IMP: 0x0ed778
- (void)setPopoverAnchorScrollTopY:(double)arg1; // IMP: 0x0ed780
- (id)harvestedNativeTags; // IMP: 0x0ed788
- (void)setHarvestedNativeTags:(id)arg1; // IMP: 0x0ed78c
- (id)harvestedFollowTitle; // IMP: 0x0ed794
- (void)setHarvestedFollowTitle:(id)arg1; // IMP: 0x0ed798
- (id)harvestedCoverURL; // IMP: 0x0ed7a0
- (void)setHarvestedCoverURL:(id)arg1; // IMP: 0x0ed7a4
- (id)harvestedCoverImage; // IMP: 0x0ed7ac
- (void)setHarvestedCoverImage:(id)arg1; // IMP: 0x0ed7b0
- (id)harvestedAvatarImage; // IMP: 0x0ed7cc
- (void)setHarvestedAvatarImage:(id)arg1; // IMP: 0x0ed7d0
- (id)backdropView; // IMP: 0x0ed7ec
- (void)setBackdropView:(id)arg1; // IMP: 0x0ed7f0
- (id)topFeatherMist; // IMP: 0x0ed810
- (void)setTopFeatherMist:(id)arg1; // IMP: 0x0ed814
- (id)bottomFeatherMist; // IMP: 0x0ed834
- (void)setBottomFeatherMist:(id)arg1; // IMP: 0x0ed838
- (id)navBar; // IMP: 0x0ed854
- (void)setNavBar:(id)arg1; // IMP: 0x0ed858
- (id)headerView; // IMP: 0x0ed878
- (void)setHeaderView:(id)arg1; // IMP: 0x0ed87c
- (id)tabPillBar; // IMP: 0x0ed89c
- (void)setTabPillBar:(id)arg1; // IMP: 0x0ed8a0
- (id)lastSnapshot; // IMP: 0x0ed8c0
- (void)setLastSnapshot:(id)arg1; // IMP: 0x0ed8c4
- (BOOL)refreshScheduled; // IMP: 0x0ed8e4
- (void)setRefreshScheduled:(BOOL)arg1; // IMP: 0x0ed8e8
- (double)lastAppliedHeaderHeight; // IMP: 0x0ed8ec
- (void)setLastAppliedHeaderHeight:(double)arg1; // IMP: 0x0ed8f0
- (NSInteger)pendingSelectedTabIndex; // IMP: 0x0ed8f4
- (void)setPendingSelectedTabIndex:(NSInteger)arg1; // IMP: 0x0ed8f8
- (double)pendingSelectedTabUntil; // IMP: 0x0ed900
- (void)setPendingSelectedTabUntil:(double)arg1; // IMP: 0x0ed908
- (BOOL)didLogReady; // IMP: 0x0ed910
- (void)setDidLogReady:(BOOL)arg1; // IMP: 0x0ed914
- (BOOL)fullUserLoaded; // IMP: 0x0ed918
- (void)setFullUserLoaded:(BOOL)arg1; // IMP: 0x0ed91c
- (BOOL)didSyncSegmentAfterLoad; // IMP: 0x0ed920
- (void)setDidSyncSegmentAfterLoad:(BOOL)arg1; // IMP: 0x0ed924
- (id)lastLoadedUserID; // IMP: 0x0ed928
- (void)setLastLoadedUserID:(id)arg1; // IMP: 0x0ed92c
@end

// Binary Class Addr: 0x8813a8 | Module: TKKS/Profile | Size: 8 bytes
@interface TKKSUserDetailHook : NSObject {
@public
}
+ (id)findOrCreateCoordinatorForDetailVC:(id)arg1; // IMP: 0x0ee068
+ (id)coordinatorForVC:(id)arg1; // IMP: 0x0ee148
+ (id)coordinatorForView:(id)arg1; // IMP: 0x0ee1d0
+ (BOOL)isActiveForCoordinator:(id)arg1; // IMP: 0x0ee264
+ (double)reportedHeaderHeightForHeaderVC:(id)arg1 fallback:(double)arg2; // IMP: 0x0ee2a8
+ (void)handleHeaderContainerEvent:(id)arg1; // IMP: 0x0ee308
+ (void)handleTabListEvent:(id)arg1 scrollView:(id)arg2; // IMP: 0x0ee37c
+ (void)handleTabListDidScrollToIndex:(NSInteger)arg1 tabListVC:(id)arg2; // IMP: 0x0ee3d8
+ (void)handleSegmentViewLayout:(id)arg1; // IMP: 0x0ee49c
+ (void)handleSegmentViewSelectedIndex:(NSInteger)arg1 segmentView:(id)arg2; // IMP: 0x0ee508
+ (void)handleSocialStatisticSectionController:(id)arg1; // IMP: 0x0ee59c
+ (void)handleSocialStatisticView:(id)arg1; // IMP: 0x0ee870
+ (void)handleSocialStatisticComponent:(id)arg1 itemId:(NSInteger)arg2; // IMP: 0x0ee8b0
+ (void)handleNavItemController:(id)arg1 itemView:(id)arg2 isSearch:(BOOL)arg3; // IMP: 0x0eea50
+ (void)handleChildPostWorkVC:(id)arg1; // IMP: 0x0eeb80
+ (void)handlePostWorkCell:(id)arg1 isHorizontal:(BOOL)arg2; // IMP: 0x0eebc8
+ (id)coordinatorForExtensionObject:(id)arg1 headerContext:(id)arg2; // IMP: 0x0eec1c
+ (void)handleExtensionAreaContainer:(id)arg1 headerContext:(id)arg2; // IMP: 0x0eef40
+ (void)handleExtensionAreaKMPHost:(id)arg1 headerContext:(id)arg2; // IMP: 0x0eefc8
+ (void)installHooks; // IMP: 0x0ef018
+ (void)hookUserDetailViewControllers; // IMP: 0x0ef068
+ (void)hookFollowAreaAndProfileMeta; // IMP: 0x0ef428
+ (void)hookDetailNavHelpers; // IMP: 0x0ef72c
@end

// Binary Class Addr: 0x881470 | Module: TKKS/Profile | Size: 40 bytes
@interface TKKSAvatarEntry : NSObject {
@public
    NSString *_key; // +0x8 (8B)
    NSString *_urlString; // +0x10 (8B)
    UIImage *_fallbackImage; // +0x18 (8B)
    NSString *_displayName; // +0x20 (8B)
}
@property (nonatomic, copy) NSString *key;
@property (nonatomic, copy) NSString *urlString;
@property (nonatomic, strong) UIImage *fallbackImage;
@property (nonatomic, copy) NSString *displayName;
- (id)key; // IMP: 0x0f6968
- (void)setKey:(id)arg1; // IMP: 0x0f696c
- (id)urlString; // IMP: 0x0f6970
- (void)setUrlString:(id)arg1; // IMP: 0x0f6974
- (id)fallbackImage; // IMP: 0x0f6978
- (void)setFallbackImage:(id)arg1; // IMP: 0x0f697c
- (id)displayName; // IMP: 0x0f6998
- (void)setDisplayName:(id)arg1; // IMP: 0x0f699c
@end

// Binary Class Addr: 0x8814e8 | Module: TKKS/CardsAndHeaders | Size: 96 bytes
@interface TKKSExternalCardMeta : NSObject {
@public
    BOOL _glassMode; // +0x8 (1B)
    BOOL _gyro; // +0x9 (1B)
    BOOL _musicReactive; // +0xa (1B)
    BOOL _interactiveCanvas; // +0xb (1B)
    NSString *_cardId; // +0x10 (8B)
    NSString *_name; // +0x18 (8B)
    NSString *_summary; // +0x20 (8B)
    NSString *_category; // +0x28 (8B)
    NSString *_author; // +0x30 (8B)
    NSString *_version; // +0x38 (8B)
    NSString *_entryFile; // +0x40 (8B)
    NSString *_directoryPath; // +0x48 (8B)
    double _defaultHeight; // +0x50 (8B)
    double _cornerRadius; // +0x58 (8B)
}
@property (nonatomic, copy) NSString *cardId;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *summary;
@property (nonatomic, copy) NSString *category;
@property (nonatomic, copy) NSString *author;
@property (nonatomic, copy) NSString *version;
@property (nonatomic, copy) NSString *entryFile;
@property (nonatomic, copy) NSString *directoryPath;
@property (nonatomic) double defaultHeight;
@property (nonatomic) double cornerRadius;
@property (nonatomic) BOOL glassMode;
@property (nonatomic) BOOL gyro;
@property (nonatomic) BOOL musicReactive;
@property (nonatomic) BOOL interactiveCanvas;
- (id)cardId; // IMP: 0x0f923c
- (void)setCardId:(id)arg1; // IMP: 0x0f9240
- (id)name; // IMP: 0x0f9244
- (void)setName:(id)arg1; // IMP: 0x0f9248
- (id)summary; // IMP: 0x0f924c
- (void)setSummary:(id)arg1; // IMP: 0x0f9250
- (id)category; // IMP: 0x0f9254
- (void)setCategory:(id)arg1; // IMP: 0x0f9258
- (id)author; // IMP: 0x0f925c
- (void)setAuthor:(id)arg1; // IMP: 0x0f9260
- (id)version; // IMP: 0x0f9264
- (void)setVersion:(id)arg1; // IMP: 0x0f9268
- (id)entryFile; // IMP: 0x0f926c
- (void)setEntryFile:(id)arg1; // IMP: 0x0f9270
- (id)directoryPath; // IMP: 0x0f9274
- (void)setDirectoryPath:(id)arg1; // IMP: 0x0f9278
- (double)defaultHeight; // IMP: 0x0f927c
- (void)setDefaultHeight:(double)arg1; // IMP: 0x0f9284
- (double)cornerRadius; // IMP: 0x0f928c
- (void)setCornerRadius:(double)arg1; // IMP: 0x0f9290
- (BOOL)glassMode; // IMP: 0x0f9294
- (void)setGlassMode:(BOOL)arg1; // IMP: 0x0f9298
- (BOOL)gyro; // IMP: 0x0f929c
- (void)setGyro:(BOOL)arg1; // IMP: 0x0f92a0
- (BOOL)musicReactive; // IMP: 0x0f92a4
- (void)setMusicReactive:(BOOL)arg1; // IMP: 0x0f92a8
- (BOOL)interactiveCanvas; // IMP: 0x0f92ac
- (void)setInteractiveCanvas:(BOOL)arg1; // IMP: 0x0f92b0
@end

// Binary Class Addr: 0x881538 | Module: TKKS/CardsAndHeaders | Size: 48 bytes
@interface TKKSCardImportResult : NSObject {
@public
    NSUInteger _importedCount; // +0x8 (8B)
    NSUInteger _failedCount; // +0x10 (8B)
    NSUInteger _autoAddedCount; // +0x18 (8B)
    NSArray *_importedCardIds; // +0x20 (8B)
    NSString *_summaryText; // +0x28 (8B)
}
@property (nonatomic) NSUInteger importedCount;
@property (nonatomic) NSUInteger failedCount;
@property (nonatomic) NSUInteger autoAddedCount;
@property (nonatomic, copy) NSArray *importedCardIds;
@property (nonatomic, copy) NSString *summaryText;
- (NSUInteger)importedCount; // IMP: 0x0f92e8
- (void)setImportedCount:(NSUInteger)arg1; // IMP: 0x0f92ec
- (NSUInteger)failedCount; // IMP: 0x0f92f0
- (void)setFailedCount:(NSUInteger)arg1; // IMP: 0x0f92f4
- (NSUInteger)autoAddedCount; // IMP: 0x0f92f8
- (void)setAutoAddedCount:(NSUInteger)arg1; // IMP: 0x0f92fc
- (id)importedCardIds; // IMP: 0x0f9300
- (void)setImportedCardIds:(id)arg1; // IMP: 0x0f9304
- (id)summaryText; // IMP: 0x0f9308
- (void)setSummaryText:(id)arg1; // IMP: 0x0f930c
@end

// Binary Class Addr: 0x8815b0 | Module: TKKS/Core | Size: 16 bytes
@interface TKKSWeakScriptProxy : NSObject <WKScriptMessageHandler> {
@public
    id<WKScriptMessageHandler> _target; // +0x8 (8B)
}
@property (nonatomic, weak) id<WKScriptMessageHandler> target;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)userContentController:(id)arg1 didReceiveScriptMessage:(id)arg2; // IMP: 0x0fc898
- (id)target; // IMP: 0x0fc8dc
- (void)setTarget:(id)arg1; // IMP: 0x0fc8f0
@end

// Binary Class Addr: 0x8815d8 | Module: TKKS/CardsAndHeaders | Size: 49 bytes
@interface TKKSCardRuntimePool : NSObject {
@public
    WKProcessPool *_pool; // +0x8 (8B)
    NSMutableArray *_liveSlots; // +0x10 (8B)
    NSHashTable *_gyroSlots; // +0x18 (8B)
    CMMotionManager *_motionManager; // +0x20 (8B)
    NSOperationQueue *_motionQueue; // +0x28 (8B)
    BOOL _gyroRunning; // +0x30 (1B)
}
+ (id)shared; // IMP: 0x0fce10
- (id)init; // IMP: 0x0fc8f8
- (id)processPool; // IMP: 0x0fc9ec
- (void)registerActiveSlot:(id)arg1; // IMP: 0x0fca0c
- (void)unregisterSlot:(id)arg1; // IMP: 0x0fcae4
- (void)registerGyroSlot:(id)arg1 active:(BOOL)arg2; // IMP: 0x0fcb30
- (void)appDidEnterBackground; // IMP: 0x0fcb78
- (void)appWillEnterForeground; // IMP: 0x0fcbac
- (void)syncGyroRunningState; // IMP: 0x0fcbb0
@end

// Binary Class Addr: 0x881650 | Module: TKKS/SettingsAndTheme | Size: 192 bytes
@interface DIDYskinPresetPreviewVC : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    BOOL _prevNavBarHidden; // +0x8 (1B)
    NSString *_navTitleText; // +0x10 (8B)
    NSInteger _kind; // +0x18 (8B)
    NSArray *_options; // +0x20 (8B)
    NSInteger _appliedIndex; // +0x28 (8B)
    NSInteger _selectedIndex; // +0x30 (8B)
    id /* block */ _onApply; // +0x38 (8B)
    NSInteger _chatPreviewPanelMode; // +0x40 (8B)
    UIView *_topBar; // +0x48 (8B)
    UIButton *_backBtn; // +0x50 (8B)
    UILabel *_titleLabel; // +0x58 (8B)
    UIButton *_applyBtn; // +0x60 (8B)
    UIView *_stageCard; // +0x68 (8B)
    TKKSBackgroundView *_stageBackdrop; // +0x70 (8B)
    UIScrollView *_stageScroll; // +0x78 (8B)
    TKKSFeatherMistView *_stageTopMist; // +0x80 (8B)
    TKKSFeatherMistView *_stageBottomMist; // +0x88 (8B)
    UIView *_activePreviewView; // +0x90 (8B)
    UILabel *_stageTagLabel; // +0x98 (8B)
    UILabel *_stageScrollHintLabel; // +0xa0 (8B)
    UITableView *_tableView; // +0xa8 (8B)
    CGSize _activeNaturalSize; // +0xb0 (16B)
}
@property (nonatomic, copy) NSString *navTitleText;
@property (nonatomic) NSInteger kind;
@property (nonatomic, copy) NSArray *options;
@property (nonatomic) NSInteger appliedIndex;
@property (nonatomic) NSInteger selectedIndex;
@property (nonatomic, copy) id /* block */ onApply;
@property (nonatomic) NSInteger chatPreviewPanelMode;
@property (nonatomic, strong) UIView *topBar;
@property (nonatomic, strong) UIButton *backBtn;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIButton *applyBtn;
@property (nonatomic, strong) UIView *stageCard;
@property (nonatomic, strong) TKKSBackgroundView *stageBackdrop;
@property (nonatomic, strong) UIScrollView *stageScroll;
@property (nonatomic, strong) TKKSFeatherMistView *stageTopMist;
@property (nonatomic, strong) TKKSFeatherMistView *stageBottomMist;
@property (nonatomic, strong) UIView *activePreviewView;
@property (nonatomic) CGSize activeNaturalSize;
@property (nonatomic, strong) UILabel *stageTagLabel;
@property (nonatomic, strong) UILabel *stageScrollHintLabel;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic) BOOL prevNavBarHidden;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithTitle:(id)arg1 kind:(NSInteger)arg2 options:(id)arg3 selectedIndex:(NSInteger)arg4 onApply:(id /* block */)arg5; // IMP: 0x0ff7c0
- (BOOL)isFullScrollableWorkshop; // IMP: 0x0ff8cc
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x0ff920
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x0ff988
- (void)dealloc; // IMP: 0x0ff9bc
- (void)stopAnimationsInView:(id)arg1; // IMP: 0x0ff9f4
- (void)stopActivePreviewAnimations; // IMP: 0x0ffad8
- (void)viewDidLoad; // IMP: 0x0ffb08
- (void)viewDidLayoutSubviews; // IMP: 0x100214
- (void)syncStageMistOverlays; // IMP: 0x100470
- (id)makePlaceholderPreviewWithText:(id)arg1 subtext:(id)arg2 width:(double)arg3; // IMP: 0x1008a4
- (id)buildFullMessagePagePreviewForMode:(NSInteger)arg1 refW:(double)arg2 isLight:(BOOL)arg3 outHeight:(double *)arg4; // IMP: 0x100a78
- (id)buildFullMessagePagePreviewForMode:(NSInteger)arg1 listStyle:(NSInteger)arg2 refW:(double)arg3 isLight:(BOOL)arg4 outHeight:(double *)arg5; // IMP: 0x100ae8
- (id)previewGlassPill:(CGRect)arg1 alpha:(double)arg2; // IMP: 0x102f5c
- (id)previewLabel:(id)arg1 font:(id)arg2 color:(id)arg3 frame:(CGRect)arg4 align:(NSInteger)arg5; // IMP: 0x102fc4
- (id)buildDuoChatPreview:(double)arg1 isLight:(BOOL)arg2 outHeight:(double *)arg3; // IMP: 0x103038
- (id)buildFullChatPagePreviewForStyle:(NSInteger)arg1 refW:(double)arg2 isLight:(BOOL)arg3 outHeight:(double *)arg4; // IMP: 0x103dc0
- (id)buildFullProfilePagePreviewForMode:(NSInteger)arg1 refW:(double)arg2 safeTop:(double)arg3 isLight:(BOOL)arg4 outHeight:(double *)arg5; // IMP: 0x10690c
- (id)buildFullUserDetailPagePreviewForStyle:(NSInteger)arg1 refW:(double)arg2 safeTop:(double)arg3 isLight:(BOOL)arg4 outHeight:(double *)arg5; // IMP: 0x108b74
- (void)rebuildPreviewForIndex:(NSInteger)arg1; // IMP: 0x1099d0
- (void)layoutActivePreviewInStage; // IMP: 0x109eb4
- (void)handleBack; // IMP: 0x10a384
- (void)handleApply; // IMP: 0x10a3e4
- (void)scrollPreviewToBottomAnimated:(BOOL)arg1; // IMP: 0x10a43c
- (void)handlePreviewPlusTap; // IMP: 0x10a4cc
- (void)handlePreviewEmojiTap; // IMP: 0x10a518
- (void)handlePreviewPanelSwitchTap:(id)arg1; // IMP: 0x10a568
- (void)handleInlineGlassSegment:(id)arg1; // IMP: 0x10a5a8
- (void)handleInlineInfoButton:(id)arg1; // IMP: 0x10a658
- (void)handleTimelineSideSegment:(id)arg1; // IMP: 0x10a708
- (void)handleInlineSwitch:(id)arg1; // IMP: 0x10a77c
- (void)applyMistRulerValue:(NSInteger)arg1 forTag:(NSInteger)arg2; // IMP: 0x10ac0c
- (void)presentMistRulerForDescriptor:(id)arg1; // IMP: 0x10ad40
- (id)mistRowsForCurrentKind; // IMP: 0x10af1c
- (void)presentChatTimelineNickColorPicker; // IMP: 0x10bd80
- (void)presentProfileBgModePicker; // IMP: 0x10c100
- (void)presentBoardCardStylePicker; // IMP: 0x10c2a8
- (id)chatStyleTuningRows; // IMP: 0x10c450
- (void)applyChatTuningId:(id)arg1 boolValue:(BOOL)arg2 intValue:(NSInteger)arg3 stringValue:(id)arg4; // IMP: 0x10d368
- (void)handleChatTuningSwitch:(id)arg1; // IMP: 0x10d728
- (void)presentChatTuningRow:(id)arg1; // IMP: 0x10d7cc
- (BOOL)showsChatTimelineControls; // IMP: 0x10de28
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x10de5c
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x10ded0
- (id)msgListStyleRowsForCurrentSelection; // IMP: 0x10e028
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x10e5d4
- (id)mistRowDescriptorAtIndexPath:(id)arg1; // IMP: 0x10e750
- (double)tableView:(id)arg1 heightForRowAtIndexPath:(id)arg2; // IMP: 0x10e8ac
- (id)cellForMistRowDescriptor:(id)arg1; // IMP: 0x10e8bc
- (id)makeGlassChoiceCellWithTitle:(id)arg1 selectedIndex:(NSInteger)arg2 segTag:(NSInteger)arg3 infoTag:(NSInteger)arg4; // IMP: 0x10ea2c
- (id)makeSwitchCellWithTitle:(id)arg1 isOn:(BOOL)arg2 tag:(NSInteger)arg3; // IMP: 0x10ee58
- (id)makeActionCellWithTitle:(id)arg1 detail:(id)arg2; // IMP: 0x10ef88
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x10f114
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x110a24
- (void)presentTextPromptWithTitle:(id)arg1 placeholder:(id)arg2 initialValue:(id)arg3 onApply:(id /* block */)arg4; // IMP: 0x110f30
- (void)presentRenameMessageNavTitle; // IMP: 0x1111dc
- (void)presentRenameChannelTitle; // IMP: 0x111270
- (void)handleChannelPillGlassSegment:(id)arg1; // IMP: 0x111304
- (void)handleFrostToneSegment:(id)arg1; // IMP: 0x111364
- (void)presentFrostBlurRulerForTarget:(id)arg1 title:(id)arg2 currentVal:(NSInteger)arg3; // IMP: 0x111400
- (void)presentRailListHeightRuler; // IMP: 0x11152c
- (void)presentRailListGlassPicker; // IMP: 0x111668
- (void)presentChannelCardGlassPicker; // IMP: 0x1117b0
- (void)handleMsgLongPressGlassSegment:(id)arg1; // IMP: 0x1118f8
- (void)handleRailListGlassSegment:(id)arg1; // IMP: 0x111938
- (void)handleRailSelectedStyleSegment:(id)arg1; // IMP: 0x111980
- (void)presentRailPositionPicker; // IMP: 0x1119c8
- (void)presentRailCustomItemPicker; // IMP: 0x111b10
- (void)presentRailCustomizeActionsForGroupId:(id)arg1 groupName:(id)arg2; // IMP: 0x111ea4
- (void)handleClassicPreviewLongPress:(id)arg1; // IMP: 0x112184
- (void)dismissPreviewLongPressMenu:(id)arg1; // IMP: 0x11224c
- (void)handlePreviewLongPressItemTap:(id)arg1; // IMP: 0x1122e8
- (void)showPreviewLongPressMenuForItem:(id)arg1 anchorView:(id)arg2 point:(CGPoint)arg3; // IMP: 0x112318
- (void)presentRenameFilterTab:(NSInteger)arg1; // IMP: 0x112aa0
- (void)presentRenameSectionId:(id)arg1; // IMP: 0x112bd4
- (void)presentMessageGroupManager; // IMP: 0x112ce8
- (id)navTitleText; // IMP: 0x112e24
- (void)setNavTitleText:(id)arg1; // IMP: 0x112e30
- (NSInteger)kind; // IMP: 0x112e3c
- (void)setKind:(NSInteger)arg1; // IMP: 0x112e48
- (id)options; // IMP: 0x112e54
- (void)setOptions:(id)arg1; // IMP: 0x112e60
- (NSInteger)appliedIndex; // IMP: 0x112e6c
- (void)setAppliedIndex:(NSInteger)arg1; // IMP: 0x112e78
- (NSInteger)selectedIndex; // IMP: 0x112e84
- (void)setSelectedIndex:(NSInteger)arg1; // IMP: 0x112e90
- (id /* block */)onApply; // IMP: 0x112e9c
- (void)setOnApply:(id /* block */)arg1; // IMP: 0x112ea8
- (NSInteger)chatPreviewPanelMode; // IMP: 0x112eb4
- (void)setChatPreviewPanelMode:(NSInteger)arg1; // IMP: 0x112ec0
- (id)topBar; // IMP: 0x112ecc
- (void)setTopBar:(id)arg1; // IMP: 0x112ed8
- (id)backBtn; // IMP: 0x112f04
- (void)setBackBtn:(id)arg1; // IMP: 0x112f10
- (id)titleLabel; // IMP: 0x112f3c
- (void)setTitleLabel:(id)arg1; // IMP: 0x112f48
- (id)applyBtn; // IMP: 0x112f74
- (void)setApplyBtn:(id)arg1; // IMP: 0x112f80
- (id)stageCard; // IMP: 0x112fac
- (void)setStageCard:(id)arg1; // IMP: 0x112fb8
- (id)stageBackdrop; // IMP: 0x112fe4
- (void)setStageBackdrop:(id)arg1; // IMP: 0x112ff0
- (id)stageScroll; // IMP: 0x11301c
- (void)setStageScroll:(id)arg1; // IMP: 0x113028
- (id)stageTopMist; // IMP: 0x113054
- (void)setStageTopMist:(id)arg1; // IMP: 0x113060
- (id)stageBottomMist; // IMP: 0x11308c
- (void)setStageBottomMist:(id)arg1; // IMP: 0x113098
- (id)activePreviewView; // IMP: 0x1130c4
- (void)setActivePreviewView:(id)arg1; // IMP: 0x1130d0
- (CGSize)activeNaturalSize; // IMP: 0x1130fc
- (void)setActiveNaturalSize:(CGSize)arg1; // IMP: 0x113108
- (id)stageTagLabel; // IMP: 0x113114
- (void)setStageTagLabel:(id)arg1; // IMP: 0x113120
- (id)stageScrollHintLabel; // IMP: 0x11314c
- (void)setStageScrollHintLabel:(id)arg1; // IMP: 0x113158
- (id)tableView; // IMP: 0x113184
- (void)setTableView:(id)arg1; // IMP: 0x113190
- (BOOL)prevNavBarHidden; // IMP: 0x1131bc
- (void)setPrevNavBarHidden:(BOOL)arg1; // IMP: 0x1131c8
@end

// Binary Class Addr: 0x8816a0 | Module: TKKS/Core | Size: 64 bytes
@interface DIDYskinFriendSelectVC : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    BOOL _mutualPriorityMode; // +0x8 (1B)
    NSString *_pageTitle; // +0x10 (8B)
    NSMutableSet *_selectedIDs; // +0x18 (8B)
    NSArray *_mutualFriends; // +0x20 (8B)
    NSArray *_otherFriends; // +0x28 (8B)
    UITableView *_tableView; // +0x30 (8B)
    id /* block */ _onSave; // +0x38 (8B)
}
@property (nonatomic, copy) NSString *pageTitle;
@property (nonatomic) BOOL mutualPriorityMode;
@property (nonatomic, strong) NSMutableSet *selectedIDs;
@property (nonatomic, copy) NSArray *mutualFriends;
@property (nonatomic, copy) NSArray *otherFriends;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, copy) id /* block */ onSave;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x114cd4
- (void)handleCancel; // IMP: 0x11529c
- (void)handleSave; // IMP: 0x115334
- (void)handleSelectAllMutual; // IMP: 0x1153bc
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x115490
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x1154f4
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x1155c0
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x11568c
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x115a70
- (id)pageTitle; // IMP: 0x115c40
- (void)setPageTitle:(id)arg1; // IMP: 0x115c4c
- (BOOL)mutualPriorityMode; // IMP: 0x115c58
- (void)setMutualPriorityMode:(BOOL)arg1; // IMP: 0x115c64
- (id)selectedIDs; // IMP: 0x115c70
- (void)setSelectedIDs:(id)arg1; // IMP: 0x115c7c
- (id)mutualFriends; // IMP: 0x115ca8
- (void)setMutualFriends:(id)arg1; // IMP: 0x115cb4
- (id)otherFriends; // IMP: 0x115cc0
- (void)setOtherFriends:(id)arg1; // IMP: 0x115ccc
- (id)tableView; // IMP: 0x115cd8
- (void)setTableView:(id)arg1; // IMP: 0x115ce4
- (id /* block */)onSave; // IMP: 0x115d10
- (void)setOnSave:(id /* block */)arg1; // IMP: 0x115d1c
@end

// Binary Class Addr: 0x8816f0 | Module: TKKS/ChatAndMessage | Size: 48 bytes
@interface DIDYskinMessageGroupManagerVC : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    NSInteger _groupStyleScope; // +0x8 (8B)
    NSMutableArray *_filterOrder; // +0x10 (8B)
    NSMutableArray *_sectionOrder; // +0x18 (8B)
    UITableView *_tableView; // +0x20 (8B)
    id /* block */ _onDidChange; // +0x28 (8B)
}
@property (nonatomic) NSInteger groupStyleScope;
@property (nonatomic, strong) NSMutableArray *filterOrder;
@property (nonatomic, strong) NSMutableArray *sectionOrder;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, copy) id /* block */ onDidChange;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)viewDidLoad; // IMP: 0x115d60
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x11617c
- (void)reloadStateFromConfig; // IMP: 0x1161f0
- (void)notifyUpdated; // IMP: 0x116270
- (void)handleBack; // IMP: 0x1162dc
- (void)handleCreateCustomGroup; // IMP: 0x116374
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x11645c
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x11647c
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x1164b4
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x116508
- (NSInteger)tableView:(id)arg1 editingStyleForRowAtIndexPath:(id)arg2; // IMP: 0x1169e4
- (BOOL)tableView:(id)arg1 shouldIndentWhileEditingRowAtIndexPath:(id)arg2; // IMP: 0x116a90
- (BOOL)tableView:(id)arg1 canMoveRowAtIndexPath:(id)arg2; // IMP: 0x116a94
- (id)tableView:(id)arg1 targetIndexPathForMoveFromRowAtIndexPath:(id)arg2 toProposedIndexPath:(id)arg3; // IMP: 0x116a98
- (void)tableView:(id)arg1 moveRowAtIndexPath:(id)arg2 toIndexPath:(id)arg3; // IMP: 0x116ae4
- (void)tableView:(id)arg1 commitEditingStyle:(NSInteger)arg2 forRowAtIndexPath:(id)arg3; // IMP: 0x116cc4
- (void)promptRenameTitle:(id)arg1 current:(id)arg2 placeholder:(id)arg3 onSave:(id /* block */)arg4; // IMP: 0x116d7c
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x116ee4
- (NSInteger)groupStyleScope; // IMP: 0x11770c
- (void)setGroupStyleScope:(NSInteger)arg1; // IMP: 0x117718
- (id)filterOrder; // IMP: 0x117724
- (void)setFilterOrder:(id)arg1; // IMP: 0x117730
- (id)sectionOrder; // IMP: 0x11775c
- (void)setSectionOrder:(id)arg1; // IMP: 0x117768
- (id)tableView; // IMP: 0x117794
- (void)setTableView:(id)arg1; // IMP: 0x1177a0
- (id /* block */)onDidChange; // IMP: 0x1177cc
- (void)setOnDidChange:(id /* block */)arg1; // IMP: 0x1177d8
@end

// Binary Class Addr: 0x881740 | Module: TKKS/Profile | Size: 16 bytes
@interface DIDYskinProfileLiveWindow : UIWindow {
@public
    UIView *_interactiveRegionView; // +0x8 (8B)
}
@property (nonatomic, weak) UIView *interactiveRegionView;
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x118148
- (id)interactiveRegionView; // IMP: 0x118208
- (void)setInteractiveRegionView:(id)arg1; // IMP: 0x118224
@end

// Binary Class Addr: 0x881790 | Module: TKKS/Profile | Size: 80 bytes
@interface DIDYskinProfileLiveWorkshopVC : UIViewController {
@public
    BOOL _collapsed; // +0x8 (1B)
    NSArray *_modeOptions; // +0x10 (8B)
    UIVisualEffectView *_sheetCard; // +0x18 (8B)
    UIButton *_miniPillBtn; // +0x20 (8B)
    UILabel *_subLabel; // +0x28 (8B)
    UIScrollView *_modeScroll; // +0x30 (8B)
    NSMutableArray *_modeButtons; // +0x38 (8B)
    UISegmentedControl *_bgSeg; // +0x40 (8B)
    NSMutableArray *_toggleButtons; // +0x48 (8B)
}
@property (nonatomic, copy) NSArray *modeOptions;
@property (nonatomic, strong) UIVisualEffectView *sheetCard;
@property (nonatomic, strong) UIButton *miniPillBtn;
@property (nonatomic, strong) UILabel *subLabel;
@property (nonatomic, strong) UIScrollView *modeScroll;
@property (nonatomic, strong) NSMutableArray *modeButtons;
@property (nonatomic, strong) UISegmentedControl *bgSeg;
@property (nonatomic, strong) NSMutableArray *toggleButtons;
@property (nonatomic) BOOL collapsed;
- (void)viewDidLoad; // IMP: 0x118240
- (void)viewDidLayoutSubviews; // IMP: 0x118d14
- (void)syncControlVisuals; // IMP: 0x118fb4
- (void)handleSelectMode:(id)arg1; // IMP: 0x119318
- (void)handleBgChanged:(id)arg1; // IMP: 0x119380
- (void)handleToggleChip:(id)arg1; // IMP: 0x1193e8
- (void)handleFold; // IMP: 0x119514
- (void)handleExpand; // IMP: 0x119560
- (void)handleDone; // IMP: 0x1195ac
- (id)modeOptions; // IMP: 0x1195b0
- (void)setModeOptions:(id)arg1; // IMP: 0x1195bc
- (id)sheetCard; // IMP: 0x1195c8
- (void)setSheetCard:(id)arg1; // IMP: 0x1195d4
- (id)miniPillBtn; // IMP: 0x119600
- (void)setMiniPillBtn:(id)arg1; // IMP: 0x11960c
- (id)subLabel; // IMP: 0x119638
- (void)setSubLabel:(id)arg1; // IMP: 0x119644
- (id)modeScroll; // IMP: 0x119670
- (void)setModeScroll:(id)arg1; // IMP: 0x11967c
- (id)modeButtons; // IMP: 0x1196a8
- (void)setModeButtons:(id)arg1; // IMP: 0x1196b4
- (id)bgSeg; // IMP: 0x1196e0
- (void)setBgSeg:(id)arg1; // IMP: 0x1196ec
- (id)toggleButtons; // IMP: 0x119718
- (void)setToggleButtons:(id)arg1; // IMP: 0x119724
- (BOOL)collapsed; // IMP: 0x119750
- (void)setCollapsed:(BOOL)arg1; // IMP: 0x11975c
@end

// Binary Class Addr: 0x8817e0 | Module: TKKS/ChatAndMessage | Size: 120 bytes
@interface TKKSSkylightAvatarItem : NSObject {
@public
    BOOL _isOnline; // +0x8 (1B)
    BOOL _onlineKnown; // +0x9 (1B)
    BOOL _hasStory; // +0xa (1B)
    BOOL _storyUnread; // +0xb (1B)
    BOOL _dailyCardOrigin; // +0xc (1B)
    BOOL _isLive; // +0xd (1B)
    BOOL _isSystemShortcut; // +0xe (1B)
    NSString *_identifier; // +0x10 (8B)
    NSString *_displayName; // +0x18 (8B)
    NSString *_avatarURL; // +0x20 (8B)
    NSString *_uid; // +0x28 (8B)
    NSString *_secUid; // +0x30 (8B)
    NSString *_conversationID; // +0x38 (8B)
    UIImage *_fallbackImage; // +0x40 (8B)
    double _storyExpiresAt; // +0x48 (8B)
    NSString *_storyID; // +0x50 (8B)
    NSString *_badgeText; // +0x58 (8B)
    id _nativeModel; // +0x60 (8B)
    id _nativeCellVM; // +0x68 (8B)
    NSIndexPath *_nativeIndexPath; // +0x70 (8B)
}
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *displayName;
@property (nonatomic, copy) NSString *avatarURL;
@property (nonatomic, copy) NSString *uid;
@property (nonatomic, copy) NSString *secUid;
@property (nonatomic, copy) NSString *conversationID;
@property (nonatomic, strong) UIImage *fallbackImage;
@property (nonatomic) BOOL isOnline;
@property (nonatomic) BOOL onlineKnown;
@property (nonatomic) BOOL hasStory;
@property (nonatomic) BOOL storyUnread;
@property (nonatomic) double storyExpiresAt;
@property (nonatomic, copy) NSString *storyID;
@property (nonatomic, assign, readonly) NSString *dailyActionID;
@property (nonatomic) BOOL dailyCardOrigin;
@property (nonatomic, readonly) BOOL isDailyCreator;
@property (nonatomic) BOOL isLive;
@property (nonatomic) BOOL isSystemShortcut;
@property (nonatomic, copy) NSString *badgeText;
@property (nonatomic, strong) id nativeModel;
@property (nonatomic, strong) id nativeCellVM;
@property (nonatomic, strong) NSIndexPath *nativeIndexPath;
- (BOOL)isDailyCreator; // IMP: 0x038004
- (id)dailyActionID; // IMP: 0x038088
- (id)externalDailyTarget; // IMP: 0x03817c
- (id)dailyDisplaySignature; // IMP: 0x038290
- (id)identifier; // IMP: 0x03841c
- (void)setIdentifier:(id)arg1; // IMP: 0x038420
- (id)displayName; // IMP: 0x038424
- (void)setDisplayName:(id)arg1; // IMP: 0x038428
- (id)avatarURL; // IMP: 0x03842c
- (void)setAvatarURL:(id)arg1; // IMP: 0x038430
- (id)uid; // IMP: 0x038434
- (void)setUid:(id)arg1; // IMP: 0x038438
- (id)secUid; // IMP: 0x03843c
- (void)setSecUid:(id)arg1; // IMP: 0x038440
- (id)conversationID; // IMP: 0x038444
- (void)setConversationID:(id)arg1; // IMP: 0x038448
- (id)fallbackImage; // IMP: 0x03844c
- (void)setFallbackImage:(id)arg1; // IMP: 0x038450
- (BOOL)isOnline; // IMP: 0x03846c
- (void)setIsOnline:(BOOL)arg1; // IMP: 0x038470
- (BOOL)onlineKnown; // IMP: 0x038474
- (void)setOnlineKnown:(BOOL)arg1; // IMP: 0x038478
- (BOOL)hasStory; // IMP: 0x03847c
- (void)setHasStory:(BOOL)arg1; // IMP: 0x038480
- (BOOL)storyUnread; // IMP: 0x038484
- (void)setStoryUnread:(BOOL)arg1; // IMP: 0x038488
- (double)storyExpiresAt; // IMP: 0x03848c
- (void)setStoryExpiresAt:(double)arg1; // IMP: 0x038490
- (id)storyID; // IMP: 0x038494
- (void)setStoryID:(id)arg1; // IMP: 0x038498
- (BOOL)dailyCardOrigin; // IMP: 0x03849c
- (void)setDailyCardOrigin:(BOOL)arg1; // IMP: 0x0384a0
- (BOOL)isLive; // IMP: 0x0384a4
- (void)setIsLive:(BOOL)arg1; // IMP: 0x0384a8
- (BOOL)isSystemShortcut; // IMP: 0x0384ac
- (void)setIsSystemShortcut:(BOOL)arg1; // IMP: 0x0384b0
- (id)badgeText; // IMP: 0x0384b4
- (void)setBadgeText:(id)arg1; // IMP: 0x0384b8
- (id)nativeModel; // IMP: 0x0384bc
- (void)setNativeModel:(id)arg1; // IMP: 0x0384c0
- (id)nativeCellVM; // IMP: 0x0384dc
- (void)setNativeCellVM:(id)arg1; // IMP: 0x0384e0
- (id)nativeIndexPath; // IMP: 0x0384fc
- (void)setNativeIndexPath:(id)arg1; // IMP: 0x038500
@end

// Binary Class Addr: 0x881858 | Module: TKKS/CardsAndHeaders | Size: 72 bytes
@interface TKKSCardSizeInputModalVC : UIViewController {
@public
    NSString *_modalTitle; // +0x8 (8B)
    double _initialHeight; // +0x10 (8B)
    double _initialWidthPercent; // +0x18 (8B)
    id /* block */ _onSave; // +0x20 (8B)
    UIView *_dimView; // +0x28 (8B)
    UIView *_cardView; // +0x30 (8B)
    UITextField *_heightField; // +0x38 (8B)
    UITextField *_widthField; // +0x40 (8B)
}
@property (nonatomic, copy) NSString *modalTitle;
@property (nonatomic) double initialHeight;
@property (nonatomic) double initialWidthPercent;
@property (nonatomic, copy) id /* block */ onSave;
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIView *cardView;
@property (nonatomic, strong) UITextField *heightField;
@property (nonatomic, strong) UITextField *widthField;
- (void)viewDidLoad; // IMP: 0x11e894
- (id)makeInputFieldWithPlaceholder:(id)arg1 text:(id)arg2; // IMP: 0x11edf4
- (void)viewDidLayoutSubviews; // IMP: 0x11ef30
- (void)handleSave; // IMP: 0x11f114
- (void)handleCancel; // IMP: 0x11f1c8
- (id)modalTitle; // IMP: 0x11f1cc
- (void)setModalTitle:(id)arg1; // IMP: 0x11f1d8
- (double)initialHeight; // IMP: 0x11f1e4
- (void)setInitialHeight:(double)arg1; // IMP: 0x11f1f0
- (double)initialWidthPercent; // IMP: 0x11f1fc
- (void)setInitialWidthPercent:(double)arg1; // IMP: 0x11f208
- (id /* block */)onSave; // IMP: 0x11f214
- (void)setOnSave:(id /* block */)arg1; // IMP: 0x11f220
- (id)dimView; // IMP: 0x11f22c
- (void)setDimView:(id)arg1; // IMP: 0x11f238
- (id)cardView; // IMP: 0x11f264
- (void)setCardView:(id)arg1; // IMP: 0x11f270
- (id)heightField; // IMP: 0x11f29c
- (void)setHeightField:(id)arg1; // IMP: 0x11f2a8
- (id)widthField; // IMP: 0x11f2d4
- (void)setWidthField:(id)arg1; // IMP: 0x11f2e0
@end

// Binary Class Addr: 0x8818a8 | Module: TKKS/CardsAndHeaders | Size: 24 bytes
@interface TKKSCardStudioFullPreviewVC : UIViewController {
@public
    TKKSMessageOverlayView *_overlayView; // +0x8 (8B)
    UIButton *_closePill; // +0x10 (8B)
}
@property (nonatomic, strong) TKKSMessageOverlayView *overlayView;
@property (nonatomic, strong) UIButton *closePill;
- (void)viewDidLoad; // IMP: 0x11f37c
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x11f5b0
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x11f5ec
- (void)dealloc; // IMP: 0x11f628
- (void)viewDidLayoutSubviews; // IMP: 0x11f670
- (void)handleClose; // IMP: 0x11f750
- (id)overlayView; // IMP: 0x11f754
- (void)setOverlayView:(id)arg1; // IMP: 0x11f760
- (id)closePill; // IMP: 0x11f78c
- (void)setClosePill:(id)arg1; // IMP: 0x11f798
@end

// Binary Class Addr: 0x8818f8 | Module: TKKS/CardsAndHeaders | Size: 104 bytes
@interface TKKSExternalCardPreviewVC : UIViewController {
@public
    BOOL _glassMode; // +0x8 (1B)
    BOOL _showAddButton; // +0x9 (1B)
    TKKSCardTemplate *_cardTemplate; // +0x10 (8B)
    id /* block */ _onAddToFeed; // +0x18 (8B)
    UIView *_topBar; // +0x20 (8B)
    UIButton *_closeBtn; // +0x28 (8B)
    UIButton *_glassToggleBtn; // +0x30 (8B)
    UILabel *_titleLbl; // +0x38 (8B)
    TKKSBackgroundView *_bgView; // +0x40 (8B)
    UIScrollView *_scrollView; // +0x48 (8B)
    TKKSCardWebSlotView *_slotView; // +0x50 (8B)
    UIButton *_addBtn; // +0x58 (8B)
    double _slotHeight; // +0x60 (8B)
}
@property (nonatomic, strong) TKKSCardTemplate *cardTemplate;
@property (nonatomic) BOOL glassMode;
@property (nonatomic) BOOL showAddButton;
@property (nonatomic, copy) id /* block */ onAddToFeed;
@property (nonatomic, strong) UIView *topBar;
@property (nonatomic, strong) UIButton *closeBtn;
@property (nonatomic, strong) UIButton *glassToggleBtn;
@property (nonatomic, strong) UILabel *titleLbl;
@property (nonatomic, strong) TKKSBackgroundView *bgView;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) TKKSCardWebSlotView *slotView;
@property (nonatomic, strong) UIButton *addBtn;
@property (nonatomic) double slotHeight;
- (void)viewDidLoad; // IMP: 0x11f88c
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x11ff08
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x11ff4c
- (void)dealloc; // IMP: 0x11ff8c
- (void)viewDidLayoutSubviews; // IMP: 0x11ffd0
- (void)toggleGlassTapped; // IMP: 0x12017c
- (void)addTapped; // IMP: 0x1201e0
- (void)closeTapped; // IMP: 0x120228
- (id)cardTemplate; // IMP: 0x12022c
- (void)setCardTemplate:(id)arg1; // IMP: 0x120238
- (BOOL)glassMode; // IMP: 0x120264
- (void)setGlassMode:(BOOL)arg1; // IMP: 0x120270
- (BOOL)showAddButton; // IMP: 0x12027c
- (void)setShowAddButton:(BOOL)arg1; // IMP: 0x120288
- (id /* block */)onAddToFeed; // IMP: 0x120294
- (void)setOnAddToFeed:(id /* block */)arg1; // IMP: 0x1202a0
- (id)topBar; // IMP: 0x1202ac
- (void)setTopBar:(id)arg1; // IMP: 0x1202b8
- (id)closeBtn; // IMP: 0x1202e4
- (void)setCloseBtn:(id)arg1; // IMP: 0x1202f0
- (id)glassToggleBtn; // IMP: 0x12031c
- (void)setGlassToggleBtn:(id)arg1; // IMP: 0x120328
- (id)titleLbl; // IMP: 0x120354
- (void)setTitleLbl:(id)arg1; // IMP: 0x120360
- (id)bgView; // IMP: 0x12038c
- (void)setBgView:(id)arg1; // IMP: 0x120398
- (id)scrollView; // IMP: 0x1203c4
- (void)setScrollView:(id)arg1; // IMP: 0x1203d0
- (id)slotView; // IMP: 0x1203fc
- (void)setSlotView:(id)arg1; // IMP: 0x120408
- (id)addBtn; // IMP: 0x120434
- (void)setAddBtn:(id)arg1; // IMP: 0x120440
- (double)slotHeight; // IMP: 0x12046c
- (void)setSlotHeight:(double)arg1; // IMP: 0x120478
@end

// Binary Class Addr: 0x881948 | Module: TKKS/CardsAndHeaders | Size: 120 bytes
@interface TKKSCardStudioViewController : UIViewController <UITableViewDataSource, UITableViewDelegate> {
@public
    NSArray *_builtinTemplates; // +0x8 (8B)
    NSArray *_externalTemplates; // +0x10 (8B)
    NSArray *_instances; // +0x18 (8B)
    UIView *_topBar; // +0x20 (8B)
    UIButton *_backBtn; // +0x28 (8B)
    UILabel *_titleLabel; // +0x30 (8B)
    UIButton *_fullPreviewBtn; // +0x38 (8B)
    UIView *_stageCard; // +0x40 (8B)
    TKKSMessageOverlayView *_previewOverlay; // +0x48 (8B)
    UILabel *_stageHintLabel; // +0x50 (8B)
    UITableView *_tableView; // +0x58 (8B)
    id _storeObserver; // +0x60 (8B)
    id _extObserver; // +0x68 (8B)
    id _cfgObserver; // +0x70 (8B)
}
@property (nonatomic, copy) NSArray *builtinTemplates;
@property (nonatomic, copy) NSArray *externalTemplates;
@property (nonatomic, copy) NSArray *instances;
@property (nonatomic, strong) UIView *topBar;
@property (nonatomic, strong) UIButton *backBtn;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIButton *fullPreviewBtn;
@property (nonatomic, strong) UIView *stageCard;
@property (nonatomic, strong) TKKSMessageOverlayView *previewOverlay;
@property (nonatomic, strong) UILabel *stageHintLabel;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) id storeObserver;
@property (nonatomic, strong) id extObserver;
@property (nonatomic, strong) id cfgObserver;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)reloadStoreData; // IMP: 0x12052c
- (void)refreshPreviewLive; // IMP: 0x1205f8
- (void)updateStageHintText; // IMP: 0x120668
- (void)viewDidLoad; // IMP: 0x12073c
- (void)viewWillAppear:(BOOL)arg1; // IMP: 0x120d7c
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x120df8
- (void)viewWillDisappear:(BOOL)arg1; // IMP: 0x120e40
- (void)dealloc; // IMP: 0x120e88
- (void)viewDidLayoutSubviews; // IMP: 0x120f60
- (void)closeSelf; // IMP: 0x1211ac
- (void)openFullScreenPreview; // IMP: 0x121244
- (void)showImportResultAlert:(id)arg1; // IMP: 0x121278
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x121368
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x121370
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x1213ec
- (id)makeAddPillButtonWithTitle:(id)arg1 enabled:(BOOL)arg2 tag:(NSInteger)arg3; // IMP: 0x1214bc
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x121618
- (void)addTemplateTapped:(id)arg1; // IMP: 0x122014
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x122164
- (id)builtinTemplates; // IMP: 0x122d9c
- (void)setBuiltinTemplates:(id)arg1; // IMP: 0x122da8
- (id)externalTemplates; // IMP: 0x122db4
- (void)setExternalTemplates:(id)arg1; // IMP: 0x122dc0
- (id)instances; // IMP: 0x122dcc
- (void)setInstances:(id)arg1; // IMP: 0x122dd8
- (id)topBar; // IMP: 0x122de4
- (void)setTopBar:(id)arg1; // IMP: 0x122df0
- (id)backBtn; // IMP: 0x122e1c
- (void)setBackBtn:(id)arg1; // IMP: 0x122e28
- (id)titleLabel; // IMP: 0x122e54
- (void)setTitleLabel:(id)arg1; // IMP: 0x122e60
- (id)fullPreviewBtn; // IMP: 0x122e8c
- (void)setFullPreviewBtn:(id)arg1; // IMP: 0x122e98
- (id)stageCard; // IMP: 0x122ec4
- (void)setStageCard:(id)arg1; // IMP: 0x122ed0
- (id)previewOverlay; // IMP: 0x122efc
- (void)setPreviewOverlay:(id)arg1; // IMP: 0x122f08
- (id)stageHintLabel; // IMP: 0x122f34
- (void)setStageHintLabel:(id)arg1; // IMP: 0x122f40
- (id)tableView; // IMP: 0x122f6c
- (void)setTableView:(id)arg1; // IMP: 0x122f78
- (id)storeObserver; // IMP: 0x122fa4
- (void)setStoreObserver:(id)arg1; // IMP: 0x122fb0
- (id)extObserver; // IMP: 0x122fdc
- (void)setExtObserver:(id)arg1; // IMP: 0x122fe8
- (id)cfgObserver; // IMP: 0x123014
- (void)setCfgObserver:(id)arg1; // IMP: 0x123020
@end

// Binary Class Addr: 0x8819c0 | Module: TKKS/Core | Size: 40 bytes
@interface TKKSChannelGroup : NSObject {
@public
    NSString *_groupId; // +0x8 (8B)
    NSString *_name; // +0x10 (8B)
    NSArray *_items; // +0x18 (8B)
    NSInteger _unread; // +0x20 (8B)
}
@property (nonatomic, copy) NSString *groupId;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, strong) NSArray *items;
@property (nonatomic) NSInteger unread;
- (id)groupId; // IMP: 0x124284
- (void)setGroupId:(id)arg1; // IMP: 0x124288
- (id)name; // IMP: 0x12428c
- (void)setName:(id)arg1; // IMP: 0x124290
- (id)items; // IMP: 0x124294
- (void)setItems:(id)arg1; // IMP: 0x124298
- (NSInteger)unread; // IMP: 0x1242b4
- (void)setUnread:(NSInteger)arg1; // IMP: 0x1242b8
@end

// Binary Class Addr: 0x881a10 | Module: TKKS/ChatAndMessage | Size: 232 bytes
@interface TKKSChatEditorialNavBar : UIView {
@public
    BOOL _showCallButton; // +0x8 (1B)
    BOOL _isOnline; // +0x9 (1B)
    BOOL _lightBackdrop; // +0xa (1B)
    id /* block */ _onTapBack; // +0x10 (8B)
    id /* block */ _onTapCall; // +0x18 (8B)
    id /* block */ _onTapAvatarDetail; // +0x20 (8B)
    TKKSGlassCardView *_backGlass; // +0x28 (8B)
    UIButton *_backButton; // +0x30 (8B)
    UIImageView *_backChevronView; // +0x38 (8B)
    UILabel *_unreadLabel; // +0x40 (8B)
    TKKSGlassCardView *_titleGlass; // +0x48 (8B)
    UIButton *_titleTapButton; // +0x50 (8B)
    UILabel *_subtitleLabel; // +0x58 (8B)
    UILabel *_titleLabel; // +0x60 (8B)
    UIView *_streakPill; // +0x68 (8B)
    UIImageView *_streakIconView; // +0x70 (8B)
    UILabel *_streakCountLabel; // +0x78 (8B)
    TKKSGlassCardView *_rightCapsule; // +0x80 (8B)
    UIButton *_callButton; // +0x88 (8B)
    UIView *_capsuleDivider; // +0x90 (8B)
    UIButton *_avatarButton; // +0x98 (8B)
    UIImageView *_avatarImageView; // +0xa0 (8B)
    UIView *_onlineDotView; // +0xa8 (8B)
    NSString *_currentTitle; // +0xb0 (8B)
    NSString *_currentSubtitle; // +0xb8 (8B)
    NSInteger _currentStreakDays; // +0xc0 (8B)
    UIImage *_nativeStreakIcon; // +0xc8 (8B)
    NSString *_currentAvatarURL; // +0xd0 (8B)
    NSInteger _currentUnreadCount; // +0xd8 (8B)
    double _backdropLuminance; // +0xe0 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *backGlass;
@property (nonatomic, strong) UIButton *backButton;
@property (nonatomic, strong) UIImageView *backChevronView;
@property (nonatomic, strong) UILabel *unreadLabel;
@property (nonatomic, strong) TKKSGlassCardView *titleGlass;
@property (nonatomic, strong) UIButton *titleTapButton;
@property (nonatomic, strong) UILabel *subtitleLabel;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIView *streakPill;
@property (nonatomic, strong) UIImageView *streakIconView;
@property (nonatomic, strong) UILabel *streakCountLabel;
@property (nonatomic, strong) TKKSGlassCardView *rightCapsule;
@property (nonatomic, strong) UIButton *callButton;
@property (nonatomic, strong) UIView *capsuleDivider;
@property (nonatomic, strong) UIButton *avatarButton;
@property (nonatomic, strong) UIImageView *avatarImageView;
@property (nonatomic, strong) UIView *onlineDotView;
@property (nonatomic, copy) NSString *currentTitle;
@property (nonatomic, copy) NSString *currentSubtitle;
@property (nonatomic) NSInteger currentStreakDays;
@property (nonatomic, strong) UIImage *nativeStreakIcon;
@property (nonatomic, copy) NSString *currentAvatarURL;
@property (nonatomic) NSInteger currentUnreadCount;
@property (nonatomic) BOOL showCallButton;
@property (nonatomic) BOOL isOnline;
@property (nonatomic) BOOL lightBackdrop;
@property (nonatomic) double backdropLuminance;
@property (nonatomic, copy) id /* block */ onTapBack;
@property (nonatomic, copy) id /* block */ onTapCall;
@property (nonatomic, copy) id /* block */ onTapAvatarDetail;
- (CGRect)avatarFrameInView:(id)arg1; // IMP: 0x1293d0
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x12942c
- (void)setupUI; // IMP: 0x129498
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x129b28
- (void)handleTapBack; // IMP: 0x129b8c
- (void)handleTapCall; // IMP: 0x129bd8
- (void)handleTapAvatarDetail; // IMP: 0x129c24
- (id)streakAccentColorForDays:(NSInteger)arg1; // IMP: 0x129c70
- (void)updateWithTitle:(id)arg1 subtitle:(id)arg2 streakDays:(NSInteger)arg3 streakIcon:(id)arg4 unreadCount:(NSInteger)arg5 avatarImage:(id)arg6 avatarURL:(id)arg7 isOnline:(BOOL)arg8 showCallButton:(BOOL)arg9; // IMP: 0x129d20
- (void)setLightBackdrop:(BOOL)arg1 backdropLuminance:(double)arg2; // IMP: 0x12a1dc
- (void)refreshAppearance; // IMP: 0x12a1f8
- (void)applyContrastAppearance; // IMP: 0x12a1fc
- (void)layoutSubviews; // IMP: 0x12a758
- (id /* block */)onTapBack; // IMP: 0x12acd8
- (void)setOnTapBack:(id /* block */)arg1; // IMP: 0x12ace4
- (id /* block */)onTapCall; // IMP: 0x12acf0
- (void)setOnTapCall:(id /* block */)arg1; // IMP: 0x12acfc
- (id /* block */)onTapAvatarDetail; // IMP: 0x12ad08
- (void)setOnTapAvatarDetail:(id /* block */)arg1; // IMP: 0x12ad14
- (id)backGlass; // IMP: 0x12ad20
- (void)setBackGlass:(id)arg1; // IMP: 0x12ad2c
- (id)backButton; // IMP: 0x12ad58
- (void)setBackButton:(id)arg1; // IMP: 0x12ad64
- (id)backChevronView; // IMP: 0x12ad90
- (void)setBackChevronView:(id)arg1; // IMP: 0x12ad9c
- (id)unreadLabel; // IMP: 0x12adc8
- (void)setUnreadLabel:(id)arg1; // IMP: 0x12add4
- (id)titleGlass; // IMP: 0x12ae00
- (void)setTitleGlass:(id)arg1; // IMP: 0x12ae0c
- (id)titleTapButton; // IMP: 0x12ae38
- (void)setTitleTapButton:(id)arg1; // IMP: 0x12ae44
- (id)subtitleLabel; // IMP: 0x12ae70
- (void)setSubtitleLabel:(id)arg1; // IMP: 0x12ae7c
- (id)titleLabel; // IMP: 0x12aea8
- (void)setTitleLabel:(id)arg1; // IMP: 0x12aeb4
- (id)streakPill; // IMP: 0x12aee0
- (void)setStreakPill:(id)arg1; // IMP: 0x12aeec
- (id)streakIconView; // IMP: 0x12af18
- (void)setStreakIconView:(id)arg1; // IMP: 0x12af24
- (id)streakCountLabel; // IMP: 0x12af50
- (void)setStreakCountLabel:(id)arg1; // IMP: 0x12af5c
- (id)rightCapsule; // IMP: 0x12af88
- (void)setRightCapsule:(id)arg1; // IMP: 0x12af94
- (id)callButton; // IMP: 0x12afc0
- (void)setCallButton:(id)arg1; // IMP: 0x12afcc
- (id)capsuleDivider; // IMP: 0x12aff8
- (void)setCapsuleDivider:(id)arg1; // IMP: 0x12b004
- (id)avatarButton; // IMP: 0x12b030
- (void)setAvatarButton:(id)arg1; // IMP: 0x12b03c
- (id)avatarImageView; // IMP: 0x12b068
- (void)setAvatarImageView:(id)arg1; // IMP: 0x12b074
- (id)onlineDotView; // IMP: 0x12b0a0
- (void)setOnlineDotView:(id)arg1; // IMP: 0x12b0ac
- (id)currentTitle; // IMP: 0x12b0d8
- (void)setCurrentTitle:(id)arg1; // IMP: 0x12b0e4
- (id)currentSubtitle; // IMP: 0x12b0f0
- (void)setCurrentSubtitle:(id)arg1; // IMP: 0x12b0fc
- (NSInteger)currentStreakDays; // IMP: 0x12b108
- (void)setCurrentStreakDays:(NSInteger)arg1; // IMP: 0x12b114
- (id)nativeStreakIcon; // IMP: 0x12b120
- (void)setNativeStreakIcon:(id)arg1; // IMP: 0x12b12c
- (id)currentAvatarURL; // IMP: 0x12b158
- (void)setCurrentAvatarURL:(id)arg1; // IMP: 0x12b164
- (NSInteger)currentUnreadCount; // IMP: 0x12b170
- (void)setCurrentUnreadCount:(NSInteger)arg1; // IMP: 0x12b17c
- (BOOL)showCallButton; // IMP: 0x12b188
- (void)setShowCallButton:(BOOL)arg1; // IMP: 0x12b194
- (BOOL)isOnline; // IMP: 0x12b1a0
- (void)setIsOnline:(BOOL)arg1; // IMP: 0x12b1ac
- (BOOL)lightBackdrop; // IMP: 0x12b1b8
- (void)setLightBackdrop:(BOOL)arg1; // IMP: 0x12b1c4
- (double)backdropLuminance; // IMP: 0x12b1d0
- (void)setBackdropLuminance:(double)arg1; // IMP: 0x12b1dc
@end

// Binary Class Addr: 0x881a60 | Module: TKKS/ChatAndMessage | Size: 152 bytes
@interface TKKSChatTelegramOverlayView : UIView {
@public
    BOOL _expanded; // +0x8 (1B)
    BOOL _showCall; // +0x9 (1B)
    BOOL _streakOriginalInteraction; // +0xa (1B)
    BOOL _streakOriginalTranslates; // +0xb (1B)
    id /* block */ _onTapBack; // +0x10 (8B)
    id /* block */ _onTapCall; // +0x18 (8B)
    id /* block */ _onTapDetail; // +0x20 (8B)
    TKKSGlassCardView *_namePill; // +0x28 (8B)
    UILabel *_nameLabel; // +0x30 (8B)
    UIView *_rail; // +0x38 (8B)
    NSMutableArray *_railButtons; // +0x40 (8B)
    NSMutableArray *_railGlassViews; // +0x48 (8B)
    UIView *_streakView; // +0x50 (8B)
    UIView *_streakOriginalSuperview; // +0x58 (8B)
    NSUInteger _streakOriginalIndex; // +0x60 (8B)
    UIImage *_avatarImage; // +0x68 (8B)
    NSString *_avatarURL; // +0x70 (8B)
    CGRect _streakOriginalFrame; // +0x78 (32B)
}
@property (nonatomic, strong) TKKSGlassCardView *namePill;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UIView *rail;
@property (nonatomic, strong) NSMutableArray *railButtons;
@property (nonatomic, strong) NSMutableArray *railGlassViews;
@property (nonatomic) BOOL expanded;
@property (nonatomic) BOOL showCall;
@property (nonatomic, weak) UIView *streakView;
@property (nonatomic, weak) UIView *streakOriginalSuperview;
@property (nonatomic) NSUInteger streakOriginalIndex;
@property (nonatomic) CGRect streakOriginalFrame;
@property (nonatomic) BOOL streakOriginalInteraction;
@property (nonatomic) BOOL streakOriginalTranslates;
@property (nonatomic, strong) UIImage *avatarImage;
@property (nonatomic, copy) NSString *avatarURL;
@property (nonatomic, copy) id /* block */ onTapBack;
@property (nonatomic, copy) id /* block */ onTapCall;
@property (nonatomic, copy) id /* block */ onTapDetail;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x12b270
- (void)namePillTapped; // IMP: 0x12b3e0
- (id)currentItems; // IMP: 0x12b42c
- (void)rebuildRailButtons; // IMP: 0x12b4c0
- (void)railButtonTapped:(id)arg1; // IMP: 0x12b91c
- (void)restoreStreakView; // IMP: 0x12bb90
- (void)adoptStreakView:(id)arg1; // IMP: 0x12bc88
- (void)updateWithTitle:(id)arg1 avatarImage:(id)arg2 avatarURL:(id)arg3 showCallButton:(BOOL)arg4 streakView:(id)arg5; // IMP: 0x12be5c
- (void)refreshAppearance; // IMP: 0x12bfa0
- (void)layoutSubviews; // IMP: 0x12c194
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x12c784
- (id /* block */)onTapBack; // IMP: 0x12c8a4
- (void)setOnTapBack:(id /* block */)arg1; // IMP: 0x12c8b0
- (id /* block */)onTapCall; // IMP: 0x12c8bc
- (void)setOnTapCall:(id /* block */)arg1; // IMP: 0x12c8c8
- (id /* block */)onTapDetail; // IMP: 0x12c8d4
- (void)setOnTapDetail:(id /* block */)arg1; // IMP: 0x12c8e0
- (id)namePill; // IMP: 0x12c8ec
- (void)setNamePill:(id)arg1; // IMP: 0x12c8f8
- (id)nameLabel; // IMP: 0x12c924
- (void)setNameLabel:(id)arg1; // IMP: 0x12c930
- (id)rail; // IMP: 0x12c95c
- (void)setRail:(id)arg1; // IMP: 0x12c968
- (id)railButtons; // IMP: 0x12c994
- (void)setRailButtons:(id)arg1; // IMP: 0x12c9a0
- (id)railGlassViews; // IMP: 0x12c9cc
- (void)setRailGlassViews:(id)arg1; // IMP: 0x12c9d8
- (BOOL)expanded; // IMP: 0x12ca04
- (void)setExpanded:(BOOL)arg1; // IMP: 0x12ca10
- (BOOL)showCall; // IMP: 0x12ca1c
- (void)setShowCall:(BOOL)arg1; // IMP: 0x12ca28
- (id)streakView; // IMP: 0x12ca34
- (void)setStreakView:(id)arg1; // IMP: 0x12ca50
- (id)streakOriginalSuperview; // IMP: 0x12ca60
- (void)setStreakOriginalSuperview:(id)arg1; // IMP: 0x12ca7c
- (NSUInteger)streakOriginalIndex; // IMP: 0x12ca8c
- (void)setStreakOriginalIndex:(NSUInteger)arg1; // IMP: 0x12ca98
- (CGRect)streakOriginalFrame; // IMP: 0x12caa4
- (void)setStreakOriginalFrame:(CGRect)arg1; // IMP: 0x12cab0
- (BOOL)streakOriginalInteraction; // IMP: 0x12cabc
- (void)setStreakOriginalInteraction:(BOOL)arg1; // IMP: 0x12cac8
- (BOOL)streakOriginalTranslates; // IMP: 0x12cad4
- (void)setStreakOriginalTranslates:(BOOL)arg1; // IMP: 0x12cae0
- (id)avatarImage; // IMP: 0x12caec
- (void)setAvatarImage:(id)arg1; // IMP: 0x12caf8
- (id)avatarURL; // IMP: 0x12cb24
- (void)setAvatarURL:(id)arg1; // IMP: 0x12cb30
@end

// Binary Class Addr: 0x881ab0 | Module: TKKS/ChatAndMessage | Size: 48 bytes
@interface TKKSChatTelegramCellDecorView : UIView {
@public
    id /* block */ _onTapAvatar; // +0x8 (8B)
    UIButton *_avatarButton; // +0x10 (8B)
    UIImageView *_avatarImageView; // +0x18 (8B)
    UILabel *_dateLabel; // +0x20 (8B)
    UILabel *_smallTimeLabel; // +0x28 (8B)
}
@property (nonatomic, strong) UIButton *avatarButton;
@property (nonatomic, strong) UIImageView *avatarImageView;
@property (nonatomic, strong) UILabel *dateLabel;
@property (nonatomic, strong) UILabel *smallTimeLabel;
@property (nonatomic, copy) id /* block */ onTapAvatar;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x12cd38
- (void)avatarTapped; // IMP: 0x12ce6c
- (void)configureWithFromMe:(BOOL)arg1 groupStart:(BOOL)arg2 groupEnd:(BOOL)arg3 timestamp:(double)arg4 avatarImage:(id)arg5 avatarURL:(id)arg6 bodyRect:(CGRect)arg7 cellWidth:(double)arg8 lightBackdrop:(BOOL)arg9; // IMP: 0x12ceb8
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x12d9b0
- (id /* block */)onTapAvatar; // IMP: 0x12da28
- (void)setOnTapAvatar:(id /* block */)arg1; // IMP: 0x12da34
- (id)avatarButton; // IMP: 0x12da40
- (void)setAvatarButton:(id)arg1; // IMP: 0x12da4c
- (id)avatarImageView; // IMP: 0x12da78
- (void)setAvatarImageView:(id)arg1; // IMP: 0x12da84
- (id)dateLabel; // IMP: 0x12dab0
- (void)setDateLabel:(id)arg1; // IMP: 0x12dabc
- (id)smallTimeLabel; // IMP: 0x12dae8
- (void)setSmallTimeLabel:(id)arg1; // IMP: 0x12daf4
@end

// Binary Class Addr: 0x881b50 | Module: TKKS/Profile | Size: 64 bytes
@interface TKKSDailyAvatarCell : UICollectionViewCell {
@public
    CAGradientLayer *_ringGradient; // +0x8 (8B)
    CAShapeLayer *_ringMask; // +0x10 (8B)
    UIView *_ringHost; // +0x18 (8B)
    UIImageView *_avatarView; // +0x20 (8B)
    UIView *_onlineDotView; // +0x28 (8B)
    UILabel *_nameLabel; // +0x30 (8B)
    TKKSSkylightAvatarItem *_representedItem; // +0x38 (8B)
}
@property (nonatomic, strong) CAGradientLayer *ringGradient;
@property (nonatomic, strong) CAShapeLayer *ringMask;
@property (nonatomic, strong) UIView *ringHost;
@property (nonatomic, strong) UIImageView *avatarView;
@property (nonatomic, strong) UIView *onlineDotView;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) TKKSSkylightAvatarItem *representedItem;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x13442c
- (void)configureWithItem:(id)arg1; // IMP: 0x13485c
- (id)ringGradient; // IMP: 0x134b04
- (void)setRingGradient:(id)arg1; // IMP: 0x134b10
- (id)ringMask; // IMP: 0x134b3c
- (void)setRingMask:(id)arg1; // IMP: 0x134b48
- (id)ringHost; // IMP: 0x134b74
- (void)setRingHost:(id)arg1; // IMP: 0x134b80
- (id)avatarView; // IMP: 0x134bac
- (void)setAvatarView:(id)arg1; // IMP: 0x134bb8
- (id)onlineDotView; // IMP: 0x134be4
- (void)setOnlineDotView:(id)arg1; // IMP: 0x134bf0
- (id)nameLabel; // IMP: 0x134c1c
- (void)setNameLabel:(id)arg1; // IMP: 0x134c28
- (id)representedItem; // IMP: 0x134c54
- (void)setRepresentedItem:(id)arg1; // IMP: 0x134c60
@end

// Binary Class Addr: 0x881bf0 | Module: TKKS/Core | Size: 88 bytes
@interface TKKSInsRulerSlider : UIControl {
@public
    UIView *_ticksWrap; // +0x8 (8B)
    NSArray *_ticks; // +0x10 (8B)
    UIView *_trackBg; // +0x18 (8B)
    UIView *_trackFill; // +0x20 (8B)
    UIView *_knob; // +0x28 (8B)
    UISelectionFeedbackGenerator *_haptic; // +0x30 (8B)
    NSInteger _minVal; // +0x38 (8B)
    NSInteger _maxVal; // +0x40 (8B)
    NSInteger _value; // +0x48 (8B)
    id /* block */ _onValueChanged; // +0x50 (8B)
}
@property (nonatomic) NSInteger minVal;
@property (nonatomic) NSInteger maxVal;
@property (nonatomic) NSInteger value;
@property (nonatomic, copy) id /* block */ onValueChanged;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x136a34
- (void)layoutSubviews; // IMP: 0x136c68
- (void)updateWithPoint:(CGPoint)arg1; // IMP: 0x136f84
- (BOOL)beginTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x137064
- (BOOL)continueTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x1370f0
- (void)endTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x137114
- (void)cancelTrackingWithEvent:(id)arg1; // IMP: 0x137158
- (NSInteger)minVal; // IMP: 0x13719c
- (void)setMinVal:(NSInteger)arg1; // IMP: 0x1371a8
- (NSInteger)maxVal; // IMP: 0x1371b4
- (void)setMaxVal:(NSInteger)arg1; // IMP: 0x1371c0
- (NSInteger)value; // IMP: 0x1371cc
- (void)setValue:(NSInteger)arg1; // IMP: 0x1371d8
- (id /* block */)onValueChanged; // IMP: 0x1371e4
- (void)setOnValueChanged:(id /* block */)arg1; // IMP: 0x1371f0
@end

// Binary Class Addr: 0x881c40 | Module: TKKS/CardsAndHeaders | Size: 152 bytes
@interface TKKSInsCardMaterialSheetVC : UIViewController {
@public
    UIView *_dimView; // +0x8 (8B)
    UIView *_sheet; // +0x10 (8B)
    UIView *_grabber; // +0x18 (8B)
    UILabel *_titleLbl; // +0x20 (8B)
    NSMutableArray *_modeButtons; // +0x28 (8B)
    UIView *_frostBox; // +0x30 (8B)
    UILabel *_toneTitleLbl; // +0x38 (8B)
    UISegmentedControl *_toneSeg; // +0x40 (8B)
    UILabel *_blurTitleLbl; // +0x48 (8B)
    UILabel *_blurValLbl; // +0x50 (8B)
    UIButton *_blurResetBtn; // +0x58 (8B)
    TKKSInsRulerSlider *_ruler; // +0x60 (8B)
    UIButton *_doneBtn; // +0x68 (8B)
    NSInteger _mode; // +0x70 (8B)
    NSInteger _tone; // +0x78 (8B)
    NSInteger _blurPct; // +0x80 (8B)
    BOOL _isDismissing; // +0x88 (1B)
    TKKSGlassCardView *_targetCard; // +0x90 (8B)
}
@property (nonatomic, weak) TKKSGlassCardView *targetCard;
- (void)viewDidLoad; // IMP: 0x1372ac
- (void)viewDidAppear:(BOOL)arg1; // IMP: 0x137aa0
- (void)viewDidLayoutSubviews; // IMP: 0x137b54
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x137b9c
- (void)applyThemeAndSelection; // IMP: 0x137bcc
- (void)layoutSheetAnimated:(BOOL)arg1; // IMP: 0x137fc0
- (void)handleModeBtnTap:(id)arg1; // IMP: 0x1381c8
- (void)handleToneChanged:(id)arg1; // IMP: 0x13822c
- (void)handleBlurReset; // IMP: 0x138278
- (void)dismissSheet; // IMP: 0x138304
- (id)targetCard; // IMP: 0x13839c
- (void)setTargetCard:(id)arg1; // IMP: 0x1383b8
@end

// Binary Class Addr: 0x881d30 | Module: TKKS/Core | Size: 40 bytes
@interface TKKSLetterGroup : NSObject {
@public
    NSString *_groupId; // +0x8 (8B)
    NSString *_name; // +0x10 (8B)
    NSArray *_items; // +0x18 (8B)
    NSInteger _unread; // +0x20 (8B)
}
@property (nonatomic, copy) NSString *groupId;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, strong) NSArray *items;
@property (nonatomic) NSInteger unread;
- (id)groupId; // IMP: 0x14043c
- (void)setGroupId:(id)arg1; // IMP: 0x140440
- (id)name; // IMP: 0x140444
- (void)setName:(id)arg1; // IMP: 0x140448
- (id)items; // IMP: 0x14044c
- (void)setItems:(id)arg1; // IMP: 0x140450
- (NSInteger)unread; // IMP: 0x14046c
- (void)setUnread:(NSInteger)arg1; // IMP: 0x140470
@end

// Binary Class Addr: 0x881d58 | Module: TKKS/Core | Size: 104 bytes
@interface TKKSLetterPaperView : UIView {
@public
    CAShapeLayer *_shapeLayer; // +0x8 (8B)
    CAShapeLayer *_maskLayer; // +0x10 (8B)
    TKKSGlassCardView *_glassView; // +0x18 (8B)
    CAShapeLayer *_contentMaskLayer; // +0x20 (8B)
    UIView *_contentView; // +0x28 (8B)
    UIView *_rowsView; // +0x30 (8B)
    double _savedScrollOffsetY; // +0x38 (8B)
    BOOL _expanded; // +0x40 (1B)
    BOOL _shrunk; // +0x41 (1B)
    BOOL _glassMode; // +0x42 (1B)
    TKKSLetterGroup *_group; // +0x48 (8B)
    id /* block */ _onTapHeader; // +0x50 (8B)
    id /* block */ _onTapItem; // +0x58 (8B)
    id /* block */ _onLongPressItem; // +0x60 (8B)
}
@property (nonatomic, strong) TKKSLetterGroup *group;
@property (nonatomic) BOOL expanded;
@property (nonatomic) BOOL shrunk;
@property (nonatomic) BOOL glassMode;
@property (nonatomic, copy) id /* block */ onTapHeader;
@property (nonatomic, copy) id /* block */ onTapItem;
@property (nonatomic, copy) id /* block */ onLongPressItem;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x140494
- (NSUInteger)visibleRowCount; // IMP: 0x1406a4
- (double)paperHeight; // IMP: 0x140700
- (id)paperPathInRect:(CGRect)arg1; // IMP: 0x14078c
- (void)layoutSubviews; // IMP: 0x140934
- (void)rebuild; // IMP: 0x140d60
- (id)rowsView; // IMP: 0x141aa4
- (void)paperPressDown; // IMP: 0x141acc
- (void)paperPressUp; // IMP: 0x141b28
- (void)headerTapped; // IMP: 0x141b84
- (void)rowTapped:(id)arg1; // IMP: 0x141bd0
- (void)rowLongPressed:(id)arg1; // IMP: 0x141cb0
- (id)group; // IMP: 0x141dc4
- (void)setGroup:(id)arg1; // IMP: 0x141dd0
- (BOOL)expanded; // IMP: 0x141dfc
- (void)setExpanded:(BOOL)arg1; // IMP: 0x141e08
- (BOOL)shrunk; // IMP: 0x141e14
- (void)setShrunk:(BOOL)arg1; // IMP: 0x141e20
- (BOOL)glassMode; // IMP: 0x141e2c
- (void)setGlassMode:(BOOL)arg1; // IMP: 0x141e38
- (id /* block */)onTapHeader; // IMP: 0x141e44
- (void)setOnTapHeader:(id /* block */)arg1; // IMP: 0x141e50
- (id /* block */)onTapItem; // IMP: 0x141e5c
- (void)setOnTapItem:(id /* block */)arg1; // IMP: 0x141e68
- (id /* block */)onLongPressItem; // IMP: 0x141e74
- (void)setOnLongPressItem:(id /* block */)arg1; // IMP: 0x141e80
@end

// Binary Class Addr: 0x881df8 | Module: TKKS/ChatAndMessage | Size: 144 bytes
@interface TKKSChatItem : NSObject {
@public
    BOOL _isPinned; // +0x8 (1B)
    BOOL _isMuted; // +0x9 (1B)
    BOOL _isMutualFriend; // +0xa (1B)
    BOOL _hasUnreadDot; // +0xb (1B)
    BOOL _streakDimmed; // +0xc (1B)
    NSString *_identifier; // +0x10 (8B)
    NSString *_title; // +0x18 (8B)
    NSString *_subtitle; // +0x20 (8B)
    NSString *_timeText; // +0x28 (8B)
    NSString *_avatarURL; // +0x30 (8B)
    UIImage *_placeholderAvatar; // +0x38 (8B)
    NSInteger _unreadCount; // +0x40 (8B)
    NSInteger _category; // +0x48 (8B)
    NSInteger _streakDays; // +0x50 (8B)
    NSString *_streakText; // +0x58 (8B)
    NSString *_streakIconURL; // +0x60 (8B)
    UIImage *_streakIconImage; // +0x68 (8B)
    UIColor *_streakTextColor; // +0x70 (8B)
    NSString *_streakLevel; // +0x78 (8B)
    id _nativeModel; // +0x80 (8B)
    NSIndexPath *_nativeIndexPath; // +0x88 (8B)
}
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *subtitle;
@property (nonatomic, copy) NSString *timeText;
@property (nonatomic, copy) NSString *avatarURL;
@property (nonatomic, strong) UIImage *placeholderAvatar;
@property (nonatomic) BOOL isPinned;
@property (nonatomic) BOOL isMuted;
@property (nonatomic) BOOL isMutualFriend;
@property (nonatomic) NSInteger unreadCount;
@property (nonatomic) BOOL hasUnreadDot;
@property (nonatomic) NSInteger category;
@property (nonatomic) NSInteger streakDays;
@property (nonatomic, copy) NSString *streakText;
@property (nonatomic, copy) NSString *streakIconURL;
@property (nonatomic, strong) UIImage *streakIconImage;
@property (nonatomic, strong) UIColor *streakTextColor;
@property (nonatomic, copy) NSString *streakLevel;
@property (nonatomic) BOOL streakDimmed;
@property (nonatomic, strong) id nativeModel;
@property (nonatomic, strong) NSIndexPath *nativeIndexPath;
- (id)streakDisplaySignature; // IMP: 0x037cac
- (id)identifier; // IMP: 0x037e94
- (void)setIdentifier:(id)arg1; // IMP: 0x037e98
- (id)title; // IMP: 0x037e9c
- (void)setTitle:(id)arg1; // IMP: 0x037ea0
- (id)subtitle; // IMP: 0x037ea4
- (void)setSubtitle:(id)arg1; // IMP: 0x037ea8
- (id)timeText; // IMP: 0x037eac
- (void)setTimeText:(id)arg1; // IMP: 0x037eb0
- (id)avatarURL; // IMP: 0x037eb4
- (void)setAvatarURL:(id)arg1; // IMP: 0x037eb8
- (id)placeholderAvatar; // IMP: 0x037ebc
- (void)setPlaceholderAvatar:(id)arg1; // IMP: 0x037ec0
- (BOOL)isPinned; // IMP: 0x037edc
- (void)setIsPinned:(BOOL)arg1; // IMP: 0x037ee0
- (BOOL)isMuted; // IMP: 0x037ee4
- (void)setIsMuted:(BOOL)arg1; // IMP: 0x037ee8
- (BOOL)isMutualFriend; // IMP: 0x037eec
- (void)setIsMutualFriend:(BOOL)arg1; // IMP: 0x037ef0
- (NSInteger)unreadCount; // IMP: 0x037ef4
- (void)setUnreadCount:(NSInteger)arg1; // IMP: 0x037ef8
- (BOOL)hasUnreadDot; // IMP: 0x037efc
- (void)setHasUnreadDot:(BOOL)arg1; // IMP: 0x037f00
- (NSInteger)category; // IMP: 0x037f04
- (void)setCategory:(NSInteger)arg1; // IMP: 0x037f08
- (NSInteger)streakDays; // IMP: 0x037f0c
- (void)setStreakDays:(NSInteger)arg1; // IMP: 0x037f10
- (id)streakText; // IMP: 0x037f14
- (void)setStreakText:(id)arg1; // IMP: 0x037f18
- (id)streakIconURL; // IMP: 0x037f1c
- (void)setStreakIconURL:(id)arg1; // IMP: 0x037f20
- (id)streakIconImage; // IMP: 0x037f24
- (void)setStreakIconImage:(id)arg1; // IMP: 0x037f28
- (id)streakTextColor; // IMP: 0x037f44
- (void)setStreakTextColor:(id)arg1; // IMP: 0x037f48
- (id)streakLevel; // IMP: 0x037f64
- (void)setStreakLevel:(id)arg1; // IMP: 0x037f68
- (BOOL)streakDimmed; // IMP: 0x037f6c
- (void)setStreakDimmed:(BOOL)arg1; // IMP: 0x037f70
- (id)nativeModel; // IMP: 0x037f74
- (void)setNativeModel:(id)arg1; // IMP: 0x037f78
- (id)nativeIndexPath; // IMP: 0x037f94
- (void)setNativeIndexPath:(id)arg1; // IMP: 0x037f98
@end

// Binary Class Addr: 0x882118 | Module: TKKS/Core | Size: 8 bytes
@interface TKKSScrollableTableView : UITableView {
@public
}
- (BOOL)touchesShouldCancelInContentView:(id)arg1; // IMP: 0x1551a4
@end

// Binary Class Addr: 0x882168 | Module: TKKS/ChatAndMessage | Size: 56 bytes
@interface TKKSConversationRow : UIView {
@public
    BOOL _swipeRevealed; // +0x8 (1B)
    UIControl *_chatContent; // +0x10 (8B)
    UIStackView *_swipeButtons; // +0x18 (8B)
    id /* block */ _requestSwipeActions; // +0x20 (8B)
    id /* block */ _onReveal; // +0x28 (8B)
    id /* block */ _onLongPress; // +0x30 (8B)
}
@property (nonatomic, assign, readonly) UIControl *chatContent;
@property (nonatomic, strong) UIStackView *swipeButtons;
@property (nonatomic) BOOL swipeRevealed;
@property (nonatomic, copy) id /* block */ requestSwipeActions;
@property (nonatomic, copy) id /* block */ onReveal;
@property (nonatomic, copy) id /* block */ onLongPress;
- (id)initWithConversationActions:(BOOL)arg1; // IMP: 0x155200
- (void)layoutSubviews; // IMP: 0x1552f0
- (void)closeSwipeAnimated:(BOOL)arg1; // IMP: 0x1553dc
- (void)updateSwipeLayoutAnimated:(BOOL)arg1; // IMP: 0x155414
- (void)handleConversationLongPress:(id)arg1; // IMP: 0x155488
- (void)handleConversationSwipe:(id)arg1; // IMP: 0x1554f8
- (id)chatContent; // IMP: 0x155870
- (id)swipeButtons; // IMP: 0x15587c
- (void)setSwipeButtons:(id)arg1; // IMP: 0x155888
- (BOOL)swipeRevealed; // IMP: 0x1558b4
- (void)setSwipeRevealed:(BOOL)arg1; // IMP: 0x1558c0
- (id /* block */)requestSwipeActions; // IMP: 0x1558cc
- (void)setRequestSwipeActions:(id /* block */)arg1; // IMP: 0x1558d8
- (id /* block */)onReveal; // IMP: 0x1558e4
- (void)setOnReveal:(id /* block */)arg1; // IMP: 0x1558f0
- (id /* block */)onLongPress; // IMP: 0x1558fc
- (void)setOnLongPress:(id /* block */)arg1; // IMP: 0x155908
@end

// Binary Class Addr: 0x8821b8 | Module: TKKS/Core | Size: 120 bytes
@interface TKKSAccordionSectionCell : UITableViewCell {
@public
    TKKSGlassCardView *_cardView; // +0x8 (8B)
    UIButton *_headerButton; // +0x10 (8B)
    UIImageView *_iconView; // +0x18 (8B)
    UILabel *_titleLabel; // +0x20 (8B)
    UILabel *_headerUnreadBadge; // +0x28 (8B)
    UIView *_headerMutedDot; // +0x30 (8B)
    UIImageView *_chevronView; // +0x38 (8B)
    UIView *_rowsContainer; // +0x40 (8B)
    NSString *_lastBucketSignature; // +0x48 (8B)
    id /* block */ _onToggleExpand; // +0x50 (8B)
    id /* block */ _onSelectItem; // +0x58 (8B)
    id /* block */ _onLongPressItem; // +0x60 (8B)
    id /* block */ _swipeActionsForItem; // +0x68 (8B)
    id /* block */ _onRevealRow; // +0x70 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *cardView;
@property (nonatomic, strong) UIButton *headerButton;
@property (nonatomic, strong) UIImageView *iconView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *headerUnreadBadge;
@property (nonatomic, strong) UIView *headerMutedDot;
@property (nonatomic, strong) UIImageView *chevronView;
@property (nonatomic, strong) UIView *rowsContainer;
@property (nonatomic, copy) NSString *lastBucketSignature;
@property (nonatomic, copy) id /* block */ onToggleExpand;
@property (nonatomic, copy) id /* block */ onSelectItem;
@property (nonatomic, copy) id /* block */ onLongPressItem;
@property (nonatomic, copy) id /* block */ swipeActionsForItem;
@property (nonatomic, copy) id /* block */ onRevealRow;
+ (double)heightForBucket:(id)arg1; // IMP: 0x157a88
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x1559c8
- (void)handleHeaderTap; // IMP: 0x155d0c
- (void)configureWithBucket:(id)arg1; // IMP: 0x155d58
- (id)buildChatRowForItem:(id)arg1 showTopSeparator:(BOOL)arg2; // IMP: 0x156398
- (void)layoutSubviews; // IMP: 0x15703c
- (id)cardView; // IMP: 0x1575ec
- (void)setCardView:(id)arg1; // IMP: 0x1575f8
- (id)headerButton; // IMP: 0x157624
- (void)setHeaderButton:(id)arg1; // IMP: 0x157630
- (id)iconView; // IMP: 0x15765c
- (void)setIconView:(id)arg1; // IMP: 0x157668
- (id)titleLabel; // IMP: 0x157694
- (void)setTitleLabel:(id)arg1; // IMP: 0x1576a0
- (id)headerUnreadBadge; // IMP: 0x1576cc
- (void)setHeaderUnreadBadge:(id)arg1; // IMP: 0x1576d8
- (id)headerMutedDot; // IMP: 0x157704
- (void)setHeaderMutedDot:(id)arg1; // IMP: 0x157710
- (id)chevronView; // IMP: 0x15773c
- (void)setChevronView:(id)arg1; // IMP: 0x157748
- (id)rowsContainer; // IMP: 0x157774
- (void)setRowsContainer:(id)arg1; // IMP: 0x157780
- (id)lastBucketSignature; // IMP: 0x1577ac
- (void)setLastBucketSignature:(id)arg1; // IMP: 0x1577b8
- (id /* block */)onToggleExpand; // IMP: 0x1577c4
- (void)setOnToggleExpand:(id /* block */)arg1; // IMP: 0x1577d0
- (id /* block */)onSelectItem; // IMP: 0x1577dc
- (void)setOnSelectItem:(id /* block */)arg1; // IMP: 0x1577e8
- (id /* block */)onLongPressItem; // IMP: 0x1577f4
- (void)setOnLongPressItem:(id /* block */)arg1; // IMP: 0x157800
- (id /* block */)swipeActionsForItem; // IMP: 0x15780c
- (void)setSwipeActionsForItem:(id /* block */)arg1; // IMP: 0x157818
- (id /* block */)onRevealRow; // IMP: 0x157824
- (void)setOnRevealRow:(id /* block */)arg1; // IMP: 0x157830
@end

// Binary Class Addr: 0x882208 | Module: TKKS/ChatAndMessage | Size: 360 bytes
@interface TKKSMessageOverlayView : UIView <UITableViewDataSource, UITableViewDelegate> {
@public
    BOOL _hasLoadedNativeChatList; // +0x8 (1B)
    BOOL _interactHasDot; // +0x9 (1B)
    BOOL _overlayVisibleFlag; // +0xa (1B)
    id<TKKSMessageOverlayDelegate> _delegate; // +0x10 (8B)
    TKKSMessageStore *_store; // +0x18 (8B)
    TKKSDailySkylightCardView *_dailyCard; // +0x20 (8B)
    TKKSConversationRow *_revealedConversationRow; // +0x28 (8B)
    TKKSBackgroundView *_backgroundView; // +0x30 (8B)
    UIView *_navBarView; // +0x38 (8B)
    TKKSFeatherMistView *_topFeatherMist; // +0x40 (8B)
    TKKSFeatherMistView *_bottomFeatherMist; // +0x48 (8B)
    TKKSGlassCardView *_navMenuGlass; // +0x50 (8B)
    TKKSGlassCardView *_navStatusGlass; // +0x58 (8B)
    TKKSGlassCardView *_navTitleGlass; // +0x60 (8B)
    TKKSGlassCardView *_navInteractGlass; // +0x68 (8B)
    TKKSGlassCardView *_navSearchGlass; // +0x70 (8B)
    TKKSGlassCardView *_navPlusGlass; // +0x78 (8B)
    UIButton *_menuButton; // +0x80 (8B)
    UIButton *_statusButton; // +0x88 (8B)
    UILabel *_navTitleLabel; // +0x90 (8B)
    UIButton *_interactButton; // +0x98 (8B)
    UILabel *_interactBadgeLabel; // +0xa0 (8B)
    NSInteger _interactUnreadCount; // +0xa8 (8B)
    UIButton *_searchButton; // +0xb0 (8B)
    UIButton *_plusButton; // +0xb8 (8B)
    UITableView *_tableView; // +0xc0 (8B)
    UIRefreshControl *_refreshControl; // +0xc8 (8B)
    UIView *_tableHeaderContainer; // +0xd0 (8B)
    TKKSPiecesHeaderView *_piecesHeader; // +0xd8 (8B)
    TKKSWaveAvatarHeaderView *_waveHeader; // +0xe0 (8B)
    TKKSBubbleWallView *_bubbleWall; // +0xe8 (8B)
    TKKSCoupleCardView *_coupleCard; // +0xf0 (8B)
    TKKSCountdownBarView *_countdownBarView; // +0xf8 (8B)
    TKKSBentoPolaroidHeaderView *_bentoPolaroidHeader; // +0x100 (8B)
    TKKSCoverFlowHeaderView *_coverFlowHeader; // +0x108 (8B)
    TKKSPostcardDeskHeaderView *_postcardDeskHeader; // +0x110 (8B)
    TKKSCalendarDiaryHeaderView *_calendarDiaryHeader; // +0x118 (8B)
    TKKSMusicPlayerCardView *_musicPlayerCardView; // +0x120 (8B)
    TKKSUnifiedCardStackView *_unifiedCardStackView; // +0x128 (8B)
    TKKSLetterGroupCardView *_letterListStyleView; // +0x130 (8B)
    TKKSChannelGroupCardView *_channelListStyleView; // +0x138 (8B)
    TKKSRailGroupCardView *_railListStyleView; // +0x140 (8B)
    TKKSFilterPillBar *_filterBar; // +0x148 (8B)
    NSString *_lastLoggedExternalBgSignature; // +0x150 (8B)
    UIImage *_externalThemeDressIcon; // +0x158 (8B)
    NSString *_lastLoggedExternalDressIconSig; // +0x160 (8B)
}
@property (nonatomic, weak) TKKSConversationRow *revealedConversationRow;
@property (nonatomic, strong) TKKSMessageStore *store;
@property (nonatomic, strong) TKKSBackgroundView *backgroundView;
@property (nonatomic, strong) UIView *navBarView;
@property (nonatomic, strong) TKKSFeatherMistView *topFeatherMist;
@property (nonatomic, strong) TKKSFeatherMistView *bottomFeatherMist;
@property (nonatomic, strong) TKKSGlassCardView *navMenuGlass;
@property (nonatomic, strong) TKKSGlassCardView *navStatusGlass;
@property (nonatomic, strong) TKKSGlassCardView *navTitleGlass;
@property (nonatomic, strong) TKKSGlassCardView *navInteractGlass;
@property (nonatomic, strong) TKKSGlassCardView *navSearchGlass;
@property (nonatomic, strong) TKKSGlassCardView *navPlusGlass;
@property (nonatomic, strong) UIButton *menuButton;
@property (nonatomic, strong) UIButton *statusButton;
@property (nonatomic, strong) UILabel *navTitleLabel;
@property (nonatomic, strong) UIButton *interactButton;
@property (nonatomic, strong) UILabel *interactBadgeLabel;
@property (nonatomic) NSInteger interactUnreadCount;
@property (nonatomic) BOOL interactHasDot;
@property (nonatomic, strong) UIButton *searchButton;
@property (nonatomic, strong) UIButton *plusButton;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIRefreshControl *refreshControl;
@property (nonatomic, strong) UIView *tableHeaderContainer;
@property (nonatomic, strong) TKKSDailySkylightCardView *dailyCard;
@property (nonatomic, strong) TKKSPiecesHeaderView *piecesHeader;
@property (nonatomic, strong) TKKSWaveAvatarHeaderView *waveHeader;
@property (nonatomic, strong) TKKSBubbleWallView *bubbleWall;
@property (nonatomic, strong) TKKSCoupleCardView *coupleCard;
@property (nonatomic, strong) TKKSCountdownBarView *countdownBarView;
@property (nonatomic, strong) TKKSBentoPolaroidHeaderView *bentoPolaroidHeader;
@property (nonatomic, strong) TKKSCoverFlowHeaderView *coverFlowHeader;
@property (nonatomic, strong) TKKSPostcardDeskHeaderView *postcardDeskHeader;
@property (nonatomic, strong) TKKSCalendarDiaryHeaderView *calendarDiaryHeader;
@property (nonatomic, strong) TKKSMusicPlayerCardView *musicPlayerCardView;
@property (nonatomic, strong) TKKSUnifiedCardStackView *unifiedCardStackView;
@property (nonatomic, strong) TKKSLetterGroupCardView *letterListStyleView;
@property (nonatomic, strong) TKKSChannelGroupCardView *channelListStyleView;
@property (nonatomic, strong) TKKSRailGroupCardView *railListStyleView;
@property (nonatomic) BOOL overlayVisibleFlag;
@property (nonatomic, strong) TKKSFilterPillBar *filterBar;
@property (nonatomic, copy) NSString *lastLoggedExternalBgSignature;
@property (nonatomic, strong) UIImage *externalThemeDressIcon;
@property (nonatomic, copy) NSString *lastLoggedExternalDressIconSig;
@property (nonatomic, weak) id<TKKSMessageOverlayDelegate> delegate;
@property (nonatomic) BOOL hasLoadedNativeChatList;
@property (nonatomic, readonly) BOOL prefersDarkStatusBar;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x157b98
- (void)handleCardActiveGroupChanged; // IMP: 0x157c4c
- (void)dealloc; // IMP: 0x157e28
- (void)setupUI; // IMP: 0x157e74
- (id)douyinDressUpIconImage; // IMP: 0x159a4c
- (void)syncExternalThemeDressIconIfNeeded; // IMP: 0x159aa0
- (void)updateStatusButtonIcon; // IMP: 0x159db8
- (void)updateInteractButtonIcon; // IMP: 0x159e88
- (void)tapMenu; // IMP: 0x159f18
- (void)tapQuickSwitchMode; // IMP: 0x159f7c
- (void)tapInteract; // IMP: 0x15a0d8
- (void)updateInteractUnreadCount:(NSInteger)arg1 hasDot:(BOOL)arg2; // IMP: 0x15a13c
- (void)tapSearch; // IMP: 0x15a2b8
- (void)tapPlus; // IMP: 0x15a31c
- (void)tapOpenSettings; // IMP: 0x15a380
- (void)handleTitleLongPress:(id)arg1; // IMP: 0x15a3e4
- (void)handlePullRefresh; // IMP: 0x15a414
- (BOOL)prefersDarkStatusBar; // IMP: 0x15a488
- (void)syncAdaptiveContrastFromBackdrop; // IMP: 0x15a498
- (void)didMoveToWindow; // IMP: 0x15a914
- (void)syncExternalThemeBackgroundIfNeeded; // IMP: 0x15a964
- (id)dailyCard; // IMP: 0x15aad8
- (void)applyConfigChanges; // IMP: 0x15ab64
- (void)setOverlayVisibleOnScreen:(BOOL)arg1; // IMP: 0x15b2ec
- (void)reloadHeaderDataOnly; // IMP: 0x15b42c
- (void)relayoutHeaderAnimated:(BOOL)arg1; // IMP: 0x15b7b4
- (void)reloadAllData; // IMP: 0x15b7b8
- (void)updateHeaderLayoutAnimated:(BOOL)arg1; // IMP: 0x15b834
- (void)layoutSubviews; // IMP: 0x15c018
- (void)scrollViewWillBeginDragging:(id)arg1; // IMP: 0x15c6ac
- (void)scrollViewDidScroll:(id)arg1; // IMP: 0x15c6d8
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x15c784
- (double)tableView:(id)arg1 heightForRowAtIndexPath:(id)arg2; // IMP: 0x15c810
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x15c888
- (id)delegate; // IMP: 0x15ca7c
- (void)setDelegate:(id)arg1; // IMP: 0x15ca98
- (id)store; // IMP: 0x15caa8
- (void)setStore:(id)arg1; // IMP: 0x15cab4
- (void)setDailyCard:(id)arg1; // IMP: 0x15cae0
- (BOOL)hasLoadedNativeChatList; // IMP: 0x15cb0c
- (void)setHasLoadedNativeChatList:(BOOL)arg1; // IMP: 0x15cb18
- (id)revealedConversationRow; // IMP: 0x15cb24
- (void)setRevealedConversationRow:(id)arg1; // IMP: 0x15cb40
- (id)backgroundView; // IMP: 0x15cb50
- (void)setBackgroundView:(id)arg1; // IMP: 0x15cb5c
- (id)navBarView; // IMP: 0x15cb88
- (void)setNavBarView:(id)arg1; // IMP: 0x15cb94
- (id)topFeatherMist; // IMP: 0x15cbc0
- (void)setTopFeatherMist:(id)arg1; // IMP: 0x15cbcc
- (id)bottomFeatherMist; // IMP: 0x15cbf8
- (void)setBottomFeatherMist:(id)arg1; // IMP: 0x15cc04
- (id)navMenuGlass; // IMP: 0x15cc30
- (void)setNavMenuGlass:(id)arg1; // IMP: 0x15cc3c
- (id)navStatusGlass; // IMP: 0x15cc68
- (void)setNavStatusGlass:(id)arg1; // IMP: 0x15cc74
- (id)navTitleGlass; // IMP: 0x15cca0
- (void)setNavTitleGlass:(id)arg1; // IMP: 0x15ccac
- (id)navInteractGlass; // IMP: 0x15ccd8
- (void)setNavInteractGlass:(id)arg1; // IMP: 0x15cce4
- (id)navSearchGlass; // IMP: 0x15cd10
- (void)setNavSearchGlass:(id)arg1; // IMP: 0x15cd1c
- (id)navPlusGlass; // IMP: 0x15cd48
- (void)setNavPlusGlass:(id)arg1; // IMP: 0x15cd54
- (id)menuButton; // IMP: 0x15cd80
- (void)setMenuButton:(id)arg1; // IMP: 0x15cd8c
- (id)statusButton; // IMP: 0x15cdb8
- (void)setStatusButton:(id)arg1; // IMP: 0x15cdc4
- (id)navTitleLabel; // IMP: 0x15cdf0
- (void)setNavTitleLabel:(id)arg1; // IMP: 0x15cdfc
- (id)interactButton; // IMP: 0x15ce28
- (void)setInteractButton:(id)arg1; // IMP: 0x15ce34
- (id)interactBadgeLabel; // IMP: 0x15ce60
- (void)setInteractBadgeLabel:(id)arg1; // IMP: 0x15ce6c
- (NSInteger)interactUnreadCount; // IMP: 0x15ce98
- (void)setInteractUnreadCount:(NSInteger)arg1; // IMP: 0x15cea4
- (BOOL)interactHasDot; // IMP: 0x15ceb0
- (void)setInteractHasDot:(BOOL)arg1; // IMP: 0x15cebc
- (id)searchButton; // IMP: 0x15cec8
- (void)setSearchButton:(id)arg1; // IMP: 0x15ced4
- (id)plusButton; // IMP: 0x15cf00
- (void)setPlusButton:(id)arg1; // IMP: 0x15cf0c
- (id)tableView; // IMP: 0x15cf38
- (void)setTableView:(id)arg1; // IMP: 0x15cf44
- (id)refreshControl; // IMP: 0x15cf70
- (void)setRefreshControl:(id)arg1; // IMP: 0x15cf7c
- (id)tableHeaderContainer; // IMP: 0x15cfa8
- (void)setTableHeaderContainer:(id)arg1; // IMP: 0x15cfb4
- (id)piecesHeader; // IMP: 0x15cfe0
- (void)setPiecesHeader:(id)arg1; // IMP: 0x15cfec
- (id)waveHeader; // IMP: 0x15d018
- (void)setWaveHeader:(id)arg1; // IMP: 0x15d024
- (id)bubbleWall; // IMP: 0x15d050
- (void)setBubbleWall:(id)arg1; // IMP: 0x15d05c
- (id)coupleCard; // IMP: 0x15d088
- (void)setCoupleCard:(id)arg1; // IMP: 0x15d094
- (id)countdownBarView; // IMP: 0x15d0c0
- (void)setCountdownBarView:(id)arg1; // IMP: 0x15d0cc
- (id)bentoPolaroidHeader; // IMP: 0x15d0f8
- (void)setBentoPolaroidHeader:(id)arg1; // IMP: 0x15d104
- (id)coverFlowHeader; // IMP: 0x15d130
- (void)setCoverFlowHeader:(id)arg1; // IMP: 0x15d13c
- (id)postcardDeskHeader; // IMP: 0x15d168
- (void)setPostcardDeskHeader:(id)arg1; // IMP: 0x15d174
- (id)calendarDiaryHeader; // IMP: 0x15d1a0
- (void)setCalendarDiaryHeader:(id)arg1; // IMP: 0x15d1ac
- (id)musicPlayerCardView; // IMP: 0x15d1d8
- (void)setMusicPlayerCardView:(id)arg1; // IMP: 0x15d1e4
- (id)unifiedCardStackView; // IMP: 0x15d210
- (void)setUnifiedCardStackView:(id)arg1; // IMP: 0x15d21c
- (id)letterListStyleView; // IMP: 0x15d248
- (void)setLetterListStyleView:(id)arg1; // IMP: 0x15d254
- (id)channelListStyleView; // IMP: 0x15d280
- (void)setChannelListStyleView:(id)arg1; // IMP: 0x15d28c
- (id)railListStyleView; // IMP: 0x15d2b8
- (void)setRailListStyleView:(id)arg1; // IMP: 0x15d2c4
- (BOOL)overlayVisibleFlag; // IMP: 0x15d2f0
- (void)setOverlayVisibleFlag:(BOOL)arg1; // IMP: 0x15d2fc
- (id)filterBar; // IMP: 0x15d308
- (void)setFilterBar:(id)arg1; // IMP: 0x15d314
- (id)lastLoggedExternalBgSignature; // IMP: 0x15d340
- (void)setLastLoggedExternalBgSignature:(id)arg1; // IMP: 0x15d34c
- (id)externalThemeDressIcon; // IMP: 0x15d358
- (void)setExternalThemeDressIcon:(id)arg1; // IMP: 0x15d364
- (id)lastLoggedExternalDressIconSig; // IMP: 0x15d390
- (void)setLastLoggedExternalDressIconSig:(id)arg1; // IMP: 0x15d39c
@end

// Binary Class Addr: 0x882230 | Module: TKKS/ChatAndMessage | Size: 64 bytes
@interface TKKSMessageStore : NSObject {
@public
    BOOL _didAttemptSnapshotRestore; // +0x8 (1B)
    NSInteger _activeFilter; // +0x10 (8B)
    NSSet *_customGroupSidFilter; // +0x18 (8B)
    NSArray *_allItems; // +0x20 (8B)
    NSArray *_skylightItems; // +0x28 (8B)
    NSArray *_dailySkylightItems; // +0x30 (8B)
    NSArray *_visibleSections; // +0x38 (8B)
}
@property (nonatomic, copy) NSArray *allItems;
@property (nonatomic, copy) NSArray *skylightItems;
@property (nonatomic, copy) NSArray *dailySkylightItems;
@property (nonatomic, copy) NSArray *visibleSections;
@property (nonatomic) BOOL didAttemptSnapshotRestore;
@property (nonatomic) NSInteger activeFilter;
@property (nonatomic, copy) NSSet *customGroupSidFilter;
+ (id)latestKnownChatItems; // IMP: 0x04d5b4
- (id)init; // IMP: 0x04b2d4
- (void)setActiveFilter:(NSInteger)arg1; // IMP: 0x04b330
- (void)setCustomGroupSidFilter:(id)arg1; // IMP: 0x04b348
- (void)updateWithChatItems:(id)arg1; // IMP: 0x04b38c
- (void)updateWithSkylightItems:(id)arg1; // IMP: 0x04b404
- (void)updateWithDailySkylightItems:(id)arg1; // IMP: 0x04b41c
- (void)toggleSection:(NSInteger)arg1; // IMP: 0x04b434
- (void)toggleSectionById:(id)arg1; // IMP: 0x04b4a8
- (void)rebuildSections; // IMP: 0x04b504
- (id)makeBucket:(NSInteger)arg1 sectionId:(id)arg2 title:(id)arg3 symbolName:(id)arg4 items:(id)arg5; // IMP: 0x04beec
- (BOOL)loadCachedSnapshotIfEmpty; // IMP: 0x04c060
- (void)saveSnapshotCacheFromItems:(id)arg1; // IMP: 0x04c868
- (void)loadDemoPreviewDataIfEmpty; // IMP: 0x04cd60
- (NSInteger)activeFilter; // IMP: 0x04d000
- (id)customGroupSidFilter; // IMP: 0x04d004
- (id)allItems; // IMP: 0x04d008
- (void)setAllItems:(id)arg1; // IMP: 0x04d00c
- (id)skylightItems; // IMP: 0x04d010
- (void)setSkylightItems:(id)arg1; // IMP: 0x04d014
- (id)dailySkylightItems; // IMP: 0x04d018
- (void)setDailySkylightItems:(id)arg1; // IMP: 0x04d01c
- (id)visibleSections; // IMP: 0x04d020
- (void)setVisibleSections:(id)arg1; // IMP: 0x04d024
- (BOOL)didAttemptSnapshotRestore; // IMP: 0x04d028
- (void)setDidAttemptSnapshotRestore:(BOOL)arg1; // IMP: 0x04d02c
@end

// Binary Class Addr: 0x882258 | Module: TKKS/Core | Size: 200 bytes
@interface TKKSBackgroundView : UIView {
@public
    BOOL _hasUserExplicitWallpaper; // +0x8 (1B)
    BOOL _hasActiveBackdropImage; // +0x9 (1B)
    BOOL _isLightBackdrop; // +0xa (1B)
    BOOL _isTopLightBackdrop; // +0xb (1B)
    BOOL _hasLoadedInitialWallpaper; // +0xc (1B)
    BOOL _appliedDarkStyle; // +0xd (1B)
    BOOL _hasAppliedBlurStyle; // +0xe (1B)
    BOOL _appliedBlurDarkStyle; // +0xf (1B)
    BOOL _appliedUsingExternalTheme; // +0x10 (1B)
    BOOL _isSyncingExternalTheme; // +0x11 (1B)
    BOOL _hasNotifiedLuminance; // +0x12 (1B)
    BOOL _lastNotifiedDarkStyle; // +0x13 (1B)
    NSInteger _wallpaperScope; // +0x18 (8B)
    NSString *_overrideWallpaperURL; // +0x20 (8B)
    UIImage *_externalThemeImage; // +0x28 (8B)
    double _bodyLuminance; // +0x30 (8B)
    double _topLuminance; // +0x38 (8B)
    id /* block */ _onBackdropLuminanceChanged; // +0x40 (8B)
    id /* block */ _onRequestExternalThemeSync; // +0x48 (8B)
    UIImageView *_wallpaperImageView; // +0x50 (8B)
    UIVisualEffectView *_blurEffectView; // +0x58 (8B)
    UIView *_veilOverlayView; // +0x60 (8B)
    CAGradientLayer *_baseGradientLayer; // +0x68 (8B)
    NSArray *_glowOrbs; // +0x70 (8B)
    CAEmitterLayer *_sparkleEmitterLayer; // +0x78 (8B)
    NSString *_appliedOverrideURL; // +0x80 (8B)
    NSUInteger _appliedWallpaperRevision; // +0x88 (8B)
    NSInteger _appliedScope; // +0x90 (8B)
    UIImage *_appliedExternalThemeImage; // +0x98 (8B)
    UIImage *_lastSampledImage; // +0xa0 (8B)
    double _cachedImageBodyLuma; // +0xa8 (8B)
    double _cachedImageTopLuma; // +0xb0 (8B)
    UIWindowScene *_observedWindowScene; // +0xb8 (8B)
    id _sceneTraitRegistration; // +0xc0 (8B)
}
@property (nonatomic, strong) UIImageView *wallpaperImageView;
@property (nonatomic, strong) UIVisualEffectView *blurEffectView;
@property (nonatomic, strong) UIView *veilOverlayView;
@property (nonatomic, strong) CAGradientLayer *baseGradientLayer;
@property (nonatomic, strong) NSArray *glowOrbs;
@property (nonatomic, strong) CAEmitterLayer *sparkleEmitterLayer;
@property (nonatomic, copy) NSString *appliedOverrideURL;
@property (nonatomic) BOOL hasLoadedInitialWallpaper;
@property (nonatomic) NSUInteger appliedWallpaperRevision;
@property (nonatomic) BOOL appliedDarkStyle;
@property (nonatomic) NSInteger appliedScope;
@property (nonatomic) BOOL hasAppliedBlurStyle;
@property (nonatomic) BOOL appliedBlurDarkStyle;
@property (nonatomic) BOOL hasUserExplicitWallpaper;
@property (nonatomic) BOOL hasActiveBackdropImage;
@property (nonatomic, strong) UIImage *appliedExternalThemeImage;
@property (nonatomic) BOOL appliedUsingExternalTheme;
@property (nonatomic) BOOL isSyncingExternalTheme;
@property (nonatomic) double bodyLuminance;
@property (nonatomic) double topLuminance;
@property (nonatomic) BOOL isLightBackdrop;
@property (nonatomic) BOOL isTopLightBackdrop;
@property (nonatomic, weak) UIImage *lastSampledImage;
@property (nonatomic) double cachedImageBodyLuma;
@property (nonatomic) double cachedImageTopLuma;
@property (nonatomic) BOOL hasNotifiedLuminance;
@property (nonatomic) BOOL lastNotifiedDarkStyle;
@property (nonatomic, weak) UIWindowScene *observedWindowScene;
@property (nonatomic, strong) id sceneTraitRegistration;
@property (nonatomic) NSInteger wallpaperScope;
@property (nonatomic, copy) NSString *overrideWallpaperURL;
@property (nonatomic, strong) UIImage *externalThemeImage;
@property (nonatomic, copy) id /* block */ onBackdropLuminanceChanged;
@property (nonatomic, copy) id /* block */ onRequestExternalThemeSync;
+ (id)detectExternalThemeBackgroundViewInRootView:(id)arg1 excludingView:(id)arg2 includeMaskedViews:(id)arg3 extractedImage:(id *)arg4; // IMP: 0x11bb48
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x1197ac
- (void)dealloc; // IMP: 0x119804
- (void)registerAppearanceObservers; // IMP: 0x119898
- (void)attachWindowSceneTraitObserverIfNeeded; // IMP: 0x119968
- (void)requestExternalThemeSyncIfNeeded; // IMP: 0x119ad0
- (void)handleAppDidBecomeActive; // IMP: 0x119b34
- (void)handleConfigDidChange; // IMP: 0x119bcc
- (void)handleUserInterfaceStyleChanged; // IMP: 0x119bf8
- (void)traitCollectionDidChange:(id)arg1; // IMP: 0x119c1c
- (void)didMoveToWindow; // IMP: 0x119c90
- (void)setupLayers; // IMP: 0x119ce4
- (void)applyAmbientGradientForDark:(BOOL)arg1; // IMP: 0x119f94
- (void)updateOrb:(id)arg1 color:(id)arg2; // IMP: 0x11a394
- (id)createSparkleStarImage; // IMP: 0x11a424
- (void)setupSparkles; // IMP: 0x11a470
- (id)makeOrbWithColor:(id)arg1; // IMP: 0x11a618
- (void)layoutSubviews; // IMP: 0x11a6e8
- (void)setWallpaperScope:(NSInteger)arg1; // IMP: 0x11a844
- (void)setOverrideWallpaperURL:(id)arg1; // IMP: 0x11a868
- (void)setExternalThemeImage:(id)arg1; // IMP: 0x11a8b4
- (void)reloadFromConfig; // IMP: 0x11a924
- (void)reloadFromConfigAnimated:(BOOL)arg1; // IMP: 0x11a92c
- (void)updateLuminanceForImage:(id)arg1 hasImage:(BOOL)arg2 isDark:(BOOL)arg3; // IMP: 0x11b2b0
- (NSInteger)wallpaperScope; // IMP: 0x11b4bc
- (id)overrideWallpaperURL; // IMP: 0x11b4c8
- (id)externalThemeImage; // IMP: 0x11b4d4
- (BOOL)hasUserExplicitWallpaper; // IMP: 0x11b4e0
- (void)setHasUserExplicitWallpaper:(BOOL)arg1; // IMP: 0x11b4ec
- (BOOL)hasActiveBackdropImage; // IMP: 0x11b4f8
- (void)setHasActiveBackdropImage:(BOOL)arg1; // IMP: 0x11b504
- (double)bodyLuminance; // IMP: 0x11b510
- (void)setBodyLuminance:(double)arg1; // IMP: 0x11b51c
- (double)topLuminance; // IMP: 0x11b528
- (void)setTopLuminance:(double)arg1; // IMP: 0x11b534
- (BOOL)isLightBackdrop; // IMP: 0x11b540
- (void)setIsLightBackdrop:(BOOL)arg1; // IMP: 0x11b54c
- (BOOL)isTopLightBackdrop; // IMP: 0x11b558
- (void)setIsTopLightBackdrop:(BOOL)arg1; // IMP: 0x11b564
- (id /* block */)onBackdropLuminanceChanged; // IMP: 0x11b570
- (void)setOnBackdropLuminanceChanged:(id /* block */)arg1; // IMP: 0x11b57c
- (id /* block */)onRequestExternalThemeSync; // IMP: 0x11b588
- (void)setOnRequestExternalThemeSync:(id /* block */)arg1; // IMP: 0x11b594
- (id)wallpaperImageView; // IMP: 0x11b5a0
- (void)setWallpaperImageView:(id)arg1; // IMP: 0x11b5ac
- (id)blurEffectView; // IMP: 0x11b5d8
- (void)setBlurEffectView:(id)arg1; // IMP: 0x11b5e4
- (id)veilOverlayView; // IMP: 0x11b610
- (void)setVeilOverlayView:(id)arg1; // IMP: 0x11b61c
- (id)baseGradientLayer; // IMP: 0x11b644
- (void)setBaseGradientLayer:(id)arg1; // IMP: 0x11b650
- (id)glowOrbs; // IMP: 0x11b67c
- (void)setGlowOrbs:(id)arg1; // IMP: 0x11b688
- (id)sparkleEmitterLayer; // IMP: 0x11b6b4
- (void)setSparkleEmitterLayer:(id)arg1; // IMP: 0x11b6c0
- (id)appliedOverrideURL; // IMP: 0x11b6ec
- (void)setAppliedOverrideURL:(id)arg1; // IMP: 0x11b6f8
- (BOOL)hasLoadedInitialWallpaper; // IMP: 0x11b704
- (void)setHasLoadedInitialWallpaper:(BOOL)arg1; // IMP: 0x11b710
- (NSUInteger)appliedWallpaperRevision; // IMP: 0x11b71c
- (void)setAppliedWallpaperRevision:(NSUInteger)arg1; // IMP: 0x11b728
- (BOOL)appliedDarkStyle; // IMP: 0x11b734
- (void)setAppliedDarkStyle:(BOOL)arg1; // IMP: 0x11b740
- (NSInteger)appliedScope; // IMP: 0x11b74c
- (void)setAppliedScope:(NSInteger)arg1; // IMP: 0x11b758
- (BOOL)hasAppliedBlurStyle; // IMP: 0x11b764
- (void)setHasAppliedBlurStyle:(BOOL)arg1; // IMP: 0x11b770
- (BOOL)appliedBlurDarkStyle; // IMP: 0x11b77c
- (void)setAppliedBlurDarkStyle:(BOOL)arg1; // IMP: 0x11b788
- (id)appliedExternalThemeImage; // IMP: 0x11b794
- (void)setAppliedExternalThemeImage:(id)arg1; // IMP: 0x11b7a0
- (BOOL)appliedUsingExternalTheme; // IMP: 0x11b7cc
- (void)setAppliedUsingExternalTheme:(BOOL)arg1; // IMP: 0x11b7d8
- (BOOL)isSyncingExternalTheme; // IMP: 0x11b7e4
- (void)setIsSyncingExternalTheme:(BOOL)arg1; // IMP: 0x11b7f0
- (id)lastSampledImage; // IMP: 0x11b7fc
- (void)setLastSampledImage:(id)arg1; // IMP: 0x11b818
- (double)cachedImageBodyLuma; // IMP: 0x11b828
- (void)setCachedImageBodyLuma:(double)arg1; // IMP: 0x11b834
- (double)cachedImageTopLuma; // IMP: 0x11b840
- (void)setCachedImageTopLuma:(double)arg1; // IMP: 0x11b84c
- (BOOL)hasNotifiedLuminance; // IMP: 0x11b858
- (void)setHasNotifiedLuminance:(BOOL)arg1; // IMP: 0x11b864
- (BOOL)lastNotifiedDarkStyle; // IMP: 0x11b870
- (void)setLastNotifiedDarkStyle:(BOOL)arg1; // IMP: 0x11b87c
- (id)observedWindowScene; // IMP: 0x11b888
- (void)setObservedWindowScene:(id)arg1; // IMP: 0x11b8a4
- (id)sceneTraitRegistration; // IMP: 0x11b8b4
- (void)setSceneTraitRegistration:(id)arg1; // IMP: 0x11b8c0
@end

// Binary Class Addr: 0x882280 | Module: TKKS/Core | Size: 40 bytes
@interface TKKSFilterPillBar : UIView {
@public
    NSInteger _selectedTab; // +0x8 (8B)
    id /* block */ _onSelectTab; // +0x10 (8B)
    NSArray *_pillCards; // +0x18 (8B)
    NSArray *_buttons; // +0x20 (8B)
}
@property (nonatomic, strong) NSArray *pillCards;
@property (nonatomic, strong) NSArray *buttons;
@property (nonatomic) NSInteger selectedTab;
@property (nonatomic, copy) id /* block */ onSelectTab;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x1360fc
- (void)setupPills; // IMP: 0x136140
- (void)setSelectedTab:(NSInteger)arg1; // IMP: 0x1364f4
- (void)handleButtonTap:(id)arg1; // IMP: 0x136504
- (void)refreshSelectionVisuals; // IMP: 0x136578
- (void)layoutSubviews; // IMP: 0x136898
- (NSInteger)selectedTab; // IMP: 0x136974
- (id /* block */)onSelectTab; // IMP: 0x136980
- (void)setOnSelectTab:(id /* block */)arg1; // IMP: 0x13698c
- (id)pillCards; // IMP: 0x136998
- (void)setPillCards:(id)arg1; // IMP: 0x1369a4
- (id)buttons; // IMP: 0x1369d0
- (void)setButtons:(id)arg1; // IMP: 0x1369dc
@end

// Binary Class Addr: 0x8822a8 | Module: TKKS/Core | Size: 8 bytes
@interface TKKSRuntime : NSObject {
@public
}
+ (void)initialize; // IMP: 0x04d5e0
+ (void * *)hookInstanceMethod:(Class)arg1 selector:(SEL)arg2 withBlock:(id)arg3; // IMP: 0x04d644
+ (Class)firstExistingClassFromNames:(id)arg1; // IMP: 0x04d718
+ (id)safeObjectFrom:(id)arg1 selectors:(id)arg2; // IMP: 0x04d7a4
+ (id)safeStringFrom:(id)arg1 selectors:(id)arg2; // IMP: 0x04d8f4
+ (BOOL)safeBoolFrom:(id)arg1 selectors:(id)arg2 defaultValue:(BOOL)arg3; // IMP: 0x04da94
+ (BOOL)strictBoolFrom:(id)arg1 selectors:(id)arg2 defaultValue:(BOOL)arg3; // IMP: 0x04dc48
+ (NSInteger)safeIntegerFrom:(id)arg1 selectors:(id)arg2 defaultValue:(NSInteger)arg3; // IMP: 0x04ddd8
+ (BOOL)safePerformVoid:(id)arg1 selectorName:(id)arg2; // IMP: 0x04df5c
+ (BOOL)safePerform:(id)arg1 selectorName:(id)arg2 withObject:(id)arg3; // IMP: 0x04dffc
+ (void)log:(id)arg1; // IMP: 0x04e0ac
+ (id)diagnosticLogText; // IMP: 0x04e1ac
@end

// Binary Class Addr: 0x8822d0 | Module: TKKS/SettingsAndTheme | Size: 8 bytes
@interface TKKSConfigPresetStore : NSObject {
@public
}
+ (id)shared; // IMP: 0x049e94
+ (void)presentQuickSwitchMenuFromViewController:(id)arg1 anchorView:(id)arg2 fallbackCycle:(id /* block */)arg3; // IMP: 0x049ee0
- (id)captureCurrentSnapshot; // IMP: 0x048a20
- (id)summaryForSnapshot:(id)arg1; // IMP: 0x048d84
- (id)rawPresetDicts; // IMP: 0x048e80
- (void)saveRawPresetDicts:(id)arg1; // IMP: 0x048f8c
- (id)presetFromDict:(id)arg1; // IMP: 0x048ffc
- (id)allPresets; // IMP: 0x0491d0
- (id)activePresetId; // IMP: 0x049274
- (id)presetForId:(id)arg1; // IMP: 0x0492b8
- (id)saveCurrentAsNewPresetNamed:(id)arg1; // IMP: 0x049368
- (void)overwritePresetWithId:(id)arg1; // IMP: 0x049554
- (void)renamePresetWithId:(id)arg1 toName:(id)arg2; // IMP: 0x0496a0
- (void)deletePresetWithId:(id)arg1; // IMP: 0x0497a8
- (BOOL)applyPresetWithId:(id)arg1; // IMP: 0x049888
@end

// Binary Class Addr: 0x8822f8 | Module: TKKS/Core | Size: 8 bytes
@interface TKKSTabBarHook : NSObject {
@public
}
+ (void)refreshGlassDockForPageBackdrop:(id)arg1 light:(BOOL)arg2; // IMP: 0x0de170
+ (void)refreshDockForVideoProgressFrame:(CGRect)arg1 owner:(id)arg2; // IMP: 0x0de2d8
+ (double)homeBottomClearance:(id)arg1; // IMP: 0x0de430
+ (double)nativeBarHeightForHome:(id)arg1; // IMP: 0x0de5dc
+ (void)refreshGlassDockForTabController:(id)arg1 selectedButton:(id)arg2; // IMP: 0x0de694
+ (void)installHooks; // IMP: 0x0de8e0
+ (void)applyFloatingGlassStyleToTabBar:(id)arg1; // IMP: 0x0e0718
@end

// Binary Class Addr: 0x882348 | Module: TKKS/Core | Size: 56 bytes
@interface TKKSMusicPlayerBridge : NSObject {
@public
    BOOL _playing; // +0x8 (1B)
    NSString *_trackTitle; // +0x10 (8B)
    NSString *_trackArtist; // +0x18 (8B)
    NSString *_coverURL; // +0x20 (8B)
    NSString *_currentLyric; // +0x28 (8B)
    double _level; // +0x30 (8B)
}
@property (nonatomic) BOOL playing;
@property (nonatomic, copy) NSString *trackTitle;
@property (nonatomic, copy) NSString *trackArtist;
@property (nonatomic, copy) NSString *coverURL;
@property (nonatomic, copy) NSString *currentLyric;
@property (nonatomic) double level;
+ (id)shared; // IMP: 0x160114
- (id)init; // IMP: 0x15fc4c
- (void)updateStateFromDictionary:(id)arg1; // IMP: 0x15fcb4
- (id)cardStateDictionary; // IMP: 0x15fe90
- (void)dispatchCommand:(id)arg1; // IMP: 0x160078
- (BOOL)playing; // IMP: 0x1600c0
- (void)setPlaying:(BOOL)arg1; // IMP: 0x1600c4
- (id)trackTitle; // IMP: 0x1600c8
- (void)setTrackTitle:(id)arg1; // IMP: 0x1600cc
- (id)trackArtist; // IMP: 0x1600d0
- (void)setTrackArtist:(id)arg1; // IMP: 0x1600d4
- (id)coverURL; // IMP: 0x1600d8
- (void)setCoverURL:(id)arg1; // IMP: 0x1600dc
- (id)currentLyric; // IMP: 0x1600e0
- (void)setCurrentLyric:(id)arg1; // IMP: 0x1600e4
- (double)level; // IMP: 0x1600e8
- (void)setLevel:(double)arg1; // IMP: 0x1600ec
@end

// Binary Class Addr: 0x8823c0 | Module: TKKS/Core | Size: 16 bytes
@interface TKKSMusicScriptProxy : NSObject <WKScriptMessageHandler> {
@public
    id<WKScriptMessageHandler> _target; // +0x8 (8B)
}
@property (nonatomic, weak) id<WKScriptMessageHandler> target;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (void)userContentController:(id)arg1 didReceiveScriptMessage:(id)arg2; // IMP: 0x16018c
- (id)target; // IMP: 0x1601d0
- (void)setTarget:(id)arg1; // IMP: 0x1601e4
@end

// Binary Class Addr: 0x882410 | Module: TKKS/Core | Size: 24 bytes
@interface TKKSTiltedPhotoCell : UICollectionViewCell {
@public
    UIView *_shadowHolder; // +0x8 (8B)
    UIImageView *_photoView; // +0x10 (8B)
}
@property (nonatomic, strong) UIView *shadowHolder;
@property (nonatomic, strong) UIImageView *photoView;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x160c38
- (void)layoutSubviews; // IMP: 0x160e14
- (void)configureWithImage:(id)arg1 index:(NSInteger)arg2; // IMP: 0x160f24
- (id)shadowHolder; // IMP: 0x161000
- (void)setShadowHolder:(id)arg1; // IMP: 0x16100c
- (id)photoView; // IMP: 0x161038
- (void)setPhotoView:(id)arg1; // IMP: 0x161044
@end

// Binary Class Addr: 0x8824b0 | Module: TKKS/Profile | Size: 104 bytes
@interface TKKSProfileSnapshot : NSObject {
@public
    NSString *_nickname; // +0x8 (8B)
    NSString *_douyinID; // +0x10 (8B)
    NSString *_signature; // +0x18 (8B)
    NSDictionary *_signatureLinks; // +0x20 (8B)
    NSString *_locationText; // +0x28 (8B)
    NSString *_avatarURL; // +0x30 (8B)
    NSString *_coverURL; // +0x38 (8B)
    NSString *_praiseText; // +0x40 (8B)
    NSString *_mutualText; // +0x48 (8B)
    NSString *_followingText; // +0x50 (8B)
    NSString *_followerText; // +0x58 (8B)
    NSInteger _visitorCount; // +0x60 (8B)
}
@property (nonatomic, copy) NSString *nickname;
@property (nonatomic, copy) NSString *douyinID;
@property (nonatomic, copy) NSString *signature;
@property (nonatomic, copy) NSDictionary *signatureLinks;
@property (nonatomic, copy) NSString *locationText;
@property (nonatomic, copy) NSString *avatarURL;
@property (nonatomic, copy) NSString *coverURL;
@property (nonatomic, copy) NSString *praiseText;
@property (nonatomic, copy) NSString *mutualText;
@property (nonatomic, copy) NSString *followingText;
@property (nonatomic, copy) NSString *followerText;
@property (nonatomic) NSInteger visitorCount;
- (id)nickname; // IMP: 0x1625d8
- (void)setNickname:(id)arg1; // IMP: 0x1625dc
- (id)douyinID; // IMP: 0x1625e0
- (void)setDouyinID:(id)arg1; // IMP: 0x1625e4
- (id)signature; // IMP: 0x1625e8
- (void)setSignature:(id)arg1; // IMP: 0x1625ec
- (id)signatureLinks; // IMP: 0x1625f0
- (void)setSignatureLinks:(id)arg1; // IMP: 0x1625f4
- (id)locationText; // IMP: 0x1625f8
- (void)setLocationText:(id)arg1; // IMP: 0x1625fc
- (id)avatarURL; // IMP: 0x162600
- (void)setAvatarURL:(id)arg1; // IMP: 0x162604
- (id)coverURL; // IMP: 0x162608
- (void)setCoverURL:(id)arg1; // IMP: 0x16260c
- (id)praiseText; // IMP: 0x162610
- (void)setPraiseText:(id)arg1; // IMP: 0x162614
- (id)mutualText; // IMP: 0x162618
- (void)setMutualText:(id)arg1; // IMP: 0x16261c
- (id)followingText; // IMP: 0x162620
- (void)setFollowingText:(id)arg1; // IMP: 0x162624
- (id)followerText; // IMP: 0x162628
- (void)setFollowerText:(id)arg1; // IMP: 0x16262c
- (NSInteger)visitorCount; // IMP: 0x162630
- (void)setVisitorCount:(NSInteger)arg1; // IMP: 0x162634
@end

// Binary Class Addr: 0x8824d8 | Module: TKKS/Profile | Size: 144 bytes
@interface TKKSProfileNavBar : UIView {
@public
    BOOL _passthroughMenuTap; // +0x8 (1B)
    BOOL _lightBackdrop; // +0x9 (1B)
    BOOL _hasAppliedLightBackdrop; // +0xa (1B)
    id<TKKSProfileNavBarDelegate> _delegate; // +0x10 (8B)
    TKKSGlassCardView *_dressCard; // +0x18 (8B)
    UIButton *_dressButton; // +0x20 (8B)
    TKKSGlassCardView *_addFriendCard; // +0x28 (8B)
    UIButton *_addFriendButton; // +0x30 (8B)
    TKKSGlassCardView *_visitorCard; // +0x38 (8B)
    UIButton *_visitorButton; // +0x40 (8B)
    UILabel *_visitorTitleLabel; // +0x48 (8B)
    UILabel *_visitorBadgeLabel; // +0x50 (8B)
    TKKSGlassCardView *_searchCard; // +0x58 (8B)
    UIButton *_searchButton; // +0x60 (8B)
    TKKSGlassCardView *_starCard; // +0x68 (8B)
    UIButton *_starButton; // +0x70 (8B)
    TKKSGlassCardView *_menuCard; // +0x78 (8B)
    UIButton *_menuButton; // +0x80 (8B)
    NSInteger _visitorCount; // +0x88 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *dressCard;
@property (nonatomic, strong) UIButton *dressButton;
@property (nonatomic, strong) TKKSGlassCardView *addFriendCard;
@property (nonatomic, strong) UIButton *addFriendButton;
@property (nonatomic, strong) TKKSGlassCardView *visitorCard;
@property (nonatomic, strong) UIButton *visitorButton;
@property (nonatomic, strong) UILabel *visitorTitleLabel;
@property (nonatomic, strong) UILabel *visitorBadgeLabel;
@property (nonatomic, strong) TKKSGlassCardView *searchCard;
@property (nonatomic, strong) UIButton *searchButton;
@property (nonatomic, strong) TKKSGlassCardView *starCard;
@property (nonatomic, strong) UIButton *starButton;
@property (nonatomic, strong) TKKSGlassCardView *menuCard;
@property (nonatomic, strong) UIButton *menuButton;
@property (nonatomic) NSInteger visitorCount;
@property (nonatomic) BOOL lightBackdrop;
@property (nonatomic) BOOL hasAppliedLightBackdrop;
@property (nonatomic, weak) id<TKKSProfileNavBarDelegate> delegate;
@property (nonatomic) BOOL passthroughMenuTap;
@property (nonatomic, readonly) CGRect menuButtonFrameInSelf;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x162678
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x1626c4
- (CGRect)menuButtonFrameInSelf; // IMP: 0x162760
- (void)setPassthroughMenuTap:(BOOL)arg1; // IMP: 0x162770
- (id)makeGlassCircleWithAction:(SEL)arg1 outButton:(id *)arg2; // IMP: 0x162790
- (void)setupUI; // IMP: 0x162a04
- (void)updateVisitorCount:(NSInteger)arg1; // IMP: 0x163348
- (void)setLightBackdrop:(BOOL)arg1; // IMP: 0x163414
- (void)applyHiddenElementsFromConfig; // IMP: 0x163660
- (void)refreshAppearance; // IMP: 0x1637a0
- (void)layoutSubviews; // IMP: 0x1637dc
- (void)onTapDress; // IMP: 0x163928
- (void)onTapAddFriend; // IMP: 0x163954
- (void)onTapVisitor; // IMP: 0x163980
- (void)onTapStar; // IMP: 0x1639ac
- (void)onTapSearch; // IMP: 0x163a10
- (void)onTapMenu; // IMP: 0x163a3c
- (id)delegate; // IMP: 0x163a68
- (void)setDelegate:(id)arg1; // IMP: 0x163a84
- (BOOL)passthroughMenuTap; // IMP: 0x163a94
- (id)dressCard; // IMP: 0x163aa0
- (void)setDressCard:(id)arg1; // IMP: 0x163aac
- (id)dressButton; // IMP: 0x163ad8
- (void)setDressButton:(id)arg1; // IMP: 0x163ae4
- (id)addFriendCard; // IMP: 0x163b10
- (void)setAddFriendCard:(id)arg1; // IMP: 0x163b1c
- (id)addFriendButton; // IMP: 0x163b48
- (void)setAddFriendButton:(id)arg1; // IMP: 0x163b54
- (id)visitorCard; // IMP: 0x163b80
- (void)setVisitorCard:(id)arg1; // IMP: 0x163b8c
- (id)visitorButton; // IMP: 0x163bb8
- (void)setVisitorButton:(id)arg1; // IMP: 0x163bc4
- (id)visitorTitleLabel; // IMP: 0x163bf0
- (void)setVisitorTitleLabel:(id)arg1; // IMP: 0x163bfc
- (id)visitorBadgeLabel; // IMP: 0x163c28
- (void)setVisitorBadgeLabel:(id)arg1; // IMP: 0x163c34
- (id)searchCard; // IMP: 0x163c60
- (void)setSearchCard:(id)arg1; // IMP: 0x163c6c
- (id)searchButton; // IMP: 0x163c98
- (void)setSearchButton:(id)arg1; // IMP: 0x163ca4
- (id)starCard; // IMP: 0x163cd0
- (void)setStarCard:(id)arg1; // IMP: 0x163cdc
- (id)starButton; // IMP: 0x163d08
- (void)setStarButton:(id)arg1; // IMP: 0x163d14
- (id)menuCard; // IMP: 0x163d40
- (void)setMenuCard:(id)arg1; // IMP: 0x163d4c
- (id)menuButton; // IMP: 0x163d78
- (void)setMenuButton:(id)arg1; // IMP: 0x163d84
- (NSInteger)visitorCount; // IMP: 0x163db0
- (void)setVisitorCount:(NSInteger)arg1; // IMP: 0x163dbc
- (BOOL)lightBackdrop; // IMP: 0x163dc8
- (BOOL)hasAppliedLightBackdrop; // IMP: 0x163dd4
- (void)setHasAppliedLightBackdrop:(BOOL)arg1; // IMP: 0x163de0
@end

// Binary Class Addr: 0x882528 | Module: TKKS/Profile | Size: 64 bytes
@interface TKKSProfileBioView : UIControl {
@public
    UITextView *_bioTextView; // +0x8 (8B)
    NSURL *_trackingMentionURL; // +0x10 (8B)
    CGPoint _trackingOrigin; // +0x18 (16B)
    double _measuredWidth; // +0x28 (8B)
    double _measuredHeight; // +0x30 (8B)
    id /* block */ _openMention; // +0x38 (8B)
}
@property (nonatomic, copy) NSAttributedString *attributedText;
@property (nonatomic, copy) id /* block */ openMention;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x163e50
- (void)applyLegibleShadowOpacity:(double)arg1 radius:(double)arg2; // IMP: 0x163fac
- (id)attributedText; // IMP: 0x164094
- (void)setAttributedText:(id)arg1; // IMP: 0x1640a4
- (double)wrappedHeightForWidth:(double)arg1; // IMP: 0x164140
- (BOOL)bioGlyphIsVisible:(NSUInteger)arg1; // IMP: 0x1641d8
- (id)mentionURLAtPoint:(CGPoint)arg1; // IMP: 0x164244
- (BOOL)pointInside:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x16438c
- (BOOL)beginTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x1643e8
- (BOOL)continueTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x164438
- (void)endTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x164470
- (void)cancelTrackingWithEvent:(id)arg1; // IMP: 0x164528
- (id)accessibilityCustomActions; // IMP: 0x16457c
- (id /* block */)openMention; // IMP: 0x1646b8
- (void)setOpenMention:(id /* block */)arg1; // IMP: 0x1646c4
@end

// Binary Class Addr: 0x882578 | Module: TKKS/Profile | Size: 496 bytes
@interface TKKSProfileEditorialHeaderView : UIView {
@public
    BOOL _lightBackdrop; // +0x8 (1B)
    id<TKKSProfileEditorialHeaderDelegate> _delegate; // +0x10 (8B)
    NSInteger _profileMode; // +0x18 (8B)
    NSUInteger _visibleComponents; // +0x20 (8B)
    double _backdropLuminance; // +0x28 (8B)
    TKKSGlassCardView *_bentoIdentityCard; // +0x30 (8B)
    TKKSGlassCardView *_decorBackCard1; // +0x38 (8B)
    TKKSGlassCardView *_decorBackCard2; // +0x40 (8B)
    UIView *_polaroidMatView; // +0x48 (8B)
    UIView *_vinylDiscView; // +0x50 (8B)
    UIView *_vinylCenterDot; // +0x58 (8B)
    UILabel *_ticketTopStampLabel; // +0x60 (8B)
    CAShapeLayer *_ticketDashLayer; // +0x68 (8B)
    UIView *_ticketBarcodeView; // +0x70 (8B)
    UILabel *_verticalSpineLabel; // +0x78 (8B)
    UIView *_hairlineDivider; // +0x80 (8B)
    UIView *_filmTopStrip; // +0x88 (8B)
    UIView *_filmBottomStrip; // +0x90 (8B)
    TKKSGlassCardView *_secondTierCard; // +0x98 (8B)
    UIView *_nCoverBannerView; // +0xa0 (8B)
    UIImageView *_nCoverImageView; // +0xa8 (8B)
    CAGradientLayer *_nCoverFallbackGrad; // +0xb0 (8B)
    CAGradientLayer *_nCoverFadeMask; // +0xb8 (8B)
    UILabel *_nHudTopLabel; // +0xc0 (8B)
    UILabel *_nHudBottomRulerLabel; // +0xc8 (8B)
    CAShapeLayer *_nLeicaBracketsLayer; // +0xd0 (8B)
    UIView *_nGalleryPillarView; // +0xd8 (8B)
    CAGradientLayer *_nGalleryPillarGrad; // +0xe0 (8B)
    UILabel *_nOnlinePillLabel; // +0xe8 (8B)
    UILabel *_nSongSealLabel; // +0xf0 (8B)
    UIView *_nSongBioAccentBar; // +0xf8 (8B)
    UIView *_nDarkIslandPill; // +0x100 (8B)
    UIView *_nPolaroidBackMat; // +0x108 (8B)
    UILabel *_nBadgePillLabel; // +0x110 (8B)
    UIView *_nAuroraOuterHalo; // +0x118 (8B)
    CAGradientLayer *_nAuroraOuterGrad; // +0x120 (8B)
    UIControl *_avatarControl; // +0x128 (8B)
    UIView *_avatarRingView; // +0x130 (8B)
    CAGradientLayer *_avatarRingGradient; // +0x138 (8B)
    UIImageView *_avatarImageView; // +0x140 (8B)
    TKKSGlassCardView *_avatarPlusBadge; // +0x148 (8B)
    UIButton *_avatarPlusButton; // +0x150 (8B)
    UILabel *_avatarPlusLabel; // +0x158 (8B)
    UILabel *_nicknameLabel; // +0x160 (8B)
    TKKSGlassCardView *_editPillCard; // +0x168 (8B)
    UIButton *_editPillButton; // +0x170 (8B)
    TKKSGlassCardView *_accountSwitchCard; // +0x178 (8B)
    UIButton *_accountSwitchButton; // +0x180 (8B)
    UILabel *_douyinIDLabel; // +0x188 (8B)
    TKKSProfileBioView *_bioView; // +0x190 (8B)
    TKKSGlassCardView *_locationCard; // +0x198 (8B)
    UILabel *_locationLabel; // +0x1a0 (8B)
    TKKSGlassCardView *_statsCard; // +0x1a8 (8B)
    TKKSOrbitalRimGlowView *_statsOrbitalGlowView; // +0x1b0 (8B)
    NSArray *_statControls; // +0x1b8 (8B)
    NSArray *_statValueLabels; // +0x1c0 (8B)
    NSArray *_statTitleLabels; // +0x1c8 (8B)
    NSArray *_statDividers; // +0x1d0 (8B)
    NSUInteger _visibleStatCount; // +0x1d8 (8B)
    TKKSProfileSnapshot *_snapshot; // +0x1e0 (8B)
    NSString *_appliedSnapshotSignature; // +0x1e8 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *bentoIdentityCard;
@property (nonatomic, strong) TKKSGlassCardView *decorBackCard1;
@property (nonatomic, strong) TKKSGlassCardView *decorBackCard2;
@property (nonatomic, strong) UIView *polaroidMatView;
@property (nonatomic, strong) UIView *vinylDiscView;
@property (nonatomic, strong) UIView *vinylCenterDot;
@property (nonatomic, strong) UILabel *ticketTopStampLabel;
@property (nonatomic, strong) CAShapeLayer *ticketDashLayer;
@property (nonatomic, strong) UIView *ticketBarcodeView;
@property (nonatomic, strong) UILabel *verticalSpineLabel;
@property (nonatomic, strong) UIView *hairlineDivider;
@property (nonatomic, strong) UIView *filmTopStrip;
@property (nonatomic, strong) UIView *filmBottomStrip;
@property (nonatomic, strong) TKKSGlassCardView *secondTierCard;
@property (nonatomic, strong) UIView *nCoverBannerView;
@property (nonatomic, strong) UIImageView *nCoverImageView;
@property (nonatomic, strong) CAGradientLayer *nCoverFallbackGrad;
@property (nonatomic, strong) CAGradientLayer *nCoverFadeMask;
@property (nonatomic, strong) UILabel *nHudTopLabel;
@property (nonatomic, strong) UILabel *nHudBottomRulerLabel;
@property (nonatomic, strong) CAShapeLayer *nLeicaBracketsLayer;
@property (nonatomic, strong) UIView *nGalleryPillarView;
@property (nonatomic, strong) CAGradientLayer *nGalleryPillarGrad;
@property (nonatomic, strong) UILabel *nOnlinePillLabel;
@property (nonatomic, strong) UILabel *nSongSealLabel;
@property (nonatomic, strong) UIView *nSongBioAccentBar;
@property (nonatomic, strong) UIView *nDarkIslandPill;
@property (nonatomic, strong) UIView *nPolaroidBackMat;
@property (nonatomic, strong) UILabel *nBadgePillLabel;
@property (nonatomic, strong) UIView *nAuroraOuterHalo;
@property (nonatomic, strong) CAGradientLayer *nAuroraOuterGrad;
@property (nonatomic, strong) UIControl *avatarControl;
@property (nonatomic, strong) UIView *avatarRingView;
@property (nonatomic, strong) CAGradientLayer *avatarRingGradient;
@property (nonatomic, strong) UIImageView *avatarImageView;
@property (nonatomic, strong) TKKSGlassCardView *avatarPlusBadge;
@property (nonatomic, strong) UIButton *avatarPlusButton;
@property (nonatomic, strong) UILabel *avatarPlusLabel;
@property (nonatomic, strong) UILabel *nicknameLabel;
@property (nonatomic, strong) TKKSGlassCardView *editPillCard;
@property (nonatomic, strong) UIButton *editPillButton;
@property (nonatomic, strong) TKKSGlassCardView *accountSwitchCard;
@property (nonatomic, strong) UIButton *accountSwitchButton;
@property (nonatomic, strong) UILabel *douyinIDLabel;
@property (nonatomic, strong) TKKSProfileBioView *bioView;
@property (nonatomic, strong) TKKSGlassCardView *locationCard;
@property (nonatomic, strong) UILabel *locationLabel;
@property (nonatomic, strong) TKKSGlassCardView *statsCard;
@property (nonatomic, strong) TKKSOrbitalRimGlowView *statsOrbitalGlowView;
@property (nonatomic, strong) NSArray *statControls;
@property (nonatomic, strong) NSArray *statValueLabels;
@property (nonatomic, strong) NSArray *statTitleLabels;
@property (nonatomic, strong) NSArray *statDividers;
@property (nonatomic) NSUInteger visibleStatCount;
@property (nonatomic, strong) TKKSProfileSnapshot *snapshot;
@property (nonatomic, copy) NSString *appliedSnapshotSignature;
@property (nonatomic) BOOL lightBackdrop;
@property (nonatomic, weak) id<TKKSProfileEditorialHeaderDelegate> delegate;
@property (nonatomic) NSInteger profileMode;
@property (nonatomic) NSUInteger visibleComponents;
@property (nonatomic) double backdropLuminance;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x16484c
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x164898
- (void)setupUI; // IMP: 0x164940
- (void)ensureExtendedModeDecorViews; // IMP: 0x165c28
- (void)setProfileMode:(NSInteger)arg1; // IMP: 0x166f04
- (void)setVisibleComponents:(NSUInteger)arg1; // IMP: 0x167504
- (void)updateComponentVisibility; // IMP: 0x167524
- (void)updateProfileBio; // IMP: 0x167778
- (void)applySnapshot:(id)arg1; // IMP: 0x167aac
- (void)setBackdropLuminance:(double)arg1; // IMP: 0x168170
- (void)setLightBackdrop:(BOOL)arg1; // IMP: 0x1681bc
- (void)refreshAppearance; // IMP: 0x168f08
- (double)preferredHeightForWidth:(double)arg1 safeAreaTop:(double)arg2; // IMP: 0x168f38
- (void)layoutSubviews; // IMP: 0x1690ec
- (void)layoutProfileAvatar:(CGRect)arg1; // IMP: 0x169718
- (void)layoutProfileStats:(CGRect)arg1 vertically:(BOOL)arg2; // IMP: 0x1697ec
- (double)layoutBentoForWidth:(double)arg1 topInset:(double)arg2 applyFrames:(BOOL)arg3; // IMP: 0x169b88
- (double)layoutExtendedMode:(NSInteger)arg1 width:(double)arg2 topInset:(double)arg3 applyFrames:(BOOL)arg4; // IMP: 0x169fc4
- (double)layoutBespokeNMode:(NSInteger)arg1 width:(double)arg2 topInset:(double)arg3 applyFrames:(BOOL)arg4; // IMP: 0x16c220
- (void)onTapAvatar; // IMP: 0x16e1c0
- (void)onTapAvatarPlus; // IMP: 0x16e1ec
- (void)onTapEditProfile; // IMP: 0x16e218
- (void)onTapAccountSwitch; // IMP: 0x16e244
- (void)onTapStatColumn:(id)arg1; // IMP: 0x16e270
- (id)delegate; // IMP: 0x16e2b0
- (void)setDelegate:(id)arg1; // IMP: 0x16e2cc
- (NSInteger)profileMode; // IMP: 0x16e2dc
- (NSUInteger)visibleComponents; // IMP: 0x16e2e8
- (double)backdropLuminance; // IMP: 0x16e2f4
- (id)bentoIdentityCard; // IMP: 0x16e300
- (void)setBentoIdentityCard:(id)arg1; // IMP: 0x16e30c
- (id)decorBackCard1; // IMP: 0x16e338
- (void)setDecorBackCard1:(id)arg1; // IMP: 0x16e344
- (id)decorBackCard2; // IMP: 0x16e370
- (void)setDecorBackCard2:(id)arg1; // IMP: 0x16e37c
- (id)polaroidMatView; // IMP: 0x16e3a8
- (void)setPolaroidMatView:(id)arg1; // IMP: 0x16e3b4
- (id)vinylDiscView; // IMP: 0x16e3e0
- (void)setVinylDiscView:(id)arg1; // IMP: 0x16e3ec
- (id)vinylCenterDot; // IMP: 0x16e418
- (void)setVinylCenterDot:(id)arg1; // IMP: 0x16e424
- (id)ticketTopStampLabel; // IMP: 0x16e450
- (void)setTicketTopStampLabel:(id)arg1; // IMP: 0x16e45c
- (id)ticketDashLayer; // IMP: 0x16e488
- (void)setTicketDashLayer:(id)arg1; // IMP: 0x16e494
- (id)ticketBarcodeView; // IMP: 0x16e4c0
- (void)setTicketBarcodeView:(id)arg1; // IMP: 0x16e4cc
- (id)verticalSpineLabel; // IMP: 0x16e4f8
- (void)setVerticalSpineLabel:(id)arg1; // IMP: 0x16e504
- (id)hairlineDivider; // IMP: 0x16e530
- (void)setHairlineDivider:(id)arg1; // IMP: 0x16e53c
- (id)filmTopStrip; // IMP: 0x16e568
- (void)setFilmTopStrip:(id)arg1; // IMP: 0x16e574
- (id)filmBottomStrip; // IMP: 0x16e5a0
- (void)setFilmBottomStrip:(id)arg1; // IMP: 0x16e5ac
- (id)secondTierCard; // IMP: 0x16e5d8
- (void)setSecondTierCard:(id)arg1; // IMP: 0x16e5e4
- (id)nCoverBannerView; // IMP: 0x16e610
- (void)setNCoverBannerView:(id)arg1; // IMP: 0x16e61c
- (id)nCoverImageView; // IMP: 0x16e648
- (void)setNCoverImageView:(id)arg1; // IMP: 0x16e654
- (id)nCoverFallbackGrad; // IMP: 0x16e680
- (void)setNCoverFallbackGrad:(id)arg1; // IMP: 0x16e68c
- (id)nCoverFadeMask; // IMP: 0x16e6b8
- (void)setNCoverFadeMask:(id)arg1; // IMP: 0x16e6c4
- (id)nHudTopLabel; // IMP: 0x16e6f0
- (void)setNHudTopLabel:(id)arg1; // IMP: 0x16e6fc
- (id)nHudBottomRulerLabel; // IMP: 0x16e728
- (void)setNHudBottomRulerLabel:(id)arg1; // IMP: 0x16e734
- (id)nLeicaBracketsLayer; // IMP: 0x16e760
- (void)setNLeicaBracketsLayer:(id)arg1; // IMP: 0x16e76c
- (id)nGalleryPillarView; // IMP: 0x16e798
- (void)setNGalleryPillarView:(id)arg1; // IMP: 0x16e7a4
- (id)nGalleryPillarGrad; // IMP: 0x16e7d0
- (void)setNGalleryPillarGrad:(id)arg1; // IMP: 0x16e7dc
- (id)nOnlinePillLabel; // IMP: 0x16e808
- (void)setNOnlinePillLabel:(id)arg1; // IMP: 0x16e814
- (id)nSongSealLabel; // IMP: 0x16e840
- (void)setNSongSealLabel:(id)arg1; // IMP: 0x16e84c
- (id)nSongBioAccentBar; // IMP: 0x16e878
- (void)setNSongBioAccentBar:(id)arg1; // IMP: 0x16e884
- (id)nDarkIslandPill; // IMP: 0x16e8b0
- (void)setNDarkIslandPill:(id)arg1; // IMP: 0x16e8bc
- (id)nPolaroidBackMat; // IMP: 0x16e8e8
- (void)setNPolaroidBackMat:(id)arg1; // IMP: 0x16e8f4
- (id)nBadgePillLabel; // IMP: 0x16e920
- (void)setNBadgePillLabel:(id)arg1; // IMP: 0x16e92c
- (id)nAuroraOuterHalo; // IMP: 0x16e958
- (void)setNAuroraOuterHalo:(id)arg1; // IMP: 0x16e964
- (id)nAuroraOuterGrad; // IMP: 0x16e990
- (void)setNAuroraOuterGrad:(id)arg1; // IMP: 0x16e99c
- (id)avatarControl; // IMP: 0x16e9c8
- (void)setAvatarControl:(id)arg1; // IMP: 0x16e9d4
- (id)avatarRingView; // IMP: 0x16ea00
- (void)setAvatarRingView:(id)arg1; // IMP: 0x16ea0c
- (id)avatarRingGradient; // IMP: 0x16ea38
- (void)setAvatarRingGradient:(id)arg1; // IMP: 0x16ea44
- (id)avatarImageView; // IMP: 0x16ea70
- (void)setAvatarImageView:(id)arg1; // IMP: 0x16ea7c
- (id)avatarPlusBadge; // IMP: 0x16eaa8
- (void)setAvatarPlusBadge:(id)arg1; // IMP: 0x16eab4
- (id)avatarPlusButton; // IMP: 0x16eae0
- (void)setAvatarPlusButton:(id)arg1; // IMP: 0x16eaec
- (id)avatarPlusLabel; // IMP: 0x16eb18
- (void)setAvatarPlusLabel:(id)arg1; // IMP: 0x16eb24
- (id)nicknameLabel; // IMP: 0x16eb50
- (void)setNicknameLabel:(id)arg1; // IMP: 0x16eb5c
- (id)editPillCard; // IMP: 0x16eb84
- (void)setEditPillCard:(id)arg1; // IMP: 0x16eb90
- (id)editPillButton; // IMP: 0x16ebbc
- (void)setEditPillButton:(id)arg1; // IMP: 0x16ebc8
- (id)accountSwitchCard; // IMP: 0x16ebf4
- (void)setAccountSwitchCard:(id)arg1; // IMP: 0x16ec00
- (id)accountSwitchButton; // IMP: 0x16ec2c
- (void)setAccountSwitchButton:(id)arg1; // IMP: 0x16ec38
- (id)douyinIDLabel; // IMP: 0x16ec64
- (void)setDouyinIDLabel:(id)arg1; // IMP: 0x16ec70
- (id)bioView; // IMP: 0x16ec9c
- (void)setBioView:(id)arg1; // IMP: 0x16eca8
- (id)locationCard; // IMP: 0x16ecd4
- (void)setLocationCard:(id)arg1; // IMP: 0x16ece0
- (id)locationLabel; // IMP: 0x16ed0c
- (void)setLocationLabel:(id)arg1; // IMP: 0x16ed18
- (id)statsCard; // IMP: 0x16ed44
- (void)setStatsCard:(id)arg1; // IMP: 0x16ed50
- (id)statsOrbitalGlowView; // IMP: 0x16ed7c
- (void)setStatsOrbitalGlowView:(id)arg1; // IMP: 0x16ed88
- (id)statControls; // IMP: 0x16edb4
- (void)setStatControls:(id)arg1; // IMP: 0x16edc0
- (id)statValueLabels; // IMP: 0x16edec
- (void)setStatValueLabels:(id)arg1; // IMP: 0x16edf8
- (id)statTitleLabels; // IMP: 0x16ee24
- (void)setStatTitleLabels:(id)arg1; // IMP: 0x16ee30
- (id)statDividers; // IMP: 0x16ee5c
- (void)setStatDividers:(id)arg1; // IMP: 0x16ee68
- (NSUInteger)visibleStatCount; // IMP: 0x16ee94
- (void)setVisibleStatCount:(NSUInteger)arg1; // IMP: 0x16eea0
- (id)snapshot; // IMP: 0x16eeac
- (void)setSnapshot:(id)arg1; // IMP: 0x16eeb8
- (id)appliedSnapshotSignature; // IMP: 0x16eee4
- (void)setAppliedSnapshotSignature:(id)arg1; // IMP: 0x16eef0
- (BOOL)lightBackdrop; // IMP: 0x16eefc
@end

// Binary Class Addr: 0x8825c8 | Module: TKKS/Profile | Size: 80 bytes
@interface TKKSProfileTabPillBar : UIView {
@public
    BOOL _usesVisitorPalette; // +0x8 (1B)
    BOOL _lightBackdrop; // +0x9 (1B)
    id<TKKSProfileTabPillBarDelegate> _delegate; // +0x10 (8B)
    NSInteger _selectedIndex; // +0x18 (8B)
    double _backdropLuminance; // +0x20 (8B)
    UIScrollView *_scrollView; // +0x28 (8B)
    NSMutableArray *_pillCards; // +0x30 (8B)
    NSMutableArray *_pillButtons; // +0x38 (8B)
    NSArray *_titles; // +0x40 (8B)
    NSInteger _styledSelectedIndex; // +0x48 (8B)
}
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) NSMutableArray *pillCards;
@property (nonatomic, strong) NSMutableArray *pillButtons;
@property (nonatomic, copy) NSArray *titles;
@property (nonatomic) NSInteger selectedIndex;
@property (nonatomic) NSInteger styledSelectedIndex;
@property (nonatomic) BOOL lightBackdrop;
@property (nonatomic, weak) id<TKKSProfileTabPillBarDelegate> delegate;
@property (nonatomic) BOOL usesVisitorPalette;
@property (nonatomic) double backdropLuminance;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x16f2d0
- (void)updateWithTitles:(id)arg1 selectedIndex:(NSInteger)arg2; // IMP: 0x16f3a8
- (void)setSelectedIndex:(NSInteger)arg1 animated:(BOOL)arg2; // IMP: 0x16f8f0
- (void)stylePillAtIndex:(NSUInteger)arg1 active:(BOOL)arg2; // IMP: 0x16f9e4
- (void)setBackdropLuminance:(double)arg1; // IMP: 0x170290
- (void)setLightBackdrop:(BOOL)arg1; // IMP: 0x1702e4
- (void)applySelectionStylingForceAll:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x170330
- (void)refreshAppearance; // IMP: 0x170474
- (void)layoutSubviews; // IMP: 0x1704fc
- (void)onTapPill:(id)arg1; // IMP: 0x1706cc
- (id)delegate; // IMP: 0x170718
- (void)setDelegate:(id)arg1; // IMP: 0x170734
- (NSInteger)selectedIndex; // IMP: 0x170744
- (void)setSelectedIndex:(NSInteger)arg1; // IMP: 0x170750
- (BOOL)usesVisitorPalette; // IMP: 0x17075c
- (void)setUsesVisitorPalette:(BOOL)arg1; // IMP: 0x170768
- (double)backdropLuminance; // IMP: 0x170774
- (id)scrollView; // IMP: 0x170780
- (void)setScrollView:(id)arg1; // IMP: 0x17078c
- (id)pillCards; // IMP: 0x1707b8
- (void)setPillCards:(id)arg1; // IMP: 0x1707c4
- (id)pillButtons; // IMP: 0x1707f0
- (void)setPillButtons:(id)arg1; // IMP: 0x1707fc
- (id)titles; // IMP: 0x170828
- (void)setTitles:(id)arg1; // IMP: 0x170834
- (NSInteger)styledSelectedIndex; // IMP: 0x170840
- (void)setStyledSelectedIndex:(NSInteger)arg1; // IMP: 0x17084c
- (BOOL)lightBackdrop; // IMP: 0x170858
@end

// Binary Class Addr: 0x882640 | Module: TKKS/Profile | Size: 176 bytes
@interface TKKSProfileLayoutSpec : NSObject {
@public
    BOOL _avatarOnRight; // +0x8 (1B)
    BOOL _frameless; // +0x9 (1B)
    BOOL _doubleTier; // +0xa (1B)
    BOOL _centeredText; // +0xb (1B)
    BOOL _showPolaroidMat; // +0xc (1B)
    BOOL _showVinylDisc; // +0xd (1B)
    BOOL _showBarcode; // +0xe (1B)
    BOOL _showFilmHoles; // +0xf (1B)
    BOOL _showBackDeck; // +0x10 (1B)
    BOOL _showOrbitalGlow; // +0x11 (1B)
    BOOL _showHairline; // +0x12 (1B)
    NSInteger _mode; // +0x18 (8B)
    NSString *_code; // +0x20 (8B)
    NSString *_title; // +0x28 (8B)
    NSString *_subtitle; // +0x30 (8B)
    NSString *_symbolName; // +0x38 (8B)
    NSInteger _archetype; // +0x40 (8B)
    double _cardCornerRadius; // +0x48 (8B)
    double _avatarSize; // +0x50 (8B)
    double _avatarCornerRatio; // +0x58 (8B)
    double _avatarTiltRad; // +0x60 (8B)
    double _cardTiltRad; // +0x68 (8B)
    double _borderWidth; // +0x70 (8B)
    NSString *_topStamp; // +0x78 (8B)
    NSString *_spineText; // +0x80 (8B)
    UIColor *_accentColor; // +0x88 (8B)
    UIColor *_tintLight; // +0x90 (8B)
    UIColor *_tintDark; // +0x98 (8B)
    UIColor *_borderLight; // +0xa0 (8B)
    UIColor *_borderDark; // +0xa8 (8B)
}
@property (nonatomic) NSInteger mode;
@property (nonatomic, copy) NSString *code;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *subtitle;
@property (nonatomic, copy) NSString *symbolName;
@property (nonatomic) NSInteger archetype;
@property (nonatomic) double cardCornerRadius;
@property (nonatomic) double avatarSize;
@property (nonatomic) double avatarCornerRatio;
@property (nonatomic) double avatarTiltRad;
@property (nonatomic) double cardTiltRad;
@property (nonatomic) BOOL avatarOnRight;
@property (nonatomic) BOOL frameless;
@property (nonatomic) BOOL doubleTier;
@property (nonatomic) BOOL centeredText;
@property (nonatomic) BOOL showPolaroidMat;
@property (nonatomic) BOOL showVinylDisc;
@property (nonatomic) BOOL showBarcode;
@property (nonatomic) BOOL showFilmHoles;
@property (nonatomic) BOOL showBackDeck;
@property (nonatomic) BOOL showOrbitalGlow;
@property (nonatomic) BOOL showHairline;
@property (nonatomic) double borderWidth;
@property (nonatomic, copy) NSString *topStamp;
@property (nonatomic, copy) NSString *spineText;
@property (nonatomic, strong) UIColor *accentColor;
@property (nonatomic, strong) UIColor *tintLight;
@property (nonatomic, strong) UIColor *tintDark;
@property (nonatomic, strong) UIColor *borderLight;
@property (nonatomic, strong) UIColor *borderDark;
- (NSInteger)mode; // IMP: 0x17097c
- (void)setMode:(NSInteger)arg1; // IMP: 0x170980
- (id)code; // IMP: 0x170984
- (void)setCode:(id)arg1; // IMP: 0x170988
- (id)title; // IMP: 0x17098c
- (void)setTitle:(id)arg1; // IMP: 0x170990
- (id)subtitle; // IMP: 0x170994
- (void)setSubtitle:(id)arg1; // IMP: 0x170998
- (id)symbolName; // IMP: 0x17099c
- (void)setSymbolName:(id)arg1; // IMP: 0x1709a0
- (NSInteger)archetype; // IMP: 0x1709a4
- (void)setArchetype:(NSInteger)arg1; // IMP: 0x1709a8
- (double)cardCornerRadius; // IMP: 0x1709ac
- (void)setCardCornerRadius:(double)arg1; // IMP: 0x1709b0
- (double)avatarSize; // IMP: 0x1709b4
- (void)setAvatarSize:(double)arg1; // IMP: 0x1709bc
- (double)avatarCornerRatio; // IMP: 0x1709c4
- (void)setAvatarCornerRatio:(double)arg1; // IMP: 0x1709c8
- (double)avatarTiltRad; // IMP: 0x1709cc
- (void)setAvatarTiltRad:(double)arg1; // IMP: 0x1709d0
- (double)cardTiltRad; // IMP: 0x1709d4
- (void)setCardTiltRad:(double)arg1; // IMP: 0x1709d8
- (BOOL)avatarOnRight; // IMP: 0x1709dc
- (void)setAvatarOnRight:(BOOL)arg1; // IMP: 0x1709e0
- (BOOL)frameless; // IMP: 0x1709e4
- (void)setFrameless:(BOOL)arg1; // IMP: 0x1709e8
- (BOOL)doubleTier; // IMP: 0x1709ec
- (void)setDoubleTier:(BOOL)arg1; // IMP: 0x1709f0
- (BOOL)centeredText; // IMP: 0x1709f4
- (void)setCenteredText:(BOOL)arg1; // IMP: 0x1709f8
- (BOOL)showPolaroidMat; // IMP: 0x1709fc
- (void)setShowPolaroidMat:(BOOL)arg1; // IMP: 0x170a00
- (BOOL)showVinylDisc; // IMP: 0x170a04
- (void)setShowVinylDisc:(BOOL)arg1; // IMP: 0x170a08
- (BOOL)showBarcode; // IMP: 0x170a0c
- (void)setShowBarcode:(BOOL)arg1; // IMP: 0x170a10
- (BOOL)showFilmHoles; // IMP: 0x170a14
- (void)setShowFilmHoles:(BOOL)arg1; // IMP: 0x170a18
- (BOOL)showBackDeck; // IMP: 0x170a1c
- (void)setShowBackDeck:(BOOL)arg1; // IMP: 0x170a20
- (BOOL)showOrbitalGlow; // IMP: 0x170a24
- (void)setShowOrbitalGlow:(BOOL)arg1; // IMP: 0x170a28
- (BOOL)showHairline; // IMP: 0x170a2c
- (void)setShowHairline:(BOOL)arg1; // IMP: 0x170a30
- (double)borderWidth; // IMP: 0x170a34
- (void)setBorderWidth:(double)arg1; // IMP: 0x170a38
- (id)topStamp; // IMP: 0x170a3c
- (void)setTopStamp:(id)arg1; // IMP: 0x170a40
- (id)spineText; // IMP: 0x170a44
- (void)setSpineText:(id)arg1; // IMP: 0x170a48
- (id)accentColor; // IMP: 0x170a4c
- (void)setAccentColor:(id)arg1; // IMP: 0x170a50
- (id)tintLight; // IMP: 0x170a6c
- (void)setTintLight:(id)arg1; // IMP: 0x170a70
- (id)tintDark; // IMP: 0x170a8c
- (void)setTintDark:(id)arg1; // IMP: 0x170a90
- (id)borderLight; // IMP: 0x170aac
- (void)setBorderLight:(id)arg1; // IMP: 0x170ab0
- (id)borderDark; // IMP: 0x170acc
- (void)setBorderDark:(id)arg1; // IMP: 0x170ad0
@end

// Binary Class Addr: 0x882690 | Module: TKKS/Profile | Size: 40 bytes
@interface TKKSProfileLayoutPickerViewController : UITableViewController {
@public
    NSInteger _selectedMode; // +0x8 (8B)
    id /* block */ _onSelect; // +0x10 (8B)
    NSArray *_bespokeSpecs; // +0x18 (8B)
    NSArray *_classicSpecs; // +0x20 (8B)
}
@property (nonatomic) NSInteger selectedMode;
@property (nonatomic, copy) id /* block */ onSelect;
@property (nonatomic, copy) NSArray *bespokeSpecs;
@property (nonatomic, copy) NSArray *classicSpecs;
- (id)initWithTitle:(id)arg1 selectedMode:(NSInteger)arg2 onSelect:(id /* block */)arg3; // IMP: 0x171b74
- (void)viewDidLoad; // IMP: 0x171c90
- (void)closeSelf; // IMP: 0x171d00
- (NSInteger)numberOfSectionsInTableView:(id)arg1; // IMP: 0x171d04
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x171d08
- (id)tableView:(id)arg1 titleForHeaderInSection:(NSInteger)arg2; // IMP: 0x171d2c
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x171d48
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x171f34
- (NSInteger)selectedMode; // IMP: 0x171fec
- (void)setSelectedMode:(NSInteger)arg1; // IMP: 0x171ff8
- (id /* block */)onSelect; // IMP: 0x172004
- (void)setOnSelect:(id /* block */)arg1; // IMP: 0x172010
- (id)bespokeSpecs; // IMP: 0x17201c
- (void)setBespokeSpecs:(id)arg1; // IMP: 0x172028
- (id)classicSpecs; // IMP: 0x172034
- (void)setClassicSpecs:(id)arg1; // IMP: 0x172040
@end

// Binary Class Addr: 0x882dc0 | Module: TKKS/CardsAndHeaders | Size: 216 bytes
@interface TKKSGlassCardView : UIView <UIGestureRecognizerDelegate> {
@public
    BOOL _capsuleShape; // +0x8 (1B)
    BOOL _interactiveGlass; // +0x9 (1B)
    BOOL _prefersClearGlass; // +0xa (1B)
    BOOL _usesUntintedClearGlass; // +0xb (1B)
    BOOL _orbitalRimEnabled; // +0xc (1B)
    BOOL _hasAppliedGlass; // +0xd (1B)
    BOOL _appliedCapsuleShape; // +0xe (1B)
    BOOL _appliedInteractive; // +0xf (1B)
    BOOL _appliedUntintedClearGlass; // +0x10 (1B)
    BOOL _mountedUntintedClearEffect; // +0x11 (1B)
    UIVisualEffectView *_blurView; // +0x18 (8B)
    UIView *_contentView; // +0x20 (8B)
    double _cornerRadius; // +0x28 (8B)
    double _tintAlpha; // +0x30 (8B)
    UIColor *_glassTintColor; // +0x38 (8B)
    UIColor *_readabilityFillColor; // +0x40 (8B)
    UIColor *_readabilityBorderColor; // +0x48 (8B)
    NSString *_cardMaterialKey; // +0x50 (8B)
    double _customBlurFraction; // +0x58 (8B)
    UIView *_tintOverlayView; // +0x60 (8B)
    UIView *_readabilityFillView; // +0x68 (8B)
    CAGradientLayer *_rimBorderLayer; // +0x70 (8B)
    CAShapeLayer *_rimMaskLayer; // +0x78 (8B)
    TKKSOrbitalRimGlowView *_orbitalRim; // +0x80 (8B)
    UILongPressGestureRecognizer *_cardMatLongPress; // +0x88 (8B)
    UIViewPropertyAnimator *_frostAnimator; // +0x90 (8B)
    NSInteger _appliedMode; // +0x98 (8B)
    NSInteger _appliedCardOverride; // +0xa0 (8B)
    NSInteger _appliedFrostTone; // +0xa8 (8B)
    NSInteger _appliedFrostBlurPct; // +0xb0 (8B)
    double _appliedCornerRadius; // +0xb8 (8B)
    double _appliedTintAlpha; // +0xc0 (8B)
    UIColor *_appliedGlassTintColor; // +0xc8 (8B)
    double _appliedCustomBlurFraction; // +0xd0 (8B)
}
@property (nonatomic, strong) UIVisualEffectView *blurView;
@property (nonatomic, strong) UIView *contentView;
@property (nonatomic, strong) UIView *tintOverlayView;
@property (nonatomic, strong) UIView *readabilityFillView;
@property (nonatomic, strong) CAGradientLayer *rimBorderLayer;
@property (nonatomic, strong) CAShapeLayer *rimMaskLayer;
@property (nonatomic, strong) TKKSOrbitalRimGlowView *orbitalRim;
@property (nonatomic, strong) UILongPressGestureRecognizer *cardMatLongPress;
@property (nonatomic, strong) UIViewPropertyAnimator *frostAnimator;
@property (nonatomic) BOOL hasAppliedGlass;
@property (nonatomic) NSInteger appliedMode;
@property (nonatomic) NSInteger appliedCardOverride;
@property (nonatomic) NSInteger appliedFrostTone;
@property (nonatomic) NSInteger appliedFrostBlurPct;
@property (nonatomic) double appliedCornerRadius;
@property (nonatomic) BOOL appliedCapsuleShape;
@property (nonatomic) double appliedTintAlpha;
@property (nonatomic) BOOL appliedInteractive;
@property (nonatomic) BOOL appliedUntintedClearGlass;
@property (nonatomic) BOOL mountedUntintedClearEffect;
@property (nonatomic, strong) UIColor *appliedGlassTintColor;
@property (nonatomic) double appliedCustomBlurFraction;
@property (nonatomic) double cornerRadius;
@property (nonatomic) BOOL capsuleShape;
@property (nonatomic) double tintAlpha;
@property (nonatomic) BOOL interactiveGlass;
@property (nonatomic) BOOL prefersClearGlass;
@property (nonatomic) BOOL usesUntintedClearGlass;
@property (nonatomic) BOOL orbitalRimEnabled;
@property (nonatomic, strong) UIColor *glassTintColor;
@property (nonatomic, strong) UIColor *readabilityFillColor;
@property (nonatomic, strong) UIColor *readabilityBorderColor;
@property (nonatomic, copy) NSString *cardMaterialKey;
@property (nonatomic) double customBlurFraction;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x1387e0
- (id)initWithCornerRadius:(double)arg1 tintAlpha:(double)arg2; // IMP: 0x1387f0
- (void)dealloc; // IMP: 0x138898
- (void)setCardMaterialKey:(id)arg1; // IMP: 0x138900
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x1389c8
- (BOOL)gestureRecognizer:(id)arg1 shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)arg2; // IMP: 0x138b94
- (NSInteger)savedCardMaterialMode; // IMP: 0x138bf4
- (NSInteger)savedCardFrostTone; // IMP: 0x138c68
- (NSInteger)savedCardFrostBlurPct; // IMP: 0x138cdc
- (void)saveCardMaterialMode:(NSInteger)arg1; // IMP: 0x138d7c
- (void)saveCardFrostTone:(NSInteger)arg1; // IMP: 0x138e0c
- (void)saveCardFrostBlurPct:(NSInteger)arg1; // IMP: 0x138e9c
- (id)topHostViewControllerForCardMenu; // IMP: 0x138f44
- (void)presentCardMaterialSheet; // IMP: 0x139074
- (void)handleCardMaterialLongPress:(id)arg1; // IMP: 0x139100
- (void)setupGlassLayers; // IMP: 0x139130
- (void)refreshGlassAppearance; // IMP: 0x139498
- (void)setCornerRadius:(double)arg1; // IMP: 0x13a360
- (void)setCapsuleShape:(BOOL)arg1; // IMP: 0x13a38c
- (void)setTintAlpha:(double)arg1; // IMP: 0x13a3c8
- (void)setInteractiveGlass:(BOOL)arg1; // IMP: 0x13a3d8
- (void)setPrefersClearGlass:(BOOL)arg1; // IMP: 0x13a3e4
- (void)setCustomBlurFraction:(double)arg1; // IMP: 0x13a400
- (void)setGlassTintColor:(id)arg1; // IMP: 0x13a454
- (void)setUsesUntintedClearGlass:(BOOL)arg1; // IMP: 0x13a488
- (void)ensureReadabilityFillViewIfNeeded; // IMP: 0x13a4a4
- (void)setReadabilityFillColor:(id)arg1; // IMP: 0x13a658
- (void)setReadabilityBorderColor:(id)arg1; // IMP: 0x13a6a8
- (void)setOrbitalRimEnabled:(BOOL)arg1; // IMP: 0x13a6f8
- (void)setHidden:(BOOL)arg1; // IMP: 0x13a788
- (void)syncOrbitalRim; // IMP: 0x13a7d0
- (void)didMoveToWindow; // IMP: 0x13a8a4
- (void)layoutSubviews; // IMP: 0x13a918
- (id)blurView; // IMP: 0x13ab9c
- (void)setBlurView:(id)arg1; // IMP: 0x13aba8
- (id)contentView; // IMP: 0x13abd4
- (void)setContentView:(id)arg1; // IMP: 0x13abe0
- (double)cornerRadius; // IMP: 0x13ac0c
- (BOOL)capsuleShape; // IMP: 0x13ac18
- (double)tintAlpha; // IMP: 0x13ac24
- (BOOL)interactiveGlass; // IMP: 0x13ac30
- (BOOL)prefersClearGlass; // IMP: 0x13ac3c
- (BOOL)usesUntintedClearGlass; // IMP: 0x13ac48
- (BOOL)orbitalRimEnabled; // IMP: 0x13ac54
- (id)glassTintColor; // IMP: 0x13ac60
- (id)readabilityFillColor; // IMP: 0x13ac6c
- (id)readabilityBorderColor; // IMP: 0x13ac78
- (id)cardMaterialKey; // IMP: 0x13ac84
- (double)customBlurFraction; // IMP: 0x13ac90
- (id)tintOverlayView; // IMP: 0x13ac9c
- (void)setTintOverlayView:(id)arg1; // IMP: 0x13aca8
- (id)readabilityFillView; // IMP: 0x13acd4
- (void)setReadabilityFillView:(id)arg1; // IMP: 0x13ace0
- (id)rimBorderLayer; // IMP: 0x13ad0c
- (void)setRimBorderLayer:(id)arg1; // IMP: 0x13ad18
- (id)rimMaskLayer; // IMP: 0x13ad44
- (void)setRimMaskLayer:(id)arg1; // IMP: 0x13ad50
- (id)orbitalRim; // IMP: 0x13ad7c
- (void)setOrbitalRim:(id)arg1; // IMP: 0x13ad88
- (id)cardMatLongPress; // IMP: 0x13adb4
- (void)setCardMatLongPress:(id)arg1; // IMP: 0x13adc0
- (id)frostAnimator; // IMP: 0x13adec
- (void)setFrostAnimator:(id)arg1; // IMP: 0x13adf8
- (BOOL)hasAppliedGlass; // IMP: 0x13ae24
- (void)setHasAppliedGlass:(BOOL)arg1; // IMP: 0x13ae30
- (NSInteger)appliedMode; // IMP: 0x13ae3c
- (void)setAppliedMode:(NSInteger)arg1; // IMP: 0x13ae48
- (NSInteger)appliedCardOverride; // IMP: 0x13ae54
- (void)setAppliedCardOverride:(NSInteger)arg1; // IMP: 0x13ae60
- (NSInteger)appliedFrostTone; // IMP: 0x13ae6c
- (void)setAppliedFrostTone:(NSInteger)arg1; // IMP: 0x13ae78
- (NSInteger)appliedFrostBlurPct; // IMP: 0x13ae84
- (void)setAppliedFrostBlurPct:(NSInteger)arg1; // IMP: 0x13ae90
- (double)appliedCornerRadius; // IMP: 0x13ae9c
- (void)setAppliedCornerRadius:(double)arg1; // IMP: 0x13aea8
- (BOOL)appliedCapsuleShape; // IMP: 0x13aeb4
- (void)setAppliedCapsuleShape:(BOOL)arg1; // IMP: 0x13aec0
- (double)appliedTintAlpha; // IMP: 0x13aecc
- (void)setAppliedTintAlpha:(double)arg1; // IMP: 0x13aed8
- (BOOL)appliedInteractive; // IMP: 0x13aee4
- (void)setAppliedInteractive:(BOOL)arg1; // IMP: 0x13aef0
- (BOOL)appliedUntintedClearGlass; // IMP: 0x13aefc
- (void)setAppliedUntintedClearGlass:(BOOL)arg1; // IMP: 0x13af08
- (BOOL)mountedUntintedClearEffect; // IMP: 0x13af14
- (void)setMountedUntintedClearEffect:(BOOL)arg1; // IMP: 0x13af20
- (id)appliedGlassTintColor; // IMP: 0x13af2c
- (void)setAppliedGlassTintColor:(id)arg1; // IMP: 0x13af38
- (double)appliedCustomBlurFraction; // IMP: 0x13af64
- (void)setAppliedCustomBlurFraction:(double)arg1; // IMP: 0x13af70
@end

// Binary Class Addr: 0x882730 | Module: TKKS/Profile | Size: 16 bytes
@interface TKKSProfileShortcutPill : TKKSGlassCardView {
@public
    UIButton *_button; // +0x8 (8B)
}
@property (nonatomic, strong) UIButton *button;
- (id)button; // IMP: 0x172078
- (void)setButton:(id)arg1; // IMP: 0x172084
@end

// Binary Class Addr: 0x882758 | Module: TKKS/Profile | Size: 120 bytes
@interface TKKSProfileShortcutsView : UIView <UIGestureRecognizerDelegate> {
@public
    BOOL _shortcutsLightBackdrop; // +0x8 (1B)
    BOOL _menuExpanded; // +0x9 (1B)
    BOOL _onLeftEdge; // +0xa (1B)
    BOOL _draggingShortcut; // +0xb (1B)
    id /* block */ _shortcutTitlesProvider; // +0x10 (8B)
    id /* block */ _onSelectShortcutAtIndex; // +0x18 (8B)
    TKKSProfileShortcutPill *_trigger; // +0x20 (8B)
    TKKSProfileShortcutPill *_allFunctions; // +0x28 (8B)
    UIScrollView *_pinnedScroll; // +0x30 (8B)
    NSArray *_pinnedPills; // +0x38 (8B)
    NSArray *_pinnedTitles; // +0x40 (8B)
    UITapGestureRecognizer *_outsideTap; // +0x48 (8B)
    double _heightFraction; // +0x50 (8B)
    CGPoint _dragOrigin; // +0x58 (16B)
    CGPoint _grabOffset; // +0x68 (16B)
}
@property (nonatomic, strong) TKKSProfileShortcutPill *trigger;
@property (nonatomic, strong) TKKSProfileShortcutPill *allFunctions;
@property (nonatomic, strong) UIScrollView *pinnedScroll;
@property (nonatomic, copy) NSArray *pinnedPills;
@property (nonatomic, copy) NSArray *pinnedTitles;
@property (nonatomic) BOOL shortcutsLightBackdrop;
@property (nonatomic, strong) UITapGestureRecognizer *outsideTap;
@property (nonatomic) BOOL menuExpanded;
@property (nonatomic) BOOL onLeftEdge;
@property (nonatomic) BOOL draggingShortcut;
@property (nonatomic) double heightFraction;
@property (nonatomic) CGPoint dragOrigin;
@property (nonatomic) CGPoint grabOffset;
@property (nonatomic, copy) id /* block */ shortcutTitlesProvider;
@property (nonatomic, copy) id /* block */ onSelectShortcutAtIndex;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x1720bc
- (id)makeShortcutPill:(id)arg1 symbol:(id)arg2 action:(SEL)arg3; // IMP: 0x172330
- (id)shortcutSymbol:(id)arg1; // IMP: 0x172490
- (void)applyShortcutsLightBackdrop:(BOOL)arg1; // IMP: 0x1724f8
- (void)loadPinnedShortcuts; // IMP: 0x172688
- (void)willMoveToSuperview:(id)arg1; // IMP: 0x17280c
- (void)didMoveToSuperview; // IMP: 0x172878
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x1728d4
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x172918
- (CGRect)shortcutSafeRegion; // IMP: 0x172978
- (void)layoutSubviews; // IMP: 0x172a80
- (void)toggleShortcuts; // IMP: 0x172e0c
- (void)collapseShortcuts; // IMP: 0x17302c
- (void)moveShortcut:(id)arg1; // IMP: 0x173160
- (void)selectAllFunctions; // IMP: 0x173428
- (void)selectPinnedShortcut:(id)arg1; // IMP: 0x173480
- (id /* block */)shortcutTitlesProvider; // IMP: 0x1734e0
- (void)setShortcutTitlesProvider:(id /* block */)arg1; // IMP: 0x1734ec
- (id /* block */)onSelectShortcutAtIndex; // IMP: 0x1734f8
- (void)setOnSelectShortcutAtIndex:(id /* block */)arg1; // IMP: 0x173504
- (id)trigger; // IMP: 0x173510
- (void)setTrigger:(id)arg1; // IMP: 0x17351c
- (id)allFunctions; // IMP: 0x173548
- (void)setAllFunctions:(id)arg1; // IMP: 0x173554
- (id)pinnedScroll; // IMP: 0x173580
- (void)setPinnedScroll:(id)arg1; // IMP: 0x17358c
- (id)pinnedPills; // IMP: 0x1735b8
- (void)setPinnedPills:(id)arg1; // IMP: 0x1735c4
- (id)pinnedTitles; // IMP: 0x1735d0
- (void)setPinnedTitles:(id)arg1; // IMP: 0x1735dc
- (BOOL)shortcutsLightBackdrop; // IMP: 0x1735e8
- (void)setShortcutsLightBackdrop:(BOOL)arg1; // IMP: 0x1735f4
- (id)outsideTap; // IMP: 0x173600
- (void)setOutsideTap:(id)arg1; // IMP: 0x17360c
- (BOOL)menuExpanded; // IMP: 0x173638
- (void)setMenuExpanded:(BOOL)arg1; // IMP: 0x173644
- (BOOL)onLeftEdge; // IMP: 0x173650
- (void)setOnLeftEdge:(BOOL)arg1; // IMP: 0x17365c
- (BOOL)draggingShortcut; // IMP: 0x173668
- (void)setDraggingShortcut:(BOOL)arg1; // IMP: 0x173674
- (double)heightFraction; // IMP: 0x173680
- (void)setHeightFraction:(double)arg1; // IMP: 0x17368c
- (CGPoint)dragOrigin; // IMP: 0x173698
- (void)setDragOrigin:(CGPoint)arg1; // IMP: 0x1736a4
- (CGPoint)grabOffset; // IMP: 0x1736b0
- (void)setGrabOffset:(CGPoint)arg1; // IMP: 0x1736bc
@end

// Binary Class Addr: 0x8827d0 | Module: TKKS/Core | Size: 40 bytes
@interface TKKSRailGroup : NSObject {
@public
    NSString *_groupId; // +0x8 (8B)
    NSString *_name; // +0x10 (8B)
    NSArray *_items; // +0x18 (8B)
    NSInteger _unread; // +0x20 (8B)
}
@property (nonatomic, copy) NSString *groupId;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, strong) NSArray *items;
@property (nonatomic) NSInteger unread;
- (id)groupId; // IMP: 0x1738b0
- (void)setGroupId:(id)arg1; // IMP: 0x1738b4
- (id)name; // IMP: 0x1738b8
- (void)setName:(id)arg1; // IMP: 0x1738bc
- (id)items; // IMP: 0x1738c0
- (void)setItems:(id)arg1; // IMP: 0x1738c4
- (NSInteger)unread; // IMP: 0x1738e0
- (void)setUnread:(NSInteger)arg1; // IMP: 0x1738e4
@end

// Binary Class Addr: 0x8827f8 | Module: TKKS/ChatAndMessage | Size: 112 bytes
@interface TKKSRailChatCell : UITableViewCell {
@public
    BOOL _appliedSeparate; // +0x8 (1B)
    UIView *_cardView; // +0x10 (8B)
    UIVisualEffectView *_cardGlass; // +0x18 (8B)
    UIView *_sepLine; // +0x20 (8B)
    UIImageView *_avatarView; // +0x28 (8B)
    UILabel *_titleLabel; // +0x30 (8B)
    UILabel *_subLabel; // +0x38 (8B)
    UILabel *_timeLabel; // +0x40 (8B)
    UILabel *_badgeLabel; // +0x48 (8B)
    NSInteger _appliedMat; // +0x50 (8B)
    NSInteger _appliedFrostTone; // +0x58 (8B)
    NSInteger _appliedFrostBlurPct; // +0x60 (8B)
    id /* block */ _onLongPress; // +0x68 (8B)
}
@property (nonatomic, strong) UIView *cardView;
@property (nonatomic, strong) UIVisualEffectView *cardGlass;
@property (nonatomic, strong) UIView *sepLine;
@property (nonatomic, strong) UIImageView *avatarView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subLabel;
@property (nonatomic, strong) UILabel *timeLabel;
@property (nonatomic, strong) UILabel *badgeLabel;
@property (nonatomic) NSInteger appliedMat;
@property (nonatomic) BOOL appliedSeparate;
@property (nonatomic) NSInteger appliedFrostTone;
@property (nonatomic) NSInteger appliedFrostBlurPct;
@property (nonatomic, copy) id /* block */ onLongPress;
- (id)initWithStyle:(NSInteger)arg1 reuseIdentifier:(id)arg2; // IMP: 0x173908
- (void)handleLP:(id)arg1; // IMP: 0x173bdc
- (void)setHighlighted:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x173c64
- (void)configureWithItem:(id)arg1 index:(NSUInteger)arg2 separate:(BOOL)arg3 listMat:(NSInteger)arg4 frostBlur:(double)arg5 frostTone:(NSInteger)arg6; // IMP: 0x173d08
- (void)layoutSubviews; // IMP: 0x17400c
- (id)cardView; // IMP: 0x174198
- (void)setCardView:(id)arg1; // IMP: 0x1741a4
- (id)cardGlass; // IMP: 0x1741d0
- (void)setCardGlass:(id)arg1; // IMP: 0x1741dc
- (id)sepLine; // IMP: 0x174208
- (void)setSepLine:(id)arg1; // IMP: 0x174214
- (id)avatarView; // IMP: 0x174240
- (void)setAvatarView:(id)arg1; // IMP: 0x17424c
- (id)titleLabel; // IMP: 0x174278
- (void)setTitleLabel:(id)arg1; // IMP: 0x174284
- (id)subLabel; // IMP: 0x1742b0
- (void)setSubLabel:(id)arg1; // IMP: 0x1742bc
- (id)timeLabel; // IMP: 0x1742e8
- (void)setTimeLabel:(id)arg1; // IMP: 0x1742f4
- (id)badgeLabel; // IMP: 0x174320
- (void)setBadgeLabel:(id)arg1; // IMP: 0x17432c
- (NSInteger)appliedMat; // IMP: 0x174358
- (void)setAppliedMat:(NSInteger)arg1; // IMP: 0x174364
- (BOOL)appliedSeparate; // IMP: 0x174370
- (void)setAppliedSeparate:(BOOL)arg1; // IMP: 0x17437c
- (NSInteger)appliedFrostTone; // IMP: 0x174388
- (void)setAppliedFrostTone:(NSInteger)arg1; // IMP: 0x174394
- (NSInteger)appliedFrostBlurPct; // IMP: 0x1743a0
- (void)setAppliedFrostBlurPct:(NSInteger)arg1; // IMP: 0x1743ac
- (id /* block */)onLongPress; // IMP: 0x1743b8
- (void)setOnLongPress:(id /* block */)arg1; // IMP: 0x1743c4
@end

// Binary Class Addr: 0x882848 | Module: TKKS/Core | Size: 96 bytes
@interface TKKSRailFloatingView : UIView {
@public
    TKKSGlassCardView *_railGlass; // +0x8 (8B)
    UIView *_previewCard; // +0x10 (8B)
    NSInteger _scrubIndex; // +0x18 (8B)
    BOOL _scrubbing; // +0x20 (1B)
    CGPoint _touchStartPoint; // +0x28 (16B)
    BOOL _previewShown; // +0x38 (1B)
    NSInteger _previewIndex; // +0x40 (8B)
    NSMutableArray *_buttonViews; // +0x48 (8B)
    BOOL _bottomMode; // +0x50 (1B)
    BOOL _railOnLeft; // +0x51 (1B)
    TKKSRailGroupCardView *_owner; // +0x58 (8B)
}
@property (nonatomic, weak) TKKSRailGroupCardView *owner;
@property (nonatomic) BOOL bottomMode;
@property (nonatomic) BOOL railOnLeft;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x1748d0
- (CGSize)railSizeForCount:(NSUInteger)arg1 windowSize:(CGSize)arg2; // IMP: 0x174990
- (void)layoutInHost:(id)arg1 animated:(BOOL)arg2; // IMP: 0x174a14
- (void)reloadRail; // IMP: 0x174dcc
- (void)applySelectedAppearanceToButton:(id)arg1 selected:(BOOL)arg2 group:(id)arg3; // IMP: 0x174dd0
- (void)rebuildButtons; // IMP: 0x1750a0
- (void)updateButtonHighlight; // IMP: 0x1754e8
- (NSInteger)indexAtPoint:(CGPoint)arg1; // IMP: 0x175700
- (void)touchesBegan:(id)arg1 withEvent:(id)arg2; // IMP: 0x1757bc
- (void)touchesMoved:(id)arg1 withEvent:(id)arg2; // IMP: 0x175850
- (void)touchesEnded:(id)arg1 withEvent:(id)arg2; // IMP: 0x1758dc
- (void)touchesCancelled:(id)arg1 withEvent:(id)arg2; // IMP: 0x175988
- (void)updateScrubWithTouch:(id)arg1; // IMP: 0x1759d0
- (void)showPreviewForIndex:(NSInteger)arg1; // IMP: 0x175a48
- (void)layoutPreviewIfNeeded; // IMP: 0x176590
- (void)hidePreview; // IMP: 0x1765cc
- (void)removeFromSuperview; // IMP: 0x176608
- (id)owner; // IMP: 0x176668
- (void)setOwner:(id)arg1; // IMP: 0x176684
- (BOOL)bottomMode; // IMP: 0x176694
- (void)setBottomMode:(BOOL)arg1; // IMP: 0x1766a0
- (BOOL)railOnLeft; // IMP: 0x1766ac
- (void)setRailOnLeft:(BOOL)arg1; // IMP: 0x1766b8
@end

// Binary Class Addr: 0x8828c0 | Module: TKKS/CardsAndHeaders | Size: 168 bytes
@interface TKKSUnifiedCardStackView : UIView {
@public
    BOOL _stackVisible; // +0x8 (1B)
    TKKSDailySkylightCardView *_hostedDailyCardView; // +0x10 (8B)
    id /* block */ _onPreferredHeightChanged; // +0x18 (8B)
    id /* block */ _onSelectChatItem; // +0x20 (8B)
    id /* block */ _onLongPressChatItem; // +0x28 (8B)
    id /* block */ _onSelectSkylightAvatar; // +0x30 (8B)
    id /* block */ _onSelectDailySkylightItem; // +0x38 (8B)
    id /* block */ _onRequestRefresh; // +0x40 (8B)
    id /* block */ _onOpenSettings; // +0x48 (8B)
    id /* block */ _onTapPickNamedImage; // +0x50 (8B)
    id /* block */ _onTapEditTitleSubtitle; // +0x58 (8B)
    id /* block */ _onTapEditQuote; // +0x60 (8B)
    id /* block */ _onTapEditCoupleName; // +0x68 (8B)
    id /* block */ _onTapEditCoupleInfo; // +0x70 (8B)
    id /* block */ _onTapEditCountdown; // +0x78 (8B)
    id /* block */ _onRequestBoardCardEditor; // +0x80 (8B)
    TKKSMessageStore *_lastStore; // +0x88 (8B)
    NSMutableDictionary *_slotsByInstanceId; // +0x90 (8B)
    NSArray *_orderedInstances; // +0x98 (8B)
    id _storeObserver; // +0xa0 (8B)
}
@property (nonatomic, weak) TKKSMessageStore *lastStore;
@property (nonatomic, strong) NSMutableDictionary *slotsByInstanceId;
@property (nonatomic, copy) NSArray *orderedInstances;
@property (nonatomic, weak) TKKSDailySkylightCardView *hostedDailyCardView;
@property (nonatomic, strong) id storeObserver;
@property (nonatomic) BOOL stackVisible;
@property (nonatomic, copy) id /* block */ onPreferredHeightChanged;
@property (nonatomic, copy) id /* block */ onSelectChatItem;
@property (nonatomic, copy) id /* block */ onLongPressChatItem;
@property (nonatomic, copy) id /* block */ onSelectSkylightAvatar;
@property (nonatomic, copy) id /* block */ onSelectDailySkylightItem;
@property (nonatomic, copy) id /* block */ onRequestRefresh;
@property (nonatomic, copy) id /* block */ onOpenSettings;
@property (nonatomic, copy) id /* block */ onTapPickNamedImage;
@property (nonatomic, copy) id /* block */ onTapEditTitleSubtitle;
@property (nonatomic, copy) id /* block */ onTapEditQuote;
@property (nonatomic, copy) id /* block */ onTapEditCoupleName;
@property (nonatomic, copy) id /* block */ onTapEditCoupleInfo;
@property (nonatomic, copy) id /* block */ onTapEditCountdown;
@property (nonatomic, copy) id /* block */ onRequestBoardCardEditor;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x1794e0
- (void)dealloc; // IMP: 0x17960c
- (void)presentInstanceCountdownEditor:(id)arg1; // IMP: 0x179674
- (void)presentInstanceCoupleEditor:(id)arg1; // IMP: 0x1797d0
- (void)presentInstancePiecesEditor:(id)arg1; // IMP: 0x179978
- (id)createSlotViewForInstance:(id)arg1; // IMP: 0x179b20
- (void)rebuildInstances; // IMP: 0x17a908
- (void)collapseOtherGroupCardsExcept:(id)arg1; // IMP: 0x17adfc
- (double)heightForView:(id)arg1 instance:(id)arg2; // IMP: 0x17aec4
- (double)preferredHeightForWidth:(double)arg1; // IMP: 0x17b050
- (void)layoutSubviews; // IMP: 0x17b158
- (void)updateWithStore:(id)arg1; // IMP: 0x17b318
- (void)reloadFromConfig; // IMP: 0x17b540
- (void)setStackVisibleOnScreen:(BOOL)arg1; // IMP: 0x17b6f4
- (id)hostedDailyCardView; // IMP: 0x17b840
- (void)setHostedDailyCardView:(id)arg1; // IMP: 0x17b85c
- (id /* block */)onPreferredHeightChanged; // IMP: 0x17b86c
- (void)setOnPreferredHeightChanged:(id /* block */)arg1; // IMP: 0x17b878
- (id /* block */)onSelectChatItem; // IMP: 0x17b884
- (void)setOnSelectChatItem:(id /* block */)arg1; // IMP: 0x17b890
- (id /* block */)onLongPressChatItem; // IMP: 0x17b89c
- (void)setOnLongPressChatItem:(id /* block */)arg1; // IMP: 0x17b8a8
- (id /* block */)onSelectSkylightAvatar; // IMP: 0x17b8b4
- (void)setOnSelectSkylightAvatar:(id /* block */)arg1; // IMP: 0x17b8c0
- (id /* block */)onSelectDailySkylightItem; // IMP: 0x17b8cc
- (void)setOnSelectDailySkylightItem:(id /* block */)arg1; // IMP: 0x17b8d8
- (id /* block */)onRequestRefresh; // IMP: 0x17b8e4
- (void)setOnRequestRefresh:(id /* block */)arg1; // IMP: 0x17b8f0
- (id /* block */)onOpenSettings; // IMP: 0x17b8fc
- (void)setOnOpenSettings:(id /* block */)arg1; // IMP: 0x17b908
- (id /* block */)onTapPickNamedImage; // IMP: 0x17b914
- (void)setOnTapPickNamedImage:(id /* block */)arg1; // IMP: 0x17b920
- (id /* block */)onTapEditTitleSubtitle; // IMP: 0x17b92c
- (void)setOnTapEditTitleSubtitle:(id /* block */)arg1; // IMP: 0x17b938
- (id /* block */)onTapEditQuote; // IMP: 0x17b944
- (void)setOnTapEditQuote:(id /* block */)arg1; // IMP: 0x17b950
- (id /* block */)onTapEditCoupleName; // IMP: 0x17b95c
- (void)setOnTapEditCoupleName:(id /* block */)arg1; // IMP: 0x17b968
- (id /* block */)onTapEditCoupleInfo; // IMP: 0x17b974
- (void)setOnTapEditCoupleInfo:(id /* block */)arg1; // IMP: 0x17b980
- (id /* block */)onTapEditCountdown; // IMP: 0x17b98c
- (void)setOnTapEditCountdown:(id /* block */)arg1; // IMP: 0x17b998
- (id /* block */)onRequestBoardCardEditor; // IMP: 0x17b9a4
- (void)setOnRequestBoardCardEditor:(id /* block */)arg1; // IMP: 0x17b9b0
- (id)lastStore; // IMP: 0x17b9bc
- (void)setLastStore:(id)arg1; // IMP: 0x17b9d8
- (id)slotsByInstanceId; // IMP: 0x17b9e8
- (void)setSlotsByInstanceId:(id)arg1; // IMP: 0x17b9f4
- (id)orderedInstances; // IMP: 0x17ba20
- (void)setOrderedInstances:(id)arg1; // IMP: 0x17ba2c
- (id)storeObserver; // IMP: 0x17ba38
- (void)setStoreObserver:(id)arg1; // IMP: 0x17ba44
- (BOOL)stackVisible; // IMP: 0x17ba70
- (void)setStackVisible:(BOOL)arg1; // IMP: 0x17ba7c
@end

// Binary Class Addr: 0x8828e8 | Module: TKKS/CardsAndHeaders | Size: 128 bytes
@interface TKKSCardWebSlotView : UIView <WKScriptMessageHandler, WKNavigationDelegate> {
@public
    BOOL _isPrimaryInstance; // +0x8 (1B)
    BOOL _glassMode; // +0x9 (1B)
    BOOL _needsGyro; // +0xa (1B)
    BOOL _visibleOnScreen; // +0xb (1B)
    BOOL _webReady; // +0xc (1B)
    BOOL _hibernated; // +0xd (1B)
    BOOL _hasExplicitCardHeight; // +0xe (1B)
    BOOL _hasWaitingPayload; // +0xf (1B)
    NSString *_instanceId; // +0x10 (8B)
    NSString *_cardId; // +0x18 (8B)
    double _preferredHeight; // +0x20 (8B)
    id /* block */ _onPreferredHeightChanged; // +0x28 (8B)
    id /* block */ _onOpenChatItem; // +0x30 (8B)
    id /* block */ _onOpenDailyItem; // +0x38 (8B)
    id /* block */ _onRequestRefresh; // +0x40 (8B)
    TKKSGlassCardView *_glassBackdrop; // +0x48 (8B)
    WKWebView *_webView; // +0x50 (8B)
    UIImageView *_snapshotView; // +0x58 (8B)
    id _busObserver; // +0x60 (8B)
    NSDictionary *_displayedDailyTargets; // +0x68 (8B)
    NSDictionary *_pendingDailyTargets; // +0x70 (8B)
    NSUInteger _dailyDelivery; // +0x78 (8B)
}
@property (nonatomic, copy) NSString *instanceId;
@property (nonatomic, copy) NSString *cardId;
@property (nonatomic) BOOL isPrimaryInstance;
@property (nonatomic) double preferredHeight;
@property (nonatomic) BOOL glassMode;
@property (nonatomic) BOOL needsGyro;
@property (nonatomic) BOOL visibleOnScreen;
@property (nonatomic) BOOL webReady;
@property (nonatomic) BOOL hibernated;
@property (nonatomic) BOOL hasExplicitCardHeight;
@property (nonatomic, strong) TKKSGlassCardView *glassBackdrop;
@property (nonatomic, strong) WKWebView *webView;
@property (nonatomic, strong) UIImageView *snapshotView;
@property (nonatomic, strong) id busObserver;
@property (nonatomic, copy) NSDictionary *displayedDailyTargets;
@property (nonatomic, copy) NSDictionary *pendingDailyTargets;
@property (nonatomic) NSUInteger dailyDelivery;
@property (nonatomic) BOOL hasWaitingPayload;
@property (nonatomic, copy) id /* block */ onPreferredHeightChanged;
@property (nonatomic, copy) id /* block */ onOpenChatItem;
@property (nonatomic, copy) id /* block */ onOpenDailyItem;
@property (nonatomic, copy) id /* block */ onRequestRefresh;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithInstanceId:(id)arg1 cardId:(id)arg2 isPrimaryInstance:(BOOL)arg3 initialHeight:(double)arg4 glassMode:(BOOL)arg5; // IMP: 0x0fce84
- (void)dealloc; // IMP: 0x0fd1b4
- (void)teardown; // IMP: 0x0fd1ec
- (id)bootstrapJavaScript; // IMP: 0x0fd318
- (void)mountWebViewIfNeeded; // IMP: 0x0fd4f0
- (void)hibernateToSnapshot; // IMP: 0x0fd9cc
- (void)setSlotVisibleOnScreen:(BOOL)arg1; // IMP: 0x0fdaa8
- (void)applyGlassMode:(BOOL)arg1; // IMP: 0x0fdb4c
- (void)layoutSubviews; // IMP: 0x0fdb90
- (void)pushLatestDataFromBus; // IMP: 0x0fdbf0
- (void)finishDailyDelivery:(BOOL)arg1; // IMP: 0x0fddd8
- (void)deliverGyroGamma:(double)arg1 beta:(double)arg2; // IMP: 0x0fde3c
- (void)webView:(id)arg1 didFinishNavigation:(id)arg2; // IMP: 0x0fdebc
- (void)webViewWebContentProcessDidTerminate:(id)arg1; // IMP: 0x0fdf28
- (void)userContentController:(id)arg1 didReceiveScriptMessage:(id)arg2; // IMP: 0x0fdfa0
- (id)instanceId; // IMP: 0x0feee8
- (void)setInstanceId:(id)arg1; // IMP: 0x0feef4
- (id)cardId; // IMP: 0x0fef00
- (void)setCardId:(id)arg1; // IMP: 0x0fef0c
- (double)preferredHeight; // IMP: 0x0fef18
- (void)setPreferredHeight:(double)arg1; // IMP: 0x0fef24
- (id /* block */)onPreferredHeightChanged; // IMP: 0x0fef30
- (void)setOnPreferredHeightChanged:(id /* block */)arg1; // IMP: 0x0fef3c
- (id /* block */)onOpenChatItem; // IMP: 0x0fef48
- (void)setOnOpenChatItem:(id /* block */)arg1; // IMP: 0x0fef54
- (id /* block */)onOpenDailyItem; // IMP: 0x0fef60
- (void)setOnOpenDailyItem:(id /* block */)arg1; // IMP: 0x0fef6c
- (id /* block */)onRequestRefresh; // IMP: 0x0fef78
- (void)setOnRequestRefresh:(id /* block */)arg1; // IMP: 0x0fef84
- (BOOL)isPrimaryInstance; // IMP: 0x0fef90
- (void)setIsPrimaryInstance:(BOOL)arg1; // IMP: 0x0fef9c
- (BOOL)glassMode; // IMP: 0x0fefa8
- (void)setGlassMode:(BOOL)arg1; // IMP: 0x0fefb4
- (BOOL)needsGyro; // IMP: 0x0fefc0
- (void)setNeedsGyro:(BOOL)arg1; // IMP: 0x0fefcc
- (BOOL)visibleOnScreen; // IMP: 0x0fefd8
- (void)setVisibleOnScreen:(BOOL)arg1; // IMP: 0x0fefe4
- (BOOL)webReady; // IMP: 0x0feff0
- (void)setWebReady:(BOOL)arg1; // IMP: 0x0feffc
- (BOOL)hibernated; // IMP: 0x0ff008
- (void)setHibernated:(BOOL)arg1; // IMP: 0x0ff014
- (BOOL)hasExplicitCardHeight; // IMP: 0x0ff020
- (void)setHasExplicitCardHeight:(BOOL)arg1; // IMP: 0x0ff02c
- (id)glassBackdrop; // IMP: 0x0ff038
- (void)setGlassBackdrop:(id)arg1; // IMP: 0x0ff044
- (id)webView; // IMP: 0x0ff070
- (void)setWebView:(id)arg1; // IMP: 0x0ff07c
- (id)snapshotView; // IMP: 0x0ff0a8
- (void)setSnapshotView:(id)arg1; // IMP: 0x0ff0b4
- (id)busObserver; // IMP: 0x0ff0e0
- (void)setBusObserver:(id)arg1; // IMP: 0x0ff0ec
- (id)displayedDailyTargets; // IMP: 0x0ff118
- (void)setDisplayedDailyTargets:(id)arg1; // IMP: 0x0ff124
- (id)pendingDailyTargets; // IMP: 0x0ff130
- (void)setPendingDailyTargets:(id)arg1; // IMP: 0x0ff13c
- (NSUInteger)dailyDelivery; // IMP: 0x0ff148
- (void)setDailyDelivery:(NSUInteger)arg1; // IMP: 0x0ff154
- (BOOL)hasWaitingPayload; // IMP: 0x0ff160
- (void)setHasWaitingPayload:(BOOL)arg1; // IMP: 0x0ff16c
@end

// Binary Class Addr: 0x882910 | Module: TKKS/CardsAndHeaders | Size: 152 bytes
@interface TKKSDailySkylightCardView : UIView <UICollectionViewDataSource, UICollectionViewDelegate> {
@public
    BOOL _collapsed; // +0x8 (1B)
    BOOL _hasNativeHosted; // +0x9 (1B)
    UIView *_nativeHostView; // +0x10 (8B)
    UIView *_hostedNativeView; // +0x18 (8B)
    double _nativeContentHeight; // +0x20 (8B)
    id /* block */ _onTapDailyItem; // +0x28 (8B)
    id /* block */ _onRefreshRequested; // +0x30 (8B)
    id /* block */ _onLayoutHeightChanged; // +0x38 (8B)
    TKKSGlassCardView *_glassCard; // +0x40 (8B)
    UIControl *_headerHitArea; // +0x48 (8B)
    UIView *_liveDot; // +0x50 (8B)
    UILabel *_titleLabel; // +0x58 (8B)
    UILabel *_countPill; // +0x60 (8B)
    UIButton *_refreshBtn; // +0x68 (8B)
    UIButton *_collapseBtn; // +0x70 (8B)
    UICollectionView *_fallbackCollectionView; // +0x78 (8B)
    NSArray *_items; // +0x80 (8B)
    NSString *_appliedItemsSignature; // +0x88 (8B)
    NSInteger _hostedNativeCount; // +0x90 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *glassCard;
@property (nonatomic, strong) UIControl *headerHitArea;
@property (nonatomic, strong) UIView *liveDot;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *countPill;
@property (nonatomic, strong) UIButton *refreshBtn;
@property (nonatomic, strong) UIButton *collapseBtn;
@property (nonatomic, strong) UIView *nativeHostView;
@property (nonatomic, strong) UICollectionView *fallbackCollectionView;
@property (nonatomic, copy) NSArray *items;
@property (nonatomic, copy) NSString *appliedItemsSignature;
@property (nonatomic) BOOL hasNativeHosted;
@property (nonatomic) NSInteger hostedNativeCount;
@property (nonatomic, weak) UIView *hostedNativeView;
@property (nonatomic) double nativeContentHeight;
@property (nonatomic) BOOL collapsed;
@property (nonatomic, copy) id /* block */ onTapDailyItem;
@property (nonatomic, copy) id /* block */ onRefreshRequested;
@property (nonatomic, copy) id /* block */ onLayoutHeightChanged;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x134cc8
- (void)setupUI; // IMP: 0x134d58
- (double)preferredHeight; // IMP: 0x135280
- (void)handleHeaderTap; // IMP: 0x1352ec
- (void)handleCollapseTap; // IMP: 0x135308
- (void)handleRefreshTap; // IMP: 0x1353b4
- (void)applyAppearance; // IMP: 0x1354bc
- (void)reloadFromConfig; // IMP: 0x135754
- (void)updateHostedStateWithItemCount:(NSInteger)arg1 hasNativeView:(BOOL)arg2; // IMP: 0x135788
- (void)updateWithItems:(id)arg1; // IMP: 0x13589c
- (void)layoutSubviews; // IMP: 0x135a10
- (NSInteger)collectionView:(id)arg1 numberOfItemsInSection:(NSInteger)arg2; // IMP: 0x135c6c
- (id)collectionView:(id)arg1 cellForItemAtIndexPath:(id)arg2; // IMP: 0x135c98
- (void)collectionView:(id)arg1 didSelectItemAtIndexPath:(id)arg2; // IMP: 0x135d0c
- (id)nativeHostView; // IMP: 0x135d9c
- (void)setNativeHostView:(id)arg1; // IMP: 0x135da8
- (id)hostedNativeView; // IMP: 0x135dd4
- (void)setHostedNativeView:(id)arg1; // IMP: 0x135df0
- (double)nativeContentHeight; // IMP: 0x135e00
- (void)setNativeContentHeight:(double)arg1; // IMP: 0x135e0c
- (BOOL)collapsed; // IMP: 0x135e18
- (void)setCollapsed:(BOOL)arg1; // IMP: 0x135e24
- (id /* block */)onTapDailyItem; // IMP: 0x135e30
- (void)setOnTapDailyItem:(id /* block */)arg1; // IMP: 0x135e3c
- (id /* block */)onRefreshRequested; // IMP: 0x135e48
- (void)setOnRefreshRequested:(id /* block */)arg1; // IMP: 0x135e54
- (id /* block */)onLayoutHeightChanged; // IMP: 0x135e60
- (void)setOnLayoutHeightChanged:(id /* block */)arg1; // IMP: 0x135e6c
- (id)glassCard; // IMP: 0x135e78
- (void)setGlassCard:(id)arg1; // IMP: 0x135e84
- (id)headerHitArea; // IMP: 0x135eb0
- (void)setHeaderHitArea:(id)arg1; // IMP: 0x135ebc
- (id)liveDot; // IMP: 0x135ee8
- (void)setLiveDot:(id)arg1; // IMP: 0x135ef4
- (id)titleLabel; // IMP: 0x135f20
- (void)setTitleLabel:(id)arg1; // IMP: 0x135f2c
- (id)countPill; // IMP: 0x135f58
- (void)setCountPill:(id)arg1; // IMP: 0x135f64
- (id)refreshBtn; // IMP: 0x135f90
- (void)setRefreshBtn:(id)arg1; // IMP: 0x135f9c
- (id)collapseBtn; // IMP: 0x135fc8
- (void)setCollapseBtn:(id)arg1; // IMP: 0x135fd4
- (id)fallbackCollectionView; // IMP: 0x136000
- (void)setFallbackCollectionView:(id)arg1; // IMP: 0x13600c
- (id)items; // IMP: 0x136038
- (void)setItems:(id)arg1; // IMP: 0x136044
- (id)appliedItemsSignature; // IMP: 0x136050
- (void)setAppliedItemsSignature:(id)arg1; // IMP: 0x13605c
- (BOOL)hasNativeHosted; // IMP: 0x136068
- (void)setHasNativeHosted:(BOOL)arg1; // IMP: 0x136074
- (NSInteger)hostedNativeCount; // IMP: 0x136080
- (void)setHostedNativeCount:(NSInteger)arg1; // IMP: 0x13608c
@end

// Binary Class Addr: 0x882938 | Module: TKKS/Core | Size: 136 bytes
@interface TKKSPiecesHeaderView : UIView <UICollectionViewDataSource, UICollectionViewDelegateFlowLayout> {
@public
    NSString *_cardInstanceId; // +0x8 (8B)
    NSDictionary *_instanceConfig; // +0x10 (8B)
    id /* block */ _onTapEditTitleSubtitle; // +0x18 (8B)
    id /* block */ _onTapEditQuote; // +0x20 (8B)
    id /* block */ _onTapPhotos; // +0x28 (8B)
    UIView *_leftTextContainer; // +0x30 (8B)
    UILabel *_dateLabel; // +0x38 (8B)
    UILabel *_titleLabel; // +0x40 (8B)
    UILabel *_subtitleLabel; // +0x48 (8B)
    UIView *_quoteContainer; // +0x50 (8B)
    UIView *_quoteAccentBar; // +0x58 (8B)
    UILabel *_quoteENLabel; // +0x60 (8B)
    UILabel *_quoteZHLabel; // +0x68 (8B)
    UIView *_quoteBottomLine; // +0x70 (8B)
    UICollectionView *_collectionView; // +0x78 (8B)
    NSArray *_photos; // +0x80 (8B)
}
@property (nonatomic, strong) UIView *leftTextContainer;
@property (nonatomic, strong) UILabel *dateLabel;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subtitleLabel;
@property (nonatomic, strong) UIView *quoteContainer;
@property (nonatomic, strong) UIView *quoteAccentBar;
@property (nonatomic, strong) UILabel *quoteENLabel;
@property (nonatomic, strong) UILabel *quoteZHLabel;
@property (nonatomic, strong) UIView *quoteBottomLine;
@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, copy) NSArray *photos;
@property (nonatomic, copy) NSString *cardInstanceId;
@property (nonatomic, copy) NSDictionary *instanceConfig;
@property (nonatomic, copy) id /* block */ onTapEditTitleSubtitle;
@property (nonatomic, copy) id /* block */ onTapEditQuote;
@property (nonatomic, copy) id /* block */ onTapPhotos;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x161098
- (void)setupUI; // IMP: 0x1610dc
- (void)handleLeftTextTap; // IMP: 0x161544
- (void)handleQuoteTap; // IMP: 0x161590
- (void)reloadFromConfig; // IMP: 0x1615dc
- (void)layoutSubviews; // IMP: 0x161ad8
- (NSInteger)collectionView:(id)arg1 numberOfItemsInSection:(NSInteger)arg2; // IMP: 0x161c50
- (id)collectionView:(id)arg1 cellForItemAtIndexPath:(id)arg2; // IMP: 0x161ca8
- (CGSize)collectionView:(id)arg1 layout:(id)arg2 sizeForItemAtIndexPath:(id)arg3; // IMP: 0x161d84
- (void)handleLongPressPhotos:(id)arg1; // IMP: 0x161dfc
- (void)collectionView:(id)arg1 didSelectItemAtIndexPath:(id)arg2; // IMP: 0x162188
- (id)cardInstanceId; // IMP: 0x1621d4
- (void)setCardInstanceId:(id)arg1; // IMP: 0x1621e0
- (id)instanceConfig; // IMP: 0x1621ec
- (void)setInstanceConfig:(id)arg1; // IMP: 0x1621f8
- (id /* block */)onTapEditTitleSubtitle; // IMP: 0x162204
- (void)setOnTapEditTitleSubtitle:(id /* block */)arg1; // IMP: 0x162210
- (id /* block */)onTapEditQuote; // IMP: 0x16221c
- (void)setOnTapEditQuote:(id /* block */)arg1; // IMP: 0x162228
- (id /* block */)onTapPhotos; // IMP: 0x162234
- (void)setOnTapPhotos:(id /* block */)arg1; // IMP: 0x162240
- (id)leftTextContainer; // IMP: 0x16224c
- (void)setLeftTextContainer:(id)arg1; // IMP: 0x162258
- (id)dateLabel; // IMP: 0x162284
- (void)setDateLabel:(id)arg1; // IMP: 0x162290
- (id)titleLabel; // IMP: 0x1622bc
- (void)setTitleLabel:(id)arg1; // IMP: 0x1622c8
- (id)subtitleLabel; // IMP: 0x1622f4
- (void)setSubtitleLabel:(id)arg1; // IMP: 0x162300
- (id)quoteContainer; // IMP: 0x16232c
- (void)setQuoteContainer:(id)arg1; // IMP: 0x162338
- (id)quoteAccentBar; // IMP: 0x162364
- (void)setQuoteAccentBar:(id)arg1; // IMP: 0x162370
- (id)quoteENLabel; // IMP: 0x16239c
- (void)setQuoteENLabel:(id)arg1; // IMP: 0x1623a8
- (id)quoteZHLabel; // IMP: 0x1623d4
- (void)setQuoteZHLabel:(id)arg1; // IMP: 0x1623e0
- (id)quoteBottomLine; // IMP: 0x16240c
- (void)setQuoteBottomLine:(id)arg1; // IMP: 0x162418
- (id)collectionView; // IMP: 0x162444
- (void)setCollectionView:(id)arg1; // IMP: 0x162450
- (id)photos; // IMP: 0x16247c
- (void)setPhotos:(id)arg1; // IMP: 0x162488
@end

// Binary Class Addr: 0x882960 | Module: TKKS/ChatAndMessage | Size: 888 bytes
@interface TKKSBubbleWallView : UIView {
@public
    void *_bodies; // +0x8 (720B)
    BOOL _bodiesInitialized; // +0x2d8 (1B)
    double _lastLayoutWidth; // +0x2e0 (8B)
    double _lastLayoutHeight; // +0x2e8 (8B)
    double _smoothGx; // +0x2f0 (8B)
    double _smoothGy; // +0x2f8 (8B)
    double _lastSettledGx; // +0x300 (8B)
    double _lastSettledGy; // +0x308 (8B)
    double _lastStepTime; // +0x310 (8B)
    double _lastHapticTime; // +0x318 (8B)
    BOOL _isRestingLowRate; // +0x320 (1B)
    BOOL _hostScreenActive; // +0x321 (1B)
    BOOL _appForegroundActive; // +0x322 (1B)
    BOOL _physicsEnabled; // +0x323 (1B)
    NSString *_cardInstanceId; // +0x328 (8B)
    id /* block */ _onTapBubbleItem; // +0x330 (8B)
    id /* block */ _onLongPressBubbleIndex; // +0x338 (8B)
    NSMutableArray *_containers; // +0x340 (8B)
    NSMutableArray *_avatarViews; // +0x348 (8B)
    NSArray *_items; // +0x350 (8B)
    NSString *_appliedSignature; // +0x358 (8B)
    CMMotionManager *_motionManager; // +0x360 (8B)
    CADisplayLink *_displayLink; // +0x368 (8B)
    UIImpactFeedbackGenerator *_impactGen; // +0x370 (8B)
}
@property (nonatomic, strong) NSMutableArray *containers;
@property (nonatomic, strong) NSMutableArray *avatarViews;
@property (nonatomic, copy) NSArray *items;
@property (nonatomic, copy) NSString *appliedSignature;
@property (nonatomic, strong) CMMotionManager *motionManager;
@property (nonatomic, strong) CADisplayLink *displayLink;
@property (nonatomic, strong) UIImpactFeedbackGenerator *impactGen;
@property (nonatomic) BOOL hostScreenActive;
@property (nonatomic) BOOL appForegroundActive;
@property (nonatomic) BOOL physicsEnabled;
@property (nonatomic, copy) NSString *cardInstanceId;
@property (nonatomic, copy) id /* block */ onTapBubbleItem;
@property (nonatomic, copy) id /* block */ onLongPressBubbleIndex;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x11c870
- (void)dealloc; // IMP: 0x11c988
- (void)registerAppLifecycleObservers; // IMP: 0x11c9dc
- (void)handleAppDidBecomeActive; // IMP: 0x11ca44
- (void)handleAppWillResignActive; // IMP: 0x11ca58
- (void)setupBubbles; // IMP: 0x11ca68
- (void)handleTap:(id)arg1; // IMP: 0x11cdd4
- (void)handleLongPress:(id)arg1; // IMP: 0x11cf94
- (void)updateWithAvatars:(id)arg1; // IMP: 0x11d00c
- (void)computeStaticCentersForWidth:(double)arg1 height:(double)arg2 outCenters:(CGPoint *)arg3; // IMP: 0x11d400
- (void)applyStaticLayoutAnimated:(BOOL)arg1; // IMP: 0x11d4f0
- (void)layoutSubviews; // IMP: 0x11d608
- (void)didMoveToWindow; // IMP: 0x11d788
- (void)setHidden:(BOOL)arg1; // IMP: 0x11d7bc
- (void)setMotionActive:(BOOL)arg1; // IMP: 0x11d808
- (void)reloadPhysicsConfig; // IMP: 0x11d818
- (BOOL)shouldRunPhysics; // IMP: 0x11d8ac
- (void)syncMotionLoopState; // IMP: 0x11d944
- (void)setDisplayLinkHighRate:(BOOL)arg1; // IMP: 0x11d97c
- (void)startPhysicsLoop; // IMP: 0x11da20
- (void)stopPhysicsLoop; // IMP: 0x11db48
- (void)stepPhysics:(id)arg1; // IMP: 0x11dba4
- (id)cardInstanceId; // IMP: 0x11e4f0
- (void)setCardInstanceId:(id)arg1; // IMP: 0x11e4fc
- (id /* block */)onTapBubbleItem; // IMP: 0x11e508
- (void)setOnTapBubbleItem:(id /* block */)arg1; // IMP: 0x11e514
- (id /* block */)onLongPressBubbleIndex; // IMP: 0x11e520
- (void)setOnLongPressBubbleIndex:(id /* block */)arg1; // IMP: 0x11e52c
- (id)containers; // IMP: 0x11e538
- (void)setContainers:(id)arg1; // IMP: 0x11e544
- (id)avatarViews; // IMP: 0x11e570
- (void)setAvatarViews:(id)arg1; // IMP: 0x11e57c
- (id)items; // IMP: 0x11e5a8
- (void)setItems:(id)arg1; // IMP: 0x11e5b4
- (id)appliedSignature; // IMP: 0x11e5c0
- (void)setAppliedSignature:(id)arg1; // IMP: 0x11e5cc
- (id)motionManager; // IMP: 0x11e5d8
- (void)setMotionManager:(id)arg1; // IMP: 0x11e5e4
- (id)displayLink; // IMP: 0x11e610
- (void)setDisplayLink:(id)arg1; // IMP: 0x11e61c
- (id)impactGen; // IMP: 0x11e648
- (void)setImpactGen:(id)arg1; // IMP: 0x11e654
- (BOOL)hostScreenActive; // IMP: 0x11e680
- (void)setHostScreenActive:(BOOL)arg1; // IMP: 0x11e68c
- (BOOL)appForegroundActive; // IMP: 0x11e698
- (void)setAppForegroundActive:(BOOL)arg1; // IMP: 0x11e6a4
- (BOOL)physicsEnabled; // IMP: 0x11e6b0
- (void)setPhysicsEnabled:(BOOL)arg1; // IMP: 0x11e6bc
@end

// Binary Class Addr: 0x882988 | Module: TKKS/CardsAndHeaders | Size: 584 bytes
@interface TKKSCoupleCardView : UIView {
@public
    BOOL _timeShowRemainingMode; // +0x8 (1B)
    BOOL _visibleOnScreen; // +0x9 (1B)
    NSString *_cardInstanceId; // +0x10 (8B)
    NSDictionary *_instanceConfig; // +0x18 (8B)
    id /* block */ _onTapCoupleAvatar; // +0x20 (8B)
    id /* block */ _onTapCoupleName; // +0x28 (8B)
    id /* block */ _onTapCoupleInfo; // +0x30 (8B)
    id /* block */ _onRequestEditor; // +0x38 (8B)
    TKKSGlassCardView *_coupleCard; // +0x40 (8B)
    UIView *_bondContainer; // +0x48 (8B)
    UIView *_timeContainer; // +0x50 (8B)
    UIView *_fortuneContainer; // +0x58 (8B)
    UIView *_moodContainer; // +0x60 (8B)
    UIView *_habitContainer; // +0x68 (8B)
    UIView *_clockContainer; // +0x70 (8B)
    UIView *_leftRingHost; // +0x78 (8B)
    CAGradientLayer *_leftRingGrad; // +0x80 (8B)
    UIView *_rightRingHost; // +0x88 (8B)
    CAGradientLayer *_rightRingGrad; // +0x90 (8B)
    UIImageView *_leftAvatar; // +0x98 (8B)
    UIImageView *_rightAvatar; // +0xa0 (8B)
    UILabel *_leftNameLabel; // +0xa8 (8B)
    UILabel *_rightNameLabel; // +0xb0 (8B)
    UIButton *_bondTagButton; // +0xb8 (8B)
    UIView *_centerTapArea; // +0xc0 (8B)
    UILabel *_daysLabel; // +0xc8 (8B)
    UILabel *_startDateLabel; // +0xd0 (8B)
    UILabel *_timeEyebrowLabel; // +0xd8 (8B)
    UILabel *_timeBigLabel; // +0xe0 (8B)
    UILabel *_timeSubLabel; // +0xe8 (8B)
    UIView *_timeDivider; // +0xf0 (8B)
    NSMutableArray *_barNameLabels; // +0xf8 (8B)
    NSMutableArray *_barPctLabels; // +0x100 (8B)
    NSMutableArray *_barTracks; // +0x108 (8B)
    NSMutableArray *_barFillLayers; // +0x110 (8B)
    double _dayProgressVal; // +0x118 (8B)
    double _weekProgressVal; // +0x120 (8B)
    double _yearProgressVal; // +0x128 (8B)
    UILabel *_stubMonthLabel; // +0x130 (8B)
    UILabel *_stubDayLabel; // +0x138 (8B)
    UILabel *_stubWeekdayLabel; // +0x140 (8B)
    CAShapeLayer *_stubDashLayer; // +0x148 (8B)
    UILabel *_fortuneYiPill; // +0x150 (8B)
    UILabel *_fortuneHintLabel; // +0x158 (8B)
    UILabel *_fortuneZhLabel; // +0x160 (8B)
    UILabel *_fortuneEnLabel; // +0x168 (8B)
    NSUInteger _fortuneIndex; // +0x170 (8B)
    CAGradientLayer *_moodGlowLayer; // +0x178 (8B)
    UILabel *_moodEmojiTile; // +0x180 (8B)
    UILabel *_moodTitleLabel; // +0x188 (8B)
    UILabel *_moodSubLabel; // +0x190 (8B)
    NSMutableArray *_eqBars; // +0x198 (8B)
    NSMutableArray *_moodButtons; // +0x1a0 (8B)
    UIView *_habitHeaderTapArea; // +0x1a8 (8B)
    UILabel *_habitEmojiTile; // +0x1b0 (8B)
    UILabel *_habitNameLabel; // +0x1b8 (8B)
    UILabel *_habitStreakLabel; // +0x1c0 (8B)
    UIButton *_habitCheckButton; // +0x1c8 (8B)
    UILabel *_habitStartAxisLabel; // +0x1d0 (8B)
    UILabel *_habitEndAxisLabel; // +0x1d8 (8B)
    NSMutableArray *_habitDotViews; // +0x1e0 (8B)
    UIView *_hourTile; // +0x1e8 (8B)
    UIView *_hourSplit; // +0x1f0 (8B)
    UILabel *_hourLabel; // +0x1f8 (8B)
    UILabel *_colonLabel; // +0x200 (8B)
    UIView *_minTile; // +0x208 (8B)
    UIView *_minSplit; // +0x210 (8B)
    UILabel *_minLabel; // +0x218 (8B)
    UILabel *_greetLabel; // +0x220 (8B)
    UILabel *_clockDateLabel; // +0x228 (8B)
    UIButton *_quickNoteButton; // +0x230 (8B)
    NSTimer *_liveTimer; // +0x238 (8B)
    NSInteger _activeStyle; // +0x240 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *coupleCard;
@property (nonatomic, strong) UIView *bondContainer;
@property (nonatomic, strong) UIView *timeContainer;
@property (nonatomic, strong) UIView *fortuneContainer;
@property (nonatomic, strong) UIView *moodContainer;
@property (nonatomic, strong) UIView *habitContainer;
@property (nonatomic, strong) UIView *clockContainer;
@property (nonatomic, strong) UIView *leftRingHost;
@property (nonatomic, strong) CAGradientLayer *leftRingGrad;
@property (nonatomic, strong) UIView *rightRingHost;
@property (nonatomic, strong) CAGradientLayer *rightRingGrad;
@property (nonatomic, strong) UIImageView *leftAvatar;
@property (nonatomic, strong) UIImageView *rightAvatar;
@property (nonatomic, strong) UILabel *leftNameLabel;
@property (nonatomic, strong) UILabel *rightNameLabel;
@property (nonatomic, strong) UIButton *bondTagButton;
@property (nonatomic, strong) UIView *centerTapArea;
@property (nonatomic, strong) UILabel *daysLabel;
@property (nonatomic, strong) UILabel *startDateLabel;
@property (nonatomic, strong) UILabel *timeEyebrowLabel;
@property (nonatomic, strong) UILabel *timeBigLabel;
@property (nonatomic, strong) UILabel *timeSubLabel;
@property (nonatomic, strong) UIView *timeDivider;
@property (nonatomic, strong) NSMutableArray *barNameLabels;
@property (nonatomic, strong) NSMutableArray *barPctLabels;
@property (nonatomic, strong) NSMutableArray *barTracks;
@property (nonatomic, strong) NSMutableArray *barFillLayers;
@property (nonatomic) BOOL timeShowRemainingMode;
@property (nonatomic) double dayProgressVal;
@property (nonatomic) double weekProgressVal;
@property (nonatomic) double yearProgressVal;
@property (nonatomic, strong) UILabel *stubMonthLabel;
@property (nonatomic, strong) UILabel *stubDayLabel;
@property (nonatomic, strong) UILabel *stubWeekdayLabel;
@property (nonatomic, strong) CAShapeLayer *stubDashLayer;
@property (nonatomic, strong) UILabel *fortuneYiPill;
@property (nonatomic, strong) UILabel *fortuneHintLabel;
@property (nonatomic, strong) UILabel *fortuneZhLabel;
@property (nonatomic, strong) UILabel *fortuneEnLabel;
@property (nonatomic) NSUInteger fortuneIndex;
@property (nonatomic, strong) CAGradientLayer *moodGlowLayer;
@property (nonatomic, strong) UILabel *moodEmojiTile;
@property (nonatomic, strong) UILabel *moodTitleLabel;
@property (nonatomic, strong) UILabel *moodSubLabel;
@property (nonatomic, strong) NSMutableArray *eqBars;
@property (nonatomic, strong) NSMutableArray *moodButtons;
@property (nonatomic, strong) UIView *habitHeaderTapArea;
@property (nonatomic, strong) UILabel *habitEmojiTile;
@property (nonatomic, strong) UILabel *habitNameLabel;
@property (nonatomic, strong) UILabel *habitStreakLabel;
@property (nonatomic, strong) UIButton *habitCheckButton;
@property (nonatomic, strong) UILabel *habitStartAxisLabel;
@property (nonatomic, strong) UILabel *habitEndAxisLabel;
@property (nonatomic, strong) NSMutableArray *habitDotViews;
@property (nonatomic, strong) UIView *hourTile;
@property (nonatomic, strong) UIView *hourSplit;
@property (nonatomic, strong) UILabel *hourLabel;
@property (nonatomic, strong) UILabel *colonLabel;
@property (nonatomic, strong) UIView *minTile;
@property (nonatomic, strong) UIView *minSplit;
@property (nonatomic, strong) UILabel *minLabel;
@property (nonatomic, strong) UILabel *greetLabel;
@property (nonatomic, strong) UILabel *clockDateLabel;
@property (nonatomic, strong) UIButton *quickNoteButton;
@property (nonatomic, strong) NSTimer *liveTimer;
@property (nonatomic) BOOL visibleOnScreen;
@property (nonatomic) NSInteger activeStyle;
@property (nonatomic, copy) NSString *cardInstanceId;
@property (nonatomic, copy) NSDictionary *instanceConfig;
@property (nonatomic, copy) id /* block */ onTapCoupleAvatar;
@property (nonatomic, copy) id /* block */ onTapCoupleName;
@property (nonatomic, copy) id /* block */ onTapCoupleInfo;
@property (nonatomic, copy) id /* block */ onRequestEditor;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x12dcac
- (void)dealloc; // IMP: 0x12dda8
- (void)setupUI; // IMP: 0x12dde0
- (void)setupStyleABond; // IMP: 0x12de74
- (void)setupStyleBTimeCapsule; // IMP: 0x12e3a4
- (void)setupStyleCFortune; // IMP: 0x12e97c
- (void)setupStyleDMoodRadio; // IMP: 0x12edcc
- (void)setupStyleEHabit; // IMP: 0x12f15c
- (void)setupStyleFClock; // IMP: 0x12f4ec
- (id)makeClockTileWithLabel:(id *)arg1 split:(id *)arg2; // IMP: 0x12f810
- (id)makeAvatarWithTag:(NSInteger)arg1; // IMP: 0x12f9a4
- (id)makeNameLabelWithTag:(NSInteger)arg1; // IMP: 0x12faac
- (void)handleAvatarTap:(id)arg1; // IMP: 0x12fb4c
- (void)handleNameTap:(id)arg1; // IMP: 0x12fbc0
- (void)handleBondTagTap; // IMP: 0x12fc64
- (void)handleCoupleInfoTap; // IMP: 0x12fce8
- (void)handleToggleTimeMode; // IMP: 0x12fd34
- (void)handleNextFortune; // IMP: 0x12fda4
- (void)handleLongPressFortune:(id)arg1; // IMP: 0x12fe18
- (void)handlePickMoodButton:(id)arg1; // IMP: 0x12fe7c
- (void)handleTapHabitTitle; // IMP: 0x12fecc
- (void)handleToggleHabitCheckIn; // IMP: 0x12ff24
- (void)handleTapQuickNote; // IMP: 0x130020
- (void)didMoveToWindow; // IMP: 0x130078
- (void)setHidden:(BOOL)arg1; // IMP: 0x1300ac
- (void)setCardVisibleOnScreen:(BOOL)arg1; // IMP: 0x1300e0
- (void)syncLiveAnimationsAndTimer; // IMP: 0x1300f0
- (void)stopLiveAnimationsAndTimer; // IMP: 0x1303ac
- (void)startEqAnimations; // IMP: 0x130474
- (double)preferredHeight; // IMP: 0x13059c
- (void)reloadFromConfig; // IMP: 0x13060c
- (void)refreshBondValues; // IMP: 0x1307ec
- (void)refreshTimeCapsuleValues; // IMP: 0x130dec
- (void)refreshFortuneValues; // IMP: 0x131128
- (void)refreshMoodValues; // IMP: 0x1313d4
- (void)refreshHabitValues; // IMP: 0x1319f4
- (void)refreshClockValues; // IMP: 0x131ddc
- (void)layoutSubviews; // IMP: 0x132014
- (void)layoutStyleAInSize:(CGSize)arg1; // IMP: 0x132100
- (void)layoutStyleBInSize:(CGSize)arg1; // IMP: 0x13226c
- (void)layoutStyleCInSize:(CGSize)arg1; // IMP: 0x1324bc
- (void)layoutStyleDInSize:(CGSize)arg1; // IMP: 0x132640
- (void)layoutStyleEInSize:(CGSize)arg1; // IMP: 0x132844
- (void)layoutStyleFInSize:(CGSize)arg1; // IMP: 0x1329c0
- (id)cardInstanceId; // IMP: 0x132ae8
- (void)setCardInstanceId:(id)arg1; // IMP: 0x132af4
- (id)instanceConfig; // IMP: 0x132b00
- (void)setInstanceConfig:(id)arg1; // IMP: 0x132b0c
- (id /* block */)onTapCoupleAvatar; // IMP: 0x132b18
- (void)setOnTapCoupleAvatar:(id /* block */)arg1; // IMP: 0x132b24
- (id /* block */)onTapCoupleName; // IMP: 0x132b30
- (void)setOnTapCoupleName:(id /* block */)arg1; // IMP: 0x132b3c
- (id /* block */)onTapCoupleInfo; // IMP: 0x132b48
- (void)setOnTapCoupleInfo:(id /* block */)arg1; // IMP: 0x132b54
- (id /* block */)onRequestEditor; // IMP: 0x132b60
- (void)setOnRequestEditor:(id /* block */)arg1; // IMP: 0x132b6c
- (id)coupleCard; // IMP: 0x132b78
- (void)setCoupleCard:(id)arg1; // IMP: 0x132b84
- (id)bondContainer; // IMP: 0x132bb0
- (void)setBondContainer:(id)arg1; // IMP: 0x132bbc
- (id)timeContainer; // IMP: 0x132be8
- (void)setTimeContainer:(id)arg1; // IMP: 0x132bf4
- (id)fortuneContainer; // IMP: 0x132c20
- (void)setFortuneContainer:(id)arg1; // IMP: 0x132c2c
- (id)moodContainer; // IMP: 0x132c58
- (void)setMoodContainer:(id)arg1; // IMP: 0x132c64
- (id)habitContainer; // IMP: 0x132c90
- (void)setHabitContainer:(id)arg1; // IMP: 0x132c9c
- (id)clockContainer; // IMP: 0x132cc8
- (void)setClockContainer:(id)arg1; // IMP: 0x132cd4
- (id)leftRingHost; // IMP: 0x132d00
- (void)setLeftRingHost:(id)arg1; // IMP: 0x132d0c
- (id)leftRingGrad; // IMP: 0x132d38
- (void)setLeftRingGrad:(id)arg1; // IMP: 0x132d44
- (id)rightRingHost; // IMP: 0x132d70
- (void)setRightRingHost:(id)arg1; // IMP: 0x132d7c
- (id)rightRingGrad; // IMP: 0x132da8
- (void)setRightRingGrad:(id)arg1; // IMP: 0x132db4
- (id)leftAvatar; // IMP: 0x132de0
- (void)setLeftAvatar:(id)arg1; // IMP: 0x132dec
- (id)rightAvatar; // IMP: 0x132e18
- (void)setRightAvatar:(id)arg1; // IMP: 0x132e24
- (id)leftNameLabel; // IMP: 0x132e50
- (void)setLeftNameLabel:(id)arg1; // IMP: 0x132e5c
- (id)rightNameLabel; // IMP: 0x132e88
- (void)setRightNameLabel:(id)arg1; // IMP: 0x132e94
- (id)bondTagButton; // IMP: 0x132ec0
- (void)setBondTagButton:(id)arg1; // IMP: 0x132ecc
- (id)centerTapArea; // IMP: 0x132ef8
- (void)setCenterTapArea:(id)arg1; // IMP: 0x132f04
- (id)daysLabel; // IMP: 0x132f30
- (void)setDaysLabel:(id)arg1; // IMP: 0x132f3c
- (id)startDateLabel; // IMP: 0x132f68
- (void)setStartDateLabel:(id)arg1; // IMP: 0x132f74
- (id)timeEyebrowLabel; // IMP: 0x132fa0
- (void)setTimeEyebrowLabel:(id)arg1; // IMP: 0x132fac
- (id)timeBigLabel; // IMP: 0x132fd8
- (void)setTimeBigLabel:(id)arg1; // IMP: 0x132fe4
- (id)timeSubLabel; // IMP: 0x133010
- (void)setTimeSubLabel:(id)arg1; // IMP: 0x13301c
- (id)timeDivider; // IMP: 0x133048
- (void)setTimeDivider:(id)arg1; // IMP: 0x133054
- (id)barNameLabels; // IMP: 0x133080
- (void)setBarNameLabels:(id)arg1; // IMP: 0x13308c
- (id)barPctLabels; // IMP: 0x1330b8
- (void)setBarPctLabels:(id)arg1; // IMP: 0x1330c4
- (id)barTracks; // IMP: 0x1330f0
- (void)setBarTracks:(id)arg1; // IMP: 0x1330fc
- (id)barFillLayers; // IMP: 0x133128
- (void)setBarFillLayers:(id)arg1; // IMP: 0x133134
- (BOOL)timeShowRemainingMode; // IMP: 0x133160
- (void)setTimeShowRemainingMode:(BOOL)arg1; // IMP: 0x13316c
- (double)dayProgressVal; // IMP: 0x133178
- (void)setDayProgressVal:(double)arg1; // IMP: 0x133184
- (double)weekProgressVal; // IMP: 0x133190
- (void)setWeekProgressVal:(double)arg1; // IMP: 0x13319c
- (double)yearProgressVal; // IMP: 0x1331a8
- (void)setYearProgressVal:(double)arg1; // IMP: 0x1331b4
- (id)stubMonthLabel; // IMP: 0x1331c0
- (void)setStubMonthLabel:(id)arg1; // IMP: 0x1331cc
- (id)stubDayLabel; // IMP: 0x1331f8
- (void)setStubDayLabel:(id)arg1; // IMP: 0x133204
- (id)stubWeekdayLabel; // IMP: 0x133230
- (void)setStubWeekdayLabel:(id)arg1; // IMP: 0x13323c
- (id)stubDashLayer; // IMP: 0x133268
- (void)setStubDashLayer:(id)arg1; // IMP: 0x133274
- (id)fortuneYiPill; // IMP: 0x1332a0
- (void)setFortuneYiPill:(id)arg1; // IMP: 0x1332ac
- (id)fortuneHintLabel; // IMP: 0x1332d8
- (void)setFortuneHintLabel:(id)arg1; // IMP: 0x1332e4
- (id)fortuneZhLabel; // IMP: 0x133310
- (void)setFortuneZhLabel:(id)arg1; // IMP: 0x13331c
- (id)fortuneEnLabel; // IMP: 0x133348
- (void)setFortuneEnLabel:(id)arg1; // IMP: 0x133354
- (NSUInteger)fortuneIndex; // IMP: 0x133380
- (void)setFortuneIndex:(NSUInteger)arg1; // IMP: 0x13338c
- (id)moodGlowLayer; // IMP: 0x133398
- (void)setMoodGlowLayer:(id)arg1; // IMP: 0x1333a4
- (id)moodEmojiTile; // IMP: 0x1333d0
- (void)setMoodEmojiTile:(id)arg1; // IMP: 0x1333dc
- (id)moodTitleLabel; // IMP: 0x133408
- (void)setMoodTitleLabel:(id)arg1; // IMP: 0x133414
- (id)moodSubLabel; // IMP: 0x133440
- (void)setMoodSubLabel:(id)arg1; // IMP: 0x13344c
- (id)eqBars; // IMP: 0x133478
- (void)setEqBars:(id)arg1; // IMP: 0x133484
- (id)moodButtons; // IMP: 0x1334b0
- (void)setMoodButtons:(id)arg1; // IMP: 0x1334bc
- (id)habitHeaderTapArea; // IMP: 0x1334e8
- (void)setHabitHeaderTapArea:(id)arg1; // IMP: 0x1334f4
- (id)habitEmojiTile; // IMP: 0x133520
- (void)setHabitEmojiTile:(id)arg1; // IMP: 0x13352c
- (id)habitNameLabel; // IMP: 0x133558
- (void)setHabitNameLabel:(id)arg1; // IMP: 0x133564
- (id)habitStreakLabel; // IMP: 0x133590
- (void)setHabitStreakLabel:(id)arg1; // IMP: 0x13359c
- (id)habitCheckButton; // IMP: 0x1335c8
- (void)setHabitCheckButton:(id)arg1; // IMP: 0x1335d4
- (id)habitStartAxisLabel; // IMP: 0x133600
- (void)setHabitStartAxisLabel:(id)arg1; // IMP: 0x13360c
- (id)habitEndAxisLabel; // IMP: 0x133638
- (void)setHabitEndAxisLabel:(id)arg1; // IMP: 0x133644
- (id)habitDotViews; // IMP: 0x133670
- (void)setHabitDotViews:(id)arg1; // IMP: 0x13367c
- (id)hourTile; // IMP: 0x1336a8
- (void)setHourTile:(id)arg1; // IMP: 0x1336b4
- (id)hourSplit; // IMP: 0x1336e0
- (void)setHourSplit:(id)arg1; // IMP: 0x1336ec
- (id)hourLabel; // IMP: 0x133718
- (void)setHourLabel:(id)arg1; // IMP: 0x133724
- (id)colonLabel; // IMP: 0x133750
- (void)setColonLabel:(id)arg1; // IMP: 0x13375c
- (id)minTile; // IMP: 0x133788
- (void)setMinTile:(id)arg1; // IMP: 0x133794
- (id)minSplit; // IMP: 0x1337c0
- (void)setMinSplit:(id)arg1; // IMP: 0x1337cc
- (id)minLabel; // IMP: 0x1337f8
- (void)setMinLabel:(id)arg1; // IMP: 0x133804
- (id)greetLabel; // IMP: 0x133830
- (void)setGreetLabel:(id)arg1; // IMP: 0x13383c
- (id)clockDateLabel; // IMP: 0x133868
- (void)setClockDateLabel:(id)arg1; // IMP: 0x133874
- (id)quickNoteButton; // IMP: 0x1338a0
- (void)setQuickNoteButton:(id)arg1; // IMP: 0x1338ac
- (id)liveTimer; // IMP: 0x1338d8
- (void)setLiveTimer:(id)arg1; // IMP: 0x1338e4
- (BOOL)visibleOnScreen; // IMP: 0x133910
- (void)setVisibleOnScreen:(BOOL)arg1; // IMP: 0x13391c
- (NSInteger)activeStyle; // IMP: 0x133928
- (void)setActiveStyle:(NSInteger)arg1; // IMP: 0x133934
@end

// Binary Class Addr: 0x8829b0 | Module: TKKS/Core | Size: 64 bytes
@interface TKKSCountdownBarView : UIView {
@public
    NSString *_cardInstanceId; // +0x8 (8B)
    NSDictionary *_instanceConfig; // +0x10 (8B)
    id /* block */ _onTapCountdown; // +0x18 (8B)
    TKKSGlassCardView *_countdownBar; // +0x20 (8B)
    UIImageView *_calIcon; // +0x28 (8B)
    UILabel *_countdownTextLabel; // +0x30 (8B)
    UILabel *_countdownBadgeLabel; // +0x38 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *countdownBar;
@property (nonatomic, strong) UIImageView *calIcon;
@property (nonatomic, strong) UILabel *countdownTextLabel;
@property (nonatomic, strong) UILabel *countdownBadgeLabel;
@property (nonatomic, copy) NSString *cardInstanceId;
@property (nonatomic, copy) NSDictionary *instanceConfig;
@property (nonatomic, copy) id /* block */ onTapCountdown;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x133cc8
- (void)handleCountdownTap; // IMP: 0x133f68
- (double)preferredHeight; // IMP: 0x133fb4
- (void)reloadFromConfig; // IMP: 0x133fc4
- (void)layoutSubviews; // IMP: 0x1341f8
- (id)cardInstanceId; // IMP: 0x1342c8
- (void)setCardInstanceId:(id)arg1; // IMP: 0x1342d4
- (id)instanceConfig; // IMP: 0x1342e0
- (void)setInstanceConfig:(id)arg1; // IMP: 0x1342ec
- (id /* block */)onTapCountdown; // IMP: 0x1342f8
- (void)setOnTapCountdown:(id /* block */)arg1; // IMP: 0x134304
- (id)countdownBar; // IMP: 0x134310
- (void)setCountdownBar:(id)arg1; // IMP: 0x13431c
- (id)calIcon; // IMP: 0x134348
- (void)setCalIcon:(id)arg1; // IMP: 0x134354
- (id)countdownTextLabel; // IMP: 0x134380
- (void)setCountdownTextLabel:(id)arg1; // IMP: 0x13438c
- (id)countdownBadgeLabel; // IMP: 0x1343b8
- (void)setCountdownBadgeLabel:(id)arg1; // IMP: 0x1343c4
@end

// Binary Class Addr: 0x8829d8 | Module: TKKS/CardsAndHeaders | Size: 48 bytes
@interface TKKSMusicPlayerCardView : UIView <WKScriptMessageHandler, WKNavigationDelegate> {
@public
    id /* block */ _onPreferredHeightChanged; // +0x8 (8B)
    TKKSGlassCardView *_glassCard; // +0x10 (8B)
    WKWebView *_webView; // +0x18 (8B)
    double _desiredHeight; // +0x20 (8B)
    id _cmdObserver; // +0x28 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *glassCard;
@property (nonatomic, strong) WKWebView *webView;
@property (nonatomic) double desiredHeight;
@property (nonatomic, strong) id cmdObserver;
@property (nonatomic, copy) id /* block */ onPreferredHeightChanged;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x1601ec
- (void)dealloc; // IMP: 0x160344
- (void)configureAudioSessionForBackgroundPlayback; // IMP: 0x1603e8
- (void)setupWebView; // IMP: 0x16043c
- (void)layoutSubviews; // IMP: 0x1606b4
- (double)preferredHeight; // IMP: 0x160720
- (void)applyThemeFromConfig; // IMP: 0x16072c
- (void)setCardVisibleOnScreen:(BOOL)arg1; // IMP: 0x16087c
- (void)executeCommand:(id)arg1; // IMP: 0x1608a8
- (void)webView:(id)arg1 didFinishNavigation:(id)arg2; // IMP: 0x160910
- (void)userContentController:(id)arg1 didReceiveScriptMessage:(id)arg2; // IMP: 0x160914
- (id /* block */)onPreferredHeightChanged; // IMP: 0x160ab4
- (void)setOnPreferredHeightChanged:(id /* block */)arg1; // IMP: 0x160ac0
- (id)glassCard; // IMP: 0x160acc
- (void)setGlassCard:(id)arg1; // IMP: 0x160ad8
- (id)webView; // IMP: 0x160b04
- (void)setWebView:(id)arg1; // IMP: 0x160b10
- (double)desiredHeight; // IMP: 0x160b3c
- (void)setDesiredHeight:(double)arg1; // IMP: 0x160b48
- (id)cmdObserver; // IMP: 0x160b54
- (void)setCmdObserver:(id)arg1; // IMP: 0x160b60
@end

// Binary Class Addr: 0x882a00 | Module: TKKS/CardsAndHeaders | Size: 192 bytes
@interface TKKSBentoPolaroidHeaderView : UIView {
@public
    BOOL _isFlipping; // +0x8 (1B)
    id /* block */ _onSelectChatItem; // +0x10 (8B)
    id /* block */ _onTapEditCouple; // +0x18 (8B)
    id /* block */ _onTapPickPhoto; // +0x20 (8B)
    id /* block */ _onTapOpenSettings; // +0x28 (8B)
    TKKSGlassCardView *_leftCard; // +0x30 (8B)
    TKKSGlassCardView *_rightTopCard; // +0x38 (8B)
    TKKSGlassCardView *_rightBottomCard; // +0x40 (8B)
    UIView *_stackContainer; // +0x48 (8B)
    NSMutableArray *_polaroidCards; // +0x50 (8B)
    NSArray *_photoDeck; // +0x58 (8B)
    NSUInteger _deckCursor; // +0x60 (8B)
    UILabel *_stackTipLabel; // +0x68 (8B)
    UILabel *_unreadTitleLabel; // +0x70 (8B)
    UILabel *_unreadCountLabel; // +0x78 (8B)
    UIView *_quickAvatarsHost; // +0x80 (8B)
    NSArray *_quickChats; // +0x88 (8B)
    NSInteger _lastTotalUnread; // +0x90 (8B)
    UILabel *_coupleDaysLabel; // +0x98 (8B)
    UIButton *_moodButton; // +0xa0 (8B)
    UILabel *_countdownSubLabel; // +0xa8 (8B)
    UIView *_progressTrack; // +0xb0 (8B)
    CAGradientLayer *_progressFillLayer; // +0xb8 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *leftCard;
@property (nonatomic, strong) TKKSGlassCardView *rightTopCard;
@property (nonatomic, strong) TKKSGlassCardView *rightBottomCard;
@property (nonatomic, strong) UIView *stackContainer;
@property (nonatomic, strong) NSMutableArray *polaroidCards;
@property (nonatomic, strong) NSArray *photoDeck;
@property (nonatomic) NSUInteger deckCursor;
@property (nonatomic) BOOL isFlipping;
@property (nonatomic, strong) UILabel *stackTipLabel;
@property (nonatomic, strong) UILabel *unreadTitleLabel;
@property (nonatomic, strong) UILabel *unreadCountLabel;
@property (nonatomic, strong) UIView *quickAvatarsHost;
@property (nonatomic, copy) NSArray *quickChats;
@property (nonatomic) NSInteger lastTotalUnread;
@property (nonatomic, strong) UILabel *coupleDaysLabel;
@property (nonatomic, strong) UIButton *moodButton;
@property (nonatomic, strong) UILabel *countdownSubLabel;
@property (nonatomic, strong) UIView *progressTrack;
@property (nonatomic, strong) CAGradientLayer *progressFillLayer;
@property (nonatomic, copy) id /* block */ onSelectChatItem;
@property (nonatomic, copy) id /* block */ onTapEditCouple;
@property (nonatomic, copy) id /* block */ onTapPickPhoto;
@property (nonatomic, copy) id /* block */ onTapOpenSettings;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x143484
- (void)setupUI; // IMP: 0x1434e4
- (id)makePolaroidPaperCard; // IMP: 0x143ca0
- (void)applyPolaroidStackTransformsAnimated:(BOOL)arg1; // IMP: 0x143ec4
- (void)handleFlipPolaroid; // IMP: 0x143fb8
- (void)didMoveToWindow; // IMP: 0x1440fc
- (void)handleLongPressStack:(id)arg1; // IMP: 0x14419c
- (void)handleCycleMood; // IMP: 0x144268
- (void)handleTapCoupleCard; // IMP: 0x1442c0
- (void)reloadFromConfig; // IMP: 0x144310
- (void)applyUnreadAccentColor; // IMP: 0x144434
- (void)updateWithChats:(id)arg1 dailyAvatars:(id)arg2; // IMP: 0x144608
- (void)layoutSubviews; // IMP: 0x144a90
- (id /* block */)onSelectChatItem; // IMP: 0x145070
- (void)setOnSelectChatItem:(id /* block */)arg1; // IMP: 0x14507c
- (id /* block */)onTapEditCouple; // IMP: 0x145088
- (void)setOnTapEditCouple:(id /* block */)arg1; // IMP: 0x145094
- (id /* block */)onTapPickPhoto; // IMP: 0x1450a0
- (void)setOnTapPickPhoto:(id /* block */)arg1; // IMP: 0x1450ac
- (id /* block */)onTapOpenSettings; // IMP: 0x1450b8
- (void)setOnTapOpenSettings:(id /* block */)arg1; // IMP: 0x1450c4
- (id)leftCard; // IMP: 0x1450d0
- (void)setLeftCard:(id)arg1; // IMP: 0x1450dc
- (id)rightTopCard; // IMP: 0x145108
- (void)setRightTopCard:(id)arg1; // IMP: 0x145114
- (id)rightBottomCard; // IMP: 0x145140
- (void)setRightBottomCard:(id)arg1; // IMP: 0x14514c
- (id)stackContainer; // IMP: 0x145178
- (void)setStackContainer:(id)arg1; // IMP: 0x145184
- (id)polaroidCards; // IMP: 0x1451b0
- (void)setPolaroidCards:(id)arg1; // IMP: 0x1451bc
- (id)photoDeck; // IMP: 0x1451e8
- (void)setPhotoDeck:(id)arg1; // IMP: 0x1451f4
- (NSUInteger)deckCursor; // IMP: 0x145220
- (void)setDeckCursor:(NSUInteger)arg1; // IMP: 0x14522c
- (BOOL)isFlipping; // IMP: 0x145238
- (void)setIsFlipping:(BOOL)arg1; // IMP: 0x145244
- (id)stackTipLabel; // IMP: 0x145250
- (void)setStackTipLabel:(id)arg1; // IMP: 0x14525c
- (id)unreadTitleLabel; // IMP: 0x145288
- (void)setUnreadTitleLabel:(id)arg1; // IMP: 0x145294
- (id)unreadCountLabel; // IMP: 0x1452c0
- (void)setUnreadCountLabel:(id)arg1; // IMP: 0x1452cc
- (id)quickAvatarsHost; // IMP: 0x1452f8
- (void)setQuickAvatarsHost:(id)arg1; // IMP: 0x145304
- (id)quickChats; // IMP: 0x145330
- (void)setQuickChats:(id)arg1; // IMP: 0x14533c
- (NSInteger)lastTotalUnread; // IMP: 0x145348
- (void)setLastTotalUnread:(NSInteger)arg1; // IMP: 0x145354
- (id)coupleDaysLabel; // IMP: 0x145360
- (void)setCoupleDaysLabel:(id)arg1; // IMP: 0x14536c
- (id)moodButton; // IMP: 0x145398
- (void)setMoodButton:(id)arg1; // IMP: 0x1453a4
- (id)countdownSubLabel; // IMP: 0x1453d0
- (void)setCountdownSubLabel:(id)arg1; // IMP: 0x1453dc
- (id)progressTrack; // IMP: 0x145408
- (void)setProgressTrack:(id)arg1; // IMP: 0x145414
- (id)progressFillLayer; // IMP: 0x145440
- (void)setProgressFillLayer:(id)arg1; // IMP: 0x14544c
@end

// Binary Class Addr: 0x882a28 | Module: TKKS/CardsAndHeaders | Size: 160 bytes
@interface TKKSCoverFlowHeaderView : UIView <UIGestureRecognizerDelegate> {
@public
    BOOL _isDragging; // +0x8 (1B)
    BOOL _hasCustomTarget; // +0x9 (1B)
    id /* block */ _onSelectChatItem; // +0x10 (8B)
    id /* block */ _onTapEditCouple; // +0x18 (8B)
    id /* block */ _onTapOpenSettings; // +0x20 (8B)
    UIView *_stageView; // +0x28 (8B)
    CAGradientLayer *_ambientGlowLayer; // +0x30 (8B)
    UIColor *_ambientThemeColor; // +0x38 (8B)
    NSMutableArray *_slotViews; // +0x40 (8B)
    NSArray *_displayChats; // +0x48 (8B)
    NSString *_appliedChatsSignature; // +0x50 (8B)
    UIPanGestureRecognizer *_panGR; // +0x58 (8B)
    UITapGestureRecognizer *_tapGR; // +0x60 (8B)
    CADisplayLink *_physicsLink; // +0x68 (8B)
    double _scrollPos; // +0x70 (8B)
    double _velocity; // +0x78 (8B)
    double _targetPos; // +0x80 (8B)
    NSInteger _lastHapticIndex; // +0x88 (8B)
    NSInteger _activeShimmerIndex; // +0x90 (8B)
    UILabel *_hintLabel; // +0x98 (8B)
}
@property (nonatomic, strong) UIView *stageView;
@property (nonatomic, strong) CAGradientLayer *ambientGlowLayer;
@property (nonatomic, strong) UIColor *ambientThemeColor;
@property (nonatomic, strong) NSMutableArray *slotViews;
@property (nonatomic, copy) NSArray *displayChats;
@property (nonatomic, copy) NSString *appliedChatsSignature;
@property (nonatomic, strong) UIPanGestureRecognizer *panGR;
@property (nonatomic, strong) UITapGestureRecognizer *tapGR;
@property (nonatomic, strong) CADisplayLink *physicsLink;
@property (nonatomic) double scrollPos;
@property (nonatomic) double velocity;
@property (nonatomic) double targetPos;
@property (nonatomic) BOOL isDragging;
@property (nonatomic) BOOL hasCustomTarget;
@property (nonatomic) NSInteger lastHapticIndex;
@property (nonatomic) NSInteger activeShimmerIndex;
@property (nonatomic, strong) UILabel *hintLabel;
@property (nonatomic, copy) id /* block */ onSelectChatItem;
@property (nonatomic, copy) id /* block */ onTapEditCouple;
@property (nonatomic, copy) id /* block */ onTapOpenSettings;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (id)cardPalettes; // IMP: 0x148be4
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x1463a8
- (void)dealloc; // IMP: 0x146424
- (void)willMoveToWindow:(id)arg1; // IMP: 0x146458
- (void)setupUI; // IMP: 0x1464b0
- (id)buildCardSlotForItem:(id)arg1 paletteIndex:(NSUInteger)arg2; // IMP: 0x146618
- (void)reloadFromConfig; // IMP: 0x147420
- (void)updateWithChats:(id)arg1; // IMP: 0x147484
- (BOOL)gestureRecognizerShouldBegin:(id)arg1; // IMP: 0x14783c
- (void)startPhysicsLoop; // IMP: 0x147890
- (void)stopPhysicsLoop; // IMP: 0x147940
- (void)handlePan:(id)arg1; // IMP: 0x14796c
- (void)handleTap:(id)arg1; // IMP: 0x147b0c
- (void)stepPhysics; // IMP: 0x147c74
- (void)updateShimmerForActiveIndex:(NSInteger)arg1; // IMP: 0x147ddc
- (void)applyContinuousTransforms; // IMP: 0x147f4c
- (void)layoutSubviews; // IMP: 0x1487e0
- (id /* block */)onSelectChatItem; // IMP: 0x1488a8
- (void)setOnSelectChatItem:(id /* block */)arg1; // IMP: 0x1488b4
- (id /* block */)onTapEditCouple; // IMP: 0x1488c0
- (void)setOnTapEditCouple:(id /* block */)arg1; // IMP: 0x1488cc
- (id /* block */)onTapOpenSettings; // IMP: 0x1488d8
- (void)setOnTapOpenSettings:(id /* block */)arg1; // IMP: 0x1488e4
- (id)stageView; // IMP: 0x1488f0
- (void)setStageView:(id)arg1; // IMP: 0x1488fc
- (id)ambientGlowLayer; // IMP: 0x148928
- (void)setAmbientGlowLayer:(id)arg1; // IMP: 0x148934
- (id)ambientThemeColor; // IMP: 0x148960
- (void)setAmbientThemeColor:(id)arg1; // IMP: 0x14896c
- (id)slotViews; // IMP: 0x148998
- (void)setSlotViews:(id)arg1; // IMP: 0x1489a4
- (id)displayChats; // IMP: 0x1489d0
- (void)setDisplayChats:(id)arg1; // IMP: 0x1489dc
- (id)appliedChatsSignature; // IMP: 0x1489e8
- (void)setAppliedChatsSignature:(id)arg1; // IMP: 0x1489f4
- (id)panGR; // IMP: 0x148a00
- (void)setPanGR:(id)arg1; // IMP: 0x148a0c
- (id)tapGR; // IMP: 0x148a38
- (void)setTapGR:(id)arg1; // IMP: 0x148a44
- (id)physicsLink; // IMP: 0x148a70
- (void)setPhysicsLink:(id)arg1; // IMP: 0x148a7c
- (double)scrollPos; // IMP: 0x148aa8
- (void)setScrollPos:(double)arg1; // IMP: 0x148ab4
- (double)velocity; // IMP: 0x148ac0
- (void)setVelocity:(double)arg1; // IMP: 0x148acc
- (double)targetPos; // IMP: 0x148ad8
- (void)setTargetPos:(double)arg1; // IMP: 0x148ae4
- (BOOL)isDragging; // IMP: 0x148af0
- (void)setIsDragging:(BOOL)arg1; // IMP: 0x148afc
- (BOOL)hasCustomTarget; // IMP: 0x148b08
- (void)setHasCustomTarget:(BOOL)arg1; // IMP: 0x148b14
- (NSInteger)lastHapticIndex; // IMP: 0x148b20
- (void)setLastHapticIndex:(NSInteger)arg1; // IMP: 0x148b2c
- (NSInteger)activeShimmerIndex; // IMP: 0x148b38
- (void)setActiveShimmerIndex:(NSInteger)arg1; // IMP: 0x148b44
- (id)hintLabel; // IMP: 0x148b50
- (void)setHintLabel:(id)arg1; // IMP: 0x148b5c
@end

// Binary Class Addr: 0x882a50 | Module: TKKS/Core | Size: 112 bytes
@interface TKKSPostcardDeskHeaderView : UIView {
@public
    id /* block */ _onSelectChatItem; // +0x8 (8B)
    id /* block */ _onTapPickPhoto; // +0x10 (8B)
    id /* block */ _onTapOpenSettings; // +0x18 (8B)
    TKKSGlassCardView *_postcardView; // +0x20 (8B)
    UIImageView *_postcardImageView; // +0x28 (8B)
    UILabel *_stampLabel; // +0x30 (8B)
    UILabel *_postcardCaptionLabel; // +0x38 (8B)
    UILabel *_postcardHintLabel; // +0x40 (8B)
    NSArray *_photoDeck; // +0x48 (8B)
    NSUInteger _photoIdx; // +0x50 (8B)
    TKKSGlassCardView *_noteCardView; // +0x58 (8B)
    UILabel *_noteTitleLabel; // +0x60 (8B)
    UIView *_noteRowsHost; // +0x68 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *postcardView;
@property (nonatomic, strong) UIImageView *postcardImageView;
@property (nonatomic, strong) UILabel *stampLabel;
@property (nonatomic, strong) UILabel *postcardCaptionLabel;
@property (nonatomic, strong) UILabel *postcardHintLabel;
@property (nonatomic, strong) NSArray *photoDeck;
@property (nonatomic) NSUInteger photoIdx;
@property (nonatomic, strong) TKKSGlassCardView *noteCardView;
@property (nonatomic, strong) UILabel *noteTitleLabel;
@property (nonatomic, strong) UIView *noteRowsHost;
@property (nonatomic, copy) id /* block */ onSelectChatItem;
@property (nonatomic, copy) id /* block */ onTapPickPhoto;
@property (nonatomic, copy) id /* block */ onTapOpenSettings;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x14906c
- (void)setupUI; // IMP: 0x1490a4
- (void)handleCyclePostcard; // IMP: 0x149520
- (void)handleLongPressPostcard:(id)arg1; // IMP: 0x14962c
- (void)reloadFromConfig; // IMP: 0x1496f8
- (void)updateWithChats:(id)arg1; // IMP: 0x149868
- (void)layoutSubviews; // IMP: 0x149e38
- (id /* block */)onSelectChatItem; // IMP: 0x14a22c
- (void)setOnSelectChatItem:(id /* block */)arg1; // IMP: 0x14a238
- (id /* block */)onTapPickPhoto; // IMP: 0x14a244
- (void)setOnTapPickPhoto:(id /* block */)arg1; // IMP: 0x14a250
- (id /* block */)onTapOpenSettings; // IMP: 0x14a25c
- (void)setOnTapOpenSettings:(id /* block */)arg1; // IMP: 0x14a268
- (id)postcardView; // IMP: 0x14a274
- (void)setPostcardView:(id)arg1; // IMP: 0x14a280
- (id)postcardImageView; // IMP: 0x14a2ac
- (void)setPostcardImageView:(id)arg1; // IMP: 0x14a2b8
- (id)stampLabel; // IMP: 0x14a2e4
- (void)setStampLabel:(id)arg1; // IMP: 0x14a2f0
- (id)postcardCaptionLabel; // IMP: 0x14a31c
- (void)setPostcardCaptionLabel:(id)arg1; // IMP: 0x14a328
- (id)postcardHintLabel; // IMP: 0x14a354
- (void)setPostcardHintLabel:(id)arg1; // IMP: 0x14a360
- (id)photoDeck; // IMP: 0x14a38c
- (void)setPhotoDeck:(id)arg1; // IMP: 0x14a398
- (NSUInteger)photoIdx; // IMP: 0x14a3c4
- (void)setPhotoIdx:(NSUInteger)arg1; // IMP: 0x14a3d0
- (id)noteCardView; // IMP: 0x14a3dc
- (void)setNoteCardView:(id)arg1; // IMP: 0x14a3e8
- (id)noteTitleLabel; // IMP: 0x14a414
- (void)setNoteTitleLabel:(id)arg1; // IMP: 0x14a420
- (id)noteRowsHost; // IMP: 0x14a44c
- (void)setNoteRowsHost:(id)arg1; // IMP: 0x14a458
@end

// Binary Class Addr: 0x882a78 | Module: TKKS/CardsAndHeaders | Size: 160 bytes
@interface TKKSCalendarDiaryHeaderView : UIView {
@public
    id /* block */ _onSelectChatItem; // +0x8 (8B)
    id /* block */ _onTapEditCountdown; // +0x10 (8B)
    id /* block */ _onTapPickPhoto; // +0x18 (8B)
    id /* block */ _onTapOpenSettings; // +0x20 (8B)
    TKKSGlassCardView *_cardView; // +0x28 (8B)
    UIView *_leftCol; // +0x30 (8B)
    UILabel *_monthWeekdayLabel; // +0x38 (8B)
    UILabel *_dayNumberLabel; // +0x40 (8B)
    UIButton *_moodButton; // +0x48 (8B)
    UIView *_dividerLine; // +0x50 (8B)
    UIImageView *_photoThumbView; // +0x58 (8B)
    UILabel *_diaryTitleLabel; // +0x60 (8B)
    UILabel *_diaryCountdownLabel; // +0x68 (8B)
    UIStackView *_weekStack; // +0x70 (8B)
    UILabel *_onlineSummaryLabel; // +0x78 (8B)
    UIView *_overlapAvatarsHost; // +0x80 (8B)
    NSArray *_photoDeck; // +0x88 (8B)
    NSUInteger _photoIdx; // +0x90 (8B)
    TKKSChatItem *_topFriendChat; // +0x98 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *cardView;
@property (nonatomic, strong) UIView *leftCol;
@property (nonatomic, strong) UILabel *monthWeekdayLabel;
@property (nonatomic, strong) UILabel *dayNumberLabel;
@property (nonatomic, strong) UIButton *moodButton;
@property (nonatomic, strong) UIView *dividerLine;
@property (nonatomic, strong) UIImageView *photoThumbView;
@property (nonatomic, strong) UILabel *diaryTitleLabel;
@property (nonatomic, strong) UILabel *diaryCountdownLabel;
@property (nonatomic, strong) UIStackView *weekStack;
@property (nonatomic, strong) UILabel *onlineSummaryLabel;
@property (nonatomic, strong) UIView *overlapAvatarsHost;
@property (nonatomic, strong) NSArray *photoDeck;
@property (nonatomic) NSUInteger photoIdx;
@property (nonatomic, strong) TKKSChatItem *topFriendChat;
@property (nonatomic, copy) id /* block */ onSelectChatItem;
@property (nonatomic, copy) id /* block */ onTapEditCountdown;
@property (nonatomic, copy) id /* block */ onTapPickPhoto;
@property (nonatomic, copy) id /* block */ onTapOpenSettings;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x14a5c4
- (void)setupUI; // IMP: 0x14a5fc
- (void)rebuildWeekDots; // IMP: 0x14abf0
- (void)handleCycleMood; // IMP: 0x14aeec
- (void)handleCyclePhoto; // IMP: 0x14af44
- (void)handleLongPressPhoto:(id)arg1; // IMP: 0x14b04c
- (void)handleTapCountdown; // IMP: 0x14b118
- (void)handleTapTopFriend; // IMP: 0x14b168
- (void)reloadFromConfig; // IMP: 0x14b1e8
- (void)updateWithChats:(id)arg1 dailyAvatars:(id)arg2; // IMP: 0x14b434
- (void)layoutSubviews; // IMP: 0x14b738
- (id /* block */)onSelectChatItem; // IMP: 0x14b9ac
- (void)setOnSelectChatItem:(id /* block */)arg1; // IMP: 0x14b9b8
- (id /* block */)onTapEditCountdown; // IMP: 0x14b9c4
- (void)setOnTapEditCountdown:(id /* block */)arg1; // IMP: 0x14b9d0
- (id /* block */)onTapPickPhoto; // IMP: 0x14b9dc
- (void)setOnTapPickPhoto:(id /* block */)arg1; // IMP: 0x14b9e8
- (id /* block */)onTapOpenSettings; // IMP: 0x14b9f4
- (void)setOnTapOpenSettings:(id /* block */)arg1; // IMP: 0x14ba00
- (id)cardView; // IMP: 0x14ba0c
- (void)setCardView:(id)arg1; // IMP: 0x14ba18
- (id)leftCol; // IMP: 0x14ba44
- (void)setLeftCol:(id)arg1; // IMP: 0x14ba50
- (id)monthWeekdayLabel; // IMP: 0x14ba7c
- (void)setMonthWeekdayLabel:(id)arg1; // IMP: 0x14ba88
- (id)dayNumberLabel; // IMP: 0x14bab4
- (void)setDayNumberLabel:(id)arg1; // IMP: 0x14bac0
- (id)moodButton; // IMP: 0x14baec
- (void)setMoodButton:(id)arg1; // IMP: 0x14baf8
- (id)dividerLine; // IMP: 0x14bb24
- (void)setDividerLine:(id)arg1; // IMP: 0x14bb30
- (id)photoThumbView; // IMP: 0x14bb5c
- (void)setPhotoThumbView:(id)arg1; // IMP: 0x14bb68
- (id)diaryTitleLabel; // IMP: 0x14bb94
- (void)setDiaryTitleLabel:(id)arg1; // IMP: 0x14bba0
- (id)diaryCountdownLabel; // IMP: 0x14bbcc
- (void)setDiaryCountdownLabel:(id)arg1; // IMP: 0x14bbd8
- (id)weekStack; // IMP: 0x14bc04
- (void)setWeekStack:(id)arg1; // IMP: 0x14bc10
- (id)onlineSummaryLabel; // IMP: 0x14bc3c
- (void)setOnlineSummaryLabel:(id)arg1; // IMP: 0x14bc48
- (id)overlapAvatarsHost; // IMP: 0x14bc74
- (void)setOverlapAvatarsHost:(id)arg1; // IMP: 0x14bc80
- (id)photoDeck; // IMP: 0x14bcac
- (void)setPhotoDeck:(id)arg1; // IMP: 0x14bcb8
- (NSUInteger)photoIdx; // IMP: 0x14bce4
- (void)setPhotoIdx:(NSUInteger)arg1; // IMP: 0x14bcf0
- (id)topFriendChat; // IMP: 0x14bcfc
- (void)setTopFriendChat:(id)arg1; // IMP: 0x14bd08
@end

// Binary Class Addr: 0x882aa0 | Module: TKKS/CardsAndHeaders | Size: 72 bytes
@interface TKKSLetterGroupCardView : UIView {
@public
    BOOL _glassMode; // +0x8 (1B)
    id /* block */ _onSelectChatItem; // +0x10 (8B)
    id /* block */ _onLongPressChatItem; // +0x18 (8B)
    id /* block */ _onPreferredHeightChanged; // +0x20 (8B)
    NSArray *_groups; // +0x28 (8B)
    NSMutableArray *_papers; // +0x30 (8B)
    NSString *_expandedGroupId; // +0x38 (8B)
    NSString *_lastSignature; // +0x40 (8B)
}
@property (nonatomic, strong) NSArray *groups;
@property (nonatomic, strong) NSMutableArray *papers;
@property (nonatomic, copy) NSString *expandedGroupId;
@property (nonatomic, copy) NSString *lastSignature;
@property (nonatomic, copy) id /* block */ onSelectChatItem;
@property (nonatomic, copy) id /* block */ onLongPressChatItem;
@property (nonatomic, copy) id /* block */ onPreferredHeightChanged;
@property (nonatomic) BOOL glassMode;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x142250
- (id)buildGroupsFromChats:(id)arg1; // IMP: 0x1422d8
- (void)updateWithChats:(id)arg1; // IMP: 0x142450
- (void)rebuildPapers; // IMP: 0x1427d8
- (void)toggleGroupId:(id)arg1; // IMP: 0x142c1c
- (double)preferredHeight; // IMP: 0x142e70
- (void)layoutSubviews; // IMP: 0x142f38
- (void)setGlassMode:(BOOL)arg1; // IMP: 0x14304c
- (void)reloadFromConfig; // IMP: 0x1430e8
- (BOOL)hasExpandedGroup; // IMP: 0x14310c
- (void)collapseExpandedGroup; // IMP: 0x143134
- (id /* block */)onSelectChatItem; // IMP: 0x1431e0
- (void)setOnSelectChatItem:(id /* block */)arg1; // IMP: 0x1431ec
- (id /* block */)onLongPressChatItem; // IMP: 0x1431f8
- (void)setOnLongPressChatItem:(id /* block */)arg1; // IMP: 0x143204
- (id /* block */)onPreferredHeightChanged; // IMP: 0x143210
- (void)setOnPreferredHeightChanged:(id /* block */)arg1; // IMP: 0x14321c
- (BOOL)glassMode; // IMP: 0x143228
- (id)groups; // IMP: 0x143234
- (void)setGroups:(id)arg1; // IMP: 0x143240
- (id)papers; // IMP: 0x14326c
- (void)setPapers:(id)arg1; // IMP: 0x143278
- (id)expandedGroupId; // IMP: 0x1432a4
- (void)setExpandedGroupId:(id)arg1; // IMP: 0x1432b0
- (id)lastSignature; // IMP: 0x1432bc
- (void)setLastSignature:(id)arg1; // IMP: 0x1432c8
@end

// Binary Class Addr: 0x882ac8 | Module: TKKS/CardsAndHeaders | Size: 264 bytes
@interface TKKSChannelGroupCardView : UIView <UIGestureRecognizerDelegate> {
@public
    BOOL _glassMode; // +0x8 (1B)
    BOOL _morphing; // +0x9 (1B)
    BOOL _expanded; // +0xa (1B)
    id /* block */ _onSelectChatItem; // +0x10 (8B)
    id /* block */ _onLongPressChatItem; // +0x18 (8B)
    id /* block */ _onPreferredHeightChanged; // +0x20 (8B)
    NSArray *_groups; // +0x28 (8B)
    UIPanGestureRecognizer *_deckPan; // +0x30 (8B)
    UILabel *_titleLabel; // +0x38 (8B)
    UIScrollView *_pillScrollView; // +0x40 (8B)
    NSMutableArray *_pillViews; // +0x48 (8B)
    NSMutableDictionary *_cardViews; // +0x50 (8B)
    UIView *_sheetView; // +0x58 (8B)
    UIView *_sheetContentView; // +0x60 (8B)
    NSMutableArray *_sheetRowViews; // +0x68 (8B)
    double _fractionalSelection; // +0x70 (8B)
    CADisplayLink *_deckDisplayLink; // +0x78 (8B)
    double _deckVelocity; // +0x80 (8B)
    NSInteger _deckSnapTarget; // +0x88 (8B)
    double _deckLastFrameTime; // +0x90 (8B)
    double _dragStartFraction; // +0x98 (8B)
    NSInteger _dragAxis; // +0xa0 (8B)
    NSInteger _lastHapticIndex; // +0xa8 (8B)
    UISelectionFeedbackGenerator *_selectionGen; // +0xb0 (8B)
    UIScrollView *_ancestorScrollView; // +0xb8 (8B)
    UIScrollView *_expandedScrollView; // +0xc0 (8B)
    double _savedExpandedOffsetY; // +0xc8 (8B)
    NSString *_selectedGroupId; // +0xd0 (8B)
    NSString *_lastSignature; // +0xd8 (8B)
    double _lastBuiltWidth; // +0xe0 (8B)
    CGRect _frontCardFrame; // +0xe8 (32B)
}
@property (nonatomic, strong) NSArray *groups;
@property (nonatomic) CGRect frontCardFrame;
@property (nonatomic, strong) UIPanGestureRecognizer *deckPan;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIScrollView *pillScrollView;
@property (nonatomic, strong) NSMutableArray *pillViews;
@property (nonatomic, strong) NSMutableDictionary *cardViews;
@property (nonatomic, strong) UIView *sheetView;
@property (nonatomic, strong) UIView *sheetContentView;
@property (nonatomic, strong) NSMutableArray *sheetRowViews;
@property (nonatomic) double fractionalSelection;
@property (nonatomic, strong) CADisplayLink *deckDisplayLink;
@property (nonatomic) double deckVelocity;
@property (nonatomic) NSInteger deckSnapTarget;
@property (nonatomic) double deckLastFrameTime;
@property (nonatomic) double dragStartFraction;
@property (nonatomic) NSInteger dragAxis;
@property (nonatomic) NSInteger lastHapticIndex;
@property (nonatomic, strong) UISelectionFeedbackGenerator *selectionGen;
@property (nonatomic) BOOL morphing;
@property (nonatomic, weak) UIScrollView *ancestorScrollView;
@property (nonatomic, weak) UIScrollView *expandedScrollView;
@property (nonatomic) double savedExpandedOffsetY;
@property (nonatomic, copy) NSString *selectedGroupId;
@property (nonatomic) BOOL expanded;
@property (nonatomic, copy) NSString *lastSignature;
@property (nonatomic) double lastBuiltWidth;
@property (nonatomic, copy) id /* block */ onSelectChatItem;
@property (nonatomic, copy) id /* block */ onLongPressChatItem;
@property (nonatomic, copy) id /* block */ onPreferredHeightChanged;
@property (nonatomic) BOOL glassMode;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x1242dc
- (void)dealloc; // IMP: 0x1243d8
- (id)buildGroupsFromChats:(id)arg1; // IMP: 0x124418
- (void)updateWithChats:(id)arg1; // IMP: 0x124590
- (NSInteger)selectedIndex; // IMP: 0x1249f0
- (double)preferredHeight; // IMP: 0x124abc
- (void)layoutSubviews; // IMP: 0x124b14
- (void)setGlassMode:(BOOL)arg1; // IMP: 0x124b64
- (void)reloadFromConfig; // IMP: 0x124b84
- (void)rebuild; // IMP: 0x124ba8
- (CGRect)expandedSheetFrame:(double)arg1; // IMP: 0x124d90
- (void)setDeckChromeHidden:(BOOL)arg1; // IMP: 0x124dc8
- (void)buildCollapsedWidth:(double)arg1; // IMP: 0x124f14
- (void)applyDeckPose:(double)arg1; // IMP: 0x12580c
- (void)fillCard:(id)arg1 group:(id)arg2 width:(double)arg3 front:(BOOL)arg4; // IMP: 0x125e48
- (id)buildSheetWidth:(double)arg1 initialFrame:(CGRect)arg2 contentAlpha:(double)arg3; // IMP: 0x1262d4
- (NSInteger)nearestIndexForFraction:(double)arg1; // IMP: 0x126b2c
- (void)syncSelectionForFraction:(double)arg1 haptic:(BOOL)arg2; // IMP: 0x126b98
- (void)stopDeckPhysics; // IMP: 0x126ce8
- (void)startDeckPhysics; // IMP: 0x126d34
- (void)deckPhysicsTick:(id)arg1; // IMP: 0x126de4
- (void)animateSelectionToIndex:(NSInteger)arg1 velocity:(double)arg2; // IMP: 0x127028
- (void)selectGroupAtIndex:(NSInteger)arg1 animated:(BOOL)arg2; // IMP: 0x127204
- (void)pillPressDown:(id)arg1; // IMP: 0x1272dc
- (void)pillPressUp:(id)arg1; // IMP: 0x127360
- (void)cardPressDown:(id)arg1; // IMP: 0x1273e4
- (void)cardPressUp:(id)arg1; // IMP: 0x127468
- (void)pillTapped:(id)arg1; // IMP: 0x1274cc
- (void)cardTapped:(id)arg1; // IMP: 0x1274f0
- (CGAffineTransform)collapsedTransformForSheetFrame:(CGRect)arg1; // IMP: 0x127550
- (void)expandAnimated; // IMP: 0x12763c
- (void)closeTapped; // IMP: 0x1278fc
- (void)collapseAnimated; // IMP: 0x127900
- (double)rubberBandedFraction:(double)arg1; // IMP: 0x1279fc
- (void)deckPanned:(id)arg1; // IMP: 0x127a9c
- (BOOL)gestureRecognizer:(id)arg1 shouldReceiveTouch:(id)arg2; // IMP: 0x127de0
- (void)didMoveToWindow; // IMP: 0x127e78
- (BOOL)isExpanded; // IMP: 0x127fbc
- (void)collapseExpanded; // IMP: 0x127fc0
- (void)rowTapped:(id)arg1; // IMP: 0x128068
- (void)frontCardLongPressed:(id)arg1; // IMP: 0x128138
- (void)rowLongPressed:(id)arg1; // IMP: 0x128264
- (id /* block */)onSelectChatItem; // IMP: 0x128390
- (void)setOnSelectChatItem:(id /* block */)arg1; // IMP: 0x12839c
- (id /* block */)onLongPressChatItem; // IMP: 0x1283a8
- (void)setOnLongPressChatItem:(id /* block */)arg1; // IMP: 0x1283b4
- (id /* block */)onPreferredHeightChanged; // IMP: 0x1283c0
- (void)setOnPreferredHeightChanged:(id /* block */)arg1; // IMP: 0x1283cc
- (BOOL)glassMode; // IMP: 0x1283d8
- (id)groups; // IMP: 0x1283e4
- (void)setGroups:(id)arg1; // IMP: 0x1283f0
- (CGRect)frontCardFrame; // IMP: 0x12841c
- (void)setFrontCardFrame:(CGRect)arg1; // IMP: 0x128428
- (id)deckPan; // IMP: 0x128434
- (void)setDeckPan:(id)arg1; // IMP: 0x128440
- (id)titleLabel; // IMP: 0x12846c
- (void)setTitleLabel:(id)arg1; // IMP: 0x128478
- (id)pillScrollView; // IMP: 0x1284a4
- (void)setPillScrollView:(id)arg1; // IMP: 0x1284b0
- (id)pillViews; // IMP: 0x1284dc
- (void)setPillViews:(id)arg1; // IMP: 0x1284e8
- (id)cardViews; // IMP: 0x128514
- (void)setCardViews:(id)arg1; // IMP: 0x128520
- (id)sheetView; // IMP: 0x12854c
- (void)setSheetView:(id)arg1; // IMP: 0x128558
- (id)sheetContentView; // IMP: 0x128584
- (void)setSheetContentView:(id)arg1; // IMP: 0x128590
- (id)sheetRowViews; // IMP: 0x1285bc
- (void)setSheetRowViews:(id)arg1; // IMP: 0x1285c8
- (double)fractionalSelection; // IMP: 0x1285f4
- (void)setFractionalSelection:(double)arg1; // IMP: 0x128600
- (id)deckDisplayLink; // IMP: 0x12860c
- (void)setDeckDisplayLink:(id)arg1; // IMP: 0x128618
- (double)deckVelocity; // IMP: 0x128644
- (void)setDeckVelocity:(double)arg1; // IMP: 0x128650
- (NSInteger)deckSnapTarget; // IMP: 0x12865c
- (void)setDeckSnapTarget:(NSInteger)arg1; // IMP: 0x128668
- (double)deckLastFrameTime; // IMP: 0x128674
- (void)setDeckLastFrameTime:(double)arg1; // IMP: 0x128680
- (double)dragStartFraction; // IMP: 0x12868c
- (void)setDragStartFraction:(double)arg1; // IMP: 0x128698
- (NSInteger)dragAxis; // IMP: 0x1286a4
- (void)setDragAxis:(NSInteger)arg1; // IMP: 0x1286b0
- (NSInteger)lastHapticIndex; // IMP: 0x1286bc
- (void)setLastHapticIndex:(NSInteger)arg1; // IMP: 0x1286c8
- (id)selectionGen; // IMP: 0x1286d4
- (void)setSelectionGen:(id)arg1; // IMP: 0x1286e0
- (BOOL)morphing; // IMP: 0x12870c
- (void)setMorphing:(BOOL)arg1; // IMP: 0x128718
- (id)ancestorScrollView; // IMP: 0x128724
- (void)setAncestorScrollView:(id)arg1; // IMP: 0x128740
- (id)expandedScrollView; // IMP: 0x128750
- (void)setExpandedScrollView:(id)arg1; // IMP: 0x12876c
- (double)savedExpandedOffsetY; // IMP: 0x12877c
- (void)setSavedExpandedOffsetY:(double)arg1; // IMP: 0x128788
- (id)selectedGroupId; // IMP: 0x128794
- (void)setSelectedGroupId:(id)arg1; // IMP: 0x1287a0
- (BOOL)expanded; // IMP: 0x1287ac
- (void)setExpanded:(BOOL)arg1; // IMP: 0x1287b8
- (id)lastSignature; // IMP: 0x1287c4
- (void)setLastSignature:(id)arg1; // IMP: 0x1287d0
- (double)lastBuiltWidth; // IMP: 0x1287dc
- (void)setLastBuiltWidth:(double)arg1; // IMP: 0x1287e8
@end

// Binary Class Addr: 0x882af0 | Module: TKKS/CardsAndHeaders | Size: 136 bytes
@interface TKKSRailGroupCardView : UIView <UITableViewDataSource, UITableViewDelegate> {
@public
    BOOL _glassMode; // +0x8 (1B)
    BOOL _visibleOnScreen; // +0x9 (1B)
    BOOL _bottomMode; // +0xa (1B)
    BOOL _railOnLeft; // +0xb (1B)
    id /* block */ _onSelectChatItem; // +0x10 (8B)
    id /* block */ _onLongPressChatItem; // +0x18 (8B)
    id /* block */ _onPreferredHeightChanged; // +0x20 (8B)
    UIView *_previewHostView; // +0x28 (8B)
    NSArray *_groups; // +0x30 (8B)
    NSString *_selectedGroupId; // +0x38 (8B)
    NSString *_lastSignature; // +0x40 (8B)
    NSString *_lastPrefsSignature; // +0x48 (8B)
    double _lastBuiltWidth; // +0x50 (8B)
    UITableView *_listTableView; // +0x58 (8B)
    double _savedListOffsetY; // +0x60 (8B)
    TKKSRailFloatingView *_floatingView; // +0x68 (8B)
    CMMotionManager *_motionManager; // +0x70 (8B)
    double _tiltCandidateSince; // +0x78 (8B)
    NSInteger _tiltCandidateSide; // +0x80 (8B)
}
@property (nonatomic, strong) NSArray *groups;
@property (nonatomic, copy) NSString *selectedGroupId;
@property (nonatomic, copy) NSString *lastSignature;
@property (nonatomic, copy) NSString *lastPrefsSignature;
@property (nonatomic) double lastBuiltWidth;
@property (nonatomic, weak) UITableView *listTableView;
@property (nonatomic) double savedListOffsetY;
@property (nonatomic, strong) TKKSRailFloatingView *floatingView;
@property (nonatomic) BOOL visibleOnScreen;
@property (nonatomic) BOOL bottomMode;
@property (nonatomic) BOOL railOnLeft;
@property (nonatomic, strong) CMMotionManager *motionManager;
@property (nonatomic) double tiltCandidateSince;
@property (nonatomic) NSInteger tiltCandidateSide;
@property (nonatomic, copy) id /* block */ onSelectChatItem;
@property (nonatomic, copy) id /* block */ onLongPressChatItem;
@property (nonatomic, copy) id /* block */ onPreferredHeightChanged;
@property (nonatomic) BOOL glassMode;
@property (nonatomic, weak) UIView *previewHostView;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x176a68
- (void)dealloc; // IMP: 0x176ad4
- (id)buildGroupsFromChats:(id)arg1; // IMP: 0x176b94
- (void)applyConfiguredPositionAnimated:(BOOL)arg1; // IMP: 0x176d08
- (void)updateWithChats:(id)arg1; // IMP: 0x176d90
- (NSInteger)selectedIndex; // IMP: 0x17725c
- (double)preferredHeight; // IMP: 0x177328
- (void)layoutSubviews; // IMP: 0x177420
- (void)setGlassMode:(BOOL)arg1; // IMP: 0x177470
- (void)reloadFromConfig; // IMP: 0x177490
- (id)resolvedOverlayHostView; // IMP: 0x1774d0
- (id)resolvedRailHostView; // IMP: 0x17754c
- (void)applyBottomMode:(BOOL)arg1 animated:(BOOL)arg2; // IMP: 0x177600
- (id)currentRailPrefsSignature; // IMP: 0x1777bc
- (void)defaultsDidChange:(id)arg1; // IMP: 0x17787c
- (void)setCardVisibleOnScreen:(BOOL)arg1; // IMP: 0x1778c0
- (void)didMoveToWindow; // IMP: 0x177a54
- (void)attachFloatingViewIfNeeded; // IMP: 0x177ad0
- (void)startMotion; // IMP: 0x177c38
- (void)stopMotion; // IMP: 0x177d84
- (void)handleTitleMenuFallbackTap; // IMP: 0x177db8
- (void)rebuild; // IMP: 0x178080
- (NSInteger)tableView:(id)arg1 numberOfRowsInSection:(NSInteger)arg2; // IMP: 0x178898
- (double)tableView:(id)arg1 heightForRowAtIndexPath:(id)arg2; // IMP: 0x178928
- (id)tableView:(id)arg1 cellForRowAtIndexPath:(id)arg2; // IMP: 0x178978
- (void)tableView:(id)arg1 didSelectRowAtIndexPath:(id)arg2; // IMP: 0x178b08
- (void)previewGroupAtIndex:(NSInteger)arg1; // IMP: 0x178c04
- (void)selectGroupAtIndex:(NSInteger)arg1; // IMP: 0x178c08
- (void)rowTapped:(id)arg1; // IMP: 0x178d18
- (void)rowLongPressed:(id)arg1; // IMP: 0x178de8
- (id /* block */)onSelectChatItem; // IMP: 0x178f14
- (void)setOnSelectChatItem:(id /* block */)arg1; // IMP: 0x178f20
- (id /* block */)onLongPressChatItem; // IMP: 0x178f2c
- (void)setOnLongPressChatItem:(id /* block */)arg1; // IMP: 0x178f38
- (id /* block */)onPreferredHeightChanged; // IMP: 0x178f44
- (void)setOnPreferredHeightChanged:(id /* block */)arg1; // IMP: 0x178f50
- (BOOL)glassMode; // IMP: 0x178f5c
- (id)previewHostView; // IMP: 0x178f68
- (void)setPreviewHostView:(id)arg1; // IMP: 0x178f84
- (id)groups; // IMP: 0x178f94
- (void)setGroups:(id)arg1; // IMP: 0x178fa0
- (id)selectedGroupId; // IMP: 0x178fcc
- (void)setSelectedGroupId:(id)arg1; // IMP: 0x178fd8
- (id)lastSignature; // IMP: 0x178fe4
- (void)setLastSignature:(id)arg1; // IMP: 0x178ff0
- (id)lastPrefsSignature; // IMP: 0x178ffc
- (void)setLastPrefsSignature:(id)arg1; // IMP: 0x179008
- (double)lastBuiltWidth; // IMP: 0x179014
- (void)setLastBuiltWidth:(double)arg1; // IMP: 0x179020
- (id)listTableView; // IMP: 0x17902c
- (void)setListTableView:(id)arg1; // IMP: 0x179048
- (double)savedListOffsetY; // IMP: 0x179058
- (void)setSavedListOffsetY:(double)arg1; // IMP: 0x179064
- (id)floatingView; // IMP: 0x179070
- (void)setFloatingView:(id)arg1; // IMP: 0x17907c
- (BOOL)visibleOnScreen; // IMP: 0x1790a8
- (void)setVisibleOnScreen:(BOOL)arg1; // IMP: 0x1790b4
- (BOOL)bottomMode; // IMP: 0x1790c0
- (void)setBottomMode:(BOOL)arg1; // IMP: 0x1790cc
- (BOOL)railOnLeft; // IMP: 0x1790d8
- (void)setRailOnLeft:(BOOL)arg1; // IMP: 0x1790e4
- (id)motionManager; // IMP: 0x1790f0
- (void)setMotionManager:(id)arg1; // IMP: 0x1790fc
- (double)tiltCandidateSince; // IMP: 0x179128
- (void)setTiltCandidateSince:(double)arg1; // IMP: 0x179134
- (NSInteger)tiltCandidateSide; // IMP: 0x179140
- (void)setTiltCandidateSide:(NSInteger)arg1; // IMP: 0x17914c
@end

// Binary Class Addr: 0x882b18 | Module: TKKS/CardsAndHeaders | Size: 72 bytes
@interface TKKSCardDataBus : NSObject {
@public
    BOOL _hasMoreFriends; // +0x8 (1B)
    BOOL _syncingFriends; // +0x9 (1B)
    NSDictionary *_dailyById; // +0x10 (8B)
    NSArray *_chatItems; // +0x18 (8B)
    NSDictionary *_chatBySid; // +0x20 (8B)
    NSArray *_cachedAllFriends; // +0x28 (8B)
    NSArray *_cachedDailyDicts; // +0x30 (8B)
    id /* block */ _pendingDebounceBlock; // +0x38 (8B)
    id _musicObserver; // +0x40 (8B)
}
@property (nonatomic, copy) NSArray *chatItems;
@property (nonatomic, copy) NSDictionary *chatBySid;
@property (nonatomic, copy) NSDictionary *dailyById;
@property (nonatomic, copy) NSArray *cachedAllFriends;
@property (nonatomic, copy) NSArray *cachedDailyDicts;
@property (nonatomic, copy) id /* block */ pendingDebounceBlock;
@property (nonatomic, strong) id musicObserver;
@property (nonatomic, readonly, copy) NSString *activeGroupId;
@property (nonatomic) BOOL syncGroupToList;
@property (nonatomic) BOOL hasMoreFriends;
@property (nonatomic) BOOL syncingFriends;
+ (id)shared; // IMP: 0x0f68f0
- (id)init; // IMP: 0x0f27dc
- (void)dealloc; // IMP: 0x0f2914
- (id)activeGroupId; // IMP: 0x0f2970
- (BOOL)syncGroupToList; // IMP: 0x0f29c8
- (void)setSyncGroupToList:(BOOL)arg1; // IMP: 0x0f2a2c
- (id)customGroups; // IMP: 0x0f2a90
- (id)orbitSids; // IMP: 0x0f2ae8
- (id)activeCustomGroupSidSet; // IMP: 0x0f2b40
- (void)selectGroupId:(id)arg1; // IMP: 0x0f2cc8
- (void)ingestMessageStore:(id)arg1; // IMP: 0x0f2d58
- (void)scheduleDebouncedBroadcastForce:(BOOL)arg1; // IMP: 0x0f41a4
- (id)chatItemForSid:(id)arg1; // IMP: 0x0f4294
- (id)fallbackDailyCreator; // IMP: 0x0f43a4
- (id)dailyCreationItem; // IMP: 0x0f43f0
- (id)selfUserInfo; // IMP: 0x0f4464
- (id)buildGroupItemsArray; // IMP: 0x0f464c
- (id)payloadDictionaryForInstanceId:(id)arg1 cardState:(id)arg2 glassMode:(BOOL)arg3; // IMP: 0x0f50e0
- (void)presentAddGroupAlertFromViewController:(id)arg1; // IMP: 0x0f5da4
- (void)presentOrbitPickerFromViewController:(id)arg1; // IMP: 0x0f5eb8
- (void)presentFriendPickerFromViewController:(id)arg1 title:(id)arg2 completion:(id /* block */)arg3; // IMP: 0x0f5f4c
- (void)presentMultiFriendPickerFromViewController:(id)arg1 title:(id)arg2 initialSids:(id)arg3 completion:(id /* block */)arg4; // IMP: 0x0f6108
- (BOOL)hasMoreFriends; // IMP: 0x0f639c
- (void)setHasMoreFriends:(BOOL)arg1; // IMP: 0x0f63a0
- (BOOL)syncingFriends; // IMP: 0x0f63a4
- (void)setSyncingFriends:(BOOL)arg1; // IMP: 0x0f63a8
- (id)dailyById; // IMP: 0x0f63ac
- (void)setDailyById:(id)arg1; // IMP: 0x0f63b0
- (id)chatItems; // IMP: 0x0f63b4
- (void)setChatItems:(id)arg1; // IMP: 0x0f63b8
- (id)chatBySid; // IMP: 0x0f63bc
- (void)setChatBySid:(id)arg1; // IMP: 0x0f63c0
- (id)cachedAllFriends; // IMP: 0x0f63c4
- (void)setCachedAllFriends:(id)arg1; // IMP: 0x0f63c8
- (id)cachedDailyDicts; // IMP: 0x0f63cc
- (void)setCachedDailyDicts:(id)arg1; // IMP: 0x0f63d0
- (id /* block */)pendingDebounceBlock; // IMP: 0x0f63d4
- (void)setPendingDebounceBlock:(id /* block */)arg1; // IMP: 0x0f63d8
- (id)musicObserver; // IMP: 0x0f63dc
- (void)setMusicObserver:(id)arg1; // IMP: 0x0f63e0
@end

// Binary Class Addr: 0x882b90 | Module: TKKS/CardsAndHeaders | Size: 72 bytes
@interface TKKSCardTemplate : NSObject {
@public
    BOOL _glassMode; // +0x8 (1B)
    NSString *_cardId; // +0x10 (8B)
    NSString *_name; // +0x18 (8B)
    NSString *_summary; // +0x20 (8B)
    NSString *_engine; // +0x28 (8B)
    NSString *_category; // +0x30 (8B)
    NSUInteger _maxInstances; // +0x38 (8B)
    double _defaultHeight; // +0x40 (8B)
}
@property (nonatomic, copy) NSString *cardId;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *summary;
@property (nonatomic, copy) NSString *engine;
@property (nonatomic, copy) NSString *category;
@property (nonatomic) NSUInteger maxInstances;
@property (nonatomic) double defaultHeight;
@property (nonatomic) BOOL glassMode;
- (id)cardId; // IMP: 0x17dc28
- (void)setCardId:(id)arg1; // IMP: 0x17dc2c
- (id)name; // IMP: 0x17dc30
- (void)setName:(id)arg1; // IMP: 0x17dc34
- (id)summary; // IMP: 0x17dc38
- (void)setSummary:(id)arg1; // IMP: 0x17dc3c
- (id)engine; // IMP: 0x17dc40
- (void)setEngine:(id)arg1; // IMP: 0x17dc44
- (id)category; // IMP: 0x17dc48
- (void)setCategory:(id)arg1; // IMP: 0x17dc4c
- (NSUInteger)maxInstances; // IMP: 0x17dc50
- (void)setMaxInstances:(NSUInteger)arg1; // IMP: 0x17dc54
- (double)defaultHeight; // IMP: 0x17dc58
- (void)setDefaultHeight:(double)arg1; // IMP: 0x17dc5c
- (BOOL)glassMode; // IMP: 0x17dc60
- (void)setGlassMode:(BOOL)arg1; // IMP: 0x17dc64
@end

// Binary Class Addr: 0x882be0 | Module: TKKS/CardsAndHeaders | Size: 56 bytes
@interface TKKSCardInstance : NSObject {
@public
    BOOL _usesLegacyConfig; // +0x8 (1B)
    BOOL _glassMode; // +0x9 (1B)
    NSString *_instanceId; // +0x10 (8B)
    NSString *_cardId; // +0x18 (8B)
    double _customHeight; // +0x20 (8B)
    double _widthPercent; // +0x28 (8B)
    NSDictionary *_nativeConfig; // +0x30 (8B)
}
@property (nonatomic, copy) NSString *instanceId;
@property (nonatomic, copy) NSString *cardId;
@property (nonatomic) BOOL usesLegacyConfig;
@property (nonatomic) double customHeight;
@property (nonatomic) double widthPercent;
@property (nonatomic) BOOL glassMode;
@property (nonatomic, copy) NSDictionary *nativeConfig;
- (id)instanceId; // IMP: 0x17dc90
- (void)setInstanceId:(id)arg1; // IMP: 0x17dc94
- (id)cardId; // IMP: 0x17dc98
- (void)setCardId:(id)arg1; // IMP: 0x17dc9c
- (BOOL)usesLegacyConfig; // IMP: 0x17dca0
- (void)setUsesLegacyConfig:(BOOL)arg1; // IMP: 0x17dca4
- (double)customHeight; // IMP: 0x17dca8
- (void)setCustomHeight:(double)arg1; // IMP: 0x17dcac
- (double)widthPercent; // IMP: 0x17dcb0
- (void)setWidthPercent:(double)arg1; // IMP: 0x17dcb4
- (BOOL)glassMode; // IMP: 0x17dcb8
- (void)setGlassMode:(BOOL)arg1; // IMP: 0x17dcbc
- (id)nativeConfig; // IMP: 0x17dcc0
- (void)setNativeConfig:(id)arg1; // IMP: 0x17dcc4
@end

// Binary Class Addr: 0x882c08 | Module: TKKS/CardsAndHeaders | Size: 16 bytes
@interface TKKSUnifiedCardStore : NSObject {
@public
    NSArray *_builtinTemplates; // +0x8 (8B)
}
@property (nonatomic, strong) NSArray *builtinTemplates;
+ (id)shared; // IMP: 0x17ff18
- (id)init; // IMP: 0x17dce8
- (id)tpl:(id)arg1 name:(id)arg2 summary:(id)arg3 engine:(id)arg4 max:(NSUInteger)arg5 h:(double)arg6; // IMP: 0x17dd40
- (id)buildBuiltinTemplates; // IMP: 0x17ddec
- (id)newInstanceIdForCardId:(id)arg1; // IMP: 0x17e184
- (id)defaultMigratedInstanceDicts; // IMP: 0x17e234
- (void)migrateInitialInstancesIfNeeded; // IMP: 0x17e440
- (void)notifyChanged; // IMP: 0x17e4bc
- (id)builtinOnlyTemplates; // IMP: 0x17e4e8
- (id)externalOnlyTemplates; // IMP: 0x17e508
- (id)allTemplates; // IMP: 0x17e6b8
- (id)templateForCardId:(id)arg1; // IMP: 0x17e704
- (BOOL)isPrimaryInstanceId:(id)arg1 forCardId:(id)arg2; // IMP: 0x17e8c4
- (id)rawInstanceDicts; // IMP: 0x17e9b0
- (void)saveRawInstanceDicts:(id)arg1; // IMP: 0x17eabc
- (id)instanceFromDict:(id)arg1; // IMP: 0x17eb18
- (id)activeInstances; // IMP: 0x17edb0
- (NSUInteger)instanceCountForCardId:(id)arg1; // IMP: 0x17ee8c
- (BOOL)canAddMoreOfCardId:(id)arg1; // IMP: 0x17ef34
- (id)defaultFreshNativeConfigForCardId:(id)arg1 count:(NSUInteger)arg2; // IMP: 0x17efa8
- (id)addInstanceOfCardId:(id)arg1; // IMP: 0x17f1f8
- (id)duplicateInstanceAtIndex:(NSUInteger)arg1; // IMP: 0x17f3b4
- (void)cleanupInstanceArtifacts:(id)arg1; // IMP: 0x17f534
- (void)removeInstanceAtIndex:(NSUInteger)arg1; // IMP: 0x17f5f8
- (void)removeAllInstancesOfCardId:(id)arg1; // IMP: 0x17f678
- (void)moveInstanceAtIndex:(NSUInteger)arg1 toIndex:(NSUInteger)arg2; // IMP: 0x17f7b0
- (void)resetToDefaultBoardInstances; // IMP: 0x17f834
- (id)nativeConfigForInstanceId:(id)arg1; // IMP: 0x17f864
- (void)updateNativeConfig:(id)arg1 forInstanceId:(id)arg2; // IMP: 0x17f968
- (void)setCustomHeight:(double)arg1 widthPercent:(double)arg2 forInstanceId:(id)arg3; // IMP: 0x17fabc
- (void)setGlassMode:(BOOL)arg1 forInstanceId:(id)arg2; // IMP: 0x17fbec
- (id)cardStateForInstanceId:(id)arg1; // IMP: 0x17fce4
- (void)saveCardState:(id)arg1 forInstanceId:(id)arg2; // IMP: 0x17fdc4
- (id)builtinTemplates; // IMP: 0x17feb8
- (void)setBuiltinTemplates:(id)arg1; // IMP: 0x17febc
@end

// Binary Class Addr: 0x882c30 | Module: TKKS/CardsAndHeaders | Size: 72 bytes
@interface TKKSCardRepository : NSObject <UIDocumentPickerDelegate> {
@public
    int _serverFD; // +0x8 (4B)
    NSObject<OS_dispatch_queue> *_ioQueue; // +0x10 (8B)
    NSMutableArray *_catalog; // +0x18 (8B)
    NSMutableDictionary *_catalogById; // +0x20 (8B)
    id /* block */ _pendingPickerCompletion; // +0x28 (8B)
    id /* block */ _pendingSafariCompletion; // +0x30 (8B)
    NSUInteger _bgTaskId; // +0x38 (8B)
    NSObject<OS_dispatch_source> *_serverStopTimer; // +0x40 (8B)
}
@property (nonatomic, strong) NSObject<OS_dispatch_queue> *ioQueue;
@property (nonatomic, strong) NSMutableArray *catalog;
@property (nonatomic, strong) NSMutableDictionary *catalogById;
@property (nonatomic, copy) id /* block */ pendingPickerCompletion;
@property (nonatomic, copy) id /* block */ pendingSafariCompletion;
@property (nonatomic) int serverFD;
@property (nonatomic) NSUInteger bgTaskId;
@property (nonatomic, strong) NSObject<OS_dispatch_source> *serverStopTimer;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (id)shared; // IMP: 0x0fc820
- (id)init; // IMP: 0x0f932c
- (id)assetsRootDirectory; // IMP: 0x0f93bc
- (id)cardsRootDirectory; // IMP: 0x0f9440
- (id)importDropDirectory; // IMP: 0x0f9480
- (void)ensureDirectoriesExist; // IMP: 0x0f94c0
- (id)parseMetaInDirectory:(id)arg1 fallbackId:(id)arg2; // IMP: 0x0f9528
- (void)reloadCatalogFromDisk; // IMP: 0x0f9a0c
- (id)allExternalCards; // IMP: 0x0f9bf0
- (id)metaForCardId:(id)arg1; // IMP: 0x0f9c28
- (id)entryHTMLURLForCardId:(id)arg1; // IMP: 0x0f9c8c
- (BOOL)deleteExternalCardId:(id)arg1; // IMP: 0x0f9d20
- (BOOL)installNaiwaEntries:(id)arg1 cardId:(id)arg2; // IMP: 0x0f9de4
- (void)processRawArchiveData:(id)arg1 fileName:(id)arg2 importedIds:(id)arg3 failedCount:(NSUInteger *)arg4; // IMP: 0x0fa09c
- (id)finalizeImportWithIds:(id)arg1 failedCount:(NSUInteger)arg2; // IMP: 0x0fa9f8
- (void)importFileURLs:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x0fac6c
- (void)scanImportDirectoryWithCompletion:(id /* block */)arg1; // IMP: 0x0fae20
- (void)presentSystemDocumentPickerFromViewController:(id)arg1 completion:(id /* block */)arg2; // IMP: 0x0fae70
- (void)documentPicker:(id)arg1 didPickDocumentsAtURLs:(id)arg2; // IMP: 0x0faf48
- (void)documentPickerWasCancelled:(id)arg1; // IMP: 0x0faf90
- (void)stopLocalServer; // IMP: 0x0faf98
- (void)handleClientSocket:(int)arg1; // IMP: 0x0fb010
- (void)openLocalSafariImporterWithCompletion:(id /* block */)arg1; // IMP: 0x0fb750
- (id)ioQueue; // IMP: 0x0fb9ec
- (void)setIoQueue:(id)arg1; // IMP: 0x0fb9f0
- (id)catalog; // IMP: 0x0fba0c
- (void)setCatalog:(id)arg1; // IMP: 0x0fba10
- (id)catalogById; // IMP: 0x0fba2c
- (void)setCatalogById:(id)arg1; // IMP: 0x0fba30
- (id /* block */)pendingPickerCompletion; // IMP: 0x0fba4c
- (void)setPendingPickerCompletion:(id /* block */)arg1; // IMP: 0x0fba50
- (id /* block */)pendingSafariCompletion; // IMP: 0x0fba54
- (void)setPendingSafariCompletion:(id /* block */)arg1; // IMP: 0x0fba58
- (int)serverFD; // IMP: 0x0fba5c
- (void)setServerFD:(int)arg1; // IMP: 0x0fba64
- (NSUInteger)bgTaskId; // IMP: 0x0fba6c
- (void)setBgTaskId:(NSUInteger)arg1; // IMP: 0x0fba70
- (id)serverStopTimer; // IMP: 0x0fba74
- (void)setServerStopTimer:(id)arg1; // IMP: 0x0fba78
@end

// Binary Class Addr: 0x882c58 | Module: TKKS/CardsAndHeaders | Size: 72 bytes
@interface TKKSCardMediaServer : NSObject <UIImagePickerControllerDelegate, UINavigationControllerDelegate, PHPickerViewControllerDelegate, WKURLSchemeHandler> {
@public
    int _photoServerFD; // +0x8 (4B)
    NSCache *_avatarMemCache; // +0x10 (8B)
    NSMutableDictionary *_avatarRegistry; // +0x18 (8B)
    NSObject<OS_dispatch_queue> *_mediaQueue; // +0x20 (8B)
    NSURLSession *_avatarSession; // +0x28 (8B)
    NSString *_pickingInstanceId; // +0x30 (8B)
    id /* block */ _pickingCompletion; // +0x38 (8B)
    NSUInteger _photoBgTask; // +0x40 (8B)
}
@property (nonatomic, strong) NSCache *avatarMemCache;
@property (nonatomic, strong) NSMutableDictionary *avatarRegistry;
@property (nonatomic, strong) NSObject<OS_dispatch_queue> *mediaQueue;
@property (nonatomic, strong) NSURLSession *avatarSession;
@property (nonatomic, copy) NSString *pickingInstanceId;
@property (nonatomic, copy) id /* block */ pickingCompletion;
@property (nonatomic) int photoServerFD;
@property (nonatomic) NSUInteger photoBgTask;
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
+ (id)shared; // IMP: 0x0f91c4
- (id)init; // IMP: 0x0f69c4
- (id)cardMediaRootDirectory; // IMP: 0x0f6aac
- (id)avatarDiskCacheDirectory; // IMP: 0x0f6b68
- (id)registerAvatarForKey:(id)arg1 urlString:(id)arg2 fallbackImage:(id)arg3 displayName:(id)arg4; // IMP: 0x0f6c24
- (void)webView:(id)arg1 startURLSchemeTask:(id)arg2; // IMP: 0x0f6da0
- (void)webView:(id)arg1 stopURLSchemeTask:(id)arg2; // IMP: 0x0f7090
- (id)saveImage:(id)arg1 forInstanceId:(id)arg2; // IMP: 0x0f7094
- (void)cleanupMediaForInstanceId:(id)arg1; // IMP: 0x0f72b4
- (void)finishPickingWithImages:(id)arg1; // IMP: 0x0f7350
- (void)stopPhotoServer; // IMP: 0x0f73f8
- (void)openLocalSafariPhotoUploaderMultiple:(BOOL)arg1; // IMP: 0x0f7464
- (void)pickMediaForInstanceId:(id)arg1 multiple:(BOOL)arg2 fromViewController:(id)arg3 completion:(id /* block */)arg4; // IMP: 0x0f76d0
- (void)imagePickerController:(id)arg1 didFinishPickingMediaWithInfo:(id)arg2; // IMP: 0x0f791c
- (void)imagePickerControllerDidCancel:(id)arg1; // IMP: 0x0f7990
- (void)picker:(id)arg1 didFinishPicking:(id)arg2; // IMP: 0x0f79cc
- (id)avatarMemCache; // IMP: 0x0f7b8c
- (void)setAvatarMemCache:(id)arg1; // IMP: 0x0f7b90
- (id)avatarRegistry; // IMP: 0x0f7bac
- (void)setAvatarRegistry:(id)arg1; // IMP: 0x0f7bb0
- (id)mediaQueue; // IMP: 0x0f7bcc
- (void)setMediaQueue:(id)arg1; // IMP: 0x0f7bd0
- (id)avatarSession; // IMP: 0x0f7bec
- (void)setAvatarSession:(id)arg1; // IMP: 0x0f7bf0
- (id)pickingInstanceId; // IMP: 0x0f7c0c
- (void)setPickingInstanceId:(id)arg1; // IMP: 0x0f7c10
- (id /* block */)pickingCompletion; // IMP: 0x0f7c14
- (void)setPickingCompletion:(id /* block */)arg1; // IMP: 0x0f7c18
- (int)photoServerFD; // IMP: 0x0f7c1c
- (void)setPhotoServerFD:(int)arg1; // IMP: 0x0f7c24
- (NSUInteger)photoBgTask; // IMP: 0x0f7c2c
- (void)setPhotoBgTask:(NSUInteger)arg1; // IMP: 0x0f7c30
@end

// Binary Class Addr: 0x882cd0 | Module: TKKS/Profile | Size: 48 bytes
@interface TKKSUserDetailExtensionItem : NSObject {
@public
    NSString *_title; // +0x8 (8B)
    NSString *_subtitle; // +0x10 (8B)
    NSString *_iconSymbol; // +0x18 (8B)
    NSString *_iconURL; // +0x20 (8B)
    NSInteger _cardType; // +0x28 (8B)
}
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *subtitle;
@property (nonatomic, copy) NSString *iconSymbol;
@property (nonatomic, copy) NSString *iconURL;
@property (nonatomic) NSInteger cardType;
- (id)title; // IMP: 0x17ff90
- (void)setTitle:(id)arg1; // IMP: 0x17ff94
- (id)subtitle; // IMP: 0x17ff98
- (void)setSubtitle:(id)arg1; // IMP: 0x17ff9c
- (id)iconSymbol; // IMP: 0x17ffa0
- (void)setIconSymbol:(id)arg1; // IMP: 0x17ffa4
- (id)iconURL; // IMP: 0x17ffa8
- (void)setIconURL:(id)arg1; // IMP: 0x17ffac
- (NSInteger)cardType; // IMP: 0x17ffb0
- (void)setCardType:(NSInteger)arg1; // IMP: 0x17ffb4
@end

// Binary Class Addr: 0x882cf8 | Module: TKKS/Profile | Size: 160 bytes
@interface TKKSUserDetailSnapshot : NSObject {
@public
    BOOL _hasStory; // +0x8 (1B)
    BOOL _canShowUrgeButton; // +0x9 (1B)
    BOOL _canShowMessageButton; // +0xa (1B)
    BOOL _canShowRecommendButton; // +0xb (1B)
    NSString *_userID; // +0x10 (8B)
    NSString *_nickname; // +0x18 (8B)
    NSString *_douyinID; // +0x20 (8B)
    NSString *_signature; // +0x28 (8B)
    NSDictionary *_signatureLinks; // +0x30 (8B)
    NSString *_avatarURL; // +0x38 (8B)
    UIImage *_avatarImage; // +0x40 (8B)
    NSString *_coverURL; // +0x48 (8B)
    NSArray *_tags; // +0x50 (8B)
    NSString *_praiseText; // +0x58 (8B)
    NSString *_followingText; // +0x60 (8B)
    NSString *_followerText; // +0x68 (8B)
    NSInteger _followStatus; // +0x70 (8B)
    NSInteger _followerStatus; // +0x78 (8B)
    NSString *_followButtonTitle; // +0x80 (8B)
    NSArray *_extensionItems; // +0x88 (8B)
    NSArray *_tabTitles; // +0x90 (8B)
    NSInteger _selectedTabIndex; // +0x98 (8B)
}
@property (nonatomic, copy) NSString *userID;
@property (nonatomic, copy) NSString *nickname;
@property (nonatomic, copy) NSString *douyinID;
@property (nonatomic, copy) NSString *signature;
@property (nonatomic, copy) NSDictionary *signatureLinks;
@property (nonatomic, copy) NSString *avatarURL;
@property (nonatomic, strong) UIImage *avatarImage;
@property (nonatomic, copy) NSString *coverURL;
@property (nonatomic) BOOL hasStory;
@property (nonatomic, copy) NSArray *tags;
@property (nonatomic, copy) NSString *praiseText;
@property (nonatomic, copy) NSString *followingText;
@property (nonatomic, copy) NSString *followerText;
@property (nonatomic) NSInteger followStatus;
@property (nonatomic) NSInteger followerStatus;
@property (nonatomic, copy) NSString *followButtonTitle;
@property (nonatomic) BOOL canShowUrgeButton;
@property (nonatomic) BOOL canShowMessageButton;
@property (nonatomic) BOOL canShowRecommendButton;
@property (nonatomic, copy) NSArray *extensionItems;
@property (nonatomic, copy) NSArray *tabTitles;
@property (nonatomic) NSInteger selectedTabIndex;
- (id)init; // IMP: 0x17ffdc
- (id)userID; // IMP: 0x1800a4
- (void)setUserID:(id)arg1; // IMP: 0x1800a8
- (id)nickname; // IMP: 0x1800ac
- (void)setNickname:(id)arg1; // IMP: 0x1800b0
- (id)douyinID; // IMP: 0x1800b4
- (void)setDouyinID:(id)arg1; // IMP: 0x1800b8
- (id)signature; // IMP: 0x1800bc
- (void)setSignature:(id)arg1; // IMP: 0x1800c0
- (id)signatureLinks; // IMP: 0x1800c4
- (void)setSignatureLinks:(id)arg1; // IMP: 0x1800c8
- (id)avatarURL; // IMP: 0x1800cc
- (void)setAvatarURL:(id)arg1; // IMP: 0x1800d0
- (id)avatarImage; // IMP: 0x1800d4
- (void)setAvatarImage:(id)arg1; // IMP: 0x1800d8
- (id)coverURL; // IMP: 0x1800f4
- (void)setCoverURL:(id)arg1; // IMP: 0x1800f8
- (BOOL)hasStory; // IMP: 0x1800fc
- (void)setHasStory:(BOOL)arg1; // IMP: 0x180100
- (id)tags; // IMP: 0x180104
- (void)setTags:(id)arg1; // IMP: 0x180108
- (id)praiseText; // IMP: 0x18010c
- (void)setPraiseText:(id)arg1; // IMP: 0x180110
- (id)followingText; // IMP: 0x180114
- (void)setFollowingText:(id)arg1; // IMP: 0x180118
- (id)followerText; // IMP: 0x18011c
- (void)setFollowerText:(id)arg1; // IMP: 0x180120
- (NSInteger)followStatus; // IMP: 0x180124
- (void)setFollowStatus:(NSInteger)arg1; // IMP: 0x180128
- (NSInteger)followerStatus; // IMP: 0x18012c
- (void)setFollowerStatus:(NSInteger)arg1; // IMP: 0x180130
- (id)followButtonTitle; // IMP: 0x180134
- (void)setFollowButtonTitle:(id)arg1; // IMP: 0x180138
- (BOOL)canShowUrgeButton; // IMP: 0x18013c
- (void)setCanShowUrgeButton:(BOOL)arg1; // IMP: 0x180140
- (BOOL)canShowMessageButton; // IMP: 0x180144
- (void)setCanShowMessageButton:(BOOL)arg1; // IMP: 0x180148
- (BOOL)canShowRecommendButton; // IMP: 0x18014c
- (void)setCanShowRecommendButton:(BOOL)arg1; // IMP: 0x180150
- (id)extensionItems; // IMP: 0x180154
- (void)setExtensionItems:(id)arg1; // IMP: 0x180158
- (id)tabTitles; // IMP: 0x18015c
- (void)setTabTitles:(id)arg1; // IMP: 0x180160
- (NSInteger)selectedTabIndex; // IMP: 0x180164
- (void)setSelectedTabIndex:(NSInteger)arg1; // IMP: 0x180168
@end

// Binary Class Addr: 0x882d48 | Module: TKKS/Profile | Size: 120 bytes
@interface TKKSUserDetailBackdropView : UIView {
@public
    BOOL _isLightBackdrop; // +0x8 (1B)
    BOOL _isTopLightBackdrop; // +0x9 (1B)
    BOOL _hasNotifiedLuminance; // +0xa (1B)
    NSInteger _detailStyle; // +0x10 (8B)
    id /* block */ _onBackdropLuminanceChanged; // +0x18 (8B)
    UIImageView *_ambientImageView; // +0x20 (8B)
    UIVisualEffectView *_ambientBlurView; // +0x28 (8B)
    UIView *_ambientScrimView; // +0x30 (8B)
    UIView *_heroContainerView; // +0x38 (8B)
    UIImageView *_heroCoverImageView; // +0x40 (8B)
    CAGradientLayer *_heroMaskLayer; // +0x48 (8B)
    CAGradientLayer *_heroLegibilityLayer; // +0x50 (8B)
    NSString *_appliedImageURL; // +0x58 (8B)
    UIImage *_loadedCoverImage; // +0x60 (8B)
    double _currentScrollOffset; // +0x68 (8B)
    double _lastSafeTop; // +0x70 (8B)
}
@property (nonatomic, strong) UIImageView *ambientImageView;
@property (nonatomic, strong) UIVisualEffectView *ambientBlurView;
@property (nonatomic, strong) UIView *ambientScrimView;
@property (nonatomic, strong) UIView *heroContainerView;
@property (nonatomic, strong) UIImageView *heroCoverImageView;
@property (nonatomic, strong) CAGradientLayer *heroMaskLayer;
@property (nonatomic, strong) CAGradientLayer *heroLegibilityLayer;
@property (nonatomic, copy) NSString *appliedImageURL;
@property (nonatomic, strong) UIImage *loadedCoverImage;
@property (nonatomic) BOOL isLightBackdrop;
@property (nonatomic) BOOL isTopLightBackdrop;
@property (nonatomic) BOOL hasNotifiedLuminance;
@property (nonatomic) double currentScrollOffset;
@property (nonatomic) double lastSafeTop;
@property (nonatomic) NSInteger detailStyle;
@property (nonatomic, copy) id /* block */ onBackdropLuminanceChanged;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x1801c4
- (void)setupLayers; // IMP: 0x180220
- (void)applyFallbackAura; // IMP: 0x180544
- (void)setDetailStyle:(NSInteger)arg1; // IMP: 0x180784
- (double)baseHeroHeightForSafeTop:(double)arg1; // IMP: 0x1807c0
- (void)layoutSubviews; // IMP: 0x1807fc
- (void)layoutHeroForOffset:(double)arg1 safeTop:(double)arg2; // IMP: 0x180838
- (void)updateScrollOffset:(double)arg1 safeAreaTop:(double)arg2; // IMP: 0x1809f0
- (void)applyDirectCoverImage:(id)arg1; // IMP: 0x180a20
- (void)applyCoverURL:(id)arg1 fallbackAvatarURL:(id)arg2; // IMP: 0x180ae8
- (void)evaluateLuminanceForImage:(id)arg1 isFallback:(BOOL)arg2; // IMP: 0x180c44
- (void)refreshAppearance; // IMP: 0x18111c
- (NSInteger)detailStyle; // IMP: 0x181138
- (BOOL)isLightBackdrop; // IMP: 0x181144
- (void)setIsLightBackdrop:(BOOL)arg1; // IMP: 0x181150
- (BOOL)isTopLightBackdrop; // IMP: 0x18115c
- (void)setIsTopLightBackdrop:(BOOL)arg1; // IMP: 0x181168
- (id /* block */)onBackdropLuminanceChanged; // IMP: 0x181174
- (void)setOnBackdropLuminanceChanged:(id /* block */)arg1; // IMP: 0x181180
- (id)ambientImageView; // IMP: 0x18118c
- (void)setAmbientImageView:(id)arg1; // IMP: 0x181198
- (id)ambientBlurView; // IMP: 0x1811c4
- (void)setAmbientBlurView:(id)arg1; // IMP: 0x1811d0
- (id)ambientScrimView; // IMP: 0x1811fc
- (void)setAmbientScrimView:(id)arg1; // IMP: 0x181208
- (id)heroContainerView; // IMP: 0x181234
- (void)setHeroContainerView:(id)arg1; // IMP: 0x181240
- (id)heroCoverImageView; // IMP: 0x18126c
- (void)setHeroCoverImageView:(id)arg1; // IMP: 0x181278
- (id)heroMaskLayer; // IMP: 0x1812a4
- (void)setHeroMaskLayer:(id)arg1; // IMP: 0x1812b0
- (id)heroLegibilityLayer; // IMP: 0x1812dc
- (void)setHeroLegibilityLayer:(id)arg1; // IMP: 0x1812e8
- (id)appliedImageURL; // IMP: 0x181314
- (void)setAppliedImageURL:(id)arg1; // IMP: 0x181320
- (id)loadedCoverImage; // IMP: 0x18132c
- (void)setLoadedCoverImage:(id)arg1; // IMP: 0x181338
- (BOOL)hasNotifiedLuminance; // IMP: 0x181364
- (void)setHasNotifiedLuminance:(BOOL)arg1; // IMP: 0x181370
- (double)currentScrollOffset; // IMP: 0x18137c
- (void)setCurrentScrollOffset:(double)arg1; // IMP: 0x181388
- (double)lastSafeTop; // IMP: 0x181394
- (void)setLastSafeTop:(double)arg1; // IMP: 0x1813a0
@end

// Binary Class Addr: 0x882d98 | Module: TKKS/Profile | Size: 128 bytes
@interface TKKSUserDetailNavBar : UIView {
@public
    BOOL _showsUrgePill; // +0x8 (1B)
    BOOL _lightBackdrop; // +0x9 (1B)
    id<TKKSUserDetailNavBarDelegate> _delegate; // +0x10 (8B)
    NSInteger _detailStyle; // +0x18 (8B)
    NSUInteger _hiddenElements; // +0x20 (8B)
    TKKSGlassCardView *_backGlass; // +0x28 (8B)
    UIButton *_backButton; // +0x30 (8B)
    UILabel *_collapsedTitleLabel; // +0x38 (8B)
    TKKSGlassCardView *_urgeGlass; // +0x40 (8B)
    UIButton *_urgeButton; // +0x48 (8B)
    TKKSGlassCardView *_starGlass; // +0x50 (8B)
    UIButton *_starButton; // +0x58 (8B)
    TKKSGlassCardView *_searchGlass; // +0x60 (8B)
    UIButton *_searchButton; // +0x68 (8B)
    TKKSGlassCardView *_moreGlass; // +0x70 (8B)
    UIButton *_moreButton; // +0x78 (8B)
}
@property (nonatomic, strong) TKKSGlassCardView *backGlass;
@property (nonatomic, strong) UIButton *backButton;
@property (nonatomic, strong) UILabel *collapsedTitleLabel;
@property (nonatomic, strong) TKKSGlassCardView *urgeGlass;
@property (nonatomic, strong) UIButton *urgeButton;
@property (nonatomic, strong) TKKSGlassCardView *starGlass;
@property (nonatomic, strong) UIButton *starButton;
@property (nonatomic, strong) TKKSGlassCardView *searchGlass;
@property (nonatomic, strong) UIButton *searchButton;
@property (nonatomic, strong) TKKSGlassCardView *moreGlass;
@property (nonatomic, strong) UIButton *moreButton;
@property (nonatomic) BOOL lightBackdrop;
@property (nonatomic, weak) id<TKKSUserDetailNavBarDelegate> delegate;
@property (nonatomic) NSInteger detailStyle;
@property (nonatomic) BOOL showsUrgePill;
@property (nonatomic) NSUInteger hiddenElements;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x1814ec
- (void)setupUI; // IMP: 0x181548
- (void)setDetailStyle:(NSInteger)arg1; // IMP: 0x181950
- (void)setShowsUrgePill:(BOOL)arg1; // IMP: 0x18197c
- (void)setHiddenElements:(NSUInteger)arg1; // IMP: 0x1819a8
- (void)updateControlVisibility; // IMP: 0x1819d4
- (void)updateUrgeVisibility; // IMP: 0x181a3c
- (void)setCollapsedTitle:(id)arg1 progress:(double)arg2; // IMP: 0x181a8c
- (void)setLightBackdrop:(BOOL)arg1; // IMP: 0x181af8
- (void)applyInkColors; // IMP: 0x181b40
- (void)refreshAppearance; // IMP: 0x181c14
- (void)layoutSubviews; // IMP: 0x181c7c
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x181eb8
- (void)tapBack; // IMP: 0x181ef8
- (void)tapUrge; // IMP: 0x181f24
- (void)tapStar; // IMP: 0x181f50
- (void)tapSearch; // IMP: 0x181fb4
- (void)tapMore; // IMP: 0x181fe0
- (id)delegate; // IMP: 0x18200c
- (void)setDelegate:(id)arg1; // IMP: 0x182028
- (NSInteger)detailStyle; // IMP: 0x182038
- (BOOL)showsUrgePill; // IMP: 0x182044
- (NSUInteger)hiddenElements; // IMP: 0x182050
- (id)backGlass; // IMP: 0x18205c
- (void)setBackGlass:(id)arg1; // IMP: 0x182068
- (id)backButton; // IMP: 0x182094
- (void)setBackButton:(id)arg1; // IMP: 0x1820a0
- (id)collapsedTitleLabel; // IMP: 0x1820cc
- (void)setCollapsedTitleLabel:(id)arg1; // IMP: 0x1820d8
- (id)urgeGlass; // IMP: 0x182104
- (void)setUrgeGlass:(id)arg1; // IMP: 0x182110
- (id)urgeButton; // IMP: 0x18213c
- (void)setUrgeButton:(id)arg1; // IMP: 0x182148
- (id)starGlass; // IMP: 0x182174
- (void)setStarGlass:(id)arg1; // IMP: 0x182180
- (id)starButton; // IMP: 0x1821ac
- (void)setStarButton:(id)arg1; // IMP: 0x1821b8
- (id)searchGlass; // IMP: 0x1821e4
- (void)setSearchGlass:(id)arg1; // IMP: 0x1821f0
- (id)searchButton; // IMP: 0x18221c
- (void)setSearchButton:(id)arg1; // IMP: 0x182228
- (id)moreGlass; // IMP: 0x182254
- (void)setMoreGlass:(id)arg1; // IMP: 0x182260
- (id)moreButton; // IMP: 0x18228c
- (void)setMoreButton:(id)arg1; // IMP: 0x182298
- (BOOL)lightBackdrop; // IMP: 0x1822c4
@end

// Binary Class Addr: 0x882e10 | Module: TKKS/Profile | Size: 64 bytes
@interface TKKSUserDetailBioView : UIControl {
@public
    UITextView *_bioTextView; // +0x8 (8B)
    NSURL *_trackingMentionURL; // +0x10 (8B)
    CGPoint _trackingOrigin; // +0x18 (16B)
    double _measuredWidth; // +0x28 (8B)
    double _measuredHeight; // +0x30 (8B)
    id /* block */ _openMention; // +0x38 (8B)
}
@property (nonatomic, copy) NSAttributedString *attributedText;
@property (nonatomic, copy) id /* block */ openMention;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x1823a8
- (id)attributedText; // IMP: 0x182504
- (void)setAttributedText:(id)arg1; // IMP: 0x182514
- (double)wrappedHeightForWidth:(double)arg1; // IMP: 0x182594
- (BOOL)bioGlyphIsVisible:(NSUInteger)arg1; // IMP: 0x182628
- (id)mentionURLAtPoint:(CGPoint)arg1; // IMP: 0x182694
- (BOOL)pointInside:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x1827d0
- (BOOL)beginTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x18282c
- (BOOL)continueTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x18287c
- (void)endTrackingWithTouch:(id)arg1 withEvent:(id)arg2; // IMP: 0x1828b4
- (void)cancelTrackingWithEvent:(id)arg1; // IMP: 0x18296c
- (id)accessibilityCustomActions; // IMP: 0x1829c0
- (id /* block */)openMention; // IMP: 0x182afc
- (void)setOpenMention:(id /* block */)arg1; // IMP: 0x182b08
@end

// Binary Class Addr: 0x882e60 | Module: TKKS/Profile | Size: 496 bytes
@interface TKKSUserDetailHeaderView : UIView {
@public
    BOOL _lightBackdrop; // +0x8 (1B)
    id<TKKSUserDetailHeaderDelegate> _delegate; // +0x10 (8B)
    NSInteger _detailStyle; // +0x18 (8B)
    NSInteger _syncedProfileMode; // +0x20 (8B)
    TKKSUserDetailSnapshot *_snapshot; // +0x28 (8B)
    NSString *_appliedUserID; // +0x30 (8B)
    NSString *_appliedAvatarURL; // +0x38 (8B)
    NSString *_lastContentSignature; // +0x40 (8B)
    TKKSGlassCardView *_bentoCard; // +0x48 (8B)
    TKKSGlassCardView *_syncBackDeck1; // +0x50 (8B)
    TKKSGlassCardView *_syncBackDeck2; // +0x58 (8B)
    TKKSGlassCardView *_syncSecondTier; // +0x60 (8B)
    UIView *_syncPolaroidMat; // +0x68 (8B)
    UIView *_syncVinylDisc; // +0x70 (8B)
    UIView *_syncVinylCenter; // +0x78 (8B)
    UILabel *_syncStampLabel; // +0x80 (8B)
    CAShapeLayer *_syncDashLayer; // +0x88 (8B)
    UIView *_syncBarcodeView; // +0x90 (8B)
    UILabel *_syncSpineLabel; // +0x98 (8B)
    UIView *_syncFilmTop; // +0xa0 (8B)
    UIView *_syncFilmBottom; // +0xa8 (8B)
    UIView *_syncHairline; // +0xb0 (8B)
    UILabel *_syncHudTop; // +0xb8 (8B)
    UILabel *_syncHudRuler; // +0xc0 (8B)
    CAShapeLayer *_syncLeicaBrackets; // +0xc8 (8B)
    UIView *_syncGalleryPillar; // +0xd0 (8B)
    CAGradientLayer *_syncGalleryGrad; // +0xd8 (8B)
    UILabel *_syncSongSeal; // +0xe0 (8B)
    UIView *_syncSongBar; // +0xe8 (8B)
    UIView *_syncDarkIsland; // +0xf0 (8B)
    UIView *_syncPolaroidBack; // +0xf8 (8B)
    UILabel *_syncBadgePill; // +0x100 (8B)
    UIView *_syncAuroraHalo; // +0x108 (8B)
    CAGradientLayer *_syncAuroraGrad; // +0x110 (8B)
    UIControl *_avatarControl; // +0x118 (8B)
    CAGradientLayer *_storyRingLayer; // +0x120 (8B)
    CAShapeLayer *_storyRingMask; // +0x128 (8B)
    UIImageView *_avatarImageView; // +0x130 (8B)
    UILabel *_nicknameLabel; // +0x138 (8B)
    UIButton *_douyinIDButton; // +0x140 (8B)
    TKKSUserDetailBioView *_bioView; // +0x148 (8B)
    UIView *_tagsContainerView; // +0x150 (8B)
    NSMutableArray *_tagLabels; // +0x158 (8B)
    TKKSGlassCardView *_inlineUrgeGlass; // +0x160 (8B)
    UIButton *_inlineUrgeButton; // +0x168 (8B)
    TKKSGlassCardView *_cinemaActionDock; // +0x170 (8B)
    TKKSGlassCardView *_statsGlassBar; // +0x178 (8B)
    TKKSOrbitalRimGlowView *_statsOrbitalGlowView; // +0x180 (8B)
    UIView *_statsInnerStrip; // +0x188 (8B)
    NSArray *_statControls; // +0x190 (8B)
    NSArray *_statNumLabels; // +0x198 (8B)
    NSArray *_statTitleLabels; // +0x1a0 (8B)
    NSArray *_statDividers; // +0x1a8 (8B)
    TKKSGlassCardView *_followGlass; // +0x1b0 (8B)
    UIButton *_followButton; // +0x1b8 (8B)
    TKKSGlassCardView *_messageGlass; // +0x1c0 (8B)
    UIButton *_messageButton; // +0x1c8 (8B)
    TKKSGlassCardView *_auxGlass; // +0x1d0 (8B)
    UIButton *_auxButton; // +0x1d8 (8B)
    TKKSGlassCardView *_extensionGlass; // +0x1e0 (8B)
    UIButton *_extensionButton; // +0x1e8 (8B)
}
@property (nonatomic, strong) TKKSUserDetailSnapshot *snapshot;
@property (nonatomic) BOOL lightBackdrop;
@property (nonatomic, copy) NSString *appliedUserID;
@property (nonatomic, copy) NSString *appliedAvatarURL;
@property (nonatomic, copy) NSString *lastContentSignature;
@property (nonatomic, strong) TKKSGlassCardView *bentoCard;
@property (nonatomic, strong) TKKSGlassCardView *syncBackDeck1;
@property (nonatomic, strong) TKKSGlassCardView *syncBackDeck2;
@property (nonatomic, strong) TKKSGlassCardView *syncSecondTier;
@property (nonatomic, strong) UIView *syncPolaroidMat;
@property (nonatomic, strong) UIView *syncVinylDisc;
@property (nonatomic, strong) UIView *syncVinylCenter;
@property (nonatomic, strong) UILabel *syncStampLabel;
@property (nonatomic, strong) CAShapeLayer *syncDashLayer;
@property (nonatomic, strong) UIView *syncBarcodeView;
@property (nonatomic, strong) UILabel *syncSpineLabel;
@property (nonatomic, strong) UIView *syncFilmTop;
@property (nonatomic, strong) UIView *syncFilmBottom;
@property (nonatomic, strong) UIView *syncHairline;
@property (nonatomic, strong) UILabel *syncHudTop;
@property (nonatomic, strong) UILabel *syncHudRuler;
@property (nonatomic, strong) CAShapeLayer *syncLeicaBrackets;
@property (nonatomic, strong) UIView *syncGalleryPillar;
@property (nonatomic, strong) CAGradientLayer *syncGalleryGrad;
@property (nonatomic, strong) UILabel *syncSongSeal;
@property (nonatomic, strong) UIView *syncSongBar;
@property (nonatomic, strong) UIView *syncDarkIsland;
@property (nonatomic, strong) UIView *syncPolaroidBack;
@property (nonatomic, strong) UILabel *syncBadgePill;
@property (nonatomic, strong) UIView *syncAuroraHalo;
@property (nonatomic, strong) CAGradientLayer *syncAuroraGrad;
@property (nonatomic, strong) UIControl *avatarControl;
@property (nonatomic, strong) CAGradientLayer *storyRingLayer;
@property (nonatomic, strong) CAShapeLayer *storyRingMask;
@property (nonatomic, strong) UIImageView *avatarImageView;
@property (nonatomic, strong) UILabel *nicknameLabel;
@property (nonatomic, strong) UIButton *douyinIDButton;
@property (nonatomic, strong) TKKSUserDetailBioView *bioView;
@property (nonatomic, strong) UIView *tagsContainerView;
@property (nonatomic, strong) NSMutableArray *tagLabels;
@property (nonatomic, strong) TKKSGlassCardView *inlineUrgeGlass;
@property (nonatomic, strong) UIButton *inlineUrgeButton;
@property (nonatomic, strong) TKKSGlassCardView *cinemaActionDock;
@property (nonatomic, strong) TKKSGlassCardView *statsGlassBar;
@property (nonatomic, strong) TKKSOrbitalRimGlowView *statsOrbitalGlowView;
@property (nonatomic, strong) UIView *statsInnerStrip;
@property (nonatomic, strong) NSArray *statControls;
@property (nonatomic, strong) NSArray *statNumLabels;
@property (nonatomic, strong) NSArray *statTitleLabels;
@property (nonatomic, strong) NSArray *statDividers;
@property (nonatomic, strong) TKKSGlassCardView *followGlass;
@property (nonatomic, strong) UIButton *followButton;
@property (nonatomic, strong) TKKSGlassCardView *messageGlass;
@property (nonatomic, strong) UIButton *messageButton;
@property (nonatomic, strong) TKKSGlassCardView *auxGlass;
@property (nonatomic, strong) UIButton *auxButton;
@property (nonatomic, strong) TKKSGlassCardView *extensionGlass;
@property (nonatomic, strong) UIButton *extensionButton;
@property (nonatomic, weak) id<TKKSUserDetailHeaderDelegate> delegate;
@property (nonatomic) NSInteger detailStyle;
@property (nonatomic) NSInteger syncedProfileMode;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x182c90
- (void)setupSubviews; // IMP: 0x182d24
- (void)setDetailStyle:(NSInteger)arg1; // IMP: 0x1838c0
- (void)setLightBackdrop:(BOOL)arg1; // IMP: 0x1838f8
- (void)refreshAppearance; // IMP: 0x183974
- (void)applySnapshot:(id)arg1; // IMP: 0x1839d8
- (void)rebuildTagLabels; // IMP: 0x1842d0
- (void)setSyncedProfileMode:(NSInteger)arg1; // IMP: 0x184438
- (BOOL)usesExtendedSyncedLayout; // IMP: 0x184470
- (void)ensureSyncDecorViews; // IMP: 0x18449c
- (void)applyThemeAndTypography; // IMP: 0x1852a0
- (double)layoutTagsInWidth:(double)arg1 centered:(BOOL)arg2 dryRun:(BOOL)arg3; // IMP: 0x186c34
- (double)preferredHeightForWidth:(double)arg1 safeAreaTop:(double)arg2; // IMP: 0x18704c
- (void)layoutAvatarInFrame:(CGRect)arg1; // IMP: 0x187238
- (void)layoutActionButtonsInRect:(CGRect)arg1; // IMP: 0x187330
- (void)layoutThreeColumnStatsInRect:(CGRect)arg1; // IMP: 0x187498
- (void)layoutSubviews; // IMP: 0x18761c
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x187d70
- (double)layoutSyncedExtendedForWidth:(double)arg1 navBottom:(double)arg2 applyFrames:(BOOL)arg3; // IMP: 0x187efc
- (void)tapAvatar; // IMP: 0x189820
- (void)tapDouyinID; // IMP: 0x18984c
- (void)tapStat:(id)arg1; // IMP: 0x1898c4
- (void)tapFollow; // IMP: 0x189904
- (void)tapMessage; // IMP: 0x189930
- (void)tapUrge; // IMP: 0x18995c
- (void)tapAux; // IMP: 0x189988
- (void)tapExtension; // IMP: 0x189a00
- (id)delegate; // IMP: 0x189a78
- (void)setDelegate:(id)arg1; // IMP: 0x189a94
- (NSInteger)detailStyle; // IMP: 0x189aa4
- (NSInteger)syncedProfileMode; // IMP: 0x189ab0
- (id)snapshot; // IMP: 0x189abc
- (void)setSnapshot:(id)arg1; // IMP: 0x189ac8
- (BOOL)lightBackdrop; // IMP: 0x189af4
- (id)appliedUserID; // IMP: 0x189b00
- (void)setAppliedUserID:(id)arg1; // IMP: 0x189b0c
- (id)appliedAvatarURL; // IMP: 0x189b18
- (void)setAppliedAvatarURL:(id)arg1; // IMP: 0x189b24
- (id)lastContentSignature; // IMP: 0x189b30
- (void)setLastContentSignature:(id)arg1; // IMP: 0x189b3c
- (id)bentoCard; // IMP: 0x189b48
- (void)setBentoCard:(id)arg1; // IMP: 0x189b54
- (id)syncBackDeck1; // IMP: 0x189b80
- (void)setSyncBackDeck1:(id)arg1; // IMP: 0x189b8c
- (id)syncBackDeck2; // IMP: 0x189bb8
- (void)setSyncBackDeck2:(id)arg1; // IMP: 0x189bc4
- (id)syncSecondTier; // IMP: 0x189bf0
- (void)setSyncSecondTier:(id)arg1; // IMP: 0x189bfc
- (id)syncPolaroidMat; // IMP: 0x189c28
- (void)setSyncPolaroidMat:(id)arg1; // IMP: 0x189c34
- (id)syncVinylDisc; // IMP: 0x189c60
- (void)setSyncVinylDisc:(id)arg1; // IMP: 0x189c6c
- (id)syncVinylCenter; // IMP: 0x189c98
- (void)setSyncVinylCenter:(id)arg1; // IMP: 0x189ca4
- (id)syncStampLabel; // IMP: 0x189cd0
- (void)setSyncStampLabel:(id)arg1; // IMP: 0x189cdc
- (id)syncDashLayer; // IMP: 0x189d08
- (void)setSyncDashLayer:(id)arg1; // IMP: 0x189d14
- (id)syncBarcodeView; // IMP: 0x189d40
- (void)setSyncBarcodeView:(id)arg1; // IMP: 0x189d4c
- (id)syncSpineLabel; // IMP: 0x189d78
- (void)setSyncSpineLabel:(id)arg1; // IMP: 0x189d84
- (id)syncFilmTop; // IMP: 0x189db0
- (void)setSyncFilmTop:(id)arg1; // IMP: 0x189dbc
- (id)syncFilmBottom; // IMP: 0x189de8
- (void)setSyncFilmBottom:(id)arg1; // IMP: 0x189df4
- (id)syncHairline; // IMP: 0x189e20
- (void)setSyncHairline:(id)arg1; // IMP: 0x189e2c
- (id)syncHudTop; // IMP: 0x189e58
- (void)setSyncHudTop:(id)arg1; // IMP: 0x189e64
- (id)syncHudRuler; // IMP: 0x189e90
- (void)setSyncHudRuler:(id)arg1; // IMP: 0x189e9c
- (id)syncLeicaBrackets; // IMP: 0x189ec8
- (void)setSyncLeicaBrackets:(id)arg1; // IMP: 0x189ed4
- (id)syncGalleryPillar; // IMP: 0x189f00
- (void)setSyncGalleryPillar:(id)arg1; // IMP: 0x189f0c
- (id)syncGalleryGrad; // IMP: 0x189f38
- (void)setSyncGalleryGrad:(id)arg1; // IMP: 0x189f44
- (id)syncSongSeal; // IMP: 0x189f70
- (void)setSyncSongSeal:(id)arg1; // IMP: 0x189f7c
- (id)syncSongBar; // IMP: 0x189fa8
- (void)setSyncSongBar:(id)arg1; // IMP: 0x189fb4
- (id)syncDarkIsland; // IMP: 0x189fe0
- (void)setSyncDarkIsland:(id)arg1; // IMP: 0x189fec
- (id)syncPolaroidBack; // IMP: 0x18a018
- (void)setSyncPolaroidBack:(id)arg1; // IMP: 0x18a024
- (id)syncBadgePill; // IMP: 0x18a050
- (void)setSyncBadgePill:(id)arg1; // IMP: 0x18a05c
- (id)syncAuroraHalo; // IMP: 0x18a088
- (void)setSyncAuroraHalo:(id)arg1; // IMP: 0x18a094
- (id)syncAuroraGrad; // IMP: 0x18a0c0
- (void)setSyncAuroraGrad:(id)arg1; // IMP: 0x18a0cc
- (id)avatarControl; // IMP: 0x18a0f8
- (void)setAvatarControl:(id)arg1; // IMP: 0x18a104
- (id)storyRingLayer; // IMP: 0x18a130
- (void)setStoryRingLayer:(id)arg1; // IMP: 0x18a13c
- (id)storyRingMask; // IMP: 0x18a168
- (void)setStoryRingMask:(id)arg1; // IMP: 0x18a174
- (id)avatarImageView; // IMP: 0x18a1a0
- (void)setAvatarImageView:(id)arg1; // IMP: 0x18a1ac
- (id)nicknameLabel; // IMP: 0x18a1d8
- (void)setNicknameLabel:(id)arg1; // IMP: 0x18a1e4
- (id)douyinIDButton; // IMP: 0x18a210
- (void)setDouyinIDButton:(id)arg1; // IMP: 0x18a21c
- (id)bioView; // IMP: 0x18a248
- (void)setBioView:(id)arg1; // IMP: 0x18a254
- (id)tagsContainerView; // IMP: 0x18a280
- (void)setTagsContainerView:(id)arg1; // IMP: 0x18a28c
- (id)tagLabels; // IMP: 0x18a2b8
- (void)setTagLabels:(id)arg1; // IMP: 0x18a2c4
- (id)inlineUrgeGlass; // IMP: 0x18a2f0
- (void)setInlineUrgeGlass:(id)arg1; // IMP: 0x18a2fc
- (id)inlineUrgeButton; // IMP: 0x18a328
- (void)setInlineUrgeButton:(id)arg1; // IMP: 0x18a334
- (id)cinemaActionDock; // IMP: 0x18a360
- (void)setCinemaActionDock:(id)arg1; // IMP: 0x18a36c
- (id)statsGlassBar; // IMP: 0x18a398
- (void)setStatsGlassBar:(id)arg1; // IMP: 0x18a3a4
- (id)statsOrbitalGlowView; // IMP: 0x18a3d0
- (void)setStatsOrbitalGlowView:(id)arg1; // IMP: 0x18a3dc
- (id)statsInnerStrip; // IMP: 0x18a408
- (void)setStatsInnerStrip:(id)arg1; // IMP: 0x18a414
- (id)statControls; // IMP: 0x18a440
- (void)setStatControls:(id)arg1; // IMP: 0x18a44c
- (id)statNumLabels; // IMP: 0x18a478
- (void)setStatNumLabels:(id)arg1; // IMP: 0x18a484
- (id)statTitleLabels; // IMP: 0x18a4b0
- (void)setStatTitleLabels:(id)arg1; // IMP: 0x18a4bc
- (id)statDividers; // IMP: 0x18a4e8
- (void)setStatDividers:(id)arg1; // IMP: 0x18a4f4
- (id)followGlass; // IMP: 0x18a520
- (void)setFollowGlass:(id)arg1; // IMP: 0x18a52c
- (id)followButton; // IMP: 0x18a558
- (void)setFollowButton:(id)arg1; // IMP: 0x18a564
- (id)messageGlass; // IMP: 0x18a590
- (void)setMessageGlass:(id)arg1; // IMP: 0x18a59c
- (id)messageButton; // IMP: 0x18a5c8
- (void)setMessageButton:(id)arg1; // IMP: 0x18a5d4
- (id)auxGlass; // IMP: 0x18a600
- (void)setAuxGlass:(id)arg1; // IMP: 0x18a60c
- (id)auxButton; // IMP: 0x18a638
- (void)setAuxButton:(id)arg1; // IMP: 0x18a644
- (id)extensionGlass; // IMP: 0x18a670
- (void)setExtensionGlass:(id)arg1; // IMP: 0x18a67c
- (id)extensionButton; // IMP: 0x18a6a8
- (void)setExtensionButton:(id)arg1; // IMP: 0x18a6b4
@end

// Binary Class Addr: 0x882e88 | Module: TKKS/Profile | Size: 8 bytes
@interface TKKSProfileLayoutCatalog : NSObject {
@public
}
+ (id)allSpecs; // IMP: 0x170b34
+ (id)specForMode:(NSInteger)arg1; // IMP: 0x170b80
@end

// Binary Class Addr: 0x882ed8 | Module: TKKS/Profile | Size: 56 bytes
@interface TKKSUserDetailExtensionPopoverView : UIView {
@public
    BOOL _isDismissing; // +0x8 (1B)
    id /* block */ _onSelectIndex; // +0x10 (8B)
    id /* block */ _onDismiss; // +0x18 (8B)
    UIControl *_dimDismissControl; // +0x20 (8B)
    TKKSGlassCardView *_cardView; // +0x28 (8B)
    UIScrollView *_listScrollView; // +0x30 (8B)
}
@property (nonatomic, strong) UIControl *dimDismissControl;
@property (nonatomic, strong) TKKSGlassCardView *cardView;
@property (nonatomic, strong) UIScrollView *listScrollView;
@property (nonatomic) BOOL isDismissing;
@property (nonatomic, copy) id /* block */ onSelectIndex;
@property (nonatomic, copy) id /* block */ onDismiss;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x18aa64
- (void)presentInView:(id)arg1 anchorRect:(CGRect)arg2 items:(id)arg3 lightBackdrop:(BOOL)arg4; // IMP: 0x18ab30
- (void)handleRowTouchDown:(id)arg1; // IMP: 0x18b6b8
- (void)handleRowTouchReset:(id)arg1; // IMP: 0x18b710
- (void)handleRowTap:(id)arg1; // IMP: 0x18b768
- (void)handleOutsideTap; // IMP: 0x18b7bc
- (void)dismissAnimated:(BOOL)arg1; // IMP: 0x18b7c4
- (id /* block */)onSelectIndex; // IMP: 0x18b87c
- (void)setOnSelectIndex:(id /* block */)arg1; // IMP: 0x18b888
- (id /* block */)onDismiss; // IMP: 0x18b894
- (void)setOnDismiss:(id /* block */)arg1; // IMP: 0x18b8a0
- (id)dimDismissControl; // IMP: 0x18b8ac
- (void)setDimDismissControl:(id)arg1; // IMP: 0x18b8b8
- (id)cardView; // IMP: 0x18b8e4
- (void)setCardView:(id)arg1; // IMP: 0x18b8f0
- (id)listScrollView; // IMP: 0x18b91c
- (void)setListScrollView:(id)arg1; // IMP: 0x18b928
- (BOOL)isDismissing; // IMP: 0x18b954
- (void)setIsDismissing:(BOOL)arg1; // IMP: 0x18b960
@end

// Binary Class Addr: 0x882f28 | Module: TKKS/CardsAndHeaders | Size: 32 bytes
@interface TKKSOrbitBubbleNode : UIControl {
@public
    UIView *_haloView; // +0x8 (8B)
    UIImageView *_avatarView; // +0x10 (8B)
    TKKSSkylightAvatarItem *_item; // +0x18 (8B)
}
@property (nonatomic, strong) UIView *haloView;
@property (nonatomic, strong) UIImageView *avatarView;
@property (nonatomic, strong) TKKSSkylightAvatarItem *item;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x18d950
- (void)layoutSubviews; // IMP: 0x18db24
- (id)haloView; // IMP: 0x18dc30
- (void)setHaloView:(id)arg1; // IMP: 0x18dc3c
- (id)avatarView; // IMP: 0x18dc68
- (void)setAvatarView:(id)arg1; // IMP: 0x18dc74
- (id)item; // IMP: 0x18dca0
- (void)setItem:(id)arg1; // IMP: 0x18dcac
@end

// Binary Class Addr: 0x882f78 | Module: TKKS/Profile | Size: 80 bytes
@interface TKKSWaveAvatarHeaderView : UIView {
@public
    BOOL _isDragging; // +0x8 (1B)
    id /* block */ _onTapAvatar; // +0x10 (8B)
    CAShapeLayer *_orbitRingLayer; // +0x18 (8B)
    NSMutableArray *_nodes; // +0x20 (8B)
    CADisplayLink *_displayLink; // +0x28 (8B)
    double _lastTimestamp; // +0x30 (8B)
    double _orbitAngle; // +0x38 (8B)
    double _angularVelocity; // +0x40 (8B)
    NSString *_lastAvatarSignature; // +0x48 (8B)
}
@property (nonatomic, strong) CAShapeLayer *orbitRingLayer;
@property (nonatomic, strong) NSMutableArray *nodes;
@property (nonatomic, strong) CADisplayLink *displayLink;
@property (nonatomic) double lastTimestamp;
@property (nonatomic) double orbitAngle;
@property (nonatomic) double angularVelocity;
@property (nonatomic) BOOL isDragging;
@property (nonatomic, copy) NSString *lastAvatarSignature;
@property (nonatomic, copy) id /* block */ onTapAvatar;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x18dd04
- (id)hitTest:(CGPoint)arg1 withEvent:(id)arg2; // IMP: 0x18de58
- (void)dealloc; // IMP: 0x18dfe8
- (void)handlePan:(id)arg1; // IMP: 0x18e020
- (void)updateWithAvatars:(id)arg1; // IMP: 0x18e0f0
- (void)handleNodeTap:(id)arg1; // IMP: 0x18e44c
- (void)startAnimating; // IMP: 0x18e4d0
- (void)stopAnimating; // IMP: 0x18e5d0
- (void)didMoveToWindow; // IMP: 0x18e60c
- (void)tick:(id)arg1; // IMP: 0x18e670
- (void)layoutSubviews; // IMP: 0x18e778
- (void)updateOrbitRingPath; // IMP: 0x18e7b4
- (void)layoutOrbitNodes; // IMP: 0x18e8d8
- (id /* block */)onTapAvatar; // IMP: 0x18eae8
- (void)setOnTapAvatar:(id /* block */)arg1; // IMP: 0x18eaf4
- (id)orbitRingLayer; // IMP: 0x18eb00
- (void)setOrbitRingLayer:(id)arg1; // IMP: 0x18eb0c
- (id)nodes; // IMP: 0x18eb38
- (void)setNodes:(id)arg1; // IMP: 0x18eb44
- (id)displayLink; // IMP: 0x18eb70
- (void)setDisplayLink:(id)arg1; // IMP: 0x18eb7c
- (double)lastTimestamp; // IMP: 0x18eba8
- (void)setLastTimestamp:(double)arg1; // IMP: 0x18ebb4
- (double)orbitAngle; // IMP: 0x18ebc0
- (void)setOrbitAngle:(double)arg1; // IMP: 0x18ebcc
- (double)angularVelocity; // IMP: 0x18ebd8
- (void)setAngularVelocity:(double)arg1; // IMP: 0x18ebe4
- (BOOL)isDragging; // IMP: 0x18ebf0
- (void)setIsDragging:(BOOL)arg1; // IMP: 0x18ebfc
- (id)lastAvatarSignature; // IMP: 0x18ec08
- (void)setLastAvatarSignature:(id)arg1; // IMP: 0x18ec14
@end

// Binary Class Addr: 0x882fa0 | Module: TKKS/Core | Size: 32 bytes
@interface TKKSImageLoader : NSObject {
@public
    NSCache *_cache; // +0x8 (8B)
    NSString *_diskCacheDir; // +0x10 (8B)
    NSObject<OS_dispatch_queue> *_diskIOQueue; // +0x18 (8B)
}
@property (nonatomic, strong) NSCache *cache;
@property (nonatomic, copy) NSString *diskCacheDir;
@property (nonatomic, strong) NSObject<OS_dispatch_queue> *diskIOQueue;
+ (id)shared; // IMP: 0x13cb58
+ (id)cachedDouyinImageForURLString:(id)arg1; // IMP: 0x13cba4
+ (id)softAvatarPlaceholderOfSize:(CGSize)arg1; // IMP: 0x13cf3c
+ (id)monogramAvatarForTitle:(id)arg1 size:(CGSize)arg2; // IMP: 0x13d038
+ (id)pastelArtworkForIndex:(NSUInteger)arg1 size:(CGSize)arg2; // IMP: 0x13d38c
- (id)init; // IMP: 0x13c1c0
- (id)stableCacheKeyForURLString:(id)arg1; // IMP: 0x13c28c
- (id)diskPathForStableKey:(id)arg1; // IMP: 0x13c2f4
- (void)loadURL:(id)arg1 placeholder:(id)arg2 title:(id)arg3 intoImageView:(id)arg4; // IMP: 0x13c3c8
- (void)loadURL:(id)arg1 placeholder:(id)arg2 title:(id)arg3 intoImageView:(id)arg4 completion:(id /* block */)arg5; // IMP: 0x13c3d0
- (id)cache; // IMP: 0x13c85c
- (void)setCache:(id)arg1; // IMP: 0x13c860
- (id)diskCacheDir; // IMP: 0x13c87c
- (void)setDiskCacheDir:(id)arg1; // IMP: 0x13c880
- (id)diskIOQueue; // IMP: 0x13c884
- (void)setDiskIOQueue:(id)arg1; // IMP: 0x13c888
@end

// Binary Class Addr: 0x882ff0 | Module: TKKS/CardsAndHeaders | Size: 144 bytes
@interface TKPureCardViewState : NSObject {
@public
    BOOL _originalClips; // +0x8 (1B)
    BOOL _applying; // +0x9 (1B)
    BOOL _moved; // +0xa (1B)
    BOOL _rounding; // +0xb (1B)
    BOOL _coloring; // +0xc (1B)
    BOOL _positioning; // +0xd (1B)
    UIView *_view; // +0x10 (8B)
    CALayer *_layer; // +0x18 (8B)
    double _radius; // +0x20 (8B)
    double _originalRadius; // +0x28 (8B)
    NSUInteger _originalCorners; // +0x30 (8B)
    NSString *_originalCurve; // +0x38 (8B)
    UIColor *_originalColor; // +0x40 (8B)
    UIColor *_appliedColor; // +0x48 (8B)
    CGRect _originalFrame; // +0x50 (32B)
    CGRect _appliedFrame; // +0x70 (32B)
}
@property (nonatomic, weak) UIView *view;
@property (nonatomic, strong) CALayer *layer;
@property (nonatomic) double radius;
@property (nonatomic) double originalRadius;
@property (nonatomic) BOOL originalClips;
@property (nonatomic) NSUInteger originalCorners;
@property (nonatomic, copy) NSString *originalCurve;
@property (nonatomic) BOOL applying;
@property (nonatomic, strong) UIColor *originalColor;
@property (nonatomic, strong) UIColor *appliedColor;
@property (nonatomic) CGRect originalFrame;
@property (nonatomic) CGRect appliedFrame;
@property (nonatomic) BOOL moved;
@property (nonatomic) BOOL rounding;
@property (nonatomic) BOOL coloring;
@property (nonatomic) BOOL positioning;
- (void)applyCorners; // IMP: 0x18ed04
- (void)observeValueForKeyPath:(id)arg1 ofObject:(id)arg2 change:(id)arg3 context:(void *)arg4; // IMP: 0x18ee68
- (void)roundWithRadius:(double)arg1; // IMP: 0x18ef34
- (void)stopObserving; // IMP: 0x18f070
- (void)restoreUnusedProperties; // IMP: 0x18f10c
- (void)dealloc; // IMP: 0x18f26c
- (id)view; // IMP: 0x18f2a4
- (void)setView:(id)arg1; // IMP: 0x18f2b8
- (id)layer; // IMP: 0x18f2bc
- (void)setLayer:(id)arg1; // IMP: 0x18f2c0
- (double)radius; // IMP: 0x18f2dc
- (void)setRadius:(double)arg1; // IMP: 0x18f2e0
- (double)originalRadius; // IMP: 0x18f2e4
- (void)setOriginalRadius:(double)arg1; // IMP: 0x18f2e8
- (BOOL)originalClips; // IMP: 0x18f2ec
- (void)setOriginalClips:(BOOL)arg1; // IMP: 0x18f2f0
- (NSUInteger)originalCorners; // IMP: 0x18f2f4
- (void)setOriginalCorners:(NSUInteger)arg1; // IMP: 0x18f2f8
- (id)originalCurve; // IMP: 0x18f2fc
- (void)setOriginalCurve:(id)arg1; // IMP: 0x18f300
- (BOOL)applying; // IMP: 0x18f304
- (void)setApplying:(BOOL)arg1; // IMP: 0x18f308
- (id)originalColor; // IMP: 0x18f30c
- (void)setOriginalColor:(id)arg1; // IMP: 0x18f310
- (id)appliedColor; // IMP: 0x18f32c
- (void)setAppliedColor:(id)arg1; // IMP: 0x18f330
- (CGRect)originalFrame; // IMP: 0x18f34c
- (void)setOriginalFrame:(CGRect)arg1; // IMP: 0x18f350
- (CGRect)appliedFrame; // IMP: 0x18f354
- (void)setAppliedFrame:(CGRect)arg1; // IMP: 0x18f360
- (BOOL)moved; // IMP: 0x18f36c
- (void)setMoved:(BOOL)arg1; // IMP: 0x18f370
- (BOOL)rounding; // IMP: 0x18f374
- (void)setRounding:(BOOL)arg1; // IMP: 0x18f378
- (BOOL)coloring; // IMP: 0x18f37c
- (void)setColoring:(BOOL)arg1; // IMP: 0x18f380
- (BOOL)positioning; // IMP: 0x18f384
- (void)setPositioning:(BOOL)arg1; // IMP: 0x18f388
@end

// Binary Class Addr: 0x883040 | Module: TKKS/CardsAndHeaders | Size: 80 bytes
@interface TKPureCardLayout : NSObject {
@public
    NSMutableArray *_states; // +0x8 (8B)
    UIView *_cardView; // +0x10 (8B)
    CALayer *_rimLayer; // +0x18 (8B)
    CAShapeLayer *_rimOutline; // +0x20 (8B)
    CALayer *_rimBand; // +0x28 (8B)
    CAShapeLayer *_rimMask; // +0x30 (8B)
    CAGradientLayer *_rimGradient; // +0x38 (8B)
    NSArray *_rimColors; // +0x40 (8B)
    double _rimRadius; // +0x48 (8B)
}
+ (id)claimCardView:(id)arg1; // IMP: 0x1903cc
- (id)init; // IMP: 0x18f420
- (id)stateForView:(id)arg1; // IMP: 0x18f474
- (void)beginLayout; // IMP: 0x18f52c
- (void)roundView:(id)arg1 radius:(double)arg2; // IMP: 0x18f5b4
- (BOOL)hasAppliedBackgroundForView:(id)arg1; // IMP: 0x18f5e8
- (void)setBackground:(id)arg1 forView:(id)arg2; // IMP: 0x18f6d0
- (void)setFrame:(CGRect)arg1 forView:(id)arg2; // IMP: 0x18f7a8
- (void)offsetView:(id)arg1 by:(double)arg2; // IMP: 0x18f84c
- (void)offsetView:(id)arg1 dx:(double)arg2 dy:(double)arg3; // IMP: 0x18f854
- (void)insetOverlayView:(id)arg1 insideBounds:(CGRect)arg2 by:(double)arg3; // IMP: 0x18f8dc
- (void)finishLayout; // IMP: 0x18fb08
- (void)removeCardRim; // IMP: 0x18fb90
- (void)createCardRim; // IMP: 0x18fbd8
- (void)updateCardRimInRect:(CGRect)arg1 radius:(double)arg2 colors:(id)arg3; // IMP: 0x18fdac
- (void)restoreCardLayout; // IMP: 0x190330
@end

// Binary Class Addr: 0x888f90 | Module: TKKS/CardsAndHeaders | Size: 104 bytes
@interface TKKSOrbitalRimGlowView : UIView {
@public
    BOOL _lightBackdrop; // +0x8 (1B)
    BOOL _glowEnabled; // +0x9 (1B)
    double _cornerRadius; // +0x10 (8B)
    NSInteger _themeZone; // +0x18 (8B)
    double _speedMultiplier; // +0x20 (8B)
    UIColor *_appliedTheme; // +0x28 (8B)
    CALayer *_bloomHostLayer; // +0x30 (8B)
    CAGradientLayer *_bloomGradientLayer; // +0x38 (8B)
    CAShapeLayer *_bloomMaskLayer; // +0x40 (8B)
    CALayer *_rimHostLayer; // +0x48 (8B)
    CAGradientLayer *_rimGradientLayer; // +0x50 (8B)
    CAShapeLayer *_rimMaskLayer; // +0x58 (8B)
    double _appliedAnimDuration; // +0x60 (8B)
}
@property (nonatomic, strong) UIColor *appliedTheme;
@property (nonatomic, strong) CALayer *bloomHostLayer;
@property (nonatomic, strong) CAGradientLayer *bloomGradientLayer;
@property (nonatomic, strong) CAShapeLayer *bloomMaskLayer;
@property (nonatomic, strong) CALayer *rimHostLayer;
@property (nonatomic, strong) CAGradientLayer *rimGradientLayer;
@property (nonatomic, strong) CAShapeLayer *rimMaskLayer;
@property (nonatomic) double appliedAnimDuration;
@property (nonatomic) double cornerRadius;
@property (nonatomic) BOOL lightBackdrop;
@property (nonatomic) BOOL glowEnabled;
@property (nonatomic) NSInteger themeZone;
@property (nonatomic) double speedMultiplier;
- (id)initWithCornerRadius:(double)arg1; // IMP: 0x13afd8
- (void)dealloc; // IMP: 0x13b0c0
- (void)setupGlowLayers; // IMP: 0x13b10c
- (id)resolvedRimTheme; // IMP: 0x13b34c
- (void)setThemeZone:(NSInteger)arg1; // IMP: 0x13b3c0
- (void)themeDidChange:(id)arg1; // IMP: 0x13b3e0
- (void)applyPalette; // IMP: 0x13b430
- (void)syncWithEnabled:(BOOL)arg1 speed:(double)arg2 lightBackdrop:(BOOL)arg3; // IMP: 0x13b94c
- (void)setCornerRadius:(double)arg1; // IMP: 0x13b9c0
- (void)setLightBackdrop:(BOOL)arg1; // IMP: 0x13b9ec
- (void)setGlowEnabled:(BOOL)arg1; // IMP: 0x13ba0c
- (void)setSpeedMultiplier:(double)arg1; // IMP: 0x13ba3c
- (void)handleAppBecomeActive; // IMP: 0x13ba6c
- (void)didMoveToWindow; // IMP: 0x13bab0
- (void)updateSpinAnimationForceRestart:(BOOL)arg1; // IMP: 0x13bb04
- (void)layoutSubviews; // IMP: 0x13bcc0
- (double)cornerRadius; // IMP: 0x13be6c
- (BOOL)lightBackdrop; // IMP: 0x13be78
- (BOOL)glowEnabled; // IMP: 0x13be84
- (NSInteger)themeZone; // IMP: 0x13be90
- (double)speedMultiplier; // IMP: 0x13be9c
- (id)appliedTheme; // IMP: 0x13bea8
- (void)setAppliedTheme:(id)arg1; // IMP: 0x13beb4
- (id)bloomHostLayer; // IMP: 0x13bee0
- (void)setBloomHostLayer:(id)arg1; // IMP: 0x13beec
- (id)bloomGradientLayer; // IMP: 0x13bf18
- (void)setBloomGradientLayer:(id)arg1; // IMP: 0x13bf24
- (id)bloomMaskLayer; // IMP: 0x13bf50
- (void)setBloomMaskLayer:(id)arg1; // IMP: 0x13bf5c
- (id)rimHostLayer; // IMP: 0x13bf88
- (void)setRimHostLayer:(id)arg1; // IMP: 0x13bf94
- (id)rimGradientLayer; // IMP: 0x13bfc0
- (void)setRimGradientLayer:(id)arg1; // IMP: 0x13bfcc
- (id)rimMaskLayer; // IMP: 0x13bff8
- (void)setRimMaskLayer:(id)arg1; // IMP: 0x13c004
- (double)appliedAnimDuration; // IMP: 0x13c030
- (void)setAppliedAnimDuration:(double)arg1; // IMP: 0x13c03c
@end

// Binary Class Addr: 0x8895f8 | Module: TKKS/Core | Size: 56 bytes
@interface TKKSFeatherMistView : UIView {
@public
    BOOL _isBottom; // +0x8 (1B)
    BOOL _hasWallpaper; // +0x9 (1B)
    BOOL _lightBackdrop; // +0xa (1B)
    double _intensity; // +0x10 (8B)
    CALayer *_variableBackdropLayer; // +0x18 (8B)
    id _variableBlurFilter; // +0x20 (8B)
    CAGradientLayer *_mistFadeLayer; // +0x28 (8B)
    double _appliedBlurRadius; // +0x30 (8B)
}
@property (nonatomic, strong) CALayer *variableBackdropLayer;
@property (nonatomic, strong) id variableBlurFilter;
@property (nonatomic, strong) CAGradientLayer *mistFadeLayer;
@property (nonatomic) double appliedBlurRadius;
@property (nonatomic) BOOL isBottom;
@property (nonatomic) double intensity;
@property (nonatomic) BOOL hasWallpaper;
@property (nonatomic) BOOL lightBackdrop;
- (id)initWithFrame:(CGRect)arg1; // IMP: 0x13daa8
- (id)initWithBottom:(BOOL)arg1; // IMP: 0x13dab0
- (void)layoutSubviews; // IMP: 0x13ddbc
- (void)setIntensity:(double)arg1; // IMP: 0x13de34
- (void)setLightBackdrop:(BOOL)arg1; // IMP: 0x13de78
- (void)setHasWallpaper:(BOOL)arg1; // IMP: 0x13de98
- (void)refreshAppearance; // IMP: 0x13deb8
- (BOOL)isBottom; // IMP: 0x13e148
- (void)setIsBottom:(BOOL)arg1; // IMP: 0x13e154
- (double)intensity; // IMP: 0x13e160
- (BOOL)hasWallpaper; // IMP: 0x13e16c
- (BOOL)lightBackdrop; // IMP: 0x13e178
- (id)variableBackdropLayer; // IMP: 0x13e184
- (void)setVariableBackdropLayer:(id)arg1; // IMP: 0x13e190
- (id)variableBlurFilter; // IMP: 0x13e1bc
- (void)setVariableBlurFilter:(id)arg1; // IMP: 0x13e1c8
- (id)mistFadeLayer; // IMP: 0x13e1f4
- (void)setMistFadeLayer:(id)arg1; // IMP: 0x13e200
- (double)appliedBlurRadius; // IMP: 0x13e22c
- (void)setAppliedBlurRadius:(double)arg1; // IMP: 0x13e238
@end

// Binary Class Addr: 0x88a0e8 | Module: TKKS/SettingsAndTheme | Size: 200 bytes
@interface TKKSConfig : NSObject {
@public
    void *_zoneScaleCache; // +0x8 (64B)
    void *_zoneScaleLoaded; // +0x48 (8B)
    BOOL _globalFontScaleLoaded; // +0x50 (1B)
    BOOL _customFontRegistered; // +0x51 (1B)
    NSUInteger _wallpaperRevision; // +0x58 (8B)
    NSString *_customFontDisplayName; // +0x60 (8B)
    NSString *_customFontPostScriptName; // +0x68 (8B)
    NSString *_activeCustomFontID; // +0x70 (8B)
    NSUserDefaults *_defaults; // +0x78 (8B)
    NSString *_storageDir; // +0x80 (8B)
    NSCache *_namedImageCache; // +0x88 (8B)
    NSCache *_wallpaperCache; // +0x90 (8B)
    UIColor *_cachedCustomTextColor; // +0x98 (8B)
    NSString *_cachedCustomTextColorHex; // +0xa0 (8B)
    id _cachedBentoUnreadColor; // +0xa8 (8B)
    id _cachedChatNicknameColor; // +0xb0 (8B)
    NSMutableDictionary *_zoneColorCache; // +0xb8 (8B)
    double _cachedGlobalFontScale; // +0xc0 (8B)
}
@property (nonatomic, strong) NSUserDefaults *defaults;
@property (nonatomic, copy) NSString *storageDir;
@property (nonatomic, strong) NSCache *namedImageCache;
@property (nonatomic, strong) NSCache *wallpaperCache;
@property (nonatomic) NSUInteger wallpaperRevision;
@property (nonatomic, strong) UIColor *cachedCustomTextColor;
@property (nonatomic, copy) NSString *cachedCustomTextColorHex;
@property (nonatomic, strong) id cachedBentoUnreadColor;
@property (nonatomic, strong) id cachedChatNicknameColor;
@property (nonatomic, strong) NSMutableDictionary *zoneColorCache;
@property (nonatomic) BOOL globalFontScaleLoaded;
@property (nonatomic) double cachedGlobalFontScale;
@property (nonatomic, copy) NSString *customFontDisplayName;
@property (nonatomic, copy) NSString *customFontPostScriptName;
@property (nonatomic, copy) NSString *activeCustomFontID;
@property (nonatomic) BOOL customFontRegistered;
@property (nonatomic) BOOL enabled;
@property (nonatomic) BOOL hideBuiltinMessageGroups;
@property (nonatomic) BOOL messageGroupingEnabled;
@property (nonatomic, copy) NSArray *messageFilterOrder;
@property (nonatomic, copy) NSArray *messageSectionOrder;
@property (nonatomic) BOOL specialCareEnabled;
@property (nonatomic, copy) NSArray *specialCareMemberIDs;
@property (nonatomic, copy) NSArray *customMessageGroups;
@property (nonatomic) BOOL inAppBannerGlassEnabled;
@property (nonatomic) BOOL chatGlassEnabled;
@property (nonatomic) BOOL chatMessageStyleEnabled;
@property (nonatomic) NSInteger chatStyle;
@property (nonatomic) NSInteger commentStyle;
@property (nonatomic) BOOL homeGlassEnabled;
@property (nonatomic) BOOL homeRailAutoCollapse;
@property (nonatomic) NSInteger homeRailAutoCollapseSeconds;
@property (nonatomic) BOOL homeRailGlassEnabled;
@property (nonatomic) NSInteger homeRailGlassStyle;
@property (nonatomic) NSInteger homeRailIconStyle;
@property (nonatomic) BOOL homeRailGlassPerItem;
@property (nonatomic) NSInteger homeRailVerticalOffset;
@property (nonatomic) BOOL homeHideChannelTabs;
@property (nonatomic) NSInteger homeVideoProgressOffset;
@property (nonatomic) NSInteger homeImageIndicatorOffset;
@property (nonatomic) NSInteger homeRelatedBarOffset;
@property (nonatomic, readonly) BOOL homeRailHasIconChoices;
@property (nonatomic) BOOL homeDockEnabled;
@property (nonatomic) BOOL homeDockGlowEnabled;
@property (nonatomic) NSInteger dockIconPreset;
@property (nonatomic) NSInteger dockFabSide;
@property (nonatomic) NSInteger dockFabMode;
@property (nonatomic) NSInteger dockFabAction;
@property (nonatomic) NSInteger dockAutoCollapseSeconds;
@property (nonatomic) NSInteger dockCollapseSide;
@property (nonatomic) NSInteger dockCollapseIcon;
@property (nonatomic) BOOL chatInputGlowEnabled;
@property (nonatomic) BOOL chatTitleGlowEnabled;
@property (nonatomic) BOOL homeVideoFullScreen;
@property (nonatomic) BOOL progressPersistent;
@property (nonatomic) NSInteger progressTimePlacement;
@property (nonatomic, copy) NSArray *hiddenPlaybackItems;
@property (nonatomic) BOOL homeDoubleColumnImmersionEnabled;
@property (nonatomic) BOOL profileGridGlassEnabled;
@property (nonatomic) BOOL profileGridGlowEnabled;
@property (nonatomic) double profileGridCornerRadius;
@property (nonatomic) BOOL homeHideSearch;
@property (nonatomic) BOOL homeHideMenu;
@property (nonatomic) BOOL dockShowsTitles;
@property (nonatomic) NSInteger dockTabSpacing;
@property (nonatomic) BOOL dockHidesUnreadBadges;
@property (nonatomic, copy) NSArray *hiddenHomeChannels;
@property (nonatomic, copy) NSArray *hiddenDockTabs;
@property (nonatomic) NSInteger chatInputBarStyle;
@property (nonatomic) BOOL chatShowTimelineAxisLine;
@property (nonatomic) NSInteger chatTimelineSide;
@property (nonatomic) NSInteger messageListStyle;
@property (nonatomic, copy) NSString *channelCustomTitle;
@property (nonatomic) NSInteger channelPillGlassStyle;
@property (nonatomic) double channelPillFrostBlur;
@property (nonatomic) NSInteger channelPillFrostTone;
@property (nonatomic) NSInteger channelCardGlassStyle;
@property (nonatomic) double channelCardFrostBlur;
@property (nonatomic) NSInteger channelCardFrostTone;
@property (nonatomic) NSInteger railPositionMode;
@property (nonatomic) BOOL railSeparateRowCards;
@property (nonatomic) NSInteger railListGlassStyle;
@property (nonatomic) double railListFrostBlur;
@property (nonatomic) NSInteger railListFrostTone;
@property (nonatomic) NSInteger railSelectedStyle;
@property (nonatomic) BOOL railDockedInList;
@property (nonatomic) NSInteger railListHeight;
@property (nonatomic) NSInteger messageLongPressGlassMode;
@property (nonatomic, copy) NSString *chatTimelineNicknameColorHex;
@property (nonatomic) BOOL telegramGroupHeaderEnabled;
@property (nonatomic) NSInteger telegramAvatarShape;
@property (nonatomic) NSInteger telegramAvatarShapeMode;
@property (nonatomic) double telegramAvatarSize;
@property (nonatomic) NSInteger telegramAvatarAlign;
@property (nonatomic) NSInteger telegramDateFormat;
@property (nonatomic) double telegramHeaderFontSize;
@property (nonatomic, copy) NSString *telegramHeaderColorHex;
@property (nonatomic) double telegramGroupSpacing;
@property (nonatomic) double telegramMessageSpacing;
@property (nonatomic) double telegramBubbleMargin;
@property (nonatomic) BOOL telegramSmallTimeEnabled;
@property (nonatomic) double telegramSmallTimeFontSize;
@property (nonatomic, copy) NSString *telegramSmallTimeColorHex;
@property (nonatomic) BOOL telegramNamePillEnabled;
@property (nonatomic) double telegramNamePillAlpha;
@property (nonatomic) BOOL telegramRailEnabled;
@property (nonatomic) NSInteger telegramRailSide;
@property (nonatomic) double telegramRailButtonSize;
@property (nonatomic) double telegramRailAlpha;
@property (nonatomic) BOOL telegramSparkEnabled;
@property (nonatomic) BOOL telegramHideNativeTime;
@property (nonatomic) BOOL chatHidePushGuide;
@property (nonatomic) BOOL chatHideQuickActionBar;
@property (nonatomic) BOOL chatNicknameMarqueeEnabled;
@property (nonatomic) BOOL chatInputMarqueeEnabled;
@property (nonatomic) BOOL profileGlassEnabled;
@property (nonatomic, copy) NSArray *hiddenProfileTabTitles;
@property (nonatomic) NSUInteger hiddenProfileElements;
@property (nonatomic) NSUInteger hiddenMessageElements;
@property (nonatomic, copy) NSString *messageNavTitle;
@property (nonatomic) NSUInteger hiddenUserDetailElements;
@property (nonatomic) NSInteger profileMode;
@property (nonatomic) NSInteger userDetailStyle;
@property (nonatomic) BOOL userDetailSyncWithProfile;
@property (nonatomic) NSInteger userDetailProfileMode;
@property (nonatomic) NSUInteger visibleProfileComponents;
@property (nonatomic) NSInteger profileBackgroundMode;
@property (nonatomic) BOOL profilePurifyEnabled;
@property (nonatomic) BOOL profileStatsGlowEnabled;
@property (nonatomic) double profileStatsGlowSpeed;
@property (nonatomic) NSInteger headerMode;
@property (nonatomic) BOOL floatingTabBarEnabled;
@property (nonatomic) NSInteger liquidGlassMode;
@property (nonatomic) BOOL sparklesEnabled;
@property (nonatomic) BOOL chatTopMistEnabled;
@property (nonatomic) double chatTopMistIntensity;
@property (nonatomic) double chatTopMistRange;
@property (nonatomic) BOOL chatBottomMistEnabled;
@property (nonatomic) double chatBottomMistIntensity;
@property (nonatomic) double chatBottomMistRange;
@property (nonatomic) BOOL chatQuickActionGlassEnabled;
@property (nonatomic) BOOL msgTopMistEnabled;
@property (nonatomic) double msgTopMistIntensity;
@property (nonatomic) double msgTopMistRange;
@property (nonatomic) BOOL msgBottomMistEnabled;
@property (nonatomic) double msgBottomMistIntensity;
@property (nonatomic) double msgBottomMistRange;
@property (nonatomic) BOOL profileTopMistEnabled;
@property (nonatomic) double profileTopMistIntensity;
@property (nonatomic) double profileTopMistRange;
@property (nonatomic) BOOL profileBottomMistEnabled;
@property (nonatomic) double profileBottomMistIntensity;
@property (nonatomic) double profileBottomMistRange;
@property (nonatomic) BOOL userDetailTopMistEnabled;
@property (nonatomic) double userDetailTopMistIntensity;
@property (nonatomic) double userDetailTopMistRange;
@property (nonatomic) BOOL userDetailBottomMistEnabled;
@property (nonatomic) double userDetailBottomMistIntensity;
@property (nonatomic) double userDetailBottomMistRange;
@property (nonatomic) double dockScale;
@property (nonatomic) double dockLengthDelta;
@property (nonatomic) double dockHeightDelta;
@property (nonatomic) double backgroundBlurIntensity;
@property (nonatomic) BOOL showDailySkylightCard;
@property (nonatomic) BOOL showBoardPiecesCard;
@property (nonatomic) BOOL showBubbleWall;
@property (nonatomic) BOOL bubbleWallGravityEnabled;
@property (nonatomic) BOOL showCoupleCard;
@property (nonatomic) BOOL showCountdownBar;
@property (nonatomic, copy) NSArray *boardModuleOrder;
@property (nonatomic, copy) NSString *piecesTitle;
@property (nonatomic, copy) NSString *piecesSubtitleFormat;
@property (nonatomic, copy) NSString *piecesQuoteEN;
@property (nonatomic, copy) NSString *piecesQuoteZH;
@property (nonatomic) NSInteger boardCardStyle;
@property (nonatomic, copy) NSString *coupleBondLabel;
@property (nonatomic, copy) NSString *coupleLeftName;
@property (nonatomic, copy) NSString *coupleRightName;
@property (nonatomic, copy) NSString *coupleStartDate;
@property (nonatomic, copy) NSString *countdownLabel;
@property (nonatomic, copy) NSString *countdownTargetDate;
@property (nonatomic, copy) NSString *todayMoodText;
@property (nonatomic) NSInteger moodRadioIndex;
@property (nonatomic, copy) NSString *dailyCustomQuote;
@property (nonatomic, copy) NSString *habitTitle;
@property (nonatomic, copy) NSString *habitEmoji;
@property (nonatomic, copy) NSString *quickNoteText;
@property (nonatomic) NSInteger appearanceMode;
@property (nonatomic) BOOL useSeparatePageWallpapers;
@property (nonatomic, copy) NSString *customTextColorHex;
@property (nonatomic, copy) NSString *bentoUnreadAccentColorHex;
@property (nonatomic) double globalFontScale;
@property (nonatomic, copy) NSString *lastVisitedUserID;
@property (nonatomic, copy) NSString *lastVisitedSecUID;
@property (nonatomic, copy) NSString *lastVisitedChatSessionID;
@property (nonatomic, copy) NSString *lastVisitedChatPeerUID;
@property (nonatomic, copy) NSString *lastVisitedChatTitle;
@property (nonatomic) NSInteger lastVisitedChatConvType;
+ (id)shared; // IMP: 0x048764
+ (id)playbackSections; // IMP: 0x0487b0
+ (id)displayNameForChatInputBarStyle:(NSInteger)arg1; // IMP: 0x0487b4
+ (id)configurableProfileTabTitles; // IMP: 0x0487c0
+ (id)defaultBoardModuleOrder; // IMP: 0x0487cc
+ (id)displayNameForTypographyZone:(NSInteger)arg1; // IMP: 0x0487d8
+ (id)groupNameForTypographyZone:(NSInteger)arg1; // IMP: 0x0487fc
- (id)init; // IMP: 0x03873c
- (void)registerDefaultsIfNeeded; // IMP: 0x0388c4
- (id)sectionKey:(NSInteger)arg1; // IMP: 0x038e1c
- (BOOL)enabled; // IMP: 0x038e40
- (void)setEnabled:(BOOL)arg1; // IMP: 0x038e84
- (BOOL)hideBuiltinMessageGroups; // IMP: 0x038ec4
- (void)setHideBuiltinMessageGroups:(BOOL)arg1; // IMP: 0x038efc
- (BOOL)messageGroupingEnabled; // IMP: 0x038f54
- (void)setMessageGroupingEnabled:(BOOL)arg1; // IMP: 0x038fd0
- (id)messageFilterOrder; // IMP: 0x039028
- (void)setMessageFilterOrder:(id)arg1; // IMP: 0x0391cc
- (id)messageFilterTitleForTab:(NSInteger)arg1; // IMP: 0x039374
- (void)setMessageFilterTitle:(id)arg1 forTab:(NSInteger)arg2; // IMP: 0x039468
- (id)customMessageGroups; // IMP: 0x039530
- (void)setCustomMessageGroups:(id)arg1; // IMP: 0x039644
- (id)messageSectionOrder; // IMP: 0x039688
- (void)setMessageSectionOrder:(id)arg1; // IMP: 0x039938
- (id)messageSectionTitleForId:(id)arg1; // IMP: 0x039a28
- (void)setMessageSectionTitle:(id)arg1 forId:(id)arg2; // IMP: 0x039c30
- (BOOL)isSectionExpandedForId:(id)arg1; // IMP: 0x039d00
- (void)setSectionExpanded:(BOOL)arg1 forId:(id)arg2; // IMP: 0x039dec
- (BOOL)specialCareEnabled; // IMP: 0x039ea4
- (void)setSpecialCareEnabled:(BOOL)arg1; // IMP: 0x039edc
- (id)specialCareMemberIDs; // IMP: 0x039f1c
- (void)setSpecialCareMemberIDs:(id)arg1; // IMP: 0x03a004
- (id)createCustomMessageGroupWithName:(id)arg1 members:(id)arg2; // IMP: 0x03a094
- (void)updateCustomMessageGroupId:(id)arg1 name:(id)arg2 members:(id)arg3; // IMP: 0x03a254
- (void)deleteCustomMessageGroupId:(id)arg1; // IMP: 0x03a3a8
- (BOOL)inAppBannerGlassEnabled; // IMP: 0x03a4b4
- (void)setInAppBannerGlassEnabled:(BOOL)arg1; // IMP: 0x03a4f8
- (BOOL)chatGlassEnabled; // IMP: 0x03a538
- (BOOL)chatMessageStyleEnabled; // IMP: 0x03a57c
- (void)setChatMessageStyleEnabled:(BOOL)arg1; // IMP: 0x03a580
- (void)setChatGlassEnabled:(BOOL)arg1; // IMP: 0x03a5c0
- (NSInteger)chatStyle; // IMP: 0x03a624
- (void)setChatStyle:(NSInteger)arg1; // IMP: 0x03a66c
- (BOOL)telegramBool:(id)arg1 default:(BOOL)arg2; // IMP: 0x03a6bc
- (void)setTelegramBool:(BOOL)arg1 key:(id)arg2; // IMP: 0x03a734
- (double)telegramFloat:(id)arg1 default:(double)arg2 min:(double)arg3 max:(double)arg4; // IMP: 0x03a778
- (void)setTelegramFloat:(double)arg1 key:(id)arg2 min:(double)arg3 max:(double)arg4; // IMP: 0x03a800
- (NSInteger)telegramInt:(id)arg1 default:(NSInteger)arg2 min:(NSInteger)arg3 max:(NSInteger)arg4; // IMP: 0x03a870
- (void)setTelegramInt:(NSInteger)arg1 key:(id)arg2 min:(NSInteger)arg3 max:(NSInteger)arg4; // IMP: 0x03a8f8
- (BOOL)telegramGroupHeaderEnabled; // IMP: 0x03a964
- (void)setTelegramGroupHeaderEnabled:(BOOL)arg1; // IMP: 0x03a970
- (NSInteger)telegramAvatarShape; // IMP: 0x03a97c
- (void)setTelegramAvatarShape:(NSInteger)arg1; // IMP: 0x03a9c0
- (NSInteger)telegramAvatarShapeMode; // IMP: 0x03a9d4
- (void)setTelegramAvatarShapeMode:(NSInteger)arg1; // IMP: 0x03a9f0
- (double)telegramAvatarSize; // IMP: 0x03a9fc
- (void)setTelegramAvatarSize:(double)arg1; // IMP: 0x03aa24
- (NSInteger)telegramAvatarAlign; // IMP: 0x03aa40
- (void)setTelegramAvatarAlign:(NSInteger)arg1; // IMP: 0x03ab70
- (NSInteger)telegramDateFormat; // IMP: 0x03abc8
- (void)setTelegramDateFormat:(NSInteger)arg1; // IMP: 0x03abe4
- (double)telegramHeaderFontSize; // IMP: 0x03abf8
- (void)setTelegramHeaderFontSize:(double)arg1; // IMP: 0x03ac14
- (id)telegramHeaderColorHex; // IMP: 0x03ac28
- (void)setTelegramHeaderColorHex:(id)arg1; // IMP: 0x03ac74
- (id)telegramHeaderColor; // IMP: 0x03acc0
- (double)telegramGroupSpacing; // IMP: 0x03acf8
- (void)setTelegramGroupSpacing:(double)arg1; // IMP: 0x03ad20
- (double)telegramMessageSpacing; // IMP: 0x03ad3c
- (void)setTelegramMessageSpacing:(double)arg1; // IMP: 0x03ad58
- (double)telegramBubbleMargin; // IMP: 0x03ad6c
- (void)setTelegramBubbleMargin:(double)arg1; // IMP: 0x03ad8c
- (BOOL)telegramSmallTimeEnabled; // IMP: 0x03ada8
- (void)setTelegramSmallTimeEnabled:(BOOL)arg1; // IMP: 0x03adb4
- (double)telegramSmallTimeFontSize; // IMP: 0x03adc0
- (void)setTelegramSmallTimeFontSize:(double)arg1; // IMP: 0x03add8
- (id)telegramSmallTimeColorHex; // IMP: 0x03adec
- (void)setTelegramSmallTimeColorHex:(id)arg1; // IMP: 0x03ae38
- (id)telegramSmallTimeColor; // IMP: 0x03ae84
- (BOOL)telegramNamePillEnabled; // IMP: 0x03aebc
- (void)setTelegramNamePillEnabled:(BOOL)arg1; // IMP: 0x03aec8
- (double)telegramNamePillAlpha; // IMP: 0x03aed4
- (void)setTelegramNamePillAlpha:(double)arg1; // IMP: 0x03aef4
- (BOOL)telegramRailEnabled; // IMP: 0x03af0c
- (void)setTelegramRailEnabled:(BOOL)arg1; // IMP: 0x03af18
- (NSInteger)telegramRailSide; // IMP: 0x03af24
- (void)setTelegramRailSide:(NSInteger)arg1; // IMP: 0x03af40
- (double)telegramRailButtonSize; // IMP: 0x03af4c
- (void)setTelegramRailButtonSize:(double)arg1; // IMP: 0x03af7c
- (double)telegramRailAlpha; // IMP: 0x03afa0
- (void)setTelegramRailAlpha:(double)arg1; // IMP: 0x03afc0
- (BOOL)telegramSparkEnabled; // IMP: 0x03afd8
- (void)setTelegramSparkEnabled:(BOOL)arg1; // IMP: 0x03afe4
- (BOOL)telegramHideNativeTime; // IMP: 0x03aff0
- (void)setTelegramHideNativeTime:(BOOL)arg1; // IMP: 0x03affc
- (NSInteger)commentStyle; // IMP: 0x03b008
- (void)setCommentStyle:(NSInteger)arg1; // IMP: 0x03b048
- (BOOL)homeGlassEnabled; // IMP: 0x03b090
- (void)setHomeGlassEnabled:(BOOL)arg1; // IMP: 0x03b0c8
- (BOOL)homeRailAutoCollapse; // IMP: 0x03b1c4
- (void)setHomeRailAutoCollapse:(BOOL)arg1; // IMP: 0x03b24c
- (NSInteger)homeRailAutoCollapseSeconds; // IMP: 0x03b28c
- (void)setHomeRailAutoCollapseSeconds:(NSInteger)arg1; // IMP: 0x03b318
- (BOOL)homeRailGlassEnabled; // IMP: 0x03b36c
- (void)setHomeRailGlassEnabled:(BOOL)arg1; // IMP: 0x03b3f4
- (BOOL)homeRailGlassPerItem; // IMP: 0x03b458
- (void)setHomeRailGlassPerItem:(BOOL)arg1; // IMP: 0x03b4d4
- (NSInteger)homeRailGlassStyle; // IMP: 0x03b538
- (void)setHomeRailGlassStyle:(NSInteger)arg1; // IMP: 0x03b568
- (NSInteger)homeRailVerticalOffset; // IMP: 0x03b5d8
- (void)setHomeRailVerticalOffset:(NSInteger)arg1; // IMP: 0x03b624
- (BOOL)homeDockGlowEnabled; // IMP: 0x03b694
- (void)setHomeDockGlowEnabled:(BOOL)arg1; // IMP: 0x03b6cc
- (BOOL)chatInputGlowEnabled; // IMP: 0x03b724
- (void)setChatInputGlowEnabled:(BOOL)arg1; // IMP: 0x03b75c
- (BOOL)chatTitleGlowEnabled; // IMP: 0x03b7b4
- (void)setChatTitleGlowEnabled:(BOOL)arg1; // IMP: 0x03b7ec
- (BOOL)homeVideoFullScreen; // IMP: 0x03b844
- (void)setHomeVideoFullScreen:(BOOL)arg1; // IMP: 0x03b848
- (BOOL)progressPersistent; // IMP: 0x03b84c
- (void)setProgressPersistent:(BOOL)arg1; // IMP: 0x03b850
- (NSInteger)progressTimePlacement; // IMP: 0x03b854
- (void)setProgressTimePlacement:(NSInteger)arg1; // IMP: 0x03b858
- (id)hiddenPlaybackItems; // IMP: 0x03b85c
- (void)setHiddenPlaybackItems:(id)arg1; // IMP: 0x03b860
- (BOOL)homeHideChannelTabs; // IMP: 0x03b864
- (void)setHomeHideChannelTabs:(BOOL)arg1; // IMP: 0x03b8ec
- (NSInteger)homeOffsetForKey:(id)arg1; // IMP: 0x03b92c
- (void)setHomeOffset:(NSInteger)arg1 forKey:(id)arg2; // IMP: 0x03b974
- (NSInteger)homeVideoProgressOffset; // IMP: 0x03b9c4
- (void)setHomeVideoProgressOffset:(NSInteger)arg1; // IMP: 0x03b9d0
- (NSInteger)homeImageIndicatorOffset; // IMP: 0x03b9dc
- (void)setHomeImageIndicatorOffset:(NSInteger)arg1; // IMP: 0x03b9e8
- (NSInteger)homeRelatedBarOffset; // IMP: 0x03b9f4
- (void)setHomeRelatedBarOffset:(NSInteger)arg1; // IMP: 0x03ba00
- (BOOL)homeRailHasIconChoices; // IMP: 0x03ba0c
- (id)homeRailIconChoiceForKey:(id)arg1; // IMP: 0x03ba5c
- (void)setHomeRailIconChoice:(id)arg1 forKey:(id)arg2; // IMP: 0x03badc
- (BOOL)homeDockEnabled; // IMP: 0x03bba8
- (void)setHomeDockEnabled:(BOOL)arg1; // IMP: 0x03bbe0
- (BOOL)homeDoubleColumnImmersionEnabled; // IMP: 0x03bc20
- (void)setHomeDoubleColumnImmersionEnabled:(BOOL)arg1; // IMP: 0x03bc58
- (BOOL)profileGridGlassEnabled; // IMP: 0x03bc98
- (void)setProfileGridGlassEnabled:(BOOL)arg1; // IMP: 0x03bcd0
- (BOOL)profileGridGlowEnabled; // IMP: 0x03bd10
- (void)setProfileGridGlowEnabled:(BOOL)arg1; // IMP: 0x03bd48
- (double)profileGridCornerRadius; // IMP: 0x03bd88
- (void)setProfileGridCornerRadius:(double)arg1; // IMP: 0x03bdf0
- (BOOL)homeHideSearch; // IMP: 0x03be3c
- (void)setHomeHideSearch:(BOOL)arg1; // IMP: 0x03be74
- (BOOL)homeHideMenu; // IMP: 0x03beb4
- (void)setHomeHideMenu:(BOOL)arg1; // IMP: 0x03beec
- (NSInteger)dockTabSpacing; // IMP: 0x03bf2c
- (void)setDockTabSpacing:(NSInteger)arg1; // IMP: 0x03bfc8
- (BOOL)dockShowsTitles; // IMP: 0x03c02c
- (void)setDockShowsTitles:(BOOL)arg1; // IMP: 0x03c064
- (BOOL)dockHidesUnreadBadges; // IMP: 0x03c0a4
- (void)setDockHidesUnreadBadges:(BOOL)arg1; // IMP: 0x03c0dc
- (NSInteger)homeRailIconStyle; // IMP: 0x03c11c
- (void)setHomeRailIconStyle:(NSInteger)arg1; // IMP: 0x03c154
- (NSInteger)dockIconPreset; // IMP: 0x03c194
- (void)setDockIconPreset:(NSInteger)arg1; // IMP: 0x03c1d0
- (NSInteger)dockFabSide; // IMP: 0x03c210
- (void)setDockFabSide:(NSInteger)arg1; // IMP: 0x03c248
- (NSInteger)dockFabMode; // IMP: 0x03c290
- (void)setDockFabMode:(NSInteger)arg1; // IMP: 0x03c2c8
- (NSInteger)dockFabAction; // IMP: 0x03c308
- (void)setDockFabAction:(NSInteger)arg1; // IMP: 0x03c340
- (NSInteger)dockAutoCollapseSeconds; // IMP: 0x03c380
- (void)setDockAutoCollapseSeconds:(NSInteger)arg1; // IMP: 0x03c3bc
- (NSInteger)dockCollapseSide; // IMP: 0x03c40c
- (void)setDockCollapseSide:(NSInteger)arg1; // IMP: 0x03c448
- (NSInteger)dockCollapseIcon; // IMP: 0x03c488
- (void)setDockCollapseIcon:(NSInteger)arg1; // IMP: 0x03c4c0
- (id)hiddenHomeChannels; // IMP: 0x03c500
- (void)setHiddenHomeChannels:(id)arg1; // IMP: 0x03c550
- (id)hiddenDockTabs; // IMP: 0x03c598
- (void)setHiddenDockTabs:(id)arg1; // IMP: 0x03c5e8
- (id)homeChannelChoices; // IMP: 0x03c630
- (id)dockTabChoices; // IMP: 0x03c680
- (void)recordHomeChannelChoices:(id)arg1; // IMP: 0x03c6d0
- (void)recordDockTabChoices:(id)arg1; // IMP: 0x03c73c
- (NSInteger)chatInputBarStyle; // IMP: 0x03c7a8
- (void)setChatInputBarStyle:(NSInteger)arg1; // IMP: 0x03c7d8
- (BOOL)chatShowTimelineAxisLine; // IMP: 0x03c844
- (void)setChatShowTimelineAxisLine:(BOOL)arg1; // IMP: 0x03c87c
- (NSInteger)chatTimelineSide; // IMP: 0x03c8bc
- (void)setChatTimelineSide:(NSInteger)arg1; // IMP: 0x03c8f4
- (NSInteger)messageListStyle; // IMP: 0x03c93c
- (void)setMessageListStyle:(NSInteger)arg1; // IMP: 0x03c974
- (id)channelCustomTitle; // IMP: 0x03c9b4
- (void)setChannelCustomTitle:(id)arg1; // IMP: 0x03ca54
- (NSInteger)channelPillGlassStyle; // IMP: 0x03cad8
- (void)setChannelPillGlassStyle:(NSInteger)arg1; // IMP: 0x03cb10
- (NSInteger)channelCardGlassStyle; // IMP: 0x03cb50
- (void)setChannelCardGlassStyle:(NSInteger)arg1; // IMP: 0x03cb88
- (NSInteger)railPositionMode; // IMP: 0x03cbc8
- (void)setRailPositionMode:(NSInteger)arg1; // IMP: 0x03cc00
- (BOOL)railSeparateRowCards; // IMP: 0x03cc40
- (void)setRailSeparateRowCards:(BOOL)arg1; // IMP: 0x03ccbc
- (NSInteger)railListGlassStyle; // IMP: 0x03ccfc
- (void)setRailListGlassStyle:(NSInteger)arg1; // IMP: 0x03cd34
- (NSInteger)railSelectedStyle; // IMP: 0x03cd74
- (void)setRailSelectedStyle:(NSInteger)arg1; // IMP: 0x03cdac
- (BOOL)railDockedInList; // IMP: 0x03cdec
- (void)setRailDockedInList:(BOOL)arg1; // IMP: 0x03ce24
- (NSInteger)railListHeight; // IMP: 0x03ce64
- (void)setRailListHeight:(NSInteger)arg1; // IMP: 0x03ceb8
- (NSInteger)messageLongPressGlassMode; // IMP: 0x03cf18
- (void)setMessageLongPressGlassMode:(NSInteger)arg1; // IMP: 0x03cf50
- (id)railCustomLabelForGroupId:(id)arg1; // IMP: 0x03cf90
- (void)setRailCustomLabel:(id)arg1 forGroupId:(id)arg2; // IMP: 0x03d074
- (id)railCustomIconForGroupId:(id)arg1; // IMP: 0x03d180
- (void)setRailCustomIconImage:(id)arg1 forGroupId:(id)arg2; // IMP: 0x03d258
- (double)channelPillFrostBlur; // IMP: 0x03d2e8
- (void)setChannelPillFrostBlur:(double)arg1; // IMP: 0x03d354
- (NSInteger)channelPillFrostTone; // IMP: 0x03d3a0
- (void)setChannelPillFrostTone:(NSInteger)arg1; // IMP: 0x03d3d8
- (double)channelCardFrostBlur; // IMP: 0x03d418
- (void)setChannelCardFrostBlur:(double)arg1; // IMP: 0x03d484
- (NSInteger)channelCardFrostTone; // IMP: 0x03d4d0
- (void)setChannelCardFrostTone:(NSInteger)arg1; // IMP: 0x03d508
- (double)railListFrostBlur; // IMP: 0x03d548
- (void)setRailListFrostBlur:(double)arg1; // IMP: 0x03d5b4
- (NSInteger)railListFrostTone; // IMP: 0x03d600
- (void)setRailListFrostTone:(NSInteger)arg1; // IMP: 0x03d638
- (id)customMessageGroupsForStyle:(NSInteger)arg1; // IMP: 0x03d678
- (void)setCustomMessageGroups:(id)arg1 forStyle:(NSInteger)arg2; // IMP: 0x03d8b0
- (id)messageSectionOrderForStyle:(NSInteger)arg1; // IMP: 0x03d93c
- (void)setMessageSectionOrder:(id)arg1 forStyle:(NSInteger)arg2; // IMP: 0x03dc4c
- (id)messageSectionTitleForId:(id)arg1 style:(NSInteger)arg2; // IMP: 0x03dd7c
- (void)setMessageSectionTitle:(id)arg1 forId:(id)arg2 style:(NSInteger)arg3; // IMP: 0x03dfd4
- (id)specialCareMemberIDsForStyle:(NSInteger)arg1; // IMP: 0x03e0e8
- (void)setSpecialCareMemberIDs:(id)arg1 forStyle:(NSInteger)arg2; // IMP: 0x03e214
- (id)createCustomMessageGroupWithName:(id)arg1 members:(id)arg2 style:(NSInteger)arg3; // IMP: 0x03e298
- (void)updateCustomMessageGroupId:(id)arg1 name:(id)arg2 members:(id)arg3 style:(NSInteger)arg4; // IMP: 0x03e4e4
- (void)deleteCustomMessageGroupId:(id)arg1 style:(NSInteger)arg2; // IMP: 0x03e68c
- (id)buildOrderedMessageGroupsFromChats:(id)arg1 includeAllGroup:(BOOL)arg2; // IMP: 0x03e804
- (id)buildOrderedMessageGroupsFromChats:(id)arg1 includeAllGroup:(BOOL)arg2 style:(NSInteger)arg3; // IMP: 0x03e80c
- (id)chatTimelineNicknameColorHex; // IMP: 0x03f610
- (void)setChatTimelineNicknameColorHex:(id)arg1; // IMP: 0x03f660
- (id)chatTimelineNicknameColor; // IMP: 0x03f750
- (void)setChatTimelineNicknameColor:(id)arg1; // IMP: 0x03f88c
- (BOOL)chatHidePushGuide; // IMP: 0x03f91c
- (void)setChatHidePushGuide:(BOOL)arg1; // IMP: 0x03f954
- (BOOL)chatHideQuickActionBar; // IMP: 0x03f994
- (void)setChatHideQuickActionBar:(BOOL)arg1; // IMP: 0x03f9cc
- (BOOL)chatNicknameMarqueeEnabled; // IMP: 0x03fa0c
- (void)setChatNicknameMarqueeEnabled:(BOOL)arg1; // IMP: 0x03fa64
- (BOOL)chatInputMarqueeEnabled; // IMP: 0x03faa4
- (void)setChatInputMarqueeEnabled:(BOOL)arg1; // IMP: 0x03fafc
- (BOOL)profileGlassEnabled; // IMP: 0x03fb3c
- (void)setProfileGlassEnabled:(BOOL)arg1; // IMP: 0x03fb80
- (id)hiddenProfileTabTitles; // IMP: 0x03fbc0
- (void)setHiddenProfileTabTitles:(id)arg1; // IMP: 0x03fce0
- (NSUInteger)hiddenProfileElements; // IMP: 0x03fde0
- (void)setHiddenProfileElements:(NSUInteger)arg1; // IMP: 0x03feb8
- (NSUInteger)hiddenUserDetailElements; // IMP: 0x03ff14
- (void)setHiddenUserDetailElements:(NSUInteger)arg1; // IMP: 0x03ff4c
- (NSUInteger)hiddenMessageElements; // IMP: 0x03ffa8
- (void)setHiddenMessageElements:(NSUInteger)arg1; // IMP: 0x03ffe0
- (id)messageNavTitle; // IMP: 0x04003c
- (void)setMessageNavTitle:(id)arg1; // IMP: 0x0400cc
- (NSInteger)profileMode; // IMP: 0x040174
- (void)setProfileMode:(NSInteger)arg1; // IMP: 0x0401a8
- (BOOL)userDetailSyncWithProfile; // IMP: 0x040208
- (void)setUserDetailSyncWithProfile:(BOOL)arg1; // IMP: 0x040284
- (NSInteger)userDetailProfileMode; // IMP: 0x0402dc
- (void)setUserDetailProfileMode:(NSInteger)arg1; // IMP: 0x040318
- (NSInteger)effectiveUserDetailProfileMode; // IMP: 0x040378
- (NSInteger)userDetailStyle; // IMP: 0x0403b0
- (void)setUserDetailStyle:(NSInteger)arg1; // IMP: 0x040400
- (NSUInteger)visibleProfileComponents; // IMP: 0x040460
- (void)setVisibleProfileComponents:(NSUInteger)arg1; // IMP: 0x040500
- (NSInteger)profileBackgroundMode; // IMP: 0x04055c
- (void)setProfileBackgroundMode:(NSInteger)arg1; // IMP: 0x040594
- (BOOL)profilePurifyEnabled; // IMP: 0x0405d4
- (void)setProfilePurifyEnabled:(BOOL)arg1; // IMP: 0x04060c
- (BOOL)profileStatsGlowEnabled; // IMP: 0x04064c
- (void)setProfileStatsGlowEnabled:(BOOL)arg1; // IMP: 0x040684
- (double)profileStatsGlowSpeed; // IMP: 0x0406c4
- (void)setProfileStatsGlowSpeed:(double)arg1; // IMP: 0x040714
- (NSInteger)headerMode; // IMP: 0x04076c
- (void)setHeaderMode:(NSInteger)arg1; // IMP: 0x0407a4
- (BOOL)floatingTabBarEnabled; // IMP: 0x0407e4
- (void)setFloatingTabBarEnabled:(BOOL)arg1; // IMP: 0x04081c
- (NSInteger)liquidGlassMode; // IMP: 0x04085c
- (void)setLiquidGlassMode:(NSInteger)arg1; // IMP: 0x040894
- (BOOL)sparklesEnabled; // IMP: 0x0408d4
- (void)setSparklesEnabled:(BOOL)arg1; // IMP: 0x04090c
- (BOOL)chatTopMistEnabled; // IMP: 0x04094c
- (void)setChatTopMistEnabled:(BOOL)arg1; // IMP: 0x040984
- (double)chatTopMistIntensity; // IMP: 0x0409c4
- (void)setChatTopMistIntensity:(double)arg1; // IMP: 0x040a00
- (double)chatTopMistRange; // IMP: 0x040a4c
- (void)setChatTopMistRange:(double)arg1; // IMP: 0x040a88
- (BOOL)chatBottomMistEnabled; // IMP: 0x040ac8
- (void)setChatBottomMistEnabled:(BOOL)arg1; // IMP: 0x040b00
- (double)chatBottomMistIntensity; // IMP: 0x040b40
- (void)setChatBottomMistIntensity:(double)arg1; // IMP: 0x040b7c
- (double)chatBottomMistRange; // IMP: 0x040bc8
- (void)setChatBottomMistRange:(double)arg1; // IMP: 0x040c04
- (BOOL)chatQuickActionGlassEnabled; // IMP: 0x040c44
- (void)setChatQuickActionGlassEnabled:(BOOL)arg1; // IMP: 0x040c7c
- (BOOL)msgTopMistEnabled; // IMP: 0x040cbc
- (void)setMsgTopMistEnabled:(BOOL)arg1; // IMP: 0x040cf4
- (double)msgTopMistIntensity; // IMP: 0x040d34
- (void)setMsgTopMistIntensity:(double)arg1; // IMP: 0x040d70
- (double)msgTopMistRange; // IMP: 0x040dbc
- (void)setMsgTopMistRange:(double)arg1; // IMP: 0x040e00
- (BOOL)msgBottomMistEnabled; // IMP: 0x040e40
- (void)setMsgBottomMistEnabled:(BOOL)arg1; // IMP: 0x040e78
- (double)msgBottomMistIntensity; // IMP: 0x040eb8
- (void)setMsgBottomMistIntensity:(double)arg1; // IMP: 0x040ef4
- (double)msgBottomMistRange; // IMP: 0x040f40
- (void)setMsgBottomMistRange:(double)arg1; // IMP: 0x040f84
- (BOOL)profileTopMistEnabled; // IMP: 0x040fc4
- (void)setProfileTopMistEnabled:(BOOL)arg1; // IMP: 0x040ffc
- (double)profileTopMistIntensity; // IMP: 0x04103c
- (void)setProfileTopMistIntensity:(double)arg1; // IMP: 0x041078
- (double)profileTopMistRange; // IMP: 0x0410c4
- (void)setProfileTopMistRange:(double)arg1; // IMP: 0x041108
- (BOOL)profileBottomMistEnabled; // IMP: 0x041148
- (void)setProfileBottomMistEnabled:(BOOL)arg1; // IMP: 0x041180
- (double)profileBottomMistIntensity; // IMP: 0x0411c0
- (void)setProfileBottomMistIntensity:(double)arg1; // IMP: 0x0411fc
- (double)profileBottomMistRange; // IMP: 0x041248
- (void)setProfileBottomMistRange:(double)arg1; // IMP: 0x04128c
- (BOOL)userDetailTopMistEnabled; // IMP: 0x0412cc
- (void)setUserDetailTopMistEnabled:(BOOL)arg1; // IMP: 0x041304
- (double)userDetailTopMistIntensity; // IMP: 0x041344
- (void)setUserDetailTopMistIntensity:(double)arg1; // IMP: 0x041380
- (double)userDetailTopMistRange; // IMP: 0x0413cc
- (void)setUserDetailTopMistRange:(double)arg1; // IMP: 0x041410
- (BOOL)userDetailBottomMistEnabled; // IMP: 0x041450
- (void)setUserDetailBottomMistEnabled:(BOOL)arg1; // IMP: 0x041454
- (double)userDetailBottomMistIntensity; // IMP: 0x041488
- (void)setUserDetailBottomMistIntensity:(double)arg1; // IMP: 0x0414c4
- (double)userDetailBottomMistRange; // IMP: 0x041510
- (void)setUserDetailBottomMistRange:(double)arg1; // IMP: 0x04154c
- (double)dockScale; // IMP: 0x04158c
- (void)setDockScale:(double)arg1; // IMP: 0x04161c
- (double)dockLengthDelta; // IMP: 0x041678
- (void)setDockLengthDelta:(double)arg1; // IMP: 0x041708
- (double)dockHeightDelta; // IMP: 0x04175c
- (void)setDockHeightDelta:(double)arg1; // IMP: 0x0417ec
- (double)backgroundBlurIntensity; // IMP: 0x04183c
- (void)setBackgroundBlurIntensity:(double)arg1; // IMP: 0x041878
- (NSInteger)appearanceMode; // IMP: 0x0418bc
- (void)setAppearanceMode:(NSInteger)arg1; // IMP: 0x0418f4
- (BOOL)useSeparatePageWallpapers; // IMP: 0x041944
- (void)setUseSeparatePageWallpapers:(BOOL)arg1; // IMP: 0x04197c
- (NSInteger)preferredInterfaceStyle; // IMP: 0x0419cc
- (BOOL)isDarkActiveForTraitCollection:(id)arg1; // IMP: 0x0419ec
- (BOOL)showDailySkylightCard; // IMP: 0x041c84
- (void)setShowDailySkylightCard:(BOOL)arg1; // IMP: 0x041cbc
- (BOOL)showBoardPiecesCard; // IMP: 0x041cfc
- (void)setShowBoardPiecesCard:(BOOL)arg1; // IMP: 0x041d34
- (BOOL)showBubbleWall; // IMP: 0x041d74
- (void)setShowBubbleWall:(BOOL)arg1; // IMP: 0x041dac
- (BOOL)bubbleWallGravityEnabled; // IMP: 0x041dec
- (void)setBubbleWallGravityEnabled:(BOOL)arg1; // IMP: 0x041e24
- (BOOL)showCoupleCard; // IMP: 0x041e64
- (void)setShowCoupleCard:(BOOL)arg1; // IMP: 0x041e9c
- (BOOL)showCountdownBar; // IMP: 0x041edc
- (void)setShowCountdownBar:(BOOL)arg1; // IMP: 0x041f14
- (id)normalizedBoardModuleOrder:(id)arg1; // IMP: 0x041f54
- (id)boardModuleOrder; // IMP: 0x0420b0
- (void)setBoardModuleOrder:(id)arg1; // IMP: 0x04210c
- (id)piecesTitle; // IMP: 0x042180
- (void)setPiecesTitle:(id)arg1; // IMP: 0x0421d8
- (id)piecesSubtitleFormat; // IMP: 0x04222c
- (void)setPiecesSubtitleFormat:(id)arg1; // IMP: 0x042278
- (id)piecesQuoteEN; // IMP: 0x0422c4
- (void)setPiecesQuoteEN:(id)arg1; // IMP: 0x042310
- (id)piecesQuoteZH; // IMP: 0x04235c
- (void)setPiecesQuoteZH:(id)arg1; // IMP: 0x0423a8
- (NSInteger)boardCardStyle; // IMP: 0x0423f4
- (void)setBoardCardStyle:(NSInteger)arg1; // IMP: 0x04242c
- (id)coupleBondLabel; // IMP: 0x04246c
- (void)setCoupleBondLabel:(id)arg1; // IMP: 0x0424c4
- (id)coupleLeftName; // IMP: 0x042518
- (void)setCoupleLeftName:(id)arg1; // IMP: 0x042570
- (id)coupleRightName; // IMP: 0x0425bc
- (void)setCoupleRightName:(id)arg1; // IMP: 0x042614
- (id)coupleStartDate; // IMP: 0x042660
- (void)setCoupleStartDate:(id)arg1; // IMP: 0x0426b8
- (id)countdownLabel; // IMP: 0x04270c
- (void)setCountdownLabel:(id)arg1; // IMP: 0x042764
- (id)countdownTargetDate; // IMP: 0x0427b8
- (void)setCountdownTargetDate:(id)arg1; // IMP: 0x042810
- (id)todayMoodText; // IMP: 0x042864
- (void)setTodayMoodText:(id)arg1; // IMP: 0x0428bc
- (NSInteger)moodRadioIndex; // IMP: 0x042910
- (void)setMoodRadioIndex:(NSInteger)arg1; // IMP: 0x04294c
- (id)dailyCustomQuote; // IMP: 0x0429d4
- (void)setDailyCustomQuote:(id)arg1; // IMP: 0x042a20
- (id)habitTitle; // IMP: 0x042a6c
- (void)setHabitTitle:(id)arg1; // IMP: 0x042ac4
- (id)habitEmoji; // IMP: 0x042b18
- (void)setHabitEmoji:(id)arg1; // IMP: 0x042b70
- (id)quickNoteText; // IMP: 0x042bc4
- (void)setQuickNoteText:(id)arg1; // IMP: 0x042c1c
- (id)cycleTodayMood; // IMP: 0x042c70
- (id)habitCheckedDateSet; // IMP: 0x042cf0
- (BOOL)isHabitCheckedInToday; // IMP: 0x042d6c
- (BOOL)toggleHabitCheckInToday; // IMP: 0x042de0
- (id)habitLast14DaysStates; // IMP: 0x042f08
- (NSInteger)habitCurrentStreak; // IMP: 0x043034
- (id)isoDateFormatter; // IMP: 0x043148
- (NSInteger)daysSinceCoupleStart; // IMP: 0x043194
- (NSInteger)daysUntilCountdownTarget; // IMP: 0x043280
- (BOOL)isSectionExpanded:(NSInteger)arg1; // IMP: 0x04336c
- (void)setSection:(NSInteger)arg1 expanded:(BOOL)arg2; // IMP: 0x0433b8
- (id)wallpaperPathForSlot:(NSInteger)arg1; // IMP: 0x043408
- (BOOL)hasCustomWallpaperForSlot:(NSInteger)arg1; // IMP: 0x043454
- (id)wallpaperImageForSlot:(NSInteger)arg1; // IMP: 0x0434a4
- (BOOL)saveWallpaperImage:(id)arg1 forSlot:(NSInteger)arg2; // IMP: 0x0435e4
- (id)effectiveWallpaperForScope:(NSInteger)arg1 dark:(BOOL)arg2 isFallbackFromOtherTheme:(BOOL *)arg3; // IMP: 0x043710
- (id)customWallpaperImage; // IMP: 0x043868
- (void)saveCustomWallpaperImage:(id)arg1; // IMP: 0x043870
- (id)namedImagePathForKey:(id)arg1; // IMP: 0x043878
- (id)namedImageForKey:(id)arg1; // IMP: 0x043974
- (BOOL)saveNamedImage:(id)arg1 forKey:(id)arg2; // IMP: 0x043a30
- (id)messageDressIconPath; // IMP: 0x043c5c
- (id)messageDressIconImage; // IMP: 0x043c9c
- (void)saveMessageDressIconImage:(id)arg1; // IMP: 0x043d4c
- (id)messageInteractIconPath; // IMP: 0x043eb4
- (id)messageInteractIconImage; // IMP: 0x043ef4
- (void)saveMessageInteractIconImage:(id)arg1; // IMP: 0x043fa4
- (id)piecesDirForScope:(id)arg1; // IMP: 0x04410c
- (id)piecesDir; // IMP: 0x0441f8
- (id)sortedPiecesFileNamesForScope:(id)arg1; // IMP: 0x044200
- (id)sortedPiecesFileNames; // IMP: 0x04433c
- (id)piecesImagesForScope:(id)arg1; // IMP: 0x044344
- (id)piecesImages; // IMP: 0x044434
- (void)addPiecesImage:(id)arg1 forScope:(id)arg2; // IMP: 0x04443c
- (void)addPiecesImage:(id)arg1; // IMP: 0x044528
- (void)removePiecesImageAtIndex:(NSUInteger)arg1 forScope:(id)arg2; // IMP: 0x044530
- (void)removePiecesImageAtIndex:(NSUInteger)arg1; // IMP: 0x0445dc
- (void)clearPiecesImagesForScope:(id)arg1; // IMP: 0x0445e4
- (void)clearPiecesImages; // IMP: 0x0446b8
- (id)piecesSlotFilePath:(NSUInteger)arg1; // IMP: 0x0446c0
- (BOOL)hasPiecesImageAtSlot:(NSUInteger)arg1; // IMP: 0x044728
- (void)setPiecesImage:(id)arg1 atSlot:(NSUInteger)arg2; // IMP: 0x044788
- (void)setPiecesImage:(id)arg1 atSlot:(NSUInteger)arg2 completion:(id /* block */)arg3; // IMP: 0x044790
- (id)exportShareCode; // IMP: 0x044880
- (id)exportShareMessage; // IMP: 0x044e90
- (id)previewShareCode:(id)arg1; // IMP: 0x044ee0
- (BOOL)importShareCode:(id)arg1 errorMessage:(id *)arg2; // IMP: 0x0455c0
- (id)customTextColorHex; // IMP: 0x045c54
- (void)setCustomTextColorHex:(id)arg1; // IMP: 0x045ce4
- (id)customTextColor; // IMP: 0x045e64
- (void)setCustomTextColor:(id)arg1; // IMP: 0x045f80
- (id)bentoUnreadAccentColorHex; // IMP: 0x046010
- (void)setBentoUnreadAccentColorHex:(id)arg1; // IMP: 0x046060
- (id)bentoUnreadAccentColor; // IMP: 0x046100
- (void)setBentoUnreadAccentColor:(id)arg1; // IMP: 0x046278
- (id)zoneColorKey:(NSInteger)arg1; // IMP: 0x046308
- (id)zoneScaleKey:(NSInteger)arg1; // IMP: 0x04632c
- (id)textColorHexForZone:(NSInteger)arg1; // IMP: 0x046350
- (void)setTextColorHex:(id)arg1 forZone:(NSInteger)arg2; // IMP: 0x0463b4
- (id)textColorForZone:(NSInteger)arg1; // IMP: 0x04649c
- (id)explicitTextColorForZone:(NSInteger)arg1; // IMP: 0x0464f0
- (void)setTextColor:(id)arg1 forZone:(NSInteger)arg2; // IMP: 0x046720
- (double)fontScaleForZone:(NSInteger)arg1; // IMP: 0x0467b4
- (void)setFontScale:(double)arg1 forZone:(NSInteger)arg2; // IMP: 0x046888
- (void)resetTypographyForZone:(NSInteger)arg1; // IMP: 0x046918
- (void)resetAllZoneTypography; // IMP: 0x0469f4
- (BOOL)registerFontAtPath:(id)arg1 outPostScriptName:(id *)arg2 outDisplayName:(id *)arg3 errorMessage:(id *)arg4; // IMP: 0x046b18
- (id)importedFontList; // IMP: 0x046cd4
- (void)loadPersistedCustomFontIfNeeded; // IMP: 0x046e74
- (BOOL)hasCustomFont; // IMP: 0x0472e4
- (BOOL)importCustomFontFromURL:(id)arg1 errorMessage:(id *)arg2; // IMP: 0x04732c
- (BOOL)selectCustomFontWithID:(id)arg1; // IMP: 0x0477c4
- (BOOL)deleteCustomFontWithID:(id)arg1; // IMP: 0x047a4c
- (void)clearCustomFont; // IMP: 0x047bd8
- (double)globalFontScale; // IMP: 0x047be0
- (void)setGlobalFontScale:(double)arg1; // IMP: 0x047c90
- (id)lastVisitedUserID; // IMP: 0x047cf8
- (void)setLastVisitedUserID:(id)arg1; // IMP: 0x047d44
- (id)lastVisitedSecUID; // IMP: 0x047d88
- (void)setLastVisitedSecUID:(id)arg1; // IMP: 0x047dd4
- (id)lastVisitedChatSessionID; // IMP: 0x047e18
- (void)setLastVisitedChatSessionID:(id)arg1; // IMP: 0x047e64
- (id)lastVisitedChatPeerUID; // IMP: 0x047ea8
- (void)setLastVisitedChatPeerUID:(id)arg1; // IMP: 0x047ef4
- (id)lastVisitedChatTitle; // IMP: 0x047f38
- (void)setLastVisitedChatTitle:(id)arg1; // IMP: 0x047f84
- (NSInteger)lastVisitedChatConvType; // IMP: 0x047fc8
- (void)setLastVisitedChatConvType:(NSInteger)arg1; // IMP: 0x048008
- (id)customFontOfSize:(double)arg1 weight:(double)arg2; // IMP: 0x04804c
- (void)notifyChange; // IMP: 0x0480b0
- (NSUInteger)wallpaperRevision; // IMP: 0x0480dc
- (void)setWallpaperRevision:(NSUInteger)arg1; // IMP: 0x0480e0
- (id)customFontDisplayName; // IMP: 0x0480e4
- (void)setCustomFontDisplayName:(id)arg1; // IMP: 0x0480e8
- (id)customFontPostScriptName; // IMP: 0x0480ec
- (void)setCustomFontPostScriptName:(id)arg1; // IMP: 0x0480f0
- (id)activeCustomFontID; // IMP: 0x0480f4
- (void)setActiveCustomFontID:(id)arg1; // IMP: 0x0480f8
- (id)defaults; // IMP: 0x0480fc
- (void)setDefaults:(id)arg1; // IMP: 0x048100
- (id)storageDir; // IMP: 0x04811c
- (void)setStorageDir:(id)arg1; // IMP: 0x048120
- (id)namedImageCache; // IMP: 0x048124
- (void)setNamedImageCache:(id)arg1; // IMP: 0x048128
- (id)wallpaperCache; // IMP: 0x048144
- (void)setWallpaperCache:(id)arg1; // IMP: 0x048148
- (id)cachedCustomTextColor; // IMP: 0x048164
- (void)setCachedCustomTextColor:(id)arg1; // IMP: 0x048168
- (id)cachedCustomTextColorHex; // IMP: 0x048184
- (void)setCachedCustomTextColorHex:(id)arg1; // IMP: 0x048188
- (id)cachedBentoUnreadColor; // IMP: 0x04818c
- (void)setCachedBentoUnreadColor:(id)arg1; // IMP: 0x048190
- (id)cachedChatNicknameColor; // IMP: 0x0481ac
- (void)setCachedChatNicknameColor:(id)arg1; // IMP: 0x0481b0
- (id)zoneColorCache; // IMP: 0x0481cc
- (void)setZoneColorCache:(id)arg1; // IMP: 0x0481d0
- (BOOL)globalFontScaleLoaded; // IMP: 0x0481ec
- (void)setGlobalFontScaleLoaded:(BOOL)arg1; // IMP: 0x0481f4
- (double)cachedGlobalFontScale; // IMP: 0x0481fc
- (void)setCachedGlobalFontScale:(double)arg1; // IMP: 0x048204
- (BOOL)customFontRegistered; // IMP: 0x04820c
- (void)setCustomFontRegistered:(BOOL)arg1; // IMP: 0x048214
@end
