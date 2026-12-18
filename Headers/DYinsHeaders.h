//
//  DYinsHeaders.h
//  Master Umbrella Header for DYins (v1.1.8) - 519 Recovered Classes
//
#pragma once
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <CoreGraphics/CoreGraphics.h>
#import <AVFoundation/AVFoundation.h>
#import <AVKit/AVKit.h>
#import <CoreMedia/CoreMedia.h>
#import <WebKit/WebKit.h>
#import <Photos/Photos.h>
#import <PhotosUI/PhotosUI.h>
#import <Vision/Vision.h>
#import <SafariServices/SafariServices.h>
#import "DYinsProtocols.h"
#import "HostAppHeaders.h"
#import "DYinsKeys.h"
#import "DYinsRuntimeCompat.h"
#import "DYinsGlobalSymbols.h"

// Forward Declarations
@class DKPadTimeInsets, DKProgressTimeView, DKShareCircleImageState, DKShareCircleGlassView, DKFeedCardBackdropView, DKChatMenuCornerState;
@class DKChatMenuIconState, DKRichCenterState, DKDetailTableReference, DKChatStreakTips, DKChatTopSlot, DKChatTopLayout;
@class DKAdjustSpec, DKSettingsValue, DKComposeTouchRegion, DKGlassFlexView, DKChatTopBlur, DKSVGDocumentCheck;
@class DKPromptAction, DKPromptContent, DKPromptSession, DKPromptWindowObserver, DKPromptScenePresenter, DKPromptCoordinator;
@class DKPromptQueueItem, DKPromptQueue, DKPromptTouchRecognizer, DKPromptView, TKKSChatItem, TKKSSkylightAvatarItem;
@class TKKSConfig, TKKSConfigPreset, TKKSConfigPresetStore, TKKSConfigPresetManagerViewController, TKKSSectionBucket, TKKSMessageStore;
@class TKKSRuntime, DIDYskinImagePickerHelper, TKKSSettingsViewController, TKKSChatBackingState, TKKSChatSlotVisualState, TKKSChatEditorInk;
@class TKKSChatInputDockState, TKKSChatCoordinator, TKKSGroupTabsAppearance, TKKSChatHook, TKKSCommentWallpaper, TKKSCommentWallpaperHook;
@class TKKSFeedHeight, TKKSHomeNativePresentation, TKKSHomeChannelWheel, TKKSHomeTopState, TKKSHomeRailGlyphView, TKKSHomeRailIcon;
@class TKKSHomeRailState, TKKSTrackBinding, TKKSProgressUnderlay, TKKSFeedOffsets, TKKSHomeHook, TKKSStreakSnapshot;
@class TKKSMessageCoordinator, TKKSMessageHook, TKKSProfileGridCardHook, TKKSProfileCoordinator, TKKSProfileHook, TKKSDockIconView;
@class TKKSDockPresentationView, TKKSSystemDockBar, TKKSSystemDockPress, TKKSHomepageDockState, TKKSFullScreenBar, TKKSTabBarHook;
@class TKKSUserDetailCoordinator, TKKSUserDetailHook, TKKSCardDataBus, TKKSAvatarEntry, TKKSCardMediaServer, TKKSExternalCardMeta;
@class TKKSCardImportResult, TKKSCardRepository, TKKSWeakScriptProxy, TKKSCardRuntimePool, TKKSCardWebSlotView, DIDYskinPresetPreviewVC;
@class DIDYskinFriendSelectVC, DIDYskinMessageGroupManagerVC, DIDYskinProfileLiveWindow, DIDYskinProfileLiveWorkshopVC, TKKSBackgroundView, TKKSBubbleWallView;
@class TKKSCardSizeInputModalVC, TKKSCardStudioFullPreviewVC, TKKSExternalCardPreviewVC, TKKSCardStudioViewController, TKKSChannelGroup, TKKSChannelGroupCardView;
@class TKKSChatEditorialNavBar, TKKSChatTelegramOverlayView, TKKSChatTelegramCellDecorView, TKKSCoupleCardView, TKKSCountdownBarView, TKKSDailyAvatarCell;
@class TKKSDailySkylightCardView, TKKSFilterPillBar, TKKSInsRulerSlider, TKKSInsCardMaterialSheetVC, TKKSGlassCardView, TKKSOrbitalRimGlowView;
@class TKKSImageLoader, TKKSFeatherMistView, TKKSLetterGroup, TKKSLetterPaperView, TKKSLetterGroupCardView, TKKSBentoPolaroidHeaderView;
@class TKKSCoverFlowHeaderView, TKKSPostcardDeskHeaderView, TKKSCalendarDiaryHeaderView, DICommentSortOrder, DICommentSortSession, DICommentSortButton;
@class DISortItem, DICommentRegionDialogOverlay, DICommentSortMenuRow, DICommentSortPopoverOverlay, DICommentSortPanel, TKKSScrollableTableView;
@class TKKSConversationRow, TKKSAccordionSectionCell, TKKSMessageOverlayView, TKKSMusicPlayerBridge, TKKSMusicScriptProxy, TKKSMusicPlayerCardView;
@class TKKSTiltedPhotoCell, TKKSPiecesHeaderView, TKKSProfileSnapshot, TKKSProfileNavBar, TKKSProfileBioView, TKKSProfileEditorialHeaderView;
@class TKKSProfileTabPillBar, TKKSProfileLayoutSpec, TKKSProfileLayoutCatalog, TKKSProfileLayoutPickerViewController, TKKSProfileShortcutPill, TKKSProfileShortcutsView;
@class TKKSRailGroup, TKKSRailChatCell, TKKSRailFloatingView, TKKSRailGroupCardView, TKKSUnifiedCardStackView, TKKSCardTemplate;
@class TKKSCardInstance, TKKSUnifiedCardStore, TKKSUserDetailExtensionItem, TKKSUserDetailSnapshot, TKKSUserDetailBackdropView, TKKSUserDetailNavBar;
@class TKKSUserDetailBioView, TKKSUserDetailHeaderView, TKKSUserDetailExtensionPopoverView, TKKSOrbitBubbleNode, TKKSWaveAvatarHeaderView, TKPureCardViewState;
@class TKPureCardLayout, DY778SparkPanelBinding, DY778SparkController, DAISparkFriend, DAISparkFriendRowCell, DAIAutoSparkTargetsVC;
@class DAIAutoSparkStatusVC, DAIAutoSpark, DAIConfig, DAIConfirmGuard, DAIJokerTarget, DAIJokerQuickButtonTarget;
@class DAIJokerProfile, DAILiveRareGiftVaultVC, DAILiveRareGiftOverlayCell, DAILiveRareGiftOverlayPage, DAILiveLocalGift, DAIMiniAppAdSkip;
@class DAIRecallArchiveViewController, DAIRecallGuard, DAITheme, DAIInsDialogAction, DAIVideoExtractor, DILiveBannerTarget;
@class DIProAudioBannerTarget, DIProVoiceHubVC, DIProCommentWaveBtn, DIProFontManagerVC, DIProLiveRecorder, DIProLiveLikeEngine;
@class DIProLuckyAssistant, DIProSFManageVC, DIToastCenterVC, DIChatTimeCellState, DILiveMysteryProfile, DILiveMysteryRecord;
@class DILiveMysteryRosterVC, DILiveMysterySettingsVC, DILiveMysteryOverlayCell, DILiveMysteryOverlayPage, DILiveSuitePageController, DKCommentBarGlassView;
@class DY778AvatarRequest, DY778AvatarCache, DY778AvatarBindingState, DY778CredentialCard, DY778CredentialPage, DY778StatsCommentLabelState;
@class DY778StatsEditGestureTarget, DY778StatsVideoController, DY778StatsVideoListController, DY778DisplayStatsSettingsController, DY778DrawCard, DY778DrawCenter;
@class DY778FansCheckinBatch, DY778FansCheckinRunner, DY778FansCheckinRosterRefresh, DKCommentHeaderState, DKHeaderCountPin, DY778FansProfileButton;
@class DY778FansLevelBinding, DY778FansProfileLevelTarget, DY778FansLevelLabel, DY778FansLevelEditor, DY778FansBatchEditor, DY778FansLibraryEditor;
@class DY778FansResult, DY778FansQuerySession, DY778FansRowCell, DY778FansRedirector, DY778FansService, DY778FansQueryController;
@class DY778FansWebClient, DY778FollowJob, DY778FollowViewController, DY778LampVisit, DY778LampRun, DY778LampWeakHost;
@class DY778ListClearReceipt, DY778ListClearJob, DY778ListClearSettingsViewController, DY778ListFolderPrivacyBadge, DY778ListFolderViewController, DY778ListNativeRequest;
@class DY778LARoomTransfer, DY778LAPanel, DY778LAEntry, DY778LAPanelCanvas, DY778LAAppearanceSample, DY778LAAppearanceEditor;
@class DY778LAAudiencePill, DY778LAAudienceCell, DY778LARoomGiftList, DY778LAAudienceFallback, DY778LAAudienceSheet, DY778LABattle;
@class DY778LABoard, DY778LAClubSession, DY778LAPKContributions, DY778LAPKDisclosure, DY778LADisplayCatalogStorage, DY778LAGiftPill;
@class DY778LAGiftCell, DY778LAGiftDetailView, DY778LAGiftLedger, DKDanmakuIdentity, DKDanmakuLabelState, DKDanmakuImageState;
@class DY778LAPKPage, DY778LAVisitorBootstrap, DY778LAClient, DY778LAStream, DY778LAPush, DY778LAPKMonitor;
@class DY778LAStateView, DY778LAGroupSurface, DY778LAStateCell, DY778LAStatusLabel, DY778LAPillButton, DY778LAOverlay;
@class DY778LAPage, DY778LABand, DY778LATag, DY778LAMetric, DY778LAIdentity, DY778LAAnchorCell;
@class DY778LAValuePill, DY778LAContributorCell, DY778LAPKScoreRow, DY778LAPKScoreView, DY778LAJumpPrompt, DY778LiveAppearancePreview;
@class DY778LiveAppearanceEditor, DY778LiveAppearanceDraft, DY778LiveEntryRecord, DY778LiveEntryTile, DY778LiveEntryCollection, DY778EntryIconPicker;
@class DY778LiveEntryImageView, DY778LiveEntryDockMemory, DY778LiveEntryDock, DY778LiveFloatingButton, DY778GuestBrowserController, DY778IdentityState;
@class DY778IdentityEntryContext, DY778IdentityPresentationEpoch, DY778LiveIdentityScope, DY778LiveCapsule, DY778OverlayDoubleTap, DY778OverlaySession;
@class DY778PKNodes, DY778PKNumber, DY778PKOverlay, DY778LivePKBar, DY778LivePointsRecord, DY778LivePointsRunner;
@class DY778PreviewFormatter, DY778PreviewPassThroughContainer, DY778PreviewPreviewState, DY778PreviewMountRegistry, DY778PreviewRoomSession, DY778LiveRoomHistoryView;
@class DY778LiveRoomPlayerProbe, DY778RoomRetirement, DY778RoomHistory, DY778LiveRoomRoute, DY778LiveToolsLongPress, DY778LiveToolsState;
@class DY778LiveToolsEditorController, DY778RadarLinkResolver, DY778RadarLookupRequest, DY778RadarApi, DIFilterSnapshot, DY778RadarRequest;
@class DY778RadarNetwork, DY778RadarStore, DY778RadarTableController, DY778RecordDurationState, DY778RETarget, DY778REScan;
@class DY778REModernPage, DY778RECard, DY778REPanel, DY778REPanelTouchObserver, DY778RELease, DY778RECoordinator;
@class DY778RedEnvelopeHistoryController, DY778REQuietHost, DY778REQuietTicket, DY778REQBusinessOpen, DY778REQuietSession, DY778REWebPage;
@class DY778SeatAudienceBinding, DY778SeatAudienceState, DY778SeatAudienceReading, DY778SLCoordinator, DY778SLAuto, DY778SLNativeCall;
@class DY778SLOTarget, DY778SLRecords, DY778SLPanel, DY778SLHistoryController, DIDonateSheetViewController, DIBackupDocumentPickerDelegate;
@class DIAudioSpectrumButton, DIUpdateLogViewController, DIDisclaimerViewController, DIDiagFloatingPill, DIWrenchCaptureContext, DIAuthorWrenchOverlayView;
@class DIAuthorWrenchWindow, DIAuthorWrenchViewController, DIFeedbackAttachment, DIBugFeedbackViewController, DICustomColorPickerRelay, DIPendingHookRecord;
@class DIInsVariableBlurView, DIInsIGCommentItem, DIInsIGCommentRowCell, DIInsIGCommentSheet, DIInsNativeCommentLeftActionProxy, DIInsParsedStream;
@class DIInsParsedResult, DIInsCustomParseCardOverlay, DIWorkDataWindow, DIWorkDataAPIConfigVC, DIWorkDataPanelVC, DIMoreMenuDisplayItem;
@class DIInsEnhancedMoreMenuOverlay, DIInsEnhancedMoreRowView, DIInsEnhancedMoreFloatButton, DIPetdexGridCell, DIPetdexPickerViewController, DIMoreIconPickerDelegate;
@class DIInsEnhancedMoreCustomizeVC, DIFeedBtnState, DIInsFakeLongPressGesture, DIInsRepostRowView, DIInsMoreHitView, DIInsMoreRowView;
@class DIInsAuthorBarView, DIInsCaptionOverlayView, DIInsTopBarOverlay, DIFollowPromptConfirmHelper, DIHomeUFIButton, DIHomePlayerItemObserver;
@class DIInsHomeImageLoader, DIInsHomeTextLink, DIInsHomePostItem, DIInsHomeStoryAuthor, DIInsHomeFeedStore, DIInsFallbackCommentSheet;
@class DIInsHomeSkeletonView, DIInsIGVariableBlurView, DIInsHomeHeaderButton, DIInsHomeHeaderView, DIInsHomeStoryCell, DIInsHomeStoryTrayView;
@class DIInsCyclingSubtitleView, DIInsHomePostCell, DIInsHeroGlassPauseView, DIInsHomeReelsPageCell, DIInsBouncingDotsFooterView, DIInsHomeHeroOverlayView;
@class DIInsHomeFeedContainerView, DIInsMotionHeartView, DIInsGlassCircleButton, DIInsPlaybackToggleView, DIProfilePageBridge, DIProfImageSaveProxy;
@class DIInsIconicNoteBubbleView, DIInsNoteComposerOverlay, DIInsProfileNavOverlay, DIInsProfileHeaderCardView, DIProfPreviewLongPressHandler, DIProfAvatarVCLongPressHandler;
@class DIInsMoreMenuEntry, DIInsMoreMenuRowButton, DIInsProfileMoreMenuOverlay, DIInsCustomProgressOverlayView, DIQPNoKeyWindow, DIQuickPanelHomeVC;
@class DIQuickPanelSheetVC, DIInsRepostToastView, DIInsThoughtBubbleView, DIInsFloatingRepostBubbleView, DIInsRepostComposerOverlay, DIInsLiveRightStackHUD;
@class DIInsLiveRightSpacingHUD, DIInsLiveInfoHUD, DIInsTouchForwardingGlassView, DIInsFauxLiquidGlassView, DIDateFormatEditorViewController, DIInsTabSlot;
@class DIInsLiquidGlassIndicatorView, DIInsIGTabButton, DIInsLiquidGlassTabBarView, DITopDropNoKeyWindow, DITopDropSliderPill, DITopDropMenuVC;
@class DITopDropCustomizeVC, DILiveLiquidInfoPillView, DIFollowProgressOverlayView, DIXCustomIconPickerHost, DIToolboxNoKeyWindow, DILiquidToolboxSheetVC;
@class DIDuoSideDockView, DIXPassthroughWindow, DIDuoDockLiveAdjustVC, DIXStyleLiveAdjustVC, DIXActionPillButton, DIXCaptionLink;
@class DIXFeedBottomOverlay, DIXHalfSwitchSheet, DIXActionOrderHalfSheet, DIInlineChoiceMeta, DISegmentedPillControl, DKColorSample;
@class DISettingsChoiceSheet, DIInsRulerSlider, DISettingsSliderSheet, DISettingsHeroCardView, DISettingsRowCell, DISearchEntry;
@class DISettingsBlockLayoutView, DISettingsViewController, DIInsTextInputModalVC, DIColorPickerRelay, DISettingsRow, DISettingsSection;
@class DISettingsPage, DKInfoCopyHandler, DKListenHitRegion, DKListenHitLayer, DKChatGlassBacking, DKChatGlassLayerBacking;
@class DKChatGlassShadowBacking, DKChatGlassView, DKChatGlassSlot, DKChatGlassMask, DKChatGlassStore, DKPreviewRowState;
@class DKMediaDownloader, DKMediaSaveHUD, DKChatLayoutReference, DKMediaCandidate, DKMediaSaveItem, DKMediaSaveTask;
@class DKNoteScrollerClipping, DKNoteGlassHit, DKNoteNativeParts, DKNoteNativeGlassItem, DKNoteNativeGlassState, DKNoteSegmentedOverflow;
@class DKTipsGlassState, DKPlaybackRowType, DKPlaybackStackKind;


#import "DYins_DK_Classes.h"
#import "DYins_DY778_Classes.h"
#import "DYins_TKKS_Classes.h"
#import "DYins_DAI_Classes.h"
#import "DYins_DIPro_Classes.h"
#import "DYins_DI_Classes.h"
#import "DYins_DIIns_Classes.h"
#import "DYins_DIX_Classes.h"

// Categories
@interface NSUserDefaults (DKSettingsStore) <DKSettingsStore>
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)dk_keysWithPrefix:(id)arg1; // IMP: 0x02a55c
@end

@interface UIViewController (DYInsModalDismiss)
- (void)dyinsDismissModal; // IMP: 0x191ba0
@end

@interface UIView (DY778PreviewHost) <DY778PreviewHostNode>
@property (atomic, readonly) NSUInteger hash;
@property (atomic, readonly) Class superclass;
@property (atomic, readonly, copy) NSString *description;
@property (atomic, readonly, copy) NSString *debugDescription;
- (id)dy778_previewParent; // IMP: 0x2f2640
- (id)dy778_previewContent; // IMP: 0x2f2644
- (BOOL)dy778_previewIsCard; // IMP: 0x2f2694
- (BOOL)dy778_previewIsCell; // IMP: 0x2f2698
- (BOOL)dy778_previewIsScroll; // IMP: 0x2f26d0
- (BOOL)dy778_previewIsVisible; // IMP: 0x2f26fc
- (id)dy778_previewMount; // IMP: 0x2f2734
- (void)dy778_setPreviewMount:(id)arg1; // IMP: 0x2f2740
@end
