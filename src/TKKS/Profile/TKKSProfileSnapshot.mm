// ============================================================================
//  TKKSProfileSnapshot.mm
//  Subsystem : TKKS / Profile
//  Hierarchy : TKKSProfileSnapshot : NSObject
//  Layout    : Binary Class @ 0x8824b0 | Instance Size: 104 bytes
//  Members   : 12 ivars, 12 properties, 25 methods, 2 helper/hook funcs
//  Class Refs: TKKSConfig
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x162558..0x162598] // Refs: TKKSConfig
DYVal hook_or_fn_0x162558(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 removePiecesImageAtIndex:arg0[0x28]];
    r3 = [(id)*(arg0 + 0x20) reloadFromConfig];
    return *(arg0 + 0x20);
}

// [0x162598..0x1625d8] // Refs: TKKSConfig
DYVal hook_or_fn_0x162598(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [TKKSConfig shared];
    r2 = [(id)r1 clearPiecesImages];
    r3 = [(id)*(arg0 + 0x20) reloadFromConfig];
    return *(arg0 + 0x20);
}

#pragma mark - @implementation TKKSProfileSnapshot

@implementation TKKSProfileSnapshot

// [0x1625d8..0x1625dc]
- (id)nickname {
    return self->_nickname;
}

// [0x1625dc..0x1625e0]
- (void)setNickname:(id)nickname {
    self->_nickname = nickname;
    return;
}

// [0x1625e0..0x1625e4]
- (id)douyinID {
    return self->_douyinID;
}

// [0x1625e4..0x1625e8]
- (void)setDouyinID:(id)douyinID {
    self->_douyinID = douyinID;
    return;
}

// [0x1625e8..0x1625ec]
- (id)signature {
    return self->_signature;
}

// [0x1625ec..0x1625f0]
- (void)setSignature:(id)signature {
    self->_signature = signature;
    return;
}

// [0x1625f0..0x1625f4]
- (id)signatureLinks {
    return self->_signatureLinks;
}

// [0x1625f4..0x1625f8]
- (void)setSignatureLinks:(id)signatureLinks {
    self->_signatureLinks = signatureLinks;
    return;
}

// [0x1625f8..0x1625fc]
- (id)locationText {
    return self->_locationText;
}

// [0x1625fc..0x162600]
- (void)setLocationText:(id)locationText {
    self->_locationText = locationText;
    return;
}

// [0x162600..0x162604]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x162604..0x162608]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}

// [0x162608..0x16260c]
- (id)coverURL {
    return self->_coverURL;
}

// [0x16260c..0x162610]
- (void)setCoverURL:(id)coverURL {
    self->_coverURL = coverURL;
    return;
}

// [0x162610..0x162614]
- (id)praiseText {
    return self->_praiseText;
}

// [0x162614..0x162618]
- (void)setPraiseText:(id)praiseText {
    self->_praiseText = praiseText;
    return;
}

// [0x162618..0x16261c]
- (id)mutualText {
    return self->_mutualText;
}

// [0x16261c..0x162620]
- (void)setMutualText:(id)mutualText {
    self->_mutualText = mutualText;
    return;
}

// [0x162620..0x162624]
- (id)followingText {
    return self->_followingText;
}

// [0x162624..0x162628]
- (void)setFollowingText:(id)followingText {
    self->_followingText = followingText;
    return;
}

// [0x162628..0x16262c]
- (id)followerText {
    return self->_followerText;
}

// [0x16262c..0x162630]
- (void)setFollowerText:(id)followerText {
    self->_followerText = followerText;
    return;
}

// [0x162630..0x162634]
- (NSInteger)visitorCount {
    return self->_visitorCount;
}

// [0x162634..0x162638]
- (void)setVisitorCount:(NSInteger)visitorCount {
    self->_visitorCount = visitorCount;
    return;
}

// [0x162638..0x162678]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
