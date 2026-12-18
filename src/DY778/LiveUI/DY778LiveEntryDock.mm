// ============================================================================
//  DY778LiveEntryDock.mm
//  Subsystem : DY778 / LiveUI
//  Hierarchy : DY778LiveEntryDock : NSObject
//  Layout    : Binary Class @ 0x885ac0 | Instance Size: 120 bytes
//  Members   : 11 ivars, 11 properties, 32 methods, 6 helper/hook funcs
//  Class Refs: DY778LiveEntryDockMemory, NSArray, NSHashTable, NSMutableDictionary, NSNotificationCenter, NSOperationQueue, UIApplication, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2d278c..0x2d27b8]
DYVal hook_or_fn_0x2d278c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = DYMsg(arg0[0x20], @selector(entry));
    r2 = DYMsg(r1, @selector(setAlpha:), 1);
    return r1;
}

// [0x2d27b8..0x2d2858]
DYVal hook_or_fn_0x2d27b8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    if (!*(arg0 + 0x20)) goto label_0x2d284c;
    r1 = DYMsg(*(arg0 + 0x20), @selector(generation));
    if (r1 != arg0[0x28]) goto label_0x2d284c;
    r2 = DYMsg(*(arg0 + 0x20), @selector(setPending:), 0);
    r3 = DYMsg(*(arg0 + 0x20), @selector(visible));
    if (!r3) goto label_0x2d284c;
    r4 = DYMsg(*(arg0 + 0x20), @selector(touching));
    if ((r4 & 1)) goto label_0x2d284c;
    r5 = DYMsg(*(arg0 + 0x20), @selector(interacting));
    if ((r5 & 1)) goto label_0x2d284c;
    r6 = DYMsg(*(arg0 + 0x20), @selector(memory));
    r7 = DYMsg(r6, @selector(activity));
    if (r7 != arg0[0x30]) goto label_0x2d284c;
    r8 = DYMsg(*(arg0 + 0x20), @selector(memory));
    r9 = DYMsg(r8, @selector(setIdle:), 1);
    r10 = DYMsg(*(arg0 + 0x20), @selector(applyAnimated:), 1);

label_0x2d284c: ;
    return *(arg0 + 0x20);
}

// [0x2d2858..0x2d28ac]
DYVal hook_or_fn_0x2d2858(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    double d0 = 0.0, d1 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(arg0[0x20], @selector(entry));
    r2 = DYMsg(r1, @selector(setFrame:), CGRectMake(d0, d1, d2, d3));
    r3 = DYMsg(arg0[0x20], @selector(entry));
    r4 = DYMsg(r3, @selector(setAlpha:), d0);
    return r3;
}

// [0x2d28ac..0x2d2990] // Refs: DY778LiveEntryDock, DY778LiveEntryDockMemory
DYVal hook_or_fn_0x2d28ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    r1 = DYCallSDK(objc_getAssociatedObject, arg0, 0x88be71, arg2, arg3);
    if (r1) goto label_0x2d2960;
    if (g_data_0x88e7c8 != -1) goto label_0x2d2978;

label_0x2d28f0: ;
    r2 = DYMsg(objc_getClass("DY778LiveEntryDock"), @selector(new));
    r3 = DYMsg(r2, @selector(setEntry:), arg0);
    r4 = DYMsg(objc_getClass("DY778LiveEntryDockMemory"), @selector(new));
    r5 = DYMsg(r2, @selector(setMemory:), r4);
    r6 = DYCallSDK(objc_setAssociatedObject, arg0, 0x88be71, r2, 1);
    r7 = DYMsg(g_data_0x88e7c0, @selector(addObject:), r2);
    r8 = DYMsg(arg0, @selector(addTarget:action:forControlEvents:), r2, @selector(touchDown), 1);
    r9 = DYMsg(arg0, @selector(addTarget:action:forControlEvents:), r2, @selector(touchEnded), 64);
    r10 = DYMsg(arg0, @selector(addTarget:action:forControlEvents:), r2, @selector(touchCancelled), 384);
    return r2;

label_0x2d2978: ;
    r11 = DYCallSDK(dispatch_once, 0x88e7c8, __global_block_0x2d2990);
    goto label_0x2d28f0;

label_0x2d2960: ;
    return (DYVal)DYVal();
}

// [0x2d2990..0x2d2ac0] // GlobalBlock struct @ 0x745cc0 | Refs: NSArray, NSHashTable, NSMutableDictionary, NSNotificationCenter
DYVal __global_block_invoke_0x2d2990(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48, local_0x60;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSHashTable"), @selector(weakObjectsHashTable));
    g_data_0x88e7c0 = r1;
    r2 = DYMsg(objc_getClass("NSMutableDictionary"), @selector(new));
    g_data_0x88e7b8 = r2;
    r3 = DYMsg(objc_getClass("NSArray"), @selector(arrayWithObjects:count:), &local_0x48, 3);
    r4 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x60, 16);
    if (!r4) goto label_0x2d2aa8;

label_0x2d2a38: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x2d2a48;
    r5 = DYCallSDK(objc_enumerationMutation, r3);
    r6 = DYMsg(objc_getClass("NSNotificationCenter"), @selector(defaultCenter));
    r7 = DYMsg(objc_getClass("NSOperationQueue"), @selector(mainQueue));
    r8 = DYMsg(r6, @selector(addObserverForName:object:queue:usingBlock:), (*DYVal(v8))[0], 0, r7, __global_block_0x2d2ac0);
    if ((0 + 1) < r4) goto label_0x2d2a3c;
    r9 = DYMsg(r3, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x60, 16);
    if (r9) goto label_0x2d2a38;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x2d2abc;
    return r3;

label_0x2d2abc: ;

label_0x2d2a3c: ;
label_0x2d2a48: ;
label_0x2d2aa8: ;
    return (DYVal)DYVal();
}

// [0x2d2ac0..0x2d2b90] // GlobalBlock struct @ 0x745ce0
DYVal __global_block_invoke_0x2d2ac0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(g_data_0x88e7c0, @selector(allObjects));
    r2 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r2) goto label_0x2d2b74;

label_0x2d2b0c: ;
    if ((*DYVal(v8)) == g_data_0x88e000) goto label_0x2d2b1c;
    r3 = DYCallSDK(objc_enumerationMutation, r1);
    r4 = DYMsg(arg1, @selector(name));
    r5 = DYMsg(r4, @selector(isEqualToString:), DYVal(UIApplicationWillResignActiveNotification));
    if (!r5) goto label_0x2d2b58;
    r6 = DYMsg((*DYVal(v8))[0], @selector(cancel));
    r7 = DYMsg((*DYVal(v8))[0], @selector(setTouching:), 0);
    r8 = DYMsg((*DYVal(v8))[0], @selector(setInteracting:), 0);
    goto label_0x2d2b60;

label_0x2d2b58: ;
    r9 = DYMsg((*DYVal(v8))[0], @selector(refresh));
    if ((0 + 1) < r2) goto label_0x2d2b10;
    r10 = DYMsg(r1, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r10) goto label_0x2d2b0c;
    if (stack_chk_guard != v8) goto label_0x2d2b8c;
    return arg1;

label_0x2d2b8c: ;

label_0x2d2b10: ;
label_0x2d2b1c: ;
label_0x2d2b60: ;
label_0x2d2b74: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778LiveEntryDock

@implementation DY778LiveEntryDock

// [0x2d1fb8..0x2d20bc]
- (BOOL)visible {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11;
    double d0 = 0.0, d8 = 0.0;
    r1 = DYMsg(self, @selector(placed));
    if (!r1) goto label_0x2d2054;
    r2 = DYMsg(self, @selector(entry));
    r3 = DYMsg(r2, @selector(window));
    if (!r3) goto label_0x2d201c;
    r4 = DYMsg(self, @selector(entry));
    r5 = DYMsg(r4, @selector(isHidden));
    if (!(r5 & 1)) goto label_0x2d2028;

label_0x2d201c: ;
    goto label_0x2d2058;

label_0x2d2028: ;
    r6 = DYMsg(objc_getClass("UIApplication"), @selector(sharedApplication));
    r7 = DYMsg(r6, @selector(applicationState));
    if (!r7) goto label_0x2d2064;

label_0x2d2054: ;

label_0x2d2058: ;
    return 0;

label_0x2d2064: ;
    r8 = DYMsg(0, @selector(entry));

label_0x2d2080: ;
    r9 = DYMsg(r8, @selector(superview));
    if (!r9) goto label_0x2d20b4;
    r10 = DYMsg(r9, @selector(isHidden));
    if ((r10 & 1)) goto label_0x2d201c;
    r11 = DYMsg(r9, @selector(alpha));
    if (d0 > d8) goto label_0x2d2080;
    goto label_0x2d201c;

label_0x2d20b4: ;
    goto label_0x2d2020;

label_0x2d2020: ;
    return (BOOL)DYVal();
}

// [0x2d20bc..0x2d20e0]
- (void)cancel {
    DYVal r1, r2;
    r1 = DYMsg(self, @selector(generation));
    r2 = DYMsg(self, @selector(setGeneration:), (r1 + 1));
    DYMsg(self, @selector(setPending:), 0);
    return;
}

// [0x2d20e0..0x2d223c]
- (CGRect)displayFrame {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20;
    DYVal v3, v30;
    double d0 = 0.0, d11 = 0.0, d2 = 0.0, d3 = 0.0;
    r1 = DYMsg(self, @selector(restingFrame));
    r2 = DYMsg(self, @selector(memory));
    r3 = DYMsg(r2, @selector(idle));
    if (!r3) goto label_0x2d222c;
    r4 = hook_or_fn_0x190cc4(@"liveEntries.snapToEdge", v30);
    if (!r4) goto label_0x2d2230;
    r5 = DYMsg(self, @selector(entry));
    r6 = DYMsg(r5, @selector(superview));
    r7 = DYMsg(self, @selector(entry));
    r8 = DYMsg(r7, @selector(window));
    r9 = DYMsg(r8, @selector(bounds));
    r10 = DYMsg(self, @selector(entry));
    r11 = DYMsg(r10, @selector(window));
    r12 = DYMsg(r6, @selector(convertRect:fromView:), r11, v3);
    r13 = DYMsg(r6, @selector(bounds));
    r14 = DYCallSDK(CGRectIntersection, r13, v30, r11);
    r15 = DYCallSDK(CGRectIsEmpty, r14, v30, r11);
    if ((r15 & 1)) goto label_0x2d222c;
    r16 = DYCallSDK(CGRectIsNull, r15, v30, r11);
    if ((r16 & 1)) goto label_0x2d222c;
    r17 = DYCallSDK(CGRectGetMidX, r16, v30, r11);
    r18 = DYCallSDK(CGRectGetMidX, r17, v30, r11);
    if (d11 <= d0) goto label_0x2d2218;
    r19 = DYCallSDK(CGRectGetMinX, r18, v30, r11);
    goto label_0x2d2220;
    r20 = DYCallSDK(CGRectGetMaxX, r19, v30, r11);

label_0x2d2220: ;
    return CGRectMake(d0, 0.5, d2, d3);

label_0x2d2218: ;
label_0x2d222c: ;
label_0x2d2230: ;
    return (CGRect)DYVal();
}

// [0x2d223c..0x2d2460]
- (void)applyAnimated:(BOOL)applyAnimated {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18;
    DYVal local_0x0;
    DYVal v30, v5, v6;
    double d12 = 0.0;
    r1 = DYMsg(self, @selector(placed));
    if (!r1) goto label_0x2d2448;
    r2 = DYMsg(self, @selector(entry));
    r3 = DYMsg(r2, @selector(superview));
    if (!r3) goto label_0x2d2448;
    r4 = DYMsg(self, @selector(displayFrame));
    r5 = DYMsg(self, @selector(identifier));
    r6 = DYMsg(@{@"liveAnalysis.entryPosition": @"liveAnalysis.entryOpacity", @"liveEntries.collectionPosition": @"liveEntries.opacity", @"liveTools.identityPosition": @"liveTools.identityOpacity", @"liveTools.schedulerPosition": @"liveTools.schedulerOpacity", @"lucky.entry": @"lucky.entryOpacity", @"redEnvelope.entryPosition": @"redEnvelope.entryOpacity", @"superLucky.entryPosition": @"superLucky.entryOpacity"}, @selector(objectForKeyedSubscript:), ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    if (!r6) goto label_0x2d22e8;
    r7 = hook_or_fn_0x191ba4(r6, v30, ((r5 == 0) ? DYVal(@"" ) : DYVal(r5)));
    goto label_0x2d2314;

label_0x2d22e8: ;
    r8 = hook_or_fn_0x191ba4(@"liveEntries.opacity");

label_0x2d2314: ;
    r9 = DYMsg(self, @selector(memory));
    r10 = DYMsg(r9, @selector(idle));
    if (!r10) goto label_0x2d236c;
    r11 = DYMsg(self, @selector(entry));
    r12 = DYMsg(r11, @selector(frame));
    r13 = DYCallSDK(CGRectEqualToRect, r12);
    if (!(r13 & 1)) goto label_0x2d23c4;
    r14 = DYMsg(self, @selector(entry));
    r15 = DYMsg(r14, @selector(alpha));
    if (d12 <= 0.001) goto label_0x2d23c8;
    goto label_0x2d2444;
    if (!applyAnimated) goto label_0x2d2410;
    r16 = DYCallSDK(UIAccessibilityIsReduceMotionEnabled, &local_0x0);
    if (!(r16 & 1)) goto label_0x2d2424;

label_0x2d2410: ;
    r17 = DYMsg(objc_getClass("UIView"), @selector(performWithoutAnimation:), &local_0x0);
    goto label_0x2d2440;

label_0x2d2424: ;
    r18 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x0, 0, v5, v6);

label_0x2d2448: ;
    return;

label_0x2d236c: ;
label_0x2d23c4: ;
label_0x2d23c8: ;
label_0x2d2440: ;
label_0x2d2444: ;
    return;
}

// [0x2d2460..0x2d2544]
- (void)schedule {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13;
    DYVal local_0x0;
    DYVal v29;
    r1 = DYMsg(self, @selector(pending));
    if (!(r1 & 1)) goto label_0x2d2488;

label_0x2d2480: ;
    return;

label_0x2d2488: ;
    r2 = DYMsg(self, @selector(memory));
    r3 = DYMsg(r2, @selector(idle));
    if ((r3 & 1)) goto label_0x2d24b4;
    r4 = DYMsg(self, @selector(touching));
    if ((r4 & 1)) goto label_0x2d24b4;
    r5 = DYMsg(self, @selector(interacting));
    if (!r5) goto label_0x2d24c8;

label_0x2d24b4: ;
    return;
    r6 = DYMsg(self, @selector(visible));
    if (!r6) goto label_0x2d2480;
    r7 = DYMsg(self, @selector(setPending:), 1);
    r8 = DYMsg(self, @selector(generation));
    r9 = DYMsg(self, @selector(setGeneration:), (r8 + 1));
    r10 = DYMsg(self, @selector(memory));
    r11 = DYMsg(r10, @selector(activity));
    *(v29 - 0x28) = /* weak */ self;
    r12 = DYCallSDK(dispatch_time, 0, 0x6b49d200, (r8 + 1));
    r13 = DYCallSDK(dispatch_after, r12, dispatch_main_q, &local_0x0);
    goto label_0x2d2480;

label_0x2d24c8: ;
    return;
}

// [0x2d2544..0x2d25a4]
- (void)refresh {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(visible));
    if (!(r1 & 1)) goto label_0x2d2574;
    r2 = DYMsg(self, @selector(touching));
    if ((r2 & 1)) goto label_0x2d256c;
    r3 = DYMsg(self, @selector(interacting));
    if (!(r3 & 1)) goto label_0x2d2590;

label_0x2d256c: ;
    return;
    r4 = DYMsg(self, @selector(cancel));
    r5 = DYMsg(self, @selector(setTouching:), 0);
    DYMsg(self, @selector(setInteracting:), 0);
    return;
    r6 = DYMsg(self, @selector(applyAnimated:), 0);
    DYMsg(self, @selector(schedule));
    return;

label_0x2d2574: ;
label_0x2d2590: ;
    return;
}

// [0x2d25a4..0x2d261c]
- (void)touchDown {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0x8;
    DYVal v5, v6;
    r1 = DYMsg(self, @selector(cancel));
    r2 = DYMsg(self, @selector(setTouching:), 1);
    r3 = DYMsg(self, @selector(memory));
    r4 = DYMsg(r3, @selector(activity));
    r5 = DYMsg(r3, @selector(setActivity:), (r4 + 1));
    r6 = DYMsg(objc_getClass("UIView"), @selector(animateWithDuration:delay:options:animations:completion:), 6, &local_0x8, 0, v5, v6);
    return;
}

// [0x2d261c..0x2d2698]
- (void)touchEnded {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    r1 = DYMsg(self, @selector(setTouching:), 0);
    r2 = DYMsg(self, @selector(visible));
    if (!r2) goto label_0x2d2640;
    r3 = DYMsg(self, @selector(interacting));
    if (!(r3 & 1)) goto label_0x2d2648;

label_0x2d2640: ;
    return;

label_0x2d2648: ;
    r4 = DYMsg(self, @selector(memory));
    r5 = DYMsg(r4, @selector(setIdle:), 0);
    r6 = DYMsg(self, @selector(memory));
    r7 = DYMsg(r6, @selector(activity));
    r8 = DYMsg(r6, @selector(setActivity:), (r7 + 1));
    r9 = DYMsg(self, @selector(applyAnimated:), 1);
    DYMsg(self, @selector(schedule));
    return;
}

// [0x2d2698..0x2d26d8]
- (void)touchCancelled {
    DYVal r1, r2, r3, r4;
    r1 = DYMsg(self, @selector(setTouching:), 0);
    r2 = DYMsg(self, @selector(visible));
    if (!r2) goto label_0x2d26bc;
    r3 = DYMsg(self, @selector(interacting));
    if (!(r3 & 1)) goto label_0x2d26c4;

label_0x2d26bc: ;
    return;
    r4 = DYMsg(self, @selector(applyAnimated:), 0);
    DYMsg(self, @selector(schedule));
    return;

label_0x2d26c4: ;
    return;
}

// [0x2d26d8..0x2d26ec]
- (id)entry {
    return self->_entry;
}

// [0x2d26ec..0x2d26f0]
- (void)setEntry:(id)entry {
    self->_entry = entry;
    return;
}

// [0x2d26f0..0x2d2704]
- (id)parent {
    return self->_parent;
}

// [0x2d2704..0x2d2708]
- (void)setParent:(id)parent {
    self->_parent = parent;
    return;
}

// [0x2d2708..0x2d270c]
- (CGRect)parentBounds {
    return self->_parentBounds;
}

// [0x2d270c..0x2d2710]
- (void)setParentBounds:(CGRect)parentBounds {
    self->_parentBounds = parentBounds;
    return;
}

// [0x2d2710..0x2d2714]
- (CGRect)restingFrame {
    return self->_restingFrame;
}

// [0x2d2714..0x2d2718]
- (void)setRestingFrame:(CGRect)restingFrame {
    self->_restingFrame = restingFrame;
    return;
}

// [0x2d2718..0x2d271c]
- (BOOL)placed {
    return self->_placed;
}

// [0x2d271c..0x2d2720]
- (void)setPlaced:(BOOL)placed {
    self->_placed = placed;
    return;
}

// [0x2d2720..0x2d2724]
- (id)memory {
    return self->_memory;
}

// [0x2d2724..0x2d2740]
- (void)setMemory:(id)memory {
    self->_memory = memory;
    return;
}

// [0x2d2740..0x2d2744]
- (id)identifier {
    return self->_identifier;
}

// [0x2d2744..0x2d2748]
- (void)setIdentifier:(id)identifier {
    self->_identifier = identifier;
    return;
}

// [0x2d2748..0x2d274c]
- (BOOL)pending {
    return self->_pending;
}

// [0x2d274c..0x2d2750]
- (void)setPending:(BOOL)pending {
    self->_pending = pending;
    return;
}

// [0x2d2750..0x2d2754]
- (BOOL)touching {
    return self->_touching;
}

// [0x2d2754..0x2d2758]
- (void)setTouching:(BOOL)touching {
    self->_touching = touching;
    return;
}

// [0x2d2758..0x2d275c]
- (BOOL)interacting {
    return self->_interacting;
}

// [0x2d275c..0x2d2760]
- (void)setInteracting:(BOOL)interacting {
    self->_interacting = interacting;
    return;
}

// [0x2d2760..0x2d2764]
- (NSUInteger)generation {
    return self->_generation;
}

// [0x2d2764..0x2d2768]
- (void)setGeneration:(NSUInteger)generation {
    self->_generation = generation;
    return;
}


@end
