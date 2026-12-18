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
    r2 = [(id)r1 UTF8String];
    r3 = [arg0[0x30] UTF8String];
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
    r1 = [@{@"commentCount": @"评论数", @"diggCount": @"点赞数", @"fans": @"粉丝数", @"favoriteCount": @"收藏数", @"follow": @"关注数", @"mutual": @"互关数", @"playCount": @"播放数", @"praise": @"获赞数", @"shareCount": @"分享数"} objectForKeyedSubscript:arg0];
    return ((r1 == 0) ? @"显示数字" : r1);
}

// [0x217280..0x217684] // Refs: DAITheme, DY778StatsVideoController, NSDictionary, UIAlertAction
DYVal hook_or_fn_0x217280(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r15, r16, r17;
    DYVal r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, tmp14;
    DYVal local_0x38, local_0x80;
    DYVal v0, v2, v29, v4, v5, v6;
    if (!arg0) goto label_0x21762c;
    r1 = [UIAlertController class];
    r2 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r1, arg2, arg3);
    if ((r2 & 1)) goto label_0x21762c;
    r3 = [(id)arg0 presentedViewController];
    if (r3) goto label_0x217628;
    r4 = hook_or_fn_0x217684(arg0, arg1, v6, arg3);
    if (!r4) goto label_0x21762c;
    r5 = hook_or_fn_0x217724(arg1, arg1, v6, arg3);
    r6 = hook_or_fn_0x2177c4(arg1, arg3, v6, arg3);
    r7 = [(id)arg3 length];
    if (!r7) goto label_0x217338;
    goto label_0x217340;

label_0x217338: ;

label_0x217340: ;
    r8 = [(id)v0 objectForKeyedSubscript:v2];
    r9 = [NSDictionary class];
    r10 = DY_SDK_CALL(objc_opt_isKindOfClass, r8, r9);
    if (!(r10 & 1)) goto label_0x21738c;
    r11 = [(id)r8 objectForKeyedSubscript:v4];
    r12 = hook_or_fn_0x217860(r11, r9, v4);
    goto label_0x217390;

label_0x21738c: ;
    r13 = [(id)arg3 length];
    tmp14 = ((r13 == 0) ? @"输入 0–999999999 的整数；留空使用原值。" : @"输入 0–999999999 的整数。留空跟随通用设置；保存后启用此作品的自定义数字。");
    r15 = [UIAlertController alertControllerWithTitle:v5 message:tmp14 preferredStyle:1];
    r16 = hook_or_fn_0x192208(r15, v5, tmp14);
    r17 = [(id)r15 setOverrideUserInterfaceStyle:r16];
    r18 = [DAITheme monoAccentBg];
    r19 = [(id)r15 view];
    r20 = [(id)r19 setTintColor:r18];
    r21 = [(id)r15 addTextFieldWithConfigurationHandler:(v29 - 0x98)];
    *(v29 - 0xa0) = /* weak */ r15;
    r22 = [UIAlertAction actionWithTitle:@"取消" style:1 handler:0];
    r23 = [(id)r15 addAction:r22];
    r24 = [UIAlertAction actionWithTitle:@"保存" style:0 handler:&local_0x80];
    r25 = [(id)r15 addAction:r24];
    r26 = [(id)arg3 length];
    if (!r26) goto label_0x2175d8;
    r27 = [DY778StatsVideoController class];
    r28 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, r27, r24, 0);
    if ((r28 & 1)) goto label_0x2175d8;
    r29 = [UIAlertAction actionWithTitle:@"编辑此作品全部数字" style:0 handler:&local_0x38];
    r30 = [(id)r15 addAction:r29];
    r31 = [(id)arg0 presentViewController:r15 animated:1 completion:0];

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
    r1 = [(id)arg1 UTF8String];
    r2 = hook_or_fn_0x191df0(r1, arg1, arg2, arg3);
    r3 = [(id)r2 UTF8String];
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
    r1 = NSUserDefaults.standardUserDefaults;
    r2 = [(id)r1 objectForKey:@"displayStats.accounts"];
    r3 = [(id)arg0 length];
    if (!r3) goto label_0x217794;
    r4 = [NSDictionary class];
    r5 = DY_SDK_CALL(objc_opt_isKindOfClass, r2, r4, @"displayStats.accounts", arg3);
    if (!(r5 & 1)) goto label_0x217794;
    r6 = [(id)r2 objectForKeyedSubscript:arg0];
    goto label_0x217798;

label_0x217794: ;
    r7 = [NSDictionary class];
    r8 = DY_SDK_CALL(objc_opt_isKindOfClass, 0, r7);
    return ((cond != 0) ? 0 : NSDictionary0__struct);

label_0x217798: ;
    return (DYVal)DYVal();
}

#pragma mark - @implementation DY778StatsEditGestureTarget

@implementation DY778StatsEditGestureTarget

// [0x216c60..0x216cf0]
- (id)owner {
    DYVal r1, r2, r3, r4, r5, r6;
    r1 = [self source];
    r2 = [self view];
    r3 = [self field];
    r4 = [self itemID];
    r5 = [self legacy];
    r6 = hook_or_fn_0x21b80c(r1, r2, r3, r4);
    return r6;
}

// [0x216cf0..0x216db8]
- (BOOL)isEligible {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8;
    double d0 = 0.0;
    r1 = [self view];
    r2 = [(id)r1 window];
    if (!r2) goto label_0x216d4c;
    r3 = [self view];
    r4 = [(id)r3 isHidden];
    if (!(r4 & 1)) goto label_0x216d54;
    goto label_0x216da0;

label_0x216d4c: ;
    goto label_0x216da4;

label_0x216d54: ;
    r5 = [0 view];
    r6 = [(id)r5 alpha];
    if (d0 <= 0.01) goto label_0x216d98;
    r7 = [0 owner];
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
    r1 = [self isEligible];
    if (!r1) goto label_0x216e40;
    r2 = [self view];
    r3 = [self numberView];
    if (!r3) goto label_0x216e48;
    r4 = [self numberView];
    r5 = [self numberView];
    r6 = [(id)r5 bounds];
    r7 = [(id)r4 convertRect:r2 toView:shouldReceiveTouch];
    goto label_0x216e50;

label_0x216e40: ;
    goto label_0x216f38;
    r8 = [(id)r2 bounds];
    r9 = [0 titleView];
    if (!r9) goto label_0x216ef0;
    r10 = [0 titleView];
    r11 = [(id)r10 isHidden];
    if ((r11 & 1)) goto label_0x216ee8;
    r12 = [0 titleView];
    r13 = [(id)r12 alpha];
    if (d12 <= 0.01) goto label_0x216ef0;
    r14 = [0 titleView];
    r15 = [0 titleView];
    r16 = [(id)r15 bounds];
    r17 = [(id)r14 convertRect:r2 toView:v3];
    r18 = DY_SDK_CALL(CGRectUnion, r17, r2);

label_0x216ef0: ;
    r19 = DY_SDK_CALL(CGRectInset);
    r20 = [(id)r2 bounds];
    r21 = DY_SDK_CALL(CGRectIntersection, r20);
    r22 = DY_SDK_CALL(CGRectIsNull, r21);
    if (!(r22 & 1)) goto label_0x216f20;
    goto label_0x216f34;
    r23 = [shouldReceiveTouch locationInView:r2];
    r24 = DY_SDK_CALL(CGRectContainsPoint, r23, r2);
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
    return [self isEligible];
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
    r1 = [longPress state];
    if (r1 != 1) goto label_0x2170c4;
    r2 = [self isEligible];
    if (!r2) goto label_0x2170c4;
    r3 = [self owner];
    r4 = [self field];
    r5 = [self itemID];
    r6 = [self legacy];
    r7 = [self source];
    *(v29 - 0x48) = /* weak */ r7;
    r8 = [self view];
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

// [0x217180..0x2171ac]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
