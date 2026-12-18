// ============================================================================
//  TKKSHomeChannelWheel.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSHomeChannelWheel : UIScrollView
//  Layout    : Binary Class @ 0x880ca0 | Instance Size: 8 bytes
//  Members   : 0 ivars, 0 properties, 1 methods, 2 helper/hook funcs
//  Class Refs: UIButton
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x080780..0x0807a8]
DYVal hook_or_fn_0x080780(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

// [0x0807a8..0x0807d0]
DYVal hook_or_fn_0x0807a8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    DYVal local_0x0;
    r1 = DYMsg(arg0[0x20], @selector(setTransform:), &local_0x0);
    return r1;
}

#pragma mark - @implementation TKKSHomeChannelWheel

@implementation TKKSHomeChannelWheel

// [0x0807d0..0x080824]
- (BOOL)touchesShouldCancelInContentView:(id)touchesShouldCancelInContentView {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("UIButton"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, touchesShouldCancelInContentView, r1, touchesShouldCancelInContentView);
    if (!(r2 & 1)) goto label_0x0807f8;
    goto label_0x080814;

label_0x0807f8: ;
    r3 = DYMsgSuper(self, class_getSuperclass(objc_getClass("TKKSHomeChannelWheel")), @selector(touchesShouldCancelInContentView:), touchesShouldCancelInContentView);
    return r3;

label_0x080814: ;
    return (BOOL)DYVal();
}

@end
