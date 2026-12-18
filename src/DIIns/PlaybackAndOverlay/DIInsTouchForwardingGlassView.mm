// ============================================================================
//  DIInsTouchForwardingGlassView.mm
//  Subsystem : DIIns / PlaybackAndOverlay
//  Hierarchy : DIInsTouchForwardingGlassView : UIVisualEffectView
//  Layout    : Binary Class @ 0x888a18 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 4 methods, 2 helper/hook funcs
//  Pref Keys : DYInsStyleFeedUI
//  Class Refs: NSUserDefaults
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x4509b4..0x4509e8] // Keys: DYInsStyleFeedUI
DYVal hook_or_fn_0x4509b4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2;
    r1 = hook_or_fn_0x44d0c8(arg0, arg1, arg2, arg3);
    if ((r1 & 1)) goto label_0x4509dc;
    r2 = hook_or_fn_0x3812a4(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x4509dc;
    return hook_or_fn_0x4509e8(@"DYInsStyleFeedUI", arg1, arg2, arg3);

label_0x4509dc: ;
    return 0;
}

// [0x4509e8..0x450a44] // Refs: NSUserDefaults
DYVal hook_or_fn_0x4509e8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0);
    if (!r2) goto label_0x450a30;
    r3 = DYMsg(r1, @selector(boolForKey:), arg0);
    return r3;

label_0x450a30: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DIInsTouchForwardingGlassView

@implementation DIInsTouchForwardingGlassView

// [0x450a44..0x450aa0]
- (void)touchesBegan:(id)touchesBegan withEvent:(id)withEvent {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsTouchForwardingGlassView")), @selector(touchesBegan:withEvent:), touchesBegan, withEvent);
    r2 = DYMsg(self, @selector(nextResponder));
    r3 = DYMsg(r2, @selector(touchesBegan:withEvent:), touchesBegan, withEvent);
    return;
}

// [0x450aa0..0x450afc]
- (void)touchesMoved:(id)touchesMoved withEvent:(id)withEvent {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsTouchForwardingGlassView")), @selector(touchesMoved:withEvent:), touchesMoved, withEvent);
    r2 = DYMsg(self, @selector(nextResponder));
    r3 = DYMsg(r2, @selector(touchesMoved:withEvent:), touchesMoved, withEvent);
    return;
}

// [0x450afc..0x450b58]
- (void)touchesEnded:(id)touchesEnded withEvent:(id)withEvent {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsTouchForwardingGlassView")), @selector(touchesEnded:withEvent:), touchesEnded, withEvent);
    r2 = DYMsg(self, @selector(nextResponder));
    r3 = DYMsg(r2, @selector(touchesEnded:withEvent:), touchesEnded, withEvent);
    return;
}

// [0x450b58..0x450bb4]
- (void)touchesCancelled:(id)touchesCancelled withEvent:(id)withEvent {
    DYVal r1, r2, r3;
    r1 = DYMsgSuper(self, class_getSuperclass(objc_getClass("DIInsTouchForwardingGlassView")), @selector(touchesCancelled:withEvent:), touchesCancelled, withEvent);
    r2 = DYMsg(self, @selector(nextResponder));
    r3 = DYMsg(r2, @selector(touchesCancelled:withEvent:), touchesCancelled, withEvent);
    return;
}

@end
