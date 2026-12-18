// ============================================================================
//  DYinsCategories.mm
//  Recovered Objective-C Categories: NSUserDefaults(DKSettingsStore),
//  UIViewController(DYInsModalDismiss), UIView(DY778PreviewHost)
// ============================================================================

#import "DYinsHeaders.h"

@implementation NSUserDefaults (DKSettingsStore)

// [0x02a55c..0x02a614]
- (id)dk_keysWithPrefix:(id)prefix {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9;
    DYVal local_0x0, local_0x48;
    DYVal stack_chk_guard, v8;
    r1 = DYMsg(objc_getClass("NSMutableArray"), @selector(array));
    r2 = DYMsg(self, @selector(dictionaryRepresentation));
    r3 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (!r3) goto label_0x02a5f4;

label_0x02a5ac: ;
    if ((*DYVal(v8)) == @selector(iconOnlyMode)) goto label_0x02a5bc;
    r4 = DYCallSDK(objc_enumerationMutation, r2);
    r5 = DYMsg(objc_getClass("NSString"), @selector(class));
    r6 = DYCallSDK(objc_opt_isKindOfClass, (*DYVal(v8))[0], r5);
    if (!(r6 & 1)) goto label_0x02a5e0;
    r7 = DYMsg((*DYVal(v8))[0], @selector(hasPrefix:), prefix);
    if (!r7) goto label_0x02a5e0;
    r8 = DYMsg(r1, @selector(addObject:), (*DYVal(v8))[0]);
    if ((0 + 1) < r3) goto label_0x02a5b0;
    r9 = DYMsg(r2, @selector(countByEnumeratingWithState:objects:count:), &local_0x0, &local_0x48, 16);
    if (r9) goto label_0x02a5ac;
    if (stack_chk_guard != (*DYVal(v8))) goto label_0x02a610;
    return r1;

label_0x02a610: ;

label_0x02a5b0: ;
label_0x02a5bc: ;
label_0x02a5e0: ;
label_0x02a5f4: ;
    return (id)DYVal();
}

@end

@implementation UIViewController (DYInsModalDismiss)

// [0x191ba0..0x191ba4]
- (void)dyinsDismissModal {
    DYMsg(self, @selector(dismissViewControllerAnimated:completion:), 1, 0);
    return;
}

@end

@implementation UIView (DY778PreviewHost)

// [0x2f2640..0x2f2644]
- (id)dy778_previewParent {
    return DYMsg(self, @selector(superview));
}

// [0x2f2644..0x2f2694]
- (id)dy778_previewContent {
    DYVal r1, r2, r3, r4, r5;
    r1 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, self, r1);
    if ((r2 & 1)) goto label_0x2f266c;
    r3 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, self, r3);
    if (!(r4 & 1)) goto label_0x2f2684;

label_0x2f266c: ;
    r5 = DYMsg(self, @selector(contentView));
    goto label_0x2f2688;

label_0x2f2688: ;
    return r5;

label_0x2f2684: ;
    return (id)DYVal();
}

// [0x2f2694..0x2f2698]
- (BOOL)dy778_previewIsCard {
    return hook_or_fn_0x2f1714(self);
}

// [0x2f2698..0x2f26d0]
- (BOOL)dy778_previewIsCell {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = DYMsg(objc_getClass("UITableViewCell"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, self, r1);
    if (!(r2 & 1)) goto label_0x2f26bc;
    goto label_0x2f26c4;
    r3 = DYMsg(objc_getClass("UICollectionViewCell"), @selector(class));
    r4 = DYCallSDK(objc_opt_isKindOfClass, self, r3);

label_0x2f26c4: ;
    return v0;

label_0x2f26bc: ;
    return (BOOL)DYVal();
}

// [0x2f26d0..0x2f26fc]
- (BOOL)dy778_previewIsScroll {
    DYVal r1, r2;
    r1 = DYMsg(objc_getClass("UIScrollView"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, self, r1);
    return r2;
}

// [0x2f26fc..0x2f2734]
- (BOOL)dy778_previewIsVisible {
    DYVal r1, r2;
    DYVal v0;
    r1 = DYMsg(self, @selector(isHidden));
    if (!(r1 & 1)) goto label_0x2f2718;
    goto label_0x2f272c;
    r2 = DYMsg(self, @selector(alpha));

label_0x2f272c: ;
    return v0;

label_0x2f2718: ;
    return (BOOL)DYVal();
}

// [0x2f2734..0x2f2740]
- (id)dy778_previewMount {
    return DYCallSDK(objc_getAssociatedObject, self, 0x88bba8);
}

// [0x2f2740..0x2f274c]
- (void)dy778_setPreviewMount:(id)dy778_setPreviewMount {
    DYCallSDK(objc_setAssociatedObject, self, 0x88bba8, dy778_setPreviewMount, 1);
    return;
}

@end
