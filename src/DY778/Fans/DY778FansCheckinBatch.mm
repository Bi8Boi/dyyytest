// ============================================================================
//  DY778FansCheckinBatch.mm
//  Subsystem : DY778 / Fans
//  Hierarchy : DY778FansCheckinBatch : NSObject
//  Layout    : Binary Class @ 0x884008 | Instance Size: 80 bytes
//  Members   : 10 ivars, 10 properties, 22 methods, 3 helper/hook funcs
//  Class Refs: NSDate, NSDictionary, NSMutableArray, NSString, NSURLComponents, NSURLQueryItem, UIApplication
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x22344c..0x2234c0]
DYVal hook_or_fn_0x22344c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = hook_or_fn_0x2234c0(arg0, 96, arg2, arg3);
    r2 = DYMsg(r1, @selector(length));
    if (!r2) goto label_0x22349c;
    r3 = DYMsg(r1, @selector(length));
    if (0 >= r3) goto label_0x2234a4;
    r4 = DYMsg(r1, @selector(characterAtIndex:), 0);
    if (r4 < 48) goto label_0x22349c;
    r5 = DYMsg(r1, @selector(characterAtIndex:), 0);
    if (r5 <= 57) goto label_0x223474;

label_0x22349c: ;
    goto label_0x2234b0;
    r6 = DYMsg(r1, @selector(longLongValue));
    return (r6 > 0);

label_0x223474: ;
label_0x2234a4: ;
label_0x2234b0: ;
    return (DYVal)DYVal();
}

// [0x2234c0..0x223508] // Refs: NSString
DYVal hook_or_fn_0x2234c0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSString"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2234f4;
    r3 = DYMsg(arg0, @selector(length));
    return ((r3 > arg1) ? DYVal(@"" ) : DYVal(arg0));

label_0x2234f4: ;
    return (DYVal)DYVal();
}

// [0x223508..0x2236c8] // Refs: NSDictionary, NSMutableArray, NSURLComponents, NSURLQueryItem
DYVal hook_or_fn_0x223508(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    r1 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x2236b4;
    r3 = DYMsg(arg0, @selector(objectForKey:), @"room");
    r4 = hook_or_fn_0x22344c(r3, r1, @"room", arg3);
    if (!r4) goto label_0x2236b4;
    r5 = DYMsg(objc_getClass("NSURLComponents"), @selector(new));
    r6 = DYMsg(r5, @selector(setScheme:), @"sslocal");
    r7 = DYMsg(r5, @selector(setHost:), @"webcast_room");
    r8 = DYMsg(arg0, @selector(objectForKey:), @"room");
    r9 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"room_id", r8);
    r10 = DYMsg(objc_getClass("NSMutableArray"), @selector(arrayWithObject:), r9);
    r11 = DYMsg(arg0, @selector(objectForKey:), @"ownerID");
    r12 = hook_or_fn_0x22344c(r11, r1, @"ownerID", r8);
    if (!r12) goto label_0x223640;
    r13 = DYMsg(arg0, @selector(objectForKey:), @"ownerID");
    r14 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"user_id", r13);
    r15 = DYMsg(r10, @selector(addObject:), r14);

label_0x223640: ;
    r16 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"enter_from_merge", @"live_merge");
    r17 = DYMsg(r10, @selector(addObject:), r16);
    r18 = DYMsg(objc_getClass("NSURLQueryItem"), @selector(queryItemWithName:value:), @"enter_method", @"live_cover");
    r19 = DYMsg(r10, @selector(addObject:), r18);
    r20 = DYMsg(r5, @selector(setQueryItems:), r10);
    r21 = DYMsg(r5, @selector(string));
    goto label_0x2236b8;

label_0x2236b4: ;
    return 0;

label_0x2236b8: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778FansCheckinBatch

@implementation DY778FansCheckinBatch

// [0x2236c8..0x223784]
- (BOOL)current {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(account));
    r2 = DYMsg(self, @selector(generation));
    r3 = hook_or_fn_0x211eb8(r1, r2);
    if (!r3) goto label_0x22375c;
    r4 = DYMsg(self, @selector(day));
    r5 = DYMsg(objc_getClass("NSDate"), @selector(date));
    r6 = hook_or_fn_0x229c48(r5, r2);
    r7 = DYMsg(r4, @selector(isEqual:), r6);
    if (!r7) goto label_0x223764;
    r8 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r9 = DYMsg(r8, @selector(applicationState));
    goto label_0x223768;

label_0x22375c: ;
    goto label_0x223774;

label_0x223764: ;
    return 0;

label_0x223768: ;
label_0x223774: ;
    return (BOOL)DYVal();
}

// [0x223784..0x223788]
- (id)account {
    return self->_account;
}

// [0x223788..0x22378c]
- (void)setAccount:(id)account {
    self->_account = account;
    return;
}

// [0x22378c..0x223790]
- (id)day {
    return self->_day;
}

// [0x223790..0x223794]
- (void)setDay:(id)day {
    self->_day = day;
    return;
}

// [0x223794..0x223798]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x223798..0x22379c]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}

// [0x22379c..0x2237a0]
- (id)remaining {
    return self->_remaining;
}

// [0x2237a0..0x2237bc]
- (void)setRemaining:(id)remaining {
    self->_remaining = remaining;
    return;
}

// [0x2237bc..0x2237c0]
- (BOOL)loadingRoster {
    return self->_loadingRoster;
}

// [0x2237c0..0x2237c4]
- (void)setLoadingRoster:(BOOL)loadingRoster {
    self->_loadingRoster = loadingRoster;
    return;
}

// [0x2237c4..0x2237c8]
- (BOOL)rosterReady {
    return self->_rosterReady;
}

// [0x2237c8..0x2237cc]
- (void)setRosterReady:(BOOL)rosterReady {
    self->_rosterReady = rosterReady;
    return;
}

// [0x2237cc..0x2237d0]
- (NSUInteger)signedCount {
    return self->_signedCount;
}

// [0x2237d0..0x2237d4]
- (void)setSignedCount:(NSUInteger)signedCount {
    self->_signedCount = signedCount;
    return;
}

// [0x2237d4..0x2237d8]
- (NSUInteger)alreadyCount {
    return self->_alreadyCount;
}

// [0x2237d8..0x2237dc]
- (void)setAlreadyCount:(NSUInteger)alreadyCount {
    self->_alreadyCount = alreadyCount;
    return;
}

// [0x2237dc..0x2237e0]
- (NSUInteger)skippedCount {
    return self->_skippedCount;
}

// [0x2237e0..0x2237e4]
- (void)setSkippedCount:(NSUInteger)skippedCount {
    self->_skippedCount = skippedCount;
    return;
}

// [0x2237e4..0x2237e8]
- (NSUInteger)unconfirmedCount {
    return self->_unconfirmedCount;
}

// [0x2237e8..0x2237ec]
- (void)setUnconfirmedCount:(NSUInteger)unconfirmedCount {
    self->_unconfirmedCount = unconfirmedCount;
    return;
}


@end
