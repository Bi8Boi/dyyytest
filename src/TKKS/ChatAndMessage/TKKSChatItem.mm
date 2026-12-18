// ============================================================================
//  TKKSChatItem.mm
//  Subsystem : TKKS / ChatAndMessage
//  Hierarchy : TKKSChatItem : NSObject
//  Layout    : Binary Class @ 0x881df8 | Instance Size: 144 bytes
//  Members   : 21 ivars, 21 properties, 44 methods, 9 helper/hook funcs
//  Class Refs: NSDictionary, NSString, UIColor, UIFont, UILabel
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x0376d8..0x0377e4] // Refs: NSDictionary
DYVal hook_or_fn_0x0376d8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard, v5;
    r1 = DYMsg(arg0, @selector(text));
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x0377c4;
    r3 = DYMsg(arg0, @selector(text));
    r4 = DYMsg(arg0, @selector(font));
    r5 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r6 = DYMsg(r3, @selector(boundingRectWithSize:options:attributes:context:), 3, r5, 0, v5);
    r7 = DYMsg(arg0, @selector(font));
    r8 = DYMsg(r7, @selector(lineHeight));
    r9 = DYMsg(arg0, @selector(numberOfLines));
    goto label_0x0377c8;

label_0x0377c4: ;
    if (stack_chk_guard != stack_chk_guard) goto label_0x0377e0;
    return arg0;

label_0x0377e0: ;

label_0x0377c8: ;
    return (DYVal)DYVal();
}

// [0x0377e4..0x0378e0]
DYVal hook_or_fn_0x0377e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    double ftmp1 = 0.0;
    DYVal v0, v10, v8;
    if (!arg0[0x60]) goto label_0x0378cc;
    ftmp1 = (((v8[0x8][0x18] + 32) + (v8[0x8][0x8][0x18] + v10[0x8][0x18])) + (0.0 + (5 * 44)));

label_0x0378cc: ;
    return v0;
}

// [0x0378e0..0x037958] // Refs: NSDictionary
DYVal hook_or_fn_0x0378e0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    DYVal local_0x10, local_0x8;
    DYVal stack_chk_guard;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(dictionaryWithObjects:forKeys:count:), &local_0x10, &local_0x8, 1);
    r2 = DYMsg(arg0, @selector(sizeWithAttributes:), r1);
    if (stack_chk_guard != stack_chk_guard) goto label_0x037954;
    return r1;

label_0x037954: ;
    return (DYVal)DYVal();
}

// [0x037958..0x037998]
DYVal hook_or_fn_0x037958(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = __Block_object_assign((arg0 + 0x20), arg1[0x20], 8, arg3);
    r2 = __Block_object_assign((arg0 + 0x28), arg1[0x28], 8, arg3);
    r3 = __Block_object_assign((arg0 + 0x30), arg1[0x30], 8, arg3);
    r4 = __Block_object_assign((arg0 + 0x38), arg1[0x38], 8, arg3);
    r5 = __Block_object_assign((arg0 + 0x40), arg1[0x40], 8, arg3);
    r6 = __Block_object_assign((arg0 + 0x48), arg1[0x48], 8, arg3);
    r7 = __Block_object_assign((arg0 + 0x50), arg1[0x50], 8, arg3);
    return __Block_object_assign((arg0 + 0x58), arg1[0x58], 8, arg3);
}

// [0x037998..0x0379dc]
DYVal hook_or_fn_0x037998(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7;
    r1 = __Block_object_dispose(arg0[0x58], 8, arg2, arg3);
    r2 = __Block_object_dispose(arg0[0x50], 8, arg2, arg3);
    r3 = __Block_object_dispose(arg0[0x48], 8, arg2, arg3);
    r4 = __Block_object_dispose(arg0[0x40], 8, arg2, arg3);
    r5 = __Block_object_dispose(arg0[0x38], 8, arg2, arg3);
    r6 = __Block_object_dispose(arg0[0x30], 8, arg2, arg3);
    r7 = __Block_object_dispose(arg0[0x28], 8, arg2, arg3);
    return __Block_object_dispose(arg0[0x20], 8, arg2, arg3);
}

// [0x0379dc..0x037a1c] // Refs: UIColor
DYVal hook_or_fn_0x0379dc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v4, v5;
    return DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
}

// [0x037a1c..0x037b68]
DYVal hook_or_fn_0x037a1c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r9, r10, r11, r12, r13, r14, tmp8;
    r1 = DYMsg(arg0[0x20], @selector(displayContent));
    r2 = DYMsg(r1, @selector(actions));
    r3 = DYMsg(r2, @selector(count));
    if (arg2 >= r3) goto label_0x037b5c;
    r4 = DYMsg(arg0[0x20], @selector(displayContent));
    r5 = DYMsg(r4, @selector(actions));
    r6 = DYMsg(r5, @selector(objectAtIndexedSubscript:), arg2);
    r7 = DYMsg(r6, @selector(destructive));
    tmp8 = ((r7 != 0) ? ((arg0[0x28] != 0) ? (0xff6fa3 + 0xae2) : 0xe02435) : ((arg0[0x28] != 0) ? DYVal(0xff6fa3 ) : DYVal(0xd62976)));
    r9 = hook_or_fn_0x0379dc(tmp8, arg1, arg2, arg3);
    r10 = DYMsg(r9, @selector(colorWithAlphaComponent:), arg2);
    r11 = DYMsg(arg1, @selector(setBackgroundColor:), r10);
    r12 = DYMsg(arg1, @selector(setTitleColor:forState:), r9, 0);
    r13 = DYMsg(r9, @selector(colorWithAlphaComponent:), r9);
    r14 = DYMsg(arg1, @selector(setTitleColor:forState:), r13, 2);

label_0x037b5c: ;
    return arg1;
}

// [0x037b68..0x037c40]
DYVal hook_or_fn_0x037b68(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYMsg(arg0[0x20], @selector(count));
    if (arg2 >= r1) goto label_0x037ba0;
    r2 = DYMsg(arg0[0x20], @selector(objectAtIndexedSubscript:), arg2);
    goto label_0x037ba4;

label_0x037ba0: ;

label_0x037ba4: ;
    r3 = DYMsg(arg1, @selector(setHidden:), (0 == 0));
    if (!0) goto label_0x037be4;
    r4 = DYMsg(arg0[0x28], @selector(disabledActions));
    r5 = DYMsg(0, @selector(identifier));
    r6 = DYMsg(r4, @selector(containsObject:), r5);
    goto label_0x037be8;

label_0x037be4: ;
    r7 = DYMsg(arg1, @selector(setEnabled:), 0);
    if (!0) goto label_0x037bf8;

label_0x037bf8: ;
    r8 = DYMsg(0, @selector(title));
    r9 = DYMsg(arg1, @selector(setTitle:forState:), r8, 0);
    r10 = DYMsg(0, @selector(identifier));
    r11 = DYMsg(arg1, @selector(setAccessibilityIdentifier:), r10);
    return arg1;

label_0x037be8: ;
    return (DYVal)DYVal();
}

// [0x037c40..0x037cac] // Refs: UIFont, UILabel
DYVal hook_or_fn_0x037c40(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(objc_getClass("UILabel"), @selector(new));
    r2 = DYMsg(objc_getClass("UIFont"), @selector(systemFontOfSize:weight:), arg2, arg3);
    r3 = DYMsg(r1, @selector(setFont:), r2);
    r4 = DYMsg(r1, @selector(setTextAlignment:), 1);
    r5 = DYMsg(r1, @selector(setNumberOfLines:), arg0);
    r6 = DYMsg(r1, @selector(setLineBreakMode:), 4);
    return r1;
}

#pragma mark - @implementation TKKSChatItem

@implementation TKKSChatItem

// [0x037cac..0x037e94]
- (id)streakDisplaySignature {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    DYVal local_0x58, local_0x60, local_0x68;
    DYVal v0, v2, v29;
    r1 = DYMsg(self, @selector(streakDays));
    r2 = DYMsg(self, @selector(streakText));
    r3 = DYMsg(self, @selector(streakLevel));
    r4 = DYMsg(self, @selector(streakDimmed));
    r5 = DYMsg(self, @selector(streakIconURL));
    r6 = DYMsg(self, @selector(streakIconImage));
    r7 = DYMsg(self, @selector(streakTextColor));
    if (!r7) goto label_0x037dac;
    r8 = DYMsg(r7, @selector(getRed:green:blue:alpha:), (v29 - 0x58), (v29 - 0x60), &local_0x68, &local_0x60);
    if (!r8) goto label_0x037db8;
    goto label_0x037dfc;

label_0x037dac: ;
    goto label_0x037e18;

label_0x037db8: ;
    r9 = DYMsg(r7, @selector(getWhite:alpha:), &local_0x58, &local_0x60);
    if (!r9) goto label_0x037e10;

label_0x037dfc: ;
    r10 = DYMsg(v0, @selector(stringWithFormat:), v2);
    goto label_0x037e18;

label_0x037e10: ;

label_0x037e18: ;
    r11 = DYMsg(objc_getClass("NSString"), @selector(stringWithFormat:), @"%ld|%@|%@|%d|%@|%d|%@");
    return r11;
}

// [0x037e94..0x037e98]
- (id)identifier {
    return self->_identifier;
}

// [0x037e98..0x037e9c]
- (void)setIdentifier:(id)identifier {
    self->_identifier = identifier;
    return;
}

// [0x037e9c..0x037ea0]
- (id)title {
    return self->_title;
}

// [0x037ea0..0x037ea4]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x037ea4..0x037ea8]
- (id)subtitle {
    return self->_subtitle;
}

// [0x037ea8..0x037eac]
- (void)setSubtitle:(id)subtitle {
    self->_subtitle = subtitle;
    return;
}

// [0x037eac..0x037eb0]
- (id)timeText {
    return self->_timeText;
}

// [0x037eb0..0x037eb4]
- (void)setTimeText:(id)timeText {
    self->_timeText = timeText;
    return;
}

// [0x037eb4..0x037eb8]
- (id)avatarURL {
    return self->_avatarURL;
}

// [0x037eb8..0x037ebc]
- (void)setAvatarURL:(id)avatarURL {
    self->_avatarURL = avatarURL;
    return;
}

// [0x037ebc..0x037ec0]
- (id)placeholderAvatar {
    return self->_placeholderAvatar;
}

// [0x037ec0..0x037edc]
- (void)setPlaceholderAvatar:(id)placeholderAvatar {
    self->_placeholderAvatar = placeholderAvatar;
    return;
}

// [0x037edc..0x037ee0]
- (BOOL)isPinned {
    return self->_isPinned;
}

// [0x037ee0..0x037ee4]
- (void)setIsPinned:(BOOL)isPinned {
    self->_isPinned = isPinned;
    return;
}

// [0x037ee4..0x037ee8]
- (BOOL)isMuted {
    return self->_isMuted;
}

// [0x037ee8..0x037eec]
- (void)setIsMuted:(BOOL)isMuted {
    self->_isMuted = isMuted;
    return;
}

// [0x037eec..0x037ef0]
- (BOOL)isMutualFriend {
    return self->_isMutualFriend;
}

// [0x037ef0..0x037ef4]
- (void)setIsMutualFriend:(BOOL)isMutualFriend {
    self->_isMutualFriend = isMutualFriend;
    return;
}

// [0x037ef4..0x037ef8]
- (NSInteger)unreadCount {
    return self->_unreadCount;
}

// [0x037ef8..0x037efc]
- (void)setUnreadCount:(NSInteger)unreadCount {
    self->_unreadCount = unreadCount;
    return;
}

// [0x037efc..0x037f00]
- (BOOL)hasUnreadDot {
    return self->_hasUnreadDot;
}

// [0x037f00..0x037f04]
- (void)setHasUnreadDot:(BOOL)hasUnreadDot {
    self->_hasUnreadDot = hasUnreadDot;
    return;
}

// [0x037f04..0x037f08]
- (NSInteger)category {
    return self->_category;
}

// [0x037f08..0x037f0c]
- (void)setCategory:(NSInteger)category {
    self->_category = category;
    return;
}

// [0x037f0c..0x037f10]
- (NSInteger)streakDays {
    return self->_streakDays;
}

// [0x037f10..0x037f14]
- (void)setStreakDays:(NSInteger)streakDays {
    self->_streakDays = streakDays;
    return;
}

// [0x037f14..0x037f18]
- (id)streakText {
    return self->_streakText;
}

// [0x037f18..0x037f1c]
- (void)setStreakText:(id)streakText {
    self->_streakText = streakText;
    return;
}

// [0x037f1c..0x037f20]
- (id)streakIconURL {
    return self->_streakIconURL;
}

// [0x037f20..0x037f24]
- (void)setStreakIconURL:(id)streakIconURL {
    self->_streakIconURL = streakIconURL;
    return;
}

// [0x037f24..0x037f28]
- (id)streakIconImage {
    return self->_streakIconImage;
}

// [0x037f28..0x037f44]
- (void)setStreakIconImage:(id)streakIconImage {
    self->_streakIconImage = streakIconImage;
    return;
}

// [0x037f44..0x037f48]
- (id)streakTextColor {
    return self->_streakTextColor;
}

// [0x037f48..0x037f64]
- (void)setStreakTextColor:(id)streakTextColor {
    self->_streakTextColor = streakTextColor;
    return;
}

// [0x037f64..0x037f68]
- (id)streakLevel {
    return self->_streakLevel;
}

// [0x037f68..0x037f6c]
- (void)setStreakLevel:(id)streakLevel {
    self->_streakLevel = streakLevel;
    return;
}

// [0x037f6c..0x037f70]
- (BOOL)streakDimmed {
    return self->_streakDimmed;
}

// [0x037f70..0x037f74]
- (void)setStreakDimmed:(BOOL)streakDimmed {
    self->_streakDimmed = streakDimmed;
    return;
}

// [0x037f74..0x037f78]
- (id)nativeModel {
    return self->_nativeModel;
}

// [0x037f78..0x037f94]
- (void)setNativeModel:(id)nativeModel {
    self->_nativeModel = nativeModel;
    return;
}

// [0x037f94..0x037f98]
- (id)nativeIndexPath {
    return self->_nativeIndexPath;
}

// [0x037f98..0x037fb4]
- (void)setNativeIndexPath:(id)nativeIndexPath {
    self->_nativeIndexPath = nativeIndexPath;
    return;
}


@end
