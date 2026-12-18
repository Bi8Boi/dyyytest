// ============================================================================
//  DIProfAvatarVCLongPressHandler.mm
//  Subsystem : DIPro / ProTools
//  Hierarchy : DIProfAvatarVCLongPressHandler : NSObject <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x888590 | Instance Size: 24 bytes
//  Members   : 2 ivars, 6 properties, 7 methods, 1 helper/hook funcs
//  Class Refs: NSArray, NSString, NSURLSession, UIApplication, UIImage, UIImageView, UIImpactFeedbackGenerator
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4331e4..0x433280] // Refs: UIImage
DYVal hook_or_fn_0x4331e4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal local_0x0;
    if (arg3) goto label_0x433228;
    r1 = [(id)arg1 length];
    if (!r1) goto label_0x433228;
    r2 = [UIImage imageWithData:arg1];
    goto label_0x43322c;

label_0x433228: ;
    r3 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x0);
    return arg1;

label_0x43322c: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIProfAvatarVCLongPressHandler

@implementation DIProfAvatarVCLongPressHandler

// [0x432dd0..0x432dd4]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    return 1;
}

// [0x432dd4..0x4331b8]
- (void)handleLongPress:(id)handleLongPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32;
    DYVal r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45;
    DYVal local_0x10, local_0x38, local_0x40, local_0x80;
    DYVal stack_chk_guard, v30, v8;
    double d8 = 0.0;
    r1 = [handleLongPress state];
    if (r1 != 1) goto label_0x433180;
    r2 = DY_SDK_CALL(CACurrentMediaTime, r1, v30, handleLongPress);
    r3 = [self lastTriggerTime];
    if ((d8 - handleLongPress) > 0.8) goto label_0x433180;
    r4 = [self setLastTriggerTime:handleLongPress];
    r5 = [self vc];
    if (!r5) goto label_0x43317c;
    r6 = hook_or_fn_0x45c5d0(r5, v30, handleLongPress);
    if (!r6) goto label_0x432e58;
    r7 = [[UIImpactFeedbackGenerator alloc] initWithStyle:1];
    r8 = [(id)r7 impactOccurred];

label_0x432e58: ;
    r9 = [(id)r5 view];
    r10 = [(id)r9 window];
    if (!r10) goto label_0x432e8c;
    goto label_0x432eb4;
    r11 = UIApplication.sharedApplication;
    r12 = [(id)r11 keyWindow];
    r13 = hook_or_fn_0x42c810(r5, @"avatarImageView");
    r14 = [UIImageView class];
    r15 = DY_SDK_CALL(objc_opt_isKindOfClass, r13, r14);
    if (!(r15 & 1)) goto label_0x432f0c;
    r16 = [(id)r13 image];
    if (!r16) goto label_0x432f0c;
    r17 = hook_or_fn_0x432468(r16, r12);
    goto label_0x433170;

label_0x432f0c: ;
    r18 = hook_or_fn_0x42c810(r5, @"avatarImageURL");
    r19 = [NSString class];
    r20 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r19);
    if (!(r20 & 1)) goto label_0x432f50;
    goto label_0x4330a8;

label_0x432f50: ;
    r21 = [v8[0xf68] class];
    r22 = DY_SDK_CALL(objc_opt_isKindOfClass, r18, r21);
    if (!(r22 & 1)) goto label_0x432f7c;
    r23 = [(id)r18 absoluteString];
    goto label_0x4330a8;

label_0x432f7c: ;
    if (!r18) goto label_0x432fac;
    r24 = hook_or_fn_0x42c810(r18, @"URLList");
    if (!r24) goto label_0x432fb4;
    goto label_0x432fd0;

label_0x432fac: ;
    goto label_0x4330a8;

label_0x432fb4: ;
    r25 = hook_or_fn_0x42c810(r18, @"originURLList");
    r26 = [NSArray class];
    r27 = DY_SDK_CALL(objc_opt_isKindOfClass, r25, r26);
    if (!(r27 & 1)) goto label_0x4330a0;
    r28 = [(id)r25 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (!r28) goto label_0x433094;

label_0x433000: ;
    if ((*v8) == @selector(iconOnlyMode)) goto label_0x433010;
    r29 = DY_SDK_CALL(objc_enumerationMutation, r25);
    r30 = [NSString class];
    r31 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r30);
    if ((r31 & 1)) goto label_0x433058;
    r32 = [v8[0xf68] class];
    r33 = DY_SDK_CALL(objc_opt_isKindOfClass, (*v8)[0], r32);
    if (!(r33 & 1)) goto label_0x433054;
    r34 = [(*v8)[0] absoluteString];
    goto label_0x43305c;

label_0x433054: ;
    r35 = [0 length];
    if (!r35) goto label_0x433078;
    r36 = [0 hasPrefix:@"http"];
    if ((r36 & 1)) goto label_0x433098;
    if ((0 + 1) < r28) goto label_0x433004;
    r37 = [(id)r25 countByEnumeratingWithState:&local_0x40 objects:&local_0x80 count:16];
    if (r37) goto label_0x433000;

label_0x433094: ;
    goto label_0x4330a4;

label_0x4330a0: ;
    r38 = [0 length];
    if (!r38) goto label_0x433148;
    r39 = [v8[0xf68] URLWithString:0];
    if (!r39) goto label_0x433148;
    *&local_0x38 = /* weak */ r12;
    r40 = [NSURLSession sharedSession];
    r41 = [(id)r40 dataTaskWithURL:r39 completionHandler:&local_0x10];
    r42 = [(id)r41 resume];
    goto label_0x433168;
    r43 = hook_or_fn_0x42c810(r5, @"user", r39, &local_0x10);
    r44 = hook_or_fn_0x4320dc(r43, 0, r12, &local_0x10);
    if ((*stack_chk_guard) != &hook_or_fn_0x4331e4) goto label_0x433194;
    return;

label_0x433194: ;
    goto label_0x4331a8;
    goto label_0x4331b4;
    r45 = __Unwind_Resume(&local_0x38);

label_0x432e8c: ;
label_0x432eb4: ;
label_0x432fd0: ;
label_0x433004: ;
label_0x433010: ;
label_0x433058: ;
label_0x43305c: ;
label_0x433078: ;
label_0x433098: ;
label_0x4330a4: ;
label_0x4330a8: ;
label_0x433148: ;
label_0x433168: ;
label_0x433170: ;
label_0x43317c: ;
label_0x433180: ;
label_0x4331a8: ;
label_0x4331b4: ;
    return;
}

// [0x4331b8..0x4331cc]
- (id)vc {
    return self->_vc;
}

// [0x4331cc..0x4331d0]
- (void)setVc:(id)vc {
    self->_vc = vc;
    return;
}

// [0x4331d0..0x4331d8]
- (double)lastTriggerTime {
    return self->_lastTriggerTime;
}

// [0x4331d8..0x4331e0]
- (void)setLastTriggerTime:(double)lastTriggerTime {
    self->_lastTriggerTime = lastTriggerTime;
    return;
}

// [0x4331e0..0x4331e4]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
