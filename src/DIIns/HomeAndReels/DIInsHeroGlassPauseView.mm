// ============================================================================
//  DIInsHeroGlassPauseView.mm
//  Subsystem : DIIns / HomeAndReels
//  Hierarchy : DIInsHeroGlassPauseView : UIView
//  Layout    : Binary Class @ 0x8880b8 | Instance Size: 64 bytes
//  Members   : 7 ivars, 7 properties, 18 methods, 0 helper/hook funcs
//  Class Refs: UIButton, UIColor, UIImpactFeedbackGenerator, UIVisualEffectView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - @implementation DIInsHeroGlassPauseView

@implementation DIInsHeroGlassPauseView

// [0x403268..0x4034a4]
- (id)initWithFrame:(CGRect)frame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37;
    r1 = [super initWithFrame:CGRectMake(0.0, 0.0, 64, 112)];
    if (!r1) goto label_0x403498;
    r2 = [UIColor clearColor];
    r3 = [(id)r1 setBackgroundColor:r2];
    r4 = [(id)r1 setAlpha:0.0];
    r5 = [(id)r1 setHidden:1];
    r6 = hook_or_fn_0x45f1dc(1, 1, 1);
    r7 = [[UIVisualEffectView alloc] initWithEffect:r6];
    r1->_audioGlass = r7;
    r8 = [r1->_audioGlass setFrame:CGRectMake(14, 0.0, 36, 112)];
    r9 = [r1->_audioGlass layer];
    r10 = [(id)r9 setCornerRadius:18];
    r11 = [r1->_audioGlass setClipsToBounds:1];
    r12 = hook_or_fn_0x45f55c(r1->_audioGlass, 1, 1);
    r13 = [(id)r1 addSubview:r1->_audioGlass];
    r14 = [UIButton buttonWithType:0];
    r1->_audioBtn = r14;
    r15 = [r1->_audioGlass bounds];
    r16 = [r1->_audioBtn setFrame:CGRectMake(18, 0.0, 36, 112)];
    r17 = [r1->_audioBtn addTarget:r1 action:@selector(handleAudioTap) forControlEvents:64];
    r18 = [r1->_audioGlass contentView];
    r19 = [(id)r18 addSubview:r1->_audioBtn];
    r20 = hook_or_fn_0x45f1dc(1, 1, r1->_audioBtn, @selector(handleAudioTap));
    r21 = [[UIVisualEffectView alloc] initWithEffect:r20];
    r1->_playGlass = r21;
    r22 = [r1->_playGlass setFrame:CGRectMake(0.0, 48, 64, 112)];
    r23 = [r1->_playGlass layer];
    r24 = [(id)r23 setCornerRadius:0.0];
    r25 = [r1->_playGlass setClipsToBounds:1];
    r26 = hook_or_fn_0x45f55c(r1->_playGlass, 1, 1, @selector(handleAudioTap));
    r27 = [(id)r1 addSubview:r1->_playGlass];
    r28 = [UIButton buttonWithType:0];
    r1->_playBtn = r28;
    r29 = [r1->_playGlass bounds];
    r30 = [r1->_playBtn setFrame:CGRectMake(0.0, 48, 64, 112)];
    r31 = [UIColor whiteColor];
    r32 = hook_or_fn_0x41bcc8(r31, 1, 0, @selector(handleAudioTap));
    r33 = [r1->_playBtn setImage:r32 forState:0];
    r34 = [r1->_playBtn addTarget:r1 action:@selector(handlePlayTap) forControlEvents:64];
    r35 = [r1->_playGlass contentView];
    r36 = [(id)r35 addSubview:r1->_playBtn];
    r37 = [(id)r1 setMutedState:0];

label_0x403498: ;
    return r1;
}

// [0x4034a4..0x403510]
- (void)setMutedState:(BOOL)mutedState {
    DYVal r1, r2, r3;
    self->_mutedState = mutedState;
    r1 = [UIColor whiteColor];
    r2 = hook_or_fn_0x41bddc(mutedState, r1, mutedState);
    r3 = [self->_audioBtn setImage:r2 forState:0];
    return;
}

// [0x403510..0x403570]
- (void)handleAudioTap {
    DYVal r1, r2, r3, r4;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self onToggleMute];
    if (!r3) goto label_0x403568;
    r4 = [self onToggleMute];
    (r4[0x10])(r4, _cmd, 0);
    return;
    return;

label_0x403568: ;
    return;
}

// [0x403570..0x4035d0]
- (void)handlePlayTap {
    DYVal r1, r2, r3, r4;
    r1 = [[UIImpactFeedbackGenerator alloc] initWithStyle:0];
    r2 = [(id)r1 impactOccurred];
    r3 = [self onResumePlay];
    if (!r3) goto label_0x4035c8;
    r4 = [self onResumePlay];
    (r4[0x10])(r4, _cmd, 0);
    return;
    return;

label_0x4035c8: ;
    return;
}

// [0x4035d0..0x4035dc]
- (id)audioGlass {
    return self->_audioGlass;
}

// [0x4035dc..0x403608]
- (void)setAudioGlass:(id)audioGlass {
    self->_audioGlass = audioGlass;
    return;
}

// [0x403608..0x403614]
- (id)audioBtn {
    return self->_audioBtn;
}

// [0x403614..0x403640]
- (void)setAudioBtn:(id)audioBtn {
    self->_audioBtn = audioBtn;
    return;
}

// [0x403640..0x40364c]
- (id)playGlass {
    return self->_playGlass;
}

// [0x40364c..0x403678]
- (void)setPlayGlass:(id)playGlass {
    self->_playGlass = playGlass;
    return;
}

// [0x403678..0x403684]
- (id)playBtn {
    return self->_playBtn;
}

// [0x403684..0x4036b0]
- (void)setPlayBtn:(id)playBtn {
    self->_playBtn = playBtn;
    return;
}

// [0x4036b0..0x4036bc]
- (BOOL)mutedState {
    return self->_mutedState;
}

// [0x4036bc..0x4036c8]
- (id /* block */)onToggleMute {
    return self->_onToggleMute;
}

// [0x4036c8..0x4036d4]
- (void)setOnToggleMute:(id /* block */)onToggleMute {
    self->_onToggleMute = onToggleMute;
    return;
}

// [0x4036d4..0x4036e0]
- (id /* block */)onResumePlay {
    return self->_onResumePlay;
}

// [0x4036e0..0x4036ec]
- (void)setOnResumePlay:(id /* block */)onResumePlay {
    self->_onResumePlay = onResumePlay;
    return;
}

// [0x4036ec..0x403724]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
