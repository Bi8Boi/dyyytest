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
    r1 = [super init];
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
    r1 = [self class];
    r2 = [(id)r1 allocWithZone:zone];
    r3 = [(id)r2 init];
    r4 = [self icon];
    r5 = [(id)r3 setIcon:r4];
    r6 = [self title];
    r7 = [(id)r3 setTitle:((r6 == 0) ? @"" : r6)];
    r8 = [self subtitle];
    r9 = [(id)r3 setSubtitle:r8];
    r10 = [self progressText];
    r11 = [(id)r3 setProgressText:r10];
    r12 = [self tone];
    r13 = [(id)r3 setTone:r12];
    r14 = [self progressMode];
    r15 = [(id)r3 setProgressMode:r14];
    r16 = [self progress];
    if (@"" > 9218868437227405311) goto label_0x02d72c;
    r17 = [self progress];
    r18 = [(id)r3 setProgress:r14];
    r19 = [NSMutableArray array];
    r20 = [NSMutableSet set];
    r21 = [self actions];
    r22 = [(id)r21 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (!r22) goto label_0x02d82c;

label_0x02d78c: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x02d79c;
    r23 = DY_SDK_CALL(objc_enumerationMutation, r21);

label_0x02d79c: ;
    r24 = [v8[0] identifier];
    r25 = [(id)r24 length];
    if (!r25) goto label_0x02d814;
    r26 = [v8[0] identifier];
    r27 = [(id)r20 containsObject:r26];
    if ((r27 & 1)) goto label_0x02d818;
    r28 = [v8[0] copy];
    r29 = [(id)r19 addObject:r28];
    r30 = [v8[0] identifier];
    r31 = [(id)r20 addObject:r30];
    r32 = [(id)r19 count];
    if (r32 == 2) goto label_0x02d82c;
    goto label_0x02d818;
    if ((0 + 1) < r22) goto label_0x02d790;
    r33 = [(id)r21 countByEnumeratingWithState:&local_0x10 objects:&local_0x50 count:16];
    if (r33) goto label_0x02d78c;
    r34 = [(id)r3 setActions:r19];
    r35 = [self cardAction];
    r36 = [(id)r3 setCardAction:r35];
    r37 = [self cardActionDismisses];
    r38 = [(id)r3 setCardActionDismisses:r37];
    r39 = [self materialOverride];
    r40 = [(id)r3 setMaterialOverride:r39];
    if ((*stack_chk_guard) != v8) goto label_0x02d898;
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

// [0x02d90c..0x02d938]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
