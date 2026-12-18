// ============================================================================
//  TKKSSkylightAvatarItem.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSSkylightAvatarItem : NSObject
//  Layout    : Binary Class @ 0x8817e0 | Instance Size: 120 bytes
//  Members   : 20 ivars, 22 properties, 45 methods, 1 helper/hook funcs
//  Class Refs: NSProcessInfo, NSString
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x038560..0x0386b0] // Refs: NSProcessInfo
DYVal hook_or_fn_0x038560(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x20, local_0x28, local_0x34, local_0x40, local_0x8;
    DYVal stack_chk_guard, v29, v8, w8;
    r1 = DYCallSDK(sysctlbyname, "kern.osproductversion", (v29 - 0x80), &local_0x20, 0);
    if (r1) goto label_0x0385dc;
    if (!(v29 - 0x80)) goto label_0x0385dc;
    r2 = hook_or_fn_0x0386b0((v29 - 0x80), &local_0x28, &local_0x20, 0);
    if ((v29 - 0x80)) goto label_0x038664;

label_0x0385dc: ;
    r3 = DYMsg(objc_getClass("NSProcessInfo"), @selector(processInfo));
    if (!r3) goto label_0x038608;
    r4 = DYMsg(r3, @selector(operatingSystemVersion));
    goto label_0x03860c;
    if (&local_0x8 < 1) goto label_0x03862c;

label_0x038624: ;
    goto label_0x038664;

label_0x03862c: ;
    r5 = DYCallSDK(uname, &local_0x40);
    if (r5) goto label_0x038660;
    r6 = hook_or_fn_0x0386b0((&local_0x40 + 0x200), &local_0x34);
    if (w8 < 7) goto label_0x038660;
    goto label_0x038624;

label_0x038660: ;

label_0x038664: ;
    if (w8 != arg1) goto label_0x038688;
    if (w8 != arg2) goto label_0x038688;
    goto label_0x03868c;

label_0x038688: ;
    if (stack_chk_guard != v8) goto label_0x0386ac;
    return (0 > arg3);

label_0x0386ac: ;

label_0x038608: ;
label_0x03860c: ;
label_0x03868c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation TKKSSkylightAvatarItem

@implementation TKKSSkylightAvatarItem

// [0x038004..0x038088]
- (BOOL)isDailyCreator {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(isSystemShortcut));
    if (!r1) goto label_0x03804c;
    r2 = DYMsg(self, @selector(displayName));
    r3 = DYMsg(r2, @selector(isEqualToString:), @"限时日常");
    if (!(r3 & 1)) goto label_0x038054;
    goto label_0x038078;

label_0x03804c: ;
    goto label_0x03807c;

label_0x038054: ;
    r4 = DYMsg(0, @selector(displayName));
    r5 = DYMsg(r4, @selector(isEqualToString:), @"发日常");

label_0x03807c: ;
    return r5;

label_0x038078: ;
    return (BOOL)DYVal();
}

// [0x038088..0x03817c]
- (id)dailyActionID {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(self, @selector(isDailyCreator));
    if (!(r1 & 1)) goto label_0x0380b4;
    goto label_0x038170;
    r2 = DYMsg(@"daily:create", @selector(hasStory));
    if (!r2) goto label_0x03815c;
    r3 = DYMsg(@"daily:create", @selector(isLive));
    if ((r3 & 1)) goto label_0x03815c;
    r4 = DYMsg(@"daily:create", @selector(identifier));
    r5 = DYMsg(r4, @selector(length));
    if (!r5) goto label_0x03815c;
    r6 = DYMsg(@"daily:create", @selector(identifier));
    r7 = DYMsg(r6, @selector(length));
    r8 = DYMsg(@"daily:create", @selector(identifier));
    r9 = DYMsg(@"daily:create", @selector(storyID));
    r10 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"daily:%lu:%@:%@");
    goto label_0x038170;

label_0x03815c: ;
    r11 = DYMsg(r10, @selector(identifier));

label_0x038170: ;
    return r11;

label_0x0380b4: ;
    return (id)DYVal();
}

// [0x03817c..0x038290]
- (id)externalDailyTarget {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    r1 = DYMsg(objc_getClass("TKKSSkylightAvatarItem"), @selector(new));
    r2 = DYMsg(r1, @selector(setDailyCardOrigin:), 1);
    r3 = DYMsg(self, @selector(identifier));
    r4 = DYMsg(r1, @selector(setIdentifier:), r3);
    r5 = DYMsg(self, @selector(uid));
    r6 = DYMsg(r1, @selector(setUid:), r5);
    r7 = DYMsg(self, @selector(secUid));
    r8 = DYMsg(r1, @selector(setSecUid:), r7);
    r9 = DYMsg(self, @selector(conversationID));
    r10 = DYMsg(r1, @selector(setConversationID:), r9);
    r11 = DYMsg(self, @selector(displayName));
    r12 = DYMsg(r1, @selector(setDisplayName:), r11);
    r13 = DYMsg(self, @selector(isSystemShortcut));
    r14 = DYMsg(r1, @selector(setIsSystemShortcut:), r13);
    r15 = DYMsg(self, @selector(hasStory));
    r16 = DYMsg(r1, @selector(setHasStory:), r15);
    r17 = DYMsg(self, @selector(isLive));
    r18 = DYMsg(r1, @selector(setIsLive:), r17);
    r19 = DYMsg(self, @selector(storyID));
    r20 = DYMsg(r1, @selector(setStoryID:), r19);
    r21 = DYMsg(self, @selector(storyExpiresAt));
    r22 = DYMsg(r1, @selector(setStoryExpiresAt:), r19);
    return r1;
}

// [0x038290..0x03841c]
- (id)dailyDisplaySignature {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    r1 = DYMsg(self, @selector(nativeIndexPath));
    if (!r1) goto label_0x0382dc;
    r2 = DYMsg(r1, @selector(section));
    r3 = DYMsg(r1, @selector(item));
    goto label_0x0382e4;

label_0x0382dc: ;

label_0x0382e4: ;
    r4 = DYMsg(self, @selector(dailyActionID));
    r5 = DYMsg(self, @selector(uid));
    r6 = DYMsg(self, @selector(secUid));
    r7 = DYMsg(self, @selector(conversationID));
    r8 = DYMsg(self, @selector(displayName));
    r9 = DYMsg(self, @selector(avatarURL));
    r10 = DYMsg(self, @selector(fallbackImage));
    r11 = DYMsg(self, @selector(onlineKnown));
    r12 = DYMsg(self, @selector(isOnline));
    r13 = DYMsg(self, @selector(hasStory));
    r14 = DYMsg(self, @selector(storyUnread));
    r15 = DYMsg(self, @selector(isLive));
    r16 = DYMsg(self, @selector(isSystemShortcut));
    r17 = DYMsg(r16, @selector(stringWithFormat:), @"%ld:%ld|%@|%@|%@|%@|%@|%@|%p|%d%d%d%d%d%d;");
    return r17;
}

// [0x03841c..0x038420]
- (id)identifier {
    return self->_identifier;
}

// [0x038420..0x038424]
- (void)setIdentifier:(id)identifier {
    self->_identifier = identifier;
    return;
}

// [0x038424..0x038428]
- (id)displayName {
    return self->_displayName;
}

// [0x038428..0x03842c]
- (void)setDisplayName:(id)displayName {
    self->_displayName = displayName;
    return;
}

// [0x03842c..0x038430]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x038430..0x038434]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}

// [0x038434..0x038438]
- (id)uid {
    return self->_uid;
}

// [0x038438..0x03843c]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}

// [0x03843c..0x038440]
- (id)secUid {
    return self->_secUid;
}

// [0x038440..0x038444]
- (void)setSecUid:(id)secUid {
    self->_secUid = secUid;
    return;
}

// [0x038444..0x038448]
- (id)conversationID {
    return self->_conversationID;
}

// [0x038448..0x03844c]
- (void)setConversationID:(id)conversationID {
    self->_conversationID = conversationID;
    return;
}

// [0x03844c..0x038450]
- (id)fallbackImage {
    return self->_fallbackImage;
}

// [0x038450..0x03846c]
- (void)setFallbackImage:(id)fallbackImage {
    self->_fallbackImage = fallbackImage;
    return;
}

// [0x03846c..0x038470]
- (BOOL)isOnline {
    return self->_isOnline;
}

// [0x038470..0x038474]
- (void)setIsOnline:(BOOL)isOnline {
    self->_isOnline = isOnline;
    return;
}

// [0x038474..0x038478]
- (BOOL)onlineKnown {
    return self->_onlineKnown;
}

// [0x038478..0x03847c]
- (void)setOnlineKnown:(BOOL)onlineKnown {
    self->_onlineKnown = onlineKnown;
    return;
}

// [0x03847c..0x038480]
- (BOOL)hasStory {
    return self->_hasStory;
}

// [0x038480..0x038484]
- (void)setHasStory:(BOOL)hasStory {
    self->_hasStory = hasStory;
    return;
}

// [0x038484..0x038488]
- (BOOL)storyUnread {
    return self->_storyUnread;
}

// [0x038488..0x03848c]
- (void)setStoryUnread:(BOOL)storyUnread {
    self->_storyUnread = storyUnread;
    return;
}

// [0x03848c..0x038490]
- (double)storyExpiresAt {
    return self->_storyExpiresAt;
}

// [0x038490..0x038494]
- (void)setStoryExpiresAt:(double)storyExpiresAt {
    self->_storyExpiresAt = storyExpiresAt;
    return;
}

// [0x038494..0x038498]
- (id)storyID {
    return self->_storyID;
}

// [0x038498..0x03849c]
- (void)setStoryID:(id)storyID {
    self->_storyID = storyID;
    return;
}

// [0x03849c..0x0384a0]
- (BOOL)dailyCardOrigin {
    return self->_dailyCardOrigin;
}

// [0x0384a0..0x0384a4]
- (void)setDailyCardOrigin:(BOOL)dailyCardOrigin {
    self->_dailyCardOrigin = dailyCardOrigin;
    return;
}

// [0x0384a4..0x0384a8]
- (BOOL)isLive {
    return self->_isLive;
}

// [0x0384a8..0x0384ac]
- (void)setIsLive:(BOOL)isLive {
    self->_isLive = isLive;
    return;
}

// [0x0384ac..0x0384b0]
- (BOOL)isSystemShortcut {
    return self->_isSystemShortcut;
}

// [0x0384b0..0x0384b4]
- (void)setIsSystemShortcut:(BOOL)isSystemShortcut {
    self->_isSystemShortcut = isSystemShortcut;
    return;
}

// [0x0384b4..0x0384b8]
- (id)badgeText {
    return self->_badgeText;
}

// [0x0384b8..0x0384bc]
- (void)setBadgeText:(id)badgeText {
    self->_badgeText = badgeText;
    return;
}

// [0x0384bc..0x0384c0]
- (id)nativeModel {
    return self->_nativeModel;
}

// [0x0384c0..0x0384dc]
- (void)setNativeModel:(id)nativeModel {
    self->_nativeModel = nativeModel;
    return;
}

// [0x0384dc..0x0384e0]
- (id)nativeCellVM {
    return self->_nativeCellVM;
}

// [0x0384e0..0x0384fc]
- (void)setNativeCellVM:(id)nativeCellVM {
    self->_nativeCellVM = nativeCellVM;
    return;
}

// [0x0384fc..0x038500]
- (id)nativeIndexPath {
    return self->_nativeIndexPath;
}

// [0x038500..0x03851c]
- (void)setNativeIndexPath:(id)nativeIndexPath {
    self->_nativeIndexPath = nativeIndexPath;
    return;
}


@end
