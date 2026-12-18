//
//  DYinsProtocols.h
//  Auto-recovered Objective-C Protocols from DYins.dylib (v1.1.8)
//
#pragma once
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>
#import <AVFoundation/AVFoundation.h>

@protocol DKSettingsStore <NSObject>
- (id)objectForKey:(id)arg1;
- (void)setObject:(id)arg1 forKey:(id)arg2;
- (void)removeObjectForKey:(id)arg1;
- (id)dk_keysWithPrefix:(id)arg1;
@end

@protocol TKKSMessageOverlayDelegate <NSObject>
@optional
- (void)overlayDidSelectChatItem:(id)arg1;
- (void)overlayDidLongPressChatItem:(id)arg1 anchor:(id)arg2 point:(CGPoint)arg3;
- (id)overlaySwipeActionsForChatItem:(id)arg1;
- (void)overlayDidSelectSkylightAvatar:(id)arg1;
- (void)overlayDidSelectDailySkylightItem:(id)arg1;
- (void)overlayDidUpdateDailyCardVisibility;
- (void)overlayDidRequestRefresh;
- (void)overlayDidTapOpenSettings;
- (void)overlayDidTapEditTitleSubtitle;
- (void)overlayDidTapEditQuote;
- (void)overlayDidTapPickNamedImage:(id)arg1;
- (void)overlayDidTapEditCoupleName:(BOOL)arg1;
- (void)overlayDidTapEditCoupleInfo;
- (void)overlayDidTapEditCountdown;
- (void)overlayDidRequestBoardCardEditor:(NSInteger)arg1;
- (void)overlayDidTapMenuButton;
- (void)overlayDidTapInteractButton;
- (void)overlayDidTapSearchButton;
- (void)overlayDidTapPlusButton;
- (void)overlayDidUpdateStatusBarStyle;
@end

@protocol TKKSProfileNavBarDelegate <NSObject>
- (void)profileNavBarDidTapDress;
- (void)profileNavBarDidTapAddFriend;
- (void)profileNavBarDidTapVisitor;
- (void)profileNavBarDidTapSearch;
- (void)profileNavBarDidTapMenu;
@optional
- (void)profileNavBarDidTapStar;
@end

@protocol TKKSProfileEditorialHeaderDelegate <NSObject>
- (void)profileHeaderDidTapAvatar;
- (void)profileHeaderDidTapAvatarPlus;
- (void)profileHeaderDidTapEditProfile;
- (void)profileHeaderDidTapAccountSwitch;
- (void)profileHeaderDidTapMentionURL:(id)arg1 releasedAt:(double)arg2;
- (void)profileHeaderDidTapStatAtIndex:(NSInteger)arg1;
@end

@protocol TKKSUserDetailNavBarDelegate <NSObject>
- (void)userDetailNavBarDidTapBack;
- (void)userDetailNavBarDidTapUrge;
- (void)userDetailNavBarDidTapSearch;
- (void)userDetailNavBarDidTapMore;
@optional
- (void)userDetailNavBarDidTapStar;
@end

@protocol TKKSUserDetailHeaderDelegate <NSObject>
- (void)userDetailHeaderDidTapAvatar;
- (void)userDetailHeaderDidTapCopyDouyinID:(id)arg1;
- (void)userDetailHeaderDidTapMentionURL:(id)arg1 releasedAt:(double)arg2;
- (void)userDetailHeaderDidTapStatAtIndex:(NSInteger)arg1;
- (void)userDetailHeaderDidTapFollow;
- (void)userDetailHeaderDidTapMessage;
- (void)userDetailHeaderDidTapRecommend;
- (void)userDetailHeaderDidTapUrge;
- (void)userDetailHeaderDidTapExtensionFromAnchorRect:(CGRect)arg1;
@end

@protocol TKKSProfileTabPillBarDelegate <NSObject>
- (void)profileTabPillBarDidSelectIndex:(NSInteger)arg1;
@end

@protocol DY778PreviewHostNode <NSObject>
- (id)dy778_previewParent;
- (id)dy778_previewContent;
- (BOOL)dy778_previewIsCard;
- (BOOL)dy778_previewIsCell;
- (BOOL)dy778_previewIsScroll;
- (BOOL)dy778_previewIsVisible;
- (id)dy778_previewMount;
- (void)dy778_setPreviewMount:(id)arg1;
@end

@protocol DY778PreviewMount <NSObject>
- (id)previewHost;
- (void)retirePreviewMount;
@end
