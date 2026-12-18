// ============================================================================
//  DKPromptContent.mm
//  Subsystem : DK / SharedAndSettings
//  Hierarchy : DKPromptContent : NSObject <NSCopying>
//  Layout    : Binary Class @ 0x889b98 | Instance Size: 96 bytes
//  Members   : 11 ivars, 11 properties, 25 methods, 0 helper/hook funcs
//  Class Refs: NSMutableArray, NSMutableSet
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DKPromptContent

@implementation DKPromptContent

// [0x02d5e4..0x02d640]
- (id)init {
    DYVal r1;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DKPromptContent")), @selector(init));
    if (!r1) goto label_0x02d634;
    *(r1 + 0x18) = @"";
    *(r1 + 0x48) = NSArray0__struct;

label_0x02d634: ;
    return r1;
}

// [0x02d640..0x02d89c]
- (id)copyWithZone:(struct _NSZone *)zone {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40;
    DYVal local_0x10, local_0x50;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(self, @selector(class));
    r2 = DYMsg(r1, @selector(allocWithZone:), zone);
    r3 = DYMsg(r2, @selector(init));
    r4 = DYMsg(self, @selector(icon));
    r5 = DYMsg(r3, @selector(setIcon:), r4);
    r6 = DYMsg(self, @selector(title));
    r7 = DYMsg(r3, @selector(setTitle:), ((r6 == 0) ? DYVal(@"" ) : DYVal(r6)));
    r8 = DYMsg(self, @selector(subtitle));
    r9 = DYMsg(r3, @selector(setSubtitle:), r8);
    r10 = DYMsg(self, @selector(progressText));
    r11 = DYMsg(r3, @selector(setProgressText:), r10);
    r12 = DYMsg(self, @selector(tone));
    r13 = DYMsg(r3, @selector(setTone:), r12);
    r14 = DYMsg(self, @selector(progressMode));
    r15 = DYMsg(r3, @selector(setProgressMode:), r14);
    r16 = DYMsg(self, @selector(progress));
    if (@"" > 9218868437227405311) goto label_0x02d72c;
    r17 = DYMsg(self, @selector(progress));
    r18 = DYMsg(r3, @selector(setProgress:), r14);
    r19 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r20 = DYMsg(objc_getClass("NSMutableSet"), @selector(set));
    r21 = DYMsg(self, @selector(actions));
    r22 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (!r22) goto label_0x02d82c;

label_0x02d78c: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x02d79c;
    r23 = DYCallSDK(objc_enumerationMutation, r21);

label_0x02d79c: ;
    r24 = DYMsg(v8[0], @selector(identifier));
    r25 = DYMsg(r24, @selector(length));
    if (!r25) goto label_0x02d814;
    r26 = DYMsg(v8[0], @selector(identifier));
    r27 = DYMsg(r20, @selector(containsObject:), r26);
    if ((r27 & 1)) goto label_0x02d818;
    r28 = DYMsg(v8[0], @selector(copy));
    r29 = DYMsg(r19, @selector(addObject:), r28);
    r30 = DYMsg(v8[0], @selector(identifier));
    r31 = DYMsg(r20, @selector(addObject:), r30);
    r32 = DYMsg(r19, @selector(count));
    if (r32 == 2) goto label_0x02d82c;
    goto label_0x02d818;
    if ((0 + 1) < r22) goto label_0x02d790;
    r33 = DYMsg(r21, @selector(countByEnumeratingWithState:objects:count:), &local_0x10, &local_0x50, 16);
    if (r33) goto label_0x02d78c;
    r34 = DYMsg(r3, @selector(setActions:), r19);
    r35 = DYMsg(self, @selector(cardAction));
    r36 = DYMsg(r3, @selector(setCardAction:), r35);
    r37 = DYMsg(self, @selector(cardActionDismisses));
    r38 = DYMsg(r3, @selector(setCardActionDismisses:), r37);
    r39 = DYMsg(self, @selector(materialOverride));
    r40 = DYMsg(r3, @selector(setMaterialOverride:), r39);
    if (stack_chk_guard != v8) goto label_0x02d898;
    return r3;

label_0x02d898: ;

label_0x02d72c: ;
label_0x02d790: ;
label_0x02d814: ;
label_0x02d818: ;
label_0x02d82c: ;
    return (id)DYVal();
}

// [0x02d89c..0x02d8a0]
- (id)icon {
    return self->_icon;
}

// [0x02d8a0..0x02d8bc]
- (void)setIcon:(id)icon {
    self->_icon = icon;
    return;
}

// [0x02d8bc..0x02d8c0]
- (id)title {
    return self->_title;
}

// [0x02d8c0..0x02d8c4]
- (void)setTitle:(id)title {
    self->_title = title;
    return;
}

// [0x02d8c4..0x02d8c8]
- (id)subtitle {
    return self->_subtitle;
}

// [0x02d8c8..0x02d8cc]
- (void)setSubtitle:(id)subtitle {
    self->_subtitle = subtitle;
    return;
}

// [0x02d8cc..0x02d8d0]
- (id)progressText {
    return self->_progressText;
}

// [0x02d8d0..0x02d8d4]
- (void)setProgressText:(id)progressText {
    self->_progressText = progressText;
    return;
}

// [0x02d8d4..0x02d8d8]
- (NSInteger)tone {
    return self->_tone;
}

// [0x02d8d8..0x02d8dc]
- (void)setTone:(NSInteger)tone {
    self->_tone = tone;
    return;
}

// [0x02d8dc..0x02d8e0]
- (NSInteger)progressMode {
    return self->_progressMode;
}

// [0x02d8e0..0x02d8e4]
- (void)setProgressMode:(NSInteger)progressMode {
    self->_progressMode = progressMode;
    return;
}

// [0x02d8e4..0x02d8e8]
- (double)progress {
    return self->_progress;
}

// [0x02d8e8..0x02d8ec]
- (void)setProgress:(double)progress {
    self->_progress = progress;
    return;
}

// [0x02d8ec..0x02d8f0]
- (id)actions {
    return self->_actions;
}

// [0x02d8f0..0x02d8f4]
- (void)setActions:(id)actions {
    self->_actions = actions;
    return;
}

// [0x02d8f4..0x02d8f8]
- (id /* block */)cardAction {
    return self->_cardAction;
}

// [0x02d8f8..0x02d8fc]
- (void)setCardAction:(id /* block */)cardAction {
    self->_cardAction = cardAction;
    return;
}

// [0x02d8fc..0x02d900]
- (BOOL)cardActionDismisses {
    return self->_cardActionDismisses;
}

// [0x02d900..0x02d904]
- (void)setCardActionDismisses:(BOOL)cardActionDismisses {
    self->_cardActionDismisses = cardActionDismisses;
    return;
}

// [0x02d904..0x02d908]
- (NSInteger)materialOverride {
    return self->_materialOverride;
}

// [0x02d908..0x02d90c]
- (void)setMaterialOverride:(NSInteger)materialOverride {
    self->_materialOverride = materialOverride;
    return;
}


@end
