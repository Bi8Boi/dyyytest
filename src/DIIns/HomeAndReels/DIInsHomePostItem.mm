// ============================================================================
//  DIInsHomePostItem.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHomePostItem : NSObject
//  Layout    : Binary Class @ 0x887d20 | Instance Size: 312 bytes
//  Members   : 49 ivars, 49 properties, 99 methods, 0 helper/hook funcs
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIInsHomePostItem

@implementation DIInsHomePostItem

// [0x3e6d00..0x3e6d04]
- (id)itemID {
    return self->_itemID;
}

// [0x3e6d04..0x3e6d08]
- (void)setItemID:(id)itemID {
    self->_itemID = itemID;
    return;
}

// [0x3e6d08..0x3e6d0c]
- (id)rawAwemeModel {
    return self->_rawAwemeModel;
}

// [0x3e6d0c..0x3e6d28]
- (void)setRawAwemeModel:(id)rawAwemeModel {
    self->_rawAwemeModel = rawAwemeModel;
    return;
}

// [0x3e6d28..0x3e6d2c]
- (id)rawAuthorModel {
    return self->_rawAuthorModel;
}

// [0x3e6d2c..0x3e6d48]
- (void)setRawAuthorModel:(id)rawAuthorModel {
    self->_rawAuthorModel = rawAuthorModel;
    return;
}

// [0x3e6d48..0x3e6d4c]
- (id)authorUID {
    return self->_authorUID;
}

// [0x3e6d4c..0x3e6d50]
- (void)setAuthorUID:(id)authorUID {
    self->_authorUID = authorUID;
    return;
}

// [0x3e6d50..0x3e6d54]
- (id)authorSecUID {
    return self->_authorSecUID;
}

// [0x3e6d54..0x3e6d58]
- (void)setAuthorSecUID:(id)authorSecUID {
    self->_authorSecUID = authorSecUID;
    return;
}

// [0x3e6d58..0x3e6d5c]
- (id)authorName {
    return self->_authorName;
}

// [0x3e6d5c..0x3e6d60]
- (void)setAuthorName:(id)authorName {
    self->_authorName = authorName;
    return;
}

// [0x3e6d60..0x3e6d64]
- (id)authorAvatarURLs {
    return self->_authorAvatarURLs;
}

// [0x3e6d64..0x3e6d68]
- (void)setAuthorAvatarURLs:(id)authorAvatarURLs {
    self->_authorAvatarURLs = authorAvatarURLs;
    return;
}

// [0x3e6d68..0x3e6d6c]
- (BOOL)isFollowed {
    return self->_isFollowed;
}

// [0x3e6d6c..0x3e6d70]
- (void)setIsFollowed:(BOOL)isFollowed {
    self->_isFollowed = isFollowed;
    return;
}

// [0x3e6d70..0x3e6d74]
- (BOOL)isVerified {
    return self->_isVerified;
}

// [0x3e6d74..0x3e6d78]
- (void)setIsVerified:(BOOL)isVerified {
    self->_isVerified = isVerified;
    return;
}

// [0x3e6d78..0x3e6d7c]
- (BOOL)hasActiveStory {
    return self->_hasActiveStory;
}

// [0x3e6d7c..0x3e6d80]
- (void)setHasActiveStory:(BOOL)hasActiveStory {
    self->_hasActiveStory = hasActiveStory;
    return;
}

// [0x3e6d80..0x3e6d84]
- (BOOL)isLiving {
    return self->_isLiving;
}

// [0x3e6d84..0x3e6d88]
- (void)setIsLiving:(BOOL)isLiving {
    self->_isLiving = isLiving;
    return;
}

// [0x3e6d88..0x3e6d8c]
- (id)captionText {
    return self->_captionText;
}

// [0x3e6d8c..0x3e6d90]
- (void)setCaptionText:(id)captionText {
    self->_captionText = captionText;
    return;
}

// [0x3e6d90..0x3e6d94]
- (id)textLinks {
    return self->_textLinks;
}

// [0x3e6d94..0x3e6d98]
- (void)setTextLinks:(id)textLinks {
    self->_textLinks = textLinks;
    return;
}

// [0x3e6d98..0x3e6d9c]
- (id)musicText {
    return self->_musicText;
}

// [0x3e6d9c..0x3e6da0]
- (void)setMusicText:(id)musicText {
    self->_musicText = musicText;
    return;
}

// [0x3e6da0..0x3e6da4]
- (NSInteger)createTime {
    return self->_createTime;
}

// [0x3e6da4..0x3e6da8]
- (void)setCreateTime:(NSInteger)createTime {
    self->_createTime = createTime;
    return;
}

// [0x3e6da8..0x3e6dac]
- (id)ipLocation {
    return self->_ipLocation;
}

// [0x3e6dac..0x3e6db0]
- (void)setIpLocation:(id)ipLocation {
    self->_ipLocation = ipLocation;
    return;
}

// [0x3e6db0..0x3e6db4]
- (id)cityCode {
    return self->_cityCode;
}

// [0x3e6db4..0x3e6db8]
- (void)setCityCode:(id)cityCode {
    self->_cityCode = cityCode;
    return;
}

// [0x3e6db8..0x3e6dbc]
- (id)region {
    return self->_region;
}

// [0x3e6dbc..0x3e6dc0]
- (void)setRegion:(id)region {
    self->_region = region;
    return;
}

// [0x3e6dc0..0x3e6dc4]
- (id)formattedTime {
    return self->_formattedTime;
}

// [0x3e6dc4..0x3e6dc8]
- (void)setFormattedTime:(id)formattedTime {
    self->_formattedTime = formattedTime;
    return;
}

// [0x3e6dc8..0x3e6dcc]
- (BOOL)isAlbum {
    return self->_isAlbum;
}

// [0x3e6dcc..0x3e6dd0]
- (void)setIsAlbum:(BOOL)isAlbum {
    self->_isAlbum = isAlbum;
    return;
}

// [0x3e6dd0..0x3e6dd4]
- (id)albumImageURLGroups {
    return self->_albumImageURLGroups;
}

// [0x3e6dd4..0x3e6dd8]
- (void)setAlbumImageURLGroups:(id)albumImageURLGroups {
    self->_albumImageURLGroups = albumImageURLGroups;
    return;
}

// [0x3e6dd8..0x3e6ddc]
- (id)coverURLs {
    return self->_coverURLs;
}

// [0x3e6ddc..0x3e6de0]
- (void)setCoverURLs:(id)coverURLs {
    self->_coverURLs = coverURLs;
    return;
}

// [0x3e6de0..0x3e6de4]
- (id)videoPlayURLs {
    return self->_videoPlayURLs;
}

// [0x3e6de4..0x3e6de8]
- (void)setVideoPlayURLs:(id)videoPlayURLs {
    self->_videoPlayURLs = videoPlayURLs;
    return;
}

// [0x3e6de8..0x3e6dec]
- (id)musicPlayURLs {
    return self->_musicPlayURLs;
}

// [0x3e6dec..0x3e6df0]
- (void)setMusicPlayURLs:(id)musicPlayURLs {
    self->_musicPlayURLs = musicPlayURLs;
    return;
}

// [0x3e6df0..0x3e6df4]
- (NSInteger)musicBeginTimeMs {
    return self->_musicBeginTimeMs;
}

// [0x3e6df4..0x3e6df8]
- (void)setMusicBeginTimeMs:(NSInteger)musicBeginTimeMs {
    self->_musicBeginTimeMs = musicBeginTimeMs;
    return;
}

// [0x3e6df8..0x3e6dfc]
- (double)mediaAspectRatio {
    return self->_mediaAspectRatio;
}

// [0x3e6dfc..0x3e6e00]
- (void)setMediaAspectRatio:(double)mediaAspectRatio {
    self->_mediaAspectRatio = mediaAspectRatio;
    return;
}

// [0x3e6e00..0x3e6e04]
- (NSInteger)diggCount {
    return self->_diggCount;
}

// [0x3e6e04..0x3e6e08]
- (void)setDiggCount:(NSInteger)diggCount {
    self->_diggCount = diggCount;
    return;
}

// [0x3e6e08..0x3e6e0c]
- (NSInteger)commentCount {
    return self->_commentCount;
}

// [0x3e6e0c..0x3e6e14]
- (void)setCommentCount:(NSInteger)commentCount {
    self->_commentCount = commentCount;
    return;
}

// [0x3e6e14..0x3e6e18]
- (NSInteger)repostCount {
    return self->_repostCount;
}

// [0x3e6e18..0x3e6e20]
- (void)setRepostCount:(NSInteger)repostCount {
    self->_repostCount = repostCount;
    return;
}

// [0x3e6e20..0x3e6e24]
- (NSInteger)shareCount {
    return self->_shareCount;
}

// [0x3e6e24..0x3e6e28]
- (void)setShareCount:(NSInteger)shareCount {
    self->_shareCount = shareCount;
    return;
}

// [0x3e6e28..0x3e6e2c]
- (BOOL)isLiked {
    return self->_isLiked;
}

// [0x3e6e2c..0x3e6e30]
- (void)setIsLiked:(BOOL)isLiked {
    self->_isLiked = isLiked;
    return;
}

// [0x3e6e30..0x3e6e34]
- (NSInteger)likedPresetIdx {
    return self->_likedPresetIdx;
}

// [0x3e6e34..0x3e6e38]
- (void)setLikedPresetIdx:(NSInteger)likedPresetIdx {
    self->_likedPresetIdx = likedPresetIdx;
    return;
}

// [0x3e6e38..0x3e6e3c]
- (BOOL)isCollected {
    return self->_isCollected;
}

// [0x3e6e3c..0x3e6e40]
- (void)setIsCollected:(BOOL)isCollected {
    self->_isCollected = isCollected;
    return;
}

// [0x3e6e40..0x3e6e44]
- (BOOL)unmutedByUser {
    return self->_unmutedByUser;
}

// [0x3e6e44..0x3e6e48]
- (void)setUnmutedByUser:(BOOL)unmutedByUser {
    self->_unmutedByUser = unmutedByUser;
    return;
}

// [0x3e6e48..0x3e6e4c]
- (NSInteger)userMuteOverride {
    return self->_userMuteOverride;
}

// [0x3e6e4c..0x3e6e50]
- (void)setUserMuteOverride:(NSInteger)userMuteOverride {
    self->_userMuteOverride = userMuteOverride;
    return;
}

// [0x3e6e50..0x3e6e54]
- (BOOL)captionExpanded {
    return self->_captionExpanded;
}

// [0x3e6e54..0x3e6e58]
- (void)setCaptionExpanded:(BOOL)captionExpanded {
    self->_captionExpanded = captionExpanded;
    return;
}

// [0x3e6e58..0x3e6e5c]
- (BOOL)captionTruncated {
    return self->_captionTruncated;
}

// [0x3e6e5c..0x3e6e60]
- (void)setCaptionTruncated:(BOOL)captionTruncated {
    self->_captionTruncated = captionTruncated;
    return;
}

// [0x3e6e60..0x3e6e64]
- (NSUInteger)collapsedVisibleLen {
    return self->_collapsedVisibleLen;
}

// [0x3e6e64..0x3e6e68]
- (void)setCollapsedVisibleLen:(NSUInteger)collapsedVisibleLen {
    self->_collapsedVisibleLen = collapsedVisibleLen;
    return;
}

// [0x3e6e68..0x3e6e6c]
- (id)cachedCapAtt {
    return self->_cachedCapAtt;
}

// [0x3e6e6c..0x3e6e88]
- (void)setCachedCapAtt:(id)cachedCapAtt {
    self->_cachedCapAtt = cachedCapAtt;
    return;
}

// [0x3e6e88..0x3e6e8c]
- (BOOL)cachedCapDark {
    return self->_cachedCapDark;
}

// [0x3e6e8c..0x3e6e90]
- (void)setCachedCapDark:(BOOL)cachedCapDark {
    self->_cachedCapDark = cachedCapDark;
    return;
}

// [0x3e6e90..0x3e6e94]
- (BOOL)cachedCapExpanded {
    return self->_cachedCapExpanded;
}

// [0x3e6e94..0x3e6e98]
- (void)setCachedCapExpanded:(BOOL)cachedCapExpanded {
    self->_cachedCapExpanded = cachedCapExpanded;
    return;
}

// [0x3e6e98..0x3e6e9c]
- (double)cachedCapWidth {
    return self->_cachedCapWidth;
}

// [0x3e6e9c..0x3e6ea0]
- (void)setCachedCapWidth:(double)cachedCapWidth {
    self->_cachedCapWidth = cachedCapWidth;
    return;
}

// [0x3e6ea0..0x3e6ea4]
- (BOOL)needsEntranceAnim {
    return self->_needsEntranceAnim;
}

// [0x3e6ea4..0x3e6ea8]
- (void)setNeedsEntranceAnim:(BOOL)needsEntranceAnim {
    self->_needsEntranceAnim = needsEntranceAnim;
    return;
}

// [0x3e6ea8..0x3e6eac]
- (NSInteger)entranceStaggerIdx {
    return self->_entranceStaggerIdx;
}

// [0x3e6eac..0x3e6eb0]
- (void)setEntranceStaggerIdx:(NSInteger)entranceStaggerIdx {
    self->_entranceStaggerIdx = entranceStaggerIdx;
    return;
}

// [0x3e6eb0..0x3e6eb4]
- (id)contentFingerprint {
    return self->_contentFingerprint;
}

// [0x3e6eb4..0x3e6eb8]
- (void)setContentFingerprint:(id)contentFingerprint {
    self->_contentFingerprint = contentFingerprint;
    return;
}

// [0x3e6eb8..0x3e6ebc]
- (id)riskNoticeText {
    return self->_riskNoticeText;
}

// [0x3e6ebc..0x3e6ec4]
- (void)setRiskNoticeText:(id)riskNoticeText {
    self->_riskNoticeText = riskNoticeText;
    return;
}

// [0x3e6ec4..0x3e6ecc]
- (double)cachedWidth {
    return self->_cachedWidth;
}

// [0x3e6ecc..0x3e6ed4]
- (void)setCachedWidth:(double)cachedWidth {
    self->_cachedWidth = cachedWidth;
    return;
}

// [0x3e6ed4..0x3e6edc]
- (double)cachedCollapsedH {
    return self->_cachedCollapsedH;
}

// [0x3e6edc..0x3e6ee4]
- (void)setCachedCollapsedH:(double)cachedCollapsedH {
    self->_cachedCollapsedH = cachedCollapsedH;
    return;
}

// [0x3e6ee4..0x3e6ee8]
- (double)cachedExpandedH {
    return self->_cachedExpandedH;
}

// [0x3e6ee8..0x3e6eec]
- (void)setCachedExpandedH:(double)cachedExpandedH {
    self->_cachedExpandedH = cachedExpandedH;
    return;
}

// [0x3e6eec..0x3e6f5c]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
