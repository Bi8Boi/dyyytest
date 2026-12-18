// ============================================================================
//  DY778SeatAudienceBinding.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778SeatAudienceBinding : NSObject
//  Layout    : Binary Class @ 0x886b50 | Instance Size: 88 bytes
//  Members   : 7 ivars, 7 properties, 15 methods, 7 helper/hook funcs
//  Class Refs: NSDictionary, NSString, NSThread, WKContentWorld
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x3424f4..0x342538] // Refs: NSString
DYVal hook_or_fn_0x3424f4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = [NSString class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x342520;
    r3 = [(id)arg0 length];
    goto label_0x342524;

label_0x342520: ;
    return 0;

label_0x342524: ;
    return (DYVal)DYVal();
}

// [0x342538..0x342734] // Refs: NSThread, WKContentWorld
DYVal hook_or_fn_0x342538(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22;
    DYVal local_0x30, local_0x8;
    DYVal v30;
    double d0 = 0.0, d8 = 0.0;
    if (!arg1) goto label_0x342638;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x342600;
    r2 = [(id)arg0 webView];
    r3 = [(id)arg0 identified];
    if (!r3) goto label_0x3425f4;
    r4 = [(id)arg0 complete];
    if (!r4) goto label_0x3425f4;
    r5 = [(id)arg0 blocked];
    if ((r5 & 1)) goto label_0x3425f4;
    r6 = [(id)arg0 cancelled];
    if ((r6 & 1)) goto label_0x3425f4;
    r7 = [(id)arg0 targets];
    if (r7 != 1) goto label_0x3425f4;
    r8 = [(id)arg0 claimAttempted];
    if ((r8 & 1)) goto label_0x3425f4;
    r9 = [(id)arg0 binding];
    if (!r9) goto label_0x3425f0;
    r10 = hook_or_fn_0x341da4(r2, arg1, v30, arg3);
    if (!r10) goto label_0x3425f0;
    r11 = DY_SDK_CALL(CACurrentMediaTime, r10, arg1, v30, arg3);
    r12 = [(id)arg0 observedAt];
    if ((d8 - d0) <= 3) goto label_0x342648;
    return (arg1[0x10])(arg1, 0, v30, arg3);
    goto label_0x342634;
    r13 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x30, v30, arg3);
    return arg0;

label_0x342648: ;
    r14 = [(id)arg0 documentURL];
    r15 = [(id)arg0 URL];
    r16 = [(id)r15 absoluteString];
    r17 = [(id)r14 isEqual:((r16 == 0) ? @"" : r16)];
    if (!(r17 & 1)) goto label_0x3425f4;
    r18 = [(id)arg0 binding];
    r19 = hook_or_fn_0x341e24(r18, ((r16 == 0) ? @"" : r16));
    if (!r19) goto label_0x342724;
    r20 = [(id)arg0 setClaimAttempted:1];
    r21 = [WKContentWorld worldWithName:@"DY778RedEnvelopeWeb"];
    r22 = [(id)arg0 evaluateJavaScript:r19 inFrame:0 inContentWorld:r21 completionHandler:&local_0x8];
    goto label_0x34272c;
    return (arg1[0x10])(arg1, 0, r19, 0);
    goto label_0x342634;

label_0x3425f0: ;
label_0x3425f4: ;
label_0x342600: ;
label_0x342634: ;
label_0x342638: ;
label_0x342724: ;
label_0x34272c: ;
    return (DYVal)DYVal();
}

// [0x342734..0x342740]
DYVal hook_or_fn_0x342734(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal v8;
    return hook_or_fn_0x342538(v8, arg1, arg2, arg3);
}

// [0x342740..0x3427c4] // Refs: NSDictionary
DYVal hook_or_fn_0x342740(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (arg2) goto label_0x34279c;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x34279c;
    r3 = [(id)arg1 objectForKeyedSubscript:@"delivered"];
    r4 = [(id)r3 isEqual:kCFBooleanTrue];
    goto label_0x3427a4;

label_0x34279c: ;
    r5 = (arg0[0x20][0x10])(arg0[0x20], 0);
    if (!0) goto label_0x3427b4;
    return arg1;

label_0x3427a4: ;
label_0x3427b4: ;
    return (DYVal)DYVal();
}

// [0x3427c4..0x342848] // Refs: NSDictionary
DYVal hook_or_fn_0x3427c4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    if (arg2) goto label_0x342820;
    r1 = [NSDictionary class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg1, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x342820;
    r3 = [(id)arg1 objectForKeyedSubscript:@"delivered"];
    r4 = [(id)r3 isEqual:kCFBooleanTrue];
    goto label_0x342828;

label_0x342820: ;
    r5 = (arg0[0x20][0x10])(arg0[0x20], 0);
    if (!0) goto label_0x342838;
    return arg1;

label_0x342828: ;
label_0x342838: ;
    return (DYVal)DYVal();
}

// [0x342848..0x34297c] // Refs: NSThread, WKContentWorld
DYVal hook_or_fn_0x342848(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15;
    DYVal local_0x8;
    DYVal v30;
    r1 = [NSThread isMainThread];
    if (!(r1 & 1)) goto label_0x342948;
    if (!arg0) goto label_0x342970;
    r2 = [(id)arg0 cancelled];
    if ((r2 & 1)) goto label_0x342970;
    r3 = [(id)arg0 setCancelled:1];
    r4 = [(id)arg0 setClaimAttempted:1];
    r5 = [(id)arg0 setTargets:0];
    r6 = [(id)arg0 setReason:@"cancelled"];
    r7 = [(id)arg0 webView];
    if (!r7) goto label_0x342940;
    r8 = [(id)arg0 binding];
    if (!r8) goto label_0x342940;
    r9 = [(id)arg0 binding];
    r10 = [(id)r9 mutableCopy];
    r11 = [(id)r10 setObject:@"cancel" forKeyedSubscript:@"mode"];
    r12 = hook_or_fn_0x341e24(r10, v30, @"cancel", @"mode");
    if (!r12) goto label_0x342938;
    r13 = [WKContentWorld worldWithName:@"DY778RedEnvelopeWeb"];
    r14 = [(id)r7 evaluateJavaScript:r12 inFrame:0 inContentWorld:r13 completionHandler:0];

label_0x342940: ;
    goto label_0x34296c;
    r15 = DY_SDK_CALL(dispatch_async, dispatch_main_q, &local_0x8);

label_0x34296c: ;
    return arg0;

label_0x342938: ;
label_0x342948: ;
label_0x342970: ;
    return (DYVal)DYVal();
}

// [0x34297c..0x342984]
DYVal hook_or_fn_0x34297c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return hook_or_fn_0x342848(arg0[0x20], arg1, arg2, arg3);
}

#pragma mark - @implementation DY778SeatAudienceBinding

@implementation DY778SeatAudienceBinding

// [0x342984..0x342998]
- (id)seat {
    return self->_seat;
}

// [0x342998..0x34299c]
- (void)setSeat:(id)seat {
    self->_seat = seat;
    return;
}

// [0x34299c..0x3429b0]
- (id)gift {
    return self->_gift;
}

// [0x3429b0..0x3429b4]
- (void)setGift:(id)gift {
    self->_gift = gift;
    return;
}

// [0x3429b4..0x3429b8]
- (id)avoid {
    return self->_avoid;
}

// [0x3429b8..0x3429bc]
- (void)setAvoid:(id)avoid {
    self->_avoid = avoid;
    return;
}

// [0x3429bc..0x3429c0]
- (CGRect)bounds {
    return self->_bounds;
}

// [0x3429c0..0x3429c4]
- (void)setBounds:(CGRect)bounds {
    self->_bounds = bounds;
    return;
}

// [0x3429c4..0x3429c8]
- (id)uid {
    return self->_uid;
}

// [0x3429c8..0x3429cc]
- (void)setUid:(id)uid {
    self->_uid = uid;
    return;
}

// [0x3429cc..0x3429d0]
- (id)roomID {
    return self->_roomID;
}

// [0x3429d0..0x3429d4]
- (void)setRoomID:(id)roomID {
    self->_roomID = roomID;
    return;
}

// [0x3429d4..0x3429d8]
- (id)room {
    return self->_room;
}

// [0x3429d8..0x3429f4]
- (void)setRoom:(id)room {
    self->_room = room;
    return;
}

// [0x3429f4..0x342a20]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
