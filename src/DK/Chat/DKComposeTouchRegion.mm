// ============================================================================
//  DKComposeTouchRegion.mm
//  Subsystem : DK / Chat
//  Hierarchy : DKComposeTouchRegion : NSObject
//  Layout    : Binary Class @ 0x889d78 | Instance Size: 56 bytes
//  Members   : 2 ivars, 2 properties, 5 methods, 6 helper/hook funcs
//  Pref Keys : DYInsDanmakuColorMode
//  Class Refs: NSScanner, NSThread, NSUserDefaults, UIColor
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x02a9ec..0x02aa58] // Keys: DYInsDanmakuColorMode | Refs: NSUserDefaults
DYVal hook_or_fn_0x02a9ec(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v0;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(integerForKey:), @"DYInsDanmakuColorMode");
    if (((r2 >> 63) & 1)) goto label_0x02aa4c;
    r3 = DYMsg(@[@"固定颜色", @"随机纯色", @"随机渐变", @"固定彩虹", @"自定义渐变", @"旋转彩虹"], @selector(count));
    goto label_0x02aa50;

label_0x02aa4c: ;

label_0x02aa50: ;
    return v0;
}

// [0x02aa58..0x02aaf4] // Refs: NSUserDefaults
DYVal hook_or_fn_0x02aa58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), arg0);
    r3 = hook_or_fn_0x02a81c(r2, arg1, 0, arg3);
    return ((r3 == 0) ? ((arg1 != 0) ? DYVal(@"#FF2C55,#25F4EE,#FE2C55" ) : DYVal(@"#FFFFFF")) : r3);
}

// [0x02aaf4..0x02ab94] // Refs: NSScanner, UIColor
DYVal hook_or_fn_0x02aaf4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0xc;
    DYVal v4, v5;
    r1 = hook_or_fn_0x02a614(arg0, arg1, arg2, arg3);
    r2 = DYMsg(((r1 == 0) ? DYVal(@"#FFFFFF" ) : DYVal(r1)), @selector(substringFromIndex:), 1);
    r3 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r2);
    r4 = DYMsg(r3, @selector(scanHexInt:), &local_0xc);
    r5 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xc, arg3, v4, v5);
    return r5;
}

// [0x02ab94..0x02ac7c] // Refs: NSScanner, UIColor
DYVal hook_or_fn_0x02ab94(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    DYVal local_0xc;
    DYVal v3, v4, v5;
    r1 = hook_or_fn_0x02a814(arg0, arg1, arg2, arg3);
    if (!r1) goto label_0x02abc8;
    goto label_0x02abe0;

label_0x02abc8: ;
    r2 = hook_or_fn_0x02a814(@"#FFFFFF");
    r3 = DYMsg(r2, @selector(substringFromIndex:), 1);
    r4 = DYMsg(objc_getClass("NSScanner"), @selector(scannerWithString:), r3);
    r5 = DYMsg(r4, @selector(scanHexInt:), &local_0xc);
    r6 = DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), &local_0xc, v3, v4, v5);
    return r6;

label_0x02abe0: ;
    return (DYVal)DYVal();
}

// [0x02ac7c..0x02ace0] // Refs: UIColor
DYVal hook_or_fn_0x02ac7c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    DYVal v4, v5;
    r1 = DYCallSDK(arc4random_uniform, 256, arg1, arg2, arg3);
    r2 = DYCallSDK(arc4random_uniform, 256, arg1, arg2, arg3);
    r3 = DYCallSDK(arc4random_uniform, 256, arg1, arg2, arg3);
    return DYMsg(objc_getClass("UIColor"), @selector(colorWithRed:green:blue:alpha:), arg2, arg3, v4, v5);
}

// [0x02ae2c..0x02aeb8] // Refs: NSThread
DYVal hook_or_fn_0x02ae2c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v30, v8;
    r1 = (g_data_0x88ce20)(arg0, arg1, v30, arg3);
    r2 = DYMsg(objc_getClass("NSThread"), @selector(isMainThread));
    if (!r2) goto label_0x02aea4;
    r3 = DYMsg(g_data_0x88ce10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x02aea0;

label_0x02ae74: ;
    if ((*DYVal(v8)) == g_data_0x88c000) goto label_0x02ae84;
    r4 = DYCallSDK(objc_enumerationMutation, g_data_0x88ce10);
    return ((*DYVal(v8))[0][0x10])((*DYVal(v8))[0], arg0);
    if ((0 + 1) < r3) goto label_0x02ae78;
    r5 = DYMsg(g_data_0x88ce10, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r5) goto label_0x02ae74;
    if (stack_chk_guard != (*DYVal(v8))[0][0x10]) goto label_0x02aeb4;
    return g_data_0x88ce10;

label_0x02aeb4: ;

label_0x02ae78: ;
label_0x02ae84: ;
label_0x02aea0: ;
label_0x02aea4: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DKComposeTouchRegion

@implementation DKComposeTouchRegion

// [0x02ace0..0x02ad48]
+ (id)regionWithRect:(CGRect)rect target:(CGPoint)target sourceView:(id)sourceView touchView:(id)touchView {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(self, @selector(new));
    r2 = DYMsg(rect, @selector(convertRect:toView:), target, target);
    r3 = DYMsg(r1, @selector(setRect:), target);
    r4 = DYMsg(rect, @selector(convertPoint:toView:), target, target);
    r5 = DYMsg(r1, @selector(setTarget:), target);
    return r1;
}

// [0x02ad48..0x02ad4c]
- (CGRect)rect {
    return self->_rect;
}

// [0x02ad4c..0x02ad50]
- (void)setRect:(CGRect)rect {
    self->_rect = rect;
    return;
}

// [0x02ad50..0x02ad58]
- (CGPoint)target {
    return self->_target;
}

// [0x02ad58..0x02ad60]
- (void)setTarget:(CGPoint)target {
    self->_target = target;
    return;
}

@end
