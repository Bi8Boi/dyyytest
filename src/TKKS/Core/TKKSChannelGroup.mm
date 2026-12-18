// ============================================================================
//  TKKSChannelGroup.mm
//  Subsystem : TKKS / Core
//  Hierarchy : TKKSChannelGroup : NSObject
//  Layout    : Binary Class @ 0x8819c0 | Instance Size: 40 bytes
//  Members   : 4 ivars, 4 properties, 9 methods, 15 helper/hook funcs
//  Pref Keys : DYInsDetailHideBottomComment, DYInsHideChatVideoBottomBar
//  Class Refs: AWEAwemeIMDetailTableViewController, AWEImBottomInputViewBarController, NSNull, NSNumber, UIColor, UIView
// ============================================================================

#import "DYinsHeaders.h"
#import "HostAppHeaders.h"

#pragma mark - Associated Static Helpers, Block Callbacks & Hook Replacements

// [0x123994..0x1239ec]
DYVal hook_or_fn_0x123994(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = [(id)*(arg0 + 0x20) reloadStoreData];
    r2 = [(id)*(arg0 + 0x20) tableView];
    r3 = [(id)r2 reloadData];
    r4 = [(id)*(arg0 + 0x20) refreshPreviewLive];
    return *(arg0 + 0x20);
}

// [0x123b78..0x123bb0]
DYVal hook_or_fn_0x123b78(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x12422c(arg0, arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x123b9c;
    return 0;

label_0x123b9c: ;
    return (g_data_0x88d1f0)(arg0, arg1, g_data_0x88d1f0);
}

// [0x123bb0..0x123be0]
DYVal hook_or_fn_0x123bb0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x12422c(arg0, arg1, arg2, arg3);
    return (g_data_0x88d1f8)(arg0, arg1, arg2, g_data_0x88d1f8);
}

// [0x123be0..0x123c10]
DYVal hook_or_fn_0x123be0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = hook_or_fn_0x12422c(arg0, arg1, arg2, arg3);
    return (g_data_0x88d208)(arg0, arg1, arg2, g_data_0x88d208);
}

// [0x123c10..0x123c9c] // Refs: AWEImBottomInputViewBarController
DYVal hook_or_fn_0x123c10(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    DYVal v0;
    r1 = (g_data_0x88d218)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x12422c(r1, arg1, arg2, arg3);
    if (!r2) goto label_0x123c94;
    r3 = [(id)arg0 activeBottomBarController];
    if (g_data_0x88d258) goto label_0x123c6c;
    g_data_0x88d258 = DY_SDK_CALL(objc_getClass, "AWEImBottomInputViewBarController");
    r4 = DY_SDK_CALL(objc_opt_isKindOfClass, r3, DY_SDK_CALL(objc_getClass, "AWEImBottomInputViewBarController"), arg2, arg3);
    if (!(r4 & 1)) goto label_0x123c94;
    return [(id)arg0 setBottomBarHidden:1];

label_0x123c94: ;
    return v0;

label_0x123c6c: ;
    return (DYVal)DYVal();
}

// [0x123c9c..0x123d9c]
DYVal hook_or_fn_0x123c9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;
    DYVal v0;
    r1 = (g_data_0x88d228)(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x020708(r1, arg1, arg2, arg3);
    if (!(r2 & 1)) goto label_0x123ccc;
    goto label_0x123cd4;

label_0x123ccc: ;
    r3 = hook_or_fn_0x12422c();

label_0x123cd4: ;
    r4 = [(id)arg0 view];
    r5 = hook_or_fn_0x123e58(r4, r3);
    r6 = hook_or_fn_0x12422c(r4, r3);
    if (!r6) goto label_0x123d58;
    if (g_data_0x88d268 != -1) goto label_0x123d84;

label_0x123d10: ;

label_0x123d18: ;
    if (!arg0) goto label_0x123d68;
    if (0 hi 9) goto label_0x123d68;
    if (!g_data_0x88d260) goto label_0x123d38;
    r7 = DY_SDK_CALL(objc_opt_isKindOfClass, arg0, g_data_0x88d260);
    if ((r7 & 1)) goto label_0x123d60;

label_0x123d38: ;
    r8 = [(id)arg0 parentViewController];
    goto label_0x123d18;

label_0x123d58: ;
    return v0;
    if (!r8) goto label_0x123d78;
    r9 = [(id)r8 setBottomBarHidden:1];

label_0x123d78: ;
    return r8;

label_0x123d84: ;
    r10 = DY_SDK_CALL(dispatch_once, 0x88d268, __global_block_0x124260);
    goto label_0x123d10;

label_0x123d60: ;
label_0x123d68: ;
    return (DYVal)DYVal();
}

// [0x123d9c..0x123dc8]
DYVal hook_or_fn_0x123d9c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88d238)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x123fe0(arg0, arg1, arg2, arg3);
}

// [0x123dc8..0x123df4]
DYVal hook_or_fn_0x123dc8(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = (g_data_0x88d240)(arg0, arg1, arg2, arg3);
    return hook_or_fn_0x123fe0(arg0, arg1, arg2, arg3);
}

// [0x123df4..0x123e3c]
DYVal hook_or_fn_0x123df4(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4;
    r1 = (g_data_0x88d250)(arg0, arg1, arg2, arg3);
    r2 = [(id)arg0 bottomBarBackgroundView];
    r3 = hook_or_fn_0x020708(r2, arg1, arg2, arg3);
    r4 = hook_or_fn_0x123e58(r2, r3, arg2, arg3);
    return r2;
}

// [0x123e3c..0x123e58] // GlobalBlock struct @ 0x73e100 | Keys: DYInsHideChatVideoBottomBar
DYVal __global_block_invoke_0x123e3c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    return DKMakeSwitchSettingItem(@"DYInsHideChatVideoBottomBar", @"作品详情页底栏移除", @"好友页、搜索页、用户作品页统一隐藏底部输入栏并禁止点击", arg3);
}

// [0x123e58..0x123fe0] // Refs: NSNull, NSNumber, UIColor
DYVal hook_or_fn_0x123e58(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21;
    if (!arg0) goto label_0x123fd4;
    r1 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdee, arg2, arg3);
    if (!arg1) goto label_0x123f70;
    if (r1) goto label_0x123f10;
    r2 = [(id)arg0 backgroundColor];
    if (r2) goto label_0x123ec8;
    r3 = [NSNull null];

label_0x123ec8: ;
    r4 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdee, r3, 1);
    if (r2) goto label_0x123edc;
    r5 = [(id)arg0 isOpaque];
    r6 = [NSNumber numberWithBool:r5];
    r7 = DY_SDK_CALL(objc_setAssociatedObject, arg0, 0x88bdef, r6, 1);

label_0x123f10: ;
    r8 = [(id)arg0 backgroundColor];
    r9 = [UIColor clearColor];
    r10 = [(id)r8 isEqual:r9];
    if ((r10 & 1)) goto label_0x123f60;
    r11 = [UIColor clearColor];
    r12 = [(id)arg0 setBackgroundColor:r11];
    r13 = [(id)arg0 isOpaque];
    if (!r13) goto label_0x123fd0;
    r14 = [(id)arg0 setOpaque:0];
    goto label_0x123fd0;

label_0x123f70: ;
    if (!r1) goto label_0x123fd0;
    r15 = [NSNull null];
    r16 = [(id)arg0 setBackgroundColor:((r1 == r15) ? 0 : r1)];
    r17 = DY_SDK_CALL(objc_getAssociatedObject, arg0, 0x88bdef, ((r1 == r15) ? 0 : r1));
    if (!r17) goto label_0x123fc0;
    r18 = [(id)r17 boolValue];
    r19 = [(id)arg0 setOpaque:r18];
    r20 = DY_SDK_CALL(objc_setAssociatedObject, arg0, r11, 0, 1);
    r21 = DY_SDK_CALL(objc_setAssociatedObject, arg0, (r11 + 1), 0, 1);

label_0x123fd4: ;
    return arg0;

label_0x123edc: ;
label_0x123f60: ;
label_0x123fc0: ;
label_0x123fd0: ;
    return (DYVal)DYVal();
}

// [0x123fe0..0x12402c]
DYVal hook_or_fn_0x123fe0(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3;
    r1 = hook_or_fn_0x020708(arg0, arg1, arg2, arg3);
    r2 = hook_or_fn_0x12402c(arg0, 1, arg2, arg3);
    if (!r2) goto label_0x124020;
    r3 = hook_or_fn_0x123e58(r2, r1, arg2, arg3);

label_0x124020: ;
    return r2;
}

// [0x12402c..0x12422c] // Refs: UIView
DYVal hook_or_fn_0x12402c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16;
    DYVal r17, r18, r19, r20, r21, r22, r23;
    DYVal local_0x10, local_0x58;
    DYVal stack_chk_guard, v0, v8;
    double d0 = 0.0, d8 = 0.0;
    r1 = [(id)arg0 subviews];
    r2 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (!r2) goto label_0x1241f8;

label_0x124084: ;
    if ((*v8) == (*(*stack_chk_guard))) goto label_0x124094;
    r3 = DY_SDK_CALL(objc_enumerationMutation, r1);

label_0x124094: ;
    r4 = DY_SDK_CALL(objc_getAssociatedObject, v8[0], 0x88bdee);
    if (r4) goto label_0x124200;
    r5 = [v8[0] isHidden];
    if ((r5 & 1)) goto label_0x124168;
    r6 = DY_SDK_CALL(object_getClass, v8[0], 0x88bdee);
    r7 = [UIView class];
    if (r6 != r7) goto label_0x124168;
    r8 = [v8[0] superview];
    if (!r8) goto label_0x124160;
    r9 = [v8[0] frame];
    r10 = [(id)r8 bounds];
    r11 = DY_SDK_CALL(CGRectGetMinX, r10, 0x88bdee);
    r12 = DY_SDK_CALL(CGRectGetMinX, r11, 0x88bdee);
    if (d0 hi 0.5) goto label_0x124160;
    r13 = DY_SDK_CALL(CGRectGetMinY, r12, 0x88bdee);
    r14 = DY_SDK_CALL(CGRectGetMinY, r13, 0x88bdee);
    if (d0 hi 0.5) goto label_0x124160;
    r15 = DY_SDK_CALL(CGRectGetWidth, r14, 0x88bdee);
    r16 = DY_SDK_CALL(CGRectGetWidth, r15, 0x88bdee);
    if (d0 ls 0.5) goto label_0x12418c;

label_0x124168: ;
    if (!arg1) goto label_0x124180;
    r17 = hook_or_fn_0x12402c(v8[0], 0);
    if (r17) goto label_0x124208;
    if ((0 + 1) < r2) goto label_0x124088;
    goto label_0x1241ec;

label_0x12418c: ;
    r18 = DY_SDK_CALL(CGRectGetHeight);
    r19 = DY_SDK_CALL(CGRectGetHeight, r18);
    if (d8 hi 0.5) goto label_0x124168;
    r20 = [v8[0] backgroundColor];
    if (!r20) goto label_0x124168;
    r21 = [(id)r20 CGColor];
    r22 = DY_SDK_CALL(CGColorGetAlpha, r21);
    if (d8 >= 0.5) goto label_0x124200;
    goto label_0x124168;
    r23 = [(id)r1 countByEnumeratingWithState:&local_0x10 objects:&local_0x58 count:16];
    if (r23) goto label_0x124084;

label_0x1241f8: ;
    goto label_0x12420c;
    goto label_0x12420c;

label_0x124208: ;
    if ((*stack_chk_guard) != v8) goto label_0x124228;
    return v0;

label_0x124228: ;

label_0x124088: ;
label_0x124160: ;
label_0x124180: ;
label_0x1241ec: ;
label_0x124200: ;
label_0x12420c: ;
    return (DYVal)DYVal();
}

// [0x12422c..0x124260] // Keys: DYInsDetailHideBottomComment, DYInsHideChatVideoBottomBar
DYVal hook_or_fn_0x12422c(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    DYVal r1;
    r1 = DKPrefBool(@"DYInsHideChatVideoBottomBar", arg1, arg2, arg3);
    if (!(r1 & 1)) goto label_0x124250;
    return 1;

label_0x124250: ;
    return DKPrefBool(@"DYInsDetailHideBottomComment");
}

// [0x124260..0x124284] // GlobalBlock struct @ 0x73e120 | Refs: AWEAwemeIMDetailTableViewController
DYVal __global_block_invoke_0x124260(DYVal arg0, DYVal arg1, DYVal arg2, DYVal arg3) {
    g_data_0x88d260 = DY_SDK_CALL(NSClassFromString, @"AWEAwemeIMDetailTableViewController");
    return DY_SDK_CALL(NSClassFromString, @"AWEAwemeIMDetailTableViewController");
}

#pragma mark - @implementation TKKSChannelGroup

@implementation TKKSChannelGroup

// [0x124284..0x124288]
- (id)groupId {
    return self->_groupId;
}

// [0x124288..0x12428c]
- (void)setGroupId:(id)groupId {
    self->_groupId = groupId;
    return;
}

// [0x12428c..0x124290]
- (id)name {
    return self->_name;
}

// [0x124290..0x124294]
- (void)setName:(id)name {
    self->_name = name;
    return;
}

// [0x124294..0x124298]
- (id)items {
    return self->_items;
}

// [0x124298..0x1242b4]
- (void)setItems:(id)items {
    self->_items = items;
    return;
}

// [0x1242b4..0x1242b8]
- (NSInteger)unread {
    return self->_unread;
}

// [0x1242b8..0x1242bc]
- (void)setUnread:(NSInteger)unread {
    self->_unread = unread;
    return;
}

// [0x1242bc..0x1242dc]
- (void).cxx_destruct {
    // Compiler-synthesized ARC ivar destructor (.cxx_destruct)
    return;
}

@end
