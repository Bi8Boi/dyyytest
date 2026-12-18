// ============================================================================
//  TKKSUserDetailSnapshot.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSUserDetailSnapshot : NSObject
//  Layout    : Binary Class @ 0x882cf8 | Instance Size: 160 bytes
//  Members   : 22 ivars, 22 properties, 46 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation TKKSUserDetailSnapshot

@implementation TKKSUserDetailSnapshot

// [0x17ffdc..0x1800a4]
- (id)init {
    DYVal r1;
    r1 = [super init];
    if (!r1) goto label_0x180098;
    *(r1 + 0x10) = @"";
    *(r1 + 0x18) = @"";
    *(r1 + 0x20) = @"";
    *(r1 + 0x28) = @"";
    *(r1 + 0x30) = NSDictionary0__struct;
    *(r1 + 0x50) = NSArray0__struct;
    *(r1 + 0x58) = @"0";
    *(r1 + 0x60) = @"0";
    *(r1 + 0x68) = @"0";
    *(r1 + 0x90) = @[@"作品", @"喜欢"];
    *(r1 + 0xa) = 1;

label_0x180098: ;
    return r1;
}

// [0x1800a4..0x1800a8]
- (id)userID {
    return self->_userID;
}

// [0x1800a8..0x1800ac]
- (void)setUserID:(id)userID {
    self->_userID = userID;
    return;
}

// [0x1800ac..0x1800b0]
- (id)nickname {
    return self->_nickname;
}

// [0x1800b0..0x1800b4]
- (void)setNickname:(id)nickname {
    self->_nickname = nickname;
    return;
}

// [0x1800b4..0x1800b8]
- (id)douyinID {
    return self->_douyinID;
}

// [0x1800b8..0x1800bc]
- (void)setDouyinID:(id)douyinID {
    self->_douyinID = douyinID;
    return;
}

// [0x1800bc..0x1800c0]
- (id)signature {
    return self->_signature;
}

// [0x1800c0..0x1800c4]
- (void)setSignature:(id)signature {
    self->_signature = signature;
    return;
}

// [0x1800c4..0x1800c8]
- (id)signatureLinks {
    return self->_signatureLinks;
}

// [0x1800c8..0x1800cc]
- (void)setSignatureLinks:(id)signatureLinks {
    self->_signatureLinks = signatureLinks;
    return;
}

// [0x1800cc..0x1800d0]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x1800d0..0x1800d4]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}

// [0x1800d4..0x1800d8]
- (id)avatarImage {
    return self->_avatarImage;
}

// [0x1800d8..0x1800f4]
- (void)setAvatarImage:(id)avatarImage {
    self->_avatarImage = avatarImage;
    return;
}

// [0x1800f4..0x1800f8]
- (id)coverURL {
    return self->_coverURL;
}

// [0x1800f8..0x1800fc]
- (void)setCoverURL:(id)coverURL {
    self->_coverURL = coverURL;
    return;
}

// [0x1800fc..0x180100]
- (BOOL)hasStory {
    return self->_hasStory;
}

// [0x180100..0x180104]
- (void)setHasStory:(BOOL)hasStory {
    self->_hasStory = hasStory;
    return;
}

// [0x180104..0x180108]
- (id)tags {
    return self->_tags;
}

// [0x180108..0x18010c]
- (void)setTags:(id)tags {
    self->_tags = tags;
    return;
}

// [0x18010c..0x180110]
- (id)praiseText {
    return self->_praiseText;
}

// [0x180110..0x180114]
- (void)setPraiseText:(id)praiseText {
    self->_praiseText = praiseText;
    return;
}

// [0x180114..0x180118]
- (id)followingText {
    return self->_followingText;
}

// [0x180118..0x18011c]
- (void)setFollowingText:(id)followingText {
    self->_followingText = followingText;
    return;
}

// [0x18011c..0x180120]
- (id)followerText {
    return self->_followerText;
}

// [0x180120..0x180124]
- (void)setFollowerText:(id)followerText {
    self->_followerText = followerText;
    return;
}

// [0x180124..0x180128]
- (NSInteger)followStatus {
    return self->_followStatus;
}

// [0x180128..0x18012c]
- (void)setFollowStatus:(NSInteger)followStatus {
    self->_followStatus = followStatus;
    return;
}

// [0x18012c..0x180130]
- (NSInteger)followerStatus {
    return self->_followerStatus;
}

// [0x180130..0x180134]
- (void)setFollowerStatus:(NSInteger)followerStatus {
    self->_followerStatus = followerStatus;
    return;
}

// [0x180134..0x180138]
- (id)followButtonTitle {
    return self->_followButtonTitle;
}

// [0x180138..0x18013c]
- (void)setFollowButtonTitle:(id)followButtonTitle {
    self->_followButtonTitle = followButtonTitle;
    return;
}

// [0x18013c..0x180140]
- (BOOL)canShowUrgeButton {
    return self->_canShowUrgeButton;
}

// [0x180140..0x180144]
- (void)setCanShowUrgeButton:(BOOL)canShowUrgeButton {
    self->_canShowUrgeButton = canShowUrgeButton;
    return;
}

// [0x180144..0x180148]
- (BOOL)canShowMessageButton {
    return self->_canShowMessageButton;
}

// [0x180148..0x18014c]
- (void)setCanShowMessageButton:(BOOL)canShowMessageButton {
    self->_canShowMessageButton = canShowMessageButton;
    return;
}

// [0x18014c..0x180150]
- (BOOL)canShowRecommendButton {
    return self->_canShowRecommendButton;
}

// [0x180150..0x180154]
- (void)setCanShowRecommendButton:(BOOL)canShowRecommendButton {
    self->_canShowRecommendButton = canShowRecommendButton;
    return;
}

// [0x180154..0x180158]
- (id)extensionItems {
    return self->_extensionItems;
}

// [0x180158..0x18015c]
- (void)setExtensionItems:(id)extensionItems {
    self->_extensionItems = extensionItems;
    return;
}

// [0x18015c..0x180160]
- (id)tabTitles {
    return self->_tabTitles;
}

// [0x180160..0x180164]
- (void)setTabTitles:(id)tabTitles {
    self->_tabTitles = tabTitles;
    return;
}

// [0x180164..0x180168]
- (NSInteger)selectedTabIndex {
    return self->_selectedTabIndex;
}

// [0x180168..0x18016c]
- (void)setSelectedTabIndex:(NSInteger)selectedTabIndex {
    self->_selectedTabIndex = selectedTabIndex;
    return;
}

// [0x18016c..0x1801c4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
