// ============================================================================
//  DY778LiveRoomPlayerProbe.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveRoomPlayerProbe : NSObject
//  Layout    : Binary Class @ 0x886268 | Instance Size: 56 bytes
//  Members   : 6 ivars, 8 properties, 19 methods, 11 helper/hook funcs
//  Class Refs: NSNumber, NSString, NSThread
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2fa170..0x2fa174]
DYVal hook_or_fn_0x2fa170(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(setAlpha:), 0.0);
}

// [0x2fa174..0x2fa178]
DYVal hook_or_fn_0x2fa174(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DYMsg(arg0[0x20], @selector(removeFromSuperview));
}

// [0x2fa47c..0x2fa594]
DYVal hook_or_fn_0x2fa47c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x2fa7fc(arg0, @"streamGuarder", arg2, arg3);
    if (r1) goto label_0x2fa570;
    r2 = hook_or_fn_0x2fa7fc(arg0, @"containerContext", arg2, arg3);
    if (!r2) goto label_0x2fa4e0;
    goto label_0x2fa514;

label_0x2fa4e0: ;
    r3 = hook_or_fn_0x2fa7fc(arg0, @"exitProcess");
    r4 = hook_or_fn_0x2fa7fc(r3, @"containerContext");
    r5 = hook_or_fn_0x2fa7fc(r4, @"containerVC");
    if (r5 != 0) goto label_0x2fa560;
    r6 = hook_or_fn_0x2fa7fc(r4, @"streamGuarder");
    goto label_0x2fa564;

label_0x2fa560: ;
    if (!(r5 == 0)) goto label_0x2fa58c;
    return 0;

label_0x2fa58c: ;
    goto label_0x2fa578;

label_0x2fa514: ;
label_0x2fa564: ;
label_0x2fa570: ;
label_0x2fa578: ;
    return (DYVal)DYVal();
}

// [0x2fa594..0x2fa600]
DYVal hook_or_fn_0x2fa594(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x2fa600(arg0, arg1, 64, arg3);
    if (!r1) goto label_0x2fa5e8;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, 64, arg3);
    r3 = DYMsg(arg0, r2, 64);
    *arg2 = r3;
    goto label_0x2fa5ec;
    r4 = DYCallSDK(objc_begin_catch, r3, r2, 64, arg3);
    r5 = DYCallSDK(objc_end_catch, r4, r2, 64, arg3);

label_0x2fa5e8: ;
    return 0;

label_0x2fa5ec: ;
    return (DYVal)DYVal();
}

// [0x2fa600..0x2fa728]
DYVal hook_or_fn_0x2fa600(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal local_0x0;
    DYVal stack_chk_guard, v30, v8, w1;
    if (!arg0) goto label_0x2fa6f4;
    r1 = DYCallSDK(NSSelectorFromString, arg1, arg1, arg2, v30);
    r2 = DYCallSDK(object_getClass, arg0, arg1, arg2, v30);
    r3 = DYCallSDK(class_getInstanceMethod, r2, r1, arg2, v30);
    if (!r3) goto label_0x2fa678;
    r4 = DYCallSDK(method_getNumberOfArguments, r3, r1, arg2, v30);
    if (r4 != 2) goto label_0x2fa6f4;
    r5 = DYCallSDK(method_getReturnType, r3, &local_0x0, 128, v30);
    r6 = hook_or_fn_0x2fa728(&local_0x0, arg2, 128, v30);
    goto label_0x2fa6f8;
    r7 = DYCallSDK(objc_opt_respondsToSelector, arg0, r1, 128, v30);
    if (!(r7 & 1)) goto label_0x2fa6f4;
    r8 = DYCallSDK(object_getClass, arg0, r1, 128, v30);
    r9 = DYCallSDK(class_getInstanceMethod, r8, r1, 128, v30);
    if (r9) goto label_0x2fa640;
    r10 = DYMsg(arg0, @selector(methodSignatureForSelector:), r1);
    if (!r10) goto label_0x2fa6cc;
    r11 = DYMsg(r10, @selector(numberOfArguments));
    if (r11 != 2) goto label_0x2fa6cc;
    r12 = DYMsg(r10, @selector(methodReturnType));
    r13 = hook_or_fn_0x2fa728(r12, r6, r1, v30);
    goto label_0x2fa6d0;

label_0x2fa6cc: ;
    goto label_0x2fa6f8;
    goto label_0x2fa6e4;
    goto label_0x2fa6e4;
    goto label_0x2fa6e4;

label_0x2fa6e4: ;
    if (w1 != 1) goto label_0x2fa724;
    r14 = DYCallSDK(objc_begin_catch);
    r15 = DYCallSDK(objc_end_catch, r14);

label_0x2fa6f4: ;
    if (stack_chk_guard != v8) goto label_0x2fa720;
    return 0;

label_0x2fa720: ;

label_0x2fa724: ;
    r16 = __Unwind_Resume();

label_0x2fa640: ;
label_0x2fa678: ;
label_0x2fa6d0: ;
label_0x2fa6f8: ;
    return (DYVal)DYVal();
}

// [0x2fa728..0x2fa7fc]
DYVal hook_or_fn_0x2fa728(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal v0, w8;
    if (!arg0) goto label_0x2fa7f8;

label_0x2fa748: ;
    if (!(*DYVal(arg0))) goto label_0x2fa764;
    r1 = DYCallSDK(memchr, "rnNoORV", (*DYVal(arg0)), 8);
    if (!r1) goto label_0x2fa76c;
    goto label_0x2fa748;

label_0x2fa764: ;
    goto label_0x2fa770;

label_0x2fa76c: ;

label_0x2fa770: ;
    if (arg1 == 64) goto label_0x2fa7b8;
    if (arg1 == 0x51) goto label_0x2fa7a4;
    if (arg1 != 0x42) goto label_0x2fa7d0;
    if (w8 == 0x63) goto label_0x2fa7d8;
    if (w8 == 0x43) goto label_0x2fa7d8;
    if (w8 == 0x42) goto label_0x2fa7d8;
    goto label_0x2fa7e8;

label_0x2fa7a4: ;
    if (w8 == 0x71) goto label_0x2fa7d8;
    if (w8 == 0x51) goto label_0x2fa7d8;
    goto label_0x2fa7e8;

label_0x2fa7b8: ;
    if (w8 != 64) goto label_0x2fa7e8;
    goto label_0x2fa7ec;

label_0x2fa7d0: ;
    if ((arg0 + 1)[0x1] != 63) goto label_0x2fa7e8;

label_0x2fa7d8: ;
    goto label_0x2fa7ec;

label_0x2fa7e8: ;

label_0x2fa7ec: ;

label_0x2fa7f8: ;
    return v0;
}

// [0x2fa7fc..0x2fa860]
DYVal hook_or_fn_0x2fa7fc(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x2fa600(arg0, arg1, 64, arg3);
    if (!r1) goto label_0x2fa848;
    r2 = DYCallSDK(NSSelectorFromString, arg1, arg1, 64, arg3);
    r3 = DYMsg(arg0, r2, 64);
    goto label_0x2fa84c;
    r4 = DYCallSDK(objc_begin_catch, r3, r2, 64, arg3);
    r5 = DYCallSDK(objc_end_catch, r4, r2, 64, arg3);

label_0x2fa848: ;
    return 0;

label_0x2fa84c: ;
    return (DYVal)DYVal();
}

// [0x2fa860..0x2fa89c]
DYVal hook_or_fn_0x2fa860(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x2fa47c(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x2fa7fc(r1, @"streamPlayer", arg2, arg3);
    return r2;
}

// [0x2fa89c..0x2fa904]
DYVal hook_or_fn_0x2fa89c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x2fa600(arg0, @"playbackState", 81, arg3);
    if (!r1) goto label_0x2fa8f0;
    r2 = DYCallSDK(NSSelectorFromString, @"playbackState", @"playbackState", 81, arg3);
    r3 = DYMsg(arg0, r2, 81);
    *arg1 = r3;
    goto label_0x2fa8f4;
    r4 = DYCallSDK(objc_begin_catch, r3, r2, 81, arg3);
    r5 = DYCallSDK(objc_end_catch, r4, r2, 81, arg3);

label_0x2fa8f0: ;
    return 0;

label_0x2fa8f4: ;
    return (DYVal)DYVal();
}

// [0x2fa904..0x2fa964]
DYVal hook_or_fn_0x2fa904(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x2fa7fc(arg0, @"config", arg2, arg3);
    r2 = hook_or_fn_0x2fa7fc(r1, @"roomID", arg2, arg3);
    r3 = hook_or_fn_0x2f7764(r2, @"roomID", arg2, arg3);
    return r3;
}

// [0x2fa964..0x2fa9cc] // Refs: NSString
DYVal hook_or_fn_0x2fa964(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x2fa7fc(arg0, @"streamData", arg2, arg3);
    r2 = DYMsg(objc_getClass("NSString"), @selector(class));
    r3 = DYCallSDK(objc_opt_isKindOfClass, r1, r2, arg2, arg3);
    if (!(r3 & 1)) goto label_0x2fa9b4;
    r4 = DYMsg(r1, @selector(length));
    if (!r4) goto label_0x2fa9b4;
    r5 = DYMsg(r1, @selector(length));
    goto label_0x2fa9b8;

label_0x2fa9b4: ;
    return 0;

label_0x2fa9b8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveRoomPlayerProbe

@implementation DY778LiveRoomPlayerProbe

// [0x2fa178..0x2fa2e8]
+ (id)captureFromOwner:(id)captureFromOwner room:(id)room {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    DYVal local_0x8;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x2fa2b0;
    r2 = DYMsg(room, @selector(length));
    if (!r2) goto label_0x2fa2b0;
    r3 = hook_or_fn_0x2f7764(captureFromOwner, v30, captureFromOwner, room);
    r4 = DYMsg(room, @selector(isEqual:), r3);
    if (!r4) goto label_0x2fa2b0;
    r5 = hook_or_fn_0x2fa860(captureFromOwner, v30, r3, room);
    r6 = hook_or_fn_0x2fa7fc(r5, @"roomModel", r3, room);
    r7 = hook_or_fn_0x2fa7fc(r5, @"player", r3, room);
    if (!r5) goto label_0x2fa2d8;
    if (!r7) goto label_0x2fa2d8;
    r8 = hook_or_fn_0x2f7764(r6, @"player", r3, room);
    r9 = DYMsg(room, @selector(isEqual:), r8);
    if (!r9) goto label_0x2fa2c8;
    r10 = hook_or_fn_0x2fa89c(r7, &local_0x8, r8, room);
    if (!r10) goto label_0x2fa2d4;
    r11 = hook_or_fn_0x2fa904(r7, &local_0x8, r8, room);
    r12 = DYMsg(r11, @selector(length));
    if (!r12) goto label_0x2fa258;
    r13 = DYMsg(room, @selector(isEqual:), r11);
    if (!r13) goto label_0x2fa2c8;
    r14 = DYMsg(self, @selector(new));
    r15 = hook_or_fn_0x2fa47c(captureFromOwner, &local_0x8, r11, room);
    r16 = DYMsg(r14, @selector(setGuard:), r15);
    r17 = DYMsg(r14, @selector(setStream:), r5);
    r18 = DYMsg(r14, @selector(setPlayer:), r7);
    r19 = DYMsg(r14, @selector(setRoomID:), room);
    r20 = hook_or_fn_0x2fa964(r5, &local_0x8, room, room);
    r21 = DYMsg(r14, @selector(setStreamData:), r20);
    goto label_0x2fa2cc;

label_0x2fa2b0: ;
    return 0;

label_0x2fa2c8: ;
    goto label_0x2fa2d8;

label_0x2fa2d4: ;
    goto label_0x2fa2b4;

label_0x2fa258: ;
label_0x2fa2b4: ;
label_0x2fa2cc: ;
label_0x2fa2d8: ;
    return (id)DYVal();
}

// [0x2fa2e8..0x2fa47c]
+ (id)captureForRetirementFromOwner:(id)captureForRetirementFromOwner room:(id)room {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x10, local_0x18, local_0x8;
    DYVal v30;
    r1 = DYMsg(self, @selector(captureFromOwner:room:), captureForRetirementFromOwner, room);
    if (r1) goto label_0x2fa3d8;
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x2fa3d4;
    r3 = DYMsg(room, @selector(length));
    if (!r3) goto label_0x2fa3d4;
    r4 = hook_or_fn_0x2f7764(captureForRetirementFromOwner, v30, captureForRetirementFromOwner, room);
    r5 = DYMsg(room, @selector(isEqual:), r4);
    if (!r5) goto label_0x2fa3d4;
    r6 = hook_or_fn_0x2fa47c(captureForRetirementFromOwner, v30, r4, room);
    r7 = hook_or_fn_0x2fa594(r6, @"streamPlayer", &local_0x18, room);
    if (!r7) goto label_0x2fa3ec;
    if (!0) goto label_0x2fa3fc;
    r8 = hook_or_fn_0x2fa594(0, @"player", &local_0x10, room);
    if (!r8) goto label_0x2fa460;
    if (0) goto label_0x2fa464;
    r9 = hook_or_fn_0x2fa594(0, @"roomModel", &local_0x8, room);
    if (r9) goto label_0x2fa400;
    goto label_0x2fa3f4;

label_0x2fa3d4: ;
    return 0;

label_0x2fa3ec: ;

label_0x2fa3f4: ;
    goto label_0x2fa464;

label_0x2fa3fc: ;

label_0x2fa400: ;
    r10 = hook_or_fn_0x2f7764(0);
    r11 = DYMsg(r10, @selector(length));
    if (!r11) goto label_0x2fa424;
    r12 = DYMsg(room, @selector(isEqual:), r10);
    if (!r12) goto label_0x2fa450;
    r13 = DYMsg(self, @selector(new));
    r14 = DYMsg(r13, @selector(setGuard:), r6);
    r15 = DYMsg(r13, @selector(setStream:), 0);
    r16 = DYMsg(r13, @selector(setRoomID:), room);
    r17 = DYMsg(r13, @selector(setEmptyPreload:), 1);
    goto label_0x2fa454;

label_0x2fa450: ;
    goto label_0x2fa464;

label_0x2fa460: ;
    goto label_0x2fa3d8;

label_0x2fa3d8: ;
label_0x2fa424: ;
label_0x2fa454: ;
label_0x2fa464: ;
    return (id)DYVal();
}

// [0x2fa9cc..0x2fabf8]
- (BOOL)matchesOwner:(id)matchesOwner room:(id)room {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24, r25;
    DYVal local_0x18;
    DYVal v30;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x2faa7c;
    r2 = DYMsg(self, @selector(roomID));
    r3 = DYMsg(room, @selector(isEqual:), r2);
    if (!(r3 & 1)) goto label_0x2faa78;
    r4 = hook_or_fn_0x2f7764(matchesOwner, v30, r2, room);
    r5 = DYMsg(room, @selector(isEqual:), r4);
    if (!r5) goto label_0x2faa7c;
    r6 = hook_or_fn_0x2fa47c(matchesOwner, v30, r4, room);
    r7 = DYMsg(self, @selector(guard));
    if (r6 != r7) goto label_0x2faa7c;
    r8 = DYMsg(self, @selector(emptyPreload));
    if (!r8) goto label_0x2faa94;
    r9 = DYMsg(self, @selector(emptyPreloadStillStopped));
    goto label_0x2faa80;

label_0x2faa7c: ;
    return 0;

label_0x2faa94: ;
    r10 = hook_or_fn_0x2fa860(matchesOwner);
    r11 = hook_or_fn_0x2fa7fc(r10, @"player");
    r12 = hook_or_fn_0x2fa904(r11, @"player");
    if (!r10) goto label_0x2fab14;
    r13 = DYMsg(self, @selector(stream));
    if (!r11) goto label_0x2fabd4;
    if (r10 != r13) goto label_0x2fabd4;
    r14 = DYMsg(self, @selector(player));
    if (r11 == r14) goto label_0x2fab1c;
    goto label_0x2fabd0;

label_0x2fab14: ;
    goto label_0x2fabd8;
    r15 = hook_or_fn_0x2fa7fc(r10, @"roomModel");
    r16 = hook_or_fn_0x2f7764(r15, @"roomModel");
    r17 = DYMsg(room, @selector(isEqual:), r16);
    if (!r17) goto label_0x2fabc0;
    r18 = DYMsg(r12, @selector(length));
    if (!r18) goto label_0x2fab5c;
    r19 = DYMsg(room, @selector(isEqual:), r12);
    if (!r19) goto label_0x2fabc0;

label_0x2fab5c: ;
    r20 = hook_or_fn_0x2fa89c(r11, &local_0x18);
    if (!r20) goto label_0x2fabc0;
    r21 = DYMsg(self, @selector(streamData));
    r22 = DYMsg(r21, @selector(length));
    if (!r22) goto label_0x2fabe8;
    r23 = DYMsg(self, @selector(streamData));
    r24 = hook_or_fn_0x2fa964(r10, &local_0x18);
    r25 = DYMsg(r23, @selector(isEqual:), r24);
    goto label_0x2fabec;

label_0x2fabc0: ;
    goto label_0x2faa80;

label_0x2fabe8: ;

label_0x2fabec: ;
    goto label_0x2fabc8;

label_0x2faa78: ;
label_0x2faa80: ;
label_0x2fab1c: ;
label_0x2fabc8: ;
label_0x2fabd0: ;
label_0x2fabd4: ;
label_0x2fabd8: ;
    return (BOOL)DYVal();
}

// [0x2fabf8..0x2fad40]
- (BOOL)emptyPreloadStillStopped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x10, local_0x18, local_0x8;
    r1 = DYMsg(self, @selector(guard));
    if (!r1) goto label_0x2fac70;
    r2 = hook_or_fn_0x2fa594(r1, @"streamPlayer", &local_0x18);
    if (!r2) goto label_0x2fac60;
    r3 = DYMsg(self, @selector(stream));
    if (0 == r3) goto label_0x2facac;

label_0x2fac60: ;
    goto label_0x2fac80;

label_0x2fac70: ;

label_0x2fac74: ;
    return 1;

label_0x2facac: ;
    if (!0) goto label_0x2fac74;
    r4 = hook_or_fn_0x2fa594(0, @"player", &local_0x10);
    if (!r4) goto label_0x2fac80;
    if (0) goto label_0x2fac80;
    r5 = hook_or_fn_0x2fa594(0, @"roomModel", &local_0x8);
    if (!r5) goto label_0x2fad38;
    r6 = hook_or_fn_0x2f7764(0, @"roomModel", &local_0x8);
    r7 = DYMsg(r6, @selector(length));
    if (!r7) goto label_0x2fad30;
    r8 = DYMsg(self, @selector(roomID));
    r9 = DYMsg(r6, @selector(isEqual:), r8);
    goto label_0x2fad34;

label_0x2fad30: ;

label_0x2fad38: ;
    goto label_0x2fac80;

label_0x2fac80: ;
label_0x2fad34: ;
    return (BOOL)DYVal();
}

// [0x2fad40..0x2faf00]
- (BOOL)stopped {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17;
    DYVal local_0x0, local_0x8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x2fad84;
    r2 = DYMsg(self, @selector(emptyPreload));
    if (!r2) goto label_0x2fad8c;
    return DYMsg(self, @selector(emptyPreloadStillStopped));

label_0x2fad84: ;
    goto label_0x2faef4;

label_0x2fad8c: ;
    r3 = DYMsg(0, @selector(stream));
    r4 = DYMsg(0, @selector(player));
    r5 = DYMsg(0, @selector(guard));
    if (!r5) goto label_0x2fadf4;
    r6 = hook_or_fn_0x2fa594(r5, @"streamPlayer", &local_0x8);
    if (!r6) goto label_0x2fadec;
    if (!0) goto label_0x2fadf8;
    if (0 == r3) goto label_0x2fadf8;

label_0x2fadec: ;
    goto label_0x2faee4;

label_0x2fadf4: ;
    r7 = hook_or_fn_0x2fa7fc(r3, @"player");
    r8 = hook_or_fn_0x2fa7fc(r3, @"roomModel");
    r9 = hook_or_fn_0x2f7764(r8, @"roomModel");
    if (!r7) goto label_0x2fae44;
    if (r7 != r4) goto label_0x2faec4;
    r10 = DYMsg(r9, @selector(length));
    if (!r10) goto label_0x2fae6c;
    r11 = DYMsg(0, @selector(roomID));
    r12 = DYMsg(r11, @selector(isEqual:), r9);
    if (!r12) goto label_0x2faec4;

label_0x2fae6c: ;
    if (!r4) goto label_0x2faecc;
    r13 = hook_or_fn_0x2fa904(r4);
    r14 = DYMsg(r13, @selector(length));
    if (!r14) goto label_0x2faea8;
    r15 = DYMsg(0, @selector(roomID));
    r16 = DYMsg(r15, @selector(isEqual:), r13);
    if (!r16) goto label_0x2faed4;

label_0x2faea8: ;
    r17 = hook_or_fn_0x2fa89c(r4, &local_0x0);
    goto label_0x2faed8;

label_0x2faec4: ;
    goto label_0x2faedc;

label_0x2faecc: ;
    goto label_0x2faedc;

label_0x2faed4: ;

label_0x2faef4: ;
    return 0;

label_0x2fadf8: ;
label_0x2fae44: ;
label_0x2faed8: ;
label_0x2faedc: ;
label_0x2faee4: ;
    return (BOOL)DYVal();
}

// [0x2faf00..0x2fafa8]
- (id)rendered {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    r1 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r1) goto label_0x2faf80;
    r2 = DYMsg(self, @selector(player));
    r3 = hook_or_fn_0x2fa600(r2, @"queryPlayerVideoFrameDidRender", 66);
    if (!r3) goto label_0x2faf90;
    r4 = DYCallSDK(NSSelectorFromString, @"queryPlayerVideoFrameDidRender", @"queryPlayerVideoFrameDidRender", 66);
    r5 = DYMsg(r2, r4, 66);
    r6 = DYMsg(objc_getClass("NSNumber"), @selector(numberWithBool:), r5);
    goto label_0x2faf98;

label_0x2faf80: ;
    goto label_0x2faf9c;
    r7 = DYCallSDK(objc_begin_catch);
    r8 = DYCallSDK(objc_end_catch, r7);

label_0x2faf9c: ;
    return 0;

label_0x2faf90: ;
label_0x2faf98: ;
    return (id)DYVal();
}

// [0x2fafa8..0x2fafac]
- (id)roomID {
    return self->_roomID;
}

// [0x2fafac..0x2fafb0]
- (void)setRoomID:(id)roomID {
    self->_roomID = roomID;
    return;
}

// [0x2fafb0..0x2fafb4]
- (id)streamData {
    return self->_streamData;
}

// [0x2fafb4..0x2fafb8]
- (void)setStreamData:(id)streamData {
    self->_streamData = streamData;
    return;
}

// [0x2fafb8..0x2fafcc]
- (id)guard {
    return self->_guard;
}

// [0x2fafcc..0x2fafd0]
- (void)setGuard:(id)guard {
    self->_guard = guard;
    return;
}

// [0x2fafd0..0x2fafe4]
- (id)stream {
    return self->_stream;
}

// [0x2fafe4..0x2fafe8]
- (void)setStream:(id)stream {
    self->_stream = stream;
    return;
}

// [0x2fafe8..0x2faffc]
- (id)player {
    return self->_player;
}

// [0x2faffc..0x2fb000]
- (void)setPlayer:(id)player {
    self->_player = player;
    return;
}

// [0x2fb000..0x2fb004]
- (BOOL)emptyPreload {
    return self->_emptyPreload;
}

// [0x2fb004..0x2fb008]
- (void)setEmptyPreload:(BOOL)emptyPreload {
    self->_emptyPreload = emptyPreload;
    return;
}


@end
