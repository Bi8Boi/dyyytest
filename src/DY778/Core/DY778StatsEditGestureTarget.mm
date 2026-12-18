// ============================================================================
//  DY778StatsEditGestureTarget.mm
//  Subsystem : DY778 / Core
//  Hierarchy : DY778StatsEditGestureTarget : NSObject <UIGestureRecognizerDelegate>
//  Layout    : Binary Class @ 0x883e28 | Instance Size: 64 bytes
//  Members   : 7 ivars, 11 properties, 21 methods, 5 helper/hook funcs
//  Class Refs: DAITheme, DY778StatsVideoController, NSDictionary, NSUserDefaults, UIAlertAction, UIAlertController
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x2171ac..0x21723c]
DYVal hook_or_fn_0x2171ac(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5;
    r1 = hook_or_fn_0x21b80c(*(arg0 + 0x38), *(arg0 + 0x40), arg2, arg3);
    r2 = DYMsg(r1, @selector(UTF8String));
    r3 = DYMsg(arg0[0x30], @selector(UTF8String));
    r4 = hook_or_fn_0x218c3c(1, r2, r3, arg3);
    if (!r4) goto label_0x217220;
    r5 = hook_or_fn_0x21ba3c(r1, r2, r3, arg3);
    goto label_0x217224;

label_0x217220: ;
    return 0;

label_0x217224: ;
    return (DYVal)DYVal();
}

// [0x21723c..0x217280]
DYVal hook_or_fn_0x21723c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DYMsg(@{@"commentCount": @"评论数", @"diggCount": @"点赞数", @"fans": @"粉丝数", @"favoriteCount": @"收藏数", @"follow": @"关注数", @"mutual": @"互关数", @"playCount": @"播放数", @"praise": @"获赞数", @"shareCount": @"分享数"}, @selector(objectForKeyedSubscript:), arg0);
    return ((r1 == 0) ? DYVal(@"显示数字" ) : DYVal(r1));
}

// [0x217280..0x217684] // Refs: DAITheme, DY778StatsVideoController, NSDictionary, UIAlertAction
DYVal hook_or_fn_0x217280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, tmp14;
    DYVal local_0x38, local_0x80;
    DYVal v0, v2, v29, v4, v5, v6;
    if (!arg0) goto label_0x21762c;
    r1 = DYMsg(objc_getClass("UIAlertController"), @selector(class));
    r2 = DYCallSDK(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x21762c;
    r3 = DYMsg(arg0, @selector(presentedViewController));
    if (r3) goto label_0x217628;
    r4 = hook_or_fn_0x217684(arg0, arg1, v6, arg3);
    if (!r4) goto label_0x21762c;
    r5 = hook_or_fn_0x217724(arg1, arg1, v6, arg3);
    r6 = hook_or_fn_0x2177c4(arg1, arg3, v6, arg3);
    r7 = DYMsg(arg3, @selector(length));
    if (!r7) goto label_0x217338;
    goto label_0x217340;

label_0x217338: ;

label_0x217340: ;
    r8 = DYMsg(v0, @selector(objectForKeyedSubscript:), v2);
    r9 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r10 = DYCallSDK(objc_opt_isKindOfClass, r8, r9);
    if (!(r10 & 1)) goto label_0x21738c;
    r11 = DYMsg(r8, @selector(objectForKeyedSubscript:), v4);
    r12 = hook_or_fn_0x217860(r11, r9, v4);
    goto label_0x217390;

label_0x21738c: ;
    r13 = DYMsg(arg3, @selector(length));
    tmp14 = ((r13 == 0) ? DYVal(@"输入 0–999999999 的整数；留空使用原值。" ) : DYVal(@"输入 0–999999999 的整数。留空跟随通用设置；保存后启用此作品的自定义数字。"));
    r15 = DYMsg(objc_getClass("UIAlertController"), @selector(alertControllerWithTitle:message:preferredStyle:), v5, tmp14, 1);
    r16 = hook_or_fn_0x192208(r15, v5, tmp14);
    r17 = DYMsg(r15, @selector(setOverrideUserInterfaceStyle:), r16);
    r18 = DYMsg(objc_getClass("DAITheme"), @selector(monoAccentBg));
    r19 = DYMsg(r15, @selector(view));
    r20 = DYMsg(r19, @selector(setTintColor:), r18);
    r21 = DYMsg(r15, @selector(addTextFieldWithConfigurationHandler:), (v29 - 0x98));
    *(v29 - 0xa0) = /* weak */ r15;
    r22 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"取消", 1, 0);
    r23 = DYMsg(r15, @selector(addAction:), r22);
    r24 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"保存", 0, &local_0x80);
    r25 = DYMsg(r15, @selector(addAction:), r24);
    r26 = DYMsg(arg3, @selector(length));
    if (!r26) goto label_0x2175d8;
    r27 = DYMsg(objc_getClass("DY778StatsVideoController"), @selector(class));
    r28 = DYCallSDK(objc_opt_isKindOfClass, arg0, r27, r24, 0);
    if ((r28 & 1)) goto label_0x2175d8;
    r29 = DYMsg(objc_getClass("UIAlertAction"), @selector(actionWithTitle:style:handler:), @"编辑此作品全部数字", 0, &local_0x38);
    r30 = DYMsg(r15, @selector(addAction:), r29);
    r31 = DYMsg(arg0, @selector(presentViewController:animated:completion:), r15, 1, 0);

label_0x217628: ;
    return arg0;
    goto label_0x217674;
    goto label_0x217670;
    goto label_0x21767c;

label_0x217670: ;

label_0x217674: ;
    r32 = __Unwind_Resume(v0);

label_0x217390: ;
label_0x2175d8: ;
label_0x21762c: ;
label_0x21767c: ;
    return (DYVal)DYVal();
}

// [0x217684..0x217724]
DYVal hook_or_fn_0x217684(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(arg1, @selector(UTF8String));
    r2 = hook_or_fn_0x191df0(r1, arg1, arg2, arg3);
    r3 = DYMsg(r2, @selector(UTF8String));
    r4 = hook_or_fn_0x218c3c(1, r1, r3, arg3);
    if (!r4) goto label_0x2176e4;
    if (!arg2) goto label_0x217708;
    r5 = (arg2[0x10])(arg2, r1, r3, arg3);
    if (!(r5 & 1)) goto label_0x2176e8;
    goto label_0x21770c;

label_0x2176e8: ;
    r6 = hook_or_fn_0x192f04(arg0, @"页面状态已变化", @"当前账号或作品已发生变化，请返回后重新打开要编辑的数字。");
    goto label_0x217710;

label_0x21770c: ;
    return 1;

label_0x2176e4: ;
label_0x217708: ;
label_0x217710: ;
    return (DYVal)DYVal();
}

// [0x217724..0x2177c4] // Refs: NSDictionary, NSUserDefaults
DYVal hook_or_fn_0x217724(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    DYVal cond;
    r1 = DYMsg(objc_getClass("NSUserDefaults"), @selector(standardUserDefaults));
    r2 = DYMsg(r1, @selector(objectForKey:), @"displayStats.accounts");
    r3 = DYMsg(arg0, @selector(length));
    if (!r3) goto label_0x217794;
    r4 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r5 = DYCallSDK(objc_opt_isKindOfClass, r2, r4, @"displayStats.accounts", arg3);
    if (!(r5 & 1)) goto label_0x217794;
    r6 = DYMsg(r2, @selector(objectForKeyedSubscript:), arg0);
    goto label_0x217798;

label_0x217794: ;
    r7 = DYMsg(objc_getClass("NSDictionary"), @selector(class));
    r8 = DYCallSDK(objc_opt_isKindOfClass, 0, r7);
    return ((cond != 0) ? DYVal(0 ) : DYVal(NSDictionary0__struct));

label_0x217798: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778StatsEditGestureTarget

@implementation DY778StatsEditGestureTarget

// [0x216c60..0x216cf0]
- (id)owner {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = DYMsg(self, @selector(source));
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(self, @selector(field));
    r4 = DYMsg(self, @selector(itemID));
    r5 = DYMsg(self, @selector(legacy));
    r6 = hook_or_fn_0x21b80c(r1, r2, r3, r4);
    return r6;
}

// [0x216cf0..0x216db8]
- (BOOL)isEligible {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    r1 = DYMsg(self, @selector(view));
    r2 = DYMsg(r1, @selector(window));
    if (!r2) goto label_0x216d4c;
    r3 = DYMsg(self, @selector(view));
    r4 = DYMsg(r3, @selector(isHidden));
    if (!(r4 & 1)) goto label_0x216d54;
    goto label_0x216da0;

label_0x216d4c: ;
    goto label_0x216da4;

label_0x216d54: ;
    r5 = DYMsg(0, @selector(view));
    r6 = DYMsg(r5, @selector(alpha));
    if (d0 <= 0.01) goto label_0x216d98;
    r7 = DYMsg(0, @selector(owner));
    r8 = hook_or_fn_0x21ba3c(r7);
    goto label_0x216d9c;

label_0x216d98: ;
    return 0;

label_0x216d9c: ;
label_0x216da0: ;
label_0x216da4: ;
    return (BOOL)DYVal();
}

// [0x216db8..0x216f48]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldReceiveTouch:(id)shouldReceiveTouch {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23, r24;
    DYVal v3;
    double d12 = 0.0;
    r1 = DYMsg(self, @selector(isEligible));
    if (!r1) goto label_0x216e40;
    r2 = DYMsg(self, @selector(view));
    r3 = DYMsg(self, @selector(numberView));
    if (!r3) goto label_0x216e48;
    r4 = DYMsg(self, @selector(numberView));
    r5 = DYMsg(self, @selector(numberView));
    r6 = DYMsg(r5, @selector(bounds));
    r7 = DYMsg(r4, @selector(convertRect:toView:), r2, shouldReceiveTouch);
    goto label_0x216e50;

label_0x216e40: ;
    goto label_0x216f38;
    r8 = DYMsg(r2, @selector(bounds));
    r9 = DYMsg(0, @selector(titleView));
    if (!r9) goto label_0x216ef0;
    r10 = DYMsg(0, @selector(titleView));
    r11 = DYMsg(r10, @selector(isHidden));
    if ((r11 & 1)) goto label_0x216ee8;
    r12 = DYMsg(0, @selector(titleView));
    r13 = DYMsg(r12, @selector(alpha));
    if (d12 <= 0.01) goto label_0x216ef0;
    r14 = DYMsg(0, @selector(titleView));
    r15 = DYMsg(0, @selector(titleView));
    r16 = DYMsg(r15, @selector(bounds));
    r17 = DYMsg(r14, @selector(convertRect:toView:), r2, v3);
    r18 = DYCallSDK(CGRectUnion, r17, r2);

label_0x216ef0: ;
    r19 = DYCallSDK(CGRectInset);
    r20 = DYMsg(r2, @selector(bounds));
    r21 = DYCallSDK(CGRectIntersection, r20);
    r22 = DYCallSDK(CGRectIsNull, r21);
    if (!(r22 & 1)) goto label_0x216f20;
    goto label_0x216f34;
    r23 = DYMsg(shouldReceiveTouch, @selector(locationInView:), r2);
    r24 = DYCallSDK(CGRectContainsPoint, r23, r2);
    return r24;

label_0x216e48: ;
label_0x216e50: ;
label_0x216ee8: ;
label_0x216f20: ;
label_0x216f34: ;
label_0x216f38: ;
    return (BOOL)DYVal();
}

// [0x216f48..0x216f4c]
- (BOOL)gestureRecognizerShouldBegin:(id)gestureRecognizerShouldBegin {
    return DYMsg(self, @selector(isEligible));
}

// [0x216f4c..0x216f50]
- (BOOL)gestureRecognizer:(id)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(id)shouldRecognizeSimultaneouslyWithGestureRecognizer {
    return 0;
}

// [0x216f50..0x2170f0]
- (void)longPress:(id)longPress {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12;
    DYVal local_0x0, local_0x50;
    DYVal v29;
    r1 = DYMsg(longPress, @selector(state));
    if (r1 != 1) goto label_0x2170c4;
    r2 = DYMsg(self, @selector(isEligible));
    if (!r2) goto label_0x2170c4;
    r3 = DYMsg(self, @selector(owner));
    r4 = DYMsg(self, @selector(field));
    r5 = DYMsg(self, @selector(itemID));
    r6 = DYMsg(self, @selector(legacy));
    r7 = DYMsg(self, @selector(source));
    *(v29 - 0x48) = /* weak */ r7;
    r8 = DYMsg(self, @selector(view));
    *&local_0x50 = /* weak */ r8;
    r9 = hook_or_fn_0x19161c(&local_0x0, &local_0x50, longPress);
    r10 = hook_or_fn_0x21723c(r4, &local_0x50, longPress);
    r11 = hook_or_fn_0x217280(r9, r3, @"profile", 0);
    return;
    goto label_0x2170e8;
    r12 = __Unwind_Resume(longPress, r3, @"profile", 0);

label_0x2170c4: ;
label_0x2170e8: ;
    return;
}

// [0x2170f0..0x217104]
- (id)source {
    return self->_source;
}

// [0x217104..0x217108]
- (void)setSource:(id)source {
    self->_source = source;
    return;
}

// [0x217108..0x21711c]
- (id)view {
    return self->_view;
}

// [0x21711c..0x217120]
- (void)setView:(id)view {
    self->_view = view;
    return;
}

// [0x217120..0x217134]
- (id)numberView {
    return self->_numberView;
}

// [0x217134..0x217138]
- (void)setNumberView:(id)numberView {
    self->_numberView = numberView;
    return;
}

// [0x217138..0x21714c]
- (id)titleView {
    return self->_titleView;
}

// [0x21714c..0x217150]
- (void)setTitleView:(id)titleView {
    self->_titleView = titleView;
    return;
}

// [0x217150..0x217154]
- (id)field {
    return self->_field;
}

// [0x217154..0x217158]
- (void)setField:(id)field {
    self->_field = field;
    return;
}

// [0x217158..0x21715c]
- (id)itemID {
    return self->_itemID;
}

// [0x21715c..0x217178]
- (void)setItemID:(id)itemID {
    self->_itemID = itemID;
    return;
}

// [0x217178..0x21717c]
- (BOOL)legacy {
    return self->_legacy;
}

// [0x21717c..0x217180]
- (void)setLegacy:(BOOL)legacy {
    self->_legacy = legacy;
    return;
}


@end
