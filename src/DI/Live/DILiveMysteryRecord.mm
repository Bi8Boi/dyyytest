// ============================================================================
//  DILiveMysteryRecord.mm
//  Subsystem : DI / Live
//  Hierarchy : DILiveMysteryRecord : NSObject
//  Layout    : Binary Class @ 0x883a40 | Instance Size: 152 bytes
//  Members   : 18 ivars, 18 properties, 38 methods, 0 helper/hook funcs
//  Class Refs: NSMutableOrderedSet
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DILiveMysteryRecord

@implementation DILiveMysteryRecord

// [0x1fde80..0x1fded4]
- (id)init {
    DYVal r1, r2;
    r1 = [super init];
    if (!r1) goto label_0x1fdec8;
    r2 = [NSMutableOrderedSet orderedSet];
    *(r1 + 0x38) = r2;

label_0x1fdec8: ;
    return r1;
}

// [0x1fded4..0x1fded8]
- (id)recordKey {
    return self->_recordKey;
}

// [0x1fded8..0x1fdedc]
- (void)setRecordKey:(id)recordKey {
    self->_recordKey = recordKey;
    return;
}

// [0x1fdedc..0x1fdee0]
- (id)secUid {
    return self->_secUid;
}

// [0x1fdee0..0x1fdee4]
- (void)setSecUid:(id)secUid {
    self->_secUid = secUid;
    return;
}

// [0x1fdee4..0x1fdee8]
- (id)uid {
    return self->_uid;
}

// [0x1fdee8..0x1fdeec]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}

// [0x1fdeec..0x1fdef0]
- (id)webcastUid {
    return self->_webcastUid;
}

// [0x1fdef0..0x1fdef4]
- (void)setWebcastUid:(id)webcastUid {
    self->_webcastUid = webcastUid;
    return;
}

// [0x1fdef4..0x1fdef8]
- (id)displayAlias {
    return self->_displayAlias;
}

// [0x1fdef8..0x1fdefc]
- (void)setDisplayAlias:(id)displayAlias {
    self->_displayAlias = displayAlias;
    return;
}

// [0x1fdefc..0x1fdf00]
- (id)aliasHistory {
    return self->_aliasHistory;
}

// [0x1fdf00..0x1fdf1c]
- (void)setAliasHistory:(id)aliasHistory {
    self->_aliasHistory = aliasHistory;
    return;
}

// [0x1fdf1c..0x1fdf20]
- (id)realNickname {
    return self->_realNickname;
}

// [0x1fdf20..0x1fdf24]
- (void)setRealNickname:(id)realNickname {
    self->_realNickname = realNickname;
    return;
}

// [0x1fdf24..0x1fdf28]
- (id)douyinId {
    return self->_douyinId;
}

// [0x1fdf28..0x1fdf2c]
- (void)setDouyinId:(id)douyinId {
    self->_douyinId = douyinId;
    return;
}

// [0x1fdf2c..0x1fdf30]
- (id)ipLocation {
    return self->_ipLocation;
}

// [0x1fdf30..0x1fdf34]
- (void)setIpLocation:(id)ipLocation {
    self->_ipLocation = ipLocation;
    return;
}

// [0x1fdf34..0x1fdf38]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x1fdf38..0x1fdf3c]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}

// [0x1fdf3c..0x1fdf40]
- (NSInteger)followerCount {
    return self->_followerCount;
}

// [0x1fdf40..0x1fdf44]
- (void)setFollowerCount:(NSInteger)followerCount {
    self->_followerCount = followerCount;
    return;
}

// [0x1fdf44..0x1fdf48]
- (NSInteger)mysteryManLevel {
    return self->_mysteryManLevel;
}

// [0x1fdf48..0x1fdf4c]
- (void)setMysteryManLevel:(NSInteger)mysteryManLevel {
    self->_mysteryManLevel = mysteryManLevel;
    return;
}

// [0x1fdf4c..0x1fdf50]
- (BOOL)isAnonymousFlag {
    return self->_isAnonymousFlag;
}

// [0x1fdf50..0x1fdf54]
- (void)setIsAnonymousFlag:(BOOL)isAnonymousFlag {
    self->_isAnonymousFlag = isAnonymousFlag;
    return;
}

// [0x1fdf54..0x1fdf58]
- (NSInteger)consumeLevel {
    return self->_consumeLevel;
}

// [0x1fdf58..0x1fdf5c]
- (void)setConsumeLevel:(NSInteger)consumeLevel {
    self->_consumeLevel = consumeLevel;
    return;
}

// [0x1fdf5c..0x1fdf60]
- (NSUInteger)eventCount {
    return self->_eventCount;
}

// [0x1fdf60..0x1fdf64]
- (void)setEventCount:(NSUInteger)eventCount {
    self->_eventCount = eventCount;
    return;
}

// [0x1fdf64..0x1fdf68]
- (id)lastAction {
    return self->_lastAction;
}

// [0x1fdf68..0x1fdf6c]
- (void)setLastAction:(id)lastAction {
    self->_lastAction = lastAction;
    return;
}

// [0x1fdf6c..0x1fdf70]
- (double)lastSeenAt {
    return self->_lastSeenAt;
}

// [0x1fdf70..0x1fdf74]
- (void)setLastSeenAt:(double)lastSeenAt {
    self->_lastSeenAt = lastSeenAt;
    return;
}

// [0x1fdf74..0x1fdf78]
- (NSInteger)state {
    return self->_state;
}

// [0x1fdf78..0x1fdf7c]
- (void)setState:(NSInteger)state {
    self->_state = state;
    return;
}

// [0x1fdf7c..0x1fdfbc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
